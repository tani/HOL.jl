# Generated from HOL Light source `calc_int.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source calc_int.ml:16:1641382
function t63661_g(t63662_a)
    @nospecialize t63662_a
    t63663_scrut = t63662_a
    t63664_m = nothing
    t63665_md = false
    if !t63665_md
        l63666_n = nothing
        if (((t63663_scrut) isa Application) && (((getfield((t63663_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t63663_scrut), :fn)), :name)), "real_of_num"))))
            l63666_n = getfield((t63663_scrut), :arg)
            t63664_m = ((t43361_g))(l63666_n)
            t63665_md = true
        end
    end
    if !t63665_md
        l63667_n = nothing
        if (((t63663_scrut) isa Application) && ((((getfield((t63663_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t63663_scrut), :fn)), :name)), "real_neg"))) && (((getfield((t63663_scrut), :arg)) isa Application) && (((getfield((getfield((t63663_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t63663_scrut), :arg)), :fn)), :name)), "real_of_num"))))))
            l63667_n = getfield((getfield((t63663_scrut), :arg)), :arg)
            t63668_bl = ((t43361_g))(l63667_n)
            t63669_br = false
            if t63668_bl
                t63670_ar = ((t2188_g))(l63667_n)
                t63671_ar = bn_eq_slash(t63670_ar, t948_g)
                t63669_br = ml_not(t63671_ar)
            end
            t63664_m = t63669_br
            t63665_md = true
        end
    end
    if !t63665_md
        t63664_m = false
        t63665_md = true
    end
    if !t63665_md
        throw(Match_failure("calc_int.ml", 17, 2))
    end
    return t63664_m
end
# source calc_int.ml:23:1641607
function t63672_g(t63673_a)
    @nospecialize t63673_a
    t63674_scrut = t63673_a
    t63675_m = nothing
    t63676_md = false
    if !t63676_md
        l63677_n = nothing
        if (((t63674_scrut) isa Application) && (((getfield((t63674_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t63674_scrut), :fn)), :name)), "real_of_num"))))
            l63677_n = getfield((t63674_scrut), :arg)
            t63675_m = ((t2188_g))(l63677_n)
            t63676_md = true
        end
    end
    if !t63676_md
        l63678_n = nothing
        if (((t63674_scrut) isa Application) && ((((getfield((t63674_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t63674_scrut), :fn)), :name)), "real_neg"))) && (((getfield((t63674_scrut), :arg)) isa Application) && (((getfield((getfield((t63674_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t63674_scrut), :arg)), :fn)), :name)), "real_of_num"))))))
            l63678_n = getfield((getfield((t63674_scrut), :arg)), :arg)
            l63679_nn = ((t2188_g))(l63678_n)
            t63680_ifr = nothing
            if (bn_neq_slash(l63679_nn, t948_g))
                t63681_ar = ((t2188_g))(l63678_n)
                t63680_ifr = bn_minus_num(t63681_ar)
            else
                t63680_ifr = ml_failwith("dest_realintconst")
            end
            t63675_m = t63680_ifr
            t63676_md = true
        end
    end
    if !t63676_md
        t63675_m = ml_failwith("dest_realintconst")
        t63676_md = true
    end
    if !t63676_md
        throw(Match_failure("calc_int.ml", 24, 2))
    end
    return t63675_m
end
# source calc_int.ml:32:1641940
const t63682_g = let
    l63683_cast_tm = t5809_g("real_of_num")
    l63684_neg_tm = t5809_g("(--)")
    l63688_mk_numconst = (t63685_a) -> begin
    @nospecialize t63685_a
        t63686_tp = ((t43244_g))(t63685_a)
        t63687_ar = (l63683_cast_tm, t63686_tp)
    return mk_comb(t63687_ar)
end
    (t63689_a) -> begin
    @nospecialize t63689_a
        t63690_ifr = nothing
        if (bn_lt_slash(t63689_a, t948_g))
            t63691_ar = bn_minus_num(t63689_a)
            t63692_tp = ((l63688_mk_numconst))(t63691_ar)
            t63693_ar = (l63684_neg_tm, t63692_tp)
            t63690_ifr = mk_comb(t63693_ar)
        else
            t63690_ifr = ((l63688_mk_numconst))(t63689_a)
        end
    return t63690_ifr
end
end
# source calc_int.ml:38:1642174
function t63694_g(t63695_a)
    @nospecialize t63695_a
    t63696_scrut = t63695_a
    t63697_m = nothing
    t63698_md = false
    if !t63698_md
        l63699_p = nothing
        l63700_q = nothing
        if (((t63696_scrut) isa Application) && (((getfield((t63696_scrut), :fn)) isa Application) && (((getfield((getfield((t63696_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t63696_scrut), :fn)), :fn)), :name)), "real_div")))))
            l63699_p = getfield((getfield((t63696_scrut), :fn)), :arg)
            l63700_q = getfield((t63696_scrut), :arg)
            t63701_bl = t63661_g(l63699_p)
            t63702_br = false
            if t63701_bl
                t63703_bl = t63661_g(l63700_q)
                t63704_br = false
                if t63703_bl
                    l63705_m = t63672_g(l63699_p)
                    l63706_n = t63672_g(l63700_q)
                    t63707_bl = bn_gt_slash(l63706_n, t949_g)
                    t63708_br = false
                    if t63707_bl
                        t63709_ar = bn_gcd_num(l63705_m, l63706_n)
                        t63708_br = bn_eq_slash(t63709_ar, t949_g)
                    end
                    t63704_br = t63708_br
                end
                t63702_br = t63704_br
            end
            t63697_m = t63702_br
            t63698_md = true
        end
    end
    if !t63698_md
        t63697_m = t63661_g(t63695_a)
        t63698_md = true
    end
    if !t63698_md
        throw(Match_failure("calc_int.ml", 39, 2))
    end
    return t63697_m
end
# source calc_int.ml:46:1642448
function t63710_g(t63711_a)
    @nospecialize t63711_a
    t63712_scrut = t63711_a
    t63713_m = nothing
    t63714_md = false
    if !t63714_md
        l63715_p = nothing
        l63716_q = nothing
        if (((t63712_scrut) isa Application) && (((getfield((t63712_scrut), :fn)) isa Application) && (((getfield((getfield((t63712_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t63712_scrut), :fn)), :fn)), :name)), "real_div")))))
            l63715_p = getfield((getfield((t63712_scrut), :fn)), :arg)
            l63716_q = getfield((t63712_scrut), :arg)
            l63717_m = t63672_g(l63715_p)
            l63718_n = t63672_g(l63716_q)
            t63719_bl = bn_gt_slash(l63718_n, t949_g)
            t63720_br = false
            if t63719_bl
                t63721_ar = bn_gcd_num(l63717_m, l63718_n)
                t63720_br = bn_eq_slash(t63721_ar, t949_g)
            end
            t63722_ifr = nothing
            if (t63720_br)
                t63722_ifr = bn_div_slash(l63717_m, l63718_n)
            else
                t63722_ifr = ml_failwith("rat_of_term")
            end
            t63713_m = t63722_ifr
            t63714_md = true
        end
    end
    if !t63714_md
        t63713_m = t63672_g(t63711_a)
        t63714_md = true
    end
    if !t63714_md
        throw(Match_failure("calc_int.ml", 47, 2))
    end
    return t63713_m
