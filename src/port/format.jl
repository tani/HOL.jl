# =============================================================================
# Format/Printf runtime for the generated HOL Light printers (module `Port`,
# included after runtime.jl).
#
# The pretty-printing engine is a translation of stdlib/format.ml from OCaml
# 5.5.2, Copyright 1996 Institut National de Recherche en Informatique et en
# Automatique (Pierre Weis, projet Cristal). That file is distributed under the
# GNU Lesser General Public License version 2.1, with the special exception on
# linking described in the OCaml LICENSE file.
#
# Conventions: `ml_format_X` implements `Format.X` with the OCaml argument
# order (labelled `pos`/`len` of substrings come last). Multi-argument functions
# have unary entries for partial application, and ML callbacks are applied one
# argument at a time, `f(a)(b)`. Unit results are `nothing`; any value is
# accepted as a unit argument.
# =============================================================================

import Printf

const _PP_INFINITY = 1000000010

@enum _PPBox _PP_HBOX _PP_VBOX _PP_HVBOX _PP_HOVBOX _PP_BOX _PP_FITS

const _PPBreakSpec = Tuple{String,Int,String}

struct _PPText
    text::String
end
struct _PPBreak
    fits::_PPBreakSpec
    breaks::_PPBreakSpec
end
struct _PPBegin
    indent::Int
    box::_PPBox
end
struct _PPEnd end
struct _PPNewline end
struct _PPIfNewline end
const _PPToken = Union{_PPText,_PPBreak,_PPBegin,_PPEnd,_PPNewline,_PPIfNewline}

# A queued token; `size` stays negative until the extent of the break or box is
# known.
mutable struct _PPElem
    size::Int
    const token::_PPToken
    const length::Int
end
struct _PPScan
    left_total::Int
    elem::_PPElem
end
struct _PPFrame
    box::_PPBox
    width::Int
end

# Output through user functions (`Format.make_formatter`).
struct _PPFunctions
    out
    flush
end

# `io` is `:stdout`/`:stderr` for the standard streams, resolved at each write so
# that no stream handle is kept in a package image.
mutable struct MLFormatter
    io::Union{IO,Symbol,_PPFunctions}
    const scan_stack::Vector{_PPScan}
    const format_stack::Vector{_PPFrame}
    const queue::Vector{_PPElem}
    margin::Int
    min_space_left::Int
    max_indent::Int
    space_left::Int
    current_indent::Int
    is_new_line::Bool
    left_total::Int
    right_total::Int
    curr_depth::Int
    max_boxes::Int
    ellipsis::String
    print_tags::Bool
    mark_tags::Bool

    function MLFormatter(io)
        f = new(io, _PPScan[], _PPFrame[], _PPElem[], 78, 10, 68, 78, 0, true,
                1, 1, 0, typemax(Int), ".", false, false)
        _pp_rinit!(f)
        f
    end
end

# -----------------------------------------------------------------------------
# Output device
# -----------------------------------------------------------------------------

_pp_stream(io::IO) = io
_pp_stream(name::Symbol) = name === :stdout ? stdout : stderr

function _pp_out(f::MLFormatter, s::String)
    io = f.io
    if io isa _PPFunctions
        io.out(s)(0)(ncodeunits(s))
    else
        write(_pp_stream(io), s)
    end
    nothing
end
_pp_spaces(f::MLFormatter, n::Int) = n > 0 ? _pp_out(f, " "^n) : nothing
function _pp_flush_device(f::MLFormatter)
    io = f.io
    io isa _PPFunctions ? io.flush(nothing) : flush(_pp_stream(io))
    nothing
end

# -----------------------------------------------------------------------------
# Engine
# -----------------------------------------------------------------------------

function _pp_enqueue!(f::MLFormatter, elem::_PPElem)
    f.right_total += elem.length
    push!(f.queue, elem)
    nothing
end

function _pp_init_scan_stack!(f::MLFormatter)
    empty!(f.scan_stack)
    push!(f.scan_stack, _PPScan(-1, _PPElem(-1, _PPText(""), 0)))
    nothing
end

