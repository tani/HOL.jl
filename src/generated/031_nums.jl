# Generated from HOL Light source `nums.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source nums.ml:16:1152978
const t42899_evalres = let
    t42900_d = new_type(("ind", 0))
    nothing
end
# source nums.ml:22:1153241
const t42901_g = let
    t42902_ar = t5809_g("ONE_ONE(f:A->B) = !x1 x2. (f x1 = f x2) ==> (x1 = x2)")
    ((t41122_g))(t42902_ar)
end
# source nums.ml:25:1153331
const t42903_g = let
    t42904_ar = t5809_g("ONTO(f:A->B) = !y. ?x. y = f x")
    ((t41122_g))(t42904_ar)
end
# source nums.ml:28:1153395
const t42905_g = let
    t42906_ar = t5809_g("?f:ind->ind. ONE_ONE f /\\ ~(ONTO f)")
    new_axiom(t42906_ar)
end
# source nums.ml:35:1153707
const t42907_g = let
    t42908_ar = t17435_g(NIL)
    t42909_ar = t11320_g(PCons(t42901_g, PCons(t42903_g, NIL)))
    t42910_ar = ((t8710_g))(t9046_g)
    t42911_ar = t5809_g("f:ind->ind")
    t42912_ar = ((t9224_g))(t42911_ar)
    t42913_ar = t5809_g("f:ind->ind")
    t42914_ar = (((t9223_g))(t42913_ar))(t42905_g)
    t42915_ar = (((t8548_g))(t42914_ar))(t42912_ar)
    t42916_ar = (((t8548_g))(t42915_ar))(t42910_ar)
    t42917_ar = (((t8548_g))(t42916_ar))(t42909_ar)
    t42918_tp = (((t8548_g))(t42917_ar))(t42908_ar)
    t42919_tp = t5809_g("?(f:ind->ind) z. (!x1 x2. (f x1 = f x2) = (x1 = x2)) /\\ (!x. ~(f x = z))")
    t42920_ar = (t42919_tp, t42918_tp)
    t9927_g(t42920_ar)
end
# source nums.ml:40:1153960
const t42921_g = let
    t42922_ar = t5809_g("IND_SUC = @f:ind->ind. ?z. (!x1 x2. (f x1 = f x2) = (x1 = x2)) /\\\n                                (!x. ~(f x = z))")
    l42923_th1 = ((t41122_g))(t42922_ar)
    t42924_ar = ((t13576_g))(t42907_g)
    t42925_c = ((t6377_g))(l42923_th1)
    t42926_ar = PCons(t42925_c, NIL)
    l42927_th2 = (((t11270_g))(t42926_ar))(t42924_ar)
    t42928_ar = t5809_g("IND_0 = @z:ind. (!x1 x2. IND_SUC x1 = IND_SUC x2 <=> x1 = x2) /\\\n                    (!x. ~(IND_SUC x = z))")
    l42929_th3 = ((t41122_g))(t42928_ar)
    t42930_ar = ((t13576_g))(l42927_th2)
    t42931_c = ((t6377_g))(l42929_th3)
    t42932_ar = PCons(t42931_c, NIL)
    (((t11270_g))(t42932_ar))(t42930_ar)
end
# source nums.ml:50:1154387
const t42933_initres = let
    t42934_lv = t6602_g(t42921_g)
    l42935_IND_SUC_INJ = getfield((t42934_lv), 1)
    l42936_IND_SUC_0 = getfield((t42934_lv), 2)
    (l42935_IND_SUC_INJ, l42936_IND_SUC_0)
end
const t42937_g = getfield(t42933_initres, 1)
const t42938_g = getfield(t42933_initres, 2)
# source nums.ml:56:1154682
const t42939_initres = let
    t42940_ar = t5809_g("NUM_REP IND_0 /\\\n    (!i. NUM_REP i ==> NUM_REP (IND_SUC i))")
    t42941_lv = ((t13173_g))(t42940_ar)
    l42942_NUM_REP_RULES = getfield((t42941_lv), 1)
    l42943_NUM_REP_INDUCT = getfield((t42941_lv), 2)
    l42944_NUM_REP_CASES = getfield((t42941_lv), 3)
    (l42942_NUM_REP_RULES, l42943_NUM_REP_INDUCT, l42944_NUM_REP_CASES)
end
const t42945_g = getfield(t42939_initres, 1)
const t42946_g = getfield(t42939_initres, 2)
const t42947_g = getfield(t42939_initres, 3)
# source nums.ml:61:1154827
const t42948_g = let
    t42949_ar = ((t6550_g))(t42945_g)
    new_basic_type_definition("num", ("mk_num", "dest_num"), t42949_ar)
end
# source nums.ml:65:1154932
const t42950_g = let
    t42951_ar = t5809_g("_0 = mk_num IND_0")
    ((t41122_g))(t42951_ar)
end
# source nums.ml:68:1154986
const t42952_g = let
    t42953_ar = t5809_g("SUC n = mk_num(IND_SUC(dest_num n))")
    ((t41122_g))(t42953_ar)
end
# source nums.ml:75:1155298
const t42954_g = let
    t42955_c = ml_snd(t42948_g)
    t42956_c = PCons(t42955_c, PCons(t42938_g, NIL))
    t42957_c = ml_fst(t42948_g)
    t42958_c = PCons(t42957_c, t42956_c)
    t42959_ar = PCons(t42945_g, t42958_c)
    t42960_ar = t17435_g(t42959_ar)
    t42961_ar = t11320_g(PCons(t42952_g, PCons(t42950_g, NIL)))
    t42962_tp = (((t8548_g))(t42961_ar))(t42960_ar)
    t42963_tp = t5809_g("!n. ~(SUC n = _0)")
    t42964_ar = (t42963_tp, t42962_tp)
    t9927_g(t42964_ar)