end
# source calc_int.ml:54:1642722
const t63723_g = let
    l63724_div_tm = t5809_g("(/)")
    (t63725_a) -> begin
    @nospecialize t63725_a
        t63726_lv = bn_numdom(t63725_a)
        l63727_p = getfield((t63726_lv), 1)
        l63728_q = getfield((t63726_lv), 2)
        l63729_ptm = ((t63682_g))(l63727_p)
        t63730_ifr = nothing
        if (bn_eq_slash(l63728_q, t949_g))
            t63730_ifr = l63729_ptm
        else
            t63731_tp = ((t63682_g))(l63728_q)
            t63732_tp = mk_comb((l63724_div_tm, l63729_ptm))
            t63733_ar = (t63732_tp, t63731_tp)
            t63730_ifr = mk_comb(t63733_ar)
        end
    return t63730_ifr
end
end
# source calc_int.ml:66:1643163
const t63734_g = let
    t63735_tp = t17435_g(PCons(t63041_g, PCons(t63040_g, NIL)))
    t63736_tp = t5809_g("(m + n = n + m) /\\\n   ((m + n) + p = m + (n + p)) /\\\n   (m + (n + p) = n + (m + p))")
    t63737_ar = (t63736_tp, t63735_tp)
    t9927_g(t63737_ar)
end
# source calc_int.ml:72:1643322
const t63738_g = let
    t63739_tp = t17435_g(PCons(t63040_g, PCons(t63043_g, NIL)))
    t63740_tp = t5809_g("!x. x + --x = &0")
    t63741_ar = (t63740_tp, t63739_tp)
    t9927_g(t63741_ar)
end
# source calc_int.ml:76:1643415
const t63742_g = let
    t63743_ar = t11320_g(PCons(t63041_g, PCons(t63043_g, PCons(t63042_g, NIL))))
    t63744_ar = t5809_g("(+) (--x)")
    t63745_ar = t5853_g(t63744_ar)
    t63746_ar = (((t301_g))(t9046_g))(t63745_ar)
    t63747_ar = ((t8710_g))(t63746_ar)
    t63748_ar = ((t11330_g))(NIL)
    t63749_ar = ((t8574_g))(t9225_g)
    t63750_ar = (((t8548_g))(t63749_ar))(t9062_g)
    t63751_ar = (((t8548_g))(t63750_ar))(t9020_g)
    t63752_ar = (((t8548_g))(t63751_ar))(t63748_ar)
    t63753_ar = (((t8548_g))(t63752_ar))(t63747_ar)
    t63754_tp = (((t8548_g))(t63753_ar))(t63743_ar)
    t63755_tp = t5809_g("!x y z. (x + y = x + z) <=> (y = z)")
    t63756_ar = (t63755_tp, t63754_tp)
    t9927_g(t63756_ar)
end
# source calc_int.ml:82:1643670
const t63757_g = let
    t63758_tp = t17435_g(PCons(t63040_g, PCons(t63742_g, NIL)))
    t63759_tp = t5809_g("!x y z. (x + z = y + z) <=> (x = y)")
    t63760_ar = (t63759_tp, t63758_tp)
    t9927_g(t63760_ar)
end
# source calc_int.ml:86:1643794
const t63761_g = let
    t63762_tp = ((t40967_g))(PCons(t63757_g, PCons(t63047_g, PCons(t63042_g, NIL))))
    t63763_tp = t5809_g("!x. x * &0 = &0")
    t63764_ar = (t63763_tp, t63762_tp)
    t9927_g(t63764_ar)
end
# source calc_int.ml:90:1643910
const t63765_g = let
    t63766_tp = t17435_g(PCons(t63044_g, PCons(t63761_g, NIL)))
    t63767_tp = t5809_g("!x. &0 * x = &0")
    t63768_ar = (t63767_tp, t63766_tp)
    t9927_g(t63768_ar)
end
# source calc_int.ml:94:1644004
const t63769_g = let
    t63770_tp = t17435_g(PCons(t63757_g, PCons(t63043_g, PCons(t63040_g, PCons(t63043_g, NIL)))))
    t63771_tp = t5809_g("!x. --(--x) = x")
    t63772_ar = (t63771_tp, t63770_tp)
    t9927_g(t63772_ar)
end
# source calc_int.ml:99:1644135
const t63773_g = let
    t63774_tp = ((t40967_g))(PCons(t63757_g, PCons(t63047_g, PCons(t63043_g, PCons(t63761_g, NIL)))))
    t63775_tp = t5809_g("!x y. x * (--y) = -- (x * y)")
    t63776_ar = (t63775_tp, t63774_tp)
    t9927_g(t63776_ar)
end
# source calc_int.ml:104:1644292
const t63777_g = let
    t63778_tp = t17435_g(PCons(t63044_g, PCons(t63773_g, NIL)))
    t63779_tp = t5809_g("!x y. (--x) * y = -- (x * y)")
    t63780_ar = (t63779_tp, t63778_tp)
    t9927_g(t63780_ar)
end
# source calc_int.ml:108:1644397
const t63781_g = let
    t63782_ar = t11320_g(PCons(t63043_g, PCons(t63042_g, NIL)))
    t63783_ar = t5809_g("(a + b) + (c + d) = (a + c) + (b + d)")
    t63784_c = (((t11484_g))(t63734_g))(t63783_ar)
    t63785_ar = PCons(t63784_c, NIL)
    t63786_ar = t11326_g(t63785_ar)
    t63787_ar = t11320_g(PCons(t63043_g, NIL))
    t63788_ar = t5809_g("x + y")
    t63789_ar = ((t9224_g))(t63788_ar)
    t63790_ar = ((t6839_g))(t63757_g)
    t63791_ar = ((t6735_g))(t63790_ar)
    t63792_ar = ml_fst(t63791_ar)
    t63793_ar = t6921_g(t63792_ar)
    t63794_ar = t9360_g(t63793_ar)
    t63795_ar = ((t8574_g))(t9225_g)
    t63796_ar = (((t8548_g))(t63795_ar))(t63794_ar)
    t63797_ar = (((t8548_g))(t63796_ar))(t63789_ar)
    t63798_ar = (((t8548_g))(t63797_ar))(t63787_ar)
    t63799_ar = (((t8548_g))(t63798_ar))(t63786_ar)
    t63800_tp = (((t8548_g))(t63799_ar))(t63782_ar)
    t63801_tp = t5809_g("!x y. --(x + y) = --x + --y")
    t63802_ar = (t63801_tp, t63800_tp)
    t9927_g(t63802_ar)
end
# source calc_int.ml:116:1644739
const t63803_g = let
    t63804_tp = t17435_g(PCons(t63040_g, PCons(t63042_g, NIL)))
    t63805_tp = t5809_g("!x. x + &0 = x")
    t63806_ar = (t63805_tp, t63804_tp)
    t9927_g(t63806_ar)
end
# source calc_int.ml:120:1644828
const t63807_g = let
    t63808_tp = t17435_g(PCons(t63043_g, PCons(t63803_g, NIL)))
    t63809_tp = t5809_g("--(&0) = &0")
    t63810_ar = (t63809_tp, t63808_tp)
    t9927_g(t63810_ar)
