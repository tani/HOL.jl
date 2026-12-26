# Generated from HOL Light source `quot.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source quot.ml:23:893732
function t34012_g(t34013_a, t34014_a, t34015_a)
    @nospecialize t34013_a
    @nospecialize t34014_a
    @nospecialize t34015_a
    l34016_absname = getfield((t34014_a), 1)
    l34017_repname = getfield((t34014_a), 2)
    t34018_ar = type_of(t34015_a)
    t34019_ar = dest_type(t34018_ar)
    t34020_ar = ml_snd(t34019_ar)
    l34021_ty = t325_g(t34020_ar)
    l34022_pty = mk_fun_ty(l34021_ty, bool_ty)
    l34023_s = mk_var(("s", l34022_pty))
    l34024_x = mk_var(("x", l34021_ty))
    l34025_eqvx = mk_comb((t34015_a, l34024_x))
    t34026_tp = mk_eq((l34023_s, l34025_eqvx))
    t34027_ar = (l34024_x, t34026_tp)
    t34028_tp = ((t6931_g))(t34027_ar)
    t34029_ar = (l34023_s, t34028_tp)
    l34030_pred = mk_abs(t34029_ar)
    t34031_ar = mk_comb((l34030_pred, l34025_eqvx))
    l34032_th0 = t5839_g(t34031_ar)
    t34033_ar = REFL(l34025_eqvx)
    t34034_ar = concl(l34032_th0)
    t34035_tp = rand(t34034_ar)
    t34036_ar = (t34035_tp, l34024_x)
    l34037_th1 = (((t6937_g))(t34036_ar))(t34033_ar)
    t34038_ar = t5870_g(l34032_th0)
    l34039_th2 = EQ_MP(t34038_ar, l34037_th1)
    t34040_lv = new_basic_type_definition(t34013_a, (l34016_absname, l34017_repname), l34039_th2)
    l34041_abs = getfield((t34040_lv), 1)
    l34042_rep = getfield((t34040_lv), 2)
    t34043_ar = ((t5990_g))(t5839_g)
    t34044_tp = t6333_g(t34043_ar, l34042_rep)
    return (l34041_abs, t34044_tp)
end
function t34012_g(t34045_a)
    @nospecialize t34045_a
    return (t34046_a) -> begin
    @nospecialize t34046_a
        return (t34047_a) -> begin
    @nospecialize t34047_a
        return t34012_g(t34045_a, t34046_a, t34047_a)
