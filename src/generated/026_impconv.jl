# Generated from HOL Light source `impconv.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# Type and constructor declarations from impconv.ml
mutable struct _C181
    f1;
    f2;
end
ml_tag(::_C181) = 1000000
ml_fields(x::_C181) = (x.f1, x.f2)
mutable struct _C182
    f1;
    f2;
    f3;
end
ml_tag(::_C182) = 1000001
ml_fields(x::_C182) = (x.f1, x.f2, x.f3)
mutable struct _C183
    f1;
    f2;
    f3;
end
ml_tag(::_C183) = 1000002
ml_fields(x::_C183) = (x.f1, x.f2, x.f3)
mutable struct _C184
    f1;
    f2;
    f3;
end
ml_tag(::_C184) = 1000003
ml_fields(x::_C184) = (x.f1, x.f2, x.f3)
mutable struct _C185
    f1;
end
ml_tag(::_C185) = 1000000
ml_fields(x::_C185) = (x.f1)
mutable struct _C186
    f1;
    f2;
end
ml_tag(::_C186) = 1000001
ml_fields(x::_C186) = (x.f1, x.f2)
mutable struct _C187
    f1;
    f2;
end
ml_tag(::_C187) = 1000002
ml_fields(x::_C187) = (x.f1, x.f2)
mutable struct _C188
    f1;
end
ml_tag(::_C188) = 1000003
ml_fields(x::_C188) = (x.f1)
mutable struct _C189
    f1;
    f2;
end
ml_tag(::_C189) = 1000000
ml_fields(x::_C189) = (x.f1, x.f2)
struct _C190 end
const _Cs191 = _C190()
ml_tag(::_C190) = 0
ml_fields(::_C190) = ()
struct _C192 end
const _Cs193 = _C192()
ml_tag(::_C192) = 1
ml_fields(::_C192) = ()
mutable struct _C194
    f1;
    f2;
    f3;
end
ml_tag(::_C194) = 1000000
ml_fields(x::_C194) = (x.f1, x.f2, x.f3)
struct _C195 end
const _Cs196 = _C195()
ml_tag(::_C195) = 0
ml_fields(::_C195) = ()
struct _C197 end
const _Cs198 = _C197()
ml_tag(::_C197) = 1
ml_fields(::_C197) = ()
# source impconv.ml:18:902800
const t34270_initres = let
    l34272_I = (t34271_a) -> begin
    @nospecialize t34271_a
    return t34271_a
end
    l34277_UNDISCH_TERM = (t34273_a) -> begin
    @nospecialize t34273_a
        t34274_ar = (((t301_g))(ml_fst))(t2143_g)
        l34275_p = t301_g(t34274_ar, concl, t34273_a)
        t34276_tp = t6678_g(t34273_a)
    return (l34275_p, t34276_tp)
end
    t34278_cell = MLRef(nothing)
    t34278_cell[] = (t34279_a) -> begin
    @nospecialize t34279_a
        t34280_tryr = nothing
        try
            t34282_lv = ((l34277_UNDISCH_TERM))(t34279_a)
            l34283_t = getfield((t34282_lv), 1)
            l34284_th_ = getfield((t34282_lv), 2)
            t34285_lv = ((t34278_cell[]))(l34284_th_)
            l34286_ts = getfield((t34285_lv), 1)
            l34287_th__ = getfield((t34285_lv), 2)
            t34280_tryr = (PCons(l34283_t, l34286_ts), l34287_th__)
        catch t34288_exn
            if !(t34288_exn isa MLException); rethrow(); end
            t34281_tryd = false
            if !t34281_tryd
                if ((t34288_exn) isa HolError)
                    t34280_tryr = (NIL, t34279_a)
                    t34281_tryd = true
                end
            end
            if !t34281_tryd; rethrow(); end
        end
    return t34280_tryr
end
    l34295_MAP_CONCLUSION = (t34289_a) -> begin
    @nospecialize t34289_a
        return (t34290_a) -> begin
    @nospecialize t34290_a
            t34291_lv = ((l34277_UNDISCH_TERM))(t34290_a)
            l34292_p = getfield((t34291_lv), 1)
            l34293_th = getfield((t34291_lv), 2)
            t34294_ar = ((t34289_a))(l34293_th)
    return (((t6650_g))(l34292_p))(t34294_ar)
end
end
    t34296_ar = t5809_g("(/\\)")
    l34297_strip_conj = t2136_g(t34296_ar)
    t34298_cell = MLRef(nothing)
    t34298_cell[] = (t34299_a) -> begin
    @nospecialize t34299_a
        return (t34300_a) -> begin
    @nospecialize t34300_a
            t34301_scrut = t34299_a
            t34302_m = nothing
            t34303_md = false
            if !t34303_md
                if ((t34301_scrut) isa PNil)
                    t34302_m = ml_failwith("tryfind_fun")
                    t34303_md = true
                end
            end
            if !t34303_md
                l34305_f = nothing
                l34304_fs_ = nothing
                if ((t34301_scrut) isa PCons)
                    l34305_f = getfield((t34301_scrut), :head)
                    l34304_fs_ = getfield((t34301_scrut), :tail)
                    t34306_tryr = nothing
                    try
                        t34306_tryr = ((l34305_f))(t34300_a)
                    catch t34308_exn
                        if !(t34308_exn isa MLException); rethrow(); end
                        t34307_tryd = false
                        if !t34307_tryd
                            if ((t34308_exn) isa HolError)
                                t34306_tryr = (((t34298_cell[]))(l34304_fs_))(t34300_a)
                                t34307_tryd = true
                            end
                        end
                        if !t34307_tryd; rethrow(); end
                    end
                    t34302_m = t34306_tryr
                    t34303_md = true
                end
            end
            if !t34303_md
                throw(Match_failure("impconv.ml", 45, 2))
            end
    return t34302_m
end
end
    l34323_mapfilteri = (t34309_a) -> begin
    @nospecialize t34309_a
        t34310_cell = MLRef(nothing)
        t34310_cell[] = (t34311_a) -> begin
    @nospecialize t34311_a
            return (t34312_a) -> begin
    @nospecialize t34312_a
                t34313_m = nothing
                t34314_md = false
                if !t34314_md
                    if ((t34312_a) isa PNil)
                        t34313_m = NIL
                        t34314_md = true
                    end
                end
                if !t34314_md
                    l34316_h = nothing
                    l34315_t = nothing
                    if ((t34312_a) isa PCons)
                        l34316_h = getfield((t34312_a), :head)
                        l34315_t = getfield((t34312_a), :tail)
                        t34317_ar = ml_iadd(t34311_a, 1)
                        l34318_rest = (((t34310_cell[]))(t34317_ar))(l34315_t)
                        t34319_tryr = nothing
                        try
                            t34321_c = (((t34309_a))(t34311_a))(l34316_h)
                            t34319_tryr = PCons(t34321_c, l34318_rest)
                        catch t34322_exn
                            if !(t34322_exn isa MLException); rethrow(); end
                            t34320_tryd = false
                            if !t34320_tryd
                                if ((t34322_exn) isa HolError)
                                    t34319_tryr = l34318_rest
                                    t34320_tryd = true
                                end
                            end
                            if !t34320_tryd; rethrow(); end
                        end
                        t34313_m = t34319_tryr
                        t34314_md = true
                    end
                end
                if !t34314_md
                    throw(Match_failure("_none_", 1, -1))
                end
    return t34313_m
end
end
    return ((t34310_cell[]))(0)
end
    l34328_list_of_option = (t34324_a) -> begin
    @nospecialize t34324_a
        t34325_m = nothing
        t34326_md = false
        if !t34326_md
            if ((t34324_a) === nothing)
                t34325_m = NIL
                t34326_md = true
            end
        end
        if !t34326_md
            l34327_x = nothing
            if ((t34324_a) isa Some)
                l34327_x = getfield((t34324_a), :value)
                t34325_m = PCons(l34327_x, NIL)
                t34326_md = true
            end
        end
        if !t34326_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t34325_m
end
    l34334_try_list = (t34329_a) -> begin
    @nospecialize t34329_a
        return (t34330_a) -> begin
    @nospecialize t34330_a
            t34331_tryr = nothing
            try
                t34331_tryr = ((t34329_a))(t34330_a)
            catch t34333_exn
                if !(t34333_exn isa MLException); rethrow(); end
                t34332_tryd = false
                if !t34332_tryd
                    if ((t34333_exn) isa HolError)
                        t34331_tryr = NIL
                        t34332_tryd = true
                    end
                end
                if !t34332_tryd; rethrow(); end
            end
    return t34331_tryr
end
end
    l34340_fail_if_unchanged = (t34335_a) -> begin
    @nospecialize t34335_a
        return (t34336_a) -> begin
    @nospecialize t34336_a
            t34337_tryr = nothing
            try
                t34337_tryr = ((t34335_a))(t34336_a)
            catch t34339_exn
                if !(t34339_exn isa MLException); rethrow(); end
                t34338_tryd = false
                if !t34338_tryd
                    if ((t34339_exn) isa _E1)
                        t34337_tryr = ml_failwith("Unchanged")
                        t34338_tryd = true
                    end
                end
                if !t34338_tryd; rethrow(); end
            end
    return t34337_tryr
end
end
    l34341_A_ = t5809_g("A:bool")
    l34342_B_ = t5809_g("B:bool")
    l34343_C_ = t5809_g("C:bool")
    l34344_D_ = t5809_g("D:bool")
    l34345_T_ = t5809_g("T:bool")
    t34346_ar = t5809_g("A ==> A")
    l34347_lem = ((t14044_g))(t34346_ar)
    l34349_IMP_REFL = (t34348_a) -> begin
    @nospecialize t34348_a
    return INST(PCons((t34348_a, l34341_A_), NIL), l34347_lem)
end
    l34362_VARIANT_CONV = (t34350_a) -> begin
    @nospecialize t34350_a
        return (t34351_a) -> begin
    @nospecialize t34351_a
            l34352_vs = ((t1872_g))(t34351_a)
            t34353_ar = t1862_g(t34350_a, l34352_vs)
            t34354_ar = t842_g(l34352_vs, t34353_ar)
            l34358_mapping = t640_g((t34355_a) -> begin
    @nospecialize t34355_a
                l34356_x = getfield((t34355_a), 1)
                l34357_y = getfield((t34355_a), 2)
    return ml_neq(l34356_x, l34357_y)
end, t34354_ar)
    return (((t6262_g))((t34359_a) -> begin
    @nospecialize t34359_a
                t34360_ar = t1806_g(t34359_a)
                t34361_ar = t816_g(t34360_ar, l34358_mapping)
    return t5892_g(t34361_ar, t34359_a)
end))(t34351_a)
end
end
    l34363_VARIANT_RULE = (((t301_g))(t6333_g))(l34362_VARIANT_CONV)
    l34367_DISCH_HD = (t34364_a) -> begin
    @nospecialize t34364_a
        t34365_ar = hyp(t34364_a)
        t34366_ar = t325_g(t34365_ar)
    return (((t6650_g))(t34366_ar))(t34364_a)
end
    l34368_REWR_RULE = (((t301_g))(t6333_g))(t10225_g)
    l34379_f = (t34369_a) -> begin
    @nospecialize t34369_a
        t34370_m = nothing
        t34371_md = false
        if !t34371_md
            if ((t34369_a) isa PNil)
                t34370_m = l34272_I
                t34371_md = true
            end
        end
        if !t34371_md
            l34373_t = nothing
            l34372_ts = nothing
            if ((t34369_a) isa PCons)
                l34373_t = getfield((t34369_a), :head)
                l34372_ts = getfield((t34369_a), :tail)
                t34374_ar = ((t6650_g))(l34373_t)
                t34378_ar = (((t463_g))((t34375_a) -> begin
    @nospecialize t34375_a
                    t34376_ar = ((t6650_g))(t34375_a)
                    t34377_ar = ((l34368_REWR_RULE))(t11520_g)
    return (((t301_g))(t34377_ar))(t34376_ar)
end))(l34372_ts)
                t34370_m = (((t301_g))(t34378_ar))(t34374_ar)
                t34371_md = true
            end
        end
        if !t34371_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t34370_m
end
    l34380_DISCH_IMP_IMP = (((t301_g))(l34379_f))(t374_g)
    t34381_cell = MLRef(nothing)
    t34381_cell[] = (t34382_a) -> begin
    @nospecialize t34382_a
        return (t34383_a) -> begin
    @nospecialize t34383_a
            t34384_tryr = nothing
            try
                t34386_lv = ((t2140_g))(t34382_a)
                l34387_t1 = getfield((t34386_lv), 1)
                l34388_t2 = getfield((t34386_lv), 2)
                t34389_ar = (((t34381_cell[]))(l34388_t2))(t34383_a)
                t34390_ar = (((t34381_cell[]))(l34387_t1))(t34389_ar)
                t34384_tryr = (((l34368_REWR_RULE))(t11520_g))(t34390_ar)
            catch t34391_exn
                if !(t34391_exn isa MLException); rethrow(); end
                t34385_tryd = false
                if !t34385_tryd
                    if ((t34391_exn) isa HolError)
                        t34384_tryr = (((t6650_g))(t34382_a))(t34383_a)
                        t34385_tryd = true
                    end
                end
                if !t34385_tryd; rethrow(); end
            end
    return t34384_tryr
end
end
    t34392_cell = MLRef(nothing)
    t34392_cell[] = (t34393_a) -> begin
    @nospecialize t34393_a
        return (t34394_a) -> begin
    @nospecialize t34394_a
            l34395_tm = concl(t34394_a)
            t34396_ar = ((t2144_g))(l34395_tm)
            t34397_ifr = nothing
            if (ml_not(t34396_ar))
                t34397_ifr = (NIL, t34394_a)
            else
                t34398_lv = ((t2145_g))(l34395_tm)
                l34399_v = getfield((t34398_lv), 1)
                l34400_bod = getfield((t34398_lv), 2)
                l34401_v_ = variant(t34393_a, l34399_v)
                t34402_ar = (((t6794_g))(l34401_v_))(t34394_a)
                t34403_ifr = nothing
                if (vfree_in(l34399_v, l34400_bod))
                    t34403_ifr = PCons(l34401_v_, t34393_a)
                else
                    t34403_ifr = t34393_a
                end
                t34404_ar = t34403_ifr
                t34405_lv = (((t34392_cell[]))(t34404_ar))(t34402_ar)
                l34406_vs = getfield((t34405_lv), 1)
                l34407_th_ = getfield((t34405_lv), 2)
                t34397_ifr = (PCons(l34401_v_, l34406_vs), l34407_th_)
            end
    return t34397_ifr
end
end
    l34412_SPEC_VARS = (t34408_a) -> begin
    @nospecialize t34408_a
        t34409_ar = concl(t34408_a)
        t34410_ifr = nothing
        if (((t2144_g))(t34409_ar))
            t34411_ar = t2020_g(t34408_a)
            t34410_ifr = (((t34392_cell[]))(t34411_ar))(t34408_a)
        else
            t34410_ifr = (NIL, t34408_a)
        end
    return t34410_ifr
end
    l34419_MAP_FORALL_BODY = (t34413_a) -> begin
    @nospecialize t34413_a
        return (t34414_a) -> begin
    @nospecialize t34414_a
            t34415_lv = ((l34412_SPEC_VARS))(t34414_a)
            l34416_vs = getfield((t34415_lv), 1)
            l34417_th = getfield((t34415_lv), 2)
            t34418_ar = ((t34413_a))(l34417_th)
    return (((t6920_g))(l34416_vs))(t34418_ar)
end
end
    t34420_ar = (((t301_g))(l34419_MAP_FORALL_BODY))(l34295_MAP_CONCLUSION)
    l34421_GEN_MAP_CONCLUSION = (((t301_g))(t34420_ar))(l34419_MAP_FORALL_BODY)
    t34422_ar = t5809_g("(x ==> y /\\ z) <=> (x==>y) /\\(x==>z)")
    l34423_IMPLY_AND_RDISTRIB = ((t14044_g))(t34422_ar)
    t34424_c = ((t6377_g))(t11499_g)
    t34425_c = PCons(t34424_c, NIL)
    t34426_c = PCons(l34423_IMPLY_AND_RDISTRIB, t34425_c)
    t34427_c = PCons(t11717_g, t34426_c)
    t34428_c = PCons(t11520_g, t34427_c)
    t34429_c = ((t6377_g))(t11672_g)
    t34430_ar = PCons(t34429_c, t34428_c)
    l34431_IMPLY_AND = t11267_g(t34430_ar)
    l34437_dest_binary_blind = (t34432_a) -> begin
    @nospecialize t34432_a
        t34433_m = nothing
        t34434_md = false
        if !t34434_md
            l34435_l = nothing
            l34436_r = nothing
            if (((t34432_a) isa Application) && ((getfield((t34432_a), :fn)) isa Application))
                l34435_l = getfield((getfield((t34432_a), :fn)), :arg)
                l34436_r = getfield((t34432_a), :arg)
                t34433_m = (l34435_l, l34436_r)
                t34434_md = true
            end
        end
        if !t34434_md
            t34433_m = ml_failwith("dest_binary_blind")
            t34434_md = true
        end
        if !t34434_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t34433_m
end
    t34438_ar = (((t301_g))(ml_snd))(t2145_g)
    l34439_spec_all = ((t441_g))(t34438_ar)
    l34442_thm_lt = (t34440_a) -> begin
    @nospecialize t34440_a
        return (t34441_a) -> begin
    @nospecialize t34441_a
    return ml_lt(t34440_a, t34441_a)
end
end
    t34443_ar = t5809_g("(p==>q==>r) <=> (q==>p==>r)")
    t34444_ar = ((t14044_g))(t34443_ar)
    t34445_ar = ((t10225_g))(t34444_ar)
    l34446_swap = ((t6333_g))(t34445_ar)
    l34480_GMATCH_MP = (t34447_a) -> begin
    @nospecialize t34447_a
        t34448_lv = ((l34412_SPEC_VARS))(t34447_a)
        l34449_vs = getfield((t34448_lv), 1)
        l34450_th1_ = getfield((t34448_lv), 2)
        t34451_ar = (((t11267_g))(PCons(t11517_g, NIL)))(l34450_th1_)
        t34452_lv = ((t34278_cell[]))(t34451_ar)
        l34453_hs = getfield((t34452_lv), 1)
        l34454_th1__ = getfield((t34452_lv), 2)
    return (t34455_a) -> begin
    @nospecialize t34455_a
            l34465_f = (t34456_a) -> begin
    @nospecialize t34456_a
                return (t34457_a) -> begin
    @nospecialize t34457_a
                    l34458_th1___ = (((t6650_g))(t34456_a))(l34454_th1__)
                    t34459_tryr = nothing
                    try
                        t34461_ar = (((l34380_DISCH_IMP_IMP))(t34457_a))(l34458_th1___)
                        t34459_tryr = ((l34446_swap))(t34461_ar)
                    catch t34462_exn
                        if !(t34462_exn isa MLException); rethrow(); end
                        t34460_tryd = false
                        if !t34460_tryd
                            if ((t34462_exn) isa HolError)
                                t34459_tryr = l34458_th1___
                                t34460_tryd = true
                            end
                        end
                        if !t34460_tryd; rethrow(); end
                    end
                    l34463_th1____ = t34459_tryr
                    t34464_ar = (((t6920_g))(l34449_vs))(l34463_th1____)
    return (((t8160_g))(t34464_ar))(t34455_a)
end
end
            t34466_cell = MLRef(nothing)
            t34466_cell[] = (t34467_a) -> begin
    @nospecialize t34467_a
                return (t34468_a) -> begin
    @nospecialize t34468_a
                    t34469_m = nothing
                    t34470_md = false
                    if !t34470_md
                        if ((t34468_a) isa PNil)
                            t34469_m = NIL
                            t34470_md = true
                        end
                    end
                    if !t34470_md
                        l34472_h = nothing
                        l34471_hs = nothing
                        if ((t34468_a) isa PCons)
                            l34472_h = getfield((t34468_a), :head)
                            l34471_hs = getfield((t34468_a), :tail)
                            t34473_ar = (((t34466_cell[]))(PCons(l34472_h, t34467_a)))(l34471_hs)
                            t34474_tryr = nothing
                            try
                                t34476_ar = ml_append_list(t34467_a, l34471_hs)
                                t34477_c = (((l34465_f))(l34472_h))(t34476_ar)
                                t34474_tryr = PCons(t34477_c, NIL)
                            catch t34478_exn
                                if !(t34478_exn isa MLException); rethrow(); end
                                t34475_tryd = false
                                if !t34475_tryd
                                    if ((t34478_exn) isa HolError)
                                        t34474_tryr = NIL
                                        t34475_tryd = true
                                    end
                                end
                                if !t34475_tryd; rethrow(); end
                            end
                            t34479_ar = t34474_tryr
                            t34469_m = ml_append_list(t34479_ar, t34473_ar)
                            t34470_md = true
                        end
                    end
                    if !t34470_md
                        throw(Match_failure("_none_", 1, -1))
                    end
    return t34469_m
end
end
    return (((t34466_cell[]))(NIL))(l34453_hs)
end
end
    l34517_GMATCH_MPS = (t34481_a) -> begin
    @nospecialize t34481_a
        return (t34482_a) -> begin
    @nospecialize t34482_a
            l34493_insert = (t34483_a) -> begin
    @nospecialize t34483_a
                return (t34484_a) -> begin
    @nospecialize t34484_a
                    t34485_m = nothing
                    t34486_md = false
                    if !t34486_md
                        if ((t34484_a) isa PNil)
                            t34485_m = PCons(t34483_a, NIL)
                            t34486_md = true
                        end
                    end
                    if !t34486_md
                        l34488_xs = nothing
                        l34487_x = nothing
                        if ((t34484_a) isa PCons)
                            l34488_xs = t34484_a
                            l34487_x = getfield((t34484_a), :head)
                            if (equals_thm(l34487_x, t34483_a))
                                t34485_m = l34488_xs
                                t34486_md = true
                            end
                        end
                    end
                    if !t34486_md
                        l34490_x = nothing
                        l34489_xs = nothing
                        if ((t34484_a) isa PCons)
                            l34490_x = getfield((t34484_a), :head)
                            l34489_xs = getfield((t34484_a), :tail)
                            if ((((l34442_thm_lt))(l34490_x))(t34483_a))
                                t34491_c = t777_g(t34483_a, l34489_xs)
                                t34485_m = PCons(l34490_x, t34491_c)
                                t34486_md = true
                            end
                        end
                    end
                    if !t34486_md
                        l34492_xs = nothing
                        if ((t34484_a) isa PCons)
                            l34492_xs = t34484_a
                            t34485_m = PCons(t34483_a, l34492_xs)
                            t34486_md = true
                        end
                    end
                    if !t34486_md
                        throw(Match_failure("_none_", 1, -1))
                    end
    return t34485_m
end
end
            l34495_inserts = (t34494_a) -> begin
    @nospecialize t34494_a
    return (((t450_g))(l34493_insert))(t34494_a)
end
            t34496_scrut = t34481_a
            t34497_m = nothing
            t34498_md = false
            if !t34498_md
                if ((t34496_scrut) isa PNil)
                    t34497_m = NIL
                    t34498_md = true
                end
            end
            if !t34498_md
                l34500_th1 = nothing
                l34499_ths1_ = nothing
                if ((t34496_scrut) isa PCons)
                    l34500_th1 = getfield((t34496_scrut), :head)
                    l34499_ths1_ = getfield((t34496_scrut), :tail)
                    t34501_cell = MLRef(nothing)
                    t34501_cell[] = (t34502_a) -> begin
    @nospecialize t34502_a
                        return (t34503_a) -> begin
    @nospecialize t34503_a
                            return (t34504_a) -> begin
    @nospecialize t34504_a
                                return (t34505_a) -> begin
    @nospecialize t34505_a
                                    t34506_m = nothing
                                    t34507_md = false
                                    if !t34507_md
                                        if ((t34505_a) isa PNil)
                                            t34508_scrut = t34504_a
                                            t34509_m = nothing
                                            t34510_md = false
                                            if !t34510_md
                                                if ((t34508_scrut) isa PNil)
                                                    t34509_m = t34502_a
                                                    t34510_md = true
                                                end
                                            end
                                            if !t34510_md
                                                l34512_th = nothing
                                                l34511_ths1_ = nothing
                                                if ((t34508_scrut) isa PCons)
                                                    l34512_th = getfield((t34508_scrut), :head)
                                                    l34511_ths1_ = getfield((t34508_scrut), :tail)
                                                    t34509_m = (((((t34501_cell[]))(t34502_a))(l34512_th))(l34511_ths1_))(t34482_a)
                                                    t34510_md = true
                                                end
                                            end
                                            if !t34510_md
                                                throw(Match_failure("impconv.ml", 205, 13))
                                            end
                                            t34506_m = t34509_m
                                            t34507_md = true
                                        end
                                    end
                                    if !t34507_md
                                        l34514_th2 = nothing
                                        l34513_ths2_ = nothing
                                        if ((t34505_a) isa PCons)
                                            l34514_th2 = getfield((t34505_a), :head)
                                            l34513_ths2_ = getfield((t34505_a), :tail)
                                            t34515_ar = (((l34480_GMATCH_MP))(t34503_a))(l34514_th2)
                                            t34516_ar = (((l34495_inserts))(t34515_ar))(t34502_a)
                                            t34506_m = (((((t34501_cell[]))(t34516_ar))(t34503_a))(t34504_a))(l34513_ths2_)
                                            t34507_md = true
                                        end
                                    end
                                    if !t34507_md
                                        throw(Match_failure("_none_", 1, -1))
                                    end
    return t34506_m
end
end
end
end
                    t34497_m = (((((t34501_cell[]))(NIL))(l34500_th1))(l34499_ths1_))(t34482_a)
                    t34498_md = true
                end
            end
            if !t34498_md
                throw(Match_failure("impconv.ml", 201, 2))
            end
    return t34497_m
end
end
    l34531_MP_CLOSURE = (t34518_a) -> begin
    @nospecialize t34518_a
        return (t34519_a) -> begin
    @nospecialize t34519_a
            t34520_ar = (((t301_g))(t2142_g))(l34439_spec_all)
            t34521_ar = (((t301_g))(t34520_ar))(concl)
            l34522_ths1 = t640_g(t34521_ar, t34518_a)
            t34523_cell = MLRef(nothing)
            t34523_cell[] = (t34524_a) -> begin
    @nospecialize t34524_a
                return (t34525_a) -> begin
    @nospecialize t34525_a
                    t34526_m = nothing
                    t34527_md = false
                    if !t34527_md
                        if ((t34525_a) isa PNil)
                            t34526_m = NIL
                            t34527_md = true
                        end
                    end
                    if !t34527_md
                        l34528_ths1 = nothing
                        if ((t34525_a) isa PCons)
                            l34528_ths1 = t34525_a
                            l34529_ths1__ = (((l34517_GMATCH_MPS))(l34528_ths1))(t34524_a)
                            t34530_ar = (((t34523_cell[]))(t34524_a))(l34529_ths1__)
                            t34526_m = ml_append_list(t34530_ar, l34529_ths1__)
                            t34527_md = true
                        end
                    end
                    if !t34527_md
                        throw(Match_failure("_none_", 1, -1))
                    end
    return t34526_m
end
end
    return (((t34523_cell[]))(t34519_a))(l34522_ths1)
end
end
    l34532_cmp = (t34533_a) -> begin
    @nospecialize t34533_a
        return (t34534_a) -> begin
    @nospecialize t34534_a
    return ml_compare(t34533_a, t34534_a)
end
end
    l34535_lt = (t34536_a) -> begin
    @nospecialize t34536_a
        return (t34537_a) -> begin
    @nospecialize t34537_a
            t34538_ar = ml_compare(t34536_a, t34537_a)
    return ml_lt(t34538_ar, 0)
end
end
    l34539_lift = (t34540_a) -> begin
    @nospecialize t34540_a
        t34541_ar = ((ml_curried(ml_list_sort, 2)))(l34532_cmp)
    return (((t301_g))(t34541_ar))(t34540_a)
end
    l34542_of_list = ((l34539_lift))(l34272_I)
    l34543_insert = (t34544_a) -> begin
    @nospecialize t34544_a
        return (t34545_a) -> begin
    @nospecialize t34545_a
            t34546_cell = MLRef(nothing)
            t34546_cell[] = (t34547_a) -> begin
    @nospecialize t34547_a
                t34548_m = nothing
                t34549_md = false
                if !t34549_md
                    if ((t34547_a) isa PNil)
                        t34548_m = PCons(t34545_a, NIL)
                        t34549_md = true
                    end
                end
                if !t34549_md
                    l34551_x = nothing
                    l34550_xs = nothing
                    if ((t34547_a) isa PCons)
                        l34551_x = getfield((t34547_a), :head)
                        l34550_xs = getfield((t34547_a), :tail)
                        if ((((l34535_lt))(l34551_x))(t34545_a))
                            t34552_c = ((t34546_cell[]))(l34550_xs)
                            t34548_m = PCons(l34551_x, t34552_c)
                            t34549_md = true
                        end
                    end
                end
                if !t34549_md
                    l34554_xs = nothing
                    l34553_x = nothing
                    if ((t34547_a) isa PCons)
                        l34554_xs = t34547_a
                        l34553_x = getfield((t34547_a), :head)
                        if (ml_eq(l34553_x, t34545_a))
                            t34548_m = l34554_xs
                            t34549_md = true
                        end
                    end
                end
                if !t34549_md
                    l34555_xs = t34547_a
                    t34548_m = PCons(t34545_a, l34555_xs)
                    t34549_md = true
                end
                if !t34549_md
                    throw(Match_failure("_none_", 1, -1))
                end
    return t34548_m
end
            t34556_ifr = nothing
            if (ml_eq(t34545_a, l34345_T_))
                t34556_ifr = t34544_a
            else
                t34556_ifr = ((t34546_cell[]))(t34544_a)
            end
    return t34556_ifr
end
end
    l34557_remove = (t34558_a) -> begin
    @nospecialize t34558_a
        return (t34559_a) -> begin
    @nospecialize t34559_a
            t34560_cell = MLRef(nothing)
            t34560_cell[] = (t34561_a) -> begin
    @nospecialize t34561_a
                t34562_m = nothing
                t34563_md = false
                if !t34563_md
                    if ((t34561_a) isa PNil)
                        t34562_m = NIL
                        t34563_md = true
                    end
                end
                if !t34563_md
                    l34565_x = nothing
                    l34564_xs = nothing
                    if ((t34561_a) isa PCons)
                        l34565_x = getfield((t34561_a), :head)
                        l34564_xs = getfield((t34561_a), :tail)
                        if ((((l34535_lt))(l34565_x))(t34559_a))
                            t34566_c = ((t34560_cell[]))(l34564_xs)
                            t34562_m = PCons(l34565_x, t34566_c)
                            t34563_md = true
                        end
                    end
                end
                if !t34563_md
                    l34568_x = nothing
                    l34567_xs = nothing
                    if ((t34561_a) isa PCons)
                        l34568_x = getfield((t34561_a), :head)
                        l34567_xs = getfield((t34561_a), :tail)
                        if (ml_eq(l34568_x, t34559_a))
                            t34562_m = l34567_xs
                            t34563_md = true
                        end
                    end
                end
                if !t34563_md
                    l34569_xs = nothing
                    if ((t34561_a) isa PCons)
                        l34569_xs = t34561_a
                        t34562_m = l34569_xs
                        t34563_md = true
                    end
                end
                if !t34563_md
                    throw(Match_failure("_none_", 1, -1))
                end
    return t34562_m
