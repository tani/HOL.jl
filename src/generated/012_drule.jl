# Generated from HOL Light source `drule.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source drule.ml:17:221807
# source drule.ml:24:222142
function t7304_g(t7305_a)
    Base.Experimental.@force_compile
    @nospecialize t7305_a
    l7306_asl = getfield((t7305_a), 1)
    l7307_c = getfield((t7305_a), 2)
    t7308_ar = ((t374_g))(l7306_asl)
    t7309_ar = ((t268_g))(t6612_g)
    t7310_ar = t450_g(t7309_ar, t7308_ar, l7307_c)
    l7311_ax = new_axiom(t7310_ar)
    t7312_ar = ((t374_g))(l7306_asl)
    return t463_g((t7313_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7313_a
        return (t7314_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7314_a
            t7315_ar = ASSUME(t7313_a)
    return (((t6613_g))(t7314_a))(t7315_ar)
end
end, t7312_ar, l7311_ax)
end
# source drule.ml:32:222522
const t7316_g = let
    l7317_andtm = t5809_g("(/\\)")
    (t7318_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7318_a
        return (t7319_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7319_a
            t7320_tp = (((t5853_g))(l7317_andtm))(t7318_a)
            t7321_ar = (t7320_tp, t7319_a)
    return MK_COMB(t7321_ar)
end
end
end
# source drule.ml:36:222611
const t7322_g = let
    l7323_ortm = t5809_g("(\\/)")
    (t7324_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7324_a
        return (t7325_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7325_a
            t7326_tp = (((t5853_g))(l7323_ortm))(t7324_a)
            t7327_ar = (t7326_tp, t7325_a)
    return MK_COMB(t7327_ar)
end
end
end
# source drule.ml:40:222698
const t7328_g = let
    l7329_atm = mk_const(("!", NIL))
    (t7330_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7330_a
        return (t7331_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7331_a
            t7332_ar = ABS(t7330_a, t7331_a)
            t7333_tp = type_of(t7330_a)
            t7334_c = (t7333_tp, aty)
            t7335_ar = PCons(t7334_c, NIL)
            t7336_ar = inst(t7335_ar, l7329_atm)
    return (((t5853_g))(t7336_ar))(t7332_ar)
end
end
end
# source drule.ml:44:222809
const t7337_g = let
    l7338_atm = mk_const(("?", NIL))
    (t7339_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7339_a
        return (t7340_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7340_a
            t7341_ar = ABS(t7339_a, t7340_a)
            t7342_tp = type_of(t7339_a)
            t7343_c = (t7342_tp, aty)
            t7344_ar = PCons(t7343_c, NIL)
            t7345_ar = inst(t7344_ar, l7338_atm)
    return (((t5853_g))(t7345_ar))(t7341_ar)
end
end
end
# source drule.ml:52:223161
function t7346_g(t7347_a, t7348_a)
    Base.Experimental.@force_compile
    @nospecialize t7347_a
    @nospecialize t7348_a
    t7349_ar = concl(t7348_a)
    t7350_lv = ((t2143_g))(t7349_ar)
    l7351_l = getfield((t7350_lv), 1)
    l7352_r = getfield((t7350_lv), 2)
    l7353_ath = ((t7347_a))(l7351_l)
    t7354_tryr = nothing
    try
        t7356_ar = t6484_g(l7353_ath)
        t7354_tryr = (((t6613_g))(t7348_a))(t7356_ar)
    catch t7357_exn
        if !(t7357_exn isa MLException); rethrow(); end
        t7355_tryd = false
        if !t7355_tryd
            if ((t7357_exn) isa HolError)
                t7354_tryr = (((t6613_g))(t7348_a))(l7353_ath)
                t7355_tryd = true
            end
        end
        if !t7355_tryd; rethrow(); end
    end
    return t7354_tryr
end
function t7346_g(t7358_a)
    Base.Experimental.@force_compile
    @nospecialize t7358_a
    return (t7359_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7359_a
        return t7346_g(t7358_a, t7359_a)
end
end
# source drule.ml:61:223543
function t7360_g(t7361_a)
    Base.Experimental.@force_compile
    @nospecialize t7361_a
    t7362_scrut = t7361_a
    t7363_m = nothing
    t7364_md = false
    if !t7364_md
        if (((t7362_scrut) isa Application) && ((getfield((t7362_scrut), :fn)) isa Abstraction))
            t7363_m = t5839_g(t7361_a)
            t7364_md = true
        end
    end
    if !t7364_md
        if (((t7362_scrut) isa Application) && ((getfield((t7362_scrut), :fn)) isa Application))
            t7365_ar = ((t5966_g))(t7360_g)
            t7363_m = t5919_g(t7365_ar, t5839_g, t7361_a)
            t7364_md = true
        end
    end
    if !t7364_md
        t7363_m = ml_failwith("BETAS_CONV")
        t7364_md = true
    end
    if !t7364_md
        throw(Match_failure("drule.ml", 62, 2))
    end
    return t7363_m
end
# source drule.ml:71:223963
const t7366_g = let
    l7383_betas = (t7367_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7367_a
        return (t7368_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7368_a
            t7375_lv = t431_g(t7367_a, (t7369_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7369_a
                l7370_l = getfield((t7369_a), 1)
                l7371_t = getfield((t7369_a), 2)
                t7372_tp = rator(l7371_t)
                t7373_c = rand(l7371_t)
                t7374_tp = PCons(t7373_c, l7370_l)
    return (t7374_tp, t7372_tp)
end, (NIL, t7368_a))
            l7376_args = getfield((t7375_lv), 1)
            l7377_lam = getfield((t7375_lv), 2)
    return t463_g((t7378_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7378_a
                return (t7379_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7379_a
                    t7380_lv = dest_abs(t7379_a)
                    l7381_v = getfield((t7380_lv), 1)
                    l7382_b = getfield((t7380_lv), 2)
    return vsubst(PCons((t7378_a, l7381_v), NIL), l7382_b)
end
end, l7376_args, l7377_lam)
end
end
    t7384_cell = MLRef(nothing)
    t7384_cell[] = (t7385_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7385_a
        return (t7386_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7386_a
            return (t7387_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7387_a
                t7388_bl = is_var(t7386_a)
                t7389_br = true
                if !(t7388_bl)
                    t7389_br = is_const(t7386_a)
                end
                t7390_ifr = nothing
                if (t7389_br)
                    t7390_ifr = t266_g(nothing)
                else
                    t7391_tryr = nothing
                    try
                        t7393_lv = dest_abs(t7387_a)
                        l7394_bv = getfield((t7393_lv), 1)
                        l7395_bod = getfield((t7393_lv), 2)
                        t7396_ar = t1812_g(t7386_a)
                        t7397_tp = ((((t7384_cell[]))(t7385_a))(t7396_ar))(l7395_bod)
                        t7398_ar = (l7394_bv, t7397_tp)
                        t7391_tryr = mk_abs(t7398_ar)
                    catch t7399_exn
                        if !(t7399_exn isa MLException); rethrow(); end
                        t7392_tryd = false
                        if !t7392_tryd
                            if ((t7399_exn) isa HolError)
                                t7400_lv = ((t1829_g))(t7386_a)
                                l7401_hop = getfield((t7400_lv), 1)
                                l7402_args = getfield((t7400_lv), 2)
                                t7403_tryr = nothing
                                try
                                    l7405_n = t829_g(l7401_hop, t7385_a)
                                    t7406_ar = ((t632_g))(l7402_args)
                                    t7407_ifr = nothing
                                    if (ml_eq(t7406_ar, l7405_n))
                                        t7407_ifr = (((l7383_betas))(l7405_n))(t7387_a)
                                    else
                                        t7407_ifr = t266_g(nothing)
                                    end
                                    t7403_tryr = t7407_ifr
                                catch t7408_exn
                                    if !(t7408_exn isa MLException); rethrow(); end
                                    t7404_tryd = false
                                    if !t7404_tryd
                                        if ((t7408_exn) isa HolError)
                                            t7409_lv = dest_comb(t7386_a)
                                            l7410_lpat = getfield((t7409_lv), 1)
                                            l7411_rpat = getfield((t7409_lv), 2)
                                            t7412_lv = dest_comb(t7387_a)
                                            l7413_ltm = getfield((t7412_lv), 1)
                                            l7414_rtm = getfield((t7412_lv), 2)
                                            t7415_tryr = nothing
                                            try
                                                l7417_lth = ((((t7384_cell[]))(t7385_a))(l7410_lpat))(l7413_ltm)
                                                t7418_tryr = nothing
                                                try
                                                    l7420_rth = ((((t7384_cell[]))(t7385_a))(l7411_rpat))(l7414_rtm)
                                                    t7418_tryr = mk_comb((l7417_lth, l7420_rth))
                                                catch t7421_exn
                                                    if !(t7421_exn isa MLException); rethrow(); end
                                                    t7419_tryd = false
                                                    if !t7419_tryd
                                                        if ((t7421_exn) isa HolError)
                                                            t7418_tryr = mk_comb((l7417_lth, l7414_rtm))
                                                            t7419_tryd = true
                                                        end
                                                    end
                                                    if !t7419_tryd; rethrow(); end
                                                end
                                                t7415_tryr = t7418_tryr
                                            catch t7422_exn
                                                if !(t7422_exn isa MLException); rethrow(); end
                                                t7416_tryd = false
                                                if !t7416_tryd
                                                    if ((t7422_exn) isa HolError)
                                                        l7423_rth = ((((t7384_cell[]))(t7385_a))(l7411_rpat))(l7414_rtm)
                                                        t7415_tryr = mk_comb((l7413_ltm, l7423_rth))
                                                        t7416_tryd = true
                                                    end
                                                end
                                                if !t7416_tryd; rethrow(); end
                                            end
                                            t7403_tryr = t7415_tryr
                                            t7404_tryd = true
                                        end
                                    end
                                    if !t7404_tryd; rethrow(); end
                                end
                                t7391_tryr = t7403_tryr
                                t7392_tryd = true
                            end
                        end
                        if !t7392_tryd; rethrow(); end
                    end
                    t7390_ifr = t7391_tryr
                end
    return t7390_ifr
end
end
end
    (t7424_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7424_a
        l7425_bcs = getfield((t7424_a), 1)
        l7426_tmin = getfield((t7424_a), 2)
        l7427_tyin = getfield((t7424_a), 3)
        return (t7428_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7428_a
            t7429_ifr = nothing
            if (ml_eq(l7427_tyin, NIL))
                t7429_ifr = t7428_a
            else
                t7429_ifr = inst(l7427_tyin, t7428_a)
            end
            l7430_itm = t7429_ifr
            t7431_ifr = nothing
            if (ml_eq(l7426_tmin, NIL))
                t7431_ifr = l7430_itm
            else
                l7432_ttm = vsubst(l7426_tmin, l7430_itm)
                t7433_ifr = nothing
                if (ml_eq(l7425_bcs, NIL))
                    t7433_ifr = l7432_ttm
                else
                    t7434_tryr = nothing
                    try
                        t7434_tryr = ((((t7384_cell[]))(l7425_bcs))(l7430_itm))(l7432_ttm)
                    catch t7436_exn
                        if !(t7436_exn isa MLException); rethrow(); end
                        t7435_tryd = false
                        if !t7435_tryd
                            if ((t7436_exn) isa HolError)
                                t7434_tryr = l7432_ttm
                                t7435_tryd = true
                            end
                        end
                        if !t7435_tryd; rethrow(); end
                    end
                    t7433_ifr = t7434_tryr
                end
                t7431_ifr = t7433_ifr
            end
    return t7431_ifr
end
end
end
# source drule.ml:101:225186
const t7437_g = let
    t7438_cell = MLRef(nothing)
    t7438_cell[] = (t7439_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7439_a
        return (t7440_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7440_a
            t7441_ifr = nothing
            if (ml_eq(t7439_a, 1))
                t7441_ifr = (((t5964_g))(t5839_g))(t7440_a)
            else
                t7442_ar = t5964_g(t5839_g)
                t7443_ar = ml_isub(t7439_a, 1)
                t7444_ar = ((t7438_cell[]))(t7443_ar)
                t7445_ar = ((t5966_g))(t7444_ar)
                t7441_ifr = t5919_g(t7445_ar, t7442_ar, t7440_a)
            end
    return t7441_ifr
end
end
    t7446_cell = MLRef(nothing)
    t7446_cell[] = (t7447_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7447_a
        return (t7448_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7448_a
            return (t7449_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7449_a
                t7450_bl = is_var(t7448_a)
                t7451_br = true
                if !(t7450_bl)
                    t7451_br = is_const(t7448_a)
                end
                t7452_ifr = nothing
                if (t7451_br)
                    t7452_ifr = t266_g(nothing)
                else
                    t7453_tryr = nothing
                    try
                        t7455_lv = dest_abs(t7449_a)
                        l7456_bv = getfield((t7455_lv), 1)
                        l7457_bod = getfield((t7455_lv), 2)
                        t7458_ar = t1812_g(t7448_a)
                        t7459_ar = ((((t7446_cell[]))(t7447_a))(t7458_ar))(l7457_bod)
                        t7453_tryr = ABS(l7456_bv, t7459_ar)
                    catch t7460_exn
                        if !(t7460_exn isa MLException); rethrow(); end
                        t7454_tryd = false
                        if !t7454_tryd
                            if ((t7460_exn) isa HolError)
                                t7461_lv = ((t1829_g))(t7448_a)
                                l7462_hop = getfield((t7461_lv), 1)
                                l7463_args = getfield((t7461_lv), 2)
                                t7464_tryr = nothing
                                try
                                    l7466_n = t829_g(l7462_hop, t7447_a)
                                    t7467_ar = ((t632_g))(l7463_args)
                                    t7468_ifr = nothing
                                    if (ml_eq(t7467_ar, l7466_n))
                                        t7468_ifr = (((t7438_cell[]))(l7466_n))(t7449_a)
                                    else
                                        t7468_ifr = t266_g(nothing)
                                    end
                                    t7464_tryr = t7468_ifr
                                catch t7469_exn
                                    if !(t7469_exn isa MLException); rethrow(); end
                                    t7465_tryd = false
                                    if !t7465_tryd
                                        if ((t7469_exn) isa HolError)
                                            t7470_lv = dest_comb(t7448_a)
                                            l7471_lpat = getfield((t7470_lv), 1)
                                            l7472_rpat = getfield((t7470_lv), 2)
                                            t7473_lv = dest_comb(t7449_a)
                                            l7474_ltm = getfield((t7473_lv), 1)
                                            l7475_rtm = getfield((t7473_lv), 2)
                                            t7476_tryr = nothing
                                            try
                                                l7478_lth = ((((t7446_cell[]))(t7447_a))(l7471_lpat))(l7474_ltm)
                                                t7479_tryr = nothing
                                                try
                                                    l7481_rth = ((((t7446_cell[]))(t7447_a))(l7472_rpat))(l7475_rtm)
                                                    t7479_tryr = MK_COMB((l7478_lth, l7481_rth))
                                                catch t7482_exn
                                                    if !(t7482_exn isa MLException); rethrow(); end
                                                    t7480_tryd = false
                                                    if !t7480_tryd
                                                        if ((t7482_exn) isa HolError)
                                                            t7479_tryr = t5860_g(l7478_lth, l7475_rtm)
                                                            t7480_tryd = true
                                                        end
                                                    end
                                                    if !t7480_tryd; rethrow(); end
                                                end
                                                t7476_tryr = t7479_tryr
                                            catch t7483_exn
                                                if !(t7483_exn isa MLException); rethrow(); end
                                                t7477_tryd = false
                                                if !t7477_tryd
                                                    if ((t7483_exn) isa HolError)
                                                        l7484_rth = ((((t7446_cell[]))(t7447_a))(l7472_rpat))(l7475_rtm)
                                                        t7476_tryr = (((t5853_g))(l7474_ltm))(l7484_rth)
                                                        t7477_tryd = true
                                                    end
                                                end
                                                if !t7477_tryd; rethrow(); end
                                            end
                                            t7464_tryr = t7476_tryr
                                            t7465_tryd = true
                                        end
                                    end
                                    if !t7465_tryd; rethrow(); end
                                end
                                t7453_tryr = t7464_tryr
                                t7454_tryd = true
                            end
                        end
                        if !t7454_tryd; rethrow(); end
                    end
                    t7452_ifr = t7453_tryr
                end
    return t7452_ifr
end
end
end
    (t7485_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7485_a
        l7486_bcs = getfield((t7485_a), 1)
        l7487_tmin = getfield((t7485_a), 2)
        l7488_tyin = getfield((t7485_a), 3)
        return (t7489_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7489_a
            t7490_ifr = nothing
            if (ml_eq(l7488_tyin, NIL))
                t7490_ifr = t7489_a
            else
                t7490_ifr = INST_TYPE(l7488_tyin, t7489_a)
            end
            l7491_ith = t7490_ifr
            t7492_ifr = nothing
            if (ml_eq(l7487_tmin, NIL))
                t7492_ifr = l7491_ith
            else
                l7493_tth = INST(l7487_tmin, l7491_ith)
                t7494_ar = hyp(t7489_a)
                t7495_ar = hyp(l7493_tth)
                t7496_ar = ml_compare(t7495_ar, t7494_ar)
                t7497_ifr = nothing
                if (ml_eq(t7496_ar, 0))
                    t7498_ifr = nothing
                    if (ml_eq(l7486_bcs, NIL))
                        t7498_ifr = l7493_tth
                    else
                        t7499_tryr = nothing
                        try
                            t7501_ar = concl(l7493_tth)
                            t7502_ar = concl(l7491_ith)
                            l7503_eth = ((((t7446_cell[]))(l7486_bcs))(t7502_ar))(t7501_ar)
                            t7499_tryr = EQ_MP(l7503_eth, l7493_tth)
                        catch t7504_exn
                            if !(t7504_exn isa MLException); rethrow(); end
                            t7500_tryd = false
                            if !t7500_tryd
                                if ((t7504_exn) isa HolError)
                                    t7499_tryr = l7493_tth
                                    t7500_tryd = true
                                end
                            end
                            if !t7500_tryd; rethrow(); end
                        end
                        t7498_ifr = t7499_tryr
                    end
                    t7497_ifr = t7498_ifr
                else
                    t7497_ifr = ml_failwith("INSTANTIATE: term or type var free in assumptions")
                end
                t7492_ifr = t7497_ifr
            end
    return t7492_ifr
end
end
end
# source drule.ml:136:226561
function t7505_g(t7506_a, t7507_a)
    Base.Experimental.@force_compile
    @nospecialize t7506_a
    @nospecialize t7507_a
    l7510_i = t7506_a
    l7508_tmin = getfield((t7506_a), 2)
    l7509_tyin = getfield((t7506_a), 3)
    t7511_bl = ml_eq(l7508_tmin, NIL)
    t7512_br = false
    if t7511_bl
        t7512_br = ml_eq(l7509_tyin, NIL)
    end
    t7513_ifr = nothing
    if (t7512_br)
        t7513_ifr = t7507_a
    else
        l7514_hyps = hyp(t7507_a)
        t7515_ifr = nothing
        if (ml_eq(l7514_hyps, NIL))
            t7515_ifr = (((t7437_g))(l7510_i))(t7507_a)
        else
            t7516_ifr = nothing
            if (ml_eq(l7509_tyin, NIL))
                t7516_ifr = (NIL, l7514_hyps)
            else
                t7517_ar = (((t301_g))(t783_g))(tyvars)
                t7518_ar = (((t301_g))(t7517_ar))(ml_snd)
                l7519_tvs = t450_g(t7518_ar, l7509_tyin, NIL)
                t7516_ifr = t653_g((t7520_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7520_a
                    l7521_tvs_ = type_vars_in_term(t7520_a)
                    t7522_ar = t790_g(l7519_tvs, l7521_tvs_)
                    t7523_ar = ml_eq(t7522_ar, NIL)
    return ml_not(t7523_ar)
end, l7514_hyps)
            end
            t7524_lv = t7516_ifr
            l7525_tyrel = getfield((t7524_lv), 1)
            l7526_tyiirel = getfield((t7524_lv), 2)
            t7527_ifr = nothing
            if (ml_eq(l7508_tmin, NIL))
                t7527_ifr = (NIL, l7526_tyiirel)
            else
                t7528_ar = (((t301_g))(t783_g))(frees)
                t7529_ar = (((t301_g))(t7528_ar))(ml_snd)
                l7530_vs = t450_g(t7529_ar, l7508_tmin, NIL)
                t7527_ifr = t653_g((t7531_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7531_a
                    l7532_vs_ = frees(t7531_a)
                    t7533_ar = t790_g(l7530_vs, l7532_vs_)
                    t7534_ar = ml_eq(t7533_ar, NIL)
    return ml_not(t7534_ar)
end, l7526_tyiirel)
            end
            t7535_lv = t7527_ifr
            l7536_tmrel = getfield((t7535_lv), 1)
            l7537_tmirrel = getfield((t7535_lv), 2)
            l7538_rhyps = t783_g(l7525_tyrel, l7536_tmrel)
            l7539_th1 = t463_g(t6650_g, l7538_rhyps, t7507_a)
            l7540_th2 = (((t7437_g))(l7510_i))(l7539_th1)
            t7541_ar = ((t632_g))(l7538_rhyps)
            t7515_ifr = t431_g(t7541_ar, t6678_g, l7540_th2)
        end
        t7513_ifr = t7515_ifr
    end
    return t7513_ifr
end
function t7505_g(t7542_a)
    Base.Experimental.@force_compile
    @nospecialize t7542_a
    return (t7543_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7543_a
        return t7505_g(t7542_a, t7543_a)
end
end
# source drule.ml:165:228033
const t7544_g = let
    l7555_safe_inserta = (t7545_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7545_a
        l7548_n = t7545_a
        l7546_y = getfield((t7545_a), 1)
        l7547_x = getfield((t7545_a), 2)
        return (t7549_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7549_a
            t7550_tryr = nothing
            try
                l7552_z = t829_g(l7547_x, t7549_a)
                t7553_ifr = nothing
                if (aconv(l7546_y, l7552_z))
                    t7553_ifr = t7549_a
                else
                    t7553_ifr = ml_failwith("safe_inserta")
                end
                t7550_tryr = t7553_ifr
            catch t7554_exn
                if !(t7554_exn isa MLException); rethrow(); end
                t7551_tryd = false
                if !t7551_tryd
                    if (((t7554_exn) isa HolError) && (ml_equal((getfield((t7554_exn), :message)), "find")))
                        t7550_tryr = PCons(l7548_n, t7549_a)
                        t7551_tryd = true
                    end
                end
                if !t7551_tryd; rethrow(); end
            end
    return t7550_tryr
end
end
    l7567_safe_insert = (t7556_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7556_a
        l7559_n = t7556_a
        l7557_y = getfield((t7556_a), 1)
        l7558_x = getfield((t7556_a), 2)
        return (t7560_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7560_a
            t7561_tryr = nothing
            try
                l7563_z = t829_g(l7558_x, t7560_a)
                t7564_ar = ml_compare(l7557_y, l7563_z)
                t7565_ifr = nothing
                if (ml_eq(t7564_ar, 0))
                    t7565_ifr = t7560_a
                else
                    t7565_ifr = ml_failwith("safe_insert")
                end
                t7561_tryr = t7565_ifr
            catch t7566_exn
                if !(t7566_exn isa MLException); rethrow(); end
                t7562_tryd = false
                if !t7562_tryd
                    if (((t7566_exn) isa HolError) && (ml_equal((getfield((t7566_exn), :message)), "find")))
                        t7561_tryr = PCons(l7559_n, t7560_a)
                        t7562_tryd = true
                    end
                end
                if !t7562_tryd; rethrow(); end
            end
    return t7561_tryr
end
end
    l7569_mk_dummy = (t7568_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7568_a
    return mk_var(("", t7568_a))
end
    t7570_cell = MLRef(nothing)
    t7570_cell[] = (t7571_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7571_a
        return (t7572_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7572_a
            return (t7573_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7573_a
                return (t7574_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7574_a
                    return (t7575_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7575_a
                        l7578_sofar = t7575_a
                        l7576_insts = getfield((t7575_a), 1)
                        l7577_homs = getfield((t7575_a), 2)
                        t7579_scrut = (t7573_a, t7574_a)
                        t7580_m = nothing
                        t7581_md = false
                        if !t7581_md
                            if ((getfield((t7579_scrut), 1)) isa Variable)
                                t7582_tryr = nothing
                                try
                                    l7584_ctm_ = t829_g(t7573_a, t7572_a)
                                    t7585_ar = ml_compare(l7584_ctm_, t7574_a)
                                    t7586_ifr = nothing
                                    if (ml_eq(t7585_ar, 0))
                                        t7586_ifr = l7578_sofar
                                    else
                                        t7586_ifr = ml_failwith("term_pmatch")
                                    end
                                    t7582_tryr = t7586_ifr
                                catch t7587_exn
                                    if !(t7587_exn isa MLException); rethrow(); end
                                    t7583_tryd = false
                                    if !t7583_tryd
                                        if (((t7587_exn) isa HolError) && (ml_equal((getfield((t7587_exn), :message)), "find")))
                                            t7588_ifr = nothing
                                            if (t764_g(t7573_a, t7571_a))
                                                t7589_ar = ml_compare(t7574_a, t7573_a)
                                                t7590_ifr = nothing
                                                if (ml_eq(t7589_ar, 0))
                                                    t7590_ifr = l7578_sofar
                                                else
                                                    t7590_ifr = ml_failwith("term_pmatch: can't instantiate local constant")
                                                end
                                                t7588_ifr = t7590_ifr
                                            else
                                                t7591_tp = (((l7555_safe_inserta))((t7574_a, t7573_a)))(l7576_insts)
                                                t7588_ifr = (t7591_tp, l7577_homs)
                                            end
                                            t7582_tryr = t7588_ifr
                                            t7583_tryd = true
                                        end
                                    end
                                    if !t7583_tryd; rethrow(); end
                                end
                                t7580_m = t7582_tryr
                                t7581_md = true
                            end
                        end
                        if !t7581_md
                            l7592_vname = nothing
                            l7593_vty = nothing
                            l7594_cname = nothing
                            l7595_cty = nothing
                            if (((getfield((t7579_scrut), 1)) isa Constant) && ((getfield((t7579_scrut), 2)) isa Constant))
                                l7592_vname = getfield((getfield((t7579_scrut), 1)), :name)
                                l7593_vty = getfield((getfield((t7579_scrut), 1)), :ty)
                                l7594_cname = getfield((getfield((t7579_scrut), 2)), :name)
                                l7595_cty = getfield((getfield((t7579_scrut), 2)), :ty)
                                t7596_ar = ml_compare(l7592_vname, l7594_cname)
                                t7597_ifr = nothing
                                if (ml_eq(t7596_ar, 0))
                                    t7598_ar = ml_compare(l7593_vty, l7595_cty)
                                    t7599_ifr = nothing
                                    if (ml_eq(t7598_ar, 0))
                                        t7599_ifr = l7578_sofar
                                    else
                                        t7600_tp = ((l7569_mk_dummy))(l7593_vty)
                                        t7601_tp = ((l7569_mk_dummy))(l7595_cty)
                                        t7602_ar = (t7601_tp, t7600_tp)
                                        t7603_tp = (((l7567_safe_insert))(t7602_ar))(l7576_insts)
                                        t7599_ifr = (t7603_tp, l7577_homs)
                                    end
                                    t7597_ifr = t7599_ifr
                                else
                                    t7597_ifr = ml_failwith("term_pmatch")
                                end
                                t7580_m = t7597_ifr
                                t7581_md = true
                            end
                        end
                        if !t7581_md
                            l7604_vv = nothing
                            l7605_vbod = nothing
                            l7606_cv = nothing
                            l7607_cbod = nothing
                            if (((getfield((t7579_scrut), 1)) isa Abstraction) && ((getfield((t7579_scrut), 2)) isa Abstraction))
                                l7604_vv = getfield((getfield((t7579_scrut), 1)), :binder)
                                l7605_vbod = getfield((getfield((t7579_scrut), 1)), :body)
                                l7606_cv = getfield((getfield((t7579_scrut), 2)), :binder)
                                l7607_cbod = getfield((getfield((t7579_scrut), 2)), :body)
                                t7608_ar = dest_var(l7604_vv)
                                t7609_ar = ml_snd(t7608_ar)
                                t7610_tp = ((l7569_mk_dummy))(t7609_ar)
                                t7611_ar = dest_var(l7606_cv)
                                t7612_ar = ml_snd(t7611_ar)
                                t7613_tp = ((l7569_mk_dummy))(t7612_ar)
                                t7614_ar = (t7613_tp, t7610_tp)
                                t7615_tp = (((l7567_safe_insert))(t7614_ar))(l7576_insts)
                                l7616_sofar_ = (t7615_tp, l7577_homs)
                                t7580_m = ((((((t7570_cell[]))(t7571_a))(PCons((l7606_cv, l7604_vv), t7572_a)))(l7605_vbod))(l7607_cbod))(l7616_sofar_)
                                t7581_md = true
                            end
                        end
                        if !t7581_md
                            l7617_vhop = t441_g(rator, t7573_a)
                            t7618_bl = is_var(l7617_vhop)
                            t7619_br = false
                            if t7618_bl
                                t7620_ar = t764_g(l7617_vhop, t7571_a)
                                t7621_bl = ml_not(t7620_ar)
                                t7622_br = false
                                if t7621_bl
                                    t7623_ar = ((t829_g))(l7617_vhop)
                                    t7624_ar = t416_g(t7623_ar, t7572_a)
                                    t7622_br = ml_not(t7624_ar)
                                end
                                t7619_br = t7622_br
                            end
                            t7625_ifr = nothing
                            if (t7619_br)
                                l7626_vty = type_of(t7573_a)
                                l7627_cty = type_of(t7574_a)
                                t7628_ar = ml_compare(l7626_vty, l7627_cty)
                                t7629_ifr = nothing
                                if (ml_eq(t7628_ar, 0))
                                    t7629_ifr = l7576_insts
                                else
                                    t7630_tp = ((l7569_mk_dummy))(l7626_vty)
                                    t7631_tp = ((l7569_mk_dummy))(l7627_cty)
                                    t7632_ar = (t7631_tp, t7630_tp)
                                    t7629_ifr = (((l7567_safe_insert))(t7632_ar))(l7576_insts)
                                end
                                l7633_insts_ = t7629_ifr
                                t7625_ifr = (l7633_insts_, PCons((t7572_a, t7574_a, t7573_a), l7577_homs))
                            else
                                t7634_lv = dest_comb(t7573_a)
                                l7635_lv = getfield((t7634_lv), 1)
                                l7636_rv = getfield((t7634_lv), 2)
                                t7637_lv = dest_comb(t7574_a)
                                l7638_lc = getfield((t7637_lv), 1)
                                l7639_rc = getfield((t7637_lv), 2)
                                l7640_sofar_ = ((((((t7570_cell[]))(t7571_a))(t7572_a))(l7635_lv))(l7638_lc))(l7578_sofar)
                                t7625_ifr = ((((((t7570_cell[]))(t7571_a))(t7572_a))(l7636_rv))(l7639_rc))(l7640_sofar_)
                            end
                            t7580_m = t7625_ifr
                            t7581_md = true
                        end
                        if !t7581_md
                            throw(Match_failure("drule.ml", 181, 4))
                        end
    return t7580_m
end
end
end
end
end
    l7648_get_type_insts = (t7641_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7641_a
    return (((t450_g))((t7642_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7642_a
            l7643_t = getfield((t7642_a), 1)
            l7644_x = getfield((t7642_a), 2)
            t7645_ar = type_of(l7643_t)
            t7646_ar = dest_var(l7644_x)
            t7647_ar = ml_snd(t7646_ar)
    return (((t1961_g))(t7647_ar))(t7645_ar)
end))(t7641_a)
end
    l7681_separate_insts = (t7649_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7649_a
        t7650_ar = (((t301_g))(is_var))(ml_snd)
        t7651_lv = t653_g(t7650_ar, t7649_a)
        l7652_realinsts = getfield((t7651_lv), 1)
        l7653_patterns = getfield((t7651_lv), 2)
        t7654_ifr = nothing
        if (ml_eq(l7653_patterns, NIL))
            t7654_ifr = NIL
        else
            t7654_ifr = t450_g((t7655_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7655_a
                l7656_p = getfield((t7655_a), 2)
                return (t7657_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7657_a
                    t7658_lv = ((t1829_g))(l7656_p)
                    l7659_hop = getfield((t7658_lv), 1)
                    l7660_args = getfield((t7658_lv), 2)
                    t7661_tryr = nothing
                    try
                        t7663_tp = ((t632_g))(l7660_args)
                        t7664_ar = (t7663_tp, l7659_hop)
                        t7661_tryr = (((l7567_safe_insert))(t7664_ar))(t7657_a)
                    catch t7665_exn
                        if !(t7665_exn isa MLException); rethrow(); end
                        t7662_tryd = false
                        if !t7662_tryd
                            if ((t7665_exn) isa HolError)
                                t7666_disc = t1007_g(true, "Inconsistent patterning in higher order match")
                                t7661_tryr = t7657_a
                                t7662_tryd = true
                            end
                        end
                        if !t7662_tryd; rethrow(); end
                    end
    return t7661_tryr
end
end, l7653_patterns, NIL)
        end
        l7667_betacounts = t7654_ifr
        l7668_tyins = (((l7648_get_type_insts))(l7652_realinsts))(NIL)
        t7680_tp = t669_g((t7669_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7669_a
            l7670_t = getfield((t7669_a), 1)
            l7671_x = getfield((t7669_a), 2)
            t7672_lv = dest_var(l7671_x)
            l7673_xn = getfield((t7672_lv), 1)
            l7674_xty = getfield((t7672_lv), 2)
            t7675_tp = type_subst(l7668_tyins, l7674_xty)
            t7676_ar = (l7673_xn, t7675_tp)
            l7677_x_ = mk_var(t7676_ar)
            t7678_ar = ml_compare(l7670_t, l7677_x_)
            t7679_ifr = nothing
            if (ml_eq(t7678_ar, 0))
                t7679_ifr = t266_g(nothing)
            else
                t7679_ifr = (l7670_t, l7677_x_)
            end
    return t7679_ifr
end, l7652_realinsts)
    return (l7667_betacounts, t7680_tp, l7668_tyins)
end
    t7682_cell = MLRef(nothing)
    t7682_cell[] = (t7683_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7683_a
        return (t7684_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7684_a
            return (t7685_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7685_a
                l7686_insts = getfield((t7685_a), 1)
                l7687_homs = getfield((t7685_a), 2)
                t7688_ifr = nothing
                if (ml_eq(l7687_homs, NIL))
                    t7688_ifr = l7686_insts
                else
                    t7689_lv = t325_g(l7687_homs)
                    l7690_env = getfield((t7689_lv), 1)
                    l7691_ctm = getfield((t7689_lv), 2)
                    l7692_vtm = getfield((t7689_lv), 3)
                    t7693_ifr = nothing
                    if (is_var(l7692_vtm))
                        t7694_ar = ml_compare(l7691_ctm, l7692_vtm)
                        t7695_ifr = nothing
                        if (ml_eq(t7694_ar, 0))
                            t7696_tp = t332_g(l7687_homs)
                            t7697_ar = (l7686_insts, t7696_tp)
                            t7695_ifr = ((((t7682_cell[]))(t7683_a))(t7684_a))(t7697_ar)
                        else
                            t7698_ar = dest_var(l7692_vtm)
                            t7699_tp = ml_snd(t7698_ar)
                            t7700_tp = type_of(l7691_ctm)
                            t7701_ar = (t7700_tp, t7699_tp)
                            l7702_newtyins = (((l7567_safe_insert))(t7701_ar))(t7684_a)
                            l7703_newinsts = PCons((l7691_ctm, l7692_vtm), l7686_insts)
                            t7704_tp = t332_g(l7687_homs)
                            t7705_ar = (l7703_newinsts, t7704_tp)
                            t7695_ifr = ((((t7682_cell[]))(t7683_a))(l7702_newtyins))(t7705_ar)
                        end
                        t7693_ifr = t7695_ifr
                    else
                        t7706_lv = ((t1829_g))(l7692_vtm)
                        l7707_vhop = getfield((t7706_lv), 1)
                        l7708_vargs = getfield((t7706_lv), 2)
                        l7709_afvs = freesl(l7708_vargs)
                        l7710_inst_fn = ((ml_curried(inst, 2)))(t7684_a)
                        t7711_tryr = nothing
                        try
                            l7723_tmins = (((t339_g))((t7713_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7713_a
                                t7714_tp = ((l7710_inst_fn))(t7713_a)
                                t7715_tryr = nothing
                                try
                                    t7715_tryr = t829_g(t7713_a, l7690_env)
                                catch t7717_exn
                                    if !(t7717_exn isa MLException); rethrow(); end
                                    t7716_tryd = false
                                    if !t7716_tryd
                                        if ((t7717_exn) isa HolError)
                                            t7718_tryr = nothing
                                            try
                                                t7718_tryr = t829_g(t7713_a, l7686_insts)
                                            catch t7720_exn
                                                if !(t7720_exn isa MLException); rethrow(); end
                                                t7719_tryd = false
                                                if !t7719_tryd
                                                    if ((t7720_exn) isa HolError)
                                                        t7721_ifr = nothing
                                                        if (t764_g(t7713_a, t7683_a))
                                                            t7721_ifr = t7713_a
                                                        else
                                                            t7721_ifr = t266_g(nothing)
                                                        end
                                                        t7718_tryr = t7721_ifr
                                                        t7719_tryd = true
                                                    end
                                                end
                                                if !t7719_tryd; rethrow(); end
                                            end
                                            t7715_tryr = t7718_tryr
                                            t7716_tryd = true
                                        end
                                    end
                                    if !t7716_tryd; rethrow(); end
                                end
                                t7722_tp = t7715_tryr
    return (t7722_tp, t7714_tp)
end))(l7709_afvs)
                            l7724_pats0 = (((t339_g))(l7710_inst_fn))(l7708_vargs)
                            t7725_ar = ((ml_curried(vsubst, 2)))(l7723_tmins)
                            l7726_pats = (((t339_g))(t7725_ar))(l7724_pats0)
                            l7727_vhop_ = ((l7710_inst_fn))(l7707_vhop)
                            t7728_lv = ((t1829_g))(l7691_ctm)
                            l7729_chop = getfield((t7728_lv), 1)
                            l7730_cargs = getfield((t7728_lv), 2)
                            t7731_ar = ml_compare(l7730_cargs, l7726_pats)
                            t7732_ifr = nothing
                            if (ml_eq(t7731_ar, 0))
                                t7733_ar = ml_compare(l7729_chop, l7707_vhop)
                                t7734_ifr = nothing
                                if (ml_eq(t7733_ar, 0))
                                    t7734_ifr = l7686_insts
                                else
                                    t7734_ifr = (((l7555_safe_inserta))((l7729_chop, l7707_vhop)))(l7686_insts)
                                end
                                t7732_ifr = t7734_ifr
                            else
                                t7735_ifr = nothing
                                if (t592_g(is_var, l7726_pats))
                                    t7735_ifr = (((t339_g))((t7736_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7736_a
    return (t7736_a, t7736_a)
end))(l7726_pats)
                                else
                                    t7737_cell = MLRef(nothing)
                                    t7737_cell[] = (t7738_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7738_a
                                        return (t7739_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7739_a
                                            t7740_scrut = t7739_a
                                            t7741_m = nothing
                                            t7742_md = false
                                            if !t7742_md
                                                if ((t7740_scrut) isa PNil)
                                                    t7741_m = NIL
                                                    t7742_md = true
                                                end
                                            end
                                            if !t7742_md
                                                l7744_p = nothing
                                                l7743_ops = nothing
                                                if ((t7740_scrut) isa PCons)
                                                    l7744_p = getfield((t7740_scrut), :head)
                                                    l7743_ops = getfield((t7740_scrut), :tail)
                                                    t7745_ifr = nothing
                                                    if (is_var(l7744_p))
                                                        t7746_c = (((t7737_cell[]))(t7738_a))(l7743_ops)
                                                        t7745_ifr = PCons((l7744_p, l7744_p), t7746_c)
                                                    else
                                                        t7747_ar = ml_iadd(t7738_a, 1)
                                                        t7748_c = (((t7737_cell[]))(t7747_ar))(l7743_ops)
                                                        t7749_tp = type_of(l7744_p)
                                                        t7750_ar = (t7738_a, t7749_tp)
                                                        t7751_tp = t1683_g(t7750_ar)
                                                        t7752_c = (t7751_tp, l7744_p)
                                                        t7745_ifr = PCons(t7752_c, t7748_c)
                                                    end
                                                    t7741_m = t7745_ifr
                                                    t7742_md = true
                                                end
                                            end
                                            if !t7742_md
                                                throw(Match_failure("drule.ml", 264, 14))
                                            end
    return t7741_m
end
end
                                    t7753_ar = ((t1690_g))(PCons(l7691_ctm, l7726_pats))
                                    t7735_ifr = (((t7737_cell[]))(t7753_ar))(l7726_pats)
                                end
                                l7754_ginsts = t7735_ifr
                                l7755_ctm_ = (((t1894_g))(l7754_ginsts))(l7691_ctm)
                                l7756_gvs = (((t339_g))(ml_fst))(l7754_ginsts)
                                l7757_abstm = t1824_g((l7756_gvs, l7755_ctm_))
                                l7758_vinsts = (((l7555_safe_inserta))((l7757_abstm, l7707_vhop)))(l7686_insts)
                                t7759_tp = t1818_g((l7727_vhop_, l7756_gvs))
                                l7760_icpair = (l7755_ctm_, t7759_tp)
                                t7732_ifr = PCons(l7760_icpair, l7758_vinsts)
                            end
                            l7761_ni = t7732_ifr
                            t7762_tp = t332_g(l7687_homs)
                            t7763_ar = (l7761_ni, t7762_tp)
                            t7711_tryr = ((((t7682_cell[]))(t7683_a))(t7684_a))(t7763_ar)
                        catch t7764_exn
                            if !(t7764_exn isa MLException); rethrow(); end
                            t7712_tryd = false
                            if !t7712_tryd
                                if ((t7764_exn) isa HolError)
                                    t7765_lv = dest_comb(l7691_ctm)
                                    l7766_lc = getfield((t7765_lv), 1)
                                    l7767_rc = getfield((t7765_lv), 2)
                                    t7768_lv = dest_comb(l7692_vtm)
                                    l7769_lv = getfield((t7768_lv), 1)
                                    l7770_rv = getfield((t7768_lv), 2)
                                    t7771_c = t332_g(l7687_homs)
                                    t7772_tp = PCons((l7690_env, l7766_lc, l7769_lv), t7771_c)
                                    t7773_ar = (l7686_insts, t7772_tp)
                                    l7774_pinsts_homs_ = ((((((t7570_cell[]))(t7683_a))(l7690_env))(l7770_rv))(l7767_rc))(t7773_ar)
                                    t7775_ar = ml_fst(l7774_pinsts_homs_)
                                    l7776_tyins_ = (((l7648_get_type_insts))(t7775_ar))(NIL)
                                    t7711_tryr = ((((t7682_cell[]))(t7683_a))(l7776_tyins_))(l7774_pinsts_homs_)
                                    t7712_tryd = true
                                end
                            end
                            if !t7712_tryd; rethrow(); end
                        end
                        t7693_ifr = t7711_tryr
                    end
                    t7688_ifr = t7693_ifr
                end
    return t7688_ifr
end
end
end
    (t7777_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7777_a
        return (t7778_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7778_a
            return (t7779_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7779_a
                l7780_pinsts_homs = ((((((t7570_cell[]))(t7777_a))(NIL))(t7778_a))(t7779_a))((NIL, NIL))
                t7781_ar = ml_fst(l7780_pinsts_homs)
                l7782_tyins = (((l7648_get_type_insts))(t7781_ar))(NIL)
                l7783_insts = ((((t7682_cell[]))(t7777_a))(l7782_tyins))(l7780_pinsts_homs)
    return ((l7681_separate_insts))(l7783_insts)
end
end
end
end
# source drule.ml:294:233440
const t7784_g = let
    l7794_augment1 = (t7785_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7785_a
        return (t7786_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7786_a
            l7787_s = getfield((t7786_a), 1)
            l7788_x = getfield((t7786_a), 2)
            l7789_s_ = (((t1894_g))(t7785_a))(l7787_s)
            t7790_bl = vfree_in(l7788_x, l7789_s_)
            t7791_br = false
            if t7790_bl
                t7792_ar = ml_eq(l7787_s, l7788_x)
                t7791_br = ml_not(t7792_ar)
            end
            t7793_ifr = nothing
            if (t7791_br)
                t7793_ifr = ml_failwith("term_unify: augment1")
            else
                t7793_ifr = (l7789_s_, l7788_x)
            end
    return t7793_ifr
end
end
    l7799_raw_augment_insts = (t7795_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7795_a
        return (t7796_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7796_a
            t7797_ar = ((l7794_augment1))(PCons(t7795_a, NIL))
            t7798_c = (((t339_g))(t7797_ar))(t7796_a)
    return PCons(t7795_a, t7798_c)
end
end
    l7807_augment_insts = (t7800_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7800_a
        l7801_t = getfield((t7800_a), 1)
        l7802_v = getfield((t7800_a), 2)
        return (t7803_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7803_a
            l7804_t_ = vsubst(t7803_a, l7801_t)
            t7805_ifr = nothing
            if (ml_eq(l7804_t_, l7802_v))
                t7805_ifr = t7803_a
            else
                t7806_ifr = nothing
                if (vfree_in(l7802_v, l7804_t_))
                    t7806_ifr = ml_failwith("augment_insts")
                else
                    t7806_ifr = (((l7799_raw_augment_insts))((l7804_t_, l7802_v)))(t7803_a)
                end
                t7805_ifr = t7806_ifr
            end
    return t7805_ifr
end
end
    t7808_cell = MLRef(nothing)
    t7808_cell[] = (t7809_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7809_a
        return (t7810_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7810_a
            return (t7811_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7811_a
                return (t7812_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7812_a
                    t7813_ifr = nothing
                    if (ml_eq(t7810_a, t7811_a))
                        t7813_ifr = t7812_a
                    else
                        t7814_bl = is_var(t7810_a)
                        t7815_br = false
                        if t7814_bl
                            t7815_br = t764_g(t7810_a, t7809_a)
                        end
                        t7816_ifr = nothing
                        if (t7815_br)
                            t7817_tryr = nothing
                            try
                                l7819_tm1_ = t829_g(t7810_a, t7812_a)
                                t7817_tryr = (((((t7808_cell[]))(t7809_a))(l7819_tm1_))(t7811_a))(t7812_a)
                            catch t7820_exn
                                if !(t7820_exn isa MLException); rethrow(); end
                                t7818_tryd = false
                                if !t7818_tryd
                                    if (((t7820_exn) isa HolError) && (ml_equal((getfield((t7820_exn), :message)), "find")))
                                        t7817_tryr = (((l7807_augment_insts))((t7811_a, t7810_a)))(t7812_a)
                                        t7818_tryd = true
                                    end
                                end
                                if !t7818_tryd; rethrow(); end
                            end
                            t7816_ifr = t7817_tryr
                        else
                            t7821_bl = is_var(t7811_a)
                            t7822_br = false
                            if t7821_bl
                                t7822_br = t764_g(t7811_a, t7809_a)
                            end
                            t7823_ifr = nothing
                            if (t7822_br)
                                t7824_tryr = nothing
                                try
                                    l7826_tm2_ = t829_g(t7811_a, t7812_a)
                                    t7824_tryr = (((((t7808_cell[]))(t7809_a))(t7810_a))(l7826_tm2_))(t7812_a)
                                catch t7827_exn
                                    if !(t7827_exn isa MLException); rethrow(); end
                                    t7825_tryd = false
                                    if !t7825_tryd
                                        if (((t7827_exn) isa HolError) && (ml_equal((getfield((t7827_exn), :message)), "find")))
                                            t7824_tryr = (((l7807_augment_insts))((t7810_a, t7811_a)))(t7812_a)
                                            t7825_tryd = true
                                        end
                                    end
                                    if !t7825_tryd; rethrow(); end
                                end
                                t7823_ifr = t7824_tryr
                            else
                                t7828_ifr = nothing
                                if (is_abs(t7810_a))
                                    l7829_tm1_ = t1812_g(t7810_a)
                                    t7830_ar = t1812_g(t7811_a)
                                    t7831_tp = t1806_g(t7811_a)
                                    t7832_tp = t1806_g(t7810_a)
                                    t7833_c = (t7832_tp, t7831_tp)
                                    t7834_ar = PCons(t7833_c, NIL)
                                    l7835_tm2_ = (((t1894_g))(t7834_ar))(t7830_ar)
                                    t7828_ifr = (((((t7808_cell[]))(t7809_a))(l7829_tm1_))(l7835_tm2_))(t7812_a)
                                else
                                    t7836_lv = dest_comb(t7810_a)
                                    l7837_l1 = getfield((t7836_lv), 1)
                                    l7838_r1 = getfield((t7836_lv), 2)
                                    t7839_lv = dest_comb(t7811_a)
                                    l7840_l2 = getfield((t7839_lv), 1)
                                    l7841_r2 = getfield((t7839_lv), 2)
                                    t7842_ar = (((((t7808_cell[]))(t7809_a))(l7838_r1))(l7841_r2))(t7812_a)
                                    t7828_ifr = (((((t7808_cell[]))(t7809_a))(l7837_l1))(l7840_l2))(t7842_ar)
                                end
                                t7823_ifr = t7828_ifr
                            end
                            t7816_ifr = t7823_ifr
                        end
                        t7813_ifr = t7816_ifr
                    end
    return t7813_ifr
end
end
end
end
    (t7843_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7843_a
        return (t7844_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7844_a
            return (t7845_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7845_a
                t7846_tp = (((((t7808_cell[]))(t7843_a))(t7844_a))(t7845_a))(NIL)
    return (NIL, t7846_tp, NIL)
end
end
end
end
# source drule.ml:332:234933
const t7847_g = let
    l7857_augment1 = (t7848_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7848_a
        return (t7849_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7849_a
            l7850_s = getfield((t7849_a), 1)
            l7851_x = getfield((t7849_a), 2)
            l7852_s_ = type_subst(t7848_a, l7850_s)
            t7853_bl = t1779_g(l7851_x, l7852_s_)
            t7854_br = false
            if t7853_bl
                t7855_ar = ml_eq(l7850_s, l7851_x)
                t7854_br = ml_not(t7855_ar)
            end
            t7856_ifr = nothing
            if (t7854_br)
                t7856_ifr = ml_failwith("type_unify: augment1")
            else
                t7856_ifr = (l7852_s_, l7851_x)
            end
    return t7856_ifr
end
end
    l7862_raw_augment_insts = (t7858_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7858_a
        return (t7859_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7859_a
            t7860_ar = ((l7857_augment1))(PCons(t7858_a, NIL))
            t7861_c = (((t339_g))(t7860_ar))(t7859_a)
    return PCons(t7858_a, t7861_c)
end
end
    l7870_augment_insts = (t7863_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7863_a
        l7864_ty = getfield((t7863_a), 1)
        l7865_v = getfield((t7863_a), 2)
        return (t7866_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7866_a
            l7867_ty_ = type_subst(t7866_a, l7864_ty)
            t7868_ifr = nothing
            if (ml_eq(l7867_ty_, l7865_v))
                t7868_ifr = t7866_a
            else
                t7869_ifr = nothing
                if (t1779_g(l7865_v, l7867_ty_))
                    t7869_ifr = ml_failwith("type_unify: augment_insts")
                else
                    t7869_ifr = (((l7862_raw_augment_insts))((l7867_ty_, l7865_v)))(t7866_a)
                end
                t7868_ifr = t7869_ifr
            end
    return t7868_ifr
end
end
    t7871_cell = MLRef(nothing)
    t7871_cell[] = (t7872_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7872_a
        return (t7873_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7873_a
            return (t7874_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7874_a
                t7875_ifr = nothing
                if (ml_eq(t7872_a, t7873_a))
                    t7875_ifr = t7874_a
                else
                    t7876_ifr = nothing
                    if (is_vartype(t7872_a))
                        t7877_tryr = nothing
                        try
                            l7879_ty1_ = t829_g(t7872_a, t7874_a)
                            t7877_tryr = ((((t7871_cell[]))(l7879_ty1_))(t7873_a))(t7874_a)
                        catch t7880_exn
                            if !(t7880_exn isa MLException); rethrow(); end
                            t7878_tryd = false
                            if !t7878_tryd
                                if (((t7880_exn) isa HolError) && (ml_equal((getfield((t7880_exn), :message)), "find")))
                                    t7877_tryr = (((l7870_augment_insts))((t7873_a, t7872_a)))(t7874_a)
                                    t7878_tryd = true
                                end
                            end
                            if !t7878_tryd; rethrow(); end
                        end
                        t7876_ifr = t7877_tryr
                    else
                        t7881_ifr = nothing
                        if (is_vartype(t7873_a))
                            t7882_tryr = nothing
                            try
                                l7884_ty2_ = t829_g(t7873_a, t7874_a)
                                t7882_tryr = ((((t7871_cell[]))(t7872_a))(l7884_ty2_))(t7874_a)
                            catch t7885_exn
                                if !(t7885_exn isa MLException); rethrow(); end
                                t7883_tryd = false
                                if !t7883_tryd
                                    if (((t7885_exn) isa HolError) && (ml_equal((getfield((t7885_exn), :message)), "find")))
                                        t7882_tryr = (((l7870_augment_insts))((t7872_a, t7873_a)))(t7874_a)
                                        t7883_tryd = true
                                    end
                                end
                                if !t7883_tryd; rethrow(); end
                            end
                            t7881_ifr = t7882_tryr
                        else
                            t7886_lv = dest_type(t7872_a)
                            l7887_l1 = getfield((t7886_lv), 1)
                            l7888_r1 = getfield((t7886_lv), 2)
                            t7889_lv = dest_type(t7873_a)
                            l7890_l2 = getfield((t7889_lv), 1)
                            l7891_r2 = getfield((t7889_lv), 2)
                            t7892_ifr = nothing
                            if (ml_eq(l7887_l1, l7890_l2))
                                t7892_ifr = t488_g(t7871_cell[], l7888_r1, l7891_r2, t7874_a)
                            else
                                t7892_ifr = ml_failwith("unify_type")
                            end
                            t7881_ifr = t7892_ifr
                        end
                        t7876_ifr = t7881_ifr
                    end
                    t7875_ifr = t7876_ifr
                end
    return t7875_ifr
end
end
end
    t7871_cell[]
end
# source drule.ml:368:236314
const t7893_g = let
    l7908_augment_tyinsts = (t7894_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7894_a
        l7895_s = getfield((t7894_a), 1)
        l7896_t = getfield((t7894_a), 2)
        return (t7897_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7897_a
            t7898_ar = inst(t7897_a, l7895_s)
            l7899_sty = type_of(t7898_ar)
            t7900_ar = inst(t7897_a, l7896_t)
            l7901_tty = type_of(t7900_ar)
            l7902_tyinsts_ = ((((t7847_g))(l7899_sty))(l7901_tty))(NIL)
            t7907_ar = (((t339_g))((t7903_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7903_a
                l7904_ty = getfield((t7903_a), 1)
                l7905_v = getfield((t7903_a), 2)
                t7906_tp = type_subst(l7902_tyinsts_, l7904_ty)
    return (t7906_tp, l7905_v)
end))(t7897_a)
    return ml_append_list(l7902_tyinsts_, t7907_ar)
end
end
    l7918_augment1 = (t7909_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7909_a
        return (t7910_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7910_a
            l7911_s = getfield((t7910_a), 1)
            l7912_x = getfield((t7910_a), 2)
            l7913_s_ = (((t1894_g))(t7909_a))(l7911_s)
            t7914_bl = vfree_in(l7912_x, l7913_s_)
            t7915_br = false
            if t7914_bl
                t7916_ar = ml_eq(l7911_s, l7912_x)
                t7915_br = ml_not(t7916_ar)
            end
            t7917_ifr = nothing
            if (t7915_br)
                t7917_ifr = ml_failwith("term_unify: augment1")
            else
                t7917_ifr = (l7913_s_, l7912_x)
            end
    return t7917_ifr
end
end
    l7926_raw_augment_insts = (t7919_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7919_a
        return (t7920_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7920_a
            l7921_tminsts = getfield((t7920_a), 1)
            l7922_tyinsts = getfield((t7920_a), 2)
            t7923_ar = ((l7918_augment1))(PCons(t7919_a, NIL))
            t7924_c = (((t339_g))(t7923_ar))(l7921_tminsts)
            t7925_tp = PCons(t7919_a, t7924_c)
    return (t7925_tp, l7922_tyinsts)
end
end
    l7945_augment_insts = (t7927_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7927_a
        l7928_t = getfield((t7927_a), 1)
        l7929_v = getfield((t7927_a), 2)
        return (t7930_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7930_a
            l7931_tminsts = getfield((t7930_a), 1)
            l7932_tyinsts = getfield((t7930_a), 2)
            l7938_tminsts_ = (((t339_g))((t7933_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7933_a
                l7934_t = getfield((t7933_a), 1)
                l7935_v = getfield((t7933_a), 2)
                t7936_tp = inst(l7932_tyinsts, l7935_v)
                t7937_tp = inst(l7932_tyinsts, l7934_t)
    return (t7937_tp, t7936_tp)
end))(l7931_tminsts)
            t7939_ar = vsubst(l7938_tminsts_, l7928_t)
            l7940_t_ = inst(l7932_tyinsts, t7939_ar)
            l7941_v_ = inst(l7932_tyinsts, l7929_v)
            l7942_sofar_ = (l7938_tminsts_, l7932_tyinsts)
            t7943_ifr = nothing
            if (ml_eq(l7940_t_, l7941_v_))
                t7943_ifr = l7942_sofar_
            else
                t7944_ifr = nothing
                if (vfree_in(l7941_v_, l7940_t_))
                    t7944_ifr = ml_failwith("term_unify: augment_insts")
                else
                    t7944_ifr = (((l7926_raw_augment_insts))((l7940_t_, l7941_v_)))(l7942_sofar_)
                end
                t7943_ifr = t7944_ifr
            end
    return t7943_ifr
end
end
    t7946_cell = MLRef(nothing)
    t7946_cell[] = (t7947_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7947_a
        return (t7948_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7948_a
            return (t7949_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7949_a
                l7952_sofar = t7949_a
                l7950_tminsts = getfield((t7949_a), 1)
                l7951_tyinsts = getfield((t7949_a), 2)
                t7953_ifr = nothing
                if (ml_eq(t7947_a, t7948_a))
                    t7953_ifr = l7952_sofar
                else
                    t7954_ifr = nothing
                    if (is_var(t7947_a))
                        t7955_tryr = nothing
                        try
                            l7957_tm1_ = t829_g(t7947_a, l7950_tminsts)
                            t7955_tryr = ((((t7946_cell[]))(l7957_tm1_))(t7948_a))(l7952_sofar)
                        catch t7958_exn
                            if !(t7958_exn isa MLException); rethrow(); end
                            t7956_tryd = false
                            if !t7956_tryd
                                if (((t7958_exn) isa HolError) && (ml_equal((getfield((t7958_exn), :message)), "find")))
                                    t7959_tp = (((l7908_augment_tyinsts))((t7947_a, t7948_a)))(l7951_tyinsts)
                                    t7960_ar = (l7950_tminsts, t7959_tp)
                                    t7955_tryr = (((l7945_augment_insts))((t7948_a, t7947_a)))(t7960_ar)
                                    t7956_tryd = true
                                end
                            end
                            if !t7956_tryd; rethrow(); end
                        end
                        t7954_ifr = t7955_tryr
                    else
                        t7961_ifr = nothing
                        if (is_var(t7948_a))
                            t7962_tryr = nothing
                            try
                                l7964_tm2_ = t829_g(t7948_a, l7950_tminsts)
                                t7962_tryr = ((((t7946_cell[]))(t7947_a))(l7964_tm2_))(l7952_sofar)
                            catch t7965_exn
                                if !(t7965_exn isa MLException); rethrow(); end
                                t7963_tryd = false
                                if !t7963_tryd
                                    if (((t7965_exn) isa HolError) && (ml_equal((getfield((t7965_exn), :message)), "find")))
                                        t7966_tp = (((l7908_augment_tyinsts))((t7947_a, t7948_a)))(l7951_tyinsts)
                                        t7967_ar = (l7950_tminsts, t7966_tp)
                                        t7962_tryr = (((l7945_augment_insts))((t7947_a, t7948_a)))(t7967_ar)
                                        t7963_tryd = true
                                    end
                                end
                                if !t7963_tryd; rethrow(); end
                            end
                            t7961_ifr = t7962_tryr
                        else
                            t7968_ifr = nothing
                            if (is_abs(t7947_a))
                                l7969_tm1_ = t1812_g(t7947_a)
                                t7970_ar = t1812_g(t7948_a)
                                t7971_tp = t1806_g(t7948_a)
                                t7972_tp = t1806_g(t7947_a)
                                t7973_c = (t7972_tp, t7971_tp)
                                t7974_ar = PCons(t7973_c, NIL)
                                l7975_tm2_ = (((t1894_g))(t7974_ar))(t7970_ar)
                                t7968_ifr = ((((t7946_cell[]))(l7969_tm1_))(l7975_tm2_))(l7952_sofar)
                            else
                                t7976_ifr = nothing
                                if (is_const(t7947_a))
                                    t7977_ar = t2919_g(t7948_a)
                                    t7978_ar = t2919_g(t7947_a)
                                    t7979_ifr = nothing
                                    if (ml_neq(t7978_ar, t7977_ar))
                                        t7979_ifr = ml_failwith("term_unify")
                                    else
                                        t7980_tp = (((l7908_augment_tyinsts))((t7947_a, t7948_a)))(l7951_tyinsts)
                                        t7979_ifr = (l7950_tminsts, t7980_tp)
                                    end
                                    t7976_ifr = t7979_ifr
                                else
                                    t7981_lv = dest_comb(t7947_a)
                                    l7982_l1 = getfield((t7981_lv), 1)
                                    l7983_r1 = getfield((t7981_lv), 2)
                                    t7984_lv = dest_comb(t7948_a)
                                    l7985_l2 = getfield((t7984_lv), 1)
                                    l7986_r2 = getfield((t7984_lv), 2)
                                    t7987_ar = ((((t7946_cell[]))(l7983_r1))(l7986_r2))(l7952_sofar)
                                    t7976_ifr = ((((t7946_cell[]))(l7982_l1))(l7985_l2))(t7987_ar)
                                end
                                t7968_ifr = t7976_ifr
                            end
                            t7961_ifr = t7968_ifr
                        end
                        t7954_ifr = t7961_ifr
                    end
                    t7953_ifr = t7954_ifr
                end
    return t7953_ifr
end
end
end
    (t7988_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7988_a
        return (t7989_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7989_a
            return (t7990_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7990_a
                l7991_it = getfield((t7990_a), 1)
                l7992_tminsts = getfield((t7990_a), 2)
                l7993_tyinsts = getfield((t7990_a), 3)
                t7994_lv = ((((t7946_cell[]))(t7988_a))(t7989_a))((l7992_tminsts, l7993_tyinsts))
                l7995_tminsts_ = getfield((t7994_lv), 1)
                l7996_tyinsts_ = getfield((t7994_lv), 2)
    return (l7991_it, l7995_tminsts_, l7996_tyinsts_)
end
end
end
end
# source drule.ml:419:238549
const t7997_g = let
    l8008_tryalpha = (t7998_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7998_a
        return (t7999_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7999_a
            t8000_tryr = nothing
            try
                t8000_tryr = t1941_g(t7998_a, t7999_a)
            catch t8002_exn
                if !(t8002_exn isa MLException); rethrow(); end
                t8001_tryd = false
                if !t8001_tryd
                    if ((t8002_exn) isa HolError)
                        t8003_tryr = nothing
                        try
                            t8005_ar = frees(t7999_a)
                            l8006_v_ = variant(t8005_ar, t7998_a)
                            t8003_tryr = t1941_g(l8006_v_, t7999_a)
                        catch t8007_exn
                            if !(t8007_exn isa MLException); rethrow(); end
                            t8004_tryd = false
                            if !t8004_tryd
                                if ((t8007_exn) isa HolError)
                                    t8003_tryr = t7999_a
                                    t8004_tryd = true
                                end
                            end
                            if !t8004_tryd; rethrow(); end
                        end
                        t8000_tryr = t8003_tryr
                        t8001_tryd = true
                    end
                end
                if !t8001_tryd; rethrow(); end
            end
    return t8000_tryr
end
end
    t8009_cell = MLRef(nothing)
    t8009_cell[] = (t8010_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8010_a
        return (t8011_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8011_a
            t8012_ifr = nothing
            if (ml_eq(t8010_a, NIL))
                t8012_ifr = t8011_a
            else
                t8013_tryr = nothing
                try
                    t8015_lv = dest_abs(t8011_a)
                    l8016_v = getfield((t8015_lv), 1)
                    l8017_bod = getfield((t8015_lv), 2)
                    t8018_lv = dest_var(l8016_v)
                    l8019_vn = getfield((t8018_lv), 1)
                    l8020_vty = getfield((t8018_lv), 2)
                    t8021_tryr = nothing
                    try
                        t8025_lv = t710_g((t8023_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8023_a
                            l8024_x = getfield((t8023_a), 2)
    return ml_eq(l8024_x, l8019_vn)
end, t8010_a)
                        l8026_vn_ = getfield((getfield((t8025_lv), 1)), 1)
                        l8027_newenv = getfield((t8025_lv), 2)
                        l8028_v_ = mk_var((l8026_vn_, l8020_vty))
                        l8029_tm_ = (((l8008_tryalpha))(l8028_v_))(t8011_a)
                        t8030_lv = dest_abs(l8029_tm_)
                        l8031_iv = getfield((t8030_lv), 1)
                        l8032_ib = getfield((t8030_lv), 2)
                        t8033_tp = (((t8009_cell[]))(l8027_newenv))(l8032_ib)
                        t8034_ar = (l8031_iv, t8033_tp)
                        t8021_tryr = mk_abs(t8034_ar)
                    catch t8035_exn
                        if !(t8035_exn isa MLException); rethrow(); end
                        t8022_tryd = false
                        if !t8022_tryd
                            if ((t8035_exn) isa HolError)
                                t8036_tp = (((t8009_cell[]))(t8010_a))(l8017_bod)
                                t8037_ar = (l8016_v, t8036_tp)
                                t8021_tryr = mk_abs(t8037_ar)
                                t8022_tryd = true
                            end
                        end
                        if !t8022_tryd; rethrow(); end
                    end
                    t8013_tryr = t8021_tryr
                catch t8038_exn
                    if !(t8038_exn isa MLException); rethrow(); end
                    t8014_tryd = false
                    if !t8014_tryd
                        if ((t8038_exn) isa HolError)
                            t8039_tryr = nothing
                            try
                                t8041_lv = dest_comb(t8011_a)
                                l8042_l = getfield((t8041_lv), 1)
                                l8043_r = getfield((t8041_lv), 2)
                                t8044_tp = (((t8009_cell[]))(t8010_a))(l8043_r)
                                t8045_tp = (((t8009_cell[]))(t8010_a))(l8042_l)
                                t8046_ar = (t8045_tp, t8044_tp)
                                t8039_tryr = mk_comb(t8046_ar)
                            catch t8047_exn
                                if !(t8047_exn isa MLException); rethrow(); end
                                t8040_tryd = false
                                if !t8040_tryd
                                    if ((t8047_exn) isa HolError)
                                        t8039_tryr = t8011_a
                                        t8040_tryd = true
                                    end
                                end
                                if !t8040_tryd; rethrow(); end
                            end
                            t8013_tryr = t8039_tryr
                            t8014_tryd = true
                        end
                    end
                    if !t8014_tryd; rethrow(); end
                end
                t8012_ifr = t8013_tryr
            end
    return t8012_ifr
end
end
    t8009_cell[]
end
# source drule.ml:447:239615
const t8048_initres = let
    t8049_cell = MLRef(nothing)
    t8049_cell[] = (t8050_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8050_a
        return (t8051_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8051_a
            return (t8052_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8052_a
                t8053_tryr = nothing
                try
                    t8055_lv = dest_abs(t8050_a)
                    l8056_v1 = getfield((t8055_lv), 1)
                    l8057_b1 = getfield((t8055_lv), 2)
                    t8058_lv = dest_abs(t8051_a)
                    l8059_v2 = getfield((t8058_lv), 1)
                    l8060_b2 = getfield((t8058_lv), 2)
                    t8061_ar = dest_var(l8056_v1)
                    l8062_n1 = ml_fst(t8061_ar)
                    t8063_ar = dest_var(l8059_v2)
                    l8064_n2 = ml_fst(t8063_ar)
                    t8065_ifr = nothing
                    if (ml_eq(l8062_n1, l8064_n2))
                        t8065_ifr = t8052_a
                    else
                        t8065_ifr = t777_g((l8062_n1, l8064_n2), t8052_a)
                    end
                    l8066_newacc = t8065_ifr
                    t8053_tryr = ((((t8049_cell[]))(l8057_b1))(l8060_b2))(l8066_newacc)
                catch t8067_exn
                    if !(t8067_exn isa MLException); rethrow(); end
                    t8054_tryd = false
                    if !t8054_tryd
                        if ((t8067_exn) isa HolError)
                            t8068_tryr = nothing
                            try
                                t8070_lv = dest_comb(t8050_a)
                                l8071_l1 = getfield((t8070_lv), 1)
                                l8072_r1 = getfield((t8070_lv), 2)
                                t8073_lv = dest_comb(t8051_a)
                                l8074_l2 = getfield((t8073_lv), 1)
                                l8075_r2 = getfield((t8073_lv), 2)
                                t8076_ar = ((((t8049_cell[]))(l8072_r1))(l8075_r2))(t8052_a)
                                t8068_tryr = ((((t8049_cell[]))(l8071_l1))(l8074_l2))(t8076_ar)
                            catch t8077_exn
                                if !(t8077_exn isa MLException); rethrow(); end
                                t8069_tryd = false
                                if !t8069_tryd
                                    if ((t8077_exn) isa HolError)
                                        t8068_tryr = t8052_a
                                        t8069_tryd = true
                                    end
                                end
                                if !t8069_tryd; rethrow(); end
                            end
                            t8053_tryr = t8068_tryr
                            t8054_tryd = true
                        end
                    end
                    if !t8054_tryd; rethrow(); end
                end
    return t8053_tryr
end
end
end
    l8111_PART_MATCH = (t8078_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8078_a
        return (t8079_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8079_a
            l8080_sth = ((t6839_g))(t8079_a)
            l8081_bod = concl(l8080_sth)
            l8082_pbod = ((t8078_a))(l8081_bod)
            t8083_ar = hyp(t8079_a)
            t8084_ifr = nothing
            if (ml_eq(t8083_ar, NIL))
                t8084_ifr = NIL
            else
                t8085_ar = hyp(t8079_a)
                t8086_ar = freesl(t8085_ar)
                t8087_ar = concl(t8079_a)
                t8088_ar = frees(t8087_ar)
                t8084_ifr = t790_g(t8088_ar, t8086_ar)
            end
            l8089_lconsts = t8084_ifr
    return (t8090_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8090_a
                l8091_bvms = ((((t8049_cell[]))(t8090_a))(l8082_pbod))(NIL)
                l8092_abod = (((t7997_g))(l8091_bvms))(l8081_bod)
                t8093_ifr = nothing
                if (ml_eq(l8091_bvms, NIL))
                    t8093_ifr = l8080_sth
                else
                    t8094_ar = t5882_g(l8081_bod, l8092_abod)
                    t8093_ifr = EQ_MP(t8094_ar, l8080_sth)
                end
                l8095_ath = t8093_ifr
                t8096_ar = ((t8078_a))(l8092_abod)
                l8097_insts = ((((t7544_g))(l8089_lconsts))(t8096_ar))(t8090_a)
                l8098_fth = (((t7437_g))(l8097_insts))(l8095_ath)
                t8099_ar = hyp(l8095_ath)
                t8100_ar = hyp(l8098_fth)
                t8101_ifr = nothing
                if (ml_neq(t8100_ar, t8099_ar))
                    t8101_ifr = ml_failwith("PART_MATCH: instantiated hyps")
                else
                    t8102_ar = concl(l8098_fth)
                    l8103_tm_ = ((t8078_a))(t8102_ar)
                    t8104_ar = ml_compare(l8103_tm_, t8090_a)
                    t8105_ifr = nothing
                    if (ml_eq(t8104_ar, 0))
                        t8105_ifr = l8098_fth
                    else
                        t8106_tryr = nothing
                        try
                            t8108_c = t5882_g(l8103_tm_, t8090_a)
                            t8109_ar = PCons(t8108_c, NIL)
                            t8106_tryr = (((t6379_g))(t8109_ar))(l8098_fth)
                        catch t8110_exn
                            if !(t8110_exn isa MLException); rethrow(); end
                            t8107_tryd = false
                            if !t8107_tryd
                                if ((t8110_exn) isa HolError)
                                    t8106_tryr = ml_failwith("PART_MATCH: Sanity check failure")
                                    t8107_tryd = true
                                end
                            end
                            if !t8107_tryd; rethrow(); end
                        end
                        t8105_ifr = t8106_tryr
                    end
                    t8101_ifr = t8105_ifr
                end
    return t8101_ifr
end
end
end
    l8154_GEN_PART_MATCH = (t8112_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8112_a
        return (t8113_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8113_a
            l8114_sth = ((t6839_g))(t8113_a)
            l8115_bod = concl(l8114_sth)
            l8116_pbod = ((t8112_a))(l8115_bod)
            t8117_ar = hyp(t8113_a)
            t8118_ifr = nothing
            if (ml_eq(t8117_ar, NIL))
                t8118_ifr = NIL
            else
                t8119_ar = hyp(t8113_a)
                t8120_ar = freesl(t8119_ar)
                t8121_ar = concl(t8113_a)
                t8122_ar = frees(t8121_ar)
                t8118_ifr = t790_g(t8122_ar, t8120_ar)
            end
            l8123_lconsts = t8118_ifr
            t8124_ar = frees(l8116_pbod)
            t8125_ar = frees(l8115_bod)
            t8126_ar = t796_g(t8125_ar, t8124_ar)
            l8127_fvs = t796_g(t8126_ar, l8123_lconsts)
    return (t8128_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8128_a
                l8129_bvms = ((((t8049_cell[]))(t8128_a))(l8116_pbod))(NIL)
                l8130_abod = (((t7997_g))(l8129_bvms))(l8115_bod)
                t8131_ifr = nothing
                if (ml_eq(l8129_bvms, NIL))
                    t8131_ifr = l8114_sth
                else
                    t8132_ar = t5882_g(l8115_bod, l8130_abod)
                    t8131_ifr = EQ_MP(t8132_ar, l8114_sth)
                end
                l8133_ath = t8131_ifr
                t8134_ar = ((t8112_a))(l8130_abod)
                l8135_insts = ((((t7544_g))(l8123_lconsts))(t8134_ar))(t8128_a)
                t8136_ar = (((t6920_g))(l8127_fvs))(l8133_ath)
                l8137_eth = (((t7437_g))(l8135_insts))(t8136_ar)
                l8141_fth = t450_g((t8138_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8138_a
                    return (t8139_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8139_a
                        t8140_ar = t6831_g(t8139_a)
    return ml_snd(t8140_ar)
end
end, l8127_fvs, l8137_eth)
                t8142_ar = hyp(l8133_ath)
                t8143_ar = hyp(l8141_fth)
                t8144_ifr = nothing
                if (ml_neq(t8143_ar, t8142_ar))
                    t8144_ifr = ml_failwith("PART_MATCH: instantiated hyps")
                else
                    t8145_ar = concl(l8141_fth)
                    l8146_tm_ = ((t8112_a))(t8145_ar)
                    t8147_ar = ml_compare(l8146_tm_, t8128_a)
                    t8148_ifr = nothing
                    if (ml_eq(t8147_ar, 0))
                        t8148_ifr = l8141_fth
                    else
                        t8149_tryr = nothing
                        try
                            t8151_c = t5882_g(l8146_tm_, t8128_a)
                            t8152_ar = PCons(t8151_c, NIL)
                            t8149_tryr = (((t6379_g))(t8152_ar))(l8141_fth)
                        catch t8153_exn
                            if !(t8153_exn isa MLException); rethrow(); end
                            t8150_tryd = false
                            if !t8150_tryd
                                if ((t8153_exn) isa HolError)
                                    t8149_tryr = ml_failwith("PART_MATCH: Sanity check failure")
                                    t8150_tryd = true
                                end
                            end
                            if !t8150_tryd; rethrow(); end
                        end
                        t8148_ifr = t8149_tryr
                    end
                    t8144_ifr = t8148_ifr
                end
    return t8144_ifr
end
end
end
    t8155_lv = (l8111_PART_MATCH, l8154_GEN_PART_MATCH)
    l8156_PART_MATCH = getfield((t8155_lv), 1)
    l8157_GEN_PART_MATCH = getfield((t8155_lv), 2)
    (l8156_PART_MATCH, l8157_GEN_PART_MATCH)
end
const t8158_g = getfield(t8048_initres, 1)
const t8159_g = getfield(t8048_initres, 2)
# source drule.ml:501:242009
function t8160_g(t8161_a)
    Base.Experimental.@force_compile
    @nospecialize t8161_a
    t8162_tryr = nothing
    try
        l8164_tm = concl(t8161_a)
        t8165_lv = ((t2146_g))(l8164_tm)
        l8166_avs = getfield((t8165_lv), 1)
        l8167_bod = getfield((t8165_lv), 2)
        t8168_lv = ((t2143_g))(l8167_bod)
        l8169_ant = getfield((t8168_lv), 1)
        l8170_con = getfield((t8168_lv), 2)
        t8171_ar = (((t289_g))(ml_curried(vfree_in, 2)))(l8169_ant)
        t8172_lv = t653_g(t8171_ar, l8166_avs)
        l8173_svs = getfield((t8172_lv), 1)
        l8174_pvs = getfield((t8172_lv), 2)
        t8175_ifr = nothing
        if (ml_eq(l8174_pvs, NIL))
            t8175_ifr = t8161_a
        else
            t8176_ar = ASSUME(l8164_tm)
            l8177_th1 = t6823_g(l8166_avs, t8176_ar)
            t8178_ar = t6678_g(l8177_th1)
            t8179_ar = (((t6920_g))(l8174_pvs))(t8178_ar)
            t8180_ar = (((t6650_g))(l8169_ant))(t8179_ar)
            l8181_th2 = (((t6920_g))(l8173_svs))(t8180_ar)
            t8182_ar = (((t6650_g))(l8164_tm))(l8181_th2)
            t8175_ifr = (((t6613_g))(t8182_ar))(t8161_a)
        end
        t8162_tryr = t8175_ifr
    catch t8183_exn
        if !(t8183_exn isa MLException); rethrow(); end
        t8163_tryd = false
        if !t8163_tryd
            if ((t8183_exn) isa HolError)
                t8162_tryr = ml_failwith("MATCH_MP: Not an implication")
                t8163_tryd = true
            end
        end
        if !t8163_tryd; rethrow(); end
    end
    l8184_sth = t8162_tryr
    t8185_ar = (((t301_g))(ml_fst))(t2143_g)
    l8186_match_fun = (((t8158_g))(t8185_ar))(l8184_sth)
    return (t8187_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8187_a
        t8188_tryr = nothing
        try
            t8190_ar = concl(t8187_a)
            t8191_ar = ((l8186_match_fun))(t8190_ar)
            t8188_tryr = (((t6613_g))(t8191_ar))(t8187_a)
        catch t8192_exn
            if !(t8192_exn isa MLException); rethrow(); end
            t8189_tryd = false
            if !t8189_tryd
                if ((t8192_exn) isa HolError)
                    t8188_tryr = ml_failwith("MATCH_MP: No match")
                    t8189_tryd = true
                end
            end
            if !t8189_tryd; rethrow(); end
        end
    return t8188_tryr
end
end
# source drule.ml:520:242846
const t8193_g = let
    t8194_cell = MLRef(nothing)
    t8194_cell[] = (t8195_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8195_a
        t8196_ifr = nothing
        if (ml_eq(t8195_a, 1))
            t8196_ifr = t5964_g(t5839_g)
        else
            t8197_ar = t5964_g(t5839_g)
            t8198_ar = ml_isub(t8195_a, 1)
            t8199_ar = ((t8194_cell[]))(t8198_ar)
            t8200_ar = ((t5966_g))(t8199_ar)
            t8196_ifr = (((t5919_g))(t8200_ar))(t8197_ar)
        end
    return t8196_ifr
end
    t8201_cell = MLRef(nothing)
    t8201_cell[] = (t8202_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8202_a
        return (t8203_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8203_a
            t8204_ifr = nothing
            if (is_abs(t8203_a))
                t8205_lv = dest_abs(t8203_a)
                l8206_bv = getfield((t8205_lv), 1)
                l8207_bod = getfield((t8205_lv), 2)
                t8208_ifr = nothing
                if (ml_eq(t8202_a, l8206_bv))
                    t8208_ifr = ml_failwith("unchanged")
                else
                    t8209_ar = (((t8201_cell[]))(t8202_a))(l8207_bod)
                    t8208_ifr = ((t6007_g))(t8209_ar)
                end
                t8204_ifr = t8208_ifr
            else
                t8210_lv = ((t1829_g))(t8203_a)
                l8211_op = getfield((t8210_lv), 1)
                l8212_args = getfield((t8210_lv), 2)
                t8213_ifr = nothing
                if (ml_eq(l8212_args, NIL))
                    t8213_ifr = ml_failwith("unchanged")
                else
                    t8214_ifr = nothing
                    if (ml_eq(l8211_op, t8202_a))
                        t8215_ar = ((t632_g))(l8212_args)
                        t8214_ifr = ((t8194_cell[]))(t8215_ar)
                    else
                        t8216_lv = dest_comb(t8203_a)
                        l8217_l = getfield((t8216_lv), 1)
                        l8218_r = getfield((t8216_lv), 2)
                        t8219_tryr = nothing
                        try
                            l8221_lconv = (((t8201_cell[]))(t8202_a))(l8217_l)
                            t8222_tryr = nothing
                            try
                                l8224_rconv = (((t8201_cell[]))(t8202_a))(l8218_r)
                                t8222_tryr = (((t5991_g))(l8221_lconv))(l8224_rconv)
                            catch t8225_exn
                                if !(t8225_exn isa MLException); rethrow(); end
                                t8223_tryd = false
                                if !t8223_tryd
                                    if ((t8225_exn) isa HolError)
                                        t8222_tryr = ((t5966_g))(l8221_lconv)
                                        t8223_tryd = true
                                    end
                                end
                                if !t8223_tryd; rethrow(); end
                            end
                            t8219_tryr = t8222_tryr
                        catch t8226_exn
                            if !(t8226_exn isa MLException); rethrow(); end
                            t8220_tryd = false
                            if !t8220_tryd
                                if ((t8226_exn) isa HolError)
                                    t8227_ar = (((t8201_cell[]))(t8202_a))(l8218_r)
                                    t8219_tryr = ((t5977_g))(t8227_ar)
                                    t8220_tryd = true
                                end
                            end
                            if !t8220_tryd; rethrow(); end
                        end
                        t8214_ifr = t8219_tryr
                    end
                    t8213_ifr = t8214_ifr
                end
                t8204_ifr = t8213_ifr
            end
    return t8204_ifr
end
end
    l8228_BETA_VAR = t8201_cell[]
    l8241_GINST = (t8229_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8229_a
        t8230_ar = hyp(t8229_a)
        t8231_ar = freesl(t8230_ar)
        t8232_ar = concl(t8229_a)
        t8233_ar = frees(t8232_ar)
        l8234_fvs = t796_g(t8233_ar, t8231_ar)
        t8235_ar = (((t339_g))(type_of))(l8234_fvs)
        t8236_c = hyp(t8229_a)
        t8237_c = concl(t8229_a)
        t8238_ar = PCons(t8237_c, t8236_c)
        l8239_gvs = t1742_g(t8238_ar, t8235_ar)
        t8240_ar = t842_g(l8239_gvs, l8234_fvs)
    return INST(t8240_ar, t8229_a)
end
    (t8242_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8242_a
        t8243_ar = (((t301_g))(l8241_GINST))(t6839_g)
        l8244_thl = (((t339_g))(t8243_ar))(t8242_a)
        l8245_concs = (((t339_g))(concl))(l8244_thl)
        l8246_lefts = (((t339_g))(t5818_g))(l8245_concs)
        t8247_ar = (((t339_g))(dest_comb))(l8246_lefts)
        t8248_lv = t855_g(t8247_ar)
        l8249_preds = getfield((t8248_lv), 1)
        l8250_pats = getfield((t8248_lv), 2)
        l8251_beta_fns = t384_g(l8228_BETA_VAR, l8249_preds, l8245_concs)
        t8252_ar = t842_g(l8244_thl, l8251_beta_fns)
        t8253_ar = t842_g(l8249_preds, t8252_ar)
        l8254_ass_list = t842_g(l8250_pats, t8253_ar)
        l8257_mnet = t450_g((t8255_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8255_a
            return (t8256_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8256_a
    return ((((t2472_g))(NIL))((t8255_a, t8255_a)))(t8256_a)
end
end, l8250_pats, t2471_g)
        l8263_look_fn = (t8258_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8258_a
            t8259_ar = (((t2596_g))(t8258_a))(l8257_mnet)
    return t669_g((t8260_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8260_a
                t8261_ar = (((t7544_g))(NIL))(t8260_a)
                t8262_ifr = nothing
                if (t416_g(t8261_ar, t8258_a))
                    t8262_ifr = t8260_a
                else
                    t8262_ifr = t266_g(nothing)
                end
    return t8262_ifr
end, t8259_ar)
end
    return (t8264_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8264_a
            return (t8265_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8265_a
                l8271_pred = (t8266_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8266_a
                    t8267_ar = ((l8263_look_fn))(t8266_a)
                    t8268_ar = ml_eq(t8267_ar, NIL)
                    t8269_bl = ml_not(t8268_ar)
                    t8270_br = false
                    if t8269_bl
                        t8270_br = t2027_g(t8266_a, t8265_a)
                    end
    return t8270_br
end
                t8272_ifr = nothing
                if (t8264_a)
                    t8272_ifr = t2046_g(l8271_pred, t8265_a)
                else
                    t8273_ar = (((t2061_g))(l8271_pred))(t8265_a)
                    t8274_ar = t889_g(t2027_g, t8273_ar)
                    t8272_ifr = t325_g(t8274_ar)
                end
                l8275_stm = t8272_ifr
                t8276_ar = ((l8263_look_fn))(l8275_stm)
                l8277_pat = t325_g(t8276_ar)
                t8278_lv = ((((t7544_g))(NIL))(l8277_pat))(l8275_stm)
                l8279_tmin = getfield((t8278_lv), 2)
                l8280_tyin = getfield((t8278_lv), 3)
                t8281_lv = t816_g(l8277_pat, l8254_ass_list)
                l8282_pred = getfield((t8281_lv), 1)
                l8283_th = getfield((getfield((t8281_lv), 2)), 1)
                l8284_beta_fn = getfield((getfield((t8281_lv), 2)), 2)
                t8285_tp = type_of(l8275_stm)
                t8286_tp = ((t1690_g))(PCons(t8265_a, NIL))
                t8287_ar = (t8286_tp, t8285_tp)
                l8288_gv = t1683_g(t8287_ar)
                t8289_tp = (((t1894_g))(PCons((l8288_gv, l8275_stm), NIL)))(t8265_a)
                t8290_ar = (l8288_gv, t8289_tp)
                l8291_abs = mk_abs(t8290_ar)
                t8292_lv = ((((t7544_g))(NIL))(l8282_pred))(l8291_abs)
                l8293_tmin0 = getfield((t8292_lv), 2)
                l8294_tyin0 = getfield((t8292_lv), 3)
                t8295_ar = INST_TYPE(l8294_tyin0, l8283_th)
                t8296_ar = ml_append_list(l8293_tmin0, l8279_tmin)
                t8297_ar = INST(t8296_ar, t8295_ar)
    return t6333_g(l8284_beta_fn, t8297_ar)
end
end
end
end
# source drule.ml:575:245373
function t8298_g(t8299_a)
    Base.Experimental.@force_compile
    @nospecialize t8299_a
    t8300_lv = ((t2146_g))(t8299_a)
    l8301_avs = getfield((t8300_lv), 1)
    l8302_bod = getfield((t8300_lv), 2)
    t8303_tryr = nothing
    try
        t8303_tryr = dest_eq(l8302_bod)
    catch t8305_exn
        if !(t8305_exn isa MLException); rethrow(); end
        t8304_tryd = false
        if !t8304_tryd
            if ((t8305_exn) isa HolError)
                t8303_tryr = ml_failwith("new_definition: Not an equation")
                t8304_tryd = true
            end
        end
        if !t8304_tryd; rethrow(); end
    end
    t8306_lv = t8303_tryr
    l8307_l = getfield((t8306_lv), 1)
    l8308_r = getfield((t8306_lv), 2)
    t8309_lv = ((t1829_g))(l8307_l)
    l8310_lv = getfield((t8309_lv), 1)
    l8311_largs = getfield((t8309_lv), 2)
    t8312_tryr = nothing
    try
        t8312_tryr = t1824_g((l8311_largs, l8308_r))
    catch t8314_exn
        if !(t8314_exn isa MLException); rethrow(); end
        t8313_tryd = false
        if !t8313_tryd
            if ((t8314_exn) isa HolError)
                t8312_tryr = ml_failwith("new_definition: Non-variable in LHS pattern")
                t8313_tryd = true
            end
        end
        if !t8313_tryd; rethrow(); end
    end
    l8315_rtm = t8312_tryr
    l8316_def = mk_eq((l8310_lv, l8315_rtm))
    l8317_th1 = new_basic_definition(l8316_def)
    l8324_th2 = t463_g((t8318_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8318_a
        return (t8319_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8319_a
            l8320_ith = t5860_g(t8319_a, t8318_a)
            t8321_ar = concl(l8320_ith)
            t8322_ar = rand(t8321_ar)
            t8323_ar = t5839_g(t8322_ar)
    return TRANS(l8320_ith, t8323_ar)
end
end, l8311_largs, l8317_th1)
    t8325_ar = (((t289_g))(t764_g))(l8301_avs)
    t8326_ar = (((t301_g))(ml_not))(t8325_ar)
    l8327_rvs = t640_g(t8326_ar, l8311_largs)
    t8328_ar = t450_g(t6899_g, l8301_avs, l8324_th2)
    return t450_g(t6899_g, l8327_rvs, t8328_ar)
end
# source drule.ml:590:245991
