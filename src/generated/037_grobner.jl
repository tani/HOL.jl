# Generated from HOL Light source `grobner.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# Type and constructor declarations from grobner.ml
mutable struct _C239
    f1;
end
ml_tag(::_C239) = 1000000
ml_fields(x::_C239) = (x.f1)
mutable struct _C240
    f1;
    f2;
end
ml_tag(::_C240) = 1000001
ml_fields(x::_C240) = (x.f1, x.f2)
mutable struct _C241
    f1;
    f2;
end
ml_tag(::_C241) = 1000002
ml_fields(x::_C241) = (x.f1, x.f2)
mutable struct _C242
    f1;
    f2;
end
ml_tag(::_C242) = 1000003
ml_fields(x::_C242) = (x.f1, x.f2)
# source grobner.ml:22:1372012
# source grobner.ml:32:1372380
const t51534_g = let
    l51545_morder_lt = (t51535_a) -> begin
    @nospecialize t51535_a
        return (t51536_a) -> begin
    @nospecialize t51536_a
            l51537_n1 = t325_g(t51535_a)
            l51538_n2 = t325_g(t51536_a)
            t51539_bl = ml_lt(l51537_n1, l51538_n2)
            t51540_br = true
            if !(t51539_bl)
                t51541_bl = ml_eq(l51537_n1, l51538_n2)
                t51542_br = false
                if t51541_bl
                    t51543_ar = t332_g(t51536_a)
                    t51544_ar = t332_g(t51535_a)
                    t51542_br = ml_gt(t51544_ar, t51543_ar)
                end
                t51540_br = t51542_br
            end
    return t51540_br
end
end
    l51549_mconst = (t51546_a) -> begin
    @nospecialize t51546_a
        t51548_c = (((t339_g))((t51547_a) -> begin
    @nospecialize t51547_a
    return 0
end))(t51546_a)
    return PCons(0, t51548_c)
end
    l51554_grob_neg = t339_g((t51550_a) -> begin
    @nospecialize t51550_a
        l51551_c = getfield((t51550_a), 1)
        l51552_m = getfield((t51550_a), 2)
        t51553_tp = bn_minus_num(l51551_c)
    return (t51553_tp, l51552_m)
end)
    t51555_cell = MLRef(nothing)
    t51555_cell[] = (t51556_a) -> begin
    @nospecialize t51556_a
        return (t51557_a) -> begin
    @nospecialize t51557_a
            t51558_scrut = (t51556_a, t51557_a)
            t51559_m = nothing
            t51560_md = false
            if !t51560_md
                l51561_l2 = nothing
                if ((getfield((t51558_scrut), 1)) isa PNil)
                    l51561_l2 = getfield((t51558_scrut), 2)
                    t51559_m = l51561_l2
                    t51560_md = true
                end
            end
            if !t51560_md
                l51562_l1 = nothing
                if ((getfield((t51558_scrut), 2)) isa PNil)
                    l51562_l1 = getfield((t51558_scrut), 1)
                    t51559_m = l51562_l1
                    t51560_md = true
                end
            end
            if !t51560_md
                l51564_c1 = nothing
                l51565_m1 = nothing
                l51563_o1 = nothing
                l51567_c2 = nothing
                l51568_m2 = nothing
                l51566_o2 = nothing
                if (((getfield((t51558_scrut), 1)) isa PCons) && ((getfield((t51558_scrut), 2)) isa PCons))
                    l51564_c1 = getfield((getfield((getfield((t51558_scrut), 1)), :head)), 1)
                    l51565_m1 = getfield((getfield((getfield((t51558_scrut), 1)), :head)), 2)
                    l51563_o1 = getfield((getfield((t51558_scrut), 1)), :tail)
                    l51567_c2 = getfield((getfield((getfield((t51558_scrut), 2)), :head)), 1)
                    l51568_m2 = getfield((getfield((getfield((t51558_scrut), 2)), :head)), 2)
                    l51566_o2 = getfield((getfield((t51558_scrut), 2)), :tail)
                    t51569_ifr = nothing
                    if (ml_eq(l51565_m1, l51568_m2))
                        l51570_c = bn_add_slash(l51564_c1, l51567_c2)
                        l51571_rest = (((t51555_cell[]))(l51563_o1))(l51566_o2)
                        t51572_ifr = nothing
                        if (bn_eq_slash(l51570_c, t948_g))
                            t51572_ifr = l51571_rest
                        else
                            t51572_ifr = PCons((l51570_c, l51565_m1), l51571_rest)
                        end
                        t51569_ifr = t51572_ifr
                    else
                        t51573_ifr = nothing
                        if ((((l51545_morder_lt))(l51568_m2))(l51565_m1))
                            t51574_c = (((t51555_cell[]))(l51563_o1))(t51557_a)
                            t51573_ifr = PCons((l51564_c1, l51565_m1), t51574_c)
                        else
                            t51575_c = (((t51555_cell[]))(t51556_a))(l51566_o2)
                            t51573_ifr = PCons((l51567_c2, l51568_m2), t51575_c)
                        end
                        t51569_ifr = t51573_ifr
                    end
                    t51559_m = t51569_ifr
                    t51560_md = true
                end
            end
            if !t51560_md
                throw(Match_failure("grobner.ml", 53, 4))
            end
    return t51559_m
end
end
    l51579_grob_sub = (t51576_a) -> begin
    @nospecialize t51576_a
        return (t51577_a) -> begin
    @nospecialize t51577_a
            t51578_ar = ((l51554_grob_neg))(t51577_a)
    return (((t51555_cell[]))(t51576_a))(t51578_ar)
end
end
    l51588_grob_mmul = (t51580_a) -> begin
    @nospecialize t51580_a
        l51581_c1 = getfield((t51580_a), 1)
        l51582_m1 = getfield((t51580_a), 2)
        return (t51583_a) -> begin
    @nospecialize t51583_a
            l51584_c2 = getfield((t51583_a), 1)
            l51585_m2 = getfield((t51583_a), 2)
            t51586_tp = t384_g(ml_curried(ml_iadd, 2), l51582_m1, l51585_m2)
            t51587_tp = bn_mul_slash(l51581_c1, l51584_c2)
    return (t51587_tp, t51586_tp)
end
end
    t51589_cell = MLRef(nothing)
    t51589_cell[] = (t51590_a) -> begin
    @nospecialize t51590_a
        return (t51591_a) -> begin
    @nospecialize t51591_a
            t51592_ar = ((l51588_grob_mmul))(t51590_a)
    return (((t339_g))(t51592_ar))(t51591_a)
end
end
    t51593_cell = MLRef(nothing)
    t51593_cell[] = (t51594_a) -> begin
    @nospecialize t51594_a
        return (t51595_a) -> begin
    @nospecialize t51595_a
            t51596_scrut = t51594_a
            t51597_m = nothing
            t51598_md = false
            if !t51598_md
                if ((t51596_scrut) isa PNil)
                    t51597_m = NIL
                    t51598_md = true
                end
            end
            if !t51598_md
                l51600_h1 = nothing
                l51599_t1 = nothing
                if ((t51596_scrut) isa PCons)
                    l51600_h1 = getfield((t51596_scrut), :head)
                    l51599_t1 = getfield((t51596_scrut), :tail)
                    t51601_ar = (((t51593_cell[]))(l51599_t1))(t51595_a)
                    t51602_ar = (((t51589_cell[]))(l51600_h1))(t51595_a)
                    t51597_m = (((t51555_cell[]))(t51602_ar))(t51601_ar)
                    t51598_md = true
                end
            end
            if !t51598_md
                throw(Match_failure("grobner.ml", 70, 4))
            end
    return t51597_m
end
end
    l51613_grob_inv = (t51603_a) -> begin
    @nospecialize t51603_a
        t51604_scrut = t51603_a
        t51605_m = nothing
        t51606_md = false
        if !t51606_md
            l51607_c = nothing
            l51608_vs = nothing
            if (((t51604_scrut) isa PCons) && ((getfield((t51604_scrut), :tail)) isa PNil))
                l51607_c = getfield((getfield((t51604_scrut), :head)), 1)
                l51608_vs = getfield((getfield((t51604_scrut), :head)), 2)
                if (t592_g((t51609_a) -> begin
    @nospecialize t51609_a
    return ml_eq(t51609_a, 0)
end, l51608_vs))
                    t51610_ifr = nothing
                    if (bn_eq_slash(l51607_c, t948_g))
                        t51610_ifr = ml_failwith("grob_inv: division by zero")
                    else
                        t51611_tp = bn_div_slash(t949_g, l51607_c)
                        t51612_c = (t51611_tp, l51608_vs)
                        t51610_ifr = PCons(t51612_c, NIL)
                    end
                    t51605_m = t51610_ifr
                    t51606_md = true
                end
            end
        end
        if !t51606_md
            t51605_m = ml_failwith("grob_inv: non-constant divisor polynomial")
            t51606_md = true
        end
        if !t51606_md
            throw(Match_failure("grobner.ml", 75, 4))
        end
    return t51605_m
end
    l51625_grob_div = (t51614_a) -> begin
    @nospecialize t51614_a
        return (t51615_a) -> begin
    @nospecialize t51615_a
            t51616_scrut = t51615_a
            t51617_m = nothing
            t51618_md = false
            if !t51618_md
                l51619_c = nothing
                l51620_l = nothing
                if (((t51616_scrut) isa PCons) && ((getfield((t51616_scrut), :tail)) isa PNil))
                    l51619_c = getfield((getfield((t51616_scrut), :head)), 1)
                    l51620_l = getfield((getfield((t51616_scrut), :head)), 2)
                    if (t592_g((t51621_a) -> begin
    @nospecialize t51621_a
    return ml_eq(t51621_a, 0)
end, l51620_l))
                        t51622_ifr = nothing
                        if (bn_eq_slash(l51619_c, t948_g))
                            t51622_ifr = ml_failwith("grob_div: division by zero")
                        else
                            t51623_tp = bn_div_slash(t949_g, l51619_c)
                            t51624_ar = (t51623_tp, l51620_l)
                            t51622_ifr = (((t51589_cell[]))(t51624_ar))(t51614_a)
                        end
                        t51617_m = t51622_ifr
                        t51618_md = true
                    end
                end
            end
            if !t51618_md
                t51617_m = ml_failwith("grob_div: non-constant divisor polynomial")
                t51618_md = true
            end
            if !t51618_md
                throw(Match_failure("grobner.ml", 82, 4))
            end
    return t51617_m
end
end
    t51626_cell = MLRef(nothing)
    t51626_cell[] = (t51627_a) -> begin
    @nospecialize t51627_a
        return (t51628_a) -> begin
    @nospecialize t51628_a
            return (t51629_a) -> begin
    @nospecialize t51629_a
                t51630_ifr = nothing
                if (ml_lt(t51629_a, 0))
                    t51630_ifr = ml_failwith("grob_pow: negative power")
                else
                    t51631_ifr = nothing
                    if (ml_eq(t51629_a, 0))
                        t51632_tp = ((l51549_mconst))(t51627_a)
                        t51633_c = (t949_g, t51632_tp)
                        t51631_ifr = PCons(t51633_c, NIL)
                    else
                        t51634_ar = ml_isub(t51629_a, 1)
                        t51635_ar = ((((t51626_cell[]))(t51627_a))(t51628_a))(t51634_ar)
                        t51631_ifr = (((t51593_cell[]))(t51628_a))(t51635_ar)
                    end
                    t51630_ifr = t51631_ifr
                end
    return t51630_ifr
end
end
end
    l51647_mdiv = (t51636_a) -> begin
    @nospecialize t51636_a
        l51637_c1 = getfield((t51636_a), 1)
        l51638_m1 = getfield((t51636_a), 2)
        return (t51639_a) -> begin
    @nospecialize t51639_a
            l51640_c2 = getfield((t51639_a), 1)
            l51641_m2 = getfield((t51639_a), 2)
            t51645_tp = t384_g((t51642_a) -> begin
    @nospecialize t51642_a
                return (t51643_a) -> begin
    @nospecialize t51643_a
                    t51644_ifr = nothing
                    if (ml_lt(t51642_a, t51643_a))
                        t51644_ifr = ml_failwith("mdiv")
                    else
                        t51644_ifr = ml_isub(t51642_a, t51643_a)
                    end
    return t51644_ifr
end
end, l51638_m1, l51641_m2)
            t51646_tp = bn_div_slash(l51637_c1, l51640_c2)
    return (t51646_tp, t51645_tp)
end
end
    l51659_mlcm = (t51648_a) -> begin
    @nospecialize t51648_a
        l51649_c1 = getfield((t51648_a), 1)
        l51650_m1 = getfield((t51648_a), 2)
        return (t51651_a) -> begin
    @nospecialize t51651_a
            l51652_c2 = getfield((t51651_a), 1)
            l51653_m2 = getfield((t51651_a), 2)
            t51654_ar = t332_g(l51653_m2)
            t51655_ar = t332_g(l51650_m1)
            l51656_m = t384_g(ml_curried(ml_max, 2), t51655_ar, t51654_ar)
            t51657_c = t450_g(ml_curried(ml_iadd, 2), l51656_m, 0)
            t51658_tp = PCons(t51657_c, l51656_m)
    return (t949_g, t51658_tp)
end
end
    t51660_cell = MLRef(nothing)
    t51660_cell[] = (t51661_a) -> begin
    @nospecialize t51661_a
        return (t51662_a) -> begin
    @nospecialize t51662_a
            t51663_scrut = (t51661_a, t51662_a)
            t51664_m = nothing
            t51665_md = false
            if !t51665_md
                l51667_x1 = nothing
                l51666_o1 = nothing
                l51669_x2 = nothing
                l51668_o2 = nothing
                if (((getfield((t51663_scrut), 1)) isa PCons) && ((getfield((t51663_scrut), 2)) isa PCons))
                    l51667_x1 = getfield((getfield((t51663_scrut), 1)), :head)
                    l51666_o1 = getfield((getfield((t51663_scrut), 1)), :tail)
                    l51669_x2 = getfield((getfield((t51663_scrut), 2)), :head)
                    l51668_o2 = getfield((getfield((t51663_scrut), 2)), :tail)
                    t51670_bl = ml_le(l51667_x1, l51669_x2)
                    t51671_br = false
                    if t51670_bl
                        t51671_br = (((t51660_cell[]))(l51666_o1))(l51668_o2)
                    end
                    t51664_m = t51671_br
                    t51665_md = true
                end
            end
            if !t51665_md
                t51664_m = true
                t51665_md = true
            end
            if !t51665_md
                throw(Match_failure("grobner.ml", 113, 4))
            end
    return t51664_m
