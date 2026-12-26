# Generated from HOL Light source `meson.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# Type and constructor declarations from meson.ml
struct _E30 <: MLException end
const _Es31 = _E30()
ml_tag(::_E30) = 1000004
ml_fields(::_E30) = ()
mutable struct _C32
    f1;
end
ml_tag(::_C32) = 1000000
ml_fields(x::_C32) = (x.f1)
mutable struct _C33
    f1;
    f2;
end
ml_tag(::_C33) = 1000001
ml_fields(x::_C33) = (x.f1, x.f2)
mutable struct _C34
    f1;
end
ml_tag(::_C34) = 1000000
ml_fields(x::_C34) = (x.f1)
mutable struct _C35
    f1;
    f2;
end
ml_tag(::_C35) = 1000001
ml_fields(x::_C35) = (x.f1, x.f2)
mutable struct _C36
    f1;
    f2;
end
ml_tag(::_C36) = 1000002
ml_fields(x::_C36) = (x.f1, x.f2)
mutable struct _C37
    f1;
    f2;
end
ml_tag(::_C37) = 1000003
ml_fields(x::_C37) = (x.f1, x.f2)
mutable struct _C38
    f1;
    f2;
    f3;
    f4;
    f5;
end
ml_tag(::_C38) = 1000000
ml_fields(x::_C38) = (x.f1, x.f2, x.f3, x.f4, x.f5)
mutable struct _R39
    f1;
    f2;
end
ml_tag(::_R39) = 0
ml_fields(x::_R39) = (x.f1, x.f2)
# source meson.ml:16:446514
const t15704_g = let
    ml_ref(false)
end
# source meson.ml:18:446595
const t15705_g = let
    ml_ref(true)
end
# source meson.ml:20:446676
const t15706_g = let
    ml_ref(1)
end
# source meson.ml:22:446757
const t15707_g = let
    ml_ref(3)
end
# source meson.ml:24:446838
const t15708_g = let
    ml_ref(false)
end
# source meson.ml:26:446919
const t15709_g = let
    ml_ref(8)
end
# source meson.ml:28:447000
const t15710_g = let
    ml_ref(false)
end
# source meson.ml:34:447332
# source meson.ml:41:447660
# source meson.ml:44:447736
# source meson.ml:46:447775
# source meson.ml:55:448185
# source meson.ml:63:448539
const t15711_g = let
    10000
end
const t15712_g = let
    ml_ref(0)
end
function t15713_g(t15714_a)
    Base.Experimental.@force_compile
    @nospecialize t15714_a
    l15715_p = getfield((t15714_a), 1)
    l15716_a = getfield((t15714_a), 2)
    t15717_tp = ml_ineg(l15715_p)
    return (t15717_tp, l15716_a)
