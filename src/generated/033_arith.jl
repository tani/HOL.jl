# Generated from HOL Light source `arith.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source arith.ml:23:1176084
const t43701_evalres = let
    t43702_d = ((t2905_g))(("<", (12, "right")))
    nothing
end
# source arith.ml:24:1176119
const t43703_evalres = let
    t43704_d = ((t2905_g))(("<=", (12, "right")))
    nothing
end
# source arith.ml:25:1176155
const t43705_evalres = let
    t43706_d = ((t2905_g))((">", (12, "right")))
    nothing
end
# source arith.ml:26:1176190
const t43707_evalres = let
    t43708_d = ((t2905_g))((">=", (12, "right")))
    nothing
end
# source arith.ml:28:1176227
const t43709_evalres = let
    t43710_d = ((t2905_g))(("+", (16, "right")))
    nothing
end
# source arith.ml:29:1176262
const t43711_evalres = let
    t43712_d = ((t2905_g))(("-", (18, "left")))
    nothing
end
# source arith.ml:30:1176296
const t43713_evalres = let
    t43714_d = ((t2905_g))(("*", (20, "right")))
    nothing
end
# source arith.ml:31:1176331
const t43715_evalres = let
    t43716_d = ((t2905_g))(("EXP", (24, "left")))
    nothing
end
# source arith.ml:33:1176368
const t43717_evalres = let
    t43718_d = ((t2905_g))(("DIV", (22, "left")))
    nothing
end
# source arith.ml:34:1176404
const t43719_evalres = let
    t43720_d = ((t2905_g))(("MOD", (22, "left")))
    nothing
end
# source arith.ml:40:1176682
const t43721_g = let
    t43722_ar = t5809_g("(PRE 0 = 0) /\\\n  (!n. PRE (SUC n) = n)")
    (((t43648_g))(t43194_g))(t43722_ar)
end
# source arith.ml:48:1177017
const t43723_g = let
    t43724_ar = t5809_g("(!n. 0 + n = n) /\\\n  (!m n. (SUC m) + n = SUC(m + n))")
    (((t43648_g))(t43194_g))(t43724_ar)
end
# source arith.ml:52:1177126
const t43725_g = let
    t43726_ar = ((t11330_g))(PCons(t43723_g, NIL))
    t43727_tp = (((t8548_g))(t43188_g))(t43726_ar)
    t43728_tp = t5809_g("!m. m + 0 = m")
    t43729_ar = (t43728_tp, t43727_tp)
    t9927_g(t43729_ar)
end
# source arith.ml:56:1177206
const t43730_g = let
    t43731_ar = ((t11330_g))(PCons(t43723_g, NIL))
    t43732_tp = (((t8548_g))(t43188_g))(t43731_ar)
    t43733_tp = t5809_g("!m n. m + (SUC n) = SUC(m + n)")
    t43734_ar = (t43733_tp, t43732_tp)
    t9927_g(t43734_ar)
end
# source arith.ml:60:1177305
const t43735_g = let
    t43736_tp = t11320_g(PCons(t43723_g, PCons(t43725_g, PCons(t43730_g, NIL))))
    t43737_tp = t5809_g("(!n. 0 + n = n) /\\\n   (!m. m + 0 = m) /\\\n   (!m n. (SUC m) + n = SUC(m + n)) /\\\n   (!m n. m + (SUC n) = SUC(m + n))")
    t43738_ar = (t43737_tp, t43736_tp)
    t9927_g(t43738_ar)
end
# source arith.ml:67:1177489
const t43739_g = let
    t43740_ar = ((t11330_g))(PCons(t43735_g, NIL))
    t43741_tp = (((t8548_g))(t43188_g))(t43740_ar)
    t43742_tp = t5809_g("!m n. m + n = n + m")
    t43743_ar = (t43742_tp, t43741_tp)
    t9927_g(t43743_ar)
end
# source arith.ml:71:1177585
const t43744_g = let
    t43745_ar = ((t11330_g))(PCons(t43735_g, NIL))
    t43746_tp = (((t8548_g))(t43188_g))(t43745_ar)
    t43747_tp = t5809_g("!m n p. m + (n + p) = (m + n) + p")
    t43748_ar = (t43747_tp, t43746_tp)
    t9927_g(t43748_ar)
end
# source arith.ml:75:1177697
const t43749_g = let
    t43750_tp = t17435_g(PCons(t43744_g, PCons(t43739_g, NIL)))
    t43751_tp = t5809_g("(m + n = n + m) /\\\n   ((m + n) + p = m + (n + p)) /\\\n   (m + (n + p) = n + (m + p))")
    t43752_ar = (t43751_tp, t43750_tp)
    t9927_g(t43752_ar)
end
# source arith.ml:81:1177841
const t43753_g = let
    t43754_ar = t11320_g(PCons(t43735_g, PCons(t43185_g, NIL)))
    t43755_ar = ((t8574_g))(t43188_g)
    t43756_tp = (((t8548_g))(t43755_ar))(t43754_ar)
    t43757_tp = t5809_g("!m n. (m + n = 0) <=> (m = 0) /\\ (n = 0)")
    t43758_ar = (t43757_tp, t43756_tp)
    t9927_g(t43758_ar)
end
# source arith.ml:85:1177971
const t43759_g = let
    t43760_ar = ((t11330_g))(PCons(t43735_g, PCons(t42965_g, NIL)))
    t43761_tp = (((t8548_g))(t43188_g))(t43760_ar)
    t43762_tp = t5809_g("!m n p. (m + n = m + p) <=> (n = p)")
    t43763_ar = (t43762_tp, t43761_tp)
    t9927_g(t43763_ar)
end
# source arith.ml:89:1178099
const t43764_g = let
    t43765_ar = ((t9342_g))(t43759_g)
    t43766_ar = t11326_g(PCons(t43739_g, NIL))
    t43767_tp = (((t8548_g))(t43766_ar))(t43765_ar)
    t43768_tp = t5809_g("!m n p. (m + p = n + p) <=> (m = n)")
    t43769_ar = (t43768_tp, t43767_tp)
    t9927_g(t43769_ar)
end
# source arith.ml:93:1178236
const t43770_g = let
    t43771_ar = ((t11330_g))(PCons(t43735_g, PCons(t42965_g, NIL)))
    t43772_tp = (((t8548_g))(t43188_g))(t43771_ar)
    t43773_tp = t5809_g("!m n. (m + n = m) <=> (n = 0)")
    t43774_ar = (t43773_tp, t43772_tp)
    t9927_g(t43774_ar)
end
# source arith.ml:97:1178360
const t43775_g = let
    t43776_ar = ((t9342_g))(t43770_g)
    t43777_ar = t11326_g(PCons(t43739_g, NIL))
    t43778_tp = (((t8548_g))(t43777_ar))(t43776_ar)
    t43779_tp = t5809_g("!m n. (m + n = n) <=> (m = 0)")
    t43780_ar = (t43779_tp, t43778_tp)
    t9927_g(t43780_ar)
end
# source arith.ml:105:1178736
const t43781_g = let
    t43782_ar = ((t11330_g))(PCons(t43209_g, PCons(t43735_g, NIL)))
    t43783_tp = (((t8548_g))(t43188_g))(t43782_ar)
    t43784_tp = t5809_g("!n. BIT0 n = n + n")
    t43785_ar = (t43784_tp, t43783_tp)
    t9927_g(t43785_ar)
end
# source arith.ml:109:1178838
const t43786_g = let
    t43787_tp = t11320_g(PCons(t43230_g, PCons(t43781_g, NIL)))
    t43788_tp = t5809_g("!n. BIT1 n = SUC(n + n)")
    t43789_ar = (t43788_tp, t43787_tp)
    t9927_g(t43789_ar)
end
# source arith.ml:113:1178918
const t43790_g = let
    t43791_tp = t11320_g(PCons(t43165_g, PCons(t43781_g, NIL)))
    t43792_tp = t5809_g("!n. NUMERAL (BIT0 n) = NUMERAL n + NUMERAL n")
    t43793_ar = (t43792_tp, t43791_tp)
    t9927_g(t43793_ar)
end
# source arith.ml:117:1179022
const t43794_g = let
    t43795_tp = t11320_g(PCons(t43165_g, PCons(t43786_g, NIL)))
    t43796_tp = t5809_g("!n. NUMERAL (BIT1 n) = SUC(NUMERAL n + NUMERAL n)")
    t43797_ar = (t43796_tp, t43795_tp)
    t9927_g(t43797_ar)
end
# source arith.ml:125:1179372
const t43798_g = let
    t43799_c = (((t11270_g))(PCons(t43165_g, NIL)))(t43735_g)
    t43800_c = PCons(t43799_c, PCons(t43165_g, NIL))
    t43801_ar = PCons(t43786_g, t43800_c)
    t43802_tp = t11320_g(t43801_ar)
    t43803_tp = t5809_g("1 = SUC 0")
    t43804_ar = (t43803_tp, t43802_tp)
    t9927_g(t43804_ar)
end
# source arith.ml:129:1179471
const t43805_g = let
    t43806_c = (((t11270_g))(PCons(t43165_g, NIL)))(t43735_g)
    t43807_c = PCons(t43806_c, PCons(t43165_g, NIL))
    t43808_c = PCons(t43786_g, t43807_c)
    t43809_ar = PCons(t43781_g, t43808_c)
    t43810_tp = t11320_g(t43809_ar)
    t43811_tp = t5809_g("2 = SUC 1")
    t43812_ar = (t43811_tp, t43810_tp)
    t9927_g(t43812_ar)
end
# source arith.ml:137:1179817
const t43813_g = let
    t43814_tp = t11320_g(PCons(t43794_g, PCons(t43735_g, NIL)))
    t43815_tp = t5809_g("!m. SUC m = m + 1")
    t43816_ar = (t43815_tp, t43814_tp)
    t9927_g(t43816_ar)
end
# source arith.ml:145:1180139
const t43817_g = let
    t43818_ar = t5809_g("(!n. 0 * n = 0) /\\\n  (!m n. (SUC m) * n = (m * n) + n)")
    (((t43648_g))(t43194_g))(t43818_ar)
end
# source arith.ml:149:1180250
const t43819_g = let
    t43820_ar = ((t11330_g))(PCons(t43817_g, PCons(t43735_g, NIL)))
    t43821_tp = (((t8548_g))(t43188_g))(t43820_ar)
    t43822_tp = t5809_g("!m. m * 0 = 0")
    t43823_ar = (t43822_tp, t43821_tp)
    t9927_g(t43823_ar)
end
# source arith.ml:153:1180345
const t43824_g = let
    t43825_ar = ((t11330_g))(PCons(t43817_g, PCons(t43735_g, PCons(t43744_g, NIL))))
    t43826_tp = (((t8548_g))(t43188_g))(t43825_ar)
    t43827_tp = t5809_g("!m n. m * (SUC n) = m + (m * n)")
    t43828_ar = (t43827_tp, t43826_tp)
    t9927_g(t43828_ar)
end
# source arith.ml:157:1180471
const t43829_g = let
    t43830_tp = t11320_g(PCons(t43794_g, PCons(t43817_g, PCons(t43819_g, PCons(t43824_g, PCons(t43735_g, NIL))))))
    t43831_tp = t5809_g("(!n. 0 * n = 0) /\\\n   (!m. m * 0 = 0) /\\\n   (!n. 1 * n = n) /\\\n   (!m. m * 1 = m) /\\\n   (!m n. (SUC m) * n = (m * n) + n) /\\\n   (!m n. m * (SUC n) = m + (m * n))")
    t43832_ar = (t43831_tp, t43830_tp)
    t9927_g(t43832_ar)
end
# source arith.ml:166:1180728
const t43833_g = let
    t43834_ar = ((t6839_g))(t43739_g)
    t43835_c = ((t6490_g))(t43834_ar)
    t43836_c = PCons(t43835_c, NIL)
    t43837_ar = PCons(t43829_g, t43836_c)
    t43838_ar = ((t11330_g))(t43837_ar)
    t43839_tp = (((t8548_g))(t43188_g))(t43838_ar)
    t43840_tp = t5809_g("!m n. m * n = n * m")
    t43841_ar = (t43840_tp, t43839_tp)
    t9927_g(t43841_ar)
end
# source arith.ml:170:1180855
const t43842_g = let
    t43843_ar = ((t11330_g))(PCons(t43723_g, PCons(t43829_g, PCons(t43744_g, NIL))))
    t43844_ar = (((t8548_g))(t9225_g))(t43188_g)
    t43845_tp = (((t8548_g))(t43844_ar))(t43843_ar)
    t43846_tp = t5809_g("!m n p. m * (n + p) = (m * n) + (m * p)")
    t43847_ar = (t43846_tp, t43845_tp)
    t9927_g(t43847_ar)
end
# source arith.ml:174:1181010
const t43848_g = let
    t43849_ar = ((t9342_g))(t43842_g)
    t43850_ar = t11326_g(PCons(t43833_g, NIL))
    t43851_tp = (((t8548_g))(t43850_ar))(t43849_ar)
    t43852_tp = t5809_g("!m n p. (m + n) * p = (m * p) + (n * p)")
    t43853_ar = (t43852_tp, t43851_tp)
    t9927_g(t43853_ar)
end
# source arith.ml:178:1181157
const t43854_g = let
    t43855_ar = ((t11330_g))(PCons(t43829_g, PCons(t43848_g, NIL)))
    t43856_tp = (((t8548_g))(t43188_g))(t43855_ar)
    t43857_tp = t5809_g("!m n p. m * (n * p) = (m * n) * p")
    t43858_ar = (t43857_tp, t43856_tp)
    t9927_g(t43858_ar)
end
# source arith.ml:182:1181290
const t43859_g = let
    t43860_tp = t17435_g(PCons(t43854_g, PCons(t43833_g, NIL)))
    t43861_tp = t5809_g("(m * n = n * m) /\\\n   ((m * n) * p = m * (n * p)) /\\\n   (m * (n * p) = n * (m * p))")
    t43862_ar = (t43861_tp, t43860_tp)
    t9927_g(t43862_ar)
end
# source arith.ml:188:1181437
const t43863_g = let
    t43864_ar = t11320_g(PCons(t43829_g, PCons(t43735_g, PCons(t43185_g, NIL))))
    t43865_ar = ((t8574_g))(t43188_g)
    t43866_tp = (((t8548_g))(t43865_ar))(t43864_ar)
    t43867_tp = t5809_g("!m n. (m * n = 0) <=> (m = 0) \\/ (n = 0)")
    t43868_ar = (t43867_tp, t43866_tp)
    t9927_g(t43868_ar)
end
# source arith.ml:192:1181582
const t43869_g = let
    t43870_c = ((t6377_g))(t43744_g)
    t43871_c = PCons(t43870_c, PCons(t43759_g, NIL))
    t43872_ar = PCons(t42965_g, t43871_c)
    t43873_ar = ((t11330_g))(t43872_ar)
    t43874_c = ((t6377_g))(t43185_g)
    t43875_c = PCons(t43874_c, PCons(t43185_g, NIL))
    t43876_c = PCons(t43735_g, t43875_c)
    t43877_ar = PCons(t43829_g, t43876_c)
    t43878_ar = ((t11330_g))(t43877_ar)
    t43879_ar = ((t8574_g))(t43188_g)
    t43880_ar = t11320_g(PCons(t43829_g, PCons(t43185_g, NIL)))
    t43881_ar = (((t8548_g))(t43188_g))(t43880_ar)
    t43882_ar = (((t8548_g))(t43881_ar))(t43879_ar)
    t43883_ar = (((t8548_g))(t43882_ar))(t43878_ar)
    t43884_tp = (((t8548_g))(t43883_ar))(t43873_ar)
    t43885_tp = t5809_g("!m n p. (m * n = m * p) <=> (m = 0) \\/ (n = p)")
    t43886_ar = (t43885_tp, t43884_tp)
    t9927_g(t43886_ar)
end
# source arith.ml:199:1181881
const t43887_g = let
    t43888_ar = ((t9342_g))(t43869_g)
    t43889_ar = t11326_g(PCons(t43833_g, PCons(t11511_g, NIL)))
    t43890_tp = (((t8548_g))(t43889_ar))(t43888_ar)
    t43891_tp = t5809_g("!m n p. (m * p = n * p) <=> (m = n) \\/ (p = 0)")
    t43892_ar = (t43891_tp, t43890_tp)
    t9927_g(t43892_ar)
end
# source arith.ml:203:1182042
const t43893_g = let
    t43894_ar = t11320_g(PCons(t43790_g, PCons(t43829_g, PCons(t43848_g, NIL))))
    t43895_tp = (((t8548_g))(t9225_g))(t43894_ar)
    t43896_tp = t5809_g("!n. 2 * n = n + n")
    t43897_ar = (t43896_tp, t43895_tp)
    t9927_g(t43897_ar)
end
# source arith.ml:207:1182158
const t43898_g = let
    t43899_ar = ((t8871_g))(t14044_g)
    t43900_ar = t11320_g(PCons(t42965_g, PCons(t43753_g, PCons(t43863_g, NIL))))
    t43901_c = ((t6377_g))(t43185_g)
    t43902_c = PCons(t43901_c, NIL)
    t43903_c = PCons(t43794_g, t43902_c)
    t43904_c = PCons(t43790_g, t43903_c)
    t43905_c = PCons(t43735_g, t43904_c)
    t43906_ar = PCons(t43829_g, t43905_c)
    t43907_ar = t11320_g(t43906_ar)
    t43908_ar = (((t8548_g))(t43188_g))(t43188_g)
    t43909_ar = (((t8548_g))(t43908_ar))(t43907_ar)
    t43910_ar = (((t8548_g))(t43909_ar))(t43900_ar)
    t43911_tp = (((t8548_g))(t43910_ar))(t43899_ar)
    t43912_tp = t5809_g("!m n. (m * n = 1) <=> (m = 1) /\\ (n = 1)")
    t43913_ar = (t43912_tp, t43911_tp)
    t9927_g(t43913_ar)
end
# source arith.ml:218:1182653
const t43914_g = let
    t43915_ar = t5809_g("(!m. m EXP 0 = 1) /\\\n  (!m n. m EXP (SUC n) = m * (m EXP n))")
    (((t43648_g))(t43194_g))(t43915_ar)
end
# source arith.ml:222:1182769
const t43916_g = let
    t43917_ar = ((t11330_g))(PCons(t43794_g, PCons(t43185_g, PCons(t43185_g, PCons(t43914_g, PCons(t43829_g, PCons(t43735_g, PCons(t43753_g, NIL))))))))
    t43918_ar = ((t8574_g))(t43188_g)
    t43919_tp = (((t8548_g))(t43918_ar))(t43917_ar)
    t43920_tp = t5809_g("!m n. (m EXP n = 0) <=> (m = 0) /\\ ~(n = 0)")
    t43921_ar = (t43920_tp, t43919_tp)
    t9927_g(t43921_ar)
end
# source arith.ml:227:1182959
const t43922_g = let
    t43923_ar = ((t8871_g))(t14044_g)
    t43924_ar = ((t11330_g))(PCons(t43914_g, PCons(t43898_g, PCons(t43185_g, NIL))))
    t43925_ar = (((t8548_g))(t9225_g))(t43188_g)
    t43926_ar = (((t8548_g))(t43925_ar))(t43924_ar)
    t43927_tp = (((t8548_g))(t43926_ar))(t43923_ar)
    t43928_tp = t5809_g("!x n. x EXP n = 1 <=> x = 1 \\/ n = 0")
    t43929_ar = (t43928_tp, t43927_tp)
    t9927_g(t43929_ar)
end
# source arith.ml:232:1183119
const t43930_g = let
    t43931_ar = ((t11330_g))(PCons(t43916_g, PCons(t43922_g, NIL)))
    t43932_ar = (((t8548_g))(t9225_g))(t14101_g)
    t43933_tp = (((t8548_g))(t43932_ar))(t43931_ar)
    t43934_tp = t5809_g("!n. 0 EXP n = if n = 0 then 1 else 0")
    t43935_ar = (t43934_tp, t43933_tp)
    t9927_g(t43935_ar)
end
# source arith.ml:236:1183257
const t43936_g = let
    t43937_ar = ((t11330_g))(PCons(t43914_g, PCons(t43735_g, PCons(t43829_g, PCons(t43859_g, NIL)))))
    t43938_ar = (((t8548_g))(t9225_g))(t9225_g)
    t43939_ar = (((t8548_g))(t43938_ar))(t43188_g)
    t43940_tp = (((t8548_g))(t43939_ar))(t43937_ar)
    t43941_tp = t5809_g("!m n p. m EXP (n + p) = (m EXP n) * (m EXP p)")
    t43942_ar = (t43941_tp, t43940_tp)
    t9927_g(t43942_ar)
end
# source arith.ml:241:1183435
const t43943_g = let
    t43944_ar = ((t11330_g))(PCons(t43914_g, PCons(t43829_g, NIL)))
    t43945_tp = (((t8548_g))(t43188_g))(t43944_ar)
    t43946_tp = t5809_g("!n. 1 EXP n = 1")
    t43947_ar = (t43946_tp, t43945_tp)
    t9927_g(t43947_ar)
end
# source arith.ml:245:1183533
const t43948_g = let
    t43949_tp = t11320_g(PCons(t43798_g, PCons(t43914_g, PCons(t43829_g, PCons(t43735_g, NIL)))))
    t43950_tp = t5809_g("!n. n EXP 1 = n")
    t43951_ar = (t43950_tp, t43949_tp)
    t9927_g(t43951_ar)
end
# source arith.ml:249:1183627
const t43952_g = let
    t43953_tp = t11320_g(PCons(t43790_g, PCons(t43794_g, PCons(t43914_g, PCons(t43936_g, PCons(t43829_g, PCons(t43735_g, NIL)))))))
    t43954_tp = t5809_g("!n. n EXP 2 = n * n")
    t43955_ar = (t43954_tp, t43953_tp)
    t9927_g(t43955_ar)
end
# source arith.ml:253:1183749
const t43956_g = let
    t43957_ar = ((t11330_g))(PCons(t43914_g, PCons(t43829_g, PCons(t43859_g, NIL))))
    t43958_tp = (((t8548_g))(t43188_g))(t43957_ar)
    t43959_tp = t5809_g("!p m n. (m * n) EXP p = m EXP p * n EXP p")
    t43960_ar = (t43959_tp, t43958_tp)
    t9927_g(t43960_ar)
end
# source arith.ml:257:1183883
const t43961_g = let
    t43962_ar = ((t9342_g))(t43833_g)
    t43963_ar = t11320_g(PCons(t43956_g, NIL))
    t43964_c = (((t8548_g))(t43963_ar))(t43962_ar)
    t43965_c = PCons(t43964_c, NIL)
    t43966_ar = ((t11330_g))(PCons(t43914_g, PCons(t43829_g, NIL)))
    t43967_ar = ((t6261_g))(t6323_g)
    t43968_ar = ((t8871_g))(t43967_ar)
    t43969_ar = (((t8548_g))(t43968_ar))(t43188_g)
    t43970_c = (((t8548_g))(t43969_ar))(t43966_ar)
    t43971_ar = PCons(t43970_c, t43965_c)
    t43972_ar = ((t11330_g))(PCons(t43936_g, PCons(t43914_g, PCons(t43829_g, NIL))))
    t43973_ar = (((t8548_g))(t9225_g))(t43188_g)
    t43974_ar = (((t8548_g))(t43973_ar))(t43972_ar)
    t43975_tp = (((t8549_g))(t43974_ar))(t43971_ar)
    t43976_tp = t5809_g("!m n p. m EXP (n * p) = (m EXP n) EXP p")
    t43977_ar = (t43976_tp, t43975_tp)
    t9927_g(t43977_ar)
end
# source arith.ml:265:1184194
const t43978_g = let
    t43979_tp = t11320_g(PCons(t43961_g, NIL))
    t43980_tp = t5809_g("!x m n. (x EXP m) EXP n = x EXP (m * n)")
    t43981_ar = (t43980_tp, t43979_tp)
    t9927_g(t43981_ar)
end
# source arith.ml:273:1184528
const t43982_g = let
    t43983_ar = t5809_g("(!m. (m <= 0) <=> (m = 0)) /\\\n  (!m n. (m <= SUC n) <=> (m = SUC n) \\/ (m <= n))")
    (((t43648_g))(t43194_g))(t43983_ar)
end
# source arith.ml:277:1184663
const t43984_g = let
    t43985_ar = t5809_g("(!m. (m < 0) <=> F) /\\\n  (!m n. (m < SUC n) <=> (m = n) \\/ (m < n))")
    (((t43648_g))(t43194_g))(t43985_ar)
end
# source arith.ml:281:1184785
const t43986_g = let
    t43987_ar = t5809_g("m >= n <=> n <= m")
    ((t41122_g))(t43987_ar)
end
# source arith.ml:284:1184834
const t43988_g = let
    t43989_ar = t5809_g("m > n <=> n < m")
    ((t41122_g))(t43989_ar)
end
# source arith.ml:291:1185122
const t43990_g = let
    t43991_ar = t5809_g("!m n. MAX m n = if m <= n then n else m")
    ((t41122_g))(t43991_ar)
end
# source arith.ml:294:1185194
const t43992_g = let
    t43993_ar = t5809_g("!m n. MIN m n = if m <= n then m else n")
    ((t41122_g))(t43993_ar)
end
# source arith.ml:301:1185507
const t43994_g = let
    t43995_ar = ((t11330_g))(PCons(t43982_g, PCons(t43984_g, PCons(t43185_g, PCons(t42965_g, NIL)))))
    t43996_ar = (((t8548_g))(t9225_g))(t43188_g)
    t43997_tp = (((t8548_g))(t43996_ar))(t43995_ar)
    t43998_tp = t5809_g("!m n. (SUC m <= n) <=> (m < n)")
    t43999_ar = (t43998_tp, t43997_tp)
    t9927_g(t43999_ar)
end
# source arith.ml:305:1185642
const t44000_g = let
    t44001_ar = t11320_g(PCons(t43984_g, NIL))
    t44002_ar = ((t11330_g))(NIL)
    t44003_ar = t11326_g(PCons(t43984_g, PCons(t43982_g, NIL)))
    t44004_ar = (((t8548_g))(t9225_g))(t43188_g)
    t44005_ar = (((t8548_g))(t44004_ar))(t44003_ar)
    t44006_ar = (((t8548_g))(t44005_ar))(t44002_ar)
    t44007_tp = (((t8548_g))(t44006_ar))(t44001_ar)
    t44008_tp = t5809_g("!m n. (m < SUC n) <=> (m <= n)")
    t44009_ar = (t44008_tp, t44007_tp)
    t9927_g(t44009_ar)
end
# source arith.ml:310:1185806
const t44010_g = let
    t44011_tp = t11320_g(PCons(t43994_g, PCons(t44000_g, NIL)))
    t44012_tp = t5809_g("!m n. (SUC m <= SUC n) <=> (m <= n)")
    t44013_ar = (t44012_tp, t44011_tp)
    t9927_g(t44013_ar)
end
# source arith.ml:314:1185906
const t44014_g = let
    t44015_tp = t11320_g(PCons(t44000_g, PCons(t43994_g, NIL)))
    t44016_tp = t5809_g("!m n. (SUC m < SUC n) <=> (m < n)")
    t44017_ar = (t44016_tp, t44015_tp)
    t9927_g(t44017_ar)
end
# source arith.ml:322:1186245
const t44018_g = let
    t44019_ar = ((t11330_g))(PCons(t43982_g, NIL))
    t44020_tp = (((t8548_g))(t43188_g))(t44019_ar)
    t44021_tp = t5809_g("!n. 0 <= n")
    t44022_ar = (t44021_tp, t44020_tp)
    t9927_g(t44022_ar)
end
# source arith.ml:326:1186320
const t44023_g = let
    t44024_tp = t11320_g(PCons(t44000_g, PCons(t44018_g, NIL)))
    t44025_tp = t5809_g("!n. 0 < SUC n")
    t44026_ar = (t44025_tp, t44024_tp)
    t9927_g(t44026_ar)
end
# source arith.ml:334:1186632
const t44027_g = let
    t44028_ar = t11320_g(PCons(t43982_g, NIL))
    t44029_tp = (((t8548_g))(t43188_g))(t44028_ar)
    t44030_tp = t5809_g("!n. n <= n")
    t44031_ar = (t44030_tp, t44029_tp)
    t9927_g(t44031_ar)
end
# source arith.ml:338:1186706
const t44032_g = let
    t44033_ar = t11320_g(PCons(t43984_g, NIL))
    t44034_ar = ((t11330_g))(PCons(t44014_g, NIL))
    t44035_ar = (((t8548_g))(t43188_g))(t44034_ar)
    t44036_tp = (((t8548_g))(t44035_ar))(t44033_ar)
    t44037_tp = t5809_g("!n. ~(n < n)")
    t44038_ar = (t44037_tp, t44036_tp)
    t9927_g(t44038_ar)
end
# source arith.ml:342:1186811
const t44039_g = let
    t44040_tp = t17435_g(PCons(t44032_g, NIL))
    t44041_tp = t5809_g("!m n:num. m < n ==> ~(m = n)")
    t44042_ar = (t44041_tp, t44040_tp)
    t9927_g(t44042_ar)
end
# source arith.ml:350:1187133
const t44043_g = let
    t44044_c = ((t6377_g))(t43185_g)
    t44045_c = PCons(t44044_c, NIL)
    t44046_c = PCons(t43185_g, t44045_c)
    t44047_ar = PCons(t43982_g, t44046_c)
    t44048_ar = t11320_g(t44047_ar)
    t44049_ar = ((t11330_g))(PCons(t44010_g, PCons(t42965_g, NIL)))
    t44050_ar = ((t8574_g))(t43188_g)
    t44051_ar = (((t8548_g))(t44050_ar))(t44049_ar)
    t44052_tp = (((t8548_g))(t44051_ar))(t44048_ar)
    t44053_tp = t5809_g("!m n. (m <= n /\\ n <= m) <=> (m = n)")
    t44054_ar = (t44053_tp, t44052_tp)
    t9927_g(t44054_ar)
end
# source arith.ml:355:1187306
const t44055_g = let
    t44056_ar = t11320_g(PCons(t43984_g, NIL))
    t44057_ar = ((t11330_g))(PCons(t44014_g, NIL))
    t44058_ar = ((t8574_g))(t43188_g)
    t44059_ar = (((t8548_g))(t44058_ar))(t44057_ar)
    t44060_tp = (((t8548_g))(t44059_ar))(t44056_ar)
    t44061_tp = t5809_g("!m n. ~(m < n /\\ n < m)")
    t44062_ar = (t44061_tp, t44060_tp)
    t9927_g(t44062_ar)
end
# source arith.ml:359:1187432
const t44063_g = let
    t44064_ar = t11320_g(PCons(t43982_g, PCons(t43984_g, PCons(t43185_g, NIL))))
    t44065_ar = ((t11330_g))(PCons(t44010_g, PCons(t44014_g, NIL)))
    t44066_ar = ((t8574_g))(t43188_g)
    t44067_ar = (((t8548_g))(t44066_ar))(t44065_ar)
    t44068_tp = (((t8548_g))(t44067_ar))(t44064_ar)
    t44069_tp = t5809_g("!m n. ~(m <= n /\\ n < m)")
    t44070_ar = (t44069_tp, t44068_tp)
    t9927_g(t44070_ar)
end
# source arith.ml:364:1187583
const t44071_g = let
    t44072_ar = t11320_g(PCons(t44063_g, NIL))
    t44073_ar = t11326_g(PCons(t11502_g, NIL))
    t44074_tp = (((t8548_g))(t44073_ar))(t44072_ar)
    t44075_tp = t5809_g("!m n. ~(m < n /\\ n <= m)")
    t44076_ar = (t44075_tp, t44074_tp)
    t9927_g(t44076_ar)
end
# source arith.ml:372:1187941
const t44077_g = let
    t44078_ar = t11320_g(PCons(t43982_g, PCons(t43185_g, NIL)))
    t44079_ar = ((t11330_g))(PCons(t44010_g, PCons(t44018_g, NIL)))
    t44080_ar = ((t8574_g))(t43188_g)
    t44081_ar = (((t8548_g))(t44080_ar))(t44079_ar)
    t44082_tp = (((t8548_g))(t44081_ar))(t44078_ar)
    t44083_tp = t5809_g("!m n p. m <= n /\\ n <= p ==> m <= p")
    t44084_ar = (t44083_tp, t44082_tp)
    t9927_g(t44084_ar)
end
# source arith.ml:377:1188094
const t44085_g = let
    t44086_ar = t11320_g(PCons(t43984_g, PCons(t43185_g, NIL)))
    t44087_ar = ((t11330_g))(PCons(t44014_g, PCons(t44023_g, NIL)))
    t44088_ar = ((t8574_g))(t43188_g)
    t44089_ar = (((t8548_g))(t44088_ar))(t44087_ar)
    t44090_tp = (((t8548_g))(t44089_ar))(t44086_ar)
    t44091_tp = t5809_g("!m n p. m < n /\\ n < p ==> m < p")
    t44092_ar = (t44091_tp, t44090_tp)
    t9927_g(t44092_ar)
end
# source arith.ml:382:1188244
const t44093_g = let
    t44094_ar = t11320_g(PCons(t43984_g, PCons(t43982_g, PCons(t43185_g, NIL))))
    t44095_ar = ((t11330_g))(PCons(t44010_g, PCons(t44014_g, PCons(t44023_g, NIL))))
    t44096_ar = ((t8574_g))(t43188_g)
    t44097_ar = (((t8548_g))(t44096_ar))(t44095_ar)
    t44098_tp = (((t8548_g))(t44097_ar))(t44094_ar)
    t44099_tp = t5809_g("!m n p. m <= n /\\ n < p ==> m < p")
    t44100_ar = (t44099_tp, t44098_tp)
    t9927_g(t44100_ar)
end
# source arith.ml:387:1188408
const t44101_g = let
    t44102_ar = t11320_g(PCons(t43984_g, PCons(t43982_g, PCons(t43185_g, NIL))))
    t44103_ar = ((t11330_g))(PCons(t44010_g, PCons(t44014_g, PCons(t44023_g, NIL))))
    t44104_ar = ((t8574_g))(t43188_g)
    t44105_ar = (((t8548_g))(t44104_ar))(t44103_ar)
    t44106_tp = (((t8548_g))(t44105_ar))(t44102_ar)
    t44107_tp = t5809_g("!m n p. m < n /\\ n <= p ==> m < p")
    t44108_ar = (t44107_tp, t44106_tp)
    t9927_g(t44108_ar)