end
# source calc_int.ml:124:1644913
const t63811_g = let
    t63812_c = (((t11276_g))(PCons(t63040_g, NIL)))(t63042_g)
    t63813_c = PCons(t63812_c, NIL)
    t63814_c = PCons(t63042_g, t63813_c)
    t63815_c = PCons(t63041_g, t63814_c)
    t63816_ar = PCons(t63043_g, t63815_c)
    t63817_ar = t11320_g(t63816_ar)
    t63818_ar = t5809_g("--x")
    t63819_ar = ((t6794_g))(t63818_ar)
    t63820_ar = (((t301_g))(t9046_g))(t63819_ar)
    t63821_ar = t9477_g(t63820_ar)
    t63822_c = (((t8548_g))(t63821_ar))(t63817_ar)
    t63823_c = PCons(t63822_c, NIL)
    t63824_c = (((t11276_g))(PCons(t63040_g, NIL)))(t63043_g)
    t63825_ar = PCons(t63824_c, NIL)
    t63826_ar = t11320_g(t63825_ar)
    t63827_ar = t5809_g("x:real")
    t63828_ar = ((t6794_g))(t63827_ar)
    t63829_ar = (((t301_g))(t9046_g))(t63828_ar)
    t63830_ar = t9477_g(t63829_ar)
    t63831_c = (((t8548_g))(t63830_ar))(t63826_ar)
    t63832_ar = PCons(t63831_c, t63823_c)
    t63833_ar = t8160_g(t63052_g)
    t63834_ar = (((t301_g))(t9046_g))(t63833_ar)
    t63835_ar = t9477_g(t63834_ar)
    t63836_ar = ((t8574_g))(t9225_g)
    t63837_ar = (((t8548_g))(t63836_ar))(t9062_g)
    t63838_ar = (((t8548_g))(t63837_ar))(t63835_ar)
    t63839_tp = (((t8549_g))(t63838_ar))(t63832_ar)
    t63840_tp = t5809_g("!x y. --x <= y <=> &0 <= x + y")
    t63841_ar = (t63840_tp, t63839_tp)
    t9927_g(t63841_ar)
end
# source calc_int.ml:134:1645332
const t63842_g = let
    t63843_ar = ((t9342_g))(t63040_g)
    t63844_ar = t11320_g(PCons(t63811_g, NIL))
    t63845_c = ((t6377_g))(t63769_g)
    t63846_ar = PCons(t63845_c, NIL)
    t63847_ar = (((t301_g))(t5977_g))(t5990_g)
    t63848_ar = t11311_g(t63847_ar, t63846_ar)
    t63849_ar = ((t8574_g))(t9225_g)
    t63850_ar = (((t8548_g))(t63849_ar))(t63848_ar)
    t63851_ar = (((t8548_g))(t63850_ar))(t63844_ar)
    t63852_ar = (((t8548_g))(t63851_ar))(t8963_g)
    t63853_tp = (((t8548_g))(t63852_ar))(t63843_ar)
    t63854_tp = t5809_g("!x y. --x <= --y <=> y <= x")
    t63855_ar = (t63854_tp, t63853_tp)
    t9927_g(t63855_ar)
end
# source calc_int.ml:141:1645565
const t63856_g = let
    t63857_ar = ((t9342_g))(t63040_g)
    t63858_ar = t11320_g(PCons(t63781_g, PCons(t63769_g, NIL)))
    t63859_c = ((t6377_g))(t63043_g)
    t63860_ar = PCons(t63859_c, NIL)
    t63861_ar = t11320_g(t63860_ar)
    t63862_c = ((t6377_g))(t63842_g)
    t63863_ar = PCons(t63862_c, NIL)
    t63864_ar = t11311_g(t5977_g, t63863_ar)
    t63865_c = ((t6377_g))(t63781_g)
    t63866_c = PCons(t63865_c, NIL)
    t63867_ar = PCons(t63811_g, t63866_c)
    t63868_ar = t11320_g(t63867_ar)
    t63869_c = ((t6377_g))(t63769_g)
    t63870_ar = PCons(t63869_c, NIL)
    t63871_ar = (((t301_g))(t5990_g))(t5990_g)
    t63872_ar = t11311_g(t63871_ar, t63870_ar)
    t63873_ar = ((t8574_g))(t9225_g)
    t63874_ar = (((t8548_g))(t63873_ar))(t63872_ar)
    t63875_ar = (((t8548_g))(t63874_ar))(t63868_ar)
    t63876_ar = (((t8548_g))(t63875_ar))(t63864_ar)
    t63877_ar = (((t8548_g))(t63876_ar))(t8969_g)
    t63878_ar = (((t8548_g))(t63877_ar))(t8963_g)
    t63879_ar = (((t8548_g))(t63878_ar))(t63861_ar)
    t63880_ar = (((t8548_g))(t63879_ar))(t63858_ar)
    t63881_tp = (((t8548_g))(t63880_ar))(t63857_ar)
    t63882_tp = t5809_g("!x y. x <= --y <=> x + y <= &0")
    t63883_ar = (t63882_tp, t63881_tp)
    t9927_g(t63883_ar)
end
# source calc_int.ml:152:1645977
const t63884_g = let
    t63885_ar = ((t11330_g))(PCons(t63126_g, PCons(t43914_g, PCons(t63059_g, NIL))))
    t63886_ar = (((t8548_g))(t9225_g))(t43188_g)
    t63887_tp = (((t8548_g))(t63886_ar))(t63885_ar)
    t63888_tp = t5809_g("!x n. (&x) pow n = &(x EXP n)")
    t63889_ar = (t63888_tp, t63887_tp)
    t9927_g(t63889_ar)
end
# source calc_int.ml:157:1646125
const t63890_g = let
    t63891_ar = ((t11330_g))(PCons(t63773_g, PCons(t63777_g, PCons(t63769_g, NIL))))
    t63892_ar = t5809_g("EVEN n")
    t63893_ar = t13728_g(t63892_ar)
    t63894_ar = ((t11330_g))(PCons(t63126_g, PCons(t44754_g, NIL)))
    t63895_ar = (((t8548_g))(t9225_g))(t43188_g)
    t63896_ar = (((t8548_g))(t63895_ar))(t63894_ar)
    t63897_ar = (((t8548_g))(t63896_ar))(t63893_ar)
    t63898_tp = (((t8548_g))(t63897_ar))(t63891_ar)
    t63899_tp = t5809_g("!x n. (--x) pow n = if EVEN n then x pow n else --(x pow n)")
    t63900_ar = (t63899_tp, t63898_tp)
    t9927_g(t63900_ar)
end
# source calc_int.ml:164:1646381
const t63901_g = let
    t63902_tp = t11320_g(PCons(t63124_g, PCons(t63057_g, PCons(t44018_g, NIL))))
    t63903_tp = t5809_g("!n. abs(&n) = &n")
    t63904_ar = (t63903_tp, t63902_tp)
    t9927_g(t63904_ar)
end
# source calc_int.ml:168:1646478
const t63905_g = let
    t63906_ar = t17435_g(PCons(t63051_g, PCons(t63049_g, PCons(t63807_g, NIL))))
    t63907_ar = t11320_g(PCons(t63124_g, PCons(t63856_g, PCons(t63769_g, PCons(t63042_g, NIL)))))
    t63908_tp = (((t8548_g))(t63907_ar))(t63906_ar)
    t63909_tp = t5809_g("!x. abs(--x) = abs x")
    t63910_ar = (t63909_tp, t63908_tp)
    t9927_g(t63910_ar)