function _pp_text!(f::MLFormatter, size::Int, s::String)
    f.space_left -= size
    _pp_out(f, s)
    f.is_new_line = false
    nothing
end
_pp_string!(f::MLFormatter, s::String) = isempty(s) ? nothing : _pp_text!(f, length(s), s)

function _pp_break_new_line!(f::MLFormatter, (before, offset, after)::_PPBreakSpec, width::Int)
    _pp_string!(f, before)
    _pp_out(f, "\n")
    f.is_new_line = true
    f.current_indent = min(f.max_indent, f.margin - width + offset)
    f.space_left = f.margin - f.current_indent
    _pp_spaces(f, f.current_indent)
    _pp_string!(f, after)
end

_pp_break_line!(f::MLFormatter, width::Int) = _pp_break_new_line!(f, ("", 0, ""), width)

function _pp_break_same_line!(f::MLFormatter, (before, width, after)::_PPBreakSpec)
    _pp_string!(f, before)
    f.space_left -= width
    _pp_spaces(f, width)
    _pp_string!(f, after)
end

_pp_format_token!(f::MLFormatter, size::Int, t::_PPText) = _pp_text!(f, size, t.text)

function _pp_format_token!(f::MLFormatter, size::Int, t::_PPBegin)
    # A box cannot open right of `max_indent`: break the enclosing line first.
    if f.margin - f.space_left > f.max_indent
        if isempty(f.format_stack)
            _pp_out(f, "\n")
        else
            frame = last(f.format_stack)
            if frame.width > f.space_left && frame.box != _PP_FITS && frame.box != _PP_HBOX
                _pp_break_line!(f, frame.width)
            end
        end
    end
    box = t.box == _PP_VBOX ? _PP_VBOX : size > f.space_left ? t.box : _PP_FITS
    push!(f.format_stack, _PPFrame(box, f.space_left - t.indent))
    nothing
end

_pp_format_token!(f::MLFormatter, ::Int, ::_PPEnd) =
    (isempty(f.format_stack) || pop!(f.format_stack); nothing)

_pp_format_token!(f::MLFormatter, ::Int, ::_PPNewline) =
    isempty(f.format_stack) ? _pp_out(f, "\n") : _pp_break_line!(f, last(f.format_stack).width)

# `print_if_newline`: drop the next token unless the line was just broken.
function _pp_format_token!(f::MLFormatter, ::Int, ::_PPIfNewline)
    if f.current_indent != f.margin - f.space_left && !isempty(f.queue)
        elem = popfirst!(f.queue)
        f.left_total -= elem.length
        f.space_left += elem.size
    end
    nothing
end

function _pp_format_token!(f::MLFormatter, size::Int, t::_PPBreak)
    isempty(f.format_stack) && return nothing
    (; box, width) = last(f.format_stack)
    before, offset, _ = t.breaks
    overflows() = size + length(before) > f.space_left
    newline = if box == _PP_HOVBOX
        overflows()
    elseif box == _PP_BOX
        # Also break when doing so moves the indentation to the left.
        !f.is_new_line && (overflows() || f.current_indent > f.margin - width + offset)
    else
        box == _PP_HVBOX || box == _PP_VBOX
    end
    newline ? _pp_break_new_line!(f, t.breaks, width) : _pp_break_same_line!(f, t.fits)
end

# Print queued tokens while their size is known, or cannot fit anyway.
function _pp_advance_left!(f::MLFormatter)
    while !isempty(f.queue)
        elem = first(f.queue)
        (elem.size >= 0 || f.right_total - f.left_total >= f.space_left) || break
        popfirst!(f.queue)
        _pp_format_token!(f, elem.size >= 0 ? elem.size : _PP_INFINITY, elem.token)
        f.left_total += elem.length
    end
    nothing
end

function _pp_enqueue_advance!(f::MLFormatter, elem::_PPElem)
    _pp_enqueue!(f, elem)
    _pp_advance_left!(f)
end

