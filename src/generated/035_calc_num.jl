# Generated from HOL Light source `calc_num.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source calc_num.ml:17:1273259
const t48098_g = let
    t11261_g(t6262_g, PCons(t43165_g, NIL))
end
# source calc_num.ml:26:1273797
const t48099_g = let
    t48100_c = ((t48098_g))(t43735_g)
    t48101_c = PCons(t48100_c, NIL)
    t48102_c = PCons(t43781_g, t48101_c)
    t48103_ar = PCons(t43165_g, t48102_c)
    t48104_tp = t11320_g(t48103_ar)
    t48105_tp = t5809_g("(NUMERAL 0 = 0) /\\\n   (BIT0 _0 = _0)")
    t48106_ar = (t48105_tp, t48104_tp)
    t9927_g(t48106_ar)
end
# source calc_num.ml:31:1273918
const t48107_g = let
    t48108_tp = t11320_g(PCons(t43165_g, PCons(t48099_g, NIL)))
    t48109_tp = t5809_g("BIT0 0 = 0")
    t48110_ar = (t48109_tp, t48108_tp)
    t9927_g(t48110_ar)
end
# source calc_num.ml:35:1273995
const t48111_g = let
    t48112_tp = t11320_g(PCons(t43165_g, NIL))
    t48113_tp = t5809_g("BIT1 0 = 1")
    t48114_ar = (t48113_tp, t48112_tp)
    t9927_g(t48114_ar)
end
# source calc_num.ml:39:1274058
const t48115_g = let
    t48116_c = ((t48098_g))(t43735_g)
    t48117_c = PCons(t48116_c, NIL)
    t48118_c = PCons(t43786_g, t48117_c)
    t48119_c = PCons(t43781_g, t48118_c)
    t48120_ar = PCons(t43165_g, t48119_c)
    t48121_tp = t11320_g(t48120_ar)
    t48122_tp = t5809_g("(!n. SUC(NUMERAL n) = NUMERAL(SUC n)) /\\\n   (SUC _0 = BIT1 _0) /\\\n   (!n. SUC (BIT0 n) = BIT1 n) /\\\n   (!n. SUC (BIT1 n) = BIT0 (SUC n))")
    t48123_ar = (t48122_tp, t48121_tp)
    t9927_g(t48123_ar)
end
# source calc_num.ml:46:1274284
const t48124_g = let
    t48125_c = ((t48098_g))(t43185_g)
    t48126_c = PCons(t48125_c, PCons(t48099_g, NIL))
    t48127_c = ((t48098_g))(t43735_g)
    t48128_c = PCons(t48127_c, t48126_c)
    t48129_c = ((t48098_g))(t43721_g)
    t48130_c = PCons(t48129_c, t48128_c)
    t48131_ar = PCons(t43165_g, t48130_c)
    t48132_ar = t11320_g(t48131_ar)
    t48133_c = ((t48098_g))(t43721_g)
    t48134_c = PCons(t48133_c, NIL)
    t48135_c = PCons(t43781_g, t48134_c)
    t48136_c = PCons(t43786_g, t48135_c)
    t48137_ar = PCons(t43165_g, t48136_c)
    t48138_ar = t11320_g(t48137_ar)
    t48139_ar = (((t8548_g))(t48138_ar))(t43188_g)
    t48140_tp = (((t8548_g))(t48139_ar))(t48132_ar)
    t48141_tp = t5809_g("(!n. PRE(NUMERAL n) = NUMERAL(PRE n)) /\\\n   (PRE _0 = _0) /\\\n   (!n. PRE(BIT0 n) = if n = _0 then _0 else BIT1 (PRE n)) /\\\n   (!n. PRE(BIT1 n) = BIT0 n)")
    t48142_ar = (t48141_tp, t48140_tp)
    t9927_g(t48142_ar)
end
# source calc_num.ml:55:1274645
const t48143_g = let
    t48144_ar = t11320_g(PCons(t43749_g, NIL))
    t48145_c = ((t48098_g))(t43735_g)
    t48146_c = PCons(t48145_c, PCons(t42965_g, NIL))
    t48147_c = PCons(t43786_g, t48146_c)
    t48148_c = PCons(t43781_g, t48147_c)
    t48149_ar = PCons(t43165_g, t48148_c)
    t48150_ar = t11317_g(t48149_ar)
    t48151_tp = (((t8548_g))(t48150_ar))(t48144_ar)
    t48152_tp = t5809_g("(!m n. NUMERAL(m) + NUMERAL(n) = NUMERAL(m + n)) /\\\n   (_0 + _0 = _0) /\\\n   (!n. _0 + BIT0 n = BIT0 n) /\\\n   (!n.        _0 + BIT1 n = BIT1 n) /\\\n   (!n.   BIT0 n + _0 = BIT0 n) /\\\n   (!n.   BIT1 n + _0 = BIT1 n) /\\\n   (!m n. BIT0 m + BIT0 n = BIT0 (m + n)) /\\\n   (!m n. BIT0 m + BIT1 n = BIT1 (m + n)) /\\\n   (!m n. BIT1 m + BIT0 n = BIT1 (m + n)) /\\\n   (!m n. BIT1 m + BIT1 n = BIT0 (SUC(m + n)))")
    t48153_ar = (t48152_tp, t48151_tp)
    t9927_g(t48153_ar)
end
# source calc_num.ml:69:1275173
const t48154_g = let
    t48155_ar = t11320_g(PCons(t43842_g, PCons(t43848_g, PCons(t43749_g, NIL))))
    t48156_c = ((t48098_g))(t43735_g)
    t48157_c = PCons(t48156_c, PCons(t42965_g, NIL))
    t48158_c = ((t48098_g))(t43829_g)
    t48159_c = PCons(t48158_c, t48157_c)
    t48160_c = PCons(t43786_g, t48159_c)
    t48161_c = PCons(t43781_g, t48160_c)
    t48162_ar = PCons(t43165_g, t48161_c)
    t48163_ar = t11317_g(t48162_ar)
    t48164_tp = (((t8548_g))(t48163_ar))(t48155_ar)
    t48165_tp = t5809_g("(!m n. NUMERAL(m) * NUMERAL(n) = NUMERAL(m * n)) /\\\n   (_0 * _0 = _0) /\\\n   (!n. _0 * BIT0 n = _0) /\\\n   (!n. _0 * BIT1 n = _0) /\\\n   (!n. BIT0 n * _0 = _0) /\\\n   (!n. BIT1 n * _0 = _0) /\\\n   (!m n. BIT0 m * BIT0 n = BIT0 (BIT0 (m * n))) /\\\n   (!m n. BIT0 m * BIT1 n = BIT0 m + BIT0 (BIT0 (m * n))) /\\\n   (!m n. BIT1 m * BIT0 n = BIT0 n + BIT0 (BIT0 (m * n))) /\\\n   (!m n. BIT1 m * BIT1 n = BIT1 m + BIT0 n + BIT0 (BIT0 (m * n)))")
    t48166_ar = (t48165_tp, t48164_tp)
    t9927_g(t48166_ar)
end
# source calc_num.ml:84:1275814
const t48167_g = let
    t48168_c = ((t48098_g))(t43829_g)
    t48169_c = PCons(t48168_c, PCons(t43936_g, NIL))
    t48170_c = ((t48098_g))(t43914_g)
    t48171_ar = PCons(t48170_c, t48169_c)
    t48172_ar = t11320_g(t48171_ar)
    t48173_ar = (((t301_g))(t5990_g))(t5977_g)
    t48174_ar = t11311_g(t48173_ar, PCons(t43781_g, PCons(t43786_g, NIL)))
    t48175_ar = t8572_g(t48174_ar)
    t48176_ar = ((t8574_g))(t9550_g)
    t48177_ar = t11320_g(PCons(t43165_g, NIL))
    t48178_ar = (((t8548_g))(t48177_ar))(t48176_ar)
    t48179_ar = (((t8548_g))(t48178_ar))(t48175_ar)
    t48180_tp = (((t8548_g))(t48179_ar))(t48172_ar)
    t48181_tp = t5809_g("(!m n. (NUMERAL m) EXP (NUMERAL n) = NUMERAL(m EXP n)) /\\\n   (_0 EXP _0 = BIT1 _0) /\\\n   (!m. (BIT0 m) EXP _0 = BIT1 _0) /\\\n   (!m. (BIT1 m) EXP _0 = BIT1 _0) /\\\n   (!n. _0 EXP (BIT0 n) = (_0 EXP n) * (_0 EXP n)) /\\\n   (!m n. (BIT0 m) EXP (BIT0 n) = ((BIT0 m) EXP n) * ((BIT0 m) EXP n)) /\\\n   (!m n. (BIT1 m) EXP (BIT0 n) = ((BIT1 m) EXP n) * ((BIT1 m) EXP n)) /\\\n   (!n. _0 EXP (BIT1 n) = _0) /\\\n   (!m n. (BIT0 m) EXP (BIT1 n) =\n        BIT0 m * ((BIT0 m) EXP n) * ((BIT0 m) EXP n)) /\\\n   (!m n. (BIT1 m) EXP (BIT1 n) =\n        BIT1 m * ((BIT1 m) EXP n) * ((BIT1 m) EXP n))")
    t48182_ar = (t48181_tp, t48180_tp)
    t9927_g(t48182_ar)
end
# source calc_num.ml:101:1276598
const t48183_g = let
    t48184_c = ((t48098_g))(t44754_g)
    t48185_c = PCons(t48184_c, PCons(t44786_g, NIL))
    t48186_c = PCons(t43781_g, t48185_c)
    t48187_c = PCons(t43786_g, t48186_c)
    t48188_ar = PCons(t43165_g, t48187_c)
    t48189_tp = t11320_g(t48188_ar)
    t48190_tp = t5809_g("(!n. EVEN(NUMERAL n) <=> EVEN n) /\\\n   (EVEN _0 <=> T) /\\\n   (!n. EVEN(BIT0 n) <=> T) /\\\n   (!n. EVEN(BIT1 n) <=> F)")
    t48191_ar = (t48190_tp, t48189_tp)
    t9927_g(t48191_ar)
end
# source calc_num.ml:108:1276808
const t48192_g = let
    t48193_c = ((t48098_g))(t44756_g)
    t48194_c = PCons(t48193_c, PCons(t44840_g, NIL))
    t48195_c = PCons(t43781_g, t48194_c)
    t48196_c = PCons(t43786_g, t48195_c)
    t48197_ar = PCons(t43165_g, t48196_c)
    t48198_tp = t11320_g(t48197_ar)
    t48199_tp = t5809_g("(!n. ODD(NUMERAL n) <=> ODD n) /\\\n   (ODD _0 <=> F) /\\\n   (!n. ODD(BIT0 n) <=> F) /\\\n   (!n. ODD(BIT1 n) <=> T)")
    t48200_ar = (t48199_tp, t48198_tp)
    t9927_g(t48200_ar)
end
# source calc_num.ml:115:1277010
const t48201_g = let
    t48202_ar = t11320_g(PCons(t44809_g, PCons(t44786_g, PCons(t43165_g, PCons(t43786_g, PCons(t44754_g, NIL))))))
    t48203_ar = t5809_g("EVEN")
    t48204_ar = t5853_g(t48203_ar)
    t48205_ar = (((t301_g))(t9046_g))(t48204_ar)
    t48206_ar = t9477_g(t48205_ar)
    t48208_ar = t5809_g("~(SUC 1 * m = SUC (SUC 1 * n))")
    t48209_ar = (((t9575_g))(t48208_ar))((t48207_a) -> begin
    @nospecialize t48207_a
    return t11320_g(PCons(t48207_a, NIL))
end)
    t48210_c = t5809_g("n:num")
    t48211_c = PCons(t48210_c, NIL)
    t48212_c = t5809_g("m:num")
    t48213_ar = PCons(t48212_c, t48211_c)
    t48214_ar = t8592_g(t9222_g, t48213_ar)
    t48215_c = (((t11276_g))(PCons(t11511_g, NIL)))(t44149_g)
    t48216_ar = PCons(t48215_c, NIL)
    t48217_ar = t11320_g(t48216_ar)
    t48218_c = ((t48098_g))(t43185_g)
    t48219_ar = PCons(t48218_c, PCons(t43185_g, PCons(t43869_g, NIL)))
    t48220_ar = t11320_g(t48219_ar)
    t48221_ar = (((t8548_g))(t48220_ar))(t48217_ar)
    t48222_ar = (((t8548_g))(t48221_ar))(t48214_ar)
    t48223_ar = (((t8548_g))(t48222_ar))(t48209_ar)
    t48224_ar = (((t8548_g))(t48223_ar))(t48206_ar)
    t48225_c = (((t8548_g))(t48224_ar))(t48202_ar)
    t48226_c = PCons(t48225_c, NIL)
    t48227_c = ((t48098_g))(t43735_g)
    t48228_c = PCons(t48227_c, NIL)
    t48229_c = PCons(t43786_g, t48228_c)
    t48230_c = PCons(t43781_g, t48229_c)
    t48231_ar = PCons(t43165_g, t48230_c)
    t48232_c = t11320_g(t48231_ar)
    t48233_ar = PCons(t48232_c, t48226_c)
    t48235_ar = t5809_g("2 = SUC 1")
    t48236_ar = (((t9575_g))(t48235_ar))((t48234_a) -> begin
    @nospecialize t48234_a
    return t11320_g(PCons(t48234_a, NIL))
end)
    t48237_ar = t11320_g(PCons(t44521_g, NIL))
    t48238_ar = t11320_g(PCons(t43994_g, NIL))
    t48239_c = ((t48098_g))(t43185_g)
    t48240_ar = PCons(t48239_c, NIL)
    t48241_ar = t11320_g(t48240_ar)
    t48242_c = ((t48098_g))(t43185_g)
    t48243_c = PCons(t48242_c, NIL)
    t48244_c = ((t48098_g))(t43863_g)
    t48245_c = PCons(t48244_c, t48243_c)
    t48246_c = PCons(t42965_g, t48245_c)
    t48247_ar = PCons(t44495_g, t48246_c)
    t48248_ar = t11320_g(t48247_ar)
    t48249_c = ((t6377_g))(t43893_g)
    t48250_c = PCons(t48249_c, NIL)
    t48251_c = ((t48098_g))(t43982_g)
    t48252_ar = PCons(t48251_c, t48250_c)
    t48253_ar = t11320_g(t48252_ar)
    t48254_c = ((t48098_g))(t44018_g)
    t48255_ar = PCons(t48254_c, NIL)
    t48256_ar = t11320_g(t48255_ar)
    t48257_ar = ((t6377_g))(t43185_g)
    t48258_c = ((t48098_g))(t48257_ar)
    t48259_c = PCons(t48258_c, PCons(t42965_g, NIL))
    t48260_c = ((t48098_g))(t43185_g)
    t48261_c = PCons(t48260_c, t48259_c)
    t48262_c = PCons(t43781_g, t48261_c)
    t48263_c = PCons(t43786_g, t48262_c)
    t48264_ar = PCons(t43165_g, t48263_c)
    t48265_ar = t11320_g(t48264_ar)
    t48266_ar = (((t8548_g))(t48265_ar))(t48256_ar)
    t48267_ar = (((t8548_g))(t48266_ar))(t48253_ar)
    t48268_ar = (((t8548_g))(t48267_ar))(t48248_ar)
    t48269_ar = (((t8548_g))(t48268_ar))(t48241_ar)
    t48270_ar = (((t8548_g))(t48269_ar))(t48238_ar)
    t48271_ar = (((t8548_g))(t48270_ar))(t48237_ar)
    t48272_ar = (((t8548_g))(t48271_ar))(t48236_ar)
    t48273_tp = (((t8549_g))(t48272_ar))(t48233_ar)
    t48274_tp = t5809_g("(!m n. NUMERAL m <= NUMERAL n <=> m <= n) /\\\n   ((_0 <= _0) <=> T) /\\\n   (!n. (BIT0 n <= _0) <=> n <= _0) /\\\n   (!n. (BIT1 n <= _0) <=> F) /\\\n   (!n. (_0 <= BIT0 n) <=> T) /\\\n   (!n. (_0 <= BIT1 n) <=> T) /\\\n   (!m n. (BIT0 m <= BIT0 n) <=> m <= n) /\\\n   (!m n. (BIT0 m <= BIT1 n) <=> m <= n) /\\\n   (!m n. (BIT1 m <= BIT0 n) <=> m < n) /\\\n   (!m n. (BIT1 m <= BIT1 n) <=> m <= n)")
    t48275_ar = (t48274_tp, t48273_tp)
    t9927_g(t48275_ar)
end
# source calc_num.ml:143:1278284
const t48276_g = let
    t48277_c = ((t48098_g))(t43982_g)
    t48278_ar = PCons(t48277_c, NIL)
    t48279_ar = t11320_g(t48278_ar)
    t48280_c = ((t6377_g))(t44179_g)
    t48281_c = PCons(t48280_c, PCons(t48201_g, NIL))
    t48282_ar = PCons(t43165_g, t48281_c)
    t48283_ar = t11320_g(t48282_ar)
    t48284_tp = (((t8548_g))(t48283_ar))(t48279_ar)
    t48285_tp = t5809_g("(!m n. NUMERAL m < NUMERAL n <=> m < n) /\\\n   ((_0 < _0) <=> F) /\\\n   (!n. (BIT0 n < _0) <=> F) /\\\n   (!n. (BIT1 n < _0) <=> F) /\\\n   (!n. (_0 < BIT0 n) <=> _0 < n) /\\\n   (!n. (_0 < BIT1 n) <=> T) /\\\n   (!m n. (BIT0 m < BIT0 n) <=> m < n) /\\\n   (!m n. (BIT0 m < BIT1 n) <=> m <= n) /\\\n   (!m n. (BIT1 m < BIT0 n) <=> m < n) /\\\n   (!m n. (BIT1 m < BIT1 n) <=> m < n)")
    t48286_ar = (t48285_tp, t48284_tp)
    t9927_g(t48286_ar)
end
# source calc_num.ml:157:1278759
const t48287_g = let
    t48288_c = ((t6377_g))(t43988_g)
    t48289_c = PCons(t48288_c, NIL)
    t48290_c = ((t6377_g))(t43986_g)
    t48291_ar = PCons(t48290_c, t48289_c)
    (((t11270_g))(t48291_ar))(t48201_g)
end
# source calc_num.ml:159:1278817
const t48292_g = let
    t48293_c = ((t6377_g))(t43988_g)
    t48294_c = PCons(t48293_c, NIL)
    t48295_c = ((t6377_g))(t43986_g)
    t48296_ar = PCons(t48295_c, t48294_c)
    (((t11270_g))(t48296_ar))(t48276_g)
end
# source calc_num.ml:161:1278875
const t48297_g = let
    t48298_c = ((t48098_g))(t44018_g)
    t48299_c = PCons(t48298_c, NIL)
    t48300_c = PCons(t44071_g, t48299_c)
    t48301_ar = PCons(t44063_g, t48300_c)
    t48302_ar = t11320_g(t48301_ar)
    t48303_c = ((t6377_g))(t44043_g)
    t48304_c = PCons(t48303_c, PCons(t48201_g, NIL))
    t48305_ar = PCons(t43165_g, t48304_c)
    t48306_ar = t11320_g(t48305_ar)
    t48307_tp = (((t8548_g))(t48306_ar))(t48302_ar)
    t48308_tp = t5809_g("(!m n. (NUMERAL m = NUMERAL n) <=> (m = n)) /\\\n   ((_0 = _0) <=> T) /\\\n   (!n. (BIT0 n = _0) <=> (n = _0)) /\\\n   (!n. (BIT1 n = _0) <=> F) /\\\n   (!n. (_0 = BIT0 n) <=> (_0 = n)) /\\\n   (!n. (_0 = BIT1 n) <=> F) /\\\n   (!m n. (BIT0 m = BIT0 n) <=> (m = n)) /\\\n   (!m n. (BIT0 m = BIT1 n) <=> F) /\\\n   (!m n. (BIT1 m = BIT0 n) <=> F) /\\\n   (!m n. (BIT1 m = BIT1 n) <=> (m = n))")
    t48309_ar = (t48308_tp, t48307_tp)
    t9927_g(t48309_ar)
end
# source calc_num.ml:175:1279390
const t48310_g = let
    t48311_c = ((t6377_g))(t43744_g)
    t48312_c = PCons(t48311_c, NIL)
    t48313_ar = PCons(t45060_g, t48312_c)
    t48314_ar = t11320_g(t48313_ar)
    t48315_ar = t11320_g(PCons(t43813_g, PCons(t43842_g, NIL)))
    t48316_ar = t11270_g(PCons(t44253_g, NIL))
    t48317_ar = ((t9489_g))(t8981_g)
    t48318_ar = (((t301_g))(t48317_ar))(t48316_ar)
    t48319_ar = ((t8710_g))(t48318_ar)
    t48320_ar = ((t11330_g))(PCons(t43994_g, PCons(t44521_g, PCons(t48297_g, NIL))))
    t48321_ar = t11270_g(PCons(t44179_g, NIL))
    t48322_ar = ((t8749_g))(t48321_ar)
    t48323_c = ((t48098_g))(t45066_g)
    t48324_ar = PCons(t48323_c, NIL)
    t48325_ar = t11320_g(t48324_ar)
    t48326_ar = ((t8574_g))(t9225_g)
    t48327_ar = t11320_g(PCons(t45028_g, NIL))
    t48328_c = ((t6377_g))(t43893_g)
    t48329_ar = PCons(t48328_c, PCons(t45043_g, PCons(t45099_g, NIL)))
    t48330_ar = t11320_g(t48329_ar)
    t48331_ar = t11317_g(PCons(t43781_g, PCons(t43786_g, NIL)))
    t48332_c = ((t48098_g))(t45030_g)
    t48333_c = PCons(t48332_c, NIL)
    t48334_ar = PCons(t43165_g, t48333_c)
    t48335_ar = t11320_g(t48334_ar)
    t48336_ar = (((t8548_g))(t48335_ar))(t48331_ar)
    t48337_ar = (((t8548_g))(t48336_ar))(t48330_ar)
    t48338_ar = (((t8548_g))(t48337_ar))(t48327_ar)
    t48339_ar = (((t8548_g))(t48338_ar))(t48326_ar)
    t48340_ar = (((t8548_g))(t48339_ar))(t14101_g)
    t48341_ar = (((t8548_g))(t48340_ar))(t48325_ar)
    t48342_ar = (((t8548_g))(t48341_ar))(t48322_ar)
    t48343_ar = (((t8548_g))(t48342_ar))(t48320_ar)
    t48344_ar = (((t8548_g))(t48343_ar))(t48319_ar)
    t48345_ar = (((t8548_g))(t48344_ar))(t48315_ar)
    t48346_tp = (((t8548_g))(t48345_ar))(t48314_ar)
    t48347_tp = t5809_g("(!m n. NUMERAL m - NUMERAL n = NUMERAL(m - n)) /\\\n   (_0 - _0 = _0) /\\\n   (!n. _0 - BIT0 n = _0) /\\\n   (!n. _0 - BIT1 n = _0) /\\\n   (!n. BIT0 n - _0 = BIT0 n) /\\\n   (!n. BIT1 n - _0 = BIT1 n) /\\\n   (!m n. BIT0 m - BIT0 n = BIT0 (m - n)) /\\\n   (!m n. BIT0 m - BIT1 n = PRE(BIT0 (m - n))) /\\\n   (!m n. BIT1 m - BIT0 n = if n <= m then BIT1 (m - n) else _0) /\\\n   (!m n. BIT1 m - BIT1 n = BIT0 (m - n))")
    t48348_ar = (t48347_tp, t48346_tp)
    t9927_g(t48348_ar)
end
# source calc_num.ml:196:1280317
const t48349_g = let
    t476_g(t6508_g, PCons(t48099_g, PCons(t48115_g, PCons(t48124_g, PCons(t48143_g, PCons(t48154_g, PCons(t48167_g, PCons(t48183_g, PCons(t48192_g, PCons(t48297_g, PCons(t48201_g, PCons(t48276_g, PCons(t48287_g, PCons(t48292_g, PCons(t48310_g, NIL)))))))))))))))
end
# source calc_num.ml:203:1280515
const t48350_g = let
    t48351_tp = t11320_g(PCons(t43916_g, PCons(t48297_g, NIL)))
    t48352_tp = t5809_g("!n. ~(2 EXP n = 0)")
    t48353_ar = (t48352_tp, t48351_tp)
    t9927_g(t48353_ar)
end
# source calc_num.ml:211:1280842
const t48354_g = let
    t48355_lv = t6602_g(t48183_g)
    l48356_tth = getfield((t48355_lv), 1)
    l48357_rths = getfield((t48355_lv), 2)
    t48358_ar = t11246_g(t282_g, PCons(l48357_rths, NIL))
    t48359_ar = t11246_g(t282_g, PCons(l48356_tth, NIL))
    (((t5919_g))(t48359_ar))(t48358_ar)
end
# source calc_num.ml:215:1280965
const t48360_g = let
    t48361_lv = t6602_g(t48192_g)
    l48362_tth = getfield((t48361_lv), 1)
    l48363_rths = getfield((t48361_lv), 2)
    t48364_ar = t11246_g(t282_g, PCons(l48363_rths, NIL))
    t48365_ar = t11246_g(t282_g, PCons(l48362_tth, NIL))
    (((t5919_g))(t48365_ar))(t48364_ar)
end
# source calc_num.ml:219:1281086
const t48366_initres = let
    t48367_ar = concl(t42950_g)
    t48368_ar = ((t5817_g))(t48367_ar)
    l48369_num_ty = type_of(t48368_ar)
    t48370_lv = t43355_g(2)
    l48371_NUMERAL_tm = nothing
    l48372_BIT0_tm = nothing
    l48373_BIT1_tm = nothing
    l48374_zero_tm = nothing
    if (((t48370_lv) isa Application) && (((getfield((t48370_lv), :arg)) isa Application) && ((getfield((getfield((t48370_lv), :arg)), :arg)) isa Application)))
        l48371_NUMERAL_tm = getfield((t48370_lv), :fn)
        l48372_BIT0_tm = getfield((getfield((t48370_lv), :arg)), :fn)
        l48373_BIT1_tm = getfield((getfield((getfield((t48370_lv), :arg)), :arg)), :fn)
        l48374_zero_tm = getfield((getfield((getfield((t48370_lv), :arg)), :arg)), :arg)
    else
        throw(Match_failure("calc_num.ml", 222, 6))
    end
    t48375_ar = concl(t43805_g)
    t48376_ar = rand(t48375_ar)
    l48377_suc_tm = rator(t48376_ar)
    t48378_ar = t43355_g(1)
    l48379_one_tm = rand(t48378_ar)
    t48380_ar = concl(t43725_g)
    t48381_ar = ((t2146_g))(t48380_ar)
    t48382_ar = ml_snd(t48381_ar)
    t48383_ar = ((t5817_g))(t48382_ar)
    t48384_ar = rator(t48383_ar)
    l48385_add_tm = rator(t48384_ar)
    t48386_ar = concl(t43952_g)
    t48387_ar = ((t2146_g))(t48386_ar)
    t48388_ar = ml_snd(t48387_ar)
    t48389_ar = rand(t48388_ar)
    t48390_ar = rator(t48389_ar)
    l48391_mul_tm = rator(t48390_ar)
    t48392_ar = concl(t43952_g)
    t48393_ar = ((t2146_g))(t48392_ar)
    t48394_ar = ml_snd(t48393_ar)
    t48395_ar = ((t5817_g))(t48394_ar)
    t48396_ar = rator(t48395_ar)
    l48397_exp_tm = rator(t48396_ar)
    t48398_ar = concl(t43805_g)
    t48399_ar = rator(t48398_ar)
    l48400_eq_tm = rator(t48399_ar)
    l48401_num_0 = bn_num_of_int(0)
    l48402_num_1 = bn_num_of_int(1)
    l48403_num_2 = bn_num_of_int(2)
    l48404_a_tm = mk_var(("a", l48369_num_ty))
    l48405_b_tm = mk_var(("b", l48369_num_ty))
    l48406_c_tm = mk_var(("c", l48369_num_ty))
    l48407_d_tm = mk_var(("d", l48369_num_ty))
    l48408_e_tm = mk_var(("e", l48369_num_ty))
    l48409_h_tm = mk_var(("h", l48369_num_ty))
    l48410_l_tm = mk_var(("l", l48369_num_ty))
    l48411_m_tm = mk_var(("m", l48369_num_ty))
    l48412_n_tm = mk_var(("n", l48369_num_ty))
    l48413_p_tm = mk_var(("p", l48369_num_ty))
    l48414_ilist = PCons((l48372_BIT0_tm, l48372_BIT0_tm), PCons((l48373_BIT1_tm, l48373_BIT1_tm), PCons((l48374_zero_tm, l48374_zero_tm), PCons((l48377_suc_tm, l48377_suc_tm), PCons((l48385_add_tm, l48385_add_tm), PCons((l48391_mul_tm, l48391_mul_tm), PCons((l48397_exp_tm, l48397_exp_tm), PCons((l48400_eq_tm, l48400_eq_tm), PCons((l48371_NUMERAL_tm, l48371_NUMERAL_tm), PCons((l48404_a_tm, l48404_a_tm), PCons((l48405_b_tm, l48405_b_tm), PCons((l48406_c_tm, l48406_c_tm), PCons((l48407_d_tm, l48407_d_tm), PCons((l48408_e_tm, l48408_e_tm), PCons((l48409_h_tm, l48409_h_tm), PCons((l48410_l_tm, l48410_l_tm), PCons((l48411_m_tm, l48411_m_tm), PCons((l48412_n_tm, l48412_n_tm), PCons((l48413_p_tm, l48413_p_tm), NIL)))))))))))))))))))
    t48415_cell = MLRef(nothing)
    t48415_cell[] = (t48416_a) -> begin
    @nospecialize t48416_a
        t48417_scrut = t48416_a
        t48418_m = nothing
        t48419_md = false
        if !t48419_md
            if ((t48417_scrut) isa Variable)
                t48418_m = t1060_g(t48416_a, l48414_ilist, t48416_a)
                t48419_md = true
            elseif ((t48417_scrut) isa Constant)
                t48418_m = t1060_g(t48416_a, l48414_ilist, t48416_a)
                t48419_md = true
            end
        end
        if !t48419_md
            l48420_s = nothing
            l48421_t = nothing
            if ((t48417_scrut) isa Application)
                l48420_s = getfield((t48417_scrut), :fn)
                l48421_t = getfield((t48417_scrut), :arg)
                t48422_tp = ((t48415_cell[]))(l48421_t)
                t48423_tp = ((t48415_cell[]))(l48420_s)
                t48424_ar = (t48423_tp, t48422_tp)
                t48418_m = mk_comb(t48424_ar)
                t48419_md = true
            end
        end
        if !t48419_md
            if ((t48417_scrut) isa Abstraction)
                t48418_m = ml_failwith("replace")
                t48419_md = true
            end
        end
        if !t48419_md
            throw(Match_failure("calc_num.ml", 248, 6))
        end
    return t48418_m
end
    l48429_STANDARDIZE = (t48425_a) -> begin
    @nospecialize t48425_a
        t48426_ar = concl(t48425_a)
        l48427_tm_ = ((t48415_cell[]))(t48426_ar)
        t48428_ar = REFL(l48427_tm_)
    return EQ_MP(t48428_ar, t48425_a)
end
    t48430_ar = REFL(l48372_BIT0_tm)
    l48431_REFL_bit0 = ((l48429_STANDARDIZE))(t48430_ar)
    t48432_ar = REFL(l48373_BIT1_tm)
    l48433_REFL_bit1 = ((l48429_STANDARDIZE))(t48432_ar)
    l48435_AP_BIT0 = (t48434_a) -> begin
    @nospecialize t48434_a
    return MK_COMB((l48431_REFL_bit0, t48434_a))
end
    l48437_AP_BIT1 = (t48436_a) -> begin
    @nospecialize t48436_a
    return MK_COMB((l48433_REFL_bit1, t48436_a))
end
    l48441_QUICK_PROVE_HYP = (t48438_a) -> begin
    @nospecialize t48438_a
        return (t48439_a) -> begin
    @nospecialize t48439_a
            t48440_ar = DEDUCT_ANTISYM_RULE(t48438_a, t48439_a)
    return EQ_MP(t48440_ar, t48438_a)
end
end
    t48442_cell = MLRef(nothing)
    t48442_cell[] = (t48443_a) -> begin
    @nospecialize t48443_a
        t48444_scrut = t48443_a
        t48445_m = nothing
        t48446_md = false
        if !t48446_md
            l48447_t = nothing
            if (((t48444_scrut) isa Application) && (((getfield((t48444_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48444_scrut), :fn)), :name)), "BIT1"))))
                l48447_t = getfield((t48444_scrut), :arg)
                t48448_ar = ((t48442_cell[]))(l48447_t)
                t48449_ar = bn_mul_slash(l48403_num_2, t48448_ar)
                t48445_m = bn_add_slash(t48449_ar, l48402_num_1)
                t48446_md = true
            end
        end
        if !t48446_md
            l48450_t = nothing
            if (((t48444_scrut) isa Application) && (((getfield((t48444_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48444_scrut), :fn)), :name)), "BIT0"))))
                l48450_t = getfield((t48444_scrut), :arg)
                t48451_ar = ((t48442_cell[]))(l48450_t)
                t48445_m = bn_mul_slash(l48403_num_2, t48451_ar)
                t48446_md = true
            end
        end
        if !t48446_md
            if (((t48444_scrut) isa Constant) && (ml_equal((getfield((t48444_scrut), :name)), "_0")))
                t48445_m = l48401_num_0
                t48446_md = true
            end
        end
        if !t48446_md
            throw(Match_failure("calc_num.ml", 259, 4))
        end
    return t48445_m
