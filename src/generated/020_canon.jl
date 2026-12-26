# Generated from HOL Light source `canon.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source canon.ml:16:411198
const t14375_g = let
    t11246_g(t6264_g, PCons(t13764_g, PCons(t11544_g, PCons(t11547_g, PCons(t11550_g, PCons(t11538_g, PCons(t11530_g, PCons(t11533_g, PCons(t11681_g, PCons(t11669_g, PCons(t11693_g, PCons(t11696_g, PCons(t13874_g, PCons(t13885_g, NIL))))))))))))))
end
# source canon.ml:28:411795
const t14376_g = let
    t14377_cell = MLRef(nothing)
    t14378_cell = MLRef(nothing)
    t14377_cell[] = (t14379_a) -> begin
    @nospecialize t14379_a
        return (t14380_a) -> begin
    @nospecialize t14380_a
            l14381_tm = concl(t14379_a)
            t14382_ifr = nothing
            if (((t2139_g))(l14381_tm))
                t14383_lv = t6602_g(t14379_a)
                l14384_th1 = getfield((t14383_lv), 1)
                l14385_th2 = getfield((t14383_lv), 2)
                t14386_ar = (((t14377_cell[]))(l14385_th2))(t14380_a)
                t14382_ifr = (((t14377_cell[]))(l14384_th1))(t14386_ar)
            else
                t14382_ifr = ((((t1541_g))(l14381_tm))(t14379_a))(t14380_a)
            end
    return t14382_ifr
end
end
    t14378_cell[] = (t14387_a) -> begin
    @nospecialize t14387_a
        return (t14388_a) -> begin
    @nospecialize t14388_a
            t14389_ifr = nothing
            if (((t2139_g))(t14388_a))
                t14390_lv = ((t2140_g))(t14388_a)
                l14391_l = getfield((t14390_lv), 1)
                l14392_r = getfield((t14390_lv), 2)
                t14393_ar = (((t14378_cell[]))(t14387_a))(l14392_r)
                t14394_ar = (((t14378_cell[]))(t14387_a))(l14391_l)
                t14389_ifr = (((t6508_g))(t14394_ar))(t14393_ar)
            else
                t14389_ifr = (((t1291_g))(t14387_a))(t14388_a)
            end
    return t14389_ifr
end
end
    (t14395_a) -> begin
    @nospecialize t14395_a
        t14396_lv = dest_eq(t14395_a)
        l14397_p = getfield((t14396_lv), 1)
        l14398_p_ = getfield((t14396_lv), 2)
        t14399_ifr = nothing
        if (ml_eq(l14397_p, l14398_p_))
            t14399_ifr = REFL(l14397_p)
        else
            t14400_ar = ASSUME(l14397_p)
            t14401_ar = (((t14377_cell[]))(t14400_ar))(t1152_g)
            l14402_th = (((t14378_cell[]))(t14401_ar))(l14398_p_)
            t14403_ar = ASSUME(l14398_p_)
            t14404_ar = (((t14377_cell[]))(t14403_ar))(t1152_g)
            l14405_th_ = (((t14378_cell[]))(t14404_ar))(l14397_p)
            t14406_ar = t6670_g(l14405_th_)
            t14407_ar = t6670_g(l14402_th)
            t14399_ifr = (((t6692_g))(t14407_ar))(t14406_ar)
        end
    return t14399_ifr
end
end
# source canon.ml:46:412356
const t14408_g = let
    t14409_ar = t5809_g("~(a \\/ b) ==> ~a")
    t14410_ar = ((t14044_g))(t14409_ar)
    l14411_pth_left = t6678_g(t14410_ar)
    t14412_ar = t5809_g("~(a \\/ b) ==> ~b")
    t14413_ar = ((t14044_g))(t14412_ar)
    l14414_pth_right = t6678_g(t14413_ar)
    t14415_ar = t5809_g("~a ==> ~b ==> ~(a \\/ b)")
    t14416_ar = ((t14044_g))(t14415_ar)
    l14417_pth = t441_g(t6678_g, t14416_ar)
    t14418_ar = t5809_g("(~a <=> ~b) ==> (a <=> b)")
    t14419_ar = ((t14044_g))(t14418_ar)
    l14420_pth_neg = t6678_g(t14419_ar)
    l14421_a_tm = t5809_g("a:bool")
    l14422_b_tm = t5809_g("b:bool")
    l14434_NOT_DISJ_PAIR = (t14423_a) -> begin
    @nospecialize t14423_a
        t14424_ar = concl(t14423_a)
        t14425_ar = rand(t14424_ar)
        t14426_lv = ((t2151_g))(t14425_ar)
        l14427_p = getfield((t14426_lv), 1)
        l14428_q = getfield((t14426_lv), 2)
        l14429_ilist = PCons((l14427_p, l14421_a_tm), PCons((l14428_q, l14422_b_tm), NIL))
        t14430_ar = INST(l14429_ilist, l14414_pth_right)
        t14431_tp = t6468_g(t14423_a, t14430_ar)
        t14432_ar = INST(l14429_ilist, l14411_pth_left)
        t14433_tp = t6468_g(t14423_a, t14432_ar)
    return (t14433_tp, t14431_tp)
end
    l14447_NOT_DISJ = (t14435_a) -> begin
    @nospecialize t14435_a
        return (t14436_a) -> begin
    @nospecialize t14436_a
            t14437_ar = concl(t14436_a)
            t14438_tp = rand(t14437_ar)
            t14439_c = (t14438_tp, l14422_b_tm)
            t14440_c = PCons(t14439_c, NIL)
            t14441_ar = concl(t14435_a)
            t14442_tp = rand(t14441_ar)
            t14443_c = (t14442_tp, l14421_a_tm)
            t14444_ar = PCons(t14443_c, t14440_c)
            l14445_th3 = INST(t14444_ar, l14417_pth)
            t14446_ar = t6468_g(t14436_a, l14445_th3)
    return t6468_g(t14435_a, t14446_ar)
end
end
    t14448_cell = MLRef(nothing)
    t14449_cell = MLRef(nothing)
    t14448_cell[] = (t14450_a) -> begin
    @nospecialize t14450_a
        return (t14451_a) -> begin
    @nospecialize t14451_a
            t14452_ar = concl(t14450_a)
            l14453_tm = rand(t14452_ar)
            t14454_ifr = nothing
            if (((t2150_g))(l14453_tm))
                t14455_lv = ((l14434_NOT_DISJ_PAIR))(t14450_a)
                l14456_th1 = getfield((t14455_lv), 1)
                l14457_th2 = getfield((t14455_lv), 2)
                t14458_ar = (((t14448_cell[]))(l14457_th2))(t14451_a)
                t14454_ifr = (((t14448_cell[]))(l14456_th1))(t14458_ar)
            else
                t14454_ifr = ((((t1541_g))(l14453_tm))(t14450_a))(t14451_a)
            end
    return t14454_ifr
end
end
    t14449_cell[] = (t14459_a) -> begin
    @nospecialize t14459_a
        return (t14460_a) -> begin
    @nospecialize t14460_a
            t14461_ifr = nothing
            if (((t2150_g))(t14460_a))
                t14462_lv = ((t2151_g))(t14460_a)
                l14463_l = getfield((t14462_lv), 1)
                l14464_r = getfield((t14462_lv), 2)
                t14465_ar = (((t14449_cell[]))(t14459_a))(l14464_r)
                t14466_ar = (((t14449_cell[]))(t14459_a))(l14463_l)
                t14461_ifr = (((l14447_NOT_DISJ))(t14466_ar))(t14465_ar)
            else
                t14461_ifr = (((t1291_g))(t14459_a))(t14460_a)
            end
    return t14461_ifr
end
end
    (t14467_a) -> begin
    @nospecialize t14467_a
        t14468_lv = dest_eq(t14467_a)
        l14469_p = getfield((t14468_lv), 1)
        l14470_p_ = getfield((t14468_lv), 2)
        t14471_ifr = nothing
        if (ml_eq(l14469_p, l14470_p_))
            t14471_ifr = REFL(l14469_p)
        else
            t14472_ar = ((t7168_g))(l14469_p)
            t14473_ar = ASSUME(t14472_ar)
            t14474_ar = (((t14448_cell[]))(t14473_ar))(t1152_g)
            l14475_th = (((t14449_cell[]))(t14474_ar))(l14470_p_)
            t14476_ar = ((t7168_g))(l14470_p_)
            t14477_ar = ASSUME(t14476_ar)
            t14478_ar = (((t14448_cell[]))(t14477_ar))(t1152_g)
            l14479_th_ = (((t14449_cell[]))(t14478_ar))(l14469_p)
            t14480_ar = t6670_g(l14479_th_)
            t14481_ar = t6670_g(l14475_th)
            l14482_th1 = (((t6692_g))(t14481_ar))(t14480_ar)
            t14483_ar = INST(PCons((l14469_p, l14421_a_tm), PCons((l14470_p_, l14422_b_tm), NIL)), l14420_pth_neg)
            t14471_ifr = t6468_g(l14482_th1, t14483_ar)
        end
    return t14471_ifr
end
end
# source canon.ml:82:413837
function t14484_g(t14485_a)
    @nospecialize t14485_a
    t14486_ar = ((t2141_g))(t14485_a)
    t14487_ar = t918_g(t14486_ar)
    l14488_tm_ = ((t6506_g))(t14487_ar)
    t14489_ar = mk_eq((t14485_a, l14488_tm_))
    return ((t14376_g))(t14489_ar)
end
# source canon.ml:86:413946
function t14490_g(t14491_a)
    @nospecialize t14491_a
    t14492_ar = ((t2152_g))(t14491_a)
    t14493_ar = t918_g(t14492_ar)
    l14494_tm_ = ((t7042_g))(t14493_ar)
    t14495_ar = mk_eq((t14491_a, l14494_tm_))
    return ((t14408_g))(t14495_ar)