end
# source arith.ml:396:1188813
const t44109_g = let
    t44110_ar = ((t11330_g))(PCons(t44018_g, PCons(t44010_g, NIL)))
    t44111_ar = ((t8574_g))(t43188_g)
    t44112_tp = (((t8548_g))(t44111_ar))(t44110_ar)
    t44113_tp = t5809_g("!m n. m <= n \\/ n <= m")
    t44114_ar = (t44113_tp, t44112_tp)
    t9927_g(t44114_ar)
end
# source arith.ml:400:1188921
const t44115_g = let
    t44116_ar = t11320_g(PCons(t44023_g, NIL))
    t44117_ar = ((t268_g))(t9106_g)
    t44118_ar = ((t296_g))(t44117_ar)
    t44119_ar = (((t301_g))(t44118_ar))(t325_g)
    t44120_ar = (((t301_g))(t44119_ar))(frees)
    t44121_ar = (((t301_g))(t44120_ar))(ml_snd)
    t44122_ar = ((t296_g))(t44121_ar)
    t44123_c = ((t6377_g))(t43185_g)
    t44124_c = PCons(t44123_c, NIL)
    t44125_c = PCons(t43185_g, t44124_c)
    t44126_ar = PCons(t43984_g, t44125_c)
    t44127_ar = t11320_g(t44126_ar)
    t44128_ar = ((t11330_g))(PCons(t44014_g, PCons(t42965_g, NIL)))
    t44129_ar = ((t8574_g))(t43188_g)
    t44130_ar = (((t8548_g))(t44129_ar))(t44128_ar)
    t44131_ar = (((t8548_g))(t44130_ar))(t44127_ar)
    t44132_ar = (((t8548_g))(t44131_ar))(t44122_ar)
    t44133_ar = (((t8548_g))(t44132_ar))(t43188_g)
    t44134_tp = (((t8548_g))(t44133_ar))(t44116_ar)
    t44135_tp = t5809_g("!m n. (m < n) \\/ (n < m) \\/ (m = n)")
    t44136_ar = (t44135_tp, t44134_tp)
    t9927_g(t44136_ar)
end
# source arith.ml:407:1189180
const t44137_g = let
    t44138_ar = ((t11330_g))(PCons(t43994_g, PCons(t44000_g, PCons(t44018_g, NIL))))
    t44139_ar = ((t8574_g))(t43188_g)
    t44140_tp = (((t8548_g))(t44139_ar))(t44138_ar)
    t44141_tp = t5809_g("!m n. m <= n \\/ n < m")
    t44142_ar = (t44141_tp, t44140_tp)
    t9927_g(t44142_ar)
end
# source arith.ml:411:1189302
const t44143_g = let
    t44144_ar = ((t9342_g))(t44137_g)
    t44145_ar = t11326_g(PCons(t11511_g, NIL))
    t44146_tp = (((t8548_g))(t44145_ar))(t44144_ar)
    t44147_tp = t5809_g("!m n. m < n \\/ n <= m")
    t44148_ar = (t44147_tp, t44146_tp)
    t9927_g(t44148_ar)
end
# source arith.ml:419:1189657
const t44149_g = let
    t44150_ar = t11320_g(PCons(t43982_g, PCons(t43984_g, NIL)))
    t44151_ar = ((t11330_g))(PCons(t44010_g, PCons(t44014_g, PCons(t42965_g, PCons(t44018_g, PCons(t44023_g, NIL))))))
    t44152_ar = ((t8574_g))(t43188_g)
    t44153_ar = (((t8548_g))(t44152_ar))(t44151_ar)
    t44154_tp = (((t8548_g))(t44153_ar))(t44150_ar)
    t44155_tp = t5809_g("!m n. (m <= n) <=> (m < n) \\/ (m = n)")
    t44156_ar = (t44155_tp, t44154_tp)
    t9927_g(t44156_ar)
end
# source arith.ml:425:1189829
const t44157_g = let
    t44158_ar = ((t11330_g))(NIL)
    t44159_ar = (((t9434_g))(t9517_g))(t9046_g)
    t44160_ar = t9477_g(t44159_ar)
    t44161_c = (((t8548_g))(t44160_ar))(t44158_ar)
    t44162_c = PCons(t44161_c, NIL)
    t44163_ar = t11320_g(PCons(t44032_g, NIL))
    t44164_ar = ((t8710_g))(t9046_g)
    t44165_ar = t9477_g(t8984_g)
    t44166_ar = ((t11330_g))(NIL)
    t44167_ar = (((t8548_g))(t9020_g))(t44166_ar)
    t44168_ar = (((t8548_g))(t44167_ar))(t44165_ar)
    t44169_ar = (((t8548_g))(t44168_ar))(t44164_ar)
    t44170_c = (((t8548_g))(t44169_ar))(t44163_ar)
    t44171_ar = PCons(t44170_c, t44162_c)
    t44172_ar = ((t8574_g))(t9225_g)
    t44173_ar = t11320_g(PCons(t44149_g, NIL))
    t44174_ar = (((t8548_g))(t44173_ar))(t44172_ar)
    t44175_ar = (((t8548_g))(t44174_ar))(t9062_g)
    t44176_tp = (((t8549_g))(t44175_ar))(t44171_ar)
    t44177_tp = t5809_g("!m n. (m < n) <=> (m <= n) /\\ ~(m = n)")
    t44178_ar = (t44177_tp, t44176_tp)
    t9927_g(t44178_ar)
end
# source arith.ml:433:1190158
const t44179_g = let
    t44180_ar = t11320_g(PCons(t44023_g, NIL))
    t44181_ar = ((t268_g))(t9106_g)
    t44182_ar = ((t296_g))(t44181_ar)
    t44183_ar = (((t301_g))(t44182_ar))(t325_g)
    t44184_ar = (((t301_g))(t44183_ar))(frees)
    t44185_ar = (((t301_g))(t44184_ar))(ml_snd)
    t44186_ar = ((t296_g))(t44185_ar)
    t44187_c = ((t6377_g))(t43185_g)
    t44188_c = PCons(t44187_c, PCons(t44018_g, NIL))
    t44189_c = PCons(t43185_g, t44188_c)
    t44190_c = PCons(t43984_g, t44189_c)
    t44191_ar = PCons(t43982_g, t44190_c)
    t44192_ar = t11320_g(t44191_ar)
    t44193_ar = ((t11330_g))(PCons(t44010_g, PCons(t44014_g, NIL)))
    t44194_ar = ((t8574_g))(t43188_g)
    t44195_ar = (((t8548_g))(t44194_ar))(t44193_ar)
    t44196_ar = (((t8548_g))(t44195_ar))(t44192_ar)
    t44197_ar = (((t8548_g))(t44196_ar))(t44186_ar)
    t44198_ar = (((t8548_g))(t44197_ar))(t43188_g)
    t44199_tp = (((t8548_g))(t44198_ar))(t44180_ar)
    t44200_tp = t5809_g("!m n. ~(m <= n) <=> (n < m)")
    t44201_ar = (t44200_tp, t44199_tp)
    t9927_g(t44201_ar)
end
# source arith.ml:440:1190416
const t44202_g = let
    t44203_ar = t11320_g(PCons(t44023_g, NIL))
    t44204_ar = ((t268_g))(t9106_g)
    t44205_ar = ((t296_g))(t44204_ar)
    t44206_ar = (((t301_g))(t44205_ar))(t325_g)
    t44207_ar = (((t301_g))(t44206_ar))(frees)
    t44208_ar = (((t301_g))(t44207_ar))(ml_snd)
    t44209_ar = ((t296_g))(t44208_ar)
    t44210_c = ((t6377_g))(t43185_g)
    t44211_c = PCons(t44210_c, PCons(t44018_g, NIL))
    t44212_c = PCons(t43185_g, t44211_c)
    t44213_c = PCons(t43984_g, t44212_c)
    t44214_ar = PCons(t43982_g, t44213_c)
    t44215_ar = t11320_g(t44214_ar)
    t44216_ar = ((t11330_g))(PCons(t44010_g, PCons(t44014_g, NIL)))
    t44217_ar = ((t8574_g))(t43188_g)
    t44218_ar = (((t8548_g))(t44217_ar))(t44216_ar)
    t44219_ar = (((t8548_g))(t44218_ar))(t44215_ar)
    t44220_ar = (((t8548_g))(t44219_ar))(t44209_ar)
    t44221_ar = (((t8548_g))(t44220_ar))(t43188_g)
    t44222_tp = (((t8548_g))(t44221_ar))(t44203_ar)
    t44223_tp = t5809_g("!m n. ~(m < n) <=> n <= m")
    t44224_ar = (t44223_tp, t44222_tp)
    t9927_g(t44224_ar)
end
# source arith.ml:447:1190672
const t44225_g = let
    t44226_ar = ((t11330_g))(NIL)
    t44227_ar = ((t8574_g))(t9550_g)
    t44228_ar = t11320_g(PCons(t44157_g, NIL))
    t44229_ar = (((t8548_g))(t44228_ar))(t44227_ar)
    t44230_tp = (((t8548_g))(t44229_ar))(t44226_ar)
    t44231_tp = t5809_g("!m n. m < n ==> m <= n")
    t44232_ar = (t44231_tp, t44230_tp)
    t9927_g(t44232_ar)
end
# source arith.ml:451:1190792
const t44233_g = let
    t44234_ar = ((t11330_g))(PCons(t44027_g, NIL))
    t44235_ar = ((t8574_g))(t9550_g)
    t44236_tp = (((t8548_g))(t44235_ar))(t44234_ar)
    t44237_tp = t5809_g("!m n. (m = n) ==> m <= n")
    t44238_ar = (t44237_tp, t44236_tp)
    t9927_g(t44238_ar)
end
# source arith.ml:459:1191138
const t44239_g = let
    t44240_ar = ((t8871_g))(t14044_g)
    t44241_ar = ((t11330_g))(PCons(t43185_g, PCons(t43984_g, PCons(t11470_g, NIL))))
    t44242_ar = (((t8548_g))(t43188_g))(t44241_ar)
    t44243_tp = (((t8548_g))(t44242_ar))(t44240_ar)
    t44244_tp = t5809_g("!n. 0 < n <=> ~(n = 0)")
    t44245_ar = (t44244_tp, t44243_tp)
    t9927_g(t44245_ar)
end
# source arith.ml:464:1191267
const t44246_g = let
    t44247_c = ((t6377_g))(t44202_g)
    t44248_c = PCons(t44247_c, PCons(t43798_g, PCons(t43984_g, NIL)))
    t44249_ar = PCons(t44239_g, t44248_c)
    t44250_tp = t11320_g(t44249_ar)
    t44251_tp = t5809_g("(!n. ~(n = 0) ==> 0 < n) /\\\n   (!n. ~(n = 0) ==> 1 <= n) /\\\n   (!n. 0 < n ==> ~(n = 0)) /\\\n   (!n. 0 < n ==> 1 <= n) /\\\n   (!n. 1 <= n ==> 0 < n) /\\\n   (!n. 1 <= n ==> ~(n = 0))")
    t44252_ar = (t44251_tp, t44250_tp)
    t9927_g(t44252_ar)
end
# source arith.ml:477:1191755
const t44253_g = let
    t44254_c = ((t6377_g))(t11583_g)
    t44255_c = PCons(t44254_c, NIL)
    t44256_ar = PCons(t43759_g, t44255_c)
    t44257_ar = t11320_g(t44256_ar)
    t44258_ar = t11320_g(NIL)
    t44259_ar = t9477_g(t8981_g)
    t44260_ar = t11320_g(PCons(t43735_g, PCons(t42965_g, NIL)))
    t44261_ar = t11326_g(PCons(t11723_g, NIL))
    t44262_ar = (((t8548_g))(t44261_ar))(t43188_g)
    t44263_ar = (((t8548_g))(t44262_ar))(t44260_ar)
    t44264_ar = (((t8548_g))(t44263_ar))(t44259_ar)
    t44265_ar = (((t8548_g))(t44264_ar))(t44258_ar)
    t44266_ar = (((t8548_g))(t44265_ar))(t9295_g)
    t44267_c = (((t8548_g))(t44266_ar))(t44257_ar)
    t44268_c = PCons(t44267_c, NIL)
    t44269_ar = t11320_g(PCons(t43735_g, NIL))
    t44270_ar = t5809_g("SUC d")
    t44271_ar = ((t9224_g))(t44270_ar)
    t44272_ar = t5809_g("d:num")
    t44273_ar = (((t9480_g))(t44272_ar))(t8981_g)
    t44274_ar = t9477_g(t44273_ar)
    t44275_ar = (((t8548_g))(t44274_ar))(t44271_ar)
    t44276_c = (((t8548_g))(t44275_ar))(t44269_ar)
    t44277_c = PCons(t44276_c, NIL)
    t44278_ar = t11320_g(PCons(t43735_g, NIL))
    t44279_ar = t5809_g("0")
    t44280_ar = ((t9224_g))(t44279_ar)
    t44281_c = (((t8548_g))(t44280_ar))(t44278_ar)
    t44282_ar = PCons(t44281_c, t44277_c)
    t44283_ar = (((t9464_g))(t8981_g))(t9046_g)
    t44284_ar = t9477_g(t44283_ar)
    t44285_c = (((t8549_g))(t44284_ar))(t44282_ar)
    t44286_ar = PCons(t44285_c, t44268_c)
    t44287_c = (((t8549_g))(t9062_g))(t44286_ar)
    t44288_c = PCons(t44287_c, NIL)
    t44289_ar = t11320_g(PCons(t11696_g, PCons(t11583_g, NIL)))
    t44290_ar = ((t6839_g))(t43753_g)
    t44291_ar = ((t5990_g))(t6323_g)
    t44292_c = t6333_g(t44291_ar, t44290_ar)
    t44293_ar = PCons(t44292_c, NIL)
    t44294_ar = t11320_g(t44293_ar)
    t44295_c = (((t8548_g))(t44294_ar))(t44289_ar)
    t44296_ar = PCons(t44295_c, t44288_c)
    t44297_ar = ((t11330_g))(PCons(t43982_g, NIL))
    t44298_ar = (((t8548_g))(t9225_g))(t43188_g)
    t44299_ar = (((t8548_g))(t44298_ar))(t44297_ar)
    t44300_tp = (((t8549_g))(t44299_ar))(t44296_ar)
    t44301_tp = t5809_g("!m n. (m <= n) <=> (?d. n = m + d)")
    t44302_ar = (t44301_tp, t44300_tp)
    t9927_g(t44302_ar)
end
# source arith.ml:492:1192480
const t44303_g = let
    t44304_c = ((t6377_g))(t11583_g)
    t44305_c = PCons(t44304_c, NIL)
    t44306_c = PCons(t43759_g, t44305_c)
    t44307_ar = PCons(t42965_g, t44306_c)
    t44308_ar = t11320_g(t44307_ar)
    t44309_ar = t11320_g(NIL)
    t44310_ar = t9477_g(t8981_g)
    t44311_ar = t11320_g(PCons(t43735_g, PCons(t42965_g, NIL)))
    t44312_ar = t11326_g(PCons(t11723_g, NIL))
    t44313_ar = (((t8548_g))(t44312_ar))(t43188_g)
    t44314_ar = (((t8548_g))(t44313_ar))(t44311_ar)
    t44315_ar = (((t8548_g))(t44314_ar))(t44310_ar)
    t44316_ar = (((t8548_g))(t44315_ar))(t44309_ar)
    t44317_ar = (((t8548_g))(t44316_ar))(t9295_g)
    t44318_c = (((t8548_g))(t44317_ar))(t44308_ar)
    t44319_c = PCons(t44318_c, NIL)
    t44320_ar = t11320_g(PCons(t43735_g, NIL))
    t44321_ar = t5809_g("SUC d")
    t44322_ar = ((t9224_g))(t44321_ar)
    t44323_ar = t5809_g("d:num")
    t44324_ar = (((t9480_g))(t44323_ar))(t8981_g)
    t44325_ar = t9477_g(t44324_ar)
    t44326_ar = (((t8548_g))(t44325_ar))(t44322_ar)
    t44327_c = (((t8548_g))(t44326_ar))(t44320_ar)
    t44328_c = PCons(t44327_c, NIL)
    t44329_ar = t11320_g(PCons(t43735_g, NIL))
    t44330_ar = t5809_g("0")
    t44331_ar = ((t9224_g))(t44330_ar)
    t44332_c = (((t8548_g))(t44331_ar))(t44329_ar)
    t44333_ar = PCons(t44332_c, t44328_c)
    t44334_ar = (((t9464_g))(t8981_g))(t9046_g)
    t44335_ar = t9477_g(t44334_ar)
    t44336_c = (((t8549_g))(t44335_ar))(t44333_ar)
    t44337_ar = PCons(t44336_c, t44319_c)
    t44338_ar = ((t11330_g))(PCons(t42965_g, NIL))
    t44339_c = ((t6377_g))(t43185_g)
    t44340_c = PCons(t44339_c, NIL)
    t44341_c = PCons(t43735_g, t44340_c)
    t44342_ar = PCons(t43984_g, t44341_c)
    t44343_ar = t11320_g(t44342_ar)
    t44344_ar = (((t8548_g))(t9225_g))(t43188_g)
    t44345_ar = (((t8548_g))(t44344_ar))(t44343_ar)
    t44346_ar = (((t8548_g))(t44345_ar))(t44338_ar)
    t44347_ar = (((t8548_g))(t44346_ar))(t9062_g)
    t44348_tp = (((t8549_g))(t44347_ar))(t44337_ar)
    t44349_tp = t5809_g("!m n. (m < n) <=> (?d. n = m + SUC d)")
    t44350_ar = (t44349_tp, t44348_tp)
    t9927_g(t44350_ar)
end
# source arith.ml:509:1193367
const t44351_g = let
    t44352_ar = ((t11330_g))(PCons(t43982_g, PCons(t43735_g, PCons(t44027_g, NIL))))
    t44353_ar = (((t8548_g))(t9225_g))(t43188_g)
    t44354_tp = (((t8548_g))(t44353_ar))(t44352_ar)
    t44355_tp = t5809_g("!m n. m <= m + n")
    t44356_ar = (t44355_tp, t44354_tp)
    t9927_g(t44356_ar)
end
# source arith.ml:514:1193487
const t44357_g = let
    t44358_ar = ((t9342_g))(t44351_g)
    t44359_ar = t11326_g(PCons(t43739_g, NIL))
    t44360_tp = (((t8548_g))(t44359_ar))(t44358_ar)
    t44361_tp = t5809_g("!m n. n <= m + n")
    t44362_ar = (t44361_tp, t44360_tp)
    t9927_g(t44362_ar)
end
# source arith.ml:518:1193590
const t44363_g = let
    t44364_ar = ((t11330_g))(PCons(t43735_g, PCons(t44014_g, NIL)))
    t44365_tp = (((t8548_g))(t43188_g))(t44364_ar)
    t44366_tp = t5809_g("!m n. (m < m + n) <=> (0 < n)")
    t44367_ar = (t44366_tp, t44365_tp)
    t9927_g(t44367_ar)
end
# source arith.ml:522:1193703
const t44368_g = let
    t44369_ar = ((t9342_g))(t44363_g)
    t44370_ar = t11326_g(PCons(t43739_g, NIL))
    t44371_tp = (((t8548_g))(t44370_ar))(t44369_ar)
    t44372_tp = t5809_g("!m n. (n < m + n) <=> (0 < m)")
    t44373_ar = (t44372_tp, t44371_tp)
    t9927_g(t44373_ar)
end
# source arith.ml:526:1193819
const t44374_g = let
    t44375_c = ((t6377_g))(t43744_g)
    t44376_c = PCons(t44375_c, PCons(t43759_g, NIL))
    t44377_ar = PCons(t44253_g, t44376_c)
    t44378_tp = t11320_g(t44377_ar)
    t44379_tp = t5809_g("!m n p. (m + n) <= (m + p) <=> n <= p")
    t44380_ar = (t44379_tp, t44378_tp)
    t9927_g(t44380_ar)
end
# source arith.ml:530:1193950
const t44381_g = let
    t44382_ar = ((t9342_g))(t44374_g)
    t44383_ar = t11326_g(PCons(t43739_g, NIL))
    t44384_tp = (((t8548_g))(t44383_ar))(t44382_ar)
    t44385_tp = t5809_g("!m n p. (m + p) <= (n + p) <=> (m <= n)")
    t44386_ar = (t44385_tp, t44384_tp)
    t9927_g(t44386_ar)
end
# source arith.ml:534:1194091
const t44387_g = let
    t44388_c = ((t6377_g))(t43744_g)
    t44389_c = PCons(t44388_c, PCons(t43759_g, PCons(t42965_g, NIL)))
    t44390_ar = PCons(t44303_g, t44389_c)
    t44391_tp = t11320_g(t44390_ar)
    t44392_tp = t5809_g("!m n p. (m + n) < (m + p) <=> n < p")
    t44393_ar = (t44392_tp, t44391_tp)
    t9927_g(t44393_ar)
end
# source arith.ml:538:1194229
const t44394_g = let
    t44395_ar = ((t9342_g))(t44387_g)
    t44396_ar = t11326_g(PCons(t43739_g, NIL))
    t44397_tp = (((t8548_g))(t44396_ar))(t44395_ar)
    t44398_tp = t5809_g("!m n p. (m + p) < (n + p) <=> (m < n)")
    t44399_ar = (t44398_tp, t44397_tp)
    t9927_g(t44399_ar)
end
# source arith.ml:542:1194368
const t44400_g = let
    t44401_ar = ((t11330_g))(PCons(t43749_g, NIL))
    t44402_ar = t5809_g("a + b")
    t44403_ar = ((t9224_g))(t44402_ar)
    t44404_ar = t5809_g("b:num")
    t44405_ar = ((t9223_g))(t44404_ar)
    t44406_ar = t5809_g("a:num")
    t44407_ar = ((t9223_g))(t44406_ar)
    t44408_ar = (((t9434_g))(t44407_ar))(t44405_ar)
    t44409_ar = t9477_g(t44408_ar)
    t44410_ar = t11320_g(PCons(t44253_g, NIL))
    t44411_ar = ((t8574_g))(t9225_g)
    t44412_ar = (((t8548_g))(t44411_ar))(t44410_ar)
    t44413_ar = (((t8548_g))(t44412_ar))(t44409_ar)
    t44414_ar = (((t8548_g))(t44413_ar))(t44403_ar)
    t44415_tp = (((t8548_g))(t44414_ar))(t44401_ar)
    t44416_tp = t5809_g("!m n p q. m <= p /\\ n <= q ==> m + n <= p + q")
    t44417_ar = (t44416_tp, t44415_tp)
    t9927_g(t44417_ar)
end
# source arith.ml:549:1194628
const t44418_g = let
    t44419_ar = ((t11330_g))(PCons(t42965_g, PCons(t43735_g, PCons(t43749_g, NIL))))
    t44420_ar = t5809_g("a + b")
    t44421_ar = ((t9224_g))(t44420_ar)
    t44422_ar = t5809_g("b:num")
    t44423_ar = ((t9223_g))(t44422_ar)
    t44424_ar = t5809_g("a:num")
    t44425_ar = ((t9223_g))(t44424_ar)
    t44426_ar = (((t9434_g))(t44425_ar))(t44423_ar)
    t44427_ar = t9477_g(t44426_ar)
    t44428_ar = t11320_g(PCons(t44253_g, PCons(t44303_g, NIL)))
    t44429_ar = ((t8574_g))(t9225_g)
    t44430_ar = (((t8548_g))(t44429_ar))(t44428_ar)
    t44431_ar = (((t8548_g))(t44430_ar))(t44427_ar)
    t44432_ar = (((t8548_g))(t44431_ar))(t44421_ar)
    t44433_tp = (((t8548_g))(t44432_ar))(t44419_ar)
    t44434_tp = t5809_g("!m n p q. m <= p /\\ n < q ==> m + n < p + q")
    t44435_ar = (t44434_tp, t44433_tp)
    t9927_g(t44435_ar)
end
# source arith.ml:556:1194920
const t44436_g = let
    t44437_ar = ((t9342_g))(t44418_g)
    t44438_ar = t11326_g(PCons(t43739_g, PCons(t11502_g, NIL)))
    t44439_tp = (((t8548_g))(t44438_ar))(t44437_ar)
    t44440_tp = t5809_g("!m n p q. m < p /\\ n <= q ==> m + n < p + q")
    t44441_ar = (t44440_tp, t44439_tp)
    t9927_g(t44441_ar)
end
# source arith.ml:561:1195065
const t44442_g = let
    t44443_ar = ((t11330_g))(NIL)
    t44444_ar = t9360_g(t44225_g)
    t44445_ar = ((t11330_g))(NIL)
    t44446_ar = t9360_g(t44436_g)
    t44447_ar = ((t8574_g))(t9550_g)
    t44448_ar = (((t8548_g))(t44447_ar))(t44446_ar)
    t44449_ar = (((t8548_g))(t44448_ar))(t44445_ar)
    t44450_ar = (((t8548_g))(t44449_ar))(t44444_ar)
    t44451_tp = (((t8548_g))(t44450_ar))(t44443_ar)
    t44452_tp = t5809_g("!m n p q. m < p /\\ n < q ==> m + n < p + q")
    t44453_ar = (t44452_tp, t44451_tp)
    t9927_g(t44453_ar)
end
# source arith.ml:571:1195502
const t44454_g = let
    t44455_ar = t11320_g(PCons(t43829_g, PCons(t43735_g, PCons(t44023_g, NIL))))
    t44456_ar = ((t8574_g))(t43188_g)
    t44457_tp = (((t8548_g))(t44456_ar))(t44455_ar)
    t44458_tp = t5809_g("!m n. (0 < m * n) <=> (0 < m) /\\ (0 < n)")
    t44459_ar = (t44458_tp, t44457_tp)
    t9927_g(t44459_ar)
end
# source arith.ml:575:1195642
const t44460_g = let
    t44461_ar = t11320_g(PCons(t43842_g, PCons(t43848_g, PCons(t43744_g, NIL))))
    t44462_ar = ((t11330_g))(PCons(t43842_g, NIL))
    t44463_ar = t5809_g("a * p + m * b + a * b")
    t44464_ar = ((t9224_g))(t44463_ar)
    t44465_ar = t5809_g("b:num")
    t44466_ar = ((t9223_g))(t44465_ar)
    t44467_ar = t5809_g("a:num")
    t44468_ar = ((t9223_g))(t44467_ar)
    t44469_ar = (((t9434_g))(t44468_ar))(t44466_ar)
    t44470_ar = t9477_g(t44469_ar)
    t44471_ar = t11320_g(PCons(t44253_g, NIL))
    t44472_ar = ((t8574_g))(t9225_g)
    t44473_ar = (((t8548_g))(t44472_ar))(t44471_ar)
    t44474_ar = (((t8548_g))(t44473_ar))(t44470_ar)
    t44475_ar = (((t8548_g))(t44474_ar))(t44464_ar)
    t44476_ar = (((t8548_g))(t44475_ar))(t44462_ar)
    t44477_tp = (((t8548_g))(t44476_ar))(t44461_ar)
    t44478_tp = t5809_g("!m n p q. m <= n /\\ p <= q ==> m * p <= n * q")
    t44479_ar = (t44478_tp, t44477_tp)
    t9927_g(t44479_ar)
end
# source arith.ml:584:1195998
const t44480_g = let
    t44481_c = ((t11330_g))(PCons(t43869_g, NIL))
    t44482_c = PCons(t44481_c, NIL)
    t44483_ar = ((t11330_g))(PCons(t44027_g, NIL))
    t44484_ar = t9360_g(t44460_g)
    t44485_c = (((t8548_g))(t44484_ar))(t44483_ar)
    t44486_ar = PCons(t44485_c, t44482_c)
    t44487_ar = t11320_g(PCons(t44157_g, NIL))
    t44488_ar = ((t8574_g))(t9225_g)
    t44489_ar = (((t8548_g))(t44488_ar))(t44487_ar)
    t44490_ar = (((t8548_g))(t44489_ar))(t9550_g)
    t44491_ar = (((t8548_g))(t44490_ar))(t9267_g)
    t44492_tp = (((t8549_g))(t44491_ar))(t44486_ar)
    t44493_tp = t5809_g("!m n p. ~(m = 0) /\\ n < p ==> m * n < m * p")
    t44494_ar = (t44493_tp, t44492_tp)
    t9927_g(t44494_ar)
end
# source arith.ml:590:1196243
const t44495_g = let
    t44496_ar = ((t6609_g))(t43829_g)
    t44497_ar = t366_g(4, t44496_ar)
    t44498_c = ((t6377_g))(t44497_ar)
    t44499_ar = PCons(t44498_c, PCons(t43185_g, NIL))
    t44500_ar = ((t11330_g))(t44499_ar)
    t44501_c = ((t6377_g))(t43744_g)
    t44502_c = PCons(t44501_c, NIL)
    t44503_c = PCons(t44374_g, t44502_c)
    t44504_ar = PCons(t43982_g, t44503_c)
    t44505_ar = t11320_g(t44504_ar)
    t44506_ar = t11320_g(PCons(t44010_g, NIL))
    t44507_ar = ((t11330_g))(PCons(t43829_g, PCons(t43735_g, PCons(t44027_g, PCons(t44018_g, PCons(t43185_g, NIL))))))
    t44508_ar = ((t8574_g))(t43188_g)
    t44509_ar = (((t8548_g))(t44508_ar))(t44507_ar)
    t44510_ar = (((t8548_g))(t44509_ar))(t44506_ar)
    t44511_ar = (((t8548_g))(t44510_ar))(t44505_ar)
    t44512_tp = (((t8548_g))(t44511_ar))(t44500_ar)
    t44513_tp = t5809_g("!m n p. (m * n) <= (m * p) <=> (m = 0) \\/ n <= p")
    t44514_ar = (t44513_tp, t44512_tp)
    t9927_g(t44514_ar)
end
# source arith.ml:598:1196573
const t44515_g = let
    t44516_ar = ((t9342_g))(t44495_g)
    t44517_ar = t11326_g(PCons(t43833_g, PCons(t11511_g, NIL)))
    t44518_tp = (((t8548_g))(t44517_ar))(t44516_ar)
    t44519_tp = t5809_g("!m n p. (m * p) <= (n * p) <=> (m <= n) \\/ (p = 0)")
    t44520_ar = (t44519_tp, t44518_tp)
    t9927_g(t44520_ar)
end
# source arith.ml:603:1196740
const t44521_g = let
    t44522_ar = ((t6609_g))(t43829_g)
    t44523_ar = t366_g(4, t44522_ar)
    t44524_c = ((t6377_g))(t44523_ar)
    t44525_ar = PCons(t44524_c, PCons(t43185_g, NIL))
    t44526_ar = ((t11330_g))(t44525_ar)
    t44527_c = ((t6377_g))(t43744_g)
    t44528_c = PCons(t44527_c, NIL)
    t44529_c = PCons(t44387_g, t44528_c)
    t44530_ar = PCons(t43984_g, t44529_c)
    t44531_ar = t11320_g(t44530_ar)
    t44532_ar = t11320_g(PCons(t44014_g, NIL))
    t44533_ar = ((t11330_g))(PCons(t43829_g, PCons(t43735_g, PCons(t44032_g, PCons(t44023_g, PCons(t43185_g, NIL))))))
    t44534_ar = ((t8574_g))(t43188_g)
    t44535_ar = (((t8548_g))(t44534_ar))(t44533_ar)
    t44536_ar = (((t8548_g))(t44535_ar))(t44532_ar)
    t44537_ar = (((t8548_g))(t44536_ar))(t44531_ar)
    t44538_tp = (((t8548_g))(t44537_ar))(t44526_ar)
    t44539_tp = t5809_g("!m n p. (m * n) < (m * p) <=> ~(m = 0) /\\ n < p")
    t44540_ar = (t44539_tp, t44538_tp)
    t9927_g(t44540_ar)
end
# source arith.ml:611:1197069
const t44541_g = let
    t44542_ar = ((t9342_g))(t44521_g)
    t44543_ar = t11326_g(PCons(t43833_g, PCons(t11502_g, NIL)))
    t44544_tp = (((t8548_g))(t44543_ar))(t44542_ar)
    t44545_tp = t5809_g("!m n p. (m * p) < (n * p) <=> (m < n) /\\ ~(p = 0)")
    t44546_ar = (t44545_tp, t44544_tp)
    t9927_g(t44546_ar)
end
# source arith.ml:616:1197235
const t44547_g = let
    t44548_ar = t11388_g(PCons(t43984_g, NIL))
    t44549_ar = ((t8871_g))(t13786_g)
    t44550_ar = t5809_g("m < n")
    t44551_ar = ((t9082_g))(t44550_ar)
    t44552_ar = ((t11397_g))(PCons(t44515_g, PCons(t44225_g, PCons(t44521_g, NIL))))
    t44553_ar = t5809_g("n * p")
    t44554_ar = ((t9224_g))(t44553_ar)
    t44555_ar = t9360_g(t44093_g)
    t44556_ar = ((t8574_g))(t9550_g)
    t44557_ar = (((t8548_g))(t44556_ar))(t44555_ar)
    t44558_ar = (((t8548_g))(t44557_ar))(t44554_ar)
    t44559_ar = (((t8548_g))(t44558_ar))(t44552_ar)
    t44560_ar = (((t8548_g))(t44559_ar))(t44551_ar)
    t44561_ar = (((t8548_g))(t44560_ar))(t44549_ar)
    t44562_tp = (((t8548_g))(t44561_ar))(t44548_ar)
    t44563_tp = t5809_g("!m n p q. m < n /\\ p < q ==> m * p < n * q")
    t44564_ar = (t44563_tp, t44562_tp)
    t9927_g(t44564_ar)
end
# source arith.ml:623:1197520
const t44565_g = let
    t44566_ar = t11320_g(PCons(t43829_g, PCons(t44018_g, PCons(t44357_g, NIL))))
    t44567_tp = (((t8548_g))(t43188_g))(t44566_ar)
    t44568_tp = t5809_g("!n. n <= n * n")
    t44569_ar = (t44568_tp, t44567_tp)
    t9927_g(t44569_ar)
end
# source arith.ml:627:1197630
const t44570_g = let
    t44571_ar = t17435_g(PCons(t43916_g, PCons(t44246_g, PCons(t43185_g, NIL))))
    t44572_ar = ((t11330_g))(PCons(t43994_g, PCons(t43805_g, NIL)))
    t44573_ar = t9360_g(t44436_g)
    t44574_ar = t11320_g(PCons(t43798_g, PCons(t43984_g, NIL)))
    t44575_ar = t11320_g(PCons(t43893_g, PCons(t43813_g, NIL)))
    t44576_ar = t11320_g(PCons(t43914_g, NIL))
    t44577_ar = (((t8548_g))(t43188_g))(t44576_ar)
    t44578_ar = (((t8548_g))(t44577_ar))(t44575_ar)
    t44579_ar = (((t8548_g))(t44578_ar))(t44574_ar)
    t44580_ar = (((t8548_g))(t44579_ar))(t44573_ar)
    t44581_ar = (((t8548_g))(t44580_ar))(t44572_ar)
    t44582_tp = (((t8548_g))(t44581_ar))(t44571_ar)
    t44583_tp = t5809_g("!n. n < 2 EXP n")
    t44584_ar = (t44583_tp, t44582_tp)
    t9927_g(t44584_ar)
