# =============================================================================
# Runtime modules for specialised applications of OCaml's `Stdlib.Map.Make` and
# `Stdlib.Set.Make`. Included into `Port` after runtime.jl and stdlib.jl.
#
# Translation of `map.ml` and `set.ml` from the OCaml 5.5 standard library.
# Copyright 1996 Institut National de Recherche en Informatique et en
# Automatique. All rights reserved. Distributed under the terms of the GNU
# Lesser General Public License version 2.1, with the special exception on
# linking described in the OCaml LICENSE file.
#
# The AVL algorithms are kept exactly, so tree shapes, and with them the order
# in which callbacks run, agree with OCaml. Every operation is unary-curried:
# generated code calls `m.add(k)(v)(map)`, and callbacks and the comparator are
# applied the same way (`cmp(x)(y)`).
# =============================================================================

# -----------------------------------------------------------------------------
# Currying adapters. Fields are untyped so that partial application does not
# specialise on argument types.
# -----------------------------------------------------------------------------

struct StdMapCurry2 <: Function
    f
end
struct StdMapCurry2A <: Function
    f
    a
end
(c::StdMapCurry2)(a) = (@nospecialize a; StdMapCurry2A(c.f, a))
(c::StdMapCurry2A)(b) = (@nospecialize b; c.f(c.a, b))

struct StdMapCurry3 <: Function
    f
end
struct StdMapCurry3A <: Function
    f
    a
end
struct StdMapCurry3B <: Function
    f
    a
    b
end
(c::StdMapCurry3)(a) = (@nospecialize a; StdMapCurry3A(c.f, a))
(c::StdMapCurry3A)(b) = (@nospecialize b; StdMapCurry3B(c.f, c.a, b))
(c::StdMapCurry3B)(x) = (@nospecialize x; c.f(c.a, c.b, x))

# -----------------------------------------------------------------------------
# Maps
# -----------------------------------------------------------------------------

struct StdMapEmpty end

# Mutable only so that `===` is OCaml physical equality; never mutated.
mutable struct StdMapNode
    const l::Union{StdMapEmpty,StdMapNode}
    const k
    const v
    const r::Union{StdMapEmpty,StdMapNode}
    const h::Int
end

const STD_MAP_EMPTY = StdMapEmpty()

# Polymorphic comparison and hashing of map values, as on the OCaml variant.
ml_tag(::StdMapEmpty) = 0
ml_tag(::StdMapNode) = 1
ml_fields(::StdMapEmpty) = ()
ml_fields(m::StdMapNode) = (m.l, m.k, m.v, m.r, m.h)

_std_map_height(m) = m isa StdMapNode ? m.h : 0

_std_map_create(l, k, v, r) =
    (@nospecialize(l, k, v, r);
     StdMapNode(l, k, v, r, max(_std_map_height(l), _std_map_height(r)) + 1))

_std_map_singleton(k, v) =
    (@nospecialize(k, v); StdMapNode(STD_MAP_EMPTY, k, v, STD_MAP_EMPTY, 1))

function _std_map_bal(l, k, v, r)
    @nospecialize l k v r
    hl = _std_map_height(l)
    hr = _std_map_height(r)
    # Each rotation pivot is strictly taller than its sibling, hence nonempty.
    if l isa StdMapNode && hl > hr + 2
        ll, lr = l.l, l.r
        _std_map_height(ll) >= _std_map_height(lr) &&
            return _std_map_create(ll, l.k, l.v, _std_map_create(lr, k, v, r))
        lr::StdMapNode
        return _std_map_create(_std_map_create(ll, l.k, l.v, lr.l), lr.k, lr.v,
                               _std_map_create(lr.r, k, v, r))
    elseif r isa StdMapNode && hr > hl + 2
        rl, rr = r.l, r.r
        _std_map_height(rr) >= _std_map_height(rl) &&
            return _std_map_create(_std_map_create(l, k, v, rl), r.k, r.v, rr)
        rl::StdMapNode
        return _std_map_create(_std_map_create(l, k, v, rl.l), rl.k, rl.v,
                               _std_map_create(rl.r, r.k, r.v, rr))
    end
    StdMapNode(l, k, v, r, max(hl, hr) + 1)
