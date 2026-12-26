# Generated from HOL Light source `simp.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# Type and constructor declarations from simp.ml
mutable struct _C27
    f1;
    f2;
end
ml_tag(::_C27) = 1000000
ml_fields(x::_C27) = (x.f1, x.f2)
mutable struct _C28
    f1;
    f2;
    f3;
    f4;
end
ml_tag(::_C28) = 1000000
ml_fields(x::_C28) = (x.f1, x.f2, x.f3, x.f4)
mutable struct _E29 <: MLException
    f1;
end
ml_tag(::_E29) = 1000003
ml_fields(x::_E29) = (x.f1)
# source simp.ml:16:296408
# source simp.ml:22:296676
const t10225_g = let
    ((t8158_g))(t5818_g)
end
# source simp.ml:24:296710
const t10226_g = let
    t10227_ar = (((t301_g))(t5818_g))(ml_snd)
    t10228_ar = (((t301_g))(t10227_ar))(t2143_g)
    ((t8158_g))(t10228_ar)
end
# source simp.ml:31:297088
function t10229_g(t10230_a, t10231_a)
    Base.Experimental.@force_compile
    @nospecialize t10230_a
    @nospecialize t10231_a
    l10232_basic_conv = ((t10225_g))(t10231_a)
    return (t10233_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10233_a
        l10234_thm = ((l10232_basic_conv))(t10233_a)
        t10235_ar = concl(l10234_thm)
        t10236_lv = dest_eq(t10235_ar)
        l10237_l = getfield((t10236_lv), 1)
        l10238_r = getfield((t10236_lv), 2)
        t10239_ifr = nothing
        if ((((t10230_a))(l10237_l))(l10238_r))
            t10239_ifr = l10234_thm
        else
            t10239_ifr = ml_failwith("ORDERED_REWR_CONV: wrong orientation")
        end
    return t10239_ifr
end
end
function t10229_g(t10240_a)
    Base.Experimental.@force_compile
    @nospecialize t10240_a
    return (t10241_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10241_a
        return t10229_g(t10240_a, t10241_a)
end
end
# source simp.ml:39:297317
function t10242_g(t10243_a, t10244_a)
    Base.Experimental.@force_compile
    @nospecialize t10243_a
    @nospecialize t10244_a
    l10245_basic_conv = ((t10226_g))(t10244_a)
    return (t10246_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10246_a
        l10247_thm = ((l10245_basic_conv))(t10246_a)
        t10248_ar = concl(l10247_thm)
        t10249_ar = rand(t10248_ar)
        t10250_lv = dest_eq(t10249_ar)
        l10251_l = getfield((t10250_lv), 1)
        l10252_r = getfield((t10250_lv), 2)
        t10253_ifr = nothing
        if ((((t10243_a))(l10251_l))(l10252_r))
            t10253_ifr = l10247_thm
        else
            t10253_ifr = ml_failwith("ORDERED_IMP_REWR_CONV: wrong orientation")
        end
    return t10253_ifr
end
end
function t10242_g(t10254_a)
    Base.Experimental.@force_compile
    @nospecialize t10254_a
    return (t10255_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10255_a
        return t10242_g(t10254_a, t10255_a)
end
end
# source simp.ml:65:298925
const t10256_g = let
    t10257_cell = MLRef(nothing)
    t10257_cell[] = (t10258_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10258_a
        return (t10259_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10259_a
            return (t10260_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10260_a
                t10261_ifr = nothing
                if (ml_eq(t10259_a, NIL))
                    t10261_ifr = false
                else
                    t10262_ifr = nothing
                    if (ml_eq(t10260_a, NIL))
                        t10262_ifr = true
                    else
                        l10263_h1 = t325_g(t10259_a)
                        l10264_h2 = t325_g(t10260_a)
                        t10265_bl = (((t10258_a))(l10263_h1))(l10264_h2)
                        t10266_br = true
                        if !(t10265_bl)
                            t10267_bl = ml_eq(l10263_h1, l10264_h2)
                            t10268_br = false
                            if t10267_bl
                                t10269_ar = t332_g(t10260_a)
                                t10270_ar = t332_g(t10259_a)
                                t10268_br = ((((t10257_cell[]))(t10258_a))(t10270_ar))(t10269_ar)
                            end
                            t10266_br = t10268_br
                        end
                        t10262_ifr = t10266_br
                    end
                    t10261_ifr = t10262_ifr
                end
    return t10261_ifr
end
end
end
    t10271_cell = MLRef(nothing)
    t10271_cell[] = (t10272_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10272_a
        return (t10273_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10273_a
            return (t10274_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10274_a
                t10275_lv = ((t1829_g))(t10273_a)
                l10276_f1 = getfield((t10275_lv), 1)
                l10277_args1 = getfield((t10275_lv), 2)
                t10278_lv = ((t1829_g))(t10274_a)
                l10279_f2 = getfield((t10278_lv), 1)
                l10280_args2 = getfield((t10278_lv), 2)
                t10281_ifr = nothing
                if (ml_eq(l10276_f1, l10279_f2))
                    t10282_ar = ((t10271_cell[]))(l10276_f1)
                    t10281_ifr = ((((t10257_cell[]))(t10282_ar))(l10277_args1))(l10280_args2)
                else
                    t10283_ifr = nothing
                    if (ml_eq(l10279_f2, t10272_a))
                        t10283_ifr = false
                    else
                        t10284_ifr = nothing
                        if (ml_eq(l10276_f1, t10272_a))
                            t10284_ifr = true
                        else
                            t10284_ifr = ml_gt(l10276_f1, l10279_f2)
                        end
                        t10283_ifr = t10284_ifr
                    end
                    t10281_ifr = t10283_ifr
                end
    return t10281_ifr
end
end
end
    t10285_ar = t5809_g("T")
    ((t10271_cell[]))(t10285_ar)
end
# source simp.ml:91:300047
function t10286_g(t10287_a, t10288_a)
    Base.Experimental.@force_compile
    @nospecialize t10287_a
    @nospecialize t10288_a
    l10289_tm = concl(t10288_a)
    t10290_ar = hyp(t10288_a)
    l10291_lconsts = freesl(t10290_ar)
    t10292_ar = ((t7544_g))(l10291_lconsts)
    l10293_matchable = (((t301_g))(t416_g))(t10292_ar)
    t10294_scrut = l10289_tm
    t10295_m = nothing
    t10296_md = false
    if !t10296_md
        l10302_l = nothing
        l10297_x = nothing
        l10300_v = nothing
        l10298_s = nothing
        l10299_ty = nothing
        l10301_x_ = nothing
        l10303_v_ = nothing
        if (((t10294_scrut) isa Application) && (((getfield((t10294_scrut), :fn)) isa Application) && ((((getfield((getfield((t10294_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t10294_scrut), :fn)), :fn)), :name)), "="))) && (((getfield((getfield((t10294_scrut), :fn)), :arg)) isa Abstraction) && (((getfield((getfield((getfield((t10294_scrut), :fn)), :arg)), :body)) isa Application) && ((getfield((getfield((getfield((getfield((t10294_scrut), :fn)), :arg)), :body)), :fn)) isa Variable))))))
            l10302_l = getfield((getfield((t10294_scrut), :fn)), :arg)
            l10297_x = getfield((getfield((getfield((t10294_scrut), :fn)), :arg)), :binder)
            l10300_v = getfield((getfield((getfield((getfield((t10294_scrut), :fn)), :arg)), :body)), :fn)
            l10298_s = getfield((getfield((getfield((getfield((getfield((t10294_scrut), :fn)), :arg)), :body)), :fn)), :name)
            l10299_ty = getfield((getfield((getfield((getfield((getfield((t10294_scrut), :fn)), :arg)), :body)), :fn)), :ty)
            l10301_x_ = getfield((getfield((getfield((getfield((t10294_scrut), :fn)), :arg)), :body)), :arg)
            l10303_v_ = getfield((t10294_scrut), :arg)
            t10304_bl = ml_eq(l10301_x_, l10297_x)
            t10305_br = false
            if t10304_bl
                t10306_bl = ml_eq(l10303_v_, l10300_v)
                t10307_br = false
                if t10306_bl
                    t10308_ar = ml_eq(l10297_x, l10300_v)
                    t10307_br = ml_not(t10308_ar)
                end
                t10305_br = t10307_br
            end
            if (t10305_br)
                l10320_conv = (t10309_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10309_a
                    t10310_scrut = t10309_a
                    t10311_m = nothing
                    t10312_md = false
                    if !t10312_md
                        l10313_y = nothing
                        l10314_t = nothing
                        l10315_y_ = nothing
                        if (((t10310_scrut) isa Abstraction) && ((getfield((t10310_scrut), :body)) isa Application))
                            l10313_y = getfield((t10310_scrut), :binder)
                            l10314_t = getfield((getfield((t10310_scrut), :body)), :fn)
                            l10315_y_ = getfield((getfield((t10310_scrut), :body)), :arg)
                            t10316_bl = ml_eq(l10313_y, l10315_y_)
                            t10317_br = false
                            if t10316_bl
                                t10318_ar = t2027_g(l10313_y, l10314_t)
                                t10317_br = ml_not(t10318_ar)
                            end
                            if (t10317_br)
                                t10319_ar = ((((t7544_g))(NIL))(l10300_v))(l10314_t)
                                t10311_m = (((t7437_g))(t10319_ar))(t10288_a)
                                t10312_md = true
                            end
                        end
                    end
                    if !t10312_md
                        t10311_m = ml_failwith("REWR_CONV (ETA_AX special case)")
                        t10312_md = true
                    end
                    if !t10312_md
                        throw(Match_failure("simp.ml", 99, 10))
                    end
    return t10311_m
end
                t10295_m = (((t2472_g))(l10291_lconsts))((l10302_l, (1, l10320_conv)))
                t10296_md = true
            end
        end
    end
    if !t10296_md
        l10321_l = nothing
        l10322_r = nothing
        if (((t10294_scrut) isa Application) && (((getfield((t10294_scrut), :fn)) isa Application) && (((getfield((getfield((t10294_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t10294_scrut), :fn)), :fn)), :name)), "=")))))
            l10321_l = getfield((getfield((t10294_scrut), :fn)), :arg)
            l10322_r = getfield((t10294_scrut), :arg)
            t10323_bl = t10287_a
            t10324_br = false
            if t10323_bl
                t10324_br = t2027_g(l10321_l, l10322_r)
            end
            t10325_ifr = nothing
            if (t10324_br)
                l10326_th_ = ((t6490_g))(t10288_a)
                t10327_tp = ((t10225_g))(l10326_th_)
                t10328_tp = (1, t10327_tp)
                t10329_ar = (l10321_l, t10328_tp)
                t10325_ifr = (((t2472_g))(l10291_lconsts))(t10329_ar)
            else
                t10330_bl = t10287_a
                t10331_br = false
                if t10330_bl
                    t10332_bl = (((l10293_matchable))(l10321_l))(l10322_r)
                    t10333_br = false
                    if t10332_bl
                        t10333_br = (((l10293_matchable))(l10322_r))(l10321_l)
                    end
                    t10331_br = t10333_br
                end
                t10334_ifr = nothing
                if (t10331_br)
                    t10335_tp = t10229_g(t10256_g, t10288_a)
                    t10336_tp = (1, t10335_tp)
                    t10337_ar = (l10321_l, t10336_tp)
                    t10334_ifr = (((t2472_g))(l10291_lconsts))(t10337_ar)
                else
                    t10338_tp = ((t10225_g))(t10288_a)
                    t10339_tp = (1, t10338_tp)
                    t10340_ar = (l10321_l, t10339_tp)
                    t10334_ifr = (((t2472_g))(l10291_lconsts))(t10340_ar)
                end
                t10325_ifr = t10334_ifr
            end
            t10295_m = t10325_ifr
            t10296_md = true
        end
    end
    if !t10296_md
        l10341_t = nothing
        l10342_l = nothing
        l10343_r = nothing
        if (((t10294_scrut) isa Application) && (((getfield((t10294_scrut), :fn)) isa Application) && (((getfield((t10294_scrut), :arg)) isa Application) && (((getfield((getfield((t10294_scrut), :arg)), :fn)) isa Application) && (((getfield((getfield((getfield((t10294_scrut), :arg)), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t10294_scrut), :arg)), :fn)), :fn)), :name)), "=")))))))
            l10341_t = getfield((getfield((t10294_scrut), :fn)), :arg)
            l10342_l = getfield((getfield((getfield((t10294_scrut), :arg)), :fn)), :arg)
            l10343_r = getfield((getfield((t10294_scrut), :arg)), :arg)
            t10344_bl = t10287_a
            t10345_br = false
            if t10344_bl
                t10345_br = t2027_g(l10342_l, l10343_r)
            end
            t10346_ifr = nothing
            if (t10345_br)
                t10347_ar = t6678_g(t10288_a)
                t10348_ar = ((t6490_g))(t10347_ar)
                l10349_th_ = (((t6650_g))(l10341_t))(t10348_ar)
                t10350_tp = ((t10226_g))(l10349_th_)
                t10351_tp = (3, t10350_tp)
                t10352_ar = (l10342_l, t10351_tp)
                t10346_ifr = (((t2472_g))(l10291_lconsts))(t10352_ar)
            else
                t10353_bl = t10287_a
                t10354_br = false
                if t10353_bl
                    t10355_bl = (((l10293_matchable))(l10342_l))(l10343_r)
                    t10356_br = false
                    if t10355_bl
                        t10356_br = (((l10293_matchable))(l10343_r))(l10342_l)
                    end
                    t10354_br = t10356_br
                end
                t10357_ifr = nothing
                if (t10354_br)
                    t10358_tp = t10242_g(t10256_g, t10288_a)
                    t10359_tp = (3, t10358_tp)
                    t10360_ar = (l10342_l, t10359_tp)
                    t10357_ifr = (((t2472_g))(l10291_lconsts))(t10360_ar)
                else
                    t10361_tp = ((t10226_g))(t10288_a)
                    t10362_tp = (3, t10361_tp)
                    t10363_ar = (l10342_l, t10362_tp)
                    t10357_ifr = (((t2472_g))(l10291_lconsts))(t10363_ar)
                end
                t10346_ifr = t10357_ifr
            end
            t10295_m = t10346_ifr
            t10296_md = true
        end
    end
    if !t10296_md
        throw(Match_failure("simp.ml", 95, 2))
    end
    return t10295_m