end
# source calc_int.ml:177:1646901
const t63911_initres = let
    t63912_ar = t5809_g("(F /\\ F <=> F) /\\ (F /\\ T <=> F) /\\\n          (T /\\ F <=> F) /\\ (T /\\ T <=> T)")
    l63913_tth = ((t14044_g))(t63912_ar)
    t63914_ar = t5809_g("(~T <=> F) /\\ (~F <=> T)")
    l63915_nth = ((t14044_g))(t63914_ar)
    t63916_ar = t11246_g(t282_g, PCons(l63913_tth, NIL))
    t63917_ar = ((t6067_g))(t50257_g)
    l63918_NUM2_EQ_CONV = (((t5919_g))(t63917_ar))(t63916_ar)
    t63919_ar = t11246_g(t282_g, PCons(l63915_nth, NIL))
    t63920_ar = ((t5977_g))(l63918_NUM2_EQ_CONV)
    l63921_NUM2_NE_CONV = (((t5919_g))(t63920_ar))(t63919_ar)
    t63922_ar = t11320_g(PCons(t43982_g, PCons(t43753_g, NIL)))
    t63923_ar = t11320_g(PCons(t63058_g, PCons(t63057_g, PCons(t44018_g, NIL))))
    t63924_ar = t11320_g(PCons(t63811_g, PCons(t63856_g, NIL)))
    t63925_ar = t11320_g(PCons(t63842_g, NIL))
    t63926_ar = (((t8548_g))(t63925_ar))(t63924_ar)
    t63927_ar = (((t8548_g))(t63926_ar))(t63923_ar)
    t63928_tp = (((t8548_g))(t63927_ar))(t63922_ar)
    t63929_tp = t5809_g("(--(&m) <= &n <=> T) /\\\n     (&m <= &n <=> m <= n) /\\\n     (--(&m) <= --(&n) <=> n <= m) /\\\n     (&m <= --(&n) <=> (m = 0) /\\ (n = 0))")
    t63930_ar = (t63929_tp, t63928_tp)
    t63931_scrut = t301_g(t6609_g, t9927_g, t63930_ar)
    t63932_m = nothing
    t63933_md = false
    if !t63933_md
        l63937_pth_le1 = nothing
        l63936_pth_le2a = nothing
        l63935_pth_le2b = nothing
        l63934_pth_le3 = nothing
        if (((t63931_scrut) isa PCons) && (((getfield((t63931_scrut), :tail)) isa PCons) && (((getfield((getfield((t63931_scrut), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((t63931_scrut), :tail)), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((getfield((t63931_scrut), :tail)), :tail)), :tail)), :tail)) isa PNil)))))
            l63937_pth_le1 = getfield((t63931_scrut), :head)
            l63936_pth_le2a = getfield((getfield((t63931_scrut), :tail)), :head)
            l63935_pth_le2b = getfield((getfield((getfield((t63931_scrut), :tail)), :tail)), :head)
            l63934_pth_le3 = getfield((getfield((getfield((getfield((t63931_scrut), :tail)), :tail)), :tail)), :head)
            t63938_ar = t11246_g(t282_g, PCons(l63934_pth_le3, NIL))
            t63939_c = (((t5919_g))(t63938_ar))(l63918_NUM2_EQ_CONV)
            t63940_c = PCons(t63939_c, NIL)
            t63941_ar = t11246_g(t282_g, PCons(l63936_pth_le2a, PCons(l63935_pth_le2b, NIL)))
            t63942_c = (((t5919_g))(t63941_ar))(t50256_g)
            t63943_c = PCons(t63942_c, t63940_c)
            t63944_c = t11246_g(t282_g, PCons(l63937_pth_le1, NIL))
            t63945_ar = PCons(t63944_c, t63943_c)
            l63946_REAL_INT_LE_CONV = ((t5940_g))(t63945_ar)
            t63947_ar = ((t8871_g))(t14044_g)
            t63948_c = ((t6377_g))(t44179_g)
            t63949_c = PCons(t63948_c, PCons(t63118_g, NIL))
            t63950_c = PCons(l63934_pth_le3, t63949_c)
            t63951_c = PCons(l63935_pth_le2b, t63950_c)
            t63952_c = PCons(l63936_pth_le2a, t63951_c)
            t63953_ar = PCons(l63937_pth_le1, t63952_c)
            t63954_ar = t11320_g(t63953_ar)
            t63955_tp = (((t8548_g))(t63954_ar))(t63947_ar)
            t63956_tp = t5809_g("(&m < --(&n) <=> F) /\\\n     (&m < &n <=> m < n) /\\\n     (--(&m) < --(&n) <=> n < m) /\\\n     (--(&m) < &n <=> ~((m = 0) /\\ (n = 0)))")
            t63957_ar = (t63956_tp, t63955_tp)
            t63958_scrut = t301_g(t6609_g, t9927_g, t63957_ar)
            t63959_m = nothing
            t63960_md = false
            if !t63960_md
                l63964_pth_lt1 = nothing
                l63963_pth_lt2a = nothing
                l63962_pth_lt2b = nothing
                l63961_pth_lt3 = nothing
                if (((t63958_scrut) isa PCons) && (((getfield((t63958_scrut), :tail)) isa PCons) && (((getfield((getfield((t63958_scrut), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((t63958_scrut), :tail)), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((getfield((t63958_scrut), :tail)), :tail)), :tail)), :tail)) isa PNil)))))
                    l63964_pth_lt1 = getfield((t63958_scrut), :head)
                    l63963_pth_lt2a = getfield((getfield((t63958_scrut), :tail)), :head)
                    l63962_pth_lt2b = getfield((getfield((getfield((t63958_scrut), :tail)), :tail)), :head)
                    l63961_pth_lt3 = getfield((getfield((getfield((getfield((t63958_scrut), :tail)), :tail)), :tail)), :head)
                    t63965_ar = t11246_g(t282_g, PCons(l63961_pth_lt3, NIL))
                    t63966_c = (((t5919_g))(t63965_ar))(l63921_NUM2_NE_CONV)
                    t63967_c = PCons(t63966_c, NIL)
                    t63968_ar = t11246_g(t282_g, PCons(l63963_pth_lt2a, PCons(l63962_pth_lt2b, NIL)))
                    t63969_c = (((t5919_g))(t63968_ar))(t50255_g)
                    t63970_c = PCons(t63969_c, t63967_c)
                    t63971_c = t11246_g(t282_g, PCons(l63964_pth_lt1, NIL))
                    t63972_ar = PCons(t63971_c, t63970_c)
                    l63973_REAL_INT_LT_CONV = ((t5940_g))(t63972_ar)
                    t63974_ar = ((t8871_g))(t14044_g)
                    t63975_ar = t11320_g(PCons(l63937_pth_le1, PCons(l63936_pth_le2a, PCons(l63935_pth_le2b, PCons(l63934_pth_le3, PCons(t63120_g, NIL))))))
                    t63976_tp = (((t8548_g))(t63975_ar))(t63974_ar)
                    t63977_tp = t5809_g("(&m >= --(&n) <=> T) /\\\n     (&m >= &n <=> n <= m) /\\\n     (--(&m) >= --(&n) <=> m <= n) /\\\n     (--(&m) >= &n <=> (m = 0) /\\ (n = 0))")
                    t63978_ar = (t63977_tp, t63976_tp)
                    t63979_scrut = t301_g(t6609_g, t9927_g, t63978_ar)
                    t63980_m = nothing
                    t63981_md = false
                    if !t63981_md
                        l63985_pth_ge1 = nothing
                        l63984_pth_ge2a = nothing
                        l63983_pth_ge2b = nothing
                        l63982_pth_ge3 = nothing
                        if (((t63979_scrut) isa PCons) && (((getfield((t63979_scrut), :tail)) isa PCons) && (((getfield((getfield((t63979_scrut), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((t63979_scrut), :tail)), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((getfield((t63979_scrut), :tail)), :tail)), :tail)), :tail)) isa PNil)))))
                            l63985_pth_ge1 = getfield((t63979_scrut), :head)
                            l63984_pth_ge2a = getfield((getfield((t63979_scrut), :tail)), :head)
                            l63983_pth_ge2b = getfield((getfield((getfield((t63979_scrut), :tail)), :tail)), :head)
                            l63982_pth_ge3 = getfield((getfield((getfield((getfield((t63979_scrut), :tail)), :tail)), :tail)), :head)
                            t63986_ar = t11246_g(t282_g, PCons(l63982_pth_ge3, NIL))
                            t63987_c = (((t5919_g))(t63986_ar))(l63918_NUM2_EQ_CONV)
                            t63988_c = PCons(t63987_c, NIL)
                            t63989_ar = t11246_g(t282_g, PCons(l63984_pth_ge2a, PCons(l63983_pth_ge2b, NIL)))
                            t63990_c = (((t5919_g))(t63989_ar))(t50256_g)
                            t63991_c = PCons(t63990_c, t63988_c)
                            t63992_c = t11246_g(t282_g, PCons(l63985_pth_ge1, NIL))
                            t63993_ar = PCons(t63992_c, t63991_c)
                            l63994_REAL_INT_GE_CONV = ((t5940_g))(t63993_ar)
                            t63995_ar = ((t8871_g))(t14044_g)
                            t63996_ar = t11320_g(PCons(l63964_pth_lt1, PCons(l63963_pth_lt2a, PCons(l63962_pth_lt2b, PCons(l63961_pth_lt3, PCons(t63122_g, NIL))))))
                            t63997_tp = (((t8548_g))(t63996_ar))(t63995_ar)
                            t63998_tp = t5809_g("(--(&m) > &n <=> F) /\\\n     (&m > &n <=> n < m) /\\\n     (--(&m) > --(&n) <=> m < n) /\\\n     (&m > --(&n) <=> ~((m = 0) /\\ (n = 0)))")
                            t63999_ar = (t63998_tp, t63997_tp)
                            t64000_scrut = t301_g(t6609_g, t9927_g, t63999_ar)
                            t64001_m = nothing
                            t64002_md = false
                            if !t64002_md
                                l64006_pth_gt1 = nothing
                                l64005_pth_gt2a = nothing
                                l64004_pth_gt2b = nothing
                                l64003_pth_gt3 = nothing
                                if (((t64000_scrut) isa PCons) && (((getfield((t64000_scrut), :tail)) isa PCons) && (((getfield((getfield((t64000_scrut), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((t64000_scrut), :tail)), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((getfield((t64000_scrut), :tail)), :tail)), :tail)), :tail)) isa PNil)))))
                                    l64006_pth_gt1 = getfield((t64000_scrut), :head)
                                    l64005_pth_gt2a = getfield((getfield((t64000_scrut), :tail)), :head)
                                    l64004_pth_gt2b = getfield((getfield((getfield((t64000_scrut), :tail)), :tail)), :head)
                                    l64003_pth_gt3 = getfield((getfield((getfield((getfield((t64000_scrut), :tail)), :tail)), :tail)), :head)
                                    t64007_ar = t11246_g(t282_g, PCons(l64003_pth_gt3, NIL))
                                    t64008_c = (((t5919_g))(t64007_ar))(l63921_NUM2_NE_CONV)
                                    t64009_c = PCons(t64008_c, NIL)
                                    t64010_ar = t11246_g(t282_g, PCons(l64005_pth_gt2a, PCons(l64004_pth_gt2b, NIL)))
                                    t64011_c = (((t5919_g))(t64010_ar))(t50255_g)
                                    t64012_c = PCons(t64011_c, t64009_c)
                                    t64013_c = t11246_g(t282_g, PCons(l64006_pth_gt1, NIL))
                                    t64014_ar = PCons(t64013_c, t64012_c)
                                    l64015_REAL_INT_GT_CONV = ((t5940_g))(t64014_ar)
                                    t64016_ar = ((t8871_g))(t14044_g)
                                    t64017_ar = t11320_g(PCons(l63937_pth_le1, PCons(l63936_pth_le2a, PCons(l63935_pth_le2b, PCons(l63934_pth_le3, PCons(t43982_g, PCons(t44018_g, NIL)))))))
                                    t64018_c = ((t6377_g))(t44043_g)
                                    t64019_c = PCons(t64018_c, NIL)
                                    t64020_c = ((t6377_g))(t63049_g)
                                    t64021_ar = PCons(t64020_c, t64019_c)
                                    t64022_ar = t11320_g(t64021_ar)
                                    t64023_ar = (((t8548_g))(t64022_ar))(t64017_ar)
                                    t64024_tp = (((t8548_g))(t64023_ar))(t64016_ar)
                                    t64025_tp = t5809_g("((&m = &n) <=> (m = n)) /\\\n     ((--(&m) = --(&n)) <=> (m = n)) /\\\n     ((--(&m) = &n) <=> (m = 0) /\\ (n = 0)) /\\\n     ((&m = --(&n)) <=> (m = 0) /\\ (n = 0))")
                                    t64026_ar = (t64025_tp, t64024_tp)
                                    t64027_scrut = t301_g(t6609_g, t9927_g, t64026_ar)
                                    t64028_m = nothing
                                    t64029_md = false
                                    if !t64029_md
                                        l64033_pth_eq1a = nothing
                                        l64032_pth_eq1b = nothing
                                        l64031_pth_eq2a = nothing
                                        l64030_pth_eq2b = nothing
                                        if (((t64027_scrut) isa PCons) && (((getfield((t64027_scrut), :tail)) isa PCons) && (((getfield((getfield((t64027_scrut), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((t64027_scrut), :tail)), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((getfield((t64027_scrut), :tail)), :tail)), :tail)), :tail)) isa PNil)))))
                                            l64033_pth_eq1a = getfield((t64027_scrut), :head)
                                            l64032_pth_eq1b = getfield((getfield((t64027_scrut), :tail)), :head)
                                            l64031_pth_eq2a = getfield((getfield((getfield((t64027_scrut), :tail)), :tail)), :head)
                                            l64030_pth_eq2b = getfield((getfield((getfield((getfield((t64027_scrut), :tail)), :tail)), :tail)), :head)
                                            t64034_ar = t11246_g(t282_g, PCons(l64031_pth_eq2a, PCons(l64030_pth_eq2b, NIL)))
                                            t64035_c = (((t5919_g))(t64034_ar))(l63918_NUM2_EQ_CONV)
                                            t64036_c = PCons(t64035_c, NIL)
                                            t64037_ar = t11246_g(t282_g, PCons(l64033_pth_eq1a, PCons(l64032_pth_eq1b, NIL)))
                                            t64038_c = (((t5919_g))(t64037_ar))(t50257_g)
                                            t64039_ar = PCons(t64038_c, t64036_c)
                                            l64040_REAL_INT_EQ_CONV = ((t5940_g))(t64039_ar)
                                            t64028_m = (l63946_REAL_INT_LE_CONV, l63973_REAL_INT_LT_CONV, l63994_REAL_INT_GE_CONV, l64015_REAL_INT_GT_CONV, l64040_REAL_INT_EQ_CONV)
                                            t64029_md = true
                                        end
                                    end
                                    if !t64029_md
                                        throw(Match_failure("calc_int.ml", 234, 2))
                                    end
                                    t64001_m = t64028_m
                                    t64002_md = true
                                end
                            end
                            if !t64002_md
                                throw(Match_failure("calc_int.ml", 223, 2))
                            end
                            t63980_m = t64001_m
                            t63981_md = true
                        end
                    end
                    if !t63981_md
                        throw(Match_failure("calc_int.ml", 212, 2))
                    end
                    t63959_m = t63980_m
                    t63960_md = true
                end
            end
            if !t63960_md
                throw(Match_failure("calc_int.ml", 200, 2))
            end
            t63932_m = t63959_m
            t63933_md = true
        end
    end
    if !t63933_md
        throw(Match_failure("calc_int.ml", 187, 2))
    end
    t64041_lv = t63932_m
    l64042_REAL_INT_LE_CONV = getfield((t64041_lv), 1)
    l64043_REAL_INT_LT_CONV = getfield((t64041_lv), 2)
    l64044_REAL_INT_GE_CONV = getfield((t64041_lv), 3)
    l64045_REAL_INT_GT_CONV = getfield((t64041_lv), 4)
    l64046_REAL_INT_EQ_CONV = getfield((t64041_lv), 5)
    (l64042_REAL_INT_LE_CONV, l64043_REAL_INT_LT_CONV, l64044_REAL_INT_GE_CONV, l64045_REAL_INT_GT_CONV, l64046_REAL_INT_EQ_CONV)