end

_std_map_is_empty(m) = m isa StdMapEmpty

function _std_map_add(cmp, k, v, m)
    @nospecialize cmp k v
    m isa StdMapEmpty && return _std_map_singleton(k, v)
    c = cmp(k)(m.k)::Int
    if c == 0
        return m.v === v ? m : StdMapNode(m.l, k, v, m.r, m.h)
    elseif c < 0
        l = _std_map_add(cmp, k, v, m.l)
        return l === m.l ? m : _std_map_bal(l, m.k, m.v, m.r)
    end
    r = _std_map_add(cmp, k, v, m.r)
    r === m.r ? m : _std_map_bal(m.l, m.k, m.v, r)
end

function _std_map_find_node(cmp, k, m)
    @nospecialize cmp k
    while m isa StdMapNode
        c = cmp(k)(m.k)::Int
        c == 0 && return m
        m = c < 0 ? m.l : m.r
    end
    nothing
end

function _std_map_find(cmp, k, m)
    @nospecialize cmp k
    node = _std_map_find_node(cmp, k, m)
    node === nothing && throw(Not_found())
    node.v
end

function _std_map_find_opt(cmp, k, m)
    @nospecialize cmp k
    node = _std_map_find_node(cmp, k, m)
    node === nothing ? nothing : Some(node.v)
end

_std_map_mem(cmp, k, m) =
    (@nospecialize(cmp, k, m); _std_map_find_node(cmp, k, m) !== nothing)

function _std_map_min_binding(m)
    m isa StdMapEmpty && throw(Not_found())
    while m.l isa StdMapNode
        m = m.l
    end
    (m.k, m.v)
end

function _std_map_max_binding(m)
    m isa StdMapEmpty && throw(Not_found())
    while m.r isa StdMapNode
        m = m.r
    end
    (m.k, m.v)
end

function _std_map_remove_min(m)
    m.l isa StdMapEmpty && return m.r
    _std_map_bal(_std_map_remove_min(m.l), m.k, m.v, m.r)
end

# Join two adjacent subtrees whose heights differ by at most 2.
function _std_map_glue(t1, t2)
    @nospecialize t1 t2
    t1 isa StdMapEmpty && return t2
    t2 isa StdMapEmpty && return t1
    k, v = _std_map_min_binding(t2)
    _std_map_bal(t1, k, v, _std_map_remove_min(t2))
end

function _std_map_remove(cmp, k, m)
    @nospecialize cmp k
    m isa StdMapEmpty && return m
    c = cmp(k)(m.k)::Int
    if c == 0
        return _std_map_glue(m.l, m.r)
    elseif c < 0
        l = _std_map_remove(cmp, k, m.l)
        return l === m.l ? m : _std_map_bal(l, m.k, m.v, m.r)
    end
    r = _std_map_remove(cmp, k, m.r)
    r === m.r ? m : _std_map_bal(m.l, m.k, m.v, r)
end

function _std_map_update(cmp, k, f, m)
    @nospecialize cmp k f
    if m isa StdMapEmpty
        o = f(nothing)
        return o === nothing ? m : _std_map_singleton(k, o.value)
    end
    c = cmp(k)(m.k)::Int
    if c == 0
        o = f(Some(m.v))
        o === nothing && return _std_map_glue(m.l, m.r)
        return m.v === o.value ? m : StdMapNode(m.l, k, o.value, m.r, m.h)
    elseif c < 0
        l = _std_map_update(cmp, k, f, m.l)
        return l === m.l ? m : _std_map_bal(l, m.k, m.v, m.r)
    end
    r = _std_map_update(cmp, k, f, m.r)
    r === m.r ? m : _std_map_bal(m.l, m.k, m.v, r)
end

# `_add_min`/`_add_max` require `k` to lie outside the keys of `m`.
function _std_map_add_min(k, v, m)
    @nospecialize k v
    m isa StdMapEmpty && return _std_map_singleton(k, v)
    _std_map_bal(_std_map_add_min(k, v, m.l), m.k, m.v, m.r)