end
    t48452_cell = MLRef(nothing)
    t48452_cell[] = (t48453_a) -> begin
    @nospecialize t48453_a
        return (t48454_a) -> begin
    @nospecialize t48454_a
            return (t48455_a) -> begin
    @nospecialize t48455_a
                t48456_scrut = t48455_a
                t48457_m = nothing
                t48458_md = false
                if !t48458_md
                    if (((t48456_scrut) isa Constant) && (ml_equal((getfield((t48456_scrut), :name)), "_0")))
                        t48457_m = (t48453_a, t48454_a)
                        t48458_md = true
                    end
                end
                if !t48458_md
                    l48459_t = nothing
                    if (((t48456_scrut) isa Application) && (((getfield((t48456_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48456_scrut), :fn)), :name)), "BIT0"))))
                        l48459_t = getfield((t48456_scrut), :arg)
                        t48460_ar = ml_iadd(t48454_a, 1)
                        t48457_m = ((((t48452_cell[]))(t48453_a))(t48460_ar))(l48459_t)
                        t48458_md = true
                    end
                end
                if !t48458_md
                    l48461_t = nothing
                    if (((t48456_scrut) isa Application) && (((getfield((t48456_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48456_scrut), :fn)), :name)), "BIT1"))))
                        l48461_t = getfield((t48456_scrut), :arg)
                        t48462_ar = ml_iadd(t48453_a, 1)
                        t48457_m = ((((t48452_cell[]))(t48462_ar))(t48454_a))(l48461_t)
                        t48458_md = true
                    end
                end
                if !t48458_md
                    t48457_m = ml_failwith("malformed numeral")
                    t48458_md = true
                end
                if !t48458_md
                    throw(Match_failure("calc_num.ml", 265, 6))
                end
    return t48457_m
end
end
end
    l48463_bitcounts = (((t48452_cell[]))(0))(0)
    t48464_cell = MLRef(nothing)
    t48464_cell[] = (t48465_a) -> begin
    @nospecialize t48465_a
        t48466_scrut = t48465_a
        t48467_m = nothing
        t48468_md = false
        if !t48468_md
            if (((t48466_scrut) isa Constant) && (ml_equal((getfield((t48466_scrut), :name)), "_0")))
                t48467_m = true
                t48468_md = true
            end
        end
        if !t48468_md
            l48469_t = nothing
            l48469_t = nothing
            if (((t48466_scrut) isa Application) && (((getfield((t48466_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48466_scrut), :fn)), :name)), "BIT0"))))
                l48469_t = getfield((t48466_scrut), :arg)
                t48467_m = ((t48464_cell[]))(l48469_t)
                t48468_md = true
            elseif (((t48466_scrut) isa Application) && (((getfield((t48466_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48466_scrut), :fn)), :name)), "BIT1"))))
                l48469_t = getfield((t48466_scrut), :arg)
                t48467_m = ((t48464_cell[]))(l48469_t)
                t48468_md = true
            end
        end
        if !t48468_md
            t48467_m = false
            t48468_md = true
        end
        if !t48468_md
            throw(Match_failure("calc_num.ml", 272, 4))
        end
    return t48467_m
end
    t48470_cell = MLRef(nothing)
    t48470_cell[] = (t48471_a) -> begin
    @nospecialize t48471_a
        return (t48472_a) -> begin
    @nospecialize t48472_a
            t48473_ifr = nothing
            if (ml_phys_eq(t48471_a, t48472_a))
                t48474_ifr = nothing
                if (((t48464_cell[]))(t48471_a))
                    t48474_ifr = 0
                else
                    t48474_ifr = ml_failwith("orderrelation")
                end
                t48473_ifr = t48474_ifr
            else
                t48475_scrut = (t48471_a, t48472_a)
                t48476_m = nothing
                t48477_md = false
                if !t48477_md
                    if ((((getfield((t48475_scrut), 1)) isa Constant) && (ml_equal((getfield((getfield((t48475_scrut), 1)), :name)), "_0"))) && (((getfield((t48475_scrut), 2)) isa Constant) && (ml_equal((getfield((getfield((t48475_scrut), 2)), :name)), "_0"))))
                        t48476_m = 0
                        t48477_md = true
                    end
                end
                if !t48477_md
                    if (((getfield((t48475_scrut), 1)) isa Constant) && (ml_equal((getfield((getfield((t48475_scrut), 1)), :name)), "_0")))
                        t48478_ifr = nothing
                        if (((t48464_cell[]))(t48472_a))
                            t48478_ifr = -1
                        else
                            t48478_ifr = ml_failwith("orderrelation")
                        end
                        t48476_m = t48478_ifr
                        t48477_md = true
                    end
                end
                if !t48477_md
                    if (((getfield((t48475_scrut), 2)) isa Constant) && (ml_equal((getfield((getfield((t48475_scrut), 2)), :name)), "_0")))
                        t48479_ifr = nothing
                        if (((t48464_cell[]))(t48472_a))
                            t48479_ifr = 1
                        else
                            t48479_ifr = ml_failwith("orderrelation")
                        end
                        t48476_m = t48479_ifr
                        t48477_md = true
                    end
                end
                if !t48477_md
                    l48480_mt = nothing
                    l48481_nt = nothing
                    l48480_mt = nothing
                    l48481_nt = nothing
                    if ((((getfield((t48475_scrut), 1)) isa Application) && (((getfield((getfield((t48475_scrut), 1)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48475_scrut), 1)), :fn)), :name)), "BIT0")))) && (((getfield((t48475_scrut), 2)) isa Application) && (((getfield((getfield((t48475_scrut), 2)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48475_scrut), 2)), :fn)), :name)), "BIT0")))))
                        l48480_mt = getfield((getfield((t48475_scrut), 1)), :arg)
                        l48481_nt = getfield((getfield((t48475_scrut), 2)), :arg)
                        t48476_m = (((t48470_cell[]))(l48480_mt))(l48481_nt)
                        t48477_md = true
                    elseif ((((getfield((t48475_scrut), 1)) isa Application) && (((getfield((getfield((t48475_scrut), 1)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48475_scrut), 1)), :fn)), :name)), "BIT1")))) && (((getfield((t48475_scrut), 2)) isa Application) && (((getfield((getfield((t48475_scrut), 2)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48475_scrut), 2)), :fn)), :name)), "BIT1")))))
                        l48480_mt = getfield((getfield((t48475_scrut), 1)), :arg)
                        l48481_nt = getfield((getfield((t48475_scrut), 2)), :arg)
                        t48476_m = (((t48470_cell[]))(l48480_mt))(l48481_nt)
                        t48477_md = true
                    end
                end
                if !t48477_md
                    l48482_mt = nothing
                    l48483_nt = nothing
                    if ((((getfield((t48475_scrut), 1)) isa Application) && (((getfield((getfield((t48475_scrut), 1)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48475_scrut), 1)), :fn)), :name)), "BIT0")))) && (((getfield((t48475_scrut), 2)) isa Application) && (((getfield((getfield((t48475_scrut), 2)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48475_scrut), 2)), :fn)), :name)), "BIT1")))))
                        l48482_mt = getfield((getfield((t48475_scrut), 1)), :arg)
                        l48483_nt = getfield((getfield((t48475_scrut), 2)), :arg)
                        t48484_ar = (((t48470_cell[]))(l48482_mt))(l48483_nt)
                        t48485_ifr = nothing
                        if (ml_gt(t48484_ar, 0))
                            t48485_ifr = 1
                        else
                            t48485_ifr = -1
                        end
                        t48476_m = t48485_ifr
                        t48477_md = true
                    end
                end
                if !t48477_md
                    l48486_mt = nothing
                    l48487_nt = nothing
                    if ((((getfield((t48475_scrut), 1)) isa Application) && (((getfield((getfield((t48475_scrut), 1)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48475_scrut), 1)), :fn)), :name)), "BIT1")))) && (((getfield((t48475_scrut), 2)) isa Application) && (((getfield((getfield((t48475_scrut), 2)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48475_scrut), 2)), :fn)), :name)), "BIT0")))))
                        l48486_mt = getfield((getfield((t48475_scrut), 1)), :arg)
                        l48487_nt = getfield((getfield((t48475_scrut), 2)), :arg)
                        t48488_ar = (((t48470_cell[]))(l48486_mt))(l48487_nt)
                        t48489_ifr = nothing
                        if (ml_lt(t48488_ar, 0))
                            t48489_ifr = -1
                        else
                            t48489_ifr = 1
                        end
                        t48476_m = t48489_ifr
                        t48477_md = true
                    end
                end
                if !t48477_md
                    throw(Match_failure("calc_num.ml", 280, 6))
                end
                t48473_ifr = t48476_m
            end
    return t48473_ifr
end
end
    l48492_doublebn = (t48490_a) -> begin
    @nospecialize t48490_a
        t48491_ifr = nothing
        if (ml_eq(t48490_a, l48374_zero_tm))
            t48491_ifr = t48490_a
        else
            t48491_ifr = mk_comb((l48372_BIT0_tm, t48490_a))
        end
    return t48491_ifr
end
    t48493_cell = MLRef(nothing)
    t48494_cell = MLRef(nothing)
    t48493_cell[] = (t48495_a) -> begin
    @nospecialize t48495_a
        return (t48496_a) -> begin
    @nospecialize t48496_a
            t48497_scrut = (t48495_a, t48496_a)
            t48498_m = nothing
            t48499_md = false
            if !t48499_md
                if (((getfield((t48497_scrut), 2)) isa Constant) && (ml_equal((getfield((getfield((t48497_scrut), 2)), :name)), "_0")))
                    t48498_m = t48495_a
                    t48499_md = true
                end
            end
            if !t48499_md
                l48500_mt = nothing
                l48501_nt = nothing
                if ((((getfield((t48497_scrut), 1)) isa Application) && (((getfield((getfield((t48497_scrut), 1)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48497_scrut), 1)), :fn)), :name)), "BIT0")))) && (((getfield((t48497_scrut), 2)) isa Application) && (((getfield((getfield((t48497_scrut), 2)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48497_scrut), 2)), :fn)), :name)), "BIT0")))))
                    l48500_mt = getfield((getfield((t48497_scrut), 1)), :arg)
                    l48501_nt = getfield((getfield((t48497_scrut), 2)), :arg)
                    t48502_ar = (((t48493_cell[]))(l48500_mt))(l48501_nt)
                    t48498_m = ((l48492_doublebn))(t48502_ar)
                    t48499_md = true
                end
            end
            if !t48499_md
                l48503_mt = nothing
                l48504_nt = nothing
                if ((((getfield((t48497_scrut), 1)) isa Application) && (((getfield((getfield((t48497_scrut), 1)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48497_scrut), 1)), :fn)), :name)), "BIT1")))) && (((getfield((t48497_scrut), 2)) isa Application) && (((getfield((getfield((t48497_scrut), 2)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48497_scrut), 2)), :fn)), :name)), "BIT1")))))
                    l48503_mt = getfield((getfield((t48497_scrut), 1)), :arg)
                    l48504_nt = getfield((getfield((t48497_scrut), 2)), :arg)
                    t48505_ar = (((t48493_cell[]))(l48503_mt))(l48504_nt)
                    t48498_m = ((l48492_doublebn))(t48505_ar)
                    t48499_md = true
                end
            end
            if !t48499_md
                l48506_mt = nothing
                l48507_nt = nothing
                if ((((getfield((t48497_scrut), 1)) isa Application) && (((getfield((getfield((t48497_scrut), 1)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48497_scrut), 1)), :fn)), :name)), "BIT1")))) && (((getfield((t48497_scrut), 2)) isa Application) && (((getfield((getfield((t48497_scrut), 2)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48497_scrut), 2)), :fn)), :name)), "BIT0")))))
                    l48506_mt = getfield((getfield((t48497_scrut), 1)), :arg)
                    l48507_nt = getfield((getfield((t48497_scrut), 2)), :arg)
                    t48508_tp = (((t48493_cell[]))(l48506_mt))(l48507_nt)
                    t48509_ar = (l48373_BIT1_tm, t48508_tp)
                    t48498_m = mk_comb(t48509_ar)
                    t48499_md = true
                end
            end
            if !t48499_md
                l48510_mt = nothing
                l48511_nt = nothing
                if ((((getfield((t48497_scrut), 1)) isa Application) && (((getfield((getfield((t48497_scrut), 1)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48497_scrut), 1)), :fn)), :name)), "BIT0")))) && (((getfield((t48497_scrut), 2)) isa Application) && (((getfield((getfield((t48497_scrut), 2)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48497_scrut), 2)), :fn)), :name)), "BIT1")))))
                    l48510_mt = getfield((getfield((t48497_scrut), 1)), :arg)
                    l48511_nt = getfield((getfield((t48497_scrut), 2)), :arg)
                    t48512_tp = (((t48494_cell[]))(l48510_mt))(l48511_nt)
                    t48513_ar = (l48373_BIT1_tm, t48512_tp)
                    t48498_m = mk_comb(t48513_ar)
                    t48499_md = true
                end
            end
            if !t48499_md
                t48498_m = ml_failwith("malformed numeral or wrong relation")
                t48499_md = true
            end
            if !t48499_md
                throw(Match_failure("calc_num.ml", 295, 4))
            end
    return t48498_m
end
end
    t48494_cell[] = (t48514_a) -> begin
    @nospecialize t48514_a
        return (t48515_a) -> begin
    @nospecialize t48515_a
            t48516_scrut = (t48514_a, t48515_a)
            t48517_m = nothing
            t48518_md = false
            if !t48518_md
                l48519_mt = nothing
                if ((((getfield((t48516_scrut), 1)) isa Application) && (((getfield((getfield((t48516_scrut), 1)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48516_scrut), 1)), :fn)), :name)), "BIT0")))) && (((getfield((t48516_scrut), 2)) isa Constant) && (ml_equal((getfield((getfield((t48516_scrut), 2)), :name)), "_0"))))
                    l48519_mt = getfield((getfield((t48516_scrut), 1)), :arg)
                    t48520_tp = (((t48494_cell[]))(l48519_mt))(t48515_a)
                    t48521_ar = (l48373_BIT1_tm, t48520_tp)
                    t48517_m = mk_comb(t48521_ar)
                    t48518_md = true
                end
            end
            if !t48518_md
                l48522_mt = nothing
                if ((((getfield((t48516_scrut), 1)) isa Application) && (((getfield((getfield((t48516_scrut), 1)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48516_scrut), 1)), :fn)), :name)), "BIT1")))) && (((getfield((t48516_scrut), 2)) isa Constant) && (ml_equal((getfield((getfield((t48516_scrut), 2)), :name)), "_0"))))
                    l48522_mt = getfield((getfield((t48516_scrut), 1)), :arg)
                    t48517_m = ((l48492_doublebn))(l48522_mt)
                    t48518_md = true
                end
            end
            if !t48518_md
                l48523_mt = nothing
                l48524_nt = nothing
                if ((((getfield((t48516_scrut), 1)) isa Application) && (((getfield((getfield((t48516_scrut), 1)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48516_scrut), 1)), :fn)), :name)), "BIT0")))) && (((getfield((t48516_scrut), 2)) isa Application) && (((getfield((getfield((t48516_scrut), 2)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48516_scrut), 2)), :fn)), :name)), "BIT0")))))
                    l48523_mt = getfield((getfield((t48516_scrut), 1)), :arg)
                    l48524_nt = getfield((getfield((t48516_scrut), 2)), :arg)
                    t48525_tp = (((t48494_cell[]))(l48523_mt))(l48524_nt)
                    t48526_ar = (l48373_BIT1_tm, t48525_tp)
                    t48517_m = mk_comb(t48526_ar)
                    t48518_md = true
                end
            end
            if !t48518_md
                l48527_mt = nothing
                l48528_nt = nothing
                if ((((getfield((t48516_scrut), 1)) isa Application) && (((getfield((getfield((t48516_scrut), 1)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48516_scrut), 1)), :fn)), :name)), "BIT1")))) && (((getfield((t48516_scrut), 2)) isa Application) && (((getfield((getfield((t48516_scrut), 2)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48516_scrut), 2)), :fn)), :name)), "BIT1")))))
                    l48527_mt = getfield((getfield((t48516_scrut), 1)), :arg)
                    l48528_nt = getfield((getfield((t48516_scrut), 2)), :arg)
                    t48529_tp = (((t48494_cell[]))(l48527_mt))(l48528_nt)
                    t48530_ar = (l48373_BIT1_tm, t48529_tp)
                    t48517_m = mk_comb(t48530_ar)
                    t48518_md = true
                end
            end
            if !t48518_md
                l48531_mt = nothing
                l48532_nt = nothing
                if ((((getfield((t48516_scrut), 1)) isa Application) && (((getfield((getfield((t48516_scrut), 1)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48516_scrut), 1)), :fn)), :name)), "BIT1")))) && (((getfield((t48516_scrut), 2)) isa Application) && (((getfield((getfield((t48516_scrut), 2)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48516_scrut), 2)), :fn)), :name)), "BIT0")))))
                    l48531_mt = getfield((getfield((t48516_scrut), 1)), :arg)
                    l48532_nt = getfield((getfield((t48516_scrut), 2)), :arg)
                    t48533_ar = (((t48493_cell[]))(l48531_mt))(l48532_nt)
                    t48517_m = ((l48492_doublebn))(t48533_ar)
                    t48518_md = true
                end
            end
            if !t48518_md
                l48534_mt = nothing
                l48535_nt = nothing
                if ((((getfield((t48516_scrut), 1)) isa Application) && (((getfield((getfield((t48516_scrut), 1)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48516_scrut), 1)), :fn)), :name)), "BIT0")))) && (((getfield((t48516_scrut), 2)) isa Application) && (((getfield((getfield((t48516_scrut), 2)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48516_scrut), 2)), :fn)), :name)), "BIT1")))))
                    l48534_mt = getfield((getfield((t48516_scrut), 1)), :arg)
                    l48535_nt = getfield((getfield((t48516_scrut), 2)), :arg)
                    t48536_ar = (((t48494_cell[]))(l48534_mt))(l48535_nt)
                    t48517_m = ((l48492_doublebn))(t48536_ar)
                    t48518_md = true
                end
            end
            if !t48518_md
                t48517_m = ml_failwith("malformed numeral or wrong relation")
                t48518_md = true
            end
            if !t48518_md
                throw(Match_failure("calc_num.ml", 307, 4))
            end
    return t48517_m
end
end
    l48557_topsplit = (t48537_a) -> begin
    @nospecialize t48537_a
        t48538_scrut = t48537_a
        t48539_m = nothing
        t48540_md = false
        if !t48540_md
            if (((t48538_scrut) isa Constant) && (ml_equal((getfield((t48538_scrut), :name)), "_0")))
                t48539_m = (0, l48374_zero_tm)
                t48540_md = true
            end
        end
        if !t48540_md
            if (((t48538_scrut) isa Application) && ((((getfield((t48538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :fn)), :name)), "BIT1"))) && (((getfield((t48538_scrut), :arg)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :arg)), :name)), "_0")))))
                t48539_m = (1, l48374_zero_tm)
                t48540_md = true
            end
        end
        if !t48540_md
            if (((t48538_scrut) isa Application) && ((((getfield((t48538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :fn)), :name)), "BIT0"))) && (((getfield((t48538_scrut), :arg)) isa Application) && ((((getfield((getfield((t48538_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((t48538_scrut), :arg)), :arg)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :name)), "_0")))))))
                t48539_m = (2, l48374_zero_tm)
                t48540_md = true
            end
        end
        if !t48540_md
            if (((t48538_scrut) isa Application) && ((((getfield((t48538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :fn)), :name)), "BIT1"))) && (((getfield((t48538_scrut), :arg)) isa Application) && ((((getfield((getfield((t48538_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((t48538_scrut), :arg)), :arg)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :name)), "_0")))))))
                t48539_m = (3, l48374_zero_tm)
                t48540_md = true
            end
        end
        if !t48540_md
            if (((t48538_scrut) isa Application) && ((((getfield((t48538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :fn)), :name)), "BIT0"))) && (((getfield((t48538_scrut), :arg)) isa Application) && ((((getfield((getfield((t48538_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :fn)), :name)), "BIT0"))) && (((getfield((getfield((t48538_scrut), :arg)), :arg)) isa Application) && ((((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :name)), "_0")))))))))
                t48539_m = (4, l48374_zero_tm)
                t48540_md = true
            end
        end
        if !t48540_md
            if (((t48538_scrut) isa Application) && ((((getfield((t48538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :fn)), :name)), "BIT1"))) && (((getfield((t48538_scrut), :arg)) isa Application) && ((((getfield((getfield((t48538_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :fn)), :name)), "BIT0"))) && (((getfield((getfield((t48538_scrut), :arg)), :arg)) isa Application) && ((((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :name)), "_0")))))))))
                t48539_m = (5, l48374_zero_tm)
                t48540_md = true
            end
        end
        if !t48540_md
            if (((t48538_scrut) isa Application) && ((((getfield((t48538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :fn)), :name)), "BIT0"))) && (((getfield((t48538_scrut), :arg)) isa Application) && ((((getfield((getfield((t48538_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((t48538_scrut), :arg)), :arg)) isa Application) && ((((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :name)), "_0")))))))))
                t48539_m = (6, l48374_zero_tm)
                t48540_md = true
            end
        end
        if !t48540_md
            if (((t48538_scrut) isa Application) && ((((getfield((t48538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :fn)), :name)), "BIT1"))) && (((getfield((t48538_scrut), :arg)) isa Application) && ((((getfield((getfield((t48538_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((t48538_scrut), :arg)), :arg)) isa Application) && ((((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :name)), "_0")))))))))
                t48539_m = (7, l48374_zero_tm)
                t48540_md = true
            end
        end
        if !t48540_md
            l48541_n = nothing
            if (((t48538_scrut) isa Application) && ((((getfield((t48538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :fn)), :name)), "BIT0"))) && (((getfield((t48538_scrut), :arg)) isa Application) && ((((getfield((getfield((t48538_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :fn)), :name)), "BIT0"))) && (((getfield((getfield((t48538_scrut), :arg)), :arg)) isa Application) && ((((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)), :name)), "BIT0"))) && (((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)) isa Application) && (((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)), :name)), "BIT0"))))))))))
                l48541_n = getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :arg)
                t48539_m = (0, l48541_n)
                t48540_md = true
            end
        end
        if !t48540_md
            l48542_n = nothing
            if (((t48538_scrut) isa Application) && ((((getfield((t48538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :fn)), :name)), "BIT1"))) && (((getfield((t48538_scrut), :arg)) isa Application) && ((((getfield((getfield((t48538_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :fn)), :name)), "BIT0"))) && (((getfield((getfield((t48538_scrut), :arg)), :arg)) isa Application) && ((((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)), :name)), "BIT0"))) && (((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)) isa Application) && (((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)), :name)), "BIT0"))))))))))
                l48542_n = getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :arg)
                t48539_m = (1, l48542_n)
                t48540_md = true
            end
        end
        if !t48540_md
            l48543_n = nothing
            if (((t48538_scrut) isa Application) && ((((getfield((t48538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :fn)), :name)), "BIT0"))) && (((getfield((t48538_scrut), :arg)) isa Application) && ((((getfield((getfield((t48538_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((t48538_scrut), :arg)), :arg)) isa Application) && ((((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)), :name)), "BIT0"))) && (((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)) isa Application) && (((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)), :name)), "BIT0"))))))))))
                l48543_n = getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :arg)
                t48539_m = (2, l48543_n)
                t48540_md = true
            end
        end
        if !t48540_md
            l48544_n = nothing
            if (((t48538_scrut) isa Application) && ((((getfield((t48538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :fn)), :name)), "BIT1"))) && (((getfield((t48538_scrut), :arg)) isa Application) && ((((getfield((getfield((t48538_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((t48538_scrut), :arg)), :arg)) isa Application) && ((((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)), :name)), "BIT0"))) && (((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)) isa Application) && (((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)), :name)), "BIT0"))))))))))
                l48544_n = getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :arg)
                t48539_m = (3, l48544_n)
                t48540_md = true
            end
        end
        if !t48540_md
            l48545_n = nothing
            if (((t48538_scrut) isa Application) && ((((getfield((t48538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :fn)), :name)), "BIT0"))) && (((getfield((t48538_scrut), :arg)) isa Application) && ((((getfield((getfield((t48538_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :fn)), :name)), "BIT0"))) && (((getfield((getfield((t48538_scrut), :arg)), :arg)) isa Application) && ((((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)) isa Application) && (((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)), :name)), "BIT0"))))))))))
                l48545_n = getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :arg)
                t48539_m = (4, l48545_n)
                t48540_md = true
            end
        end
        if !t48540_md
            l48546_n = nothing
            if (((t48538_scrut) isa Application) && ((((getfield((t48538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :fn)), :name)), "BIT1"))) && (((getfield((t48538_scrut), :arg)) isa Application) && ((((getfield((getfield((t48538_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :fn)), :name)), "BIT0"))) && (((getfield((getfield((t48538_scrut), :arg)), :arg)) isa Application) && ((((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)) isa Application) && (((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)), :name)), "BIT0"))))))))))
                l48546_n = getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :arg)
                t48539_m = (5, l48546_n)
                t48540_md = true
            end
        end
        if !t48540_md
            l48547_n = nothing
            if (((t48538_scrut) isa Application) && ((((getfield((t48538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :fn)), :name)), "BIT0"))) && (((getfield((t48538_scrut), :arg)) isa Application) && ((((getfield((getfield((t48538_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((t48538_scrut), :arg)), :arg)) isa Application) && ((((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)) isa Application) && (((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)), :name)), "BIT0"))))))))))
                l48547_n = getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :arg)
                t48539_m = (6, l48547_n)
                t48540_md = true
            end
        end
        if !t48540_md
            l48548_n = nothing
            if (((t48538_scrut) isa Application) && ((((getfield((t48538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :fn)), :name)), "BIT1"))) && (((getfield((t48538_scrut), :arg)) isa Application) && ((((getfield((getfield((t48538_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((t48538_scrut), :arg)), :arg)) isa Application) && ((((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)) isa Application) && (((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)), :name)), "BIT0"))))))))))
                l48548_n = getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :arg)
                t48539_m = (7, l48548_n)
                t48540_md = true
            end
        end
        if !t48540_md
            l48549_n = nothing
            if (((t48538_scrut) isa Application) && ((((getfield((t48538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :fn)), :name)), "BIT0"))) && (((getfield((t48538_scrut), :arg)) isa Application) && ((((getfield((getfield((t48538_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :fn)), :name)), "BIT0"))) && (((getfield((getfield((t48538_scrut), :arg)), :arg)) isa Application) && ((((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)), :name)), "BIT0"))) && (((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)) isa Application) && (((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)), :name)), "BIT1"))))))))))
                l48549_n = getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :arg)
                t48539_m = (8, l48549_n)
                t48540_md = true
            end
        end
        if !t48540_md
            l48550_n = nothing
            if (((t48538_scrut) isa Application) && ((((getfield((t48538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :fn)), :name)), "BIT1"))) && (((getfield((t48538_scrut), :arg)) isa Application) && ((((getfield((getfield((t48538_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :fn)), :name)), "BIT0"))) && (((getfield((getfield((t48538_scrut), :arg)), :arg)) isa Application) && ((((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)), :name)), "BIT0"))) && (((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)) isa Application) && (((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)), :name)), "BIT1"))))))))))
                l48550_n = getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :arg)
                t48539_m = (9, l48550_n)
                t48540_md = true
            end
        end
        if !t48540_md
            l48551_n = nothing
            if (((t48538_scrut) isa Application) && ((((getfield((t48538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :fn)), :name)), "BIT0"))) && (((getfield((t48538_scrut), :arg)) isa Application) && ((((getfield((getfield((t48538_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((t48538_scrut), :arg)), :arg)) isa Application) && ((((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)), :name)), "BIT0"))) && (((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)) isa Application) && (((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)), :name)), "BIT1"))))))))))
                l48551_n = getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :arg)
                t48539_m = (10, l48551_n)
                t48540_md = true
            end
        end
        if !t48540_md
            l48552_n = nothing
            if (((t48538_scrut) isa Application) && ((((getfield((t48538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :fn)), :name)), "BIT1"))) && (((getfield((t48538_scrut), :arg)) isa Application) && ((((getfield((getfield((t48538_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((t48538_scrut), :arg)), :arg)) isa Application) && ((((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)), :name)), "BIT0"))) && (((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)) isa Application) && (((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)), :name)), "BIT1"))))))))))
                l48552_n = getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :arg)
                t48539_m = (11, l48552_n)
                t48540_md = true
            end
        end
        if !t48540_md
            l48553_n = nothing
            if (((t48538_scrut) isa Application) && ((((getfield((t48538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :fn)), :name)), "BIT0"))) && (((getfield((t48538_scrut), :arg)) isa Application) && ((((getfield((getfield((t48538_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :fn)), :name)), "BIT0"))) && (((getfield((getfield((t48538_scrut), :arg)), :arg)) isa Application) && ((((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)) isa Application) && (((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)), :name)), "BIT1"))))))))))
                l48553_n = getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :arg)
                t48539_m = (12, l48553_n)
                t48540_md = true
            end
        end
        if !t48540_md
            l48554_n = nothing
            if (((t48538_scrut) isa Application) && ((((getfield((t48538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :fn)), :name)), "BIT1"))) && (((getfield((t48538_scrut), :arg)) isa Application) && ((((getfield((getfield((t48538_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :fn)), :name)), "BIT0"))) && (((getfield((getfield((t48538_scrut), :arg)), :arg)) isa Application) && ((((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)) isa Application) && (((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)), :name)), "BIT1"))))))))))
                l48554_n = getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :arg)
                t48539_m = (13, l48554_n)
                t48540_md = true
            end
        end
        if !t48540_md
            l48555_n = nothing
            if (((t48538_scrut) isa Application) && ((((getfield((t48538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :fn)), :name)), "BIT0"))) && (((getfield((t48538_scrut), :arg)) isa Application) && ((((getfield((getfield((t48538_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((t48538_scrut), :arg)), :arg)) isa Application) && ((((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)) isa Application) && (((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)), :name)), "BIT1"))))))))))
                l48555_n = getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :arg)
                t48539_m = (14, l48555_n)
                t48540_md = true
            end
        end
        if !t48540_md
            l48556_n = nothing
            if (((t48538_scrut) isa Application) && ((((getfield((t48538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48538_scrut), :fn)), :name)), "BIT1"))) && (((getfield((t48538_scrut), :arg)) isa Application) && ((((getfield((getfield((t48538_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t48538_scrut), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((t48538_scrut), :arg)), :arg)) isa Application) && ((((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)) isa Application) && (((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :fn)), :name)), "BIT1"))))))))))
                l48556_n = getfield((getfield((getfield((getfield((t48538_scrut), :arg)), :arg)), :arg)), :arg)
                t48539_m = (15, l48556_n)
                t48540_md = true
            end
        end
        if !t48540_md
            t48539_m = ml_failwith("malformed numeral")
            t48540_md = true
        end
        if !t48540_md
            throw(Match_failure("calc_num.ml", 322, 4))
        end
    return t48539_m
end
    t48558_cell = MLRef(nothing)
    t48558_cell[] = (t48559_a) -> begin
    @nospecialize t48559_a
        return (t48560_a) -> begin
    @nospecialize t48560_a
            t48561_ifr = nothing
            if (ml_eq(t48559_a, 0))
                t48561_ifr = t48560_a
            else
                t48562_ar = ml_idiv(t48559_a, 2)
                l48563_t = (((t48558_cell[]))(t48562_ar))(t48560_a)
                t48564_ar = ml_imod(t48559_a, 2)
                t48565_ifr = nothing
                if (ml_eq(t48564_ar, 1))
                    t48565_ifr = mk_comb((l48373_BIT1_tm, l48563_t))
                else
                    t48565_ifr = mk_comb((l48372_BIT0_tm, l48563_t))
                end
                t48561_ifr = t48565_ifr
            end
    return t48561_ifr
end
end
    l48580_bases = (t48566_a) -> begin
    @nospecialize t48566_a
        t48567_ar = t584_g(8, 15)
        l48569_part2 = (((t339_g))((t48568_a) -> begin
    @nospecialize t48568_a
    return (((t48558_cell[]))(t48568_a))(t48566_a)
end))(t48567_ar)
        t48570_tp = mk_comb((l48373_BIT1_tm, t48566_a))
        t48571_tp = mk_comb((l48372_BIT0_tm, t48566_a))
        t48572_c = (t48571_tp, t48570_tp)
        t48573_ar = PCons(t48572_c, NIL)
        t48574_ar = ((t1894_g))(t48573_ar)
        l48575_part1 = (((t339_g))(t48574_ar))(l48569_part2)
        t48576_ar = t584_g(0, 15)
        l48578_part0 = (((t339_g))((t48577_a) -> begin
    @nospecialize t48577_a
    return (((t48558_cell[]))(t48577_a))(l48374_zero_tm)
end))(t48576_ar)
        t48579_ar = ml_append_list(l48575_part1, l48569_part2)
    return ml_append_list(l48578_part0, t48579_ar)