end
    return ((t34560_cell[]))(t34558_a)
end
end
    t34571_cell = MLRef(nothing)
    t34571_cell[] = (t34572_a) -> begin
    @nospecialize t34572_a
        return (t34573_a) -> begin
    @nospecialize t34573_a
            t34574_tryr = nothing
            try
                t34576_lv = ((t2140_g))(t34573_a)
                l34577_t1 = getfield((t34576_lv), 1)
                l34578_t2 = getfield((t34576_lv), 2)
                t34579_ar = (((t34571_cell[]))(t34572_a))(l34577_t1)
                t34574_tryr = (((t34571_cell[]))(t34579_ar))(l34578_t2)
            catch t34580_exn
                if !(t34580_exn isa MLException); rethrow(); end
                t34575_tryd = false
                if !t34575_tryd
                    if ((t34580_exn) isa HolError)
                        t34574_tryr = (((l34543_insert))(t34572_a))(t34573_a)
                        t34575_tryd = true
                    end
                end
                if !t34575_tryd; rethrow(); end
            end
    return t34574_tryr
end
end
    l34570_strip_conj = ((t34571_cell[]))(NIL)
    t34581_cell = MLRef(nothing)
    t34581_cell[] = (t34582_a) -> begin
    @nospecialize t34582_a
        return (t34583_a) -> begin
    @nospecialize t34583_a
            t34584_scrut = t34582_a
            t34585_m = nothing
            t34586_md = false
            if !t34586_md
                if ((t34584_scrut) isa PNil)
                    t34585_m = t34583_a
                    t34586_md = true
                end
            end
            if !t34586_md
                l34588_h1 = nothing
                l34587_t1 = nothing
                if ((t34584_scrut) isa PCons)
                    l34588_h1 = getfield((t34584_scrut), :head)
                    l34587_t1 = getfield((t34584_scrut), :tail)
                    t34589_scrut = t34583_a
                    t34590_m = nothing
                    t34591_md = false
                    if !t34591_md
                        if ((t34589_scrut) isa PNil)
                            t34590_m = t34582_a
                            t34591_md = true
                        end
                    end
                    if !t34591_md
                        l34593_h2 = nothing
                        l34592_t2 = nothing
                        if ((t34589_scrut) isa PCons)
                            l34593_h2 = getfield((t34589_scrut), :head)
                            l34592_t2 = getfield((t34589_scrut), :tail)
                            if ((((l34535_lt))(l34588_h1))(l34593_h2))
                                t34594_c = (((t34581_cell[]))(l34587_t1))(t34583_a)
                                t34590_m = PCons(l34588_h1, t34594_c)
                                t34591_md = true
                            end
                        end
                    end
                    if !t34591_md
                        l34596_h2 = nothing
                        l34595_t2 = nothing
                        if ((t34589_scrut) isa PCons)
                            l34596_h2 = getfield((t34589_scrut), :head)
                            l34595_t2 = getfield((t34589_scrut), :tail)
                            if (ml_eq(l34588_h1, l34596_h2))
                                t34597_c = (((t34581_cell[]))(l34587_t1))(l34595_t2)
                                t34590_m = PCons(l34588_h1, t34597_c)
                                t34591_md = true
                            end
                        end
                    end
                    if !t34591_md
                        l34599_h2 = nothing
                        l34598_t2 = nothing
                        if ((t34589_scrut) isa PCons)
                            l34599_h2 = getfield((t34589_scrut), :head)
                            l34598_t2 = getfield((t34589_scrut), :tail)
                            t34600_c = (((t34581_cell[]))(t34582_a))(l34598_t2)
                            t34590_m = PCons(l34599_h2, t34600_c)
                            t34591_md = true
                        end
                    end
                    if !t34591_md
                        throw(Match_failure("impconv.ml", 256, 10))
                    end
                    t34585_m = t34590_m
                    t34586_md = true
                end
            end
            if !t34586_md
                throw(Match_failure("impconv.ml", 253, 6))
            end
    return t34585_m
end
end
    t34601_cell = MLRef(nothing)
    t34601_cell[] = (t34602_a) -> begin
    @nospecialize t34602_a
        return (t34603_a) -> begin
    @nospecialize t34603_a
            t34604_m = nothing
            t34605_md = false
            if !t34605_md
                l34607_x_ = nothing
                l34606_xs = nothing
                if ((t34603_a) isa PCons)
                    l34607_x_ = getfield((t34603_a), :head)
                    l34606_xs = getfield((t34603_a), :tail)
                    if (ml_eq(l34607_x_, t34602_a))
                        t34604_m = true
                        t34605_md = true
                    end
                end
            end
            if !t34605_md
                l34609_x_ = nothing
                l34608_xs = nothing
                if ((t34603_a) isa PCons)
                    l34609_x_ = getfield((t34603_a), :head)
                    l34608_xs = getfield((t34603_a), :tail)
                    if ((((l34535_lt))(l34609_x_))(t34602_a))
                        t34604_m = (((t34601_cell[]))(t34602_a))(l34608_xs)
                        t34605_md = true
                    end
                end
            end
            if !t34605_md
                t34604_m = false
                t34605_md = true
            end
            if !t34605_md
                throw(Match_failure("_none_", 1, -1))
            end
    return t34604_m
end
end
    l34610_subtract = (t34611_a) -> begin
    @nospecialize t34611_a
        return (t34612_a) -> begin
    @nospecialize t34612_a
    return t640_g((t34613_a) -> begin
    @nospecialize t34613_a
                t34614_ar = (((t34601_cell[]))(t34613_a))(t34612_a)
    return ml_not(t34614_ar)
end, t34611_a)
end
end
    l34615_empty = NIL
    l34616_flat_revmap = (t34617_a) -> begin
    @nospecialize t34617_a
        t34618_cell = MLRef(nothing)
        t34618_cell[] = (t34619_a) -> begin
    @nospecialize t34619_a
            return (t34620_a) -> begin
    @nospecialize t34620_a
                t34621_m = nothing
                t34622_md = false
                if !t34622_md
                    if ((t34620_a) isa PNil)
                        t34621_m = t34619_a
                        t34622_md = true
                    end
                end
                if !t34622_md
                    l34624_x = nothing
                    l34623_xs = nothing
                    if ((t34620_a) isa PCons)
                        l34624_x = getfield((t34620_a), :head)
                        l34623_xs = getfield((t34620_a), :tail)
                        t34625_ar = ((t34617_a))(l34624_x)
                        t34626_ar = (((t34581_cell[]))(t34625_ar))(t34619_a)
                        t34621_m = (((t34618_cell[]))(t34626_ar))(l34623_xs)
                        t34622_md = true
                    end
                end
                if !t34622_md
                    throw(Match_failure("_none_", 1, -1))
                end
    return t34621_m
end
end
    return ((t34618_cell[]))(NIL)
end
    l34627_flat_map = (t34628_a) -> begin
    @nospecialize t34628_a
        t34629_ar = ((l34616_flat_revmap))(t34628_a)
    return (((t301_g))(t34629_ar))(t374_g)
end
    t34630_cell = MLRef(nothing)
    t34630_cell[] = (t34631_a) -> begin
    @nospecialize t34631_a
        return (t34632_a) -> begin
    @nospecialize t34632_a
            t34633_m = nothing
            t34634_md = false
            if !t34634_md
                l34635_t = nothing
                if ((t34632_a) isa Variable)
                    l34635_t = t34632_a
                    t34633_m = (((l34543_insert))(t34631_a))(l34635_t)
                    t34634_md = true
                end
            end
            if !t34634_md
                if ((t34632_a) isa Constant)
                    t34633_m = t34631_a
                    t34634_md = true
                end
            end
            if !t34634_md
                l34636_v = nothing
                l34637_b = nothing
                if ((t34632_a) isa Abstraction)
                    l34636_v = getfield((t34632_a), :binder)
                    l34637_b = getfield((t34632_a), :body)
                    t34638_ar = (((t34630_cell[]))(t34631_a))(l34637_b)
                    t34633_m = (((l34557_remove))(t34638_ar))(l34636_v)
                    t34634_md = true
                end
            end
            if !t34634_md
                l34639_u = nothing
                l34640_v = nothing
                if ((t34632_a) isa Application)
                    l34639_u = getfield((t34632_a), :fn)
                    l34640_v = getfield((t34632_a), :arg)
                    t34641_ar = (((t34630_cell[]))(t34631_a))(l34639_u)
                    t34633_m = (((t34630_cell[]))(t34641_ar))(l34640_v)
                    t34634_md = true
                end
            end
            if !t34634_md
                throw(Match_failure("_none_", 1, -1))
            end
    return t34633_m
end
end
    l34642_freesl = (t34643_a) -> begin
    @nospecialize t34643_a
        t34644_ar = ((t289_g))(t34630_cell[])
    return t450_g(t34644_ar, t34643_a, l34615_empty)
end
    l34645_frees = ((t34630_cell[]))(l34615_empty)
    l34646_type_of = (t34647_a) -> begin
    @nospecialize t34647_a
        t34648_m = nothing
        t34649_md = false
        if !t34649_md
            l34650_ty = nothing
            if ((t34647_a) isa _C181)
                l34650_ty = getfield((t34647_a), :f2)
                t34648_m = l34650_ty
                t34649_md = true
            end
        end
        if !t34649_md
            l34651_ty = nothing
            if ((t34647_a) isa _C182)
                l34651_ty = getfield((t34647_a), :f2)
                t34648_m = l34651_ty
                t34649_md = true
            end
        end
        if !t34649_md
            l34652_ty = nothing
            if ((t34647_a) isa _C183)
                l34652_ty = getfield((t34647_a), :f3)
                t34648_m = l34652_ty
                t34649_md = true
            end
        end
        if !t34649_md
            l34653_ty = nothing
            if ((t34647_a) isa _C184)
                l34653_ty = getfield((t34647_a), :f3)
                t34648_m = l34653_ty
                t34649_md = true
            end
        end
        if !t34649_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t34648_m
end
    t34654_cell = MLRef(nothing)
    t34654_cell[] = (t34655_a) -> begin
    @nospecialize t34655_a
        t34656_m = nothing
        t34657_md = false
        if !t34657_md
            l34658_s = nothing
            l34659_ty = nothing
            if ((t34655_a) isa Variable)
                l34658_s = getfield((t34655_a), :name)
                l34659_ty = getfield((t34655_a), :ty)
                t34656_m = _C181(l34658_s, l34659_ty)
                t34657_md = true
            end
        end
        if !t34657_md
            l34662_t = nothing
            l34660_s = nothing
            l34661_ty = nothing
            if ((t34655_a) isa Constant)
                l34662_t = t34655_a
                l34660_s = getfield((t34655_a), :name)
                l34661_ty = getfield((t34655_a), :ty)
                t34656_m = _C182(l34660_s, l34661_ty, l34662_t)
                t34657_md = true
            end
        end
        if !t34657_md
            l34663_u = nothing
            l34664_v = nothing
            if ((t34655_a) isa Application)
                l34663_u = getfield((t34655_a), :fn)
                l34664_v = getfield((t34655_a), :arg)
                l34665_u_ = ((t34654_cell[]))(l34663_u)
                l34666_v_ = ((t34654_cell[]))(l34664_v)
                t34667_ar = ((l34646_type_of))(l34665_u_)
                t34668_ar = t1772_g(t34667_ar)
                t34669_c = ml_snd(t34668_ar)
                t34656_m = _C183(l34665_u_, l34666_v_, t34669_c)
                t34657_md = true
            end
        end
        if !t34657_md
            l34670_x = nothing
            l34671_b = nothing
            if ((t34655_a) isa Abstraction)
                l34670_x = getfield((t34655_a), :binder)
                l34671_b = getfield((t34655_a), :body)
                l34672_x_ = ((t34654_cell[]))(l34670_x)
                l34673_b_ = ((t34654_cell[]))(l34671_b)
                t34674_ar = ((l34646_type_of))(l34673_b_)
                t34675_ar = ((l34646_type_of))(l34672_x_)
                t34676_c = mk_fun_ty(t34675_ar, t34674_ar)
                t34656_m = _C184(l34672_x_, l34673_b_, t34676_c)
                t34657_md = true
            end
        end
        if !t34657_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t34656_m
end
    t34677_cell = MLRef(nothing)
    t34677_cell[] = (t34678_a) -> begin
    @nospecialize t34678_a
        return (t34679_a) -> begin
    @nospecialize t34679_a
            t34680_scrut = (t34678_a, t34679_a)
            t34681_m = nothing
            t34682_md = false
            if !t34682_md
                l34683_s1 = nothing
                l34684_ty1 = nothing
                l34685_s2 = nothing
                l34686_ty2 = nothing
                l34683_s1 = nothing
                l34684_ty1 = nothing
                l34685_s2 = nothing
                l34686_ty2 = nothing
                if (((getfield((t34680_scrut), 1)) isa _C181) && ((getfield((t34680_scrut), 2)) isa _C181))
                    l34683_s1 = getfield((getfield((t34680_scrut), 1)), :f1)
                    l34684_ty1 = getfield((getfield((t34680_scrut), 1)), :f2)
                    l34685_s2 = getfield((getfield((t34680_scrut), 2)), :f1)
                    l34686_ty2 = getfield((getfield((t34680_scrut), 2)), :f2)
                    t34687_bl = ml_eq(l34683_s1, l34685_s2)
                    t34688_br = false
                    if t34687_bl
                        t34688_br = ml_eq(l34684_ty1, l34686_ty2)
                    end
                    t34681_m = t34688_br
                    t34682_md = true
                elseif (((getfield((t34680_scrut), 1)) isa _C182) && ((getfield((t34680_scrut), 2)) isa _C182))
                    l34683_s1 = getfield((getfield((t34680_scrut), 1)), :f1)
                    l34684_ty1 = getfield((getfield((t34680_scrut), 1)), :f2)
                    l34685_s2 = getfield((getfield((t34680_scrut), 2)), :f1)
                    l34686_ty2 = getfield((getfield((t34680_scrut), 2)), :f2)
                    t34689_bl = ml_eq(l34683_s1, l34685_s2)
                    t34690_br = false
                    if t34689_bl
                        t34690_br = ml_eq(l34684_ty1, l34686_ty2)
                    end
                    t34681_m = t34690_br
                    t34682_md = true
                end
            end
            if !t34682_md
                l34691_u1 = nothing
                l34692_v1 = nothing
                l34693_u2 = nothing
                l34694_v2 = nothing
                if (((getfield((t34680_scrut), 1)) isa _C183) && ((getfield((t34680_scrut), 2)) isa _C183))
                    l34691_u1 = getfield((getfield((t34680_scrut), 1)), :f1)
                    l34692_v1 = getfield((getfield((t34680_scrut), 1)), :f2)
                    l34693_u2 = getfield((getfield((t34680_scrut), 2)), :f1)
                    l34694_v2 = getfield((getfield((t34680_scrut), 2)), :f2)
                    t34695_bl = (((t34677_cell[]))(l34691_u1))(l34693_u2)
                    t34696_br = false
                    if t34695_bl
                        t34696_br = (((t34677_cell[]))(l34692_v1))(l34694_v2)
                    end
                    t34681_m = t34696_br
                    t34682_md = true
                end
            end
            if !t34682_md
                l34697_v1 = nothing
                l34698_b1 = nothing
                l34699_v2 = nothing
                l34700_b2 = nothing
                if (((getfield((t34680_scrut), 1)) isa _C184) && ((getfield((t34680_scrut), 2)) isa _C184))
                    l34697_v1 = getfield((getfield((t34680_scrut), 1)), :f1)
                    l34698_b1 = getfield((getfield((t34680_scrut), 1)), :f2)
                    l34699_v2 = getfield((getfield((t34680_scrut), 2)), :f1)
                    l34700_b2 = getfield((getfield((t34680_scrut), 2)), :f2)
                    t34701_bl = (((t34677_cell[]))(l34697_v1))(l34699_v2)
                    t34702_br = false
                    if t34701_bl
                        t34702_br = (((t34677_cell[]))(l34698_b1))(l34700_b2)
                    end
                    t34681_m = t34702_br
                    t34682_md = true
                end
            end
            if !t34682_md
                t34681_m = false
                t34682_md = true
            end
            if !t34682_md
                throw(Match_failure("impconv.ml", 308, 6))
            end
    return t34681_m
end
end
    t34703_cell = MLRef(nothing)
    t34703_cell[] = (t34704_a) -> begin
    @nospecialize t34704_a
        t34705_m = nothing
        t34706_md = false
        if !t34706_md
            l34707_s = nothing
            l34708_ty = nothing
            if ((t34704_a) isa _C181)
                l34707_s = getfield((t34704_a), :f1)
                l34708_ty = getfield((t34704_a), :f2)
                t34705_m = mk_var((l34707_s, l34708_ty))
                t34706_md = true
            end
        end
        if !t34706_md
            l34709_t = nothing
            if ((t34704_a) isa _C182)
                l34709_t = getfield((t34704_a), :f3)
                t34705_m = l34709_t
                t34706_md = true
            end
        end
        if !t34706_md
            l34710_u = nothing
            l34711_v = nothing
            if ((t34704_a) isa _C183)
                l34710_u = getfield((t34704_a), :f1)
                l34711_v = getfield((t34704_a), :f2)
                t34712_tp = ((t34703_cell[]))(l34711_v)
                t34713_tp = ((t34703_cell[]))(l34710_u)
                t34714_ar = (t34713_tp, t34712_tp)
                t34705_m = mk_comb(t34714_ar)
                t34706_md = true
            end
        end
        if !t34706_md
            l34715_v = nothing
            l34716_b = nothing
            if ((t34704_a) isa _C184)
                l34715_v = getfield((t34704_a), :f1)
                l34716_b = getfield((t34704_a), :f2)
                t34717_tp = ((t34703_cell[]))(l34716_b)
                t34718_tp = ((t34703_cell[]))(l34715_v)
                t34719_ar = (t34718_tp, t34717_tp)
                t34705_m = mk_abs(t34719_ar)
                t34706_md = true
            end
        end
        if !t34706_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t34705_m
end
    l34720_dummy = _C181("", aty)
    t34721_cell = MLRef(nothing)
    t34721_cell[] = (t34722_a) -> begin
    @nospecialize t34722_a
        return (t34723_a) -> begin
    @nospecialize t34723_a
            t34724_ifr = nothing
            if (((t34722_a))(t34723_a))
                t34724_ifr = t34723_a
            else
                t34725_scrut = t34723_a
                t34726_m = nothing
                t34727_md = false
                if !t34727_md
                    l34728_b = nothing
                    if ((t34725_scrut) isa _C184)
                        l34728_b = getfield((t34725_scrut), :f2)
                        t34726_m = (((t34721_cell[]))(t34722_a))(l34728_b)
                        t34727_md = true
                    end
                end
                if !t34727_md
                    l34729_u = nothing
                    l34730_v = nothing
                    if ((t34725_scrut) isa _C183)
                        l34729_u = getfield((t34725_scrut), :f1)
                        l34730_v = getfield((t34725_scrut), :f2)
                        t34731_tryr = nothing
                        try
                            t34731_tryr = (((t34721_cell[]))(t34722_a))(l34729_u)
                        catch t34733_exn
                            if !(t34733_exn isa MLException); rethrow(); end
                            t34732_tryd = false
                            if !t34732_tryd
                                if ((t34733_exn) isa HolError)
                                    t34731_tryr = (((t34721_cell[]))(t34722_a))(l34730_v)
                                    t34732_tryd = true
                                end
                            end
                            if !t34732_tryd
                                t34731_tryr = ml_failwith("Annot.find_term")
                                t34732_tryd = true
                            end
                            if !t34732_tryd; rethrow(); end
                        end
                        t34726_m = t34731_tryr
                        t34727_md = true
                    end
                end
                if !t34727_md
                    throw(Match_failure("impconv.ml", 325, 8))
                end
                t34724_ifr = t34726_m
            end
    return t34724_ifr
end
end
    l34808_fo_term_match = (t34734_a) -> begin
    @nospecialize t34734_a
        return (t34735_a) -> begin
    @nospecialize t34735_a
            return (t34736_a) -> begin
    @nospecialize t34736_a
                l34738_fail = (t34737_a) -> begin
    @nospecialize t34737_a
    return ml_failwith("fo_term_match")
end
                t34739_cell = MLRef(nothing)
                t34739_cell[] = (t34740_a) -> begin
    @nospecialize t34740_a
                    return (t34741_a) -> begin
    @nospecialize t34741_a
                        l34744_env = t34741_a
                        l34742_tenv = getfield((t34741_a), 1)
                        l34743_tyenv = getfield((t34741_a), 2)
                        return (t34745_a) -> begin
    @nospecialize t34745_a
                            return (t34746_a) -> begin
    @nospecialize t34746_a
                                t34747_scrut = (t34745_a, t34746_a)
                                t34748_m = nothing
                                t34749_md = false
                                if !t34749_md
                                    l34750_p1 = nothing
                                    l34751_p2 = nothing
                                    l34752_t1 = nothing
                                    l34753_t2 = nothing
                                    if (((getfield((t34747_scrut), 1)) isa Application) && ((getfield((t34747_scrut), 2)) isa _C183))
                                        l34750_p1 = getfield((getfield((t34747_scrut), 1)), :fn)
                                        l34751_p2 = getfield((getfield((t34747_scrut), 1)), :arg)
                                        l34752_t1 = getfield((getfield((t34747_scrut), 2)), :f1)
                                        l34753_t2 = getfield((getfield((t34747_scrut), 2)), :f2)
                                        t34754_ar = (((((t34739_cell[]))(t34740_a))(l34744_env))(l34750_p1))(l34752_t1)
                                        t34748_m = (((((t34739_cell[]))(t34740_a))(t34754_ar))(l34751_p2))(l34753_t2)
                                        t34749_md = true
                                    end
                                end
                                if !t34749_md
                                    l34755_v = nothing
                                    l34756_p = nothing
                                    l34757_v_ = nothing
                                    l34758_t = nothing
                                    if (((getfield((t34747_scrut), 1)) isa Abstraction) && ((getfield((t34747_scrut), 2)) isa _C184))
                                        l34755_v = getfield((getfield((t34747_scrut), 1)), :binder)
                                        l34756_p = getfield((getfield((t34747_scrut), 1)), :body)
                                        l34757_v_ = getfield((getfield((t34747_scrut), 2)), :f1)
                                        l34758_t = getfield((getfield((t34747_scrut), 2)), :f2)
                                        t34759_ar = ((l34646_type_of))(l34757_v_)
                                        t34760_ar = type_of(l34755_v)
                                        l34761_tyenv_ = t1961_g(t34760_ar, t34759_ar, l34743_tyenv)
                                        t34748_m = (((((t34739_cell[]))(PCons((l34757_v_, l34755_v), t34740_a)))((l34742_tenv, l34761_tyenv_)))(l34756_p))(l34758_t)
                                        t34749_md = true
                                    end
                                end
                                if !t34749_md
                                    l34762_n = nothing
                                    l34763_ty = nothing
                                    l34764_n_ = nothing
                                    l34765_ty_ = nothing
                                    if (((getfield((t34747_scrut), 1)) isa Constant) && ((getfield((t34747_scrut), 2)) isa _C182))
                                        l34762_n = getfield((getfield((t34747_scrut), 1)), :name)
                                        l34763_ty = getfield((getfield((t34747_scrut), 1)), :ty)
                                        l34764_n_ = getfield((getfield((t34747_scrut), 2)), :f1)
                                        l34765_ty_ = getfield((getfield((t34747_scrut), 2)), :f2)
                                        t34766_ifr = nothing
                                        if (ml_neq(l34762_n, l34764_n_))
                                            t34766_ifr = ((l34738_fail))(nothing)
                                        else
                                            l34767_tyenv_ = t1961_g(l34763_ty, l34765_ty_, l34743_tyenv)
                                            t34766_ifr = (l34742_tenv, l34767_tyenv_)
                                        end
                                        t34748_m = t34766_ifr
                                        t34749_md = true
                                    end
                                end
                                if !t34749_md
                                    l34770_v = nothing
                                    l34768_n = nothing
                                    l34769_ty = nothing
                                    l34771_t = nothing
                                    if ((getfield((t34747_scrut), 1)) isa Variable)
                                        l34770_v = getfield((t34747_scrut), 1)
                                        l34768_n = getfield((getfield((t34747_scrut), 1)), :name)
                                        l34769_ty = getfield((getfield((t34747_scrut), 1)), :ty)
                                        l34771_t = getfield((t34747_scrut), 2)
                                        t34772_tryr = nothing
                                        try
                                            t34774_ar = t829_g(l34770_v, t34740_a)
                                            t34775_ifr = nothing
                                            if ((((t34677_cell[]))(l34771_t))(t34774_ar))
                                                t34775_ifr = l34744_env
                                            else
                                                t34775_ifr = ((l34738_fail))(nothing)
                                            end
                                            t34772_tryr = t34775_ifr
                                        catch t34776_exn
                                            if !(t34776_exn isa MLException); rethrow(); end
                                            t34773_tryd = false
                                            if !t34773_tryd
                                                if ((t34776_exn) isa HolError)
                                                    t34777_ifr = nothing
                                                    if (t764_g(l34770_v, t34734_a))
                                                        t34778_scrut = l34771_t
                                                        t34779_m = nothing
                                                        t34780_md = false
                                                        if !t34780_md
                                                            l34781_n_ = nothing
                                                            l34782_ty_ = nothing
                                                            if ((t34778_scrut) isa _C181)
                                                                l34781_n_ = getfield((t34778_scrut), :f1)
                                                                l34782_ty_ = getfield((t34778_scrut), :f2)
                                                                t34783_bl = ml_eq(l34781_n_, l34768_n)
                                                                t34784_br = false
                                                                if t34783_bl
                                                                    t34784_br = ml_eq(l34782_ty_, l34769_ty)
                                                                end
                                                                if (t34784_br)
                                                                    t34779_m = l34744_env
                                                                    t34780_md = true
                                                                end
                                                            end
                                                        end
                                                        if !t34780_md
                                                            t34779_m = ((l34738_fail))(nothing)
                                                            t34780_md = true
                                                        end
                                                        if !t34780_md
                                                            throw(Match_failure("impconv.ml", 363, 12))
                                                        end
                                                        t34777_ifr = t34779_m
                                                    else
                                                        t34785_ar = ((l34646_type_of))(l34771_t)
                                                        l34786_tyenv_ = t1961_g(l34769_ty, t34785_ar, l34743_tyenv)
                                                        t34787_tryr = nothing
                                                        try
                                                            t34789_c = t829_g(l34770_v, l34742_tenv)
                                                            t34787_tryr = Some(t34789_c)
                                                        catch t34790_exn
                                                            if !(t34790_exn isa MLException); rethrow(); end
                                                            t34788_tryd = false
                                                            if !t34788_tryd
                                                                if ((t34790_exn) isa HolError)
                                                                    t34787_tryr = nothing
                                                                    t34788_tryd = true
                                                                end
                                                            end
                                                            if !t34788_tryd; rethrow(); end
                                                        end
                                                        l34791_t_ = t34787_tryr
                                                        t34792_scrut = l34791_t_
                                                        t34793_m = nothing
                                                        t34794_md = false
                                                        if !t34794_md
                                                            l34795_t_ = nothing
                                                            if ((t34792_scrut) isa Some)
                                                                l34795_t_ = getfield((t34792_scrut), :value)
                                                                t34796_ifr = nothing
                                                                if (ml_eq(l34771_t, l34795_t_))
                                                                    t34796_ifr = (l34742_tenv, l34786_tyenv_)
                                                                else
                                                                    t34796_ifr = ((l34738_fail))(nothing)
                                                                end
                                                                t34793_m = t34796_ifr
                                                                t34794_md = true
                                                            end
                                                        end
                                                        if !t34794_md
                                                            if ((t34792_scrut) === nothing)
                                                                t34793_m = (PCons((l34771_t, l34770_v), l34742_tenv), l34786_tyenv_)
                                                                t34794_md = true
                                                            end
                                                        end
                                                        if !t34794_md
                                                            throw(Match_failure("impconv.ml", 369, 12))
                                                        end
                                                        t34777_ifr = t34793_m
                                                    end
                                                    t34772_tryr = t34777_ifr
                                                    t34773_tryd = true
                                                end
                                            end
                                            if !t34773_tryd; rethrow(); end
                                        end
                                        t34748_m = t34772_tryr
                                        t34749_md = true
                                    end
                                end
                                if !t34749_md
                                    t34748_m = ((l34738_fail))(nothing)
                                    t34749_md = true
                                end
                                if !t34749_md
                                    throw(Match_failure("impconv.ml", 346, 4))
                                end
    return t34748_m
end
end
end
end
                t34797_ar = ((t34654_cell[]))(t34736_a)
                t34798_lv = (((((t34739_cell[]))(NIL))((NIL, NIL)))(t34735_a))(t34797_ar)
                l34799_tenv = getfield((t34798_lv), 1)
                l34800_tyenv = getfield((t34798_lv), 2)
                l34801_inst = ((ml_curried(inst, 2)))(l34800_tyenv)
                t34807_tp = ml_list_rev_map((t34802_a) -> begin
    @nospecialize t34802_a
                    l34803_t = getfield((t34802_a), 1)
                    l34804_v = getfield((t34802_a), 2)
                    t34805_tp = ((l34801_inst))(l34804_v)
                    t34806_tp = ((t34703_cell[]))(l34803_t)
    return (t34806_tp, t34805_tp)
end, l34799_tenv)
    return (t34807_tp, l34800_tyenv)
end
end
end
    t34809_cell = MLRef(nothing)
    t34809_cell[] = (t34810_a) -> begin
    @nospecialize t34810_a
        return (t34811_a) -> begin
    @nospecialize t34811_a
            return (t34812_a) -> begin
    @nospecialize t34812_a
                t34813_tryr = nothing
                try
                    t34815_lv = dest_abs(t34810_a)
                    l34816_v1 = getfield((t34815_lv), 1)
                    l34817_b1 = getfield((t34815_lv), 2)
                    t34818_lv = dest_abs(t34811_a)
                    l34819_v2 = getfield((t34818_lv), 1)
                    l34820_b2 = getfield((t34818_lv), 2)
                    t34821_ar = dest_var(l34816_v1)
                    l34822_n1 = ml_fst(t34821_ar)
                    t34823_ar = dest_var(l34819_v2)
                    l34824_n2 = ml_fst(t34823_ar)
                    t34825_ifr = nothing
                    if (ml_eq(l34822_n1, l34824_n2))
                        t34825_ifr = t34812_a
                    else
                        t34825_ifr = t777_g((l34822_n1, l34824_n2), t34812_a)
                    end
                    l34826_newacc = t34825_ifr
                    t34813_tryr = ((((t34809_cell[]))(l34817_b1))(l34820_b2))(l34826_newacc)
                catch t34827_exn
                    if !(t34827_exn isa MLException); rethrow(); end
                    t34814_tryd = false
                    if !t34814_tryd
                        if ((t34827_exn) isa HolError)
                            t34828_tryr = nothing
                            try
                                t34830_lv = dest_comb(t34810_a)
                                l34831_l1 = getfield((t34830_lv), 1)
                                l34832_r1 = getfield((t34830_lv), 2)
                                t34833_lv = dest_comb(t34811_a)
                                l34834_l2 = getfield((t34833_lv), 1)
                                l34835_r2 = getfield((t34833_lv), 2)
                                t34836_ar = ((((t34809_cell[]))(l34832_r1))(l34835_r2))(t34812_a)
                                t34828_tryr = ((((t34809_cell[]))(l34831_l1))(l34834_l2))(t34836_ar)
                            catch t34837_exn
                                if !(t34837_exn isa MLException); rethrow(); end
                                t34829_tryd = false
                                if !t34829_tryd
                                    if ((t34837_exn) isa HolError)
                                        t34828_tryr = t34812_a
                                        t34829_tryd = true
                                    end
                                end
                                if !t34829_tryd; rethrow(); end
                            end
                            t34813_tryr = t34828_tryr
                            t34814_tryd = true
                        end
                    end
                    if !t34814_tryd; rethrow(); end
                end
    return t34813_tryr
