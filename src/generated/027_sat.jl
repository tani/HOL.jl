# Generated from HOL Light source `sat.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# Type and constructor declarations from sat.ml
mutable struct _C199
    f1;
end
ml_tag(::_C199) = 1000000
ml_fields(x::_C199) = (x.f1)
mutable struct _C200
    f1;
    f2;
end
ml_tag(::_C200) = 1000001
ml_fields(x::_C200) = (x.f1, x.f2)
mutable struct _R201
    f1;
    f2;
    f3;
    f4;
    f5;
    f6;
    f7;
    f8;
    f9;
    f10;
    f11;
    f12;
    f13;
    f14;
    f15;
    f16;
    f17;
    f18;
    f19;
    f20;
    f21;
    f22;
    f23;
    f24;
    f25;
    f26;
    f27;
    f28;
    f29;
end
ml_tag(::_R201) = 0
ml_fields(x::_R201) = (x.f1, x.f2, x.f3, x.f4, x.f5, x.f6, x.f7, x.f8, x.f9, x.f10, x.f11, x.f12, x.f13, x.f14, x.f15, x.f16, x.f17, x.f18, x.f19, x.f20, x.f21, x.f22, x.f23, x.f24, x.f25, x.f26, x.f27, x.f28, x.f29)
# source sat.ml:30:972079
const t36802_g = let
    ml_ref(200000)
end
# source sat.ml:41:972800
const t36803_g = let
    l36804_p = t5809_g("p:bool")
    l36805_f = t5809_g("F")
    t36806_ar = t5809_g("F ==> p")
    t36807_ar = ((t14044_g))(t36806_ar)
    l36808_pth = t6678_g(t36807_ar)
    (t36809_a) -> begin
    @nospecialize t36809_a
        return (t36810_a) -> begin
    @nospecialize t36810_a
            return (t36811_a) -> begin
    @nospecialize t36811_a
                t36812_ar = INST(PCons((t36809_a, l36804_p), NIL), l36808_pth)
                t36813_ar = DEDUCT_ANTISYM_RULE(t36812_ar, t36811_a)
                t36814_tp = ((t6446_g))((t36809_a, l36805_f))
                t36815_c = (t36814_tp, l36804_p)
                t36816_ar = PCons(t36815_c, NIL)
                t36817_ar = INST(t36816_ar, l36808_pth)
                t36818_ar = DEDUCT_ANTISYM_RULE(t36817_ar, t36810_a)
    return EQ_MP(t36818_ar, t36813_ar)
end
end
end
end
# source sat.ml:54:973442
const t36819_g = let
    l36820_p = t5809_g("p:bool")
    t36821_ar = t5809_g("(p <=> F) ==> ~p")
    t36822_ar = ((t14044_g))(t36821_ar)
    l36823_pth_neg = t6678_g(t36822_ar)
    t36824_ar = t5809_g("p ==> (~p <=> F)")
    t36825_ar = ((t14044_g))(t36824_ar)
    l36826_pth_pos = t6678_g(t36825_ar)
    t36827_cell = MLRef(nothing)
    t36827_cell[] = (t36828_a) -> begin
    @nospecialize t36828_a
        return (t36829_a) -> begin
    @nospecialize t36829_a
            t36830_scrut = t36829_a
            t36831_m = nothing
            t36832_md = false
            if !t36832_md
                if ((t36830_scrut) isa PNil)
                    t36831_m = t36828_a
                    t36832_md = true
                end
            end
            if !t36832_md
                l36833_r = nothing
                if (((t36830_scrut) isa PCons) && (((getfield((t36830_scrut), :head)) isa Application) && (((getfield((getfield((t36830_scrut), :head)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t36830_scrut), :head)), :fn)), :name)), "~")))))
                    l36833_r = getfield((getfield((t36830_scrut), :head)), :arg)
                    t36834_ar = INST(PCons((l36833_r, l36820_p), NIL), l36823_pth_neg)
                    l36835_th_ = t6468_g(t36834_ar, t36828_a)
                    t36836_ar = hyp(l36835_th_)
                    t36831_m = (((t36827_cell[]))(l36835_th_))(t36836_ar)
                    t36832_md = true
                end
            end
            if !t36832_md
                l36837_r = nothing
                if (((t36830_scrut) isa PCons) && (((getfield((t36830_scrut), :head)) isa Application) && ((((getfield((getfield((t36830_scrut), :head)), :fn)) isa Application) && ((((getfield((getfield((getfield((t36830_scrut), :head)), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t36830_scrut), :head)), :fn)), :fn)), :name)), "="))) && (((getfield((getfield((getfield((t36830_scrut), :head)), :fn)), :arg)) isa Application) && (((getfield((getfield((getfield((getfield((t36830_scrut), :head)), :fn)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((getfield((t36830_scrut), :head)), :fn)), :arg)), :fn)), :name)), "~")))))) && (((getfield((getfield((t36830_scrut), :head)), :arg)) isa Constant) && (ml_equal((getfield((getfield((getfield((t36830_scrut), :head)), :arg)), :name)), "F"))))))
                    l36837_r = getfield((getfield((getfield((getfield((t36830_scrut), :head)), :fn)), :arg)), :arg)
                    t36838_ar = INST(PCons((l36837_r, l36820_p), NIL), l36826_pth_pos)
                    l36839_th_ = t6468_g(t36838_ar, t36828_a)
                    t36840_ar = hyp(l36839_th_)
                    t36831_m = (((t36827_cell[]))(l36839_th_))(t36840_ar)
                    t36832_md = true
                end
            end
            if !t36832_md
                l36841_hs_ = nothing
                if ((t36830_scrut) isa PCons)
                    l36841_hs_ = getfield((t36830_scrut), :tail)
                    t36831_m = (((t36827_cell[]))(t36828_a))(l36841_hs_)
                    t36832_md = true
                end
            end
            if !t36832_md
                throw(Match_failure("sat.ml", 59, 4))
            end
    return t36831_m
end
end
    (t36842_a) -> begin
    @nospecialize t36842_a
        t36843_ar = hyp(t36842_a)
    return (((t36827_cell[]))(t36842_a))(t36843_ar)
end
end
# source sat.ml:75:974429
const t36844_g = let
    t36845_cell = MLRef(nothing)
    t36846_cell = MLRef(nothing)
    t36845_cell[] = (t36847_a) -> begin
    @nospecialize t36847_a
        return (t36848_a) -> begin
    @nospecialize t36848_a
            t36849_scrut = t36847_a
            t36850_m = nothing
            t36851_md = false
            if !t36851_md
                l36852_l = nothing
                l36853_r = nothing
                if (((t36849_scrut) isa Application) && (((getfield((t36849_scrut), :fn)) isa Application) && (((getfield((getfield((t36849_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t36849_scrut), :fn)), :fn)), :name)), "\\/")))))
                    l36852_l = getfield((getfield((t36849_scrut), :fn)), :arg)
                    l36853_r = getfield((t36849_scrut), :arg)
                    t36854_ar = (((t36845_cell[]))(l36853_r))(t36848_a)
                    t36850_m = (((t36845_cell[]))(l36852_l))(t36854_ar)
                    t36851_md = true
                end
            end
            if !t36851_md
                l36855_l = nothing
                l36856_r = nothing
                if (((t36849_scrut) isa Application) && (((getfield((t36849_scrut), :fn)) isa Application) && (((getfield((getfield((t36849_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t36849_scrut), :fn)), :fn)), :name)), "==>")))))
                    l36855_l = getfield((getfield((t36849_scrut), :fn)), :arg)
                    l36856_r = getfield((t36849_scrut), :arg)
                    t36857_ar = (((t36845_cell[]))(l36856_r))(t36848_a)
                    t36850_m = (((t36846_cell[]))(l36855_l))(t36857_ar)
                    t36851_md = true
                end
            end
            if !t36851_md
                l36858_l = nothing
                if (((t36849_scrut) isa Application) && (((getfield((t36849_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t36849_scrut), :fn)), :name)), "~"))))
                    l36858_l = getfield((t36849_scrut), :arg)
                    t36850_m = (((t36846_cell[]))(l36858_l))(t36848_a)
                    t36851_md = true
                end
            end
            if !t36851_md
                t36850_m = PCons(t36847_a, t36848_a)
                t36851_md = true
            end
            if !t36851_md
                throw(Match_failure("sat.ml", 77, 4))
            end
    return t36850_m
end
end
    t36846_cell[] = (t36859_a) -> begin
    @nospecialize t36859_a
        return (t36860_a) -> begin
    @nospecialize t36860_a
            t36861_scrut = t36859_a
            t36862_m = nothing
            t36863_md = false
            if !t36863_md
                l36864_l = nothing
                l36865_r = nothing
                if (((t36861_scrut) isa Application) && (((getfield((t36861_scrut), :fn)) isa Application) && (((getfield((getfield((t36861_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t36861_scrut), :fn)), :fn)), :name)), "/\\")))))
                    l36864_l = getfield((getfield((t36861_scrut), :fn)), :arg)
                    l36865_r = getfield((t36861_scrut), :arg)
                    t36866_ar = (((t36846_cell[]))(l36865_r))(t36860_a)
                    t36862_m = (((t36846_cell[]))(l36864_l))(t36866_ar)
                    t36863_md = true
                end
            end
            if !t36863_md
                l36867_l = nothing
                if (((t36861_scrut) isa Application) && (((getfield((t36861_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t36861_scrut), :fn)), :name)), "~"))))
                    l36867_l = getfield((t36861_scrut), :arg)
                    t36862_m = (((t36845_cell[]))(l36867_l))(t36860_a)
                    t36863_md = true
                end
            end
            if !t36863_md
                t36868_c = ((t7168_g))(t36859_a)
                t36862_m = PCons(t36868_c, t36860_a)
                t36863_md = true
            end
            if !t36863_md
                throw(Match_failure("sat.ml", 83, 4))
            end
    return t36862_m
end
end
    (t36869_a) -> begin
    @nospecialize t36869_a
    return (((t36845_cell[]))(t36869_a))(NIL)
end
end
# source sat.ml:89:974843
const t36870_g = let
    l36871_f = t5809_g("F")
    t36872_ar = t5809_g("F \\/ F <=> F")
    l36873_pth_or = ((t14044_g))(t36872_ar)
    t36874_ar = t5809_g("T ==> F <=> F")
    l36875_pth_imp = ((t14044_g))(t36874_ar)
    t36876_ar = t5809_g("T /\\ T <=> T")
    l36877_pth_and = ((t14044_g))(t36876_ar)
    t36878_ar = t5809_g("~T <=> F")
    l36879_pth_nt = ((t14044_g))(t36878_ar)
    t36880_ar = t5809_g("~F <=> T")
    l36881_pth_nf = ((t14044_g))(t36880_ar)
    t36882_cell = MLRef(nothing)
    t36883_cell = MLRef(nothing)
    t36882_cell[] = (t36884_a) -> begin
    @nospecialize t36884_a
        t36885_scrut = t36884_a
        t36886_m = nothing
        t36887_md = false
        if !t36887_md
            l36888_op = nothing
            l36889_l = nothing
            l36890_r = nothing
            if (((t36885_scrut) isa Application) && (((getfield((t36885_scrut), :fn)) isa Application) && (((getfield((getfield((t36885_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t36885_scrut), :fn)), :fn)), :name)), "\\/")))))
                l36888_op = getfield((getfield((t36885_scrut), :fn)), :fn)
                l36889_l = getfield((getfield((t36885_scrut), :fn)), :arg)
                l36890_r = getfield((t36885_scrut), :arg)
                t36891_tp = ((t36882_cell[]))(l36890_r)
                t36892_ar = ((t36882_cell[]))(l36889_l)
                t36893_tp = (((t5853_g))(l36888_op))(t36892_ar)
                t36894_ar = (t36893_tp, t36891_tp)
                t36895_ar = MK_COMB(t36894_ar)
                t36886_m = TRANS(t36895_ar, l36873_pth_or)
                t36887_md = true
            end
        end
        if !t36887_md
            l36896_op = nothing
            l36897_l = nothing
            l36898_r = nothing
            if (((t36885_scrut) isa Application) && (((getfield((t36885_scrut), :fn)) isa Application) && (((getfield((getfield((t36885_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t36885_scrut), :fn)), :fn)), :name)), "==>")))))
                l36896_op = getfield((getfield((t36885_scrut), :fn)), :fn)
                l36897_l = getfield((getfield((t36885_scrut), :fn)), :arg)
                l36898_r = getfield((t36885_scrut), :arg)
                t36899_tp = ((t36882_cell[]))(l36898_r)
                t36900_ar = ((t36883_cell[]))(l36897_l)
                t36901_tp = (((t5853_g))(l36896_op))(t36900_ar)
                t36902_ar = (t36901_tp, t36899_tp)
                t36903_ar = MK_COMB(t36902_ar)
                t36886_m = TRANS(t36903_ar, l36875_pth_imp)
                t36887_md = true
            end
        end
        if !t36887_md
            l36904_op = nothing
            l36905_l = nothing
            if (((t36885_scrut) isa Application) && (((getfield((t36885_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t36885_scrut), :fn)), :name)), "~"))))
                l36904_op = getfield((t36885_scrut), :fn)
                l36905_l = getfield((t36885_scrut), :arg)
                t36906_ar = ((t36883_cell[]))(l36905_l)
                t36907_ar = (((t5853_g))(l36904_op))(t36906_ar)
                t36886_m = TRANS(t36907_ar, l36879_pth_nt)
                t36887_md = true
            end
        end
        if !t36887_md
            t36908_ar = ((t6446_g))((t36884_a, l36871_f))
            t36886_m = ASSUME(t36908_ar)
            t36887_md = true
        end
        if !t36887_md
            throw(Match_failure("sat.ml", 95, 4))
        end
    return t36886_m