end

function _std_map_add_max(k, v, m)
    @nospecialize k v
    m isa StdMapEmpty && return _std_map_singleton(k, v)
    _std_map_bal(m.l, m.k, m.v, _std_map_add_max(k, v, m.r))
end

# Balanced join of `l < k < r` without assumptions on the heights.
function _std_map_join(l, k, v, r)
    @nospecialize l k v r
    l isa StdMapEmpty && return _std_map_add_min(k, v, r)
    r isa StdMapEmpty && return _std_map_add_max(k, v, l)
    l.h > r.h + 2 && return _std_map_bal(l.l, l.k, l.v, _std_map_join(l.r, k, v, r))
    r.h > l.h + 2 && return _std_map_bal(_std_map_join(l, k, v, r.l), r.k, r.v, r.r)
    _std_map_create(l, k, v, r)
end

function _std_map_concat(t1, t2)
    @nospecialize t1 t2
    t1 isa StdMapEmpty && return t2
    t2 isa StdMapEmpty && return t1
    k, v = _std_map_min_binding(t2)
    _std_map_join(t1, k, v, _std_map_remove_min(t2))
end

# `o` is an OCaml option: the binding is kept only when it is `Some`.
_std_map_concat_or_join(l, k, o, r) =
    (@nospecialize(l, k, o, r);
     o === nothing ? _std_map_concat(l, r) : _std_map_join(l, k, o.value, r))

function _std_map_split(cmp, k, m)
    @nospecialize cmp k
    m isa StdMapEmpty && return (m, nothing, m)
    c = cmp(k)(m.k)::Int
    if c == 0
        return (m.l, Some(m.v), m.r)
    elseif c < 0
        ll, found, rl = _std_map_split(cmp, k, m.l)
        return (ll, found, _std_map_join(rl, m.k, m.v, m.r))
    end
    lr, found, rr = _std_map_split(cmp, k, m.r)
    (_std_map_join(m.l, m.k, m.v, lr), found, rr)
end

# The right-to-left evaluation of the recursive calls and `f` matches OCaml
# bytecode, which evaluates the arguments of `concat_or_join` in that order.
function _std_map_merge(cmp, f, s1, s2)
    @nospecialize cmp f
    if s1 isa StdMapNode && s1.h >= _std_map_height(s2)
        l2, d2, r2 = _std_map_split(cmp, s1.k, s2)
        r = _std_map_merge(cmp, f, s1.r, r2)
        o = f(s1.k)(Some(s1.v))(d2)
        l = _std_map_merge(cmp, f, s1.l, l2)
        return _std_map_concat_or_join(l, s1.k, o, r)
    elseif s2 isa StdMapNode
        l1, d1, r1 = _std_map_split(cmp, s2.k, s1)
        r = _std_map_merge(cmp, f, r1, s2.r)
        o = f(s2.k)(d1)(Some(s2.v))
        l = _std_map_merge(cmp, f, l1, s2.l)
        return _std_map_concat_or_join(l, s2.k, o, r)
    end
    STD_MAP_EMPTY
end

function _std_map_union(cmp, f, s1, s2)
    @nospecialize cmp f
    s1 isa StdMapEmpty && return s2
    s2 isa StdMapEmpty && return s1
    if s1.h >= s2.h
        l2, d2, r2 = _std_map_split(cmp, s1.k, s2)
        l = _std_map_union(cmp, f, s1.l, l2)
        r = _std_map_union(cmp, f, s1.r, r2)
        d2 === nothing && return _std_map_join(l, s1.k, s1.v, r)
        return _std_map_concat_or_join(l, s1.k, f(s1.k)(s1.v)(d2.value), r)
    end
    l1, d1, r1 = _std_map_split(cmp, s2.k, s1)
    l = _std_map_union(cmp, f, l1, s2.l)
    r = _std_map_union(cmp, f, r1, s2.r)
    d1 === nothing && return _std_map_join(l, s2.k, s2.v, r)
    _std_map_concat_or_join(l, s2.k, f(s2.k)(d1.value)(s2.v), r)
end