end
end
end
    l34876_GEN_PART_MATCH_ALL = (t34838_a) -> begin
    @nospecialize t34838_a
        return (t34839_a) -> begin
    @nospecialize t34839_a
            l34840_sth = ((t6839_g))(t34839_a)
            l34841_bod = concl(l34840_sth)
            l34842_pbod = ((t34838_a))(l34841_bod)
            t34843_ar = hyp(t34839_a)
            t34844_ar = freesl(t34843_ar)
            t34845_ar = concl(t34839_a)
            t34846_ar = frees(t34845_ar)
            l34847_lcs = t790_g(t34846_ar, t34844_ar)
            t34848_ar = frees(l34842_pbod)
            t34849_ar = frees(l34841_bod)
            t34850_ar = t796_g(t34849_ar, t34848_ar)
            l34851_fvs = t796_g(t34850_ar, l34847_lcs)
    return (t34852_a) -> begin
    @nospecialize t34852_a
                l34853_bvms = ((((t34809_cell[]))(t34852_a))(l34842_pbod))(NIL)
                l34854_abod = (((t7997_g))(l34853_bvms))(l34841_bod)
                t34855_ar = t5882_g(l34841_bod, l34854_abod)
                l34856_ath = EQ_MP(t34855_ar, l34840_sth)
                t34857_ar = ((t34838_a))(l34854_abod)
                t34858_lv = ((((l34808_fo_term_match))(l34847_lcs))(t34857_ar))(t34852_a)
                l34859_insts = getfield((t34858_lv), 1)
                l34860_tyinsts = getfield((t34858_lv), 2)
                t34861_ar = (((t6920_g))(l34851_fvs))(l34856_ath)
                l34862_eth = t7505_g((NIL, l34859_insts, l34860_tyinsts), t34861_ar)
                l34866_fth = t450_g((t34863_a) -> begin
    @nospecialize t34863_a
                    return (t34864_a) -> begin
    @nospecialize t34864_a
                        t34865_ar = t6831_g(t34864_a)
    return ml_snd(t34865_ar)
end
end, l34851_fvs, l34862_eth)
                t34867_ar = concl(l34866_fth)
                l34868_tm_ = ((t34838_a))(t34867_ar)
                t34869_ar = ml_compare(l34868_tm_, t34852_a)
                t34870_ifr = nothing
                if (ml_eq(t34869_ar, 0))
                    t34870_ifr = l34866_fth
                else
                    t34871_tryr = nothing
                    try
                        t34873_c = t5882_g(l34868_tm_, t34852_a)
                        t34874_ar = PCons(t34873_c, NIL)
                        t34871_tryr = (((t6379_g))(t34874_ar))(l34866_fth)
                    catch t34875_exn
                        if !(t34875_exn isa MLException); rethrow(); end
                        t34872_tryd = false
                        if !t34872_tryd
                            if ((t34875_exn) isa HolError)
                                t34871_tryr = ml_failwith("PART_MATCH: Sanity check failure")
                                t34872_tryd = true
                            end
                        end
                        if !t34872_tryd; rethrow(); end
                    end
                    t34870_ifr = t34871_tryr
                end
    return t34870_ifr
end
end
end
    l34877_empty_net = _C189(NIL, NIL)
    l34897_label_to_store = (t34879_a) -> begin
    @nospecialize t34879_a
        return (t34880_a) -> begin
    @nospecialize t34880_a
            t34881_lv = ((t1829_g))(t34880_a)
            l34882_op = getfield((t34881_lv), 1)
            l34883_args = getfield((t34881_lv), 2)
            l34884_nargs = ((t632_g))(l34883_args)
            t34885_scrut = l34882_op
            t34886_m = nothing
            t34887_md = false
            if !t34887_md
                l34888_n = nothing
                if ((t34885_scrut) isa Constant)
                    l34888_n = getfield((t34885_scrut), :name)
                    t34886_m = (_C187(l34888_n, l34884_nargs), l34883_args)
                    t34887_md = true
                end
            end
            if !t34887_md
                l34889_v = nothing
                l34890_b = nothing
                if ((t34885_scrut) isa Abstraction)
                    l34889_v = getfield((t34885_scrut), :binder)
                    l34890_b = getfield((t34885_scrut), :body)
                    t34891_ifr = nothing
                    if (t764_g(l34889_v, t34879_a))
                        t34892_tp = variant(t34879_a, l34889_v)
                        t34893_c = (t34892_tp, l34889_v)
                        t34894_ar = PCons(t34893_c, NIL)
                        t34891_ifr = vsubst(t34894_ar, l34890_b)
                    else
                        t34891_ifr = l34890_b
                    end
                    l34895_b_ = t34891_ifr
                    t34886_m = (_C188(l34884_nargs), PCons(l34895_b_, l34883_args))
                    t34887_md = true
                end
            end
            if !t34887_md
                l34896_n = nothing
                if ((t34885_scrut) isa Variable)
                    l34896_n = getfield((t34885_scrut), :name)
                    if (t764_g(l34882_op, t34879_a))
                        t34886_m = (_C186(l34896_n, l34884_nargs), l34883_args)
                        t34887_md = true
                    end
                end
            end
            if !t34887_md
                if ((t34885_scrut) isa Variable)
                    t34886_m = (_C185(l34884_nargs), l34883_args)
                    t34887_md = true
                end
            end
            if !t34887_md
                if !(false); ml_assert_failure("impconv.ml", 432); end
                t34886_m = nothing
                t34887_md = true
            end
            if !t34887_md
                throw(Match_failure("impconv.ml", 425, 8))
            end
    return t34886_m
end
end
    t34898_cell = MLRef(nothing)
    t34898_cell[] = (t34899_a) -> begin
    @nospecialize t34899_a
        return (t34900_a) -> begin
    @nospecialize t34900_a
            return (t34901_a) -> begin
    @nospecialize t34901_a
                l34902_edges = nothing
                l34903_tips = nothing
                if ((t34901_a) isa _C189)
                    l34902_edges = getfield((t34901_a), :f1)
                    l34903_tips = getfield((t34901_a), :f2)
                else
                    throw(Match_failure("impconv.ml", 434, 58))
                end
                return (t34904_a) -> begin
    @nospecialize t34904_a
                    t34905_m = nothing
                    t34906_md = false
                    if !t34906_md
                        if ((t34904_a) isa PNil)
                            t34905_m = _C189(l34902_edges, PCons(t34900_a, l34903_tips))
                            t34906_md = true
                        end
                    end
                    if !t34906_md
                        l34908_t = nothing
                        l34907_rts = nothing
                        if ((t34904_a) isa PCons)
                            l34908_t = getfield((t34904_a), :head)
                            l34907_rts = getfield((t34904_a), :tail)
                            t34909_lv = (((l34897_label_to_store))(t34899_a))(l34908_t)
                            l34910_label = getfield((t34909_lv), 1)
                            l34911_nts = getfield((t34909_lv), 2)
                            t34912_tryr = nothing
                            try
                                t34917_ar = t710_g((t34914_a) -> begin
    @nospecialize t34914_a
                                    l34915_x = getfield((t34914_a), 1)
                                    l34916_y = getfield((t34914_a), 2)
    return ml_eq(l34915_x, l34910_label)
end, l34902_edges)
                                t34912_tryr = t309_g(ml_snd, l34272_I, t34917_ar)
                            catch t34918_exn
                                if !(t34918_exn isa MLException); rethrow(); end
                                t34913_tryd = false
                                if !t34913_tryd
                                    if ((t34918_exn) isa HolError)
                                        t34912_tryr = (l34877_empty_net, l34902_edges)
                                        t34913_tryd = true
                                    end
                                end
                                if !t34913_tryd; rethrow(); end
                            end
                            t34919_lv = t34912_tryr
                            l34920_child = getfield((t34919_lv), 1)
                            l34921_others = getfield((t34919_lv), 2)
                            t34922_ar = ml_append_list(l34911_nts, l34907_rts)
                            l34923_new_child = (((((t34898_cell[]))(t34899_a))(t34900_a))(l34920_child))(t34922_ar)
                            t34905_m = _C189(PCons((l34910_label, l34923_new_child), l34921_others), l34903_tips)
                            t34906_md = true
                        end
                    end
                    if !t34906_md
                        throw(Match_failure("_none_", 1, -1))
                    end
    return t34905_m
end
end
end
end
    l34878_enter = (t34924_a) -> begin
    @nospecialize t34924_a
        return (t34925_a) -> begin
    @nospecialize t34925_a
            l34926_t = getfield((t34925_a), 1)
            l34927_elem = getfield((t34925_a), 2)
            return (t34928_a) -> begin
    @nospecialize t34928_a
    return (((((t34898_cell[]))(t34924_a))(l34927_elem))(t34928_a))(PCons(l34926_t, NIL))
end
end
end
    l34941_label_for_lookup = (t34930_a) -> begin
    @nospecialize t34930_a
        t34931_lv = ((t1829_g))(t34930_a)
        l34932_op = getfield((t34931_lv), 1)
        l34933_args = getfield((t34931_lv), 2)
        l34934_nargs = ((t632_g))(l34933_args)
        t34935_scrut = l34932_op
        t34936_m = nothing
        t34937_md = false
        if !t34937_md
            l34938_n = nothing
            if ((t34935_scrut) isa Constant)
                l34938_n = getfield((t34935_scrut), :name)
                t34936_m = (_C187(l34938_n, l34934_nargs), l34933_args)
                t34937_md = true
            end
        end
        if !t34937_md
            l34939_b = nothing
            if ((t34935_scrut) isa Abstraction)
                l34939_b = getfield((t34935_scrut), :body)
                t34936_m = (_C188(l34934_nargs), PCons(l34939_b, l34933_args))
                t34937_md = true
            end
        end
        if !t34937_md
            l34940_n = nothing
            if ((t34935_scrut) isa Variable)
                l34940_n = getfield((t34935_scrut), :name)
                t34936_m = (_C186(l34940_n, l34934_nargs), l34933_args)
                t34937_md = true
            end
        end
        if !t34937_md
            if ((t34935_scrut) isa Application)
                if !(false); ml_assert_failure("impconv.ml", 454); end
                t34936_m = nothing
                t34937_md = true
            end
        end
        if !t34937_md
            throw(Match_failure("impconv.ml", 450, 8))
        end
    return t34936_m
end
    t34942_cell = MLRef(nothing)
    t34942_cell[] = (t34943_a) -> begin
    @nospecialize t34943_a
        l34944_edges = nothing
        l34945_tips = nothing
        if ((t34943_a) isa _C189)
            l34944_edges = getfield((t34943_a), :f1)
            l34945_tips = getfield((t34943_a), :f2)
        else
            throw(Match_failure("impconv.ml", 456, 45))
        end
        return (t34946_a) -> begin
    @nospecialize t34946_a
            t34947_m = nothing
            t34948_md = false
            if !t34948_md
                if ((t34946_a) isa PNil)
                    t34947_m = l34945_tips
                    t34948_md = true
                end
            end
            if !t34948_md
                l34950_t = nothing
                l34949_rts = nothing
                if ((t34946_a) isa PCons)
                    l34950_t = getfield((t34946_a), :head)
                    l34949_rts = getfield((t34946_a), :tail)
                    t34951_lv = ((l34941_label_for_lookup))(l34950_t)
                    l34952_label = getfield((t34951_lv), 1)
                    l34953_nts = getfield((t34951_lv), 2)
                    t34954_tryr = nothing
                    try
                        t34956_ar = ml_append_list(l34953_nts, l34949_rts)
                        t34957_ar = t816_g(l34952_label, l34944_edges)
                        t34954_tryr = (((t34942_cell[]))(t34957_ar))(t34956_ar)
                    catch t34958_exn
                        if !(t34958_exn isa MLException); rethrow(); end
                        t34955_tryd = false
                        if !t34955_tryd
                            if ((t34958_exn) isa HolError)
                                t34954_tryr = NIL
                                t34955_tryd = true
                            end
                        end
                        if !t34955_tryd; rethrow(); end
                    end
                    l34959_collection = t34954_tryr
                    t34960_cell = MLRef(nothing)
                    t34960_cell[] = (t34961_a) -> begin
    @nospecialize t34961_a
                        t34962_m = nothing
                        t34963_md = false
                        if !t34963_md
                            if ((t34961_a) isa PNil)
                                t34962_m = PCons((0, l34949_rts), NIL)
                                t34963_md = true
                            end
                        end
                        if !t34963_md
                            l34965_t = nothing
                            l34964_ts = nothing
                            if ((t34961_a) isa PCons)
                                l34965_t = getfield((t34961_a), :head)
                                l34964_ts = getfield((t34961_a), :tail)
                                t34966_scrut = ((t34960_cell[]))(l34964_ts)
                                t34967_m = nothing
                                t34968_md = false
                                if !t34968_md
                                    l34972_res = nothing
                                    l34970_k = nothing
                                    l34971_nts_ = nothing
                                    l34969_res_ = nothing
                                    if ((t34966_scrut) isa PCons)
                                        l34972_res = t34966_scrut
                                        l34970_k = getfield((getfield((t34966_scrut), :head)), 1)
                                        l34971_nts_ = getfield((getfield((t34966_scrut), :head)), 2)
                                        l34969_res_ = getfield((t34966_scrut), :tail)
                                        t34973_tp = ml_iadd(l34970_k, 1)
                                        t34974_c = (t34973_tp, PCons(l34965_t, l34971_nts_))
                                        t34967_m = PCons(t34974_c, l34972_res)
                                        t34968_md = true
                                    end
                                end
                                if !t34968_md
                                    throw(Match_failure("impconv.ml", 466, 18))
                                end
                                t34962_m = t34967_m
                                t34963_md = true
                            end
                        end
                        if !t34963_md
                            throw(Match_failure("_none_", 1, -1))
                        end
    return t34962_m
end
                    l34982_f = (t34975_a) -> begin
    @nospecialize t34975_a
                        l34976_k = getfield((t34975_a), 1)
                        l34977_nts = getfield((t34975_a), 2)
                        t34978_tryr = nothing
                        try
                            t34980_ar = t816_g(_C185(l34976_k), l34944_edges)
                            t34978_tryr = (((t34942_cell[]))(t34980_ar))(l34977_nts)
                        catch t34981_exn
                            if !(t34981_exn isa MLException); rethrow(); end
                            t34979_tryd = false
                            if !t34979_tryd
                                if ((t34981_exn) isa HolError)
                                    t34978_tryr = NIL
                                    t34979_tryd = true
                                end
                            end
                            if !t34979_tryd; rethrow(); end
                        end
    return t34978_tryr
end
                    t34983_ar = ((t34960_cell[]))(l34953_nts)
                    l34984_follows = (((t339_g))(l34982_f))(t34983_ar)
                    t34985_ar = t708_g(l34984_follows)
                    t34947_m = ml_append_list(l34959_collection, t34985_ar)
                    t34948_md = true
                end
            end
            if !t34948_md
                throw(Match_failure("_none_", 1, -1))
            end
    return t34947_m
end
end
    l34929_lookup = (t34986_a) -> begin
    @nospecialize t34986_a
        return (t34987_a) -> begin
    @nospecialize t34987_a
    return (((t34942_cell[]))(t34987_a))(PCons(t34986_a, NIL))
end
end
    t34988_cell = MLRef(nothing)
    t34988_cell[] = (t34989_a) -> begin
    @nospecialize t34989_a
        return (t34990_a) -> begin
    @nospecialize t34990_a
            l34991_edges = nothing
            l34992_tips = nothing
            if ((t34990_a) isa _C189)
                l34991_edges = getfield((t34990_a), :f1)
                l34992_tips = getfield((t34990_a), :f2)
            else
                throw(Match_failure("impconv.ml", 480, 6))
            end
            t34993_c = ml_list_filter(t34989_a, l34992_tips)
            t34998_c = ml_list_map((t34994_a) -> begin
    @nospecialize t34994_a
                l34995_l = getfield((t34994_a), 1)
                l34996_n = getfield((t34994_a), 2)
                t34997_tp = (((t34988_cell[]))(t34989_a))(l34996_n)
    return (l34995_l, t34997_tp)
end, l34991_edges)
    return _C189(t34998_c, t34993_c)
end
end
    l34999_neg = (t35000_a) -> begin
    @nospecialize t35000_a
        t35001_m = nothing
        t35002_md = false
        if !t35002_md
            if ((t35000_a) isa _C190)
                t35001_m = _Cs193
                t35002_md = true
            end
        end
        if !t35002_md
            if ((t35000_a) isa _C192)
                t35001_m = _Cs191
                t35002_md = true
            end
        end
        if !t35002_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t35001_m
end
    l35003_MKIMP_common = (t35004_a) -> begin
    @nospecialize t35004_a
        return (t35005_a) -> begin
    @nospecialize t35005_a
            return (t35006_a) -> begin
    @nospecialize t35006_a
                t35007_ar = concl(t35005_a)
                t35008_lv = ((t2143_g))(t35007_ar)
                l35009_a = getfield((t35008_lv), 1)
                l35010_b = getfield((t35008_lv), 2)
                t35011_ar = concl(t35006_a)
                t35012_lv = ((t2143_g))(t35011_ar)
                l35013_c = getfield((t35012_lv), 1)
                l35014_d = getfield((t35012_lv), 2)
                t35015_ar = (((t6508_g))(t35005_a))(t35006_a)
                t35016_ar = INST(PCons((l35009_a, l34341_A_), PCons((l35010_b, l34342_B_), PCons((l35013_c, l34343_C_), PCons((l35014_d, l34344_D_), NIL)))), t35004_a)
    return (((t6613_g))(t35016_ar))(t35015_ar)
end
end
end
    l35017_MKIMP_CONJ = ((l35003_MKIMP_common))(t11735_g)
    l35018_MKIMP_DISJ = ((l35003_MKIMP_common))(t11737_g)
    t35020_ar = t5809_g("((A ==> B) ==> (C ==> D)) /\\ ((B ==> A) ==> (D ==> C)) ==> (A <=> B)\n      ==> (C <=> D)")
    l35021_lem = ((t14044_g))(t35020_ar)
    l35019_MKIMP_IFF = (t35022_a) -> begin
    @nospecialize t35022_a
        return (t35023_a) -> begin
    @nospecialize t35023_a
            t35024_ar = concl(t35022_a)
            t35025_lv = ((t2143_g))(t35024_ar)
            l35026_ab = getfield((t35025_lv), 1)
            l35027_cd = getfield((t35025_lv), 2)
            t35028_lv = ((t2143_g))(l35026_ab)
            l35029_a = getfield((t35028_lv), 1)
            l35030_b = getfield((t35028_lv), 2)
            t35031_lv = ((t2143_g))(l35027_cd)
            l35032_c = getfield((t35031_lv), 1)
            l35033_d = getfield((t35031_lv), 2)
            t35034_ar = (((t6508_g))(t35022_a))(t35023_a)
            t35035_ar = INST(PCons((l35029_a, l34341_A_), PCons((l35030_b, l34342_B_), PCons((l35032_c, l34343_C_), PCons((l35033_d, l34344_D_), NIL)))), l35021_lem)
    return (((t6613_g))(t35035_ar))(t35034_ar)
end
end
    t35037_ar = t5809_g("((A ==> B) ==> C) /\\ ((B ==> A) ==> D) ==> (A <=> B) ==> C /\\ D")
    l35038_lem = ((t14044_g))(t35037_ar)
    l35036_MKIMP_CONTRA_IFF = (t35039_a) -> begin
    @nospecialize t35039_a
        return (t35040_a) -> begin
    @nospecialize t35040_a
            t35041_ar = concl(t35039_a)
            t35042_lv = ((t2143_g))(t35041_ar)
            l35043_ab = getfield((t35042_lv), 1)
            l35044_c = getfield((t35042_lv), 2)
            t35045_ar = concl(t35040_a)
            t35046_lv = ((t2143_g))(t35045_ar)
            l35047_d = getfield((t35046_lv), 2)
            t35048_lv = ((t2143_g))(l35043_ab)
            l35049_a = getfield((t35048_lv), 1)
            l35050_b = getfield((t35048_lv), 2)
            t35051_ar = (((t6508_g))(t35039_a))(t35040_a)
            t35052_ar = INST(PCons((l35049_a, l34341_A_), PCons((l35050_b, l34342_B_), PCons((l35044_c, l34343_C_), PCons((l35047_d, l34344_D_), NIL)))), l35038_lem)
    return (((t6613_g))(t35052_ar))(t35051_ar)
end
end
    t35054_ar = t5809_g("((A ==> B) ==> C) ==> (A <=> B) ==> C /\\ (B ==> A)")
    l35055_lem = ((t14044_g))(t35054_ar)
    l35053_MKIMPL_CONTRA_IFF = (t35056_a) -> begin
    @nospecialize t35056_a
        t35057_ar = concl(t35056_a)
        t35058_lv = ((t2143_g))(t35057_ar)
        l35059_ab = getfield((t35058_lv), 1)
        l35060_c = getfield((t35058_lv), 2)
        t35061_lv = ((t2143_g))(l35059_ab)
        l35062_a = getfield((t35061_lv), 1)
        l35063_b = getfield((t35061_lv), 2)
        t35064_ar = INST(PCons((l35062_a, l34341_A_), PCons((l35063_b, l34342_B_), PCons((l35060_c, l34343_C_), NIL))), l35055_lem)
    return (((t6613_g))(t35064_ar))(t35056_a)
end
    t35066_ar = t5809_g("((B ==> A) ==> D) ==> (A <=> B) ==> (A ==> B) /\\ D")
    l35067_lem = ((t14044_g))(t35066_ar)
    l35065_MKIMPR_CONTRA_IFF = (t35068_a) -> begin
    @nospecialize t35068_a
        t35069_ar = concl(t35068_a)
        t35070_lv = ((t2143_g))(t35069_ar)
        l35071_ba = getfield((t35070_lv), 1)
        l35072_d = getfield((t35070_lv), 2)
        t35073_lv = ((t2143_g))(l35071_ba)
        l35074_b = getfield((t35073_lv), 1)
        l35075_a = getfield((t35073_lv), 2)
        t35076_ar = INST(PCons((l35075_a, l34341_A_), PCons((l35074_b, l34342_B_), PCons((l35072_d, l34344_D_), NIL))), l35067_lem)
    return (((t6613_g))(t35076_ar))(t35068_a)
end
    t35078_ar = t5809_g("(C ==> A ==> B) /\\ (D ==> B ==> A) ==> C /\\ D ==> (A <=> B)")
    l35079_lem = ((t14044_g))(t35078_ar)
    l35077_MKIMP_CO_IFF = (t35080_a) -> begin
    @nospecialize t35080_a
        return (t35081_a) -> begin
    @nospecialize t35081_a
            t35082_ar = concl(t35080_a)
            t35083_lv = ((t2143_g))(t35082_ar)
            l35084_c = getfield((t35083_lv), 1)
            l35085_ab = getfield((t35083_lv), 2)
            t35086_ar = concl(t35081_a)
            t35087_lv = ((t2143_g))(t35086_ar)
            l35088_d = getfield((t35087_lv), 1)
            t35089_lv = ((t2143_g))(l35085_ab)
            l35090_a = getfield((t35089_lv), 1)
            l35091_b = getfield((t35089_lv), 2)
            t35092_ar = (((t6508_g))(t35080_a))(t35081_a)
            t35093_ar = INST(PCons((l35090_a, l34341_A_), PCons((l35091_b, l34342_B_), PCons((l35084_c, l34343_C_), PCons((l35088_d, l34344_D_), NIL)))), l35079_lem)
    return (((t6613_g))(t35093_ar))(t35092_ar)
end
end
    t35095_ar = t5809_g("(C ==> A ==> B) ==> C /\\ (B ==> A) ==> (A <=> B)")
    l35096_lem = ((t14044_g))(t35095_ar)
    l35094_MKIMPL_CO_IFF = (t35097_a) -> begin
    @nospecialize t35097_a
        t35098_ar = concl(t35097_a)
        t35099_lv = ((t2143_g))(t35098_ar)
        l35100_c = getfield((t35099_lv), 1)
        l35101_ab = getfield((t35099_lv), 2)
        t35102_lv = ((t2143_g))(l35101_ab)
        l35103_a = getfield((t35102_lv), 1)
        l35104_b = getfield((t35102_lv), 2)
        t35105_ar = INST(PCons((l35103_a, l34341_A_), PCons((l35104_b, l34342_B_), PCons((l35100_c, l34343_C_), NIL))), l35096_lem)
    return (((t6613_g))(t35105_ar))(t35097_a)
end
    t35107_ar = t5809_g("(D ==> B ==> A) ==> (A ==> B) /\\ D ==> (A <=> B)")
    l35108_lem = ((t14044_g))(t35107_ar)
    l35106_MKIMPR_CO_IFF = (t35109_a) -> begin
    @nospecialize t35109_a
        t35110_ar = concl(t35109_a)
        t35111_lv = ((t2143_g))(t35110_ar)
        l35112_d = getfield((t35111_lv), 1)
        l35113_ba = getfield((t35111_lv), 2)
        t35114_lv = ((t2143_g))(l35113_ba)
        l35115_b = getfield((t35114_lv), 1)
        l35116_a = getfield((t35114_lv), 2)
        t35117_ar = INST(PCons((l35116_a, l34341_A_), PCons((l35115_b, l34342_B_), PCons((l35112_d, l34344_D_), NIL))), l35108_lem)
    return (((t6613_g))(t35117_ar))(t35109_a)
end
    l35118_MKIMP_IMP = (t35119_a) -> begin
    @nospecialize t35119_a
        return (t35120_a) -> begin
    @nospecialize t35120_a
            t35121_ar = concl(t35119_a)
            t35122_lv = ((t2143_g))(t35121_ar)
            l35123_b = getfield((t35122_lv), 1)
            l35124_a = getfield((t35122_lv), 2)
            t35125_ar = concl(t35120_a)
            t35126_lv = ((t2143_g))(t35125_ar)
            l35127_c = getfield((t35126_lv), 1)
            l35128_d = getfield((t35126_lv), 2)
            t35129_ar = (((t6508_g))(t35119_a))(t35120_a)
            t35130_ar = INST(PCons((l35124_a, l34341_A_), PCons((l35123_b, l34342_B_), PCons((l35127_c, l34343_C_), PCons((l35128_d, l34344_D_), NIL)))), t11739_g)
    return (((t6613_g))(t35130_ar))(t35129_ar)
end
end
    l35131_MKIMPL_common = (t35132_a) -> begin
    @nospecialize t35132_a
        t35133_ar = INST(PCons((l34343_C_, l34344_D_), NIL), t35132_a)
        l35134_lem_ = (((t11270_g))(NIL))(t35133_ar)
    return (t35135_a) -> begin
    @nospecialize t35135_a
            return (t35136_a) -> begin
    @nospecialize t35136_a
                t35137_ar = concl(t35135_a)
                t35138_lv = ((t2143_g))(t35137_ar)
                l35139_a = getfield((t35138_lv), 1)
                l35140_b = getfield((t35138_lv), 2)
                t35141_ar = INST(PCons((l35139_a, l34341_A_), PCons((l35140_b, l34342_B_), PCons((t35136_a, l34343_C_), NIL))), l35134_lem_)
    return (((t6613_g))(t35141_ar))(t35135_a)
end
end
end
    l35142_MKIMPL_CONJ = ((l35131_MKIMPL_common))(t11735_g)
    l35143_MKIMPL_DISJ = ((l35131_MKIMPL_common))(t11737_g)
    t35145_ar = INST(PCons((l34343_C_, l34344_D_), NIL), t11739_g)
    l35146_MONO_IMP_ = (((t11270_g))(NIL))(t35145_ar)
    l35144_MKIMPL_IMP = (t35147_a) -> begin
    @nospecialize t35147_a
        return (t35148_a) -> begin
    @nospecialize t35148_a
            t35149_ar = concl(t35147_a)
            t35150_lv = ((t2143_g))(t35149_ar)
            l35151_b = getfield((t35150_lv), 1)
            l35152_a = getfield((t35150_lv), 2)
            t35153_ar = INST(PCons((l35152_a, l34341_A_), PCons((l35151_b, l34342_B_), PCons((t35148_a, l34343_C_), NIL))), l35146_MONO_IMP_)
    return (((t6613_g))(t35153_ar))(t35147_a)
end
end
    l35154_MKIMPR_common = (t35155_a) -> begin
    @nospecialize t35155_a
        t35156_ar = INST(PCons((l34341_A_, l34342_B_), NIL), t35155_a)
        l35157_lem_ = (((t11270_g))(NIL))(t35156_ar)
    return (t35158_a) -> begin
    @nospecialize t35158_a
            return (t35159_a) -> begin
    @nospecialize t35159_a
                t35160_ar = concl(t35159_a)
                t35161_lv = ((t2143_g))(t35160_ar)
                l35162_c = getfield((t35161_lv), 1)
                l35163_d = getfield((t35161_lv), 2)
                t35164_ar = INST(PCons((l35162_c, l34343_C_), PCons((l35163_d, l34344_D_), PCons((t35158_a, l34341_A_), NIL))), l35157_lem_)
    return (((t6613_g))(t35164_ar))(t35159_a)
end
end
end
    l35165_MKIMPR_CONJ = ((l35154_MKIMPR_common))(t11735_g)
    l35166_MKIMPR_DISJ = ((l35154_MKIMPR_common))(t11737_g)
    l35167_MKIMPR_IMP = ((l35154_MKIMPR_common))(t11739_g)
    l35168_MKIMP_NOT = (t35169_a) -> begin
    @nospecialize t35169_a
        t35170_ar = concl(t35169_a)
        t35171_lv = ((t2143_g))(t35170_ar)
        l35172_b = getfield((t35171_lv), 1)
        l35173_a = getfield((t35171_lv), 2)
        t35174_ar = INST(PCons((l35173_a, l34341_A_), PCons((l35172_b, l34342_B_), NIL)), t11741_g)
    return (((t6613_g))(t35174_ar))(t35169_a)
end
    l35175_MKIMP_QUANT = (t35176_a) -> begin
    @nospecialize t35176_a
        return (t35177_a) -> begin
    @nospecialize t35177_a
            return (t35178_a) -> begin
    @nospecialize t35178_a
                l35179_x_ty = type_of(t35177_a)
                t35180_ar = concl(t35178_a)
                t35181_lv = ((t2143_g))(t35180_ar)
                l35182_p = getfield((t35181_lv), 1)
                l35183_q = getfield((t35181_lv), 2)
                l35184_p_ = mk_abs((t35177_a, l35182_p))
                l35185_q_ = mk_abs((t35177_a, l35183_q))
                t35186_tp = mk_fun_ty(l35179_x_ty, bool_ty)
                t35187_ar = ("P", t35186_tp)
                l35188_P = mk_var(t35187_ar)
                t35189_tp = mk_fun_ty(l35179_x_ty, bool_ty)
                t35190_ar = ("Q", t35189_tp)
                l35191_Q = mk_var(t35190_ar)
                t35192_ar = INST_TYPE(PCons((l35179_x_ty, aty), NIL), t35176_a)
                l35193_lem = INST(PCons((l35184_p_, l35188_P), PCons((l35185_q_, l35191_Q), NIL)), t35192_ar)
                t35194_ar = ((t6261_g))(t5839_g)
                t35195_ar = ((t5892_g))(t35177_a)
                t35196_ar = ((t6261_g))(t35195_ar)
                l35197_c = (((t5919_g))(t35196_ar))(t35194_ar)
                t35198_ar = (((t6899_g))(t35177_a))(t35178_a)
                t35199_ar = t6333_g(l35197_c, l35193_lem)
    return (((t6613_g))(t35199_ar))(t35198_ar)