end
# source nums.ml:80:1155451
const t42965_g = let
    t42966_c = ml_fst(t42948_g)
    t42967_ar = PCons(t42966_c, NIL)
    t42968_ar = t11320_g(t42967_ar)
    t42969_ar = t5809_g("mk_num")
    t42970_ar = t5853_g(t42969_ar)
    t42971_ar = (((t301_g))(t9046_g))(t42970_ar)
    t42972_ar = t9477_g(t42971_ar)
    t42973_ar = ((t11330_g))(PCons(t42937_g, NIL))
    t42974_c = ml_snd(t42948_g)
    t42975_c = PCons(t42974_c, NIL)
    t42976_c = ml_fst(t42948_g)
    t42977_ar = PCons(t42976_c, t42975_c)
    t42978_ar = t11320_g(t42977_ar)
    t42979_ar = ((t6576_g))(t42945_g)
    t42980_ar = t9360_g(t42979_ar)
    t42981_c = (((t8548_g))(t9225_g))(t42980_ar)
    t42982_ar = PCons(t42981_c, PCons(t8567_g, NIL))
    t42983_ar = t5809_g("!p. NUM_REP (IND_SUC (dest_num p))")
    t42984_ar = (((t9575_g))(t42983_ar))(t9046_g)
    t42985_ar = t5809_g("dest_num")
    t42986_ar = t5853_g(t42985_ar)
    t42987_ar = (((t301_g))(t9046_g))(t42986_ar)
    t42988_ar = ((t8710_g))(t42987_ar)
    t42989_ar = ((t11330_g))(NIL)
    t42990_ar = t11320_g(PCons(t42952_g, NIL))
    t42991_ar = ((t8574_g))(t9225_g)
    t42992_ar = (((t8548_g))(t42991_ar))(t42990_ar)
    t42993_ar = (((t8548_g))(t42992_ar))(t9062_g)
    t42994_ar = (((t8548_g))(t42993_ar))(t9020_g)
    t42995_ar = (((t8548_g))(t42994_ar))(t42989_ar)
    t42996_ar = (((t8548_g))(t42995_ar))(t42988_ar)
    t42997_ar = (((t8548_g))(t42996_ar))(t42984_ar)
    t42998_ar = (((t8549_g))(t42997_ar))(t42982_ar)
    t42999_ar = (((t8548_g))(t42998_ar))(t42978_ar)
    t43000_ar = (((t8548_g))(t42999_ar))(t9020_g)
    t43001_ar = (((t8548_g))(t43000_ar))(t42973_ar)
    t43002_ar = (((t8548_g))(t43001_ar))(t42972_ar)
    t43003_tp = (((t8548_g))(t43002_ar))(t42968_ar)
    t43004_tp = t5809_g("!m n. SUC m = SUC n <=> m = n")
    t43005_ar = (t43004_tp, t43003_tp)
    t9927_g(t43005_ar)
end
# source nums.ml:96:1156207
const t43006_g = let
    t43007_c = ml_snd(t42948_g)
    t43008_c = PCons(t43007_c, NIL)
    t43009_c = ml_fst(t42948_g)
    t43010_ar = PCons(t43009_c, t43008_c)
    t43011_ar = t11320_g(t43010_ar)
    t43012_ar = t5809_g("dest_num n")
    t43013_ar = ((t6794_g))(t43012_ar)
    t43014_ar = (((t301_g))(t9046_g))(t43013_ar)
    t43015_ar = t9477_g(t43014_ar)
    t43016_c = (((t8548_g))(t43015_ar))(t43011_ar)
    t43017_c = PCons(t43016_c, NIL)
    t43018_ar = ((t8739_g))(t9342_g)
    t43019_ar = ((t8739_g))(t9360_g)
    t43020_c = (((t8548_g))(t43019_ar))(t43018_ar)
    t43021_c = PCons(t43020_c, NIL)
    t43022_ar = ((t8739_g))(t9342_g)
    t43023_ar = ml_snd(t42948_g)
    t43024_c = ((t6377_g))(t43023_ar)
    t43025_ar = PCons(t43024_c, NIL)
    t43026_ar = t11320_g(t43025_ar)
    t43027_ar = ((t8871_g))(t6323_g)
    t43028_ar = ((t8574_g))(t8963_g)
    t43029_ar = t11320_g(PCons(t42952_g, NIL))
    t43030_ar = (((t8548_g))(t43029_ar))(t43028_ar)
    t43031_ar = (((t8548_g))(t43030_ar))(t43027_ar)
    t43032_ar = (((t8548_g))(t43031_ar))(t43026_ar)
    t43033_c = (((t8548_g))(t43032_ar))(t43022_ar)
    t43034_ar = PCons(t43033_c, t43021_c)
    t43035_ar = t5809_g("mk_num(IND_SUC i) = SUC(mk_num i)")
    t43036_ar = (((t9575_g))(t43035_ar))(t8981_g)
    t43037_c = (((t8549_g))(t43036_ar))(t43034_ar)
    t43038_c = PCons(t43037_c, NIL)
    t43039_ar = ((t11330_g))(NIL)
    t43040_ar = ((t6576_g))(t42945_g)
    t43041_ar = t9360_g(t43040_ar)
    t43042_c = (((t8548_g))(t43041_ar))(t43039_ar)
    t43043_ar = PCons(t43042_c, t43038_c)
    t43044_ar = ((t8574_g))(t9550_g)
    t43045_c = (((t8549_g))(t43044_ar))(t43043_ar)
    t43046_ar = PCons(t43045_c, t43017_c)
    t43047_ar = (((t431_g))(2))(t5817_g)
    t43049_ar = (((t289_g))(t9575_g))((t43048_a) -> begin
    @nospecialize t43048_a
    return t11320_g(PCons(t43048_a, NIL))
end)
    t43050_ar = (((t301_g))(t43049_ar))(t43047_ar)
    t43051_ar = (((t301_g))(t43050_ar))(ml_snd)
    t43052_ar = ((t296_g))(t43051_ar)
    t43053_c = ((t6377_g))(t42950_g)
    t43054_ar = PCons(t43053_c, PCons(t42945_g, NIL))
    t43055_ar = ((t11330_g))(t43054_ar)
    t43056_ar = t5809_g("\\i. NUM_REP i /\\ P(mk_num i):bool")
    t43057_ar = (((t6794_g))(t43056_ar))(t42946_g)
    t43058_ar = ((t9046_g))(t43057_ar)
    t43059_ar = ((t8574_g))(t9550_g)
    t43060_ar = (((t8548_g))(t43059_ar))(t43058_ar)
    t43061_ar = (((t8548_g))(t43060_ar))(t43055_ar)
    t43062_ar = (((t8548_g))(t43061_ar))(t43052_ar)
    t43063_tp = (((t8549_g))(t43062_ar))(t43046_ar)
    t43064_tp = t5809_g("!P. P(_0) /\\ (!n. P(n) ==> P(SUC n)) ==> !n. P n")
    t43065_ar = (t43064_tp, t43063_tp)
    t9927_g(t43065_ar)