end
# source canon.ml:106:415256
const t14496_g = let
    l14497_and_tm = t5809_g("(/\\)")
    l14498_or_tm = t5809_g("(\\/)")
    l14499_not_tm = t5809_g("(~)")
    t14500_ar = t5809_g("~ ~ p = p")
    l14501_pth_not_not = ((t14044_g))(t14500_ar)
    t14502_ar = t5809_g("~(p /\\ q) <=> ~p \\/ ~q")
    l14503_pth_not_and = ((t14044_g))(t14502_ar)
    t14504_ar = t5809_g("~(p \\/ q) <=> ~p /\\ ~q")
    l14505_pth_not_or = ((t14044_g))(t14504_ar)
    t14506_ar = t5809_g("p ==> q <=> ~p \\/ q")
    l14507_pth_imp = ((t14044_g))(t14506_ar)
    t14508_ar = t5809_g("~(p ==> q) <=> p /\\ ~q")
    l14509_pth_not_imp = ((t14044_g))(t14508_ar)
    t14510_ar = t5809_g("(p <=> q) <=> p /\\ q \\/ ~p /\\ ~q")
    l14511_pth_eq = ((t14044_g))(t14510_ar)
    t14512_ar = t5809_g("~(p <=> q) <=> p /\\ ~q \\/ ~p /\\ q")
    l14513_pth_not_eq = ((t14044_g))(t14512_ar)
    t14514_ar = t5809_g("(p <=> q) <=> (p \\/ ~q) /\\ (~p \\/ q)")
    l14515_pth_eq_ = ((t14044_g))(t14514_ar)
    t14516_ar = t5809_g("~(p <=> q) <=> (p \\/ q) /\\ (~p \\/ ~q)")
    l14517_pth_not_eq_ = ((t14044_g))(t14516_ar)
    t14518_ar = t11320_g(PCons(t11499_g, PCons(t11470_g, NIL)))
    t14519_ar = t11320_g(PCons(t13812_g, PCons(t13844_g, PCons(t7259_g, PCons(t13762_g, PCons(t13766_g, NIL))))))
    t14520_c = ((t6377_g))(t13483_g)
    t14521_ar = PCons(t14520_c, NIL)
    t14522_ar = (((t431_g))(2))(t5977_g)
    t14523_ar = (((t301_g))(t5990_g))(t14522_ar)
    t14524_ar = t11311_g(t14523_ar, t14521_ar)
    t14525_ar = ((t8574_g))(t9267_g)
    t14526_ar = (((t8548_g))(t14525_ar))(t14524_ar)
    t14527_ar = (((t8548_g))(t14526_ar))(t14519_ar)
    t14528_tp = (((t8548_g))(t14527_ar))(t14518_ar)
    t14529_tp = t5809_g("(~((!) P) <=> ?x:A. ~(P x)) /\\\n     (~((?) P) <=> !x:A. ~(P x)) /\\\n     (~((?!) P) <=> (!x:A. ~(P x)) \\/ ?x y. P x /\\ P y /\\ ~(y = x))")
    t14530_ar = (t14529_tp, t14528_tp)
    t14531_lv = t301_g(t6609_g, t9927_g, t14530_ar)
    l14534_pth_not_forall = nothing
    l14533_pth_not_exists = nothing
    l14532_pth_not_exu = nothing
    if (((t14531_lv) isa PCons) && (((getfield((t14531_lv), :tail)) isa PCons) && (((getfield((getfield((t14531_lv), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((t14531_lv), :tail)), :tail)), :tail)) isa PNil))))
        l14534_pth_not_forall = getfield((t14531_lv), :head)
        l14533_pth_not_exists = getfield((getfield((t14531_lv), :tail)), :head)
        l14532_pth_not_exu = getfield((getfield((getfield((t14531_lv), :tail)), :tail)), :head)
    else
        throw(Match_failure("canon.ml", 117, 6))
    end
    t14535_ar = t11320_g(PCons(t11470_g, NIL))
    t14536_ar = t5809_g("a /\\ b ==> c <=> ~a \\/ ~b \\/ c")
    t14537_c = ((t14044_g))(t14536_ar)
    t14538_c = PCons(t14537_c, NIL)
    t14539_ar = PCons(t7259_g, t14538_c)
    t14540_ar = t11320_g(t14539_ar)
    t14541_c = ((t6377_g))(t13483_g)
    t14542_ar = PCons(t14541_c, NIL)
    t14543_ar = (((t301_g))(t5990_g))(t5977_g)
    t14544_ar = t11311_g(t14543_ar, t14542_ar)
    t14545_ar = (((t8548_g))(t14544_ar))(t14540_ar)
    t14546_tp = (((t8548_g))(t14545_ar))(t14535_ar)
    t14547_tp = t5809_g("((?!) P) <=> (?x:A. P x) /\\ !x y. ~(P x) \\/ ~(P y) \\/ (y = x)")
    t14548_ar = (t14547_tp, t14546_tp)
    l14549_pth_exu = t9927_g(t14548_ar)
    l14550_p_tm = t5809_g("p:bool")
    l14551_q_tm = t5809_g("q:bool")
    t14552_cell = MLRef(nothing)
    t14552_cell[] = (t14553_a) -> begin
    @nospecialize t14553_a
        return (t14554_a) -> begin
    @nospecialize t14554_a
            return (t14555_a) -> begin
    @nospecialize t14555_a
                t14556_scrut = t14555_a
                t14557_m = nothing
                t14558_md = false
                if !t14558_md
                    l14559_l = nothing
                    l14560_r = nothing
                    if (((t14556_scrut) isa Application) && (((getfield((t14556_scrut), :fn)) isa Application) && (((getfield((getfield((t14556_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t14556_scrut), :fn)), :fn)), :name)), "/\\")))))
                        l14559_l = getfield((getfield((t14556_scrut), :fn)), :arg)
                        l14560_r = getfield((t14556_scrut), :arg)
                        t14561_lv = ((((t14552_cell[]))(t14553_a))(t14554_a))(l14559_l)
                        l14562_th_lp = getfield((t14561_lv), 1)
                        l14563_th_ln = getfield((t14561_lv), 2)
                        t14564_lv = ((((t14552_cell[]))(t14553_a))(t14554_a))(l14560_r)
                        l14565_th_rp = getfield((t14564_lv), 1)
                        l14566_th_rn = getfield((t14564_lv), 2)
                        t14567_tp = (((t5853_g))(l14498_or_tm))(l14563_th_ln)
                        t14568_ar = (t14567_tp, l14566_th_rn)
                        t14569_ar = MK_COMB(t14568_ar)
                        t14570_ar = INST(PCons((l14559_l, l14550_p_tm), PCons((l14560_r, l14551_q_tm), NIL)), l14503_pth_not_and)
                        t14571_tp = TRANS(t14570_ar, t14569_ar)
                        t14572_tp = (((t5853_g))(l14497_and_tm))(l14562_th_lp)
                        t14573_ar = (t14572_tp, l14565_th_rp)
                        t14574_tp = MK_COMB(t14573_ar)
                        t14557_m = (t14574_tp, t14571_tp)
                        t14558_md = true
                    end
                end
                if !t14558_md
                    l14575_l = nothing
                    l14576_r = nothing
                    if (((t14556_scrut) isa Application) && (((getfield((t14556_scrut), :fn)) isa Application) && (((getfield((getfield((t14556_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t14556_scrut), :fn)), :fn)), :name)), "\\/")))))
                        l14575_l = getfield((getfield((t14556_scrut), :fn)), :arg)
                        l14576_r = getfield((t14556_scrut), :arg)
                        t14577_lv = ((((t14552_cell[]))(t14553_a))(t14554_a))(l14575_l)
                        l14578_th_lp = getfield((t14577_lv), 1)
                        l14579_th_ln = getfield((t14577_lv), 2)
                        t14580_lv = ((((t14552_cell[]))(t14553_a))(t14554_a))(l14576_r)
                        l14581_th_rp = getfield((t14580_lv), 1)
                        l14582_th_rn = getfield((t14580_lv), 2)
                        t14583_tp = (((t5853_g))(l14497_and_tm))(l14579_th_ln)
                        t14584_ar = (t14583_tp, l14582_th_rn)
                        t14585_ar = MK_COMB(t14584_ar)
                        t14586_ar = INST(PCons((l14575_l, l14550_p_tm), PCons((l14576_r, l14551_q_tm), NIL)), l14505_pth_not_or)
                        t14587_tp = TRANS(t14586_ar, t14585_ar)
                        t14588_tp = (((t5853_g))(l14498_or_tm))(l14578_th_lp)
                        t14589_ar = (t14588_tp, l14581_th_rp)
                        t14590_tp = MK_COMB(t14589_ar)
                        t14557_m = (t14590_tp, t14587_tp)
                        t14558_md = true
                    end
                end
                if !t14558_md
                    l14591_l = nothing
                    l14592_r = nothing
                    if (((t14556_scrut) isa Application) && (((getfield((t14556_scrut), :fn)) isa Application) && (((getfield((getfield((t14556_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t14556_scrut), :fn)), :fn)), :name)), "==>")))))
                        l14591_l = getfield((getfield((t14556_scrut), :fn)), :arg)
                        l14592_r = getfield((t14556_scrut), :arg)
                        t14593_lv = ((((t14552_cell[]))(t14553_a))(t14554_a))(l14591_l)
                        l14594_th_lp = getfield((t14593_lv), 1)
                        l14595_th_ln = getfield((t14593_lv), 2)
                        t14596_lv = ((((t14552_cell[]))(t14553_a))(t14554_a))(l14592_r)
                        l14597_th_rp = getfield((t14596_lv), 1)
                        l14598_th_rn = getfield((t14596_lv), 2)
                        t14599_tp = (((t5853_g))(l14497_and_tm))(l14594_th_lp)
                        t14600_ar = (t14599_tp, l14598_th_rn)
                        t14601_ar = MK_COMB(t14600_ar)
                        t14602_ar = INST(PCons((l14591_l, l14550_p_tm), PCons((l14592_r, l14551_q_tm), NIL)), l14509_pth_not_imp)
                        t14603_tp = TRANS(t14602_ar, t14601_ar)
                        t14604_tp = (((t5853_g))(l14498_or_tm))(l14595_th_ln)
                        t14605_ar = (t14604_tp, l14597_th_rp)
                        t14606_ar = MK_COMB(t14605_ar)
                        t14607_ar = INST(PCons((l14591_l, l14550_p_tm), PCons((l14592_r, l14551_q_tm), NIL)), l14507_pth_imp)
                        t14608_tp = TRANS(t14607_ar, t14606_ar)
                        t14557_m = (t14608_tp, t14603_tp)
                        t14558_md = true
                    end
                end
                if !t14558_md
                    l14609_l = nothing
                    l14610_r = nothing
                    if (((t14556_scrut) isa Application) && (((getfield((t14556_scrut), :fn)) isa Application) && (((getfield((getfield((t14556_scrut), :fn)), :fn)) isa Constant) && ((ml_equal((getfield((getfield((getfield((t14556_scrut), :fn)), :fn)), :name)), "=")) && (((getfield((getfield((getfield((t14556_scrut), :fn)), :fn)), :ty)) isa TypeApplication) && ((ml_equal((getfield((getfield((getfield((getfield((t14556_scrut), :fn)), :fn)), :ty)), :name)), "fun")) && (((ml_tyarg_list((getfield((getfield((getfield((t14556_scrut), :fn)), :fn)), :ty)))) isa PCons) && (((getfield((ml_tyarg_list((getfield((getfield((getfield((t14556_scrut), :fn)), :fn)), :ty)))), :head)) isa TypeApplication) && (ml_equal((getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((t14556_scrut), :fn)), :fn)), :ty)))), :head)), :name)), "bool"))))))))))
                        l14609_l = getfield((getfield((t14556_scrut), :fn)), :arg)
                        l14610_r = getfield((t14556_scrut), :arg)
                        t14611_lv = ((((t14552_cell[]))(t14553_a))(t14554_a))(l14609_l)
                        l14612_th_lp = getfield((t14611_lv), 1)
                        l14613_th_ln = getfield((t14611_lv), 2)
                        t14614_lv = ((((t14552_cell[]))(t14553_a))(t14554_a))(l14610_r)
                        l14615_th_rp = getfield((t14614_lv), 1)
                        l14616_th_rn = getfield((t14614_lv), 2)
                        t14617_ifr = nothing
                        if (t14553_a)
                            t14618_tp = (((t5853_g))(l14498_or_tm))(l14613_th_ln)
                            t14619_ar = (t14618_tp, l14616_th_rn)
                            t14620_tp = MK_COMB(t14619_ar)
                            t14621_tp = (((t5853_g))(l14498_or_tm))(l14612_th_lp)
                            t14622_ar = (t14621_tp, l14615_th_rp)
                            t14623_ar = MK_COMB(t14622_ar)
                            t14624_tp = (((t5853_g))(l14497_and_tm))(t14623_ar)
                            t14625_ar = (t14624_tp, t14620_tp)
                            t14626_ar = MK_COMB(t14625_ar)
                            t14627_ar = INST(PCons((l14609_l, l14550_p_tm), PCons((l14610_r, l14551_q_tm), NIL)), l14517_pth_not_eq_)
                            t14628_tp = TRANS(t14627_ar, t14626_ar)
                            t14629_tp = (((t5853_g))(l14498_or_tm))(l14613_th_ln)
                            t14630_ar = (t14629_tp, l14615_th_rp)
                            t14631_tp = MK_COMB(t14630_ar)
                            t14632_tp = (((t5853_g))(l14498_or_tm))(l14612_th_lp)
                            t14633_ar = (t14632_tp, l14616_th_rn)
                            t14634_ar = MK_COMB(t14633_ar)
                            t14635_tp = (((t5853_g))(l14497_and_tm))(t14634_ar)
                            t14636_ar = (t14635_tp, t14631_tp)
                            t14637_ar = MK_COMB(t14636_ar)
                            t14638_ar = INST(PCons((l14609_l, l14550_p_tm), PCons((l14610_r, l14551_q_tm), NIL)), l14515_pth_eq_)
                            t14639_tp = TRANS(t14638_ar, t14637_ar)
                            t14617_ifr = (t14639_tp, t14628_tp)
                        else
                            t14640_tp = (((t5853_g))(l14497_and_tm))(l14613_th_ln)
                            t14641_ar = (t14640_tp, l14615_th_rp)
                            t14642_tp = MK_COMB(t14641_ar)
                            t14643_tp = (((t5853_g))(l14497_and_tm))(l14612_th_lp)
                            t14644_ar = (t14643_tp, l14616_th_rn)
                            t14645_ar = MK_COMB(t14644_ar)
                            t14646_tp = (((t5853_g))(l14498_or_tm))(t14645_ar)
                            t14647_ar = (t14646_tp, t14642_tp)
                            t14648_ar = MK_COMB(t14647_ar)
                            t14649_ar = INST(PCons((l14609_l, l14550_p_tm), PCons((l14610_r, l14551_q_tm), NIL)), l14513_pth_not_eq)
                            t14650_tp = TRANS(t14649_ar, t14648_ar)
                            t14651_tp = (((t5853_g))(l14497_and_tm))(l14613_th_ln)
                            t14652_ar = (t14651_tp, l14616_th_rn)
                            t14653_tp = MK_COMB(t14652_ar)
                            t14654_tp = (((t5853_g))(l14497_and_tm))(l14612_th_lp)
                            t14655_ar = (t14654_tp, l14615_th_rp)
                            t14656_ar = MK_COMB(t14655_ar)
                            t14657_tp = (((t5853_g))(l14498_or_tm))(t14656_ar)
                            t14658_ar = (t14657_tp, t14653_tp)
                            t14659_ar = MK_COMB(t14658_ar)
                            t14660_ar = INST(PCons((l14609_l, l14550_p_tm), PCons((l14610_r, l14551_q_tm), NIL)), l14511_pth_eq)
                            t14661_tp = TRANS(t14660_ar, t14659_ar)
                            t14617_ifr = (t14661_tp, t14650_tp)
                        end
                        t14557_m = t14617_ifr
                        t14558_md = true
                    end
                end
                if !t14558_md
                    l14663_q = nothing
                    l14662_ty = nothing
                    l14666_bod = nothing
                    l14664_x = nothing
                    l14665_t = nothing
                    if (((t14556_scrut) isa Application) && ((((getfield((t14556_scrut), :fn)) isa Constant) && ((ml_equal((getfield((getfield((t14556_scrut), :fn)), :name)), "!")) && (((getfield((getfield((t14556_scrut), :fn)), :ty)) isa TypeApplication) && ((ml_equal((getfield((getfield((getfield((t14556_scrut), :fn)), :ty)), :name)), "fun")) && (((ml_tyarg_list((getfield((getfield((t14556_scrut), :fn)), :ty)))) isa PCons) && (((getfield((ml_tyarg_list((getfield((getfield((t14556_scrut), :fn)), :ty)))), :head)) isa TypeApplication) && ((ml_equal((getfield((getfield((ml_tyarg_list((getfield((getfield((t14556_scrut), :fn)), :ty)))), :head)), :name)), "fun")) && ((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((t14556_scrut), :fn)), :ty)))), :head)))) isa PCons)))))))) && ((getfield((t14556_scrut), :arg)) isa Abstraction)))
                        l14663_q = getfield((t14556_scrut), :fn)
                        l14662_ty = getfield((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((t14556_scrut), :fn)), :ty)))), :head)))), :head)
                        l14666_bod = getfield((t14556_scrut), :arg)
                        l14664_x = getfield((getfield((t14556_scrut), :arg)), :binder)
                        l14665_t = getfield((getfield((t14556_scrut), :arg)), :body)
                        t14667_lv = ((((t14552_cell[]))(true))(t14554_a))(l14665_t)
                        l14668_th_p = getfield((t14667_lv), 1)
                        l14669_th_n = getfield((t14667_lv), 2)
                        t14670_ar = INST_TYPE(PCons((l14662_ty, aty), NIL), l14534_pth_not_forall)
                        t14671_tp = mk_fun_ty(l14662_ty, bool_ty)
                        t14672_ar = ("P", t14671_tp)
                        t14673_tp = mk_var(t14672_ar)
                        t14674_c = (l14666_bod, t14673_tp)
                        t14675_ar = PCons(t14674_c, NIL)
                        l14676_th1 = INST(t14675_ar, t14670_ar)
                        t14677_ar = mk_comb((l14666_bod, l14664_x))
                        t14678_ar = BETA(t14677_ar)
                        t14679_ar = (((t5853_g))(l14499_not_tm))(t14678_ar)
                        l14680_th2 = TRANS(t14679_ar, l14669_th_n)
                        t14681_ar = (((t7337_g))(l14664_x))(l14680_th2)
                        t14682_tp = TRANS(l14676_th1, t14681_ar)
                        t14683_ar = ABS(l14664_x, l14668_th_p)
                        t14684_tp = (((t5853_g))(l14663_q))(t14683_ar)
                        t14557_m = (t14684_tp, t14682_tp)
                        t14558_md = true
                    end
                end
                if !t14558_md
                    l14686_q = nothing
                    l14685_ty = nothing
                    l14689_bod = nothing
                    l14687_x = nothing
                    l14688_t = nothing
                    if (((t14556_scrut) isa Application) && ((((getfield((t14556_scrut), :fn)) isa Constant) && ((ml_equal((getfield((getfield((t14556_scrut), :fn)), :name)), "?")) && (((getfield((getfield((t14556_scrut), :fn)), :ty)) isa TypeApplication) && ((ml_equal((getfield((getfield((getfield((t14556_scrut), :fn)), :ty)), :name)), "fun")) && (((ml_tyarg_list((getfield((getfield((t14556_scrut), :fn)), :ty)))) isa PCons) && (((getfield((ml_tyarg_list((getfield((getfield((t14556_scrut), :fn)), :ty)))), :head)) isa TypeApplication) && ((ml_equal((getfield((getfield((ml_tyarg_list((getfield((getfield((t14556_scrut), :fn)), :ty)))), :head)), :name)), "fun")) && ((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((t14556_scrut), :fn)), :ty)))), :head)))) isa PCons)))))))) && ((getfield((t14556_scrut), :arg)) isa Abstraction)))
                        l14686_q = getfield((t14556_scrut), :fn)
                        l14685_ty = getfield((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((t14556_scrut), :fn)), :ty)))), :head)))), :head)
                        l14689_bod = getfield((t14556_scrut), :arg)
                        l14687_x = getfield((getfield((t14556_scrut), :arg)), :binder)
                        l14688_t = getfield((getfield((t14556_scrut), :arg)), :body)
                        t14690_lv = ((((t14552_cell[]))(t14553_a))(t14554_a))(l14688_t)
                        l14691_th_p = getfield((t14690_lv), 1)
                        l14692_th_n = getfield((t14690_lv), 2)
                        t14693_ar = INST_TYPE(PCons((l14685_ty, aty), NIL), l14533_pth_not_exists)
                        t14694_tp = mk_fun_ty(l14685_ty, bool_ty)
                        t14695_ar = ("P", t14694_tp)
                        t14696_tp = mk_var(t14695_ar)
                        t14697_c = (l14689_bod, t14696_tp)
                        t14698_ar = PCons(t14697_c, NIL)
                        l14699_th1 = INST(t14698_ar, t14693_ar)
                        t14700_ar = mk_comb((l14689_bod, l14687_x))
                        t14701_ar = BETA(t14700_ar)
                        t14702_ar = (((t5853_g))(l14499_not_tm))(t14701_ar)
                        l14703_th2 = TRANS(t14702_ar, l14692_th_n)
                        t14704_ar = (((t7328_g))(l14687_x))(l14703_th2)
                        t14705_tp = TRANS(l14699_th1, t14704_ar)
                        t14706_ar = ABS(l14687_x, l14691_th_p)
                        t14707_tp = (((t5853_g))(l14686_q))(t14706_ar)
                        t14557_m = (t14707_tp, t14705_tp)
                        t14558_md = true
                    end
                end
                if !t14558_md
                    l14708_ty = nothing
                    l14711_bod = nothing
                    l14709_x = nothing
                    l14710_t = nothing
                    if (((t14556_scrut) isa Application) && ((((getfield((t14556_scrut), :fn)) isa Constant) && ((ml_equal((getfield((getfield((t14556_scrut), :fn)), :name)), "?!")) && (((getfield((getfield((t14556_scrut), :fn)), :ty)) isa TypeApplication) && ((ml_equal((getfield((getfield((getfield((t14556_scrut), :fn)), :ty)), :name)), "fun")) && (((ml_tyarg_list((getfield((getfield((t14556_scrut), :fn)), :ty)))) isa PCons) && (((getfield((ml_tyarg_list((getfield((getfield((t14556_scrut), :fn)), :ty)))), :head)) isa TypeApplication) && ((ml_equal((getfield((getfield((ml_tyarg_list((getfield((getfield((t14556_scrut), :fn)), :ty)))), :head)), :name)), "fun")) && ((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((t14556_scrut), :fn)), :ty)))), :head)))) isa PCons)))))))) && ((getfield((t14556_scrut), :arg)) isa Abstraction)))
                        l14708_ty = getfield((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((t14556_scrut), :fn)), :ty)))), :head)))), :head)
                        l14711_bod = getfield((t14556_scrut), :arg)
                        l14709_x = getfield((getfield((t14556_scrut), :arg)), :binder)
                        l14710_t = getfield((getfield((t14556_scrut), :arg)), :body)
                        t14712_c = frees(l14710_t)
                        t14713_ar = PCons(l14709_x, t14712_c)
                        l14714_y = variant(t14713_ar, l14709_x)
                        t14715_lv = ((((t14552_cell[]))(t14553_a))(t14554_a))(l14710_t)
                        l14716_th_p = getfield((t14715_lv), 1)
                        l14717_th_n = getfield((t14715_lv), 2)
                        l14718_eq = mk_eq((l14714_y, l14709_x))
                        t14719_lv = ((t14554_a))(l14718_eq)
                        l14720_eth_p = getfield((t14719_lv), 1)
                        l14721_eth_n = getfield((t14719_lv), 2)
                        t14722_ar = mk_comb((l14711_bod, l14709_x))
                        l14723_bth = BETA(t14722_ar)
                        t14724_ar = mk_comb((l14711_bod, l14714_y))
                        l14725_bth_ = t5839_g(t14724_ar)
                        l14726_th_p_ = INST(PCons((l14714_y, l14709_x), NIL), l14716_th_p)
                        l14727_th_n_ = INST(PCons((l14714_y, l14709_x), NIL), l14717_th_n)
                        t14728_ar = INST_TYPE(PCons((l14708_ty, aty), NIL), l14549_pth_exu)
                        t14729_tp = mk_fun_ty(l14708_ty, bool_ty)
                        t14730_ar = ("P", t14729_tp)
                        t14731_tp = mk_var(t14730_ar)
                        t14732_c = (l14711_bod, t14731_tp)
                        t14733_ar = PCons(t14732_c, NIL)
                        l14734_th1 = INST(t14733_ar, t14728_ar)
                        t14735_ar = INST_TYPE(PCons((l14708_ty, aty), NIL), l14532_pth_not_exu)
                        t14736_tp = mk_fun_ty(l14708_ty, bool_ty)
                        t14737_ar = ("P", t14736_tp)
                        t14738_tp = mk_var(t14737_ar)
                        t14739_c = (l14711_bod, t14738_tp)
                        t14740_ar = PCons(t14739_c, NIL)
                        l14741_th1_ = INST(t14740_ar, t14735_ar)
                        t14742_ar = (((t5853_g))(l14499_not_tm))(l14725_bth_)
                        t14743_ar = TRANS(t14742_ar, l14727_th_n_)
                        t14744_tp = (((t5853_g))(l14498_or_tm))(t14743_ar)
                        t14745_ar = (t14744_tp, l14720_eth_p)
                        t14746_tp = MK_COMB(t14745_ar)
                        t14747_ar = (((t5853_g))(l14499_not_tm))(l14723_bth)
                        t14748_ar = TRANS(t14747_ar, l14717_th_n)
                        t14749_tp = (((t5853_g))(l14498_or_tm))(t14748_ar)
                        t14750_ar = (t14749_tp, t14746_tp)
                        t14751_ar = MK_COMB(t14750_ar)
                        t14752_ar = (((t7328_g))(l14714_y))(t14751_ar)
                        t14753_tp = (((t7328_g))(l14709_x))(t14752_ar)
                        t14754_ar = TRANS(l14723_bth, l14716_th_p)
                        t14755_ar = (((t7337_g))(l14709_x))(t14754_ar)
                        t14756_tp = (((t5853_g))(l14497_and_tm))(t14755_ar)
                        t14757_ar = (t14756_tp, t14753_tp)
                        l14758_th2 = MK_COMB(t14757_ar)
                        t14759_ar = TRANS(l14725_bth_, l14726_th_p_)
                        t14760_tp = (((t5853_g))(l14497_and_tm))(t14759_ar)
                        t14761_ar = (t14760_tp, l14721_eth_n)
                        t14762_tp = MK_COMB(t14761_ar)
                        t14763_ar = TRANS(l14723_bth, l14716_th_p)
                        t14764_tp = (((t5853_g))(l14497_and_tm))(t14763_ar)
                        t14765_ar = (t14764_tp, t14762_tp)
                        t14766_ar = MK_COMB(t14765_ar)
                        t14767_ar = (((t7337_g))(l14714_y))(t14766_ar)
                        t14768_tp = (((t7337_g))(l14709_x))(t14767_ar)
                        t14769_ar = (((t5853_g))(l14499_not_tm))(l14723_bth)
                        t14770_ar = TRANS(t14769_ar, l14717_th_n)
                        t14771_ar = (((t7328_g))(l14709_x))(t14770_ar)
                        t14772_tp = (((t5853_g))(l14498_or_tm))(t14771_ar)
                        t14773_ar = (t14772_tp, t14768_tp)
                        l14774_th2_ = MK_COMB(t14773_ar)
                        t14775_tp = TRANS(l14741_th1_, l14774_th2_)
                        t14776_tp = TRANS(l14734_th1, l14758_th2)
                        t14557_m = (t14776_tp, t14775_tp)
                        t14558_md = true
                    end
                end
                if !t14558_md
                    l14777_t = nothing
                    if (((t14556_scrut) isa Application) && (((getfield((t14556_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t14556_scrut), :fn)), :name)), "~"))))
                        l14777_t = getfield((t14556_scrut), :arg)
                        t14778_lv = ((((t14552_cell[]))(t14553_a))(t14554_a))(l14777_t)
                        l14779_th1 = getfield((t14778_lv), 1)
                        l14780_th2 = getfield((t14778_lv), 2)
                        t14781_ar = INST(PCons((l14777_t, l14550_p_tm), NIL), l14501_pth_not_not)
                        t14782_tp = TRANS(t14781_ar, l14779_th1)
                        t14557_m = (l14780_th2, t14782_tp)
                        t14558_md = true
                    end
                end
                if !t14558_md
                    t14783_tryr = nothing
                    try
                        t14783_tryr = ((t14554_a))(t14555_a)
                    catch t14785_exn
                        if !(t14785_exn isa MLException); rethrow(); end
                        t14784_tryd = false
                        if !t14784_tryd
                            if ((t14785_exn) isa HolError)
                                t14786_ar = ((t7168_g))(t14555_a)
                                t14787_tp = REFL(t14786_ar)
                                t14788_tp = REFL(t14555_a)
                                t14783_tryr = (t14788_tp, t14787_tp)
                                t14784_tryd = true
                            end
                        end
                        if !t14784_tryd; rethrow(); end
                    end
                    t14557_m = t14783_tryr
                    t14558_md = true
                end
                if !t14558_md
                    throw(Match_failure("canon.ml", 134, 4))
                end
    return t14557_m