end
end
    l51695_reduceb = (t51672_a) -> begin
    @nospecialize t51672_a
        return (t51673_a) -> begin
    @nospecialize t51673_a
            t51681_lv = t684_g((t51674_a) -> begin
    @nospecialize t51674_a
                l51675_p = getfield((t51674_a), 1)
                t51676_bl = ml_neq(l51675_p, NIL)
                t51677_br = false
                if t51676_bl
                    t51678_ar = ml_snd(t51672_a)
                    t51679_ar = t325_g(l51675_p)
                    t51680_ar = ml_snd(t51679_ar)
                    t51677_br = (((t51660_cell[]))(t51680_ar))(t51678_ar)
                end
    return t51677_br
end, t51673_a)
            l51682_pol = getfield((t51681_lv), 1)
            l51683_hpol = getfield((t51681_lv), 2)
            t51684_ar = t325_g(l51682_pol)
            t51685_lv = (((l51647_mdiv))(t51672_a))(t51684_ar)
            l51686_c = getfield((t51685_lv), 1)
            l51687_m = getfield((t51685_lv), 2)
            t51688_tp = bn_minus_num(l51686_c)
            t51689_c = (t51688_tp, l51687_m)
            t51690_tp = _C240(t51689_c, l51683_hpol)
            t51691_ar = t332_g(l51682_pol)
            t51692_tp = bn_minus_num(l51686_c)
            t51693_ar = (t51692_tp, l51687_m)
            t51694_tp = (((t51589_cell[]))(t51693_ar))(t51691_ar)
    return (t51694_tp, t51690_tp)
end
end
    t51696_cell = MLRef(nothing)
    t51696_cell[] = (t51697_a) -> begin
    @nospecialize t51697_a
        return (t51698_a) -> begin
    @nospecialize t51698_a
            l51699_pol = getfield((t51698_a), 1)
            l51700_hist = getfield((t51698_a), 2)
            t51701_scrut = l51699_pol
            t51702_m = nothing
            t51703_md = false
            if !t51703_md
                if ((t51701_scrut) isa PNil)
                    t51702_m = (l51699_pol, l51700_hist)
                    t51703_md = true
                end
            end
            if !t51703_md
                l51705_cm = nothing
                l51704_ptl = nothing
                if ((t51701_scrut) isa PCons)
                    l51705_cm = getfield((t51701_scrut), :head)
                    l51704_ptl = getfield((t51701_scrut), :tail)
                    t51706_tryr = nothing
                    try
                        t51708_lv = (((l51695_reduceb))(l51705_cm))(t51697_a)
                        l51709_q = getfield((t51708_lv), 1)
                        l51710_hnew = getfield((t51708_lv), 2)
                        t51711_tp = (((t51555_cell[]))(l51709_q))(l51704_ptl)
                        t51712_ar = (t51711_tp, _C241(l51710_hnew, l51700_hist))
                        t51706_tryr = (((t51696_cell[]))(t51697_a))(t51712_ar)
                    catch t51713_exn
                        if !(t51713_exn isa MLException); rethrow(); end
                        t51707_tryd = false
                        if !t51707_tryd
                            if ((t51713_exn) isa HolError)
                                t51714_lv = (((t51696_cell[]))(t51697_a))((l51704_ptl, l51700_hist))
                                l51715_q = getfield((t51714_lv), 1)
                                l51716_hist_ = getfield((t51714_lv), 2)
                                t51706_tryr = (PCons(l51705_cm, l51715_q), l51716_hist_)
                                t51707_tryd = true
                            end
                        end
                        if !t51707_tryd; rethrow(); end
                    end
                    t51702_m = t51706_tryr
                    t51703_md = true
                end
            end
            if !t51703_md
                throw(Match_failure("grobner.ml", 133, 4))
            end
    return t51702_m
end
end
    l51725_orthogonal = (t51717_a) -> begin
    @nospecialize t51717_a
        return (t51718_a) -> begin
    @nospecialize t51718_a
            return (t51719_a) -> begin
    @nospecialize t51719_a
                t51720_ar = t325_g(t51719_a)
                t51721_ar = t325_g(t51718_a)
                t51722_ar = (((l51588_grob_mmul))(t51721_ar))(t51720_ar)
                t51723_ar = ml_snd(t51722_ar)
                t51724_ar = ml_snd(t51717_a)
    return ml_eq(t51724_ar, t51723_ar)
end
end
end
    l51756_spoly = (t51726_a) -> begin
    @nospecialize t51726_a
        return (t51727_a) -> begin
    @nospecialize t51727_a
            return (t51728_a) -> begin
    @nospecialize t51728_a
                t51729_scrut = (t51727_a, t51728_a)
                t51730_m = nothing
                t51731_md = false
                if !t51731_md
                    l51732_h = nothing
                    l51733_p = nothing
                    if ((getfield((getfield((t51729_scrut), 1)), 1)) isa PNil)
                        l51732_h = getfield((getfield((t51729_scrut), 1)), 2)
                        l51733_p = getfield((t51729_scrut), 2)
                        t51730_m = (NIL, l51732_h)
                        t51731_md = true
                    end
                end
                if !t51731_md
                    l51734_p = nothing
                    l51735_h = nothing
                    if ((getfield((getfield((t51729_scrut), 2)), 1)) isa PNil)
                        l51734_p = getfield((t51729_scrut), 1)
                        l51735_h = getfield((getfield((t51729_scrut), 2)), 2)
                        t51730_m = (NIL, l51735_h)
                        t51731_md = true
                    end
                end
                if !t51731_md
                    l51737_cm1 = nothing
                    l51736_ptl1 = nothing
                    l51738_his1 = nothing
                    l51740_cm2 = nothing
                    l51739_ptl2 = nothing
                    l51741_his2 = nothing
                    if (((getfield((getfield((t51729_scrut), 1)), 1)) isa PCons) && ((getfield((getfield((t51729_scrut), 2)), 1)) isa PCons))
                        l51737_cm1 = getfield((getfield((getfield((t51729_scrut), 1)), 1)), :head)
                        l51736_ptl1 = getfield((getfield((getfield((t51729_scrut), 1)), 1)), :tail)
                        l51738_his1 = getfield((getfield((t51729_scrut), 1)), 2)
                        l51740_cm2 = getfield((getfield((getfield((t51729_scrut), 2)), 1)), :head)
                        l51739_ptl2 = getfield((getfield((getfield((t51729_scrut), 2)), 1)), :tail)
                        l51741_his2 = getfield((getfield((t51729_scrut), 2)), 2)
                        t51742_tp = ml_snd(t51726_a)
                        t51743_ar = ml_fst(t51726_a)
                        t51744_tp = bn_minus_num(t51743_ar)
                        t51745_ar = (t51744_tp, t51742_tp)
                        t51746_c = (((l51647_mdiv))(t51745_ar))(l51740_cm2)
                        t51747_c = _C240(t51746_c, l51741_his2)
                        t51748_c = (((l51647_mdiv))(t51726_a))(l51737_cm1)
                        t51749_c = _C240(t51748_c, l51738_his1)
                        t51750_tp = _C241(t51749_c, t51747_c)
                        t51751_ar = (((l51647_mdiv))(t51726_a))(l51740_cm2)
                        t51752_ar = (((t51589_cell[]))(t51751_ar))(l51739_ptl2)
                        t51753_ar = (((l51647_mdiv))(t51726_a))(l51737_cm1)
                        t51754_ar = (((t51589_cell[]))(t51753_ar))(l51736_ptl1)
                        t51755_tp = (((l51579_grob_sub))(t51754_ar))(t51752_ar)
                        t51730_m = (t51755_tp, t51750_tp)
                        t51731_md = true
                    end
                end
                if !t51731_md
                    throw(Match_failure("grobner.ml", 153, 4))
                end
    return t51730_m
end
end
end
    l51774_monic = (t51757_a) -> begin
    @nospecialize t51757_a
        l51758_pol = getfield((t51757_a), 1)
        l51759_hist = getfield((t51757_a), 2)
        t51760_ifr = nothing
        if (ml_eq(l51758_pol, NIL))
            t51760_ifr = (l51758_pol, l51759_hist)
        else
            t51761_lv = t325_g(l51758_pol)
            l51762_c_ = getfield((t51761_lv), 1)
            l51763_m_ = getfield((t51761_lv), 2)
            t51764_ar = ((t284_g))(0)
            t51765_tp = (((t339_g))(t51764_ar))(l51763_m_)
            t51766_tp = bn_div_slash(t949_g, l51762_c_)
            t51767_c = (t51766_tp, t51765_tp)
            t51768_tp = _C240(t51767_c, l51759_hist)
            t51773_tp = (((t339_g))((t51769_a) -> begin
    @nospecialize t51769_a
                l51770_c = getfield((t51769_a), 1)
                l51771_m = getfield((t51769_a), 2)
                t51772_tp = bn_div_slash(l51770_c, l51762_c_)
    return (t51772_tp, l51771_m)
end))(l51758_pol)
            t51760_ifr = (t51773_tp, t51768_tp)
        end
    return t51760_ifr
end
    l51781_forder = (t51775_a) -> begin
    @nospecialize t51775_a
        l51776_c1 = getfield((getfield((t51775_a), 1)), 1)
        l51777_m1 = getfield((getfield((t51775_a), 1)), 2)
        return (t51778_a) -> begin
    @nospecialize t51778_a
            l51779_c2 = getfield((getfield((t51778_a), 1)), 1)
            l51780_m2 = getfield((getfield((t51778_a), 1)), 2)
    return (((l51545_morder_lt))(l51777_m1))(l51780_m2)
end
end
    l51789_constant_poly = (t51782_a) -> begin
    @nospecialize t51782_a
        t51783_ar = ((t632_g))(t51782_a)
        t51784_bl = ml_eq(t51783_ar, 1)
        t51785_br = false
        if t51784_bl
            t51786_ar = t325_g(t51782_a)
            t51787_ar = ml_snd(t51786_ar)
            t51788_ar = ((ml_curried(ml_eq, 2)))(0)
            t51785_br = t592_g(t51788_ar, t51787_ar)
        end
    return t51785_br
end
    l51859_update = (t51790_a) -> begin
    @nospecialize t51790_a
        l51791_basis = getfield((t51790_a), 1)
        l51792_pairs = getfield((t51790_a), 2)
        return (t51793_a) -> begin
    @nospecialize t51793_a
            l51795_ph = t51793_a
            l51794_p = getfield((t51793_a), 1)
            t51796_ar = t325_g(l51794_p)
            l51797_m = ml_snd(t51796_ar)
            t51803_ar = (((t339_g))((t51798_a) -> begin
    @nospecialize t51798_a
                t51799_ar = t325_g(l51794_p)
                t51800_ar = ml_fst(t51798_a)
                t51801_ar = t325_g(t51800_ar)
                t51802_tp = (((l51659_mlcm))(t51801_ar))(t51799_ar)
    return (t51802_tp, (t51798_a, l51795_ph))
end))(l51791_basis)
            t51808_lv = t653_g((t51804_a) -> begin
    @nospecialize t51804_a
                l51805_l = getfield((t51804_a), 1)
                l51806_q = getfield((getfield((t51804_a), 2)), 1)
                t51807_ar = ml_fst(l51806_q)
    return ((((l51725_orthogonal))(l51805_l))(t51807_ar))(l51794_p)
end, t51803_ar)
            l51809_orth = getfield((t51808_lv), 1)
            l51810_rest = getfield((t51808_lv), 2)
            t51811_ar = (((t1110_g))(l51781_forder))(l51810_rest)
            l51821_cps = t463_g((t51812_a) -> begin
    @nospecialize t51812_a
                l51814_cp = t51812_a
                l51813_l = getfield((t51812_a), 1)
                return (t51815_a) -> begin
    @nospecialize t51815_a
                    t51820_ifr = nothing
                    if (t620_g((t51816_a) -> begin
    @nospecialize t51816_a
                        l51817_l_ = getfield((t51816_a), 1)
                        t51818_ar = ml_snd(l51813_l)
                        t51819_ar = ml_snd(l51817_l_)
    return (((t51660_cell[]))(t51819_ar))(t51818_ar)
end, t51815_a))
                        t51820_ifr = t51815_a
                    else
                        t51820_ifr = PCons(l51814_cp, t51815_a)
                    end
    return t51820_ifr
end
end, t51811_ar, l51809_orth)
            t51822_ar = ((t632_g))(l51809_orth)
            t51823_ar = ((t632_g))(l51821_cps)
            t51824_ar = ml_isub(t51823_ar, t51822_ar)
            t51825_ar = t724_g(t51824_ar, l51821_cps)
            t51826_ar = ml_fst(t51825_ar)
            l51827_newcps = ((t374_g))(t51826_ar)
            l51850_oldcps = t640_g((t51828_a) -> begin
    @nospecialize t51828_a
                l51829_l = getfield((t51828_a), 1)
                l51830_q1 = getfield((getfield((t51828_a), 2)), 1)
                l51831_q2 = getfield((getfield((t51828_a), 2)), 2)
                t51832_ar = ml_snd(l51829_l)
                t51833_ar = (((t51660_cell[]))(l51797_m))(t51832_ar)
                t51834_bl = ml_not(t51833_ar)
                t51835_br = true
                if !(t51834_bl)
                    t51836_ar = ml_snd(l51829_l)
                    t51837_ar = t325_g(l51794_p)
                    t51838_ar = ml_fst(l51830_q1)
                    t51839_ar = t325_g(t51838_ar)
                    t51840_ar = (((l51659_mlcm))(t51839_ar))(t51837_ar)
                    t51841_ar = ml_snd(t51840_ar)
                    t51842_bl = ml_eq(t51841_ar, t51836_ar)
                    t51843_br = true
                    if !(t51842_bl)
                        t51844_ar = ml_snd(l51829_l)
                        t51845_ar = t325_g(l51794_p)
                        t51846_ar = ml_fst(l51831_q2)
                        t51847_ar = t325_g(t51846_ar)
                        t51848_ar = (((l51659_mlcm))(t51847_ar))(t51845_ar)
                        t51849_ar = ml_snd(t51848_ar)
                        t51843_br = ml_eq(t51849_ar, t51844_ar)
                    end
                    t51835_br = t51843_br
                end
    return t51835_br
end, l51792_pairs)
            t51851_tp = t1090_g(l51781_forder, l51850_oldcps, l51827_newcps)
            t51857_c = t640_g((t51852_a) -> begin
    @nospecialize t51852_a
                l51853_q = getfield((t51852_a), 1)
                t51854_ar = t325_g(l51853_q)
                t51855_ar = ml_snd(t51854_ar)
                t51856_ar = (((t51660_cell[]))(l51797_m))(t51855_ar)
    return ml_not(t51856_ar)
end, l51791_basis)
            t51858_tp = PCons(l51795_ph, t51857_c)
    return (t51858_tp, t51851_tp)