end
# source nums.ml:116:1157252
const t43066_g = let
    t43067_ar = ((t11330_g))(NIL)
    t43068_ar = ((t8574_g))(t9550_g)
    t43069_ar = ((t11330_g))(NIL)
    t43070_ar = t9360_g(t43006_g)
    t43071_ar = t11326_g(PCons(t13527_g, NIL))
    t43072_ar = ((t8574_g))(t9550_g)
    t43073_ar = (((t8548_g))(t43072_ar))(t43071_ar)
    t43074_ar = (((t8548_g))(t43073_ar))(t43070_ar)
    t43075_ar = (((t8548_g))(t43074_ar))(t43069_ar)
    t43076_ar = (((t8548_g))(t43075_ar))(t43068_ar)
    t43077_c = (((t8548_g))(t43076_ar))(t43067_ar)
    t43078_c = PCons(t43077_c, NIL)
    t43082_ar = ((t8739_g))((t43079_a) -> begin
    @nospecialize t43079_a
        t43080_c = ((t6377_g))(t43079_a)
        t43081_ar = PCons(t43080_c, NIL)
    return t11311_g(t282_g, t43081_ar)
end)
    t43083_ar = (((t301_g))(t9360_g))(t6576_g)
    t43084_ar = ((t8739_g))(t43083_ar)
    t43085_ar = ((t11330_g))(NIL)
    t43086_ar = t5809_g("fn:num->A")
    t43087_ar = ((t9224_g))(t43086_ar)
    t43088_ar = (((t301_g))(t8694_g))(t6377_g)
    t43089_ar = t5809_g("fn:num->A")
    t43090_ar = (((t9480_g))(t43089_ar))(t43088_ar)
    t43091_ar = t9477_g(t43090_ar)
    t43092_ar = t11320_g(PCons(t14149_g, NIL))
    t43093_ar = (((t8548_g))(t43092_ar))(t43091_ar)
    t43094_ar = (((t8548_g))(t43093_ar))(t43087_ar)
    t43095_ar = (((t8548_g))(t43094_ar))(t43085_ar)
    t43096_ar = (((t8548_g))(t43095_ar))(t9225_g)
    t43097_ar = (((t8548_g))(t43096_ar))(t43084_ar)
    t43098_ar = (((t8548_g))(t43097_ar))(t43082_ar)
    t43099_c = (((t8548_g))(t43098_ar))(t8893_g)
    t43100_c = PCons(t43099_c, NIL)
    t43101_ar = ((t11330_g))(NIL)
    t43102_ar = ((t8739_g))(t9360_g)
    t43103_ar = (((t8548_g))(t8969_g))(t8963_g)
    t43104_c = (((t8548_g))(t43103_ar))(t43102_ar)
    t43105_c = PCons(t43104_c, NIL)
    t43106_c = t5809_g("y:A")
    t43107_c = PCons(t43106_c, NIL)
    t43108_c = t5809_g("(f:A->num->A) y n")
    t43109_ar = PCons(t43108_c, t43107_c)
    t43110_c = t8592_g(t9224_g, t43109_ar)
    t43111_ar = PCons(t43110_c, t43105_c)
    t43112_ar = ((t11330_g))(NIL)
    t43113_ar = ((t8574_g))(t9550_g)
    t43114_ar = t5809_g("y:A")
    t43115_ar = ((t9223_g))(t43114_ar)
    t43116_ar = (((t9434_g))(t43115_ar))(t8694_g)
    t43117_ar = t9477_g(t43116_ar)
    t43118_ar = t11320_g(PCons(t11578_g, NIL))
    t43119_ar = t5809_g("?!y. PRG (n:num) (y:A)")
    t43120_ar = ((t9082_g))(t43119_ar)
    t43121_ar = t11320_g(PCons(t11605_g, NIL))
    t43122_c = ((t6377_g))(t42954_g)
    t43123_ar = PCons(t43122_c, PCons(t42954_g, PCons(t42965_g, PCons(t11590_g, NIL))))
    t43124_ar = t11320_g(t43123_ar)
    t43128_ar = ((t8739_g))((t43125_a) -> begin
    @nospecialize t43125_a
        t43126_c = ((t6377_g))(t43125_a)
        t43127_ar = PCons(t43126_c, NIL)
    return t11311_g(t6052_g, t43127_ar)
end)
    t43129_ar = ((t8574_g))(t9550_g)
    t43130_ar = t9360_g(t43006_g)
    t43131_ar = (((t8548_g))(t43130_ar))(t43129_ar)
    t43132_ar = (((t8548_g))(t43131_ar))(t43128_ar)
    t43133_ar = (((t8548_g))(t43132_ar))(t43124_ar)
    t43134_ar = (((t8548_g))(t43133_ar))(t43121_ar)
    t43135_ar = (((t8548_g))(t43134_ar))(t43120_ar)
    t43136_ar = (((t8548_g))(t43135_ar))(t43118_ar)
    t43137_ar = (((t8548_g))(t43136_ar))(t43117_ar)
    t43138_ar = (((t8548_g))(t43137_ar))(t43113_ar)
    t43139_ar = (((t8548_g))(t43138_ar))(t43112_ar)
    t43140_ar = (((t8549_g))(t43139_ar))(t43111_ar)
    t43141_c = (((t8548_g))(t43140_ar))(t43101_ar)
    t43142_ar = PCons(t43141_c, t43100_c)
    t43143_ar = t5809_g("!n:num. ?!y:A. PRG n y")
    t43144_ar = (((t9575_g))(t43143_ar))(t9046_g)
    t43145_ar = (((t301_g))(t8694_g))(t6377_g)
    t43146_ar = (((t9434_g))(t8694_g))(t43145_ar)
    t43147_ar = t9477_g(t43146_ar)
    t43148_ar = (((t9434_g))(t8694_g))(t9046_g)
    t43149_ar = ((t9489_g))(t43148_ar)
    t43150_ar = t9477_g(t43149_ar)
    t43151_ar = t5809_g("PRG _0 e /\\ (!b:A n:num. PRG n b ==> PRG (SUC n) (f b n))")
    t43152_ar = t301_g(t9046_g, t13172_g, t43151_ar)
    t43153_ar = (((t8548_g))(t43152_ar))(t43150_ar)
    t43154_ar = (((t8548_g))(t43153_ar))(t43147_ar)
    t43155_ar = (((t8548_g))(t43154_ar))(t43144_ar)
    t43156_c = (((t8549_g))(t43155_ar))(t43142_ar)
    t43157_ar = PCons(t43156_c, t43078_c)
    t43158_ar = t11326_g(PCons(t11578_g, NIL))
    t43159_ar = ((t8574_g))(t9225_g)
    t43160_ar = (((t8548_g))(t43159_ar))(t43158_ar)
    t43161_ar = (((t8548_g))(t43160_ar))(t9267_g)
    t43162_tp = (((t8549_g))(t43161_ar))(t43157_ar)
    t43163_tp = t5809_g("!(e:A) f. ?!fn. (fn _0 = e) /\\\n                   (!n. fn (SUC n) = f (fn n) n)")
    t43164_ar = (t43163_tp, t43162_tp)
    t9927_g(t43164_ar)