function _std_map_iter(f, m)
    @nospecialize f
    while m isa StdMapNode
        _std_map_iter(f, m.l)
        f(m.k)(m.v)
        m = m.r
    end
    nothing
end

function _std_map_fold(f, m, acc)
    @nospecialize f
    while m isa StdMapNode
        left = _std_map_fold(f, m.l, acc)
        acc = f(m.k)(m.v)(left)
        m = m.r
    end
    acc
end

function _std_map_map(f, m)
    @nospecialize f
    m isa StdMapEmpty && return m
    l = _std_map_map(f, m.l)
    v = f(m.v)
    r = _std_map_map(f, m.r)
    StdMapNode(l, m.k, v, r, m.h)
end

function _std_map_mapi(f, m)
    @nospecialize f
    m isa StdMapEmpty && return m
    l = _std_map_mapi(f, m.l)
    v = f(m.k)(m.v)
    r = _std_map_mapi(f, m.r)
    StdMapNode(l, m.k, v, r, m.h)
end

# `for_all` and `exists` visit the root before the subtrees, as OCaml does.
function _std_map_for_all(p, m)
    @nospecialize p m
    return m isa StdMapEmpty ||
        (p(m.k)(m.v)::Bool && _std_map_for_all(p, m.l) && _std_map_for_all(p, m.r))
end

function _std_map_exists(p, m)
    @nospecialize p m
    return m isa StdMapNode &&
        (p(m.k)(m.v)::Bool || _std_map_exists(p, m.l) || _std_map_exists(p, m.r))
end

function _std_map_filter(p, m)
    @nospecialize p
    m isa StdMapEmpty && return m
    l = _std_map_filter(p, m.l)
    keep = p(m.k)(m.v)::Bool
    r = _std_map_filter(p, m.r)
    keep || return _std_map_concat(l, r)
    l === m.l && r === m.r ? m : _std_map_join(l, m.k, m.v, r)
end

function _std_map_partition(p, m)
    @nospecialize p
    m isa StdMapEmpty && return (m, m)
    lt, lf = _std_map_partition(p, m.l)
    keep = p(m.k)(m.v)::Bool
    rt, rf = _std_map_partition(p, m.r)
    keep && return (_std_map_join(lt, m.k, m.v, rt), _std_map_concat(lf, rf))
    (_std_map_concat(lt, rt), _std_map_join(lf, m.k, m.v, rf))
end

# In-order enumeration as an explicit stack of pending nodes.
function _std_map_push_left!(stack::Vector{StdMapNode}, m)
    while m isa StdMapNode
        push!(stack, m)
        m = m.l
    end
    stack
end

function _std_map_compare(cmp, vcmp, m1, m2)
    @nospecialize cmp vcmp
    e1 = _std_map_push_left!(StdMapNode[], m1)
    e2 = _std_map_push_left!(StdMapNode[], m2)
    while !isempty(e1) && !isempty(e2)
        n1 = pop!(e1)
        n2 = pop!(e2)
        c = cmp(n1.k)(n2.k)::Int
        c != 0 && return c
        c = vcmp(n1.v)(n2.v)::Int
        c != 0 && return c
        _std_map_push_left!(e1, n1.r)
        _std_map_push_left!(e2, n2.r)
    end
    isempty(e1) ? (isempty(e2) ? 0 : -1) : 1
end

function _std_map_equal(cmp, veq, m1, m2)
    @nospecialize cmp veq
    e1 = _std_map_push_left!(StdMapNode[], m1)
    e2 = _std_map_push_left!(StdMapNode[], m2)
    while !isempty(e1) && !isempty(e2)
        n1 = pop!(e1)
        n2 = pop!(e2)
        (cmp(n1.k)(n2.k)::Int == 0 && veq(n1.v)(n2.v)::Bool) || return false
        _std_map_push_left!(e1, n1.r)
        _std_map_push_left!(e2, n2.r)
    end
    isempty(e1) && isempty(e2)
end

function _std_map_cardinal(m)
    n = 0
    while m isa StdMapNode
        n += _std_map_cardinal(m.l) + 1
        m = m.r
    end
    n
end