function _pp_set_size!(f::MLFormatter, break_hint::Bool)
    isempty(f.scan_stack) && return nothing
    (; left_total, elem) = last(f.scan_stack)
    if left_total < f.left_total
        _pp_init_scan_stack!(f)
    elseif break_hint ? elem.token isa _PPBreak : elem.token isa _PPBegin
        elem.size += f.right_total
        pop!(f.scan_stack)
    end
    nothing
end

function _pp_scan_push!(f::MLFormatter, break_hint::Bool, elem::_PPElem)
    if break_hint
        push!(f.queue, elem)
        _pp_set_size!(f, true)
        f.right_total += elem.length
    else
        _pp_enqueue!(f, elem)
    end
    push!(f.scan_stack, _PPScan(f.right_total, elem))
    nothing
end

# Boxes nested deeper than `max_boxes` print as the ellipsis.
function _pp_open_box_gen!(f::MLFormatter, indent::Int, box::_PPBox)
    f.curr_depth += 1
    if f.curr_depth < f.max_boxes
        _pp_scan_push!(f, false, _PPElem(-f.right_total, _PPBegin(indent, box), 0))
    elseif f.curr_depth == f.max_boxes
        width = length(f.ellipsis)
        _pp_enqueue_advance!(f, _PPElem(width, _PPText(f.ellipsis), width))
    end
    nothing
end

function _pp_close_box!(f::MLFormatter)
    if f.curr_depth > 1
        if f.curr_depth < f.max_boxes
            _pp_enqueue!(f, _PPElem(0, _PPEnd(), 0))
            _pp_set_size!(f, true)
            _pp_set_size!(f, false)
        end
        f.curr_depth -= 1
    end
    nothing
end

# Reset the engine; an hov box is always open.
function _pp_rinit!(f::MLFormatter)
    f.left_total = 1
    f.right_total = 1
    empty!(f.queue)
    _pp_init_scan_stack!(f)
    empty!(f.format_stack)
    f.current_indent = 0
    f.curr_depth = 0
    f.space_left = f.margin
    _pp_open_box_gen!(f, 0, _PP_HOVBOX)
end

function _pp_flush_queue!(f::MLFormatter, newline::Bool)
    while f.curr_depth > 1
        _pp_close_box!(f)
    end
    f.right_total = _PP_INFINITY
    _pp_advance_left!(f)
    newline && _pp_out(f, "\n")
    _pp_rinit!(f)
end

# -----------------------------------------------------------------------------
# Standard formatters and constructors
# -----------------------------------------------------------------------------

const _PP_STD = MLFormatter(:stdout)
const _PP_ERR = MLFormatter(:stderr)
const _PP_STDBUF = IOBuffer()
const _PP_STR = MLFormatter(_PP_STDBUF)
const _PP_ATEXIT = Ref(false)

function _pp_flush_standard()
    ml_format_pp_print_flush(_PP_STD, nothing)
    ml_format_pp_print_flush(_PP_ERR, nothing)
end

# OCaml flushes the standard formatters at exit. The hook is registered on first
# use, never while precompiling, so that each process loading the image gets it.
function _pp_standard(f::MLFormatter)
    if !_PP_ATEXIT[] && ccall(:jl_generating_output, Cint, ()) == 0
        atexit(_pp_flush_standard)
        _PP_ATEXIT[] = true
    end
    f
end

ml_format_std_formatter() = _pp_standard(_PP_STD)
ml_format_err_formatter() = _pp_standard(_PP_ERR)
ml_format_str_formatter() = _PP_STR
ml_format_stdbuf() = _PP_STDBUF
ml_format_get_std_formatter(unit=nothing) = ml_format_std_formatter()
ml_format_get_err_formatter(unit=nothing) = ml_format_err_formatter()
ml_format_get_str_formatter(unit=nothing) = _PP_STR
ml_format_get_stdbuf(unit=nothing) = _PP_STDBUF

function ml_format_flush_str_formatter(unit=nothing)
    _pp_flush_queue!(_PP_STR, false)
    String(take!(_PP_STDBUF))
end