end
# source nums.ml:149:1159071
const t43165_g = let
    t43166_ar = concl(t42950_g)
    t43167_ar = ((t5817_g))(t43166_ar)
    l43168_num_ty = type_of(t43167_ar)
    l43169_funn_ty = mk_fun_ty(l43168_num_ty, l43168_num_ty)
    l43170_numeral_tm = mk_var(("NUMERAL", l43169_funn_ty))
    l43171_n_tm = mk_var(("n", l43168_num_ty))
    t43172_tp = mk_comb((l43170_numeral_tm, l43171_n_tm))
    t43173_ar = (t43172_tp, l43171_n_tm)
    t43174_ar = mk_eq(t43173_ar)
    ((t41122_g))(t43174_ar)
end
# source nums.ml:156:1159318
const t43175_initres = let
    t43176_tp = t11320_g(PCons(t43165_g, NIL))
    t43177_tp = t5809_g("_0 = 0")
    t43178_ar = (t43177_tp, t43176_tp)
    l43179_th = t9927_g(t43178_ar)
    t43180_ar = t11261_g(t6262_g, PCons(l43179_th, NIL))
    t43181_lv = (((t339_g))(t43180_ar))(PCons(t42954_g, PCons(t43006_g, PCons(t43066_g, NIL))))
    l43184_NOT_SUC = nothing
    l43183_num_INDUCTION = nothing
    l43182_num_Axiom = nothing
    if (((t43181_lv) isa PCons) && (((getfield((t43181_lv), :tail)) isa PCons) && (((getfield((getfield((t43181_lv), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((t43181_lv), :tail)), :tail)), :tail)) isa PNil))))
        l43184_NOT_SUC = getfield((t43181_lv), :head)
        l43183_num_INDUCTION = getfield((getfield((t43181_lv), :tail)), :head)
        l43182_num_Axiom = getfield((getfield((getfield((t43181_lv), :tail)), :tail)), :head)
    else
        throw(Match_failure("nums.ml", 156, 4))
    end
    (l43184_NOT_SUC, l43183_num_INDUCTION, l43182_num_Axiom)