function _std_map_bindings(m, acc::PList=NIL)
    while m isa StdMapNode
        acc = PCons((m.k, m.v), _std_map_bindings(m.r, acc))
        m = m.l
    end
    acc
end

function _std_map_of_list(cmp, l)
    @nospecialize cmp
    m = STD_MAP_EMPTY
    while l isa PCons
        k, v = l.head
        m = _std_map_add(cmp, k, v, m)
        l = l.tail
    end
    m
end

struct StdMapModule
    empty
    is_empty
    singleton
    cardinal
    mem
    find
    find_opt
    add
    update
    remove
    merge
    union
    bindings
    of_list
    min_binding
    max_binding
    choose
    iter
    fold
    map
    mapi
    filter
    partition
    for_all
    exists
    equal
    compare
end

function ml_std_map_make(cmp)
    @nospecialize cmp
    StdMapModule(
        STD_MAP_EMPTY,
        _std_map_is_empty,
        StdMapCurry2(_std_map_singleton),
        _std_map_cardinal,
        StdMapCurry2((k, m) -> _std_map_mem(cmp, k, m)),
        StdMapCurry2((k, m) -> _std_map_find(cmp, k, m)),
        StdMapCurry2((k, m) -> _std_map_find_opt(cmp, k, m)),
        StdMapCurry3((k, v, m) -> _std_map_add(cmp, k, v, m)),
        StdMapCurry3((k, f, m) -> _std_map_update(cmp, k, f, m)),
        StdMapCurry2((k, m) -> _std_map_remove(cmp, k, m)),
        StdMapCurry3((f, m1, m2) -> _std_map_merge(cmp, f, m1, m2)),
        StdMapCurry3((f, m1, m2) -> _std_map_union(cmp, f, m1, m2)),
        _std_map_bindings,
        l -> _std_map_of_list(cmp, l),
        _std_map_min_binding,
        _std_map_max_binding,
        _std_map_min_binding,
        StdMapCurry2(_std_map_iter),
        StdMapCurry3(_std_map_fold),
        StdMapCurry2(_std_map_map),
        StdMapCurry2(_std_map_mapi),
        StdMapCurry2(_std_map_filter),
        StdMapCurry2(_std_map_partition),
        StdMapCurry2(_std_map_for_all),
        StdMapCurry2(_std_map_exists),
        StdMapCurry3((veq, m1, m2) -> _std_map_equal(cmp, veq, m1, m2)),
        StdMapCurry3((vcmp, m1, m2) -> _std_map_compare(cmp, vcmp, m1, m2)),
    )
end

# -----------------------------------------------------------------------------
# Sets
# -----------------------------------------------------------------------------

struct StdSetEmpty end

# Mutable only so that `===` is OCaml physical equality; never mutated.
mutable struct StdSetNode
    const l::Union{StdSetEmpty,StdSetNode}
    const v
    const r::Union{StdSetEmpty,StdSetNode}
    const h::Int
end

const STD_SET_EMPTY = StdSetEmpty()

ml_tag(::StdSetEmpty) = 0
ml_tag(::StdSetNode) = 1
ml_fields(::StdSetEmpty) = ()
ml_fields(s::StdSetNode) = (s.l, s.v, s.r, s.h)

_std_set_height(s) = s isa StdSetNode ? s.h : 0

_std_set_create(l, v, r) =
    StdSetNode(l, v, r, max(_std_set_height(l), _std_set_height(r)) + 1)

_std_set_singleton(v) = StdSetNode(STD_SET_EMPTY, v, STD_SET_EMPTY, 1)

function _std_set_bal(l, v, r)
    hl = _std_set_height(l)
    hr = _std_set_height(r)
    if l isa StdSetNode && hl > hr + 2
        ll, lr = l.l, l.r
        _std_set_height(ll) >= _std_set_height(lr) &&
            return _std_set_create(ll, l.v, _std_set_create(lr, v, r))
        lr::StdSetNode
        return _std_set_create(_std_set_create(ll, l.v, lr.l), lr.v,
                               _std_set_create(lr.r, v, r))
    elseif r isa StdSetNode && hr > hl + 2
        rl, rr = r.l, r.r
        _std_set_height(rr) >= _std_set_height(rl) &&
            return _std_set_create(_std_set_create(l, v, rl), r.v, rr)
        rl::StdSetNode
        return _std_set_create(_std_set_create(l, v, rl.l), rl.v,
                               _std_set_create(rl.r, r.v, rr))
    end
    StdSetNode(l, v, r, max(hl, hr) + 1)