_pp_channel(ch::IO) = ch === stdout ? :stdout : ch === stderr ? :stderr : ch
ml_format_formatter_of_out_channel(ch::IO) = MLFormatter(_pp_channel(ch))
ml_format_formatter_of_buffer(b::IO) = MLFormatter(b)
# `out` is applied as `out(s)(pos)(len)`, `flush` as `flush(nothing)`.
ml_format_make_formatter(out, flush) = MLFormatter(_PPFunctions(out, flush))
ml_format_make_formatter(out) = flush -> ml_format_make_formatter(out, flush)

# -----------------------------------------------------------------------------
# Boxes
# -----------------------------------------------------------------------------

ml_format_pp_open_box(f::MLFormatter, indent::Int) = _pp_open_box_gen!(f, indent, _PP_BOX)
ml_format_pp_open_vbox(f::MLFormatter, indent::Int) = _pp_open_box_gen!(f, indent, _PP_VBOX)
ml_format_pp_open_hvbox(f::MLFormatter, indent::Int) = _pp_open_box_gen!(f, indent, _PP_HVBOX)
ml_format_pp_open_hovbox(f::MLFormatter, indent::Int) = _pp_open_box_gen!(f, indent, _PP_HOVBOX)
ml_format_pp_open_hbox(f::MLFormatter, unit=nothing) = _pp_open_box_gen!(f, 0, _PP_HBOX)
ml_format_pp_close_box(f::MLFormatter, unit=nothing) = _pp_close_box!(f)

# -----------------------------------------------------------------------------
# Printing
# -----------------------------------------------------------------------------

function ml_format_pp_print_as(f::MLFormatter, width::Int, s::AbstractString)
    f.curr_depth < f.max_boxes && _pp_enqueue_advance!(f, _PPElem(width, _PPText(s), width))
    nothing
end
ml_format_pp_print_string(f::MLFormatter, s::AbstractString) =
    ml_format_pp_print_as(f, length(s), s)
ml_format_pp_print_substring(f::MLFormatter, s::String, pos::Int, len::Int) =
    ml_format_pp_print_string(f, ml_string_sub(s, pos, len))
ml_format_pp_print_substring_as(f::MLFormatter, width::Int, s::String, pos::Int, len::Int) =
    ml_format_pp_print_as(f, width, ml_string_sub(s, pos, len))
ml_format_pp_print_bytes(f::MLFormatter, b::MLBytes) =
    ml_format_pp_print_as(f, ml_bytes_length(b), ml_bytes_to_string(b))
ml_format_pp_print_int(f::MLFormatter, n::Int) = ml_format_pp_print_string(f, string(n))
ml_format_pp_print_bool(f::MLFormatter, b::Bool) = ml_format_pp_print_string(f, string(b))
ml_format_pp_print_char(f::MLFormatter, c::UInt8) = ml_format_pp_print_as(f, 1, String([c]))
ml_format_pp_print_char(f::MLFormatter, c::AbstractChar) = ml_format_pp_print_as(f, 1, string(c))

# OCaml `string_of_float`: "%.12g", with a "." appended to integral renderings.
function _ml_string_of_float(x::Float64)
    isfinite(x) || return isnan(x) ? "nan" : x > 0 ? "inf" : "-inf"
    s = Printf.@sprintf("%.12g", x)
    all(c -> isdigit(c) || c == '-', s) ? s * "." : s
end
ml_format_pp_print_float(f::MLFormatter, x::Float64) =
    ml_format_pp_print_string(f, _ml_string_of_float(x))

function ml_format_pp_print_custom_break(f::MLFormatter, fits::Tuple, breaks::Tuple)
    if f.curr_depth < f.max_boxes
        before, width, after = fits
        elem = _PPElem(-f.right_total, _PPBreak(fits, breaks),
                       length(before) + width + length(after))
        _pp_scan_push!(f, true, elem)
    end
    nothing
end
ml_format_pp_print_break(f::MLFormatter, spaces::Int, offset::Int) =
    ml_format_pp_print_custom_break(f, ("", spaces, ""), ("", offset, ""))