end
end
end
    t14789_cell = MLRef(nothing)
    t14790_cell = MLRef(nothing)
    t14789_cell[] = (t14791_a) -> begin
    @nospecialize t14791_a
        return (t14792_a) -> begin
    @nospecialize t14792_a
            l14795_baseconvs = t14792_a
            l14793_base1 = getfield((t14792_a), 1)
            l14794_base2 = getfield((t14792_a), 2)
            return (t14796_a) -> begin
    @nospecialize t14796_a
                t14797_scrut = t14796_a
                t14798_m = nothing
                t14799_md = false
                if !t14799_md
                    l14800_l = nothing
                    l14801_r = nothing
                    if (((t14797_scrut) isa Application) && (((getfield((t14797_scrut), :fn)) isa Application) && (((getfield((getfield((t14797_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t14797_scrut), :fn)), :fn)), :name)), "/\\")))))
                        l14800_l = getfield((getfield((t14797_scrut), :fn)), :arg)
                        l14801_r = getfield((t14797_scrut), :arg)
                        l14802_th_lp = ((((t14789_cell[]))(t14791_a))(l14795_baseconvs))(l14800_l)
                        l14803_th_rp = ((((t14789_cell[]))(t14791_a))(l14795_baseconvs))(l14801_r)
                        t14804_tp = (((t5853_g))(l14497_and_tm))(l14802_th_lp)
                        t14805_ar = (t14804_tp, l14803_th_rp)
                        t14798_m = MK_COMB(t14805_ar)
                        t14799_md = true
                    end
                end
                if !t14799_md
                    l14806_l = nothing
                    l14807_r = nothing
                    if (((t14797_scrut) isa Application) && (((getfield((t14797_scrut), :fn)) isa Application) && (((getfield((getfield((t14797_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t14797_scrut), :fn)), :fn)), :name)), "\\/")))))
                        l14806_l = getfield((getfield((t14797_scrut), :fn)), :arg)
                        l14807_r = getfield((t14797_scrut), :arg)
                        l14808_th_lp = ((((t14789_cell[]))(t14791_a))(l14795_baseconvs))(l14806_l)
                        l14809_th_rp = ((((t14789_cell[]))(t14791_a))(l14795_baseconvs))(l14807_r)
                        t14810_tp = (((t5853_g))(l14498_or_tm))(l14808_th_lp)
                        t14811_ar = (t14810_tp, l14809_th_rp)
                        t14798_m = MK_COMB(t14811_ar)
                        t14799_md = true
                    end
                end
                if !t14799_md
                    l14812_l = nothing
                    l14813_r = nothing
                    if (((t14797_scrut) isa Application) && (((getfield((t14797_scrut), :fn)) isa Application) && (((getfield((getfield((t14797_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t14797_scrut), :fn)), :fn)), :name)), "==>")))))
                        l14812_l = getfield((getfield((t14797_scrut), :fn)), :arg)
                        l14813_r = getfield((t14797_scrut), :arg)
                        l14814_th_ln = ((((t14790_cell[]))(t14791_a))(l14795_baseconvs))(l14812_l)
                        l14815_th_rp = ((((t14789_cell[]))(t14791_a))(l14795_baseconvs))(l14813_r)
                        t14816_tp = (((t5853_g))(l14498_or_tm))(l14814_th_ln)
                        t14817_ar = (t14816_tp, l14815_th_rp)
                        t14818_ar = MK_COMB(t14817_ar)
                        t14819_ar = INST(PCons((l14812_l, l14550_p_tm), PCons((l14813_r, l14551_q_tm), NIL)), l14507_pth_imp)
                        t14798_m = TRANS(t14819_ar, t14818_ar)
                        t14799_md = true
                    end
                end
                if !t14799_md
                    l14820_l = nothing
                    l14821_r = nothing
                    if (((t14797_scrut) isa Application) && (((getfield((t14797_scrut), :fn)) isa Application) && (((getfield((getfield((t14797_scrut), :fn)), :fn)) isa Constant) && ((ml_equal((getfield((getfield((getfield((t14797_scrut), :fn)), :fn)), :name)), "=")) && (((getfield((getfield((getfield((t14797_scrut), :fn)), :fn)), :ty)) isa TypeApplication) && ((ml_equal((getfield((getfield((getfield((getfield((t14797_scrut), :fn)), :fn)), :ty)), :name)), "fun")) && (((ml_tyarg_list((getfield((getfield((getfield((t14797_scrut), :fn)), :fn)), :ty)))) isa PCons) && (((getfield((ml_tyarg_list((getfield((getfield((getfield((t14797_scrut), :fn)), :fn)), :ty)))), :head)) isa TypeApplication) && (ml_equal((getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((t14797_scrut), :fn)), :fn)), :ty)))), :head)), :name)), "bool"))))))))))
                        l14820_l = getfield((getfield((t14797_scrut), :fn)), :arg)
                        l14821_r = getfield((t14797_scrut), :arg)
                        t14822_lv = ((((t14552_cell[]))(t14791_a))(l14794_base2))(l14820_l)
                        l14823_th_lp = getfield((t14822_lv), 1)
                        l14824_th_ln = getfield((t14822_lv), 2)
                        t14825_lv = ((((t14552_cell[]))(t14791_a))(l14794_base2))(l14821_r)
                        l14826_th_rp = getfield((t14825_lv), 1)
                        l14827_th_rn = getfield((t14825_lv), 2)
                        t14828_ifr = nothing
                        if (t14791_a)
                            t14829_tp = (((t5853_g))(l14498_or_tm))(l14824_th_ln)
                            t14830_ar = (t14829_tp, l14826_th_rp)
                            t14831_tp = MK_COMB(t14830_ar)
                            t14832_tp = (((t5853_g))(l14498_or_tm))(l14823_th_lp)
                            t14833_ar = (t14832_tp, l14827_th_rn)
                            t14834_ar = MK_COMB(t14833_ar)
                            t14835_tp = (((t5853_g))(l14497_and_tm))(t14834_ar)
                            t14836_ar = (t14835_tp, t14831_tp)
                            t14837_ar = MK_COMB(t14836_ar)
                            t14838_ar = INST(PCons((l14820_l, l14550_p_tm), PCons((l14821_r, l14551_q_tm), NIL)), l14515_pth_eq_)
                            t14828_ifr = TRANS(t14838_ar, t14837_ar)
                        else
                            t14839_tp = (((t5853_g))(l14497_and_tm))(l14824_th_ln)
                            t14840_ar = (t14839_tp, l14827_th_rn)
                            t14841_tp = MK_COMB(t14840_ar)
                            t14842_tp = (((t5853_g))(l14497_and_tm))(l14823_th_lp)
                            t14843_ar = (t14842_tp, l14826_th_rp)
                            t14844_ar = MK_COMB(t14843_ar)
                            t14845_tp = (((t5853_g))(l14498_or_tm))(t14844_ar)
                            t14846_ar = (t14845_tp, t14841_tp)
                            t14847_ar = MK_COMB(t14846_ar)
                            t14848_ar = INST(PCons((l14820_l, l14550_p_tm), PCons((l14821_r, l14551_q_tm), NIL)), l14511_pth_eq)
                            t14828_ifr = TRANS(t14848_ar, t14847_ar)
                        end
                        t14798_m = t14828_ifr
                        t14799_md = true
                    end
                end
                if !t14799_md
                    l14850_q = nothing
                    l14849_ty = nothing
                    l14851_x = nothing
                    l14852_t = nothing
                    if (((t14797_scrut) isa Application) && ((((getfield((t14797_scrut), :fn)) isa Constant) && ((ml_equal((getfield((getfield((t14797_scrut), :fn)), :name)), "!")) && (((getfield((getfield((t14797_scrut), :fn)), :ty)) isa TypeApplication) && ((ml_equal((getfield((getfield((getfield((t14797_scrut), :fn)), :ty)), :name)), "fun")) && (((ml_tyarg_list((getfield((getfield((t14797_scrut), :fn)), :ty)))) isa PCons) && (((getfield((ml_tyarg_list((getfield((getfield((t14797_scrut), :fn)), :ty)))), :head)) isa TypeApplication) && ((ml_equal((getfield((getfield((ml_tyarg_list((getfield((getfield((t14797_scrut), :fn)), :ty)))), :head)), :name)), "fun")) && ((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((t14797_scrut), :fn)), :ty)))), :head)))) isa PCons)))))))) && ((getfield((t14797_scrut), :arg)) isa Abstraction)))
                        l14850_q = getfield((t14797_scrut), :fn)
                        l14849_ty = getfield((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((t14797_scrut), :fn)), :ty)))), :head)))), :head)
                        l14851_x = getfield((getfield((t14797_scrut), :arg)), :binder)
                        l14852_t = getfield((getfield((t14797_scrut), :arg)), :body)
                        l14853_th_p = ((((t14789_cell[]))(true))(l14795_baseconvs))(l14852_t)
                        t14854_ar = ABS(l14851_x, l14853_th_p)
                        t14798_m = (((t5853_g))(l14850_q))(t14854_ar)
                        t14799_md = true
                    end
                end
                if !t14799_md
                    l14856_q = nothing
                    l14855_ty = nothing
                    l14857_x = nothing
                    l14858_t = nothing
                    if (((t14797_scrut) isa Application) && ((((getfield((t14797_scrut), :fn)) isa Constant) && ((ml_equal((getfield((getfield((t14797_scrut), :fn)), :name)), "?")) && (((getfield((getfield((t14797_scrut), :fn)), :ty)) isa TypeApplication) && ((ml_equal((getfield((getfield((getfield((t14797_scrut), :fn)), :ty)), :name)), "fun")) && (((ml_tyarg_list((getfield((getfield((t14797_scrut), :fn)), :ty)))) isa PCons) && (((getfield((ml_tyarg_list((getfield((getfield((t14797_scrut), :fn)), :ty)))), :head)) isa TypeApplication) && ((ml_equal((getfield((getfield((ml_tyarg_list((getfield((getfield((t14797_scrut), :fn)), :ty)))), :head)), :name)), "fun")) && ((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((t14797_scrut), :fn)), :ty)))), :head)))) isa PCons)))))))) && ((getfield((t14797_scrut), :arg)) isa Abstraction)))
                        l14856_q = getfield((t14797_scrut), :fn)
                        l14855_ty = getfield((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((t14797_scrut), :fn)), :ty)))), :head)))), :head)
                        l14857_x = getfield((getfield((t14797_scrut), :arg)), :binder)
                        l14858_t = getfield((getfield((t14797_scrut), :arg)), :body)
                        l14859_th_p = ((((t14789_cell[]))(t14791_a))(l14795_baseconvs))(l14858_t)
                        t14860_ar = ABS(l14857_x, l14859_th_p)
                        t14798_m = (((t5853_g))(l14856_q))(t14860_ar)
                        t14799_md = true
                    end
                end
                if !t14799_md
                    l14861_ty = nothing
                    l14864_bod = nothing
                    l14862_x = nothing
                    l14863_t = nothing
                    if (((t14797_scrut) isa Application) && ((((getfield((t14797_scrut), :fn)) isa Constant) && ((ml_equal((getfield((getfield((t14797_scrut), :fn)), :name)), "?!")) && (((getfield((getfield((t14797_scrut), :fn)), :ty)) isa TypeApplication) && ((ml_equal((getfield((getfield((getfield((t14797_scrut), :fn)), :ty)), :name)), "fun")) && (((ml_tyarg_list((getfield((getfield((t14797_scrut), :fn)), :ty)))) isa PCons) && (((getfield((ml_tyarg_list((getfield((getfield((t14797_scrut), :fn)), :ty)))), :head)) isa TypeApplication) && ((ml_equal((getfield((getfield((ml_tyarg_list((getfield((getfield((t14797_scrut), :fn)), :ty)))), :head)), :name)), "fun")) && ((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((t14797_scrut), :fn)), :ty)))), :head)))) isa PCons)))))))) && ((getfield((t14797_scrut), :arg)) isa Abstraction)))
                        l14861_ty = getfield((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((t14797_scrut), :fn)), :ty)))), :head)))), :head)
                        l14864_bod = getfield((t14797_scrut), :arg)
                        l14862_x = getfield((getfield((t14797_scrut), :arg)), :binder)
                        l14863_t = getfield((getfield((t14797_scrut), :arg)), :body)
                        t14865_c = frees(l14863_t)
                        t14866_ar = PCons(l14862_x, t14865_c)
                        l14867_y = variant(t14866_ar, l14862_x)
                        t14868_lv = ((((t14552_cell[]))(t14791_a))(l14794_base2))(l14863_t)
                        l14869_th_p = getfield((t14868_lv), 1)
                        l14870_th_n = getfield((t14868_lv), 2)
                        l14871_eq = mk_eq((l14867_y, l14862_x))
                        t14872_lv = ((l14794_base2))(l14871_eq)
                        l14873_eth_p = getfield((t14872_lv), 1)
                        l14874_eth_n = getfield((t14872_lv), 2)
                        t14875_ar = mk_comb((l14864_bod, l14862_x))
                        l14876_bth = BETA(t14875_ar)
                        t14877_ar = mk_comb((l14864_bod, l14867_y))
                        l14878_bth_ = t5839_g(t14877_ar)
                        l14879_th_n_ = INST(PCons((l14867_y, l14862_x), NIL), l14870_th_n)
                        t14880_ar = INST_TYPE(PCons((l14861_ty, aty), NIL), l14549_pth_exu)
                        t14881_tp = mk_fun_ty(l14861_ty, bool_ty)
                        t14882_ar = ("P", t14881_tp)
                        t14883_tp = mk_var(t14882_ar)
                        t14884_c = (l14864_bod, t14883_tp)
                        t14885_ar = PCons(t14884_c, NIL)
                        l14886_th1 = INST(t14885_ar, t14880_ar)
                        t14887_ar = (((t5853_g))(l14499_not_tm))(l14878_bth_)
                        t14888_ar = TRANS(t14887_ar, l14879_th_n_)
                        t14889_tp = (((t5853_g))(l14498_or_tm))(t14888_ar)
                        t14890_ar = (t14889_tp, l14873_eth_p)
                        t14891_tp = MK_COMB(t14890_ar)
                        t14892_ar = (((t5853_g))(l14499_not_tm))(l14876_bth)
                        t14893_ar = TRANS(t14892_ar, l14870_th_n)
                        t14894_tp = (((t5853_g))(l14498_or_tm))(t14893_ar)
                        t14895_ar = (t14894_tp, t14891_tp)
                        t14896_ar = MK_COMB(t14895_ar)
                        t14897_ar = (((t7328_g))(l14867_y))(t14896_ar)
                        t14898_tp = (((t7328_g))(l14862_x))(t14897_ar)
                        t14899_ar = TRANS(l14876_bth, l14869_th_p)
                        t14900_ar = (((t7337_g))(l14862_x))(t14899_ar)
                        t14901_tp = (((t5853_g))(l14497_and_tm))(t14900_ar)
                        t14902_ar = (t14901_tp, t14898_tp)
                        l14903_th2 = MK_COMB(t14902_ar)
                        t14798_m = TRANS(l14886_th1, l14903_th2)
                        t14799_md = true
                    end
                end
                if !t14799_md
                    l14904_t = nothing
                    if (((t14797_scrut) isa Application) && (((getfield((t14797_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t14797_scrut), :fn)), :name)), "~"))))
                        l14904_t = getfield((t14797_scrut), :arg)
                        t14798_m = ((((t14790_cell[]))(t14791_a))(l14795_baseconvs))(l14904_t)
                        t14799_md = true
                    end
                end
                if !t14799_md
                    t14905_tryr = nothing
                    try
                        t14905_tryr = ((l14793_base1))(t14796_a)
                    catch t14907_exn
                        if !(t14907_exn isa MLException); rethrow(); end
                        t14906_tryd = false
                        if !t14906_tryd
                            if ((t14907_exn) isa HolError)
                                t14905_tryr = REFL(t14796_a)
                                t14906_tryd = true
                            end
                        end
                        if !t14906_tryd; rethrow(); end
                    end
                    t14798_m = t14905_tryr
                    t14799_md = true
                end
                if !t14799_md
                    throw(Match_failure("canon.ml", 222, 4))
                end
    return t14798_m