end
end
    t51860_cell = MLRef(nothing)
    t51860_cell[] = (t51861_a) -> begin
    @nospecialize t51861_a
        return (t51862_a) -> begin
    @nospecialize t51862_a
            l51863_basis = getfield((t51862_a), 1)
            l51864_pairs = getfield((t51862_a), 2)
            t51865_ar = ((t632_g))(l51864_pairs)
            t51866_ar = ml_string_of_int(t51865_ar)
            t51867_ar = ml_string_concat(t51866_ar, " critical pairs")
            t51868_ar = ml_string_concat(" basis elements and ", t51867_ar)
            t51869_ar = ((t632_g))(l51863_basis)
            t51870_ar = ml_string_of_int(t51869_ar)
            t51871_ar = ml_string_concat(t51870_ar, t51868_ar)
            t51872_disc = ml_format_print_string(t51871_ar)
            t51873_disc = ml_format_print_newline(nothing)
            t51874_scrut = l51864_pairs
            t51875_m = nothing
            t51876_md = false
            if !t51876_md
                if ((t51874_scrut) isa PNil)
                    t51875_m = l51863_basis
                    t51876_md = true
                end
            end
            if !t51876_md
                l51878_l = nothing
                l51879_p1 = nothing
                l51880_p2 = nothing
                l51877_opairs = nothing
                if ((t51874_scrut) isa PCons)
                    l51878_l = getfield((getfield((t51874_scrut), :head)), 1)
                    l51879_p1 = getfield((getfield((getfield((t51874_scrut), :head)), 2)), 1)
                    l51880_p2 = getfield((getfield((getfield((t51874_scrut), :head)), 2)), 2)
                    l51877_opairs = getfield((t51874_scrut), :tail)
                    t51881_ar = ((((l51756_spoly))(l51878_l))(l51879_p1))(l51880_p2)
                    t51882_ar = (((t51696_cell[]))(l51863_basis))(t51881_ar)
                    t51883_lv = ((l51774_monic))(t51882_ar)
                    l51884_sp = getfield((t51883_lv), 1)
                    l51885_hist = getfield((t51883_lv), 2)
                    t51886_ifr = nothing
                    if (ml_eq(l51884_sp, NIL))
                        t51886_ifr = (((t51860_cell[]))(t51861_a))((l51863_basis, l51877_opairs))
                    else
                        l51887_sph = (l51884_sp, _C242(t51861_a, l51885_hist))
                        t51888_ifr = nothing
                        if (((l51789_constant_poly))(l51884_sp))
                            t51888_ifr = PCons(l51887_sph, l51863_basis)
                        else
                            t51889_ar = (((l51859_update))((l51863_basis, l51877_opairs)))(l51887_sph)
                            t51890_ar = ml_iadd(t51861_a, 1)
                            t51888_ifr = (((t51860_cell[]))(t51890_ar))(t51889_ar)
                        end
                        t51886_ifr = t51888_ifr
                    end
                    t51875_m = t51886_ifr
                    t51876_md = true
                end
            end
            if !t51876_md
                throw(Match_failure("grobner.ml", 221, 4))
            end
    return t51875_m
end
end
    t51891_cell = MLRef(nothing)
    t51891_cell[] = (t51892_a) -> begin
    @nospecialize t51892_a
        return (t51893_a) -> begin
    @nospecialize t51893_a
            t51894_scrut = t51893_a
            t51895_m = nothing
            t51896_md = false
            if !t51896_md
                if ((t51894_scrut) isa PNil)
                    t51897_ar = ((t374_g))(t51892_a)
                    t51895_m = (((t339_g))(l51774_monic))(t51897_ar)
                    t51896_md = true
                end
            end
            if !t51896_md
                l51899_p = nothing
                l51898_ps = nothing
                if ((t51894_scrut) isa PCons)
                    l51899_p = getfield((t51894_scrut), :head)
                    l51898_ps = getfield((t51894_scrut), :tail)
                    t51900_ar = ml_append_list(t51892_a, l51898_ps)
                    l51901_p_ = (((t51696_cell[]))(t51900_ar))(l51899_p)
                    t51902_ar = ml_fst(l51901_p_)
                    t51903_ifr = nothing
                    if (ml_eq(t51902_ar, NIL))
                        t51903_ifr = (((t51891_cell[]))(t51892_a))(l51898_ps)
                    else
                        t51903_ifr = (((t51891_cell[]))(PCons(l51901_p_, t51892_a)))(l51898_ps)
                    end
                    t51895_m = t51903_ifr
                    t51896_md = true
                end
            end
            if !t51896_md
                throw(Match_failure("grobner.ml", 235, 4))
            end
    return t51895_m
end
end
    l51927_grobner = (t51904_a) -> begin
    @nospecialize t51904_a
        t51905_ar = ((t632_g))(t51904_a)
        t51906_ar = ml_isub(t51905_ar, 1)
        t51907_ar = t584_g(0, t51906_ar)
        l51910_npols = t384_g((t51908_a) -> begin
    @nospecialize t51908_a
            return (t51909_a) -> begin
    @nospecialize t51909_a
    return (t51908_a, _C239(t51909_a))
end
end, t51904_a, t51907_ar)
        l51913_phists = t640_g((t51911_a) -> begin
    @nospecialize t51911_a
            l51912_p = getfield((t51911_a), 1)
    return ml_neq(l51912_p, NIL)
end, l51910_npols)
        t51914_ar = (((t339_g))(l51774_monic))(l51913_phists)
        l51915_bas0 = (((t51891_cell[]))(NIL))(t51914_ar)
        t51916_ar = ((t632_g))(l51915_bas0)
        t51917_ar = ml_isub(t51916_ar, 1)
        t51918_ar = t584_g(0, t51917_ar)
        l51923_bas = t384_g((t51919_a) -> begin
    @nospecialize t51919_a
            l51920_p = getfield((t51919_a), 1)
            l51921_h = getfield((t51919_a), 2)
            return (t51922_a) -> begin
    @nospecialize t51922_a
    return (l51920_p, _C242(t51922_a, l51921_h))
end
end, l51915_bas0, t51918_ar)
        t51924_ar = ((t289_g))(l51859_update)
        t51925_ar = t450_g(t51924_ar, l51923_bas, (NIL, NIL))
        t51926_ar = ((t632_g))(l51923_bas)
    return (((t51860_cell[]))(t51926_ar))(t51925_ar)
end
    l51940_grobner_refute = (t51928_a) -> begin
    @nospecialize t51928_a
        l51929_gb = ((l51927_grobner))(t51928_a)
        t51939_ar = t684_g((t51930_a) -> begin
    @nospecialize t51930_a
            l51931_p = getfield((t51930_a), 1)
            l51932_h = getfield((t51930_a), 2)
            t51933_ar = ((t632_g))(l51931_p)
            t51934_bl = ml_eq(t51933_ar, 1)
            t51935_br = false
            if t51934_bl
                t51936_ar = t325_g(l51931_p)
                t51937_ar = ml_snd(t51936_ar)
                t51938_ar = ((ml_curried(ml_eq, 2)))(0)
                t51935_br = t592_g(t51938_ar, t51937_ar)
            end
    return t51935_br
end, l51929_gb)
    return ml_snd(t51939_ar)
end
    l51986_resolve_proof = (t51941_a) -> begin
    @nospecialize t51941_a
        return (t51942_a) -> begin
    @nospecialize t51942_a
            l51943_cache = ml_hashtbl_create(100)
            t51944_cell = MLRef(nothing)
            t51944_cell[] = (t51945_a) -> begin
    @nospecialize t51945_a
                t51946_scrut = t51945_a
                t51947_m = nothing
                t51948_md = false
                if !t51948_md
                    if (((t51946_scrut) isa _C239) && (ml_equal((getfield((t51946_scrut), :f1)), -1)))
                        t51947_m = NIL
                        t51948_md = true
                    end
                end
                if !t51948_md
                    l51949_m = nothing
                    if ((t51946_scrut) isa _C239)
                        l51949_m = getfield((t51946_scrut), :f1)
                        t51950_tp = ((l51549_mconst))(t51941_a)
                        t51951_c = (t949_g, t51950_tp)
                        t51952_tp = PCons(t51951_c, NIL)
                        t51953_c = (l51949_m, t51952_tp)
                        t51947_m = PCons(t51953_c, NIL)
                        t51948_md = true
                    end
                end
                if !t51948_md
                    l51954_k = nothing
                    l51955_lin = nothing
                    if ((t51946_scrut) isa _C242)
                        l51954_k = getfield((t51946_scrut), :f1)
                        l51955_lin = getfield((t51946_scrut), :f2)
                        t51956_tryr = nothing
                        try
                            t51956_tryr = ml_hashtbl_find(l51943_cache, l51954_k)
                        catch t51958_exn
                            if !(t51958_exn isa MLException); rethrow(); end
                            t51957_tryd = false
                            if !t51957_tryd
                                if ((t51958_exn) isa Not_found)
                                    l51959_lis = ((t51944_cell[]))(l51955_lin)
                                    t51960_disc = ml_hashtbl_add(l51943_cache, l51954_k, l51959_lis)
                                    t51956_tryr = l51959_lis
                                    t51957_tryd = true
                                end
                            end
                            if !t51957_tryd; rethrow(); end
                        end
                        t51947_m = t51956_tryr
                        t51948_md = true
                    end
                end
                if !t51948_md
                    l51961_pol = nothing
                    l51962_lin = nothing
                    if ((t51946_scrut) isa _C240)
                        l51961_pol = getfield((t51946_scrut), :f1)
                        l51962_lin = getfield((t51946_scrut), :f2)
                        l51963_lis = ((t51944_cell[]))(l51962_lin)
                        t51947_m = (((t339_g))((t51964_a) -> begin
    @nospecialize t51964_a
                            l51965_n = getfield((t51964_a), 1)
                            l51966_p = getfield((t51964_a), 2)
                            t51967_tp = (((t51589_cell[]))(l51961_pol))(l51966_p)
    return (l51965_n, t51967_tp)
end))(l51963_lis)
                        t51948_md = true
                    end
                end
                if !t51948_md
                    l51968_lin1 = nothing
                    l51969_lin2 = nothing
                    if ((t51946_scrut) isa _C241)
                        l51968_lin1 = getfield((t51946_scrut), :f1)
                        l51969_lin2 = getfield((t51946_scrut), :f2)
                        l51970_lis1 = ((t51944_cell[]))(l51968_lin1)
                        l51971_lis2 = ((t51944_cell[]))(l51969_lin2)
                        t51972_ar = (((t339_g))(ml_fst))(l51971_lis2)
                        t51973_ar = (((t339_g))(ml_fst))(l51970_lis1)
                        t51974_ar = t783_g(t51973_ar, t51972_ar)
                        l51975_dom = t918_g(t51974_ar)
                        t51947_m = (((t339_g))((t51976_a) -> begin
    @nospecialize t51976_a
                            t51977_tryr = nothing
                            try
                                t51977_tryr = t816_g(t51976_a, l51970_lis1)
                            catch t51979_exn
                                if !(t51979_exn isa MLException); rethrow(); end
                                t51978_tryd = false
                                if !t51978_tryd
                                    if ((t51979_exn) isa HolError)
                                        t51977_tryr = NIL
                                        t51978_tryd = true
                                    end
                                end
                                if !t51978_tryd; rethrow(); end
                            end
                            l51980_a = t51977_tryr
                            t51981_tryr = nothing
                            try
                                t51981_tryr = t816_g(t51976_a, l51971_lis2)
                            catch t51983_exn
                                if !(t51983_exn isa MLException); rethrow(); end
                                t51982_tryd = false
                                if !t51982_tryd
                                    if ((t51983_exn) isa HolError)
                                        t51981_tryr = NIL
                                        t51982_tryd = true
                                    end
                                end
                                if !t51982_tryd; rethrow(); end
                            end
                            l51984_b = t51981_tryr
                            t51985_tp = (((t51555_cell[]))(l51980_a))(l51984_b)
    return (t51976_a, t51985_tp)
end))(l51975_dom)
                        t51948_md = true
                    end
                end
                if !t51948_md
                    throw(Match_failure("grobner.ml", 269, 6))
                end
    return t51947_m
end
    return ((t51944_cell[]))(t51942_a)
end
end
    l52005_grobner_weak = (t51987_a) -> begin
    @nospecialize t51987_a
        return (t51988_a) -> begin
    @nospecialize t51988_a
            t51989_ar = ((l51940_grobner_refute))(t51988_a)
            l51990_cert = (((l51986_resolve_proof))(t51987_a))(t51989_ar)
            t51991_ar = (((t301_g))(t960_g))(t959_g)
            t51992_ar = (((t301_g))(t51991_ar))(ml_fst)
            t51993_ar = ((t450_g))(t51992_ar)
            t51994_ar = (((t301_g))(t51993_ar))(ml_snd)
            l51995_l = t450_g(t51994_ar, l51990_cert, t949_g)
            t52004_tp = (((t339_g))((t51996_a) -> begin
    @nospecialize t51996_a
                l51997_i = getfield((t51996_a), 1)
                l51998_p = getfield((t51996_a), 2)
                t52003_tp = (((t339_g))((t51999_a) -> begin
    @nospecialize t51999_a
                    l52000_d = getfield((t51999_a), 1)
                    l52001_m = getfield((t51999_a), 2)
                    t52002_tp = bn_mul_slash(l51995_l, l52000_d)
    return (t52002_tp, l52001_m)
end))(l51998_p)
    return (l51997_i, t52003_tp)
end))(l51990_cert)
    return (l51995_l, t52004_tp)
end
end
    l52016_grobner_ideal = (t52006_a) -> begin
    @nospecialize t52006_a
        return (t52007_a) -> begin
    @nospecialize t52007_a
            return (t52008_a) -> begin
    @nospecialize t52008_a
                t52009_tp = ((l51554_grob_neg))(t52008_a)
                t52010_ar = (t52009_tp, _C239(-1))
                t52011_ar = ((l51927_grobner))(t52007_a)
                t52012_lv = (((t51696_cell[]))(t52011_ar))(t52010_ar)
                l52013_pol_ = getfield((t52012_lv), 1)
                l52014_h = getfield((t52012_lv), 2)
                t52015_ifr = nothing
                if (ml_neq(l52013_pol_, NIL))
                    t52015_ifr = ml_failwith("grobner_ideal: not in the ideal")
                else
                    t52015_ifr = (((l51986_resolve_proof))(t52006_a))(l52014_h)
                end
    return t52015_ifr