ml_format_pp_print_space(f::MLFormatter, unit) = ml_format_pp_print_break(f, 1, 0)
ml_format_pp_print_cut(f::MLFormatter, unit) = ml_format_pp_print_break(f, 0, 0)
ml_format_pp_print_nothing(f::MLFormatter, unit) = nothing

function ml_format_pp_force_newline(f::MLFormatter, unit)
    f.curr_depth < f.max_boxes && _pp_enqueue_advance!(f, _PPElem(0, _PPNewline(), 0))
    nothing
end
function ml_format_pp_print_if_newline(f::MLFormatter, unit)
    f.curr_depth < f.max_boxes && _pp_enqueue_advance!(f, _PPElem(0, _PPIfNewline(), 0))
    nothing
end
function ml_format_pp_print_flush(f::MLFormatter, unit)
    _pp_flush_queue!(f, false)
    _pp_flush_device(f)
end
function ml_format_pp_print_newline(f::MLFormatter, unit)
    _pp_flush_queue!(f, true)
    _pp_flush_device(f)
end

# `?pp_sep` and `?none` are keywords; their defaults are `pp_print_cut` and no-op.
function ml_format_pp_print_list(pp_v, f::MLFormatter, l::PList; pp_sep=nothing)
    @nospecialize pp_v
    first_item = true
    while l isa PCons
        if first_item
            first_item = false
        elseif pp_sep === nothing
            ml_format_pp_print_cut(f, nothing)
        else
            pp_sep(f)(nothing)
        end
        pp_v(f)(l.head)
        l = l.tail
    end
    nothing
end
function ml_format_pp_print_list(pp_v; pp_sep=nothing)
    @nospecialize pp_v
    return f -> l -> ml_format_pp_print_list(pp_v, f, l; pp_sep)
end

function ml_format_pp_print_option(pp_v, f::MLFormatter, x; none=nothing)
    @nospecialize pp_v x
    if x !== nothing
        pp_v(f)(x.value)
    elseif none !== nothing
        none(f)(nothing)
    end
    nothing
end
function ml_format_pp_print_option(pp_v; none=nothing)
    @nospecialize pp_v
    return f -> x -> ml_format_pp_print_option(pp_v, f, x; none)
end

# Free-flowing text: spaces are break hints, newlines are forced.
function ml_format_pp_print_text(f::MLFormatter, s::String)
    bytes = codeunits(s)
    left = 0
    for (i, c) in enumerate(bytes)
        (c == UInt8(' ') || c == UInt8('\n')) || continue
        ml_format_pp_print_substring(f, s, left, i - 1 - left)
        left = i
        c == UInt8(' ') ? ml_format_pp_print_space(f, nothing) :
            ml_format_pp_force_newline(f, nothing)
    end
    left != length(bytes) && ml_format_pp_print_substring(f, s, left, length(bytes) - left)
    nothing
end

# -----------------------------------------------------------------------------
# Margins, geometry, limits
# -----------------------------------------------------------------------------

_pp_limit(n::Int) = n < _PP_INFINITY ? n : _PP_INFINITY - 1

function _pp_set_min_space_left!(f::MLFormatter, n::Int)
    if n >= 1
        f.min_space_left = _pp_limit(n)
        f.max_indent = f.margin - f.min_space_left
        _pp_rinit!(f)
    end
    nothing
end

function ml_format_pp_set_max_indent(f::MLFormatter, n::Int)
    n > 1 && _pp_set_min_space_left!(f, f.margin - n)
    nothing
end
ml_format_pp_get_max_indent(f::MLFormatter, unit=nothing) = f.max_indent

# As in OCaml, changing the margin discards material still queued.
function ml_format_pp_set_margin(f::MLFormatter, n::Int)
    if n >= 1
        f.margin = _pp_limit(n)
        max_indent = f.max_indent <= f.margin ? f.max_indent :
            max(f.margin - f.min_space_left, f.margin ÷ 2, 1)
        ml_format_pp_set_max_indent(f, max_indent)
    end
    nothing
end
ml_format_pp_get_margin(f::MLFormatter, unit=nothing) = f.margin

struct MLGeometry
    max_indent::Int
    margin::Int
end