end
# source arith.ml:638:1198123
const t44585_g = let
    t44586_tp = t17435_g(PCons(t44109_g, NIL))
    t44587_tp = t5809_g("(!m n. P m n <=> P n m) /\\ (!m n. m <= n ==> P m n) ==> !m n. P m n")
    t44588_ar = (t44587_tp, t44586_tp)
    t9927_g(t44588_ar)
end
# source arith.ml:642:1198242
const t44589_g = let
    t44590_tp = t17435_g(PCons(t44115_g, NIL))
    t44591_tp = t5809_g("(!m. P m m) /\\ (!m n. P m n <=> P n m) /\\ (!m n. m < n ==> P m n)\n   ==> !m y. P m y")
    t44592_ar = (t44591_tp, t44590_tp)
    t9927_g(t44592_ar)
end
# source arith.ml:647:1198378
const t44593_g = let
    t44594_tp = ((t40967_g))(PCons(t44109_g, NIL))
    t44595_tp = t5809_g("!P. (!x y z. P x y z ==> P y x z /\\ P x z y) /\\\n       (!x y z. x <= y /\\ y <= z ==> P x y z)\n       ==> !x y z. P x y z")
    t44596_ar = (t44595_tp, t44594_tp)
    t9927_g(t44596_ar)
end
# source arith.ml:657:1198791
const t44597_g = let
    t44598_ar = t17435_g(PCons(t43984_g, NIL))
    t44599_ar = t11320_g(PCons(t43984_g, PCons(t11487_g, NIL)))
    t44600_ar = t5809_g("\\n. !m. m < n ==> P m")
    t44601_ar = (((t6794_g))(t44600_ar))(t43186_g)
    t44602_ar = ((t9046_g))(t44601_ar)
    t44603_ar = (((t8548_g))(t9225_g))(t44602_ar)
    t44604_ar = (((t8548_g))(t44603_ar))(t44599_ar)
    t44605_tp = (((t8548_g))(t44604_ar))(t44598_ar)
    t44606_tp = t5809_g("!P. (!n. (!m. m < n ==> P m) ==> P n) ==> !n. P n")
    t44607_ar = (t44606_tp, t44605_tp)
    t9927_g(t44607_ar)
end
# source arith.ml:662:1198987
const t44608_g = let
    t44609_ar = ((t17434_g))(NIL)
    t44610_ar = t9360_g(t44597_g)
    t44611_ar = t11320_g(PCons(t13812_g, NIL))
    t44612_ar = ((t8871_g))(t13786_g)
    t44613_c = t17435_g(NIL)
    t44614_c = PCons(t44613_c, NIL)
    t44615_ar = PCons(t8567_g, t44614_c)
    t44616_ar = (((t8548_g))(t9225_g))(t9062_g)
    t44617_ar = (((t8549_g))(t44616_ar))(t44615_ar)
    t44618_ar = (((t8548_g))(t44617_ar))(t44612_ar)
    t44619_ar = (((t8548_g))(t44618_ar))(t44611_ar)
    t44620_ar = (((t8548_g))(t44619_ar))(t9020_g)
    t44621_ar = (((t8548_g))(t44620_ar))(t44610_ar)
    t44622_tp = (((t8548_g))(t44621_ar))(t44609_ar)
    t44623_tp = t5809_g("!P. (?n. P n) <=> (?n. P(n) /\\ !m. m < n ==> ~P(m))")
    t44624_ar = (t44623_tp, t44622_tp)
    t9927_g(t44624_ar)
end
# source arith.ml:668:1199246
const t44625_g = let
    t44626_ar = ((t11330_g))(NIL)
    t44627_ar = t5809_g("m:num")
    t44628_ar = ((t9224_g))(t44627_ar)
    t44629_ar = ((t8574_g))(t9550_g)
    t44630_ar = (((t8548_g))(t44629_ar))(t44628_ar)
    t44631_c = (((t8548_g))(t44630_ar))(t44626_ar)
    t44632_c = PCons(t44631_c, NIL)
    t44633_ar = ((t11330_g))(NIL)
    t44634_ar = t5809_g("p = SUC m")
    t44635_ar = t13728_g(t44634_ar)
    t44636_ar = t11320_g(PCons(t43982_g, NIL))
    t44637_ar = t5809_g("p:num")
    t44638_ar = ((t6794_g))(t44637_ar)
    t44639_ar = (((t301_g))(t9046_g))(t44638_ar)
    t44640_ar = ((t8739_g))(t44639_ar)
    t44641_ar = t5809_g("p:num")
    t44642_ar = ((t9222_g))(t44641_ar)
    t44643_ar = t11320_g(NIL)
    t44644_ar = ((t8871_g))(t13786_g)
    t44645_ar = t11320_g(PCons(t43984_g, NIL))
    t44646_ar = t5809_g("m:num")
    t44647_ar = ((t6794_g))(t44646_ar)
    t44648_ar = (((t301_g))(t9046_g))(t44647_ar)
    t44649_ar = (((t9434_g))(t8694_g))(t44648_ar)
    t44650_ar = t9477_g(t44649_ar)
    t44651_ar = (((t8548_g))(t44650_ar))(t44645_ar)
    t44652_ar = (((t8548_g))(t44651_ar))(t44644_ar)
    t44653_ar = (((t8548_g))(t44652_ar))(t9020_g)
    t44654_ar = (((t8548_g))(t44653_ar))(t44643_ar)
    t44655_ar = (((t8548_g))(t44654_ar))(t44642_ar)
    t44656_ar = (((t8548_g))(t44655_ar))(t44640_ar)
    t44657_ar = (((t8548_g))(t44656_ar))(t44636_ar)
    t44658_ar = (((t8548_g))(t44657_ar))(t44635_ar)
    t44659_c = (((t8548_g))(t44658_ar))(t44633_ar)
    t44660_c = PCons(t44659_c, NIL)
    t44661_ar = ((t8710_g))(t8859_g)
    t44662_ar = ((t9507_g))(t8984_g)
    t44663_ar = t9477_g(t44662_ar)
    t44664_ar = t11320_g(PCons(t43982_g, PCons(t43984_g, NIL)))
    t44665_ar = (((t8548_g))(t44664_ar))(t44663_ar)
    t44666_c = (((t8548_g))(t44665_ar))(t44661_ar)
    t44667_ar = PCons(t44666_c, t44660_c)
    t44668_tp = t5809_g("m:num")
    t44669_tp = t5809_g("m:num")
    t44670_ar = (t44669_tp, t44668_tp)
    t44671_ar = ((t9106_g))(t44670_ar)
    t44672_ar = t5809_g("(a /\\ b ==> c /\\ a) <=> (a /\\ b ==> c)")
    t44673_c = ((t14044_g))(t44672_ar)
    t44674_ar = PCons(t44673_c, NIL)
    t44675_ar = t11320_g(t44674_ar)
    t44680_ar = t9477_g((t44676_a) -> begin
    @nospecialize t44676_a
        t44677_ar = ((t9046_g))(t44676_a)
        t44678_ar = t5809_g("m:num")
        t44679_ar = ((t9224_g))(t44678_ar)
    return (((t8548_g))(t44679_ar))(t44677_ar)
end)
    t44681_ar = t11276_g(PCons(t44608_g, NIL))
    t44682_ar = t5809_g("m:num")
    t44683_ar = (((t9480_g))(t44682_ar))(t9046_g)
    t44684_ar = (((t301_g))(t44683_ar))(t44681_ar)
    t44685_ar = t9477_g(t44684_ar)
    t44686_ar = t5809_g("a:num")
    t44687_ar = ((t9223_g))(t44686_ar)
    t44688_ar = (((t9434_g))(t44687_ar))(t9046_g)
    t44689_ar = t9477_g(t44688_ar)
    t44690_ar = (((t8548_g))(t44689_ar))(t44685_ar)
    t44691_ar = (((t8548_g))(t44690_ar))(t44680_ar)
    t44692_ar = (((t8548_g))(t44691_ar))(t44675_ar)
    t44693_ar = (((t8548_g))(t44692_ar))(t44671_ar)
    t44694_ar = (((t8548_g))(t44693_ar))(t43188_g)
    t44695_c = (((t8549_g))(t44694_ar))(t44667_ar)
    t44696_ar = PCons(t44695_c, t44632_c)
    t44697_ar = (((t8548_g))(t9225_g))(t9062_g)
    t44698_tp = (((t8549_g))(t44697_ar))(t44696_ar)
    t44699_tp = t5809_g("!P. (?x. P x) /\\ (?M. !x. P x ==> x <= M) <=>\n       ?m. P m /\\ (!x. P x ==> x <= m)")
    t44700_ar = (t44699_tp, t44698_tp)
    t9927_g(t44700_ar)
end
# source arith.ml:690:1200449
const t44701_g = let
    t44702_ar = ((t11397_g))(PCons(t43735_g, NIL))
    t44703_ar = ((t8574_g))(t9020_g)
    t44704_ar = t5809_g("(!m n:num. m <= n ==> R m n) <=> (!m d. R m (m + d))")
    t44705_c = t17440_g(PCons(t44253_g, NIL), t44704_ar)
    t44706_c = PCons(t44705_c, NIL)
    t44707_ar = PCons(t11517_g, t44706_c)
    t44708_ar = t11320_g(t44707_ar)
    t44709_ar = (((t8548_g))(t9225_g))(t44708_ar)
    t44710_ar = (((t8548_g))(t44709_ar))(t44703_ar)
    t44711_ar = (((t8548_g))(t44710_ar))(t9225_g)
    t44712_ar = (((t8548_g))(t44711_ar))(t43188_g)
    t44713_tp = (((t8548_g))(t44712_ar))(t44702_ar)
    t44714_tp = t5809_g("!P. (!m:num. P m m) /\\\n       (!m n. m <= n /\\ P m n ==> P m (SUC n))\n       ==> (!m n. m <= n ==> P m n)")
    t44715_ar = (t44714_tp, t44713_tp)
    t9927_g(t44715_ar)
end
# source arith.ml:699:1200787
const t44716_g = let
    t44717_ar = ((t17434_g))(PCons(t44143_g, PCons(t43984_g, PCons(t44225_g, NIL))))
    t44718_ar = t5809_g("~(~p /\\ q) <=> q ==> p")
    t44719_c = ((t14044_g))(t44718_ar)
    t44720_c = PCons(t44719_c, PCons(t44179_g, NIL))
    t44721_ar = PCons(t13812_g, t44720_c)
    t44722_ar = t11320_g(t44721_ar)
    t44723_ar = t5809_g("~p ==> q <=> ~q ==> p")
    t44724_c = ((t14044_g))(t44723_ar)
    t44725_ar = PCons(t44724_c, NIL)
    t44726_ar = t11326_g(t44725_ar)
    t44727_ar = t5809_g("q /\\ ~r ==> (p /\\ q <=> r) ==> ~p")
    t44728_ar = ((t14044_g))(t44727_ar)
    t44729_ar = t9360_g(t44728_ar)
    t44730_ar = (((t301_g))(t5817_g))(t5817_g)
    t44731_ar = (((t8158_g))(t44730_ar))(t44625_g)
    t44732_ar = (((t301_g))(t9046_g))(t44731_ar)
    t44733_ar = (((t301_g))(t44732_ar))(rand)
    t44734_ar = (((t301_g))(t44733_ar))(ml_snd)
    t44735_ar = ((t296_g))(t44734_ar)
    t44736_ar = t5809_g("(!x. P x) <=> ~(?x. ~P x)")
    t44737_c = t17440_g(NIL, t44736_ar)
    t44738_ar = PCons(t44737_c, NIL)
    t44739_ar = t11326_g(t44738_ar)
    t44740_ar = ((t8574_g))(t9225_g)
    t44741_c = ((t6377_g))(t43813_g)
    t44742_ar = PCons(t44741_c, NIL)
    t44743_ar = t11320_g(t44742_ar)
    t44744_ar = (((t8548_g))(t44743_ar))(t44740_ar)
    t44745_ar = (((t8548_g))(t44744_ar))(t9550_g)
    t44746_ar = (((t8548_g))(t44745_ar))(t44739_ar)
    t44747_ar = (((t8548_g))(t44746_ar))(t44735_ar)
    t44748_ar = (((t8548_g))(t44747_ar))(t44729_ar)
    t44749_ar = (((t8548_g))(t44748_ar))(t44726_ar)
    t44750_ar = (((t8548_g))(t44749_ar))(t44722_ar)
    t44751_tp = (((t8548_g))(t44750_ar))(t44717_ar)
    t44752_tp = t5809_g("!(P:num->bool) m.\n        (!n. m <= n ==> P n) /\\\n        (!n. n < m /\\ P(n + 1) ==> P n)\n        ==> !n. P n")
    t44753_ar = (t44752_tp, t44751_tp)
    t9927_g(t44753_ar)
end
# source arith.ml:716:1201603
const t44754_g = let
    t44755_ar = t5809_g("(EVEN 0 <=> T) /\\\n   (!n. EVEN (SUC n) <=> ~(EVEN n))")
    (((t43648_g))(t43194_g))(t44755_ar)
end
# source arith.ml:720:1201714
const t44756_g = let
    t44757_ar = t5809_g("(ODD 0 <=> F) /\\\n   (!n. ODD (SUC n) <=> ~(ODD n))")
    (((t43648_g))(t43194_g))(t44757_ar)
end
# source arith.ml:724:1201821
const t44758_g = let
    t44759_ar = ((t11330_g))(PCons(t44754_g, PCons(t44756_g, NIL)))
    t44760_tp = (((t8548_g))(t43188_g))(t44759_ar)
    t44761_tp = t5809_g("!n. ~(EVEN n) <=> ODD n")
    t44762_ar = (t44761_tp, t44760_tp)
    t9927_g(t44762_ar)
end
# source arith.ml:728:1201920
const t44763_g = let
    t44764_ar = ((t11330_g))(PCons(t44754_g, PCons(t44756_g, NIL)))
    t44765_tp = (((t8548_g))(t43188_g))(t44764_ar)
    t44766_tp = t5809_g("!n. ~(ODD n) <=> EVEN n")
    t44767_ar = (t44766_tp, t44765_tp)
    t9927_g(t44767_ar)
end
# source arith.ml:732:1202018
const t44768_g = let
    t44769_ar = ((t11330_g))(NIL)
    t44770_ar = t11326_g(PCons(t11511_g, NIL))
    t44771_ar = t11320_g(PCons(t44754_g, PCons(t44756_g, PCons(t44758_g, PCons(t44763_g, NIL)))))
    t44772_ar = (((t8548_g))(t43188_g))(t44771_ar)
    t44773_ar = (((t8548_g))(t44772_ar))(t44770_ar)
    t44774_tp = (((t8548_g))(t44773_ar))(t44769_ar)
    t44775_tp = t5809_g("!n. EVEN n \\/ ODD n")
    t44776_ar = (t44775_tp, t44774_tp)
    t9927_g(t44776_ar)
end
# source arith.ml:737:1202188
const t44777_g = let
    t44778_ar = t5809_g("~(p /\\ ~p)")
    t44779_c = t10223_g(t44778_ar)
    t44780_c = PCons(t44779_c, NIL)
    t44781_c = ((t6377_g))(t44758_g)
    t44782_ar = PCons(t44781_c, t44780_c)
    t44783_tp = t11320_g(t44782_ar)
    t44784_tp = t5809_g("!n. ~(EVEN n /\\ ODD n)")
    t44785_ar = (t44784_tp, t44783_tp)
    t9927_g(t44785_ar)
end
# source arith.ml:741:1202294
const t44786_g = let
    t44787_ar = ((t11330_g))(NIL)
    t44788_c = ((t6377_g))(t44758_g)
    t44789_ar = PCons(t44788_c, NIL)
    t44790_ar = t11320_g(t44789_ar)
    t44791_ar = t5809_g("p:num")
    t44792_ar = (((t6794_g))(t44791_ar))(t44768_g)
    t44793_ar = (((t9476_g))(t9046_g))(t44792_ar)
    t44794_ar = t5809_g("n:num")
    t44795_ar = (((t6794_g))(t44794_ar))(t44768_g)
    t44796_ar = (((t9476_g))(t9046_g))(t44795_ar)
    t44797_ar = t5809_g("p:num")
    t44798_ar = ((t9222_g))(t44797_ar)
    t44799_ar = ((t11330_g))(PCons(t44754_g, PCons(t43735_g, NIL)))
    t44800_ar = (((t8548_g))(t43188_g))(t44799_ar)
    t44801_ar = (((t8548_g))(t44800_ar))(t44798_ar)
    t44802_ar = (((t8548_g))(t44801_ar))(t44796_ar)
    t44803_ar = (((t8548_g))(t44802_ar))(t44793_ar)
    t44804_ar = (((t8548_g))(t44803_ar))(t44790_ar)
    t44805_ar = (((t8548_g))(t44804_ar))(t9020_g)
    t44806_tp = (((t8548_g))(t44805_ar))(t44787_ar)
    t44807_tp = t5809_g("!m n. EVEN(m + n) <=> (EVEN m <=> EVEN n)")
    t44808_ar = (t44807_tp, t44806_tp)
    t9927_g(t44808_ar)
end
# source arith.ml:750:1202632
const t44809_g = let
    t44810_ar = ((t11330_g))(NIL)
    t44811_c = ((t6377_g))(t44758_g)
    t44812_ar = PCons(t44811_c, NIL)
    t44813_ar = t11320_g(t44812_ar)
    t44814_ar = t5809_g("p:num")
    t44815_ar = (((t6794_g))(t44814_ar))(t44768_g)
    t44816_ar = (((t9476_g))(t9046_g))(t44815_ar)
    t44817_ar = t5809_g("n:num")
    t44818_ar = (((t6794_g))(t44817_ar))(t44768_g)
    t44819_ar = (((t9476_g))(t9046_g))(t44818_ar)
    t44820_ar = t5809_g("p:num")
    t44821_ar = ((t9222_g))(t44820_ar)
    t44822_ar = ((t11330_g))(PCons(t43829_g, PCons(t44786_g, PCons(t44754_g, NIL))))
    t44823_ar = (((t8548_g))(t43188_g))(t44822_ar)
    t44824_ar = (((t8548_g))(t44823_ar))(t44821_ar)
    t44825_ar = (((t8548_g))(t44824_ar))(t44819_ar)
    t44826_ar = (((t8548_g))(t44825_ar))(t44816_ar)
    t44827_ar = (((t8548_g))(t44826_ar))(t44813_ar)
    t44828_ar = (((t8548_g))(t44827_ar))(t9020_g)
    t44829_tp = (((t8548_g))(t44828_ar))(t44810_ar)
    t44830_tp = t5809_g("!m n. EVEN(m * n) <=> EVEN(m) \\/ EVEN(n)")
    t44831_ar = (t44830_tp, t44829_tp)
    t9927_g(t44831_ar)
end
# source arith.ml:759:1202981
const t44832_g = let
    t44833_ar = ((t8871_g))(t10223_g)
    t44834_ar = ((t11330_g))(PCons(t44754_g, PCons(t43914_g, PCons(t43798_g, PCons(t44809_g, PCons(t43185_g, NIL))))))
    t44835_ar = (((t8548_g))(t9225_g))(t43188_g)
    t44836_ar = (((t8548_g))(t44835_ar))(t44834_ar)
    t44837_tp = (((t8548_g))(t44836_ar))(t44833_ar)
    t44838_tp = t5809_g("!m n. EVEN(m EXP n) <=> EVEN(m) /\\ ~(n = 0)")
    t44839_ar = (t44838_tp, t44837_tp)
    t9927_g(t44839_ar)
end
# source arith.ml:765:1203162
const t44840_g = let
    t44841_ar = ((t8871_g))(t10223_g)
    t44842_c = ((t6377_g))(t44758_g)
    t44843_ar = PCons(t44842_c, PCons(t44786_g, NIL))
    t44844_ar = t11320_g(t44843_ar)
    t44845_ar = ((t8574_g))(t9225_g)
    t44846_ar = (((t8548_g))(t44845_ar))(t44844_ar)
    t44847_tp = (((t8548_g))(t44846_ar))(t44841_ar)
    t44848_tp = t5809_g("!m n. ODD(m + n) <=> ~(ODD m <=> ODD n)")
    t44849_ar = (t44848_tp, t44847_tp)
    t9927_g(t44849_ar)
end
# source arith.ml:770:1203312
const t44850_g = let
    t44851_ar = ((t8871_g))(t10223_g)
    t44852_c = ((t6377_g))(t44758_g)
    t44853_ar = PCons(t44852_c, PCons(t44809_g, NIL))
    t44854_ar = t11320_g(t44853_ar)
    t44855_ar = ((t8574_g))(t9225_g)
    t44856_ar = (((t8548_g))(t44855_ar))(t44854_ar)
    t44857_tp = (((t8548_g))(t44856_ar))(t44851_ar)
    t44858_tp = t5809_g("!m n. ODD(m * n) <=> ODD(m) /\\ ODD(n)")
    t44859_ar = (t44858_tp, t44857_tp)
    t9927_g(t44859_ar)
end
# source arith.ml:775:1203462
const t44860_g = let
    t44861_ar = ((t8871_g))(t10223_g)
    t44862_ar = ((t11330_g))(PCons(t44756_g, PCons(t43914_g, PCons(t43798_g, PCons(t44850_g, PCons(t43185_g, NIL))))))
    t44863_ar = (((t8548_g))(t9225_g))(t43188_g)
    t44864_ar = (((t8548_g))(t44863_ar))(t44862_ar)
    t44865_tp = (((t8548_g))(t44864_ar))(t44861_ar)
    t44866_tp = t5809_g("!m n. ODD(m EXP n) <=> ODD(m) \\/ (n = 0)")
    t44867_ar = (t44866_tp, t44865_tp)
    t9927_g(t44867_ar)
end
# source arith.ml:781:1203637
const t44868_g = let
    t44869_ar = t11320_g(PCons(t44754_g, PCons(t44786_g, NIL)))
    t44870_ar = t11317_g(PCons(t43790_g, PCons(t43794_g, NIL)))
    t44871_ar = t11320_g(PCons(t44809_g, NIL))
    t44872_ar = (((t8548_g))(t9225_g))(t44871_ar)
    t44873_ar = (((t8548_g))(t44872_ar))(t9281_g)
    t44874_ar = (((t8548_g))(t44873_ar))(t44870_ar)
    t44875_tp = (((t8548_g))(t44874_ar))(t44869_ar)
    t44876_tp = t5809_g("!n. EVEN(2 * n)")
    t44877_ar = (t44876_tp, t44875_tp)
    t9927_g(t44877_ar)
end
# source arith.ml:786:1203816
const t44878_g = let
    t44879_ar = t11320_g(PCons(t44763_g, PCons(t44868_g, NIL)))
    t44880_ar = t11320_g(PCons(t44756_g, NIL))
    t44881_tp = (((t8548_g))(t44880_ar))(t44879_ar)
    t44882_tp = t5809_g("!n. ODD(SUC(2 * n))")
    t44883_ar = (t44882_tp, t44881_tp)
    t9927_g(t44883_ar)
end
# source arith.ml:790:1203926
const t44884_g = let
    t44885_ar = ((t11330_g))(NIL)
    t44886_ar = t5809_g("m:num")
    t44887_ar = ((t9224_g))(t44886_ar)
    t44888_c = (((t8548_g))(t44887_ar))(t44885_ar)
    t44889_c = PCons(t44888_c, NIL)
    t44890_ar = t11320_g(PCons(t43735_g, NIL))
    t44891_ar = t11320_g(PCons(t43893_g, NIL))
    t44892_ar = ((t11330_g))(NIL)
    t44893_ar = t5809_g("SUC m")
    t44894_ar = ((t9224_g))(t44893_ar)
    t44895_ar = (((t8548_g))(t44894_ar))(t44892_ar)
    t44896_ar = (((t8548_g))(t44895_ar))(t44891_ar)
    t44897_c = (((t8548_g))(t44896_ar))(t44890_ar)
    t44898_ar = PCons(t44897_c, t44889_c)
    t44899_ar = t5809_g("m:num")
    t44900_ar = ((t9223_g))(t44899_ar)
    t44901_ar = ((t9497_g))(t44900_ar)
    t44902_ar = t9477_g(t44901_ar)
    t44903_ar = ((t8710_g))(t9517_g)
    t44904_ar = (((t8548_g))(t44903_ar))(t9267_g)
    t44905_ar = (((t8548_g))(t44904_ar))(t44902_ar)
    t44906_c = (((t8549_g))(t44905_ar))(t44898_ar)
    t44907_c = PCons(t44906_c, NIL)
    t44908_ar = t11320_g(PCons(t43829_g, NIL))
    t44909_ar = t5809_g("0")
    t44910_ar = ((t9224_g))(t44909_ar)
    t44911_c = (((t8548_g))(t44910_ar))(t44908_ar)
    t44912_ar = PCons(t44911_c, t44907_c)
    t44913_ar = t11320_g(PCons(t44754_g, NIL))
    t44914_ar = (((t8548_g))(t43188_g))(t44913_ar)
    t44915_tp = (((t8549_g))(t44914_ar))(t44912_ar)
    t44916_tp = t5809_g("!n. (EVEN n ==> ?m. n = 2 * m) /\\\n       (~EVEN n ==> ?m. n = SUC(2 * m))")
    t44917_ar = (t44916_tp, t44915_tp)
    t9927_g(t44917_ar)
end
# source arith.ml:801:1204400
const t44918_g = let
    t44919_ar = t11320_g(PCons(t44868_g, NIL))
    t44920_ar = ((t9489_g))(t8981_g)
    t44921_ar = ((t8710_g))(t44920_ar)
    t44922_c = (((t8548_g))(t44921_ar))(t44919_ar)
    t44923_c = PCons(t44922_c, NIL)
    t44924_ar = ((t11330_g))(NIL)
    t44925_ar = ((t6839_g))(t44884_g)
    t44926_ar = ((t6550_g))(t44925_ar)
    t44927_ar = t9360_g(t44926_ar)
    t44928_c = (((t8548_g))(t44927_ar))(t44924_ar)
    t44929_ar = PCons(t44928_c, t44923_c)
    t44930_ar = (((t8548_g))(t9225_g))(t9062_g)
    t44931_ar = (((t8548_g))(t44930_ar))(t9020_g)
    t44932_tp = (((t8549_g))(t44931_ar))(t44929_ar)
    t44933_tp = t5809_g("!n. EVEN n <=> ?m. n = 2 * m")
    t44934_ar = (t44933_tp, t44932_tp)
    t9927_g(t44934_ar)
end
# source arith.ml:807:1204654
const t44935_g = let
    t44936_ar = t11320_g(PCons(t44878_g, NIL))
    t44937_ar = ((t9489_g))(t8981_g)
    t44938_ar = ((t8710_g))(t44937_ar)
    t44939_c = (((t8548_g))(t44938_ar))(t44936_ar)
    t44940_c = PCons(t44939_c, NIL)
    t44941_ar = ((t11330_g))(PCons(t44758_g, NIL))
    t44942_ar = ((t6839_g))(t44884_g)
    t44943_ar = ((t6576_g))(t44942_ar)
    t44944_ar = t9360_g(t44943_ar)
    t44945_c = (((t8548_g))(t44944_ar))(t44941_ar)
    t44946_ar = PCons(t44945_c, t44940_c)
    t44947_ar = (((t8548_g))(t9225_g))(t9062_g)
    t44948_ar = (((t8548_g))(t44947_ar))(t9020_g)
    t44949_tp = (((t8549_g))(t44948_ar))(t44946_ar)
    t44950_tp = t5809_g("!n. ODD n <=> ?m. n = SUC(2 * m)")
    t44951_ar = (t44950_tp, t44949_tp)
    t9927_g(t44951_ar)
end
# source arith.ml:814:1204922
const t44952_g = let
    t44953_ar = ((t11330_g))(PCons(t43914_g, PCons(t43854_g, NIL)))
    t44954_ar = t5809_g("SUC k")
    t44955_ar = ((t9224_g))(t44954_ar)
    t44956_ar = t5809_g("k:num")
    t44957_ar = (((t9480_g))(t44956_ar))(t9517_g)
    t44958_ar = t9477_g(t44957_ar)
    t44959_ar = t5809_g("p:num")
    t44960_ar = ((t9222_g))(t44959_ar)
    t44961_ar = t9360_g(t11751_g)
    t44962_ar = t11326_g(PCons(t11666_g, NIL))
    t44963_c = ((t6377_g))(t43805_g)
    t44964_ar = PCons(t44963_c, NIL)
    t44965_ar = t11320_g(t44964_ar)
    t44966_ar = t11320_g(PCons(t43805_g, PCons(t43185_g, NIL)))
    t44967_ar = ((t11330_g))(PCons(t44541_g, PCons(t43805_g, PCons(t43984_g, NIL))))
    t44968_ar = ((t6609_g))(t43829_g)
    t44969_ar = t366_g(2, t44968_ar)
    t44970_c = ((t6377_g))(t44969_ar)
    t44971_ar = PCons(t44970_c, NIL)
    t44972_ar = t11311_g(t5990_g, t44971_ar)
    t44973_c = (((t8548_g))(t44972_ar))(t44967_ar)
    t44974_ar = PCons(t44973_c, PCons(t8567_g, NIL))
    t44975_ar = t17435_g(PCons(t44756_g, NIL))
    t44976_ar = t11320_g(PCons(t43916_g, PCons(t43863_g, PCons(t43805_g, PCons(t43185_g, NIL)))))
    t44977_ar = ((t6261_g))(t6323_g)
    t44978_ar = ((t8871_g))(t44977_ar)
    t44979_ar = t11320_g(PCons(t43829_g, PCons(t43984_g, NIL)))
    t44980_ar = (((t8548_g))(t44979_ar))(t44978_ar)
    t44981_ar = (((t8548_g))(t44980_ar))(t44976_ar)
    t44982_c = (((t8548_g))(t44981_ar))(t44975_ar)
    t44983_ar = PCons(t44982_c, PCons(t8567_g, NIL))
    t44984_ar = ((t11330_g))(PCons(t43863_g, NIL))
    t44985_ar = t5809_g("m = 0")
    t44986_ar = t13728_g(t44985_ar)
    t44987_ar = t5809_g("m:num")
    t44988_ar = ((t6794_g))(t44987_ar)
    t44989_ar = (((t301_g))(t9046_g))(t44988_ar)
    t44990_ar = t9571_g(t44989_ar)
    t44991_ar = t5809_g("m:num")
    t44992_ar = (((t9480_g))(t44991_ar))(t8984_g)
    t44993_ar = t9477_g(t44992_ar)
    t44994_ar = t11261_g(t282_g, PCons(t44918_g, NIL))
    t44995_ar = (((t301_g))(t9046_g))(t44994_ar)
    t44996_ar = t9571_g(t44995_ar)
    t44997_c = ((t17434_g))(PCons(t44756_g, PCons(t43914_g, PCons(t43829_g, NIL))))
    t44998_c = PCons(t44997_c, NIL)
    t44999_ar = PCons(t8567_g, t44998_c)
    t45000_ar = t5809_g("n:num")
    t45001_ar = (((t6794_g))(t45000_ar))(t44768_g)
    t45002_ar = t9309_g(t45001_ar)
    t45003_ar = t5809_g("n:num")
    t45004_ar = ((t9222_g))(t45003_ar)
    t45005_ar = t9360_g(t44597_g)
    t45006_ar = (((t8548_g))(t45005_ar))(t45004_ar)
    t45007_ar = (((t8548_g))(t45006_ar))(t9020_g)
    t45008_ar = (((t8548_g))(t45007_ar))(t45002_ar)
    t45009_ar = (((t8549_g))(t45008_ar))(t44999_ar)
    t45010_ar = (((t8548_g))(t45009_ar))(t44996_ar)
    t45011_ar = (((t8548_g))(t45010_ar))(t44993_ar)
    t45012_ar = (((t8548_g))(t45011_ar))(t44990_ar)
    t45013_ar = (((t8548_g))(t45012_ar))(t44986_ar)
    t45014_ar = (((t8548_g))(t45013_ar))(t44984_ar)
    t45015_ar = (((t8549_g))(t45014_ar))(t44983_ar)
    t45016_ar = (((t8548_g))(t45015_ar))(t9693_g)
    t45017_ar = (((t8549_g))(t45016_ar))(t44974_ar)
    t45018_ar = (((t8548_g))(t45017_ar))(t44966_ar)
    t45019_ar = (((t8548_g))(t45018_ar))(t44965_ar)
    t45020_ar = (((t8548_g))(t45019_ar))(t44962_ar)
    t45021_ar = (((t8548_g))(t45020_ar))(t44961_ar)
    t45022_ar = (((t8548_g))(t45021_ar))(t44960_ar)
    t45023_ar = (((t8548_g))(t45022_ar))(t44958_ar)
    t45024_ar = (((t8548_g))(t45023_ar))(t44955_ar)
    t45025_tp = (((t8548_g))(t45024_ar))(t44953_ar)
    t45026_tp = t5809_g("!n. (?k m. ODD m /\\ (n = 2 EXP k * m)) <=> ~(n = 0)")
    t45027_ar = (t45026_tp, t45025_tp)
    t9927_g(t45027_ar)
end
# source arith.ml:841:1206256
const t45028_g = let
    t45029_ar = t5809_g("(!m. m - 0 = m) /\\\n  (!m n. m - (SUC n) = PRE(m - n))")
    (((t43648_g))(t43194_g))(t45029_ar)
end
# source arith.ml:845:1206365
const t45030_g = let
    t45031_ar = ((t11330_g))(PCons(t45028_g, PCons(t43721_g, NIL)))
    t45032_ar = t11320_g(PCons(t45028_g, NIL))
    t45033_ar = (((t8548_g))(t45032_ar))(t43188_g)
    t45034_tp = (((t8548_g))(t45033_ar))(t45031_ar)
    t45035_tp = t5809_g("!m. (0 - m = 0) /\\ (m - 0 = m)")
    t45036_ar = (t45035_tp, t45034_tp)
    t9927_g(t45036_ar)
end
# source arith.ml:849:1206489
const t45037_g = let
    t45038_ar = ((t11330_g))(PCons(t45028_g, PCons(t43721_g, NIL)))
    t45039_ar = (((t8548_g))(t9225_g))(t43188_g)
    t45040_tp = (((t8548_g))(t45039_ar))(t45038_ar)
    t45041_tp = t5809_g("!m n. PRE(SUC m - n) = m - n")
    t45042_ar = (t45041_tp, t45040_tp)
    t9927_g(t45042_ar)