end
end
end
    l52080_grobner_strong = (t52017_a) -> begin
    @nospecialize t52017_a
        return (t52018_a) -> begin
    @nospecialize t52018_a
            return (t52019_a) -> begin
    @nospecialize t52019_a
                t52020_ifr = nothing
                if (ml_eq(t52019_a, NIL))
                    t52020_ifr = (1, t949_g, NIL)
                else
                    t52021_c = concl(t6480_g)
                    l52022_vars_ = PCons(t52021_c, t52017_a)
                    t52024_c = (((t339_g))((t52023_a) -> begin
    @nospecialize t52023_a
    return 0
end))(t52017_a)
                    t52025_c = PCons(1, t52024_c)
                    t52026_tp = PCons(1, t52025_c)
                    t52027_c = (t949_g, t52026_tp)
                    l52028_grob_z = PCons(t52027_c, NIL)
                    t52029_tp = ((l51549_mconst))(l52022_vars_)
                    t52030_c = (t949_g, t52029_tp)
                    l52031_grob_1 = PCons(t52030_c, NIL)
                    l52039_augment = t339_g((t52032_a) -> begin
    @nospecialize t52032_a
                        l52033_c = getfield((t52032_a), 1)
                        l52034_m = getfield((t52032_a), 2)
                        t52035_c = t332_g(l52034_m)
                        t52036_c = PCons(0, t52035_c)
                        t52037_c = t325_g(l52034_m)
                        t52038_tp = PCons(t52037_c, t52036_c)
    return (l52033_c, t52038_tp)
end)
                    l52040_pols_ = (((t339_g))(l52039_augment))(t52018_a)
                    l52041_pol_ = ((l52039_augment))(t52019_a)
                    t52042_ar = (((t51593_cell[]))(l52028_grob_z))(l52041_pol_)
                    t52043_c = (((l51579_grob_sub))(t52042_ar))(l52031_grob_1)
                    l52044_allpols = PCons(t52043_c, l52040_pols_)
                    t52045_lv = (((l52005_grobner_weak))(l52022_vars_))(l52044_allpols)
                    l52046_l = getfield((t52045_lv), 1)
                    l52047_cert = getfield((t52045_lv), 2)
                    t52048_ar = (((t301_g))(ml_curried(ml_max, 2)))(t325_g)
                    t52049_ar = (((t301_g))(t52048_ar))(t332_g)
                    t52050_ar = (((t301_g))(t52049_ar))(ml_snd)
                    t52051_ar = ((t450_g))(t52050_ar)
                    t52052_ar = (((t301_g))(t52051_ar))(ml_snd)
                    l52053_d = t450_g(t52052_ar, l52047_cert, 0)
                    l52067_transform_monomial = (t52054_a) -> begin
    @nospecialize t52054_a
                        l52055_c = getfield((t52054_a), 1)
                        l52056_m = getfield((t52054_a), 2)
                        t52057_ar = t332_g(l52056_m)
                        l52058_k = t325_g(t52057_ar)
                        t52059_ar = ml_isub(l52053_d, l52058_k)
                        t52060_ar = ((((t51626_cell[]))(t52017_a))(t52019_a))(t52059_ar)
                        t52061_ar = t332_g(l52056_m)
                        t52062_c = t332_g(t52061_ar)
                        t52063_ar = t325_g(l52056_m)
                        t52064_c = ml_isub(t52063_ar, l52058_k)
                        t52065_tp = PCons(t52064_c, t52062_c)
                        t52066_ar = (l52055_c, t52065_tp)
    return (((t51589_cell[]))(t52066_ar))(t52060_ar)
end
                    l52070_transform_polynomial = (t52068_a) -> begin
    @nospecialize t52068_a
                        t52069_ar = (((t301_g))(t51555_cell[]))(l52067_transform_monomial)
    return t450_g(t52069_ar, t52068_a, NIL)
end
                    t52073_ar = t640_g((t52071_a) -> begin
    @nospecialize t52071_a
                        l52072_k = getfield((t52071_a), 1)
    return ml_neq(l52072_k, 0)
end, l52047_cert)
                    l52079_cert_ = (((t339_g))((t52074_a) -> begin
    @nospecialize t52074_a
                        l52075_c = getfield((t52074_a), 1)
                        l52076_q = getfield((t52074_a), 2)
                        t52077_tp = ((l52070_transform_polynomial))(l52076_q)
                        t52078_tp = ml_isub(l52075_c, 1)
    return (t52078_tp, t52077_tp)
end))(t52073_ar)
                    t52020_ifr = (l52053_d, l52046_l, l52079_cert_)
                end
    return t52020_ifr
end
end
end
    t52081_ar = ((t11397_g))(NIL)
    t52082_c = ((t6377_g))(t13768_g)
    t52083_ar = PCons(t52082_c, NIL)
    t52084_ar = t11326_g(t52083_ar)
    t52085_c = t5809_g("c:A")
    t52086_c = PCons(t52085_c, NIL)
    t52087_c = t5809_g("d:A")
    t52088_c = PCons(t52087_c, t52086_c)
    t52089_c = t5809_g("n:A")
    t52090_c = PCons(t52089_c, t52088_c)
    t52091_c = t5809_g("n0:A")
    t52092_ar = PCons(t52091_c, t52090_c)
    t52093_ar = ((t6823_g))(t52092_ar)
    t52094_ar = (((t301_g))(t9046_g))(t52093_ar)
    t52095_ar = t9571_g(t52094_ar)
    t52096_ar = ((t8574_g))(t9225_g)
    t52097_c = ((t6377_g))(t13762_g)
    t52098_ar = PCons(t52097_c, NIL)
    t52099_ar = ((t11330_g))(t52098_ar)
    t52100_ar = ((t8574_g))(t9225_g)
    t52101_ar = (((t8548_g))(t52100_ar))(t9550_g)
    t52102_ar = (((t8548_g))(t52101_ar))(t52099_ar)
    t52103_ar = (((t8548_g))(t52102_ar))(t52096_ar)
    t52104_ar = (((t8548_g))(t52103_ar))(t9020_g)
    t52105_ar = (((t8548_g))(t52104_ar))(t9550_g)
    t52106_ar = (((t8548_g))(t52105_ar))(t52095_ar)
    t52107_ar = (((t8548_g))(t52106_ar))(t52084_ar)
    t52108_tp = (((t8548_g))(t52107_ar))(t52081_ar)
    t52109_tp = t5809_g("!(add:A->A->A) (mul:A->A->A) (n0:A).\n          (!x. mul n0 x = n0) /\\\n          (!x y z. (add x y = add x z) <=> (y = z)) /\\\n          (!w x y z. (add (mul w y) (mul x z) = add (mul w z) (mul x y)) <=>\n                     (w = x) \\/ (y = z))\n          ==> (!a b c d. ~(a = b) /\\ ~(c = d) <=>\n                         ~(add (mul a c) (mul b d) =\n                           add (mul a d) (mul b c))) /\\\n              (!n a b c d. ~(n = n0)\n                           ==> (a = b) /\\ ~(c = d)\n                               ==> ~(add a (mul n c) = add b (mul n d)))")
    t52110_ar = (t52109_tp, t52108_tp)
    l52111_pth_step = t9927_g(t52110_ar)
    t52112_ar = t5809_g("(p ==> F) ==> (~q = p) ==> q")
    t52113_ar = ((t14044_g))(t52112_ar)
    l52114_FINAL_RULE = t8160_g(t52113_ar)
    l52115_false_tm = t5809_g("F")
    t52116_cell = MLRef(nothing)
    t52116_cell[] = (t52117_a) -> begin
    @nospecialize t52117_a
        return (t52118_a) -> begin
    @nospecialize t52118_a
            t52119_scrut = t52118_a
            t52120_m = nothing
            t52121_md = false
            if !t52121_md
                l52122_l = nothing
                l52123_r = nothing
                if (((t52119_scrut) isa Application) && (((getfield((t52119_scrut), :fn)) isa Application) && (((getfield((getfield((t52119_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t52119_scrut), :fn)), :fn)), :name)), "\\/")))))
                    l52122_l = getfield((getfield((t52119_scrut), :fn)), :arg)
                    l52123_r = getfield((t52119_scrut), :arg)
                    t52124_ar = (((t52116_cell[]))(t52117_a))(l52123_r)
                    t52125_ar = (((t52116_cell[]))(t52117_a))(l52122_l)
                    t52126_ar = ASSUME(t52118_a)
                    t52120_m = ((((t7113_g))(t52126_ar))(t52125_ar))(t52124_ar)
                    t52121_md = true
                end
            end
            if !t52121_md
                t52120_m = ((t52117_a))(t52118_a)
                t52121_md = true
            end
            if !t52121_md
                throw(Match_failure("grobner.ml", 354, 4))
            end
    return t52120_m
end
end
    (t52127_a) -> begin
    @nospecialize t52127_a
        l52128_ring_dest_const = getfield((t52127_a), 1)
        l52129_ring_mk_const = getfield((t52127_a), 2)
        l52130_RING_EQ_CONV = getfield((t52127_a), 3)
        l52131_ring_neg_tm = getfield((t52127_a), 4)
        l52132_ring_add_tm = getfield((t52127_a), 5)
        l52133_ring_sub_tm = getfield((t52127_a), 6)
        l52134_ring_inv_tm = getfield((t52127_a), 7)
        l52135_ring_mul_tm = getfield((t52127_a), 8)
        l52136_ring_div_tm = getfield((t52127_a), 9)
        l52137_ring_pow_tm = getfield((t52127_a), 10)
        l52138_RING_INTEGRAL = getfield((t52127_a), 11)
        l52139_RABINOWITSCH_THM = getfield((t52127_a), 12)
        l52140_RING_NORMALIZE_CONV = getfield((t52127_a), 13)
        t52141_ar = t11246_g(t6263_g, PCons(t11672_g, PCons(t11675_g, PCons(t11678_g, PCons(t13896_g, PCons(t13901_g, PCons(t11684_g, PCons(t11687_g, PCons(t11690_g, PCons(t11702_g, PCons(t11705_g, NIL)))))))))))
        t52142_ar = concl(l52139_RABINOWITSCH_THM)
        t52143_ar = ((t2146_g))(t52142_ar)
        t52144_ar = ml_snd(t52143_ar)
        t52145_ifr = nothing
        if (t6432_g(t52144_ar))
            t52145_ifr = t11246_g(t6261_g, PCons(l52139_RABINOWITSCH_THM, NIL))
        else
            t52145_ifr = t5918_g
        end
        t52146_ar = t52145_ifr
        t52147_ar = ((t6264_g))(t5839_g)
        t52148_ar = (((t5919_g))(t52147_ar))(t14375_g)
        t52149_ar = (((t5919_g))(t52148_ar))(t15563_g)
        t52150_ar = (((t5919_g))(t52149_ar))(t15053_g)
        t52151_ar = (((t5919_g))(t52150_ar))(t52146_ar)
        l52152_INITIAL_CONV = (((t5919_g))(t52151_ar))(t52141_ar)
        l52158_ring_dest_neg = (t52153_a) -> begin
    @nospecialize t52153_a
            t52154_lv = dest_comb(t52153_a)
            l52155_l = getfield((t52154_lv), 1)
            l52156_r = getfield((t52154_lv), 2)
            t52157_ifr = nothing
            if (ml_eq(l52155_l, l52131_ring_neg_tm))
                t52157_ifr = l52156_r
            else
                t52157_ifr = ml_failwith("ring_dest_neg")
            end
    return t52157_ifr
end
        l52164_ring_dest_inv = (t52159_a) -> begin
    @nospecialize t52159_a
            t52160_lv = dest_comb(t52159_a)
            l52161_l = getfield((t52160_lv), 1)
            l52162_r = getfield((t52160_lv), 2)
            t52163_ifr = nothing
            if (ml_eq(l52161_l, l52134_ring_inv_tm))
                t52163_ifr = l52162_r
            else
                t52163_ifr = ml_failwith("ring_dest_inv")
            end
    return t52163_ifr
end
        l52165_ring_dest_add = ((t2115_g))(l52132_ring_add_tm)
        l52166_ring_mk_add = ((t2126_g))(l52132_ring_add_tm)
        l52167_ring_dest_sub = ((t2115_g))(l52133_ring_sub_tm)
        l52168_ring_dest_mul = ((t2115_g))(l52135_ring_mul_tm)
        l52169_ring_mk_mul = ((t2126_g))(l52135_ring_mul_tm)
        l52170_ring_dest_div = ((t2115_g))(l52136_ring_div_tm)
        l52171_ring_dest_pow = ((t2115_g))(l52137_ring_pow_tm)
        l52172_ring_mk_pow = ((t2126_g))(l52137_ring_pow_tm)
        t52173_cell = MLRef(nothing)
        t52173_cell[] = (t52174_a) -> begin
    @nospecialize t52174_a
            return (t52175_a) -> begin
    @nospecialize t52175_a
                t52176_ifr = nothing
                if (t416_g(l52128_ring_dest_const, t52174_a))
                    t52176_ifr = t52175_a
                else
                    t52177_ifr = nothing
                    if (t416_g(l52158_ring_dest_neg, t52174_a))
                        t52178_ar = rand(t52174_a)
                        t52177_ifr = (((t52173_cell[]))(t52178_ar))(t52175_a)
                    else
                        t52179_bl = t416_g(l52171_ring_dest_pow, t52174_a)
                        t52180_br = false
                        if t52179_bl
                            t52181_ar = rand(t52174_a)
                            t52180_br = ((t43361_g))(t52181_ar)
                        end
                        t52182_ifr = nothing
                        if (t52180_br)
                            t52183_ar = ((t5817_g))(t52174_a)
                            t52182_ifr = (((t52173_cell[]))(t52183_ar))(t52175_a)
                        else
                            t52184_bl = t416_g(l52165_ring_dest_add, t52174_a)
                            t52185_br = true
                            if !(t52184_bl)
                                t52186_bl = t416_g(l52167_ring_dest_sub, t52174_a)
                                t52187_br = true
                                if !(t52186_bl)
                                    t52187_br = t416_g(l52168_ring_dest_mul, t52174_a)
                                end
                                t52185_br = t52187_br
                            end
                            t52188_ifr = nothing
                            if (t52185_br)
                                t52189_ar = rand(t52174_a)
                                t52190_ar = (((t52173_cell[]))(t52189_ar))(t52175_a)
                                t52191_ar = ((t5817_g))(t52174_a)
                                t52188_ifr = (((t52173_cell[]))(t52191_ar))(t52190_ar)
                            else
                                t52192_ifr = nothing
                                if (t416_g(l52164_ring_dest_inv, t52174_a))
                                    t52193_ar = rand(t52174_a)
                                    l52194_gvs = (((t52173_cell[]))(t52193_ar))(NIL)
                                    t52195_ifr = nothing
                                    if (ml_eq(l52194_gvs, NIL))
                                        t52195_ifr = t52175_a
                                    else
                                        t52195_ifr = PCons(t52174_a, t52175_a)
                                    end
                                    t52192_ifr = t52195_ifr
                                else
                                    t52196_ifr = nothing
                                    if (t416_g(l52170_ring_dest_div, t52174_a))
                                        t52197_ar = ((t5817_g))(t52174_a)
                                        l52198_lvs = (((t52173_cell[]))(t52197_ar))(t52175_a)
                                        t52199_ar = rand(t52174_a)
                                        l52200_gvs = (((t52173_cell[]))(t52199_ar))(NIL)
                                        t52201_ifr = nothing
                                        if (ml_eq(l52200_gvs, NIL))
                                            t52201_ifr = l52198_lvs
                                        else
                                            t52201_ifr = PCons(t52174_a, t52175_a)
                                        end
                                        t52196_ifr = t52201_ifr
                                    else
                                        t52196_ifr = PCons(t52174_a, t52175_a)
                                    end
                                    t52192_ifr = t52196_ifr
                                end
                                t52188_ifr = t52192_ifr
                            end
                            t52182_ifr = t52188_ifr
                        end
                        t52177_ifr = t52182_ifr
                    end
                    t52176_ifr = t52177_ifr
                end
    return t52176_ifr