end
    t48581_ar = ((l48580_bases))(l48412_n_tm)
    t48582_ar = ((l48580_bases))(l48411_m_tm)
    l48587_starts = t988_g((t48583_a) -> begin
    @nospecialize t48583_a
        return (t48584_a) -> begin
    @nospecialize t48584_a
            t48585_tp = mk_comb((l48385_add_tm, t48583_a))
            t48586_ar = (t48585_tp, t48584_a)
    return mk_comb(t48586_ar)
end
end, t48582_ar, t48581_ar)
    t48588_ar = t11320_g(PCons(t42965_g, PCons(t43869_g, PCons(t48297_g, NIL))))
    t48589_c = ((t6377_g))(t43893_g)
    t48590_ar = PCons(t48589_c, NIL)
    t48591_ar = t11320_g(t48590_ar)
    t48592_ar = t11320_g(PCons(t43781_g, PCons(t43786_g, NIL)))
    t48593_ar = (((t8548_g))(t48592_ar))(t48591_ar)
    t48594_tp = (((t8548_g))(t48593_ar))(t48588_ar)
    t48595_tp = t5809_g("(BIT0 m = BIT0 n <=> m = n) /\\\n       (BIT1 m = BIT1 n <=> m = n)")
    t48596_ar = (t48595_tp, t48594_tp)
    l48597_BITS_INJ = t301_g(l48429_STANDARDIZE, t9927_g, t48596_ar)
    t48598_ar = t5809_g("m + _0 = m /\\ _0 + n = n")
    t48599_ar = ((t17440_g))(PCons(t43165_g, PCons(t43735_g, NIL)))
    l48600_ARITH_0 = t301_g(l48429_STANDARDIZE, t48599_ar, t48598_ar)
    t48601_tp = t5809_g("SUC n")
    t48602_tp = t5809_g("SUC(_0 + n)")
    t48603_c = (t48602_tp, t48601_tp)
    t48604_c = PCons(t48603_c, NIL)
    t48605_tp = t5809_g("SUC m")
    t48606_tp = t5809_g("SUC(m + _0)")
    t48607_c = (t48606_tp, t48605_tp)
    t48608_ar = PCons(t48607_c, t48604_c)
    l48609_patadj = ((t1894_g))(t48608_ar)
    l48636_mkclauses = (t48610_a) -> begin
    @nospecialize t48610_a
        return (t48611_a) -> begin
    @nospecialize t48611_a
            t48612_ifr = nothing
            if (t48610_a)
                t48612_ifr = mk_comb((l48377_suc_tm, t48611_a))
            else
                t48612_ifr = t48611_a
            end
            l48613_tm = t48612_ifr
            l48614_th1 = (((t11251_g))(PCons(t48143_g, PCons(t48115_g, PCons(l48600_ARITH_0, NIL)))))(l48613_tm)
            t48615_ar = concl(l48614_th1)
            t48616_ar = rand(t48615_ar)
            l48617_tm1 = ((l48609_patadj))(t48616_ar)
            t48618_ar = t2027_g(l48385_add_tm, l48617_tm1)
            t48619_ifr = nothing
            if (ml_not(t48618_ar))
                t48620_ifr = nothing
                if (t2027_g(l48411_m_tm, l48617_tm1))
                    t48620_ifr = 0
                else
                    t48620_ifr = 1
                end
                t48621_tp = t48620_ifr
                t48619_ifr = (l48614_th1, t48621_tp)
            else
                t48622_ar = rand(l48617_tm1)
                t48623_ar = rand(t48622_ar)
                t48624_ar = rand(t48623_ar)
                l48625_ptm = rand(t48624_ar)
                t48626_tp = (((t1894_g))(PCons((l48413_p_tm, l48625_ptm), NIL)))(l48617_tm1)
                t48627_ar = (l48613_tm, t48626_tp)
                t48628_tp = mk_eq(t48627_ar)
                t48629_tp = mk_eq((l48625_ptm, l48413_p_tm))
                t48630_ar = (t48629_tp, t48628_tp)
                l48631_tmc = mk_eq(t48630_ar)
                t48632_ifr = nothing
                if (t2027_g(l48377_suc_tm, l48617_tm1))
                    t48632_ifr = 3
                else
                    t48632_ifr = 2
                end
                t48633_tp = t48632_ifr
                t48634_ar = (((t11253_g))(PCons(t48143_g, PCons(t48115_g, PCons(l48600_ARITH_0, PCons(l48597_BITS_INJ, NIL))))))(l48631_tmc)
                t48635_tp = t6484_g(t48634_ar)
                t48619_ifr = (t48635_tp, t48633_tp)
            end
    return t48619_ifr
end
end
    t48637_ar = ((l48636_mkclauses))(false)
    t48638_ar = (((t339_g))(t48637_ar))(l48587_starts)
    t48639_lv = t855_g(t48638_ar)
    l48640_l1 = getfield((t48639_lv), 1)
    l48641_l2 = getfield((t48639_lv), 2)
    t48642_tp = ml_array_of_list(l48641_l2)
    t48643_ar = (((t339_g))(l48429_STANDARDIZE))(l48640_l1)
    t48644_tp = ml_array_of_list(t48643_ar)
    t48645_lv = (t48644_tp, t48642_tp)
    l48646_add_clauses = getfield((t48645_lv), 1)
    l48647_add_flags = getfield((t48645_lv), 2)
    t48648_ar = ((l48636_mkclauses))(true)
    t48649_ar = (((t339_g))(t48648_ar))(l48587_starts)
    t48650_lv = t855_g(t48649_ar)
    l48651_l1 = getfield((t48650_lv), 1)
    l48652_l2 = getfield((t48650_lv), 2)
    t48653_tp = ml_array_of_list(l48652_l2)
    t48654_ar = (((t339_g))(l48429_STANDARDIZE))(l48651_l1)
    t48655_tp = ml_array_of_list(t48654_ar)
    t48656_lv = (t48655_tp, t48653_tp)
    l48657_adc_clauses = getfield((t48656_lv), 1)
    l48658_adc_flags = getfield((t48656_lv), 2)
    t48659_cell = MLRef(nothing)
    t48660_cell = MLRef(nothing)
    t48659_cell[] = (t48661_a) -> begin
    @nospecialize t48661_a
        return (t48662_a) -> begin
    @nospecialize t48662_a
            t48663_lv = ((l48557_topsplit))(t48661_a)
            l48664_m_lo = getfield((t48663_lv), 1)
            l48665_m_hi = getfield((t48663_lv), 2)
            t48666_lv = ((l48557_topsplit))(t48662_a)
            l48667_n_lo = getfield((t48666_lv), 1)
            l48668_n_hi = getfield((t48666_lv), 2)
            t48669_ifr = nothing
            if (ml_eq(l48665_m_hi, l48374_zero_tm))
                t48669_ifr = l48664_m_lo
            else
                t48669_ifr = ml_iadd(l48664_m_lo, 16)
            end
            l48670_m_ind = t48669_ifr
            t48671_ifr = nothing
            if (ml_eq(l48668_n_hi, l48374_zero_tm))
                t48671_ifr = l48667_n_lo
            else
                t48671_ifr = ml_iadd(l48667_n_lo, 16)
            end
            l48672_n_ind = t48671_ifr
            t48673_ar = ml_imul(32, l48670_m_ind)
            l48674_ind = ml_iadd(t48673_ar, l48672_n_ind)
            l48675_th1 = ml_array_get(l48646_add_clauses, l48674_ind)
            l48676_fl = ml_array_get(l48647_add_flags, l48674_ind)
            t48677_scrut = l48676_fl
            t48678_m = nothing
            t48679_md = false
            if !t48679_md
                if (ml_equal((t48677_scrut), 0))
                    t48678_m = INST(PCons((l48665_m_hi, l48411_m_tm), NIL), l48675_th1)
                    t48679_md = true
                end
            end
            if !t48679_md
                if (ml_equal((t48677_scrut), 1))
                    t48678_m = INST(PCons((l48668_n_hi, l48412_n_tm), NIL), l48675_th1)
                    t48679_md = true
                end
            end
            if !t48679_md
                if (ml_equal((t48677_scrut), 2))
                    l48680_th2 = (((t48659_cell[]))(l48665_m_hi))(l48668_n_hi)
                    t48681_scrut = concl(l48680_th2)
                    t48682_m = nothing
                    t48683_md = false
                    if !t48683_md
                        l48684_ptm = nothing
                        if ((t48681_scrut) isa Application)
                            l48684_ptm = getfield((t48681_scrut), :arg)
                            l48685_th3 = INST(PCons((l48665_m_hi, l48411_m_tm), PCons((l48668_n_hi, l48412_n_tm), PCons((l48684_ptm, l48413_p_tm), NIL))), l48675_th1)
                            t48682_m = EQ_MP(l48685_th3, l48680_th2)
                            t48683_md = true
                        end
                    end
                    if !t48683_md
                        throw(Match_failure("calc_num.ml", 399, 13))
                    end
                    t48678_m = t48682_m
                    t48679_md = true
                end
            end
            if !t48679_md
                if (ml_equal((t48677_scrut), 3))
                    l48686_th2 = (((t48660_cell[]))(l48665_m_hi))(l48668_n_hi)
                    t48687_scrut = concl(l48686_th2)
                    t48688_m = nothing
                    t48689_md = false
                    if !t48689_md
                        l48690_ptm = nothing
                        if ((t48687_scrut) isa Application)
                            l48690_ptm = getfield((t48687_scrut), :arg)
                            l48691_th3 = INST(PCons((l48665_m_hi, l48411_m_tm), PCons((l48668_n_hi, l48412_n_tm), PCons((l48690_ptm, l48413_p_tm), NIL))), l48675_th1)
                            t48688_m = EQ_MP(l48691_th3, l48686_th2)
                            t48689_md = true
                        end
                    end
                    if !t48689_md
                        throw(Match_failure("calc_num.ml", 403, 13))
                    end
                    t48678_m = t48688_m
                    t48679_md = true
                end
            end
            if !t48679_md
                throw(Match_failure("calc_num.ml", 395, 6))
            end
    return t48678_m
end
end
    t48660_cell[] = (t48692_a) -> begin
    @nospecialize t48692_a
        return (t48693_a) -> begin
    @nospecialize t48693_a
            t48694_lv = ((l48557_topsplit))(t48692_a)
            l48695_m_lo = getfield((t48694_lv), 1)
            l48696_m_hi = getfield((t48694_lv), 2)
            t48697_lv = ((l48557_topsplit))(t48693_a)
            l48698_n_lo = getfield((t48697_lv), 1)
            l48699_n_hi = getfield((t48697_lv), 2)
            t48700_ifr = nothing
            if (ml_eq(l48696_m_hi, l48374_zero_tm))
                t48700_ifr = l48695_m_lo
            else
                t48700_ifr = ml_iadd(l48695_m_lo, 16)
            end
            l48701_m_ind = t48700_ifr
            t48702_ifr = nothing
            if (ml_eq(l48699_n_hi, l48374_zero_tm))
                t48702_ifr = l48698_n_lo
            else
                t48702_ifr = ml_iadd(l48698_n_lo, 16)
            end
            l48703_n_ind = t48702_ifr
            t48704_ar = ml_imul(32, l48701_m_ind)
            l48705_ind = ml_iadd(t48704_ar, l48703_n_ind)
            l48706_th1 = ml_array_get(l48657_adc_clauses, l48705_ind)
            l48707_fl = ml_array_get(l48658_adc_flags, l48705_ind)
            t48708_scrut = l48707_fl
            t48709_m = nothing
            t48710_md = false
            if !t48710_md
                if (ml_equal((t48708_scrut), 0))
                    t48709_m = INST(PCons((l48696_m_hi, l48411_m_tm), NIL), l48706_th1)
                    t48710_md = true
                end
            end
            if !t48710_md
                if (ml_equal((t48708_scrut), 1))
                    t48709_m = INST(PCons((l48699_n_hi, l48412_n_tm), NIL), l48706_th1)
                    t48710_md = true
                end
            end
            if !t48710_md
                if (ml_equal((t48708_scrut), 2))
                    l48711_th2 = (((t48659_cell[]))(l48696_m_hi))(l48699_n_hi)
                    t48712_scrut = concl(l48711_th2)
                    t48713_m = nothing
                    t48714_md = false
                    if !t48714_md
                        l48715_ptm = nothing
                        if ((t48712_scrut) isa Application)
                            l48715_ptm = getfield((t48712_scrut), :arg)
                            l48716_th3 = INST(PCons((l48696_m_hi, l48411_m_tm), PCons((l48699_n_hi, l48412_n_tm), PCons((l48715_ptm, l48413_p_tm), NIL))), l48706_th1)
                            t48713_m = EQ_MP(l48716_th3, l48711_th2)
                            t48714_md = true
                        end
                    end
                    if !t48714_md
                        throw(Match_failure("calc_num.ml", 418, 13))
                    end
                    t48709_m = t48713_m
                    t48710_md = true
                end
            end
            if !t48710_md
                if (ml_equal((t48708_scrut), 3))
                    l48717_th2 = (((t48660_cell[]))(l48696_m_hi))(l48699_n_hi)
                    t48718_scrut = concl(l48717_th2)
                    t48719_m = nothing
                    t48720_md = false
                    if !t48720_md
                        l48721_ptm = nothing
                        if ((t48718_scrut) isa Application)
                            l48721_ptm = getfield((t48718_scrut), :arg)
                            l48722_th3 = INST(PCons((l48696_m_hi, l48411_m_tm), PCons((l48699_n_hi, l48412_n_tm), PCons((l48721_ptm, l48413_p_tm), NIL))), l48706_th1)
                            t48719_m = EQ_MP(l48722_th3, l48717_th2)
                            t48720_md = true
                        end
                    end
                    if !t48720_md
                        throw(Match_failure("calc_num.ml", 422, 13))
                    end
                    t48709_m = t48719_m
                    t48710_md = true
                end
            end
            if !t48710_md
                throw(Match_failure("calc_num.ml", 414, 6))
            end
    return t48709_m
end
end
    t48723_lv = (t48659_cell[], t48660_cell[])
    l48724_NUM_ADD_RULE = getfield((t48723_lv), 1)
    l48725_NUM_ADC_RULE = getfield((t48723_lv), 2)
    t48726_ar = t11320_g(PCons(t43869_g, PCons(t48297_g, NIL)))
    t48727_c = ((t6377_g))(t43842_g)
    t48728_c = PCons(t48727_c, NIL)
    t48729_c = ((t6377_g))(t43854_g)
    t48730_c = PCons(t48729_c, t48728_c)
    t48731_c = ((t6377_g))(t43893_g)
    t48732_ar = PCons(t48731_c, t48730_c)
    t48733_ar = t11320_g(t48732_ar)
    t48734_ar = t11320_g(PCons(t43781_g, PCons(t43786_g, NIL)))
    t48735_ar = (((t8548_g))(t48734_ar))(t48733_ar)
    t48736_tp = (((t8548_g))(t48735_ar))(t48726_ar)
    t48737_tp = t5809_g("(n = a + p * b <=> BIT0 n = BIT0 a + BIT0 p * b)")
    t48738_ar = (t48737_tp, t48736_tp)
    l48739_pth_0 = t301_g(l48429_STANDARDIZE, t9927_g, t48738_ar)
    t48740_c = ((t6377_g))(t43854_g)
    t48741_ar = PCons(t48740_c, PCons(t43869_g, PCons(t48297_g, NIL)))
    t48742_ar = t11320_g(t48741_ar)
    t48743_c = ((t6377_g))(t43893_g)
    t48744_c = PCons(t48743_c, NIL)
    t48745_ar = PCons(t43735_g, t48744_c)
    t48746_ar = t11320_g(t48745_ar)
    t48747_ar = t11320_g(PCons(t43786_g, PCons(t43781_g, NIL)))
    t48748_ar = t5809_g("_0")
    t48749_ar = (((t6794_g))(t48748_ar))(t43165_g)
    t48750_ar = t5870_g(t48749_ar)
    t48751_ar = t8981_g(t48750_ar)
    t48752_ar = (((t8548_g))(t48751_ar))(t48747_ar)
    t48753_ar = (((t8548_g))(t48752_ar))(t48746_ar)
    t48754_tp = (((t8548_g))(t48753_ar))(t48742_ar)
    t48755_tp = t5809_g("n = _0 + p * b <=> BIT0 n = _0 + BIT0 p * b")
    t48756_ar = (t48755_tp, t48754_tp)
    l48757_pth_z = t301_g(l48429_STANDARDIZE, t9927_g, t48756_ar)
    t48758_ar = t11320_g(PCons(t43869_g, PCons(t48297_g, NIL)))
    t48759_c = ((t6377_g))(t43842_g)
    t48760_c = PCons(t48759_c, PCons(t43735_g, PCons(t42965_g, NIL)))
    t48761_c = ((t6377_g))(t43854_g)
    t48762_c = PCons(t48761_c, t48760_c)
    t48763_c = ((t6377_g))(t43893_g)
    t48764_ar = PCons(t48763_c, t48762_c)
    t48765_ar = t11320_g(t48764_ar)
    t48766_ar = t11320_g(PCons(t43781_g, PCons(t43786_g, NIL)))
    t48767_ar = (((t8548_g))(t48766_ar))(t48765_ar)
    t48768_tp = (((t8548_g))(t48767_ar))(t48758_ar)
    t48769_tp = t5809_g("(n = a + p * b <=> BIT1 n = BIT1 a + BIT0 p * b)")
    t48770_ar = (t48769_tp, t48768_tp)
    l48771_pth_1 = t301_g(l48429_STANDARDIZE, t9927_g, t48770_ar)
    t48772_tp = ((t40967_g))(PCons(t43735_g, PCons(t43829_g, PCons(t43165_g, NIL))))
    t48773_tp = t5809_g("n = _0 + BIT1 _0 * n")
    t48774_ar = (t48773_tp, t48772_tp)
    l48775_pth_base = t301_g(l48429_STANDARDIZE, t9927_g, t48774_ar)
    t48776_ar = t11320_g(PCons(t43753_g, PCons(t43863_g, PCons(t43781_g, NIL))))
    t48777_ar = t5809_g("_0")
    t48778_ar = (((t6794_g))(t48777_ar))(t43165_g)
    t48779_ar = t5870_g(t48778_ar)
    t48780_ar = t8981_g(t48779_ar)
    t48781_ar = ((t6067_g))(t6323_g)
    t48782_ar = ((t8871_g))(t48781_ar)
    t48783_ar = (((t8548_g))(t48782_ar))(t48780_ar)
    t48784_tp = (((t8548_g))(t48783_ar))(t48776_ar)
    t48785_tp = t5809_g("_0 = a + p * b <=> _0 = a + BIT0 p * b")
    t48786_ar = (t48785_tp, t48784_tp)
    l48787_pth_triv = t301_g(l48429_STANDARDIZE, t9927_g, t48786_ar)
    t48788_c = ((t6377_g))(t43854_g)
    t48789_c = PCons(t48788_c, NIL)
    t48790_c = ((t6377_g))(t43842_g)
    t48791_c = PCons(t48790_c, t48789_c)
    t48792_c = PCons(t48297_g, t48791_c)
    t48793_c = PCons(t43869_g, t48792_c)
    t48794_c = PCons(t42965_g, t48793_c)
    t48795_ar = PCons(t43735_g, t48794_c)
    t48796_ar = t11320_g(t48795_ar)
    t48797_ar = (((t301_g))(t8981_g))(t5870_g)
    t48798_ar = t9571_g(t48797_ar)
    t48800_ar = t9477_g((t48799_a) -> begin
    @nospecialize t48799_a
    return t11320_g(PCons(t48799_a, NIL))
end)
    t48802_ar = t9477_g((t48801_a) -> begin
    @nospecialize t48801_a
    return t11320_g(PCons(t48801_a, NIL))
end)
    t48803_ar = t5809_g("two = 2")
    t48804_ar = t11400_g(t48803_ar)
    t48805_c = ((t6377_g))(t43893_g)
    t48806_ar = PCons(t48805_c, NIL)
    t48807_ar = (((t11270_g))(t48806_ar))(t43786_g)
    t48808_ar = ((t9046_g))(t48807_ar)
    t48809_c = ((t6377_g))(t43893_g)
    t48810_ar = PCons(t48809_c, NIL)
    t48811_ar = (((t11270_g))(t48810_ar))(t43781_g)
    t48812_ar = ((t9046_g))(t48811_ar)
    t48813_ar = (((t8548_g))(t48812_ar))(t48808_ar)
    t48814_ar = (((t8548_g))(t48813_ar))(t48804_ar)
    t48815_ar = (((t8548_g))(t48814_ar))(t48802_ar)
    t48816_ar = (((t8548_g))(t48815_ar))(t48800_ar)
    t48817_ar = (((t8548_g))(t48816_ar))(t48798_ar)
    t48818_tp = (((t8548_g))(t48817_ar))(t48796_ar)
    t48819_tp = t5809_g("(n = a + p * b <=>\n        BIT0(BIT0(BIT0(BIT0 n))) =\n        BIT0(BIT0(BIT0(BIT0 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = a + p * b <=>\n        BIT1(BIT0(BIT0(BIT0 n))) =\n        BIT1(BIT0(BIT0(BIT0 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = a + p * b <=>\n        BIT0(BIT1(BIT0(BIT0 n))) =\n        BIT0(BIT1(BIT0(BIT0 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = a + p * b <=>\n        BIT1(BIT1(BIT0(BIT0 n))) =\n        BIT1(BIT1(BIT0(BIT0 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = a + p * b <=>\n        BIT0(BIT0(BIT1(BIT0 n))) =\n        BIT0(BIT0(BIT1(BIT0 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = a + p * b <=>\n        BIT1(BIT0(BIT1(BIT0 n))) =\n        BIT1(BIT0(BIT1(BIT0 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = a + p * b <=>\n        BIT0(BIT1(BIT1(BIT0 n))) =\n        BIT0(BIT1(BIT1(BIT0 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = a + p * b <=>\n        BIT1(BIT1(BIT1(BIT0 n))) =\n        BIT1(BIT1(BIT1(BIT0 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = a + p * b <=>\n        BIT0(BIT0(BIT0(BIT1 n))) =\n        BIT0(BIT0(BIT0(BIT1 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = a + p * b <=>\n        BIT1(BIT0(BIT0(BIT1 n))) =\n        BIT1(BIT0(BIT0(BIT1 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = a + p * b <=>\n        BIT0(BIT1(BIT0(BIT1 n))) =\n        BIT0(BIT1(BIT0(BIT1 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = a + p * b <=>\n        BIT1(BIT1(BIT0(BIT1 n))) =\n        BIT1(BIT1(BIT0(BIT1 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = a + p * b <=>\n        BIT0(BIT0(BIT1(BIT1 n))) =\n        BIT0(BIT0(BIT1(BIT1 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = a + p * b <=>\n        BIT1(BIT0(BIT1(BIT1 n))) =\n        BIT1(BIT0(BIT1(BIT1 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = a + p * b <=>\n        BIT0(BIT1(BIT1(BIT1 n))) =\n        BIT0(BIT1(BIT1(BIT1 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = a + p * b <=>\n        BIT1(BIT1(BIT1(BIT1 n))) =\n        BIT1(BIT1(BIT1(BIT1 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b)")
    t48820_ar = (t48819_tp, t48818_tp)
    t48821_ar = (((t301_g))(ml_array_of_list))(t6609_g)
    t48822_ar = (((t301_g))(t48821_ar))(l48429_STANDARDIZE)
    l48823_pths_1 = t301_g(t48822_ar, t9927_g, t48820_ar)
    t48824_c = ((t6377_g))(t43854_g)
    t48825_c = PCons(t48824_c, NIL)
    t48826_c = ((t6377_g))(t43842_g)
    t48827_c = PCons(t48826_c, t48825_c)
    t48828_c = PCons(t48297_g, t48827_c)
    t48829_c = PCons(t43869_g, t48828_c)
    t48830_c = PCons(t42965_g, t48829_c)
    t48831_ar = PCons(t43735_g, t48830_c)
    t48832_ar = t11320_g(t48831_ar)
    t48833_ar = (((t301_g))(t8981_g))(t5870_g)
    t48834_ar = t9571_g(t48833_ar)
    t48836_ar = t9477_g((t48835_a) -> begin
    @nospecialize t48835_a
    return t11320_g(PCons(t48835_a, NIL))
end)
    t48838_ar = t9477_g((t48837_a) -> begin
    @nospecialize t48837_a
    return t11320_g(PCons(t48837_a, NIL))
end)
    t48839_ar = t5809_g("two = 2")
    t48840_ar = t11400_g(t48839_ar)
    t48841_c = ((t6377_g))(t43893_g)
    t48842_ar = PCons(t48841_c, NIL)
    t48843_ar = (((t11270_g))(t48842_ar))(t43786_g)
    t48844_ar = ((t9046_g))(t48843_ar)
    t48845_c = ((t6377_g))(t43893_g)
    t48846_ar = PCons(t48845_c, NIL)
    t48847_ar = (((t11270_g))(t48846_ar))(t43781_g)
    t48848_ar = ((t9046_g))(t48847_ar)
    t48849_ar = t5809_g("_0 = 0")
    t48850_ar = t17440_g(PCons(t43165_g, NIL), t48849_ar)
    t48851_ar = t8981_g(t48850_ar)
    t48852_ar = (((t8548_g))(t48851_ar))(t48848_ar)
    t48853_ar = (((t8548_g))(t48852_ar))(t48844_ar)
    t48854_ar = (((t8548_g))(t48853_ar))(t48840_ar)
    t48855_ar = (((t8548_g))(t48854_ar))(t48838_ar)
    t48856_ar = (((t8548_g))(t48855_ar))(t48836_ar)
    t48857_ar = (((t8548_g))(t48856_ar))(t48834_ar)
    t48858_tp = (((t8548_g))(t48857_ar))(t48832_ar)
    t48859_tp = t5809_g("(n = _0 + p * b <=>\n        BIT0(BIT0(BIT0(BIT0 n))) =\n        _0 + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = _0 + p * b <=>\n        BIT1(BIT0(BIT0(BIT0 n))) =\n        BIT1 _0 + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = _0 + p * b <=>\n        BIT0(BIT1(BIT0(BIT0 n))) =\n        BIT0(BIT1 _0) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = _0 + p * b <=>\n        BIT1(BIT1(BIT0(BIT0 n))) =\n        BIT1(BIT1 _0) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = _0 + p * b <=>\n        BIT0(BIT0(BIT1(BIT0 n))) =\n        BIT0(BIT0(BIT1 _0)) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = _0 + p * b <=>\n        BIT1(BIT0(BIT1(BIT0 n))) =\n        BIT1(BIT0(BIT1 _0)) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = _0 + p * b <=>\n        BIT0(BIT1(BIT1(BIT0 n))) =\n        BIT0(BIT1(BIT1 _0)) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = _0 + p * b <=>\n        BIT1(BIT1(BIT1(BIT0 n))) =\n        BIT1(BIT1(BIT1 _0)) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = _0 + p * b <=>\n        BIT0(BIT0(BIT0(BIT1 n))) =\n        BIT0(BIT0(BIT0(BIT1 _0))) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = _0 + p * b <=>\n        BIT1(BIT0(BIT0(BIT1 n))) =\n        BIT1(BIT0(BIT0(BIT1 _0))) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = _0 + p * b <=>\n        BIT0(BIT1(BIT0(BIT1 n))) =\n        BIT0(BIT1(BIT0(BIT1 _0))) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = _0 + p * b <=>\n        BIT1(BIT1(BIT0(BIT1 n))) =\n        BIT1(BIT1(BIT0(BIT1 _0))) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = _0 + p * b <=>\n        BIT0(BIT0(BIT1(BIT1 n))) =\n        BIT0(BIT0(BIT1(BIT1 _0))) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = _0 + p * b <=>\n        BIT1(BIT0(BIT1(BIT1 n))) =\n        BIT1(BIT0(BIT1(BIT1 _0))) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = _0 + p * b <=>\n        BIT0(BIT1(BIT1(BIT1 n))) =\n        BIT0(BIT1(BIT1(BIT1 _0))) + BIT0(BIT0(BIT0(BIT0 p))) * b) /\\\n       (n = _0 + p * b <=>\n        BIT1(BIT1(BIT1(BIT1 n))) =\n        BIT1(BIT1(BIT1(BIT1 _0))) + BIT0(BIT0(BIT0(BIT0 p))) * b)")
    t48860_ar = (t48859_tp, t48858_tp)
    t48861_ar = (((t301_g))(ml_array_of_list))(t6609_g)
    t48862_ar = (((t301_g))(t48861_ar))(l48429_STANDARDIZE)
    l48863_pths_0 = t301_g(t48862_ar, t9927_g, t48860_ar)
    t48864_cell = MLRef(nothing)
    t48864_cell[] = (t48865_a) -> begin
    @nospecialize t48865_a
        return (t48866_a) -> begin
    @nospecialize t48866_a
            t48867_ifr = nothing
            if (ml_le(t48865_a, 0))
                t48867_ifr = INST(PCons((t48866_a, l48412_n_tm), NIL), l48775_pth_base)
            else
                t48868_scrut = t48866_a
                t48869_m = nothing
                t48870_md = false
                if !t48870_md
                    if (((t48868_scrut) isa Application) && (((getfield((t48868_scrut), :arg)) isa Application) && (((getfield((getfield((t48868_scrut), :arg)), :arg)) isa Application) && ((getfield((getfield((getfield((t48868_scrut), :arg)), :arg)), :arg)) isa Application))))
                        if (ml_ge(t48865_a, 4))
                            t48871_lv = ((l48557_topsplit))(t48866_a)
                            l48872_i = getfield((t48871_lv), 1)
                            l48873_ntm = getfield((t48871_lv), 2)
                            t48874_ar = ml_isub(t48865_a, 4)
                            l48875_th1 = (((t48864_cell[]))(t48874_ar))(l48873_ntm)
                            t48876_scrut = concl(l48875_th1)
                            t48877_m = nothing
                            t48878_md = false
                            if !t48878_md
                                l48879_ptm = nothing
                                l48880_btm = nothing
                                if (((t48876_scrut) isa Application) && (((getfield((t48876_scrut), :arg)) isa Application) && ((((getfield((getfield((t48876_scrut), :arg)), :fn)) isa Application) && (((getfield((getfield((getfield((t48876_scrut), :arg)), :fn)), :arg)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48876_scrut), :arg)), :fn)), :arg)), :name)), "_0")))) && (((getfield((getfield((t48876_scrut), :arg)), :arg)) isa Application) && ((getfield((getfield((getfield((t48876_scrut), :arg)), :arg)), :fn)) isa Application)))))
                                    l48879_ptm = getfield((getfield((getfield((getfield((t48876_scrut), :arg)), :arg)), :fn)), :arg)
                                    l48880_btm = getfield((getfield((getfield((t48876_scrut), :arg)), :arg)), :arg)
                                    l48881_th2 = ml_array_get(l48863_pths_0, l48872_i)
                                    l48882_th3 = INST(PCons((l48873_ntm, l48412_n_tm), PCons((l48880_btm, l48405_b_tm), PCons((l48879_ptm, l48413_p_tm), NIL))), l48881_th2)
                                    t48877_m = EQ_MP(l48882_th3, l48875_th1)
                                    t48878_md = true
                                end
                            end
                            if !t48878_md
                                l48883_atm = nothing
                                l48884_ptm = nothing
                                l48885_btm = nothing
                                if (((t48876_scrut) isa Application) && (((getfield((t48876_scrut), :arg)) isa Application) && (((getfield((getfield((t48876_scrut), :arg)), :fn)) isa Application) && (((getfield((getfield((t48876_scrut), :arg)), :arg)) isa Application) && ((getfield((getfield((getfield((t48876_scrut), :arg)), :arg)), :fn)) isa Application)))))
                                    l48883_atm = getfield((getfield((getfield((t48876_scrut), :arg)), :fn)), :arg)
                                    l48884_ptm = getfield((getfield((getfield((getfield((t48876_scrut), :arg)), :arg)), :fn)), :arg)
                                    l48885_btm = getfield((getfield((getfield((t48876_scrut), :arg)), :arg)), :arg)
                                    l48886_th2 = ml_array_get(l48823_pths_1, l48872_i)
                                    l48887_th3 = INST(PCons((l48873_ntm, l48412_n_tm), PCons((l48883_atm, l48404_a_tm), PCons((l48885_btm, l48405_b_tm), PCons((l48884_ptm, l48413_p_tm), NIL)))), l48886_th2)
                                    t48877_m = EQ_MP(l48887_th3, l48875_th1)
                                    t48878_md = true
                                end
                            end
                            if !t48878_md
                                throw(Match_failure("calc_num.ml", 573, 10))
                            end
                            t48869_m = t48877_m
                            t48870_md = true
                        end
                    end
                end
                if !t48870_md
                    l48888_ntm = nothing
                    if (((t48868_scrut) isa Application) && (((getfield((t48868_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48868_scrut), :fn)), :name)), "BIT0"))))
                        l48888_ntm = getfield((t48868_scrut), :arg)
                        t48889_ar = ml_isub(t48865_a, 1)
                        l48890_th1 = (((t48864_cell[]))(t48889_ar))(l48888_ntm)
                        t48891_scrut = concl(l48890_th1)
                        t48892_m = nothing
                        t48893_md = false
                        if !t48893_md
                            l48894_ptm = nothing
                            l48895_btm = nothing
                            if (((t48891_scrut) isa Application) && (((getfield((t48891_scrut), :arg)) isa Application) && ((((getfield((getfield((t48891_scrut), :arg)), :fn)) isa Application) && (((getfield((getfield((getfield((t48891_scrut), :arg)), :fn)), :arg)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t48891_scrut), :arg)), :fn)), :arg)), :name)), "_0")))) && (((getfield((getfield((t48891_scrut), :arg)), :arg)) isa Application) && ((getfield((getfield((getfield((t48891_scrut), :arg)), :arg)), :fn)) isa Application)))))
                                l48894_ptm = getfield((getfield((getfield((getfield((t48891_scrut), :arg)), :arg)), :fn)), :arg)
                                l48895_btm = getfield((getfield((getfield((t48891_scrut), :arg)), :arg)), :arg)
                                t48896_ar = INST(PCons((l48888_ntm, l48412_n_tm), PCons((l48895_btm, l48405_b_tm), PCons((l48894_ptm, l48413_p_tm), NIL))), l48757_pth_z)
                                t48892_m = EQ_MP(t48896_ar, l48890_th1)
                                t48893_md = true
                            end
                        end
                        if !t48893_md
                            l48897_atm = nothing
                            l48898_ptm = nothing
                            l48899_btm = nothing
                            if (((t48891_scrut) isa Application) && (((getfield((t48891_scrut), :arg)) isa Application) && (((getfield((getfield((t48891_scrut), :arg)), :fn)) isa Application) && (((getfield((getfield((t48891_scrut), :arg)), :arg)) isa Application) && ((getfield((getfield((getfield((t48891_scrut), :arg)), :arg)), :fn)) isa Application)))))
                                l48897_atm = getfield((getfield((getfield((t48891_scrut), :arg)), :fn)), :arg)
                                l48898_ptm = getfield((getfield((getfield((getfield((t48891_scrut), :arg)), :arg)), :fn)), :arg)
                                l48899_btm = getfield((getfield((getfield((t48891_scrut), :arg)), :arg)), :arg)
                                t48900_ar = INST(PCons((l48888_ntm, l48412_n_tm), PCons((l48897_atm, l48404_a_tm), PCons((l48899_btm, l48405_b_tm), PCons((l48898_ptm, l48413_p_tm), NIL)))), l48739_pth_0)
                                t48892_m = EQ_MP(t48900_ar, l48890_th1)
                                t48893_md = true
                            end
                        end
                        if !t48893_md
                            throw(Match_failure("calc_num.ml", 584, 12))
                        end
                        t48869_m = t48892_m
                        t48870_md = true
                    end
                end
                if !t48870_md
                    l48901_ntm = nothing
                    if (((t48868_scrut) isa Application) && (((getfield((t48868_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t48868_scrut), :fn)), :name)), "BIT1"))))
                        l48901_ntm = getfield((t48868_scrut), :arg)
                        t48902_ar = ml_isub(t48865_a, 1)
                        l48903_th1 = (((t48864_cell[]))(t48902_ar))(l48901_ntm)
                        t48904_scrut = concl(l48903_th1)
                        t48905_m = nothing
                        t48906_md = false
                        if !t48906_md
                            l48907_atm = nothing
                            l48908_ptm = nothing
                            l48909_btm = nothing
                            if (((t48904_scrut) isa Application) && (((getfield((t48904_scrut), :arg)) isa Application) && (((getfield((getfield((t48904_scrut), :arg)), :fn)) isa Application) && (((getfield((getfield((t48904_scrut), :arg)), :arg)) isa Application) && ((getfield((getfield((getfield((t48904_scrut), :arg)), :arg)), :fn)) isa Application)))))
                                l48907_atm = getfield((getfield((getfield((t48904_scrut), :arg)), :fn)), :arg)
                                l48908_ptm = getfield((getfield((getfield((getfield((t48904_scrut), :arg)), :arg)), :fn)), :arg)
                                l48909_btm = getfield((getfield((getfield((t48904_scrut), :arg)), :arg)), :arg)
                                t48910_ar = INST(PCons((l48901_ntm, l48412_n_tm), PCons((l48907_atm, l48404_a_tm), PCons((l48909_btm, l48405_b_tm), PCons((l48908_ptm, l48413_p_tm), NIL)))), l48771_pth_1)
                                t48905_m = EQ_MP(t48910_ar, l48903_th1)
                                t48906_md = true
                            end
                        end
                        if !t48906_md
                            throw(Match_failure("calc_num.ml", 592, 12))
                        end
                        t48869_m = t48905_m
                        t48870_md = true
                    end
                end
                if !t48870_md
                    if (((t48868_scrut) isa Constant) && (ml_equal((getfield((t48868_scrut), :name)), "_0")))
                        t48911_ar = ml_isub(t48865_a, 1)
                        l48912_th1 = (((t48864_cell[]))(t48911_ar))(t48866_a)
                        t48913_scrut = concl(l48912_th1)
                        t48914_m = nothing
                        t48915_md = false
                        if !t48915_md
                            l48916_atm = nothing
                            l48917_ptm = nothing
                            l48918_btm = nothing
                            if (((t48913_scrut) isa Application) && (((getfield((t48913_scrut), :arg)) isa Application) && (((getfield((getfield((t48913_scrut), :arg)), :fn)) isa Application) && (((getfield((getfield((t48913_scrut), :arg)), :arg)) isa Application) && ((getfield((getfield((getfield((t48913_scrut), :arg)), :arg)), :fn)) isa Application)))))
                                l48916_atm = getfield((getfield((getfield((t48913_scrut), :arg)), :fn)), :arg)
                                l48917_ptm = getfield((getfield((getfield((getfield((t48913_scrut), :arg)), :arg)), :fn)), :arg)
                                l48918_btm = getfield((getfield((getfield((t48913_scrut), :arg)), :arg)), :arg)
                                t48919_ar = INST(PCons((l48916_atm, l48404_a_tm), PCons((l48918_btm, l48405_b_tm), PCons((l48917_ptm, l48413_p_tm), NIL))), l48787_pth_triv)
                                t48914_m = EQ_MP(t48919_ar, l48912_th1)
                                t48915_md = true
                            end
                        end
                        if !t48915_md
                            throw(Match_failure("calc_num.ml", 598, 12))
                        end
                        t48869_m = t48914_m
                        t48870_md = true
                    end
                end
                if !t48870_md
                    t48869_m = ml_failwith("malformed numeral")
                    t48870_md = true
                end
                if !t48870_md
                    throw(Match_failure("calc_num.ml", 569, 6))
                end
                t48867_ifr = t48869_m
            end
    return t48867_ifr