end
# source arith.ml:853:1206607
const t45043_g = let
    t45044_ar = ((t11330_g))(PCons(t45028_g, PCons(t43721_g, PCons(t45037_g, NIL))))
    t45045_ar = ((t8574_g))(t43188_g)
    t45046_tp = (((t8548_g))(t45045_ar))(t45044_ar)
    t45047_tp = t5809_g("!m n. SUC m - SUC n = m - n")
    t45048_ar = (t45047_tp, t45046_tp)
    t9927_g(t45048_ar)
end
# source arith.ml:857:1206727
const t45049_g = let
    t45050_ar = ((t11330_g))(PCons(t45043_g, PCons(t45030_g, NIL)))
    t45051_tp = (((t8548_g))(t43188_g))(t45050_ar)
    t45052_tp = t5809_g("!n. n - n = 0")
    t45053_ar = (t45052_tp, t45051_tp)
    t9927_g(t45053_ar)
end
# source arith.ml:861:1206821
const t45054_g = let
    t45055_ar = ((t11330_g))(PCons(t43735_g, PCons(t45043_g, PCons(t45030_g, NIL))))
    t45056_ar = (((t8548_g))(t9225_g))(t43188_g)
    t45057_tp = (((t8548_g))(t45056_ar))(t45055_ar)
    t45058_tp = t5809_g("!m n. (m + n) - n = m")
    t45059_ar = (t45058_tp, t45057_tp)
    t9927_g(t45059_ar)
end
# source arith.ml:865:1206948
const t45060_g = let
    t45061_ar = ((t9342_g))(t45054_g)
    t45062_ar = t11326_g(PCons(t43739_g, NIL))
    t45063_tp = (((t8548_g))(t45062_ar))(t45061_ar)
    t45064_tp = t5809_g("!m n. (m + n) - m = n")
    t45065_ar = (t45064_tp, t45063_tp)
    t9927_g(t45065_ar)
end
# source arith.ml:869:1207058
const t45066_g = let
    t45067_ar = t11320_g(PCons(t43982_g, PCons(t44018_g, NIL)))
    t45068_ar = ((t11330_g))(PCons(t45043_g, PCons(t44010_g, PCons(t45030_g, NIL))))
    t45069_ar = ((t8574_g))(t43188_g)
    t45070_ar = (((t8548_g))(t45069_ar))(t45068_ar)
    t45071_tp = (((t8548_g))(t45070_ar))(t45067_ar)
    t45072_tp = t5809_g("!m n. (m - n = 0) <=> m <= n")
    t45073_ar = (t45072_tp, t45071_tp)
    t9927_g(t45073_ar)
end
# source arith.ml:874:1207211
const t45074_g = let
    t45075_tp = t11320_g(PCons(t45066_g, PCons(t44351_g, NIL)))
    t45076_tp = t5809_g("!m n. m - (m + n) = 0")
    t45077_ar = (t45076_tp, t45075_tp)
    t9927_g(t45077_ar)
end
# source arith.ml:878:1207296
const t45078_g = let
    t45079_ar = ((t9342_g))(t45074_g)
    t45080_ar = t11326_g(PCons(t43739_g, NIL))
    t45081_tp = (((t8548_g))(t45080_ar))(t45079_ar)
    t45082_tp = t5809_g("!m n. n - (m + n) = 0")
    t45083_ar = (t45082_tp, t45081_tp)
    t9927_g(t45083_ar)
end
# source arith.ml:882:1207408
const t45084_g = let
    t45085_tp = ((t40967_g))(PCons(t45054_g, PCons(t43739_g, PCons(t44253_g, NIL))))
    t45086_tp = t5809_g("!m n. n <= m ==> ((m - n) + n = m)")
    t45087_ar = (t45086_tp, t45085_tp)
    t9927_g(t45087_ar)
end
# source arith.ml:886:1207511
const t45088_g = let
    t45089_ar = ((t11330_g))(PCons(t43735_g, PCons(t45030_g, PCons(t45043_g, NIL))))
    t45090_tp = (((t8548_g))(t43188_g))(t45089_ar)
    t45091_tp = t5809_g("!m n p. (m + n) - (m + p) = n - p")
    t45092_ar = (t45091_tp, t45090_tp)
    t9927_g(t45092_ar)
end
# source arith.ml:890:1207645
const t45093_g = let
    t45094_ar = ((t9342_g))(t45088_g)
    t45095_ar = t11326_g(PCons(t43739_g, NIL))
    t45096_tp = (((t8548_g))(t45095_ar))(t45094_ar)
    t45097_tp = t5809_g("!m n p. (m + p) - (n + p) = m - n")
    t45098_ar = (t45097_tp, t45096_tp)
    t9927_g(t45098_ar)
end
# source arith.ml:894:1207782
const t45099_g = let
    t45100_c = (((t11276_g))(PCons(t43739_g, NIL)))(t45054_g)
    t45101_ar = PCons(t45100_c, NIL)
    t45102_ar = t11320_g(t45101_ar)
    t45103_ar = t11320_g(PCons(t43842_g, NIL))
    t45104_ar = t11270_g(PCons(t44253_g, NIL))
    t45105_ar = ((t9489_g))(t8981_g)
    t45106_ar = (((t301_g))(t45105_ar))(t45104_ar)
    t45107_ar = ((t8710_g))(t45106_ar)
    t45108_ar = (((t8548_g))(t45107_ar))(t45103_ar)
    t45109_c = (((t8548_g))(t45108_ar))(t45102_ar)
    t45110_c = PCons(t45109_c, NIL)
    t45111_ar = ((t11330_g))(PCons(t43829_g, PCons(t45066_g, PCons(t44495_g, NIL))))
    t45117_ar = ((t8739_g))((t45112_a) -> begin
    @nospecialize t45112_a
        t45113_c = ((t6377_g))(t45066_g)
        t45114_ar = PCons(t45113_c, NIL)
        t45115_c = (((t11270_g))(t45114_ar))(t45112_a)
        t45116_ar = PCons(t45115_c, NIL)
    return t11320_g(t45116_ar)
end)
    t45118_c = (((t8548_g))(t45117_ar))(t45111_ar)
    t45119_ar = PCons(t45118_c, t45110_c)
    t45120_c = t5809_g("p:num")
    t45121_c = PCons(t45120_c, NIL)
    t45122_c = t5809_g("n:num")
    t45123_ar = PCons(t45122_c, t45121_c)
    t45124_ar = t6823_g(t45123_ar, t44109_g)
    t45125_ar = t9309_g(t45124_ar)
    t45126_ar = ((t8871_g))(t6323_g)
    t45127_ar = ((t8574_g))(t9225_g)
    t45128_ar = (((t8548_g))(t45127_ar))(t45126_ar)
    t45129_ar = (((t8548_g))(t45128_ar))(t45125_ar)
    t45130_tp = (((t8549_g))(t45129_ar))(t45119_ar)
    t45131_tp = t5809_g("!m n p. m * (n - p) = m * n - m * p")
    t45132_ar = (t45131_tp, t45130_tp)
    t9927_g(t45132_ar)
end
# source arith.ml:904:1208258
const t45133_g = let
    t45134_ar = ((t9342_g))(t45099_g)
    t45135_ar = t11326_g(PCons(t43833_g, NIL))
    t45136_tp = (((t8548_g))(t45135_ar))(t45134_ar)
    t45137_tp = t5809_g("!m n p. (m - n) * p = m * p - n * p")
    t45138_ar = (t45137_tp, t45136_tp)
    t9927_g(t45138_ar)
end
# source arith.ml:908:1208401
const t45139_g = let
    t45140_tp = t11320_g(PCons(t43798_g, PCons(t45043_g, PCons(t45030_g, NIL))))
    t45141_tp = t5809_g("!n. SUC n - 1 = n")
    t45142_ar = (t45141_tp, t45140_tp)
    t9927_g(t45142_ar)
end
# source arith.ml:912:1208484
const t45143_g = let
    t45144_tp = ((t40967_g))(PCons(t44786_g, PCons(t44109_g, PCons(t45084_g, PCons(t45066_g, NIL)))))
    t45145_tp = t5809_g("!m n. EVEN(m - n) <=> m <= n \\/ (EVEN(m) <=> EVEN(n))")
    t45146_ar = (t45145_tp, t45144_tp)
    t9927_g(t45146_ar)
end
# source arith.ml:916:1208617
const t45147_g = let
    t45148_ar = ((t8871_g))(t14044_g)
    t45149_c = ((t6377_g))(t44758_g)
    t45150_ar = PCons(t45149_c, PCons(t45143_g, PCons(t13762_g, PCons(t44179_g, NIL))))
    t45151_ar = t11320_g(t45150_ar)
    t45152_tp = (((t8548_g))(t45151_ar))(t45148_ar)
    t45153_tp = t5809_g("!m n. ODD(m - n) <=> n < m /\\ ~(ODD m <=> ODD n)")
    t45154_ar = (t45153_tp, t45152_tp)
    t9927_g(t45154_ar)
end
# source arith.ml:925:1209019
const t45155_g = let
    t45156_ar = t5809_g("(FACT 0 = 1) /\\\n   (!n. FACT (SUC n) = (SUC n) * FACT(n))")
    (((t43648_g))(t43194_g))(t45156_ar)
end
# source arith.ml:929:1209134
const t45157_g = let
    t45158_ar = t11320_g(PCons(t43798_g, PCons(t44023_g, NIL)))
    t45159_ar = ((t11330_g))(PCons(t45155_g, PCons(t44454_g, NIL)))
    t45160_ar = (((t8548_g))(t43188_g))(t45159_ar)
    t45161_tp = (((t8548_g))(t45160_ar))(t45158_ar)
    t45162_tp = t5809_g("!n. 0 < FACT n")
    t45163_ar = (t45162_tp, t45161_tp)
    t9927_g(t45163_ar)
end
# source arith.ml:934:1209257
const t45164_g = let
    t45165_tp = t11320_g(PCons(t43798_g, PCons(t43994_g, PCons(t45157_g, NIL))))
    t45166_tp = t5809_g("!n. 1 <= FACT n")
    t45167_ar = (t45166_tp, t45165_tp)
    t9927_g(t45167_ar)
end
# source arith.ml:938:1209341
const t45168_g = let
    t45169_c = ((t6377_g))(t44239_g)
    t45170_ar = PCons(t45169_c, PCons(t45157_g, NIL))
    t45171_tp = t11320_g(t45170_ar)
    t45172_tp = t5809_g("!n. ~(FACT n = 0)")
    t45173_ar = (t45172_tp, t45171_tp)
    t9927_g(t45173_ar)
end
# source arith.ml:942:1209423
const t45174_g = let
    t45175_ar = t11320_g(PCons(t43798_g, PCons(t44010_g, PCons(t44018_g, NIL))))
    t45176_ar = t11320_g(PCons(t44515_g, NIL))
    t45177_ar = ((t6609_g))(t43829_g)
    t45178_ar = t366_g(2, t45177_ar)
    t45179_c = ((t6377_g))(t45178_ar)
    t45180_ar = PCons(t45179_c, NIL)
    t45181_ar = t11311_g(t5990_g, t45180_ar)
    t45182_ar = ((t11330_g))(NIL)
    t45183_ar = t5809_g("FACT(m + d)")
    t45184_ar = ((t9224_g))(t45183_ar)
    t45185_ar = t9360_g(t44077_g)
    t45186_ar = t11320_g(PCons(t45155_g, NIL))
    t45187_ar = t11320_g(PCons(t43735_g, PCons(t44027_g, NIL)))
    t45188_tp = t5809_g("d:num")
    t45189_tp = t5809_g("d:num")
    t45190_ar = (t45189_tp, t45188_tp)
    t45191_ar = ((t9106_g))(t45190_ar)
    t45192_ar = t11270_g(PCons(t44253_g, NIL))
    t45193_ar = t5809_g("d:num")
    t45194_ar = (((t9480_g))(t45193_ar))(t8981_g)
    t45195_ar = (((t301_g))(t45194_ar))(t45192_ar)
    t45196_ar = t9477_g(t45195_ar)
    t45197_ar = ((t8574_g))(t9225_g)
    t45198_ar = (((t8548_g))(t45197_ar))(t45196_ar)
    t45199_ar = (((t8548_g))(t45198_ar))(t45191_ar)
    t45200_ar = (((t8548_g))(t45199_ar))(t43188_g)
    t45201_ar = (((t8548_g))(t45200_ar))(t45187_ar)
    t45202_ar = (((t8548_g))(t45201_ar))(t45186_ar)
    t45203_ar = (((t8548_g))(t45202_ar))(t45185_ar)
    t45204_ar = (((t8548_g))(t45203_ar))(t45184_ar)
    t45205_ar = (((t8548_g))(t45204_ar))(t45182_ar)
    t45206_ar = (((t8548_g))(t45205_ar))(t45181_ar)
    t45207_ar = (((t8548_g))(t45206_ar))(t45176_ar)
    t45208_tp = (((t8548_g))(t45207_ar))(t45175_ar)
    t45209_tp = t5809_g("!m n. m <= n ==> FACT m <= FACT n")
    t45210_ar = (t45209_tp, t45208_tp)
    t9927_g(t45210_ar)
end
# source arith.ml:959:1210168
const t45211_g = let
    t45212_c = ((t6377_g))(t44179_g)
    t45213_ar = PCons(t45212_c, PCons(t43982_g, PCons(t43916_g, PCons(t13762_g, NIL))))
    t45214_tp = t11320_g(t45213_ar)
    t45215_tp = t5809_g("!n x. 0 < x EXP n <=> ~(x = 0) \\/ (n = 0)")
    t45216_ar = (t45215_tp, t45214_tp)
    t9927_g(t45216_ar)
end
# source arith.ml:963:1210296
const t45217_g = let
    t45218_ar = t11320_g(PCons(t43798_g, PCons(t43984_g, NIL)))
    t45219_ar = t11320_g(PCons(t44179_g, NIL))
    t45220_ar = ((t8871_g))(t13786_g)
    t45221_ar = t5809_g("~(x = 0)")
    t45222_ar = ((t9082_g))(t45221_ar)
    t45223_ar = t11320_g(PCons(t44495_g, NIL))
    t45224_ar = (((t8548_g))(t45223_ar))(t9295_g)
    t45225_ar = (((t8548_g))(t45224_ar))(t45222_ar)
    t45226_ar = (((t8548_g))(t45225_ar))(t45220_ar)
    t45227_ar = (((t8548_g))(t45226_ar))(t45219_ar)
    t45228_c = (((t8548_g))(t45227_ar))(t45218_ar)
    t45229_c = PCons(t45228_c, NIL)
    t45230_c = t11320_g(PCons(t43829_g, PCons(t44027_g, NIL)))
    t45231_ar = PCons(t45230_c, t45229_c)
    t45232_ar = t5809_g("x * 1")
    t45233_ar = ((t9224_g))(t45232_ar)
    t45234_ar = t9360_g(t44077_g)
    t45235_ar = t11320_g(PCons(t43735_g, PCons(t43914_g, PCons(t43854_g, PCons(t44515_g, NIL)))))
    t45236_ar = ((t11330_g))(NIL)
    t45237_ar = t5809_g("x EXP (m + SUC d)")
    t45238_ar = ((t9224_g))(t45237_ar)
    t45239_ar = t9360_g(t44101_g)
    t45240_ar = (((t8548_g))(t45239_ar))(t45238_ar)
    t45241_ar = (((t8548_g))(t45240_ar))(t45236_ar)
    t45242_ar = (((t8548_g))(t45241_ar))(t45235_ar)
    t45243_ar = (((t8548_g))(t45242_ar))(t9281_g)
    t45244_ar = (((t8548_g))(t45243_ar))(t45234_ar)
    t45245_ar = (((t8548_g))(t45244_ar))(t45233_ar)
    t45246_ar = (((t8548_g))(t45245_ar))(t9267_g)
    t45247_c = (((t8549_g))(t45246_ar))(t45231_ar)
    t45248_c = PCons(t45247_c, NIL)
    t45249_c = ((t11330_g))(PCons(t44515_g, NIL))
    t45250_c = PCons(t45249_c, NIL)
    t45251_c = ((t11330_g))(PCons(t43893_g, PCons(t44363_g, PCons(t45211_g, NIL))))
    t45252_ar = PCons(t45251_c, t45250_c)
    t45253_ar = t5809_g("2 * x EXP m")
    t45254_ar = ((t9224_g))(t45253_ar)
    t45255_ar = t9360_g(t44101_g)
    t45256_ar = (((t8548_g))(t45255_ar))(t45254_ar)
    t45257_ar = (((t8548_g))(t45256_ar))(t9267_g)
    t45258_c = (((t8549_g))(t45257_ar))(t45252_ar)
    t45259_ar = PCons(t45258_c, t45248_c)
    t45260_ar = t11320_g(PCons(t43735_g, PCons(t43914_g, NIL)))
    t45261_tp = t5809_g("d:num")
    t45262_tp = t5809_g("d:num")
    t45263_ar = (t45262_tp, t45261_tp)
    t45264_ar = ((t9106_g))(t45263_ar)
    t45265_ar = t11270_g(PCons(t44303_g, NIL))
    t45266_ar = t5809_g("d:num")
    t45267_ar = (((t9480_g))(t45266_ar))(t8981_g)
    t45268_ar = (((t301_g))(t45267_ar))(t45265_ar)
    t45269_ar = ((t8739_g))(t45268_ar)
    t45270_ar = (((t8548_g))(t9550_g))(t45269_ar)
    t45271_ar = (((t8548_g))(t45270_ar))(t45264_ar)
    t45272_ar = (((t8548_g))(t45271_ar))(t43188_g)
    t45273_ar = (((t8548_g))(t45272_ar))(t45260_ar)
    t45274_c = (((t8549_g))(t45273_ar))(t45259_ar)
    t45275_c = PCons(t45274_c, NIL)
    t45276_ar = t11320_g(PCons(t43798_g, PCons(t43984_g, NIL)))
    t45277_ar = t11320_g(PCons(t44179_g, NIL))
    t45278_ar = ((t8871_g))(t13786_g)
    t45279_ar = t5809_g("~(x = 0)")
    t45280_ar = ((t9082_g))(t45279_ar)
    t45281_ar = t11320_g(PCons(t44515_g, NIL))
    t45282_ar = (((t8548_g))(t45281_ar))(t9281_g)
    t45283_ar = (((t8548_g))(t45282_ar))(t45280_ar)
    t45284_ar = (((t8548_g))(t45283_ar))(t45278_ar)
    t45285_ar = (((t8548_g))(t45284_ar))(t45277_ar)
    t45286_c = (((t8548_g))(t45285_ar))(t45276_ar)
    t45287_c = PCons(t45286_c, NIL)
    t45288_c = ((t11330_g))(PCons(t43829_g, NIL))
    t45289_ar = PCons(t45288_c, t45287_c)
    t45290_ar = t5809_g("1 * x EXP (n + d)")
    t45291_ar = ((t9224_g))(t45290_ar)
    t45292_ar = t9360_g(t44077_g)
    t45293_ar = t11320_g(PCons(t43735_g, PCons(t43914_g, PCons(t44027_g, NIL))))
    t45294_tp = t5809_g("d:num")
    t45295_tp = t5809_g("d:num")
    t45296_ar = (t45295_tp, t45294_tp)
    t45297_ar = ((t9106_g))(t45296_ar)
    t45298_ar = t11270_g(PCons(t44253_g, NIL))
    t45299_ar = t5809_g("d:num")
    t45300_ar = (((t9480_g))(t45299_ar))(t8981_g)
    t45301_ar = (((t301_g))(t45300_ar))(t45298_ar)
    t45302_ar = ((t8739_g))(t45301_ar)
    t45303_ar = ((t11330_g))(PCons(t43943_g, PCons(t44027_g, NIL)))
    t45304_c = t5870_g(t43798_g)
    t45305_ar = PCons(t45304_c, NIL)
    t45306_ar = ((t11330_g))(t45305_ar)
    t45307_ar = t11320_g(PCons(t43805_g, PCons(t43798_g, PCons(t43984_g, NIL))))
    t45308_ar = t11320_g(PCons(t44202_g, PCons(t13762_g, PCons(t44179_g, NIL))))
    t45309_ar = ((t8871_g))(t13786_g)
    t45310_ar = (((t8548_g))(t45309_ar))(t45308_ar)
    t45311_ar = (((t8548_g))(t45310_ar))(t45307_ar)
    t45312_ar = (((t8548_g))(t45311_ar))(t45306_ar)
    t45313_ar = (((t8548_g))(t45312_ar))(t9550_g)
    t45314_ar = (((t8548_g))(t45313_ar))(t45303_ar)
    t45315_ar = (((t8548_g))(t45314_ar))(t45302_ar)
    t45316_ar = (((t8548_g))(t45315_ar))(t45297_ar)
    t45317_ar = (((t8548_g))(t45316_ar))(t43188_g)
    t45318_ar = (((t8548_g))(t45317_ar))(t45293_ar)
    t45319_ar = (((t8548_g))(t45318_ar))(t45292_ar)
    t45320_ar = (((t8548_g))(t45319_ar))(t45291_ar)
    t45321_ar = (((t8548_g))(t45320_ar))(t9267_g)
    t45322_c = (((t8549_g))(t45321_ar))(t45289_ar)
    t45323_ar = PCons(t45322_c, t45275_c)
    t45324_ar = t11320_g(PCons(t43798_g, PCons(t44023_g, NIL)))
    t45325_ar = t11320_g(PCons(t43914_g, PCons(t43829_g, PCons(t43185_g, PCons(t44032_g, PCons(t43984_g, NIL))))))
    t45326_tp = t5809_g("m:num")
    t45327_tp = t5809_g("m:num")
    t45328_ar = (t45327_tp, t45326_tp)
    t45329_ar = ((t9106_g))(t45328_ar)
    t45330_ar = t11320_g(PCons(t43914_g, PCons(t43185_g, PCons(t43829_g, PCons(t43984_g, NIL)))))
    t45331_tp = t5809_g("n:num")
    t45332_tp = t5809_g("n:num")
    t45333_ar = (t45332_tp, t45331_tp)
    t45334_ar = ((t9106_g))(t45333_ar)
    t45335_c = ((t6377_g))(t44202_g)
    t45336_ar = PCons(t45335_c, PCons(t43805_g, PCons(t43798_g, PCons(t43984_g, NIL))))
    t45337_ar = t11320_g(t45336_ar)
    t45338_ar = (((t8548_g))(t45337_ar))(t45334_ar)
    t45339_ar = (((t8548_g))(t45338_ar))(t43188_g)
    t45340_ar = (((t8548_g))(t45339_ar))(t45330_ar)
    t45341_ar = (((t8548_g))(t45340_ar))(t45329_ar)
    t45342_ar = (((t8548_g))(t45341_ar))(t43188_g)
    t45343_ar = (((t8548_g))(t45342_ar))(t45325_ar)
    t45344_c = (((t8548_g))(t45343_ar))(t45324_ar)
    t45345_ar = PCons(t45344_c, PCons(t8567_g, NIL))
    t45346_ar = ((t11330_g))(NIL)
    t45347_ar = t5809_g("x = 0")
    t45348_ar = t13728_g(t45347_ar)
    t45349_ar = ((t8574_g))(t9225_g)
    t45350_ar = (((t8548_g))(t45349_ar))(t45348_ar)
    t45351_ar = (((t8548_g))(t45350_ar))(t45346_ar)
    t45352_ar = (((t8549_g))(t45351_ar))(t45345_ar)
    t45353_ar = (((t8548_g))(t45352_ar))(t9062_g)
    t45354_tp = (((t8549_g))(t45353_ar))(t45323_ar)
    t45355_tp = t5809_g("!x m n. x EXP m < x EXP n <=> 2 <= x /\\ m < n \\/\n                                 (x = 0) /\\ ~(m = 0) /\\ (n = 0)")
    t45356_ar = (t45355_tp, t45354_tp)
    t9927_g(t45356_ar)
end
# source arith.ml:1011:1212404
const t45357_g = let
    t45358_ar = (((t301_g))(t6490_g))(t14044_g)
    t45359_ar = ((t8871_g))(t45358_ar)
    t45360_ar = ((t11330_g))(PCons(t43805_g, PCons(t43984_g, PCons(t43798_g, NIL))))
    t45361_c = ((t6377_g))(t44202_g)
    t45362_ar = PCons(t45361_c, PCons(t45217_g, PCons(t13762_g, NIL)))
    t45363_ar = t11320_g(t45362_ar)
    t45364_ar = ((t8574_g))(t9225_g)
    t45365_ar = (((t8548_g))(t45364_ar))(t45363_ar)
    t45366_ar = (((t8548_g))(t45365_ar))(t14101_g)
    t45367_ar = (((t8548_g))(t45366_ar))(t45360_ar)
    t45368_tp = (((t8548_g))(t45367_ar))(t45359_ar)
    t45369_tp = t5809_g("!x m n. x EXP m <= x EXP n <=>\n           if x = 0 then (m = 0) ==> (n = 0)\n           else (x = 1) \\/ m <= n")
    t45370_ar = (t45369_tp, t45368_tp)
    t9927_g(t45370_ar)
end
# source arith.ml:1019:1212703
const t45371_g = let
    t45372_ar = ((t8871_g))(t14044_g)
    t45373_c = ((t6377_g))(t44043_g)
    t45374_ar = PCons(t45373_c, NIL)
    t45375_ar = t11320_g(t45374_ar)
    t45376_ar = ((t11330_g))(PCons(t45357_g, NIL))
    t45377_c = ((t6377_g))(t44043_g)
    t45378_ar = PCons(t45377_c, PCons(t45357_g, NIL))
    t45379_ar = t11311_g(t5990_g, t45378_ar)
    t45380_ar = ((t8574_g))(t9225_g)
    t45381_ar = (((t8548_g))(t45380_ar))(t45379_ar)
    t45382_ar = (((t8548_g))(t45381_ar))(t14101_g)
    t45383_ar = (((t8548_g))(t45382_ar))(t45376_ar)
    t45384_ar = (((t8548_g))(t45383_ar))(t45375_ar)
    t45385_tp = (((t8548_g))(t45384_ar))(t45372_ar)
    t45386_tp = t5809_g("!x m n. x EXP m = x EXP n <=>\n           if x = 0 then (m = 0 <=> n = 0)\n           else (x = 1) \\/ m = n")
    t45387_ar = (t45386_tp, t45385_tp)
    t9927_g(t45387_ar)
end
# source arith.ml:1027:1213017
const t45388_g = let
    t45389_ar = ((t11397_g))(PCons(t44460_g, PCons(t43914_g, PCons(t44027_g, NIL))))
    t45390_ar = ((t8574_g))(t9225_g)
    t45391_ar = t11320_g(PCons(t11720_g, NIL))
    t45392_ar = (((t8548_g))(t45391_ar))(t45390_ar)
    t45393_ar = (((t8548_g))(t45392_ar))(t9020_g)
    t45394_ar = (((t8548_g))(t45393_ar))(t43188_g)
    t45395_tp = (((t8548_g))(t45394_ar))(t45389_ar)
    t45396_tp = t5809_g("!x y n. x <= y ==> x EXP n <= y EXP n")
    t45397_ar = (t45396_tp, t45395_tp)
    t9927_g(t45397_ar)
end
# source arith.ml:1033:1213225
const t45398_g = let
    t45399_c = ((t6550_g))(t43984_g)
    t45400_ar = PCons(t45399_c, NIL)
    t45401_ar = ((t17434_g))(t45400_ar)
    t45402_ar = ((t11397_g))(PCons(t44225_g, PCons(t44495_g, PCons(t44541_g, PCons(t45388_g, PCons(t43916_g, NIL))))))
    t45403_ar = t5809_g("x * y EXP n")
    t45404_ar = ((t9224_g))(t45403_ar)
    t45405_ar = t9360_g(t44093_g)
    t45406_ar = t11320_g(PCons(t43185_g, PCons(t43914_g, NIL)))
    t45407_ar = (((t8548_g))(t9225_g))(t9225_g)
    t45408_ar = (((t8548_g))(t45407_ar))(t43188_g)
    t45409_ar = (((t8548_g))(t45408_ar))(t45406_ar)
    t45410_ar = (((t8548_g))(t45409_ar))(t9020_g)
    t45411_ar = (((t8548_g))(t45410_ar))(t45405_ar)
    t45412_ar = (((t8548_g))(t45411_ar))(t45404_ar)
    t45413_ar = (((t8548_g))(t45412_ar))(t45402_ar)
    t45414_tp = (((t8548_g))(t45413_ar))(t45401_ar)
    t45415_tp = t5809_g("!x y n. x < y /\\ ~(n = 0) ==> x EXP n < y EXP n")
    t45416_ar = (t45415_tp, t45414_tp)
    t9927_g(t45416_ar)
end
# source arith.ml:1041:1213597
const t45417_g = let
    t45418_ar = ((t17434_g))(PCons(t44179_g, PCons(t45398_g, NIL)))
    t45419_ar = ((t11397_g))(PCons(t43914_g, PCons(t44027_g, PCons(t45388_g, NIL))))
    t45420_ar = ((t8574_g))(t9225_g)
    t45421_ar = (((t8548_g))(t45420_ar))(t9062_g)
    t45422_ar = (((t8548_g))(t45421_ar))(t9550_g)
    t45423_ar = (((t8548_g))(t45422_ar))(t45419_ar)
    t45424_tp = (((t8548_g))(t45423_ar))(t45418_ar)
    t45425_tp = t5809_g("!x y n. x EXP n <= y EXP n <=> x <= y \\/ n = 0")
    t45426_ar = (t45425_tp, t45424_tp)
    t9927_g(t45426_ar)
end
# source arith.ml:1047:1213818
const t45427_g = let
    t45428_c = ((t6377_g))(t44179_g)
    t45429_ar = PCons(t45428_c, PCons(t45417_g, PCons(t13762_g, NIL)))
    t45430_tp = t11320_g(t45429_ar)
    t45431_tp = t5809_g("!x y n. x EXP n < y EXP n <=> x < y /\\ ~(n = 0)")
    t45432_ar = (t45431_tp, t45430_tp)
    t9927_g(t45432_ar)
end
# source arith.ml:1051:1213954
const t45433_g = let
    t45434_ar = ((t8871_g))(t14044_g)
    t45435_c = ((t6377_g))(t44043_g)
    t45436_ar = PCons(t45435_c, PCons(t45417_g, NIL))
    t45437_ar = t11320_g(t45436_ar)
    t45438_tp = (((t8548_g))(t45437_ar))(t45434_ar)
    t45439_tp = t5809_g("!x y n. x EXP n = y EXP n <=> x = y \\/ n = 0")
    t45440_ar = (t45439_tp, t45438_tp)
    t9927_g(t45440_ar)
end
# source arith.ml:1059:1214336
const t45441_g = let
    t45442_c = ((t6377_g))(t44179_g)
    t45443_ar = PCons(t45442_c, PCons(t43982_g, NIL))
    t45444_ar = ((t11330_g))(t45443_ar)
    t45445_ar = t11320_g(PCons(t43829_g, PCons(t43744_g, PCons(t44368_g, NIL))))
    t45446_ar = t11320_g(PCons(t43848_g, NIL))
    t45447_ar = t5809_g("q + 1")
    t45448_ar = ((t9224_g))(t45447_ar)
    t45449_ar = t11320_g(PCons(t13766_g, PCons(t11705_g, NIL)))
    t45450_ar = t5809_g("d:num")
    t45451_ar = ((t9224_g))(t45450_ar)
    t45452_ar = t11320_g(PCons(t13844_g, NIL))
    t45453_ar = t11270_g(PCons(t44253_g, NIL))
    t45454_ar = t5809_g("d:num")
    t45455_ar = (((t9480_g))(t45454_ar))(t8984_g)
    t45456_ar = (((t301_g))(t45455_ar))(t45453_ar)
    t45457_ar = t9477_g(t45456_ar)
    t45458_ar = ((t11330_g))(PCons(t44202_g, NIL))
    t45459_ar = ((t8871_g))(t13786_g)
    t45467_ar = t9477_g((t45460_a) -> begin
    @nospecialize t45460_a
        t45461_ar = ((t9046_g))(t45460_a)
        t45462_c = t5809_g("r:num")
        t45463_c = PCons(t45462_c, NIL)
        t45464_c = t5809_g("q:num")
        t45465_ar = PCons(t45464_c, t45463_c)
        t45466_ar = t8592_g(t9224_g, t45465_ar)
    return (((t8548_g))(t45466_ar))(t45461_ar)
end)
    t45468_ar = t5809_g("q:num")
    t45469_ar = ((t9223_g))(t45468_ar)
    t45470_ar = (((t9434_g))(t45469_ar))(t9046_g)
    t45471_ar = t9477_g(t45470_ar)
    t45472_ar = t5809_g("r:num")
    t45473_ar = (((t9480_g))(t45472_ar))(t9046_g)
    t45474_ar = t9477_g(t45473_ar)
    t45475_ar = t11320_g(PCons(t43829_g, PCons(t43735_g, NIL)))
    t45476_c = t5809_g("0")
    t45477_c = PCons(t45476_c, NIL)
    t45478_c = t5809_g("m:num")
    t45479_ar = PCons(t45478_c, t45477_c)
    t45480_ar = ((t6823_g))(t45479_ar)
    t45481_ar = (((t301_g))(t9046_g))(t45480_ar)
    t45482_ar = t9477_g(t45481_ar)
    t45483_ar = t11320_g(PCons(t11723_g, NIL))
    t45484_ar = (((t301_g))(t9046_g))(ml_fst)
    t45485_ar = (((t301_g))(t45484_ar))(t6735_g)
    t45486_ar = t9477_g(t45485_ar)
    t45487_ar = t5809_g("\\r. ?q. m = q * n + r")
    t45488_ar = (((t6794_g))(t45487_ar))(t44608_g)
    t45489_ar = ((t9046_g))(t45488_ar)
    t45490_ar = ((t8574_g))(t9550_g)
    t45491_ar = (((t8548_g))(t45490_ar))(t45489_ar)
    t45492_ar = (((t8548_g))(t45491_ar))(t8989_g)
    t45493_ar = (((t8548_g))(t45492_ar))(t45486_ar)
    t45494_ar = (((t8548_g))(t45493_ar))(t45483_ar)
    t45495_ar = (((t8548_g))(t45494_ar))(t45482_ar)
    t45496_ar = (((t8548_g))(t45495_ar))(t45475_ar)
    t45497_ar = (((t8548_g))(t45496_ar))(t45474_ar)
    t45498_ar = (((t8548_g))(t45497_ar))(t45471_ar)
    t45499_ar = (((t8548_g))(t45498_ar))(t45467_ar)
    t45500_ar = (((t8548_g))(t45499_ar))(t45459_ar)
    t45501_ar = (((t8548_g))(t45500_ar))(t45458_ar)
    t45502_ar = (((t8548_g))(t45501_ar))(t45457_ar)
    t45503_ar = (((t8548_g))(t45502_ar))(t45452_ar)
    t45504_ar = (((t8548_g))(t45503_ar))(t45451_ar)
    t45505_ar = (((t8548_g))(t45504_ar))(t45449_ar)
    t45506_ar = (((t8548_g))(t45505_ar))(t45448_ar)
    t45507_ar = (((t8548_g))(t45506_ar))(t45446_ar)
    t45508_ar = (((t8548_g))(t45507_ar))(t45445_ar)
    t45509_tp = (((t8548_g))(t45508_ar))(t45444_ar)
    t45510_tp = t5809_g("!m n. ~(n = 0) ==> ?q r. (m = q * n + r) /\\ r < n")
    t45511_ar = (t45510_tp, t45509_tp)
    t9927_g(t45511_ar)