end
const t64047_g = getfield(t63911_initres, 1)
const t64048_g = getfield(t63911_initres, 2)
const t64049_g = getfield(t63911_initres, 3)
const t64050_g = getfield(t63911_initres, 4)
const t64051_g = getfield(t63911_initres, 5)
# source calc_int.ml:248:1650020
const t64052_g = let
    t64053_tp = t11320_g(PCons(t63769_g, PCons(t63807_g, NIL)))
    t64054_tp = t5809_g("(--(&0) = &0) /\\\n     (--(--(&x)) = &x)")
    t64055_ar = (t64054_tp, t64053_tp)
    l64056_pth = t9927_g(t64055_ar)
    t11246_g(t282_g, PCons(l64056_pth, NIL))
end
# source calc_int.ml:255:1650185
const t64057_g = let
    t64058_tp = t11320_g(PCons(t63765_g, PCons(t63761_g, NIL)))
    t64059_tp = t5809_g("(&0 * &x = &0) /\\\n     (&0 * --(&x) = &0) /\\\n     (&x * &0 = &0) /\\\n     (--(&x) * &0 = &0)")
    t64060_ar = (t64059_tp, t64058_tp)
    l64061_pth0 = t9927_g(t64060_ar)
    t64062_ar = t11320_g(PCons(t63059_g, NIL))
    t64063_ar = t11320_g(PCons(t63777_g, PCons(t63773_g, PCons(t63769_g, NIL))))
    t64064_tp = (((t8548_g))(t64063_ar))(t64062_ar)
    t64065_tp = t5809_g("((&m * &n = &(m * n)) /\\\n      (--(&m) * --(&n) = &(m * n))) /\\\n     ((--(&m) * &n = --(&(m * n))) /\\\n      (&m * --(&n) = --(&(m * n))))")
    t64066_ar = (t64065_tp, t64064_tp)
    t64067_lv = t301_g(t6602_g, t9927_g, t64066_ar)
    l64068_pth1 = getfield((t64067_lv), 1)
    l64069_pth2 = getfield((t64067_lv), 2)
    t64070_ar = ((t5977_g))(t50253_g)
    t64071_ar = ((t5977_g))(t64070_ar)
    t64072_ar = t11246_g(t282_g, PCons(l64069_pth2, NIL))
    t64073_c = (((t5919_g))(t64072_ar))(t64071_ar)
    t64074_c = PCons(t64073_c, NIL)
    t64075_ar = ((t5977_g))(t50253_g)
    t64076_ar = t11246_g(t282_g, PCons(l64068_pth1, NIL))
    t64077_c = (((t5919_g))(t64076_ar))(t64075_ar)
    t64078_c = PCons(t64077_c, t64074_c)
    t64079_c = t11246_g(t282_g, PCons(l64061_pth0, NIL))
    t64080_ar = PCons(t64079_c, t64078_c)
    ((t5940_g))(t64080_ar)