end
end
    l48920_NUM_SHIFT_CONV = t48864_cell[]
    t48921_ar = t11320_g(PCons(t43829_g, PCons(t43735_g, NIL)))
    t48922_ar = t5809_g("_0")
    t48923_ar = (((t6794_g))(t48922_ar))(t43165_g)
    t48924_ar = t5870_g(t48923_ar)
    t48925_ar = t8981_g(t48924_ar)
    t48926_tp = (((t8548_g))(t48925_ar))(t48921_ar)
    t48927_tp = t5809_g("a + p * _0 = a")
    t48928_ar = (t48927_tp, t48926_tp)
    l48929_pth_triv = t301_g(l48429_STANDARDIZE, t9927_g, t48928_ar)
    t48930_ar = t11320_g(PCons(t43829_g, PCons(t43735_g, NIL)))
    t48931_ar = t5809_g("BIT1 _0")
    t48932_ar = (((t6794_g))(t48931_ar))(t43165_g)
    t48933_ar = t5870_g(t48932_ar)
    t48934_ar = t8981_g(t48933_ar)
    t48935_tp = (((t8548_g))(t48934_ar))(t48930_ar)
    t48936_tp = t5809_g("a + BIT1 _0 * b = a + b")
    t48937_ar = (t48936_tp, t48935_tp)
    l48938_pth_base = t301_g(l48429_STANDARDIZE, t9927_g, t48937_ar)
    t48939_c = ((t6377_g))(t43842_g)
    t48940_c = PCons(t48939_c, NIL)
    t48941_c = ((t6377_g))(t43854_g)
    t48942_ar = PCons(t48941_c, t48940_c)
    t48943_ar = t11320_g(t48942_ar)
    t48944_c = ((t6377_g))(t43893_g)
    t48945_ar = PCons(t48944_c, NIL)
    t48946_ar = t11320_g(t48945_ar)
    t48947_ar = t11320_g(PCons(t43781_g, NIL))
    t48948_ar = (((t8548_g))(t48947_ar))(t48946_ar)
    t48949_tp = (((t8548_g))(t48948_ar))(t48943_ar)
    t48950_tp = t5809_g("BIT0 a + BIT0 p * b = BIT0(a + p * b)")
    t48951_ar = (t48950_tp, t48949_tp)
    l48952_pth_0 = t301_g(l48429_STANDARDIZE, t9927_g, t48951_ar)
    t48953_ar = t11320_g(PCons(t43869_g, PCons(t48297_g, NIL)))
    t48954_c = ((t6377_g))(t43842_g)
    t48955_c = PCons(t48954_c, NIL)
    t48956_c = ((t6377_g))(t43854_g)
    t48957_ar = PCons(t48956_c, t48955_c)
    t48958_ar = t11320_g(t48957_ar)
    t48959_ar = t11320_g(PCons(t43735_g, PCons(t42965_g, NIL)))
    t48960_c = ((t6377_g))(t43893_g)
    t48961_ar = PCons(t48960_c, NIL)
    t48962_ar = t11320_g(t48961_ar)
    t48963_ar = t11320_g(PCons(t43781_g, PCons(t43786_g, NIL)))
    t48964_ar = (((t8548_g))(t48963_ar))(t48962_ar)
    t48965_ar = (((t8548_g))(t48964_ar))(t48959_ar)
    t48966_ar = (((t8548_g))(t48965_ar))(t48958_ar)
    t48967_tp = (((t8548_g))(t48966_ar))(t48953_ar)
    t48968_tp = t5809_g("BIT1 a + BIT0 p * b = BIT1(a + p * b)")
    t48969_ar = (t48968_tp, t48967_tp)
    l48970_pth_1 = t301_g(l48429_STANDARDIZE, t9927_g, t48969_ar)
    t48971_ar = t11320_g(PCons(t43848_g, NIL))
    t48972_ar = t11320_g(PCons(t43735_g, NIL))
    t48973_ar = t11320_g(PCons(t43786_g, PCons(t43781_g, NIL)))
    t48974_ar = t5809_g("_0")
    t48975_ar = (((t6794_g))(t48974_ar))(t43165_g)
    t48976_ar = t5870_g(t48975_ar)
    t48977_ar = t8981_g(t48976_ar)
    t48978_ar = (((t8548_g))(t48977_ar))(t48973_ar)
    t48979_ar = (((t8548_g))(t48978_ar))(t48972_ar)
    t48980_tp = (((t8548_g))(t48979_ar))(t48971_ar)
    t48981_tp = t5809_g("_0 + BIT0 p * b = BIT0(_0 + p * b)")
    t48982_ar = (t48981_tp, t48980_tp)
    l48983_pth_z = t301_g(l48429_STANDARDIZE, t9927_g, t48982_ar)
    t48984_c = ((t6377_g))(t43854_g)
    t48985_c = PCons(t48984_c, NIL)
    t48986_c = ((t6377_g))(t43842_g)
    t48987_c = PCons(t48986_c, t48985_c)
    t48988_c = PCons(t48297_g, t48987_c)
    t48989_c = PCons(t43869_g, t48988_c)
    t48990_c = PCons(t42965_g, t48989_c)
    t48991_ar = PCons(t43735_g, t48990_c)
    t48992_ar = t11320_g(t48991_ar)
    t48993_ar = (((t301_g))(t8981_g))(t5870_g)
    t48994_ar = t9571_g(t48993_ar)
    t48996_ar = t9477_g((t48995_a) -> begin
    @nospecialize t48995_a
    return t11320_g(PCons(t48995_a, NIL))
end)
    t48998_ar = t9477_g((t48997_a) -> begin
    @nospecialize t48997_a
    return t11320_g(PCons(t48997_a, NIL))
end)
    t48999_ar = t5809_g("two = 2")
    t49000_ar = t11400_g(t48999_ar)
    t49001_c = ((t6377_g))(t43893_g)
    t49002_ar = PCons(t49001_c, NIL)
    t49003_ar = (((t11270_g))(t49002_ar))(t43786_g)
    t49004_ar = ((t9046_g))(t49003_ar)
    t49005_c = ((t6377_g))(t43893_g)
    t49006_ar = PCons(t49005_c, NIL)
    t49007_ar = (((t11270_g))(t49006_ar))(t43781_g)
    t49008_ar = ((t9046_g))(t49007_ar)
    t49009_ar = t5809_g("_0 = 0")
    t49010_ar = t17440_g(PCons(t43165_g, NIL), t49009_ar)
    t49011_ar = t8981_g(t49010_ar)
    t49012_ar = (((t8548_g))(t49011_ar))(t49008_ar)
    t49013_ar = (((t8548_g))(t49012_ar))(t49004_ar)
    t49014_ar = (((t8548_g))(t49013_ar))(t49000_ar)
    t49015_ar = (((t8548_g))(t49014_ar))(t48998_ar)
    t49016_ar = (((t8548_g))(t49015_ar))(t48996_ar)
    t49017_ar = (((t8548_g))(t49016_ar))(t48994_ar)
    t49018_tp = (((t8548_g))(t49017_ar))(t48992_ar)
    t49019_tp = t5809_g("(a + p * b = n <=>\n          BIT0(BIT0(BIT0(BIT0 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b =\n          BIT0(BIT0(BIT0(BIT0 n)))) /\\\n         (a + p * b = n <=>\n          BIT1(BIT0(BIT0(BIT0 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b =\n          BIT1(BIT0(BIT0(BIT0 n)))) /\\\n         (a + p * b = n <=>\n          BIT0(BIT1(BIT0(BIT0 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b =\n          BIT0(BIT1(BIT0(BIT0 n)))) /\\\n         (a + p * b = n <=>\n          BIT1(BIT1(BIT0(BIT0 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b =\n          BIT1(BIT1(BIT0(BIT0 n)))) /\\\n         (a + p * b = n <=>\n          BIT0(BIT0(BIT1(BIT0 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b =\n          BIT0(BIT0(BIT1(BIT0 n)))) /\\\n         (a + p * b = n <=>\n          BIT1(BIT0(BIT1(BIT0 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b =\n          BIT1(BIT0(BIT1(BIT0 n)))) /\\\n         (a + p * b = n <=>\n          BIT0(BIT1(BIT1(BIT0 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b =\n          BIT0(BIT1(BIT1(BIT0 n)))) /\\\n         (a + p * b = n <=>\n          BIT1(BIT1(BIT1(BIT0 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b =\n          BIT1(BIT1(BIT1(BIT0 n)))) /\\\n         (a + p * b = n <=>\n          BIT0(BIT0(BIT0(BIT1 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b =\n          BIT0(BIT0(BIT0(BIT1 n)))) /\\\n         (a + p * b = n <=>\n          BIT1(BIT0(BIT0(BIT1 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b =\n          BIT1(BIT0(BIT0(BIT1 n)))) /\\\n         (a + p * b = n <=>\n          BIT0(BIT1(BIT0(BIT1 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b =\n          BIT0(BIT1(BIT0(BIT1 n)))) /\\\n         (a + p * b = n <=>\n          BIT1(BIT1(BIT0(BIT1 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b =\n          BIT1(BIT1(BIT0(BIT1 n)))) /\\\n         (a + p * b = n <=>\n          BIT0(BIT0(BIT1(BIT1 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b =\n          BIT0(BIT0(BIT1(BIT1 n)))) /\\\n         (a + p * b = n <=>\n          BIT1(BIT0(BIT1(BIT1 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b =\n          BIT1(BIT0(BIT1(BIT1 n)))) /\\\n         (a + p * b = n <=>\n          BIT0(BIT1(BIT1(BIT1 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b =\n          BIT0(BIT1(BIT1(BIT1 n)))) /\\\n         (a + p * b = n <=>\n          BIT1(BIT1(BIT1(BIT1 a))) + BIT0(BIT0(BIT0(BIT0 p))) * b =\n          BIT1(BIT1(BIT1(BIT1 n))))")
    t49020_ar = (t49019_tp, t49018_tp)
    t49021_ar = (((t301_g))(ml_array_of_list))(t6609_g)
    t49022_ar = (((t301_g))(t49021_ar))(l48429_STANDARDIZE)
    l49023_puths_1 = t301_g(t49022_ar, t9927_g, t49020_ar)
    t49024_ar = t584_g(0, 255)
    t49031_ar = (((t339_g))((t49025_a) -> begin
    @nospecialize t49025_a
        t49026_ar = ml_imod(t49025_a, 16)
        l49027_th1 = ml_array_get(l49023_puths_1, t49026_ar)
        t49028_ar = ml_idiv(t49025_a, 16)
        l49029_th2 = ml_array_get(l49023_puths_1, t49028_ar)
        l49030_th3 = ((((t11261_g))(t5977_g))(PCons(l49027_th1, NIL)))(l49029_th2)
    return ((l48429_STANDARDIZE))(l49030_th3)
end))(t49024_ar)
    l49032_puths_2 = ml_array_of_list(t49031_ar)
    t49033_cell = MLRef(nothing)
    t49033_cell[] = (t49034_a) -> begin
    @nospecialize t49034_a
        t49035_scrut = t49034_a
        t49036_m = nothing
        t49037_md = false
        if !t49037_md
            l49038_atm = nothing
            l49039_ptm = nothing
            l49040_btm = nothing
            if (((t49035_scrut) isa Application) && ((((getfield((t49035_scrut), :fn)) isa Application) && (((getfield((getfield((t49035_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49035_scrut), :fn)), :fn)), :name)), "+")))) && (((getfield((t49035_scrut), :arg)) isa Application) && (((getfield((getfield((t49035_scrut), :arg)), :fn)) isa Application) && (((getfield((getfield((getfield((t49035_scrut), :arg)), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t49035_scrut), :arg)), :fn)), :fn)), :name)), "*")))))))
                l49038_atm = getfield((getfield((t49035_scrut), :fn)), :arg)
                l49039_ptm = getfield((getfield((getfield((t49035_scrut), :arg)), :fn)), :arg)
                l49040_btm = getfield((getfield((t49035_scrut), :arg)), :arg)
                t49041_scrut = (l49038_atm, l49039_ptm, l49040_btm)
                t49042_m = nothing
                t49043_md = false
                if !t49043_md
                    if (((getfield((t49041_scrut), 3)) isa Constant) && (ml_equal((getfield((getfield((t49041_scrut), 3)), :name)), "_0")))
                        t49042_m = INST(PCons((l49038_atm, l48404_a_tm), PCons((l49039_ptm, l48413_p_tm), NIL)), l48929_pth_triv)
                        t49043_md = true
                    end
                end
                if !t49043_md
                    if (((getfield((t49041_scrut), 2)) isa Application) && ((((getfield((getfield((t49041_scrut), 2)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49041_scrut), 2)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((t49041_scrut), 2)), :arg)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49041_scrut), 2)), :arg)), :name)), "_0")))))
                        l49044_th1 = INST(PCons((l49038_atm, l48404_a_tm), PCons((l49040_btm, l48405_b_tm), NIL)), l48938_pth_base)
                        t49045_scrut = concl(l49044_th1)
                        t49046_m = nothing
                        t49047_md = false
                        if !t49047_md
                            l49048_mtm = nothing
                            l49049_ntm = nothing
                            if (((t49045_scrut) isa Application) && (((getfield((t49045_scrut), :arg)) isa Application) && ((getfield((getfield((t49045_scrut), :arg)), :fn)) isa Application)))
                                l49048_mtm = getfield((getfield((getfield((t49045_scrut), :arg)), :fn)), :arg)
                                l49049_ntm = getfield((getfield((t49045_scrut), :arg)), :arg)
                                t49050_ar = (((l48724_NUM_ADD_RULE))(l49048_mtm))(l49049_ntm)
                                t49046_m = TRANS(l49044_th1, t49050_ar)
                                t49047_md = true
                            end
                        end
                        if !t49047_md
                            throw(Match_failure("calc_num.ml", 699, 16))
                        end
                        t49042_m = t49046_m
                        t49043_md = true
                    end
                end
                if !t49043_md
                    l49051_atm_ = nothing
                    l49052_ptm_ = nothing
                    if ((((getfield((t49041_scrut), 1)) isa Application) && (((getfield((getfield((t49041_scrut), 1)), :arg)) isa Application) && (((getfield((getfield((getfield((t49041_scrut), 1)), :arg)), :arg)) isa Application) && ((getfield((getfield((getfield((getfield((t49041_scrut), 1)), :arg)), :arg)), :arg)) isa Application)))) && (((getfield((t49041_scrut), 2)) isa Application) && (((getfield((getfield((t49041_scrut), 2)), :arg)) isa Application) && (((getfield((getfield((getfield((t49041_scrut), 2)), :arg)), :arg)) isa Application) && (((getfield((getfield((getfield((getfield((t49041_scrut), 2)), :arg)), :arg)), :arg)) isa Application) && ((getfield((getfield((getfield((getfield((getfield((t49041_scrut), 2)), :arg)), :arg)), :arg)), :arg)) isa Application))))))
                        l49051_atm_ = getfield((getfield((getfield((getfield((getfield((t49041_scrut), 1)), :arg)), :arg)), :arg)), :arg)
                        l49052_ptm_ = getfield((getfield((getfield((getfield((getfield((t49041_scrut), 2)), :arg)), :arg)), :arg)), :arg)
                        t49053_lv = ((l48557_topsplit))(l49038_atm)
                        l49054_i = getfield((t49053_lv), 1)
                        t49055_scrut = (l49051_atm_, l49052_ptm_)
                        t49056_m = nothing
                        t49057_md = false
                        if !t49057_md
                            l49058_atm__ = nothing
                            l49059_ptm__ = nothing
                            if ((((getfield((t49055_scrut), 1)) isa Application) && (((getfield((getfield((t49055_scrut), 1)), :arg)) isa Application) && (((getfield((getfield((getfield((t49055_scrut), 1)), :arg)), :arg)) isa Application) && ((getfield((getfield((getfield((getfield((t49055_scrut), 1)), :arg)), :arg)), :arg)) isa Application)))) && (((getfield((t49055_scrut), 2)) isa Application) && (((getfield((getfield((t49055_scrut), 2)), :arg)) isa Application) && (((getfield((getfield((getfield((t49055_scrut), 2)), :arg)), :arg)) isa Application) && (((getfield((getfield((getfield((getfield((t49055_scrut), 2)), :arg)), :arg)), :arg)) isa Application) && ((getfield((getfield((getfield((getfield((getfield((t49055_scrut), 2)), :arg)), :arg)), :arg)), :arg)) isa Application))))))
                                l49058_atm__ = getfield((getfield((getfield((getfield((getfield((t49055_scrut), 1)), :arg)), :arg)), :arg)), :arg)
                                l49059_ptm__ = getfield((getfield((getfield((getfield((getfield((t49055_scrut), 2)), :arg)), :arg)), :arg)), :arg)
                                t49060_lv = ((l48557_topsplit))(l49051_atm_)
                                l49061_j = getfield((t49060_lv), 1)
                                t49062_tp = mk_comb((l48391_mul_tm, l49059_ptm__))
                                t49063_ar = (t49062_tp, l49040_btm)
                                t49064_tp = mk_comb(t49063_ar)
                                t49065_tp = mk_comb((l48385_add_tm, l49058_atm__))
                                t49066_ar = (t49065_tp, t49064_tp)
                                l49067_tm_ = mk_comb(t49066_ar)
                                l49068_th1 = ((t49033_cell[]))(l49067_tm_)
                                t49069_ar = ml_imul(16, l49061_j)
                                t49070_ar = ml_iadd(t49069_ar, l49054_i)
                                t49071_ar = ml_array_get(l49032_puths_2, t49070_ar)
                                t49072_ar = concl(l49068_th1)
                                t49073_tp = rand(t49072_ar)
                                t49074_c = (t49073_tp, l48412_n_tm)
                                t49075_c = PCons(t49074_c, NIL)
                                t49076_c = PCons((l49040_btm, l48405_b_tm), t49075_c)
                                t49077_c = PCons((l49059_ptm__, l48413_p_tm), t49076_c)
                                t49078_ar = PCons((l49058_atm__, l48404_a_tm), t49077_c)
                                l49079_th2 = INST(t49078_ar, t49071_ar)
                                t49056_m = EQ_MP(l49079_th2, l49068_th1)
                                t49057_md = true
                            end
                        end
                        if !t49057_md
                            t49080_tp = mk_comb((l48391_mul_tm, l49052_ptm_))
                            t49081_ar = (t49080_tp, l49040_btm)
                            t49082_tp = mk_comb(t49081_ar)
                            t49083_tp = mk_comb((l48385_add_tm, l49051_atm_))
                            t49084_ar = (t49083_tp, t49082_tp)
                            l49085_tm_ = mk_comb(t49084_ar)
                            l49086_th1 = ((t49033_cell[]))(l49085_tm_)
                            t49087_ar = ml_array_get(l49023_puths_1, l49054_i)
                            t49088_ar = concl(l49086_th1)
                            t49089_tp = rand(t49088_ar)
                            t49090_c = (t49089_tp, l48412_n_tm)
                            t49091_c = PCons(t49090_c, NIL)
                            t49092_c = PCons((l49040_btm, l48405_b_tm), t49091_c)
                            t49093_c = PCons((l49052_ptm_, l48413_p_tm), t49092_c)
                            t49094_ar = PCons((l49051_atm_, l48404_a_tm), t49093_c)
                            l49095_th2 = INST(t49094_ar, t49087_ar)
                            t49056_m = EQ_MP(l49095_th2, l49086_th1)
                            t49057_md = true
                        end
                        if !t49057_md
                            throw(Match_failure("calc_num.ml", 704, 16))
                        end
                        t49042_m = t49056_m
                        t49043_md = true
                    end
                end
                if !t49043_md
                    l49096_qtm = nothing
                    if ((((getfield((t49041_scrut), 1)) isa Constant) && (ml_equal((getfield((getfield((t49041_scrut), 1)), :name)), "_0"))) && (((getfield((t49041_scrut), 2)) isa Application) && (((getfield((getfield((t49041_scrut), 2)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49041_scrut), 2)), :fn)), :name)), "BIT0")))))
                        l49096_qtm = getfield((getfield((t49041_scrut), 2)), :arg)
                        l49097_th1 = INST(PCons((l49040_btm, l48405_b_tm), PCons((l49096_qtm, l48413_p_tm), NIL)), l48983_pth_z)
                        t49098_ar = ((t5977_g))(t49033_cell[])
                        t49099_ar = ((t5977_g))(t49098_ar)
                        t49042_m = t6333_g(t49099_ar, l49097_th1)
                        t49043_md = true
                    end
                end
                if !t49043_md
                    l49100_ctm = nothing
                    l49101_qtm = nothing
                    if ((((getfield((t49041_scrut), 1)) isa Application) && (((getfield((getfield((t49041_scrut), 1)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49041_scrut), 1)), :fn)), :name)), "BIT0")))) && (((getfield((t49041_scrut), 2)) isa Application) && (((getfield((getfield((t49041_scrut), 2)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49041_scrut), 2)), :fn)), :name)), "BIT0")))))
                        l49100_ctm = getfield((getfield((t49041_scrut), 1)), :arg)
                        l49101_qtm = getfield((getfield((t49041_scrut), 2)), :arg)
                        l49102_th1 = INST(PCons((l49100_ctm, l48404_a_tm), PCons((l49040_btm, l48405_b_tm), PCons((l49101_qtm, l48413_p_tm), NIL))), l48952_pth_0)
                        t49103_ar = ((t5977_g))(t49033_cell[])
                        t49104_ar = ((t5977_g))(t49103_ar)
                        t49042_m = t6333_g(t49104_ar, l49102_th1)
                        t49043_md = true
                    end
                end
                if !t49043_md
                    l49105_ctm = nothing
                    l49106_qtm = nothing
                    if ((((getfield((t49041_scrut), 1)) isa Application) && (((getfield((getfield((t49041_scrut), 1)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49041_scrut), 1)), :fn)), :name)), "BIT1")))) && (((getfield((t49041_scrut), 2)) isa Application) && (((getfield((getfield((t49041_scrut), 2)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49041_scrut), 2)), :fn)), :name)), "BIT0")))))
                        l49105_ctm = getfield((getfield((t49041_scrut), 1)), :arg)
                        l49106_qtm = getfield((getfield((t49041_scrut), 2)), :arg)
                        l49107_th1 = INST(PCons((l49105_ctm, l48404_a_tm), PCons((l49040_btm, l48405_b_tm), PCons((l49106_qtm, l48413_p_tm), NIL))), l48970_pth_1)
                        t49108_ar = ((t5977_g))(t49033_cell[])
                        t49109_ar = ((t5977_g))(t49108_ar)
                        t49042_m = t6333_g(t49109_ar, l49107_th1)
                        t49043_md = true
                    end
                end
                if !t49043_md
                    t49042_m = ml_failwith("malformed numeral")
                    t49043_md = true
                end
                if !t49043_md
                    throw(Match_failure("calc_num.ml", 694, 9))
                end
                t49036_m = t49042_m
                t49037_md = true
            end
        end
        if !t49037_md
            t49036_m = ml_failwith("malformed numeral")
            t49037_md = true
        end
        if !t49037_md
            throw(Match_failure("calc_num.ml", 692, 6))
        end
    return t49036_m