end
    t36883_cell[] = (t36909_a) -> begin
    @nospecialize t36909_a
        t36910_scrut = t36909_a
        t36911_m = nothing
        t36912_md = false
        if !t36912_md
            l36913_op = nothing
            l36914_l = nothing
            l36915_r = nothing
            if (((t36910_scrut) isa Application) && (((getfield((t36910_scrut), :fn)) isa Application) && (((getfield((getfield((t36910_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t36910_scrut), :fn)), :fn)), :name)), "/\\")))))
                l36913_op = getfield((getfield((t36910_scrut), :fn)), :fn)
                l36914_l = getfield((getfield((t36910_scrut), :fn)), :arg)
                l36915_r = getfield((t36910_scrut), :arg)
                t36916_tp = ((t36883_cell[]))(l36915_r)
                t36917_ar = ((t36883_cell[]))(l36914_l)
                t36918_tp = (((t5853_g))(l36913_op))(t36917_ar)
                t36919_ar = (t36918_tp, t36916_tp)
                t36920_ar = MK_COMB(t36919_ar)
                t36911_m = TRANS(t36920_ar, l36877_pth_and)
                t36912_md = true
            end
        end
        if !t36912_md
            l36921_op = nothing
            l36922_l = nothing
            if (((t36910_scrut) isa Application) && (((getfield((t36910_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t36910_scrut), :fn)), :name)), "~"))))
                l36921_op = getfield((t36910_scrut), :fn)
                l36922_l = getfield((t36910_scrut), :arg)
                t36923_ar = ((t36882_cell[]))(l36922_l)
                t36924_ar = (((t5853_g))(l36921_op))(t36923_ar)
                t36911_m = TRANS(t36924_ar, l36881_pth_nf)
                t36912_md = true
            end
        end
        if !t36912_md
            t36925_ar = ASSUME(t36909_a)
            t36911_m = ((t6490_g))(t36925_ar)
            t36912_md = true
        end
        if !t36912_md
            throw(Match_failure("sat.ml", 103, 4))
        end
    return t36911_m
end
    t36882_cell[]
end
# source sat.ml:114:975874
const t36926_g = let
    l36927_p = t5809_g("p:bool")
    l36928_q = t5809_g("q:bool")
    l36936_rule = (t36929_a) -> begin
    @nospecialize t36929_a
        t36930_ar = ((t14044_g))(t36929_a)
        l36931_pth = t6678_g(t36930_ar)
    return (t36932_a) -> begin
    @nospecialize t36932_a
            return (t36933_a) -> begin
    @nospecialize t36933_a
                return (t36934_a) -> begin
    @nospecialize t36934_a
                    t36935_ar = INST(PCons((t36932_a, l36927_p), PCons((t36933_a, l36928_q), NIL)), l36931_pth)
    return t6468_g(t36934_a, t36935_ar)
end
end
end
end
    t36937_ar = t5809_g("p /\\ q ==> p")
    l36938_and1 = ((l36936_rule))(t36937_ar)
    t36939_ar = t5809_g("p /\\ q ==> q")
    l36940_and2 = ((l36936_rule))(t36939_ar)
    t36941_ar = t5809_g("~(p \\/ q) ==> ~p")
    l36942_or1 = ((l36936_rule))(t36941_ar)
    t36943_ar = t5809_g("~(p \\/ q) ==> ~q")
    l36944_or2 = ((l36936_rule))(t36943_ar)
    t36945_ar = t5809_g("~(p ==> q) ==> p")
    l36946_imp1 = ((l36936_rule))(t36945_ar)
    t36947_ar = t5809_g("~(p ==> q) ==> ~q")
    l36948_imp2 = ((l36936_rule))(t36947_ar)
    t36949_ar = t5809_g("~ ~p ==> p")
    l36950_nn = ((l36936_rule))(t36949_ar)
    t36951_cell = MLRef(nothing)
    t36951_cell[] = (t36952_a) -> begin
    @nospecialize t36952_a
        return (t36953_a) -> begin
    @nospecialize t36953_a
            t36954_scrut = concl(t36952_a)
            t36955_m = nothing
            t36956_md = false
            if !t36956_md
                l36957_a = nothing
                l36958_b = nothing
                if (((t36954_scrut) isa Application) && (((getfield((t36954_scrut), :fn)) isa Application) && (((getfield((getfield((t36954_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t36954_scrut), :fn)), :fn)), :name)), "/\\")))))
                    l36957_a = getfield((getfield((t36954_scrut), :fn)), :arg)
                    l36958_b = getfield((t36954_scrut), :arg)
                    t36959_ar = ((((l36940_and2))(l36957_a))(l36958_b))(t36952_a)
                    t36960_ar = (((t36951_cell[]))(t36959_ar))(t36953_a)
                    t36961_ar = ((((l36938_and1))(l36957_a))(l36958_b))(t36952_a)
                    t36955_m = (((t36951_cell[]))(t36961_ar))(t36960_ar)
                    t36956_md = true
                end
            end
            if !t36956_md
                l36962_a = nothing
                l36963_b = nothing
                if (((t36954_scrut) isa Application) && ((((getfield((t36954_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t36954_scrut), :fn)), :name)), "~"))) && (((getfield((t36954_scrut), :arg)) isa Application) && (((getfield((getfield((t36954_scrut), :arg)), :fn)) isa Application) && (((getfield((getfield((getfield((t36954_scrut), :arg)), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t36954_scrut), :arg)), :fn)), :fn)), :name)), "\\/")))))))
                    l36962_a = getfield((getfield((getfield((t36954_scrut), :arg)), :fn)), :arg)
                    l36963_b = getfield((getfield((t36954_scrut), :arg)), :arg)
                    t36964_ar = ((((l36944_or2))(l36962_a))(l36963_b))(t36952_a)
                    t36965_ar = (((t36951_cell[]))(t36964_ar))(t36953_a)
                    t36966_ar = ((((l36942_or1))(l36962_a))(l36963_b))(t36952_a)
                    t36955_m = (((t36951_cell[]))(t36966_ar))(t36965_ar)
                    t36956_md = true
                end
            end
            if !t36956_md
                l36967_a = nothing
                l36968_b = nothing
                if (((t36954_scrut) isa Application) && ((((getfield((t36954_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t36954_scrut), :fn)), :name)), "~"))) && (((getfield((t36954_scrut), :arg)) isa Application) && (((getfield((getfield((t36954_scrut), :arg)), :fn)) isa Application) && (((getfield((getfield((getfield((t36954_scrut), :arg)), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t36954_scrut), :arg)), :fn)), :fn)), :name)), "==>")))))))
                    l36967_a = getfield((getfield((getfield((t36954_scrut), :arg)), :fn)), :arg)
                    l36968_b = getfield((getfield((t36954_scrut), :arg)), :arg)
                    t36969_ar = ((((l36948_imp2))(l36967_a))(l36968_b))(t36952_a)
                    t36970_ar = (((t36951_cell[]))(t36969_ar))(t36953_a)
                    t36971_ar = ((((l36946_imp1))(l36967_a))(l36968_b))(t36952_a)
                    t36955_m = (((t36951_cell[]))(t36971_ar))(t36970_ar)
                    t36956_md = true
                end
            end
            if !t36956_md
                l36972_a = nothing
                if (((t36954_scrut) isa Application) && ((((getfield((t36954_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t36954_scrut), :fn)), :name)), "~"))) && (((getfield((t36954_scrut), :arg)) isa Application) && (((getfield((getfield((t36954_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t36954_scrut), :arg)), :fn)), :name)), "~"))))))
                    l36972_a = getfield((getfield((t36954_scrut), :arg)), :arg)
                    t36973_ar = ((((l36950_nn))(l36972_a))(l36972_a))(t36952_a)
                    t36955_m = (((t36951_cell[]))(t36973_ar))(t36953_a)
                    t36956_md = true
                end
            end
            if !t36956_md
                t36955_m = PCons(t36952_a, t36953_a)
                t36956_md = true
            end
            if !t36956_md
                throw(Match_failure("sat.ml", 124, 4))
            end
    return t36955_m
end
end
    (t36974_a) -> begin
    @nospecialize t36974_a
    return (((t36951_cell[]))(t36974_a))(NIL)
end
end
# source sat.ml:149:977806
# source sat.ml:153:977892
# source sat.ml:184:979586
function t36975_g(t36976_a, t36977_a, t36978_a)
    @nospecialize t36976_a
    @nospecialize t36977_a
    @nospecialize t36978_a
    t36979_ar = ml_array_length(t36976_a)
    t36980_ifr = nothing
    if (ml_lt(t36977_a, t36979_ar))
        t36980_ifr = t36976_a
    else
        t36981_ar = ml_imul(2, t36977_a)
        t36982_ar = ml_iadd(t36981_ar, 16)
        l36983_b = ml_array_make(t36982_ar, t36978_a)
        t36984_ar = ml_array_length(t36976_a)
        t36985_disc = ml_array_blit(t36976_a, 0, l36983_b, 0, t36984_ar)
        t36980_ifr = l36983_b
    end
    return t36980_ifr
end
function t36975_g(t36986_a)
    @nospecialize t36986_a
    return (t36987_a) -> begin
    @nospecialize t36987_a
        return (t36988_a) -> begin
    @nospecialize t36988_a
        return t36975_g(t36986_a, t36987_a, t36988_a)
end
end
end
# source sat.ml:189:979726
function t36989_g(t36990_a)
    @nospecialize t36990_a
    return _R201(0, MLArray(Any[]), MLArray(Any[]), MLArray(Any[]), MLArray(Any[]), MLArray(Any[]), MLArray(Any[]), MLArray(Any[]), MLArray(Any[]), 0, 0, MLArray(Any[]), 0, MLArray(Any[]), MLArray(Any[]), 0, MLArray(Any[]), NIL, 0, MLArray(Any[]), MLArray(Any[]), MLArray(Any[]), -1, -1, 0, -1, 0, 0, 100)