end
end
end
    t14790_cell[] = (t14908_a) -> begin
    @nospecialize t14908_a
        return (t14909_a) -> begin
    @nospecialize t14909_a
            l14912_baseconvs = t14909_a
            l14910_base1 = getfield((t14909_a), 1)
            l14911_base2 = getfield((t14909_a), 2)
            return (t14913_a) -> begin
    @nospecialize t14913_a
                t14914_scrut = t14913_a
                t14915_m = nothing
                t14916_md = false
                if !t14916_md
                    l14917_l = nothing
                    l14918_r = nothing
                    if (((t14914_scrut) isa Application) && (((getfield((t14914_scrut), :fn)) isa Application) && (((getfield((getfield((t14914_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t14914_scrut), :fn)), :fn)), :name)), "/\\")))))
                        l14917_l = getfield((getfield((t14914_scrut), :fn)), :arg)
                        l14918_r = getfield((t14914_scrut), :arg)
                        l14919_th_ln = ((((t14790_cell[]))(t14908_a))(l14912_baseconvs))(l14917_l)
                        l14920_th_rn = ((((t14790_cell[]))(t14908_a))(l14912_baseconvs))(l14918_r)
                        t14921_tp = (((t5853_g))(l14498_or_tm))(l14919_th_ln)
                        t14922_ar = (t14921_tp, l14920_th_rn)
                        t14923_ar = MK_COMB(t14922_ar)
                        t14924_ar = INST(PCons((l14917_l, l14550_p_tm), PCons((l14918_r, l14551_q_tm), NIL)), l14503_pth_not_and)
                        t14915_m = TRANS(t14924_ar, t14923_ar)
                        t14916_md = true
                    end
                end
                if !t14916_md
                    l14925_l = nothing
                    l14926_r = nothing
                    if (((t14914_scrut) isa Application) && (((getfield((t14914_scrut), :fn)) isa Application) && (((getfield((getfield((t14914_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t14914_scrut), :fn)), :fn)), :name)), "\\/")))))
                        l14925_l = getfield((getfield((t14914_scrut), :fn)), :arg)
                        l14926_r = getfield((t14914_scrut), :arg)
                        l14927_th_ln = ((((t14790_cell[]))(t14908_a))(l14912_baseconvs))(l14925_l)
                        l14928_th_rn = ((((t14790_cell[]))(t14908_a))(l14912_baseconvs))(l14926_r)
                        t14929_tp = (((t5853_g))(l14497_and_tm))(l14927_th_ln)
                        t14930_ar = (t14929_tp, l14928_th_rn)
                        t14931_ar = MK_COMB(t14930_ar)
                        t14932_ar = INST(PCons((l14925_l, l14550_p_tm), PCons((l14926_r, l14551_q_tm), NIL)), l14505_pth_not_or)
                        t14915_m = TRANS(t14932_ar, t14931_ar)
                        t14916_md = true
                    end
                end
                if !t14916_md
                    l14933_l = nothing
                    l14934_r = nothing
                    if (((t14914_scrut) isa Application) && (((getfield((t14914_scrut), :fn)) isa Application) && (((getfield((getfield((t14914_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t14914_scrut), :fn)), :fn)), :name)), "==>")))))
                        l14933_l = getfield((getfield((t14914_scrut), :fn)), :arg)
                        l14934_r = getfield((t14914_scrut), :arg)
                        l14935_th_lp = ((((t14789_cell[]))(t14908_a))(l14912_baseconvs))(l14933_l)
                        l14936_th_rn = ((((t14790_cell[]))(t14908_a))(l14912_baseconvs))(l14934_r)
                        t14937_tp = (((t5853_g))(l14497_and_tm))(l14935_th_lp)
                        t14938_ar = (t14937_tp, l14936_th_rn)
                        t14939_ar = MK_COMB(t14938_ar)
                        t14940_ar = INST(PCons((l14933_l, l14550_p_tm), PCons((l14934_r, l14551_q_tm), NIL)), l14509_pth_not_imp)
                        t14915_m = TRANS(t14940_ar, t14939_ar)
                        t14916_md = true
                    end
                end
                if !t14916_md
                    l14941_l = nothing
                    l14942_r = nothing
                    if (((t14914_scrut) isa Application) && (((getfield((t14914_scrut), :fn)) isa Application) && (((getfield((getfield((t14914_scrut), :fn)), :fn)) isa Constant) && ((ml_equal((getfield((getfield((getfield((t14914_scrut), :fn)), :fn)), :name)), "=")) && (((getfield((getfield((getfield((t14914_scrut), :fn)), :fn)), :ty)) isa TypeApplication) && ((ml_equal((getfield((getfield((getfield((getfield((t14914_scrut), :fn)), :fn)), :ty)), :name)), "fun")) && (((ml_tyarg_list((getfield((getfield((getfield((t14914_scrut), :fn)), :fn)), :ty)))) isa PCons) && (((getfield((ml_tyarg_list((getfield((getfield((getfield((t14914_scrut), :fn)), :fn)), :ty)))), :head)) isa TypeApplication) && (ml_equal((getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((t14914_scrut), :fn)), :fn)), :ty)))), :head)), :name)), "bool"))))))))))
                        l14941_l = getfield((getfield((t14914_scrut), :fn)), :arg)
                        l14942_r = getfield((t14914_scrut), :arg)
                        t14943_lv = ((((t14552_cell[]))(t14908_a))(l14911_base2))(l14941_l)
                        l14944_th_lp = getfield((t14943_lv), 1)
                        l14945_th_ln = getfield((t14943_lv), 2)
                        t14946_lv = ((((t14552_cell[]))(t14908_a))(l14911_base2))(l14942_r)
                        l14947_th_rp = getfield((t14946_lv), 1)
                        l14948_th_rn = getfield((t14946_lv), 2)
                        t14949_ifr = nothing
                        if (t14908_a)
                            t14950_tp = (((t5853_g))(l14498_or_tm))(l14945_th_ln)
                            t14951_ar = (t14950_tp, l14948_th_rn)
                            t14952_tp = MK_COMB(t14951_ar)
                            t14953_tp = (((t5853_g))(l14498_or_tm))(l14944_th_lp)
                            t14954_ar = (t14953_tp, l14947_th_rp)
                            t14955_ar = MK_COMB(t14954_ar)
                            t14956_tp = (((t5853_g))(l14497_and_tm))(t14955_ar)
                            t14957_ar = (t14956_tp, t14952_tp)
                            t14958_ar = MK_COMB(t14957_ar)
                            t14959_ar = INST(PCons((l14941_l, l14550_p_tm), PCons((l14942_r, l14551_q_tm), NIL)), l14517_pth_not_eq_)
                            t14949_ifr = TRANS(t14959_ar, t14958_ar)
                        else
                            t14960_tp = (((t5853_g))(l14497_and_tm))(l14945_th_ln)
                            t14961_ar = (t14960_tp, l14947_th_rp)
                            t14962_tp = MK_COMB(t14961_ar)
                            t14963_tp = (((t5853_g))(l14497_and_tm))(l14944_th_lp)
                            t14964_ar = (t14963_tp, l14948_th_rn)
                            t14965_ar = MK_COMB(t14964_ar)
                            t14966_tp = (((t5853_g))(l14498_or_tm))(t14965_ar)
                            t14967_ar = (t14966_tp, t14962_tp)
                            t14968_ar = MK_COMB(t14967_ar)
                            t14969_ar = INST(PCons((l14941_l, l14550_p_tm), PCons((l14942_r, l14551_q_tm), NIL)), l14513_pth_not_eq)
                            t14949_ifr = TRANS(t14969_ar, t14968_ar)
                        end
                        t14915_m = t14949_ifr
                        t14916_md = true
                    end
                end
                if !t14916_md
                    l14970_ty = nothing
                    l14973_bod = nothing
                    l14971_x = nothing
                    l14972_t = nothing
                    if (((t14914_scrut) isa Application) && ((((getfield((t14914_scrut), :fn)) isa Constant) && ((ml_equal((getfield((getfield((t14914_scrut), :fn)), :name)), "!")) && (((getfield((getfield((t14914_scrut), :fn)), :ty)) isa TypeApplication) && ((ml_equal((getfield((getfield((getfield((t14914_scrut), :fn)), :ty)), :name)), "fun")) && (((ml_tyarg_list((getfield((getfield((t14914_scrut), :fn)), :ty)))) isa PCons) && (((getfield((ml_tyarg_list((getfield((getfield((t14914_scrut), :fn)), :ty)))), :head)) isa TypeApplication) && ((ml_equal((getfield((getfield((ml_tyarg_list((getfield((getfield((t14914_scrut), :fn)), :ty)))), :head)), :name)), "fun")) && ((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((t14914_scrut), :fn)), :ty)))), :head)))) isa PCons)))))))) && ((getfield((t14914_scrut), :arg)) isa Abstraction)))
                        l14970_ty = getfield((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((t14914_scrut), :fn)), :ty)))), :head)))), :head)
                        l14973_bod = getfield((t14914_scrut), :arg)
                        l14971_x = getfield((getfield((t14914_scrut), :arg)), :binder)
                        l14972_t = getfield((getfield((t14914_scrut), :arg)), :body)
                        l14974_th_n = ((((t14790_cell[]))(t14908_a))(l14912_baseconvs))(l14972_t)
                        t14975_ar = INST_TYPE(PCons((l14970_ty, aty), NIL), l14534_pth_not_forall)
                        t14976_tp = mk_fun_ty(l14970_ty, bool_ty)
                        t14977_ar = ("P", t14976_tp)
                        t14978_tp = mk_var(t14977_ar)
                        t14979_c = (l14973_bod, t14978_tp)
                        t14980_ar = PCons(t14979_c, NIL)
                        l14981_th1 = INST(t14980_ar, t14975_ar)
                        t14982_ar = mk_comb((l14973_bod, l14971_x))
                        t14983_ar = BETA(t14982_ar)
                        t14984_ar = (((t5853_g))(l14499_not_tm))(t14983_ar)
                        l14985_th2 = TRANS(t14984_ar, l14974_th_n)
                        t14986_ar = (((t7337_g))(l14971_x))(l14985_th2)
                        t14915_m = TRANS(l14981_th1, t14986_ar)
                        t14916_md = true
                    end
                end
                if !t14916_md
                    l14987_ty = nothing
                    l14990_bod = nothing
                    l14988_x = nothing
                    l14989_t = nothing
                    if (((t14914_scrut) isa Application) && ((((getfield((t14914_scrut), :fn)) isa Constant) && ((ml_equal((getfield((getfield((t14914_scrut), :fn)), :name)), "?")) && (((getfield((getfield((t14914_scrut), :fn)), :ty)) isa TypeApplication) && ((ml_equal((getfield((getfield((getfield((t14914_scrut), :fn)), :ty)), :name)), "fun")) && (((ml_tyarg_list((getfield((getfield((t14914_scrut), :fn)), :ty)))) isa PCons) && (((getfield((ml_tyarg_list((getfield((getfield((t14914_scrut), :fn)), :ty)))), :head)) isa TypeApplication) && ((ml_equal((getfield((getfield((ml_tyarg_list((getfield((getfield((t14914_scrut), :fn)), :ty)))), :head)), :name)), "fun")) && ((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((t14914_scrut), :fn)), :ty)))), :head)))) isa PCons)))))))) && ((getfield((t14914_scrut), :arg)) isa Abstraction)))
                        l14987_ty = getfield((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((t14914_scrut), :fn)), :ty)))), :head)))), :head)
                        l14990_bod = getfield((t14914_scrut), :arg)
                        l14988_x = getfield((getfield((t14914_scrut), :arg)), :binder)
                        l14989_t = getfield((getfield((t14914_scrut), :arg)), :body)
                        l14991_th_n = ((((t14790_cell[]))(true))(l14912_baseconvs))(l14989_t)
                        t14992_ar = INST_TYPE(PCons((l14987_ty, aty), NIL), l14533_pth_not_exists)
                        t14993_tp = mk_fun_ty(l14987_ty, bool_ty)
                        t14994_ar = ("P", t14993_tp)
                        t14995_tp = mk_var(t14994_ar)
                        t14996_c = (l14990_bod, t14995_tp)
                        t14997_ar = PCons(t14996_c, NIL)
                        l14998_th1 = INST(t14997_ar, t14992_ar)
                        t14999_ar = mk_comb((l14990_bod, l14988_x))
                        t15000_ar = BETA(t14999_ar)
                        t15001_ar = (((t5853_g))(l14499_not_tm))(t15000_ar)
                        l15002_th2 = TRANS(t15001_ar, l14991_th_n)
                        t15003_ar = (((t7328_g))(l14988_x))(l15002_th2)
                        t14915_m = TRANS(l14998_th1, t15003_ar)
                        t14916_md = true
                    end
                end
                if !t14916_md
                    l15004_ty = nothing
                    l15007_bod = nothing
                    l15005_x = nothing
                    l15006_t = nothing
                    if (((t14914_scrut) isa Application) && ((((getfield((t14914_scrut), :fn)) isa Constant) && ((ml_equal((getfield((getfield((t14914_scrut), :fn)), :name)), "?!")) && (((getfield((getfield((t14914_scrut), :fn)), :ty)) isa TypeApplication) && ((ml_equal((getfield((getfield((getfield((t14914_scrut), :fn)), :ty)), :name)), "fun")) && (((ml_tyarg_list((getfield((getfield((t14914_scrut), :fn)), :ty)))) isa PCons) && (((getfield((ml_tyarg_list((getfield((getfield((t14914_scrut), :fn)), :ty)))), :head)) isa TypeApplication) && ((ml_equal((getfield((getfield((ml_tyarg_list((getfield((getfield((t14914_scrut), :fn)), :ty)))), :head)), :name)), "fun")) && ((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((t14914_scrut), :fn)), :ty)))), :head)))) isa PCons)))))))) && ((getfield((t14914_scrut), :arg)) isa Abstraction)))
                        l15004_ty = getfield((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((t14914_scrut), :fn)), :ty)))), :head)))), :head)
                        l15007_bod = getfield((t14914_scrut), :arg)
                        l15005_x = getfield((getfield((t14914_scrut), :arg)), :binder)
                        l15006_t = getfield((getfield((t14914_scrut), :arg)), :body)
                        t15008_c = frees(l15006_t)
                        t15009_ar = PCons(l15005_x, t15008_c)
                        l15010_y = variant(t15009_ar, l15005_x)
                        t15011_lv = ((((t14552_cell[]))(t14908_a))(l14911_base2))(l15006_t)
                        l15012_th_p = getfield((t15011_lv), 1)
                        l15013_th_n = getfield((t15011_lv), 2)
                        l15014_eq = mk_eq((l15010_y, l15005_x))
                        t15015_lv = ((l14911_base2))(l15014_eq)
                        l15016_eth_p = getfield((t15015_lv), 1)
                        l15017_eth_n = getfield((t15015_lv), 2)
                        t15018_ar = mk_comb((l15007_bod, l15005_x))
                        l15019_bth = BETA(t15018_ar)
                        t15020_ar = mk_comb((l15007_bod, l15010_y))
                        l15021_bth_ = t5839_g(t15020_ar)
                        l15022_th_p_ = INST(PCons((l15010_y, l15005_x), NIL), l15012_th_p)
                        t15023_ar = INST_TYPE(PCons((l15004_ty, aty), NIL), l14532_pth_not_exu)
                        t15024_tp = mk_fun_ty(l15004_ty, bool_ty)
                        t15025_ar = ("P", t15024_tp)
                        t15026_tp = mk_var(t15025_ar)
                        t15027_c = (l15007_bod, t15026_tp)
                        t15028_ar = PCons(t15027_c, NIL)
                        l15029_th1_ = INST(t15028_ar, t15023_ar)
                        t15030_ar = TRANS(l15021_bth_, l15022_th_p_)
                        t15031_tp = (((t5853_g))(l14497_and_tm))(t15030_ar)
                        t15032_ar = (t15031_tp, l15017_eth_n)
                        t15033_tp = MK_COMB(t15032_ar)
                        t15034_ar = TRANS(l15019_bth, l15012_th_p)
                        t15035_tp = (((t5853_g))(l14497_and_tm))(t15034_ar)
                        t15036_ar = (t15035_tp, t15033_tp)
                        t15037_ar = MK_COMB(t15036_ar)
                        t15038_ar = (((t7337_g))(l15010_y))(t15037_ar)
                        t15039_tp = (((t7337_g))(l15005_x))(t15038_ar)
                        t15040_ar = (((t5853_g))(l14499_not_tm))(l15019_bth)
                        t15041_ar = TRANS(t15040_ar, l15013_th_n)
                        t15042_ar = (((t7328_g))(l15005_x))(t15041_ar)
                        t15043_tp = (((t5853_g))(l14498_or_tm))(t15042_ar)
                        t15044_ar = (t15043_tp, t15039_tp)
                        l15045_th2_ = MK_COMB(t15044_ar)
                        t14915_m = TRANS(l15029_th1_, l15045_th2_)
                        t14916_md = true
                    end
                end
                if !t14916_md
                    l15046_t = nothing
                    if (((t14914_scrut) isa Application) && (((getfield((t14914_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t14914_scrut), :fn)), :name)), "~"))))
                        l15046_t = getfield((t14914_scrut), :arg)
                        l15047_th1 = ((((t14789_cell[]))(t14908_a))(l14912_baseconvs))(l15046_t)
                        t15048_ar = INST(PCons((l15046_t, l14550_p_tm), NIL), l14501_pth_not_not)
                        t14915_m = TRANS(t15048_ar, l15047_th1)
                        t14916_md = true
                    end
                end
                if !t14916_md
                    l15049_tm_ = ((t7168_g))(t14913_a)
                    t15050_tryr = nothing
                    try
                        t15050_tryr = ((l14910_base1))(l15049_tm_)
                    catch t15052_exn
                        if !(t15052_exn isa MLException); rethrow(); end
                        t15051_tryd = false
                        if !t15051_tryd
                            if ((t15052_exn) isa HolError)
                                t15050_tryr = REFL(l15049_tm_)
                                t15051_tryd = true
                            end
                        end
                        if !t15051_tryd; rethrow(); end
                    end
                    t14915_m = t15050_tryr
                    t14916_md = true
                end
                if !t14916_md
                    throw(Match_failure("canon.ml", 278, 4))
                end
    return t14915_m