end
function t10286_g(t10364_a)
    Base.Experimental.@force_compile
    @nospecialize t10364_a
    return (t10365_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10365_a
        return t10286_g(t10364_a, t10365_a)
end
end
# source simp.ml:123:301492
function t10366_g(t10367_a, t10368_a, t10369_a)
    Base.Experimental.@force_compile
    @nospecialize t10367_a
    @nospecialize t10368_a
    @nospecialize t10369_a
    return ((((t2472_g))(NIL))((t10367_a, (2, t10368_a))))(t10369_a)
end
function t10366_g(t10370_a)
    Base.Experimental.@force_compile
    @nospecialize t10370_a
    return (t10371_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10371_a
        return (t10372_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10372_a
        return t10366_g(t10370_a, t10371_a, t10372_a)
end
end
end
# source simp.ml:130:301799
function t10373_g(t10374_a, t10375_a)
    Base.Experimental.@force_compile
    @nospecialize t10374_a
    @nospecialize t10375_a
    t10376_tp = concl(t10374_a)
    t10377_ar = (t10376_tp, 0)
    t10384_lv = t441_g((t10378_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10378_a
        l10379_tm = getfield((t10378_a), 1)
        l10380_m = getfield((t10378_a), 2)
        t10381_tp = ml_iadd(l10380_m, 1)
        t10382_ar = ((t2143_g))(l10379_tm)
        t10383_tp = ml_snd(t10382_ar)
    return (t10383_tp, t10381_tp)
end, t10377_ar)
    l10385_conc = getfield((t10384_lv), 1)
    l10386_n = getfield((t10384_lv), 2)
    t10387_ifr = nothing
    if (ml_eq(l10386_n, 0))
        t10387_ifr = ml_failwith("net_of_cong: Non-implicational congruence")
    else
        l10388_pat = ((t5818_g))(l10385_conc)
        t10389_ar = (((t431_g))(l10386_n))(rand)
        t10390_ar = (((t301_g))(t5817_g))(t10389_ar)
        l10391_conv = (((t8159_g))(t10390_ar))(t10374_a)
        t10387_ifr = ((((t2472_g))(NIL))((l10388_pat, (4, l10391_conv))))(t10375_a)
    end
    return t10387_ifr
end
function t10373_g(t10392_a)
    Base.Experimental.@force_compile
    @nospecialize t10392_a
    return (t10393_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10393_a
        return t10373_g(t10392_a, t10393_a)
end
end
# source simp.ml:146:302733
const t10394_g = let
    t10395_ar = t5809_g("p ==> q ==> r <=> p /\\ q ==> r")
    t10396_ar = t10223_g(t10395_ar)
    l10397_IMP_CONJ_CONV = ((t10225_g))(t10396_ar)
    t10398_ar = t5809_g("(!x. P x ==> Q) <=> (?x. P x) ==> Q")
    t10399_ar = t10223_g(t10398_ar)
    l10400_cnv = ((t10225_g))(t10399_ar)
    l10404_IMP_EXISTS_RULE = (t10401_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10401_a
        return (t10402_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10402_a
            t10403_ar = (((t6899_g))(t10401_a))(t10402_a)
    return t6333_g(l10400_cnv, t10403_ar)
end
end
    l10422_collect_condition = (t10405_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10405_a
        return (t10406_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10406_a
            t10407_ar = hyp(t10406_a)
            l10408_conds = t796_g(t10407_ar, t10405_a)
            t10409_ifr = nothing
            if (ml_eq(l10408_conds, NIL))
                t10409_ifr = t10406_a
            else
                l10410_jth = t450_g(t6650_g, l10408_conds, t10406_a)
                t10411_ar = ((t5947_g))(l10397_IMP_CONJ_CONV)
                l10412_kth = t6333_g(t10411_ar, l10410_jth)
                t10413_ar = concl(l10412_kth)
                t10414_lv = ((t2143_g))(t10413_ar)
                l10415_cond = getfield((t10414_lv), 1)
                l10416_eqn = getfield((t10414_lv), 2)
                t10417_ar = freesl(t10405_a)
                t10418_ar = frees(l10416_eqn)
                t10419_ar = frees(l10415_cond)
                t10420_ar = t796_g(t10419_ar, t10418_ar)
                l10421_fvs = t796_g(t10420_ar, t10417_ar)
                t10409_ifr = t450_g(l10404_IMP_EXISTS_RULE, l10421_fvs, l10412_kth)
            end
    return t10409_ifr
end
end
    t10423_cell = MLRef(nothing)
    t10423_cell[] = (t10424_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10424_a
        return (t10425_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10425_a
            return (t10426_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10426_a
                return (t10427_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10427_a
                    l10428_tm = concl(t10426_a)
                    t10429_ifr = nothing
                    if (((t2144_g))(l10428_tm))
                        t10430_ar = ((t6839_g))(t10426_a)
                        t10429_ifr = (((((t10423_cell[]))(t10424_a))(t10425_a))(t10430_ar))(t10427_a)
                    else
                        t10431_ifr = nothing
                        if (((t2139_g))(l10428_tm))
                            t10432_ar = ((t6576_g))(t10426_a)
                            t10433_ar = (((((t10423_cell[]))(t10424_a))(t10425_a))(t10432_ar))(t10427_a)
                            t10434_ar = ((t6550_g))(t10426_a)
                            t10431_ifr = (((((t10423_cell[]))(t10424_a))(t10425_a))(t10434_ar))(t10433_ar)
                        else
                            t10435_bl = ((t2142_g))(l10428_tm)
                            t10436_br = false
                            if t10435_bl
                                t10436_br = t10425_a
                            end
                            t10437_ifr = nothing
                            if (t10436_br)
                                t10438_ar = t6678_g(t10426_a)
                                t10437_ifr = (((((t10423_cell[]))(t10424_a))(t10425_a))(t10438_ar))(t10427_a)
                            else
                                t10439_ifr = nothing
                                if (is_eq(l10428_tm))
                                    t10440_ifr = nothing
                                    if (t10425_a)
                                        t10440_ifr = (((l10422_collect_condition))(t10424_a))(t10426_a)
                                    else
                                        t10440_ifr = t10426_a
                                    end
                                    t10441_c = t10440_ifr
                                    t10439_ifr = PCons(t10441_c, t10427_a)
                                else
                                    t10442_ifr = nothing
                                    if (t2153_g(l10428_tm))
                                        t10443_ar = ((t7204_g))(t10426_a)
                                        l10444_ths = (((((t10423_cell[]))(t10424_a))(t10425_a))(t10443_ar))(t10427_a)
                                        t10445_ar = rand(l10428_tm)
                                        t10446_ifr = nothing
                                        if (is_eq(t10445_ar))
                                            t10447_ar = ((t6377_g))(t10426_a)
                                            t10448_ar = ((t7204_g))(t10447_ar)
                                            t10446_ifr = (((((t10423_cell[]))(t10424_a))(t10425_a))(t10448_ar))(l10444_ths)
                                        else
                                            t10446_ifr = l10444_ths
                                        end
                                        t10442_ifr = t10446_ifr
                                    else
                                        t10449_ar = ((t6490_g))(t10426_a)
                                        t10442_ifr = (((((t10423_cell[]))(t10424_a))(t10425_a))(t10449_ar))(t10427_a)
                                    end
                                    t10439_ifr = t10442_ifr
                                end
                                t10437_ifr = t10439_ifr
                            end
                            t10431_ifr = t10437_ifr
                        end
                        t10429_ifr = t10431_ifr
                    end
    return t10429_ifr
end
end
end
end
    (t10450_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10450_a
        return (t10451_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10451_a
            return (t10452_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10452_a
                t10453_ar = hyp(t10451_a)
    return (((((t10423_cell[]))(t10453_ar))(t10450_a))(t10451_a))(t10452_a)
end
end
end
end
# source simp.ml:183:304345
function t10454_g(t10455_a, t10456_a)
    Base.Experimental.@force_compile
    @nospecialize t10455_a
    @nospecialize t10456_a
    l10457_pconvs = (((t2596_g))(t10456_a))(t10455_a)
    t10458_tryr = nothing
    try
        t10458_tryr = t695_g((t10460_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10460_a
            l10461_cnv = getfield((t10460_a), 2)
    return ((l10461_cnv))(t10456_a)
end, l10457_pconvs)
    catch t10462_exn
        if !(t10462_exn isa MLException); rethrow(); end
        t10459_tryd = false
        if !t10459_tryd
            if ((t10462_exn) isa HolError)
                t10458_tryr = ml_failwith("REWRITES_CONV")
                t10459_tryd = true
            end
        end
        if !t10459_tryd; rethrow(); end
    end
    return t10458_tryr
end
function t10454_g(t10463_a)
    Base.Experimental.@force_compile
    @nospecialize t10463_a
    return (t10464_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10464_a
        return t10454_g(t10463_a, t10464_a)
end
end
# source simp.ml:194:304898
# source simp.ml:196:304953
function t10465_g(t10466_a, t10467_a)
    Base.Experimental.@force_compile
    @nospecialize t10466_a
    @nospecialize t10467_a
    t10468_cell = MLRef(nothing)
    t10468_cell[] = (t10469_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10469_a
        l10470_apply = ((t10466_a))(t10469_a)
        l10473_augment = (t10471_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10471_a
            t10472_ar = (((t10467_a))(t10469_a))(t10471_a)
    return ((t10468_cell[]))(t10472_ar)
end
    return _C27(l10470_apply, l10473_augment)
end
    return t10468_cell[]
end
function t10465_g(t10474_a)
    Base.Experimental.@force_compile
    @nospecialize t10474_a
    return (t10475_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10475_a
        return t10465_g(t10474_a, t10475_a)
end
end
# source simp.ml:203:305154
function t10476_g(t10477_a, t10478_a)
    Base.Experimental.@force_compile
    @nospecialize t10477_a
    @nospecialize t10478_a
    l10479_aug = nothing
    if ((t10477_a) isa _C27)
        l10479_aug = getfield((t10477_a), :f2)
    else
        throw(Match_failure("simp.ml", 203, 27))
    end
    return ((l10479_aug))(t10478_a)
end
function t10476_g(t10480_a)
    Base.Experimental.@force_compile
    @nospecialize t10480_a
    if !(((t10480_a) isa _C27))
        throw(Match_failure("simp.ml", 203, 27))
    end
    return (t10481_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10481_a
        return t10476_g(t10480_a, t10481_a)
end
end
# source simp.ml:205:305200
function t10482_g(t10483_a, t10484_a)
    Base.Experimental.@force_compile
    @nospecialize t10483_a
    @nospecialize t10484_a
    l10485_conv = nothing
    if ((t10483_a) isa _C27)
        l10485_conv = getfield((t10483_a), :f1)
    else
        throw(Match_failure("simp.ml", 205, 33))
    end
    return ((l10485_conv))(t10484_a)
end
function t10482_g(t10486_a)
    Base.Experimental.@force_compile
    @nospecialize t10486_a
    if !(((t10486_a) isa _C27))
        throw(Match_failure("simp.ml", 205, 33))
    end
    return (t10487_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10487_a
        return t10482_g(t10486_a, t10487_a)
end
end
# source simp.ml:217:305970
const t10488_g = let
    l10489_t_tm = t5809_g("T")
    t10490_cell = MLRef(nothing)
    t10490_cell[] = (t10491_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10491_a
        return (t10492_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10492_a
            l10493_tm = concl(t10491_a)
            t10494_ifr = nothing
            if (((t2144_g))(l10493_tm))
                t10495_ar = ((t6839_g))(t10491_a)
                t10494_ifr = (((t10490_cell[]))(t10495_ar))(t10492_a)
            else
                t10496_ifr = nothing
                if (((t2139_g))(l10493_tm))
                    t10497_ar = ((t6576_g))(t10491_a)
                    t10498_ar = (((t10490_cell[]))(t10497_ar))(t10492_a)
                    t10499_ar = ((t6550_g))(t10491_a)
                    t10496_ifr = (((t10490_cell[]))(t10499_ar))(t10498_ar)
                else
                    t10500_bl = ((t2142_g))(l10493_tm)
                    t10501_br = true
                    if !(t10500_bl)
                        t10501_br = ml_eq(l10493_tm, l10489_t_tm)
                    end
                    t10502_ifr = nothing
                    if (t10501_br)
                        t10502_ifr = t10492_a
                    else
                        t10502_ifr = PCons(t10491_a, t10492_a)
                    end
                    t10496_ifr = t10502_ifr
                end
                t10494_ifr = t10496_ifr
            end
    return t10494_ifr
end
end
    t10503_cell = MLRef(nothing)
    t10503_cell[] = (t10504_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10504_a
        return (t10505_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10505_a
            return (t10506_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10506_a
                l10509_i = t10506_a
                l10507_bcs = getfield((t10506_a), 1)
                l10508_insts = getfield((t10506_a), 2)
                return (t10510_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10510_a
                    t10511_scrut = t10510_a
                    t10512_m = nothing
                    t10513_md = false
                    if !t10513_md
                        if ((t10511_scrut) isa PNil)
                            t10512_m = l10509_i
                            t10513_md = true
                        end
                    end
                    if !t10513_md
                        l10515_c = nothing
                        l10514_ocjs = nothing
                        if ((t10511_scrut) isa PCons)
                            l10515_c = getfield((t10511_scrut), :head)
                            l10514_ocjs = getfield((t10511_scrut), :tail)
                            l10516_c_ = (((t7366_g))(l10509_i))(l10515_c)
                            t10517_ar = frees(l10516_c_)
                            l10518_lconsts = t796_g(t10517_ar, t10505_a)
                            t10512_m = t695_g((t10519_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10519_a
                                t10520_ar = concl(t10519_a)
                                t10521_lv = ((((t7544_g))(l10518_lconsts))(l10516_c_))(t10520_ar)
                                l10522_bcs_ = getfield((t10521_lv), 1)
                                l10523_insts_ = getfield((t10521_lv), 2)
                                l10524_tyin = getfield((t10521_lv), 3)
                                t10528_ifr = nothing
                                if (t620_g((t10525_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10525_a
                                    l10526_ty = getfield((t10525_a), 1)
                                    l10527_v = getfield((t10525_a), 2)
    return ml_neq(l10526_ty, l10527_v)
end, l10524_tyin))
                                    t10528_ifr = t266_g(nothing)
                                else
                                    t10529_tp = ml_append_list(l10523_insts_, l10508_insts)
                                    t10530_tp = ml_append_list(l10522_bcs_, l10507_bcs)
                                    t10531_ar = (t10530_tp, t10529_tp, NIL)
                                    t10528_ifr = (((((t10503_cell[]))(t10504_a))(t10505_a))(t10531_ar))(l10514_ocjs)
                                end
    return t10528_ifr
end, t10504_a)
                            t10513_md = true
                        end
                    end
                    if !t10513_md
                        throw(Match_failure("simp.ml", 226, 4))
                    end
    return t10512_m
end
end
end
end
    t10532_cell = MLRef(nothing)
    t10532_cell[] = (t10533_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10533_a
        return (t10534_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10534_a
            t10535_ifr = nothing
            if (((t2139_g))(t10534_a))
                t10536_ar = rand(t10534_a)
                t10537_ar = (((t10532_cell[]))(t10533_a))(t10536_ar)
                t10538_ar = ((t5817_g))(t10534_a)
                t10539_ar = (((t10532_cell[]))(t10533_a))(t10538_ar)
                t10535_ifr = (((t6508_g))(t10539_ar))(t10537_ar)
            else
                t10535_ifr = t684_g((t10540_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10540_a
                    t10541_ar = concl(t10540_a)
    return aconv(t10541_ar, t10534_a)
end, t10533_a)
            end
    return t10535_ifr
end
end
    l10558_apply = (t10542_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10542_a
        return (t10543_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10543_a
            t10544_lv = ((t2149_g))(t10543_a)
            l10545_vs = getfield((t10544_lv), 1)
            l10546_bod = getfield((t10544_lv), 2)
            t10547_ifr = nothing
            if (ml_eq(l10545_vs, NIL))
                t10547_ifr = ml_failwith("satisfy_prover")
            else
                l10548_facts = ml_force(t10542_a)
                t10549_ar = (((t339_g))(type_of))(l10545_vs)
                t10550_c = (((t339_g))(concl))(l10548_facts)
                t10551_ar = PCons(t10543_a, t10550_c)
                l10552_gvs = t1742_g(t10551_ar, t10549_ar)
                t10553_ar = t842_g(l10552_gvs, l10545_vs)
                l10554_gbod = vsubst(t10553_ar, l10546_bod)
                t10555_ar = ((t2141_g))(l10554_gbod)
                l10556_i = (((((t10503_cell[]))(l10548_facts))(l10552_gvs))((NIL, NIL, NIL)))(t10555_ar)
                t10557_ar = (((t7366_g))(l10556_i))(l10554_gbod)
                t10547_ifr = (((t10532_cell[]))(l10548_facts))(t10557_ar)
            end
    return t10547_ifr
end
end
    t10559_lazy = ml_lazy(() -> begin
        return NIL
    end)
    t10560_ar = t10559_lazy
    ((((t10465_g))(l10558_apply))((t10561_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10561_a
        return (t10562_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10562_a
            t10563_lazy = ml_lazy(() -> begin
                t10564_ar = ml_force(t10561_a)
                return t450_g(t10490_cell[], t10562_a, t10564_ar)
            end)
    return t10563_lazy
end
end))(t10560_ar)
end
# source simp.ml:260:308035
function t10565_g(t10566_a, t10567_a, t10568_a)
    Base.Experimental.@force_compile
    @nospecialize t10566_a
    @nospecialize t10567_a
    @nospecialize t10568_a
    t10569_lv = ((t2149_g))(t10568_a)
    l10570_evs = getfield((t10569_lv), 1)
    l10571_bod = getfield((t10569_lv), 2)
    l10572_avs = ml_append_list(t10567_a, l10570_evs)
    t10573_ar = ((t2141_g))(l10571_bod)
    t10576_ar = t640_g((t10574_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10574_a
        t10575_ar = (((t289_g))(ml_curried(vfree_in, 2)))(t10574_a)
    return t620_g(t10575_ar, l10572_avs)
end, t10573_ar)
    l10577_p = ((t6506_g))(t10576_ar)
    l10578_q = t6932_g((l10572_avs, l10577_p))
    t10579_ar = frees(l10577_p)
    l10580_lconsts = t796_g(t10579_ar, l10572_avs)
    l10584_restrict = (t10581_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10581_a
    return t640_g((t10582_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10582_a
            l10583_v = getfield((t10582_a), 2)
    return t764_g(l10583_v, t10567_a)
end, t10581_a)
end
    return t695_g((t10585_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10585_a
        t10586_ar = t10482_g(t10585_a, l10578_q)
        t10587_ar = concl(t10586_ar)
        t10588_lv = ((((t7544_g))(l10580_lconsts))(l10577_p))(t10587_ar)
        l10589_bcs = getfield((t10588_lv), 1)
        l10590_insts = getfield((t10588_lv), 2)
        l10591_tyin = getfield((t10588_lv), 3)
        t10595_ifr = nothing
        if (t620_g((t10592_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10592_a
            l10593_ty = getfield((t10592_a), 1)
            l10594_v = getfield((t10592_a), 2)
    return ml_neq(l10593_ty, l10594_v)
end, l10591_tyin))
            t10595_ifr = t266_g(nothing)
        else
            t10596_tp = ((l10584_restrict))(l10590_insts)
            t10597_tp = ((l10584_restrict))(l10589_bcs)
            t10595_ifr = (t10597_tp, t10596_tp, NIL)
        end
    return t10595_ifr
end, t10566_a)
end
function t10565_g(t10598_a)
    Base.Experimental.@force_compile
    @nospecialize t10598_a
    return (t10599_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10599_a
        return (t10600_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10600_a
        return t10565_g(t10598_a, t10599_a, t10600_a)
end
end
end
# source simp.ml:283:309316
# source simp.ml:298:310169
const t10601_g = let
    l10630_EXISTS_INSTANCE = (t10602_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10602_a
        return (t10603_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10603_a
            t10604_ar = concl(t10603_a)
            t10605_ifr = nothing
            if (aconv(t10604_ar, t10602_a))
                t10605_ifr = t10603_a
            else
                t10606_lv = ((t2149_g))(t10602_a)
                l10607_vs = getfield((t10606_lv), 1)
                l10608_bod = getfield((t10606_lv), 2)
                t10609_ar = concl(t10603_a)
                t10610_ar = frees(l10608_bod)
                t10611_ar = t796_g(t10610_ar, l10607_vs)
                l10612_i = ((((t7544_g))(t10611_ar))(l10608_bod))(t10609_ar)
                t10613_cell = MLRef(nothing)
                t10613_cell[] = (t10614_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10614_a
                    return (t10615_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10615_a
                        t10616_scrut = t10615_a
                        t10617_m = nothing
                        t10618_md = false
                        if !t10618_md
                            if ((t10616_scrut) isa PNil)
                                t10619_ar = concl(t10603_a)
                                t10620_ifr = nothing
                                if (aconv(t10619_ar, t10614_a))
                                    t10620_ifr = t10603_a
                                else
                                    t10620_ifr = t266_g(nothing)
                                end
                                t10617_m = t10620_ifr
                                t10618_md = true
                            end
                        end
                        if !t10618_md
                            l10622_w = nothing
                            l10621_ows = nothing
                            if ((t10616_scrut) isa PCons)
                                l10622_w = getfield((t10616_scrut), :head)
                                l10621_ows = getfield((t10616_scrut), :tail)
                                t10623_lv = ((t2148_g))(t10614_a)
                                l10624_v = getfield((t10623_lv), 1)
                                l10625_b = getfield((t10623_lv), 2)
                                t10626_ar = vsubst(PCons((l10622_w, l10624_v), NIL), l10625_b)
                                t10627_ar = (((t10613_cell[]))(t10626_ar))(l10621_ows)
                                t10617_m = (((t6937_g))((t10614_a, l10622_w)))(t10627_ar)
                                t10618_md = true
                            end
                        end
                        if !t10618_md
                            throw(Match_failure("simp.ml", 304, 6))
                        end
    return t10617_m
end
end
                t10628_ar = ((t7366_g))(l10612_i)
                t10629_ar = (((t339_g))(t10628_ar))(l10607_vs)
                t10605_ifr = (((t10613_cell[]))(t10602_a))(t10629_ar)
            end
    return t10605_ifr
end
end
    t10631_cell = MLRef(nothing)
    t10631_cell[] = (t10632_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10632_a
        return (t10633_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10633_a
            l10638_ss = nothing
            l10634_net = nothing
            l10635_prover = nothing
            l10636_provers = nothing
            l10637_rewmaker = nothing
            if ((t10633_a) isa _C28)
                l10638_ss = t10633_a
                l10634_net = getfield((t10633_a), :f1)
                l10635_prover = getfield((t10633_a), :f2)
                l10636_provers = getfield((t10633_a), :f3)
                l10637_rewmaker = getfield((t10633_a), :f4)
            else
                throw(Match_failure("simp.ml", 310, 23))
            end
            return (t10639_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10639_a
                return (t10640_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10640_a
                    t10641_tryr = nothing
                    try
                        t10643_lv = ((t2149_g))(t10640_a)
                        l10644_vs = getfield((t10643_lv), 1)
                        l10645_bod = getfield((t10643_lv), 2)
                        t10646_ifr = nothing
                        if (ml_eq(l10644_vs, NIL))
                            t10646_ifr = t266_g(nothing)
                        else
                            l10647_i = t10565_g(l10636_provers, l10644_vs, l10645_bod)
                            t10648_ar = (((t7366_g))(l10647_i))(l10645_bod)
                            t10649_ar = (((((t10631_cell[]))(t10632_a))(l10638_ss))(t10639_a))(t10648_ar)
                            t10646_ifr = (((l10630_EXISTS_INSTANCE))(t10640_a))(t10649_ar)
                        end
                        t10641_tryr = t10646_ifr
                    catch t10650_exn
                        if !(t10650_exn isa MLException); rethrow(); end
                        t10642_tryd = false
                        if !t10642_tryd
                            if ((t10650_exn) isa HolError)
                                t10651_tryr = nothing
                                try
                                    t10651_tryr = ((((t10632_a))(l10638_ss))(t10639_a))(t10640_a)
                                catch t10653_exn
                                    if !(t10653_exn isa MLException); rethrow(); end
                                    t10652_tryd = false
                                    if !t10652_tryd
                                        if ((t10653_exn) isa HolError)
                                            t10651_tryr = REFL(t10640_a)
                                            t10652_tryd = true
                                        end
                                    end
                                    if !t10652_tryd; rethrow(); end
                                end
                                l10654_sth = t10651_tryr
                                t10655_tryr = nothing
                                try
                                    t10655_tryr = t6484_g(l10654_sth)
                                catch t10657_exn
                                    if !(t10657_exn isa MLException); rethrow(); end
                                    t10656_tryd = false
                                    if !t10656_tryd
                                        if ((t10657_exn) isa HolError)
                                            t10658_ar = concl(l10654_sth)
                                            l10659_tm_ = rand(t10658_ar)
                                            l10662_tth = t695_g((t10660_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10660_a
                                                t10661_ar = t10482_g(t10660_a, l10659_tm_)
    return (((l10630_EXISTS_INSTANCE))(l10659_tm_))(t10661_ar)
end, l10636_provers)
                                            t10663_ar = t5870_g(l10654_sth)
                                            t10655_tryr = EQ_MP(t10663_ar, l10662_tth)
                                            t10656_tryd = true
                                        end
                                    end
                                    if !t10656_tryd; rethrow(); end
                                end
                                t10641_tryr = t10655_tryr
                                t10642_tryd = true
                            end
                        end
                        if !t10642_tryd; rethrow(); end
                    end
    return t10641_tryr
end
end
end
end
    t10631_cell[]
end
# source simp.ml:329:311485
function t10664_g(t10665_a, t10666_a)
    Base.Experimental.@force_compile
    @nospecialize t10665_a
    @nospecialize t10666_a
    l10667_net = nothing
    l10668_prover = nothing
    l10669_provers = nothing
    l10670_rewmaker = nothing
    if ((t10666_a) isa _C28)
        l10667_net = getfield((t10666_a), :f1)
        l10668_prover = getfield((t10666_a), :f2)
        l10669_provers = getfield((t10666_a), :f3)
        l10670_rewmaker = getfield((t10666_a), :f4)
    else
        throw(Match_failure("simp.ml", 330, 2))
    end
    l10671_cthms = t450_g(l10670_rewmaker, t10665_a, NIL)
    t10672_ar = ((t10286_g))(true)
    l10673_net_ = t450_g(t10672_ar, l10671_cthms, l10667_net)
    return _C28(l10673_net_, l10668_prover, l10669_provers, l10670_rewmaker)
end
function t10664_g(t10674_a)
    Base.Experimental.@force_compile
    @nospecialize t10674_a
    return (t10675_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10675_a
        return t10664_g(t10674_a, t10675_a)
end
end
# source simp.ml:334:311681
function t10676_g(t10677_a, t10678_a, t10679_a)
    Base.Experimental.@force_compile
    @nospecialize t10677_a
    @nospecialize t10678_a
    @nospecialize t10679_a
    l10680_net = nothing
    l10681_prover = nothing
    l10682_provers = nothing
    l10683_rewmaker = nothing
    if ((t10679_a) isa _C28)
        l10680_net = getfield((t10679_a), :f1)
        l10681_prover = getfield((t10679_a), :f2)
        l10682_provers = getfield((t10679_a), :f3)
        l10683_rewmaker = getfield((t10679_a), :f4)
    else
        throw(Match_failure("simp.ml", 335, 2))
    end
    l10684_net_ = t10366_g(t10677_a, t10678_a, l10680_net)
    return _C28(l10684_net_, l10681_prover, l10682_provers, l10683_rewmaker)
end
function t10676_g(t10685_a)
    Base.Experimental.@force_compile
    @nospecialize t10685_a
    return (t10686_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10686_a
        return (t10687_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10687_a
        return t10676_g(t10685_a, t10686_a, t10687_a)
end
end
end
# source simp.ml:338:311834
function t10688_g(t10689_a, t10690_a)
    Base.Experimental.@force_compile
    @nospecialize t10689_a
    @nospecialize t10690_a
    l10691_net = nothing
    l10692_prover = nothing
    l10693_provers = nothing
    l10694_rewmaker = nothing
    if ((t10690_a) isa _C28)
        l10691_net = getfield((t10690_a), :f1)
        l10692_prover = getfield((t10690_a), :f2)
        l10693_provers = getfield((t10690_a), :f3)
        l10694_rewmaker = getfield((t10690_a), :f4)
    else
        throw(Match_failure("simp.ml", 339, 2))
    end
    l10695_net_ = t450_g(t10373_g, t10689_a, l10691_net)
    return _C28(l10695_net_, l10692_prover, l10693_provers, l10694_rewmaker)
end
function t10688_g(t10696_a)
    Base.Experimental.@force_compile
    @nospecialize t10696_a
    return (t10697_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10697_a
        return t10688_g(t10696_a, t10697_a)
end
end
# source simp.ml:342:311983
function t10698_g(t10699_a, t10700_a)
    Base.Experimental.@force_compile
    @nospecialize t10699_a
    @nospecialize t10700_a
    l10701_net = nothing
    l10702_provers = nothing
    l10703_rewmaker = nothing
    if ((t10700_a) isa _C28)
        l10701_net = getfield((t10700_a), :f1)
        l10702_provers = getfield((t10700_a), :f3)
        l10703_rewmaker = getfield((t10700_a), :f4)
    else
        throw(Match_failure("simp.ml", 343, 2))
    end
    return _C28(l10701_net, t10699_a, l10702_provers, l10703_rewmaker)
end
function t10698_g(t10704_a)
    Base.Experimental.@force_compile
    @nospecialize t10704_a
    return (t10705_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10705_a
        return t10698_g(t10704_a, t10705_a)
end
end
# source simp.ml:345:312091
function t10706_g(t10707_a, t10708_a)
    Base.Experimental.@force_compile
    @nospecialize t10707_a
    @nospecialize t10708_a
    l10709_net = nothing
    l10710_prover = nothing
    l10711_provers = nothing
    l10712_rewmaker = nothing
    if ((t10708_a) isa _C28)
        l10709_net = getfield((t10708_a), :f1)
        l10710_prover = getfield((t10708_a), :f2)
        l10711_provers = getfield((t10708_a), :f3)
        l10712_rewmaker = getfield((t10708_a), :f4)
    else
        throw(Match_failure("simp.ml", 346, 2))
    end
    t10713_c = ml_append_list(t10707_a, l10711_provers)
    return _C28(l10709_net, l10710_prover, t10713_c, l10712_rewmaker)
end
function t10706_g(t10714_a)
    Base.Experimental.@force_compile
    @nospecialize t10714_a
    return (t10715_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10715_a
        return t10706_g(t10714_a, t10715_a)
end
end
# source simp.ml:348:312214
function t10716_g(t10717_a, t10718_a)
    Base.Experimental.@force_compile
    @nospecialize t10717_a
    @nospecialize t10718_a
    l10719_net = nothing
    l10720_prover = nothing
    l10721_provers = nothing
    if ((t10718_a) isa _C28)
        l10719_net = getfield((t10718_a), :f1)
        l10720_prover = getfield((t10718_a), :f2)
        l10721_provers = getfield((t10718_a), :f3)
    else
        throw(Match_failure("simp.ml", 349, 2))
    end
    return _C28(l10719_net, l10720_prover, l10721_provers, t10717_a)
end
function t10716_g(t10722_a)
    Base.Experimental.@force_compile
    @nospecialize t10722_a
    return (t10723_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10723_a
        return t10716_g(t10722_a, t10723_a)
end
end
# source simp.ml:355:312556
function t10724_g(t10725_a, t10726_a)
    Base.Experimental.@force_compile
    @nospecialize t10725_a
    @nospecialize t10726_a
    l10727_net = nothing
    l10728_prover = nothing
    l10729_provers = nothing
    l10730_rewmaker = nothing
    if ((t10726_a) isa _C28)
        l10727_net = getfield((t10726_a), :f1)
        l10728_prover = getfield((t10726_a), :f2)
        l10729_provers = getfield((t10726_a), :f3)
        l10730_rewmaker = getfield((t10726_a), :f4)
    else
        throw(Match_failure("simp.ml", 356, 2))
    end
    t10731_ar = (((t289_g))(t10476_g))(PCons(t10725_a, NIL))
    l10732_provers_ = (((t339_g))(t10731_ar))(l10729_provers)
    l10733_cthms = (((l10730_rewmaker))(t10725_a))(NIL)
    t10734_ar = ((t10286_g))(true)
    l10735_net_ = t450_g(t10734_ar, l10733_cthms, l10727_net)
    return _C28(l10735_net_, l10728_prover, l10732_provers_, l10730_rewmaker)
end
function t10724_g(t10736_a)
    Base.Experimental.@force_compile
    @nospecialize t10736_a
    return (t10737_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10737_a
        return t10724_g(t10736_a, t10737_a)
end
end
# source simp.ml:391:315130
# source simp.ml:393:315180
const t10738_initres = let
    l10739_frames = ml_ref(NIL)
    l10752_within = (t10740_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10740_a
        return (t10741_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10741_a
            return (t10742_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10742_a
                l10743_old = ml_deref(l10739_frames)
                t10744_disc = ml_assign!(l10739_frames, PCons(t10740_a, l10743_old))
                t10745_tryr = nothing
                try
                    l10747_y = ((t10741_a))(t10742_a)
                    t10748_disc = ml_assign!(l10739_frames, l10743_old)
                    t10745_tryr = l10747_y
                catch t10749_exn
                    if !(t10749_exn isa MLException); rethrow(); end
                    t10746_tryd = false
                    if !t10746_tryd
                        l10750_e = t10749_exn
                        t10751_disc = ml_assign!(l10739_frames, l10743_old)
                        t10745_tryr = ml_raise(l10750_e)
                        t10746_tryd = true
                    end
                    if !t10746_tryd; rethrow(); end
                end
    return t10745_tryr
end
end
end
    l10753_barrier = (NIL, NIL, true)
    l10778_commit = (t10754_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10754_a
        l10755_hs = hyp(t10754_a)
        t10756_ifr = nothing
        if (ml_eq(l10755_hs, NIL))
            t10756_ifr = nothing
        else
            t10757_cell = MLRef(nothing)
            t10757_cell[] = (t10758_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10758_a
                return (t10759_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10759_a
                    t10760_scrut = t10759_a
                    t10761_m = nothing
                    t10762_md = false
                    if !t10762_md
                        if ((t10760_scrut) isa PNil)
                            t10761_m = nothing
                            t10762_md = true
                        end
                    end
                    if !t10762_md
                        l10767_f = nothing
                        l10764_vs = nothing
                        l10765_cxts = nothing
                        l10766_stop = nothing
                        l10763_ofs = nothing
                        if ((t10760_scrut) isa PCons)
                            l10767_f = getfield((t10760_scrut), :head)
                            l10764_vs = getfield((getfield((t10760_scrut), :head)), 1)
                            l10765_cxts = getfield((getfield((t10760_scrut), :head)), 2)
                            l10766_stop = getfield((getfield((t10760_scrut), :head)), 3)
                            l10763_ofs = getfield((t10760_scrut), :tail)
                            l10768_inner_ = ml_append_list(l10765_cxts, t10758_a)
                            t10775_ifr = nothing
                            if (t620_g((t10769_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10769_a
                                t10771_bl = t620_g((t10770_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10770_a
    return vfree_in(t10770_a, t10769_a)
end, l10764_vs)
                                t10772_br = false
                                if t10771_bl
                                    t10773_ar = ((ml_curried(aconv, 2)))(t10769_a)
                                    t10774_ar = t620_g(t10773_ar, l10768_inner_)
                                    t10772_br = ml_not(t10774_ar)
                                end
    return t10772_br
end, l10755_hs))
                                t10775_ifr = ml_raise(_E29(l10767_f))
                            else
                                t10776_ifr = nothing
                                if (l10766_stop)
                                    t10776_ifr = nothing
                                else
                                    t10776_ifr = (((t10757_cell[]))(l10768_inner_))(l10763_ofs)
                                end
                                t10775_ifr = t10776_ifr
                            end
                            t10761_m = t10775_ifr
                            t10762_md = true
                        end
                    end
                    if !t10762_md
                        throw(Match_failure("simp.ml", 406, 6))
                    end
    return t10761_m
end
end
            t10777_ar = ml_deref(l10739_frames)
            t10756_ifr = (((t10757_cell[]))(NIL))(t10777_ar)
        end
    return t10756_ifr
end
    l10797_nonlooping = (t10779_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10779_a
        t10780_ar = concl(t10779_a)
        t10781_ar = rand(t10780_ar)
        t10782_lv = dest_eq(t10781_ar)
        l10783_l = getfield((t10782_lv), 1)
        l10784_r = getfield((t10782_lv), 2)
        t10785_ar = hyp(t10779_a)
        t10786_ar = freesl(t10785_ar)
        t10787_ar = ((t7544_g))(t10786_ar)
        l10788_matchable = (((t301_g))(t416_g))(t10787_ar)
        t10789_ar = t2027_g(l10783_l, l10784_r)
        t10790_bl = ml_not(t10789_ar)
        t10791_br = false
        if t10790_bl
            t10792_bl = (((l10788_matchable))(l10783_l))(l10784_r)
            t10793_br = false
            if t10792_bl
                t10793_br = (((l10788_matchable))(l10784_r))(l10783_l)
            end
            t10794_ar = t10793_br
            t10795_bl = ml_not(t10794_ar)
            t10796_br = true
            if !(t10795_bl)
                t10796_br = (((t10256_g))(l10783_l))(l10784_r)
            end
            t10791_br = t10796_br
        end
    return t10791_br
end
    l10843_IMP_REWRITES_CONV = (t10798_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10798_a
        return (t10799_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10799_a
            l10804_ss = nothing
            l10800_net = nothing
            l10801_prover = nothing
            l10802_provers = nothing
            l10803_rewmaker = nothing
            if ((t10799_a) isa _C28)
                l10804_ss = t10799_a
                l10800_net = getfield((t10799_a), :f1)
                l10801_prover = getfield((t10799_a), :f2)
                l10802_provers = getfield((t10799_a), :f3)
                l10803_rewmaker = getfield((t10799_a), :f4)
            else
                throw(Match_failure("simp.ml", 420, 75))
            end
            return (t10805_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10805_a
                return (t10806_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10806_a
                    return (t10807_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10807_a
    return t695_g((t10808_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10808_a
                            l10809_n = getfield((t10808_a), 1)
                            l10810_cnv = getfield((t10808_a), 2)
                            t10811_ifr = nothing
                            if (ml_ge(l10809_n, 4))
                                t10811_ifr = t266_g(nothing)
                            else
                                l10812_th = ((l10810_cnv))(t10807_a)
                                l10813_etm = concl(l10812_th)
                                t10814_ifr = nothing
                                if (is_eq(l10813_etm))
                                    t10815_disc = ((l10778_commit))(l10812_th)
                                    t10814_ifr = l10812_th
                                else
                                    t10816_ifr = nothing
                                    if (ml_le(t10805_a, 0))
                                        t10816_ifr = ml_failwith("IMP_REWRITES_CONV: Too deep")
                                    else
                                        l10817_cnd = ((t5817_g))(l10813_etm)
                                        t10818_ar = hyp(l10812_th)
                                        t10819_ar = freesl(t10818_ar)
                                        t10820_ar = frees(t10807_a)
                                        t10821_ar = t783_g(t10820_ar, t10819_ar)
                                        t10822_ar = frees(l10817_cnd)
                                        l10823_mvs = t796_g(t10822_ar, t10821_ar)
                                        t10824_ifr = nothing
                                        if (ml_eq(l10823_mvs, NIL))
                                            t10824_ifr = l10812_th
                                        else
                                            t10825_tryr = nothing
                                            try
                                                t10827_ar = (((t10565_g))(l10802_provers))(l10823_mvs)
                                                t10828_ar = ((((l10752_within))(l10753_barrier))(t10827_ar))(l10817_cnd)
                                                t10825_tryr = (((t7437_g))(t10828_ar))(l10812_th)
                                            catch t10829_exn
                                                if !(t10829_exn isa MLException); rethrow(); end
                                                t10826_tryd = false
                                                if !t10826_tryd
                                                    if ((t10829_exn) isa HolError)
                                                        t10825_tryr = l10812_th
                                                        t10826_tryd = true
                                                    end
                                                end
                                                if !t10826_tryd; rethrow(); end
                                            end
                                            l10830_th1 = t10825_tryr
                                            t10831_ifr = nothing
                                            if (((l10797_nonlooping))(l10830_th1))
                                                t10831_ifr = l10830_th1
                                            else
                                                t10832_bl = ml_phys_neq(l10830_th1, l10812_th)
                                                t10833_br = false
                                                if t10832_bl
                                                    t10833_br = ((l10797_nonlooping))(l10812_th)
                                                end
                                                t10834_ifr = nothing
                                                if (t10833_br)
                                                    t10834_ifr = l10812_th
                                                else
                                                    t10834_ifr = ml_failwith("IMP_REWRITES_CONV: looping instance")
                                                end
                                                t10831_ifr = t10834_ifr
                                            end
                                            t10824_ifr = t10831_ifr
                                        end
                                        l10835_th_ = t10824_ifr
                                        t10836_ar = concl(l10835_th_)
                                        t10837_ar = ((t5817_g))(t10836_ar)
                                        t10838_ar = ml_isub(t10805_a, 1)
                                        t10839_ar = ((((l10801_prover))(t10798_a))(l10804_ss))(t10838_ar)
                                        l10840_cth = ((((l10752_within))(l10753_barrier))(t10839_ar))(t10837_ar)
                                        l10841_th__ = (((t6613_g))(l10835_th_))(l10840_cth)
                                        t10842_disc = ((l10778_commit))(l10841_th__)
                                        t10816_ifr = l10841_th__
                                    end
                                    t10814_ifr = t10816_ifr
                                end
                                t10811_ifr = t10814_ifr
                            end
    return t10811_ifr
end, t10806_a)
end
end
end
end
end
    l10856_dest_antecedent = (t10844_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10844_a
        t10845_lv = ((t2146_g))(t10844_a)
        l10846_avs = getfield((t10845_lv), 1)
        l10847_bod = getfield((t10845_lv), 2)
        t10848_tryr = nothing
        try
            t10850_tp = dest_eq(l10847_bod)
            t10848_tryr = (l10846_avs, nothing, t10850_tp)
        catch t10851_exn
            if !(t10851_exn isa MLException); rethrow(); end
            t10849_tryd = false
            if !t10849_tryd
                if ((t10851_exn) isa HolError)
                    t10852_lv = ((t2143_g))(l10847_bod)
                    l10853_cxt = getfield((t10852_lv), 1)
                    l10854_deq = getfield((t10852_lv), 2)
                    t10855_tp = dest_eq(l10854_deq)
                    t10848_tryr = (l10846_avs, Some(l10853_cxt), t10855_tp)
                    t10849_tryd = true
                end
            end
            if !t10849_tryd; rethrow(); end
        end
    return t10848_tryr
end
    l10872_safe_antecedents = (t10857_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10857_a
        t10858_ar = concl(t10857_a)
        t10859_ar = t522_g(t2143_g, t10858_ar)
        l10860_ants = ml_fst(t10859_ar)
        l10868_rhss = (((t339_g))((t10861_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10861_a
            t10862_lv = ((l10856_dest_antecedent))(t10861_a)
            l10863_avs = getfield((t10862_lv), 1)
            l10864_t_ = getfield((getfield((t10862_lv), 3)), 2)
            t10865_bl = ml_eq(l10863_avs, NIL)
            t10866_br = false
            if t10865_bl
                t10866_br = is_var(l10864_t_)
            end
            t10867_ifr = nothing
            if (t10866_br)
                t10867_ifr = l10864_t_
            else
                t10867_ifr = t266_g(nothing)
            end
    return t10867_ifr
end))(l10860_ants)
        t10869_ar = ((t632_g))(l10868_rhss)
        t10870_ar = t918_g(l10868_rhss)
        t10871_ar = ((t632_g))(t10870_ar)
    return ml_eq(t10871_ar, t10869_ar)
end
    t10873_cell = MLRef(nothing)
    t10873_cell[] = (t10874_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10874_a
        return (t10875_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10875_a
            return (t10876_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10876_a
                return (t10877_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10877_a
                    return (t10878_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10878_a
                        return (t10879_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10879_a
                            l10880_tm = concl(t10879_a)
                            t10881_ifr = nothing
                            if (((t2142_g))(l10880_tm))
                                t10882_ar = ((t5817_g))(l10880_tm)
                                t10883_lv = ((l10856_dest_antecedent))(t10882_ar)
                                l10884_avs = getfield((t10883_lv), 1)
                                l10885_cxto = getfield((t10883_lv), 2)
                                l10886_t = getfield((getfield((t10883_lv), 3)), 1)
                                l10887_t_ = getfield((getfield((t10883_lv), 3)), 2)
                                t10888_scrut = l10885_cxto
                                t10889_m = nothing
                                t10890_md = false
                                if !t10890_md
                                    if ((t10888_scrut) === nothing)
                                        t10889_m = (t10875_a, t282_g, NIL)
                                        t10890_md = true
                                    end
                                end
                                if !t10890_md
                                    l10891_cxt = nothing
                                    if ((t10888_scrut) isa Some)
                                        l10891_cxt = getfield((t10888_scrut), :value)
                                        t10892_tp = ((t6650_g))(l10891_cxt)
                                        t10893_ar = ASSUME(l10891_cxt)
                                        t10894_tp = t10724_g(t10893_ar, t10875_a)
                                        t10889_m = (t10894_tp, t10892_tp, PCons(l10891_cxt, NIL))
                                        t10890_md = true
                                    end
                                end
                                if !t10890_md
                                    throw(Match_failure("simp.ml", 456, 8))
                                end
                                t10895_lv = t10889_m
                                l10896_ss_ = getfield((t10895_lv), 1)
                                l10897_mk_fun = getfield((t10895_lv), 2)
                                l10898_cxts = getfield((t10895_lv), 3)
                                t10899_tp = ml_not(t10877_a)
                                l10900_f = (l10884_avs, l10898_cxts, t10899_tp)
                                t10901_tryr = nothing
                                try
                                    t10901_tryr = ((((l10752_within))(l10900_f))((t10903_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10903_a
                                        t10904_tryr = nothing
                                        try
                                            t10906_tp = ((((t10874_a))(l10896_ss_))(t10876_a))(t10903_a)
                                            t10904_tryr = (t10906_tp, false)
                                        catch t10907_exn
                                            if !(t10907_exn isa MLException); rethrow(); end
                                            t10905_tryd = false
                                            if !t10905_tryd
                                                if ((t10907_exn) isa HolError)
                                                    t10908_tp = REFL(t10903_a)
                                                    t10904_tryr = (t10908_tp, t10878_a)
                                                    t10905_tryd = true
                                                end
                                            end
                                            if !t10905_tryd; rethrow(); end
                                        end
    return t10904_tryr
end))(l10886_t)
                                catch t10909_exn
                                    if !(t10909_exn isa MLException); rethrow(); end
                                    t10902_tryd = false
                                    if !t10902_tryd
                                        l10910_f_ = nothing
                                        if ((t10909_exn) isa _E29)
                                            l10910_f_ = getfield((t10909_exn), :f1)
                                            if (ml_phys_eq(l10910_f_, l10900_f))
                                                t10901_tryr = ml_failwith("RUN_SUB_CONV: bound variable free in a hypothesis")
                                                t10902_tryd = true
                                            end
                                        end
                                    end
                                    if !t10902_tryd; rethrow(); end
                                end
                                t10911_lv = t10901_tryr
                                l10912_eth = getfield((t10911_lv), 1)
                                l10913_triv_ = getfield((t10911_lv), 2)
                                t10914_ar = ((l10897_mk_fun))(l10912_eth)
                                l10915_eth_ = (((t6920_g))(l10884_avs))(t10914_ar)
                                t10916_ifr = nothing
                                if (is_var(l10887_t_))
                                    t10917_ar = concl(l10912_eth)
                                    t10918_tp = rand(t10917_ar)
                                    t10919_c = (t10918_tp, l10887_t_)
                                    t10920_ar = PCons(t10919_c, NIL)
                                    t10916_ifr = INST(t10920_ar, t10879_a)
                                else
                                    t10921_ar = concl(l10915_eth_)
                                    t10916_ifr = ((((t8159_g))(t5817_g))(t10879_a))(t10921_ar)
                                end
                                l10922_th_ = t10916_ifr
                                l10923_th__ = (((t6613_g))(l10922_th_))(l10915_eth_)
                                t10881_ifr = (((((((t10873_cell[]))(t10874_a))(t10875_a))(t10876_a))(t10877_a))(l10913_triv_))(l10923_th__)
                            else
                                t10924_ifr = nothing
                                if (t10878_a)
                                    t10924_ifr = t266_g(nothing)
                                else
                                    t10924_ifr = t10879_a
                                end
                                t10881_ifr = t10924_ifr
                            end
    return t10881_ifr
end
end
end
end
end
end
    l11008_GEN_SUB_CONV = (t10925_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10925_a
        return (t10926_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10926_a
            return (t10927_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10927_a
                return (t10928_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10928_a
                    return (t10929_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10929_a
                        t10930_tryr = nothing
                        try
                            t10930_tryr = t695_g((t10932_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10932_a
                                l10933_n = getfield((t10932_a), 1)
                                l10934_cnv = getfield((t10932_a), 2)
                                t10935_ifr = nothing
                                if (ml_lt(l10933_n, 4))
                                    t10935_ifr = t266_g(nothing)
                                else
                                    l10936_th = ((l10934_cnv))(t10929_a)
                                    l10937_safe = t416_g(l10872_safe_antecedents, l10936_th)
                                    l10938_th_ = (((((((t10873_cell[]))(t10925_a))(t10926_a))(t10927_a))(l10937_safe))(true))(l10936_th)
                                    t10939_disc = ((l10778_commit))(l10938_th_)
                                    t10935_ifr = l10938_th_
                                end
    return t10935_ifr
end, t10928_a)
                        catch t10940_exn
                            if !(t10940_exn isa MLException); rethrow(); end
                            t10931_tryd = false
                            if !t10931_tryd
                                if ((t10940_exn) isa HolError)
                                    t10941_ifr = nothing
                                    if (is_comb(t10929_a))
                                        t10942_lv = dest_comb(t10929_a)
                                        l10943_l = getfield((t10942_lv), 1)
                                        l10944_r = getfield((t10942_lv), 2)
                                        t10945_tryr = nothing
                                        try
                                            l10947_th1 = ((((t10925_a))(t10926_a))(t10927_a))(l10943_l)
                                            t10948_tryr = nothing
                                            try
                                                l10950_th2 = ((((t10925_a))(t10926_a))(t10927_a))(l10944_r)
                                                t10948_tryr = MK_COMB((l10947_th1, l10950_th2))
                                            catch t10951_exn
                                                if !(t10951_exn isa MLException); rethrow(); end
                                                t10949_tryd = false
                                                if !t10949_tryd
                                                    if ((t10951_exn) isa HolError)
                                                        t10948_tryr = t5860_g(l10947_th1, l10944_r)
                                                        t10949_tryd = true
                                                    end
                                                end
                                                if !t10949_tryd; rethrow(); end
                                            end
                                            t10945_tryr = t10948_tryr
                                        catch t10952_exn
                                            if !(t10952_exn isa MLException); rethrow(); end
                                            t10946_tryd = false
                                            if !t10946_tryd
                                                if ((t10952_exn) isa HolError)
                                                    t10953_ar = ((((t10925_a))(t10926_a))(t10927_a))(l10944_r)
                                                    t10945_tryr = (((t5853_g))(l10943_l))(t10953_ar)
                                                    t10946_tryd = true
                                                end
                                            end
                                            if !t10946_tryd; rethrow(); end
                                        end
                                        t10941_ifr = t10945_tryr
                                    else
                                        t10954_ifr = nothing
                                        if (is_abs(t10929_a))
                                            t10955_lv = dest_abs(t10929_a)
                                            l10956_v = getfield((t10955_lv), 1)
                                            l10957_bod = getfield((t10955_lv), 2)
                                            l10989_via_fresh = (t10958_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10958_a
                                                l10966_attempt = (t10959_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10959_a
                                                    t10960_tp = type_of(l10956_v)
                                                    t10961_tp = ((t1690_g))(t10959_a)
                                                    t10962_ar = (t10961_tp, t10960_tp)
                                                    l10963_gv = t1683_g(t10962_ar)
                                                    t10964_ar = vsubst(PCons((l10963_gv, l10956_v), NIL), l10957_bod)
                                                    t10965_tp = ((((t10925_a))(t10926_a))(t10927_a))(t10964_ar)
    return (l10963_gv, t10965_tp)
end
                                                t10967_lv = ((l10966_attempt))(t10958_a)
                                                l10968_gv = getfield((t10967_lv), 1)
                                                l10969_gth = getfield((t10967_lv), 2)
                                                t10970_tryr = nothing
                                                try
                                                    t10970_tryr = ABS(l10968_gv, l10969_gth)
                                                catch t10972_exn
                                                    if !(t10972_exn isa MLException); rethrow(); end
                                                    t10971_tryd = false
                                                    if !t10971_tryd
                                                        if ((t10972_exn) isa HolError)
                                                            t10973_ar = hyp(l10969_gth)
                                                            t10974_ar = ml_append_list(t10958_a, t10973_ar)
                                                            t10975_lv = ((l10966_attempt))(t10974_ar)
                                                            l10976_gv_ = getfield((t10975_lv), 1)
                                                            l10977_gth_ = getfield((t10975_lv), 2)
                                                            t10970_tryr = ABS(l10976_gv_, l10977_gth_)
                                                            t10971_tryd = true
                                                        end
                                                    end
                                                    if !t10971_tryd; rethrow(); end
                                                end
                                                l10978_gth = t10970_tryr
                                                l10979_gtm = concl(l10978_gth)
                                                t10980_lv = dest_eq(l10979_gtm)
                                                l10981_l = getfield((t10980_lv), 1)
                                                l10982_r = getfield((t10980_lv), 2)
                                                t10983_ar = frees(l10979_gtm)
                                                l10984_v_ = variant(t10983_ar, l10956_v)
                                                l10985_l_ = t1941_g(l10984_v_, l10981_l)
                                                l10986_r_ = t1941_g(l10984_v_, l10982_r)
                                                t10987_ar = mk_eq((l10985_l_, l10986_r_))
                                                t10988_ar = t5882_g(l10979_gtm, t10987_ar)
    return EQ_MP(t10988_ar, l10978_gth)
end
                                            l10990_f = (PCons(l10956_v, NIL), NIL, false)
                                            t10991_tryr = nothing
                                            try
                                                t10993_ar = (((t10925_a))(t10926_a))(t10927_a)
                                                t10994_c = ((((l10752_within))(l10990_f))(t10993_ar))(l10957_bod)
                                                t10991_tryr = Some(t10994_c)
                                            catch t10995_exn
                                                if !(t10995_exn isa MLException); rethrow(); end
                                                t10992_tryd = false
                                                if !t10992_tryd
                                                    l10996_f_ = nothing
                                                    if ((t10995_exn) isa _E29)
                                                        l10996_f_ = getfield((t10995_exn), :f1)
                                                        if (ml_phys_eq(l10996_f_, l10990_f))
                                                            t10991_tryr = nothing
                                                            t10992_tryd = true
                                                        end
                                                    end
                                                end
                                                if !t10992_tryd; rethrow(); end
                                            end
                                            t10997_scrut = t10991_tryr
                                            t10998_m = nothing
                                            t10999_md = false
                                            if !t10999_md
                                                l11000_th = nothing
                                                if ((t10997_scrut) isa Some)
                                                    l11000_th = getfield((t10997_scrut), :value)
                                                    t11001_tryr = nothing
                                                    try
                                                        t11001_tryr = ABS(l10956_v, l11000_th)
                                                    catch t11003_exn
                                                        if !(t11003_exn isa MLException); rethrow(); end
                                                        t11002_tryd = false
                                                        if !t11002_tryd
                                                            if ((t11003_exn) isa HolError)
                                                                t11004_c = hyp(l11000_th)
                                                                t11005_ar = PCons(l10957_bod, t11004_c)
                                                                t11001_tryr = ((l10989_via_fresh))(t11005_ar)
                                                                t11002_tryd = true
                                                            end
                                                        end
                                                        if !t11002_tryd; rethrow(); end
                                                    end
                                                    t10998_m = t11001_tryr
                                                    t10999_md = true
                                                end
                                            end
                                            if !t10999_md
                                                if ((t10997_scrut) === nothing)
                                                    t10998_m = ((l10989_via_fresh))(PCons(l10957_bod, NIL))
                                                    t10999_md = true
                                                end
                                            end
                                            if !t10999_md
                                                throw(Match_failure("simp.ml", 503, 12))
                                            end
                                            l11006_th = t10998_m
                                            t11007_disc = ((l10778_commit))(l11006_th)
                                            t10954_ifr = l11006_th
                                        else
                                            t10954_ifr = ml_failwith("GEN_SUB_CONV")
                                        end
                                        t10941_ifr = t10954_ifr
                                    end
                                    t10930_tryr = t10941_ifr
                                    t10931_tryd = true
                                end
                            end
                            if !t10931_tryd; rethrow(); end
                        end
    return t10930_tryr
end
end
end
end
end
    t11009_cell = MLRef(nothing)
    t11009_cell[] = (t11010_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11010_a
        l11015_ss = nothing
        l11011_net = nothing
        l11012_prover = nothing
        l11013_provers = nothing
        l11014_rewmaker = nothing
        if ((t11010_a) isa _C28)
            l11015_ss = t11010_a
            l11011_net = getfield((t11010_a), :f1)
            l11012_prover = getfield((t11010_a), :f2)
            l11013_provers = getfield((t11010_a), :f3)
            l11014_rewmaker = getfield((t11010_a), :f4)
        else
            throw(Match_failure("simp.ml", 511, 52))
        end
        return (t11016_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11016_a
            return (t11017_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11017_a
                l11018_pconvs = (((t2596_g))(t11017_a))(l11011_net)
                t11019_tryr = nothing
                try
                    t11019_tryr = ((((((l10843_IMP_REWRITES_CONV))(t11009_cell[]))(l11015_ss))(t11016_a))(l11018_pconvs))(t11017_a)
                catch t11021_exn
                    if !(t11021_exn isa MLException); rethrow(); end
                    t11020_tryd = false
                    if !t11020_tryd
                        if ((t11021_exn) isa HolError)
                            t11019_tryr = ((((((l11008_GEN_SUB_CONV))(t11009_cell[]))(l11015_ss))(t11016_a))(l11018_pconvs))(t11017_a)
                            t11020_tryd = true
                        end
                    end
                    if !t11020_tryd; rethrow(); end
                end
    return t11019_tryr
end
end
end
    t11022_cell = MLRef(nothing)
    t11022_cell[] = (t11023_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11023_a
        l11028_ss = nothing
        l11024_net = nothing
        l11025_prover = nothing
        l11026_provers = nothing
        l11027_rewmaker = nothing
        if ((t11023_a) isa _C28)
            l11028_ss = t11023_a
            l11024_net = getfield((t11023_a), :f1)
            l11025_prover = getfield((t11023_a), :f2)
            l11026_provers = getfield((t11023_a), :f3)
            l11027_rewmaker = getfield((t11023_a), :f4)
        else
            throw(Match_failure("simp.ml", 516, 68))
        end
        return (t11029_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11029_a
            return (t11030_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11030_a
                l11031_pconvs = (((t2596_g))(t11030_a))(l11024_net)
                t11032_tryr = nothing
                try
                    l11034_th1 = ((((((l11008_GEN_SUB_CONV))(t11022_cell[]))(l11028_ss))(t11029_a))(l11031_pconvs))(t11030_a)
                    t11035_ar = concl(l11034_th1)
                    l11036_tm1 = rand(t11035_ar)
                    l11037_pconvs1 = (((t2596_g))(l11036_tm1))(l11024_net)
                    t11038_tryr = nothing
                    try
                        t11040_ar = ((((((l10843_IMP_REWRITES_CONV))(t11022_cell[]))(l11028_ss))(t11029_a))(l11037_pconvs1))(l11036_tm1)
                        t11038_tryr = TRANS(l11034_th1, t11040_ar)
                    catch t11041_exn
                        if !(t11041_exn isa MLException); rethrow(); end
                        t11039_tryd = false
                        if !t11039_tryd
                            if ((t11041_exn) isa HolError)
                                t11038_tryr = l11034_th1
                                t11039_tryd = true
                            end
                        end
                        if !t11039_tryd; rethrow(); end
                    end
                    t11032_tryr = t11038_tryr
                catch t11042_exn
                    if !(t11042_exn isa MLException); rethrow(); end
                    t11033_tryd = false
                    if !t11033_tryd
                        if ((t11042_exn) isa HolError)
                            t11032_tryr = ((((((l10843_IMP_REWRITES_CONV))(t11022_cell[]))(l11028_ss))(t11029_a))(l11031_pconvs))(t11030_a)
                            t11033_tryd = true
                        end
                    end
                    if !t11033_tryd; rethrow(); end
                end
    return t11032_tryr
end
end
end
    t11043_cell = MLRef(nothing)
    t11043_cell[] = (t11044_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11044_a
        l11049_ss = nothing
        l11045_net = nothing
        l11046_prover = nothing
        l11047_provers = nothing
        l11048_rewmaker = nothing
        if ((t11044_a) isa _C28)
            l11049_ss = t11044_a
            l11045_net = getfield((t11044_a), :f1)
            l11046_prover = getfield((t11044_a), :f2)
            l11047_provers = getfield((t11044_a), :f3)
            l11048_rewmaker = getfield((t11044_a), :f4)
        else
            throw(Match_failure("simp.ml", 525, 70))
        end
        return (t11050_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11050_a
            return (t11051_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11051_a
                l11052_pconvs = (((t2596_g))(t11051_a))(l11045_net)
                t11053_tryr = nothing
                try
                    l11055_th1 = ((((((l11008_GEN_SUB_CONV))(t11043_cell[]))(l11049_ss))(t11050_a))(l11052_pconvs))(t11051_a)
                    t11056_ar = concl(l11055_th1)
                    l11057_tm1 = rand(t11056_ar)
                    l11058_pconvs1 = (((t2596_g))(l11057_tm1))(l11045_net)
                    t11059_tryr = nothing
                    try
                        t11061_ar = ((((((l10843_IMP_REWRITES_CONV))(t11043_cell[]))(l11049_ss))(t11050_a))(l11058_pconvs1))(l11057_tm1)
                        t11059_tryr = TRANS(l11055_th1, t11061_ar)
                    catch t11062_exn
                        if !(t11062_exn isa MLException); rethrow(); end
                        t11060_tryd = false
                        if !t11060_tryd
                            if ((t11062_exn) isa HolError)
                                t11059_tryr = l11055_th1
                                t11060_tryd = true
                            end
                        end
                        if !t11060_tryd; rethrow(); end
                    end
                    t11053_tryr = t11059_tryr
                catch t11063_exn
                    if !(t11063_exn isa MLException); rethrow(); end
                    t11054_tryd = false
                    if !t11054_tryd
                        if ((t11063_exn) isa HolError)
                            t11053_tryr = ((((((l10843_IMP_REWRITES_CONV))(t11043_cell[]))(l11049_ss))(t11050_a))(l11052_pconvs))(t11051_a)
                            t11054_tryd = true
                        end
                    end
                    if !t11054_tryd; rethrow(); end
                end
                l11064_th = t11053_tryr
                t11065_tryr = nothing
                try
                    t11067_ar = concl(l11064_th)
                    t11068_ar = rand(t11067_ar)
                    l11069_th_ = ((((t11043_cell[]))(l11049_ss))(t11050_a))(t11068_ar)
                    t11065_tryr = TRANS(l11064_th, l11069_th_)
                catch t11070_exn
                    if !(t11070_exn isa MLException); rethrow(); end
                    t11066_tryd = false
                    if !t11066_tryd
                        if ((t11070_exn) isa HolError)
                            t11065_tryr = l11064_th
                            t11066_tryd = true
                        end
                    end
                    if !t11066_tryd; rethrow(); end
                end
    return t11065_tryr
end
end
end
    t11071_cell = MLRef(nothing)
    t11071_cell[] = (t11072_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11072_a
        l11077_ss = nothing
        l11073_net = nothing
        l11074_prover = nothing
        l11075_provers = nothing
        l11076_rewmaker = nothing
        if ((t11072_a) isa _C28)
            l11077_ss = t11072_a
            l11073_net = getfield((t11072_a), :f1)
            l11074_prover = getfield((t11072_a), :f2)
            l11075_provers = getfield((t11072_a), :f3)
            l11076_rewmaker = getfield((t11072_a), :f4)
        else
            throw(Match_failure("simp.ml", 538, 72))
        end
        return (t11078_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11078_a
            return (t11079_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11079_a
                l11080_pconvs = (((t2596_g))(t11079_a))(l11073_net)
                t11081_tryr = nothing
                try
                    l11083_th1 = ((((((l10843_IMP_REWRITES_CONV))(t11071_cell[]))(l11077_ss))(t11078_a))(l11080_pconvs))(t11079_a)
                    t11084_tryr = nothing
                    try
                        t11086_ar = concl(l11083_th1)
                        t11087_ar = rand(t11086_ar)
                        t11088_ar = ((((t11071_cell[]))(l11077_ss))(t11078_a))(t11087_ar)
                        t11084_tryr = TRANS(l11083_th1, t11088_ar)
                    catch t11089_exn
                        if !(t11089_exn isa MLException); rethrow(); end
                        t11085_tryd = false
                        if !t11085_tryd
                            if ((t11089_exn) isa HolError)
                                t11084_tryr = l11083_th1
                                t11085_tryd = true
                            end
                        end
                        if !t11085_tryd; rethrow(); end
                    end
                    t11081_tryr = t11084_tryr
                catch t11090_exn
                    if !(t11090_exn isa MLException); rethrow(); end
                    t11082_tryd = false
                    if !t11082_tryd
                        if ((t11090_exn) isa HolError)
                            l11091_th1 = ((((((l11008_GEN_SUB_CONV))(t11071_cell[]))(l11077_ss))(t11078_a))(l11080_pconvs))(t11079_a)
                            t11092_ar = concl(l11091_th1)
                            l11093_tm1 = rand(t11092_ar)
                            l11094_pconvs1 = (((t2596_g))(l11093_tm1))(l11073_net)
                            t11095_bl = is_comb(t11079_a)
                            t11096_br = false
                            if t11095_bl
                                t11097_ar = ml_append_list(l11080_pconvs, l11094_pconvs1)
                                t11096_br = t592_g((t11098_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11098_a
                                    l11099_n = getfield((t11098_a), 1)
    return ml_lt(l11099_n, 4)
end, t11097_ar)
                            end
                            t11100_ifr = nothing
                            if (t11096_br)
                                t11101_tryr = nothing
                                try
                                    l11103_th2 = ((((((l10843_IMP_REWRITES_CONV))(t11071_cell[]))(l11077_ss))(t11078_a))(l11094_pconvs1))(l11093_tm1)
                                    t11104_tryr = nothing
                                    try
                                        t11106_ar = concl(l11103_th2)
                                        t11107_ar = rand(t11106_ar)
                                        t11108_ar = ((((t11071_cell[]))(l11077_ss))(t11078_a))(t11107_ar)
                                        t11109_ar = TRANS(l11103_th2, t11108_ar)
                                        t11104_tryr = TRANS(l11091_th1, t11109_ar)
                                    catch t11110_exn
                                        if !(t11110_exn isa MLException); rethrow(); end
                                        t11105_tryd = false
                                        if !t11105_tryd
                                            if ((t11110_exn) isa HolError)
                                                t11104_tryr = TRANS(l11091_th1, l11103_th2)
                                                t11105_tryd = true
                                            end
                                        end
                                        if !t11105_tryd; rethrow(); end
                                    end
                                    t11101_tryr = t11104_tryr
                                catch t11111_exn
                                    if !(t11111_exn isa MLException); rethrow(); end
                                    t11102_tryd = false
                                    if !t11102_tryd
                                        if ((t11111_exn) isa HolError)
                                            t11101_tryr = l11091_th1
                                            t11102_tryd = true
                                        end
                                    end
                                    if !t11102_tryd; rethrow(); end
                                end
                                t11100_ifr = t11101_tryr
                            else
                                t11112_tryr = nothing
                                try
                                    t11114_ar = ((((t11071_cell[]))(l11077_ss))(t11078_a))(l11093_tm1)
                                    t11112_tryr = TRANS(l11091_th1, t11114_ar)
                                catch t11115_exn
                                    if !(t11115_exn isa MLException); rethrow(); end
                                    t11113_tryd = false
                                    if !t11113_tryd
                                        if ((t11115_exn) isa HolError)
                                            t11112_tryr = l11091_th1
                                            t11113_tryd = true
                                        end
                                    end
                                    if !t11113_tryd; rethrow(); end
                                end
                                t11100_ifr = t11112_tryr
                            end
                            t11081_tryr = t11100_ifr
                            t11082_tryd = true
                        end
                    end
                    if !t11082_tryd; rethrow(); end
                end
    return t11081_tryr
end
end
end
    t11116_cell = MLRef(nothing)
    t11116_cell[] = (t11117_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11117_a
        l11122_ss = nothing
        l11118_net = nothing
        l11119_prover = nothing
        l11120_provers = nothing
        l11121_rewmaker = nothing
        if ((t11117_a) isa _C28)
            l11122_ss = t11117_a
            l11118_net = getfield((t11117_a), :f1)
            l11119_prover = getfield((t11117_a), :f2)
            l11120_provers = getfield((t11117_a), :f3)
            l11121_rewmaker = getfield((t11117_a), :f4)
        else
            throw(Match_failure("simp.ml", 560, 72))
        end
        return (t11123_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11123_a
            return (t11124_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11124_a
                l11125_pconvs = (((t2596_g))(t11124_a))(l11118_net)
                t11126_tryr = nothing
                try
                    l11128_th1 = ((((((l10843_IMP_REWRITES_CONV))(t11116_cell[]))(l11122_ss))(t11123_a))(l11125_pconvs))(t11124_a)
                    t11129_tryr = nothing
                    try
                        t11131_ar = concl(l11128_th1)
                        t11132_ar = rand(t11131_ar)
                        l11133_th2 = ((((t11116_cell[]))(l11122_ss))(t11123_a))(t11132_ar)
                        t11129_tryr = TRANS(l11128_th1, l11133_th2)
                    catch t11134_exn
                        if !(t11134_exn isa MLException); rethrow(); end
                        t11130_tryd = false
                        if !t11130_tryd
                            if ((t11134_exn) isa HolError)
                                t11129_tryr = l11128_th1
                                t11130_tryd = true
                            end
                        end
                        if !t11130_tryd; rethrow(); end
                    end
                    t11126_tryr = t11129_tryr
                catch t11135_exn
                    if !(t11135_exn isa MLException); rethrow(); end
                    t11127_tryd = false
                    if !t11127_tryd
                        if ((t11135_exn) isa HolError)
                            t11126_tryr = ((((((l11008_GEN_SUB_CONV))(t11116_cell[]))(l11122_ss))(t11123_a))(l11125_pconvs))(t11124_a)
                            t11127_tryd = true
                        end
                    end
                    if !t11127_tryd; rethrow(); end
                end
    return t11126_tryr
end
end
end
    l11141_shield = (t11136_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11136_a
        return (t11137_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11137_a
            return (t11138_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11138_a
                return (t11139_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11139_a
                    t11140_ar = (((t11136_a))(t11137_a))(t11138_a)
    return ((((l10752_within))(l10753_barrier))(t11140_ar))(t11139_a)
end
end
end
end
    t11142_tp = ((l11141_shield))(t11116_cell[])
    t11143_tp = ((l11141_shield))(t11071_cell[])
    t11144_tp = ((l11141_shield))(t11043_cell[])
    t11145_tp = ((l11141_shield))(t11022_cell[])
    t11146_tp = ((l11141_shield))(t11009_cell[])
    t11147_lv = (t11146_tp, t11145_tp, t11144_tp, t11143_tp, t11142_tp)
    l11148_ONCE_DEPTH_SQCONV = getfield((t11147_lv), 1)
    l11149_DEPTH_SQCONV = getfield((t11147_lv), 2)
    l11150_REDEPTH_SQCONV = getfield((t11147_lv), 3)
    l11151_TOP_DEPTH_SQCONV = getfield((t11147_lv), 4)
    l11152_TOP_SWEEP_SQCONV = getfield((t11147_lv), 5)
    (l11148_ONCE_DEPTH_SQCONV, l11149_DEPTH_SQCONV, l11150_REDEPTH_SQCONV, l11151_TOP_DEPTH_SQCONV, l11152_TOP_SWEEP_SQCONV)
end
const t11153_g = getfield(t10738_initres, 1)
const t11154_g = getfield(t10738_initres, 2)
const t11155_g = getfield(t10738_initres, 3)
const t11156_g = getfield(t10738_initres, 4)
const t11157_g = getfield(t10738_initres, 5)
# source simp.ml:575:323512
const t11158_initres = let
    l11159_rewrites = ml_ref(NIL)
    l11160_conversions = ml_ref(NIL)
    l11161_conv_net = ml_ref(t2471_g)
    l11171_rehash_convnet = (t11162_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11162_a
        t11163_ar = ml_deref(l11160_conversions)
        t11167_ar = t450_g((t11164_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11164_a
            l11165_pat = getfield((getfield((t11164_a), 2)), 1)
            l11166_cnv = getfield((getfield((t11164_a), 2)), 2)
    return (((t10366_g))(l11165_pat))(l11166_cnv)
end, t11163_ar, t2471_g)
        t11168_ar = ml_deref(l11159_rewrites)
        t11169_ar = ((t10286_g))(true)
        t11170_ar = t450_g(t11169_ar, t11168_ar, t11167_ar)
    return ml_assign!(l11161_conv_net, t11170_ar)
end
    l11176_set_basic_rewrites = (t11172_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11172_a
        t11173_ar = ((t10394_g))(false)
        l11174_canon_thl = t450_g(t11173_ar, t11172_a, NIL)
        t11175_disc = ml_assign!(l11159_rewrites, l11174_canon_thl)
    return ((l11171_rehash_convnet))(nothing)
end
    l11183_extend_basic_rewrites = (t11177_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11177_a
        t11178_ar = ((t10394_g))(false)
        l11179_canon_thl = t450_g(t11178_ar, t11177_a, NIL)
        t11180_ar = ml_deref(l11159_rewrites)
        t11181_ar = ml_append_list(l11179_canon_thl, t11180_ar)
        t11182_disc = ml_assign!(l11159_rewrites, t11181_ar)
    return ((l11171_rehash_convnet))(nothing)
end
    l11185_basic_rewrites = (t11184_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11184_a
    return ml_deref(l11159_rewrites)
end
    l11188_set_basic_convs = (t11186_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11186_a
        t11187_disc = ml_assign!(l11160_conversions, t11186_a)
    return ((l11171_rehash_convnet))(nothing)
end
    l11198_extend_basic_convs = (t11189_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11189_a
        l11190_name = getfield((t11189_a), 1)
        l11191_patcong = getfield((t11189_a), 2)
        t11192_ar = ml_deref(l11160_conversions)
        t11195_c = t640_g((t11193_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11193_a
            l11194_name_ = getfield((t11193_a), 1)
    return ml_neq(l11190_name, l11194_name_)
end, t11192_ar)
        t11196_ar = PCons((l11190_name, l11191_patcong), t11195_c)
        t11197_disc = ml_assign!(l11160_conversions, t11196_ar)
    return ((l11171_rehash_convnet))(nothing)
end
    l11200_basic_convs = (t11199_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11199_a
    return ml_deref(l11160_conversions)
end
    l11202_basic_net = (t11201_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11201_a
    return ml_deref(l11161_conv_net)
end
    t11203_lv = (l11176_set_basic_rewrites, l11183_extend_basic_rewrites, l11185_basic_rewrites, l11188_set_basic_convs, l11198_extend_basic_convs, l11200_basic_convs, l11202_basic_net)
    l11204_set_basic_rewrites = getfield((t11203_lv), 1)
    l11205_extend_basic_rewrites = getfield((t11203_lv), 2)
    l11206_basic_rewrites = getfield((t11203_lv), 3)
    l11207_set_basic_convs = getfield((t11203_lv), 4)
    l11208_extend_basic_convs = getfield((t11203_lv), 5)
    l11209_basic_convs = getfield((t11203_lv), 6)
    l11210_basic_net = getfield((t11203_lv), 7)
    (l11204_set_basic_rewrites, l11205_extend_basic_rewrites, l11206_basic_rewrites, l11207_set_basic_convs, l11208_extend_basic_convs, l11209_basic_convs, l11210_basic_net)
end
const t11211_g = getfield(t11158_initres, 1)
const t11212_g = getfield(t11158_initres, 2)
const t11213_g = getfield(t11158_initres, 3)
const t11214_g = getfield(t11158_initres, 4)
const t11215_g = getfield(t11158_initres, 5)
const t11216_g = getfield(t11158_initres, 6)
const t11217_g = getfield(t11158_initres, 7)
# source simp.ml:606:324937
const t11218_initres = let
    l11219_congs = ml_ref(NIL)
    t11225_lv = ((t11220_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11220_a
    return ml_assign!(l11219_congs, t11220_a)
end, (t11221_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11221_a
        t11222_ar = ml_deref(l11219_congs)
        t11223_ar = t1586_g(ml_curried(equals_thm, 2), t11221_a, t11222_ar)
    return ml_assign!(l11219_congs, t11223_ar)
end, (t11224_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11224_a
    return ml_deref(l11219_congs)
end)
    l11226_set_basic_congs = getfield((t11225_lv), 1)
    l11227_extend_basic_congs = getfield((t11225_lv), 2)
    l11228_basic_congs = getfield((t11225_lv), 3)
    (l11226_set_basic_congs, l11227_extend_basic_congs, l11228_basic_congs)
end
const t11229_g = getfield(t11218_initres, 1)
const t11230_g = getfield(t11218_initres, 2)
const t11231_g = getfield(t11218_initres, 3)
# source simp.ml:616:325375
function t11232_g(t11233_a, t11234_a, t11235_a, t11236_a)
    Base.Experimental.@force_compile
    @nospecialize t11233_a
    @nospecialize t11234_a
    @nospecialize t11235_a
    @nospecialize t11236_a
    t11237_ar = ((t10394_g))(false)
    l11238_thl_canon = t450_g(t11237_ar, t11236_a, NIL)
    t11239_ar = ((t10286_g))(t11233_a)
    l11240_final_net = t450_g(t11239_ar, l11238_thl_canon, t11235_a)
    t11241_ar = ((t10454_g))(l11240_final_net)
    return ((t11234_a))(t11241_ar)
end
function t11232_g(t11242_a)
    Base.Experimental.@force_compile
    @nospecialize t11242_a
    return (t11243_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11243_a
        return (t11244_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11244_a
        return (t11245_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11245_a
        return t11232_g(t11242_a, t11243_a, t11244_a, t11245_a)
end
end
end
end
# source simp.ml:621:325610
function t11246_g(t11247_a, t11248_a)
    Base.Experimental.@force_compile
    @nospecialize t11247_a
    @nospecialize t11248_a
    return t11232_g(false, t11247_a, t2471_g, t11248_a)
end
function t11246_g(t11249_a)
    Base.Experimental.@force_compile
    @nospecialize t11249_a
    return (t11250_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11250_a
        return t11246_g(t11249_a, t11250_a)
end
end
# source simp.ml:624:325706
function t11251_g(t11252_a)
    Base.Experimental.@force_compile
    @nospecialize t11252_a
    return t11232_g(true, t6264_g, t2471_g, t11252_a)
end
# source simp.ml:627:325794
function t11253_g(t11254_a)
    Base.Experimental.@force_compile
    @nospecialize t11254_a
    t11255_ar = ((t11217_g))(nothing)
    return t11232_g(true, t6264_g, t11255_ar, t11254_a)
end
# source simp.ml:630:325881
function t11256_g(t11257_a)
    Base.Experimental.@force_compile
    @nospecialize t11257_a
    return t11232_g(false, t6261_g, t2471_g, t11257_a)
end
# source simp.ml:633:325976
function t11258_g(t11259_a)
    Base.Experimental.@force_compile
    @nospecialize t11259_a
    t11260_ar = ((t11217_g))(nothing)
    return t11232_g(false, t6261_g, t11260_ar, t11259_a)
end
# source simp.ml:640:326311
function t11261_g(t11262_a, t11263_a)
    Base.Experimental.@force_compile
    @nospecialize t11262_a
    @nospecialize t11263_a
    t11264_ar = t11246_g(t11262_a, t11263_a)
    return ((t6333_g))(t11264_ar)
end
function t11261_g(t11265_a)
    Base.Experimental.@force_compile
    @nospecialize t11265_a
    return (t11266_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11266_a
        return t11261_g(t11265_a, t11266_a)
end
end
# source simp.ml:642:326383
function t11267_g(t11268_a)
    Base.Experimental.@force_compile
    @nospecialize t11268_a
    t11269_ar = t11251_g(t11268_a)
    return ((t6333_g))(t11269_ar)
end
# source simp.ml:644:326447
function t11270_g(t11271_a)
    Base.Experimental.@force_compile
    @nospecialize t11271_a
    t11272_ar = t11253_g(t11271_a)
    return ((t6333_g))(t11272_ar)
end
# source simp.ml:646:326501
function t11273_g(t11274_a)
    Base.Experimental.@force_compile
    @nospecialize t11274_a
    t11275_ar = t11256_g(t11274_a)
    return ((t6333_g))(t11275_ar)
end
# source simp.ml:648:326575
function t11276_g(t11277_a)
    Base.Experimental.@force_compile
    @nospecialize t11277_a
    t11278_ar = t11258_g(t11277_a)
    return ((t6333_g))(t11278_ar)
end
# source simp.ml:650:326639
function t11279_g(t11280_a, t11281_a)
    Base.Experimental.@force_compile
    @nospecialize t11280_a
    @nospecialize t11281_a
    t11282_ar = hyp(t11281_a)
    t11283_ar = (((t339_g))(ASSUME))(t11282_ar)
    t11284_ar = ml_append_list(t11283_ar, t11280_a)
    return (((t11267_g))(t11284_ar))(t11281_a)
end
function t11279_g(t11285_a)
    Base.Experimental.@force_compile
    @nospecialize t11285_a
    return (t11286_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11286_a
        return t11279_g(t11285_a, t11286_a)
end
end
# source simp.ml:653:326732
function t11287_g(t11288_a, t11289_a)
    Base.Experimental.@force_compile
    @nospecialize t11288_a
    @nospecialize t11289_a
    t11290_ar = hyp(t11289_a)
    t11291_ar = (((t339_g))(ASSUME))(t11290_ar)
    t11292_ar = ml_append_list(t11291_ar, t11288_a)
    return (((t11270_g))(t11292_ar))(t11289_a)
end
function t11287_g(t11293_a)
    Base.Experimental.@force_compile
    @nospecialize t11293_a
    return (t11294_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11294_a
        return t11287_g(t11293_a, t11294_a)
end
end
# source simp.ml:656:326815
function t11295_g(t11296_a, t11297_a)
    Base.Experimental.@force_compile
    @nospecialize t11296_a
    @nospecialize t11297_a
    t11298_ar = hyp(t11297_a)
    t11299_ar = (((t339_g))(ASSUME))(t11298_ar)
    t11300_ar = ml_append_list(t11299_ar, t11296_a)
    return (((t11273_g))(t11300_ar))(t11297_a)
end
function t11295_g(t11301_a)
    Base.Experimental.@force_compile
    @nospecialize t11301_a
    return (t11302_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11302_a
        return t11295_g(t11301_a, t11302_a)
end
end
# source simp.ml:659:326918
function t11303_g(t11304_a, t11305_a)
    Base.Experimental.@force_compile
    @nospecialize t11304_a
    @nospecialize t11305_a
    t11306_ar = hyp(t11305_a)
    t11307_ar = (((t339_g))(ASSUME))(t11306_ar)
    t11308_ar = ml_append_list(t11307_ar, t11304_a)
    return (((t11276_g))(t11308_ar))(t11305_a)
end
function t11303_g(t11309_a)
    Base.Experimental.@force_compile
    @nospecialize t11309_a
    return (t11310_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11310_a
        return t11303_g(t11309_a, t11310_a)
end
end
# source simp.ml:662:327011
function t11311_g(t11312_a, t11313_a)
    Base.Experimental.@force_compile
    @nospecialize t11312_a
    @nospecialize t11313_a
    t11314_ar = t11246_g(t11312_a, t11313_a)
    return ((t8871_g))(t11314_ar)
end
function t11311_g(t11315_a)
    Base.Experimental.@force_compile
    @nospecialize t11315_a
    return (t11316_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11316_a
        return t11311_g(t11315_a, t11316_a)
end
end
# source simp.ml:664:327081
function t11317_g(t11318_a)
    Base.Experimental.@force_compile
    @nospecialize t11318_a
    t11319_ar = t11251_g(t11318_a)
    return ((t8871_g))(t11319_ar)
end
# source simp.ml:666:327143
function t11320_g(t11321_a)
    Base.Experimental.@force_compile
    @nospecialize t11321_a
    t11322_ar = t11253_g(t11321_a)
    return ((t8871_g))(t11322_ar)
end
# source simp.ml:668:327195
function t11323_g(t11324_a)
    Base.Experimental.@force_compile
    @nospecialize t11324_a
    t11325_ar = t11256_g(t11324_a)
    return ((t8871_g))(t11325_ar)
end
# source simp.ml:670:327267
function t11326_g(t11327_a)
    Base.Experimental.@force_compile
    @nospecialize t11327_a
    t11328_ar = t11258_g(t11327_a)
    return ((t8871_g))(t11328_ar)
end
# source simp.ml:672:327329
const t11329_g = let
    ((t8824_g))(t11317_g)
end
# source simp.ml:675:327404
const t11330_g = let
    ((t8824_g))(t11320_g)
end
# source simp.ml:678:327469
const t11331_g = let
    ((t8824_g))(t11323_g)
end
# source simp.ml:681:327554
const t11332_g = let
    ((t8824_g))(t11326_g)
end
# source simp.ml:688:327870
function t11333_g(t11334_a, t11335_a, t11336_a, t11337_a)
    Base.Experimental.@force_compile
    @nospecialize t11334_a
    @nospecialize t11335_a
    @nospecialize t11336_a
    @nospecialize t11337_a
    l11338_ss_ = t450_g(t10724_g, t11337_a, t11335_a)
    t11339_ar = (((t11334_a))(l11338_ss_))(t11336_a)
    return t5964_g(t11339_ar)
end
function t11333_g(t11340_a)
    Base.Experimental.@force_compile
    @nospecialize t11340_a
    return (t11341_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11341_a
        return (t11342_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11342_a
        return (t11343_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11343_a
        return t11333_g(t11340_a, t11341_a, t11342_a, t11343_a)
end
end
end
end
# source simp.ml:692:327997
function t11344_g(t11345_a)
    Base.Experimental.@force_compile
    @nospecialize t11345_a
    return ((((t11333_g))(t11153_g))(t11345_a))(1)
end
# source simp.ml:694:328069
function t11346_g(t11347_a)
    Base.Experimental.@force_compile
    @nospecialize t11347_a
    return ((((t11333_g))(t11156_g))(t11347_a))(3)
end
# source simp.ml:700:328376
const t11348_g = let
    t11349_c = ((t10394_g))(true)
    _C28(t2471_g, t10601_g, PCons(t10488_g, NIL), t11349_c)
end
# source simp.ml:703:328462
const t11350_g = let
    l11351_rewmaker = ((t10394_g))(true)
    l11352_memo = ml_ref((NIL, t2471_g, t2471_g))
    l11365_cong_net = (t11353_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11353_a
        l11354_congs = ((t11231_g))(nothing)
        l11355_net = ((t11217_g))(nothing)
        t11356_lv = ml_deref(l11352_memo)
        l11357_congs0 = getfield((t11356_lv), 1)
        l11358_net0 = getfield((t11356_lv), 2)
        l11359_cnet0 = getfield((t11356_lv), 3)
        t11360_bl = ml_phys_eq(l11357_congs0, l11354_congs)
        t11361_br = false
        if t11360_bl
            t11361_br = ml_phys_eq(l11358_net0, l11355_net)
        end
        t11362_ifr = nothing
        if (t11361_br)
            t11362_ifr = l11359_cnet0
        else
            l11363_cnet = t450_g(t10373_g, l11354_congs, l11355_net)
            t11364_disc = ml_assign!(l11352_memo, (l11354_congs, l11355_net, l11363_cnet))
            t11362_ifr = l11363_cnet
        end
    return t11362_ifr
end
    (t11366_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11366_a
        l11367_cthms = t450_g(l11351_rewmaker, t11366_a, NIL)
        t11368_ar = ((l11365_cong_net))(nothing)
        t11369_ar = ((t10286_g))(true)
        l11370_net_ = t450_g(t11369_ar, l11367_cthms, t11368_ar)
    return _C28(l11370_net_, t10601_g, PCons(t10488_g, NIL), l11351_rewmaker)
end
end
# source simp.ml:720:329166
function t11371_g(t11372_a)
    Base.Experimental.@force_compile
    @nospecialize t11372_a
    t11373_ar = ((t11350_g))(NIL)
    return (((t11346_g))(t11373_ar))(t11372_a)
end
# source simp.ml:722:329221
function t11374_g(t11375_a)
    Base.Experimental.@force_compile
    @nospecialize t11375_a
    return (((t11346_g))(t11348_g))(t11375_a)
end
# source simp.ml:724:329276
function t11376_g(t11377_a)
    Base.Experimental.@force_compile
    @nospecialize t11377_a
    t11378_ar = ((t11350_g))(NIL)
    return (((t11344_g))(t11378_ar))(t11377_a)
end
# source simp.ml:726:329341
function t11379_g(t11380_a)
    Base.Experimental.@force_compile
    @nospecialize t11380_a
    t11381_ar = t11371_g(t11380_a)
    return ((t6333_g))(t11381_ar)
end
# source simp.ml:728:329389
function t11382_g(t11383_a)
    Base.Experimental.@force_compile
    @nospecialize t11383_a
    t11384_ar = t11374_g(t11383_a)
    return ((t6333_g))(t11384_ar)
end
# source simp.ml:730:329447
function t11385_g(t11386_a)
    Base.Experimental.@force_compile
    @nospecialize t11386_a
    t11387_ar = t11376_g(t11386_a)
    return ((t6333_g))(t11387_ar)
end
# source simp.ml:732:329505
function t11388_g(t11389_a)
    Base.Experimental.@force_compile
    @nospecialize t11389_a
    t11390_ar = t11371_g(t11389_a)
    return ((t8871_g))(t11390_ar)
end
# source simp.ml:734:329551
function t11391_g(t11392_a)
    Base.Experimental.@force_compile
    @nospecialize t11392_a
    t11393_ar = t11374_g(t11392_a)
    return ((t8871_g))(t11393_ar)
end
# source simp.ml:736:329607
function t11394_g(t11395_a)
    Base.Experimental.@force_compile
    @nospecialize t11395_a
    t11396_ar = t11376_g(t11395_a)
    return ((t8871_g))(t11396_ar)
end
# source simp.ml:738:329663
const t11397_g = let
    ((t8824_g))(t11388_g)
end
# source simp.ml:740:329698
const t11398_g = let
    ((t8824_g))(t11391_g)
end
# source simp.ml:742:329743
const t11399_g = let
    ((t8824_g))(t11394_g)
end
# source simp.ml:748:330029
function t11400_g(t11401_a)
    Base.Experimental.@force_compile
    @nospecialize t11401_a
    t11402_lv = dest_eq(t11401_a)
    l11403_cvs = getfield((t11402_lv), 1)
    l11404_t = getfield((t11402_lv), 2)
    t11405_lv = ((t1829_g))(l11403_cvs)
    l11406_v = getfield((t11405_lv), 1)
    l11407_vs = getfield((t11405_lv), 2)
    l11408_rs = t1824_g((l11407_vs, l11404_t))
    l11409_eq = mk_eq((l11408_rs, l11406_v))
    t11410_ar = ASSUME(l11409_eq)
    t11411_ar = ((t374_g))(l11407_vs)
    l11416_th1 = t450_g((t11412_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11412_a
        return (t11413_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11413_a
            t11414_ar = t5860_g(t11413_a, t11412_a)
            t11415_ar = ((t5990_g))(t5839_g)
    return t6333_g(t11415_ar, t11414_ar)
end
end, t11411_ar, t11410_ar)
    t11417_ar = (((t6920_g))(l11407_vs))(l11416_th1)
    t11418_ar = t6974_g(l11406_v, t11417_ar)
    l11419_th2 = t7028_g(l11406_v, t11418_ar)
    t11420_ar = REFL(l11408_rs)
    t11421_tp = ((t6931_g))((l11406_v, l11409_eq))
    t11422_ar = (t11421_tp, l11408_rs)
    t11423_ar = (((t6937_g))(t11422_ar))(t11420_ar)
    l11424_th3 = t6468_g(t11423_ar, l11419_th2)
    return (t11425_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11425_a
        l11428_gl = t11425_a
        l11426_asl = getfield((t11425_a), 1)
        l11427_w = getfield((t11425_a), 2)
        t11429_ar = frees(l11427_w)
        t11430_ar = (((t301_g))(t783_g))(frees)
        t11431_ar = (((t301_g))(t11430_ar))(concl)
        t11432_ar = (((t301_g))(t11431_ar))(ml_snd)
        l11433_avoids = t450_g(t11432_ar, l11426_asl, t11429_ar)
        t11434_ifr = nothing
        if (t764_g(l11406_v, l11433_avoids))
            t11434_ifr = ml_failwith("ABBREV_TAC: variable already used")
        else
            t11434_ifr = ((((t9489_g))((t11435_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t11435_a
                t11436_ar = ((t8694_g))(t11435_a)
                t11437_ar = t11323_g(PCons(t11435_a, NIL))
                t11438_ar = t11273_g(PCons(t11435_a, NIL))
                t11439_ar = ((t8749_g))(t11438_ar)
                t11440_ar = (((t8548_g))(t11439_ar))(t11437_ar)
    return (((t8548_g))(t11440_ar))(t11436_ar)
end))(l11424_th3))(l11428_gl)
        end
    return t11434_ifr
end
end
# source simp.ml:766:330760
function t11441_g(t11442_a)
    Base.Experimental.@force_compile
    @nospecialize t11442_a
    t11443_ar = ((ml_curried(ml_eq, 2)))(t11442_a)
    t11444_ar = (((t301_g))(t11443_ar))(ml_fst)
    t11445_ar = (((t301_g))(t11444_ar))(dest_var)
    t11446_ar = (((t301_g))(t11445_ar))(t5819_g)
    t11447_ar = (((t301_g))(t11446_ar))(concl)
    t11448_ar = ((t425_g))(t11447_ar)
    t11449_ar = (((t301_g))(t8981_g))(t5870_g)
    t11450_ar = (((t301_g))(t11449_ar))(t11448_ar)
    t11451_ar = ((t8739_g))(t11450_ar)
    return (((t8548_g))(t11451_ar))(t8989_g)
end
# source simp.ml:769:330893
