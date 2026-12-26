# Generated from HOL Light source `tactics.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source tactics.ml:17:248154
const t8329_g = let
    (NIL, NIL, NIL)
end
# source tactics.ml:19:248199
const t8330_g = let
    (NIL, t8329_g)
end
# source tactics.ml:25:248486
# source tactics.ml:27:248528
function t8331_g(t8332_a, t8333_a)
    Base.Experimental.@force_compile
    @nospecialize t8332_a
    @nospecialize t8333_a
    l8334_a = getfield((t8332_a), 1)
    l8335_w = getfield((t8332_a), 2)
    l8336_a_ = getfield((t8333_a), 1)
    l8337_w_ = getfield((t8333_a), 2)
    t8346_bl = t604_g((t8338_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8338_a
        l8339_s = getfield((t8338_a), 1)
        l8340_th = getfield((t8338_a), 2)
        return (t8341_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8341_a
            l8342_s_ = getfield((t8341_a), 1)
            l8343_th_ = getfield((t8341_a), 2)
            t8344_bl = ml_eq(l8339_s, l8342_s_)
            t8345_br = false
            if t8344_bl
                t8345_br = equals_thm(l8340_th, l8343_th_)
            end
    return t8345_br
end
end, l8334_a, l8336_a_)
    t8347_br = false
    if t8346_bl
        t8348_ar = ml_compare(l8335_w, l8337_w_)
        t8347_br = ml_eq(t8348_ar, 0)
    end
    return t8347_br
end
function t8331_g(t8349_a)
    Base.Experimental.@force_compile
    @nospecialize t8349_a
    return (t8350_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8350_a
        return t8331_g(t8349_a, t8350_a)
end
end
# source tactics.ml:39:249228
# source tactics.ml:46:249606
# source tactics.ml:52:249923
# source tactics.ml:60:250359
# source tactics.ml:72:251124
# source tactics.ml:74:251159
# source tactics.ml:76:251194
# source tactics.ml:82:251483
function t8351_g(t8352_a, t8353_a)
    Base.Experimental.@force_compile
    @nospecialize t8352_a
    @nospecialize t8353_a
    l8354_thms = getfield((t8353_a), 1)
    l8355_w = getfield((t8353_a), 2)
    t8356_tp = (((t7366_g))(t8352_a))(l8355_w)
    t8357_ar = ((t7505_g))(t8352_a)
    t8358_ar = (((t309_g))(t282_g))(t8357_ar)
    t8359_tp = (((t339_g))(t8358_ar))(l8354_thms)
    return (t8359_tp, t8356_tp)
end
function t8351_g(t8360_a)
    Base.Experimental.@force_compile
    @nospecialize t8360_a
    return (t8361_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8361_a
        return t8351_g(t8360_a, t8361_a)
end
end
# source tactics.ml:90:251846
function t8362_g(t8363_a, t8364_a)
    Base.Experimental.@force_compile
    @nospecialize t8363_a
    @nospecialize t8364_a
    l8365_pats1 = getfield((t8363_a), 1)
    l8366_tmin1 = getfield((t8363_a), 2)
    l8367_tyin1 = getfield((t8363_a), 3)
    l8371_i2 = t8364_a
    l8368_pats2 = getfield((t8364_a), 1)
    l8369_tmin2 = getfield((t8364_a), 2)
    l8370_tyin2 = getfield((t8364_a), 3)
    t8372_ar = ((ml_curried(inst, 2)))(l8370_tyin2)
    t8373_ar = ((t7366_g))(l8371_i2)
    t8374_ar = (((t309_g))(t8373_ar))(t8372_ar)
    l8375_tmin = (((t339_g))(t8374_ar))(l8366_tmin1)
    t8376_ar = ((ml_curried(type_subst, 2)))(l8370_tyin2)
    t8377_ar = (((t309_g))(t8376_ar))(t282_g)
    l8378_tyin = (((t339_g))(t8377_ar))(l8367_tyin1)
    l8383_tmin_ = t640_g((t8379_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8379_a
        l8380_x = getfield((t8379_a), 2)
        t8381_ar = ((t829_g))(l8380_x)
        t8382_ar = t416_g(t8381_ar, l8375_tmin)
    return ml_not(t8382_ar)
end, l8369_tmin2)
    l8388_tyin_ = t640_g((t8384_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8384_a
        l8385_a = getfield((t8384_a), 2)
        t8386_ar = ((t829_g))(l8385_a)
        t8387_ar = t416_g(t8386_ar, l8378_tyin)
    return ml_not(t8387_ar)
end, l8370_tyin2)
    t8389_tp = ml_append_list(l8378_tyin, l8388_tyin_)
    t8390_tp = ml_append_list(l8375_tmin, l8383_tmin_)
    t8391_tp = ml_append_list(l8365_pats1, l8368_pats2)
    return (t8391_tp, t8390_tp, t8389_tp)
end
function t8362_g(t8392_a)
    Base.Experimental.@force_compile
    @nospecialize t8392_a
    return (t8393_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8393_a
        return t8362_g(t8392_a, t8393_a)
end
end
# source tactics.ml:102:252511
const t8394_g = let
    t8395_ar = t5809_g("_FALSITY_ = F")
    t8298_g(t8395_ar)
end
# source tactics.ml:104:252561
const t8396_g = let
    t8397_ar = ((t6735_g))(t8394_g)
    t8398_ar = ml_fst(t8397_ar)
    l8399_pth = t6678_g(t8398_ar)
    t8400_ar = t5809_g("_FALSITY_")
    l8401_qth = ASSUME(t8400_ar)
    (t8402_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8402_a
        l8403_asl = getfield((t8402_a), 1)
        l8404_c = getfield((t8402_a), 2)
        t8405_ar = (((t7246_g))(l8404_c))(l8399_pth)
        t8406_ar = ((t374_g))(l8403_asl)
        t8407_ar = t450_g(t6728_g, t8406_ar, t8405_ar)
    return t6468_g(l8401_qth, t8407_ar)
end
end
# source tactics.ml:114:253055
const t8408_g = let
    l8415_fake_thm = (t8409_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8409_a
        l8410_asl = getfield((t8409_a), 1)
        l8411_w = getfield((t8409_a), 2)
        t8412_ar = (((t301_g))(t783_g))(hyp)
        t8413_ar = (((t301_g))(t8412_ar))(ml_snd)
        l8414_asms = t450_g(t8413_ar, l8410_asl, NIL)
    return ((t8396_g))((l8414_asms, l8411_w))
end
    l8416_false_tm = t5809_g("_FALSITY_")
    (t8417_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8417_a
        return (t8418_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8418_a
            l8419_asl = getfield((t8418_a), 1)
            l8420_w = getfield((t8418_a), 2)
            t8421_lv = ((t8417_a))((l8419_asl, l8420_w))
            l8426_res = t8421_lv
            l8422_mvs = getfield((getfield((t8421_lv), 1)), 1)
            l8423_i = getfield((getfield((t8421_lv), 1)), 2)
            l8424_gls = getfield((t8421_lv), 2)
            l8425_just = getfield((t8421_lv), 3)
            l8427_ths = (((t339_g))(l8415_fake_thm))(l8424_gls)
            t8428_ar = (((l8425_just))(t8329_g))(l8427_ths)
            t8429_lv = dest_thm(t8428_ar)
            l8430_asl_ = getfield((t8429_lv), 1)
            l8431_w_ = getfield((t8429_lv), 2)
            t8432_lv = t8351_g(l8423_i, (l8419_asl, l8420_w))
            l8433_asl__ = getfield((t8432_lv), 1)
            l8434_w__ = getfield((t8432_lv), 2)
            l8440_maxasms = t450_g((t8435_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8435_a
                l8436_th = getfield((t8435_a), 2)
                t8437_ar = hyp(l8436_th)
                t8438_ar = concl(l8436_th)
                t8439_ar = t777_g(t8438_ar, t8437_ar)
    return ((t783_g))(t8439_ar)
end, l8433_asl__, NIL)
            t8441_bl = aconv(l8431_w_, l8434_w__)
            t8442_br = false
            if t8441_bl
                t8443_ar = t796_g(l8430_asl_, PCons(l8416_false_tm, NIL))
                t8442_br = t592_g((t8444_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8444_a
                    t8445_ar = ((ml_curried(aconv, 2)))(t8444_a)
    return t620_g(t8445_ar, l8440_maxasms)
end, t8443_ar)
            end
            t8446_ifr = nothing
            if (t8442_br)
                t8446_ifr = l8426_res
            else
                t8446_ifr = ml_failwith("VALID: Invalid tactic")
            end
    return t8446_ifr
end
end
end
# source tactics.ml:134:253901
const t8447_initres = let
    l8450_propagate_empty = (t8448_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8448_a
        return (t8449_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8449_a
            if ((t8449_a) isa PNil)
            else
                throw(Match_failure("tactics.ml", 135, 29))
            end
    return NIL
end
end
    l8454_propagate_thm = (t8451_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8451_a
        return (t8452_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8452_a
            return (t8453_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8453_a
                if ((t8453_a) isa PNil)
                else
                    throw(Match_failure("tactics.ml", 136, 30))
                end
    return t7505_g(t8452_a, t8451_a)
end
end
end
    l8467_compose_justs = (t8455_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8455_a
        return (t8456_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8456_a
            return (t8457_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8457_a
                return (t8458_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8458_a
                    return (t8459_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8459_a
                        return (t8460_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8460_a
                            t8461_lv = t724_g(t8455_a, t8460_a)
                            l8462_ths1 = getfield((t8461_lv), 1)
                            l8463_ths2 = getfield((t8461_lv), 2)
                            t8464_c = (((t8457_a))(t8459_a))(l8463_ths2)
                            t8465_ar = t8362_g(t8458_a, t8459_a)
                            t8466_c = (((t8456_a))(t8465_ar))(l8462_ths1)
    return PCons(t8466_c, t8464_c)
end
end
end
end
end
end
    t8468_cell = MLRef(nothing)
    t8468_cell[] = (t8469_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8469_a
        return (t8470_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8470_a
            t8471_scrut = (t8469_a, t8470_a)
            t8472_m = nothing
            t8473_md = false
            if !t8473_md
                if (((getfield((t8471_scrut), 1)) isa PNil) && ((getfield((t8471_scrut), 2)) isa PNil))
                    t8472_m = (t8330_g, NIL, l8450_propagate_empty)
                    t8473_md = true
                end
            end
            if !t8473_md
                l8475_tac = nothing
                l8474_tacs = nothing
                l8477_goal = nothing
                l8476_goals = nothing
                if (((getfield((t8471_scrut), 1)) isa PCons) && ((getfield((t8471_scrut), 2)) isa PCons))
                    l8475_tac = getfield((getfield((t8471_scrut), 1)), :head)
                    l8474_tacs = getfield((getfield((t8471_scrut), 1)), :tail)
                    l8477_goal = getfield((getfield((t8471_scrut), 2)), :head)
                    l8476_goals = getfield((getfield((t8471_scrut), 2)), :tail)
                    t8478_lv = ((l8475_tac))(l8477_goal)
                    l8479_mvs1 = getfield((getfield((t8478_lv), 1)), 1)
                    l8480_insts1 = getfield((getfield((t8478_lv), 1)), 2)
                    l8481_gls1 = getfield((t8478_lv), 2)
                    l8482_just1 = getfield((t8478_lv), 3)
                    t8483_ar = ((t8351_g))(l8480_insts1)
                    l8484_goals_ = (((t339_g))(t8483_ar))(l8476_goals)
                    t8485_lv = (((t8468_cell[]))(l8474_tacs))(l8484_goals_)
                    l8486_mvs2 = getfield((getfield((t8485_lv), 1)), 1)
                    l8487_insts2 = getfield((getfield((t8485_lv), 1)), 2)
                    l8488_gls2 = getfield((t8485_lv), 2)
                    l8489_just2 = getfield((t8485_lv), 3)
                    t8490_ar = ((t632_g))(l8481_gls1)
                    t8491_tp = (((((l8467_compose_justs))(t8490_ar))(l8482_just1))(l8489_just2))(l8487_insts2)
                    t8492_ar = ((t8351_g))(l8487_insts2)
                    t8493_ar = (((t339_g))(t8492_ar))(l8481_gls1)
                    t8494_tp = ml_append_list(t8493_ar, l8488_gls2)
                    t8495_tp = t8362_g(l8480_insts1, l8487_insts2)
                    t8496_tp = t783_g(l8479_mvs1, l8486_mvs2)
                    t8497_tp = (t8496_tp, t8495_tp)
                    t8472_m = (t8497_tp, t8494_tp, t8491_tp)
                    t8473_md = true
                end
            end
            if !t8473_md
                t8472_m = ml_failwith("seqapply: Length mismatch")
                t8473_md = true
            end
            if !t8473_md
                throw(Match_failure("tactics.ml", 140, 27))
            end
    return t8472_m
end
end
    l8505_justsequence = (t8498_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8498_a
        return (t8499_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8499_a
            return (t8500_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8500_a
                return (t8501_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8501_a
                    return (t8502_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8502_a
                        t8503_ar = (((t8499_a))(t8501_a))(t8502_a)
                        t8504_ar = t8362_g(t8500_a, t8501_a)
    return (((t8498_a))(t8504_ar))(t8503_ar)
end
end
end
end
end
    l8524_tacsequence = (t8506_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8506_a
        l8507_mvs1 = getfield((getfield((t8506_a), 1)), 1)
        l8508_insts1 = getfield((getfield((t8506_a), 1)), 2)
        l8509_gls1 = getfield((t8506_a), 2)
        l8510_just1 = getfield((t8506_a), 3)
        return (t8511_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8511_a
            t8512_lv = (((t8468_cell[]))(t8511_a))(l8509_gls1)
            l8513_mvs2 = getfield((getfield((t8512_lv), 1)), 1)
            l8514_insts2 = getfield((getfield((t8512_lv), 1)), 2)
            l8515_gls2 = getfield((t8512_lv), 2)
            l8516_just2 = getfield((t8512_lv), 3)
            l8517_jst = ((((l8505_justsequence))(l8510_just1))(l8516_just2))(l8514_insts2)
            t8518_ifr = nothing
            if (ml_eq(l8515_gls2, NIL))
                t8519_ar = (((l8517_jst))(t8329_g))(NIL)
                t8518_ifr = ((l8454_propagate_thm))(t8519_ar)
            else
                t8518_ifr = l8517_jst
            end
            l8520_just = t8518_ifr
            t8521_tp = t8362_g(l8508_insts1, l8514_insts2)
            t8522_tp = t783_g(l8507_mvs1, l8513_mvs2)
            t8523_tp = (t8522_tp, t8521_tp)
    return (t8523_tp, l8515_gls2, l8520_just)
end
end
    l8533_then_ = (t8525_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8525_a
        return (t8526_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8526_a
            return (t8527_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8527_a
                t8528_lv = ((t8525_a))(t8527_a)
                l8530_gstate = t8528_lv
                l8529_gls = getfield((t8528_lv), 2)
                t8531_ar = ((t632_g))(l8529_gls)
                t8532_ar = t576_g(t8526_a, t8531_ar)
    return (((l8524_tacsequence))(l8530_gstate))(t8532_ar)
end
end
end
    l8541_thenl_ = (t8534_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8534_a
        return (t8535_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8535_a
            return (t8536_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8536_a
                t8537_lv = ((t8534_a))(t8536_a)
                l8539_gstate = t8537_lv
                l8538_gls = getfield((t8537_lv), 2)
                t8540_ifr = nothing
                if (ml_eq(l8538_gls, NIL))
                    t8540_ifr = (((l8524_tacsequence))(l8539_gstate))(NIL)
                else
                    t8540_ifr = (((l8524_tacsequence))(l8539_gstate))(t8535_a)
                end
    return t8540_ifr
end
end
end
    t8544_lv = (l8533_then_, l8541_thenl_, (t8542_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8542_a
        return (t8543_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8543_a
    return (((l8541_thenl_))(t8542_a))(PCons(t8543_a, NIL))
end
end)
    l8545_then_ = getfield((t8544_lv), 1)
    l8546_thenl_ = getfield((t8544_lv), 2)
    l8547_then1_ = getfield((t8544_lv), 3)
    (l8545_then_, l8546_thenl_, l8547_then1_)
end
const t8548_g = getfield(t8447_initres, 1)
const t8549_g = getfield(t8447_initres, 2)
const t8550_g = getfield(t8447_initres, 3)
# source tactics.ml:167:255513
function t8551_g(t8552_a, t8553_a, t8554_a)
    Base.Experimental.@force_compile
    @nospecialize t8552_a
    @nospecialize t8553_a
    @nospecialize t8554_a
    t8555_tryr = nothing
    try
        t8555_tryr = ((t8552_a))(t8554_a)
    catch t8557_exn
        if !(t8557_exn isa MLException); rethrow(); end
        t8556_tryd = false
        if !t8556_tryd
            if ((t8557_exn) isa HolError)
                t8555_tryr = ((t8553_a))(t8554_a)
                t8556_tryd = true
            end
        end
        if !t8556_tryd; rethrow(); end
    end
    return t8555_tryr
end
function t8551_g(t8558_a)
    Base.Experimental.@force_compile
    @nospecialize t8558_a
    return (t8559_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8559_a
        return (t8560_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8560_a
        return t8551_g(t8558_a, t8559_a, t8560_a)
end
end
end
# source tactics.ml:171:255622
function t8561_g(t8562_a, t8563_a)
    Base.Experimental.@force_compile
    @nospecialize t8562_a
    @nospecialize t8563_a
    return ml_failwith(t8562_a)
end
function t8561_g(t8564_a)
    Base.Experimental.@force_compile
    @nospecialize t8564_a
    return (t8565_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8565_a
        return t8561_g(t8564_a, t8565_a)
end
end
# source tactics.ml:174:255688
const t8566_g = let
    ((t8561_g))("NO_TAC")
end
# source tactics.ml:177:255734
function t8567_g(t8568_a)
    Base.Experimental.@force_compile
    @nospecialize t8568_a
    return (t8330_g, PCons(t8568_a, NIL), (t8569_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8569_a
        return (t8570_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8570_a
            l8571_th = nothing
            if (((t8570_a) isa PCons) && ((getfield((t8570_a), :tail)) isa PNil))
                l8571_th = getfield((t8570_a), :head)
            else
                throw(Match_failure("tactics.ml", 178, 39))
            end
    return l8571_th
end
end)
end
# source tactics.ml:180:255802
function t8572_g(t8573_a)
    Base.Experimental.@force_compile
    @nospecialize t8573_a
    return (((t8551_g))(t8573_a))(t8567_g)
end
# source tactics.ml:183:255840
function t8574_g(t8575_a, t8576_a)
    Base.Experimental.@force_compile
    @nospecialize t8575_a
    @nospecialize t8576_a
    t8577_ar = ((t8574_g))(t8575_a)
    t8578_ar = (((t8548_g))(t8575_a))(t8577_ar)
    return t8551_g(t8578_ar, t8567_g, t8576_a)
end
function t8574_g(t8579_a)
    Base.Experimental.@force_compile
    @nospecialize t8579_a
    return (t8580_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8580_a
        return t8574_g(t8579_a, t8580_a)
end
end
# source tactics.ml:186:255909
function t8581_g(t8582_a)
    Base.Experimental.@force_compile
    @nospecialize t8582_a
    return t450_g((t8583_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8583_a
        return (t8584_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8584_a
    return (((t8548_g))(t8583_a))(t8584_a)
end
end, t8582_a, t8567_g)
end
# source tactics.ml:189:255977
function t8585_g(t8586_a, t8587_a)
    Base.Experimental.@force_compile
    @nospecialize t8586_a
    @nospecialize t8587_a
    return ((((t476_g))((t8588_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8588_a
        return (t8589_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8589_a
    return (((t8551_g))(t8588_a))(t8589_a)
end
end))(t8586_a))(t8587_a)
end
function t8585_g(t8590_a)
    Base.Experimental.@force_compile
    @nospecialize t8590_a
    return (t8591_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8591_a
        return t8585_g(t8590_a, t8591_a)
end
end
# source tactics.ml:192:256079
function t8592_g(t8593_a, t8594_a)
    Base.Experimental.@force_compile
    @nospecialize t8593_a
    @nospecialize t8594_a
    t8595_ar = (((t339_g))(t8593_a))(t8594_a)
    return t8581_g(t8595_ar)
end
function t8592_g(t8596_a)
    Base.Experimental.@force_compile
    @nospecialize t8596_a
    return (t8597_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8597_a
        return t8592_g(t8596_a, t8597_a)
end
end
# source tactics.ml:195:256130
function t8598_g(t8599_a, t8600_a)
    Base.Experimental.@force_compile
    @nospecialize t8599_a
    @nospecialize t8600_a
    t8601_ar = (((t339_g))(t8599_a))(t8600_a)
    return ((t8585_g))(t8601_ar)
end
function t8598_g(t8602_a)
    Base.Experimental.@force_compile
    @nospecialize t8602_a
    return (t8603_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8603_a
        return t8598_g(t8602_a, t8603_a)
end
end
# source tactics.ml:198:256181
function t8604_g(t8605_a, t8606_a)
    Base.Experimental.@force_compile
    @nospecialize t8605_a
    @nospecialize t8606_a
    t8607_lv = ((t8605_a))(t8606_a)
    l8610_gstate = t8607_lv
    l8608_meta = getfield((t8607_lv), 1)
    l8609_gl = getfield((t8607_lv), 2)
    t8611_bl = ml_eq(l8608_meta, t8330_g)
    t8612_br = false
    if t8611_bl
        t8613_ar = ((t632_g))(l8609_gl)
        t8614_bl = ml_eq(t8613_ar, 1)
        t8615_br = false
        if t8614_bl
            t8616_ar = t325_g(l8609_gl)
            t8615_br = t8331_g(t8616_ar, t8606_a)
        end
        t8612_br = t8615_br
    end
    t8617_ifr = nothing
    if (t8612_br)
        t8617_ifr = ml_failwith("CHANGED_TAC")
    else
        t8617_ifr = l8610_gstate
    end
    return t8617_ifr
end
function t8604_g(t8618_a)
    Base.Experimental.@force_compile
    @nospecialize t8618_a
    return (t8619_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8619_a
        return t8604_g(t8618_a, t8619_a)
end
end
# source tactics.ml:204:256388
function t8620_g(t8621_a, t8622_a)
    Base.Experimental.@force_compile
    @nospecialize t8621_a
    @nospecialize t8622_a
    t8623_ifr = nothing
    if (ml_le(t8621_a, 0))
        t8623_ifr = t8567_g
    else
        t8624_ar = ml_isub(t8621_a, 1)
        t8625_ar = t8620_g(t8624_ar, t8622_a)
        t8623_ifr = (((t8548_g))(t8622_a))(t8625_ar)
    end
    return t8623_ifr
end
function t8620_g(t8626_a)
    Base.Experimental.@force_compile
    @nospecialize t8626_a
    return (t8627_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8627_a
        return t8620_g(t8626_a, t8627_a)
end
end
# source tactics.ml:211:256729
function t8628_g(t8629_a, t8630_a, t8631_a)
    Base.Experimental.@force_compile
    @nospecialize t8629_a
    @nospecialize t8630_a
    @nospecialize t8631_a
    t8632_ar = ((t8630_a))(t8631_a)
    return ((t8629_a))(t8632_ar)
end
function t8628_g(t8633_a)
    Base.Experimental.@force_compile
    @nospecialize t8633_a
    return (t8634_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8634_a
        return (t8635_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8635_a
        return t8628_g(t8633_a, t8634_a, t8635_a)
end
end
end
# source tactics.ml:214:256842
function t8636_g(t8637_a, t8638_a, t8639_a, t8640_a)
    Base.Experimental.@force_compile
    @nospecialize t8637_a
    @nospecialize t8638_a
    @nospecialize t8639_a
    @nospecialize t8640_a
    t8641_tryr = nothing
    try
        t8641_tryr = (((t8637_a))(t8639_a))(t8640_a)
    catch t8643_exn
        if !(t8643_exn isa MLException); rethrow(); end
        t8642_tryd = false
        if !t8642_tryd
            if ((t8643_exn) isa HolError)
                t8641_tryr = (((t8638_a))(t8639_a))(t8640_a)
                t8642_tryd = true
            end
        end
        if !t8642_tryd; rethrow(); end
    end
    return t8641_tryr
end
function t8636_g(t8644_a)
    Base.Experimental.@force_compile
    @nospecialize t8644_a
    return (t8645_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8645_a
        return (t8646_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8646_a
        return (t8647_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8647_a
        return t8636_g(t8644_a, t8645_a, t8646_a, t8647_a)
end
end
end
end
# source tactics.ml:218:256995
function t8648_g(t8649_a, t8650_a, t8651_a)
    Base.Experimental.@force_compile
    @nospecialize t8649_a
    @nospecialize t8650_a
    @nospecialize t8651_a
    t8652_ar = ((t8648_g))(t8649_a)
    t8653_ar = (((t8628_g))(t8649_a))(t8652_ar)
    return t8636_g(t8653_ar, t282_g, t8650_a, t8651_a)
end
function t8648_g(t8654_a)
    Base.Experimental.@force_compile
    @nospecialize t8654_a
    return (t8655_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8655_a
        return (t8656_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8656_a
        return t8648_g(t8654_a, t8655_a, t8656_a)
end
end
end
# source tactics.ml:221:257091
const t8657_g = let
    t8658_cell = MLRef(nothing)
    t8658_cell[] = (t8659_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8659_a
        return (t8660_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8660_a
            return (t8661_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8661_a
                return (t8662_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8662_a
                    t8663_tryr = nothing
                    try
                        t8665_ar = (((t8658_cell[]))(t8659_a))(t8660_a)
                        t8663_tryr = ((((t8659_a))(t8665_ar))(t8661_a))(t8662_a)
                    catch t8666_exn
                        if !(t8666_exn isa MLException); rethrow(); end
                        t8664_tryd = false
                        if !t8664_tryd
                            if ((t8666_exn) isa HolError)
                                t8663_tryr = (((t8660_a))(t8661_a))(t8662_a)
                                t8664_tryd = true
                            end
                        end
                        if !t8664_tryd; rethrow(); end
                    end
    return t8663_tryr
end
end
end
end
    t8658_cell[]
end
# source tactics.ml:226:257270
const t8667_g = let
    t282_g
end
# source tactics.ml:229:257308
function t8668_g(t8669_a, t8670_a)
    Base.Experimental.@force_compile
    @nospecialize t8669_a
    @nospecialize t8670_a
    return ml_failwith("NO_THEN")
end
function t8668_g(t8671_a)
    Base.Experimental.@force_compile
    @nospecialize t8671_a
    return (t8672_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8672_a
        return t8668_g(t8671_a, t8672_a)
end
end
# source tactics.ml:232:257377
function t8673_g(t8674_a)
    Base.Experimental.@force_compile
    @nospecialize t8674_a
    return t450_g((t8675_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8675_a
        return (t8676_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8676_a
    return (((t8628_g))(t8675_a))(t8676_a)
end
end, t8674_a, t8667_g)
end
# source tactics.ml:235:257456
function t8677_g(t8678_a)
    Base.Experimental.@force_compile
    @nospecialize t8678_a
    return t476_g((t8679_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8679_a
        return (t8680_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8680_a
    return (((t8636_g))(t8679_a))(t8680_a)
end
end, t8678_a)
end
# source tactics.ml:244:257933
function t8681_g(t8682_a, t8683_a, t8684_a)
    Base.Experimental.@force_compile
    @nospecialize t8682_a
    @nospecialize t8683_a
    @nospecialize t8684_a
    l8685_asl = getfield((t8684_a), 1)
    l8686_w = getfield((t8684_a), 2)
    return (t8330_g, PCons((PCons((t8682_a, t8683_a), l8685_asl), l8686_w), NIL), (t8687_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8687_a
        return (t8688_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8688_a
            l8689_th = nothing
            if (((t8688_a) isa PCons) && ((getfield((t8688_a), :tail)) isa PNil))
                l8689_th = getfield((t8688_a), :head)
            else
                throw(Match_failure("tactics.ml", 247, 18))
            end
            t8690_ar = t7505_g(t8687_a, t8683_a)
    return t6468_g(t8690_ar, l8689_th)
end
end)
end
function t8681_g(t8691_a)
    Base.Experimental.@force_compile
    @nospecialize t8691_a
    return (t8692_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8692_a
        return (t8693_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8693_a
        return t8681_g(t8691_a, t8692_a, t8693_a)
end
end
end
# source tactics.ml:249:258086
const t8694_g = let
    ((t8681_g))("")
end
# source tactics.ml:255:258360
function t8695_g(t8696_a, t8697_a, t8698_a)
    Base.Experimental.@force_compile
    @nospecialize t8696_a
    @nospecialize t8697_a
    @nospecialize t8698_a
    l8701_g = t8698_a
    l8699_asl = getfield((t8698_a), 1)
    l8700_w = getfield((t8698_a), 2)
    t8705_ar = t684_g((t8702_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8702_a
        l8703_th = getfield((t8702_a), 2)
        t8704_ar = concl(l8703_th)
    return ml_eq(t8704_ar, t8697_a)
end, l8699_asl)
    t8706_ar = ml_snd(t8705_ar)
    return (((t8696_a))(t8706_ar))(l8701_g)
end
function t8695_g(t8707_a)
    Base.Experimental.@force_compile
    @nospecialize t8707_a
    return (t8708_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8708_a
        return (t8709_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8709_a
        return t8695_g(t8707_a, t8708_a, t8709_a)
end
end
end
# source tactics.ml:259:258498
function t8710_g(t8711_a, t8712_a)
    Base.Experimental.@force_compile
    @nospecialize t8711_a
    @nospecialize t8712_a
    t8713_m = nothing
    t8714_md = false
    if !t8714_md
        l8716_th = nothing
        l8715_asl = nothing
        l8717_w = nothing
        if ((getfield((t8712_a), 1)) isa PCons)
            l8716_th = getfield((getfield((getfield((t8712_a), 1)), :head)), 2)
            l8715_asl = getfield((getfield((t8712_a), 1)), :tail)
            l8717_w = getfield((t8712_a), 2)
            t8713_m = (((t8711_a))(l8716_th))((l8715_asl, l8717_w))
            t8714_md = true
        end
    end
    if !t8714_md
        t8713_m = ml_failwith("POP_ASSUM: No assumption to pop")
        t8714_md = true
    end
    if !t8714_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t8713_m
end
function t8710_g(t8718_a)
    Base.Experimental.@force_compile
    @nospecialize t8718_a
    return (t8719_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8719_a
        return t8710_g(t8718_a, t8719_a)
end
end
# source tactics.ml:264:258658
function t8720_g(t8721_a, t8722_a)
    Base.Experimental.@force_compile
    @nospecialize t8721_a
    @nospecialize t8722_a
    l8723_asl = getfield((t8722_a), 1)
    l8724_w = getfield((t8722_a), 2)
    t8725_ar = (((t339_g))(ml_snd))(l8723_asl)
    return (((t8721_a))(t8725_ar))((l8723_asl, l8724_w))
end
function t8720_g(t8726_a)
    Base.Experimental.@force_compile
    @nospecialize t8726_a
    return (t8727_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8727_a
        return t8720_g(t8726_a, t8727_a)
end
end
# source tactics.ml:267:258767
function t8728_g(t8729_a, t8730_a)
    Base.Experimental.@force_compile
    @nospecialize t8729_a
    @nospecialize t8730_a
    l8731_asl = getfield((t8730_a), 1)
    l8732_w = getfield((t8730_a), 2)
    t8733_ar = (((t339_g))(ml_snd))(l8731_asl)
    return (((t8729_a))(t8733_ar))((NIL, l8732_w))
end
function t8728_g(t8734_a)
    Base.Experimental.@force_compile
    @nospecialize t8734_a
    return (t8735_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8735_a
        return t8728_g(t8734_a, t8735_a)
end
end
# source tactics.ml:270:258877
function t8736_g(t8737_a)
    Base.Experimental.@force_compile
    @nospecialize t8737_a
    t8738_ar = ((t8592_g))(t8737_a)
    return ((t8720_g))(t8738_ar)
end
# source tactics.ml:273:258964
function t8739_g(t8740_a, t8741_a)
    Base.Experimental.@force_compile
    @nospecialize t8740_a
    @nospecialize t8741_a
    l8744_g = t8741_a
    l8742_asl = getfield((t8741_a), 1)
    l8743_w = getfield((t8741_a), 2)
    return t695_g((t8745_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8745_a
        l8746_th = getfield((t8745_a), 2)
    return (((t8740_a))(l8746_th))(l8744_g)
end, l8742_asl)
end
function t8739_g(t8747_a)
    Base.Experimental.@force_compile
    @nospecialize t8747_a
    return (t8748_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8748_a
        return t8739_g(t8747_a, t8748_a)
end
end
# source tactics.ml:276:259074
function t8749_g(t8750_a, t8751_a)
    Base.Experimental.@force_compile
    @nospecialize t8750_a
    @nospecialize t8751_a
    l8752_asl = getfield((t8751_a), 1)
    l8753_w = getfield((t8751_a), 2)
    t8754_ar = ((t374_g))(l8752_asl)
    t8759_ar = t8592_g((t8755_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8755_a
        l8756_s = getfield((t8755_a), 1)
        l8757_th = getfield((t8755_a), 2)
        t8758_ar = ((t8750_a))(l8757_th)
    return (((t8681_g))(l8756_s))(t8758_ar)
end, t8754_ar)
    t8760_ar = ((t284_g))(t8567_g)
    t8761_ar = ((t8728_g))(t8760_ar)
    return ((((t8548_g))(t8761_ar))(t8759_ar))((l8752_asl, l8753_w))
end
function t8749_g(t8762_a)
    Base.Experimental.@force_compile
    @nospecialize t8762_a
    return (t8763_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8763_a
        return t8749_g(t8762_a, t8763_a)
end
end
# source tactics.ml:285:259538
function t8764_g(t8765_a, t8766_a, t8767_a)
    Base.Experimental.@force_compile
    @nospecialize t8765_a
    @nospecialize t8766_a
    @nospecialize t8767_a
    l8770_gl = t8767_a
    l8768_asl = getfield((t8767_a), 1)
    l8769_w = getfield((t8767_a), 2)
    t8771_tryr = nothing
    try
        t8771_tryr = t816_g(t8765_a, l8768_asl)
    catch t8773_exn
        if !(t8773_exn isa MLException); rethrow(); end
        t8772_tryd = false
        if !t8772_tryd
            if ((t8773_exn) isa HolError)
                t8774_ar = ml_string_concat("USE_TAC: didn't find assumption ", t8765_a)
                t8771_tryr = ml_failwith(t8774_ar)
                t8772_tryd = true
            end
        end
        if !t8772_tryd; rethrow(); end
    end
    l8775_th = t8771_tryr
    return (((t8766_a))(l8775_th))(l8770_gl)
end
function t8764_g(t8776_a)
    Base.Experimental.@force_compile
    @nospecialize t8776_a
    return (t8777_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8777_a
        return (t8778_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8778_a
        return t8764_g(t8776_a, t8777_a, t8778_a)
end
end
end
# source tactics.ml:291:259740
function t8779_g(t8780_a, t8781_a, t8782_a)
    Base.Experimental.@force_compile
    @nospecialize t8780_a
    @nospecialize t8781_a
    @nospecialize t8782_a
    l8783_asl = getfield((t8782_a), 1)
    l8784_w = getfield((t8782_a), 2)
    t8785_tryr = nothing
    try
        t8785_tryr = t816_g(t8780_a, l8783_asl)
    catch t8787_exn
        if !(t8787_exn isa MLException); rethrow(); end
        t8786_tryd = false
        if !t8786_tryd
            if ((t8787_exn) isa HolError)
                t8788_ar = ml_string_concat("USE_TAC: didn't find assumption ", t8780_a)
                t8785_tryr = ml_failwith(t8788_ar)
                t8786_tryd = true
            end
        end
        if !t8786_tryd; rethrow(); end
    end
    l8789_th = t8785_tryr
    t8790_ar = (((t339_g))(ml_fst))(l8783_asl)
    t8791_ar = t752_g(t8780_a, t8790_ar)
    t8792_lv = t724_g(t8791_ar, l8783_asl)
    l8793_asl1 = getfield((t8792_lv), 1)
    l8794_asl2 = getfield((t8792_lv), 2)
    t8795_ar = t332_g(l8794_asl2)
    l8796_asl_ = ml_append_list(l8793_asl1, t8795_ar)
    return (((t8781_a))(l8789_th))((l8796_asl_, l8784_w))
end
function t8779_g(t8797_a)
    Base.Experimental.@force_compile
    @nospecialize t8797_a
    return (t8798_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8798_a
        return (t8799_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8799_a
        return t8779_g(t8797_a, t8798_a, t8799_a)
end
end
end
# source tactics.ml:299:260038
function t8800_g(t8801_a)
    Base.Experimental.@force_compile
    @nospecialize t8801_a
    l8802_asl = getfield((t8801_a), 1)
    l8803_g = getfield((t8801_a), 2)
    l8804_idx = ml_ref(0)
    l8808_has = (t8805_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8805_a
    return t620_g((t8806_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8806_a
            l8807_name_ = getfield((t8806_a), 1)
    return ml_eq(t8805_a, l8807_name_)
end, l8802_asl)
end
    t8809_cell = MLRef(nothing)
    t8809_cell[] = (t8810_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8810_a
        t8811_ar = ml_deref(l8804_idx)
        t8812_ar = ml_string_of_int(t8811_ar)
        l8813_n = ml_string_concat("H", t8812_ar)
        t8814_ar = ml_deref(l8804_idx)
        t8815_ar = ml_iadd(t8814_ar, 1)
        t8816_disc = ml_assign!(l8804_idx, t8815_ar)
        t8817_ifr = nothing
        if (((l8808_has))(l8813_n))
            t8817_ifr = ((t8809_cell[]))(nothing)
        else
            t8817_ifr = l8813_n
        end
    return t8817_ifr
end
    l8823_asl = (((t339_g))((t8818_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8818_a
        l8819_name = getfield((t8818_a), 1)
        l8820_a = getfield((t8818_a), 2)
        t8821_ifr = nothing
        if (ml_eq(l8819_name, ""))
            t8822_tp = ((t8809_cell[]))(nothing)
            t8821_ifr = (t8822_tp, l8820_a)
        else
            t8821_ifr = (l8819_name, l8820_a)
        end
    return t8821_ifr
end))(l8802_asl)
    return t8567_g((l8823_asl, l8803_g))
end
# source tactics.ml:319:260881
function t8824_g(t8825_a, t8826_a, t8827_a)
    Base.Experimental.@force_compile
    @nospecialize t8825_a
    @nospecialize t8826_a
    @nospecialize t8827_a
    l8830_g = t8827_a
    l8828_asl = getfield((t8827_a), 1)
    l8829_w = getfield((t8827_a), 2)
    t8831_ar = (((t339_g))(ml_snd))(l8828_asl)
    t8832_ar = ml_append_list(t8831_ar, t8826_a)
    return (((t8825_a))(t8832_ar))(l8830_g)
end
function t8824_g(t8833_a)
    Base.Experimental.@force_compile
    @nospecialize t8833_a
    return (t8834_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8834_a
        return (t8835_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8835_a
        return t8824_g(t8833_a, t8834_a, t8835_a)
end
end
end
# source tactics.ml:322:261000
const t8836_g = let
    l8842_ident = (t8837_a) -> begin
    @nospecialize t8837_a
        t8838_m = nothing
        t8839_md = false
        if !t8839_md
            l8841_s = nothing
            l8840_rest = nothing
            if (((t8837_a) isa PCons) && ((getfield((t8837_a), :head)) isa _C24))
                l8841_s = getfield((getfield((t8837_a), :head)), :f1)
                l8840_rest = getfield((t8837_a), :tail)
                if (((t2800_g))(l8841_s))
                    t8838_m = (l8841_s, l8840_rest)
                    t8839_md = true
                end
            end
        end
        if !t8839_md
            t8838_m = ml_raise(_Es23)
            t8839_md = true
        end
        if !t8839_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t8838_m
end
    l8843_parse_using = ((t4763_g))(l8842_ident)
    l8850_HYP_LIST = (t8844_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8844_a
        return (t8845_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8845_a
    return t463_g((t8846_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8846_a
                return (t8847_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8847_a
                    return (t8848_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8848_a
    return (((t8764_g))(t8846_a))((t8849_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8849_a
    return ((t8847_a))(PCons(t8849_a, t8848_a))
end)
end
end
end, t8845_a, t8844_a)
end
end
    (t8851_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8851_a
        return (t8852_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8852_a
            t8853_ar = (((t4788_g))("Using pattern"))(l8843_parse_using)
            t8854_ar = (((t301_g))(t8853_ar))(t4916_g)
            t8855_lv = t301_g(t8854_ar, t926_g, t8852_a)
            l8856_l = getfield((t8855_lv), 1)
            l8857_rest = getfield((t8855_lv), 2)
            t8858_ifr = nothing
            if (ml_eq(l8857_rest, NIL))
                t8858_ifr = (((l8850_HYP_LIST))(t8851_a))(l8856_l)
            else
                t8858_ifr = ml_failwith("Invalid using pattern")
            end
    return t8858_ifr
end
end
end
# source tactics.ml:337:261639
const t8859_g = let
    l8863_propagate_thm = (t8860_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8860_a
        return (t8861_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8861_a
            return (t8862_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8862_a
                if ((t8862_a) isa PNil)
                else
                    throw(Match_failure("tactics.ml", 338, 30))
                end
    return t7505_g(t8861_a, t8860_a)
end
end
end
    (t8864_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8864_a
        return (t8865_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8865_a
            l8866_asl = getfield((t8865_a), 1)
            l8867_w = getfield((t8865_a), 2)
            t8868_ar = concl(t8864_a)
            t8869_ifr = nothing
            if (aconv(t8868_ar, l8867_w))
                t8870_tp = ((l8863_propagate_thm))(t8864_a)
                t8869_ifr = (t8330_g, NIL, t8870_tp)
            else
                t8869_ifr = ml_failwith("ACCEPT_TAC")
            end
    return t8869_ifr
end
end
end
# source tactics.ml:350:262246
const t8871_g = let
    l8872_t_tm = t5809_g("T")
    (t8873_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8873_a
        return (t8874_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8874_a
            l8877_g = t8874_a
            l8875_asl = getfield((t8874_a), 1)
            l8876_w = getfield((t8874_a), 2)
            l8878_th = ((t8873_a))(l8876_w)
            l8879_tm = concl(l8878_th)
            t8880_ifr = nothing
            if (aconv(l8879_tm, l8876_w))
                t8880_ifr = (((t8859_g))(l8878_th))(l8877_g)
            else
                t8881_lv = dest_eq(l8879_tm)
                l8882_l = getfield((t8881_lv), 1)
                l8883_r = getfield((t8881_lv), 2)
                t8884_ar = aconv(l8882_l, l8876_w)
                t8885_ifr = nothing
                if (ml_not(t8884_ar))
                    t8885_ifr = ml_failwith("CONV_TAC: bad equation")
                else
                    t8886_ifr = nothing
                    if (ml_eq(l8883_r, l8872_t_tm))
                        t8887_ar = t6484_g(l8878_th)
                        t8886_ifr = (((t8859_g))(t8887_ar))(l8877_g)
                    else
                        l8888_th_ = t5870_g(l8878_th)
                        t8886_ifr = (t8330_g, PCons((l8875_asl, l8883_r), NIL), (t8889_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8889_a
                            return (t8890_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8890_a
                                l8891_th = nothing
                                if (((t8890_a) isa PCons) && ((getfield((t8890_a), :tail)) isa PNil))
                                    l8891_th = getfield((t8890_a), :head)
                                else
                                    throw(Match_failure("tactics.ml", 360, 36))
                                end
                                t8892_ar = t7505_g(t8889_a, l8888_th_)
    return EQ_MP(t8892_ar, l8891_th)
end
end)
                    end
                    t8885_ifr = t8886_ifr
                end
                t8880_ifr = t8885_ifr
            end
    return t8880_ifr
end
end
end
# source tactics.ml:366:262903
function t8893_g(t8894_a)
    Base.Experimental.@force_compile
    @nospecialize t8894_a
    l8897_g = t8894_a
    l8895_asl = getfield((t8894_a), 1)
    l8896_w = getfield((t8894_a), 2)
    t8898_tryr = nothing
    try
        t8900_ar = rand(l8896_w)
        t8901_ar = REFL(t8900_ar)
        t8898_tryr = (((t8859_g))(t8901_ar))(l8897_g)
    catch t8902_exn
        if !(t8902_exn isa MLException); rethrow(); end
        t8899_tryd = false
        if !t8899_tryd
            if ((t8902_exn) isa HolError)
                t8898_tryr = ml_failwith("REFL_TAC")
                t8899_tryd = true
            end
        end
        if !t8899_tryd; rethrow(); end
    end
    return t8898_tryr
end
# source tactics.ml:371:263032
function t8903_g(t8904_a)
    Base.Experimental.@force_compile
    @nospecialize t8904_a
    l8905_asl = getfield((t8904_a), 1)
    l8906_w = getfield((t8904_a), 2)
    t8907_tryr = nothing
    try
        t8909_lv = dest_eq(l8906_w)
        l8910_l = getfield((t8909_lv), 1)
        l8911_r = getfield((t8909_lv), 2)
        t8912_lv = dest_abs(l8910_l)
        l8913_lv = getfield((t8912_lv), 1)
        l8914_lb = getfield((t8912_lv), 2)
        t8915_lv = dest_abs(l8911_r)
        l8916_rv = getfield((t8915_lv), 1)
        l8917_rb = getfield((t8915_lv), 2)
        t8918_ar = frees(l8906_w)
        t8919_ar = (((t301_g))(t783_g))(t2020_g)
        t8920_ar = (((t301_g))(t8919_ar))(ml_snd)
        l8921_avoids = t450_g(t8920_ar, l8905_asl, t8918_ar)
        l8922_v = (((t5820_g))(l8921_avoids))(l8913_lv)
        t8930_tp = vsubst(PCons((l8922_v, l8916_rv), NIL), l8917_rb)
        t8931_tp = vsubst(PCons((l8922_v, l8913_lv), NIL), l8914_lb)
        t8932_ar = (t8931_tp, t8930_tp)
        t8933_tp = mk_eq(t8932_ar)
        t8934_c = (l8905_asl, t8933_tp)
        t8935_tp = PCons(t8934_c, NIL)
        t8907_tryr = (t8330_g, t8935_tp, (t8923_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8923_a
            return (t8924_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8924_a
                l8925_th = nothing
                if (((t8924_a) isa PCons) && ((getfield((t8924_a), :tail)) isa PNil))
                    l8925_th = getfield((t8924_a), :head)
                else
                    throw(Match_failure("tactics.ml", 379, 22))
                end
                l8926_ath = ABS(l8922_v, l8925_th)
                t8927_ar = (((t7366_g))(t8923_a))(l8906_w)
                t8928_ar = concl(l8926_ath)
                t8929_ar = t5882_g(t8928_ar, t8927_ar)
    return EQ_MP(t8929_ar, l8926_ath)
end
end)
    catch t8936_exn
        if !(t8936_exn isa MLException); rethrow(); end
        t8908_tryd = false
        if !t8908_tryd
            if ((t8936_exn) isa HolError)
                t8907_tryr = ml_failwith("ABS_TAC")
                t8908_tryd = true
            end
        end
        if !t8908_tryd; rethrow(); end
    end
    return t8907_tryr
end
# source tactics.ml:383:263505
function t8937_g(t8938_a)
    Base.Experimental.@force_compile
    @nospecialize t8938_a
    l8939_asl = getfield((t8938_a), 1)
    l8940_gl = getfield((t8938_a), 2)
    t8941_tryr = nothing
    try
        t8943_lv = dest_eq(l8940_gl)
        l8944_l = getfield((t8943_lv), 1)
        l8945_r = getfield((t8943_lv), 2)
        t8946_lv = dest_comb(l8944_l)
        l8947_f = getfield((t8946_lv), 1)
        l8948_x = getfield((t8946_lv), 2)
        t8949_lv = dest_comb(l8945_r)
        l8950_g = getfield((t8949_lv), 1)
        l8951_y = getfield((t8949_lv), 2)
        t8956_tp = mk_eq((l8948_x, l8951_y))
        t8957_c = (l8939_asl, t8956_tp)
        t8958_c = PCons(t8957_c, NIL)
        t8959_tp = mk_eq((l8947_f, l8950_g))
        t8960_c = (l8939_asl, t8959_tp)
        t8961_tp = PCons(t8960_c, t8958_c)
        t8941_tryr = (t8330_g, t8961_tp, (t8952_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8952_a
            return (t8953_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8953_a
                l8955_th1 = nothing
                l8954_th2 = nothing
                if (((t8953_a) isa PCons) && (((getfield((t8953_a), :tail)) isa PCons) && ((getfield((getfield((t8953_a), :tail)), :tail)) isa PNil)))
                    l8955_th1 = getfield((t8953_a), :head)
                    l8954_th2 = getfield((getfield((t8953_a), :tail)), :head)
                else
                    throw(Match_failure("tactics.ml", 389, 27))
                end
    return MK_COMB((l8955_th1, l8954_th2))
end
end)
    catch t8962_exn
        if !(t8962_exn isa MLException); rethrow(); end
        t8942_tryd = false
        if !t8942_tryd
            if ((t8962_exn) isa HolError)
                t8941_tryr = ml_failwith("MK_COMB_TAC")
                t8942_tryd = true
            end
        end
        if !t8942_tryd; rethrow(); end
    end
    return t8941_tryr
end
# source tactics.ml:392:263790
const t8963_g = let
    l8964_tac = (((t8549_g))(t8937_g))(PCons(t8893_g, PCons(t8567_g, NIL)))
    (t8965_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8965_a
        t8966_tryr = nothing
        try
            t8966_tryr = ((l8964_tac))(t8965_a)
        catch t8968_exn
            if !(t8968_exn isa MLException); rethrow(); end
            t8967_tryd = false
            if !t8967_tryd
                if ((t8968_exn) isa HolError)
                    t8966_tryr = ml_failwith("AP_TERM_TAC")
                    t8967_tryd = true
                end
            end
            if !t8967_tryd; rethrow(); end
        end
    return t8966_tryr
end
end
# source tactics.ml:396:263938
const t8969_g = let
    l8970_tac = (((t8549_g))(t8937_g))(PCons(t8567_g, PCons(t8893_g, NIL)))
    (t8971_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8971_a
        t8972_tryr = nothing
        try
            t8972_tryr = ((l8970_tac))(t8971_a)
        catch t8974_exn
            if !(t8974_exn isa MLException); rethrow(); end
            t8973_tryd = false
            if !t8973_tryd
                if ((t8974_exn) isa HolError)
                    t8972_tryr = ml_failwith("AP_THM_TAC")
                    t8973_tryd = true
                end
            end
            if !t8973_tryd; rethrow(); end
        end
    return t8972_tryr
end
end
# source tactics.ml:400:264084
const t8975_g = let
    l8976_tac = (((t8549_g))(t8937_g))(PCons(t8963_g, PCons(t8567_g, NIL)))
    (t8977_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t8977_a
        t8978_tryr = nothing
        try
            t8978_tryr = ((l8976_tac))(t8977_a)
        catch t8980_exn
            if !(t8980_exn isa MLException); rethrow(); end
            t8979_tryd = false
            if !t8979_tryd
                if ((t8980_exn) isa HolError)
                    t8978_tryr = ml_failwith("AP_THM_TAC")
                    t8979_tryd = true
                end
            end
            if !t8979_tryd; rethrow(); end
        end
    return t8978_tryr
end
end
# source tactics.ml:404:264232
function t8981_g(t8982_a)
    Base.Experimental.@force_compile
    @nospecialize t8982_a
    t8983_ar = ((t6340_g))(PCons(t8982_a, NIL))
    return ((t8871_g))(t8983_ar)
end
# source tactics.ml:407:264303
function t8984_g(t8985_a)
    Base.Experimental.@force_compile
    @nospecialize t8985_a
    t8986_ar = t6379_g(PCons(t8985_a, NIL))
    t8987_ar = ((t8749_g))(t8986_ar)
    t8988_ar = t8981_g(t8985_a)
    return (((t8548_g))(t8988_ar))(t8987_ar)
end
# source tactics.ml:410:264380
const t8989_g = let
    t8990_ar = ((t6263_g))(t5839_g)
    ((t8871_g))(t8990_ar)
end
# source tactics.ml:416:264672
function t8991_g(t8992_a)
    Base.Experimental.@force_compile
    @nospecialize t8992_a
    t8993_tryr = nothing
    try
        t8995_lv = dest_thm(t8992_a)
        l8996_asm = getfield((t8995_lv), 1)
        l8997_eq = getfield((t8995_lv), 2)
        t8998_lv = dest_eq(l8997_eq)
        l8999_l = getfield((t8998_lv), 1)
        l9000_r = getfield((t8998_lv), 2)
        t9001_ifr = nothing
        if (aconv(l8999_l, l9000_r))
            t9001_ifr = t8567_g
        else
            t9002_ar = freesl(l8996_asm)
            t9003_ar = frees(l8997_eq)
            t9004_ar = t803_g(t9003_ar, t9002_ar)
            t9005_ifr = nothing
            if (ml_not(t9004_ar))
                t9005_ifr = t266_g(nothing)
            else
                t9006_bl = is_const(l8999_l)
                t9007_br = true
                if !(t9006_bl)
                    t9007_br = is_var(l8999_l)
                end
                t9008_bl = t9007_br
                t9009_br = false
                if t9008_bl
                    t9010_ar = t2027_g(l8999_l, l9000_r)
                    t9009_br = ml_not(t9010_ar)
                end
                t9011_ifr = nothing
                if (t9009_br)
                    t9011_ifr = t8984_g(t8992_a)
                else
                    t9012_bl = is_const(l9000_r)
                    t9013_br = true
                    if !(t9012_bl)
                        t9013_br = is_var(l9000_r)
                    end
                    t9014_bl = t9013_br
                    t9015_br = false
                    if t9014_bl
                        t9016_ar = t2027_g(l9000_r, l8999_l)
                        t9015_br = ml_not(t9016_ar)
                    end
                    t9017_ifr = nothing
                    if (t9015_br)
                        t9018_ar = t5870_g(t8992_a)
                        t9017_ifr = t8984_g(t9018_ar)
                    else
                        t9017_ifr = t266_g(nothing)
                    end
                    t9011_ifr = t9017_ifr
                end
                t9005_ifr = t9011_ifr
            end
            t9001_ifr = t9005_ifr
        end
        t8993_tryr = t9001_ifr
    catch t9019_exn
        if !(t9019_exn isa MLException); rethrow(); end
        t8994_tryd = false
        if !t8994_tryd
            if ((t9019_exn) isa HolError)
                t8993_tryr = ml_failwith("SUBST_VAR_TAC")
                t8994_tryd = true
            end
        end
        if !t8994_tryd; rethrow(); end
    end
    return t8993_tryr
end
# source tactics.ml:432:265350
const t9020_g = let
    l9021_f_tm = t5809_g("F")
    (t9022_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9022_a
        l9023_asl = getfield((t9022_a), 1)
        l9024_w = getfield((t9022_a), 2)
        t9025_tryr = nothing
        try
            t9027_lv = ((t2143_g))(l9024_w)
            l9028_ant = getfield((t9027_lv), 1)
            l9029_c = getfield((t9027_lv), 2)
            l9030_th1 = ASSUME(l9028_ant)
            t9025_tryr = (t8330_g, PCons((PCons(("", l9030_th1), l9023_asl), l9029_c), NIL), (t9031_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9031_a
                return (t9032_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9032_a
                    l9033_th = nothing
                    if (((t9032_a) isa PCons) && ((getfield((t9032_a), :tail)) isa PNil))
                        l9033_th = getfield((t9032_a), :head)
                    else
                        throw(Match_failure("tactics.ml", 438, 22))
                    end
                    t9034_ar = (((t7366_g))(t9031_a))(l9028_ant)
    return (((t6650_g))(t9034_ar))(l9033_th)
end
end)
        catch t9035_exn
            if !(t9035_exn isa MLException); rethrow(); end
            t9026_tryd = false
            if !t9026_tryd
                if ((t9035_exn) isa HolError)
                    t9036_tryr = nothing
                    try
                        l9038_ant = t2161_g(l9024_w)
                        l9039_th1 = ASSUME(l9038_ant)
                        t9036_tryr = (t8330_g, PCons((PCons(("", l9039_th1), l9023_asl), l9021_f_tm), NIL), (t9040_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9040_a
                            return (t9041_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9041_a
                                l9042_th = nothing
                                if (((t9041_a) isa PCons) && ((getfield((t9041_a), :tail)) isa PNil))
                                    l9042_th = getfield((t9041_a), :head)
                                else
                                    throw(Match_failure("tactics.ml", 443, 22))
                                end
                                t9043_ar = (((t7366_g))(t9040_a))(l9038_ant)
                                t9044_ar = (((t6650_g))(t9043_ar))(l9042_th)
    return ((t7188_g))(t9044_ar)
end
end)
                    catch t9045_exn
                        if !(t9045_exn isa MLException); rethrow(); end
                        t9037_tryd = false
                        if !t9037_tryd
                            if ((t9045_exn) isa HolError)
                                t9036_tryr = ml_failwith("DISCH_TAC")
                                t9037_tryd = true
                            end
                        end
                        if !t9037_tryd; rethrow(); end
                    end
                    t9025_tryr = t9036_tryr
                    t9026_tryd = true
                end
            end
            if !t9026_tryd; rethrow(); end
        end
    return t9025_tryr
end
end
# source tactics.ml:446:265805
function t9046_g(t9047_a, t9048_a)
    Base.Experimental.@force_compile
    @nospecialize t9047_a
    @nospecialize t9048_a
    l9049_asl = getfield((t9048_a), 1)
    l9050_w = getfield((t9048_a), 2)
    t9055_tp = concl(t9047_a)
    t9056_ar = (t9055_tp, l9050_w)
    t9057_tp = ((t6612_g))(t9056_ar)
    t9058_c = (l9049_asl, t9057_tp)
    t9059_tp = PCons(t9058_c, NIL)
    return (t8330_g, t9059_tp, (t9051_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9051_a
        return (t9052_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9052_a
            l9053_th = nothing
            if (((t9052_a) isa PCons) && ((getfield((t9052_a), :tail)) isa PNil))
                l9053_th = getfield((t9052_a), :head)
            else
                throw(Match_failure("tactics.ml", 449, 18))
            end
            t9054_ar = t7505_g(t9051_a, t9047_a)
    return (((t6613_g))(l9053_th))(t9054_ar)
end
end)
end
function t9046_g(t9060_a)
    Base.Experimental.@force_compile
    @nospecialize t9060_a
    return (t9061_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9061_a
        return t9046_g(t9060_a, t9061_a)
end
end
# source tactics.ml:451:265945
function t9062_g(t9063_a)
    Base.Experimental.@force_compile
    @nospecialize t9063_a
    l9064_asl = getfield((t9063_a), 1)
    l9065_w = getfield((t9063_a), 2)
    t9066_tryr = nothing
    try
        t9068_lv = dest_eq(l9065_w)
        l9069_l = getfield((t9068_lv), 1)
        l9070_r = getfield((t9068_lv), 2)
        t9075_tp = ((t6612_g))((l9070_r, l9069_l))
        t9076_c = (l9064_asl, t9075_tp)
        t9077_c = PCons(t9076_c, NIL)
        t9078_tp = ((t6612_g))((l9069_l, l9070_r))
        t9079_c = (l9064_asl, t9078_tp)
        t9080_tp = PCons(t9079_c, t9077_c)
        t9066_tryr = (t8330_g, t9080_tp, (t9071_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9071_a
            return (t9072_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9072_a
                l9074_th1 = nothing
                l9073_th2 = nothing
                if (((t9072_a) isa PCons) && (((getfield((t9072_a), :tail)) isa PCons) && ((getfield((getfield((t9072_a), :tail)), :tail)) isa PNil)))
                    l9074_th1 = getfield((t9072_a), :head)
                    l9073_th2 = getfield((getfield((t9072_a), :tail)), :head)
                else
                    throw(Match_failure("tactics.ml", 455, 28))
                end
    return (((t6692_g))(l9074_th1))(l9073_th2)
end
end)
    catch t9081_exn
        if !(t9081_exn isa MLException); rethrow(); end
        t9067_tryd = false
        if !t9067_tryd
            if ((t9081_exn) isa HolError)
                t9066_tryr = ml_failwith("EQ_TAC")
                t9067_tryd = true
            end
        end
        if !t9067_tryd; rethrow(); end
    end
    return t9066_tryr
end
# source tactics.ml:458:266168
function t9082_g(t9083_a, t9084_a)
    Base.Experimental.@force_compile
    @nospecialize t9083_a
    @nospecialize t9084_a
    l9085_asl = getfield((t9084_a), 1)
    l9086_w = getfield((t9084_a), 2)
    t9087_tryr = nothing
    try
        t9092_lv = t710_g((t9089_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9089_a
            l9090_asm = getfield((t9089_a), 2)
            t9091_ar = concl(l9090_asm)
    return aconv(t9091_ar, t9083_a)
end, l9085_asl)
        l9093_sthm = getfield((t9092_lv), 1)
        l9094_asl_ = getfield((t9092_lv), 2)
        l9095_thm = ml_snd(l9093_sthm)
        t9100_tp = ((t6612_g))((t9083_a, l9086_w))
        t9101_c = (l9094_asl_, t9100_tp)
        t9102_tp = PCons(t9101_c, NIL)
        t9087_tryr = (t8330_g, t9102_tp, (t9096_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9096_a
            return (t9097_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9097_a
                l9098_th = nothing
                if (((t9097_a) isa PCons) && ((getfield((t9097_a), :tail)) isa PNil))
                    l9098_th = getfield((t9097_a), :head)
                else
                    throw(Match_failure("tactics.ml", 463, 21))
                end
                t9099_ar = t7505_g(t9096_a, l9095_thm)
    return (((t6613_g))(l9098_th))(t9099_ar)
end
end)
    catch t9103_exn
        if !(t9103_exn isa MLException); rethrow(); end
        t9088_tryd = false
        if !t9088_tryd
            if ((t9103_exn) isa HolError)
                t9087_tryr = ml_failwith("UNDISCH_TAC")
                t9088_tryd = true
            end
        end
        if !t9088_tryd; rethrow(); end
    end
    return t9087_tryr
end
function t9082_g(t9104_a)
    Base.Experimental.@force_compile
    @nospecialize t9104_a
    return (t9105_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9105_a
        return t9082_g(t9104_a, t9105_a)
end
end
# source tactics.ml:466:266463
function t9106_g(t9107_a, t9108_a)
    Base.Experimental.@force_compile
    @nospecialize t9107_a
    @nospecialize t9108_a
    l9109_t = getfield((t9107_a), 1)
    l9110_x = getfield((t9107_a), 2)
    l9111_asl = getfield((t9108_a), 1)
    l9112_w = getfield((t9108_a), 2)
    t9113_tryr = nothing
    try
        t9119_tp = (((t1894_g))(PCons((l9110_x, l9109_t), NIL)))(l9112_w)
        t9120_ar = (l9110_x, t9119_tp)
        t9121_tp = ((t6788_g))(t9120_ar)
        t9122_c = (l9111_asl, t9121_tp)
        t9123_tp = PCons(t9122_c, NIL)
        t9113_tryr = (t8330_g, t9123_tp, (t9115_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9115_a
            return (t9116_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9116_a
                l9117_th = nothing
                if (((t9116_a) isa PCons) && ((getfield((t9116_a), :tail)) isa PNil))
                    l9117_th = getfield((t9116_a), :head)
                else
                    throw(Match_failure("tactics.ml", 469, 22))
                end
                t9118_ar = (((t7366_g))(t9115_a))(l9109_t)
    return (((t6794_g))(t9118_ar))(l9117_th)
end
end)
    catch t9124_exn
        if !(t9124_exn isa MLException); rethrow(); end
        t9114_tryd = false
        if !t9114_tryd
            if ((t9124_exn) isa HolError)
                t9113_tryr = ml_failwith("SPEC_TAC")
                t9114_tryd = true
            end
        end
        if !t9114_tryd; rethrow(); end
    end
    return t9113_tryr
end
function t9106_g(t9125_a)
    Base.Experimental.@force_compile
    @nospecialize t9125_a
    return (t9126_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9126_a
        return t9106_g(t9125_a, t9126_a)
end
end
# source tactics.ml:472:266671
const t9127_initres = let
    l9140_tactic_type_compatibility_check = (t9128_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9128_a
        return (t9129_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9129_a
            return (t9130_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9130_a
                l9131_et = type_of(t9129_a)
                l9132_gt = type_of(t9130_a)
                t9133_ifr = nothing
                if (ml_eq(l9131_et, l9132_gt))
                    t9133_ifr = nothing
                else
                    t9134_ar = ((t4040_g))(l9132_gt)
                    t9135_ar = ml_string_concat(" but got :", t9134_ar)
                    t9136_ar = ((t4040_g))(l9131_et)
                    t9137_ar = ml_string_concat(t9136_ar, t9135_ar)
                    t9138_ar = ml_string_concat(": expected type :", t9137_ar)
                    t9139_ar = ml_string_concat(t9128_a, t9138_ar)
                    t9133_ifr = ml_failwith(t9139_ar)
                end
    return t9133_ifr
end
end
end
    l9168_X_GEN_TAC = (t9141_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9141_a
        t9142_ar = is_var(t9141_a)
        t9143_ifr = nothing
        if (ml_not(t9142_ar))
            t9143_ifr = ml_failwith("X_GEN_TAC: not a variable")
        else
            t9143_ifr = (t9144_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9144_a
                l9145_asl = getfield((t9144_a), 1)
                l9146_w = getfield((t9144_a), 2)
                t9147_tryr = nothing
                try
                    t9147_tryr = ((t2145_g))(l9146_w)
                catch t9149_exn
                    if !(t9149_exn isa MLException); rethrow(); end
                    t9148_tryd = false
                    if !t9148_tryd
                        if ((t9149_exn) isa HolError)
                            t9147_tryr = ml_failwith("X_GEN_TAC: Not universally quantified")
                            t9148_tryd = true
                        end
                    end
                    if !t9148_tryd; rethrow(); end
                end
                t9150_lv = t9147_tryr
                l9151_x = getfield((t9150_lv), 1)
                l9152_bod = getfield((t9150_lv), 2)
                t9153_d = ((((l9140_tactic_type_compatibility_check))("X_GEN_TAC"))(l9151_x))(t9141_a)
                t9154_ar = frees(l9146_w)
                t9155_ar = (((t301_g))(t783_g))(t2020_g)
                t9156_ar = (((t301_g))(t9155_ar))(ml_snd)
                l9157_avoids = t450_g(t9156_ar, l9145_asl, t9154_ar)
                t9158_ifr = nothing
                if (t764_g(t9141_a, l9157_avoids))
                    t9158_ifr = ml_failwith("X_GEN_TAC: invalid variable")
                else
                    t9159_ar = ((t5898_g))(l9151_x)
                    l9160_afn = ((t6333_g))(t9159_ar)
                    t9165_tp = vsubst(PCons((t9141_a, l9151_x), NIL), l9152_bod)
                    t9166_c = (l9145_asl, t9165_tp)
                    t9167_tp = PCons(t9166_c, NIL)
                    t9158_ifr = (t8330_g, t9167_tp, (t9161_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9161_a
                        return (t9162_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9162_a
                            l9163_th = nothing
                            if (((t9162_a) isa PCons) && ((getfield((t9162_a), :tail)) isa PNil))
                                l9163_th = getfield((t9162_a), :head)
                            else
                                throw(Match_failure("tactics.ml", 490, 22))
                            end
                            t9164_ar = (((t6899_g))(t9141_a))(l9163_th)
    return ((l9160_afn))(t9164_ar)
end
end)
                end
    return t9158_ifr
end
        end
    return t9143_ifr
end
    l9196_X_CHOOSE_TAC = (t9169_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9169_a
        return (t9170_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9170_a
            l9171_xtm = concl(t9170_a)
            t9172_tryr = nothing
            try
                t9172_tryr = ((t2148_g))(l9171_xtm)
            catch t9174_exn
                if !(t9174_exn isa MLException); rethrow(); end
                t9173_tryd = false
                if !t9173_tryd
                    if ((t9174_exn) isa HolError)
                        t9172_tryr = ml_failwith("X_CHOOSE_TAC: not existential")
                        t9173_tryd = true
                    end
                end
                if !t9173_tryd; rethrow(); end
            end
            t9175_lv = t9172_tryr
            l9176_x = getfield((t9175_lv), 1)
            l9177_bod = getfield((t9175_lv), 2)
            t9178_d = ((((l9140_tactic_type_compatibility_check))("X_CHOOSE_TAC"))(l9176_x))(t9169_a)
            l9179_pat = vsubst(PCons((t9169_a, l9176_x), NIL), l9177_bod)
            l9180_xth_ = ASSUME(l9179_pat)
    return (t9181_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9181_a
                l9182_asl = getfield((t9181_a), 1)
                l9183_w = getfield((t9181_a), 2)
                t9184_ar = t2020_g(t9170_a)
                t9185_ar = frees(l9183_w)
                t9186_ar = t783_g(t9185_ar, t9184_ar)
                t9187_ar = (((t301_g))(t783_g))(t2020_g)
                t9188_ar = (((t301_g))(t9187_ar))(ml_snd)
                l9189_avoids = t450_g(t9188_ar, l9182_asl, t9186_ar)
                t9190_ifr = nothing
                if (t764_g(t9169_a, l9189_avoids))
                    t9190_ifr = ml_failwith("X_CHOOSE_TAC: invalid variable")
                else
                    t9190_ifr = (t8330_g, PCons((PCons(("", l9180_xth_), l9182_asl), l9183_w), NIL), (t9191_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9191_a
                        return (t9192_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9192_a
                            l9193_th = nothing
                            if (((t9192_a) isa PCons) && ((getfield((t9192_a), :tail)) isa PNil))
                                l9193_th = getfield((t9192_a), :head)
                            else
                                throw(Match_failure("tactics.ml", 503, 24))
                            end
                            t9194_tp = t7505_g(t9191_a, t9170_a)
                            t9195_ar = (t9169_a, t9194_tp)
    return (((t6983_g))(t9195_ar))(l9193_th)
end
end)
                end
    return t9190_ifr
end
end
end
    l9217_EXISTS_TAC = (t9197_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9197_a
        return (t9198_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9198_a
            l9199_asl = getfield((t9198_a), 1)
            l9200_w = getfield((t9198_a), 2)
            t9201_tryr = nothing
            try
                t9201_tryr = ((t2148_g))(l9200_w)
            catch t9203_exn
                if !(t9203_exn isa MLException); rethrow(); end
                t9202_tryd = false
                if !t9202_tryd
                    if ((t9203_exn) isa HolError)
                        t9201_tryr = ml_failwith("EXISTS_TAC: Goal not existentially quantified")
                        t9202_tryd = true
                    end
                end
                if !t9202_tryd; rethrow(); end
            end
            t9204_lv = t9201_tryr
            l9205_v = getfield((t9204_lv), 1)
            l9206_bod = getfield((t9204_lv), 2)
            t9207_d = ((((l9140_tactic_type_compatibility_check))("EXISTS_TAC"))(l9205_v))(t9197_a)
            t9214_tp = vsubst(PCons((t9197_a, l9205_v), NIL), l9206_bod)
            t9215_c = (l9199_asl, t9214_tp)
            t9216_tp = PCons(t9215_c, NIL)
    return (t8330_g, t9216_tp, (t9208_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9208_a
                return (t9209_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9209_a
                    l9210_th = nothing
                    if (((t9209_a) isa PCons) && ((getfield((t9209_a), :tail)) isa PNil))
                        l9210_th = getfield((t9209_a), :head)
                    else
                        throw(Match_failure("tactics.ml", 509, 18))
                    end
                    t9211_tp = (((t7366_g))(t9208_a))(t9197_a)
                    t9212_tp = (((t7366_g))(t9208_a))(l9200_w)
                    t9213_ar = (t9212_tp, t9211_tp)
    return (((t6937_g))(t9213_ar))(l9210_th)
end
end)
end
end
    t9218_lv = (l9168_X_GEN_TAC, l9196_X_CHOOSE_TAC, l9217_EXISTS_TAC)
    l9219_X_GEN_TAC = getfield((t9218_lv), 1)
    l9220_X_CHOOSE_TAC = getfield((t9218_lv), 2)
    l9221_EXISTS_TAC = getfield((t9218_lv), 3)
    (l9219_X_GEN_TAC, l9220_X_CHOOSE_TAC, l9221_EXISTS_TAC)
end
const t9222_g = getfield(t9127_initres, 1)
const t9223_g = getfield(t9127_initres, 2)
const t9224_g = getfield(t9127_initres, 3)
# source tactics.ml:518:268984
function t9225_g(t9226_a)
    Base.Experimental.@force_compile
    @nospecialize t9226_a
    l9227_asl = getfield((t9226_a), 1)
    l9228_w = getfield((t9226_a), 2)
    t9229_tryr = nothing
    try
        t9231_lv = ((t2145_g))(l9228_w)
        l9232_x = getfield((t9231_lv), 1)
        l9233_bod = getfield((t9231_lv), 2)
        t9234_ar = frees(l9228_w)
        t9235_ar = (((t301_g))(t783_g))(t2020_g)
        t9236_ar = (((t301_g))(t9235_ar))(ml_snd)
        l9237_avoids = t450_g(t9236_ar, l9227_asl, t9234_ar)
        l9238_x_ = (((t5820_g))(l9237_avoids))(l9232_x)
        t9239_ar = ((t5898_g))(l9232_x)
        l9240_afn = ((t6333_g))(t9239_ar)
        t9245_tp = vsubst(PCons((l9238_x_, l9232_x), NIL), l9233_bod)
        t9246_c = (l9227_asl, t9245_tp)
        t9247_tp = PCons(t9246_c, NIL)
        t9229_tryr = (t8330_g, t9247_tp, (t9241_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9241_a
            return (t9242_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9242_a
                l9243_th = nothing
                if (((t9242_a) isa PCons) && ((getfield((t9242_a), :tail)) isa PNil))
                    l9243_th = getfield((t9242_a), :head)
                else
                    throw(Match_failure("tactics.ml", 525, 22))
                end
                t9244_ar = (((t6899_g))(l9238_x_))(l9243_th)
    return ((l9240_afn))(t9244_ar)
end
end)
    catch t9248_exn
        if !(t9248_exn isa MLException); rethrow(); end
        t9230_tryd = false
        if !t9230_tryd
            if ((t9248_exn) isa HolError)
                t9229_tryr = ml_failwith("GEN_TAC")
                t9230_tryd = true
            end
        end
        if !t9230_tryd; rethrow(); end
    end
    return t9229_tryr
end
# source tactics.ml:528:269349
function t9249_g(t9250_a)
    Base.Experimental.@force_compile
    @nospecialize t9250_a
    t9251_tryr = nothing
    try
        t9253_ar = concl(t9250_a)
        t9254_ar = ((t2148_g))(t9253_ar)
        l9255_x = ml_fst(t9254_ar)
        t9251_tryr = (t9256_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9256_a
            l9257_asl = getfield((t9256_a), 1)
            l9258_w = getfield((t9256_a), 2)
            t9259_ar = t2020_g(t9250_a)
            t9260_ar = frees(l9258_w)
            t9261_ar = t783_g(t9260_ar, t9259_ar)
            t9262_ar = (((t301_g))(t783_g))(t2020_g)
            t9263_ar = (((t301_g))(t9262_ar))(ml_snd)
            l9264_avoids = t450_g(t9263_ar, l9257_asl, t9261_ar)
            l9265_x_ = (((t5820_g))(l9264_avoids))(l9255_x)
    return ((((t9223_g))(l9265_x_))(t9250_a))((l9257_asl, l9258_w))
end
    catch t9266_exn
        if !(t9266_exn isa MLException); rethrow(); end
        t9252_tryd = false
        if !t9252_tryd
            if ((t9266_exn) isa HolError)
                t9251_tryr = ml_failwith("CHOOSE_TAC")
                t9252_tryd = true
            end
        end
        if !t9252_tryd; rethrow(); end
    end
    return t9251_tryr
end
# source tactics.ml:538:269722
function t9267_g(t9268_a)
    Base.Experimental.@force_compile
    @nospecialize t9268_a
    l9269_asl = getfield((t9268_a), 1)
    l9270_w = getfield((t9268_a), 2)
    t9271_tryr = nothing
    try
        t9273_lv = ((t2140_g))(l9270_w)
        l9274_l = getfield((t9273_lv), 1)
        l9275_r = getfield((t9273_lv), 2)
        t9271_tryr = (t8330_g, PCons((l9269_asl, l9274_l), PCons((l9269_asl, l9275_r), NIL)), (t9276_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9276_a
            return (t9277_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9277_a
                l9279_th1 = nothing
                l9278_th2 = nothing
                if (((t9277_a) isa PCons) && (((getfield((t9277_a), :tail)) isa PCons) && ((getfield((getfield((t9277_a), :tail)), :tail)) isa PNil)))
                    l9279_th1 = getfield((t9277_a), :head)
                    l9278_th2 = getfield((getfield((t9277_a), :tail)), :head)
                else
                    throw(Match_failure("tactics.ml", 541, 52))
                end
    return (((t6508_g))(l9279_th1))(l9278_th2)
end
end)
    catch t9280_exn
        if !(t9280_exn isa MLException); rethrow(); end
        t9272_tryd = false
        if !t9272_tryd
            if ((t9280_exn) isa HolError)
                t9271_tryr = ml_failwith("CONJ_TAC")
                t9272_tryd = true
            end
        end
        if !t9272_tryd; rethrow(); end
    end
    return t9271_tryr
end
# source tactics.ml:544:269907
function t9281_g(t9282_a)
    Base.Experimental.@force_compile
    @nospecialize t9282_a
    l9283_asl = getfield((t9282_a), 1)
    l9284_w = getfield((t9282_a), 2)
    t9285_tryr = nothing
    try
        t9287_lv = ((t2151_g))(l9284_w)
        l9288_l = getfield((t9287_lv), 1)
        l9289_r = getfield((t9287_lv), 2)
        t9285_tryr = (t8330_g, PCons((l9283_asl, l9288_l), NIL), (t9290_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9290_a
            return (t9291_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9291_a
                l9292_th = nothing
                if (((t9291_a) isa PCons) && ((getfield((t9291_a), :tail)) isa PNil))
                    l9292_th = getfield((t9291_a), :head)
                else
                    throw(Match_failure("tactics.ml", 547, 40))
                end
                t9293_ar = (((t7366_g))(t9290_a))(l9289_r)
    return (((t7044_g))(l9292_th))(t9293_ar)
end
end)
    catch t9294_exn
        if !(t9294_exn isa MLException); rethrow(); end
        t9286_tryd = false
        if !t9286_tryd
            if ((t9294_exn) isa HolError)
                t9285_tryr = ml_failwith("DISJ1_TAC")
                t9286_tryd = true
            end
        end
        if !t9286_tryd; rethrow(); end
    end
    return t9285_tryr
end
# source tactics.ml:550:270096
function t9295_g(t9296_a)
    Base.Experimental.@force_compile
    @nospecialize t9296_a
    l9297_asl = getfield((t9296_a), 1)
    l9298_w = getfield((t9296_a), 2)
    t9299_tryr = nothing
    try
        t9301_lv = ((t2151_g))(l9298_w)
        l9302_l = getfield((t9301_lv), 1)
        l9303_r = getfield((t9301_lv), 2)
        t9299_tryr = (t8330_g, PCons((l9297_asl, l9303_r), NIL), (t9304_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9304_a
            return (t9305_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9305_a
                l9306_th = nothing
                if (((t9305_a) isa PCons) && ((getfield((t9305_a), :tail)) isa PNil))
                    l9306_th = getfield((t9305_a), :head)
                else
                    throw(Match_failure("tactics.ml", 553, 42))
                end
                t9307_ar = (((t7366_g))(t9304_a))(l9302_l)
    return (((t7078_g))(t9307_ar))(l9306_th)
end
end)
    catch t9308_exn
        if !(t9308_exn isa MLException); rethrow(); end
        t9300_tryd = false
        if !t9300_tryd
            if ((t9308_exn) isa HolError)
                t9299_tryr = ml_failwith("DISJ2_TAC")
                t9300_tryd = true
            end
        end
        if !t9300_tryd; rethrow(); end
    end
    return t9299_tryr
end
# source tactics.ml:556:270287
function t9309_g(t9310_a)
    Base.Experimental.@force_compile
    @nospecialize t9310_a
    t9311_tryr = nothing
    try
        l9313_dtm = concl(t9310_a)
        t9314_lv = ((t2151_g))(l9313_dtm)
        l9315_l = getfield((t9314_lv), 1)
        l9316_r = getfield((t9314_lv), 2)
        l9317_thl = ASSUME(l9315_l)
        l9318_thr = ASSUME(l9316_r)
        t9311_tryr = (t9319_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9319_a
            l9320_asl = getfield((t9319_a), 1)
            l9321_w = getfield((t9319_a), 2)
    return (t8330_g, PCons((PCons(("", l9317_thl), l9320_asl), l9321_w), PCons((PCons(("", l9318_thr), l9320_asl), l9321_w), NIL)), (t9322_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9322_a
                return (t9323_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9323_a
                    l9325_th1 = nothing
                    l9324_th2 = nothing
                    if (((t9323_a) isa PCons) && (((getfield((t9323_a), :tail)) isa PCons) && ((getfield((getfield((t9323_a), :tail)), :tail)) isa PNil)))
                        l9325_th1 = getfield((t9323_a), :head)
                        l9324_th2 = getfield((getfield((t9323_a), :tail)), :head)
                    else
                        throw(Match_failure("tactics.ml", 564, 29))
                    end
                    t9326_ar = t7505_g(t9322_a, t9310_a)
    return ((((t7113_g))(t9326_ar))(l9325_th1))(l9324_th2)
end
end)
end
    catch t9327_exn
        if !(t9327_exn isa MLException); rethrow(); end
        t9312_tryd = false
        if !t9312_tryd
            if ((t9327_exn) isa HolError)
                t9311_tryr = ml_failwith("DISJ_CASES_TAC")
                t9312_tryd = true
            end
        end
        if !t9312_tryd; rethrow(); end
    end
    return t9311_tryr
end
# source tactics.ml:567:270660
const t9328_g = let
    l9332_propagate_thm = (t9329_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9329_a
        return (t9330_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9330_a
            return (t9331_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9331_a
                if ((t9331_a) isa PNil)
                else
                    throw(Match_failure("tactics.ml", 568, 30))
                end
    return t7505_g(t9330_a, t9329_a)
end
end
end
    (t9333_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9333_a
        return (t9334_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9334_a
            l9335_asl = getfield((t9334_a), 1)
            l9336_w = getfield((t9334_a), 2)
            t9337_tryr = nothing
            try
                l9339_th = (((t7246_g))(l9336_w))(t9333_a)
                t9340_tp = ((l9332_propagate_thm))(l9339_th)
                t9337_tryr = (t8330_g, NIL, t9340_tp)
            catch t9341_exn
                if !(t9341_exn isa MLException); rethrow(); end
                t9338_tryd = false
                if !t9338_tryd
                    if ((t9341_exn) isa HolError)
                        t9337_tryr = ml_failwith("CONTR_TAC")
                        t9338_tryd = true
                    end
                end
                if !t9338_tryd; rethrow(); end
            end
    return t9337_tryr
end
end
end
# source tactics.ml:574:270881
const t9342_g = let
    l9346_propagate_thm = (t9343_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9343_a
        return (t9344_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9344_a
            return (t9345_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9345_a
                if ((t9345_a) isa PNil)
                else
                    throw(Match_failure("tactics.ml", 575, 30))
                end
    return t7505_g(t9344_a, t9343_a)
end
end
end
    l9356_rawtac = (t9347_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9347_a
        return (t9348_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9348_a
            l9349_asl = getfield((t9348_a), 1)
            l9350_w = getfield((t9348_a), 2)
            t9351_tryr = nothing
            try
                l9353_ith = ((((t8158_g))(t282_g))(t9347_a))(l9350_w)
                t9354_tp = ((l9346_propagate_thm))(l9353_ith)
                t9351_tryr = (t8330_g, NIL, t9354_tp)
            catch t9355_exn
                if !(t9355_exn isa MLException); rethrow(); end
                t9352_tryd = false
                if !t9352_tryd
                    if ((t9355_exn) isa HolError)
                        t9351_tryr = ml_failwith("ACCEPT_TAC")
                        t9352_tryd = true
                    end
                end
                if !t9352_tryd; rethrow(); end
            end
    return t9351_tryr
end
end
    (t9357_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9357_a
        t9358_ar = ((l9356_rawtac))(t9357_a)
        t9359_ar = ((t8574_g))(t9225_g)
    return (((t8548_g))(t9359_ar))(t9358_ar)
end
end
# source tactics.ml:582:271167
function t9360_g(t9361_a)
    Base.Experimental.@force_compile
    @nospecialize t9361_a
    t9362_tryr = nothing
    try
        l9364_tm = concl(t9361_a)
        t9365_lv = ((t2146_g))(l9364_tm)
        l9366_avs = getfield((t9365_lv), 1)
        l9367_bod = getfield((t9365_lv), 2)
        t9368_lv = ((t2143_g))(l9367_bod)
        l9369_ant = getfield((t9368_lv), 1)
        l9370_con = getfield((t9368_lv), 2)
        t9371_ar = ASSUME(l9364_tm)
        l9372_th1 = t6823_g(l9366_avs, t9371_ar)
        l9373_th2 = t6678_g(l9372_th1)
        l9378_evs = t640_g((t9374_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9374_a
            t9375_bl = vfree_in(t9374_a, l9369_ant)
            t9376_br = false
            if t9375_bl
                t9377_ar = vfree_in(t9374_a, l9370_con)
                t9376_br = ml_not(t9377_ar)
            end
    return t9376_br
end, l9366_avs)
        t9379_ar = (((t6650_g))(l9364_tm))(l9373_th2)
        l9380_th3 = t450_g(t7028_g, l9378_evs, t9379_ar)
        t9381_ar = hyp(l9380_th3)
        l9382_tm3 = t325_g(t9381_ar)
        t9383_ar = t6678_g(l9380_th3)
        t9384_ar = (((t6650_g))(l9382_tm3))(t9383_ar)
        t9385_ar = t6921_g(t9384_ar)
        t9386_ar = (((t6650_g))(l9364_tm))(t9385_ar)
        t9362_tryr = (((t6613_g))(t9386_ar))(t9361_a)
    catch t9387_exn
        if !(t9387_exn isa MLException); rethrow(); end
        t9363_tryd = false
        if !t9363_tryd
            if ((t9387_exn) isa HolError)
                t9362_tryr = ml_failwith("MATCH_MP_TAC: Bad theorem")
                t9363_tryd = true
            end
        end
        if !t9363_tryd; rethrow(); end
    end
    l9388_sth = t9362_tryr
    t9389_ar = (((t301_g))(ml_snd))(t2143_g)
    l9390_match_fun = (((t8158_g))(t9389_ar))(l9388_sth)
    return (t9391_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9391_a
        l9392_asl = getfield((t9391_a), 1)
        l9393_w = getfield((t9391_a), 2)
        t9394_tryr = nothing
        try
            l9396_xth = ((l9390_match_fun))(l9393_w)
            t9397_ar = concl(l9396_xth)
            t9398_ar = ((t2143_g))(t9397_ar)
            l9399_lant = ml_fst(t9398_ar)
            t9394_tryr = (t8330_g, PCons((l9392_asl, l9399_lant), NIL), (t9400_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9400_a
                return (t9401_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9401_a
                    l9402_th = nothing
                    if (((t9401_a) isa PCons) && ((getfield((t9401_a), :tail)) isa PNil))
                        l9402_th = getfield((t9401_a), :head)
                    else
                        throw(Match_failure("tactics.ml", 600, 37))
                    end
                    t9403_ar = t7505_g(t9400_a, l9396_xth)
    return (((t6613_g))(t9403_ar))(l9402_th)
end
end)
        catch t9404_exn
            if !(t9404_exn isa MLException); rethrow(); end
            t9395_tryd = false
            if !t9395_tryd
                if ((t9404_exn) isa HolError)
                    t9394_tryr = ml_failwith("MATCH_MP_TAC: No match")
                    t9395_tryd = true
                end
            end
            if !t9395_tryd; rethrow(); end
        end
    return t9394_tryr
end
end
# source tactics.ml:603:272107
function t9405_g(t9406_a)
    Base.Experimental.@force_compile
    @nospecialize t9406_a
    t9407_ar = concl(t9406_a)
    t9408_ar = ((t2146_g))(t9407_ar)
    l9409_ctm = ml_snd(t9408_ar)
    t9410_ar = ((t5817_g))(l9409_ctm)
    t9411_lv = ((t2140_g))(t9410_ar)
    l9412_cl = getfield((t9411_lv), 1)
    l9413_cr = getfield((t9411_lv), 2)
    l9414_x = ((t5817_g))(l9412_cl)
    l9415_y = rand(l9412_cl)
    l9416_z = rand(l9413_cr)
    return (t9417_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9417_a
        return (t9418_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9418_a
            l9421_gl = t9418_a
            l9419_asl = getfield((t9418_a), 1)
            l9420_w = getfield((t9418_a), 2)
            t9422_lv = dest_comb(l9420_w)
            l9423_lop = getfield((t9422_lv), 1)
            l9424_r = getfield((t9422_lv), 2)
            t9425_lv = dest_comb(l9423_lop)
            l9426_op = getfield((t9425_lv), 1)
            l9427_l = getfield((t9425_lv), 2)
            t9428_ar = (((t339_g))(type_of))(PCons(l9427_l, PCons(t9417_a, PCons(l9424_r, NIL))))
            t9429_ar = (((t339_g))(type_of))(PCons(l9414_x, PCons(l9415_y, PCons(l9416_z, NIL))))
            l9430_ilist = t488_g(t1961_g, t9429_ar, t9428_ar, NIL)
            l9431_th_ = INST_TYPE(l9430_ilist, t9406_a)
            t9432_ar = ((t9224_g))(t9417_a)
            t9433_ar = t9360_g(l9431_th_)
    return ((((t8548_g))(t9433_ar))(t9432_ar))(l9421_gl)
end
end
end
# source tactics.ml:620:272815
function t9434_g(t9435_a, t9436_a, t9437_a)
    Base.Experimental.@force_compile
    @nospecialize t9435_a
    @nospecialize t9436_a
    @nospecialize t9437_a
    t9438_ar = concl(t9437_a)
    t9439_lv = ((t2140_g))(t9438_ar)
    l9440_c1 = getfield((t9439_lv), 1)
    l9441_c2 = getfield((t9439_lv), 2)
    return (t9442_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9442_a
        t9443_ar = ASSUME(l9441_c2)
        t9444_ar = ((t9436_a))(t9443_ar)
        t9445_ar = ASSUME(l9440_c1)
        t9446_ar = ((t9435_a))(t9445_ar)
        t9447_lv = ((((t8548_g))(t9446_ar))(t9444_ar))(t9442_a)
        l9448_ti = getfield((t9447_lv), 1)
        l9449_gls = getfield((t9447_lv), 2)
        l9450_jfn = getfield((t9447_lv), 3)
        l9459_jfn_ = (t9451_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9451_a
            return (t9452_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9452_a
                t9453_ar = t7505_g(t9451_a, t9437_a)
                t9454_lv = t6602_g(t9453_ar)
                l9455_th1 = getfield((t9454_lv), 1)
                l9456_th2 = getfield((t9454_lv), 2)
                t9457_ar = (((l9450_jfn))(t9451_a))(t9452_a)
                t9458_ar = t6468_g(l9456_th2, t9457_ar)
    return t6468_g(l9455_th1, t9458_ar)
end
end
    return (l9448_ti, l9449_gls, l9459_jfn_)
end
end
function t9434_g(t9460_a)
    Base.Experimental.@force_compile
    @nospecialize t9460_a
    return (t9461_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9461_a
        return (t9462_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9462_a
        return t9434_g(t9460_a, t9461_a, t9462_a)
end
end
end
# source tactics.ml:629:273216
const t9463_g = let
    ((t296_g))(t9434_g)
end
# source tactics.ml:632:273276
function t9464_g(t9465_a, t9466_a, t9467_a)
    Base.Experimental.@force_compile
    @nospecialize t9465_a
    @nospecialize t9466_a
    @nospecialize t9467_a
    t9468_c = ((t8710_g))(t9466_a)
    t9469_c = PCons(t9468_c, NIL)
    t9470_c = ((t8710_g))(t9465_a)
    t9471_ar = PCons(t9470_c, t9469_c)
    t9472_ar = t9309_g(t9467_a)
    return (((t8549_g))(t9472_ar))(t9471_ar)
end
function t9464_g(t9473_a)
    Base.Experimental.@force_compile
    @nospecialize t9473_a
    return (t9474_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9474_a
        return (t9475_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9475_a
        return t9464_g(t9473_a, t9474_a, t9475_a)
end
end
end
# source tactics.ml:636:273428
const t9476_g = let
    ((t296_g))(t9464_g)
end
# source tactics.ml:639:273490
function t9477_g(t9478_a)
    Base.Experimental.@force_compile
    @nospecialize t9478_a
    t9479_ar = ((t8710_g))(t9478_a)
    return (((t8548_g))(t9020_g))(t9479_ar)
end
# source tactics.ml:642:273578
function t9480_g(t9481_a, t9482_a, t9483_a)
    Base.Experimental.@force_compile
    @nospecialize t9481_a
    @nospecialize t9482_a
    @nospecialize t9483_a
    t9484_ar = ((t8710_g))(t9482_a)
    t9485_ar = (((t9223_g))(t9481_a))(t9483_a)
    return (((t8548_g))(t9485_ar))(t9484_ar)
end
function t9480_g(t9486_a)
    Base.Experimental.@force_compile
    @nospecialize t9486_a
    return (t9487_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9487_a
        return (t9488_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9488_a
        return t9480_g(t9486_a, t9487_a, t9488_a)
end
end
end
# source tactics.ml:645:273682
function t9489_g(t9490_a, t9491_a)
    Base.Experimental.@force_compile
    @nospecialize t9490_a
    @nospecialize t9491_a
    t9492_ar = ((t8710_g))(t9490_a)
    t9493_ar = t9249_g(t9491_a)
    return (((t8548_g))(t9493_ar))(t9492_ar)
end
function t9489_g(t9494_a)
    Base.Experimental.@force_compile
    @nospecialize t9494_a
    return (t9495_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9495_a
        return t9489_g(t9494_a, t9495_a)
end
end
# source tactics.ml:652:274011
const t9496_g = let
    t8677_g(PCons(t9463_g, PCons(t9476_g, PCons(t9489_g, NIL))))
end
# source tactics.ml:655:274094
function t9497_g(t9498_a, t9499_a)
    Base.Experimental.@force_compile
    @nospecialize t9498_a
    @nospecialize t9499_a
    return ((t8720_g))((t9500_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9500_a
        l9503_tacs = t669_g((t9501_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9501_a
            t9502_ar = (((t8160_g))(t9501_a))(t9499_a)
    return ((t9498_a))(t9502_ar)
end, t9500_a)
        t9504_ifr = nothing
        if (ml_eq(l9503_tacs, NIL))
            t9504_ifr = ml_failwith("IMP_RES_THEN")
        else
            t9504_ifr = t8581_g(l9503_tacs)
        end
    return t9504_ifr
end)
end
function t9497_g(t9505_a)
    Base.Experimental.@force_compile
    @nospecialize t9505_a
    return (t9506_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9506_a
        return t9497_g(t9505_a, t9506_a)
end
end
# source tactics.ml:663:274333
function t9507_g(t9508_a, t9509_a)
    Base.Experimental.@force_compile
    @nospecialize t9508_a
    @nospecialize t9509_a
    return ((t8720_g))((t9510_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9510_a
        l9513_tacs = t669_g((t9511_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9511_a
            t9512_ar = (((t8160_g))(t9509_a))(t9511_a)
    return ((t9508_a))(t9512_ar)
end, t9510_a)
        t9514_ifr = nothing
        if (ml_eq(l9513_tacs, NIL))
            t9514_ifr = ml_failwith("IMP_RES_THEN")
        else
            t9514_ifr = t8581_g(l9513_tacs)
        end
    return t9514_ifr
end)
end
function t9507_g(t9515_a)
    Base.Experimental.@force_compile
    @nospecialize t9515_a
    return (t9516_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9516_a
        return t9507_g(t9515_a, t9516_a)
end
end
# source tactics.ml:671:274571
const t9517_g = let
    l9528_DISCARD_TAC = (t9518_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9518_a
        l9519_tm = concl(t9518_a)
    return (t9520_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9520_a
            l9523_g = t9520_a
            l9521_asl = getfield((t9520_a), 1)
            l9522_w = getfield((t9520_a), 2)
            t9527_ifr = nothing
            if (t620_g((t9524_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9524_a
                t9525_ar = ml_snd(t9524_a)
                t9526_ar = concl(t9525_ar)
    return aconv(l9519_tm, t9526_ar)
end, l9521_asl))
                t9527_ifr = t8567_g(l9523_g)
            else
                t9527_ifr = ml_failwith("DISCARD_TAC: not already present")
            end
    return t9527_ifr
end
end
    (((t8648_g))(t9496_g))((t9529_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9529_a
        t9530_c = ((t8694_g))(t9529_a)
        t9531_c = PCons(t9530_c, NIL)
        t9532_c = ((l9528_DISCARD_TAC))(t9529_a)
        t9533_c = PCons(t9532_c, t9531_c)
        t9534_c = ((t8859_g))(t9529_a)
        t9535_c = PCons(t9534_c, t9533_c)
        t9536_c = ((t9328_g))(t9529_a)
        t9537_ar = PCons(t9536_c, t9535_c)
    return ((t8585_g))(t9537_ar)
end)
end
# source tactics.ml:681:274936
function t9538_g(t9539_a)
    Base.Experimental.@force_compile
    @nospecialize t9539_a
    return (((t8648_g))(t9496_g))(t9539_a)
end
# source tactics.ml:683:274999
const t9540_g = let
    t9538_g((t9541_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9541_a
        t9542_ar = ((t8694_g))(t9541_a)
        t9543_ar = t8981_g(t9541_a)
    return (((t8551_g))(t9543_ar))(t9542_ar)
end)
end
# source tactics.ml:686:275095
function t9544_g(t9545_a)
    Base.Experimental.@force_compile
    @nospecialize t9545_a
    t9546_c = t9477_g(t9545_a)
    t9547_c = PCons(t9546_c, NIL)
    t9548_c = PCons(t9267_g, t9547_c)
    t9549_ar = PCons(t9225_g, t9548_c)
    return ((t8585_g))(t9549_ar)
end
# source tactics.ml:688:275169
function t9550_g(t9551_a)
    Base.Experimental.@force_compile
    @nospecialize t9551_a
    t9552_tryr = nothing
    try
        t9552_tryr = (((t9544_g))(t9517_g))(t9551_a)
    catch t9554_exn
        if !(t9554_exn isa MLException); rethrow(); end
        t9553_tryd = false
        if !t9553_tryd
            if ((t9554_exn) isa HolError)
                t9552_tryr = ml_failwith("STRIP_TAC")
                t9553_tryd = true
            end
        end
        if !t9553_tryd; rethrow(); end
    end
    return t9552_tryr
end
# source tactics.ml:693:275295
function t9555_g(t9556_a, t9557_a, t9558_a)
    Base.Experimental.@force_compile
    @nospecialize t9556_a
    @nospecialize t9557_a
    @nospecialize t9558_a
    l9559_asl = getfield((t9558_a), 1)
    l9560_w = getfield((t9558_a), 2)
    t9564_lv = t710_g((t9561_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9561_a
        l9562_th = getfield((t9561_a), 2)
        t9563_ar = concl(l9562_th)
    return aconv(t9563_ar, t9556_a)
end, l9559_asl)
    l9565_thp = getfield((t9564_lv), 1)
    l9566_asl_ = getfield((t9564_lv), 2)
    t9567_ar = ml_snd(l9565_thp)
    return (((t9557_a))(t9567_ar))((l9566_asl_, l9560_w))
end
function t9555_g(t9568_a)
    Base.Experimental.@force_compile
    @nospecialize t9568_a
    return (t9569_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9569_a
        return (t9570_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9570_a
        return t9555_g(t9568_a, t9569_a, t9570_a)
end
end
end
# source tactics.ml:698:275466
function t9571_g(t9572_a)
    Base.Experimental.@force_compile
    @nospecialize t9572_a
    return ((t8739_g))((t9573_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9573_a
        t9574_ar = concl(t9573_a)
    return (((t9555_g))(t9574_ar))(t9572_a)
end)
end
# source tactics.ml:705:275791
function t9575_g(t9576_a, t9577_a, t9578_a)
    Base.Experimental.@force_compile
    @nospecialize t9576_a
    @nospecialize t9577_a
    @nospecialize t9578_a
    l9579_asl = getfield((t9578_a), 1)
    l9580_w = getfield((t9578_a), 2)
    t9581_ar = ASSUME(t9576_a)
    t9582_lv = (((t9577_a))(t9581_ar))((l9579_asl, l9580_w))
    l9583_meta = getfield((t9582_lv), 1)
    l9584_gl = getfield((t9582_lv), 2)
    l9585_just = getfield((t9582_lv), 3)
    return (l9583_meta, PCons((l9579_asl, t9576_a), l9584_gl), (t9586_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9586_a
        return (t9587_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9587_a
            t9588_ar = t332_g(t9587_a)
            t9589_ar = (((l9585_just))(t9586_a))(t9588_ar)
            t9590_ar = t325_g(t9587_a)
    return t6468_g(t9590_ar, t9589_ar)
end
end)
end
function t9575_g(t9591_a)
    Base.Experimental.@force_compile
    @nospecialize t9591_a
    return (t9592_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9592_a
        return (t9593_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9593_a
        return t9575_g(t9591_a, t9592_a, t9593_a)
end
end
end
# source tactics.ml:710:275987
function t9594_g(t9595_a, t9596_a, t9597_a)
    Base.Experimental.@force_compile
    @nospecialize t9595_a
    @nospecialize t9596_a
    @nospecialize t9597_a
    t9598_scrut = t9597_a
    t9599_m = nothing
    t9600_md = false
    if !t9600_md
        l9602_p = nothing
        l9601_ps = nothing
        if ((t9598_scrut) isa PCons)
            l9602_p = getfield((t9598_scrut), :head)
            l9601_ps = getfield((t9598_scrut), :tail)
            t9603_ar = ml_neq(l9601_ps, NIL)
            t9604_disc = t1007_g(t9603_ar, "SUBGOAL_TAC: additional subproofs ignored")
            t9605_ar = ((t8681_g))(t9595_a)
            t9606_ar = (((t9575_g))(t9596_a))(t9605_ar)
            t9599_m = (((t8549_g))(t9606_ar))(PCons(l9602_p, PCons(t8567_g, NIL)))
            t9600_md = true
        end
    end
    if !t9600_md
        if ((t9598_scrut) isa PNil)
            t9599_m = ml_failwith("SUBGOAL_TAC: no subproof given")
            t9600_md = true
        end
    end
    if !t9600_md
        throw(Match_failure("tactics.ml", 711, 2))
    end
    return t9599_m
end
function t9594_g(t9607_a)
    Base.Experimental.@force_compile
    @nospecialize t9607_a
    return (t9608_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9608_a
        return (t9609_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9609_a
        return t9594_g(t9607_a, t9608_a, t9609_a)
end
end
end
# source tactics.ml:716:276225
function t9610_g(t9611_a, t9612_a, t9613_a)
    Base.Experimental.@force_compile
    @nospecialize t9611_a
    @nospecialize t9612_a
    @nospecialize t9613_a
    l9614_asl = getfield((t9613_a), 1)
    l9615_w = getfield((t9613_a), 2)
    t9616_ar = concl(t9612_a)
    t9617_ar = ASSUME(t9616_ar)
    t9618_lv = (((t9611_a))(t9617_ar))((l9614_asl, l9615_w))
    l9619_meta = getfield((t9618_lv), 1)
    l9620_gl = getfield((t9618_lv), 2)
    l9621_just = getfield((t9618_lv), 3)
    return (l9619_meta, l9620_gl, (t9622_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9622_a
        return (t9623_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9623_a
            t9624_ar = (((l9621_just))(t9622_a))(t9623_a)
    return t6468_g(t9612_a, t9624_ar)
end
end)
end
function t9610_g(t9625_a)
    Base.Experimental.@force_compile
    @nospecialize t9625_a
    return (t9626_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9626_a
        return (t9627_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9627_a
        return t9610_g(t9625_a, t9626_a, t9627_a)
end
end
end
# source tactics.ml:725:276633
function t9628_g(t9629_a, t9630_a)
    Base.Experimental.@force_compile
    @nospecialize t9629_a
    @nospecialize t9630_a
    l9631_asl = getfield((t9630_a), 1)
    l9632_w = getfield((t9630_a), 2)
    t9633_tryr = nothing
    try
        t9635_ar = is_var(t9629_a)
        t9636_ifr = nothing
        if (ml_not(t9635_ar))
            t9636_ifr = t266_g(nothing)
        else
            t9637_lv = ((t2148_g))(l9632_w)
            l9638_v = getfield((t9637_lv), 1)
            l9639_bod = getfield((t9637_lv), 2)
            t9646_tp = vsubst(PCons((t9629_a, l9638_v), NIL), l9639_bod)
            t9647_c = (l9631_asl, t9646_tp)
            t9648_tp = PCons(t9647_c, NIL)
            t9636_ifr = ((PCons(t9629_a, NIL), t8329_g), t9648_tp, (t9640_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9640_a
                return (t9641_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9641_a
                    l9642_th = nothing
                    if (((t9641_a) isa PCons) && ((getfield((t9641_a), :tail)) isa PNil))
                        l9642_th = getfield((t9641_a), :head)
                    else
                        throw(Match_failure("tactics.ml", 730, 22))
                    end
                    t9643_tp = (((t7366_g))(t9640_a))(t9629_a)
                    t9644_tp = (((t7366_g))(t9640_a))(l9632_w)
                    t9645_ar = (t9644_tp, t9643_tp)
    return (((t6937_g))(t9645_ar))(l9642_th)
end
end)
        end
        t9633_tryr = t9636_ifr
    catch t9649_exn
        if !(t9649_exn isa MLException); rethrow(); end
        t9634_tryd = false
        if !t9634_tryd
            if ((t9649_exn) isa HolError)
                t9633_tryr = ml_failwith("X_META_EXISTS_TAC")
                t9634_tryd = true
            end
        end
        if !t9634_tryd; rethrow(); end
    end
    return t9633_tryr
end
function t9628_g(t9650_a)
    Base.Experimental.@force_compile
    @nospecialize t9650_a
    return (t9651_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9651_a
        return t9628_g(t9650_a, t9651_a)
end
end
# source tactics.ml:733:276941
function t9652_g(t9653_a)
    Base.Experimental.@force_compile
    @nospecialize t9653_a
    l9656_gl = t9653_a
    l9654_asl = getfield((t9653_a), 1)
    l9655_w = getfield((t9653_a), 2)
    t9657_ar = ((t2148_g))(l9655_w)
    l9658_v = ml_fst(t9657_ar)
    t9659_ar = frees(l9655_w)
    t9660_ar = (((t301_g))(t783_g))(frees)
    t9661_ar = (((t301_g))(t9660_ar))(concl)
    t9662_ar = (((t301_g))(t9661_ar))(ml_snd)
    l9663_avoids = t450_g(t9662_ar, l9654_asl, t9659_ar)
    l9664_v_ = (((t5820_g))(l9663_avoids))(l9658_v)
    return t9628_g(l9664_v_, l9656_gl)
end
# source tactics.ml:739:277146
function t9665_g(t9666_a, t9667_a, t9668_a)
    Base.Experimental.@force_compile
    @nospecialize t9666_a
    @nospecialize t9667_a
    @nospecialize t9668_a
    l9669_asl = getfield((t9668_a), 1)
    l9670_w = getfield((t9668_a), 2)
    l9671_sth = (((t6794_g))(t9666_a))(t9667_a)
    return ((PCons(t9666_a, NIL), t8329_g), PCons((PCons(("", l9671_sth), l9669_asl), l9670_w), NIL), (t9672_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9672_a
        return (t9673_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9673_a
            l9674_th = nothing
            if (((t9673_a) isa PCons) && ((getfield((t9673_a), :tail)) isa PNil))
                l9674_th = getfield((t9673_a), :head)
            else
                throw(Match_failure("tactics.ml", 743, 18))
            end
            t9675_ar = (((t7366_g))(t9672_a))(t9666_a)
            t9676_ar = (((t6794_g))(t9675_ar))(t9667_a)
    return t6468_g(t9676_ar, l9674_th)
end
end)
end
function t9665_g(t9677_a)
    Base.Experimental.@force_compile
    @nospecialize t9677_a
    return (t9678_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9678_a
        return (t9679_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9679_a
        return t9665_g(t9677_a, t9678_a, t9679_a)
end
end
end
# source tactics.ml:749:277587
function t9680_g(t9681_a)
    Base.Experimental.@force_compile
    @nospecialize t9681_a
    l9682_asl = getfield((t9681_a), 1)
    l9683_w = getfield((t9681_a), 2)
    t9684_ar = t7304_g((NIL, l9683_w))
    return (((t8859_g))(t9684_ar))((l9682_asl, l9683_w))
end
# source tactics.ml:756:277906
function t9685_g(t9686_a, t9687_a, t9688_a)
    Base.Experimental.@force_compile
    @nospecialize t9686_a
    @nospecialize t9687_a
    @nospecialize t9688_a
    t9689_ar = t1019_g(t9686_a, t9687_a)
    return (((t8859_g))(t9689_ar))(t9688_a)
end
function t9685_g(t9690_a)
    Base.Experimental.@force_compile
    @nospecialize t9690_a
    return (t9691_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9691_a
        return (t9692_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9692_a
        return t9685_g(t9690_a, t9691_a, t9692_a)
end
end
end
# source tactics.ml:762:278203
const t9693_g = let
    l9694_tm1 = t5809_g("p /\\ (q ==> r)")
    l9695_tm2 = t5809_g("p ==> q")
    t9696_ar = ASSUME(l9694_tm1)
    t9697_lv = t6602_g(t9696_ar)
    l9698_th1 = getfield((t9697_lv), 1)
    l9699_th2 = getfield((t9697_lv), 2)
    t9700_ar = ASSUME(l9695_tm2)
    t9701_ar = (((t6613_g))(t9700_ar))(l9698_th1)
    t9702_ar = (((t6613_g))(l9699_th2))(t9701_ar)
    l9703_th = t450_g(t6650_g, PCons(l9694_tm1, PCons(l9695_tm2, NIL)), t9702_ar)
    t9704_ar = t9360_g(l9703_th)
    (((t8548_g))(t9704_ar))(t9267_g)
end
# source tactics.ml:775:278816
const t9705_g = let
    ml_ref(nothing)
end
# source tactics.ml:777:278859
const t9706_initres = let
    l9765_with_color = (t9707_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9707_a
        l9713_string_of_int3 = (t9708_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9708_a
            t9709_ifr = nothing
            if (ml_lt(t9708_a, 10))
                t9710_ar = ml_string_of_int(t9708_a)
                t9709_ifr = ml_string_concat("  ", t9710_ar)
            else
                t9711_ifr = nothing
                if (ml_lt(t9708_a, 100))
                    t9712_ar = ml_string_of_int(t9708_a)
                    t9711_ifr = ml_string_concat(" ", t9712_ar)
                else
                    t9711_ifr = ml_string_of_int(t9708_a)
                end
                t9709_ifr = t9711_ifr
            end
    return t9709_ifr
end
        l9743_print_hyp = (t9714_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9714_a
            return (t9715_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9715_a
                return (t9716_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9716_a
                    l9717_s = getfield((t9716_a), 1)
                    l9718_th = getfield((t9716_a), 2)
                    t9719_disc = ml_format_pp_open_hbox(t9714_a, nothing)
                    t9720_ar = ((l9713_string_of_int3))(t9715_a)
                    t9721_disc = ml_format_pp_print_string(t9714_a, t9720_ar)
                    t9722_disc = ml_format_pp_print_string(t9714_a, " [")
                    t9723_disc = ml_format_pp_open_hvbox(t9714_a, 0)
                    l9724_old_max_boxes = ml_format_pp_get_max_boxes(t9714_a, nothing)
                    t9725_scrut = ml_deref(t9705_g)
                    t9726_m = nothing
                    t9727_md = false
                    if !t9727_md
                        if ((t9725_scrut) === nothing)
                            t9726_m = nothing
                            t9727_md = true
                        end
                    end
                    if !t9727_md
                        l9728_hb = nothing
                        if ((t9725_scrut) isa Some)
                            l9728_hb = getfield((t9725_scrut), :value)
                            t9726_m = ml_format_pp_set_max_boxes(t9714_a, l9728_hb)
                            t9727_md = true
                        end
                    end
                    if !t9727_md
                        throw(Match_failure("tactics.ml", 790, 6))
                    end
                    t9729_disc = t9726_m
                    t9730_ar = concl(l9718_th)
                    t9731_ifr = nothing
                    if (t9707_a)
                        t9731_ifr = t3975_g
                    else
                        t9731_ifr = t3974_g
                    end
                    t9732_fn = t9731_ifr
                    t9733_disc = (((t9732_fn))(t9714_a))(t9730_ar)
                    t9734_disc = ml_format_pp_set_max_boxes(t9714_a, l9724_old_max_boxes)
                    t9735_disc = ml_format_pp_close_box(t9714_a, nothing)
                    t9736_disc = ml_format_pp_print_string(t9714_a, "]")
                    t9737_ar = ml_eq(l9717_s, "")
                    t9738_ifr = nothing
                    if (ml_not(t9737_ar))
                        t9739_ar = ml_string_concat(l9717_s, ")")
                        t9740_ar = ml_string_concat(" (", t9739_ar)
                        t9738_ifr = ml_format_pp_print_string(t9714_a, t9740_ar)
                    end
                    t9741_disc = t9738_ifr
                    t9742_disc = ml_format_pp_close_box(t9714_a, nothing)
    return ml_format_pp_print_newline(t9714_a, nothing)
end
end
end
        t9744_cell = MLRef(nothing)
        t9744_cell[] = (t9745_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9745_a
            return (t9746_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9746_a
                return (t9747_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9747_a
                    t9748_ifr = nothing
                    if (ml_eq(t9747_a, NIL))
                        t9748_ifr = nothing
                    else
                        t9749_ar = t325_g(t9747_a)
                        t9750_disc = ((((l9743_print_hyp))(t9745_a))(t9746_a))(t9749_ar)
                        t9751_ar = t332_g(t9747_a)
                        t9752_ar = ml_iadd(t9746_a, 1)
                        t9748_ifr = ((((t9744_cell[]))(t9745_a))(t9752_ar))(t9751_ar)
                    end
    return t9748_ifr
end
end
end
    return (t9753_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9753_a
            return (t9754_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9754_a
                l9755_asl = getfield((t9754_a), 1)
                l9756_w = getfield((t9754_a), 2)
                t9757_disc = ml_format_pp_print_newline(t9753_a, nothing)
                t9758_ifr = nothing
                if (ml_neq(l9755_asl, NIL))
                    t9759_ar = ((t374_g))(l9755_asl)
                    t9760_disc = ((((t9744_cell[]))(t9753_a))(0))(t9759_ar)
                    t9758_ifr = ml_format_pp_print_newline(t9753_a, nothing)
                end
                t9761_disc = t9758_ifr
                t9762_ifr = nothing
                if (t9707_a)
                    t9762_ifr = t3975_g
                else
                    t9762_ifr = t3974_g
                end
                t9763_fn = t9762_ifr
                t9764_disc = (((t9763_fn))(t9753_a))(l9756_w)
    return ml_format_pp_print_newline(t9753_a, nothing)
end
end
end
    t9766_tp = ((l9765_with_color))(true)
    t9767_tp = ((l9765_with_color))(false)
    t9768_lv = (t9767_tp, t9766_tp)
    l9769_pp_print_goal = getfield((t9768_lv), 1)
    l9770_pp_print_colored_goal = getfield((t9768_lv), 2)
    (l9769_pp_print_goal, l9770_pp_print_colored_goal)
end
const t9771_g = getfield(t9706_initres, 1)
const t9772_g = getfield(t9706_initres, 2)
# source tactics.ml:814:280303
const t9773_initres = let
    l9802_print_goalstate = (t9774_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9774_a
        return (t9775_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9775_a
            return (t9776_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9776_a
                return (t9777_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9777_a
                    t9778_lv = t9777_a
                    l9779_gl = getfield((t9778_lv), 2)
                    l9780_n = ((t632_g))(l9779_gl)
                    t9781_ifr = nothing
                    if (ml_eq(l9780_n, 0))
                        t9781_ifr = "No subgoals"
                    else
                        t9782_ar = ml_string_of_int(l9780_n)
                        t9783_ar = ml_string_concat(t9782_ar, " total)")
                        t9784_ar = ml_string_concat(" (", t9783_ar)
                        t9785_ifr = nothing
                        if (ml_gt(t9776_a, 1))
                            t9785_ifr = "s"
                        else
                            t9785_ifr = ""
                        end
                        t9786_ar = t9785_ifr
                        t9787_ar = ml_string_concat(t9786_ar, t9784_ar)
                        t9788_ar = ml_string_concat(" subgoal", t9787_ar)
                        t9789_ar = ml_string_of_int(t9776_a)
                        t9781_ifr = ml_string_concat(t9789_ar, t9788_ar)
                    end
                    l9790_s = t9781_ifr
                    t9791_disc = ml_format_pp_print_string(t9775_a, l9790_s)
                    t9792_disc = ml_format_pp_print_newline(t9775_a, nothing)
                    t9793_ifr = nothing
                    if (ml_eq(l9779_gl, NIL))
                        t9793_ifr = nothing
                    else
                        t9794_ar = ml_isub(t9776_a, 1)
                        t9795_ar = t584_g(0, t9794_ar)
                        t9796_ar = ((t374_g))(t9795_ar)
                        t9797_ar = (((t289_g))(t366_g))(l9779_gl)
                        t9798_ifr = nothing
                        if (t9774_a)
                            t9798_ifr = t9772_g
                        else
                            t9798_ifr = t9771_g
                        end
                        t9799_fn = t9798_ifr
                        t9800_ar = ((t9799_fn))(t9775_a)
                        t9801_ar = (((t301_g))(t9800_ar))(t9797_ar)
                        t9793_ifr = t878_g(t9801_ar, t9796_ar)
                    end
    return t9793_ifr
end
end
end
end
    l9823_fn = (t9803_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9803_a
        return (t9804_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9804_a
            return (t9805_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9805_a
                t9806_ifr = nothing
                if (ml_eq(t9805_a, NIL))
                    t9806_ifr = ml_format_pp_print_string(t9804_a, "Empty goalstack")
                else
                    t9807_ar = t332_g(t9805_a)
                    t9808_ifr = nothing
                    if (ml_eq(t9807_ar, NIL))
                        t9809_lv = t325_g(t9805_a)
                        l9811_gs = t9809_lv
                        l9810_gl = getfield((t9809_lv), 2)
                        t9808_ifr = (((((l9802_print_goalstate))(t9803_a))(t9804_a))(1))(l9811_gs)
                    else
                        t9812_lv = t325_g(t9805_a)
                        l9814_gs = t9812_lv
                        l9813_gl = getfield((t9812_lv), 2)
                        t9815_ar = t332_g(t9805_a)
                        t9816_lv = t325_g(t9815_ar)
                        l9817_gl0 = getfield((t9816_lv), 2)
                        t9818_ar = ((t632_g))(l9817_gl0)
                        t9819_ar = ((t632_g))(l9813_gl)
                        l9820_p = ml_isub(t9819_ar, t9818_ar)
                        t9821_ifr = nothing
                        if (ml_lt(l9820_p, 1))
                            t9821_ifr = 1
                        else
                            t9821_ifr = ml_iadd(l9820_p, 1)
                        end
                        l9822_p_ = t9821_ifr
                        t9808_ifr = (((((l9802_print_goalstate))(t9803_a))(t9804_a))(l9822_p_))(l9814_gs)
                    end
                    t9806_ifr = t9808_ifr
                end
    return t9806_ifr
end
end
end
    t9824_tp = ((l9823_fn))(true)
    t9825_tp = ((l9823_fn))(false)
    t9826_lv = (t9825_tp, t9824_tp)
    l9827_pp_print_goalstack = getfield((t9826_lv), 1)
    l9828_pp_print_colored_goalstack = getfield((t9826_lv), 2)
    (l9827_pp_print_goalstack, l9828_pp_print_colored_goalstack)
end
const t9829_g = getfield(t9773_initres, 1)
const t9830_g = getfield(t9773_initres, 2)
# source tactics.ml:841:281338
const t9831_g = let
    ((t9771_g))(ml_format_std_formatter())
end
# source tactics.ml:842:281392
const t9832_g = let
    ((t9829_g))(ml_format_std_formatter())
end
# source tactics.ml:843:281456
function t9833_g(t9834_a)
    Base.Experimental.@force_compile
    @nospecialize t9834_a
    t9835_disc = ((t9831_g))(t9834_a)
    return t8567_g(t9834_a)
end
# source tactics.ml:844:281523
function t9836_g(t9837_a)
    Base.Experimental.@force_compile
    @nospecialize t9837_a
    t9838_disc = (((t9772_g))(ml_format_std_formatter()))(t9837_a)
    return t8567_g(t9837_a)
end
# source tactics.ml:846:281634
function t9839_g(t9840_a)
    Base.Experimental.@force_compile
    @nospecialize t9840_a
    return (t9841_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9841_a
        t9842_disc = t1016_g(t9840_a)
    return t8567_g(t9841_a)
end
end
# source tactics.ml:852:281945
function t9843_g(t9844_a, t9845_a)
    Base.Experimental.@force_compile
    @nospecialize t9844_a
    @nospecialize t9845_a
    l9846_mvs = getfield((getfield((t9845_a), 1)), 1)
    l9847_inst = getfield((getfield((t9845_a), 1)), 2)
    l9848_gls = getfield((t9845_a), 2)
    l9849_just = getfield((t9845_a), 3)
    t9850_ifr = nothing
    if (ml_eq(l9848_gls, NIL))
        t9850_ifr = ml_failwith("No goal set")
    else
        l9851_g = t325_g(l9848_gls)
        l9852_ogls = t332_g(l9848_gls)
        t9853_lv = ((t9844_a))(l9851_g)
        l9854_newmvs = getfield((getfield((t9853_lv), 1)), 1)
        l9855_newinst = getfield((getfield((t9853_lv), 1)), 2)
        l9856_subgls = getfield((t9853_lv), 2)
        l9857_subjust = getfield((t9853_lv), 3)
        l9858_n = ((t632_g))(l9856_subgls)
        l9859_mvs_ = t783_g(l9854_newmvs, l9846_mvs)
        l9860_inst_ = t8362_g(l9847_inst, l9855_newinst)
        t9861_ar = ((t8351_g))(l9855_newinst)
        t9862_ar = (((t339_g))(t9861_ar))(l9852_ogls)
        l9863_gls_ = ml_append_list(l9856_subgls, t9862_ar)
        l9872_just_ = (t9864_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9864_a
            return (t9865_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9865_a
                l9866_i_ = t8362_g(l9860_inst_, t9864_a)
                t9867_lv = t724_g(l9858_n, t9865_a)
                l9868_cths = getfield((t9867_lv), 1)
                l9869_oths = getfield((t9867_lv), 2)
                t9870_c = (((l9857_subjust))(t9864_a))(l9868_cths)
                l9871_sths = PCons(t9870_c, l9869_oths)
    return (((l9849_just))(l9866_i_))(l9871_sths)
end
end
        t9850_ifr = ((l9859_mvs_, l9860_inst_), l9863_gls_, l9872_just_)
    end
    return t9850_ifr
end
function t9843_g(t9873_a)
    Base.Experimental.@force_compile
    @nospecialize t9873_a
    return (t9874_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9874_a
        return t9843_g(t9873_a, t9874_a)
end
end
# source tactics.ml:873:282758
const t9875_g = let
    l9890_rotate_p = (t9876_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9876_a
        l9877_meta = getfield((t9876_a), 1)
        l9878_sgs = getfield((t9876_a), 2)
        l9879_just = getfield((t9876_a), 3)
        t9880_c = t325_g(l9878_sgs)
        t9881_ar = PCons(t9880_c, NIL)
        t9882_ar = t332_g(l9878_sgs)
        l9883_sgs_ = ml_append_list(t9882_ar, t9881_ar)
        l9889_just_ = (t9884_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9884_a
            return (t9885_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9885_a
                t9886_c = t358_g(t9885_a)
                t9887_c = t350_g(t9885_a)
                l9888_ths_ = PCons(t9887_c, t9886_c)
    return (((l9879_just))(t9884_a))(l9888_ths_)
end
end
    return (l9877_meta, l9883_sgs_, l9889_just_)
end
    l9905_rotate_n = (t9891_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9891_a
        l9892_meta = getfield((t9891_a), 1)
        l9893_sgs = getfield((t9891_a), 2)
        l9894_just = getfield((t9891_a), 3)
        t9895_c = t358_g(l9893_sgs)
        t9896_c = t350_g(l9893_sgs)
        l9897_sgs_ = PCons(t9896_c, t9895_c)
        l9904_just_ = (t9898_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9898_a
            return (t9899_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9899_a
                t9900_c = t325_g(t9899_a)
                t9901_ar = PCons(t9900_c, NIL)
                t9902_ar = t332_g(t9899_a)
                l9903_ths_ = ml_append_list(t9902_ar, t9901_ar)
    return (((l9894_just))(t9898_a))(l9903_ths_)
end
end
    return (l9892_meta, l9897_sgs_, l9904_just_)
end
    (t9906_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9906_a
        t9907_ifr = nothing
        if (ml_gt(t9906_a, 0))
            t9907_ifr = (((t431_g))(t9906_a))(l9890_rotate_p)
        else
            t9908_ar = ml_ineg(t9906_a)
            t9907_ifr = (((t431_g))(t9908_ar))(l9905_rotate_n)
        end
    return t9907_ifr
end
end
# source tactics.ml:893:283476
function t9909_g(t9910_a)
    Base.Experimental.@force_compile
    @nospecialize t9910_a
    l9911_asl = getfield((t9910_a), 1)
    l9912_w = getfield((t9910_a), 2)
    t9913_ar = type_of(l9912_w)
    t9914_ifr = nothing
    if (ml_eq(t9913_ar, bool_ty))
        t9914_ifr = (t8330_g, PCons((l9911_asl, l9912_w), NIL), (t9915_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9915_a
            return (t9916_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t9916_a
                l9917_th = nothing
                if (((t9916_a) isa PCons) && ((getfield((t9916_a), :tail)) isa PNil))
                    l9917_th = getfield((t9916_a), :head)
                else
                    throw(Match_failure("tactics.ml", 897, 24))
                end
    return t7505_g(t9915_a, l9917_th)
end
end)
    else
        t9914_ifr = ml_failwith("mk_goalstate: Non-boolean goal")
    end
    return t9914_ifr
end
# source tactics.ml:900:283690
function t9918_g(t9919_a)
    Base.Experimental.@force_compile
    @nospecialize t9919_a
    l9920_g = getfield((t9919_a), 1)
    l9921_tac = getfield((t9919_a), 2)
    l9922_gstate = t9909_g(l9920_g)
    t9923_lv = t9843_g(l9921_tac, l9922_gstate)
    l9924_sgs = getfield((t9923_lv), 2)
    l9925_just = getfield((t9923_lv), 3)
    t9926_ifr = nothing
    if (ml_eq(l9924_sgs, NIL))
        t9926_ifr = (((l9925_just))(t8329_g))(NIL)
    else
        t9926_ifr = ml_failwith("TAC_PROOF: Unsolved goals")
    end
    return t9926_ifr
end
# source tactics.ml:907:283909
function t9927_g(t9928_a)
    Base.Experimental.@force_compile
    @nospecialize t9928_a
    l9929_t = getfield((t9928_a), 1)
    l9930_tac = getfield((t9928_a), 2)
    l9931_th = t9918_g(((NIL, l9929_t), l9930_tac))
    t9932_lv = dest_thm(l9931_th)
    l9933_asl = getfield((t9932_lv), 1)
    l9934_t_ = getfield((t9932_lv), 2)
    t9935_ifr = nothing
    if (ml_neq(l9933_asl, NIL))
        t9935_ifr = ml_failwith("prove: additional assumptions in result")
    else
        t9936_ifr = nothing
        if (ml_eq(l9934_t_, l9929_t))
            t9936_ifr = l9931_th
        else
            t9937_tryr = nothing
            try
                t9939_ar = t5882_g(l9934_t_, l9929_t)
                t9937_tryr = EQ_MP(t9939_ar, l9931_th)
            catch t9940_exn
                if !(t9940_exn isa MLException); rethrow(); end
                t9938_tryd = false
                if !t9938_tryd
                    if ((t9940_exn) isa HolError)
                        t9937_tryr = ml_failwith("prove: justification generated wrong theorem")
                        t9938_tryd = true
                    end
                end
                if !t9938_tryd; rethrow(); end
            end
            t9936_ifr = t9937_tryr
        end
        t9935_ifr = t9936_ifr
    end
    return t9935_ifr
end
# source tactics.ml:919:284443
const t9941_g = let
    ml_ref(NIL)
end
# source tactics.ml:921:284490
function t9942_g(t9943_a)
    Base.Experimental.@force_compile
    @nospecialize t9943_a
    l9944_l = ml_deref(t9941_g)
    t9945_ifr = nothing
    if (ml_eq(l9944_l, NIL))
        t9945_ifr = ml_failwith("No current goal")
    else
        l9946_h = t325_g(l9944_l)
        t9947_c = ((t9943_a))(l9946_h)
        l9948_res = PCons(t9947_c, l9944_l)
        t9949_disc = ml_assign!(t9941_g, l9948_res)
        t9945_ifr = ml_deref(t9941_g)
    end
    return t9945_ifr
end
# source tactics.ml:930:284725
function t9950_g(t9951_a)
    Base.Experimental.@force_compile
    @nospecialize t9951_a
    l9952_l = ml_deref(t9941_g)
    t9953_c = t325_g(l9952_l)
    t9954_ar = PCons(t9953_c, NIL)
    return ml_assign!(t9941_g, t9954_ar)
end
# source tactics.ml:934:284814
function t9955_g(t9956_a)
    Base.Experimental.@force_compile
    @nospecialize t9956_a
    t9957_ar = ((t8408_g))(t9956_a)
    t9958_ar = ((t9843_g))(t9957_ar)
    return t9942_g(t9958_ar)
end
# source tactics.ml:936:284851
function t9959_g(t9960_a)
    Base.Experimental.@force_compile
    @nospecialize t9960_a
    t9961_ar = ((t9875_g))(t9960_a)
    return t9942_g(t9961_ar)
end
# source tactics.ml:944:285361
function t9962_g(t9963_a)
    Base.Experimental.@force_compile
    @nospecialize t9963_a
    l9964_e_result = t9955_g(t9963_a)
    t9965_scrut = ml_deref(t9941_g)
    t9966_m = nothing
    t9967_md = false
    if !t9967_md
        l9969_gl = nothing
        l9968_glprev = nothing
        if (((t9965_scrut) isa PCons) && ((getfield((t9965_scrut), :tail)) isa PCons))
            l9969_gl = getfield((getfield((t9965_scrut), :head)), 2)
            l9968_glprev = getfield((getfield((getfield((t9965_scrut), :tail)), :head)), 2)
            l9970_n_subgoals = ((t632_g))(l9969_gl)
            t9971_ifr = nothing
            if (ml_eq(l9970_n_subgoals, 0))
                t9971_ifr = (0, 0)
            else
                t9972_ar = ((t632_g))(l9968_glprev)
                t9973_ar = ml_isub(l9970_n_subgoals, t9972_ar)
                t9974_tp = ml_iadd(t9973_ar, 1)
                t9971_ifr = (t9974_tp, l9970_n_subgoals)
            end
            t9966_m = t9971_ifr
            t9967_md = true
        end
    end
    if !t9967_md
        t9966_m = ml_failwith("current_goalstack must have at least 2 items after 'e'")
        t9967_md = true
    end
    if !t9967_md
        throw(Match_failure("tactics.ml", 947, 4))
    end
    t9975_lv = t9966_m
    l9976_n_subgoals_to_rotate = getfield((t9975_lv), 1)
    l9977_n_subgoals = getfield((t9975_lv), 2)
    t9978_bl = ml_eq(l9976_n_subgoals_to_rotate, 0)
    t9979_br = true
    if !(t9978_bl)
        t9979_br = ml_eq(l9977_n_subgoals, 1)
    end
    t9980_ifr = nothing
    if (t9979_br)
        t9981_disc = t1016_g("(Rotating zero subgoal)\n\n")
        t9980_ifr = l9964_e_result
    else
        t9982_ifr = nothing
        if (ml_deref(t1014_g))
            t9983_ar = ml_deref(t9941_g)
            t9982_ifr = ((t9832_g))(t9983_ar)
        end
        t9984_disc = t9982_ifr
        t9985_ifr = nothing
        if (ml_eq(l9976_n_subgoals_to_rotate, 1))
            t9985_ifr = ""
        else
            t9985_ifr = "s"
        end
        t9986_fa = t9985_ifr
        t9987_ar = ml_printf_sprintf_tokens(((:lit, "\n(Rotating "), (:int, :d, 0, -1), (:lit, " subgoal"), (:str, 0, -1), (:lit, "...)\n\n")), (l9976_n_subgoals_to_rotate, t9986_fa))
        t9988_disc = t1016_g(t9987_ar)
        l9989_new_g = t9959_g(l9976_n_subgoals_to_rotate)
        l9990_cur_gs = ml_deref(t9941_g)
        t9991_ar = t332_g(l9990_cur_gs)
        t9992_c = t332_g(t9991_ar)
        t9993_c = t325_g(l9990_cur_gs)
        t9994_ar = PCons(t9993_c, t9992_c)
        t9995_d = ml_assign!(t9941_g, t9994_ar)
        t9980_ifr = l9989_new_g
    end
    return t9980_ifr
end
# source tactics.ml:969:286298
function t9996_g(t9997_a)
    Base.Experimental.@force_compile
    @nospecialize t9997_a
    l9998_asl = getfield((t9997_a), 1)
    l9999_w = getfield((t9997_a), 2)
    t10002_tp = (((t339_g))((t10000_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10000_a
        t10001_tp = ASSUME(t10000_a)
    return ("", t10001_tp)
end))(l9998_asl)
    t10003_ar = (t10002_tp, l9999_w)
    t10004_c = t9909_g(t10003_ar)
    t10005_ar = PCons(t10004_c, NIL)
    t10006_disc = ml_assign!(t9941_g, t10005_ar)
    return ml_deref(t9941_g)
end
# source tactics.ml:974:286421
function t10007_g(t10008_a)
    Base.Experimental.@force_compile
    @nospecialize t10008_a
    t10009_ar = frees(t10008_a)
    t10010_ar = (((t301_g))(ml_fst))(dest_var)
    t10011_ar = (((t339_g))(t10010_ar))(t10009_ar)
    l10012_fvs = t889_g(ml_curried(ml_lt, 2), t10011_ar)
    t10013_ifr = nothing
    if (ml_neq(l10012_fvs, NIL))
        l10017_errmsg = t476_g((t10014_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10014_a
            return (t10015_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10015_a
                t10016_ar = ml_string_concat(", ", t10015_a)
    return ml_string_concat(t10014_a, t10016_ar)
end
end, l10012_fvs)
        t10018_ar = ml_string_concat("Free variables in goal: ", l10017_errmsg)
        t10013_ifr = t1007_g(true, t10018_ar)
    end
    t10019_disc = t10013_ifr
    return t9996_g((NIL, t10008_a))
end
# source tactics.ml:982:286652
function t10020_g(t10021_a)
    Base.Experimental.@force_compile
    @nospecialize t10021_a
    l10022_l = ml_deref(t9941_g)
    t10023_ar = ((t632_g))(l10022_l)
    t10024_ifr = nothing
    if (ml_eq(t10023_ar, 1))
        t10024_ifr = ml_failwith("Can't back up any more")
    else
        t10025_ar = t332_g(l10022_l)
        t10024_ifr = ml_assign!(t9941_g, t10025_ar)
    end
    t10026_disc = t10024_ifr
    return ml_deref(t9941_g)
end
# source tactics.ml:988:286809
function t10027_g(t10028_a)
    Base.Experimental.@force_compile
    @nospecialize t10028_a
    return ml_deref(t9941_g)
end
# source tactics.ml:991:286843
function t10029_g(t10030_a)
    Base.Experimental.@force_compile
    @nospecialize t10030_a
    t10031_scrut = ml_deref(t9941_g)
    t10032_m = nothing
    t10033_md = false
    if !t10033_md
        l10034_asl = nothing
        l10035_w = nothing
        if (((t10031_scrut) isa PCons) && ((getfield((getfield((t10031_scrut), :head)), 2)) isa PCons))
            l10034_asl = getfield((getfield((getfield((getfield((t10031_scrut), :head)), 2)), :head)), 1)
            l10035_w = getfield((getfield((getfield((getfield((t10031_scrut), :head)), 2)), :head)), 2)
            t10032_m = (l10034_asl, l10035_w)
            t10033_md = true
        end
    end
    if !t10033_md
        throw(Match_failure("tactics.ml", 992, 2))
    end
    return t10032_m
end
# source tactics.ml:995:286927
function t10036_g(t10037_a)
    Base.Experimental.@force_compile
    @nospecialize t10037_a
    t10038_lv = t10029_g(nothing)
    l10039_asl = getfield((t10038_lv), 1)
    l10040_w = getfield((t10038_lv), 2)
    t10041_ar = (((t301_g))(concl))(ml_snd)
    t10042_tp = (((t339_g))(t10041_ar))(l10039_asl)
    return (t10042_tp, l10040_w)
end
# source tactics.ml:999:287005
function t10043_g(t10044_a)
    Base.Experimental.@force_compile
    @nospecialize t10044_a
    t10045_scrut = ml_deref(t9941_g)
    t10046_m = nothing
    t10047_md = false
    if !t10047_md
        l10048_f = nothing
        if (((t10045_scrut) isa PCons) && ((getfield((getfield((t10045_scrut), :head)), 2)) isa PNil))
            l10048_f = getfield((getfield((t10045_scrut), :head)), 3)
            t10046_m = (((l10048_f))(t8329_g))(NIL)
            t10047_md = true
        end
    end
    if !t10047_md
        throw(Match_failure("tactics.ml", 1000, 2))
    end
    return t10046_m
end
# source tactics.ml:1003:287102