end
const t43185_g = getfield(t43175_initres, 1)
const t43186_g = getfield(t43175_initres, 2)
const t43187_g = getfield(t43175_initres, 3)
# source nums.ml:165:1159736
const t43188_g = let
    t43189_c = (((t8548_g))(t9225_g))(t9020_g)
    t43190_c = PCons(t43189_c, NIL)
    t43191_ar = PCons(t8567_g, t43190_c)
    t43192_ar = t9360_g(t43186_g)
    t43193_ar = (((t8548_g))(t43192_ar))(t9267_g)
    (((t8549_g))(t43193_ar))(t43191_ar)
end
# source nums.ml:169:1159850
const t43194_g = let
    t43195_ar = concl(t43187_g)
    t43196_ar = ((t2146_g))(t43195_ar)
    l43197_avs = ml_fst(t43196_ar)
    t43198_ar = t6823_g(l43197_avs, t43187_g)
    t43199_ar = ((t7262_g))(t43198_ar)
    (((t6920_g))(l43197_avs))(t43199_ar)
end
# source nums.ml:177:1160209
const t43200_g = let
    t43201_ar = t17435_g(NIL)
    t43202_tp = (((t8548_g))(t43188_g))(t43201_ar)
    t43203_tp = t5809_g("!m. (m = 0) \\/ (?n. m = SUC n)")
    t43204_ar = (t43203_tp, t43202_tp)
    t9927_g(t43204_ar)
end
# source nums.ml:185:1160542
const t43205_evalres = let
    t43206_c = ml_deref(t14241_g)
    t43207_ar = PCons(("num", (2, t43186_g, t43194_g)), t43206_c)
    t43208_d = ml_assign!(t14241_g, t43207_ar)
    nothing
end
# source nums.ml:192:1160876
const t43209_g = let
    t43210_ar = concl(t43165_g)
    t43211_ar = ((t2145_g))(t43210_ar)
    t43212_ar = ml_snd(t43211_ar)
    t43213_ar = ((t5817_g))(t43212_ar)
    t43214_ar = rator(t43213_ar)
    l43215_funn_ty = type_of(t43214_ar)
    l43216_bit0_tm = mk_var(("BIT0", l43215_funn_ty))
    t43217_tp = t5809_g("@fn. fn 0 = 0 /\\ (!n. fn (SUC n) = SUC (SUC(fn n)))")
    t43218_ar = (l43216_bit0_tm, t43217_tp)
    t43219_ar = mk_eq(t43218_ar)
    l43220_def = ((t41122_g))(t43219_ar)
    t43221_c = t5809_g("\\m n:num. SUC(SUC m)")
    t43222_c = PCons(t43221_c, NIL)
    t43223_c = t5809_g("0")
    t43224_ar = PCons(t43223_c, t43222_c)
    t43225_ar = t6879_g(t43224_ar, t43194_g)
    l43226_th = ((t6375_g))(t43225_ar)
    t43227_ar = ((t13576_g))(l43226_th)
    t43228_c = ((t6377_g))(l43220_def)
    t43229_ar = PCons(t43228_c, NIL)
    (((t11270_g))(t43229_ar))(t43227_ar)
end
# source nums.ml:200:1161229
const t43230_g = let
    t43231_ar = concl(t43209_g)
    t43232_ar = ((t5817_g))(t43231_ar)
    t43233_ar = ((t5817_g))(t43232_ar)
    t43234_ar = rator(t43233_ar)
    l43235_funn_ty = type_of(t43234_ar)
    t43236_ar = t1772_g(l43235_funn_ty)
    l43237_num_ty = ml_snd(t43236_ar)
    l43238_n_tm = mk_var(("n", l43237_num_ty))
    l43239_bit1_tm = mk_var(("BIT1", l43235_funn_ty))
    t43240_tp = t5809_g("SUC (BIT0 n)")
    t43241_tp = mk_comb((l43239_bit1_tm, l43238_n_tm))
    t43242_ar = (t43241_tp, t43240_tp)
    t43243_ar = mk_eq(t43242_ar)
    ((t41122_g))(t43243_ar)
end
# source nums.ml:211:1161734
const t43244_g = let
    l43245_pow24 = t952_g(24)
    l43246_num_0 = bn_num_of_int(0)
    l43247_zero_tm = mk_const(("_0", NIL))
    l43248_BIT0_tm = mk_const(("BIT0", NIL))
    l43249_BIT1_tm = mk_const(("BIT1", NIL))
    l43250_NUMERAL_tm = mk_const(("NUMERAL", NIL))
    t43251_cell = MLRef(nothing)
    t43251_cell[] = (t43252_a) -> begin
    @nospecialize t43252_a
        t43253_scrut = t43252_a
        t43254_m = nothing
        t43255_md = false
        if !t43255_md
            l43256_t = nothing
            if (((t43253_scrut) isa PCons) && ((getfield((t43253_scrut), :head)) === false))
                l43256_t = getfield((t43253_scrut), :tail)
                t43254_m = ((t43251_cell[]))(l43256_t)
                t43255_md = true
            end
        end
        if !t43255_md
            t43254_m = t43252_a
            t43255_md = true
        end
        if !t43255_md
            throw(Match_failure("nums.ml", 217, 25))
        end
    return t43254_m