end
end
        t52202_cell = MLRef(nothing)
        t52202_cell[] = (t52203_a) -> begin
    @nospecialize t52203_a
            return (t52204_a) -> begin
    @nospecialize t52204_a
                t52205_tryr = nothing
                try
                    t52207_ar = t764_g(t52204_a, t52203_a)
                    t52208_ifr = nothing
                    if (ml_not(t52207_ar))
                        t52208_ifr = ml_failwith("")
                    else
                        t52211_c = (((t339_g))((t52209_a) -> begin
    @nospecialize t52209_a
                            t52210_ifr = nothing
                            if (ml_eq(t52209_a, t52204_a))
                                t52210_ifr = 1
                            else
                                t52210_ifr = 0
                            end
    return t52210_ifr
end))(t52203_a)
                        t52212_tp = PCons(1, t52211_c)
                        t52213_c = (t949_g, t52212_tp)
                        t52208_ifr = PCons(t52213_c, NIL)
                    end
                    t52205_tryr = t52208_ifr
                catch t52214_exn
                    if !(t52214_exn isa MLException); rethrow(); end
                    t52206_tryd = false
                    if !t52206_tryd
                        if ((t52214_exn) isa HolError)
                            t52215_tryr = nothing
                            try
                                l52217_x = ((l52128_ring_dest_const))(t52204_a)
                                t52218_ifr = nothing
                                if (bn_eq_slash(l52217_x, t948_g))
                                    t52218_ifr = NIL
                                else
                                    t52219_tp = ((l51549_mconst))(t52203_a)
                                    t52220_c = (l52217_x, t52219_tp)
                                    t52218_ifr = PCons(t52220_c, NIL)
                                end
                                t52215_tryr = t52218_ifr
                            catch t52221_exn
                                if !(t52221_exn isa MLException); rethrow(); end
                                t52216_tryd = false
                                if !t52216_tryd
                                    if ((t52221_exn) isa HolError)
                                        t52222_tryr = nothing
                                        try
                                            t52224_ar = ((l52158_ring_dest_neg))(t52204_a)
                                            t52225_ar = (((t52202_cell[]))(t52203_a))(t52224_ar)
                                            t52222_tryr = ((l51554_grob_neg))(t52225_ar)
                                        catch t52226_exn
                                            if !(t52226_exn isa MLException); rethrow(); end
                                            t52223_tryd = false
                                            if !t52223_tryd
                                                if ((t52226_exn) isa HolError)
                                                    t52227_tryr = nothing
                                                    try
                                                        t52229_ar = ((l52164_ring_dest_inv))(t52204_a)
                                                        t52230_ar = (((t52202_cell[]))(t52203_a))(t52229_ar)
                                                        t52227_tryr = ((l51613_grob_inv))(t52230_ar)
                                                    catch t52231_exn
                                                        if !(t52231_exn isa MLException); rethrow(); end
                                                        t52228_tryd = false
                                                        if !t52228_tryd
                                                            if ((t52231_exn) isa HolError)
                                                                t52232_tryr = nothing
                                                                try
                                                                    t52234_lv = ((l52165_ring_dest_add))(t52204_a)
                                                                    l52235_l = getfield((t52234_lv), 1)
                                                                    l52236_r = getfield((t52234_lv), 2)
                                                                    t52237_ar = (((t52202_cell[]))(t52203_a))(l52236_r)
                                                                    t52238_ar = (((t52202_cell[]))(t52203_a))(l52235_l)
                                                                    t52232_tryr = (((t51555_cell[]))(t52238_ar))(t52237_ar)
                                                                catch t52239_exn
                                                                    if !(t52239_exn isa MLException); rethrow(); end
                                                                    t52233_tryd = false
                                                                    if !t52233_tryd
                                                                        if ((t52239_exn) isa HolError)
                                                                            t52240_tryr = nothing
                                                                            try
                                                                                t52242_lv = ((l52167_ring_dest_sub))(t52204_a)
                                                                                l52243_l = getfield((t52242_lv), 1)
                                                                                l52244_r = getfield((t52242_lv), 2)
                                                                                t52245_ar = (((t52202_cell[]))(t52203_a))(l52244_r)
                                                                                t52246_ar = (((t52202_cell[]))(t52203_a))(l52243_l)
                                                                                t52240_tryr = (((l51579_grob_sub))(t52246_ar))(t52245_ar)
                                                                            catch t52247_exn
                                                                                if !(t52247_exn isa MLException); rethrow(); end
                                                                                t52241_tryd = false
                                                                                if !t52241_tryd
                                                                                    if ((t52247_exn) isa HolError)
                                                                                        t52248_tryr = nothing
                                                                                        try
                                                                                            t52250_lv = ((l52168_ring_dest_mul))(t52204_a)
                                                                                            l52251_l = getfield((t52250_lv), 1)
                                                                                            l52252_r = getfield((t52250_lv), 2)
                                                                                            t52253_ar = (((t52202_cell[]))(t52203_a))(l52252_r)
                                                                                            t52254_ar = (((t52202_cell[]))(t52203_a))(l52251_l)
                                                                                            t52248_tryr = (((t51593_cell[]))(t52254_ar))(t52253_ar)
                                                                                        catch t52255_exn
                                                                                            if !(t52255_exn isa MLException); rethrow(); end
                                                                                            t52249_tryd = false
                                                                                            if !t52249_tryd
                                                                                                if ((t52255_exn) isa HolError)
                                                                                                    t52256_tryr = nothing
                                                                                                    try
                                                                                                        t52258_lv = ((l52170_ring_dest_div))(t52204_a)
                                                                                                        l52259_l = getfield((t52258_lv), 1)
                                                                                                        l52260_r = getfield((t52258_lv), 2)
                                                                                                        t52261_ar = (((t52202_cell[]))(t52203_a))(l52260_r)
                                                                                                        t52262_ar = (((t52202_cell[]))(t52203_a))(l52259_l)
                                                                                                        t52256_tryr = (((l51625_grob_div))(t52262_ar))(t52261_ar)
                                                                                                    catch t52263_exn
                                                                                                        if !(t52263_exn isa MLException); rethrow(); end
                                                                                                        t52257_tryd = false
                                                                                                        if !t52257_tryd
                                                                                                            if ((t52263_exn) isa HolError)
                                                                                                                t52264_tryr = nothing
                                                                                                                try
                                                                                                                    t52266_lv = ((l52171_ring_dest_pow))(t52204_a)
                                                                                                                    l52267_l = getfield((t52266_lv), 1)
                                                                                                                    l52268_r = getfield((t52266_lv), 2)
                                                                                                                    t52269_ar = t43358_g(l52268_r)
                                                                                                                    t52270_ar = (((t52202_cell[]))(t52203_a))(l52267_l)
                                                                                                                    t52264_tryr = ((((t51626_cell[]))(t52203_a))(t52270_ar))(t52269_ar)
                                                                                                                catch t52271_exn
                                                                                                                    if !(t52271_exn isa MLException); rethrow(); end
                                                                                                                    t52265_tryd = false
                                                                                                                    if !t52265_tryd
                                                                                                                        if ((t52271_exn) isa HolError)
                                                                                                                            t52264_tryr = ml_failwith("grobify_term: unknown or invalid term")
                                                                                                                            t52265_tryd = true
                                                                                                                        end
                                                                                                                    end
                                                                                                                    if !t52265_tryd; rethrow(); end
                                                                                                                end
                                                                                                                t52256_tryr = t52264_tryr
                                                                                                                t52257_tryd = true
                                                                                                            end
                                                                                                        end
                                                                                                        if !t52257_tryd; rethrow(); end
                                                                                                    end
                                                                                                    t52248_tryr = t52256_tryr
                                                                                                    t52249_tryd = true
                                                                                                end
                                                                                            end
                                                                                            if !t52249_tryd; rethrow(); end
                                                                                        end
                                                                                        t52240_tryr = t52248_tryr
                                                                                        t52241_tryd = true
                                                                                    end
                                                                                end
                                                                                if !t52241_tryd; rethrow(); end
                                                                            end
                                                                            t52232_tryr = t52240_tryr
                                                                            t52233_tryd = true
                                                                        end
                                                                    end
                                                                    if !t52233_tryd; rethrow(); end
                                                                end
                                                                t52227_tryr = t52232_tryr
                                                                t52228_tryd = true
                                                            end
                                                        end
                                                        if !t52228_tryd; rethrow(); end
                                                    end
                                                    t52222_tryr = t52227_tryr
                                                    t52223_tryd = true
                                                end
                                            end
                                            if !t52223_tryd; rethrow(); end
                                        end
                                        t52215_tryr = t52222_tryr
                                        t52216_tryd = true
                                    end
                                end
                                if !t52216_tryd; rethrow(); end
                            end
                            t52205_tryr = t52215_tryr
                            t52206_tryd = true
                        end
                    end
                    if !t52206_tryd; rethrow(); end
                end
    return t52205_tryr
end
end
        l52279_grobify_equation = (t52272_a) -> begin
    @nospecialize t52272_a
            return (t52273_a) -> begin
    @nospecialize t52273_a
                t52274_lv = dest_eq(t52273_a)
                l52275_l = getfield((t52274_lv), 1)
                l52276_r = getfield((t52274_lv), 2)
                t52277_ar = (((t52202_cell[]))(t52272_a))(l52276_r)
                t52278_ar = (((t52202_cell[]))(t52272_a))(l52275_l)
    return (((l51579_grob_sub))(t52278_ar))(t52277_ar)
end
end
        l52294_grobify_equations = (t52280_a) -> begin
    @nospecialize t52280_a
            l52281_cjs = ((t2141_g))(t52280_a)
            l52287_rawvars = t450_g((t52282_a) -> begin
    @nospecialize t52282_a
                return (t52283_a) -> begin
    @nospecialize t52283_a
                    t52284_ar = rand(t52282_a)
                    t52285_ar = (((t52173_cell[]))(t52284_ar))(t52283_a)
                    t52286_ar = ((t5817_g))(t52282_a)
    return (((t52173_cell[]))(t52286_ar))(t52285_ar)
end
end, l52281_cjs, NIL)
            t52288_ar = t918_g(l52287_rawvars)
            l52291_vars = t889_g((t52289_a) -> begin
    @nospecialize t52289_a
                return (t52290_a) -> begin
    @nospecialize t52290_a
    return ml_lt(t52289_a, t52290_a)
end
end, t52288_ar)
            t52292_ar = ((l52279_grobify_equation))(l52291_vars)
            t52293_tp = (((t339_g))(t52292_ar))(l52281_cjs)
    return (l52291_vars, t52293_tp)
end
        l52300_holify_varpow = (t52295_a) -> begin
    @nospecialize t52295_a
            l52296_v = getfield((t52295_a), 1)
            l52297_n = getfield((t52295_a), 2)
            t52298_ifr = nothing
            if (ml_eq(l52297_n, 1))
                t52298_ifr = l52296_v
            else
                t52299_ar = t43355_g(l52297_n)
                t52298_ifr = (((l52172_ring_mk_pow))(l52296_v))(t52299_ar)
            end
    return t52298_ifr
end
        l52313_holify_monomial = (t52301_a) -> begin
    @nospecialize t52301_a
            return (t52302_a) -> begin
    @nospecialize t52302_a
                l52303_c = getfield((t52302_a), 1)
                l52304_m = getfield((t52302_a), 2)
                t52305_ar = t332_g(l52304_m)
                t52306_ar = t842_g(t52301_a, t52305_ar)
                t52309_ar = t640_g((t52307_a) -> begin
    @nospecialize t52307_a
                    l52308_n = getfield((t52307_a), 2)
    return ml_neq(l52308_n, 0)
end, t52306_ar)
                l52310_xps = (((t339_g))(l52300_holify_varpow))(t52309_ar)
                t52311_c = ((l52129_ring_mk_const))(l52303_c)
                t52312_ar = PCons(t52311_c, l52310_xps)
    return t476_g(l52169_ring_mk_mul, t52312_ar)
end
end
        l52319_holify_polynomial = (t52314_a) -> begin
    @nospecialize t52314_a
            return (t52315_a) -> begin
    @nospecialize t52315_a
                t52316_ifr = nothing
                if (ml_eq(t52315_a, NIL))
                    t52316_ifr = ((l52129_ring_mk_const))(t948_g)
                else
                    t52317_ar = ((l52313_holify_monomial))(t52314_a)
                    t52318_ar = (((t339_g))(t52317_ar))(t52315_a)
                    t52316_ifr = t476_g(l52166_ring_mk_add, t52318_ar)
                end
    return t52316_ifr
end
end
        l52320_holify_polynomial = l52319_holify_polynomial
        t52321_ar = (((t8160_g))(l52111_pth_step))(l52138_RING_INTEGRAL)
        t52322_lv = t6602_g(t52321_ar)
        l52323_pth_idom = getfield((t52322_lv), 1)
        l52324_pth_ine = getfield((t52322_lv), 2)
        t52325_ar = ((t10225_g))(l52323_pth_idom)
        l52326_IDOM_RULE = ((t6333_g))(t52325_ar)
        l52333_PROVE_NZ = (t52327_a) -> begin
    @nospecialize t52327_a
            t52328_tp = ((l52129_ring_mk_const))(t948_g)
            t52329_tp = ((l52129_ring_mk_const))(t52327_a)
            t52330_ar = (t52329_tp, t52328_tp)
            t52331_ar = mk_eq(t52330_ar)
            t52332_ar = ((l52130_RING_EQ_CONV))(t52331_ar)
    return ((t7226_g))(t52332_ar)
end
        l52334_NOT_EQ_01 = ((l52333_PROVE_NZ))(t949_g)
        l52338_INE_RULE = (t52335_a) -> begin
    @nospecialize t52335_a
            t52336_ar = ((l52333_PROVE_NZ))(t52335_a)
            t52337_ar = (((t8160_g))(l52324_pth_ine))(t52336_ar)
    return t8160_g(t52337_ar)
end
        l52343_MK_ADD = (t52339_a) -> begin
    @nospecialize t52339_a
            return (t52340_a) -> begin
    @nospecialize t52340_a
                t52341_tp = (((t5853_g))(l52132_ring_add_tm))(t52339_a)
                t52342_ar = (t52341_tp, t52340_a)
    return MK_COMB(t52342_ar)
end
end
        t52344_cell = MLRef(nothing)
        t52344_cell[] = (t52345_a) -> begin
    @nospecialize t52345_a
            t52346_scrut = t52345_a
            t52347_m = nothing
            t52348_md = false
            if !t52348_md
                if ((t52346_scrut) isa PNil)
                    t52349_ar = ((l52129_ring_mk_const))(t948_g)
                    t52347_m = REFL(t52349_ar)
                    t52348_md = true
                end
            end
            if !t52348_md
                l52350_th = nothing
                if (((t52346_scrut) isa PCons) && ((getfield((t52346_scrut), :tail)) isa PNil))
                    l52350_th = getfield((t52346_scrut), :head)
                    t52347_m = l52350_th
                    t52348_md = true
                end
            end
            if !t52348_md
                t52351_ar = ((t632_g))(t52345_a)
                t52352_ar = ml_idiv(t52351_ar, 2)
                t52353_lv = t724_g(t52352_ar, t52345_a)
                l52354_ths1 = getfield((t52353_lv), 1)
                l52355_ths2 = getfield((t52353_lv), 2)
                t52356_ar = ((t52344_cell[]))(l52355_ths2)
                t52357_ar = ((t52344_cell[]))(l52354_ths1)
                t52347_m = (((l52343_MK_ADD))(t52357_ar))(t52356_ar)
                t52348_md = true
            end
            if !t52348_md
                throw(Match_failure("grobner.ml", 469, 6))
            end
    return t52347_m