end

_std_set_is_empty(s) = s isa StdSetEmpty

function _std_set_add(cmp, x, s)
    @nospecialize cmp x
    s isa StdSetEmpty && return _std_set_singleton(x)
    c = cmp(x)(s.v)::Int
    if c == 0
        return s
    elseif c < 0
        l = _std_set_add(cmp, x, s.l)
        return l === s.l ? s : _std_set_bal(l, s.v, s.r)
    end
    r = _std_set_add(cmp, x, s.r)
    r === s.r ? s : _std_set_bal(s.l, s.v, r)
end

function _std_set_find_node(cmp, x, s)
    @nospecialize cmp x
    while s isa StdSetNode
        c = cmp(x)(s.v)::Int
        c == 0 && return s
        s = c < 0 ? s.l : s.r
    end
    nothing
end

_std_set_mem(cmp, x, s) =
    (@nospecialize(cmp, x, s); _std_set_find_node(cmp, x, s) !== nothing)

function _std_set_find(cmp, x, s)
    @nospecialize cmp x
    node = _std_set_find_node(cmp, x, s)
    node === nothing && throw(Not_found())
    node.v
end

function _std_set_find_opt(cmp, x, s)
    @nospecialize cmp x
    node = _std_set_find_node(cmp, x, s)
    node === nothing ? nothing : Some(node.v)
end

function _std_set_min_elt(s)
    s isa StdSetEmpty && throw(Not_found())
    while s.l isa StdSetNode
        s = s.l
    end
    s.v
end

function _std_set_max_elt(s)
    s isa StdSetEmpty && throw(Not_found())
    while s.r isa StdSetNode
        s = s.r
    end
    s.v
end

# `_add_min`/`_add_max` require `x` to lie outside the elements of `s`.
function _std_set_add_min(x, s)
    @nospecialize x
    s isa StdSetEmpty && return _std_set_singleton(x)
    _std_set_bal(_std_set_add_min(x, s.l), s.v, s.r)
end

function _std_set_add_max(x, s)
    @nospecialize x
    s isa StdSetEmpty && return _std_set_singleton(x)
    _std_set_bal(s.l, s.v, _std_set_add_max(x, s.r))
end

# Balanced join of `l < v < r` without assumptions on the heights.
function _std_set_join(l, v, r)
    @nospecialize l v r
    l isa StdSetEmpty && return _std_set_add_min(v, r)
    r isa StdSetEmpty && return _std_set_add_max(v, l)
    l.h > r.h + 2 && return _std_set_bal(l.l, l.v, _std_set_join(l.r, v, r))
    r.h > l.h + 2 && return _std_set_bal(_std_set_join(l, v, r.l), r.v, r.r)
    _std_set_create(l, v, r)
end

function _std_set_remove_min(s)
    s.l isa StdSetEmpty && return s.r
    _std_set_bal(_std_set_remove_min(s.l), s.v, s.r)
end

# Join two adjacent subtrees whose heights differ by at most 2.
function _std_set_glue(t1, t2)
    @nospecialize t1 t2
    t1 isa StdSetEmpty && return t2
    t2 isa StdSetEmpty && return t1
    _std_set_bal(t1, _std_set_min_elt(t2), _std_set_remove_min(t2))
end

function _std_set_concat(t1, t2)
    @nospecialize t1 t2
    t1 isa StdSetEmpty && return t2
    t2 isa StdSetEmpty && return t1
    _std_set_join(t1, _std_set_min_elt(t2), _std_set_remove_min(t2))
end