end
# source sat.ml:198:980161
function t36991_g(t36992_a, t36993_a)
    @nospecialize t36992_a
    @nospecialize t36993_a
    l36994_v = getfield((t36992_a), :f1)
    t36995_sv = ml_iadd(l36994_v, 1)
    setfield!(t36992_a, :f1, t36995_sv)
    t36996_disc = nothing
    t36997_sv = t36975_g(getfield((t36992_a), :f2), l36994_v, t36993_a)
    setfield!(t36992_a, :f2, t36997_sv)
    t36998_disc = nothing
    t36999_ar = ml_imul(2, l36994_v)
    t37000_ar = ml_iadd(t36999_ar, 1)
    t37001_sv = t36975_g(getfield((t36992_a), :f3), t37000_ar, 0)
    setfield!(t36992_a, :f3, t37001_sv)
    t37002_disc = nothing
    t37003_ar = ml_imul(2, l36994_v)
    t37004_ar = ml_iadd(t37003_ar, 1)
    t37005_sv = t36975_g(getfield((t36992_a), :f17), t37004_ar, NIL)
    setfield!(t36992_a, :f17, t37005_sv)
    t37006_disc = nothing
    t37007_sv = t36975_g(getfield((t36992_a), :f4), l36994_v, 0)
    setfield!(t36992_a, :f4, t37007_sv)
    t37008_disc = nothing
    t37009_sv = t36975_g(getfield((t36992_a), :f5), l36994_v, -1)
    setfield!(t36992_a, :f5, t37009_sv)
    t37010_disc = nothing
    t37011_sv = t36975_g(getfield((t36992_a), :f6), l36994_v, 0)
    setfield!(t36992_a, :f6, t37011_sv)
    t37012_disc = nothing
    t37013_sv = t36975_g(getfield((t36992_a), :f7), l36994_v, 0)
    setfield!(t36992_a, :f7, t37013_sv)
    t37014_disc = nothing
    t37015_sv = t36975_g(getfield((t36992_a), :f8), l36994_v, false)
    setfield!(t36992_a, :f8, t37015_sv)
    t37016_disc = nothing
    t37017_sv = t36975_g(getfield((t36992_a), :f9), l36994_v, 0)
    setfield!(t36992_a, :f9, t37017_sv)
    t37018_disc = nothing
    t37019_ar = ml_iadd(l36994_v, 1)
    t37020_sv = t36975_g(getfield((t36992_a), :f12), t37019_ar, 0)
    setfield!(t36992_a, :f12, t37020_sv)
    t37021_disc = nothing
    t37022_sv = t36975_g(getfield((t36992_a), :f20), l36994_v, -1)
    setfield!(t36992_a, :f20, t37022_sv)
    t37023_disc = nothing
    t37024_sv = t36975_g(getfield((t36992_a), :f21), l36994_v, -1)
    setfield!(t36992_a, :f21, t37024_sv)
    t37025_disc = nothing
    t37026_sv = t36975_g(getfield((t36992_a), :f22), l36994_v, 0)
    setfield!(t36992_a, :f22, t37026_sv)
    t37027_disc = nothing
    t37028_disc = ml_array_set!(getfield((t36992_a), :f2), l36994_v, t36993_a)
    t37029_ar = ml_imul(2, l36994_v)
    t37030_ar = ml_iadd(t37029_ar, 1)
    t37031_disc = ml_array_set!(getfield((t36992_a), :f6), l36994_v, t37030_ar)
    t37032_disc = ml_array_set!(getfield((t36992_a), :f20), l36994_v, -1)
    t37033_disc = ml_array_set!(getfield((t36992_a), :f21), l36994_v, getfield((t36992_a), :f23))
    t37034_ifr = nothing
    if (ml_ge(getfield((t36992_a), :f23), 0))
        t37034_ifr = ml_array_set!(getfield((t36992_a), :f20), getfield((t36992_a), :f23), l36994_v)
    end
    t37035_disc = t37034_ifr
    setfield!(t36992_a, :f23, l36994_v)
    t37036_disc = nothing
    t37037_sv = ml_iadd(getfield((t36992_a), :f25), 1)
    setfield!(t36992_a, :f25, t37037_sv)
    t37038_disc = nothing
    t37039_disc = ml_array_set!(getfield((t36992_a), :f22), l36994_v, getfield((t36992_a), :f25))
    setfield!(t36992_a, :f24, l36994_v)
    t37040_disc = nothing
    return l36994_v
end
function t36991_g(t37041_a)
    @nospecialize t37041_a
    return (t37042_a) -> begin
    @nospecialize t37042_a
        return t36991_g(t37041_a, t37042_a)
end
end
# source sat.ml:220:980952
function t37043_g(t37044_a, t37045_a, t37046_a)
    @nospecialize t37044_a
    @nospecialize t37045_a
    @nospecialize t37046_a
    l37047_i = getfield((t37044_a), :f16)
    t37048_sv = ml_iadd(l37047_i, 1)
    setfield!(t37044_a, :f16, t37048_sv)
    t37049_disc = nothing
    t37050_sv = t36975_g(getfield((t37044_a), :f14), l37047_i, MLArray(Any[]))
    setfield!(t37044_a, :f14, t37050_sv)
    t37051_disc = nothing
    t37052_sv = t36975_g(getfield((t37044_a), :f15), l37047_i, t37046_a)
    setfield!(t37044_a, :f15, t37052_sv)
    t37053_disc = nothing
    t37054_disc = ml_array_set!(getfield((t37044_a), :f14), l37047_i, t37045_a)
    t37055_disc = ml_array_set!(getfield((t37044_a), :f15), l37047_i, t37046_a)
    return l37047_i
end
function t37043_g(t37056_a)
    @nospecialize t37056_a
    return (t37057_a) -> begin
    @nospecialize t37057_a
        return (t37058_a) -> begin
    @nospecialize t37058_a
        return t37043_g(t37056_a, t37057_a, t37058_a)
end
end
end
# source sat.ml:232:981477
function t37059_g(t37060_a, t37061_a, t37062_a)
    @nospecialize t37060_a
    @nospecialize t37061_a
    @nospecialize t37062_a
    l37063_c = ml_array_get(getfield((t37060_a), :f14), t37061_a)
    t37064_ar = ml_array_to_list(l37063_c)
    t37072_c = t450_g((t37065_a) -> begin
    @nospecialize t37065_a
        return (t37066_a) -> begin
    @nospecialize t37066_a
            t37067_ifr = nothing
            if (ml_eq(t37065_a, t37062_a))
                t37067_ifr = t37066_a
            else
                t37068_ar = ml_ilsr(t37065_a, 1)
                t37069_tp = ml_array_get(getfield((t37060_a), :f5), t37068_ar)
                t37070_tp = ml_ilxor(t37065_a, 1)
                t37071_c = (t37070_tp, t37069_tp)
                t37067_ifr = PCons(t37071_c, t37066_a)
            end
    return t37067_ifr
end
end, t37064_ar, NIL)
    return _C200(t37061_a, t37072_c)
end
function t37059_g(t37073_a)
    @nospecialize t37073_a
    return (t37074_a) -> begin
    @nospecialize t37074_a
        return (t37075_a) -> begin
    @nospecialize t37075_a
        return t37059_g(t37073_a, t37074_a, t37075_a)
end
end
end
# source sat.ml:238:981658
function t37076_g(t37077_a, t37078_a, t37079_a)
    @nospecialize t37077_a
    @nospecialize t37078_a
    @nospecialize t37079_a
    l37080_v = ml_ilsr(t37078_a, 1)
    t37081_bl = ml_eq(getfield((t37077_a), :f13), 0)
    t37082_br = false
    if t37081_bl
        t37083_ar = ml_array_get(getfield((t37077_a), :f14), t37079_a)
        t37084_ar = ml_array_length(t37083_ar)
        t37082_br = ml_gt(t37084_ar, 1)
    end
    t37085_ifr = nothing
    if (t37082_br)
        t37086_ar = t37059_g(t37077_a, t37079_a, t37078_a)
        t37085_ifr = t37043_g(t37077_a, MLArray(Any[t37078_a]), t37086_ar)
    else
        t37085_ifr = t37079_a
    end
    l37087_r_ = t37085_ifr
    t37088_disc = ml_array_set!(getfield((t37077_a), :f3), t37078_a, 1)
    t37089_ar = ml_ilxor(t37078_a, 1)
    t37090_disc = ml_array_set!(getfield((t37077_a), :f3), t37089_ar, -1)
    t37091_disc = ml_array_set!(getfield((t37077_a), :f4), l37080_v, getfield((t37077_a), :f13))
    t37092_disc = ml_array_set!(getfield((t37077_a), :f5), l37080_v, l37087_r_)
    t37093_disc = ml_array_set!(getfield((t37077_a), :f6), l37080_v, t37078_a)
    t37094_disc = ml_array_set!(getfield((t37077_a), :f7), l37080_v, getfield((t37077_a), :f10))
    t37095_disc = ml_array_set!(getfield((t37077_a), :f9), getfield((t37077_a), :f10), t37078_a)
    t37096_sv = ml_iadd(getfield((t37077_a), :f10), 1)
    setfield!(t37077_a, :f10, t37096_sv)
    return nothing
end
function t37076_g(t37097_a)
    @nospecialize t37097_a
    return (t37098_a) -> begin
    @nospecialize t37098_a
        return (t37099_a) -> begin
    @nospecialize t37099_a
        return t37076_g(t37097_a, t37098_a, t37099_a)
end
end
end
# source sat.ml:247:982022
function t37100_g(t37101_a, t37102_a)
    @nospecialize t37101_a
    @nospecialize t37102_a
    t37103_ifr = nothing
    if (ml_gt(getfield((t37101_a), :f13), t37102_a))
        l37104_n = ml_array_get(getfield((t37101_a), :f12), t37102_a)
        t37105_lo = ml_isub(getfield((t37101_a), :f10), 1)
        t37106_hi = l37104_n
        for l37107_i = t37105_lo:-1:t37106_hi
            l37108_l = ml_array_get(getfield((t37101_a), :f9), l37107_i)
            l37109_v = ml_ilsr(l37108_l, 1)
            t37110_disc = ml_array_set!(getfield((t37101_a), :f3), l37108_l, 0)
            t37111_ar = ml_ilxor(l37108_l, 1)
            t37112_disc = ml_array_set!(getfield((t37101_a), :f3), t37111_ar, 0)
            t37113_bl = ml_lt(getfield((t37101_a), :f24), 0)
            t37114_br = true
            if !(t37113_bl)
                t37115_ar = ml_array_get(getfield((t37101_a), :f22), getfield((t37101_a), :f24))
                t37116_ar = ml_array_get(getfield((t37101_a), :f22), l37109_v)
                t37114_br = ml_gt(t37116_ar, t37115_ar)
            end
            t37117_ifr = nothing
            if (t37114_br)
                setfield!(t37101_a, :f24, l37109_v)
                t37117_ifr = nothing
            end
            t37118_disc = t37117_ifr
        end
        t37119_disc = nothing
        setfield!(t37101_a, :f10, l37104_n)
        t37120_disc = nothing
        setfield!(t37101_a, :f11, l37104_n)
        t37121_disc = nothing
        setfield!(t37101_a, :f13, t37102_a)
        t37103_ifr = nothing
    end
    return t37103_ifr
end
function t37100_g(t37122_a)
    @nospecialize t37122_a
    return (t37123_a) -> begin
    @nospecialize t37123_a
        return t37100_g(t37122_a, t37123_a)
end
end
# source sat.ml:265:982793
function t37124_g(t37125_a, t37126_a, t37127_a)
    @nospecialize t37125_a
    @nospecialize t37126_a
    @nospecialize t37127_a
    l37128_lits = t918_g(t37126_a)
    t37134_ifr = nothing
    if (t620_g((t37129_a) -> begin
    @nospecialize t37129_a
        t37130_ar = ml_iland(t37129_a, 1)
        t37131_bl = ml_eq(t37130_ar, 0)
        t37132_br = false
        if t37131_bl
            t37133_ar = ml_iadd(t37129_a, 1)
            t37132_br = t764_g(t37133_ar, l37128_lits)
        end
    return t37132_br
end, l37128_lits))
        t37134_ifr = nothing
    else
        t37139_ar = t889_g((t37135_a) -> begin
    @nospecialize t37135_a
            return (t37136_a) -> begin
    @nospecialize t37136_a
                t37137_ar = ml_array_get(getfield((t37125_a), :f3), t37136_a)
                t37138_ar = ml_array_get(getfield((t37125_a), :f3), t37135_a)
    return ml_ge(t37138_ar, t37137_ar)
end
end, l37128_lits)
        l37140_c = ml_array_of_list(t37139_ar)
        l37141_i = t37043_g(t37125_a, l37140_c, t37127_a)
        l37142_n = ml_array_length(l37140_c)
        t37143_ifr = nothing
        if (ml_eq(l37142_n, 0))
            setfield!(t37125_a, :f26, l37141_i)
            t37143_ifr = nothing
        else
            t37144_ar = ml_array_get(l37140_c, 0)
            t37145_ar = ml_array_get(getfield((t37125_a), :f3), t37144_ar)
            t37146_ifr = nothing
            if (ml_eq(t37145_ar, -1))
                t37147_ar = t37059_g(t37125_a, l37141_i, -1)
                t37148_sv = t37043_g(t37125_a, MLArray(Any[]), t37147_ar)
                setfield!(t37125_a, :f26, t37148_sv)
                t37146_ifr = nothing
            else
                t37149_ar = ml_array_get(l37140_c, 0)
                t37150_ar = ml_array_get(getfield((t37125_a), :f3), t37149_ar)
                t37151_ifr = nothing
                if (ml_eq(t37150_ar, 1))
                    t37151_ifr = nothing
                else
                    t37152_bl = ml_eq(l37142_n, 1)
                    t37153_br = true
                    if !(t37152_bl)
                        t37154_ar = ml_array_get(l37140_c, 1)
                        t37155_ar = ml_array_get(getfield((t37125_a), :f3), t37154_ar)
                        t37153_br = ml_eq(t37155_ar, -1)
                    end
                    t37156_ifr = nothing
                    if (t37153_br)
                        t37157_ar = ml_array_get(l37140_c, 0)
                        t37156_ifr = t37076_g(t37125_a, t37157_ar, l37141_i)
                    else
                        t37158_ar = ml_array_get(l37140_c, 0)
                        t37159_c = ml_array_get(getfield((t37125_a), :f17), t37158_ar)
                        t37160_ar = PCons(l37141_i, t37159_c)
                        t37161_ar = ml_array_get(l37140_c, 0)
                        t37162_disc = ml_array_set!(getfield((t37125_a), :f17), t37161_ar, t37160_ar)
                        t37163_ar = ml_array_get(l37140_c, 1)
                        t37164_c = ml_array_get(getfield((t37125_a), :f17), t37163_ar)
                        t37165_ar = PCons(l37141_i, t37164_c)
                        t37166_ar = ml_array_get(l37140_c, 1)
                        t37156_ifr = ml_array_set!(getfield((t37125_a), :f17), t37166_ar, t37165_ar)
                    end
                    t37151_ifr = t37156_ifr
                end
                t37146_ifr = t37151_ifr
            end
            t37143_ifr = t37146_ifr
        end
        t37134_ifr = t37143_ifr
    end
    return t37134_ifr