end
    l49110_NUM_UNSHIFT_CONV = t49033_cell[]
    t49111_ar = t5809_g("0 EXP 2")
    t49112_c = (((t11253_g))(PCons(t48349_g, NIL)))(t49111_ar)
    t49113_c = PCons(t49112_c, NIL)
    t49114_ar = PCons(t43165_g, t49113_c)
    t49115_tp = t17435_g(t49114_ar)
    t49116_tp = t5809_g("_0 EXP 2 = _0")
    t49117_ar = (t49116_tp, t49115_tp)
    l49118_pth_0 = t301_g(l48429_STANDARDIZE, t9927_g, t49117_ar)
    t49119_ar = t5809_g("1 EXP 2")
    t49120_c = (((t11253_g))(PCons(t48349_g, NIL)))(t49119_ar)
    t49121_c = PCons(t49120_c, NIL)
    t49122_ar = PCons(t43165_g, t49121_c)
    t49123_tp = t17435_g(t49122_ar)
    t49124_tp = t5809_g("(BIT1 _0) EXP 2 = BIT1 _0")
    t49125_ar = (t49124_tp, t49123_tp)
    l49126_pth_1 = t301_g(l48429_STANDARDIZE, t9927_g, t49125_ar)
    t49127_ar = t11320_g(PCons(t43869_g, PCons(t48297_g, NIL)))
    t49128_ar = t5809_g("(2 * m) * (2 * n) = 2 * 2 * m * n")
    t49129_c = (((t11484_g))(t43859_g))(t49128_ar)
    t49130_ar = PCons(t49129_c, NIL)
    t49131_ar = t11320_g(t49130_ar)
    t49132_ar = t11320_g(PCons(t43952_g, NIL))
    t49133_c = ((t6377_g))(t43893_g)
    t49134_ar = PCons(t49133_c, NIL)
    t49135_ar = t11320_g(t49134_ar)
    t49136_ar = t11441_g("two")
    t49137_ar = t11320_g(PCons(t43781_g, NIL))
    t49138_ar = t5809_g("two = 2")
    t49139_ar = t11400_g(t49138_ar)
    t49140_ar = (((t8548_g))(t49139_ar))(t49137_ar)
    t49141_ar = (((t8548_g))(t49140_ar))(t49136_ar)
    t49142_ar = (((t8548_g))(t49141_ar))(t49135_ar)
    t49143_ar = (((t8548_g))(t49142_ar))(t49132_ar)
    t49144_ar = (((t8548_g))(t49143_ar))(t49131_ar)
    t49145_tp = (((t8548_g))(t49144_ar))(t49127_ar)
    t49146_tp = t5809_g("m EXP 2 = n <=> (BIT0 m) EXP 2 = BIT0(BIT0 n)")
    t49147_ar = (t49146_tp, t49145_tp)
    l49148_pth_even = t301_g(l48429_STANDARDIZE, t9927_g, t49147_ar)
    t49149_ar = t11320_g(PCons(t43764_g, NIL))
    t49150_ar = (((t301_g))(t5977_g))(t5977_g)
    t49151_ar = t11311_g(t49150_ar, PCons(t43739_g, NIL))
    t49152_ar = t11320_g(PCons(t43869_g, PCons(t48297_g, NIL)))
    t49153_c = ((t6377_g))(t43842_g)
    t49154_c = PCons(t49153_c, NIL)
    t49155_c = ((t6377_g))(t43854_g)
    t49156_ar = PCons(t49155_c, t49154_c)
    t49157_ar = t11320_g(t49156_ar)
    t49158_ar = t5809_g("m * 2 * m = 2 * m * m")
    t49159_c = (((t11484_g))(t43859_g))(t49158_ar)
    t49160_c = PCons(t49159_c, NIL)
    t49161_c = ((t6377_g))(t43893_g)
    t49162_ar = PCons(t49161_c, t49160_c)
    t49163_ar = t11320_g(t49162_ar)
    t49164_ar = t5809_g("(m + m * 2 * m) + m = m * 2 * m + m + m")
    t49165_c = (((t11484_g))(t43749_g))(t49164_ar)
    t49166_ar = PCons(t49165_c, NIL)
    t49167_ar = t11320_g(t49166_ar)
    t49168_c = ((t6377_g))(t43842_g)
    t49169_c = PCons(t49168_c, NIL)
    t49170_c = ((t6377_g))(t43854_g)
    t49171_c = PCons(t49170_c, t49169_c)
    t49172_ar = PCons(t42965_g, t49171_c)
    t49173_ar = t11320_g(t49172_ar)
    t49174_ar = t11320_g(PCons(t43952_g, PCons(t43829_g, PCons(t43735_g, NIL))))
    t49175_c = ((t6377_g))(t43893_g)
    t49176_ar = PCons(t49175_c, NIL)
    t49177_ar = t11320_g(t49176_ar)
    t49178_ar = t11441_g("two")
    t49179_ar = t11320_g(PCons(t43165_g, PCons(t43781_g, PCons(t43786_g, NIL))))
    t49180_ar = t5809_g("two = 2")
    t49181_ar = t11400_g(t49180_ar)
    t49182_ar = (((t8548_g))(t49181_ar))(t49179_ar)
    t49183_ar = (((t8548_g))(t49182_ar))(t49178_ar)
    t49184_ar = (((t8548_g))(t49183_ar))(t49177_ar)
    t49185_ar = (((t8548_g))(t49184_ar))(t49174_ar)
    t49186_ar = (((t8548_g))(t49185_ar))(t49173_ar)
    t49187_ar = (((t8548_g))(t49186_ar))(t49167_ar)
    t49188_ar = (((t8548_g))(t49187_ar))(t49163_ar)
    t49189_ar = (((t8548_g))(t49188_ar))(t49157_ar)
    t49190_ar = (((t8548_g))(t49189_ar))(t49152_ar)
    t49191_ar = (((t8548_g))(t49190_ar))(t49151_ar)
    t49192_tp = (((t8548_g))(t49191_ar))(t49149_ar)
    t49193_tp = t5809_g("m EXP 2 = n <=> (BIT1 m) EXP 2 = BIT1(BIT0(m + n))")
    t49194_ar = (t49193_tp, t49192_tp)
    l49195_pth_odd = t301_g(l48429_STANDARDIZE, t9927_g, t49194_ar)
    t49196_ar = t11320_g(PCons(t48349_g, NIL))
    t49197_c = ((t6377_g))(t43848_g)
    t49198_ar = PCons(t49197_c, NIL)
    t49199_ar = t11320_g(t49198_ar)
    t49200_ar = t5809_g("a + b + c:num = b + a + c")
    t49201_c = (((t11484_g))(t43749_g))(t49200_ar)
    t49202_ar = PCons(t49201_c, NIL)
    t49203_ar = t11326_g(t49202_ar)
    t49204_c = ((t6377_g))(t43893_g)
    t49205_c = PCons(t49204_c, PCons(t43854_g, NIL))
    t49206_c = ((t6377_g))(t43744_g)
    t49207_ar = PCons(t49206_c, t49205_c)
    t49208_ar = t11320_g(t49207_ar)
    t49209_ar = t11320_g(PCons(t43744_g, PCons(t43764_g, NIL)))
    t49210_ar = t11320_g(PCons(t48349_g, NIL))
    t49211_c = ((t6377_g))(t43744_g)
    t49212_ar = PCons(t49211_c, NIL)
    t49213_ar = t11320_g(t49212_ar)
    t49214_ar = t5809_g("(n + 16) + p + q + 49 = (n + p + q) + (16 + 49)")
    t49215_c = (((t11484_g))(t43749_g))(t49214_ar)
    t49216_ar = PCons(t49215_c, NIL)
    t49217_ar = t11320_g(t49216_ar)
    t49218_ar = t11320_g(PCons(t48349_g, NIL))
    t49219_ar = t5809_g("(8 * n) * NUMERAL p = (8 * NUMERAL p) * n")
    t49220_c = (((t11484_g))(t43859_g))(t49219_ar)
    t49221_ar = PCons(t49220_c, NIL)
    t49222_ar = t11320_g(t49221_ar)
    t49223_ar = t11320_g(PCons(t43829_g, PCons(t43854_g, NIL)))
    t49224_ar = t11320_g(PCons(t43842_g, PCons(t43848_g, NIL)))
    t49225_ar = t11320_g(PCons(t43952_g, NIL))
    t49226_ar = t11441_g("two")
    t49227_c = ((t6377_g))(t43842_g)
    t49228_c = PCons(t49227_c, NIL)
    t49229_ar = PCons(t43744_g, t49228_c)
    t49230_ar = ((t11330_g))(t49229_ar)
    t49231_ar = t5809_g("16 * (n + 1)")
    t49232_ar = ((t9224_g))(t49231_ar)
    t49233_ar = t5809_g("!m:num. m + n = m + p ==> n = p")
    t49234_ar = t17440_g(PCons(t43759_g, NIL), t49233_ar)
    t49235_ar = t9360_g(t49234_ar)
    t49236_ar = (((t301_g))(t8981_g))(t5870_g)
    t49237_ar = t9477_g(t49236_ar)
    t49238_ar = (((t301_g))(t8981_g))(t5870_g)
    t49239_ar = t9477_g(t49238_ar)
    t49240_ar = t11320_g(PCons(t11517_g, NIL))
    t49241_ar = t11320_g(PCons(t48349_g, NIL))
    t49242_ar = t11320_g(PCons(t43854_g, NIL))
    t49243_c = ((t6377_g))(t43744_g)
    t49244_c = PCons(t49243_c, NIL)
    t49245_c = PCons(t43842_g, t49244_c)
    t49246_ar = PCons(t43813_g, t49245_c)
    t49247_ar = t11320_g(t49246_ar)
    t49248_c = ((t6377_g))(t43893_g)
    t49249_ar = PCons(t49248_c, NIL)
    t49250_ar = t11320_g(t49249_ar)
    t49251_ar = t11441_g("two")
    t49252_ar = t11320_g(PCons(t43786_g, PCons(t43781_g, NIL)))
    t49253_ar = t5809_g("_0 = 0")
    t49254_ar = t17440_g(PCons(t43165_g, NIL), t49253_ar)
    t49255_ar = t8981_g(t49254_ar)
    t49256_ar = t5809_g("two = 2")
    t49257_ar = t11400_g(t49256_ar)
    t49258_ar = (((t8548_g))(t49257_ar))(t49255_ar)
    t49259_ar = (((t8548_g))(t49258_ar))(t49252_ar)
    t49260_ar = (((t8548_g))(t49259_ar))(t49251_ar)
    t49261_ar = (((t8548_g))(t49260_ar))(t49250_ar)
    t49262_ar = (((t8548_g))(t49261_ar))(t49247_ar)
    t49263_ar = (((t8548_g))(t49262_ar))(t49242_ar)
    t49264_ar = (((t8548_g))(t49263_ar))(t49241_ar)
    t49265_ar = (((t8548_g))(t49264_ar))(t49240_ar)
    t49266_ar = (((t8548_g))(t49265_ar))(t49239_ar)
    t49267_ar = (((t8548_g))(t49266_ar))(t49237_ar)
    t49268_ar = (((t8548_g))(t49267_ar))(t9020_g)
    t49269_ar = (((t8548_g))(t49268_ar))(t49235_ar)
    t49270_ar = (((t8548_g))(t49269_ar))(t49232_ar)
    t49271_ar = (((t8548_g))(t49270_ar))(t49230_ar)
    t49272_ar = (((t8548_g))(t49271_ar))(t49226_ar)
    t49273_ar = (((t8548_g))(t49272_ar))(t49225_ar)
    t49274_ar = (((t8548_g))(t49273_ar))(t49224_ar)
    t49275_ar = (((t8548_g))(t49274_ar))(t49223_ar)
    t49276_ar = (((t8548_g))(t49275_ar))(t49222_ar)
    t49277_ar = (((t8548_g))(t49276_ar))(t49218_ar)
    t49278_ar = (((t8548_g))(t49277_ar))(t49217_ar)
    t49279_ar = (((t8548_g))(t49278_ar))(t49213_ar)
    t49280_ar = (((t8548_g))(t49279_ar))(t49210_ar)
    t49281_ar = (((t8548_g))(t49280_ar))(t49209_ar)
    t49282_ar = (((t8548_g))(t49281_ar))(t49208_ar)
    t49283_ar = (((t8548_g))(t49282_ar))(t49203_ar)
    t49284_ar = (((t8548_g))(t49283_ar))(t49199_ar)
    t49285_tp = (((t8548_g))(t49284_ar))(t49196_ar)
    t49286_tp = t5809_g("n + BIT1 _0 = m /\\\n       m EXP 2 = p /\\\n       m + a = BIT0(BIT0 p)\n       ==> (BIT1(BIT1(BIT1 n))) EXP 2 = BIT1(BIT0(BIT0(BIT0 a)))")
    t49287_ar = (t49286_tp, t49285_tp)
    t49288_ar = (((t301_g))(t6678_g))(l48429_STANDARDIZE)
    l49289_pth_qstep = t301_g(t49288_ar, t9927_g, t49287_ar)
    t49290_ar = t11320_g(PCons(t43749_g, NIL))
    t49291_ar = t11320_g(PCons(t43859_g, NIL))
    t49292_ar = t11320_g(PCons(t43848_g, NIL))
    t49293_ar = t9477_g(t8981_g)
    t49294_ar = ((t6067_g))(t47011_g)
    t49295_ar = ((t8871_g))(t49294_ar)
    t49296_ar = t11320_g(PCons(t43859_g, NIL))
    t49297_ar = t11320_g(PCons(t43952_g, PCons(t43842_g, PCons(t43848_g, NIL))))
    t49298_ar = (((t301_g))(t8981_g))(t5870_g)
    t49299_ar = t9477_g(t49298_ar)
    t49300_ar = t8620_g(5, t49299_ar)
    t49301_ar = t9477_g(t8981_g)
    t49302_ar = t11320_g(PCons(t11517_g, NIL))
    t49303_ar = (((t8548_g))(t49302_ar))(t49301_ar)
    t49304_ar = (((t8548_g))(t49303_ar))(t49300_ar)
    t49305_ar = (((t8548_g))(t49304_ar))(t49297_ar)
    t49306_ar = (((t8548_g))(t49305_ar))(t49296_ar)
    t49307_ar = (((t8548_g))(t49306_ar))(t49295_ar)
    t49308_ar = (((t8548_g))(t49307_ar))(t49293_ar)
    t49309_ar = (((t8548_g))(t49308_ar))(t49292_ar)
    t49310_ar = (((t8548_g))(t49309_ar))(t49291_ar)
    t49311_tp = (((t8548_g))(t49310_ar))(t49290_ar)
    t49312_tp = t5809_g("n = l + p * h /\\\n       h + l = m /\\\n       h EXP 2 = a /\\\n       l EXP 2 = c /\\\n       m EXP 2 = d /\\\n       a + c = e /\\\n       e + b = d\n       ==> n EXP 2 = c + p * (b + p * a)")
    t49313_ar = (t49312_tp, t49311_tp)
    t49314_ar = (((t301_g))(t6678_g))(l48429_STANDARDIZE)
    l49315_pth_rec = t301_g(t49314_ar, t9927_g, t49313_ar)
    t49316_ar = t11388_g(PCons(t43869_g, PCons(t43185_g, NIL)))
    t49317_ar = ((t6609_g))(t43829_g)
    t49318_ar = t366_g(4, t49317_ar)
    t49319_c = ((t6377_g))(t49318_ar)
    t49320_ar = PCons(t49319_c, NIL)
    t49321_ar = t11320_g(t49320_ar)
    t49322_ar = t11326_g(PCons(t43739_g, NIL))
    t49323_c = ((t6377_g))(t43893_g)
    t49324_ar = PCons(t49323_c, NIL)
    t49325_ar = t11320_g(t49324_ar)
    t49326_ar = ((t6067_g))(t47011_g)
    t49327_ar = ((t5990_g))(t49326_ar)
    t49328_ar = ((t8871_g))(t49327_ar)
    t49329_ar = t11320_g(PCons(t43829_g, PCons(t43735_g, NIL)))
    t49330_ar = t584_g(1, 4)
    t49337_ar = (((t339_g))((t49331_a) -> begin
    @nospecialize t49331_a
        t49332_ar = ml_isub(t49331_a, 1)
        t49333_tp = t43355_g(t49332_ar)
        t49334_ar = (l48377_suc_tm, t49333_tp)
        t49335_ar = mk_comb(t49334_ar)
        t49336_ar = (((t11253_g))(PCons(t48115_g, NIL)))(t49335_ar)
    return t5870_g(t49336_ar)
end))(t49330_ar)
    t49338_ar = t11320_g(t49337_ar)
    t49339_ar = t11320_g(PCons(t43842_g, PCons(t43854_g, NIL)))
    t49340_ar = t5809_g("b = b' /\\ c = c' /\\ d = d'\n        ==> b + d':num = b' + d /\\ 4 * b + d' = 4 * b' + d")
    t49341_ar = t17440_g(NIL, t49340_ar)
    t49342_ar = t8160_g(t49341_ar)
    t49343_ar = (((t301_g))(t9046_g))(t49342_ar)
    t49344_ar = ((t8739_g))(t49343_ar)
    t49345_ar = t9477_g(t8984_g)
    t49346_ar = ((t5990_g))(t47011_g)
    t49347_ar = ((t8871_g))(t49346_ar)
    t49348_ar = t11320_g(PCons(t43829_g, PCons(t43735_g, NIL)))
    t49349_ar = t584_g(1, 5)
    t49356_ar = (((t339_g))((t49350_a) -> begin
    @nospecialize t49350_a
        t49351_ar = ml_isub(t49350_a, 1)
        t49352_tp = t43355_g(t49351_ar)
        t49353_ar = (l48377_suc_tm, t49352_tp)
        t49354_ar = mk_comb(t49353_ar)
        t49355_ar = (((t11253_g))(PCons(t48115_g, NIL)))(t49354_ar)
    return t5870_g(t49355_ar)
end))(t49349_ar)
    t49357_ar = t11320_g(t49356_ar)
    t49358_ar = t11320_g(PCons(t43842_g, PCons(t43854_g, NIL)))
    t49359_ar = t5809_g("b = b' /\\ c = c' /\\ d = d'\n        ==> 5 * b + c' + d' = 5 * b' + c + d")
    t49360_ar = t17440_g(NIL, t49359_ar)
    t49361_ar = t8160_g(t49360_ar)
    t49362_ar = (((t301_g))(t9046_g))(t49361_ar)
    t49363_ar = ((t8739_g))(t49362_ar)
    t49364_c = ((t6377_g))(t43744_g)
    t49365_ar = PCons(t49364_c, NIL)
    t49366_ar = t11320_g(t49365_ar)
    t49367_ar = t11320_g(PCons(t43744_g, PCons(t43764_g, NIL)))
    t49368_ar = t11320_g(PCons(t43829_g, PCons(t43759_g, NIL)))
    t49369_ar = t11320_g(PCons(t48349_g, NIL))
    t49370_ar = t11320_g(PCons(t43842_g, PCons(t43854_g, NIL)))
    t49371_ar = t11320_g(PCons(t43759_g, PCons(t43869_g, NIL)))
    t49372_ar = ((t284_g))(t8567_g)
    t49373_ar = ((t8728_g))(t49372_ar)
    t49374_ar = ((t11330_g))(NIL)
    t49375_ar = t5809_g("e':num = e")
    t49376_ar = t13728_g(t49375_ar)
    t49377_ar = ((t11330_g))(NIL)
    t49378_ar = t5809_g("a':num = a")
    t49379_ar = t13728_g(t49378_ar)
    t49380_ar = ((t284_g))(t8567_g)
    t49381_ar = ((t8728_g))(t49380_ar)
    t49382_ar = t11441_g("two")
    t49383_ar = ((t11330_g))(NIL)
    t49384_ar = t5809_g("2 * h * m = 2 * m * h")
    t49385_ar = (((t11484_g))(t43859_g))(t49384_ar)
    t49386_ar = t8981_g(t49385_ar)
    t49387_ar = t5809_g("2 * h * l = 2 * l * h")
    t49388_ar = (((t11484_g))(t43859_g))(t49387_ar)
    t49389_ar = t8981_g(t49388_ar)
    t49390_ar = t5809_g("2 * m * l = 2 * l * m")
    t49391_ar = (((t11484_g))(t43859_g))(t49390_ar)
    t49392_ar = t8981_g(t49391_ar)
    t49393_c = t5809_g("e':num = h * h")
    t49394_c = PCons(t49393_c, NIL)
    t49395_c = t5809_g("d' = 2 * m * h")
    t49396_c = PCons(t49395_c, t49394_c)
    t49397_c = t5809_g("c' = 2 * l * h + m * m")
    t49398_c = PCons(t49397_c, t49396_c)
    t49399_c = t5809_g("b' = 2 * l * m")
    t49400_c = PCons(t49399_c, t49398_c)
    t49401_c = t5809_g("a':num = l * l")
    t49402_ar = PCons(t49401_c, t49400_c)
    t49403_ar = t8592_g(t11400_g, t49402_ar)
    t49404_c = t11320_g(PCons(t43952_g, NIL))
    t49405_c = PCons(t49404_c, NIL)
    t49406_ar = t11320_g(PCons(t43749_g, NIL))
    t49407_ar = t11320_g(PCons(t43859_g, NIL))
    t49408_ar = t11320_g(PCons(t43952_g, PCons(t43893_g, PCons(t43842_g, PCons(t43848_g, NIL)))))
    t49409_ar = (((t8548_g))(t49408_ar))(t49407_ar)
    t49410_c = (((t8548_g))(t49409_ar))(t49406_ar)
    t49411_ar = PCons(t49410_c, t49405_c)
    t49413_ar = t5809_g("!p x y z. (x + p * (y + p * z)) EXP 2 =\n                  x * x + p * (2 * x * y + p * ((2 * x * z + y * y) +\n                            p * (2 * y * z + p * z * z)))")
    t49414_ar = (((t9575_g))(t49413_ar))((t49412_a) -> begin
    @nospecialize t49412_a
    return t11320_g(PCons(t49412_a, NIL))
end)
    t49415_ar = t11320_g(PCons(t48349_g, NIL))
    t49416_c = ((t6377_g))(t43893_g)
    t49417_ar = PCons(t49416_c, NIL)
    t49418_ar = t11320_g(t49417_ar)
    t49419_ar = t11441_g("two")
    t49420_ar = t11320_g(PCons(t43786_g, PCons(t43781_g, NIL)))
    t49421_ar = t5809_g("_0 = 0")
    t49422_ar = t17440_g(PCons(t43165_g, NIL), t49421_ar)
    t49423_ar = t8981_g(t49422_ar)
    t49424_ar = t5809_g("two = 2")
    t49425_ar = t11400_g(t49424_ar)
    t49426_ar = (((t8548_g))(t49425_ar))(t49423_ar)
    t49427_ar = (((t8548_g))(t49426_ar))(t49420_ar)
    t49428_ar = (((t8548_g))(t49427_ar))(t49419_ar)
    t49429_ar = (((t8548_g))(t49428_ar))(t49418_ar)
    t49430_ar = (((t8548_g))(t49429_ar))(t49415_ar)
    t49431_ar = (((t8548_g))(t49430_ar))(t49414_ar)
    t49432_ar = (((t8549_g))(t49431_ar))(t49411_ar)
    t49433_ar = (((t8548_g))(t49432_ar))(t49403_ar)
    t49434_ar = (((t8548_g))(t49433_ar))(t49392_ar)
    t49435_ar = (((t8548_g))(t49434_ar))(t49389_ar)
    t49436_ar = (((t8548_g))(t49435_ar))(t49386_ar)
    t49437_ar = (((t8548_g))(t49436_ar))(t49383_ar)
    t49438_ar = (((t8548_g))(t49437_ar))(t49382_ar)
    t49439_ar = (((t8548_g))(t49438_ar))(t49381_ar)
    t49440_ar = (((t8548_g))(t49439_ar))(t49379_ar)
    t49441_ar = (((t8548_g))(t49440_ar))(t49377_ar)
    t49442_ar = (((t8548_g))(t49441_ar))(t49376_ar)
    t49443_ar = (((t8548_g))(t49442_ar))(t49374_ar)
    t49444_ar = (((t8548_g))(t49443_ar))(t49373_ar)
    t49445_ar = (((t8548_g))(t49444_ar))(t49371_ar)
    t49446_ar = (((t8548_g))(t49445_ar))(t49370_ar)
    t49447_ar = (((t8548_g))(t49446_ar))(t49369_ar)
    t49448_ar = (((t8548_g))(t49447_ar))(t49368_ar)
    t49449_ar = (((t8548_g))(t49448_ar))(t49367_ar)
    t49450_ar = (((t8548_g))(t49449_ar))(t49366_ar)
    t49451_ar = (((t8548_g))(t49450_ar))(t9020_g)
    t49452_ar = (((t8548_g))(t49451_ar))(t49363_ar)
    t49453_ar = (((t8548_g))(t49452_ar))(t49358_ar)
    t49454_ar = (((t8548_g))(t49453_ar))(t49357_ar)
    t49455_ar = (((t8548_g))(t49454_ar))(t49348_ar)
    t49456_ar = (((t8548_g))(t49455_ar))(t49347_ar)
    t49457_ar = (((t8548_g))(t49456_ar))(t49345_ar)
    t49458_ar = (((t8548_g))(t49457_ar))(t49344_ar)
    t49459_ar = (((t8548_g))(t49458_ar))(t49339_ar)
    t49460_ar = (((t8548_g))(t49459_ar))(t49338_ar)
    t49461_ar = (((t8548_g))(t49460_ar))(t49329_ar)
    t49462_ar = (((t8548_g))(t49461_ar))(t49328_ar)
    t49463_ar = (((t8548_g))(t49462_ar))(t49325_ar)
    t49464_ar = (((t8548_g))(t49463_ar))(t49322_ar)
    t49465_ar = (((t8548_g))(t49464_ar))(t49321_ar)
    t49466_tp = (((t8548_g))(t49465_ar))(t49316_ar)
    t49467_tp = t5809_g("h EXP 2 = e /\\\n       l EXP 2 = a /\\\n       (l + BIT1 _0 * (m + BIT1 _0 * h)) EXP 2 =\n       a +  BIT1 _0 * (b +  BIT1 _0 * (c +  BIT1 _0 * (d +  BIT1 _0 * e))) /\\\n       (l + BIT0(BIT1 _0) * (m + BIT0(BIT1 _0) * h)) EXP 2 =\n       a + BIT0(BIT1 _0) * (b + BIT0(BIT1 _0) *\n       (c + BIT0(BIT1 _0) * (d + BIT0(BIT1 _0) * e))) /\\\n       (h + BIT0(BIT1 _0) * (m + BIT0(BIT1 _0) * l)) EXP 2 =\n       e + BIT0(BIT1 _0) * (d + BIT0(BIT1 _0) *\n       (c + BIT0(BIT1 _0) * (b + BIT0(BIT1 _0) * a)))\n       ==> (l + p * (m + p * h)) EXP 2 =\n           a + p * (b + p * (c + p * (d + p * e)))")
    t49468_ar = (t49467_tp, t49466_tp)
    l49469_pth_toom3 = t301_g(l48429_STANDARDIZE, t9927_g, t49468_ar)
    t49470_ar = t11320_g(PCons(t43869_g, PCons(t48297_g, NIL)))
    t49471_ar = t5809_g("(2 * 2 * 2 * m) * 2 * 2 * 2 * m = 2 * 2 * 2 * 2 * 2 * 2 * m * m")
    t49472_c = (((t11484_g))(t43859_g))(t49471_ar)
    t49473_ar = PCons(t49472_c, NIL)
    t49474_ar = t11320_g(t49473_ar)
    t49475_ar = t11320_g(PCons(t43952_g, NIL))
    t49476_ar = t11441_g("two")
    t49477_c = ((t6377_g))(t43893_g)
    t49478_ar = PCons(t49477_c, NIL)
    t49479_ar = t11320_g(t49478_ar)
    t49480_ar = t11320_g(PCons(t43781_g, NIL))
    t49481_ar = t5809_g("two = 2")
    t49482_ar = t11400_g(t49481_ar)
    t49483_ar = (((t8548_g))(t49482_ar))(t49480_ar)
    t49484_ar = (((t8548_g))(t49483_ar))(t49479_ar)
    t49485_ar = (((t8548_g))(t49484_ar))(t49476_ar)
    t49486_ar = (((t8548_g))(t49485_ar))(t49475_ar)
    t49487_ar = (((t8548_g))(t49486_ar))(t49474_ar)
    t49488_tp = (((t8548_g))(t49487_ar))(t49470_ar)
    t49489_tp = t5809_g("m EXP 2 = n <=>\n       (BIT0(BIT0(BIT0 m))) EXP 2 = BIT0(BIT0(BIT0(BIT0(BIT0(BIT0 n)))))")
    t49490_ar = (t49489_tp, t49488_tp)
    l49491_pth_even3 = t301_g(l48429_STANDARDIZE, t9927_g, t49490_ar)
    t49492_ar = ((t5977_g))(l49110_NUM_UNSHIFT_CONV)
    t49493_ar = ((t5977_g))(t49492_ar)
    l49494_NUM_UNSHIFT2_CONV = (((t5919_g))(t49493_ar))(l49110_NUM_UNSHIFT_CONV)
    t49495_ar = ((t5977_g))(l49494_NUM_UNSHIFT2_CONV)
    t49496_ar = ((t5977_g))(t49495_ar)
    l49497_NUM_UNSHIFT3_CONV = (((t5919_g))(t49496_ar))(l49110_NUM_UNSHIFT_CONV)
    t49498_ar = ((t5977_g))(l49497_NUM_UNSHIFT3_CONV)
    t49499_ar = ((t5977_g))(t49498_ar)
    l49500_NUM_UNSHIFT4_CONV = (((t5919_g))(t49499_ar))(l49110_NUM_UNSHIFT_CONV)
    l49504_BINOP2_CONV = (t49501_a) -> begin
    @nospecialize t49501_a
        return (t49502_a) -> begin
    @nospecialize t49502_a
            t49503_ar = ((t5977_g))(t49501_a)
    return (((t5991_g))(t49503_ar))(t49502_a)
end
end
    t49505_ar = ((t5990_g))(l49494_NUM_UNSHIFT2_CONV)
    l49506_TOOM3_CONV = (((l49504_BINOP2_CONV))(t49505_ar))(l49500_NUM_UNSHIFT4_CONV)
    t49507_cell = MLRef(nothing)
    t49508_cell = MLRef(nothing)
    t49507_cell[] = (t49509_a) -> begin
    @nospecialize t49509_a
        return (t49510_a) -> begin
    @nospecialize t49510_a
            return (t49511_a) -> begin
    @nospecialize t49511_a
                t49512_scrut = t49511_a
                t49513_m = nothing
                t49514_md = false
                if !t49514_md
                    if (((t49512_scrut) isa Constant) && (ml_equal((getfield((t49512_scrut), :name)), "_0")))
                        t49513_m = l49118_pth_0
                        t49514_md = true
                    end
                end
                if !t49514_md
                    l49515_mtm = nothing
                    if (((t49512_scrut) isa Application) && (((getfield((t49512_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t49512_scrut), :fn)), :name)), "BIT0"))))
                        l49515_mtm = getfield((t49512_scrut), :arg)
                        t49516_scrut = l49515_mtm
                        t49517_m = nothing
                        t49518_md = false
                        if !t49518_md
                            l49519_ptm = nothing
                            if (((t49516_scrut) isa Application) && ((((getfield((t49516_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t49516_scrut), :fn)), :name)), "BIT0"))) && (((getfield((t49516_scrut), :arg)) isa Application) && (((getfield((getfield((t49516_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49516_scrut), :arg)), :fn)), :name)), "BIT0"))))))
                                l49519_ptm = getfield((getfield((t49516_scrut), :arg)), :arg)
                                t49520_ar = ml_isub(t49510_a, 3)
                                l49521_th1 = ((((t49507_cell[]))(t49509_a))(t49520_ar))(l49519_ptm)
                                t49522_ar = concl(l49521_th1)
                                l49523_ntm = rand(t49522_ar)
                                t49524_ar = INST(PCons((l49519_ptm, l48411_m_tm), PCons((l49523_ntm, l48412_n_tm), NIL)), l49491_pth_even3)
                                t49517_m = EQ_MP(t49524_ar, l49521_th1)
                                t49518_md = true
                            end
                        end
                        if !t49518_md
                            t49525_ar = ml_isub(t49510_a, 1)
                            l49526_th1 = ((((t49507_cell[]))(t49509_a))(t49525_ar))(l49515_mtm)
                            t49527_ar = concl(l49526_th1)
                            l49528_ntm = rand(t49527_ar)
                            t49529_ar = INST(PCons((l49515_mtm, l48411_m_tm), PCons((l49528_ntm, l48412_n_tm), NIL)), l49148_pth_even)
                            t49517_m = EQ_MP(t49529_ar, l49526_th1)
                            t49518_md = true
                        end
                        if !t49518_md
                            throw(Match_failure("calc_num.ml", 898, 11))
                        end
                        t49513_m = t49517_m
                        t49514_md = true
                    end
                end
                if !t49514_md
                    l49530_mtm = nothing
                    if (((t49512_scrut) isa Application) && (((getfield((t49512_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t49512_scrut), :fn)), :name)), "BIT1"))))
                        l49530_mtm = getfield((t49512_scrut), :arg)
                        t49531_ifr = nothing
                        if (ml_eq(l49530_mtm, l48374_zero_tm))
                            t49531_ifr = l49126_pth_1
                        else
                            t49532_bl = ml_lt(t49509_a, 100)
                            t49533_br = true
                            if !(t49532_bl)
                                t49533_br = ml_lt(t49510_a, 20)
                            end
                            t49534_bl = t49533_br
                            t49535_br = false
                            if t49534_bl
                                t49536_ar = ml_iadd(t49509_a, t49510_a)
                                t49535_br = ml_lt(t49536_ar, 150)
                            end
                            t49537_ifr = nothing
                            if (t49535_br)
                                t49538_scrut = l49530_mtm
                                t49539_m = nothing
                                t49540_md = false
                                if !t49540_md
                                    l49541_ntm = nothing
                                    if (((t49538_scrut) isa Application) && ((((getfield((t49538_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t49538_scrut), :fn)), :name)), "BIT1"))) && (((getfield((t49538_scrut), :arg)) isa Application) && (((getfield((getfield((t49538_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49538_scrut), :arg)), :fn)), :name)), "BIT1"))))))
                                        l49541_ntm = getfield((getfield((t49538_scrut), :arg)), :arg)
                                        l49542_th1 = (((l48724_NUM_ADD_RULE))(l49541_ntm))(l48379_one_tm)
                                        t49543_ar = concl(l49542_th1)
                                        l49544_mtm = rand(t49543_ar)
                                        l49545_th2 = ((t49508_cell[]))(l49544_mtm)
                                        t49546_ar = concl(l49545_th2)
                                        l49547_ptm = rand(t49546_ar)
                                        t49548_tp = mk_comb((l48372_BIT0_tm, l49547_ptm))
                                        t49549_ar = (l48372_BIT0_tm, t49548_tp)
                                        t49550_ar = mk_comb(t49549_ar)
                                        l49551_atm = (((t48493_cell[]))(t49550_ar))(l49544_mtm)
                                        l49552_th3 = (((l48724_NUM_ADD_RULE))(l49544_mtm))(l49551_atm)
                                        l49553_th4 = INST(PCons((l49551_atm, l48404_a_tm), PCons((l49544_mtm, l48411_m_tm), PCons((l49541_ntm, l48412_n_tm), PCons((l49547_ptm, l48413_p_tm), NIL)))), l49289_pth_qstep)
                                        t49554_ar = (((t6508_g))(l49545_th2))(l49552_th3)
                                        t49555_ar = (((t6508_g))(l49542_th1))(t49554_ar)
                                        t49539_m = (((l48441_QUICK_PROVE_HYP))(t49555_ar))(l49553_th4)
                                        t49540_md = true
                                    end
                                end
                                if !t49540_md
                                    t49556_ar = ml_isub(t49509_a, 1)
                                    l49557_th1 = ((((t49507_cell[]))(t49556_ar))(t49510_a))(l49530_mtm)
                                    t49558_ar = concl(l49557_th1)
                                    l49559_ntm = rand(t49558_ar)
                                    t49560_ar = INST(PCons((l49530_mtm, l48411_m_tm), PCons((l49559_ntm, l48412_n_tm), NIL)), l49195_pth_odd)
                                    l49561_th2 = EQ_MP(t49560_ar, l49557_th1)
                                    t49562_scrut = concl(l49561_th2)
                                    t49563_m = nothing
                                    t49564_md = false
                                    if !t49564_md
                                        l49565_ptm = nothing
                                        l49566_qtm = nothing
                                        if (((t49562_scrut) isa Application) && (((getfield((t49562_scrut), :arg)) isa Application) && (((getfield((getfield((t49562_scrut), :arg)), :arg)) isa Application) && (((getfield((getfield((getfield((t49562_scrut), :arg)), :arg)), :arg)) isa Application) && ((getfield((getfield((getfield((getfield((t49562_scrut), :arg)), :arg)), :arg)), :fn)) isa Application)))))
                                            l49565_ptm = getfield((getfield((getfield((getfield((getfield((t49562_scrut), :arg)), :arg)), :arg)), :fn)), :arg)
                                            l49566_qtm = getfield((getfield((getfield((getfield((t49562_scrut), :arg)), :arg)), :arg)), :arg)
                                            l49567_th3 = (((l48724_NUM_ADD_RULE))(l49565_ptm))(l49566_qtm)
                                            t49568_ar = ((l48435_AP_BIT0))(l49567_th3)
                                            t49569_ar = ((l48437_AP_BIT1))(t49568_ar)
                                            t49563_m = TRANS(l49561_th2, t49569_ar)
                                            t49564_md = true
                                        end
                                    end
                                    if !t49564_md
                                        throw(Match_failure("calc_num.ml", 926, 20))
                                    end
                                    t49539_m = t49563_m
                                    t49540_md = true
                                end
                                if !t49540_md
                                    throw(Match_failure("calc_num.ml", 910, 14))
                                end
                                t49537_ifr = t49539_m
                            else
                                t49570_ar = ml_iadd(t49509_a, t49510_a)
                                t49571_ifr = nothing
                                if (ml_lt(t49570_ar, 800))
                                    t49572_ar = ml_iadd(t49509_a, t49510_a)
                                    l49573_k2 = ml_idiv(t49572_ar, 2)
                                    l49574_th1 = (((l48920_NUM_SHIFT_CONV))(l49573_k2))(t49511_a)
                                    t49575_ar = concl(l49574_th1)
                                    t49576_scrut = rand(t49575_ar)
                                    t49577_m = nothing
                                    t49578_md = false
                                    if !t49578_md
                                        l49579_ltm = nothing
                                        l49580_ptm = nothing
                                        l49581_htm = nothing
                                        if (((t49576_scrut) isa Application) && (((getfield((t49576_scrut), :fn)) isa Application) && (((getfield((t49576_scrut), :arg)) isa Application) && ((getfield((getfield((t49576_scrut), :arg)), :fn)) isa Application))))
                                            l49579_ltm = getfield((getfield((t49576_scrut), :fn)), :arg)
                                            l49580_ptm = getfield((getfield((getfield((t49576_scrut), :arg)), :fn)), :arg)
                                            l49581_htm = getfield((getfield((t49576_scrut), :arg)), :arg)
                                            l49582_th2 = (((l48724_NUM_ADD_RULE))(l49581_htm))(l49579_ltm)
                                            t49583_ar = concl(l49582_th2)
                                            l49584_mtm = rand(t49583_ar)
                                            l49585_th3 = ((t49508_cell[]))(l49581_htm)
                                            l49586_th4 = ((t49508_cell[]))(l49579_ltm)
                                            l49587_th5 = ((t49508_cell[]))(l49584_mtm)
                                            t49588_ar = concl(l49585_th3)
                                            l49589_atm = rand(t49588_ar)
                                            t49590_ar = concl(l49586_th4)
                                            l49591_ctm = rand(t49590_ar)
                                            t49592_ar = concl(l49587_th5)
                                            l49593_dtm = rand(t49592_ar)
                                            l49594_th6 = (((l48724_NUM_ADD_RULE))(l49589_atm))(l49591_ctm)
                                            t49595_ar = concl(l49594_th6)
                                            l49596_etm = rand(t49595_ar)
                                            l49597_btm = (((t48493_cell[]))(l49593_dtm))(l49596_etm)
                                            l49598_th7 = (((l48724_NUM_ADD_RULE))(l49596_etm))(l49597_btm)
                                            t49599_ar = concl(l49598_th7)
                                            l49600_dtm = rand(t49599_ar)
                                            l49601_th8 = INST(PCons((l49589_atm, l48404_a_tm), PCons((l49597_btm, l48405_b_tm), PCons((l49591_ctm, l48406_c_tm), PCons((l49600_dtm, l48407_d_tm), PCons((l49596_etm, l48408_e_tm), PCons((l49581_htm, l48409_h_tm), PCons((l49579_ltm, l48410_l_tm), PCons((l49584_mtm, l48411_m_tm), PCons((t49511_a, l48412_n_tm), PCons((l49580_ptm, l48413_p_tm), NIL)))))))))), l49315_pth_rec)
                                            t49602_ar = t476_g(t6508_g, PCons(l49574_th1, PCons(l49582_th2, PCons(l49585_th3, PCons(l49586_th4, PCons(l49587_th5, PCons(l49594_th6, PCons(l49598_th7, NIL))))))))
                                            l49603_th9 = (((l48441_QUICK_PROVE_HYP))(t49602_ar))(l49601_th8)
                                            t49604_ar = ((t5977_g))(l49110_NUM_UNSHIFT_CONV)
                                            t49605_ar = ((t5977_g))(t49604_ar)
                                            t49606_ar = (((t5919_g))(t49605_ar))(l49110_NUM_UNSHIFT_CONV)
                                            t49607_ar = ((t5977_g))(t49606_ar)
                                            t49577_m = t6333_g(t49607_ar, l49603_th9)
                                            t49578_md = true
                                        end
                                    end
                                    if !t49578_md
                                        throw(Match_failure("calc_num.ml", 933, 14))
                                    end
                                    t49571_ifr = t49577_m
                                else
                                    t49608_ar = ml_iadd(t49509_a, t49510_a)
                                    l49609_k3 = ml_idiv(t49608_ar, 3)
                                    t49610_ar = ((l48920_NUM_SHIFT_CONV))(l49609_k3)
                                    t49611_ar = ((t5977_g))(t49610_ar)
                                    t49612_ar = ((t5977_g))(t49611_ar)
                                    t49613_ar = ((l48920_NUM_SHIFT_CONV))(l49609_k3)
                                    l49614_th0 = t5919_g(t49613_ar, t49612_ar, t49511_a)
                                    t49615_ar = concl(l49614_th0)
                                    t49616_scrut = rand(t49615_ar)
                                    t49617_m = nothing
                                    t49618_md = false
                                    if !t49618_md
                                        l49619_ltm = nothing
                                        l49620_ptm = nothing
                                        l49621_mtm = nothing
                                        l49622_htm = nothing
                                        if (((t49616_scrut) isa Application) && (((getfield((t49616_scrut), :fn)) isa Application) && (((getfield((t49616_scrut), :arg)) isa Application) && (((getfield((getfield((t49616_scrut), :arg)), :fn)) isa Application) && (((getfield((getfield((t49616_scrut), :arg)), :arg)) isa Application) && (((getfield((getfield((getfield((t49616_scrut), :arg)), :arg)), :fn)) isa Application) && (((getfield((getfield((getfield((t49616_scrut), :arg)), :arg)), :arg)) isa Application) && ((getfield((getfield((getfield((getfield((t49616_scrut), :arg)), :arg)), :arg)), :fn)) isa Application))))))))
                                            l49619_ltm = getfield((getfield((t49616_scrut), :fn)), :arg)
                                            l49620_ptm = getfield((getfield((getfield((t49616_scrut), :arg)), :fn)), :arg)
                                            l49621_mtm = getfield((getfield((getfield((getfield((t49616_scrut), :arg)), :arg)), :fn)), :arg)
                                            l49622_htm = getfield((getfield((getfield((getfield((t49616_scrut), :arg)), :arg)), :arg)), :arg)
                                            l49623_th1 = ((t49508_cell[]))(l49622_htm)
                                            l49624_th2 = ((t49508_cell[]))(l49619_ltm)
                                            t49625_ar = concl(l49624_th2)
                                            l49626_atm = rand(t49625_ar)
                                            t49627_ar = concl(l49623_th1)
                                            l49628_etm = rand(t49627_ar)
                                            l49629_lnum = ((t48442_cell[]))(l49619_ltm)
                                            l49630_mnum = ((t48442_cell[]))(l49621_mtm)
                                            l49631_hnum = ((t48442_cell[]))(l49622_htm)
                                            t49632_ar = bn_mul_slash(l48403_num_2, l49629_lnum)
                                            t49633_ar = bn_mul_slash(t49632_ar, l49630_mnum)
                                            t49634_ar = ((t43244_g))(t49633_ar)
                                            l49635_btm = rand(t49634_ar)
                                            t49636_ar = bn_mul_slash(l48403_num_2, l49629_lnum)
                                            t49637_ar = bn_mul_slash(t49636_ar, l49631_hnum)
                                            t49638_ar = bn_mul_slash(l49630_mnum, l49630_mnum)
                                            t49639_ar = bn_add_slash(t49638_ar, t49637_ar)
                                            t49640_ar = ((t43244_g))(t49639_ar)
                                            l49641_ctm = rand(t49640_ar)
                                            t49642_ar = bn_mul_slash(l48403_num_2, l49631_hnum)
                                            t49643_ar = bn_mul_slash(t49642_ar, l49630_mnum)
                                            t49644_ar = ((t43244_g))(t49643_ar)
                                            l49645_dtm = rand(t49644_ar)
                                            l49646_th = INST(PCons((l49626_atm, l48404_a_tm), PCons((l49635_btm, l48405_b_tm), PCons((l49641_ctm, l48406_c_tm), PCons((l49645_dtm, l48407_d_tm), PCons((l49628_etm, l48408_e_tm), PCons((l49622_htm, l48409_h_tm), PCons((l49621_mtm, l48411_m_tm), PCons((l49619_ltm, l48410_l_tm), PCons((l49620_ptm, l48413_p_tm), NIL))))))))), l49469_pth_toom3)
                                            t49647_ar = (((l49504_BINOP2_CONV))(l49506_TOOM3_CONV))(l49506_TOOM3_CONV)
                                            t49648_ar = (((l49504_BINOP2_CONV))(l49506_TOOM3_CONV))(t49647_ar)
                                            t49649_ar = ((t5977_g))(t49648_ar)
                                            t49650_ar = ((t5977_g))(t49649_ar)
                                            t49651_ar = (((l49504_BINOP2_CONV))(t49650_ar))(l49506_TOOM3_CONV)
                                            l49652_th_ = t6333_g(t49651_ar, l49646_th)
                                            t49653_ar = concl(l49652_th_)
                                            t49654_ar = ((t5817_g))(t49653_ar)
                                            t49655_ar = rand(t49654_ar)
                                            t49656_ar = rand(t49655_ar)
                                            t49657_scrut = ((t2141_g))(t49656_ar)
                                            t49658_m = nothing
                                            t49659_md = false
                                            if !t49659_md
                                                l49662_tm3 = nothing
                                                l49661_tm4 = nothing
                                                l49660_tm5 = nothing
                                                if (((t49657_scrut) isa PCons) && (((getfield((t49657_scrut), :tail)) isa PCons) && (((getfield((getfield((t49657_scrut), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((t49657_scrut), :tail)), :tail)), :tail)) isa PNil))))
                                                    l49662_tm3 = getfield((t49657_scrut), :head)
                                                    l49661_tm4 = getfield((getfield((t49657_scrut), :tail)), :head)
                                                    l49660_tm5 = getfield((getfield((getfield((t49657_scrut), :tail)), :tail)), :head)
                                                    t49663_ar = ((t5817_g))(l49662_tm3)
                                                    t49664_ar = ((t5817_g))(t49663_ar)
                                                    l49665_th3 = ((t49508_cell[]))(t49664_ar)
                                                    t49666_ar = ((t5817_g))(l49661_tm4)
                                                    t49667_ar = ((t5817_g))(t49666_ar)
                                                    l49668_th4 = ((t49508_cell[]))(t49667_ar)
                                                    t49669_ar = ((t5817_g))(l49660_tm5)
                                                    t49670_ar = ((t5817_g))(t49669_ar)
                                                    l49671_th5 = ((t49508_cell[]))(t49670_ar)
                                                    t49672_ar = t476_g(t6508_g, PCons(l49623_th1, PCons(l49624_th2, PCons(l49665_th3, PCons(l49668_th4, PCons(l49671_th5, NIL))))))
                                                    t49658_m = (((t6613_g))(l49652_th_))(t49672_ar)
                                                    t49659_md = true
                                                end
                                            end
                                            if !t49659_md
                                                throw(Match_failure("calc_num.ml", 977, 14))
                                            end
                                            t49617_m = t49658_m
                                            t49618_md = true
                                        end
                                    end
                                    if !t49618_md
                                        throw(Match_failure("calc_num.ml", 958, 14))
                                    end
                                    t49571_ifr = t49617_m
                                end
                                t49537_ifr = t49571_ifr
                            end
                            t49531_ifr = t49537_ifr
                        end
                        t49513_m = t49531_ifr
                        t49514_md = true
                    end
                end
                if !t49514_md
                    throw(Match_failure("calc_num.ml", 895, 6))
                end
    return t49513_m