end
end
end
# source quot.ml:52:895487
const t34048_g = let
    t34049_ar = ((t9342_g))(t13618_g)
    t34050_ar = (((t301_g))(t5990_g))(t6052_g)
    t34051_ar = t11311_g(t34050_ar, PCons(t11470_g, NIL))
    t34052_ar = (((t8548_g))(t9225_g))(t34051_ar)
    t34053_tp = (((t8548_g))(t34052_ar))(t34049_ar)
    t34054_tp = t5809_g("!x:A. (@y. x = y) = x")
    t34055_ar = (t34054_tp, t34053_tp)
    l34056_SELECT_LEMMA = t9927_g(t34055_ar)
    (t34057_a) -> begin
    @nospecialize t34057_a
        t34058_ar = concl(t34057_a)
        t34059_lv = dest_comb(t34058_ar)
        l34060_tybl = getfield((t34059_lv), 1)
        l34061_tybr = getfield((t34059_lv), 2)
        t34062_ar = rand(l34060_tybl)
        t34063_ar = rand(t34062_ar)
        t34064_ar = t1812_g(t34063_ar)
        l34065_eqvx = rand(t34064_ar)
        t34066_lv = dest_comb(l34065_eqvx)
        l34067_eqv = getfield((t34066_lv), 1)
        l34068_xtm = getfield((t34066_lv), 2)
        t34069_lv = dest_eq(l34061_tybr)
        l34070_dmr = getfield((t34069_lv), 1)
        l34071_rtm = getfield((t34069_lv), 2)
        t34072_lv = dest_comb(l34070_dmr)
        l34073_dest = getfield((t34072_lv), 1)
        l34074_mrt = getfield((t34072_lv), 2)
        l34075_mk = rator(l34074_mrt)
        l34076_ety = type_of(l34074_mrt)
    return (t34077_a) -> begin
    @nospecialize t34077_a
            l34078_refl_th = getfield((t34077_a), 1)
            l34079_trans_th = getfield((t34077_a), 2)
            return (t34080_a) -> begin
    @nospecialize t34080_a
                return (t34081_a) -> begin
    @nospecialize t34081_a
                    t34082_ar = concl(t34081_a)
                    t34083_ar = (((t301_g))(ml_snd))(t2145_g)
                    l34084_wtm = t441_g(t34083_ar, t34082_ar)
                    l34085_wfvs = frees(l34084_wtm)
                    t34086_tryr = nothing
                    try
                        t34088_ar = ((t2143_g))(l34084_wtm)
                        t34086_tryr = t309_g(t2141_g, t282_g, t34088_ar)
                    catch t34089_exn
                        if !(t34089_exn isa MLException); rethrow(); end
                        t34087_tryd = false
                        if !t34087_tryd
                            if ((t34089_exn) isa HolError)
                                t34086_tryr = (NIL, l34084_wtm)
                                t34087_tryd = true
                            end
                        end
                        if !t34087_tryd; rethrow(); end
                    end
                    t34090_lv = t34086_tryr
                    l34091_hyps = getfield((t34090_lv), 1)
                    l34092_con = getfield((t34090_lv), 2)
                    t34093_lv = t653_g(is_eq, l34091_hyps)
                    l34094_eqs = getfield((t34093_lv), 1)
                    l34095_rels = getfield((t34093_lv), 2)
                    l34096_rvs = (((t339_g))(t5817_g))(l34095_rels)
                    l34097_qvs = (((t339_g))(t5818_g))(l34094_eqs)
                    t34102_ar = (((t339_g))((t34098_a) -> begin
    @nospecialize t34098_a
                        t34099_ar = dest_var(t34098_a)
                        t34100_tp = ml_fst(t34099_ar)
                        t34101_ar = (t34100_tp, l34076_ety)
    return mk_var(t34101_ar)
end))(l34096_rvs)
                    l34103_evs = t1862_g(l34085_wfvs, t34102_ar)
                    l34108_mems = t384_g((t34104_a) -> begin
    @nospecialize t34104_a
                        return (t34105_a) -> begin
    @nospecialize t34105_a
                            t34106_tp = mk_comb((l34073_dest, t34105_a))
                            t34107_ar = (t34106_tp, t34104_a)
    return mk_comb(t34107_ar)
end
end, l34096_rvs, l34103_evs)
                    t34109_lv = dest_comb(l34092_con)
                    l34110_lcon = getfield((t34109_lv), 1)
                    l34111_rcon = getfield((t34109_lv), 2)
                    t34112_tp = type_of(l34111_rcon)
                    t34113_ar = ("u", t34112_tp)
                    t34114_ar = mk_var(t34113_ar)
                    t34115_ar = ml_append_list(l34103_evs, l34085_wfvs)
                    l34116_u = variant(t34115_ar, t34114_ar)
                    l34117_ucon = mk_comb((l34110_lcon, l34116_u))
                    l34118_dbod = ((t6506_g))(PCons(l34117_ucon, l34108_mems))
                    l34119_detm = t6932_g((l34096_rvs, l34118_dbod))
                    l34120_datm = mk_abs((l34116_u, l34119_detm))
                    t34121_ifr = nothing
                    if (is_eq(l34092_con))
                        t34121_ifr = t2006_g("@", PCons(l34120_datm, NIL))
                    else
                        t34121_ifr = mk_comb((l34075_mk, l34120_datm))
                    end
                    l34122_def = t34121_ifr
                    l34129_newargs = (((t339_g))((t34123_a) -> begin
    @nospecialize t34123_a
                        t34124_tryr = nothing
                        try
                            t34124_tryr = ((t5818_g))(t34123_a)
                        catch t34126_exn
                            if !(t34126_exn isa MLException); rethrow(); end
                            t34125_tryd = false
                            if !t34125_tryd
                                if ((t34126_exn) isa HolError)
                                    t34127_ar = t842_g(l34096_rvs, l34103_evs)
                                    t34128_ar = ((t5817_g))(t34123_a)
                                    t34124_tryr = t816_g(t34128_ar, t34127_ar)
                                    t34125_tryd = true
                                end
                            end
                            if !t34125_tryd; rethrow(); end
                        end
    return t34124_tryr
end))(l34091_hyps)
                    l34130_rdef = t1824_g((l34129_newargs, l34122_def))
                    t34131_tp = type_of(l34130_rdef)
                    t34132_ar = (t34080_a, t34131_tp)
                    l34133_ldef = mk_var(t34132_ar)
                    t34134_ar = mk_eq((l34133_ldef, l34130_rdef))
                    l34135_dth = t8298_g(t34134_ar)
                    l34140_eth = t463_g((t34136_a) -> begin
    @nospecialize t34136_a
                        return (t34137_a) -> begin
    @nospecialize t34137_a
                            t34138_ar = t5860_g(t34137_a, t34136_a)
                            t34139_ar = ((t5977_g))(t5839_g)
    return t6333_g(t34139_ar, t34138_ar)
end
end, l34129_newargs, l34135_dth)
                    l34144_targs = (((t339_g))((t34141_a) -> begin
    @nospecialize t34141_a
                        t34142_tp = mk_comb((l34067_eqv, t34141_a))
                        t34143_ar = (l34075_mk, t34142_tp)
    return mk_comb(t34143_ar)
end))(l34096_rvs)
                    l34145_th = INST(PCons((l34065_eqvx, l34071_rtm), NIL), t34057_a)
                    t34146_ar = REFL(l34065_eqvx)
                    t34147_ar = concl(l34145_th)
                    t34148_tp = ((t5818_g))(t34147_ar)
                    t34149_ar = (t34148_tp, l34068_xtm)
                    t34150_ar = (((t6937_g))(t34149_ar))(t34146_ar)
                    l34151_dme_th = EQ_MP(l34145_th, t34150_ar)
                    t34152_ar = t842_g(l34144_targs, l34103_evs)
                    l34153_ith = INST(t34152_ar, l34140_eth)
                    t34155_ar = (((t339_g))((t34154_a) -> begin
    @nospecialize t34154_a
    return INST(PCons((t34154_a, l34068_xtm), NIL), l34151_dme_th)
end))(l34096_rvs)
                    l34156_jth = (((t6379_g))(t34155_ar))(l34153_ith)
                    t34157_ar = concl(l34156_jth)
                    t34158_ar = rand(t34157_ar)
                    t34159_lv = dest_comb(t34158_ar)
                    l34160_apop = getfield((t34159_lv), 1)
                    l34161_uxtm = getfield((t34159_lv), 2)
                    l34162_extm = t1812_g(l34161_uxtm)
                    t34163_lv = ((t2149_g))(l34162_extm)
                    l34164_evs = getfield((t34163_lv), 1)
                    l34165_bod = getfield((t34163_lv), 2)
                    l34166_th1 = ASSUME(l34165_bod)
                    t34167_ifr = nothing
                    if (ml_eq(l34164_evs, NIL))
                        t34167_ifr = l34166_th1
                    else
                        t34168_lv = t6602_g(l34166_th1)
                        l34169_th2a = getfield((t34168_lv), 1)
                        l34170_th2b = getfield((t34168_lv), 2)
                        t34171_ar = (((t339_g))(REFL))(l34097_qvs)
                        t34172_ar = ((t6609_g))(l34170_th2b)
                        l34173_ethlist = ml_append_list(t34172_ar, t34171_ar)
                        t34179_ar = (((t339_g))((t34174_a) -> begin
    @nospecialize t34174_a
                            t34175_ar = ((t5817_g))(t34174_a)
                            t34176_ar = ((ml_curried(ml_eq, 2)))(t34175_ar)
                            t34177_ar = (((t301_g))(t34176_ar))(t5817_g)
                            t34178_ar = (((t301_g))(t34177_ar))(concl)
    return t684_g(t34178_ar, l34173_ethlist)
end))(l34091_hyps)
                        l34180_th2c = t476_g(t6508_g, t34179_ar)
                        l34181_th2d = (((t8160_g))(t34081_a))(l34180_th2c)
                        t34182_tryr = nothing
                        try
                            t34182_tryr = TRANS(l34181_th2d, l34169_th2a)
                        catch t34184_exn
                            if !(t34184_exn isa MLException); rethrow(); end
                            t34183_tryd = false
                            if !t34183_tryd
                                if ((t34184_exn) isa HolError)
                                    t34185_ar = (((t6508_g))(l34181_th2d))(l34169_th2a)
                                    t34182_tryr = (((t8160_g))(l34079_trans_th))(t34185_ar)
                                    t34183_tryd = true
                                end
                            end
                            if !t34183_tryd; rethrow(); end
                        end
                        l34186_th2e = t34182_tryr
                        t34167_ifr = t450_g(t7028_g, l34164_evs, l34186_th2e)
                    end
                    l34187_th2 = t34167_ifr
                    t34188_ar = concl(l34187_th2)
                    l34189_th3 = ASSUME(t34188_ar)
                    t34190_ar = (((t289_g))(t6794_g))(l34078_refl_th)
                    t34191_c = (((t339_g))(t34190_ar))(l34096_rvs)
                    t34192_ar = PCons(l34189_th3, t34191_c)
                    l34193_th4 = t476_g(t6508_g, t34192_ar)
                    t34194_ar = ASSUME(l34165_bod)
                    l34195_th5 = t450_g(t6974_g, l34164_evs, t34194_ar)
                    t34196_ar = t6670_g(l34195_th5)
                    l34197_th6 = (((t8160_g))(t34196_ar))(l34193_th4)
                    t34198_ar = t6670_g(l34197_th6)
                    t34199_ar = t6670_g(l34187_th2)
                    l34200_th7 = (((t6692_g))(t34199_ar))(t34198_ar)
                    t34201_ar = ABS(l34116_u, l34200_th7)
                    t34202_ar = (((t5853_g))(l34160_apop))(t34201_ar)
                    l34203_th8 = TRANS(l34156_jth, t34202_ar)
                    t34204_ifr = nothing
                    if (is_eq(l34092_con))
                        t34204_ifr = ((t10225_g))(l34056_SELECT_LEMMA)
                    else
                        t34204_ifr = ((t5977_g))(t13485_g)
                    end
                    l34205_fconv = t34204_ifr
                    t34206_ar = ((t5977_g))(l34205_fconv)
                    l34207_th9 = t6333_g(t34206_ar, l34203_th8)
                    t34208_tp = ((t6377_g))(l34207_th9)
    return (l34140_eth, t34208_tp)