end
# source arith.ml:1079:1215294
const t45512_g = let
    t45513_ar = ((t11397_g))(PCons(t45441_g, PCons(t11696_g, PCons(t11583_g, NIL))))
    t45514_ar = t5809_g("n = 0")
    t45515_ar = t13728_g(t45514_ar)
    t45516_ar = ((t8574_g))(t9225_g)
    t45517_ar = (((t8548_g))(t45516_ar))(t45515_ar)
    t45518_tp = (((t8548_g))(t45517_ar))(t45513_ar)
    t45519_tp = t5809_g("!m n. ?q r. if n = 0 then q = 0 /\\ r = m\n               else m = q * n + r /\\ r < n")
    t45520_ar = (t45519_tp, t45518_tp)
    t9927_g(t45520_ar)
end
# source arith.ml:1085:1215527
const t45521_g = let
    t45522_ar = (((t11270_g))(PCons(t14127_g, NIL)))(t45512_g)
    (((t43363_g))(PCons("DIV", PCons("MOD", NIL))))(t45522_ar)
end
# source arith.ml:1088:1215625
const t45523_g = let
    t45524_tp = t17435_g(PCons(t45521_g, NIL))
    t45525_tp = t5809_g("!m n. ~(n = 0) ==> (m = m DIV n * n + m MOD n) /\\ m MOD n < n")
    t45526_ar = (t45525_tp, t45524_tp)
    t9927_g(t45526_ar)
end
# source arith.ml:1092:1215741
const t45527_g = let
    t45528_tp = t17435_g(PCons(t45521_g, NIL))
    t45529_tp = t5809_g("!n. n DIV 0 = 0")
    t45530_ar = (t45529_tp, t45528_tp)
    t9927_g(t45530_ar)
end
# source arith.ml:1096:1215811
const t45531_g = let
    t45532_tp = t17435_g(PCons(t45521_g, NIL))
    t45533_tp = t5809_g("!n. n MOD 0 = n")
    t45534_ar = (t45533_tp, t45532_tp)
    t9927_g(t45534_ar)
end
# source arith.ml:1100:1215881
const t45535_g = let
    t45536_tp = ((t40967_g))(PCons(t43735_g, PCons(t45523_g, PCons(t45531_g, PCons(t43829_g, PCons(t43833_g, NIL))))))
    t45537_tp = t5809_g("(!m n. m DIV n * n + m MOD n = m) /\\\n   (!m n. n * m DIV n + m MOD n = m)")
    t45538_ar = (t45537_tp, t45536_tp)
    t9927_g(t45538_ar)
end
# source arith.ml:1105:1216057
const t45539_g = let
    t45540_tp = ((t40967_g))(PCons(t45535_g, NIL))
    t45541_tp = t5809_g("!p m n. m DIV p = n DIV p /\\ m MOD p = n MOD p <=> m = n")
    t45542_ar = (t45541_tp, t45540_tp)
    t9927_g(t45542_ar)
end
# source arith.ml:1109:1216170
const t45543_g = let
    t45544_c = ((t6550_g))(t43984_g)
    t45545_c = PCons(t45544_c, NIL)
    t45546_c = PCons(t44246_g, t45545_c)
    t45547_ar = PCons(t45523_g, t45546_c)
    t45548_tp = t17435_g(t45547_ar)
    t45549_tp = t5809_g("!m n. m MOD n < n <=> ~(n = 0)")
    t45550_ar = (t45549_tp, t45548_tp)
    t9927_g(t45550_ar)
end
# source arith.ml:1113:1216274
const t45551_g = let
    t45552_c = ((t6550_g))(t43984_g)
    t45553_c = PCons(t45552_c, NIL)
    t45554_c = PCons(t44246_g, t45553_c)
    t45555_ar = PCons(t45523_g, t45554_c)
    t45556_tp = t17435_g(t45555_ar)
    t45557_tp = t5809_g("!m n. m MOD n < n <=> 0 < n")
    t45558_ar = (t45557_tp, t45556_tp)
    t9927_g(t45558_ar)
end
# source arith.ml:1117:1216378
const t45559_g = let
    t45560_c = ((t6377_g))(t44179_g)
    t45561_ar = PCons(t45560_c, PCons(t44018_g, NIL))
    t45562_ar = ((t11330_g))(t45561_ar)
    t45563_ar = t5809_g("n = 0")
    t45564_ar = t13728_g(t45563_ar)
    t45565_ar = t5809_g("r2 < n")
    t45566_ar = ((t9082_g))(t45565_ar)
    t45567_ar = ((t8574_g))(t45566_ar)
    t45568_ar = ((t11330_g))(PCons(t43764_g, PCons(t43887_g, NIL)))
    t45569_ar = t5809_g("m = q1 * n + r2")
    t45570_ar = ((t9082_g))(t45569_ar)
    t45571_ar = ((t8871_g))(t6323_g)
    t45572_ar = t11320_g(NIL)
    t45573_ar = t9477_g(t8984_g)
    t45574_ar = (((t8548_g))(t45573_ar))(t45572_ar)
    t45575_ar = (((t8548_g))(t45574_ar))(t45571_ar)
    t45576_ar = (((t8548_g))(t45575_ar))(t45570_ar)
    t45577_ar = (((t8548_g))(t45576_ar))(t45568_ar)
    t45578_ar = (((t8548_g))(t45577_ar))(t45567_ar)
    t45579_ar = (((t8548_g))(t45578_ar))(t45564_ar)
    t45580_c = (((t8548_g))(t45579_ar))(t45562_ar)
    t45581_c = PCons(t45580_c, NIL)
    t45582_c = ((t6377_g))(t43744_g)
    t45583_c = PCons(t45582_c, NIL)
    t45584_c = PCons(t44351_g, t45583_c)
    t45585_c = ((t6377_g))(t44179_g)
    t45586_c = PCons(t45585_c, t45584_c)
    t45587_c = PCons(t43829_g, t45586_c)
    t45588_ar = PCons(t43735_g, t45587_c)
    t45589_ar = t11320_g(t45588_ar)
    t45590_tp = t5809_g("d:num")
    t45591_tp = t5809_g("d:num")
    t45592_ar = (t45591_tp, t45590_tp)
    t45593_ar = ((t9106_g))(t45592_ar)
    t45594_ar = t11326_g(PCons(t43833_g, NIL))
    t45595_ar = ((t11330_g))(NIL)
    t45596_ar = t5809_g("r2 < n")
    t45597_ar = ((t9082_g))(t45596_ar)
    t45598_ar = (((t301_g))(t8694_g))(t5870_g)
    t45599_ar = t9477_g(t45598_ar)
    t45600_c = (((t8548_g))(t45599_ar))(t45597_ar)
    t45601_c = PCons(t45600_c, NIL)
    t45602_ar = t5809_g("r1 < n")
    t45603_ar = ((t9082_g))(t45602_ar)
    t45604_c = (((t8548_g))(t9020_g))(t45603_ar)
    t45605_ar = PCons(t45604_c, t45601_c)
    t45606_c = ((t6377_g))(t43744_g)
    t45607_c = PCons(t45606_c, PCons(t43759_g, NIL))
    t45608_ar = PCons(t43848_g, t45607_c)
    t45609_ar = t11320_g(t45608_ar)
    t45610_ar = t11270_g(PCons(t44253_g, NIL))
    t45611_ar = t5809_g("d:num")
    t45612_ar = (((t9480_g))(t45611_ar))(t8981_g)
    t45613_ar = (((t301_g))(t45612_ar))(t45610_ar)
    t45614_ar = t9477_g(t45613_ar)
    t45615_c = t5809_g("q2:num")
    t45616_c = PCons(t45615_c, NIL)
    t45617_c = t5809_g("q1:num")
    t45618_ar = PCons(t45617_c, t45616_c)
    t45619_ar = t6823_g(t45618_ar, t44109_g)
    t45620_ar = (((t9476_g))(t9046_g))(t45619_ar)
    t45621_ar = ((t11330_g))(NIL)
    t45622_ar = t5809_g("m = q2 * n + r2")
    t45623_ar = ((t9082_g))(t45622_ar)
    t45624_ar = (((t8548_g))(t45623_ar))(t45621_ar)
    t45625_ar = (((t8548_g))(t45624_ar))(t45620_ar)
    t45626_ar = (((t8548_g))(t45625_ar))(t45614_ar)
    t45627_ar = (((t8548_g))(t45626_ar))(t45609_ar)
    t45628_ar = (((t8549_g))(t45627_ar))(t45605_ar)
    t45629_ar = (((t8548_g))(t45628_ar))(t45595_ar)
    t45630_ar = (((t8548_g))(t45629_ar))(t45594_ar)
    t45631_ar = (((t8548_g))(t45630_ar))(t45593_ar)
    t45632_ar = (((t8548_g))(t45631_ar))(t43188_g)
    t45633_c = (((t8548_g))(t45632_ar))(t45589_ar)
    t45634_ar = PCons(t45633_c, t45581_c)
    t45635_ar = t5809_g("r1:num = r2")
    t45636_ar = (((t9575_g))(t45635_ar))(t9046_g)
    t45637_ar = ((t8574_g))(t9225_g)
    t45638_ar = (((t8548_g))(t45637_ar))(t9550_g)
    t45639_ar = (((t8548_g))(t45638_ar))(t45636_ar)
    t45640_tp = (((t8549_g))(t45639_ar))(t45634_ar)
    t45641_tp = t5809_g("!m n q1 r1 q2 r2. ((m = q1 * n + r1) /\\ r1 < n) /\\\n                     ((m = q2 * n + r2) /\\ r2 < n)\n                     ==> (q1 = q2) /\\ (r1 = r2)")
    t45642_ar = (t45641_tp, t45640_tp)
    t9927_g(t45642_ar)
end
# source arith.ml:1141:1217525
const t45643_g = let
    t45644_c = ((t6377_g))(t44179_g)
    t45645_ar = PCons(t45644_c, PCons(t44018_g, NIL))
    t45646_ar = ((t11330_g))(t45645_ar)
    t45647_ar = t5809_g("r < n")
    t45648_ar = ((t9082_g))(t45647_ar)
    t45649_ar = t9360_g(t45523_g)
    t45650_ar = ((t11330_g))(NIL)
    t45651_c = t5809_g("n:num")
    t45652_c = PCons(t45651_c, NIL)
    t45653_c = t5809_g("m:num")
    t45654_ar = PCons(t45653_c, t45652_c)
    t45655_ar = t8592_g(t9224_g, t45654_ar)
    t45656_ar = t9360_g(t45559_g)
    t45657_ar = ((t9463_g))(t8694_g)
    t45658_ar = (((t301_g))(t45657_ar))(t6377_g)
    t45659_ar = t9477_g(t45658_ar)
    t45660_ar = ((t8574_g))(t9225_g)
    t45661_ar = (((t8548_g))(t45660_ar))(t45659_ar)
    t45662_ar = (((t8548_g))(t45661_ar))(t45656_ar)
    t45663_ar = (((t8548_g))(t45662_ar))(t45655_ar)
    t45664_ar = (((t8548_g))(t45663_ar))(t45650_ar)
    t45665_ar = (((t8548_g))(t45664_ar))(t45649_ar)
    t45666_ar = (((t8548_g))(t45665_ar))(t9020_g)
    t45667_ar = (((t8548_g))(t45666_ar))(t45648_ar)
    t45668_tp = (((t8548_g))(t45667_ar))(t45646_ar)
    t45669_tp = t5809_g("!m n q r. (m = q * n + r) /\\ r < n ==> (m DIV n = q) /\\ (m MOD n = r)")
    t45670_ar = (t45669_tp, t45668_tp)
    t9927_g(t45670_ar)
end
# source arith.ml:1150:1217916
const t45671_g = let
    t45675_ar = t9477_g((t45672_a) -> begin
    @nospecialize t45672_a
        t45673_c = (((t8160_g))(t45643_g))(t45672_a)
        t45674_ar = PCons(t45673_c, NIL)
    return t11320_g(t45674_ar)
end)
    t45676_ar = ((t8574_g))(t9225_g)
    t45677_tp = (((t8548_g))(t45676_ar))(t45675_ar)
    t45678_tp = t5809_g("!m n q r. (m = q * n + r) /\\ r < n ==> (m MOD n = r)")
    t45679_ar = (t45678_tp, t45677_tp)
    t9927_g(t45679_ar)
end
# source arith.ml:1155:1218082
const t45680_g = let
    t45684_ar = t9477_g((t45681_a) -> begin
    @nospecialize t45681_a
        t45682_c = (((t8160_g))(t45643_g))(t45681_a)
        t45683_ar = PCons(t45682_c, NIL)
    return t11320_g(t45683_ar)
end)
    t45685_ar = ((t8574_g))(t9225_g)
    t45686_tp = (((t8548_g))(t45685_ar))(t45684_ar)
    t45687_tp = t5809_g("!m n q r. (m = q * n + r) /\\ r < n ==> (m DIV n = q)")
    t45688_ar = (t45687_tp, t45686_tp)
    t9927_g(t45688_ar)
end
# source arith.ml:1160:1218248
const t45689_initres = let
    t45690_ar = ((t11330_g))(PCons(t43829_g, PCons(t43735_g, PCons(t44239_g, NIL))))
    t45691_ar = t9360_g(t45643_g)
    t45692_ar = ((t11330_g))(PCons(t45527_g, PCons(t45531_g, NIL)))
    t45693_ar = t5809_g("n = 0")
    t45694_ar = t13728_g(t45693_ar)
    t45695_ar = t11320_g(PCons(t11672_g, NIL))
    t45696_ar = (((t8548_g))(t45695_ar))(t9225_g)
    t45697_ar = (((t8548_g))(t45696_ar))(t45694_ar)
    t45698_ar = (((t8548_g))(t45697_ar))(t45692_ar)
    t45699_ar = (((t8548_g))(t45698_ar))(t45691_ar)
    t45700_tp = (((t8548_g))(t45699_ar))(t45690_ar)
    t45701_tp = t5809_g("(!n. 0 DIV n = 0) /\\ (!n. 0 MOD n = 0)")
    t45702_ar = (t45701_tp, t45700_tp)
    t45703_lv = t301_g(t6602_g, t9927_g, t45702_ar)
    l45704_DIV_0 = getfield((t45703_lv), 1)
    l45705_MOD_0 = getfield((t45703_lv), 2)
    (l45704_DIV_0, l45705_MOD_0)
end
const t45706_g = getfield(t45689_initres, 1)
const t45707_g = getfield(t45689_initres, 2)
# source arith.ml:1167:1218536
const t45708_initres = let
    t45709_ar = ((t11330_g))(PCons(t43829_g, PCons(t43735_g, PCons(t43859_g, PCons(t44239_g, NIL)))))
    t45710_ar = t9360_g(t45643_g)
    t45711_ar = ((t11330_g))(PCons(t43829_g, PCons(t45707_g, NIL)))
    t45712_ar = t5809_g("m = 0")
    t45713_ar = t13728_g(t45712_ar)
    t45714_ar = ((t8574_g))(t9225_g)
    t45715_ar = t11320_g(PCons(t11672_g, NIL))
    t45716_ar = (((t8548_g))(t45715_ar))(t45714_ar)
    t45717_ar = (((t8548_g))(t45716_ar))(t45713_ar)
    t45718_ar = (((t8548_g))(t45717_ar))(t45711_ar)
    t45719_ar = (((t8548_g))(t45718_ar))(t45710_ar)
    t45720_tp = (((t8548_g))(t45719_ar))(t45709_ar)
    t45721_tp = t5809_g("(!m n. ~(m = 0) ==> (m * n) DIV m = n) /\\\n   (!m n. (m * n) MOD m = 0)")
    t45722_ar = (t45721_tp, t45720_tp)
    t45723_lv = t301_g(t6602_g, t9927_g, t45722_ar)
    l45724_DIV_MULT = getfield((t45723_lv), 1)
    l45725_MOD_MULT = getfield((t45723_lv), 2)
    (l45724_DIV_MULT, l45725_MOD_MULT)
end
const t45726_g = getfield(t45708_initres, 1)
const t45727_g = getfield(t45708_initres, 2)
# source arith.ml:1175:1218879
const t45728_g = let
    t45729_ar = ((t11330_g))(PCons(t43829_g, PCons(t43735_g, NIL)))
    t45730_ar = t5809_g("0")
    t45731_ar = ((t9224_g))(t45730_ar)
    t45732_ar = t9360_g(t45671_g)
    t45733_ar = ((t8574_g))(t9550_g)
    t45734_ar = (((t8548_g))(t45733_ar))(t45732_ar)
    t45735_ar = (((t8548_g))(t45734_ar))(t45731_ar)
    t45736_tp = (((t8548_g))(t45735_ar))(t45729_ar)
    t45737_tp = t5809_g("!m n. m < n ==> m MOD n = m")
    t45738_ar = (t45737_tp, t45736_tp)
    t9927_g(t45738_ar)
end
# source arith.ml:1180:1219051
const t45739_g = let
    t45740_tp = t17435_g(PCons(t45531_g, PCons(t45728_g, PCons(t45523_g, PCons(t44246_g, NIL)))))
    t45741_tp = t5809_g("!m n. m MOD n = m <=> n = 0 \\/ m < n")
    t45742_ar = (t45741_tp, t45740_tp)
    t9927_g(t45742_ar)
end
# source arith.ml:1184:1219167
const t45743_g = let
    t45744_c = ((t17434_g))(PCons(t44394_g, PCons(t45084_g, PCons(t43893_g, PCons(t44442_g, NIL)))))
    t45745_c = PCons(t45744_c, NIL)
    t45746_ar = ((t17434_g))(PCons(t45084_g, PCons(t43739_g, NIL)))
    t45747_ar = t11320_g(PCons(t43829_g, NIL))
    t45748_c = (((t8548_g))(t45747_ar))(t45746_ar)
    t45749_ar = PCons(t45748_c, t45745_c)
    t45750_ar = t11270_g(PCons(t44202_g, NIL))
    t45751_ar = ((t8749_g))(t45750_ar)
    t45752_ar = t5809_g("1")
    t45753_ar = ((t9224_g))(t45752_ar)
    t45754_ar = t9360_g(t45671_g)
    t45755_ar = ((t11397_g))(PCons(t45728_g, NIL))
    t45756_ar = ((t8574_g))(t9550_g)
    t45757_ar = (((t8548_g))(t45756_ar))(t14101_g)
    t45758_ar = (((t8548_g))(t45757_ar))(t45755_ar)
    t45759_ar = (((t8548_g))(t45758_ar))(t45754_ar)
    t45760_ar = (((t8548_g))(t45759_ar))(t45753_ar)
    t45761_ar = (((t8548_g))(t45760_ar))(t45751_ar)
    t45762_ar = (((t8548_g))(t45761_ar))(t9267_g)
    t45763_tp = (((t8549_g))(t45762_ar))(t45749_ar)
    t45764_tp = t5809_g("!n p. n < 2 * p ==> n MOD p = if n < p then n else n - p")
    t45765_ar = (t45764_tp, t45763_tp)
    t9927_g(t45765_ar)
end
# source arith.ml:1192:1219562
const t45766_g = let
    t45767_ar = ((t17434_g))(PCons(t44442_g, NIL))
    t45768_ar = t11320_g(PCons(t43893_g, NIL))
    t45769_ar = t9360_g(t45743_g)
    t45770_ar = ((t8574_g))(t9550_g)
    t45771_ar = (((t8548_g))(t45770_ar))(t45769_ar)
    t45772_ar = (((t8548_g))(t45771_ar))(t45768_ar)
    t45773_tp = (((t8548_g))(t45772_ar))(t45767_ar)
    t45774_tp = t5809_g("!m n p.\n        m < p /\\ n < p\n        ==> (m + n) MOD p = if m + n < p then m + n else (m + n) - p")
    t45775_ar = (t45774_tp, t45773_tp)
    t9927_g(t45775_ar)
end
# source arith.ml:1199:1219799
const t45776_g = let
    t45777_ar = ((t9342_g))(t43739_g)
    t45778_c = ((t6377_g))(t43744_g)
    t45779_c = PCons(t45778_c, NIL)
    t45780_ar = PCons(t43848_g, t45779_c)
    t45781_ar = ((t11330_g))(t45780_ar)
    t45782_ar = t5809_g("n:num")
    t45783_ar = ((t6794_g))(t45782_ar)
    t45784_ar = (((t301_g))(t9517_g))(t6377_g)
    t45785_ar = (((t301_g))(t45784_ar))(t45783_ar)
    t45786_ar = t9477_g(t45785_ar)
    t45787_ar = t8160_g(t45523_g)
    t45788_ar = (((t301_g))(t9046_g))(t45787_ar)
    t45789_ar = ((t8710_g))(t45788_ar)
    t45790_ar = t5809_g("q + n DIV p")
    t45791_ar = ((t9224_g))(t45790_ar)
    t45792_ar = t9360_g(t45671_g)
    t45793_ar = t9477_g(t8981_g)
    t45794_ar = (((t8548_g))(t45793_ar))(t45792_ar)
    t45795_ar = (((t8548_g))(t45794_ar))(t45791_ar)
    t45796_ar = (((t8548_g))(t45795_ar))(t45789_ar)
    t45797_ar = (((t8548_g))(t45796_ar))(t45786_ar)
    t45798_ar = (((t8548_g))(t45797_ar))(t45781_ar)
    t45799_c = (((t8548_g))(t45798_ar))(t45777_ar)
    t45800_c = PCons(t45799_c, NIL)
    t45801_ar = t9477_g(t8981_g)
    t45802_ar = ((t11330_g))(PCons(t43829_g, PCons(t43735_g, NIL)))
    t45803_ar = (((t8548_g))(t45802_ar))(t45801_ar)
    t45804_c = (((t8548_g))(t45803_ar))(t8893_g)
    t45805_ar = PCons(t45804_c, t45800_c)
    t45806_ar = t5809_g("p = 0")
    t45807_ar = t13728_g(t45806_ar)
    t45808_ar = ((t8574_g))(t9225_g)
    t45809_ar = (((t8548_g))(t45808_ar))(t45807_ar)
    t45810_tp = (((t8549_g))(t45809_ar))(t45805_ar)
    t45811_tp = t5809_g("!m n p q. m = n + q * p ==> m MOD p = n MOD p")
    t45812_ar = (t45811_tp, t45810_tp)
    t9927_g(t45812_ar)
end
# source arith.ml:1212:1220309
const t45813_g = let
    t45814_c = ((t6377_g))(t43744_g)
    t45815_c = PCons(t45814_c, PCons(t44351_g, NIL))
    t45816_ar = PCons(t43829_g, t45815_c)
    t45817_ar = t11320_g(t45816_ar)
    t45818_tp = t5809_g("n:num")
    t45819_tp = t5809_g("n:num")
    t45820_ar = (t45819_tp, t45818_tp)
    t45821_ar = ((t9106_g))(t45820_ar)
    t45822_ar = t5809_g("~(n = 0)")
    t45823_ar = ((t9082_g))(t45822_ar)
    t45827_ar = ((t8739_g))((t45824_a) -> begin
    @nospecialize t45824_a
        t45825_c = (((t8160_g))(t45523_g))(t45824_a)
        t45826_ar = PCons(t45825_c, NIL)
    return t11311_g(t5977_g, t45826_ar)
end)
    t45828_ar = ((t11330_g))(PCons(t45527_g, PCons(t44018_g, NIL)))
    t45829_ar = t5809_g("n = 0")
    t45830_ar = t13728_g(t45829_ar)
    t45831_ar = ((t8574_g))(t9550_g)
    t45832_ar = (((t8548_g))(t45831_ar))(t45830_ar)
    t45833_ar = (((t8548_g))(t45832_ar))(t45828_ar)
    t45834_ar = (((t8548_g))(t45833_ar))(t45827_ar)
    t45835_ar = (((t8548_g))(t45834_ar))(t45823_ar)
    t45836_ar = (((t8548_g))(t45835_ar))(t45821_ar)
    t45837_ar = (((t8548_g))(t45836_ar))(t43188_g)
    t45838_tp = (((t8548_g))(t45837_ar))(t45817_ar)
    t45839_tp = t5809_g("!m n. m DIV n <= m")
    t45840_ar = (t45839_tp, t45838_tp)
    t9927_g(t45840_ar)
end
# source arith.ml:1220:1220654
const t45841_g = let
    t45842_ar = t11320_g(PCons(t44351_g, PCons(t43859_g, NIL)))
    t45846_ar = t9477_g((t45843_a) -> begin
    @nospecialize t45843_a
        t45844_c = ((t6550_g))(t45843_a)
        t45845_ar = PCons(t45844_c, NIL)
    return t11311_g(t5977_g, t45845_ar)
end)
    t45847_ar = t8160_g(t45523_g)
    t45848_ar = t5809_g("m:num")
    t45849_ar = ((t6794_g))(t45848_ar)
    t45850_ar = (((t301_g))(t9046_g))(t45849_ar)
    t45851_ar = (((t301_g))(t45850_ar))(t45847_ar)
    t45852_ar = ((t8710_g))(t45851_ar)
    t45853_ar = ((t11330_g))(PCons(t43829_g, PCons(t44018_g, NIL)))
    t45854_ar = t5809_g("n = 0")
    t45855_ar = t13728_g(t45854_ar)
    t45856_ar = ((t8574_g))(t9225_g)
    t45857_ar = (((t8548_g))(t45856_ar))(t45855_ar)
    t45858_ar = (((t8548_g))(t45857_ar))(t45853_ar)
    t45859_ar = (((t8548_g))(t45858_ar))(t45852_ar)
    t45860_ar = (((t8548_g))(t45859_ar))(t45846_ar)
    t45861_tp = (((t8548_g))(t45860_ar))(t45842_ar)
    t45862_tp = t5809_g("!m n. n * (m DIV n) <= m")
    t45863_ar = (t45862_tp, t45861_tp)
    t9927_g(t45863_ar)
end
# source arith.ml:1228:1220964
const t45864_g = let
    t45865_c = ((t6377_g))(t43893_g)
    t45866_ar = PCons(t45865_c, PCons(t45084_g, NIL))
    t45867_ar = ((t11397_g))(t45866_ar)
    t45868_ar = t5809_g("n - m:num < m <=> (n - m) + m < m + m")
    t45869_c = t17440_g(PCons(t44394_g, NIL), t45868_ar)
    t45870_ar = PCons(t45869_c, NIL)
    t45871_ar = t11326_g(t45870_ar)
    t45872_ar = ((t11397_g))(PCons(t43829_g, PCons(t45084_g, NIL)))
    t45873_ar = t11326_g(PCons(t43739_g, NIL))
    t45874_ar = t5809_g("1")
    t45875_ar = ((t9224_g))(t45874_ar)
    t45876_ar = t9360_g(t45671_g)
    t45878_ar = t5809_g("n MOD m = n - m")
    t45879_ar = (((t9575_g))(t45878_ar))((t45877_a) -> begin
    @nospecialize t45877_a
    return ((t11397_g))(PCons(t44027_g, PCons(t45084_g, PCons(t45877_a, NIL))))
end)
    t45880_ar = t11326_g(PCons(t43739_g, NIL))
    t45881_ar = ((t11397_g))(PCons(t43893_g, PCons(t44381_g, PCons(t45523_g, PCons(t44225_g, PCons(t44246_g, NIL))))))
    t45882_ar = t5809_g("m + n MOD m")
    t45883_ar = (((t9405_g))(t44077_g))(t45882_ar)
    t45884_ar = t11270_g(PCons(t44179_g, NIL))
    t45885_c = ((t8749_g))(t45884_ar)
    t45886_c = PCons(t45885_c, NIL)
    t45887_ar = ((t11397_g))(PCons(t44495_g, PCons(t45523_g, PCons(t44225_g, PCons(t44246_g, NIL)))))
    t45888_ar = t5809_g("2 * m")
    t45889_ar = (((t9405_g))(t44077_g))(t45888_ar)
    t45890_c = (((t8548_g))(t45889_ar))(t45887_ar)
    t45891_ar = PCons(t45890_c, t45886_c)
    t45892_ar = t5809_g("2 * m <= n")
    t45893_ar = t13728_g(t45892_ar)
    t45894_ar = ((t8574_g))(t9550_g)
    t45895_ar = (((t8548_g))(t45894_ar))(t45893_ar)
    t45896_ar = (((t8549_g))(t45895_ar))(t45891_ar)
    t45897_ar = (((t8548_g))(t45896_ar))(t45883_ar)
    t45898_ar = (((t8548_g))(t45897_ar))(t45881_ar)
    t45899_ar = (((t8548_g))(t45898_ar))(t45880_ar)
    t45900_ar = (((t8548_g))(t45899_ar))(t45879_ar)
    t45901_ar = (((t8548_g))(t45900_ar))(t45876_ar)
    t45902_ar = (((t8548_g))(t45901_ar))(t45875_ar)
    t45903_ar = (((t8548_g))(t45902_ar))(t45873_ar)
    t45904_ar = (((t8548_g))(t45903_ar))(t45872_ar)
    t45905_ar = (((t8548_g))(t45904_ar))(t45871_ar)
    t45906_tp = (((t8548_g))(t45905_ar))(t45867_ar)
    t45907_tp = t5809_g("!m n. 0 < m /\\ m <= n ==> 2 * n MOD m <= n")
    t45908_ar = (t45907_tp, t45906_tp)
    t9927_g(t45908_ar)
end
# source arith.ml:1245:1221725
const t45909_initres = let
    t45910_ar = t11320_g(PCons(t43798_g, PCons(t43984_g, NIL)))
    t45911_ar = t11320_g(PCons(t43829_g, PCons(t43735_g, NIL)))
    t45912_ar = t9360_g(t45643_g)
    t45913_ar = t11388_g(PCons(t11672_g, NIL))
    t45914_ar = (((t8548_g))(t45913_ar))(t9225_g)
    t45915_ar = (((t8548_g))(t45914_ar))(t45912_ar)
    t45916_ar = (((t8548_g))(t45915_ar))(t45911_ar)
    t45917_tp = (((t8548_g))(t45916_ar))(t45910_ar)
    t45918_tp = t5809_g("(!n. n DIV 1 = n) /\\ (!n. n MOD 1 = 0)")
    t45919_ar = (t45918_tp, t45917_tp)
    t45920_lv = t301_g(t6602_g, t9927_g, t45919_ar)
    l45921_DIV_1 = getfield((t45920_lv), 1)
    l45922_MOD_1 = getfield((t45920_lv), 2)
    (l45921_DIV_1, l45922_MOD_1)
end
const t45923_g = getfield(t45909_initres, 1)
const t45924_g = getfield(t45909_initres, 2)
# source arith.ml:1250:1221953
const t45925_g = let
    t45926_ar = ((t11330_g))(PCons(t43829_g, PCons(t43735_g, NIL)))
    t45927_ar = t5809_g("m:num")
    t45928_ar = ((t9224_g))(t45927_ar)
    t45929_ar = t9360_g(t45680_g)
    t45930_ar = ((t8574_g))(t9550_g)
    t45931_ar = (((t8548_g))(t45930_ar))(t45929_ar)
    t45932_ar = (((t8548_g))(t45931_ar))(t45928_ar)
    t45933_tp = (((t8548_g))(t45932_ar))(t45926_ar)
    t45934_tp = t5809_g("!m n. m < n ==> m DIV n = 0")
    t45935_ar = (t45934_tp, t45933_tp)
    t9927_g(t45935_ar)
end
# source arith.ml:1255:1222129
const t45936_g = let
    t45940_ar = t9477_g((t45937_a) -> begin
    @nospecialize t45937_a
        t45938_c = ((t6377_g))(t45937_a)
        t45939_ar = PCons(t45938_c, NIL)
    return t11320_g(t45939_ar)
end)
    t45941_ar = ((t11330_g))(PCons(t43863_g, PCons(t43859_g, PCons(t43749_g, NIL))))
    t45942_c = t5809_g("n * p:num")
    t45943_c = PCons(t45942_c, NIL)
    t45944_c = t5809_g("m:num")
    t45945_ar = PCons(t45944_c, t45943_c)
    t45946_ar = t6823_g(t45945_ar, t45523_g)
    t45947_ar = ((t9046_g))(t45946_ar)
    t45948_ar = t5809_g("m DIV (n * p) * p")
    t45949_ar = ((t9224_g))(t45948_ar)
    t45950_ar = t9360_g(t45776_g)
    t45951_ar = ((t8871_g))(t6323_g)
    t45952_ar = ((t11330_g))(PCons(t45531_g, PCons(t43829_g, NIL)))
    t45953_ar = t5809_g("n = 0")
    t45954_ar = t13728_g(t45953_ar)
    t45955_ar = ((t11330_g))(PCons(t45531_g, PCons(t43829_g, NIL)))
    t45956_ar = t5809_g("p = 0")
    t45957_ar = t13728_g(t45956_ar)
    t45958_ar = ((t8574_g))(t9225_g)
    t45959_ar = (((t8548_g))(t45958_ar))(t45957_ar)
    t45960_ar = (((t8548_g))(t45959_ar))(t45955_ar)
    t45961_ar = (((t8548_g))(t45960_ar))(t45954_ar)
    t45962_ar = (((t8548_g))(t45961_ar))(t45952_ar)
    t45963_ar = (((t8548_g))(t45962_ar))(t45951_ar)
    t45964_ar = (((t8548_g))(t45963_ar))(t45950_ar)
    t45965_ar = (((t8548_g))(t45964_ar))(t45949_ar)
    t45966_ar = (((t8548_g))(t45965_ar))(t45947_ar)
    t45967_ar = (((t8548_g))(t45966_ar))(t45941_ar)
    t45968_tp = (((t8548_g))(t45967_ar))(t45940_ar)
    t45969_tp = t5809_g("!m n p. (m MOD (n * p)) MOD n = m MOD n")
    t45970_ar = (t45969_tp, t45968_tp)
    t9927_g(t45970_ar)