function _pp_geometry_error(g::MLGeometry)
    g.max_indent < 2 ? "max_indent < 2" :
    g.margin <= g.max_indent ? "margin <= max_indent" :
    g.margin >= _PP_INFINITY ? "margin >= pp_infinity" : nothing
end
function _pp_set_full_geometry!(f::MLFormatter, g::MLGeometry)
    ml_format_pp_set_margin(f, g.margin)
    ml_format_pp_set_max_indent(f, g.max_indent)
end
ml_format_check_geometry(g::MLGeometry) = _pp_geometry_error(g) === nothing
function ml_format_pp_set_geometry(f::MLFormatter, max_indent::Int, margin::Int)
    g = MLGeometry(max_indent, margin)
    msg = _pp_geometry_error(g)
    msg === nothing || throw(Invalid_argument("Format.pp_set_geometry: " * msg))
    _pp_set_full_geometry!(f, g)
end
function ml_format_pp_safe_set_geometry(f::MLFormatter, max_indent::Int, margin::Int)
    g = MLGeometry(max_indent, margin)
    ml_format_check_geometry(g) && _pp_set_full_geometry!(f, g)
    nothing
end
ml_format_pp_get_geometry(f::MLFormatter, unit=nothing) = MLGeometry(f.max_indent, f.margin)
ml_format_pp_update_geometry(f::MLFormatter, update) =
    _pp_set_full_geometry!(f, update(ml_format_pp_get_geometry(f)))

ml_format_pp_set_max_boxes(f::MLFormatter, n::Int) = (n > 1 && (f.max_boxes = n); nothing)
ml_format_pp_get_max_boxes(f::MLFormatter, unit=nothing) = f.max_boxes
ml_format_pp_over_max_boxes(f::MLFormatter, unit=nothing) = f.curr_depth == f.max_boxes

ml_format_pp_set_ellipsis_text(f::MLFormatter, s::String) = (f.ellipsis = s; nothing)
ml_format_pp_get_ellipsis_text(f::MLFormatter, unit=nothing) = f.ellipsis

# -----------------------------------------------------------------------------
# Tabulation and semantic tags (unused by HOL Light): no tabulation stops, and
# tags produce no markers.
# -----------------------------------------------------------------------------

ml_format_pp_open_tbox(f::MLFormatter, unit=nothing) = nothing
ml_format_pp_close_tbox(f::MLFormatter, unit=nothing) = nothing
ml_format_pp_set_tab(f::MLFormatter, unit=nothing) = nothing
ml_format_pp_print_tbreak(f::MLFormatter, width::Int, offset::Int) =
    ml_format_pp_print_break(f, width, offset)
ml_format_pp_print_tab(f::MLFormatter, unit) = ml_format_pp_print_tbreak(f, 0, 0)

ml_format_pp_open_stag(f::MLFormatter, tag) = nothing
ml_format_pp_close_stag(f::MLFormatter, unit=nothing) = nothing
ml_format_pp_set_print_tags(f::MLFormatter, b::Bool) = (f.print_tags = b; nothing)
ml_format_pp_set_mark_tags(f::MLFormatter, b::Bool) = (f.mark_tags = b; nothing)
ml_format_pp_set_tags(f::MLFormatter, b::Bool) = (f.print_tags = f.mark_tags = b; nothing)
ml_format_pp_get_print_tags(f::MLFormatter, unit=nothing) = f.print_tags
ml_format_pp_get_mark_tags(f::MLFormatter, unit=nothing) = f.mark_tags

# -----------------------------------------------------------------------------
# Redirection
# -----------------------------------------------------------------------------

ml_format_pp_set_formatter_out_channel(f::MLFormatter, ch::IO) =
    (f.io = _pp_channel(ch); nothing)
ml_format_pp_set_formatter_output_functions(f::MLFormatter, out, flush) =
    (f.io = _PPFunctions(out, flush); nothing)
function ml_format_pp_get_formatter_output_functions(f::MLFormatter, unit=nothing)
    io = f.io
    io isa _PPFunctions && return (io.out, io.flush)
    out = s -> pos -> len -> (write(_pp_stream(io), ml_string_sub(s, pos, len)); nothing)
    flush_out = _ -> (flush(_pp_stream(io)); nothing)
    (out, flush_out)