end
end
end
    l35200_MKIMP_FORALL = ((l35175_MKIMP_QUANT))(t11743_g)
    l35201_MKIMP_EXISTS = ((l35175_MKIMP_QUANT))(t11751_g)
    t35203_ar = t5809_g("(B==>A) /\\ (A==>B==>C==>D) ==> (A==>C) ==> (B==>D)")
    l35204_lem = ((t14044_g))(t35203_ar)
    l35202_MKIMP_IMP_CONTRA_CTXT = (t35205_a) -> begin
    @nospecialize t35205_a
        return (t35206_a) -> begin
    @nospecialize t35206_a
            t35207_ar = concl(t35206_a)
            t35208_lv = ((t2143_g))(t35207_ar)
            l35209_a = getfield((t35208_lv), 1)
            l35210_bcd = getfield((t35208_lv), 2)
            t35211_lv = ((t2143_g))(l35210_bcd)
            l35212_b = getfield((t35211_lv), 1)
            l35213_cd = getfield((t35211_lv), 2)
            t35214_lv = ((t2143_g))(l35213_cd)
            l35215_c = getfield((t35214_lv), 1)
            l35216_d = getfield((t35214_lv), 2)
            t35217_ar = (((t6508_g))(t35205_a))(t35206_a)
            t35218_ar = INST(PCons((l35209_a, l34341_A_), PCons((l35212_b, l34342_B_), PCons((l35215_c, l34343_C_), PCons((l35216_d, l34344_D_), NIL)))), l35204_lem)
    return (((t6613_g))(t35218_ar))(t35217_ar)
end
end
    t35220_ar = t5809_g("(A==>B) /\\ (A==>B==>D==>C) ==> (B==>D) ==> (A==>C)")
    l35221_lem = ((t14044_g))(t35220_ar)
    l35219_MKIMP_IMP_CO_CTXT = (t35222_a) -> begin
    @nospecialize t35222_a
        return (t35223_a) -> begin
    @nospecialize t35223_a
            t35224_ar = concl(t35223_a)
            t35225_lv = ((t2143_g))(t35224_ar)
            l35226_a = getfield((t35225_lv), 1)
            l35227_bdc = getfield((t35225_lv), 2)
            t35228_lv = ((t2143_g))(l35227_bdc)
            l35229_b = getfield((t35228_lv), 1)
            l35230_dc = getfield((t35228_lv), 2)
            t35231_lv = ((t2143_g))(l35230_dc)
            l35232_d = getfield((t35231_lv), 1)
            l35233_c = getfield((t35231_lv), 2)
            t35234_ar = (((t6508_g))(t35222_a))(t35223_a)
            t35235_ar = INST(PCons((l35226_a, l34341_A_), PCons((l35229_b, l34342_B_), PCons((l35233_c, l34343_C_), PCons((l35232_d, l34344_D_), NIL)))), l35221_lem)
    return (((t6613_g))(t35235_ar))(t35234_ar)
end
end
    t35237_ar = t5809_g("(A==>C==>D) ==> (A==>C) ==> (A==>D)")
    l35238_lem = ((t14044_g))(t35237_ar)
    l35236_MKIMPR_IMP_CTXT = (t35239_a) -> begin
    @nospecialize t35239_a
        t35240_ar = concl(t35239_a)
        t35241_lv = ((t2143_g))(t35240_ar)
        l35242_a = getfield((t35241_lv), 1)
        l35243_cd = getfield((t35241_lv), 2)
        t35244_lv = ((t2143_g))(l35243_cd)
        l35245_c = getfield((t35244_lv), 1)
        l35246_d = getfield((t35244_lv), 2)
        t35247_ar = INST(PCons((l35245_c, l34343_C_), PCons((l35246_d, l34344_D_), PCons((l35242_a, l34341_A_), NIL))), l35238_lem)
    return (((t6613_g))(t35247_ar))(t35239_a)
end
    t35249_ar = t5809_g("(C==>A==>B) /\\ (A==>B==>C==>D) ==> (A/\\C==>B/\\D)")
    l35250_lem = ((t14044_g))(t35249_ar)
    l35248_MKIMP_CONJ_CONTRA_CTXT = (t35251_a) -> begin
    @nospecialize t35251_a
        return (t35252_a) -> begin
    @nospecialize t35252_a
            t35253_ar = concl(t35252_a)
            t35254_lv = ((t2143_g))(t35253_ar)
            l35255_a = getfield((t35254_lv), 1)
            l35256_bcd = getfield((t35254_lv), 2)
            t35257_lv = ((t2143_g))(l35256_bcd)
            l35258_b = getfield((t35257_lv), 1)
            l35259_cd = getfield((t35257_lv), 2)
            t35260_lv = ((t2143_g))(l35259_cd)
            l35261_c = getfield((t35260_lv), 1)
            l35262_d = getfield((t35260_lv), 2)
            t35263_ar = (((t6508_g))(t35251_a))(t35252_a)
            t35264_ar = INST(PCons((l35255_a, l34341_A_), PCons((l35258_b, l34342_B_), PCons((l35261_c, l34343_C_), PCons((l35262_d, l34344_D_), NIL)))), l35250_lem)
    return (((t6613_g))(t35264_ar))(t35263_ar)
end
end
    t35266_ar = t5809_g("(C==>A==>B) ==> (A/\\C==>B/\\C)")
    l35267_lem = ((t14044_g))(t35266_ar)
    l35265_MKIMPL_CONJ_CONTRA_CTXT = (t35268_a) -> begin
    @nospecialize t35268_a
        t35269_ar = concl(t35268_a)
        t35270_lv = ((t2143_g))(t35269_ar)
        l35271_c = getfield((t35270_lv), 1)
        l35272_ab = getfield((t35270_lv), 2)
        t35273_lv = ((t2143_g))(l35272_ab)
        l35274_a = getfield((t35273_lv), 1)
        l35275_b = getfield((t35273_lv), 2)
        t35276_ar = INST(PCons((l35274_a, l34341_A_), PCons((l35275_b, l34342_B_), PCons((l35271_c, l34343_C_), NIL))), l35267_lem)
    return (((t6613_g))(t35276_ar))(t35268_a)
end
    t35278_ar = t5809_g("(A==>C==>D) ==> (A/\\C==>A/\\D)")
    l35279_lem = ((t14044_g))(t35278_ar)
    l35277_MKIMPR_CONJ_CONTRA_CTXT = (t35280_a) -> begin
    @nospecialize t35280_a
        t35281_ar = concl(t35280_a)
        t35282_lv = ((t2143_g))(t35281_ar)
        l35283_a = getfield((t35282_lv), 1)
        l35284_cd = getfield((t35282_lv), 2)
        t35285_lv = ((t2143_g))(l35284_cd)
        l35286_c = getfield((t35285_lv), 1)
        l35287_d = getfield((t35285_lv), 2)
        t35288_ar = INST(PCons((l35283_a, l34341_A_), PCons((l35286_c, l34343_C_), PCons((l35287_d, l34344_D_), NIL))), l35279_lem)
    return (((t6613_g))(t35288_ar))(t35280_a)
end
    t35290_ar = t5809_g("(B==>A) /\\ (B==>D==>C) ==> (B/\\D==>A/\\C)")
    l35291_lem = ((t14044_g))(t35290_ar)
    l35289_MKIMP_CONJ_CO_CTXT = (t35292_a) -> begin
    @nospecialize t35292_a
        return (t35293_a) -> begin
    @nospecialize t35293_a
            t35294_ar = concl(t35292_a)
            t35295_lv = ((t2143_g))(t35294_ar)
            l35296_b = getfield((t35295_lv), 1)
            l35297_a = getfield((t35295_lv), 2)
            t35298_ar = concl(t35293_a)
            t35299_ar = ((t2143_g))(t35298_ar)
            t35300_ar = ml_snd(t35299_ar)
            t35301_lv = ((t2143_g))(t35300_ar)
            l35302_d = getfield((t35301_lv), 1)
            l35303_c = getfield((t35301_lv), 2)
            t35304_ar = (((t6508_g))(t35292_a))(t35293_a)
            t35305_ar = INST(PCons((l35297_a, l34341_A_), PCons((l35296_b, l34342_B_), PCons((l35303_c, l34343_C_), PCons((l35302_d, l34344_D_), NIL)))), l35291_lem)
    return (((t6613_g))(t35305_ar))(t35304_ar)
end
end
    t35307_ar = t5809_g("(B==>A) ==> (B/\\C==>A/\\C)")
    l35308_lem = ((t14044_g))(t35307_ar)
    l35306_MKIMPL_CONJ_CO_CTXT = (t35309_a) -> begin
    @nospecialize t35309_a
        t35310_ar = concl(t35309_a)
        t35311_lv = ((t2143_g))(t35310_ar)
        l35312_b = getfield((t35311_lv), 1)
        l35313_a = getfield((t35311_lv), 2)
    return (t35314_a) -> begin
    @nospecialize t35314_a
            t35315_ar = INST(PCons((l35313_a, l34341_A_), PCons((l35312_b, l34342_B_), PCons((t35314_a, l34343_C_), NIL))), l35308_lem)
    return (((t6613_g))(t35315_ar))(t35309_a)
end
end
    t35317_ar = t5809_g("(C==>B==>A) ==> (B/\\C==>A/\\C)")
    l35318_lem = ((t14044_g))(t35317_ar)
    l35316_MKIMPL_CONJ_CO2_CTXT = (t35319_a) -> begin
    @nospecialize t35319_a
        t35320_ar = concl(t35319_a)
        t35321_lv = ((t2143_g))(t35320_ar)
        l35322_c = getfield((t35321_lv), 1)
        l35323_ba = getfield((t35321_lv), 2)
        t35324_lv = ((t2143_g))(l35323_ba)
        l35325_b = getfield((t35324_lv), 1)
        l35326_a = getfield((t35324_lv), 2)
        t35327_ar = INST(PCons((l35326_a, l34341_A_), PCons((l35325_b, l34342_B_), PCons((l35322_c, l34343_C_), NIL))), l35318_lem)
    return (((t6613_g))(t35327_ar))(t35319_a)
end
    l35328_MKIMPR_CONJ_CO_CTXT = l35277_MKIMPR_CONJ_CONTRA_CTXT
    l35329_imp_conv_of_conv = (t35330_a) -> begin
    @nospecialize t35330_a
        return (t35331_a) -> begin
    @nospecialize t35331_a
            return (t35332_a) -> begin
    @nospecialize t35332_a
                t35333_ar = ((t35330_a))(t35332_a)
                t35334_lv = ((t6735_g))(t35333_ar)
                l35335_th1 = getfield((t35334_lv), 1)
                l35336_th2 = getfield((t35334_lv), 2)
                t35337_scrut = t35331_a
                t35338_m = nothing
                t35339_md = false
                if !t35339_md
                    if ((t35337_scrut) isa _C190)
                        t35338_m = l35336_th2
                        t35339_md = true
                    end
                end
                if !t35339_md
                    if ((t35337_scrut) isa _C192)
                        t35338_m = l35335_th1
                        t35339_md = true
                    end
                end
                if !t35339_md
                    throw(Match_failure("impconv.ml", 756, 4))
                end
    return t35338_m
end
end
end
    l35340_imp_conv_outcome = (t35341_a) -> begin
    @nospecialize t35341_a
        return (t35342_a) -> begin
    @nospecialize t35342_a
            t35343_ar = concl(t35341_a)
            t35344_lv = ((l34437_dest_binary_blind))(t35343_ar)
            l35345_t1 = getfield((t35344_lv), 1)
            l35346_t2 = getfield((t35344_lv), 2)
            t35347_scrut = t35342_a
            t35348_m = nothing
            t35349_md = false
            if !t35349_md
                if ((t35347_scrut) isa _C190)
                    t35348_m = l35345_t1
                    t35349_md = true
                end
            end
            if !t35349_md
                if ((t35347_scrut) isa _C192)
                    t35348_m = l35346_t2
                    t35349_md = true
                end
            end
            if !t35349_md
                throw(Match_failure("impconv.ml", 761, 2))
            end
    return t35348_m
end
end
    l35350_ALL_IMPCONV = (t35351_a) -> begin
    @nospecialize t35351_a
    return l34349_IMP_REFL
end
    l35352_NO_IMPCONV = (t35353_a) -> begin
    @nospecialize t35353_a
        return (t35354_a) -> begin
    @nospecialize t35354_a
    return ml_failwith("NO_IMPCONV")
end
end
    l35355_bind_impconv = (t35356_a) -> begin
    @nospecialize t35356_a
        return (t35357_a) -> begin
    @nospecialize t35357_a
            return (t35358_a) -> begin
    @nospecialize t35358_a
                t35359_ar = concl(t35358_a)
                t35360_lv = ((t2143_g))(t35359_ar)
                l35361_t1 = getfield((t35360_lv), 1)
                l35362_t2 = getfield((t35360_lv), 2)
                t35363_scrut = t35357_a
                t35364_m = nothing
                t35365_md = false
                if !t35365_md
                    if ((t35363_scrut) isa _C190)
                        t35366_ar = (((t35356_a))(t35357_a))(l35361_t1)
                        t35364_m = (((t6760_g))(t35366_ar))(t35358_a)
                        t35365_md = true
                    end
                end
                if !t35365_md
                    if ((t35363_scrut) isa _C192)
                        t35367_ar = (((t35356_a))(t35357_a))(l35362_t2)
                        t35364_m = (((t6760_g))(t35358_a))(t35367_ar)
                        t35365_md = true
                    end
                end
                if !t35365_md
                    throw(Match_failure("impconv.ml", 771, 2))
                end
    return t35364_m
end
end
end
    l35368_THEN_IMPCONV = (t35369_a) -> begin
    @nospecialize t35369_a
        return (t35370_a) -> begin
    @nospecialize t35370_a
            return (t35371_a) -> begin
    @nospecialize t35371_a
                return (t35372_a) -> begin
    @nospecialize t35372_a
                    t35373_ar = (((t35369_a))(t35371_a))(t35372_a)
    return ((((l35355_bind_impconv))(t35370_a))(t35371_a))(t35373_ar)
end
end
end
end
    l35374_MATCH_MP_IMPCONV = (t35375_a) -> begin
    @nospecialize t35375_a
        return (t35376_a) -> begin
    @nospecialize t35376_a
            t35377_m = nothing
            t35378_md = false
            if !t35378_md
                if ((t35376_a) isa _C190)
                    t35377_m = (((t8159_g))(rand))(t35375_a)
                    t35378_md = true
                end
            end
            if !t35378_md
                if ((t35376_a) isa _C192)
                    t35377_m = (((t8159_g))(t5817_g))(t35375_a)
                    t35378_md = true
                end
            end
            if !t35378_md
                throw(Match_failure("_none_", 1, -1))
            end
    return t35377_m
end
end
    l35379_IMPCONV_RULE = (t35380_a) -> begin
    @nospecialize t35380_a
        return (t35381_a) -> begin
    @nospecialize t35381_a
            l35382_t = concl(t35381_a)
            t35383_ar = (((t35380_a))(_Cs193))(l35382_t)
    return (((t8160_g))(t35383_ar))(t35381_a)
end
end
    l35384_IMPCONV_TAC = (t35385_a) -> begin
    @nospecialize t35385_a
        return (t35386_a) -> begin
    @nospecialize t35386_a
            l35388_g = t35386_a
            l35387_c = getfield((t35386_a), 2)
            t35389_ar = ((t8859_g))(t6480_g)
            t35390_ar = t8572_g(t35389_ar)
            t35391_ar = (((t35385_a))(_Cs191))(l35387_c)
            t35392_ar = t9360_g(t35391_ar)
    return ((((t8548_g))(t35392_ar))(t35390_ar))(l35388_g)
end
end
    l35393_apply = (t35394_a) -> begin
    @nospecialize t35394_a
        l35395_c = nothing
        if ((t35394_a) isa _C194)
            l35395_c = getfield((t35394_a), :f1)
        else
            throw(Match_failure("impconv.ml", 820, 34))
        end
    return l35395_c
end
    l35396_augment = (t35397_a) -> begin
    @nospecialize t35397_a
        l35398_a = nothing
        if ((t35397_a) isa _C194)
            l35398_a = getfield((t35397_a), :f2)
        else
            throw(Match_failure("impconv.ml", 823, 36))
        end
    return l35398_a
end
    l35399_diminish = (t35400_a) -> begin
    @nospecialize t35400_a
        l35401_d = nothing
        if ((t35400_a) isa _C194)
            l35401_d = getfield((t35400_a), :f3)
        else
            throw(Match_failure("impconv.ml", 824, 37))
        end
    return l35401_d
end
    l35402_apply_with_context = (t35403_a) -> begin
    @nospecialize t35403_a
        return (t35404_a) -> begin
    @nospecialize t35404_a
            return (t35405_a) -> begin
    @nospecialize t35405_a
                return (t35406_a) -> begin
    @nospecialize t35406_a
                    t35407_ar = ((l34570_strip_conj))(t35404_a)
                    t35408_ar = (((l35396_augment))(t35403_a))(t35407_ar)
                    t35409_ar = ((((l35393_apply))(t35408_ar))(t35405_a))(t35406_a)
    return (((t34381_cell[]))(t35404_a))(t35409_ar)
end
end
end
end
    l35410_imp_conv_of_ctx_imp_conv = l35393_apply
    t35411_cell = MLRef(nothing)
    t35411_cell[] = (t35412_a) -> begin
    @nospecialize t35412_a
        t35413_ar = ((l35399_diminish))(t35412_a)
        t35414_c = (((t301_g))(t35411_cell[]))(t35413_ar)
        t35415_ar = ((l35396_augment))(t35412_a)
        t35416_c = (((t301_g))(t35411_cell[]))(t35415_ar)
    return _C194((t35417_a) -> begin
    @nospecialize t35417_a
            return (t35418_a) -> begin
    @nospecialize t35418_a
                t35419_lv = ((t2140_g))(t35418_a)
                l35420_t1 = getfield((t35419_lv), 1)
                l35421_t2 = getfield((t35419_lv), 2)
                t35422_scrut = t35417_a
                t35423_m = nothing
                t35424_md = false
                if !t35424_md
                    if ((t35422_scrut) isa _C190)
                        t35425_tryr = nothing
                        try
                            l35427_th1 = ((((l35393_apply))(t35412_a))(_Cs191))(l35420_t1)
                            t35428_tryr = nothing
                            try
                                l35430_t1_ = (((l35340_imp_conv_outcome))(l35427_th1))(_Cs191)
                                t35431_ar = (((((l35402_apply_with_context))(t35412_a))(l35430_t1_))(_Cs191))(l35421_t2)
                                t35428_tryr = (((l35289_MKIMP_CONJ_CO_CTXT))(l35427_th1))(t35431_ar)
                            catch t35432_exn
                                if !(t35432_exn isa MLException); rethrow(); end
                                t35429_tryd = false
                                if !t35429_tryd
                                    if ((t35432_exn) isa HolError)
                                        t35428_tryr = (((l35306_MKIMPL_CONJ_CO_CTXT))(l35427_th1))(l35421_t2)
                                        t35429_tryd = true
                                    end
                                end
                                if !t35429_tryd; rethrow(); end
                            end
                            t35425_tryr = t35428_tryr
                        catch t35433_exn
                            if !(t35433_exn isa MLException); rethrow(); end
                            t35426_tryd = false
                            if !t35426_tryd
                                if ((t35433_exn) isa HolError)
                                    t35434_ar = (((((l35402_apply_with_context))(t35412_a))(l35420_t1))(_Cs191))(l35421_t2)
                                    t35425_tryr = ((l35328_MKIMPR_CONJ_CO_CTXT))(t35434_ar)
                                    t35426_tryd = true
                                end
                            end
                            if !t35426_tryd; rethrow(); end
                        end
                        t35423_m = t35425_tryr
                        t35424_md = true
                    end
                end
                if !t35424_md
                    if ((t35422_scrut) isa _C192)
                        t35435_tryr = nothing
                        try
                            t35437_ar = ((l34570_strip_conj))(l35421_t2)
                            l35438_t2s = (((l34557_remove))(t35437_ar))(l35420_t1)
                            t35439_ar = (((l35396_augment))(t35412_a))(l35438_t2s)
                            l35440_th1 = ((((l35393_apply))(t35439_ar))(_Cs193))(l35420_t1)
                            t35441_tryr = nothing
                            try
                                l35443_t1_ = (((l35340_imp_conv_outcome))(l35440_th1))(_Cs193)
                                l35444_t1s = ((l34570_strip_conj))(l35420_t1)
                                l35445_t1s_ = ((l34570_strip_conj))(l35443_t1_)
                                l35446_t1s__ = (((t34581_cell[]))(l35444_t1s))(l35445_t1s_)
                                t35447_ar = (((l35396_augment))(t35412_a))(l35446_t1s__)
                                l35448_th2 = ((((l35393_apply))(t35447_ar))(_Cs193))(l35421_t2)
                                t35449_ar = (((t34381_cell[]))(l35443_t1_))(l35448_th2)
                                l35450_th2_ = (((t34381_cell[]))(l35420_t1))(t35449_ar)
                                t35451_ar = (((t34381_cell[]))(l35421_t2))(l35440_th1)
                                t35441_tryr = (((l35248_MKIMP_CONJ_CONTRA_CTXT))(t35451_ar))(l35450_th2_)
                            catch t35452_exn
                                if !(t35452_exn isa MLException); rethrow(); end
                                t35442_tryd = false
                                if !t35442_tryd
                                    if ((t35452_exn) isa HolError)
                                        t35453_ar = (((t34381_cell[]))(l35421_t2))(l35440_th1)
                                        t35441_tryr = ((l35265_MKIMPL_CONJ_CONTRA_CTXT))(t35453_ar)
                                        t35442_tryd = true
                                    end
                                end
                                if !t35442_tryd; rethrow(); end
                            end
                            t35435_tryr = t35441_tryr
                        catch t35454_exn
                            if !(t35454_exn isa MLException); rethrow(); end
                            t35436_tryd = false
                            if !t35436_tryd
                                if ((t35454_exn) isa HolError)
                                    t35455_ar = (((((l35402_apply_with_context))(t35412_a))(l35420_t1))(_Cs193))(l35421_t2)
                                    t35435_tryr = ((l35277_MKIMPR_CONJ_CONTRA_CTXT))(t35455_ar)
                                    t35436_tryd = true
                                end
                            end
                            if !t35436_tryd; rethrow(); end
                        end
                        t35423_m = t35435_tryr
                        t35424_md = true
                    end
                end
                if !t35424_md
                    throw(Match_failure("impconv.ml", 846, 6))
                end
    return t35423_m
end
end, t35416_c, t35414_c)
end
    t35456_cell = MLRef(nothing)
    t35456_cell[] = (t35457_a) -> begin
    @nospecialize t35457_a
        t35458_ar = ((l35399_diminish))(t35457_a)
        t35459_c = (((t301_g))(t35456_cell[]))(t35458_ar)
        t35460_ar = ((l35396_augment))(t35457_a)
        t35461_c = (((t301_g))(t35456_cell[]))(t35460_ar)
    return _C194((t35462_a) -> begin
    @nospecialize t35462_a
            return (t35463_a) -> begin
    @nospecialize t35463_a
                t35464_lv = ((t2151_g))(t35463_a)
                l35465_t1 = getfield((t35464_lv), 1)
                l35466_t2 = getfield((t35464_lv), 2)
                t35467_tryr = nothing
                try
                    l35469_th1 = ((((l35393_apply))(t35457_a))(t35462_a))(l35465_t1)
                    t35470_tryr = nothing
                    try
                        t35472_ar = ((((l35393_apply))(t35457_a))(t35462_a))(l35466_t2)
                        t35470_tryr = (((l35018_MKIMP_DISJ))(l35469_th1))(t35472_ar)
                    catch t35473_exn
                        if !(t35473_exn isa MLException); rethrow(); end
                        t35471_tryd = false
                        if !t35471_tryd
                            if ((t35473_exn) isa HolError)
                                t35470_tryr = (((l35143_MKIMPL_DISJ))(l35469_th1))(l35466_t2)
                                t35471_tryd = true
                            end
                        end
                        if !t35471_tryd; rethrow(); end
                    end
                    t35467_tryr = t35470_tryr
                catch t35474_exn
                    if !(t35474_exn isa MLException); rethrow(); end
                    t35468_tryd = false
                    if !t35468_tryd
                        if ((t35474_exn) isa HolError)
                            t35475_ar = ((((l35393_apply))(t35457_a))(t35462_a))(l35466_t2)
                            t35467_tryr = (((l35166_MKIMPR_DISJ))(l35465_t1))(t35475_ar)
                            t35468_tryd = true
                        end
                    end
                    if !t35468_tryd; rethrow(); end
                end
    return t35467_tryr
end
end, t35461_c, t35459_c)
end
    t35476_cell = MLRef(nothing)
    t35476_cell[] = (t35477_a) -> begin
    @nospecialize t35477_a
        t35478_ar = ((l35399_diminish))(t35477_a)
        t35479_c = (((t301_g))(t35476_cell[]))(t35478_ar)
        t35480_ar = ((l35396_augment))(t35477_a)
        t35481_c = (((t301_g))(t35476_cell[]))(t35480_ar)
    return _C194((t35482_a) -> begin
    @nospecialize t35482_a
            return (t35483_a) -> begin
    @nospecialize t35483_a
                t35484_lv = ((t2143_g))(t35483_a)
                l35485_t1 = getfield((t35484_lv), 1)
                l35486_t2 = getfield((t35484_lv), 2)
                t35487_tryr = nothing
                try
                    l35489_v_ = ((l34999_neg))(t35482_a)
                    l35490_th1 = ((((l35393_apply))(t35477_a))(l35489_v_))(l35485_t1)
                    l35491_t1_ = (((l35340_imp_conv_outcome))(l35490_th1))(l35489_v_)
                    t35492_ar = ((l34570_strip_conj))(l35491_t1_)
                    t35493_ar = ((l34570_strip_conj))(l35485_t1)
                    l35494_t1s = (((t34581_cell[]))(t35493_ar))(t35492_ar)
                    l35495_c_ = (((l35396_augment))(t35477_a))(l35494_t1s)
                    t35496_scrut = t35482_a
                    t35497_m = nothing
                    t35498_md = false
                    if !t35498_md
                        if ((t35496_scrut) isa _C190)
                            t35497_m = l35219_MKIMP_IMP_CO_CTXT
                            t35498_md = true
                        end
                    end
                    if !t35498_md
                        if ((t35496_scrut) isa _C192)
                            t35497_m = l35202_MKIMP_IMP_CONTRA_CTXT
                            t35498_md = true
                        end
                    end
                    if !t35498_md
                        throw(Match_failure("impconv.ml", 916, 10))
                    end
                    l35499_mk = t35497_m
                    t35500_tryr = nothing
                    try
                        t35502_ar = ((((l35393_apply))(l35495_c_))(t35482_a))(l35486_t2)
                        t35503_ar = (((t34381_cell[]))(l35491_t1_))(t35502_ar)
                        t35504_ar = (((t34381_cell[]))(l35485_t1))(t35503_ar)
                        t35500_tryr = (((l35499_mk))(l35490_th1))(t35504_ar)
                    catch t35505_exn
                        if !(t35505_exn isa MLException); rethrow(); end
                        t35501_tryd = false
                        if !t35501_tryd
                            if ((t35505_exn) isa HolError)
                                t35500_tryr = (((l35144_MKIMPL_IMP))(l35490_th1))(l35486_t2)
                                t35501_tryd = true
                            end
                        end
                        if !t35501_tryd; rethrow(); end
                    end
                    t35487_tryr = t35500_tryr
                catch t35506_exn
                    if !(t35506_exn isa MLException); rethrow(); end
                    t35488_tryd = false
                    if !t35488_tryd
                        if ((t35506_exn) isa HolError)
                            t35507_ar = (((((l35402_apply_with_context))(t35477_a))(l35485_t1))(t35482_a))(l35486_t2)
                            t35487_tryr = ((l35236_MKIMPR_IMP_CTXT))(t35507_ar)
                            t35488_tryd = true
                        end
                    end
                    if !t35488_tryd; rethrow(); end
                end
    return t35487_tryr
end
end, t35481_c, t35479_c)
end
    t35508_cell = MLRef(nothing)
    t35508_cell[] = (t35509_a) -> begin
    @nospecialize t35509_a
        t35510_ar = ((l35399_diminish))(t35509_a)
        t35511_c = (((t301_g))(t35508_cell[]))(t35510_ar)
        t35512_ar = ((l35396_augment))(t35509_a)
        t35513_c = (((t301_g))(t35508_cell[]))(t35512_ar)
    return _C194((t35514_a) -> begin
    @nospecialize t35514_a
            return (t35515_a) -> begin
    @nospecialize t35515_a
                t35516_lv = t6439_g(t35515_a)
                l35517_t1 = getfield((t35516_lv), 1)
                l35518_t2 = getfield((t35516_lv), 2)
                t35519_scrut = t35514_a
                t35520_m = nothing
                t35521_md = false
                if !t35521_md
                    if ((t35519_scrut) isa _C190)
                        t35520_m = (l35077_MKIMP_CO_IFF, l35094_MKIMPL_CO_IFF, l35106_MKIMPR_CO_IFF)
                        t35521_md = true
                    end
                end
                if !t35521_md
                    if ((t35519_scrut) isa _C192)
                        t35520_m = (l35036_MKIMP_CONTRA_IFF, l35053_MKIMPL_CONTRA_IFF, l35065_MKIMPR_CONTRA_IFF)
                        t35521_md = true
                    end
                end
                if !t35521_md
                    throw(Match_failure("impconv.ml", 930, 8))
                end
                t35522_lv = t35520_m
                l35523_lr = getfield((t35522_lv), 1)
                l35524_l = getfield((t35522_lv), 2)
                l35525_r = getfield((t35522_lv), 3)
                t35526_tryr = nothing
                try
                    t35528_ar = ((t6612_g))((l35517_t1, l35518_t2))
                    l35529_th1 = ((((l35393_apply))(t35509_a))(t35514_a))(t35528_ar)
                    t35530_tryr = nothing
                    try
                        t35532_ar = ((t6612_g))((l35518_t2, l35517_t1))
                        l35533_th2 = ((((l35393_apply))(t35509_a))(t35514_a))(t35532_ar)
                        t35534_tryr = nothing
                        try
                            t35534_tryr = (((l35019_MKIMP_IFF))(l35529_th1))(l35533_th2)
                        catch t35536_exn
                            if !(t35536_exn isa MLException); rethrow(); end
                            t35535_tryd = false
                            if !t35535_tryd
                                if ((t35536_exn) isa HolError)
                                    t35534_tryr = (((l35523_lr))(l35529_th1))(l35533_th2)
                                    t35535_tryd = true
                                end
                            end
                            if !t35535_tryd; rethrow(); end
                        end
                        t35530_tryr = t35534_tryr
                    catch t35537_exn
                        if !(t35537_exn isa MLException); rethrow(); end
                        t35531_tryd = false
                        if !t35531_tryd
                            if ((t35537_exn) isa HolError)
                                t35530_tryr = ((l35524_l))(l35529_th1)
                                t35531_tryd = true
                            end
                        end
                        if !t35531_tryd; rethrow(); end
                    end
                    t35526_tryr = t35530_tryr
                catch t35538_exn
                    if !(t35538_exn isa MLException); rethrow(); end
                    t35527_tryd = false
                    if !t35527_tryd
                        if ((t35538_exn) isa HolError)
                            t35539_ar = ((t6612_g))((l35518_t2, l35517_t1))
                            t35540_ar = ((((l35393_apply))(t35509_a))(t35514_a))(t35539_ar)
                            t35526_tryr = ((l35525_r))(t35540_ar)
                            t35527_tryd = true
                        end
                    end
                    if !t35527_tryd; rethrow(); end
                end
    return t35526_tryr
end
end, t35513_c, t35511_c)
end
    t35541_cell = MLRef(nothing)
    t35541_cell[] = (t35542_a) -> begin
    @nospecialize t35542_a
        t35543_ar = ((l35399_diminish))(t35542_a)
        t35544_c = (((t301_g))(t35541_cell[]))(t35543_ar)
        t35545_ar = ((l35396_augment))(t35542_a)
        t35546_c = (((t301_g))(t35541_cell[]))(t35545_ar)
    return _C194((t35547_a) -> begin
    @nospecialize t35547_a
            return (t35548_a) -> begin
    @nospecialize t35548_a
                t35549_ar = t2161_g(t35548_a)
                t35550_ar = ((l34999_neg))(t35547_a)
                t35551_ar = ((((l35393_apply))(t35542_a))(t35550_ar))(t35549_ar)
    return ((l35168_MKIMP_NOT))(t35551_ar)
end
end, t35546_c, t35544_c)
end
    t35552_cell = MLRef(nothing)
    t35552_cell[] = (t35553_a) -> begin
    @nospecialize t35553_a
        return (t35554_a) -> begin
    @nospecialize t35554_a
            return (t35555_a) -> begin
    @nospecialize t35555_a
                t35556_ar = ((l35399_diminish))(t35555_a)
                t35557_ar = (((t35552_cell[]))(t35553_a))(t35554_a)
                t35558_c = (((t301_g))(t35557_ar))(t35556_ar)
                t35559_ar = ((l35396_augment))(t35555_a)
                t35560_ar = (((t35552_cell[]))(t35553_a))(t35554_a)
                t35561_c = (((t301_g))(t35560_ar))(t35559_ar)
    return _C194((t35562_a) -> begin
    @nospecialize t35562_a
                    return (t35563_a) -> begin
    @nospecialize t35563_a
                        t35564_lv = ((t35554_a))(t35563_a)
                        l35565_x = getfield((t35564_lv), 1)
                        l35566_b = getfield((t35564_lv), 2)
                        l35567_c_ = (((l35399_diminish))(t35555_a))(l35565_x)
                        t35568_ar = ((((l35393_apply))(l35567_c_))(t35562_a))(l35566_b)
    return (((t35553_a))(l35565_x))(t35568_ar)
end
end, t35561_c, t35558_c)
end
end
end
    l35569_FORALL_CTXIMPCONV = (((t35552_cell[]))(l35200_MKIMP_FORALL))(t2145_g)
    l35570_EXISTS_CTXIMPCONV = (((t35552_cell[]))(l35201_MKIMP_EXISTS))(t2148_g)
    t35571_cell = MLRef(nothing)
    l35572_iff_ty = t5802_g("bool->bool->bool")
    t35571_cell[] = (t35573_a) -> begin
    @nospecialize t35573_a
        t35574_ar = ((l35399_diminish))(t35573_a)
        t35575_c = (((t301_g))(t35571_cell[]))(t35574_ar)
        t35576_ar = ((l35396_augment))(t35573_a)
        t35577_c = (((t301_g))(t35571_cell[]))(t35576_ar)
    return _C194((t35578_a) -> begin
    @nospecialize t35578_a
            return (t35579_a) -> begin
    @nospecialize t35579_a
                t35580_ar = ((t1829_g))(t35579_a)
                t35581_ar = ml_fst(t35580_ar)
                t35582_lv = dest_const(t35581_ar)
                l35583_n = getfield((t35582_lv), 1)
                l35584_ty = getfield((t35582_lv), 2)
                t35585_scrut = l35583_n
                t35586_m = nothing
                t35587_md = false
                if !t35587_md
                    if (ml_equal((t35585_scrut), "==>"))
                        t35586_m = t35476_cell[]
                        t35587_md = true
                    end
                end
                if !t35587_md
                    if (ml_equal((t35585_scrut), "/\\"))
                        t35586_m = t35411_cell[]
                        t35587_md = true
                    end
                end
                if !t35587_md
                    if (ml_equal((t35585_scrut), "\\/"))
                        t35586_m = t35456_cell[]
                        t35587_md = true
                    end
                end
                if !t35587_md
                    if (ml_equal((t35585_scrut), "="))
                        if (ml_eq(l35584_ty, l35572_iff_ty))
                            t35586_m = t35508_cell[]
                            t35587_md = true
                        end
                    end
                end
                if !t35587_md
                    if (ml_equal((t35585_scrut), "!"))
                        t35586_m = l35569_FORALL_CTXIMPCONV
                        t35587_md = true
                    end
                end
                if !t35587_md
                    if (ml_equal((t35585_scrut), "?"))
                        t35586_m = l35570_EXISTS_CTXIMPCONV
                        t35587_md = true
                    end
                end
                if !t35587_md
                    if (ml_equal((t35585_scrut), "~"))
                        t35586_m = t35541_cell[]
                        t35587_md = true
                    end
                end
                if !t35587_md
                    t35586_m = ml_failwith("SUB_CTXIMPCONV")
                    t35587_md = true
                end
                if !t35587_md
                    throw(Match_failure("impconv.ml", 989, 9))
                end
                t35588_fn = t35586_m
                t35589_ar = ((t35588_fn))(t35573_a)
    return ((((l35393_apply))(t35589_ar))(t35578_a))(t35579_a)
end
end, t35577_c, t35575_c)
end
    l35590_bind_ctximpconv = (t35591_a) -> begin
    @nospecialize t35591_a
        return (t35592_a) -> begin
    @nospecialize t35592_a
            return (t35593_a) -> begin
    @nospecialize t35593_a
                t35594_ar = concl(t35593_a)
                t35595_lv = ((t2143_g))(t35594_ar)
                l35596_t1 = getfield((t35595_lv), 1)
                l35597_t2 = getfield((t35595_lv), 2)
                t35598_scrut = t35592_a
                t35599_m = nothing
                t35600_md = false
                if !t35600_md
                    if ((t35598_scrut) isa _C190)
                        t35601_ar = ((((l35393_apply))(t35591_a))(t35592_a))(l35596_t1)
                        t35599_m = (((t6760_g))(t35601_ar))(t35593_a)
                        t35600_md = true
                    end
                end
                if !t35600_md
                    if ((t35598_scrut) isa _C192)
                        t35602_ar = ((((l35393_apply))(t35591_a))(t35592_a))(l35597_t2)
                        t35599_m = (((t6760_g))(t35593_a))(t35602_ar)
                        t35600_md = true
                    end
                end
                if !t35600_md
                    throw(Match_failure("impconv.ml", 1007, 2))
                end
    return t35599_m