end
function t37124_g(t37167_a)
    @nospecialize t37167_a
    return (t37168_a) -> begin
    @nospecialize t37168_a
        return (t37169_a) -> begin
    @nospecialize t37169_a
        return t37124_g(t37167_a, t37168_a, t37169_a)
end
end
end
# source sat.ml:285:983645
function t37170_g(t37171_a)
    @nospecialize t37171_a
    l37172_confl = ml_ref(-1)
    while true
        t37173_ar = ml_deref(l37172_confl)
        t37174_bl = ml_lt(t37173_ar, 0)
        t37175_br = false
        if t37174_bl
            t37175_br = ml_lt(getfield((t37171_a), :f11), getfield((t37171_a), :f10))
        end
        if !(t37175_br); break; end
        t37176_ar = ml_array_get(getfield((t37171_a), :f9), getfield((t37171_a), :f11))
        l37177_fl = ml_ilxor(t37176_ar, 1)
        t37178_sv = ml_iadd(getfield((t37171_a), :f11), 1)
        setfield!(t37171_a, :f11, t37178_sv)
        t37179_disc = nothing
        t37180_cell = MLRef(nothing)
        t37180_cell[] = (t37181_a) -> begin
    @nospecialize t37181_a
            t37182_scrut = t37181_a
            t37183_m = nothing
            t37184_md = false
            if !t37184_md
                if ((t37182_scrut) isa PNil)
                    t37183_m = nothing
                    t37184_md = true
                end
            end
            if !t37184_md
                l37186_i = nothing
                l37185_rest = nothing
                if ((t37182_scrut) isa PCons)
                    l37186_i = getfield((t37182_scrut), :head)
                    l37185_rest = getfield((t37182_scrut), :tail)
                    l37187_c = ml_array_get(getfield((t37171_a), :f14), l37186_i)
                    t37188_ar = ml_array_get(l37187_c, 0)
                    t37189_ifr = nothing
                    if (ml_eq(t37188_ar, l37177_fl))
                        t37190_ar = ml_array_get(l37187_c, 1)
                        t37191_disc = ml_array_set!(l37187_c, 0, t37190_ar)
                        t37189_ifr = ml_array_set!(l37187_c, 1, l37177_fl)
                    end
                    t37192_disc = t37189_ifr
                    t37193_ar = ml_array_get(l37187_c, 0)
                    t37194_ar = ml_array_get(getfield((t37171_a), :f3), t37193_ar)
                    t37195_ifr = nothing
                    if (ml_eq(t37194_ar, 1))
                        t37196_c = ml_array_get(getfield((t37171_a), :f17), l37177_fl)
                        t37197_ar = PCons(l37186_i, t37196_c)
                        t37198_disc = ml_array_set!(getfield((t37171_a), :f17), l37177_fl, t37197_ar)
                        t37195_ifr = ((t37180_cell[]))(l37185_rest)
                    else
                        l37199_n = ml_array_length(l37187_c)
                        l37200_k = ml_ref(2)
                        while true
                            t37201_ar = ml_deref(l37200_k)
                            t37202_bl = ml_lt(t37201_ar, l37199_n)
                            t37203_br = false
                            if t37202_bl
                                t37204_ar = ml_deref(l37200_k)
                                t37205_ar = ml_array_get(l37187_c, t37204_ar)
                                t37206_ar = ml_array_get(getfield((t37171_a), :f3), t37205_ar)
                                t37203_br = ml_eq(t37206_ar, -1)
                            end
                            if !(t37203_br); break; end
                            t37207_disc = ml_incr(l37200_k)
                        end
                        t37208_disc = nothing
                        t37209_ar = ml_deref(l37200_k)
                        t37210_ifr = nothing
                        if (ml_lt(t37209_ar, l37199_n))
                            t37211_ar = ml_deref(l37200_k)
                            t37212_ar = ml_array_get(l37187_c, t37211_ar)
                            t37213_disc = ml_array_set!(l37187_c, 1, t37212_ar)
                            t37214_ar = ml_deref(l37200_k)
                            t37215_disc = ml_array_set!(l37187_c, t37214_ar, l37177_fl)
                            t37216_ar = ml_array_get(l37187_c, 1)
                            t37217_c = ml_array_get(getfield((t37171_a), :f17), t37216_ar)
                            t37218_ar = PCons(l37186_i, t37217_c)
                            t37219_ar = ml_array_get(l37187_c, 1)
                            t37220_disc = ml_array_set!(getfield((t37171_a), :f17), t37219_ar, t37218_ar)
                            t37210_ifr = ((t37180_cell[]))(l37185_rest)
                        else
                            t37221_ar = ml_array_get(l37187_c, 0)
                            t37222_ar = ml_array_get(getfield((t37171_a), :f3), t37221_ar)
                            t37223_ifr = nothing
                            if (ml_eq(t37222_ar, -1))
                                t37224_disc = ml_assign!(l37172_confl, l37186_i)
                                t37225_ar = ml_array_get(getfield((t37171_a), :f17), l37177_fl)
                                t37226_ar = ml_list_rev_append(t37181_a, t37225_ar)
                                t37223_ifr = ml_array_set!(getfield((t37171_a), :f17), l37177_fl, t37226_ar)
                            else
                                t37227_c = ml_array_get(getfield((t37171_a), :f17), l37177_fl)
                                t37228_ar = PCons(l37186_i, t37227_c)
                                t37229_disc = ml_array_set!(getfield((t37171_a), :f17), l37177_fl, t37228_ar)
                                t37230_ar = ml_array_get(l37187_c, 0)
                                t37231_disc = t37076_g(t37171_a, t37230_ar, l37186_i)
                                t37223_ifr = ((t37180_cell[]))(l37185_rest)
                            end
                            t37210_ifr = t37223_ifr
                        end
                        t37195_ifr = t37210_ifr
                    end
                    t37183_m = t37195_ifr
                    t37184_md = true
                end
            end
            if !t37184_md
                throw(Match_failure("sat.ml", 291, 6))
            end
    return t37183_m
end
        l37232_ws = ml_array_get(getfield((t37171_a), :f17), l37177_fl)
        t37233_disc = ml_array_set!(getfield((t37171_a), :f17), l37177_fl, NIL)
        t37234_disc = ((t37180_cell[]))(l37232_ws)
    end
    t37235_disc = nothing
    return ml_deref(l37172_confl)
end
# source sat.ml:320:984949
function t37236_g(t37237_a, t37238_a)
    @nospecialize t37237_a
    @nospecialize t37238_a
    t37239_ifr = nothing
    if (ml_neq(getfield((t37237_a), :f23), t37238_a))
        l37240_p = ml_array_get(getfield((t37237_a), :f20), t37238_a)
        l37241_n = ml_array_get(getfield((t37237_a), :f21), t37238_a)
        t37242_disc = ml_array_set!(getfield((t37237_a), :f21), l37240_p, l37241_n)
        t37243_ifr = nothing
        if (ml_ge(l37241_n, 0))
            t37243_ifr = ml_array_set!(getfield((t37237_a), :f20), l37241_n, l37240_p)
        end
        t37244_disc = t37243_ifr
        t37245_disc = ml_array_set!(getfield((t37237_a), :f20), t37238_a, -1)
        t37246_disc = ml_array_set!(getfield((t37237_a), :f21), t37238_a, getfield((t37237_a), :f23))
        t37247_disc = ml_array_set!(getfield((t37237_a), :f20), getfield((t37237_a), :f23), t37238_a)
        setfield!(t37237_a, :f23, t37238_a)
        t37239_ifr = nothing
    end
    t37248_disc = t37239_ifr
    t37249_sv = ml_iadd(getfield((t37237_a), :f25), 1)
    setfield!(t37237_a, :f25, t37249_sv)
    t37250_disc = nothing
    t37251_disc = ml_array_set!(getfield((t37237_a), :f22), t37238_a, getfield((t37237_a), :f25))
    t37252_ar = ml_imul(2, t37238_a)
    t37253_ar = ml_array_get(getfield((t37237_a), :f3), t37252_ar)
    t37254_ifr = nothing
    if (ml_eq(t37253_ar, 0))
        setfield!(t37237_a, :f24, t37238_a)
        t37254_ifr = nothing
    end
    return t37254_ifr
end
function t37236_g(t37255_a)
    @nospecialize t37255_a
    return (t37256_a) -> begin
    @nospecialize t37256_a
        return t37236_g(t37255_a, t37256_a)
end
end
# source sat.ml:341:986090
function t37257_g(t37258_a, t37259_a)
    @nospecialize t37258_a
    @nospecialize t37259_a
    l37260_learnt = ml_ref(NIL)
    l37261_chain = ml_ref(NIL)
    l37262_units = ml_ref(NIL)
    l37263_marked = ml_ref(NIL)
    l37264_count = ml_ref(0)
    l37289_visit = (t37265_a) -> begin
    @nospecialize t37265_a
        return (t37266_a) -> begin
    @nospecialize t37266_a
            t37267_ar = ml_array_get(getfield((t37258_a), :f14), t37265_a)
    return ml_array_iter((t37268_a) -> begin
    @nospecialize t37268_a
                l37269_v = ml_ilsr(t37268_a, 1)
                t37270_bl = ml_neq(t37268_a, t37266_a)
                t37271_br = false
                if t37270_bl
                    t37272_ar = ml_array_get(getfield((t37258_a), :f8), l37269_v)
                    t37271_br = ml_not(t37272_ar)
                end
                t37273_ifr = nothing
                if (t37271_br)
                    t37274_disc = ml_array_set!(getfield((t37258_a), :f8), l37269_v, true)
                    t37275_c = ml_deref(l37263_marked)
                    t37276_ar = PCons(l37269_v, t37275_c)
                    t37277_disc = ml_assign!(l37263_marked, t37276_ar)
                    t37278_ar = ml_array_get(getfield((t37258_a), :f4), l37269_v)
                    t37279_ifr = nothing
                    if (ml_eq(t37278_ar, 0))
                        t37280_c = ml_deref(l37262_units)
                        t37281_tp = ml_array_get(getfield((t37258_a), :f5), l37269_v)
                        t37282_tp = ml_ilxor(t37268_a, 1)
                        t37283_c = (t37282_tp, t37281_tp)
                        t37284_ar = PCons(t37283_c, t37280_c)
                        t37279_ifr = ml_assign!(l37262_units, t37284_ar)
                    else
                        t37285_ar = ml_array_get(getfield((t37258_a), :f4), l37269_v)
                        t37286_ifr = nothing
                        if (ml_eq(t37285_ar, getfield((t37258_a), :f13)))
                            t37286_ifr = ml_incr(l37264_count)
                        else
                            t37287_c = ml_deref(l37260_learnt)
                            t37288_ar = PCons(t37268_a, t37287_c)
                            t37286_ifr = ml_assign!(l37260_learnt, t37288_ar)
                        end
                        t37279_ifr = t37286_ifr
                    end
                    t37273_ifr = t37279_ifr
                end
    return t37273_ifr
end, t37267_ar)
end
end
    t37290_disc = (((l37289_visit))(t37259_a))(-1)
    t37291_ar = ml_isub(getfield((t37258_a), :f10), 1)
    l37292_i = ml_ref(t37291_ar)
    l37293_uip = ml_ref(-1)
    while true
        t37294_ar = ml_deref(l37293_uip)
        if !(ml_lt(t37294_ar, 0)); break; end
        while true
            t37295_ar = ml_deref(l37292_i)
            t37296_ar = ml_array_get(getfield((t37258_a), :f9), t37295_ar)
            t37297_ar = ml_ilsr(t37296_ar, 1)
            t37298_ar = ml_array_get(getfield((t37258_a), :f8), t37297_ar)
            if !(ml_not(t37298_ar)); break; end
            t37299_disc = ml_decr(l37292_i)
        end
        t37300_disc = nothing
        t37301_ar = ml_deref(l37292_i)
        l37302_p = ml_array_get(getfield((t37258_a), :f9), t37301_ar)
        t37303_disc = ml_decr(l37292_i)
        t37304_disc = ml_decr(l37264_count)
        t37305_ar = ml_deref(l37264_count)
        t37306_ifr = nothing
        if (ml_eq(t37305_ar, 0))
            t37306_ifr = ml_assign!(l37293_uip, l37302_p)
        else
            t37307_ar = ml_ilsr(l37302_p, 1)
            l37308_r = ml_array_get(getfield((t37258_a), :f5), t37307_ar)
            t37309_c = ml_deref(l37261_chain)
            t37310_ar = PCons((l37302_p, l37308_r), t37309_c)
            t37311_disc = ml_assign!(l37261_chain, t37310_ar)
            t37306_ifr = (((l37289_visit))(l37308_r))(l37302_p)
        end
        t37312_disc = t37306_ifr
    end
    t37313_disc = nothing
    l37335_redundant = (t37314_a) -> begin
    @nospecialize t37314_a
        t37315_ar = ml_ilsr(t37314_a, 1)
        l37316_r = ml_array_get(getfield((t37258_a), :f5), t37315_ar)
        t37317_bl = ml_ge(l37316_r, 0)
        t37318_br = false
        if t37317_bl
            t37319_ar = ml_array_get(getfield((t37258_a), :f14), l37316_r)
            t37326_bl = ml_array_for_all((t37320_a) -> begin
    @nospecialize t37320_a
                t37321_ar = ml_ilsr(t37320_a, 1)
                t37322_bl = ml_array_get(getfield((t37258_a), :f8), t37321_ar)
                t37323_br = true
                if !(t37322_bl)
                    t37324_ar = ml_ilsr(t37320_a, 1)
                    t37325_ar = ml_array_get(getfield((t37258_a), :f4), t37324_ar)
                    t37323_br = ml_eq(t37325_ar, 0)
                end
    return t37323_br
end, t37319_ar)
            t37327_br = false
            if t37326_bl
                t37328_c = ml_deref(l37261_chain)
                t37329_tp = ml_ilxor(t37314_a, 1)
                t37330_c = (t37329_tp, l37316_r)
                t37331_ar = PCons(t37330_c, t37328_c)
                t37332_disc = ml_assign!(l37261_chain, t37331_ar)
                t37333_ar = ml_ilxor(t37314_a, 1)
                t37334_disc = (((l37289_visit))(l37316_r))(t37333_ar)
                t37327_br = true
            end
            t37318_br = t37327_br
        end
    return t37318_br