end
end
end
    t49508_cell[] = (t49673_a) -> begin
    @nospecialize t49673_a
        t49674_lv = ((l48463_bitcounts))(t49673_a)
        l49675_w = getfield((t49674_lv), 1)
        l49676_z = getfield((t49674_lv), 2)
    return ((((t49507_cell[]))(l49675_w))(l49676_z))(t49673_a)
end
    l49677_NUM_SQUARE_RULE = t49508_cell[]
    l49681_QUICK_PROVE_HYP = (t49678_a) -> begin
    @nospecialize t49678_a
        return (t49679_a) -> begin
    @nospecialize t49679_a
            t49680_ar = DEDUCT_ANTISYM_RULE(t49678_a, t49679_a)
    return EQ_MP(t49680_ar, t49678_a)
end
end
    t49682_tp = t17435_g(PCons(t43165_g, PCons(t43829_g, NIL)))
    t49683_tp = t5809_g("_0 * n = _0 /\\ m * _0 = _0")
    t49684_ar = (t49683_tp, t49682_tp)
    t49685_ar = (((t301_g))(t6602_g))(l48429_STANDARDIZE)
    t49686_lv = t301_g(t49685_ar, t9927_g, t49684_ar)
    l49687_pth_0l = getfield((t49686_lv), 1)
    l49688_pth_0r = getfield((t49686_lv), 2)
    t49689_tp = t17435_g(PCons(t43165_g, PCons(t43829_g, NIL)))
    t49690_tp = t5809_g("(BIT1 _0) * n = n /\\ m * (BIT1 _0) = m")
    t49691_ar = (t49690_tp, t49689_tp)
    t49692_ar = (((t301_g))(t6602_g))(l48429_STANDARDIZE)
    t49693_lv = t301_g(t49692_ar, t9927_g, t49691_ar)
    l49694_pth_1l = getfield((t49693_lv), 1)
    l49695_pth_1r = getfield((t49693_lv), 2)
    t49696_c = ((t6377_g))(t43854_g)
    t49697_ar = PCons(t49696_c, PCons(t43869_g, PCons(t48297_g, NIL)))
    t49698_ar = t11320_g(t49697_ar)
    t49699_ar = t5809_g("m * 2 * n = 2 * m * n")
    t49700_c = (((t11484_g))(t43859_g))(t49699_ar)
    t49701_ar = PCons(t49700_c, NIL)
    t49702_ar = t11320_g(t49701_ar)
    t49703_c = ((t6377_g))(t43893_g)
    t49704_ar = PCons(t49703_c, NIL)
    t49705_ar = t11320_g(t49704_ar)
    t49706_ar = t11320_g(PCons(t43781_g, NIL))
    t49707_ar = (((t8548_g))(t49706_ar))(t49705_ar)
    t49708_ar = (((t8548_g))(t49707_ar))(t49702_ar)
    t49709_tp = (((t8548_g))(t49708_ar))(t49698_ar)
    t49710_tp = t5809_g("(m * n = p <=> (BIT0 m) * n = BIT0 p) /\\\n       (m * n = p <=> m * BIT0 n = BIT0 p)")
    t49711_ar = (t49710_tp, t49709_tp)
    t49712_ar = (((t301_g))(t6602_g))(l48429_STANDARDIZE)
    t49713_lv = t301_g(t49712_ar, t9927_g, t49711_ar)
    l49714_pth_evenl = getfield((t49713_lv), 1)
    l49715_pth_evenr = getfield((t49713_lv), 2)
    t49716_ar = t11320_g(PCons(t48297_g, NIL))
    t49717_c = ((t6377_g))(t43854_g)
    t49718_ar = PCons(t49717_c, PCons(t43869_g, PCons(t43764_g, NIL)))
    t49719_ar = t11320_g(t49718_ar)
    t49720_ar = t5809_g("m + m * 2 * n = 2 * m * n + m")
    t49721_c = t17440_g(PCons(t43859_g, PCons(t43739_g, NIL)), t49720_ar)
    t49722_ar = PCons(t49721_c, NIL)
    t49723_ar = t11320_g(t49722_ar)
    t49724_ar = t11320_g(PCons(t43829_g, NIL))
    t49725_c = ((t6377_g))(t43893_g)
    t49726_ar = PCons(t49725_c, NIL)
    t49727_ar = t11320_g(t49726_ar)
    t49728_ar = t11320_g(PCons(t43781_g, PCons(t43786_g, NIL)))
    t49729_ar = (((t8548_g))(t49728_ar))(t49727_ar)
    t49730_ar = (((t8548_g))(t49729_ar))(t49724_ar)
    t49731_ar = (((t8548_g))(t49730_ar))(t49723_ar)
    t49732_ar = (((t8548_g))(t49731_ar))(t49719_ar)
    t49733_tp = (((t8548_g))(t49732_ar))(t49716_ar)
    t49734_tp = t5809_g("(m * n = p <=> BIT1 m * n = BIT0 p + n) /\\\n       (m * n = p <=> m * BIT1 n = BIT0 p + m)")
    t49735_ar = (t49734_tp, t49733_tp)
    t49736_ar = (((t301_g))(t6602_g))(l48429_STANDARDIZE)
    t49737_lv = t301_g(t49736_ar, t9927_g, t49735_ar)
    l49738_pth_oddl = getfield((t49737_lv), 1)
    l49739_pth_oddr = getfield((t49737_lv), 2)
    t49740_ar = t11320_g(PCons(t43749_g, NIL))
    t49741_ar = t11320_g(PCons(t43859_g, NIL))
    t49742_ar = t11320_g(PCons(t43893_g, PCons(t43842_g, PCons(t43848_g, NIL))))
    t49743_ar = t9477_g(t8981_g)
    t49744_c = ((t6377_g))(t43744_g)
    t49745_ar = PCons(t49744_c, PCons(t43829_g, PCons(t43759_g, NIL)))
    t49746_ar = t11320_g(t49745_ar)
    t49747_ar = t11320_g(PCons(t43842_g, PCons(t43848_g, NIL)))
    t49748_c = ((t6377_g))(t43893_g)
    t49749_ar = PCons(t49748_c, NIL)
    t49750_ar = t11320_g(t49749_ar)
    t49751_ar = t5809_g("((n + p) + n) + 1 = (p + (n + n)) + 1")
    t49752_c = (((t11484_g))(t43749_g))(t49751_ar)
    t49753_c = PCons(t49752_c, NIL)
    t49754_ar = PCons(t43813_g, t49753_c)
    t49755_ar = t11320_g(t49754_ar)
    t49756_ar = (((t301_g))(t8981_g))(t5870_g)
    t49757_ar = t9477_g(t49756_ar)
    t49758_ar = t8620_g(4, t49757_ar)
    t49759_c = ((t6377_g))(t43893_g)
    t49760_c = PCons(t49759_c, NIL)
    t49761_ar = PCons(t43952_g, t49760_c)
    t49762_ar = t11320_g(t49761_ar)
    t49763_ar = (((t301_g))(t8981_g))(t5870_g)
    t49764_ar = t9571_g(t49763_ar)
    t49765_ar = t11320_g(PCons(t43786_g, PCons(t11517_g, NIL)))
    t49766_ar = t5809_g("two = 2")
    t49767_ar = t11400_g(t49766_ar)
    t49768_ar = (((t8548_g))(t49767_ar))(t49765_ar)
    t49769_ar = (((t8548_g))(t49768_ar))(t49764_ar)
    t49770_ar = (((t8548_g))(t49769_ar))(t49762_ar)
    t49771_ar = (((t8548_g))(t49770_ar))(t49758_ar)
    t49772_ar = (((t8548_g))(t49771_ar))(t49755_ar)
    t49773_ar = (((t8548_g))(t49772_ar))(t49750_ar)
    t49774_ar = (((t8548_g))(t49773_ar))(t49747_ar)
    t49775_ar = (((t8548_g))(t49774_ar))(t49746_ar)
    t49776_ar = (((t8548_g))(t49775_ar))(t49743_ar)
    t49777_ar = (((t8548_g))(t49776_ar))(t49742_ar)
    t49778_ar = (((t8548_g))(t49777_ar))(t49741_ar)
    t49779_tp = (((t8548_g))(t49778_ar))(t49740_ar)
    t49780_tp = t5809_g("n + p = m /\\ SUC(m + n) = a /\\ p EXP 2 = b /\\ a EXP 2 = c /\\ b + d = c\n        ==> ((BIT1 m) * (BIT1 n) = d)")
    t49781_ar = (t49780_tp, t49779_tp)
    t49782_ar = (((t301_g))(t6687_g))(l48429_STANDARDIZE)
    l49783_pth_oo1 = t301_g(t49782_ar, t9927_g, t49781_ar)
    t49784_ar = INST(PCons((l48412_n_tm, l48411_m_tm), PCons((l48411_m_tm, l48412_n_tm), NIL)), l49783_pth_oo1)
    l49785_pth_oo2 = (((t11273_g))(PCons(t43833_g, NIL)))(t49784_ar)
    t49786_ar = t11320_g(PCons(t43735_g, PCons(t43829_g, PCons(t43764_g, NIL))))
    t49787_ar = (((t301_g))(t8981_g))(t5870_g)
    t49788_ar = t9477_g(t49787_ar)
    t49789_ar = t5809_g("_0 = 0")
    t49790_ar = t17440_g(PCons(t43165_g, NIL), t49789_ar)
    t49791_ar = t8981_g(t49790_ar)
    t49792_ar = (((t8548_g))(t49791_ar))(t49788_ar)
    t49793_tp = (((t8548_g))(t49792_ar))(t49786_ar)
    t49794_tp = t5809_g("SUC(_0 + m) = p ==> (p * n = a + n <=> m * n = a)")
    t49795_ar = (t49794_tp, t49793_tp)
    t49796_ar = (((t301_g))(t6687_g))(l48429_STANDARDIZE)
    l49797_pth_recodel = t301_g(t49796_ar, t9927_g, t49795_ar)
    t49798_ar = t11320_g(PCons(t43735_g, PCons(t43829_g, PCons(t43764_g, NIL))))
    t49799_ar = (((t301_g))(t8981_g))(t5870_g)
    t49800_ar = t9477_g(t49799_ar)
    t49801_ar = t5809_g("_0 = 0")
    t49802_ar = t17440_g(PCons(t43165_g, NIL), t49801_ar)
    t49803_ar = t8981_g(t49802_ar)
    t49804_ar = t11326_g(PCons(t43833_g, NIL))
    t49805_ar = (((t8548_g))(t49804_ar))(t49803_ar)
    t49806_ar = (((t8548_g))(t49805_ar))(t49800_ar)
    t49807_tp = (((t8548_g))(t49806_ar))(t49798_ar)
    t49808_tp = t5809_g("SUC(_0 + n) = p ==> (m * p = a + m <=> m * n = a)")
    t49809_ar = (t49808_tp, t49807_tp)
    t49810_ar = (((t301_g))(t6687_g))(l48429_STANDARDIZE)
    l49811_pth_recoder = t301_g(t49810_ar, t9927_g, t49809_ar)
    t49812_cell = MLRef(nothing)
    t49812_cell[] = (t49813_a) -> begin
    @nospecialize t49813_a
        return (t49814_a) -> begin
    @nospecialize t49814_a
            return (t49815_a) -> begin
    @nospecialize t49815_a
                return (t49816_a) -> begin
    @nospecialize t49816_a
                    t49817_scrut = (t49815_a, t49816_a)
                    t49818_m = nothing
                    t49819_md = false
                    if !t49819_md
                        if (((getfield((t49817_scrut), 1)) isa Constant) && (ml_equal((getfield((getfield((t49817_scrut), 1)), :name)), "_0")))
                            t49818_m = INST(PCons((t49816_a, l48412_n_tm), NIL), l49687_pth_0l)
                            t49819_md = true
                        end
                    end
                    if !t49819_md
                        if (((getfield((t49817_scrut), 2)) isa Constant) && (ml_equal((getfield((getfield((t49817_scrut), 2)), :name)), "_0")))
                            t49818_m = INST(PCons((t49815_a, l48411_m_tm), NIL), l49688_pth_0r)
                            t49819_md = true
                        end
                    end
                    if !t49819_md
                        if (((getfield((t49817_scrut), 1)) isa Application) && ((((getfield((getfield((t49817_scrut), 1)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49817_scrut), 1)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((t49817_scrut), 1)), :arg)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49817_scrut), 1)), :arg)), :name)), "_0")))))
                            t49818_m = INST(PCons((t49816_a, l48412_n_tm), NIL), l49694_pth_1l)
                            t49819_md = true
                        end
                    end
                    if !t49819_md
                        if (((getfield((t49817_scrut), 2)) isa Application) && ((((getfield((getfield((t49817_scrut), 2)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49817_scrut), 2)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((t49817_scrut), 2)), :arg)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49817_scrut), 2)), :arg)), :name)), "_0")))))
                            t49818_m = INST(PCons((t49815_a, l48411_m_tm), NIL), l49695_pth_1r)
                            t49819_md = true
                        end
                    end
                    if !t49819_md
                        l49820_mtm = nothing
                        if (((getfield((t49817_scrut), 1)) isa Application) && (((getfield((getfield((t49817_scrut), 1)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49817_scrut), 1)), :fn)), :name)), "BIT0"))))
                            l49820_mtm = getfield((getfield((t49817_scrut), 1)), :arg)
                            t49821_ar = ml_isub(t49813_a, 1)
                            l49822_th0 = (((((t49812_cell[]))(t49821_ar))(t49814_a))(l49820_mtm))(t49816_a)
                            t49823_ar = concl(l49822_th0)
                            t49824_tp = rand(t49823_ar)
                            t49825_c = (t49824_tp, l48413_p_tm)
                            t49826_c = PCons(t49825_c, NIL)
                            t49827_c = PCons((t49816_a, l48412_n_tm), t49826_c)
                            t49828_ar = PCons((l49820_mtm, l48411_m_tm), t49827_c)
                            l49829_th1 = INST(t49828_ar, l49714_pth_evenl)
                            t49818_m = EQ_MP(l49829_th1, l49822_th0)
                            t49819_md = true
                        end
                    end
                    if !t49819_md
                        l49830_ntm = nothing
                        if (((getfield((t49817_scrut), 2)) isa Application) && (((getfield((getfield((t49817_scrut), 2)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49817_scrut), 2)), :fn)), :name)), "BIT0"))))
                            l49830_ntm = getfield((getfield((t49817_scrut), 2)), :arg)
                            t49831_ar = ml_isub(t49814_a, 1)
                            l49832_th0 = (((((t49812_cell[]))(t49813_a))(t49831_ar))(t49815_a))(l49830_ntm)
                            t49833_ar = concl(l49832_th0)
                            t49834_tp = rand(t49833_ar)
                            t49835_c = (t49834_tp, l48413_p_tm)
                            t49836_c = PCons(t49835_c, NIL)
                            t49837_c = PCons((l49830_ntm, l48412_n_tm), t49836_c)
                            t49838_ar = PCons((t49815_a, l48411_m_tm), t49837_c)
                            l49839_th1 = INST(t49838_ar, l49715_pth_evenr)
                            t49818_m = EQ_MP(l49839_th1, l49832_th0)
                            t49819_md = true
                        end
                    end
                    if !t49819_md
                        l49840_mtm = nothing
                        l49841_ntm = nothing
                        if ((((getfield((t49817_scrut), 1)) isa Application) && (((getfield((getfield((t49817_scrut), 1)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49817_scrut), 1)), :fn)), :name)), "BIT1")))) && (((getfield((t49817_scrut), 2)) isa Application) && (((getfield((getfield((t49817_scrut), 2)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49817_scrut), 2)), :fn)), :name)), "BIT1")))))
                            l49840_mtm = getfield((getfield((t49817_scrut), 1)), :arg)
                            l49841_ntm = getfield((getfield((t49817_scrut), 2)), :arg)
                            t49842_bl = ml_le(t49813_a, 50)
                            t49843_br = true
                            if !(t49842_bl)
                                t49844_bl = ml_le(t49814_a, 50)
                                t49845_br = true
                                if !(t49844_bl)
                                    t49846_ar = bn_num_of_int(t49814_a)
                                    t49847_ar = bn_num_of_int(t49813_a)
                                    t49848_ar = bn_num_of_int(t49813_a)
                                    t49849_ar = bn_mul_slash(t49848_ar, t49847_ar)
                                    t49850_bl = bn_le_slash(t49849_ar, t49846_ar)
                                    t49851_br = true
                                    if !(t49850_bl)
                                        t49852_ar = bn_num_of_int(t49813_a)
                                        t49853_ar = bn_num_of_int(t49814_a)
                                        t49854_ar = bn_num_of_int(t49814_a)
                                        t49855_ar = bn_mul_slash(t49854_ar, t49853_ar)
                                        t49851_br = bn_le_slash(t49855_ar, t49852_ar)
                                    end
                                    t49845_br = t49851_br
                                end
                                t49843_br = t49845_br
                            end
                            t49856_ifr = nothing
                            if (t49843_br)
                                t49857_scrut = (l49840_mtm, l49841_ntm)
                                t49858_m = nothing
                                t49859_md = false
                                if !t49859_md
                                    if (((getfield((t49857_scrut), 1)) isa Application) && ((((getfield((getfield((t49857_scrut), 1)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49857_scrut), 1)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((t49857_scrut), 1)), :arg)) isa Application) && (((getfield((getfield((getfield((t49857_scrut), 1)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t49857_scrut), 1)), :arg)), :fn)), :name)), "BIT1"))))))
                                        l49860_th1 = (((l48725_NUM_ADC_RULE))(l48374_zero_tm))(t49815_a)
                                        t49861_ar = concl(l49860_th1)
                                        l49862_ptm = rand(t49861_ar)
                                        l49863_th2 = (((((t49812_cell[]))(t49813_a))(t49814_a))(l49862_ptm))(t49816_a)
                                        t49864_ar = concl(l49863_th2)
                                        t49865_ar = rand(t49864_ar)
                                        l49866_atm = (((t48493_cell[]))(t49865_ar))(t49816_a)
                                        l49867_th3 = INST(PCons((t49815_a, l48411_m_tm), PCons((t49816_a, l48412_n_tm), PCons((l49862_ptm, l48413_p_tm), PCons((l49866_atm, l48404_a_tm), NIL)))), l49797_pth_recodel)
                                        l49868_th4 = t6468_g(l49860_th1, l49867_th3)
                                        t49869_ar = (((l48724_NUM_ADD_RULE))(l49866_atm))(t49816_a)
                                        t49870_ar = t5870_g(t49869_ar)
                                        t49871_ar = TRANS(l49863_th2, t49870_ar)
                                        t49858_m = EQ_MP(l49868_th4, t49871_ar)
                                        t49859_md = true
                                    end
                                end
                                if !t49859_md
                                    if (((getfield((t49857_scrut), 2)) isa Application) && ((((getfield((getfield((t49857_scrut), 2)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49857_scrut), 2)), :fn)), :name)), "BIT1"))) && (((getfield((getfield((t49857_scrut), 2)), :arg)) isa Application) && (((getfield((getfield((getfield((t49857_scrut), 2)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t49857_scrut), 2)), :arg)), :fn)), :name)), "BIT1"))))))
                                        l49872_th1 = (((l48725_NUM_ADC_RULE))(l48374_zero_tm))(t49816_a)
                                        t49873_ar = concl(l49872_th1)
                                        l49874_ptm = rand(t49873_ar)
                                        l49875_th2 = (((((t49812_cell[]))(t49813_a))(t49814_a))(t49815_a))(l49874_ptm)
                                        t49876_ar = concl(l49875_th2)
                                        t49877_ar = rand(t49876_ar)
                                        l49878_atm = (((t48493_cell[]))(t49877_ar))(t49815_a)
                                        l49879_th3 = INST(PCons((t49815_a, l48411_m_tm), PCons((t49816_a, l48412_n_tm), PCons((l49874_ptm, l48413_p_tm), PCons((l49878_atm, l48404_a_tm), NIL)))), l49811_pth_recoder)
                                        l49880_th4 = t6468_g(l49872_th1, l49879_th3)
                                        t49881_ar = (((l48724_NUM_ADD_RULE))(l49878_atm))(t49815_a)
                                        t49882_ar = t5870_g(t49881_ar)
                                        t49883_ar = TRANS(l49875_th2, t49882_ar)
                                        t49858_m = EQ_MP(l49880_th4, t49883_ar)
                                        t49859_md = true
                                    end
                                end
                                if !t49859_md
                                    t49884_ifr = nothing
                                    if (ml_le(t49813_a, t49814_a))
                                        t49885_ar = ml_isub(t49813_a, 1)
                                        l49886_th0 = (((((t49812_cell[]))(t49885_ar))(t49814_a))(l49840_mtm))(t49816_a)
                                        t49887_ar = concl(l49886_th0)
                                        l49888_ptm = rand(t49887_ar)
                                        t49889_ar = INST(PCons((l49840_mtm, l48411_m_tm), PCons((t49816_a, l48412_n_tm), PCons((l49888_ptm, l48413_p_tm), NIL))), l49738_pth_oddl)
                                        l49890_th1 = EQ_MP(t49889_ar, l49886_th0)
                                        t49891_ar = concl(l49890_th1)
                                        t49892_ar = rand(t49891_ar)
                                        l49893_tm1 = ((t5817_g))(t49892_ar)
                                        t49894_ar = (((l48724_NUM_ADD_RULE))(l49893_tm1))(t49816_a)
                                        t49884_ifr = TRANS(l49890_th1, t49894_ar)
                                    else
                                        t49895_ar = ml_isub(t49814_a, 1)
                                        l49896_th0 = (((((t49812_cell[]))(t49813_a))(t49895_ar))(t49815_a))(l49841_ntm)
                                        t49897_ar = concl(l49896_th0)
                                        l49898_ptm = rand(t49897_ar)
                                        t49899_ar = INST(PCons((t49815_a, l48411_m_tm), PCons((l49841_ntm, l48412_n_tm), PCons((l49898_ptm, l48413_p_tm), NIL))), l49739_pth_oddr)
                                        l49900_th1 = EQ_MP(t49899_ar, l49896_th0)
                                        t49901_ar = concl(l49900_th1)
                                        t49902_ar = rand(t49901_ar)
                                        l49903_tm1 = ((t5817_g))(t49902_ar)
                                        t49904_ar = (((l48724_NUM_ADD_RULE))(l49903_tm1))(t49815_a)
                                        t49884_ifr = TRANS(l49900_th1, t49904_ar)
                                    end
                                    t49858_m = t49884_ifr
                                    t49859_md = true
                                end
                                if !t49859_md
                                    throw(Match_failure("calc_num.ml", 1055, 12))
                                end
                                t49856_ifr = t49858_m
                            else
                                l49905_mval = ((t48442_cell[]))(l49840_mtm)
                                l49906_nval = ((t48442_cell[]))(l49841_ntm)
                                t49907_ifr = nothing
                                if (bn_le_slash(l49906_nval, l49905_mval))
                                    t49908_ar = bn_sub_slash(l49905_mval, l49906_nval)
                                    t49909_ar = ((t43244_g))(t49908_ar)
                                    l49910_ptm = rand(t49909_ar)
                                    l49911_th2 = (((l48724_NUM_ADD_RULE))(l49841_ntm))(l49910_ptm)
                                    l49912_th3 = (((l48725_NUM_ADC_RULE))(l49840_mtm))(l49841_ntm)
                                    t49913_ar = concl(l49912_th3)
                                    l49914_atm = rand(t49913_ar)
                                    l49915_th4 = ((l49677_NUM_SQUARE_RULE))(l49910_ptm)
                                    t49916_ar = concl(l49915_th4)
                                    l49917_btm = rand(t49916_ar)
                                    l49918_th5 = ((l49677_NUM_SQUARE_RULE))(l49914_atm)
                                    t49919_ar = concl(l49918_th5)
                                    l49920_ctm = rand(t49919_ar)
                                    l49921_dtm = (((t48493_cell[]))(l49920_ctm))(l49917_btm)
                                    l49922_th6 = (((l48724_NUM_ADD_RULE))(l49917_btm))(l49921_dtm)
                                    l49923_th1 = INST(PCons((l49914_atm, l48404_a_tm), PCons((l49917_btm, l48405_b_tm), PCons((l49920_ctm, l48406_c_tm), PCons((l49921_dtm, l48407_d_tm), PCons((l49840_mtm, l48411_m_tm), PCons((l49841_ntm, l48412_n_tm), PCons((l49910_ptm, l48413_p_tm), NIL))))))), l49783_pth_oo1)
                                    t49924_ar = t476_g(t6508_g, PCons(l49911_th2, PCons(l49912_th3, PCons(l49915_th4, PCons(l49918_th5, PCons(l49922_th6, NIL))))))
                                    t49907_ifr = (((l49681_QUICK_PROVE_HYP))(t49924_ar))(l49923_th1)
                                else
                                    t49925_ar = bn_sub_slash(l49906_nval, l49905_mval)
                                    t49926_ar = ((t43244_g))(t49925_ar)
                                    l49927_ptm = rand(t49926_ar)
                                    l49928_th2 = (((l48724_NUM_ADD_RULE))(l49840_mtm))(l49927_ptm)
                                    l49929_th3 = (((l48725_NUM_ADC_RULE))(l49841_ntm))(l49840_mtm)
                                    t49930_ar = concl(l49929_th3)
                                    l49931_atm = rand(t49930_ar)
                                    l49932_th4 = ((l49677_NUM_SQUARE_RULE))(l49927_ptm)
                                    t49933_ar = concl(l49932_th4)
                                    l49934_btm = rand(t49933_ar)
                                    l49935_th5 = ((l49677_NUM_SQUARE_RULE))(l49931_atm)
                                    t49936_ar = concl(l49935_th5)
                                    l49937_ctm = rand(t49936_ar)
                                    l49938_dtm = (((t48493_cell[]))(l49937_ctm))(l49934_btm)
                                    l49939_th6 = (((l48724_NUM_ADD_RULE))(l49934_btm))(l49938_dtm)
                                    l49940_th1 = INST(PCons((l49931_atm, l48404_a_tm), PCons((l49934_btm, l48405_b_tm), PCons((l49937_ctm, l48406_c_tm), PCons((l49938_dtm, l48407_d_tm), PCons((l49840_mtm, l48411_m_tm), PCons((l49841_ntm, l48412_n_tm), PCons((l49927_ptm, l48413_p_tm), NIL))))))), l49785_pth_oo2)
                                    t49941_ar = t476_g(t6508_g, PCons(l49928_th2, PCons(l49929_th3, PCons(l49932_th4, PCons(l49935_th5, PCons(l49939_th6, NIL))))))
                                    t49907_ifr = (((l49681_QUICK_PROVE_HYP))(t49941_ar))(l49940_th1)
                                end
                                t49856_ifr = t49907_ifr
                            end
                            t49818_m = t49856_ifr
                            t49819_md = true
                        end
                    end
                    if !t49819_md
                        t49818_m = ml_failwith("NUM_MUL_RULE")
                        t49819_md = true
                    end
                    if !t49819_md
                        throw(Match_failure("calc_num.ml", 1036, 6))
                    end
    return t49818_m