end
end
end
    t35603_cell = MLRef(nothing)
    t35603_cell[] = (t35604_a) -> begin
    @nospecialize t35604_a
        t35605_ar = ((l35399_diminish))(t35604_a)
        t35606_c = (((t301_g))(t35603_cell[]))(t35605_ar)
        t35607_ar = ((l35396_augment))(t35604_a)
        t35608_c = (((t301_g))(t35603_cell[]))(t35607_ar)
    return _C194((t35609_a) -> begin
    @nospecialize t35609_a
            return (t35610_a) -> begin
    @nospecialize t35610_a
    return ((((l35590_bind_ctximpconv))(t35604_a))(t35609_a))(t35610_a)
end
end, t35608_c, t35606_c)
end
    t35611_cell = MLRef(nothing)
    t35611_cell[] = (t35612_a) -> begin
    @nospecialize t35612_a
        return (t35613_a) -> begin
    @nospecialize t35613_a
    return _C194((t35614_a) -> begin
    @nospecialize t35614_a
                return (t35615_a) -> begin
    @nospecialize t35615_a
                    t35616_ar = ((((l35393_apply))(t35612_a))(t35614_a))(t35615_a)
    return ((((l35590_bind_ctximpconv))(t35613_a))(t35614_a))(t35616_ar)
end
end, (t35617_a) -> begin
    @nospecialize t35617_a
                t35618_ar = (((l35396_augment))(t35613_a))(t35617_a)
                t35619_ar = (((l35396_augment))(t35612_a))(t35617_a)
    return (((t35611_cell[]))(t35619_ar))(t35618_ar)
end, (t35620_a) -> begin
    @nospecialize t35620_a
                t35621_ar = (((l35399_diminish))(t35613_a))(t35620_a)
                t35622_ar = (((l35399_diminish))(t35612_a))(t35620_a)
    return (((t35611_cell[]))(t35622_ar))(t35621_ar)
end)
end
end
    t35623_cell = MLRef(nothing)
    t35623_cell[] = (t35624_a) -> begin
    @nospecialize t35624_a
        t35625_ar = ((l35399_diminish))(t35624_a)
        t35626_c = (((t301_g))(t35623_cell[]))(t35625_ar)
        t35627_ar = ((l35396_augment))(t35624_a)
        t35628_c = (((t301_g))(t35623_cell[]))(t35627_ar)
    return _C194((t35629_a) -> begin
    @nospecialize t35629_a
            return (t35630_a) -> begin
    @nospecialize t35630_a
                t35631_tryr = nothing
                try
                    t35631_tryr = ((((l35393_apply))(t35624_a))(t35629_a))(t35630_a)
                catch t35633_exn
                    if !(t35633_exn isa MLException); rethrow(); end
                    t35632_tryd = false
                    if !t35632_tryd
                        if ((t35633_exn) isa HolError)
                            t35631_tryr = (((l35350_ALL_IMPCONV))(t35629_a))(t35630_a)
                            t35632_tryd = true
                        elseif ((t35633_exn) isa _E1)
                            t35631_tryr = (((l35350_ALL_IMPCONV))(t35629_a))(t35630_a)
                            t35632_tryd = true
                        end
                    end
                    if !t35632_tryd; rethrow(); end
                end
    return t35631_tryr
end
end, t35628_c, t35626_c)
end
    t35634_cell = MLRef(nothing)
    t35634_cell[] = (t35635_a) -> begin
    @nospecialize t35635_a
        return (t35636_a) -> begin
    @nospecialize t35636_a
    return _C194((t35637_a) -> begin
    @nospecialize t35637_a
                return (t35638_a) -> begin
    @nospecialize t35638_a
                    t35639_tryr = nothing
                    try
                        t35639_tryr = ((((l35393_apply))(t35635_a))(t35637_a))(t35638_a)
                    catch t35641_exn
                        if !(t35641_exn isa MLException); rethrow(); end
                        t35640_tryd = false
                        if !t35640_tryd
                            if ((t35641_exn) isa HolError)
                                t35639_tryr = ((((l35393_apply))(t35636_a))(t35637_a))(t35638_a)
                                t35640_tryd = true
                            end
                        end
                        if !t35640_tryd; rethrow(); end
                    end
    return t35639_tryr
end
end, (t35642_a) -> begin
    @nospecialize t35642_a
                t35643_ar = (((l35396_augment))(t35636_a))(t35642_a)
                t35644_ar = (((l35396_augment))(t35635_a))(t35642_a)
    return (((t35634_cell[]))(t35644_ar))(t35643_ar)
end, (t35645_a) -> begin
    @nospecialize t35645_a
                t35646_ar = (((l35399_diminish))(t35636_a))(t35645_a)
                t35647_ar = (((l35399_diminish))(t35635_a))(t35645_a)
    return (((t35634_cell[]))(t35647_ar))(t35646_ar)
end)
end
end
    t35648_cell = MLRef(nothing)
    t35648_cell[] = (t35649_a) -> begin
    @nospecialize t35649_a
        t35650_ar = ((l35399_diminish))(t35649_a)
        t35651_c = (((t301_g))(t35648_cell[]))(t35650_ar)
        t35652_ar = ((l35396_augment))(t35649_a)
        t35653_c = (((t301_g))(t35648_cell[]))(t35652_ar)
    return _C194((t35654_a) -> begin
    @nospecialize t35654_a
            return (t35655_a) -> begin
    @nospecialize t35655_a
                l35656_th = ((((l35393_apply))(t35649_a))(t35654_a))(t35655_a)
                t35657_ar = concl(l35656_th)
                t35658_lv = ((t2143_g))(t35657_ar)
                l35659_l = getfield((t35658_lv), 1)
                l35660_r = getfield((t35658_lv), 2)
                t35661_ifr = nothing
                if (aconv(l35659_l, l35660_r))
                    t35661_ifr = ml_failwith("CHANGED_CTXIMPCONV")
                else
                    t35661_ifr = l35656_th
                end
    return t35661_ifr
end
end, t35653_c, t35651_c)
end
    t35662_cell = MLRef(nothing)
    t35662_cell[] = (t35663_a) -> begin
    @nospecialize t35663_a
        t35664_ar = ((l35399_diminish))(t35663_a)
        t35665_c = (((t301_g))(t35662_cell[]))(t35664_ar)
        t35666_ar = ((l35396_augment))(t35663_a)
        t35667_c = (((t301_g))(t35662_cell[]))(t35666_ar)
    return _C194((t35668_a) -> begin
    @nospecialize t35668_a
            return (t35669_a) -> begin
    @nospecialize t35669_a
                t35670_tryr = nothing
                try
                    t35670_tryr = ((((l35393_apply))(t35663_a))(t35668_a))(t35669_a)
                catch t35672_exn
                    if !(t35672_exn isa MLException); rethrow(); end
                    t35671_tryd = false
                    if !t35671_tryd
                        if ((t35672_exn) isa HolError)
                            t35670_tryr = ml_raise(_Es2)
                            t35671_tryd = true
                        end
                    end
                    if !t35671_tryd; rethrow(); end
                end
    return t35670_tryr
end
end, t35667_c, t35665_c)
end
    t35673_cell = MLRef(nothing)
    t35674_cell = MLRef(nothing)
    t35674_cell[] = (t35675_a) -> begin
    @nospecialize t35675_a
        return (t35676_a) -> begin
    @nospecialize t35676_a
            return (t35677_a) -> begin
    @nospecialize t35677_a
                t35678_scrut = t35676_a
                t35679_m = nothing
                t35680_md = false
                if !t35680_md
                    if ((t35678_scrut) isa PNil)
                        t35679_m = NIL
                        t35680_md = true
                    end
                end
                if !t35680_md
                    l35682_y = nothing
                    l35681_ys = nothing
                    if ((t35678_scrut) isa PCons)
                        l35682_y = getfield((t35678_scrut), :head)
                        l35681_ys = getfield((t35678_scrut), :tail)
                        t35683_c = ((((t35674_cell[]))(t35675_a))(l35681_ys))(t35677_a)
                        t35684_c = (((t35675_a))(l35682_y))(t35677_a)
                        t35679_m = PCons(t35684_c, t35683_c)
                        t35680_md = true
                    end
                end
                if !t35680_md
                    throw(Match_failure("impconv.ml", 1063, 4))
                end
    return t35679_m
end
end
end
    t35673_cell[] = (t35685_a) -> begin
    @nospecialize t35685_a
        t35686_ar = (((t35674_cell[]))(l35399_diminish))(t35685_a)
        t35687_c = (((t301_g))(t35673_cell[]))(t35686_ar)
        t35688_ar = (((t35674_cell[]))(l35396_augment))(t35685_a)
        t35689_c = (((t301_g))(t35673_cell[]))(t35688_ar)
    return _C194((t35690_a) -> begin
    @nospecialize t35690_a
            return (t35691_a) -> begin
    @nospecialize t35691_a
                t35692_cell = MLRef(nothing)
                t35692_cell[] = (t35693_a) -> begin
    @nospecialize t35693_a
                    return (t35694_a) -> begin
    @nospecialize t35694_a
                        return (t35695_a) -> begin
    @nospecialize t35695_a
                            t35696_m = nothing
                            t35697_md = false
                            if !t35697_md
                                if ((t35695_a) isa PNil)
                                    if (t35693_a)
                                        t35696_m = ((((t35692_cell[]))(false))(t35694_a))(t35685_a)
                                        t35697_md = true
                                    end
                                end
                            end
                            if !t35697_md
                                if ((t35695_a) isa PNil)
                                    t35696_m = t35694_a
                                    t35697_md = true
                                end
                            end
                            if !t35697_md
                                l35699_c = nothing
                                l35698_cs_ = nothing
                                if ((t35695_a) isa PCons)
                                    l35699_c = getfield((t35695_a), :head)
                                    l35698_cs_ = getfield((t35695_a), :tail)
                                    t35700_tryr = nothing
                                    try
                                        l35702_acc_ = ((((l35590_bind_ctximpconv))(l35699_c))(t35690_a))(t35694_a)
                                        t35700_tryr = ((((t35692_cell[]))(true))(l35702_acc_))(l35698_cs_)
                                    catch t35703_exn
                                        if !(t35703_exn isa MLException); rethrow(); end
                                        t35701_tryd = false
                                        if !t35701_tryd
                                            if ((t35703_exn) isa _E1)
                                                t35700_tryr = ((((t35692_cell[]))(t35693_a))(t35694_a))(l35698_cs_)
                                                t35701_tryd = true
                                            end
                                        end
                                        if !t35701_tryd; rethrow(); end
                                    end
                                    t35696_m = t35700_tryr
                                    t35697_md = true
                                end
                            end
                            if !t35697_md
                                throw(Match_failure("_none_", 1, -1))
                            end
    return t35696_m
end
end
end
                t35704_ar = ((l34349_IMP_REFL))(t35691_a)
    return ((((t35692_cell[]))(false))(t35704_ar))(t35685_a)
end
end, t35689_c, t35687_c)
end
    l35719_bind = (t35706_a) -> begin
    @nospecialize t35706_a
        return (t35707_a) -> begin
    @nospecialize t35707_a
            return (t35708_a) -> begin
    @nospecialize t35708_a
                return (t35709_a) -> begin
    @nospecialize t35709_a
                    t35710_ar = concl(t35709_a)
                    t35711_lv = ((t2143_g))(t35710_ar)
                    l35712_t1 = getfield((t35711_lv), 1)
                    l35713_t2 = getfield((t35711_lv), 2)
                    t35714_scrut = t35708_a
                    t35715_m = nothing
                    t35716_md = false
                    if !t35716_md
                        if ((t35714_scrut) isa _C190)
                            t35717_ar = (((((l35393_apply))(t35706_a))(t35707_a))(t35708_a))(l35712_t1)
                            t35715_m = (((t6760_g))(t35717_ar))(t35709_a)
                            t35716_md = true
                        end
                    end
                    if !t35716_md
                        if ((t35714_scrut) isa _C192)
                            t35718_ar = (((((l35393_apply))(t35706_a))(t35707_a))(t35708_a))(l35713_t2)
                            t35715_m = (((t6760_g))(t35709_a))(t35718_ar)
                            t35716_md = true
                        end
                    end
                    if !t35716_md
                        throw(Match_failure("impconv.ml", 1089, 4))
                    end
    return t35715_m
end
end
end
end
    t35720_cell = MLRef(nothing)
    t35720_cell[] = (t35721_a) -> begin
    @nospecialize t35721_a
        t35722_ar = ((l35399_diminish))(t35721_a)
        t35723_c = (((t301_g))(t35720_cell[]))(t35722_ar)
        t35724_ar = ((l35396_augment))(t35721_a)
        t35725_c = (((t301_g))(t35720_cell[]))(t35724_ar)
    return _C194((t35726_a) -> begin
    @nospecialize t35726_a
            return (t35727_a) -> begin
    @nospecialize t35727_a
                t35728_tryr = nothing
                try
                    t35730_ar = ((t35720_cell[]))(t35721_a)
                    t35731_ar = ((t35571_cell[]))(t35730_ar)
                    l35732_th1 = ((((l35393_apply))(t35731_ar))(t35726_a))(t35727_a)
                    t35733_tryr = nothing
                    try
                        t35733_tryr = (((((l35719_bind))(t35721_a))(_Cs198))(t35726_a))(l35732_th1)
                    catch t35735_exn
                        if !(t35735_exn isa MLException); rethrow(); end
                        t35734_tryd = false
                        if !t35734_tryd
                            if ((t35735_exn) isa HolError)
                                t35733_tryr = l35732_th1
                                t35734_tryd = true
                            end
                        end
                        if !t35734_tryd; rethrow(); end
                    end
                    t35728_tryr = t35733_tryr
                catch t35736_exn
                    if !(t35736_exn isa MLException); rethrow(); end
                    t35729_tryd = false
                    if !t35729_tryd
                        if (((t35736_exn) isa HolError) && (ml_equal((getfield((t35736_exn), :message)), "SUB_CTXIMPCONV")))
                            l35737_th1 = (((((l35393_apply))(t35721_a))(_Cs196))(t35726_a))(t35727_a)
                            t35738_tryr = nothing
                            try
                                t35740_ar = ((t35720_cell[]))(t35721_a)
                                t35738_tryr = ((((l35590_bind_ctximpconv))(t35740_ar))(t35726_a))(l35737_th1)
                            catch t35741_exn
                                if !(t35741_exn isa MLException); rethrow(); end
                                t35739_tryd = false
                                if !t35739_tryd
                                    if ((t35741_exn) isa HolError)
                                        t35738_tryr = l35737_th1
                                        t35739_tryd = true
                                    end
                                end
                                if !t35739_tryd; rethrow(); end
                            end
                            t35728_tryr = t35738_tryr
                            t35729_tryd = true
                        end
                    end
                    if !t35729_tryd
                        if ((t35736_exn) isa HolError)
                            t35728_tryr = (((((l35393_apply))(t35721_a))(_Cs198))(t35726_a))(t35727_a)
                            t35729_tryd = true
                        end
                    end
                    if !t35729_tryd; rethrow(); end
                end
    return t35728_tryr
end
end, t35725_c, t35723_c)
end
    l35705_DEPTH_CTXIMPCONV = (((t301_g))(t35662_cell[]))(t35720_cell[])
    t35743_cell = MLRef(nothing)
    t35743_cell[] = (t35744_a) -> begin
    @nospecialize t35744_a
        t35745_ar = ((l35399_diminish))(t35744_a)
        t35746_c = (((t301_g))(t35743_cell[]))(t35745_ar)
        t35747_ar = ((l35396_augment))(t35744_a)
        t35748_c = (((t301_g))(t35743_cell[]))(t35747_ar)
    return _C194((t35749_a) -> begin
    @nospecialize t35749_a
            return (t35750_a) -> begin
    @nospecialize t35750_a
                t35751_tryr = nothing
                try
                    l35753_th = ((((l35393_apply))(t35744_a))(t35749_a))(t35750_a)
                    t35754_tryr = nothing
                    try
                        t35756_ar = ((t35743_cell[]))(t35744_a)
                        t35754_tryr = ((((l35590_bind_ctximpconv))(t35756_ar))(t35749_a))(l35753_th)
                    catch t35757_exn
                        if !(t35757_exn isa MLException); rethrow(); end
                        t35755_tryd = false
                        if !t35755_tryd
                            if ((t35757_exn) isa HolError)
                                t35754_tryr = l35753_th
                                t35755_tryd = true
                            end
                        end
                        if !t35755_tryd; rethrow(); end
                    end
                    t35751_tryr = t35754_tryr
                catch t35758_exn
                    if !(t35758_exn isa MLException); rethrow(); end
                    t35752_tryd = false
                    if !t35752_tryd
                        if ((t35758_exn) isa HolError)
                            t35759_ar = ((t35743_cell[]))(t35744_a)
                            t35760_ar = ((t35571_cell[]))(t35759_ar)
                            t35751_tryr = ((((l35393_apply))(t35760_ar))(t35749_a))(t35750_a)
                            t35752_tryd = true
                        end
                    end
                    if !t35752_tryd; rethrow(); end
                end
    return t35751_tryr
end
end, t35748_c, t35746_c)
end
    l35742_TOP_DEPTH_CTXIMPCONV = (((t301_g))(t35662_cell[]))(t35743_cell[])
    t35762_cell = MLRef(nothing)
    t35762_cell[] = (t35763_a) -> begin
    @nospecialize t35763_a
        t35764_ar = ((l35399_diminish))(t35763_a)
        t35765_c = (((t301_g))(t35762_cell[]))(t35764_ar)
        t35766_ar = ((l35396_augment))(t35763_a)
        t35767_c = (((t301_g))(t35762_cell[]))(t35766_ar)
    return _C194((t35768_a) -> begin
    @nospecialize t35768_a
            return (t35769_a) -> begin
    @nospecialize t35769_a
                t35770_tryr = nothing
                try
                    t35772_ar = ((t35762_cell[]))(t35763_a)
                    t35773_ar = ((t35571_cell[]))(t35772_ar)
                    t35770_tryr = ((((l35393_apply))(t35773_ar))(t35768_a))(t35769_a)
                catch t35774_exn
                    if !(t35774_exn isa MLException); rethrow(); end
                    t35771_tryd = false
                    if !t35771_tryd
                        if (((t35774_exn) isa HolError) && (ml_equal((getfield((t35774_exn), :message)), "SUB_CTXIMPCONV")))
                            t35770_tryr = (((((l35393_apply))(t35763_a))(_Cs196))(t35768_a))(t35769_a)
                            t35771_tryd = true
                        end
                    end
                    if !t35771_tryd
                        if ((t35774_exn) isa HolError)
                            t35770_tryr = (((((l35393_apply))(t35763_a))(_Cs198))(t35768_a))(t35769_a)
                            t35771_tryd = true
                        end
                    end
                    if !t35771_tryd; rethrow(); end
                end
    return t35770_tryr
end
end, t35767_c, t35765_c)
end
    l35761_ONCE_DEPTH_CTXIMPCONV = (((t301_g))(t35662_cell[]))(t35762_cell[])
    l35775_CTXIMPCONV_RULE = (t35776_a) -> begin
    @nospecialize t35776_a
        return (t35777_a) -> begin
    @nospecialize t35777_a
            t35778_ar = concl(t35777_a)
            t35779_ar = ((((l35393_apply))(t35776_a))(_Cs193))(t35778_ar)
    return (((t8160_g))(t35779_ar))(t35777_a)
end
end
    l35780_CTXIMPCONV_TAC = (t35781_a) -> begin
    @nospecialize t35781_a
    return (t35782_a) -> begin
    @nospecialize t35782_a
            l35785_g = t35782_a
            l35783_asms = getfield((t35782_a), 1)
            l35784_c = getfield((t35782_a), 2)
            t35786_ar = (((t301_g))(concl))(ml_snd)
            t35787_ar = (((t339_g))(t35786_ar))(l35783_asms)
            l35788_cnv_ = (((l35396_augment))(t35781_a))(t35787_ar)
            t35789_ar = ((t8859_g))(t6480_g)
            t35790_ar = t8572_g(t35789_ar)
            t35791_ar = ((((l35393_apply))(l35788_cnv_))(_Cs191))(l35784_c)
            t35792_ar = t9360_g(t35791_ar)
    return ((((t8548_g))(t35792_ar))(t35790_ar))(l35785_g)
end
end
    l35793_indep_vars = (t35794_a) -> begin
    @nospecialize t35794_a
        t35795_ar = ((t6839_g))(t35794_a)
        t35796_lv = dest_thm(t35795_ar)
        l35797_hs = getfield((t35796_lv), 1)
        l35798_c = getfield((t35796_lv), 2)
        t35799_lv = ((t2143_g))(l35798_c)
        l35800_p = getfield((t35799_lv), 1)
        l35801_c = getfield((t35799_lv), 2)
        t35802_ar = ((t5819_g))(l35801_c)
        t35803_ar = frees(t35802_ar)
        t35804_ar = frees(l35800_p)
        l35805_all_vars = t783_g(t35804_ar, t35803_ar)
        t35806_ar = freesl(l35797_hs)
        t35807_ar = ((t5818_g))(l35801_c)
        t35808_ar = frees(t35807_ar)
        l35809_dep_vars = t783_g(t35808_ar, t35806_ar)
    return t796_g(l35805_all_vars, l35809_dep_vars)
end
    l35810_GEN_IMPREWR_CONV = (t35811_a) -> begin
    @nospecialize t35811_a
        t35812_ar = (((t301_g))(t5818_g))(ml_snd)
        t35813_ar = (((t301_g))(t35812_ar))(t2146_g)
        t35814_ar = (((t301_g))(t35813_ar))(ml_snd)
        l35815_sel = (((t301_g))(t35814_ar))(t2143_g)
        l35816_pmatch = ((l34876_GEN_PART_MATCH_ALL))(l35815_sel)
    return (t35817_a) -> begin
    @nospecialize t35817_a
            l35818_pmatch_ = ((l35816_pmatch))(t35817_a)
    return (t35819_a) -> begin
    @nospecialize t35819_a
                l35820_th_ = ((l35818_pmatch_))(t35819_a)
                t35821_ar = ((l35793_indep_vars))(l35820_th_)
                t35822_ar = (((t6920_g))(t35821_ar))(l35820_th_)
    return (((l34363_VARIANT_RULE))(t35811_a))(t35822_ar)
end
end
end
    l35823_IMPREWR_CONV = (t35824_a) -> begin
    @nospecialize t35824_a
        return (t35825_a) -> begin
    @nospecialize t35825_a
            l35828_f = (t35826_a) -> begin
    @nospecialize t35826_a
                t35827_ar = ((((l35810_GEN_IMPREWR_CONV))(t35824_a))(t35825_a))(t35826_a)
    return ((l34412_SPEC_VARS))(t35827_ar)
end
    return (t35829_a) -> begin
    @nospecialize t35829_a
                t35830_lv = ((l35828_f))(t35829_a)
                l35831_vs = getfield((t35830_lv), 1)
                l35832_uh = getfield((t35830_lv), 2)
                t35833_ar = concl(l35832_uh)
                t35834_ar = ((t2143_g))(t35833_ar)
                l35835_u = ml_fst(t35834_ar)
                t35836_tp = ((l34542_of_list))(l35831_vs)
                t35837_tp = t6678_g(l35832_uh)
    return (t35837_tp, Some(l35835_u), t35836_tp)
end
end
end
    l35838_REWR_ANNOTCONV = (t35839_a) -> begin
    @nospecialize t35839_a
        return (t35840_a) -> begin
    @nospecialize t35840_a
            return (t35841_a) -> begin
    @nospecialize t35841_a
                l35842_th_ = ((((t8158_g))(t5818_g))(t35840_a))(t35841_a)
                t35843_ar = concl(l35842_th_)
                t35844_lv = ((l34437_dest_binary_blind))(t35843_ar)
                l35845_t_ = getfield((t35844_lv), 2)
                l35846_new_vars = ((l34645_frees))(l35845_t_)
                t35847_ar = hyp(l35842_th_)
                t35848_ar = ((l34642_freesl))(t35847_ar)
                t35849_ar = ((l34645_frees))(t35841_a)
                l35850_old_vars = (((t34581_cell[]))(t35849_ar))(t35848_ar)
                t35851_tp = (((l34610_subtract))(l35846_new_vars))(l35850_old_vars)
    return (l35842_th_, nothing, t35851_tp)