end
    t37336_ar = ml_deref(l37260_learnt)
    t37343_ar = t889_g((t37337_a) -> begin
    @nospecialize t37337_a
        return (t37338_a) -> begin
    @nospecialize t37338_a
            t37339_ar = ml_ilsr(t37338_a, 1)
            t37340_ar = ml_array_get(getfield((t37258_a), :f7), t37339_ar)
            t37341_ar = ml_ilsr(t37337_a, 1)
            t37342_ar = ml_array_get(getfield((t37258_a), :f7), t37341_ar)
    return ml_ge(t37342_ar, t37340_ar)
end
end, t37336_ar)
    l37347_rest = t463_g((t37344_a) -> begin
    @nospecialize t37344_a
        return (t37345_a) -> begin
    @nospecialize t37345_a
            t37346_ifr = nothing
            if (((l37335_redundant))(t37344_a))
                t37346_ifr = t37345_a
            else
                t37346_ifr = PCons(t37344_a, t37345_a)
            end
    return t37346_ifr
end
end, t37343_ar, NIL)
    l37348_rest = ((t374_g))(l37347_rest)
    t37349_ar = ml_deref(l37263_marked)
    t37352_ar = t640_g((t37350_a) -> begin
    @nospecialize t37350_a
        t37351_ar = ml_array_get(getfield((t37258_a), :f4), t37350_a)
    return ml_gt(t37351_ar, 0)
end, t37349_ar)
    t37357_ar = t889_g((t37353_a) -> begin
    @nospecialize t37353_a
        return (t37354_a) -> begin
    @nospecialize t37354_a
            t37355_ar = ml_array_get(getfield((t37258_a), :f22), t37354_a)
            t37356_ar = ml_array_get(getfield((t37258_a), :f22), t37353_a)
    return ml_le(t37356_ar, t37355_ar)
end
end, t37352_ar)
    t37358_ar = ((t37236_g))(t37258_a)
    t37359_disc = ml_list_iter(t37358_ar, t37357_ar)
    t37360_ar = ml_deref(l37263_marked)
    t37362_disc = ml_list_iter((t37361_a) -> begin
    @nospecialize t37361_a
    return ml_array_set!(getfield((t37258_a), :f8), t37361_a, false)
end, t37360_ar)
    t37363_ar = ml_deref(l37293_uip)
    t37364_c = ml_ilxor(t37363_ar, 1)
    t37365_ar = PCons(t37364_c, l37348_rest)
    l37366_c = ml_array_of_list(t37365_ar)
    t37367_ar = ml_deref(l37262_units)
    t37368_ar = ml_deref(l37261_chain)
    t37369_c = ml_list_rev_append(t37368_ar, t37367_ar)
    t37370_ar = _C200(t37259_a, t37369_c)
    l37371_k = t37043_g(t37258_a, l37366_c, t37370_ar)
    t37372_ar = ml_array_length(l37366_c)
    t37373_ifr = nothing
    if (ml_gt(t37372_ar, 2))
        t37374_ar = ml_array_to_list(l37366_c)
        t37377_ar = (((t339_g))((t37375_a) -> begin
    @nospecialize t37375_a
            t37376_ar = ml_ilsr(t37375_a, 1)
    return ml_array_get(getfield((t37258_a), :f4), t37376_ar)
end))(t37374_ar)
        l37378_levels = t918_g(t37377_ar)
        t37379_tp = ((t632_g))(l37378_levels)
        t37380_c = (t37379_tp, l37371_k)
        t37381_sv = PCons(t37380_c, getfield((t37258_a), :f18))
        setfield!(t37258_a, :f18, t37381_sv)
        t37382_disc = nothing
        t37383_sv = ml_iadd(getfield((t37258_a), :f19), 1)
        setfield!(t37258_a, :f19, t37383_sv)
        t37373_ifr = nothing
    end
    t37384_disc = t37373_ifr
    t37385_ifr = nothing
    if (ml_eq(l37348_rest, NIL))
        t37385_ifr = 0
    else
        t37386_ar = t325_g(l37348_rest)
        t37387_ar = ml_ilsr(t37386_ar, 1)
        t37385_ifr = ml_array_get(getfield((t37258_a), :f4), t37387_ar)
    end
    t37388_ar = t37385_ifr
    t37389_disc = t37100_g(t37258_a, t37388_ar)
    t37390_ifr = nothing
    if (ml_neq(l37348_rest, NIL))
        t37391_ar = ml_array_get(l37366_c, 0)
        t37392_c = ml_array_get(getfield((t37258_a), :f17), t37391_ar)
        t37393_ar = PCons(l37371_k, t37392_c)
        t37394_ar = ml_array_get(l37366_c, 0)
        t37395_disc = ml_array_set!(getfield((t37258_a), :f17), t37394_ar, t37393_ar)
        t37396_ar = ml_array_get(l37366_c, 1)
        t37397_c = ml_array_get(getfield((t37258_a), :f17), t37396_ar)
        t37398_ar = PCons(l37371_k, t37397_c)
        t37399_ar = ml_array_get(l37366_c, 1)
        t37390_ifr = ml_array_set!(getfield((t37258_a), :f17), t37399_ar, t37398_ar)
    end
    t37400_disc = t37390_ifr
    t37401_ar = ml_array_get(l37366_c, 0)
    return t37076_g(t37258_a, t37401_ar, l37371_k)
end
function t37257_g(t37402_a)
    @nospecialize t37402_a
    return (t37403_a) -> begin
    @nospecialize t37403_a
        return t37257_g(t37402_a, t37403_a)
end
end
# source sat.ml:395:988508
function t37404_g(t37405_a)
    @nospecialize t37405_a
    l37410_l = t889_g((t37406_a) -> begin
    @nospecialize t37406_a
        l37407_m = getfield((t37406_a), 1)
        return (t37408_a) -> begin
    @nospecialize t37408_a
            l37409_m_ = getfield((t37408_a), 1)
    return ml_le(l37407_m, l37409_m_)
end
end, getfield((t37405_a), :f18))
    t37411_ar = ((t632_g))(l37410_l)
    t37412_ar = ml_idiv(t37411_ar, 2)
    t37413_lv = t724_g(t37412_ar, l37410_l)
    l37414_keep = getfield((t37413_lv), 1)
    l37415_drop = getfield((t37413_lv), 2)
    l37416_dropped = ml_hashtbl_create(1000)
    t37419_disc = ml_list_iter((t37417_a) -> begin
    @nospecialize t37417_a
        l37418_k = getfield((t37417_a), 2)
    return ml_hashtbl_add(l37416_dropped, l37418_k, nothing)
end, l37415_drop)
    t37420_lo = 0
    t37421_ar = ml_imul(2, getfield((t37405_a), :f1))
    t37422_hi = ml_isub(t37421_ar, 1)
    for l37423_l = t37420_lo:t37422_hi
        t37424_ar = ml_array_get(getfield((t37405_a), :f17), l37423_l)
        t37427_ar = t640_g((t37425_a) -> begin
    @nospecialize t37425_a
            t37426_ar = ml_hashtbl_mem(l37416_dropped, t37425_a)
    return ml_not(t37426_ar)
end, t37424_ar)
        t37428_disc = ml_array_set!(getfield((t37405_a), :f17), l37423_l, t37427_ar)
    end
    t37429_disc = nothing
    setfield!(t37405_a, :f18, l37414_keep)
    t37430_disc = nothing
    t37431_sv = ((t632_g))(l37414_keep)
    setfield!(t37405_a, :f19, t37431_sv)
    return nothing
end
# source sat.ml:415:989550
function t37432_g(t37433_a, t37434_a)
    @nospecialize t37433_a
    @nospecialize t37434_a
    t37435_ar = ml_idiv(getfield((t37433_a), :f16), 3)
    t37436_ar = ml_iadd(1000, t37435_ar)
    l37437_limit = ml_ref(t37436_ar)
    t37438_cell = MLRef(nothing)
    t37438_cell[] = (t37439_a) -> begin
    @nospecialize t37439_a
        t37440_ifr = nothing
        if (ml_ge(getfield((t37433_a), :f26), 0))
            t37440_ifr = getfield((t37433_a), :f26)
        else
            l37441_confl = t37170_g(t37433_a)
            t37442_ifr = nothing
            if (ml_ge(l37441_confl, 0))
                t37443_ifr = nothing
                if (ml_eq(getfield((t37433_a), :f13), 0))
                    t37444_ar = t37059_g(t37433_a, l37441_confl, -1)
                    t37443_ifr = t37043_g(t37433_a, MLArray(Any[]), t37444_ar)
                else
                    t37445_disc = t37257_g(t37433_a, l37441_confl)
                    t37446_sv = ml_iadd(getfield((t37433_a), :f27), 1)
                    setfield!(t37433_a, :f27, t37446_sv)
                    t37447_disc = nothing
                    t37448_ar = ml_deref(t36802_g)
                    t37449_ifr = nothing
                    if (ml_gt(getfield((t37433_a), :f27), t37448_ar))
                        t37449_ifr = ml_failwith("too many conflicts")
                    else
                        t37450_ifr = nothing
                        if (ml_ge(getfield((t37433_a), :f27), getfield((t37433_a), :f29)))
                            t37451_ar = ml_idiv(getfield((t37433_a), :f27), 2)
                            t37452_ar = ml_iadd(getfield((t37433_a), :f27), 100)
                            t37453_sv = ml_iadd(t37452_ar, t37451_ar)
                            setfield!(t37433_a, :f29, t37453_sv)
                            t37454_disc = nothing
                            t37450_ifr = t37100_g(t37433_a, 0)
                        end
                        t37449_ifr = t37450_ifr
                    end
                    t37455_disc = t37449_ifr
                    t37456_ar = ml_deref(l37437_limit)
                    t37457_ifr = nothing
                    if (ml_gt(getfield((t37433_a), :f19), t37456_ar))
                        t37458_disc = t37100_g(t37433_a, 0)
                        t37459_disc = t37404_g(t37433_a)
                        t37460_ar = ml_deref(l37437_limit)
                        t37461_ar = ml_iadd(t37460_ar, 500)
                        t37457_ifr = ml_assign!(l37437_limit, t37461_ar)
                    end
                    t37462_disc = t37457_ifr
                    t37443_ifr = ((t37438_cell[]))(nothing)
                end
                t37442_ifr = t37443_ifr
            else
                while true
                    t37463_bl = ml_ge(getfield((t37433_a), :f24), 0)
                    t37464_br = false
                    if t37463_bl
                        t37465_ar = ml_imul(2, getfield((t37433_a), :f24))
                        t37466_ar = ml_array_get(getfield((t37433_a), :f3), t37465_ar)
                        t37464_br = ml_neq(t37466_ar, 0)
                    end
                    if !(t37464_br); break; end
                    t37467_sv = ml_array_get(getfield((t37433_a), :f21), getfield((t37433_a), :f24))
                    setfield!(t37433_a, :f24, t37467_sv)
                    t37468_disc = nothing
                end
                t37469_disc = nothing
                t37470_ifr = nothing
                if (ml_ge(getfield((t37433_a), :f24), 0))
                    t37471_disc = ml_array_set!(getfield((t37433_a), :f12), getfield((t37433_a), :f13), getfield((t37433_a), :f10))
                    t37472_sv = ml_iadd(getfield((t37433_a), :f13), 1)
                    setfield!(t37433_a, :f13, t37472_sv)
                    t37473_disc = nothing
                    t37474_sv = ml_iadd(getfield((t37433_a), :f28), 1)
                    setfield!(t37433_a, :f28, t37474_sv)
                    t37475_disc = nothing
                    t37476_disc = ml_array_set!(getfield((t37433_a), :f5), getfield((t37433_a), :f24), -1)
                    l37477_l = ml_array_get(getfield((t37433_a), :f6), getfield((t37433_a), :f24))
                    l37478_v = ml_ilsr(l37477_l, 1)
                    t37479_disc = ml_array_set!(getfield((t37433_a), :f3), l37477_l, 1)
                    t37480_ar = ml_ilxor(l37477_l, 1)
                    t37481_disc = ml_array_set!(getfield((t37433_a), :f3), t37480_ar, -1)
                    t37482_disc = ml_array_set!(getfield((t37433_a), :f4), l37478_v, getfield((t37433_a), :f13))
                    t37483_disc = ml_array_set!(getfield((t37433_a), :f7), l37478_v, getfield((t37433_a), :f10))
                    t37484_disc = ml_array_set!(getfield((t37433_a), :f9), getfield((t37433_a), :f10), l37477_l)
                    t37485_sv = ml_iadd(getfield((t37433_a), :f10), 1)
                    setfield!(t37433_a, :f10, t37485_sv)
                    t37486_disc = nothing
                    t37470_ifr = ((t37438_cell[]))(nothing)
                else
                    t37487_ifr = nothing
                    if (((t37434_a))(nothing))
                        t37487_ifr = ((t37438_cell[]))(nothing)
                    else
                        t37487_ifr = ml_failwith("satisfiable")
                    end
                    t37470_ifr = t37487_ifr
                end
                t37442_ifr = t37470_ifr
            end
            t37440_ifr = t37442_ifr
        end
    return t37440_ifr