end
end
end
end
    l49942_NUM_MUL_RULE = t49812_cell[]
    t49943_ar = t5809_g("m EXP 2 = p <=> m * m = p")
    t49944_ar = ((t17440_g))(PCons(t43952_g, NIL))
    l49945_pth_refl = t301_g(l48429_STANDARDIZE, t49944_ar, t49943_ar)
    l49966_NUM_MULT_CONV_ = (t49946_a) -> begin
    @nospecialize t49946_a
        t49947_scrut = t49946_a
        t49948_m = nothing
        t49949_md = false
        if !t49949_md
            l49950_mtm = nothing
            l49951_ntm = nothing
            if (((t49947_scrut) isa Application) && (((getfield((t49947_scrut), :fn)) isa Application) && (((getfield((getfield((t49947_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49947_scrut), :fn)), :fn)), :name)), "*")))))
                l49950_mtm = getfield((getfield((t49947_scrut), :fn)), :arg)
                l49951_ntm = getfield((t49947_scrut), :arg)
                t49952_ar = ml_compare(l49950_mtm, l49951_ntm)
                t49953_ifr = nothing
                if (ml_eq(t49952_ar, 0))
                    l49954_th1 = ((l49677_NUM_SQUARE_RULE))(l49950_mtm)
                    t49955_ar = concl(l49954_th1)
                    l49956_ptm = rand(t49955_ar)
                    t49957_ar = INST(PCons((l49950_mtm, l48411_m_tm), PCons((l49956_ptm, l48413_p_tm), NIL)), l49945_pth_refl)
                    t49953_ifr = EQ_MP(t49957_ar, l49954_th1)
                else
                    t49958_lv = ((l48463_bitcounts))(l49950_mtm)
                    l49959_w1 = getfield((t49958_lv), 1)
                    l49960_z1 = getfield((t49958_lv), 2)
                    t49961_lv = ((l48463_bitcounts))(l49951_ntm)
                    l49962_w2 = getfield((t49961_lv), 1)
                    l49963_z2 = getfield((t49961_lv), 2)
                    t49964_ar = ml_iadd(l49962_w2, l49963_z2)
                    t49965_ar = ml_iadd(l49959_w1, l49960_z1)
                    t49953_ifr = (((((l49942_NUM_MUL_RULE))(t49965_ar))(t49964_ar))(l49950_mtm))(l49951_ntm)
                end
                t49948_m = t49953_ifr
                t49949_md = true
            end
        end
        if !t49949_md
            t49948_m = ml_failwith("NUM_MULT_CONV'")
            t49949_md = true
        end
        if !t49949_md
            throw(Match_failure("calc_num.ml", 1128, 6))
        end
    return t49948_m
end
    t49967_ar = t17435_g(PCons(t43165_g, PCons(t43735_g, NIL)))
    t49968_tp = (((t8548_g))(t8975_g))(t49967_ar)
    t49969_tp = t5809_g("SUC(_0 + m) = n <=> SUC(NUMERAL m) = NUMERAL n")
    t49970_ar = (t49969_tp, t49968_tp)
    l49971_pth = t301_g(l48429_STANDARDIZE, t9927_g, t49970_ar)
    l49981_NUM_SUC_CONV = (t49972_a) -> begin
    @nospecialize t49972_a
        t49973_scrut = t49972_a
        t49974_m = nothing
        t49975_md = false
        if !t49975_md
            l49976_mtm = nothing
            if (((t49973_scrut) isa Application) && ((((getfield((t49973_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t49973_scrut), :fn)), :name)), "SUC"))) && (((getfield((t49973_scrut), :arg)) isa Application) && (((getfield((getfield((t49973_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49973_scrut), :arg)), :fn)), :name)), "NUMERAL"))))))
                l49976_mtm = getfield((getfield((t49973_scrut), :arg)), :arg)
                if (((t48464_cell[]))(l49976_mtm))
                    l49977_th1 = (((l48725_NUM_ADC_RULE))(l48374_zero_tm))(l49976_mtm)
                    t49978_ar = concl(l49977_th1)
                    l49979_ntm = rand(t49978_ar)
                    t49980_ar = INST(PCons((l49976_mtm, l48411_m_tm), PCons((l49979_ntm, l48412_n_tm), NIL)), l49971_pth)
                    t49974_m = EQ_MP(t49980_ar, l49977_th1)
                    t49975_md = true
                end
            end
        end
        if !t49975_md
            t49974_m = ml_failwith("NUM_SUC_CONV")
            t49975_md = true
        end
        if !t49975_md
            throw(Match_failure("calc_num.ml", 1143, 6))
        end
    return t49974_m
end
    t49982_ar = t5809_g("m + n = p <=> NUMERAL m + NUMERAL n = NUMERAL p")
    t49983_ar = ((t17440_g))(PCons(t43165_g, NIL))
    l49984_topthm_add = t301_g(l48429_STANDARDIZE, t49983_ar, t49982_ar)
    l49997_NUM_ADD_CONV = (t49985_a) -> begin
    @nospecialize t49985_a
        t49986_scrut = t49985_a
        t49987_m = nothing
        t49988_md = false
        if !t49988_md
            l49989_mtm = nothing
            l49990_ntm = nothing
            if (((t49986_scrut) isa Application) && ((((getfield((t49986_scrut), :fn)) isa Application) && ((((getfield((getfield((t49986_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49986_scrut), :fn)), :fn)), :name)), "+"))) && (((getfield((getfield((t49986_scrut), :fn)), :arg)) isa Application) && (((getfield((getfield((getfield((t49986_scrut), :fn)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t49986_scrut), :fn)), :arg)), :fn)), :name)), "NUMERAL")))))) && (((getfield((t49986_scrut), :arg)) isa Application) && (((getfield((getfield((t49986_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t49986_scrut), :arg)), :fn)), :name)), "NUMERAL"))))))
                l49989_mtm = getfield((getfield((getfield((t49986_scrut), :fn)), :arg)), :arg)
                l49990_ntm = getfield((getfield((t49986_scrut), :arg)), :arg)
                t49991_bl = ((t48464_cell[]))(l49989_mtm)
                t49992_br = false
                if t49991_bl
                    t49992_br = ((t48464_cell[]))(l49990_ntm)
                end
                if (t49992_br)
                    l49993_th1 = (((l48724_NUM_ADD_RULE))(l49989_mtm))(l49990_ntm)
                    t49994_ar = concl(l49993_th1)
                    l49995_ptm = rand(t49994_ar)
                    l49996_th2 = INST(PCons((l49989_mtm, l48411_m_tm), PCons((l49990_ntm, l48412_n_tm), PCons((l49995_ptm, l48413_p_tm), NIL))), l49984_topthm_add)
                    t49987_m = EQ_MP(l49996_th2, l49993_th1)
                    t49988_md = true
                end
            end
        end
        if !t49988_md
            t49987_m = ml_failwith("NUM_ADD_CONV")
            t49988_md = true
        end
        if !t49988_md
            throw(Match_failure("calc_num.ml", 1154, 6))
        end
    return t49987_m
end
    t49998_ar = t5809_g("m * n = p <=> NUMERAL m * NUMERAL n = NUMERAL p")
    t49999_ar = ((t17440_g))(PCons(t43165_g, NIL))
    l50000_topthm_mul = t301_g(l48429_STANDARDIZE, t49999_ar, t49998_ar)
    t50001_ar = t5809_g("m EXP 2 = p <=> NUMERAL m * NUMERAL m = NUMERAL p")
    t50002_ar = ((t17440_g))(PCons(t43165_g, PCons(t43952_g, NIL)))
    l50003_pth_refl = t301_g(l48429_STANDARDIZE, t50002_ar, t50001_ar)
    l50028_NUM_MULT_CONV = (t50004_a) -> begin
    @nospecialize t50004_a
        t50005_scrut = t50004_a
        t50006_m = nothing
        t50007_md = false
        if !t50007_md
            l50008_mtm = nothing
            l50009_ntm = nothing
            if (((t50005_scrut) isa Application) && ((((getfield((t50005_scrut), :fn)) isa Application) && ((((getfield((getfield((t50005_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t50005_scrut), :fn)), :fn)), :name)), "*"))) && (((getfield((getfield((t50005_scrut), :fn)), :arg)) isa Application) && (((getfield((getfield((getfield((t50005_scrut), :fn)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t50005_scrut), :fn)), :arg)), :fn)), :name)), "NUMERAL")))))) && (((getfield((t50005_scrut), :arg)) isa Application) && (((getfield((getfield((t50005_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t50005_scrut), :arg)), :fn)), :name)), "NUMERAL"))))))
                l50008_mtm = getfield((getfield((getfield((t50005_scrut), :fn)), :arg)), :arg)
                l50009_ntm = getfield((getfield((t50005_scrut), :arg)), :arg)
                t50010_ar = ml_compare(l50008_mtm, l50009_ntm)
                t50011_ifr = nothing
                if (ml_eq(t50010_ar, 0))
                    l50012_th1 = ((l49677_NUM_SQUARE_RULE))(l50008_mtm)
                    t50013_ar = concl(l50012_th1)
                    l50014_ptm = rand(t50013_ar)
                    t50015_ar = INST(PCons((l50008_mtm, l48411_m_tm), PCons((l50014_ptm, l48413_p_tm), NIL)), l50003_pth_refl)
                    t50011_ifr = EQ_MP(t50015_ar, l50012_th1)
                else
                    t50016_lv = ((l48463_bitcounts))(l50008_mtm)
                    l50017_w1 = getfield((t50016_lv), 1)
                    l50018_z1 = getfield((t50016_lv), 2)
                    t50019_lv = ((l48463_bitcounts))(l50009_ntm)
                    l50020_w2 = getfield((t50019_lv), 1)
                    l50021_z2 = getfield((t50019_lv), 2)
                    t50022_ar = ml_iadd(l50020_w2, l50021_z2)
                    t50023_ar = ml_iadd(l50017_w1, l50018_z1)
                    l50024_th1 = (((((l49942_NUM_MUL_RULE))(t50023_ar))(t50022_ar))(l50008_mtm))(l50009_ntm)
                    t50025_ar = concl(l50024_th1)
                    l50026_ptm = rand(t50025_ar)
                    l50027_th2 = INST(PCons((l50008_mtm, l48411_m_tm), PCons((l50009_ntm, l48412_n_tm), PCons((l50026_ptm, l48413_p_tm), NIL))), l50000_topthm_mul)
                    t50011_ifr = EQ_MP(l50027_th2, l50024_th1)
                end
                t50006_m = t50011_ifr
                t50007_md = true
            end
        end
        if !t50007_md
            t50006_m = ml_failwith("NUM_MULT_CONV")
            t50007_md = true
        end
        if !t50007_md
            throw(Match_failure("calc_num.ml", 1169, 6))
        end
    return t50006_m
end
    t50029_ar = t11320_g(PCons(t43781_g, PCons(t43936_g, NIL)))
    t50030_ar = (((t301_g))(t8981_g))(t5870_g)
    t50031_ar = t9477_g(t50030_ar)
    t50032_ar = ((t8574_g))(t50031_ar)
    t50033_tp = (((t8548_g))(t50032_ar))(t50029_ar)
    t50034_tp = t5809_g("(m EXP n = p) ==> (p * p = a) ==> (m EXP (BIT0 n) = a)")
    t50035_ar = (t50034_tp, t50033_tp)
    l50036_pth0 = t301_g(l48429_STANDARDIZE, t9927_g, t50035_ar)
    t50037_ar = t11320_g(PCons(t43786_g, PCons(t43936_g, PCons(t43914_g, NIL))))
    t50038_ar = (((t301_g))(t8981_g))(t5870_g)
    t50039_ar = t9477_g(t50038_ar)
    t50040_ar = ((t8574_g))(t50039_ar)
    t50041_tp = (((t8548_g))(t50040_ar))(t50037_ar)
    t50042_tp = t5809_g("(m EXP n = p) ==> (p * p = b) ==> (m * b = a) ==> (m EXP (BIT1 n) = a)")
    t50043_ar = (t50042_tp, t50041_tp)
    l50044_pth1 = t301_g(l48429_STANDARDIZE, t9927_g, t50043_ar)
    t50045_ar = t9477_g(t9342_g)
    t50046_ar = t11320_g(PCons(t43165_g, PCons(t43786_g, NIL)))
    t50047_ar = ((t6550_g))(t43914_g)
    t50048_ar = ((t9046_g))(t50047_ar)
    t50049_ar = (((t8548_g))(t50048_ar))(t50046_ar)
    t50050_tp = (((t8548_g))(t50049_ar))(t50045_ar)
    t50051_tp = t5809_g("m EXP _0 = BIT1 _0")
    t50052_ar = (t50051_tp, t50050_tp)
    l50053_pth = t301_g(l48429_STANDARDIZE, t9927_g, t50052_ar)
    t50054_tp = t11320_g(PCons(t43165_g, NIL))
    t50055_tp = t5809_g("(NUMERAL m) EXP (NUMERAL n) = m EXP n")
    t50056_ar = (t50055_tp, t50054_tp)
    l50057_tth = t301_g(l48429_STANDARDIZE, t9927_g, t50056_ar)
    t50058_tp = t11320_g(PCons(t43165_g, NIL))
    t50059_tp = t5809_g("m = NUMERAL m")
    t50060_ar = (t50059_tp, t50058_tp)
    l50061_fth = t301_g(l48429_STANDARDIZE, t9927_g, t50060_ar)
    l50062_tconv = t11246_g(t282_g, PCons(l50057_tth, NIL))
    t50063_cell = MLRef(nothing)
    t50063_cell[] = (t50064_a) -> begin
    @nospecialize t50064_a
        return (t50065_a) -> begin
    @nospecialize t50065_a
            t50066_ifr = nothing
            if (ml_eq(t50065_a, l48374_zero_tm))
                t50066_ifr = INST(PCons((t50064_a, l48411_m_tm), NIL), l50053_pth)
            else
                t50067_lv = dest_comb(t50065_a)
                l50068_b = getfield((t50067_lv), 1)
                l50069_r_ = getfield((t50067_lv), 2)
                t50070_ifr = nothing
                if (ml_eq(l50068_b, l48372_BIT0_tm))
                    l50071_th1 = (((t50063_cell[]))(t50064_a))(l50069_r_)
                    t50072_ar = concl(l50071_th1)
                    l50073_tm1 = rand(t50072_ar)
                    t50074_ar = ((((t2126_g))(l48391_mul_tm))(l50073_tm1))(l50073_tm1)
                    l50075_th2 = ((l49966_NUM_MULT_CONV_))(t50074_ar)
                    t50076_ar = concl(l50075_th2)
                    l50077_tm2 = rand(t50076_ar)
                    t50078_ar = INST(PCons((t50064_a, l48411_m_tm), PCons((l50069_r_, l48412_n_tm), PCons((l50073_tm1, l48413_p_tm), PCons((l50077_tm2, l48404_a_tm), NIL)))), l50036_pth0)
                    t50079_ar = (((t6613_g))(t50078_ar))(l50071_th1)
                    t50070_ifr = (((t6613_g))(t50079_ar))(l50075_th2)
                else
                    l50080_th1 = (((t50063_cell[]))(t50064_a))(l50069_r_)
                    t50081_ar = concl(l50080_th1)
                    l50082_tm1 = rand(t50081_ar)
                    t50083_ar = ((((t2126_g))(l48391_mul_tm))(l50082_tm1))(l50082_tm1)
                    l50084_th2 = ((l49966_NUM_MULT_CONV_))(t50083_ar)
                    t50085_ar = concl(l50084_th2)
                    l50086_tm2 = rand(t50085_ar)
                    t50087_ar = ((((t2126_g))(l48391_mul_tm))(t50064_a))(l50086_tm2)
                    l50088_th3 = ((l49966_NUM_MULT_CONV_))(t50087_ar)
                    t50089_ar = concl(l50088_th3)
                    l50090_tm3 = rand(t50089_ar)
                    t50091_ar = INST(PCons((t50064_a, l48411_m_tm), PCons((l50069_r_, l48412_n_tm), PCons((l50082_tm1, l48413_p_tm), PCons((l50086_tm2, l48405_b_tm), PCons((l50090_tm3, l48404_a_tm), NIL))))), l50044_pth1)
                    t50092_ar = (((t6613_g))(t50091_ar))(l50080_th1)
                    t50093_ar = (((t6613_g))(t50092_ar))(l50084_th2)
                    t50070_ifr = (((t6613_g))(t50093_ar))(l50088_th3)
                end
                t50066_ifr = t50070_ifr
            end
    return t50066_ifr
end
end
    l50115_NUM_EXP_CONV = (t50094_a) -> begin
    @nospecialize t50094_a
        t50095_tryr = nothing
        try
            l50097_th = ((l50062_tconv))(t50094_a)
            t50098_ar = concl(l50097_th)
            t50099_ar = rand(t50098_ar)
            t50100_lv = dest_comb(t50099_ar)
            l50101_lop = getfield((t50100_lv), 1)
            l50102_r = getfield((t50100_lv), 2)
            t50103_lv = dest_comb(l50101_lop)
            l50104_l = getfield((t50103_lv), 2)
            t50105_bl = ((t48464_cell[]))(l50104_l)
            t50106_br = false
            if t50105_bl
                t50106_br = ((t48464_cell[]))(l50102_r)
            end
            t50107_ar = t50106_br
            t50108_ifr = nothing
            if (ml_not(t50107_ar))
                t50108_ifr = ml_failwith("")
            else
                l50109_th_ = (((t50063_cell[]))(l50104_l))(l50102_r)
                t50110_ar = concl(l50109_th_)
                l50111_tm_ = rand(t50110_ar)
                t50112_ar = INST(PCons((l50111_tm_, l48411_m_tm), NIL), l50061_fth)
                t50113_ar = TRANS(l50097_th, l50109_th_)
                t50108_ifr = TRANS(t50113_ar, t50112_ar)
            end
            t50095_tryr = t50108_ifr
        catch t50114_exn
            if !(t50114_exn isa MLException); rethrow(); end
            t50096_tryd = false
            if !t50096_tryd
                if ((t50114_exn) isa HolError)
                    t50095_tryr = ml_failwith("NUM_EXP_CONV")
                    t50096_tryd = true
                end
            end
            if !t50096_tryd; rethrow(); end
        end
    return t50095_tryr
end
    t50116_ar = t17435_g(PCons(t43739_g, NIL))
    t50117_ar = t11320_g(PCons(t43165_g, PCons(t44303_g, PCons(t43735_g, NIL))))
    t50118_tp = (((t8548_g))(t50117_ar))(t50116_ar)
    t50119_tp = t5809_g("SUC(m + n) = p ==> ((NUMERAL n < NUMERAL p) <=> T)")
    t50120_ar = (t50119_tp, t50118_tp)
    t50121_ar = (((t301_g))(t6678_g))(l48429_STANDARDIZE)
    l50122_pth = t301_g(t50121_ar, t9927_g, t50120_ar)
    t50123_ar = t17435_g(PCons(t44351_g, PCons(t43739_g, NIL)))
    t50124_ar = t11320_g(PCons(t44202_g, PCons(t43165_g, NIL)))
    t50125_ar = (((t301_g))(t8981_g))(t5870_g)
    t50126_ar = t9477_g(t50125_ar)
    t50127_ar = (((t8548_g))(t50126_ar))(t50124_ar)
    t50128_tp = (((t8548_g))(t50127_ar))(t50123_ar)
    t50129_tp = t5809_g("m + p = n ==> (NUMERAL n < NUMERAL p <=> F)")
    t50130_ar = (t50129_tp, t50128_tp)
    t50131_ar = (((t301_g))(t6678_g))(l48429_STANDARDIZE)
    l50132_qth = t301_g(t50131_ar, t9927_g, t50130_ar)
    t50133_tp = t17435_g(PCons(t44032_g, NIL))
    t50134_tp = t5809_g("NUMERAL n < NUMERAL n <=> F")
    t50135_ar = (t50134_tp, t50133_tp)
    l50136_rth = t301_g(l48429_STANDARDIZE, t9927_g, t50135_ar)
    l50152_NUM_LT_CONV = (t50137_a) -> begin
    @nospecialize t50137_a
        t50138_scrut = t50137_a
        t50139_m = nothing
        t50140_md = false
        if !t50140_md
            l50141_mtm = nothing
            l50142_ntm = nothing
            if (((t50138_scrut) isa Application) && ((((getfield((t50138_scrut), :fn)) isa Application) && ((((getfield((getfield((t50138_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t50138_scrut), :fn)), :fn)), :name)), "<"))) && (((getfield((getfield((t50138_scrut), :fn)), :arg)) isa Application) && (((getfield((getfield((getfield((t50138_scrut), :fn)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t50138_scrut), :fn)), :arg)), :fn)), :name)), "NUMERAL")))))) && (((getfield((t50138_scrut), :arg)) isa Application) && (((getfield((getfield((t50138_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t50138_scrut), :arg)), :fn)), :name)), "NUMERAL"))))))
                l50141_mtm = getfield((getfield((getfield((t50138_scrut), :fn)), :arg)), :arg)
                l50142_ntm = getfield((getfield((t50138_scrut), :arg)), :arg)
                l50143_rel = (((t48470_cell[]))(l50141_mtm))(l50142_ntm)
                t50144_ifr = nothing
                if (ml_eq(l50143_rel, 0))
                    t50144_ifr = INST(PCons((l50142_ntm, l48412_n_tm), NIL), l50136_rth)
                else
                    t50145_ifr = nothing
                    if (ml_lt(l50143_rel, 0))
                        l50146_dtm = (((t48494_cell[]))(l50142_ntm))(l50141_mtm)
                        l50147_th = (((l48725_NUM_ADC_RULE))(l50146_dtm))(l50141_mtm)
                        t50148_ar = INST(PCons((l50146_dtm, l48411_m_tm), PCons((l50141_mtm, l48412_n_tm), PCons((l50142_ntm, l48413_p_tm), NIL))), l50122_pth)
                        t50145_ifr = (((l48441_QUICK_PROVE_HYP))(l50147_th))(t50148_ar)
                    else
                        l50149_dtm = (((t48493_cell[]))(l50141_mtm))(l50142_ntm)
                        l50150_th = (((l48724_NUM_ADD_RULE))(l50149_dtm))(l50142_ntm)
                        t50151_ar = INST(PCons((l50149_dtm, l48411_m_tm), PCons((l50141_mtm, l48412_n_tm), PCons((l50142_ntm, l48413_p_tm), NIL))), l50132_qth)
                        t50145_ifr = (((l48441_QUICK_PROVE_HYP))(l50150_th))(t50151_ar)
                    end
                    t50144_ifr = t50145_ifr
                end
                t50139_m = t50144_ifr
                t50140_md = true
            end
        end
        if !t50140_md
            t50139_m = ml_failwith("NUM_LT_CONV")
            t50140_md = true
        end
        if !t50140_md
            throw(Match_failure("calc_num.ml", 1243, 6))
        end
    return t50139_m
end
    t50153_ar = t17435_g(PCons(t44351_g, PCons(t43739_g, NIL)))
    t50154_ar = t11320_g(PCons(t43165_g, NIL))
    t50155_ar = (((t301_g))(t8981_g))(t5870_g)
    t50156_ar = t9477_g(t50155_ar)
    t50157_ar = (((t8548_g))(t50156_ar))(t50154_ar)
    t50158_tp = (((t8548_g))(t50157_ar))(t50153_ar)
    t50159_tp = t5809_g("m + n = p ==> ((NUMERAL n <= NUMERAL p) <=> T)")
    t50160_ar = (t50159_tp, t50158_tp)
    t50161_ar = (((t301_g))(t6678_g))(l48429_STANDARDIZE)
    l50162_pth = t301_g(t50161_ar, t9927_g, t50160_ar)
    t50163_ar = t17435_g(PCons(t43739_g, NIL))
    t50164_ar = t11320_g(PCons(t43165_g, PCons(t44179_g, PCons(t43735_g, PCons(t44303_g, NIL)))))
    t50165_ar = (((t301_g))(t8981_g))(t5870_g)
    t50166_ar = t9477_g(t50165_ar)
    t50167_ar = (((t8548_g))(t50166_ar))(t50164_ar)
    t50168_tp = (((t8548_g))(t50167_ar))(t50163_ar)
    t50169_tp = t5809_g("SUC(m + p) = n ==> (NUMERAL n <= NUMERAL p <=> F)")
    t50170_ar = (t50169_tp, t50168_tp)
    t50171_ar = (((t301_g))(t6678_g))(l48429_STANDARDIZE)
    l50172_qth = t301_g(t50171_ar, t9927_g, t50170_ar)
    t50173_tp = t11320_g(PCons(t44027_g, NIL))
    t50174_tp = t5809_g("NUMERAL n <= NUMERAL n <=> T")
    t50175_ar = (t50174_tp, t50173_tp)
    l50176_rth = t301_g(l48429_STANDARDIZE, t9927_g, t50175_ar)
    l50192_NUM_LE_CONV = (t50177_a) -> begin
    @nospecialize t50177_a
        t50178_scrut = t50177_a
        t50179_m = nothing
        t50180_md = false
        if !t50180_md
            l50181_mtm = nothing
            l50182_ntm = nothing
            if (((t50178_scrut) isa Application) && ((((getfield((t50178_scrut), :fn)) isa Application) && ((((getfield((getfield((t50178_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t50178_scrut), :fn)), :fn)), :name)), "<="))) && (((getfield((getfield((t50178_scrut), :fn)), :arg)) isa Application) && (((getfield((getfield((getfield((t50178_scrut), :fn)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t50178_scrut), :fn)), :arg)), :fn)), :name)), "NUMERAL")))))) && (((getfield((t50178_scrut), :arg)) isa Application) && (((getfield((getfield((t50178_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t50178_scrut), :arg)), :fn)), :name)), "NUMERAL"))))))
                l50181_mtm = getfield((getfield((getfield((t50178_scrut), :fn)), :arg)), :arg)
                l50182_ntm = getfield((getfield((t50178_scrut), :arg)), :arg)
                l50183_rel = (((t48470_cell[]))(l50181_mtm))(l50182_ntm)
                t50184_ifr = nothing
                if (ml_eq(l50183_rel, 0))
                    t50184_ifr = INST(PCons((l50182_ntm, l48412_n_tm), NIL), l50176_rth)
                else
                    t50185_ifr = nothing
                    if (ml_lt(l50183_rel, 0))
                        l50186_dtm = (((t48493_cell[]))(l50182_ntm))(l50181_mtm)
                        l50187_th = (((l48724_NUM_ADD_RULE))(l50186_dtm))(l50181_mtm)
                        t50188_ar = INST(PCons((l50186_dtm, l48411_m_tm), PCons((l50181_mtm, l48412_n_tm), PCons((l50182_ntm, l48413_p_tm), NIL))), l50162_pth)
                        t50185_ifr = (((l48441_QUICK_PROVE_HYP))(l50187_th))(t50188_ar)
                    else
                        l50189_dtm = (((t48494_cell[]))(l50181_mtm))(l50182_ntm)
                        l50190_th = (((l48725_NUM_ADC_RULE))(l50189_dtm))(l50182_ntm)
                        t50191_ar = INST(PCons((l50189_dtm, l48411_m_tm), PCons((l50181_mtm, l48412_n_tm), PCons((l50182_ntm, l48413_p_tm), NIL))), l50172_qth)
                        t50185_ifr = (((l48441_QUICK_PROVE_HYP))(l50190_th))(t50191_ar)
                    end
                    t50184_ifr = t50185_ifr
                end
                t50179_m = t50184_ifr
                t50180_md = true
            end
        end
        if !t50180_md
            t50179_m = ml_failwith("NUM_LE_CONV")
            t50180_md = true
        end
        if !t50180_md
            throw(Match_failure("calc_num.ml", 1272, 6))
        end
    return t50179_m
end
    t50193_ar = t17435_g(PCons(t43739_g, NIL))
    t50194_ar = t11320_g(PCons(t44179_g, PCons(t44303_g, PCons(t43735_g, NIL))))
    t50195_c = ((t6377_g))(t44043_g)
    t50196_c = PCons(t50195_c, PCons(t13762_g, NIL))
    t50197_ar = PCons(t43165_g, t50196_c)
    t50198_ar = t11320_g(t50197_ar)
    t50199_ar = (((t301_g))(t8981_g))(t5870_g)
    t50200_ar = t9477_g(t50199_ar)
    t50201_ar = (((t8548_g))(t50200_ar))(t50198_ar)
    t50202_ar = (((t8548_g))(t50201_ar))(t50194_ar)
    t50203_tp = (((t8548_g))(t50202_ar))(t50193_ar)
    t50204_tp = t5809_g("SUC(m + n) = p ==> ((NUMERAL n = NUMERAL p) <=> F)")
    t50205_ar = (t50204_tp, t50203_tp)
    t50206_ar = (((t301_g))(t6678_g))(l48429_STANDARDIZE)
    l50207_pth = t301_g(t50206_ar, t9927_g, t50205_ar)
    t50208_ar = t17435_g(PCons(t43739_g, NIL))
    t50209_ar = t11320_g(PCons(t44179_g, PCons(t44303_g, PCons(t43735_g, NIL))))
    t50210_c = ((t6377_g))(t44043_g)
    t50211_c = PCons(t50210_c, PCons(t13762_g, NIL))
    t50212_ar = PCons(t43165_g, t50211_c)
    t50213_ar = t11320_g(t50212_ar)
    t50214_ar = (((t301_g))(t8981_g))(t5870_g)
    t50215_ar = t9477_g(t50214_ar)
    t50216_ar = (((t8548_g))(t50215_ar))(t50213_ar)
    t50217_ar = (((t8548_g))(t50216_ar))(t50209_ar)
    t50218_tp = (((t8548_g))(t50217_ar))(t50208_ar)
    t50219_tp = t5809_g("SUC(m + p) = n ==> ((NUMERAL n = NUMERAL p) <=> F)")
    t50220_ar = (t50219_tp, t50218_tp)
    t50221_ar = (((t301_g))(t6678_g))(l48429_STANDARDIZE)
    l50222_qth = t301_g(t50221_ar, t9927_g, t50220_ar)
    t50223_tp = t11320_g(NIL)
    t50224_tp = t5809_g("(NUMERAL n = NUMERAL n) <=> T")
    t50225_ar = (t50224_tp, t50223_tp)
    l50226_rth = t301_g(l48429_STANDARDIZE, t9927_g, t50225_ar)
    l50242_NUM_EQ_CONV = (t50227_a) -> begin
    @nospecialize t50227_a
        t50228_scrut = t50227_a
        t50229_m = nothing
        t50230_md = false
        if !t50230_md
            l50231_mtm = nothing
            l50232_ntm = nothing
            if (((t50228_scrut) isa Application) && ((((getfield((t50228_scrut), :fn)) isa Application) && ((((getfield((getfield((t50228_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t50228_scrut), :fn)), :fn)), :name)), "="))) && (((getfield((getfield((t50228_scrut), :fn)), :arg)) isa Application) && (((getfield((getfield((getfield((t50228_scrut), :fn)), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t50228_scrut), :fn)), :arg)), :fn)), :name)), "NUMERAL")))))) && (((getfield((t50228_scrut), :arg)) isa Application) && (((getfield((getfield((t50228_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t50228_scrut), :arg)), :fn)), :name)), "NUMERAL"))))))
                l50231_mtm = getfield((getfield((getfield((t50228_scrut), :fn)), :arg)), :arg)
                l50232_ntm = getfield((getfield((t50228_scrut), :arg)), :arg)
                l50233_rel = (((t48470_cell[]))(l50231_mtm))(l50232_ntm)
                t50234_ifr = nothing
                if (ml_eq(l50233_rel, 0))
                    t50234_ifr = INST(PCons((l50232_ntm, l48412_n_tm), NIL), l50226_rth)
                else
                    t50235_ifr = nothing
                    if (ml_lt(l50233_rel, 0))
                        l50236_dtm = (((t48494_cell[]))(l50232_ntm))(l50231_mtm)
                        l50237_th = (((l48725_NUM_ADC_RULE))(l50236_dtm))(l50231_mtm)
                        t50238_ar = INST(PCons((l50236_dtm, l48411_m_tm), PCons((l50231_mtm, l48412_n_tm), PCons((l50232_ntm, l48413_p_tm), NIL))), l50207_pth)
                        t50235_ifr = (((l48441_QUICK_PROVE_HYP))(l50237_th))(t50238_ar)
                    else
                        l50239_dtm = (((t48494_cell[]))(l50231_mtm))(l50232_ntm)
                        l50240_th = (((l48725_NUM_ADC_RULE))(l50239_dtm))(l50232_ntm)
                        t50241_ar = INST(PCons((l50239_dtm, l48411_m_tm), PCons((l50231_mtm, l48412_n_tm), PCons((l50232_ntm, l48413_p_tm), NIL))), l50222_qth)
                        t50235_ifr = (((l48441_QUICK_PROVE_HYP))(l50240_th))(t50241_ar)
                    end
                    t50234_ifr = t50235_ifr
                end
                t50229_m = t50234_ifr
                t50230_md = true
            end
        end
        if !t50230_md
            t50229_m = ml_failwith("NUM_EQ_CONV")
            t50230_md = true
        end
        if !t50230_md
            throw(Match_failure("calc_num.ml", 1303, 6))
        end
    return t50229_m