end
end
end
end
end
# source quot.ml:129:899008
const t34209_g = let
    t34210_ar = ((t17434_g))(NIL)
    t34211_ar = ((t8871_g))(t13592_g)
    t34213_ar = ((t8739_g))((t34212_a) -> begin
    @nospecialize t34212_a
    return t11311_g(t282_g, PCons(t34212_a, NIL))
end)
    t34214_c = ((t6377_g))(t13483_g)
    t34215_ar = PCons(t34214_c, NIL)
    t34216_ar = (((t301_g))(t5990_g))(t5977_g)
    t34217_ar = t11311_g(t34216_ar, t34215_ar)
    t34218_c = ((t17434_g))(NIL)
    t34219_ar = PCons(t34218_c, PCons(t8567_g, NIL))
    t34220_ar = t5809_g("dest(mk((R:Repty->Repty->bool) x):Absty) = R x")
    t34221_ar = (((t9575_g))(t34220_ar))(t8981_g)
    t34222_ar = t5809_g("x:Repty")
    t34223_ar = ((t9222_g))(t34222_ar)
    t34227_ar = t9477_g((t34224_a) -> begin
    @nospecialize t34224_a
        t34225_c = ((t6377_g))(t34224_a)
        t34226_ar = PCons(t34225_c, NIL)
    return t11320_g(t34226_ar)
end)
    t34228_ar = ((t8574_g))(t34227_ar)
    t34229_ar = ((t17434_g))(NIL)
    t34230_ar = t11320_g(PCons(t13527_g, NIL))
    t34231_ar = ((t11330_g))(NIL)
    t34232_ar = (((t8548_g))(t34231_ar))(t34230_ar)
    t34233_c = (((t8548_g))(t34232_ar))(t34229_ar)
    t34234_ar = PCons(t34233_c, PCons(t8567_g, NIL))
    t34235_ar = t5809_g("(a /\\ b /\\ c) /\\ (b ==> a ==> d)\n                       ==> a /\\ b /\\ c /\\ d")
    t34236_ar = ((t14044_g))(t34235_ar)
    t34237_ar = t9360_g(t34236_ar)
    t34238_c = ((t17434_g))(NIL)
    t34239_ar = PCons(t34238_c, PCons(t8567_g, NIL))
    t34240_ar = t5809_g("!x y. (mk((R:Repty->Repty->bool) x):Absty = mk(R y)) <=> (R x = R y)")
    t34241_ar = (((t9575_g))(t34240_ar))(t8694_g)
    t34242_ar = (((t8548_g))(t9550_g))(t34241_ar)
    t34243_ar = (((t8549_g))(t34242_ar))(t34239_ar)
    t34244_ar = (((t8548_g))(t34243_ar))(t34237_ar)
    t34245_ar = (((t8548_g))(t34244_ar))(t9267_g)
    t34246_ar = (((t8549_g))(t34245_ar))(t34234_ar)
    t34247_ar = (((t8548_g))(t34246_ar))(t34228_ar)
    t34248_ar = (((t8548_g))(t34247_ar))(t34223_ar)
    t34249_ar = (((t8548_g))(t34248_ar))(t34221_ar)
    t34250_ar = (((t8549_g))(t34249_ar))(t34219_ar)
    t34251_ar = (((t8548_g))(t34250_ar))(t34217_ar)
    t34252_ar = (((t8548_g))(t34251_ar))(t34213_ar)
    t34253_ar = (((t8548_g))(t34252_ar))(t34211_ar)
    t34254_tp = (((t8548_g))(t34253_ar))(t34210_ar)
    t34255_tp = t5809_g("(!x:Repty. R x x) /\\\n     (!x y. R x y <=> R y x) /\\\n     (!x y z. R x y /\\ R y z ==> R x z) /\\\n     (!a. mk(dest a) = a) /\\\n     (!r. (?x. r = R x) <=> (dest(mk r) = r))\n     ==> (!x y. R x y <=> (mk(R x) = mk(R y))) /\\\n         (!P. (!x. P(mk(R x))) <=> (!x. P x)) /\\\n         (!P. (?x. P(mk(R x))) <=> (?x. P x)) /\\\n         (!x:Absty. mk(R((@)(dest x))) = x)")
    t34256_ar = (t34255_tp, t34254_tp)
    l34257_pth = t9927_g(t34256_ar)
    (t34258_a) -> begin
    @nospecialize t34258_a
        return (t34259_a) -> begin
    @nospecialize t34259_a
            l34260_refl_th = getfield((t34259_a), 1)
            l34261_sym_th = getfield((t34259_a), 2)
            l34262_trans_th = getfield((t34259_a), 3)
            t34263_ar = ml_fst(t34258_a)
            l34264_tybij1 = t6921_g(t34263_ar)
            t34265_ar = ml_snd(t34258_a)
            l34266_tybij2 = t6921_g(t34265_ar)
            l34267_cth = t476_g(t6508_g, PCons(l34260_refl_th, PCons(l34261_sym_th, PCons(l34262_trans_th, PCons(l34264_tybij1, PCons(l34266_tybij2, NIL))))))
            l34268_ith = (((t8160_g))(l34257_pth))(l34267_cth)
    return (t34269_a) -> begin
    @nospecialize t34269_a
    return t11270_g(PCons(l34268_ith, t34269_a))
end
end
end
end
# source quot.ml:164:900477