end
    return ((t37438_cell[]))(nothing)
end
function t37432_g(t37488_a)
    @nospecialize t37488_a
    return (t37489_a) -> begin
    @nospecialize t37489_a
        return t37432_g(t37488_a, t37489_a)
end
end
# source sat.ml:455:991185
function t37490_g(t37491_a, t37492_a)
    @nospecialize t37491_a
    @nospecialize t37492_a
    t37493_ar = ml_iadd(t37492_a, 1)
    l37494_need = ml_array_make(t37493_ar, false)
    t37495_cell = MLRef(nothing)
    t37495_cell[] = (t37496_a) -> begin
    @nospecialize t37496_a
        t37497_scrut = t37496_a
        t37498_m = nothing
        t37499_md = false
        if !t37499_md
            if ((t37497_scrut) isa PNil)
                t37498_m = nothing
                t37499_md = true
            end
        end
        if !t37499_md
            l37501_i = nothing
            l37500_rest = nothing
            if ((t37497_scrut) isa PCons)
                l37501_i = getfield((t37497_scrut), :head)
                l37500_rest = getfield((t37497_scrut), :tail)
                t37502_ifr = nothing
                if (ml_array_get(l37494_need, l37501_i))
                    t37502_ifr = ((t37495_cell[]))(l37500_rest)
                else
                    t37503_disc = ml_array_set!(l37494_need, l37501_i, true)
                    t37504_scrut = ml_array_get(getfield((t37491_a), :f15), l37501_i)
                    t37505_m = nothing
                    t37506_md = false
                    if !t37506_md
                        l37507_j = nothing
                        l37508_steps = nothing
                        if ((t37504_scrut) isa _C200)
                            l37507_j = getfield((t37504_scrut), :f1)
                            l37508_steps = getfield((t37504_scrut), :f2)
                            t37509_c = (((t339_g))(ml_snd))(l37508_steps)
                            t37510_ar = PCons(l37507_j, t37509_c)
                            t37511_ar = ml_append_list(t37510_ar, l37500_rest)
                            t37505_m = ((t37495_cell[]))(t37511_ar)
                            t37506_md = true
                        end
                    end
                    if !t37506_md
                        t37505_m = ((t37495_cell[]))(l37500_rest)
                        t37506_md = true
                    end
                    if !t37506_md
                        throw(Match_failure("sat.ml", 463, 10))
                    end
                    t37502_ifr = t37505_m
                end
                t37498_m = t37502_ifr
                t37499_md = true
            end
        end
        if !t37499_md
            throw(Match_failure("sat.ml", 458, 4))
        end
    return t37498_m
end
    t37512_disc = ((t37495_cell[]))(PCons(t37492_a, NIL))
    t37513_ar = ml_iadd(t37492_a, 1)
    l37514_ths = ml_array_make(t37513_ar, t6480_g)
    t37515_lo = 0
    t37516_hi = t37492_a
    for l37517_i = t37515_lo:t37516_hi
        t37518_ifr = nothing
        if (ml_array_get(l37494_need, l37517_i))
            t37519_scrut = ml_array_get(getfield((t37491_a), :f15), l37517_i)
            t37520_m = nothing
            t37521_md = false
            if !t37521_md
                l37522_l = nothing
                if ((t37519_scrut) isa _C199)
                    l37522_l = getfield((t37519_scrut), :f1)
                    t37520_m = ml_force(l37522_l)
                    t37521_md = true
                end
            end
            if !t37521_md
                l37523_j = nothing
                l37524_steps = nothing
                if ((t37519_scrut) isa _C200)
                    l37523_j = getfield((t37519_scrut), :f1)
                    l37524_steps = getfield((t37519_scrut), :f2)
                    t37525_ar = ml_array_get(l37514_ths, l37523_j)
                    t37520_m = t463_g((t37526_a) -> begin
    @nospecialize t37526_a
                        l37527_p = getfield((t37526_a), 1)
                        l37528_d = getfield((t37526_a), 2)
                        return (t37529_a) -> begin
    @nospecialize t37529_a
                            t37530_ar = ml_ilsr(l37527_p, 1)
                            l37531_v = ml_array_get(getfield((t37491_a), :f2), t37530_ar)
                            t37532_ar = ml_iland(l37527_p, 1)
                            t37533_ifr = nothing
                            if (ml_eq(t37532_ar, 0))
                                t37534_ar = ml_array_get(l37514_ths, l37528_d)
                                t37533_ifr = ((((t36803_g))(l37531_v))(t37534_ar))(t37529_a)
                            else
                                t37535_ar = ml_array_get(l37514_ths, l37528_d)
                                t37533_ifr = ((((t36803_g))(l37531_v))(t37529_a))(t37535_ar)
                            end
    return t37533_ifr
end
end, l37524_steps, t37525_ar)
                    t37521_md = true
                end
            end
            if !t37521_md
                throw(Match_failure("sat.ml", 471, 7))
            end
            t37536_ar = t37520_m
            t37518_ifr = ml_array_set!(l37514_ths, l37517_i, t37536_ar)
        end
        t37537_disc = t37518_ifr
    end
    t37538_disc = nothing
    return ml_array_get(l37514_ths, t37492_a)
end
function t37490_g(t37539_a)
    @nospecialize t37539_a
    return (t37540_a) -> begin
    @nospecialize t37540_a
        return t37490_g(t37539_a, t37540_a)
end
end
# source sat.ml:495:992987
const t37541_g = let
    l37542_f = t5809_g("F")
    l37545_dual = (t37543_a) -> begin
    @nospecialize t37543_a
        t37544_ifr = nothing
        if (t2153_g(t37543_a))
            t37544_ifr = rand(t37543_a)
        else
            t37544_ifr = ((t6446_g))((t37543_a, l37542_f))
        end
    return t37544_ifr
end
    l37552_clause = (t37546_a) -> begin
    @nospecialize t37546_a
        t37547_ar = ((t268_g))(t6612_g)
        t37548_ar = (((t301_g))(t37547_ar))(l37545_dual)
        t37549_ar = t450_g(t37548_ar, t37546_a, l37542_f)
        t37550_ar = ((t14044_g))(t37549_ar)
        t37551_tp = t6687_g(t37550_ar)
    return (t37546_a, t37551_tp)
end
    l37562_definition = (t37553_a) -> begin
    @nospecialize t37553_a
        return (t37554_a) -> begin
    @nospecialize t37554_a
            return (t37555_a) -> begin
    @nospecialize t37555_a
                t37556_tp = (((t339_g))(l37552_clause))(t37555_a)
                t37557_tp = (t37553_a, t37554_a, t37556_tp)
                t37558_ar = ((t1829_g))(t37554_a)
                t37559_ar = ml_fst(t37558_ar)
                t37560_ar = dest_const(t37559_ar)
                t37561_tp = ml_fst(t37560_ar)
    return (t37561_tp, t37557_tp)