end
        l52451_execute_proof = (t52358_a) -> begin
    @nospecialize t52358_a
            return (t52359_a) -> begin
    @nospecialize t52359_a
                return (t52360_a) -> begin
    @nospecialize t52360_a
                    t52361_ar = ((t6576_g))(l52138_RING_INTEGRAL)
                    t52362_ar = ((t6550_g))(t52361_ar)
                    t52363_lv = t6831_g(t52362_ar)
                    l52364_x = getfield((t52363_lv), 1)
                    l52365_th1 = getfield((t52363_lv), 2)
                    t52366_lv = t6831_g(l52365_th1)
                    l52367_y = getfield((t52366_lv), 1)
                    l52368_th2 = getfield((t52366_lv), 2)
                    t52369_lv = t6831_g(l52368_th2)
                    l52370_z = getfield((t52369_lv), 1)
                    l52371_th3 = getfield((t52369_lv), 2)
                    t52372_tp = mk_comb((l52131_ring_neg_tm, l52370_z))
                    t52373_c = (t52372_tp, l52364_x)
                    t52374_ar = PCons(t52373_c, NIL)
                    t52375_ar = INST(t52374_ar, l52371_th3)
                    t52376_c = t5870_g(t52375_ar)
                    t52377_ar = PCons(t52376_c, NIL)
                    l52378_SUB_EQ_RULE = t11261_g(t282_g, t52377_ar)
                    l52383_initpols = (((t339_g))((t52379_a) -> begin
    @nospecialize t52379_a
                        t52380_lazy = ml_lazy(() -> begin
                            t52381_ar = ((l52378_SUB_EQ_RULE))(t52379_a)
                            t52382_ar = ((t6067_g))(l52140_RING_NORMALIZE_CONV)
                            return t6333_g(t52382_ar, t52381_ar)
                        end)
    return t52380_lazy
end))(t52359_a)
                    t52384_disc = ml_format_print_string("Generating HOL version of proof")
                    t52385_disc = ml_format_print_newline(nothing)
                    t52386_cell = MLRef(nothing)
                    t52386_cell[] = (t52387_a) -> begin
    @nospecialize t52387_a
                        return (t52388_a) -> begin
    @nospecialize t52388_a
                            return (t52389_a) -> begin
    @nospecialize t52389_a
                                t52390_scrut = t52388_a
                                t52391_m = nothing
                                t52392_md = false
                                if !t52392_md
                                    l52393_p1 = nothing
                                    l52394_p2 = nothing
                                    if ((t52390_scrut) isa _C241)
                                        l52393_p1 = getfield((t52390_scrut), :f1)
                                        l52394_p2 = getfield((t52390_scrut), :f2)
                                        t52395_ar = ((((t52386_cell[]))(t52387_a))(l52393_p1))(t52389_a)
                                        t52391_m = ((((t52386_cell[]))(t52387_a))(l52394_p2))(t52395_ar)
                                        t52392_md = true
                                    end
                                end
                                if !t52392_md
                                    l52396_cm_ = nothing
                                    l52397_p = nothing
                                    if ((t52390_scrut) isa _C240)
                                        l52396_cm_ = getfield((t52390_scrut), :f1)
                                        l52397_p = getfield((t52390_scrut), :f2)
                                        t52398_ar = (((l51588_grob_mmul))(t52387_a))(l52396_cm_)
                                        t52391_m = ((((t52386_cell[]))(t52398_ar))(l52397_p))(t52389_a)
                                        t52392_md = true
                                    end
                                end
                                if !t52392_md
                                    t52391_m = PCons((t52387_a, t52388_a), t52389_a)
                                    t52392_md = true
                                end
                                if !t52392_md
                                    throw(Match_failure("grobner.ml", 490, 8))
                                end
    return t52391_m
end
end
end
                    l52399_cache = ml_hashtbl_create(100)
                    t52400_cell = MLRef(nothing)
                    t52401_cell = MLRef(nothing)
                    t52400_cell[] = (t52402_a) -> begin
    @nospecialize t52402_a
                        t52403_scrut = t52402_a
                        t52404_m = nothing
                        t52405_md = false
                        if !t52405_md
                            l52406_m = nothing
                            if ((t52403_scrut) isa _C239)
                                l52406_m = getfield((t52403_scrut), :f1)
                                t52407_ar = t366_g(l52406_m, l52383_initpols)
                                t52408_tp = ml_force(t52407_ar)
                                t52404_m = (t949_g, t52408_tp)
                                t52405_md = true
                            end
                        end
                        if !t52405_md
                            l52409_k = nothing
                            l52410_p = nothing
                            if ((t52403_scrut) isa _C242)
                                l52409_k = getfield((t52403_scrut), :f1)
                                l52410_p = getfield((t52403_scrut), :f2)
                                t52411_tryr = nothing
                                try
                                    t52411_tryr = ml_hashtbl_find(l52399_cache, l52409_k)
                                catch t52413_exn
                                    if !(t52413_exn isa MLException); rethrow(); end
                                    t52412_tryd = false
                                    if !t52412_tryd
                                        if ((t52413_exn) isa Not_found)
                                            l52414_dth = ((t52401_cell[]))(l52410_p)
                                            t52415_disc = ml_hashtbl_add(l52399_cache, l52409_k, l52414_dth)
                                            t52411_tryr = l52414_dth
                                            t52412_tryd = true
                                        end
                                    end
                                    if !t52412_tryd; rethrow(); end
                                end
                                t52404_m = t52411_tryr
                                t52405_md = true
                            end
                        end
                        if !t52405_md
                            t52404_m = ((t52401_cell[]))(t52402_a)
                            t52405_md = true
                        end
                        if !t52405_md
                            throw(Match_failure("grobner.ml", 496, 8))
                        end
    return t52404_m
end
                    t52401_cell[] = (t52416_a) -> begin
    @nospecialize t52416_a
                        t52417_tp = ((l51549_mconst))(t52358_a)
                        t52418_ar = (t949_g, t52417_tp)
                        t52419_ar = ((((t52386_cell[]))(t52418_ar))(t52416_a))(NIL)
                        l52429_lin = (((t339_g))((t52420_a) -> begin
    @nospecialize t52420_a
                            l52421_c = getfield((getfield((t52420_a), 1)), 1)
                            l52422_m = getfield((getfield((t52420_a), 1)), 2)
                            l52423_p = getfield((t52420_a), 2)
                            t52424_lv = ((t52400_cell[]))(l52423_p)
                            l52425_d = getfield((t52424_lv), 1)
                            l52426_th = getfield((t52424_lv), 2)
                            t52427_tp = bn_div_slash(l52421_c, l52425_d)
                            t52428_tp = (t52427_tp, l52422_m)
    return (t52428_tp, l52426_th)
end))(t52419_ar)
                        t52430_ar = (((t301_g))(t960_g))(t959_g)
                        t52431_ar = (((t301_g))(t52430_ar))(ml_fst)
                        t52432_ar = (((t301_g))(t52431_ar))(ml_fst)
                        l52433_d = t450_g(t52432_ar, l52429_lin, t949_g)
                        l52444_MUL_RULE = (t52434_a) -> begin
    @nospecialize t52434_a
                            l52435_c = getfield((getfield((t52434_a), 1)), 1)
                            l52436_m = getfield((getfield((t52434_a), 1)), 2)
                            l52437_th = getfield((t52434_a), 2)
                            t52438_tp = bn_mul_slash(l52435_c, l52433_d)
                            t52439_c = (t52438_tp, l52436_m)
                            t52440_ar = PCons(t52439_c, NIL)
                            t52441_tp = (((l52320_holify_polynomial))(t52358_a))(t52440_ar)
                            t52442_ar = (l52135_ring_mul_tm, t52441_tp)
                            t52443_ar = mk_comb(t52442_ar)
    return (((t5853_g))(t52443_ar))(l52437_th)
end
                        t52445_ar = (((t339_g))(l52444_MUL_RULE))(l52429_lin)
                        t52446_ar = ((t52344_cell[]))(t52445_ar)
                        t52447_ar = ((t6067_g))(l52140_RING_NORMALIZE_CONV)
                        t52448_tp = t6333_g(t52447_ar, t52446_ar)
    return (l52433_d, t52448_tp)
end
                    t52449_ar = ((t52400_cell[]))(t52360_a)
                    t52450_ar = ml_snd(t52449_ar)
    return t6333_g(l52130_RING_EQ_CONV, t52450_ar)
end
end
end
        l52595_REFUTE = (t52452_a) -> begin
    @nospecialize t52452_a
            t52453_ifr = nothing
            if (ml_eq(t52452_a, l52115_false_tm))
                t52453_ifr = ASSUME(t52452_a)
            else
                t52454_ar = ASSUME(t52452_a)
                t52455_ar = ((t6609_g))(t52454_ar)
                t52456_ar = (((t301_g))(t2153_g))(concl)
                t52457_lv = t653_g(t52456_ar, t52455_ar)
                l52458_nths0 = getfield((t52457_lv), 1)
                l52459_eths0 = getfield((t52457_lv), 2)
                t52460_ar = (((t301_g))(is_eq))(rand)
                t52461_ar = (((t301_g))(t52460_ar))(concl)
                l52462_nths = t640_g(t52461_ar, l52458_nths0)
                t52463_ar = (((t301_g))(is_eq))(concl)
                l52464_eths = t640_g(t52463_ar, l52459_eths0)
                t52465_ifr = nothing
                if (ml_eq(l52464_eths, NIL))
                    l52469_th1 = t476_g((t52466_a) -> begin
    @nospecialize t52466_a
                        return (t52467_a) -> begin
    @nospecialize t52467_a
                            t52468_ar = (((t6508_g))(t52466_a))(t52467_a)
    return ((l52326_IDOM_RULE))(t52468_ar)
end
end, l52462_nths)
                    t52470_ar = ((t6067_g))(l52140_RING_NORMALIZE_CONV)
                    t52471_ar = ((t5977_g))(t52470_ar)
                    l52472_th2 = t6333_g(t52471_ar, l52469_th1)
                    t52473_ar = concl(l52472_th2)
                    t52474_ar = rand(t52473_ar)
                    t52475_lv = dest_eq(t52474_ar)
                    l52476_l = getfield((t52475_lv), 1)
                    l52477_r = getfield((t52475_lv), 2)
                    t52478_ar = REFL(l52476_l)
                    t52479_ar = ((t7204_g))(l52472_th2)
                    t52465_ifr = EQ_MP(t52479_ar, t52478_ar)
                else
                    t52480_bl = ml_eq(l52462_nths, NIL)
                    t52481_br = false
                    if t52480_bl
                        t52482_ar = is_var(l52131_ring_neg_tm)
                        t52481_br = ml_not(t52482_ar)
                    end
                    t52483_ifr = nothing
                    if (t52481_br)
                        t52484_ar = (((t339_g))(concl))(l52464_eths)
                        t52485_ar = ((t6506_g))(t52484_ar)
                        t52486_lv = ((l52294_grobify_equations))(t52485_ar)
                        l52487_vars = getfield((t52486_lv), 1)
                        l52488_pols = getfield((t52486_lv), 2)
                        t52489_ar = ((l51940_grobner_refute))(l52488_pols)
                        t52483_ifr = ((((l52451_execute_proof))(l52487_vars))(l52464_eths))(t52489_ar)
                    else
                        t52490_ifr = nothing
                        if (ml_eq(l52462_nths, NIL))
                            t52491_ar = (((t339_g))(concl))(l52464_eths)
                            t52492_ar = ((t6506_g))(t52491_ar)
                            t52493_lv = ((l52294_grobify_equations))(t52492_ar)
                            l52494_vars = getfield((t52493_lv), 1)
                            l52495_pols = getfield((t52493_lv), 2)
                            t52496_lv = (((l52005_grobner_weak))(l52494_vars))(l52495_pols)
                            l52497_l = getfield((t52496_lv), 1)
                            l52498_cert = getfield((t52496_lv), 2)
                            t52490_ifr = (l52494_vars, l52497_l, l52498_cert, l52334_NOT_EQ_01)
                        else
                            l52502_nth = t476_g((t52499_a) -> begin
    @nospecialize t52499_a
                                return (t52500_a) -> begin
    @nospecialize t52500_a
                                    t52501_ar = (((t6508_g))(t52499_a))(t52500_a)
    return ((l52326_IDOM_RULE))(t52501_ar)
end
end, l52462_nths)
                            t52503_c = (((t339_g))(concl))(l52464_eths)
                            t52504_ar = concl(l52502_nth)
                            t52505_c = rand(t52504_ar)
                            t52506_ar = PCons(t52505_c, t52503_c)
                            t52507_ar = ((t6506_g))(t52506_ar)
                            t52508_scrut = ((l52294_grobify_equations))(t52507_ar)
                            t52509_m = nothing
                            t52510_md = false
                            if !t52510_md
                                l52511_vars = nothing
                                l52513_pol = nothing
                                l52512_pols = nothing
                                if ((getfield((t52508_scrut), 2)) isa PCons)
                                    l52511_vars = getfield((t52508_scrut), 1)
                                    l52513_pol = getfield((getfield((t52508_scrut), 2)), :head)
                                    l52512_pols = getfield((getfield((t52508_scrut), 2)), :tail)
                                    t52514_lv = ((((l52080_grobner_strong))(l52511_vars))(l52512_pols))(l52513_pol)
                                    l52515_deg = getfield((t52514_lv), 1)
                                    l52516_l = getfield((t52514_lv), 2)
                                    l52517_cert = getfield((t52514_lv), 3)
                                    t52518_ar = ((t6067_g))(l52140_RING_NORMALIZE_CONV)
                                    t52519_ar = ((t5977_g))(t52518_ar)
                                    l52520_th1 = t6333_g(t52519_ar, l52502_nth)
                                    t52521_ar = ((t6508_g))(l52520_th1)
                                    t52522_ar = (((t301_g))(l52326_IDOM_RULE))(t52521_ar)
                                    l52523_th2 = t431_g(l52515_deg, t52522_ar, l52334_NOT_EQ_01)
                                    t52509_m = (l52511_vars, l52516_l, l52517_cert, l52523_th2)
                                    t52510_md = true
                                end
                            end
                            if !t52510_md
                                throw(Match_failure("grobner.ml", 535, 10))
                            end
                            t52490_ifr = t52509_m
                        end
                        t52524_lv = t52490_ifr
                        l52525_vars = getfield((t52524_lv), 1)
                        l52526_l = getfield((t52524_lv), 2)
                        l52527_cert = getfield((t52524_lv), 3)
                        l52528_noteqth = getfield((t52524_lv), 4)
                        t52529_disc = ml_format_print_string("Translating certificate to HOL inferences")
                        t52530_disc = ml_format_print_newline(nothing)
                        l52539_cert = (((t339_g))((t52531_a) -> begin
    @nospecialize t52531_a
                            l52532_i = getfield((t52531_a), 1)
                            l52533_p = getfield((t52531_a), 2)
                            t52538_tp = (((t1110_g))((t52534_a) -> begin
    @nospecialize t52534_a
                                l52535_m1 = getfield((t52534_a), 2)
                                return (t52536_a) -> begin
    @nospecialize t52536_a
                                    l52537_m2 = getfield((t52536_a), 2)
    return ml_gt(l52535_m1, l52537_m2)
end
end))(l52533_p)
    return (l52532_i, t52538_tp)
end))(l52527_cert)
                        l52547_cert_pos = (((t339_g))((t52540_a) -> begin
    @nospecialize t52540_a
                            l52541_i = getfield((t52540_a), 1)
                            l52542_p = getfield((t52540_a), 2)
                            t52546_tp = t640_g((t52543_a) -> begin
    @nospecialize t52543_a
                                l52544_c = getfield((t52543_a), 1)
                                l52545_m = getfield((t52543_a), 2)
    return bn_gt_slash(l52544_c, t948_g)
end, l52542_p)
    return (l52541_i, t52546_tp)
end))(l52539_cert)
                        l52560_cert_neg = (((t339_g))((t52548_a) -> begin
    @nospecialize t52548_a
                            l52549_i = getfield((t52548_a), 1)
                            l52550_p = getfield((t52548_a), 2)
                            t52554_ar = t640_g((t52551_a) -> begin
    @nospecialize t52551_a
                                l52552_c = getfield((t52551_a), 1)
                                l52553_m = getfield((t52551_a), 2)
    return bn_lt_slash(l52552_c, t948_g)
end, l52550_p)
                            t52559_tp = (((t339_g))((t52555_a) -> begin
    @nospecialize t52555_a
                                l52556_c = getfield((t52555_a), 1)
                                l52557_m = getfield((t52555_a), 2)
                                t52558_tp = bn_minus_num(l52556_c)
    return (t52558_tp, l52557_m)
end))(t52554_ar)
    return (l52549_i, t52559_tp)
end))(l52539_cert)
                        l52565_herts_pos = (((t339_g))((t52561_a) -> begin
    @nospecialize t52561_a
                            l52562_i = getfield((t52561_a), 1)
                            l52563_p = getfield((t52561_a), 2)
                            t52564_tp = (((l52320_holify_polynomial))(l52525_vars))(l52563_p)
    return (l52562_i, t52564_tp)
end))(l52547_cert_pos)
                        l52570_herts_neg = (((t339_g))((t52566_a) -> begin
    @nospecialize t52566_a
                            l52567_i = getfield((t52566_a), 1)
                            l52568_p = getfield((t52566_a), 2)
                            t52569_tp = (((l52320_holify_polynomial))(l52525_vars))(l52568_p)
    return (l52567_i, t52569_tp)
end))(l52560_cert_neg)
                        l52578_thm_fn = (t52571_a) -> begin
    @nospecialize t52571_a
                            t52577_ar = (((t339_g))((t52572_a) -> begin
    @nospecialize t52572_a
                                l52573_i = getfield((t52572_a), 1)
                                l52574_p = getfield((t52572_a), 2)
                                t52575_ar = t366_g(l52573_i, l52464_eths)
                                t52576_ar = mk_comb((l52135_ring_mul_tm, l52574_p))
    return (((t5853_g))(t52576_ar))(t52575_ar)
end))(t52571_a)
    return ((t52344_cell[]))(t52577_ar)