end
end
end
    t14789_cell[]
end
# source canon.ml:348:427319
const t15053_g = let
    (((t14496_g))(false))((t5918_g, (t15054_a) -> begin
    @nospecialize t15054_a
        t15055_ar = ((t7168_g))(t15054_a)
        t15056_tp = REFL(t15055_ar)
        t15057_tp = REFL(t15054_a)
    return (t15057_tp, t15056_tp)
end))
end
# source canon.ml:351:427408
const t15058_g = let
    (((t14496_g))(true))((t5918_g, (t15059_a) -> begin
    @nospecialize t15059_a
        t15060_ar = ((t7168_g))(t15059_a)
        t15061_tp = REFL(t15060_ar)
        t15062_tp = REFL(t15059_a)
    return (t15062_tp, t15061_tp)
end))
end
# source canon.ml:358:427738
const t15063_g = let
    t15064_ar = t11246_g(t6263_g, PCons(t11705_g, PCons(t11702_g, PCons(t11684_g, PCons(t11690_g, PCons(t11687_g, PCons(t14127_g, NIL)))))))
    t15065_ar = t11246_g(t6264_g, PCons(t11681_g, PCons(t11693_g, PCons(t11696_g, PCons(t11669_g, PCons(t13874_g, PCons(t13885_g, PCons(t11530_g, PCons(t11533_g, NIL)))))))))
    (((t5919_g))(t15065_ar))(t15064_ar)
end
# source canon.ml:375:428360
const t15066_g = let
    t11246_g(t6263_g, PCons(t11672_g, PCons(t11675_g, PCons(t11678_g, PCons(t13896_g, PCons(t13901_g, PCons(t11684_g, PCons(t11687_g, PCons(t11690_g, PCons(t11702_g, PCons(t11705_g, NIL)))))))))))
end
# source canon.ml:392:429349
const t15067_initres = let
    t15068_ar = t5809_g("a /\\ (b \\/ c) <=> a /\\ b \\/ a /\\ c")
    l15069_pth1 = ((t14044_g))(t15068_ar)
    t15070_ar = t5809_g("(a \\/ b) /\\ c <=> a /\\ c \\/ b /\\ c")
    l15071_pth2 = ((t14044_g))(t15070_ar)
    l15072_a_tm = t5809_g("a:bool")
    l15073_b_tm = t5809_g("b:bool")
    l15074_c_tm = t5809_g("c:bool")
    t15075_cell = MLRef(nothing)
    t15075_cell[] = (t15076_a) -> begin
    @nospecialize t15076_a
        t15077_scrut = t15076_a
        t15078_m = nothing
        t15079_md = false
        if !t15079_md
            l15080_a = nothing
            l15081_b = nothing
            l15082_c = nothing
            if (((t15077_scrut) isa Application) && ((((getfield((t15077_scrut), :fn)) isa Application) && (((getfield((getfield((t15077_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t15077_scrut), :fn)), :fn)), :name)), "/\\")))) && (((getfield((t15077_scrut), :arg)) isa Application) && (((getfield((getfield((t15077_scrut), :arg)), :fn)) isa Application) && (((getfield((getfield((getfield((t15077_scrut), :arg)), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t15077_scrut), :arg)), :fn)), :fn)), :name)), "\\/")))))))
                l15080_a = getfield((getfield((t15077_scrut), :fn)), :arg)
                l15081_b = getfield((getfield((getfield((t15077_scrut), :arg)), :fn)), :arg)
                l15082_c = getfield((getfield((t15077_scrut), :arg)), :arg)
                l15083_th = INST(PCons((l15080_a, l15072_a_tm), PCons((l15081_b, l15073_b_tm), PCons((l15082_c, l15074_c_tm), NIL))), l15069_pth1)
                t15084_ar = concl(l15083_th)
                t15085_ar = rand(t15084_ar)
                t15086_ar = t6067_g(t15075_cell[], t15085_ar)
                t15078_m = TRANS(l15083_th, t15086_ar)
                t15079_md = true
            end
        end
        if !t15079_md
            l15087_a = nothing
            l15088_b = nothing
            l15089_c = nothing
            if (((t15077_scrut) isa Application) && (((getfield((t15077_scrut), :fn)) isa Application) && ((((getfield((getfield((t15077_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t15077_scrut), :fn)), :fn)), :name)), "/\\"))) && (((getfield((getfield((t15077_scrut), :fn)), :arg)) isa Application) && (((getfield((getfield((getfield((t15077_scrut), :fn)), :arg)), :fn)) isa Application) && (((getfield((getfield((getfield((getfield((t15077_scrut), :fn)), :arg)), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((getfield((t15077_scrut), :fn)), :arg)), :fn)), :fn)), :name)), "\\/"))))))))
                l15087_a = getfield((getfield((getfield((getfield((t15077_scrut), :fn)), :arg)), :fn)), :arg)
                l15088_b = getfield((getfield((getfield((t15077_scrut), :fn)), :arg)), :arg)
                l15089_c = getfield((t15077_scrut), :arg)
                l15090_th = INST(PCons((l15087_a, l15072_a_tm), PCons((l15088_b, l15073_b_tm), PCons((l15089_c, l15074_c_tm), NIL))), l15071_pth2)
                t15091_ar = concl(l15090_th)
                t15092_ar = rand(t15091_ar)
                t15093_ar = t6067_g(t15075_cell[], t15092_ar)
                t15078_m = TRANS(l15090_th, t15093_ar)
                t15079_md = true
            end
        end
        if !t15079_md
            t15078_m = REFL(t15076_a)
            t15079_md = true
        end
        if !t15079_md
            throw(Match_failure("canon.ml", 397, 4))
        end
    return t15078_m
end
    t15094_ar = t5809_g("(\\/)")
    t15095_ar = (((t6266_g))(t15094_ar))(t14484_g)
    l15096_strengthen = (((t5919_g))(t15095_ar))(t14490_g)
    t15097_cell = MLRef(nothing)
    t15098_cell = MLRef(nothing)
    t15099_cell = MLRef(nothing)
    t15097_cell[] = (t15100_a) -> begin
    @nospecialize t15100_a
        t15101_scrut = t15100_a
        t15102_m = nothing
        t15103_md = false
        if !t15103_md
            if (((t15101_scrut) isa Application) && ((((getfield((t15101_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t15101_scrut), :fn)), :name)), "!"))) && ((getfield((t15101_scrut), :arg)) isa Abstraction)))
                t15102_m = t6052_g(t15097_cell[], t15100_a)
                t15103_md = true
            elseif (((t15101_scrut) isa Application) && ((((getfield((t15101_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t15101_scrut), :fn)), :name)), "?"))) && ((getfield((t15101_scrut), :arg)) isa Abstraction)))
                t15102_m = t6052_g(t15097_cell[], t15100_a)
                t15103_md = true
            end
        end
        if !t15103_md
            if (((t15101_scrut) isa Application) && (((getfield((t15101_scrut), :fn)) isa Application) && (((getfield((getfield((t15101_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t15101_scrut), :fn)), :fn)), :name)), "\\/")))))
                t15102_m = t6067_g(t15097_cell[], t15100_a)
                t15103_md = true
            end
        end
        if !t15103_md
            l15104_op = nothing
            l15105_l = nothing
            l15106_r = nothing
            if (((t15101_scrut) isa Application) && (((getfield((t15101_scrut), :fn)) isa Application) && (((getfield((getfield((t15101_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t15101_scrut), :fn)), :fn)), :name)), "/\\")))))
                l15104_op = getfield((getfield((t15101_scrut), :fn)), :fn)
                l15105_l = getfield((getfield((t15101_scrut), :fn)), :arg)
                l15106_r = getfield((t15101_scrut), :arg)
                t15107_tp = ((t15097_cell[]))(l15106_r)
                t15108_ar = ((t15097_cell[]))(l15105_l)
                t15109_tp = (((t5853_g))(l15104_op))(t15108_ar)
                t15110_ar = (t15109_tp, t15107_tp)
                l15111_th = MK_COMB(t15110_ar)
                t15112_ar = concl(l15111_th)
                t15113_ar = rand(t15112_ar)
                t15114_ar = ((t15075_cell[]))(t15113_ar)
                t15102_m = TRANS(l15111_th, t15114_ar)
                t15103_md = true
            end
        end
        if !t15103_md
            t15102_m = REFL(t15100_a)
            t15103_md = true
        end
        if !t15103_md
            throw(Match_failure("canon.ml", 408, 4))
        end
    return t15102_m
end
    t15098_cell[] = (t15115_a) -> begin
    @nospecialize t15115_a
        t15116_scrut = t15115_a
        t15117_m = nothing
        t15118_md = false
        if !t15118_md
            if (((t15116_scrut) isa Application) && ((((getfield((t15116_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t15116_scrut), :fn)), :name)), "!"))) && ((getfield((t15116_scrut), :arg)) isa Abstraction)))
                t15117_m = t6052_g(t15099_cell[], t15115_a)
                t15118_md = true
            elseif (((t15116_scrut) isa Application) && ((((getfield((t15116_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t15116_scrut), :fn)), :name)), "?"))) && ((getfield((t15116_scrut), :arg)) isa Abstraction)))
                t15117_m = t6052_g(t15099_cell[], t15115_a)
                t15118_md = true
            end
        end
        if !t15118_md
            if (((t15116_scrut) isa Application) && (((getfield((t15116_scrut), :fn)) isa Application) && (((getfield((getfield((t15116_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t15116_scrut), :fn)), :fn)), :name)), "\\/")))))
                t15117_m = t6067_g(t15098_cell[], t15115_a)
                t15118_md = true
            end
        end
        if !t15118_md
            l15119_op = nothing
            l15120_l = nothing
            l15121_r = nothing
            if (((t15116_scrut) isa Application) && (((getfield((t15116_scrut), :fn)) isa Application) && (((getfield((getfield((t15116_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t15116_scrut), :fn)), :fn)), :name)), "/\\")))))
                l15119_op = getfield((getfield((t15116_scrut), :fn)), :fn)
                l15120_l = getfield((getfield((t15116_scrut), :fn)), :arg)
                l15121_r = getfield((t15116_scrut), :arg)
                t15122_tp = ((t15098_cell[]))(l15121_r)
                t15123_ar = ((t15098_cell[]))(l15120_l)
                t15124_tp = (((t5853_g))(l15119_op))(t15123_ar)
                t15125_ar = (t15124_tp, t15122_tp)
                l15126_th = MK_COMB(t15125_ar)
                t15127_ar = concl(l15126_th)
                t15128_ar = rand(t15127_ar)
                t15129_ar = ((t15075_cell[]))(t15128_ar)
                t15117_m = TRANS(l15126_th, t15129_ar)
                t15118_md = true
            end
        end
        if !t15118_md
            t15117_m = REFL(t15115_a)
            t15118_md = true
        end
        if !t15118_md
            throw(Match_failure("canon.ml", 417, 4))
        end
    return t15117_m
end
    t15099_cell[] = (t15130_a) -> begin
    @nospecialize t15130_a
        l15131_th = ((t15098_cell[]))(t15130_a)
        t15132_ar = concl(l15131_th)
        t15133_ar = rand(t15132_ar)
        t15134_ar = ((l15096_strengthen))(t15133_ar)
    return TRANS(l15131_th, t15134_ar)
end
    t15135_lv = (t15097_cell[], t15099_cell[])
    l15136_WEAK_DNF_CONV = getfield((t15135_lv), 1)
    l15137_DNF_CONV = getfield((t15135_lv), 2)
    (l15136_WEAK_DNF_CONV, l15137_DNF_CONV)
end
const t15138_g = getfield(t15067_initres, 1)
const t15139_g = getfield(t15067_initres, 2)
# source canon.ml:434:431207
const t15140_initres = let
    t15141_ar = t5809_g("a \\/ (b /\\ c) <=> (a \\/ b) /\\ (a \\/ c)")
    l15142_pth1 = ((t14044_g))(t15141_ar)
    t15143_ar = t5809_g("(a /\\ b) \\/ c <=> (a \\/ c) /\\ (b \\/ c)")
    l15144_pth2 = ((t14044_g))(t15143_ar)
    l15145_a_tm = t5809_g("a:bool")
    l15146_b_tm = t5809_g("b:bool")
    l15147_c_tm = t5809_g("c:bool")
    t15148_cell = MLRef(nothing)
    t15148_cell[] = (t15149_a) -> begin
    @nospecialize t15149_a
        t15150_scrut = t15149_a
        t15151_m = nothing
        t15152_md = false
        if !t15152_md
            l15153_a = nothing
            l15154_b = nothing
            l15155_c = nothing
            if (((t15150_scrut) isa Application) && ((((getfield((t15150_scrut), :fn)) isa Application) && (((getfield((getfield((t15150_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t15150_scrut), :fn)), :fn)), :name)), "\\/")))) && (((getfield((t15150_scrut), :arg)) isa Application) && (((getfield((getfield((t15150_scrut), :arg)), :fn)) isa Application) && (((getfield((getfield((getfield((t15150_scrut), :arg)), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t15150_scrut), :arg)), :fn)), :fn)), :name)), "/\\")))))))
                l15153_a = getfield((getfield((t15150_scrut), :fn)), :arg)
                l15154_b = getfield((getfield((getfield((t15150_scrut), :arg)), :fn)), :arg)
                l15155_c = getfield((getfield((t15150_scrut), :arg)), :arg)
                l15156_th = INST(PCons((l15153_a, l15145_a_tm), PCons((l15154_b, l15146_b_tm), PCons((l15155_c, l15147_c_tm), NIL))), l15142_pth1)
                t15157_ar = concl(l15156_th)
                t15158_ar = rand(t15157_ar)
                t15159_ar = t6067_g(t15148_cell[], t15158_ar)
                t15151_m = TRANS(l15156_th, t15159_ar)
                t15152_md = true
            end
        end
        if !t15152_md
            l15160_a = nothing
            l15161_b = nothing
            l15162_c = nothing
            if (((t15150_scrut) isa Application) && (((getfield((t15150_scrut), :fn)) isa Application) && ((((getfield((getfield((t15150_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t15150_scrut), :fn)), :fn)), :name)), "\\/"))) && (((getfield((getfield((t15150_scrut), :fn)), :arg)) isa Application) && (((getfield((getfield((getfield((t15150_scrut), :fn)), :arg)), :fn)) isa Application) && (((getfield((getfield((getfield((getfield((t15150_scrut), :fn)), :arg)), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((getfield((t15150_scrut), :fn)), :arg)), :fn)), :fn)), :name)), "/\\"))))))))
                l15160_a = getfield((getfield((getfield((getfield((t15150_scrut), :fn)), :arg)), :fn)), :arg)
                l15161_b = getfield((getfield((getfield((t15150_scrut), :fn)), :arg)), :arg)
                l15162_c = getfield((t15150_scrut), :arg)
                l15163_th = INST(PCons((l15160_a, l15145_a_tm), PCons((l15161_b, l15146_b_tm), PCons((l15162_c, l15147_c_tm), NIL))), l15144_pth2)
                t15164_ar = concl(l15163_th)
                t15165_ar = rand(t15164_ar)
                t15166_ar = t6067_g(t15148_cell[], t15165_ar)
                t15151_m = TRANS(l15163_th, t15166_ar)
                t15152_md = true
            end
        end
        if !t15152_md
            t15151_m = REFL(t15149_a)
            t15152_md = true
        end
        if !t15152_md
            throw(Match_failure("canon.ml", 439, 4))
        end
    return t15151_m