end
    t43257_cell = MLRef(nothing)
    t43257_cell[] = (t43258_a) -> begin
    @nospecialize t43258_a
        return (t43259_a) -> begin
    @nospecialize t43259_a
            t43260_ifr = nothing
            if (bn_eq_slash(t43259_a, l43246_num_0))
                t43260_ifr = ((t43251_cell[]))(t43258_a)
            else
                t43261_ar = bn_mod_num(t43259_a, l43245_pow24)
                l43262_h = bn_int_of_num(t43261_ar)
                t43263_ar = bn_quo_num(t43259_a, l43245_pow24)
                t43264_ar = ml_iland(l43262_h, 1)
                t43265_c = ml_neq(t43264_ar, 0)
                t43266_c = PCons(t43265_c, t43258_a)
                t43267_ar = ml_iland(l43262_h, 2)
                t43268_c = ml_neq(t43267_ar, 0)
                t43269_c = PCons(t43268_c, t43266_c)
                t43270_ar = ml_iland(l43262_h, 4)
                t43271_c = ml_neq(t43270_ar, 0)
                t43272_c = PCons(t43271_c, t43269_c)
                t43273_ar = ml_iland(l43262_h, 8)
                t43274_c = ml_neq(t43273_ar, 0)
                t43275_c = PCons(t43274_c, t43272_c)
                t43276_ar = ml_iland(l43262_h, 16)
                t43277_c = ml_neq(t43276_ar, 0)
                t43278_c = PCons(t43277_c, t43275_c)
                t43279_ar = ml_iland(l43262_h, 32)
                t43280_c = ml_neq(t43279_ar, 0)
                t43281_c = PCons(t43280_c, t43278_c)
                t43282_ar = ml_iland(l43262_h, 64)
                t43283_c = ml_neq(t43282_ar, 0)
                t43284_c = PCons(t43283_c, t43281_c)
                t43285_ar = ml_iland(l43262_h, 128)
                t43286_c = ml_neq(t43285_ar, 0)
                t43287_c = PCons(t43286_c, t43284_c)
                t43288_ar = ml_iland(l43262_h, 256)
                t43289_c = ml_neq(t43288_ar, 0)
                t43290_c = PCons(t43289_c, t43287_c)
                t43291_ar = ml_iland(l43262_h, 512)
                t43292_c = ml_neq(t43291_ar, 0)
                t43293_c = PCons(t43292_c, t43290_c)
                t43294_ar = ml_iland(l43262_h, 1024)
                t43295_c = ml_neq(t43294_ar, 0)
                t43296_c = PCons(t43295_c, t43293_c)
                t43297_ar = ml_iland(l43262_h, 2048)
                t43298_c = ml_neq(t43297_ar, 0)
                t43299_c = PCons(t43298_c, t43296_c)
                t43300_ar = ml_iland(l43262_h, 4096)
                t43301_c = ml_neq(t43300_ar, 0)
                t43302_c = PCons(t43301_c, t43299_c)
                t43303_ar = ml_iland(l43262_h, 8192)
                t43304_c = ml_neq(t43303_ar, 0)
                t43305_c = PCons(t43304_c, t43302_c)
                t43306_ar = ml_iland(l43262_h, 16384)
                t43307_c = ml_neq(t43306_ar, 0)
                t43308_c = PCons(t43307_c, t43305_c)
                t43309_ar = ml_iland(l43262_h, 32768)
                t43310_c = ml_neq(t43309_ar, 0)
                t43311_c = PCons(t43310_c, t43308_c)
                t43312_ar = ml_iland(l43262_h, 65536)
                t43313_c = ml_neq(t43312_ar, 0)
                t43314_c = PCons(t43313_c, t43311_c)
                t43315_ar = ml_iland(l43262_h, 131072)
                t43316_c = ml_neq(t43315_ar, 0)
                t43317_c = PCons(t43316_c, t43314_c)
                t43318_ar = ml_iland(l43262_h, 262144)
                t43319_c = ml_neq(t43318_ar, 0)
                t43320_c = PCons(t43319_c, t43317_c)
                t43321_ar = ml_iland(l43262_h, 524288)
                t43322_c = ml_neq(t43321_ar, 0)
                t43323_c = PCons(t43322_c, t43320_c)
                t43324_ar = ml_iland(l43262_h, 1048576)
                t43325_c = ml_neq(t43324_ar, 0)
                t43326_c = PCons(t43325_c, t43323_c)
                t43327_ar = ml_iland(l43262_h, 2097152)
                t43328_c = ml_neq(t43327_ar, 0)
                t43329_c = PCons(t43328_c, t43326_c)
                t43330_ar = ml_iland(l43262_h, 4194304)
                t43331_c = ml_neq(t43330_ar, 0)
                t43332_c = PCons(t43331_c, t43329_c)
                t43333_ar = ml_iland(l43262_h, 8388608)
                t43334_c = ml_neq(t43333_ar, 0)
                t43335_ar = PCons(t43334_c, t43332_c)
                t43260_ifr = (((t43257_cell[]))(t43335_ar))(t43263_ar)
            end
    return t43260_ifr