end
                        l52579_th1 = ((l52578_thm_fn))(l52565_herts_pos)
                        l52580_th2 = ((l52578_thm_fn))(l52570_herts_neg)
                        t52581_ar = t5870_g(l52579_th1)
                        t52582_ar = (((l52343_MK_ADD))(t52581_ar))(l52580_th2)
                        l52583_th3 = (((t6508_g))(t52582_ar))(l52528_noteqth)
                        t52584_ar = (((l52338_INE_RULE))(l52526_l))(l52583_th3)
                        t52585_ar = ((t6067_g))(l52140_RING_NORMALIZE_CONV)
                        t52586_ar = ((t5977_g))(t52585_ar)
                        l52587_th4 = t6333_g(t52586_ar, t52584_ar)
                        t52588_ar = concl(l52587_th4)
                        t52589_ar = rand(t52588_ar)
                        t52590_lv = dest_eq(t52589_ar)
                        l52591_l = getfield((t52590_lv), 1)
                        l52592_r = getfield((t52590_lv), 2)
                        t52593_ar = REFL(l52591_l)
                        t52594_ar = ((t7204_g))(l52587_th4)
                        t52483_ifr = EQ_MP(t52594_ar, t52593_ar)
                    end
                    t52465_ifr = t52483_ifr
                end
                t52453_ifr = t52465_ifr
            end
    return t52453_ifr
end
        l52639_RING = (t52596_a) -> begin
    @nospecialize t52596_a
            t52597_ar = ((t7168_g))(t52596_a)
            l52598_th1 = ((l52152_INITIAL_CONV))(t52597_ar)
            t52599_ar = concl(l52598_th1)
            t52600_ar = rand(t52599_ar)
            t52601_lv = ((t2149_g))(t52600_ar)
            l52602_evs = getfield((t52601_lv), 1)
            l52603_bod = getfield((t52601_lv), 2)
            t52604_ifr = nothing
            if (((t2144_g))(l52603_bod))
                t52604_ifr = ml_failwith("RING: non-universal formula")
            else
                l52605_th1a = ((t15138_g))(l52603_bod)
                t52606_ar = concl(l52605_th1a)
                l52607_boda = rand(t52606_ar)
                l52608_th2a = (((t52116_cell[]))(l52595_REFUTE))(l52607_boda)
                t52609_ar = (((t6650_g))(l52607_boda))(l52608_th2a)
                t52610_ar = ((t7188_g))(t52609_ar)
                t52611_ar = ((t7204_g))(t52610_ar)
                l52612_th2b = TRANS(l52605_th1a, t52611_ar)
                t52613_ar = ((t7226_g))(l52612_th2b)
                t52614_ar = ((t7174_g))(t52613_ar)
                l52615_th2 = t6678_g(t52614_ar)
                t52616_cell = MLRef(nothing)
                t52616_cell[] = (t52617_a) -> begin
    @nospecialize t52617_a
                    return (t52618_a) -> begin
    @nospecialize t52618_a
                        l52619_etm = getfield((t52618_a), 1)
                        l52620_th = getfield((t52618_a), 2)
                        t52621_scrut = t52617_a
                        t52622_m = nothing
                        t52623_md = false
                        if !t52623_md
                            if ((t52621_scrut) isa PNil)
                                t52622_m = (l52619_etm, l52620_th)
                                t52623_md = true
                            end
                        end
                        if !t52623_md
                            l52625_ev = nothing
                            l52624_oevs = nothing
                            if ((t52621_scrut) isa PCons)
                                l52625_ev = getfield((t52621_scrut), :head)
                                l52624_oevs = getfield((t52621_scrut), :tail)
                                t52626_lv = (((t52616_cell[]))(l52624_oevs))((l52619_etm, l52620_th))
                                l52627_etm_ = getfield((t52626_lv), 1)
                                l52628_th_ = getfield((t52626_lv), 2)
                                t52629_ar = ((t6931_g))((l52625_ev, l52627_etm_))
                                t52630_tp = ASSUME(t52629_ar)
                                t52631_ar = (l52625_ev, t52630_tp)
                                t52632_tp = (((t6983_g))(t52631_ar))(l52628_th_)
                                t52633_tp = ((t6931_g))((l52625_ev, l52627_etm_))
                                t52622_m = (t52633_tp, t52632_tp)
                                t52623_md = true
                            end
                        end
                        if !t52623_md
                            throw(Match_failure("grobner.ml", 579, 8))
                        end
    return t52622_m
end
end
                t52634_lv = (((t52616_cell[]))(l52602_evs))((l52603_bod, l52615_th2))
                l52635_finbod = getfield((t52634_lv), 1)
                l52636_th3 = getfield((t52634_lv), 2)
                t52637_ar = (((t6650_g))(l52635_finbod))(l52636_th3)
                t52638_ar = ((l52114_FINAL_RULE))(t52637_ar)
                t52604_ifr = (((t8160_g))(t52638_ar))(l52598_th1)
            end
    return t52604_ifr
end
        l52656_ideal = (t52640_a) -> begin
    @nospecialize t52640_a
            return (t52641_a) -> begin
    @nospecialize t52641_a
                l52642_rawvars = t450_g(t52173_cell[], PCons(t52641_a, t52640_a), NIL)
                t52643_ar = t918_g(l52642_rawvars)
                l52646_vars = t889_g((t52644_a) -> begin
    @nospecialize t52644_a
                    return (t52645_a) -> begin
    @nospecialize t52645_a
    return ml_lt(t52644_a, t52645_a)
end
end, t52643_ar)
                t52647_ar = ((t52202_cell[]))(l52646_vars)
                l52648_pols = (((t339_g))(t52647_ar))(t52640_a)
                l52649_pol = (((t52202_cell[]))(l52646_vars))(t52641_a)
                l52650_cert = ((((l52016_grobner_ideal))(l52646_vars))(l52648_pols))(l52649_pol)
                t52651_ar = ((t632_g))(l52648_pols)
                t52652_ar = ml_isub(t52651_ar, 1)
                t52653_ar = t584_g(0, t52652_ar)
    return (((t339_g))((t52654_a) -> begin
    @nospecialize t52654_a
                    l52655_p = t1045_g(t52654_a, l52650_cert, NIL)
    return (((l52320_holify_polynomial))(l52646_vars))(l52655_p)
end))(t52653_ar)
end
end
    return (l52639_RING, l52656_ideal)
end
end
# source grobner.ml:599:1398479
function t52657_g(t52658_a)
    @nospecialize t52658_a
    t52659_ar = ((t51534_g))(t52658_a)
    return ml_fst(t52659_ar)
end
# source grobner.ml:601:1398530
function t52660_g(t52661_a)
    @nospecialize t52661_a
    t52662_ar = ((t51534_g))(t52661_a)
    return ml_snd(t52662_ar)
end
# source grobner.ml:613:1399313
const t52663_g = let
    l52664_pre_tm = t5809_g("PRE")
    l52665_div_tm = t5809_g("(DIV):num->num->num")
    l52666_mod_tm = t5809_g("(MOD):num->num->num")
    l52667_p_tm = t5809_g("P:num->bool")
    l52668_n_tm = t5809_g("n:num")
    l52669_m_tm = t5809_g("m:num")
    l52670_q_tm = t5809_g("P:num->num->bool")
    l52671_a_tm = t5809_g("a:num")
    l52672_b_tm = t5809_g("b:num")
    l52677_is_pre = (t52673_a) -> begin
    @nospecialize t52673_a
        t52674_bl = is_comb(t52673_a)
        t52675_br = false
        if t52674_bl
            t52676_ar = rator(t52673_a)
            t52675_br = ml_eq(t52676_ar, l52664_pre_tm)
        end
    return t52675_br
end
    t52678_ar = t5809_g("(-):num->num->num")
    l52679_is_sub = ((t2106_g))(t52678_ar)
    l52680_is_div = ((t2106_g))(l52665_div_tm)
    l52681_is_mod = ((t2106_g))(l52666_mod_tm)
    l52685_is_divmod = (t52682_a) -> begin
    @nospecialize t52682_a
        t52683_bl = ((l52680_is_div))(t52682_a)
        t52684_br = true
        if !(t52683_bl)
            t52684_br = ((l52681_is_mod))(t52682_a)
        end
    return t52684_br