end
    t15167_ar = t5809_g("(/\\)")
    t15168_ar = (((t6266_g))(t15167_ar))(t14490_g)
    l15169_strengthen = (((t5919_g))(t15168_ar))(t14484_g)
    t15170_cell = MLRef(nothing)
    t15171_cell = MLRef(nothing)
    t15172_cell = MLRef(nothing)
    t15170_cell[] = (t15173_a) -> begin
    @nospecialize t15173_a
        t15174_scrut = t15173_a
        t15175_m = nothing
        t15176_md = false
        if !t15176_md
            if (((t15174_scrut) isa Application) && ((((getfield((t15174_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t15174_scrut), :fn)), :name)), "!"))) && ((getfield((t15174_scrut), :arg)) isa Abstraction)))
                t15175_m = t6052_g(t15170_cell[], t15173_a)
                t15176_md = true
            elseif (((t15174_scrut) isa Application) && ((((getfield((t15174_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t15174_scrut), :fn)), :name)), "?"))) && ((getfield((t15174_scrut), :arg)) isa Abstraction)))
                t15175_m = t6052_g(t15170_cell[], t15173_a)
                t15176_md = true
            end
        end
        if !t15176_md
            if (((t15174_scrut) isa Application) && (((getfield((t15174_scrut), :fn)) isa Application) && (((getfield((getfield((t15174_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t15174_scrut), :fn)), :fn)), :name)), "/\\")))))
                t15175_m = t6067_g(t15170_cell[], t15173_a)
                t15176_md = true
            end
        end
        if !t15176_md
            l15177_op = nothing
            l15178_l = nothing
            l15179_r = nothing
            if (((t15174_scrut) isa Application) && (((getfield((t15174_scrut), :fn)) isa Application) && (((getfield((getfield((t15174_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t15174_scrut), :fn)), :fn)), :name)), "\\/")))))
                l15177_op = getfield((getfield((t15174_scrut), :fn)), :fn)
                l15178_l = getfield((getfield((t15174_scrut), :fn)), :arg)
                l15179_r = getfield((t15174_scrut), :arg)
                t15180_tp = ((t15170_cell[]))(l15179_r)
                t15181_ar = ((t15170_cell[]))(l15178_l)
                t15182_tp = (((t5853_g))(l15177_op))(t15181_ar)
                t15183_ar = (t15182_tp, t15180_tp)
                l15184_th = MK_COMB(t15183_ar)
                t15185_ar = concl(l15184_th)
                t15186_ar = rand(t15185_ar)
                t15187_ar = ((t15148_cell[]))(t15186_ar)
                t15175_m = TRANS(l15184_th, t15187_ar)
                t15176_md = true
            end
        end
        if !t15176_md
            t15175_m = REFL(t15173_a)
            t15176_md = true
        end
        if !t15176_md
            throw(Match_failure("canon.ml", 450, 4))
        end
    return t15175_m
end
    t15171_cell[] = (t15188_a) -> begin
    @nospecialize t15188_a
        t15189_scrut = t15188_a
        t15190_m = nothing
        t15191_md = false
        if !t15191_md
            if (((t15189_scrut) isa Application) && ((((getfield((t15189_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t15189_scrut), :fn)), :name)), "!"))) && ((getfield((t15189_scrut), :arg)) isa Abstraction)))
                t15190_m = t6052_g(t15172_cell[], t15188_a)
                t15191_md = true
            elseif (((t15189_scrut) isa Application) && ((((getfield((t15189_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t15189_scrut), :fn)), :name)), "?"))) && ((getfield((t15189_scrut), :arg)) isa Abstraction)))
                t15190_m = t6052_g(t15172_cell[], t15188_a)
                t15191_md = true
            end
        end
        if !t15191_md
            if (((t15189_scrut) isa Application) && (((getfield((t15189_scrut), :fn)) isa Application) && (((getfield((getfield((t15189_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t15189_scrut), :fn)), :fn)), :name)), "/\\")))))
                t15190_m = t6067_g(t15171_cell[], t15188_a)
                t15191_md = true
            end
        end
        if !t15191_md
            l15192_op = nothing
            l15193_l = nothing
            l15194_r = nothing
            if (((t15189_scrut) isa Application) && (((getfield((t15189_scrut), :fn)) isa Application) && (((getfield((getfield((t15189_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t15189_scrut), :fn)), :fn)), :name)), "\\/")))))
                l15192_op = getfield((getfield((t15189_scrut), :fn)), :fn)
                l15193_l = getfield((getfield((t15189_scrut), :fn)), :arg)
                l15194_r = getfield((t15189_scrut), :arg)
                t15195_tp = ((t15171_cell[]))(l15194_r)
                t15196_ar = ((t15171_cell[]))(l15193_l)
                t15197_tp = (((t5853_g))(l15192_op))(t15196_ar)
                t15198_ar = (t15197_tp, t15195_tp)
                l15199_th = MK_COMB(t15198_ar)
                t15200_ar = concl(l15199_th)
                t15201_ar = rand(t15200_ar)
                t15202_ar = ((t15148_cell[]))(t15201_ar)
                t15190_m = TRANS(l15199_th, t15202_ar)
                t15191_md = true
            end
        end
        if !t15191_md
            t15190_m = REFL(t15188_a)
            t15191_md = true
        end
        if !t15191_md
            throw(Match_failure("canon.ml", 459, 4))
        end
    return t15190_m
end
    t15172_cell[] = (t15203_a) -> begin
    @nospecialize t15203_a
        l15204_th = ((t15171_cell[]))(t15203_a)
        t15205_ar = concl(l15204_th)
        t15206_ar = rand(t15205_ar)
        t15207_ar = ((l15169_strengthen))(t15206_ar)
    return TRANS(l15204_th, t15207_ar)
end
    t15208_lv = (t15170_cell[], t15172_cell[])
    l15209_WEAK_CNF_CONV = getfield((t15208_lv), 1)
    l15210_CNF_CONV = getfield((t15208_lv), 2)
    (l15209_WEAK_CNF_CONV, l15210_CNF_CONV)
end
const t15211_g = getfield(t15140_initres, 1)
const t15212_g = getfield(t15140_initres, 2)
# source canon.ml:476:433073
function t15213_g(t15214_a)
    @nospecialize t15214_a
    t15215_ar = ((t6839_g))(t15214_a)
    l15216_th_ = t5870_g(t15215_ar)
    t15217_ar = concl(l15216_th_)
    t15218_ar = ((t5819_g))(t15217_ar)
    t15219_lv = dest_comb(t15218_ar)
    l15220_opx = getfield((t15219_lv), 1)
    l15221_yopz = getfield((t15219_lv), 2)
    t15222_lv = dest_comb(l15220_opx)
    l15223_op = getfield((t15222_lv), 1)
    l15224_x = getfield((t15222_lv), 2)
    l15225_y = ((t5817_g))(l15221_yopz)
    l15226_z = rand(l15221_yopz)
    t15227_cell = MLRef(nothing)
    t15227_cell[] = (t15228_a) -> begin
    @nospecialize t15228_a
        t15229_scrut = t15228_a
        t15230_m = nothing
        t15231_md = false
        if !t15231_md
            l15232_op_ = nothing
            l15233_op__ = nothing
            l15234_p = nothing
            l15235_q = nothing
            l15236_r = nothing
            if (((t15229_scrut) isa Application) && (((getfield((t15229_scrut), :fn)) isa Application) && (((getfield((getfield((t15229_scrut), :fn)), :arg)) isa Application) && ((getfield((getfield((getfield((t15229_scrut), :fn)), :arg)), :fn)) isa Application))))
                l15232_op_ = getfield((getfield((t15229_scrut), :fn)), :fn)
                l15233_op__ = getfield((getfield((getfield((getfield((t15229_scrut), :fn)), :arg)), :fn)), :fn)
                l15234_p = getfield((getfield((getfield((getfield((t15229_scrut), :fn)), :arg)), :fn)), :arg)
                l15235_q = getfield((getfield((getfield((t15229_scrut), :fn)), :arg)), :arg)
                l15236_r = getfield((t15229_scrut), :arg)
                t15237_bl = ml_eq(l15232_op_, l15223_op)
                t15238_br = false
                if t15237_bl
                    t15238_br = ml_eq(l15233_op__, l15223_op)
                end
                if (t15238_br)
                    l15239_th1 = INST(PCons((l15234_p, l15224_x), PCons((l15235_q, l15225_y), PCons((l15236_r, l15226_z), NIL))), l15216_th_)
                    t15240_ar = concl(l15239_th1)
                    t15241_ar = rand(t15240_ar)
                    t15242_lv = dest_comb(t15241_ar)
                    l15243_l = getfield((t15242_lv), 1)
                    l15244_r_ = getfield((t15242_lv), 2)
                    t15245_ar = ((t15227_cell[]))(l15244_r_)
                    l15246_th2 = (((t5853_g))(l15243_l))(t15245_ar)
                    t15247_ar = concl(l15246_th2)
                    t15248_ar = rand(t15247_ar)
                    l15249_th3 = ((t15227_cell[]))(t15248_ar)
                    t15250_ar = TRANS(l15246_th2, l15249_th3)
                    t15230_m = TRANS(l15239_th1, t15250_ar)
                    t15231_md = true
                end
            end
        end
        if !t15231_md
            t15230_m = REFL(t15228_a)
            t15231_md = true
        end
        if !t15231_md
            throw(Match_failure("canon.ml", 482, 4))
        end
    return t15230_m
end
    t15251_cell = MLRef(nothing)
    t15251_cell[] = (t15252_a) -> begin
    @nospecialize t15252_a
        t15253_scrut = t15252_a
        t15254_m = nothing
        t15255_md = false
        if !t15255_md
            l15258_l = nothing
            l15256_op_ = nothing
            l15257_p = nothing
            l15259_q = nothing
            if (((t15253_scrut) isa Application) && ((getfield((t15253_scrut), :fn)) isa Application))
                l15258_l = getfield((t15253_scrut), :fn)
                l15256_op_ = getfield((getfield((t15253_scrut), :fn)), :fn)
                l15257_p = getfield((getfield((t15253_scrut), :fn)), :arg)
                l15259_q = getfield((t15253_scrut), :arg)
                if (ml_eq(l15256_op_, l15223_op))
                    t15260_ar = ((t15251_cell[]))(l15259_q)
                    l15261_th = (((t5853_g))(l15258_l))(t15260_ar)
                    t15262_ar = concl(l15261_th)
                    t15263_ar = rand(t15262_ar)
                    t15264_ar = ((t15227_cell[]))(t15263_ar)
                    t15254_m = TRANS(l15261_th, t15264_ar)
                    t15255_md = true
                end
            end
        end
        if !t15255_md
            t15254_m = REFL(t15252_a)
            t15255_md = true
        end
        if !t15255_md
            throw(Match_failure("canon.ml", 491, 4))
        end
    return t15254_m
end
    return t15251_cell[]
end
# source canon.ml:502:434058
const t15265_g = let
    t15266_ar = t11320_g(PCons(t13550_g, NIL))
    t15267_ar = (((t8548_g))(t15266_ar))(t8989_g)
    t15268_tp = (((t8548_g))(t15267_ar))(t8893_g)
    t15269_tp = t5809_g("(P:A->bool)((@) P) <=> (?) P")
    t15270_ar = (t15269_tp, t15268_tp)
    l15271_pth = t9927_g(t15270_ar)
    l15272_ptm = t5809_g("P:A->bool")
    l15288_SELECT_ELIM_THM = (t15273_a) -> begin
    @nospecialize t15273_a
        t15274_lv = dest_comb(t15273_a)
        l15275_stm = getfield((t15274_lv), 1)
        l15276_atm = getfield((t15274_lv), 2)
        t15277_bl = is_const(l15275_stm)
        t15278_br = false
        if t15277_bl
            t15279_ar = dest_const(l15275_stm)
            t15280_ar = ml_fst(t15279_ar)
            t15278_br = ml_eq(t15280_ar, "@")
        end
        t15281_ifr = nothing
        if (t15278_br)
            t15282_ar = t1806_g(l15276_atm)
            t15283_tp = type_of(t15282_ar)
            t15284_c = (t15283_tp, aty)
            t15285_ar = PCons(t15284_c, NIL)
            t15286_ar = ((((t6453_g))(t15285_ar))(PCons((l15276_atm, l15272_ptm), NIL)))(l15271_pth)
            t15287_ar = ((t5990_g))(t5839_g)
            t15281_ifr = t6333_g(t15287_ar, t15286_ar)
        else
            t15281_ifr = ml_failwith("SELECT_ELIM_THM: not a select-term")
        end
    return t15281_ifr
end
    l15292_SELECT_ELIM_CONV = (t15289_a) -> begin
    @nospecialize t15289_a
        t15290_ar = (((t2061_g))(t13545_g))(t15289_a)
        t15291_ar = (((t339_g))(l15288_SELECT_ELIM_THM))(t15290_ar)
    return (((t11251_g))(t15291_ar))(t15289_a)
end
    t15293_ar = t5809_g("P:A->bool")
    l15294_pth = t6857_g(t15293_ar, t13548_g)
    l15295_ptm = t5809_g("P:A->bool")
    l15314_SELECT_AX_THM = (t15296_a) -> begin
    @nospecialize t15296_a
        t15297_lv = dest_comb(t15296_a)
        l15298_stm = getfield((t15297_lv), 1)
        l15299_atm = getfield((t15297_lv), 2)
        t15300_bl = is_const(l15298_stm)
        t15301_br = false
        if t15300_bl
            t15302_ar = dest_const(l15298_stm)
            t15303_ar = ml_fst(t15302_ar)
            t15301_br = ml_eq(t15303_ar, "@")
        end
        t15304_ifr = nothing
        if (t15301_br)
            l15305_fvs = frees(l15299_atm)
            t15306_ar = t1806_g(l15299_atm)
            t15307_tp = type_of(t15306_ar)
            t15308_c = (t15307_tp, aty)
            t15309_ar = PCons(t15308_c, NIL)
            l15310_th1 = ((((t6453_g))(t15309_ar))(PCons((l15299_atm, l15295_ptm), NIL)))(l15294_pth)
            t15311_ar = ((t6067_g))(t5839_g)
            t15312_ar = ((t6052_g))(t15311_ar)
            l15313_th2 = t6333_g(t15312_ar, l15310_th1)
            t15304_ifr = (((t6920_g))(l15305_fvs))(l15313_th2)
        else
            t15304_ifr = ml_failwith("SELECT_AX_THM: not a select-term")
        end
    return t15304_ifr
end
    l15356_SELECT_ELIM_ICONV = (t15315_a) -> begin
    @nospecialize t15315_a
        l15316_t = t2046_g(t13545_g, t15315_a)
        l15317_th1 = ((l15314_SELECT_AX_THM))(l15316_t)
        t15318_tp = concl(l15317_th1)
        t15319_ar = (t15318_tp, t15315_a)
        l15320_itm = ((t6612_g))(t15319_ar)
        t15321_ar = ASSUME(l15320_itm)
        t15322_ar = (((t6613_g))(t15321_ar))(l15317_th1)
        l15323_th2 = t6670_g(t15322_ar)
        l15324_fvs = frees(l15316_t)
        t15325_ar = type_of(l15316_t)
        t15326_ar = (((t301_g))(ml_curried(mk_fun_ty, 2)))(type_of)
        l15327_fty = t450_g(t15326_ar, l15324_fvs, t15325_ar)
        t15328_ar = concl(l15323_th2)
        t15329_c = ((t5817_g))(t15328_ar)
        t15330_ar = PCons(t15329_c, NIL)
        t15331_tp = ((t1690_g))(t15330_ar)
        t15332_ar = (t15331_tp, l15327_fty)
        l15333_fn = t1683_g(t15332_ar)
        l15334_atm = t1824_g((l15324_fvs, l15316_t))
        l15335_rawdef = mk_eq((l15333_fn, l15334_atm))
        t15336_ar = ASSUME(l15335_rawdef)
        t15337_ar = (((t12128_g))(l15324_fvs))(t15336_ar)
        t15338_ar = t5870_g(t15337_ar)
        l15339_def = (((t6920_g))(l15324_fvs))(t15338_ar)
        t15340_ar = concl(l15323_th2)
        t15341_ar = ((t5817_g))(t15340_ar)
        l15342_th3 = (((t11251_g))(PCons(l15339_def, NIL)))(t15341_ar)
        t15343_ar = concl(l15342_th3)
        t15344_tp = rand(t15343_ar)
        t15345_ar = (l15333_fn, t15344_tp)
        l15346_gtm = ((t6788_g))(t15345_ar)
        t15347_ar = ASSUME(l15346_gtm)
        t15348_ar = (((t6794_g))(l15333_fn))(t15347_ar)
        t15349_ar = t5870_g(l15342_th3)
        l15350_th4 = EQ_MP(t15349_ar, t15348_ar)
        t15351_ar = (((t6650_g))(l15346_gtm))(l15350_th4)
        l15352_th5 = (((t6760_g))(t15351_ar))(l15323_th2)
        t15353_ar = REFL(l15334_atm)
        t15354_ar = (((t6650_g))(l15335_rawdef))(l15352_th5)
        t15355_ar = INST(PCons((l15334_atm, l15333_fn), NIL), t15354_ar)
    return (((t6613_g))(t15355_ar))(t15353_ar)