function _std_set_remove(cmp, x, s)
    @nospecialize cmp x
    s isa StdSetEmpty && return s
    c = cmp(x)(s.v)::Int
    if c == 0
        return _std_set_glue(s.l, s.r)
    elseif c < 0
        l = _std_set_remove(cmp, x, s.l)
        return l === s.l ? s : _std_set_bal(l, s.v, s.r)
    end
    r = _std_set_remove(cmp, x, s.r)
    r === s.r ? s : _std_set_bal(s.l, s.v, r)
end

function _std_set_split(cmp, x, s)
    @nospecialize cmp x
    s isa StdSetEmpty && return (s, false, s)
    c = cmp(x)(s.v)::Int
    if c == 0
        return (s.l, true, s.r)
    elseif c < 0
        ll, found, rl = _std_set_split(cmp, x, s.l)
        return (ll, found, _std_set_join(rl, s.v, s.r))
    end
    lr, found, rr = _std_set_split(cmp, x, s.r)
    (_std_set_join(s.l, s.v, lr), found, rr)
end

function _std_set_union(cmp, s1, s2)
    @nospecialize cmp
    s1 isa StdSetEmpty && return s2
    s2 isa StdSetEmpty && return s1
    if s1.h >= s2.h
        s2.h == 1 && return _std_set_add(cmp, s2.v, s1)
        l2, _, r2 = _std_set_split(cmp, s1.v, s2)
        return _std_set_join(_std_set_union(cmp, s1.l, l2), s1.v,
                             _std_set_union(cmp, s1.r, r2))
    end
    s1.h == 1 && return _std_set_add(cmp, s1.v, s2)
    l1, _, r1 = _std_set_split(cmp, s2.v, s1)
    _std_set_join(_std_set_union(cmp, l1, s2.l), s2.v, _std_set_union(cmp, r1, s2.r))
end

function _std_set_inter(cmp, s1, s2)
    @nospecialize cmp
    s1 isa StdSetEmpty && return s1
    s2 isa StdSetEmpty && return s2
    l2, found, r2 = _std_set_split(cmp, s1.v, s2)
    l = _std_set_inter(cmp, s1.l, l2)
    r = _std_set_inter(cmp, s1.r, r2)
    found ? _std_set_join(l, s1.v, r) : _std_set_concat(l, r)
end

function _std_set_diff(cmp, s1, s2)
    @nospecialize cmp
    (s1 isa StdSetEmpty || s2 isa StdSetEmpty) && return s1
    l2, found, r2 = _std_set_split(cmp, s1.v, s2)
    l = _std_set_diff(cmp, s1.l, l2)
    r = _std_set_diff(cmp, s1.r, r2)
    found ? _std_set_concat(l, r) : _std_set_join(l, s1.v, r)
end

function _std_set_subset(cmp, s1, s2)
    @nospecialize cmp
    s1 isa StdSetEmpty && return true
    s2 isa StdSetEmpty && return false
    c = cmp(s1.v)(s2.v)::Int
    if c == 0
        return _std_set_subset(cmp, s1.l, s2.l) && _std_set_subset(cmp, s1.r, s2.r)
    elseif c < 0
        # The height-0 node is a temporary view that is never stored in a set.
        return _std_set_subset(cmp, StdSetNode(s1.l, s1.v, STD_SET_EMPTY, 0), s2.l) &&
               _std_set_subset(cmp, s1.r, s2)
    end
    _std_set_subset(cmp, StdSetNode(STD_SET_EMPTY, s1.v, s1.r, 0), s2.r) &&
        _std_set_subset(cmp, s1.l, s2)
end

function _std_set_push_left!(stack::Vector{StdSetNode}, s)
    while s isa StdSetNode
        push!(stack, s)
        s = s.l
    end
    stack
end

# Lexicographic comparison of the ascending element sequences.
function _std_set_compare(cmp, s1, s2)
    @nospecialize cmp
    e1 = _std_set_push_left!(StdSetNode[], s1)
    e2 = _std_set_push_left!(StdSetNode[], s2)
    while !isempty(e1) && !isempty(e2)
        n1 = pop!(e1)
        n2 = pop!(e2)
        c = cmp(n1.v)(n2.v)::Int
        c != 0 && return c
        _std_set_push_left!(e1, n1.r)
        _std_set_push_left!(e2, n2.r)
    end
    isempty(e1) ? (isempty(e2) ? 0 : -1) : 1