end
    t52691_ar = ((t2046_g))((t52686_a) -> begin
    @nospecialize t52686_a
        t52687_bl = ((t2144_g))(t52686_a)
        t52688_br = true
        if !(t52687_bl)
            t52689_bl = ((t2147_g))(t52686_a)
            t52690_br = true
            if !(t52689_bl)
                t52690_br = ((t2172_g))(t52686_a)
            end
            t52688_br = t52690_br
        end
    return t52688_br
end)
    l52692_contains_quantifier = ((t416_g))(t52691_ar)
    t52693_ar = ((t5966_g))(t5839_g)
    l52694_BETA2_CONV = (((t5919_g))(t52693_ar))(t5839_g)
    t52695_ar = ((t5977_g))(t15053_g)
    l52696_PRE_ELIM_THM__ = t6333_g(t52695_ar, t46937_g)
    t52697_ar = ((t5977_g))(t15053_g)
    l52698_SUB_ELIM_THM__ = t6333_g(t52697_ar, t46960_g)
    t52699_ar = ((t5977_g))(t15053_g)
    l52700_DIVMOD_ELIM_THM__ = t6333_g(t52699_ar, t46975_g)
    t52701_ar = t11320_g(PCons(t44758_g, PCons(t44763_g, NIL)))
    t52702_c = ((t6377_g))(t44935_g)
    t52703_c = PCons(t52702_c, NIL)
    t52704_c = ((t6377_g))(t44918_g)
    t52705_c = PCons(t52704_c, t52703_c)
    t52706_c = ((t6377_g))(t13812_g)
    t52707_ar = PCons(t52706_c, t52705_c)
    t52708_ar = t11320_g(t52707_ar)
    t52709_tp = (((t8548_g))(t52708_ar))(t52701_ar)
    t52710_tp = t5809_g("(EVEN(x) <=> (!y. ~(x = SUC(2 * y)))) /\\\n     (ODD(x) <=> (!y. ~(x = 2 * y))) /\\\n     (~EVEN(x) <=> (!y. ~(x = 2 * y))) /\\\n     (~ODD(x) <=> (!y. ~(x = SUC(2 * y))))")
    t52711_ar = (t52710_tp, t52709_tp)
    l52712_pth_evenodd = t9927_g(t52711_ar)
    t52713_cell = MLRef(nothing)
    t52713_cell[] = (t52714_a) -> begin
    @nospecialize t52714_a
        return (t52715_a) -> begin
    @nospecialize t52715_a
            t52716_bl = ((t2144_g))(t52715_a)
            t52717_br = true
            if !(t52716_bl)
                t52718_bl = ((t2147_g))(t52715_a)
                t52719_br = true
                if !(t52718_bl)
                    t52719_br = ((t2172_g))(t52715_a)
                end
                t52717_br = t52719_br
            end
            t52720_ifr = nothing
            if (t52717_br)
                t52721_ar = ((t52713_cell[]))(t52714_a)
                t52720_ifr = t6052_g(t52721_ar, t52715_a)
            else
                t52722_bl = ((t2142_g))(t52715_a)
                t52723_br = false
                if t52722_bl
                    t52723_br = ((l52692_contains_quantifier))(t52715_a)
                end
                t52724_ifr = nothing
                if (t52723_br)
                    t52725_ar = ((t52713_cell[]))(t52714_a)
                    t52726_ar = ml_not(t52714_a)
                    t52727_ar = ((t52713_cell[]))(t52726_ar)
                    t52728_ar = ((t5977_g))(t52727_ar)
                    t52724_ifr = t5991_g(t52728_ar, t52725_ar, t52715_a)
                else
                    t52729_bl = ((t2139_g))(t52715_a)
                    t52730_br = true
                    if !(t52729_bl)
                        t52731_bl = ((t2150_g))(t52715_a)
                        t52732_br = true
                        if !(t52731_bl)
                            t52732_br = t6432_g(t52715_a)
                        end
                        t52730_br = t52732_br
                    end
                    t52733_bl = t52730_br
                    t52734_br = false
                    if t52733_bl
                        t52734_br = ((l52692_contains_quantifier))(t52715_a)
                    end
                    t52735_ifr = nothing
                    if (t52734_br)
                        t52736_ar = ((t52713_cell[]))(t52714_a)
                        t52735_ifr = t6067_g(t52736_ar, t52715_a)
                    else
                        t52737_bl = t2153_g(t52715_a)
                        t52738_br = false
                        if t52737_bl
                            t52739_bl = ml_not(t52714_a)
                            t52740_br = false
                            if t52739_bl
                                t52740_br = ((l52692_contains_quantifier))(t52715_a)
                            end
                            t52738_br = t52740_br
                        end
                        t52741_ifr = nothing
                        if (t52738_br)
                            t52742_ar = ml_not(t52714_a)
                            t52743_ar = ((t52713_cell[]))(t52742_ar)
                            t52741_ifr = t5977_g(t52743_ar, t52715_a)
                        else
                            t52744_tryr = nothing
                            try
                                l52749_t = t2046_g((t52746_a) -> begin
    @nospecialize t52746_a
                                    t52747_bl = ((l52677_is_pre))(t52746_a)
                                    t52748_br = false
                                    if t52747_bl
                                        t52748_br = t2027_g(t52746_a, t52715_a)
                                    end
    return t52748_br
end, t52715_a)
                                l52750_ty = type_of(l52749_t)
                                t52751_tp = ((t1690_g))(PCons(t52715_a, NIL))
                                t52752_ar = (t52751_tp, l52750_ty)
                                l52753_v = t1683_g(t52752_ar)
                                t52754_tp = (((t1894_g))(PCons((l52753_v, l52749_t), NIL)))(t52715_a)
                                t52755_ar = (l52753_v, t52754_tp)
                                l52756_p = mk_abs(t52755_ar)
                                t52757_ifr = nothing
                                if (t52714_a)
                                    t52757_ifr = l52696_PRE_ELIM_THM__
                                else
                                    t52757_ifr = t46949_g
                                end
                                l52758_th0 = t52757_ifr
                                t52759_tp = rand(l52749_t)
                                t52760_c = (t52759_tp, l52668_n_tm)
                                t52761_c = PCons(t52760_c, NIL)
                                t52762_ar = PCons((l52756_p, l52667_p_tm), t52761_c)
                                l52763_th1 = INST(t52762_ar, l52758_th0)
                                t52764_ar = ((t5977_g))(t5839_g)
                                t52765_ar = ((t6052_g))(t52764_ar)
                                t52766_ar = ((t5977_g))(t5839_g)
                                t52767_ar = (((t5991_g))(t52766_ar))(t52765_ar)
                                l52768_th2 = t6333_g(t52767_ar, l52763_th1)
                                t52769_ar = ((t52713_cell[]))(t52714_a)
                                t52770_ar = ((t5977_g))(t52769_ar)
                                t52744_tryr = t6333_g(t52770_ar, l52768_th2)
                            catch t52771_exn
                                if !(t52771_exn isa MLException); rethrow(); end
                                t52745_tryd = false
                                if !t52745_tryd
                                    if ((t52771_exn) isa HolError)
                                        t52772_tryr = nothing
                                        try
                                            l52777_t = t2046_g((t52774_a) -> begin
    @nospecialize t52774_a
                                                t52775_bl = ((l52679_is_sub))(t52774_a)
                                                t52776_br = false
                                                if t52775_bl
                                                    t52776_br = t2027_g(t52774_a, t52715_a)
                                                end
    return t52776_br
end, t52715_a)
                                            l52778_ty = type_of(l52777_t)
                                            t52779_tp = ((t1690_g))(PCons(t52715_a, NIL))
                                            t52780_ar = (t52779_tp, l52778_ty)
                                            l52781_v = t1683_g(t52780_ar)
                                            t52782_tp = (((t1894_g))(PCons((l52781_v, l52777_t), NIL)))(t52715_a)
                                            t52783_ar = (l52781_v, t52782_tp)
                                            l52784_p = mk_abs(t52783_ar)
                                            t52785_ifr = nothing
                                            if (t52714_a)
                                                t52785_ifr = l52698_SUB_ELIM_THM__
                                            else
                                                t52785_ifr = t46964_g
                                            end
                                            l52786_th0 = t52785_ifr
                                            t52787_tp = rand(l52777_t)
                                            t52788_c = (t52787_tp, l52672_b_tm)
                                            t52789_c = PCons(t52788_c, NIL)
                                            t52790_tp = ((t5817_g))(l52777_t)
                                            t52791_c = (t52790_tp, l52671_a_tm)
                                            t52792_c = PCons(t52791_c, t52789_c)
                                            t52793_ar = PCons((l52784_p, l52667_p_tm), t52792_c)
                                            l52794_th1 = INST(t52793_ar, l52786_th0)
                                            t52795_ar = ((t5977_g))(t5839_g)
                                            t52796_ar = ((t6052_g))(t52795_ar)
                                            t52797_ar = ((t5977_g))(t5839_g)
                                            t52798_ar = (((t5991_g))(t52797_ar))(t52796_ar)
                                            l52799_th2 = t6333_g(t52798_ar, l52794_th1)
                                            t52800_ar = ((t52713_cell[]))(t52714_a)
                                            t52801_ar = ((t5977_g))(t52800_ar)
                                            t52772_tryr = t6333_g(t52801_ar, l52799_th2)
                                        catch t52802_exn
                                            if !(t52802_exn isa MLException); rethrow(); end
                                            t52773_tryd = false
                                            if !t52773_tryd
                                                if ((t52802_exn) isa HolError)
                                                    t52803_tryr = nothing
                                                    try
                                                        l52808_t = t2046_g((t52805_a) -> begin
    @nospecialize t52805_a
                                                            t52806_bl = ((l52685_is_divmod))(t52805_a)
                                                            t52807_br = false
                                                            if t52806_bl
                                                                t52807_br = t2027_g(t52805_a, t52715_a)
                                                            end
    return t52807_br
end, t52715_a)
                                                        l52809_x = ((t5817_g))(l52808_t)
                                                        l52810_y = rand(l52808_t)
                                                        t52811_tp = mk_comb((l52665_div_tm, l52809_x))
                                                        t52812_ar = (t52811_tp, l52810_y)
                                                        l52813_dtm = mk_comb(t52812_ar)
                                                        t52814_tp = mk_comb((l52666_mod_tm, l52809_x))
                                                        t52815_ar = (t52814_tp, l52810_y)
                                                        l52816_mtm = mk_comb(t52815_ar)
                                                        l52817_n = ((t1690_g))(PCons(t52715_a, NIL))
                                                        t52818_tp = type_of(l52813_dtm)
                                                        t52819_ar = (l52817_n, t52818_tp)
                                                        l52820_vd = t1683_g(t52819_ar)
                                                        t52821_tp = type_of(l52816_mtm)
                                                        t52822_tp = ml_iadd(l52817_n, 1)
                                                        t52823_ar = (t52822_tp, t52821_tp)
                                                        l52824_vm = t1683_g(t52823_ar)
                                                        t52825_tp = (((t1894_g))(PCons((l52820_vd, l52813_dtm), PCons((l52824_vm, l52816_mtm), NIL))))(t52715_a)
                                                        t52826_ar = (PCons(l52820_vd, PCons(l52824_vm, NIL)), t52825_tp)
                                                        l52827_p = t1824_g(t52826_ar)
                                                        t52828_ifr = nothing
                                                        if (t52714_a)
                                                            t52828_ifr = l52700_DIVMOD_ELIM_THM__
                                                        else
                                                            t52828_ifr = t46979_g
                                                        end
                                                        l52829_th0 = t52828_ifr
                                                        l52830_th1 = INST(PCons((l52827_p, l52670_q_tm), PCons((l52809_x, l52669_m_tm), PCons((l52810_y, l52668_n_tm), NIL))), l52829_th0)
                                                        t52831_ar = ((t5977_g))(l52694_BETA2_CONV)
                                                        t52832_ar = t431_g(2, t6052_g, t52831_ar)
                                                        t52833_ar = ((t5977_g))(l52694_BETA2_CONV)
                                                        t52834_ar = (((t5991_g))(t52833_ar))(t52832_ar)
                                                        l52835_th2 = t6333_g(t52834_ar, l52830_th1)
                                                        t52836_ar = ((t52713_cell[]))(t52714_a)
                                                        t52837_ar = ((t5977_g))(t52836_ar)
                                                        t52803_tryr = t6333_g(t52837_ar, l52835_th2)
                                                    catch t52838_exn
                                                        if !(t52838_exn isa MLException); rethrow(); end
                                                        t52804_tryd = false
                                                        if !t52804_tryd
                                                            if ((t52838_exn) isa HolError)
                                                                t52803_tryr = REFL(t52715_a)
                                                                t52804_tryd = true
                                                            end
                                                        end
                                                        if !t52804_tryd; rethrow(); end
                                                    end
                                                    t52772_tryr = t52803_tryr
                                                    t52773_tryd = true
                                                end
                                            end
                                            if !t52773_tryd; rethrow(); end
                                        end
                                        t52744_tryr = t52772_tryr
                                        t52745_tryd = true
                                    end
                                end
                                if !t52745_tryd; rethrow(); end
                            end
                            t52741_ifr = t52744_tryr
                        end
                        t52735_ifr = t52741_ifr
                    end
                    t52724_ifr = t52735_ifr
                end
                t52720_ifr = t52724_ifr
            end
    return t52720_ifr
end
end
    t52839_ar = t11246_g(t6261_g, PCons(l52712_pth_evenodd, NIL))
    t52840_ar = ((t52713_cell[]))(true)
    t52841_ar = (((t5919_g))(t50553_g))(t15564_g)
    t52842_ar = (((t5919_g))(t52841_ar))(t15053_g)
    t52843_ar = (((t5919_g))(t52842_ar))(t52840_ar)
    t52844_ar = (((t5919_g))(t52843_ar))(t50553_g)
    (((t5919_g))(t52844_ar))(t52839_ar)
end
# source grobner.ml:694:1403336
const t52845_g = let
    t52846_ar = t11320_g(PCons(t43759_g, PCons(t43770_g, PCons(t43863_g, NIL))))
    t52847_ar = t5809_g("a + b + c + d + e = a + c + e + b + d")
    t52848_c = (((t11484_g))(t43749_g))(t52847_ar)
    t52849_ar = PCons(t52848_c, NIL)
    t52850_ar = t11326_g(t52849_ar)
    t52851_c = ((t6377_g))(t43744_g)
    t52852_c = PCons(t52851_c, NIL)
    t52853_c = PCons(t43848_g, t52852_c)
    t52854_ar = PCons(t43842_g, t52853_c)
    t52855_ar = t11320_g(t52854_ar)
    t52857_ar = t9477_g((t52856_a) -> begin
    @nospecialize t52856_a
    return t11320_g(PCons(t52856_a, NIL))
end)
    t52858_ar = (((t8548_g))(t52857_ar))(t52855_ar)
    t52859_ar = (((t8548_g))(t52858_ar))(t52850_ar)
    t52860_tp = (((t8548_g))(t52859_ar))(t52846_ar)
    t52861_tp = t5809_g("(w = x + d) /\\ (y = z + e)\n     ==> ((w * y + x * z = w * z + x * y) <=> (w = x) \\/ (y = z))")
    t52862_ar = (t52861_tp, t52860_tp)
    l52863_NUM_INTEGRAL_LEMMA = t9927_g(t52862_ar)
    t52864_ar = ((t17434_g))(PCons(l52863_NUM_INTEGRAL_LEMMA, PCons(t43739_g, PCons(t43833_g, NIL))))
    t52865_ar = t11270_g(PCons(t44253_g, NIL))
    t52866_ar = ((t9489_g))(t8981_g)
    t52867_ar = (((t301_g))(t52866_ar))(t52865_ar)
    t52868_ar = t9571_g(t52867_ar)
    t52869_ar = ((t8574_g))(t52868_ar)
    t52870_c = t5809_g("z:num")
    t52871_c = PCons(t52870_c, NIL)
    t52872_c = t5809_g("y:num")
    t52873_ar = PCons(t52872_c, t52871_c)
    t52874_ar = t6823_g(t52873_ar, t44109_g)
    t52875_ar = t9309_g(t52874_ar)
    t52876_c = t5809_g("x:num")
    t52877_c = PCons(t52876_c, NIL)
    t52878_c = t5809_g("w:num")
    t52879_ar = PCons(t52878_c, t52877_c)
    t52880_ar = t6823_g(t52879_ar, t44109_g)
    t52881_ar = t9309_g(t52880_ar)
    t52882_ar = ((t8574_g))(t9225_g)
    t52883_ar = t11320_g(PCons(t43829_g, PCons(t43759_g, NIL)))
    t52884_ar = (((t8548_g))(t52883_ar))(t52882_ar)
    t52885_ar = (((t8548_g))(t52884_ar))(t52881_ar)
    t52886_ar = (((t8548_g))(t52885_ar))(t52875_ar)
    t52887_ar = (((t8548_g))(t52886_ar))(t52869_ar)
    t52888_tp = (((t8548_g))(t52887_ar))(t52864_ar)
    t52889_tp = t5809_g("(!x. 0 * x = 0) /\\\n     (!x y z. (x + y = x + z) <=> (y = z)) /\\\n     (!w x y z. (w * y + x * z = w * z + x * y) <=> (w = x) \\/ (y = z))")
    t52890_ar = (t52889_tp, t52888_tp)
    l52891_NUM_INTEGRAL = t9927_g(t52890_ar)
    l52892_nop_tm = mk_var(("nop", bool_ty))
    t52893_tp = t5809_g("(EXP):num->num->num")
    t52894_tp = t5809_g("(*):num->num->num")
    t52895_tp = t5809_g("(+):num->num->num")
    t52896_ar = (t2188_g, t43244_g, t50257_g, l52892_nop_tm, t52895_tp, l52892_nop_tm, l52892_nop_tm, t52894_tp, l52892_nop_tm, t52893_tp, l52891_NUM_INTEGRAL, t6480_g, t51520_g)
    l52897_rawring = t52657_g(t52896_ar)
    t52898_ar = t11246_g(t6262_g, PCons(t43813_g, NIL))
    l52899_initconv = (((t5919_g))(t52663_g))(t52898_ar)
    l52900_t_tm = t5809_g("T")
    (t52901_a) -> begin
    @nospecialize t52901_a
        l52902_th = ((l52899_initconv))(t52901_a)
        t52903_ar = concl(l52902_th)
        t52904_ar = rand(t52903_ar)
        t52905_ifr = nothing
        if (ml_eq(t52904_ar, l52900_t_tm))
            t52905_ifr = l52902_th
        else
            t52906_ar = concl(l52902_th)
            t52907_ar = rand(t52906_ar)
            t52908_ar = ((l52897_rawring))(t52907_ar)
            t52909_ar = t5870_g(l52902_th)
            t52905_ifr = EQ_MP(t52909_ar, t52908_ar)
        end
    return t52905_ifr
end
end
# source grobner.ml:729:1404955