end
    t15357_cell = MLRef(nothing)
    t15357_cell[] = (t15358_a) -> begin
    @nospecialize t15358_a
        t15359_tryr = nothing
        try
            l15361_th = ((l15356_SELECT_ELIM_ICONV))(t15358_a)
            t15362_ar = concl(l15361_th)
            l15363_tm_ = ((t5817_g))(t15362_ar)
            t15364_ar = ((t15357_cell[]))(l15363_tm_)
            t15359_tryr = (((t6760_g))(t15364_ar))(l15361_th)
        catch t15365_exn
            if !(t15365_exn isa MLException); rethrow(); end
            t15360_tryd = false
            if !t15360_tryd
                if ((t15365_exn) isa HolError)
                    t15366_ar = ASSUME(t15358_a)
                    t15359_tryr = (((t6650_g))(t15358_a))(t15366_ar)
                    t15360_tryd = true
                end
            end
            if !t15360_tryd; rethrow(); end
        end
    return t15359_tryr
end
    l15367_SELECT_ELIM_ICONV = t15357_cell[]
    t15368_ar = (((t301_g))(t9360_g))(l15367_SELECT_ELIM_ICONV)
    t15369_ar = (((t301_g))(t15368_ar))(ml_snd)
    t15370_ar = ((t296_g))(t15369_ar)
    t15371_ar = ((t8871_g))(l15292_SELECT_ELIM_CONV)
    (((t8548_g))(t15371_ar))(t15370_ar)
end
# source canon.ml:555:436534
const t15372_g = let
    t15373_tp = t11320_g(PCons(t13527_g, NIL))
    t15374_tp = t5809_g("(s = \\x. t x) <=> (!x. s x = t x)")
    t15375_ar = (t15374_tp, t15373_tp)
    l15376_pth = t9927_g(t15375_ar)
    t15377_cell = MLRef(nothing)
    t15377_cell[] = (t15378_a) -> begin
    @nospecialize t15378_a
        return (t15379_a) -> begin
    @nospecialize t15379_a
            t15380_ifr = nothing
            if (ml_eq(t15378_a, NIL))
                t15380_ifr = REFL(t15379_a)
            else
                t15381_ar = t332_g(t15378_a)
                t15382_ar = ((t15377_cell[]))(t15381_ar)
                t15383_ar = ((t6052_g))(t15382_ar)
                t15384_ar = t11246_g(t282_g, PCons(l15376_pth, NIL))
                t15380_ifr = t5919_g(t15384_ar, t15383_ar, t15379_a)
            end
    return t15380_ifr
end
end
    l15385_HALF_MK_ABS_CONV = t15377_cell[]
    t15386_cell = MLRef(nothing)
    t15386_cell[] = (t15387_a) -> begin
    @nospecialize t15387_a
        t15388_ifr = nothing
        if (is_abs(t15387_a))
            t15388_ifr = t15387_a
        else
            t15389_bl = is_var(t15387_a)
            t15390_br = true
            if !(t15389_bl)
                t15390_br = is_const(t15387_a)
            end
            t15391_ifr = nothing
            if (t15390_br)
                t15391_ifr = ml_failwith("find_lambda")
            else
                t15392_ifr = nothing
                if (is_abs(t15387_a))
                    t15392_ifr = t15387_a
                else
                    t15393_bl = ((t2144_g))(t15387_a)
                    t15394_br = true
                    if !(t15393_bl)
                        t15395_bl = ((t2147_g))(t15387_a)
                        t15396_br = true
                        if !(t15395_bl)
                            t15396_br = ((t2172_g))(t15387_a)
                        end
                        t15394_br = t15396_br
                    end
                    t15397_ifr = nothing
                    if (t15394_br)
                        t15398_ar = rand(t15387_a)
                        t15399_ar = t1812_g(t15398_ar)
                        t15397_ifr = ((t15386_cell[]))(t15399_ar)
                    else
                        t15400_lv = dest_comb(t15387_a)
                        l15401_l = getfield((t15400_lv), 1)
                        l15402_r = getfield((t15400_lv), 2)
                        t15403_tryr = nothing
                        try
                            t15403_tryr = ((t15386_cell[]))(l15401_l)
                        catch t15405_exn
                            if !(t15405_exn isa MLException); rethrow(); end
                            t15404_tryd = false
                            if !t15404_tryd
                                if ((t15405_exn) isa HolError)
                                    t15403_tryr = ((t15386_cell[]))(l15402_r)
                                    t15404_tryd = true
                                end
                            end
                            if !t15404_tryd; rethrow(); end
                        end
                        t15397_ifr = t15403_tryr
                    end
                    t15392_ifr = t15397_ifr
                end
                t15391_ifr = t15392_ifr
            end
            t15388_ifr = t15391_ifr
        end
    return t15388_ifr
end
    t15406_cell = MLRef(nothing)
    t15406_cell[] = (t15407_a) -> begin
    @nospecialize t15407_a
        return (t15408_a) -> begin
    @nospecialize t15408_a
            t15409_tryr = nothing
            try
                t15409_tryr = ((t15407_a))(t15408_a)
            catch t15411_exn
                if !(t15411_exn isa MLException); rethrow(); end
                t15410_tryd = false
                if !t15410_tryd
                    if ((t15411_exn) isa HolError)
                        t15412_ifr = nothing
                        if (is_abs(t15408_a))
                            t15413_ar = ((t15406_cell[]))(t15407_a)
                            t15412_ifr = (((t6007_g))(t15413_ar))(t15408_a)
                        else
                            t15414_bl = is_var(t15408_a)
                            t15415_br = true
                            if !(t15414_bl)
                                t15415_br = is_const(t15408_a)
                            end
                            t15416_ifr = nothing
                            if (t15415_br)
                                t15416_ifr = REFL(t15408_a)
                            else
                                t15417_bl = ((t2144_g))(t15408_a)
                                t15418_br = true
                                if !(t15417_bl)
                                    t15419_bl = ((t2147_g))(t15408_a)
                                    t15420_br = true
                                    if !(t15419_bl)
                                        t15420_br = ((t2172_g))(t15408_a)
                                    end
                                    t15418_br = t15420_br
                                end
                                t15421_ifr = nothing
                                if (t15418_br)
                                    t15422_ar = ((t15406_cell[]))(t15407_a)
                                    t15421_ifr = t6052_g(t15422_ar, t15408_a)
                                else
                                    t15423_ar = ((t15406_cell[]))(t15407_a)
                                    t15421_ifr = (((t6006_g))(t15423_ar))(t15408_a)
                                end
                                t15416_ifr = t15421_ifr
                            end
                            t15412_ifr = t15416_ifr
                        end
                        t15409_tryr = t15412_ifr
                        t15410_tryd = true
                    end
                end
                if !t15410_tryd; rethrow(); end
            end
    return t15409_tryr
end
end
    t15424_tp = t11388_g(PCons(t11726_g, PCons(t11583_g, NIL)))
    t15425_tp = t5809_g("(!a. (a = c) ==> (P = Q a)) ==> (P <=> !a. (a = c) ==> Q a)")
    t15426_ar = (t15425_tp, t15424_tp)
    l15427_pth = t9927_g(t15426_ar)
    l15428_APPLY_PTH = t8160_g(l15427_pth)
    l15454_LAMB1_CONV = (t15429_a) -> begin
    @nospecialize t15429_a
        l15430_atm = ((t15386_cell[]))(t15429_a)
        t15431_lv = dest_abs(l15430_atm)
        l15432_v = getfield((t15431_lv), 1)
        l15433_bod = getfield((t15431_lv), 2)
        l15434_vs = frees(l15430_atm)
        l15435_vs_ = ml_append_list(l15434_vs, PCons(l15432_v, NIL))
        l15436_aatm = t1824_g((l15434_vs, l15430_atm))
        t15437_tp = type_of(l15436_aatm)
        t15438_tp = ((t1690_g))(PCons(t15429_a, NIL))
        t15439_ar = (t15438_tp, t15437_tp)
        l15440_f = t1683_g(t15439_ar)
        l15441_eq = mk_eq((l15440_f, l15436_aatm))
        t15442_ar = ASSUME(l15441_eq)
        t15443_ar = (((t12128_g))(l15434_vs))(t15442_ar)
        l15444_th1 = t5870_g(t15443_ar)
        t15445_ar = t11246_g(t282_g, PCons(l15444_th1, NIL))
        l15446_th2 = (((t15406_cell[]))(t15445_ar))(t15429_a)
        t15447_ar = t6670_g(l15446_th2)
        t15448_ar = (((t6899_g))(l15440_f))(t15447_ar)
        l15449_th3 = ((l15428_APPLY_PTH))(t15448_ar)
        t15450_ar = ((l15385_HALF_MK_ABS_CONV))(l15435_vs_)
        t15451_ar = ((t5990_g))(t15450_ar)
        t15452_ar = ((t6052_g))(t15451_ar)
        t15453_ar = ((t5977_g))(t15452_ar)
    return t6333_g(t15453_ar, l15449_th3)
end
    t15455_cell = MLRef(nothing)
    t15455_cell[] = (t15456_a) -> begin
    @nospecialize t15456_a
        t15457_tryr = nothing
        try
            t15457_tryr = t5919_g(l15454_LAMB1_CONV, t15455_cell[], t15456_a)
        catch t15459_exn
            if !(t15459_exn isa MLException); rethrow(); end
            t15458_tryd = false
            if !t15458_tryd
                if ((t15459_exn) isa HolError)
                    t15457_tryr = REFL(t15456_a)
                    t15458_tryd = true
                end
            end
            if !t15458_tryd; rethrow(); end
        end
    return t15457_tryr
end
    t15455_cell[]
end
# source canon.ml:606:438645
const t15460_initres = let
    t15461_ar = ((t11330_g))(NIL)
    t15462_ar = t5809_g("b:bool")
    t15463_ar = t13725_g(t15462_ar)
    t15464_tp = (((t8548_g))(t15463_ar))(t15461_ar)
    t15465_tp = t5809_g("((b <=> F) ==> x = x0) /\\ ((b <=> T) ==> x = x1)\n     ==> x = (b /\\ x1 \\/ ~b /\\ x0)")
    t15466_ar = (t15465_tp, t15464_tp)
    l15467_th_cond = t9927_g(t15466_ar)
    t15468_ar = ((t11330_g))(NIL)
    t15469_ar = t5809_g("b:bool")
    t15470_ar = t13725_g(t15469_ar)
    t15471_tp = (((t8548_g))(t15470_ar))(t15468_ar)
    t15472_tp = t5809_g("((b <=> F) ==> x = x0) /\\ ((b <=> T) ==> x = x1)\n     ==> x = ((~b \\/ x1) /\\ (b \\/ x0))")
    t15473_ar = (t15472_tp, t15471_tp)
    l15474_th_cond_ = t9927_g(t15473_ar)
    l15475_propsimps = ((t11217_g))(nothing)
    l15476_false_tm = t5809_g("F")
    l15477_true_tm = t5809_g("T")
    l15478_match_th = t8160_g(l15467_th_cond)
    l15479_match_th_ = t8160_g(l15474_th_cond_)
    t15480_ar = ((t10454_g))(l15475_propsimps)
    l15481_propsimp_conv = ((t6262_g))(t15480_ar)
    t15482_ar = ((t10454_g))(l15475_propsimps)
    l15483_cnv = t5964_g(t15482_ar)
    t15484_ar = ((t6067_g))(l15483_cnv)
    l15485_proptsimp_conv = (((t5919_g))(t15484_ar))(l15483_cnv)
    t15486_cell = MLRef(nothing)
    t15486_cell[] = (t15487_a) -> begin
    @nospecialize t15487_a
        return (t15488_a) -> begin
    @nospecialize t15488_a
            t15489_scrut = t15488_a
            t15490_m = nothing
            t15491_md = false
            if !t15491_md
                l15492_s = nothing
                l15493_t = nothing
                if ((t15489_scrut) isa Application)
                    l15492_s = getfield((t15489_scrut), :fn)
                    l15493_t = getfield((t15489_scrut), :arg)
                    t15494_bl = t13944_g(t15488_a)
                    t15495_br = false
                    if t15494_bl
                        t15496_ar = ((t5817_g))(l15492_s)
                        t15497_ar = frees(t15496_ar)
                        t15498_ar = t790_g(t15497_ar, t15487_a)
                        t15495_br = ml_eq(t15498_ar, NIL)
                    end
                    t15499_ifr = nothing
                    if (t15495_br)
                        t15499_ifr = t15488_a
                    else
                        t15500_tryr = nothing
                        try
                            t15500_tryr = (((t15486_cell[]))(t15487_a))(l15492_s)
                        catch t15502_exn
                            if !(t15502_exn isa MLException); rethrow(); end
                            t15501_tryd = false
                            if !t15501_tryd
                                if ((t15502_exn) isa HolError)
                                    t15500_tryr = (((t15486_cell[]))(t15487_a))(l15493_t)
                                    t15501_tryd = true
                                end
                            end
                            if !t15501_tryd; rethrow(); end
                        end
                        t15499_ifr = t15500_tryr
                    end
                    t15490_m = t15499_ifr
                    t15491_md = true
                end
            end
            if !t15491_md
                l15503_x = nothing
                l15504_t = nothing
                if ((t15489_scrut) isa Abstraction)
                    l15503_x = getfield((t15489_scrut), :binder)
                    l15504_t = getfield((t15489_scrut), :body)
                    t15490_m = (((t15486_cell[]))(PCons(l15503_x, t15487_a)))(l15504_t)
                    t15491_md = true
                end
            end
            if !t15491_md
                t15490_m = ml_failwith("find_conditional")
                t15491_md = true
            end
            if !t15491_md
                throw(Match_failure("canon.ml", 623, 4))
            end
    return t15490_m
end
end
    t15505_cell = MLRef(nothing)
    t15505_cell[] = (t15506_a) -> begin
    @nospecialize t15506_a
        return (t15507_a) -> begin
    @nospecialize t15507_a
            t15508_tryr = nothing
            try
                l15510_t = (((t15486_cell[]))(NIL))(t15507_a)
                t15511_ar = rator(l15510_t)
                l15512_p = ((t5817_g))(t15511_ar)
                t15513_bl = ml_eq(l15512_p, l15476_false_tm)
                t15514_br = true
                if !(t15513_bl)
                    t15514_br = ml_eq(l15512_p, l15477_true_tm)
                end
                t15515_ifr = nothing
                if (t15514_br)
                    t15515_ifr = ((l15481_propsimp_conv))(t15507_a)
                else
                    l15516_asm_0 = mk_eq((l15512_p, l15476_false_tm))
                    l15517_asm_1 = mk_eq((l15512_p, l15477_true_tm))
                    t15518_ar = ASSUME(l15516_asm_0)
                    l15519_simp_0 = ((((t10286_g))(false))(t15518_ar))(l15475_propsimps)
                    t15520_ar = ASSUME(l15517_asm_1)
                    l15521_simp_1 = ((((t10286_g))(false))(t15520_ar))(l15475_propsimps)
                    t15522_ar = ((t10454_g))(l15519_simp_0)
                    t15523_ar = (((t6262_g))(t15522_ar))(t15507_a)
                    l15524_th_0 = (((t6650_g))(l15516_asm_0))(t15523_ar)
                    t15525_ar = ((t10454_g))(l15521_simp_1)
                    t15526_ar = (((t6262_g))(t15525_ar))(t15507_a)
                    l15527_th_1 = (((t6650_g))(l15517_asm_1))(t15526_ar)
                    l15528_th_2 = (((t6508_g))(l15524_th_0))(l15527_th_1)
                    t15529_ifr = nothing
                    if (t15506_a)
                        t15529_ifr = ((l15478_match_th))(l15528_th_2)
                    else
                        t15529_ifr = ((l15479_match_th_))(l15528_th_2)
                    end
                    l15530_th_3 = t15529_ifr
                    t15531_ar = concl(l15530_th_3)
                    t15532_ar = rand(t15531_ar)
                    t15533_ar = ((l15485_proptsimp_conv))(t15532_ar)
                    t15515_ifr = TRANS(l15530_th_3, t15533_ar)
                end
                l15534_th_new = t15515_ifr
                t15535_ar = ((t15505_cell[]))(t15506_a)
                t15536_ar = ((t5977_g))(t15535_ar)
                t15508_tryr = t6333_g(t15536_ar, l15534_th_new)
            catch t15537_exn
                if !(t15537_exn isa MLException); rethrow(); end
                t15509_tryd = false
                if !t15509_tryd
                    if ((t15537_exn) isa HolError)
                        t15538_ifr = nothing
                        if (t2153_g(t15507_a))
                            t15539_ar = ml_not(t15506_a)
                            t15540_ar = ((t15505_cell[]))(t15539_ar)
                            t15538_ifr = t5977_g(t15540_ar, t15507_a)
                        else
                            t15541_bl = ((t2139_g))(t15507_a)
                            t15542_br = true
                            if !(t15541_bl)
                                t15542_br = ((t2150_g))(t15507_a)
                            end
                            t15543_ifr = nothing
                            if (t15542_br)
                                t15544_ar = ((t15505_cell[]))(t15506_a)
                                t15543_ifr = t6067_g(t15544_ar, t15507_a)
                            else
                                t15545_bl = ((t2142_g))(t15507_a)
                                t15546_br = true
                                if !(t15545_bl)
                                    t15546_br = t6432_g(t15507_a)
                                end
                                t15547_ifr = nothing
                                if (t15546_br)
                                    t15548_ar = ((t15505_cell[]))(t15506_a)
                                    t15549_ar = ml_not(t15506_a)
                                    t15550_ar = ((t15505_cell[]))(t15549_ar)
                                    t15551_ar = ((t5977_g))(t15550_ar)
                                    t15547_ifr = t5991_g(t15551_ar, t15548_ar, t15507_a)
                                else
                                    t15552_ifr = nothing
                                    if (((t2144_g))(t15507_a))
                                        t15553_ar = ((t15505_cell[]))(false)
                                        t15552_ifr = t6052_g(t15553_ar, t15507_a)
                                    else
                                        t15554_bl = ((t2147_g))(t15507_a)
                                        t15555_br = true
                                        if !(t15554_bl)
                                            t15555_br = ((t2172_g))(t15507_a)
                                        end
                                        t15556_ifr = nothing
                                        if (t15555_br)
                                            t15557_ar = ((t15505_cell[]))(true)
                                            t15556_ifr = t6052_g(t15557_ar, t15507_a)
                                        else
                                            t15556_ifr = REFL(t15507_a)
                                        end
                                        t15552_ifr = t15556_ifr
                                    end
                                    t15547_ifr = t15552_ifr
                                end
                                t15543_ifr = t15547_ifr
                            end
                            t15538_ifr = t15543_ifr
                        end
                        t15508_tryr = t15538_ifr
                        t15509_tryd = true
                    end
                end
                if !t15509_tryd; rethrow(); end
            end
    return t15508_tryr