end

# -----------------------------------------------------------------------------
# Partial application of the `pp_*` functions
# -----------------------------------------------------------------------------

for name in (:open_box, :open_vbox, :open_hvbox, :open_hovbox, :print_string,
             :print_bytes, :print_int, :print_float, :print_char, :print_bool,
             :print_nothing, :print_space, :print_cut, :force_newline,
             :print_if_newline, :print_flush, :print_newline, :print_tab,
             :print_text, :set_margin, :set_max_indent, :update_geometry,
             :set_max_boxes, :set_ellipsis_text, :open_stag, :set_tags,
             :set_print_tags, :set_mark_tags, :set_formatter_out_channel)
    pp = Symbol(:ml_format_pp_, name)
    @eval $pp(f::MLFormatter) = a -> $pp(f, a)
end
for name in (:print_as, :print_break, :print_custom_break, :print_tbreak,
             :set_geometry, :safe_set_geometry, :set_formatter_output_functions)
    pp = Symbol(:ml_format_pp_, name)
    @eval $pp(f::MLFormatter) = a -> b -> $pp(f, a, b)
end
ml_format_pp_print_substring(f::MLFormatter) =
    s -> pos -> len -> ml_format_pp_print_substring(f, s, pos, len)
ml_format_pp_print_substring_as(f::MLFormatter) =
    width -> s -> pos -> len -> ml_format_pp_print_substring_as(f, width, s, pos, len)

# -----------------------------------------------------------------------------
# Functions on the standard formatter
# -----------------------------------------------------------------------------

for name in (:open_box, :open_vbox, :open_hvbox, :open_hovbox, :print_string,
             :print_bytes, :print_int, :print_float, :print_char, :print_bool,
             :set_margin, :set_max_indent, :update_geometry, :set_max_boxes,
             :set_ellipsis_text, :open_stag, :set_tags, :set_print_tags,
             :set_mark_tags, :set_formatter_out_channel)
    std = Symbol(:ml_format_, name)
    pp = Symbol(:ml_format_pp_, name)
    @eval $std(a) = $pp(ml_format_std_formatter(), a)
end
for name in (:open_hbox, :close_box, :print_space, :print_cut, :force_newline,
             :print_if_newline, :print_flush, :print_newline, :get_margin,
             :get_max_indent, :get_geometry, :get_max_boxes, :over_max_boxes,
             :open_tbox, :close_tbox, :set_tab, :print_tab, :get_ellipsis_text,
             :close_stag, :get_print_tags, :get_mark_tags,
             :get_formatter_output_functions)
    std = Symbol(:ml_format_, name)
    pp = Symbol(:ml_format_pp_, name)
    @eval $std(unit=nothing) = $pp(ml_format_std_formatter(), unit)
end
for name in (:print_as, :print_break, :print_tbreak, :set_geometry,
             :safe_set_geometry, :set_formatter_output_functions)
    std = Symbol(:ml_format_, name)
    pp = Symbol(:ml_format_pp_, name)
    @eval $std(a, b) = $pp(ml_format_std_formatter(), a, b)
    @eval $std(a) = b -> $std(a, b)
end
ml_format_print_substring(s, pos, len) =
    ml_format_pp_print_substring(ml_format_std_formatter(), s, pos, len)
ml_format_print_substring(s) = pos -> len -> ml_format_print_substring(s, pos, len)
ml_format_print_substring_as(width, s, pos, len) =
    ml_format_pp_print_substring_as(ml_format_std_formatter(), width, s, pos, len)
ml_format_print_substring_as(width) =
    s -> pos -> len -> ml_format_print_substring_as(width, s, pos, len)

# -----------------------------------------------------------------------------
# Typed format literals
#
# `tokens` is a tuple of `(:lit, s)`, `(:char, c)`, `(:flush,)`, `(:alpha,)`,
# `(:int, conv, width, prec)`, `(:str, width, prec)` and
# `(:float, flag, kind, width, prec)`. Negative `width` left-justifies and
# `prec == -1` means none. `args` holds one value per conversion and two for
# `%a` (printer, value).
# -----------------------------------------------------------------------------