end
end
end
    l35852_ORDER_ANNOTCONV = (t35853_a) -> begin
    @nospecialize t35853_a
        return (t35854_a) -> begin
    @nospecialize t35854_a
            t35855_lv = ((t35853_a))(t35854_a)
            l35857_res = t35855_lv
            l35856_th = getfield((t35855_lv), 1)
            t35858_ar = concl(l35856_th)
            t35859_lv = ((l34437_dest_binary_blind))(t35858_ar)
            l35860_l = getfield((t35859_lv), 1)
            l35861_r = getfield((t35859_lv), 2)
            t35862_ifr = nothing
            if ((((t10256_g))(l35860_l))(l35861_r))
                t35862_ifr = l35857_res
            else
                t35862_ifr = ml_failwith("ORDER_ANNOTCONV")
            end
    return t35862_ifr
end
end
    l35863_pat_cnv_of_thm = (t35864_a) -> begin
    @nospecialize t35864_a
        l35865_th = ((t6839_g))(t35864_a)
        t35866_ar = hyp(l35865_th)
        l35867_lconsts = freesl(t35866_ar)
        l35868_c = concl(l35865_th)
        t35869_scrut = l35868_c
        t35870_m = nothing
        t35871_md = false
        if !t35871_md
            l35874_t = nothing
            l35872_l = nothing
            l35873_r = nothing
            if (((t35869_scrut) isa Application) && (((getfield((t35869_scrut), :fn)) isa Application) && (((getfield((getfield((t35869_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t35869_scrut), :fn)), :fn)), :name)), "=")))))
                l35874_t = t35869_scrut
                l35872_l = getfield((getfield((t35869_scrut), :fn)), :arg)
                l35873_r = getfield((t35869_scrut), :arg)
                t35875_ar = ((t7544_g))(l35867_lconsts)
                t35876_ar = (((t301_g))(t416_g))(t35875_ar)
                l35877_matches = ((t289_g))(t35876_ar)
                t35878_bl = t2027_g(l35872_l, l35873_r)
                t35879_br = true
                if !(t35878_bl)
                    t35880_bl = (((l35877_matches))(l35872_l))(l35873_r)
                    t35881_br = false
                    if t35880_bl
                        t35881_br = (((l35877_matches))(l35873_r))(l35872_l)
                    end
                    t35879_br = t35881_br
                end
                t35882_ifr = nothing
                if (t35879_br)
                    t35883_ar = (((l34419_MAP_FORALL_BODY))(t6490_g))(l35865_th)
                    t35884_tp = (((t289_g))(l35838_REWR_ANNOTCONV))(t35883_ar)
                    t35882_ifr = (l35874_t, t35884_tp)
                else
                    t35885_tp = (((t289_g))(l35838_REWR_ANNOTCONV))(l35865_th)
                    t35882_ifr = (l35872_l, t35885_tp)
                end
                t35870_m = t35882_ifr
                t35871_md = true
            end
        end
        if !t35871_md
            l35888_t = nothing
            l35886_p = nothing
            l35887_c = nothing
            if (((t35869_scrut) isa Application) && (((getfield((t35869_scrut), :fn)) isa Application) && (((getfield((getfield((t35869_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t35869_scrut), :fn)), :fn)), :name)), "==>")))))
                l35888_t = t35869_scrut
                l35886_p = getfield((getfield((t35869_scrut), :fn)), :arg)
                l35887_c = getfield((t35869_scrut), :arg)
                t35889_ar = ((l34808_fo_term_match))(l35867_lconsts)
                t35890_ar = (((t301_g))(t416_g))(t35889_ar)
                l35891_matches = ((t289_g))(t35890_ar)
                l35894_imprewr_concl = (t35892_a) -> begin
    @nospecialize t35892_a
                    t35893_ar = (((l34421_GEN_MAP_CONCLUSION))(t35892_a))(l35865_th)
    return (((t289_g))(l35823_IMPREWR_CONV))(t35893_ar)
end
                t35895_scrut = l35887_c
                t35896_m = nothing
                t35897_md = false
                if !t35897_md
                    l35898_l = nothing
                    l35899_r = nothing
                    if (((t35895_scrut) isa Application) && (((getfield((t35895_scrut), :fn)) isa Application) && (((getfield((getfield((t35895_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t35895_scrut), :fn)), :fn)), :name)), "=")))))
                        l35898_l = getfield((getfield((t35895_scrut), :fn)), :arg)
                        l35899_r = getfield((t35895_scrut), :arg)
                        t35900_bl = t2027_g(l35898_l, l35899_r)
                        t35901_br = true
                        if !(t35900_bl)
                            t35902_bl = (((l35891_matches))(l35898_l))(l35899_r)
                            t35903_br = false
                            if t35902_bl
                                t35903_br = (((l35891_matches))(l35899_r))(l35898_l)
                            end
                            t35904_bl = t35903_br
                            t35905_br = true
                            if !(t35904_bl)
                                t35905_br = is_var(l35898_l)
                            end
                            t35901_br = t35905_br
                        end
                        t35906_ifr = nothing
                        if (t35901_br)
                            t35907_ifr = nothing
                            if ((((l35891_matches))(l35886_p))(l35887_c))
                                t35908_ar = ((t6490_g))(l35865_th)
                                t35909_tp = (((t289_g))(l35838_REWR_ANNOTCONV))(t35908_ar)
                                t35907_ifr = (l35888_t, t35909_tp)
                            else
                                t35910_tp = ((l35894_imprewr_concl))(t6490_g)
                                t35907_ifr = (l35887_c, t35910_tp)
                            end
                            t35906_ifr = t35907_ifr
                        else
                            t35911_tp = (((t289_g))(l35823_IMPREWR_CONV))(l35865_th)
                            t35906_ifr = (l35898_l, t35911_tp)
                        end
                        t35896_m = t35906_ifr
                        t35897_md = true
                    end
                end
                if !t35897_md
                    l35912_l = nothing
                    if (((t35895_scrut) isa Application) && (((getfield((t35895_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t35895_scrut), :fn)), :name)), "~"))))
                        l35912_l = getfield((t35895_scrut), :arg)
                        t35913_tp = ((l35894_imprewr_concl))(t7204_g)
                        t35896_m = (l35912_l, t35913_tp)
                        t35897_md = true
                    end
                end
                if !t35897_md
                    l35914_l = t35895_scrut
                    t35915_tp = ((l35894_imprewr_concl))(t6490_g)
                    t35896_m = (l35914_l, t35915_tp)
                    t35897_md = true
                end
                if !t35897_md
                    throw(Match_failure("impconv.ml", 1241, 6))
                end
                t35870_m = t35896_m
                t35871_md = true
            end
        end
        if !t35871_md
            l35916_l = nothing
            if (((t35869_scrut) isa Application) && (((getfield((t35869_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t35869_scrut), :fn)), :name)), "~"))))
                l35916_l = getfield((t35869_scrut), :arg)
                t35917_ar = ((t7204_g))(l35865_th)
                t35918_tp = (((t289_g))(l35838_REWR_ANNOTCONV))(t35917_ar)
                t35870_m = (l35916_l, t35918_tp)
                t35871_md = true
            end
        end
        if !t35871_md
            l35919_bool_ty = nothing
            if (((t35869_scrut) isa Constant) && (ml_equal((getfield((t35869_scrut), :name)), "T")))
                l35919_bool_ty = getfield((t35869_scrut), :ty)
                t35870_m = ml_failwith("pat_cnv_of_thm")
                t35871_md = true
            end
        end
        if !t35871_md
            l35920_l = t35869_scrut
            t35921_ar = ((t6490_g))(l35865_th)
            t35922_tp = (((t289_g))(l35838_REWR_ANNOTCONV))(t35921_ar)
            t35870_m = (l35920_l, t35922_tp)
            t35871_md = true
        end
        if !t35871_md
            throw(Match_failure("impconv.ml", 1232, 2))
        end
    return t35870_m
end
    l35923_impconv_net_of_thm = (t35924_a) -> begin
    @nospecialize t35924_a
        t35925_tryr = nothing
        try
            t35927_lv = ((l35863_pat_cnv_of_thm))(t35924_a)
            l35928_p = getfield((t35927_lv), 1)
            l35929_c = getfield((t35927_lv), 2)
            t35930_ar = hyp(t35924_a)
            l35931_vs = ((l34642_freesl))(t35930_ar)
            t35925_tryr = (((l34878_enter))(l35931_vs))((l35928_p, (l35929_c, l35931_vs, t35924_a)))
        catch t35932_exn
            if !(t35932_exn isa MLException); rethrow(); end
            t35926_tryd = false
            if !t35926_tryd
                if ((t35932_exn) isa HolError)
                    t35925_tryr = l34272_I
                    t35926_tryd = true
                end
            end
            if !t35926_tryd; rethrow(); end
        end
    return t35925_tryr
end
    l35933_patterns_of_thm = (((t301_g))(ml_fst))(l35863_pat_cnv_of_thm)
    l35934_REWRITES_IMPCONV = (t35935_a) -> begin
    @nospecialize t35935_a
        return (t35936_a) -> begin
    @nospecialize t35936_a
            return (t35937_a) -> begin
    @nospecialize t35937_a
                t35938_ar = (((l34929_lookup))(t35937_a))(t35935_a)
    return t695_g((t35939_a) -> begin
    @nospecialize t35939_a
                    l35940_c = getfield((t35939_a), 1)
    return (((l35940_c))(t35936_a))(t35937_a)
end, t35938_ar)
end
end
end
    t35942_ar = ((t10394_g))(false)
    l35941_extra_basic_rewrites = t450_g(t35942_ar, PCons(t13844_g, PCons(t13766_g, NIL)), NIL)
    t35944_cell = MLRef(nothing)
    t35944_cell[] = (t35945_a) -> begin
    @nospecialize t35945_a
        return (t35946_a) -> begin
    @nospecialize t35946_a
            return (t35947_a) -> begin
    @nospecialize t35947_a
                t35948_cell = MLRef(nothing)
                t35949_cell = MLRef(nothing)
                t35950_cell = MLRef(nothing)
                t35948_cell[] = (t35951_a) -> begin
    @nospecialize t35951_a
                    return (t35952_a) -> begin
    @nospecialize t35952_a
                        return (t35953_a) -> begin
    @nospecialize t35953_a
                            return (t35954_a) -> begin
    @nospecialize t35954_a
                                t35955_scrut = (((t35951_a))(t35953_a))(t35954_a)
                                t35956_m = nothing
                                t35957_md = false
                                if !t35957_md
                                    l35958_c1t = nothing
                                    if ((getfield((t35955_scrut), 2)) isa Some)
                                        l35958_c1t = t35955_scrut
                                        t35956_m = l35958_c1t
                                        t35957_md = true
                                    end
                                end
                                if !t35957_md
                                    l35961_c1t = nothing
                                    l35959_th1 = nothing
                                    l35960_vs1 = nothing
                                    if ((getfield((t35955_scrut), 2)) === nothing)
                                        l35961_c1t = t35955_scrut
                                        l35959_th1 = getfield((t35955_scrut), 1)
                                        l35960_vs1 = getfield((t35955_scrut), 3)
                                        t35962_tryr = nothing
                                        try
                                            t35964_ar = concl(l35959_th1)
                                            t35965_ar = rand(t35964_ar)
                                            t35966_ar = (((t34581_cell[]))(l35960_vs1))(t35953_a)
                                            t35967_lv = (((t35952_a))(t35966_ar))(t35965_ar)
                                            l35968_th2 = getfield((t35967_lv), 1)
                                            l35969_ho2 = getfield((t35967_lv), 2)
                                            l35970_vs2 = getfield((t35967_lv), 3)
                                            t35971_tp = (((t34581_cell[]))(l35960_vs1))(l35970_vs2)
                                            t35972_tp = TRANS(l35959_th1, l35968_th2)
                                            t35962_tryr = (t35972_tp, l35969_ho2, t35971_tp)
                                        catch t35973_exn
                                            if !(t35973_exn isa MLException); rethrow(); end
                                            t35963_tryd = false
                                            if !t35963_tryd
                                                if ((t35973_exn) isa HolError)
                                                    t35962_tryr = l35961_c1t
                                                    t35963_tryd = true
                                                end
                                            end
                                            if !t35963_tryd; rethrow(); end
                                        end
                                        t35956_m = t35962_tryr
                                        t35957_md = true
                                    end
                                end
                                if !t35957_md
                                    throw(Match_failure("impconv.ml", 1277, 6))
                                end
    return t35956_m
end
end
end
end
                t35949_cell[] = (t35974_a) -> begin
    @nospecialize t35974_a
                    return (t35975_a) -> begin
    @nospecialize t35975_a
                        return (t35976_a) -> begin
    @nospecialize t35976_a
                            return (t35977_a) -> begin
    @nospecialize t35977_a
                                t35978_tryr = nothing
                                try
                                    t35978_tryr = (((((t35948_cell[]))(t35974_a))(t35975_a))(t35976_a))(t35977_a)
                                catch t35980_exn
                                    if !(t35980_exn isa MLException); rethrow(); end
                                    t35979_tryd = false
                                    if !t35979_tryd
                                        if ((t35980_exn) isa HolError)
                                            t35978_tryr = (((t35975_a))(t35976_a))(t35977_a)
                                            t35979_tryd = true
                                        end
                                    end
                                    if !t35979_tryd; rethrow(); end
                                end
    return t35978_tryr
end
end
end
end
                t35950_cell[] = (t35981_a) -> begin
    @nospecialize t35981_a
                    return (t35982_a) -> begin
    @nospecialize t35982_a
                        return (t35983_a) -> begin
    @nospecialize t35983_a
                            return (t35984_a) -> begin
    @nospecialize t35984_a
                                t35985_tryr = nothing
                                try
                                    t35987_scrut = (((t35981_a))(t35982_a))(t35983_a)
                                    t35988_m = nothing
                                    t35989_md = false
                                    if !t35989_md
                                        l35990_th = nothing
                                        l35991_ho = nothing
                                        l35992_vs = nothing
                                        if ((getfield((t35987_scrut), 2)) isa Some)
                                            l35990_th = getfield((t35987_scrut), 1)
                                            l35991_ho = getfield((t35987_scrut), 2)
                                            l35992_vs = getfield((t35987_scrut), 3)
                                            t35993_tp = t5860_g(l35990_th, t35984_a)
                                            t35988_m = (t35993_tp, l35991_ho, l35992_vs)
                                            t35989_md = true
                                        end
                                    end
                                    if !t35989_md
                                        l35994_th1 = nothing
                                        l35995_vs1 = nothing
                                        if ((getfield((t35987_scrut), 2)) === nothing)
                                            l35994_th1 = getfield((t35987_scrut), 1)
                                            l35995_vs1 = getfield((t35987_scrut), 3)
                                            t35996_tryr = nothing
                                            try
                                                t35998_ar = (((t34581_cell[]))(l35995_vs1))(t35982_a)
                                                t35999_lv = (((t35981_a))(t35998_ar))(t35984_a)
                                                l36000_th2 = getfield((t35999_lv), 1)
                                                l36001_ho2 = getfield((t35999_lv), 2)
                                                l36002_vs2 = getfield((t35999_lv), 3)
                                                t36003_tp = (((t34581_cell[]))(l35995_vs1))(l36002_vs2)
                                                t36004_tp = MK_COMB((l35994_th1, l36000_th2))
                                                t35996_tryr = (t36004_tp, l36001_ho2, t36003_tp)
                                            catch t36005_exn
                                                if !(t36005_exn isa MLException); rethrow(); end
                                                t35997_tryd = false
                                                if !t35997_tryd
                                                    if ((t36005_exn) isa HolError)
                                                        t36006_tp = t5860_g(l35994_th1, t35984_a)
                                                        t35996_tryr = (t36006_tp, nothing, l35995_vs1)
                                                        t35997_tryd = true
                                                    end
                                                end
                                                if !t35997_tryd; rethrow(); end
                                            end
                                            t35988_m = t35996_tryr
                                            t35989_md = true
                                        end
                                    end
                                    if !t35989_md
                                        throw(Match_failure("impconv.ml", 1287, 8))
                                    end
                                    t35985_tryr = t35988_m
                                catch t36007_exn
                                    if !(t36007_exn isa MLException); rethrow(); end
                                    t35986_tryd = false
                                    if !t35986_tryd
                                        if ((t36007_exn) isa HolError)
                                            t36008_lv = (((t35981_a))(t35982_a))(t35984_a)
                                            l36009_th2 = getfield((t36008_lv), 1)
                                            l36010_ho2 = getfield((t36008_lv), 2)
                                            l36011_vs2 = getfield((t36008_lv), 3)
                                            t36012_tp = (((t5853_g))(t35983_a))(l36009_th2)
                                            t35985_tryr = (t36012_tp, l36010_ho2, l36011_vs2)
                                            t35986_tryd = true
                                        end
                                    end
                                    if !t35986_tryd; rethrow(); end
                                end
    return t35985_tryr
end
end
end
end
                l36036_SUB_QCONV = (t36013_a) -> begin
    @nospecialize t36013_a
                    return (t36014_a) -> begin
    @nospecialize t36014_a
                        return (t36015_a) -> begin
    @nospecialize t36015_a
                            t36016_scrut = t36015_a
                            t36017_m = nothing
                            t36018_md = false
                            if !t36018_md
                                l36019_l = nothing
                                l36020_r = nothing
                                if ((t36016_scrut) isa Application)
                                    l36019_l = getfield((t36016_scrut), :fn)
                                    l36020_r = getfield((t36016_scrut), :arg)
                                    t36017_m = (((((t35950_cell[]))(t36013_a))(t36014_a))(l36019_l))(l36020_r)
                                    t36018_md = true
                                end
                            end
                            if !t36018_md
                                l36021_v = nothing
                                if ((t36016_scrut) isa Abstraction)
                                    l36021_v = getfield((t36016_scrut), :binder)
                                    l36022_ho = ml_ref(nothing)
                                    l36023_vs = ml_ref(NIL)
                                    l36032_c_ = (t36024_a) -> begin
    @nospecialize t36024_a
                                        t36025_ar = (((l34543_insert))(t36014_a))(l36021_v)
                                        t36026_lv = (((t36013_a))(t36025_ar))(t36024_a)
                                        l36027_th = getfield((t36026_lv), 1)
                                        l36028_ho_ = getfield((t36026_lv), 2)
                                        l36029_vs_ = getfield((t36026_lv), 3)
                                        t36030_disc = ml_assign!(l36022_ho, l36028_ho_)
                                        t36031_disc = ml_assign!(l36023_vs, l36029_vs_)
    return l36027_th
end
                                    l36033_res = (((t6007_g))(l36032_c_))(t36015_a)
                                    t36034_tp = ml_deref(l36023_vs)
                                    t36035_tp = ml_deref(l36022_ho)
                                    t36017_m = (l36033_res, t36035_tp, t36034_tp)
                                    t36018_md = true
                                end
                            end
                            if !t36018_md
                                t36017_m = ml_failwith("SUB_QCONV")
                                t36018_md = true
                            end
                            if !t36018_md
                                throw(Match_failure("impconv.ml", 1299, 6))
                            end
    return t36017_m
end
end
end
                t36037_cell = MLRef(nothing)
                t36037_cell[] = (t36038_a) -> begin
    @nospecialize t36038_a
                    return (t36039_a) -> begin
    @nospecialize t36039_a
                        return (t36040_a) -> begin
    @nospecialize t36040_a
                            t36041_ar = ((t36037_cell[]))(t36038_a)
    return (((((t35948_cell[]))(t36038_a))(t36041_ar))(t36039_a))(t36040_a)
end
end
end
                t36042_ar = ((t35944_cell[]))(t35945_a)
                t36043_ar = ((t35944_cell[]))(t35945_a)
                t36044_ar = ((l36036_SUB_QCONV))(t36043_ar)
                t36045_ar = (((t35948_cell[]))(t36044_ar))(t36042_ar)
                t36046_ar = ((t36037_cell[]))(t35945_a)
    return (((((t35949_cell[]))(t36046_ar))(t36045_ar))(t35946_a))(t35947_a)
end
end
end
    l36050_bigger_net = (t36047_a) -> begin
    @nospecialize t36047_a
        t36048_ar = ((t11217_g))(nothing)
        t36049_ar = ((t10286_g))(false)
    return t450_g(t36049_ar, l35941_extra_basic_rewrites, t36048_ar)
end
    l36054_basic_cnv = (t36051_a) -> begin
    @nospecialize t36051_a
        t36052_ar = ((l36050_bigger_net))(nothing)
        t36053_tp = t10454_g(t36052_ar, t36051_a)
    return (t36053_tp, nothing, NIL)
end
    t36055_cell = MLRef(nothing)
    t36055_cell[] = (t36056_a) -> begin
    @nospecialize t36056_a
        return (t36057_a) -> begin
    @nospecialize t36057_a
            t36058_ar = (((t301_g))(l34642_freesl))(hyp)
            l36059_avs = (((l34616_flat_revmap))(t36058_ar))(t36057_a)
            l36065_cnv = (t36060_a) -> begin
    @nospecialize t36060_a
                return (t36061_a) -> begin
    @nospecialize t36061_a
                    t36062_tryr = nothing
                    try
                        t36062_tryr = ((((l35934_REWRITES_IMPCONV))(t36056_a))(t36060_a))(t36061_a)
                    catch t36064_exn
                        if !(t36064_exn isa MLException); rethrow(); end
                        t36063_tryd = false
                        if !t36063_tryd
                            if ((t36064_exn) isa HolError)
                                t36062_tryr = ((l36054_basic_cnv))(t36061_a)
                                t36063_tryd = true
                            end
                        end
                        if !t36063_tryd; rethrow(); end
                    end
    return t36062_tryr
end
end
    return _C194((t36066_a) -> begin
    @nospecialize t36066_a
                return (t36067_a) -> begin
    @nospecialize t36067_a
                    t36068_scrut = t36066_a
                    t36069_m = nothing
                    t36070_md = false
                    if !t36070_md
                        if ((t36068_scrut) isa _C195)
                            t36069_m = t35944_cell[]
                            t36070_md = true
                        end
                    end
                    if !t36070_md
                        if ((t36068_scrut) isa _C197)
                            t36069_m = l34272_I
                            t36070_md = true
                        end
                    end
                    if !t36070_md
                        throw(Match_failure("impconv.ml", 1324, 16))
                    end
                    l36071_f = t36069_m
                    t36072_ar = ((l34645_frees))(t36067_a)
                    t36073_ar = (((t34581_cell[]))(t36072_ar))(l36059_avs)
    return ((((l36071_f))(l36065_cnv))(t36073_ar))(t36067_a)
end
end, (t36074_a) -> begin
    @nospecialize t36074_a
                l36075_ths_ = (((t339_g))(ASSUME))(t36074_a)
                t36076_ar = (((l34531_MP_CLOSURE))(t36057_a))(l36075_ths_)
                t36077_ar = ml_append_list(l36075_ths_, t36076_ar)
                t36078_ar = (((l34531_MP_CLOSURE))(l36075_ths_))(l36075_ths_)
                l36079_ths__ = ml_append_list(t36078_ar, t36077_ar)
                t36080_ar = ml_append_list(l36079_ths__, t36057_a)
                t36081_ar = t450_g(l35923_impconv_net_of_thm, l36079_ths__, t36056_a)
    return (((t36055_cell[]))(t36081_ar))(t36080_ar)
end, (t36082_a) -> begin
    @nospecialize t36082_a
                l36083_ths = ml_ref(NIL)
                l36092_f = (t36084_a) -> begin
    @nospecialize t36084_a
                    l36085_vs = getfield((t36084_a), 2)
                    l36086_th = getfield((t36084_a), 3)
                    t36087_ar = (((t34601_cell[]))(t36082_a))(l36085_vs)
                    t36088_ifr = nothing
                    if (ml_not(t36087_ar))
                        t36089_c = ml_deref(l36083_ths)
                        t36090_ar = PCons(l36086_th, t36089_c)
                        t36091_disc = ml_assign!(l36083_ths, t36090_ar)
                        t36088_ifr = true
                    else
                        t36088_ifr = false
                    end
    return t36088_ifr
end
                l36093_net_ = (((t34988_cell[]))(l36092_f))(t36056_a)
                t36094_ar = ml_deref(l36083_ths)
    return (((t36055_cell[]))(l36093_net_))(t36094_ar)
end)
end
end
    l35943_IMPREWR_CTXCONV = (t36095_a) -> begin
    @nospecialize t36095_a
        t36096_ar = t450_g(l35923_impconv_net_of_thm, t36095_a, l34877_empty_net)
    return (((t36055_cell[]))(t36096_ar))(t36095_a)
end
    t36097_cell = MLRef(nothing)
    t36098_ar = t5809_g("A==>B==>C <=> B==>A==>C")
    t36099_ar = ((t14044_g))(t36098_ar)
    l36100_IMP_SYM = ((l34368_REWR_RULE))(t36099_ar)
    l36101_IMP_EXIST = ((t6377_g))(t11723_g)
    l36107_TRY_GEN = (t36102_a) -> begin
    @nospecialize t36102_a
        return (t36103_a) -> begin
    @nospecialize t36103_a
            t36104_tryr = nothing
            try
                t36104_tryr = (((t6899_g))(t36102_a))(t36103_a)
            catch t36106_exn
                if !(t36106_exn isa MLException); rethrow(); end
                t36105_tryd = false
                if !t36105_tryd
                    if ((t36106_exn) isa HolError)
                        t36104_tryr = t36103_a
                        t36105_tryd = true
                    end
                end
                if !t36105_tryd; rethrow(); end
            end
    return t36104_tryr
end
end
    t36097_cell[] = (t36108_a) -> begin
    @nospecialize t36108_a
        t36109_ar = ((l35399_diminish))(t36108_a)
        t36110_c = (((t301_g))(t36097_cell[]))(t36109_ar)
        t36111_ar = ((l35396_augment))(t36108_a)
        t36112_c = (((t301_g))(t36097_cell[]))(t36111_ar)
    return _C194((t36113_a) -> begin
    @nospecialize t36113_a
            return (t36114_a) -> begin
    @nospecialize t36114_a
                return (t36115_a) -> begin
    @nospecialize t36115_a
                    t36116_lv = ((((l35393_apply))(t36108_a))(t36113_a))(t36115_a)
                    l36117_th = getfield((t36116_lv), 1)
                    l36118_ho = getfield((t36116_lv), 2)
                    l36119_new_vars = getfield((t36116_lv), 3)
                    t36120_lv = ((t6735_g))(l36117_th)
                    l36121_th1 = getfield((t36120_lv), 1)
                    l36122_th2 = getfield((t36120_lv), 2)
                    t36123_scrut = t36114_a
                    t36124_m = nothing
                    t36125_md = false
                    if !t36125_md
                        if ((t36123_scrut) isa _C190)
                            t36126_lv = ((l34277_UNDISCH_TERM))(l36122_th2)
                            l36127_p = getfield((t36126_lv), 1)
                            l36128_th2_ = getfield((t36126_lv), 2)
                            t36129_cell = MLRef(nothing)
                            t36129_cell[] = (t36130_a) -> begin
    @nospecialize t36130_a
                                t36131_m = nothing
                                t36132_md = false
                                if !t36132_md
                                    if ((t36130_a) isa PNil)
                                        t36133_c = ((l34328_list_of_option))(l36118_ho)
                                        t36134_ar = PCons(l36127_p, t36133_c)
                                        t36131_m = (((l34380_DISCH_IMP_IMP))(t36134_ar))(l36128_th2_)
                                        t36132_md = true
                                    end
                                end
                                if !t36132_md
                                    l36136_v = nothing
                                    l36135_vs = nothing
                                    if ((t36130_a) isa PCons)
                                        l36136_v = getfield((t36130_a), :head)
                                        l36135_vs = getfield((t36130_a), :tail)
                                        l36137_th = ((t36129_cell[]))(l36135_vs)
                                        t36138_tryr = nothing
                                        try
                                            t36140_ar = (((t6899_g))(l36136_v))(l36137_th)
                                            t36138_tryr = (((l34368_REWR_RULE))(l36101_IMP_EXIST))(t36140_ar)
                                        catch t36141_exn
                                            if !(t36141_exn isa MLException); rethrow(); end
                                            t36139_tryd = false
                                            if !t36139_tryd
                                                if ((t36141_exn) isa HolError)
                                                    t36138_tryr = l36137_th
                                                    t36139_tryd = true
                                                end
                                            end
                                            if !t36139_tryd; rethrow(); end
                                        end
                                        t36131_m = t36138_tryr
                                        t36132_md = true
                                    end
                                end
                                if !t36132_md
                                    throw(Match_failure("_none_", 1, -1))
                                end
    return t36131_m
end
                            t36124_m = ((t36129_cell[]))(l36119_new_vars)
                            t36125_md = true
                        end
                    end
                    if !t36125_md
                        if ((t36123_scrut) isa _C192)
                            t36142_scrut = l36118_ho
                            t36143_m = nothing
                            t36144_md = false
                            if !t36144_md
                                if ((t36142_scrut) === nothing)
                                    t36143_m = l36121_th1
                                    t36144_md = true
                                end
                            end
                            if !t36144_md
                                l36145_h = nothing
                                if ((t36142_scrut) isa Some)
                                    l36145_h = getfield((t36142_scrut), :value)
                                    t36146_ar = (((t6650_g))(l36145_h))(l36121_th1)
                                    t36143_m = ((l36100_IMP_SYM))(t36146_ar)
                                    t36144_md = true
                                end
                            end
                            if !t36144_md
                                throw(Match_failure("impconv.ml", 1374, 16))
                            end
                            l36147_th1_ = t36143_m
                            t36148_scrut = l36119_new_vars
                            t36149_m = nothing
                            t36150_md = false
                            if !t36150_md
                                if ((t36148_scrut) isa PNil)
                                    t36149_m = l36147_th1_
                                    t36150_md = true
                                end
                            end
                            if !t36150_md
                                if ((t36148_scrut) isa PCons)
                                    t36151_ar = (((t450_g))(l36107_TRY_GEN))(l36119_new_vars)
                                    t36149_m = (((l34295_MAP_CONCLUSION))(t36151_ar))(l36147_th1_)
                                    t36150_md = true
                                end
                            end
                            if !t36150_md
                                throw(Match_failure("impconv.ml", 1376, 14))
                            end
                            t36124_m = t36149_m
                            t36125_md = true
                        end
                    end
                    if !t36125_md
                        throw(Match_failure("impconv.ml", 1362, 10))
                    end
                    l36152_res = t36124_m
                    t36153_ar = concl(l36152_res)
                    t36154_lv = ((t2143_g))(t36153_ar)
                    l36155_t1 = getfield((t36154_lv), 1)
                    l36156_t2 = getfield((t36154_lv), 2)
                    t36157_ifr = nothing
                    if (ml_eq(l36155_t1, l36156_t2))
                        t36157_ifr = ml_raise(_Es2)
                    else
                        t36157_ifr = l36152_res
                    end
    return t36157_ifr
end
end
end, t36112_c, t36110_c)
end
    t36159_ar = (((t301_g))(l35705_DEPTH_CTXIMPCONV))(t36097_cell[])
    l36158_REWRITE_CTXIMPCONV = (((t301_g))(t36159_ar))(l35943_IMPREWR_CTXCONV)
    l36160_preprocess = (((t301_g))(t6609_g))(l34431_IMPLY_AND)
    l36161_IMP_REWRITE_TAC = (t36162_a) -> begin
    @nospecialize t36162_a
        t36163_ar = (((t339_g))(l36160_preprocess))(t36162_a)
        t36164_ar = t708_g(t36163_ar)
        t36165_ar = ((l36158_REWRITE_CTXIMPCONV))(t36164_ar)
        t36166_ar = ((l35780_CTXIMPCONV_TAC))(t36165_ar)
    return ((l34340_fail_if_unchanged))(t36166_ar)