end
end
    t15558_tp = ((t15505_cell[]))(false)
    t15559_tp = ((t15505_cell[]))(true)
    t15560_lv = (t15559_tp, t15558_tp)
    l15561_CONDS_ELIM_CONV = getfield((t15560_lv), 1)
    l15562_CONDS_CELIM_CONV = getfield((t15560_lv), 2)
    (l15561_CONDS_ELIM_CONV, l15562_CONDS_CELIM_CONV)
end
const t15563_g = getfield(t15460_initres, 1)
const t15564_g = getfield(t15460_initres, 2)
# source canon.ml:664:441308
const t15565_g = let
    t15566_cell = MLRef(nothing)
    t15566_cell[] = (t15567_a) -> begin
    @nospecialize t15567_a
        return (t15568_a) -> begin
    @nospecialize t15568_a
            return (t15569_a) -> begin
    @nospecialize t15569_a
                l15572_sofar = t15569_a
                l15570_cheads = getfield((t15569_a), 1)
                l15571_vheads = getfield((t15569_a), 2)
                t15573_tryr = nothing
                try
                    t15575_lv = ((t2145_g))(t15568_a)
                    l15576_v = getfield((t15575_lv), 1)
                    l15577_bod = getfield((t15575_lv), 2)
                    t15578_ar = t796_g(t15567_a, PCons(l15576_v, NIL))
                    t15573_tryr = ((((t15566_cell[]))(t15578_ar))(l15577_bod))(l15572_sofar)
                catch t15579_exn
                    if !(t15579_exn isa MLException); rethrow(); end
                    t15574_tryd = false
                    if !t15574_tryd
                        if ((t15579_exn) isa HolError)
                            t15580_tryr = nothing
                            try
                                t15582_tryr = nothing
                                try
                                    t15582_tryr = ((t2140_g))(t15568_a)
                                catch t15584_exn
                                    if !(t15584_exn isa MLException); rethrow(); end
                                    t15583_tryd = false
                                    if !t15583_tryd
                                        if ((t15584_exn) isa HolError)
                                            t15582_tryr = ((t2151_g))(t15568_a)
                                            t15583_tryd = true
                                        end
                                    end
                                    if !t15583_tryd; rethrow(); end
                                end
                                t15585_lv = t15582_tryr
                                l15586_l = getfield((t15585_lv), 1)
                                l15587_r = getfield((t15585_lv), 2)
                                t15588_ar = ((((t15566_cell[]))(t15567_a))(l15587_r))(l15572_sofar)
                                t15580_tryr = ((((t15566_cell[]))(t15567_a))(l15586_l))(t15588_ar)
                            catch t15589_exn
                                if !(t15589_exn isa MLException); rethrow(); end
                                t15581_tryd = false
                                if !t15581_tryd
                                    if ((t15589_exn) isa HolError)
                                        t15590_tryr = nothing
                                        try
                                            l15592_tm_ = t2161_g(t15568_a)
                                            t15590_tryr = ((((t15566_cell[]))(t15567_a))(l15592_tm_))(l15572_sofar)
                                        catch t15593_exn
                                            if !(t15593_exn isa MLException); rethrow(); end
                                            t15591_tryd = false
                                            if !t15591_tryd
                                                if ((t15593_exn) isa HolError)
                                                    t15594_lv = ((t1829_g))(t15568_a)
                                                    l15595_hop = getfield((t15594_lv), 1)
                                                    l15596_args = getfield((t15594_lv), 2)
                                                    l15597_len = ((t632_g))(l15596_args)
                                                    t15598_bl = is_const(l15595_hop)
                                                    t15599_br = true
                                                    if !(t15598_bl)
                                                        t15599_br = t764_g(l15595_hop, t15567_a)
                                                    end
                                                    t15600_ifr = nothing
                                                    if (t15599_br)
                                                        t15601_tp = t777_g((l15595_hop, l15597_len), l15570_cheads)
                                                        t15600_ifr = (t15601_tp, l15571_vheads)
                                                    else
                                                        t15602_ifr = nothing
                                                        if (ml_gt(l15597_len, 0))
                                                            t15603_tp = t777_g((l15595_hop, l15597_len), l15571_vheads)
                                                            t15602_ifr = (l15570_cheads, t15603_tp)
                                                        else
                                                            t15602_ifr = l15572_sofar
                                                        end
                                                        t15600_ifr = t15602_ifr
                                                    end
                                                    l15604_newheads = t15600_ifr
                                                    t15605_ar = ((t15566_cell[]))(t15567_a)
                                                    t15590_tryr = t450_g(t15605_ar, l15596_args, l15604_newheads)
                                                    t15591_tryd = true
                                                end
                                            end
                                            if !t15591_tryd; rethrow(); end
                                        end
                                        t15580_tryr = t15590_tryr
                                        t15581_tryd = true
                                    end
                                end
                                if !t15581_tryd; rethrow(); end
                            end
                            t15573_tryr = t15580_tryr
                            t15574_tryd = true
                        end
                    end
                    if !t15574_tryd; rethrow(); end
                end
    return t15573_tryr
end
end
end
    l15611_get_thm_heads = (t15606_a) -> begin
    @nospecialize t15606_a
        return (t15607_a) -> begin
    @nospecialize t15607_a
            t15608_ar = concl(t15606_a)
            t15609_ar = hyp(t15606_a)
            t15610_ar = freesl(t15609_ar)
    return ((((t15566_cell[]))(t15610_ar))(t15608_ar))(t15607_a)
end
end
    t15612_tp = t11320_g(PCons(t14268_g, NIL))
    t15613_tp = t5809_g("!(f:A->B) x. f x = I f x")
    t15614_ar = (t15613_tp, t15612_tp)
    l15615_th = t9927_g(t15614_ar)
    l15616_APP_CONV = ((t10225_g))(l15615_th)
    t15617_cell = MLRef(nothing)
    t15617_cell[] = (t15618_a) -> begin
    @nospecialize t15618_a
        return (t15619_a) -> begin
    @nospecialize t15619_a
            t15620_ifr = nothing
            if (ml_eq(t15618_a, 1))
                t15620_ifr = ((l15616_APP_CONV))(t15619_a)
            else
                t15621_ar = ml_isub(t15618_a, 1)
                t15622_ar = ((t15617_cell[]))(t15621_ar)
                t15623_ar = ((t5966_g))(t15622_ar)
                t15620_ifr = t5919_g(t15623_ar, l15616_APP_CONV, t15619_a)
            end
    return t15620_ifr
end
end
    t15624_cell = MLRef(nothing)
    t15624_cell[] = (t15625_a) -> begin
    @nospecialize t15625_a
        return (t15626_a) -> begin
    @nospecialize t15626_a
            t15627_ifr = nothing
            if (((t2144_g))(t15626_a))
                t15628_ar = ((t15624_cell[]))(t15625_a)
                t15627_ifr = t6052_g(t15628_ar, t15626_a)
            else
                t15629_bl = ((t2139_g))(t15626_a)
                t15630_br = true
                if !(t15629_bl)
                    t15630_br = ((t2150_g))(t15626_a)
                end
                t15631_ifr = nothing
                if (t15630_br)
                    t15632_ar = ((t15624_cell[]))(t15625_a)
                    t15631_ifr = t6067_g(t15632_ar, t15626_a)
                else
                    t15633_lv = ((t1829_g))(t15626_a)
                    l15634_op = getfield((t15633_lv), 1)
                    l15635_args = getfield((t15633_lv), 2)
                    t15636_ar = REFL(l15634_op)
                    t15637_ar = ((t15624_cell[]))(t15625_a)
                    t15638_ar = (((t339_g))(t15637_ar))(l15635_args)
                    t15639_ar = ((t268_g))(MK_COMB)
                    t15640_ar = ((t289_g))(t15639_ar)
                    l15641_th = t463_g(t15640_ar, t15638_ar, t15636_ar)
                    t15642_ar = concl(l15641_th)
                    l15643_tm_ = rand(t15642_ar)
                    l15644_m = ((t632_g))(l15635_args)
                    t15645_tryr = nothing
                    try
                        l15647_k = t816_g(l15634_op, t15625_a)
                        t15648_ifr = nothing
                        if (ml_lt(l15644_m, l15647_k))
                            t15648_ifr = l15644_m
                        else
                            t15648_ifr = ml_isub(l15644_m, l15647_k)
                        end
                        t15645_tryr = t15648_ifr
                    catch t15649_exn
                        if !(t15649_exn isa MLException); rethrow(); end
                        t15646_tryd = false
                        if !t15646_tryd
                            if ((t15649_exn) isa HolError)
                                t15645_tryr = 0
                                t15646_tryd = true
                            end
                        end
                        if !t15646_tryd; rethrow(); end
                    end
                    l15650_n = t15645_tryr
                    t15651_ifr = nothing
                    if (ml_eq(l15650_n, 0))
                        t15651_ifr = l15641_th
                    else
                        t15652_ar = (((t15617_cell[]))(l15650_n))(l15643_tm_)
                        t15651_ifr = TRANS(l15641_th, t15652_ar)
                    end
                    t15631_ifr = t15651_ifr
                end
                t15627_ifr = t15631_ifr
            end
    return t15627_ifr
end
end
    l15679_GEN_FOL_CONV = (t15653_a) -> begin
    @nospecialize t15653_a
        l15654_cheads = getfield((t15653_a), 1)
        l15655_vheads = getfield((t15653_a), 2)
        t15656_ifr = nothing
        if (ml_eq(l15655_vheads, NIL))
            t15657_ar = (((t339_g))(ml_fst))(l15654_cheads)
            l15658_hops = t918_g(t15657_ar)
            l15668_getmin = (t15659_a) -> begin
    @nospecialize t15659_a
                l15664_ns = t669_g((t15660_a) -> begin
    @nospecialize t15660_a
                    l15661_k = getfield((t15660_a), 1)
                    l15662_n = getfield((t15660_a), 2)
                    t15663_ifr = nothing
                    if (ml_eq(l15661_k, t15659_a))
                        t15663_ifr = l15662_n
                    else
                        t15663_ifr = t266_g(nothing)
                    end
    return t15663_ifr
end, l15654_cheads)
                t15665_ar = ((t632_g))(l15664_ns)
                t15666_ifr = nothing
                if (ml_lt(t15665_ar, 2))
                    t15666_ifr = t266_g(nothing)
                else
                    t15667_tp = t476_g(ml_curried(ml_min, 2), l15664_ns)
                    t15666_ifr = (t15659_a, t15667_tp)
                end
    return t15666_ifr
end
            t15656_ifr = t669_g(l15668_getmin, l15658_hops)
        else
            t15669_ar = ml_append_list(l15655_vheads, l15654_cheads)
            t15670_ar = (((t339_g))(ml_fst))(t15669_ar)
            t15671_ar = t918_g(t15670_ar)
            t15656_ifr = (((t339_g))((t15672_a) -> begin
    @nospecialize t15672_a
                t15673_bl = is_const(t15672_a)
                t15674_br = false
                if t15673_bl
                    t15675_ar = dest_const(t15672_a)
                    t15676_ar = ml_fst(t15675_ar)
                    t15674_br = ml_eq(t15676_ar, "=")
                end
                t15677_ifr = nothing
                if (t15674_br)
                    t15677_ifr = (t15672_a, 2)
                else
                    t15677_ifr = (t15672_a, 0)
                end
    return t15677_ifr
end))(t15671_ar)
        end
        l15678_hddata = t15656_ifr
    return ((t15624_cell[]))(l15678_hddata)
end
    (t15680_a) -> begin
    @nospecialize t15680_a
        l15683_gl = t15680_a
        l15681_asl = getfield((t15680_a), 1)
        l15682_w = getfield((t15680_a), 2)
        t15684_ar = (((t301_g))(l15611_get_thm_heads))(ml_snd)
        l15685_headsp = t450_g(t15684_ar, l15681_asl, (NIL, NIL))
        t15686_ar = ((l15679_GEN_FOL_CONV))(l15685_headsp)
        t15687_ar = ((t6333_g))(t15686_ar)
    return t8749_g(t15687_ar, l15683_gl)
end
end
# source canon.ml:728:443991
function t15688_g(t15689_a, t15690_a)
    @nospecialize t15689_a
    @nospecialize t15690_a
    t15691_scrut = t15690_a
    t15692_m = nothing
    t15693_md = false
    if !t15693_md
        if (((t15691_scrut) isa Application) && ((((getfield((t15691_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t15691_scrut), :fn)), :name)), "!"))) && ((getfield((t15691_scrut), :arg)) isa Abstraction)))
            t15694_ar = ((t15688_g))(t15689_a)
            t15692_m = t6052_g(t15694_ar, t15690_a)
            t15693_md = true
        elseif (((t15691_scrut) isa Application) && ((((getfield((t15691_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t15691_scrut), :fn)), :name)), "?"))) && ((getfield((t15691_scrut), :arg)) isa Abstraction)))
            t15695_ar = ((t15688_g))(t15689_a)
            t15692_m = t6052_g(t15695_ar, t15690_a)
            t15693_md = true
        elseif (((t15691_scrut) isa Application) && ((((getfield((t15691_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t15691_scrut), :fn)), :name)), "?!"))) && ((getfield((t15691_scrut), :arg)) isa Abstraction)))
            t15696_ar = ((t15688_g))(t15689_a)
            t15692_m = t6052_g(t15696_ar, t15690_a)
            t15693_md = true
        end
    end
    if !t15693_md
        if (((t15691_scrut) isa Application) && (((getfield((t15691_scrut), :fn)) isa Application) && (((getfield((getfield((t15691_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t15691_scrut), :fn)), :fn)), :name)), "/\\")))))
            t15697_ar = ((t15688_g))(t15689_a)
            t15692_m = t6067_g(t15697_ar, t15690_a)
            t15693_md = true
        elseif (((t15691_scrut) isa Application) && (((getfield((t15691_scrut), :fn)) isa Application) && (((getfield((getfield((t15691_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t15691_scrut), :fn)), :fn)), :name)), "\\/")))))
            t15698_ar = ((t15688_g))(t15689_a)
            t15692_m = t6067_g(t15698_ar, t15690_a)
            t15693_md = true
        elseif (((t15691_scrut) isa Application) && (((getfield((t15691_scrut), :fn)) isa Application) && (((getfield((getfield((t15691_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t15691_scrut), :fn)), :fn)), :name)), "==>")))))
            t15699_ar = ((t15688_g))(t15689_a)
            t15692_m = t6067_g(t15699_ar, t15690_a)
            t15693_md = true
        elseif (((t15691_scrut) isa Application) && (((getfield((t15691_scrut), :fn)) isa Application) && (((getfield((getfield((t15691_scrut), :fn)), :fn)) isa Constant) && ((ml_equal((getfield((getfield((getfield((t15691_scrut), :fn)), :fn)), :name)), "=")) && (((getfield((getfield((getfield((t15691_scrut), :fn)), :fn)), :ty)) isa TypeApplication) && ((ml_equal((getfield((getfield((getfield((getfield((t15691_scrut), :fn)), :fn)), :ty)), :name)), "fun")) && (((ml_tyarg_list((getfield((getfield((getfield((t15691_scrut), :fn)), :fn)), :ty)))) isa PCons) && ((((getfield((ml_tyarg_list((getfield((getfield((getfield((t15691_scrut), :fn)), :fn)), :ty)))), :head)) isa TypeApplication) && ((ml_equal((getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((t15691_scrut), :fn)), :fn)), :ty)))), :head)), :name)), "bool")) && ((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((getfield((t15691_scrut), :fn)), :fn)), :ty)))), :head)))) isa PNil))) && (((getfield((ml_tyarg_list((getfield((getfield((getfield((t15691_scrut), :fn)), :fn)), :ty)))), :tail)) isa PCons) && ((getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((t15691_scrut), :fn)), :fn)), :ty)))), :tail)), :tail)) isa PNil))))))))))
            t15700_ar = ((t15688_g))(t15689_a)
            t15692_m = t6067_g(t15700_ar, t15690_a)
            t15693_md = true
        end
    end
    if !t15693_md
        if (((t15691_scrut) isa Application) && (((getfield((t15691_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t15691_scrut), :fn)), :name)), "~"))))
            t15701_ar = ((t15688_g))(t15689_a)
            t15692_m = t5977_g(t15701_ar, t15690_a)
            t15693_md = true
        end
    end
    if !t15693_md
        t15692_m = (((t5964_g))(t15689_a))(t15690_a)
        t15693_md = true
    end
    if !t15693_md
        throw(Match_failure("canon.ml", 729, 2))
    end
    return t15692_m
end
function t15688_g(t15702_a)
    @nospecialize t15702_a
    return (t15703_a) -> begin
    @nospecialize t15703_a
        return t15688_g(t15702_a, t15703_a)
end
end
# source canon.ml:739:444442