end
end
    t43336_cell = MLRef(nothing)
    t43336_cell[] = (t43337_a) -> begin
    @nospecialize t43337_a
        return (t43338_a) -> begin
    @nospecialize t43338_a
            t43339_scrut = t43338_a
            t43340_m = nothing
            t43341_md = false
            if !t43341_md
                if ((t43339_scrut) isa PNil)
                    t43340_m = t43337_a
                    t43341_md = true
                end
            end
            if !t43341_md
                l43343_b = nothing
                l43342_r = nothing
                if ((t43339_scrut) isa PCons)
                    l43343_b = getfield((t43339_scrut), :head)
                    l43342_r = getfield((t43339_scrut), :tail)
                    t43344_ifr = nothing
                    if (l43343_b)
                        t43344_ifr = l43249_BIT1_tm
                    else
                        t43344_ifr = l43248_BIT0_tm
                    end
                    t43345_tp = t43344_ifr
                    t43346_ar = (t43345_tp, t43337_a)
                    t43347_ar = mk_comb(t43346_ar)
                    t43340_m = (((t43336_cell[]))(t43347_ar))(l43342_r)
                    t43341_md = true
                end
            end
            if !t43341_md
                throw(Match_failure("nums.ml", 231, 4))
            end
    return t43340_m
end
end
    l43350_mk_raw_numeral = (t43348_a) -> begin
    @nospecialize t43348_a
        t43349_ar = (((t43257_cell[]))(NIL))(t43348_a)
    return (((t43336_cell[]))(l43247_zero_tm))(t43349_ar)
end
    (t43351_a) -> begin
    @nospecialize t43351_a
        t43352_ifr = nothing
        if (bn_lt_slash(t43351_a, l43246_num_0))
            t43352_ifr = ml_failwith("mk_numeral: negative argument")
        else
            t43353_tp = ((l43350_mk_raw_numeral))(t43351_a)
            t43354_ar = (l43250_NUMERAL_tm, t43353_tp)
            t43352_ifr = mk_comb(t43354_ar)
        end
    return t43352_ifr
end
end
# source nums.ml:238:1163061
function t43355_g(t43356_a)
    @nospecialize t43356_a
    t43357_ar = bn_num_of_int(t43356_a)
    return ((t43244_g))(t43357_ar)
end
# source nums.ml:240:1163107
function t43358_g(t43359_a)
    @nospecialize t43359_a
    t43360_ar = ((t2188_g))(t43359_a)
    return bn_int_of_num(t43360_ar)
end
# source nums.ml:242:1163168
const t43361_g = let
    ((t416_g))(t2188_g)
end
# source nums.ml:254:1163926
const t43362_g = let
    ml_ref(NIL)
end
# source nums.ml:256:1163961
const t43363_g = let
    l43367_code = (t43364_a) -> begin
    @nospecialize t43364_a
        t43365_ar = ml_string_get_char(t43364_a, 0)
        t43366_ar = ml_char_code(t43365_ar)
    return t43355_g(t43366_ar)
end
    l43372_mk_code = (t43368_a) -> begin
    @nospecialize t43368_a
        t43369_ar = t926_g(t43368_a)
        t43370_ar = (((t339_g))(l43367_code))(t43369_ar)
        t43371_ar = ((t268_g))(t41104_g)
    return t476_g(t43371_ar, t43370_ar)
end
    l43381_check_distinct = (t43373_a) -> begin
    @nospecialize t43373_a
        t43374_tryr = nothing
        try
            t43379_disc = t450_g((t43376_a) -> begin
    @nospecialize t43376_a
                return (t43377_a) -> begin
    @nospecialize t43377_a
                    t43378_ifr = nothing
                    if (t764_g(t43376_a, t43377_a))
                        t43378_ifr = t266_g(nothing)
                    else
                        t43378_ifr = PCons(t43376_a, t43377_a)
                    end
    return t43378_ifr
end
end, t43373_a, NIL)
            t43374_tryr = true
        catch t43380_exn
            if !(t43380_exn isa MLException); rethrow(); end
            t43375_tryd = false
            if !t43375_tryd
                if ((t43380_exn) isa HolError)
                    t43374_tryr = false
                    t43375_tryd = true
                end
            end
            if !t43375_tryd; rethrow(); end
        end
    return t43374_tryr
end
    l43412_specify = (t43382_a) -> begin
    @nospecialize t43382_a
        return (t43383_a) -> begin
    @nospecialize t43383_a
            l43384_ntm = ((l43372_mk_code))(t43382_a)
            t43385_tp = type_of(l43384_ntm)
            t43386_ar = ("tag", t43385_tp)
            t43387_ar = mk_var(t43386_ar)
            t43388_ar = concl(t43383_a)
            t43389_ar = ((t1872_g))(t43388_ar)
            l43390_gv = variant(t43389_ar, t43387_ar)
            t43391_ar = (((t6899_g))(l43390_gv))(t43383_a)
            t43392_ar = ((t10225_g))(t14127_g)
            l43393_th0 = t6333_g(t43392_ar, t43391_ar)
            t43394_ar = ((t10225_g))(t13550_g)
            t43395_ar = ((t5966_g))(t43394_ar)
            t43396_ar = (((t5919_g))(t43395_ar))(t5839_g)
            l43397_th1 = t6333_g(t43396_ar, l43393_th0)
            t43398_ar = concl(l43397_th1)
            t43399_lv = dest_comb(t43398_ar)
            l43400_l = getfield((t43399_lv), 1)
            l43401_r = getfield((t43399_lv), 2)
            l43402_rn = mk_comb((l43401_r, l43384_ntm))
            l43403_ty = type_of(l43402_rn)
            t43404_tp = mk_var((t43382_a, l43403_ty))
            t43405_ar = (t43404_tp, l43402_rn)
            t43406_ar = mk_eq(t43405_ar)
            l43407_th2 = ((t41122_g))(t43406_ar)
            t43408_ar = t6333_g(t5839_g, l43397_th1)
            t43409_ar = (((t6794_g))(l43384_ntm))(t43408_ar)
            t43410_c = ((t6377_g))(l43407_th2)
            t43411_ar = PCons(t43410_c, NIL)
    return ((((t11261_g))(t6261_g))(t43411_ar))(t43409_ar)