end
# source arith.ml:1266:1222605
const t45971_g = let
    t45972_ar = t11320_g(PCons(t43798_g, PCons(t43185_g, NIL)))
    t45973_ar = ((t11330_g))(PCons(t43829_g, PCons(t43863_g, NIL)))
    t45974_c = t5809_g("1")
    t45975_c = PCons(t45974_c, NIL)
    t45976_c = t5809_g("n:num")
    t45977_c = PCons(t45976_c, t45975_c)
    t45978_c = t5809_g("m:num")
    t45979_ar = PCons(t45978_c, t45977_c)
    t45980_ar = t6823_g(t45979_ar, t45936_g)
    t45981_ar = ((t9046_g))(t45980_ar)
    t45982_ar = ((t11330_g))(PCons(t45531_g, NIL))
    t45983_ar = t5809_g("n = 0")
    t45984_ar = t13728_g(t45983_ar)
    t45985_ar = ((t8574_g))(t9225_g)
    t45986_ar = (((t8548_g))(t45985_ar))(t45984_ar)
    t45987_ar = (((t8548_g))(t45986_ar))(t45982_ar)
    t45988_ar = (((t8548_g))(t45987_ar))(t45981_ar)
    t45989_ar = (((t8548_g))(t45988_ar))(t45973_ar)
    t45990_tp = (((t8548_g))(t45989_ar))(t45972_ar)
    t45991_tp = t5809_g("!m n. (m MOD n) MOD n = m MOD n")
    t45992_ar = (t45991_tp, t45990_tp)
    t9927_g(t45992_ar)
end
# source arith.ml:1273:1222880
const t45993_g = let
    t45994_ar = ((t17434_g))(PCons(t45523_g, PCons(t44101_g, NIL)))
    t45995_ar = t9360_g(t45728_g)
    t45996_ar = ((t8574_g))(t9550_g)
    t45997_ar = (((t8548_g))(t45996_ar))(t45995_ar)
    t45998_tp = (((t8548_g))(t45997_ar))(t45994_ar)
    t45999_tp = t5809_g("!m n p. ~(n = 0) /\\ n <= p ==> (m MOD n) MOD p = m MOD n")
    t46000_ar = (t45999_tp, t45998_tp)
    t9927_g(t46000_ar)
end
# source arith.ml:1278:1223055
const t46001_g = let
    t46002_tp = t11388_g(PCons(t44918_g, PCons(t11723_g, PCons(t45936_g, NIL))))
    t46003_tp = t5809_g("!m n. EVEN n ==> m MOD n MOD 2 = m MOD 2")
    t46004_ar = (t46003_tp, t46002_tp)
    t9927_g(t46004_ar)
end
# source arith.ml:1282:1223182
const t46005_g = let
    t46006_c = ((t6377_g))(t45523_g)
    t46007_ar = PCons(t46006_c, NIL)
    t46008_ar = ((t11397_g))(t46007_ar)
    t46009_c = ((t6377_g))(t43842_g)
    t46010_ar = PCons(t46009_c, PCons(t43869_g, NIL))
    t46011_ar = t11320_g(t46010_ar)
    t46012_ar = t5809_g("a * b * c:num = b * a * c")
    t46013_c = (((t11484_g))(t43859_g))(t46012_ar)
    t46014_ar = PCons(t46013_c, NIL)
    t46015_ar = t11326_g(t46014_ar)
    t46016_ar = ((t11397_g))(PCons(t44521_g, PCons(t45523_g, NIL)))
    t46017_ar = t5809_g("m * (n MOD p)")
    t46018_ar = ((t9224_g))(t46017_ar)
    t46019_ar = t9360_g(t45680_g)
    t46020_ar = ((t11330_g))(PCons(t45527_g, PCons(t43829_g, NIL)))
    t46021_ar = t5809_g("p = 0")
    t46022_ar = t13728_g(t46021_ar)
    t46023_ar = ((t8574_g))(t9550_g)
    t46024_ar = (((t8548_g))(t46023_ar))(t46022_ar)
    t46025_ar = (((t8548_g))(t46024_ar))(t46020_ar)
    t46026_ar = (((t8548_g))(t46025_ar))(t46019_ar)
    t46027_ar = (((t8548_g))(t46026_ar))(t46018_ar)
    t46028_ar = (((t8548_g))(t46027_ar))(t46016_ar)
    t46029_ar = (((t8548_g))(t46028_ar))(t46015_ar)
    t46030_ar = (((t8548_g))(t46029_ar))(t46011_ar)
    t46031_tp = (((t8548_g))(t46030_ar))(t46008_ar)
    t46032_tp = t5809_g("!m n p. ~(m = 0) ==> ((m * n) DIV (m * p) = n DIV p)")
    t46033_ar = (t46032_tp, t46031_tp)
    t9927_g(t46033_ar)
end
# source arith.ml:1292:1223625
const t46034_g = let
    t46035_c = ((t6377_g))(t45523_g)
    t46036_ar = PCons(t46035_c, NIL)
    t46037_ar = ((t11397_g))(t46036_ar)
    t46038_c = ((t6377_g))(t43842_g)
    t46039_ar = PCons(t46038_c, PCons(t43869_g, NIL))
    t46040_ar = t11320_g(t46039_ar)
    t46041_ar = t5809_g("a * b * c:num = b * a * c")
    t46042_c = (((t11484_g))(t43859_g))(t46041_ar)
    t46043_ar = PCons(t46042_c, NIL)
    t46044_ar = t11326_g(t46043_ar)
    t46045_ar = ((t11397_g))(PCons(t44521_g, PCons(t45523_g, NIL)))
    t46046_ar = t5809_g("n DIV p")
    t46047_ar = ((t9224_g))(t46046_ar)
    t46048_ar = t9360_g(t45671_g)
    t46049_ar = ((t11330_g))(PCons(t45531_g, PCons(t43829_g, NIL)))
    t46050_ar = t5809_g("m = 0")
    t46051_ar = t13728_g(t46050_ar)
    t46052_ar = ((t11330_g))(PCons(t45531_g, PCons(t43829_g, NIL)))
    t46053_ar = t5809_g("p = 0")
    t46054_ar = t13728_g(t46053_ar)
    t46055_ar = ((t8574_g))(t9550_g)
    t46056_ar = (((t8548_g))(t46055_ar))(t46054_ar)
    t46057_ar = (((t8548_g))(t46056_ar))(t46052_ar)
    t46058_ar = (((t8548_g))(t46057_ar))(t46051_ar)
    t46059_ar = (((t8548_g))(t46058_ar))(t46049_ar)
    t46060_ar = (((t8548_g))(t46059_ar))(t46048_ar)
    t46061_ar = (((t8548_g))(t46060_ar))(t46047_ar)
    t46062_ar = (((t8548_g))(t46061_ar))(t46045_ar)
    t46063_ar = (((t8548_g))(t46062_ar))(t46044_ar)
    t46064_ar = (((t8548_g))(t46063_ar))(t46040_ar)
    t46065_tp = (((t8548_g))(t46064_ar))(t46037_ar)
    t46066_tp = t5809_g("!m n p. (m * n) MOD (m * p) = m * n MOD p")
    t46067_ar = (t46066_tp, t46065_tp)
    t9927_g(t46067_ar)
end
# source arith.ml:1303:1224125
const t46068_g = let
    t46069_c = ((t11330_g))(PCons(t43735_g, PCons(t43859_g, NIL)))
    t46070_c = PCons(t46069_c, NIL)
    t46071_c = ((t17434_g))(PCons(t45523_g, NIL))
    t46072_ar = PCons(t46071_c, t46070_c)
    t46074_ar = t5809_g("m = (m DIV n) * n + m MOD n")
    t46075_ar = (((t9575_g))(t46074_ar))((t46073_a) -> begin
    @nospecialize t46073_a
    return t11311_g(t5990_g, PCons(t46073_a, NIL))
end)
    t46076_ar = t5809_g("m DIV n")
    t46077_ar = ((t9224_g))(t46076_ar)
    t46078_ar = ((t11397_g))(PCons(t45727_g, NIL))
    t46079_ar = ((t11330_g))(PCons(t43829_g, NIL))
    t46080_ar = ((t8574_g))(t9225_g)
    t46081_ar = (((t8548_g))(t46080_ar))(t14101_g)
    t46082_ar = (((t8548_g))(t46081_ar))(t46079_ar)
    t46083_ar = (((t8548_g))(t46082_ar))(t9062_g)
    t46084_ar = (((t8548_g))(t46083_ar))(t9550_g)
    t46085_ar = (((t8548_g))(t46084_ar))(t46078_ar)
    t46086_ar = (((t8548_g))(t46085_ar))(t46077_ar)
    t46087_ar = (((t8548_g))(t46086_ar))(t46075_ar)
    t46088_tp = (((t8549_g))(t46087_ar))(t46072_ar)
    t46089_tp = t5809_g("!m n. (?q. m = n * q) <=> if n = 0 then (m = 0) else (m MOD n = 0)")
    t46090_ar = (t46089_tp, t46088_tp)
    t9927_g(t46090_ar)
end
# source arith.ml:1312:1224551
const t46091_g = let
    t46092_c = ((t6377_g))(t43813_g)
    t46093_c = PCons(t46092_c, PCons(t44000_g, NIL))
    t46094_ar = PCons(t44521_g, t46093_c)
    t46095_c = ((t11330_g))(t46094_ar)
    t46096_c = PCons(t46095_c, NIL)
    t46097_ar = ((t17434_g))(PCons(t45523_g, NIL))
    t46098_ar = t11388_g(PCons(t43842_g, PCons(t43833_g, PCons(t43829_g, PCons(t44387_g, NIL)))))
    t46099_c = ((t17434_g))(PCons(t45523_g, NIL))
    t46100_ar = PCons(t46099_c, PCons(t8567_g, NIL))
    t46101_ar = t5809_g("(b DIV a) * a + b MOD a")
    t46102_ar = ((t9224_g))(t46101_ar)
    t46103_ar = t9360_g(t44093_g)
    t46104_ar = (((t8548_g))(t46103_ar))(t46102_ar)
    t46105_ar = (((t8548_g))(t46104_ar))(t9267_g)
    t46106_ar = (((t8549_g))(t46105_ar))(t46100_ar)
    t46107_ar = (((t8548_g))(t46106_ar))(t46098_ar)
    t46108_c = (((t8548_g))(t46107_ar))(t46097_ar)
    t46109_ar = PCons(t46108_c, t46096_c)
    t46110_ar = t5809_g("a * n < a * (b DIV a + 1)")
    t46111_ar = (((t9575_g))(t46110_ar))(t9046_g)
    t46112_c = (((t8549_g))(t46111_ar))(t46109_ar)
    t46113_c = PCons(t46112_c, NIL)
    t46114_ar = ((t11330_g))(PCons(t45841_g, PCons(t44495_g, NIL)))
    t46115_ar = t5809_g("a * (b DIV a)")
    t46116_ar = ((t9224_g))(t46115_ar)
    t46117_ar = t9360_g(t44077_g)
    t46118_ar = (((t8548_g))(t46117_ar))(t46116_ar)
    t46119_c = (((t8548_g))(t46118_ar))(t46114_ar)
    t46120_ar = PCons(t46119_c, t46113_c)
    t46121_ar = ((t8574_g))(t9550_g)
    t46122_ar = (((t8548_g))(t46121_ar))(t9062_g)
    t46123_ar = (((t8548_g))(t46122_ar))(t9020_g)
    t46124_tp = (((t8549_g))(t46123_ar))(t46120_ar)
    t46125_tp = t5809_g("!a b n. ~(a = 0) ==> (n <= b DIV a <=> a * n <= b)")
    t46126_ar = (t46125_tp, t46124_tp)
    t9927_g(t46126_ar)
end
# source arith.ml:1324:1225166
const t46127_g = let
    t46128_c = ((t6377_g))(t44179_g)
    t46129_ar = PCons(t46128_c, PCons(t46091_g, NIL))
    t46130_tp = t11388_g(t46129_ar)
    t46131_tp = t5809_g("!a b n. ~(a = 0) ==> (b DIV a < n <=> b < a * n)")
    t46132_ar = (t46131_tp, t46130_tp)
    t9927_g(t46132_ar)
end
# source arith.ml:1328:1225283
const t46133_g = let
    t46134_ar = t11320_g(PCons(t44202_g, PCons(t44179_g, PCons(t43813_g, NIL))))
    t46135_ar = ((t11397_g))(PCons(t46091_g, NIL))
    t46136_c = ((t6377_g))(t43994_g)
    t46137_ar = PCons(t46136_c, NIL)
    t46138_ar = (((t301_g))(t5990_g))(t5977_g)
    t46139_ar = t11311_g(t46138_ar, t46137_ar)
    t46140_c = ((t6377_g))(t44202_g)
    t46141_ar = PCons(t46140_c, NIL)
    t46142_ar = t11326_g(t46141_ar)
    t46143_ar = ((t8574_g))(t9550_g)
    t46144_ar = (((t8548_g))(t46143_ar))(t46142_ar)
    t46145_ar = (((t8548_g))(t46144_ar))(t46139_ar)
    t46146_ar = (((t8548_g))(t46145_ar))(t46135_ar)
    t46147_tp = (((t8548_g))(t46146_ar))(t46134_ar)
    t46148_tp = t5809_g("!a b n. ~(a = 0) ==> (b DIV a <= n <=> b < a * (n + 1))")
    t46149_ar = (t46148_tp, t46147_tp)
    t9927_g(t46149_ar)
end
# source arith.ml:1334:1225560
const t46150_g = let
    t46151_c = ((t6377_g))(t44179_g)
    t46152_ar = PCons(t46151_c, PCons(t46133_g, NIL))
    t46153_tp = t11388_g(t46152_ar)
    t46154_tp = t5809_g("!a b n. ~(a = 0) ==> (n < b DIV a <=> a * (n + 1) <= b)")
    t46155_ar = (t46154_tp, t46153_tp)
    t9927_g(t46155_ar)
end
# source arith.ml:1338:1225684
const t46156_g = let
    t46157_ar = t17435_g(PCons(t44363_g, PCons(t44239_g, PCons(t44093_g, NIL))))
    t46158_ar = t11388_g(PCons(t46133_g, PCons(t43842_g, PCons(t43829_g, NIL))))
    t46159_tp = (((t8548_g))(t46158_ar))(t46157_ar)
    t46160_tp = t5809_g("!a b n. ~(a = 0) /\\ b <= a * n ==> b DIV a <= n")
    t46161_ar = (t46160_tp, t46159_tp)
    t9927_g(t46161_ar)
end
# source arith.ml:1343:1225859
const t46162_g = let
    t46163_ar = ((t17434_g))(PCons(t44077_g, NIL))
    t46164_ar = ((t11397_g))(PCons(t46091_g, NIL))
    t46165_ar = t5809_g("(!k:num. k <= a ==> k <= b) ==> a <= b")
    t46166_ar = t17440_g(PCons(t44027_g, NIL), t46165_ar)
    t46167_ar = t9360_g(t46166_ar)
    t46168_ar = ((t11330_g))(PCons(t45527_g, PCons(t44027_g, NIL)))
    t46169_ar = t5809_g("p = 0")
    t46170_ar = t13728_g(t46169_ar)
    t46171_ar = ((t8574_g))(t9550_g)
    t46172_ar = (((t8548_g))(t46171_ar))(t46170_ar)
    t46173_ar = (((t8548_g))(t46172_ar))(t46168_ar)
    t46174_ar = (((t8548_g))(t46173_ar))(t46167_ar)
    t46175_ar = (((t8548_g))(t46174_ar))(t46164_ar)
    t46176_tp = (((t8548_g))(t46175_ar))(t46163_ar)
    t46177_tp = t5809_g("!m n p. m <= n ==> m DIV p <= n DIV p")
    t46178_ar = (t46177_tp, t46176_tp)
    t9927_g(t46178_ar)
end
# source arith.ml:1350:1226153
const t46179_g = let
    t46180_ar = ((t17434_g))(PCons(t44027_g, PCons(t44077_g, PCons(t44400_g, PCons(t43739_g, NIL)))))
    t46181_ar = ((t11397_g))(PCons(t46091_g, PCons(t43842_g, PCons(t43829_g, NIL))))
    t46182_ar = t5809_g("(!k:num. k <= a ==> k + 1 <= b) ==> a < b")
    t46183_ar = t17440_g(PCons(t43813_g, PCons(t43994_g, PCons(t44027_g, NIL))), t46182_ar)
    t46184_ar = t9360_g(t46183_ar)
    t46185_ar = ((t8574_g))(t9550_g)
    t46186_ar = (((t8548_g))(t46185_ar))(t46184_ar)
    t46187_ar = (((t8548_g))(t46186_ar))(t46181_ar)
    t46188_tp = (((t8548_g))(t46187_ar))(t46180_ar)
    t46189_tp = t5809_g("!m n p. ~(p = 0) /\\ m + p <= n ==> m DIV p < n DIV p")
    t46190_ar = (t46189_tp, t46188_tp)
    t9927_g(t46190_ar)
end
# source arith.ml:1357:1226478
const t46191_g = let
    t46192_ar = ((t11330_g))(PCons(t43829_g, PCons(t43735_g, NIL)))
    t46193_ar = t5809_g("m:num")
    t46194_ar = ((t9224_g))(t46193_ar)
    t46195_ar = t9360_g(t45680_g)
    t46196_ar = (((t8548_g))(t46195_ar))(t46194_ar)
    t46197_c = (((t8548_g))(t46196_ar))(t46192_ar)
    t46198_c = PCons(t46197_c, NIL)
    t46199_ar = ((t11397_g))(PCons(t43829_g, PCons(t43735_g, PCons(t45523_g, NIL))))
    t46200_ar = t8160_g(t45523_g)
    t46201_ar = t5809_g("m:num")
    t46202_ar = ((t6794_g))(t46201_ar)
    t46203_ar = (((t301_g))(t8981_g))(t6550_g)
    t46204_ar = (((t301_g))(t46203_ar))(t46202_ar)
    t46205_ar = (((t301_g))(t46204_ar))(t46200_ar)
    t46206_ar = ((t8739_g))(t46205_ar)
    t46207_c = (((t8548_g))(t46206_ar))(t46199_ar)
    t46208_ar = PCons(t46207_c, t46198_c)
    t46209_ar = (((t8551_g))(t9550_g))(t9062_g)
    t46210_ar = ((t8574_g))(t46209_ar)
    t46211_tp = (((t8549_g))(t46210_ar))(t46208_ar)
    t46212_tp = t5809_g("!m n. ~(n = 0) ==> ((m DIV n = 0) <=> m < n)")
    t46213_ar = (t46212_tp, t46211_tp)
    t9927_g(t46213_ar)
end
# source arith.ml:1365:1226831
const t46214_g = let
    t46216_ar = t9477_g((t46215_a) -> begin
    @nospecialize t46215_a
    return ((t36797_g))(PCons(t46215_a, PCons(t46191_g, PCons(t45543_g, NIL))))
end)
    t46217_ar = ((t8574_g))(t9225_g)
    t46218_tp = (((t8548_g))(t46217_ar))(t46216_ar)
    t46219_tp = t5809_g("!m n. ~(n = 0) ==> (m MOD n) DIV n = 0")
    t46220_ar = (t46219_tp, t46218_tp)
    t9927_g(t46220_ar)
end
# source arith.ml:1370:1226993
const t46221_g = let
    t46222_c = ((t6550_g))(t43982_g)
    t46223_c = PCons(t46222_c, NIL)
    t46224_ar = PCons(t44179_g, t46223_c)
    t46225_ar = ((t17434_g))(t46224_ar)
    t46226_ar = ((t11397_g))(PCons(t43735_g, PCons(t43859_g, NIL)))
    t46227_ar = t9360_g(t45671_g)
    t46228_ar = (((t8548_g))(t46227_ar))(t46226_ar)
    t46229_c = (((t8548_g))(t46228_ar))(t46225_ar)
    t46230_c = PCons(t46229_c, NIL)
    t46231_ar = t17435_g(NIL)
    t46232_ar = ((t11397_g))(PCons(t43829_g, PCons(t43735_g, PCons(t45523_g, NIL))))
    t46233_ar = t8160_g(t45523_g)
    t46234_ar = t5809_g("m:num")
    t46235_ar = ((t6794_g))(t46234_ar)
    t46236_ar = (((t301_g))(t8981_g))(t6550_g)
    t46237_ar = (((t301_g))(t46236_ar))(t46235_ar)
    t46238_ar = (((t301_g))(t46237_ar))(t46233_ar)
    t46239_ar = ((t8739_g))(t46238_ar)
    t46240_ar = (((t8548_g))(t46239_ar))(t46232_ar)
    t46241_c = (((t8548_g))(t46240_ar))(t46231_ar)
    t46242_ar = PCons(t46241_c, t46230_c)
    t46243_ar = (((t8551_g))(t9550_g))(t9062_g)
    t46244_ar = ((t8574_g))(t46243_ar)
    t46245_ar = ((t11330_g))(PCons(t43829_g, PCons(t45531_g, NIL)))
    t46246_ar = t5809_g("n = 0")
    t46247_ar = t13728_g(t46246_ar)
    t46248_ar = ((t8574_g))(t9225_g)
    t46249_ar = (((t8548_g))(t46248_ar))(t46247_ar)
    t46250_ar = (((t8548_g))(t46249_ar))(t46245_ar)
    t46251_ar = (((t8548_g))(t46250_ar))(t46244_ar)
    t46252_tp = (((t8549_g))(t46251_ar))(t46242_ar)
    t46253_tp = t5809_g("!m n. (m MOD n = 0) <=> ?q. m = q * n")
    t46254_ar = (t46253_tp, t46252_tp)
    t9927_g(t46254_ar)
end
# source arith.ml:1380:1227461
const t46255_g = let
    t46256_c = ((t6377_g))(t43798_g)
    t46257_ar = PCons(t46256_c, NIL)
    t46258_ar = ((t11330_g))(t46257_ar)
    t46259_c = ((t6377_g))(t44179_g)
    t46260_ar = PCons(t46259_c, PCons(t43798_g, PCons(t43982_g, NIL)))
    t46261_ar = t11320_g(t46260_ar)
    t46262_ar = ((t11330_g))(PCons(t44541_g, NIL))
    t46263_ar = ((t6609_g))(t43829_g)
    t46264_ar = t366_g(2, t46263_ar)
    t46265_c = ((t6377_g))(t46264_ar)
    t46266_ar = PCons(t46265_c, NIL)
    t46267_ar = t11311_g(t5990_g, t46266_ar)
    t46268_ar = ((t11397_g))(PCons(t46127_g, NIL))
    t46269_ar = t9360_g(t44039_g)
    t46270_ar = ((t11330_g))(PCons(t45527_g, NIL))
    t46271_ar = t5809_g("n = 0")
    t46272_ar = t13728_g(t46271_ar)
    t46273_ar = ((t11330_g))(PCons(t45923_g, NIL))
    t46274_ar = t5809_g("n = 1")
    t46275_ar = t13728_g(t46274_ar)
    t46276_ar = ((t11330_g))(PCons(t45706_g, NIL))
    t46277_ar = t5809_g("m = 0")
    t46278_ar = t13728_g(t46277_ar)
    t46279_ar = ((t8574_g))(t9225_g)
    t46280_ar = (((t8548_g))(t46279_ar))(t46278_ar)
    t46281_ar = (((t8548_g))(t46280_ar))(t46276_ar)
    t46282_ar = (((t8548_g))(t46281_ar))(t46275_ar)
    t46283_ar = (((t8548_g))(t46282_ar))(t46273_ar)
    t46284_ar = (((t8548_g))(t46283_ar))(t46272_ar)
    t46285_ar = (((t8548_g))(t46284_ar))(t46270_ar)
    t46286_ar = (((t8548_g))(t46285_ar))(t46269_ar)
    t46287_ar = (((t8548_g))(t46286_ar))(t46268_ar)
    t46288_ar = (((t8548_g))(t46287_ar))(t46267_ar)
    t46289_ar = (((t8548_g))(t46288_ar))(t46262_ar)
    t46290_ar = (((t8548_g))(t46289_ar))(t46261_ar)
    t46291_tp = (((t8548_g))(t46290_ar))(t46258_ar)
    t46292_tp = t5809_g("!m n. m DIV n = m <=> m = 0 \\/ n = 1")
    t46293_ar = (t46292_tp, t46291_tp)
    t9927_g(t46293_ar)
end
# source arith.ml:1390:1227963
const t46294_g = let
    t46295_ar = t17435_g(PCons(t43829_g, NIL))
    t46296_ar = t11388_g(PCons(t46221_g, NIL))
    t46297_tp = (((t8548_g))(t46296_ar))(t46295_ar)
    t46298_tp = t5809_g("!n. n MOD n = 0")
    t46299_ar = (t46298_tp, t46297_tp)
    t9927_g(t46299_ar)
end
# source arith.ml:1394:1228059
const t46300_g = let
    t46301_ar = t17435_g(PCons(t43833_g, NIL))
    t46302_ar = t11320_g(PCons(t44918_g, PCons(t46221_g, NIL)))
    t46303_tp = (((t8548_g))(t46302_ar))(t46301_ar)
    t46304_tp = t5809_g("!n. EVEN(n) <=> n MOD 2 = 0")
    t46305_ar = (t46304_tp, t46303_tp)
    t9927_g(t46305_ar)
end
# source arith.ml:1398:1228179
const t46306_g = let
    t46307_ar = t17435_g(PCons(t43185_g, NIL))
    t46308_ar = t11320_g(PCons(t43805_g, PCons(t43798_g, PCons(t43984_g, NIL))))
    t46309_tp = t5809_g("n:num")
    t46310_tp = t5809_g("n MOD 2")
    t46311_ar = (t46310_tp, t46309_tp)
    t46312_ar = ((t9106_g))(t46311_ar)
    t46313_c = t11388_g(PCons(t45523_g, PCons(t43805_g, PCons(t43185_g, NIL))))
    t46314_ar = PCons(t46313_c, PCons(t8567_g, NIL))
    t46315_ar = t5809_g("n MOD 2 < 2")
    t46316_ar = (((t9575_g))(t46315_ar))(t9046_g)
    t46317_c = ((t6377_g))(t44758_g)
    t46318_ar = PCons(t46317_c, PCons(t46300_g, NIL))
    t46319_ar = t11320_g(t46318_ar)
    t46320_ar = (((t8548_g))(t9225_g))(t46319_ar)
    t46321_ar = (((t8548_g))(t46320_ar))(t46316_ar)
    t46322_ar = (((t8549_g))(t46321_ar))(t46314_ar)
    t46323_ar = (((t8548_g))(t46322_ar))(t46312_ar)
    t46324_ar = (((t8548_g))(t46323_ar))(t46308_ar)
    t46325_tp = (((t8548_g))(t46324_ar))(t46307_ar)
    t46326_tp = t5809_g("!n. ODD(n) <=> n MOD 2 = 1")
    t46327_ar = (t46326_tp, t46325_tp)
    t9927_g(t46327_ar)
end
# source arith.ml:1406:1228473
const t46328_g = let
    t46329_tp = t17435_g(PCons(t46300_g, PCons(t46306_g, PCons(t44763_g, NIL))))
    t46330_tp = t5809_g("!n. n MOD 2 = if EVEN n then 0 else 1")
    t46331_ar = (t46330_tp, t46329_tp)
    t9927_g(t46331_ar)
end
# source arith.ml:1410:1228584
const t46332_g = let
    t46333_ar = ((t11397_g))(PCons(t46001_g, NIL))
    t46334_ar = t11320_g(PCons(t46300_g, NIL))
    t46335_ar = ((t8574_g))(t9550_g)
    t46336_ar = (((t8548_g))(t46335_ar))(t46334_ar)
    t46337_tp = (((t8548_g))(t46336_ar))(t46333_ar)
    t46338_tp = t5809_g("!m n. EVEN n ==> (EVEN(m MOD n) <=> EVEN m)")
    t46339_ar = (t46338_tp, t46337_tp)
    t9927_g(t46339_ar)
end
# source arith.ml:1415:1228741
const t46340_g = let
    t46341_c = ((t6377_g))(t44758_g)
    t46342_ar = PCons(t46341_c, PCons(t46332_g, NIL))
    t46343_tp = t11388_g(t46342_ar)
    t46344_tp = t5809_g("!m n. EVEN n ==> (ODD(m MOD n) <=> ODD m)")
    t46345_ar = (t46344_tp, t46343_tp)
    t9927_g(t46345_ar)
end
# source arith.ml:1419:1228858
const t46346_g = let
    t46347_ar = t11388_g(PCons(t45726_g, PCons(t43805_g, PCons(t43185_g, NIL))))
    t46348_ar = (((t301_g))(t5977_g))(t6261_g)
    t46349_ar = t11311_g(t46348_ar, PCons(t43833_g, NIL))
    t46350_tp = (((t8548_g))(t46349_ar))(t46347_ar)
    t46351_tp = t5809_g("(!n. (2 * n) DIV 2 = n) /\\ (!n. (n * 2) DIV 2 = n)")
    t46352_ar = (t46351_tp, t46350_tp)
    t9927_g(t46352_ar)
end
# source arith.ml:1424:1229041
const t46353_g = let
    t46354_ar = t11320_g(PCons(t43833_g, NIL))
    t46355_ar = t11388_g(PCons(t44918_g, PCons(t11723_g, PCons(t46346_g, NIL))))
    t46356_tp = (((t8548_g))(t46355_ar))(t46354_ar)
    t46357_tp = t5809_g("(!n. EVEN n ==> 2 * n DIV 2 = n) /\\\n   (!n. EVEN n ==> n DIV 2 * 2 = n)")
    t46358_ar = (t46357_tp, t46356_tp)
    t9927_g(t46358_ar)
end
# source arith.ml:1430:1229233
const t46359_g = let
    t46360_ar = ((t11397_g))(PCons(t45523_g, NIL))
    t46361_ar = t11326_g(PCons(t43739_g, NIL))
    t46362_ar = t11320_g(PCons(t43869_g, NIL))
    t46363_c = ((t6377_g))(t43842_g)
    t46364_c = PCons(t46363_c, NIL)
    t46365_c = ((t6377_g))(t43854_g)
    t46366_ar = PCons(t46365_c, t46364_c)
    t46367_ar = t11320_g(t46366_ar)
    t46368_ar = t5809_g("m * p DIV n")
    t46369_ar = ((t9224_g))(t46368_ar)
    t46370_ar = t9360_g(t45776_g)
    t46371_ar = ((t8871_g))(t6323_g)
    t46372_ar = ((t11330_g))(PCons(t45531_g, NIL))
    t46373_ar = t5809_g("n = 0")
    t46374_ar = t13728_g(t46373_ar)
    t46375_ar = ((t8574_g))(t9225_g)
    t46376_ar = (((t8548_g))(t46375_ar))(t46374_ar)
    t46377_ar = (((t8548_g))(t46376_ar))(t46372_ar)
    t46378_ar = (((t8548_g))(t46377_ar))(t46371_ar)
    t46379_ar = (((t8548_g))(t46378_ar))(t46370_ar)
    t46380_ar = (((t8548_g))(t46379_ar))(t46369_ar)
    t46381_ar = (((t8548_g))(t46380_ar))(t46367_ar)
    t46382_ar = (((t8548_g))(t46381_ar))(t46362_ar)
    t46383_ar = (((t8548_g))(t46382_ar))(t9295_g)
    t46384_ar = (((t8548_g))(t46383_ar))(t46361_ar)
    t46385_tp = (((t8548_g))(t46384_ar))(t46360_ar)
    t46386_tp = t5809_g("!m n p. (m * (p MOD n)) MOD n = (m * p) MOD n")
    t46387_ar = (t46386_tp, t46385_tp)
    t9927_g(t46387_ar)
end
# source arith.ml:1438:1229640
const t46388_g = let
    t46389_ar = t11388_g(PCons(t46359_g, NIL))
    t46390_ar = t11326_g(PCons(t43833_g, NIL))
    t46391_tp = (((t8548_g))(t46390_ar))(t46389_ar)
    t46392_tp = t5809_g("!m n p. ((m MOD n) * p) MOD n = (m * p) MOD n")
    t46393_ar = (t46392_tp, t46391_tp)
    t9927_g(t46393_ar)
end
# source arith.ml:1442:1229779
const t46394_g = let
    t46395_tp = t11388_g(PCons(t46359_g, PCons(t46388_g, NIL)))
    t46396_tp = t5809_g("!m n p. ((m MOD n) * (p MOD n)) MOD n = (m * p) MOD n")
    t46397_ar = (t46396_tp, t46395_tp)
    t9927_g(t46397_ar)
end
# source arith.ml:1446:1229909
const t46398_g = let
    t46399_ar = ((t11397_g))(PCons(t46359_g, NIL))
    t46400_c = ((t11330_g))(NIL)
    t46401_c = PCons(t46400_c, NIL)
    t46402_ar = PCons(t8567_g, t46401_c)
    t46403_ar = t5809_g("(m * ((m MOD n) EXP p) MOD n) MOD n")
    t46404_ar = ((t9224_g))(t46403_ar)
    t46405_ar = t9360_g(t11477_g)
    t46406_ar = ((t11397_g))(PCons(t46388_g, NIL))
    t46407_ar = ((t11330_g))(PCons(t43914_g, NIL))
    t46408_tp = t5809_g("p:num")
    t46409_tp = t5809_g("p:num")
    t46410_ar = (t46409_tp, t46408_tp)
    t46411_ar = ((t9106_g))(t46410_ar)
    t46412_ar = ((t11330_g))(PCons(t45531_g, NIL))
    t46413_ar = t5809_g("n = 0")
    t46414_ar = t13728_g(t46413_ar)
    t46415_ar = ((t8574_g))(t9225_g)
    t46416_ar = (((t8548_g))(t46415_ar))(t46414_ar)
    t46417_ar = (((t8548_g))(t46416_ar))(t46412_ar)
    t46418_ar = (((t8548_g))(t46417_ar))(t46411_ar)
    t46419_ar = (((t8548_g))(t46418_ar))(t43188_g)
    t46420_ar = (((t8548_g))(t46419_ar))(t46407_ar)
    t46421_ar = (((t8548_g))(t46420_ar))(t46406_ar)
    t46422_ar = (((t8548_g))(t46421_ar))(t46405_ar)
    t46423_ar = (((t8548_g))(t46422_ar))(t46404_ar)
    t46424_ar = (((t8548_g))(t46423_ar))(t9267_g)
    t46425_ar = (((t8549_g))(t46424_ar))(t46402_ar)
    t46426_tp = (((t8548_g))(t46425_ar))(t46399_ar)
    t46427_tp = t5809_g("!m n p. ((m MOD n) EXP p) MOD n = (m EXP p) MOD n")
    t46428_ar = (t46427_tp, t46426_tp)
    t9927_g(t46428_ar)