end
# source calc_int.ml:274:1650841
const t64081_g = let
    l64082_neg_tm = t5809_g("(--)")
    l64083_amp_tm = t5809_g("&")
    l64084_add_tm = t5809_g("(+)")
    t64085_ar = t5809_g("(+)")
    l64086_dest = ((t2115_g))(t64085_ar)
    l64087_m_tm = t5809_g("m:num")
    l64088_n_tm = t5809_g("n:num")
    t64089_tp = t11320_g(PCons(t63043_g, PCons(t63738_g, NIL)))
    t64090_tp = t5809_g("(--(&m) + &m = &0) /\\\n     (&m + --(&m) = &0)")
    t64091_ar = (t64090_tp, t64089_tp)
    l64092_pth0 = t9927_g(t64091_ar)
    t64093_ar = t11320_g(PCons(t63738_g, PCons(t63042_g, NIL)))
    t64094_ar = t11320_g(PCons(t63041_g, PCons(t63043_g, PCons(t63042_g, NIL))))
    t64095_ar = t11326_g(PCons(t63040_g, NIL))
    t64096_ar = t11320_g(PCons(t63738_g, PCons(t63042_g, NIL)))
    t64097_ar = t11320_g(PCons(t63041_g, PCons(t63043_g, PCons(t63042_g, NIL))))
    t64098_c = ((t6377_g))(t63058_g)
    t64099_ar = PCons(t64098_c, PCons(t63781_g, NIL))
    t64100_ar = t11320_g(t64099_ar)
    t64101_ar = (((t8548_g))(t64100_ar))(t64097_ar)
    t64102_ar = (((t8548_g))(t64101_ar))(t64096_ar)
    t64103_ar = (((t8548_g))(t64102_ar))(t64095_ar)
    t64104_ar = (((t8548_g))(t64103_ar))(t64094_ar)
    t64105_tp = (((t8548_g))(t64104_ar))(t64093_ar)
    t64106_tp = t5809_g("(--(&m) + --(&n) = --(&(m + n))) /\\\n     (--(&m) + &(m + n) = &n) /\\\n     (--(&(m + n)) + &m = --(&n)) /\\\n     (&(m + n) + --(&m) = &n) /\\\n     (&m + --(&(m + n)) = --(&n)) /\\\n     (&m + &n = &(m + n))")
    t64107_ar = (t64106_tp, t64105_tp)
    t64108_scrut = t301_g(t6609_g, t9927_g, t64107_ar)
    t64109_m = nothing
    t64110_md = false
    if !t64110_md
        l64116_pth1 = nothing
        l64115_pth2 = nothing
        l64114_pth3 = nothing
        l64113_pth4 = nothing
        l64112_pth5 = nothing
        l64111_pth6 = nothing
        if (((t64108_scrut) isa PCons) && (((getfield((t64108_scrut), :tail)) isa PCons) && (((getfield((getfield((t64108_scrut), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((t64108_scrut), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((t64108_scrut), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((t64108_scrut), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((getfield((getfield((getfield((t64108_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PNil)))))))
            l64116_pth1 = getfield((t64108_scrut), :head)
            l64115_pth2 = getfield((getfield((t64108_scrut), :tail)), :head)
            l64114_pth3 = getfield((getfield((getfield((t64108_scrut), :tail)), :tail)), :head)
            l64113_pth4 = getfield((getfield((getfield((getfield((t64108_scrut), :tail)), :tail)), :tail)), :head)
            l64112_pth5 = getfield((getfield((getfield((getfield((getfield((t64108_scrut), :tail)), :tail)), :tail)), :tail)), :head)
            l64111_pth6 = getfield((getfield((getfield((getfield((getfield((getfield((t64108_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
            t64229_ar = t11246_g(t282_g, PCons(l64092_pth0, NIL))
            t64109_m = (((t5930_g))(t64229_ar))((t64117_a) -> begin
    @nospecialize t64117_a
                t64118_tryr = nothing
                try
                    t64120_lv = ((l64086_dest))(t64117_a)
                    l64121_l = getfield((t64120_lv), 1)
                    l64122_r = getfield((t64120_lv), 2)
                    t64123_ar = t63661_g(l64121_l)
                    t64124_bl = ml_not(t64123_ar)
                    t64125_br = true
                    if !(t64124_bl)
                        t64126_ar = t63661_g(l64122_r)
                        t64125_br = ml_not(t64126_ar)
                    end
                    t64127_ifr = nothing
                    if (t64125_br)
                        t64127_ifr = ml_failwith("")
                    else
                        t64128_ar = rator(l64121_l)
                        t64129_ifr = nothing
                        if (ml_eq(t64128_ar, l64082_neg_tm))
                            t64130_ar = rator(l64122_r)
                            t64131_ifr = nothing
                            if (ml_eq(t64130_ar, l64082_neg_tm))
                                t64132_ar = rand(l64122_r)
                                t64133_tp = rand(t64132_ar)
                                t64134_c = (t64133_tp, l64088_n_tm)
                                t64135_c = PCons(t64134_c, NIL)
                                t64136_ar = rand(l64121_l)
                                t64137_tp = rand(t64136_ar)
                                t64138_c = (t64137_tp, l64087_m_tm)
                                t64139_ar = PCons(t64138_c, t64135_c)
                                l64140_th1 = INST(t64139_ar, l64116_pth1)
                                t64141_ar = concl(l64140_th1)
                                t64142_ar = rand(t64141_ar)
                                t64143_ar = rand(t64142_ar)
                                l64144_tm1 = rand(t64143_ar)
                                t64145_ar = ((t50252_g))(l64144_tm1)
                                t64146_ar = (((t5853_g))(l64083_amp_tm))(t64145_ar)
                                l64147_th2 = (((t5853_g))(l64082_neg_tm))(t64146_ar)
                                t64131_ifr = TRANS(l64140_th1, l64147_th2)
                            else
                                t64148_ar = rand(l64121_l)
                                l64149_m = rand(t64148_ar)
                                l64150_n = rand(l64122_r)
                                l64151_m_ = ((t2188_g))(l64149_m)
                                l64152_n_ = ((t2188_g))(l64150_n)
                                t64153_ifr = nothing
                                if (bn_le_slash(l64151_m_, l64152_n_))
                                    t64154_ar = bn_sub_slash(l64152_n_, l64151_m_)
                                    l64155_p = ((t43244_g))(t64154_ar)
                                    l64156_th1 = INST(PCons((l64149_m, l64087_m_tm), PCons((l64155_p, l64088_n_tm), NIL)), l64115_pth2)
                                    t64157_ar = concl(l64156_th1)
                                    t64158_ar = ((t5817_g))(t64157_ar)
                                    t64159_ar = rand(t64158_ar)
                                    t64160_ar = rand(t64159_ar)
                                    l64161_th2 = ((t50252_g))(t64160_ar)
                                    t64162_ar = t5870_g(l64161_th2)
                                    t64163_ar = (((t5853_g))(l64083_amp_tm))(t64162_ar)
                                    t64164_ar = rator(t64117_a)
                                    l64165_th3 = (((t5853_g))(t64164_ar))(t64163_ar)
                                    t64153_ifr = TRANS(l64165_th3, l64156_th1)
                                else
                                    t64166_ar = bn_sub_slash(l64151_m_, l64152_n_)
                                    l64167_p = ((t43244_g))(t64166_ar)
                                    l64168_th1 = INST(PCons((l64150_n, l64087_m_tm), PCons((l64167_p, l64088_n_tm), NIL)), l64114_pth3)
                                    t64169_ar = concl(l64168_th1)
                                    t64170_ar = ((t5817_g))(t64169_ar)
                                    t64171_ar = ((t5817_g))(t64170_ar)
                                    t64172_ar = rand(t64171_ar)
                                    t64173_ar = rand(t64172_ar)
                                    l64174_th2 = ((t50252_g))(t64173_ar)
                                    t64175_ar = t5870_g(l64174_th2)
                                    t64176_ar = (((t5853_g))(l64083_amp_tm))(t64175_ar)
                                    l64177_th3 = (((t5853_g))(l64082_neg_tm))(t64176_ar)
                                    t64178_ar = rand(t64117_a)
                                    t64179_ar = (((t5853_g))(l64084_add_tm))(l64177_th3)
                                    l64180_th4 = t5860_g(t64179_ar, t64178_ar)
                                    t64153_ifr = TRANS(l64180_th4, l64168_th1)
                                end
                                t64131_ifr = t64153_ifr
                            end
                            t64129_ifr = t64131_ifr
                        else
                            t64181_ar = rator(l64122_r)
                            t64182_ifr = nothing
                            if (ml_eq(t64181_ar, l64082_neg_tm))
                                l64183_m = rand(l64121_l)
                                t64184_ar = rand(l64122_r)
                                l64185_n = rand(t64184_ar)
                                l64186_m_ = ((t2188_g))(l64183_m)
                                l64187_n_ = ((t2188_g))(l64185_n)
                                t64188_ifr = nothing
                                if (bn_le_slash(l64187_n_, l64186_m_))
                                    t64189_ar = bn_sub_slash(l64186_m_, l64187_n_)
                                    l64190_p = ((t43244_g))(t64189_ar)
                                    l64191_th1 = INST(PCons((l64185_n, l64087_m_tm), PCons((l64190_p, l64088_n_tm), NIL)), l64113_pth4)
                                    t64192_ar = concl(l64191_th1)
                                    t64193_ar = ((t5817_g))(t64192_ar)
                                    t64194_ar = ((t5817_g))(t64193_ar)
                                    t64195_ar = rand(t64194_ar)
                                    l64196_th2 = ((t50252_g))(t64195_ar)
                                    t64197_ar = t5870_g(l64196_th2)
                                    t64198_ar = (((t5853_g))(l64083_amp_tm))(t64197_ar)
                                    l64199_th3 = (((t5853_g))(l64084_add_tm))(t64198_ar)
                                    t64200_ar = rand(t64117_a)
                                    l64201_th4 = t5860_g(l64199_th3, t64200_ar)
                                    t64188_ifr = TRANS(l64201_th4, l64191_th1)
                                else
                                    t64202_ar = bn_sub_slash(l64187_n_, l64186_m_)
                                    l64203_p = ((t43244_g))(t64202_ar)
                                    l64204_th1 = INST(PCons((l64183_m, l64087_m_tm), PCons((l64203_p, l64088_n_tm), NIL)), l64112_pth5)
                                    t64205_ar = concl(l64204_th1)
                                    t64206_ar = ((t5817_g))(t64205_ar)
                                    t64207_ar = rand(t64206_ar)
                                    t64208_ar = rand(t64207_ar)
                                    t64209_ar = rand(t64208_ar)
                                    l64210_th2 = ((t50252_g))(t64209_ar)
                                    t64211_ar = t5870_g(l64210_th2)
                                    t64212_ar = (((t5853_g))(l64083_amp_tm))(t64211_ar)
                                    l64213_th3 = (((t5853_g))(l64082_neg_tm))(t64212_ar)
                                    t64214_ar = rator(t64117_a)
                                    l64215_th4 = (((t5853_g))(t64214_ar))(l64213_th3)
                                    t64188_ifr = TRANS(l64215_th4, l64204_th1)
                                end
                                t64182_ifr = t64188_ifr
                            else
                                t64216_tp = rand(l64122_r)
                                t64217_c = (t64216_tp, l64088_n_tm)
                                t64218_c = PCons(t64217_c, NIL)
                                t64219_tp = rand(l64121_l)
                                t64220_c = (t64219_tp, l64087_m_tm)
                                t64221_ar = PCons(t64220_c, t64218_c)
                                l64222_th1 = INST(t64221_ar, l64111_pth6)
                                t64223_ar = concl(l64222_th1)
                                t64224_ar = rand(t64223_ar)
                                l64225_tm1 = rand(t64224_ar)
                                t64226_ar = ((t50252_g))(l64225_tm1)
                                l64227_th2 = (((t5853_g))(l64083_amp_tm))(t64226_ar)
                                t64182_ifr = TRANS(l64222_th1, l64227_th2)
                            end
                            t64129_ifr = t64182_ifr
                        end
                        t64127_ifr = t64129_ifr
                    end
                    t64118_tryr = t64127_ifr
                catch t64228_exn
                    if !(t64228_exn isa MLException); rethrow(); end
                    t64119_tryd = false
                    if !t64119_tryd
                        if ((t64228_exn) isa HolError)
                            t64118_tryr = ml_failwith("REAL_INT_ADD_CONV")
                            t64119_tryd = true
                        end
                    end
                    if !t64119_tryd; rethrow(); end
                end
    return t64118_tryr
end)
            t64110_md = true
        end
    end
    if !t64110_md
        throw(Match_failure("calc_int.ml", 284, 2))
    end
    t64109_m
end
# source calc_int.ml:348:1654093
const t64230_g = let
    t64231_ar = ((t5977_g))(t64052_g)
    t64232_ar = t5964_g(t64231_ar)
    t64233_ar = t11246_g(t282_g, PCons(t63116_g, NIL))
    t64234_ar = (((t5919_g))(t64233_ar))(t64232_ar)
    (((t5919_g))(t64234_ar))(t64081_g)
end
# source calc_int.ml:353:1654224
const t64235_g = let
    t64236_tp = t11320_g(PCons(t63884_g, PCons(t63890_g, NIL)))
    t64237_tp = t5809_g("(&x pow n = &(x EXP n)) /\\\n     ((--(&x)) pow n = if EVEN n then &(x EXP n) else --(&(x EXP n)))")
    t64238_ar = (t64237_tp, t64236_tp)
    t64239_lv = t301_g(t6602_g, t9927_g, t64238_ar)
    l64240_pth1 = getfield((t64239_lv), 1)
    l64241_pth2 = getfield((t64239_lv), 2)
    t64242_tp = t11320_g(NIL)
    t64243_tp = t5809_g("((if T then x:real else y) = x) /\\ ((if F then x:real else y) = y)")
    t64244_ar = (t64243_tp, t64242_tp)
    l64245_tth = t9927_g(t64244_ar)
    l64246_neg_tm = t5809_g("(--)")
    t64251_ar = t11246_g(t282_g, PCons(l64245_tth, NIL))
    t64252_ar = ((t5977_g))(t48354_g)
    t64253_ar = ((t5966_g))(t64252_ar)
    t64254_ar = ((t5966_g))(t64253_ar)
    t64255_ar = t11246_g(t282_g, PCons(l64241_pth2, NIL))
    t64256_ar = (((t5919_g))(t64255_ar))(t64254_ar)
    t64257_ar = (((t5919_g))(t64256_ar))(t64251_ar)
    t64258_ar = (((t5919_g))(t64257_ar))((t64247_a) -> begin
    @nospecialize t64247_a
        t64248_ar = rator(t64247_a)
        t64249_ifr = nothing
        if (ml_eq(t64248_ar, l64246_neg_tm))
            t64250_ar = ((t5977_g))(t50254_g)
            t64249_ifr = t5977_g(t64250_ar, t64247_a)
        else
            t64249_ifr = t5977_g(t50254_g, t64247_a)
        end
    return t64249_ifr
end)
    t64259_ar = ((t5977_g))(t50254_g)
    t64260_ar = t11246_g(t282_g, PCons(l64240_pth1, NIL))
    t64261_ar = (((t5919_g))(t64260_ar))(t64259_ar)
    (((t5930_g))(t64261_ar))(t64258_ar)
end
# source calc_int.ml:369:1654901
const t64262_g = let
    t64263_tp = t11320_g(PCons(t63905_g, PCons(t63901_g, NIL)))
    t64264_tp = t5809_g("(abs(--(&x)) = &x) /\\\n     (abs(&x) = &x)")
    t64265_ar = (t64264_tp, t64263_tp)
    l64266_pth = t9927_g(t64265_ar)
    t11246_g(t282_g, PCons(l64266_pth, NIL))
end
# source calc_int.ml:376:1655070
const t64267_g = let
    t64268_tp = t5809_g("x pow n")
    t64269_c = (t64268_tp, t64235_g)
    t64270_c = PCons(t64269_c, NIL)
    t64271_tp = t5809_g("x * y")
    t64272_c = (t64271_tp, t64057_g)
    t64273_c = PCons(t64272_c, t64270_c)
    t64274_tp = t5809_g("x - y")
    t64275_c = (t64274_tp, t64230_g)
    t64276_c = PCons(t64275_c, t64273_c)
    t64277_tp = t5809_g("x + y")
    t64278_c = (t64277_tp, t64081_g)
    t64279_c = PCons(t64278_c, t64276_c)
    t64280_tp = t5809_g("abs(x)")
    t64281_c = (t64280_tp, t64262_g)
    t64282_c = PCons(t64281_c, t64279_c)
    t64283_tp = ((t5953_g))(t64052_g)
    t64284_tp = t5809_g("--x")
    t64285_c = (t64284_tp, t64283_tp)
    t64286_c = PCons(t64285_c, t64282_c)
    t64287_tp = t5809_g("x:real = y")
    t64288_c = (t64287_tp, t64051_g)
    t64289_c = PCons(t64288_c, t64286_c)
    t64290_tp = t5809_g("x > y")
    t64291_c = (t64290_tp, t64050_g)
    t64292_c = PCons(t64291_c, t64289_c)
    t64293_tp = t5809_g("x >= y")
    t64294_c = (t64293_tp, t64049_g)
    t64295_c = PCons(t64294_c, t64292_c)
    t64296_tp = t5809_g("x < y")
    t64297_c = (t64296_tp, t64048_g)
    t64298_c = PCons(t64297_c, t64295_c)
    t64299_tp = t5809_g("x <= y")
    t64300_c = (t64299_tp, t64047_g)
    PCons(t64300_c, t64298_c)
end
# source calc_int.ml:389:1655448
const t64301_g = let
    t64302_ar = ((t11217_g))(nothing)
    t64303_ar = ((t275_g))(t10366_g)
    l64304_gconv_net = t450_g(t64303_ar, t64267_g, t64302_ar)
    ((t10454_g))(l64304_gconv_net)
end
# source calc_int.ml:394:1655592
const t64305_g = let
    ((t6262_g))(t64301_g)
end
# source calc_int.ml:396:1655651
const t64306_g = let
    l64314_convlist = (((t339_g))((t64307_a) -> begin
    @nospecialize t64307_a
        l64308_pat = getfield((t64307_a), 1)
        l64309_the_conv = getfield((t64307_a), 2)
        t64310_lv = ((t1829_g))(l64308_pat)
        l64311_c = getfield((t64310_lv), 1)
        l64312_args = getfield((t64310_lv), 2)
        t64313_tp = ((t632_g))(l64312_args)
    return (l64311_c, t64313_tp, l64309_the_conv)
end))(t64267_g)
    (t64315_a) -> begin
    @nospecialize t64315_a
    return t450_g((t64316_a) -> begin
    @nospecialize t64316_a
            return (t64317_a) -> begin
    @nospecialize t64317_a
    return t42807_g(t64316_a, t64315_a)
end
end, l64314_convlist, nothing)
end
end
# source calc_int.ml:403:1655925
const t64318_g = let
    l64319_cs = t42832_g(nothing)
    t64320_ar = t5809_g("COND: bool -> A -> A -> A")
    t64321_disc = t42817_g(l64319_cs, t64320_ar, Some(1))
    t64322_disc = ((t64306_g))(l64319_cs)
    t42785_g(l64319_cs)
end
# source calc_int.ml:409:1656133