end
    l36167_SEQ_IMP_REWRITE_TAC = (t36168_a) -> begin
    @nospecialize t36168_a
        t36169_scrut = t36168_a
        t36170_m = nothing
        t36171_md = false
        if !t36171_md
            if ((t36169_scrut) isa PNil)
                t36170_m = ((l36158_REWRITE_CTXIMPCONV))(PCons(t6480_g, NIL))
                t36171_md = true
            end
        end
        if !t36171_md
            l36172_th = nothing
            if (((t36169_scrut) isa PCons) && ((getfield((t36169_scrut), :tail)) isa PNil))
                l36172_th = getfield((t36169_scrut), :head)
                t36173_ar = ((l36160_preprocess))(l36172_th)
                t36170_m = ((l36158_REWRITE_CTXIMPCONV))(t36173_ar)
                t36171_md = true
            end
        end
        if !t36171_md
            if ((t36169_scrut) isa PCons)
                l36174_fcnv = (((t301_g))(l36158_REWRITE_CTXIMPCONV))(l36160_preprocess)
                t36175_ar = (((t339_g))(l36174_fcnv))(t36168_a)
                t36170_m = ((t35673_cell[]))(t36175_ar)
                t36171_md = true
            end
        end
        if !t36171_md
            throw(Match_failure("impconv.ml", 1405, 4))
        end
        l36176_cnv = t36170_m
        t36177_ar = ((l35780_CTXIMPCONV_TAC))(l36176_cnv)
    return ((l34340_fail_if_unchanged))(t36177_ar)
end
    l36178_ASM_IMP_REWRITE_TAC = ((t8824_g))(l36161_IMP_REWRITE_TAC)
    t36179_cell = MLRef(nothing)
    l36182_MP_TAUT = (t36180_a) -> begin
    @nospecialize t36180_a
        t36181_ar = ((t14044_g))(t36180_a)
    return t8160_g(t36181_ar)
end
    t36183_ar = t5809_g("(~P ==> Q = R) ==> (Q <=> (~P ==> R) /\\ (P ==> Q))")
    l36184_MP_LEM1 = ((l36182_MP_TAUT))(t36183_ar)
    t36185_ar = t5809_g("(P ==> Q = R) ==> (Q <=> (P ==> R) /\\ (~P ==> Q))")
    l36186_MP_LEM2 = ((l36182_MP_TAUT))(t36185_ar)
    t36179_cell[] = (t36187_a) -> begin
    @nospecialize t36187_a
        t36188_ar = ((l35399_diminish))(t36187_a)
        t36189_c = (((t301_g))(t36179_cell[]))(t36188_ar)
        t36190_ar = ((l35396_augment))(t36187_a)
        t36191_c = (((t301_g))(t36179_cell[]))(t36190_ar)
    return _C194((t36192_a) -> begin
    @nospecialize t36192_a
            return (t36193_a) -> begin
    @nospecialize t36193_a
                return (t36194_a) -> begin
    @nospecialize t36194_a
                    t36195_scrut = ((((l35393_apply))(t36187_a))(t36192_a))(t36194_a)
                    t36196_m = nothing
                    t36197_md = false
                    if !t36197_md
                        if ((getfield((t36195_scrut), 2)) === nothing)
                            t36196_m = ml_failwith("CASE_REWR_IMPCONV_OF_CONV")
                            t36197_md = true
                        end
                    end
                    if !t36197_md
                        l36198_th = nothing
                        l36199_h = nothing
                        if ((getfield((t36195_scrut), 2)) isa Some)
                            l36198_th = getfield((t36195_scrut), 1)
                            l36199_h = getfield((getfield((t36195_scrut), 2)), :value)
                            l36200_th_ = (((t6650_g))(l36199_h))(l36198_th)
                            t36201_tryr = nothing
                            try
                                t36201_tryr = ((l36184_MP_LEM1))(l36200_th_)
                            catch t36203_exn
                                if !(t36203_exn isa MLException); rethrow(); end
                                t36202_tryd = false
                                if !t36202_tryd
                                    if ((t36203_exn) isa HolError)
                                        t36201_tryr = ((l36186_MP_LEM2))(l36200_th_)
                                        t36202_tryd = true
                                    end
                                end
                                if !t36202_tryd; rethrow(); end
                            end
                            l36204_th__ = t36201_tryr
                            t36205_ar = ((t10225_g))(l36204_th__)
                            t36196_m = ((((l35329_imp_conv_of_conv))(t36205_ar))(t36193_a))(t36194_a)
                            t36197_md = true
                        end
                    end
                    if !t36197_md
                        throw(Match_failure("impconv.ml", 1430, 8))
                    end
    return t36196_m
end
end
end, t36191_c, t36189_c)
end
    t36207_ar = (((t301_g))(l35761_ONCE_DEPTH_CTXIMPCONV))(t36179_cell[])
    l36206_CASE_REWRITE_CTXIMPCONV = (((t301_g))(t36207_ar))(l35943_IMPREWR_CTXCONV)
    t36209_ar = (((t301_g))(l35780_CTXIMPCONV_TAC))(l36206_CASE_REWRITE_CTXIMPCONV)
    t36210_ar = (((t301_g))(t36209_ar))(l36160_preprocess)
    l36208_CASE_REWRITE_TAC = ((l34340_fail_if_unchanged))(t36210_ar)
    l36211_mapply_with_context = (t36212_a) -> begin
    @nospecialize t36212_a
        return (t36213_a) -> begin
    @nospecialize t36213_a
            return (t36214_a) -> begin
    @nospecialize t36214_a
                return (t36215_a) -> begin
    @nospecialize t36215_a
                    t36216_ar = ((l34570_strip_conj))(t36213_a)
                    t36217_ar = (((l35396_augment))(t36212_a))(t36216_ar)
                    t36218_ar = ((((l35393_apply))(t36217_ar))(t36214_a))(t36215_a)
                    t36219_ar = ((t34381_cell[]))(t36213_a)
    return (((t339_g))(t36219_ar))(t36218_ar)
end
end
end
end
    t36220_cell = MLRef(nothing)
    t36220_cell[] = (t36221_a) -> begin
    @nospecialize t36221_a
        t36222_ar = ((l35399_diminish))(t36221_a)
        t36223_c = (((t301_g))(t36220_cell[]))(t36222_ar)
        t36224_ar = ((l35396_augment))(t36221_a)
        t36225_c = (((t301_g))(t36220_cell[]))(t36224_ar)
    return _C194((t36226_a) -> begin
    @nospecialize t36226_a
            return (t36227_a) -> begin
    @nospecialize t36227_a
                t36228_lv = ((t2140_g))(t36227_a)
                l36229_t1 = getfield((t36228_lv), 1)
                l36230_t2 = getfield((t36228_lv), 2)
                t36231_scrut = t36226_a
                t36232_m = nothing
                t36233_md = false
                if !t36233_md
                    if ((t36231_scrut) isa _C190)
                        t36232_m = (l35316_MKIMPL_CONJ_CO2_CTXT, l35328_MKIMPR_CONJ_CO_CTXT)
                        t36233_md = true
                    end
                end
                if !t36233_md
                    if ((t36231_scrut) isa _C192)
                        t36232_m = (l35265_MKIMPL_CONJ_CONTRA_CTXT, l35277_MKIMPR_CONJ_CONTRA_CTXT)
                        t36233_md = true
                    end
                end
                if !t36233_md
                    throw(Match_failure("impconv.ml", 1471, 8))
                end
                t36234_lv = t36232_m
                l36235_left = getfield((t36234_lv), 1)
                l36236_right = getfield((t36234_lv), 2)
                t36237_ar = (((((l36211_mapply_with_context))(t36221_a))(l36230_t2))(t36226_a))(l36229_t1)
                l36238_th1s = (((t339_g))(l36235_left))(t36237_ar)
                t36239_ar = (((((l36211_mapply_with_context))(t36221_a))(l36229_t1))(t36226_a))(l36230_t2)
                l36240_th2s = (((t339_g))(l36236_right))(t36239_ar)
    return ml_append_list(l36238_th1s, l36240_th2s)
end
end, t36225_c, t36223_c)
end
    t36241_cell = MLRef(nothing)
    t36241_cell[] = (t36242_a) -> begin
    @nospecialize t36242_a
        t36243_ar = ((l35399_diminish))(t36242_a)
        t36244_c = (((t301_g))(t36241_cell[]))(t36243_ar)
        t36245_ar = ((l35396_augment))(t36242_a)
        t36246_c = (((t301_g))(t36241_cell[]))(t36245_ar)
    return _C194((t36247_a) -> begin
    @nospecialize t36247_a
            return (t36248_a) -> begin
    @nospecialize t36248_a
                t36249_lv = ((t2151_g))(t36248_a)
                l36250_t1 = getfield((t36249_lv), 1)
                l36251_t2 = getfield((t36249_lv), 2)
                t36252_ar = ((((l35393_apply))(t36242_a))(t36247_a))(l36250_t1)
                t36253_ar = (((t289_g))(l35143_MKIMPL_DISJ))(l36251_t2)
                l36254_th1s = (((t339_g))(t36253_ar))(t36252_ar)
                t36255_ar = ((((l35393_apply))(t36242_a))(t36247_a))(l36251_t2)
                t36256_ar = ((l35166_MKIMPR_DISJ))(l36250_t1)
                l36257_th2s = (((t339_g))(t36256_ar))(t36255_ar)
    return ml_append_list(l36254_th1s, l36257_th2s)
end
end, t36246_c, t36244_c)
end
    t36258_cell = MLRef(nothing)
    t36258_cell[] = (t36259_a) -> begin
    @nospecialize t36259_a
        t36260_ar = ((l35399_diminish))(t36259_a)
        t36261_c = (((t301_g))(t36220_cell[]))(t36260_ar)
        t36262_ar = ((l35396_augment))(t36259_a)
        t36263_c = (((t301_g))(t36220_cell[]))(t36262_ar)
    return _C194((t36264_a) -> begin
    @nospecialize t36264_a
            return (t36265_a) -> begin
    @nospecialize t36265_a
                t36266_lv = ((t2143_g))(t36265_a)
                l36267_t1 = getfield((t36266_lv), 1)
                l36268_t2 = getfield((t36266_lv), 2)
                t36269_ar = ((l34999_neg))(t36264_a)
                t36270_ar = ((((l35393_apply))(t36259_a))(t36269_ar))(l36267_t1)
                t36271_ar = (((t289_g))(l35144_MKIMPL_IMP))(l36268_t2)
                l36272_th1s = (((t339_g))(t36271_ar))(t36270_ar)
                t36273_ar = (((((l36211_mapply_with_context))(t36259_a))(l36267_t1))(t36264_a))(l36268_t2)
                l36274_th2s = (((t339_g))(l35236_MKIMPR_IMP_CTXT))(t36273_ar)
    return ml_append_list(l36272_th1s, l36274_th2s)
end
end, t36263_c, t36261_c)
end
    t36275_cell = MLRef(nothing)
    t36275_cell[] = (t36276_a) -> begin
    @nospecialize t36276_a
        t36277_ar = ((l35399_diminish))(t36276_a)
        t36278_c = (((t301_g))(t36275_cell[]))(t36277_ar)
        t36279_ar = ((l35396_augment))(t36276_a)
        t36280_c = (((t301_g))(t36275_cell[]))(t36279_ar)
    return _C194((t36281_a) -> begin
    @nospecialize t36281_a
            return (t36282_a) -> begin
    @nospecialize t36282_a
                t36283_lv = t6439_g(t36282_a)
                l36284_t1 = getfield((t36283_lv), 1)
                l36285_t2 = getfield((t36283_lv), 2)
                t36286_scrut = t36281_a
                t36287_m = nothing
                t36288_md = false
                if !t36288_md
                    if ((t36286_scrut) isa _C190)
                        t36287_m = (l35094_MKIMPL_CO_IFF, l35106_MKIMPR_CO_IFF)
                        t36288_md = true
                    end
                end
                if !t36288_md
                    if ((t36286_scrut) isa _C192)
                        t36287_m = (l35053_MKIMPL_CONTRA_IFF, l35065_MKIMPR_CONTRA_IFF)
                        t36288_md = true
                    end
                end
                if !t36288_md
                    throw(Match_failure("impconv.ml", 1526, 8))
                end
                t36289_lv = t36287_m
                l36290_left = getfield((t36289_lv), 1)
                l36291_right = getfield((t36289_lv), 2)
                t36292_ar = ((t6612_g))((l36284_t1, l36285_t2))
                t36293_ar = ((((l35393_apply))(t36276_a))(t36281_a))(t36292_ar)
                l36294_th1s = (((t339_g))(l36290_left))(t36293_ar)
                t36295_ar = ((t6612_g))((l36285_t2, l36284_t1))
                t36296_ar = ((((l35393_apply))(t36276_a))(t36281_a))(t36295_ar)
                l36297_th2s = (((t339_g))(l36291_right))(t36296_ar)
    return ml_append_list(l36294_th1s, l36297_th2s)
end
end, t36280_c, t36278_c)
end
    t36298_cell = MLRef(nothing)
    t36298_cell[] = (t36299_a) -> begin
    @nospecialize t36299_a
        t36300_ar = ((l35399_diminish))(t36299_a)
        t36301_c = (((t301_g))(t36298_cell[]))(t36300_ar)
        t36302_ar = ((l35396_augment))(t36299_a)
        t36303_c = (((t301_g))(t36298_cell[]))(t36302_ar)
    return _C194((t36304_a) -> begin
    @nospecialize t36304_a
            return (t36305_a) -> begin
    @nospecialize t36305_a
                t36306_ar = t2161_g(t36305_a)
                t36307_ar = ((l34999_neg))(t36304_a)
                t36308_ar = (((l35393_apply))(t36299_a))(t36307_ar)
                t36309_ar = (((l34334_try_list))(t36308_ar))(t36306_ar)
    return (((t339_g))(l35168_MKIMP_NOT))(t36309_ar)
end
end, t36303_c, t36301_c)
end
    t36310_cell = MLRef(nothing)
    t36310_cell[] = (t36311_a) -> begin
    @nospecialize t36311_a
        return (t36312_a) -> begin
    @nospecialize t36312_a
            return (t36313_a) -> begin
    @nospecialize t36313_a
                t36314_ar = ((l35399_diminish))(t36313_a)
                t36315_ar = (((t36310_cell[]))(t36311_a))(t36312_a)
                t36316_c = (((t301_g))(t36315_ar))(t36314_ar)
                t36317_ar = ((l35396_augment))(t36313_a)
                t36318_ar = (((t36310_cell[]))(t36311_a))(t36312_a)
                t36319_c = (((t301_g))(t36318_ar))(t36317_ar)
    return _C194((t36320_a) -> begin
    @nospecialize t36320_a
                    return (t36321_a) -> begin
    @nospecialize t36321_a
                        t36322_lv = ((t36312_a))(t36321_a)
                        l36323_x = getfield((t36322_lv), 1)
                        l36324_b = getfield((t36322_lv), 2)
                        l36325_c_ = (((l35399_diminish))(t36313_a))(l36323_x)
                        t36326_ar = (((l35393_apply))(l36325_c_))(t36320_a)
                        t36327_ar = (((l34334_try_list))(t36326_ar))(l36324_b)
                        t36328_ar = ((t36311_a))(l36323_x)
    return (((t339_g))(t36328_ar))(t36327_ar)
end
end, t36319_c, t36316_c)
end
end
end
    l36329_FORALL_CTXIMPMCONV = (((t36310_cell[]))(l35200_MKIMP_FORALL))(t2145_g)
    l36330_EXISTS_CTXIMPMCONV = (((t36310_cell[]))(l35201_MKIMP_EXISTS))(t2148_g)
    t36331_cell = MLRef(nothing)
    l36332_iff_ty = t5802_g("bool->bool->bool")
    t36331_cell[] = (t36333_a) -> begin
    @nospecialize t36333_a
        t36334_ar = ((l35399_diminish))(t36333_a)
        t36335_c = (((t301_g))(t36331_cell[]))(t36334_ar)
        t36336_ar = ((l35396_augment))(t36333_a)
        t36337_c = (((t301_g))(t36331_cell[]))(t36336_ar)
    return _C194((t36338_a) -> begin
    @nospecialize t36338_a
            return (t36339_a) -> begin
    @nospecialize t36339_a
                t36340_ar = ((t1829_g))(t36339_a)
                t36341_ar = ml_fst(t36340_ar)
                t36342_lv = dest_const(t36341_ar)
                l36343_n = getfield((t36342_lv), 1)
                l36344_ty = getfield((t36342_lv), 2)
                t36345_scrut = l36343_n
                t36346_m = nothing
                t36347_md = false
                if !t36347_md
                    if (ml_equal((t36345_scrut), "==>"))
                        t36346_m = t36258_cell[]
                        t36347_md = true
                    end
                end
                if !t36347_md
                    if (ml_equal((t36345_scrut), "/\\"))
                        t36346_m = t36220_cell[]
                        t36347_md = true
                    end
                end
                if !t36347_md
                    if (ml_equal((t36345_scrut), "\\/"))
                        t36346_m = t36241_cell[]
                        t36347_md = true
                    end
                end
                if !t36347_md
                    if (ml_equal((t36345_scrut), "!"))
                        t36346_m = l36329_FORALL_CTXIMPMCONV
                        t36347_md = true
                    end
                end
                if !t36347_md
                    if (ml_equal((t36345_scrut), "?"))
                        t36346_m = l36330_EXISTS_CTXIMPMCONV
                        t36347_md = true
                    end
                end
                if !t36347_md
                    if (ml_equal((t36345_scrut), "~"))
                        t36346_m = t36298_cell[]
                        t36347_md = true
                    end
                end
                if !t36347_md
                    if (ml_equal((t36345_scrut), "="))
                        if (ml_eq(l36344_ty, l36332_iff_ty))
                            t36346_m = t36275_cell[]
                            t36347_md = true
                        end
                    end
                end
                if !t36347_md
                    t36346_m = ml_failwith("SUB_CTXIMPMCONV")
                    t36347_md = true
                end
                if !t36347_md
                    throw(Match_failure("impconv.ml", 1587, 9))
                end
                t36348_fn = t36346_m
                t36349_ar = ((t36348_fn))(t36333_a)
    return ((((l35393_apply))(t36349_ar))(t36338_a))(t36339_a)
end
end, t36337_c, t36335_c)
end
    t36350_cell = MLRef(nothing)
    t36350_cell[] = (t36351_a) -> begin
    @nospecialize t36351_a
        t36352_ar = ((l35399_diminish))(t36351_a)
        t36353_c = (((t301_g))(t36350_cell[]))(t36352_ar)
        t36354_ar = ((l35396_augment))(t36351_a)
        t36355_c = (((t301_g))(t36350_cell[]))(t36354_ar)
    return _C194((t36356_a) -> begin
    @nospecialize t36356_a
            return (t36357_a) -> begin
    @nospecialize t36357_a
                t36358_tryr = nothing
                try
                    t36360_ar = ((t36350_cell[]))(t36351_a)
                    t36361_ar = ((t36331_cell[]))(t36360_ar)
                    l36362_ths = ((((l35393_apply))(t36361_ar))(t36356_a))(t36357_a)
                    t36363_ar = (((((l35393_apply))(t36351_a))(_Cs198))(t36356_a))(t36357_a)
                    t36358_tryr = ml_append_list(t36363_ar, l36362_ths)
                catch t36364_exn
                    if !(t36364_exn isa MLException); rethrow(); end
                    t36359_tryd = false
                    if !t36359_tryd
                        if (((t36364_exn) isa HolError) && (ml_equal((getfield((t36364_exn), :message)), "SUB_CTXIMPMCONV")))
                            t36358_tryr = (((((l35393_apply))(t36351_a))(_Cs196))(t36356_a))(t36357_a)
                            t36359_tryd = true
                        end
                    end
                    if !t36359_tryd; rethrow(); end
                end
    return t36358_tryr
end
end, t36355_c, t36353_c)
end
    l36365_target_pat_cnv_of_thm = (t36366_a) -> begin
    @nospecialize t36366_a
        l36367_th = ((t6839_g))(t36366_a)
        t36368_scrut = concl(l36367_th)
        t36369_m = nothing
        t36370_md = false
        if !t36370_md
            l36371_l = nothing
            if (((t36368_scrut) isa Application) && (((getfield((t36368_scrut), :fn)) isa Application) && (((getfield((getfield((t36368_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t36368_scrut), :fn)), :fn)), :name)), "=")))))
                l36371_l = getfield((getfield((t36368_scrut), :fn)), :arg)
                t36372_tp = (((t289_g))(l35838_REWR_ANNOTCONV))(l36367_th)
                t36369_m = (l36371_l, t36372_tp)
                t36370_md = true
            end
        end
        if !t36370_md
            l36373_c = nothing
            if (((t36368_scrut) isa Application) && (((getfield((t36368_scrut), :fn)) isa Application) && (((getfield((getfield((t36368_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t36368_scrut), :fn)), :fn)), :name)), "==>")))))
                l36373_c = getfield((t36368_scrut), :arg)
                t36374_scrut = l36373_c
                t36375_m = nothing
                t36376_md = false
                if !t36376_md
                    l36377_l = nothing
                    if (((t36374_scrut) isa Application) && (((getfield((t36374_scrut), :fn)) isa Application) && (((getfield((getfield((t36374_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t36374_scrut), :fn)), :fn)), :name)), "=")))))
                        l36377_l = getfield((getfield((t36374_scrut), :fn)), :arg)
                        t36375_m = (l36377_l, l36367_th)
                        t36376_md = true
                    end
                end
                if !t36376_md
                    l36378_l = nothing
                    if (((t36374_scrut) isa Application) && (((getfield((t36374_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t36374_scrut), :fn)), :name)), "~"))))
                        l36378_l = getfield((t36374_scrut), :arg)
                        t36379_tp = (((l34421_GEN_MAP_CONCLUSION))(t7204_g))(l36367_th)
                        t36375_m = (l36378_l, t36379_tp)
                        t36376_md = true
                    end
                end
                if !t36376_md
                    l36380_l = t36374_scrut
                    t36381_tp = (((l34421_GEN_MAP_CONCLUSION))(t6490_g))(l36367_th)
                    t36375_m = (l36373_c, t36381_tp)
                    t36376_md = true
                end
                if !t36376_md
                    throw(Match_failure("impconv.ml", 1641, 8))
                end
                t36382_lv = t36375_m
                l36383_pat = getfield((t36382_lv), 1)
                l36384_th_ = getfield((t36382_lv), 2)
                t36385_tp = (((t289_g))(l35823_IMPREWR_CONV))(l36384_th_)
                t36369_m = (l36383_pat, t36385_tp)
                t36370_md = true
            end
        end
        if !t36370_md
            l36386_l = nothing
            if (((t36368_scrut) isa Application) && (((getfield((t36368_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t36368_scrut), :fn)), :name)), "~"))))
                l36386_l = getfield((t36368_scrut), :arg)
                t36387_ar = ((t7204_g))(l36367_th)
                t36388_tp = (((t289_g))(l35838_REWR_ANNOTCONV))(t36387_ar)
                t36369_m = (l36386_l, t36388_tp)
                t36370_md = true
            end
        end
        if !t36370_md
            l36389_bool_ty = nothing
            if (((t36368_scrut) isa Constant) && (ml_equal((getfield((t36368_scrut), :name)), "T")))
                l36389_bool_ty = getfield((t36368_scrut), :ty)
                t36369_m = ml_failwith("target_pat_cnv_of_thm")
                t36370_md = true
            end
        end
        if !t36370_md
            l36390_l = t36368_scrut
            t36391_ar = ((t6490_g))(l36367_th)
            t36392_tp = (((t289_g))(l35838_REWR_ANNOTCONV))(t36391_ar)
            t36369_m = (l36390_l, t36392_tp)
            t36370_md = true
        end
        if !t36370_md
            throw(Match_failure("impconv.ml", 1637, 2))
        end
    return t36369_m
end
    l36393_target_impconv_net_of_thm = (t36394_a) -> begin
    @nospecialize t36394_a
        t36395_tryr = nothing
        try
            t36397_lv = ((l36365_target_pat_cnv_of_thm))(t36394_a)
            l36398_p = getfield((t36397_lv), 1)
            l36399_c = getfield((t36397_lv), 2)
            t36400_ar = hyp(t36394_a)
            l36401_vs = ((l34642_freesl))(t36400_ar)
            t36395_tryr = (((l34878_enter))(l36401_vs))((l36398_p, (l36399_c, l36401_vs, t36394_a)))
        catch t36402_exn
            if !(t36402_exn isa MLException); rethrow(); end
            t36396_tryd = false
            if !t36396_tryd
                if ((t36402_exn) isa HolError)
                    t36395_tryr = l34272_I
                    t36396_tryd = true
                end
            end
            if !t36396_tryd; rethrow(); end
        end
    return t36395_tryr
end
    l36403_target_patterns_of_thm = (((t301_g))(ml_fst))(l36365_target_pat_cnv_of_thm)
    l36411_map_fst = (t36405_a) -> begin
    @nospecialize t36405_a
        return (t36406_a) -> begin
    @nospecialize t36406_a
            l36407_x = getfield((t36406_a), 1)
            l36408_y = getfield((t36406_a), 2)
            l36409_z = getfield((t36406_a), 3)
            t36410_tp = ((t36405_a))(l36407_x)
    return (t36410_tp, l36408_y, l36409_z)
end
end
    l36423_COMB_MCONV = (t36412_a) -> begin
    @nospecialize t36412_a
        return (t36413_a) -> begin
    @nospecialize t36413_a
            return (t36414_a) -> begin
    @nospecialize t36414_a
                t36415_ar = ((t36412_a))(t36414_a)
                t36416_ar = t5853_g(t36413_a)
                t36417_ar = ((l36411_map_fst))(t36416_ar)
                t36418_ar = (((t339_g))(t36417_ar))(t36415_ar)
                t36419_ar = ((t36412_a))(t36413_a)
                t36420_ar = (((t289_g))(t5860_g))(t36414_a)
                t36421_ar = ((l36411_map_fst))(t36420_ar)
                t36422_ar = (((t339_g))(t36421_ar))(t36419_ar)
    return ml_append_list(t36422_ar, t36418_ar)
end
end
end
    l36481_ABS_MCONV = (t36424_a) -> begin
    @nospecialize t36424_a
        return (t36425_a) -> begin
    @nospecialize t36425_a
            return (t36426_a) -> begin
    @nospecialize t36426_a
                l36427_ths = ((t36424_a))(t36426_a)
                t36428_tryr = nothing
                try
                    t36430_ar = ((ml_curried(ABS, 2)))(t36425_a)
                    t36431_ar = ((l36411_map_fst))(t36430_ar)
                    t36428_tryr = (((t339_g))(t36431_ar))(l36427_ths)
                catch t36432_exn
                    if !(t36432_exn isa MLException); rethrow(); end
                    t36429_tryd = false
                    if !t36429_tryd
                        if ((t36432_exn) isa HolError)
                            l36448_f = (t36433_a) -> begin
    @nospecialize t36433_a
                                l36434_gth = getfield((t36433_a), 1)
                                l36435_ho = getfield((t36433_a), 2)
                                l36436_vs = getfield((t36433_a), 3)
                                l36437_gtm = concl(l36434_gth)
                                t36438_lv = dest_eq(l36437_gtm)
                                l36439_l = getfield((t36438_lv), 1)
                                l36440_r = getfield((t36438_lv), 2)
                                t36441_ar = frees(l36437_gtm)
                                l36442_v_ = variant(t36441_ar, t36425_a)
                                l36443_l_ = t1941_g(l36442_v_, l36439_l)
                                l36444_r_ = t1941_g(l36442_v_, l36440_r)
                                t36445_ar = mk_eq((l36443_l_, l36444_r_))
                                t36446_ar = t5882_g(l36437_gtm, t36445_ar)
                                t36447_tp = EQ_MP(t36446_ar, l36434_gth)
    return (t36447_tp, l36435_ho, l36436_vs)
end
                            l36455_hyps = (t36449_a) -> begin
    @nospecialize t36449_a
                                return (t36450_a) -> begin
    @nospecialize t36450_a
    return t450_g((t36451_a) -> begin
    @nospecialize t36451_a
                                        l36452_th = getfield((t36451_a), 1)
                                        return (t36453_a) -> begin
    @nospecialize t36453_a
                                            t36454_ar = hyp(l36452_th)
    return ml_append_list(t36454_ar, t36453_a)
end
end, t36449_a, t36450_a)
end
end
                            l36463_attempt = (t36456_a) -> begin
    @nospecialize t36456_a
                                t36457_tp = type_of(t36425_a)
                                t36458_tp = ((t1690_g))(t36456_a)
                                t36459_ar = (t36458_tp, t36457_tp)
                                l36460_gv = t1683_g(t36459_ar)
                                t36461_ar = vsubst(PCons((l36460_gv, t36425_a), NIL), t36426_a)
                                t36462_tp = ((t36424_a))(t36461_ar)
    return (l36460_gv, t36462_tp)
end
                            t36464_c = (((l36455_hyps))(l36427_ths))(NIL)
                            l36465_avoid = PCons(t36426_a, t36464_c)
                            t36466_lv = ((l36463_attempt))(l36465_avoid)
                            l36467_gv = getfield((t36466_lv), 1)
                            l36468_gths = getfield((t36466_lv), 2)
                            t36469_tryr = nothing
                            try
                                t36471_ar = ((ml_curried(ABS, 2)))(l36467_gv)
                                t36472_ar = ((l36411_map_fst))(t36471_ar)
                                t36469_tryr = (((t339_g))(t36472_ar))(l36468_gths)
                            catch t36473_exn
                                if !(t36473_exn isa MLException); rethrow(); end
                                t36470_tryd = false
                                if !t36470_tryd
                                    if ((t36473_exn) isa HolError)
                                        t36474_ar = (((l36455_hyps))(l36468_gths))(l36465_avoid)
                                        t36475_lv = ((l36463_attempt))(t36474_ar)
                                        l36476_gv_ = getfield((t36475_lv), 1)
                                        l36477_gths_ = getfield((t36475_lv), 2)
                                        t36478_ar = ((ml_curried(ABS, 2)))(l36476_gv_)
                                        t36479_ar = ((l36411_map_fst))(t36478_ar)
                                        t36469_tryr = (((t339_g))(t36479_ar))(l36477_gths_)
                                        t36470_tryd = true
                                    end
                                end
                                if !t36470_tryd; rethrow(); end
                            end
                            l36480_aths = t36469_tryr
                            t36428_tryr = (((t339_g))(l36448_f))(l36480_aths)
                            t36429_tryd = true
                        end
                    end
                    if !t36429_tryd; rethrow(); end
                end
    return t36428_tryr