end
end
    t43413_cell = MLRef(nothing)
    t43413_cell[] = (t43414_a) -> begin
    @nospecialize t43414_a
        return (t43415_a) -> begin
    @nospecialize t43415_a
            t43416_scrut = t43414_a
            t43417_m = nothing
            t43418_md = false
            if !t43418_md
                if ((t43416_scrut) isa PNil)
                    t43417_m = t43415_a
                    t43418_md = true
                end
            end
            if !t43418_md
                l43420_name = nothing
                l43419_onames = nothing
                if ((t43416_scrut) isa PCons)
                    l43420_name = getfield((t43416_scrut), :head)
                    l43419_onames = getfield((t43416_scrut), :tail)
                    l43421_th_ = (((l43412_specify))(l43420_name))(t43415_a)
                    t43417_m = (((t43413_cell[]))(l43419_onames))(l43421_th_)
                    t43418_md = true
                end
            end
            if !t43418_md
                throw(Match_failure("nums.ml", 278, 4))
            end
    return t43417_m
end
end
    (t43422_a) -> begin
    @nospecialize t43422_a
        return (t43423_a) -> begin
    @nospecialize t43423_a
            t43424_lv = dest_thm(t43423_a)
            l43425_asl = getfield((t43424_lv), 1)
            l43426_c = getfield((t43424_lv), 2)
            t43427_ar = ml_eq(l43425_asl, NIL)
            t43428_ifr = nothing
            if (ml_not(t43427_ar))
                t43428_ifr = ml_failwith("new_specification: Assumptions not allowed in theorem")
            else
                t43429_ar = frees(l43426_c)
                t43430_ar = ml_eq(t43429_ar, NIL)
                t43431_ifr = nothing
                if (ml_not(t43430_ar))
                    t43432_ar = frees(l43426_c)
                    t43435_ar = (((t339_g))((t43433_a) -> begin
    @nospecialize t43433_a
                        l43434_name = nothing
                        if ((t43433_a) isa Variable)
                            l43434_name = getfield((t43433_a), :name)
                        else
                            throw(Match_failure("nums.ml", 288, 56))
                        end
    return l43434_name
end))(t43432_ar)
                    t43436_ar = ml_string_concat_list(", ", t43435_ar)
                    t43437_ar = ml_string_concat("new_specification: Free variables in predicate: ", t43436_ar)
                    t43431_ifr = ml_failwith(t43437_ar)
                else
                    t43438_ar = ((t2149_g))(l43426_c)
                    l43439_avs = ml_fst(t43438_ar)
                    t43440_ar = ((t632_g))(t43422_a)
                    t43441_bl = ml_eq(t43440_ar, 0)
                    t43442_br = true
                    if !(t43441_bl)
                        t43443_ar = ((t632_g))(l43439_avs)
                        t43444_ar = ((t632_g))(t43422_a)
                        t43442_br = ml_gt(t43444_ar, t43443_ar)
                    end
                    t43445_ifr = nothing
                    if (t43442_br)
                        t43445_ifr = ml_failwith("new_specification: Unsuitable number of constant names")
                    else
                        t43446_ar = ((l43381_check_distinct))(t43422_a)
                        t43447_ifr = nothing
                        if (ml_not(t43446_ar))
                            t43447_ifr = ml_failwith("new_specification: Constant names not distinct")
                        else
                            t43448_tryr = nothing
                            try
                                t43450_ar = ml_deref(t43362_g)
                                t43459_ar = t684_g((t43451_a) -> begin
    @nospecialize t43451_a
                                    l43452_names_ = getfield((getfield((t43451_a), 1)), 1)
                                    l43453_th_ = getfield((getfield((t43451_a), 1)), 2)
                                    l43454_sth_ = getfield((t43451_a), 2)
                                    t43455_bl = ml_eq(l43452_names_, t43422_a)
                                    t43456_br = false
                                    if t43455_bl
                                        t43457_ar = concl(t43423_a)
                                        t43458_ar = concl(l43453_th_)
                                        t43456_br = aconv(t43458_ar, t43457_ar)
                                    end
    return t43456_br
end, t43450_ar)
                                l43460_sth = ml_snd(t43459_ar)
                                t43461_disc = t1007_g(true, "Benign respecification")
                                t43448_tryr = l43460_sth
                            catch t43462_exn
                                if !(t43462_exn isa MLException); rethrow(); end
                                t43449_tryd = false
                                if !t43449_tryd
                                    if ((t43462_exn) isa HolError)
                                        l43463_sth = (((t43413_cell[]))(t43422_a))(t43423_a)
                                        t43464_c = ml_deref(t43362_g)
                                        t43465_ar = PCons(((t43422_a, t43423_a), l43463_sth), t43464_c)
                                        t43466_disc = ml_assign!(t43362_g, t43465_ar)
                                        t43448_tryr = l43463_sth
                                        t43449_tryd = true
                                    end
                                end
                                if !t43449_tryd; rethrow(); end
                            end
                            t43447_ifr = t43448_tryr
                        end
                        t43445_ifr = t43447_ifr
                    end
                    t43431_ifr = t43445_ifr
                end
                t43428_ifr = t43431_ifr
            end
    return t43428_ifr
end
end
end
# source nums.ml:304:1166158
