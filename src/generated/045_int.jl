# Generated from HOL Light source `int.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source int.ml:20:1829120
const t71031_g = let
    t71032_ar = t5809_g("integer(x) <=> ?n. abs(x) = &n")
    ((t41122_g))(t71032_ar)
end
# source int.ml:23:1829187
const t71033_g = let
    t71034_ar = t11320_g(PCons(t71031_g, NIL))
    t71035_ar = (((t8548_g))(t71034_ar))(t8963_g)
    t71036_ar = (((t8548_g))(t71035_ar))(t8903_g)
    t71037_tp = (((t8548_g))(t71036_ar))(t69281_g)
    t71038_tp = t5809_g("integer(x) <=> ?n. x = &n \\/ x = -- &n")
    t71039_ar = (t71038_tp, t71037_tp)
    t9927_g(t71039_ar)
end
# source int.ml:31:1829568
const t71040_g = let
    t71041_c = ((t6377_g))(t11583_g)
    t71042_c = PCons(t71041_c, NIL)
    t71043_c = PCons(t11681_g, t71042_c)
    t71044_c = PCons(t63056_g, t71043_c)
    t71045_ar = PCons(t71033_g, t71044_c)
    t71046_ar = t11320_g(t71045_ar)
    t71047_ar = t5809_g("&0")
    t71048_ar = ((t9224_g))(t71047_ar)
    t71049_tp = (((t8548_g))(t71048_ar))(t71046_ar)
    t71050_tp = t5809_g("?x. integer x")
    t71051_ar = (t71050_tp, t71049_tp)
    t71052_ar = t9927_g(t71051_ar)
    t13641_g("int", ("int_of_real", "real_of_int"), t71052_ar)
end
# source int.ml:36:1829774
const t71053_initres = let
    t71054_ar = ((t6576_g))(t71040_g)
    t71055_tp = ((t6839_g))(t71054_ar)
    t71056_ar = ((t6550_g))(t71040_g)
    t71057_tp = ((t6839_g))(t71056_ar)
    t71058_lv = (t71057_tp, t71055_tp)
    l71059_int_abstr = getfield((t71058_lv), 1)
    l71060_int_rep = getfield((t71058_lv), 2)
    (l71059_int_abstr, l71060_int_rep)
end
const t71061_g = getfield(t71053_initres, 1)
const t71062_g = getfield(t71053_initres, 2)
# source int.ml:39:1829863
const t71063_g = let
    t71064_c = ((t6377_g))(t71033_g)
    t71065_ar = PCons(t71064_c, PCons(t71062_g, PCons(t71061_g, NIL)))
    t71066_tp = t11320_g(t71065_ar)
    t71067_tp = t5809_g("!i. ?n. (real_of_int i = &n) \\/ (real_of_int i = --(&n))")
    t71068_ar = (t71067_tp, t71066_tp)
    t9927_g(t71068_ar)
end
# source int.ml:43:1830001
const t71069_g = let
    t71070_tp = t17435_g(PCons(t71040_g, NIL))
    t71071_tp = t5809_g("!x. integer(real_of_int x)")
    t71072_ar = (t71071_tp, t71070_tp)
    t9927_g(t71072_ar)
end
# source int.ml:51:1830333
const t71073_g = let
    t71074_tp = ((t40967_g))(PCons(t71061_g, NIL))
    t71075_tp = t5809_g("!x y. (x = y) <=> (real_of_int x = real_of_int y)")
    t71076_ar = (t71075_tp, t71074_tp)
    t9927_g(t71076_ar)
end
# source int.ml:59:1830673
const t71077_evalres = let
    t71078_tp = t5809_g("int_of_num:num->int")
    t71079_c = ("&", t71078_tp)
    t71080_c = PCons(t71079_c, NIL)
    t71081_tp = t5809_g("int_min:int->int->int")
    t71082_c = ("min", t71081_tp)
    t71083_c = PCons(t71082_c, t71080_c)
    t71084_tp = t5809_g("int_max:int->int->int")
    t71085_c = ("max", t71084_tp)
    t71086_c = PCons(t71085_c, t71083_c)
    t71087_tp = t5809_g("int_abs:int->int")
    t71088_c = ("abs", t71087_tp)
    t71089_c = PCons(t71088_c, t71086_c)
    t71090_tp = t5809_g("int_pow:int->num->int")
    t71091_c = ("pow", t71090_tp)
    t71092_c = PCons(t71091_c, t71089_c)
    t71093_tp = t5809_g("int_neg:int->int")
    t71094_c = ("--", t71093_tp)
    t71095_c = PCons(t71094_c, t71092_c)
    t71096_tp = t5809_g("int_ge:int->int->bool")
    t71097_c = (">=", t71096_tp)
    t71098_c = PCons(t71097_c, t71095_c)
    t71099_tp = t5809_g("int_gt:int->int->bool")
    t71100_c = (">", t71099_tp)
    t71101_c = PCons(t71100_c, t71098_c)
    t71102_tp = t5809_g("int_le:int->int->bool")
    t71103_c = ("<=", t71102_tp)
    t71104_c = PCons(t71103_c, t71101_c)
    t71105_tp = t5809_g("int_lt:int->int->bool")
    t71106_c = ("<", t71105_tp)
    t71107_c = PCons(t71106_c, t71104_c)
    t71108_tp = t5809_g("int_mul:int->int->int")
    t71109_c = ("*", t71108_tp)
    t71110_c = PCons(t71109_c, t71107_c)
    t71111_tp = t5809_g("int_sub:int->int->int")
    t71112_c = ("-", t71111_tp)
    t71113_c = PCons(t71112_c, t71110_c)
    t71114_tp = t5809_g("int_add:int->int->int")
    t71115_c = ("+", t71114_tp)
    t71116_ar = PCons(t71115_c, t71113_c)
    t71117_d = t878_g(t4108_g, t71116_ar)
    nothing
end
# source int.ml:68:1831093
function t71118_g(t71119_a)
    @nospecialize t71119_a
    t71120_ar = mk_type(("int", NIL))
    return t4132_g(t71120_ar)
end
# source int.ml:74:1831399
const t71121_g = let
    t71122_ar = t5809_g("x <= y <=> (real_of_int x) <= (real_of_int y)")
    ((t41122_g))(t71122_ar)
end
# source int.ml:77:1831480
const t71123_g = let
    t71124_ar = t5809_g("x < y <=> (real_of_int x) < (real_of_int y)")
    ((t41122_g))(t71124_ar)
end
# source int.ml:80:1831559
const t71125_g = let
    t71126_ar = t5809_g("x >= y <=> (real_of_int x) >= (real_of_int y)")
    ((t41122_g))(t71126_ar)
end
# source int.ml:83:1831640
const t71127_g = let
    t71128_ar = t5809_g("x > y <=> (real_of_int x) > (real_of_int y)")
    ((t41122_g))(t71128_ar)
end
# source int.ml:86:1831719
const t71129_g = let
    t71130_ar = t5809_g("&n = int_of_real(real_of_num n)")
    ((t41122_g))(t71130_ar)
end
# source int.ml:89:1831790
const t71131_g = let
    t71132_c = ((t6377_g))(t11583_g)
    t71133_c = PCons(t71132_c, NIL)
    t71134_c = PCons(t11681_g, t71133_c)
    t71135_ar = PCons(t63056_g, t71134_c)
    t71136_ar = t11320_g(t71135_ar)
    t71137_c = ((t6377_g))(t71062_g)
    t71138_c = PCons(t71137_c, PCons(t71033_g, NIL))
    t71139_ar = PCons(t71129_g, t71138_c)
    t71140_ar = t11320_g(t71139_ar)
    t71141_tp = (((t8548_g))(t71140_ar))(t71136_ar)
    t71142_tp = t5809_g("!n. real_of_int(int_of_num n) = real_of_num n")
    t71143_ar = (t71142_tp, t71141_tp)
    t9927_g(t71143_ar)
end
# source int.ml:94:1831987
const t71144_g = let
    t71145_ar = t5809_g("--i = int_of_real(--(real_of_int i))")
    ((t41122_g))(t71145_ar)
end
# source int.ml:97:1832059
const t71146_g = let
    t71147_c = ((t6377_g))(t11583_g)
    t71148_c = PCons(t71147_c, NIL)
    t71149_c = PCons(t63056_g, t71148_c)
    t71150_c = PCons(t65641_g, t71149_c)
    t71151_c = PCons(t11681_g, t71150_c)
    t71152_ar = PCons(t63769_g, t71151_c)
    t71153_ar = ((t11330_g))(t71152_ar)
    t71154_ar = t5809_g("x:int")
    t71155_ar = (((t6794_g))(t71154_ar))(t71063_g)
    t71156_ar = ((t9517_g))(t71155_ar)
    t71157_c = ((t6377_g))(t71062_g)
    t71158_c = PCons(t71157_c, PCons(t71033_g, NIL))
    t71159_ar = PCons(t71144_g, t71158_c)
    t71160_ar = t11320_g(t71159_ar)
    t71161_ar = (((t8548_g))(t71160_ar))(t9225_g)
    t71162_ar = (((t8548_g))(t71161_ar))(t71156_ar)
    t71163_tp = (((t8548_g))(t71162_ar))(t71153_ar)
    t71164_tp = t5809_g("!x. real_of_int(int_neg x) = --(real_of_int x)")
    t71165_ar = (t71164_tp, t71163_tp)
    t9927_g(t71165_ar)
end
# source int.ml:104:1832351
const t71166_g = let
    t71167_ar = t5809_g("x + y = int_of_real((real_of_int x) + (real_of_int y))")
    ((t41122_g))(t71167_ar)
end
# source int.ml:107:1832441
const t71168_g = let
    t71169_c = ((t6377_g))(t11583_g)
    t71170_c = PCons(t71169_c, NIL)
    t71171_c = PCons(t63056_g, t71170_c)
    t71172_c = PCons(t63058_g, t71171_c)
    t71173_c = PCons(t65641_g, t71172_c)
    t71174_c = ((t6377_g))(t63781_g)
    t71175_c = PCons(t71174_c, t71173_c)
    t71176_ar = PCons(t11681_g, t71175_c)
    t71177_ar = t11320_g(t71176_ar)
    t71178_ar = t5809_g("d:num")
    t71179_ar = ((t9224_g))(t71178_ar)
    t71180_ar = (((t8548_g))(t71179_ar))(t69281_g)
    t71181_ar = t8572_g(t71180_ar)
    t71182_c = ((t6377_g))(t63058_g)
    t71183_ar = PCons(t71182_c, PCons(t11684_g, PCons(t63781_g, NIL)))
    t71184_ar = t11320_g(t71183_ar)
    t71185_ar = t5809_g("d:num")
    t71186_ar = (((t9480_g))(t71185_ar))(t8981_g)
    t71187_ar = t9477_g(t71186_ar)
    t71188_ar = t11320_g(PCons(t44253_g, NIL))
    t71189_c = t5809_g("n:num")
    t71190_c = PCons(t71189_c, NIL)
    t71191_c = t5809_g("m:num")
    t71192_ar = PCons(t71191_c, t71190_c)
    t71193_ar = t6823_g(t71192_ar, t44109_g)
    t71194_ar = (((t9476_g))(t9046_g))(t71193_ar)
    t71195_c = ((t6377_g))(t11583_g)
    t71196_ar = PCons(t71195_c, NIL)
    t71197_ar = t11320_g(t71196_ar)
    t71198_ar = ((t11330_g))(PCons(t63058_g, PCons(t63056_g, PCons(t11681_g, NIL))))
    t71199_ar = t5809_g("y:int")
    t71200_ar = (((t6794_g))(t71199_ar))(t71063_g)
    t71201_ar = t5809_g("n:num")
    t71202_ar = t9480_g(t71201_ar, t9309_g, t71200_ar)
    t71203_ar = t5809_g("x:int")
    t71204_ar = (((t6794_g))(t71203_ar))(t71063_g)
    t71205_ar = t5809_g("m:num")
    t71206_ar = t9480_g(t71205_ar, t9309_g, t71204_ar)
    t71207_ar = ((t8574_g))(t9225_g)
    t71208_c = ((t6377_g))(t71062_g)
    t71209_c = PCons(t71208_c, PCons(t71033_g, NIL))
    t71210_ar = PCons(t71166_g, t71209_c)
    t71211_ar = t11320_g(t71210_ar)
    t71212_ar = (((t8548_g))(t71211_ar))(t71207_ar)
    t71213_ar = (((t8548_g))(t71212_ar))(t71206_ar)
    t71214_ar = (((t8548_g))(t71213_ar))(t71202_ar)
    t71215_ar = (((t8548_g))(t71214_ar))(t71198_ar)
    t71216_ar = (((t8548_g))(t71215_ar))(t71197_ar)
    t71217_ar = (((t8548_g))(t71216_ar))(t71194_ar)
    t71218_ar = (((t8548_g))(t71217_ar))(t71188_ar)
    t71219_ar = (((t8548_g))(t71218_ar))(t71187_ar)
    t71220_ar = (((t8548_g))(t71219_ar))(t71184_ar)
    t71221_ar = (((t8548_g))(t71220_ar))(t71181_ar)
    t71222_tp = (((t8548_g))(t71221_ar))(t71177_ar)
    t71223_tp = t5809_g("!x y. real_of_int(x + y) = (real_of_int x) + (real_of_int y)")
    t71224_ar = (t71223_tp, t71222_tp)
    t9927_g(t71224_ar)
end
# source int.ml:121:1833240
const t71225_g = let
    t71226_ar = t5809_g("x - y = int_of_real(real_of_int x - real_of_int y)")
    ((t41122_g))(t71226_ar)
end
# source int.ml:124:1833327
const t71227_g = let
    t71228_ar = t11320_g(PCons(t71061_g, NIL))
    t71229_c = ((t6377_g))(t71168_g)
    t71230_c = PCons(t71229_c, NIL)
    t71231_c = ((t6377_g))(t71146_g)
    t71232_c = PCons(t71231_c, t71230_c)
    t71233_c = PCons(t63116_g, t71232_c)
    t71234_ar = PCons(t71225_g, t71233_c)
    t71235_ar = t11320_g(t71234_ar)
    t71236_tp = (((t8548_g))(t71235_ar))(t71228_ar)
    t71237_tp = t5809_g("!x y. real_of_int(x - y) = (real_of_int x) - (real_of_int y)")
    t71238_ar = (t71237_tp, t71236_tp)
    t9927_g(t71238_ar)
end
# source int.ml:129:1833517
const t71239_g = let
    t71240_ar = t5809_g("x * y = int_of_real ((real_of_int x) * (real_of_int y))")
    ((t41122_g))(t71240_ar)
end
# source int.ml:132:1833609
const t71241_g = let
    t71242_c = ((t6377_g))(t11583_g)
    t71243_c = PCons(t71242_c, NIL)
    t71244_c = PCons(t63056_g, t71243_c)
    t71245_ar = PCons(t65641_g, t71244_c)
    t71246_ar = t11320_g(t71245_ar)
    t71247_ar = t11320_g(PCons(t63777_g, PCons(t63773_g, PCons(t63769_g, PCons(t63059_g, NIL)))))
    t71248_ar = ((t11330_g))(PCons(t63058_g, PCons(t63056_g, PCons(t11681_g, NIL))))
    t71249_ar = t5809_g("y:int")
    t71250_ar = (((t6794_g))(t71249_ar))(t71063_g)
    t71251_ar = t5809_g("n:num")
    t71252_ar = t9480_g(t71251_ar, t9309_g, t71250_ar)
    t71253_ar = t5809_g("x:int")
    t71254_ar = (((t6794_g))(t71253_ar))(t71063_g)
    t71255_ar = t5809_g("m:num")
    t71256_ar = t9480_g(t71255_ar, t9309_g, t71254_ar)
    t71257_c = ((t6377_g))(t71062_g)
    t71258_c = PCons(t71257_c, PCons(t71033_g, NIL))
    t71259_ar = PCons(t71239_g, t71258_c)
    t71260_ar = t11320_g(t71259_ar)
    t71261_ar = ((t8574_g))(t9225_g)
    t71262_ar = (((t8548_g))(t71261_ar))(t71260_ar)
    t71263_ar = (((t8548_g))(t71262_ar))(t71256_ar)
    t71264_ar = (((t8548_g))(t71263_ar))(t71252_ar)
    t71265_ar = (((t8548_g))(t71264_ar))(t71248_ar)
    t71266_ar = (((t8548_g))(t71265_ar))(t71247_ar)
    t71267_tp = (((t8548_g))(t71266_ar))(t71246_ar)
    t71268_tp = t5809_g("!x y. real_of_int(x * y) = (real_of_int x) * (real_of_int y)")
    t71269_ar = (t71268_tp, t71267_tp)
    t9927_g(t71269_ar)
end
# source int.ml:141:1834129
const t71270_g = let
    t71271_ar = t5809_g("abs x = int_of_real(abs(real_of_int x))")
    ((t41122_g))(t71271_ar)
end
# source int.ml:144:1834205
const t71272_g = let
    t71273_c = ((t6377_g))(t71144_g)
    t71274_ar = PCons(t71273_c, PCons(t71146_g, PCons(t71061_g, NIL)))
    t71275_ar = t11320_g(t71274_ar)
    t71276_ar = t11320_g(PCons(t71270_g, PCons(t63124_g, NIL)))
    t71277_ar = (((t8548_g))(t9225_g))(t71276_ar)
    t71278_ar = (((t8548_g))(t71277_ar))(t14101_g)
    t71279_tp = (((t8548_g))(t71278_ar))(t71275_ar)
    t71280_tp = t5809_g("!x. real_of_int(abs x) = abs(real_of_int x)")
    t71281_ar = (t71280_tp, t71279_tp)
    t9927_g(t71281_ar)
end
# source int.ml:149:1834403
const t71282_g = let
    t71283_ar = t5809_g("int_sgn x = int_of_real(real_sgn(real_of_int x))")
    ((t41122_g))(t71283_ar)
end
# source int.ml:152:1834488
const t71284_g = let
    t71285_tp = ((t40967_g))(PCons(t71062_g, PCons(t71282_g, PCons(t71033_g, PCons(t67510_g, NIL)))))
    t71286_tp = t5809_g("!x. real_of_int(int_sgn x) = real_sgn(real_of_int x)")
    t71287_ar = (t71286_tp, t71285_tp)
    t9927_g(t71287_ar)
end
# source int.ml:156:1834619
const t71288_g = let
    t71289_ar = t5809_g("int_max x y = int_of_real(max (real_of_int x) (real_of_int y))")
    ((t41122_g))(t71289_ar)
end
# source int.ml:159:1834718
const t71290_g = let
    t71291_ar = t11320_g(PCons(t71061_g, NIL))
    t71292_ar = t11320_g(PCons(t71288_g, PCons(t63130_g, NIL)))
    t71293_ar = ((t8574_g))(t9225_g)
    t71294_ar = (((t8548_g))(t71293_ar))(t71292_ar)
    t71295_ar = (((t8548_g))(t71294_ar))(t14101_g)
    t71296_tp = (((t8548_g))(t71295_ar))(t71291_ar)
    t71297_tp = t5809_g("!x y. real_of_int(max x y) = max (real_of_int x) (real_of_int y)")
    t71298_ar = (t71297_tp, t71296_tp)
    t9927_g(t71298_ar)
end
# source int.ml:164:1834918
const t71299_g = let
    t71300_ar = t5809_g("int_min x y = int_of_real(min (real_of_int x) (real_of_int y))")
    ((t41122_g))(t71300_ar)
end
# source int.ml:167:1835017
const t71301_g = let
    t71302_ar = t11320_g(PCons(t71061_g, NIL))
    t71303_ar = t11320_g(PCons(t71299_g, PCons(t63132_g, NIL)))
    t71304_ar = ((t8574_g))(t9225_g)
    t71305_ar = (((t8548_g))(t71304_ar))(t71303_ar)
    t71306_ar = (((t8548_g))(t71305_ar))(t14101_g)
    t71307_tp = (((t8548_g))(t71306_ar))(t71302_ar)
    t71308_tp = t5809_g("!x y. real_of_int(min x y) = min (real_of_int x) (real_of_int y)")
    t71309_ar = (t71308_tp, t71307_tp)
    t9927_g(t71309_ar)
end
# source int.ml:172:1835217
const t71310_g = let
    t71311_ar = t5809_g("x pow n = int_of_real((real_of_int x) pow n)")
    ((t41122_g))(t71311_ar)
end
# source int.ml:175:1835298
const t71312_g = let
    t71313_c = ((t6377_g))(t71239_g)
    t71314_ar = PCons(t71313_c, PCons(t71241_g, NIL))
    t71315_ar = ((t11330_g))(t71314_ar)
    t71316_ar = (((t301_g))(t8981_g))(t5870_g)
    t71317_ar = ((t8710_g))(t71316_ar)
    t71318_c = (((t8548_g))(t71317_ar))(t71315_ar)
    t71319_c = PCons(t71318_c, NIL)
    t71320_c = ((t6377_g))(t71129_g)
    t71321_ar = PCons(t71320_c, PCons(t71131_g, NIL))
    t71322_c = t11320_g(t71321_ar)
    t71323_ar = PCons(t71322_c, t71319_c)
    t71324_ar = t11320_g(PCons(t63126_g, NIL))
    t71325_ar = t11320_g(PCons(t71310_g, NIL))
    t71326_ar = (((t8548_g))(t9225_g))(t71325_ar)
    t71327_ar = (((t8548_g))(t71326_ar))(t43188_g)
    t71328_ar = (((t8548_g))(t71327_ar))(t71324_ar)
    t71329_tp = (((t8549_g))(t71328_ar))(t71323_ar)
    t71330_tp = t5809_g("!x n. real_of_int(x pow n) = (real_of_int x) pow n")
    t71331_ar = (t71330_tp, t71329_tp)
    t9927_g(t71331_ar)
end
# source int.ml:187:1835842
const t71332_g = let
    t71333_tp = t11320_g(PCons(t71073_g, PCons(t71125_g, PCons(t71127_g, PCons(t71121_g, PCons(t71123_g, PCons(t71290_g, PCons(t71301_g, PCons(t71131_g, PCons(t71146_g, PCons(t71272_g, PCons(t71290_g, PCons(t71301_g, PCons(t71284_g, PCons(t71168_g, PCons(t71227_g, PCons(t71241_g, PCons(t71312_g, NIL))))))))))))))))))
    t71334_tp = t5809_g("(!x y. real_of_int x = real_of_int y <=> x = y) /\\\n   (!x y. real_of_int x >= real_of_int y <=> x >= y) /\\\n   (!x y. real_of_int x > real_of_int y <=> x > y) /\\\n   (!x y. real_of_int x <= real_of_int y <=> x <= y) /\\\n   (!x y. real_of_int x < real_of_int y <=> x < y) /\\\n   (!x y. max (real_of_int x) (real_of_int y) = real_of_int(max x y)) /\\\n   (!x y. min (real_of_int x) (real_of_int y) = real_of_int(min x y)) /\\\n   (!n. &n = real_of_int(&n)) /\\\n   (!x. --real_of_int x = real_of_int(--x)) /\\\n   (!x. abs(real_of_int x) = real_of_int(abs x)) /\\\n   (!x y. max (real_of_int x) (real_of_int y) = real_of_int(max x y)) /\\\n   (!x y. min (real_of_int x) (real_of_int y) = real_of_int(min x y)) /\\\n   (!x. real_sgn (real_of_int x) = real_of_int(int_sgn x)) /\\\n   (!x y. real_of_int x + real_of_int y = real_of_int(x + y)) /\\\n   (!x y. real_of_int x - real_of_int y = real_of_int(x - y)) /\\\n   (!x y. real_of_int x * real_of_int y = real_of_int(x * y)) /\\\n   (!x n. real_of_int x pow n = real_of_int(x pow n))")
    t71335_ar = (t71334_tp, t71333_tp)
    t9927_g(t71335_ar)
end
# source int.ml:213:1837360
const t71336_g = let
    t71337_c = ((t6377_g))(t71129_g)
    t71338_ar = PCons(t71337_c, PCons(t71131_g, NIL))
    t71339_ar = t11320_g(t71338_ar)
    t71340_ar = t11320_g(PCons(t71061_g, NIL))
    t71341_ar = t5809_g("n:num")
    t71342_ar = ((t9224_g))(t71341_ar)
    t71343_ar = t11320_g(PCons(t71129_g, PCons(t71144_g, NIL)))
    t71344_ar = t9477_g(t8981_g)
    t71345_ar = t11320_g(PCons(t71061_g, NIL))
    t71346_ar = t5809_g("int_of_real")
    t71347_ar = t5853_g(t71346_ar)
    t71348_ar = (((t301_g))(t9046_g))(t71347_ar)
    t71349_ar = ((t8710_g))(t71348_ar)
    t71350_ar = t5809_g("x:int")
    t71351_ar = (((t6794_g))(t71350_ar))(t71063_g)
    t71352_ar = t5809_g("n:num")
    t71353_ar = t9480_g(t71352_ar, t9309_g, t71351_ar)
    t71354_ar = (((t8548_g))(t9225_g))(t71353_ar)
    t71355_ar = (((t8548_g))(t71354_ar))(t71349_ar)
    t71356_ar = (((t8548_g))(t71355_ar))(t71345_ar)
    t71357_ar = (((t8548_g))(t71356_ar))(t71344_ar)
    t71358_ar = (((t8548_g))(t71357_ar))(t71343_ar)
    t71359_ar = (((t8549_g))(t71358_ar))(PCons(t9281_g, PCons(t9295_g, NIL)))
    t71360_ar = (((t8548_g))(t71359_ar))(t71342_ar)
    t71361_ar = (((t8548_g))(t71360_ar))(t71340_ar)
    t71362_tp = (((t8548_g))(t71361_ar))(t71339_ar)
    t71363_tp = t5809_g("!x. (?n. x = &n) \\/ (?n. x = --(&n))")
    t71364_ar = (t71363_tp, t71362_tp)
    t9927_g(t71364_ar)
end
# source int.ml:223:1837791
const t71365_g = let
    t71366_tp = t17435_g(PCons(t71336_g, NIL))
    t71367_tp = t5809_g("!P:int->bool. (!x. P x) <=> (!n. P(&n)) /\\ (!n. P(-- &n))")
    t71368_ar = (t71367_tp, t71366_tp)
    t9927_g(t71368_ar)
end
# source int.ml:227:1837910
const t71369_g = let
    t71370_tp = t17435_g(PCons(t71336_g, NIL))
    t71371_tp = t5809_g("!P:int->bool. (?x. P x) <=> (?n. P(&n)) \\/ (?n. P(-- &n))")
    t71372_ar = (t71371_tp, t71370_tp)
    t9927_g(t71372_ar)
end
# source int.ml:231:1838029
const t71373_g = let
    t71374_ar = t11320_g(PCons(t43735_g, PCons(t43994_g, PCons(t44000_g, NIL))))
    t71375_ar = t5809_g("SUC 0")
    t71376_ar = (((t11253_g))(PCons(t48115_g, NIL)))(t71375_ar)
    t71377_c = t5870_g(t71376_ar)
    t71378_ar = PCons(t71377_c, NIL)
    t71379_ar = t11320_g(t71378_ar)
    t71380_ar = ((t6377_g))(t43813_g)
    t71381_c = (((t11276_g))(PCons(t43739_g, NIL)))(t71380_ar)
    t71382_c = PCons(t71381_c, NIL)
    t71383_c = ((t6377_g))(t43813_g)
    t71384_ar = PCons(t71383_c, t71382_c)
    t71385_ar = t11320_g(t71384_ar)
    t71386_ar = t11320_g(PCons(t63057_g, PCons(t65328_g, PCons(t63058_g, NIL))))
    t71387_c = ((t6377_g))(t63116_g)
    t71388_ar = PCons(t71387_c, PCons(t65590_g, NIL))
    t71389_ar = t11320_g(t71388_ar)
    t71390_ar = t11326_g(PCons(t63040_g, NIL))
    t71391_c = ((t6377_g))(t63041_g)
    t71392_ar = PCons(t71391_c, NIL)
    t71393_ar = t11320_g(t71392_ar)
    t71394_ar = t11320_g(PCons(t63811_g, PCons(t65513_g, PCons(t63856_g, PCons(t65517_g, NIL)))))
    t71395_ar = t11320_g(PCons(t63842_g, PCons(t65644_g, NIL)))
    t71396_ar = t11320_g(PCons(t71146_g, PCons(t71131_g, NIL)))
    t71397_ar = t5809_g("y:int")
    t71398_ar = (((t6794_g))(t71397_ar))(t71336_g)
    t71399_ar = t5809_g("n:num")
    t71400_ar = (((t9480_g))(t71399_ar))(t8981_g)
    t71401_ar = (((t9476_g))(t71400_ar))(t71398_ar)
    t71402_ar = t5809_g("x:int")
    t71403_ar = (((t6794_g))(t71402_ar))(t71336_g)
    t71404_ar = t5809_g("m:num")
    t71405_ar = (((t9480_g))(t71404_ar))(t8981_g)
    t71406_ar = (((t9476_g))(t71405_ar))(t71403_ar)
    t71407_ar = t11320_g(PCons(t71121_g, PCons(t71123_g, PCons(t71168_g, NIL))))
    t71408_ar = ((t8574_g))(t9225_g)
    t71409_ar = (((t8548_g))(t71408_ar))(t71407_ar)
    t71410_ar = (((t8548_g))(t71409_ar))(t71406_ar)
    t71411_ar = (((t8548_g))(t71410_ar))(t71401_ar)
    t71412_ar = (((t8548_g))(t71411_ar))(t71396_ar)
    t71413_ar = (((t8548_g))(t71412_ar))(t71395_ar)
    t71414_ar = (((t8548_g))(t71413_ar))(t71394_ar)
    t71415_ar = (((t8548_g))(t71414_ar))(t71393_ar)
    t71416_ar = (((t8548_g))(t71415_ar))(t71390_ar)
    t71417_ar = (((t8548_g))(t71416_ar))(t71389_ar)
    t71418_ar = (((t8548_g))(t71417_ar))(t71386_ar)
    t71419_ar = (((t8548_g))(t71418_ar))(t71385_ar)
    t71420_ar = (((t8548_g))(t71419_ar))(t71379_ar)
    t71421_tp = (((t8548_g))(t71420_ar))(t71374_ar)
    t71422_tp = t5809_g("!x y. x < y <=> (x + &1) <= y")
    t71423_ar = (t71422_tp, t71421_tp)
    t9927_g(t71423_ar)
end
# source int.ml:250:1838879
const t71424_g = let
    t71425_ar = ((t9342_g))(t71373_g)
    t71426_c = ((t6377_g))(t71123_g)
    t71427_c = PCons(t71426_c, NIL)
    t71428_c = ((t6377_g))(t71121_g)
    t71429_c = PCons(t71428_c, t71427_c)
    t71430_c = PCons(t63122_g, t71429_c)
    t71431_c = PCons(t63120_g, t71430_c)
    t71432_c = PCons(t71125_g, t71431_c)
    t71433_ar = PCons(t71127_g, t71432_c)
    t71434_ar = t11320_g(t71433_ar)
    t71435_tp = (((t8548_g))(t71434_ar))(t71425_ar)
    t71436_tp = t5809_g("!x y. x > y <=> x >= (y + &1)")
    t71437_ar = (t71436_tp, t71435_tp)
    t9927_g(t71437_ar)
end
# source int.ml:259:1839301
function t71438_g(t71439_a)
    @nospecialize t71439_a
    t71440_scrut = t71439_a
    t71441_m = nothing
    t71442_md = false
    if !t71442_md
        l71443_n = nothing
        if (((t71440_scrut) isa Application) && (((getfield((t71440_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t71440_scrut), :fn)), :name)), "int_of_num"))))
            l71443_n = getfield((t71440_scrut), :arg)
            t71441_m = ((t43361_g))(l71443_n)
            t71442_md = true
        end
    end
    if !t71442_md
        l71444_n = nothing
        if (((t71440_scrut) isa Application) && ((((getfield((t71440_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t71440_scrut), :fn)), :name)), "int_neg"))) && (((getfield((t71440_scrut), :arg)) isa Application) && (((getfield((getfield((t71440_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t71440_scrut), :arg)), :fn)), :name)), "int_of_num"))))))
            l71444_n = getfield((getfield((t71440_scrut), :arg)), :arg)
            t71445_bl = ((t43361_g))(l71444_n)
            t71446_br = false
            if t71445_bl
                t71447_ar = ((t2188_g))(l71444_n)
                t71448_ar = bn_eq_slash(t71447_ar, t948_g)
                t71446_br = ml_not(t71448_ar)
            end
            t71441_m = t71446_br
            t71442_md = true
        end
    end
    if !t71442_md
        t71441_m = false
        t71442_md = true
    end
    if !t71442_md
        throw(Match_failure("int.ml", 260, 2))
    end
    return t71441_m
end
# source int.ml:266:1839519
function t71449_g(t71450_a)
    @nospecialize t71450_a
    t71451_scrut = t71450_a
    t71452_m = nothing
    t71453_md = false
    if !t71453_md
        l71454_n = nothing
        if (((t71451_scrut) isa Application) && (((getfield((t71451_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t71451_scrut), :fn)), :name)), "int_of_num"))))
            l71454_n = getfield((t71451_scrut), :arg)
            t71452_m = ((t2188_g))(l71454_n)
            t71453_md = true
        end
    end
    if !t71453_md
        l71455_n = nothing
        if (((t71451_scrut) isa Application) && ((((getfield((t71451_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t71451_scrut), :fn)), :name)), "int_neg"))) && (((getfield((t71451_scrut), :arg)) isa Application) && (((getfield((getfield((t71451_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t71451_scrut), :arg)), :fn)), :name)), "int_of_num"))))))
            l71455_n = getfield((getfield((t71451_scrut), :arg)), :arg)
            l71456_nn = ((t2188_g))(l71455_n)
            t71457_ifr = nothing
            if (bn_neq_slash(l71456_nn, t948_g))
                t71458_ar = ((t2188_g))(l71455_n)
                t71457_ifr = bn_minus_num(t71458_ar)
            else
                t71457_ifr = ml_failwith("dest_intconst")
            end
            t71452_m = t71457_ifr
            t71453_md = true
        end
    end
    if !t71453_md
        t71452_m = ml_failwith("dest_intconst")
        t71453_md = true
    end
    if !t71453_md
        throw(Match_failure("int.ml", 267, 2))
    end
    return t71452_m
end
# source int.ml:275:1839837
const t71459_g = let
    l71460_cast_tm = t5809_g("int_of_num")
    l71461_neg_tm = t5809_g("int_neg")
    l71465_mk_numconst = (t71462_a) -> begin
    @nospecialize t71462_a
        t71463_tp = ((t43244_g))(t71462_a)
        t71464_ar = (l71460_cast_tm, t71463_tp)
    return mk_comb(t71464_ar)
end
    (t71466_a) -> begin
    @nospecialize t71466_a
        t71467_ifr = nothing
        if (bn_lt_slash(t71466_a, t948_g))
            t71468_ar = bn_minus_num(t71466_a)
            t71469_tp = ((l71465_mk_numconst))(t71468_ar)
            t71470_ar = (l71461_neg_tm, t71469_tp)
            t71467_ifr = mk_comb(t71470_ar)
        else
            t71467_ifr = ((l71465_mk_numconst))(t71466_a)
        end
    return t71467_ifr
end
end
# source int.ml:286:1840390
const t71471_g = let
    l71472_dest = t5809_g("real_of_int")
    l71473_real_ty = t5802_g("real")
    l71474_int_ty = t5802_g("int")
    t71475_ar = t11320_g(NIL)
    t71476_tp = (((t8548_g))(t14101_g))(t71475_ar)
    t71477_tp = t5809_g("real_of_int(if b then x else y) =\n       if b then real_of_int x else real_of_int y")
    t71478_ar = (t71477_tp, t71476_tp)
    l71479_cond_th = t9927_g(t71478_ar)
    l71480_thlist = (((t339_g))(t6377_g))(PCons(t71073_g, PCons(t71121_g, PCons(t71123_g, PCons(t71125_g, PCons(t71127_g, PCons(t71131_g, PCons(t71146_g, PCons(t71168_g, PCons(t71241_g, PCons(t71284_g, PCons(t71227_g, PCons(t71272_g, PCons(t71290_g, PCons(t71301_g, PCons(t71312_g, PCons(l71479_cond_th, NIL)))))))))))))))))
    l71481_REW_RULE = t11261_g(t6262_g, l71480_thlist)
    l71489_int_tm_of_real_var = (t71482_a) -> begin
    @nospecialize t71482_a
        t71483_lv = dest_var(t71482_a)
        l71484_s = getfield((t71483_lv), 1)
        l71485_ty = getfield((t71483_lv), 2)
        t71486_ifr = nothing
        if (ml_eq(l71485_ty, l71473_real_ty))
            t71487_tp = mk_var((l71484_s, l71474_int_ty))
            t71488_ar = (l71472_dest, t71487_tp)
            t71486_ifr = mk_comb(t71488_ar)
        else
            t71486_ifr = t71482_a
        end
    return t71486_ifr
end
    l71495_int_of_real_var = (t71490_a) -> begin
    @nospecialize t71490_a
        t71491_lv = dest_var(t71490_a)
        l71492_s = getfield((t71491_lv), 1)
        l71493_ty = getfield((t71491_lv), 2)
        t71494_ifr = nothing
        if (ml_eq(l71493_ty, l71473_real_ty))
            t71494_ifr = mk_var((l71492_s, l71474_int_ty))
        else
            t71494_ifr = t71490_a
        end
    return t71494_ifr
end
    l71512_INT_OF_REAL_THM1 = (t71496_a) -> begin
    @nospecialize t71496_a
        t71497_ar = hyp(t71496_a)
        t71498_ar = freesl(t71497_ar)
        t71499_ar = concl(t71496_a)
        t71500_ar = frees(t71499_ar)
        l71501_newavs = t796_g(t71500_ar, t71498_ar)
        t71502_ar = concl(t71496_a)
        t71503_lv = ((t2146_g))(t71502_ar)
        l71504_avs = getfield((t71503_lv), 1)
        l71505_bod = getfield((t71503_lv), 2)
        l71506_allavs = ml_append_list(l71501_newavs, l71504_avs)
        l71507_avs_ = (((t339_g))(l71489_int_tm_of_real_var))(l71506_allavs)
        l71508_avs__ = (((t339_g))(l71495_int_of_real_var))(l71504_avs)
        t71509_ar = (((t6920_g))(l71501_newavs))(t71496_a)
        t71510_ar = t6823_g(l71507_avs_, t71509_ar)
        t71511_ar = ((l71481_REW_RULE))(t71510_ar)
    return (((t6920_g))(l71508_avs__))(t71511_ar)
end
    t71513_cell = MLRef(nothing)
    t71513_cell[] = (t71514_a) -> begin
    @nospecialize t71514_a
        t71515_ar = concl(t71514_a)
        t71516_ifr = nothing
        if (((t2139_g))(t71515_ar))
            t71517_ar = ((t6576_g))(t71514_a)
            t71518_ar = ((t71513_cell[]))(t71517_ar)
            t71519_ar = ((t6550_g))(t71514_a)
            t71520_ar = ((t71513_cell[]))(t71519_ar)
            t71516_ifr = (((t6508_g))(t71520_ar))(t71518_ar)
        else
            t71516_ifr = ((l71512_INT_OF_REAL_THM1))(t71514_a)
        end
    return t71516_ifr
end
    t71513_cell[]
end
# source int.ml:322:1841916
const t71521_g = let
    ((t71471_g))(t65656_g)
end
# source int.ml:323:1841961
const t71522_g = let
    ((t71471_g))(t65659_g)
end
# source int.ml:324:1842006
const t71523_g = let
    ((t71471_g))(t65680_g)
end
# source int.ml:325:1842055
const t71524_g = let
    ((t71471_g))(t65689_g)
end
# source int.ml:326:1842112
const t71525_g = let
    ((t71471_g))(t65701_g)
end
# source int.ml:327:1842171
const t71526_g = let
    ((t71471_g))(t65719_g)
end
# source int.ml:328:1842230
const t71527_g = let
    ((t71471_g))(t65692_g)
end
# source int.ml:329:1842283
const t71528_g = let
    ((t71471_g))(t65722_g)
end
# source int.ml:330:1842338
const t71529_g = let
    ((t71471_g))(t65698_g)
end
# source int.ml:331:1842391
const t71530_g = let
    ((t71471_g))(t65710_g)
end
# source int.ml:332:1842446
const t71531_g = let
    ((t71471_g))(t65683_g)
end
# source int.ml:333:1842493
const t71532_g = let
    ((t71471_g))(t65795_g)
end
# source int.ml:334:1842542
const t71533_g = let
    ((t71471_g))(t63905_g)
end
# source int.ml:335:1842591
const t71534_g = let
    ((t71471_g))(t63901_g)
end
# source int.ml:336:1842640
const t71535_g = let
    ((t71471_g))(t65677_g)
end
# source int.ml:337:1842687
const t71536_g = let
    ((t71471_g))(t65671_g)
end
# source int.ml:338:1842736
const t71537_g = let
    ((t71471_g))(t65875_g)
end
# source int.ml:339:1842785
const t71538_g = let
    ((t71471_g))(t65686_g)
end
# source int.ml:340:1842836
const t71539_g = let
    ((t71471_g))(t67537_g)
end
# source int.ml:341:1842885
const t71540_g = let
    ((t71471_g))(t65704_g)
end
# source int.ml:342:1842936
const t71541_g = let
    ((t71471_g))(t65707_g)
end
# source int.ml:343:1842989
const t71542_g = let
    ((t71471_g))(t65695_g)
end
# source int.ml:344:1843046
const t71543_g = let
    ((t71471_g))(t65674_g)
end
# source int.ml:345:1843095
const t71544_g = let
    ((t71471_g))(t65716_g)
end
# source int.ml:346:1843152
const t71545_g = let
    ((t71471_g))(t65662_g)
end
# source int.ml:347:1843211
const t71546_g = let
    ((t71471_g))(t65653_g)
end
# source int.ml:348:1843262
const t71547_g = let
    ((t71471_g))(t65593_g)
end
# source int.ml:349:1843315
const t71548_g = let
    ((t71471_g))(t63734_g)
end
# source int.ml:350:1843362
const t71549_g = let
    ((t71471_g))(t63041_g)
end
# source int.ml:351:1843415
const t71550_g = let
    ((t71471_g))(t63047_g)
end
# source int.ml:352:1843474
const t71551_g = let
    ((t71471_g))(t63042_g)
end
# source int.ml:353:1843523
const t71552_g = let
    ((t71471_g))(t63043_g)
end
# source int.ml:354:1843574
const t71553_g = let
    ((t71471_g))(t65407_g)
end
# source int.ml:355:1843633
const t71554_g = let
    ((t71471_g))(t63803_g)
end
# source int.ml:356:1843682
const t71555_g = let
    ((t71471_g))(t63738_g)
end
# source int.ml:357:1843733
const t71556_g = let
    ((t71471_g))(t65551_g)
end
# source int.ml:358:1843782
const t71557_g = let
    ((t71471_g))(t65629_g)
end
# source int.ml:359:1843833
const t71558_g = let
    ((t71471_g))(t63040_g)
end
# source int.ml:360:1843882
const t71559_g = let
    ((t71471_g))(t65725_g)
end
# source int.ml:361:1843935
const t71560_g = let
    ((t71471_g))(t65728_g)
end
# source int.ml:362:1843988
const t71561_g = let
    ((t71471_g))(t65638_g)
end
# source int.ml:363:1844035
const t71562_g = let
    ((t71471_g))(t64429_g)
end
# source int.ml:364:1844082
const t71563_g = let
    ((t71471_g))(t63742_g)
end
# source int.ml:365:1844145
const t71564_g = let
    ((t71471_g))(t65435_g)
end
# source int.ml:366:1844212
const t71565_g = let
    ((t71471_g))(t63757_g)
end
# source int.ml:367:1844275
const t71566_g = let
    ((t71471_g))(t65438_g)
end
# source int.ml:368:1844342
const t71567_g = let
    ((t71471_g))(t65632_g)
end
# source int.ml:369:1844395
const t71568_g = let
    ((t71471_g))(t66904_g)
end
# source int.ml:370:1844458
const t71569_g = let
    ((t71471_g))(t65911_g)
end
# source int.ml:371:1844521
const t71570_g = let
    ((t71471_g))(t65924_g)
end
# source int.ml:372:1844584
const t71571_g = let
    ((t71471_g))(t65641_g)
end
# source int.ml:373:1844633
const t71572_g = let
    ((t71471_g))(t66889_g)
end
# source int.ml:374:1844696
const t71573_g = let
    ((t71471_g))(t67533_g)
end
# source int.ml:375:1844751
const t71574_g = let
    ((t71471_g))(t66971_g)
end
# source int.ml:376:1844812
const t71575_g = let
    ((t71471_g))(t65620_g)
end
# source int.ml:377:1844869
const t71576_g = let
    ((t71471_g))(t65623_g)
end
# source int.ml:378:1844926
const t71577_g = let
    ((t71471_g))(t67239_g)
end
# source int.ml:379:1844983
const t71578_g = let
    ((t71471_g))(t64421_g)
end
# source int.ml:380:1845032
const t71579_g = let
    ((t71471_g))(t65602_g)
end
# source int.ml:381:1845083
const t71580_g = let
    ((t71471_g))(t65474_g)
end
# source int.ml:382:1845140
const t71581_g = let
    ((t71471_g))(t64329_g)
end
# source int.ml:383:1845193
const t71582_g = let
    ((t71471_g))(t64343_g)
end
# source int.ml:384:1845246
const t71583_g = let
    ((t71471_g))(t65495_g)
end
# source int.ml:385:1845291
const t71584_g = let
    ((t71471_g))(t64351_g)
end
# source int.ml:386:1845338
const t71585_g = let
    ((t71471_g))(t65510_g)
end
# source int.ml:387:1845387
const t71586_g = let
    ((t71471_g))(t65566_g)
end
# source int.ml:388:1845436
const t71587_g = let
    ((t71471_g))(t65563_g)
end
# source int.ml:389:1845485
const t71588_g = let
    ((t71471_g))(t63049_g)
end
# source int.ml:390:1845540
const t71589_g = let
    ((t71471_g))(t65539_g)
end
# source int.ml:391:1845593
const t71590_g = let
    ((t71471_g))(t65501_g)
end
# source int.ml:392:1845642
const t71591_g = let
    ((t71471_g))(t63052_g)
end
# source int.ml:393:1845699
const t71592_g = let
    ((t71471_g))(t66278_g)
end
# source int.ml:394:1845762
const t71593_g = let
    ((t71471_g))(t65881_g)
end
# source int.ml:395:1845811
const t71594_g = let
    ((t71471_g))(t66310_g)
end
# source int.ml:396:1845866
const t71595_g = let
    ((t71471_g))(t63811_g)
end
# source int.ml:397:1845915
const t71596_g = let
    ((t71471_g))(t64372_g)
end
# source int.ml:398:1845960
const t71597_g = let
    ((t71471_g))(t65749_g)
end
# source int.ml:399:1846007
const t71598_g = let
    ((t71471_g))(t65752_g)
end
# source int.ml:400:1846054
const t71599_g = let
    ((t71471_g))(t63053_g)
end
# source int.ml:401:1846101
const t71600_g = let
    ((t71471_g))(t66447_g)
end
# source int.ml:402:1846150
const t71601_g = let
    ((t71471_g))(t66326_g)
end
# source int.ml:403:1846203
const t71602_g = let
    ((t71471_g))(t63842_g)
end
# source int.ml:404:1846252
const t71603_g = let
    ((t71471_g))(t65542_g)
end
# source int.ml:405:1846301
const t71604_g = let
    ((t71471_g))(t65545_g)
end
# source int.ml:406:1846350
const t71605_g = let
    ((t71471_g))(t64456_g)
end
# source int.ml:407:1846407
const t71606_g = let
    ((t71471_g))(t66930_g)
end
# source int.ml:408:1846456
const t71607_g = let
    ((t71471_g))(t66977_g)
end
# source int.ml:409:1846507
const t71608_g = let
    ((t71471_g))(t65504_g)
end
# source int.ml:410:1846556
const t71609_g = let
    ((t71471_g))(t66300_g)
end
# source int.ml:411:1846619
const t71610_g = let
    ((t71471_g))(t63048_g)
end
# source int.ml:412:1846668
const t71611_g = let
    ((t71471_g))(t65892_g)
end
# source int.ml:413:1846717
const t71612_g = let
    ((t71471_g))(t66306_g)
end
# source int.ml:414:1846772
const t71613_g = let
    ((t71471_g))(t63856_g)
end
# source int.ml:415:1846821
const t71614_g = let
    ((t71471_g))(t64460_g)
end
# source int.ml:416:1846874
const t71615_g = let
    ((t71471_g))(t66950_g)
end
# source int.ml:417:1846935
const t71616_g = let
    ((t71471_g))(t65587_g)
end
# source int.ml:418:1846992
const t71617_g = let
    ((t71471_g))(t65590_g)
end
# source int.ml:419:1847049
const t71618_g = let
    ((t71471_g))(t63051_g)
end
# source int.ml:420:1847100
const t71619_g = let
    ((t71471_g))(t63050_g)
end
# source int.ml:421:1847151
const t71620_g = let
    ((t71471_g))(t65441_g)
end
# source int.ml:422:1847204
const t71621_g = let
    ((t71471_g))(t64417_g)
end
# source int.ml:423:1847253
const t71622_g = let
    ((t71471_g))(t65605_g)
end
# source int.ml:424:1847304
const t71623_g = let
    ((t71471_g))(t64355_g)
end
# source int.ml:425:1847361
const t71624_g = let
    ((t71471_g))(t64323_g)
end
# source int.ml:426:1847414
const t71625_g = let
    ((t71471_g))(t64339_g)
end
# source int.ml:427:1847467
const t71626_g = let
    ((t71471_g))(t65498_g)
end
# source int.ml:428:1847512
const t71627_g = let
    ((t71471_g))(t64425_g)
end
# source int.ml:429:1847559
const t71628_g = let
    ((t71471_g))(t65527_g)
end
# source int.ml:430:1847608
const t71629_g = let
    ((t71471_g))(t65507_g)
end
# source int.ml:431:1847657
const t71630_g = let
    ((t71471_g))(t65572_g)
end
# source int.ml:432:1847706
const t71631_g = let
    ((t71471_g))(t65521_g)
end
# source int.ml:433:1847759
const t71632_g = let
    ((t71471_g))(t65524_g)
end
# source int.ml:434:1847814
const t71633_g = let
    ((t71471_g))(t65569_g)
end
# source int.ml:435:1847863
const t71634_g = let
    ((t71471_g))(t65578_g)
end
# source int.ml:436:1847918
const t71635_g = let
    ((t71471_g))(t65462_g)
end
# source int.ml:437:1847973
const t71636_g = let
    ((t71471_g))(t65465_g)
end
# source int.ml:438:1848018
const t71637_g = let
    ((t71471_g))(t64335_g)
end
# source int.ml:439:1848071
const t71638_g = let
    ((t71471_g))(t65560_g)
end
# source int.ml:440:1848124
const t71639_g = let
    ((t71471_g))(t65456_g)
end
# source int.ml:441:1848173
const t71640_g = let
    ((t71471_g))(t65411_g)
end
# source int.ml:442:1848230
const t71641_g = let
    ((t71471_g))(t66242_g)
end
# source int.ml:443:1848293
const t71642_g = let
    ((t71471_g))(t64409_g)
end
# source int.ml:444:1848338
const t71643_g = let
    ((t71471_g))(t65896_g)
end
# source int.ml:445:1848387
const t71644_g = let
    ((t71471_g))(t66320_g)
end
# source int.ml:446:1848442
const t71645_g = let
    ((t71471_g))(t65513_g)
end
# source int.ml:447:1848491
const t71646_g = let
    ((t71471_g))(t65755_g)
end
# source int.ml:448:1848538
const t71647_g = let
    ((t71471_g))(t65758_g)
end
# source int.ml:449:1848585
const t71648_g = let
    ((t71471_g))(t65430_g)
end
# source int.ml:450:1848632
const t71649_g = let
    ((t71471_g))(t66471_g)
end
# source int.ml:451:1848681
const t71650_g = let
    ((t71471_g))(t66330_g)
end
# source int.ml:452:1848734
const t71651_g = let
    ((t71471_g))(t65644_g)
end
# source int.ml:453:1848783
const t71652_g = let
    ((t71471_g))(t65492_g)
end
# source int.ml:454:1848840
const t71653_g = let
    ((t71471_g))(t66926_g)
end
# source int.ml:455:1848889
const t71654_g = let
    ((t71471_g))(t66981_g)
end
# source int.ml:456:1848940
const t71655_g = let
    ((t71471_g))(t65459_g)
end
# source int.ml:457:1848989
const t71656_g = let
    ((t71471_g))(t66272_g)
end
# source int.ml:458:1849052
const t71657_g = let
    ((t71471_g))(t64413_g)
end
# source int.ml:459:1849101
const t71658_g = let
    ((t71471_g))(t65907_g)
end
# source int.ml:460:1849150
const t71659_g = let
    ((t71471_g))(t66314_g)
end
# source int.ml:461:1849205
const t71660_g = let
    ((t71471_g))(t65517_g)
end
# source int.ml:462:1849254
const t71661_g = let
    ((t71471_g))(t66500_g)
end
# source int.ml:463:1849307
const t71662_g = let
    ((t71471_g))(t66965_g)
end
# source int.ml:464:1849368
const t71663_g = let
    ((t71471_g))(t65584_g)
end
# source int.ml:465:1849425
const t71664_g = let
    ((t71471_g))(t65581_g)
end
# source int.ml:466:1849482
const t71665_g = let
    ((t71471_g))(t65489_g)
end
# source int.ml:467:1849533
const t71666_g = let
    ((t71471_g))(t64347_g)
end
# source int.ml:468:1849584
const t71667_g = let
    ((t71471_g))(t65779_g)
end
# source int.ml:469:1849633
const t71668_g = let
    ((t71471_g))(t65773_g)
end
# source int.ml:470:1849686
const t71669_g = let
    ((t71471_g))(t65761_g)
end
# source int.ml:471:1849733
const t71670_g = let
    ((t71471_g))(t65767_g)
end
# source int.ml:472:1849780
const t71671_g = let
    ((t71471_g))(t65737_g)
end
# source int.ml:473:1849829
const t71672_g = let
    ((t71471_g))(t65734_g)
end
# source int.ml:474:1849878
const t71673_g = let
    ((t71471_g))(t65743_g)
end
# source int.ml:475:1849927
const t71674_g = let
    ((t71471_g))(t65782_g)
end
# source int.ml:476:1849976
const t71675_g = let
    ((t71471_g))(t65776_g)
end
# source int.ml:477:1850029
const t71676_g = let
    ((t71471_g))(t65764_g)
end
# source int.ml:478:1850076
const t71677_g = let
    ((t71471_g))(t65770_g)
end
# source int.ml:479:1850123
const t71678_g = let
    ((t71471_g))(t65731_g)
end
# source int.ml:480:1850172
const t71679_g = let
    ((t71471_g))(t65740_g)
end
# source int.ml:481:1850221
const t71680_g = let
    ((t71471_g))(t65746_g)
end
# source int.ml:482:1850270
const t71681_g = let
    ((t71471_g))(t66434_g)
end
# source int.ml:483:1850315
const t71682_g = let
    ((t71471_g))(t65395_g)
end
# source int.ml:484:1850362
const t71683_g = let
    ((t71471_g))(t63045_g)
end
# source int.ml:485:1850415
const t71684_g = let
    ((t71471_g))(t63046_g)
end
# source int.ml:486:1850464
const t71685_g = let
    ((t71471_g))(t63777_g)
end
# source int.ml:487:1850515
const t71686_g = let
    ((t71471_g))(t63765_g)
end
# source int.ml:488:1850568
const t71687_g = let
    ((t71471_g))(t66358_g)
end
# source int.ml:489:1850623
const t71688_g = let
    ((t71471_g))(t66334_g)
end
# source int.ml:490:1850678
const t71689_g = let
    ((t71471_g))(t64474_g)
end
# source int.ml:491:1850727
const t71690_g = let
    ((t71471_g))(t63773_g)
end
# source int.ml:492:1850778
const t71691_g = let
    ((t71471_g))(t63761_g)
end
# source int.ml:493:1850831
const t71692_g = let
    ((t71471_g))(t63044_g)
end
# source int.ml:494:1850880
const t71693_g = let
    ((t71471_g))(t63807_g)
end
# source int.ml:495:1850925
const t71694_g = let
    ((t71471_g))(t63781_g)
end
# source int.ml:496:1850974
const t71695_g = let
    ((t71471_g))(t65554_g)
end
# source int.ml:497:1851021
const t71696_g = let
    ((t71471_g))(t65548_g)
end
# source int.ml:498:1851072
const t71697_g = let
    ((t71471_g))(t65486_g)
end
# source int.ml:499:1851121
const t71698_g = let
    ((t71471_g))(t65480_g)
end
# source int.ml:500:1851170
const t71699_g = let
    ((t71471_g))(t65483_g)
end
# source int.ml:501:1851219
const t71700_g = let
    ((t71471_g))(t65447_g)
end
# source int.ml:502:1851270
const t71701_g = let
    ((t71471_g))(t65477_g)
end
# source int.ml:503:1851319
const t71702_g = let
    ((t71471_g))(t65557_g)
end
# source int.ml:504:1851374
const t71703_g = let
    ((t71471_g))(t65453_g)
end
# source int.ml:505:1851425
const t71704_g = let
    ((t71471_g))(t63769_g)
end
# source int.ml:506:1851474
const t71705_g = let
    ((t71471_g))(t65450_g)
end
# source int.ml:507:1851525
const t71706_g = let
    ((t71471_g))(t64366_g)
end
# source int.ml:508:1851574
const t71707_g = let
    ((t71471_g))(t65468_g)
end
# source int.ml:509:1851621
const t71708_g = let
    ((t71471_g))(t65471_g)
end
# source int.ml:510:1851668
const t71709_g = let
    ((t71471_g))(t64388_g)
end
# source int.ml:511:1851715
const t71710_g = let
    ((t71471_g))(t63058_g)
end
# source int.ml:512:1851770
const t71711_g = let
    ((t71471_g))(t65391_g)
end
# source int.ml:513:1851833
const t71712_g = let
    ((t71471_g))(t63056_g)
end
# source int.ml:514:1851886
const t71713_g = let
    ((t71471_g))(t65335_g)
end
# source int.ml:515:1851939
const t71714_g = let
    ((t71471_g))(t65339_g)
end
# source int.ml:516:1851992
const t71715_g = let
    ((t71471_g))(t63057_g)
end
# source int.ml:517:1852045
const t71716_g = let
    ((t71471_g))(t65328_g)
end
# source int.ml:518:1852098
const t71717_g = let
    ((t71471_g))(t65343_g)
end
# source int.ml:519:1852153
const t71718_g = let
    ((t71471_g))(t65352_g)
end
# source int.ml:520:1852208
const t71719_g = let
    ((t71471_g))(t67243_g)
end
# source int.ml:521:1852263
const t71720_g = let
    ((t71471_g))(t63059_g)
end
# source int.ml:522:1852318
const t71721_g = let
    ((t71471_g))(t63884_g)
end
# source int.ml:523:1852373
const t71722_g = let
    ((t71471_g))(t65365_g)
end
# source int.ml:524:1852428
const t71723_g = let
    ((t71471_g))(t65387_g)
end
# source int.ml:525:1852495
const t71724_g = let
    ((t71471_g))(t65361_g)
end
# source int.ml:526:1852550
const t71725_g = let
    ((t71471_g))(t64504_g)
end
# source int.ml:527:1852591
const t71726_g = let
    ((t71471_g))(t68124_g)
end
# source int.ml:528:1852652
const t71727_g = let
    ((t71471_g))(t65635_g)
end
# source int.ml:529:1852702
const t71728_g = let
    ((t71471_g))(t66942_g)
end
# source int.ml:530:1852753
const t71729_g = let
    ((t71471_g))(t66504_g)
end
# source int.ml:531:1852798
const t71730_g = let
    ((t71471_g))(t66756_g)
end
# source int.ml:532:1852849
const t71731_g = let
    ((t71471_g))(t66828_g)
end
# source int.ml:533:1852900
const t71732_g = let
    ((t71471_g))(t64478_g)
end
# source int.ml:534:1852945
const t71733_g = let
    ((t71471_g))(t66192_g)
end
# source int.ml:535:1852994
const t71734_g = let
    ((t71471_g))(t67062_g)
end
# source int.ml:536:1853041
const t71735_g = let
    ((t71471_g))(t66437_g)
end
# source int.ml:537:1853092
const t71736_g = let
    ((t71471_g))(t67099_g)
end
# source int.ml:538:1853143
const t71737_g = let
    ((t71471_g))(t67084_g)
end
# source int.ml:539:1853202
const t71738_g = let
    ((t71471_g))(t67070_g)
end
# source int.ml:540:1853257
const t71739_g = let
    ((t71471_g))(t67207_g)
end
# source int.ml:541:1853310
const t71740_g = let
    ((t71471_g))(t67203_g)
end
# source int.ml:542:1853365
const t71741_g = let
    ((t71471_g))(t67197_g)
end
# source int.ml:543:1853426
const t71742_g = let
    ((t71471_g))(t67399_g)
end
# source int.ml:544:1853481
const t71743_g = let
    ((t71471_g))(t65843_g)
end
# source int.ml:545:1853528
const t71744_g = let
    ((t71471_g))(t66720_g)
end
# source int.ml:546:1853577
const t71745_g = let
    ((t71471_g))(t67181_g)
end
# source int.ml:547:1853634
const t71746_g = let
    ((t71471_g))(t67193_g)
end
# source int.ml:548:1853697
const t71747_g = let
    ((t71471_g))(t67054_g)
end
# source int.ml:549:1853754
const t71748_g = let
    ((t71471_g))(t66741_g)
end
# source int.ml:550:1853805
const t71749_g = let
    ((t71471_g))(t65859_g)
end
# source int.ml:551:1853852
const t71750_g = let
    ((t71471_g))(t66798_g)
end
# source int.ml:552:1853901
const t71751_g = let
    ((t71471_g))(t67131_g)
end
# source int.ml:553:1853958
const t71752_g = let
    ((t71471_g))(t67189_g)
end
# source int.ml:554:1854021
const t71753_g = let
    ((t71471_g))(t67058_g)
end
# source int.ml:555:1854078
const t71754_g = let
    ((t71471_g))(t66824_g)
end
# source int.ml:556:1854129
const t71755_g = let
    ((t71471_g))(t66760_g)
end
# source int.ml:557:1854180
const t71756_g = let
    ((t71471_g))(t66832_g)
end
# source int.ml:558:1854237
const t71757_g = let
    ((t71471_g))(t66167_g)
end
# source int.ml:559:1854286
const t71758_g = let
    ((t71471_g))(t63890_g)
end
# source int.ml:560:1854335
const t71759_g = let
    ((t71471_g))(t66198_g)
end
# source int.ml:561:1854382
const t71760_g = let
    ((t71471_g))(t66513_g)
end
# source int.ml:562:1854431
const t71761_g = let
    ((t71471_g))(t66882_g)
end
# source int.ml:563:1854480
const t71762_g = let
    ((t71471_g))(t67006_g)
end
# source int.ml:564:1854531
const t71763_g = let
    ((t71471_g))(t65444_g)
end
# source int.ml:565:1854584
const t71764_g = let
    ((t71471_g))(t67510_g)
end
# source int.ml:566:1854625
const t71765_g = let
    ((t71471_g))(t67642_g)
end
# source int.ml:567:1854674
const t71766_g = let
    ((t71471_g))(t67647_g)
end
# source int.ml:568:1854731
const t71767_g = let
    ((t71471_g))(t67512_g)
end
# source int.ml:569:1854776
const t71768_g = let
    ((t71471_g))(t67522_g)
end
# source int.ml:570:1854825
const t71769_g = let
    ((t71471_g))(t67527_g)
end
# source int.ml:571:1854882
const t71770_g = let
    ((t71471_g))(t67589_g)
end
# source int.ml:572:1854935
const t71771_g = let
    ((t71471_g))(t67584_g)
end
# source int.ml:573:1854982
const t71772_g = let
    ((t71471_g))(t67637_g)
end
# source int.ml:574:1855039
const t71773_g = let
    ((t71471_g))(t67595_g)
end
# source int.ml:575:1855092
const t71774_g = let
    ((t71471_g))(t67623_g)
end
# source int.ml:576:1855150
const t71775_g = let
    ((t71471_g))(t67561_g)
end
# source int.ml:577:1855199
const t71776_g = let
    ((t71471_g))(t67517_g)
end
# source int.ml:578:1855248
const t71777_g = let
    ((t71471_g))(t67600_g)
end
# source int.ml:579:1855297
const t71778_g = let
    ((t71471_g))(t67608_g)
end
# source int.ml:580:1855350
const t71779_g = let
    ((t71471_g))(t66991_g)
end
# source int.ml:581:1855401
const t71780_g = let
    ((t71471_g))(t64392_g)
end
# source int.ml:582:1855446
const t71781_g = let
    ((t71471_g))(t65713_g)
end
# source int.ml:583:1855495
const t71782_g = let
    ((t71471_g))(t65530_g)
end
# source int.ml:584:1855544
const t71783_g = let
    ((t71471_g))(t65533_g)
end
# source int.ml:585:1855595
const t71784_g = let
    ((t71471_g))(t65647_g)
end
# source int.ml:586:1855654
const t71785_g = let
    ((t71471_g))(t64359_g)
end
# source int.ml:587:1855701
const t71786_g = let
    ((t71471_g))(t65608_g)
end
# source int.ml:588:1855752
const t71787_g = let
    ((t71471_g))(t64378_g)
end
# source int.ml:589:1855799
const t71788_g = let
    ((t71471_g))(t65596_g)
end
# source int.ml:590:1855852
const t71789_g = let
    ((t71471_g))(t65614_g)
end
# source int.ml:591:1855903
const t71790_g = let
    ((t71471_g))(t65650_g)
end
# source int.ml:592:1855962
const t71791_g = let
    ((t71471_g))(t65536_g)
end
# source int.ml:593:1856013
const t71792_g = let
    ((t71471_g))(t65611_g)
end
# source int.ml:594:1856064
const t71793_g = let
    ((t71471_g))(t65599_g)
end
# source int.ml:595:1856117
const t71794_g = let
    ((t71471_g))(t65575_g)
end
# source int.ml:596:1856166
const t71795_g = let
    ((t71471_g))(t65626_g)
end
# source int.ml:597:1856217
const t71796_g = let
    ((t71471_g))(t65617_g)
end
# source int.ml:599:1856277
const t71797_g = let
    t71798_tp = t17435_g(PCons(t71618_g, NIL))
    t71799_tp = t5809_g("(!x y:int. P x y <=> P y x) /\\ (!x y. x <= y ==> P x y) ==> !x y. P x y")
    t71800_ar = (t71799_tp, t71798_tp)
    t9927_g(t71800_ar)
end
# source int.ml:603:1856408
const t71801_g = let
    t71802_tp = t17435_g(PCons(t71665_g, NIL))
    t71803_tp = t5809_g("(!x:int. P x x) /\\ (!x y. P x y <=> P y x) /\\ (!x y. x < y ==> P x y)\n   ==> !x y. P x y")
    t71804_ar = (t71803_tp, t71802_tp)
    t9927_g(t71804_ar)
end
# source int.ml:608:1856556
const t71805_g = let
    t71806_tp = ((t40967_g))(PCons(t71618_g, NIL))
    t71807_tp = t5809_g("!P. (!x y z. P x y z ==> P y x z /\\ P x z y) /\\\n       (!x y z:int. x <= y /\\ y <= z ==> P x y z)\n       ==> !x y z. P x y z")
    t71808_ar = (t71807_tp, t71806_tp)
    t9927_g(t71808_ar)
end
# source int.ml:618:1856981
const t71809_g = let
    t71810_ar = t11320_g(PCons(t71715_g, PCons(t44018_g, NIL)))
    t71811_ar = ((t8739_g))(t9360_g)
    t71812_c = (((t8548_g))(t71811_ar))(t71810_ar)
    t71813_c = PCons(t71812_c, NIL)
    t71814_ar = ((t11330_g))(PCons(t71693_g, NIL))
    t71815_ar = t9477_g(t8981_g)
    t71816_ar = ((t11330_g))(PCons(t71613_g, PCons(t71551_g, PCons(t71715_g, PCons(t43982_g, NIL)))))
    t71817_ar = t5809_g("i:int")
    t71818_ar = (((t6794_g))(t71817_ar))(t71336_g)
    t71819_ar = ((t9489_g))(t8981_g)
    t71820_ar = (((t9476_g))(t71819_ar))(t71818_ar)
    t71821_ar = (((t8548_g))(t71820_ar))(t71816_ar)
    t71822_ar = (((t8548_g))(t71821_ar))(t71815_ar)
    t71823_c = (((t8548_g))(t71822_ar))(t71814_ar)
    t71824_ar = PCons(t71823_c, t71813_c)
    t71825_ar = (((t8548_g))(t9225_g))(t9062_g)
    t71826_ar = (((t8548_g))(t71825_ar))(t9020_g)
    t71827_ar = (((t8548_g))(t71826_ar))(t9225_g)
    t71828_tp = (((t8549_g))(t71827_ar))(t71824_ar)
    t71829_tp = t5809_g("!P. (!n. P(&n)) <=> (!i:int. &0 <= i ==> P(i))")
    t71830_ar = (t71829_tp, t71828_tp)
    t9927_g(t71830_ar)
end
# source int.ml:626:1857392
const t71831_g = let
    t71832_ar = t17435_g(NIL)
    t71833_ar = t11320_g(PCons(t13812_g, PCons(t71809_g, NIL)))
    t71834_ar = t5809_g("(p <=> q) <=> (~p <=> ~q)")
    t71835_c = ((t14044_g))(t71834_ar)
    t71836_ar = PCons(t71835_c, NIL)
    t71837_ar = t11311_g(t282_g, t71836_ar)
    t71838_ar = (((t8548_g))(t9225_g))(t71837_ar)
    t71839_ar = (((t8548_g))(t71838_ar))(t71833_ar)
    t71840_tp = (((t8548_g))(t71839_ar))(t71832_ar)
    t71841_tp = t5809_g("!P. (?n. P(&n)) <=> (?i:int. &0 <= i /\\ P(i))")
    t71842_ar = (t71841_tp, t71840_tp)
    t9927_g(t71842_ar)
end
# source int.ml:631:1857610
const t71843_g = let
    t71844_ar = t17435_g(PCons(t71536_g, PCons(t71538_g, NIL)))
    t71845_ar = t11320_g(PCons(t71809_g, NIL))
    t71846_tp = (((t8548_g))(t71845_ar))(t71844_ar)
    t71847_tp = t5809_g("!P. (!n. P(&n)) <=> (!x:int. P(abs x))")
    t71848_ar = (t71847_tp, t71846_tp)
    t9927_g(t71848_ar)
end
# source int.ml:635:1857757
const t71849_g = let
    t71850_ar = t17435_g(NIL)
    t71851_ar = t11320_g(PCons(t13812_g, PCons(t71843_g, NIL)))
    t71852_ar = t5809_g("(p <=> q) <=> (~p <=> ~q)")
    t71853_c = ((t14044_g))(t71852_ar)
    t71854_ar = PCons(t71853_c, NIL)
    t71855_ar = t11311_g(t282_g, t71854_ar)
    t71856_ar = (((t8548_g))(t9225_g))(t71855_ar)
    t71857_ar = (((t8548_g))(t71856_ar))(t71851_ar)
    t71858_tp = (((t8548_g))(t71857_ar))(t71850_ar)
    t71859_tp = t5809_g("!P. (?n. P(&n)) <=> (?x:int. P(abs x))")
    t71860_ar = (t71859_tp, t71858_tp)
    t9927_g(t71860_ar)
end
# source int.ml:644:1858209
const t71861_g = let
    t71862_ar = ((t6609_g))(t63126_g)
    t71863_ar = (((t339_g))(t71471_g))(t71862_ar)
    t71864_tp = t11320_g(t71863_ar)
    t71865_tp = t5809_g("(x pow 0 = &1) /\\\n   (!n. x pow (SUC n) = x * x pow n)")
    t71866_ar = (t71865_tp, t71864_tp)
    t9927_g(t71866_ar)
end
# source int.ml:649:1858349
const t71867_g = let
    t71868_ar = t11320_g(PCons(t71073_g, NIL))
    t71869_ar = t5809_g("x:real")
    t71870_ar = (((t6794_g))(t71869_ar))(t63124_g)
    t71871_ar = ((t71471_g))(t71870_ar)
    t71872_ar = ((t9046_g))(t71871_ar)
    t71873_ar = (((t8548_g))(t9225_g))(t71872_ar)
    t71874_ar = (((t8548_g))(t71873_ar))(t14101_g)
    t71875_tp = (((t8548_g))(t71874_ar))(t71868_ar)
    t71876_tp = t5809_g("!x. abs(x) = if &0 <= x then x else --x")
    t71877_ar = (t71876_tp, t71875_tp)
    t9927_g(t71877_ar)
end
# source int.ml:654:1858528
const t71878_g = let
    t71879_tp = t11320_g(PCons(t71125_g, PCons(t71121_g, PCons(t63120_g, NIL))))
    t71880_tp = t5809_g("!x y. x >= y <=> y <= x")
    t71881_ar = (t71880_tp, t71879_tp)
    t9927_g(t71881_ar)
end
# source int.ml:658:1858619
const t71882_g = let
    t71883_tp = t11320_g(PCons(t71127_g, PCons(t71123_g, PCons(t63122_g, NIL))))
    t71884_tp = t5809_g("!x y. x > y <=> y < x")
    t71885_ar = (t71884_tp, t71883_tp)
    t9927_g(t71885_ar)
end
# source int.ml:662:1858708
const t71886_g = let
    t71887_tp = t11320_g(PCons(t71123_g, PCons(t71121_g, PCons(t63118_g, NIL))))
    t71888_tp = t5809_g("!x y. x < y <=> ~(y <= x)")
    t71889_ar = (t71888_tp, t71887_tp)
    t9927_g(t71889_ar)
end
# source int.ml:670:1859042
const t71890_g = let
    t71891_tp = t11320_g(PCons(t71708_g, PCons(t71709_g, PCons(t71707_g, PCons(t71373_g, NIL)))))
    t71892_tp = t5809_g("(~(x:int <= y) <=> y + &1 <= x) /\\\n        (~(x < y) <=> y <= x) /\\\n        (~(x = y) <=> x + &1 <= y \\/ y + &1 <= x) /\\\n        (x < y <=> x + &1 <= y)")
    t71893_ar = (t71892_tp, t71891_tp)
    l71894_pth = t9927_g(t71893_ar)
    l71895_atom_CONV = t11246_g(t282_g, PCons(l71894_pth, NIL))
    l71896_bub_CONV = t11246_g(t6265_g, PCons(t71073_g, PCons(t71121_g, PCons(t71123_g, PCons(t71125_g, PCons(t71127_g, PCons(t71131_g, PCons(t71146_g, PCons(t71168_g, PCons(t71241_g, PCons(t71227_g, PCons(t71312_g, PCons(t71272_g, PCons(t71290_g, PCons(t71301_g, NIL)))))))))))))))
    t71897_ar = t5964_g(l71895_atom_CONV)
    l71898_base_CONV = (((t5919_g))(t71897_ar))(l71896_bub_CONV)
    l71903_NNF_NORM_CONV = (((t14496_g))(false))((l71898_base_CONV, (t71899_a) -> begin
    @nospecialize t71899_a
        t71900_ar = ((t7168_g))(t71899_a)
        t71901_tp = ((l71898_base_CONV))(t71900_ar)
        t71902_tp = ((l71898_base_CONV))(t71899_a)
    return (t71902_tp, t71901_tp)
end))
    t71904_ar = t5809_g("(\\/)")
    t71905_ar = (((t6266_g))(t71904_ar))(t15563_g)
    t71906_ar = t11246_g(t6262_g, PCons(t71882_g, PCons(t71878_g, NIL)))
    t71907_ar = ((t6264_g))(t5839_g)
    t71908_ar = (((t5919_g))(t71907_ar))(t14375_g)
    t71909_ar = (((t5919_g))(t71908_ar))(t71906_ar)
    t71910_ar = (((t5919_g))(t71909_ar))(t15053_g)
    t71911_ar = (((t5919_g))(t71910_ar))(t71905_ar)
    l71912_init_CONV = (((t5919_g))(t71911_ar))(l71903_NNF_NORM_CONV)
    l71913_p_tm = t5809_g("p:bool")
    l71914_not_tm = t5809_g("(~)")
    t71915_ar = ((t7168_g))(l71913_p_tm)
    t71916_tp = ((t7168_g))(t71915_ar)
    t71917_ar = (t71916_tp, l71913_p_tm)
    t71918_ar = mk_eq(t71917_ar)
    l71919_pth = ((t14044_g))(t71918_ar)
    (t71920_a) -> begin
    @nospecialize t71920_a
        l71921_th0 = INST(PCons((t71920_a, l71913_p_tm), NIL), l71919_pth)
        t71922_ar = ((t7168_g))(t71920_a)
        l71923_th1 = ((l71912_init_CONV))(t71922_ar)
        t71924_ar = concl(l71923_th1)
        t71925_ar = rand(t71924_ar)
        t71926_ar = ((t7168_g))(t71925_ar)
        l71927_th2 = ((t69264_g))(t71926_ar)
        t71928_ar = t5870_g(l71923_th1)
        t71929_ar = (((t5853_g))(l71914_not_tm))(t71928_ar)
        t71930_ar = EQ_MP(t71929_ar, l71927_th2)
    return EQ_MP(l71921_th0, t71930_ar)
end
end
# source int.ml:701:1860243
const t71931_g = let
    t71932_ar = (((t301_g))(t6490_g))(t71890_g)
    ((t8871_g))(t71932_ar)
end
# source int.ml:703:1860298
const t71933_g = let
    t71934_ar = t5802_g("int")
    t69282_g(t71934_ar, PCons("=", PCons("int_lt", PCons("int_le", PCons("int_gt", PCons("int_ge", NIL))))), PCons("int_add", PCons("int_sub", PCons("int_mul", PCons("int_neg", PCons("int_abs", PCons("int_max", PCons("int_min", PCons("int_pow", PCons("int_of_num", NIL))))))))), t71931_g)
end
# source int.ml:713:1860766
const t71935_g = let
    t71936_ar = t5809_g("!x y. x - y = x + --y")
    ((t71890_g))(t71936_ar)
end
# source int.ml:715:1860817
const t71937_g = let
    t71938_ar = t5809_g("!x y. max x y = if x <= y then y else x")
    ((t71890_g))(t71938_ar)
end
# source int.ml:717:1860886
const t71939_g = let
    t71940_ar = t5809_g("!x y. min x y = if x <= y then x else y")
    ((t71890_g))(t71940_ar)
end
# source int.ml:723:1861196
const t71941_g = let
    t71942_ar = t9360_g(t11751_g)
    t71943_ar = t11320_g(PCons(t11684_g, NIL))
    t71944_ar = t5809_g("x:int")
    t71945_ar = t6857_g(t71944_ar, t71336_g)
    t71946_ar = ((t9046_g))(t71945_ar)
    t71947_ar = ((t11397_g))(PCons(t71725_g, NIL))
    t71948_ar = (((t8548_g))(t9225_g))(t9062_g)
    t71949_ar = (((t8548_g))(t71948_ar))(t9550_g)
    t71950_ar = (((t8548_g))(t71949_ar))(t71947_ar)
    t71951_ar = (((t8548_g))(t71950_ar))(t71946_ar)
    t71952_ar = (((t8548_g))(t71951_ar))(t71943_ar)
    t71953_ar = (((t8548_g))(t71952_ar))(t71942_ar)
    t71954_tp = (((t8548_g))(t71953_ar))(t71933_g)
    t71955_tp = t5809_g("!x:int. (?n. x = &n) <=> &0 <= x")
    t71956_ar = (t71955_tp, t71954_tp)
    t9927_g(t71956_ar)
end
# source int.ml:730:1861460
const t71957_g = let
    t71958_ar = t5809_g("!x y:int. x <= y <=> x < y + &1")
    ((t71890_g))(t71958_ar)
end
# source int.ml:732:1861529
const t71959_g = let
    t71960_tp = t17435_g(PCons(t71619_g, PCons(t71610_g, NIL)))
    t71961_tp = t5809_g("!x y:int. x <= y <=> (!z. y <= z ==> x <= z)")
    t71962_ar = (t71961_tp, t71960_tp)
    t9927_g(t71962_ar)
end
# source int.ml:736:1861650
const t71963_g = let
    t71964_ar = t5809_g("y + &1:int")
    t71965_ar = ((t6794_g))(t71964_ar)
    t71966_ar = (((t301_g))(t9046_g))(t71965_ar)
    t71967_ar = t9477_g(t71966_ar)
    t71968_ar = ((t8574_g))(t9225_g)
    t71969_ar = (((t8548_g))(t71968_ar))(t9062_g)
    t71970_ar = (((t8549_g))(t71969_ar))(PCons(t71931_g, PCons(t8567_g, NIL)))
    t71971_ar = (((t8548_g))(t71970_ar))(t71967_ar)
    t71972_tp = (((t8548_g))(t71971_ar))(t71931_g)
    t71973_tp = t5809_g("!x y:int. x <= y <=> (!z. y < z ==> x < z)")
    t71974_ar = (t71973_tp, t71972_tp)
    t9927_g(t71974_ar)
end
# source int.ml:741:1861855
const t71975_g = let
    t71976_ar = t11320_g(PCons(t43898_g, NIL))
    t71977_ar = t5809_g("~(&n:int = -- &1)")
    t71978_c = ((t71890_g))(t71977_ar)
    t71979_c = PCons(t71978_c, PCons(t71712_g, PCons(t71695_g, NIL)))
    t71980_c = PCons(t71720_g, t71979_c)
    t71981_ar = t5809_g("~(--(&n:int) = &1)")
    t71982_c = ((t71890_g))(t71981_ar)
    t71983_c = PCons(t71982_c, t71980_c)
    t71984_c = PCons(t71704_g, t71983_c)
    t71985_c = PCons(t71690_g, t71984_c)
    t71986_ar = PCons(t71685_g, t71985_c)
    t71987_ar = ((t11330_g))(t71986_ar)
    t71988_ar = ((t8574_g))(t9550_g)
    t71989_ar = t5809_g("y:int")
    t71990_ar = t6857_g(t71989_ar, t71336_g)
    t71991_ar = ((t9046_g))(t71990_ar)
    t71992_ar = t5809_g("x:int")
    t71993_ar = t6857_g(t71992_ar, t71336_g)
    t71994_ar = ((t9046_g))(t71993_ar)
    t71995_ar = ((t8574_g))(t9225_g)
    t71996_ar = (((t8548_g))(t71995_ar))(t71994_ar)
    t71997_ar = (((t8548_g))(t71996_ar))(t71991_ar)
    t71998_ar = (((t8548_g))(t71997_ar))(t71988_ar)
    t71999_ar = (((t8548_g))(t71998_ar))(t71987_ar)
    t72000_tp = (((t8548_g))(t71999_ar))(t71976_ar)
    t72001_tp = t5809_g("!x y:int. x * y = &1 <=> x = &1 /\\ y = &1 \\/ x = --(&1) /\\ y = --(&1)")
    t72002_ar = (t72001_tp, t72000_tp)
    t9927_g(t72002_ar)
end
# source int.ml:752:1862288
const t72003_g = let
    t72004_c = ((t6377_g))(t71809_g)
    t72005_ar = PCons(t72004_c, PCons(t71720_g, PCons(t71712_g, PCons(t43898_g, NIL))))
    t72006_ar = t11320_g(t72005_ar)
    t72007_tp = t5809_g("a:int")
    t72008_tp = t5809_g("abs(x)")
    t72009_ar = (t72008_tp, t72007_tp)
    t72010_ar = ((t9106_g))(t72009_ar)
    t72011_ar = t5809_g("x:int")
    t72012_ar = (((t6794_g))(t72011_ar))(t71536_g)
    t72013_ar = ((t9046_g))(t72012_ar)
    t72014_tp = t5809_g("b:int")
    t72015_tp = t5809_g("abs(y)")
    t72016_ar = (t72015_tp, t72014_tp)
    t72017_ar = ((t9106_g))(t72016_ar)
    t72018_ar = t5809_g("y:int")
    t72019_ar = (((t6794_g))(t72018_ar))(t71536_g)
    t72020_ar = ((t9046_g))(t72019_ar)
    t72021_ar = t11320_g(PCons(t71532_g, NIL))
    t72022_ar = ((t8574_g))(t9225_g)
    t72023_ar = (((t8548_g))(t72022_ar))(t72021_ar)
    t72024_ar = (((t8548_g))(t72023_ar))(t72020_ar)
    t72025_ar = (((t8548_g))(t72024_ar))(t72017_ar)
    t72026_ar = (((t8548_g))(t72025_ar))(t72013_ar)
    t72027_ar = (((t8548_g))(t72026_ar))(t72010_ar)
    t72028_tp = (((t8548_g))(t72027_ar))(t72006_ar)
    t72029_tp = t5809_g("!x y. abs(x * y) = &1 <=> abs(x) = &1 /\\ abs(y) = &1")
    t72030_ar = (t72029_tp, t72028_tp)
    t9927_g(t72030_ar)
end
# source int.ml:759:1862649
const t72031_g = let
    t72032_c = ((t6377_g))(t44179_g)
    t72033_ar = PCons(t72032_c, PCons(t13768_g, NIL))
    t72034_ar = t11320_g(t72033_ar)
    t72035_ar = t11311_g(t5990_g, PCons(t44608_g, NIL))
    t72036_ar = t11320_g(PCons(t13844_g, NIL))
    t72037_c = ((t6377_g))(t71809_g)
    t72038_c = PCons(t72037_c, PCons(t71715_g, NIL))
    t72039_ar = PCons(t11517_g, t72038_c)
    t72040_ar = t11320_g(t72039_ar)
    t72041_ar = t5809_g("(?x. P x /\\ Q x) <=> ~(!x. P x ==> ~Q x)")
    t72042_c = t17440_g(NIL, t72041_ar)
    t72043_ar = PCons(t72042_c, NIL)
    t72044_ar = t11326_g(t72043_ar)
    t72045_ar = (((t8548_g))(t72044_ar))(t72040_ar)
    t72046_ar = (((t8548_g))(t72045_ar))(t72036_ar)
    t72047_ar = (((t8548_g))(t72046_ar))(t72035_ar)
    t72048_tp = (((t8548_g))(t72047_ar))(t72034_ar)
    t72049_tp = t5809_g("(?x. &0 <= x /\\ P x) <=>\n   (?x. &0 <= x /\\ P x /\\ !y. &0 <= y /\\ P y ==> x <= y)")
    t72050_ar = (t72049_tp, t72048_tp)
    t9927_g(t72050_ar)
end
# source int.ml:771:1863260
const t72051_g = let
    t72052_ar = t5809_g("~(d = &0) ==> &0 < d \\/ &0 < --d")
    t72053_c = ((t71890_g))(t72052_ar)
    t72054_c = PCons(t72053_c, NIL)
    t72055_ar = t5809_g("--x * y = x * --y")
    t72056_c = ((t71890_g))(t72055_ar)
    t72057_ar = PCons(t72056_c, t72054_c)
    t72058_ar = ((t17434_g))(t72057_ar)
    t72059_ar = t5809_g("~(d = &0) ==> &0 < d \\/ &0 < --d")
    t72060_c = ((t71890_g))(t72059_ar)
    t72061_c = PCons(t72060_c, NIL)
    t72062_ar = t5809_g("--x * y = x * --y")
    t72063_c = ((t71890_g))(t72062_ar)
    t72064_ar = PCons(t72063_c, t72061_c)
    t72065_c = ((t17434_g))(t72064_ar)
    t72066_ar = PCons(t72065_c, PCons(t8567_g, NIL))
    t72067_ar = t5809_g("!x d. ~(d = &0) ==> ?c. x < c * d")
    t72068_ar = (((t9575_g))(t72067_ar))(t8694_g)
    t72069_ar = t5809_g("x + &1 <= &n /\\ &n * &1 <= &n * d ==> x + &1 <= &n * d")
    t72070_c = ((t71890_g))(t72069_ar)
    t72071_c = PCons(t72070_c, NIL)
    t72072_c = PCons(t71593_g, t72071_c)
    t72073_ar = PCons(t71725_g, t72072_c)
    t72074_ar = ((t17434_g))(t72073_ar)
    t72075_ar = t11320_g(PCons(t71373_g, PCons(t71551_g, NIL)))
    t72076_ar = ((t8574_g))(t9225_g)
    t72077_ar = (((t8548_g))(t72076_ar))(t72075_ar)
    t72078_c = (((t8548_g))(t72077_ar))(t72074_ar)
    t72079_ar = PCons(t72078_c, PCons(t8567_g, NIL))
    t72080_ar = t5809_g("!x d. &0 < d ==> ?c. x < c * d")
    t72081_ar = (((t9575_g))(t72080_ar))(t8694_g)
    t72082_c = ((t17434_g))(PCons(t71618_g, NIL))
    t72083_ar = PCons(t72082_c, PCons(t8567_g, NIL))
    t72084_ar = t5809_g("!x. ?n. x <= &n")
    t72085_ar = (((t9575_g))(t72084_ar))(t8694_g)
    t72086_ar = t17435_g(PCons(t44027_g, NIL))
    t72087_c = ((t6377_g))(t71809_g)
    t72088_ar = PCons(t72087_c, PCons(t71715_g, NIL))
    t72089_ar = t11320_g(t72088_ar)
    t72090_c = (((t8548_g))(t72089_ar))(t72086_ar)
    t72091_ar = PCons(t72090_c, PCons(t8567_g, NIL))
    t72092_ar = t5809_g("!x. &0 <= x ==> ?n. x <= &n")
    t72093_ar = (((t9575_g))(t72092_ar))(t8694_g)
    t72094_ar = (((t8549_g))(t72093_ar))(t72091_ar)
    t72095_ar = (((t8548_g))(t72094_ar))(t72085_ar)
    t72096_ar = (((t8549_g))(t72095_ar))(t72083_ar)
    t72097_ar = (((t8548_g))(t72096_ar))(t72081_ar)
    t72098_ar = (((t8549_g))(t72097_ar))(t72079_ar)
    t72099_ar = (((t8548_g))(t72098_ar))(t72068_ar)
    t72100_ar = (((t8549_g))(t72099_ar))(t72066_ar)
    t72101_tp = (((t8548_g))(t72100_ar))(t72058_ar)
    t72102_tp = t5809_g("!x d. ~(d = &0) ==> ?c. x < c * d")
    t72103_ar = (t72102_tp, t72101_tp)
    t9927_g(t72103_ar)
end
# source int.ml:794:1864399
const t72104_g = let
    t72105_ar = t5809_g("if &0 <= n then q + &1 else q - &1")
    t72106_ar = ((t6794_g))(t72105_ar)
    t72107_ar = (((t301_g))(t9046_g))(t72106_ar)
    t72108_ar = t9477_g(t72107_ar)
    t72109_ar = t11320_g(PCons(t11723_g, NIL))
    t72110_ar = t5809_g("r - abs n")
    t72111_ar = ((t6794_g))(t72110_ar)
    t72112_ar = (((t301_g))(t9046_g))(t72111_ar)
    t72113_ar = t9571_g(t72112_ar)
    t72114_ar = ((t11330_g))(NIL)
    t72115_ar = t5809_g("q:int")
    t72116_ar = ((t9222_g))(t72115_ar)
    t72117_ar = t9360_g(t11751_g)
    t72118_ar = t11320_g(PCons(t11702_g, PCons(t11705_g, NIL)))
    t72119_ar = t5809_g("r:int")
    t72120_ar = ((t9222_g))(t72119_ar)
    t72121_ar = t9360_g(t11751_g)
    t72122_ar = t11311_g(t5990_g, PCons(t72031_g, NIL))
    t72123_ar = (((t8548_g))(t72122_ar))(t72121_ar)
    t72124_ar = (((t8548_g))(t72123_ar))(t72120_ar)
    t72125_ar = (((t8548_g))(t72124_ar))(t72118_ar)
    t72126_ar = (((t8548_g))(t72125_ar))(t72117_ar)
    t72127_ar = (((t8548_g))(t72126_ar))(t72116_ar)
    t72128_ar = (((t8548_g))(t72127_ar))(t9550_g)
    t72129_ar = (((t8548_g))(t72128_ar))(t72114_ar)
    t72130_ar = (((t8548_g))(t72129_ar))(t72113_ar)
    t72131_ar = (((t8548_g))(t72130_ar))(t72109_ar)
    t72132_ar = (((t8548_g))(t72131_ar))(t72108_ar)
    t72133_c = (((t8548_g))(t72132_ar))(t71933_g)
    t72134_c = PCons(t72133_c, NIL)
    t72135_ar = t5809_g("--s:int")
    t72136_ar = ((t9224_g))(t72135_ar)
    t72137_c = (((t8548_g))(t72136_ar))(t71931_g)
    t72138_c = PCons(t72137_c, NIL)
    t72139_ar = PCons(t71933_g, t72138_c)
    t72140_ar = t5809_g("m + s * n:int")
    t72141_ar = ((t9224_g))(t72140_ar)
    t72142_ar = t5809_g("s:int")
    t72143_ar = ((t9223_g))(t72142_ar)
    t72144_ar = t9477_g(t72143_ar)
    t72145_ar = t8160_g(t72051_g)
    t72146_ar = t5809_g("--m:int")
    t72147_ar = ((t6794_g))(t72146_ar)
    t72148_ar = (((t301_g))(t9046_g))(t72147_ar)
    t72149_ar = (((t301_g))(t72148_ar))(t72145_ar)
    t72150_ar = ((t8739_g))(t72149_ar)
    t72151_ar = (((t8548_g))(t72150_ar))(t72144_ar)
    t72152_ar = (((t8548_g))(t72151_ar))(t72141_ar)
    t72153_ar = (((t8548_g))(t72152_ar))(t9267_g)
    t72154_c = (((t8549_g))(t72153_ar))(t72139_ar)
    t72155_ar = PCons(t72154_c, t72134_c)
    t72156_ar = t5809_g("?r. &0 <= r /\\ ?q:int. m = n * q + r")
    t72157_ar = (((t9575_g))(t72156_ar))(t9046_g)
    t72158_ar = t11311_g(t282_g, PCons(t11666_g, NIL))
    t72159_ar = ((t11330_g))(PCons(t11696_g, PCons(t11583_g, NIL)))
    t72160_ar = t5809_g("n = &0")
    t72161_ar = t13728_g(t72160_ar)
    t72162_ar = ((t8574_g))(t9225_g)
    t72163_ar = (((t8548_g))(t72162_ar))(t72161_ar)
    t72164_ar = (((t8548_g))(t72163_ar))(t72159_ar)
    t72165_ar = (((t8548_g))(t72164_ar))(t72158_ar)
    t72166_ar = (((t8548_g))(t72165_ar))(t72157_ar)
    t72167_tp = (((t8549_g))(t72166_ar))(t72155_ar)
    t72168_tp = t5809_g("!m n:int. ?q r. if n = &0 then q = &0 /\\ r = m\n                   else &0 <= r /\\ r < abs(n) /\\ m = q * n + r")
    t72169_ar = (t72168_tp, t72167_tp)
    t9927_g(t72169_ar)
end
# source int.ml:814:1865441
const t72170_evalres = let
    t72171_d = ((t2905_g))(("div", (22, "left")))
    nothing
end
# source int.ml:815:1865477
const t72172_evalres = let
    t72173_d = ((t2905_g))(("rem", (22, "left")))
    nothing
end
# source int.ml:817:1865514
const t72174_g = let
    t72175_ar = (((t11270_g))(PCons(t14127_g, NIL)))(t72104_g)
    (((t43363_g))(PCons("div", PCons("rem", NIL))))(t72175_ar)
end
# source int.ml:820:1865620
const t72176_g = let
    t72177_tp = t17435_g(PCons(t72174_g, NIL))
    t72178_tp = t5809_g("!m n. ~(n = &0)\n         ==> m = m div n * n + m rem n /\\ &0 <= m rem n /\\ m rem n < abs n")
    t72179_ar = (t72178_tp, t72177_tp)
    t9927_g(t72179_ar)
end
# source int.ml:825:1865773
const t72180_g = let
    t72181_ar = ((t8871_g))(t71890_g)
    t72182_ar = ((t11397_g))(NIL)
    t72183_ar = t9360_g(t11743_g)
    t72184_ar = (((t8548_g))(t72183_ar))(t9225_g)
    t72185_ar = ((t8574_g))(t72184_ar)
    t72186_ar = ((t9046_g))(t72174_g)
    t72187_ar = (((t8548_g))(t72186_ar))(t72185_ar)
    t72188_ar = (((t8548_g))(t72187_ar))(t14101_g)
    t72189_ar = (((t8548_g))(t72188_ar))(t72182_ar)
    t72190_tp = (((t8548_g))(t72189_ar))(t72181_ar)
    t72191_tp = t5809_g("!m n. m div n * n + m rem n = m")
    t72192_ar = (t72191_tp, t72190_tp)
    t9927_g(t72192_ar)
end
# source int.ml:830:1865985
const t72193_g = let
    t72194_tp = t17435_g(PCons(t72176_g, NIL))
    t72195_tp = t5809_g("!a b. ~(b = &0) ==> &0 <= a rem b")
    t72196_ar = (t72195_tp, t72194_tp)
    t9927_g(t72196_ar)
end
# source int.ml:834:1866078
const t72197_g = let
    t72198_tp = t17435_g(PCons(t72174_g, NIL))
    t72199_tp = t5809_g("!m. m div &0 = &0")
    t72200_ar = (t72199_tp, t72198_tp)
    t9927_g(t72200_ar)
end
# source int.ml:838:1866155
const t72201_g = let
    t72202_tp = t17435_g(PCons(t72174_g, NIL))
    t72203_tp = t5809_g("!m. m rem &0 = m")
    t72204_ar = (t72203_tp, t72202_tp)
    t9927_g(t72204_ar)
end
# source int.ml:842:1866231
const t72205_g = let
    t72206_ar = ((t11397_g))(PCons(t72201_g, PCons(t72193_g, NIL)))
    t72207_ar = t5809_g("n:int = &0")
    t72208_ar = t13728_g(t72207_ar)
    t72209_ar = ((t8574_g))(t9225_g)
    t72210_ar = (((t8548_g))(t72209_ar))(t72208_ar)
    t72211_tp = (((t8548_g))(t72210_ar))(t72206_ar)
    t72212_tp = t5809_g("!m n. &0 <= m rem n <=> n = &0 ==> &0 <= m")
    t72213_ar = (t72212_tp, t72211_tp)
    t9927_g(t72213_ar)
end
# source int.ml:847:1866403
const t72214_g = let
    t72215_ar = t11320_g(PCons(t72180_g, NIL))
    t72216_ar = t5809_g("a:int = b - c <=> c + a = b")
    t72217_c = ((t71890_g))(t72216_ar)
    t72218_ar = PCons(t72217_c, NIL)
    t72219_ar = t11320_g(t72218_ar)
    t72220_tp = (((t8548_g))(t72219_ar))(t72215_ar)
    t72221_tp = t5809_g("!m n. m rem n = m - m div n * n")
    t72222_ar = (t72221_tp, t72220_tp)
    t9927_g(t72222_ar)
end
# source int.ml:852:1866561
const t72223_g = let
    t72224_ar = t5809_g("&0:int < n ==> abs n = n")
    t72225_c = ((t71890_g))(t72224_ar)
    t72226_c = PCons(t72225_c, NIL)
    t72227_c = PCons(t71657_g, t72226_c)
    t72228_ar = PCons(t72176_g, t72227_c)
    t72229_tp = t17435_g(t72228_ar)
    t72230_tp = t5809_g("!x n. &0 < n ==> x rem n < n")
    t72231_ar = (t72230_tp, t72229_tp)
    t9927_g(t72231_ar)
end
# source int.ml:856:1866699
const t72232_g = let
    t72233_ar = ((t11397_g))(PCons(t72193_g, NIL))
    t72234_ar = (((t11270_g))(PCons(t11517_g, NIL)))(t71582_g)
    t72235_ar = t9360_g(t72234_ar)
    t72236_ar = t11320_g(PCons(t72223_g, NIL))
    t72237_ar = ((t11397_g))(PCons(t72201_g, PCons(t71657_g, NIL)))
    t72238_ar = t5809_g("n:int = &0")
    t72239_ar = t13728_g(t72238_ar)
    t72240_ar = ((t8574_g))(t9225_g)
    t72241_ar = (((t8548_g))(t72240_ar))(t72239_ar)
    t72242_ar = (((t8548_g))(t72241_ar))(t72237_ar)
    t72243_ar = (((t8548_g))(t72242_ar))(t9062_g)
    t72244_ar = (((t8548_g))(t72243_ar))(t72236_ar)
    t72245_ar = (((t8548_g))(t72244_ar))(t72235_ar)
    t72246_tp = (((t8548_g))(t72245_ar))(t72233_ar)
    t72247_tp = t5809_g("!m n. m rem n < n <=> &0 < n \\/ n = &0 /\\ m < &0")
    t72248_ar = (t72247_tp, t72246_tp)
    t9927_g(t72248_ar)
end
# source int.ml:869:1867331
const t72249_initres = let
    t72250_ar = t5809_g("(F /\\ F <=> F) /\\ (F /\\ T <=> F) /\\\n          (T /\\ F <=> F) /\\ (T /\\ T <=> T)")
    l72251_tth = ((t14044_g))(t72250_ar)
    t72252_ar = t5809_g("(~T <=> F) /\\ (~F <=> T)")
    l72253_nth = ((t14044_g))(t72252_ar)
    t72254_ar = t11246_g(t282_g, PCons(l72251_tth, NIL))
    t72255_ar = ((t6067_g))(t50257_g)
    l72256_NUM2_EQ_CONV = (((t5919_g))(t72255_ar))(t72254_ar)
    t72257_ar = t11246_g(t282_g, PCons(l72253_nth, NIL))
    t72258_ar = ((t5977_g))(l72256_NUM2_EQ_CONV)
    l72259_NUM2_NE_CONV = (((t5919_g))(t72258_ar))(t72257_ar)
    t72260_ar = t11320_g(PCons(t43982_g, PCons(t43753_g, NIL)))
    t72261_ar = t11320_g(PCons(t71710_g, PCons(t71715_g, PCons(t44018_g, NIL))))
    t72262_ar = t11320_g(PCons(t71595_g, PCons(t71613_g, NIL)))
    t72263_ar = t11320_g(PCons(t71602_g, NIL))
    t72264_ar = (((t8548_g))(t72263_ar))(t72262_ar)
    t72265_ar = (((t8548_g))(t72264_ar))(t72261_ar)
    t72266_tp = (((t8548_g))(t72265_ar))(t72260_ar)
    t72267_tp = t5809_g("(--(&m) <= &n <=> T) /\\\n     (&m <= &n <=> m <= n) /\\\n     (--(&m) <= --(&n) <=> n <= m) /\\\n     (&m <= --(&n) <=> (m = 0) /\\ (n = 0))")
    t72268_ar = (t72267_tp, t72266_tp)
    t72269_scrut = t301_g(t6609_g, t9927_g, t72268_ar)
    t72270_m = nothing
    t72271_md = false
    if !t72271_md
        l72275_pth_le1 = nothing
        l72274_pth_le2a = nothing
        l72273_pth_le2b = nothing
        l72272_pth_le3 = nothing
        if (((t72269_scrut) isa PCons) && (((getfield((t72269_scrut), :tail)) isa PCons) && (((getfield((getfield((t72269_scrut), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((t72269_scrut), :tail)), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((getfield((t72269_scrut), :tail)), :tail)), :tail)), :tail)) isa PNil)))))
            l72275_pth_le1 = getfield((t72269_scrut), :head)
            l72274_pth_le2a = getfield((getfield((t72269_scrut), :tail)), :head)
            l72273_pth_le2b = getfield((getfield((getfield((t72269_scrut), :tail)), :tail)), :head)
            l72272_pth_le3 = getfield((getfield((getfield((getfield((t72269_scrut), :tail)), :tail)), :tail)), :head)
            t72276_ar = t11246_g(t282_g, PCons(l72272_pth_le3, NIL))
            t72277_c = (((t5919_g))(t72276_ar))(l72256_NUM2_EQ_CONV)
            t72278_c = PCons(t72277_c, NIL)
            t72279_ar = t11246_g(t282_g, PCons(l72274_pth_le2a, PCons(l72273_pth_le2b, NIL)))
            t72280_c = (((t5919_g))(t72279_ar))(t50256_g)
            t72281_c = PCons(t72280_c, t72278_c)
            t72282_c = t11246_g(t282_g, PCons(l72275_pth_le1, NIL))
            t72283_ar = PCons(t72282_c, t72281_c)
            l72284_INT_LE_CONV = ((t5940_g))(t72283_ar)
            t72285_ar = ((t8871_g))(t14044_g)
            t72286_c = ((t6377_g))(t44179_g)
            t72287_c = PCons(t72286_c, PCons(t71886_g, NIL))
            t72288_c = PCons(l72272_pth_le3, t72287_c)
            t72289_c = PCons(l72273_pth_le2b, t72288_c)
            t72290_c = PCons(l72274_pth_le2a, t72289_c)
            t72291_ar = PCons(l72275_pth_le1, t72290_c)
            t72292_ar = t11320_g(t72291_ar)
            t72293_tp = (((t8548_g))(t72292_ar))(t72285_ar)
            t72294_tp = t5809_g("(&m < --(&n) <=> F) /\\\n     (&m < &n <=> m < n) /\\\n     (--(&m) < --(&n) <=> n < m) /\\\n     (--(&m) < &n <=> ~((m = 0) /\\ (n = 0)))")
            t72295_ar = (t72294_tp, t72293_tp)
            t72296_scrut = t301_g(t6609_g, t9927_g, t72295_ar)
            t72297_m = nothing
            t72298_md = false
            if !t72298_md
                l72302_pth_lt1 = nothing
                l72301_pth_lt2a = nothing
                l72300_pth_lt2b = nothing
                l72299_pth_lt3 = nothing
                if (((t72296_scrut) isa PCons) && (((getfield((t72296_scrut), :tail)) isa PCons) && (((getfield((getfield((t72296_scrut), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((t72296_scrut), :tail)), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((getfield((t72296_scrut), :tail)), :tail)), :tail)), :tail)) isa PNil)))))
                    l72302_pth_lt1 = getfield((t72296_scrut), :head)
                    l72301_pth_lt2a = getfield((getfield((t72296_scrut), :tail)), :head)
                    l72300_pth_lt2b = getfield((getfield((getfield((t72296_scrut), :tail)), :tail)), :head)
                    l72299_pth_lt3 = getfield((getfield((getfield((getfield((t72296_scrut), :tail)), :tail)), :tail)), :head)
                    t72303_ar = t11246_g(t282_g, PCons(l72299_pth_lt3, NIL))
                    t72304_c = (((t5919_g))(t72303_ar))(l72259_NUM2_NE_CONV)
                    t72305_c = PCons(t72304_c, NIL)
                    t72306_ar = t11246_g(t282_g, PCons(l72301_pth_lt2a, PCons(l72300_pth_lt2b, NIL)))
                    t72307_c = (((t5919_g))(t72306_ar))(t50255_g)
                    t72308_c = PCons(t72307_c, t72305_c)
                    t72309_c = t11246_g(t282_g, PCons(l72302_pth_lt1, NIL))
                    t72310_ar = PCons(t72309_c, t72308_c)
                    l72311_INT_LT_CONV = ((t5940_g))(t72310_ar)
                    t72312_ar = ((t8871_g))(t14044_g)
                    t72313_ar = t11320_g(PCons(l72275_pth_le1, PCons(l72274_pth_le2a, PCons(l72273_pth_le2b, PCons(l72272_pth_le3, PCons(t71878_g, NIL))))))
                    t72314_tp = (((t8548_g))(t72313_ar))(t72312_ar)
                    t72315_tp = t5809_g("(&m >= --(&n) <=> T) /\\\n     (&m >= &n <=> n <= m) /\\\n     (--(&m) >= --(&n) <=> m <= n) /\\\n     (--(&m) >= &n <=> (m = 0) /\\ (n = 0))")
                    t72316_ar = (t72315_tp, t72314_tp)
                    t72317_scrut = t301_g(t6609_g, t9927_g, t72316_ar)
                    t72318_m = nothing
                    t72319_md = false
                    if !t72319_md
                        l72323_pth_ge1 = nothing
                        l72322_pth_ge2a = nothing
                        l72321_pth_ge2b = nothing
                        l72320_pth_ge3 = nothing
                        if (((t72317_scrut) isa PCons) && (((getfield((t72317_scrut), :tail)) isa PCons) && (((getfield((getfield((t72317_scrut), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((t72317_scrut), :tail)), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((getfield((t72317_scrut), :tail)), :tail)), :tail)), :tail)) isa PNil)))))
                            l72323_pth_ge1 = getfield((t72317_scrut), :head)
                            l72322_pth_ge2a = getfield((getfield((t72317_scrut), :tail)), :head)
                            l72321_pth_ge2b = getfield((getfield((getfield((t72317_scrut), :tail)), :tail)), :head)
                            l72320_pth_ge3 = getfield((getfield((getfield((getfield((t72317_scrut), :tail)), :tail)), :tail)), :head)
                            t72324_ar = t11246_g(t282_g, PCons(l72320_pth_ge3, NIL))
                            t72325_c = (((t5919_g))(t72324_ar))(l72256_NUM2_EQ_CONV)
                            t72326_c = PCons(t72325_c, NIL)
                            t72327_ar = t11246_g(t282_g, PCons(l72322_pth_ge2a, PCons(l72321_pth_ge2b, NIL)))
                            t72328_c = (((t5919_g))(t72327_ar))(t50256_g)
                            t72329_c = PCons(t72328_c, t72326_c)
                            t72330_c = t11246_g(t282_g, PCons(l72323_pth_ge1, NIL))
                            t72331_ar = PCons(t72330_c, t72329_c)
                            l72332_INT_GE_CONV = ((t5940_g))(t72331_ar)
                            t72333_ar = ((t8871_g))(t14044_g)
                            t72334_ar = t11320_g(PCons(l72302_pth_lt1, PCons(l72301_pth_lt2a, PCons(l72300_pth_lt2b, PCons(l72299_pth_lt3, PCons(t71882_g, NIL))))))
                            t72335_tp = (((t8548_g))(t72334_ar))(t72333_ar)
                            t72336_tp = t5809_g("(--(&m) > &n <=> F) /\\\n     (&m > &n <=> n < m) /\\\n     (--(&m) > --(&n) <=> m < n) /\\\n     (&m > --(&n) <=> ~((m = 0) /\\ (n = 0)))")
                            t72337_ar = (t72336_tp, t72335_tp)
                            t72338_scrut = t301_g(t6609_g, t9927_g, t72337_ar)
                            t72339_m = nothing
                            t72340_md = false
                            if !t72340_md
                                l72344_pth_gt1 = nothing
                                l72343_pth_gt2a = nothing
                                l72342_pth_gt2b = nothing
                                l72341_pth_gt3 = nothing
                                if (((t72338_scrut) isa PCons) && (((getfield((t72338_scrut), :tail)) isa PCons) && (((getfield((getfield((t72338_scrut), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((t72338_scrut), :tail)), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((getfield((t72338_scrut), :tail)), :tail)), :tail)), :tail)) isa PNil)))))
                                    l72344_pth_gt1 = getfield((t72338_scrut), :head)
                                    l72343_pth_gt2a = getfield((getfield((t72338_scrut), :tail)), :head)
                                    l72342_pth_gt2b = getfield((getfield((getfield((t72338_scrut), :tail)), :tail)), :head)
                                    l72341_pth_gt3 = getfield((getfield((getfield((getfield((t72338_scrut), :tail)), :tail)), :tail)), :head)
                                    t72345_ar = t11246_g(t282_g, PCons(l72341_pth_gt3, NIL))
                                    t72346_c = (((t5919_g))(t72345_ar))(l72259_NUM2_NE_CONV)
                                    t72347_c = PCons(t72346_c, NIL)
                                    t72348_ar = t11246_g(t282_g, PCons(l72343_pth_gt2a, PCons(l72342_pth_gt2b, NIL)))
                                    t72349_c = (((t5919_g))(t72348_ar))(t50255_g)
                                    t72350_c = PCons(t72349_c, t72347_c)
                                    t72351_c = t11246_g(t282_g, PCons(l72344_pth_gt1, NIL))
                                    t72352_ar = PCons(t72351_c, t72350_c)
                                    l72353_INT_GT_CONV = ((t5940_g))(t72352_ar)
                                    t72354_ar = ((t8871_g))(t14044_g)
                                    t72355_ar = t11320_g(PCons(l72275_pth_le1, PCons(l72274_pth_le2a, PCons(l72273_pth_le2b, PCons(l72272_pth_le3, PCons(t43982_g, PCons(t44018_g, NIL)))))))
                                    t72356_c = ((t6377_g))(t44043_g)
                                    t72357_c = PCons(t72356_c, NIL)
                                    t72358_c = ((t6377_g))(t71588_g)
                                    t72359_ar = PCons(t72358_c, t72357_c)
                                    t72360_ar = t11320_g(t72359_ar)
                                    t72361_ar = (((t8548_g))(t72360_ar))(t72355_ar)
                                    t72362_tp = (((t8548_g))(t72361_ar))(t72354_ar)
                                    t72363_tp = t5809_g("((&m = &n) <=> (m = n)) /\\\n     ((--(&m) = --(&n)) <=> (m = n)) /\\\n     ((--(&m) = &n) <=> (m = 0) /\\ (n = 0)) /\\\n     ((&m = --(&n)) <=> (m = 0) /\\ (n = 0))")
                                    t72364_ar = (t72363_tp, t72362_tp)
                                    t72365_scrut = t301_g(t6609_g, t9927_g, t72364_ar)
                                    t72366_m = nothing
                                    t72367_md = false
                                    if !t72367_md
                                        l72371_pth_eq1a = nothing
                                        l72370_pth_eq1b = nothing
                                        l72369_pth_eq2a = nothing
                                        l72368_pth_eq2b = nothing
                                        if (((t72365_scrut) isa PCons) && (((getfield((t72365_scrut), :tail)) isa PCons) && (((getfield((getfield((t72365_scrut), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((t72365_scrut), :tail)), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((getfield((t72365_scrut), :tail)), :tail)), :tail)), :tail)) isa PNil)))))
                                            l72371_pth_eq1a = getfield((t72365_scrut), :head)
                                            l72370_pth_eq1b = getfield((getfield((t72365_scrut), :tail)), :head)
                                            l72369_pth_eq2a = getfield((getfield((getfield((t72365_scrut), :tail)), :tail)), :head)
                                            l72368_pth_eq2b = getfield((getfield((getfield((getfield((t72365_scrut), :tail)), :tail)), :tail)), :head)
                                            t72372_ar = t11246_g(t282_g, PCons(l72369_pth_eq2a, PCons(l72368_pth_eq2b, NIL)))
                                            t72373_c = (((t5919_g))(t72372_ar))(l72256_NUM2_EQ_CONV)
                                            t72374_c = PCons(t72373_c, NIL)
                                            t72375_ar = t11246_g(t282_g, PCons(l72371_pth_eq1a, PCons(l72370_pth_eq1b, NIL)))
                                            t72376_c = (((t5919_g))(t72375_ar))(t50257_g)
                                            t72377_ar = PCons(t72376_c, t72374_c)
                                            l72378_INT_EQ_CONV = ((t5940_g))(t72377_ar)
                                            t72366_m = (l72284_INT_LE_CONV, l72311_INT_LT_CONV, l72332_INT_GE_CONV, l72353_INT_GT_CONV, l72378_INT_EQ_CONV)
                                            t72367_md = true
                                        end
                                    end
                                    if !t72367_md
                                        throw(Match_failure("int.ml", 925, 2))
                                    end
                                    t72339_m = t72366_m
                                    t72340_md = true
                                end
                            end
                            if !t72340_md
                                throw(Match_failure("int.ml", 914, 2))
                            end
                            t72318_m = t72339_m
                            t72319_md = true
                        end
                    end
                    if !t72319_md
                        throw(Match_failure("int.ml", 903, 2))
                    end
                    t72297_m = t72318_m
                    t72298_md = true
                end
            end
            if !t72298_md
                throw(Match_failure("int.ml", 891, 2))
            end
            t72270_m = t72297_m
            t72271_md = true
        end
    end
    if !t72271_md
        throw(Match_failure("int.ml", 878, 2))
    end
    t72379_lv = t72270_m
    l72380_INT_LE_CONV = getfield((t72379_lv), 1)
    l72381_INT_LT_CONV = getfield((t72379_lv), 2)
    l72382_INT_GE_CONV = getfield((t72379_lv), 3)
    l72383_INT_GT_CONV = getfield((t72379_lv), 4)
    l72384_INT_EQ_CONV = getfield((t72379_lv), 5)
    (l72380_INT_LE_CONV, l72381_INT_LT_CONV, l72382_INT_GE_CONV, l72383_INT_GT_CONV, l72384_INT_EQ_CONV)
end
const t72385_g = getfield(t72249_initres, 1)
const t72386_g = getfield(t72249_initres, 2)
const t72387_g = getfield(t72249_initres, 3)
const t72388_g = getfield(t72249_initres, 4)
const t72389_g = getfield(t72249_initres, 5)
# source int.ml:939:1870361
const t72390_g = let
    t72391_tp = t11320_g(PCons(t71704_g, PCons(t71693_g, NIL)))
    t72392_tp = t5809_g("(--(&0) = &0) /\\\n     (--(--(&x)) = &x)")
    t72393_ar = (t72392_tp, t72391_tp)
    l72394_pth = t9927_g(t72393_ar)
    t11246_g(t282_g, PCons(l72394_pth, NIL))
end
# source int.ml:946:1870519
const t72395_g = let
    t72396_tp = t11320_g(PCons(t71686_g, PCons(t71691_g, NIL)))
    t72397_tp = t5809_g("(&0 * &x = &0) /\\\n     (&0 * --(&x) = &0) /\\\n     (&x * &0 = &0) /\\\n     (--(&x) * &0 = &0)")
    t72398_ar = (t72397_tp, t72396_tp)
    l72399_pth0 = t9927_g(t72398_ar)
    t72400_ar = t11320_g(PCons(t71720_g, NIL))
    t72401_ar = t11320_g(PCons(t71685_g, PCons(t71690_g, PCons(t71704_g, NIL))))
    t72402_tp = (((t8548_g))(t72401_ar))(t72400_ar)
    t72403_tp = t5809_g("((&m * &n = &(m * n)) /\\\n      (--(&m) * --(&n) = &(m * n))) /\\\n     ((--(&m) * &n = --(&(m * n))) /\\\n      (&m * --(&n) = --(&(m * n))))")
    t72404_ar = (t72403_tp, t72402_tp)
    t72405_lv = t301_g(t6602_g, t9927_g, t72404_ar)
    l72406_pth1 = getfield((t72405_lv), 1)
    l72407_pth2 = getfield((t72405_lv), 2)
    t72408_ar = ((t5977_g))(t50253_g)
    t72409_ar = ((t5977_g))(t72408_ar)
    t72410_ar = t11246_g(t282_g, PCons(l72407_pth2, NIL))
    t72411_c = (((t5919_g))(t72410_ar))(t72409_ar)
    t72412_c = PCons(t72411_c, NIL)
    t72413_ar = ((t5977_g))(t50253_g)
    t72414_ar = t11246_g(t282_g, PCons(l72406_pth1, NIL))
    t72415_c = (((t5919_g))(t72414_ar))(t72413_ar)
    t72416_c = PCons(t72415_c, t72412_c)
    t72417_c = t11246_g(t282_g, PCons(l72399_pth0, NIL))
    t72418_ar = PCons(t72417_c, t72416_c)
    ((t5940_g))(t72418_ar)
end
# source int.ml:965:1871164
const t72419_g = let
    l72420_neg_tm = t5809_g("(--)")
    l72421_amp_tm = t5809_g("&")
    l72422_add_tm = t5809_g("(+)")
    t72423_ar = t5809_g("(+)")
    l72424_dest = ((t2115_g))(t72423_ar)
    l72425_m_tm = t5809_g("m:num")
    l72426_n_tm = t5809_g("n:num")
    t72427_tp = t11320_g(PCons(t71552_g, PCons(t71555_g, NIL)))
    t72428_tp = t5809_g("(--(&m) + &m = &0) /\\\n     (&m + --(&m) = &0)")
    t72429_ar = (t72428_tp, t72427_tp)
    l72430_pth0 = t9927_g(t72429_ar)
    t72431_ar = t11320_g(PCons(t71555_g, PCons(t71551_g, NIL)))
    t72432_ar = t11320_g(PCons(t71549_g, PCons(t71552_g, PCons(t71551_g, NIL))))
    t72433_ar = t11326_g(PCons(t71558_g, NIL))
    t72434_ar = t11320_g(PCons(t71555_g, PCons(t71551_g, NIL)))
    t72435_ar = t11320_g(PCons(t71549_g, PCons(t71552_g, PCons(t71551_g, NIL))))
    t72436_c = ((t6377_g))(t71710_g)
    t72437_ar = PCons(t72436_c, PCons(t71694_g, NIL))
    t72438_ar = t11320_g(t72437_ar)
    t72439_ar = (((t8548_g))(t72438_ar))(t72435_ar)
    t72440_ar = (((t8548_g))(t72439_ar))(t72434_ar)
    t72441_ar = (((t8548_g))(t72440_ar))(t72433_ar)
    t72442_ar = (((t8548_g))(t72441_ar))(t72432_ar)
    t72443_tp = (((t8548_g))(t72442_ar))(t72431_ar)
    t72444_tp = t5809_g("(--(&m) + --(&n) = --(&(m + n))) /\\\n     (--(&m) + &(m + n) = &n) /\\\n     (--(&(m + n)) + &m = --(&n)) /\\\n     (&(m + n) + --(&m) = &n) /\\\n     (&m + --(&(m + n)) = --(&n)) /\\\n     (&m + &n = &(m + n))")
    t72445_ar = (t72444_tp, t72443_tp)
    t72446_scrut = t301_g(t6609_g, t9927_g, t72445_ar)
    t72447_m = nothing
    t72448_md = false
    if !t72448_md
        l72454_pth1 = nothing
        l72453_pth2 = nothing
        l72452_pth3 = nothing
        l72451_pth4 = nothing
        l72450_pth5 = nothing
        l72449_pth6 = nothing
        if (((t72446_scrut) isa PCons) && (((getfield((t72446_scrut), :tail)) isa PCons) && (((getfield((getfield((t72446_scrut), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((t72446_scrut), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((t72446_scrut), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((t72446_scrut), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((getfield((getfield((getfield((t72446_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PNil)))))))
            l72454_pth1 = getfield((t72446_scrut), :head)
            l72453_pth2 = getfield((getfield((t72446_scrut), :tail)), :head)
            l72452_pth3 = getfield((getfield((getfield((t72446_scrut), :tail)), :tail)), :head)
            l72451_pth4 = getfield((getfield((getfield((getfield((t72446_scrut), :tail)), :tail)), :tail)), :head)
            l72450_pth5 = getfield((getfield((getfield((getfield((getfield((t72446_scrut), :tail)), :tail)), :tail)), :tail)), :head)
            l72449_pth6 = getfield((getfield((getfield((getfield((getfield((getfield((t72446_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
            t72567_ar = t11246_g(t282_g, PCons(l72430_pth0, NIL))
            t72447_m = (((t5930_g))(t72567_ar))((t72455_a) -> begin
    @nospecialize t72455_a
                t72456_tryr = nothing
                try
                    t72458_lv = ((l72424_dest))(t72455_a)
                    l72459_l = getfield((t72458_lv), 1)
                    l72460_r = getfield((t72458_lv), 2)
                    t72461_ar = t71438_g(l72459_l)
                    t72462_bl = ml_not(t72461_ar)
                    t72463_br = true
                    if !(t72462_bl)
                        t72464_ar = t71438_g(l72460_r)
                        t72463_br = ml_not(t72464_ar)
                    end
                    t72465_ifr = nothing
                    if (t72463_br)
                        t72465_ifr = ml_failwith("")
                    else
                        t72466_ar = rator(l72459_l)
                        t72467_ifr = nothing
                        if (ml_eq(t72466_ar, l72420_neg_tm))
                            t72468_ar = rator(l72460_r)
                            t72469_ifr = nothing
                            if (ml_eq(t72468_ar, l72420_neg_tm))
                                t72470_ar = rand(l72460_r)
                                t72471_tp = rand(t72470_ar)
                                t72472_c = (t72471_tp, l72426_n_tm)
                                t72473_c = PCons(t72472_c, NIL)
                                t72474_ar = rand(l72459_l)
                                t72475_tp = rand(t72474_ar)
                                t72476_c = (t72475_tp, l72425_m_tm)
                                t72477_ar = PCons(t72476_c, t72473_c)
                                l72478_th1 = INST(t72477_ar, l72454_pth1)
                                t72479_ar = concl(l72478_th1)
                                t72480_ar = rand(t72479_ar)
                                t72481_ar = rand(t72480_ar)
                                l72482_tm1 = rand(t72481_ar)
                                t72483_ar = ((t50252_g))(l72482_tm1)
                                t72484_ar = (((t5853_g))(l72421_amp_tm))(t72483_ar)
                                l72485_th2 = (((t5853_g))(l72420_neg_tm))(t72484_ar)
                                t72469_ifr = TRANS(l72478_th1, l72485_th2)
                            else
                                t72486_ar = rand(l72459_l)
                                l72487_m = rand(t72486_ar)
                                l72488_n = rand(l72460_r)
                                l72489_m_ = ((t2188_g))(l72487_m)
                                l72490_n_ = ((t2188_g))(l72488_n)
                                t72491_ifr = nothing
                                if (bn_le_slash(l72489_m_, l72490_n_))
                                    t72492_ar = bn_sub_slash(l72490_n_, l72489_m_)
                                    l72493_p = ((t43244_g))(t72492_ar)
                                    l72494_th1 = INST(PCons((l72487_m, l72425_m_tm), PCons((l72493_p, l72426_n_tm), NIL)), l72453_pth2)
                                    t72495_ar = concl(l72494_th1)
                                    t72496_ar = ((t5817_g))(t72495_ar)
                                    t72497_ar = rand(t72496_ar)
                                    t72498_ar = rand(t72497_ar)
                                    l72499_th2 = ((t50252_g))(t72498_ar)
                                    t72500_ar = t5870_g(l72499_th2)
                                    t72501_ar = (((t5853_g))(l72421_amp_tm))(t72500_ar)
                                    t72502_ar = rator(t72455_a)
                                    l72503_th3 = (((t5853_g))(t72502_ar))(t72501_ar)
                                    t72491_ifr = TRANS(l72503_th3, l72494_th1)
                                else
                                    t72504_ar = bn_sub_slash(l72489_m_, l72490_n_)
                                    l72505_p = ((t43244_g))(t72504_ar)
                                    l72506_th1 = INST(PCons((l72488_n, l72425_m_tm), PCons((l72505_p, l72426_n_tm), NIL)), l72452_pth3)
                                    t72507_ar = concl(l72506_th1)
                                    t72508_ar = ((t5817_g))(t72507_ar)
                                    t72509_ar = ((t5817_g))(t72508_ar)
                                    t72510_ar = rand(t72509_ar)
                                    t72511_ar = rand(t72510_ar)
                                    l72512_th2 = ((t50252_g))(t72511_ar)
                                    t72513_ar = t5870_g(l72512_th2)
                                    t72514_ar = (((t5853_g))(l72421_amp_tm))(t72513_ar)
                                    l72515_th3 = (((t5853_g))(l72420_neg_tm))(t72514_ar)
                                    t72516_ar = rand(t72455_a)
                                    t72517_ar = (((t5853_g))(l72422_add_tm))(l72515_th3)
                                    l72518_th4 = t5860_g(t72517_ar, t72516_ar)
                                    t72491_ifr = TRANS(l72518_th4, l72506_th1)
                                end
                                t72469_ifr = t72491_ifr
                            end
                            t72467_ifr = t72469_ifr
                        else
                            t72519_ar = rator(l72460_r)
                            t72520_ifr = nothing
                            if (ml_eq(t72519_ar, l72420_neg_tm))
                                l72521_m = rand(l72459_l)
                                t72522_ar = rand(l72460_r)
                                l72523_n = rand(t72522_ar)
                                l72524_m_ = ((t2188_g))(l72521_m)
                                l72525_n_ = ((t2188_g))(l72523_n)
                                t72526_ifr = nothing
                                if (bn_le_slash(l72525_n_, l72524_m_))
                                    t72527_ar = bn_sub_slash(l72524_m_, l72525_n_)
                                    l72528_p = ((t43244_g))(t72527_ar)
                                    l72529_th1 = INST(PCons((l72523_n, l72425_m_tm), PCons((l72528_p, l72426_n_tm), NIL)), l72451_pth4)
                                    t72530_ar = concl(l72529_th1)
                                    t72531_ar = ((t5817_g))(t72530_ar)
                                    t72532_ar = ((t5817_g))(t72531_ar)
                                    t72533_ar = rand(t72532_ar)
                                    l72534_th2 = ((t50252_g))(t72533_ar)
                                    t72535_ar = t5870_g(l72534_th2)
                                    t72536_ar = (((t5853_g))(l72421_amp_tm))(t72535_ar)
                                    l72537_th3 = (((t5853_g))(l72422_add_tm))(t72536_ar)
                                    t72538_ar = rand(t72455_a)
                                    l72539_th4 = t5860_g(l72537_th3, t72538_ar)
                                    t72526_ifr = TRANS(l72539_th4, l72529_th1)
                                else
                                    t72540_ar = bn_sub_slash(l72525_n_, l72524_m_)
                                    l72541_p = ((t43244_g))(t72540_ar)
                                    l72542_th1 = INST(PCons((l72521_m, l72425_m_tm), PCons((l72541_p, l72426_n_tm), NIL)), l72450_pth5)
                                    t72543_ar = concl(l72542_th1)
                                    t72544_ar = ((t5817_g))(t72543_ar)
                                    t72545_ar = rand(t72544_ar)
                                    t72546_ar = rand(t72545_ar)
                                    t72547_ar = rand(t72546_ar)
                                    l72548_th2 = ((t50252_g))(t72547_ar)
                                    t72549_ar = t5870_g(l72548_th2)
                                    t72550_ar = (((t5853_g))(l72421_amp_tm))(t72549_ar)
                                    l72551_th3 = (((t5853_g))(l72420_neg_tm))(t72550_ar)
                                    t72552_ar = rator(t72455_a)
                                    l72553_th4 = (((t5853_g))(t72552_ar))(l72551_th3)
                                    t72526_ifr = TRANS(l72553_th4, l72542_th1)
                                end
                                t72520_ifr = t72526_ifr
                            else
                                t72554_tp = rand(l72460_r)
                                t72555_c = (t72554_tp, l72426_n_tm)
                                t72556_c = PCons(t72555_c, NIL)
                                t72557_tp = rand(l72459_l)
                                t72558_c = (t72557_tp, l72425_m_tm)
                                t72559_ar = PCons(t72558_c, t72556_c)
                                l72560_th1 = INST(t72559_ar, l72449_pth6)
                                t72561_ar = concl(l72560_th1)
                                t72562_ar = rand(t72561_ar)
                                l72563_tm1 = rand(t72562_ar)
                                t72564_ar = ((t50252_g))(l72563_tm1)
                                l72565_th2 = (((t5853_g))(l72421_amp_tm))(t72564_ar)
                                t72520_ifr = TRANS(l72560_th1, l72565_th2)
                            end
                            t72467_ifr = t72520_ifr
                        end
                        t72465_ifr = t72467_ifr
                    end
                    t72456_tryr = t72465_ifr
                catch t72566_exn
                    if !(t72566_exn isa MLException); rethrow(); end
                    t72457_tryd = false
                    if !t72457_tryd
                        if ((t72566_exn) isa HolError)
                            t72456_tryr = ml_failwith("INT_ADD_CONV")
                            t72457_tryd = true
                        end
                    end
                    if !t72457_tryd; rethrow(); end
                end
    return t72456_tryr
end)
            t72448_md = true
        end
    end
    if !t72448_md
        throw(Match_failure("int.ml", 975, 2))
    end
    t72447_m
end
# source int.ml:1039:1874383
const t72568_g = let
    t72569_ar = ((t5977_g))(t72390_g)
    t72570_ar = t5964_g(t72569_ar)
    t72571_ar = t11246_g(t282_g, PCons(t71935_g, NIL))
    t72572_ar = (((t5919_g))(t72571_ar))(t72570_ar)
    (((t5919_g))(t72572_ar))(t72419_g)
end
# source int.ml:1044:1874498
const t72573_g = let
    t72574_tp = t11320_g(PCons(t71721_g, PCons(t71758_g, NIL)))
    t72575_tp = t5809_g("(&x pow n = &(x EXP n)) /\\\n     ((--(&x)) pow n = if EVEN n then &(x EXP n) else --(&(x EXP n)))")
    t72576_ar = (t72575_tp, t72574_tp)
    t72577_lv = t301_g(t6602_g, t9927_g, t72576_ar)
    l72578_pth1 = getfield((t72577_lv), 1)
    l72579_pth2 = getfield((t72577_lv), 2)
    t72580_tp = t11320_g(NIL)
    t72581_tp = t5809_g("((if T then x:int else y) = x) /\\ ((if F then x:int else y) = y)")
    t72582_ar = (t72581_tp, t72580_tp)
    l72583_tth = t9927_g(t72582_ar)
    l72584_neg_tm = t5809_g("(--)")
    t72589_ar = t11246_g(t282_g, PCons(l72583_tth, NIL))
    t72590_ar = ((t5977_g))(t48354_g)
    t72591_ar = ((t5966_g))(t72590_ar)
    t72592_ar = ((t5966_g))(t72591_ar)
    t72593_ar = t11246_g(t282_g, PCons(l72579_pth2, NIL))
    t72594_ar = (((t5919_g))(t72593_ar))(t72592_ar)
    t72595_ar = (((t5919_g))(t72594_ar))(t72589_ar)
    t72596_ar = (((t5919_g))(t72595_ar))((t72585_a) -> begin
    @nospecialize t72585_a
        t72586_ar = rator(t72585_a)
        t72587_ifr = nothing
        if (ml_eq(t72586_ar, l72584_neg_tm))
            t72588_ar = ((t5977_g))(t50254_g)
            t72587_ifr = t5977_g(t72588_ar, t72585_a)
        else
            t72587_ifr = t5977_g(t50254_g, t72585_a)
        end
    return t72587_ifr
end)
    t72597_ar = ((t5977_g))(t50254_g)
    t72598_ar = t11246_g(t282_g, PCons(l72578_pth1, NIL))
    t72599_ar = (((t5919_g))(t72598_ar))(t72597_ar)
    (((t5930_g))(t72599_ar))(t72596_ar)
end
# source int.ml:1060:1875166
const t72600_g = let
    t72601_tp = t11320_g(PCons(t71533_g, PCons(t71534_g, NIL)))
    t72602_tp = t5809_g("(abs(--(&x)) = &x) /\\\n     (abs(&x) = &x)")
    t72603_ar = (t72602_tp, t72601_tp)
    l72604_pth = t9927_g(t72603_ar)
    t11246_g(t282_g, PCons(l72604_pth, NIL))
end
# source int.ml:1067:1875328
const t72605_g = let
    t72606_ar = t11246_g(t282_g, PCons(t13940_g, NIL))
    t72607_ar = ((t5977_g))(t72385_g)
    t72608_ar = ((t5966_g))(t72607_ar)
    t72609_ar = ((t5966_g))(t72608_ar)
    t72610_ar = ((t10225_g))(t71937_g)
    t72611_ar = (((t5919_g))(t72610_ar))(t72609_ar)
    (((t5919_g))(t72611_ar))(t72606_ar)
end
# source int.ml:1072:1875466
const t72612_g = let
    t72613_ar = t11246_g(t282_g, PCons(t13940_g, NIL))
    t72614_ar = ((t5977_g))(t72385_g)
    t72615_ar = ((t5966_g))(t72614_ar)
    t72616_ar = ((t5966_g))(t72615_ar)
    t72617_ar = ((t10225_g))(t71939_g)
    t72618_ar = (((t5919_g))(t72617_ar))(t72616_ar)
    (((t5919_g))(t72618_ar))(t72613_ar)
end
# source int.ml:1077:1875604
const t72619_g = let
    t72620_ar = t11246_g(t282_g, PCons(t13940_g, NIL))
    t72621_ar = ((t5990_g))(t72386_g)
    t72622_ar = ((t5966_g))(t72621_ar)
    t72623_ar = ((t6839_g))(t13940_g)
    t72624_c = ((t6576_g))(t72623_ar)
    t72625_ar = PCons(t72624_c, NIL)
    t72626_ar = t11246_g(t282_g, t72625_ar)
    t72627_ar = (((t5919_g))(t72626_ar))(t72622_ar)
    t72628_ar = (((t5919_g))(t72627_ar))(t72620_ar)
    t72629_ar = ((t6839_g))(t13940_g)
    t72630_c = ((t6550_g))(t72629_ar)
    t72631_ar = PCons(t72630_c, NIL)
    t72632_ar = t11246_g(t282_g, t72631_ar)
    t72633_ar = (((t5930_g))(t72632_ar))(t72628_ar)
    t72634_ar = ((t5990_g))(t72386_g)
    t72635_ar = ((t5966_g))(t72634_ar)
    t72636_ar = t11246_g(t282_g, PCons(t71764_g, NIL))
    t72637_ar = (((t5919_g))(t72636_ar))(t72635_ar)
    (((t5919_g))(t72637_ar))(t72633_ar)
end
# source int.ml:1089:1876159
const t72638_g = let
    t72639_ar = t11320_g(PCons(t71861_g, NIL))
    t72640_tp = (((t8548_g))(t72639_ar))(t71931_g)
    t72641_tp = t5809_g("(!x y z. x + (y + z) = (x + y) + z) /\\\n     (!x y. x + y = y + x) /\\\n     (!x. &0 + x = x) /\\\n     (!x y z. x * (y * z) = (x * y) * z) /\\\n     (!x y. x * y = y * x) /\\\n     (!x. &1 * x = x) /\\\n     (!x. &0 * x = &0) /\\\n     (!x y z. x * (y + z) = x * y + x * z) /\\\n     (!x. x pow 0 = &1) /\\\n     (!x n. x pow (SUC n) = x * x pow n)")
    t72642_ar = (t72641_tp, t72640_tp)
    l72643_sth = t9927_g(t72642_ar)
    t72644_tp = t5809_g("(!x. --x = --(&1) * x) /\\\n     (!x y. x - y = x + --(&1) * y)")
    t72645_ar = (t72644_tp, t71931_g)
    l72646_rth = t9927_g(t72645_ar)
    l72647_is_semiring_constant = t71438_g
    l72648_SEMIRING_ADD_CONV = t72419_g
    l72649_SEMIRING_MUL_CONV = t72395_g
    l72650_SEMIRING_POW_CONV = t72573_g
    t72651_lv = (((((t50662_g))(l72643_sth))(l72646_rth))((l72647_is_semiring_constant, l72648_SEMIRING_ADD_CONV, l72649_SEMIRING_MUL_CONV, l72650_SEMIRING_POW_CONV)))(ml_curried(ml_lt, 2))
    l72652_INT_POLY_CONV = getfield((t72651_lv), 6)
    l72652_INT_POLY_CONV
end
# source int.ml:1121:1877280
const t72653_initres = let
    t72654_c = ((t6377_g))(t71562_g)
    t72655_ar = PCons(t72654_c, NIL)
    t72656_ar = t11320_g(t72655_ar)
    t72657_c = ((t6377_g))(t71780_g)
    t72658_ar = PCons(t72657_c, NIL)
    t72659_ar = t11326_g(t72658_ar)
    t72660_c = ((t6377_g))(t71720_g)
    t72661_c = PCons(t72660_c, NIL)
    t72662_c = ((t6377_g))(t71710_g)
    t72663_c = PCons(t72662_c, t72661_c)
    t72664_c = ((t6377_g))(t71712_g)
    t72665_ar = PCons(t72664_c, t72663_c)
    t72666_ar = t11320_g(t72665_ar)
    t72667_ar = t11320_g(PCons(t43829_g, PCons(t43759_g, NIL)))
    t72668_ar = (((t8548_g))(t72667_ar))(t72666_ar)
    t72669_ar = (((t8548_g))(t72668_ar))(t72659_ar)
    t72670_ar = (((t8548_g))(t72669_ar))(t72656_ar)
    t72671_tp = (((t8548_g))(t72670_ar))(t71931_g)
    t72672_tp = t5809_g("(!x. &0 * x = &0) /\\\n     (!x y z. (x + y = x + z) <=> (y = z)) /\\\n     (!w x y z. (w * y + x * z = w * z + x * y) <=> (w = x) \\/ (y = z))")
    t72673_ar = (t72672_tp, t72671_tp)
    l72674_INT_INTEGRAL = t9927_g(t72673_ar)
    l72675_int_ty = t5802_g("int")
    l72676_nop_tm = mk_var(("nop", bool_ty))
    t72677_tp = t5809_g("(pow):int->num->int")
    t72678_tp = t5809_g("(*):int->int->int")
    t72679_tp = t5809_g("(-):int->int->int")
    t72680_tp = t5809_g("(+):int->int->int")
    t72681_tp = t5809_g("(--):int->int")
    t72682_ar = (t71449_g, t71459_g, t72389_g, t72681_tp, t72680_tp, t72679_tp, l72676_nop_tm, t72678_tp, l72676_nop_tm, t72677_tp, l72674_INT_INTEGRAL, t6480_g, t72638_g)
    t72683_lv = ((t51534_g))(t72682_ar)
    l72684_pure = getfield((t72683_lv), 1)
    l72685_ideal = getfield((t72683_lv), 2)
    t72691_lv = (l72684_pure, (t72686_a) -> begin
    @nospecialize t72686_a
        return (t72687_a) -> begin
    @nospecialize t72687_a
            t72690_ifr = nothing
            if (t592_g((t72688_a) -> begin
    @nospecialize t72688_a
                t72689_ar = type_of(t72688_a)
    return ml_eq(t72689_ar, l72675_int_ty)
end, PCons(t72687_a, t72686_a)))
                t72690_ifr = (((l72685_ideal))(t72686_a))(t72687_a)
            else
                t72690_ifr = ml_failwith("int_ideal_cofactors: not all terms have type :int")
            end
    return t72690_ifr
end
end)
    l72692_INT_RING = getfield((t72691_lv), 1)
    l72693_int_ideal_cofactors = getfield((t72691_lv), 2)
    (l72692_INT_RING, l72693_int_ideal_cofactors)
end
const t72694_g = getfield(t72653_initres, 1)
const t72695_g = getfield(t72653_initres, 2)
# source int.ml:1152:1878680
const t72696_evalres = let
    t72697_ar = t5802_g("A->A->bool")
    t72698_d = t4066_g("divides", t72697_ar)
    nothing
end
# source int.ml:1153:1878724
const t72699_evalres = let
    t72700_ar = t5802_g("A->A->A->bool")
    t72701_d = t4066_g("mod", t72700_ar)
    nothing
end
# source int.ml:1154:1878767
const t72702_evalres = let
    t72703_ar = t5802_g("A#A->bool")
    t72704_d = t4066_g("coprime", t72703_ar)
    nothing
end
# source int.ml:1155:1878810
const t72705_evalres = let
    t72706_ar = t5802_g("A#A->A")
    t72707_d = t4066_g("gcd", t72706_ar)
    nothing
end
# source int.ml:1156:1878846
const t72708_evalres = let
    t72709_ar = t5802_g("A#A->A")
    t72710_d = t4066_g("lcm", t72709_ar)
    nothing
end
# source int.ml:1162:1879124
const t72711_evalres = let
    t72712_d = ((t2905_g))(("==", (10, "right")))
    nothing
end
# source int.ml:1164:1879161
const t72713_g = let
    t72714_ar = t5809_g("(x == y) (rel:A->A->bool) <=> rel x y")
    ((t41122_g))(t72714_ar)
end
# source int.ml:1171:1879473
const t72715_g = let
    t72716_ar = t5809_g("real_mod n (x:real) y = ?q. integer q /\\ x - y = q * n")
    ((t41122_g))(t72716_ar)
end
# source int.ml:1174:1879565
const t72717_evalres = let
    t72718_tp = t5809_g("real_mod")
    t72719_ar = ("mod", t72718_tp)
    t72720_d = t4108_g(t72719_ar)
    nothing
end
# source int.ml:1180:1879847
const t72721_evalres = let
    t72722_d = ((t2905_g))(("divides", (12, "right")))
    nothing
end
# source int.ml:1181:1879888
const t72723_evalres = let
    t72724_tp = t5809_g("int_divides:int->int->bool")
    t72725_ar = ("divides", t72724_tp)
    t72726_d = t4108_g(t72725_ar)
    nothing
end
# source int.ml:1183:1879950
const t72727_g = let
    t72728_ar = t5809_g("a divides b <=> ?x:int. b = a * x")
    ((t41122_g))(t72728_ar)
end
# source int.ml:1186:1880024
const t72729_g = let
    t72730_ar = t9360_g(t71599_g)
    t72731_ar = ((t8574_g))(t9550_g)
    t72732_ar = t5809_g("x:int <= x * y <=> &0 <= x * (y - &1)")
    t72733_c = ((t71890_g))(t72732_ar)
    t72734_ar = PCons(t72733_c, NIL)
    t72735_ar = t11320_g(t72734_ar)
    t72736_ar = t5809_g("p \\/ q \\/ r <=> ~q /\\ ~r ==> p")
    t72737_c = ((t14044_g))(t72736_ar)
    t72738_ar = PCons(t72737_c, NIL)
    t72739_ar = t11320_g(t72738_ar)
    t72740_ar = t11388_g(PCons(t72727_g, PCons(t11723_g, PCons(t71532_g, PCons(t71562_g, NIL)))))
    t72741_ar = (((t8548_g))(t72740_ar))(t72739_ar)
    t72742_ar = (((t8548_g))(t72741_ar))(t72735_ar)
    t72743_ar = (((t8548_g))(t72742_ar))(t72731_ar)
    t72744_ar = (((t8548_g))(t72743_ar))(t72730_ar)
    t72745_tp = (((t8548_g))(t72744_ar))(t71933_g)
    t72746_tp = t5809_g("!x y:int. x divides y ==> abs(x) <= abs(y) \\/ y = &0")
    t72747_ar = (t72746_tp, t72745_tp)
    t9927_g(t72747_ar)
end
# source int.ml:1197:1880628
const t72748_evalres = let
    t72749_d = ((t2858_g))("mod")
    nothing
end
# source int.ml:1198:1880652
const t72750_evalres = let
    t72751_tp = t5809_g("int_mod:int->int->int->bool")
    t72752_ar = ("mod", t72751_tp)
    t72753_d = t4108_g(t72752_ar)
    nothing
end
# source int.ml:1200:1880712
const t72754_g = let
    t72755_ar = t5809_g("(mod n) x y = n divides (x - y)")
    ((t41122_g))(t72755_ar)
end
# source int.ml:1203:1880780
const t72756_g = let
    t72757_tp = t11320_g(PCons(t72754_g, PCons(t72713_g, PCons(t72727_g, NIL))))
    t72758_tp = t5809_g("!x y n. (x == y) (mod n) <=> ?d. x - y = n * d")
    t72759_ar = (t72758_tp, t72757_tp)
    t9927_g(t72759_ar)
end
# source int.ml:1207:1880904
const t72760_g = let
    t72761_ar = t8160_g(t72729_g)
    t72762_ar = (((t301_g))(t9046_g))(t72761_ar)
    t72763_ar = ((t8739_g))(t72762_ar)
    t72764_ar = ((t8574_g))(t9550_g)
    t72765_c = ((t6377_g))(t72727_g)
    t72766_c = PCons(t72765_c, NIL)
    t72767_ar = PCons(t72756_g, t72766_c)
    t72768_ar = t11320_g(t72767_ar)
    t72769_ar = (((t8548_g))(t72768_ar))(t72764_ar)
    t72770_ar = (((t8548_g))(t72769_ar))(t72763_ar)
    t72771_tp = (((t8548_g))(t72770_ar))(t71933_g)
    t72772_tp = t5809_g("!x y n:int. abs(x - y) < n /\\ (x == y) (mod n) ==> x = y")
    t72773_ar = (t72772_tp, t72771_tp)
    t9927_g(t72773_ar)
end
# source int.ml:1217:1881386
const t72774_evalres = let
    t72775_tp = t5809_g("int_coprime:int#int->bool")
    t72776_ar = ("coprime", t72775_tp)
    t72777_d = t4108_g(t72776_ar)
    nothing
end
# source int.ml:1219:1881447
const t72778_g = let
    t72779_ar = t5809_g("!a b. coprime(a,b) <=> ?x y. a * x + b * y = &1")
    ((t41122_g))(t72779_ar)
end
# source int.ml:1226:1881775
const t72780_g = let
    l72781_int_ty = t5802_g("int")
    t72782_ar = ((t5990_g))(t72638_g)
    t72783_c = ((t6377_g))(t71780_g)
    t72784_ar = PCons(t72783_c, NIL)
    t72785_ar = t11246_g(t282_g, t72784_ar)
    l72786_INT_POLYEQ_CONV = (((t5919_g))(t72785_ar))(t72782_ar)
    t72787_ar = t5809_g("!a x. a = &0 <=> x = x + a")
    l72788_pth = ((t71890_g))(t72787_ar)
    l72799_is_defined = (t72789_a) -> begin
    @nospecialize t72789_a
        return (t72790_a) -> begin
    @nospecialize t72790_a
            t72791_ar = ((t1840_g))("int_add")
            l72792_mons = (((t548_g))(t72791_ar))(t72790_a)
            t72793_bl = t764_g(t72789_a, l72792_mons)
            t72794_br = false
            if t72793_bl
                t72794_br = t592_g((t72795_a) -> begin
    @nospecialize t72795_a
                    t72796_bl = ml_eq(t72789_a, t72795_a)
                    t72797_br = true
                    if !(t72796_bl)
                        t72798_ar = t2027_g(t72789_a, t72795_a)
                        t72797_br = ml_not(t72798_ar)
                    end
    return t72797_br
end, l72792_mons)
            end
    return t72794_br
end
end
    l72828_ISOLATE_VARIABLE = (t72800_a) -> begin
    @nospecialize t72800_a
        return (t72801_a) -> begin
    @nospecialize t72801_a
            l72802_th = ((l72786_INT_POLYEQ_CONV))(t72801_a)
            l72803_th_ = t5919_g(t6323_g, l72786_INT_POLYEQ_CONV, t72801_a)
            t72804_tryr = nothing
            try
                t72810_tp = t684_g((t72806_a) -> begin
    @nospecialize t72806_a
                    t72807_ar = concl(l72802_th)
                    t72808_ar = rand(t72807_ar)
                    t72809_ar = ((t5817_g))(t72808_ar)
    return (((l72799_is_defined))(t72806_a))(t72809_ar)
end, t72800_a)
                t72804_tryr = (t72810_tp, l72803_th_)
            catch t72811_exn
                if !(t72811_exn isa MLException); rethrow(); end
                t72805_tryd = false
                if !t72805_tryd
                    if ((t72811_exn) isa HolError)
                        t72816_tp = t684_g((t72812_a) -> begin
    @nospecialize t72812_a
                            t72813_ar = concl(l72803_th_)
                            t72814_ar = rand(t72813_ar)
                            t72815_ar = ((t5817_g))(t72814_ar)
    return (((l72799_is_defined))(t72812_a))(t72815_ar)
end, t72800_a)
                        t72804_tryr = (t72816_tp, l72802_th)
                        t72805_tryd = true
                    end
                end
                if !t72805_tryd; rethrow(); end
            end
            t72817_lv = t72804_tryr
            l72818_v = getfield((t72817_lv), 1)
            l72819_th1 = getfield((t72817_lv), 2)
            t72820_ar = concl(l72819_th1)
            t72821_ar = rand(t72820_ar)
            t72822_c = ((t5818_g))(t72821_ar)
            t72823_ar = PCons(t72822_c, PCons(l72818_v, NIL))
            t72824_ar = t6823_g(t72823_ar, l72788_pth)
            l72825_th2 = TRANS(l72819_th1, t72824_ar)
            t72826_ar = ((t5977_g))(t72638_g)
            t72827_ar = ((t5977_g))(t72826_ar)
    return t6333_g(t72827_ar, l72825_th2)
end
end
    l72870_UNWIND_POLYS_CONV = (t72829_a) -> begin
    @nospecialize t72829_a
        t72830_lv = ((t2149_g))(t72829_a)
        l72831_vars = getfield((t72830_lv), 1)
        l72832_bod = getfield((t72830_lv), 2)
        l72833_cjs = ((t2141_g))(l72832_bod)
        t72834_ar = ((l72828_ISOLATE_VARIABLE))(l72831_vars)
        l72835_th1 = t695_g(t72834_ar, l72833_cjs)
        t72836_ar = concl(l72835_th1)
        l72837_eq = ((t5817_g))(t72836_ar)
        t72838_c = t796_g(l72833_cjs, PCons(l72837_eq, NIL))
        t72839_ar = PCons(l72837_eq, t72838_c)
        l72840_bod_ = ((t6506_g))(t72839_ar)
        t72841_ar = mk_eq((l72832_bod, l72840_bod_))
        l72842_th2 = ((t14376_g))(t72841_ar)
        t72843_ar = concl(l72842_th2)
        t72844_ar = rand(t72843_ar)
        t72845_ar = rand(t72844_ar)
        t72846_ar = REFL(t72845_ar)
        t72847_ar = (((t7316_g))(l72835_th1))(t72846_ar)
        l72848_th3 = TRANS(l72842_th2, t72847_ar)
        t72849_ar = concl(l72848_th3)
        t72850_ar = rand(t72849_ar)
        t72851_ar = ((t5817_g))(t72850_ar)
        l72852_v = ((t5818_g))(t72851_ar)
        t72853_ar = t796_g(l72831_vars, PCons(l72852_v, NIL))
        l72854_vars_ = ml_append_list(t72853_ar, PCons(l72852_v, NIL))
        t72855_ar = (((t7337_g))(l72852_v))(l72848_th3)
        t72856_ar = ((t10225_g))(t11624_g)
        t72857_ar = ((t5977_g))(t72856_ar)
        l72858_th4 = t6333_g(t72857_ar, t72855_ar)
        l72864_IMP_RULE = (t72859_a) -> begin
    @nospecialize t72859_a
            return (t72860_a) -> begin
    @nospecialize t72860_a
                t72861_ar = ASSUME(l72832_bod)
                t72862_ar = t450_g(t6974_g, t72860_a, t72861_ar)
                t72863_ar = t450_g(t7028_g, t72859_a, t72862_ar)
    return t6670_g(t72863_ar)
end
end
        t72865_ar = (((l72864_IMP_RULE))(l72854_vars_))(l72831_vars)
        t72866_ar = (((l72864_IMP_RULE))(l72831_vars))(l72854_vars_)
        l72867_th5 = (((t6692_g))(t72866_ar))(t72865_ar)
        t72868_ar = t796_g(l72831_vars, PCons(l72852_v, NIL))
        t72869_ar = t450_g(t7337_g, t72868_ar, l72858_th4)
    return TRANS(l72867_th5, t72869_ar)
end
    l72871_zero_tm = t5809_g("&0")
    l72872_one_tm = t5809_g("&1")
    l72873_mul_tm = t5809_g("(int_mul)")
    l72874_add_tm = t5809_g("(int_add)")
    l72875_neg_tm = t5809_g("(int_neg)")
    l72876_dest_mul = ((t2115_g))(l72873_mul_tm)
    l72877_dest_add = ((t2115_g))(l72874_add_tm)
    l72878_mk_mul = ((t2126_g))(l72873_mul_tm)
    l72879_mk_add = ((t2126_g))(l72874_add_tm)
    l72885_scrub_var = (t72880_a) -> begin
    @nospecialize t72880_a
        return (t72881_a) -> begin
    @nospecialize t72881_a
            l72882_ps = (((t548_g))(l72876_dest_mul))(t72881_a)
            l72883_ps_ = t796_g(l72882_ps, PCons(t72880_a, NIL))
            t72884_ifr = nothing
            if (ml_eq(l72883_ps_, NIL))
                t72884_ifr = l72872_one_tm
            else
                t72884_ifr = t476_g(l72878_mk_mul, l72883_ps_)
            end
    return t72884_ifr
end
end
    l72893_find_multipliers = (t72886_a) -> begin
    @nospecialize t72886_a
        return (t72887_a) -> begin
    @nospecialize t72887_a
            l72889_mons1 = t640_g((t72888_a) -> begin
    @nospecialize t72888_a
    return t2027_g(t72886_a, t72888_a)
end, t72887_a)
            t72890_ar = ((l72885_scrub_var))(t72886_a)
            l72891_mons2 = (((t339_g))(t72890_ar))(l72889_mons1)
            t72892_ifr = nothing
            if (ml_eq(l72891_mons2, NIL))
                t72892_ifr = l72871_zero_tm
            else
                t72892_ifr = t476_g(l72879_mk_add, l72891_mons2)
            end
    return t72892_ifr
end
end
    l72909_isolate_monomials = (t72894_a) -> begin
    @nospecialize t72894_a
        return (t72895_a) -> begin
    @nospecialize t72895_a
            t72896_ar = (((t548_g))(l72877_dest_add))(t72895_a)
            t72900_lv = t653_g((t72897_a) -> begin
    @nospecialize t72897_a
                t72898_ar = frees(t72897_a)
                t72899_ar = t790_g(t72898_ar, t72894_a)
    return ml_eq(t72899_ar, NIL)
end, t72896_ar)
            l72901_cmons = getfield((t72900_lv), 1)
            l72902_vmons = getfield((t72900_lv), 2)
            l72904_cofactors = (((t339_g))((t72903_a) -> begin
    @nospecialize t72903_a
    return (((l72893_find_multipliers))(t72903_a))(l72902_vmons)
end))(t72894_a)
            t72905_ifr = nothing
            if (ml_eq(l72901_cmons, NIL))
                t72905_ifr = l72871_zero_tm
            else
                t72906_tp = t476_g(l72879_mk_add, l72901_cmons)
                t72907_ar = (l72875_neg_tm, t72906_tp)
                t72905_ifr = mk_comb(t72907_ar)
            end
            l72908_cnc = t72905_ifr
    return (l72904_cofactors, l72908_cnc)
end
end
    l72927_isolate_variables = (t72910_a) -> begin
    @nospecialize t72910_a
        return (t72911_a) -> begin
    @nospecialize t72911_a
            return (t72912_a) -> begin
    @nospecialize t72912_a
                l72914_vars = t640_g((t72913_a) -> begin
    @nospecialize t72913_a
    return vfree_in(t72913_a, t72912_a)
end, t72910_a)
                t72915_lv = (((l72909_isolate_monomials))(l72914_vars))(t72912_a)
                l72916_qs = getfield((t72915_lv), 1)
                l72917_p = getfield((t72915_lv), 2)
                t72918_ar = ml_append_list(l72916_qs, t72911_a)
                l72921_rs = t640_g((t72919_a) -> begin
    @nospecialize t72919_a
                    t72920_ar = type_of(t72919_a)
    return ml_eq(t72920_ar, l72781_int_ty)
end, t72918_ar)
                l72922_rs = (((t72695_g))(l72921_rs))(l72917_p)
                t72923_ar = ((t632_g))(l72916_qs)
                t72924_ar = t724_g(t72923_ar, l72922_rs)
                t72925_ar = ml_fst(t72924_ar)
                t72926_tp = t842_g(t72925_ar, l72914_vars)
    return (t72912_a, t72926_tp)
end
end
end
    l72933_subst_in_poly = (t72928_a) -> begin
    @nospecialize t72928_a
        return (t72929_a) -> begin
    @nospecialize t72929_a
            t72930_ar = vsubst(t72928_a, t72929_a)
            t72931_ar = ((t72638_g))(t72930_ar)
            t72932_ar = concl(t72931_ar)
    return ((t5819_g))(t72932_ar)
end
end
    t72934_cell = MLRef(nothing)
    t72934_cell[] = (t72935_a) -> begin
    @nospecialize t72935_a
        return (t72936_a) -> begin
    @nospecialize t72936_a
            return (t72937_a) -> begin
    @nospecialize t72937_a
                t72938_ifr = nothing
                if (ml_eq(t72935_a, NIL))
                    t72938_ifr = NIL
                else
                    t72939_ar = (((l72927_isolate_variables))(t72935_a))(t72936_a)
                    t72940_lv = t695_g(t72939_ar, t72937_a)
                    l72941_eq = getfield((t72940_lv), 1)
                    l72942_cfs = getfield((t72940_lv), 2)
                    t72943_ar = (((t339_g))(ml_snd))(l72942_cfs)
                    l72944_evs_ = t796_g(t72935_a, t72943_ar)
                    t72945_ar = t796_g(t72937_a, PCons(l72941_eq, NIL))
                    t72946_ar = ((l72933_subst_in_poly))(l72942_cfs)
                    l72947_eqs_ = (((t339_g))(t72946_ar))(t72945_ar)
                    t72948_ar = ((((t72934_cell[]))(l72944_evs_))(t72936_a))(l72947_eqs_)
                    t72938_ifr = ml_append_list(l72942_cfs, t72948_ar)
                end
    return t72938_ifr
end
end
end
    t72949_cell = MLRef(nothing)
    t72949_cell[] = (t72950_a) -> begin
    @nospecialize t72950_a
        return (t72951_a) -> begin
    @nospecialize t72951_a
            t72952_scrut = t72950_a
            t72953_m = nothing
            t72954_md = false
            if !t72954_md
                if ((t72952_scrut) isa PNil)
                    t72953_m = REFL(t72951_a)
                    t72954_md = true
                end
            end
            if !t72954_md
                l72956_gv = nothing
                l72955_ogvs = nothing
                if ((t72952_scrut) isa PCons)
                    l72956_gv = getfield((t72952_scrut), :head)
                    l72955_ogvs = getfield((t72952_scrut), :tail)
                    t72957_ar = ((t72949_cell[]))(l72955_ogvs)
                    t72958_ar = ((t6052_g))(t72957_ar)
                    t72959_ar = ((t5898_g))(l72956_gv)
                    t72953_m = t5919_g(t72959_ar, t72958_ar, t72951_a)
                    t72954_md = true
                end
            end
            if !t72954_md
                throw(Match_failure("int.ml", 1297, 4))
            end
    return t72953_m
end
end
    l72977_GENVAR_EXISTS_TAC = (t72960_a) -> begin
    @nospecialize t72960_a
        l72963_gl = t72960_a
        l72961_asl = getfield((t72960_a), 1)
        l72962_w = getfield((t72960_a), 2)
        t72964_ar = ((t2149_g))(l72962_w)
        l72965_evs = ml_fst(t72964_ar)
        l72966_n = t1760_g(l72963_gl)
        t72967_ar = ((t632_g))(l72965_evs)
        t72968_ar = ml_iadd(l72966_n, t72967_ar)
        t72969_ar = ml_isub(t72968_ar, 1)
        t72970_ar = t584_g(l72966_n, t72969_ar)
        l72975_gvs = t384_g((t72971_a) -> begin
    @nospecialize t72971_a
            return (t72972_a) -> begin
    @nospecialize t72972_a
                t72973_tp = type_of(t72971_a)
                t72974_ar = (t72972_a, t72973_tp)
    return t1683_g(t72974_ar)
end
end, l72965_evs, t72970_ar)
        t72976_ar = ((t72949_cell[]))(l72975_gvs)
    return (((t8871_g))(t72976_ar))(l72963_gl)
end
    l73002_EXISTS_POLY_TAC = (t72978_a) -> begin
    @nospecialize t72978_a
        l72981_gl = t72978_a
        l72979_asl = getfield((t72978_a), 1)
        l72980_w = getfield((t72978_a), 2)
        t72982_lv = ((t2149_g))(l72980_w)
        l72983_evs = getfield((t72982_lv), 1)
        l72984_bod = getfield((t72982_lv), 2)
        t72987_ar = ((t425_g))((t72985_a) -> begin
    @nospecialize t72985_a
            t72986_ar = type_of(t72985_a)
    return ml_eq(t72986_ar, l72781_int_ty)
end)
        t72988_ar = (((t301_g))(t72987_ar))(t5818_g)
        t72989_ar = (((t301_g))(t72988_ar))(concl)
        t72990_ar = (((t301_g))(t72989_ar))(ml_snd)
        l72991_ps = t669_g(t72990_ar, l72979_asl)
        t72992_ar = ((t2141_g))(l72984_bod)
        t72993_ar = (((t339_g))(t5818_g))(t72992_ar)
        l72994_cfs = ((((t72934_cell[]))(l72983_evs))(l72991_ps))(t72993_ar)
        t72995_ar = ((t8871_g))(t72694_g)
        t72996_ar = ((t8710_g))(t9046_g)
        t72997_ar = ((t8574_g))(t72996_ar)
        t72999_ar = (((t339_g))((t72998_a) -> begin
    @nospecialize t72998_a
    return t1060_g(t72998_a, l72994_cfs, l72871_zero_tm)
end))(l72983_evs)
        t73000_ar = t8592_g(t9224_g, t72999_ar)
        t73001_ar = (((t8548_g))(t73000_ar))(t72997_ar)
    return ((((t8548_g))(t73001_ar))(t72995_ar))(l72981_gl)
end
    t73003_ar = t5809_g("~(x = y) ==> x = y \\/ p ==> p")
    t73004_ar = t17440_g(NIL, t73003_ar)
    t73005_ar = t8160_g(t73004_ar)
    l73006_SCRUB_NEQ_TAC = (((t301_g))(t9360_g))(t73005_ar)
    t73007_ar = ((t6261_g))(l72786_INT_POLYEQ_CONV)
    t73008_ar = ((t8871_g))(t73007_ar)
    t73009_ar = ((t8574_g))(t9020_g)
    t73010_ar = ((t284_g))(t8567_g)
    t73011_ar = ((t8728_g))(t73010_ar)
    t73012_ar = t5809_g("a \\/ (b /\\ c) <=> (a \\/ b) /\\ (a \\/ c)")
    t73013_c = ((t14044_g))(t73012_ar)
    t73014_c = PCons(t73013_c, NIL)
    t73015_c = ((t6377_g))(t71562_g)
    t73016_ar = PCons(t73015_c, t73014_c)
    t73017_ar = t11320_g(t73016_ar)
    t73018_ar = ((t6261_g))(l72786_INT_POLYEQ_CONV)
    t73019_ar = ((t8871_g))(t73018_ar)
    t73020_ar = (((t301_g))(t9046_g))(t5870_g)
    t73021_ar = t9571_g(t73020_ar)
    t73022_ar = ((t8574_g))(t73021_ar)
    t73023_ar = t11320_g(PCons(t11702_g, PCons(t11705_g, PCons(t11687_g, PCons(t11690_g, NIL)))))
    t73024_ar = t9571_g(l73006_SCRUB_NEQ_TAC)
    t73025_ar = ((t8574_g))(t73024_ar)
    t73026_ar = ((t5947_g))(l72870_UNWIND_POLYS_CONV)
    t73027_ar = ((t8871_g))(t73026_ar)
    t73028_ar = t11320_g(PCons(t11702_g, PCons(t11705_g, PCons(t11687_g, PCons(t11690_g, NIL)))))
    t73029_ar = (((t8551_g))(t9550_g))(t9062_g)
    t73030_ar = ((t8574_g))(t73029_ar)
    t73031_ar = t11320_g(PCons(t72778_g, PCons(t72756_g, PCons(t72727_g, NIL))))
    t73032_ar = (((t8548_g))(t73031_ar))(t73030_ar)
    t73033_ar = (((t8548_g))(t73032_ar))(t73028_ar)
    t73034_ar = (((t8548_g))(t73033_ar))(t73027_ar)
    t73035_ar = (((t8548_g))(t73034_ar))(t73025_ar)
    t73036_ar = (((t8548_g))(t73035_ar))(t73023_ar)
    t73037_ar = (((t8548_g))(t73036_ar))(t73022_ar)
    t73038_ar = (((t8548_g))(t73037_ar))(t73019_ar)
    t73039_ar = (((t8548_g))(t73038_ar))(t73017_ar)
    t73040_ar = (((t8548_g))(t73039_ar))(t73011_ar)
    t73041_ar = (((t8548_g))(t73040_ar))(t73009_ar)
    t73042_ar = (((t8548_g))(t73041_ar))(l72977_GENVAR_EXISTS_TAC)
    t73043_ar = (((t8548_g))(t73042_ar))(t73008_ar)
    (((t8548_g))(t73043_ar))(l73002_EXISTS_POLY_TAC)
end
# source int.ml:1333:1886807
function t73044_g(t73045_a)
    @nospecialize t73045_a
    return t9927_g((t73045_a, t72780_g))
end
# source int.ml:1339:1887095
const t73046_g = let
    t73047_ar = ((t8871_g))(t72694_g)
    t73048_ar = ((t8710_g))(t9046_g)
    t73049_ar = ((t8574_g))(t73048_ar)
    t73050_ar = (((t8548_g))(t8963_g))(t73049_ar)
    t73051_c = (((t8548_g))(t73050_ar))(t73047_ar)
    t73052_c = PCons(t73051_c, NIL)
    t73053_ar = t9360_g(t71611_g)
    t73054_c = (((t8548_g))(t73053_ar))(t71933_g)
    t73055_ar = PCons(t73054_c, t73052_c)
    t73056_ar = t5809_g("&1 * abs n <= abs(q - m div n) * abs n /\\\n    abs(m rem n - r) = abs((q - m div n) * n)\n    ==> ~(abs(m rem n - r) < abs n)")
    t73057_ar = ((t71890_g))(t73056_ar)
    t73058_ar = t9360_g(t73057_ar)
    t73059_ar = t5809_g("~p ==> p ==> q")
    t73060_ar = ((t14044_g))(t73059_ar)
    t73061_c = t9360_g(t73060_ar)
    t73062_c = PCons(t73061_c, NIL)
    t73063_ar = PCons(t71933_g, t73062_c)
    t73064_ar = t5809_g("abs(m rem n - r) < abs n")
    t73065_ar = (((t9575_g))(t73064_ar))(t9046_g)
    t73066_ar = ((t8871_g))(t72694_g)
    t73067_ar = ((t8710_g))(t9046_g)
    t73068_ar = ((t8574_g))(t73067_ar)
    t73069_c = (((t8548_g))(t73068_ar))(t73066_ar)
    t73070_ar = PCons(t73069_c, PCons(t8567_g, NIL))
    t73071_ar = t5809_g("m div n = q")
    t73072_ar = t13728_g(t73071_ar)
    t73073_ar = t8160_g(t72176_g)
    t73074_ar = t5809_g("m:int")
    t73075_ar = ((t6794_g))(t73074_ar)
    t73076_ar = (((t301_g))(t9517_g))(t73075_ar)
    t73077_ar = (((t301_g))(t73076_ar))(t73073_ar)
    t73078_ar = t9477_g(t73077_ar)
    t73079_ar = t5809_g("~(n = &0)")
    t73080_ar = (((t9575_g))(t73079_ar))(t9046_g)
    t73081_ar = ((t8574_g))(t9225_g)
    t73082_ar = (((t8548_g))(t73081_ar))(t9550_g)
    t73083_ar = (((t8548_g))(t73082_ar))(t73080_ar)
    t73084_ar = (((t8549_g))(t73083_ar))(PCons(t71933_g, PCons(t8567_g, NIL)))
    t73085_ar = (((t8548_g))(t73084_ar))(t73078_ar)
    t73086_ar = (((t8548_g))(t73085_ar))(t73072_ar)
    t73087_ar = (((t8549_g))(t73086_ar))(t73070_ar)
    t73088_ar = (((t8548_g))(t73087_ar))(t73065_ar)
    t73089_ar = (((t8549_g))(t73088_ar))(t73063_ar)
    t73090_ar = (((t8548_g))(t73089_ar))(t73058_ar)
    t73091_ar = (((t8548_g))(t73090_ar))(t9267_g)
    t73092_tp = (((t8549_g))(t73091_ar))(t73055_ar)
    t73093_tp = t5809_g("!m n q r. m = q * n + r /\\ &0 <= r /\\ r < abs n\n             ==> m div n = q /\\ m rem n = r")
    t73094_ar = (t73093_tp, t73092_tp)
    t9927_g(t73094_ar)
end
# source int.ml:1357:1887933
const t73095_g = let
    t73096_tp = t17435_g(PCons(t73046_g, NIL))
    t73097_tp = t5809_g("!m n q r. m = q * n + r /\\ &0 <= r /\\ r < abs n\n             ==> m div n = q")
    t73098_ar = (t73097_tp, t73096_tp)
    t9927_g(t73098_ar)
end
# source int.ml:1362:1888073
const t73099_g = let
    t73100_tp = t17435_g(PCons(t73046_g, NIL))
    t73101_tp = t5809_g("!m n q r. m = q * n + r /\\ &0 <= r /\\ r < abs n\n             ==> m rem n = r")
    t73102_ar = (t73101_tp, t73100_tp)
    t9927_g(t73102_ar)
end
# source int.ml:1367:1888215
const t73103_initres = let
    t73104_ar = t9360_g(t73046_g)
    t73105_ar = t5809_g("(p ==> q) /\\ (p ==> r) <=> p ==> q /\\ r")
    t73106_c = ((t14044_g))(t73105_ar)
    t73107_ar = PCons(t73106_c, NIL)
    t73108_ar = t11320_g(t73107_ar)
    t73109_ar = ((t11330_g))(PCons(t72197_g, PCons(t72201_g, NIL)))
    t73110_ar = t5809_g("n:int = &0")
    t73111_ar = t13728_g(t73110_ar)
    t73112_ar = ((t8574_g))(t9225_g)
    t73113_ar = t11320_g(PCons(t11672_g, NIL))
    t73114_ar = (((t8548_g))(t73113_ar))(t73112_ar)
    t73115_ar = (((t8548_g))(t73114_ar))(t73111_ar)
    t73116_ar = (((t8548_g))(t73115_ar))(t73109_ar)
    t73117_ar = (((t8548_g))(t73116_ar))(t73108_ar)
    t73118_ar = (((t8548_g))(t73117_ar))(t9550_g)
    t73119_ar = (((t8548_g))(t73118_ar))(t73104_ar)
    t73120_tp = (((t8548_g))(t73119_ar))(t71933_g)
    t73121_tp = t5809_g("(!m n. (~(n = &0) ==> &0 <= m) /\\ m < n ==> m div n = &0) /\\\n   (!m n. (~(n = &0) ==> &0 <= m) /\\ m < n ==> m rem n = m)")
    t73122_ar = (t73121_tp, t73120_tp)
    t73123_lv = t301_g(t6602_g, t9927_g, t73122_ar)
    l73124_INT_DIV_LT = getfield((t73123_lv), 1)
    l73125_INT_REM_LT = getfield((t73123_lv), 2)
    (l73124_INT_DIV_LT, l73125_INT_REM_LT)
end
const t73126_g = getfield(t73103_initres, 1)
const t73127_g = getfield(t73103_initres, 2)
# source int.ml:1375:1888661
const t73128_initres = let
    t73129_c = t5809_g("n:int")
    t73130_c = PCons(t73129_c, NIL)
    t73131_c = t5809_g("m:int")
    t73132_ar = PCons(t73131_c, t73130_c)
    t73133_ar = t6823_g(t73132_ar, t72176_g)
    t73134_ar = ((t9046_g))(t73133_ar)
    t73135_ar = t9360_g(t73046_g)
    t73136_ar = ((t11330_g))(PCons(t72197_g, PCons(t72201_g, PCons(t71693_g, NIL))))
    t73137_ar = t5809_g("n:int = &0")
    t73138_ar = t13728_g(t73137_ar)
    t73139_ar = ((t8574_g))(t9225_g)
    t73140_ar = t11320_g(PCons(t11672_g, NIL))
    t73141_ar = (((t8548_g))(t73140_ar))(t73139_ar)
    t73142_ar = (((t8548_g))(t73141_ar))(t73138_ar)
    t73143_ar = (((t8548_g))(t73142_ar))(t73136_ar)
    t73144_ar = (((t8548_g))(t73143_ar))(t73135_ar)
    t73145_ar = (((t8548_g))(t73144_ar))(t73134_ar)
    t73146_tp = (((t8548_g))(t73145_ar))(t71933_g)
    t73147_tp = t5809_g("(!m n. m div (--n) = --(m div n)) /\\\n   (!m n. m rem (--n) = m rem n)")
    t73148_ar = (t73147_tp, t73146_tp)
    t73149_lv = t301_g(t6602_g, t9927_g, t73148_ar)
    l73150_INT_DIV_RNEG = getfield((t73149_lv), 1)
    l73151_INT_REM_RNEG = getfield((t73149_lv), 2)
    (l73150_INT_DIV_RNEG, l73151_INT_REM_RNEG)
end
const t73152_g = getfield(t73128_initres, 1)
const t73153_g = getfield(t73128_initres, 2)
# source int.ml:1385:1889046
const t73154_g = let
    t73155_tp = t11320_g(PCons(t71365_g, PCons(t71533_g, PCons(t73153_g, PCons(t71534_g, NIL)))))
    t73156_tp = t5809_g("!x y. x rem (abs y) = x rem y")
    t73157_ar = (t73156_tp, t73155_tp)
    t9927_g(t73157_ar)
end
# source int.ml:1389:1889182
const t73158_g = let
    t73159_ar = ((t17434_g))(PCons(t72176_g, NIL))
    t73160_ar = t11320_g(PCons(t71686_g, PCons(t71551_g, NIL)))
    t73161_ar = t5809_g("&0:int")
    t73162_ar = ((t9224_g))(t73161_ar)
    t73163_ar = t9360_g(t73099_g)
    t73164_ar = ((t11330_g))(PCons(t72201_g, NIL))
    t73165_ar = t5809_g("n:int = &0")
    t73166_ar = t13728_g(t73165_ar)
    t73167_ar = ((t8574_g))(t9225_g)
    t73168_ar = (((t8548_g))(t73167_ar))(t73166_ar)
    t73169_ar = (((t8548_g))(t73168_ar))(t73164_ar)
    t73170_ar = (((t8548_g))(t73169_ar))(t73163_ar)
    t73171_ar = (((t8548_g))(t73170_ar))(t73162_ar)
    t73172_ar = (((t8548_g))(t73171_ar))(t73160_ar)
    t73173_tp = (((t8548_g))(t73172_ar))(t73159_ar)
    t73174_tp = t5809_g("!m n. (m rem n) rem n = m rem n")
    t73175_ar = (t73174_tp, t73173_tp)
    t9927_g(t73175_ar)
end
# source int.ml:1397:1889470
const t73176_g = let
    t73177_ar = ((t8871_g))(t72694_g)
    t73178_ar = ((t11397_g))(NIL)
    t73179_c = t5809_g("p:int")
    t73180_c = PCons(t73179_c, NIL)
    t73181_c = t5809_g("n:int")
    t73182_ar = PCons(t73181_c, t73180_c)
    t73183_ar = t6823_g(t73182_ar, t72176_g)
    t73184_ar = ((t9046_g))(t73183_ar)
    t73185_ar = t5809_g("n div p + d")
    t73186_ar = ((t9224_g))(t73185_ar)
    t73187_ar = t9360_g(t73099_g)
    t73188_ar = ((t11330_g))(PCons(t72201_g, PCons(t71686_g, PCons(t71551_g, NIL))))
    t73189_ar = t5809_g("p:int = &0")
    t73190_ar = t13728_g(t73189_ar)
    t73191_ar = t9477_g(t8981_g)
    t73192_ar = t5809_g("d:int")
    t73193_ar = ((t9222_g))(t73192_ar)
    t73194_ar = t11320_g(PCons(t11723_g, PCons(t71576_g, NIL)))
    t73195_ar = (((t8548_g))(t73194_ar))(t73193_ar)
    t73196_ar = (((t8548_g))(t73195_ar))(t73191_ar)
    t73197_ar = (((t8548_g))(t73196_ar))(t73190_ar)
    t73198_ar = (((t8548_g))(t73197_ar))(t73188_ar)
    t73199_ar = (((t8548_g))(t73198_ar))(t73187_ar)
    t73200_ar = (((t8548_g))(t73199_ar))(t73186_ar)
    t73201_ar = (((t8548_g))(t73200_ar))(t73184_ar)
    t73202_ar = (((t8548_g))(t73201_ar))(t73178_ar)
    t73203_c = (((t8548_g))(t73202_ar))(t73177_ar)
    t73204_c = PCons(t73203_c, NIL)
    t73205_ar = ((t8871_g))(t72694_g)
    t73206_ar = ((t11330_g))(NIL)
    t73207_c = t5809_g("p:int")
    t73208_c = PCons(t73207_c, NIL)
    t73209_c = t5809_g("n:int")
    t73210_ar = PCons(t73209_c, t73208_c)
    t73211_ar = t6823_g(t73210_ar, t72180_g)
    t73212_ar = ((t9046_g))(t73211_ar)
    t73213_c = t5809_g("p:int")
    t73214_c = PCons(t73213_c, NIL)
    t73215_c = t5809_g("m:int")
    t73216_ar = PCons(t73215_c, t73214_c)
    t73217_ar = t6823_g(t73216_ar, t72180_g)
    t73218_ar = ((t9046_g))(t73217_ar)
    t73219_ar = t5809_g("m div p - n div p")
    t73220_ar = ((t9224_g))(t73219_ar)
    t73221_ar = (((t8548_g))(t9020_g))(t73220_ar)
    t73222_ar = (((t8548_g))(t73221_ar))(t73218_ar)
    t73223_ar = (((t8548_g))(t73222_ar))(t73212_ar)
    t73224_ar = (((t8548_g))(t73223_ar))(t73206_ar)
    t73225_c = (((t8548_g))(t73224_ar))(t73205_ar)
    t73226_ar = PCons(t73225_c, t73204_c)
    t73227_ar = t11320_g(PCons(t72756_g, NIL))
    t73228_ar = ((t8574_g))(t9225_g)
    t73229_ar = (((t8548_g))(t73228_ar))(t73227_ar)
    t73230_ar = (((t8548_g))(t73229_ar))(t9062_g)
    t73231_tp = (((t8549_g))(t73230_ar))(t73226_ar)
    t73232_tp = t5809_g("!m n p. m rem p = n rem p <=> (m == n) (mod p)")
    t73233_ar = (t73232_tp, t73231_tp)
    t9927_g(t73233_ar)
end
# source int.ml:1413:1890215
const t73234_initres = let
    t73235_ar = t9360_g(t73046_g)
    t73236_ar = ((t11330_g))(PCons(t72197_g, PCons(t72201_g, NIL)))
    t73237_ar = t5809_g("n:int = &0")
    t73238_ar = t13728_g(t73237_ar)
    t73239_ar = t11320_g(PCons(t11672_g, NIL))
    t73240_ar = (((t8548_g))(t73239_ar))(t9225_g)
    t73241_ar = (((t8548_g))(t73240_ar))(t73238_ar)
    t73242_ar = (((t8548_g))(t73241_ar))(t73236_ar)
    t73243_ar = (((t8548_g))(t73242_ar))(t73235_ar)
    t73244_tp = (((t8548_g))(t73243_ar))(t71933_g)
    t73245_tp = t5809_g("(!n. &0 div n = &0) /\\ (!n. &0 rem n = &0)")
    t73246_ar = (t73245_tp, t73244_tp)
    t73247_lv = t301_g(t6602_g, t9927_g, t73246_ar)
    l73248_INT_DIV_ZERO = getfield((t73247_lv), 1)
    l73249_INT_REM_ZERO = getfield((t73247_lv), 2)
    (l73248_INT_DIV_ZERO, l73249_INT_REM_ZERO)
end
const t73250_g = getfield(t73234_initres, 1)
const t73251_g = getfield(t73234_initres, 2)
# source int.ml:1420:1890500
const t73252_g = let
    t73253_ar = ((t8871_g))(t73044_g)
    t73254_ar = t11320_g(PCons(t73176_g, NIL))
    t73255_ar = t5809_g("n:int")
    t73256_ar = (((t6794_g))(t73255_ar))(t73251_g)
    t73257_ar = t5870_g(t73256_ar)
    t73258_ar = t8981_g(t73257_ar)
    t73259_ar = ((t8574_g))(t9225_g)
    t73260_ar = (((t8548_g))(t73259_ar))(t73258_ar)
    t73261_ar = (((t8548_g))(t73260_ar))(t73254_ar)
    t73262_tp = (((t8548_g))(t73261_ar))(t73253_ar)
    t73263_tp = t5809_g("!m n. m rem n = &0 <=> n divides m")
    t73264_ar = (t73263_tp, t73262_tp)
    t9927_g(t73264_ar)
end
# source int.ml:1426:1890694
const t73265_g = let
    t73266_ar = ((t8871_g))(t72694_g)
    t73267_c = ((t6377_g))(t73252_g)
    t73268_ar = PCons(t73267_c, NIL)
    t73269_ar = t11320_g(t73268_ar)
    t73270_c = t5809_g("n:int")
    t73271_c = PCons(t73270_c, NIL)
    t73272_c = t5809_g("m:int")
    t73273_ar = PCons(t73272_c, t73271_c)
    t73274_ar = t6823_g(t73273_ar, t72180_g)
    t73275_ar = ((t9046_g))(t73274_ar)
    t73276_ar = ((t8574_g))(t9225_g)
    t73277_ar = t11320_g(PCons(t11672_g, NIL))
    t73278_ar = (((t8548_g))(t73277_ar))(t73276_ar)
    t73279_ar = (((t8548_g))(t73278_ar))(t73275_ar)
    t73280_ar = (((t8548_g))(t73279_ar))(t73269_ar)
    t73281_tp = (((t8548_g))(t73280_ar))(t73266_ar)
    t73282_tp = t5809_g("(!m n. n * m div n = m <=> n divides m) /\\\n   (!m n. m div n * n = m <=> n divides m)")
    t73283_ar = (t73282_tp, t73281_tp)
    t9927_g(t73283_ar)
end
# source int.ml:1433:1890985
const t73284_g = let
    t73285_c = ((t6377_g))(t73176_g)
    t73286_ar = PCons(t73285_c, PCons(t73158_g, NIL))
    t73287_tp = t11320_g(t73286_ar)
    t73288_tp = t5809_g("!x y n. (x rem n == y) (mod n) <=> (x == y) (mod n)")
    t73289_ar = (t73288_tp, t73287_tp)
    t9927_g(t73289_ar)
end
# source int.ml:1437:1891116
const t73290_g = let
    t73291_c = ((t6377_g))(t73176_g)
    t73292_ar = PCons(t73291_c, PCons(t73158_g, NIL))
    t73293_tp = t11320_g(t73292_ar)
    t73294_tp = t5809_g("!x y n. (x == y rem n) (mod n) <=> (x == y) (mod n)")
    t73295_ar = (t73294_tp, t73293_tp)
    t9927_g(t73295_ar)
end
# source int.ml:1441:1891247
const t73296_g = let
    t73297_ar = ((t8871_g))(t73044_g)
    t73298_ar = t11320_g(PCons(t73284_g, NIL))
    t73299_tp = (((t8548_g))(t73298_ar))(t73297_ar)
    t73300_tp = t5809_g("!m n. (m rem n == m) (mod n)")
    t73301_ar = (t73300_tp, t73299_tp)
    t9927_g(t73301_ar)
end
# source int.ml:1445:1891370
const t73302_g = let
    t73303_ar = ((t8871_g))(t73044_g)
    t73304_c = t5809_g("n * p:int")
    t73305_c = PCons(t73304_c, NIL)
    t73306_c = t5809_g("m:int")
    t73307_ar = PCons(t73306_c, t73305_c)
    t73308_ar = t6879_g(t73307_ar, t73296_g)
    t73309_c = ((t9046_g))(t73308_ar)
    t73310_c = PCons(t73309_c, NIL)
    t73311_c = t5809_g("n * p:int")
    t73312_c = PCons(t73311_c, NIL)
    t73313_c = t5809_g("m:int")
    t73314_ar = PCons(t73313_c, t73312_c)
    t73315_ar = t6879_g(t73314_ar, t73296_g)
    t73316_c = ((t9046_g))(t73315_ar)
    t73317_ar = PCons(t73316_c, t73310_c)
    t73318_ar = t11320_g(PCons(t73176_g, NIL))
    t73319_ar = ((t8574_g))(t9550_g)
    t73320_ar = (((t8548_g))(t73319_ar))(t73318_ar)
    t73321_ar = (((t8549_g))(t73320_ar))(t73317_ar)
    t73322_tp = (((t8548_g))(t73321_ar))(t73303_ar)
    t73323_tp = t5809_g("(!m n p. m rem (n * p) rem n = m rem n) /\\\n   (!m n p. m rem (n * p) rem p = m rem p)")
    t73324_ar = (t73323_tp, t73322_tp)
    t9927_g(t73324_ar)
end
# source int.ml:1453:1891696
const t73325_g = let
    t73326_tp = t17435_g(PCons(t72176_g, PCons(t73296_g, NIL)))
    t73327_tp = t5809_g("!a n:int. ~(n = &0) ==> ?x. &0 <= x /\\ x < abs n /\\ (x == a) (mod n)")
    t73328_ar = (t73327_tp, t73326_tp)
    t9927_g(t73328_ar)
end
# source int.ml:1457:1891852
const t73329_g = let
    t73330_ar = t11320_g(PCons(t73296_g, NIL))
    t73331_ar = t5809_g("(a:int == b) (mod n) ==> (--a == --b) (mod n)")
    t73332_ar = t73044_g(t73331_ar)
    t73333_ar = t9360_g(t73332_ar)
    t73334_ar = t11320_g(PCons(t73176_g, NIL))
    t73335_ar = ((t8574_g))(t9225_g)
    t73336_ar = (((t8548_g))(t73335_ar))(t73334_ar)
    t73337_ar = (((t8548_g))(t73336_ar))(t73333_ar)
    t73338_tp = (((t8548_g))(t73337_ar))(t73330_ar)
    t73339_tp = t5809_g("!n p. --(n rem p) rem p = --n rem p")
    t73340_ar = (t73339_tp, t73338_tp)
    t9927_g(t73340_ar)
end
# source int.ml:1464:1892089
const t73341_g = let
    t73342_ar = t11320_g(PCons(t73296_g, NIL))
    t73343_ar = t5809_g("(x:int == x') (mod n) /\\ (y == y') (mod n)\n    ==> (x + y == x' + y') (mod n)")
    t73344_ar = t73044_g(t73343_ar)
    t73345_ar = t9360_g(t73344_ar)
    t73346_ar = t11320_g(PCons(t73176_g, NIL))
    t73347_ar = ((t8574_g))(t9225_g)
    t73348_ar = (((t8548_g))(t73347_ar))(t73346_ar)
    t73349_ar = (((t8548_g))(t73348_ar))(t73345_ar)
    t73350_tp = (((t8548_g))(t73349_ar))(t73342_ar)
    t73351_tp = t5809_g("!m n p. (m rem p + n rem p) rem p = (m + n) rem p")
    t73352_ar = (t73351_tp, t73350_tp)
    t9927_g(t73352_ar)
end
# source int.ml:1471:1892370
const t73353_g = let
    t73354_ar = t11320_g(PCons(t73296_g, NIL))
    t73355_ar = t5809_g("(x:int == x') (mod n) /\\ (y == y') (mod n)\n    ==> (x - y == x' - y') (mod n)")
    t73356_ar = t73044_g(t73355_ar)
    t73357_ar = t9360_g(t73356_ar)
    t73358_ar = t11320_g(PCons(t73176_g, NIL))
    t73359_ar = ((t8574_g))(t9225_g)
    t73360_ar = (((t8548_g))(t73359_ar))(t73358_ar)
    t73361_ar = (((t8548_g))(t73360_ar))(t73357_ar)
    t73362_tp = (((t8548_g))(t73361_ar))(t73354_ar)
    t73363_tp = t5809_g("!m n p. (m rem p - n rem p) rem p = (m - n) rem p")
    t73364_ar = (t73363_tp, t73362_tp)
    t9927_g(t73364_ar)
end
# source int.ml:1478:1892651
const t73365_g = let
    t73366_ar = t11320_g(PCons(t73296_g, NIL))
    t73367_ar = t5809_g("(x:int == x') (mod n) /\\ (y == y') (mod n)\n    ==> (x * y == x' * y') (mod n)")
    t73368_ar = t73044_g(t73367_ar)
    t73369_ar = t9360_g(t73368_ar)
    t73370_ar = t11320_g(PCons(t73176_g, NIL))
    t73371_ar = ((t8574_g))(t9225_g)
    t73372_ar = (((t8548_g))(t73371_ar))(t73370_ar)
    t73373_ar = (((t8548_g))(t73372_ar))(t73369_ar)
    t73374_tp = (((t8548_g))(t73373_ar))(t73366_ar)
    t73375_tp = t5809_g("!m n p. (m rem p * n rem p) rem p = (m * n) rem p")
    t73376_ar = (t73375_tp, t73374_tp)
    t9927_g(t73376_ar)
end
# source int.ml:1485:1892932
const t73377_g = let
    t73378_ar = t11320_g(PCons(t73365_g, NIL))
    t73379_ar = t11320_g(PCons(t73158_g, NIL))
    t73380_ar = ((t11330_g))(NIL)
    t73381_c = ((t6377_g))(t73365_g)
    t73382_ar = PCons(t73381_c, NIL)
    t73383_ar = t11311_g(t5990_g, t73382_ar)
    t73384_ar = t11320_g(PCons(t71861_g, NIL))
    t73385_ar = (((t8548_g))(t9225_g))(t43188_g)
    t73386_ar = (((t8548_g))(t73385_ar))(t73384_ar)
    t73387_ar = (((t8548_g))(t73386_ar))(t9225_g)
    t73388_ar = (((t8548_g))(t73387_ar))(t73383_ar)
    t73389_ar = (((t8548_g))(t73388_ar))(t73380_ar)
    t73390_ar = (((t8548_g))(t73389_ar))(t73379_ar)
    t73391_tp = (((t8548_g))(t73390_ar))(t73378_ar)
    t73392_tp = t5809_g("!m n p. ((m rem p) pow n) rem p = (m pow n) rem p")
    t73393_ar = (t73392_tp, t73391_tp)
    t9927_g(t73393_ar)
end
# source int.ml:1492:1893219
const t73394_initres = let
    t73395_ar = ((t11330_g))(NIL)
    t73396_ar = t9360_g(t45523_g)
    t73397_ar = t11320_g(PCons(t71725_g, PCons(t71712_g, PCons(t71716_g, NIL))))
    t73398_ar = t11320_g(PCons(t71720_g, PCons(t71710_g, PCons(t71534_g, NIL))))
    t73399_ar = t9360_g(t73046_g)
    t73400_ar = ((t11330_g))(PCons(t72197_g, PCons(t72201_g, PCons(t45527_g, PCons(t45531_g, NIL)))))
    t73401_ar = t5809_g("n = 0")
    t73402_ar = t13728_g(t73401_ar)
    t73403_ar = ((t8574_g))(t9225_g)
    t73404_ar = t11320_g(PCons(t11672_g, NIL))
    t73405_ar = (((t8548_g))(t73404_ar))(t73403_ar)
    t73406_ar = (((t8548_g))(t73405_ar))(t73402_ar)
    t73407_ar = (((t8548_g))(t73406_ar))(t73400_ar)
    t73408_ar = (((t8548_g))(t73407_ar))(t73399_ar)
    t73409_ar = (((t8548_g))(t73408_ar))(t73398_ar)
    t73410_ar = (((t8548_g))(t73409_ar))(t73397_ar)
    t73411_ar = (((t8548_g))(t73410_ar))(t73396_ar)
    t73412_tp = (((t8548_g))(t73411_ar))(t73395_ar)
    t73413_tp = t5809_g("(!m n. &m div &n = &(m DIV n)) /\\\n   (!m n. &m rem &n = &(m MOD n))")
    t73414_ar = (t73413_tp, t73412_tp)
    t73415_lv = t301_g(t6602_g, t9927_g, t73414_ar)
    l73416_INT_OF_NUM_DIV = getfield((t73415_lv), 1)
    l73417_INT_OF_NUM_REM = getfield((t73415_lv), 2)
    (l73416_INT_OF_NUM_DIV, l73417_INT_OF_NUM_REM)
end
const t73418_g = getfield(t73394_initres, 1)
const t73419_g = getfield(t73394_initres, 2)
# source int.ml:1503:1893706
const t73420_initres = let
    t73421_ar = t9360_g(t73046_g)
    t73422_c = ((t17434_g))(PCons(t72197_g, PCons(t72201_g, NIL)))
    t73423_ar = PCons(t73422_c, PCons(t8567_g, NIL))
    t73424_ar = t5809_g("n:int")
    t73425_ar = ((t9222_g))(t73424_ar)
    t73426_ar = t11320_g(PCons(t11672_g, NIL))
    t73427_ar = (((t8548_g))(t73426_ar))(t73425_ar)
    t73428_ar = (((t8548_g))(t73427_ar))(t14101_g)
    t73429_ar = (((t8549_g))(t73428_ar))(t73423_ar)
    t73430_ar = (((t8548_g))(t73429_ar))(t73421_ar)
    t73431_tp = (((t8548_g))(t73430_ar))(t71933_g)
    t73432_tp = t5809_g("(!n. n div n = if n = &0 then &0 else &1) /\\\n   (!n. n rem n = &0)")
    t73433_ar = (t73432_tp, t73431_tp)
    t73434_lv = t301_g(t6602_g, t9927_g, t73433_ar)
    l73435_INT_DIV_REFL = getfield((t73434_lv), 1)
    l73436_INT_REM_REFL = getfield((t73434_lv), 2)
    (l73435_INT_DIV_REFL, l73436_INT_REM_REFL)
end
const t73437_g = getfield(t73420_initres, 1)
const t73438_g = getfield(t73420_initres, 2)
# source int.ml:1510:1894021
const t73439_initres = let
    t73440_ar = ((t11330_g))(NIL)
    t73441_ar = t5809_g("--m:int = (--x - y) * z + w <=> m = x * z + y * z - w")
    t73442_c = ((t71890_g))(t73441_ar)
    t73443_c = PCons(t73442_c, NIL)
    t73444_ar = PCons(t71769_g, t73443_c)
    t73445_ar = ((t11330_g))(t73444_ar)
    t73446_ar = t8160_g(t72176_g)
    t73447_ar = t5809_g("m:int")
    t73448_ar = ((t6794_g))(t73447_ar)
    t73449_ar = (((t301_g))(t9046_g))(t73448_ar)
    t73450_ar = (((t301_g))(t73449_ar))(t73446_ar)
    t73451_ar = ((t8739_g))(t73450_ar)
    t73452_ar = t9360_g(t73046_g)
    t73453_ar = ((t11330_g))(PCons(t72197_g, PCons(t72201_g, PCons(t71767_g, NIL))))
    t73454_c = (((t8548_g))(t73453_ar))(t71931_g)
    t73455_ar = PCons(t73454_c, PCons(t8567_g, NIL))
    t73456_ar = t5809_g("n:int = &0")
    t73457_ar = t13728_g(t73456_ar)
    t73458_c = t5809_g("n:int")
    t73459_c = PCons(t73458_c, NIL)
    t73460_c = t5809_g("m:int")
    t73461_ar = PCons(t73460_c, t73459_c)
    t73462_ar = t8592_g(t9222_g, t73461_ar)
    t73463_ar = t11320_g(PCons(t11672_g, NIL))
    t73464_ar = (((t8548_g))(t73463_ar))(t73462_ar)
    t73465_ar = (((t8548_g))(t73464_ar))(t73457_ar)
    t73466_ar = (((t8549_g))(t73465_ar))(t73455_ar)
    t73467_ar = (((t8548_g))(t73466_ar))(t73452_ar)
    t73468_ar = (((t8548_g))(t73467_ar))(t73451_ar)
    t73469_ar = (((t8548_g))(t73468_ar))(t14101_g)
    t73470_ar = (((t8548_g))(t73469_ar))(t73445_ar)
    t73471_ar = (((t8548_g))(t73470_ar))(t73440_ar)
    t73472_tp = (((t8548_g))(t73471_ar))(t71933_g)
    t73473_tp = t5809_g("(!m n. --m div n =\n          if m rem n = &0 then --(m div n) else --(m div n) - int_sgn n) /\\\n   (!m n. --m rem n =\n          if m rem n = &0 then &0 else abs n - m rem n)")
    t73474_ar = (t73473_tp, t73472_tp)
    t73475_lv = t301_g(t6602_g, t9927_g, t73474_ar)
    l73476_INT_DIV_LNEG = getfield((t73475_lv), 1)
    l73477_INT_REM_LNEG = getfield((t73475_lv), 2)
    (l73476_INT_DIV_LNEG, l73477_INT_REM_LNEG)
end
const t73478_g = getfield(t73439_initres, 1)
const t73479_g = getfield(t73439_initres, 2)
# source int.ml:1525:1894735
const t73480_g = let
    t73481_ar = t11320_g(PCons(t73152_g, PCons(t73478_g, PCons(t71776_g, PCons(t73153_g, NIL)))))
    t73482_tp = (((t8548_g))(t73481_ar))(t71931_g)
    t73483_tp = t5809_g("!m n. --m div --n = if m rem n = &0 then m div n else m div n + int_sgn n")
    t73484_ar = (t73483_tp, t73482_tp)
    t9927_g(t73484_ar)
end
# source int.ml:1530:1894933
const t73485_g = let
    t73486_ar = t11320_g(PCons(t73479_g, PCons(t73153_g, NIL)))
    t73487_tp = (((t8548_g))(t73486_ar))(t71931_g)
    t73488_tp = t5809_g("!m n. --m rem --n = if m rem n = &0 then &0 else abs n - m rem n")
    t73489_ar = (t73488_tp, t73487_tp)
    t9927_g(t73489_ar)
end
# source int.ml:1534:1895093
const t73490_initres = let
    t73491_ar = t9360_g(t73046_g)
    t73492_ar = t11320_g(PCons(t11672_g, NIL))
    t73493_ar = (((t8548_g))(t73492_ar))(t9225_g)
    t73494_ar = (((t8548_g))(t73493_ar))(t73491_ar)
    t73495_tp = (((t8548_g))(t73494_ar))(t71931_g)
    t73496_tp = t5809_g("(!n. n div &1 = n) /\\\n   (!n. n rem &1 = &0)")
    t73497_ar = (t73496_tp, t73495_tp)
    t73498_lv = t301_g(t6602_g, t9927_g, t73497_ar)
    l73499_INT_DIV_1 = getfield((t73498_lv), 1)
    l73500_INT_REM_1 = getfield((t73498_lv), 2)
    (l73499_INT_DIV_1, l73500_INT_REM_1)
end
const t73501_g = getfield(t73490_initres, 1)
const t73502_g = getfield(t73490_initres, 2)
# source int.ml:1540:1895291
const t73503_initres = let
    t73504_ar = t9360_g(t73046_g)
    t73505_ar = ((t11330_g))(PCons(t72201_g, PCons(t71691_g, NIL)))
    t73506_ar = t5809_g("n:int = &0")
    t73507_ar = t13728_g(t73506_ar)
    t73508_ar = ((t8574_g))(t9225_g)
    t73509_c = t11320_g(PCons(t11672_g, NIL))
    t73510_c = PCons(t73509_c, NIL)
    t73511_c = t17435_g(PCons(t71692_g, NIL))
    t73512_ar = PCons(t73511_c, t73510_c)
    t73513_ar = t5809_g("((p ==> p') /\\ (q ==> q')) /\\ p /\\ q ==> (p /\\ p') /\\ (q /\\ q')")
    t73514_ar = ((t14044_g))(t73513_ar)
    t73515_ar = t9360_g(t73514_ar)
    t73516_ar = (((t8548_g))(t73515_ar))(t9267_g)
    t73517_ar = (((t8549_g))(t73516_ar))(t73512_ar)
    t73518_ar = (((t8548_g))(t73517_ar))(t73508_ar)
    t73519_ar = (((t8548_g))(t73518_ar))(t73507_ar)
    t73520_ar = (((t8548_g))(t73519_ar))(t73505_ar)
    t73521_ar = (((t8548_g))(t73520_ar))(t73504_ar)
    t73522_tp = (((t8548_g))(t73521_ar))(t71933_g)
    t73523_tp = t5809_g("((!m n. ~(n = &0) ==> (m * n) div n = m) /\\\n    (!m n. ~(m = &0) ==> (m * n) div m = n)) /\\\n   ((!m n. (m * n) rem n = &0) /\\\n    (!m n. (m * n) rem m = &0))")
    t73524_ar = (t73523_tp, t73522_tp)
    t73525_lv = t301_g(t6602_g, t9927_g, t73524_ar)
    l73526_INT_DIV_MUL = getfield((t73525_lv), 1)
    l73527_INT_REM_MUL = getfield((t73525_lv), 2)
    (l73526_INT_DIV_MUL, l73527_INT_REM_MUL)
end
const t73528_g = getfield(t73503_initres, 1)
const t73529_g = getfield(t73503_initres, 2)
# source int.ml:1552:1895836
const t73530_g = let
    t73531_ar = ((t17434_g))(PCons(t73529_g, NIL))
    t73532_ar = t5809_g("(~(m:int < n * --c) <=> --m < n * c) <=> ~(m = n * --c)")
    t73533_c = ((t71890_g))(t73532_ar)
    t73534_ar = PCons(t73533_c, NIL)
    t73535_ar = t11320_g(t73534_ar)
    t73536_ar = t5809_g("--a:int <= b <=> ~(a < --b)")
    t73537_c = ((t71890_g))(t73536_ar)
    t73538_ar = PCons(t73537_c, NIL)
    t73539_ar = ((t11330_g))(t73538_ar)
    t73540_c = ((t6377_g))(t71957_g)
    t73541_c = PCons(t73540_c, NIL)
    t73542_ar = PCons(t71664_g, t73541_c)
    t73543_ar = t11320_g(t73542_ar)
    t73544_ar = ((t11397_g))(PCons(t71764_g, PCons(t71716_g, PCons(t44246_g, NIL))))
    t73545_ar = ((t11397_g))(PCons(t71644_g, PCons(t71716_g, NIL)))
    t73546_ar = t5809_g("--(q * &n + &0:int) = &n * --q")
    t73547_c = ((t71890_g))(t73546_ar)
    t73548_ar = PCons(t73547_c, NIL)
    t73549_ar = t11320_g(t73548_ar)
    t73550_ar = ((t11397_g))(PCons(t71712_g, PCons(t44246_g, NIL)))
    t73551_c = t5809_g("r = &m rem &n")
    t73552_c = PCons(t73551_c, NIL)
    t73553_c = t5809_g("q = &m div &n")
    t73554_ar = PCons(t73553_c, t73552_c)
    t73555_ar = t8592_g(t11400_g, t73554_ar)
    t73556_c = t5809_g("&n:int")
    t73557_c = PCons(t73556_c, NIL)
    t73558_c = t5809_g("&m:int")
    t73559_ar = PCons(t73558_c, t73557_c)
    t73560_ar = t6823_g(t73559_ar, t72176_g)
    t73561_ar = ((t9046_g))(t73560_ar)
    t73562_ar = (((t8548_g))(t73561_ar))(t73555_ar)
    t73563_ar = (((t8548_g))(t73562_ar))(t73550_ar)
    t73564_ar = (((t8548_g))(t73563_ar))(t9020_g)
    t73565_ar = (((t8548_g))(t73564_ar))(t73549_ar)
    t73566_c = (((t8548_g))(t73565_ar))(t73545_ar)
    t73567_ar = PCons(t73566_c, PCons(t8567_g, NIL))
    t73568_ar = t11320_g(PCons(t73478_g, NIL))
    t73569_ar = t5809_g("m:num")
    t73570_ar = ((t9222_g))(t73569_ar)
    t73571_ar = ((t11397_g))(PCons(t46127_g, PCons(t44246_g, NIL)))
    t73572_ar = t5809_g("~(&m:int < -- &n)")
    t73573_c = ((t71890_g))(t73572_ar)
    t73574_c = PCons(t73573_c, NIL)
    t73575_ar = PCons(t71716_g, t73574_c)
    t73576_ar = t11320_g(t73575_ar)
    t73577_ar = t11320_g(PCons(t71690_g, PCons(t71720_g, NIL)))
    t73578_ar = t11320_g(PCons(t73418_g, PCons(t71365_g, NIL)))
    t73579_ar = (((t8548_g))(t73578_ar))(t73577_ar)
    t73580_ar = (((t8548_g))(t73579_ar))(t73576_ar)
    t73581_c = (((t8548_g))(t73580_ar))(t73571_ar)
    t73582_ar = PCons(t73581_c, PCons(t9020_g, NIL))
    t73583_ar = t5809_g("p /\\ (p ==> q) ==> p /\\ q")
    t73584_ar = ((t14044_g))(t73583_ar)
    t73585_ar = t9360_g(t73584_ar)
    t73586_ar = t11311_g(t282_g, PCons(t71365_g, NIL))
    t73587_ar = t11320_g(PCons(t11720_g, PCons(t71716_g, NIL)))
    t73588_ar = t5809_g("n:num")
    t73589_ar = ((t9222_g))(t73588_ar)
    t73590_ar = t5809_g("~(&0:int < -- &n)")
    t73591_c = ((t71890_g))(t73590_ar)
    t73592_ar = PCons(t73591_c, NIL)
    t73593_ar = t11320_g(t73592_ar)
    t73594_ar = t11311_g(t282_g, PCons(t71365_g, NIL))
    t73595_ar = (((t8548_g))(t73594_ar))(t73593_ar)
    t73596_ar = (((t8548_g))(t73595_ar))(t73589_ar)
    t73597_ar = (((t8548_g))(t73596_ar))(t73587_ar)
    t73598_ar = (((t8548_g))(t73597_ar))(t9020_g)
    t73599_ar = (((t8548_g))(t73598_ar))(t73586_ar)
    t73600_ar = (((t8548_g))(t73599_ar))(t73585_ar)
    t73601_ar = (((t8548_g))(t73600_ar))(t9267_g)
    t73602_ar = (((t8549_g))(t73601_ar))(t73582_ar)
    t73603_ar = (((t8548_g))(t73602_ar))(t73570_ar)
    t73604_ar = (((t8548_g))(t73603_ar))(t73568_ar)
    t73605_ar = (((t8548_g))(t73604_ar))(t14101_g)
    t73606_ar = (((t8549_g))(t73605_ar))(t73567_ar)
    t73607_ar = (((t8548_g))(t73606_ar))(t73544_ar)
    t73608_ar = (((t8548_g))(t73607_ar))(t73543_ar)
    t73609_ar = (((t8548_g))(t73608_ar))(t73539_ar)
    t73610_ar = (((t8548_g))(t73609_ar))(t73535_ar)
    t73611_tp = (((t8548_g))(t73610_ar))(t73531_ar)
    t73612_tp = t5809_g("!a b c. &0 < a ==> (b div a < c <=> b < a * c)")
    t73613_ar = (t73612_tp, t73611_tp)
    t9927_g(t73613_ar)
end
# source int.ml:1579:1897131
const t73614_g = let
    t73615_c = ((t6377_g))(t71709_g)
    t73616_ar = PCons(t73615_c, PCons(t73530_g, NIL))
    t73617_tp = t11388_g(t73616_ar)
    t73618_tp = t5809_g("!a b c. &0 < a ==> (c <= b div a <=> a * c <= b)")
    t73619_ar = (t73618_tp, t73617_tp)
    t9927_g(t73619_ar)
end
# source int.ml:1583:1897258
const t73620_g = let
    t73621_tp = t11388_g(PCons(t71957_g, PCons(t73530_g, NIL)))
    t73622_tp = t5809_g("!a b c. &0 < a ==> (b div a <= c <=> b < a * (c + &1))")
    t73623_ar = (t73622_tp, t73621_tp)
    t9927_g(t73623_ar)
end
# source int.ml:1587:1897391
const t73624_g = let
    t73625_c = ((t6377_g))(t71708_g)
    t73626_ar = PCons(t73625_c, PCons(t73620_g, NIL))
    t73627_tp = t11388_g(t73626_ar)
    t73628_tp = t5809_g("!a b c. &0 < a ==> (c < b div a <=> a * (c + &1) <= b)")
    t73629_ar = (t73628_tp, t73627_tp)
    t9927_g(t73629_ar)
end
# source int.ml:1591:1897524
const t73630_g = let
    t73631_ar = ((t11397_g))(PCons(t71715_g, PCons(t44246_g, NIL)))
    t73632_ar = t11320_g(PCons(t71536_g, NIL))
    t73633_ar = t9360_g(t71593_g)
    t73634_ar = ((t11397_g))(PCons(t71716_g, PCons(t44246_g, NIL)))
    t73635_ar = t5809_g("&0:int < n /\\ abs m * &1 <= abs m * n\n    ==> n * --abs m <= m /\\ m < n * (abs m + &1)")
    t73636_ar = ((t71890_g))(t73635_ar)
    t73637_ar = t9360_g(t73636_ar)
    t73638_ar = t5809_g("m:int")
    t73639_ar = ((t9222_g))(t73638_ar)
    t73640_ar = ((t11397_g))(PCons(t73614_g, PCons(t73620_g, PCons(t71716_g, PCons(t44246_g, NIL)))))
    t73641_ar = t5809_g("abs(x:int) <= a <=> --a <= x /\\ x <= a")
    t73642_c = ((t71890_g))(t73641_ar)
    t73643_ar = PCons(t73642_c, NIL)
    t73644_ar = t11320_g(t73643_ar)
    t73645_ar = ((t11330_g))(PCons(t72197_g, PCons(t71534_g, PCons(t71536_g, NIL))))
    t73646_ar = t5809_g("n = 0")
    t73647_ar = t13728_g(t73646_ar)
    t73648_ar = t5809_g("n:num")
    t73649_ar = ((t9222_g))(t73648_ar)
    t73650_ar = t11311_g(t282_g, PCons(t11663_g, NIL))
    t73651_ar = t11320_g(PCons(t73152_g, PCons(t71533_g, NIL)))
    t73652_ar = t11311_g(t6052_g, PCons(t71365_g, NIL))
    t73653_ar = (((t8548_g))(t73652_ar))(t73651_ar)
    t73654_ar = (((t8548_g))(t73653_ar))(t73650_ar)
    t73655_ar = (((t8548_g))(t73654_ar))(t73649_ar)
    t73656_ar = (((t8548_g))(t73655_ar))(t73647_ar)
    t73657_ar = (((t8548_g))(t73656_ar))(t73645_ar)
    t73658_ar = (((t8548_g))(t73657_ar))(t73644_ar)
    t73659_ar = (((t8548_g))(t73658_ar))(t73640_ar)
    t73660_ar = (((t8548_g))(t73659_ar))(t73639_ar)
    t73661_ar = (((t8548_g))(t73660_ar))(t73637_ar)
    t73662_ar = (((t8548_g))(t73661_ar))(t73634_ar)
    t73663_ar = (((t8548_g))(t73662_ar))(t73633_ar)
    t73664_ar = (((t8548_g))(t73663_ar))(t73632_ar)
    t73665_tp = (((t8548_g))(t73664_ar))(t73631_ar)
    t73666_tp = t5809_g("!m n. abs(m div n) <= abs m")
    t73667_ar = (t73666_tp, t73665_tp)
    t9927_g(t73667_ar)
end
# source int.ml:1607:1898266
const t73668_initres = let
    t73669_ar = t9360_g(t71611_g)
    t73670_ar = t5809_g("n * (p - &1) + n:int = n * p")
    t73671_c = ((t71890_g))(t73670_ar)
    t73672_ar = PCons(t73671_c, PCons(t71532_g, NIL))
    t73673_ar = t11320_g(t73672_ar)
    t73674_ar = (((t8548_g))(t73673_ar))(t73669_ar)
    t73675_c = (((t8548_g))(t73674_ar))(t71931_g)
    t73676_c = PCons(t73675_c, NIL)
    t73677_ar = ((t11397_g))(PCons(t72176_g, NIL))
    t73678_c = ((t6377_g))(t71373_g)
    t73679_c = PCons(t73678_c, NIL)
    t73680_c = PCons(t71616_g, t73679_c)
    t73681_ar = PCons(t71594_g, t73680_c)
    t73682_ar = ((t11397_g))(t73681_ar)
    t73683_ar = ((t11397_g))(PCons(t72223_g, NIL))
    t73684_ar = t9360_g(t71579_g)
    t73685_ar = (((t8548_g))(t73684_ar))(t73683_ar)
    t73686_ar = (((t8548_g))(t73685_ar))(t73682_ar)
    t73687_c = (((t8548_g))(t73686_ar))(t73677_ar)
    t73688_ar = PCons(t73687_c, t73676_c)
    t73689_ar = t5809_g("n * (abs p - &1) + n:int")
    t73690_ar = (((t9405_g))(t71625_g))(t73689_ar)
    t73691_ar = (((t8548_g))(t73690_ar))(t9267_g)
    t73692_c = (((t8549_g))(t73691_ar))(t73688_ar)
    t73693_c = PCons(t73692_c, NIL)
    t73694_c = ((t11397_g))(PCons(t71584_g, PCons(t71599_g, PCons(t71637_g, PCons(t72176_g, NIL)))))
    t73695_c = PCons(t73694_c, t73693_c)
    t73696_ar = t11320_g(PCons(t72214_g, NIL))
    t73697_c = (((t8548_g))(t73696_ar))(t71931_g)
    t73698_ar = PCons(t73697_c, t73695_c)
    t73699_ar = ((t8574_g))(t9267_g)
    t73700_ar = t9360_g(t73046_g)
    t73701_ar = t11311_g(t5990_g, PCons(t11470_g, NIL))
    t73702_ar = t11320_g(PCons(t72214_g, NIL))
    t73703_c = (((t8548_g))(t73702_ar))(t71931_g)
    t73704_ar = PCons(t73703_c, PCons(t8567_g, NIL))
    t73705_ar = ((t11330_g))(PCons(t71691_g, PCons(t72197_g, PCons(t72201_g, NIL))))
    t73706_ar = t5809_g("p:int = &0")
    t73707_ar = t13728_g(t73706_ar)
    t73708_ar = ((t11330_g))(NIL)
    t73709_ar = t5809_g("&0:int < n")
    t73710_ar = t13728_g(t73709_ar)
    t73711_ar = ((t11330_g))(PCons(t71686_g, PCons(t72197_g, PCons(t72201_g, PCons(t73250_g, PCons(t71551_g, PCons(t71596_g, NIL)))))))
    t73712_ar = t5809_g("n:int = &0")
    t73713_ar = t13728_g(t73712_ar)
    t73714_ar = ((t8574_g))(t9225_g)
    t73715_ar = t11320_g(PCons(t11672_g, NIL))
    t73716_ar = (((t8548_g))(t73715_ar))(t73714_ar)
    t73717_ar = (((t8548_g))(t73716_ar))(t73713_ar)
    t73718_ar = (((t8548_g))(t73717_ar))(t73711_ar)
    t73719_ar = (((t8548_g))(t73718_ar))(t73710_ar)
    t73720_ar = (((t8548_g))(t73719_ar))(t73708_ar)
    t73721_ar = (((t8548_g))(t73720_ar))(t73707_ar)
    t73722_ar = (((t8548_g))(t73721_ar))(t73705_ar)
    t73723_ar = (((t8549_g))(t73722_ar))(t73704_ar)
    t73724_ar = (((t8548_g))(t73723_ar))(t73701_ar)
    t73725_ar = (((t8548_g))(t73724_ar))(t73700_ar)
    t73726_ar = (((t8548_g))(t73725_ar))(t73699_ar)
    t73727_tp = (((t8549_g))(t73726_ar))(t73698_ar)
    t73728_tp = t5809_g("(!m n p. &0 <= n ==> (m div n) div p = m div (n * p)) /\\\n   (!m n p. &0 <= n ==> m rem (n * p) = n * (m div n) rem p + m rem n)")
    t73729_ar = (t73728_tp, t73727_tp)
    t73730_lv = t301_g(t6602_g, t9927_g, t73729_ar)
    l73731_INT_DIV_DIV = getfield((t73730_lv), 1)
    l73732_INT_REM_MUL_REM = getfield((t73730_lv), 2)
    (l73731_INT_DIV_DIV, l73732_INT_REM_MUL_REM)
end
const t73733_g = getfield(t73668_initres, 1)
const t73734_g = getfield(t73668_initres, 2)
# source int.ml:1629:1899485
const t73735_g = let
    t73736_c = ((t6377_g))(t71588_g)
    t73737_ar = PCons(t73736_c, PCons(t73620_g, PCons(t73614_g, PCons(t11502_g, PCons(t71716_g, PCons(t44246_g, PCons(t71551_g, PCons(t71691_g, PCons(t71689_g, NIL)))))))))
    t73738_ar = ((t11397_g))(t73737_ar)
    t73739_ar = ((t11330_g))(PCons(t72197_g, PCons(t71712_g, PCons(t71534_g, NIL))))
    t73740_ar = t5809_g("n = 0")
    t73741_ar = t13728_g(t73740_ar)
    t73742_c = t5809_g("n:num")
    t73743_c = PCons(t73742_c, NIL)
    t73744_c = t5809_g("m:int")
    t73745_ar = PCons(t73744_c, t73743_c)
    t73746_ar = t8592_g(t9222_g, t73745_ar)
    t73747_ar = t11320_g(PCons(t73152_g, PCons(t71696_g, PCons(t71533_g, NIL))))
    t73748_ar = t11311_g(t6052_g, PCons(t71365_g, NIL))
    t73749_ar = (((t8548_g))(t73748_ar))(t73747_ar)
    t73750_ar = (((t8548_g))(t73749_ar))(t73746_ar)
    t73751_ar = (((t8548_g))(t73750_ar))(t73741_ar)
    t73752_ar = (((t8548_g))(t73751_ar))(t73739_ar)
    t73753_tp = (((t8548_g))(t73752_ar))(t73738_ar)
    t73754_tp = t5809_g("!m n. m div n = &0 <=> n = &0 \\/ &0 <= m /\\ m < abs n")
    t73755_ar = (t73754_tp, t73753_tp)
    t9927_g(t73755_ar)
end
# source int.ml:1638:1899975
const t73756_g = let
    t73757_ar = t11320_g(PCons(t73735_g, PCons(t71562_g, NIL)))
    t73758_ar = t5809_g("m - x:int = m <=> x = &0")
    t73759_c = ((t71890_g))(t73758_ar)
    t73760_c = PCons(t73759_c, NIL)
    t73761_ar = PCons(t72214_g, t73760_c)
    t73762_ar = t11320_g(t73761_ar)
    t73763_ar = (((t8548_g))(t73762_ar))(t73757_ar)
    t73764_tp = (((t8548_g))(t73763_ar))(t71931_g)
    t73765_tp = t5809_g("!m n. m rem n = m <=> n = &0 \\/ &0 <= m /\\ m < abs n")
    t73766_ar = (t73765_tp, t73764_tp)
    t9927_g(t73766_ar)
end
# source int.ml:1643:1900194
const t73767_g = let
    t73768_tp = ((t40967_g))(PCons(t73176_g, PCons(t73756_g, PCons(t73158_g, NIL))))
    t73769_tp = t5809_g("!m n p. m rem n = p <=>\n           (n = &0 /\\ m = p \\/ &0 <= p /\\ p < abs n) /\\ (m == p) (mod n)")
    t73770_ar = (t73769_tp, t73768_tp)
    t9927_g(t73770_ar)
end
# source int.ml:1648:1900379
const t73771_g = let
    t73772_ar = t11320_g(PCons(t71548_g, PCons(t71682_g, NIL)))
    t73773_ar = ((t11397_g))(PCons(t72176_g, NIL))
    t73774_ar = t5809_g("m rem n")
    t73775_ar = ((t9224_g))(t73774_ar)
    t73776_ar = t9360_g(t73095_g)
    t73777_ar = ((t8871_g))(t6323_g)
    t73778_ar = ((t11397_g))(PCons(t73734_g, PCons(t71637_g, NIL)))
    t73779_ar = ((t11330_g))(PCons(t71596_g, PCons(t72197_g, PCons(t73251_g, NIL))))
    t73780_ar = t5809_g("n:int = &0")
    t73781_ar = t13728_g(t73780_ar)
    t73782_ar = ((t8574_g))(t9225_g)
    t73783_ar = (((t8548_g))(t73782_ar))(t73781_ar)
    t73784_ar = (((t8548_g))(t73783_ar))(t73779_ar)
    t73785_ar = (((t8548_g))(t73784_ar))(t9020_g)
    t73786_ar = (((t8548_g))(t73785_ar))(t73778_ar)
    t73787_ar = (((t8548_g))(t73786_ar))(t73777_ar)
    t73788_ar = (((t8548_g))(t73787_ar))(t73776_ar)
    t73789_ar = (((t8548_g))(t73788_ar))(t73775_ar)
    t73790_ar = (((t8548_g))(t73789_ar))(t73773_ar)
    t73791_tp = (((t8548_g))(t73790_ar))(t73772_ar)
    t73792_tp = t5809_g("!m n p. &0 <= n ==> (m div n) rem p = (m rem (n * p)) div n")
    t73793_ar = (t73792_tp, t73791_tp)
    t9927_g(t73793_ar)
end
# source int.ml:1657:1900806
const t73794_g = let
    t73795_ar = ((t17434_g))(PCons(t72176_g, NIL))
    t73796_ar = t5809_g("abs n:int")
    t73797_ar = (((t9405_g))(t71625_g))(t73796_ar)
    t73798_ar = ((t11330_g))(PCons(t72205_g, NIL))
    t73799_ar = t5809_g("p:int = &0")
    t73800_ar = t13728_g(t73799_ar)
    t73801_ar = t11320_g(PCons(t73756_g, NIL))
    t73802_ar = ((t8574_g))(t9550_g)
    t73803_ar = (((t8548_g))(t73802_ar))(t73801_ar)
    t73804_ar = (((t8548_g))(t73803_ar))(t73800_ar)
    t73805_ar = (((t8548_g))(t73804_ar))(t73798_ar)
    t73806_ar = (((t8548_g))(t73805_ar))(t73797_ar)
    t73807_tp = (((t8548_g))(t73806_ar))(t73795_ar)
    t73808_tp = t5809_g("!m n p. ~(n = &0) /\\ abs n <= abs p ==> m rem n rem p = m rem n")
    t73809_ar = (t73808_tp, t73807_tp)
    t9927_g(t73809_ar)
end
# source int.ml:1663:1901106
const t73810_g = let
    t73811_ar = t11320_g(PCons(t73418_g, PCons(t71725_g, NIL)))
    t73812_c = ((t6377_g))(t71809_g)
    t73813_ar = PCons(t73812_c, PCons(t11517_g, PCons(t11720_g, NIL)))
    t73814_ar = t11320_g(t73813_ar)
    t73815_tp = (((t8548_g))(t73814_ar))(t73811_ar)
    t73816_tp = t5809_g("!m n. &0 <= m /\\ &0 <= n ==> &0 <= m div n")
    t73817_ar = (t73816_tp, t73815_tp)
    t9927_g(t73817_ar)
end
# source int.ml:1668:1901292
const t73818_g = let
    t73819_ar = t11320_g(PCons(t73735_g, NIL))
    t73820_c = (((t8548_g))(t73819_ar))(t71933_g)
    t73821_c = PCons(t73820_c, NIL)
    t73822_ar = t9360_g(t73810_g)
    t73823_c = (((t8548_g))(t73822_ar))(t71933_g)
    t73824_ar = PCons(t73823_c, t73821_c)
    t73825_ar = t5809_g("&0:int < x <=> &0 <= x /\\ ~(x = &0)")
    t73826_c = ((t71890_g))(t73825_ar)
    t73827_ar = PCons(t73826_c, NIL)
    t73828_ar = t11320_g(t73827_ar)
    t73829_ar = ((t8574_g))(t9550_g)
    t73830_ar = (((t8548_g))(t73829_ar))(t73828_ar)
    t73831_ar = (((t8548_g))(t73830_ar))(t9267_g)
    t73832_tp = (((t8549_g))(t73831_ar))(t73824_ar)
    t73833_tp = t5809_g("!m n. &0 < n /\\ n <= m ==> &0 < m div n")
    t73834_ar = (t73833_tp, t73832_tp)
    t9927_g(t73834_ar)
end
# source int.ml:1676:1901579
const t73835_g = let
    t73836_ar = t11320_g(PCons(t71711_g, PCons(t73419_g, PCons(t46593_g, NIL))))
    t73837_c = ((t6377_g))(t71843_g)
    t73838_c = PCons(t73837_c, NIL)
    t73839_c = ((t6377_g))(t71809_g)
    t73840_ar = PCons(t73839_c, t73838_c)
    t73841_ar = t11320_g(t73840_ar)
    t73842_c = t5809_g("n:int")
    t73843_c = PCons(t73842_c, NIL)
    t73844_c = t5809_g("m:int")
    t73845_ar = PCons(t73844_c, t73843_c)
    t73847_ar = t8592_g((t73846_a) -> begin
    @nospecialize t73846_a
    return ((t9106_g))((t73846_a, t73846_a))
end, t73845_ar)
    t73848_c = ((t6377_g))(t73154_g)
    t73849_ar = PCons(t73848_c, NIL)
    t73850_ar = t11326_g(t73849_ar)
    t73851_c = ((t17434_g))(PCons(t72193_g, PCons(t71619_g, NIL)))
    t73852_ar = PCons(t73851_c, PCons(t8567_g, NIL))
    t73853_ar = ((t11397_g))(PCons(t72201_g, PCons(t71610_g, NIL)))
    t73854_ar = t5809_g("n:int = &0")
    t73855_ar = t13728_g(t73854_ar)
    t73856_ar = ((t8574_g))(t9225_g)
    t73857_ar = (((t8548_g))(t73856_ar))(t73855_ar)
    t73858_ar = (((t8548_g))(t73857_ar))(t73853_ar)
    t73859_ar = (((t8548_g))(t73858_ar))(t9062_g)
    t73860_ar = (((t8549_g))(t73859_ar))(t73852_ar)
    t73861_ar = (((t8548_g))(t73860_ar))(t73850_ar)
    t73862_ar = (((t8548_g))(t73861_ar))(t73847_ar)
    t73863_ar = (((t8548_g))(t73862_ar))(t73841_ar)
    t73864_tp = (((t8548_g))(t73863_ar))(t73836_ar)
    t73865_tp = t5809_g("!m n. m rem n <= m <=> n = &0 \\/ &0 <= m")
    t73866_ar = (t73865_tp, t73864_tp)
    t9927_g(t73866_ar)
end
# source int.ml:1686:1902048
const t73867_g = let
    t73868_tp = t17435_g(PCons(t73835_g, PCons(t71619_g, NIL)))
    t73869_tp = t5809_g("!m n p. (n = &0 \\/ &0 <= m) /\\ m <= p ==> m rem n <= p")
    t73870_ar = (t73869_tp, t73868_tp)
    t9927_g(t73870_ar)
end
# source int.ml:1690:1902176
const t73871_g = let
    t73872_ar = t11320_g(PCons(t73529_g, PCons(t71551_g, PCons(t71554_g, PCons(t73158_g, NIL)))))
    t73873_c = ((t6377_g))(t73341_g)
    t73874_ar = PCons(t73873_c, NIL)
    t73875_ar = t11326_g(t73874_ar)
    t73876_tp = (((t8548_g))(t73875_ar))(t73872_ar)
    t73877_tp = t5809_g("(!m n p. (m * n + p) rem n = p rem n) /\\\n   (!m n p. (n * m + p) rem n = p rem n) /\\\n   (!m n p. (p + m * n) rem n = p rem n) /\\\n   (!m n p. (p + n * m) rem n = p rem n)")
    t73878_ar = (t73877_tp, t73876_tp)
    t9927_g(t73878_ar)
end
# source int.ml:1698:1902491
const t73879_g = let
    t73880_ar = ((t11330_g))(NIL)
    t73881_c = t5809_g("n:int")
    t73882_c = PCons(t73881_c, NIL)
    t73883_c = t5809_g("p:int")
    t73884_ar = PCons(t73883_c, t73882_c)
    t73885_ar = t6823_g(t73884_ar, t72176_g)
    t73886_ar = ((t9046_g))(t73885_ar)
    t73887_ar = t5809_g("p rem n")
    t73888_ar = ((t9224_g))(t73887_ar)
    t73889_ar = t9360_g(t73095_g)
    t73890_ar = ((t8574_g))(t9550_g)
    t73891_ar = (((t8548_g))(t73890_ar))(t73889_ar)
    t73892_ar = (((t8548_g))(t73891_ar))(t73888_ar)
    t73893_ar = (((t8548_g))(t73892_ar))(t73886_ar)
    t73894_ar = (((t8548_g))(t73893_ar))(t73880_ar)
    t73895_tp = (((t8548_g))(t73894_ar))(t71933_g)
    t73896_tp = t5809_g("(!m n p. ~(n = &0) ==> (m * n + p) div n = m + p div n) /\\\n   (!m n p. ~(n = &0) ==> (n * m + p) div n = m + p div n) /\\\n   (!m n p. ~(n = &0) ==> (p + m * n) div n = p div n + m) /\\\n   (!m n p. ~(n = &0) ==> (p + n * m) div n = p div n + m)")
    t73897_ar = (t73896_tp, t73895_tp)
    t9927_g(t73897_ar)
end
# source int.ml:1708:1902949
const t73898_g = let
    t73899_c = ((t6377_g))(t73176_g)
    t73900_ar = PCons(t73899_c, PCons(t73771_g, PCons(t71725_g, NIL)))
    t73901_ar = t11388_g(t73900_ar)
    t73902_ar = t5809_g("(a:int == b) (mod(--n)) <=> (a == b) (mod n)")
    t73903_c = t73044_g(t73902_ar)
    t73904_c = PCons(t73903_c, NIL)
    t73905_ar = t5809_g("(--a:int == --b) (mod n) <=> (a == b) (mod n)")
    t73906_c = t73044_g(t73905_ar)
    t73907_c = PCons(t73906_c, t73904_c)
    t73908_c = PCons(t71685_g, t73907_c)
    t73909_ar = PCons(t73152_g, t73908_c)
    t73910_ar = t11320_g(t73909_ar)
    t73911_ar = (((t431_g))(2))(t6052_g)
    t73912_ar = t11311_g(t73911_ar, PCons(t71365_g, NIL))
    t73913_ar = (((t8548_g))(t73912_ar))(t73910_ar)
    t73914_tp = (((t8548_g))(t73913_ar))(t73901_ar)
    t73915_tp = t5809_g("!a b m n.\n      (a == b) (mod (m * n)) ==> (a div m == b div m) (mod n)")
    t73916_ar = (t73915_tp, t73914_tp)
    t9927_g(t73916_ar)
end
# source int.ml:1717:1903351
const t73917_g = let
    t73918_c = t5809_g("&2:int")
    t73919_c = PCons(t73918_c, NIL)
    t73920_c = t5809_g("n:int")
    t73921_ar = PCons(t73920_c, t73919_c)
    t73922_ar = t6823_g(t73921_ar, t72176_g)
    t73923_ar = ((t9046_g))(t73922_ar)
    t73924_ar = (((t8548_g))(t9225_g))(t73923_ar)
    t73925_tp = (((t8548_g))(t73924_ar))(t71931_g)
    t73926_tp = t5809_g("!n. n rem &2 = &0 \\/ n rem &2 = &1")
    t73927_ar = (t73926_tp, t73925_tp)
    t9927_g(t73927_ar)
end
# source int.ml:1722:1903506
const t73928_g = let
    t73929_ar = t9360_g(t11743_g)
    t73930_ar = ((t9046_g))(t73917_g)
    t73931_ar = t11320_g(PCons(t11672_g, NIL))
    t73932_ar = (((t8548_g))(t73931_ar))(t73930_ar)
    t73933_ar = (((t8548_g))(t73932_ar))(t73929_ar)
    t73934_tp = (((t8548_g))(t73933_ar))(t71931_g)
    t73935_tp = t5809_g("(!n. ~(n rem &2 = &0) <=> n rem &2 = &1) /\\\n   (!n. ~(n rem &2 = &1) <=> n rem &2 = &0)")
    t73936_ar = (t73935_tp, t73934_tp)
    t9927_g(t73936_ar)
end
# source int.ml:1728:1903738
const t73937_g = let
    t73938_ar = t11320_g(PCons(t73252_g, NIL))
    t73939_ar = ((t6550_g))(t73928_g)
    t73940_c = ((t6377_g))(t73939_ar)
    t73941_ar = PCons(t73940_c, NIL)
    t73942_ar = t11320_g(t73941_ar)
    t73943_tp = (((t8548_g))(t73942_ar))(t73938_ar)
    t73944_tp = t5809_g("(!n. n rem &2 = &0 <=> &2 divides n) /\\\n   (!n. n rem &2 = &1 <=> ~(&2 divides n))")
    t73945_ar = (t73944_tp, t73943_tp)
    t9927_g(t73945_ar)
end
# source int.ml:1734:1903938
const t73946_g = let
    t73947_tp = t17435_g(PCons(t73937_g, NIL))
    t73948_tp = t5809_g("!x. x rem &2 = if &2 divides x then &0 else &1")
    t73949_ar = (t73948_tp, t73947_tp)
    t9927_g(t73949_ar)
end
# source int.ml:1738:1904054
const t73950_g = let
    t73951_ar = t5809_g("(a:int) divides --x <=> a divides x")
    t73952_c = t73044_g(t73951_ar)
    t73953_ar = PCons(t73952_c, NIL)
    t73954_ar = t11320_g(t73953_ar)
    t73955_ar = t11320_g(PCons(t73946_g, NIL))
    t73956_ar = (((t8548_g))(t9225_g))(t73955_ar)
    t73957_tp = (((t8548_g))(t73956_ar))(t73954_ar)
    t73958_tp = t5809_g("!x. --x rem &2 = x rem &2")
    t73959_ar = (t73958_tp, t73957_tp)
    t9927_g(t73959_ar)
end
# source int.ml:1743:1904231
const t73960_g = let
    t73961_tp = t17435_g(PCons(t73265_g, PCons(t72727_g, NIL)))
    t73962_tp = t5809_g("!n d. d divides n ==> n div d divides n")
    t73963_ar = (t73962_tp, t73961_tp)
    t9927_g(t73963_ar)
end
# source int.ml:1747:1904354
const t73964_g = let
    t73965_ar = t5809_g("a * x:int = n /\\ a * y = n /\\ ~(n = &0) ==> x = y")
    t73966_c = ((t72694_g))(t73965_ar)
    t73967_c = PCons(t73966_c, NIL)
    t73968_c = PCons(t73265_g, t73967_c)
    t73969_ar = PCons(t73960_g, t73968_c)
    t73970_tp = t17435_g(t73969_ar)
    t73971_tp = t5809_g("!m n:int. ~(n = &0) /\\ m divides n ==> n div (n div m) = m")
    t73972_ar = (t73971_tp, t73970_tp)
    t9927_g(t73972_ar)
end
# source int.ml:1752:1904565
const t73973_g = let
    t73974_ar = ((t11330_g))(NIL)
    t73975_ar = t5809_g("e:int = &0")
    t73976_ar = t13728_g(t73975_ar)
    t73977_ar = ((t6550_g))(t73265_g)
    t73978_c = ((t6377_g))(t73977_ar)
    t73979_ar = PCons(t73978_c, NIL)
    t73980_ar = (((t301_g))(t5990_g))(t5990_g)
    t73981_ar = t11311_g(t73980_ar, t73979_ar)
    t73982_ar = ((t8574_g))(t9225_g)
    t73983_ar = (((t8548_g))(t73982_ar))(t73981_ar)
    t73984_ar = (((t8548_g))(t73983_ar))(t73976_ar)
    t73985_ar = (((t8548_g))(t73984_ar))(t73974_ar)
    t73986_tp = (((t8548_g))(t73985_ar))(t72780_g)
    t73987_tp = t5809_g("!n d e. d divides n /\\ (n = &0 ==> e = &0)\n           ==> (n div d divides e <=> n divides d * e)")
    t73988_ar = (t73987_tp, t73986_tp)
    t9927_g(t73988_ar)
end
# source int.ml:1759:1904879
const t73989_g = let
    t73990_ar = ((t11330_g))(PCons(t73250_g, PCons(t72197_g, NIL)))
    t73991_ar = t5809_g("d:int = &0")
    t73992_ar = t13728_g(t73991_ar)
    t73993_ar = ((t6550_g))(t73265_g)
    t73994_c = ((t6377_g))(t73993_ar)
    t73995_ar = PCons(t73994_c, NIL)
    t73996_ar = t11311_g(t5990_g, t73995_ar)
    t73997_ar = ((t8574_g))(t9225_g)
    t73998_ar = (((t8548_g))(t73997_ar))(t73996_ar)
    t73999_ar = (((t8548_g))(t73998_ar))(t73992_ar)
    t74000_ar = (((t8548_g))(t73999_ar))(t73990_ar)
    t74001_tp = (((t8548_g))(t74000_ar))(t72780_g)
    t74002_tp = t5809_g("!n d e. d divides n ==> (e divides (n div d) <=> (d * e) divides n)")
    t74003_ar = (t74002_tp, t74001_tp)
    t9927_g(t74003_ar)
end
# source int.ml:1766:1905174
const t74004_g = let
    t74005_ar = t11320_g(PCons(t73989_g, NIL))
    t74006_ar = t5809_g("(r ==> p) /\\ (p ==> (q <=> r)) ==> (p /\\ q <=> r)")
    t74007_ar = ((t14044_g))(t74006_ar)
    t74008_ar = t9360_g(t74007_ar)
    t74009_ar = ((t8574_g))(t9225_g)
    t74010_ar = (((t8548_g))(t74009_ar))(t74008_ar)
    t74011_ar = (((t8548_g))(t74010_ar))(t74005_ar)
    t74012_tp = (((t8548_g))(t74011_ar))(t72780_g)
    t74013_tp = t5809_g("!n d e. d divides n /\\ e divides (n div d) <=> (d * e) divides n")
    t74014_ar = (t74013_tp, t74012_tp)
    t9927_g(t74014_ar)
end
# source int.ml:1776:1905685
const t74015_initres = let
    t74016_tp = t17435_g(PCons(t73046_g, NIL))
    t74017_tp = t5809_g("q * n + r = m ==> &0 <= r ==> r < abs n ==> m div n = q /\\ m rem n = r")
    t74018_ar = (t74017_tp, t74016_tp)
    l74019_pth = t9927_g(t74018_ar)
    l74020_m = t5809_g("m:int")
    l74021_n = t5809_g("n:int")
    l74022_q = t5809_g("q:int")
    l74023_r = t5809_g("r:int")
    l74024_dtm = t5809_g("(div)")
    l74025_mtm = t5809_g("(rem)")
    l74032_emod_num = (t74026_a) -> begin
    @nospecialize t74026_a
        return (t74027_a) -> begin
    @nospecialize t74027_a
            l74028_r = bn_mod_num(t74026_a, t74027_a)
            t74029_ar = bn_num_of_int(0)
            t74030_ifr = nothing
            if (bn_lt_slash(l74028_r, t74029_ar))
                t74031_ar = bn_abs_num(t74027_a)
                t74030_ifr = bn_add_slash(l74028_r, t74031_ar)
            else
                t74030_ifr = l74028_r
            end
    return t74030_ifr
end
end
    l74037_equo_num = (t74033_a) -> begin
    @nospecialize t74033_a
        return (t74034_a) -> begin
    @nospecialize t74034_a
            t74035_ar = (((l74032_emod_num))(t74033_a))(t74034_a)
            t74036_ar = bn_sub_slash(t74033_a, t74035_ar)
    return bn_quo_num(t74036_ar, t74034_a)
end
end
    l74071_INT_DIVMOD_CONV = (t74038_a) -> begin
    @nospecialize t74038_a
        return (t74039_a) -> begin
    @nospecialize t74039_a
            l74040_k = (((l74037_equo_num))(t74038_a))(t74039_a)
            l74041_l = (((l74032_emod_num))(t74038_a))(t74039_a)
            t74042_tp = ((t71459_g))(l74041_l)
            t74043_c = (t74042_tp, l74023_r)
            t74044_c = PCons(t74043_c, NIL)
            t74045_tp = ((t71459_g))(l74040_k)
            t74046_c = (t74045_tp, l74022_q)
            t74047_c = PCons(t74046_c, t74044_c)
            t74048_tp = ((t71459_g))(t74039_a)
            t74049_c = (t74048_tp, l74021_n)
            t74050_c = PCons(t74049_c, t74047_c)
            t74051_tp = ((t71459_g))(t74038_a)
            t74052_c = (t74051_tp, l74020_m)
            t74053_ar = PCons(t74052_c, t74050_c)
            l74054_th0 = INST(t74053_ar, l74019_pth)
            t74055_ar = concl(l74054_th0)
            t74056_ar = ((t5817_g))(t74055_ar)
            l74057_tm0 = ((t5817_g))(t74056_ar)
            t74058_ar = ((t5990_g))(t72395_g)
            l74059_th1 = t5919_g(t74058_ar, t72419_g, l74057_tm0)
            l74060_th2 = (((t6613_g))(l74054_th0))(l74059_th1)
            t74061_ar = concl(l74060_th2)
            l74062_tm2 = ((t5817_g))(t74061_ar)
            t74063_ar = ((t72385_g))(l74062_tm2)
            t74064_ar = t6484_g(t74063_ar)
            l74065_th3 = (((t6613_g))(l74060_th2))(t74064_ar)
            t74066_ar = concl(l74065_th3)
            l74067_tm3 = ((t5817_g))(t74066_ar)
            t74068_ar = ((t5977_g))(t72600_g)
            t74069_ar = t5919_g(t74068_ar, t72386_g, l74067_tm3)
            t74070_ar = t6484_g(t74069_ar)
    return (((t6613_g))(l74065_th3))(t74070_ar)
end
end
    t74092_lv = ((t74072_a) -> begin
    @nospecialize t74072_a
        t74073_tryr = nothing
        try
            t74075_lv = t2115_g(l74024_dtm, t74072_a)
            l74076_l = getfield((t74075_lv), 1)
            l74077_r = getfield((t74075_lv), 2)
            t74078_ar = t71449_g(l74077_r)
            t74079_ar = t71449_g(l74076_l)
            t74080_ar = (((l74071_INT_DIVMOD_CONV))(t74079_ar))(t74078_ar)
            t74073_tryr = ((t6550_g))(t74080_ar)
        catch t74081_exn
            if !(t74081_exn isa MLException); rethrow(); end
            t74074_tryd = false
            if !t74074_tryd
                if ((t74081_exn) isa HolError)
                    t74073_tryr = ml_failwith("INT_DIV_CONV")
                    t74074_tryd = true
                end
            end
            if !t74074_tryd; rethrow(); end
        end
    return t74073_tryr
end, (t74082_a) -> begin
    @nospecialize t74082_a
        t74083_tryr = nothing
        try
            t74085_lv = t2115_g(l74025_mtm, t74082_a)
            l74086_l = getfield((t74085_lv), 1)
            l74087_r = getfield((t74085_lv), 2)
            t74088_ar = t71449_g(l74087_r)
            t74089_ar = t71449_g(l74086_l)
            t74090_ar = (((l74071_INT_DIVMOD_CONV))(t74089_ar))(t74088_ar)
            t74083_tryr = ((t6576_g))(t74090_ar)
        catch t74091_exn
            if !(t74091_exn isa MLException); rethrow(); end
            t74084_tryd = false
            if !t74084_tryd
                if ((t74091_exn) isa HolError)
                    t74083_tryr = ml_failwith("INT_MOD_CONV")
                    t74084_tryd = true
                end
            end
            if !t74084_tryd; rethrow(); end
        end
    return t74083_tryr
end)
    l74093_INT_DIV_CONV = getfield((t74092_lv), 1)
    l74094_INT_REM_CONV = getfield((t74092_lv), 2)
    (l74093_INT_DIV_CONV, l74094_INT_REM_CONV)
end
const t74095_g = getfield(t74015_initres, 1)
const t74096_g = getfield(t74015_initres, 2)
# source int.ml:1805:1906997
const t74097_g = let
    t74098_tp = t5809_g("min x y")
    t74099_c = (t74098_tp, t72612_g)
    t74100_c = PCons(t74099_c, NIL)
    t74101_tp = t5809_g("max x y")
    t74102_c = (t74101_tp, t72605_g)
    t74103_c = PCons(t74102_c, t74100_c)
    t74104_tp = t5809_g("x pow n")
    t74105_c = (t74104_tp, t72573_g)
    t74106_c = PCons(t74105_c, t74103_c)
    t74107_tp = t5809_g("x rem y")
    t74108_c = (t74107_tp, t74096_g)
    t74109_c = PCons(t74108_c, t74106_c)
    t74110_tp = t5809_g("x div y")
    t74111_c = (t74110_tp, t74095_g)
    t74112_c = PCons(t74111_c, t74109_c)
    t74113_tp = t5809_g("x * y")
    t74114_c = (t74113_tp, t72395_g)
    t74115_c = PCons(t74114_c, t74112_c)
    t74116_tp = t5809_g("x - y")
    t74117_c = (t74116_tp, t72568_g)
    t74118_c = PCons(t74117_c, t74115_c)
    t74119_tp = t5809_g("x + y")
    t74120_c = (t74119_tp, t72419_g)
    t74121_c = PCons(t74120_c, t74118_c)
    t74122_tp = t5809_g("abs(x)")
    t74123_c = (t74122_tp, t72600_g)
    t74124_c = PCons(t74123_c, t74121_c)
    t74125_tp = t5809_g("int_sgn(x)")
    t74126_c = (t74125_tp, t72619_g)
    t74127_c = PCons(t74126_c, t74124_c)
    t74128_tp = ((t5953_g))(t72390_g)
    t74129_tp = t5809_g("--x")
    t74130_c = (t74129_tp, t74128_tp)
    t74131_c = PCons(t74130_c, t74127_c)
    t74132_tp = t5809_g("x:int = y")
    t74133_c = (t74132_tp, t72389_g)
    t74134_c = PCons(t74133_c, t74131_c)
    t74135_tp = t5809_g("x > y")
    t74136_c = (t74135_tp, t72388_g)
    t74137_c = PCons(t74136_c, t74134_c)
    t74138_tp = t5809_g("x >= y")
    t74139_c = (t74138_tp, t72387_g)
    t74140_c = PCons(t74139_c, t74137_c)
    t74141_tp = t5809_g("x < y")
    t74142_c = (t74141_tp, t72386_g)
    t74143_c = PCons(t74142_c, t74140_c)
    t74144_tp = t5809_g("x <= y")
    t74145_c = (t74144_tp, t72385_g)
    PCons(t74145_c, t74143_c)
end
# source int.ml:1823:1907484
const t74146_g = let
    t74147_ar = ((t11217_g))(nothing)
    t74148_ar = ((t275_g))(t10366_g)
    l74149_gconv_net = t450_g(t74148_ar, t74097_g, t74147_ar)
    ((t10454_g))(l74149_gconv_net)
end
# source int.ml:1828:1907618
const t74150_g = let
    ((t6262_g))(t74146_g)
end
# source int.ml:1830:1907667
const t74151_g = let
    l74159_convlist = (((t339_g))((t74152_a) -> begin
    @nospecialize t74152_a
        l74153_pat = getfield((t74152_a), 1)
        l74154_the_conv = getfield((t74152_a), 2)
        t74155_lv = ((t1829_g))(l74153_pat)
        l74156_c = getfield((t74155_lv), 1)
        l74157_args = getfield((t74155_lv), 2)
        t74158_tp = ((t632_g))(l74157_args)
    return (l74156_c, t74158_tp, l74154_the_conv)
end))(t74097_g)
    (t74160_a) -> begin
    @nospecialize t74160_a
    return t450_g((t74161_a) -> begin
    @nospecialize t74161_a
            return (t74162_a) -> begin
    @nospecialize t74162_a
    return t42807_g(t74161_a, t74160_a)
end
end, l74159_convlist, nothing)
end
end
# source int.ml:1837:1907931
const t74163_g = let
    l74164_cs = t42832_g(nothing)
    t74165_ar = t5809_g("COND: bool -> A -> A -> A")
    t74166_disc = t42817_g(l74164_cs, t74165_ar, Some(1))
    t74167_disc = ((t74151_g))(l74164_cs)
    t42785_g(l74164_cs)
end
# source int.ml:1847:1908351
const t74168_g = let
    t74169_ar = ((t8871_g))(t74150_g)
    t74170_ar = ((t11330_g))(NIL)
    t74171_ar = t5809_g("n:int")
    t74172_ar = (((t6794_g))(t74171_ar))(t73917_g)
    t74173_ar = t9309_g(t74172_ar)
    t74174_ar = t5809_g("m:int")
    t74175_ar = (((t6794_g))(t74174_ar))(t73917_g)
    t74176_ar = t9309_g(t74175_ar)
    t74177_c = ((t6377_g))(t73341_g)
    t74178_ar = PCons(t74177_c, NIL)
    t74179_ar = t11326_g(t74178_ar)
    t74180_c = ((t6377_g))(t73937_g)
    t74181_ar = PCons(t74180_c, NIL)
    t74182_ar = t11320_g(t74181_ar)
    t74183_ar = ((t8574_g))(t9225_g)
    t74184_ar = (((t8548_g))(t74183_ar))(t74182_ar)
    t74185_ar = (((t8548_g))(t74184_ar))(t74179_ar)
    t74186_ar = (((t8548_g))(t74185_ar))(t74176_ar)
    t74187_ar = (((t8548_g))(t74186_ar))(t74173_ar)
    t74188_ar = (((t8548_g))(t74187_ar))(t74170_ar)
    t74189_tp = (((t8548_g))(t74188_ar))(t74169_ar)
    t74190_tp = t5809_g("!m n:int. &2 divides (m + n) <=> (&2 divides m <=> &2 divides n)")
    t74191_ar = (t74190_tp, t74189_tp)
    t9927_g(t74191_ar)
end
# source int.ml:1855:1908714
const t74192_g = let
    t74193_ar = ((t8871_g))(t74150_g)
    t74194_ar = ((t11330_g))(NIL)
    t74195_ar = t5809_g("n:int")
    t74196_ar = (((t6794_g))(t74195_ar))(t73917_g)
    t74197_ar = t9309_g(t74196_ar)
    t74198_ar = t5809_g("m:int")
    t74199_ar = (((t6794_g))(t74198_ar))(t73917_g)
    t74200_ar = t9309_g(t74199_ar)
    t74201_c = ((t6377_g))(t73353_g)
    t74202_ar = PCons(t74201_c, NIL)
    t74203_ar = t11326_g(t74202_ar)
    t74204_c = ((t6377_g))(t73937_g)
    t74205_ar = PCons(t74204_c, NIL)
    t74206_ar = t11320_g(t74205_ar)
    t74207_ar = ((t8574_g))(t9225_g)
    t74208_ar = (((t8548_g))(t74207_ar))(t74206_ar)
    t74209_ar = (((t8548_g))(t74208_ar))(t74203_ar)
    t74210_ar = (((t8548_g))(t74209_ar))(t74200_ar)
    t74211_ar = (((t8548_g))(t74210_ar))(t74197_ar)
    t74212_ar = (((t8548_g))(t74211_ar))(t74194_ar)
    t74213_tp = (((t8548_g))(t74212_ar))(t74193_ar)
    t74214_tp = t5809_g("!m n:int. &2 divides (m - n) <=> (&2 divides m <=> &2 divides n)")
    t74215_ar = (t74214_tp, t74213_tp)
    t9927_g(t74215_ar)
end
# source int.ml:1863:1909077
const t74216_g = let
    t74217_ar = ((t8871_g))(t74150_g)
    t74218_ar = ((t11330_g))(NIL)
    t74219_ar = t5809_g("n:int")
    t74220_ar = (((t6794_g))(t74219_ar))(t73917_g)
    t74221_ar = t9309_g(t74220_ar)
    t74222_ar = t5809_g("m:int")
    t74223_ar = (((t6794_g))(t74222_ar))(t73917_g)
    t74224_ar = t9309_g(t74223_ar)
    t74225_c = ((t6377_g))(t73365_g)
    t74226_ar = PCons(t74225_c, NIL)
    t74227_ar = t11326_g(t74226_ar)
    t74228_c = ((t6377_g))(t73937_g)
    t74229_ar = PCons(t74228_c, NIL)
    t74230_ar = t11320_g(t74229_ar)
    t74231_ar = ((t8574_g))(t9225_g)
    t74232_ar = (((t8548_g))(t74231_ar))(t74230_ar)
    t74233_ar = (((t8548_g))(t74232_ar))(t74227_ar)
    t74234_ar = (((t8548_g))(t74233_ar))(t74224_ar)
    t74235_ar = (((t8548_g))(t74234_ar))(t74221_ar)
    t74236_ar = (((t8548_g))(t74235_ar))(t74218_ar)
    t74237_tp = (((t8548_g))(t74236_ar))(t74217_ar)
    t74238_tp = t5809_g("!m n:int. &2 divides (m * n) <=> &2 divides m \\/ &2 divides n")
    t74239_ar = (t74238_tp, t74237_tp)
    t9927_g(t74239_ar)
end
# source int.ml:1871:1909437
const t74240_g = let
    t74241_ar = ((t8871_g))(t14044_g)
    t74242_ar = ((t11330_g))(PCons(t74216_g, PCons(t43185_g, NIL)))
    t74243_c = (((t8548_g))(t74242_ar))(t74241_ar)
    t74244_c = PCons(t74243_c, NIL)
    t74245_ar = ((t8871_g))(t74150_g)
    t74246_ar = ((t6576_g))(t73937_g)
    t74247_c = ((t6377_g))(t74246_ar)
    t74248_ar = PCons(t74247_c, NIL)
    t74249_ar = t11320_g(t74248_ar)
    t74250_c = (((t8548_g))(t74249_ar))(t74245_ar)
    t74251_ar = PCons(t74250_c, t74244_c)
    t74252_ar = t11320_g(PCons(t71861_g, NIL))
    t74253_ar = (((t8548_g))(t9225_g))(t43188_g)
    t74254_ar = (((t8548_g))(t74253_ar))(t74252_ar)
    t74255_tp = (((t8549_g))(t74254_ar))(t74251_ar)
    t74256_tp = t5809_g("!n k. &2 divides (n pow k) <=> &2 divides n /\\ ~(k = 0)")
    t74257_ar = (t74256_tp, t74255_tp)
    t9927_g(t74257_ar)
end
# source int.ml:1883:1909989
const t74258_g = let
    t74259_c = ((t6377_g))(t73377_g)
    t74260_c = PCons(t74259_c, NIL)
    t74261_c = ((t6377_g))(t73365_g)
    t74262_c = PCons(t74261_c, t74260_c)
    t74263_c = ((t6377_g))(t73353_g)
    t74264_c = PCons(t74263_c, t74262_c)
    t74265_c = ((t6377_g))(t73341_g)
    t74266_c = PCons(t74265_c, t74264_c)
    t74267_c = ((t6377_g))(t73329_g)
    t74268_ar = PCons(t74267_c, t74266_c)
    l74269_addmul_conv = t11246_g(t282_g, t74268_ar)
    l74270_mod_conv = t11246_g(t282_g, PCons(t73158_g, NIL))
    t74271_cell = MLRef(nothing)
    t74272_cell = MLRef(nothing)
    t74271_cell[] = (t74273_a) -> begin
    @nospecialize t74273_a
        t74274_ar = ((t6059_g))(t74271_cell[])
        t74275_ar = (((t5919_g))(l74270_mod_conv))(t74271_cell[])
        t74276_ar = ((t5990_g))(t74271_cell[])
        t74277_ar = (((t5919_g))(l74269_addmul_conv))(t74276_ar)
        t74278_ar = (((t5930_g))(t74277_ar))(t74275_ar)
    return t5930_g(t74278_ar, t74274_ar, t74273_a)
end
    t74272_cell[] = t11246_g(t6262_g, PCons(t73329_g, PCons(t73341_g, PCons(t73353_g, PCons(t73365_g, PCons(t73377_g, PCons(t73158_g, NIL)))))))
    (((t5919_g))(t74271_cell[]))(t74272_cell[])
end
# source int.ml:1902:1910752
const t74279_g = let
    t74280_ar = ((t8871_g))(t74258_g)
    t74281_c = ((t6377_g))(t73419_g)
    t74282_c = PCons(t74281_c, NIL)
    t74283_c = ((t6377_g))(t71711_g)
    t74284_ar = PCons(t74283_c, t74282_c)
    t74285_ar = ((t11330_g))(t74284_ar)
    t74286_ar = t11320_g(PCons(t73153_g, PCons(t71758_g, NIL)))
    t74287_ar = (((t8548_g))(t74286_ar))(t14101_g)
    t74288_ar = (((t8548_g))(t74287_ar))(t74285_ar)
    t74289_ar = (((t8548_g))(t74288_ar))(t74280_ar)
    t74290_tp = (((t8548_g))(t74289_ar))(t8893_g)
    t74291_tp = t5809_g("((&m pow k) rem &n = &(m EXP k MOD n) /\\\n      (&m pow k) rem (-- &n) = &(m EXP k MOD n)) /\\\n     ((-- &m pow k) rem &n =\n      if EVEN k then &(m EXP k MOD n) else (-- &(m EXP k MOD n)) rem &n) /\\\n     ((-- &m pow k) rem (-- &n) =\n      if EVEN k then &(m EXP k MOD n) else (-- &(m EXP k MOD n)) rem &n)")
    t74292_ar = (t74291_tp, t74290_tp)
    t74293_lv = t301_g(t6602_g, t9927_g, t74292_ar)
    l74294_pth_0 = getfield((t74293_lv), 1)
    l74295_pth_1 = getfield((t74293_lv), 2)
    t74296_ar = t5964_g(t72390_g)
    t74297_ar = ((t5977_g))(t50607_g)
    t74298_ar = (((t5919_g))(t74297_ar))(t74296_ar)
    t74299_ar = ((t5977_g))(t74298_ar)
    t74300_ar = ((t5990_g))(t74299_ar)
    t74301_ar = (((t5919_g))(t74300_ar))(t74096_g)
    t74302_ar = ((t5977_g))(t50607_g)
    t74303_ar = (((t5930_g))(t74302_ar))(t74301_ar)
    t74304_ar = t11246_g(t282_g, PCons(t13940_g, NIL))
    t74305_ar = ((t5990_g))(t48354_g)
    t74306_ar = ((t5966_g))(t74305_ar)
    t74307_ar = t11246_g(t282_g, PCons(l74295_pth_1, NIL))
    t74308_ar = (((t5919_g))(t74307_ar))(t74306_ar)
    t74309_ar = (((t5919_g))(t74308_ar))(t74304_ar)
    t74310_ar = (((t5919_g))(t74309_ar))(t74303_ar)
    t74311_ar = ((t5977_g))(t50607_g)
    t74312_ar = t11246_g(t282_g, PCons(l74294_pth_0, NIL))
    t74313_ar = (((t5919_g))(t74312_ar))(t74311_ar)
    l74314_conv = (((t5930_g))(t74313_ar))(t74310_ar)
    (t74315_a) -> begin
    @nospecialize t74315_a
        t74316_scrut = t74315_a
        t74317_m = nothing
        t74318_md = false
        if !t74318_md
            l74319_m = nothing
            l74320_k = nothing
            l74321_n = nothing
            if (((t74316_scrut) isa Application) && (((getfield((t74316_scrut), :fn)) isa Application) && ((((getfield((getfield((t74316_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t74316_scrut), :fn)), :fn)), :name)), "rem"))) && (((getfield((getfield((t74316_scrut), :fn)), :arg)) isa Application) && (((getfield((getfield((getfield((t74316_scrut), :fn)), :arg)), :fn)) isa Application) && (((getfield((getfield((getfield((getfield((t74316_scrut), :fn)), :arg)), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((getfield((t74316_scrut), :fn)), :arg)), :fn)), :fn)), :name)), "int_pow"))))))))
                l74319_m = getfield((getfield((getfield((getfield((t74316_scrut), :fn)), :arg)), :fn)), :arg)
                l74320_k = getfield((getfield((getfield((t74316_scrut), :fn)), :arg)), :arg)
                l74321_n = getfield((t74316_scrut), :arg)
                t74322_bl = t71438_g(l74319_m)
                t74323_br = false
                if t74322_bl
                    t74324_bl = ((t43361_g))(l74320_k)
                    t74325_br = false
                    if t74324_bl
                        t74325_br = t71438_g(l74321_n)
                    end
                    t74323_br = t74325_br
                end
                if (t74323_br)
                    t74317_m = ((l74314_conv))(t74315_a)
                    t74318_md = true
                end
            end
        end
        if !t74318_md
            t74317_m = ml_failwith("INT_POW_REM_CONV")
            t74318_md = true
        end
        if !t74318_md
            throw(Match_failure("int.ml", 1924, 4))
        end
    return t74317_m
end
end
# source int.ml:1934:1912157
const t74326_g = let
    t74327_ar = ((t17434_g))(NIL)
    t74328_c = ((t6377_g))(t71716_g)
    t74329_ar = PCons(t74328_c, PCons(t71809_g, NIL))
    t74330_ar = t11320_g(t74329_ar)
    t74331_c = t9360_g(t44597_g)
    t74332_ar = PCons(t74331_c, PCons(t8567_g, NIL))
    t74333_ar = t5809_g("!n x:A. m(x) = &n ==> P(x)")
    t74334_ar = (((t9575_g))(t74333_ar))(t9046_g)
    t74335_ar = ((t8574_g))(t9550_g)
    t74336_ar = (((t8548_g))(t74335_ar))(t74334_ar)
    t74337_ar = (((t8549_g))(t74336_ar))(t74332_ar)
    t74338_ar = (((t8548_g))(t74337_ar))(t74330_ar)
    t74339_tp = (((t8548_g))(t74338_ar))(t74327_ar)
    t74340_tp = t5809_g("!P m. (!x. &0 <= m(x)) /\\ (!x. (!y. m(y) < m(x) ==> P(y)) ==> P(x))\n         ==> !x:A. P(x)")
    t74341_ar = (t74340_tp, t74339_tp)
    t9927_g(t74341_ar)
end
# source int.ml:1941:1912474
const t74342_g = let
    t74343_c = ((t6377_g))(t41529_g)
    t74344_c = PCons(t74343_c, PCons(t74326_g, NIL))
    t74345_ar = PCons(t41559_g, t74344_c)
    t74346_tp = t11320_g(t74345_ar)
    t74347_tp = t5809_g("!P m. (!x y. &0 <= m x y) /\\\n         (!x y. (!x' y'. m x' y' < m x y ==> P x' y') ==> P x y)\n         ==> !x:A y:B. P x y")
    t74348_ar = (t74347_tp, t74346_tp)
    t9927_g(t74348_ar)
end
# source int.ml:1947:1912703
const t74349_g = let
    t74350_ar = t5809_g("(a = &0 \\/ b = &0) \\/\n    abs(a - b) + abs b < abs a + abs b \\/ abs(a + b) + abs b < abs a + abs b \\/\n    abs a + abs(b - a) < abs a + abs b \\/ abs a + abs(b + a) < abs a + abs b")
    l74351_INT_GCD_EXISTS_CASES = ((t71890_g))(t74350_ar)
    t74352_ar = t9360_g(t11751_g)
    t74353_ar = ((t9497_g))(t9046_g)
    t74354_ar = (((t8648_g))(t9476_g))(t74353_ar)
    t74355_ar = t9477_g(t74354_ar)
    t74356_ar = (((t8548_g))(t74355_ar))(t74352_ar)
    t74357_c = (((t8548_g))(t74356_ar))(t72780_g)
    t74358_c = PCons(t74357_c, NIL)
    t74359_ar = t5809_g("d divides d")
    t74360_c = t73044_g(t74359_ar)
    t74361_ar = PCons(t74360_c, PCons(t71689_g, NIL))
    t74362_ar = t17435_g(t74361_ar)
    t74363_ar = t11320_g(PCons(t71686_g, PCons(t71551_g, PCons(t71554_g, NIL))))
    t74364_ar = t5809_g("d divides &0")
    t74365_c = t73044_g(t74364_ar)
    t74366_ar = PCons(t74365_c, NIL)
    t74367_ar = ((t11330_g))(t74366_ar)
    t74368_ar = (((t8548_g))(t9550_g))(t74367_ar)
    t74369_ar = (((t8548_g))(t74368_ar))(t74363_ar)
    t74370_c = (((t8548_g))(t74369_ar))(t74362_ar)
    t74371_ar = PCons(t74370_c, t74358_c)
    t74372_ar = (((t9476_g))(t9046_g))(l74351_INT_GCD_EXISTS_CASES)
    t74373_ar = ((t8574_g))(t9550_g)
    t74374_ar = t11320_g(NIL)
    t74375_ar = t5809_g("\\x y. abs(x) + abs(y)")
    t74376_ar = ((t9224_g))(t74375_ar)
    t74377_ar = t9360_g(t74342_g)
    t74378_ar = (((t8548_g))(t74377_ar))(t74376_ar)
    t74379_ar = (((t8548_g))(t74378_ar))(t74374_ar)
    t74380_ar = (((t8548_g))(t74379_ar))(t74373_ar)
    t74381_ar = (((t8549_g))(t74380_ar))(PCons(t71931_g, PCons(t8567_g, NIL)))
    t74382_ar = (((t8548_g))(t74381_ar))(t74372_ar)
    t74383_tp = (((t8549_g))(t74382_ar))(t74371_ar)
    t74384_tp = t5809_g("!a b. ?d. d divides a /\\ d divides b /\\ ?x y. d = a * x + b * y")
    t74385_ar = (t74384_tp, t74383_tp)
    t9927_g(t74385_ar)
end
# source int.ml:1962:1913537
const t74386_g = let
    t74387_ar = t5809_g("a * --x + b * --y = --(a * x + b * y)")
    t74388_c = ((t71890_g))(t74387_ar)
    t74389_c = PCons(t74388_c, NIL)
    t74390_ar = t5809_g("(--d) divides x <=> d divides x")
    t74391_c = t73044_g(t74390_ar)
    t74392_ar = PCons(t74391_c, t74389_c)
    t74393_ar = ((t17434_g))(t74392_ar)
    t74394_ar = t5809_g("d:int")
    t74395_ar = (((t6794_g))(t74394_ar))(t71605_g)
    t74396_ar = t9309_g(t74395_ar)
    t74397_c = t5809_g("b:int")
    t74398_c = PCons(t74397_c, NIL)
    t74399_c = t5809_g("a:int")
    t74400_ar = PCons(t74399_c, t74398_c)
    t74401_ar = t6823_g(t74400_ar, t74349_g)
    t74402_ar = t5809_g("d:int")
    t74403_ar = (((t9223_g))(t74402_ar))(t74401_ar)
    t74404_ar = ((t8574_g))(t9225_g)
    t74405_ar = (((t8548_g))(t74404_ar))(t74403_ar)
    t74406_ar = (((t8548_g))(t74405_ar))(t74396_ar)
    t74407_tp = (((t8548_g))(t74406_ar))(t74393_ar)
    t74408_tp = t5809_g("!a b. ?d. &0 <= d /\\ d divides a /\\ d divides b /\\ ?x y. d = a * x + b * y")
    t74409_ar = (t74408_tp, t74407_tp)
    t9927_g(t74409_ar)
end
# source int.ml:1975:1914248
const t74410_evalres = let
    t74411_tp = t5809_g("int_gcd:int#int->int")
    t74412_ar = ("gcd", t74411_tp)
    t74413_d = t4108_g(t74412_ar)
    nothing
end
# source int.ml:1976:1914299
const t74414_evalres = let
    t74415_tp = t5809_g("int_lcm:int#int->int")
    t74416_ar = ("lcm", t74415_tp)
    t74417_d = t4108_g(t74416_ar)
    nothing
end
# source int.ml:1978:1914351
const t74418_g = let
    t74419_ar = (((t11270_g))(PCons(t41576_g, PCons(t14127_g, NIL))))(t74386_g)
    (((t43363_g))(PCons("int_gcd", NIL)))(t74419_ar)
end
# source int.ml:1981:1914461
const t74420_g = let
    t74421_ar = t5809_g("int_lcm(m,n) = if m * n = &0 then &0 else abs(m * n) div gcd(m,n)")
    ((t41122_g))(t74421_ar)
end
# source int.ml:1984:1914562
const t74422_g = let
    t74423_ar = t11388_g(PCons(t71867_g, NIL))
    t74424_ar = ((t8574_g))(t9225_g)
    t74425_ar = (((t8548_g))(t74424_ar))(t74423_ar)
    t74426_ar = (((t8548_g))(t74425_ar))(t14101_g)
    t74427_tp = (((t8548_g))(t74426_ar))(t72780_g)
    t74428_tp = t5809_g("!d n. abs(d) divides n <=> d divides n")
    t74429_ar = (t74428_tp, t74427_tp)
    t9927_g(t74429_ar)
end
# source int.ml:1988:1914716
const t74430_g = let
    t74431_ar = t11388_g(PCons(t71867_g, NIL))
    t74432_ar = ((t8574_g))(t9225_g)
    t74433_ar = (((t8548_g))(t74432_ar))(t74431_ar)
    t74434_ar = (((t8548_g))(t74433_ar))(t14101_g)
    t74435_tp = (((t8548_g))(t74434_ar))(t72780_g)
    t74436_tp = t5809_g("!d n. d divides (abs n) <=> d divides n")
    t74437_ar = (t74436_tp, t74435_tp)
    t9927_g(t74437_ar)
end
# source int.ml:1992:1914871
const t74438_g = let
    t74439_tp = t11320_g(PCons(t74422_g, PCons(t74430_g, NIL)))
    t74440_tp = t5809_g("(!d n. abs(d) divides n <=> d divides n) /\\\n   (!d n. d divides (abs n) <=> d divides n)")
    t74441_ar = (t74440_tp, t74439_tp)
    t9927_g(t74441_ar)
end
# source int.ml:1997:1915047
const t74442_g = let
    t74443_ar = ((t11397_g))(PCons(t71725_g, PCons(t71536_g, PCons(t73810_g, PCons(t74418_g, NIL)))))
    t74444_ar = t11320_g(PCons(t74420_g, NIL))
    t74445_ar = ((t8574_g))(t9225_g)
    t74446_ar = (((t8548_g))(t74445_ar))(t74444_ar)
    t74447_ar = (((t8548_g))(t74446_ar))(t14101_g)
    t74448_tp = (((t8548_g))(t74447_ar))(t74443_ar)
    t74449_tp = t5809_g("!m n. &0 <= lcm(m,n)")
    t74450_ar = (t74449_tp, t74448_tp)
    t9927_g(t74450_ar)
end
# source int.ml:2002:1915227
const t74451_g = let
    t74452_ar = t5809_g("d divides m ==> d divides (m * n:int) /\\ d divides --(m * n)")
    t74453_c = t73044_g(t74452_ar)
    t74454_c = PCons(t74453_c, NIL)
    t74455_ar = PCons(t74418_g, t74454_c)
    t74456_ar = ((t17434_g))(t74455_ar)
    t74457_ar = t11320_g(PCons(t71867_g, NIL))
    t74458_ar = t11320_g(PCons(t73265_g, NIL))
    t74459_ar = ((t11330_g))(PCons(t71691_g, PCons(t71534_g, NIL)))
    t74460_ar = t11320_g(PCons(t74420_g, NIL))
    t74461_ar = ((t8574_g))(t9225_g)
    t74462_ar = (((t8548_g))(t74461_ar))(t74460_ar)
    t74463_ar = (((t8548_g))(t74462_ar))(t14101_g)
    t74464_ar = (((t8548_g))(t74463_ar))(t74459_ar)
    t74465_ar = (((t8548_g))(t74464_ar))(t74458_ar)
    t74466_ar = (((t8548_g))(t74465_ar))(t74457_ar)
    t74467_tp = (((t8548_g))(t74466_ar))(t74456_ar)
    t74468_tp = t5809_g("!m n:int. gcd(m,n) * lcm(m,n) = abs(m * n)")
    t74469_ar = (t74468_tp, t74467_tp)
    t9927_g(t74469_ar)
end
# source int.ml:2010:1915592
const t74470_g = let
    t74471_tp = t17435_g(PCons(t71692_g, PCons(t74451_g, NIL)))
    t74472_tp = t5809_g("!m n:int. lcm(m,n) * gcd(m,n) = abs(m * n)")
    t74473_ar = (t74472_tp, t74471_tp)
    t9927_g(t74473_ar)
end
# source int.ml:2014:1915714
const t74474_g = let
    t74475_ar = t11320_g(PCons(t71692_g, NIL))
    t74476_ar = t9477_g(t8981_g)
    t74477_c = (((t8548_g))(t74476_ar))(t74475_ar)
    t74478_c = PCons(t74477_c, NIL)
    t74479_ar = t5809_g("d divides m ==> d divides (m * n:int)")
    t74480_c = t73044_g(t74479_ar)
    t74481_c = PCons(t74480_c, NIL)
    t74482_ar = PCons(t74418_g, t74481_c)
    t74483_c = t17435_g(t74482_ar)
    t74484_ar = PCons(t74483_c, t74478_c)
    t74485_ar = ((t11330_g))(PCons(t71546_g, PCons(t74438_g, NIL)))
    t74486_ar = (((t301_g))(t5817_g))(rand)
    t74487_ar = (((t8158_g))(t74486_ar))(t73989_g)
    t74488_ar = (((t301_g))(t9046_g))(t74487_ar)
    t74489_ar = (((t301_g))(t74488_ar))(t5817_g)
    t74490_ar = (((t301_g))(t74489_ar))(ml_snd)
    t74491_ar = ((t296_g))(t74490_ar)
    t74492_ar = ((t11330_g))(NIL)
    t74493_ar = t11320_g(PCons(t74420_g, NIL))
    t74494_ar = ((t8574_g))(t9225_g)
    t74495_ar = (((t8548_g))(t74494_ar))(t74493_ar)
    t74496_ar = (((t8548_g))(t74495_ar))(t14101_g)
    t74497_ar = (((t8548_g))(t74496_ar))(t74492_ar)
    t74498_ar = (((t8549_g))(t74497_ar))(PCons(t72780_g, PCons(t8567_g, NIL)))
    t74499_ar = (((t8548_g))(t74498_ar))(t74491_ar)
    t74500_ar = (((t8548_g))(t74499_ar))(t74485_ar)
    t74501_ar = (((t8548_g))(t74500_ar))(t9693_g)
    t74502_tp = (((t8549_g))(t74501_ar))(t74484_ar)
    t74503_tp = t5809_g("!m n d:int. d divides lcm(m,n) <=> d * gcd(m,n) divides m * n")
    t74504_ar = (t74503_tp, t74502_tp)
    t9927_g(t74504_ar)
end
# source int.ml:2024:1916230
const t74505_g = let
    t74506_c = t5809_g("n:int")
    t74507_c = PCons(t74506_c, NIL)
    t74508_c = t5809_g("m:int")
    t74509_ar = PCons(t74508_c, t74507_c)
    t74510_ar = t6823_g(t74509_ar, t74418_g)
    t74511_ar = ((t9046_g))(t74510_ar)
    t74512_c = t9477_g(t8981_g)
    t74513_c = PCons(t74512_c, NIL)
    t74514_ar = t5809_g("d divides m ==> d divides (m * n:int)")
    t74515_c = t73044_g(t74514_ar)
    t74516_c = PCons(t74515_c, NIL)
    t74517_ar = PCons(t74418_g, t74516_c)
    t74518_c = t17435_g(t74517_ar)
    t74519_ar = PCons(t74518_c, t74513_c)
    t74520_ar = ((t11330_g))(PCons(t71546_g, PCons(t74438_g, NIL)))
    t74521_ar = (((t301_g))(t5817_g))(rand)
    t74522_ar = (((t8158_g))(t74521_ar))(t73973_g)
    t74523_ar = (((t301_g))(t9046_g))(t74522_ar)
    t74524_ar = (((t301_g))(t74523_ar))(t5817_g)
    t74525_ar = (((t301_g))(t74524_ar))(ml_snd)
    t74526_ar = ((t296_g))(t74525_ar)
    t74527_ar = ((t11330_g))(NIL)
    t74528_ar = t11320_g(PCons(t74420_g, NIL))
    t74529_ar = ((t8574_g))(t9225_g)
    t74530_ar = (((t8548_g))(t74529_ar))(t74528_ar)
    t74531_ar = (((t8548_g))(t74530_ar))(t14101_g)
    t74532_ar = (((t8548_g))(t74531_ar))(t74527_ar)
    t74533_ar = (((t8549_g))(t74532_ar))(PCons(t72780_g, PCons(t8567_g, NIL)))
    t74534_ar = (((t8548_g))(t74533_ar))(t74526_ar)
    t74535_ar = (((t8548_g))(t74534_ar))(t74520_ar)
    t74536_ar = (((t8548_g))(t74535_ar))(t9693_g)
    t74537_ar = (((t8549_g))(t74536_ar))(t74519_ar)
    t74538_ar = (((t8548_g))(t74537_ar))(t74511_ar)
    t74539_tp = (((t8548_g))(t74538_ar))(t72780_g)
    t74540_tp = t5809_g("!m n d:int. lcm(m,n) divides d <=> m divides d /\\ n divides d")
    t74541_ar = (t74540_tp, t74539_tp)
    t9927_g(t74541_ar)
end
# source int.ml:2035:1916777
const t74542_g = let
    t74543_c = t5809_g("n:int")
    t74544_c = PCons(t74543_c, NIL)
    t74545_c = t5809_g("m:int")
    t74546_ar = PCons(t74545_c, t74544_c)
    t74547_ar = t6823_g(t74546_ar, t74418_g)
    t74548_ar = ((t9046_g))(t74547_ar)
    t74549_ar = ((t8574_g))(t9225_g)
    t74550_ar = t11320_g(PCons(t74505_g, PCons(t74474_g, NIL)))
    t74551_ar = (((t8548_g))(t74550_ar))(t74549_ar)
    t74552_ar = (((t8548_g))(t74551_ar))(t74548_ar)
    t74553_tp = (((t8548_g))(t74552_ar))(t72780_g)
    t74554_tp = t5809_g("!m n. m divides lcm(m,n) /\\\n         n divides lcm(m,n) /\\\n         (!d. m divides d /\\ n divides d ==> lcm(m,n) divides d)")
    t74555_ar = (t74554_tp, t74553_tp)
    t9927_g(t74555_ar)
end
# source int.ml:2047:1917310
const t74556_g = let
    l74557_gcd_tm = t5809_g("gcd:int#int->int")
    l74563_dest_gcd = (t74558_a) -> begin
    @nospecialize t74558_a
        t74559_lv = dest_comb(t74558_a)
        l74560_l = getfield((t74559_lv), 1)
        l74561_r = getfield((t74559_lv), 2)
        t74562_ifr = nothing
        if (ml_eq(l74560_l, l74557_gcd_tm))
            t74562_ifr = ((t41103_g))(l74561_r)
        else
            t74562_ifr = ml_failwith("dest_gcd")
        end
    return t74562_ifr
end
    t74590_ar = ((t296_g))((t74564_a) -> begin
    @nospecialize t74564_a
        l74565_asl = getfield((t74564_a), 1)
        l74566_w = getfield((t74564_a), 2)
        t74567_ar = ((t416_g))(l74563_dest_gcd)
        l74568_gts = (((t2061_g))(t74567_ar))(l74566_w)
        l74573_ths = (((t339_g))((t74569_a) -> begin
    @nospecialize t74569_a
            t74570_lv = ((l74563_dest_gcd))(t74569_a)
            l74571_a = getfield((t74570_lv), 1)
            l74572_b = getfield((t74570_lv), 2)
    return t6823_g(PCons(l74571_a, PCons(l74572_b, NIL)), t74418_g)
end))(l74568_gts)
        t74574_ar = (((t339_g))(concl))(l74573_ths)
        t74575_ar = ((t1690_g))(t74574_ar)
        t74576_ar = t1760_g((l74565_asl, l74566_w))
        l74577_n = ml_max(t74576_ar, t74575_ar)
        t74578_ar = ((t632_g))(l74568_gts)
        t74579_ar = ml_iadd(l74577_n, t74578_ar)
        t74580_ar = ml_isub(t74579_ar, 1)
        t74581_ar = t584_g(l74577_n, t74580_ar)
        l74586_gvs = t384_g((t74582_a) -> begin
    @nospecialize t74582_a
            return (t74583_a) -> begin
    @nospecialize t74583_a
                t74584_tp = type_of(t74582_a)
                t74585_ar = (t74583_a, t74584_tp)
    return t1683_g(t74585_ar)
end
end, l74568_gts, t74581_ar)
        t74587_ar = t842_g(l74568_gts, l74586_gvs)
        t74588_ar = t8592_g(t9106_g, t74587_ar)
        t74589_ar = t8592_g(t9046_g, l74573_ths)
    return (((t8548_g))(t74589_ar))(t74588_ar)
end)
    t74591_ar = ((t8574_g))(t9225_g)
    l74592_GCD_ELIM_TAC = (((t8548_g))(t74591_ar))(t74590_ar)
    t74593_tp = (((t8548_g))(l74592_GCD_ELIM_TAC))(t72780_g)
    t74594_tp = t5809_g("!d a b:int. d divides gcd(a,b) <=> d divides a /\\ d divides b")
    t74595_ar = (t74594_tp, t74593_tp)
    l74596_pth = t9927_g(t74595_ar)
    t74597_ar = (((t8551_g))(t9225_g))(t9267_g)
    t74598_ar = ((t8574_g))(t74597_ar)
    t74599_ar = t11311_g(t6264_g, PCons(l74596_pth, PCons(t74438_g, PCons(t74474_g, PCons(t74505_g, NIL)))))
    t74600_ar = (((t8548_g))(t74599_ar))(t74598_ar)
    t74601_ar = (((t8548_g))(t74600_ar))(l74592_GCD_ELIM_TAC)
    (((t8548_g))(t74601_ar))(t72780_g)
end
# source int.ml:2071:1918309
function t74602_g(t74603_a)
    @nospecialize t74603_a
    return t9927_g((t74603_a, t74556_g))
end
# source int.ml:2077:1918597
const t74604_g = let
    t74605_ar = t5809_g("num_of_int x = @n. &n = x")
    ((t41122_g))(t74605_ar)
end
# source int.ml:2080:1918662
const t74606_g = let
    t74607_tp = t11320_g(PCons(t74604_g, PCons(t71712_g, PCons(t13627_g, NIL))))
    t74608_tp = t5809_g("!n. num_of_int(&n) = n")
    t74609_ar = (t74608_tp, t74607_tp)
    t9927_g(t74609_ar)
end
# source int.ml:2084:1918780
const t74610_g = let
    t74611_ar = t17435_g(NIL)
    t74612_ar = ((t8871_g))(t13592_g)
    t74613_c = ((t6377_g))(t71809_g)
    t74614_ar = PCons(t74613_c, PCons(t74604_g, NIL))
    t74615_ar = t11320_g(t74614_ar)
    t74616_ar = (((t8548_g))(t74615_ar))(t9225_g)
    t74617_ar = (((t8548_g))(t74616_ar))(t74612_ar)
    t74618_tp = (((t8548_g))(t74617_ar))(t74611_ar)
    t74619_tp = t5809_g("!x. &0 <= x ==> &(num_of_int x) = x")
    t74620_ar = (t74619_tp, t74618_tp)
    t9927_g(t74620_ar)
end
# source int.ml:2089:1918960
const t74621_g = let
    t74622_tp = t17435_g(PCons(t74610_g, PCons(t71725_g, NIL)))
    t74623_tp = t5809_g("!x. &0 <= x <=> (&(num_of_int x) = x)")
    t74624_ar = (t74623_tp, t74622_tp)
    t9927_g(t74624_ar)
end
# source int.ml:2093:1919070
const t74625_g = let
    t74626_c = ((t6377_g))(t71809_g)
    t74627_ar = PCons(t74626_c, PCons(t71710_g, PCons(t74606_g, NIL)))
    t74628_ar = t11320_g(t74627_ar)
    t74629_ar = t11320_g(PCons(t11720_g, PCons(t11517_g, NIL)))
    t74630_tp = (((t8548_g))(t74629_ar))(t74628_ar)
    t74631_tp = t5809_g("!x y. &0 <= x /\\ &0 <= y\n         ==> num_of_int(x + y) = num_of_int x + num_of_int y")
    t74632_ar = (t74631_tp, t74630_tp)
    t9927_g(t74632_ar)
end
# source int.ml:2099:1919313
const t74633_g = let
    t74634_c = ((t6377_g))(t71809_g)
    t74635_ar = PCons(t74634_c, PCons(t71720_g, PCons(t74606_g, NIL)))
    t74636_ar = t11320_g(t74635_ar)
    t74637_ar = t11320_g(PCons(t11720_g, PCons(t11517_g, NIL)))
    t74638_tp = (((t8548_g))(t74637_ar))(t74636_ar)
    t74639_tp = t5809_g("!x y. &0 <= x /\\ &0 <= y\n         ==> num_of_int(x * y) = num_of_int x * num_of_int y")
    t74640_ar = (t74639_tp, t74638_tp)
    t9927_g(t74640_ar)
end
# source int.ml:2105:1919556
const t74641_g = let
    t74642_c = ((t6377_g))(t71809_g)
    t74643_ar = PCons(t74642_c, PCons(t71721_g, PCons(t74606_g, NIL)))
    t74644_ar = t11320_g(t74643_ar)
    t74645_ar = t11311_g(t282_g, PCons(t11663_g, NIL))
    t74646_tp = (((t8548_g))(t74645_ar))(t74644_ar)
    t74647_tp = t5809_g("!x n. &0 <= x ==> num_of_int(x pow n) = num_of_int x EXP n")
    t74648_ar = (t74647_tp, t74646_tp)
    t9927_g(t74648_ar)
end
# source int.ml:2114:1920005
const t74649_evalres = let
    t74650_tp = t5809_g("num_divides:num->num->bool")
    t74651_ar = ("divides", t74650_tp)
    t74652_d = t4108_g(t74651_ar)
    nothing
end
# source int.ml:2115:1920066
const t74653_evalres = let
    t74654_tp = t5809_g("num_mod:num->num->num->bool")
    t74655_ar = ("mod", t74654_tp)
    t74656_d = t4108_g(t74655_ar)
    nothing
end
# source int.ml:2116:1920125
const t74657_evalres = let
    t74658_tp = t5809_g("num_coprime:num#num->bool")
    t74659_ar = ("coprime", t74658_tp)
    t74660_d = t4108_g(t74659_ar)
    nothing
end
# source int.ml:2117:1920185
const t74661_evalres = let
    t74662_tp = t5809_g("num_gcd:num#num->num")
    t74663_ar = ("gcd", t74662_tp)
    t74664_d = t4108_g(t74663_ar)
    nothing
end
# source int.ml:2118:1920236
const t74665_evalres = let
    t74666_tp = t5809_g("num_lcm:num#num->num")
    t74667_ar = ("lcm", t74666_tp)
    t74668_d = t4108_g(t74667_ar)
    nothing
end
# source int.ml:2120:1920288
const t74669_g = let
    t74670_ar = t5809_g("a divides b <=> &a divides &b")
    ((t41122_g))(t74670_ar)
end
# source int.ml:2123:1920357
const t74671_g = let
    t74672_ar = t5809_g("(mod n) x y <=> (mod &n) (&x) (&y)")
    ((t41122_g))(t74672_ar)
end
# source int.ml:2126:1920428
const t74673_g = let
    t74674_tp = t11320_g(PCons(t72713_g, PCons(t74671_g, NIL)))
    t74675_tp = t5809_g("!x y n. (x == y) (mod n) <=> (&x == &y) (mod &n)")
    t74676_ar = (t74675_tp, t74674_tp)
    t9927_g(t74676_ar)
end
# source int.ml:2130:1920541
const t74677_g = let
    t74678_ar = t5809_g("coprime(a,b) <=> coprime(&a,&b)")
    ((t41122_g))(t74678_ar)
end
# source int.ml:2133:1920612
const t74679_g = let
    t74680_ar = t5809_g("gcd(a,b) = num_of_int(gcd(&a,&b))")
    ((t41122_g))(t74680_ar)
end
# source int.ml:2136:1920681
const t74681_g = let
    t74682_ar = t5809_g("lcm(a,b) = num_of_int(lcm(&a,&b))")
    ((t41122_g))(t74682_ar)
end
# source int.ml:2144:1921071
const t74683_g = let
    t74684_ar = t17435_g(NIL)
    t74685_ar = t11320_g(PCons(t71831_g, PCons(t71809_g, NIL)))
    t74686_tp = (((t8548_g))(t74685_ar))(t74684_ar)
    t74687_tp = t5809_g("((!n. P(&n)) <=> (!i. ~(&0 <= i) \\/ P i)) /\\\n     ((?n. P(&n)) <=> (?i. &0 <= i /\\ P i))")
    t74688_ar = (t74687_tp, t74686_tp)
    l74689_pth_relativize = t9927_g(t74688_ar)
    t74690_ar = t339_g(t6377_g)
    t74691_ar = ((t11246_g))(t6265_g)
    l74692_relation_conv = t301_g(t74691_ar, t74690_ar, PCons(t71712_g, PCons(t71715_g, PCons(t71716_g, PCons(t71713_g, PCons(t71714_g, PCons(t71724_g, PCons(t71710_g, PCons(t71720_g, PCons(t71721_g, NIL))))))))))
    l74693_quantifier_conv = t11246_g(t6262_g, PCons(l74689_pth_relativize, NIL))
    t74694_ar = (((t5919_g))(t52663_g))(l74692_relation_conv)
    (((t5919_g))(t74694_ar))(l74693_quantifier_conv)
end
# source int.ml:2159:1921879
const t74695_g = let
    t74696_ar = t5809_g("NUMERAL k")
    t74697_c = (((t6794_g))(t74696_ar))(t71720_g)
    t74698_c = PCons(t74697_c, PCons(t71717_g, PCons(t71718_g, NIL)))
    t74699_c = PCons(t71710_g, t74698_c)
    t74700_c = PCons(t71714_g, t74699_c)
    t74701_c = PCons(t71713_g, t74700_c)
    t74702_c = PCons(t71716_g, t74701_c)
    t74703_c = PCons(t71715_g, t74702_c)
    t74704_ar = PCons(t71712_g, t74703_c)
    t74705_ar = t339_g(t6377_g)
    t74706_ar = ((t11246_g))(t6265_g)
    t74707_ar = t301_g(t74706_ar, t74705_ar, t74704_ar)
    t74708_ar = ((t6067_g))(t51520_g)
    t74709_ar = ((t15688_g))(t74708_ar)
    t74710_ar = t11246_g(t6262_g, PCons(t43813_g, NIL))
    t74711_ar = (((t5919_g))(t52663_g))(t74710_ar)
    t74712_ar = (((t5919_g))(t74711_ar))(t74709_ar)
    t74713_ar = (((t5919_g))(t74712_ar))(t15066_g)
    l74714_init_conv = (((t5919_g))(t74713_ar))(t74707_ar)
    l74721_is_numimage = (t74715_a) -> begin
    @nospecialize t74715_a
        t74716_scrut = t74715_a
        t74717_m = nothing
        t74718_md = false
        if !t74718_md
            l74719_n = nothing
            if (((t74716_scrut) isa Application) && (((getfield((t74716_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t74716_scrut), :fn)), :name)), "int_of_num"))))
                l74719_n = getfield((t74716_scrut), :arg)
                t74720_ar = ((t43361_g))(l74719_n)
                if (ml_not(t74720_ar))
                    t74717_m = true
                    t74718_md = true
                end
            end
        end
        if !t74718_md
            t74717_m = false
            t74718_md = true
        end
        if !t74718_md
            throw(Match_failure("int.ml", 2170, 4))
        end
    return t74717_m
end
    (t74722_a) -> begin
    @nospecialize t74722_a
        t74723_tryr = nothing
        try
            l74725_th1 = ((l74714_init_conv))(t74722_a)
            t74726_ar = concl(l74725_th1)
            l74727_tm1 = rand(t74726_ar)
            t74728_lv = ((t2146_g))(l74727_tm1)
            l74729_avs = getfield((t74728_lv), 1)
            l74730_bod = getfield((t74728_lv), 2)
            t74731_ar = (((t2061_g))(l74721_is_numimage))(l74730_bod)
            l74732_nim = t918_g(t74731_ar)
            t74733_ar = (((t339_g))(type_of))(l74732_nim)
            l74734_gvs = t1742_g(PCons(l74730_bod, NIL), t74733_ar)
            l74737_pths = (((t339_g))((t74735_a) -> begin
    @nospecialize t74735_a
                t74736_ar = rand(t74735_a)
    return (((t6794_g))(t74736_ar))(t71725_g)
end))(l74732_nim)
            t74738_ar = ((t268_g))(t6612_g)
            t74739_ar = (((t301_g))(t74738_ar))(concl)
            l74740_ibod = t450_g(t74739_ar, l74737_pths, l74730_bod)
            t74741_ar = t842_g(l74734_gvs, l74732_nim)
            l74742_gbod = (((t1894_g))(t74741_ar))(l74740_ibod)
            t74743_ar = ((t71890_g))(l74742_gbod)
            t74744_ar = t842_g(l74732_nim, l74734_gvs)
            l74745_th2 = INST(t74744_ar, t74743_ar)
            t74746_ar = ((t289_g))(t6613_g)
            t74747_ar = t463_g(t74746_ar, l74737_pths, l74745_th2)
            l74748_th3 = (((t6920_g))(l74729_avs))(t74747_ar)
            t74749_ar = t5870_g(l74725_th1)
            t74723_tryr = EQ_MP(t74749_ar, l74748_th3)
        catch t74750_exn
            if !(t74750_exn isa MLException); rethrow(); end
            t74724_tryd = false
            if !t74724_tryd
                l74751_msg = nothing
                if ((t74750_exn) isa HolError)
                    l74751_msg = getfield((t74750_exn), :message)
                    t74752_ar = ml_string_concat(": ", l74751_msg)
                    t74753_ar = ((t4043_g))(t74722_a)
                    t74754_ar = ml_string_concat(t74753_ar, t74752_ar)
                    t74755_ar = ml_string_concat("ARITH_RULE ", t74754_ar)
                    t74723_tryr = ml_failwith(t74755_ar)
                    t74724_tryd = true
                end
            end
            if !t74724_tryd; rethrow(); end
        end
    return t74723_tryr
end
end
# source int.ml:2190:1923128
const t74756_g = let
    t74757_ar = (((t301_g))(t6490_g))(t74695_g)
    ((t8871_g))(t74757_ar)
end
# source int.ml:2192:1923180
const t74758_g = let
    t74759_ar = t5802_g("num")
    t69282_g(t74759_ar, PCons("=", PCons("<", PCons("<=", PCons(">", PCons(">=", NIL))))), PCons("+", PCons("-", PCons("*", PCons("SUC", PCons("PRE", NIL))))), t74756_g)
end
# source int.ml:2200:1923542
const t74760_g = let
    t74761_tp = t11320_g(PCons(t71708_g, PCons(t71709_g, PCons(t71707_g, PCons(t71373_g, NIL)))))
    t74762_tp = t5809_g("(~(x:int <= y) <=> y + &1 <= x) /\\\n        (~(x < y) <=> y <= x) /\\\n        (~(x = y) <=> x + &1 <= y \\/ y + &1 <= x) /\\\n        (x < y <=> x + &1 <= y)")
    t74763_ar = (t74762_tp, t74761_tp)
    l74764_pth = t9927_g(t74763_ar)
    l74765_atom_CONV = t11246_g(t282_g, PCons(l74764_pth, NIL))
    l74766_bub_CONV = t11246_g(t6265_g, PCons(t71073_g, PCons(t71121_g, PCons(t71123_g, PCons(t71125_g, PCons(t71127_g, PCons(t71131_g, PCons(t71146_g, PCons(t71168_g, PCons(t71241_g, PCons(t71227_g, PCons(t71312_g, PCons(t71272_g, PCons(t71290_g, PCons(t71301_g, NIL)))))))))))))))
    t74767_ar = t5964_g(l74765_atom_CONV)
    l74768_base_CONV = (((t5919_g))(t74767_ar))(l74766_bub_CONV)
    l74773_NNF_NORM_CONV = (((t14496_g))(false))((l74768_base_CONV, (t74769_a) -> begin
    @nospecialize t74769_a
        t74770_ar = ((t7168_g))(t74769_a)
        t74771_tp = ((l74768_base_CONV))(t74770_ar)
        t74772_tp = ((l74768_base_CONV))(t74769_a)
    return (t74772_tp, t74771_tp)
end))
    l74774_x_tm = t5809_g("x:int")
    l74775_y_tm = t5809_g("y:int")
    l74776_n_tm = t5809_g("n:num")
    l74777_pth_pos = (((t6794_g))(l74776_n_tm))(t71725_g)
    l74778_pth_add = t6823_g(PCons(l74774_x_tm, PCons(l74775_y_tm, NIL)), t71584_g)
    l74779_pth_mul = t6823_g(PCons(l74774_x_tm, PCons(l74775_y_tm, NIL)), t71599_g)
    l74780_pth_pow = t6823_g(PCons(l74774_x_tm, PCons(l74776_n_tm, NIL)), t71743_g)
    t74781_cell = MLRef(nothing)
    t74781_cell[] = (t74782_a) -> begin
    @nospecialize t74782_a
        t74783_scrut = t74782_a
        t74784_m = nothing
        t74785_md = false
        if !t74785_md
            l74786_rtm = nothing
            if (((t74783_scrut) isa Application) && (((getfield((t74783_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t74783_scrut), :fn)), :name)), "int_of_num"))))
                l74786_rtm = getfield((t74783_scrut), :arg)
                t74784_m = INST(PCons((l74786_rtm, l74776_n_tm), NIL), l74777_pth_pos)
                t74785_md = true
            end
        end
        if !t74785_md
            l74787_ltm = nothing
            l74788_rtm = nothing
            if (((t74783_scrut) isa Application) && (((getfield((t74783_scrut), :fn)) isa Application) && (((getfield((getfield((t74783_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t74783_scrut), :fn)), :fn)), :name)), "int_add")))))
                l74787_ltm = getfield((getfield((t74783_scrut), :fn)), :arg)
                l74788_rtm = getfield((t74783_scrut), :arg)
                l74789_lth = ((t74781_cell[]))(l74787_ltm)
                l74790_rth = ((t74781_cell[]))(l74788_rtm)
                t74791_ar = (((t6508_g))(l74789_lth))(l74790_rth)
                t74792_ar = INST(PCons((l74787_ltm, l74774_x_tm), PCons((l74788_rtm, l74775_y_tm), NIL)), l74778_pth_add)
                t74784_m = (((t6613_g))(t74792_ar))(t74791_ar)
                t74785_md = true
            end
        end
        if !t74785_md
            l74793_ltm = nothing
            l74794_rtm = nothing
            if (((t74783_scrut) isa Application) && (((getfield((t74783_scrut), :fn)) isa Application) && (((getfield((getfield((t74783_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t74783_scrut), :fn)), :fn)), :name)), "int_mul")))))
                l74793_ltm = getfield((getfield((t74783_scrut), :fn)), :arg)
                l74794_rtm = getfield((t74783_scrut), :arg)
                l74795_lth = ((t74781_cell[]))(l74793_ltm)
                l74796_rth = ((t74781_cell[]))(l74794_rtm)
                t74797_ar = (((t6508_g))(l74795_lth))(l74796_rth)
                t74798_ar = INST(PCons((l74793_ltm, l74774_x_tm), PCons((l74794_rtm, l74775_y_tm), NIL)), l74779_pth_mul)
                t74784_m = (((t6613_g))(t74798_ar))(t74797_ar)
                t74785_md = true
            end
        end
        if !t74785_md
            l74799_ltm = nothing
            l74800_rtm = nothing
            if (((t74783_scrut) isa Application) && (((getfield((t74783_scrut), :fn)) isa Application) && (((getfield((getfield((t74783_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t74783_scrut), :fn)), :fn)), :name)), "int_pow")))))
                l74799_ltm = getfield((getfield((t74783_scrut), :fn)), :arg)
                l74800_rtm = getfield((t74783_scrut), :arg)
                l74801_lth = ((t74781_cell[]))(l74799_ltm)
                t74802_ar = INST(PCons((l74799_ltm, l74774_x_tm), PCons((l74800_rtm, l74776_n_tm), NIL)), l74780_pth_pow)
                t74784_m = (((t6613_g))(t74802_ar))(l74801_lth)
                t74785_md = true
            end
        end
        if !t74785_md
            t74784_m = ml_failwith("INT_POS_RULE")
            t74785_md = true
        end
        if !t74785_md
            throw(Match_failure("int.ml", 2223, 6))
        end
    return t74784_m
end
    l74803_INT_POS_RULE = t74781_cell[]
    t74804_c = ((t40975_g))(PCons(t73046_g, NIL))
    t74805_c = PCons(t74804_c, NIL)
    t74806_ar = ((t11397_g))(PCons(t72176_g, PCons(t73810_g, NIL)))
    t74807_c = t5809_g("m rem n")
    t74808_c = PCons(t74807_c, NIL)
    t74809_c = t5809_g("m div n")
    t74810_ar = PCons(t74809_c, t74808_c)
    t74811_ar = t8592_g(t9224_g, t74810_ar)
    t74812_c = (((t8548_g))(t74811_ar))(t74806_ar)
    t74813_ar = PCons(t74812_c, t74805_c)
    t74814_ar = (((t8548_g))(t9062_g))(t9550_g)
    t74815_c = (((t8549_g))(t74814_ar))(t74813_ar)
    t74816_c = PCons(t74815_c, NIL)
    t74817_ar = t11320_g(PCons(t72197_g, PCons(t72201_g, NIL)))
    t74818_c = ((t6377_g))(t11499_g)
    t74819_c = PCons(t74818_c, PCons(t11696_g, NIL))
    t74820_ar = PCons(t11624_g, t74819_c)
    t74821_ar = t11320_g(t74820_ar)
    t74822_ar = ((t11330_g))(PCons(t71534_g, PCons(t71580_g, NIL)))
    t74823_ar = (((t8548_g))(t74822_ar))(t74821_ar)
    t74824_c = (((t8548_g))(t74823_ar))(t74817_ar)
    t74825_ar = PCons(t74824_c, t74816_c)
    t74826_ar = ((t11330_g))(NIL)
    t74827_ar = t5809_g("n:int = &0")
    t74828_ar = t13728_g(t74827_ar)
    t74829_c = ((t6377_g))(t71373_g)
    t74830_ar = PCons(t74829_c, NIL)
    t74831_ar = t11320_g(t74830_ar)
    t74832_ar = (((t8548_g))(t74831_ar))(t74828_ar)
    t74833_ar = (((t8548_g))(t74832_ar))(t74826_ar)
    l74834_tac = (((t8549_g))(t74833_ar))(t74825_ar)
    t74835_tp = t5809_g("P (m div n) (m rem n) <=>\n       ?q r. (n = &0 /\\ q = &0 /\\ r = m \\/\n              m = q * n + r /\\\n              &0 <= r /\\ r + &1 <= abs n) /\\\n             P q r")
    t74836_ar = (t74835_tp, l74834_tac)
    l74837_DIVREM_ELIM_THM = t9927_g(t74836_ar)
    t74838_tp = t5809_g("P (m div n) (m rem n) <=>\n       ?q r. (n = &0 /\\ q = &0 /\\ r = m \\/\n              m = q * n + r /\\\n              (&0 <= m /\\ &0 <= n ==> &0 <= q) /\\\n              &0 <= r /\\ r + &1 <= abs n) /\\\n             P q r")
    t74839_ar = (t74838_tp, l74834_tac)
    l74840_DIVREM_ELIM_THM_ = t9927_g(t74839_ar)
    t74841_tp = t11388_g(PCons(l74840_DIVREM_ELIM_THM_, PCons(t71867_g, NIL)))
    t74842_tp = t5809_g("&0 <= m /\\ &0 <= n\n       ==> (P (m div n) (m rem n) <=>\n            ?q r. (n = &0 /\\ q = &0 /\\ r = m \\/\n                   m = q * n + r /\\\n                   &0 <= q /\\\n                   &0 <= r /\\ r + &1 <= n) /\\\n                  P q r)")
    t74843_ar = (t74842_tp, t74841_tp)
    l74844_DIVREM_ELIM_THM_POS = t9927_g(t74843_ar)
    t74845_ar = ((t5966_g))(t5839_g)
    l74846_BETA2_CONV = (((t5919_g))(t74845_ar))(t5839_g)
    l74847_div_tm = t5809_g("(div):int->int->int")
    l74848_rem_tm = t5809_g("(rem):int->int->int")
    l74849_p_tm = t5809_g("P:int->int->bool")
    l74850_m_tm = t5809_g("m:int")
    l74851_n_tm = t5809_g("n:int")
    l74852_is_div = ((t2106_g))(l74847_div_tm)
    l74853_is_rem = ((t2106_g))(l74848_rem_tm)
    l74857_is_divrem = (t74854_a) -> begin
    @nospecialize t74854_a
        t74855_bl = ((l74852_is_div))(t74854_a)
        t74856_br = true
        if !(t74855_bl)
            t74856_br = ((l74853_is_rem))(t74854_a)
        end
    return t74856_br
end
    t74858_cell = MLRef(nothing)
    t74858_cell[] = (t74859_a) -> begin
    @nospecialize t74859_a
        t74860_tryr = nothing
        try
            t74865_ar = (((t2061_g))((t74862_a) -> begin
    @nospecialize t74862_a
                t74863_bl = ((l74857_is_divrem))(t74862_a)
                t74864_br = false
                if t74863_bl
                    t74864_br = t2027_g(t74862_a, t74859_a)
                end
    return t74864_br
end))(t74859_a)
            t74866_ar = t889_g(t2027_g, t74865_ar)
            l74867_t = t325_g(t74866_ar)
            l74868_x = ((t5817_g))(l74867_t)
            l74869_y = rand(l74867_t)
            t74870_tp = mk_comb((l74847_div_tm, l74868_x))
            t74871_ar = (t74870_tp, l74869_y)
            l74872_dtm = mk_comb(t74871_ar)
            t74873_tp = mk_comb((l74848_rem_tm, l74868_x))
            t74874_ar = (t74873_tp, l74869_y)
            l74875_rtm = mk_comb(t74874_ar)
            l74876_n = ((t1690_g))(PCons(t74859_a, NIL))
            t74877_tp = type_of(l74872_dtm)
            t74878_ar = (l74876_n, t74877_tp)
            l74879_vd = t1683_g(t74878_ar)
            t74880_tp = type_of(l74875_rtm)
            t74881_tp = ml_iadd(l74876_n, 1)
            t74882_ar = (t74881_tp, t74880_tp)
            l74883_vr = t1683_g(t74882_ar)
            t74884_tp = (((t1894_g))(PCons((l74879_vd, l74872_dtm), PCons((l74883_vr, l74875_rtm), NIL))))(t74859_a)
            t74885_ar = (PCons(l74879_vd, PCons(l74883_vr, NIL)), t74884_tp)
            l74886_p = t1824_g(t74885_ar)
            l74887_th0 = INST(PCons((l74886_p, l74849_p_tm), PCons((l74868_x, l74850_m_tm), PCons((l74869_y, l74851_n_tm), NIL))), l74844_DIVREM_ELIM_THM_POS)
            t74888_tryr = nothing
            try
                t74890_ar = concl(l74887_th0)
                t74891_ar = ((t5817_g))(t74890_ar)
                t74892_lv = ((t2140_g))(t74891_ar)
                l74893_ltm = getfield((t74892_lv), 1)
                l74894_rtm = getfield((t74892_lv), 2)
                t74895_ar = rand(l74894_rtm)
                t74896_ar = ((l74803_INT_POS_RULE))(t74895_ar)
                t74897_ar = rand(l74893_ltm)
                t74898_ar = ((l74803_INT_POS_RULE))(t74897_ar)
                t74899_ar = (((t6508_g))(t74898_ar))(t74896_ar)
                t74888_tryr = (((t6613_g))(l74887_th0))(t74899_ar)
            catch t74900_exn
                if !(t74900_exn isa MLException); rethrow(); end
                t74889_tryd = false
                if !t74889_tryd
                    if ((t74900_exn) isa HolError)
                        t74888_tryr = INST(PCons((l74886_p, l74849_p_tm), PCons((l74868_x, l74850_m_tm), PCons((l74869_y, l74851_n_tm), NIL))), l74837_DIVREM_ELIM_THM)
                        t74889_tryd = true
                    end
                end
                if !t74889_tryd; rethrow(); end
            end
            l74901_th1 = t74888_tryr
            t74902_ar = ((t5977_g))(l74846_BETA2_CONV)
            t74903_ar = t431_g(2, t6052_g, t74902_ar)
            t74904_ar = ((t5977_g))(l74846_BETA2_CONV)
            t74905_ar = (((t5991_g))(t74904_ar))(t74903_ar)
            l74906_th2 = t6333_g(t74905_ar, l74901_th1)
            t74907_ar = t431_g(2, t6052_g, t74150_g)
            t74908_ar = ((t5977_g))(t74907_ar)
            l74909_th3 = t6333_g(t74908_ar, l74906_th2)
            t74910_ar = ((t5977_g))(t74858_cell[])
            t74911_ar = ((t6052_g))(t74910_ar)
            t74912_ar = ((t6052_g))(t74911_ar)
            t74913_ar = ((t5977_g))(t74912_ar)
            t74860_tryr = t6333_g(t74913_ar, l74909_th3)
        catch t74914_exn
            if !(t74914_exn isa MLException); rethrow(); end
            t74861_tryd = false
            if !t74861_tryd
                if ((t74914_exn) isa HolError)
                    t74860_tryr = REFL(t74859_a)
                    t74861_tryd = true
                end
            end
            if !t74861_tryd; rethrow(); end
        end
    return t74860_tryr
end
    t74915_cell = MLRef(nothing)
    t74915_cell[] = (t74916_a) -> begin
    @nospecialize t74916_a
        t74917_bl = ((t2144_g))(t74916_a)
        t74918_br = true
        if !(t74917_bl)
            t74918_br = ((t2147_g))(t74916_a)
        end
        t74919_ifr = nothing
        if (t74918_br)
            t74919_ifr = t6052_g(t74915_cell[], t74916_a)
        else
            t74919_ifr = ((t74858_cell[]))(t74916_a)
        end
    return t74919_ifr
end
    l74920_INT_DIVREM_ELIM_CONV = t74915_cell[]
    t74921_ar = t5809_g("(\\/)")
    t74922_ar = (((t6266_g))(t74921_ar))(t15563_g)
    t74923_ar = t11246_g(t6262_g, PCons(t71882_g, PCons(t71878_g, NIL)))
    t74924_ar = ((t6264_g))(t5839_g)
    t74925_ar = (((t5919_g))(t74924_ar))(t14375_g)
    t74926_ar = (((t5919_g))(t74925_ar))(t74923_ar)
    t74927_ar = (((t5919_g))(t74926_ar))(t15053_g)
    t74928_ar = (((t5919_g))(t74927_ar))(t74922_ar)
    t74929_ar = (((t5919_g))(t74928_ar))(t74150_g)
    t74930_ar = (((t5919_g))(t74929_ar))(l74920_INT_DIVREM_ELIM_CONV)
    l74931_init_CONV = (((t5919_g))(t74930_ar))(l74773_NNF_NORM_CONV)
    l74932_p_tm = t5809_g("p:bool")
    l74933_not_tm = t5809_g("(~)")
    t74934_ar = ((t7168_g))(l74932_p_tm)
    t74935_tp = ((t7168_g))(t74934_ar)
    t74936_ar = (t74935_tp, l74932_p_tm)
    t74937_ar = mk_eq(t74936_ar)
    l74938_pth = ((t14044_g))(t74937_ar)
    (t74939_a) -> begin
    @nospecialize t74939_a
        t74940_tryr = nothing
        try
            l74942_th0 = INST(PCons((t74939_a, l74932_p_tm), NIL), l74938_pth)
            t74943_ar = ((t7168_g))(t74939_a)
            l74944_th1 = ((l74931_init_CONV))(t74943_ar)
            t74945_ar = concl(l74944_th1)
            t74946_ar = rand(t74945_ar)
            t74947_ar = ((t7168_g))(t74946_ar)
            l74948_th2 = ((t69264_g))(t74947_ar)
            t74949_ar = t5870_g(l74944_th1)
            t74950_ar = (((t5853_g))(l74933_not_tm))(t74949_ar)
            t74951_ar = EQ_MP(t74950_ar, l74948_th2)
            t74940_tryr = EQ_MP(l74942_th0, t74951_ar)
        catch t74952_exn
            if !(t74952_exn isa MLException); rethrow(); end
            t74941_tryd = false
            if !t74941_tryd
                l74953_m = nothing
                if ((t74952_exn) isa HolError)
                    l74953_m = getfield((t74952_exn), :message)
                    t74954_ar = ml_string_concat(": ", l74953_m)
                    t74955_ar = ((t4043_g))(t74939_a)
                    t74956_ar = ml_string_concat(t74955_ar, t74954_ar)
                    t74957_ar = ml_string_concat("INT_ARITH ", t74956_ar)
                    t74940_tryr = ml_failwith(t74957_ar)
                    t74941_tryd = true
                end
            end
            if !t74941_tryd; rethrow(); end
        end
    return t74940_tryr
end
end
# source int.ml:2327:1928921
const t74958_g = let
    t74959_ar = (((t301_g))(t6490_g))(t74760_g)
    ((t8871_g))(t74959_ar)
end
# source int.ml:2329:1928976
const t74960_g = let
    t74961_ar = t5802_g("int")
    t69282_g(t74961_ar, PCons("=", PCons("int_lt", PCons("int_le", PCons("int_gt", PCons("int_ge", NIL))))), PCons("int_add", PCons("int_sub", PCons("int_mul", PCons("int_neg", PCons("int_abs", PCons("int_max", PCons("int_min", PCons("int_pow", PCons("int_of_num", NIL))))))))), t74958_g)
end
# source int.ml:2343:1929764
const t74962_evalres = let
    t74963_d = t39150_g(t71438_g, t74097_g)
    nothing
end
# source int.ml:2345:1929815
const t74964_evalres = let
    t74965_ar = t5809_g("min x y:int = x \\/ min x y = y")
    t74966_tp = ((t74760_g))(t74965_ar)
    t74967_ar = t5809_g("x:int >= min x y /\\ y >= min x y")
    t74968_tp = ((t74760_g))(t74967_ar)
    t74969_tp = (t74968_tp, t74966_tp, 2)
    t74970_c = ("int_min", t74969_tp)
    t74971_c = PCons(t74970_c, NIL)
    t74972_ar = t5809_g("max x y:int = x \\/ max x y = y")
    t74973_tp = ((t74760_g))(t74972_ar)
    t74974_ar = t5809_g("x:int <= max x y /\\ y <= max x y")
    t74975_tp = ((t74760_g))(t74974_ar)
    t74976_tp = (t74975_tp, t74973_tp, 1)
    t74977_c = ("int_max", t74976_tp)
    t74978_c = PCons(t74977_c, t74971_c)
    t74979_ar = t5809_g("abs x:int = x \\/ abs x = --x")
    t74980_tp = ((t74760_g))(t74979_ar)
    t74981_ar = t5809_g("x:int <= abs x /\\ --x <= abs x")
    t74982_tp = ((t74760_g))(t74981_ar)
    t74983_tp = (t74982_tp, t74980_tp, 1)
    t74984_c = ("int_abs", t74983_tp)
    t74985_ar = PCons(t74984_c, t74978_c)
    t74986_ar = t5809_g("x:int <= k \\/ k < x")
    t74987_tp = ((t74760_g))(t74986_ar)
    t74988_c = (t74987_tp, t71459_g)
    t74989_tp = Some(t74988_c)
    t74990_tp = t5809_g("&0:int")
    t74991_ar = t5809_g("x:int = y \\/ x < y \\/ y < x")
    t74992_tp = ((t74760_g))(t74991_ar)
    t74993_ar = (t74992_tp, t74990_tp, t74989_tp)
    t74994_c = ((t6377_g))(t71073_g)
    t74995_c = PCons(t74994_c, NIL)
    t74996_c = ((t6377_g))(t71121_g)
    t74997_ar = PCons(t74996_c, t74995_c)
    t74998_ar = t11320_g(t74997_ar)
    t74999_c = ((t6377_g))(t71168_g)
    t75000_c = PCons(t74999_c, NIL)
    t75001_c = ((t6377_g))(t71131_g)
    t75002_ar = PCons(t75001_c, t75000_c)
    t75003_ar = t11320_g(t75002_ar)
    t75004_ar = (((t8548_g))(t75003_ar))(t74998_ar)
    t75005_tp = (((t8548_g))(t75004_ar))(t74958_g)
    t75006_tp = t5809_g("(x < y <=> real_of_int x + &1 <= real_of_int y) /\\\n     (x <= y <=> real_of_int x <= real_of_int y) /\\\n     (x > y <=> real_of_int y + &1 <= real_of_int x) /\\\n     (x >= y <=> real_of_int y <= real_of_int x) /\\\n     (x = y <=> real_of_int x = real_of_int y) /\\\n     (~(x < y) <=> real_of_int y <= real_of_int x) /\\\n     (~(x <= y) <=> real_of_int y + &1 <= real_of_int x) /\\\n     (~(x > y) <=> real_of_int x <= real_of_int y) /\\\n     (~(x >= y) <=> real_of_int x + &1 <= real_of_int y)")
    t75007_ar = (t75006_tp, t75005_tp)
    t75008_c = t9927_g(t75007_ar)
    t75009_ar = PCons(t75008_c, NIL)
    t75010_tp = t11246_g(t282_g, t75009_ar)
    t75011_ar = (t75010_tp, PCons(t71131_g, PCons(t71146_g, PCons(t71168_g, PCons(t71227_g, PCons(t71241_g, PCons(t71312_g, NIL)))))))
    t75012_d = ((((((t70853_g))("int"))((PCons("int_lt", PCons("int_le", PCons("int_gt", PCons("int_ge", NIL)))), PCons("int_add", PCons("int_sub", NIL)), PCons("int_mul", NIL), PCons("int_pow", NIL), PCons("int_neg", PCons("int_of_num", PCons("real_of_int", NIL))))))(t75011_ar))(t74993_ar))(t74985_ar)
    nothing
end
# source int.ml:2372:1931162
const t75013_evalres = let
    t75014_ar = ml_deref(t38974_g)
    t75015_ar = ml_append_list(PCons("int_add", PCons("int_mul", NIL)), t75014_ar)
    t75016_d = ml_assign!(t38974_g, t75015_ar)
    nothing
end
# source int.ml:2374:1931228
const t75017_evalres = let
    t75018_d = t40557_g(PCons(t72176_g, PCons(t74610_g, NIL)))
    nothing
end
# source int.ml:2380:1931524
const t75019_g = let
    t75020_ar = ((t17434_g))(NIL)
    t75021_ar = t5809_g("n = 0 \\/ n DIV 2 < n /\\ (n = 2 * n DIV 2 \\/ n = 2 * n DIV 2 + 1)")
    t75022_ar = ((t74695_g))(t75021_ar)
    t75023_ar = ((t9517_g))(t75022_ar)
    t75024_ar = t9360_g(t44597_g)
    t75025_ar = (((t8548_g))(t9225_g))(t9550_g)
    t75026_ar = (((t8548_g))(t75025_ar))(t75024_ar)
    t75027_ar = (((t8548_g))(t75026_ar))(t9225_g)
    t75028_ar = (((t8548_g))(t75027_ar))(t75023_ar)
    t75029_tp = (((t8548_g))(t75028_ar))(t75020_ar)
    t75030_tp = t5809_g("!P. P 0 /\\ (!n. P n ==> P(2 * n) /\\ P(2 * n + 1)) ==> !n. P n")
    t75031_ar = (t75030_tp, t75029_tp)
    t9927_g(t75031_ar)
end
# source int.ml:2387:1931813
const t75032_g = let
    t75033_ar = t5809_g("n = 2 * n DIV 2 \\/ n = 2 * n DIV 2 + 1")
    t75034_c = ((t74695_g))(t75033_ar)
    t75035_ar = PCons(t75034_c, NIL)
    t75036_tp = t17435_g(t75035_ar)
    t75037_tp = t5809_g("!P. (!n. P n) <=> (!n. P(2 * n)) /\\ (!n. P(2 * n + 1))")
    t75038_ar = (t75037_tp, t75036_tp)
    t9927_g(t75038_ar)
end
# source int.ml:2391:1931971
const t75039_g = let
    t75040_ar = t5809_g("~(m <= n) ==> n = m - 1 - (m - 1 - n)")
    t75041_c = ((t74695_g))(t75040_ar)
    t75042_ar = PCons(t75041_c, NIL)
    t75043_c = ((t17434_g))(t75042_ar)
    t75044_c = PCons(t75043_c, NIL)
    t75045_ar = t9477_g(t9360_g)
    t75046_ar = t5809_g("~(m <= p) ==> m - 1 - (m - 1 - p) = p")
    t75047_c = ((t74695_g))(t75046_ar)
    t75048_ar = PCons(t75047_c, NIL)
    t75049_ar = ((t11397_g))(t75048_ar)
    t75050_ar = t5809_g("m - 1 - p")
    t75051_ar = ((t6794_g))(t75050_ar)
    t75052_ar = (((t301_g))(t9046_g))(t75051_ar)
    t75053_ar = t9571_g(t75052_ar)
    t75054_ar = ((t11397_g))(NIL)
    t75055_ar = t5809_g("m:num <= p")
    t75056_ar = t13728_g(t75055_ar)
    t75057_ar = t5809_g("p:num")
    t75058_c = ((t9222_g))(t75057_ar)
    t75059_c = PCons(t75058_c, NIL)
    t75060_ar = PCons(t74758_g, t75059_c)
    t75064_ar = t9477_g((t75061_a) -> begin
    @nospecialize t75061_a
        t75062_ar = ((t8694_g))(t75061_a)
        t75063_ar = t9571_g(t9360_g)
    return (((t8548_g))(t75063_ar))(t75062_ar)
end)
    t75065_ar = t9360_g(t44597_g)
    t75066_ar = (((t8548_g))(t75065_ar))(t9225_g)
    t75067_ar = (((t8548_g))(t75066_ar))(t75064_ar)
    t75068_ar = (((t8548_g))(t75067_ar))(t9267_g)
    t75069_ar = (((t8549_g))(t75068_ar))(t75060_ar)
    t75070_ar = (((t8548_g))(t75069_ar))(t75056_ar)
    t75071_ar = (((t8548_g))(t75070_ar))(t75054_ar)
    t75072_ar = (((t8548_g))(t75071_ar))(t9550_g)
    t75073_ar = (((t8548_g))(t75072_ar))(t75053_ar)
    t75074_ar = (((t8548_g))(t75073_ar))(t75049_ar)
    t75075_ar = (((t8548_g))(t75074_ar))(t75045_ar)
    t75076_c = (((t8548_g))(t75075_ar))(t74758_g)
    t75077_ar = PCons(t75076_c, t75044_c)
    t75078_ar = t5809_g("!i. P(m - 1 - i)")
    t75079_ar = (((t9575_g))(t75078_ar))(t9046_g)
    t75080_c = ((t17434_g))(PCons(t44018_g, NIL))
    t75081_ar = PCons(t75080_c, PCons(t8567_g, NIL))
    t75082_ar = t5809_g("m = 0")
    t75083_ar = t13728_g(t75082_ar)
    t75084_ar = ((t8574_g))(t9225_g)
    t75085_ar = (((t8548_g))(t75084_ar))(t9550_g)
    t75086_ar = (((t8548_g))(t75085_ar))(t75083_ar)
    t75087_ar = (((t8549_g))(t75086_ar))(t75081_ar)
    t75088_ar = (((t8548_g))(t75087_ar))(t75079_ar)
    t75089_tp = (((t8549_g))(t75088_ar))(t75077_ar)
    t75090_tp = t5809_g("!P m:num.\n        (!n. m <= n ==> P n) /\\\n        (!n. n < m /\\ (!p. n < p ==> P p) ==> P n)\n        ==> (!n. P n)")
    t75091_ar = (t75090_tp, t75089_tp)
    t9927_g(t75091_ar)
end
# source int.ml:2410:1932770
const t75092_g = let
    t75093_ar = ((t11397_g))(PCons(t44225_g, NIL))
    t75094_ar = t9360_g(t71755_g)
    t75095_ar = ((t11330_g))(PCons(t71735_g, PCons(t71537_g, NIL)))
    t75096_ar = t9360_g(t73794_g)
    t75097_ar = t11270_g(PCons(t44179_g, NIL))
    t75098_c = ((t8749_g))(t75097_ar)
    t75099_c = PCons(t75098_c, NIL)
    t75100_ar = t11320_g(PCons(t71733_g, PCons(t73302_g, NIL)))
    t75101_ar = t11261_g(t282_g, PCons(t44253_g, NIL))
    t75102_ar = ((t9489_g))(t8981_g)
    t75103_ar = (((t301_g))(t75102_ar))(t75101_ar)
    t75104_ar = t9571_g(t75103_ar)
    t75105_c = (((t8548_g))(t75104_ar))(t75100_ar)
    t75106_ar = PCons(t75105_c, t75099_c)
    t75107_ar = ((t11330_g))(NIL)
    t75108_ar = t5809_g("MIN m n = if n <= m then n else m")
    t75109_c = ((t74695_g))(t75108_ar)
    t75110_ar = PCons(t75109_c, NIL)
    t75111_c = t11320_g(t75110_ar)
    t75112_c = PCons(t75111_c, NIL)
    t75113_ar = ((t11330_g))(PCons(t72201_g, PCons(t73502_g, NIL)))
    t75114_c = t5809_g("n = 0")
    t75115_c = PCons(t75114_c, NIL)
    t75116_c = t5809_g("m = 0")
    t75117_ar = PCons(t75116_c, t75115_c)
    t75118_ar = t8592_g(t13728_g, t75117_ar)
    t75119_ar = t5809_g("MIN a b = 0 <=> a = 0 \\/ b = 0")
    t75120_c = ((t74695_g))(t75119_ar)
    t75121_c = PCons(t75120_c, NIL)
    t75122_ar = PCons(t71762_g, t75121_c)
    t75123_ar = ((t11330_g))(t75122_ar)
    t75124_ar = (((t8548_g))(t75123_ar))(t75118_ar)
    t75125_c = (((t8548_g))(t75124_ar))(t75113_ar)
    t75126_ar = PCons(t75125_c, t75112_c)
    t75127_ar = t5809_g("p:int = &0")
    t75128_ar = t13728_g(t75127_ar)
    t75129_ar = ((t11330_g))(PCons(t73251_g, NIL))
    t75130_ar = t5809_g("x:int = &0")
    t75131_ar = t13728_g(t75130_ar)
    t75132_ar = ((t8574_g))(t9225_g)
    t75133_ar = (((t8548_g))(t75132_ar))(t75131_ar)
    t75134_ar = (((t8548_g))(t75133_ar))(t75129_ar)
    t75135_ar = (((t8548_g))(t75134_ar))(t75128_ar)
    t75136_ar = (((t8549_g))(t75135_ar))(t75126_ar)
    t75137_ar = (((t8548_g))(t75136_ar))(t14101_g)
    t75138_ar = (((t8548_g))(t75137_ar))(t75107_ar)
    t75139_ar = (((t8549_g))(t75138_ar))(t75106_ar)
    t75140_ar = (((t8548_g))(t75139_ar))(t75096_ar)
    t75141_ar = (((t8548_g))(t75140_ar))(t75095_ar)
    t75142_ar = (((t8548_g))(t75141_ar))(t75094_ar)
    t75143_ar = (((t8548_g))(t75142_ar))(t75093_ar)
    t75144_tp = (((t8548_g))(t75143_ar))(t74960_g)
    t75145_tp = t5809_g("!x p m n. x rem (p pow m) rem (p pow n) = x rem (p pow MIN m n)")
    t75146_ar = (t75145_tp, t75144_tp)
    t9927_g(t75146_ar)
end
# source int.ml:2432:1933881
const t75147_g = let
    t75148_c = ((t6377_g))(t74621_g)
    t75149_c = PCons(t75148_c, PCons(t74418_g, NIL))
    t75150_ar = PCons(t74679_g, t75149_c)
    t75151_tp = t11320_g(t75150_ar)
    t75152_tp = t5809_g("!a b. &(gcd(a,b)) = gcd(&a,&b)")
    t75153_ar = (t75152_tp, t75151_tp)
    t9927_g(t75153_ar)
end
# source int.ml:2436:1933990
const t75154_g = let
    t75155_c = ((t6377_g))(t74621_g)
    t75156_c = PCons(t75155_c, PCons(t74442_g, NIL))
    t75157_ar = PCons(t74681_g, t75156_c)
    t75158_tp = t11320_g(t75157_ar)
    t75159_tp = t5809_g("!a b. &(lcm(a,b)) = lcm(&a,&b)")
    t75160_ar = (t75159_tp, t75158_tp)
    t9927_g(t75160_ar)
end
# source int.ml:2440:1934103
const t75161_g = let
    t75162_c = ((t6377_g))(t73176_g)
    t75163_c = PCons(t75162_c, PCons(t73419_g, PCons(t71712_g, NIL)))
    t75164_ar = PCons(t74673_g, t75163_c)
    t75165_tp = t11320_g(t75164_ar)
    t75166_tp = t5809_g("!x y n. (x == y) (mod n) <=> x MOD n = y MOD n")
    t75167_ar = (t75166_tp, t75165_tp)
    t9927_g(t75167_ar)
end
# source int.ml:2444:1934253
const t75168_g = let
    t75169_tp = t11320_g(PCons(t75161_g, PCons(t45971_g, NIL)))
    t75170_tp = t5809_g("!x y n. (x MOD n == y) (mod n) <=> (x == y) (mod n)")
    t75171_ar = (t75170_tp, t75169_tp)
    t9927_g(t75171_ar)
end
# source int.ml:2448:1934370
const t75172_g = let
    t75173_tp = t11320_g(PCons(t75161_g, PCons(t45971_g, NIL)))
    t75174_tp = t5809_g("!x y n. (x == y MOD n) (mod n) <=> (x == y) (mod n)")
    t75175_ar = (t75174_tp, t75173_tp)
    t9927_g(t75175_ar)
end
# source int.ml:2452:1934487
const t75176_g = let
    t75177_tp = t11388_g(PCons(t75161_g, PCons(t46734_g, NIL)))
    t75178_tp = t5809_g("!a b m n. (a == b) (mod (m * n)) ==> (a DIV m == b DIV m) (mod n)")
    t75179_ar = (t75178_tp, t75177_tp)
    t9927_g(t75179_ar)
end
# source int.ml:2456:1934610
const t75180_g = let
    t75181_ar = t11388_g(PCons(t74610_g, PCons(t71536_g, PCons(t71523_g, NIL))))
    t75182_c = ((t6377_g))(t71720_g)
    t75183_ar = PCons(t75182_c, PCons(t71532_g, NIL))
    t75184_ar = ((t11330_g))(t75183_ar)
    t75185_ar = t5809_g("&m:int = &n <=> abs(&m :int) = abs(&n)")
    t75186_c = ((t74760_g))(t75185_ar)
    t75187_c = PCons(t75186_c, NIL)
    t75188_c = ((t6377_g))(t71712_g)
    t75189_ar = PCons(t75188_c, t75187_c)
    t75190_ar = t11388_g(t75189_ar)
    t75191_ar = t5809_g("num_of_int(abs x)")
    t75192_ar = ((t9224_g))(t75191_ar)
    t75193_ar = t5809_g("x:int")
    t75194_ar = ((t9223_g))(t75193_ar)
    t75195_ar = t9477_g(t75194_ar)
    t75196_c = t17435_g(PCons(t71720_g, PCons(t71712_g, NIL)))
    t75197_c = PCons(t75196_c, NIL)
    t75198_ar = PCons(t8567_g, t75197_c)
    t75199_ar = t11320_g(PCons(t74669_g, PCons(t72727_g, NIL)))
    t75200_ar = (((t8548_g))(t75199_ar))(t9062_g)
    t75201_ar = (((t8549_g))(t75200_ar))(t75198_ar)
    t75202_ar = (((t8548_g))(t75201_ar))(t75195_ar)
    t75203_ar = (((t8548_g))(t75202_ar))(t75192_ar)
    t75204_ar = (((t8548_g))(t75203_ar))(t75190_ar)
    t75205_ar = (((t8548_g))(t75204_ar))(t75184_ar)
    t75206_tp = (((t8548_g))(t75205_ar))(t75181_ar)
    t75207_tp = t5809_g("a divides b <=> ?x:num. b = a * x")
    t75208_ar = (t75207_tp, t75206_tp)
    t9927_g(t75208_ar)
end
# source int.ml:2466:1935078
const t75209_g = let
    t75210_ar = t5809_g("m <= m * n <=> m * 1 <= m * n")
    t75211_c = ((t74695_g))(t75210_ar)
    t75212_c = PCons(t75211_c, NIL)
    t75213_c = PCons(t43863_g, t75212_c)
    t75214_ar = PCons(t44495_g, t75213_c)
    t75215_ar = t11320_g(t75214_ar)
    t75217_ar = t5809_g("!m n. m <= m * n \\/ m * n = 0")
    t75218_ar = (((t9575_g))(t75217_ar))((t75216_a) -> begin
    @nospecialize t75216_a
    return t17435_g(PCons(t75180_g, PCons(t75216_a, NIL)))
end)
    t75219_ar = (((t8548_g))(t75218_ar))(t75215_ar)
    t75220_tp = (((t8548_g))(t75219_ar))(t74758_g)
    t75221_tp = t5809_g("!m n. m divides n ==> m <= n \\/ n = 0")
    t75222_ar = (t75221_tp, t75220_tp)
    t9927_g(t75222_ar)
end
# source int.ml:2474:1935349
const t75223_g = let
    t75224_tp = ((t40967_g))(PCons(t75209_g, PCons(t75180_g, NIL)))
    t75225_tp = t5809_g("!m n. m divides n ==> 1 <= m /\\ m <= n \\/ n = 0")
    t75226_ar = (t75225_tp, t75224_tp)
    t9927_g(t75226_ar)
end
# source int.ml:2478:1935467
const t75227_g = let
    t75228_tp = t17435_g(PCons(t75209_g, PCons(t44027_g, NIL)))
    t75229_tp = t5809_g("!m n. m divides n /\\ (n = 0 ==> m = 0) ==> m <= n")
    t75230_ar = (t75229_tp, t75228_tp)
    t9927_g(t75230_ar)
end
# source int.ml:2482:1935586
const t75231_g = let
    t75232_ar = t11388_g(PCons(t44495_g, PCons(t43863_g, NIL)))
    t75233_ar = t5809_g("~(m = m * d) <=> ~(m = 0) /\\ ~(d = 1)")
    t75234_c = ((t52845_g))(t75233_ar)
    t75235_ar = PCons(t75234_c, NIL)
    t75236_ar = t11320_g(t75235_ar)
    t75237_ar = t11388_g(PCons(t11517_g, PCons(t75180_g, PCons(t11723_g, NIL))))
    t75238_ar = t11326_g(PCons(t43833_g, NIL))
    t75239_ar = ((t8574_g))(t9225_g)
    t75240_ar = (((t8548_g))(t75239_ar))(t75238_ar)
    t75241_ar = (((t8548_g))(t75240_ar))(t75237_ar)
    t75242_ar = (((t8548_g))(t75241_ar))(t75236_ar)
    t75243_ar = (((t8548_g))(t75242_ar))(t75232_ar)
    t75244_tp = (((t8548_g))(t75243_ar))(t74756_g)
    t75245_tp = t5809_g("!m n. m divides n /\\ ~(n = 0) /\\ ~(m = n) ==> 2 * m <= n")
    t75246_ar = (t75245_tp, t75244_tp)
    t9927_g(t75246_ar)
end
# source int.ml:2489:1935921
const t75247_g = let
    t75248_tp = ((t40967_g))(PCons(t75223_g, PCons(t75180_g, NIL)))
    t75249_tp = t5809_g("!m n. m divides n /\\ n divides m <=> m = n")
    t75250_ar = (t75249_tp, t75248_tp)
    t9927_g(t75250_ar)
end
# source int.ml:2493:1936039
const t75251_g = let
    t75252_ar = t17435_g(PCons(t43898_g, PCons(t43829_g, NIL)))
    t75253_ar = t11320_g(PCons(t75180_g, NIL))
    t75254_tp = (((t8548_g))(t75253_ar))(t75252_ar)
    t75255_tp = t5809_g("!n. n divides 1 <=> n = 1")
    t75256_ar = (t75255_tp, t75254_tp)
    t9927_g(t75256_ar)
end
# source int.ml:2497:1936161
const t75257_g = let
    t75258_ar = ((t11397_g))(PCons(t46456_g, PCons(t45726_g, NIL)))
    t75259_ar = t11320_g(PCons(t75180_g, NIL))
    t75260_ar = ((t11397_g))(PCons(t45527_g, PCons(t43735_g, NIL)))
    t75261_ar = t5809_g("d = 0")
    t75262_ar = t13728_g(t75261_ar)
    t75263_ar = ((t8574_g))(t9225_g)
    t75264_ar = (((t8548_g))(t75263_ar))(t75262_ar)
    t75265_ar = (((t8548_g))(t75264_ar))(t75260_ar)
    t75266_ar = (((t8548_g))(t75265_ar))(t75259_ar)
    t75267_ar = (((t8548_g))(t75266_ar))(t9550_g)
    t75268_tp = (((t8548_g))(t75267_ar))(t75258_ar)
    t75269_tp = t5809_g("!d a b. d divides a \\/ d divides b\n           ==> (a + b) DIV d = a DIV d + b DIV d")
    t75270_ar = (t75269_tp, t75268_tp)
    t9927_g(t75270_ar)
end
# source int.ml:2505:1936448
const t75271_g = let
    t75272_ar = t17435_g(PCons(t43833_g, NIL))
    t75273_ar = t11320_g(PCons(t75180_g, PCons(t46221_g, NIL)))
    t75274_tp = (((t8548_g))(t75273_ar))(t75272_ar)
    t75275_tp = t5809_g("!m n. m divides n <=> n MOD m = 0")
    t75276_ar = (t75275_tp, t75274_tp)
    t9927_g(t75276_ar)
end
# source int.ml:2509:1936573
const t75277_g = let
    t75278_c = ((t6377_g))(t74669_g)
    t75279_c = PCons(t75278_c, NIL)
    t75280_c = PCons(t73265_g, t75279_c)
    t75281_c = ((t6377_g))(t73418_g)
    t75282_c = PCons(t75281_c, t75280_c)
    t75283_c = ((t6377_g))(t71720_g)
    t75284_c = PCons(t75283_c, t75282_c)
    t75285_c = ((t6377_g))(t71712_g)
    t75286_ar = PCons(t75285_c, t75284_c)
    t75287_tp = t11320_g(t75286_ar)
    t75288_tp = t5809_g("!m n. m divides n <=> ((n DIV m) * m = n)")
    t75289_ar = (t75288_tp, t75287_tp)
    t9927_g(t75289_ar)
end
# source int.ml:2514:1936777
const t75290_g = let
    t75291_c = ((t6377_g))(t73418_g)
    t75292_c = PCons(t75291_c, PCons(t74669_g, PCons(t73964_g, NIL)))
    t75293_c = ((t6377_g))(t71712_g)
    t75294_ar = PCons(t75293_c, t75292_c)
    t75295_tp = t11320_g(t75294_ar)
    t75296_tp = t5809_g("!m n. ~(n = 0) /\\ m divides n ==> n DIV (n DIV m) = m")
    t75297_ar = (t75296_tp, t75295_tp)
    t9927_g(t75297_ar)
end
# source int.ml:2519:1936961
const t75298_g = let
    t75299_c = ((t6377_g))(t71720_g)
    t75300_c = PCons(t75299_c, PCons(t73973_g, NIL))
    t75301_c = PCons(t74669_g, t75300_c)
    t75302_c = ((t6377_g))(t73418_g)
    t75303_c = PCons(t75302_c, t75301_c)
    t75304_c = ((t6377_g))(t71712_g)
    t75305_ar = PCons(t75304_c, t75303_c)
    t75306_tp = t11320_g(t75305_ar)
    t75307_tp = t5809_g("!n d e. d divides n /\\ (n = 0 ==> e = 0)\n           ==> (n DIV d divides e <=> n divides d * e)")
    t75308_ar = (t75307_tp, t75306_tp)
    t9927_g(t75308_ar)
end
# source int.ml:2525:1937226
const t75309_g = let
    t75310_c = ((t6377_g))(t73418_g)
    t75311_c = PCons(t75310_c, PCons(t73960_g, NIL))
    t75312_ar = PCons(t74669_g, t75311_c)
    t75313_tp = t11320_g(t75312_ar)
    t75314_tp = t5809_g("!n d. d divides n ==> n DIV d divides n")
    t75315_ar = (t75314_tp, t75313_tp)
    t9927_g(t75315_ar)
end
# source int.ml:2529:1937374
const t75316_g = let
    t75317_c = ((t6377_g))(t71720_g)
    t75318_c = PCons(t75317_c, PCons(t73989_g, NIL))
    t75319_c = PCons(t74669_g, t75318_c)
    t75320_c = ((t6377_g))(t73418_g)
    t75321_c = PCons(t75320_c, t75319_c)
    t75322_c = ((t6377_g))(t71712_g)
    t75323_ar = PCons(t75322_c, t75321_c)
    t75324_tp = t11320_g(t75323_ar)
    t75325_tp = t5809_g("!n d e. d divides n ==> (e divides (n DIV d) <=> (d * e) divides n)")
    t75326_ar = (t75325_tp, t75324_tp)
    t9927_g(t75326_ar)
end
# source int.ml:2534:1937611
const t75327_g = let
    t75328_ar = t11320_g(PCons(t74004_g, NIL))
    t75329_c = ((t6377_g))(t71720_g)
    t75330_c = PCons(t75329_c, NIL)
    t75331_c = ((t6377_g))(t73418_g)
    t75332_c = PCons(t75331_c, t75330_c)
    t75333_ar = PCons(t74669_g, t75332_c)
    t75334_ar = t11320_g(t75333_ar)
    t75335_tp = (((t8548_g))(t75334_ar))(t75328_ar)
    t75336_tp = t5809_g("!n d e:num. d divides n /\\ e divides n DIV d <=> d * e divides n")
    t75337_ar = (t75336_tp, t75335_tp)
    t9927_g(t75337_ar)
end
# source int.ml:2539:1937836
const t75338_g = let
    t75339_tp = t17435_g(PCons(t75327_g, NIL))
    t75340_tp = t5809_g("!n d e. d * e divides n ==> e divides n DIV d")
    t75341_ar = (t75340_tp, t75339_tp)
    t9927_g(t75341_ar)
end
# source int.ml:2543:1937963
const t75342_g = let
    t75343_c = ((t6377_g))(t43854_g)
    t75344_c = PCons(t75343_c, PCons(t45726_g, NIL))
    t75345_c = PCons(t45706_g, t75344_c)
    t75346_ar = PCons(t43829_g, t75345_c)
    t75347_ar = ((t11397_g))(t75346_ar)
    t75348_ar = t5809_g("p = 0")
    t75349_ar = t13728_g(t75348_ar)
    t75350_ar = ((t8574_g))(t9225_g)
    t75351_c = t11388_g(PCons(t75180_g, PCons(t11723_g, NIL)))
    t75352_c = PCons(t75351_c, NIL)
    t75353_c = t17435_g(PCons(t43833_g, NIL))
    t75354_ar = PCons(t75353_c, t75352_c)
    t75355_ar = t5809_g("(a ==> b) /\\ a ==> a /\\ b")
    t75356_ar = ((t14044_g))(t75355_ar)
    t75357_ar = t9360_g(t75356_ar)
    t75358_ar = (((t8548_g))(t75357_ar))(t9267_g)
    t75359_ar = (((t8549_g))(t75358_ar))(t75354_ar)
    t75360_ar = (((t8548_g))(t75359_ar))(t75350_ar)
    t75361_ar = (((t8548_g))(t75360_ar))(t75349_ar)
    t75362_tp = (((t8548_g))(t75361_ar))(t75347_ar)
    t75363_tp = t5809_g("(!m n p. p divides m ==> (m * n) DIV p = m DIV p * n) /\\\n   (!m n p. p divides n ==> (m * n) DIV p = m * n DIV p)")
    t75364_ar = (t75363_tp, t75362_tp)
    t9927_g(t75364_ar)
end
# source int.ml:2551:1938358
const t75365_g = let
    t75366_c = ((t6377_g))(t75247_g)
    t75367_ar = PCons(t75366_c, NIL)
    l75368_conva = t11246_g(t5964_g, t75367_ar)
    t75369_cell = MLRef(nothing)
    t75369_cell[] = (t75370_a) -> begin
    @nospecialize t75370_a
        t75371_bl = ((t2144_g))(t75370_a)
        t75372_br = true
        if !(t75371_bl)
            t75372_br = ((t2147_g))(t75370_a)
        end
        t75373_ifr = nothing
        if (t75372_br)
            t75373_ifr = t6052_g(t75369_cell[], t75370_a)
        else
            t75374_bl = ((t2139_g))(t75370_a)
            t75375_br = true
            if !(t75374_bl)
                t75375_br = ((t2150_g))(t75370_a)
            end
            t75376_ifr = nothing
            if (t75375_br)
                t75376_ifr = t6067_g(t75369_cell[], t75370_a)
            else
                t75377_ifr = nothing
                if (((t2142_g))(t75370_a))
                    t75377_ifr = t5977_g(t75369_cell[], t75370_a)
                else
                    t75377_ifr = ((l75368_conva))(t75370_a)
                end
                t75376_ifr = t75377_ifr
            end
            t75373_ifr = t75376_ifr
        end
    return t75373_ifr
end
    t75378_ar = t17435_g(NIL)
    t75379_ar = t11320_g(PCons(t13812_g, PCons(t71809_g, NIL)))
    t75380_ar = t5809_g("(a <=> b) <=> (~a <=> ~b)")
    t75381_c = ((t14044_g))(t75380_ar)
    t75382_ar = PCons(t75381_c, NIL)
    t75383_ar = t11311_g(t5977_g, t75382_ar)
    t75384_ar = (((t8548_g))(t75383_ar))(t75379_ar)
    t75385_tp = (((t8548_g))(t75384_ar))(t75378_ar)
    t75386_tp = t5809_g("((!n. P(&n)) <=> (!i:int. &0 <= i ==> P i)) /\\\n     ((?n. P(&n)) <=> (?i:int. &0 <= i /\\ P i))")
    t75387_ar = (t75386_tp, t75385_tp)
    l75388_pth_relativize = t9927_g(t75387_ar)
    t75389_c = (((t339_g))(t6377_g))(PCons(t71712_g, PCons(t71715_g, PCons(t71716_g, PCons(t71713_g, PCons(t71714_g, PCons(t71724_g, PCons(t71710_g, PCons(t71720_g, PCons(t71721_g, NIL))))))))))
    t75390_c = PCons(t75154_g, t75389_c)
    t75391_c = PCons(t75147_g, t75390_c)
    t75392_c = PCons(t74677_g, t75391_c)
    t75393_c = PCons(t74673_g, t75392_c)
    t75394_ar = PCons(t74669_g, t75393_c)
    l75395_relation_conv = t11246_g(t6265_g, t75394_ar)
    l75396_quantifier_conv = t11246_g(t6262_g, PCons(l75388_pth_relativize, NIL))
    t75397_ar = ((t8574_g))(t9225_g)
    t75398_ar = t11320_g(PCons(t11717_g, NIL))
    t75399_ar = (((t5919_g))(l75395_relation_conv))(l75396_quantifier_conv)
    t75400_ar = ((t8871_g))(t75399_ar)
    t75405_ar = ((t296_g))((t75401_a) -> begin
    @nospecialize t75401_a
        l75402_w = getfield((t75401_a), 2)
        t75403_ar = frees(l75402_w)
    return t8592_g((t75404_a) -> begin
    @nospecialize t75404_a
    return ((t9106_g))((t75404_a, t75404_a))
end, t75403_ar)
end)
    t75406_ar = ((t8871_g))(t75369_cell[])
    t75407_ar = (((t8551_g))(t9267_g))(t9225_g)
    t75408_ar = (((t8551_g))(t75407_ar))(t9062_g)
    t75409_ar = ((t8574_g))(t75408_ar)
    t75410_ar = (((t8548_g))(t75409_ar))(t75406_ar)
    t75411_ar = (((t8548_g))(t75410_ar))(t75405_ar)
    t75412_ar = (((t8548_g))(t75411_ar))(t75400_ar)
    t75413_ar = (((t8548_g))(t75412_ar))(t75398_ar)
    t75414_ar = (((t8548_g))(t75413_ar))(t75397_ar)
    (((t8548_g))(t75414_ar))(t74556_g)
end
# source int.ml:2575:1939584
function t75415_g(t75416_a)
    @nospecialize t75416_a
    return t9927_g((t75416_a, t75365_g))
end
# source int.ml:2577:1939629
const t75417_g = let
    t75418_ar = t5809_g("(a:num == b) (mod n) /\\ coprime(a,n) ==> coprime(b,n)")
    t75419_c = t75415_g(t75418_ar)
    t75420_c = PCons(t75419_c, NIL)
    t75421_ar = t5809_g("(x:num == x) (mod n)")
    t75422_c = t75415_g(t75421_ar)
    t75423_c = PCons(t75422_c, t75420_c)
    t75424_ar = PCons(t75168_g, t75423_c)
    t75425_tp = t17435_g(t75424_ar)
    t75426_tp = t5809_g("!a n. coprime(a MOD n,n) <=> coprime(a,n)")
    t75427_ar = (t75426_tp, t75425_tp)
    t9927_g(t75427_ar)
end
# source int.ml:2582:1939836
const t75428_g = let
    t75429_ar = t11320_g(PCons(t75417_g, NIL))
    t75430_ar = t5809_g("coprime(a:num,b) <=> coprime(b,a)")
    t75431_c = t75415_g(t75430_ar)
    t75432_ar = PCons(t75431_c, NIL)
    t75433_ar = t11326_g(t75432_ar)
    t75434_tp = (((t8548_g))(t75433_ar))(t75429_ar)
    t75435_tp = t5809_g("!a n. coprime(n,a MOD n) <=> coprime(n,a)")
    t75436_ar = (t75435_tp, t75434_tp)
    t9927_g(t75436_ar)
end
# source int.ml:2587:1940013
const t75437_g = let
    t75438_ar = ((t8871_g))(t74602_g)
    t75439_ar = t11320_g(PCons(t71867_g, NIL))
    t75440_ar = t5809_g("(x + a:int == x) (mod n) <=> n divides a")
    t75441_c = t74602_g(t75440_ar)
    t75442_ar = PCons(t75441_c, NIL)
    t75443_ar = t11320_g(t75442_ar)
    t75444_ar = t9477_g(t8981_g)
    t75445_ar = (((t8548_g))(t75444_ar))(t75443_ar)
    t75446_ar = (((t8548_g))(t75445_ar))(t75439_ar)
    t75447_ar = (((t8548_g))(t75446_ar))(t14101_g)
    t75448_c = (((t8548_g))(t75447_ar))(t75438_ar)
    t75449_c = PCons(t75448_c, NIL)
    t75450_ar = t9360_g(t71593_g)
    t75451_ar = t11320_g(PCons(t71532_g, NIL))
    t75452_ar = t5809_g("abs(x) * &1:int <= y ==> &0 <= x + y")
    t75453_ar = ((t74760_g))(t75452_ar)
    t75454_ar = t9360_g(t75453_ar)
    t75455_ar = ((t11330_g))(NIL)
    t75456_ar = t5809_g("y:int = &0")
    t75457_ar = t13728_g(t75456_ar)
    t75458_ar = ((t8710_g))(t9046_g)
    t75459_ar = (((t8548_g))(t75458_ar))(t75457_ar)
    t75460_ar = (((t8548_g))(t75459_ar))(t75455_ar)
    t75461_ar = (((t8549_g))(t75460_ar))(PCons(t74758_g, PCons(t8567_g, NIL)))
    t75462_ar = (((t8548_g))(t75461_ar))(t75454_ar)
    t75463_ar = (((t8548_g))(t75462_ar))(t75451_ar)
    t75464_ar = (((t8548_g))(t75463_ar))(t75450_ar)
    t75465_c = (((t8548_g))(t75464_ar))(t74960_g)
    t75466_ar = PCons(t75465_c, t75449_c)
    t75467_ar = (((t301_g))(t5817_g))(rand)
    t75468_ar = (((t8158_g))(t75467_ar))(t74610_g)
    t75469_ar = (((t301_g))(t9046_g))(t75468_ar)
    t75470_ar = (((t301_g))(t75469_ar))(t5817_g)
    t75471_ar = (((t301_g))(t75470_ar))(rator)
    t75472_ar = (((t301_g))(t75471_ar))(ml_snd)
    t75473_ar = ((t296_g))(t75472_ar)
    t75474_ar = t5809_g("num_of_int(x + abs(x * y))")
    t75475_ar = ((t9224_g))(t75474_ar)
    t75476_ar = ((t8574_g))(t9550_g)
    t75477_ar = (((t8548_g))(t75476_ar))(t75475_ar)
    t75478_ar = (((t8548_g))(t75477_ar))(t75473_ar)
    t75479_ar = (((t8548_g))(t75478_ar))(t9693_g)
    t75480_tp = (((t8549_g))(t75479_ar))(t75466_ar)
    t75481_tp = t5809_g("!x y:int.\n        (y = &0 ==> &0 <= x)\n        ==> ?n. (&n == x) (mod y)")
    t75482_ar = (t75481_tp, t75480_tp)
    t9927_g(t75482_ar)
end
# source int.ml:2605:1940765
const t75483_g = let
    t75484_tp = t5809_g("!a b. (gcd(a,b) divides a /\\ gcd(a,b) divides b) /\\\n         (!e. e divides a /\\ e divides b ==> e divides gcd(a,b))")
    t75485_ar = (t75484_tp, t75365_g)
    t9927_g(t75485_ar)
end
# source int.ml:2610:1940920
const t75486_g = let
    t75487_ar = t11320_g(PCons(t75483_g, NIL))
    t75488_ar = t5809_g("gcd(a,b)")
    t75489_ar = ((t6794_g))(t75488_ar)
    t75490_ar = (((t301_g))(t9046_g))(t75489_ar)
    t75491_ar = t9477_g(t75490_ar)
    t75492_c = ((t8871_g))(t75415_g)
    t75493_ar = PCons(t75492_c, PCons(t8567_g, NIL))
    t75494_ar = (((t8549_g))(t9062_g))(t75493_ar)
    t75495_ar = (((t8548_g))(t75494_ar))(t75491_ar)
    t75496_ar = (((t8548_g))(t75495_ar))(t75487_ar)
    t75497_tp = (((t8548_g))(t75496_ar))(t75365_g)
    t75498_tp = t5809_g("coprime(a,b) <=> !d. d divides a /\\ d divides b ==> d = 1")
    t75499_ar = (t75498_tp, t75497_tp)
    t9927_g(t75499_ar)
end
# source int.ml:2620:1941379
const t75500_g = let
    t75501_ar = t5809_g("prime(p) <=> ~(p = 1) /\\ !x. x divides p ==> x = 1 \\/ x = p")
    ((t41122_g))(t75501_ar)
end
# source int.ml:2623:1941473
const t75502_g = let
    t75503_ar = ((t11330_g))(PCons(t75251_g, NIL))
    t75504_ar = t5809_g("p = 1")
    t75505_ar = t13728_g(t75504_ar)
    t75506_ar = t11320_g(PCons(t75500_g, NIL))
    t75507_ar = (((t8548_g))(t9225_g))(t75506_ar)
    t75508_ar = (((t8548_g))(t75507_ar))(t75505_ar)
    t75509_tp = (((t8548_g))(t75508_ar))(t75503_ar)
    t75510_tp = t5809_g("!p. p = 1 \\/ prime p <=> !n. n divides p ==> n = 1 \\/ n = p")
    t75511_ar = (t75510_tp, t75509_tp)
    t9927_g(t75511_ar)
end
# source int.ml:2628:1941664
const t75512_g = let
    t75513_ar = ((t8871_g))(t75415_g)
    t75514_ar = ((t8710_g))(t9046_g)
    t75515_ar = t9360_g(t11737_g)
    t75516_ar = t5809_g("n:num")
    t75517_ar = ((t6794_g))(t75516_ar)
    t75518_ar = (((t301_g))(t9046_g))(t75517_ar)
    t75519_ar = t9571_g(t75518_ar)
    t75520_ar = t11326_g(PCons(t11511_g, NIL))
    t75521_ar = t5809_g("n:num")
    t75522_ar = ((t9222_g))(t75521_ar)
    t75523_ar = t11320_g(PCons(t75502_g, NIL))
    t75524_ar = (((t8548_g))(t75523_ar))(t75522_ar)
    t75525_ar = (((t8548_g))(t75524_ar))(t9020_g)
    t75526_ar = (((t8548_g))(t75525_ar))(t75520_ar)
    t75527_ar = (((t8548_g))(t75526_ar))(t75519_ar)
    t75528_ar = (((t8548_g))(t75527_ar))(t75515_ar)
    t75529_ar = (((t8548_g))(t75528_ar))(t9267_g)
    t75530_ar = (((t8548_g))(t75529_ar))(t75514_ar)
    t75531_c = (((t8548_g))(t75530_ar))(t75513_ar)
    t75532_c = PCons(t75531_c, NIL)
    t75533_c = ((t17434_g))(PCons(t75500_g, PCons(t75486_g, NIL)))
    t75534_c = PCons(t75533_c, t75532_c)
    t75535_ar = ((t8871_g))(t75415_g)
    t75536_ar = ((t11330_g))(NIL)
    t75537_ar = (((t8548_g))(t75536_ar))(t9225_g)
    t75538_ar = (((t8548_g))(t75537_ar))(t9281_g)
    t75539_c = (((t8548_g))(t75538_ar))(t75535_ar)
    t75540_ar = PCons(t75539_c, t75534_c)
    t75541_ar = (((t8548_g))(t9225_g))(t9062_g)
    t75542_ar = (((t8548_g))(t75541_ar))(t9550_g)
    t75543_tp = (((t8549_g))(t75542_ar))(t75540_ar)
    t75544_tp = t5809_g("!p. p = 1 \\/ prime p <=> !n. p divides n \\/ coprime(p,n)")
    t75545_ar = (t75544_tp, t75543_tp)
    t9927_g(t75545_ar)
end
# source int.ml:2638:1942172
const t75546_g = let
    t75547_ar = ((t8871_g))(t75415_g)
    t75548_ar = t11320_g(PCons(t13768_g, NIL))
    t75549_ar = ((t8710_g))(t9046_g)
    t75550_ar = t5809_g("~(p /\\ q) ==> q \\/ p ==> (p <=> ~q)")
    t75551_ar = ((t14044_g))(t75550_ar)
    t75552_ar = t9360_g(t75551_ar)
    t75553_ar = t5809_g("p \\/ ~p")
    t75554_c = ((t14044_g))(t75553_ar)
    t75555_ar = PCons(t75554_c, NIL)
    t75556_ar = t11388_g(t75555_ar)
    t75557_ar = t9360_g(t11743_g)
    t75558_ar = t9477_g(t8981_g)
    t75559_ar = ((t11330_g))(NIL)
    t75560_ar = t5809_g("p:num")
    t75561_ar = (((t6794_g))(t75560_ar))(t75512_g)
    t75562_ar = ((t9046_g))(t75561_ar)
    t75563_ar = (((t8548_g))(t75562_ar))(t75559_ar)
    t75564_ar = (((t8548_g))(t75563_ar))(t75558_ar)
    t75565_ar = (((t8548_g))(t75564_ar))(t9062_g)
    t75566_ar = (((t8548_g))(t75565_ar))(t75557_ar)
    t75567_ar = (((t8548_g))(t75566_ar))(t75556_ar)
    t75568_ar = (((t8548_g))(t75567_ar))(t9225_g)
    t75569_ar = (((t8548_g))(t75568_ar))(t75552_ar)
    t75570_ar = (((t8548_g))(t75569_ar))(t75549_ar)
    t75571_ar = (((t8548_g))(t75570_ar))(t75548_ar)
    t75572_c = (((t8548_g))(t75571_ar))(t75547_ar)
    t75573_c = PCons(t75572_c, NIL)
    t75574_ar = ((t8871_g))(t75415_g)
    t75575_ar = t5809_g("p /\\ q ==> (p <=> ~q) ==> F")
    t75576_ar = ((t14044_g))(t75575_ar)
    t75577_ar = t9360_g(t75576_ar)
    t75578_ar = t5809_g("1")
    t75579_ar = ((t6794_g))(t75578_ar)
    t75580_ar = (((t301_g))(t9046_g))(t75579_ar)
    t75581_ar = t9477_g(t75580_ar)
    t75582_ar = ((t11330_g))(PCons(t75500_g, NIL))
    t75583_ar = (((t8548_g))(t75582_ar))(t75581_ar)
    t75584_ar = (((t8548_g))(t75583_ar))(t75577_ar)
    t75585_c = (((t8548_g))(t75584_ar))(t75574_ar)
    t75586_ar = PCons(t75585_c, t75573_c)
    t75587_ar = ((t11330_g))(NIL)
    t75588_ar = t5809_g("p = 1")
    t75589_ar = t13728_g(t75588_ar)
    t75590_ar = t5809_g("p:num")
    t75591_ar = ((t9222_g))(t75590_ar)
    t75592_ar = (((t8548_g))(t75591_ar))(t75589_ar)
    t75593_ar = (((t8548_g))(t75592_ar))(t75587_ar)
    t75594_tp = (((t8549_g))(t75593_ar))(t75586_ar)
    t75595_tp = t5809_g("!p. prime p <=> !n. coprime(p,n) <=> ~(p divides n)")
    t75596_ar = (t75595_tp, t75594_tp)
    t9927_g(t75596_ar)
end
# source int.ml:2650:1942853
const t75597_g = let
    t75598_ar = t5809_g("!d a b:num. d divides (a * b) /\\ coprime(d,a) ==> d divides b")
    t75599_c = t75415_g(t75598_ar)
    t75600_c = PCons(t75599_c, NIL)
    t75601_c = PCons(t75486_g, t75600_c)
    t75602_ar = PCons(t75500_g, t75601_c)
    t75603_ar = ((t17434_g))(t75602_ar)
    t75604_c = ((t8871_g))(t75415_g)
    t75605_c = PCons(t75604_c, NIL)
    t75606_ar = PCons(t8567_g, t75605_c)
    t75607_ar = t5809_g("0 divides n <=> n = 0")
    t75608_c = t75415_g(t75607_ar)
    t75609_ar = PCons(t75608_c, PCons(t43863_g, NIL))
    t75610_ar = ((t11330_g))(t75609_ar)
    t75611_ar = t5809_g("1 divides n")
    t75612_c = t75415_g(t75611_ar)
    t75613_ar = PCons(t75612_c, NIL)
    t75614_ar = ((t11330_g))(t75613_ar)
    t75615_ar = ((t8574_g))(t9550_g)
    t75616_ar = (((t8548_g))(t75615_ar))(t75614_ar)
    t75617_ar = (((t8548_g))(t75616_ar))(t75610_ar)
    t75618_ar = (((t8548_g))(t75617_ar))(t9062_g)
    t75619_ar = (((t8549_g))(t75618_ar))(t75606_ar)
    t75620_tp = (((t8548_g))(t75619_ar))(t75603_ar)
    t75621_tp = t5809_g("!p a b.\n        p = 0 \\/ p = 1 \\/ prime p\n        ==> (p divides (a * b) <=> p divides a \\/ p divides b)")
    t75622_ar = (t75621_tp, t75620_tp)
    t9927_g(t75622_ar)
end
# source int.ml:2660:1943312
const t75623_g = let
    t75624_ar = t5809_g("n <= 1 <=> n = 0 \\/ n = 1")
    t75625_c = ((t74695_g))(t75624_ar)
    t75626_c = PCons(t75625_c, NIL)
    t75627_ar = PCons(t43829_g, t75626_c)
    t75628_ar = ((t11397_g))(t75627_ar)
    t75629_ar = t11320_g(PCons(t44495_g, PCons(t44515_g, NIL)))
    t75630_ar = t5809_g("a * b <= b <=> a * b <= 1 * b")
    t75631_c = ((t74695_g))(t75630_ar)
    t75632_c = PCons(t75631_c, NIL)
    t75633_ar = t5809_g("a * b <= a <=> a * b <= a * 1")
    t75634_c = ((t74695_g))(t75633_ar)
    t75635_ar = PCons(t75634_c, t75632_c)
    t75636_ar = t11326_g(t75635_ar)
    t75637_ar = t8160_g(t75223_g)
    t75638_ar = (((t301_g))(t9046_g))(t75637_ar)
    t75639_ar = t9571_g(t75638_ar)
    t75640_ar = t5809_g("(n:num) divides n")
    t75641_c = t75415_g(t75640_ar)
    t75642_ar = PCons(t75641_c, NIL)
    t75643_ar = t11320_g(t75642_ar)
    t75644_ar = t11270_g(PCons(t43863_g, PCons(t43898_g, PCons(t13762_g, NIL))))
    t75645_ar = ((t8749_g))(t75644_ar)
    t75646_ar = (((t301_g))(t8984_g))(t5870_g)
    t75647_ar = t9571_g(t75646_ar)
    t75648_c = t5809_g("b:num")
    t75649_c = PCons(t75648_c, NIL)
    t75650_c = t5809_g("a:num")
    t75651_ar = PCons(t75650_c, t75649_c)
    t75652_ar = ((t6823_g))(t75651_ar)
    t75653_ar = (((t301_g))(t9046_g))(t75652_ar)
    t75654_ar = t9571_g(t75653_ar)
    t75655_ar = (((t301_g))(t8694_g))(t5870_g)
    t75656_ar = t9477_g(t75655_ar)
    t75657_c = t5809_g("b:num")
    t75658_c = PCons(t75657_c, NIL)
    t75659_c = t5809_g("a:num")
    t75660_ar = PCons(t75659_c, t75658_c)
    t75661_ar = t8592_g(t9222_g, t75660_ar)
    t75662_ar = ((t11330_g))(PCons(t75500_g, PCons(t75180_g, PCons(t11723_g, NIL))))
    t75663_ar = ((t8574_g))(t9550_g)
    t75664_ar = t5809_g("p \\/ q <=> ~p ==> q")
    t75665_c = ((t14044_g))(t75664_ar)
    t75666_ar = PCons(t75665_c, NIL)
    t75667_ar = t11320_g(t75666_ar)
    t75668_ar = t11388_g(PCons(t75597_g, NIL))
    t75669_ar = (((t8548_g))(t9225_g))(t9062_g)
    t75670_ar = (((t8548_g))(t75669_ar))(t75668_ar)
    t75671_ar = (((t8548_g))(t75670_ar))(t9020_g)
    t75672_ar = (((t8548_g))(t75671_ar))(t75667_ar)
    t75673_ar = (((t8548_g))(t75672_ar))(t75663_ar)
    t75674_ar = (((t8548_g))(t75673_ar))(t75662_ar)
    t75675_ar = (((t8548_g))(t75674_ar))(t75661_ar)
    t75676_ar = (((t8548_g))(t75675_ar))(t75656_ar)
    t75677_ar = (((t8548_g))(t75676_ar))(t75654_ar)
    t75678_ar = (((t8548_g))(t75677_ar))(t75647_ar)
    t75679_ar = (((t8548_g))(t75678_ar))(t75645_ar)
    t75680_ar = (((t8548_g))(t75679_ar))(t75643_ar)
    t75681_ar = (((t8548_g))(t75680_ar))(t9550_g)
    t75682_ar = (((t8548_g))(t75681_ar))(t75639_ar)
    t75683_ar = (((t8548_g))(t75682_ar))(t75636_ar)
    t75684_ar = (((t8548_g))(t75683_ar))(t75629_ar)
    t75685_tp = (((t8548_g))(t75684_ar))(t75628_ar)
    t75686_tp = t5809_g("!p. p = 0 \\/ p = 1 \\/ prime p <=>\n       !a b. p divides (a * b) ==> p divides a \\/ p divides b")
    t75687_ar = (t75686_tp, t75685_tp)
    t9927_g(t75687_ar)
end
# source int.ml:2682:1944530
const t75688_evalres = let
    t75689_ar = t5802_g("A->int->A")
    t75690_d = t4066_g("zpow", t75689_ar)
    nothing
end
# source int.ml:2683:1944570
const t75691_evalres = let
    t75692_d = ((t2905_g))(("zpow", (24, "left")))
    nothing
end
# source int.ml:2684:1944607
const t75693_evalres = let
    t75694_tp = t5809_g("real_zpow:real->int->real")
    t75695_ar = ("zpow", t75694_tp)
    t75696_d = t4108_g(t75695_ar)
    nothing
end
# source int.ml:2686:1944666
const t75697_g = let
    t75698_ar = t5809_g("(z:real) zpow (i:int) = if &0 <= i then z pow (num_of_int i)\n                          else inv(z pow (num_of_int(--i)))")
    ((t41122_g))(t75698_ar)
end
# source int.ml:2690:1944824
const t75699_g = let
    t75700_tp = t11320_g(PCons(t75697_g, PCons(t71725_g, PCons(t74606_g, NIL))))
    t75701_tp = t5809_g("!x n. x pow n = x zpow (&n)")
    t75702_ar = (t75701_tp, t75700_tp)
    t9927_g(t75702_ar)
end
# source int.ml:2694:1944940
const t75703_g = let
    t75704_tp = t11320_g(PCons(t75697_g, PCons(t71725_g, PCons(t74606_g, NIL))))
    t75705_tp = t5809_g("!x n. x zpow (&n) = x pow n")
    t75706_ar = (t75705_tp, t75704_tp)
    t9927_g(t75706_ar)
end
# source int.ml:2698:1945056
const t75707_g = let
    t75708_tp = t11320_g(PCons(t75703_g, PCons(t63126_g, NIL)))
    t75709_tp = t5809_g("!x:real. x zpow (&0) = &1")
    t75710_ar = (t75709_tp, t75708_tp)
    t9927_g(t75710_ar)
end
# source int.ml:2702:1945154
const t75711_g = let
    t75712_tp = t11320_g(PCons(t75703_g, PCons(t66504_g, NIL)))
    t75713_tp = t5809_g("!x:real. x zpow (&1) = x")
    t75714_ar = (t75713_tp, t75712_tp)
    t9927_g(t75714_ar)
end
# source int.ml:2706:1945253
const t75715_g = let
    t75716_tp = t11320_g(PCons(t75703_g, PCons(t64478_g, NIL)))
    t75717_tp = t5809_g("!x:real. x zpow (&2) = x * x")
    t75718_ar = (t75717_tp, t75716_tp)
    t9927_g(t75718_ar)
end
# source int.ml:2710:1945356
const t75719_g = let
    t75720_tp = t11320_g(PCons(t75697_g, PCons(t66513_g, PCons(t66048_g, PCons(t13999_g, NIL)))))
    t75721_tp = t5809_g("!n. &1 zpow n = &1")
    t75722_ar = (t75721_tp, t75720_tp)
    t9927_g(t75722_ar)
end
# source int.ml:2714:1945470
const t75723_g = let
    t75724_ar = t17435_g(PCons(t65953_g, NIL))
    t75725_ar = t5809_g("~(n:int = &0) ==> (&0 <= --n <=> ~(&0 <= n))")
    t75726_c = ((t74760_g))(t75725_ar)
    t75727_c = PCons(t75726_c, NIL)
    t75728_c = PCons(t71704_g, t75727_c)
    t75729_c = PCons(t14035_g, t75728_c)
    t75730_ar = PCons(t75697_g, t75729_c)
    t75731_ar = ((t11397_g))(t75730_ar)
    t75732_ar = ((t11330_g))(PCons(t71693_g, PCons(t75707_g, PCons(t66048_g, NIL))))
    t75733_ar = t5809_g("n:int = &0")
    t75734_ar = t13728_g(t75733_ar)
    t75735_ar = ((t8574_g))(t9225_g)
    t75736_ar = (((t8548_g))(t75735_ar))(t75734_ar)
    t75737_ar = (((t8548_g))(t75736_ar))(t75732_ar)
    t75738_ar = (((t8548_g))(t75737_ar))(t75731_ar)
    t75739_tp = (((t8548_g))(t75738_ar))(t75724_ar)
    t75740_tp = t5809_g("!x n. x zpow (--n) = inv(x zpow n)")
    t75741_ar = (t75740_tp, t75739_tp)
    t9927_g(t75741_ar)
end
# source int.ml:2722:1945795
const t75742_g = let
    t75743_tp = t11320_g(PCons(t75723_g, PCons(t75711_g, NIL)))
    t75744_tp = t5809_g("!x. x zpow --(&1) = inv x")
    t75745_ar = (t75744_tp, t75743_tp)
    t9927_g(t75745_ar)
end
# source int.ml:2726:1945901
const t75746_g = let
    t75747_ar = t17435_g(PCons(t63054_g, PCons(t66048_g, NIL)))
    t75748_ar = t11320_g(PCons(t67006_g, PCons(t71696_g, PCons(t71712_g, NIL))))
    t75749_ar = t11320_g(PCons(t71365_g, PCons(t75723_g, PCons(t75703_g, NIL))))
    t75750_ar = (((t8548_g))(t75749_ar))(t75748_ar)
    t75751_tp = (((t8548_g))(t75750_ar))(t75747_ar)
    t75752_tp = t5809_g("!n. &0 zpow n = if n = &0 then &1 else &0")
    t75753_ar = (t75752_tp, t75751_tp)
    t9927_g(t75753_ar)
end
# source int.ml:2732:1946145
const t75754_g = let
    t75755_tp = t11320_g(PCons(t75723_g, PCons(t75703_g, NIL)))
    t75756_tp = t5809_g("(!(x:real) n. x zpow (&n) = x pow n) /\\\n   (!(x:real) n. x zpow (-- &n) = inv(x pow n))")
    t75757_ar = (t75756_tp, t75755_tp)
    t9927_g(t75757_ar)
end
# source int.ml:2737:1946312
const t75758_g = let
    t75759_ar = t11320_g(PCons(t66180_g, PCons(t65953_g, NIL)))
    t75760_ar = t11320_g(PCons(t71365_g, PCons(t75754_g, NIL)))
    t75761_tp = (((t8548_g))(t75760_ar))(t75759_ar)
    t75762_tp = t5809_g("!(x:real) n. inv(x zpow n) = inv(x) zpow n")
    t75763_ar = (t75762_tp, t75761_tp)
    t9927_g(t75763_ar)
end
# source int.ml:2742:1946484
const t75764_g = let
    t75765_tp = t11320_g(PCons(t75758_g, NIL))
    t75766_tp = t5809_g("!(x:real) n. inv x zpow n = inv(x zpow n)")
    t75767_ar = (t75766_tp, t75765_tp)
    t9927_g(t75767_ar)
end
# source int.ml:2746:1946590
const t75768_g = let
    t75769_ar = t11320_g(PCons(t66882_g, NIL))
    t75770_ar = t11320_g(PCons(t75754_g, PCons(t66180_g, PCons(t71720_g, PCons(t65953_g, NIL)))))
    t75771_ar = t11320_g(PCons(t71365_g, PCons(t71685_g, PCons(t71690_g, PCons(t71704_g, NIL)))))
    t75772_ar = (((t8548_g))(t75771_ar))(t75770_ar)
    t75773_tp = (((t8548_g))(t75772_ar))(t75769_ar)
    t75774_tp = t5809_g("!(x:real) m n. (x zpow m) zpow n = x zpow (m * n)")
    t75775_ar = (t75774_tp, t75773_tp)
    t9927_g(t75775_ar)
end
# source int.ml:2752:1946860
const t75776_g = let
    t75777_tp = t11320_g(PCons(t71365_g, PCons(t75754_g, PCons(t66167_g, PCons(t66136_g, NIL)))))
    t75778_tp = t5809_g("!(x:real) (y:real) n. (x * y) zpow n = x zpow n * y zpow n")
    t75779_ar = (t75778_tp, t75777_tp)
    t9927_g(t75779_ar)
end
# source int.ml:2756:1947029
const t75780_g = let
    t75781_tp = t11320_g(PCons(t63128_g, PCons(t75758_g, PCons(t75776_g, NIL))))
    t75782_tp = t5809_g("!(x:real) (y:real) n. (x / y) zpow n = x zpow n / y zpow n")
    t75783_ar = (t75782_tp, t75781_tp)
    t9927_g(t75783_ar)
end
# source int.ml:2760:1947177
const t75784_g = let
    t75785_ar = ((t11397_g))(PCons(t63055_g, PCons(t66437_g, PCons(t63046_g, NIL))))
    t75786_ar = t11320_g(PCons(t66192_g, PCons(t75703_g, PCons(t63045_g, NIL))))
    t75787_ar = t5809_g("--n + (n + m):int = m")
    t75788_c = ((t74695_g))(t75787_ar)
    t75789_c = PCons(t75788_c, NIL)
    t75790_c = ((t6377_g))(t71710_g)
    t75791_ar = PCons(t75790_c, t75789_c)
    t75792_ar = t11388_g(t75791_ar)
    t75793_ar = t11320_g(PCons(t44253_g, PCons(t11723_g, NIL)))
    t75794_c = t5809_g("p:num")
    t75795_c = PCons(t75794_c, NIL)
    t75796_c = t5809_g("n:num")
    t75797_ar = PCons(t75796_c, t75795_c)
    t75798_ar = t8592_g(t9222_g, t75797_ar)
    t75799_ar = (((t8548_g))(t75798_ar))(t75793_ar)
    t75800_ar = (((t8548_g))(t75799_ar))(t75792_ar)
    t75801_ar = (((t8548_g))(t75800_ar))(t75786_ar)
    t75802_c = (((t8548_g))(t75801_ar))(t75785_ar)
    t75803_c = PCons(t75802_c, NIL)
    t75804_ar = t11320_g(PCons(t65395_g, NIL))
    t75805_ar = t5809_g("--(--x + y):int = --y + x")
    t75806_c = ((t74760_g))(t75805_ar)
    t75807_ar = PCons(t75806_c, NIL)
    t75808_ar = t11320_g(t75807_ar)
    t75809_c = ((t6377_g))(t75723_g)
    t75810_c = PCons(t75809_c, NIL)
    t75811_c = PCons(t65953_g, t75810_c)
    t75812_ar = PCons(t66136_g, t75811_c)
    t75813_ar = t11320_g(t75812_ar)
    t75814_c = ((t6377_g))(t65957_g)
    t75815_ar = PCons(t75814_c, NIL)
    t75816_ar = t11311_g(t5990_g, t75815_ar)
    t75817_ar = ((t8574_g))(t9225_g)
    t75818_ar = (((t8548_g))(t75817_ar))(t75816_ar)
    t75819_ar = (((t8548_g))(t75818_ar))(t75813_ar)
    t75820_ar = (((t8548_g))(t75819_ar))(t75808_ar)
    t75821_c = (((t8548_g))(t75820_ar))(t75804_ar)
    t75822_ar = PCons(t75821_c, t75803_c)
    t75823_ar = t9360_g(t44585_g)
    t75824_ar = t11320_g(PCons(t11720_g, NIL))
    t75825_ar = (((t301_g))(t5990_g))(t6261_g)
    t75826_ar = t11311_g(t75825_ar, PCons(t63044_g, PCons(t71558_g, NIL)))
    t75827_ar = t11311_g(t5990_g, PCons(t11663_g, NIL))
    t75828_ar = t5809_g("x:real")
    t75829_ar = ((t9222_g))(t75828_ar)
    t75830_ar = t11320_g(PCons(t75754_g, PCons(t66192_g, PCons(t66136_g, NIL))))
    t75831_c = ((t6377_g))(t71694_g)
    t75832_c = PCons(t75831_c, PCons(t71710_g, NIL))
    t75833_ar = PCons(t71365_g, t75832_c)
    t75834_ar = t11320_g(t75833_ar)
    t75835_ar = (((t8548_g))(t75834_ar))(t75830_ar)
    t75836_ar = (((t8548_g))(t75835_ar))(t75829_ar)
    t75837_ar = (((t8548_g))(t75836_ar))(t75827_ar)
    t75838_ar = (((t8548_g))(t75837_ar))(t75826_ar)
    t75839_ar = (((t8548_g))(t75838_ar))(t75824_ar)
    t75840_ar = (((t8548_g))(t75839_ar))(t9020_g)
    t75841_ar = (((t8548_g))(t75840_ar))(t75823_ar)
    t75842_ar = (((t8548_g))(t75841_ar))(t9267_g)
    t75843_tp = (((t8549_g))(t75842_ar))(t75822_ar)
    t75844_tp = t5809_g("!(x:real) m n.\n        ~(x = &0) ==> x zpow (m + n) = x zpow m * x zpow n")
    t75845_ar = (t75844_tp, t75843_tp)
    t9927_g(t75845_ar)
end
# source int.ml:2781:1948220
const t75846_g = let
    t75847_tp = t11388_g(PCons(t71935_g, PCons(t75784_g, PCons(t75723_g, PCons(t63128_g, NIL)))))
    t75848_tp = t5809_g("!(x:real) m n.\n        ~(x = &0) ==> x zpow (m - n) = x zpow m / x zpow n")
    t75849_ar = (t75848_tp, t75847_tp)
    t9927_g(t75849_ar)
end
# source int.ml:2786:1948389
const t75850_g = let
    t75851_tp = t11388_g(PCons(t71365_g, PCons(t75754_g, PCons(t66032_g, PCons(t65843_g, NIL)))))
    t75852_tp = t5809_g("!x n. &0 <= x ==> &0 <= x zpow n")
    t75853_ar = (t75852_tp, t75851_tp)
    t9927_g(t75853_ar)
end
# source int.ml:2790:1948529
const t75854_g = let
    t75855_c = ((t11397_g))(PCons(t75703_g, PCons(t66741_g, NIL)))
    t75856_c = PCons(t75855_c, NIL)
    t75857_ar = ((t11330_g))(PCons(t71785_g, NIL))
    t75858_ar = t9360_g(t74610_g)
    t75859_ar = ((t8871_g))(t6323_g)
    t75860_ar = (((t8548_g))(t75859_ar))(t75858_ar)
    t75861_c = (((t8548_g))(t75860_ar))(t75857_ar)
    t75862_ar = PCons(t75861_c, t75856_c)
    t75863_ar = t5809_g("n - m:int = &(num_of_int(n - m))")
    t75864_ar = (((t9575_g))(t75863_ar))(t8981_g)
    t75865_ar = t5809_g("&1 <= x:real ==> &0 <= x")
    t75866_c = ((t69264_g))(t75865_ar)
    t75867_c = PCons(t75866_c, NIL)
    t75868_ar = PCons(t75850_g, t75867_c)
    t75869_ar = ((t11397_g))(t75868_ar)
    t75870_ar = t9360_g(t65881_g)
    t75871_c = ((t6377_g))(t64474_g)
    t75872_ar = PCons(t75871_c, NIL)
    t75873_ar = t11311_g(t5990_g, t75872_ar)
    t75874_ar = t5809_g("&1 <= x:real ==> ~(x = &0)")
    t75875_c = ((t69264_g))(t75874_ar)
    t75876_c = PCons(t75875_c, NIL)
    t75877_ar = PCons(t75784_g, t75876_c)
    t75878_ar = ((t11397_g))(t75877_ar)
    t75879_ar = t5809_g("n:int = m + (n - m)")
    t75880_ar = (((t9575_g))(t75879_ar))(t8981_g)
    t75881_ar = ((t8574_g))(t9550_g)
    t75882_ar = (((t8548_g))(t75881_ar))(t75880_ar)
    t75883_ar = (((t8549_g))(t75882_ar))(PCons(t74958_g, PCons(t8567_g, NIL)))
    t75884_ar = (((t8548_g))(t75883_ar))(t75878_ar)
    t75885_ar = (((t8548_g))(t75884_ar))(t75873_ar)
    t75886_ar = (((t8548_g))(t75885_ar))(t75870_ar)
    t75887_ar = (((t8548_g))(t75886_ar))(t75869_ar)
    t75888_ar = (((t8548_g))(t75887_ar))(t75864_ar)
    t75889_tp = (((t8549_g))(t75888_ar))(t75862_ar)
    t75890_tp = t5809_g("!x m n. &1 <= x /\\ m <= n ==> x zpow m <= x zpow n")
    t75891_ar = (t75890_tp, t75889_tp)
    t9927_g(t75891_ar)
end
# source int.ml:2804:1949173
const t75892_g = let
    t75893_tp = t11388_g(PCons(t71365_g, PCons(t75754_g, PCons(t66012_g, PCons(t65859_g, NIL)))))
    t75894_tp = t5809_g("!x n. &0 < x ==> &0 < x zpow n")
    t75895_ar = (t75894_tp, t75893_tp)
    t9927_g(t75895_ar)
end
# source int.ml:2808:1949311
const t75896_g = let
    t75897_ar = ((t11397_g))(PCons(t74610_g, PCons(t71785_g, PCons(t71637_g, NIL))))
    t75898_c = ((t6377_g))(t71712_g)
    t75899_ar = PCons(t75898_c, NIL)
    t75900_ar = ((t11330_g))(t75899_ar)
    t75901_ar = t9360_g(t66824_g)
    t75902_ar = t11320_g(PCons(t75703_g, NIL))
    t75903_ar = (((t8548_g))(t75902_ar))(t75901_ar)
    t75904_ar = (((t8548_g))(t75903_ar))(t75900_ar)
    t75905_ar = (((t8548_g))(t75904_ar))(t75897_ar)
    t75906_c = (((t8548_g))(t75905_ar))(t74960_g)
    t75907_c = PCons(t75906_c, NIL)
    t75908_ar = ((t11397_g))(PCons(t71785_g, PCons(t71637_g, NIL)))
    t75909_ar = t9360_g(t74610_g)
    t75910_ar = ((t8871_g))(t6323_g)
    t75911_ar = (((t8548_g))(t75910_ar))(t75909_ar)
    t75912_c = (((t8548_g))(t75911_ar))(t75908_ar)
    t75913_ar = PCons(t75912_c, t75907_c)
    t75914_ar = t5809_g("n - m:int = &(num_of_int(n - m))")
    t75915_ar = (((t9575_g))(t75914_ar))(t8981_g)
    t75916_ar = t5809_g("&1 < x:real ==> &0 < x")
    t75917_c = ((t69264_g))(t75916_ar)
    t75918_c = PCons(t75917_c, NIL)
    t75919_ar = PCons(t75892_g, t75918_c)
    t75920_ar = ((t11397_g))(t75919_ar)
    t75921_ar = t9360_g(t65896_g)
    t75922_c = ((t6377_g))(t64474_g)
    t75923_ar = PCons(t75922_c, NIL)
    t75924_ar = t11311_g(t5990_g, t75923_ar)
    t75925_ar = t5809_g("&1 < x:real ==> ~(x = &0)")
    t75926_c = ((t69264_g))(t75925_ar)
    t75927_c = PCons(t75926_c, NIL)
    t75928_ar = PCons(t75784_g, t75927_c)
    t75929_ar = ((t11397_g))(t75928_ar)
    t75930_ar = t5809_g("n:int = m + (n - m)")
    t75931_ar = (((t9575_g))(t75930_ar))(t8981_g)
    t75932_ar = ((t8574_g))(t9550_g)
    t75933_ar = (((t8548_g))(t75932_ar))(t75931_ar)
    t75934_ar = (((t8549_g))(t75933_ar))(PCons(t74958_g, PCons(t8567_g, NIL)))
    t75935_ar = (((t8548_g))(t75934_ar))(t75929_ar)
    t75936_ar = (((t8548_g))(t75935_ar))(t75924_ar)
    t75937_ar = (((t8548_g))(t75936_ar))(t75921_ar)
    t75938_ar = (((t8548_g))(t75937_ar))(t75920_ar)
    t75939_ar = (((t8548_g))(t75938_ar))(t75915_ar)
    t75940_tp = (((t8549_g))(t75939_ar))(t75913_ar)
    t75941_tp = t5809_g("!x m n. &1 < x /\\ m < n ==> x zpow m < x zpow n")
    t75942_ar = (t75941_tp, t75940_tp)
    t9927_g(t75942_ar)
end
# source int.ml:2825:1950120
const t75943_g = let
    t75944_ar = t11320_g(PCons(t71696_g, PCons(t66437_g, PCons(t71712_g, NIL))))
    t75945_ar = t11320_g(PCons(t71365_g, PCons(t75754_g, PCons(t65961_g, NIL))))
    t75946_tp = (((t8548_g))(t75945_ar))(t75944_ar)
    t75947_tp = t5809_g("!x n. x zpow n = &0 <=> x = &0 /\\ ~(n = &0)")
    t75948_ar = (t75947_tp, t75946_tp)
    t9927_g(t75948_ar)
end
# source int.ml:2830:1950325
const t75949_g = let
    t75950_tp = t11320_g(PCons(t71365_g, PCons(t75754_g, PCons(t66110_g, PCons(t65875_g, NIL)))))
    t75951_tp = t5809_g("!x n. abs(x zpow n) = abs(x) zpow n")
    t75952_ar = (t75951_tp, t75950_tp)
    t9927_g(t75952_ar)
end
# source int.ml:2834:1950471
const t75953_g = let
    t75954_ar = t11320_g(PCons(t67566_g, PCons(t67628_g, NIL)))
    t75955_c = ((t6377_g))(t67600_g)
    t75956_ar = PCons(t75955_c, NIL)
    t75957_ar = t11320_g(t75956_ar)
    t75958_ar = t11320_g(PCons(t71365_g, PCons(t75754_g, NIL)))
    t75959_ar = (((t8548_g))(t75958_ar))(t75957_ar)
    t75960_tp = (((t8548_g))(t75959_ar))(t75954_ar)
    t75961_tp = t5809_g("!x n. real_sgn(x zpow n) = real_sgn(x) zpow n")
    t75962_ar = (t75961_tp, t75960_tp)
    t9927_g(t75962_ar)
end
# source int.ml:2844:1950925
const t75963_evalres = let
    t75964_d = t58994_g(nothing)
    nothing
end
# source int.ml:2846:1950964