end
end
end
    l36490_SUB_MCONV = (t36482_a) -> begin
    @nospecialize t36482_a
        return (t36483_a) -> begin
    @nospecialize t36483_a
            t36484_m = nothing
            t36485_md = false
            if !t36485_md
                l36486_l = nothing
                l36487_r = nothing
                if ((t36483_a) isa Application)
                    l36486_l = getfield((t36483_a), :fn)
                    l36487_r = getfield((t36483_a), :arg)
                    t36484_m = ((((l36423_COMB_MCONV))(t36482_a))(l36486_l))(l36487_r)
                    t36485_md = true
                end
            end
            if !t36485_md
                l36488_v = nothing
                l36489_b = nothing
                if ((t36483_a) isa Abstraction)
                    l36488_v = getfield((t36483_a), :binder)
                    l36489_b = getfield((t36483_a), :body)
                    t36484_m = ((((l36481_ABS_MCONV))(t36482_a))(l36488_v))(l36489_b)
                    t36485_md = true
                end
            end
            if !t36485_md
                if ((t36483_a) isa Constant)
                    t36484_m = NIL
                    t36485_md = true
                elseif ((t36483_a) isa Variable)
                    t36484_m = NIL
                    t36485_md = true
                end
            end
            if !t36485_md
                throw(Match_failure("_none_", 1, -1))
            end
    return t36484_m
end
end
    t36491_cell = MLRef(nothing)
    t36491_cell[] = (t36492_a) -> begin
    @nospecialize t36492_a
        return (t36493_a) -> begin
    @nospecialize t36493_a
            t36494_ar = ((t36492_a))(t36493_a)
            t36495_ar = ((t36491_cell[]))(t36492_a)
            t36496_ar = (((l36490_SUB_MCONV))(t36495_ar))(t36493_a)
    return ml_append_list(t36496_ar, t36494_ar)
end
end
    l36503_REWRITES_IMPCONV = (t36497_a) -> begin
    @nospecialize t36497_a
        return (t36498_a) -> begin
    @nospecialize t36498_a
            return (t36499_a) -> begin
    @nospecialize t36499_a
                t36500_ar = (((l34929_lookup))(t36499_a))(t36497_a)
    return t669_g((t36501_a) -> begin
    @nospecialize t36501_a
                    l36502_c = getfield((t36501_a), 1)
    return (((l36502_c))(t36498_a))(t36499_a)
end, t36500_ar)
end
end
end
    t36504_cell = MLRef(nothing)
    t36504_cell[] = (t36505_a) -> begin
    @nospecialize t36505_a
        return (t36506_a) -> begin
    @nospecialize t36506_a
            t36507_ar = (((t301_g))(l34642_freesl))(hyp)
            l36508_avs = (((l34616_flat_revmap))(t36507_ar))(t36506_a)
    return _C194((t36509_a) -> begin
    @nospecialize t36509_a
                return (t36510_a) -> begin
    @nospecialize t36510_a
                    t36511_ar = ((l34645_frees))(t36510_a)
                    l36512_avs_ = (((t34581_cell[]))(t36511_ar))(l36508_avs)
                    l36514_cnv = (t36513_a) -> begin
    @nospecialize t36513_a
    return ((((l36503_REWRITES_IMPCONV))(t36505_a))(l36512_avs_))(t36513_a)
end
                    t36515_scrut = t36509_a
                    t36516_m = nothing
                    t36517_md = false
                    if !t36517_md
                        if ((t36515_scrut) isa _C195)
                            t36516_m = t36491_cell[]
                            t36517_md = true
                        end
                    end
                    if !t36517_md
                        if ((t36515_scrut) isa _C197)
                            t36516_m = (t36518_a) -> begin
    @nospecialize t36518_a
                                return (t36519_a) -> begin
    @nospecialize t36519_a
    return ((t36518_a))(t36519_a)
end
end
                            t36517_md = true
                        end
                    end
                    if !t36517_md
                        throw(Match_failure("impconv.ml", 1710, 10))
                    end
                    l36520_f = t36516_m
    return (((l36520_f))(l36514_cnv))(t36510_a)
end
end, (t36521_a) -> begin
    @nospecialize t36521_a
    return (((t36504_cell[]))(t36505_a))(t36506_a)
end, (t36522_a) -> begin
    @nospecialize t36522_a
                l36523_ths = ml_ref(NIL)
                l36532_f = (t36524_a) -> begin
    @nospecialize t36524_a
                    l36525_vs = getfield((t36524_a), 2)
                    l36526_th = getfield((t36524_a), 3)
                    t36527_ar = (((t34601_cell[]))(t36522_a))(l36525_vs)
                    t36528_ifr = nothing
                    if (ml_not(t36527_ar))
                        t36529_c = ml_deref(l36523_ths)
                        t36530_ar = PCons(l36526_th, t36529_c)
                        t36531_disc = ml_assign!(l36523_ths, t36530_ar)
                        t36528_ifr = true
                    else
                        t36528_ifr = false
                    end
    return t36528_ifr
end
                l36533_net_ = (((t34988_cell[]))(l36532_f))(t36505_a)
                t36534_ar = ml_deref(l36523_ths)
    return (((t36504_cell[]))(l36533_net_))(t36534_ar)
end)
end
end
    l36404_DEEP_IMP_REWR_MCONV = (t36535_a) -> begin
    @nospecialize t36535_a
        t36536_ar = t450_g(l36393_target_impconv_net_of_thm, t36535_a, l34877_empty_net)
    return (((t36504_cell[]))(t36536_ar))(t36535_a)
end
    t36537_cell = MLRef(nothing)
    t36538_ar = t5809_g("A==>B==>C <=> B==>A==>C")
    t36539_ar = ((t14044_g))(t36538_ar)
    l36540_IMP_SYM = ((l34368_REWR_RULE))(t36539_ar)
    l36541_IMP_EXIST = ((t6377_g))(t11723_g)
    l36547_TRY_GEN = (t36542_a) -> begin
    @nospecialize t36542_a
        return (t36543_a) -> begin
    @nospecialize t36543_a
            t36544_tryr = nothing
            try
                t36544_tryr = (((t6899_g))(t36542_a))(t36543_a)
            catch t36546_exn
                if !(t36546_exn isa MLException); rethrow(); end
                t36545_tryd = false
                if !t36545_tryd
                    if ((t36546_exn) isa HolError)
                        t36544_tryr = t36543_a
                        t36545_tryd = true
                    end
                end
                if !t36545_tryd; rethrow(); end
            end
    return t36544_tryr
end
end
    t36537_cell[] = (t36548_a) -> begin
    @nospecialize t36548_a
        t36549_ar = ((l35399_diminish))(t36548_a)
        t36550_c = (((t301_g))(t36537_cell[]))(t36549_ar)
        t36551_ar = ((l35396_augment))(t36548_a)
        t36552_c = (((t301_g))(t36537_cell[]))(t36551_ar)
    return _C194((t36553_a) -> begin
    @nospecialize t36553_a
            return (t36554_a) -> begin
    @nospecialize t36554_a
                return (t36555_a) -> begin
    @nospecialize t36555_a
                    l36592_f = (t36556_a) -> begin
    @nospecialize t36556_a
                        l36557_th = getfield((t36556_a), 1)
                        l36558_ho = getfield((t36556_a), 2)
                        l36559_new_vars = getfield((t36556_a), 3)
                        t36560_lv = ((t6735_g))(l36557_th)
                        l36561_th1 = getfield((t36560_lv), 1)
                        l36562_th2 = getfield((t36560_lv), 2)
                        t36563_scrut = t36554_a
                        t36564_m = nothing
                        t36565_md = false
                        if !t36565_md
                            if ((t36563_scrut) isa _C190)
                                t36566_lv = ((l34277_UNDISCH_TERM))(l36562_th2)
                                l36567_p = getfield((t36566_lv), 1)
                                l36568_th2_ = getfield((t36566_lv), 2)
                                t36569_cell = MLRef(nothing)
                                t36569_cell[] = (t36570_a) -> begin
    @nospecialize t36570_a
                                    t36571_m = nothing
                                    t36572_md = false
                                    if !t36572_md
                                        if ((t36570_a) isa PNil)
                                            t36573_c = ((l34328_list_of_option))(l36558_ho)
                                            t36574_ar = PCons(l36567_p, t36573_c)
                                            t36571_m = (((l34380_DISCH_IMP_IMP))(t36574_ar))(l36568_th2_)
                                            t36572_md = true
                                        end
                                    end
                                    if !t36572_md
                                        l36576_v = nothing
                                        l36575_vs = nothing
                                        if ((t36570_a) isa PCons)
                                            l36576_v = getfield((t36570_a), :head)
                                            l36575_vs = getfield((t36570_a), :tail)
                                            l36577_th = ((t36569_cell[]))(l36575_vs)
                                            t36578_tryr = nothing
                                            try
                                                t36580_ar = (((t6899_g))(l36576_v))(l36577_th)
                                                t36578_tryr = (((l34368_REWR_RULE))(l36541_IMP_EXIST))(t36580_ar)
                                            catch t36581_exn
                                                if !(t36581_exn isa MLException); rethrow(); end
                                                t36579_tryd = false
                                                if !t36579_tryd
                                                    if ((t36581_exn) isa HolError)
                                                        t36578_tryr = l36577_th
                                                        t36579_tryd = true
                                                    end
                                                end
                                                if !t36579_tryd; rethrow(); end
                                            end
                                            t36571_m = t36578_tryr
                                            t36572_md = true
                                        end
                                    end
                                    if !t36572_md
                                        throw(Match_failure("_none_", 1, -1))
                                    end
    return t36571_m
end
                                t36564_m = ((t36569_cell[]))(l36559_new_vars)
                                t36565_md = true
                            end
                        end
                        if !t36565_md
                            if ((t36563_scrut) isa _C192)
                                t36582_scrut = l36558_ho
                                t36583_m = nothing
                                t36584_md = false
                                if !t36584_md
                                    if ((t36582_scrut) === nothing)
                                        t36583_m = l36561_th1
                                        t36584_md = true
                                    end
                                end
                                if !t36584_md
                                    l36585_h = nothing
                                    if ((t36582_scrut) isa Some)
                                        l36585_h = getfield((t36582_scrut), :value)
                                        t36586_ar = (((t6650_g))(l36585_h))(l36561_th1)
                                        t36583_m = ((l36540_IMP_SYM))(t36586_ar)
                                        t36584_md = true
                                    end
                                end
                                if !t36584_md
                                    throw(Match_failure("impconv.ml", 1754, 16))
                                end
                                l36587_th1_ = t36583_m
                                t36588_scrut = l36559_new_vars
                                t36589_m = nothing
                                t36590_md = false
                                if !t36590_md
                                    if ((t36588_scrut) isa PNil)
                                        t36589_m = l36587_th1_
                                        t36590_md = true
                                    end
                                end
                                if !t36590_md
                                    if ((t36588_scrut) isa PCons)
                                        t36591_ar = (((t450_g))(l36547_TRY_GEN))(l36559_new_vars)
                                        t36589_m = (((l34295_MAP_CONCLUSION))(t36591_ar))(l36587_th1_)
                                        t36590_md = true
                                    end
                                end
                                if !t36590_md
                                    throw(Match_failure("impconv.ml", 1756, 14))
                                end
                                t36564_m = t36589_m
                                t36565_md = true
                            end
                        end
                        if !t36565_md
                            throw(Match_failure("impconv.ml", 1742, 10))
                        end
    return t36564_m
end
                    t36593_ar = ((((l35393_apply))(t36548_a))(t36553_a))(t36555_a)
    return (((t339_g))(l36592_f))(t36593_ar)
end
end
end, t36552_c, t36550_c)
end
    l36617_EXISTSs = (t36595_a) -> begin
    @nospecialize t36595_a
        return (t36596_a) -> begin
    @nospecialize t36596_a
            t36597_lv = t855_g(t36595_a)
            l36598_codom = getfield((t36597_lv), 1)
            l36599_dom = getfield((t36597_lv), 2)
            l36606_f = (t36600_a) -> begin
    @nospecialize t36600_a
                return (t36601_a) -> begin
    @nospecialize t36601_a
                    t36602_ar = t325_g(t36601_a)
                    t36603_ar = ((t2148_g))(t36602_ar)
                    t36604_ar = ml_snd(t36603_ar)
                    t36605_c = vsubst(PCons(t36600_a, NIL), t36604_ar)
    return PCons(t36605_c, t36601_a)
end
end
            t36607_c = t6932_g((l36599_dom, t36596_a))
            t36608_ar = PCons(t36607_c, NIL)
            t36609_scrut = t463_g(l36606_f, t36595_a, t36608_ar)
            t36610_m = nothing
            t36611_md = false
            if !t36611_md
                l36613_h = nothing
                l36612_ps = nothing
                if ((t36609_scrut) isa PCons)
                    l36613_h = getfield((t36609_scrut), :head)
                    l36612_ps = getfield((t36609_scrut), :tail)
                    t36614_ar = ASSUME(l36613_h)
                    t36615_ar = ((t374_g))(l36598_codom)
                    t36616_ar = t842_g(l36612_ps, t36615_ar)
                    t36610_m = t463_g(t6937_g, t36616_ar, t36614_ar)
                    t36611_md = true
                end
            end
            if !t36611_md
                throw(Match_failure("impconv.ml", 1773, 4))
            end
    return t36610_m
end
end
    l36618_LEFT_FORALL_IMP = ((l34368_REWR_RULE))(t11726_g)
    t36619_cell = MLRef(nothing)
    t36619_cell[] = (t36620_a) -> begin
    @nospecialize t36620_a
    return _C194((t36621_a) -> begin
    @nospecialize t36621_a
            return (t36622_a) -> begin
    @nospecialize t36622_a
                t36623_scrut = (t36621_a, t36622_a)
                t36624_m = nothing
                t36625_md = false
                if !t36625_md
                    if (((getfield((t36623_scrut), 1)) isa _C190) && (((getfield((t36623_scrut), 2)) isa Application) && (((getfield((getfield((t36623_scrut), 2)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t36623_scrut), 2)), :fn)), :name)), "?")))))
                        t36626_lv = ((t2149_g))(t36622_a)
                        l36627_vs = getfield((t36626_lv), 1)
                        l36628_b = getfield((t36626_lv), 2)
                        l36629_bs = ((l34297_strip_conj))(l36628_b)
                        l36650_hmatch = (t36630_a) -> begin
    @nospecialize t36630_a
                            l36631_n = getfield((t36630_a), 1)
                            l36632_b = getfield((t36630_a), 2)
                            t36633_ar = ((t1872_g))(l36632_b)
                            t36634_ar = (((t289_g))(t764_g))(l36627_vs)
                            t36635_scrut = t653_g(t36634_ar, t36633_ar)
                            t36636_m = nothing
                            t36637_md = false
                            if !t36637_md
                                if ((getfield((t36635_scrut), 1)) isa PNil)
                                    t36636_m = ml_failwith("EXISTS_CTXIMPCONV")
                                    t36637_md = true
                                end
                            end
                            if !t36637_md
                                l36638_lvs = nothing
                                l36639_lcs = nothing
                                if ((getfield((t36635_scrut), 1)) isa PCons)
                                    l36638_lvs = getfield((t36635_scrut), 1)
                                    l36639_lcs = getfield((t36635_scrut), 2)
                                    t36636_m = (t36640_a) -> begin
    @nospecialize t36640_a
                                        t36641_scrut = ((((t7544_g))(l36639_lcs))(l36632_b))(t36640_a)
                                        t36642_m = nothing
                                        t36643_md = false
                                        if !t36643_md
                                            l36644_i = getfield((t36641_scrut), 2)
                                            l36645_j = getfield((t36641_scrut), 3)
                                            t36646_ar = ((t275_g))(ml_curried(ml_neq, 2))
                                            t36647_ar = t640_g(t36646_ar, l36645_j)
                                            if (ml_eq(t36647_ar, NIL))
                                                t36648_ifr = nothing
                                                if (ml_eq(l36644_i, NIL))
                                                    t36648_ifr = t842_g(l36638_lvs, l36638_lvs)
                                                else
                                                    t36648_ifr = l36644_i
                                                end
                                                t36649_tp = t36648_ifr
                                                t36642_m = (t36649_tp, l36631_n)
                                                t36643_md = true
                                            end
                                        end
                                        if !t36643_md
                                            t36642_m = ml_failwith("EXISTS_CTXIMPCONV")
                                            t36643_md = true
                                        end
                                        if !t36643_md
                                            throw(Match_failure("impconv.ml", 1789, 18))
                                        end
    return t36642_m
end
                                    t36637_md = true
                                end
                            end
                            if !t36637_md
                                throw(Match_failure("impconv.ml", 1785, 12))
                            end
    return t36636_m
end
                        t36651_ar = (((t301_g))(t695_g))(l36650_hmatch)
                        t36652_ar = ((t268_g))(t36651_ar)
                        t36653_ar = (((l34323_mapfilteri))(t36652_ar))(l36629_bs)
                        t36654_lv = (((t34298_cell[]))(t36653_ar))(t36620_a)
                        l36655_s = getfield((t36654_lv), 1)
                        l36656_n = getfield((t36654_lv), 2)
                        t36659_ar = (((t339_g))((t36657_a) -> begin
    @nospecialize t36657_a
                            t36658_tp = t1060_g(t36657_a, l36655_s, t36657_a)
    return (t36658_tp, t36657_a)
end))(l36627_vs)
                        l36660_th = (((l36617_EXISTSs))(t36659_ar))(l36628_b)
                        l36661_th_ = ((l34367_DISCH_HD))(l36660_th)
                        t36662_ar = concl(l36661_th_)
                        t36663_ar = ((t2143_g))(t36662_ar)
                        l36664_h = ml_fst(t36663_ar)
                        t36665_scrut = ((l34297_strip_conj))(l36664_h)
                        t36666_m = nothing
                        t36667_md = false
                        if !t36667_md
                            if ((t36665_scrut) isa PNil)
                                if !(false); ml_assert_failure("impconv.ml", 1799); end
                                t36666_m = nothing
                                t36667_md = true
                            end
                        end
                        if !t36667_md
                            l36668_h = nothing
                            if (((t36665_scrut) isa PCons) && ((getfield((t36665_scrut), :tail)) isa PNil))
                                l36668_h = getfield((t36665_scrut), :head)
                                t36666_m = (((t6650_g))(l34345_T_))(l36660_th)
                                t36667_md = true
                            end
                        end
                        if !t36667_md
                            l36669_hs = nothing
                            if ((t36665_scrut) isa PCons)
                                l36669_hs = t36665_scrut
                                t36670_scrut = t724_g(l36656_n, l36669_hs)
                                t36671_m = nothing
                                t36672_md = false
                                if !t36672_md
                                    l36673_hs1 = nothing
                                    l36675_h_ = nothing
                                    l36674_hs2 = nothing
                                    if ((getfield((t36670_scrut), 2)) isa PCons)
                                        l36673_hs1 = getfield((t36670_scrut), 1)
                                        l36675_h_ = getfield((getfield((t36670_scrut), 2)), :head)
                                        l36674_hs2 = getfield((getfield((t36670_scrut), 2)), :tail)
                                        t36676_c = ml_append_list(l36673_hs1, l36674_hs2)
                                        t36677_ar = PCons(l36675_h_, t36676_c)
                                        t36678_tp = ((t6506_g))(t36677_ar)
                                        t36679_ar = (l36664_h, t36678_tp)
                                        t36680_ar = mk_eq(t36679_ar)
                                        l36681_hs_th = ((t14376_g))(t36680_ar)
                                        t36682_ar = ((t10225_g))(l36681_hs_th)
                                        t36683_ar = ((t5990_g))(t36682_ar)
                                        l36684_th1 = t6333_g(t36683_ar, l36661_th_)
                                        t36685_ar = ((t10225_g))(t11517_g)
                                        t36686_ar = t6333_g(t36685_ar, l36684_th1)
                                        l36687_th2 = t6678_g(t36686_ar)
                                        t36688_ar = (((t339_g))(ml_snd))(l36655_s)
                                        l36689_vs_ = t796_g(l36627_vs, t36688_ar)
                                        l36696_f = (t36690_a) -> begin
    @nospecialize t36690_a
                                            return (t36691_a) -> begin
    @nospecialize t36691_a
                                                t36692_tryr = nothing
                                                try
                                                    t36694_ar = (((t6899_g))(t36690_a))(t36691_a)
                                                    t36692_tryr = ((l36618_LEFT_FORALL_IMP))(t36694_ar)
                                                catch t36695_exn
                                                    if !(t36695_exn isa MLException); rethrow(); end
                                                    t36693_tryd = false
                                                    if !t36693_tryd
                                                        if ((t36695_exn) isa HolError)
                                                            t36692_tryr = t36691_a
                                                            t36693_tryd = true
                                                        end
                                                    end
                                                    if !t36693_tryd; rethrow(); end
                                                end
    return t36692_tryr
end
end
                                        t36671_m = t450_g(l36696_f, l36689_vs_, l36687_th2)
                                        t36672_md = true
                                    end
                                end
                                if !t36672_md
                                    throw(Match_failure("impconv.ml", 1802, 12))
                                end
                                t36666_m = t36671_m
                                t36667_md = true
                            end
                        end
                        if !t36667_md
                            throw(Match_failure("impconv.ml", 1798, 10))
                        end
                        t36624_m = t36666_m
                        t36625_md = true
                    end
                end
                if !t36625_md
                    t36624_m = ml_failwith("EXISTS_CTXIMPCONV")
                    t36625_md = true
                end
                if !t36625_md
                    throw(Match_failure("impconv.ml", 1780, 6))
                end
    return t36624_m
end
end, (t36697_a) -> begin
    @nospecialize t36697_a
            t36698_ar = (((t34581_cell[]))(t36697_a))(t36620_a)
    return ((t36619_cell[]))(t36698_ar)
end, (t36699_a) -> begin
    @nospecialize t36699_a
    return ((t36619_cell[]))(t36620_a)
end)
end
    l36594_EXISTS_CTXIMPCONV = ((t36619_cell[]))(NIL)
    l36700_bind_impmconv = (t36701_a) -> begin
    @nospecialize t36701_a
        return (t36702_a) -> begin
    @nospecialize t36702_a
            return (t36703_a) -> begin
    @nospecialize t36703_a
                t36704_ar = concl(t36703_a)
                t36705_lv = ((t2143_g))(t36704_ar)
                l36706_t1 = getfield((t36705_lv), 1)
                l36707_t2 = getfield((t36705_lv), 2)
                t36708_scrut = t36702_a
                t36709_m = nothing
                t36710_md = false
                if !t36710_md
                    if ((t36708_scrut) isa _C190)
                        t36711_ar = (((t36701_a))(t36702_a))(l36706_t1)
                        t36712_ar = (((t289_g))(t6760_g))(t36703_a)
                        t36709_m = (((t339_g))(t36712_ar))(t36711_ar)
                        t36710_md = true
                    end
                end
                if !t36710_md
                    if ((t36708_scrut) isa _C192)
                        t36713_ar = (((t36701_a))(t36702_a))(l36707_t2)
                        t36714_ar = ((t6760_g))(t36703_a)
                        t36709_m = (((t339_g))(t36714_ar))(t36713_ar)
                        t36710_md = true
                    end
                end
                if !t36710_md
                    throw(Match_failure("impconv.ml", 1820, 2))
                end
    return t36709_m
end
end
end
    t36716_ar = ((l36158_REWRITE_CTXIMPCONV))(NIL)
    t36717_ar = ((t35623_cell[]))(t36716_ar)
    l36718_PRE = ((l35393_apply))(t36717_ar)
    t36719_ar = ((l35742_TOP_DEPTH_CTXIMPCONV))(l36594_EXISTS_CTXIMPCONV)
    l36720_POST = ((t35623_cell[]))(t36719_ar)
    l36715_TARGET_REWRITE_IMPCONV = (t36721_a) -> begin
    @nospecialize t36721_a
        l36739_one_step_sths = (t36722_a) -> begin
    @nospecialize t36722_a
            return (t36723_a) -> begin
    @nospecialize t36723_a
                l36729_pre = (t36724_a) -> begin
    @nospecialize t36724_a
                    return (t36725_a) -> begin
    @nospecialize t36725_a
                        t36726_tryr = nothing
                        try
                            t36726_tryr = ((((l35355_bind_impconv))(l36718_PRE))(t36724_a))(t36725_a)
                        catch t36728_exn
                            if !(t36728_exn isa MLException); rethrow(); end
                            t36727_tryd = false
                            if !t36727_tryd
                                if ((t36728_exn) isa _E1)
                                    t36726_tryr = t36725_a
                                    t36727_tryd = true
                                end
                            end
                            if !t36727_tryd; rethrow(); end
                        end
    return t36726_tryr
end
end
                l36731_post = (t36730_a) -> begin
    @nospecialize t36730_a
    return (((l35590_bind_ctximpconv))(l36720_POST))(t36730_a)
end
                t36732_ar = (((t301_g))(t36350_cell[]))(t36537_cell[])
                l36733_f = (((t301_g))(t36732_ar))(l36404_DEEP_IMP_REWR_MCONV)
                t36734_ar = (((l36729_pre))(t36722_a))(t36723_a)
                t36735_ar = ((l36733_f))(t36721_a)
                t36736_ar = ((l35393_apply))(t36735_ar)
                t36737_ar = ((((l36700_bind_impmconv))(t36736_ar))(t36722_a))(t36734_ar)
                t36738_ar = ((l36731_post))(t36722_a)
    return (((t339_g))(t36738_ar))(t36737_ar)
end
end
        l36743_flat = (t36740_a) -> begin
    @nospecialize t36740_a
            t36741_ar = ((t1090_g))(l34442_thm_lt)
            t36742_ar = t450_g(t36741_ar, t36740_a, NIL)
    return t906_g(t36742_ar)
end
    return (t36744_a) -> begin
    @nospecialize t36744_a
            return (t36745_a) -> begin
    @nospecialize t36745_a
                return (t36746_a) -> begin
    @nospecialize t36746_a
                    t36747_cell = MLRef(nothing)
                    t36747_cell[] = (t36748_a) -> begin
    @nospecialize t36748_a
                        t36749_ar = ((l36739_one_step_sths))(t36745_a)
                        t36750_ar = t1110_g(l34442_thm_lt)
                        t36751_ar = (((t301_g))(t36750_ar))(t36749_ar)
                        t36752_ar = (((t339_g))(t36751_ar))(t36748_a)
                        l36753_pool = ((l36743_flat))(t36752_ar)
                        l36755_sel = (t36754_a) -> begin
    @nospecialize t36754_a
    return (((l35340_imp_conv_outcome))(t36754_a))(t36745_a)
end
                        l36761_is_one_sol = (t36756_a) -> begin
    @nospecialize t36756_a
                            t36757_ar = ((l34808_fo_term_match))(NIL)
                            t36758_ar = (((t301_g))(t416_g))(t2046_g)
                            t36759_ar = (((t301_g))(t36758_ar))(t416_g)
                            t36760_ar = t301_g(t36759_ar, t36757_ar, t36756_a)
    return (((t301_g))(t36760_ar))(l36755_sel)
end
                        l36763_is_sol = (t36762_a) -> begin
    @nospecialize t36762_a
    return ((((t695_g))(l36761_is_one_sol))(t36744_a))(t36762_a)
end
                        t36764_tryr = nothing
                        try
                            t36766_ar = t684_g(l36763_is_sol, l36753_pool)
                            t36764_tryr = ((((l35590_bind_ctximpconv))(l36720_POST))(t36745_a))(t36766_ar)
                        catch t36767_exn
                            if !(t36767_exn isa MLException); rethrow(); end
                            t36765_tryd = false
                            if !t36765_tryd
                                t36768_scrut = l36753_pool
                                t36769_m = nothing
                                t36770_md = false
                                if !t36770_md
                                    if ((t36768_scrut) isa PNil)
                                        t36769_m = ml_failwith("TARGET_REWRITE_IMPCONV: no path found")
                                        t36770_md = true
                                    end
                                end
                                if !t36770_md
                                    if ((t36768_scrut) isa PCons)
                                        t36771_ar = (((l35590_bind_ctximpconv))(l36720_POST))(t36745_a)
                                        t36772_ar = (((t339_g))(t36771_ar))(l36753_pool)
                                        t36769_m = ((t36747_cell[]))(t36772_ar)
                                        t36770_md = true
                                    end
                                end
                                if !t36770_md
                                    throw(Match_failure("impconv.ml", 1854, 10))
                                end
                                t36764_tryr = t36769_m
                                t36765_tryd = true
                            end
                            if !t36765_tryd; rethrow(); end
                        end
    return t36764_tryr
end
                    t36773_c = ((l34349_IMP_REFL))(t36746_a)
                    t36774_ar = PCons(t36773_c, NIL)
    return ((t36747_cell[]))(t36774_ar)
end
end
end
end
    l36775_TARGET_REWRITE_TAC = (t36776_a) -> begin
    @nospecialize t36776_a
        return (t36777_a) -> begin
    @nospecialize t36777_a
            t36778_ar = (((t339_g))(l36160_preprocess))(t36776_a)
            l36779_sths_ = t708_g(t36778_ar)
            l36780_ths = ((l36160_preprocess))(t36777_a)
            l36781__ = l35368_THEN_IMPCONV
            t36782_ar = ((l36158_REWRITE_CTXIMPCONV))(l36780_ths)
            t36783_ar = ((l35410_imp_conv_of_ctx_imp_conv))(t36782_ar)
            t36784_ar = (((t339_g))(l35933_patterns_of_thm))(l36780_ths)
            t36785_ar = (((l36715_TARGET_REWRITE_IMPCONV))(l36779_sths_))(t36784_ar)
            t36786_ar = (((l36781__))(t36785_ar))(t36783_ar)
            t36787_ar = ((l35384_IMPCONV_TAC))(t36786_ar)
    return ((l34340_fail_if_unchanged))(t36787_ar)
end
end
    t36789_ar = ((l35742_TOP_DEPTH_CTXIMPCONV))(l36594_EXISTS_CTXIMPCONV)
    t36790_ar = ((l35780_CTXIMPCONV_TAC))(t36789_ar)
    l36788_HINT_EXISTS_TAC = ((l34340_fail_if_unchanged))(t36790_ar)
    t36791_lv = (l36161_IMP_REWRITE_TAC, l36775_TARGET_REWRITE_TAC, l36788_HINT_EXISTS_TAC, l36167_SEQ_IMP_REWRITE_TAC, l36208_CASE_REWRITE_TAC)
    l36792_IMP_REWRITE_TAC = getfield((t36791_lv), 1)
    l36793_TARGET_REWRITE_TAC = getfield((t36791_lv), 2)
    l36794_HINT_EXISTS_TAC = getfield((t36791_lv), 3)
    l36795_SEQ_IMP_REWRITE_TAC = getfield((t36791_lv), 4)
    l36796_CASE_REWRITE_TAC = getfield((t36791_lv), 5)
    (l36792_IMP_REWRITE_TAC, l36793_TARGET_REWRITE_TAC, l36794_HINT_EXISTS_TAC, l36795_SEQ_IMP_REWRITE_TAC, l36796_CASE_REWRITE_TAC)
end
const t36797_g = getfield(t34270_initres, 1)
const t36798_g = getfield(t34270_initres, 2)
const t36799_g = getfield(t34270_initres, 3)
const t36800_g = getfield(t34270_initres, 4)
const t36801_g = getfield(t34270_initres, 5)
# source impconv.ml:1883:968811