end
end
end
    t37563_c = t5809_g("~q")
    t37564_c = PCons(t37563_c, NIL)
    t37565_c = t5809_g("~p")
    t37566_c = PCons(t37565_c, t37564_c)
    t37567_c = t5809_g("if r then p:bool else q")
    t37568_c = PCons(t37567_c, t37566_c)
    t37569_c = PCons(t37568_c, NIL)
    t37570_c = t5809_g("q:bool")
    t37571_c = PCons(t37570_c, NIL)
    t37572_c = t5809_g("p:bool")
    t37573_c = PCons(t37572_c, t37571_c)
    t37574_c = t5809_g("~(if r then p:bool else q)")
    t37575_c = PCons(t37574_c, t37573_c)
    t37576_c = PCons(t37575_c, t37569_c)
    t37577_c = t5809_g("~q")
    t37578_c = PCons(t37577_c, NIL)
    t37579_c = t5809_g("r:bool")
    t37580_c = PCons(t37579_c, t37578_c)
    t37581_c = t5809_g("if r then p:bool else q")
    t37582_c = PCons(t37581_c, t37580_c)
    t37583_c = PCons(t37582_c, t37576_c)
    t37584_c = t5809_g("~p")
    t37585_c = PCons(t37584_c, NIL)
    t37586_c = t5809_g("~r")
    t37587_c = PCons(t37586_c, t37585_c)
    t37588_c = t5809_g("if r then p:bool else q")
    t37589_c = PCons(t37588_c, t37587_c)
    t37590_c = PCons(t37589_c, t37583_c)
    t37591_c = t5809_g("q:bool")
    t37592_c = PCons(t37591_c, NIL)
    t37593_c = t5809_g("r:bool")
    t37594_c = PCons(t37593_c, t37592_c)
    t37595_c = t5809_g("~(if r then p:bool else q)")
    t37596_c = PCons(t37595_c, t37594_c)
    t37597_c = PCons(t37596_c, t37590_c)
    t37598_c = t5809_g("p:bool")
    t37599_c = PCons(t37598_c, NIL)
    t37600_c = t5809_g("~r")
    t37601_c = PCons(t37600_c, t37599_c)
    t37602_c = t5809_g("~(if r then p:bool else q)")
    t37603_c = PCons(t37602_c, t37601_c)
    t37604_ar = PCons(t37603_c, t37597_c)
    t37605_ar = t5809_g("if r then p:bool else q")
    t37606_c = ((((l37562_definition))(5))(t37605_ar))(t37604_ar)
    t37607_c = PCons(t37606_c, NIL)
    t37608_c = t5809_g("~q")
    t37609_c = PCons(t37608_c, NIL)
    t37610_c = t5809_g("~p")
    t37611_c = PCons(t37610_c, t37609_c)
    t37612_c = t5809_g("p <=> q")
    t37613_c = PCons(t37612_c, t37611_c)
    t37614_c = PCons(t37613_c, NIL)
    t37615_c = t5809_g("q:bool")
    t37616_c = PCons(t37615_c, NIL)
    t37617_c = t5809_g("p:bool")
    t37618_c = PCons(t37617_c, t37616_c)
    t37619_c = t5809_g("p <=> q")
    t37620_c = PCons(t37619_c, t37618_c)
    t37621_c = PCons(t37620_c, t37614_c)
    t37622_c = t5809_g("~q")
    t37623_c = PCons(t37622_c, NIL)
    t37624_c = t5809_g("p:bool")
    t37625_c = PCons(t37624_c, t37623_c)
    t37626_c = t5809_g("~(p <=> q)")
    t37627_c = PCons(t37626_c, t37625_c)
    t37628_c = PCons(t37627_c, t37621_c)
    t37629_c = t5809_g("q:bool")
    t37630_c = PCons(t37629_c, NIL)
    t37631_c = t5809_g("~p")
    t37632_c = PCons(t37631_c, t37630_c)
    t37633_c = t5809_g("~(p <=> q)")
    t37634_c = PCons(t37633_c, t37632_c)
    t37635_ar = PCons(t37634_c, t37628_c)
    t37636_ar = t5809_g("(p:bool) = q")
    t37637_c = ((((l37562_definition))(4))(t37636_ar))(t37635_ar)
    t37638_c = PCons(t37637_c, t37607_c)
    t37639_c = t5809_g("q:bool")
    t37640_c = PCons(t37639_c, NIL)
    t37641_c = t5809_g("~p")
    t37642_c = PCons(t37641_c, t37640_c)
    t37643_c = t5809_g("~(p ==> q)")
    t37644_c = PCons(t37643_c, t37642_c)
    t37645_c = PCons(t37644_c, NIL)
    t37646_c = t5809_g("~q")
    t37647_c = PCons(t37646_c, NIL)
    t37648_c = t5809_g("p ==> q")
    t37649_c = PCons(t37648_c, t37647_c)
    t37650_c = PCons(t37649_c, t37645_c)
    t37651_c = t5809_g("p:bool")
    t37652_c = PCons(t37651_c, NIL)
    t37653_c = t5809_g("p ==> q")
    t37654_c = PCons(t37653_c, t37652_c)
    t37655_ar = PCons(t37654_c, t37650_c)
    t37656_ar = t5809_g("p ==> q")
    t37657_c = ((((l37562_definition))(3))(t37656_ar))(t37655_ar)
    t37658_c = PCons(t37657_c, t37638_c)
    t37659_c = t5809_g("q:bool")
    t37660_c = PCons(t37659_c, NIL)
    t37661_c = t5809_g("p:bool")
    t37662_c = PCons(t37661_c, t37660_c)
    t37663_c = t5809_g("~(p \\/ q)")
    t37664_c = PCons(t37663_c, t37662_c)
    t37665_c = PCons(t37664_c, NIL)
    t37666_c = t5809_g("~q")
    t37667_c = PCons(t37666_c, NIL)
    t37668_c = t5809_g("p \\/ q")
    t37669_c = PCons(t37668_c, t37667_c)
    t37670_c = PCons(t37669_c, t37665_c)
    t37671_c = t5809_g("~p")
    t37672_c = PCons(t37671_c, NIL)
    t37673_c = t5809_g("p \\/ q")
    t37674_c = PCons(t37673_c, t37672_c)
    t37675_ar = PCons(t37674_c, t37670_c)
    t37676_ar = t5809_g("p \\/ q")
    t37677_c = ((((l37562_definition))(2))(t37676_ar))(t37675_ar)
    t37678_c = PCons(t37677_c, t37658_c)
    t37679_c = t5809_g("~q")
    t37680_c = PCons(t37679_c, NIL)
    t37681_c = t5809_g("~p")
    t37682_c = PCons(t37681_c, t37680_c)
    t37683_c = t5809_g("p /\\ q")
    t37684_c = PCons(t37683_c, t37682_c)
    t37685_c = PCons(t37684_c, NIL)
    t37686_c = t5809_g("q:bool")
    t37687_c = PCons(t37686_c, NIL)
    t37688_c = t5809_g("~(p /\\ q)")
    t37689_c = PCons(t37688_c, t37687_c)
    t37690_c = PCons(t37689_c, t37685_c)
    t37691_c = t5809_g("p:bool")
    t37692_c = PCons(t37691_c, NIL)
    t37693_c = t5809_g("~(p /\\ q)")
    t37694_c = PCons(t37693_c, t37692_c)
    t37695_ar = PCons(t37694_c, t37690_c)
    t37696_ar = t5809_g("p /\\ q")
    t37697_c = ((((l37562_definition))(1))(t37696_ar))(t37695_ar)
    PCons(t37697_c, t37678_c)
end
# source sat.ml:520:994094
const t37698_g = let
    l37699_p = t5809_g("p:bool")
    l37700_q = t5809_g("q:bool")
    l37701_r = t5809_g("r:bool")
    t37702_lazy = ml_lazy(() -> begin
        t37703_ar = t5809_g("(T <=> F) ==> F")
        t37704_ar = ((t14044_g))(t37703_ar)
        return t6678_g(t37704_ar)
    end)
    t37705_c = t37702_lazy
    l37706_tth = _C199(t37705_c)
    t37707_lazy = ml_lazy(() -> begin
        t37708_ar = t5809_g("F")
        return ASSUME(t37708_ar)
    end)
    t37709_c = t37707_lazy
    l37710_fth = _C199(t37709_c)
    (t37711_a) -> begin
    @nospecialize t37711_a
        return (t37712_a) -> begin
    @nospecialize t37712_a
            return (t37713_a) -> begin
    @nospecialize t37713_a
                return (t37714_a) -> begin
    @nospecialize t37714_a
                    l37748_define = (t37715_a) -> begin
    @nospecialize t37715_a
                        return (t37716_a) -> begin
    @nospecialize t37716_a
                            t37717_lv = t816_g(t37715_a, t37541_g)
                            l37718_k = getfield((t37717_lv), 1)
                            l37719_ptm = getfield((t37717_lv), 2)
                            l37720_cls = getfield((t37717_lv), 3)
                            t37721_ar = ((t632_g))(t37716_a)
                            t37722_ar = t724_g(t37721_ar, PCons(l37699_p, PCons(l37700_q, PCons(l37701_r, NIL))))
                            t37723_ar = ml_fst(t37722_ar)
                            l37724_ilist = t842_g(t37716_a, t37723_ar)
                            l37729_ls = (((t339_g))((t37725_a) -> begin
    @nospecialize t37725_a
                                l37726_t = getfield((t37725_a), 1)
                                l37727_x = getfield((t37725_a), 2)
                                t37728_tp = ((t37712_a))(l37726_t)
    return (l37727_x, t37728_tp)
end))(l37724_ilist)
                            l37732_lit_ = (t37730_a) -> begin
    @nospecialize t37730_a
                                t37731_ifr = nothing
                                if (ml_eq(t37730_a, l37719_ptm))
                                    t37731_ifr = ml_imul(2, t37713_a)
                                else
                                    t37731_ifr = t816_g(t37730_a, l37729_ls)
                                end
    return t37731_ifr
end
                            l37737_lit = (t37733_a) -> begin
    @nospecialize t37733_a
                                t37734_ifr = nothing
                                if (t2153_g(t37733_a))
                                    t37735_ar = rand(t37733_a)
                                    t37736_ar = ((l37732_lit_))(t37735_ar)
                                    t37734_ifr = ml_ilxor(t37736_ar, 1)
                                else
                                    t37734_ifr = ((l37732_lit_))(t37733_a)
                                end
    return t37734_ifr
end
                            t37746_disc = ml_list_iter((t37738_a) -> begin
    @nospecialize t37738_a
                                l37739_c = getfield((t37738_a), 1)
                                l37740_th = getfield((t37738_a), 2)
                                t37741_lazy = ml_lazy(() -> begin
                                    t37742_ar = INST(l37724_ilist, l37740_th)
                                    return ((t36819_g))(t37742_ar)
                                end)
                                t37743_c = t37741_lazy
                                t37744_ar = _C199(t37743_c)
                                t37745_ar = (((t339_g))(l37737_lit))(l37739_c)
    return t37124_g(t37711_a, t37745_ar, t37744_ar)
end, l37720_cls)
                            t37747_tp = (((t339_g))(ml_snd))(l37729_ls)
    return (l37718_k, t37747_tp)
end
end
                    t37749_scrut = t37714_a
                    t37750_m = nothing
                    t37751_md = false
                    if !t37751_md
                        l37752_a = nothing
                        l37753_b = nothing
                        if (((t37749_scrut) isa Application) && (((getfield((t37749_scrut), :fn)) isa Application) && (((getfield((getfield((t37749_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :name)), "/\\")))))
                            l37752_a = getfield((getfield((t37749_scrut), :fn)), :arg)
                            l37753_b = getfield((t37749_scrut), :arg)
                            t37750_m = (((l37748_define))("/\\"))(PCons(l37752_a, PCons(l37753_b, NIL)))
                            t37751_md = true
                        end
                    end
                    if !t37751_md
                        l37754_a = nothing
                        l37755_b = nothing
                        if (((t37749_scrut) isa Application) && (((getfield((t37749_scrut), :fn)) isa Application) && (((getfield((getfield((t37749_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :name)), "\\/")))))
                            l37754_a = getfield((getfield((t37749_scrut), :fn)), :arg)
                            l37755_b = getfield((t37749_scrut), :arg)
                            t37750_m = (((l37748_define))("\\/"))(PCons(l37754_a, PCons(l37755_b, NIL)))
                            t37751_md = true
                        end
                    end
                    if !t37751_md
                        l37756_a = nothing
                        l37757_b = nothing
                        if (((t37749_scrut) isa Application) && (((getfield((t37749_scrut), :fn)) isa Application) && (((getfield((getfield((t37749_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :name)), "==>")))))
                            l37756_a = getfield((getfield((t37749_scrut), :fn)), :arg)
                            l37757_b = getfield((t37749_scrut), :arg)
                            t37750_m = (((l37748_define))("==>"))(PCons(l37756_a, PCons(l37757_b, NIL)))
                            t37751_md = true
                        end
                    end
                    if !t37751_md
                        l37758_a = nothing
                        l37759_b = nothing
                        if (((t37749_scrut) isa Application) && (((getfield((t37749_scrut), :fn)) isa Application) && (((getfield((getfield((t37749_scrut), :fn)), :fn)) isa Constant) && ((ml_equal((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :name)), "=")) && (((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :ty)) isa TypeApplication) && ((ml_equal((getfield((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :ty)), :name)), "fun")) && (((ml_tyarg_list((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :ty)))) isa PCons) && ((((getfield((ml_tyarg_list((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :ty)))), :head)) isa TypeApplication) && ((ml_equal((getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :ty)))), :head)), :name)), "bool")) && ((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :ty)))), :head)))) isa PNil))) && (((getfield((ml_tyarg_list((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :ty)))), :tail)) isa PCons) && ((getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :ty)))), :tail)), :tail)) isa PNil))))))))))
                            l37758_a = getfield((getfield((t37749_scrut), :fn)), :arg)
                            l37759_b = getfield((t37749_scrut), :arg)
                            t37750_m = (((l37748_define))("="))(PCons(l37758_a, PCons(l37759_b, NIL)))
                            t37751_md = true
                        end
                    end
                    if !t37751_md
                        l37760_c = nothing
                        l37761_a = nothing
                        l37762_b = nothing
                        if (((t37749_scrut) isa Application) && (((getfield((t37749_scrut), :fn)) isa Application) && (((getfield((getfield((t37749_scrut), :fn)), :fn)) isa Application) && (((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :fn)) isa Constant) && ((ml_equal((getfield((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :fn)), :name)), "COND")) && (((getfield((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :fn)), :ty)) isa TypeApplication) && ((ml_equal((getfield((getfield((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :fn)), :ty)), :name)), "fun")) && (((ml_tyarg_list((getfield((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :fn)), :ty)))) isa PCons) && (((getfield((ml_tyarg_list((getfield((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :fn)), :ty)))), :tail)) isa PCons) && ((((getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :fn)), :ty)))), :tail)), :head)) isa TypeApplication) && ((ml_equal((getfield((getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :fn)), :ty)))), :tail)), :head)), :name)), "fun")) && (((ml_tyarg_list((getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :fn)), :ty)))), :tail)), :head)))) isa PCons) && ((((getfield((ml_tyarg_list((getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :fn)), :ty)))), :tail)), :head)))), :head)) isa TypeApplication) && ((ml_equal((getfield((getfield((ml_tyarg_list((getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :fn)), :ty)))), :tail)), :head)))), :head)), :name)), "bool")) && ((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :fn)), :ty)))), :tail)), :head)))), :head)))) isa PNil))) && (((getfield((ml_tyarg_list((getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :fn)), :ty)))), :tail)), :head)))), :tail)) isa PCons) && ((getfield((getfield((ml_tyarg_list((getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :fn)), :ty)))), :tail)), :head)))), :tail)), :tail)) isa PNil)))))) && ((getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :fn)), :ty)))), :tail)), :tail)) isa PNil)))))))))))
                            l37760_c = getfield((getfield((getfield((t37749_scrut), :fn)), :fn)), :arg)
                            l37761_a = getfield((getfield((t37749_scrut), :fn)), :arg)
                            l37762_b = getfield((t37749_scrut), :arg)
                            t37750_m = (((l37748_define))("COND"))(PCons(l37761_a, PCons(l37762_b, PCons(l37760_c, NIL))))
                            t37751_md = true
                        end
                    end
                    if !t37751_md
                        if (((t37749_scrut) isa Constant) && (ml_equal((getfield((t37749_scrut), :name)), "T")))
                            t37763_c = ml_imul(2, t37713_a)
                            t37764_ar = PCons(t37763_c, NIL)
                            t37765_disc = t37124_g(t37711_a, t37764_ar, l37706_tth)
                            t37750_m = (6, NIL)
                            t37751_md = true
                        end
                    end
                    if !t37751_md
                        if (((t37749_scrut) isa Constant) && (ml_equal((getfield((t37749_scrut), :name)), "F")))
                            t37766_ar = ml_imul(2, t37713_a)
                            t37767_c = ml_iadd(t37766_ar, 1)
                            t37768_ar = PCons(t37767_c, NIL)
                            t37769_disc = t37124_g(t37711_a, t37768_ar, l37710_fth)
                            t37750_m = (6, NIL)
                            t37751_md = true
                        end
                    end
                    if !t37751_md
                        t37750_m = (0, NIL)
                        t37751_md = true
                    end
                    if !t37751_md
                        throw(Match_failure("sat.ml", 535, 4))
                    end
    return t37750_m