end
function t15718_g(t15719_a, t15720_a)
    Base.Experimental.@force_compile
    @nospecialize t15719_a
    @nospecialize t15720_a
    t15721_cell = MLRef(nothing)
    t15721_cell[] = (t15722_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15722_a
        t15723_ifr = nothing
        if (ml_phys_eq(t15722_a, t15720_a))
            t15723_ifr = ml_raise(_Es2)
        else
            t15724_scrut = t15722_a
            t15725_m = nothing
            t15726_md = false
            if !t15726_md
                if ((t15724_scrut) isa PNil)
                    t15725_m = ml_raise(_Es2)
                    t15726_md = true
                end
            end
            if !t15726_md
                l15728_h = nothing
                l15727_t = nothing
                if ((t15724_scrut) isa PCons)
                    l15728_h = getfield((t15724_scrut), :head)
                    l15727_t = getfield((t15724_scrut), :tail)
                    t15729_ifr = nothing
                    if (((t15719_a))(l15728_h))
                        t15730_tryr = nothing
                        try
                            t15732_lv = ((t15721_cell[]))(l15727_t)
                            l15733_yes = getfield((t15732_lv), 1)
                            l15734_no = getfield((t15732_lv), 2)
                            t15730_tryr = (PCons(l15728_h, l15733_yes), l15734_no)
                        catch t15735_exn
                            if !(t15735_exn isa MLException); rethrow(); end
                            t15731_tryd = false
                            if !t15731_tryd
                                if ((t15735_exn) isa _E1)
                                    t15730_tryr = (PCons(l15728_h, NIL), l15727_t)
                                    t15731_tryd = true
                                end
                            end
                            if !t15731_tryd; rethrow(); end
                        end
                        t15729_ifr = t15730_tryr
                    else
                        t15736_lv = ((t15721_cell[]))(l15727_t)
                        l15737_yes = getfield((t15736_lv), 1)
                        l15738_no = getfield((t15736_lv), 2)
                        t15729_ifr = (l15737_yes, PCons(l15728_h, l15738_no))
                    end
                    t15725_m = t15729_ifr
                    t15726_md = true
                end
            end
            if !t15726_md
                throw(Match_failure("meson.ml", 81, 6))
            end
            t15723_ifr = t15725_m
        end
    return t15723_ifr
end
    return (t15739_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15739_a
        t15740_tryr = nothing
        try
            t15740_tryr = ((t15721_cell[]))(t15739_a)
        catch t15742_exn
            if !(t15742_exn isa MLException); rethrow(); end
            t15741_tryd = false
            if !t15741_tryd
                if ((t15742_exn) isa _E1)
                    t15740_tryr = (NIL, t15739_a)
                    t15741_tryd = true
                end
            end
            if !t15741_tryd; rethrow(); end
        end
    return t15740_tryr
end
end
function t15718_g(t15743_a)
    Base.Experimental.@force_compile
    @nospecialize t15743_a
    return (t15744_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15744_a
        return t15718_g(t15743_a, t15744_a)
end
end
function t15745_g(t15746_a, t15747_a)
    Base.Experimental.@force_compile
    @nospecialize t15746_a
    @nospecialize t15747_a
    t15748_scrut = t15747_a
    t15749_m = nothing
    t15750_md = false
    if !t15750_md
        l15752_x = nothing
        l15753_y = nothing
        l15751_t = nothing
        if ((t15748_scrut) isa PCons)
            l15752_x = getfield((getfield((t15748_scrut), :head)), 1)
            l15753_y = getfield((getfield((t15748_scrut), :head)), 2)
            l15751_t = getfield((t15748_scrut), :tail)
            t15754_ifr = nothing
            if (ml_eq(l15752_x, t15746_a))
                t15754_ifr = l15753_y
            else
                t15754_ifr = t15745_g(t15746_a, l15751_t)
            end
            t15749_m = t15754_ifr
            t15750_md = true
        end
    end
    if !t15750_md
        if ((t15748_scrut) isa PNil)
            t15749_m = ml_failwith("find")
            t15750_md = true
        end
    end
    if !t15750_md
        throw(Match_failure("meson.ml", 97, 4))
    end
    return t15749_m
end
function t15745_g(t15755_a)
    Base.Experimental.@force_compile
    @nospecialize t15755_a
    return (t15756_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15756_a
        return t15745_g(t15755_a, t15756_a)
end
end
function t15757_g(t15758_a, t15759_a, t15760_a)
    Base.Experimental.@force_compile
    @nospecialize t15758_a
    @nospecialize t15759_a
    @nospecialize t15760_a
    t15761_scrut = t15759_a
    t15762_m = nothing
    t15763_md = false
    if !t15763_md
        l15765_x = nothing
        l15766_y = nothing
        l15764_t = nothing
        if ((t15761_scrut) isa PCons)
            l15765_x = getfield((getfield((t15761_scrut), :head)), 1)
            l15766_y = getfield((getfield((t15761_scrut), :head)), 2)
            l15764_t = getfield((t15761_scrut), :tail)
            t15767_ifr = nothing
            if (ml_eq(l15765_x, t15758_a))
                t15767_ifr = l15766_y
            else
                t15767_ifr = t15757_g(t15758_a, l15764_t, t15760_a)
            end
            t15762_m = t15767_ifr
            t15763_md = true
        end
    end
    if !t15763_md
        if ((t15761_scrut) isa PNil)
            t15762_m = t15760_a
            t15763_md = true
        end
    end
    if !t15763_md
        throw(Match_failure("meson.ml", 102, 4))
    end
    return t15762_m
end
function t15757_g(t15768_a)
    Base.Experimental.@force_compile
    @nospecialize t15768_a
    return (t15769_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15769_a
        return (t15770_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15770_a
        return t15757_g(t15768_a, t15769_a, t15770_a)
end
end
end
function t15771_g(t15772_a, t15773_a)
    Base.Experimental.@force_compile
    @nospecialize t15772_a
    @nospecialize t15773_a
    t15774_scrut = t15773_a
    t15775_m = nothing
    t15776_md = false
    if !t15776_md
        l15778_x = nothing
        l15779_y = nothing
        l15777_t = nothing
        if ((t15774_scrut) isa PCons)
            l15778_x = getfield((getfield((t15774_scrut), :head)), 1)
            l15779_y = getfield((getfield((t15774_scrut), :head)), 2)
            l15777_t = getfield((t15774_scrut), :tail)
            t15780_ifr = nothing
            if (ml_eq(l15779_y, t15772_a))
                t15780_ifr = l15778_x
            else
                t15780_ifr = t15771_g(t15772_a, l15777_t)
            end
            t15775_m = t15780_ifr
            t15776_md = true
        end
    end
    if !t15776_md
        if ((t15774_scrut) isa PNil)
            t15775_m = ml_failwith("find")
            t15776_md = true
        end
    end
    if !t15776_md
        throw(Match_failure("meson.ml", 107, 4))
    end
    return t15775_m
end
function t15771_g(t15781_a)
    Base.Experimental.@force_compile
    @nospecialize t15781_a
    return (t15782_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15782_a
        return t15771_g(t15781_a, t15782_a)
end
end
function t15783_g(t15785_a, t15786_a)
    Base.Experimental.@force_compile
    @nospecialize t15785_a
    @nospecialize t15786_a
    t15787_bl = ml_phys_eq(t15785_a, t15786_a)
    t15788_br = true
    if !(t15787_bl)
        t15789_scrut = (t15785_a, t15786_a)
        t15790_m = nothing
        t15791_md = false
        if !t15791_md
            l15792_x = nothing
            l15793_y = nothing
            if (((getfield((t15789_scrut), 1)) isa _C32) && ((getfield((t15789_scrut), 2)) isa _C32))
                l15792_x = getfield((getfield((t15789_scrut), 1)), :f1)
                l15793_y = getfield((getfield((t15789_scrut), 2)), :f1)
                t15790_m = ml_eq(l15792_x, l15793_y)
                t15791_md = true
            end
        end
        if !t15791_md
            l15794_f = nothing
            l15795_fargs = nothing
            l15796_g = nothing
            l15797_gargs = nothing
            if (((getfield((t15789_scrut), 1)) isa _C33) && ((getfield((t15789_scrut), 2)) isa _C33))
                l15794_f = getfield((getfield((t15789_scrut), 1)), :f1)
                l15795_fargs = getfield((getfield((t15789_scrut), 1)), :f2)
                l15796_g = getfield((getfield((t15789_scrut), 2)), :f1)
                l15797_gargs = getfield((getfield((t15789_scrut), 2)), :f2)
                t15798_bl = ml_eq(l15794_f, l15796_g)
                t15799_br = false
                if t15798_bl
                    t15799_br = t15784_g(l15795_fargs, l15797_gargs)
                end
                t15790_m = t15799_br
                t15791_md = true
            end
        end
        if !t15791_md
            t15790_m = false
            t15791_md = true
        end
        if !t15791_md
            throw(Match_failure("meson.ml", 113, 4))
        end
        t15788_br = t15790_m
    end
    return t15788_br
end
function t15783_g(t15800_a)
    Base.Experimental.@force_compile
    @nospecialize t15800_a
    return (t15801_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15801_a
        return t15783_g(t15800_a, t15801_a)
end
end
function t15784_g(t15802_a, t15803_a)
    Base.Experimental.@force_compile
    @nospecialize t15802_a
    @nospecialize t15803_a
    t15804_bl = ml_phys_eq(t15802_a, t15803_a)
    t15805_br = true
    if !(t15804_bl)
        t15806_scrut = (t15802_a, t15803_a)
        t15807_m = nothing
        t15808_md = false
        if !t15808_md
            if (((getfield((t15806_scrut), 1)) isa PNil) && ((getfield((t15806_scrut), 2)) isa PNil))
                t15807_m = true
                t15808_md = true
            end
        end
        if !t15808_md
            l15810_h1 = nothing
            l15809_t1 = nothing
            l15812_h2 = nothing
            l15811_t2 = nothing
            if (((getfield((t15806_scrut), 1)) isa PCons) && ((getfield((t15806_scrut), 2)) isa PCons))
                l15810_h1 = getfield((getfield((t15806_scrut), 1)), :head)
                l15809_t1 = getfield((getfield((t15806_scrut), 1)), :tail)
                l15812_h2 = getfield((getfield((t15806_scrut), 2)), :head)
                l15811_t2 = getfield((getfield((t15806_scrut), 2)), :tail)
                t15813_bl = t15783_g(l15810_h1, l15812_h2)
                t15814_br = false
                if t15813_bl
                    t15814_br = t15784_g(l15809_t1, l15811_t2)
                end
                t15807_m = t15814_br
                t15808_md = true
            end
        end
        if !t15808_md
            t15807_m = false
            t15808_md = true
        end
        if !t15808_md
            throw(Match_failure("meson.ml", 120, 4))
        end
        t15805_br = t15807_m
    end
    return t15805_br
end
function t15784_g(t15815_a)
    Base.Experimental.@force_compile
    @nospecialize t15815_a
    return (t15816_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15816_a
        return t15784_g(t15815_a, t15816_a)
end
end
function t15817_g(t15818_a, t15819_a)
    Base.Experimental.@force_compile
    @nospecialize t15818_a
    @nospecialize t15819_a
    t15820_bl = ml_phys_eq(t15818_a, t15819_a)
    t15821_br = true
    if !(t15820_bl)
        t15822_scrut = (t15818_a, t15819_a)
        t15823_m = nothing
        t15824_md = false
        if !t15824_md
            if (((getfield((t15822_scrut), 1)) isa PNil) && ((getfield((t15822_scrut), 2)) isa PNil))
                t15823_m = true
                t15824_md = true
            end
        end
        if !t15824_md
            l15826_t1 = nothing
            l15827_x1 = nothing
            l15825_r1 = nothing
            l15829_t2 = nothing
            l15830_x2 = nothing
            l15828_r2 = nothing
            if (((getfield((t15822_scrut), 1)) isa PCons) && ((getfield((t15822_scrut), 2)) isa PCons))
                l15826_t1 = getfield((getfield((getfield((t15822_scrut), 1)), :head)), 1)
                l15827_x1 = getfield((getfield((getfield((t15822_scrut), 1)), :head)), 2)
                l15825_r1 = getfield((getfield((t15822_scrut), 1)), :tail)
                l15829_t2 = getfield((getfield((getfield((t15822_scrut), 2)), :head)), 1)
                l15830_x2 = getfield((getfield((getfield((t15822_scrut), 2)), :head)), 2)
                l15828_r2 = getfield((getfield((t15822_scrut), 2)), :tail)
                t15831_bl = ml_eq(l15827_x1, l15830_x2)
                t15832_br = false
                if t15831_bl
                    t15833_bl = t15783_g(l15826_t1, l15829_t2)
                    t15834_br = false
                    if t15833_bl
                        t15834_br = t15817_g(l15825_r1, l15828_r2)
                    end
                    t15832_br = t15834_br
                end
                t15823_m = t15832_br
                t15824_md = true
            end
        end
        if !t15824_md
            t15823_m = false
            t15824_md = true
        end
        if !t15824_md
            throw(Match_failure("meson.ml", 133, 4))
        end
        t15821_br = t15823_m
    end
    return t15821_br
end
function t15817_g(t15835_a)
    Base.Experimental.@force_compile
    @nospecialize t15835_a
    return (t15836_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15836_a
        return t15817_g(t15835_a, t15836_a)
end
end
const t15837_g = let
    _C32(-1)
end
function t15838_g(t15839_a, t15840_a)
    Base.Experimental.@force_compile
    @nospecialize t15839_a
    @nospecialize t15840_a
    t15841_scrut = t15840_a
    t15842_m = nothing
    t15843_md = false
    if !t15843_md
        l15845_t = nothing
        l15846_y = nothing
        l15844_rest = nothing
        if ((t15841_scrut) isa PCons)
            l15845_t = getfield((getfield((t15841_scrut), :head)), 1)
            l15846_y = getfield((getfield((t15841_scrut), :head)), 2)
            l15844_rest = getfield((t15841_scrut), :tail)
            t15847_ifr = nothing
            if (ml_eq(l15846_y, t15839_a))
                t15847_ifr = l15845_t
            else
                t15847_ifr = t15838_g(t15839_a, l15844_rest)
            end
            t15842_m = t15847_ifr
            t15843_md = true
        end
    end
    if !t15843_md
        if ((t15841_scrut) isa PNil)
            t15842_m = t15837_g
            t15843_md = true
        end
    end
    if !t15843_md
        throw(Match_failure("meson.ml", 147, 4))
    end
    return t15842_m
end
function t15838_g(t15848_a)
    Base.Experimental.@force_compile
    @nospecialize t15848_a
    return (t15849_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15849_a
        return t15838_g(t15848_a, t15849_a)
end
end
const t15850_initres = let
    l15851_vstore = ml_ref(NIL)
    l15852_vcounter = ml_ref(0)
    l15853_vtable = ml_hashtbl_create(17)
    l15859_inc_vcounter = (t15854_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15854_a
        l15855_n = ml_deref(l15852_vcounter)
        l15856_m = ml_iadd(l15855_n, 1)
        t15857_ifr = nothing
        if (ml_ge(l15856_m, t15711_g))
            t15857_ifr = ml_failwith("inc_vcounter: too many variables")
        else
            t15858_disc = ml_assign!(l15852_vcounter, l15856_m)
            t15857_ifr = l15855_n
        end
    return t15857_ifr
end
    l15863_reset_vars = (t15860_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15860_a
        t15861_disc = ml_assign!(l15851_vstore, NIL)
        t15862_disc = ml_assign!(l15852_vcounter, 0)
    return ml_hashtbl_reset(l15853_vtable)
end
    l15873_fol_of_var = (t15864_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15864_a
        t15865_tryr = nothing
        try
            t15865_tryr = ml_hashtbl_find(l15853_vtable, t15864_a)
        catch t15867_exn
            if !(t15867_exn isa MLException); rethrow(); end
            t15866_tryd = false
            if !t15866_tryd
                if ((t15867_exn) isa Not_found)
                    l15868_n = ((l15859_inc_vcounter))(nothing)
                    t15869_c = ml_deref(l15851_vstore)
                    t15870_ar = PCons((t15864_a, l15868_n), t15869_c)
                    t15871_disc = ml_assign!(l15851_vstore, t15870_ar)
                    t15872_disc = ml_hashtbl_replace(l15853_vtable, t15864_a, l15868_n)
                    t15865_tryr = l15868_n
                    t15866_tryd = true
                end
            end
            if !t15866_tryd; rethrow(); end
        end
    return t15865_tryr
end
    l15876_hol_of_var = (t15874_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15874_a
        t15875_ar = ml_deref(l15851_vstore)
    return t15771_g(t15874_a, t15875_ar)
end
    t15877_lv = (l15863_reset_vars, l15873_fol_of_var, l15876_hol_of_var)
    l15878_reset_vars = getfield((t15877_lv), 1)
    l15879_fol_of_var = getfield((t15877_lv), 2)
    l15880_hol_of_var = getfield((t15877_lv), 3)
    (l15878_reset_vars, l15879_fol_of_var, l15880_hol_of_var)
end
const t15881_g = getfield(t15850_initres, 1)
const t15882_g = getfield(t15850_initres, 2)
const t15883_g = getfield(t15850_initres, 3)
const t15884_initres = let
    l15885_false_tm = t5809_g("F")
    l15886_cstore = ml_ref(NIL)
    l15887_ccounter = ml_ref(2)
    l15888_ctable = ml_hashtbl_create(17)
    l15893_reset_consts = (t15889_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15889_a
        t15890_disc = ml_assign!(l15886_cstore, PCons((l15885_false_tm, 1), NIL))
        t15891_disc = ml_assign!(l15887_ccounter, 2)
        t15892_disc = ml_hashtbl_reset(l15888_ctable)
    return ml_hashtbl_replace(l15888_ctable, l15885_false_tm, 1)
end
    l15905_fol_of_const = (t15894_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15894_a
        t15895_tryr = nothing
        try
            t15895_tryr = ml_hashtbl_find(l15888_ctable, t15894_a)
        catch t15897_exn
            if !(t15897_exn isa MLException); rethrow(); end
            t15896_tryd = false
            if !t15896_tryd
                if ((t15897_exn) isa Not_found)
                    l15898_n = ml_deref(l15887_ccounter)
                    t15899_ar = ml_iadd(l15898_n, 1)
                    t15900_disc = ml_assign!(l15887_ccounter, t15899_ar)
                    t15901_c = ml_deref(l15886_cstore)
                    t15902_ar = PCons((t15894_a, l15898_n), t15901_c)
                    t15903_disc = ml_assign!(l15886_cstore, t15902_ar)
                    t15904_disc = ml_hashtbl_replace(l15888_ctable, t15894_a, l15898_n)
                    t15895_tryr = l15898_n
                    t15896_tryd = true
                end
            end
            if !t15896_tryd; rethrow(); end
        end
    return t15895_tryr
end
    l15908_hol_of_const = (t15906_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15906_a
        t15907_ar = ml_deref(l15886_cstore)
    return t15771_g(t15906_a, t15907_ar)
end
    t15909_lv = (l15893_reset_consts, l15905_fol_of_const, l15908_hol_of_const)
    l15910_reset_consts = getfield((t15909_lv), 1)
    l15911_fol_of_const = getfield((t15909_lv), 2)
    l15912_hol_of_const = getfield((t15909_lv), 3)
    (l15910_reset_consts, l15911_fol_of_const, l15912_hol_of_const)
end
const t15913_g = getfield(t15884_initres, 1)
const t15914_g = getfield(t15884_initres, 2)
const t15915_g = getfield(t15884_initres, 3)
function t15916_g(t15917_a, t15918_a, t15919_a)
    Base.Experimental.@force_compile
    @nospecialize t15917_a
    @nospecialize t15918_a
    @nospecialize t15919_a
    t15920_bl = is_var(t15919_a)
    t15921_br = false
    if t15920_bl
        t15922_ar = t764_g(t15919_a, t15918_a)
        t15921_br = ml_not(t15922_ar)
    end
    t15923_ifr = nothing
    if (t15921_br)
        t15924_c = ((t15882_g))(t15919_a)
        t15923_ifr = _C32(t15924_c)
    else
        t15925_lv = ((t1829_g))(t15919_a)
        l15926_f = getfield((t15925_lv), 1)
        l15927_args = getfield((t15925_lv), 2)
        t15928_ifr = nothing
        if (t764_g(l15926_f, t15917_a))
            t15928_ifr = ml_failwith("fol_of_term: higher order")
        else
            l15929_ff = ((t15914_g))(l15926_f)
            t15930_ar = (((t15916_g))(t15917_a))(t15918_a)
            t15931_c = (((t339_g))(t15930_ar))(l15927_args)
            t15928_ifr = _C33(l15929_ff, t15931_c)
        end
        t15923_ifr = t15928_ifr
    end
    return t15923_ifr
end
function t15916_g(t15932_a)
    Base.Experimental.@force_compile
    @nospecialize t15932_a
    return (t15933_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15933_a
        return (t15934_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15934_a
        return t15916_g(t15932_a, t15933_a, t15934_a)
end
end
end
function t15935_g(t15936_a, t15937_a, t15938_a)
    Base.Experimental.@force_compile
    @nospecialize t15936_a
    @nospecialize t15937_a
    @nospecialize t15938_a
    t15939_lv = ((t1829_g))(t15938_a)
    l15940_f = getfield((t15939_lv), 1)
    l15941_args = getfield((t15939_lv), 2)
    t15942_ifr = nothing
    if (t764_g(l15940_f, t15936_a))
        t15942_ifr = ml_failwith("fol_of_atom: higher order")
    else
        l15943_ff = ((t15914_g))(l15940_f)
        t15944_ar = (((t15916_g))(t15936_a))(t15937_a)
        t15945_tp = (((t339_g))(t15944_ar))(l15941_args)
        t15942_ifr = (l15943_ff, t15945_tp)
    end
    return t15942_ifr
end
function t15935_g(t15946_a)
    Base.Experimental.@force_compile
    @nospecialize t15946_a
    return (t15947_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15947_a
        return (t15948_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15948_a
        return t15935_g(t15946_a, t15947_a, t15948_a)
end
end
end
function t15949_g(t15950_a, t15951_a, t15952_a)
    Base.Experimental.@force_compile
    @nospecialize t15950_a
    @nospecialize t15951_a
    @nospecialize t15952_a
    t15953_tryr = nothing
    try
        l15955_tm_ = t2161_g(t15952_a)
        t15956_lv = t15935_g(t15950_a, t15951_a, l15955_tm_)
        l15957_p = getfield((t15956_lv), 1)
        l15958_a = getfield((t15956_lv), 2)
        t15959_tp = ml_ineg(l15957_p)
        t15953_tryr = (t15959_tp, l15958_a)
    catch t15960_exn
        if !(t15960_exn isa MLException); rethrow(); end
        t15954_tryd = false
        if !t15954_tryd
            if ((t15960_exn) isa HolError)
                t15953_tryr = t15935_g(t15950_a, t15951_a, t15952_a)
                t15954_tryd = true
            end
        end
        if !t15954_tryd; rethrow(); end
    end
    return t15953_tryr
end
function t15949_g(t15961_a)
    Base.Experimental.@force_compile
    @nospecialize t15961_a
    return (t15962_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15962_a
        return (t15963_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15963_a
        return t15949_g(t15961_a, t15962_a, t15963_a)
end
end
end
function t15964_g(t15965_a, t15966_a, t15967_a)
    Base.Experimental.@force_compile
    @nospecialize t15965_a
    @nospecialize t15966_a
    @nospecialize t15967_a
    t15968_tryr = nothing
    try
        t15970_lv = ((t2145_g))(t15967_a)
        l15971_v = getfield((t15970_lv), 1)
        l15972_bod = getfield((t15970_lv), 2)
        l15973_fv = ((t15882_g))(l15971_v)
        t15974_ar = t796_g(t15966_a, PCons(l15971_v, NIL))
        l15975_fbod = t15964_g(PCons(l15971_v, t15965_a), t15974_ar, l15972_bod)
        t15968_tryr = _C37(l15973_fv, l15975_fbod)
    catch t15976_exn
        if !(t15976_exn isa MLException); rethrow(); end
        t15969_tryd = false
        if !t15969_tryd
            if ((t15976_exn) isa HolError)
                t15977_tryr = nothing
                try
                    t15979_lv = ((t2140_g))(t15967_a)
                    l15980_l = getfield((t15979_lv), 1)
                    l15981_r = getfield((t15979_lv), 2)
                    l15982_fl = t15964_g(t15965_a, t15966_a, l15980_l)
                    l15983_fr = t15964_g(t15965_a, t15966_a, l15981_r)
                    t15977_tryr = _C35(l15982_fl, l15983_fr)
                catch t15984_exn
                    if !(t15984_exn isa MLException); rethrow(); end
                    t15978_tryd = false
                    if !t15978_tryd
                        if ((t15984_exn) isa HolError)
                            t15985_tryr = nothing
                            try
                                t15987_lv = ((t2151_g))(t15967_a)
                                l15988_l = getfield((t15987_lv), 1)
                                l15989_r = getfield((t15987_lv), 2)
                                l15990_fl = t15964_g(t15965_a, t15966_a, l15988_l)
                                l15991_fr = t15964_g(t15965_a, t15966_a, l15989_r)
                                t15985_tryr = _C36(l15990_fl, l15991_fr)
                            catch t15992_exn
                                if !(t15992_exn isa MLException); rethrow(); end
                                t15986_tryd = false
                                if !t15986_tryd
                                    if ((t15992_exn) isa HolError)
                                        t15993_c = t15949_g(t15965_a, t15966_a, t15967_a)
                                        t15985_tryr = _C34(t15993_c)
                                        t15986_tryd = true
                                    end
                                end
                                if !t15986_tryd; rethrow(); end
                            end
                            t15977_tryr = t15985_tryr
                            t15978_tryd = true
                        end
                    end
                    if !t15978_tryd; rethrow(); end
                end
                t15968_tryr = t15977_tryr
                t15969_tryd = true
            end
        end
        if !t15969_tryd; rethrow(); end
    end
    return t15968_tryr
end
function t15964_g(t15994_a)
    Base.Experimental.@force_compile
    @nospecialize t15994_a
    return (t15995_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15995_a
        return (t15996_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t15996_a
        return t15964_g(t15994_a, t15995_a, t15996_a)
end
end
end
function t15997_g(t15998_a, t15999_a)
    Base.Experimental.@force_compile
    @nospecialize t15998_a
    @nospecialize t15999_a
    t16000_scrut = t15999_a
    t16001_m = nothing
    t16002_md = false
    if !t16002_md
        l16003_v = nothing
        if ((t16000_scrut) isa _C32)
            l16003_v = getfield((t16000_scrut), :f1)
            t16001_m = ((t15998_a))(l16003_v)
            t16002_md = true
        end
    end
    if !t16002_md
        l16004_f = nothing
        l16005_args = nothing
        if ((t16000_scrut) isa _C33)
            l16004_f = getfield((t16000_scrut), :f1)
            l16005_args = getfield((t16000_scrut), :f2)
            t16006_ar = ((t15997_g))(t15998_a)
            t16007_tp = (((t339_g))(t16006_ar))(l16005_args)
            t16008_tp = ((t15915_g))(l16004_f)
            t16009_ar = (t16008_tp, t16007_tp)
            t16001_m = t1818_g(t16009_ar)
            t16002_md = true
        end
    end
    if !t16002_md
        throw(Match_failure("meson.ml", 234, 4))
    end
    return t16001_m
end
function t15997_g(t16010_a)
    Base.Experimental.@force_compile
    @nospecialize t16010_a
    return (t16011_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16011_a
        return t15997_g(t16010_a, t16011_a)
end
end
function t16012_g(t16013_a, t16014_a)
    Base.Experimental.@force_compile
    @nospecialize t16013_a
    @nospecialize t16014_a
    l16015_p = getfield((t16014_a), 1)
    l16016_args = getfield((t16014_a), 2)
    t16017_ar = ((t15997_g))(t16013_a)
    t16018_tp = (((t339_g))(t16017_ar))(l16016_args)
    t16019_tp = ((t15915_g))(l16015_p)
    t16020_ar = (t16019_tp, t16018_tp)
    return t1818_g(t16020_ar)
end
function t16012_g(t16021_a)
    Base.Experimental.@force_compile
    @nospecialize t16021_a
    return (t16022_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16022_a
        return t16012_g(t16021_a, t16022_a)
end
end
function t16023_g(t16024_a, t16025_a)
    Base.Experimental.@force_compile
    @nospecialize t16024_a
    @nospecialize t16025_a
    l16026_p = getfield((t16025_a), 1)
    l16027_args = getfield((t16025_a), 2)
    t16028_ifr = nothing
    if (ml_lt(l16026_p, 0))
        t16029_tp = ml_ineg(l16026_p)
        t16030_ar = (t16029_tp, l16027_args)
        t16031_ar = t16012_g(t16024_a, t16030_ar)
        t16028_ifr = ((t7168_g))(t16031_ar)
    else
        t16028_ifr = t16012_g(t16024_a, (l16026_p, l16027_args))
    end
    return t16028_ifr
end
function t16023_g(t16032_a)
    Base.Experimental.@force_compile
    @nospecialize t16032_a
    return (t16033_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16033_a
        return t16023_g(t16032_a, t16033_a)
end
end
function t16034_g(t16035_a, t16036_a)
    Base.Experimental.@force_compile
    @nospecialize t16035_a
    @nospecialize t16036_a
    t16037_scrut = t16036_a
    t16038_m = nothing
    t16039_md = false
    if !t16039_md
        l16040_x = nothing
        if ((t16037_scrut) isa _C32)
            l16040_x = getfield((t16037_scrut), :f1)
            t16038_m = ml_eq(l16040_x, t16035_a)
            t16039_md = true
        end
    end
    if !t16039_md
        l16041_lis = nothing
        if ((t16037_scrut) isa _C33)
            l16041_lis = getfield((t16037_scrut), :f2)
            t16042_ar = ((t16034_g))(t16035_a)
            t16038_m = t620_g(t16042_ar, l16041_lis)
            t16039_md = true
        end
    end
    if !t16039_md
        throw(Match_failure("meson.ml", 250, 4))
    end
    return t16038_m
end
function t16034_g(t16043_a)
    Base.Experimental.@force_compile
    @nospecialize t16043_a
    return (t16044_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16044_a
        return t16034_g(t16043_a, t16044_a)
end
end
function t16045_g(t16046_a, t16047_a)
    Base.Experimental.@force_compile
    @nospecialize t16046_a
    @nospecialize t16047_a
    t16048_scrut = t16047_a
    t16049_m = nothing
    t16050_md = false
    if !t16050_md
        l16051_v = nothing
        if ((t16048_scrut) isa _C32)
            l16051_v = getfield((t16048_scrut), :f1)
            l16052_t = t15838_g(l16051_v, t16046_a)
            t16053_ifr = nothing
            if (ml_phys_eq(l16052_t, t15837_g))
                t16053_ifr = t16047_a
            else
                t16053_ifr = l16052_t
            end
            t16049_m = t16053_ifr
            t16050_md = true
        end
    end
    if !t16050_md
        l16054_f = nothing
        l16055_args = nothing
        if ((t16048_scrut) isa _C33)
            l16054_f = getfield((t16048_scrut), :f1)
            l16055_args = getfield((t16048_scrut), :f2)
            t16056_ar = ((t16045_g))(t16046_a)
            l16057_args_ = t1075_g(t16056_ar, l16055_args)
            t16058_ifr = nothing
            if (ml_phys_eq(l16057_args_, l16055_args))
                t16058_ifr = t16047_a
            else
                t16058_ifr = _C33(l16054_f, l16057_args_)
            end
            t16049_m = t16058_ifr
            t16050_md = true
        end
    end
    if !t16050_md
        throw(Match_failure("meson.ml", 255, 4))
    end
    return t16049_m
end
function t16045_g(t16059_a)
    Base.Experimental.@force_compile
    @nospecialize t16059_a
    return (t16060_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16060_a
        return t16045_g(t16059_a, t16060_a)
end
end
function t16061_g(t16062_a, t16063_a)
    Base.Experimental.@force_compile
    @nospecialize t16062_a
    @nospecialize t16063_a
    l16066_at = t16063_a
    l16064_p = getfield((t16063_a), 1)
    l16065_args = getfield((t16063_a), 2)
    t16067_ar = ((t16045_g))(t16062_a)
    l16068_args_ = t1075_g(t16067_ar, l16065_args)
    t16069_ifr = nothing
    if (ml_phys_eq(l16068_args_, l16065_args))
        t16069_ifr = l16066_at
    else
        t16069_ifr = (l16064_p, l16068_args_)
    end
    return t16069_ifr
end
function t16061_g(t16070_a)
    Base.Experimental.@force_compile
    @nospecialize t16070_a
    return (t16071_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16071_a
        return t16061_g(t16070_a, t16071_a)
end
end
function t16072_g(t16073_a, t16074_a, t16075_a)
    Base.Experimental.@force_compile
    @nospecialize t16073_a
    @nospecialize t16074_a
    @nospecialize t16075_a
    t16076_scrut = t16075_a
    t16077_m = nothing
    t16078_md = false
    if !t16078_md
        l16079_v = nothing
        if ((t16076_scrut) isa _C32)
            l16079_v = getfield((t16076_scrut), :f1)
            t16080_ifr = nothing
            if (ml_lt(l16079_v, t15711_g))
                l16081_v_ = ml_iadd(l16079_v, t16073_a)
                l16082_t = t15838_g(l16081_v_, t16074_a)
                t16083_ifr = nothing
                if (ml_phys_eq(l16082_t, t15837_g))
                    t16083_ifr = _C32(l16081_v_)
                else
                    t16083_ifr = l16082_t
                end
                t16080_ifr = t16083_ifr
            else
                l16084_t = t15838_g(l16079_v, t16074_a)
                t16085_ifr = nothing
                if (ml_phys_eq(l16084_t, t15837_g))
                    t16085_ifr = t16075_a
                else
                    t16085_ifr = l16084_t
                end
                t16080_ifr = t16085_ifr
            end
            t16077_m = t16080_ifr
            t16078_md = true
        end
    end
    if !t16078_md
        l16086_f = nothing
        l16087_args = nothing
        if ((t16076_scrut) isa _C33)
            l16086_f = getfield((t16076_scrut), :f1)
            l16087_args = getfield((t16076_scrut), :f2)
            t16088_ar = (((t16072_g))(t16073_a))(t16074_a)
            l16089_args_ = t1075_g(t16088_ar, l16087_args)
            t16090_ifr = nothing
            if (ml_phys_eq(l16089_args_, l16087_args))
                t16090_ifr = t16075_a
            else
                t16090_ifr = _C33(l16086_f, l16089_args_)
            end
            t16077_m = t16090_ifr
            t16078_md = true
        end
    end
    if !t16078_md
        throw(Match_failure("meson.ml", 267, 4))
    end
    return t16077_m
end
function t16072_g(t16091_a)
    Base.Experimental.@force_compile
    @nospecialize t16091_a
    return (t16092_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16092_a
        return (t16093_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16093_a
        return t16072_g(t16091_a, t16092_a, t16093_a)
end
end
end
function t16094_g(t16095_a, t16096_a, t16097_a)
    Base.Experimental.@force_compile
    @nospecialize t16095_a
    @nospecialize t16096_a
    @nospecialize t16097_a
    l16100_at = t16097_a
    l16098_p = getfield((t16097_a), 1)
    l16099_args = getfield((t16097_a), 2)
    t16101_ar = (((t16072_g))(t16095_a))(t16096_a)
    l16102_args_ = t1075_g(t16101_ar, l16099_args)
    t16103_ifr = nothing
    if (ml_phys_eq(l16102_args_, l16099_args))
        t16103_ifr = l16100_at
    else
        t16103_ifr = (l16098_p, l16102_args_)
    end
    return t16103_ifr
end
function t16094_g(t16104_a)
    Base.Experimental.@force_compile
    @nospecialize t16104_a
    return (t16105_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16105_a
        return (t16106_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16106_a
        return t16094_g(t16104_a, t16105_a, t16106_a)
end
end
end
function t16107_g(t16108_a, t16109_a, t16110_a)
    Base.Experimental.@force_compile
    @nospecialize t16108_a
    @nospecialize t16109_a
    @nospecialize t16110_a
    t16111_scrut = t16110_a
    t16112_m = nothing
    t16113_md = false
    if !t16113_md
        l16114_y = nothing
        if ((t16111_scrut) isa _C32)
            l16114_y = getfield((t16111_scrut), :f1)
            t16115_bl = ml_eq(l16114_y, t16109_a)
            t16116_br = true
            if !(t16115_bl)
                l16117_t_ = t15838_g(l16114_y, t16108_a)
                t16118_bl = ml_phys_neq(l16117_t_, t15837_g)
                t16119_br = false
                if t16118_bl
                    t16119_br = t16107_g(t16108_a, t16109_a, l16117_t_)
                end
                t16116_br = t16119_br
            end
            t16112_m = t16116_br
            t16113_md = true
        end
    end
    if !t16113_md
        l16120_f = nothing
        l16121_args = nothing
        if ((t16111_scrut) isa _C33)
            l16120_f = getfield((t16111_scrut), :f1)
            l16121_args = getfield((t16111_scrut), :f2)
            t16122_ar = (((t16107_g))(t16108_a))(t16109_a)
            t16123_bl = t620_g(t16122_ar, l16121_args)
            t16124_br = false
            if t16123_bl
                t16124_br = ml_failwith("cyclic")
            end
            t16112_m = t16124_br
            t16113_md = true
        end
    end
    if !t16113_md
        throw(Match_failure("meson.ml", 290, 4))
    end
    return t16112_m
end
function t16107_g(t16125_a)
    Base.Experimental.@force_compile
    @nospecialize t16125_a
    return (t16126_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16126_a
        return (t16127_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16127_a
        return t16107_g(t16125_a, t16126_a, t16127_a)
end
end
end
function t16128_g(t16129_a, t16130_a, t16131_a, t16132_a)
    Base.Experimental.@force_compile
    @nospecialize t16129_a
    @nospecialize t16130_a
    @nospecialize t16131_a
    @nospecialize t16132_a
    t16133_scrut = (t16130_a, t16131_a)
    t16134_m = nothing
    t16135_md = false
    if !t16135_md
        l16136_f = nothing
        l16137_fargs = nothing
        l16138_g = nothing
        l16139_gargs = nothing
        if (((getfield((t16133_scrut), 1)) isa _C33) && ((getfield((t16133_scrut), 2)) isa _C33))
            l16136_f = getfield((getfield((t16133_scrut), 1)), :f1)
            l16137_fargs = getfield((getfield((t16133_scrut), 1)), :f2)
            l16138_g = getfield((getfield((t16133_scrut), 2)), :f1)
            l16139_gargs = getfield((getfield((t16133_scrut), 2)), :f2)
            t16140_ifr = nothing
            if (ml_neq(l16136_f, l16138_g))
                t16140_ifr = ml_failwith("")
            else
                t16141_ar = ((t16128_g))(t16129_a)
                t16140_ifr = t488_g(t16141_ar, l16137_fargs, l16139_gargs, t16132_a)
            end
            t16134_m = t16140_ifr
            t16135_md = true
        end
    end
    if !t16135_md
        l16142_x = nothing
        if ((getfield((t16133_scrut), 2)) isa _C32)
            l16142_x = getfield((getfield((t16133_scrut), 2)), :f1)
            l16143_x_ = ml_iadd(l16142_x, t16129_a)
            l16144_tm2_ = t15838_g(l16143_x_, t16132_a)
            t16145_ifr = nothing
            if (ml_phys_neq(l16144_tm2_, t15837_g))
                t16145_ifr = t16128_g(0, t16130_a, l16144_tm2_, t16132_a)
            else
                t16146_ifr = nothing
                if (t16107_g(t16132_a, l16143_x_, t16130_a))
                    t16146_ifr = t16132_a
                else
                    t16146_ifr = PCons((t16130_a, l16143_x_), t16132_a)
                end
                t16145_ifr = t16146_ifr
            end
            t16134_m = t16145_ifr
            t16135_md = true
        end
    end
    if !t16135_md
        l16147_x = nothing
        if ((getfield((t16133_scrut), 1)) isa _C32)
            l16147_x = getfield((getfield((t16133_scrut), 1)), :f1)
            l16148_tm1_ = t15838_g(l16147_x, t16132_a)
            t16149_ifr = nothing
            if (ml_phys_neq(l16148_tm1_, t15837_g))
                t16149_ifr = t16128_g(t16129_a, l16148_tm1_, t16131_a, t16132_a)
            else
                l16150_tm2_ = t16072_g(t16129_a, NIL, t16131_a)
                t16151_ifr = nothing
                if (t16107_g(t16132_a, l16147_x, l16150_tm2_))
                    t16151_ifr = t16132_a
                else
                    t16151_ifr = PCons((l16150_tm2_, l16147_x), t16132_a)
                end
                t16149_ifr = t16151_ifr
            end
            t16134_m = t16149_ifr
            t16135_md = true
        end
    end
    if !t16135_md
        throw(Match_failure("meson.ml", 297, 4))
    end
    return t16134_m
end
function t16128_g(t16152_a)
    Base.Experimental.@force_compile
    @nospecialize t16152_a
    return (t16153_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16153_a
        return (t16154_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16154_a
        return (t16155_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16155_a
        return t16128_g(t16152_a, t16153_a, t16154_a, t16155_a)
end
end
end
end
function t16156_g(t16157_a, t16158_a, t16159_a)
    Base.Experimental.@force_compile
    @nospecialize t16157_a
    @nospecialize t16158_a
    @nospecialize t16159_a
    t16160_bl = ml_phys_eq(t16158_a, t16159_a)
    t16161_br = true
    if !(t16160_bl)
        t16162_scrut = (t16158_a, t16159_a)
        t16163_m = nothing
        t16164_md = false
        if !t16164_md
            l16165_f = nothing
            l16166_fargs = nothing
            l16167_g = nothing
            l16168_gargs = nothing
            if (((getfield((t16162_scrut), 1)) isa _C33) && ((getfield((t16162_scrut), 2)) isa _C33))
                l16165_f = getfield((getfield((t16162_scrut), 1)), :f1)
                l16166_fargs = getfield((getfield((t16162_scrut), 1)), :f2)
                l16167_g = getfield((getfield((t16162_scrut), 2)), :f1)
                l16168_gargs = getfield((getfield((t16162_scrut), 2)), :f2)
                t16169_bl = ml_eq(l16165_f, l16167_g)
                t16170_br = false
                if t16169_bl
                    t16171_ar = ((t16156_g))(t16157_a)
                    t16170_br = t604_g(t16171_ar, l16166_fargs, l16168_gargs)
                end
                t16163_m = t16170_br
                t16164_md = true
            end
        end
        if !t16164_md
            l16172_x = nothing
            if ((getfield((t16162_scrut), 2)) isa _C32)
                l16172_x = getfield((getfield((t16162_scrut), 2)), :f1)
                l16173_tm2_ = t15838_g(l16172_x, t16157_a)
                t16174_ifr = nothing
                if (ml_phys_neq(l16173_tm2_, t15837_g))
                    t16174_ifr = t16156_g(t16157_a, t16158_a, l16173_tm2_)
                else
                    t16175_tryr = nothing
                    try
                        t16175_tryr = t16107_g(t16157_a, l16172_x, t16158_a)
                    catch t16177_exn
                        if !(t16177_exn isa MLException); rethrow(); end
                        t16176_tryd = false
                        if !t16176_tryd
                            if ((t16177_exn) isa HolError)
                                t16175_tryr = false
                                t16176_tryd = true
                            end
                        end
                        if !t16176_tryd; rethrow(); end
                    end
                    t16174_ifr = t16175_tryr
                end
                t16163_m = t16174_ifr
                t16164_md = true
            end
        end
        if !t16164_md
            l16178_x = nothing
            if ((getfield((t16162_scrut), 1)) isa _C32)
                l16178_x = getfield((getfield((t16162_scrut), 1)), :f1)
                l16179_tm1_ = t15838_g(l16178_x, t16157_a)
                t16180_ifr = nothing
                if (ml_phys_neq(l16179_tm1_, t15837_g))
                    t16180_ifr = t16156_g(t16157_a, l16179_tm1_, t16159_a)
                else
                    t16181_tryr = nothing
                    try
                        t16181_tryr = t16107_g(t16157_a, l16178_x, t16159_a)
                    catch t16183_exn
                        if !(t16183_exn isa MLException); rethrow(); end
                        t16182_tryd = false
                        if !t16182_tryd
                            if ((t16183_exn) isa HolError)
                                t16181_tryr = false
                                t16182_tryd = true
                            end
                        end
                        if !t16182_tryd; rethrow(); end
                    end
                    t16180_ifr = t16181_tryr
                end
                t16163_m = t16180_ifr
                t16164_md = true
            end
        end
        if !t16164_md
            throw(Match_failure("meson.ml", 321, 4))
        end
        t16161_br = t16163_m
    end
    return t16161_br
end
function t16156_g(t16184_a)
    Base.Experimental.@force_compile
    @nospecialize t16184_a
    return (t16185_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16185_a
        return (t16186_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16186_a
        return t16156_g(t16184_a, t16185_a, t16186_a)
end
end
end
function t16187_g(t16188_a, t16189_a, t16190_a)
    Base.Experimental.@force_compile
    @nospecialize t16188_a
    @nospecialize t16189_a
    @nospecialize t16190_a
    l16191_p1 = getfield((t16189_a), 1)
    l16192_args1 = getfield((t16189_a), 2)
    l16193_p2 = getfield((t16190_a), 1)
    l16194_args2 = getfield((t16190_a), 2)
    t16195_bl = ml_eq(l16191_p1, l16193_p2)
    t16196_br = false
    if t16195_bl
        t16197_ar = ((t16156_g))(t16188_a)
        t16196_br = t604_g(t16197_ar, l16192_args1, l16194_args2)
    end
    return t16196_br
end
function t16187_g(t16198_a)
    Base.Experimental.@force_compile
    @nospecialize t16198_a
    return (t16199_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16199_a
        return (t16200_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16200_a
        return t16187_g(t16198_a, t16199_a, t16200_a)
end
end
end
function t16201_g(t16202_a)
    Base.Experimental.@force_compile
    @nospecialize t16202_a
    l16203_memory = ml_ref(NIL)
    return (t16204_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16204_a
        l16209_input = t16204_a
        l16205_gg = getfield((t16204_a), 1)
        l16206_insts = getfield((getfield((t16204_a), 2)), 1)
        l16207_offset = getfield((getfield((t16204_a), 2)), 2)
        l16208_size = getfield((getfield((t16204_a), 2)), 3)
        t16210_ar = ml_deref(l16203_memory)
        t16218_ifr = nothing
        if (t620_g((t16211_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16211_a
            l16212_insts_ = getfield((getfield((t16211_a), 2)), 1)
            l16213_size_ = getfield((getfield((t16211_a), 2)), 3)
            t16214_bl = ml_le(l16208_size, l16213_size_)
            t16215_br = true
            if !(t16214_bl)
                t16215_br = ml_deref(t15704_g)
            end
            t16216_bl = t16215_br
            t16217_br = false
            if t16216_bl
                t16217_br = t15817_g(l16206_insts, l16212_insts_)
            end
    return t16217_br
end, t16210_ar))
            t16218_ifr = ml_failwith("cachecont")
        else
            t16219_c = ml_deref(l16203_memory)
            t16220_ar = PCons(l16209_input, t16219_c)
            t16218_ifr = ml_assign!(l16203_memory, t16220_ar)
        end
        t16221_disc = t16218_ifr
    return ((t16202_a))(l16209_input)
end
end
function t16222_g(t16223_a, t16224_a, t16225_a)
    Base.Experimental.@force_compile
    @nospecialize t16223_a
    @nospecialize t16224_a
    @nospecialize t16225_a
    l16226_p = getfield((t16224_a), 1)
    l16227_a = getfield((t16224_a), 2)
    l16228_p_ = ml_ineg(l16226_p)
    l16229_t_ = (l16228_p_, l16227_a)
    l16230_ours = t15757_g(l16228_p_, t16225_a, NIL)
    t16234_ifr = nothing
    if (t620_g((t16231_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16231_a
        t16232_ar = ml_fst(t16231_a)
        t16233_ar = ml_snd(t16232_ar)
    return t16187_g(t16223_a, l16229_t_, t16233_ar)
end, l16230_ours))
        t16234_ifr = ml_failwith("checkan")
    else
        t16234_ifr = t16225_a
    end
    return t16234_ifr
end
function t16222_g(t16235_a)
    Base.Experimental.@force_compile
    @nospecialize t16235_a
    return (t16236_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16236_a
        return (t16237_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16237_a
        return t16222_g(t16235_a, t16236_a, t16237_a)
end
end
end
function t16238_g(t16239_a, t16240_a, t16241_a)
    Base.Experimental.@force_compile
    @nospecialize t16239_a
    @nospecialize t16240_a
    @nospecialize t16241_a
    l16242_p = getfield((t16240_a), 1)
    l16243_a = getfield((t16240_a), 2)
    l16244_p_ = ml_ineg(l16242_p)
    l16245_t_ = (l16244_p_, l16243_a)
    t16246_tryr = nothing
    try
        t16246_tryr = t710_g((t16248_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16248_a
            l16249_pr = getfield((t16248_a), 1)
    return ml_eq(l16249_pr, l16244_p_)
end, t16241_a)
    catch t16250_exn
        if !(t16250_exn isa MLException); rethrow(); end
        t16247_tryd = false
        if !t16247_tryd
            if ((t16250_exn) isa HolError)
                t16246_tryr = ((l16244_p_, NIL), t16241_a)
                t16247_tryd = true
            end
        end
        if !t16247_tryd; rethrow(); end
    end
    t16251_lv = t16246_tryr
    l16252_ourancp = getfield((t16251_lv), 1)
    l16253_otheranc = getfield((t16251_lv), 2)
    l16254_ouranc = ml_snd(l16252_ourancp)
    t16258_ifr = nothing
    if (t620_g((t16255_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16255_a
        t16256_ar = ml_fst(t16255_a)
        t16257_ar = ml_snd(t16256_ar)
    return t16187_g(t16239_a, l16245_t_, t16257_ar)
end, l16254_ouranc))
        t16258_ifr = ml_failwith("insertan: loop")
    else
        t16258_ifr = PCons((l16244_p_, PCons(((NIL, l16245_t_), (0, t6480_g)), l16254_ouranc)), l16253_otheranc)
    end
    return t16258_ifr
end
function t16238_g(t16259_a)
    Base.Experimental.@force_compile
    @nospecialize t16259_a
    return (t16260_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16260_a
        return (t16261_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16261_a
        return t16238_g(t16259_a, t16260_a, t16261_a)
end
end
end
function t16262_g(t16263_a, t16264_a)
    Base.Experimental.@force_compile
    @nospecialize t16263_a
    @nospecialize t16264_a
    t16265_scrut = t16264_a
    t16266_m = nothing
    t16267_md = false
    if !t16267_md
        l16268_v = nothing
        if ((t16265_scrut) isa _C32)
            l16268_v = getfield((t16265_scrut), :f1)
            l16269_t = t15838_g(l16268_v, t16263_a)
            t16270_ifr = nothing
            if (ml_phys_eq(l16269_t, t15837_g))
                t16270_ifr = t16264_a
            else
                t16270_ifr = t16262_g(t16263_a, l16269_t)
            end
            t16266_m = t16270_ifr
            t16267_md = true
        end
    end
    if !t16267_md
        l16271_f = nothing
        l16272_args = nothing
        if ((t16265_scrut) isa _C33)
            l16271_f = getfield((t16265_scrut), :f1)
            l16272_args = getfield((t16265_scrut), :f2)
            t16273_ar = ((t16262_g))(t16263_a)
            t16274_c = (((t339_g))(t16273_ar))(l16272_args)
            t16266_m = _C33(l16271_f, t16274_c)
            t16267_md = true
        end
    end
    if !t16267_md
        throw(Match_failure("meson.ml", 381, 4))
    end
    return t16266_m
end
function t16262_g(t16275_a)
    Base.Experimental.@force_compile
    @nospecialize t16275_a
    return (t16276_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16276_a
        return t16262_g(t16275_a, t16276_a)
end
end
function t16277_g(t16278_a, t16279_a, t16280_a)
    Base.Experimental.@force_compile
    @nospecialize t16278_a
    @nospecialize t16279_a
    @nospecialize t16280_a
    t16283_lv = ((((t15718_g))((t16281_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16281_a
        l16282_v = getfield((t16281_a), 2)
    return ml_le(t16278_a, l16282_v)
end))(t16279_a))(t16280_a)
    l16284_locins = getfield((t16283_lv), 1)
    l16285_globins = getfield((t16283_lv), 2)
    t16286_ifr = nothing
    if (t15817_g(l16285_globins, t16279_a))
        t16291_tp = (((t339_g))((t16287_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16287_a
            l16288_t = getfield((t16287_a), 1)
            l16289_x = getfield((t16287_a), 2)
            t16290_tp = t16262_g(t16280_a, l16288_t)
    return (t16290_tp, l16289_x)
end))(l16284_locins)
        t16286_ifr = (t16291_tp, t16279_a)
    else
        t16296_tp = (((t339_g))((t16292_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16292_a
            l16293_t = getfield((t16292_a), 1)
            l16294_x = getfield((t16292_a), 2)
            t16295_tp = t16262_g(t16280_a, l16293_t)
    return (t16295_tp, l16294_x)
end))(l16285_globins)
        t16301_tp = (((t339_g))((t16297_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16297_a
            l16298_t = getfield((t16297_a), 1)
            l16299_x = getfield((t16297_a), 2)
            t16300_tp = t16262_g(t16280_a, l16298_t)
    return (t16300_tp, l16299_x)
end))(l16284_locins)
        t16286_ifr = (t16301_tp, t16296_tp)
    end
    return t16286_ifr
end
function t16277_g(t16302_a)
    Base.Experimental.@force_compile
    @nospecialize t16302_a
    return (t16303_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16303_a
        return (t16304_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16304_a
        return t16277_g(t16302_a, t16303_a, t16304_a)
end
end
end
function t16305_g(t16306_a)
    Base.Experimental.@force_compile
    @nospecialize t16306_a
    l16311_bound = t450_g((t16307_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16307_a
        l16308_p = getfield((t16307_a), 1)
        return (t16309_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16309_a
            t16310_ar = ml_iabs(l16308_p)
    return ml_max(t16310_ar, t16309_a)
end
end, t16306_a, 0)
    t16312_ar = ml_imul(2, l16311_bound)
    t16313_ar = ml_iadd(t16312_ar, 1)
    l16314_tab = ml_array_make(t16313_ar, NIL)
    t16315_ar = ml_list_rev(t16306_a)
    t16320_disc = ml_list_iter((t16316_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16316_a
        l16317_p = getfield((t16316_a), 1)
        l16318_cls = getfield((t16316_a), 2)
        t16319_ar = ml_iadd(l16317_p, l16311_bound)
    return ml_array_set!(l16314_tab, t16319_ar, l16318_cls)
end, t16315_ar)
    return _R39(l16311_bound, l16314_tab)
end
function t16321_g(t16322_a, t16323_a)
    Base.Experimental.@force_compile
    @nospecialize t16322_a
    @nospecialize t16323_a
    t16324_bl = ml_gt(t16323_a, getfield((t16322_a), :f1))
    t16325_br = true
    if !(t16324_bl)
        t16326_ar = ml_ineg(getfield((t16322_a), :f1))
        t16325_br = ml_lt(t16323_a, t16326_ar)
    end
    t16327_ifr = nothing
    if (t16325_br)
        t16327_ifr = NIL
    else
        t16328_ar = ml_iadd(t16323_a, getfield((t16322_a), :f1))
        t16327_ifr = ml_array_get(getfield((t16322_a), :f2), t16328_ar)
    end
    return t16327_ifr
end
function t16321_g(t16329_a)
    Base.Experimental.@force_compile
    @nospecialize t16329_a
    return (t16330_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16330_a
        return t16321_g(t16329_a, t16330_a)
end
end
function t16331_g(t16332_a, t16333_a)
    Base.Experimental.@force_compile
    @nospecialize t16332_a
    @nospecialize t16333_a
    t16334_scrut = t16333_a
    t16335_m = nothing
    t16336_md = false
    if !t16336_md
        if ((t16334_scrut) isa PNil)
            t16335_m = t16333_a
            t16336_md = true
        end
    end
    if !t16336_md
        l16339_r = nothing
        l16338_h = nothing
        l16337_t = nothing
        if ((t16334_scrut) isa PCons)
            l16339_r = getfield((t16334_scrut), :head)
            l16338_h = getfield((getfield((getfield((t16334_scrut), :head)), 1)), 1)
            l16337_t = getfield((t16334_scrut), :tail)
            t16340_ar = ml_list_length(l16338_h)
            t16341_ifr = nothing
            if (ml_le(t16340_ar, t16332_a))
                l16342_t_ = t16331_g(t16332_a, l16337_t)
                t16343_ifr = nothing
                if (ml_phys_eq(l16342_t_, l16337_t))
                    t16343_ifr = t16333_a
                else
                    t16343_ifr = PCons(l16339_r, l16342_t_)
                end
                t16341_ifr = t16343_ifr
            else
                t16341_ifr = NIL
            end
            t16335_m = t16341_ifr
            t16336_md = true
        end
    end
    if !t16336_md
        throw(Match_failure("meson.ml", 424, 4))
    end
    return t16335_m
end
function t16331_g(t16344_a)
    Base.Experimental.@force_compile
    @nospecialize t16344_a
    return (t16345_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16345_a
        return t16331_g(t16344_a, t16345_a)
end
end
function t16346_g(t16347_a, t16348_a, t16349_a)
    Base.Experimental.@force_compile
    @nospecialize t16347_a
    @nospecialize t16348_a
    @nospecialize t16349_a
    l16350_g = getfield((getfield((t16349_a), 1)), 1)
    l16351_ancestors = getfield((getfield((t16349_a), 1)), 2)
    l16352_insts = getfield((getfield((t16349_a), 2)), 1)
    l16353_offset = getfield((getfield((t16349_a), 2)), 2)
    l16354_size = getfield((getfield((t16349_a), 2)), 3)
    t16355_lv = t16348_a
    l16356_hyps = getfield((getfield((t16355_lv), 1)), 1)
    l16357_conc = getfield((getfield((t16355_lv), 1)), 2)
    l16358_tag = getfield((t16355_lv), 2)
    t16359_ar = ml_snd(l16357_conc)
    t16360_ar = ml_snd(l16350_g)
    t16361_ar = ((t16128_g))(t16347_a)
    l16362_allins = t505_g(t16361_ar, t16360_ar, t16359_ar, l16352_insts)
    t16363_lv = t16277_g(l16353_offset, l16352_insts, l16362_allins)
    l16364_locin = getfield((t16363_lv), 1)
    l16365_globin = getfield((t16363_lv), 2)
    l16369_mk_ihyp = (t16366_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16366_a
        l16367_h_ = t16094_g(l16353_offset, l16364_locin, t16366_a)
        t16368_tp = t16222_g(l16352_insts, l16367_h_, l16351_ancestors)
    return (l16367_h_, t16368_tp)
end
    l16370_newhyps = (((t339_g))(l16369_mk_ihyp))(l16356_hyps)
    t16371_ar = ml_deref(t15712_g)
    t16372_ar = ml_iadd(t16371_ar, 1)
    t16373_disc = ml_assign!(t15712_g, t16372_ar)
    t16374_ar = ((t632_g))(l16356_hyps)
    t16375_tp = ml_isub(l16354_size, t16374_ar)
    t16376_tp = ml_iadd(l16353_offset, t15711_g)
    t16377_tp = (l16365_globin, t16376_tp, t16375_tp)
    return (l16370_newhyps, t16377_tp)
end
function t16346_g(t16378_a)
    Base.Experimental.@force_compile
    @nospecialize t16378_a
    return (t16379_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16379_a
        return (t16380_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16380_a
        return t16346_g(t16378_a, t16379_a, t16380_a)
end
end
end
function t16381_g(t16382_a, t16383_a, t16384_a, t16385_a)
    Base.Experimental.@force_compile
    @nospecialize t16382_a
    @nospecialize t16383_a
    @nospecialize t16384_a
    @nospecialize t16385_a
    return t695_g((t16386_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16386_a
        t16387_ar = t16346_g(t16382_a, t16386_a, t16384_a)
        t16388_ar = ml_snd(t16386_a)
    return (((t16385_a))(t16388_ar))(t16387_ar)
end, t16383_a)
end
function t16381_g(t16389_a)
    Base.Experimental.@force_compile
    @nospecialize t16389_a
    return (t16390_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16390_a
        return (t16391_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16391_a
        return (t16392_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16392_a
        return t16381_g(t16389_a, t16390_a, t16391_a, t16392_a)
end
end
end
end
function t16393_g(t16394_a, t16395_a, t16396_a)
    Base.Experimental.@force_compile
    @nospecialize t16394_a
    @nospecialize t16395_a
    @nospecialize t16396_a
    l16397_g = getfield((getfield((t16395_a), 1)), 1)
    l16398_ancestors = getfield((getfield((t16395_a), 1)), 2)
    l16402_tup = getfield((t16395_a), 2)
    l16399_insts = getfield((getfield((t16395_a), 2)), 1)
    l16400_offset = getfield((getfield((t16395_a), 2)), 2)
    l16401_size = getfield((getfield((t16395_a), 2)), 3)
    l16403_pr = ml_fst(l16397_g)
    l16404_newancestors = t16238_g(l16399_insts, l16397_g, l16398_ancestors)
    l16405_newstate = ((l16397_g, l16404_newancestors), l16402_tup)
    t16406_tryr = nothing
    try
        t16408_bl = ml_deref(t15705_g)
        t16409_br = false
        if t16408_bl
            t16409_br = ml_gt(l16403_pr, 0)
        end
        t16410_ifr = nothing
        if (t16409_br)
            t16410_ifr = ml_failwith("meson_expand")
        else
            l16411_arules = t15745_g(l16403_pr, l16398_ancestors)
            t16410_ifr = t16381_g(0, l16411_arules, l16405_newstate, t16396_a)
        end
        t16406_tryr = t16410_ifr
    catch t16412_exn
        if !(t16412_exn isa MLException); rethrow(); end
        t16407_tryd = false
        if !t16407_tryd
            if ((t16412_exn) isa _E30)
                t16406_tryr = ml_failwith("meson_expand")
                t16407_tryd = true
            end
        end
        if !t16407_tryd
            if ((t16412_exn) isa HolError)
                t16413_tryr = nothing
                try
                    t16415_ar = t16321_g(t16394_a, l16403_pr)
                    l16416_crules = t16331_g(l16401_size, t16415_ar)
                    t16413_tryr = t16381_g(l16400_offset, l16416_crules, l16405_newstate, t16396_a)
                catch t16417_exn
                    if !(t16417_exn isa MLException); rethrow(); end
                    t16414_tryd = false
                    if !t16414_tryd
                        if ((t16417_exn) isa _E30)
                            t16413_tryr = ml_failwith("meson_expand")
                            t16414_tryd = true
                        end
                    end
                    if !t16414_tryd
                        if ((t16417_exn) isa HolError)
                            t16413_tryr = ml_failwith("meson_expand")
                            t16414_tryd = true
                        end
                    end
                    if !t16414_tryd; rethrow(); end
                end
                t16406_tryr = t16413_tryr
                t16407_tryd = true
            end
        end
        if !t16407_tryd; rethrow(); end
    end
    return t16406_tryr
end
function t16393_g(t16418_a)
    Base.Experimental.@force_compile
    @nospecialize t16418_a
    return (t16419_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16419_a
        return (t16420_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16420_a
        return t16393_g(t16418_a, t16419_a, t16420_a)
end
end
end
function t16421_g(t16422_a)
    Base.Experimental.@force_compile
    @nospecialize t16422_a
    t16423_cell = MLRef(nothing)
    t16424_cell = MLRef(nothing)
    t16423_cell[] = (t16425_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16425_a
        return (t16426_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16426_a
            l16431_state = t16426_a
            l16427_g = getfield((getfield((t16426_a), 1)), 1)
            l16428_insts = getfield((getfield((t16426_a), 2)), 1)
            l16429_offset = getfield((getfield((t16426_a), 2)), 2)
            l16430_size = getfield((getfield((t16426_a), 2)), 3)
            return (t16432_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16432_a
                t16433_ifr = nothing
                if (ml_lt(t16425_a, 0))
                    t16433_ifr = ml_failwith("expand_goal: too deep")
                else
                    t16433_ifr = t16393_g(t16422_a, l16431_state, (t16434_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16434_a
                        return (t16435_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16435_a
                            l16437_newstate = t16435_a
                            l16436_pinsts = getfield((getfield((t16435_a), 2)), 1)
                            t16456_ar = t16201_g((t16438_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16438_a
                                l16439_gs = getfield((t16438_a), 1)
                                l16440_newinsts = getfield((getfield((t16438_a), 2)), 1)
                                l16441_newoffset = getfield((getfield((t16438_a), 2)), 2)
                                l16442_newsize = getfield((getfield((t16438_a), 2)), 3)
                                t16443_lv = t16277_g(l16429_offset, l16436_pinsts, l16440_newinsts)
                                l16444_locin = getfield((t16443_lv), 1)
                                l16445_globin = getfield((t16443_lv), 2)
                                l16446_g_ = _C38(l16427_g, l16439_gs, t16434_a, l16429_offset, l16444_locin)
                                t16447_bl = t15817_g(l16445_globin, l16428_insts)
                                t16448_br = false
                                if t16447_bl
                                    t16448_br = ml_eq(l16439_gs, NIL)
                                end
                                t16449_ifr = nothing
                                if (t16448_br)
                                    t16450_tryr = nothing
                                    try
                                        t16450_tryr = ((t16432_a))((l16446_g_, (l16445_globin, l16441_newoffset, l16430_size)))
                                    catch t16452_exn
                                        if !(t16452_exn isa MLException); rethrow(); end
                                        t16451_tryd = false
                                        if !t16451_tryd
                                            if ((t16452_exn) isa HolError)
                                                t16450_tryr = ml_raise(_Es31)
                                                t16451_tryd = true
                                            end
                                        end
                                        if !t16451_tryd; rethrow(); end
                                    end
                                    t16449_ifr = t16450_tryr
                                else
                                    t16453_tryr = nothing
                                    try
                                        t16453_tryr = ((t16432_a))((l16446_g_, (l16445_globin, l16441_newoffset, l16442_newsize)))
                                    catch t16455_exn
                                        if !(t16455_exn isa MLException); rethrow(); end
                                        t16454_tryd = false
                                        if !t16454_tryd
                                            if ((t16455_exn) isa _E30)
                                                t16453_tryr = ml_failwith("expand_goal")
                                                t16454_tryd = true
                                            end
                                        end
                                        if !t16454_tryd
                                            if ((t16455_exn) isa HolError)
                                                t16453_tryr = ml_failwith("expand_goal")
                                                t16454_tryd = true
                                            end
                                        end
                                        if !t16454_tryd; rethrow(); end
                                    end
                                    t16449_ifr = t16453_tryr
                                end
    return t16449_ifr
end)
                            t16457_ar = ml_isub(t16425_a, 1)
    return ((((t16424_cell[]))(t16457_ar))(l16437_newstate))(t16456_ar)
end
end)
                end
    return t16433_ifr
end
end
end
    t16424_cell[] = (t16458_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16458_a
        return (t16459_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16459_a
            l16460_gl = getfield((t16459_a), 1)
            l16464_tup = getfield((t16459_a), 2)
            l16461_insts = getfield((getfield((t16459_a), 2)), 1)
            l16462_offset = getfield((getfield((t16459_a), 2)), 2)
            l16463_size = getfield((getfield((t16459_a), 2)), 3)
            return (t16465_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16465_a
                t16466_scrut = l16460_gl
                t16467_m = nothing
                t16468_md = false
                if !t16468_md
                    if ((t16466_scrut) isa PNil)
                        t16467_m = ((t16465_a))((NIL, l16464_tup))
                        t16468_md = true
                    end
                end
                if !t16468_md
                    l16469_g = nothing
                    if (((t16466_scrut) isa PCons) && ((getfield((t16466_scrut), :tail)) isa PNil))
                        l16469_g = getfield((t16466_scrut), :head)
                        t16467_m = ((((t16423_cell[]))(t16458_a))((l16469_g, l16464_tup)))((t16470_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16470_a
                            l16471_g_ = getfield((t16470_a), 1)
                            l16472_stup = getfield((t16470_a), 2)
    return ((t16465_a))((PCons(l16471_g_, NIL), l16472_stup))
end)
                        t16468_md = true
                    end
                end
                if !t16468_md
                    l16473_gl = t16466_scrut
                    t16474_ar = ml_deref(t15706_g)
                    t16475_ifr = nothing
                    if (ml_ge(l16463_size, t16474_ar))
                        t16476_ar = ml_deref(t15707_g)
                        l16477_lsize = ml_idiv(l16463_size, t16476_ar)
                        l16478_rsize = ml_isub(l16463_size, l16477_lsize)
                        t16479_ar = ((t632_g))(l16473_gl)
                        t16480_ar = ml_idiv(t16479_ar, 2)
                        t16481_lv = t724_g(t16480_ar, l16473_gl)
                        l16482_lgoals = getfield((t16481_lv), 1)
                        l16483_rgoals = getfield((t16481_lv), 2)
                        t16484_tryr = nothing
                        try
                            t16500_ar = t16201_g((t16486_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16486_a
                                l16487_lg_ = getfield((t16486_a), 1)
                                l16488_i = getfield((getfield((t16486_a), 2)), 1)
                                l16489_off = getfield((getfield((t16486_a), 2)), 2)
                                l16490_n = getfield((getfield((t16486_a), 2)), 3)
                                t16496_ar = t16201_g((t16491_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16491_a
                                    l16492_rg_ = getfield((t16491_a), 1)
                                    l16493_ztup = getfield((t16491_a), 2)
                                    t16494_tp = ml_append_list(l16487_lg_, l16492_rg_)
                                    t16495_ar = (t16494_tp, l16493_ztup)
    return ((t16465_a))(t16495_ar)
end)
                                t16497_tp = ml_iadd(l16490_n, l16478_rsize)
                                t16498_tp = (l16488_i, l16489_off, t16497_tp)
                                t16499_ar = (l16483_rgoals, t16498_tp)
    return ((((t16424_cell[]))(t16458_a))(t16499_ar))(t16496_ar)
end)
                            t16484_tryr = ((((t16424_cell[]))(t16458_a))((l16482_lgoals, (l16461_insts, l16462_offset, l16477_lsize))))(t16500_ar)
                        catch t16501_exn
                            if !(t16501_exn isa MLException); rethrow(); end
                            t16485_tryd = false
                            if !t16485_tryd
                                if ((t16501_exn) isa HolError)
                                    t16520_ar = t16201_g((t16502_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16502_a
                                        l16503_rg_ = getfield((t16502_a), 1)
                                        l16504_i = getfield((getfield((t16502_a), 2)), 1)
                                        l16505_off = getfield((getfield((t16502_a), 2)), 2)
                                        l16506_n = getfield((getfield((t16502_a), 2)), 3)
                                        t16516_ar = t16201_g((t16507_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16507_a
                                            l16508_lg_ = getfield((t16507_a), 1)
                                            l16510_ztup = getfield((t16507_a), 2)
                                            l16509_fsize = getfield((getfield((t16507_a), 2)), 3)
                                            t16511_ar = ml_iadd(l16477_lsize, l16509_fsize)
                                            t16512_ar = ml_iadd(l16506_n, l16478_rsize)
                                            t16513_ifr = nothing
                                            if (ml_le(t16512_ar, t16511_ar))
                                                t16513_ifr = ml_failwith("repetition of demigoal pair")
                                            else
                                                t16514_tp = ml_append_list(l16508_lg_, l16503_rg_)
                                                t16515_ar = (t16514_tp, l16510_ztup)
                                                t16513_ifr = ((t16465_a))(t16515_ar)
                                            end
    return t16513_ifr
end)
                                        t16517_tp = ml_iadd(l16506_n, l16478_rsize)
                                        t16518_tp = (l16504_i, l16505_off, t16517_tp)
                                        t16519_ar = (l16482_lgoals, t16518_tp)
    return ((((t16424_cell[]))(t16458_a))(t16519_ar))(t16516_ar)
end)
                                    t16484_tryr = ((((t16424_cell[]))(t16458_a))((l16483_rgoals, (l16461_insts, l16462_offset, l16477_lsize))))(t16520_ar)
                                    t16485_tryd = true
                                end
                            end
                            if !t16485_tryd; rethrow(); end
                        end
                        t16475_ifr = t16484_tryr
                    else
                        t16521_scrut = l16473_gl
                        t16522_m = nothing
                        t16523_md = false
                        if !t16523_md
                            l16525_g = nothing
                            l16524_gs = nothing
                            if ((t16521_scrut) isa PCons)
                                l16525_g = getfield((t16521_scrut), :head)
                                l16524_gs = getfield((t16521_scrut), :tail)
                                t16533_ar = t16201_g((t16526_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16526_a
                                    l16527_g_ = getfield((t16526_a), 1)
                                    l16528_stup = getfield((t16526_a), 2)
                                    t16532_ar = t16201_g((t16529_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16529_a
                                        l16530_gs_ = getfield((t16529_a), 1)
                                        l16531_ftup = getfield((t16529_a), 2)
    return ((t16465_a))((PCons(l16527_g_, l16530_gs_), l16531_ftup))
end)
    return ((((t16424_cell[]))(t16458_a))((l16524_gs, l16528_stup)))(t16532_ar)
end)
                                t16522_m = ((((t16423_cell[]))(t16458_a))((l16525_g, l16464_tup)))(t16533_ar)
                                t16523_md = true
                            end
                        end
                        if !t16523_md
                            throw(Match_failure("meson.ml", 516, 16))
                        end
                        t16475_ifr = t16522_m
                    end
                    t16467_m = t16475_ifr
                    t16468_md = true
                end
                if !t16468_md
                    throw(Match_failure("meson.ml", 494, 6))
                end
    return t16467_m
end
end
end
    return (t16534_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16534_a
        return (t16535_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16535_a
            return (t16536_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16536_a
                return (t16537_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16537_a
                    t16538_tp = ml_imul(2, t15711_g)
                    t16539_tp = (NIL, t16538_tp, t16536_a)
                    t16540_ar = (t16534_a, t16539_tp)
    return ((((t16423_cell[]))(t16535_a))(t16540_ar))(t16537_a)
end
end
end
end
end
function t16541_g(t16542_a, t16543_a, t16544_a, t16545_a, t16546_a)
    Base.Experimental.@force_compile
    @nospecialize t16542_a
    @nospecialize t16543_a
    @nospecialize t16544_a
    @nospecialize t16545_a
    @nospecialize t16546_a
    t16547_cell = MLRef(nothing)
    t16547_cell[] = (t16548_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16548_a
        return (t16549_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16549_a
            t16550_ifr = nothing
            if (ml_gt(t16548_a, t16545_a))
                t16550_ifr = ml_failwith("solve_goal: Too deep")
            else
                t16551_bl = ml_deref(t15710_g)
                t16552_br = false
                if t16551_bl
                    t16552_br = ml_deref(t1014_g)
                end
                t16553_ifr = nothing
                if (t16552_br)
                    t16554_ar = ml_string_of_int(t16548_a)
                    t16555_ar = ml_string_concat(t16554_ar, ".")
                    t16556_ar = ml_string_concat("Searching with maximum size ", t16555_ar)
                    t16557_ar = ml_string_concat(" inferences so far. ", t16556_ar)
                    t16558_ar = ml_deref(t15712_g)
                    t16559_ar = ml_string_of_int(t16558_ar)
                    t16560_ar = ml_string_concat(t16559_ar, t16557_ar)
                    t16561_disc = ml_format_print_string(t16560_ar)
                    t16553_ifr = ml_format_print_newline(nothing)
                else
                    t16562_ifr = nothing
                    if (ml_deref(t1014_g))
                        t16563_ar = ml_deref(t15712_g)
                        t16564_ar = ml_string_of_int(t16563_ar)
                        t16565_ar = ml_string_concat(t16564_ar, "..")
                        t16566_disc = ml_format_print_string(t16565_ar)
                        t16562_ifr = ml_format_print_flush(nothing)
                    end
                    t16553_ifr = t16562_ifr
                end
                t16550_ifr = t16553_ifr
            end
            t16567_disc = t16550_ifr
            t16568_tryr = nothing
            try
                t16570_ifr = nothing
                if (t16543_a)
                    t16570_ifr = ((((((t16421_g))(t16542_a))(t16549_a))(t16548_a))(100000))((t16571_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16571_a
    return t16571_a
end)
                else
                    t16570_ifr = ((((((t16421_g))(t16542_a))(t16549_a))(100000))(t16548_a))((t16572_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16572_a
    return t16572_a
end)
                end
                l16573_gi = t16570_ifr
                t16574_bl = ml_deref(t15710_g)
                t16575_br = false
                if t16574_bl
                    t16575_br = ml_deref(t1014_g)
                end
                t16576_ifr = nothing
                if (t16575_br)
                    t16577_ar = ml_deref(t15712_g)
                    t16578_ar = ml_string_of_int(t16577_ar)
                    t16579_ar = ml_string_concat(t16578_ar, " inferences.")
                    t16580_ar = ml_string_concat("Goal solved with ", t16579_ar)
                    t16581_disc = ml_format_print_string(t16580_ar)
                    t16576_ifr = ml_format_print_newline(nothing)
                else
                    t16582_ifr = nothing
                    if (ml_deref(t1014_g))
                        t16583_ar = ml_deref(t15712_g)
                        t16584_ar = ml_string_of_int(t16583_ar)
                        t16585_ar = ml_string_concat("solved at ", t16584_ar)
                        t16586_disc = ml_format_print_string(t16585_ar)
                        t16582_ifr = ml_format_print_newline(nothing)
                    end
                    t16576_ifr = t16582_ifr
                end
                t16587_disc = t16576_ifr
                t16568_tryr = l16573_gi
            catch t16588_exn
                if !(t16588_exn isa MLException); rethrow(); end
                t16569_tryd = false
                if !t16569_tryd
                    if ((t16588_exn) isa HolError)
                        t16589_ar = ml_iadd(t16548_a, t16546_a)
                        t16568_tryr = (((t16547_cell[]))(t16589_ar))(t16549_a)
                        t16569_tryd = true
                    end
                end
                if !t16569_tryd; rethrow(); end
            end
    return t16568_tryr
end
end
    return (t16590_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16590_a
    return (((t16547_cell[]))(t16544_a))((t16590_a, NIL))
end
end
function t16541_g(t16591_a)
    Base.Experimental.@force_compile
    @nospecialize t16591_a
    return (t16592_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16592_a
        return (t16593_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16593_a
        return (t16594_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16594_a
        return (t16595_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16595_a
        return t16541_g(t16591_a, t16592_a, t16593_a, t16594_a, t16595_a)
end
end
end
end
end
const t16596_g = let
    l16609_eqt = (t16597_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16597_a
        l16598_a1 = getfield((t16597_a), 1)
        l16599_b1 = getfield((getfield((t16597_a), 2)), 1)
        l16600_c1 = getfield((getfield((t16597_a), 2)), 2)
        return (t16601_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16601_a
            l16602_a2 = getfield((t16601_a), 1)
            l16603_b2 = getfield((getfield((t16601_a), 2)), 1)
            l16604_c2 = getfield((getfield((t16601_a), 2)), 2)
            t16605_bl = ml_eq(l16598_a1, l16602_a2)
            t16606_br = false
            if t16605_bl
                t16607_bl = ml_eq(l16599_b1, l16603_b2)
                t16608_br = false
                if t16607_bl
                    t16608_br = equals_thm(l16600_c1, l16604_c2)
                end
                t16606_br = t16608_br
            end
    return t16606_br
end
end
    t16610_cell = MLRef(nothing)
    t16610_cell[] = (t16611_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16611_a
        return (t16612_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16612_a
            return (t16613_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16613_a
                return (t16614_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16614_a
                    return (t16615_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16615_a
                        t16616_scrut = t16614_a
                        t16617_m = nothing
                        t16618_md = false
                        if !t16618_md
                            if ((t16616_scrut) isa PNil)
                                t16617_m = t16615_a
                                t16618_md = true
                            end
                        end
                        if !t16618_md
                            l16620_h = nothing
                            l16619_t = nothing
                            if ((t16616_scrut) isa PCons)
                                l16620_h = getfield((t16616_scrut), :head)
                                l16619_t = getfield((t16616_scrut), :tail)
                                t16621_ar = ml_append_list(t16613_a, l16619_t)
                                t16622_tp = (((t339_g))(t15713_g))(t16621_ar)
                                t16623_tp = (t16622_tp, l16620_h)
                                l16624_nw = (t16623_tp, (t16611_a, t16612_a))
                                t16625_ar = ml_append_list(t16613_a, PCons(l16620_h, NIL))
                                t16626_ar = ml_iadd(t16611_a, 1)
                                t16617_m = ((((((t16610_cell[]))(t16626_ar))(t16612_a))(t16625_ar))(l16619_t))(PCons(l16624_nw, t16615_a))
                                t16618_md = true
                            end
                        end
                        if !t16618_md
                            throw(Match_failure("meson.ml", 567, 6))
                        end
    return t16617_m
end
end
end
end
end
    l16641_fol_of_hol_clause = (t16627_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16627_a
        t16628_ar = hyp(t16627_a)
        l16629_lconsts = freesl(t16628_ar)
        l16630_tm = concl(t16627_a)
        l16631_hlits = ((t2152_g))(l16630_tm)
        t16632_ar = (((t15949_g))(NIL))(l16629_lconsts)
        l16633_flits = (((t339_g))(t16632_ar))(l16631_hlits)
        l16634_basics = ((((((t16610_cell[]))(0))(t16627_a))(NIL))(l16633_flits))(NIL)
        t16637_ifr = nothing
        if (t592_g((t16635_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16635_a
            l16636_p = getfield((t16635_a), 1)
    return ml_lt(l16636_p, 0)
end, l16633_flits))
            t16638_tp = (((t339_g))(t15713_g))(l16633_flits)
            t16639_tp = (t16638_tp, (1, NIL))
            t16640_c = (t16639_tp, (-1, t16627_a))
            t16637_ifr = PCons(t16640_c, l16634_basics)
        else
            t16637_ifr = l16634_basics
        end
    return t16637_ifr
end
    (t16642_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16642_a
        l16643_tab = ml_hashtbl_create(97)
        l16657_keep = (t16644_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16644_a
            l16647_r = t16644_a
            l16645_a = getfield((t16644_a), 1)
            l16646_b = getfield((getfield((t16644_a), 2)), 1)
            return (t16648_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16648_a
                l16649_key = ml_hash((l16645_a, l16646_b))
                t16650_tryr = nothing
                try
                    t16650_tryr = ml_hashtbl_find(l16643_tab, l16649_key)
                catch t16652_exn
                    if !(t16652_exn isa MLException); rethrow(); end
                    t16651_tryd = false
                    if !t16651_tryd
                        if ((t16652_exn) isa Not_found)
                            t16650_tryr = NIL
                            t16651_tryd = true
                        end
                    end
                    if !t16651_tryd; rethrow(); end
                end
                l16653_bucket = t16650_tryr
                t16654_ar = ((l16609_eqt))(l16647_r)
                t16655_ifr = nothing
                if (t620_g(t16654_ar, l16653_bucket))
                    t16655_ifr = t16648_a
                else
                    t16656_disc = ml_hashtbl_replace(l16643_tab, l16649_key, PCons(l16647_r, l16653_bucket))
                    t16655_ifr = PCons(l16647_r, t16648_a)
                end
    return t16655_ifr
end
end
        l16661_rawrules = t450_g((t16658_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16658_a
            return (t16659_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16659_a
                t16660_ar = ((l16641_fol_of_hol_clause))(t16658_a)
    return t450_g(l16657_keep, t16660_ar, t16659_a)
end
end, t16642_a, NIL)
        t16662_ar = (((t301_g))(ml_fst))(ml_snd)
        t16663_ar = (((t301_g))(t16662_ar))(ml_fst)
        t16664_ar = (((t339_g))(t16663_ar))(l16661_rawrules)
        l16665_prs = t918_g(t16664_ar)
        l16666_groups = ml_hashtbl_create(17)
        t16667_ar = ml_list_rev(l16661_rawrules)
        t16676_disc = ml_list_iter((t16668_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16668_a
            l16670_r = t16668_a
            l16669_p = getfield((getfield((getfield((t16668_a), 1)), 2)), 1)
            t16671_tryr = nothing
            try
                t16671_tryr = ml_hashtbl_find(l16666_groups, l16669_p)
            catch t16673_exn
                if !(t16673_exn isa MLException); rethrow(); end
                t16672_tryd = false
                if !t16672_tryd
                    if ((t16673_exn) isa Not_found)
                        t16671_tryr = NIL
                        t16672_tryd = true
                    end
                end
                if !t16672_tryd; rethrow(); end
            end
            t16674_c = t16671_tryr
            t16675_ar = PCons(l16670_r, t16674_c)
    return ml_hashtbl_replace(l16666_groups, l16669_p, t16675_ar)
end, t16667_ar)
        l16679_prules = (((t339_g))((t16677_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16677_a
            t16678_tp = ml_hashtbl_find(l16666_groups, t16677_a)
    return (t16677_a, t16678_tp)
end))(l16665_prs)
        l16686_srules = t889_g((t16680_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16680_a
            l16681_p = getfield((t16680_a), 1)
            return (t16682_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16682_a
                l16683_q = getfield((t16682_a), 1)
                t16684_ar = ml_iabs(l16683_q)
                t16685_ar = ml_iabs(l16681_p)
    return ml_le(t16685_ar, t16684_ar)
end
end, l16679_prules)
    return l16686_srules
end
end
const t16687_g = let
    l16695_optimize_clause_order = (t16688_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16688_a
    return t889_g((t16689_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16689_a
            l16690_l1 = getfield((getfield((t16689_a), 1)), 1)
            return (t16691_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16691_a
                l16692_l2 = getfield((getfield((t16691_a), 1)), 1)
                t16693_ar = ((t632_g))(l16692_l2)
                t16694_ar = ((t632_g))(l16690_l1)
    return ml_le(t16694_ar, t16693_ar)
end
end, t16688_a)
end
    t339_g((t16696_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16696_a
        l16697_a = getfield((t16696_a), 1)
        l16698_b = getfield((t16696_a), 2)
        t16699_tp = ((l16695_optimize_clause_order))(l16698_b)
    return (l16697_a, t16699_tp)
end)
end
const t16700_initres = let
    l16701_DISJ_AC = t11484_g(t11514_g)
    t16702_ar = t5809_g("a \\/ b <=> ~b ==> a")
    t16703_ar = ((t14044_g))(t16702_ar)
    l16704_imp_CONV = ((t10225_g))(t16703_ar)
    t16705_ar = t5809_g("~(~a) <=> a")
    t16706_c = ((t14044_g))(t16705_ar)
    t16707_c = PCons(t16706_c, NIL)
    t16708_ar = t5809_g("~(a \\/ b) <=> ~a /\\ ~b")
    t16709_c = ((t14044_g))(t16708_ar)
    t16710_ar = PCons(t16709_c, t16707_c)
    l16711_push_CONV = t11246_g(t6265_g, t16710_ar)
    t16712_ar = t5809_g("~a \\/ ~b <=> ~(a /\\ b)")
    t16713_c = ((t14044_g))(t16712_ar)
    t16714_ar = PCons(t16713_c, NIL)
    l16715_pull_CONV = t11246_g(t6262_g, t16714_ar)
    t16716_ar = t5809_g("~p <=> p ==> F")
    t16717_ar = ((t14044_g))(t16716_ar)
    l16718_imf_CONV = ((t10225_g))(t16717_ar)
    l16719_memory = ml_ref(NIL)
    l16721_clear_contrapos_cache = (t16720_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16720_a
    return ml_assign!(l16719_memory, NIL)
end
    l16754_make_hol_contrapos = (t16722_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16722_a
        l16723_n = getfield((t16722_a), 1)
        l16724_th = getfield((t16722_a), 2)
        l16725_tm = concl(l16724_th)
        l16726_key = (l16723_n, l16725_tm)
        t16727_tryr = nothing
        try
            t16729_ar = ml_deref(l16719_memory)
            t16727_tryr = t816_g(l16726_key, t16729_ar)
        catch t16730_exn
            if !(t16730_exn isa MLException); rethrow(); end
            t16728_tryd = false
            if !t16728_tryd
                if ((t16730_exn) isa HolError)
                    t16731_ifr = nothing
                    if (ml_lt(l16723_n, 0))
                        t16732_ar = (((t5919_g))(l16715_pull_CONV))(l16718_imf_CONV)
                        t16731_ifr = t6333_g(t16732_ar, l16724_th)
                    else
                        l16733_djs = ((t2152_g))(l16725_tm)
                        t16734_ifr = nothing
                        if (ml_eq(l16723_n, 0))
                            t16734_ifr = l16724_th
                        else
                            t16735_lv = t724_g(l16723_n, l16733_djs)
                            l16736_ldjs = getfield((t16735_lv), 1)
                            l16737_rdjs = getfield((t16735_lv), 2)
                            t16738_ar = t332_g(l16737_rdjs)
                            t16739_c = ml_append_list(l16736_ldjs, t16738_ar)
                            t16740_c = t325_g(l16737_rdjs)
                            l16741_ndjs = PCons(t16740_c, t16739_c)
                            t16742_tp = ((t7042_g))(l16741_ndjs)
                            t16743_ar = (l16725_tm, t16742_tp)
                            t16744_ar = mk_eq(t16743_ar)
                            t16745_ar = ((l16701_DISJ_AC))(t16744_ar)
                            t16734_ifr = EQ_MP(t16745_ar, l16724_th)
                        end
                        l16746_acth = t16734_ifr
                        t16747_ar = ((t632_g))(l16733_djs)
                        t16748_ifr = nothing
                        if (ml_eq(t16747_ar, 1))
                            t16748_ifr = l16746_acth
                        else
                            t16749_ar = (((t5919_g))(l16704_imp_CONV))(l16711_push_CONV)
                            t16748_ifr = t6333_g(t16749_ar, l16746_acth)
                        end
                        l16750_fth = t16748_ifr
                        t16751_c = ml_deref(l16719_memory)
                        t16752_ar = PCons((l16726_key, l16750_fth), t16751_c)
                        t16753_disc = ml_assign!(l16719_memory, t16752_ar)
                        t16731_ifr = l16750_fth
                    end
                    t16727_tryr = t16731_ifr
                    t16728_tryd = true
                end
            end
            if !t16728_tryd; rethrow(); end
        end
    return t16727_tryr
end
    t16755_lv = (l16721_clear_contrapos_cache, l16754_make_hol_contrapos)
    l16756_clear_contrapos_cache = getfield((t16755_lv), 1)
    l16757_make_hol_contrapos = getfield((t16755_lv), 2)
    (l16756_clear_contrapos_cache, l16757_make_hol_contrapos)
end
const t16758_g = getfield(t16700_initres, 1)
const t16759_g = getfield(t16700_initres, 2)
const t16760_g = let
    t16761_ar = t5809_g("(p ==> ~p) <=> ~p")
    t16762_c = ((t14044_g))(t16761_ar)
    t16763_c = PCons(t16762_c, NIL)
    t16764_ar = t5809_g("(~p ==> p) <=> p")
    t16765_c = ((t14044_g))(t16764_ar)
    t16766_ar = PCons(t16765_c, t16763_c)
    t11261_g(t282_g, t16766_ar)
end
const t16767_g = let
    l16772_hol_negate = (t16768_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16768_a
        t16769_tryr = nothing
        try
            t16769_tryr = t2161_g(t16768_a)
        catch t16771_exn
            if !(t16771_exn isa MLException); rethrow(); end
            t16770_tryd = false
            if !t16770_tryd
                if ((t16771_exn) isa HolError)
                    t16769_tryr = ((t7168_g))(t16768_a)
                    t16770_tryd = true
                end
            end
            if !t16770_tryd; rethrow(); end
        end
    return t16769_tryr
end
    l16779_merge_inst = (t16773_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16773_a
        l16774_t = getfield((t16773_a), 1)
        l16775_x = getfield((t16773_a), 2)
        return (t16776_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16776_a
            t16777_tp = t16045_g(t16776_a, l16774_t)
            t16778_c = (t16777_tp, l16775_x)
    return PCons(t16778_c, t16776_a)
end
end
    t16780_cell = MLRef(nothing)
    t16780_cell[] = (t16781_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16781_a
        return (t16782_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16782_a
            return (t16783_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16783_a
                l16784_g = nothing
                l16785_gs = nothing
                l16786_n = nothing
                l16787_th = nothing
                l16788_offset = nothing
                l16789_locin = nothing
                if ((t16783_a) isa _C38)
                    l16784_g = getfield((t16783_a), :f1)
                    l16785_gs = getfield((t16783_a), :f2)
                    l16786_n = getfield((getfield((t16783_a), :f3)), 1)
                    l16787_th = getfield((getfield((t16783_a), :f3)), 2)
                    l16788_offset = getfield((t16783_a), :f4)
                    l16789_locin = getfield((t16783_a), :f5)
                else
                    throw(Match_failure("meson.ml", 668, 6))
                end
                l16790_newins = t450_g(l16779_merge_inst, l16789_locin, t16782_a)
                l16791_g_ = t16061_g(l16790_newins, l16784_g)
                l16792_hol_g = t16023_g(t16781_a, l16791_g_)
                t16793_ar = (((t16780_cell[]))(t16781_a))(l16790_newins)
                l16794_ths = (((t339_g))(t16793_ar))(l16785_gs)
                t16795_ifr = nothing
                if (equals_thm(l16787_th, t6480_g))
                    t16795_ifr = ASSUME(l16792_hol_g)
                else
                    l16796_cth = ((t16759_g))((l16786_n, l16787_th))
                    t16797_ifr = nothing
                    if (ml_eq(l16794_ths, NIL))
                        t16797_ifr = l16796_cth
                    else
                        t16798_ar = t476_g(t6508_g, l16794_ths)
                        t16797_ifr = (((t8160_g))(l16796_cth))(t16798_ar)
                    end
                    t16795_ifr = t16797_ifr
                end
                l16799_hth = t16795_ifr
                l16800_ith = ((((t8158_g))(t282_g))(l16799_hth))(l16792_hol_g)
                t16801_ar = concl(l16800_ith)
                t16802_ar = ((l16772_hol_negate))(t16801_ar)
                t16803_ar = (((t6650_g))(t16802_ar))(l16800_ith)
    return ((t16760_g))(t16803_ar)
end
end
end
    (t16804_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16804_a
        return (t16805_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16805_a
            return (t16806_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16806_a
                l16807_next = ml_ref(-1)
                l16808_newvars = ml_ref(NIL)
                l16836_hv = (t16809_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16809_a
                    t16810_tryr = nothing
                    try
                        t16810_tryr = ((t15883_g))(t16809_a)
                    catch t16812_exn
                        if !(t16812_exn isa MLException); rethrow(); end
                        t16811_tryd = false
                        if !t16811_tryd
                            if ((t16812_exn) isa HolError)
                                t16813_tryr = nothing
                                try
                                    t16815_ar = ml_deref(l16808_newvars)
                                    t16813_tryr = t829_g(t16809_a, t16815_ar)
                                catch t16816_exn
                                    if !(t16816_exn isa MLException); rethrow(); end
                                    t16814_tryd = false
                                    if !t16814_tryd
                                        if ((t16816_exn) isa HolError)
                                            t16817_ar = ml_deref(l16807_next)
                                            t16818_ifr = nothing
                                            if (ml_ge(t16817_ar, 0))
                                                t16818_ifr = ml_deref(l16807_next)
                                            else
                                                t16818_ifr = t450_g((t16819_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16819_a
                                                    return (t16820_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16820_a
                                                        t16821_c = hyp(t16819_a)
                                                        t16822_c = concl(t16819_a)
                                                        t16823_ar = PCons(t16822_c, t16821_c)
                                                        t16824_ar = ((t1690_g))(t16823_ar)
    return ml_max(t16820_a, t16824_ar)
end
end, t16804_a, 1)
                                            end
                                            l16825_n = t16818_ifr
                                            t16826_ar = ml_imod(t16809_a, t15711_g)
                                            t16827_ar = ((t15883_g))(t16826_ar)
                                            t16828_tp = type_of(t16827_ar)
                                            t16829_ar = (l16825_n, t16828_tp)
                                            l16830_gv = t1683_g(t16829_ar)
                                            t16831_ar = ml_iadd(l16825_n, 1)
                                            t16832_disc = ml_assign!(l16807_next, t16831_ar)
                                            t16833_c = ml_deref(l16808_newvars)
                                            t16834_ar = PCons((l16830_gv, t16809_a), t16833_c)
                                            t16835_disc = ml_assign!(l16808_newvars, t16834_ar)
                                            t16813_tryr = l16830_gv
                                            t16814_tryd = true
                                        end
                                    end
                                    if !t16814_tryd; rethrow(); end
                                end
                                t16810_tryr = t16813_tryr
                                t16811_tryd = true
                            end
                        end
                        if !t16811_tryd; rethrow(); end
                    end
    return t16810_tryr
end
    return ((((t16780_cell[]))(l16836_hv))(t16805_a))(t16806_a)
end
end
end
end
const t16837_g = let
    t16838_ar = ((t8871_g))(t14044_g)
    t16839_ar = ((t11330_g))(NIL)
    t16840_ar = t5809_g("x:A = y")
    t16841_ar = t13728_g(t16840_ar)
    t16842_ar = t11320_g(NIL)
    t16843_ar = (((t8548_g))(t16842_ar))(t16841_ar)
    t16844_ar = (((t8548_g))(t16843_ar))(t16839_ar)
    t16845_tp = (((t8548_g))(t16844_ar))(t16838_ar)
    t16846_tp = t5809_g("(x:A = x) /\\\n       (~(x:A = y) \\/ ~(x = z) \\/ (y = z))")
    t16847_ar = (t16846_tp, t16845_tp)
    l16848_eq_thms = t301_g(t6609_g, t9927_g, t16847_ar)
    t16849_ar = t5809_g("(a ==> b) <=> ~a \\/ b")
    t16850_ar = ((t14044_g))(t16849_ar)
    l16851_imp_elim_CONV = ((t10225_g))(t16850_ar)
    t16852_ar = t5809_g("(a <=> b) ==> b \\/ ~a")
    t16853_ar = ((t14044_g))(t16852_ar)
    l16854_eq_elim_RULE = t8160_g(t16853_ar)
    t16855_ar = t325_g(l16848_eq_thms)
    t16856_ar = concl(t16855_ar)
    t16857_ar = rator(t16856_ar)
    l16858_veq_tm = rator(t16857_ar)
    l16865_create_equivalence_axioms = (t16859_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16859_a
        l16860_eq = getfield((t16859_a), 1)
        t16861_ar = type_of(l16860_eq)
        t16862_ar = type_of(l16858_veq_tm)
        l16863_tyins = t1961_g(t16862_ar, t16861_ar, NIL)
        t16864_ar = ((ml_curried(INST_TYPE, 2)))(l16863_tyins)
    return (((t339_g))(t16864_ar))(l16848_eq_thms)
end
    t16866_cell = MLRef(nothing)
    t16866_cell[] = (t16867_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16867_a
        return (t16868_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16868_a
            t16869_lv = ((t1829_g))(t16867_a)
            l16870_fn = getfield((t16869_lv), 1)
            l16871_args = getfield((t16869_lv), 2)
            t16872_ifr = nothing
            if (ml_eq(l16871_args, NIL))
                t16872_ifr = t16868_a
            else
                t16873_tp = ((t632_g))(l16871_args)
                t16874_ar = (l16870_fn, t16873_tp)
                t16875_ar = t777_g(t16874_ar, t16868_a)
                t16872_ifr = t450_g(t16866_cell[], l16871_args, t16875_ar)
            end
    return t16872_ifr
end
end
    t16876_cell = MLRef(nothing)
    t16876_cell[] = (t16877_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16877_a
        return (t16878_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16878_a
            l16881_acc = t16878_a
            l16879_preds = getfield((t16878_a), 1)
            l16880_funs = getfield((t16878_a), 2)
            t16882_tryr = nothing
            try
                t16884_ar = ((t2145_g))(t16877_a)
                t16885_ar = ml_snd(t16884_ar)
                t16882_tryr = (((t16876_cell[]))(t16885_ar))(l16881_acc)
            catch t16886_exn
                if !(t16886_exn isa MLException); rethrow(); end
                t16883_tryd = false
                if !t16883_tryd
                    if ((t16886_exn) isa HolError)
                        t16887_tryr = nothing
                        try
                            t16889_ar = ((t2148_g))(t16877_a)
                            t16890_ar = ml_snd(t16889_ar)
                            t16887_tryr = (((t16876_cell[]))(t16890_ar))(l16881_acc)
                        catch t16891_exn
                            if !(t16891_exn isa MLException); rethrow(); end
                            t16888_tryd = false
                            if !t16888_tryd
                                if ((t16891_exn) isa HolError)
                                    t16892_tryr = nothing
                                    try
                                        t16894_lv = ((t2140_g))(t16877_a)
                                        l16895_l = getfield((t16894_lv), 1)
                                        l16896_r = getfield((t16894_lv), 2)
                                        t16897_ar = (((t16876_cell[]))(l16896_r))(l16881_acc)
                                        t16892_tryr = (((t16876_cell[]))(l16895_l))(t16897_ar)
                                    catch t16898_exn
                                        if !(t16898_exn isa MLException); rethrow(); end
                                        t16893_tryd = false
                                        if !t16893_tryd
                                            if ((t16898_exn) isa HolError)
                                                t16899_tryr = nothing
                                                try
                                                    t16901_lv = ((t2151_g))(t16877_a)
                                                    l16902_l = getfield((t16901_lv), 1)
                                                    l16903_r = getfield((t16901_lv), 2)
                                                    t16904_ar = (((t16876_cell[]))(l16903_r))(l16881_acc)
                                                    t16899_tryr = (((t16876_cell[]))(l16902_l))(t16904_ar)
                                                catch t16905_exn
                                                    if !(t16905_exn isa MLException); rethrow(); end
                                                    t16900_tryd = false
                                                    if !t16900_tryd
                                                        if ((t16905_exn) isa HolError)
                                                            t16906_tryr = nothing
                                                            try
                                                                t16908_lv = ((t2143_g))(t16877_a)
                                                                l16909_l = getfield((t16908_lv), 1)
                                                                l16910_r = getfield((t16908_lv), 2)
                                                                t16911_ar = (((t16876_cell[]))(l16910_r))(l16881_acc)
                                                                t16906_tryr = (((t16876_cell[]))(l16909_l))(t16911_ar)
                                                            catch t16912_exn
                                                                if !(t16912_exn isa MLException); rethrow(); end
                                                                t16907_tryd = false
                                                                if !t16907_tryd
                                                                    if ((t16912_exn) isa HolError)
                                                                        t16913_tryr = nothing
                                                                        try
                                                                            t16915_ar = t2161_g(t16877_a)
                                                                            t16913_tryr = (((t16876_cell[]))(t16915_ar))(l16881_acc)
                                                                        catch t16916_exn
                                                                            if !(t16916_exn isa MLException); rethrow(); end
                                                                            t16914_tryd = false
                                                                            if !t16914_tryd
                                                                                if ((t16916_exn) isa HolError)
                                                                                    t16917_tryr = nothing
                                                                                    try
                                                                                        t16919_lv = dest_eq(t16877_a)
                                                                                        l16920_l = getfield((t16919_lv), 1)
                                                                                        l16921_r = getfield((t16919_lv), 2)
                                                                                        t16922_ar = type_of(l16920_l)
                                                                                        t16923_ifr = nothing
                                                                                        if (ml_eq(t16922_ar, bool_ty))
                                                                                            t16924_ar = (((t16876_cell[]))(l16920_l))(l16881_acc)
                                                                                            t16923_ifr = (((t16876_cell[]))(l16921_r))(t16924_ar)
                                                                                        else
                                                                                            t16923_ifr = ml_failwith("atomic equality")
                                                                                        end
                                                                                        t16917_tryr = t16923_ifr
                                                                                    catch t16925_exn
                                                                                        if !(t16925_exn isa MLException); rethrow(); end
                                                                                        t16918_tryd = false
                                                                                        if !t16918_tryd
                                                                                            if ((t16925_exn) isa HolError)
                                                                                                t16926_lv = ((t1829_g))(t16877_a)
                                                                                                l16927_pred = getfield((t16926_lv), 1)
                                                                                                l16928_args = getfield((t16926_lv), 2)
                                                                                                t16929_ifr = nothing
                                                                                                if (ml_eq(l16928_args, NIL))
                                                                                                    t16929_ifr = l16881_acc
                                                                                                else
                                                                                                    t16930_tp = t450_g(t16866_cell[], l16928_args, l16880_funs)
                                                                                                    t16931_tp = ((t632_g))(l16928_args)
                                                                                                    t16932_ar = (l16927_pred, t16931_tp)
                                                                                                    t16933_tp = t777_g(t16932_ar, l16879_preds)
                                                                                                    t16929_ifr = (t16933_tp, t16930_tp)
                                                                                                end
                                                                                                t16917_tryr = t16929_ifr
                                                                                                t16918_tryd = true
                                                                                            end
                                                                                        end
                                                                                        if !t16918_tryd; rethrow(); end
                                                                                    end
                                                                                    t16913_tryr = t16917_tryr
                                                                                    t16914_tryd = true
                                                                                end
                                                                            end
                                                                            if !t16914_tryd; rethrow(); end
                                                                        end
                                                                        t16906_tryr = t16913_tryr
                                                                        t16907_tryd = true
                                                                    end
                                                                end
                                                                if !t16907_tryd; rethrow(); end
                                                            end
                                                            t16899_tryr = t16906_tryr
                                                            t16900_tryd = true
                                                        end
                                                    end
                                                    if !t16900_tryd; rethrow(); end
                                                end
                                                t16892_tryr = t16899_tryr
                                                t16893_tryd = true
                                            end
                                        end
                                        if !t16893_tryd; rethrow(); end
                                    end
                                    t16887_tryr = t16892_tryr
                                    t16888_tryd = true
                                end
                            end
                            if !t16888_tryd; rethrow(); end
                        end
                        t16882_tryr = t16887_tryr
                        t16883_tryd = true
                    end
                end
                if !t16883_tryd; rethrow(); end
            end
    return t16882_tryr
end
end
    l16967_create_congruence_axiom = (t16934_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16934_a
        return (t16935_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16935_a
            l16936_tm = getfield((t16935_a), 1)
            l16937_len = getfield((t16935_a), 2)
            t16938_ar = type_of(l16936_tm)
            t16947_lv = t522_g((t16939_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16939_a
                t16940_lv = dest_type(t16939_a)
                l16941_op = getfield((t16940_lv), 1)
                l16942_l = getfield((t16940_lv), 2)
                t16943_ifr = nothing
                if (ml_eq(l16941_op, "fun"))
                    t16944_ar = t332_g(l16942_l)
                    t16945_tp = t325_g(t16944_ar)
                    t16946_tp = t325_g(l16942_l)
                    t16943_ifr = (t16946_tp, t16945_tp)
                else
                    t16943_ifr = t266_g(nothing)
                end
    return t16943_ifr
end, t16938_ar)
            l16948_atys = getfield((t16947_lv), 1)
            l16949_rty = getfield((t16947_lv), 2)
            t16950_ar = t724_g(l16937_len, l16948_atys)
            l16951_ctys = ml_fst(t16950_ar)
            l16952_largs = ((((t2373_g))("x"))(PCons(l16936_tm, NIL)))(l16951_ctys)
            l16953_rargs = ((((t2373_g))("y"))(PCons(l16936_tm, NIL)))(l16951_ctys)
            t16954_ar = REFL(l16936_tm)
            t16955_ar = t842_g(l16952_largs, l16953_rargs)
            t16956_ar = (((t301_g))(ASSUME))(mk_eq)
            t16957_ar = (((t339_g))(t16956_ar))(t16955_ar)
            t16958_ar = ((t268_g))(MK_COMB)
            t16959_ar = ((t289_g))(t16958_ar)
            l16960_th1 = t463_g(t16959_ar, t16957_ar, t16954_ar)
            t16961_ifr = nothing
            if (t16934_a)
                t16961_ifr = ((l16854_eq_elim_RULE))(l16960_th1)
            else
                t16961_ifr = l16960_th1
            end
            l16962_th2 = t16961_ifr
            t16963_ar = hyp(l16962_th2)
    return t450_g((t16964_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16964_a
                return (t16965_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16965_a
                    t16966_ar = (((t6650_g))(t16964_a))(t16965_a)
    return t6333_g(l16851_imp_elim_CONV, t16966_ar)
end
end, t16963_ar, l16962_th2)
end
end
    (t16968_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16968_a
        t16969_lv = t450_g(t16876_cell[], t16968_a, (NIL, NIL))
        l16970_preds = getfield((t16969_lv), 1)
        l16971_funs = getfield((t16969_lv), 2)
        t16978_lv = t653_g((t16972_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16972_a
            l16973_t = getfield((t16972_a), 1)
            t16974_bl = is_const(l16973_t)
            t16975_br = false
            if t16974_bl
                t16976_ar = dest_const(l16973_t)
                t16977_ar = ml_fst(t16976_ar)
                t16975_br = ml_eq(t16977_ar, "=")
            end
    return t16975_br
end, l16970_preds)
        l16979_eqs0 = getfield((t16978_lv), 1)
        l16980_noneqs = getfield((t16978_lv), 2)
        t16981_ifr = nothing
        if (ml_eq(l16979_eqs0, NIL))
            t16981_ifr = NIL
        else
            t16982_ar = ((l16967_create_congruence_axiom))(true)
            l16983_pcongs = (((t339_g))(t16982_ar))(l16980_noneqs)
            t16984_ar = ((l16967_create_congruence_axiom))(false)
            l16985_fcongs = (((t339_g))(t16984_ar))(l16971_funs)
            t16986_ar = ml_append_list(l16983_pcongs, l16985_fcongs)
            t16987_ar = (((t339_g))(concl))(t16986_ar)
            t16988_lv = t450_g(t16876_cell[], t16987_ar, (NIL, NIL))
            l16989_preds1 = getfield((t16988_lv), 1)
            l16996_eqs1 = t640_g((t16990_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t16990_a
                l16991_t = getfield((t16990_a), 1)
                t16992_bl = is_const(l16991_t)
                t16993_br = false
                if t16992_bl
                    t16994_ar = dest_const(l16991_t)
                    t16995_ar = ml_fst(t16994_ar)
                    t16993_br = ml_eq(t16995_ar, "=")
                end
    return t16993_br
end, l16989_preds1)
            l16997_eqs = t783_g(l16979_eqs0, l16996_eqs1)
            t16998_ar = ((t1586_g))(ml_curried(equals_thm, 2))
            t16999_ar = (((t301_g))(t16998_ar))(l16865_create_equivalence_axioms)
            l17000_equivs = t450_g(t16999_ar, l16997_eqs, NIL)
            t17001_ar = ml_append_list(l16983_pcongs, l16985_fcongs)
            t16981_ifr = ml_append_list(l17000_equivs, t17001_ar)
        end
    return t16981_ifr
end
end
const t17002_g = let
    t17003_cell = MLRef(nothing)
    t17004_cell = MLRef(nothing)
    t17003_cell[] = (t17005_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17005_a
        return (t17006_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17006_a
            return (t17007_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17007_a
                t17008_bl = is_var(t17006_a)
                t17009_br = true
                if !(t17008_bl)
                    t17009_br = is_const(t17006_a)
                end
                t17010_ifr = nothing
                if (t17009_br)
                    t17010_ifr = t17007_a
                else
                    t17011_lv = ((t1829_g))(t17006_a)
                    l17012_fn = getfield((t17011_lv), 1)
                    l17013_args = getfield((t17011_lv), 2)
                    t17014_ar = ((t17004_cell[]))(t17005_a)
                    t17010_ifr = t450_g(t17014_ar, l17013_args, t17007_a)
                end
    return t17010_ifr
end
end
end
    t17004_cell[] = (t17015_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17015_a
        return (t17016_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17016_a
            return (t17017_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17017_a
                t17018_ifr = nothing
                if (is_var(t17016_a))
                    t17019_ifr = nothing
                    if (t764_g(t17016_a, t17015_a))
                        t17019_ifr = t777_g(t17016_a, t17017_a)
                    else
                        t17019_ifr = t17017_a
                    end
                    t17018_ifr = t17019_ifr
                else
                    t17020_ifr = nothing
                    if (is_const(t17016_a))
                        t17020_ifr = t777_g(t17016_a, t17017_a)
                    else
                        t17021_lv = ((t1829_g))(t17016_a)
                        l17022_fn = getfield((t17021_lv), 1)
                        l17023_args = getfield((t17021_lv), 2)
                        t17024_ar = t777_g(t17016_a, t17017_a)
                        t17025_ar = ((t17004_cell[]))(t17015_a)
                        t17020_ifr = t450_g(t17025_ar, l17023_args, t17024_ar)
                    end
                    t17018_ifr = t17020_ifr
                end
    return t17018_ifr
end
end
end
    t17026_ar = t5809_g("a ==> b <=> ~a \\/ b")
    t17027_ar = ((t14044_g))(t17026_ar)
    t17028_ar = ((t10225_g))(t17027_ar)
    l17029_CLAUSIFY = ((t6333_g))(t17028_ar)
    t17030_cell = MLRef(nothing)
    t17030_cell[] = (t17031_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17031_a
        return (t17032_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17032_a
            return (t17033_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17033_a
                t17034_ifr = nothing
                if (ml_eq(t17032_a, NIL))
                    t17034_ifr = t17033_a
                else
                    l17035_tm = t325_g(t17032_a)
                    t17036_ar = type_of(l17035_tm)
                    l17037_v = ((t17031_a))(t17036_ar)
                    l17038_eq = mk_eq((l17037_v, l17035_tm))
                    t17039_ar = ASSUME(l17038_eq)
                    t17040_c = t5870_g(t17039_ar)
                    t17041_ar = PCons(t17040_c, NIL)
                    t17042_ar = (((t6379_g))(t17041_ar))(t17033_a)
                    t17043_ar = (((t6650_g))(l17038_eq))(t17042_ar)
                    l17044_th_ = ((l17029_CLAUSIFY))(t17043_ar)
                    t17045_ar = t332_g(t17032_a)
                    t17046_ar = ((t1894_g))(PCons((l17037_v, l17035_tm), NIL))
                    l17047_tms_ = (((t339_g))(t17046_ar))(t17045_ar)
                    t17034_ifr = ((((t17030_cell[]))(t17031_a))(l17047_tms_))(l17044_th_)
                end
    return t17034_ifr
end
end
end
    l17081_BRAND_CONGS = (t17048_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17048_a
        return (t17049_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17049_a
            t17050_ar = hyp(t17049_a)
            l17051_lconsts = freesl(t17050_ar)
            t17052_ar = concl(t17049_a)
            l17053_lits = ((t2152_g))(t17052_ar)
            l17058_atoms = (((t339_g))((t17054_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17054_a
                t17055_tryr = nothing
                try
                    t17055_tryr = t2161_g(t17054_a)
                catch t17057_exn
                    if !(t17057_exn isa MLException); rethrow(); end
                    t17056_tryd = false
                    if !t17056_tryd
                        if ((t17057_exn) isa HolError)
                            t17055_tryr = t17054_a
                            t17056_tryd = true
                        end
                    end
                    if !t17056_tryd; rethrow(); end
                end
    return t17055_tryr
end))(l17053_lits)
            t17067_lv = t653_g((t17059_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17059_a
                t17060_tryr = nothing
                try
                    t17062_ar = ((t1829_g))(t17059_a)
                    t17063_ar = ml_fst(t17062_ar)
                    t17064_ar = dest_const(t17063_ar)
                    t17065_ar = ml_fst(t17064_ar)
                    t17060_tryr = ml_eq(t17065_ar, "=")
                catch t17066_exn
                    if !(t17066_exn isa MLException); rethrow(); end
                    t17061_tryd = false
                    if !t17061_tryd
                        if ((t17066_exn) isa HolError)
                            t17060_tryr = false
                            t17061_tryd = true
                        end
                    end
                    if !t17061_tryd; rethrow(); end
                end
    return t17060_tryr
end, l17058_atoms)
            l17068_eqs = getfield((t17067_lv), 1)
            l17069_noneqs = getfield((t17067_lv), 2)
            t17070_ar = ((t17003_cell[]))(l17051_lconsts)
            l17071_acc = t450_g(t17070_ar, l17069_noneqs, NIL)
            t17072_ar = ((t17003_cell[]))(l17051_lconsts)
            t17073_ar = ((t450_g))(t17072_ar)
            t17074_ar = (((t301_g))(t17073_ar))(ml_snd)
            t17075_ar = (((t301_g))(t17074_ar))(t1829_g)
            l17076_uts = t450_g(t17075_ar, l17068_eqs, l17071_acc)
            l17080_sts = t889_g((t17077_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17077_a
                return (t17078_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17078_a
                    t17079_ar = t2027_g(t17077_a, t17078_a)
    return ml_not(t17079_ar)
end
end, l17076_uts)
    return ((((t17030_cell[]))(t17048_a))(l17080_sts))(t17049_a)
end
end
    l17097_BRANDE = (t17082_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17082_a
        return (t17083_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17083_a
            l17084_tm = concl(t17083_a)
            t17085_lv = dest_eq(l17084_tm)
            l17086_l = getfield((t17085_lv), 1)
            l17087_r = getfield((t17085_lv), 2)
            t17088_ar = type_of(l17086_l)
            t17089_tp = ((t17082_a))(t17088_ar)
            t17090_ar = (l17087_r, t17089_tp)
            l17091_eq = mk_eq(t17090_ar)
            t17092_ar = ASSUME(l17091_eq)
            t17093_ar = rator(l17084_tm)
            t17094_ar = (((t5853_g))(t17093_ar))(t17092_ar)
            t17095_ar = EQ_MP(t17094_ar, t17083_a)
            t17096_ar = (((t6650_g))(l17091_eq))(t17095_ar)
    return ((l17029_CLAUSIFY))(t17096_ar)
end
end
    l17105_LDISJ_CASES = (t17098_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17098_a
        return (t17099_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17099_a
            return (t17100_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17100_a
                t17101_ar = concl(t17099_a)
                t17102_ar = (((t7078_g))(t17101_ar))(t17100_a)
                t17103_ar = concl(t17100_a)
                t17104_ar = (((t7044_g))(t17099_a))(t17103_ar)
    return ((((t7113_g))(t17098_a))(t17104_ar))(t17102_ar)
end
end
end
    t17106_ar = ((t6377_g))(t11508_g)
    t17107_ar = ((t10225_g))(t17106_ar)
    l17108_ASSOCIATE = ((t6333_g))(t17107_ar)
    t17109_cell = MLRef(nothing)
    t17109_cell[] = (t17110_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17110_a
        return (t17111_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17111_a
            l17112_tm = concl(t17111_a)
            t17113_tryr = nothing
            try
                t17115_lv = ((t2151_g))(l17112_tm)
                l17116_l = getfield((t17115_lv), 1)
                l17117_r = getfield((t17115_lv), 2)
                t17118_ifr = nothing
                if (is_eq(l17116_l))
                    l17119_lth = ASSUME(l17116_l)
                    l17120_lth1 = (((l17097_BRANDE))(t17110_a))(l17119_lth)
                    t17121_ar = t5870_g(l17119_lth)
                    l17122_lth2 = (((l17097_BRANDE))(t17110_a))(t17121_ar)
                    t17123_ar = ASSUME(l17117_r)
                    l17124_rth = (((t17109_cell[]))(t17110_a))(t17123_ar)
                    t17125_ar = (((l17105_LDISJ_CASES))(t17111_a))(l17122_lth2)
                    t17126_ar = (((t301_g))(l17108_ASSOCIATE))(t17125_ar)
                    t17127_ar = (((t339_g))(t17126_ar))(l17124_rth)
                    t17128_ar = (((l17105_LDISJ_CASES))(t17111_a))(l17120_lth1)
                    t17129_ar = (((t301_g))(l17108_ASSOCIATE))(t17128_ar)
                    t17130_ar = (((t339_g))(t17129_ar))(l17124_rth)
                    t17118_ifr = ml_append_list(t17130_ar, t17127_ar)
                else
                    t17131_ar = ASSUME(l17117_r)
                    l17132_rth = (((t17109_cell[]))(t17110_a))(t17131_ar)
                    t17133_ar = ASSUME(l17116_l)
                    t17134_ar = (((l17105_LDISJ_CASES))(t17111_a))(t17133_ar)
                    t17118_ifr = (((t339_g))(t17134_ar))(l17132_rth)
                end
                t17113_tryr = t17118_ifr
            catch t17135_exn
                if !(t17135_exn isa MLException); rethrow(); end
                t17114_tryd = false
                if !t17114_tryd
                    if ((t17135_exn) isa HolError)
                        t17136_ifr = nothing
                        if (is_eq(l17112_tm))
                            l17137_th1 = (((l17097_BRANDE))(t17110_a))(t17111_a)
                            t17138_ar = t5870_g(t17111_a)
                            t17139_c = (((l17097_BRANDE))(t17110_a))(t17138_ar)
                            t17140_c = PCons(t17139_c, NIL)
                            t17136_ifr = PCons(l17137_th1, t17140_c)
                        else
                            t17136_ifr = PCons(t17111_a, NIL)
                        end
                        t17113_tryr = t17136_ifr
                        t17114_tryd = true
                    end
                end
                if !t17114_tryd; rethrow(); end
            end
    return t17113_tryr
end
end
    l17147_find_eqs = ((t2061_g))((t17141_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17141_a
        t17142_tryr = nothing
        try
            t17144_ar = dest_const(t17141_a)
            t17145_ar = ml_fst(t17144_ar)
            t17142_tryr = ml_eq(t17145_ar, "=")
        catch t17146_exn
            if !(t17146_exn isa MLException); rethrow(); end
            t17143_tryd = false
            if !t17143_tryd
                if ((t17146_exn) isa HolError)
                    t17142_tryr = false
                    t17143_tryd = true
                end
            end
            if !t17143_tryd; rethrow(); end
        end
    return t17142_tryr
end)
    l17162_REFLEXATE = (t17148_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17148_a
        return (t17149_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17149_a
            t17150_ar = (((t301_g))(t783_g))(l17147_find_eqs)
            t17151_ar = (((t301_g))(t17150_ar))(concl)
            l17152_eqs = t450_g(t17151_ar, t17149_a, NIL)
            t17153_ar = (((t301_g))(t325_g))(ml_snd)
            t17154_ar = (((t301_g))(t17153_ar))(dest_type)
            t17155_ar = (((t301_g))(t17154_ar))(ml_snd)
            t17156_ar = (((t301_g))(t17155_ar))(dest_const)
            l17157_tys = (((t339_g))(t17156_ar))(l17152_eqs)
            l17158_gvs = (((t339_g))(t17148_a))(l17157_tys)
    return t450_g((t17159_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17159_a
                return (t17160_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17160_a
                    t17161_c = REFL(t17159_a)
    return PCons(t17161_c, t17160_a)
end
end, l17158_gvs, t17149_a)
end
end
    (t17163_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17163_a
        t17164_ar = ((t2046_g))(is_eq)
        t17165_ar = (((t301_g))(t17164_ar))(concl)
        t17166_ar = ((t416_g))(t17165_ar)
        t17167_ifr = nothing
        if (t620_g(t17166_ar, t17163_a))
            l17174_n0 = t450_g((t17168_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17168_a
                return (t17169_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17169_a
                    t17170_c = hyp(t17168_a)
                    t17171_c = concl(t17168_a)
                    t17172_ar = PCons(t17171_c, t17170_c)
                    t17173_ar = ((t1690_g))(t17172_ar)
    return ml_max(t17169_a, t17173_ar)
end
end, t17163_a, 1)
            l17175_next = ml_ref(l17174_n0)
            l17180_gv = (t17176_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17176_a
                l17177_n = ml_deref(l17175_next)
                t17178_ar = ml_iadd(l17177_n, 1)
                t17179_disc = ml_assign!(l17175_next, t17178_ar)
    return t1683_g((l17177_n, t17176_a))
end
            t17181_ar = ((l17081_BRAND_CONGS))(l17180_gv)
            l17182_ths_ = (((t339_g))(t17181_ar))(t17163_a)
            t17183_ar = ((t17109_cell[]))(l17180_gv)
            t17184_ar = ((t1586_g))(ml_curried(equals_thm, 2))
            t17185_ar = (((t301_g))(t17184_ar))(t17183_ar)
            l17186_ths__ = t450_g(t17185_ar, l17182_ths_, NIL)
            t17167_ifr = (((l17162_REFLEXATE))(l17180_gv))(l17186_ths__)
        else
            t17167_ifr = t17163_a
        end
    return t17167_ifr
end
end
const t17187_g = let
    t17188_cell = MLRef(nothing)
    t17188_cell[] = (t17189_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17189_a
        return (t17190_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17190_a
            t17191_scrut = t17190_a
            t17192_m = nothing
            t17193_md = false
            if !t17193_md
                l17196_x = nothing
                l17195_t = nothing
                l17194_y = nothing
                if (((t17191_scrut) isa PCons) && ((getfield((t17191_scrut), :tail)) isa PCons))
                    l17196_x = getfield((t17191_scrut), :head)
                    l17195_t = getfield((t17191_scrut), :tail)
                    l17194_y = getfield((getfield((t17191_scrut), :tail)), :head)
                    l17197_t_ = (((t17188_cell[]))(t17189_a))(l17195_t)
                    t17198_ifr = nothing
                    if ((((t17189_a))(l17196_x))(l17194_y))
                        t17198_ifr = l17197_t_
                    else
                        t17199_ifr = nothing
                        if (ml_phys_eq(l17197_t_, l17195_t))
                            t17199_ifr = t17190_a
                        else
                            t17199_ifr = PCons(l17196_x, l17197_t_)
                        end
                        t17198_ifr = t17199_ifr
                    end
                    t17192_m = t17198_ifr
                    t17193_md = true
                end
            end
            if !t17193_md
                t17192_m = t17190_a
                t17193_md = true
            end
            if !t17193_md
                throw(Match_failure("meson.ml", 854, 8))
            end
    return t17192_m
end
end
    l17204_setify_ = (t17200_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17200_a
        return (t17201_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17201_a
            return (t17202_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17202_a
                t17203_ar = t889_g(t17200_a, t17202_a)
    return (((t17188_cell[]))(t17201_a))(t17203_ar)
end
end
end
    t17205_cell = MLRef(nothing)
    t17205_cell[] = (t17206_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17206_a
        return (t17207_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17207_a
            t17208_bl = ((t2144_g))(t17206_a)
            t17209_br = true
            if !(t17208_bl)
                t17209_br = ((t2147_g))(t17206_a)
            end
            t17210_ifr = nothing
            if (t17209_br)
                t17211_ar = rand(t17206_a)
                t17212_ar = t1812_g(t17211_ar)
                t17210_ifr = (((t17205_cell[]))(t17212_ar))(t17207_a)
            else
                t17213_bl = t6432_g(t17206_a)
                t17214_br = true
                if !(t17213_bl)
                    t17215_bl = ((t2142_g))(t17206_a)
                    t17216_br = true
                    if !(t17215_bl)
                        t17217_bl = ((t2139_g))(t17206_a)
                        t17218_br = true
                        if !(t17217_bl)
                            t17218_br = ((t2150_g))(t17206_a)
                        end
                        t17216_br = t17218_br
                    end
                    t17214_br = t17216_br
                end
                t17219_ifr = nothing
                if (t17214_br)
                    t17220_ar = ((t5817_g))(t17206_a)
                    t17221_ar = (((t17205_cell[]))(t17220_ar))(t17207_a)
                    t17222_ar = rand(t17206_a)
                    t17219_ifr = (((t17205_cell[]))(t17222_ar))(t17221_ar)
                else
                    t17223_ifr = nothing
                    if (t2153_g(t17206_a))
                        t17224_ar = rand(t17206_a)
                        t17223_ifr = (((t17205_cell[]))(t17224_ar))(t17207_a)
                    else
                        t17225_ar = (((t2061_g))(is_const))(t17206_a)
                        t17223_ifr = t783_g(t17225_ar, t17207_a)
                    end
                    t17219_ifr = t17223_ifr
                end
                t17210_ifr = t17219_ifr
            end
    return t17210_ifr
end
end
    l17236_match_consts = (t17226_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17226_a
        l17227_tm1 = getfield((t17226_a), 1)
        l17228_tm2 = getfield((t17226_a), 2)
        t17229_lv = dest_const(l17227_tm1)
        l17230_s1 = getfield((t17229_lv), 1)
        l17231_ty1 = getfield((t17229_lv), 2)
        t17232_lv = dest_const(l17228_tm2)
        l17233_s2 = getfield((t17232_lv), 1)
        l17234_ty2 = getfield((t17232_lv), 2)
        t17235_ifr = nothing
        if (ml_eq(l17230_s1, l17233_s2))
            t17235_ifr = t1961_g(l17231_ty1, l17234_ty2, NIL)
        else
            t17235_ifr = ml_failwith("match_consts")
        end
    return t17235_ifr
end
    l17261_polymorph = (t17237_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17237_a
        return (t17238_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17238_a
            t17239_ar = hyp(t17238_a)
            t17240_ar = (((t339_g))(type_vars_in_term))(t17239_ar)
            t17241_ar = t788_g(t17240_ar)
            t17242_ar = concl(t17238_a)
            t17243_ar = type_vars_in_term(t17242_ar)
            l17244_tvs = t796_g(t17243_ar, t17241_ar)
            t17245_ifr = nothing
            if (ml_eq(l17244_tvs, NIL))
                t17245_ifr = PCons(t17238_a, NIL)
            else
                t17246_ar = concl(t17238_a)
                l17247_pconsts = (((t17205_cell[]))(t17246_ar))(NIL)
                t17250_ar = t988_g((t17248_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17248_a
                    return (t17249_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17249_a
    return (t17248_a, t17249_a)
end
end, l17247_pconsts, t17237_a)
                l17251_tyins = t669_g(l17236_match_consts, t17250_ar)
                t17252_ar = (((t289_g))(ml_curried(INST_TYPE, 2)))(t17238_a)
                t17253_ar = t669_g(t17252_ar, l17251_tyins)
                l17258_ths_ = ((((l17204_setify_))((t17254_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17254_a
                    return (t17255_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17255_a
                        t17256_ar = dest_thm(t17255_a)
                        t17257_ar = dest_thm(t17254_a)
    return ml_le(t17257_ar, t17256_ar)
end
end))(ml_curried(equals_thm, 2)))(t17253_ar)
                t17259_ifr = nothing
                if (ml_eq(l17258_ths_, NIL))
                    t17260_disc = t1007_g(true, "No useful-looking instantiations of lemma")
                    t17259_ifr = PCons(t17238_a, NIL)
                else
                    t17259_ifr = l17258_ths_
                end
                t17245_ifr = t17259_ifr
            end
    return t17245_ifr
end
end
    t17262_cell = MLRef(nothing)
    t17262_cell[] = (t17263_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17263_a
        return (t17264_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17264_a
            return (t17265_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17265_a
                t17266_ifr = nothing
                if (ml_eq(t17264_a, NIL))
                    t17266_ifr = t17265_a
                else
                    t17267_ar = t325_g(t17264_a)
                    l17268_ths_ = (((l17261_polymorph))(t17263_a))(t17267_ar)
                    t17269_ar = (((t339_g))(concl))(l17268_ths_)
                    l17270_mconsts_ = t450_g(t17205_cell[], t17269_ar, t17263_a)
                    t17271_ar = t1586_g(ml_curried(equals_thm, 2), l17268_ths_, t17265_a)
                    t17272_ar = t332_g(t17264_a)
                    t17266_ifr = ((((t17262_cell[]))(l17270_mconsts_))(t17272_ar))(t17271_ar)
                end
    return t17266_ifr
end
end
end
    (t17273_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17273_a
        return (t17274_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17274_a
            l17277_gl = t17274_a
            l17275_asl = getfield((t17274_a), 1)
            l17276_w = getfield((t17274_a), 2)
            t17278_ar = (((t301_g))(t17205_cell[]))(concl)
            t17279_ar = (((t301_g))(t17278_ar))(ml_snd)
            l17280_mconsts = t450_g(t17279_ar, l17275_asl, NIL)
            l17281_ths_ = ((((t17262_cell[]))(l17280_mconsts))(t17273_a))(NIL)
    return ((((t8592_g))(t8694_g))(l17281_ths_))(l17277_gl)
end
end
end
function t17282_g(t17283_a, t17284_a, t17285_a, t17286_a)
    Base.Experimental.@force_compile
    @nospecialize t17283_a
    @nospecialize t17284_a
    @nospecialize t17285_a
    @nospecialize t17286_a
    t17287_disc = ((t16758_g))(nothing)
    t17288_disc = ml_assign!(t15712_g, 0)
    l17289_old_dcutin = ml_deref(t15706_g)
    t17290_ifr = nothing
    if (ml_deref(t15704_g))
        t17290_ifr = ml_assign!(t15706_g, 100001)
    end
    t17291_disc = t17290_ifr
    t17292_ifr = nothing
    if (ml_deref(t15708_g))
        t17292_ifr = ((t17002_g))(t17286_a)
    else
        t17293_ar = (((t339_g))(concl))(t17286_a)
        t17294_ar = ((t16837_g))(t17293_ar)
        t17292_ifr = ml_append_list(t17286_a, t17294_ar)
    end
    l17295_ths_ = t17292_ifr
    t17296_ar = ((t16596_g))(l17295_ths_)
    t17297_ar = ((t16687_g))(t17296_ar)
    l17298_rules = t16305_g(t17297_ar)
    t17299_ar = ml_deref(t15704_g)
    t17300_lv = (((((((t16541_g))(l17298_rules))(t17299_ar))(t17283_a))(t17284_a))(t17285_a))((1, NIL))
    l17301_proof = getfield((t17300_lv), 1)
    l17302_insts = getfield((getfield((t17300_lv), 2)), 1)
    t17303_disc = ml_assign!(t15706_g, l17289_old_dcutin)
    return ((((t16767_g))(l17295_ths_))(l17302_insts))(l17301_proof)
end
function t17282_g(t17304_a)
    Base.Experimental.@force_compile
    @nospecialize t17304_a
    return (t17305_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17305_a
        return (t17306_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17306_a
        return (t17307_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17307_a
        return t17282_g(t17304_a, t17305_a, t17306_a, t17307_a)
end
end
end
end
function t17308_g(t17309_a, t17310_a)
    Base.Experimental.@force_compile
    @nospecialize t17309_a
    @nospecialize t17310_a
    t17311_ar = ((t6576_g))(t17310_a)
    t17312_ar = ((t17309_a))(t17311_ar)
    t17313_ar = ((t6550_g))(t17310_a)
    t17314_ar = ((t17309_a))(t17313_ar)
    return (((t8548_g))(t17314_ar))(t17312_ar)
end
function t17308_g(t17315_a)
    Base.Experimental.@force_compile
    @nospecialize t17315_a
    return (t17316_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17316_a
        return t17308_g(t17315_a, t17316_a)
end
end
function t17317_g(t17318_a, t17319_a, t17320_a, t17321_a)
    Base.Experimental.@force_compile
    @nospecialize t17318_a
    @nospecialize t17319_a
    @nospecialize t17320_a
    @nospecialize t17321_a
    t17322_disc = ((t15881_g))(nothing)
    t17323_disc = ((t15913_g))(nothing)
    t17324_ar = t339_g(ml_snd)
    t17325_ar = ((((t17282_g))(t17318_a))(t17319_a))(t17320_a)
    t17326_ar = (((t301_g))(t8859_g))(t17325_ar)
    t17327_ar = (((t301_g))(t17326_ar))(t17324_ar)
    t17328_ar = (((t301_g))(t17327_ar))(ml_fst)
    t17329_ar = ((t296_g))(t17328_ar)
    t17330_ar = ((t8739_g))(t9328_g)
    return t8551_g(t17330_ar, t17329_ar, t17321_a)
end
function t17317_g(t17331_a)
    Base.Experimental.@force_compile
    @nospecialize t17331_a
    return (t17332_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17332_a
        return (t17333_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17333_a
        return (t17334_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17334_a
        return t17317_g(t17331_a, t17332_a, t17333_a, t17334_a)
end
end
end
end
const t17335_g = let
    t11251_g(PCons(t13854_g, PCons(t13866_g, PCons(t13940_g, PCons(t13764_g, PCons(t11550_g, PCons(t11544_g, PCons(t11547_g, PCons(t11538_g, PCons(t11530_g, PCons(t11533_g, NIL)))))))))))
end
function t17336_g(t17337_a, t17338_a)
    Base.Experimental.@force_compile
    @nospecialize t17337_a
    @nospecialize t17338_a
    t17339_ifr = nothing
    if (ml_gt(t17337_a, 0))
        t17340_ar = ml_isub(t17337_a, 1)
        t17341_ar = ((t17336_g))(t17340_ar)
        t17342_ar = t9571_g(t9309_g)
        t17339_ifr = (((t8548_g))(t17342_ar))(t17341_ar)
    else
        t17339_ifr = t8566_g
    end
    t17343_ar = t17339_ifr
    t17344_ar = ((t17336_g))(t17337_a)
    t17345_ar = ((t17308_g))(t8694_g)
    t17346_ar = t9571_g(t17345_ar)
    t17347_ar = (((t8548_g))(t17346_ar))(t17344_ar)
    t17348_ar = (((t8551_g))(t17347_ar))(t17343_ar)
    return t8551_g(t17348_ar, t8567_g, t17338_a)
end
function t17336_g(t17349_a)
    Base.Experimental.@force_compile
    @nospecialize t17349_a
    return (t17350_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17350_a
        return t17336_g(t17349_a, t17350_a)
end
end
function t17351_g(t17352_a)
    Base.Experimental.@force_compile
    @nospecialize t17352_a
    l17353_next = ml_ref(-1)
    l17365_SPEC_NEW = (t17354_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17354_a
        t17355_ar = concl(t17354_a)
        t17356_ar = ((t2145_g))(t17355_ar)
        t17357_ar = ml_fst(t17356_ar)
        l17358_ty = type_of(t17357_ar)
        t17359_ar = ml_deref(l17353_next)
        t17360_ifr = nothing
        if (ml_ge(t17359_ar, 0))
            t17360_ifr = ml_deref(l17353_next)
        else
            t17360_ifr = t1760_g(t17352_a)
        end
        l17361_n = t17360_ifr
        t17362_ar = ml_iadd(l17361_n, 1)
        t17363_disc = ml_assign!(l17353_next, t17362_ar)
        t17364_ar = t1683_g((l17361_n, l17358_ty))
    return (((t6794_g))(t17364_ar))(t17354_a)
end
    t17366_ar = ((t441_g))(l17365_SPEC_NEW)
    return t8749_g(t17366_ar, t17352_a)
end
# source meson.ml:951:487785
function t17367_g(t17368_a, t17369_a, t17370_a, t17371_a)
    Base.Experimental.@force_compile
    @nospecialize t17368_a
    @nospecialize t17369_a
    @nospecialize t17370_a
    @nospecialize t17371_a
    t17372_ar = ((((t17317_g))(t17368_a))(t17369_a))(t17370_a)
    t17373_ar = t9571_g(t8991_g)
    t17374_ar = ((t8574_g))(t17373_ar)
    t17375_ar = t15213_g(t11508_g)
    t17376_ar = ((t6333_g))(t17375_ar)
    t17377_ar = ((t8749_g))(t17376_ar)
    t17378_ar = ((t17308_g))(t8694_g)
    t17379_ar = t9571_g(t17378_ar)
    t17380_ar = ((t8574_g))(t17379_ar)
    t17381_ar = (((t5919_g))(t15066_g))(t15211_g)
    t17382_ar = ((t6333_g))(t17381_ar)
    t17383_ar = ((t8749_g))(t17382_ar)
    t17384_ar = ml_deref(t15709_g)
    t17385_ar = ((t17336_g))(t17384_ar)
    t17386_ar = t9571_g(t9249_g)
    t17387_ar = ((t8574_g))(t17386_ar)
    t17388_ar = (((t5919_g))(t15053_g))(t15063_g)
    t17389_ar = ((t6333_g))(t17388_ar)
    t17390_ar = ((t8749_g))(t17389_ar)
    t17391_ar = ((t13798_g))(t8694_g)
    t17392_ar = (((t8551_g))(t9225_g))(t9020_g)
    t17393_ar = ((t8574_g))(t17392_ar)
    t17394_ar = ((t6264_g))(t5839_g)
    t17395_ar = (((t5919_g))(t14375_g))(t17394_ar)
    t17396_ar = (((t5919_g))(t17395_ar))(t15372_g)
    t17397_ar = (((t5919_g))(t17396_ar))(t15564_g)
    t17398_ar = (((t5919_g))(t17397_ar))(t17335_g)
    t17399_ar = ((t8871_g))(t17398_ar)
    t17405_ar = ((t296_g))((t17400_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17400_a
        l17401_asl = getfield((t17400_a), 1)
        l17402_w = getfield((t17400_a), 2)
        t17403_ar = frees(l17402_w)
    return t8592_g((t17404_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17404_a
    return ((t9106_g))((t17404_a, t17404_a))
end, t17403_ar)
end)
    t17406_ar = (((t301_g))(t9082_g))(concl)
    t17407_ar = (((t301_g))(t17406_ar))(ml_snd)
    t17408_ar = ((t8592_g))(t17407_ar)
    t17409_ar = (((t301_g))(t17408_ar))(ml_fst)
    t17410_ar = ((t296_g))(t17409_ar)
    t17411_ar = (((t339_g))(t6921_g))(t17371_a)
    t17412_ar = ((t17187_g))(t17411_ar)
    t17413_ar = ((t13798_g))(t8694_g)
    t17414_ar = (((t8548_g))(t17413_ar))(t17412_ar)
    t17415_ar = (((t8548_g))(t17414_ar))(t17410_ar)
    t17416_ar = (((t8548_g))(t17415_ar))(t15265_g)
    t17417_ar = (((t8548_g))(t17416_ar))(t17405_ar)
    t17418_ar = (((t8548_g))(t17417_ar))(t17399_ar)
    t17419_ar = (((t8548_g))(t17418_ar))(t17393_ar)
    t17420_ar = (((t8548_g))(t17419_ar))(t17391_ar)
    t17421_ar = (((t8548_g))(t17420_ar))(t17390_ar)
    t17422_ar = (((t8548_g))(t17421_ar))(t17387_ar)
    t17423_ar = (((t8548_g))(t17422_ar))(t15565_g)
    t17424_ar = (((t8548_g))(t17423_ar))(t17385_ar)
    t17425_ar = (((t8548_g))(t17424_ar))(t17383_ar)
    t17426_ar = (((t8548_g))(t17425_ar))(t17351_g)
    t17427_ar = (((t8548_g))(t17426_ar))(t17380_ar)
    t17428_ar = (((t8548_g))(t17427_ar))(t17377_ar)
    t17429_ar = (((t8548_g))(t17428_ar))(t17374_ar)
    return (((t8548_g))(t17429_ar))(t17372_ar)
end
function t17367_g(t17430_a)
    Base.Experimental.@force_compile
    @nospecialize t17430_a
    return (t17431_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17431_a
        return (t17432_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17432_a
        return (t17433_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17433_a
        return t17367_g(t17430_a, t17431_a, t17432_a, t17433_a)
end
end
end
end
# source meson.ml:979:488999
const t17434_g = let
    ((((t17367_g))(0))(50))(1)
end
# source meson.ml:981:489043
function t17435_g(t17436_a)
    Base.Experimental.@force_compile
    @nospecialize t17436_a
    t17437_ar = ((t17434_g))(t17436_a)
    t17438_ar = ((t284_g))(t8567_g)
    t17439_ar = ((t8728_g))(t17438_ar)
    return (((t8548_g))(t17439_ar))(t17437_ar)
end
# source meson.ml:987:489356
function t17440_g(t17441_a, t17442_a)
    Base.Experimental.@force_compile
    @nospecialize t17441_a
    @nospecialize t17442_a
    t17443_tp = t17435_g(t17441_a)
    t17444_ar = ((NIL, t17442_a), t17443_tp)
    l17445_th = t9918_g(t17444_ar)
    t17446_lv = dest_thm(l17445_th)
    l17447_asl = getfield((t17446_lv), 1)
    l17448_tm_ = getfield((t17446_lv), 2)
    t17449_bl = ml_neq(l17447_asl, NIL)
    t17450_br = false
    if t17449_bl
        t17451_ar = (((t339_g))(hyp))(t17441_a)
        t17452_ar = t788_g(t17451_ar)
        t17453_ar = t803_g(l17447_asl, t17452_ar)
        t17450_br = ml_not(t17453_ar)
    end
    t17454_ifr = nothing
    if (t17450_br)
        t17454_ifr = ml_failwith("MESON: too many assumptions in result")
    else
        t17455_ifr = nothing
        if (ml_eq(l17448_tm_, t17442_a))
            t17455_ifr = l17445_th
        else
            t17456_tryr = nothing
            try
                t17458_ar = t5882_g(l17448_tm_, t17442_a)
                t17456_tryr = EQ_MP(t17458_ar, l17445_th)
            catch t17459_exn
                if !(t17459_exn isa MLException); rethrow(); end
                t17457_tryd = false
                if !t17457_tryd
                    if ((t17459_exn) isa HolError)
                        t17456_tryr = ml_failwith("MESON: the wrong result")
                        t17457_tryd = true
                    end
                end
                if !t17457_tryd; rethrow(); end
            end
            t17455_ifr = t17456_tryr
        end
        t17454_ifr = t17455_ifr
    end
    return t17454_ifr
end
function t17440_g(t17460_a)
    Base.Experimental.@force_compile
    @nospecialize t17460_a
    return (t17461_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17461_a
        return t17440_g(t17460_a, t17461_a)
end
end
# source meson.ml:996:489705
