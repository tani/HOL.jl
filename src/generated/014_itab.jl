# Generated from HOL Light source `itab.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source itab.ml:16:289175
function t10049_g(t10050_a, t10051_a)
    Base.Experimental.@force_compile
    @nospecialize t10050_a
    @nospecialize t10051_a
    return (t10052_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10052_a
        l10053_asl = getfield((t10052_a), 1)
        l10054_w = getfield((t10052_a), 2)
        t10055_ar = concl(t10051_a)
        l10056_insts = ((((t7784_g))(t10050_a))(t10055_ar))(l10054_w)
        l10057_th_ = (((t7437_g))(l10056_insts))(t10051_a)
        t10060_tp = (t10058_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10058_a
            return (t10059_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10059_a
                if ((t10059_a) isa PNil)
                else
                    throw(Match_failure("itab.ml", 21, 16))
                end
    return (((t7437_g))(t10058_a))(l10057_th_)
end
end
    return ((NIL, l10056_insts), NIL, t10060_tp)
end
end
function t10049_g(t10061_a)
    Base.Experimental.@force_compile
    @nospecialize t10061_a
    return (t10062_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10062_a
        return t10049_g(t10061_a, t10062_a)
end
end
# source itab.ml:27:289558
function t10063_g(t10064_a)
    Base.Experimental.@force_compile
    @nospecialize t10064_a
    l10065_asl = getfield((t10064_a), 1)
    l10066_w = getfield((t10064_a), 2)
    t10067_lv = dest_eq(l10066_w)
    l10068_w_lhs = getfield((t10067_lv), 1)
    l10069_w_rhs = getfield((t10067_lv), 2)
    t10070_ifr = nothing
    if (is_var(l10069_w_rhs))
        t10071_ifr = nothing
        if (vfree_in(l10069_w_rhs, l10068_w_lhs))
            t10072_ar = ((t4041_g))(l10066_w)
            t10073_ar = ml_string_concat(t10072_ar, "`")
            t10074_ar = ml_string_concat("UNIFY_REFL_TAC: failed: `", t10073_ar)
            t10071_ifr = ml_failwith(t10074_ar)
        else
            t10075_ar = REFL(l10068_w_lhs)
            t10071_ifr = ((((t10049_g))(PCons(l10069_w_rhs, NIL)))(t10075_ar))((l10065_asl, l10066_w))
        end
        t10070_ifr = t10071_ifr
    else
        t10076_lv = ((t1829_g))(l10069_w_rhs)
        l10077_constr = getfield((t10076_lv), 1)
        l10078_rargs = getfield((t10076_lv), 2)
        t10079_ar = is_var(l10077_constr)
        t10080_ifr = nothing
        if (ml_not(t10079_ar))
            t10080_ifr = ml_failwith("UNIFY_REFL_TAC: not variable")
        else
            t10081_ifr = nothing
            if (vfree_in(l10077_constr, l10068_w_lhs))
                t10082_ar = ((t4041_g))(l10066_w)
                t10083_ar = ml_string_concat(t10082_ar, "`")
                t10084_ar = ml_string_concat("UNIFY_REFL_TAC: failed: `", t10083_ar)
                t10081_ifr = ml_failwith(t10084_ar)
            else
                t10085_ar = (((t339_g))(type_of))(l10078_rargs)
                t10086_ar = t1742_g(PCons(l10066_w, NIL), t10085_ar)
                l10092_rargs_vars = t384_g((t10087_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10087_a
                    return (t10088_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10088_a
                        t10089_ifr = nothing
                        if (is_var(t10087_a))
                            t10089_ifr = t10087_a
                        else
                            t10090_fa = ((t4041_g))(t10087_a)
                            t10091_d = ml_printf_printf_tokens(((:lit, "UNIFY_REFL_TAC: warning: this isn't var: "), (:str, 0, -1), (:char, UInt8(10))), (t10090_fa,))
                            t10089_ifr = t10088_a
                        end
    return t10089_ifr
end
end, l10078_rargs, t10086_ar)
                l10093_f = t1824_g((l10092_rargs_vars, l10068_w_lhs))
                t10094_tp = t1818_g((l10093_f, l10078_rargs))
                t10095_ar = (l10068_w_lhs, t10094_tp)
                l10096_the_goal = mk_eq(t10095_ar)
                t10097_ar = ((t6262_g))(t5839_g)
                t10098_ar = ((t5977_g))(t10097_ar)
                t10099_ar = ((t8871_g))(t10098_ar)
                t10100_tp = (((t8548_g))(t10099_ar))(t8893_g)
                t10101_ar = (l10096_the_goal, t10100_tp)
                l10102_th = t9927_g(t10101_ar)
                t10081_ifr = ((((t10049_g))(PCons(l10077_constr, NIL)))(l10102_th))((l10065_asl, l10066_w))
            end
            t10080_ifr = t10081_ifr
        end
        t10070_ifr = t10080_ifr
    end
    return t10070_ifr
end
# source itab.ml:66:291516
const t10103_g = let
    l10110_CONJUNCTS_THEN_ = (t10104_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10104_a
        return (t10105_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10105_a
            t10106_ar = ((t6576_g))(t10105_a)
            t10107_ar = ((t10104_a))(t10106_ar)
            t10108_ar = ((t6550_g))(t10105_a)
            t10109_ar = ((t10104_a))(t10108_ar)
    return (((t8548_g))(t10109_ar))(t10107_ar)
end
end
    l10115_IMPLICATE = (t10111_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10111_a
        t10112_ar = t2161_g(t10111_a)
        l10113_th1 = t5860_g(t7166_g, t10112_ar)
        t10114_ar = ((t5977_g))(t5839_g)
    return t6333_g(t10114_ar, l10113_th1)
end
    l10116_RIGHT_REVERSIBLE_TAC = ((t8585_g))(PCons(t9267_g, PCons(t9225_g, PCons(t9020_g, PCons(t9062_g, NIL)))))
    l10134_LEFT_REVERSIBLE_TAC = (t10117_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10117_a
        return (t10118_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10118_a
            t10119_ar = ((t275_g))(t6508_g)
            t10120_ar = ((l10110_CONJUNCTS_THEN_))(t9046_g)
            t10121_ar = (((t301_g))(t10120_ar))(t10119_ar)
            t10122_c = (((t301_g))(t10121_ar))(t6735_g)
            t10123_c = PCons(t10122_c, NIL)
            t10128_c = PCons((t10124_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10124_a
                t10125_ar = concl(t10124_a)
                t10126_ar = ((l10115_IMPLICATE))(t10125_ar)
                t10127_ar = EQ_MP(t10126_ar, t10124_a)
    return ((t8694_g))(t10127_ar)
end, t10123_c)
            t10129_c = PCons(t9249_g, t10128_c)
            t10130_c = PCons(t9309_g, t10129_c)
            t10131_c = ((l10110_CONJUNCTS_THEN_))(t8694_g)
            t10132_ar = PCons(t10131_c, t10130_c)
    return t695_g((t10133_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10133_a
    return (((t10133_a))(t10117_a))(t10118_a)
end, t10132_ar)
end
end
    t10135_cell = MLRef(nothing)
    t10135_cell[] = (t10136_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10136_a
        return (t10137_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10137_a
            return (t10138_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10138_a
                return (t10139_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10139_a
                    t10140_ifr = nothing
                    if (ml_le(t10138_a, 0))
                        t10140_ifr = ml_failwith("ITAUT_TAC: Too deep")
                    else
                        t10151_ar = ((t8739_g))((t10141_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10141_a
                            t10142_ar = ml_isub(t10138_a, 1)
                            t10143_ar = ((((t10135_cell[]))(t10136_a))(t10137_a))(t10142_ar)
                            t10146_ar = concl(t10141_a)
                            t10147_ar = ((t2143_g))(t10146_ar)
                            t10148_ar = ml_fst(t10147_ar)
                            t10149_ar = (((t9575_g))(t10148_ar))((t10144_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10144_a
                                t10145_ar = (((t6613_g))(t10141_a))(t10144_a)
    return ((t8694_g))(t10145_ar)
end)
                            t10150_ar = (((t8548_g))(t10149_ar))(t10143_ar)
    return (((t8548_g))(t10150_ar))(t8566_g)
end)
                        t10162_ar = ((((t10135_cell[]))(t10136_a))(t10137_a))(t10138_a)
                        t10163_ar = (((t8548_g))(t9295_g))(t10162_ar)
                        t10164_ar = (((t8548_g))(t10163_ar))(t8566_g)
                        t10165_ar = ((((t10135_cell[]))(t10136_a))(t10137_a))(t10138_a)
                        t10166_ar = (((t8548_g))(t9281_g))(t10165_ar)
                        t10167_ar = (((t8548_g))(t10166_ar))(t8566_g)
                        t10180_ar = t9571_g((t10168_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10168_a
                            t10169_ar = concl(t10168_a)
                            t10170_ar = ((t2145_g))(t10169_ar)
                            t10171_ar = ml_fst(t10170_ar)
                            t10172_ar = type_of(t10171_ar)
                            l10173_v = ((t10136_a))(t10172_ar)
                            t10174_ar = ml_isub(t10138_a, 2)
                            t10175_ar = ((((t10135_cell[]))(t10136_a))(PCons(l10173_v, t10137_a)))(t10174_ar)
                            t10176_ar = (((t9665_g))(l10173_v))(t10168_a)
                            t10177_ar = (((t8548_g))(t10176_ar))(t10175_ar)
                            t10178_ar = (((t8548_g))(t10177_ar))(t8566_g)
                            t10179_ar = ((t8694_g))(t10168_a)
    return (((t8548_g))(t10179_ar))(t10178_ar)
end)
                        t10181_ar = ((((t10135_cell[]))(t10136_a))(t10137_a))(t10138_a)
                        t10182_ar = t8572_g(t10181_ar)
                        t10183_ar = t9571_g(l10134_LEFT_REVERSIBLE_TAC)
                        t10184_ar = (((t8548_g))(t10183_ar))(t10182_ar)
                        t10185_ar = ((((t10135_cell[]))(t10136_a))(t10137_a))(t10138_a)
                        t10186_ar = t8572_g(t10185_ar)
                        t10187_ar = (((t8548_g))(l10116_RIGHT_REVERSIBLE_TAC))(t10186_ar)
                        t10188_ar = ((t8739_g))(t9328_g)
                        t10189_ar = ((t8859_g))(t6480_g)
                        t10190_ar = ((t10049_g))(t10137_a)
                        t10191_ar = ((t8739_g))(t10190_ar)
                        t10192_ar = (((t8551_g))(t10191_ar))(t10189_ar)
                        t10193_ar = (((t8551_g))(t10192_ar))(t10188_ar)
                        t10194_ar = (((t8551_g))(t10193_ar))(t10187_ar)
                        t10195_ar = (((t8551_g))(t10194_ar))(t10184_ar)
                        t10196_ar = (((t8551_g))(t10195_ar))(t10180_ar)
                        t10197_ar = (((t8551_g))(t10196_ar))(t10167_ar)
                        t10198_ar = (((t8551_g))(t10197_ar))(t10164_ar)
                        t10199_ar = (((t8551_g))(t10198_ar))((t10152_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10152_a
                            t10153_ar = ml_snd(t10152_a)
                            t10154_ar = ((t2148_g))(t10153_ar)
                            t10155_ar = ml_fst(t10154_ar)
                            t10156_ar = type_of(t10155_ar)
                            l10157_v = ((t10136_a))(t10156_ar)
                            t10158_ar = ml_isub(t10138_a, 2)
                            t10159_ar = ((((t10135_cell[]))(t10136_a))(PCons(l10157_v, t10137_a)))(t10158_ar)
                            t10160_ar = ((t9628_g))(l10157_v)
                            t10161_ar = (((t8548_g))(t10160_ar))(t10159_ar)
    return ((((t8548_g))(t10161_ar))(t8566_g))(t10152_a)
end)
                        t10140_ifr = t8551_g(t10199_ar, t10151_ar, t10139_a)
                    end
    return t10140_ifr
end
end
end
end
    t10200_cell = MLRef(nothing)
    t10200_cell[] = (t10201_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10201_a
        return (t10202_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10202_a
            return (t10203_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10203_a
                t10204_ar = ml_string_of_int(t10202_a)
                t10205_ar = ml_string_concat("Searching with limit ", t10204_ar)
                t10206_disc = t1016_g(t10205_ar)
                t10207_ar = ml_iadd(t10202_a, 1)
                t10208_ar = (((t10200_cell[]))(t10201_a))(t10207_ar)
                t10209_ar = ((((t10135_cell[]))(t10201_a))(NIL))(t10202_a)
                t10210_ar = (((t8548_g))(t10209_ar))(t8566_g)
    return t8551_g(t10210_ar, t10208_ar, t10203_a)
end
end
end
    (t10211_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10211_a
        l10212_next = ml_ref(-1)
        l10219_gv = (t10213_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t10213_a
            t10214_ar = ml_deref(l10212_next)
            t10215_ifr = nothing
            if (ml_ge(t10214_ar, 0))
                t10215_ifr = ml_deref(l10212_next)
            else
                t10215_ifr = t1760_g(t10211_a)
            end
            l10216_n = t10215_ifr
            t10217_ar = ml_iadd(l10216_n, 1)
            t10218_disc = ml_assign!(l10212_next, t10217_ar)
    return t1683_g((l10216_n, t10213_a))
end
        t10220_lv = ((((t10200_cell[]))(l10219_gv))(0))(t10211_a)
        l10221_gls = getfield((t10220_lv), 2)
        l10222_just = getfield((t10220_lv), 3)
    return (t8330_g, l10221_gls, l10222_just)
end
end
# source itab.ml:119:294278
function t10223_g(t10224_a)
    Base.Experimental.@force_compile
    @nospecialize t10224_a
    return t9927_g((t10224_a, t10103_g))
end
# source itab.ml:121:294335