end
# source arith.ml:1456:1230349
const t46429_g = let
    t46430_c = ((t6377_g))(t43744_g)
    t46431_c = PCons(t46430_c, PCons(t43759_g, PCons(t45523_g, NIL)))
    t46432_ar = PCons(t43848_g, t46431_c)
    t46433_ar = ((t11397_g))(t46432_ar)
    t46434_ar = t5809_g("m + p DIV n")
    t46435_ar = ((t9224_g))(t46434_ar)
    t46436_ar = t9360_g(t45671_g)
    t46437_ar = ((t11330_g))(PCons(t43829_g, PCons(t43735_g, NIL)))
    t46438_ar = t5809_g("n = 0")
    t46439_ar = t13728_g(t46438_ar)
    t46440_c = ((t8574_g))(t9225_g)
    t46441_c = PCons(t46440_c, NIL)
    t46442_c = t11388_g(PCons(t43859_g, PCons(t43749_g, NIL)))
    t46443_ar = PCons(t46442_c, t46441_c)
    t46444_ar = t5809_g("(p ==> q) /\\ p ==> p /\\ q")
    t46445_ar = ((t14044_g))(t46444_ar)
    t46446_ar = t9360_g(t46445_ar)
    t46447_ar = (((t8548_g))(t46446_ar))(t9267_g)
    t46448_ar = (((t8549_g))(t46447_ar))(t46443_ar)
    t46449_ar = (((t8548_g))(t46448_ar))(t46439_ar)
    t46450_ar = (((t8548_g))(t46449_ar))(t46437_ar)
    t46451_ar = (((t8548_g))(t46450_ar))(t46436_ar)
    t46452_ar = (((t8548_g))(t46451_ar))(t46435_ar)
    t46453_tp = (((t8548_g))(t46452_ar))(t46433_ar)
    t46454_tp = t5809_g("(!m n p. (m * n + p) MOD n = p MOD n) /\\\n   (!m n p. (n * m + p) MOD n = p MOD n) /\\\n   (!m n p. (p + m * n) MOD n = p MOD n) /\\\n   (!m n p. (p + n * m) MOD n = p MOD n)")
    t46455_ar = (t46454_tp, t46453_tp)
    t9927_g(t46455_ar)
end
# source arith.ml:1467:1230885
const t46456_g = let
    t46457_ar = ((t17434_g))(PCons(t45523_g, NIL))
    t46458_c = ((t6377_g))(t43744_g)
    t46459_c = PCons(t46458_c, NIL)
    t46460_ar = PCons(t43848_g, t46459_c)
    t46461_ar = t11320_g(t46460_ar)
    t46462_ar = t5809_g("b MOD n")
    t46463_ar = ((t9224_g))(t46462_ar)
    t46464_ar = t9360_g(t45680_g)
    t46465_c = ((t8574_g))(t9550_g)
    t46466_c = PCons(t46465_c, NIL)
    t46467_c = t11388_g(PCons(t43859_g, PCons(t43749_g, NIL)))
    t46468_ar = PCons(t46467_c, t46466_c)
    t46469_ar = t5809_g("(p ==> q) /\\ p ==> p /\\ q")
    t46470_ar = ((t14044_g))(t46469_ar)
    t46471_ar = t9360_g(t46470_ar)
    t46472_ar = (((t8548_g))(t46471_ar))(t9267_g)
    t46473_ar = (((t8549_g))(t46472_ar))(t46468_ar)
    t46474_ar = (((t8548_g))(t46473_ar))(t46464_ar)
    t46475_ar = (((t8548_g))(t46474_ar))(t46463_ar)
    t46476_ar = (((t8548_g))(t46475_ar))(t46461_ar)
    t46477_tp = (((t8548_g))(t46476_ar))(t46457_ar)
    t46478_tp = t5809_g("(!a b n. ~(n = 0) ==> (a * n + b) DIV n = a + b DIV n) /\\\n   (!a b n. ~(n = 0) ==> (n * a + b) DIV n = a + b DIV n) /\\\n   (!a b n. ~(n = 0) ==> (b + a * n) DIV n = b DIV n + a) /\\\n   (!a b n. ~(n = 0) ==> (b + n * a) DIV n = b DIV n + a)")
    t46479_ar = (t46478_tp, t46477_tp)
    t9927_g(t46479_ar)
end
# source arith.ml:1478:1231414
const t46480_g = let
    t46481_ar = ((t11397_g))(PCons(t45523_g, NIL))
    t46482_ar = t5809_g("(a + b) + (c + d) = (c + a) + (d + b)")
    t46483_c = (((t11484_g))(t43749_g))(t46482_ar)
    t46484_ar = PCons(t46483_c, NIL)
    t46485_ar = t11326_g(t46484_ar)
    t46486_ar = t11320_g(PCons(t43848_g, NIL))
    t46487_ar = t5809_g("a DIV n + b DIV n")
    t46488_ar = ((t9224_g))(t46487_ar)
    t46489_ar = t9360_g(t45776_g)
    t46490_ar = ((t8871_g))(t6323_g)
    t46491_ar = ((t11330_g))(PCons(t45531_g, NIL))
    t46492_ar = t5809_g("n = 0")
    t46493_ar = t13728_g(t46492_ar)
    t46494_ar = ((t8574_g))(t9225_g)
    t46495_ar = (((t8548_g))(t46494_ar))(t46493_ar)
    t46496_ar = (((t8548_g))(t46495_ar))(t46491_ar)
    t46497_ar = (((t8548_g))(t46496_ar))(t46490_ar)
    t46498_ar = (((t8548_g))(t46497_ar))(t46489_ar)
    t46499_ar = (((t8548_g))(t46498_ar))(t46488_ar)
    t46500_ar = (((t8548_g))(t46499_ar))(t46486_ar)
    t46501_ar = (((t8548_g))(t46500_ar))(t46485_ar)
    t46502_ar = (((t8548_g))(t46501_ar))(t8975_g)
    t46503_tp = (((t8548_g))(t46502_ar))(t46481_ar)
    t46504_tp = t5809_g("!a b n. (a MOD n + b MOD n) MOD n = (a + b) MOD n")
    t46505_ar = (t46504_tp, t46503_tp)
    t9927_g(t46505_ar)
end
# source arith.ml:1487:1231818
const t46506_g = let
    t46507_ar = t11320_g(PCons(t11470_g, NIL))
    t46508_ar = ((t11330_g))(PCons(t43764_g, PCons(t43759_g, PCons(t43887_g, NIL))))
    t46512_ar = t9477_g((t46509_a) -> begin
    @nospecialize t46509_a
        t46510_ar = ((t9046_g))(t46509_a)
        t46511_ar = (((t8548_g))(t9062_g))(t9020_g)
    return (((t8548_g))(t46511_ar))(t46510_ar)
end)
    t46513_c = ((t6377_g))(t43848_g)
    t46514_ar = PCons(t46513_c, NIL)
    t46515_ar = t11320_g(t46514_ar)
    t46516_ar = t5809_g("(a + b) + c + d = (a + c) + (b + d)")
    t46517_c = (((t11484_g))(t43749_g))(t46516_ar)
    t46518_ar = PCons(t46517_c, NIL)
    t46519_ar = t11326_g(t46518_ar)
    t46522_ar = t9477_g((t46520_a) -> begin
    @nospecialize t46520_a
        t46521_ar = (((t431_g))(2))(t5990_g)
    return t11311_g(t46521_ar, PCons(t46520_a, NIL))
end)
    t46529_ar = t9477_g((t46523_a) -> begin
    @nospecialize t46523_a
    return t9477_g((t46524_a) -> begin
    @nospecialize t46524_a
            t46525_ar = t5809_g("(+)")
            t46526_tp = (((t5853_g))(t46525_ar))(t46524_a)
            t46527_ar = (t46526_tp, t46523_a)
            t46528_ar = MK_COMB(t46527_ar)
    return ((t9046_g))(t46528_ar)
end)
end)
    t46540_ar = t9477_g((t46530_a) -> begin
    @nospecialize t46530_a
        t46531_c = t5809_g("b:num")
        t46532_c = PCons(t46531_c, NIL)
        t46533_c = t5809_g("a:num")
        t46534_c = PCons(t46533_c, t46532_c)
        t46535_c = t5809_g("a + b:num")
        t46536_ar = PCons(t46535_c, t46534_c)
        t46537_ar = (((t289_g))(t6794_g))(t46530_a)
        t46538_ar = (((t301_g))(t9046_g))(t6550_g)
        t46539_ar = (((t301_g))(t46538_ar))(t46537_ar)
    return t8592_g(t46539_ar, t46536_ar)
end)
    t46541_ar = t8160_g(t45523_g)
    t46542_ar = (((t301_g))(t9046_g))(t46541_ar)
    t46543_ar = ((t8739_g))(t46542_ar)
    t46544_ar = ((t8574_g))(t9550_g)
    t46545_ar = (((t8548_g))(t46544_ar))(t46543_ar)
    t46546_ar = (((t8548_g))(t46545_ar))(t46540_ar)
    t46547_ar = (((t8548_g))(t46546_ar))(t46529_ar)
    t46548_ar = (((t8548_g))(t46547_ar))(t46522_ar)
    t46549_ar = (((t8548_g))(t46548_ar))(t46519_ar)
    t46550_ar = (((t8548_g))(t46549_ar))(t46515_ar)
    t46551_ar = (((t8548_g))(t46550_ar))(t46512_ar)
    t46552_ar = (((t8548_g))(t46551_ar))(t46508_ar)
    t46553_tp = (((t8548_g))(t46552_ar))(t46507_ar)
    t46554_tp = t5809_g("!a b n. ~(n = 0)\n           ==> (((a + b) MOD n = a MOD n + b MOD n) <=>\n                ((a + b) DIV n = a DIV n + b DIV n))")
    t46555_ar = (t46554_tp, t46553_tp)
    t9927_g(t46555_ar)
end
# source arith.ml:1503:1232600
const t46556_g = let
    t46557_tp = t17435_g(PCons(t45531_g, PCons(t45739_g, PCons(t46480_g, NIL))))
    t46558_tp = t5809_g("!n x y. (x + y) MOD n = x MOD n + y MOD n <=>\n           n = 0 \\/ x MOD n + y MOD n < n")
    t46559_ar = (t46558_tp, t46557_tp)
    t9927_g(t46559_ar)
end
# source arith.ml:1508:1232771
const t46560_g = let
    t46561_tp = ((t40967_g))(PCons(t45527_g, PCons(t43735_g, PCons(t46506_g, PCons(t46556_g, NIL)))))
    t46562_tp = t5809_g("!n x y. (x + y) DIV n = x DIV n + y DIV n <=>\n           n = 0 \\/ x MOD n + y MOD n < n")
    t46563_ar = (t46562_tp, t46561_tp)
    t9927_g(t46563_ar)
end
# source arith.ml:1513:1232955
const t46564_g = let
    t46565_tp = t11388_g(PCons(t46560_g, NIL))
    t46566_tp = t5809_g("!n x y. x MOD n + y MOD n < n ==> (x + y) DIV n = x DIV n + y DIV n")
    t46567_ar = (t46566_tp, t46565_tp)
    t9927_g(t46567_ar)
end
# source arith.ml:1517:1233081
const t46568_g = let
    t46569_tp = t11388_g(PCons(t46556_g, NIL))
    t46570_tp = t5809_g("!n x y. x MOD n + y MOD n < n ==> (x + y) MOD n = x MOD n + y MOD n")
    t46571_ar = (t46570_tp, t46569_tp)
    t9927_g(t46571_ar)
end
# source arith.ml:1521:1233207
const t46572_g = let
    t46573_ar = t11320_g(PCons(t44023_g, NIL))
    t46574_tp = t5809_g("n:num")
    t46575_tp = t5809_g("n:num")
    t46576_ar = (t46575_tp, t46574_tp)
    t46577_ar = ((t9106_g))(t46576_ar)
    t46578_ar = ((t8710_g))(t9046_g)
    t46579_ar = t11320_g(PCons(t43735_g, PCons(t43829_g, NIL)))
    t46580_ar = t5809_g("0")
    t46581_ar = ((t9224_g))(t46580_ar)
    t46582_ar = t9360_g(t45680_g)
    t46583_ar = ((t8574_g))(t9550_g)
    t46584_ar = (((t8548_g))(t46583_ar))(t46582_ar)
    t46585_ar = (((t8548_g))(t46584_ar))(t46581_ar)
    t46586_ar = (((t8548_g))(t46585_ar))(t46579_ar)
    t46587_ar = (((t8548_g))(t46586_ar))(t46578_ar)
    t46588_ar = (((t8548_g))(t46587_ar))(t46577_ar)
    t46589_ar = (((t8548_g))(t46588_ar))(t43188_g)
    t46590_tp = (((t8548_g))(t46589_ar))(t46573_ar)
    t46591_tp = t5809_g("!n. ~(n = 0) ==> (n DIV n = 1)")
    t46592_ar = (t46591_tp, t46590_tp)
    t9927_g(t46592_ar)
end
# source arith.ml:1528:1233476
const t46593_g = let
    t46594_ar = t11320_g(PCons(t44351_g, NIL))
    t46595_ar = t11326_g(PCons(t43739_g, NIL))
    t46599_ar = ((t8739_g))((t46596_a) -> begin
    @nospecialize t46596_a
        t46597_c = (((t8160_g))(t45523_g))(t46596_a)
        t46598_ar = PCons(t46597_c, NIL)
    return t11311_g(t5977_g, t46598_ar)
end)
    t46600_ar = ((t11330_g))(PCons(t45531_g, PCons(t44027_g, NIL)))
    t46601_ar = t5809_g("n = 0")
    t46602_ar = t13728_g(t46601_ar)
    t46603_ar = ((t8574_g))(t9225_g)
    t46604_ar = (((t8548_g))(t46603_ar))(t46602_ar)
    t46605_ar = (((t8548_g))(t46604_ar))(t46600_ar)
    t46606_ar = (((t8548_g))(t46605_ar))(t46599_ar)
    t46607_ar = (((t8548_g))(t46606_ar))(t46595_ar)
    t46608_tp = (((t8548_g))(t46607_ar))(t46594_ar)
    t46609_tp = t5809_g("!m n. m MOD n <= m")
    t46610_ar = (t46609_tp, t46608_tp)
    t9927_g(t46610_ar)
end
# source arith.ml:1536:1233750
const t46611_g = let
    t46612_ar = ((t17434_g))(PCons(t44351_g, PCons(t43982_g, NIL)))
    t46613_c = t5809_g("m:num")
    t46614_c = PCons(t46613_c, NIL)
    t46615_c = t5809_g("n:num")
    t46616_ar = PCons(t46615_c, t46614_c)
    t46617_ar = t6823_g(t46616_ar, t45523_g)
    t46618_ar = ((t9046_g))(t46617_ar)
    t46619_ar = t11326_g(PCons(t43833_g, NIL))
    t46620_ar = ((t11330_g))(PCons(t44515_g, NIL))
    t46621_ar = t5809_g("m * n DIV m")
    t46622_ar = ((t9224_g))(t46621_ar)
    t46623_ar = t9360_g(t44077_g)
    t46624_ar = ((t11397_g))(PCons(t46091_g, NIL))
    t46625_ar = ((t8574_g))(t9550_g)
    t46626_ar = (((t8548_g))(t46625_ar))(t46624_ar)
    t46627_ar = (((t8548_g))(t46626_ar))(t46623_ar)
    t46628_ar = (((t8548_g))(t46627_ar))(t46622_ar)
    t46629_ar = (((t8548_g))(t46628_ar))(t46620_ar)
    t46630_ar = (((t8548_g))(t46629_ar))(t46619_ar)
    t46631_ar = (((t8548_g))(t46630_ar))(t46618_ar)
    t46632_tp = (((t8548_g))(t46631_ar))(t46612_ar)
    t46633_tp = t5809_g("!m n p. ~(p = 0) /\\ p <= m ==> n DIV m <= n DIV p")
    t46634_ar = (t46633_tp, t46632_tp)
    t9927_g(t46634_ar)
end
# source arith.ml:1543:1234091
const t46635_g = let
    t46636_c = ((t6377_g))(t43813_g)
    t46637_ar = PCons(t46636_c, PCons(t44000_g, NIL))
    t46638_ar = t11320_g(t46637_ar)
    t46639_ar = ((t11397_g))(PCons(t44495_g, PCons(t44541_g, PCons(t46091_g, NIL))))
    t46640_ar = t9360_g(t11739_g)
    t46641_c = ((t17434_g))(PCons(t44093_g, PCons(t43859_g, NIL)))
    t46642_ar = PCons(t46641_c, PCons(t8567_g, NIL))
    t46643_ar = t5809_g("b * d * k <= b * c ==> (b * k) * d < (a + 1) * d")
    t46644_ar = (((t9575_g))(t46643_ar))(t9046_g)
    t46645_ar = t5809_g("k:num")
    t46646_ar = ((t9222_g))(t46645_ar)
    t46647_ar = t5809_g("(!k:num. k <= a ==> k <= b) ==> a <= b")
    t46648_ar = t17440_g(PCons(t44027_g, NIL), t46647_ar)
    t46649_ar = t9360_g(t46648_ar)
    t46650_ar = ((t11330_g))(PCons(t43829_g, PCons(t43984_g, NIL)))
    t46651_ar = t5809_g("d = 0")
    t46652_ar = t13728_g(t46651_ar)
    t46653_ar = ((t8574_g))(t9225_g)
    t46654_ar = (((t8548_g))(t46653_ar))(t46652_ar)
    t46655_ar = (((t8548_g))(t46654_ar))(t46650_ar)
    t46656_ar = (((t8548_g))(t46655_ar))(t9550_g)
    t46657_ar = (((t8548_g))(t46656_ar))(t46649_ar)
    t46658_ar = (((t8548_g))(t46657_ar))(t46646_ar)
    t46659_ar = (((t8548_g))(t46658_ar))(t46644_ar)
    t46660_ar = (((t8549_g))(t46659_ar))(t46642_ar)
    t46661_ar = (((t8548_g))(t46660_ar))(t46640_ar)
    t46662_ar = (((t8548_g))(t46661_ar))(t46639_ar)
    t46663_tp = (((t8548_g))(t46662_ar))(t46638_ar)
    t46664_tp = t5809_g("!a b c d. ~(b = 0) /\\ b * c < (a + 1) * d ==> c DIV d <= a DIV b")
    t46665_ar = (t46664_tp, t46663_tp)
    t9927_g(t46665_ar)
end
# source arith.ml:1555:1234664
const t46666_g = let
    t46667_ar = ((t17434_g))(PCons(t43833_g, PCons(t44043_g, PCons(t46635_g, NIL))))
    t46668_ar = ((t11330_g))(PCons(t43829_g, PCons(t43984_g, NIL)))
    t46669_ar = t5809_g("d = 0")
    t46670_ar = t13728_g(t46669_ar)
    t46671_ar = ((t11330_g))(PCons(t43829_g, PCons(t43984_g, NIL)))
    t46672_ar = t5809_g("b = 0")
    t46673_ar = t13728_g(t46672_ar)
    t46674_ar = ((t8574_g))(t9225_g)
    t46675_ar = (((t8548_g))(t46674_ar))(t46673_ar)
    t46676_ar = (((t8548_g))(t46675_ar))(t46671_ar)
    t46677_ar = (((t8548_g))(t46676_ar))(t46670_ar)
    t46678_ar = (((t8548_g))(t46677_ar))(t46668_ar)
    t46679_tp = (((t8548_g))(t46678_ar))(t46667_ar)
    t46680_tp = t5809_g("!a b c d.\n        b * c < (a + 1) * d /\\ a * d < (c + 1) * b ==> (a DIV b = c DIV d)")
    t46681_ar = (t46680_tp, t46679_tp)
    t9927_g(t46681_ar)
end
# source arith.ml:1563:1235001
const t46682_g = let
    t46683_ar = t11320_g(PCons(t43859_g, PCons(t44351_g, NIL)))
    t46684_ar = t11320_g(PCons(t43842_g, NIL))
    t46689_ar = t9477_g((t46685_a) -> begin
    @nospecialize t46685_a
        t46686_c = ((t6550_g))(t46685_a)
        t46687_ar = PCons(t46686_c, NIL)
        t46688_ar = (((t301_g))(t5977_g))(t5977_g)
    return t11311_g(t46688_ar, t46687_ar)
end)
    t46690_ar = t8160_g(t45523_g)
    t46691_ar = t5809_g("n:num")
    t46692_ar = ((t6794_g))(t46691_ar)
    t46693_ar = (((t301_g))(t9046_g))(t46692_ar)
    t46694_ar = (((t301_g))(t46693_ar))(t46690_ar)
    t46695_ar = ((t8739_g))(t46694_ar)
    t46696_ar = ((t11397_g))(PCons(t46091_g, NIL))
    t46697_ar = ((t11330_g))(PCons(t44027_g, PCons(t45527_g, PCons(t43829_g, NIL))))
    t46698_ar = t5809_g("p = 0")
    t46699_ar = t13728_g(t46698_ar)
    t46700_ar = ((t8574_g))(t9225_g)
    t46701_ar = (((t8548_g))(t46700_ar))(t46699_ar)
    t46702_ar = (((t8548_g))(t46701_ar))(t46697_ar)
    t46703_ar = (((t8548_g))(t46702_ar))(t46696_ar)
    t46704_ar = (((t8548_g))(t46703_ar))(t46695_ar)
    t46705_ar = (((t8548_g))(t46704_ar))(t46689_ar)
    t46706_ar = (((t8548_g))(t46705_ar))(t46684_ar)
    t46707_tp = (((t8548_g))(t46706_ar))(t46683_ar)
    t46708_tp = t5809_g("!m n p. m * (n DIV p) <= (m * n) DIV p")
    t46709_ar = (t46708_tp, t46707_tp)
    t9927_g(t46709_ar)
end
# source arith.ml:1573:1235426
const t46710_g = let
    t46711_ar = ((t11397_g))(PCons(t46091_g, PCons(t43863_g, PCons(t43854_g, NIL))))
    t46712_ar = t5809_g("(!k. k <= m <=> k <= n) ==> m = n")
    t46713_ar = t17440_g(PCons(t44043_g, NIL), t46712_ar)
    t46714_ar = t9360_g(t46713_ar)
    t46715_ar = ((t8574_g))(t9550_g)
    t46716_ar = t11320_g(PCons(t43863_g, PCons(t13762_g, NIL)))
    t46717_ar = ((t11330_g))(PCons(t45706_g, PCons(t43829_g, PCons(t45527_g, NIL))))
    t46718_ar = t5809_g("n = 0")
    t46719_ar = t13728_g(t46718_ar)
    t46720_ar = ((t11330_g))(PCons(t43829_g, PCons(t45527_g, NIL)))
    t46721_ar = t5809_g("p = 0")
    t46722_ar = t13728_g(t46721_ar)
    t46723_ar = ((t8574_g))(t9225_g)
    t46724_ar = (((t8548_g))(t46723_ar))(t46722_ar)
    t46725_ar = (((t8548_g))(t46724_ar))(t46720_ar)
    t46726_ar = (((t8548_g))(t46725_ar))(t46719_ar)
    t46727_ar = (((t8548_g))(t46726_ar))(t46717_ar)
    t46728_ar = (((t8548_g))(t46727_ar))(t46716_ar)
    t46729_ar = (((t8548_g))(t46728_ar))(t46715_ar)
    t46730_ar = (((t8548_g))(t46729_ar))(t46714_ar)
    t46731_tp = (((t8548_g))(t46730_ar))(t46711_ar)
    t46732_tp = t5809_g("!m n p. (m DIV n) DIV p = m DIV (n * p)")
    t46733_ar = (t46732_tp, t46731_tp)
    t9927_g(t46733_ar)
end
# source arith.ml:1583:1235866
const t46734_g = let
    t46735_ar = ((t40967_g))(PCons(t43739_g, PCons(t43833_g, PCons(t44381_g, NIL))))
    t46736_ar = t11320_g(PCons(t43859_g, NIL))
    t46737_ar = ((t11397_g))(PCons(t46091_g, PCons(t43863_g, PCons(t46710_g, PCons(t43842_g, NIL)))))
    t46738_c = t5809_g("n * p:num")
    t46739_c = PCons(t46738_c, NIL)
    t46740_c = t5809_g("m:num")
    t46741_ar = PCons(t46740_c, t46739_c)
    t46742_ar = t6823_g(t46741_ar, t45523_g)
    t46743_ar = ((t9046_g))(t46742_ar)
    t46744_c = (((t8548_g))(t46743_ar))(t46737_ar)
    t46745_c = PCons(t46744_c, NIL)
    t46746_ar = ((t11330_g))(NIL)
    t46747_c = t5809_g("p:num")
    t46748_c = PCons(t46747_c, NIL)
    t46749_c = t5809_g("m DIV n")
    t46750_ar = PCons(t46749_c, t46748_c)
    t46751_ar = t6823_g(t46750_ar, t45523_g)
    t46752_ar = ((t9046_g))(t46751_ar)
    t46753_c = (((t8548_g))(t46752_ar))(t46746_ar)
    t46754_ar = PCons(t46753_c, t46745_c)
    t46755_ar = t5809_g("k + p * ((m DIV n) DIV p) <= (m DIV n)")
    t46756_ar = ((t9224_g))(t46755_ar)
    t46757_ar = t9360_g(t11477_g)
    t46758_ar = t5809_g("k:num")
    t46759_ar = ((t9222_g))(t46758_ar)
    t46760_ar = t5809_g("(!k. k <= m <=> k <= n) ==> m = n")
    t46761_ar = t17440_g(PCons(t44043_g, NIL), t46760_ar)
    t46762_ar = t9360_g(t46761_ar)
    t46763_ar = ((t11330_g))(PCons(t45707_g, PCons(t43829_g, PCons(t45527_g, NIL))))
    t46764_ar = t5809_g("n = 0")
    t46765_ar = t13728_g(t46764_ar)
    t46766_ar = ((t11330_g))(PCons(t45531_g, PCons(t43829_g, NIL)))
    t46767_ar = t5809_g("p = 0")
    t46768_ar = t13728_g(t46767_ar)
    t46769_ar = ((t8574_g))(t9225_g)
    t46770_ar = (((t8548_g))(t46769_ar))(t46768_ar)
    t46771_ar = (((t8548_g))(t46770_ar))(t46766_ar)
    t46772_ar = (((t8548_g))(t46771_ar))(t46765_ar)
    t46773_ar = (((t8548_g))(t46772_ar))(t46763_ar)
    t46774_ar = (((t8548_g))(t46773_ar))(t46762_ar)
    t46775_ar = (((t8548_g))(t46774_ar))(t46759_ar)
    t46776_ar = (((t8548_g))(t46775_ar))(t46757_ar)
    t46777_ar = (((t8548_g))(t46776_ar))(t46756_ar)
    t46778_ar = (((t8548_g))(t46777_ar))(t9267_g)
    t46779_ar = (((t8549_g))(t46778_ar))(t46754_ar)
    t46780_ar = (((t8548_g))(t46779_ar))(t46736_ar)
    t46781_tp = (((t8548_g))(t46780_ar))(t46735_ar)
    t46782_tp = t5809_g("!m n p. (m DIV n) MOD p = (m MOD (n * p)) DIV n")
    t46783_ar = (t46782_tp, t46781_tp)
    t9927_g(t46783_ar)
end
# source arith.ml:1597:1236594
const t46784_g = let
    t46785_ar = t11320_g(PCons(t45535_g, NIL))
    t46786_c = ((t6377_g))(t46710_g)
    t46787_c = PCons(t46786_c, NIL)
    t46788_c = PCons(t43744_g, t46787_c)
    t46789_c = ((t6377_g))(t43842_g)
    t46790_ar = PCons(t46789_c, t46788_c)
    t46791_ar = t11320_g(t46790_ar)
    t46792_ar = t5809_g("d * n * p = n * (d * p)")
    t46793_c = (((t11484_g))(t43859_g))(t46792_ar)
    t46794_ar = PCons(t46793_c, NIL)
    t46795_ar = t11320_g(t46794_ar)
    t46796_ar = t11320_g(PCons(t45535_g, PCons(t46710_g, NIL)))
    t46797_ar = t5809_g("m DIV n DIV p * n * p")
    t46798_ar = ((t9224_g))(t46797_ar)
    t46799_ar = t5809_g("(?a. a + x = a + y) ==> x = y")
    t46800_ar = t17440_g(PCons(t43759_g, NIL), t46799_ar)
    t46801_ar = t9360_g(t46800_ar)
    t46802_ar = ((t40975_g))(PCons(t45523_g, PCons(t43833_g, NIL)))
    t46803_ar = ((t11330_g))(PCons(t43829_g, PCons(t45531_g, NIL)))
    t46804_c = (((t8548_g))(t46803_ar))(t46802_ar)
    t46805_ar = PCons(t46804_c, PCons(t8567_g, NIL))
    t46806_ar = t5809_g("p = 0")
    t46807_ar = t13728_g(t46806_ar)
    t46808_ar = ((t11330_g))(PCons(t43829_g, PCons(t45531_g, PCons(t43735_g, NIL))))
    t46809_ar = t5809_g("n = 0")
    t46810_ar = t13728_g(t46809_ar)
    t46811_ar = ((t8574_g))(t9225_g)
    t46812_ar = (((t8548_g))(t46811_ar))(t46810_ar)
    t46813_ar = (((t8548_g))(t46812_ar))(t46808_ar)
    t46814_ar = (((t8548_g))(t46813_ar))(t46807_ar)
    t46815_ar = (((t8549_g))(t46814_ar))(t46805_ar)
    t46816_ar = (((t8548_g))(t46815_ar))(t46801_ar)
    t46817_ar = (((t8548_g))(t46816_ar))(t46798_ar)
    t46818_ar = (((t8548_g))(t46817_ar))(t46796_ar)
    t46819_ar = (((t8548_g))(t46818_ar))(t46795_ar)
    t46820_ar = (((t8548_g))(t46819_ar))(t46791_ar)
    t46821_tp = (((t8548_g))(t46820_ar))(t46785_ar)
    t46822_tp = t5809_g("!m n p. m MOD (n * p) = n * (m DIV n) MOD p + m MOD n")
    t46823_ar = (t46822_tp, t46821_tp)
    t9927_g(t46823_ar)
end
# source arith.ml:1612:1237238
const t46824_g = let
    t46825_c = ((t11397_g))(PCons(t43936_g, PCons(t45936_g, PCons(t43863_g, PCons(t43916_g, NIL)))))
    t46826_c = PCons(t46825_c, NIL)
    t46827_c = ((t17434_g))(PCons(t44109_g, PCons(t44253_g, NIL)))
    t46828_ar = PCons(t46827_c, t46826_c)
    t46829_ar = ((t9489_g))(t8981_g)
    t46830_ar = t5809_g("?d. m = n + d")
    t46831_ar = (((t9575_g))(t46830_ar))(t46829_ar)
    t46832_c = (((t8549_g))(t46831_ar))(t46828_ar)
    t46833_c = PCons(t46832_c, NIL)
    t46834_ar = ((t11397_g))(PCons(t45523_g, PCons(t43916_g, PCons(t45357_g, PCons(t44351_g, NIL)))))
    t46835_ar = t5809_g("p EXP m")
    t46836_ar = ((t9224_g))(t46835_ar)
    t46837_ar = t9360_g(t44101_g)
    t46838_ar = t9360_g(t45728_g)
    t46839_ar = t11261_g(t282_g, PCons(t44253_g, NIL))
    t46840_ar = ((t9489_g))(t8981_g)
    t46841_ar = (((t301_g))(t46840_ar))(t46839_ar)
    t46842_ar = t9571_g(t46841_ar)
    t46843_ar = (((t8548_g))(t46842_ar))(t46838_ar)
    t46844_ar = (((t8548_g))(t46843_ar))(t46837_ar)
    t46845_ar = (((t8548_g))(t46844_ar))(t46836_ar)
    t46846_c = (((t8548_g))(t46845_ar))(t46834_ar)
    t46847_ar = PCons(t46846_c, t46833_c)
    t46848_ar = ((t11330_g))(NIL)
    t46849_ar = t5809_g("m:num <= n")
    t46850_ar = t13728_g(t46849_ar)
    t46851_c = t11320_g(PCons(t43992_g, NIL))
    t46852_c = PCons(t46851_c, NIL)
    t46853_ar = ((t17434_g))(PCons(t43982_g, NIL))
    t46854_ar = ((t11330_g))(NIL)
    t46855_ar = ((t11330_g))(NIL)
    t46856_ar = t5809_g("m:num <= n")
    t46857_ar = t13728_g(t46856_ar)
    t46858_ar = ((t11330_g))(PCons(t45531_g, PCons(t45924_g, PCons(t45707_g, PCons(t44018_g, NIL)))))
    t46859_ar = t5809_g("m = 0")
    t46860_ar = t13728_g(t46859_ar)
    t46861_ar = ((t11330_g))(PCons(t43930_g, PCons(t43992_g, NIL)))
    t46862_ar = (((t8548_g))(t46861_ar))(t46860_ar)
    t46863_ar = (((t8548_g))(t46862_ar))(t46858_ar)
    t46864_ar = (((t8548_g))(t46863_ar))(t46857_ar)
    t46865_ar = (((t8548_g))(t46864_ar))(t46855_ar)
    t46866_ar = (((t8548_g))(t46865_ar))(t14101_g)
    t46867_ar = (((t8548_g))(t46866_ar))(t46854_ar)
    t46868_c = (((t8548_g))(t46867_ar))(t46853_ar)
    t46869_ar = PCons(t46868_c, t46852_c)
    t46870_ar = t5809_g("p = 0")
    t46871_ar = t13728_g(t46870_ar)
    t46872_ar = ((t8574_g))(t9550_g)
    t46873_ar = (((t8548_g))(t46872_ar))(t46871_ar)
    t46874_ar = (((t8549_g))(t46873_ar))(t46869_ar)
    t46875_ar = (((t8548_g))(t46874_ar))(t46850_ar)
    t46876_ar = (((t8548_g))(t46875_ar))(t46848_ar)
    t46877_tp = (((t8549_g))(t46876_ar))(t46847_ar)
    t46878_tp = t5809_g("!x p m n. x MOD (p EXP m) MOD (p EXP n) = x MOD (p EXP (MIN m n))")
    t46879_ar = (t46878_tp, t46877_tp)
    t9927_g(t46879_ar)