end
    t50243_lv = (l49981_NUM_SUC_CONV, l49997_NUM_ADD_CONV, l50028_NUM_MULT_CONV, l50115_NUM_EXP_CONV, l50152_NUM_LT_CONV, l50192_NUM_LE_CONV, l50242_NUM_EQ_CONV)
    l50244_NUM_SUC_CONV = getfield((t50243_lv), 1)
    l50245_NUM_ADD_CONV = getfield((t50243_lv), 2)
    l50246_NUM_MULT_CONV = getfield((t50243_lv), 3)
    l50247_NUM_EXP_CONV = getfield((t50243_lv), 4)
    l50248_NUM_LT_CONV = getfield((t50243_lv), 5)
    l50249_NUM_LE_CONV = getfield((t50243_lv), 6)
    l50250_NUM_EQ_CONV = getfield((t50243_lv), 7)
    (l50244_NUM_SUC_CONV, l50245_NUM_ADD_CONV, l50246_NUM_MULT_CONV, l50247_NUM_EXP_CONV, l50248_NUM_LT_CONV, l50249_NUM_LE_CONV, l50250_NUM_EQ_CONV)
end
const t50251_g = getfield(t48366_initres, 1)
const t50252_g = getfield(t48366_initres, 2)
const t50253_g = getfield(t48366_initres, 3)
const t50254_g = getfield(t48366_initres, 4)
const t50255_g = getfield(t48366_initres, 5)
const t50256_g = getfield(t48366_initres, 6)
const t50257_g = getfield(t48366_initres, 7)
# source calc_num.ml:1320:1333521
const t50258_g = let
    t50259_ar = t11246_g(t282_g, PCons(t43988_g, NIL))
    (((t5919_g))(t50259_ar))(t50255_g)
end
# source calc_num.ml:1322:1333584
const t50260_g = let
    t50261_ar = t11246_g(t282_g, PCons(t43986_g, NIL))
    (((t5919_g))(t50261_ar))(t50256_g)
end
# source calc_num.ml:1324:1333647
const t50262_g = let
    t50263_tp = t11320_g(PCons(t43721_g, NIL))
    t50264_tp = t5809_g("PRE 0 = 0")
    t50265_ar = (t50264_tp, t50263_tp)
    l50266_tth = t9927_g(t50265_ar)
    t50267_ar = t11320_g(PCons(t43721_g, NIL))
    t50268_ar = (((t301_g))(t8981_g))(t5870_g)
    t50269_ar = t9477_g(t50268_ar)
    t50270_tp = (((t8548_g))(t50269_ar))(t50267_ar)
    t50271_tp = t5809_g("(SUC m = n) ==> (PRE n = m)")
    t50272_ar = (t50271_tp, t50270_tp)
    l50273_pth = t9927_g(t50272_ar)
    l50274_m = t5809_g("m:num")
    l50275_n = t5809_g("n:num")
    l50276_suc = t5809_g("SUC")
    l50277_pre = t5809_g("PRE")
    (t50278_a) -> begin
    @nospecialize t50278_a
        t50279_tryr = nothing
        try
            t50281_lv = dest_comb(t50278_a)
            l50282_l = getfield((t50281_lv), 1)
            l50283_r = getfield((t50281_lv), 2)
            t50284_ar = ml_eq(l50282_l, l50277_pre)
            t50285_ifr = nothing
            if (ml_not(t50284_ar))
                t50285_ifr = t266_g(nothing)
            else
                l50286_x = ((t2188_g))(l50283_r)
                t50287_ar = bn_num_of_int(0)
                t50288_ifr = nothing
                if (bn_eq_slash(l50286_x, t50287_ar))
                    t50288_ifr = l50266_tth
                else
                    t50289_ar = bn_num_of_int(1)
                    t50290_ar = bn_sub_slash(l50286_x, t50289_ar)
                    l50291_tm_ = ((t43244_g))(t50290_ar)
                    t50292_ar = mk_comb((l50276_suc, l50291_tm_))
                    l50293_th1 = ((t50251_g))(t50292_ar)
                    t50294_ar = INST(PCons((l50291_tm_, l50274_m), PCons((l50283_r, l50275_n), NIL)), l50273_pth)
                    t50288_ifr = (((t6613_g))(t50294_ar))(l50293_th1)
                end
                t50285_ifr = t50288_ifr
            end
            t50279_tryr = t50285_ifr
        catch t50295_exn
            if !(t50295_exn isa MLException); rethrow(); end
            t50280_tryd = false
            if !t50280_tryd
                if ((t50295_exn) isa HolError)
                    t50279_tryr = ml_failwith("NUM_PRE_CONV")
                    t50280_tryd = true
                end
            end
            if !t50280_tryd; rethrow(); end
        end
    return t50279_tryr
end
end
# source calc_num.ml:1343:1334310
const t50296_g = let
    t50297_tp = t11320_g(PCons(t45066_g, NIL))
    t50298_tp = t5809_g("p <= n ==> (p - n = 0)")
    t50299_ar = (t50298_tp, t50297_tp)
    l50300_pth0 = t9927_g(t50299_ar)
    t50301_ar = t11320_g(PCons(t45054_g, NIL))
    t50302_ar = (((t301_g))(t8981_g))(t5870_g)
    t50303_ar = t9477_g(t50302_ar)
    t50304_tp = (((t8548_g))(t50303_ar))(t50301_ar)
    t50305_tp = t5809_g("(m + n = p) ==> (p - n = m)")
    t50306_ar = (t50305_tp, t50304_tp)
    l50307_pth1 = t9927_g(t50306_ar)
    l50308_m = t5809_g("m:num")
    l50309_n = t5809_g("n:num")
    l50310_p = t5809_g("p:num")
    l50311_minus = t5809_g("(-)")
    l50312_plus = t5809_g("(+)")
    l50313_le = t5809_g("(<=)")
    (t50314_a) -> begin
    @nospecialize t50314_a
        t50315_tryr = nothing
        try
            t50317_lv = t2115_g(l50311_minus, t50314_a)
            l50318_l = getfield((t50317_lv), 1)
            l50319_r = getfield((t50317_lv), 2)
            l50320_ln = ((t2188_g))(l50318_l)
            l50321_rn = ((t2188_g))(l50319_r)
            t50322_ifr = nothing
            if (bn_le_slash(l50320_ln, l50321_rn))
                l50323_pth = INST(PCons((l50318_l, l50310_p), PCons((l50319_r, l50309_n), NIL)), l50300_pth0)
                t50324_ar = ((((t2126_g))(l50313_le))(l50318_l))(l50319_r)
                t50325_ar = ((t50256_g))(t50324_ar)
                l50326_th0 = t6484_g(t50325_ar)
                t50322_ifr = (((t6613_g))(l50323_pth))(l50326_th0)
            else
                l50327_kn = bn_sub_slash(l50320_ln, l50321_rn)
                l50328_k = ((t43244_g))(l50327_kn)
                l50329_pth = INST(PCons((l50328_k, l50308_m), PCons((l50318_l, l50310_p), PCons((l50319_r, l50309_n), NIL))), l50307_pth1)
                t50330_ar = ((((t2126_g))(l50312_plus))(l50328_k))(l50319_r)
                l50331_th0 = ((t50252_g))(t50330_ar)
                t50322_ifr = (((t6613_g))(l50329_pth))(l50331_th0)
            end
            t50315_tryr = t50322_ifr
        catch t50332_exn
            if !(t50332_exn isa MLException); rethrow(); end
            t50316_tryd = false
            if !t50316_tryd
                if ((t50332_exn) isa HolError)
                    t50315_tryr = ml_failwith("NUM_SUB_CONV")
                    t50316_tryd = true
                end
            end
            if !t50316_tryd; rethrow(); end
        end
    return t50315_tryr
end
end
# source calc_num.ml:1370:1335256
const t50333_initres = let
    t50334_tp = t17435_g(PCons(t45643_g, NIL))
    t50335_tp = t5809_g("q * n + r = m ==> r < n ==> m DIV n = q /\\ m MOD n = r")
    t50336_ar = (t50335_tp, t50334_tp)
    l50337_pth = t9927_g(t50336_ar)
    t50338_tp = t11320_g(PCons(t45527_g, PCons(t45531_g, NIL)))
    t50339_tp = t5809_g("!m. m DIV 0 = 0 /\\ m MOD 0 = m")
    t50340_ar = (t50339_tp, t50338_tp)
    l50341_pth0 = t9927_g(t50340_ar)
    l50342_m = t5809_g("m:num")
    l50343_n = t5809_g("n:num")
    l50344_q = t5809_g("q:num")
    l50345_r = t5809_g("r:num")
    l50346_dtm = t5809_g("(DIV)")
    l50347_mtm = t5809_g("(MOD)")
    l50377_NUM_DIVMOD_CONV = (t50348_a) -> begin
    @nospecialize t50348_a
        return (t50349_a) -> begin
    @nospecialize t50349_a
            t50350_ifr = nothing
            if (bn_eq_slash(t50349_a, t948_g))
                t50351_ar = ((t43244_g))(t50348_a)
                t50350_ifr = (((t6794_g))(t50351_ar))(l50341_pth0)
            else
                l50352_k = bn_quo_num(t50348_a, t50349_a)
                l50353_l = bn_mod_num(t50348_a, t50349_a)
                t50354_tp = ((t43244_g))(l50353_l)
                t50355_c = (t50354_tp, l50345_r)
                t50356_c = PCons(t50355_c, NIL)
                t50357_tp = ((t43244_g))(l50352_k)
                t50358_c = (t50357_tp, l50344_q)
                t50359_c = PCons(t50358_c, t50356_c)
                t50360_tp = ((t43244_g))(t50349_a)
                t50361_c = (t50360_tp, l50343_n)
                t50362_c = PCons(t50361_c, t50359_c)
                t50363_tp = ((t43244_g))(t50348_a)
                t50364_c = (t50363_tp, l50342_m)
                t50365_ar = PCons(t50364_c, t50362_c)
                l50366_th0 = INST(t50365_ar, l50337_pth)
                t50367_ar = concl(l50366_th0)
                t50368_ar = ((t5817_g))(t50367_ar)
                l50369_tm0 = ((t5817_g))(t50368_ar)
                t50370_ar = ((t5990_g))(t50253_g)
                l50371_th1 = t5919_g(t50370_ar, t50252_g, l50369_tm0)
                l50372_th2 = (((t6613_g))(l50366_th0))(l50371_th1)
                t50373_ar = concl(l50372_th2)
                l50374_tm2 = ((t5817_g))(t50373_ar)
                t50375_ar = ((t50255_g))(l50374_tm2)
                t50376_ar = t6484_g(t50375_ar)
                t50350_ifr = (((t6613_g))(l50372_th2))(t50376_ar)
            end
    return t50350_ifr
end
end
    t50398_lv = ((t50378_a) -> begin
    @nospecialize t50378_a
        t50379_tryr = nothing
        try
            t50381_lv = t2115_g(l50346_dtm, t50378_a)
            l50382_xt = getfield((t50381_lv), 1)
            l50383_yt = getfield((t50381_lv), 2)
            t50384_ar = ((t2188_g))(l50383_yt)
            t50385_ar = ((t2188_g))(l50382_xt)
            t50386_ar = (((l50377_NUM_DIVMOD_CONV))(t50385_ar))(t50384_ar)
            t50379_tryr = ((t6550_g))(t50386_ar)
        catch t50387_exn
            if !(t50387_exn isa MLException); rethrow(); end
            t50380_tryd = false
            if !t50380_tryd
                if ((t50387_exn) isa HolError)
                    t50379_tryr = ml_failwith("NUM_DIV_CONV")
                    t50380_tryd = true
                end
            end
            if !t50380_tryd; rethrow(); end
        end
    return t50379_tryr
end, (t50388_a) -> begin
    @nospecialize t50388_a
        t50389_tryr = nothing
        try
            t50391_lv = t2115_g(l50347_mtm, t50388_a)
            l50392_xt = getfield((t50391_lv), 1)
            l50393_yt = getfield((t50391_lv), 2)
            t50394_ar = ((t2188_g))(l50393_yt)
            t50395_ar = ((t2188_g))(l50392_xt)
            t50396_ar = (((l50377_NUM_DIVMOD_CONV))(t50395_ar))(t50394_ar)
            t50389_tryr = ((t6576_g))(t50396_ar)
        catch t50397_exn
            if !(t50397_exn isa MLException); rethrow(); end
            t50390_tryd = false
            if !t50390_tryd
                if ((t50397_exn) isa HolError)
                    t50389_tryr = ml_failwith("NUM_MOD_CONV")
                    t50390_tryd = true
                end
            end
            if !t50390_tryd; rethrow(); end
        end
    return t50389_tryr
end)
    l50399_NUM_DIV_CONV = getfield((t50398_lv), 1)
    l50400_NUM_MOD_CONV = getfield((t50398_lv), 2)
    (l50399_NUM_DIV_CONV, l50400_NUM_MOD_CONV)
end
const t50401_g = getfield(t50333_initres, 1)
const t50402_g = getfield(t50333_initres, 2)
# source calc_num.ml:1397:1336427
const t50403_g = let
    l50404_suc = t5809_g("SUC")
    l50405_mul = t5809_g("(*)")
    t50406_tp = t11320_g(PCons(t45155_g, NIL))
    t50407_tp = t5809_g("FACT 0 = 1")
    t50408_ar = (t50407_tp, t50406_tp)
    l50409_pth_0 = t9927_g(t50408_ar)
    t50410_ar = t11320_g(PCons(t45155_g, NIL))
    t50411_ar = (((t301_g))(t8981_g))(t5870_g)
    t50412_ar = t9477_g(t50411_ar)
    t50413_ar = ((t8574_g))(t50412_ar)
    t50414_tp = (((t8548_g))(t50413_ar))(t50410_ar)
    t50415_tp = t5809_g("(SUC x = y) ==> (FACT x = w) ==> (y * w = z) ==> (FACT y = z)")
    t50416_ar = (t50415_tp, t50414_tp)
    l50417_pth_suc = t9927_g(t50416_ar)
    l50418_w = t5809_g("w:num")
    l50419_x = t5809_g("x:num")
    l50420_y = t5809_g("y:num")
    l50421_z = t5809_g("z:num")
    l50428_mksuc = (t50422_a) -> begin
    @nospecialize t50422_a
        t50423_ar = bn_num_of_int(1)
        l50424_n_ = bn_sub_slash(t50422_a, t50423_ar)
        t50425_tp = ((t43244_g))(l50424_n_)
        t50426_ar = (l50404_suc, t50425_tp)
        t50427_ar = mk_comb(t50426_ar)
    return ((t50251_g))(t50427_ar)
end
    t50429_cell = MLRef(nothing)
    t50429_cell[] = (t50430_a) -> begin
    @nospecialize t50430_a
        t50431_ar = bn_num_of_int(0)
        t50432_ifr = nothing
        if (bn_eq_slash(t50430_a, t50431_ar))
            t50432_ifr = l50409_pth_0
        else
            l50433_th0 = ((l50428_mksuc))(t50430_a)
            t50434_ar = concl(l50433_th0)
            t50435_ar = ((t5817_g))(t50434_ar)
            l50436_tmx = rand(t50435_ar)
            t50437_ar = concl(l50433_th0)
            l50438_tm0 = rand(t50437_ar)
            t50439_ar = bn_num_of_int(1)
            t50440_ar = bn_sub_slash(t50430_a, t50439_ar)
            l50441_th1 = ((t50429_cell[]))(t50440_ar)
            t50442_ar = concl(l50441_th1)
            l50443_tm1 = rand(t50442_ar)
            t50444_ar = ((((t2126_g))(l50405_mul))(l50438_tm0))(l50443_tm1)
            l50445_th2 = ((t50253_g))(t50444_ar)
            t50446_ar = concl(l50445_th2)
            l50447_tm2 = rand(t50446_ar)
            l50448_pth = INST(PCons((l50436_tmx, l50419_x), PCons((l50438_tm0, l50420_y), PCons((l50443_tm1, l50418_w), PCons((l50447_tm2, l50421_z), NIL)))), l50417_pth_suc)
            t50449_ar = (((t6613_g))(l50448_pth))(l50433_th0)
            t50450_ar = (((t6613_g))(t50449_ar))(l50441_th1)
            t50432_ifr = (((t6613_g))(t50450_ar))(l50445_th2)
        end
    return t50432_ifr
end
    (t50451_a) -> begin
    @nospecialize t50451_a
        t50452_tryr = nothing
        try
            t50454_lv = dest_comb(t50451_a)
            l50455_l = getfield((t50454_lv), 1)
            l50456_r = getfield((t50454_lv), 2)
            t50457_ar = dest_const(l50455_l)
            t50458_ar = ml_fst(t50457_ar)
            t50459_ifr = nothing
            if (ml_eq(t50458_ar, "FACT"))
                t50460_ar = ((t2188_g))(l50456_r)
                t50459_ifr = ((t50429_cell[]))(t50460_ar)
            else
                t50459_ifr = t266_g(nothing)
            end
            t50452_tryr = t50459_ifr
        catch t50461_exn
            if !(t50461_exn isa MLException); rethrow(); end
            t50453_tryd = false
            if !t50453_tryd
                if ((t50461_exn) isa HolError)
                    t50452_tryr = ml_failwith("NUM_FACT_CONV")
                    t50453_tryd = true
                end
            end
            if !t50453_tryd; rethrow(); end
        end
    return t50452_tryr
end
end
# source calc_num.ml:1429:1337489
const t50462_g = let
    t50463_ar = t11246_g(t282_g, PCons(t13940_g, NIL))
    t50464_ar = ((t5977_g))(t50256_g)
    t50465_ar = ((t5966_g))(t50464_ar)
    t50466_ar = ((t5966_g))(t50465_ar)
    t50467_ar = ((t10225_g))(t43990_g)
    t50468_ar = (((t5919_g))(t50467_ar))(t50466_ar)
    (((t5919_g))(t50468_ar))(t50463_ar)
end
# source calc_num.ml:1434:1337623
const t50469_g = let
    t50470_ar = t11246_g(t282_g, PCons(t13940_g, NIL))
    t50471_ar = ((t5977_g))(t50256_g)
    t50472_ar = ((t5966_g))(t50471_ar)
    t50473_ar = ((t5966_g))(t50472_ar)
    t50474_ar = ((t10225_g))(t43992_g)
    t50475_ar = (((t5919_g))(t50474_ar))(t50473_ar)
    (((t5919_g))(t50475_ar))(t50470_ar)
end
# source calc_num.ml:1443:1337998
const t50476_g = let
    t50477_ar = ((t11217_g))(nothing)
    t50478_tp = t5809_g("NUMERAL m = NUMERAL n")
    t50479_c = (t50478_tp, t50257_g)
    t50480_c = PCons(t50479_c, NIL)
    t50481_tp = t5809_g("NUMERAL m >= NUMERAL n")
    t50482_c = (t50481_tp, t50260_g)
    t50483_c = PCons(t50482_c, t50480_c)
    t50484_tp = t5809_g("NUMERAL m > NUMERAL n")
    t50485_c = (t50484_tp, t50258_g)
    t50486_c = PCons(t50485_c, t50483_c)
    t50487_tp = t5809_g("NUMERAL m <= NUMERAL n")
    t50488_c = (t50487_tp, t50256_g)
    t50489_c = PCons(t50488_c, t50486_c)
    t50490_tp = t5809_g("NUMERAL m < NUMERAL n")
    t50491_c = (t50490_tp, t50255_g)
    t50492_ar = PCons(t50491_c, t50489_c)
    t50493_ar = ((t275_g))(t10366_g)
    l50494_gconv_net = t450_g(t50493_ar, t50492_ar, t50477_ar)
    ((t10454_g))(l50494_gconv_net)
end
# source calc_num.ml:1453:1338326
const t50495_g = let
    t50496_tp = t5809_g("MIN (NUMERAL m) (NUMERAL n)")
    t50497_c = (t50496_tp, t50469_g)
    t50498_c = PCons(t50497_c, NIL)
    t50499_tp = t5809_g("MAX (NUMERAL m) (NUMERAL n)")
    t50500_c = (t50499_tp, t50462_g)
    t50501_c = PCons(t50500_c, t50498_c)
    t50502_tp = t5809_g("(NUMERAL m) MOD (NUMERAL n)")
    t50503_c = (t50502_tp, t50402_g)
    t50504_c = PCons(t50503_c, t50501_c)
    t50505_tp = t5809_g("(NUMERAL m) DIV (NUMERAL n)")
    t50506_c = (t50505_tp, t50401_g)
    t50507_c = PCons(t50506_c, t50504_c)
    t50508_tp = t5809_g("(NUMERAL m) EXP (NUMERAL n)")
    t50509_c = (t50508_tp, t50254_g)
    t50510_c = PCons(t50509_c, t50507_c)
    t50511_tp = t5809_g("NUMERAL m * NUMERAL n")
    t50512_c = (t50511_tp, t50253_g)
    t50513_c = PCons(t50512_c, t50510_c)
    t50514_tp = t5809_g("NUMERAL m - NUMERAL n")
    t50515_c = (t50514_tp, t50296_g)
    t50516_c = PCons(t50515_c, t50513_c)
    t50517_tp = t5809_g("NUMERAL m + NUMERAL n")
    t50518_c = (t50517_tp, t50252_g)
    t50519_c = PCons(t50518_c, t50516_c)
    t50520_tp = t5809_g("ODD(NUMERAL n)")
    t50521_c = (t50520_tp, t48360_g)
    t50522_c = PCons(t50521_c, t50519_c)
    t50523_tp = t5809_g("EVEN(NUMERAL n)")
    t50524_c = (t50523_tp, t48354_g)
    t50525_c = PCons(t50524_c, t50522_c)
    t50526_tp = t5809_g("NUMERAL m = NUMERAL n")
    t50527_c = (t50526_tp, t50257_g)
    t50528_c = PCons(t50527_c, t50525_c)
    t50529_tp = t5809_g("NUMERAL m >= NUMERAL n")
    t50530_c = (t50529_tp, t50260_g)
    t50531_c = PCons(t50530_c, t50528_c)
    t50532_tp = t5809_g("NUMERAL m > NUMERAL n")
    t50533_c = (t50532_tp, t50258_g)
    t50534_c = PCons(t50533_c, t50531_c)
    t50535_tp = t5809_g("NUMERAL m <= NUMERAL n")
    t50536_c = (t50535_tp, t50256_g)
    t50537_c = PCons(t50536_c, t50534_c)
    t50538_tp = t5809_g("NUMERAL m < NUMERAL n")
    t50539_c = (t50538_tp, t50255_g)
    t50540_c = PCons(t50539_c, t50537_c)
    t50541_tp = t5809_g("FACT(NUMERAL n)")
    t50542_c = (t50541_tp, t50403_g)
    t50543_c = PCons(t50542_c, t50540_c)
    t50544_tp = t5809_g("PRE(NUMERAL n)")
    t50545_c = (t50544_tp, t50262_g)
    t50546_c = PCons(t50545_c, t50543_c)
    t50547_tp = t5809_g("SUC(NUMERAL n)")
    t50548_c = (t50547_tp, t50251_g)
    PCons(t50548_c, t50546_c)
end
# source calc_num.ml:1473:1339088
const t50549_g = let
    t50550_ar = ((t11217_g))(nothing)
    t50551_ar = ((t275_g))(t10366_g)
    l50552_gconv_net = t450_g(t50551_ar, t50495_g, t50550_ar)
    ((t10454_g))(l50552_gconv_net)
end
# source calc_num.ml:1478:1339222
const t50553_g = let
    ((t6262_g))(t50549_g)
end
# source calc_num.ml:1480:1339271
const t50554_g = let
    l50562_convlist = (((t339_g))((t50555_a) -> begin
    @nospecialize t50555_a
        l50556_pat = getfield((t50555_a), 1)
        l50557_the_conv = getfield((t50555_a), 2)
        t50558_lv = ((t1829_g))(l50556_pat)
        l50559_c = getfield((t50558_lv), 1)
        l50560_args = getfield((t50558_lv), 2)
        t50561_tp = ((t632_g))(l50560_args)
    return (l50559_c, t50561_tp, l50557_the_conv)
end))(t50495_g)
    (t50563_a) -> begin
    @nospecialize t50563_a
    return t450_g((t50564_a) -> begin
    @nospecialize t50564_a
            return (t50565_a) -> begin
    @nospecialize t50565_a
    return t42807_g(t50564_a, t50563_a)
end
end, l50562_convlist, nothing)
end
end
# source calc_num.ml:1487:1339535
const t50566_g = let
    l50567_cs = t42832_g(nothing)
    t50568_ar = t5809_g("COND: bool -> A -> A -> A")
    t50569_disc = t42817_g(l50567_cs, t50568_ar, Some(1))
    t50570_disc = ((t50554_g))(l50567_cs)
    t42785_g(l50567_cs)
end
# source calc_num.ml:1493:1339714
const t50571_g = let
    ((t8871_g))(t50553_g)
end
# source calc_num.ml:1499:1340004
const t50572_g = let
    l50573_SUC_tm = t5809_g("SUC")
    (t50574_a) -> begin
    @nospecialize t50574_a
        t50575_ar = bn_num_of_int(1)
        t50576_ar = ((t2188_g))(t50574_a)
        l50577_n = bn_sub_slash(t50576_ar, t50575_ar)
        t50578_ar = bn_num_of_int(0)
        t50579_ifr = nothing
        if (bn_lt_slash(l50577_n, t50578_ar))
            t50579_ifr = ml_failwith("num_CONV")
        else
            l50580_tm_ = ((t43244_g))(l50577_n)
            t50581_ar = mk_comb((l50573_SUC_tm, l50580_tm_))
            t50582_ar = ((t50251_g))(t50581_ar)
            t50579_ifr = t5870_g(t50582_ar)
        end
    return t50579_ifr
end
end
# source calc_num.ml:1511:1340461
const t50583_g = let
    t50584_tp = t11320_g(PCons(t43984_g, NIL))
    t50585_tp = t5809_g("(!n. n < 0 ==> P n) <=> T")
    t50586_ar = (t50585_tp, t50584_tp)
    l50587_pth_base = t9927_g(t50586_ar)
    t50588_ar = t17435_g(NIL)
    t50589_ar = t11320_g(PCons(t43984_g, NIL))
    t50590_tp = (((t8548_g))(t50589_ar))(t50588_ar)
    t50591_tp = t5809_g("(!n. n < SUC k ==> P n) <=> (!n. n < k ==> P n) /\\ P k")
    t50592_ar = (t50591_tp, t50590_tp)
    l50593_pth_step = t9927_g(t50592_ar)
    l50594_base_CONV = t11246_g(t282_g, PCons(l50587_pth_base, NIL))
    t50595_ar = t11246_g(t282_g, PCons(l50593_pth_step, NIL))
    t50596_ar = ((t5977_g))(t50572_g)
    t50597_ar = ((t5990_g))(t50596_ar)
    t50598_ar = ((t6052_g))(t50597_ar)
    l50599_step_CONV = (((t5919_g))(t50598_ar))(t50595_ar)
    t50600_cell = MLRef(nothing)
    t50600_cell[] = (t50601_a) -> begin
    @nospecialize t50601_a
        t50602_ar = ((t5990_g))(t50600_cell[])
        t50603_ar = (((t5919_g))(l50599_step_CONV))(t50602_ar)
    return t5930_g(l50594_base_CONV, t50603_ar, t50601_a)
end
    t50604_c = ((t6377_g))(t11499_g)
    t50605_ar = PCons(t50604_c, NIL)
    t50606_ar = t11253_g(t50605_ar)
    (((t5919_g))(t50600_cell[]))(t50606_ar)
end
# source calc_num.ml:1530:1341216
const t50607_g = let
    t50608_ar = t11320_g(NIL)
    t50609_ar = ((t8871_g))(t46990_g)
    t50610_ar = t11320_g(PCons(t43914_g, PCons(t43936_g, NIL)))
    t50611_ar = t11320_g(PCons(t43781_g, PCons(t43786_g, PCons(t43165_g, NIL))))
    t50612_ar = t11320_g(PCons(t43914_g, PCons(t43952_g, NIL)))
    t50613_ar = (((t8548_g))(t50612_ar))(t50611_ar)
    t50614_ar = (((t8548_g))(t50613_ar))(t50610_ar)
    t50615_ar = (((t8548_g))(t50614_ar))(t50609_ar)
    t50616_tp = (((t8548_g))(t50615_ar))(t50608_ar)
    t50617_tp = t5809_g("(a EXP 0) MOD n = 1 MOD n /\\\n     (a EXP (NUMERAL(BIT0 k))) MOD n =\n     ((a EXP (NUMERAL k) MOD n) EXP 2) MOD n /\\\n     (a EXP (NUMERAL(BIT1 k))) MOD n =\n     (a * ((a EXP (NUMERAL k) MOD n) EXP 2) MOD n) MOD n")
    t50618_ar = (t50617_tp, t50616_tp)
    t50619_scrut = t301_g(t6609_g, t9927_g, t50618_ar)
    t50620_m = nothing
    t50621_md = false
    if !t50621_md
        l50624_pth_0 = nothing
        l50623_pth_even = nothing
        l50622_pth_odd = nothing
        if (((t50619_scrut) isa PCons) && (((getfield((t50619_scrut), :tail)) isa PCons) && (((getfield((getfield((t50619_scrut), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((t50619_scrut), :tail)), :tail)), :tail)) isa PNil))))
            l50624_pth_0 = getfield((t50619_scrut), :head)
            l50623_pth_even = getfield((getfield((t50619_scrut), :tail)), :head)
            l50622_pth_odd = getfield((getfield((getfield((t50619_scrut), :tail)), :tail)), :head)
            l50625_conv_zero = t11246_g(t282_g, PCons(t45531_g, NIL))
            l50626_conv_0 = t11246_g(t282_g, PCons(l50624_pth_0, NIL))
            l50627_conv_even = t11246_g(t282_g, PCons(l50623_pth_even, NIL))
            l50628_conv_odd = t11246_g(t282_g, PCons(l50622_pth_odd, NIL))
            t50629_cell = MLRef(nothing)
            t50629_cell[] = (t50630_a) -> begin
    @nospecialize t50630_a
                t50631_ar = ((t5990_g))(t50629_cell[])
                t50632_ar = (((t5919_g))(t50631_ar))(t50254_g)
                t50633_ar = ((t5990_g))(t50632_ar)
                t50634_ar = (((t5919_g))(t50633_ar))(t50402_g)
                t50635_ar = ((t5977_g))(t50634_ar)
                t50636_ar = (((t5919_g))(t50635_ar))(t50253_g)
                t50637_ar = ((t5990_g))(t50636_ar)
                t50638_ar = (((t5919_g))(l50628_conv_odd))(t50637_ar)
                t50639_ar = (((t5919_g))(t50638_ar))(t50402_g)
                t50640_ar = ((t5990_g))(t50629_cell[])
                t50641_ar = (((t5919_g))(t50640_ar))(t50254_g)
                t50642_ar = ((t5990_g))(t50641_ar)
                t50643_ar = (((t5919_g))(l50627_conv_even))(t50642_ar)
                t50644_ar = (((t5919_g))(t50643_ar))(t50402_g)
                t50645_ar = (((t5919_g))(l50626_conv_0))(t50402_g)
                t50646_ar = (((t5930_g))(t50645_ar))(t50644_ar)
    return t5930_g(t50646_ar, t50639_ar, t50630_a)
end
            t50647_ar = (((t5919_g))(l50625_conv_zero))(t50254_g)
            l50648_fullconv = (((t5930_g))(t50647_ar))(t50629_cell[])
            t50620_m = (t50649_a) -> begin
    @nospecialize t50649_a
                t50650_scrut = t50649_a
                t50651_m = nothing
                t50652_md = false
                if !t50652_md
                    l50653_m = nothing
                    l50654_k = nothing
                    l50655_n = nothing
                    if (((t50650_scrut) isa Application) && (((getfield((t50650_scrut), :fn)) isa Application) && ((((getfield((getfield((t50650_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t50650_scrut), :fn)), :fn)), :name)), "MOD"))) && (((getfield((getfield((t50650_scrut), :fn)), :arg)) isa Application) && (((getfield((getfield((getfield((t50650_scrut), :fn)), :arg)), :fn)) isa Application) && (((getfield((getfield((getfield((getfield((t50650_scrut), :fn)), :arg)), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((getfield((t50650_scrut), :fn)), :arg)), :fn)), :fn)), :name)), "EXP"))))))))
                        l50653_m = getfield((getfield((getfield((getfield((t50650_scrut), :fn)), :arg)), :fn)), :arg)
                        l50654_k = getfield((getfield((getfield((t50650_scrut), :fn)), :arg)), :arg)
                        l50655_n = getfield((t50650_scrut), :arg)
                        t50656_bl = ((t43361_g))(l50653_m)
                        t50657_br = false
                        if t50656_bl
                            t50658_bl = ((t43361_g))(l50654_k)
                            t50659_br = false
                            if t50658_bl
                                t50659_br = ((t43361_g))(l50655_n)
                            end
                            t50657_br = t50659_br
                        end
                        if (t50657_br)
                            t50651_m = ((l50648_fullconv))(t50649_a)
                            t50652_md = true
                        end
                    end
                end
                if !t50652_md
                    t50651_m = ml_failwith("EXP_MOD_CONV")
                    t50652_md = true
                end
                if !t50652_md
                    throw(Match_failure("calc_num.ml", 1556, 4))
                end
    return t50651_m
end
            t50621_md = true
        end
    end
    if !t50621_md
        throw(Match_failure("calc_num.ml", 1531, 2))
    end
    t50620_m
end
# source calc_num.ml:1567:1342833
const t50660_evalres = let
    t50661_d = t39150_g(t43361_g, t50495_g)
    nothing
end
# source calc_num.ml:1569:1342902