end
end
end
end
end
# source sat.ml:556:995906
const t37770_g = let
    t37771_cell = MLRef(nothing)
    t37771_cell[] = (t37772_a) -> begin
    @nospecialize t37772_a
        t37773_scrut = t37772_a
        t37774_m = nothing
        t37775_md = false
        if !t37775_md
            if ((t37773_scrut) isa Abstraction)
                t37774_m = true
                t37775_md = true
            end
        end
        if !t37775_md
            l37776_f = nothing
            l37777_x = nothing
            if ((t37773_scrut) isa Application)
                l37776_f = getfield((t37773_scrut), :fn)
                l37777_x = getfield((t37773_scrut), :arg)
                t37778_bl = ((t37771_cell[]))(l37776_f)
                t37779_br = true
                if !(t37778_bl)
                    t37779_br = ((t37771_cell[]))(l37777_x)
                end
                t37774_m = t37779_br
                t37775_md = true
            end
        end
        if !t37775_md
            t37774_m = false
            t37775_md = true
        end
        if !t37775_md
            throw(Match_failure("sat.ml", 558, 4))
        end
    return t37774_m
end
    t37780_cell = MLRef(nothing)
    t37780_cell[] = (t37781_a) -> begin
    @nospecialize t37781_a
        return (t37782_a) -> begin
    @nospecialize t37782_a
            return (t37783_a) -> begin
    @nospecialize t37783_a
                return (t37784_a) -> begin
    @nospecialize t37784_a
                    t37785_scrut = t37784_a
                    t37786_m = nothing
                    t37787_md = false
                    if !t37787_md
                        if ((t37785_scrut) isa Variable)
                            t37788_tryr = nothing
                            try
                                t37788_tryr = t816_g(t37784_a, t37783_a)
                            catch t37790_exn
                                if !(t37790_exn isa MLException); rethrow(); end
                                t37789_tryd = false
                                if !t37789_tryd
                                    if ((t37790_exn) isa HolError)
                                        t37788_tryr = t37784_a
                                        t37789_tryd = true
                                    end
                                end
                                if !t37789_tryd; rethrow(); end
                            end
                            t37786_m = t37788_tryr
                            t37787_md = true
                        end
                    end
                    if !t37787_md
                        l37791_f = nothing
                        l37792_x = nothing
                        if ((t37785_scrut) isa Application)
                            l37791_f = getfield((t37785_scrut), :fn)
                            l37792_x = getfield((t37785_scrut), :arg)
                            t37793_tp = (((((t37780_cell[]))(t37781_a))(t37782_a))(t37783_a))(l37792_x)
                            t37794_tp = (((((t37780_cell[]))(t37781_a))(t37782_a))(t37783_a))(l37791_f)
                            t37795_ar = (t37794_tp, t37793_tp)
                            t37786_m = mk_comb(t37795_ar)
                            t37787_md = true
                        end
                    end
                    if !t37787_md
                        l37796_v = nothing
                        l37797_b = nothing
                        if ((t37785_scrut) isa Abstraction)
                            l37796_v = getfield((t37785_scrut), :binder)
                            l37797_b = getfield((t37785_scrut), :body)
                            t37798_tp = type_of(l37796_v)
                            t37799_ar = ml_string_of_int(t37782_a)
                            t37800_tp = ml_string_concat("%", t37799_ar)
                            t37801_ar = (t37800_tp, t37798_tp)
                            l37802_v_ = mk_var(t37801_ar)
                            t37803_ifr = nothing
                            if (t764_g(l37802_v_, t37781_a))
                                t37804_ar = ml_iadd(t37782_a, 1)
                                t37803_ifr = (((((t37780_cell[]))(t37781_a))(t37804_ar))(t37783_a))(t37784_a)
                            else
                                t37805_ar = ml_iadd(t37782_a, 1)
                                t37806_tp = (((((t37780_cell[]))(t37781_a))(t37805_ar))(PCons((l37796_v, l37802_v_), t37783_a)))(l37797_b)
                                t37807_ar = (l37802_v_, t37806_tp)
                                t37803_ifr = mk_abs(t37807_ar)
                            end
                            t37786_m = t37803_ifr
                            t37787_md = true
                        end
                    end
                    if !t37787_md
                        t37786_m = t37784_a
                        t37787_md = true
                    end
                    if !t37787_md
                        throw(Match_failure("sat.ml", 563, 4))
                    end
    return t37786_m
end
end
end
end
    (t37808_a) -> begin
    @nospecialize t37808_a
        t37809_ifr = nothing
        if (((t37771_cell[]))(t37808_a))
            t37810_ar = frees(t37808_a)
            t37809_ifr = (((((t37780_cell[]))(t37810_ar))(0))(NIL))(t37808_a)
        else
            t37809_ifr = t37808_a
        end
    return t37809_ifr
end
end
# source sat.ml:583:997212
const t37811_g = let
    t37812_ar = t5809_g("((p <=> F) <=> ~p) /\\ ((F <=> p) <=> ~p) /\\\n  ((p <=> T) <=> p) /\\ ((T <=> p) <=> p) /\\\n  (T /\\ p <=> p) /\\ (p /\\ T <=> p) /\\\n  (F /\\ p <=> F) /\\ (p /\\ F <=> F) /\\\n  (T \\/ p <=> T) /\\ (p \\/ T <=> T) /\\\n  (F \\/ p <=> p) /\\ (p \\/ F <=> p) /\\\n  (T ==> p <=> p) /\\ (p ==> T <=> T) /\\\n  (F ==> p <=> T) /\\ (p ==> F <=> ~p) /\\\n  (~T <=> F) /\\ (~F <=> T) /\\ (~ ~p <=> p)")
    ((t14044_g))(t37812_ar)
end
# source sat.ml:594:997611
const t37813_g = let
    l37814_t = t5809_g("T")
    l37815_f = t5809_g("F")
    l37816_conv = t11246_g(t6264_g, PCons(t37811_g, PCons(t13940_g, NIL)))
    l37858_prove = (t37817_a) -> begin
    @nospecialize t37817_a
        l37818_s = t36989_g(nothing)
        l37819_vars = ml_hashtbl_create(1000)
        t37820_cell = MLRef(nothing)
        t37820_cell[] = (t37821_a) -> begin
    @nospecialize t37821_a
            t37822_scrut = t37821_a
            t37823_m = nothing
            t37824_md = false
            if !t37824_md
                l37825_t = nothing
                if (((t37822_scrut) isa Application) && (((getfield((t37822_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t37822_scrut), :fn)), :name)), "~"))))
                    l37825_t = getfield((t37822_scrut), :arg)
                    t37826_ar = ((t37820_cell[]))(l37825_t)
                    t37823_m = ml_ilxor(t37826_ar, 1)
                    t37824_md = true
                end
            end
            if !t37824_md
                t37827_tryr = nothing
                try
                    t37829_ar = ml_hashtbl_find(l37819_vars, t37821_a)
                    t37827_tryr = ml_imul(2, t37829_ar)
                catch t37830_exn
                    if !(t37830_exn isa MLException); rethrow(); end
                    t37828_tryd = false
                    if !t37828_tryd
                        if ((t37830_exn) isa Not_found)
                            l37831_v = t36991_g(l37818_s, t37821_a)
                            t37832_disc = ml_hashtbl_add(l37819_vars, t37821_a, l37831_v)
                            t37833_ar = (((((t37698_g))(l37818_s))(t37820_cell[]))(l37831_v))(t37821_a)
                            t37834_disc = ml_ignore(t37833_ar)
                            t37827_tryr = ml_imul(2, l37831_v)
                            t37828_tryd = true
                        end
                    end
                    if !t37828_tryd; rethrow(); end
                end
                t37823_m = t37827_tryr
                t37824_md = true
            end
            if !t37824_md
                throw(Match_failure("sat.ml", 601, 6))
            end
    return t37823_m
end
        t37835_ar = ((t7168_g))(t37817_a)
        t37836_ar = ASSUME(t37835_ar)
        t37837_ar = ((t36926_g))(t37836_ar)
        t37848_disc = ml_list_iter((t37838_a) -> begin
    @nospecialize t37838_a
            l37839_c = concl(t37838_a)
            t37840_lazy = ml_lazy(() -> begin
                t37841_ifr = nothing
                if (ml_eq(l37839_c, l37815_f))
                    t37841_ifr = t37838_a
                else
                    t37842_ar = ((t36870_g))(l37839_c)
                    t37841_ifr = EQ_MP(t37842_ar, t37838_a)
                end
                return t37841_ifr
            end)
            t37843_c = t37840_lazy
            t37844_ar = _C199(t37843_c)
            t37845_ifr = nothing
            if (ml_eq(l37839_c, l37815_f))
                t37845_ifr = NIL
            else
                t37846_ar = ((t36844_g))(l37839_c)
                t37845_ifr = (((t339_g))(t37820_cell[]))(t37846_ar)
            end
            t37847_ar = t37845_ifr
    return t37124_g(l37818_s, t37847_ar, t37844_ar)
end, t37837_ar)
        t37849_tryr = nothing
        try
            t37849_tryr = t37432_g(l37818_s, (t37851_a) -> begin
    @nospecialize t37851_a
    return false
end)
        catch t37852_exn
            if !(t37852_exn isa MLException); rethrow(); end
            t37850_tryd = false
            if !t37850_tryd
                l37853_msg = nothing
                if ((t37852_exn) isa HolError)
                    l37853_msg = getfield((t37852_exn), :message)
                    t37854_ifr = nothing
                    if (ml_eq(l37853_msg, "satisfiable"))
                        t37854_ifr = "SAT_RULE: not a tautology"
                    else
                        t37854_ifr = ml_string_concat("SAT_RULE: ", l37853_msg)
                    end
                    t37855_ar = t37854_ifr
                    t37849_tryr = ml_failwith(t37855_ar)
                    t37850_tryd = true
                end
            end
            if !t37850_tryd; rethrow(); end
        end
        l37856_k = t37849_tryr
        t37857_ar = t37490_g(l37818_s, l37856_k)
    return (((t13774_g))(t37817_a))(t37857_ar)
end
    (t37859_a) -> begin
    @nospecialize t37859_a
        l37860_eth = ((l37816_conv))(t37859_a)
        t37861_ar = concl(l37860_eth)
        l37862_tm_ = rand(t37861_ar)
        t37863_ifr = nothing
        if (ml_eq(l37862_tm_, l37814_t))
            t37863_ifr = t6480_g
        else
            t37864_ar = ((t37770_g))(l37862_tm_)
            t37863_ifr = ((l37858_prove))(t37864_ar)
        end
        t37865_ar = t37863_ifr
        t37866_ar = t5870_g(l37860_eth)
    return EQ_MP(t37866_ar, t37865_ar)
end
end
# source sat.ml:628:999044
function t37867_g(t37868_a)
    @nospecialize t37868_a
    l37869_asl = getfield((t37868_a), 1)
    l37870_w = getfield((t37868_a), 2)
    t37871_ar = ((t37813_g))(l37870_w)
    return (((t8859_g))(t37871_ar))((l37869_asl, l37870_w))
end
# source sat.ml:630:999117
const t37872_g = let
    t37873_ar = ((t8710_g))(t9046_g)
    t37874_ar = ((t8574_g))(t37873_ar)
    (((t8548_g))(t37874_ar))(t37867_g)
end
# source sat.ml:632:999204