end
# source arith.ml:1629:1238113
const t46880_initres = let
    t46881_c = ((t6377_g))(t44179_g)
    t46882_c = PCons(t46881_c, NIL)
    t46883_c = t5870_g(t43798_g)
    t46884_ar = PCons(t46883_c, t46882_c)
    t46885_ar = ((t11330_g))(t46884_ar)
    t46886_c = ((t6377_g))(t44202_g)
    t46887_c = PCons(t46886_c, PCons(t43798_g, PCons(t43805_g, NIL)))
    t46888_ar = PCons(t43984_g, t46887_c)
    t46889_ar = t11320_g(t46888_ar)
    t46890_ar = ((t11330_g))(PCons(t43943_g, PCons(t43735_g, PCons(t43829_g, PCons(t45217_g, NIL)))))
    t46891_ar = t5809_g("m = 1")
    t46892_ar = t13728_g(t46891_ar)
    t46893_c = ((t6377_g))(t43936_g)
    t46894_ar = PCons(t46893_c, PCons(t45211_g, PCons(t45084_g, PCons(t43735_g, NIL))))
    t46895_ar = ((t11397_g))(t46894_ar)
    t46896_ar = t5809_g("p:num <= n")
    t46897_ar = t13728_g(t46896_ar)
    t46898_ar = t9360_g(t45643_g)
    t46899_ar = ((t11330_g))(NIL)
    t46900_ar = t5809_g("m = 0")
    t46901_ar = t13728_g(t46900_ar)
    t46902_ar = ((t8574_g))(t9225_g)
    t46903_ar = t11320_g(PCons(t11672_g, NIL))
    t46904_ar = (((t8548_g))(t46903_ar))(t46902_ar)
    t46905_ar = (((t8548_g))(t46904_ar))(t46901_ar)
    t46906_ar = (((t8548_g))(t46905_ar))(t46899_ar)
    t46907_ar = (((t8548_g))(t46906_ar))(t46898_ar)
    t46908_ar = (((t8548_g))(t46907_ar))(t46897_ar)
    t46909_ar = (((t8548_g))(t46908_ar))(t46895_ar)
    t46910_ar = (((t8548_g))(t46909_ar))(t46892_ar)
    t46911_ar = (((t8548_g))(t46910_ar))(t46890_ar)
    t46912_ar = (((t8548_g))(t46911_ar))(t46889_ar)
    t46913_tp = (((t8548_g))(t46912_ar))(t46885_ar)
    t46914_tp = t5809_g("(!m n p. ~(m = 0)\n            ==> (m EXP n) DIV (m EXP p) =\n                if p <= n then m EXP (n - p)\n                else if m = 1 then 1 else 0) /\\\n   (!m n p. ~(m = 0)\n            ==> (m EXP n) MOD (m EXP p) =\n                if p <= n \\/ m = 1 then 0 else m EXP n)")
    t46915_ar = (t46914_tp, t46913_tp)
    t46916_lv = t301_g(t6602_g, t9927_g, t46915_ar)
    l46917_DIV_EXP = getfield((t46916_lv), 1)
    l46918_MOD_EXP = getfield((t46916_lv), 2)
    (l46917_DIV_EXP, l46918_MOD_EXP)
end
const t46919_g = getfield(t46880_initres, 1)
const t46920_g = getfield(t46880_initres, 2)
# source arith.ml:1647:1238857
const t46921_g = let
    t46922_tp = t17435_g(PCons(t43984_g, PCons(t45739_g, PCons(t45543_g, NIL))))
    t46923_tp = t5809_g("!P n. (!a. a < n ==> P a) <=> n = 0 \\/ !a. P(a MOD n)")
    t46924_ar = (t46923_tp, t46922_tp)
    t9927_g(t46924_ar)
end
# source arith.ml:1651:1238990
const t46925_g = let
    t46926_tp = t11388_g(PCons(t46921_g, NIL))
    t46927_tp = t5809_g("!P n. ~(n = 0) ==> ((!a. P(a MOD n)) <=> (!a. a < n ==> P a))")
    t46928_ar = (t46927_tp, t46926_tp)
    t9927_g(t46928_ar)
end
# source arith.ml:1655:1239118
const t46929_g = let
    t46930_tp = t17435_g(PCons(t43984_g, PCons(t45739_g, PCons(t45543_g, NIL))))
    t46931_tp = t5809_g("!P n. (?a. a < n /\\ P a) <=> ~(n = 0) /\\ ?a. P(a MOD n)")
    t46932_ar = (t46931_tp, t46930_tp)
    t9927_g(t46932_ar)
end
# source arith.ml:1659:1239253
const t46933_g = let
    t46934_tp = t11388_g(PCons(t46929_g, NIL))
    t46935_tp = t5809_g("!P n. ~(n = 0) ==> ((?a. P(a MOD n)) <=> (?a. a < n /\\ P a))")
    t46936_ar = (t46935_tp, t46934_tp)
    t9927_g(t46936_ar)
end
# source arith.ml:1668:1239701
const t46937_g = let
    t46938_ar = t17435_g(NIL)
    t46939_ar = t11320_g(PCons(t43185_g, PCons(t42965_g, PCons(t43721_g, NIL))))
    t46940_tp = t5809_g("n:num")
    t46941_tp = t5809_g("n:num")
    t46942_ar = (t46941_tp, t46940_tp)
    t46943_ar = ((t9106_g))(t46942_ar)
    t46944_ar = (((t8548_g))(t46943_ar))(t43188_g)
    t46945_ar = (((t8548_g))(t46944_ar))(t46939_ar)
    t46946_tp = (((t8548_g))(t46945_ar))(t46938_ar)
    t46947_tp = t5809_g("P(PRE n) <=> !m. n = SUC m \\/ m = 0 /\\ n = 0 ==> P m")
    t46948_ar = (t46947_tp, t46946_tp)
    t9927_g(t46948_ar)
end
# source arith.ml:1673:1239891
const t46949_g = let
    t46950_ar = t17435_g(NIL)
    t46951_tp = t5809_g("P:num->bool")
    t46952_tp = t5809_g("\\x:num. ~P x")
    t46953_c = (t46952_tp, t46951_tp)
    t46954_ar = PCons(t46953_c, NIL)
    t46955_ar = INST(t46954_ar, t46937_g)
    t46956_ar = ((t9046_g))(t46955_ar)
    t46957_tp = (((t8548_g))(t46956_ar))(t46950_ar)
    t46958_tp = t5809_g("P(PRE n) <=> ?m. (n = SUC m \\/ m = 0 /\\ n = 0) /\\ P m")
    t46959_ar = (t46958_tp, t46957_tp)
    t9927_g(t46959_ar)
end
# source arith.ml:1677:1240056
const t46960_g = let
    t46961_tp = ((t40967_g))(PCons(t45060_g, PCons(t44253_g, PCons(t44225_g, PCons(t44202_g, PCons(t45066_g, NIL))))))
    t46962_tp = t5809_g("P(a - b) <=> !d. a = b + d \\/ a < b /\\ d = 0 ==> P d")
    t46963_ar = (t46962_tp, t46961_tp)
    t9927_g(t46963_ar)
end
# source arith.ml:1681:1240203
const t46964_g = let
    t46965_ar = t17435_g(NIL)
    t46966_tp = t5809_g("P:num->bool")
    t46967_tp = t5809_g("\\x:num. ~P x")
    t46968_c = (t46967_tp, t46966_tp)
    t46969_ar = PCons(t46968_c, NIL)
    t46970_ar = INST(t46969_ar, t46960_g)
    t46971_ar = ((t9046_g))(t46970_ar)
    t46972_tp = (((t8548_g))(t46971_ar))(t46965_ar)
    t46973_tp = t5809_g("P(a - b) <=> ?d. (a = b + d \\/ a < b /\\ d = 0) /\\ P d")
    t46974_ar = (t46973_tp, t46972_tp)
    t9927_g(t46974_ar)
end
# source arith.ml:1685:1240368
const t46975_g = let
    t46976_tp = ((t40967_g))(PCons(t45521_g, PCons(t45643_g, NIL)))
    t46977_tp = t5809_g("P (m DIV n) (m MOD n) <=>\n        !q r. n = 0 /\\ q = 0 /\\ r = m \\/ m = q * n + r /\\ r < n ==> P q r")
    t46978_ar = (t46977_tp, t46976_tp)
    t9927_g(t46978_ar)
end
# source arith.ml:1690:1240540
const t46979_g = let
    t46980_ar = t17435_g(NIL)
    t46981_tp = t5809_g("P:num->num->bool")
    t46982_tp = t5809_g("\\x:num y:num. ~P x y")
    t46983_c = (t46982_tp, t46981_tp)
    t46984_ar = PCons(t46983_c, NIL)
    t46985_ar = INST(t46984_ar, t46975_g)
    t46986_ar = ((t9046_g))(t46985_ar)
    t46987_tp = (((t8548_g))(t46986_ar))(t46980_ar)
    t46988_tp = t5809_g("P (m DIV n) (m MOD n) <=>\n        ?q r. (n = 0 /\\ q = 0 /\\ r = m \\/ m = q * n + r /\\ r < n) /\\ P q r")
    t46989_ar = (t46988_tp, t46987_tp)
    t9927_g(t46989_ar)
end
# source arith.ml:1700:1241014
const t46990_g = let
    t46991_ar = t5809_g("(SUC(m MOD n)) MOD n = SUC m MOD n")
    l46992_MOD_SUC_MOD = t40917_g(PCons(t43813_g, PCons(t46480_g, PCons(t45971_g, NIL))), t46991_ar)
    t46993_c = ((t6377_g))(t46398_g)
    t46994_c = PCons(t46993_c, NIL)
    t46995_c = ((t6377_g))(t46394_g)
    t46996_c = PCons(t46995_c, t46994_c)
    t46997_c = ((t6377_g))(t46480_g)
    t46998_c = PCons(t46997_c, t46996_c)
    t46999_c = ((t6377_g))(l46992_MOD_SUC_MOD)
    t47000_ar = PCons(t46999_c, t46998_c)
    l47001_addmul_conv = t11246_g(t282_g, t47000_ar)
    l47002_mod_conv = t11246_g(t282_g, PCons(t45971_g, NIL))
    t47003_cell = MLRef(nothing)
    t47004_cell = MLRef(nothing)
    t47003_cell[] = (t47005_a) -> begin
    @nospecialize t47005_a
        t47006_ar = ((t6059_g))(t47003_cell[])
        t47007_ar = (((t5919_g))(l47002_mod_conv))(t47003_cell[])
        t47008_ar = ((t5990_g))(t47003_cell[])
        t47009_ar = (((t5919_g))(l47001_addmul_conv))(t47008_ar)
        t47010_ar = (((t5930_g))(t47009_ar))(t47007_ar)
    return t5930_g(t47010_ar, t47006_ar, t47005_a)
end
    t47004_cell[] = t11246_g(t6262_g, PCons(l46992_MOD_SUC_MOD, PCons(t46480_g, PCons(t46394_g, PCons(t46398_g, PCons(t45971_g, NIL))))))
    (((t5919_g))(t47003_cell[]))(t47004_cell[])
end
# source arith.ml:1719:1241837
const t47011_g = let
    t47012_cell = MLRef(nothing)
    t47012_cell[] = (t47013_a) -> begin
    @nospecialize t47013_a
        return (t47014_a) -> begin
    @nospecialize t47014_a
            return (t47015_a) -> begin
    @nospecialize t47015_a
                return (t47016_a) -> begin
    @nospecialize t47016_a
                    return (t47017_a) -> begin
    @nospecialize t47017_a
                        t47018_ifr = nothing
                        if (ml_eq(t47016_a, NIL))
                            t47019_tp = ml_append_list(t47015_a, t47017_a)
                            t47018_ifr = (t47013_a, t47014_a, t47019_tp)
                        else
                            t47020_ifr = nothing
                            if (ml_eq(t47017_a, NIL))
                                t47021_tp = ml_append_list(t47016_a, t47014_a)
                                t47020_ifr = (t47013_a, t47021_tp, t47015_a)
                            else
                                l47022_h1 = t325_g(t47016_a)
                                l47023_h2 = t325_g(t47017_a)
                                t47024_ifr = nothing
                                if (ml_eq(l47022_h1, l47023_h2))
                                    t47025_ar = t332_g(t47017_a)
                                    t47026_ar = t332_g(t47016_a)
                                    t47024_ifr = ((((((t47012_cell[]))(PCons(l47022_h1, t47013_a)))(t47014_a))(t47015_a))(t47026_ar))(t47025_ar)
                                else
                                    t47027_ifr = nothing
                                    if (ml_lt(l47022_h1, l47023_h2))
                                        t47028_ar = t332_g(t47016_a)
                                        t47027_ifr = ((((((t47012_cell[]))(t47013_a))(PCons(l47022_h1, t47014_a)))(t47015_a))(t47028_ar))(t47017_a)
                                    else
                                        t47029_ar = t332_g(t47017_a)
                                        t47027_ifr = ((((((t47012_cell[]))(t47013_a))(t47014_a))(PCons(l47023_h2, t47015_a)))(t47016_a))(t47029_ar)
                                    end
                                    t47024_ifr = t47027_ifr
                                end
                                t47020_ifr = t47024_ifr
                            end
                            t47018_ifr = t47020_ifr
                        end
    return t47018_ifr
end
end
end
end
end
    l47030_add_tm = t5809_g("(+)")
    l47031_eq_tm = t5809_g("(=) :num->num->bool")
    t47032_ar = (((t431_g))(2))(t6052_g)
    t47033_ar = (((t301_g))(t47032_ar))(t5990_g)
    l47034_EQ_ADD_LCANCEL_0_ = ((((t11261_g))(t47033_ar))(PCons(t11470_g, NIL)))(t43770_g)
    l47035_AC_RULE = t11484_g(t43749_g)
    (t47036_a) -> begin
    @nospecialize t47036_a
        t47037_lv = dest_eq(t47036_a)
        l47038_l = getfield((t47037_lv), 1)
        l47039_r = getfield((t47037_lv), 2)
        t47040_ar = t5809_g("(+)")
        t47041_ar = (((t2136_g))(t47040_ar))(l47038_l)
        l47042_lats = t889_g(ml_curried(ml_le, 2), t47041_ar)
        t47043_ar = t5809_g("(+)")
        t47044_ar = (((t2136_g))(t47043_ar))(l47039_r)
        l47045_rats = t889_g(ml_curried(ml_le, 2), t47044_ar)
        t47046_lv = ((((((t47012_cell[]))(NIL))(NIL))(NIL))(l47042_lats))(l47045_rats)
        l47047_i = getfield((t47046_lv), 1)
        l47048_lats_ = getfield((t47046_lv), 2)
        l47049_rats_ = getfield((t47046_lv), 3)
        t47050_ar = ml_append_list(l47047_i, l47048_lats_)
        l47051_l_ = (((t2133_g))(l47030_add_tm))(t47050_ar)
        t47052_ar = ml_append_list(l47047_i, l47049_rats_)
        l47053_r_ = (((t2133_g))(l47030_add_tm))(t47052_ar)
        t47054_ar = mk_eq((l47038_l, l47051_l_))
        l47055_lth = ((l47035_AC_RULE))(t47054_ar)
        t47056_ar = mk_eq((l47039_r, l47053_r_))
        l47057_rth = ((l47035_AC_RULE))(t47056_ar)
        t47058_tp = (((t5853_g))(l47031_eq_tm))(l47055_lth)
        t47059_ar = (t47058_tp, l47057_rth)
        l47060_eth = MK_COMB(t47059_ar)
        t47061_ar = (((t301_g))(t5977_g))(t5947_g)
    return ((((t11261_g))(t47061_ar))(PCons(t43759_g, PCons(t43770_g, PCons(l47034_EQ_ADD_LCANCEL_0_, NIL)))))(l47060_eth)
end
end
# source arith.ml:1749:1243131
const t47062_g = let
    l47063_pth = (((t11273_g))(PCons(t11517_g, NIL)))(t44077_g)
    (t47064_a) -> begin
    @nospecialize t47064_a
        t47065_ar = ((t6839_g))(t47064_a)
        t47066_ar = (((t8160_g))(l47063_pth))(t47065_ar)
    return t6921_g(t47066_ar)
end
end
# source arith.ml:1757:1243493
const t47067_evalres = let
    t47068_d = ((t2838_g))("minimal")
    nothing
end
# source arith.ml:1759:1243522
const t47069_g = let
    t47070_ar = t5809_g("(minimal) (P:num->bool) = @n. P n /\\ !m. m < n ==> ~(P m)")
    ((t41122_g))(t47070_ar)
end
# source arith.ml:1762:1243616
const t47071_g = let
    t47072_c = ((t6377_g))(t44608_g)
    t47073_ar = PCons(t47072_c, NIL)
    t47074_ar = t11320_g(t47073_ar)
    t47075_ar = ((t5977_g))(t13592_g)
    t47076_ar = ((t8871_g))(t47075_ar)
    t47077_ar = t11320_g(PCons(t47069_g, NIL))
    t47078_ar = (((t8548_g))(t9225_g))(t47077_ar)
    t47079_ar = (((t8548_g))(t47078_ar))(t47076_ar)
    t47080_tp = (((t8548_g))(t47079_ar))(t47074_ar)
    t47081_tp = t5809_g("!P. (?n. P n) <=> P((minimal) P) /\\ (!m. m < (minimal) P ==> ~(P m))")
    t47082_ar = (t47081_tp, t47080_tp)
    t9927_g(t47082_ar)
end
# source arith.ml:1767:1243820
const t47083_g = let
    t47084_ar = ((t17434_g))(PCons(t44115_g, NIL))
    t47085_ar = t9360_g(t13627_g)
    t47086_ar = t11320_g(PCons(t47069_g, NIL))
    t47087_ar = ((t8574_g))(t9550_g)
    t47088_ar = (((t8548_g))(t47087_ar))(t47086_ar)
    t47089_ar = (((t8548_g))(t47088_ar))(t47085_ar)
    t47090_tp = (((t8548_g))(t47089_ar))(t47084_ar)
    t47091_tp = t5809_g("!P n. P n /\\ (!m. m < n ==> ~P m) ==> (minimal) P = n")
    t47092_ar = (t47091_tp, t47090_tp)
    t9927_g(t47092_ar)
end
# source arith.ml:1772:1244018
const t47093_g = let
    t47094_ar = t17435_g(PCons(t44179_g, PCons(t44077_g, NIL)))
    t47095_ar = t11311_g(t5990_g, PCons(t47071_g, NIL))
    t47096_ar = ((t8574_g))(t9225_g)
    t47097_ar = (((t8548_g))(t47096_ar))(t47095_ar)
    t47098_tp = (((t8548_g))(t47097_ar))(t47094_ar)
    t47099_tp = t5809_g("!P n.\n        (?r. P r) ==> (n <= (minimal) P <=> !i. P i ==> n <= i)")
    t47100_ar = (t47099_tp, t47098_tp)
    t9927_g(t47100_ar)
end
# source arith.ml:1778:1244213
const t47101_g = let
    t47102_ar = t17435_g(NIL)
    t47103_ar = t11388_g(PCons(t47093_g, NIL))
    t47104_c = ((t6377_g))(t43994_g)
    t47105_ar = PCons(t47104_c, NIL)
    t47106_ar = t11320_g(t47105_ar)
    t47107_c = ((t6377_g))(t44202_g)
    t47108_ar = PCons(t47107_c, NIL)
    t47109_ar = t11320_g(t47108_ar)
    t47110_ar = (((t8548_g))(t47109_ar))(t47106_ar)
    t47111_ar = (((t8548_g))(t47110_ar))(t47103_ar)
    t47112_tp = (((t8548_g))(t47111_ar))(t47102_ar)
    t47113_tp = t5809_g("!P n. (?r. P r) ==> ((minimal) P <= n <=> ?i. i <= n /\\ P i)")
    t47114_ar = (t47113_tp, t47112_tp)
    t9927_g(t47114_ar)
end
# source arith.ml:1783:1244411
const t47115_g = let
    t47116_tp = t17435_g(PCons(t47071_g, PCons(t44202_g, NIL)))
    t47117_tp = t5809_g("!P n. P n ==> (minimal) P <= n")
    t47118_ar = (t47117_tp, t47116_tp)
    t9927_g(t47118_ar)
end
# source arith.ml:1787:1244507
const t47119_g = let
    t47120_ar = t17435_g(PCons(t44202_g, NIL))
    t47121_ar = t11388_g(PCons(t47093_g, NIL))
    t47122_tp = (((t8548_g))(t47121_ar))(t47120_ar)
    t47123_tp = t5809_g("!P n. (?r. P r) /\\ (!m. m < n ==> ~P m) ==> n <= (minimal) P")
    t47124_ar = (t47123_tp, t47122_tp)
    t9927_g(t47124_ar)
end
# source arith.ml:1791:1244650
const t47125_g = let
    t47126_ar = ((t11397_g))(PCons(t47093_g, NIL))
    t47127_ar = t5809_g("(!p:num. p <= m ==> p <= n) ==> m <= n")
    t47128_ar = t17440_g(PCons(t44077_g, PCons(t44027_g, NIL)), t47127_ar)
    t47129_ar = t9360_g(t47128_ar)
    t47130_c = ((t17434_g))(NIL)
    t47131_ar = PCons(t47130_c, PCons(t8567_g, NIL))
    t47132_ar = t5809_g("?n:num. Q n")
    t47133_ar = (((t9575_g))(t47132_ar))(t8694_g)
    t47134_ar = ((t9463_g))(t8694_g)
    t47135_ar = t9477_g(t47134_ar)
    t47136_ar = ((t8574_g))(t9225_g)
    t47137_ar = (((t8548_g))(t47136_ar))(t47135_ar)
    t47138_ar = (((t8548_g))(t47137_ar))(t47133_ar)
    t47139_ar = (((t8549_g))(t47138_ar))(t47131_ar)
    t47140_ar = (((t8548_g))(t47139_ar))(t47129_ar)
    t47141_tp = (((t8548_g))(t47140_ar))(t47126_ar)
    t47142_tp = t5809_g("!P Q. (?n. P n) /\\ (!n. P n ==> Q n) ==> (minimal) Q <= (minimal) P")
    t47143_ar = (t47142_tp, t47141_tp)
    t9927_g(t47143_ar)
end
# source arith.ml:1803:1245253
const t47144_g = let
    t47145_ar = ((t17434_g))(NIL)
    t47146_ar = t11320_g(PCons(t43735_g, NIL))
    t47147_ar = t11320_g(PCons(t11726_g, PCons(t11583_g, PCons(t43735_g, NIL))))
    t47148_ar = t11326_g(PCons(t11663_g, NIL))
    t47149_ar = t11388_g(PCons(t44303_g, PCons(t11723_g, NIL)))
    t47150_ar = ((t11397_g))(PCons(t43984_g, NIL))
    t47151_ar = ((t8574_g))(t9550_g)
    t47152_ar = (((t8548_g))(t47151_ar))(t9062_g)
    t47153_ar = (((t8548_g))(t47152_ar))(t47150_ar)
    t47154_ar = (((t8548_g))(t47153_ar))(t9020_g)
    t47155_ar = (((t8548_g))(t47154_ar))(t47149_ar)
    t47156_ar = (((t8548_g))(t47155_ar))(t9225_g)
    t47157_ar = (((t8548_g))(t47156_ar))(t47148_ar)
    t47158_ar = (((t8548_g))(t47157_ar))(t47147_ar)
    t47159_ar = (((t8548_g))(t47158_ar))(t43188_g)
    t47160_ar = (((t8548_g))(t47159_ar))(t47146_ar)
    t47161_tp = (((t8548_g))(t47160_ar))(t47145_ar)
    t47162_tp = t5809_g("!R. (!x y z. R x y /\\ R y z ==> R x z)\n         ==> ((!m n. m < n ==> R m n) <=> (!n. R n (SUC n)))")
    t47163_ar = (t47162_tp, t47161_tp)
    t9927_g(t47163_ar)
end
# source arith.ml:1812:1245705
const t47164_g = let
    t47165_tp = ((t40967_g))(PCons(t47144_g, NIL))
    t47166_tp = t5809_g("!R. (!x y z. R x y /\\ R y z ==> R x z) /\\ (!n. R n (SUC n))\n       ==> !m n. m < n ==> R m n")
    t47167_ar = (t47166_tp, t47165_tp)
    t9927_g(t47167_ar)
end
# source arith.ml:1817:1245879
const t47168_g = let
    t47169_ar = ((t17434_g))(NIL)
    t47170_ar = t11320_g(PCons(t43735_g, NIL))
    t47171_ar = t11320_g(PCons(t11726_g, PCons(t11583_g, PCons(t43735_g, NIL))))
    t47172_ar = t11326_g(PCons(t11663_g, NIL))
    t47173_ar = t11388_g(PCons(t44253_g, PCons(t11723_g, NIL)))
    t47174_ar = ((t11397_g))(PCons(t43982_g, PCons(t44027_g, NIL)))
    t47175_ar = ((t8574_g))(t9550_g)
    t47176_ar = (((t8548_g))(t47175_ar))(t9062_g)
    t47177_ar = (((t8548_g))(t47176_ar))(t47174_ar)
    t47178_ar = (((t8548_g))(t47177_ar))(t9020_g)
    t47179_ar = (((t8548_g))(t47178_ar))(t47173_ar)
    t47180_ar = (((t8548_g))(t47179_ar))(t9225_g)
    t47181_ar = (((t8548_g))(t47180_ar))(t47172_ar)
    t47182_ar = (((t8548_g))(t47181_ar))(t47171_ar)
    t47183_ar = (((t8548_g))(t47182_ar))(t43188_g)
    t47184_ar = (((t8548_g))(t47183_ar))(t47170_ar)
    t47185_tp = (((t8548_g))(t47184_ar))(t47169_ar)
    t47186_tp = t5809_g("!R. (!x. R x x) /\\ (!x y z. R x y /\\ R y z ==> R x z)\n       ==> ((!m n. m <= n ==> R m n) <=> (!n. R n (SUC n)))")
    t47187_ar = (t47186_tp, t47185_tp)
    t9927_g(t47187_ar)
end
# source arith.ml:1827:1246355
const t47188_g = let
    t47189_tp = ((t40967_g))(PCons(t47168_g, NIL))
    t47190_tp = t5809_g("!R. (!x. R x x) /\\ (!x y z. R x y /\\ R y z ==> R x z) /\\\n       (!n. R n (SUC n))\n       ==> !m n. m <= n ==> R m n")
    t47191_ar = (t47190_tp, t47189_tp)
    t9927_g(t47191_ar)
end
# source arith.ml:1837:1246793
const t47192_g = let
    t47193_ar = ((t40975_g))(NIL)
    t47194_ar = ((t11330_g))(PCons(t11672_g, NIL))
    t47195_ar = t5809_g("(!n. P n) <=> P 0 /\\ !n. P(SUC n)")
    t47196_c = t17440_g(PCons(t43200_g, NIL), t47195_ar)
    t47197_ar = PCons(t47196_c, NIL)
    t47198_ar = t11311_g(t5990_g, t47197_ar)
    t47199_ar = ((t11330_g))(NIL)
    t47200_ar = t9360_g(t11751_g)
    t47201_ar = t5809_g("f 0 = (a:A) /\\ (!n. f(SUC n) = @y. P (SUC n) y /\\ R n (f n) y)")
    t47202_ar = ((t43467_g))(t43194_g)
    t47203_ar = t301_g(t9046_g, t47202_ar, t47201_ar)
    t47204_ar = ((t8574_g))(t9550_g)
    t47205_ar = (((t8548_g))(t47204_ar))(t47203_ar)
    t47206_ar = (((t8548_g))(t47205_ar))(t47200_ar)
    t47207_ar = (((t8548_g))(t47206_ar))(t9225_g)
    t47208_ar = (((t8548_g))(t47207_ar))(t9550_g)
    t47209_ar = (((t8548_g))(t47208_ar))(t47199_ar)
    t47210_ar = (((t8548_g))(t47209_ar))(t47198_ar)
    t47211_ar = (((t8548_g))(t47210_ar))(t47194_ar)
    t47212_ar = (((t8548_g))(t47211_ar))(t43188_g)
    t47213_tp = (((t8548_g))(t47212_ar))(t47193_ar)
    t47214_tp = t5809_g("!P R a:A.\n        P 0 a /\\ (!n x. P n x ==> ?y. P (SUC n) y /\\ R n x y)\n        ==> ?f. f 0 = a /\\ (!n. P n (f n)) /\\ (!n. R n (f n) (f(SUC n)))")
    t47215_ar = (t47214_tp, t47213_tp)
    t9927_g(t47215_ar)
end
# source arith.ml:1849:1247382
const t47216_g = let
    t47217_tp = ((t40967_g))(PCons(t47192_g, NIL))
    t47218_tp = t5809_g("!P R:num->A->A->bool.\n        (?a. P 0 a) /\\ (!n x. P n x ==> ?y. P (SUC n) y /\\ R n x y)\n        ==> ?f. (!n. P n (f n)) /\\ (!n. R n (f n) (f(SUC n)))")
    t47219_ar = (t47218_tp, t47217_tp)
    t9927_g(t47219_ar)
end
# source arith.ml:1860:1247927
const t47220_g = let
    t47221_tp = t11320_g(PCons(t43165_g, NIL))
    t47222_tp = t5809_g("m = n <=> NUMERAL m = n")
    t47223_ar = (t47222_tp, t47221_tp)
    l47224_NUMERAL_pth = t9927_g(t47223_ar)
    t47225_ar = t5809_g("0")
    t47226_ar = (((t11253_g))(PCons(t43165_g, NIL)))(t47225_ar)
    l47227_ZERO_pth = ((t6377_g))(t47226_ar)
    t47228_ar = t11320_g(PCons(t43805_g, PCons(t43185_g, NIL)))
    t47229_ar = t11320_g(PCons(t43869_g, NIL))
    t47230_c = ((t6377_g))(t43893_g)
    t47231_c = PCons(t47230_c, NIL)
    t47232_c = PCons(t43764_g, t47231_c)
    t47233_ar = PCons(t43813_g, t47232_c)
    t47234_ar = t11320_g(t47233_ar)
    t47235_ar = (((t301_g))(t5977_g))(t5990_g)
    t47236_ar = t11311_g(t47235_ar, PCons(t43781_g, PCons(t43786_g, NIL)))
    t47237_ar = (((t8548_g))(t9267_g))(t47236_ar)
    t47238_ar = (((t8548_g))(t47237_ar))(t47234_ar)
    t47239_ar = (((t8548_g))(t47238_ar))(t47229_ar)
    t47240_tp = (((t8548_g))(t47239_ar))(t47228_ar)
    t47241_tp = t5809_g("(m = n <=> BIT0 m = 2 * n) /\\\n           (m = n <=> BIT1 m = 2 * n + 1)")
    t47242_ar = (t47241_tp, t47240_tp)
    t47243_ar = t9927_g(t47242_ar)
    t47244_lv = t6602_g(t47243_ar)
    l47245_BIT0_pth = getfield((t47244_lv), 1)
    l47246_BIT1_pth = getfield((t47244_lv), 2)
    t47247_tp = t5809_g("n:num")
    t47248_tp = t5809_g("m:num")
    t47249_lv = (t47248_tp, t47247_tp)
    l47250_mvar = getfield((t47249_lv), 1)
    l47251_nvar = getfield((t47249_lv), 2)
    t47252_cell = MLRef(nothing)
    t47252_cell[] = (t47253_a) -> begin
    @nospecialize t47253_a
        t47254_scrut = t47253_a
        t47255_m = nothing
        t47256_md = false
        if !t47256_md
            if (((t47254_scrut) isa Constant) && (ml_equal((getfield((t47254_scrut), :name)), "_0")))
                t47255_m = l47227_ZERO_pth
                t47256_md = true
            end
        end
        if !t47256_md
            if ((t47254_scrut) isa Variable)
                t47255_m = REFL(t47253_a)
                t47256_md = true
            elseif ((t47254_scrut) isa Constant)
                t47255_m = REFL(t47253_a)
                t47256_md = true
            end
        end
        if !t47256_md
            l47257_mtm = nothing
            if (((t47254_scrut) isa Application) && (((getfield((t47254_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t47254_scrut), :fn)), :name)), "NUMERAL"))))
                l47257_mtm = getfield((t47254_scrut), :arg)
                t47258_ifr = nothing
                if (((t43361_g))(t47253_a))
                    t47258_ifr = REFL(t47253_a)
                else
                    l47259_th = ((t47252_cell[]))(l47257_mtm)
                    t47260_ar = concl(l47259_th)
                    t47261_tp = rand(t47260_ar)
                    t47262_c = (t47261_tp, l47251_nvar)
                    t47263_c = PCons(t47262_c, NIL)
                    t47264_ar = PCons((l47257_mtm, l47250_mvar), t47263_c)
                    t47265_ar = INST(t47264_ar, l47224_NUMERAL_pth)
                    t47258_ifr = EQ_MP(t47265_ar, l47259_th)
                end
                t47255_m = t47258_ifr
                t47256_md = true
            end
        end
        if !t47256_md
            l47266_mtm = nothing
            if (((t47254_scrut) isa Application) && (((getfield((t47254_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t47254_scrut), :fn)), :name)), "BIT0"))))
                l47266_mtm = getfield((t47254_scrut), :arg)
                l47267_th = ((t47252_cell[]))(l47266_mtm)
                t47268_ar = concl(l47267_th)
                t47269_tp = rand(t47268_ar)
                t47270_c = (t47269_tp, l47251_nvar)
                t47271_c = PCons(t47270_c, NIL)
                t47272_ar = PCons((l47266_mtm, l47250_mvar), t47271_c)
                t47273_ar = INST(t47272_ar, l47245_BIT0_pth)
                t47255_m = EQ_MP(t47273_ar, l47267_th)
                t47256_md = true
            end
        end
        if !t47256_md
            l47274_mtm = nothing
            if (((t47254_scrut) isa Application) && (((getfield((t47254_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t47254_scrut), :fn)), :name)), "BIT1"))))
                l47274_mtm = getfield((t47254_scrut), :arg)
                l47275_th = ((t47252_cell[]))(l47274_mtm)
                t47276_ar = concl(l47275_th)
                t47277_tp = rand(t47276_ar)
                t47278_c = (t47277_tp, l47251_nvar)
                t47279_c = PCons(t47278_c, NIL)
                t47280_ar = PCons((l47274_mtm, l47250_mvar), t47279_c)
                t47281_ar = INST(t47280_ar, l47246_BIT1_pth)
                t47255_m = EQ_MP(t47281_ar, l47275_th)
                t47256_md = true
            end
        end
        if !t47256_md
            if ((t47254_scrut) isa Application)
                t47255_m = (((t6006_g))(t47252_cell[]))(t47253_a)
                t47256_md = true
            end
        end
        if !t47256_md
            if ((t47254_scrut) isa Abstraction)
                t47255_m = (((t6007_g))(t47252_cell[]))(t47253_a)
                t47256_md = true
            end
        end
        if !t47256_md
            throw(Match_failure("arith.ml", 1872, 14))
        end
    return t47255_m
end
    t47252_cell[]
end
# source arith.ml:1889:1249156