_ml_pad(s::String, width::Int) = width < 0 ? rpad(s, -width) : lpad(s, width)

function _ml_format_int(conv::Symbol, width::Int, prec::Int, n::Int)
    signed = conv === :d || conv === :i
    # The unsigned conversions show the 63-bit two's complement of OCaml ints.
    magnitude = signed ? abs(n) % UInt64 : (n % UInt64) & (typemax(UInt64) >> 1)
    base = conv === :x || conv === :X ? 16 : conv === :o ? 8 : 10
    digits = string(magnitude; base)
    conv === :X && (digits = uppercase(digits))
    prec >= 0 && (digits = lpad(digits, prec, '0'))
    _ml_pad(signed && n < 0 ? "-" * digits : digits, width)
end

function _ml_format_float(flag::Symbol, kind::Symbol, width::Int, prec::Int, x::Float64)
    sign = flag === :plus ? "+" : flag === :space ? " " : ""
    s = if isfinite(x)
        spec = string('%', sign, '.', prec < 0 ? 6 : prec, kind)
        Printf.format(Printf.Format(spec), x)
    else
        isnan(x) ? "nan" : x > 0 ? sign * "inf" : "-inf"
    end
    _ml_pad(s, width)
end

function _ml_convert(token::Tuple, arg)
    kind = token[1]
    if kind === :int
        _ml_format_int(token[2], token[3], token[4], arg)
    elseif kind === :str
        width, prec = token[2], token[3]
        _ml_pad(prec >= 0 ? String(first(arg, prec)) : arg, width)
    else
        _ml_format_float(token[2], token[3], token[4], token[5], arg)
    end
end

_ml_emit(f::MLFormatter, s::String) = ml_format_pp_print_string(f, s)
_ml_emit(io::IO, s::String) = (write(io, s); nothing)
_ml_emit_char(f::MLFormatter, c::UInt8) = ml_format_pp_print_char(f, c)
_ml_emit_char(io::IO, c::UInt8) = (write(io, c); nothing)
_ml_emit_flush(f::MLFormatter) = ml_format_pp_print_flush(f, nothing)
_ml_emit_flush(io::IO) = (flush(io); nothing)

function _ml_render(target::Union{MLFormatter,IO}, tokens::Tuple, args::Tuple)
    expected = 0
    for token in tokens
        kind = token[1]
        expected += kind === :alpha ? 2 :
            kind === :int || kind === :str || kind === :float ? 1 : 0
    end
    length(args) == expected || throw(HolError("format: bad argument count"))
    next = 1
    for token in tokens
        kind = token[1]
        if kind === :lit
            _ml_emit(target, token[2])
        elseif kind === :char
            _ml_emit_char(target, token[2])
        elseif kind === :flush
            _ml_emit_flush(target)
        elseif kind === :alpha
            # Formatter/channel printers write to `target`; `sprintf`-style
            # printers return the string instead.
            result = args[next](target)(args[next + 1])
            result isa String && _ml_emit(target, result)
            next += 2
        else
            _ml_emit(target, _ml_convert(token, args[next]))
            next += 1
        end
    end
    nothing
end

ml_format_printf_tokens(tokens::Tuple, args::Tuple) =
    _ml_render(ml_format_std_formatter(), tokens, args)
function ml_format_sprintf_tokens(tokens::Tuple, args::Tuple)
    buffer = IOBuffer()
    f = MLFormatter(buffer)
    _ml_render(f, tokens, args)
    _pp_flush_queue!(f, false)
    String(take!(buffer))
end
ml_printf_printf_tokens(tokens::Tuple, args::Tuple) = _ml_render(stdout, tokens, args)
# Without break hints a formatter emits text verbatim, so `Printf.sprintf`
# coincides with `Format.sprintf`.
ml_printf_sprintf_tokens(tokens::Tuple, args::Tuple) = ml_format_sprintf_tokens(tokens, args)
