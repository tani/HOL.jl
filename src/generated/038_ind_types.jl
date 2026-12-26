# Generated from HOL Light source `ind_types.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source ind_types.ml:16:1407047
const t52910_g = let
    t52911_ar = (((t301_g))(t9224_g))(rand)
    t52912_ar = (((t301_g))(t52911_ar))(ml_snd)
    t52913_ar = (((t301_g))(t52912_ar))(t2148_g)
    t52914_ar = (((t301_g))(t52913_ar))(ml_snd)
    t52915_ar = ((t296_g))(t52914_ar)
    t52916_ar = ((t11330_g))(NIL)
    t52917_ar = t9360_g(t13627_g)
    t52918_ar = ((t11330_g))(PCons(t11487_g, NIL))
    t52919_ar = ((t8574_g))(t9225_g)
    t52920_ar = t5809_g("\\z:C. @y:B. ?x:A. P x y = z")
    t52921_ar = ((t9224_g))(t52920_ar)
    t52922_ar = t5809_g("\\z:C. @x:A. ?y:B. P x y = z")
    t52923_ar = ((t9224_g))(t52922_ar)
    t52924_ar = (((t8548_g))(t9225_g))(t9020_g)
    t52925_ar = (((t8548_g))(t52924_ar))(t52923_ar)
    t52926_ar = (((t8548_g))(t52925_ar))(t52921_ar)
    t52927_ar = (((t8548_g))(t52926_ar))(t52919_ar)
    t52928_ar = (((t8548_g))(t52927_ar))(t52918_ar)
    t52929_ar = (((t8548_g))(t52928_ar))(t9267_g)
    t52930_ar = (((t8548_g))(t52929_ar))(t52917_ar)
    t52931_ar = (((t8548_g))(t52930_ar))(t9225_g)
    t52932_ar = (((t8548_g))(t52931_ar))(t8989_g)
    t52933_ar = (((t8548_g))(t52932_ar))(t9062_g)
    t52934_ar = (((t8548_g))(t52933_ar))(t9550_g)
    t52935_ar = (((t8548_g))(t52934_ar))(t52916_ar)
    t52936_ar = (((t8548_g))(t52935_ar))(t52915_ar)
    t52937_tp = (((t8548_g))(t52936_ar))(t8893_g)
    t52938_tp = t5809_g("!P:A->B->C.\n    (!x1 y1 x2 y2. (P x1 y1 = P x2 y2) <=> (x1 = x2) /\\ (y1 = y2))\n    ==> ?X Y. !x y. (X(P x y) = x) /\\ (Y(P x y) = y)")
    t52939_ar = (t52938_tp, t52937_tp)
    t9927_g(t52939_ar)
end
# source ind_types.ml:32:1407823
const t52940_g = let
    t52941_ar = t5809_g("NUMPAIR x y = (2 EXP x) * (2 * y + 1)")
    ((t41122_g))(t52941_ar)
end
# source ind_types.ml:35:1407897
const t52942_g = let
    t52943_ar = t11320_g(PCons(t44809_g, PCons(t44786_g, PCons(t48349_g, NIL))))
    t52944_ar = t5809_g("EVEN")
    t52945_ar = t5853_g(t52944_ar)
    t52946_ar = (((t301_g))(t9046_g))(t52945_ar)
    t52947_ar = t9477_g(t52946_ar)
    t52948_c = ((t6377_g))(t43185_g)
    t52949_c = PCons(t52948_c, PCons(t42965_g, NIL))
    t52950_c = PCons(t43185_g, t52949_c)
    t52951_c = PCons(t43869_g, t52950_c)
    t52952_c = PCons(t48349_g, t52951_c)
    t52953_c = ((t6377_g))(t43854_g)
    t52954_c = PCons(t52953_c, t52952_c)
    t52955_ar = PCons(t43914_g, t52954_c)
    t52956_ar = ((t11330_g))(t52955_ar)
    t52957_ar = (((t8548_g))(t43188_g))(t9225_g)
    t52958_ar = ((t8574_g))(t52957_ar)
    t52959_ar = t11320_g(PCons(t52940_g, NIL))
    t52960_ar = (((t8548_g))(t52959_ar))(t52958_ar)
    t52961_ar = (((t8548_g))(t52960_ar))(t52956_ar)
    t52962_ar = (((t8548_g))(t52961_ar))(t52947_ar)
    t52963_tp = (((t8548_g))(t52962_ar))(t52943_ar)
    t52964_tp = t5809_g("!x1 y1 x2 y2. (NUMPAIR x1 y1 = NUMPAIR x2 y2) ==> (x1 = x2)")
    t52965_ar = (t52964_tp, t52963_tp)
    t9927_g(t52965_ar)
end
# source ind_types.ml:43:1408251
const t52966_g = let
    t52967_ar = t11320_g(PCons(t43869_g, PCons(t43764_g, PCons(t43916_g, PCons(t48349_g, NIL)))))
    t52968_ar = t11320_g(PCons(t52940_g, NIL))
    t52969_ar = ((t8710_g))(t9046_g)
    t52970_ar = t8160_g(t52942_g)
    t52971_ar = (((t301_g))(t8984_g))(t52970_ar)
    t52972_ar = ((t8739_g))(t52971_ar)
    t52973_ar = ((t11330_g))(NIL)
    t52974_ar = ((t8574_g))(t9225_g)
    t52975_ar = (((t8548_g))(t52974_ar))(t9062_g)
    t52976_ar = (((t8548_g))(t52975_ar))(t9020_g)
    t52977_ar = (((t8548_g))(t52976_ar))(t52973_ar)
    t52978_ar = (((t8548_g))(t52977_ar))(t52972_ar)
    t52979_ar = (((t8548_g))(t52978_ar))(t52969_ar)
    t52980_ar = (((t8548_g))(t52979_ar))(t52968_ar)
    t52981_tp = (((t8548_g))(t52980_ar))(t52967_ar)
    t52982_tp = t5809_g("!x1 y1 x2 y2. (NUMPAIR x1 y1 = NUMPAIR x2 y2) <=> (x1 = x2) /\\ (y1 = y2)")
    t52983_ar = (t52982_tp, t52981_tp)
    t9927_g(t52983_ar)
end
# source ind_types.ml:50:1408606
const t52984_g = let
    t52985_ar = (((t8160_g))(t52910_g))(t52966_g)
    (((t43363_g))(PCons("NUMFST", PCons("NUMSND", NIL))))(t52985_ar)
end
# source ind_types.ml:58:1408948
const t52986_g = let
    t52987_ar = t5809_g("NUMSUM b x = if b then SUC(2 * x) else 2 * x")
    ((t41122_g))(t52987_ar)
end
# source ind_types.ml:61:1409028
const t52988_g = let
    t52989_ar = t11320_g(PCons(t42965_g, PCons(t43869_g, PCons(t48349_g, NIL))))
    t52990_ar = t11320_g(PCons(t44754_g, PCons(t44868_g, NIL)))
    t52991_ar = ((t8574_g))(t14101_g)
    t52997_ar = t9477_g((t52992_a) -> begin
    @nospecialize t52992_a
        t52993_ar = t5809_g("EVEN")
        t52994_ar = (((t5853_g))(t52993_ar))(t52992_a)
        t52995_ar = ((t9046_g))(t52994_ar)
        t52996_ar = ((t9046_g))(t52992_a)
    return (((t8548_g))(t52996_ar))(t52995_ar)
end)
    t52998_ar = t11270_g(PCons(t52986_g, NIL))
    t52999_ar = (((t301_g))(t9046_g))(t52998_ar)
    t53000_ar = ((t8710_g))(t52999_ar)
    t53001_ar = ((t11330_g))(NIL)
    t53002_ar = ((t8574_g))(t9225_g)
    t53003_ar = (((t8548_g))(t53002_ar))(t9062_g)
    t53004_ar = (((t8548_g))(t53003_ar))(t9020_g)
    t53005_ar = (((t8548_g))(t53004_ar))(t53001_ar)
    t53006_ar = (((t8548_g))(t53005_ar))(t53000_ar)
    t53007_ar = (((t8548_g))(t53006_ar))(t52997_ar)
    t53008_ar = (((t8548_g))(t53007_ar))(t52991_ar)
    t53009_ar = (((t8548_g))(t53008_ar))(t52990_ar)
    t53010_tp = (((t8548_g))(t53009_ar))(t52989_ar)
    t53011_tp = t5809_g("!b1 x1 b2 x2. (NUMSUM b1 x1 = NUMSUM b2 x2) <=> (b1 = b2) /\\ (x1 = x2)")
    t53012_ar = (t53011_tp, t53010_tp)
    t9927_g(t53012_ar)
end
# source ind_types.ml:69:1409433
const t53013_g = let
    t53014_ar = (((t8160_g))(t52910_g))(t52988_g)
    (((t43363_g))(PCons("NUMLEFT", PCons("NUMRIGHT", NIL))))(t53014_ar)
end
# source ind_types.ml:77:1409776
const t53015_g = let
    t53016_ar = t5809_g("INJN (m:num) = \\(n:num) (a:A). n = m")
    ((t41122_g))(t53016_ar)
end
# source ind_types.ml:80:1409845
const t53017_g = let
    t53018_ar = t11320_g(PCons(t11487_g, NIL))
    t53019_ar = t5809_g("a:A")
    t53020_ar = (((t289_g))(t5860_g))(t53019_ar)
    t53021_ar = (((t301_g))(t9046_g))(t53020_ar)
    t53022_ar = t9477_g(t53021_ar)
    t53023_ar = t11270_g(PCons(t53015_g, NIL))
    t53024_ar = t5809_g("n1:num")
    t53025_ar = (((t289_g))(t5860_g))(t53024_ar)
    t53026_ar = (((t301_g))(t9046_g))(t53025_ar)
    t53027_ar = (((t301_g))(t53026_ar))(t53023_ar)
    t53028_ar = ((t8710_g))(t53027_ar)
    t53029_ar = ((t11330_g))(NIL)
    t53030_ar = ((t8574_g))(t9225_g)
    t53031_ar = (((t8548_g))(t53030_ar))(t9062_g)
    t53032_ar = (((t8548_g))(t53031_ar))(t9020_g)
    t53033_ar = (((t8548_g))(t53032_ar))(t53029_ar)
    t53034_ar = (((t8548_g))(t53033_ar))(t53028_ar)
    t53035_ar = (((t8548_g))(t53034_ar))(t53022_ar)
    t53036_tp = (((t8548_g))(t53035_ar))(t53018_ar)
    t53037_tp = t5809_g("!n1 n2. (INJN n1 :num->A->bool = INJN n2) <=> (n1 = n2)")
    t53038_ar = (t53037_tp, t53036_tp)
    t9927_g(t53038_ar)
end
# source ind_types.ml:90:1410375
const t53039_g = let
    t53040_ar = t5809_g("INJA (a:A) = \\(n:num) b. b = a")
    ((t41122_g))(t53040_ar)
end
# source ind_types.ml:93:1410438
const t53041_g = let
    t53042_ar = t11320_g(NIL)
    t53043_ar = t9477_g(t8981_g)
    t53044_c = (((t8548_g))(t53043_ar))(t53042_ar)
    t53045_c = PCons(t53044_c, NIL)
    t53046_ar = t11320_g(NIL)
    t53047_ar = t5809_g("a1:A")
    t53048_ar = ((t6794_g))(t53047_ar)
    t53049_ar = (((t301_g))(t9046_g))(t53048_ar)
    t53050_ar = t9477_g(t53049_ar)
    t53051_c = (((t8548_g))(t53050_ar))(t53046_ar)
    t53052_ar = PCons(t53051_c, t53045_c)
    t53053_ar = t11320_g(PCons(t53039_g, PCons(t13527_g, NIL)))
    t53054_ar = ((t8574_g))(t9225_g)
    t53055_ar = (((t8548_g))(t53054_ar))(t53053_ar)
    t53056_ar = (((t8548_g))(t53055_ar))(t9062_g)
    t53057_tp = (((t8549_g))(t53056_ar))(t53052_ar)
    t53058_tp = t5809_g("!a1 a2. (INJA a1 = INJA a2) <=> (a1:A = a2)")
    t53059_ar = (t53058_tp, t53057_tp)
    t9927_g(t53059_ar)
end
# source ind_types.ml:103:1410926
const t53060_g = let
    t53061_ar = t5809_g("INJF (f:num->(num->A->bool)) = \\n. f (NUMFST n) (NUMSND n)")
    ((t41122_g))(t53061_ar)
end
# source ind_types.ml:106:1411018
const t53062_g = let
    t53063_ar = t11320_g(PCons(t52984_g, NIL))
    t53064_ar = t5809_g("NUMPAIR n m")
    t53065_ar = (((t289_g))(t5860_g))(t53064_ar)
    t53066_ar = t5809_g("a:A")
    t53067_ar = (((t289_g))(t5860_g))(t53066_ar)
    t53068_ar = (((t301_g))(t9046_g))(t53067_ar)
    t53069_ar = (((t301_g))(t53068_ar))(t53065_ar)
    t53070_ar = t9477_g(t53069_ar)
    t53071_ar = t11270_g(PCons(t53060_g, NIL))
    t53072_ar = (((t301_g))(t9046_g))(t53071_ar)
    t53073_ar = ((t8710_g))(t53072_ar)
    t53074_c = t5809_g("a:A")
    t53075_c = PCons(t53074_c, NIL)
    t53076_c = t5809_g("m:num")
    t53077_c = PCons(t53076_c, t53075_c)
    t53078_c = t5809_g("n:num")
    t53079_ar = PCons(t53078_c, t53077_c)
    t53080_ar = t8592_g(t9222_g, t53079_ar)
    t53081_ar = t11320_g(PCons(t13527_g, NIL))
    t53082_ar = ((t11330_g))(NIL)
    t53083_ar = ((t8574_g))(t9225_g)
    t53084_ar = (((t8548_g))(t53083_ar))(t9062_g)
    t53085_ar = (((t8548_g))(t53084_ar))(t9020_g)
    t53086_ar = (((t8548_g))(t53085_ar))(t53082_ar)
    t53087_ar = (((t8548_g))(t53086_ar))(t53081_ar)
    t53088_ar = (((t8548_g))(t53087_ar))(t53080_ar)
    t53089_ar = (((t8548_g))(t53088_ar))(t53073_ar)
    t53090_ar = (((t8548_g))(t53089_ar))(t53070_ar)
    t53091_tp = (((t8548_g))(t53090_ar))(t53063_ar)
    t53092_tp = t5809_g("!f1 f2. (INJF f1 :num->A->bool = INJF f2) <=> (f1 = f2)")
    t53093_ar = (t53092_tp, t53091_tp)
    t9927_g(t53093_ar)
end
# source ind_types.ml:119:1411643
const t53094_g = let
    t53095_ar = t5809_g("INJP f1 f2:num->A->bool =\n        \\n a. if NUMLEFT n then f1 (NUMRIGHT n) a else f2 (NUMRIGHT n) a")
    ((t41122_g))(t53095_ar)
end
# source ind_types.ml:123:1411775
const t53096_g = let
    t53097_ar = ((t11397_g))(PCons(t53013_g, PCons(t13483_g, NIL)))
    t53105_ar = t9477_g((t53098_a) -> begin
    @nospecialize t53098_a
        t53099_ar = t5809_g("F")
        t53100_ar = (((t6794_g))(t53099_ar))(t53098_a)
        t53101_ar = ((t9046_g))(t53100_ar)
        t53102_ar = t5809_g("T")
        t53103_ar = (((t6794_g))(t53102_ar))(t53098_a)
        t53104_ar = ((t9046_g))(t53103_ar)
    return (((t8548_g))(t53104_ar))(t53101_ar)
end)
    t53106_ar = t5809_g("NUMSUM b n")
    t53107_ar = (((t289_g))(t5860_g))(t53106_ar)
    t53108_ar = t5809_g("b:bool")
    t53109_ar = ((t6899_g))(t53108_ar)
    t53110_ar = (((t301_g))(t9046_g))(t53109_ar)
    t53111_ar = (((t301_g))(t53110_ar))(t53107_ar)
    t53112_ar = t9477_g(t53111_ar)
    t53113_ar = t11270_g(PCons(t53094_g, NIL))
    t53114_ar = (((t301_g))(t9046_g))(t53113_ar)
    t53115_ar = ((t8710_g))(t53114_ar)
    t53116_ar = t5809_g("n:num")
    t53117_ar = ((t9222_g))(t53116_ar)
    t53118_ar = t11320_g(PCons(t11672_g, NIL))
    t53119_ar = t11326_g(PCons(t13527_g, NIL))
    t53120_ar = ((t11330_g))(NIL)
    t53121_ar = ((t8574_g))(t9225_g)
    t53122_ar = (((t8548_g))(t53121_ar))(t9062_g)
    t53123_ar = (((t8548_g))(t53122_ar))(t9020_g)
    t53124_ar = (((t8548_g))(t53123_ar))(t53120_ar)
    t53125_ar = (((t8548_g))(t53124_ar))(t53119_ar)
    t53126_ar = (((t8548_g))(t53125_ar))(t53118_ar)
    t53127_ar = (((t8548_g))(t53126_ar))(t53117_ar)
    t53128_ar = (((t8548_g))(t53127_ar))(t53115_ar)
    t53129_ar = (((t8548_g))(t53128_ar))(t53112_ar)
    t53130_ar = (((t8548_g))(t53129_ar))(t53105_ar)
    t53131_tp = (((t8548_g))(t53130_ar))(t53097_ar)
    t53132_tp = t5809_g("!(f1:num->A->bool) f1' f2 f2'.\n        (INJP f1 f2 = INJP f1' f2') <=> (f1 = f1') /\\ (f2 = f2')")
    t53133_ar = (t53132_tp, t53131_tp)
    t9927_g(t53133_ar)
end
# source ind_types.ml:137:1412527
const t53134_g = let
    t53135_ar = t5809_g("ZCONSTR c i r :num->A->bool\n     = INJP (INJN (SUC c)) (INJP (INJA i) (INJF r))")
    ((t41122_g))(t53135_ar)
end
# source ind_types.ml:141:1412643
const t53136_g = let
    t53137_ar = t5809_g("ZBOT = INJP (INJN 0) (@z:num->A->bool. T)")
    ((t41122_g))(t53137_ar)
end
# source ind_types.ml:144:1412718
const t53138_g = let
    t53139_tp = t11320_g(PCons(t53134_g, PCons(t53136_g, PCons(t53096_g, PCons(t53017_g, PCons(t43185_g, NIL))))))
    t53140_tp = t5809_g("!c i r. ~(ZCONSTR c i r :num->A->bool = ZBOT)")
    t53141_ar = (t53140_tp, t53139_tp)
    t9927_g(t53141_ar)
end
# source ind_types.ml:152:1413097
const t53142_initres = let
    t53143_ar = t5809_g("ZRECSPACE (ZBOT:num->A->bool) /\\\n    (!c i r. (!n. ZRECSPACE (r n)) ==> ZRECSPACE (ZCONSTR c i r))")
    t53144_lv = ((t13173_g))(t53143_ar)
    l53145_ZRECSPACE_RULES = getfield((t53144_lv), 1)
    l53146_ZRECSPACE_INDUCT = getfield((t53144_lv), 2)
    l53147_ZRECSPACE_CASES = getfield((t53144_lv), 3)
    (l53145_ZRECSPACE_RULES, l53146_ZRECSPACE_INDUCT, l53147_ZRECSPACE_CASES)
end
const t53148_g = getfield(t53142_initres, 1)
const t53149_g = getfield(t53142_initres, 2)
const t53150_g = getfield(t53142_initres, 3)
# source ind_types.ml:157:1413286
const t53151_g = let
    t53152_ar = ((t6550_g))(t53148_g)
    new_basic_type_definition("recspace", ("_mk_rec", "_dest_rec"), t53152_ar)
end
# source ind_types.ml:165:1413644
const t53153_g = let
    t53154_ar = t5809_g("BOTTOM = _mk_rec (ZBOT:num->A->bool)")
    ((t41122_g))(t53154_ar)
end
# source ind_types.ml:168:1413716
const t53155_g = let
    t53156_ar = t5809_g("CONSTR c i r :(A)recspace\n     = _mk_rec (ZCONSTR c i (\\n. _dest_rec(r n)))")
    ((t41122_g))(t53156_ar)
end
# source ind_types.ml:176:1414068
const t53157_g = let
    t53158_ar = ((t11330_g))(NIL)
    t53162_ar = t9477_g((t53159_a) -> begin
    @nospecialize t53159_a
        t53160_c = ((t6377_g))(t53159_a)
        t53161_ar = PCons(t53160_c, NIL)
    return t11326_g(t53161_ar)
end)
    t53163_c = ml_snd(t53151_g)
    t53164_ar = PCons(t53163_c, NIL)
    t53165_ar = t11320_g(t53164_ar)
    t53166_ar = ((t8574_g))(t9225_g)
    t53167_ar = (((t8548_g))(t53166_ar))(t9020_g)
    t53168_ar = (((t8548_g))(t53167_ar))(t53165_ar)
    t53169_ar = (((t8548_g))(t53168_ar))(t53162_ar)
    t53170_tp = (((t8548_g))(t53169_ar))(t53158_ar)
    t53171_tp = t5809_g("!x y. (_mk_rec x :(A)recspace = _mk_rec y)\n         ==> (ZRECSPACE x /\\ ZRECSPACE y ==> (x = y))")
    t53172_ar = (t53171_tp, t53170_tp)
    t9927_g(t53172_ar)
end
# source ind_types.ml:184:1414348
const t53173_g = let
    t53174_c = ml_fst(t53151_g)
    t53175_ar = PCons(t53174_c, NIL)
    t53176_ar = t11320_g(t53175_ar)
    t53177_ar = t5809_g("_mk_rec:(num->A->bool)->(A)recspace")
    t53178_ar = t5853_g(t53177_ar)
    t53179_ar = (((t301_g))(t9046_g))(t53178_ar)
    t53180_ar = ((t8710_g))(t53179_ar)
    t53181_ar = ((t11330_g))(NIL)
    t53182_ar = ((t8574_g))(t9225_g)
    t53183_ar = (((t8548_g))(t53182_ar))(t9062_g)
    t53184_ar = (((t8548_g))(t53183_ar))(t9020_g)
    t53185_ar = (((t8548_g))(t53184_ar))(t53181_ar)
    t53186_ar = (((t8548_g))(t53185_ar))(t53180_ar)
    t53187_tp = (((t8548_g))(t53186_ar))(t53176_ar)
    t53188_tp = t5809_g("!x y. (_dest_rec x = _dest_rec y) <=> (x:(A)recspace = y)")
    t53189_ar = (t53188_tp, t53187_tp)
    t9927_g(t53189_ar)
end
# source ind_types.ml:195:1414864
const t53190_g = let
    t53191_c = ml_snd(t53151_g)
    t53192_c = PCons(t53191_c, NIL)
    t53193_c = ml_fst(t53151_g)
    t53194_ar = PCons(t53193_c, t53192_c)
    t53195_ar = t11320_g(t53194_ar)
    t53196_ar = ((t6576_g))(t53148_g)
    t53197_ar = t9360_g(t53196_ar)
    t53198_ar = t11320_g(PCons(t53138_g, PCons(t53148_g, NIL)))
    t53199_ar = t8160_g(t53157_g)
    t53200_ar = (((t301_g))(t9046_g))(t53199_ar)
    t53201_ar = t9477_g(t53200_ar)
    t53202_ar = t11320_g(PCons(t53155_g, PCons(t53153_g, NIL)))
    t53203_ar = ((t8574_g))(t9225_g)
    t53204_ar = (((t8548_g))(t53203_ar))(t53202_ar)
    t53205_ar = (((t8548_g))(t53204_ar))(t53201_ar)
    t53206_ar = (((t8548_g))(t53205_ar))(t53198_ar)
    t53207_ar = (((t8548_g))(t53206_ar))(t53197_ar)
    t53208_tp = (((t8548_g))(t53207_ar))(t53195_ar)
    t53209_tp = t5809_g("!c i r. ~(CONSTR c i r :(A)recspace = BOTTOM)")
    t53210_ar = (t53209_tp, t53208_tp)
    t9927_g(t53210_ar)
end
# source ind_types.ml:203:1415196
const t53211_g = let
    t53212_ar = t11320_g(PCons(t42965_g, PCons(t53173_g, NIL)))
    t53213_ar = t11326_g(PCons(t13527_g, NIL))
    t53214_ar = t11320_g(PCons(t53096_g, PCons(t53017_g, PCons(t53062_g, PCons(t53041_g, NIL)))))
    t53215_ar = t11320_g(PCons(t53134_g, NIL))
    t53216_ar = ((t11330_g))(NIL)
    t53217_ar = (((t8548_g))(t53216_ar))(t53215_ar)
    t53218_ar = (((t8548_g))(t53217_ar))(t53214_ar)
    t53219_ar = (((t8548_g))(t53218_ar))(t53213_ar)
    t53220_ar = (((t8548_g))(t53219_ar))(t8989_g)
    t53221_c = (((t8548_g))(t53220_ar))(t53212_ar)
    t53222_c = PCons(t53221_c, NIL)
    t53223_c = ml_snd(t53151_g)
    t53224_c = PCons(t53223_c, NIL)
    t53225_c = ml_fst(t53151_g)
    t53226_ar = PCons(t53225_c, t53224_c)
    t53227_ar = t11320_g(t53226_ar)
    t53228_ar = ((t6576_g))(t53148_g)
    t53229_ar = t9360_g(t53228_ar)
    t53230_ar = (((t8548_g))(t9267_g))(t53229_ar)
    t53231_c = (((t8548_g))(t53230_ar))(t53227_ar)
    t53232_ar = PCons(t53231_c, t53222_c)
    t53233_ar = (((t431_g))(2))(t5817_g)
    t53234_ar = (((t289_g))(t9575_g))(t8694_g)
    t53235_ar = (((t301_g))(t53234_ar))(t53233_ar)
    t53236_ar = (((t301_g))(t53235_ar))(ml_snd)
    t53237_ar = ((t296_g))(t53236_ar)
    t53238_ar = t8160_g(t53157_g)
    t53239_ar = (((t301_g))(t9046_g))(t53238_ar)
    t53240_ar = t9477_g(t53239_ar)
    t53241_ar = t11270_g(PCons(t53155_g, NIL))
    t53242_ar = (((t301_g))(t9046_g))(t53241_ar)
    t53243_ar = ((t8710_g))(t53242_ar)
    t53244_ar = ((t11330_g))(NIL)
    t53245_ar = ((t8574_g))(t9225_g)
    t53246_ar = (((t8548_g))(t53245_ar))(t9062_g)
    t53247_ar = (((t8548_g))(t53246_ar))(t9020_g)
    t53248_ar = (((t8548_g))(t53247_ar))(t53244_ar)
    t53249_ar = (((t8548_g))(t53248_ar))(t53243_ar)
    t53250_ar = (((t8548_g))(t53249_ar))(t53240_ar)
    t53251_ar = (((t8548_g))(t53250_ar))(t53237_ar)
    t53252_tp = (((t8549_g))(t53251_ar))(t53232_ar)
    t53253_tp = t5809_g("!c1 i1 r1 c2 i2 r2. (CONSTR c1 i1 r1 :(A)recspace = CONSTR c2 i2 r2) <=>\n                       (c1 = c2) /\\ (i1 = i2) /\\ (r1 = r2)")
    t53254_ar = (t53253_tp, t53252_tp)
    t9927_g(t53254_ar)
end
# source ind_types.ml:217:1415914
const t53255_g = let
    t53256_c = ml_snd(t53151_g)
    t53257_c = PCons(t53256_c, NIL)
    t53258_c = ml_fst(t53151_g)
    t53259_ar = PCons(t53258_c, t53257_c)
    t53260_ar = t11320_g(t53259_ar)
    t53261_ar = t9477_g(t9360_g)
    t53262_ar = t5809_g("(a ==> a /\\ b) <=> (a ==> b)")
    t53263_c = t10223_g(t53262_ar)
    t53264_ar = PCons(t53263_c, NIL)
    t53265_ar = t11320_g(t53264_ar)
    t53266_c = ml_fst(t53151_g)
    t53267_ar = PCons(t53266_c, NIL)
    t53268_ar = t11320_g(t53267_ar)
    t53269_ar = t5809_g("_dest_rec (x:(A)recspace)")
    t53270_ar = ((t6794_g))(t53269_ar)
    t53271_ar = (((t301_g))(t9046_g))(t53270_ar)
    t53272_ar = t9477_g(t53271_ar)
    t53273_ar = ((t11330_g))(NIL)
    t53274_ar = (((t8548_g))(t53273_ar))(t53272_ar)
    t53275_ar = (((t8548_g))(t53274_ar))(t53268_ar)
    t53276_ar = (((t8548_g))(t53275_ar))(t53265_ar)
    t53277_ar = (((t8548_g))(t53276_ar))(t53261_ar)
    t53278_c = (((t8548_g))(t53277_ar))(t53260_ar)
    t53279_c = PCons(t53278_c, NIL)
    t53280_ar = ((t11397_g))(PCons(t13483_g, NIL))
    t53281_c = ml_snd(t53151_g)
    t53282_ar = PCons(t53281_c, NIL)
    t53283_ar = t11270_g(t53282_ar)
    t53284_ar = ((t8749_g))(t53283_ar)
    t53285_ar = t11320_g(PCons(t53155_g, NIL))
    t53286_ar = ((t9497_g))(t9046_g)
    t53287_ar = ((t8739_g))(t53286_ar)
    t53288_ar = (((t8548_g))(t53287_ar))(t53285_ar)
    t53289_ar = (((t8548_g))(t53288_ar))(t53284_ar)
    t53290_c = (((t8548_g))(t53289_ar))(t53280_ar)
    t53291_c = PCons(t53290_c, NIL)
    t53292_ar = ((t11330_g))(NIL)
    t53293_ar = ((t6576_g))(t53148_g)
    t53294_ar = t9360_g(t53293_ar)
    t53295_c = (((t8548_g))(t53294_ar))(t53292_ar)
    t53296_ar = PCons(t53295_c, t53291_c)
    t53297_ar = ((t8574_g))(t9550_g)
    t53298_ar = t11320_g(PCons(t11669_g, NIL))
    t53299_ar = ((t8574_g))(t9225_g)
    t53300_ar = (((t8548_g))(t53299_ar))(t53298_ar)
    t53301_ar = (((t8548_g))(t53300_ar))(t53297_ar)
    t53302_c = (((t8549_g))(t53301_ar))(t53296_ar)
    t53303_ar = PCons(t53302_c, t53279_c)
    t53304_ar = (((t431_g))(2))(t5817_g)
    t53305_ar = (((t289_g))(t9575_g))(t8694_g)
    t53306_ar = (((t301_g))(t53305_ar))(t53304_ar)
    t53307_ar = (((t301_g))(t53306_ar))(ml_snd)
    t53308_ar = ((t296_g))(t53307_ar)
    t53309_c = ((t6377_g))(t53153_g)
    t53310_c = PCons(t53309_c, NIL)
    t53311_ar = PCons(t53148_g, t53310_c)
    t53312_ar = ((t11330_g))(t53311_ar)
    t53313_ar = t5809_g("\\z:num->A->bool. ZRECSPACE(z) /\\ P(_mk_rec z)")
    t53314_ar = (((t6794_g))(t53313_ar))(t53149_g)
    t53315_ar = ((t9046_g))(t53314_ar)
    t53316_ar = ((t8574_g))(t9550_g)
    t53317_ar = (((t8548_g))(t53316_ar))(t53315_ar)
    t53318_ar = (((t8548_g))(t53317_ar))(t8989_g)
    t53319_ar = (((t8548_g))(t53318_ar))(t53312_ar)
    t53320_ar = (((t8548_g))(t53319_ar))(t53308_ar)
    t53321_tp = (((t8549_g))(t53320_ar))(t53303_ar)
    t53322_tp = t5809_g("!P. P(BOTTOM) /\\\n       (!c i r. (!n. P(r n)) ==> P(CONSTR c i r))\n       ==> !x:(A)recspace. P(x)")
    t53323_ar = (t53322_tp, t53321_tp)
    t9927_g(t53323_ar)
end
# source ind_types.ml:244:1417130
const t53324_g = let
    t53325_ar = t11320_g(PCons(t11487_g, NIL))
    t53329_ar = ((t8739_g))((t53326_a) -> begin
    @nospecialize t53326_a
        t53327_c = ((t6377_g))(t53326_a)
        t53328_ar = PCons(t53327_c, NIL)
    return t11311_g(t282_g, t53328_ar)
end)
    t53330_ar = ((t8739_g))(t9360_g)
    t53331_ar = ((t8574_g))(t9225_g)
    t53332_ar = ((t11330_g))(NIL)
    t53333_ar = t5809_g("fn:(A)recspace->B")
    t53334_ar = ((t9224_g))(t53333_ar)
    t53335_ar = (((t301_g))(t8694_g))(t6377_g)
    t53336_ar = t5809_g("fn:(A)recspace->B")
    t53337_ar = (((t9480_g))(t53336_ar))(t53335_ar)
    t53338_ar = t9477_g(t53337_ar)
    t53339_ar = t11320_g(PCons(t14149_g, NIL))
    t53340_ar = (((t8548_g))(t53339_ar))(t53338_ar)
    t53341_ar = (((t8548_g))(t53340_ar))(t53334_ar)
    t53342_ar = (((t8548_g))(t53341_ar))(t53332_ar)
    t53343_ar = (((t8548_g))(t53342_ar))(t53331_ar)
    t53344_ar = (((t8548_g))(t53343_ar))(t53330_ar)
    t53345_ar = (((t8548_g))(t53344_ar))(t9225_g)
    t53346_ar = (((t8548_g))(t53345_ar))(t53329_ar)
    t53347_c = (((t8548_g))(t53346_ar))(t53325_ar)
    t53348_c = PCons(t53347_c, NIL)
    t53349_ar = ((t11330_g))(NIL)
    t53350_ar = t5809_g("w:num")
    t53351_ar = ((t9224_g))(t53350_ar)
    t53352_ar = ((t8739_g))(t9360_g)
    t53353_ar = t5809_g("w:num")
    t53354_ar = ((t9222_g))(t53353_ar)
    t53355_ar = t11326_g(PCons(t13527_g, NIL))
    t53356_ar = ((t8574_g))(t8963_g)
    t53357_ar = ((t11330_g))(NIL)
    t53358_ar = ((t8574_g))(t9550_g)
    t53359_ar = t11320_g(PCons(t11605_g, PCons(t11696_g, NIL)))
    t53360_c = ((t6377_g))(t11499_g)
    t53361_c = PCons(t53360_c, NIL)
    t53362_c = PCons(t53211_g, t53361_c)
    t53363_ar = PCons(t53190_g, t53362_c)
    t53364_ar = t11320_g(t53363_ar)
    t53365_ar = (((t8548_g))(t53364_ar))(t53359_ar)
    t53366_ar = (((t8548_g))(t53365_ar))(t53358_ar)
    t53367_ar = (((t8548_g))(t53366_ar))(t53357_ar)
    t53368_ar = (((t8548_g))(t53367_ar))(t53356_ar)
    t53369_ar = (((t8548_g))(t53368_ar))(t53355_ar)
    t53370_ar = (((t8548_g))(t53369_ar))(t53354_ar)
    t53371_ar = (((t8548_g))(t53370_ar))(t53352_ar)
    t53372_ar = (((t8548_g))(t53371_ar))(t53351_ar)
    t53373_c = (((t8548_g))(t53372_ar))(t53349_ar)
    t53374_c = PCons(t53373_c, NIL)
    t53375_ar = ((t11330_g))(NIL)
    t53376_ar = t5809_g("y:num->B")
    t53377_ar = ((t9224_g))(t53376_ar)
    t53378_ar = t11320_g(PCons(t11605_g, PCons(t11696_g, NIL)))
    t53379_c = ((t6377_g))(t11499_g)
    t53380_c = PCons(t53379_c, NIL)
    t53381_c = PCons(t53211_g, t53380_c)
    t53382_ar = PCons(t53190_g, t53381_c)
    t53383_ar = t11320_g(t53382_ar)
    t53384_ar = t5809_g("(Fn:num->A->(num->(A)recspace)->(num->B)->B) c i r y")
    t53385_ar = ((t9224_g))(t53384_ar)
    t53386_ar = (((t8548_g))(t53385_ar))(t53383_ar)
    t53387_ar = (((t8548_g))(t53386_ar))(t53378_ar)
    t53388_ar = (((t8548_g))(t53387_ar))(t53377_ar)
    t53389_c = (((t8548_g))(t53388_ar))(t53375_ar)
    t53390_ar = PCons(t53389_c, t53374_c)
    t53395_ar = ((t8739_g))((t53391_a) -> begin
    @nospecialize t53391_a
        t53392_c = ((t6377_g))(t53391_a)
        t53393_ar = PCons(t53392_c, NIL)
        t53394_ar = t11326_g(t53393_ar)
    return ((t8604_g))(t53394_ar)
end)
    t53396_ar = t11320_g(PCons(t11578_g, NIL))
    t53397_ar = t5809_g("y:num->B")
    t53398_ar = (((t9480_g))(t53397_ar))(t8694_g)
    t53399_ar = t9477_g(t53398_ar)
    t53400_ar = t11270_g(PCons(t14127_g, NIL))
    t53401_ar = (((t301_g))(t9046_g))(t53400_ar)
    t53402_ar = t9477_g(t53401_ar)
    t53403_ar = (((t9434_g))(t9046_g))(t8694_g)
    t53404_ar = t9477_g(t53403_ar)
    t53405_ar = t11270_g(PCons(t11578_g, PCons(t11669_g, NIL)))
    t53406_ar = (((t301_g))(t9046_g))(t53405_ar)
    t53407_ar = t9477_g(t53406_ar)
    t53408_ar = (((t8548_g))(t53407_ar))(t53404_ar)
    t53409_ar = (((t8548_g))(t53408_ar))(t53402_ar)
    t53410_ar = (((t8548_g))(t53409_ar))(t53399_ar)
    t53411_ar = (((t8548_g))(t53410_ar))(t53396_ar)
    t53412_ar = (((t8548_g))(t53411_ar))(t53395_ar)
    t53413_ar = (((t8548_g))(t53412_ar))(t9267_g)
    t53414_c = (((t8549_g))(t53413_ar))(t53390_ar)
    t53415_c = PCons(t53414_c, NIL)
    t53416_c = ((t6377_g))(t53190_g)
    t53417_ar = PCons(t53416_c, PCons(t11590_g, NIL))
    t53418_ar = t11320_g(t53417_ar)
    t53422_ar = ((t8739_g))((t53419_a) -> begin
    @nospecialize t53419_a
        t53420_c = ((t6377_g))(t53419_a)
        t53421_ar = PCons(t53420_c, NIL)
    return t11311_g(t6052_g, t53421_ar)
end)
    t53423_c = (((t8548_g))(t53422_ar))(t53418_ar)
    t53424_ar = PCons(t53423_c, t53415_c)
    t53425_ar = ((t8574_g))(t9225_g)
    t53426_ar = t9477_g(t9360_g)
    t53427_ar = (((t8158_g))(rand))(t53255_g)
    t53428_ar = (((t301_g))(t9046_g))(t53427_ar)
    t53429_ar = (((t301_g))(t53428_ar))(ml_snd)
    t53430_ar = ((t296_g))(t53429_ar)
    t53431_ar = (((t8548_g))(t53430_ar))(t53426_ar)
    t53432_ar = (((t8548_g))(t53431_ar))(t9267_g)
    t53433_ar = (((t8548_g))(t53432_ar))(t53425_ar)
    t53434_c = (((t8549_g))(t53433_ar))(t53424_ar)
    t53435_ar = PCons(t53434_c, t53348_c)
    t53436_ar = t5809_g("!x. ?!y. (Z:(A)recspace->B->bool) x y")
    t53437_ar = (((t9575_g))(t53436_ar))(t9046_g)
    t53438_ar = (((t301_g))(t8694_g))(t6377_g)
    t53439_ar = (((t9434_g))(t8694_g))(t53438_ar)
    t53440_ar = t9477_g(t53439_ar)
    t53441_ar = (((t9434_g))(t9517_g))(t9046_g)
    t53442_ar = ((t9489_g))(t53441_ar)
    t53443_ar = t9477_g(t53442_ar)
    t53444_ar = t5809_g("(Z:(A)recspace->B->bool) BOTTOM b /\\\n     (!c i r y. (!n. Z (r n) (y n)) ==> Z (CONSTR c i r) (Fn c i r y))")
    t53445_ar = t301_g(t9046_g, t13172_g, t53444_ar)
    t53446_ar = ((t8574_g))(t9550_g)
    t53447_ar = (((t8548_g))(t53446_ar))(t53445_ar)
    t53448_ar = (((t8548_g))(t53447_ar))(t53443_ar)
    t53449_ar = (((t8548_g))(t53448_ar))(t53440_ar)
    t53450_ar = (((t8548_g))(t53449_ar))(t53437_ar)
    t53451_tp = (((t8549_g))(t53450_ar))(t53435_ar)
    t53452_tp = t5809_g("!Fn:num->A->(num->(A)recspace)->(num->B)->B.\n     ?f. (!c i r. f (CONSTR c i r) = Fn c i r (\\n. f (r n)))")
    t53453_ar = (t53452_tp, t53451_tp)
    t9927_g(t53453_ar)
end
# source ind_types.ml:285:1419488
const t53454_g = let
    t53455_ar = t5809_g("(!a f. FCONS (a:A) f 0 = a) /\\\n  (!a f n. FCONS (a:A) f (SUC n) = f n)")
    (((t43648_g))(t43194_g))(t53455_ar)
end
# source ind_types.ml:289:1419616
const t53456_g = let
    t53457_ar = t11320_g(PCons(t53454_g, PCons(t14248_g, NIL)))
    t53458_ar = t11320_g(PCons(t13527_g, NIL))
    t53459_ar = (((t8548_g))(t9225_g))(t53458_ar)
    t53460_ar = (((t8548_g))(t53459_ar))(t43188_g)
    t53461_tp = (((t8548_g))(t53460_ar))(t53457_ar)
    t53462_tp = t5809_g("!f:num->A. f = FCONS (f 0) (f o SUC)")
    t53463_ar = (t53462_tp, t53461_tp)
    t9927_g(t53463_ar)
end
# source ind_types.ml:294:1419773
const t53464_g = let
    t53465_ar = t5809_g("FNIL (n:num) = @x:A. T")
    ((t41122_g))(t53465_ar)
end
# source ind_types.ml:302:1420150
const t53466_g = let
    l53467_zero = t5809_g("0")
    l53468_suc = t5809_g("SUC")
    l53471_sucivate = (t53469_a) -> begin
    @nospecialize t53469_a
        t53470_ar = (((t268_g))(mk_comb))(l53468_suc)
    return t431_g(t53469_a, t53470_ar, l53467_zero)
end
    l53489_SCRUB_EQUATIONS = (t53472_a) -> begin
    @nospecialize t53472_a
        return (t53473_a) -> begin
    @nospecialize t53473_a
            return (t53474_a) -> begin
    @nospecialize t53474_a
                l53479_theta = (((t339_g))((t53475_a) -> begin
    @nospecialize t53475_a
                    t53476_lv = dest_eq(t53475_a)
                    l53477_l = getfield((t53476_lv), 1)
                    l53478_r = getfield((t53476_lv), 2)
    return (l53478_r, l53477_l)
end))(t53472_a)
                t53480_ar = t450_g(t6650_g, t53472_a, t53474_a)
                l53481_th1 = INST(l53479_theta, t53480_ar)
                l53486_th2 = t463_g((t53482_a) -> begin
    @nospecialize t53482_a
                    l53483_r = getfield((t53482_a), 1)
                    return (t53484_a) -> begin
    @nospecialize t53484_a
                        t53485_ar = REFL(l53483_r)
    return (((t6613_g))(t53484_a))(t53485_ar)
end
end, l53479_theta, l53481_th1)
                t53487_ar = hyp(l53486_th2)
                t53488_ifr = nothing
                if (t809_g(t53487_ar, t53473_a))
                    t53488_ifr = l53486_th2
                else
                    t53488_ifr = ml_failwith("SCRUB_EQUATIONS")
                end
    return t53488_ifr
end
end
end
    l53490_t_tm = t5809_g("T")
    l53491_n_tm = t5809_g("n:num")
    l53492_beps_tm = t5809_g("@x:bool. T")
    t53493_cell = MLRef(nothing)
    t53493_cell[] = (t53494_a) -> begin
    @nospecialize t53494_a
        return (t53495_a) -> begin
    @nospecialize t53495_a
            t53496_ifr = nothing
            if (ml_eq(t53494_a, NIL))
                t53496_ifr = t53495_a
            else
                l53497_h1 = t325_g(t53494_a)
                l53498_s1_ = t332_g(t53494_a)
                t53499_tryr = nothing
                try
                    t53502_lv = t710_g((t53501_a) -> begin
    @nospecialize t53501_a
    return ml_eq(t53501_a, l53497_h1)
end, t53495_a)
                    l53503_s2_ = getfield((t53502_lv), 2)
                    t53504_c = (((t53493_cell[]))(l53498_s1_))(l53503_s2_)
                    t53499_tryr = PCons(l53497_h1, t53504_c)
                catch t53505_exn
                    if !(t53505_exn isa MLException); rethrow(); end
                    t53500_tryd = false
                    if !t53500_tryd
                        if ((t53505_exn) isa HolError)
                            t53506_c = (((t53493_cell[]))(l53498_s1_))(t53495_a)
                            t53499_tryr = PCons(l53497_h1, t53506_c)
                            t53500_tryd = true
                        end
                    end
                    if !t53500_tryd; rethrow(); end
                end
                t53496_ifr = t53499_tryr
            end
    return t53496_ifr
end
end
    l53648_justify_inductive_type_model = (t53507_a) -> begin
    @nospecialize t53507_a
        t53508_lv = t855_g(t53507_a)
        l53509_newtys = getfield((t53508_lv), 1)
        l53510_rights = getfield((t53508_lv), 2)
        t53511_ar = t339_g(ml_snd)
        t53512_ar = (((t301_g))(ml_curried(ml_append_list, 2)))(t53511_ar)
        l53513_tyargls = t450_g(t53512_ar, l53510_rights, NIL)
        t53514_ar = (((t289_g))(t796_g))(l53509_newtys)
        t53515_ar = (((t301_g))(t53493_cell[]))(t53514_ar)
        l53516_alltys = t450_g(t53515_ar, l53513_tyargls, NIL)
        l53520_epstms = (((t339_g))((t53517_a) -> begin
    @nospecialize t53517_a
            t53518_tp = mk_var(("v", t53517_a))
            t53519_ar = (t53518_tp, l53490_t_tm)
    return ((t13547_g))(t53519_ar)
end))(l53516_alltys)
        t53521_tryr = nothing
        try
            t53521_tryr = t476_g((t53523_a) -> begin
    @nospecialize t53523_a
                return (t53524_a) -> begin
    @nospecialize t53524_a
    return mk_type(("prod", PCons(t53523_a, PCons(t53524_a, NIL))))
end
end, l53516_alltys)
        catch t53525_exn
            if !(t53525_exn isa MLException); rethrow(); end
            t53522_tryd = false
            if !t53522_tryd
                if ((t53525_exn) isa HolError)
                    t53521_tryr = bool_ty
                    t53522_tryd = true
                end
            end
            if !t53522_tryd; rethrow(); end
        end
        l53526_pty = t53521_tryr
        l53527_recty = mk_type(("recspace", PCons(l53526_pty, NIL)))
        l53528_constr = mk_const(("CONSTR", PCons((l53526_pty, aty), NIL)))
        l53529_fcons = mk_const(("FCONS", PCons((l53527_recty, aty), NIL)))
        l53530_bot = mk_const(("BOTTOM", PCons((l53526_pty, aty), NIL)))
        l53531_bottail = mk_abs((l53491_n_tm, l53530_bot))
        l53583_mk_constructor = (t53532_a) -> begin
    @nospecialize t53532_a
            return (t53533_a) -> begin
    @nospecialize t53533_a
                l53534_cname = getfield((t53533_a), 1)
                l53535_cargs = getfield((t53533_a), 2)
                l53538_ttys = (((t339_g))((t53536_a) -> begin
    @nospecialize t53536_a
                    t53537_ifr = nothing
                    if (t764_g(t53536_a, l53509_newtys))
                        t53537_ifr = l53527_recty
                    else
                        t53537_ifr = t53536_a
                    end
    return t53537_ifr
end))(l53535_cargs)
                l53539_args = ((((t2373_g))("a"))(NIL))(l53538_ttys)
                t53542_lv = t653_g((t53540_a) -> begin
    @nospecialize t53540_a
                    t53541_ar = type_of(t53540_a)
    return ml_eq(t53541_ar, l53527_recty)
end, l53539_args)
                l53543_rargs = getfield((t53542_lv), 1)
                l53544_iargs = getfield((t53542_lv), 2)
                t53545_cell = MLRef(nothing)
                t53545_cell[] = (t53546_a) -> begin
    @nospecialize t53546_a
                    return (t53547_a) -> begin
    @nospecialize t53547_a
                        return (t53548_a) -> begin
    @nospecialize t53548_a
                            t53549_ifr = nothing
                            if (ml_eq(t53547_a, NIL))
                                t53549_ifr = NIL
                            else
                                l53550_ty = t325_g(t53547_a)
                                t53551_tryr = nothing
                                try
                                    t53555_lv = t710_g((t53553_a) -> begin
    @nospecialize t53553_a
                                        t53554_ar = type_of(t53553_a)
    return ml_eq(t53554_ar, l53550_ty)
end, t53548_a)
                                    l53556_a = getfield((t53555_lv), 1)
                                    l53557_iargs_ = getfield((t53555_lv), 2)
                                    t53558_ar = t332_g(t53547_a)
                                    t53559_ar = t332_g(t53546_a)
                                    t53560_c = ((((t53545_cell[]))(t53559_ar))(t53558_ar))(l53557_iargs_)
                                    t53551_tryr = PCons(l53556_a, t53560_c)
                                catch t53561_exn
                                    if !(t53561_exn isa MLException); rethrow(); end
                                    t53552_tryd = false
                                    if !t53552_tryd
                                        if ((t53561_exn) isa HolError)
                                            t53562_ar = t332_g(t53547_a)
                                            t53563_ar = t332_g(t53546_a)
                                            t53564_c = ((((t53545_cell[]))(t53563_ar))(t53562_ar))(t53548_a)
                                            t53565_c = t325_g(t53546_a)
                                            t53551_tryr = PCons(t53565_c, t53564_c)
                                            t53552_tryd = true
                                        end
                                    end
                                    if !t53552_tryd; rethrow(); end
                                end
                                t53549_ifr = t53551_tryr
                            end
    return t53549_ifr
end
end
end
                t53566_tryr = nothing
                try
                    t53568_ar = ((((t53545_cell[]))(l53520_epstms))(l53516_alltys))(l53544_iargs)
                    t53569_ar = ((t268_g))(t41104_g)
                    t53566_tryr = t476_g(t53569_ar, t53568_ar)
                catch t53570_exn
                    if !(t53570_exn isa MLException); rethrow(); end
                    t53567_tryd = false
                    if !t53567_tryd
                        if ((t53570_exn) isa HolError)
                            t53566_tryr = l53492_beps_tm
                            t53567_tryd = true
                        end
                    end
                    if !t53567_tryd; rethrow(); end
                end
                l53571_iarg = t53566_tryr
                t53572_ar = ((t2126_g))(l53529_fcons)
                l53573_rarg = t450_g(t53572_ar, l53543_rargs, l53531_bottail)
                t53574_ar = (((t339_g))(type_of))(l53539_args)
                l53575_conty = t450_g(ml_curried(mk_fun_ty, 2), t53574_ar, l53527_recty)
                t53576_c = t43355_g(t53532_a)
                t53577_tp = PCons(t53576_c, PCons(l53571_iarg, PCons(l53573_rarg, NIL)))
                t53578_ar = (l53528_constr, t53577_tp)
                l53579_condef = t1818_g(t53578_ar)
                t53580_tp = t1824_g((l53539_args, l53579_condef))
                t53581_tp = mk_var((l53534_cname, l53575_conty))
                t53582_ar = (t53581_tp, t53580_tp)
    return mk_eq(t53582_ar)
end
end
        t53584_cell = MLRef(nothing)
        t53584_cell[] = (t53585_a) -> begin
    @nospecialize t53585_a
            return (t53586_a) -> begin
    @nospecialize t53586_a
                t53587_ifr = nothing
                if (ml_eq(t53586_a, NIL))
                    t53587_ifr = NIL
                else
                    t53588_ar = t332_g(t53586_a)
                    t53589_ar = ml_iadd(t53585_a, 1)
                    t53590_c = (((t53584_cell[]))(t53589_ar))(t53588_ar)
                    t53591_ar = t325_g(t53586_a)
                    t53592_c = (((l53583_mk_constructor))(t53585_a))(t53591_ar)
                    t53587_ifr = PCons(t53592_c, t53590_c)
                end
    return t53587_ifr
end
end
        t53593_ar = t450_g(ml_curried(ml_append_list, 2), l53510_rights, NIL)
        l53594_condefs = (((t53584_cell[]))(0))(t53593_ar)
        l53595_conths = (((t339_g))(ASSUME))(l53594_condefs)
        l53596_predty = mk_fun_ty(l53527_recty, bool_ty)
        l53603_edefs = t450_g((t53597_a) -> begin
    @nospecialize t53597_a
            l53598_x = getfield((t53597_a), 1)
            l53599_l = getfield((t53597_a), 2)
            return (t53600_a) -> begin
    @nospecialize t53600_a
                t53602_ar = (((t339_g))((t53601_a) -> begin
    @nospecialize t53601_a
    return (l53598_x, t53601_a)
end))(l53599_l)
    return ml_append_list(t53602_ar, t53600_a)
end
end, t53507_a, NIL)
        l53608_idefs = t384_g((t53604_a) -> begin
    @nospecialize t53604_a
            l53605_r = getfield((t53604_a), 1)
            l53606_atys = getfield((getfield((t53604_a), 2)), 2)
            return (t53607_a) -> begin
    @nospecialize t53607_a
    return ((l53605_r, l53606_atys), t53607_a)
end
end, l53603_edefs, l53594_condefs)
        l53639_mk_rule = (t53609_a) -> begin
    @nospecialize t53609_a
            l53610_r = getfield((getfield((t53609_a), 1)), 1)
            l53611_a = getfield((getfield((t53609_a), 1)), 2)
            l53612_condef = getfield((t53609_a), 2)
            t53613_lv = dest_eq(l53612_condef)
            l53614_left = getfield((t53613_lv), 1)
            l53615_right = getfield((t53613_lv), 2)
            t53616_lv = ((t1830_g))(l53615_right)
            l53617_args = getfield((t53616_lv), 1)
            l53618_bod = getfield((t53616_lv), 2)
            l53619_lapp = t1818_g((l53614_left, l53617_args))
            l53629_conds = t488_g((t53620_a) -> begin
    @nospecialize t53620_a
                return (t53621_a) -> begin
    @nospecialize t53621_a
                    return (t53622_a) -> begin
    @nospecialize t53622_a
                        t53623_ifr = nothing
                        if (t764_g(t53621_a, l53509_newtys))
                            t53624_tp = dest_vartype(t53621_a)
                            t53625_ar = (t53624_tp, l53596_predty)
                            t53626_tp = mk_var(t53625_ar)
                            t53627_ar = (t53626_tp, t53620_a)
                            t53628_c = mk_comb(t53627_ar)
                            t53623_ifr = PCons(t53628_c, t53622_a)
                        else
                            t53623_ifr = t53622_a
                        end
    return t53623_ifr
end
end
end, l53617_args, l53611_a, NIL)
            t53630_tp = dest_vartype(l53610_r)
            t53631_ar = (t53630_tp, l53596_predty)
            t53632_tp = mk_var(t53631_ar)
            t53633_ar = (t53632_tp, l53619_lapp)
            l53634_conc = mk_comb(t53633_ar)
            t53635_ifr = nothing
            if (ml_eq(l53629_conds, NIL))
                t53635_ifr = l53634_conc
            else
                t53636_tp = ((t6506_g))(l53629_conds)
                t53637_ar = (t53636_tp, l53634_conc)
                t53635_ifr = ((t6612_g))(t53637_ar)
            end
            l53638_rule = t53635_ifr
    return t6789_g((l53617_args, l53638_rule))
end
        t53640_ar = (((t339_g))(l53639_mk_rule))(l53608_idefs)
        l53641_rules = ((t6506_g))(t53640_ar)
        l53642_th0 = ((t12885_g))(l53641_rules)
        l53643_th1 = ((t12977_g))(l53642_th0)
        t53644_lv = t6602_g(l53643_th1)
        l53645_th2a = getfield((t53644_lv), 1)
        l53646_th2bc = getfield((t53644_lv), 2)
        l53647_th2b = ((t6550_g))(l53646_th2bc)
    return (l53595_conths, l53645_th2a, l53647_th2b)
end
    l53720_prove_model_inhabitation = (t53649_a) -> begin
    @nospecialize t53649_a
        t53650_ar = hyp(t53649_a)
        l53651_hvs = freesl(t53650_ar)
        t53652_cell = MLRef(nothing)
        t53652_cell[] = (t53653_a) -> begin
    @nospecialize t53653_a
            t53654_ar = concl(t53653_a)
            t53655_ar = ((t2144_g))(t53654_ar)
            t53656_ifr = nothing
            if (ml_not(t53655_ar))
                t53656_ifr = t53653_a
            else
                t53657_ar = concl(t53653_a)
                t53658_ar = rand(t53657_ar)
                l53659_v = t1806_g(t53658_ar)
                t53660_ar = concl(t53653_a)
                t53661_ar = frees(t53660_ar)
                t53662_ar = ml_append_list(l53651_hvs, t53661_ar)
                t53663_ar = variant(t53662_ar, l53659_v)
                t53664_ar = (((t6794_g))(t53663_ar))(t53653_a)
                t53656_ifr = ((t53652_cell[]))(t53664_ar)
            end
    return t53656_ifr
end
        t53665_ar = ((t6609_g))(t53649_a)
        l53666_srules = (((t339_g))(t53652_cell[]))(t53665_ar)
        t53667_ar = (((t301_g))(t2142_g))(concl)
        t53668_lv = t653_g(t53667_ar, l53666_srules)
        l53669_imps = getfield((t53668_lv), 1)
        l53670_bases = getfield((t53668_lv), 2)
        t53671_ar = (((t301_g))(rand))(concl)
        t53672_ar = (((t339_g))(t53671_ar))(l53669_imps)
        t53673_ar = (((t339_g))(concl))(l53670_bases)
        l53674_concs = ml_append_list(t53673_ar, t53672_ar)
        t53675_ar = ((t441_g))(rator)
        t53676_ar = (((t339_g))(t53675_ar))(l53674_concs)
        l53677_preds = t918_g(t53676_ar)
        t53678_cell = MLRef(nothing)
        t53678_cell[] = (t53679_a) -> begin
    @nospecialize t53679_a
            return (t53680_a) -> begin
    @nospecialize t53680_a
                t53681_ar = (((t301_g))(ml_fst))(t1829_g)
                t53682_ar = (((t301_g))(t53681_ar))(concl)
                t53683_ar = (((t339_g))(t53682_ar))(t53680_a)
                l53684_dunnit = t918_g(t53683_ar)
                l53691_useful = t640_g((t53685_a) -> begin
    @nospecialize t53685_a
                    t53686_ar = concl(t53685_a)
                    t53687_ar = rand(t53686_ar)
                    t53688_ar = ((t1829_g))(t53687_ar)
                    t53689_ar = ml_fst(t53688_ar)
                    t53690_ar = t764_g(t53689_ar, l53684_dunnit)
    return ml_not(t53690_ar)
end, t53679_a)
                t53692_ifr = nothing
                if (ml_eq(l53691_useful, NIL))
                    t53692_ifr = t53680_a
                else
                    l53711_follow_horn = (t53693_a) -> begin
    @nospecialize t53693_a
                        t53694_ar = concl(t53693_a)
                        t53695_ar = ((t5817_g))(t53694_ar)
                        t53696_ar = ((t2141_g))(t53695_ar)
                        t53697_ar = (((t301_g))(ml_fst))(t1829_g)
                        l53698_preds = (((t339_g))(t53697_ar))(t53696_ar)
                        l53704_asms = (((t339_g))((t53699_a) -> begin
    @nospecialize t53699_a
    return t684_g((t53700_a) -> begin
    @nospecialize t53700_a
                                t53701_ar = concl(t53700_a)
                                t53702_ar = ((t1829_g))(t53701_ar)
                                t53703_ar = ml_fst(t53702_ar)
    return ml_eq(t53703_ar, t53699_a)
end, t53680_a)
end))(l53698_preds)
                        l53705_ath = t476_g(t6508_g, l53704_asms)
                        t53706_ar = concl(l53705_ath)
                        t53707_ar = concl(t53693_a)
                        t53708_ar = ((t5817_g))(t53707_ar)
                        t53709_ar = ((((t7544_g))(NIL))(t53708_ar))(t53706_ar)
                        t53710_ar = (((t7437_g))(t53709_ar))(t53693_a)
    return (((t6613_g))(t53710_ar))(l53705_ath)
end
                    l53712_newth = t695_g(l53711_follow_horn, l53691_useful)
                    t53692_ifr = (((t53678_cell[]))(t53679_a))(PCons(l53712_newth, t53680_a))
                end
    return t53692_ifr
end
end
        l53713_ithms = (((t53678_cell[]))(l53669_imps))(l53670_bases)
        l53719_exths = (((t339_g))((t53714_a) -> begin
    @nospecialize t53714_a
    return t684_g((t53715_a) -> begin
    @nospecialize t53715_a
                t53716_ar = concl(t53715_a)
                t53717_ar = ((t1829_g))(t53716_ar)
                t53718_ar = ml_fst(t53717_ar)
    return ml_eq(t53718_ar, t53714_a)
end, l53713_ithms)
end))(l53677_preds)
    return l53719_exths
end
    l53755_define_inductive_type = (t53721_a) -> begin
    @nospecialize t53721_a
        return (t53722_a) -> begin
    @nospecialize t53722_a
            l53723_extm = concl(t53722_a)
            t53724_ar = ((t1829_g))(l53723_extm)
            l53725_epred = ml_fst(t53724_ar)
            t53726_ar = dest_var(l53725_epred)
            l53727_ename = ml_fst(t53726_ar)
            t53728_ar = hyp(t53722_a)
            t53731_ar = t684_g((t53729_a) -> begin
    @nospecialize t53729_a
                t53730_ar = ((t5817_g))(t53729_a)
    return ml_eq(t53730_ar, l53725_epred)
end, t53728_ar)
            l53732_th1 = ASSUME(t53731_ar)
            t53733_ar = concl(l53732_th1)
            t53734_ar = rand(t53733_ar)
            t53735_ar = t6340_g(t53721_a, t53734_ar)
            l53736_th2 = TRANS(l53732_th1, t53735_ar)
            t53737_ar = rand(l53723_extm)
            t53738_ar = t5860_g(l53736_th2, t53737_ar)
            l53739_th3 = EQ_MP(t53738_ar, t53722_a)
            l53740_ceqs = (((t339_g))(concl))(t53721_a)
            t53741_ar = hyp(l53739_th3)
            l53742_peqs = t796_g(t53741_ar, l53740_ceqs)
            t53743_ar = ((((l53489_SCRUB_EQUATIONS))(l53742_peqs))(l53740_ceqs))(l53739_th3)
            l53744_th4 = ((((l53489_SCRUB_EQUATIONS))(l53740_ceqs))(NIL))(t53743_ar)
            l53745_mkname = ml_string_concat("_mk_", l53727_ename)
            l53746_destname = ml_string_concat("_dest_", l53727_ename)
            t53747_lv = new_basic_type_definition(l53727_ename, (l53745_mkname, l53746_destname), l53744_th4)
            l53748_bij1 = getfield((t53747_lv), 1)
            l53749_bij2 = getfield((t53747_lv), 2)
            t53750_ar = concl(l53749_bij2)
            t53751_ar = rand(t53750_ar)
            t53752_ar = rand(t53751_ar)
            l53753_bij2a = t5860_g(l53736_th2, t53752_ar)
            l53754_bij2b = TRANS(l53753_bij2a, l53749_bij2)
    return (l53748_bij1, l53754_bij2b)
end
end
    l53820_define_inductive_type_constructor = (t53756_a) -> begin
    @nospecialize t53756_a
        return (t53757_a) -> begin
    @nospecialize t53757_a
            return (t53758_a) -> begin
    @nospecialize t53758_a
                t53759_ar = concl(t53758_a)
                t53760_lv = ((t2146_g))(t53759_ar)
                l53761_avs = getfield((t53760_lv), 1)
                l53762_bod = getfield((t53760_lv), 2)
                t53763_ifr = nothing
                if (((t2142_g))(l53762_bod))
                    t53764_tp = rand(l53762_bod)
                    t53765_ar = ((t5817_g))(l53762_bod)
                    t53766_tp = ((t2141_g))(t53765_ar)
                    t53763_ifr = (t53766_tp, t53764_tp)
                else
                    t53763_ifr = (NIL, l53762_bod)
                end
                t53767_lv = t53763_ifr
                l53768_asms = getfield((t53767_lv), 1)
                l53769_conc = getfield((t53767_lv), 2)
                l53770_asmlist = (((t339_g))(dest_comb))(l53768_asms)
                t53771_lv = dest_comb(l53769_conc)
                l53772_cpred = getfield((t53771_lv), 1)
                l53773_cterm = getfield((t53771_lv), 2)
                t53774_lv = ((t1829_g))(l53773_cterm)
                l53775_oldcon = getfield((t53774_lv), 1)
                l53776_oldargs = getfield((t53774_lv), 2)
                l53793_modify_arg = (t53777_a) -> begin
    @nospecialize t53777_a
                    t53778_tryr = nothing
                    try
                        t53780_ar = t829_g(t53777_a, l53770_asmlist)
                        t53781_ar = t816_g(t53780_ar, t53757_a)
                        l53782_dest = ml_snd(t53781_ar)
                        t53783_ar = type_of(l53782_dest)
                        t53784_ar = dest_type(t53783_ar)
                        t53785_ar = ml_snd(t53784_ar)
                        l53786_ty_ = t325_g(t53785_ar)
                        t53787_ar = dest_var(t53777_a)
                        t53788_tp = ml_fst(t53787_ar)
                        t53789_ar = (t53788_tp, l53786_ty_)
                        l53790_v_ = mk_var(t53789_ar)
                        t53791_tp = mk_comb((l53782_dest, l53790_v_))
                        t53778_tryr = (t53791_tp, l53790_v_)
                    catch t53792_exn
                        if !(t53792_exn isa MLException); rethrow(); end
                        t53779_tryd = false
                        if !t53779_tryd
                            if ((t53792_exn) isa HolError)
                                t53778_tryr = (t53777_a, t53777_a)
                                t53779_tryd = true
                            end
                        end
                        if !t53779_tryd; rethrow(); end
                    end
    return t53778_tryr
end
                t53794_ar = (((t339_g))(l53793_modify_arg))(l53776_oldargs)
                t53795_lv = t855_g(t53794_ar)
                l53796_newrights = getfield((t53795_lv), 1)
                l53797_newargs = getfield((t53795_lv), 2)
                t53798_ar = t816_g(l53772_cpred, t53757_a)
                l53799_retmk = ml_fst(t53798_ar)
                t53800_tp = t1818_g((l53775_oldcon, l53796_newrights))
                t53801_ar = (l53799_retmk, t53800_tp)
                l53802_defbod = mk_comb(t53801_ar)
                l53803_defrt = t1824_g((l53797_newargs, l53802_defbod))
                l53807_expth = t684_g((t53804_a) -> begin
    @nospecialize t53804_a
                    t53805_ar = concl(t53804_a)
                    t53806_ar = ((t5817_g))(t53805_ar)
    return ml_eq(t53806_ar, l53775_oldcon)
end, t53756_a)
                l53808_rexpth = t6340_g(PCons(l53807_expth, NIL), l53803_defrt)
                t53809_tp = type_of(l53803_defrt)
                t53810_ar = dest_var(l53775_oldcon)
                t53811_tp = ml_fst(t53810_ar)
                t53812_ar = (t53811_tp, t53809_tp)
                l53813_deflf = mk_var(t53812_ar)
                t53814_ar = concl(l53808_rexpth)
                t53815_tp = rand(t53814_ar)
                t53816_ar = (l53813_deflf, t53815_tp)
                t53817_ar = mk_eq(t53816_ar)
                l53818_defth = ((t41122_g))(t53817_ar)
                t53819_ar = t5870_g(l53808_rexpth)
    return TRANS(l53818_defth, t53819_ar)
end
end
end
    l53874_instantiate_induction_theorem = (t53821_a) -> begin
    @nospecialize t53821_a
        return (t53822_a) -> begin
    @nospecialize t53822_a
            t53823_ar = concl(t53822_a)
            t53824_lv = ((t2146_g))(t53823_ar)
            l53825_avs = getfield((t53824_lv), 1)
            l53826_bod = getfield((t53824_lv), 2)
            t53827_ar = rand(l53826_bod)
            t53828_ar = ((t2141_g))(t53827_ar)
            t53829_ar = ((t441_g))(rator)
            t53830_ar = ((t441_g))(rator)
            t53831_ar = (((t309_g))(t53830_ar))(t53829_ar)
            t53832_ar = (((t301_g))(t53831_ar))(t2143_g)
            t53833_ar = (((t301_g))(t53832_ar))(t1812_g)
            t53834_ar = (((t301_g))(t53833_ar))(rand)
            l53835_corlist = (((t339_g))(t53834_ar))(t53828_ar)
            l53839_consindex_ = (((t339_g))((t53836_a) -> begin
    @nospecialize t53836_a
                l53837_w = t829_g(t53836_a, l53835_corlist)
                t53838_tp = t816_g(l53837_w, t53821_a)
    return (l53837_w, t53838_tp)
end))(l53825_avs)
            t53840_ar = (((t301_g))(t325_g))(ml_snd)
            t53841_ar = (((t301_g))(t53840_ar))(dest_type)
            t53842_ar = (((t301_g))(t53841_ar))(type_of)
            t53843_ar = (((t301_g))(t53842_ar))(ml_fst)
            t53844_ar = (((t301_g))(t53843_ar))(ml_snd)
            l53845_recty = t301_g(t53844_ar, t325_g, t53821_a)
            t53846_ar = (((t301_g))(t325_g))(ml_snd)
            t53847_ar = (((t301_g))(t53846_ar))(dest_type)
            t53848_ar = (((t301_g))(t53847_ar))(type_of)
            t53849_ar = (((t301_g))(t53848_ar))(ml_snd)
            t53850_ar = (((t301_g))(t53849_ar))(ml_snd)
            l53851_newtys = (((t339_g))(t53850_ar))(l53839_consindex_)
            t53852_ar = (((t289_g))(ml_curried(mk_fun_ty, 2)))(bool_ty)
            l53853_ptypes = (((t339_g))(t53852_ar))(l53851_newtys)
            l53854_preds = ((((t2373_g))("P"))(NIL))(l53853_ptypes)
            t53855_ar = ((t284_g))(l53845_recty)
            t53856_ar = (((t339_g))(t53855_ar))(l53854_preds)
            l53857_args = ((((t2373_g))("x"))(NIL))(t53856_ar)
            t53858_ar = t842_g(l53854_preds, l53857_args)
            l53873_lambs = t384_g((t53859_a) -> begin
    @nospecialize t53859_a
                l53860_r = getfield((t53859_a), 1)
                l53861_m = getfield((getfield((t53859_a), 2)), 1)
                l53862_d = getfield((getfield((t53859_a), 2)), 2)
                return (t53863_a) -> begin
    @nospecialize t53863_a
                    l53864_p = getfield((t53863_a), 1)
                    l53865_a = getfield((t53863_a), 2)
                    t53866_tp = mk_comb((l53861_m, l53865_a))
                    t53867_ar = (l53864_p, t53866_tp)
                    t53868_tp = mk_comb(t53867_ar)
                    t53869_tp = mk_comb((l53860_r, l53865_a))
                    t53870_ar = (t53869_tp, t53868_tp)
                    t53871_tp = ((t6505_g))(t53870_ar)
                    t53872_ar = (l53865_a, t53871_tp)
    return mk_abs(t53872_ar)
end
end, l53839_consindex_, t53858_ar)
    return t6823_g(l53873_lambs, t53822_a)
end
end
    l53893_RULE_INSTANCE = (t53875_a) -> begin
    @nospecialize t53875_a
        return (t53876_a) -> begin
    @nospecialize t53876_a
            t53877_ar = concl(t53875_a)
            t53878_lv = ((t2146_g))(t53877_ar)
            l53879_avs = getfield((t53878_lv), 1)
            l53880_bod = getfield((t53878_lv), 2)
            t53881_ifr = nothing
            if (((t2142_g))(l53880_bod))
                t53881_ifr = rand(l53880_bod)
            else
                t53881_ifr = l53880_bod
            end
            t53882_ar = t53881_ifr
            l53883_cpat = rand(t53882_ar)
            t53884_ar = ((t1829_g))(l53883_cpat)
            t53885_ar = ml_snd(t53884_ar)
            t53886_bl = ml_eq(t53885_ar, l53879_avs)
            t53887_br = false
            if t53886_bl
                t53888_ar = t441_g(rator, t53876_a)
                t53889_ar = t441_g(rator, l53883_cpat)
                t53887_br = ml_eq(t53889_ar, t53888_ar)
            end
            t53890_ifr = nothing
            if (t53887_br)
                t53891_ar = ((t1829_g))(t53876_a)
                t53892_ar = ml_snd(t53891_ar)
                t53890_ifr = t6823_g(t53892_ar, t53875_a)
            else
                t53890_ifr = ml_failwith("RULE_INSTANCE")
            end
    return t53890_ifr
end
end
    l53922_quantified_tybijs = (t53894_a) -> begin
    @nospecialize t53894_a
        l53921_qbij = (t53895_a) -> begin
    @nospecialize t53895_a
            l53896_th1 = getfield((t53895_a), 1)
            l53897_th2 = getfield((t53895_a), 2)
            t53898_ar = concl(l53897_th2)
            l53899_l = ((t5817_g))(t53898_ar)
            t53900_tp = rand(l53899_l)
            t53901_ar = concl(l53896_th1)
            t53902_ar = ((t5817_g))(t53901_ar)
            t53903_tp = rand(t53902_ar)
            t53904_c = (t53903_tp, t53900_tp)
            t53905_ar = PCons(t53904_c, NIL)
            l53906_th3 = INST(t53905_ar, l53897_th2)
            t53907_ar = concl(l53897_th2)
            t53908_ar = rand(t53907_ar)
            t53909_ar = ((t5817_g))(t53908_ar)
            t53910_ar = rator(t53909_ar)
            l53911_th4 = (((t5853_g))(t53910_ar))(l53896_th1)
            t53912_ar = t5870_g(l53906_th3)
            t53913_ar = EQ_MP(t53912_ar, l53911_th4)
            t53914_ar = concl(l53896_th1)
            t53915_ar = rand(t53914_ar)
            t53916_tp = (((t6899_g))(t53915_ar))(t53913_ar)
            t53917_ar = rand(l53899_l)
            t53918_tp = (((t6899_g))(t53917_ar))(l53897_th2)
            t53919_tp = (t53918_tp, t53916_tp)
            t53920_tp = rator(l53899_l)
    return (t53920_tp, t53919_tp)
end
    return (((t339_g))(l53921_qbij))(t53894_a)
end
    l53932_TYBIJ_RULE = (t53923_a) -> begin
    @nospecialize t53923_a
        return (t53924_a) -> begin
    @nospecialize t53924_a
            t53925_ar = concl(t53924_a)
            t53926_lv = dest_comb(t53925_ar)
            l53927_p = getfield((t53926_lv), 1)
            l53928_x = getfield((t53926_lv), 2)
            t53929_ar = t816_g(l53927_p, t53923_a)
            t53930_ar = ml_fst(t53929_ar)
            t53931_ar = (((t6794_g))(l53928_x))(t53930_ar)
    return EQ_MP(t53931_ar, t53924_a)
end
end
    l54032_pullback_induction_clause = (t53933_a) -> begin
    @nospecialize t53933_a
        return (t53934_a) -> begin
    @nospecialize t53934_a
            t53935_ar = (((t339_g))(t5870_g))(t53934_a)
            t53936_ar = (((t431_g))(3))(t5977_g)
            l53937_PRERULE = t11261_g(t53936_ar, t53935_ar)
            l53938_qbijs = ((l53922_quantified_tybijs))(t53933_a)
            t53939_ar = ((l53932_TYBIJ_RULE))(l53938_qbijs)
            l53940_IPRULE = (((t301_g))(t5870_g))(t53939_ar)
    return (t53941_a) -> begin
    @nospecialize t53941_a
                return (t53942_a) -> begin
    @nospecialize t53942_a
                    t53943_lv = ((t2146_g))(t53942_a)
                    l53944_avs = getfield((t53943_lv), 1)
                    l53945_bimp = getfield((t53943_lv), 2)
                    t53946_ifr = nothing
                    if (((t2142_g))(l53945_bimp))
                        t53947_lv = ((t2143_g))(l53945_bimp)
                        l53948_ant = getfield((t53947_lv), 1)
                        l53949_con = getfield((t53947_lv), 2)
                        t53950_ar = ASSUME(l53948_ant)
                        t53951_ar = ((t6609_g))(t53950_ar)
                        t53952_ar = ((t6333_g))(t5839_g)
                        l53953_ths = (((t339_g))(t53952_ar))(t53951_ar)
                        t53954_ar = (((t339_g))(t6602_g))(l53953_ths)
                        t53955_lv = t855_g(t53954_ar)
                        l53956_tths = getfield((t53955_lv), 1)
                        l53957_pths = getfield((t53955_lv), 2)
                        t53958_ar = t476_g(t6508_g, l53956_tths)
                        t53959_ar = t6823_g(l53944_avs, t53941_a)
                        l53960_tth = (((t6613_g))(t53959_ar))(t53958_ar)
                        l53961_mths = (((t339_g))(l53940_IPRULE))(PCons(l53960_tth, l53956_tths))
                        l53962_conth1 = t5839_g(l53949_con)
                        t53963_ar = concl(l53962_conth1)
                        l53964_contm1 = rand(t53963_ar)
                        t53965_ar = rand(l53964_contm1)
                        t53966_ar = t332_g(l53961_mths)
                        t53967_ar = t6340_g(t53966_ar, t53965_ar)
                        t53968_ar = rator(l53964_contm1)
                        t53969_ar = (((t5853_g))(t53968_ar))(t53967_ar)
                        l53970_conth2 = TRANS(l53962_conth1, t53969_ar)
                        l53971_conth3 = ((l53937_PRERULE))(l53970_conth2)
                        l53972_lctms = (((t339_g))(concl))(l53957_pths)
                        t53973_ar = concl(l53971_conth3)
                        t53974_ar = rand(t53973_ar)
                        t53975_tp = rand(t53974_ar)
                        t53976_tp = ((t6506_g))(l53972_lctms)
                        t53977_ar = (t53976_tp, t53975_tp)
                        l53978_asmin = ((t6612_g))(t53977_ar)
                        t53979_ar = ((t5817_g))(l53978_asmin)
                        t53980_ar = ((t2141_g))(t53979_ar)
                        l53981_argsin = (((t339_g))(rand))(t53980_ar)
                        l53988_argsgen = (((t339_g))((t53982_a) -> begin
    @nospecialize t53982_a
                            t53983_tp = type_of(t53982_a)
                            t53984_ar = rand(t53982_a)
                            t53985_ar = dest_var(t53984_ar)
                            t53986_tp = ml_fst(t53985_ar)
                            t53987_ar = (t53986_tp, t53983_tp)
    return mk_var(t53987_ar)
end))(l53981_argsin)
                        t53989_ar = t842_g(l53988_argsgen, l53981_argsin)
                        l53990_asmgen = (((t1894_g))(t53989_ar))(l53978_asmin)
                        t53991_ar = rand(l53990_asmgen)
                        t53992_ar = rand(t53991_ar)
                        t53993_ar = ((t1829_g))(t53992_ar)
                        t53994_tp = ml_snd(t53993_ar)
                        t53995_ar = (t53994_tp, l53990_asmgen)
                        l53996_asmquant = t6789_g(t53995_ar)
                        t53997_ar = ASSUME(l53996_asmquant)
                        t53998_ar = ((t6839_g))(t53997_ar)
                        t53999_ar = t842_g(l53981_argsin, l53988_argsgen)
                        l54000_th1 = INST(t53999_ar, t53998_ar)
                        t54001_ar = t476_g(t6508_g, l53957_pths)
                        l54002_th2 = (((t6613_g))(l54000_th1))(t54001_ar)
                        t54003_ar = (((t6508_g))(l53960_tth))(l54002_th2)
                        t54004_ar = t5870_g(l53971_conth3)
                        l54005_th3 = EQ_MP(t54004_ar, t54003_ar)
                        t54006_ar = (((t6650_g))(l53948_ant))(l54005_th3)
                        t54007_ar = (((t6920_g))(l53944_avs))(t54006_ar)
                        t53946_ifr = (((t6650_g))(l53996_asmquant))(t54007_ar)
                    else
                        l54008_con = l53945_bimp
                        l54009_conth2 = t5839_g(l54008_con)
                        l54010_th = t6823_g(l53944_avs, t53941_a)
                        t54011_ar = concl(l54009_conth2)
                        t54012_ar = rand(t54011_ar)
                        t54013_ar = ((t5817_g))(t54012_ar)
                        t54014_ar = concl(l54010_th)
                        t54015_ifr = nothing
                        if (ml_eq(t54014_ar, t54013_ar))
                            t54015_ifr = l54010_th
                        else
                            t54015_ifr = ml_failwith("pullback_induction_clause")
                        end
                        l54016_tth = t54015_ifr
                        l54017_conth3 = ((l53937_PRERULE))(l54009_conth2)
                        t54018_ar = concl(l54017_conth3)
                        t54019_ar = rand(t54018_ar)
                        l54020_asmgen = rand(t54019_ar)
                        t54021_ar = rand(l54020_asmgen)
                        t54022_ar = ((t1829_g))(t54021_ar)
                        t54023_tp = ml_snd(t54022_ar)
                        t54024_ar = (t54023_tp, l54020_asmgen)
                        l54025_asmquant = t6789_g(t54024_ar)
                        t54026_ar = ASSUME(l54025_asmquant)
                        l54027_th2 = ((t6839_g))(t54026_ar)
                        t54028_ar = (((t6508_g))(l54016_tth))(l54027_th2)
                        t54029_ar = t5870_g(l54017_conth3)
                        l54030_th3 = EQ_MP(t54029_ar, t54028_ar)
                        t54031_ar = (((t6920_g))(l53944_avs))(l54030_th3)
                        t53946_ifr = (((t6650_g))(l54025_asmquant))(t54031_ar)
                    end
    return t53946_ifr
end
end
end
end
    l54078_finish_induction_conclusion = (t54033_a) -> begin
    @nospecialize t54033_a
        return (t54034_a) -> begin
    @nospecialize t54034_a
            t54035_lv = t855_g(t54034_a)
            l54036_tybij1 = getfield((t54035_lv), 1)
            l54037_tybij2 = getfield((t54035_lv), 2)
            t54038_ar = t11261_g(t5990_g, l54037_tybij2)
            t54039_ar = (((t301_g))(t5990_g))(t5990_g)
            t54040_ar = (((t301_g))(t54039_ar))(t5977_g)
            t54041_ar = t11261_g(t54040_ar, l54036_tybij1)
            l54042_PRERULE = (((t301_g))(t54041_ar))(t54038_ar)
            l54043_FINRULE = t11261_g(t5977_g, l54036_tybij1)
    return (t54044_a) -> begin
    @nospecialize t54044_a
                t54045_ar = concl(t54044_a)
                t54046_lv = ((t2145_g))(t54045_ar)
                l54047_av = getfield((t54046_lv), 1)
                l54048_bimp = getfield((t54046_lv), 2)
                t54049_ar = rand(l54048_bimp)
                t54050_ar = rator(t54049_ar)
                t54051_ar = t1812_g(t54050_ar)
                l54052_pv = ((t5817_g))(t54051_ar)
                t54053_lv = dest_comb(l54052_pv)
                l54054_p = getfield((t54053_lv), 1)
                l54055_v = getfield((t54053_lv), 2)
                t54056_lv = t816_g(l54054_p, t54033_a)
                l54057_mk = getfield((t54056_lv), 1)
                l54058_dest = getfield((t54056_lv), 2)
                t54059_ar = type_of(l54058_dest)
                t54060_ar = dest_type(t54059_ar)
                t54061_ar = ml_snd(t54060_ar)
                l54062_ty = t325_g(t54061_ar)
                t54063_ar = dest_var(l54055_v)
                t54064_tp = ml_fst(t54063_ar)
                t54065_ar = (t54064_tp, l54062_ty)
                l54066_v_ = mk_var(t54065_ar)
                l54067_dv = mk_comb((l54058_dest, l54066_v_))
                t54068_ar = (((t6794_g))(l54067_dv))(t54044_a)
                l54069_th1 = ((l54042_PRERULE))(t54068_ar)
                t54070_ar = concl(l54069_th1)
                t54071_ar = ((t5817_g))(t54070_ar)
                t54072_ar = rand(t54071_ar)
                t54073_ar = REFL(t54072_ar)
                l54074_th2 = (((t6613_g))(l54069_th1))(t54073_ar)
                l54075_th3 = t6333_g(t5839_g, l54074_th2)
                t54076_ar = ((t6576_g))(l54075_th3)
                t54077_ar = ((l54043_FINRULE))(t54076_ar)
    return (((t6899_g))(l54066_v_))(t54077_ar)
end
end
end
    l54118_derive_induction_theorem = (t54079_a) -> begin
    @nospecialize t54079_a
        return (t54080_a) -> begin
    @nospecialize t54080_a
            return (t54081_a) -> begin
    @nospecialize t54081_a
                return (t54082_a) -> begin
    @nospecialize t54082_a
                    return (t54083_a) -> begin
    @nospecialize t54083_a
                        t54084_ar = concl(t54082_a)
                        t54085_ar = ((t5817_g))(t54084_ar)
                        t54086_ar = ((t2141_g))(t54085_ar)
                        t54087_ar = ((t6609_g))(t54083_a)
                        t54088_ar = (((l54032_pullback_induction_clause))(t54080_a))(t54081_a)
                        l54089_bths = t384_g(t54088_ar, t54087_ar, t54086_ar)
                        t54090_ar = (((t301_g))(t5817_g))(concl)
                        t54091_ar = (((t339_g))(t54090_ar))(l54089_bths)
                        l54092_asm = ((t6506_g))(t54091_ar)
                        t54093_ar = ASSUME(l54092_asm)
                        t54094_ar = ((t6609_g))(t54093_ar)
                        l54095_ths = t384_g(t6613_g, l54089_bths, t54094_ar)
                        t54096_ar = t476_g(t6508_g, l54095_ths)
                        l54097_th1 = (((t6613_g))(t54082_a))(t54096_ar)
                        t54098_ar = ((t6609_g))(l54097_th1)
                        t54099_ar = (((l54078_finish_induction_conclusion))(t54079_a))(t54080_a)
                        t54100_ar = (((t339_g))(t54099_ar))(t54098_ar)
                        l54101_th2 = t476_g(t6508_g, t54100_ar)
                        l54102_th3 = (((t6650_g))(l54092_asm))(l54101_th2)
                        t54103_ar = concl(l54102_th3)
                        t54104_ar = rand(t54103_ar)
                        t54105_ar = ((t2141_g))(t54104_ar)
                        t54106_ar = (((t301_g))(rator))(t1812_g)
                        t54107_ar = (((t301_g))(t54106_ar))(rand)
                        l54108_preds = (((t339_g))(t54107_ar))(t54105_ar)
                        l54109_th4 = (((t6920_g))(l54108_preds))(l54102_th3)
                        t54110_ar = hyp(l54109_th4)
                        t54111_ar = (((t339_g))(ml_fst))(t54079_a)
                        t54112_ar = (((t289_g))(t764_g))(t54111_ar)
                        t54113_ar = (((t301_g))(t54112_ar))(t5817_g)
                        l54114_pasms = t640_g(t54113_ar, t54110_ar)
                        t54115_ar = hyp(l54109_th4)
                        l54116_ceqs = t796_g(t54115_ar, l54114_pasms)
                        t54117_ar = ((((l53489_SCRUB_EQUATIONS))(l54114_pasms))(l54116_ceqs))(l54109_th4)
    return ((((l53489_SCRUB_EQUATIONS))(l54116_ceqs))(NIL))(t54117_ar)
end
end
end
end
end
    l54130_range_tyvar = (t54119_a) -> begin
    @nospecialize t54119_a
        t54120_ar = (((t301_g))(t783_g))(tyvars)
        t54121_ar = (((t301_g))(t54120_ar))(type_of)
        t54122_ar = (((t301_g))(t54121_ar))(ml_fst)
        t54123_ar = (((t301_g))(t54122_ar))(ml_snd)
        l54124_tvs = t450_g(t54123_ar, t54119_a, NIL)
        t54125_cell = MLRef(nothing)
        t54125_cell[] = (t54126_a) -> begin
    @nospecialize t54126_a
            t54127_ar = mk_vartype(t54126_a)
            t54128_ifr = nothing
            if (t764_g(t54127_ar, l54124_tvs))
                t54129_ar = ml_string_concat(t54126_a, "'")
                t54128_ifr = ((t54125_cell[]))(t54129_ar)
            else
                t54128_ifr = mk_vartype(t54126_a)
            end
    return t54128_ifr
end
    return ((t54125_cell[]))("Z")
end
    l54231_create_recursive_functions = (t54131_a) -> begin
    @nospecialize t54131_a
        return (t54132_a) -> begin
    @nospecialize t54132_a
            return (t54133_a) -> begin
    @nospecialize t54133_a
                return (t54134_a) -> begin
    @nospecialize t54134_a
                    t54135_ar = (((t301_g))(t325_g))(ml_snd)
                    t54136_ar = (((t301_g))(t54135_ar))(dest_type)
                    t54137_ar = (((t301_g))(t54136_ar))(type_of)
                    t54138_ar = (((t301_g))(t54137_ar))(ml_snd)
                    t54139_ar = (((t301_g))(t54138_ar))(ml_snd)
                    l54140_domtys = (((t339_g))(t54139_ar))(t54132_a)
                    t54141_ar = (((t301_g))(t325_g))(ml_snd)
                    t54142_ar = (((t301_g))(t54141_ar))(dest_type)
                    t54143_ar = (((t301_g))(t54142_ar))(type_of)
                    t54144_ar = (((t301_g))(t54143_ar))(ml_fst)
                    t54145_ar = (((t301_g))(t54144_ar))(ml_snd)
                    l54146_recty = t301_g(t54145_ar, t325_g, t54132_a)
                    l54147_ranty = ((l54130_range_tyvar))(t54132_a)
                    t54148_tp = mk_fun_ty(l54146_recty, l54147_ranty)
                    t54149_ar = ("fn", t54148_tp)
                    l54150_fn = mk_var(t54149_ar)
                    t54151_ar = (((t289_g))(ml_curried(mk_fun_ty, 2)))(l54147_ranty)
                    t54152_ar = (((t339_g))(t54151_ar))(l54140_domtys)
                    l54153_fns = ((((t2373_g))("fn"))(NIL))(t54152_ar)
                    l54154_args = ((((t2373_g))("a"))(NIL))(l54140_domtys)
                    l54162_rights = t384_g((t54155_a) -> begin
    @nospecialize t54155_a
                        l54156_d = getfield((getfield((t54155_a), 2)), 2)
                        return (t54157_a) -> begin
    @nospecialize t54157_a
                            t54158_tp = mk_comb((l54156_d, t54157_a))
                            t54159_ar = (l54150_fn, t54158_tp)
                            t54160_tp = mk_comb(t54159_ar)
                            t54161_ar = (t54157_a, t54160_tp)
    return mk_abs(t54161_ar)
end
end, t54132_a, l54154_args)
                    t54163_ar = ((t268_g))(mk_eq)
                    l54164_eqs = t384_g(t54163_ar, l54153_fns, l54162_rights)
                    l54165_fdefs = (((t339_g))(ASSUME))(l54164_eqs)
                    l54168_fxths1 = (((t339_g))((t54166_a) -> begin
    @nospecialize t54166_a
    return t695_g((t54167_a) -> begin
    @nospecialize t54167_a
    return MK_COMB((t54167_a, t54166_a))
end, l54165_fdefs)
end))(t54133_a)
                    l54173_fxths2 = (((t339_g))((t54169_a) -> begin
    @nospecialize t54169_a
                        t54170_ar = concl(t54169_a)
                        t54171_ar = rand(t54170_ar)
                        t54172_ar = t5839_g(t54171_ar)
    return TRANS(t54169_a, t54172_ar)
end))(l54168_fxths1)
                    l54174_qbijs = ((l53922_quantified_tybijs))(t54131_a)
                    l54175_ERULE = ((l53932_TYBIJ_RULE))(l54174_qbijs)
                    l54183_SRULE = (t54176_a) -> begin
    @nospecialize t54176_a
                        t54177_lv = dest_comb(t54176_a)
                        l54178_p = getfield((t54177_lv), 1)
                        l54179_x = getfield((t54177_lv), 2)
                        t54180_ar = t816_g(l54178_p, l54174_qbijs)
                        t54181_ar = ml_snd(t54180_ar)
                        t54182_ar = rand(l54179_x)
    return (((t6794_g))(t54182_ar))(t54181_ar)
end
                    l54200_simplify_fxthm = (t54184_a) -> begin
    @nospecialize t54184_a
                        return (t54185_a) -> begin
    @nospecialize t54185_a
                            t54186_ar = concl(t54185_a)
                            l54187_pat = t431_g(4, rand, t54186_ar)
                            t54188_ar = concl(t54184_a)
                            t54189_ar = (((t301_g))(ml_snd))(t2145_g)
                            t54190_ar = t441_g(t54189_ar, t54188_ar)
                            t54191_ifr = nothing
                            if (((t2142_g))(t54190_ar))
                                l54192_th1 = (((l53893_RULE_INSTANCE))(t54184_a))(l54187_pat)
                                t54193_ar = concl(l54192_th1)
                                t54194_ar = ((t5817_g))(t54193_ar)
                                l54195_tms1 = ((t2141_g))(t54194_ar)
                                l54196_ths2 = (((t339_g))(l54183_SRULE))(l54195_tms1)
                                t54197_ar = t476_g(t6508_g, l54196_ths2)
                                t54198_ar = (((t6613_g))(l54192_th1))(t54197_ar)
                                t54191_ifr = ((l54175_ERULE))(t54198_ar)
                            else
                                t54199_ar = (((l53893_RULE_INSTANCE))(t54184_a))(l54187_pat)
                                t54191_ifr = ((l54175_ERULE))(t54199_ar)
                            end
    return t54191_ifr
end
end
                    t54201_ar = ((t6609_g))(t54134_a)
                    l54202_fxths3 = t384_g(l54200_simplify_fxthm, t54201_ar, l54173_fxths2)
                    l54206_fxths4 = t384_g((t54203_a) -> begin
    @nospecialize t54203_a
                        t54204_ar = t5853_g(l54150_fn)
                        t54205_ar = ((ml_curried(TRANS, 2)))(t54203_a)
    return (((t301_g))(t54205_ar))(t54204_ar)
end, l54173_fxths2, l54202_fxths3)
                    l54219_cleanup_fxthm = (t54207_a) -> begin
    @nospecialize t54207_a
                        return (t54208_a) -> begin
    @nospecialize t54208_a
                            t54209_ar = concl(t54208_a)
                            t54210_ar = rand(t54209_ar)
                            t54211_ar = rand(t54210_ar)
                            t54212_ar = ((t1829_g))(t54211_ar)
                            l54213_tms = ml_snd(t54212_ar)
                            t54214_ar = hyp(t54207_a)
                            t54215_ar = t325_g(t54214_ar)
                            t54216_ar = ASSUME(t54215_ar)
                            l54217_kth = (((t12128_g))(l54213_tms))(t54216_ar)
                            t54218_ar = (((t5853_g))(l54150_fn))(l54217_kth)
    return TRANS(t54208_a, t54218_ar)
end
end
                    t54220_ar = t384_g(l54219_cleanup_fxthm, t54133_a, l54206_fxths4)
                    l54221_fxth5 = t476_g(t6508_g, t54220_ar)
                    t54222_ar = hyp(l54221_fxth5)
                    t54223_ar = (((t339_g))(ml_fst))(t54132_a)
                    t54224_ar = (((t289_g))(t764_g))(t54223_ar)
                    t54225_ar = (((t301_g))(t54224_ar))(t5817_g)
                    l54226_pasms = t640_g(t54225_ar, t54222_ar)
                    t54227_ar = hyp(l54221_fxth5)
                    l54228_rest = t796_g(t54227_ar, l54226_pasms)
                    t54229_ar = ((((l53489_SCRUB_EQUATIONS))(l54226_pasms))(l54228_rest))(l54221_fxth5)
                    t54230_ar = t796_g(l54228_rest, l54164_eqs)
    return ((((l53489_SCRUB_EQUATIONS))(t54230_ar))(l54164_eqs))(t54229_ar)
end
end
end
end
    l54232_numty = t5802_g("num")
    t54233_cell = MLRef(nothing)
    t54233_cell[] = (t54234_a) -> begin
    @nospecialize t54234_a
        return (t54235_a) -> begin
    @nospecialize t54235_a
            t54236_ifr = nothing
            if (ml_eq(t54235_a, t54234_a))
                t54236_ifr = REFL(t54234_a)
            else
                t54237_lv = ((t41103_g))(t54234_a)
                l54238_t1 = getfield((t54237_lv), 1)
                l54239_t2 = getfield((t54237_lv), 2)
                t54240_ifr = nothing
                if (t2027_g(t54235_a, l54238_t1))
                    t54240_ifr = t41064_g
                else
                    t54240_ifr = t41068_g
                end
                t54241_ar = t54240_ifr
                l54242_PAIR_th = t6879_g(PCons(l54238_t1, PCons(l54239_t2, NIL)), t54241_ar)
                t54243_ar = concl(l54242_PAIR_th)
                l54244_tup_ = rand(t54243_ar)
                t54245_ifr = nothing
                if (ml_eq(l54244_tup_, t54235_a))
                    t54245_ifr = l54242_PAIR_th
                else
                    t54246_ar = concl(l54242_PAIR_th)
                    t54247_ar = rand(t54246_ar)
                    l54248_th = (((t54233_cell[]))(t54247_ar))(t54235_a)
                    t54249_c = t5870_g(l54242_PAIR_th)
                    t54250_ar = PCons(t54249_c, NIL)
                    t54245_ifr = (((t6379_g))(t54250_ar))(l54248_th)
                end
                t54236_ifr = t54245_ifr
            end
    return t54236_ifr
end
end
    l54334_create_recursion_iso_constructor = (t54251_a) -> begin
    @nospecialize t54251_a
        l54252_zty = ((l54130_range_tyvar))(t54251_a)
        t54253_tp = mk_fun_ty(l54232_numty, l54252_zty)
        t54254_ar = ("s", t54253_tp)
        l54255_s = mk_var(t54254_ar)
        t54256_ar = t325_g(t54251_a)
        t54257_ar = ml_fst(t54256_ar)
        t54258_ar = type_of(t54257_ar)
        t54259_ar = dest_type(t54258_ar)
        t54260_ar = ml_snd(t54259_ar)
        l54261_recty = t325_g(t54260_ar)
        t54262_ar = dest_type(l54261_recty)
        t54263_ar = ml_snd(t54262_ar)
        l54264_domty = t325_g(t54263_ar)
        l54265_i = mk_var(("i", l54264_domty))
        t54266_tp = mk_fun_ty(l54232_numty, l54261_recty)
        t54267_ar = ("r", t54266_tp)
        l54268_r = mk_var(t54267_ar)
        t54269_ar = (((t301_g))(ml_fst))(ml_snd)
        l54270_mks = (((t339_g))(t54269_ar))(t54251_a)
        l54277_mkindex = (((t339_g))((t54271_a) -> begin
    @nospecialize t54271_a
            t54272_ar = type_of(t54271_a)
            t54273_ar = dest_type(t54272_ar)
            t54274_ar = ml_snd(t54273_ar)
            t54275_ar = t332_g(t54274_ar)
            t54276_tp = t325_g(t54275_ar)
    return (t54276_tp, t54271_a)
end))(l54270_mks)
    return (t54278_a) -> begin
    @nospecialize t54278_a
            t54279_ar = concl(t54278_a)
            t54280_ar = rand(t54279_ar)
            t54281_ar = rand(t54280_ar)
            t54282_ar = ((t1829_g))(t54281_ar)
            l54283_artms = ml_snd(t54282_ar)
            t54284_ar = (((t301_g))(type_of))(rand)
            l54285_artys = t669_g(t54284_ar, l54283_artms)
            t54286_ar = hyp(t54278_a)
            t54287_ar = t325_g(t54286_ar)
            t54288_ar = rand(t54287_ar)
            t54289_lv = ((t1830_g))(t54288_ar)
            l54290_args = getfield((t54289_lv), 1)
            l54291_bod = getfield((t54289_lv), 2)
            t54292_lv = dest_comb(l54291_bod)
            l54293_ccitm = getfield((t54292_lv), 1)
            l54294_rtm = getfield((t54292_lv), 2)
            t54295_lv = dest_comb(l54293_ccitm)
            l54296_cctm = getfield((t54295_lv), 1)
            l54297_itm = getfield((t54295_lv), 2)
            t54298_ar = (((t289_g))(t2027_g))(l54294_rtm)
            t54299_lv = t653_g(t54298_ar, l54290_args)
            l54300_rargs = getfield((t54299_lv), 1)
            l54301_iargs = getfield((t54299_lv), 2)
            t54302_ar = ((t54233_cell[]))(l54297_itm)
            l54303_xths = (((t339_g))(t54302_ar))(l54301_iargs)
            t54304_ar = ((t1894_g))(PCons((l54265_i, l54297_itm), NIL))
            t54305_ar = (((t301_g))(t54304_ar))(t5817_g)
            t54306_ar = (((t301_g))(t54305_ar))(concl)
            l54307_cargs_ = (((t339_g))(t54306_ar))(l54303_xths)
            t54308_ar = ((t632_g))(l54300_rargs)
            t54309_ar = ml_isub(t54308_ar, 1)
            t54310_ar = t584_g(0, t54309_ar)
            l54311_indices = (((t339_g))(l53471_sucivate))(t54310_ar)
            t54312_ar = (((t268_g))(mk_comb))(l54268_r)
            l54313_rindexed = (((t339_g))(t54312_ar))(l54311_indices)
            l54318_rargs_ = t384_g((t54314_a) -> begin
    @nospecialize t54314_a
                return (t54315_a) -> begin
    @nospecialize t54315_a
                    t54316_tp = t816_g(t54314_a, l54277_mkindex)
                    t54317_ar = (t54316_tp, t54315_a)
    return mk_comb(t54317_ar)
end
end, l54285_artys, l54313_rindexed)
            t54319_ar = (((t268_g))(mk_comb))(l54255_s)
            l54320_sargs_ = (((t339_g))(t54319_ar))(l54311_indices)
            t54321_ar = ml_append_list(l54318_rargs_, l54320_sargs_)
            l54322_allargs = ml_append_list(l54307_cargs_, t54321_ar)
            t54323_ar = (((t301_g))(ml_curried(mk_fun_ty, 2)))(type_of)
            l54324_funty = t450_g(t54323_ar, l54322_allargs, l54252_zty)
            t54325_ar = concl(t54278_a)
            t54326_ar = ((t5817_g))(t54325_ar)
            t54327_ar = t441_g(rator, t54326_ar)
            t54328_ar = dest_const(t54327_ar)
            t54329_ar = ml_fst(t54328_ar)
            l54330_funname = ml_string_concat(t54329_ar, "'")
            l54331_funarg = mk_var((l54330_funname, l54324_funty))
            t54332_tp = t1818_g((l54331_funarg, l54322_allargs))
            t54333_ar = (PCons(l54265_i, PCons(l54268_r, PCons(l54255_s, NIL))), t54332_tp)
    return t1824_g(t54333_ar)
end
end
    l54335_num_ty = t5802_g("num")
    l54336_lt_tm = t5809_g("(<):num->num->bool")
    l54337_COND_CONV = t11246_g(t282_g, PCons(t13940_g, NIL))
    t54338_cell = MLRef(nothing)
    t54338_cell[] = (t54339_a) -> begin
    @nospecialize t54339_a
        l54340_th1 = t5839_g(t54339_a)
        t54341_ar = concl(l54340_th1)
        l54342_r = rand(t54341_ar)
        t54343_ar = t13944_g(l54342_r)
        t54344_ifr = nothing
        if (ml_not(t54343_ar))
            t54344_ifr = l54340_th1
        else
            t54345_ar = ((t5977_g))(t50255_g)
            t54346_ar = ((t5966_g))(t54345_ar)
            t54347_ar = t5966_g(t54346_ar, l54342_r)
            l54348_th2 = TRANS(l54340_th1, t54347_ar)
            t54349_ar = concl(l54348_th2)
            t54350_ar = rand(t54349_ar)
            t54351_ar = ((l54337_COND_CONV))(t54350_ar)
            l54352_th3 = TRANS(l54348_th2, t54351_ar)
            t54353_ar = concl(l54352_th3)
            t54354_ar = rand(t54353_ar)
            t54355_ar = ((t54338_cell[]))(t54354_ar)
            t54344_ifr = TRANS(l54352_th3, t54355_ar)
        end
    return t54344_ifr
end
    l54387_mk_tree = (t54356_a) -> begin
    @nospecialize t54356_a
        t54357_tp = ((t1690_g))(t54356_a)
        t54358_ar = (t54357_tp, l54335_num_ty)
        l54359_c = t1683_g(t54358_ar)
        t54360_cell = MLRef(nothing)
        t54360_cell[] = (t54361_a) -> begin
    @nospecialize t54361_a
            return (t54362_a) -> begin
    @nospecialize t54362_a
                l54363_n = ((t632_g))(t54362_a)
                t54364_ifr = nothing
                if (ml_eq(l54363_n, 1))
                    t54365_tp = t325_g(t54362_a)
                    t54366_ar = (l54359_c, t54365_tp)
                    t54364_ifr = mk_abs(t54366_ar)
                else
                    t54367_ar = ml_idiv(l54363_n, 2)
                    t54368_lv = t724_g(t54367_ar, t54362_a)
                    l54369_fs1 = getfield((t54368_lv), 1)
                    l54370_fs2 = getfield((t54368_lv), 2)
                    t54371_ar = ml_idiv(l54363_n, 2)
                    l54372_m = ml_iadd(t54361_a, t54371_ar)
                    t54373_tp = (((t54360_cell[]))(l54372_m))(l54370_fs2)
                    t54374_ar = (t54373_tp, l54359_c)
                    t54375_tp = mk_comb(t54374_ar)
                    t54376_tp = (((t54360_cell[]))(t54361_a))(l54369_fs1)
                    t54377_ar = (t54376_tp, l54359_c)
                    t54378_tp = mk_comb(t54377_ar)
                    t54379_c = t43355_g(l54372_m)
                    t54380_c = PCons(t54379_c, NIL)
                    t54381_tp = PCons(l54359_c, t54380_c)
                    t54382_ar = (l54336_lt_tm, t54381_tp)
                    t54383_tp = t1818_g(t54382_ar)
                    t54384_ar = (t54383_tp, t54378_tp, t54375_tp)
                    t54385_tp = t13954_g(t54384_ar)
                    t54386_ar = (l54359_c, t54385_tp)
                    t54364_ifr = mk_abs(t54386_ar)
                end
    return t54364_ifr
end
end
    return (((t54360_cell[]))(0))(t54356_a)
end
    l54518_derive_recursion_theorem = (t54388_a) -> begin
    @nospecialize t54388_a
        return (t54389_a) -> begin
    @nospecialize t54389_a
            return (t54390_a) -> begin
    @nospecialize t54390_a
                return (t54391_a) -> begin
    @nospecialize t54391_a
                    t54392_ar = ((l54334_create_recursion_iso_constructor))(t54389_a)
                    l54393_isocons = (((t339_g))(t54392_ar))(t54390_a)
                    t54394_ar = ((t632_g))(l54393_isocons)
                    t54395_ar = ml_isub(t54394_ar, 1)
                    t54396_ar = t584_g(0, t54395_ar)
                    l54397_nums = (((t339_g))(t43355_g))(t54396_ar)
                    t54398_ar = t325_g(l54393_isocons)
                    t54399_ar = type_of(t54398_ar)
                    t54400_tp = mk_fun_ty(l54335_num_ty, t54399_ar)
                    t54401_ar = (((t301_g))(concl))(ml_fst)
                    t54402_ar = (((t339_g))(t54401_ar))(t54388_a)
                    t54403_ar = ml_append_list(l54393_isocons, t54402_ar)
                    t54404_c = hyp(t54391_a)
                    t54405_c = concl(t54391_a)
                    t54406_ar = PCons(t54405_c, t54404_c)
                    t54407_ar = ml_append_list(t54406_ar, t54403_ar)
                    t54408_tp = ((t1690_g))(t54407_ar)
                    t54409_ar = (t54408_tp, t54400_tp)
                    l54410_gv = t1683_g(t54409_ar)
                    l54416_gths = t384_g((t54411_a) -> begin
    @nospecialize t54411_a
                        return (t54412_a) -> begin
    @nospecialize t54412_a
                            t54413_tp = mk_comb((l54410_gv, t54411_a))
                            t54414_ar = (t54413_tp, t54412_a)
                            t54415_ar = mk_eq(t54414_ar)
    return ASSUME(t54415_ar)
end
end, l54397_nums, l54393_isocons)
                    l54417_eth = t6857_g(l54410_gv, t53324_g)
                    t54418_ar = concl(t54391_a)
                    t54419_ar = ((t2141_g))(t54418_ar)
                    t54420_ar = t325_g(t54419_ar)
                    t54421_ar = rand(t54420_ar)
                    l54422_fn = rator(t54421_ar)
                    t54423_ar = concl(l54417_eth)
                    t54424_ar = rand(t54423_ar)
                    t54425_lv = dest_abs(t54424_ar)
                    l54426_v = getfield((t54425_lv), 1)
                    l54427_bod = getfield((t54425_lv), 2)
                    l54428_betm = vsubst(PCons((l54422_fn, l54426_v), NIL), l54427_bod)
                    l54429_bth = ASSUME(l54428_betm)
                    t54430_ar = hyp(t54391_a)
                    l54436_fnths = (((t339_g))((t54431_a) -> begin
    @nospecialize t54431_a
                        t54432_ar = ASSUME(t54431_a)
                        t54433_ar = rand(t54431_a)
                        t54434_c = t1806_g(t54433_ar)
                        t54435_ar = PCons(t54434_c, NIL)
    return (((t12128_g))(t54435_ar))(t54432_ar)
end))(t54430_ar)
                    t54437_ar = (((t339_g))(ml_fst))(t54388_a)
                    t54438_ar = ml_append_list(t54437_ar, PCons(t41064_g, PCons(t41068_g, PCons(t53454_g, PCons(t11487_g, NIL)))))
                    t54439_ar = (((t339_g))(t5870_g))(l54436_fnths)
                    t54440_ar = ml_append_list(t54439_ar, t54438_ar)
                    l54441_SIMPER = t11267_g(t54440_ar)
                    l54478_hackdown_rath = (t54442_a) -> begin
    @nospecialize t54442_a
                        return (t54443_a) -> begin
    @nospecialize t54443_a
                            t54444_ar = concl(t54442_a)
                            t54445_lv = dest_eq(t54444_ar)
                            l54446_ltm = getfield((t54445_lv), 1)
                            l54447_rtm = getfield((t54445_lv), 2)
                            t54448_ar = rand(l54446_ltm)
                            t54449_ar = ((t1829_g))(t54448_ar)
                            l54450_wargs = ml_snd(t54449_ar)
                            t54451_ar = rand(l54447_rtm)
                            t54452_ar = ((t1829_g))(t54451_ar)
                            t54453_ar = ml_snd(t54452_ar)
                            t54454_ar = t6823_g(t54453_ar, l54429_bth)
                            l54455_th1 = TRANS(t54442_a, t54454_ar)
                            l54460_GCONV = (t54456_a) -> begin
    @nospecialize t54456_a
                                t54457_ar = concl(t54443_a)
                                t54458_ar = ((t5818_g))(t54457_ar)
                                t54459_ifr = nothing
                                if (aconv(t54456_a, t54458_ar))
                                    t54459_ifr = t54443_a
                                else
                                    t54459_ifr = ml_failwith("derive_recursion_theorem")
                                end
    return t54459_ifr
end
                            t54461_ar = concl(l54455_th1)
                            t54462_ar = rand(t54461_ar)
                            t54463_ar = (((((t431_g))(3))(t5966_g))(l54460_GCONV))(t54462_ar)
                            l54464_th2 = TRANS(l54455_th1, t54463_ar)
                            t54465_ar = concl(l54464_th2)
                            t54466_ar = rand(t54465_ar)
                            t54467_ar = (((((t431_g))(2))(t5966_g))(t5839_g))(t54466_ar)
                            l54468_th3 = TRANS(l54464_th2, t54467_ar)
                            t54469_ar = concl(l54468_th3)
                            t54470_ar = rand(t54469_ar)
                            t54471_ar = t5966_g(t5839_g, t54470_ar)
                            l54472_th4 = TRANS(l54468_th3, t54471_ar)
                            t54473_ar = concl(l54472_th4)
                            t54474_ar = rand(t54473_ar)
                            t54475_ar = t5839_g(t54474_ar)
                            l54476_th5 = TRANS(l54472_th4, t54475_ar)
                            t54477_ar = ((l54441_SIMPER))(l54476_th5)
    return (((t6920_g))(l54450_wargs))(t54477_ar)
end
end
                    t54479_ar = ((t6609_g))(t54391_a)
                    t54480_ar = t384_g(l54478_hackdown_rath, t54479_ar, l54416_gths)
                    l54481_rthm = t476_g(t6508_g, t54480_ar)
                    t54482_ar = hyp(l54481_rthm)
                    l54487_unseqs = t640_g((t54483_a) -> begin
    @nospecialize t54483_a
                        t54484_bl = is_eq(t54483_a)
                        t54485_br = false
                        if t54484_bl
                            t54486_ar = t2027_g(l54410_gv, t54483_a)
                            t54485_br = ml_not(t54486_ar)
                        end
    return t54485_br
end, t54482_ar)
                    t54488_ar = (((t301_g))(t325_g))(ml_snd)
                    t54489_ar = (((t301_g))(t54488_ar))(dest_type)
                    t54490_ar = (((t301_g))(t54489_ar))(type_of)
                    t54491_ar = (((t301_g))(t54490_ar))(ml_snd)
                    t54492_ar = (((t301_g))(t54491_ar))(ml_snd)
                    l54493_tys = (((t339_g))(t54492_ar))(t54389_a)
                    l54501_seqs = (((t339_g))((t54494_a) -> begin
    @nospecialize t54494_a
    return t684_g((t54495_a) -> begin
    @nospecialize t54495_a
                            t54496_ar = ((t5817_g))(t54495_a)
                            t54497_ar = type_of(t54496_ar)
                            t54498_ar = dest_type(t54497_ar)
                            t54499_ar = ml_snd(t54498_ar)
                            t54500_ar = t325_g(t54499_ar)
    return ml_eq(t54500_ar, t54494_a)
end, l54487_unseqs)
end))(l54493_tys)
                    l54502_rethm = t450_g(t12133_g, l54501_seqs, l54481_rthm)
                    l54503_fethm = (((t6983_g))((l54422_fn, l54417_eth)))(l54502_rethm)
                    l54504_bigfun = ((l54387_mk_tree))(l54393_isocons)
                    t54505_ar = INST(PCons((l54504_bigfun, l54410_gv), NIL), l54503_fethm)
                    l54509_fethm_ = t450_g((t54506_a) -> begin
    @nospecialize t54506_a
                        t54507_ar = mk_comb((l54504_bigfun, t54506_a))
                        t54508_ar = ((t54338_cell[]))(t54507_ar)
    return ((t6468_g))(t54508_ar)
end, l54397_nums, t54505_ar)
                    t54510_ar = concl(l54481_rthm)
                    t54511_ar = ((t2141_g))(t54510_ar)
                    t54512_ar = (((t301_g))(ml_snd))(t2145_g)
                    t54513_ar = ((t441_g))(t54512_ar)
                    t54514_ar = ((t441_g))(rator)
                    t54515_ar = (((t301_g))(t54514_ar))(rand)
                    t54516_ar = (((t301_g))(t54515_ar))(t54513_ar)
                    l54517_pcons = (((t339_g))(t54516_ar))(t54511_ar)
    return (((t6920_g))(l54517_pcons))(l54509_fethm_)
end
end
end
end
    (t54519_a) -> begin
    @nospecialize t54519_a
        t54520_lv = ((l53648_justify_inductive_type_model))(t54519_a)
        l54521_defs = getfield((t54520_lv), 1)
        l54522_rth = getfield((t54520_lv), 2)
        l54523_ith = getfield((t54520_lv), 3)
        l54524_neths = ((l53720_prove_model_inhabitation))(l54522_rth)
        t54525_ar = ((l53755_define_inductive_type))(l54521_defs)
        l54526_tybijpairs = (((t339_g))(t54525_ar))(l54524_neths)
        t54527_ar = ((t441_g))(rator)
        t54528_ar = (((t301_g))(t54527_ar))(concl)
        l54529_preds = (((t339_g))(t54528_ar))(l54524_neths)
        l54537_mkdests = (((t339_g))((t54530_a) -> begin
    @nospecialize t54530_a
            l54531_th = getfield((t54530_a), 1)
            t54532_ar = concl(l54531_th)
            l54533_tm = ((t5817_g))(t54532_ar)
            t54534_ar = rand(l54533_tm)
            t54535_tp = rator(t54534_ar)
            t54536_tp = rator(l54533_tm)
    return (t54536_tp, t54535_tp)
end))(l54526_tybijpairs)
        l54538_consindex = t842_g(l54529_preds, l54537_mkdests)
        t54539_ar = ((t6609_g))(l54522_rth)
        t54540_ar = (((l53820_define_inductive_type_constructor))(l54521_defs))(l54538_consindex)
        l54541_condefs = (((t339_g))(t54540_ar))(t54539_ar)
        l54547_conthms = (((t339_g))((t54542_a) -> begin
    @nospecialize t54542_a
            t54543_ar = concl(t54542_a)
            t54544_ar = rand(t54543_ar)
            t54545_ar = ((t1830_g))(t54544_ar)
            l54546_args = ml_fst(t54545_ar)
    return (((t12128_g))(l54546_args))(t54542_a)
end))(l54541_condefs)
        l54548_iith = (((l53874_instantiate_induction_theorem))(l54538_consindex))(l54523_ith)
        l54549_fth = ((((((l54118_derive_induction_theorem))(l54538_consindex))(l54526_tybijpairs))(l54547_conthms))(l54548_iith))(l54522_rth)
        l54550_rath = (((((l54231_create_recursive_functions))(l54526_tybijpairs))(l54538_consindex))(l54547_conthms))(l54522_rth)
        l54551_kth = (((((l54518_derive_recursion_theorem))(l54526_tybijpairs))(l54538_consindex))(l54547_conthms))(l54550_rath)
    return (l54549_fth, l54551_kth)
end
end
# source ind_types.ml:826:1446689
const t54552_g = let
    l54558_parse_type_loc = (t54553_a) -> begin
    @nospecialize t54553_a
        t54554_lv = ((t5035_g))(t54553_a)
        l54555_pty = getfield((t54554_lv), 1)
        l54556_rst = getfield((t54554_lv), 2)
        t54557_tp = ((t4735_g))(l54555_pty)
    return (t54557_tp, l54556_rst)
end
    l54571_parse_type_conapp = (t54559_a) -> begin
    @nospecialize t54559_a
        t54560_scrut = t54559_a
        t54561_m = nothing
        t54562_md = false
        if !t54562_md
            l54564_cn = nothing
            l54563_sps = nothing
            if (((t54560_scrut) isa PCons) && ((getfield((t54560_scrut), :head)) isa _C24))
                l54564_cn = getfield((getfield((t54560_scrut), :head)), :f1)
                l54563_sps = getfield((t54560_scrut), :tail)
                t54561_m = (l54564_cn, l54563_sps)
                t54562_md = true
            end
        end
        if !t54562_md
            t54561_m = t266_g(nothing)
            t54562_md = true
        end
        if !t54562_md
            throw(Match_failure("ind_types.ml", 832, 5))
        end
        t54565_lv = t54561_m
        l54566_cn = getfield((t54565_lv), 1)
        l54567_sps = getfield((t54565_lv), 2)
        t54568_lv = t4763_g(l54558_parse_type_loc, l54567_sps)
        l54569_tys = getfield((t54568_lv), 1)
        l54570_rst = getfield((t54568_lv), 2)
    return ((l54566_cn, l54569_tys), l54570_rst)
end
    l54590_parse_type_clause = (t54572_a) -> begin
    @nospecialize t54572_a
        t54573_scrut = t54572_a
        t54574_m = nothing
        t54575_md = false
        if !t54575_md
            l54577_tn = nothing
            l54576_sps = nothing
            if (((t54573_scrut) isa PCons) && ((getfield((t54573_scrut), :head)) isa _C24))
                l54577_tn = getfield((getfield((t54573_scrut), :head)), :f1)
                l54576_sps = getfield((t54573_scrut), :tail)
                t54574_m = (l54577_tn, l54576_sps)
                t54575_md = true
            end
        end
        if !t54575_md
            t54574_m = t266_g(nothing)
            t54575_md = true
        end
        if !t54575_md
            throw(Match_failure("ind_types.ml", 838, 6))
        end
        t54578_lv = t54574_m
        l54579_tn = getfield((t54578_lv), 1)
        l54580_sps = getfield((t54578_lv), 2)
        t54581_ar = t4892_g(_C25("|"))
        t54582_ar = t4799_g(l54571_parse_type_conapp, t54581_ar, "type definition clauses")
        t54583_ar = t4892_g(_C24("="))
        t54584_ar = (((t4750_g))(t54583_ar))(t54582_ar)
        t54585_lv = t4777_g(t54584_ar, ml_snd, l54580_sps)
        l54586_tys = getfield((t54585_lv), 1)
        l54587_rst = getfield((t54585_lv), 2)
        t54588_tp = mk_vartype(l54579_tn)
        t54589_tp = (t54588_tp, l54586_tys)
    return (t54589_tp, l54587_rst)
end
    t54591_ar = t4892_g(_C25(";"))
    l54592_parse_type_definition = t4799_g(l54590_parse_type_clause, t54591_ar, "type definition")
    (t54593_a) -> begin
    @nospecialize t54593_a
        t54594_ar = (((t301_g))(l54592_parse_type_definition))(t4916_g)
        t54595_lv = t301_g(t54594_ar, t926_g, t54593_a)
        l54596_spec = getfield((t54595_lv), 1)
        l54597_rst = getfield((t54595_lv), 2)
        t54598_ifr = nothing
        if (ml_eq(l54597_rst, NIL))
            t54598_ifr = l54596_spec
        else
            t54598_ifr = ml_failwith("parse_inductive_type_specification: junk after def")
        end
    return t54598_ifr
end
end
# source ind_types.ml:855:1447869
const t54599_initres = let
    t54600_ar = ((t54552_g))("sum = INL A | INR B")
    t54601_lv = ((t53466_g))(t54600_ar)
    l54602_sum_INDUCT = getfield((t54601_lv), 1)
    l54603_sum_RECURSION = getfield((t54601_lv), 2)
    (l54602_sum_INDUCT, l54603_sum_RECURSION)
end
const t54604_g = getfield(t54599_initres, 1)
const t54605_g = getfield(t54599_initres, 2)
# source ind_types.ml:858:1447980
const t54606_g = let
    t54607_ar = t5809_g("OUTL (INL x :A+B) = x")
    (((t43648_g))(t54605_g))(t54607_ar)
end
# source ind_types.ml:861:1448059
const t54608_g = let
    t54609_ar = t5809_g("OUTR (INR y :A+B) = y")
    (((t43648_g))(t54605_g))(t54609_ar)
end
# source ind_types.ml:872:1448699
const t54610_g = let
    l54611_ELIM_OUTCOMBS = t11261_g(t6264_g, PCons(t54606_g, PCons(t54608_g, NIL)))
    t54612_cell = MLRef(nothing)
    t54612_cell[] = (t54613_a) -> begin
    @nospecialize t54613_a
        l54614_k = ((t632_g))(t54613_a)
        t54615_ifr = nothing
        if (ml_eq(l54614_k, 1))
            t54615_ifr = t325_g(t54613_a)
        else
            t54616_ar = ml_idiv(l54614_k, 2)
            t54617_lv = t724_g(t54616_ar, t54613_a)
            l54618_tys1 = getfield((t54617_lv), 1)
            l54619_tys2 = getfield((t54617_lv), 2)
            t54620_c = ((t54612_cell[]))(l54619_tys2)
            t54621_c = PCons(t54620_c, NIL)
            t54622_c = ((t54612_cell[]))(l54618_tys1)
            t54623_tp = PCons(t54622_c, t54621_c)
            t54624_ar = ("sum", t54623_tp)
            t54615_ifr = mk_type(t54624_ar)
        end
    return t54615_ifr
end
    t54625_cell = MLRef(nothing)
    t54625_cell[] = (t54626_a) -> begin
    @nospecialize t54626_a
        t54627_ifr = nothing
        if (is_vartype(t54626_a))
            t54628_c = mk_var(("x", t54626_a))
            t54627_ifr = PCons(t54628_c, NIL)
        else
            t54629_scrut = dest_type(t54626_a)
            t54630_m = nothing
            t54631_md = false
            if !t54631_md
                l54633_ty1 = nothing
                l54632_ty2 = nothing
                if (((getfield((t54629_scrut), 2)) isa PCons) && (((getfield((getfield((t54629_scrut), 2)), :tail)) isa PCons) && ((getfield((getfield((getfield((t54629_scrut), 2)), :tail)), :tail)) isa PNil)))
                    l54633_ty1 = getfield((getfield((t54629_scrut), 2)), :head)
                    l54632_ty2 = getfield((getfield((getfield((t54629_scrut), 2)), :tail)), :head)
                    l54634_inls1 = ((t54625_cell[]))(l54633_ty1)
                    l54635_inls2 = ((t54625_cell[]))(l54632_ty2)
                    l54636_inl = mk_const(("INL", PCons((l54633_ty1, aty), PCons((l54632_ty2, bty), NIL))))
                    l54637_inr = mk_const(("INR", PCons((l54633_ty1, aty), PCons((l54632_ty2, bty), NIL))))
                    t54638_ar = (((t268_g))(mk_comb))(l54637_inr)
                    t54639_ar = (((t339_g))(t54638_ar))(l54635_inls2)
                    t54640_ar = (((t268_g))(mk_comb))(l54636_inl)
                    t54641_ar = (((t339_g))(t54640_ar))(l54634_inls1)
                    t54630_m = ml_append_list(t54641_ar, t54639_ar)
                    t54631_md = true
                end
            end
            if !t54631_md
                throw(Match_failure("ind_types.ml", 883, 8))
            end
            t54627_ifr = t54630_m
        end
    return t54627_ifr
end
    l54647_mk_inls = (t54642_a) -> begin
    @nospecialize t54642_a
        l54643_bods = ((t54625_cell[]))(t54642_a)
    return (((t339_g))((t54644_a) -> begin
    @nospecialize t54644_a
            t54645_tp = t2046_g(is_var, t54644_a)
            t54646_ar = (t54645_tp, t54644_a)
    return mk_abs(t54646_ar)
end))(l54643_bods)
end
    t54648_cell = MLRef(nothing)
    t54648_cell[] = (t54649_a) -> begin
    @nospecialize t54649_a
        return (t54650_a) -> begin
    @nospecialize t54650_a
            t54651_ifr = nothing
            if (is_vartype(t54650_a))
                t54651_ifr = PCons(t54649_a, NIL)
            else
                t54652_scrut = dest_type(t54650_a)
                t54653_m = nothing
                t54654_md = false
                if !t54654_md
                    l54656_ty1 = nothing
                    l54655_ty2 = nothing
                    if (((getfield((t54652_scrut), 2)) isa PCons) && (((getfield((getfield((t54652_scrut), 2)), :tail)) isa PCons) && ((getfield((getfield((getfield((t54652_scrut), 2)), :tail)), :tail)) isa PNil)))
                        l54656_ty1 = getfield((getfield((t54652_scrut), 2)), :head)
                        l54655_ty2 = getfield((getfield((getfield((t54652_scrut), 2)), :tail)), :head)
                        l54657_outl = mk_const(("OUTL", PCons((l54656_ty1, aty), PCons((l54655_ty2, bty), NIL))))
                        l54658_outr = mk_const(("OUTR", PCons((l54656_ty1, aty), PCons((l54655_ty2, bty), NIL))))
                        t54659_ar = mk_comb((l54658_outr, t54649_a))
                        t54660_ar = (((t54648_cell[]))(t54659_ar))(l54655_ty2)
                        t54661_ar = mk_comb((l54657_outl, t54649_a))
                        t54662_ar = (((t54648_cell[]))(t54661_ar))(l54656_ty1)
                        t54653_m = ml_append_list(t54662_ar, t54660_ar)
                        t54654_md = true
                    end
                end
                if !t54654_md
                    throw(Match_failure("ind_types.ml", 894, 8))
                end
                t54651_ifr = t54653_m
            end
    return t54651_ifr
end
end
    l54667_mk_outls = (t54663_a) -> begin
    @nospecialize t54663_a
        l54664_x = mk_var(("x", t54663_a))
        t54665_ar = (((t54648_cell[]))(l54664_x))(t54663_a)
        t54666_ar = (((t268_g))(mk_abs))(l54664_x)
    return (((t339_g))(t54666_ar))(t54665_ar)
end
    l54691_mk_newfun = (t54668_a) -> begin
    @nospecialize t54668_a
        return (t54669_a) -> begin
    @nospecialize t54669_a
            t54670_lv = dest_var(t54668_a)
            l54671_s = getfield((t54670_lv), 1)
            l54672_ty = getfield((t54670_lv), 2)
            t54673_ar = dest_type(l54672_ty)
            t54674_ar = ml_snd(t54673_ar)
            l54675_dty = t325_g(t54674_ar)
            l54676_x = mk_var(("x", l54675_dty))
            t54677_lv = dest_abs(t54669_a)
            l54678_y = getfield((t54677_lv), 1)
            l54679_bod = getfield((t54677_lv), 2)
            t54680_tp = mk_comb((t54668_a, l54676_x))
            t54681_c = (t54680_tp, l54678_y)
            t54682_ar = PCons(t54681_c, NIL)
            t54683_tp = vsubst(t54682_ar, l54679_bod)
            t54684_ar = (l54676_x, t54683_tp)
            l54685_r = mk_abs(t54684_ar)
            t54686_tp = type_of(l54685_r)
            t54687_ar = (l54671_s, t54686_tp)
            l54688_l = mk_var(t54687_ar)
            t54689_ar = mk_eq((l54688_l, l54685_r))
            l54690_th1 = ASSUME(t54689_ar)
    return (((t12128_g))(PCons(l54676_x, NIL)))(l54690_th1)
end
end
    l54829_generalize_recursion_theorem = (t54692_a) -> begin
    @nospecialize t54692_a
        t54693_ar = concl(t54692_a)
        t54694_lv = ((t2146_g))(t54693_ar)
        l54695_avs = getfield((t54694_lv), 1)
        l54696_ebod = getfield((t54694_lv), 2)
        t54697_lv = ((t2149_g))(l54696_ebod)
        l54698_evs = getfield((t54697_lv), 1)
        l54699_bod = getfield((t54697_lv), 2)
        l54700_n = ((t632_g))(l54698_evs)
        t54701_ifr = nothing
        if (ml_eq(l54700_n, 1))
            t54701_ifr = t54692_a
        else
            t54702_ar = (((t301_g))(t783_g))(tyvars)
            t54703_ar = (((t301_g))(t54702_ar))(type_of)
            l54704_tvs = t450_g(t54703_ar, l54698_evs, NIL)
            t54705_cell = MLRef(nothing)
            t54705_cell[] = (t54706_a) -> begin
    @nospecialize t54706_a
                t54707_ar = mk_vartype(t54706_a)
                t54708_ifr = nothing
                if (t764_g(t54707_ar, l54704_tvs))
                    t54709_ar = ml_string_concat(t54706_a, "'")
                    t54708_ifr = ((t54705_cell[]))(t54709_ar)
                else
                    t54708_ifr = mk_vartype(t54706_a)
                end
    return t54708_ifr
end
            t54710_ar = ml_isub(l54700_n, 1)
            t54711_ar = t584_g(0, t54710_ar)
            l54715_tys = (((t339_g))((t54712_a) -> begin
    @nospecialize t54712_a
                t54713_ar = ml_string_of_int(t54712_a)
                t54714_ar = ml_string_concat("Z", t54713_ar)
    return ((t54705_cell[]))(t54714_ar)
end))(t54711_ar)
            l54716_sty = ((t54612_cell[]))(l54715_tys)
            l54717_inls = ((l54647_mk_inls))(l54716_sty)
            l54718_outls = ((l54667_mk_outls))(l54716_sty)
            t54719_ar = ((t2141_g))(l54699_bod)
            t54720_ar = t325_g(t54719_ar)
            t54721_ar = ((t2146_g))(t54720_ar)
            t54722_ar = ml_snd(t54721_ar)
            t54723_ar = rand(t54722_ar)
            l54724_zty = type_of(t54723_ar)
            l54725_ith = INST_TYPE(PCons((l54716_sty, l54724_zty), NIL), t54692_a)
            t54726_ar = concl(l54725_ith)
            t54727_lv = ((t2146_g))(t54726_ar)
            l54728_avs = getfield((t54727_lv), 1)
            l54729_ebod = getfield((t54727_lv), 2)
            t54730_lv = ((t2149_g))(l54729_ebod)
            l54731_evs = getfield((t54730_lv), 1)
            l54732_bod = getfield((t54730_lv), 2)
            l54733_fns_ = t384_g(l54691_mk_newfun, l54731_evs, l54718_outls)
            t54734_ar = (((t301_g))(rator))(t5818_g)
            t54735_ar = (((t301_g))(t54734_ar))(concl)
            t54736_ar = (((t339_g))(t54735_ar))(l54733_fns_)
            l54737_fnalist = t842_g(l54731_evs, t54736_ar)
            l54738_inlalist = t842_g(l54731_evs, l54717_inls)
            l54739_outlalist = t842_g(l54731_evs, l54718_outls)
            l54779_hack_clause = (t54740_a) -> begin
    @nospecialize t54740_a
                t54741_lv = ((t2146_g))(t54740_a)
                l54742_avs = getfield((t54741_lv), 1)
                l54743_bod = getfield((t54741_lv), 2)
                t54744_lv = dest_eq(l54743_bod)
                l54745_l = getfield((t54744_lv), 1)
                l54746_r = getfield((t54744_lv), 2)
                t54747_lv = ((t1829_g))(l54746_r)
                l54748_fn = getfield((t54747_lv), 1)
                l54749_args = getfield((t54747_lv), 2)
                t54750_ar = (((t339_g))(type_of))(l54749_args)
                t54751_ar = t1742_g(PCons(t54740_a, NIL), t54750_ar)
                l54758_pargs = t384_g((t54752_a) -> begin
    @nospecialize t54752_a
                    return (t54753_a) -> begin
    @nospecialize t54753_a
                        t54754_ifr = nothing
                        if (is_var(t54752_a))
                            t54754_ifr = (t54753_a, t54753_a)
                        else
                            t54755_ar = rator(t54752_a)
                            l54756_outl = t816_g(t54755_ar, l54739_outlalist)
                            t54757_tp = mk_comb((l54756_outl, t54753_a))
                            t54754_ifr = (t54757_tp, t54753_a)
                        end
    return t54754_ifr
end
end, l54749_args, t54751_ar)
                t54759_lv = t855_g(l54758_pargs)
                l54760_args_ = getfield((t54759_lv), 1)
                l54761_args__ = getfield((t54759_lv), 2)
                t54762_ar = rator(l54745_l)
                l54763_inl = t816_g(t54762_ar, l54738_inlalist)
                t54764_ar = type_of(l54763_inl)
                t54765_ar = dest_type(t54764_ar)
                t54766_ar = ml_snd(t54765_ar)
                l54767_rty = t325_g(t54766_ar)
                t54768_ar = (((t301_g))(ml_curried(mk_fun_ty, 2)))(type_of)
                l54769_nty = t450_g(t54768_ar, l54760_args_, l54767_rty)
                t54770_ar = dest_var(l54748_fn)
                t54771_tp = ml_fst(t54770_ar)
                t54772_ar = (t54771_tp, l54769_nty)
                l54773_fn_ = mk_var(t54772_ar)
                t54774_tp = t1818_g((l54773_fn_, l54760_args_))
                t54775_ar = (l54763_inl, t54774_tp)
                t54776_tp = mk_comb(t54775_ar)
                t54777_ar = (l54761_args__, t54776_tp)
                l54778_r_ = t1824_g(t54777_ar)
    return (l54778_r_, l54748_fn)
end
            t54780_ar = ((t2141_g))(l54732_bod)
            l54781_defs = (((t339_g))(l54779_hack_clause))(t54780_ar)
            t54782_ar = (((t339_g))(ml_fst))(l54781_defs)
            t54783_ar = t6823_g(t54782_ar, l54725_ith)
            l54784_jth = ((t6375_g))(t54783_ar)
            t54785_ar = concl(l54784_jth)
            t54786_ar = ((t2149_g))(t54785_ar)
            t54787_ar = ml_snd(t54786_ar)
            l54788_bth = ASSUME(t54787_ar)
            l54800_finish_clause = (t54789_a) -> begin
    @nospecialize t54789_a
                t54790_ar = concl(t54789_a)
                t54791_lv = ((t2146_g))(t54790_ar)
                l54792_avs = getfield((t54791_lv), 1)
                l54793_bod = getfield((t54791_lv), 2)
                t54794_ar = ((t5817_g))(l54793_bod)
                t54795_ar = rator(t54794_ar)
                l54796_outl = t816_g(t54795_ar, l54739_outlalist)
                t54797_ar = t6823_g(l54792_avs, t54789_a)
                t54798_ar = (((t5853_g))(l54796_outl))(t54797_ar)
                t54799_ar = ((t6375_g))(t54798_ar)
    return (((t6920_g))(l54792_avs))(t54799_ar)
end
            t54801_ar = ((t6609_g))(l54788_bth)
            t54802_ar = (((t339_g))(l54800_finish_clause))(t54801_ar)
            l54803_cth = t476_g(t6508_g, t54802_ar)
            l54804_dth = ((l54611_ELIM_OUTCOMBS))(l54803_cth)
            t54805_ar = (((t339_g))(t5870_g))(l54733_fns_)
            l54806_eth = ((((t11261_g))(t6261_g))(t54805_ar))(l54804_dth)
            t54807_ar = (((t339_g))(ml_snd))(l54737_fnalist)
            l54808_fth = t450_g(t6974_g, t54807_ar, l54806_eth)
            t54809_ar = (((t301_g))(t325_g))(hyp)
            l54810_dtms = (((t339_g))(t54809_ar))(l54733_fns_)
            l54819_gth = t450_g((t54811_a) -> begin
    @nospecialize t54811_a
                return (t54812_a) -> begin
    @nospecialize t54812_a
                    t54813_lv = dest_eq(t54811_a)
                    l54814_l = getfield((t54813_lv), 1)
                    l54815_r = getfield((t54813_lv), 2)
                    t54816_ar = REFL(l54815_r)
                    t54817_ar = (((t6650_g))(t54811_a))(t54812_a)
                    t54818_ar = INST(PCons((l54815_r, l54814_l), NIL), t54817_ar)
    return (((t6613_g))(t54818_ar))(t54816_ar)
end
end, l54810_dtms, l54808_fth)
            t54820_ar = t450_g(t7028_g, l54731_evs, l54819_gth)
            l54821_hth = t6468_g(l54784_jth, t54820_ar)
            t54822_ar = concl(l54806_eth)
            t54823_ar = ((t2141_g))(t54822_ar)
            t54824_ar = (((t301_g))(ml_fst))(t1829_g)
            t54825_ar = (((t301_g))(t54824_ar))(rand)
            t54826_ar = (((t301_g))(t54825_ar))(ml_snd)
            t54827_ar = (((t301_g))(t54826_ar))(t2146_g)
            l54828_xvs = (((t339_g))(t54827_ar))(t54823_ar)
            t54701_ifr = (((t6920_g))(l54828_xvs))(l54821_hth)
        end
    return t54701_ifr
end
    (t54830_a) -> begin
    @nospecialize t54830_a
        t54831_lv = ((t53466_g))(t54830_a)
        l54832_ith = getfield((t54831_lv), 1)
        l54833_rth = getfield((t54831_lv), 2)
        t54834_tp = ((l54829_generalize_recursion_theorem))(l54833_rth)
    return (l54832_ith, t54834_tp)
end
end
# source ind_types.ml:970:1453159
const t54835_initres = let
    t54836_ar = ((t54552_g))("option = NONE | SOME A")
    t54837_lv = ((t54610_g))(t54836_ar)
    l54838_option_INDUCT = getfield((t54837_lv), 1)
    l54839_option_RECURSION = getfield((t54837_lv), 2)
    (l54838_option_INDUCT, l54839_option_RECURSION)
end
const t54840_g = getfield(t54835_initres, 1)
const t54841_g = getfield(t54835_initres, 2)
# source ind_types.ml:974:1453282
const t54842_initres = let
    t54843_ar = ((t54552_g))("list = NIL | CONS A list")
    t54844_lv = ((t54610_g))(t54843_ar)
    l54845_list_INDUCT = getfield((t54844_lv), 1)
    l54846_list_RECURSION = getfield((t54844_lv), 2)
    (l54845_list_INDUCT, l54846_list_RECURSION)
end
const t54847_g = getfield(t54842_initres, 1)
const t54848_g = getfield(t54842_initres, 2)
# source ind_types.ml:978:1453403
const t54849_g = let
    t54850_ar = t11388_g(NIL)
    t54851_ar = t11320_g(PCons(t54840_g, NIL))
    t54852_ar = (((t8548_g))(t9225_g))(t9062_g)
    t54853_ar = (((t8548_g))(t54852_ar))(t54851_ar)
    t54854_tp = (((t8548_g))(t54853_ar))(t54850_ar)
    t54855_tp = t5809_g("!P:A option->bool. (!x. P x) <=> P NONE /\\ !a. P(SOME a)")
    t54856_ar = (t54855_tp, t54854_tp)
    t9927_g(t54856_ar)
end
# source ind_types.ml:982:1453569
const t54857_g = let
    t54858_ar = t17435_g(NIL)
    t54859_ar = t11320_g(PCons(t54849_g, NIL))
    t54860_ar = t5809_g("(?x. P x) <=> ~(!x. ~P x)")
    t54861_c = t17440_g(NIL, t54860_ar)
    t54862_ar = PCons(t54861_c, NIL)
    t54863_ar = t11320_g(t54862_ar)
    t54864_ar = (((t8548_g))(t9225_g))(t54863_ar)
    t54865_ar = (((t8548_g))(t54864_ar))(t54859_ar)
    t54866_tp = (((t8548_g))(t54865_ar))(t54858_ar)
    t54867_tp = t5809_g("!P:A option->bool. (?x. P x) <=> P NONE \\/ ?a. P(SOME a)")
    t54868_ar = (t54867_tp, t54866_tp)
    t9927_g(t54868_ar)
end
# source ind_types.ml:1011:1455622
const t54869_initres = let
    t54870_cell = MLRef(nothing)
    t54870_cell[] = (t54871_a) -> begin
    @nospecialize t54871_a
        return (t54872_a) -> begin
    @nospecialize t54872_a
            t54873_ifr = nothing
            if (ml_eq(t54871_a, 0))
                t54873_ifr = REFL(t54872_a)
            else
                t54874_ar = ml_isub(t54871_a, 1)
                t54875_ar = ((t54870_cell[]))(t54874_ar)
                t54876_ar = ((t5966_g))(t54875_ar)
                t54873_ifr = t5919_g(t54876_ar, t5839_g, t54872_a)
            end
    return t54873_ifr
end
end
    l54888_dest_clause = (t54877_a) -> begin
    @nospecialize t54877_a
        t54878_lv = ((t2146_g))(t54877_a)
        l54879_xs = getfield((t54878_lv), 1)
        l54880_eq = getfield((t54878_lv), 2)
        t54881_lv = dest_eq(l54880_eq)
        l54882_l = getfield((t54881_lv), 1)
        l54883_r = getfield((t54881_lv), 2)
        t54884_lv = ((t1829_g))(l54883_r)
        l54885_f = getfield((t54884_lv), 1)
        l54886_ts = getfield((t54884_lv), 2)
        t54887_tp = rator(l54882_l)
    return (l54879_xs, t54887_tp, l54885_f, l54886_ts)
end
    l54994_instantiate_recursion = (t54889_a) -> begin
    @nospecialize t54889_a
        return (t54890_a) -> begin
    @nospecialize t54890_a
            t54891_ar = concl(t54889_a)
            t54892_ar = ((t2146_g))(t54891_ar)
            t54893_ar = ml_snd(t54892_ar)
            t54894_lv = ((t2149_g))(t54893_ar)
            l54895_evs = getfield((t54894_lv), 1)
            l54896_bod = getfield((t54894_lv), 2)
            t54897_ar = ((t2141_g))(l54896_bod)
            t54898_ar = (((t339_g))(l54888_dest_clause))(t54897_ar)
            l54899_cls = ml_array_of_list(t54898_ar)
            l54900_n = ml_array_length(l54899_cls)
            l54917_tyins = t450_g((t54901_a) -> begin
    @nospecialize t54901_a
                l54902_k = getfield((t54901_a), 1)
                l54903_v = getfield((t54901_a), 2)
                return (t54904_a) -> begin
    @nospecialize t54904_a
                    t54905_lv = ml_array_get(l54899_cls, l54902_k)
                    l54906_fn = getfield((t54905_lv), 2)
                    t54907_ar = type_of(l54906_fn)
                    t54908_ar = t1772_g(t54907_ar)
                    l54909_rty = ml_snd(t54908_ar)
                    l54910_ty = type_of(l54903_v)
                    t54911_ar = ((t829_g))(l54909_rty)
                    t54912_ifr = nothing
                    if (t416_g(t54911_ar, t54904_a))
                        t54913_ar = t829_g(l54909_rty, t54904_a)
                        t54914_ifr = nothing
                        if (ml_eq(t54913_ar, l54910_ty))
                            t54914_ifr = t54904_a
                        else
                            t54914_ifr = ml_failwith("instantiate_recursion")
                        end
                        t54912_ifr = t54914_ifr
                    else
                        t54915_ifr = nothing
                        if (ml_eq(l54910_ty, l54909_rty))
                            t54915_ifr = t54904_a
                        else
                            t54916_ifr = nothing
                            if (is_vartype(l54909_rty))
                                t54916_ifr = PCons((l54910_ty, l54909_rty), t54904_a)
                            else
                                t54916_ifr = ml_failwith("instantiate_recursion")
                            end
                            t54915_ifr = t54916_ifr
                        end
                        t54912_ifr = t54915_ifr
                    end
    return t54912_ifr
end
end, t54890_a, NIL)
            l54918_rtys = (((t339_g))(ml_snd))(l54917_tyins)
            l54930_bad = (t54919_a) -> begin
    @nospecialize t54919_a
                l54920_xs = getfield((t54919_a), 1)
                l54921_fn = getfield((t54919_a), 2)
    return t620_g((t54922_a) -> begin
    @nospecialize t54922_a
                    t54925_bl = t620_g((t54923_a) -> begin
    @nospecialize t54923_a
                        t54924_ar = type_of(t54923_a)
    return t1779_g(t54922_a, t54924_ar)
end, l54920_xs)
                    t54926_br = true
                    if !(t54925_bl)
                        t54927_ar = type_of(l54921_fn)
                        t54928_ar = t1772_g(t54927_ar)
                        t54929_ar = ml_fst(t54928_ar)
                        t54926_br = t1779_g(t54922_a, t54929_ar)
                    end
    return t54926_br
end, l54918_rtys)
end
            t54931_ar = ml_array_to_list(l54899_cls)
            t54932_ifr = nothing
            if (t620_g(l54930_bad, t54931_ar))
                t54932_ifr = ml_failwith("instantiate_recursion")
            else
                l54933_ax_ = INST_TYPE(l54917_tyins, t54889_a)
                t54934_ar = concl(l54933_ax_)
                t54935_ar = ((t2146_g))(t54934_ar)
                t54936_ar = ml_fst(t54935_ar)
                t54937_ar = t2020_g(l54933_ax_)
                t54938_ar = t1862_g(t54937_ar, t54936_ar)
                l54939_th1 = t6823_g(t54938_ar, l54933_ax_)
                t54940_ar = concl(l54939_th1)
                t54941_ar = ((t2149_g))(t54940_ar)
                t54942_ar = ml_snd(t54941_ar)
                t54943_ar = ((t2141_g))(t54942_ar)
                t54944_ar = (((t339_g))(l54888_dest_clause))(t54943_ar)
                l54945_cls_ = ml_array_of_list(t54944_ar)
                l54946_nargs = ml_array_make(l54900_n, -1)
                l54947_nvars = ml_array_make(l54900_n, 0)
                l54972_mk_inst = (t54948_a) -> begin
    @nospecialize t54948_a
                    l54949_k = getfield((t54948_a), 1)
                    l54950_v = getfield((t54948_a), 2)
                    t54951_lv = ml_array_get(l54945_cls_, l54949_k)
                    l54952_xs = getfield((t54951_lv), 1)
                    l54953_f = getfield((t54951_lv), 3)
                    l54954_ts = getfield((t54951_lv), 4)
                    t54955_ar = ml_array_get(l54946_nargs, l54949_k)
                    t54956_ifr = nothing
                    if (ml_ge(t54955_ar, 0))
                        t54956_ifr = ml_failwith("instantiate_recursion")
                    else
                        t54957_ar = (((t339_g))(type_of))(l54954_ts)
                        l54958_ys = t1742_g(PCons(l54950_v, NIL), t54957_ar)
                        t54959_ar = frees(l54950_v)
                        t54960_ar = t790_g(t54959_ar, l54952_xs)
                        l54964_theta = (((t339_g))((t54961_a) -> begin
    @nospecialize t54961_a
                            t54962_ar = t842_g(l54954_ts, l54958_ys)
                            t54963_tp = t816_g(t54961_a, t54962_ar)
    return (t54963_tp, t54961_a)
end))(t54960_ar)
                        t54965_ar = ((t632_g))(l54954_ts)
                        t54966_disc = ml_array_set!(l54946_nargs, l54949_k, t54965_ar)
                        t54967_ar = ((t632_g))(l54952_xs)
                        t54968_disc = ml_array_set!(l54947_nvars, l54949_k, t54967_ar)
                        t54969_tp = vsubst(l54964_theta, l54950_v)
                        t54970_ar = (l54958_ys, t54969_tp)
                        t54971_tp = t1824_g(t54970_ar)
                        t54956_ifr = (t54971_tp, l54953_f)
                    end
    return t54956_ifr
end
                t54973_ar = (((t339_g))(l54972_mk_inst))(t54890_a)
                l54974_th2 = INST(t54973_ar, l54939_th1)
                t54975_cell = MLRef(nothing)
                t54975_cell[] = (t54976_a) -> begin
    @nospecialize t54976_a
                    return (t54977_a) -> begin
    @nospecialize t54977_a
                        l54985_conv = (t54978_a) -> begin
    @nospecialize t54978_a
                            t54979_ar = ml_array_get(l54946_nargs, t54976_a)
                            t54980_ifr = nothing
                            if (ml_lt(t54979_ar, 0))
                                t54980_ifr = REFL(t54978_a)
                            else
                                t54981_ar = ml_array_get(l54946_nargs, t54976_a)
                                t54982_ar = ((t54870_cell[]))(t54981_ar)
                                t54983_ar = ((t5977_g))(t54982_ar)
                                t54984_ar = ml_array_get(l54947_nvars, t54976_a)
                                t54980_ifr = (((((t431_g))(t54984_ar))(t6052_g))(t54983_ar))(t54978_a)
                            end
    return t54980_ifr
end
                        t54986_ar = ml_isub(l54900_n, 1)
                        t54987_ifr = nothing
                        if (ml_lt(t54976_a, t54986_ar))
                            t54988_ar = ml_iadd(t54976_a, 1)
                            t54989_ar = ((t54975_cell[]))(t54988_ar)
                            t54990_ar = ((t5977_g))(l54985_conv)
                            t54987_ifr = t5991_g(t54990_ar, t54989_ar, t54977_a)
                        else
                            t54987_ifr = ((l54985_conv))(t54977_a)
                        end
    return t54987_ifr
end
end
                t54991_ar = ((t54975_cell[]))(0)
                t54992_ar = ((t632_g))(l54895_evs)
                t54993_ar = t431_g(t54992_ar, t6052_g, t54991_ar)
                t54932_ifr = t6333_g(t54993_ar, l54974_th2)
            end
    return t54932_ifr
end
end
    l54997_constructor_head = (t54995_a) -> begin
    @nospecialize t54995_a
        t54996_ifr = nothing
        if (((t43361_g))(t54995_a))
            t54996_ifr = t54995_a
        else
            t54996_ifr = t441_g(rator, t54995_a)
        end
    return t54996_ifr
end
    l55001_constructor_args = (t54998_a) -> begin
    @nospecialize t54998_a
        t54999_ifr = nothing
        if (((t43361_g))(t54998_a))
            t54999_ifr = NIL
        else
            t55000_ar = ((t1829_g))(t54998_a)
            t54999_ifr = ml_snd(t55000_ar)
        end
    return t54999_ifr
end
    l55022_first_occurrences = (t55002_a) -> begin
    @nospecialize t55002_a
        t55003_cell = MLRef(nothing)
        t55003_cell[] = (t55004_a) -> begin
    @nospecialize t55004_a
            return (t55005_a) -> begin
    @nospecialize t55005_a
                t55006_scrut = t55005_a
                t55007_m = nothing
                t55008_md = false
                if !t55008_md
                    if ((t55006_scrut) isa PNil)
                        t55007_m = NIL
                        t55008_md = true
                    end
                end
                if !t55008_md
                    l55010_p = nothing
                    l55009_t = nothing
                    if ((t55006_scrut) isa PCons)
                        l55010_p = getfield((t55006_scrut), :head)
                        l55009_t = getfield((t55006_scrut), :tail)
                        t55011_tryr = nothing
                        try
                            t55013_ar = t441_g(rator, l55010_p)
                            t55014_ar = dest_const(t55013_ar)
                            t55011_tryr = ml_fst(t55014_ar)
                        catch t55015_exn
                            if !(t55015_exn isa MLException); rethrow(); end
                            t55012_tryd = false
                            if !t55012_tryd
                                if ((t55015_exn) isa HolError)
                                    t55011_tryr = ""
                                    t55012_tryd = true
                                end
                            end
                            if !t55012_tryd; rethrow(); end
                        end
                        l55016_c = t55011_tryr
                        t55017_c = (((t55003_cell[]))(PCons(l55016_c, t55004_a)))(l55009_t)
                        t55018_bl = ml_neq(l55016_c, "")
                        t55019_br = false
                        if t55018_bl
                            t55020_ar = t764_g(l55016_c, t55004_a)
                            t55019_br = ml_not(t55020_ar)
                        end
                        t55021_c = t55019_br
                        t55007_m = PCons(t55021_c, t55017_c)
                        t55008_md = true
                    end
                end
                if !t55008_md
                    throw(Match_failure("ind_types.ml", 1071, 6))
                end
    return t55007_m
end
end
    return (((t55003_cell[]))(NIL))(t55002_a)
end
    l55023_DEPAIR = t11261_g(t6265_g, PCons(t41022_g, NIL))
    l55037_finish_injectivity = (t55024_a) -> begin
    @nospecialize t55024_a
        return (t55025_a) -> begin
    @nospecialize t55025_a
            l55026_qtm = concl(t55025_a)
            t55027_ar = ((t5817_g))(t55024_a)
            l55028_f = t441_g(rator, t55027_ar)
            t55029_ar = REFL(l55028_f)
            t55030_ar = ASSUME(l55026_qtm)
            t55031_ar = ((t6609_g))(t55030_ar)
            t55032_ar = ((t268_g))(MK_COMB)
            t55033_ar = ((t289_g))(t55032_ar)
            l55034_rth = t463_g(t55033_ar, t55031_ar, t55029_ar)
            t55035_ar = (((t6650_g))(l55026_qtm))(l55034_rth)
            t55036_ar = (((t6650_g))(t55024_a))(t55025_a)
    return (((t6692_g))(t55036_ar))(t55035_ar)
end
end
    l55077_prove_injectivity_slow = (t55038_a) -> begin
    @nospecialize t55038_a
        return (t55039_a) -> begin
    @nospecialize t55039_a
            t55040_lv = ((t1829_g))(t55039_a)
            l55041_f = getfield((t55040_lv), 1)
            l55042_args = getfield((t55040_lv), 2)
            t55043_ar = ((t268_g))(t41104_g)
            l55044_rt = t476_g(t55043_ar, l55042_args)
            t55045_ar = type_of(l55044_rt)
            t55046_ar = type_of(t55039_a)
            l55047_ty = mk_fun_ty(t55046_ar, t55045_ar)
            t55048_tp = ((t1690_g))(PCons(t55039_a, NIL))
            t55049_ar = (t55048_tp, l55047_ty)
            l55050_fn = t1683_g(t55049_ar)
            t55051_tp = mk_comb((l55050_fn, t55039_a))
            t55052_ar = (t55051_tp, l55044_rt)
            l55053_dtm = mk_eq(t55052_ar)
            t55054_ar = t6789_g((l55042_args, l55053_dtm))
            l55055_eth = (((t43467_g))(t55038_a))(t55054_ar)
            l55056_args_ = t1862_g(l55042_args, l55042_args)
            t55057_tp = t1818_g((l55041_f, l55056_args_))
            t55058_ar = (t55039_a, t55057_tp)
            l55059_atm = mk_eq(t55058_ar)
            l55060_ath = ASSUME(l55059_atm)
            l55061_bth = (((t5853_g))(l55050_fn))(l55060_ath)
            t55062_ar = concl(l55055_eth)
            t55063_ar = ((t2148_g))(t55062_ar)
            t55064_ar = ml_snd(t55063_ar)
            t55065_ar = ASSUME(t55064_ar)
            l55066_cth1 = t6823_g(l55042_args, t55065_ar)
            t55067_ar = t842_g(l55056_args_, l55042_args)
            l55068_cth2 = INST(t55067_ar, l55066_cth1)
            t55069_ar = t5870_g(l55066_cth1)
            t55070_ar = TRANS(t55069_ar, l55061_bth)
            l55071_pth = TRANS(t55070_ar, l55068_cth2)
            t55072_ar = ((l55023_DEPAIR))(l55071_pth)
            l55073_tth = (((l55037_finish_injectivity))(l55059_atm))(t55072_ar)
            t55074_ar = (((t6920_g))(l55056_args_))(l55073_tth)
            l55075_uth = (((t6920_g))(l55042_args))(t55074_ar)
            t55076_ar = t7028_g(l55050_fn, l55075_uth)
    return t6468_g(l55055_eth, t55076_ar)
end
end
    t55078_cell = MLRef(nothing)
    t55078_cell[] = (t55079_a) -> begin
    @nospecialize t55079_a
        l55080_k = ((t632_g))(t55079_a)
        t55081_ifr = nothing
        if (ml_eq(l55080_k, 1))
            t55081_ifr = t325_g(t55079_a)
        else
            t55082_ar = ml_idiv(l55080_k, 2)
            t55083_lv = t724_g(t55082_ar, t55079_a)
            l55084_tys1 = getfield((t55083_lv), 1)
            l55085_tys2 = getfield((t55083_lv), 2)
            t55086_c = ((t55078_cell[]))(l55085_tys2)
            t55087_c = PCons(t55086_c, NIL)
            t55088_c = ((t55078_cell[]))(l55084_tys1)
            t55089_tp = PCons(t55088_c, t55087_c)
            t55090_ar = ("sum", t55089_tp)
            t55081_ifr = mk_type(t55090_ar)
        end
    return t55081_ifr
end
    t55091_cell = MLRef(nothing)
    t55091_cell[] = (t55092_a) -> begin
    @nospecialize t55092_a
        l55093_k = ((t632_g))(t55092_a)
        t55094_ifr = nothing
        if (ml_eq(l55093_k, 1))
            t55094_ifr = PCons(t282_g, NIL)
        else
            t55095_ar = ml_idiv(l55093_k, 2)
            t55096_lv = t724_g(t55095_ar, t55092_a)
            l55097_tys1 = getfield((t55096_lv), 1)
            l55098_tys2 = getfield((t55096_lv), 2)
            l55099_ty1 = ((t55078_cell[]))(l55097_tys1)
            l55100_ty2 = ((t55078_cell[]))(l55098_tys2)
            l55101_inl = mk_const(("INL", PCons((l55099_ty1, aty), PCons((l55100_ty2, bty), NIL))))
            l55102_inr = mk_const(("INR", PCons((l55099_ty1, aty), PCons((l55100_ty2, bty), NIL))))
            t55103_ar = ((t55091_cell[]))(l55098_tys2)
            t55108_ar = (((t339_g))((t55104_a) -> begin
    @nospecialize t55104_a
                return (t55105_a) -> begin
    @nospecialize t55105_a
                    t55106_tp = ((t55104_a))(t55105_a)
                    t55107_ar = (l55102_inr, t55106_tp)
    return mk_comb(t55107_ar)
end
end))(t55103_ar)
            t55109_ar = ((t55091_cell[]))(l55097_tys1)
            t55114_ar = (((t339_g))((t55110_a) -> begin
    @nospecialize t55110_a
                return (t55111_a) -> begin
    @nospecialize t55111_a
                    t55112_tp = ((t55110_a))(t55111_a)
                    t55113_ar = (l55101_inl, t55112_tp)
    return mk_comb(t55113_ar)
end
end))(t55109_ar)
            t55094_ifr = ml_append_list(t55114_ar, t55108_ar)
        end
    return t55094_ifr
end
    l55115_OUT_CONV = t11246_g(t282_g, PCons(t54606_g, PCons(t54608_g, NIL)))
    t55116_cell = MLRef(nothing)
    t55116_cell[] = (t55117_a) -> begin
    @nospecialize t55117_a
        t55118_tryr = nothing
        try
            t55120_ar = concl(t55117_a)
            t55121_ar = ((t5818_g))(t55120_ar)
            l55122_c = rator(t55121_ar)
            t55123_lv = dest_const(l55122_c)
            l55124_cn = getfield((t55123_lv), 1)
            l55125_cty = getfield((t55123_lv), 2)
            t55126_ifr = nothing
            if (ml_eq(l55124_cn, "INL"))
                t55126_ifr = "OUTL"
            else
                t55127_ifr = nothing
                if (ml_eq(l55124_cn, "INR"))
                    t55127_ifr = "OUTR"
                else
                    t55127_ifr = t266_g(nothing)
                end
                t55126_ifr = t55127_ifr
            end
            l55128_dn = t55126_ifr
            t55129_ar = t1772_g(l55125_cty)
            t55130_ar = ml_snd(t55129_ar)
            t55131_ar = dest_type(t55130_ar)
            l55132_tys = ml_snd(t55131_ar)
            t55133_ar = t332_g(l55132_tys)
            t55134_tp = t325_g(t55133_ar)
            t55135_c = (t55134_tp, bty)
            t55136_c = PCons(t55135_c, NIL)
            t55137_tp = t325_g(l55132_tys)
            t55138_c = (t55137_tp, aty)
            t55139_tp = PCons(t55138_c, t55136_c)
            t55140_ar = (l55128_dn, t55139_tp)
            l55141_d = mk_const(t55140_ar)
            l55142_th1 = (((t5853_g))(l55141_d))(t55117_a)
            t55143_ar = concl(l55142_th1)
            t55144_lv = dest_eq(t55143_ar)
            l55145_l = getfield((t55144_lv), 1)
            l55146_r = getfield((t55144_lv), 2)
            t55147_ar = ((l55115_OUT_CONV))(l55146_r)
            t55148_ar = ((l55115_OUT_CONV))(l55145_l)
            t55149_ar = t5870_g(t55148_ar)
            t55150_ar = TRANS(t55149_ar, l55142_th1)
            t55151_ar = TRANS(t55150_ar, t55147_ar)
            t55118_tryr = ((t55116_cell[]))(t55151_ar)
        catch t55152_exn
            if !(t55152_exn isa MLException); rethrow(); end
            t55119_tryd = false
            if !t55119_tryd
                if ((t55152_exn) isa HolError)
                    t55118_tryr = t55117_a
                    t55119_tryd = true
                end
            end
            if !t55119_tryd; rethrow(); end
        end
    return t55118_tryr
end
    l55264_prove_injectivity_fast = (t55153_a) -> begin
    @nospecialize t55153_a
        t55154_ar = concl(t55153_a)
        t55155_ar = ((t2146_g))(t55154_ar)
        t55156_ar = ml_snd(t55155_ar)
        t55157_ar = ((t2149_g))(t55156_ar)
        t55158_ar = ml_snd(t55157_ar)
        l55159_cls = ((t2141_g))(t55158_ar)
        t55160_ar = (((t301_g))(dest_comb))(t5817_g)
        t55161_ar = (((t301_g))(t55160_ar))(ml_snd)
        t55162_ar = (((t301_g))(t55161_ar))(t2146_g)
        l55163_lefts = (((t339_g))(t55162_ar))(l55159_cls)
        t55164_ar = ((t632_g))(l55163_lefts)
        t55165_ar = ml_isub(t55164_ar, 1)
        t55166_ar = t584_g(0, t55165_ar)
        t55167_ar = t842_g(t55166_ar, l55163_lefts)
        t55168_ar = (((t339_g))(ml_snd))(l55163_lefts)
        t55169_ar = ((l55022_first_occurrences))(t55168_ar)
        t55170_ar = t842_g(t55169_ar, t55167_ar)
        t55179_ar = t640_g((t55171_a) -> begin
    @nospecialize t55171_a
            l55172_f = getfield((t55171_a), 1)
            l55173_p = getfield((getfield((getfield((t55171_a), 2)), 2)), 2)
            l55174_args = ((l55001_constructor_args))(l55173_p)
            t55175_bl = l55172_f
            t55176_br = false
            if t55175_bl
                t55177_bl = ml_neq(l55174_args, NIL)
                t55178_br = false
                if t55177_bl
                    t55178_br = t592_g(is_var, l55174_args)
                end
                t55176_br = t55178_br
            end
    return t55176_br
end, t55170_ar)
        l55180_klefts = (((t339_g))(ml_snd))(t55179_ar)
        l55184_tup = (t55181_a) -> begin
    @nospecialize t55181_a
            t55182_ar = ((l55001_constructor_args))(t55181_a)
            t55183_ar = ((t268_g))(t41104_g)
    return t476_g(t55183_ar, t55182_ar)
end
        l55206_mk_vals = (t55185_a) -> begin
    @nospecialize t55185_a
            t55188_ar = t640_g((t55186_a) -> begin
    @nospecialize t55186_a
                l55187_f = getfield((getfield((t55186_a), 2)), 1)
    return ml_eq(l55187_f, t55185_a)
end, l55180_klefts)
            l55192_kps = (((t339_g))((t55189_a) -> begin
    @nospecialize t55189_a
                l55190_k = getfield((t55189_a), 1)
                l55191_p = getfield((getfield((t55189_a), 2)), 2)
    return (l55190_k, l55191_p)
end))(t55188_ar)
            t55193_ar = (((t301_g))(type_of))(l55184_tup)
            t55194_ar = (((t301_g))(t55193_ar))(ml_snd)
            t55195_ar = (((t339_g))(t55194_ar))(l55192_kps)
            l55196_tys = t918_g(t55195_ar)
            t55197_ar = ((t55091_cell[]))(l55196_tys)
            l55198_injs = t842_g(l55196_tys, t55197_ar)
    return (((t339_g))((t55199_a) -> begin
    @nospecialize t55199_a
                l55200_k = getfield((t55199_a), 1)
                l55201_p = getfield((t55199_a), 2)
                t55202_ar = ((l55184_tup))(l55201_p)
                t55203_ar = ((l55184_tup))(l55201_p)
                t55204_ar = type_of(t55203_ar)
                t55205_tp = ((((t816_g))(t55204_ar))(l55198_injs))(t55202_ar)
    return (l55200_k, t55205_tp)
end))(l55192_kps)
end
        t55207_ar = (((t301_g))(ml_fst))(ml_snd)
        t55208_ar = (((t339_g))(t55207_ar))(l55180_klefts)
        t55209_ar = t918_g(t55208_ar)
        t55210_ar = (((t301_g))(ml_curried(ml_append_list, 2)))(l55206_mk_vals)
        t55211_ar = t450_g(t55210_ar, t55209_ar, NIL)
        l55216_vals = t889_g((t55212_a) -> begin
    @nospecialize t55212_a
            l55213_k1 = getfield((t55212_a), 1)
            return (t55214_a) -> begin
    @nospecialize t55214_a
                l55215_k2 = getfield((t55214_a), 1)
    return ml_lt(l55213_k1, l55215_k2)
end
end, t55211_ar)
        l55217_eth = (((l54994_instantiate_recursion))(t55153_a))(l55216_vals)
        t55218_ar = concl(l55217_eth)
        t55219_lv = ((t2149_g))(t55218_ar)
        l55220_evs = getfield((t55219_lv), 1)
        l55221_bod = getfield((t55219_lv), 2)
        t55222_ar = ASSUME(l55221_bod)
        t55223_ar = ((t6609_g))(t55222_ar)
        l55224_cths = ml_array_of_list(t55223_ar)
        l55251_prove_injective = (t55225_a) -> begin
    @nospecialize t55225_a
            l55226_k = getfield((t55225_a), 1)
            l55227_fn = getfield((getfield((t55225_a), 2)), 1)
            l55228_pat = getfield((getfield((t55225_a), 2)), 2)
            l55229_args = ((l55001_constructor_args))(l55228_pat)
            l55230_args_ = t1862_g(l55229_args, l55229_args)
            t55231_tp = t441_g(rator, l55228_pat)
            t55232_ar = (t55231_tp, l55230_args_)
            t55233_tp = t1818_g(t55232_ar)
            t55234_ar = (l55228_pat, t55233_tp)
            l55235_atm = mk_eq(t55234_ar)
            t55236_ar = ml_array_get(l55224_cths, l55226_k)
            l55237_cth1 = t6823_g(l55229_args, t55236_ar)
            t55238_ar = ml_array_get(l55224_cths, l55226_k)
            l55239_cth2 = t6823_g(l55230_args_, t55238_ar)
            t55240_ar = concl(l55237_cth1)
            t55241_ar = ((t5818_g))(t55240_ar)
            l55242_fn_ = rator(t55241_ar)
            t55243_ar = ASSUME(l55235_atm)
            t55244_ar = (((t5853_g))(l55242_fn_))(t55243_ar)
            t55245_ar = t5870_g(l55237_cth1)
            t55246_ar = TRANS(t55245_ar, t55244_ar)
            l55247_pth = TRANS(t55246_ar, l55239_cth2)
            t55248_ar = ((t55116_cell[]))(l55247_pth)
            t55249_ar = ((l55023_DEPAIR))(t55248_ar)
            t55250_tp = (((l55037_finish_injectivity))(l55235_atm))(t55249_ar)
    return (t55250_tp, (l55229_args, l55230_args_))
end
        l55252_tths = (((t339_g))(l55251_prove_injective))(l55180_klefts)
        t55253_ar = (((t339_g))(ml_fst))(l55252_tths)
        t55254_ar = t476_g(t6508_g, t55253_ar)
        t55255_ar = t450_g(t7028_g, l55220_evs, t55254_ar)
        l55256_th = t6468_g(l55217_eth, t55255_ar)
        t55257_ar = ((t6609_g))(l55256_th)
        t55263_ar = t384_g((t55258_a) -> begin
    @nospecialize t55258_a
            return (t55259_a) -> begin
    @nospecialize t55259_a
                l55260_args = getfield((getfield((t55259_a), 2)), 1)
                l55261_args_ = getfield((getfield((t55259_a), 2)), 2)
                t55262_ar = (((t6920_g))(l55261_args_))(t55258_a)
    return (((t6920_g))(l55260_args))(t55262_ar)
end
end, t55257_ar, l55252_tths)
    return t476_g(t6508_g, t55263_ar)
end
    l55284_prove_constructors_injective = (t55265_a) -> begin
    @nospecialize t55265_a
        t55266_ar = concl(t55265_a)
        t55267_ar = ((t2146_g))(t55266_ar)
        t55268_ar = ml_snd(t55267_ar)
        t55269_ar = ((t2149_g))(t55268_ar)
        t55270_ar = ml_snd(t55269_ar)
        l55271_cls = ((t2141_g))(t55270_ar)
        t55272_ar = (((t301_g))(rand))(t5817_g)
        t55273_ar = (((t301_g))(t55272_ar))(ml_snd)
        t55274_ar = (((t301_g))(t55273_ar))(t2146_g)
        l55275_pats = (((t339_g))(t55274_ar))(l55271_cls)
        t55278_ifr = nothing
        if (t592_g((t55276_a) -> begin
    @nospecialize t55276_a
            t55277_ar = ((l55001_constructor_args))(t55276_a)
    return ml_eq(t55277_ar, NIL)
end, l55275_pats))
            t55278_ifr = ml_failwith("prove_constructors_injective")
        else
            t55279_tryr = nothing
            try
                t55279_tryr = ((l55264_prove_injectivity_fast))(t55265_a)
            catch t55281_exn
                if !(t55281_exn isa MLException); rethrow(); end
                t55280_tryd = false
                if !t55280_tryd
                    if ((t55281_exn) isa HolError)
                        t55282_ar = ((l55077_prove_injectivity_slow))(t55265_a)
                        t55283_ar = t669_g(t55282_ar, l55275_pats)
                        t55279_tryr = t476_g(t6508_g, t55283_ar)
                        t55280_tryd = true
                    end
                end
                if !t55280_tryd; rethrow(); end
            end
            t55278_ifr = t55279_tryr
        end
    return t55278_ifr
end
    l55359_prove_constructors_numbering = (t55285_a) -> begin
    @nospecialize t55285_a
        t55286_ar = concl(t55285_a)
        t55287_ar = ((t2146_g))(t55286_ar)
        t55288_ar = ml_snd(t55287_ar)
        t55289_ar = ((t2149_g))(t55288_ar)
        t55290_ar = ml_snd(t55289_ar)
        l55291_cls = ((t2141_g))(t55290_ar)
        t55292_ar = (((t301_g))(dest_comb))(t5817_g)
        t55293_ar = (((t301_g))(t55292_ar))(ml_snd)
        t55294_ar = (((t301_g))(t55293_ar))(t2146_g)
        l55295_lefts = (((t339_g))(t55294_ar))(l55291_cls)
        t55296_ar = (((t301_g))(t777_g))(ml_fst)
        l55297_fns = t450_g(t55296_ar, l55295_lefts, NIL)
        t55298_ar = ((t632_g))(l55295_lefts)
        t55299_ar = ml_isub(t55298_ar, 1)
        t55300_ar = t584_g(0, t55299_ar)
        t55301_ar = t842_g(t55300_ar, l55295_lefts)
        t55302_ar = (((t339_g))(ml_snd))(l55295_lefts)
        t55303_ar = ((l55022_first_occurrences))(t55302_ar)
        l55304_klefts = t842_g(t55303_ar, t55301_ar)
        l55314_ok = (t55305_a) -> begin
    @nospecialize t55305_a
            l55306_b = getfield((t55305_a), 1)
            l55307_p = getfield((getfield((getfield((t55305_a), 2)), 2)), 2)
            t55308_bl = l55306_b
            t55309_br = false
            if t55308_bl
                t55310_bl = ((t43361_g))(l55307_p)
                t55311_br = true
                if !(t55310_bl)
                    t55312_ar = ((t1829_g))(l55307_p)
                    t55313_ar = ml_snd(t55312_ar)
                    t55311_br = t592_g(is_var, t55313_ar)
                end
                t55309_br = t55311_br
            end
    return t55309_br
end
        l55327_groups = t669_g((t55315_a) -> begin
    @nospecialize t55315_a
            l55318_g = t640_g((t55316_a) -> begin
    @nospecialize t55316_a
                l55317_f_ = getfield((getfield((getfield((t55316_a), 2)), 2)), 1)
    return ml_eq(l55317_f_, t55315_a)
end, l55304_klefts)
            t55319_ar = ((t632_g))(l55318_g)
            t55320_bl = ml_lt(t55319_ar, 2)
            t55321_br = true
            if !(t55320_bl)
                t55322_ar = t592_g(l55314_ok, l55318_g)
                t55321_br = ml_not(t55322_ar)
            end
            t55323_ifr = nothing
            if (t55321_br)
                t55323_ifr = t266_g(nothing)
            else
                t55323_ifr = (((t339_g))((t55324_a) -> begin
    @nospecialize t55324_a
                    l55325_k = getfield((getfield((t55324_a), 2)), 1)
                    l55326_p = getfield((getfield((getfield((t55324_a), 2)), 2)), 2)
    return (l55325_k, l55326_p)
end))(l55318_g)
            end
    return t55323_ifr
end, l55297_fns)
        t55328_ifr = nothing
        if (ml_eq(l55327_groups, NIL))
            t55328_ifr = ml_failwith("prove_constructors_numbering")
        else
            t55339_ar = t450_g((t55329_a) -> begin
    @nospecialize t55329_a
                return (t55330_a) -> begin
    @nospecialize t55330_a
                    t55331_ar = ((t632_g))(t55329_a)
                    t55332_ar = ml_isub(t55331_ar, 1)
                    t55333_ar = t584_g(0, t55332_ar)
                    t55338_ar = t384_g((t55334_a) -> begin
    @nospecialize t55334_a
                        l55335_k = getfield((t55334_a), 1)
                        return (t55336_a) -> begin
    @nospecialize t55336_a
                            t55337_tp = t43355_g(t55336_a)
    return (l55335_k, t55337_tp)
end
end, t55329_a, t55333_ar)
    return ml_append_list(t55338_ar, t55330_a)
end
end, l55327_groups, NIL)
            l55344_vals = t889_g((t55340_a) -> begin
    @nospecialize t55340_a
                l55341_k1 = getfield((t55340_a), 1)
                return (t55342_a) -> begin
    @nospecialize t55342_a
                    l55343_k2 = getfield((t55342_a), 1)
    return ml_lt(l55341_k1, l55343_k2)
end
end, t55339_ar)
            l55345_eth = (((l54994_instantiate_recursion))(t55285_a))(l55344_vals)
            t55346_ar = concl(l55345_eth)
            t55347_lv = ((t2149_g))(t55346_ar)
            l55348_evs = getfield((t55347_lv), 1)
            l55349_bod = getfield((t55347_lv), 2)
            t55350_ar = ASSUME(l55349_bod)
            t55351_ar = ((t6609_g))(t55350_ar)
            l55352_cths = ml_array_of_list(t55351_ar)
            t55357_ar = t339_g((t55353_a) -> begin
    @nospecialize t55353_a
                l55354_k = getfield((t55353_a), 1)
                l55355_p = getfield((t55353_a), 2)
                t55356_tp = ml_array_get(l55352_cths, l55354_k)
    return (l55355_p, t55356_tp)
end)
            t55358_tp = (((t339_g))(t55357_ar))(l55327_groups)
            t55328_ifr = (l55345_eth, l55348_evs, t55358_tp)
        end
    return t55328_ifr
end
    l55375_DISTINCT_RULE = (t55360_a) -> begin
    @nospecialize t55360_a
        return (t55361_a) -> begin
    @nospecialize t55361_a
            return (t55362_a) -> begin
    @nospecialize t55362_a
                t55363_ar = concl(t55360_a)
                t55364_ar = ((t5818_g))(t55363_ar)
                l55365_fn = rator(t55364_ar)
                t55366_ar = ASSUME(t55362_a)
                t55367_ar = (((t5853_g))(l55365_fn))(t55366_ar)
                t55368_ar = t5870_g(t55360_a)
                t55369_ar = TRANS(t55368_ar, t55367_ar)
                l55370_th1 = TRANS(t55369_ar, t55361_a)
                t55371_ar = concl(l55370_th1)
                t55372_ar = ((t50257_g))(t55371_ar)
                t55373_ar = EQ_MP(t55372_ar, l55370_th1)
                t55374_ar = (((t6650_g))(t55362_a))(t55373_ar)
    return ((t7188_g))(t55374_ar)
end
end
end
    l55376_num_ty = t5802_g("num")
    t55377_cell = MLRef(nothing)
    t55377_cell[] = (t55378_a) -> begin
    @nospecialize t55378_a
        return (t55379_a) -> begin
    @nospecialize t55379_a
            return (t55380_a) -> begin
    @nospecialize t55380_a
                t55381_ifr = nothing
                if (ml_eq(t55379_a, NIL))
                    t55381_ifr = NIL
                else
                    t55382_ar = t332_g(t55380_a)
                    t55383_ar = t332_g(t55379_a)
                    t55384_ar = ((((t55377_cell[]))(t55378_a))(t55383_ar))(t55382_ar)
                    t55385_ar = t332_g(t55380_a)
                    t55386_ar = t325_g(t55379_a)
                    t55387_ar = ((t55378_a))(t55386_ar)
                    t55388_ar = (((t339_g))(t55387_ar))(t55385_ar)
                    t55381_ifr = ml_append_list(t55388_ar, t55384_ar)
                end
    return t55381_ifr
end
end
end
    t55389_ar = t5809_g("a ==> F <=> ~a")
    t55390_ar = ((t14044_g))(t55389_ar)
    t55391_ar = ((t10225_g))(t55390_ar)
    t55392_ar = ((t6333_g))(t55391_ar)
    l55393_NEGATE = (((t301_g))(t6921_g))(t55392_ar)
    l55448_prove_distinctness_slow = (t55394_a) -> begin
    @nospecialize t55394_a
        return (t55395_a) -> begin
    @nospecialize t55395_a
            t55396_ar = ((t632_g))(t55395_a)
            t55397_ar = ml_isub(t55396_ar, 1)
            t55398_ar = t584_g(0, t55397_ar)
            l55399_nums = (((t339_g))(t43355_g))(t55398_ar)
            t55400_ar = t325_g(t55395_a)
            t55401_c = type_of(t55400_ar)
            t55402_tp = PCons(t55401_c, PCons(l55376_num_ty, NIL))
            t55403_ar = ("fun", t55402_tp)
            t55404_tp = mk_type(t55403_ar)
            t55405_tp = ((t1690_g))(t55395_a)
            t55406_ar = (t55405_tp, t55404_tp)
            l55407_fn = t1683_g(t55406_ar)
            t55408_ar = (((t268_g))(mk_comb))(l55407_fn)
            l55409_ls = (((t339_g))(t55408_ar))(t55395_a)
            l55416_defs = t384_g((t55410_a) -> begin
    @nospecialize t55410_a
                return (t55411_a) -> begin
    @nospecialize t55411_a
                    t55412_tp = mk_eq((t55410_a, t55411_a))
                    t55413_ar = rand(t55410_a)
                    t55414_tp = frees(t55413_ar)
                    t55415_ar = (t55414_tp, t55412_tp)
    return t6789_g(t55415_ar)
end
end, l55409_ls, l55399_nums)
            t55417_ar = ((t6506_g))(l55416_defs)
            l55418_eth = (((t43467_g))(t55394_a))(t55417_ar)
            t55419_ar = concl(l55418_eth)
            t55420_lv = ((t2148_g))(t55419_ar)
            l55421_ev = getfield((t55420_lv), 1)
            l55422_bod = getfield((t55420_lv), 2)
            t55423_ar = ASSUME(l55422_bod)
            t55424_ar = ((t6609_g))(t55423_ar)
            l55425_REWRITE = t11261_g(t6261_g, t55424_ar)
            l55433_pat_ = (((t339_g))((t55426_a) -> begin
    @nospecialize t55426_a
                t55427_ifr = nothing
                if (((t43361_g))(t55426_a))
                    t55427_ifr = (t55426_a, NIL)
                else
                    t55427_ifr = ((t1829_g))(t55426_a)
                end
                t55428_lv = t55427_ifr
                l55429_f = getfield((t55428_lv), 1)
                l55430_args = getfield((t55428_lv), 2)
                t55431_tp = t1862_g(l55430_args, l55430_args)
                t55432_ar = (l55429_f, t55431_tp)
    return t1818_g(t55432_ar)
end))(t55395_a)
            t55434_ar = ((t268_g))(mk_eq)
            l55435_pairs = ((((t55377_cell[]))(t55434_ar))(t55395_a))(l55433_pat_)
            t55436_ar = t5853_g(l55407_fn)
            t55437_ar = (((t301_g))(l55425_REWRITE))(t55436_ar)
            t55438_ar = (((t301_g))(t55437_ar))(ASSUME)
            l55439_nths = (((t339_g))(t55438_ar))(l55435_pairs)
            l55444_fths = t384_g((t55440_a) -> begin
    @nospecialize t55440_a
                return (t55441_a) -> begin
    @nospecialize t55441_a
                    t55442_ar = t6333_g(t50257_g, t55441_a)
                    t55443_ar = (((t6650_g))(t55440_a))(t55442_ar)
    return ((l55393_NEGATE))(t55443_ar)
end
end, l55435_pairs, l55439_nths)
            t55445_ar = t476_g(t6508_g, l55444_fths)
            t55446_ar = t7028_g(l55421_ev, t55445_ar)
            t55447_ar = t6468_g(l55418_eth, t55446_ar)
    return ((t6609_g))(t55447_ar)
end
end
    l55488_prove_distinctness_fast = (t55449_a) -> begin
    @nospecialize t55449_a
        t55450_lv = ((l55359_prove_constructors_numbering))(t55449_a)
        l55451_eth = getfield((t55450_lv), 1)
        l55452_evs = getfield((t55450_lv), 2)
        l55453_groups = getfield((t55450_lv), 3)
        l55480_prove_group = (t55454_a) -> begin
    @nospecialize t55454_a
            l55465_g_ = (((t339_g))((t55455_a) -> begin
    @nospecialize t55455_a
                l55456_p = getfield((t55455_a), 1)
                l55457_th = getfield((t55455_a), 2)
                l55458_args = ((l55001_constructor_args))(l55456_p)
                l55459_args_ = t1862_g(l55458_args, l55458_args)
                t55460_tp = ((l54997_constructor_head))(l55456_p)
                t55461_ar = (t55460_tp, l55459_args_)
                t55462_tp = t1818_g(t55461_ar)
                t55463_tp = t6823_g(l55459_args_, l55457_th)
                t55464_tp = t6823_g(l55458_args, l55457_th)
    return (t55464_tp, t55463_tp, l55456_p, t55462_tp)
end))(t55454_a)
            t55466_cell = MLRef(nothing)
            t55466_cell[] = (t55467_a) -> begin
    @nospecialize t55467_a
                t55468_scrut = t55467_a
                t55469_m = nothing
                t55470_md = false
                if !t55470_md
                    l55472_thi = nothing
                    l55473_p = nothing
                    l55471_t = nothing
                    if ((t55468_scrut) isa PCons)
                        l55472_thi = getfield((getfield((t55468_scrut), :head)), 1)
                        l55473_p = getfield((getfield((t55468_scrut), :head)), 3)
                        l55471_t = getfield((t55468_scrut), :tail)
                        t55474_ar = ((t55466_cell[]))(l55471_t)
                        t55479_ar = (((t339_g))((t55475_a) -> begin
    @nospecialize t55475_a
                            l55476_thj = getfield((t55475_a), 2)
                            l55477_q = getfield((t55475_a), 4)
                            t55478_ar = mk_eq((l55473_p, l55477_q))
    return ((((l55375_DISTINCT_RULE))(l55472_thi))(l55476_thj))(t55478_ar)
end))(l55471_t)
                        t55469_m = ml_append_list(t55479_ar, t55474_ar)
                        t55470_md = true
                    end
                end
                if !t55470_md
                    if ((t55468_scrut) isa PNil)
                        t55469_m = NIL
                        t55470_md = true
                    end
                end
                if !t55470_md
                    throw(Match_failure("ind_types.ml", 1225, 8))
                end
    return t55469_m
end
    return ((t55466_cell[]))(l55465_g_)
end
        t55481_ar = (((t301_g))(ml_curried(ml_append_list, 2)))(l55480_prove_group)
        l55482_ths = t450_g(t55481_ar, l55453_groups, NIL)
        t55483_ar = t476_g(t6508_g, l55482_ths)
        t55484_ar = t450_g(t7028_g, l55452_evs, t55483_ar)
        l55485_th = t6468_g(l55451_eth, t55484_ar)
        t55486_ar = ((t6609_g))(l55485_th)
        t55487_ar = (((t339_g))(t6921_g))(t55486_ar)
    return t476_g(t6508_g, t55487_ar)
end
    l55516_prove_constructors_distinct = (t55489_a) -> begin
    @nospecialize t55489_a
        t55490_ar = concl(t55489_a)
        t55491_ar = ((t2146_g))(t55490_ar)
        t55492_ar = ml_snd(t55491_ar)
        t55493_ar = ((t2149_g))(t55492_ar)
        t55494_ar = ml_snd(t55493_ar)
        l55495_cls = ((t2141_g))(t55494_ar)
        t55496_ar = (((t301_g))(dest_comb))(t5817_g)
        t55497_ar = (((t301_g))(t55496_ar))(ml_snd)
        t55498_ar = (((t301_g))(t55497_ar))(t2146_g)
        l55499_lefts = (((t339_g))(t55498_ar))(l55495_cls)
        t55500_ar = (((t301_g))(t777_g))(ml_fst)
        l55501_fns = t450_g(t55500_ar, l55499_lefts, NIL)
        l55506_pats = (((t339_g))((t55502_a) -> begin
    @nospecialize t55502_a
            t55503_ar = ((ml_curried(ml_eq, 2)))(t55502_a)
            t55504_ar = (((t301_g))(t55503_ar))(ml_fst)
            t55505_ar = t640_g(t55504_ar, l55499_lefts)
    return (((t339_g))(ml_snd))(t55505_ar)
end))(l55501_fns)
        t55509_ifr = nothing
        if (t592_g((t55507_a) -> begin
    @nospecialize t55507_a
            t55508_ar = ((t632_g))(t55507_a)
    return ml_lt(t55508_ar, 2)
end, l55506_pats))
            t55509_ifr = ml_failwith("prove_constructors_distinct")
        else
            t55510_tryr = nothing
            try
                t55510_tryr = ((l55488_prove_distinctness_fast))(t55489_a)
            catch t55512_exn
                if !(t55512_exn isa MLException); rethrow(); end
                t55511_tryd = false
                if !t55511_tryd
                    if ((t55512_exn) isa HolError)
                        t55513_ar = ((l55448_prove_distinctness_slow))(t55489_a)
                        t55514_ar = t669_g(t55513_ar, l55506_pats)
                        t55515_ar = t476_g(ml_curried(ml_append_list, 2), t55514_ar)
                        t55510_tryr = t476_g(t6508_g, t55515_ar)
                        t55511_tryd = true
                    end
                end
                if !t55511_tryd; rethrow(); end
            end
            t55509_ifr = t55510_tryr
        end
    return t55509_ifr
end
    l55641_constructors_distinct_convs = (t55517_a) -> begin
    @nospecialize t55517_a
        t55518_lv = ((l55359_prove_constructors_numbering))(t55517_a)
        l55519_eth = getfield((t55518_lv), 1)
        l55520_evs = getfield((t55518_lv), 2)
        l55521_groups = getfield((t55518_lv), 3)
        l55639_mk_convs = (t55522_a) -> begin
    @nospecialize t55522_a
            l55523_n = ((t632_g))(t55522_a)
            t55524_ar = (((t339_g))(ml_fst))(t55522_a)
            l55525_pats = ml_array_of_list(t55524_ar)
            t55526_ar = (((t339_g))(ml_snd))(t55522_a)
            l55527_cths = ml_array_of_list(t55526_ar)
            t55528_ar = ml_array_get(l55525_pats, 0)
            l55529_ty = type_of(t55528_ar)
            t55530_ar = ml_array_to_list(l55525_pats)
            l55531_heads = (((t339_g))(l54997_constructor_head))(t55530_ar)
            t55532_ar = ml_isub(l55523_n, 1)
            t55533_ar = t584_g(0, t55532_ar)
            t55534_ar = t842_g(l55531_heads, t55533_ar)
            t55535_ar = (((t301_g))(t43361_g))(ml_fst)
            t55536_lv = t653_g(t55535_ar, t55534_ar)
            l55537_nums = getfield((t55536_lv), 1)
            l55538_cons = getfield((t55536_lv), 2)
            l55544_ctab = t450_g((t55539_a) -> begin
    @nospecialize t55539_a
                l55540_c = getfield((t55539_a), 1)
                l55541_i = getfield((t55539_a), 2)
                t55542_ar = dest_const(l55540_c)
                t55543_ar = ml_fst(t55542_ar)
    return (((t1541_g))(t55543_ar))(l55541_i)
end, l55538_cons, t1152_g)
            l55550_index = (t55545_a) -> begin
    @nospecialize t55545_a
                t55546_ifr = nothing
                if (((t43361_g))(t55545_a))
                    t55546_ifr = t816_g(t55545_a, l55537_nums)
                else
                    t55547_ar = t441_g(rator, t55545_a)
                    t55548_ar = dest_const(t55547_ar)
                    t55549_ar = ml_fst(t55548_ar)
                    t55546_ifr = (((t1291_g))(l55544_ctab))(t55549_ar)
                end
    return t55546_ifr
end
            l55551_rows = ml_array_make(l55523_n, MLArray(Any[]))
            l55604_row = (t55552_a) -> begin
    @nospecialize t55552_a
                t55553_ar = ml_array_get(l55551_rows, t55552_a)
                t55554_ar = ml_array_length(t55553_ar)
                t55555_ifr = nothing
                if (ml_gt(t55554_ar, 0))
                    t55555_ifr = ml_array_get(l55551_rows, t55552_a)
                else
                    l55556_p = ml_array_get(l55525_pats, t55552_a)
                    l55557_args = ((l55001_constructor_args))(l55556_p)
                    t55558_ar = ml_array_get(l55527_cths, t55552_a)
                    l55559_thi = t6823_g(l55557_args, t55558_ar)
                    t55560_ar = ml_isub(l55523_n, 1)
                    t55561_ar = t584_g(0, t55560_ar)
                    t55562_ar = ((ml_curried(ml_neq, 2)))(t55552_a)
                    l55563_js = t640_g(t55562_ar, t55561_ar)
                    t55564_cell = MLRef(nothing)
                    t55564_cell[] = (t55565_a) -> begin
    @nospecialize t55565_a
                        return (t55566_a) -> begin
    @nospecialize t55566_a
                            t55567_scrut = t55566_a
                            t55568_m = nothing
                            t55569_md = false
                            if !t55569_md
                                if ((t55567_scrut) isa PNil)
                                    t55568_m = NIL
                                    t55569_md = true
                                end
                            end
                            if !t55569_md
                                l55571_v = nothing
                                l55570_t = nothing
                                if ((t55567_scrut) isa PCons)
                                    l55571_v = getfield((t55567_scrut), :head)
                                    l55570_t = getfield((t55567_scrut), :tail)
                                    l55572_ty = type_of(l55571_v)
                                    t55577_ar = (((t339_g))((t55573_a) -> begin
    @nospecialize t55573_a
                                        t55574_ar = dest_var(t55573_a)
                                        t55575_tp = ml_fst(t55574_ar)
                                        t55576_ar = (t55575_tp, l55572_ty)
    return mk_var(t55576_ar)
end))(t55565_a)
                                    l55578_v_ = variant(t55577_ar, l55571_v)
                                    t55579_c = (((t55564_cell[]))(PCons(l55578_v_, t55565_a)))(l55570_t)
                                    t55568_m = PCons(l55578_v_, t55579_c)
                                    t55569_md = true
                                end
                            end
                            if !t55569_md
                                throw(Match_failure("ind_types.ml", 1265, 10))
                            end
    return t55568_m
end
end
                    l55591_ths = (((t339_g))((t55580_a) -> begin
    @nospecialize t55580_a
                        l55581_q = ml_array_get(l55525_pats, t55580_a)
                        t55582_ar = ((l55001_constructor_args))(l55581_q)
                        l55583_args_ = (((t55564_cell[]))(l55557_args))(t55582_ar)
                        t55584_tp = ((l54997_constructor_head))(l55581_q)
                        t55585_ar = (t55584_tp, l55583_args_)
                        t55586_tp = t1818_g(t55585_ar)
                        t55587_ar = (l55556_p, t55586_tp)
                        t55588_ar = mk_eq(t55587_ar)
                        t55589_ar = ml_array_get(l55527_cths, t55580_a)
                        t55590_ar = t6823_g(l55583_args_, t55589_ar)
    return ((((l55375_DISTINCT_RULE))(l55559_thi))(t55590_ar))(t55588_ar)
end))(l55563_js)
                    t55592_ar = t476_g(t6508_g, l55591_ths)
                    t55593_ar = t450_g(t7028_g, l55520_evs, t55592_ar)
                    l55594_th = t6468_g(l55519_eth, t55593_ar)
                    l55595_r = ml_array_make(l55523_n, t6480_g)
                    t55596_ar = ((t6609_g))(l55594_th)
                    t55597_ar = t842_g(l55563_js, t55596_ar)
                    t55602_disc = t878_g((t55598_a) -> begin
    @nospecialize t55598_a
                        l55599_j = getfield((t55598_a), 1)
                        l55600_th = getfield((t55598_a), 2)
                        t55601_ar = ((t7204_g))(l55600_th)
    return ml_array_set!(l55595_r, l55599_j, t55601_ar)
end, t55597_ar)
                    t55603_disc = ml_array_set!(l55551_rows, t55552_a, l55595_r)
                    t55555_ifr = l55595_r
                end
    return t55555_ifr
end
            l55625_conv = (t55605_a) -> begin
    @nospecialize t55605_a
                t55606_tryr = nothing
                try
                    t55608_lv = dest_eq(t55605_a)
                    l55609_l = getfield((t55608_lv), 1)
                    l55610_r = getfield((t55608_lv), 2)
                    l55611_i = ((l55550_index))(l55609_l)
                    l55612_j = ((l55550_index))(l55610_r)
                    t55613_bl = ml_eq(l55611_i, l55612_j)
                    t55614_br = true
                    if !(t55613_bl)
                        t55615_ar = type_of(l55609_l)
                        t55616_ar = (((t1961_g))(l55529_ty))(t55615_ar)
                        t55617_ar = t416_g(t55616_ar, NIL)
                        t55614_br = ml_not(t55617_ar)
                    end
                    t55618_ifr = nothing
                    if (t55614_br)
                        t55618_ifr = t266_g(nothing)
                    else
                        t55618_ifr = (l55611_i, l55612_j)
                    end
                    t55606_tryr = t55618_ifr
                catch t55619_exn
                    if !(t55619_exn isa MLException); rethrow(); end
                    t55607_tryd = false
                    if !t55607_tryd
                        if ((t55619_exn) isa HolError)
                            t55606_tryr = ml_failwith("constructors_distinct_convs")
                            t55607_tryd = true
                        end
                    end
                    if !t55607_tryd; rethrow(); end
                end
                t55620_lv = t55606_tryr
                l55621_i = getfield((t55620_lv), 1)
                l55622_j = getfield((t55620_lv), 2)
                t55623_ar = ((l55604_row))(l55621_i)
                t55624_ar = ml_array_get(t55623_ar, l55622_j)
    return (((t10225_g))(t55624_ar))(t55605_a)
end
            t55626_ar = ml_array_to_list(l55525_pats)
    return (((t339_g))((t55627_a) -> begin
    @nospecialize t55627_a
                l55628_args = ((l55001_constructor_args))(t55627_a)
                t55629_c = (((t339_g))(type_of))(l55628_args)
                t55630_ar = PCons(l55529_ty, t55629_c)
                l55631_gvs = t1742_g(NIL, t55630_ar)
                t55632_tp = t325_g(l55631_gvs)
                t55633_tp = t332_g(l55631_gvs)
                t55634_tp = ((l54997_constructor_head))(t55627_a)
                t55635_ar = (t55634_tp, t55633_tp)
                t55636_tp = t1818_g(t55635_ar)
                t55637_ar = (t55636_tp, t55632_tp)
                t55638_tp = mk_eq(t55637_ar)
    return (t55638_tp, l55625_conv)
end))(t55626_ar)
end
        t55640_ar = (((t301_g))(ml_curried(ml_append_list, 2)))(l55639_mk_convs)
    return t450_g(t55640_ar, l55521_groups, NIL)
end
    t55642_lv = (l55284_prove_constructors_injective, l55516_prove_constructors_distinct, l55641_constructors_distinct_convs)
    l55643_prove_constructors_injective = getfield((t55642_lv), 1)
    l55644_prove_constructors_distinct = getfield((t55642_lv), 2)
    l55645_constructors_distinct_convs = getfield((t55642_lv), 3)
    (l55643_prove_constructors_injective, l55644_prove_constructors_distinct, l55645_constructors_distinct_convs)
end
const t55646_g = getfield(t54869_initres, 1)
const t55647_g = getfield(t54869_initres, 2)
const t55648_g = getfield(t54869_initres, 3)
# source ind_types.ml:1301:1469511
const t55649_g = let
    l55659_mk_exclauses = (t55650_a) -> begin
    @nospecialize t55650_a
        return (t55651_a) -> begin
    @nospecialize t55651_a
            l55656_xts = (((t339_g))((t55652_a) -> begin
    @nospecialize t55652_a
                t55653_tp = mk_eq((t55650_a, t55652_a))
                t55654_tp = frees(t55652_a)
                t55655_ar = (t55654_tp, t55653_tp)
    return t6932_g(t55655_ar)
end))(t55651_a)
            t55657_tp = ((t7042_g))(l55656_xts)
            t55658_ar = (t55650_a, t55657_tp)
    return mk_abs(t55658_ar)
end
end
    l55675_mk_exclauses_apart = (t55660_a) -> begin
    @nospecialize t55660_a
        return (t55661_a) -> begin
    @nospecialize t55661_a
            return (t55662_a) -> begin
    @nospecialize t55662_a
                l55671_mk_xt = (t55663_a) -> begin
    @nospecialize t55663_a
                    l55664_fvs = frees(t55663_a)
                    l55665_fvs_ = t1862_g(t55660_a, l55664_fvs)
                    t55666_ar = t842_g(l55665_fvs_, l55664_fvs)
                    t55667_tp = vsubst(t55666_ar, t55663_a)
                    t55668_ar = (t55661_a, t55667_tp)
                    t55669_tp = mk_eq(t55668_ar)
                    t55670_ar = (l55665_fvs_, t55669_tp)
    return t6932_g(t55670_ar)
end
                t55672_ar = (((t339_g))(l55671_mk_xt))(t55662_a)
                t55673_tp = ((t7042_g))(t55672_ar)
                t55674_ar = (t55661_a, t55673_tp)
    return mk_abs(t55674_ar)
end
end
end
    l55700_prove_triv = (t55676_a) -> begin
    @nospecialize t55676_a
        t55677_lv = ((t2149_g))(t55676_a)
        l55678_evs = getfield((t55677_lv), 1)
        l55679_bod = getfield((t55677_lv), 2)
        t55680_lv = dest_eq(l55679_bod)
        l55681_l = getfield((t55680_lv), 1)
        l55682_r = getfield((t55680_lv), 2)
        t55683_ifr = nothing
        if (ml_eq(l55681_l, l55682_r))
            t55683_ifr = REFL(l55681_l)
        else
            t55684_lv = ((t1829_g))(l55681_l)
            l55685_lf = getfield((t55684_lv), 1)
            l55686_largs = getfield((t55684_lv), 2)
            t55687_lv = ((t1829_g))(l55682_r)
            l55688_rf = getfield((t55687_lv), 1)
            l55689_rargs = getfield((t55687_lv), 2)
            t55690_ifr = nothing
            if (ml_eq(l55685_lf, l55688_rf))
                t55691_ar = t842_g(l55689_rargs, l55686_largs)
                t55692_ar = (((t301_g))(ASSUME))(mk_eq)
                l55693_ths = (((t339_g))(t55692_ar))(t55691_ar)
                t55694_ar = REFL(l55685_lf)
                t55695_ar = ((t268_g))(MK_COMB)
                t55696_ar = ((t289_g))(t55695_ar)
                l55697_th1 = t463_g(t55696_ar, l55693_ths, t55694_ar)
                t55698_ar = t5870_g(l55697_th1)
                t55699_ar = (((t339_g))(concl))(l55693_ths)
                t55690_ifr = t450_g(t12133_g, t55699_ar, t55698_ar)
            else
                t55690_ifr = ml_failwith("prove_triv")
            end
            t55683_ifr = t55690_ifr
        end
    return t55683_ifr
end
    t55701_cell = MLRef(nothing)
    t55701_cell[] = (t55702_a) -> begin
    @nospecialize t55702_a
        t55703_ifr = nothing
        if (((t2150_g))(t55702_a))
            t55704_lv = ((t2151_g))(t55702_a)
            l55705_l = getfield((t55704_lv), 1)
            l55706_r = getfield((t55704_lv), 2)
            t55707_tryr = nothing
            try
                t55709_ar = ((l55700_prove_triv))(l55705_l)
                t55707_tryr = (((t7044_g))(t55709_ar))(l55706_r)
            catch t55710_exn
                if !(t55710_exn isa MLException); rethrow(); end
                t55708_tryd = false
                if !t55708_tryd
                    if ((t55710_exn) isa HolError)
                        t55711_ar = ((t55701_cell[]))(l55706_r)
                        t55707_tryr = (((t7078_g))(l55705_l))(t55711_ar)
                        t55708_tryd = true
                    end
                end
                if !t55708_tryd; rethrow(); end
            end
            t55703_ifr = t55707_tryr
        else
            t55703_ifr = ((l55700_prove_triv))(t55702_a)
        end
    return t55703_ifr
end
    l55722_prove_eclause = (t55712_a) -> begin
    @nospecialize t55712_a
        t55713_lv = ((t2146_g))(t55712_a)
        l55714_avs = getfield((t55713_lv), 1)
        l55715_bod = getfield((t55713_lv), 2)
        t55716_ifr = nothing
        if (((t2142_g))(l55715_bod))
            t55716_ifr = rand(l55715_bod)
        else
            t55716_ifr = l55715_bod
        end
        l55717_ctm = t55716_ifr
        l55718_cth = ((t55701_cell[]))(l55717_ctm)
        t55719_ifr = nothing
        if (((t2142_g))(l55715_bod))
            t55720_ar = ((t5817_g))(l55715_bod)
            t55719_ifr = (((t6650_g))(t55720_ar))(l55718_cth)
        else
            t55719_ifr = l55718_cth
        end
        l55721_dth = t55719_ifr
    return (((t6920_g))(l55714_avs))(l55721_dth)
end
    (t55723_a) -> begin
    @nospecialize t55723_a
        t55724_ar = concl(t55723_a)
        t55725_lv = ((t2146_g))(t55724_ar)
        l55726_avs = getfield((t55725_lv), 1)
        l55727_bod = getfield((t55725_lv), 2)
        t55728_ar = ((t5817_g))(l55727_bod)
        t55729_ar = ((t2141_g))(t55728_ar)
        t55730_ar = (((t301_g))(ml_snd))(t2146_g)
        l55731_cls = (((t339_g))(t55730_ar))(t55729_ar)
        l55734_pats = (((t339_g))((t55732_a) -> begin
    @nospecialize t55732_a
            t55733_ifr = nothing
            if (((t2142_g))(t55732_a))
                t55733_ifr = rand(t55732_a)
            else
                t55733_ifr = t55732_a
            end
    return t55733_ifr
end))(l55731_cls)
        l55735_spats = (((t339_g))(dest_comb))(l55734_pats)
        t55736_ar = (((t301_g))(t777_g))(ml_fst)
        l55737_preds = t450_g(t55736_ar, l55735_spats, NIL)
        l55743_rpatlist = (((t339_g))((t55738_a) -> begin
    @nospecialize t55738_a
            t55742_ar = t640_g((t55739_a) -> begin
    @nospecialize t55739_a
                l55740_p = getfield((t55739_a), 1)
                l55741_x = getfield((t55739_a), 2)
    return ml_eq(l55740_p, t55738_a)
end, l55735_spats)
    return (((t339_g))(ml_snd))(t55742_ar)
end))(l55737_preds)
        t55744_ar = (((t301_g))(type_of))(t325_g)
        t55745_ar = (((t339_g))(t55744_ar))(l55743_rpatlist)
        t55746_ar = freesl(l55734_pats)
        l55747_xs = ((((t2373_g))("x"))(t55746_ar))(t55745_ar)
        l55748_xpreds = t384_g(l55659_mk_exclauses, l55747_xs, l55743_rpatlist)
        l55749_sth = ((t6839_g))(t55723_a)
        t55750_ar = concl(l55749_sth)
        t55751_ar = ((t1872_g))(t55750_ar)
        t55752_ar = ml_append_list(l55747_xs, t55751_ar)
        t55753_ar = ((l55675_mk_exclauses_apart))(t55752_ar)
        l55754_xpreds_ = t384_g(t55753_ar, l55747_xs, l55743_rpatlist)
        t55755_ar = t842_g(l55754_xpreds_, l55737_preds)
        t55756_ar = INST(t55755_ar, l55749_sth)
        l55757_ith = ((t6375_g))(t55756_ar)
        t55758_ar = concl(l55757_ith)
        t55759_ar = ((t2143_g))(t55758_ar)
        t55760_ar = ml_fst(t55759_ar)
        l55761_eclauses = ((t2141_g))(t55760_ar)
        t55762_ar = (((t339_g))(l55722_prove_eclause))(l55761_eclauses)
        t55763_ar = t476_g(t6508_g, t55762_ar)
        l55764_th1 = (((t6613_g))(l55757_ith))(t55763_ar)
        t55765_ar = concl(l55749_sth)
        t55766_ar = rand(t55765_ar)
        t55767_ar = t842_g(l55748_xpreds, l55737_preds)
        l55768_ctm = vsubst(t55767_ar, t55766_ar)
        t55769_ar = (((t6263_g))(t5839_g))(l55768_ctm)
        t55770_ar = concl(t55769_ar)
        l55771_tm = rand(t55770_ar)
        t55772_ar = concl(l55764_th1)
        t55773_ar = t5882_g(t55772_ar, l55771_tm)
    return EQ_MP(t55773_ar, l55764_th1)
end
end
# source ind_types.ml:1363:1472282
const t55774_evalres = let
    t55775_ar = ml_deref(t14241_g)
    t55776_ar = ml_append_list(PCons(("list", (2, t54847_g, t54848_g)), PCons(("option", (2, t54840_g, t54841_g)), PCons(("sum", (2, t54604_g, t54605_g)), NIL))), t55775_ar)
    t55777_d = ml_assign!(t14241_g, t55776_ar)
    nothing
end
# source ind_types.ml:1381:1473343
const t55778_g = let
    ml_ref(t2471_g)
end
# source ind_types.ml:1382:1473383
const t55779_g = let
    ml_ref(t2471_g)
end
# source ind_types.ml:1383:1473431
const t55780_g = let
    t55781_ar = t5809_g("(T <=> F) <=> F")
    l55782_th = ((t14044_g))(t55781_ar)
    ml_ref(PCons(("bool", (t55783_a) -> begin
    @nospecialize t55783_a
    return l55782_th
end), NIL))
end
# source ind_types.ml:1385:1473523
const t55784_g = let
    ml_ref(NIL)
end
# source ind_types.ml:1387:1473557
function t55785_g(t55786_a)
    @nospecialize t55786_a
    l55787_tyname = getfield((t55786_a), 1)
    l55788_rth = getfield((getfield((t55786_a), 2)), 3)
    t55789_tryr = nothing
    try
        t55791_c = ((t55646_g))(l55788_rth)
        t55789_tryr = PCons(t55791_c, NIL)
    catch t55792_exn
        if !(t55792_exn isa MLException); rethrow(); end
        t55790_tryd = false
        if !t55790_tryd
            if ((t55792_exn) isa HolError)
                t55789_tryr = NIL
                t55790_tryd = true
            end
        end
        if !t55790_tryd; rethrow(); end
    end
    l55793_ths = t55789_tryr
    t55794_tryr = nothing
    try
        t55794_tryr = ((t55648_g))(l55788_rth)
    catch t55796_exn
        if !(t55796_exn isa MLException); rethrow(); end
        t55795_tryd = false
        if !t55795_tryd
            if ((t55796_exn) isa HolError)
                t55794_tryr = NIL
                t55795_tryd = true
            end
        end
        if !t55795_tryd; rethrow(); end
    end
    l55797_cnvs = t55794_tryr
    t55798_ifr = nothing
    if (ml_neq(l55797_cnvs, NIL))
        t55798_ifr = NIL
    else
        t55799_tryr = nothing
        try
            t55801_c = ((t55647_g))(l55788_rth)
            t55799_tryr = PCons(t55801_c, NIL)
        catch t55802_exn
            if !(t55802_exn isa MLException); rethrow(); end
            t55800_tryd = false
            if !t55800_tryd
                if ((t55802_exn) isa HolError)
                    t55799_tryr = NIL
                    t55800_tryd = true
                end
            end
            if !t55800_tryd; rethrow(); end
        end
        t55798_ifr = t55799_tryr
    end
    l55803_dths = t55798_ifr
    t55804_ifr = nothing
    if (ml_eq(l55803_dths, NIL))
        t55804_ifr = nothing
    else
        t55805_c = t325_g(l55803_dths)
        t55804_ifr = Some(t55805_c)
    end
    t55806_ar = t55804_ifr
    l55807_saved = ml_ref(t55806_ar)
    l55815_dth = (t55808_a) -> begin
    @nospecialize t55808_a
        t55809_scrut = ml_deref(l55807_saved)
        t55810_m = nothing
        t55811_md = false
        if !t55811_md
            l55812_th = nothing
            if ((t55809_scrut) isa Some)
                l55812_th = getfield((t55809_scrut), :value)
                t55810_m = l55812_th
                t55811_md = true
            end
        end
        if !t55811_md
            if ((t55809_scrut) === nothing)
                l55813_th = ((t55647_g))(l55788_rth)
                t55814_disc = ml_assign!(l55807_saved, Some(l55813_th))
                t55810_m = l55813_th
                t55811_md = true
            end
        end
        if !t55811_md
            throw(Match_failure("ind_types.ml", 1394, 14))
        end
    return t55810_m
end
    t55816_ar = ml_append_list(l55803_dths, l55793_ths)
    t55817_ar = ((t10394_g))(false)
    l55818_canon_thl = t450_g(t55817_ar, t55816_ar, NIL)
    l55822_add_convs = (((t450_g))((t55819_a) -> begin
    @nospecialize t55819_a
        l55820_tm = getfield((t55819_a), 1)
        l55821_cnv = getfield((t55819_a), 2)
    return (((t10366_g))(l55820_tm))(l55821_cnv)
end))(l55797_cnvs)
    t55823_bl = ml_neq(l55797_cnvs, NIL)
    t55824_br = true
    if !(t55823_bl)
        t55824_br = ml_neq(l55803_dths, NIL)
    end
    t55825_ifr = nothing
    if (t55824_br)
        t55826_c = ml_deref(t55780_g)
        t55827_ar = PCons((l55787_tyname, l55815_dth), t55826_c)
        t55825_ifr = ml_assign!(t55780_g, t55827_ar)
    end
    t55828_disc = t55825_ifr
    t55829_ar = ml_deref(t55784_g)
    t55831_ar = (((t339_g))((t55830_a) -> begin
    @nospecialize t55830_a
    return (l55787_tyname, t55830_a)
end))(l55793_ths)
    t55832_ar = ml_append_list(t55831_ar, t55829_ar)
    t55833_disc = ml_assign!(t55784_g, t55832_ar)
    t55834_ar = ml_deref(t55779_g)
    t55835_ar = ((l55822_add_convs))(t55834_ar)
    t55836_disc = ml_assign!(t55779_g, t55835_ar)
    t55837_ar = ml_deref(t55778_g)
    t55838_ar = ((l55822_add_convs))(t55837_ar)
    t55839_ar = ((t10286_g))(true)
    t55840_ar = t450_g(t55839_ar, l55818_canon_thl, t55838_ar)
    return ml_assign!(t55778_g, t55840_ar)
end
# source ind_types.ml:1407:1474598
const t55841_evalres = let
    t55842_ar = ml_deref(t14241_g)
    t55843_d = t878_g(t55785_g, t55842_ar)
    nothing
end
# source ind_types.ml:1413:1474893
function t55844_g(t55845_a)
    @nospecialize t55845_a
    t55846_ar = ml_deref(t55780_g)
    return ((((t816_g))(t55845_a))(t55846_ar))(nothing)
end
# source ind_types.ml:1415:1474952
function t55847_g(t55848_a)
    @nospecialize t55848_a
    t55849_ar = ml_deref(t55784_g)
    return t816_g(t55848_a, t55849_ar)
end
# source ind_types.ml:1421:1475247
function t55850_g(t55851_a)
    @nospecialize t55851_a
    t55852_tryr = nothing
    try
        t55854_ar = ml_deref(t55779_g)
        t55852_tryr = t10454_g(t55854_ar, t55851_a)
    catch t55855_exn
        if !(t55855_exn isa MLException); rethrow(); end
        t55853_tryd = false
        if !t55853_tryd
            if ((t55855_exn) isa HolError)
                t55852_tryr = ml_failwith("CONSTRUCTORS_DISTINCT_CONV")
                t55853_tryd = true
            end
        end
        if !t55853_tryd; rethrow(); end
    end
    return t55852_tryr
end
# source ind_types.ml:1425:1475410
function t55856_g(t55857_a)
    @nospecialize t55857_a
    t55858_ifr = nothing
    if (ml_eq(t55857_a, "num"))
        t55858_ifr = t43200_g
    else
        t55859_ar = ml_deref(t14241_g)
        t55860_lv = t816_g(t55857_a, t55859_ar)
        l55861_ith = getfield((t55860_lv), 2)
        t55858_ifr = ((t55649_g))(l55861_ith)
    end
    return t55858_ifr
end
# source ind_types.ml:1429:1475536
const t55862_g = let
    t55863_c = t55844_g("option")
    t55864_ar = PCons(t55863_c, NIL)
    t55865_tp = t11320_g(t55864_ar)
    t55866_tp = t5809_g("!a:A. ~(SOME a = NONE)")
    t55867_ar = (t55866_tp, t55865_tp)
    t9927_g(t55867_ar)
end
# source ind_types.ml:1433:1475633
const t55868_g = let
    t55869_c = t55847_g("option")
    t55870_ar = PCons(t55869_c, NIL)
    t55871_tp = t11320_g(t55870_ar)
    t55872_tp = t5809_g("!a b:A. SOME a = SOME b <=> a = b")
    t55873_ar = (t55872_tp, t55871_tp)
    t9927_g(t55873_ar)
end
# source ind_types.ml:1441:1475976
const t55874_g = let
    t55875_ar = t5809_g("ISO (f:A->B) (g:B->A) <=> (!x. f(g x) = x) /\\ (!y. g(f y) = y)")
    ((t41122_g))(t55875_ar)
end
# source ind_types.ml:1444:1476071
const t55876_g = let
    t55877_tp = t11320_g(PCons(t55874_g, NIL))
    t55878_tp = t5809_g("ISO (\\x:A. x) (\\x. x)")
    t55879_ar = (t55878_tp, t55877_tp)
    t9927_g(t55879_ar)
end
# source ind_types.ml:1448:1476142
const t55880_g = let
    t55881_ar = t17435_g(NIL)
    t55882_ar = t11320_g(PCons(t55874_g, PCons(t13527_g, NIL)))
    t55883_tp = (((t8548_g))(t55882_ar))(t55881_ar)
    t55884_tp = t5809_g("ISO (f:A->A') f' /\\ ISO (g:B->B') g'\n   ==> ISO (\\h a'. g(h(f' a'))) (\\h a. g'(h(f a)))")
    t55885_ar = (t55884_tp, t55883_tp)
    t9927_g(t55885_ar)
end
# source ind_types.ml:1453:1476307
const t55886_g = let
    t55887_ar = t17435_g(NIL)
    t55888_ar = t11320_g(PCons(t55874_g, PCons(t13527_g, NIL)))
    t55889_tp = (((t8548_g))(t55888_ar))(t55887_ar)
    t55890_tp = t5809_g("ISO f g\n   ==> (!P. (!x. P x) <=> (!x. P(g x))) /\\\n       (!P. (?x. P x) <=> (?x. P(g x))) /\\\n       (!(a:A) (b:B). (a = g b) <=> (f a = b))")
    t55891_ar = (t55890_tp, t55889_tp)
    t9927_g(t55891_ar)
end
# source ind_types.ml:1464:1476768
const t55892_g = let
    l55907_TRIV_IMP_CONV = (t55893_a) -> begin
    @nospecialize t55893_a
        t55894_lv = ((t2146_g))(t55893_a)
        l55895_avs = getfield((t55894_lv), 1)
        l55896_bod = getfield((t55894_lv), 2)
        t55897_ifr = nothing
        if (is_eq(l55896_bod))
            t55898_ar = rand(l55896_bod)
            t55897_ifr = REFL(t55898_ar)
        else
            t55899_lv = ((t2143_g))(l55896_bod)
            l55900_ant = getfield((t55899_lv), 1)
            l55901_con = getfield((t55899_lv), 2)
            t55902_ar = ((t5818_g))(l55901_con)
            t55903_ar = ASSUME(l55900_ant)
            t55904_ar = ((t6609_g))(t55903_ar)
            l55905_ith = t6340_g(t55904_ar, t55902_ar)
            t55897_ifr = (((t6650_g))(l55900_ant))(l55905_ith)
        end
        l55906_bth = t55897_ifr
    return (((t6920_g))(l55895_avs))(l55906_bth)
end
    l55918_TRIV_ANTE_RULE = (t55908_a) -> begin
    @nospecialize t55908_a
        l55909_tm = concl(t55908_a)
        t55910_ifr = nothing
        if (((t2142_g))(l55909_tm))
            t55911_ar = concl(t55908_a)
            t55912_lv = ((t2143_g))(t55911_ar)
            l55913_ant = getfield((t55912_lv), 1)
            l55914_con = getfield((t55912_lv), 2)
            l55915_cjs = ((t2141_g))(l55913_ant)
            l55916_cths = (((t339_g))(l55907_TRIV_IMP_CONV))(l55915_cjs)
            t55917_ar = t476_g(t6508_g, l55916_cths)
            t55910_ifr = (((t6613_g))(t55908_a))(t55917_ar)
        else
            t55910_ifr = t55908_a
        end
    return t55910_ifr
end
    l55919_ISO_EXPAND_CONV = t11256_g(PCons(t55874_g, NIL))
    t55920_cell = MLRef(nothing)
    t55920_cell[] = (t55921_a) -> begin
    @nospecialize t55921_a
        return (t55922_a) -> begin
    @nospecialize t55922_a
            t55923_ar = (((t301_g))(t325_g))(ml_snd)
            t55924_ar = (((t301_g))(t55923_ar))(dest_type)
            t55925_ar = (((t301_g))(t55924_ar))(type_of)
            t55926_ar = (((t301_g))(t55925_ar))(t5817_g)
            t55927_ar = (((t301_g))(t55926_ar))(concl)
            l55928_itys = (((t339_g))(t55927_ar))(t55921_a)
            t55929_tryr = nothing
            try
                t55931_ar = t842_g(l55928_itys, t55921_a)
                t55929_tryr = t816_g(t55922_a, t55931_ar)
            catch t55932_exn
                if !(t55932_exn isa MLException); rethrow(); end
                t55930_tryd = false
                if !t55930_tryd
                    if ((t55932_exn) isa HolError)
                        t55933_ar = (((t289_g))(t1779_g))(t55922_a)
                        t55934_ar = t620_g(t55933_ar, l55928_itys)
                        t55935_ifr = nothing
                        if (ml_not(t55934_ar))
                            t55935_ifr = INST_TYPE(PCons((t55922_a, aty), NIL), t55876_g)
                        else
                            t55936_lv = dest_type(t55922_a)
                            l55937_tycon = getfield((t55936_lv), 1)
                            l55938_isotys = getfield((t55936_lv), 2)
                            t55939_ifr = nothing
                            if (ml_eq(l55937_tycon, "fun"))
                                t55940_ar = ((t55920_cell[]))(t55921_a)
                                t55941_ar = (((t339_g))(t55940_ar))(l55938_isotys)
                                t55942_ar = t476_g(t6508_g, t55941_ar)
                                t55939_ifr = (((t8160_g))(t55880_g))(t55942_ar)
                            else
                                t55943_ar = ml_string_concat(l55937_tycon, "\"")
                                t55944_ar = ml_string_concat("lift_type_bijections: Unexpected type operator \"", t55943_ar)
                                t55939_ifr = ml_failwith(t55944_ar)
                            end
                            t55935_ifr = t55939_ifr
                        end
                        t55929_tryr = t55935_ifr
                        t55930_tryd = true
                    end
                end
                if !t55930_tryd; rethrow(); end
            end
    return t55929_tryr
end
end
    t55945_ar = ((t8710_g))(t8859_g)
    t55946_ar = t9360_g(t13548_g)
    t55947_ar = t9477_g(t8981_g)
    t55948_c = ((t6377_g))(t13483_g)
    t55949_ar = PCons(t55948_c, NIL)
    t55950_ar = (((t301_g))(t5990_g))(t5977_g)
    t55951_ar = t11311_g(t55950_ar, t55949_ar)
    t55952_ar = (((t8548_g))(t55951_ar))(t9020_g)
    t55953_ar = (((t8548_g))(t55952_ar))(t55947_ar)
    t55954_ar = (((t8548_g))(t55953_ar))(t55946_ar)
    t55955_tp = (((t8548_g))(t55954_ar))(t55945_ar)
    t55956_tp = t5809_g("(?) P ==> (c = (@)P) ==> P c")
    t55957_ar = (t55956_tp, t55955_tp)
    l55958_pth = t9927_g(t55957_ar)
    l55959_USE_PTH = t8160_g(l55958_pth)
    t55960_cell = MLRef(nothing)
    t55960_cell[] = (t55961_a) -> begin
    @nospecialize t55961_a
        return (t55962_a) -> begin
    @nospecialize t55962_a
            t55963_ar = concl(t55962_a)
            t55964_ar = ((t2147_g))(t55963_ar)
            t55965_ifr = nothing
            if (ml_not(t55964_ar))
                t55965_ifr = (NIL, t55962_a)
            else
                l55966_th1 = ((l55959_USE_PTH))(t55962_a)
                t55967_ar = concl(l55966_th1)
                t55968_ar = rand(t55967_ar)
                l55969_v1 = rand(t55968_ar)
                t55970_tp = type_of(l55969_v1)
                t55971_ar = (t55961_a, t55970_tp)
                l55972_gv = t1683_g(t55971_ar)
                t55973_ar = INST(PCons((l55972_gv, l55969_v1), NIL), l55966_th1)
                t55974_ar = t6678_g(t55973_ar)
                l55975_th2 = t6333_g(t5839_g, t55974_ar)
                t55976_ar = ml_iadd(t55961_a, 1)
                t55977_lv = (((t55960_cell[]))(t55976_ar))(l55975_th2)
                l55978_vs = getfield((t55977_lv), 1)
                l55979_th3 = getfield((t55977_lv), 2)
                t55965_ifr = (PCons(l55972_gv, l55978_vs), l55979_th3)
            end
    return t55965_ifr
end
end
    l55985_DE_EXISTENTIALIZE_RULE = (t55980_a) -> begin
    @nospecialize t55980_a
        t55981_c = hyp(t55980_a)
        t55982_c = concl(t55980_a)
        t55983_ar = PCons(t55982_c, t55981_c)
        t55984_ar = ((t1690_g))(t55983_ar)
    return (((t55960_cell[]))(t55984_ar))(t55980_a)
end
    t55986_ar = (((t301_g))(type_of))(rand)
    t55987_ar = (((t301_g))(t55986_ar))(t5817_g)
    t55988_ar = (((t301_g))(t55987_ar))(ml_snd)
    l55989_grab_type = (((t301_g))(t55988_ar))(t2146_g)
    l56020_clause_corresponds = (t55990_a) -> begin
    @nospecialize t55990_a
        t55991_ar = ((t5818_g))(t55990_a)
        t55992_lv = dest_comb(t55991_ar)
        l55993_f0 = getfield((t55992_lv), 1)
        l55994_ctm0 = getfield((t55992_lv), 2)
        t55995_ar = ((t1829_g))(l55994_ctm0)
        t55996_ar = ml_fst(t55995_ar)
        t55997_ar = dest_const(t55996_ar)
        l55998_c0 = ml_fst(t55997_ar)
        t55999_ar = type_of(l55993_f0)
        t56000_lv = t1772_g(t55999_ar)
        l56001_dty0 = getfield((t56000_lv), 1)
        l56002_rty0 = getfield((t56000_lv), 2)
    return (t56003_a) -> begin
    @nospecialize t56003_a
            t56004_ar = ((t5818_g))(t56003_a)
            t56005_lv = dest_comb(t56004_ar)
            l56006_f1 = getfield((t56005_lv), 1)
            l56007_ctm1 = getfield((t56005_lv), 2)
            t56008_ar = ((t1829_g))(l56007_ctm1)
            t56009_ar = ml_fst(t56008_ar)
            t56010_ar = dest_const(t56009_ar)
            l56011_c1 = ml_fst(t56010_ar)
            t56012_ar = type_of(l56006_f1)
            t56013_lv = t1772_g(t56012_ar)
            l56014_dty1 = getfield((t56013_lv), 1)
            l56015_rty1 = getfield((t56013_lv), 2)
            t56016_bl = ml_eq(l55998_c0, l56011_c1)
            t56017_br = false
            if t56016_bl
                t56018_bl = ml_eq(l56001_dty0, l56015_rty1)
                t56019_br = false
                if t56018_bl
                    t56019_br = ml_eq(l56002_rty0, l56014_dty1)
                end
                t56017_br = t56019_br
            end
    return t56017_br
end
end
    l56331_prove_inductive_types_isomorphic = (t56021_a) -> begin
    @nospecialize t56021_a
        return (t56022_a) -> begin
    @nospecialize t56022_a
            return (t56023_a) -> begin
    @nospecialize t56023_a
                l56024_ith0 = getfield((t56023_a), 1)
                l56025_rth0 = getfield((t56023_a), 2)
                return (t56026_a) -> begin
    @nospecialize t56026_a
                    l56027_ith1 = getfield((t56026_a), 1)
                    l56028_rth1 = getfield((t56026_a), 2)
                    l56029_sth0 = ((t6839_g))(l56025_rth0)
                    t56030_ar = concl(l56028_rth1)
                    t56031_ar = ((t2146_g))(t56030_ar)
                    l56032_avs = ml_fst(t56031_ar)
                    t56033_tp = t6823_g(l56032_avs, l56028_rth1)
                    t56034_lv = (l56032_avs, t56033_tp)
                    l56035_fvs1 = getfield((t56034_lv), 1)
                    l56036_sth1 = getfield((t56034_lv), 2)
                    l56037_t_tm = concl(t6480_g)
                    t56038_ar = concl(l56029_sth0)
                    t56039_lv = ((t2149_g))(t56038_ar)
                    l56040_pevs0 = getfield((t56039_lv), 1)
                    l56041_pbod0 = getfield((t56039_lv), 2)
                    t56042_ar = concl(l56036_sth1)
                    t56043_lv = ((t2149_g))(t56042_ar)
                    l56044_pevs1 = getfield((t56043_lv), 1)
                    l56045_pbod1 = getfield((t56043_lv), 2)
                    t56046_ar = ((t2141_g))(l56041_pbod0)
                    t56047_lv = t724_g(t56022_a, t56046_ar)
                    l56048_pcjs0 = getfield((t56047_lv), 1)
                    l56049_qcjs0 = getfield((t56047_lv), 2)
                    t56050_ar = ((t2141_g))(l56045_pbod1)
                    t56051_ar = t724_g(t56021_a, t56050_ar)
                    t56052_ar = ml_snd(t56051_ar)
                    t56053_lv = t724_g(t56022_a, t56052_ar)
                    l56054_pcjs1 = getfield((t56053_lv), 1)
                    l56055_qcjs1 = getfield((t56053_lv), 2)
                    t56056_ar = (((t339_g))(l55989_grab_type))(l56048_pcjs0)
                    t56057_ar = (((t339_g))(l55989_grab_type))(l56054_pcjs1)
                    t56058_ar = t842_g(t56057_ar, t56056_ar)
                    l56059_tyal0 = t918_g(t56058_ar)
                    l56063_tyal1 = (((t339_g))((t56060_a) -> begin
    @nospecialize t56060_a
                        l56061_a = getfield((t56060_a), 1)
                        l56062_b = getfield((t56060_a), 2)
    return (l56062_b, l56061_a)
end))(l56059_tyal0)
                    l56070_tyins0 = (((t339_g))((t56064_a) -> begin
    @nospecialize t56064_a
                        t56065_ar = type_of(t56064_a)
                        t56066_lv = t1772_g(t56065_ar)
                        l56067_domty = getfield((t56066_lv), 1)
                        l56068_ranty = getfield((t56066_lv), 2)
                        t56069_tp = t1791_g(l56059_tyal0, l56067_domty)
    return (t56069_tp, l56068_ranty)
end))(l56040_pevs0)
                    l56077_tyins1 = (((t339_g))((t56071_a) -> begin
    @nospecialize t56071_a
                        t56072_ar = type_of(t56071_a)
                        t56073_lv = t1772_g(t56072_ar)
                        l56074_domty = getfield((t56073_lv), 1)
                        l56075_ranty = getfield((t56073_lv), 2)
                        t56076_tp = t1791_g(l56063_tyal1, l56074_domty)
    return (t56076_tp, l56075_ranty)
end))(l56044_pevs1)
                    l56078_tth0 = INST_TYPE(l56070_tyins0, l56029_sth0)
                    l56079_tth1 = INST_TYPE(l56077_tyins1, l56036_sth1)
                    t56080_ar = concl(l56078_tth0)
                    t56081_lv = ((t2149_g))(t56080_ar)
                    l56082_evs0 = getfield((t56081_lv), 1)
                    l56083_bod0 = getfield((t56081_lv), 2)
                    t56084_ar = concl(l56079_tth1)
                    t56085_lv = ((t2149_g))(t56084_ar)
                    l56086_evs1 = getfield((t56085_lv), 1)
                    l56087_bod1 = getfield((t56085_lv), 2)
                    t56088_ar = ((t2141_g))(l56083_bod0)
                    t56089_ar = (((t301_g))(ml_snd))(t2146_g)
                    t56090_ar = (((t339_g))(t56089_ar))(t56088_ar)
                    t56091_lv = t724_g(t56022_a, t56090_ar)
                    l56092_lcjs0 = getfield((t56091_lv), 1)
                    l56093_rcjs0 = getfield((t56091_lv), 2)
                    t56094_ar = ((t2141_g))(l56087_bod1)
                    t56095_ar = t724_g(t56021_a, t56094_ar)
                    t56096_ar = ml_snd(t56095_ar)
                    t56097_ar = (((t301_g))(ml_snd))(t2146_g)
                    t56098_ar = (((t339_g))(t56097_ar))(t56096_ar)
                    t56099_lv = t724_g(t56022_a, t56098_ar)
                    l56100_lcjs1 = getfield((t56099_lv), 1)
                    l56101_rcjsx = getfield((t56099_lv), 2)
                    l56104_rcjs1 = (((t339_g))((t56102_a) -> begin
    @nospecialize t56102_a
                        t56103_ar = ((l56020_clause_corresponds))(t56102_a)
    return t684_g(t56103_ar, l56101_rcjsx)
end))(l56093_rcjs0)
                    l56176_proc_clause = (t56105_a) -> begin
    @nospecialize t56105_a
                        return (t56106_a) -> begin
    @nospecialize t56106_a
                            t56107_lv = dest_eq(t56105_a)
                            l56108_l0 = getfield((t56107_lv), 1)
                            l56109_r0 = getfield((t56107_lv), 2)
                            t56110_lv = dest_eq(t56106_a)
                            l56111_l1 = getfield((t56110_lv), 1)
                            l56112_r1 = getfield((t56110_lv), 2)
                            t56113_lv = ((t1829_g))(l56109_r0)
                            l56114_vc0 = getfield((t56113_lv), 1)
                            l56115_wargs0 = getfield((t56113_lv), 2)
                            t56116_ar = rand(l56108_l0)
                            t56117_lv = ((t1829_g))(t56116_ar)
                            l56118_con0 = getfield((t56117_lv), 1)
                            l56119_vargs0 = getfield((t56117_lv), 2)
                            t56120_ar = (((t339_g))(type_of))(l56115_wargs0)
                            l56121_gargs0 = t1742_g(PCons(t56105_a, NIL), t56120_ar)
                            l56128_nestf0 = (((t339_g))((t56122_a) -> begin
    @nospecialize t56122_a
                                t56127_ar = ((t684_g))((t56123_a) -> begin
    @nospecialize t56123_a
                                    t56124_bl = is_comb(t56123_a)
                                    t56125_br = false
                                    if t56124_bl
                                        t56126_ar = rand(t56123_a)
                                        t56125_br = ml_eq(t56126_ar, t56122_a)
                                    end
    return t56125_br
end)
    return t416_g(t56127_ar, l56115_wargs0)
end))(l56119_vargs0)
                            l56136_targs0 = t384_g((t56129_a) -> begin
    @nospecialize t56129_a
                                return (t56130_a) -> begin
    @nospecialize t56130_a
                                    t56131_ifr = nothing
                                    if (t56130_a)
                                        t56131_ifr = t684_g((t56132_a) -> begin
    @nospecialize t56132_a
                                            t56133_bl = is_comb(t56132_a)
                                            t56134_br = false
                                            if t56133_bl
                                                t56135_ar = rand(t56132_a)
                                                t56134_br = ml_eq(t56135_ar, t56129_a)
                                            end
    return t56134_br
end, l56115_wargs0)
                                    else
                                        t56131_ifr = t56129_a
                                    end
    return t56131_ifr
end
end, l56119_vargs0, l56128_nestf0)
                            l56137_gvlist0 = t842_g(l56115_wargs0, l56121_gargs0)
                            l56139_xargs = (((t339_g))((t56138_a) -> begin
    @nospecialize t56138_a
    return t816_g(t56138_a, l56137_gvlist0)
end))(l56136_targs0)
                            t56140_ar = rand(l56111_l1)
                            t56141_ar = ((t1829_g))(t56140_ar)
                            t56142_tp = ml_fst(t56141_ar)
                            t56143_ar = (t56142_tp, l56139_xargs)
                            t56144_tp = t1818_g(t56143_ar)
                            t56145_ar = (l56121_gargs0, t56144_tp)
                            t56146_tp = t1824_g(t56145_ar)
                            l56147_inst0 = (t56146_tp, l56114_vc0)
                            t56148_lv = ((t1829_g))(l56112_r1)
                            l56149_vc1 = getfield((t56148_lv), 1)
                            l56150_wargs1 = getfield((t56148_lv), 2)
                            t56151_ar = rand(l56111_l1)
                            t56152_lv = ((t1829_g))(t56151_ar)
                            l56153_con1 = getfield((t56152_lv), 1)
                            l56154_vargs1 = getfield((t56152_lv), 2)
                            t56155_ar = (((t339_g))(type_of))(l56150_wargs1)
                            l56156_gargs1 = t1742_g(PCons(t56106_a, NIL), t56155_ar)
                            l56164_targs1 = t384_g((t56157_a) -> begin
    @nospecialize t56157_a
                                return (t56158_a) -> begin
    @nospecialize t56158_a
                                    t56159_ifr = nothing
                                    if (t56158_a)
                                        t56159_ifr = t684_g((t56160_a) -> begin
    @nospecialize t56160_a
                                            t56161_bl = is_comb(t56160_a)
                                            t56162_br = false
                                            if t56161_bl
                                                t56163_ar = rand(t56160_a)
                                                t56162_br = ml_eq(t56163_ar, t56157_a)
                                            end
    return t56162_br
end, l56150_wargs1)
                                    else
                                        t56159_ifr = t56157_a
                                    end
    return t56159_ifr
end
end, l56154_vargs1, l56128_nestf0)
                            l56165_gvlist1 = t842_g(l56150_wargs1, l56156_gargs1)
                            l56167_xargs = (((t339_g))((t56166_a) -> begin
    @nospecialize t56166_a
    return t816_g(t56166_a, l56165_gvlist1)
end))(l56164_targs1)
                            t56168_ar = rand(l56108_l0)
                            t56169_ar = ((t1829_g))(t56168_ar)
                            t56170_tp = ml_fst(t56169_ar)
                            t56171_ar = (t56170_tp, l56167_xargs)
                            t56172_tp = t1818_g(t56171_ar)
                            t56173_ar = (l56156_gargs1, t56172_tp)
                            t56174_tp = t1824_g(t56173_ar)
                            l56175_inst1 = (t56174_tp, l56149_vc1)
    return (l56147_inst0, l56175_inst1)
end
end
                    t56177_ar = ml_append_list(l56100_lcjs1, l56104_rcjs1)
                    t56178_ar = ml_append_list(l56092_lcjs0, l56093_rcjs0)
                    t56179_ar = t384_g(l56176_proc_clause, t56178_ar, t56177_ar)
                    t56180_lv = t855_g(t56179_ar)
                    l56181_insts0 = getfield((t56180_lv), 1)
                    l56182_insts1 = getfield((t56180_lv), 2)
                    t56183_ar = ((ml_curried(inst, 2)))(l56077_tyins1)
                    l56184_fvs = (((t339_g))(t56183_ar))(l56035_fvs1)
                    t56185_ar = (((t339_g))(ml_snd))(l56182_insts1)
                    t56186_ar = t796_g(l56184_fvs, t56185_ar)
                    t56193_ar = (((t339_g))((t56187_a) -> begin
    @nospecialize t56187_a
                        t56188_tp = type_of(t56187_a)
                        t56189_ar = ("v", t56188_tp)
                        t56190_tp = mk_var(t56189_ar)
                        t56191_ar = (t56190_tp, l56037_t_tm)
                        t56192_tp = ((t13547_g))(t56191_ar)
    return (t56192_tp, t56187_a)
end))(t56186_ar)
                    l56194_insts1 = ml_append_list(l56182_insts1, t56193_ar)
                    t56195_ar = INST(l56181_insts0, l56078_tth0)
                    l56196_uth0 = ((t6375_g))(t56195_ar)
                    t56197_ar = INST(l56194_insts1, l56079_tth1)
                    l56198_uth1 = ((t6375_g))(t56197_ar)
                    t56199_lv = ((l55985_DE_EXISTENTIALIZE_RULE))(l56196_uth0)
                    l56200_efvs0 = getfield((t56199_lv), 1)
                    l56201_sth0 = getfield((t56199_lv), 2)
                    t56202_lv = ((l55985_DE_EXISTENTIALIZE_RULE))(l56198_uth1)
                    l56203_efvs1 = getfield((t56202_lv), 1)
                    l56204_sth1 = getfield((t56202_lv), 2)
                    l56216_efvs2 = (((t339_g))((t56205_a) -> begin
    @nospecialize t56205_a
    return t684_g((t56206_a) -> begin
    @nospecialize t56206_a
                            t56207_ar = type_of(t56206_a)
                            t56208_ar = dest_type(t56207_ar)
                            t56209_ar = ml_snd(t56208_ar)
                            t56210_ar = t325_g(t56209_ar)
                            t56211_ar = type_of(t56205_a)
                            t56212_ar = dest_type(t56211_ar)
                            t56213_ar = ml_snd(t56212_ar)
                            t56214_ar = t332_g(t56213_ar)
                            t56215_ar = t325_g(t56214_ar)
    return ml_eq(t56215_ar, t56210_ar)
end, l56203_efvs1)
end))(l56200_efvs0)
                    l56222_isofn = (t56217_a) -> begin
    @nospecialize t56217_a
                        t56218_ar = concl(t56217_a)
                        t56219_ar = ((t2146_g))(t56218_ar)
                        t56220_ar = ml_snd(t56219_ar)
                        t56221_ar = ((t5817_g))(t56220_ar)
    return t441_g(rator, t56221_ar)
end
                    t56223_ar = ((t6609_g))(l56204_sth1)
                    t56226_ar = t640_g((t56224_a) -> begin
    @nospecialize t56224_a
                        t56225_ar = ((l56222_isofn))(t56224_a)
    return t764_g(t56225_ar, l56216_efvs2)
end, t56223_ar)
                    l56227_sth1 = t476_g(t6508_g, t56226_ar)
                    l56230_isotms = t384_g((t56228_a) -> begin
    @nospecialize t56228_a
                        return (t56229_a) -> begin
    @nospecialize t56229_a
    return t2006_g("ISO", PCons(t56228_a, PCons(t56229_a, NIL)))
end
end, l56200_efvs0, l56216_efvs2)
                    l56231_ctm = ((t6506_g))(l56230_isotms)
                    l56232_cth1 = ((l55919_ISO_EXPAND_CONV))(l56231_ctm)
                    t56233_ar = concl(l56232_cth1)
                    l56234_ctm1 = rand(t56233_ar)
                    l56235_cjs = ((t2141_g))(l56234_ctm1)
                    t56236_ar = ((t632_g))(l56235_cjs)
                    t56237_ar = ml_isub(t56236_ar, 1)
                    t56238_ar = t584_g(0, t56237_ar)
                    l56241_eee = (((t339_g))((t56239_a) -> begin
    @nospecialize t56239_a
                        t56240_ar = ml_imod(t56239_a, 2)
    return ml_eq(t56240_ar, 0)
end))(t56238_ar)
                    t56242_ar = t842_g(l56241_eee, l56235_cjs)
                    t56243_lv = t653_g(ml_fst, t56242_ar)
                    l56244_cjs1 = getfield((t56243_lv), 1)
                    l56245_cjs2 = getfield((t56243_lv), 2)
                    t56246_ar = (((t339_g))(ml_snd))(l56245_cjs2)
                    t56247_tp = ((t6506_g))(t56246_ar)
                    t56248_ar = (((t339_g))(ml_snd))(l56244_cjs1)
                    t56249_tp = ((t6506_g))(t56248_ar)
                    t56250_ar = (t56249_tp, t56247_tp)
                    l56251_ctm2 = ((t6505_g))(t56250_ar)
                    t56252_ar = concl(l56227_sth1)
                    t56253_c = ASSUME(t56252_ar)
                    t56254_c = PCons(t56253_c, NIL)
                    t56255_ar = concl(l56201_sth0)
                    t56256_c = ASSUME(t56255_ar)
                    t56257_ar = PCons(t56256_c, t56254_c)
                    l56258_RULE = t11270_g(t56257_ar)
                    l56263_DETRIV_RULE = (t56259_a) -> begin
    @nospecialize t56259_a
                        t56260_ar = ((l56258_RULE))(t56259_a)
                        t56261_ar = t6468_g(l56227_sth1, t56260_ar)
                        t56262_ar = t6468_g(l56201_sth0, t56261_ar)
    return ((l55918_TRIV_ANTE_RULE))(t56262_ar)
end
                    l56264_itha = ((t6839_g))(l56024_ith0)
                    t56265_ar = concl(l56264_itha)
                    t56266_ar = rand(t56265_ar)
                    l56267_icjs = ((t2141_g))(t56266_ar)
                    t56268_ar = rand(l56251_ctm2)
                    t56269_ar = ((t2141_g))(t56268_ar)
                    l56272_cinsts = (((t339_g))((t56270_a) -> begin
    @nospecialize t56270_a
    return t695_g((t56271_a) -> begin
    @nospecialize t56271_a
    return ((((t7544_g))(NIL))(t56271_a))(t56270_a)
end, l56267_icjs)
end))(t56269_ar)
                    t56276_ar = t450_g((t56273_a) -> begin
    @nospecialize t56273_a
                        l56274_x = getfield((t56273_a), 2)
                        t56275_ar = (((t339_g))(ml_snd))(l56274_x)
    return ((t783_g))(t56275_ar)
end, l56272_cinsts, NIL)
                    t56277_ar = concl(l56024_ith0)
                    t56278_ar = ((t2146_g))(t56277_ar)
                    t56279_ar = ml_fst(t56278_ar)
                    l56280_tvs = t796_g(t56279_ar, t56276_ar)
                    l56289_ctvs = (((t339_g))((t56281_a) -> begin
    @nospecialize t56281_a
                        t56282_ar = type_of(t56281_a)
                        t56283_ar = dest_type(t56282_ar)
                        t56284_ar = ml_snd(t56283_ar)
                        t56285_tp = t325_g(t56284_ar)
                        t56286_ar = ("x", t56285_tp)
                        l56287_x = mk_var(t56286_ar)
                        t56288_tp = mk_abs((l56287_x, l56037_t_tm))
    return (t56288_tp, t56281_a)
end))(l56280_tvs)
                    t56290_ar = t450_g(t7437_g, l56272_cinsts, l56264_itha)
                    t56291_ar = INST(l56289_ctvs, t56290_ar)
                    l56292_jth0 = ((l56263_DETRIV_RULE))(t56291_ar)
                    l56293_itha = ((t6839_g))(l56027_ith1)
                    t56294_ar = concl(l56293_itha)
                    t56295_ar = rand(t56294_ar)
                    l56296_icjs = ((t2141_g))(t56295_ar)
                    t56297_ar = ((t5817_g))(l56251_ctm2)
                    t56298_ar = ((t2141_g))(t56297_ar)
                    l56301_cinsts = (((t339_g))((t56299_a) -> begin
    @nospecialize t56299_a
    return t695_g((t56300_a) -> begin
    @nospecialize t56300_a
    return ((((t7544_g))(NIL))(t56300_a))(t56299_a)
end, l56296_icjs)
end))(t56298_ar)
                    t56305_ar = t450_g((t56302_a) -> begin
    @nospecialize t56302_a
                        l56303_x = getfield((t56302_a), 2)
                        t56304_ar = (((t339_g))(ml_snd))(l56303_x)
    return ((t783_g))(t56304_ar)
end, l56301_cinsts, NIL)
                    t56306_ar = concl(l56027_ith1)
                    t56307_ar = ((t2146_g))(t56306_ar)
                    t56308_ar = ml_fst(t56307_ar)
                    l56309_tvs = t796_g(t56308_ar, t56305_ar)
                    l56318_ctvs = (((t339_g))((t56310_a) -> begin
    @nospecialize t56310_a
                        t56311_ar = type_of(t56310_a)
                        t56312_ar = dest_type(t56311_ar)
                        t56313_ar = ml_snd(t56312_ar)
                        t56314_tp = t325_g(t56313_ar)
                        t56315_ar = ("x", t56314_tp)
                        l56316_x = mk_var(t56315_ar)
                        t56317_tp = mk_abs((l56316_x, l56037_t_tm))
    return (t56317_tp, t56310_a)
end))(l56309_tvs)
                    t56319_ar = t450_g(t7437_g, l56301_cinsts, l56293_itha)
                    t56320_ar = INST(l56318_ctvs, t56319_ar)
                    l56321_jth1 = ((l56263_DETRIV_RULE))(t56320_ar)
                    t56322_ar = ((t6609_g))(l56321_jth1)
                    t56323_ar = ((t6609_g))(l56292_jth0)
                    l56324_cths4 = t384_g(t6508_g, t56323_ar, t56322_ar)
                    t56325_c = ((t6377_g))(t55874_g)
                    t56326_ar = PCons(t56325_c, NIL)
                    t56327_ar = t11273_g(t56326_ar)
                    l56328_cths5 = (((t339_g))(t56327_ar))(l56324_cths4)
                    l56329_cth6 = t476_g(t6508_g, l56328_cths5)
                    t56330_tp = (((t6508_g))(l56201_sth0))(l56227_sth1)
    return (l56329_cth6, t56330_tp)
end
end
end
end
    l56346_SCRUB_ASSUMPTION = (t56332_a) -> begin
    @nospecialize t56332_a
        l56333_hyps = hyp(t56332_a)
        l56339_eqn = t684_g((t56334_a) -> begin
    @nospecialize t56334_a
            l56335_x = ((t5818_g))(t56334_a)
    return t592_g((t56336_a) -> begin
    @nospecialize t56336_a
                t56337_ar = rand(t56336_a)
                t56338_ar = t2027_g(l56335_x, t56337_ar)
    return ml_not(t56338_ar)
end, l56333_hyps)
end, l56333_hyps)
        t56340_lv = dest_eq(l56339_eqn)
        l56341_l = getfield((t56340_lv), 1)
        l56342_r = getfield((t56340_lv), 2)
        t56343_ar = REFL(l56342_r)
        t56344_ar = (((t6650_g))(l56339_eqn))(t56332_a)
        t56345_ar = INST(PCons((l56342_r, l56341_l), NIL), t56344_ar)
    return (((t6613_g))(t56345_ar))(t56343_ar)
end
    l56355_fresh_const_name = (t56347_a) -> begin
    @nospecialize t56347_a
        return (t56348_a) -> begin
    @nospecialize t56348_a
            t56349_cell = MLRef(nothing)
            t56349_cell[] = (t56350_a) -> begin
    @nospecialize t56350_a
                t56351_bl = t764_g(t56350_a, t56347_a)
                t56352_br = true
                if !(t56351_bl)
                    t56352_br = t416_g(get_const_type, t56350_a)
                end
                t56353_ifr = nothing
                if (t56352_br)
                    t56354_ar = ml_string_concat(t56350_a, "'")
                    t56353_ifr = ((t56349_cell[]))(t56354_ar)
                else
                    t56353_ifr = t56350_a
                end
    return t56353_ifr
end
    return ((t56349_cell[]))(t56348_a)
end
end
    l56361_constructor_names = (t56356_a) -> begin
    @nospecialize t56356_a
    return t450_g((t56357_a) -> begin
    @nospecialize t56357_a
            l56358_l = getfield((t56357_a), 2)
            return (t56359_a) -> begin
    @nospecialize t56359_a
                t56360_ar = (((t339_g))(ml_fst))(l56358_l)
    return ml_append_list(t56360_ar, t56359_a)
end
end, t56356_a, NIL)
end
    l56381_define_type_basecase = (t56362_a) -> begin
    @nospecialize t56362_a
        l56363_cnames = ((l56361_constructor_names))(t56362_a)
        t56364_cell = MLRef(nothing)
        t56364_cell[] = (t56365_a) -> begin
    @nospecialize t56365_a
            return (t56366_a) -> begin
    @nospecialize t56366_a
                t56367_scrut = t56366_a
                t56368_m = nothing
                t56369_md = false
                if !t56369_md
                    if ((t56367_scrut) isa PNil)
                        t56368_m = NIL
                        t56369_md = true
                    end
                end
                if !t56369_md
                    l56371_s = nothing
                    l56370_t = nothing
                    if ((t56367_scrut) isa PCons)
                        l56371_s = getfield((t56367_scrut), :head)
                        l56370_t = getfield((t56367_scrut), :tail)
                        t56372_ar = ml_string_concat("_", l56371_s)
                        l56373_s_ = (((l56355_fresh_const_name))(t56365_a))(t56372_ar)
                        t56374_c = (((t56364_cell[]))(PCons(l56373_s_, t56365_a)))(l56370_t)
                        t56368_m = PCons((l56371_s, l56373_s_), t56374_c)
                        t56369_md = true
                    end
                end
                if !t56369_md
                    throw(Match_failure("ind_types.ml", 1692, 6))
                end
    return t56368_m
end
end
        l56375_tbl = (((t56364_cell[]))(l56363_cnames))(l56363_cnames)
        t56377_ar = (((t309_g))((t56376_a) -> begin
    @nospecialize t56376_a
    return t816_g(t56376_a, l56375_tbl)
end))(t282_g)
        t56378_ar = t339_g(t56377_ar)
        t56379_ar = (((t309_g))(t282_g))(t56378_ar)
        l56380_def_ = (((t339_g))(t56379_ar))(t56362_a)
    return ((t54610_g))(l56380_def_)
end
    t56382_ar = t11267_g(PCons(t11487_g, PCons(t13527_g, NIL)))
    l56383_SIMPLE_BETA_RULE = (((t301_g))(t6377_g))(t56382_ar)
    l56384_ISO_USAGE_RULE = t8160_g(t55886_g)
    t56385_ar = ((t10225_g))(t55874_g)
    l56386_SIMPLE_ISO_EXPAND_RULE = ((t6333_g))(t56385_ar)
    t56387_ar = ((t10394_g))(false)
    l56388_ths = t450_g(t56387_ar, PCons(t13527_g, NIL), NIL)
    t56389_ar = ((t11217_g))(nothing)
    t56390_ar = ((t10286_g))(false)
    l56391_net = t450_g(t56390_ar, l56388_ths, t56389_ar)
    t56392_ar = ((((t11232_g))(true))(t6264_g))(l56391_net)
    l56393_REWRITE_FUN_EQ_RULE = (((t301_g))(t6333_g))(t56392_ar)
    l56402_is_nested = (t56394_a) -> begin
    @nospecialize t56394_a
        return (t56395_a) -> begin
    @nospecialize t56395_a
            t56396_ar = is_vartype(t56395_a)
            t56397_bl = ml_not(t56396_ar)
            t56398_br = false
            if t56397_bl
                t56399_ar = tyvars(t56395_a)
                t56400_ar = t790_g(t56399_ar, t56394_a)
                t56401_ar = ml_eq(t56400_ar, NIL)
                t56398_br = ml_not(t56401_ar)
            end
    return t56398_br
end
end
    t56403_cell = MLRef(nothing)
    t56403_cell[] = (t56404_a) -> begin
    @nospecialize t56404_a
        return (t56405_a) -> begin
    @nospecialize t56405_a
            t56406_tryr = nothing
            try
                t56406_tryr = t829_g(t56405_a, t56404_a)
            catch t56408_exn
                if !(t56408_exn isa MLException); rethrow(); end
                t56407_tryd = false
                if !t56407_tryd
                    if ((t56408_exn) isa HolError)
                        t56409_tryr = nothing
                        try
                            t56411_lv = dest_type(t56405_a)
                            l56412_tycon = getfield((t56411_lv), 1)
                            l56413_tyargs = getfield((t56411_lv), 2)
                            t56414_ar = ((t56403_cell[]))(t56404_a)
                            t56415_tp = (((t339_g))(t56414_ar))(l56413_tyargs)
                            t56416_ar = (l56412_tycon, t56415_tp)
                            t56409_tryr = mk_type(t56416_ar)
                        catch t56417_exn
                            if !(t56417_exn isa MLException); rethrow(); end
                            t56410_tryd = false
                            if !t56410_tryd
                                if ((t56417_exn) isa HolError)
                                    t56409_tryr = t56405_a
                                    t56410_tryd = true
                                end
                            end
                            if !t56410_tryd; rethrow(); end
                        end
                        t56406_tryr = t56409_tryr
                        t56407_tryd = true
                    end
                end
                if !t56407_tryd; rethrow(); end
            end
    return t56406_tryr
end
end
    l56424_modify_item = (t56418_a) -> begin
    @nospecialize t56418_a
        return (t56419_a) -> begin
    @nospecialize t56419_a
            l56420_s = getfield((t56419_a), 1)
            l56421_l = getfield((t56419_a), 2)
            t56422_ar = ((t56403_cell[]))(t56418_a)
            t56423_tp = (((t339_g))(t56422_ar))(l56421_l)
    return (l56420_s, t56423_tp)
end
end
    l56431_modify_clause = (t56425_a) -> begin
    @nospecialize t56425_a
        return (t56426_a) -> begin
    @nospecialize t56426_a
            l56427_l = getfield((t56426_a), 1)
            l56428_lis = getfield((t56426_a), 2)
            t56429_ar = ((l56424_modify_item))(t56425_a)
            t56430_tp = (((t339_g))(t56429_ar))(l56428_lis)
    return (l56427_l, t56430_tp)
end
end
    l56446_recover_clause = (t56432_a) -> begin
    @nospecialize t56432_a
        return (t56433_a) -> begin
    @nospecialize t56433_a
            t56434_lv = ((t1829_g))(t56433_a)
            l56435_con = getfield((t56434_lv), 1)
            l56436_args = getfield((t56434_lv), 2)
            t56437_ar = dest_const(l56435_con)
            l56438_s = ml_fst(t56437_ar)
            t56439_ar = t926_g(l56438_s)
            t56440_ifr = nothing
            if (t592_g(t2800_g, t56439_ar))
                t56440_ifr = l56438_s
            else
                t56441_ar = type_of(t56433_a)
                t56442_ar = dest_type(t56441_ar)
                t56440_ifr = ml_fst(t56442_ar)
            end
            l56443_s_ = t56440_ifr
            t56444_tp = (((t339_g))(type_of))(l56436_args)
            t56445_tp = ml_string_concat(l56443_s_, t56432_a)
    return (t56445_tp, t56444_tp)
end
end
    t56447_cell = MLRef(nothing)
    t56447_cell[] = (t56448_a) -> begin
    @nospecialize t56448_a
        t56449_ifr = nothing
        if (is_vartype(t56448_a))
            t56449_ifr = dest_vartype(t56448_a)
        else
            t56450_lv = dest_type(t56448_a)
            l56451_c = getfield((t56450_lv), 1)
            l56452_args = getfield((t56450_lv), 2)
            t56453_ar = (((t339_g))(t56447_cell[]))(l56452_args)
            t56454_ar = ml_append_list(t56453_ar, PCons(l56451_c, NIL))
            t56449_ifr = ml_string_concat_list("_", t56454_ar)
        end
    return t56449_ifr
end
    t56455_cell = MLRef(nothing)
    t56455_cell[] = (t56456_a) -> begin
    @nospecialize t56456_a
        return (t56457_a) -> begin
    @nospecialize t56457_a
            return (t56458_a) -> begin
    @nospecialize t56458_a
                return (t56459_a) -> begin
    @nospecialize t56459_a
                    t56460_lv = dest_type(t56459_a)
                    l56461_tycon = getfield((t56460_lv), 1)
                    l56462_tyargs = getfield((t56460_lv), 2)
                    t56463_tryr = nothing
                    try
                        t56465_ar = ml_deref(t14241_g)
                        t56463_tryr = t816_g(l56461_tycon, t56465_ar)
                    catch t56466_exn
                        if !(t56466_exn isa MLException); rethrow(); end
                        t56464_tryd = false
                        if !t56464_tryd
                            if ((t56466_exn) isa HolError)
                                t56467_ar = ml_string_concat("Can't find definition for nested type: ", l56461_tycon)
                                t56463_tryr = ml_failwith(t56467_ar)
                                t56464_tryd = true
                            end
                        end
                        if !t56464_tryd; rethrow(); end
                    end
                    t56468_lv = t56463_tryr
                    l56469_k = getfield((t56468_lv), 1)
                    l56470_ith = getfield((t56468_lv), 2)
                    l56471_rth = getfield((t56468_lv), 3)
                    t56472_ar = concl(l56471_rth)
                    t56473_ar = ((t2146_g))(t56472_ar)
                    t56474_ar = ml_snd(t56473_ar)
                    t56475_lv = ((t2149_g))(t56474_ar)
                    l56476_evs = getfield((t56475_lv), 1)
                    l56477_bod = getfield((t56475_lv), 2)
                    t56478_ar = ((t2141_g))(l56477_bod)
                    t56479_ar = (((t301_g))(t5817_g))(ml_snd)
                    t56480_ar = (((t301_g))(t56479_ar))(t2146_g)
                    l56481_cjs = (((t339_g))(t56480_ar))(t56478_ar)
                    t56482_ar = (((t301_g))(t325_g))(ml_snd)
                    t56483_ar = (((t301_g))(t56482_ar))(dest_type)
                    t56484_ar = (((t301_g))(t56483_ar))(type_of)
                    l56485_rtys = (((t339_g))(t56484_ar))(l56476_evs)
                    l56487_tyins0 = t695_g((t56486_a) -> begin
    @nospecialize t56486_a
    return t1961_g(t56486_a, t56459_a, NIL)
end, l56485_rtys)
                    t56488_ar = (((t301_g))(t783_g))(tyvars)
                    t56489_ar = (((t301_g))(t56488_ar))(type_of)
                    l56490_rtvs = t450_g(t56489_ar, l56476_evs, NIL)
                    t56491_cell = MLRef(nothing)
                    t56491_cell[] = (t56492_a) -> begin
    @nospecialize t56492_a
                        return (t56493_a) -> begin
    @nospecialize t56493_a
                            t56494_ar = mk_vartype(t56493_a)
                            t56495_ifr = nothing
                            if (t764_g(t56494_ar, t56492_a))
                                t56496_ar = ml_string_concat(t56493_a, "'")
                                t56495_ifr = (((t56491_cell[]))(t56492_a))(t56496_ar)
                            else
                                t56495_ifr = mk_vartype(t56493_a)
                            end
    return t56495_ifr
end
end
                    l56503_clash = (t56497_a) -> begin
    @nospecialize t56497_a
                        t56498_bl = t764_g(t56497_a, t56457_a)
                        t56499_br = false
                        if t56498_bl
                            t56500_ar = ((ml_curried(ml_eq, 2)))(t56497_a)
                            t56501_ar = (((t301_g))(t56500_ar))(ml_snd)
                            t56502_ar = t620_g(t56501_ar, l56487_tyins0)
                            t56499_br = ml_not(t56502_ar)
                        end
    return t56499_br
end
                    t56504_ar = t640_g(l56503_clash, l56490_rtvs)
                    l56513_tyins = t450_g((t56505_a) -> begin
    @nospecialize t56505_a
                        return (t56506_a) -> begin
    @nospecialize t56506_a
                            t56507_ar = dest_vartype(t56505_a)
                            t56508_ar = t783_g(t56457_a, l56490_rtvs)
                            t56509_ar = (((t339_g))(ml_fst))(t56506_a)
                            t56510_ar = ml_append_list(t56509_ar, t56508_ar)
                            t56511_tp = (((t56491_cell[]))(t56510_ar))(t56507_ar)
                            t56512_c = (t56511_tp, t56505_a)
    return PCons(t56512_c, t56506_a)
end
end, t56504_ar, l56487_tyins0)
                    t56514_ar = t724_g(l56469_k, l56481_cjs)
                    t56515_ar = ml_fst(t56514_ar)
                    t56516_ar = ((ml_curried(inst, 2)))(l56513_tyins)
                    t56517_ar = (((t301_g))(t56516_ar))(rand)
                    l56518_cjs_ = (((t339_g))(t56517_ar))(t56515_ar)
                    t56519_ar = (((t301_g))(t777_g))(type_of)
                    l56520_mtys = t450_g(t56519_ar, l56518_cjs_, NIL)
                    l56524_pcons = (((t339_g))((t56521_a) -> begin
    @nospecialize t56521_a
    return t640_g((t56522_a) -> begin
    @nospecialize t56522_a
                            t56523_ar = type_of(t56522_a)
    return ml_eq(t56523_ar, t56521_a)
end, l56518_cjs_)
end))(l56520_mtys)
                    l56550_ok = (t56525_a) -> begin
    @nospecialize t56525_a
                        t56543_bl = t592_g((t56526_a) -> begin
    @nospecialize t56526_a
                            t56527_ar = dest_type(t56526_a)
                            t56528_ar = ml_fst(t56527_ar)
                            l56529_s = ml_string_concat(t56528_ar, t56525_a)
                            t56530_ar = mk_vartype(l56529_s)
                            t56531_ar = t764_g(t56530_ar, t56457_a)
                            t56532_bl = ml_not(t56531_ar)
                            t56533_br = false
                            if t56532_bl
                                t56534_ar = t416_g(get_type_arity, l56529_s)
                                t56535_bl = ml_not(t56534_ar)
                                t56536_br = false
                                if t56535_bl
                                    t56537_ar = ml_string_concat("_mk_", l56529_s)
                                    t56538_ar = t416_g(get_const_type, t56537_ar)
                                    t56539_bl = ml_not(t56538_ar)
                                    t56540_br = false
                                    if t56539_bl
                                        t56541_ar = ml_string_concat("_dest_", l56529_s)
                                        t56542_ar = t416_g(get_const_type, t56541_ar)
                                        t56540_br = ml_not(t56542_ar)
                                    end
                                    t56536_br = t56540_br
                                end
                                t56533_br = t56536_br
                            end
    return t56533_br
end, l56520_mtys)
                        t56544_br = false
                        if t56543_bl
                            t56545_ar = t450_g(ml_curried(ml_append_list, 2), l56524_pcons, NIL)
                            t56544_br = t592_g((t56546_a) -> begin
    @nospecialize t56546_a
                                t56547_ar = (((l56446_recover_clause))(t56525_a))(t56546_a)
                                t56548_ar = ml_fst(t56547_ar)
                                t56549_ar = t764_g(t56548_ar, t56458_a)
    return ml_not(t56549_ar)
end, t56545_ar)
                        end
    return t56544_br
end
                    t56551_cell = MLRef(nothing)
                    t56551_cell[] = (t56552_a) -> begin
    @nospecialize t56552_a
                        t56553_ifr = nothing
                        if (((l56550_ok))(t56552_a))
                            t56553_ifr = t56552_a
                        else
                            t56554_ar = ml_string_concat(t56552_a, "'")
                            t56553_ifr = ((t56551_cell[]))(t56554_ar)
                        end
    return t56553_ifr
end
                    t56555_c = (((t339_g))(t56447_cell[]))(l56462_tyargs)
                    t56556_c = ml_string_of_int(t56456_a)
                    t56557_ar = PCons(t56556_c, t56555_c)
                    t56558_ar = ml_string_concat_list("_", t56557_ar)
                    t56559_ar = ml_string_concat("_", t56558_ar)
                    l56560_id = ((t56551_cell[]))(t56559_ar)
                    t56561_ar = ((l56446_recover_clause))(l56560_id)
                    t56562_ar = t339_g(t56561_ar)
                    t56563_ar = (((t339_g))(t56562_ar))(l56524_pcons)
                    l56564_cls_ = t842_g(l56520_mtys, t56563_ar)
                    l56570_tyal = (((t339_g))((t56565_a) -> begin
    @nospecialize t56565_a
                        t56566_ar = dest_type(t56565_a)
                        t56567_ar = ml_fst(t56566_ar)
                        t56568_ar = ml_string_concat(t56567_ar, l56560_id)
                        t56569_tp = mk_vartype(t56568_ar)
    return (t56569_tp, t56565_a)
end))(l56520_mtys)
                    t56571_ar = ((l56424_modify_item))(l56570_tyal)
                    t56572_ar = t339_g(t56571_ar)
                    t56573_ar = ((t56403_cell[]))(l56570_tyal)
                    t56574_ar = (((t309_g))(t56573_ar))(t56572_ar)
                    l56575_cls__ = (((t339_g))(t56574_ar))(l56564_cls_)
                    t56576_tp = INST_TYPE(l56513_tyins, l56471_rth)
                    t56577_tp = INST_TYPE(l56513_tyins, l56470_ith)
    return (l56469_k, l56570_tyal, l56575_cls__, t56577_tp, t56576_tp)
end
end
end
end
    t56578_cell = MLRef(nothing)
    t56578_cell[] = (t56579_a) -> begin
    @nospecialize t56579_a
        return (t56580_a) -> begin
    @nospecialize t56580_a
            t56581_ar = t339_g(ml_fst)
            t56582_ar = (((t301_g))(t56581_ar))(ml_snd)
            t56583_ar = (((t339_g))(t56582_ar))(t56580_a)
            t56584_ar = t450_g(ml_curried(ml_append_list, 2), t56583_ar, NIL)
            l56585_n = ((t632_g))(t56584_ar)
            l56586_newtys = (((t339_g))(ml_fst))(t56580_a)
            t56587_ar = t339_g(ml_snd)
            t56588_ar = (((t301_g))(t783_g))(t56587_ar)
            t56589_ar = (((t301_g))(t56588_ar))(ml_snd)
            t56590_ar = t450_g(t56589_ar, t56580_a, NIL)
            l56591_utys = t788_g(t56590_ar)
            t56592_ar = ((l56402_is_nested))(l56586_newtys)
            l56593_rectys = t640_g(t56592_ar, l56591_utys)
            t56594_ifr = nothing
            if (ml_eq(l56593_rectys, NIL))
                t56595_lv = ((l56381_define_type_basecase))(t56580_a)
                l56596_th1 = getfield((t56595_lv), 1)
                l56597_th2 = getfield((t56595_lv), 2)
                t56594_ifr = (l56585_n, l56596_th1, l56597_th2)
            else
                t56600_ar = t889_g((t56598_a) -> begin
    @nospecialize t56598_a
                    return (t56599_a) -> begin
    @nospecialize t56599_a
    return t1779_g(t56599_a, t56598_a)
end
end, l56593_rectys)
                l56601_nty = t325_g(t56600_ar)
                t56602_ar = ((l56361_constructor_names))(t56580_a)
                t56603_ar = (((t301_g))(t783_g))(tyvars)
                t56604_ar = t450_g(t56603_ar, l56591_utys, l56586_newtys)
                t56605_lv = (((((t56455_cell[]))(t56579_a))(t56604_ar))(t56602_ar))(l56601_nty)
                l56606_k = getfield((t56605_lv), 1)
                l56607_tyal = getfield((t56605_lv), 2)
                l56608_ncls = getfield((t56605_lv), 3)
                l56609_ith = getfield((t56605_lv), 4)
                l56610_rth = getfield((t56605_lv), 5)
                t56611_ar = ((l56431_modify_clause))(l56607_tyal)
                t56612_ar = (((t339_g))(t56611_ar))(t56580_a)
                l56613_cls = ml_append_list(t56612_ar, l56608_ncls)
                t56614_ar = ml_iadd(t56579_a, 1)
                t56615_lv = (((t56578_cell[]))(t56614_ar))(l56613_cls)
                l56616_ith1 = getfield((t56615_lv), 2)
                l56617_rth1 = getfield((t56615_lv), 3)
                t56618_ar = concl(l56617_rth1)
                t56619_ar = ((t2146_g))(t56618_ar)
                t56620_ar = ml_snd(t56619_ar)
                t56621_ar = ((t2149_g))(t56620_ar)
                t56622_ar = ml_fst(t56621_ar)
                t56623_ar = (((t301_g))(t325_g))(ml_snd)
                t56624_ar = (((t301_g))(t56623_ar))(dest_type)
                t56625_ar = (((t301_g))(t56624_ar))(type_of)
                l56626_xnewtys = (((t339_g))(t56625_ar))(t56622_ar)
                t56627_ar = (((t339_g))(ml_fst))(l56613_cls)
                l56634_xtyal = (((t339_g))((t56628_a) -> begin
    @nospecialize t56628_a
                    l56629_s = dest_vartype(t56628_a)
                    t56633_tp = t684_g((t56630_a) -> begin
    @nospecialize t56630_a
                        t56631_ar = dest_type(t56630_a)
                        t56632_ar = ml_fst(t56631_ar)
    return ml_eq(t56632_ar, l56629_s)
end, l56626_xnewtys)
    return (t56633_tp, t56628_a)
end))(t56627_ar)
                l56635_ith0 = INST_TYPE(l56634_xtyal, l56609_ith)
                l56636_rth0 = INST_TYPE(l56634_xtyal, l56610_rth)
                t56637_lv = (((((l56331_prove_inductive_types_isomorphic))(l56585_n))(l56606_k))((l56635_ith0, l56636_rth0)))((l56616_ith1, l56617_rth1))
                l56638_isoth = getfield((t56637_lv), 1)
                l56639_rclauses = getfield((t56637_lv), 2)
                l56640_irth3 = (((t6508_g))(l56616_ith1))(l56617_rth1)
                t56641_ar = concl(l56640_irth3)
                t56642_ar = ((t1872_g))(t56641_ar)
                t56643_ar = (((t301_g))(t777_g))(type_of)
                l56644_vtylist = t450_g(t56643_ar, t56642_ar, NIL)
                l56645_isoths = ((t6609_g))(l56638_isoth)
                t56646_ar = (((t301_g))(t325_g))(ml_snd)
                t56647_ar = (((t301_g))(t56646_ar))(dest_type)
                t56648_ar = (((t301_g))(t56647_ar))(type_of)
                t56649_ar = (((t301_g))(t56648_ar))(t5817_g)
                t56650_ar = (((t301_g))(t56649_ar))(concl)
                l56651_isotys = (((t339_g))(t56650_ar))(l56645_isoths)
                l56654_ctylist = t640_g((t56652_a) -> begin
    @nospecialize t56652_a
    return t620_g((t56653_a) -> begin
    @nospecialize t56653_a
    return t1779_g(t56653_a, t56652_a)
end, l56651_isotys)
end, l56644_vtylist)
                t56655_ar = t548_g(t1772_g)
                t56656_ar = (((t301_g))(t783_g))(t56655_ar)
                l56657_atylist = t450_g(t56656_ar, l56654_ctylist, NIL)
                t56660_ar = t640_g((t56658_a) -> begin
    @nospecialize t56658_a
    return t620_g((t56659_a) -> begin
    @nospecialize t56659_a
    return t1779_g(t56659_a, t56658_a)
end, l56651_isotys)
end, l56657_atylist)
                t56661_ar = ((t55920_cell[]))(l56645_isoths)
                l56662_isoths_ = (((t339_g))(t56661_ar))(t56660_ar)
                t56663_ar = ((t55920_cell[]))(l56662_isoths_)
                t56664_ar = (((t301_g))(t6375_g))(t56663_ar)
                l56665_cisoths = (((t339_g))(t56664_ar))(l56654_ctylist)
                l56666_uisoths = (((t339_g))(l56384_ISO_USAGE_RULE))(l56665_cisoths)
                t56667_ar = (((t301_g))(ASSUME))(concl)
                l56668_visoths = (((t339_g))(t56667_ar))(l56666_uisoths)
                l56677_REWRITE_ISOS = (t56669_a) -> begin
    @nospecialize t56669_a
                    t56670_ar = (((l56393_REWRITE_FUN_EQ_RULE))(l56668_visoths))(t56669_a)
                    l56671_th1 = t450_g(t6468_g, l56666_uisoths, t56670_ar)
                    t56672_c = (((t339_g))(l56386_SIMPLE_ISO_EXPAND_RULE))(l56662_isoths_)
                    t56673_ar = concl(l56639_rclauses)
                    t56674_c = ASSUME(t56673_ar)
                    t56675_ar = PCons(t56674_c, t56672_c)
                    t56676_ar = (((t11270_g))(t56675_ar))(l56671_th1)
    return t6468_g(l56639_rclauses, t56676_ar)
end
                l56686_gmap = (((t339_g))((t56678_a) -> begin
    @nospecialize t56678_a
                    t56679_ar = concl(t56678_a)
                    l56680_f = ((t5817_g))(t56679_ar)
                    t56681_ar = concl(t56678_a)
                    t56682_tp = rand(t56681_ar)
                    t56683_ar = type_of(l56680_f)
                    t56684_ar = t1772_g(t56683_ar)
                    t56685_tp = ml_fst(t56684_ar)
    return (t56685_tp, t56682_tp)
end))(l56665_cisoths)
                t56687_ar = concl(l56617_rth1)
                t56688_ar = ((t2146_g))(t56687_ar)
                l56689_avs = ml_fst(t56688_ar)
                l56704_reps = (((t339_g))((t56690_a) -> begin
    @nospecialize t56690_a
                    t56691_tryr = nothing
                    try
                        t56693_ar = type_of(t56690_a)
                        l56694_g = t816_g(t56693_ar, l56686_gmap)
                        t56695_ar = type_of(l56694_g)
                        t56696_ar = t1772_g(t56695_ar)
                        t56697_tp = ml_fst(t56696_ar)
                        t56698_ar = dest_var(t56690_a)
                        t56699_tp = ml_fst(t56698_ar)
                        t56700_ar = (t56699_tp, t56697_tp)
                        l56701_v_ = mk_var(t56700_ar)
                        t56702_tp = mk_comb((l56694_g, l56701_v_))
                        t56691_tryr = (t56702_tp, l56701_v_)
                    catch t56703_exn
                        if !(t56703_exn isa MLException); rethrow(); end
                        t56692_tryd = false
                        if !t56692_tryd
                            if ((t56703_exn) isa HolError)
                                t56691_tryr = (t56690_a, t56690_a)
                                t56692_tryd = true
                            end
                        end
                        if !t56692_tryd; rethrow(); end
                    end
    return t56691_tryr
end))(l56689_avs)
                t56705_ar = (((t339_g))(ml_fst))(l56704_reps)
                t56706_ar = t6823_g(t56705_ar, l56617_rth1)
                t56707_ar = ((l56677_REWRITE_ISOS))(t56706_ar)
                t56708_ar = (((t339_g))(ml_snd))(l56704_reps)
                t56709_ar = (((t6920_g))(t56708_ar))(t56707_ar)
                t56710_ar = ((l56677_REWRITE_ISOS))(l56616_ith1)
                l56711_irth5 = (((t6508_g))(t56710_ar))(t56709_ar)
                l56712_irth6 = t441_g(l56346_SCRUB_ASSUMPTION, l56711_irth5)
                t56713_ar = concl(l56712_irth6)
                t56714_ar = rand(t56713_ar)
                t56715_ar = ((t2146_g))(t56714_ar)
                t56716_ar = ml_snd(t56715_ar)
                t56717_ar = ((t2149_g))(t56716_ar)
                t56718_ar = ml_snd(t56717_ar)
                t56719_ar = ((t2141_g))(t56718_ar)
                l56729_ncjs = t640_g((t56720_a) -> begin
    @nospecialize t56720_a
                    t56721_ar = ((t2146_g))(t56720_a)
                    t56722_ar = ml_snd(t56721_ar)
                    t56723_ar = ((t5818_g))(t56722_ar)
                    t56724_ar = rand(t56723_ar)
                    t56725_ar = ((t1829_g))(t56724_ar)
                    t56726_ar = ml_snd(t56725_ar)
    return t620_g((t56727_a) -> begin
    @nospecialize t56727_a
                        t56728_ar = is_var(t56727_a)
    return ml_not(t56728_ar)
end, t56726_ar)
end, t56719_ar)
                l56749_mk_newcon = (t56730_a) -> begin
    @nospecialize t56730_a
                    t56731_lv = ((t2146_g))(t56730_a)
                    l56732_vs = getfield((t56731_lv), 1)
                    l56733_bod = getfield((t56731_lv), 2)
                    t56734_ar = ((t5818_g))(l56733_bod)
                    l56735_rdeb = rand(t56734_ar)
                    l56736_rdef = t1824_g((l56732_vs, l56735_rdeb))
                    t56737_ar = t441_g(rator, l56735_rdeb)
                    t56738_ar = dest_const(t56737_ar)
                    t56739_ar = ml_fst(t56738_ar)
                    t56740_ar = ml_string_concat(t56739_ar, "'")
                    t56741_ar = ((l56361_constructor_names))(t56580_a)
                    l56742_newname = (((l56355_fresh_const_name))(t56741_ar))(t56740_ar)
                    t56743_tp = type_of(l56736_rdef)
                    t56744_ar = (l56742_newname, t56743_tp)
                    t56745_tp = mk_var(t56744_ar)
                    t56746_ar = (t56745_tp, l56736_rdef)
                    l56747_def = mk_eq(t56746_ar)
                    l56748_dth = ((t41122_g))(l56747_def)
    return ((l56383_SIMPLE_BETA_RULE))(l56748_dth)
end
                l56750_dths = (((t339_g))(l56749_mk_newcon))(l56729_ncjs)
                t56751_ar = (((t11267_g))(l56750_dths))(l56712_irth6)
                t56752_lv = t6602_g(t56751_ar)
                l56753_ith6 = getfield((t56752_lv), 1)
                l56754_rth6 = getfield((t56752_lv), 2)
                t56594_ifr = (l56585_n, l56753_ith6, l56754_rth6)
            end
    return t56594_ifr
end
end
    l56791_SUBS_CONSTANTS = (t56755_a) -> begin
    @nospecialize t56755_a
        l56761_tbl = t450_g((t56756_a) -> begin
    @nospecialize t56756_a
            t56757_ar = concl(t56756_a)
            t56758_ar = ((t5818_g))(t56757_ar)
            t56759_ar = dest_const(t56758_ar)
            t56760_ar = ml_fst(t56759_ar)
    return (((t1541_g))(t56760_ar))(t56756_a)
end, t56755_a, t1152_g)
        t56762_cell = MLRef(nothing)
        t56762_cell[] = (t56763_a) -> begin
    @nospecialize t56763_a
            t56764_scrut = t56763_a
            t56765_m = nothing
            t56766_md = false
            if !t56766_md
                l56767_s = nothing
                if ((t56764_scrut) isa Constant)
                    l56767_s = getfield((t56764_scrut), :name)
                    l56768_th = (((t1291_g))(l56761_tbl))(l56767_s)
                    t56769_ar = concl(l56768_th)
                    t56770_ar = ((t5818_g))(t56769_ar)
                    t56771_ifr = nothing
                    if (ml_eq(t56770_ar, t56763_a))
                        t56771_ifr = l56768_th
                    else
                        t56771_ifr = t266_g(nothing)
                    end
                    t56765_m = t56771_ifr
                    t56766_md = true
                end
            end
            if !t56766_md
                l56772_l = nothing
                l56773_r = nothing
                if ((t56764_scrut) isa Application)
                    l56772_l = getfield((t56764_scrut), :fn)
                    l56773_r = getfield((t56764_scrut), :arg)
                    t56774_tryr = nothing
                    try
                        l56776_lth = ((t56762_cell[]))(l56772_l)
                        t56777_tryr = nothing
                        try
                            t56779_tp = ((t56762_cell[]))(l56773_r)
                            t56780_ar = (l56776_lth, t56779_tp)
                            t56777_tryr = MK_COMB(t56780_ar)
                        catch t56781_exn
                            if !(t56781_exn isa MLException); rethrow(); end
                            t56778_tryd = false
                            if !t56778_tryd
                                if ((t56781_exn) isa HolError)
                                    t56777_tryr = t5860_g(l56776_lth, l56773_r)
                                    t56778_tryd = true
                                end
                            end
                            if !t56778_tryd; rethrow(); end
                        end
                        t56774_tryr = t56777_tryr
                    catch t56782_exn
                        if !(t56782_exn isa MLException); rethrow(); end
                        t56775_tryd = false
                        if !t56775_tryd
                            if ((t56782_exn) isa HolError)
                                t56783_ar = ((t56762_cell[]))(l56773_r)
                                t56774_tryr = (((t5853_g))(l56772_l))(t56783_ar)
                                t56775_tryd = true
                            end
                        end
                        if !t56775_tryd; rethrow(); end
                    end
                    t56765_m = t56774_tryr
                    t56766_md = true
                end
            end
            if !t56766_md
                l56784_v = nothing
                l56785_b = nothing
                if ((t56764_scrut) isa Abstraction)
                    l56784_v = getfield((t56764_scrut), :binder)
                    l56785_b = getfield((t56764_scrut), :body)
                    t56786_ar = ((t56762_cell[]))(l56785_b)
                    t56765_m = ABS(l56784_v, t56786_ar)
                    t56766_md = true
                end
            end
            if !t56766_md
                t56765_m = t266_g(nothing)
                t56766_md = true
            end
            if !t56766_md
                throw(Match_failure("ind_types.ml", 1865, 6))
            end
    return t56765_m
end
    return ((t6333_g))((t56787_a) -> begin
    @nospecialize t56787_a
            t56788_tryr = nothing
            try
                t56788_tryr = ((t56762_cell[]))(t56787_a)
            catch t56790_exn
                if !(t56790_exn isa MLException); rethrow(); end
                t56789_tryd = false
                if !t56789_tryd
                    if ((t56790_exn) isa HolError)
                        t56788_tryr = REFL(t56787_a)
                        t56789_tryd = true
                    end
                end
                if !t56789_tryd; rethrow(); end
            end
    return t56788_tryr
end)
end
    (t56792_a) -> begin
    @nospecialize t56792_a
        l56793_newtys = (((t339_g))(ml_fst))(t56792_a)
        t56794_ar = t339_g(ml_fst)
        t56795_ar = (((t301_g))(t56794_ar))(ml_snd)
        t56796_ar = (((t339_g))(t56795_ar))(t56792_a)
        l56797_truecons = t450_g(ml_curried(ml_append_list, 2), t56796_ar, NIL)
        t56798_lv = (((t56578_cell[]))(1))(t56792_a)
        l56799_p = getfield((t56798_lv), 1)
        l56800_ith0 = getfield((t56798_lv), 2)
        l56801_rth0 = getfield((t56798_lv), 3)
        t56802_ar = concl(l56801_rth0)
        t56803_lv = ((t2146_g))(t56802_ar)
        l56804_avs = getfield((t56803_lv), 1)
        l56805_etm = getfield((t56803_lv), 2)
        t56806_ar = ((t2149_g))(l56805_etm)
        t56807_ar = ml_snd(t56806_ar)
        l56808_allcls = ((t2141_g))(t56807_ar)
        t56809_ar = ((t632_g))(l56797_truecons)
        t56810_ar = t724_g(t56809_ar, l56808_allcls)
        l56811_relcls = ml_fst(t56810_ar)
        t56812_ar = ((t441_g))(rator)
        t56813_ar = (((t301_g))(t56812_ar))(rand)
        t56814_ar = (((t301_g))(t56813_ar))(t5817_g)
        t56815_ar = (((t301_g))(t56814_ar))(ml_snd)
        t56816_ar = (((t301_g))(t56815_ar))(t2146_g)
        l56817_gencons = (((t339_g))(t56816_ar))(l56811_relcls)
        l56826_cdefs = t384_g((t56818_a) -> begin
    @nospecialize t56818_a
            return (t56819_a) -> begin
    @nospecialize t56819_a
                t56820_tp = type_of(t56819_a)
                t56821_ar = (t56818_a, t56820_tp)
                t56822_tp = mk_var(t56821_ar)
                t56823_ar = (t56822_tp, t56819_a)
                t56824_ar = mk_eq(t56823_ar)
                t56825_ar = ((t41122_g))(t56824_ar)
    return t5870_g(t56825_ar)
end
end, l56797_truecons, l56817_gencons)
        t56827_ar = (((t339_g))(type_of))(l56804_avs)
        l56828_tavs = ((((t2373_g))("f"))(NIL))(t56827_ar)
        l56829_SUBS_CDEFS = ((l56791_SUBS_CONSTANTS))(l56826_cdefs)
        l56830_ith1 = ((l56829_SUBS_CDEFS))(l56800_ith0)
        t56831_ar = t6823_g(l56804_avs, l56801_rth0)
        t56832_ar = t842_g(l56828_tavs, l56804_avs)
        t56833_ar = INST(t56832_ar, t56831_ar)
        t56834_ar = ((l56829_SUBS_CDEFS))(t56833_ar)
        l56835_rth1 = (((t6920_g))(l56828_tavs))(t56834_ar)
        l56836_retval = (l56799_p, l56830_ith1, l56835_rth1)
        l56839_newentries = (((t339_g))((t56837_a) -> begin
    @nospecialize t56837_a
            t56838_tp = dest_vartype(t56837_a)
    return (t56838_tp, l56836_retval)
end))(l56793_newtys)
        l56855_share = (t56840_a) -> begin
    @nospecialize t56840_a
            t56841_tryr = nothing
            try
                t56843_ar = ml_deref(t56840_a)
                t56844_ar = t325_g(l56839_newentries)
                t56845_ar = ml_fst(t56844_ar)
                l56846_x = t816_g(t56845_ar, t56843_ar)
                t56847_ar = ml_deref(t56840_a)
                t56848_ar = t332_g(l56839_newentries)
                t56849_ar = ((t374_g))(t56848_ar)
                t56852_ar = (((t339_g))((t56850_a) -> begin
    @nospecialize t56850_a
                    l56851_s = getfield((t56850_a), 1)
    return (l56851_s, l56846_x)
end))(t56849_ar)
                t56853_ar = ml_append_list(t56852_ar, t56847_ar)
                t56841_tryr = ml_assign!(t56840_a, t56853_ar)
            catch t56854_exn
                if !(t56854_exn isa MLException); rethrow(); end
                t56842_tryd = false
                if !t56842_tryd
                    if ((t56854_exn) isa HolError)
                        t56841_tryr = nothing
                        t56842_tryd = true
                    end
                end
                if !t56842_tryd; rethrow(); end
            end
    return t56841_tryr
end
        t56856_ar = ml_deref(t14241_g)
        t56857_ar = ml_append_list(l56839_newentries, t56856_ar)
        t56858_disc = ml_assign!(t14241_g, t56857_ar)
        t56859_ar = t325_g(l56839_newentries)
        t56860_disc = t55785_g(t56859_ar)
        t56861_disc = ((l56855_share))(t55780_g)
        t56862_disc = ((l56855_share))(t55784_g)
    return (l56830_ith1, l56835_rth1)
end
end
# source ind_types.ml:1905:1498406
const t56863_g = let
    ml_ref(PCons(("list = NIL | CONS A list", (t54847_g, t54848_g)), PCons(("option = NONE | SOME A", (t54840_g, t54841_g)), PCons(("sum = INL A | INR B", (t54604_g, t54605_g)), NIL))))
end
# source ind_types.ml:1910:1498611
function t56864_g(t56865_a)
    @nospecialize t56865_a
    t56866_tryr = nothing
    try
        t56868_ar = ml_deref(t56863_g)
        l56869_retval = t816_g(t56865_a, t56868_ar)
        t56870_disc = t1007_g(true, "Benign redefinition of inductive type")
        t56866_tryr = l56869_retval
    catch t56871_exn
        if !(t56871_exn isa MLException); rethrow(); end
        t56867_tryd = false
        if !t56867_tryd
            if ((t56871_exn) isa HolError)
                l56872_defspec = ((t54552_g))(t56865_a)
                l56873_newtypes = (((t339_g))(ml_fst))(l56872_defspec)
                t56874_ar = (((t339_g))(ml_snd))(l56872_defspec)
                t56875_ar = t339_g(ml_fst)
                t56876_ar = (((t301_g))(ml_curried(ml_append_list, 2)))(t56875_ar)
                l56877_constructors = t450_g(t56876_ar, t56874_ar, NIL)
                t56878_ar = ((t632_g))(l56873_newtypes)
                t56879_ar = t918_g(l56873_newtypes)
                t56880_ar = ((t632_g))(t56879_ar)
                t56881_ar = ml_eq(t56880_ar, t56878_ar)
                t56882_ifr = nothing
                if (ml_not(t56881_ar))
                    t56882_ifr = ml_failwith("define_type: multiple definitions of a type")
                else
                    t56883_ar = ((t632_g))(l56877_constructors)
                    t56884_ar = t918_g(l56877_constructors)
                    t56885_ar = ((t632_g))(t56884_ar)
                    t56886_ar = ml_eq(t56885_ar, t56883_ar)
                    t56887_ifr = nothing
                    if (ml_not(t56886_ar))
                        t56887_ifr = ml_failwith("define_type: multiple instances of a constructor")
                    else
                        t56888_ar = ((t416_g))(get_type_arity)
                        t56889_ar = (((t301_g))(t56888_ar))(dest_vartype)
                        t56890_ifr = nothing
                        if (t620_g(t56889_ar, l56873_newtypes))
                            t56891_ar = (((t339_g))(dest_vartype))(l56873_newtypes)
                            t56892_ar = ((t416_g))(get_type_arity)
                            l56893_t = t684_g(t56892_ar, t56891_ar)
                            t56894_ar = ml_string_concat(l56893_t, " already defined")
                            t56895_ar = ml_string_concat("define_type: type :", t56894_ar)
                            t56890_ifr = ml_failwith(t56895_ar)
                        else
                            t56896_ar = ((t416_g))(get_const_type)
                            t56897_ifr = nothing
                            if (t620_g(t56896_ar, l56877_constructors))
                                t56898_ar = ((t416_g))(get_const_type)
                                l56899_t = t684_g(t56898_ar, l56877_constructors)
                                t56900_ar = ml_string_concat(l56899_t, " already defined")
                                t56901_ar = ml_string_concat("define_type: constant ", t56900_ar)
                                t56897_ifr = ml_failwith(t56901_ar)
                            else
                                l56902_retval = ((t55892_g))(l56872_defspec)
                                t56903_c = ml_deref(t56863_g)
                                t56904_ar = PCons((t56865_a, l56902_retval), t56903_c)
                                t56905_disc = ml_assign!(t56863_g, t56904_ar)
                                t56897_ifr = l56902_retval
                            end
                            t56890_ifr = t56897_ifr
                        end
                        t56887_ifr = t56890_ifr
                    end
                    t56882_ifr = t56887_ifr
                end
                t56866_tryr = t56882_ifr
                t56867_tryd = true
            end
        end
        if !t56867_tryd; rethrow(); end
    end
    return t56866_tryr
end
# source ind_types.ml:1935:1499967
const t56906_initres = let
    t56907_ar = t17435_g(NIL)
    t56908_ar = ((t11330_g))(PCons(t13999_g, NIL))
    t56909_ar = t5809_g("p:bool")
    t56910_ar = t13725_g(t56909_ar)
    t56911_ar = (((t8548_g))(t56910_ar))(t56908_ar)
    t56912_tp = (((t8548_g))(t56911_ar))(t56907_ar)
    t56913_tp = t5809_g("(if ?!x. x = a /\\ p then @x. x = a /\\ p else @x. F) =\n     (if p then a else @x. F)")
    t56914_ar = (t56913_tp, t56912_tp)
    l56915_pth_0 = t9927_g(t56914_ar)
    t56916_ar = t17435_g(NIL)
    t56917_ar = t11320_g(PCons(t40999_g, PCons(t40993_g, PCons(t41001_g, NIL))))
    t56918_tp = (((t8548_g))(t56917_ar))(t56916_ar)
    t56919_tp = t5809_g("_MATCH x (_SEQPATTERN r s) =\n     (if ?y. r x y then _MATCH x r else _MATCH x s) /\\\n    _FUNCTION (_SEQPATTERN r s) x =\n     (if ?y. r x y then _FUNCTION r x else _FUNCTION s x)")
    t56920_ar = (t56919_tp, t56918_tp)
    l56921_pth_1 = t9927_g(t56920_ar)
    t56922_ar = t17435_g(NIL)
    t56923_ar = t11320_g(PCons(t40995_g, PCons(t40997_g, PCons(t40991_g, NIL))))
    t56924_tp = (((t8548_g))(t56923_ar))(t56922_ar)
    t56925_tp = t5809_g("((?y. _UNGUARDED_PATTERN (GEQ s t) (GEQ u y)) <=> s = t) /\\\n     ((?y. _GUARDED_PATTERN (GEQ s t) p (GEQ u y)) <=> s = t /\\ p)")
    t56926_ar = (t56925_tp, t56924_tp)
    l56927_pth_2 = t9927_g(t56926_ar)
    t56928_tp = t11320_g(PCons(t40999_g, PCons(t41001_g, NIL)))
    t56929_tp = t5809_g("(_MATCH x (\\y z. P y z) = if ?!z. P x z then @z. P x z else @x. F) /\\\n     (_FUNCTION (\\y z. P y z) x = if ?!z. P x z then @z. P x z else @x. F)")
    t56930_ar = (t56929_tp, t56928_tp)
    l56931_pth_3 = t9927_g(t56930_ar)
    t56932_ar = t17435_g(NIL)
    t56933_ar = t11320_g(PCons(t40995_g, PCons(t40997_g, PCons(t40991_g, NIL))))
    t56934_tp = (((t8548_g))(t56933_ar))(t56932_ar)
    t56935_tp = t5809_g("(_UNGUARDED_PATTERN (GEQ s t) (GEQ u y) <=> y = u /\\ s = t) /\\\n     (_GUARDED_PATTERN (GEQ s t) p (GEQ u y) <=> y = u /\\ s = t /\\ p)")
    t56936_ar = (t56935_tp, t56934_tp)
    l56937_pth_4 = t9927_g(t56936_ar)
    t56938_tp = t17435_g(NIL)
    t56939_tp = t5809_g("(if ?!z. z = k then @z. z = k else @x. F) = k")
    t56940_ar = (t56939_tp, t56938_tp)
    l56941_pth_5 = t9927_g(t56940_ar)
    t56942_cell = MLRef(nothing)
    t56942_cell[] = (t56943_a) -> begin
    @nospecialize t56943_a
        return (t56944_a) -> begin
    @nospecialize t56944_a
            t56945_ifr = nothing
            if (((t2147_g))(t56944_a))
                t56946_ar = ((t56942_cell[]))(t56943_a)
                t56945_ifr = t6052_g(t56946_ar, t56944_a)
            else
                t56945_ifr = ((t56943_a))(t56944_a)
            end
    return t56945_ifr
end
end
    l56947_econv = ((t10225_g))(t11666_g)
    t56948_cell = MLRef(nothing)
    t56948_cell[] = (t56949_a) -> begin
    @nospecialize t56949_a
        return (t56950_a) -> begin
    @nospecialize t56950_a
            t56951_tryr = nothing
            try
                t56953_ar = ((t56948_cell[]))(t56949_a)
                t56954_ar = ((t6052_g))(t56953_ar)
                t56951_tryr = t5919_g(l56947_econv, t56954_ar, t56950_a)
            catch t56955_exn
                if !(t56955_exn isa MLException); rethrow(); end
                t56952_tryd = false
                if !t56952_tryd
                    if ((t56955_exn) isa HolError)
                        t56951_tryr = ((t56949_a))(t56950_a)
                        t56952_tryd = true
                    end
                end
                if !t56952_tryd; rethrow(); end
            end
    return t56951_tryr
end
end
    l56956_PUSH_EXISTS_CONV = t56948_cell[]
    t56957_ar = t15213_g(t11499_g)
    t56958_ar = t11246_g(t6262_g, PCons(t11544_g, PCons(t11547_g, NIL)))
    l56959_conv2 = (((t5919_g))(t56958_ar))(t56957_ar)
    l56966_BREAK_CONS_CONV = (t56960_a) -> begin
    @nospecialize t56960_a
        t56961_ar = ml_deref(t55778_g)
        t56962_ar = ((t10454_g))(t56961_ar)
        l56963_conv0 = ((t6265_g))(t56962_ar)
        t56964_ifr = nothing
        if (((t2139_g))(t56960_a))
            t56964_ifr = ((t5990_g))(l56963_conv0)
        else
            t56964_ifr = l56963_conv0
        end
        l56965_conv1 = t56964_ifr
    return t5919_g(l56965_conv1, l56959_conv2, t56960_a)
end
    t56967_ar = ((t6839_g))(t11583_g)
    t56968_ar = ((t6377_g))(t56967_ar)
    t56969_c = ((t6490_g))(t56968_ar)
    t56970_c = PCons(t56969_c, NIL)
    t56971_ar = ((t6839_g))(t11583_g)
    t56972_c = ((t6490_g))(t56971_ar)
    t56973_c = PCons(t56972_c, t56970_c)
    t56974_c = PCons(t11624_g, t56973_c)
    t56975_ar = PCons(t11605_g, t56974_c)
    l56976_baseconv = t11246_g(t282_g, t56975_ar)
    t56977_cell = MLRef(nothing)
    t56977_cell[] = (t56978_a) -> begin
    @nospecialize t56978_a
        t56979_lv = ((t2149_g))(t56978_a)
        l56980_evs = getfield((t56979_lv), 1)
        l56981_bod = getfield((t56979_lv), 2)
        l56982_eqs = ((t2141_g))(l56981_bod)
        t56983_tryr = nothing
        try
            l56999_eq = t684_g((t56985_a) -> begin
    @nospecialize t56985_a
                t56986_bl = is_eq(t56985_a)
                t56987_br = false
                if t56986_bl
                    t56988_lv = dest_eq(t56985_a)
                    l56989_l = getfield((t56988_lv), 1)
                    l56990_r = getfield((t56988_lv), 2)
                    t56991_bl = t764_g(l56989_l, l56980_evs)
                    t56992_br = false
                    if t56991_bl
                        t56993_ar = t2027_g(l56989_l, l56990_r)
                        t56992_br = ml_not(t56993_ar)
                    end
                    t56994_bl = t56992_br
                    t56995_br = true
                    if !(t56994_bl)
                        t56996_bl = t764_g(l56990_r, l56980_evs)
                        t56997_br = false
                        if t56996_bl
                            t56998_ar = t2027_g(l56990_r, l56989_l)
                            t56997_br = ml_not(t56998_ar)
                        end
                        t56995_br = t56997_br
                    end
                    t56987_br = t56995_br
                end
    return t56987_br
end, l56982_eqs)
            t57000_lv = dest_eq(l56999_eq)
            l57001_l = getfield((t57000_lv), 1)
            l57002_r = getfield((t57000_lv), 2)
            t57003_bl = t764_g(l57001_l, l56980_evs)
            t57004_br = false
            if t57003_bl
                t57005_ar = t2027_g(l57001_l, l57002_r)
                t57004_br = ml_not(t57005_ar)
            end
            t57006_ifr = nothing
            if (t57004_br)
                t57006_ifr = l57001_l
            else
                t57006_ifr = l57002_r
            end
            l57007_v = t57006_ifr
            t57008_c = t796_g(l56982_eqs, PCons(l56999_eq, NIL))
            l57009_cjs_ = PCons(l56999_eq, t57008_c)
            t57010_ar = ((t374_g))(l56980_evs)
            t57011_ar = t752_g(l57007_v, t57010_ar)
            t57012_ar = ml_iadd(1, t57011_ar)
            t57013_ar = ((t632_g))(l56980_evs)
            l57014_n = ml_isub(t57013_ar, t57012_ar)
            t57015_tp = ((t6506_g))(l57009_cjs_)
            t57016_ar = (l56981_bod, t57015_tp)
            t57017_ar = mk_eq(t57016_ar)
            l57018_th1 = ((t14376_g))(t57017_ar)
            l57019_th2 = t450_g(t7337_g, l56980_evs, l57018_th1)
            t57020_ar = concl(l57019_th2)
            t57021_ar = rand(t57020_ar)
            t57022_ar = ((l56956_PUSH_EXISTS_CONV))(l56976_baseconv)
            l57023_th3 = (((((t431_g))(l57014_n))(t6052_g))(t57022_ar))(t57021_ar)
            t57024_ar = TRANS(l57019_th2, l57023_th3)
            t57025_ar = ((t5977_g))(t56977_cell[])
            t56983_tryr = t6333_g(t57025_ar, t57024_ar)
        catch t57026_exn
            if !(t57026_exn isa MLException); rethrow(); end
            t56984_tryd = false
            if !t56984_tryd
                if ((t57026_exn) isa HolError)
                    t56983_tryr = REFL(t56978_a)
                    t56984_tryd = true
                end
            end
            if !t56984_tryd; rethrow(); end
        end
    return t56983_tryr
end
    l57027_UNWIND_CONV = t56977_cell[]
    t57028_ar = t11246_g(t6262_g, PCons(t11533_g, NIL))
    t57029_ar = ((t6839_g))(t11452_g)
    t57030_c = ((t6490_g))(t57029_ar)
    t57031_ar = PCons(t57030_c, PCons(t11544_g, NIL))
    t57032_ar = t11246_g(t6262_g, t57031_ar)
    t57033_ar = t11246_g(t282_g, PCons(l56927_pth_2, NIL))
    t57034_ar = (((t5919_g))(t57033_ar))(l56966_BREAK_CONS_CONV)
    t57035_ar = ((l56956_PUSH_EXISTS_CONV))(t57034_ar)
    t57036_ar = ((t5966_g))(t5839_g)
    t57037_ar = (((t5919_g))(t57036_ar))(t5839_g)
    t57038_ar = ((t6052_g))(t57037_ar)
    t57039_ar = (((t5919_g))(t57038_ar))(t57035_ar)
    t57040_ar = (((t5919_g))(t57039_ar))(l57027_UNWIND_CONV)
    t57041_ar = (((t5919_g))(t57040_ar))(t57032_ar)
    t57042_ar = (((t5919_g))(t57041_ar))(t57028_ar)
    t57043_ar = ((t5990_g))(t57042_ar)
    t57044_ar = ((t5966_g))(t57043_ar)
    t57045_ar = t11246_g(t282_g, PCons(l56921_pth_1, NIL))
    l57046_MATCH_SEQPATTERN_CONV = (((t5919_g))(t57045_ar))(t57044_ar)
    l57077_MATCH_ONEPATTERN_CONV = (t57047_a) -> begin
    @nospecialize t57047_a
        l57048_th1 = ((((t11246_g))(t282_g))(PCons(l56931_pth_3, NIL)))(t57047_a)
        t57049_ar = concl(l57048_th1)
        t57050_ar = rand(t57049_ar)
        t57051_ar = ((t5817_g))(t57050_ar)
        t57052_ar = rand(t57051_ar)
        l57053_tm_ = t1812_g(t57052_ar)
        t57054_ar = t11246_g(t6262_g, PCons(t11533_g, NIL))
        t57055_ar = ((t6839_g))(t11452_g)
        t57056_c = ((t6490_g))(t57055_ar)
        t57057_ar = PCons(t57056_c, PCons(t11544_g, NIL))
        t57058_ar = t11246_g(t6262_g, t57057_ar)
        t57059_ar = ((t5977_g))(l56966_BREAK_CONS_CONV)
        t57060_ar = t11246_g(t282_g, PCons(l56937_pth_4, NIL))
        t57061_ar = (((t5919_g))(t57060_ar))(t57059_ar)
        t57062_ar = ((t56942_cell[]))(t57061_ar)
        t57063_ar = (((t5919_g))(t57062_ar))(l57027_UNWIND_CONV)
        t57064_ar = (((t5919_g))(t57063_ar))(t57058_ar)
        l57065_th2 = t5919_g(t57064_ar, t57054_ar, l57053_tm_)
        l57070_conv = (t57066_a) -> begin
    @nospecialize t57066_a
            t57067_ar = concl(l57065_th2)
            t57068_ar = ((t5817_g))(t57067_ar)
            t57069_ifr = nothing
            if (ml_eq(t57066_a, t57068_ar))
                t57069_ifr = l57065_th2
            else
                t57069_ifr = t266_g(nothing)
            end
    return t57069_ifr
end
        t57071_ar = ((t6052_g))(l57070_conv)
        t57072_ar = ((t6052_g))(l57070_conv)
        t57073_ar = ((t5977_g))(t57072_ar)
        t57074_ar = (((t5991_g))(t57073_ar))(t57071_ar)
        t57075_ar = ((t5966_g))(t57074_ar)
        t57076_ar = ((t5977_g))(t57075_ar)
    return t6333_g(t57076_ar, l57048_th1)
end
    t57078_ar = t11246_g(t282_g, PCons(t13940_g, NIL))
    l57079_MATCH_SEQPATTERN_CONV_TRIV = (((t5919_g))(l57046_MATCH_SEQPATTERN_CONV))(t57078_ar)
    t57080_ar = t11246_g(t5964_g, PCons(t13940_g, NIL))
    l57081_MATCH_SEQPATTERN_CONV_GEN = (((t5919_g))(l57046_MATCH_SEQPATTERN_CONV))(t57080_ar)
    t57082_ar = t11246_g(t282_g, PCons(l56941_pth_5, NIL))
    l57083_MATCH_ONEPATTERN_CONV_TRIV = (((t5919_g))(l57077_MATCH_ONEPATTERN_CONV))(t57082_ar)
    t57084_ar = t11246_g(t5964_g, PCons(l56915_pth_0, PCons(l56941_pth_5, NIL)))
    l57085_MATCH_ONEPATTERN_CONV_GEN = (((t5919_g))(l57077_MATCH_ONEPATTERN_CONV))(t57084_ar)
    t57086_tp = t5809_g("_FUNCTION (\\y z. P y z) x")
    t57087_tp = (t57086_tp, l57083_MATCH_ONEPATTERN_CONV_TRIV)
    t57088_c = ("FUN_ONEPATTERN_CONV", t57087_tp)
    t57089_c = PCons(t57088_c, NIL)
    t57090_tp = t5809_g("_MATCH x (\\y z. P y z)")
    t57091_tp = (t57090_tp, l57083_MATCH_ONEPATTERN_CONV_TRIV)
    t57092_c = ("MATCH_ONEPATTERN_CONV", t57091_tp)
    t57093_c = PCons(t57092_c, t57089_c)
    t57094_tp = t5809_g("_FUNCTION (_SEQPATTERN r s) x")
    t57095_tp = (t57094_tp, l57079_MATCH_SEQPATTERN_CONV_TRIV)
    t57096_c = ("FUN_SEQPATTERN_CONV", t57095_tp)
    t57097_c = PCons(t57096_c, t57093_c)
    t57098_tp = t5809_g("_MATCH x (_SEQPATTERN r s)")
    t57099_tp = (t57098_tp, l57079_MATCH_SEQPATTERN_CONV_TRIV)
    t57100_c = ("MATCH_SEQPATTERN_CONV", t57099_tp)
    t57101_ar = PCons(t57100_c, t57097_c)
    t57102_disc = t878_g(t11215_g, t57101_ar)
    t57103_tp = (((t5930_g))(l57081_MATCH_SEQPATTERN_CONV_GEN))(l57085_MATCH_ONEPATTERN_CONV_GEN)
    t57104_tp = ((t5953_g))(l57027_UNWIND_CONV)
    t57105_lv = (t57104_tp, t57103_tp)
    l57106_UNWIND_CONV = getfield((t57105_lv), 1)
    l57107_MATCH_CONV = getfield((t57105_lv), 2)
    (l57106_UNWIND_CONV, l57107_MATCH_CONV)
end
const t57108_g = getfield(t56906_initres, 1)
const t57109_g = getfield(t56906_initres, 2)
# source ind_types.ml:2054:1504946
const t57110_g = let
    l57111_econv = ((t10225_g))(t11663_g)
    t57112_cell = MLRef(nothing)
    t57112_cell[] = (t57113_a) -> begin
    @nospecialize t57113_a
        return (t57114_a) -> begin
    @nospecialize t57114_a
            t57115_tryr = nothing
            try
                t57117_ar = ((t57112_cell[]))(t57113_a)
                t57118_ar = ((t6052_g))(t57117_ar)
                t57115_tryr = t5919_g(l57111_econv, t57118_ar, t57114_a)
            catch t57119_exn
                if !(t57119_exn isa MLException); rethrow(); end
                t57116_tryd = false
                if !t57116_tryd
                    if ((t57119_exn) isa HolError)
                        t57115_tryr = ((t57113_a))(t57114_a)
                        t57116_tryd = true
                    end
                end
                if !t57116_tryd; rethrow(); end
            end
    return t57115_tryr
end
end
    l57120_PUSH_FORALL_CONV = t57112_cell[]
    t57121_ar = t5809_g("(!x. a = x ==> q x) <=> q a")
    t57122_c = t17440_g(NIL, t57121_ar)
    t57123_c = PCons(t57122_c, NIL)
    t57124_ar = t5809_g("(!x. x = a ==> q x) <=> q a")
    t57125_c = t17440_g(NIL, t57124_ar)
    t57126_c = PCons(t57125_c, t57123_c)
    t57127_ar = t5809_g("(!x. a = x /\\ p x ==> q x) <=> (p a ==> q a)")
    t57128_c = t17440_g(NIL, t57127_ar)
    t57129_c = PCons(t57128_c, t57126_c)
    t57130_ar = t5809_g("(!x. x = a /\\ p x ==> q x) <=> (p a ==> q a)")
    t57131_c = t17440_g(NIL, t57130_ar)
    t57132_ar = PCons(t57131_c, t57129_c)
    l57133_baseconv = t11246_g(t282_g, t57132_ar)
    t57134_cell = MLRef(nothing)
    t57134_cell[] = (t57135_a) -> begin
    @nospecialize t57135_a
        t57136_tryr = nothing
        try
            t57138_lv = ((t2146_g))(t57135_a)
            l57139_avs = getfield((t57138_lv), 1)
            l57140_bod = getfield((t57138_lv), 2)
            t57141_lv = ((t2143_g))(l57140_bod)
            l57142_ant = getfield((t57141_lv), 1)
            l57143_con = getfield((t57141_lv), 2)
            l57144_eqs = ((t2141_g))(l57142_ant)
            l57159_eq = t684_g((t57145_a) -> begin
    @nospecialize t57145_a
                t57146_bl = is_eq(t57145_a)
                t57147_br = false
                if t57146_bl
                    t57148_lv = dest_eq(t57145_a)
                    l57149_l = getfield((t57148_lv), 1)
                    l57150_r = getfield((t57148_lv), 2)
                    t57151_bl = t764_g(l57149_l, l57139_avs)
                    t57152_br = false
                    if t57151_bl
                        t57153_ar = t2027_g(l57149_l, l57150_r)
                        t57152_br = ml_not(t57153_ar)
                    end
                    t57154_bl = t57152_br
                    t57155_br = true
                    if !(t57154_bl)
                        t57156_bl = t764_g(l57150_r, l57139_avs)
                        t57157_br = false
                        if t57156_bl
                            t57158_ar = t2027_g(l57150_r, l57149_l)
                            t57157_br = ml_not(t57158_ar)
                        end
                        t57155_br = t57157_br
                    end
                    t57147_br = t57155_br
                end
    return t57147_br
end, l57144_eqs)
            t57160_lv = dest_eq(l57159_eq)
            l57161_l = getfield((t57160_lv), 1)
            l57162_r = getfield((t57160_lv), 2)
            t57163_bl = t764_g(l57161_l, l57139_avs)
            t57164_br = false
            if t57163_bl
                t57165_ar = t2027_g(l57161_l, l57162_r)
                t57164_br = ml_not(t57165_ar)
            end
            t57166_ifr = nothing
            if (t57164_br)
                t57166_ifr = l57161_l
            else
                t57166_ifr = l57162_r
            end
            l57167_v = t57166_ifr
            t57168_c = t796_g(l57144_eqs, PCons(l57159_eq, NIL))
            l57169_cjs_ = PCons(l57159_eq, t57168_c)
            t57170_ar = ((t374_g))(l57139_avs)
            t57171_ar = t752_g(l57167_v, t57170_ar)
            t57172_ar = ml_iadd(1, t57171_ar)
            t57173_ar = ((t632_g))(l57139_avs)
            l57174_n = ml_isub(t57173_ar, t57172_ar)
            t57175_tp = ((t6506_g))(l57169_cjs_)
            t57176_ar = (l57142_ant, t57175_tp)
            t57177_ar = mk_eq(t57176_ar)
            l57178_th1 = ((t14376_g))(t57177_ar)
            t57179_ar = rator(l57140_bod)
            t57180_ar = rator(t57179_ar)
            t57181_ar = (((t5853_g))(t57180_ar))(l57178_th1)
            l57182_th2 = t5860_g(t57181_ar, l57143_con)
            l57183_th3 = t450_g(t7328_g, l57139_avs, l57182_th2)
            t57184_ar = concl(l57183_th3)
            t57185_ar = rand(t57184_ar)
            t57186_ar = ((l57120_PUSH_FORALL_CONV))(l57133_baseconv)
            l57187_th4 = (((((t431_g))(l57174_n))(t6052_g))(t57186_ar))(t57185_ar)
            t57188_ar = TRANS(l57183_th3, l57187_th4)
            t57189_ar = ((t5977_g))(t57134_cell[])
            t57136_tryr = t6333_g(t57189_ar, t57188_ar)
        catch t57190_exn
            if !(t57190_exn isa MLException); rethrow(); end
            t57137_tryd = false
            if !t57137_tryd
                if ((t57190_exn) isa HolError)
                    t57136_tryr = REFL(t57135_a)
                    t57137_tryd = true
                end
            end
            if !t57137_tryd; rethrow(); end
        end
    return t57136_tryr
end
    t57134_cell[]
end
# source ind_types.ml:2096:1506911
const t57191_g = let
    l57197_conv = (t57192_a) -> begin
    @nospecialize t57192_a
        t57193_tryr = nothing
        try
            t57195_ar = ml_deref(t55778_g)
            t57193_tryr = t10454_g(t57195_ar, t57192_a)
        catch t57196_exn
            if !(t57196_exn isa MLException); rethrow(); end
            t57194_tryd = false
            if !t57194_tryd
                if ((t57196_exn) isa HolError)
                    t57193_tryr = ((((t11246_g))(t282_g))(PCons(t41022_g, NIL)))(t57192_a)
                    t57194_tryd = true
                end
            end
            if !t57194_tryd; rethrow(); end
        end
    return t57193_tryr
end
    l57198_known = ml_ref((0, NIL))
    l57231_constructors = (t57199_a) -> begin
    @nospecialize t57199_a
        t57200_ar = ml_deref(t14241_g)
        l57203_tys = t640_g((t57201_a) -> begin
    @nospecialize t57201_a
            l57202_s = getfield((t57201_a), 1)
    return ml_neq(l57202_s, "bool")
end, t57200_ar)
        t57204_ar = ((t632_g))(l57203_tys)
        t57205_ar = ml_deref(l57198_known)
        t57206_ar = ml_fst(t57205_ar)
        t57207_ifr = nothing
        if (ml_eq(t57206_ar, t57204_ar))
            t57208_ar = ml_deref(l57198_known)
            t57207_ifr = ml_snd(t57208_ar)
        else
            l57227_cs = t450_g((t57209_a) -> begin
    @nospecialize t57209_a
                l57210_rth = getfield((getfield((t57209_a), 2)), 3)
                t57211_ar = concl(l57210_rth)
                t57212_ar = ((t2146_g))(t57211_ar)
                t57213_ar = ml_snd(t57212_ar)
                t57214_ar = ((t2149_g))(t57213_ar)
                t57215_ar = ml_snd(t57214_ar)
                l57216_cls = ((t2141_g))(t57215_ar)
    return (((t450_g))((t57217_a) -> begin
    @nospecialize t57217_a
                    return (t57218_a) -> begin
    @nospecialize t57218_a
                        t57219_ar = ((t2146_g))(t57217_a)
                        t57220_ar = ml_snd(t57219_ar)
                        t57221_ar = ((t5817_g))(t57220_ar)
                        t57222_ar = rand(t57221_ar)
                        t57223_scrut = t441_g(rator, t57222_ar)
                        t57224_m = nothing
                        t57225_md = false
                        if !t57225_md
                            l57226_c = nothing
                            if ((t57223_scrut) isa Constant)
                                l57226_c = getfield((t57223_scrut), :name)
                                t57224_m = t777_g(l57226_c, t57218_a)
                                t57225_md = true
                            end
                        end
                        if !t57225_md
                            t57224_m = t57218_a
                            t57225_md = true
                        end
                        if !t57225_md
                            throw(Match_failure("ind_types.ml", 2108, 8))
                        end
    return t57224_m
end
end))(l57216_cls)
end, l57203_tys, PCons(",", NIL))
            t57228_tp = ((t632_g))(l57203_tys)
            t57229_ar = (t57228_tp, l57227_cs)
            t57230_disc = ml_assign!(l57198_known, t57229_ar)
            t57207_ifr = l57227_cs
        end
    return t57207_ifr
end
    (t57232_a) -> begin
    @nospecialize t57232_a
        return (t57233_a) -> begin
    @nospecialize t57233_a
            l57234_cs = ((l57231_constructors))(nothing)
            t57235_cell = MLRef(nothing)
            t57235_cell[] = (t57236_a) -> begin
    @nospecialize t57236_a
                return (t57237_a) -> begin
    @nospecialize t57237_a
                    t57238_scrut = t57236_a
                    t57239_m = nothing
                    t57240_md = false
                    if !t57240_md
                        if ((t57238_scrut) isa Application)
                            t57241_lv = ((t1829_g))(t57236_a)
                            l57242_h = getfield((t57241_lv), 1)
                            l57243_args = getfield((t57241_lv), 2)
                            l57244_acc_ = t450_g(t57235_cell[], l57243_args, t57237_a)
                            t57245_scrut = l57242_h
                            t57246_m = nothing
                            t57247_md = false
                            if !t57247_md
                                l57248_c = nothing
                                if ((t57245_scrut) isa Constant)
                                    l57248_c = getfield((t57245_scrut), :name)
                                    if (t764_g(l57248_c, l57234_cs))
                                        t57246_m = t777_g(t57236_a, l57244_acc_)
                                        t57247_md = true
                                    end
                                end
                            end
                            if !t57247_md
                                t57246_m = l57244_acc_
                                t57247_md = true
                            end
                            if !t57247_md
                                throw(Match_failure("ind_types.ml", 2119, 10))
                            end
                            t57239_m = t57246_m
                            t57240_md = true
                        end
                    end
                    if !t57240_md
                        l57249_c = nothing
                        if ((t57238_scrut) isa Constant)
                            l57249_c = getfield((t57238_scrut), :name)
                            if (t764_g(l57249_c, l57234_cs))
                                t57239_m = t777_g(t57236_a, t57237_a)
                                t57240_md = true
                            end
                        end
                    end
                    if !t57240_md
                        t57239_m = t57237_a
                        t57240_md = true
                    end
                    if !t57240_md
                        throw(Match_failure("ind_types.ml", 2115, 6))
                    end
    return t57239_m
end
end
            t57250_ar = t450_g(t57235_cell[], t57233_a, NIL)
            l57261_classes = t450_g((t57251_a) -> begin
    @nospecialize t57251_a
                return (t57252_a) -> begin
    @nospecialize t57252_a
                    l57253_r = ((t57232_a))(t57251_a)
                    t57254_tryr = nothing
                    try
                        l57256_l = t816_g(l57253_r, t57252_a)
                        t57259_c = t640_g((t57257_a) -> begin
    @nospecialize t57257_a
                            l57258_r_ = getfield((t57257_a), 1)
    return ml_neq(l57258_r_, l57253_r)
end, t57252_a)
                        t57254_tryr = PCons((l57253_r, PCons(t57251_a, l57256_l)), t57259_c)
                    catch t57260_exn
                        if !(t57260_exn isa MLException); rethrow(); end
                        t57255_tryd = false
                        if !t57255_tryd
                            if ((t57260_exn) isa HolError)
                                t57254_tryr = PCons((l57253_r, PCons(t57251_a, NIL)), t57252_a)
                                t57255_tryd = true
                            end
                        end
                        if !t57255_tryd; rethrow(); end
                    end
    return t57254_tryr
end
end, t57250_ar, NIL)
            t57262_cell = MLRef(nothing)
            t57262_cell[] = (t57263_a) -> begin
    @nospecialize t57263_a
                return (t57264_a) -> begin
    @nospecialize t57264_a
                    t57265_scrut = t57263_a
                    t57266_m = nothing
                    t57267_md = false
                    if !t57267_md
                        if ((t57265_scrut) isa PNil)
                            t57266_m = t57264_a
                            t57267_md = true
                        end
                    end
                    if !t57267_md
                        l57269_u = nothing
                        l57268_rest = nothing
                        if ((t57265_scrut) isa PCons)
                            l57269_u = getfield((t57265_scrut), :head)
                            l57268_rest = getfield((t57265_scrut), :tail)
                            t57293_ar = t450_g((t57270_a) -> begin
    @nospecialize t57270_a
                                return (t57271_a) -> begin
    @nospecialize t57271_a
                                    t57272_tryr = nothing
                                    try
                                        l57274_eq = mk_eq((l57269_u, t57270_a))
                                        t57275_ar = ASSUME(l57274_eq)
                                        t57276_ar = ((l57197_conv))(l57274_eq)
                                        l57277_th = EQ_MP(t57276_ar, t57275_ar)
                                        t57278_ar = concl(l57277_th)
                                        t57279_bl = is_eq(t57278_ar)
                                        t57280_br = true
                                        if !(t57279_bl)
                                            t57281_ar = concl(l57277_th)
                                            t57280_br = ((t2139_g))(t57281_ar)
                                        end
                                        t57282_ifr = nothing
                                        if (t57280_br)
                                            t57283_ar = ((t6609_g))(l57277_th)
                                            t57291_ar = t640_g((t57284_a) -> begin
    @nospecialize t57284_a
                                                t57285_ar = concl(t57284_a)
                                                t57286_lv = dest_eq(t57285_ar)
                                                l57287_l = getfield((t57286_lv), 1)
                                                l57288_r = getfield((t57286_lv), 2)
                                                t57289_ar = ((t57232_a))(l57288_r)
                                                t57290_ar = ((t57232_a))(l57287_l)
    return ml_neq(t57290_ar, t57289_ar)
end, t57283_ar)
                                            t57282_ifr = ml_append_list(t57291_ar, t57271_a)
                                        else
                                            t57282_ifr = PCons(l57277_th, t57271_a)
                                        end
                                        t57272_tryr = t57282_ifr
                                    catch t57292_exn
                                        if !(t57292_exn isa MLException); rethrow(); end
                                        t57273_tryd = false
                                        if !t57273_tryd
                                            if ((t57292_exn) isa HolError)
                                                t57272_tryr = t57271_a
                                                t57273_tryd = true
                                            end
                                        end
                                        if !t57273_tryd; rethrow(); end
                                    end
    return t57272_tryr
end
end, l57268_rest, t57264_a)
                            t57266_m = (((t57262_cell[]))(l57268_rest))(t57293_ar)
                            t57267_md = true
                        end
                    end
                    if !t57267_md
                        throw(Match_failure("ind_types.ml", 2130, 6))
                    end
    return t57266_m
end
end
            l57297_ths = t450_g((t57294_a) -> begin
    @nospecialize t57294_a
                l57295_l = getfield((t57294_a), 2)
                return (t57296_a) -> begin
    @nospecialize t57296_a
    return (((t57262_cell[]))(l57295_l))(t57296_a)
end
end, l57261_classes, NIL)
            t57298_tryr = nothing
            try
                t57303_c = t684_g((t57300_a) -> begin
    @nospecialize t57300_a
                    t57301_ar = concl(t57300_a)
                    t57302_ar = is_eq(t57301_ar)
    return ml_not(t57302_ar)
end, l57297_ths)
                t57298_tryr = PCons(t57303_c, NIL)
            catch t57304_exn
                if !(t57304_exn isa MLException); rethrow(); end
                t57299_tryd = false
                if !t57299_tryd
                    if ((t57304_exn) isa HolError)
                        t57298_tryr = l57297_ths
                        t57299_tryd = true
                    end
                end
                if !t57299_tryd; rethrow(); end
            end
    return t57298_tryr
end
end
end
# source ind_types.ml:2144:1508888
const t57305_evalres = let
    t57306_ar = ml_deref(t40576_g)
    t57307_ar = ml_append_list(t57306_ar, PCons(("constructors", t57191_g), NIL))
    t57308_d = ml_assign!(t40576_g, t57307_ar)
    nothing
end
# source ind_types.ml:2146:1508978