end

function _std_set_iter(f, s)
    @nospecialize f
    while s isa StdSetNode
        _std_set_iter(f, s.l)
        f(s.v)
        s = s.r
    end
    nothing
end

function _std_set_fold(f, s, acc)
    @nospecialize f
    while s isa StdSetNode
        left = _std_set_fold(f, s.l, acc)
        acc = f(s.v)(left)
        s = s.r
    end
    acc
end

function _std_set_for_all(p, s)
    @nospecialize p s
    return s isa StdSetEmpty ||
        (p(s.v)::Bool && _std_set_for_all(p, s.l) && _std_set_for_all(p, s.r))
end

function _std_set_exists(p, s)
    @nospecialize p s
    return s isa StdSetNode &&
        (p(s.v)::Bool || _std_set_exists(p, s.l) || _std_set_exists(p, s.r))
end

function _std_set_filter(p, s)
    @nospecialize p
    s isa StdSetEmpty && return s
    l = _std_set_filter(p, s.l)
    keep = p(s.v)::Bool
    r = _std_set_filter(p, s.r)
    keep || return _std_set_concat(l, r)
    l === s.l && r === s.r ? s : _std_set_join(l, s.v, r)
end

function _std_set_partition(p, s)
    @nospecialize p
    s isa StdSetEmpty && return (s, s)
    lt, lf = _std_set_partition(p, s.l)
    keep = p(s.v)::Bool
    rt, rf = _std_set_partition(p, s.r)
    keep && return (_std_set_join(lt, s.v, rt), _std_set_concat(lf, rf))
    (_std_set_concat(lt, rt), _std_set_join(lf, s.v, rf))
end

function _std_set_cardinal(s)
    n = 0
    while s isa StdSetNode
        n += _std_set_cardinal(s.l) + 1
        s = s.r
    end
    n
end

function _std_set_elements(s, acc::PList=NIL)
    while s isa StdSetNode
        acc = PCons(s.v, _std_set_elements(s.r, acc))
        s = s.l
    end
    acc
end

struct StdSetModule
    empty
    is_empty
    singleton
    cardinal
    mem
    find
    find_opt
    add
    remove
    union
    inter
    diff
    subset
    elements
    min_elt
    max_elt
    choose
    iter
    fold
    filter
    partition
    for_all
    exists
    equal
    compare
end

function ml_std_set_make(cmp)
    @nospecialize cmp
    StdSetModule(
        STD_SET_EMPTY,
        _std_set_is_empty,
        _std_set_singleton,
        _std_set_cardinal,
        StdMapCurry2((x, s) -> _std_set_mem(cmp, x, s)),
        StdMapCurry2((x, s) -> _std_set_find(cmp, x, s)),
        StdMapCurry2((x, s) -> _std_set_find_opt(cmp, x, s)),
        StdMapCurry2((x, s) -> _std_set_add(cmp, x, s)),
        StdMapCurry2((x, s) -> _std_set_remove(cmp, x, s)),
        StdMapCurry2((s1, s2) -> _std_set_union(cmp, s1, s2)),
        StdMapCurry2((s1, s2) -> _std_set_inter(cmp, s1, s2)),
        StdMapCurry2((s1, s2) -> _std_set_diff(cmp, s1, s2)),
        StdMapCurry2((s1, s2) -> _std_set_subset(cmp, s1, s2)),
        _std_set_elements,
        _std_set_min_elt,
        _std_set_max_elt,
        _std_set_min_elt,
        StdMapCurry2(_std_set_iter),
        StdMapCurry3(_std_set_fold),
        StdMapCurry2(_std_set_filter),
        StdMapCurry2(_std_set_partition),
        StdMapCurry2(_std_set_for_all),
        StdMapCurry2(_std_set_exists),
        StdMapCurry2((s1, s2) -> _std_set_compare(cmp, s1, s2) == 0),
        StdMapCurry2((s1, s2) -> _std_set_compare(cmp, s1, s2)),
    )
end
