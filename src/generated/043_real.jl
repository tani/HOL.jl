# Generated from HOL Light source `real.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source real.ml:17:1689082
const t65328_g = let
    t65329_c = ((t6377_g))(t44179_g)
    t65330_c = PCons(t65329_c, PCons(t63057_g, NIL))
    t65331_ar = PCons(t63118_g, t65330_c)
    t65332_tp = t11320_g(t65331_ar)
    t65333_tp = t5809_g("!m n. &m < &n <=> m < n")
    t65334_ar = (t65333_tp, t65332_tp)
    t9927_g(t65334_ar)
end
# source real.ml:21:1689194
const t65335_g = let
    t65336_tp = t11320_g(PCons(t43986_g, PCons(t63120_g, PCons(t63057_g, NIL))))
    t65337_tp = t5809_g("!m n. &m >= &n <=> m >= n")
    t65338_ar = (t65337_tp, t65336_tp)
    t9927_g(t65338_ar)
end
# source real.ml:25:1689299
const t65339_g = let
    t65340_tp = t11320_g(PCons(t43988_g, PCons(t63122_g, PCons(t65328_g, NIL))))
    t65341_tp = t5809_g("!m n. &m > &n <=> m > n")
    t65342_ar = (t65341_tp, t65340_tp)
    t9927_g(t65342_ar)
end
# source real.ml:29:1689402
const t65343_g = let
    t65344_c = ((t6377_g))(t14008_g)
    t65345_c = PCons(t65344_c, NIL)
    t65346_c = PCons(t63130_g, t65345_c)
    t65347_c = PCons(t43990_g, t65346_c)
    t65348_ar = PCons(t63057_g, t65347_c)
    t65349_tp = t11320_g(t65348_ar)
    t65350_tp = t5809_g("!m n. max (&m) (&n) = &(MAX m n)")
    t65351_ar = (t65350_tp, t65349_tp)
    t9927_g(t65351_ar)
end
# source real.ml:33:1689533
const t65352_g = let
    t65353_c = ((t6377_g))(t14008_g)
    t65354_c = PCons(t65353_c, NIL)
    t65355_c = PCons(t63132_g, t65354_c)
    t65356_c = PCons(t43992_g, t65355_c)
    t65357_ar = PCons(t63057_g, t65356_c)
    t65358_tp = t11320_g(t65357_ar)
    t65359_tp = t5809_g("!m n. min (&m) (&n) = &(MIN m n)")
    t65360_ar = (t65359_tp, t65358_tp)
    t9927_g(t65360_ar)
end
# source real.ml:37:1689664
const t65361_g = let
    t65362_tp = t11320_g(PCons(t43813_g, PCons(t63058_g, NIL)))
    t65363_tp = t5809_g("!n. &n + &1 = &(SUC n)")
    t65364_ar = (t65363_tp, t65362_tp)
    t9927_g(t65364_ar)
end
# source real.ml:41:1689761
const t65365_g = let
    t65366_ar = t17435_g(PCons(t63043_g, PCons(t63040_g, PCons(t63042_g, NIL))))
    t65367_c = ((t6377_g))(t63041_g)
    t65368_c = PCons(t65367_c, NIL)
    t65369_ar = PCons(t63116_g, t65368_c)
    t65370_ar = t11320_g(t65369_ar)
    t65371_ar = t11326_g(PCons(t63040_g, NIL))
    t65372_c = ((t6377_g))(t63058_g)
    t65373_ar = PCons(t65372_c, NIL)
    t65374_ar = t11320_g(t65373_ar)
    t65375_ar = ((t11330_g))(PCons(t45060_g, NIL))
    t65376_ar = t11320_g(PCons(t44253_g, NIL))
    t65377_ar = ((t8574_g))(t9225_g)
    t65378_ar = (((t8548_g))(t65377_ar))(t65376_ar)
    t65379_ar = (((t8548_g))(t65378_ar))(t9550_g)
    t65380_ar = (((t8548_g))(t65379_ar))(t65375_ar)
    t65381_ar = (((t8548_g))(t65380_ar))(t65374_ar)
    t65382_ar = (((t8548_g))(t65381_ar))(t65371_ar)
    t65383_ar = (((t8548_g))(t65382_ar))(t65370_ar)
    t65384_tp = (((t8548_g))(t65383_ar))(t65366_ar)
    t65385_tp = t5809_g("!m n. m <= n ==> (&n - &m = &(n - m))")
    t65386_ar = (t65385_tp, t65384_tp)
    t9927_g(t65386_ar)
end
# source real.ml:50:1690118
const t65387_g = let
    t65388_tp = ((t40967_g))(PCons(t44109_g, PCons(t64366_g, PCons(t65365_g, NIL))))
    t65389_tp = t5809_g("!m n. &m - &n = if n <= m then &(m - n) else -- &(n - m)")
    t65390_ar = (t65389_tp, t65388_tp)
    t9927_g(t65390_ar)
end
# source real.ml:54:1690269
const t65391_g = let
    t65392_tp = t11320_g(PCons(t63056_g, PCons(t65335_g, PCons(t65339_g, PCons(t63057_g, PCons(t65328_g, PCons(t65343_g, PCons(t65352_g, PCons(t63058_g, PCons(t63059_g, PCons(t63884_g, NIL)))))))))))
    t65393_tp = t5809_g("(!m n. &m:real = &n <=> m = n) /\\\n   (!m n. &m:real >= &n <=> m >= n) /\\\n   (!m n. &m:real > &n <=> m > n) /\\\n   (!m n. &m:real <= &n <=> m <= n) /\\\n   (!m n. &m:real < &n <=> m < n) /\\\n   (!m n. max (&m) (&n):real = &(MAX m n)) /\\\n   (!m n. min (&m) (&n):real = &(MIN m n)) /\\\n   (!m n. &m + &n:real = &(m + n)) /\\\n   (!m n. &m * &n:real = &(m * n)) /\\\n   (!x n. (&x:real) pow n = &(x EXP n))")
    t65394_ar = (t65393_tp, t65392_tp)
    t9927_g(t65394_ar)
end
# source real.ml:74:1691166
const t65395_g = let
    t65396_ar = ((t9342_g))(t63044_g)
    t65397_ar = ((t6839_g))(t63044_g)
    t65398_c = ((t6490_g))(t65397_ar)
    t65399_c = PCons(t65398_c, NIL)
    t65400_ar = PCons(t63045_g, t65399_c)
    t65401_ar = t11320_g(t65400_ar)
    t65402_ar = (((t8548_g))(t65401_ar))(t8969_g)
    t65403_ar = (((t8548_g))(t65402_ar))(t8963_g)
    t65404_tp = (((t8548_g))(t65403_ar))(t65396_ar)
    t65405_tp = t5809_g("(m * n = n * m) /\\\n   ((m * n) * p = m * (n * p)) /\\\n   (m * (n * p) = n * (m * p))")
    t65406_ar = (t65405_tp, t65404_tp)
    t9927_g(t65406_ar)
end
# source real.ml:81:1691417
const t65407_g = let
    t65408_tp = t17435_g(PCons(t63044_g, PCons(t63047_g, NIL)))
    t65409_tp = t5809_g("!x y z. (x + y) * z = x * z + y * z")
    t65410_ar = (t65409_tp, t65408_tp)
    t9927_g(t65410_ar)
end
# source real.ml:85:1691537
const t65411_g = let
    t65412_ar = t11320_g(PCons(t63041_g, PCons(t63043_g, PCons(t63042_g, NIL))))
    t65413_ar = t5809_g("--x")
    t65414_ar = ((t6794_g))(t65413_ar)
    t65415_ar = (((t301_g))(t9046_g))(t65414_ar)
    t65416_ar = t9477_g(t65415_ar)
    t65417_ar = t8160_g(t63052_g)
    t65418_ar = (((t301_g))(t9046_g))(t65417_ar)
    t65419_ar = t9477_g(t65418_ar)
    t65420_ar = t11320_g(PCons(t63118_g, NIL))
    t65421_ar = ((t8871_g))(t13786_g)
    t65422_ar = ((t8574_g))(t9225_g)
    t65423_ar = (((t8548_g))(t65422_ar))(t65421_ar)
    t65424_ar = (((t8548_g))(t65423_ar))(t65420_ar)
    t65425_ar = (((t8548_g))(t65424_ar))(t65419_ar)
    t65426_ar = (((t8548_g))(t65425_ar))(t65416_ar)
    t65427_tp = (((t8548_g))(t65426_ar))(t65412_ar)
    t65428_tp = t5809_g("!x y z. y < z ==> x + y < x + z")
    t65429_ar = (t65428_tp, t65427_tp)
    t9927_g(t65429_ar)
end
# source real.ml:93:1691838
const t65430_g = let
    t65431_tp = ((t40967_g))(PCons(t64429_g, PCons(t63053_g, PCons(t64409_g, NIL))))
    t65432_tp = t5809_g("!x y. &0 < x /\\ &0 < y ==> &0 < x * y")
    t65433_ar = (t65432_tp, t65431_tp)
    t9927_g(t65433_ar)
end
# source real.ml:101:1692198
const t65434_g = let
    ((t8871_g))(t65320_g)
end
# source real.ml:107:1692483
const t65435_g = let
    t65436_tp = t5809_g("!x y. (x + y = x) <=> (y = &0)")
    t65437_ar = (t65436_tp, t65434_g)
    t9927_g(t65437_ar)
end
# source real.ml:111:1692574
const t65438_g = let
    t65439_tp = t5809_g("!x y. (x + y = y) <=> (x = &0)")
    t65440_ar = (t65439_tp, t65434_g)
    t9927_g(t65440_ar)
end
# source real.ml:115:1692665
const t65441_g = let
    t65442_tp = t5809_g("!x y. (x + y = &0) <=> (x = --y)")
    t65443_ar = (t65442_tp, t65434_g)
    t9927_g(t65443_ar)
end
# source real.ml:119:1692751
const t65444_g = let
    t65445_tp = t5809_g("!x y. (x + y = &0) <=> (y = --x)")
    t65446_ar = (t65445_tp, t65434_g)
    t9927_g(t65446_ar)
end
# source real.ml:123:1692837
const t65447_g = let
    t65448_tp = t5809_g("!x y. --(x * y) = (--x) * y")
    t65449_ar = (t65448_tp, t65434_g)
    t9927_g(t65449_ar)
end
# source real.ml:127:1692917
const t65450_g = let
    t65451_tp = t5809_g("!x y. --(x * y) = x * (--y)")
    t65452_ar = (t65451_tp, t65434_g)
    t9927_g(t65452_ar)
end
# source real.ml:131:1692997
const t65453_g = let
    t65454_tp = t5809_g("!x y. (--x) * (--y) = x * y")
    t65455_ar = (t65454_tp, t65434_g)
    t9927_g(t65455_ar)
end
# source real.ml:135:1693077
const t65456_g = let
    t65457_tp = t5809_g("!x y z. (x + y) < (x + z) <=> y < z")
    t65458_ar = (t65457_tp, t65434_g)
    t9927_g(t65458_ar)
end
# source real.ml:139:1693164
const t65459_g = let
    t65460_tp = t5809_g("!x y z. (x + z) < (y + z) <=> x < y")
    t65461_ar = (t65460_tp, t65434_g)
    t9927_g(t65461_ar)
end
# source real.ml:143:1693251
const t65462_g = let
    t65463_tp = t5809_g("!x y. ~(x < y /\\ y < x)")
    t65464_ar = (t65463_tp, t65434_g)
    t9927_g(t65464_ar)
end
# source real.ml:147:1693329
const t65465_g = let
    t65466_tp = t5809_g("!x y. x < y ==> ~(y < x)")
    t65467_ar = (t65466_tp, t65434_g)
    t9927_g(t65467_ar)
end
# source real.ml:151:1693403
const t65468_g = let
    t65469_tp = t5809_g("!x y. ~(x = y) <=> x < y \\/ y < x")
    t65470_ar = (t65469_tp, t65434_g)
    t9927_g(t65470_ar)
end
# source real.ml:155:1693487
const t65471_g = let
    t65472_tp = t5809_g("!x y. ~(x <= y) <=> y < x")
    t65473_ar = (t65472_tp, t65434_g)
    t9927_g(t65473_ar)
end
# source real.ml:159:1693563
const t65474_g = let
    t65475_tp = t5809_g("!x y. ~(x <= y /\\ y < x)")
    t65476_ar = (t65475_tp, t65434_g)
    t9927_g(t65476_ar)
end
# source real.ml:163:1693643
const t65477_g = let
    t65478_tp = t5809_g("!x. (--x) < &0 <=> &0 < x")
    t65479_ar = (t65478_tp, t65434_g)
    t9927_g(t65479_ar)
end
# source real.ml:167:1693720
const t65480_g = let
    t65481_tp = t5809_g("!x. &0 < (--x) <=> x < &0")
    t65482_ar = (t65481_tp, t65434_g)
    t9927_g(t65482_ar)
end
# source real.ml:171:1693797
const t65483_g = let
    t65484_tp = t5809_g("!x. (--x) <= &0 <=> &0 <= x")
    t65485_ar = (t65484_tp, t65434_g)
    t9927_g(t65485_ar)
end
# source real.ml:175:1693876
const t65486_g = let
    t65487_tp = t5809_g("!x. &0 <= (--x) <=> x <= &0")
    t65488_ar = (t65487_tp, t65434_g)
    t9927_g(t65488_ar)
end
# source real.ml:179:1693955
const t65489_g = let
    t65490_tp = t5809_g("!x y. (x = y) \\/ x < y \\/ y < x")
    t65491_ar = (t65490_tp, t65434_g)
    t9927_g(t65491_ar)
end
# source real.ml:183:1694039
const t65492_g = let
    t65493_tp = t5809_g("!x. (x = &0) \\/ (&0 < x) \\/ (&0 < --x)")
    t65494_ar = (t65493_tp, t65434_g)
    t9927_g(t65494_ar)
end
# source real.ml:187:1694133
const t65495_g = let
    t65496_tp = t5809_g("&0 <= &1")
    t65497_ar = (t65496_tp, t65434_g)
    t9927_g(t65497_ar)
end
# source real.ml:191:1694191
const t65498_g = let
    t65499_tp = t5809_g("&0 < &1")
    t65500_ar = (t65499_tp, t65434_g)
    t9927_g(t65500_ar)
end
# source real.ml:195:1694248
const t65501_g = let
    t65502_tp = t5809_g("!x y z. (x + y) <= (x + z) <=> y <= z")
    t65503_ar = (t65502_tp, t65434_g)
    t9927_g(t65503_ar)
end
# source real.ml:199:1694337
const t65504_g = let
    t65505_tp = t5809_g("!x y z. (x + z) <= (y + z) <=> x <= y")
    t65506_ar = (t65505_tp, t65434_g)
    t9927_g(t65506_ar)
end
# source real.ml:203:1694426
const t65507_g = let
    t65508_tp = t5809_g("!w x y z. w < x /\\ y < z ==> (w + y) < (x + z)")
    t65509_ar = (t65508_tp, t65434_g)
    t9927_g(t65509_ar)
end
# source real.ml:207:1694524
const t65510_g = let
    t65511_tp = t5809_g("!w x y z. w <= x /\\ y <= z ==> (w + y) <= (x + z)")
    t65512_ar = (t65511_tp, t65434_g)
    t9927_g(t65512_ar)
end
# source real.ml:211:1694625
const t65513_g = let
    t65514_tp = t11320_g(PCons(t63118_g, PCons(t63856_g, PCons(t63734_g, NIL))))
    t65515_tp = t5809_g("!x y. --x < y <=> &0 < x + y")
    t65516_ar = (t65515_tp, t65514_tp)
    t9927_g(t65516_ar)
end
# source real.ml:215:1694738
const t65517_g = let
    t65518_tp = t11320_g(PCons(t63118_g, PCons(t63811_g, PCons(t63734_g, NIL))))
    t65519_tp = t5809_g("!x y. x < --y <=> x + y < &0")
    t65520_ar = (t65519_tp, t65518_tp)
    t9927_g(t65520_ar)
end
# source real.ml:219:1694851
const t65521_g = let
    t65522_tp = t5809_g("!x y z. y < (x + (--z)) <=> (y + z) < x")
    t65523_ar = (t65522_tp, t65434_g)
    t9927_g(t65523_ar)
end
# source real.ml:223:1694944
const t65524_g = let
    t65525_tp = t5809_g("!x y z. (x + (--y)) < z <=> x < (z + y)")
    t65526_ar = (t65525_tp, t65434_g)
    t9927_g(t65526_ar)
end
# source real.ml:227:1695038
const t65527_g = let
    t65528_tp = t5809_g("!x y. x <= y ==> x < (y + &1)")
    t65529_ar = (t65528_tp, t65434_g)
    t9927_g(t65529_ar)
end
# source real.ml:231:1695119
const t65530_g = let
    t65531_tp = t5809_g("!x y. (x - y) + y = x")
    t65532_ar = (t65531_tp, t65434_g)
    t9927_g(t65532_ar)
end
# source real.ml:235:1695192
const t65533_g = let
    t65534_tp = t5809_g("!x y. y + (x - y) = x")
    t65535_ar = (t65534_tp, t65434_g)
    t9927_g(t65535_ar)
end
# source real.ml:239:1695266
const t65536_g = let
    t65537_tp = t5809_g("!x. x - x = &0")
    t65538_ar = (t65537_tp, t65434_g)
    t9927_g(t65538_ar)
end
# source real.ml:243:1695333
const t65539_g = let
    t65540_tp = t5809_g("!x. &0 <= x + x <=> &0 <= x")
    t65541_ar = (t65540_tp, t65434_g)
    t9927_g(t65541_ar)
end
# source real.ml:247:1695414
const t65542_g = let
    t65543_tp = t5809_g("!x. (--x <= x) <=> (&0 <= x)")
    t65544_ar = (t65543_tp, t65434_g)
    t9927_g(t65544_ar)
end
# source real.ml:251:1695494
const t65545_g = let
    t65546_tp = t5809_g("!x. (x <= --x) <=> (x <= &0)")
    t65547_ar = (t65546_tp, t65434_g)
    t9927_g(t65547_ar)
end
# source real.ml:255:1695574
const t65548_g = let
    t65549_tp = t5809_g("!x. (--x = &0) <=> (x = &0)")
    t65550_ar = (t65549_tp, t65434_g)
    t9927_g(t65550_ar)
end
# source real.ml:259:1695654
const t65551_g = let
    t65552_tp = t5809_g("!x y. (x + y) - x = y")
    t65553_ar = (t65552_tp, t65434_g)
    t9927_g(t65553_ar)
end
# source real.ml:263:1695727
const t65554_g = let
    t65555_tp = t5809_g("!x y. (--x = y) <=> (x = --y)")
    t65556_ar = (t65555_tp, t65434_g)
    t9927_g(t65556_ar)
end
# source real.ml:267:1695807
const t65557_g = let
    t65558_tp = t5809_g("!x. --x = (--(&1)) * x")
    t65559_ar = (t65558_tp, t65434_g)
    t9927_g(t65559_ar)
end
# source real.ml:271:1695884
const t65560_g = let
    t65561_tp = t5809_g("!x y. x < y ==> ~(x = y)")
    t65562_ar = (t65561_tp, t65434_g)
    t9927_g(t65562_ar)
end
# source real.ml:275:1695962
const t65563_g = let
    t65564_tp = t5809_g("!x y. x <= x + y <=> &0 <= y")
    t65565_ar = (t65564_tp, t65434_g)
    t9927_g(t65565_ar)
end
# source real.ml:279:1696042
const t65566_g = let
    t65567_tp = t5809_g("!x y. y <= x + y <=> &0 <= x")
    t65568_ar = (t65567_tp, t65434_g)
    t9927_g(t65568_ar)
end
# source real.ml:283:1696122
const t65569_g = let
    t65570_tp = t5809_g("!x y. x < x + y <=> &0 < y")
    t65571_ar = (t65570_tp, t65434_g)
    t9927_g(t65571_ar)
end
# source real.ml:287:1696200
const t65572_g = let
    t65573_tp = t5809_g("!x y. y < x + y <=> &0 < x")
    t65574_ar = (t65573_tp, t65434_g)
    t9927_g(t65574_ar)
end
# source real.ml:291:1696278
const t65575_g = let
    t65576_tp = t5809_g("!x y. (x - y) - x = --y")
    t65577_ar = (t65576_tp, t65434_g)
    t9927_g(t65577_ar)
end
# source real.ml:295:1696353
const t65578_g = let
    t65579_tp = t5809_g("!x y z. (x + y) < z <=> x < (z - y)")
    t65580_ar = (t65579_tp, t65434_g)
    t9927_g(t65580_ar)
end
# source real.ml:299:1696443
const t65581_g = let
    t65582_tp = t5809_g("!x y z. (x - y) < z <=> x < z + y")
    t65583_ar = (t65582_tp, t65434_g)
    t9927_g(t65583_ar)
end
# source real.ml:303:1696532
const t65584_g = let
    t65585_tp = t5809_g("!x y z. x < (y - z) <=> (x + z) < y")
    t65586_ar = (t65585_tp, t65434_g)
    t9927_g(t65586_ar)
end
# source real.ml:307:1696623
const t65587_g = let
    t65588_tp = t5809_g("!x y z. x <= (y - z) <=> (x + z) <= y")
    t65589_ar = (t65588_tp, t65434_g)
    t9927_g(t65589_ar)
end
# source real.ml:311:1696716
const t65590_g = let
    t65591_tp = t5809_g("!x y z. (x - y) <= z <=> x <= z + y")
    t65592_ar = (t65591_tp, t65434_g)
    t9927_g(t65592_ar)
end
# source real.ml:315:1696807
const t65593_g = let
    t65594_tp = t5809_g("!a b c d. (a + b) - (c + d) = (a - c) + (b - d)")
    t65595_ar = (t65594_tp, t65434_g)
    t9927_g(t65595_ar)
end
# source real.ml:319:1696908
const t65596_g = let
    t65597_tp = t5809_g("!x. &0 - x = --x")
    t65598_ar = (t65597_tp, t65434_g)
    t9927_g(t65598_ar)
end
# source real.ml:323:1696978
const t65599_g = let
    t65600_tp = t5809_g("!x. x - &0 = x")
    t65601_ar = (t65600_tp, t65434_g)
    t9927_g(t65601_ar)
end
# source real.ml:327:1697046
const t65602_g = let
    t65603_tp = t5809_g("!w x y z. w <= x /\\ y < z ==> (w + y) < (x + z)")
    t65604_ar = (t65603_tp, t65434_g)
    t9927_g(t65604_ar)
end
# source real.ml:331:1697146
const t65605_g = let
    t65606_tp = t5809_g("!w x y z. w < x /\\ y <= z ==> w + y < x + z")
    t65607_ar = (t65606_tp, t65434_g)
    t9927_g(t65607_ar)
end
# source real.ml:335:1697242
const t65608_g = let
    t65609_tp = t5809_g("!x y. (--x) - y = --(x + y)")
    t65610_ar = (t65609_tp, t65434_g)
    t9927_g(t65610_ar)
end
# source real.ml:339:1697322
const t65611_g = let
    t65612_tp = t5809_g("!x y. x - (--y) = x + y")
    t65613_ar = (t65612_tp, t65434_g)
    t9927_g(t65613_ar)
end
# source real.ml:343:1697398
const t65614_g = let
    t65615_tp = t5809_g("!x y. (--x) - (--y) = y - x")
    t65616_ar = (t65615_tp, t65434_g)
    t9927_g(t65616_ar)
end
# source real.ml:347:1697478
const t65617_g = let
    t65618_tp = t5809_g("!a b c. (a - b) + (b - c) = a - c")
    t65619_ar = (t65618_tp, t65434_g)
    t9927_g(t65619_ar)
end
# source real.ml:351:1697568
const t65620_g = let
    t65621_tp = t5809_g("!x y z. (x = y - z) <=> (x + z = y)")
    t65622_ar = (t65621_tp, t65434_g)
    t9927_g(t65622_ar)
end
# source real.ml:355:1697659
const t65623_g = let
    t65624_tp = t5809_g("!x y z. (x - y = z) <=> (x = z + y)")
    t65625_ar = (t65624_tp, t65434_g)
    t9927_g(t65625_ar)
end
# source real.ml:359:1697750
const t65626_g = let
    t65627_tp = t5809_g("!x y. x - (x - y) = y")
    t65628_ar = (t65627_tp, t65434_g)
    t9927_g(t65628_ar)
end
# source real.ml:363:1697824
const t65629_g = let
    t65630_tp = t5809_g("!x y. x - (x + y) = --y")
    t65631_ar = (t65630_tp, t65434_g)
    t9927_g(t65631_ar)
end
# source real.ml:367:1697900
const t65632_g = let
    t65633_tp = t5809_g("!x y. (x = y) ==> x <= y")
    t65634_ar = (t65633_tp, t65434_g)
    t9927_g(t65634_ar)
end
# source real.ml:371:1697978
const t65635_g = let
    t65636_tp = t5809_g("!x. &0 < x ==> ~(x = &0)")
    t65637_ar = (t65636_tp, t65434_g)
    t9927_g(t65637_ar)
end
# source real.ml:375:1698056
const t65638_g = let
    t65639_tp = t5809_g("!x y. (x + y) * (x - y) = (x * x) - (y * y)")
    t65640_ar = (t65639_tp, t65434_g)
    t9927_g(t65640_ar)
end
# source real.ml:379:1698150
const t65641_g = let
    t65642_tp = t5809_g("!x y. (--x = --y) <=> (x = y)")
    t65643_ar = (t65642_tp, t65434_g)
    t9927_g(t65643_ar)
end
# source real.ml:383:1698231
const t65644_g = let
    t65645_tp = t5809_g("!x y. --x < --y <=> y < x")
    t65646_ar = (t65645_tp, t65434_g)
    t9927_g(t65646_ar)
end
# source real.ml:387:1698308
const t65647_g = let
    t65648_tp = t5809_g("!x y z. x * (y - z) = x * y - x * z")
    t65649_ar = (t65648_tp, t65434_g)
    t9927_g(t65649_ar)
end
# source real.ml:391:1698400
const t65650_g = let
    t65651_tp = t5809_g("!x y z. (x - y) * z = x * z - y * z")
    t65652_ar = (t65651_tp, t65434_g)
    t9927_g(t65652_ar)
end
# source real.ml:399:1698733
const t65653_g = let
    t65654_tp = t5809_g("!x. (abs(x) = &0) <=> (x = &0)")
    t65655_ar = (t65654_tp, t65434_g)
    t9927_g(t65655_ar)
end
# source real.ml:403:1698816
const t65656_g = let
    t65657_tp = t5809_g("abs(&0) = &0")
    t65658_ar = (t65657_tp, t65434_g)
    t9927_g(t65658_ar)
end
# source real.ml:407:1698878
const t65659_g = let
    t65660_tp = t5809_g("abs(&1) = &1")
    t65661_ar = (t65660_tp, t65434_g)
    t9927_g(t65661_ar)
end
# source real.ml:411:1698940
const t65662_g = let
    t65663_tp = t5809_g("!x y. abs(x + y) <= abs(x) + abs(y)")
    t65664_ar = (t65663_tp, t65434_g)
    t9927_g(t65664_ar)
end
# source real.ml:415:1699032
const t65665_g = let
    t65666_tp = t5809_g("!x y z.abs(x) + abs(y - x) <= z ==> abs(y) <= z")
    t65667_ar = (t65666_tp, t65434_g)
    t9927_g(t65667_ar)
end
# source real.ml:419:1699139
const t65668_g = let
    t65669_tp = t5809_g("!x y z.abs(x) + abs(y - x) < z ==> abs(y) < z")
    t65670_ar = (t65669_tp, t65434_g)
    t9927_g(t65670_ar)
end
# source real.ml:423:1699244
const t65671_g = let
    t65672_tp = t5809_g("!x. &0 <= abs(x)")
    t65673_ar = (t65672_tp, t65434_g)
    t9927_g(t65673_ar)
end
# source real.ml:427:1699312
const t65674_g = let
    t65675_tp = t5809_g("!x y. abs(x - y) = abs(y - x)")
    t65676_ar = (t65675_tp, t65434_g)
    t9927_g(t65676_ar)
end
# source real.ml:431:1699393
const t65677_g = let
    t65678_tp = t5809_g("!x. ~(x = &0) <=> &0 < abs(x)")
    t65679_ar = (t65678_tp, t65434_g)
    t9927_g(t65679_ar)
end
# source real.ml:435:1699473
const t65680_g = let
    t65681_tp = t5809_g("!x. abs(abs(x)) = abs(x)")
    t65682_ar = (t65681_tp, t65434_g)
    t9927_g(t65682_ar)
end
# source real.ml:439:1699549
const t65683_g = let
    t65684_tp = t5809_g("!x. x <= abs(x)")
    t65685_ar = (t65684_tp, t65434_g)
    t9927_g(t65685_ar)
end
# source real.ml:443:1699615
const t65686_g = let
    t65687_tp = t5809_g("!x. (abs(x) = x) <=> &0 <= x")
    t65688_ar = (t65687_tp, t65434_g)
    t9927_g(t65688_ar)
end
# source real.ml:447:1699696
const t65689_g = let
    t65690_tp = t5809_g("!x y d. &0 < d /\\ ((x - d) < y) /\\ (y < (x + d)) <=> abs(y - x) < d")
    t65691_ar = (t65690_tp, t65434_g)
    t9927_g(t65691_ar)
end
# source real.ml:451:1699819
const t65692_g = let
    t65693_tp = t5809_g("!x y d. abs(x - y) < d ==> y < (x + d)")
    t65694_ar = (t65693_tp, t65434_g)
    t9927_g(t65694_ar)
end
# source real.ml:455:1699911
const t65695_g = let
    t65696_tp = t5809_g("!x y. abs(x - y) < abs(y) ==> ~(x = &0)")
    t65697_ar = (t65696_tp, t65434_g)
    t9927_g(t65697_ar)
end
# source real.ml:459:1700006
const t65698_g = let
    t65699_tp = t5809_g("!x. (x = &0) \\/ &0 < abs(x)")
    t65700_ar = (t65699_tp, t65434_g)
    t9927_g(t65700_ar)
end
# source real.ml:463:1700087
const t65701_g = let
    t65702_tp = t5809_g("!x y z. x < z /\\ (abs(y - x)) < (z - x) ==> y < z")
    t65703_ar = (t65702_tp, t65434_g)
    t9927_g(t65703_ar)
end
# source real.ml:467:1700193
const t65704_g = let
    t65705_tp = t5809_g("!x y. abs(x - y) < y ==> &0 < x")
    t65706_ar = (t65705_tp, t65434_g)
    t9927_g(t65706_ar)
end
# source real.ml:471:1700277
const t65707_g = let
    t65708_tp = t5809_g("!x y. abs(x - y) < --y ==> x < &0")
    t65709_ar = (t65708_tp, t65434_g)
    t9927_g(t65709_ar)
end
# source real.ml:475:1700364
const t65710_g = let
    t65711_tp = t5809_g("!x y h. abs(h) < (abs(y) - abs(x)) ==> abs(x + h) < abs(y)")
    t65712_ar = (t65711_tp, t65434_g)
    t9927_g(t65712_ar)
end
# source real.ml:479:1700477
const t65713_g = let
    t65714_tp = t5809_g("!x y. (abs(x) - abs(y)) <= abs(x - y)")
    t65715_ar = (t65714_tp, t65434_g)
    t9927_g(t65715_ar)
end
# source real.ml:483:1700566
const t65716_g = let
    t65717_tp = t5809_g("!x y. abs(abs(x) - abs(y)) <= abs(x - y)")
    t65718_ar = (t65717_tp, t65434_g)
    t9927_g(t65718_ar)
end
# source real.ml:487:1700662
const t65719_g = let
    t65720_tp = t5809_g("!x0 x y0 y. x0 < y0 /\\ &2 * abs(x - x0) < (y0 - x0) /\\\n                          &2 * abs(y - y0) < (y0 - x0)\n        ==> x < y")
    t65721_ar = (t65720_tp, t65434_g)
    t9927_g(t65721_ar)
end
# source real.ml:493:1700846
const t65722_g = let
    t65723_tp = t5809_g("!x k. abs(x) <= k <=> --k <= x /\\ x <= k")
    t65724_ar = (t65723_tp, t65434_g)
    t9927_g(t65724_ar)
end
# source real.ml:497:1700941
const t65725_g = let
    t65726_tp = t5809_g("!x k. --k <= x /\\ x <= k <=> abs(x) <= k")
    t65727_ar = (t65726_tp, t65434_g)
    t9927_g(t65727_ar)
end
# source real.ml:501:1701035
const t65728_g = let
    t65729_tp = t5809_g("!x k. --k < x /\\ x < k <=> abs(x) < k")
    t65730_ar = (t65729_tp, t65434_g)
    t9927_g(t65730_ar)
end
# source real.ml:509:1701367
const t65731_g = let
    t65732_tp = t5809_g("!x y. min x y = --(max (--x) (--y))")
    t65733_ar = (t65732_tp, t65434_g)
    t9927_g(t65733_ar)
end
# source real.ml:513:1701454
const t65734_g = let
    t65735_tp = t5809_g("!x y. max x y = --(min (--x) (--y))")
    t65736_ar = (t65735_tp, t65434_g)
    t9927_g(t65736_ar)
end
# source real.ml:517:1701541
const t65737_g = let
    t65738_tp = t5809_g("!x y. x <= max x y /\\ y <= max x y")
    t65739_ar = (t65738_tp, t65434_g)
    t9927_g(t65739_ar)
end
# source real.ml:521:1701627
const t65740_g = let
    t65741_tp = t5809_g("!x y. min x y <= x /\\ min x y <= y")
    t65742_ar = (t65741_tp, t65434_g)
    t9927_g(t65742_ar)
end
# source real.ml:525:1701713
const t65743_g = let
    t65744_tp = t5809_g("!x y. max x y = max y x")
    t65745_ar = (t65744_tp, t65434_g)
    t9927_g(t65745_ar)
end
# source real.ml:529:1701788
const t65746_g = let
    t65747_tp = t5809_g("!x y. min x y = min y x")
    t65748_ar = (t65747_tp, t65434_g)
    t9927_g(t65748_ar)
end
# source real.ml:533:1701863
const t65749_g = let
    t65750_tp = t5809_g("!x y z. z <= max x y <=> z <= x \\/ z <= y")
    t65751_ar = (t65750_tp, t65434_g)
    t9927_g(t65751_ar)
end
# source real.ml:537:1701955
const t65752_g = let
    t65753_tp = t5809_g("!x y z. z <= min x y <=> z <= x /\\ z <= y")
    t65754_ar = (t65753_tp, t65434_g)
    t9927_g(t65754_ar)
end
# source real.ml:541:1702047
const t65755_g = let
    t65756_tp = t5809_g("!x y z. z < max x y <=> z < x \\/ z < y")
    t65757_ar = (t65756_tp, t65434_g)
    t9927_g(t65757_ar)
end
# source real.ml:545:1702136
const t65758_g = let
    t65759_tp = t5809_g("!x y z. z < min x y <=> z < x /\\ z < y")
    t65760_ar = (t65759_tp, t65434_g)
    t9927_g(t65760_ar)
end
# source real.ml:549:1702225
const t65761_g = let
    t65762_tp = t5809_g("!x y z. max x y <= z <=> x <= z /\\ y <= z")
    t65763_ar = (t65762_tp, t65434_g)
    t9927_g(t65763_ar)
end
# source real.ml:553:1702317
const t65764_g = let
    t65765_tp = t5809_g("!x y z. min x y <= z <=> x <= z \\/ y <= z")
    t65766_ar = (t65765_tp, t65434_g)
    t9927_g(t65766_ar)
end
# source real.ml:557:1702409
const t65767_g = let
    t65768_tp = t5809_g("!x y z. max x y < z <=> x < z /\\ y < z")
    t65769_ar = (t65768_tp, t65434_g)
    t9927_g(t65769_ar)
end
# source real.ml:561:1702498
const t65770_g = let
    t65771_tp = t5809_g("!x y z. min x y < z <=> x < z \\/ y < z")
    t65772_ar = (t65771_tp, t65434_g)
    t9927_g(t65772_ar)
end
# source real.ml:565:1702587
const t65773_g = let
    t65774_tp = t5809_g("!x y z. max x (max y z) = max (max x y) z")
    t65775_ar = (t65774_tp, t65434_g)
    t9927_g(t65775_ar)
end
# source real.ml:569:1702682
const t65776_g = let
    t65777_tp = t5809_g("!x y z. min x (min y z) = min (min x y) z")
    t65778_ar = (t65777_tp, t65434_g)
    t9927_g(t65778_ar)
end
# source real.ml:573:1702777
const t65779_g = let
    t65780_tp = t5809_g("(max x y = max y x) /\\\n   (max (max x y) z = max x (max y z)) /\\\n   (max x (max y z) = max y (max x z)) /\\\n   (max x x = x) /\\\n   (max x (max x y) = max x y)")
    t65781_ar = (t65780_tp, t65434_g)
    t9927_g(t65781_ar)
end
# source real.ml:581:1702986
const t65782_g = let
    t65783_tp = t5809_g("(min x y = min y x) /\\\n   (min (min x y) z = min x (min y z)) /\\\n   (min x (min y z) = min y (min x z)) /\\\n   (min x x = x) /\\\n   (min x (min x y) = min x y)")
    t65784_ar = (t65783_tp, t65434_g)
    t9927_g(t65784_ar)
end
# source real.ml:593:1703436
const t65785_g = let
    l65786_pth = (((t11273_g))(PCons(t11517_g, NIL)))(t63050_g)
    (t65787_a) -> begin
    @nospecialize t65787_a
        t65788_ar = ((t6839_g))(t65787_a)
        t65789_ar = (((t8160_g))(l65786_pth))(t65788_ar)
    return t6921_g(t65789_ar)
end
end
# source real.ml:597:1703567
const t65790_g = let
    l65791_pth = (((t11273_g))(PCons(t11517_g, NIL)))(t64343_g)
    (t65792_a) -> begin
    @nospecialize t65792_a
        t65793_ar = ((t6839_g))(t65792_a)
        t65794_ar = (((t8160_g))(l65791_pth))(t65793_ar)
    return t6921_g(t65794_ar)
end
end
# source real.ml:605:1703941
const t65795_g = let
    t65796_ar = ((t11330_g))(PCons(t63124_g, PCons(t63777_g, PCons(t63773_g, PCons(t63769_g, NIL)))))
    t65797_c = ((t6377_g))(t63905_g)
    t65798_ar = PCons(t65797_c, NIL)
    t65799_c = t11311_g(t5990_g, t65798_ar)
    t65800_c = PCons(t65799_c, PCons(t8567_g, NIL))
    t65801_c = ((t6377_g))(t63905_g)
    t65802_ar = PCons(t65801_c, NIL)
    t65803_c = t11311_g(t5990_g, t65802_ar)
    t65804_c = PCons(t65803_c, t65800_c)
    t65805_ar = PCons(t8567_g, t65804_c)
    t65806_ar = t11320_g(PCons(t63777_g, PCons(t63773_g, PCons(t63769_g, NIL))))
    t65807_ar = ((t476_g))(t6508_g)
    t65808_ar = t8160_g(t63053_g)
    t65809_ar = (((t301_g))(t9046_g))(t65808_ar)
    t65810_ar = (((t301_g))(t65809_ar))(t65807_ar)
    t65811_ar = (((t301_g))(t65810_ar))(t374_g)
    t65812_ar = ((t8720_g))(t65811_ar)
    t65813_c = ((t6377_g))(t63905_g)
    t65814_ar = PCons(t65813_c, NIL)
    t65815_ar = (((t301_g))(t5977_g))(t5977_g)
    t65816_c = t11311_g(t65815_ar, t65814_ar)
    t65817_c = PCons(t65816_c, NIL)
    t65818_ar = PCons(t8567_g, t65817_c)
    t65819_ar = t5809_g("y:real")
    t65820_ar = (((t6794_g))(t65819_ar))(t64456_g)
    t65821_ar = t9309_g(t65820_ar)
    t65822_ar = (((t8549_g))(t65821_ar))(t65818_ar)
    t65823_c = ((t6377_g))(t63905_g)
    t65824_ar = PCons(t65823_c, NIL)
    t65825_ar = (((t301_g))(t5977_g))(t5990_g)
    t65826_c = t11311_g(t65825_ar, t65824_ar)
    t65827_c = PCons(t65826_c, NIL)
    t65828_ar = PCons(t8567_g, t65827_c)
    t65829_ar = t5809_g("x:real")
    t65830_ar = (((t6794_g))(t65829_ar))(t64456_g)
    t65831_ar = t9309_g(t65830_ar)
    t65832_ar = ((t8574_g))(t9225_g)
    t65833_ar = (((t8548_g))(t65832_ar))(t65831_ar)
    t65834_ar = (((t8549_g))(t65833_ar))(t65828_ar)
    t65835_ar = (((t8548_g))(t65834_ar))(t65822_ar)
    t65836_ar = (((t8548_g))(t65835_ar))(t65812_ar)
    t65837_ar = (((t8548_g))(t65836_ar))(t65806_ar)
    t65838_ar = (((t8548_g))(t65837_ar))(t9020_g)
    t65839_ar = (((t8549_g))(t65838_ar))(t65805_ar)
    t65840_tp = (((t8548_g))(t65839_ar))(t65796_ar)
    t65841_tp = t5809_g("!x y. abs(x * y) = abs(x) * abs(y)")
    t65842_ar = (t65841_tp, t65840_tp)
    t9927_g(t65842_ar)
end
# source real.ml:622:1704671
const t65843_g = let
    t65844_ar = ((t11330_g))(NIL)
    t65845_ar = t9360_g(t63053_g)
    t65846_ar = t11320_g(PCons(t63126_g, PCons(t64504_g, NIL)))
    t65847_tp = t5809_g("n:num")
    t65848_tp = t5809_g("n:num")
    t65849_ar = (t65848_tp, t65847_tp)
    t65850_ar = ((t9106_g))(t65849_ar)
    t65851_ar = ((t8574_g))(t9550_g)
    t65852_ar = (((t8548_g))(t65851_ar))(t65850_ar)
    t65853_ar = (((t8548_g))(t65852_ar))(t43188_g)
    t65854_ar = (((t8548_g))(t65853_ar))(t65846_ar)
    t65855_ar = (((t8548_g))(t65854_ar))(t65845_ar)
    t65856_tp = (((t8548_g))(t65855_ar))(t65844_ar)
    t65857_tp = t5809_g("!x n. &0 <= x ==> &0 <= x pow n")
    t65858_ar = (t65857_tp, t65856_tp)
    t9927_g(t65858_ar)
end
# source real.ml:628:1704896
const t65859_g = let
    t65860_ar = ((t11330_g))(NIL)
    t65861_ar = t9360_g(t65430_g)
    t65862_ar = t11320_g(PCons(t63126_g, PCons(t65498_g, NIL)))
    t65863_tp = t5809_g("n:num")
    t65864_tp = t5809_g("n:num")
    t65865_ar = (t65864_tp, t65863_tp)
    t65866_ar = ((t9106_g))(t65865_ar)
    t65867_ar = ((t8574_g))(t9550_g)
    t65868_ar = (((t8548_g))(t65867_ar))(t65866_ar)
    t65869_ar = (((t8548_g))(t65868_ar))(t43188_g)
    t65870_ar = (((t8548_g))(t65869_ar))(t65862_ar)
    t65871_ar = (((t8548_g))(t65870_ar))(t65861_ar)
    t65872_tp = (((t8548_g))(t65871_ar))(t65860_ar)
    t65873_tp = t5809_g("!x n. &0 < x ==> &0 < x pow n")
    t65874_ar = (t65873_tp, t65872_tp)
    t9927_g(t65874_ar)
end
# source real.ml:634:1705121
const t65875_g = let
    t65876_ar = ((t11330_g))(PCons(t63126_g, PCons(t63901_g, PCons(t65795_g, NIL))))
    t65877_ar = (((t8548_g))(t9225_g))(t43188_g)
    t65878_tp = (((t8548_g))(t65877_ar))(t65876_ar)
    t65879_tp = t5809_g("!x n. abs(x pow n) = abs(x) pow n")
    t65880_ar = (t65879_tp, t65878_tp)
    t9927_g(t65880_ar)
end
# source real.ml:639:1705276
const t65881_g = let
    t65882_c = ((t6377_g))(t65647_g)
    t65883_ar = PCons(t65882_c, PCons(t65599_g, PCons(t63053_g, NIL)))
    t65884_ar = t11320_g(t65883_ar)
    t65885_ar = t5809_g("x <= y <=> &0 <= y - x")
    t65886_c = ((t65320_g))(t65885_ar)
    t65887_ar = PCons(t65886_c, NIL)
    t65888_ar = t11326_g(t65887_ar)
    t65889_tp = (((t8548_g))(t65888_ar))(t65884_ar)
    t65890_tp = t5809_g("!x y z. &0 <= x /\\ y <= z ==> x * y <= x * z")
    t65891_ar = (t65890_tp, t65889_tp)
    t9927_g(t65891_ar)
end
# source real.ml:644:1705483
const t65892_g = let
    t65893_tp = t17435_g(PCons(t63044_g, PCons(t65881_g, NIL)))
    t65894_tp = t5809_g("!x y z. x <= y /\\ &0 <= z ==> x * z <= y * z")
    t65895_ar = (t65894_tp, t65893_tp)
    t9927_g(t65895_ar)
end
# source real.ml:648:1705602
const t65896_g = let
    t65897_c = ((t6377_g))(t65647_g)
    t65898_ar = PCons(t65897_c, PCons(t65599_g, PCons(t65430_g, NIL)))
    t65899_ar = t11320_g(t65898_ar)
    t65900_ar = t5809_g("x < y <=> &0 < y - x")
    t65901_c = ((t65320_g))(t65900_ar)
    t65902_ar = PCons(t65901_c, NIL)
    t65903_ar = t11326_g(t65902_ar)
    t65904_tp = (((t8548_g))(t65903_ar))(t65899_ar)
    t65905_tp = t5809_g("!x y z. &0 < x /\\ y < z ==> x * y < x * z")
    t65906_ar = (t65905_tp, t65904_tp)
    t9927_g(t65906_ar)
end
# source real.ml:653:1705804
const t65907_g = let
    t65908_tp = t17435_g(PCons(t63044_g, PCons(t65896_g, NIL)))
    t65909_tp = t5809_g("!x y z. x < y /\\ &0 < z ==> x * z < y * z")
    t65910_ar = (t65909_tp, t65908_tp)
    t9927_g(t65910_ar)
end
# source real.ml:657:1705920
const t65911_g = let
    t65912_c = ((t6377_g))(t65647_g)
    t65913_ar = PCons(t65912_c, PCons(t64429_g, PCons(t65599_g, NIL)))
    t65914_ar = t11320_g(t65913_ar)
    t65915_ar = t5809_g("(x = y) <=> (x - y = &0)")
    t65916_c = ((t65320_g))(t65915_ar)
    t65917_ar = PCons(t65916_c, NIL)
    t65918_ar = t11326_g(t65917_ar)
    t65919_ar = ((t8574_g))(t9225_g)
    t65920_ar = (((t8548_g))(t65919_ar))(t65918_ar)
    t65921_tp = (((t8548_g))(t65920_ar))(t65914_ar)
    t65922_tp = t5809_g("!x y z. (x * y = x * z) <=> (x = &0) \\/ (y = z)")
    t65923_ar = (t65922_tp, t65921_tp)
    t9927_g(t65923_ar)
end
# source real.ml:663:1706161
const t65924_g = let
    t65925_tp = ((t40967_g))(PCons(t65911_g, PCons(t63044_g, NIL)))
    t65926_tp = t5809_g("!x y z. (x * z = y * z) <=> (x = y) \\/ (z = &0)")
    t65927_ar = (t65926_tp, t65925_tp)
    t9927_g(t65927_ar)
end
# source real.ml:667:1706295
const t65928_g = let
    t65929_ar = (((t301_g))(t8859_g))(t5870_g)
    t65930_ar = t9477_g(t65929_ar)
    t65931_ar = ((t11330_g))(PCons(t65924_g, NIL))
    t65932_ar = t8160_g(t63055_g)
    t65933_ar = (((t301_g))(t8981_g))(t5870_g)
    t65934_ar = (((t301_g))(t65933_ar))(t65932_ar)
    t65935_ar = ((t8739_g))(t65934_ar)
    t65936_ar = ((t11330_g))(PCons(t63761_g, PCons(t63056_g, PCons(t48297_g, NIL))))
    t65937_ar = t5809_g("y = &0")
    t65938_ar = t13728_g(t65937_ar)
    t65939_ar = ((t8574_g))(t9225_g)
    t65940_ar = (((t8548_g))(t65939_ar))(t65938_ar)
    t65941_ar = (((t8548_g))(t65940_ar))(t65936_ar)
    t65942_ar = (((t8548_g))(t65941_ar))(t65935_ar)
    t65943_ar = (((t8548_g))(t65942_ar))(t65931_ar)
    t65944_tp = (((t8548_g))(t65943_ar))(t65930_ar)
    t65945_tp = t5809_g("!x y. (x * y = &1) ==> (inv(y) = x)")
    t65946_ar = (t65945_tp, t65944_tp)
    t9927_g(t65946_ar)
end
# source real.ml:676:1706625
const t65947_g = let
    t65948_ar = ((t9342_g))(t65928_g)
    t65949_ar = t11326_g(PCons(t63044_g, NIL))
    t65950_tp = (((t8548_g))(t65949_ar))(t65948_ar)
    t65951_tp = t5809_g("!x y. (x * y = &1) ==> (inv(x) = y)")
    t65952_ar = (t65951_tp, t65950_tp)
    t9927_g(t65952_ar)
end
# source real.ml:681:1706777
const t65953_g = let
    t65954_tp = ((t40967_g))(PCons(t63054_g, PCons(t63055_g, PCons(t65947_g, NIL))))
    t65955_tp = t5809_g("!x. inv(inv x) = x")
    t65956_ar = (t65955_tp, t65954_tp)
    t9927_g(t65956_ar)
end
# source real.ml:685:1706887
const t65957_g = let
    t65958_tp = t17435_g(PCons(t65953_g, NIL))
    t65959_tp = t5809_g("!x y. inv(x) = inv(y) <=> x = y")
    t65960_ar = (t65959_tp, t65958_tp)
    t9927_g(t65960_ar)
end
# source real.ml:689:1706979
const t65961_g = let
    t65962_ar = ((t11330_g))(PCons(t63054_g, NIL))
    t65963_c = ((t6377_g))(t65953_g)
    t65964_ar = PCons(t65963_c, NIL)
    t65965_ar = t11326_g(t65964_ar)
    t65966_ar = ((t11330_g))(PCons(t63054_g, NIL))
    t65967_ar = (((t8548_g))(t9225_g))(t9062_g)
    t65968_ar = (((t8548_g))(t65967_ar))(t9020_g)
    t65969_ar = (((t8548_g))(t65968_ar))(t65966_ar)
    t65970_ar = (((t8548_g))(t65969_ar))(t65965_ar)
    t65971_tp = (((t8548_g))(t65970_ar))(t65962_ar)
    t65972_tp = t5809_g("!x. inv(x) = &0 <=> x = &0")
    t65973_ar = (t65972_tp, t65971_tp)
    t9927_g(t65973_ar)
end
# source real.ml:694:1707187
const t65974_g = let
    t65975_c = t11320_g(PCons(t65517_g, PCons(t63042_g, PCons(t65328_g, PCons(t48349_g, NIL)))))
    t65976_c = PCons(t65975_c, NIL)
    t65977_ar = t5809_g("&0 < x")
    t65978_ar = ((t9082_g))(t65977_ar)
    t65979_ar = t9360_g(t63055_g)
    t65980_ar = (((t8548_g))(t65979_ar))(t65978_ar)
    t65981_c = (((t8548_g))(t65980_ar))(t65434_g)
    t65982_ar = PCons(t65981_c, t65976_c)
    t65983_ar = t5809_g("inv(x) * x = &1")
    t65984_ar = (((t9575_g))(t65983_ar))(t8981_g)
    t65985_c = t11320_g(PCons(t63777_g, NIL))
    t65986_c = PCons(t65985_c, NIL)
    t65987_ar = ((t11330_g))(NIL)
    t65988_ar = t9360_g(t65430_g)
    t65989_c = (((t8548_g))(t65988_ar))(t65987_ar)
    t65990_ar = PCons(t65989_c, t65986_c)
    t65991_ar = t5809_g("&0 < --(inv x) * x")
    t65992_ar = (((t9575_g))(t65991_ar))(t9046_g)
    t65993_ar = (((t8548_g))(t9020_g))(t65992_ar)
    t65994_c = (((t8549_g))(t65993_ar))(t65990_ar)
    t65995_c = PCons(t65994_c, NIL)
    t65996_ar = ((t11330_g))(NIL)
    t65997_ar = t11270_g(PCons(t65961_g, NIL))
    t65998_ar = ((t8749_g))(t65997_ar)
    t65999_c = (((t8548_g))(t65998_ar))(t65996_ar)
    t66000_ar = PCons(t65999_c, t65995_c)
    t66001_ar = ((t11330_g))(NIL)
    t66002_ar = t5809_g("inv(x)")
    t66003_ar = (((t6794_g))(t66002_ar))(t65492_g)
    t66004_ar = t8648_g(t9476_g, t8694_g, t66003_ar)
    t66005_ar = (((t8548_g))(t9225_g))(t66004_ar)
    t66006_ar = (((t8548_g))(t66005_ar))(t66001_ar)
    t66007_ar = (((t8549_g))(t66006_ar))(t66000_ar)
    t66008_ar = (((t8548_g))(t66007_ar))(t65984_ar)
    t66009_tp = (((t8549_g))(t66008_ar))(t65982_ar)
    t66010_tp = t5809_g("!x. &0 < x ==> &0 < inv(x)")
    t66011_ar = (t66010_tp, t66009_tp)
    t9927_g(t66011_ar)
end
# source real.ml:708:1707799
const t66012_g = let
    t66013_tp = ((t40967_g))(PCons(t65953_g, PCons(t65974_g, NIL)))
    t66014_tp = t5809_g("!x. &0 < inv x <=> &0 < x")
    t66015_ar = (t66014_tp, t66013_tp)
    t9927_g(t66015_ar)
end
# source real.ml:712:1707898
const t66016_g = let
    t66017_ar = ((t11330_g))(NIL)
    t66018_ar = t9360_g(t63055_g)
    t66019_ar = t11320_g(PCons(t63777_g, PCons(t63773_g, PCons(t63769_g, NIL))))
    t66020_ar = t9360_g(t65928_g)
    t66021_ar = ((t11330_g))(PCons(t63807_g, PCons(t63054_g, NIL)))
    t66022_ar = t5809_g("x = &0")
    t66023_ar = t13728_g(t66022_ar)
    t66024_ar = (((t8548_g))(t9225_g))(t66023_ar)
    t66025_ar = (((t8548_g))(t66024_ar))(t66021_ar)
    t66026_ar = (((t8548_g))(t66025_ar))(t66020_ar)
    t66027_ar = (((t8548_g))(t66026_ar))(t66019_ar)
    t66028_ar = (((t8548_g))(t66027_ar))(t66018_ar)
    t66029_tp = (((t8548_g))(t66028_ar))(t66017_ar)
    t66030_tp = t5809_g("!x. inv(--x) = --(inv x)")
    t66031_ar = (t66030_tp, t66029_tp)
    t9927_g(t66031_ar)
end
# source real.ml:720:1708201
const t66032_g = let
    t66033_ar = t17435_g(PCons(t65961_g, NIL))
    t66034_ar = t11320_g(PCons(t64372_g, PCons(t66012_g, PCons(t65961_g, NIL))))
    t66035_tp = (((t8548_g))(t66034_ar))(t66033_ar)
    t66036_tp = t5809_g("!x. &0 <= inv x <=> &0 <= x")
    t66037_ar = (t66036_tp, t66035_tp)
    t9927_g(t66037_ar)
end
# source real.ml:725:1708354
const t66038_g = let
    t66039_tp = t11320_g(PCons(t66032_g, NIL))
    t66040_tp = t5809_g("!x. &0 <= x ==> &0 <= inv(x)")
    t66041_ar = (t66040_tp, t66039_tp)
    t9927_g(t66041_ar)
end
# source real.ml:729:1708446
const t66042_g = let
    t66043_ar = t11320_g(PCons(t63055_g, NIL))
    t66044_ar = t11326_g(PCons(t63044_g, NIL))
    t66045_tp = (((t8548_g))(t66044_ar))(t66043_ar)
    t66046_tp = t5809_g("!x. ~(x = &0) ==> (x * inv(x) = &1)")
    t66047_ar = (t66046_tp, t66045_tp)
    t9927_g(t66047_ar)
end
# source real.ml:734:1708584
const t66048_g = let
    t66049_ar = t11320_g(PCons(t63046_g, NIL))
    t66050_ar = t9360_g(t65947_g)
    t66051_tp = (((t8548_g))(t66050_ar))(t66049_ar)
    t66052_tp = t5809_g("inv(&1) = &1")
    t66053_ar = (t66052_tp, t66051_tp)
    t9927_g(t66053_ar)
end
# source real.ml:739:1708696
const t66054_g = let
    t66055_tp = t17435_g(PCons(t65953_g, PCons(t66048_g, NIL)))
    t66056_tp = t5809_g("!x. inv(x) = &1 <=> x = &1")
    t66057_ar = (t66056_tp, t66055_tp)
    t9927_g(t66057_ar)
end
# source real.ml:743:1708796
const t66058_g = let
    t66059_tp = t11320_g(PCons(t63128_g, PCons(t66048_g, PCons(t64474_g, NIL))))
    t66060_tp = t5809_g("!x. x / &1 = x")
    t66061_ar = (t66060_tp, t66059_tp)
    t9927_g(t66061_ar)
end
# source real.ml:747:1708893
const t66062_g = let
    t66063_ar = t11320_g(PCons(t63128_g, PCons(t66042_g, NIL)))
    t66064_tp = (((t8548_g))(t9225_g))(t66063_ar)
    t66065_tp = t5809_g("!x. ~(x = &0) ==> (x / x = &1)")
    t66066_ar = (t66065_tp, t66064_tp)
    t9927_g(t66066_ar)
end
# source real.ml:751:1709011
const t66067_g = let
    t66068_c = ((t6377_g))(t63045_g)
    t66069_c = PCons(t66068_c, PCons(t63055_g, PCons(t64474_g, NIL)))
    t66070_ar = PCons(t63128_g, t66069_c)
    t66071_tp = t11388_g(t66070_ar)
    t66072_tp = t5809_g("!x y. ~(y = &0) ==> ((x / y) * y = x)")
    t66073_ar = (t66072_tp, t66071_tp)
    t9927_g(t66073_ar)
end
# source real.ml:755:1709155
const t66074_g = let
    t66075_ar = t11320_g(PCons(t66067_g, NIL))
    t66076_ar = t11326_g(PCons(t63044_g, NIL))
    t66077_tp = (((t8548_g))(t66076_ar))(t66075_ar)
    t66078_tp = t5809_g("!x y. ~(y = &0) ==> (y * (x / y) = x)")
    t66079_ar = (t66078_tp, t66077_tp)
    t9927_g(t66079_ar)
end
# source real.ml:759:1709293
const t66080_g = let
    t66081_ar = ((t11397_g))(PCons(t66074_g, PCons(t64474_g, NIL)))
    t66082_ar = t5809_g("( * ) (y:real)")
    t66083_ar = t5853_g(t66082_ar)
    t66084_ar = (((t301_g))(t9046_g))(t66083_ar)
    t66085_ar = t9477_g(t66084_ar)
    t66086_c = ((t6377_g))(t63128_g)
    t66087_ar = PCons(t66086_c, PCons(t66062_g, NIL))
    t66088_ar = ((t11397_g))(t66087_ar)
    t66089_ar = t11320_g(PCons(t63056_g, PCons(t48349_g, NIL)))
    t66090_ar = ((t11330_g))(PCons(t63054_g, PCons(t63761_g, NIL)))
    t66091_ar = t5809_g("y = &0")
    t66092_ar = t13728_g(t66091_ar)
    t66093_ar = ((t11330_g))(PCons(t63765_g, NIL))
    t66094_ar = t5809_g("x = &0")
    t66095_ar = t13728_g(t66094_ar)
    t66096_ar = t11320_g(PCons(t63128_g, NIL))
    t66097_ar = ((t8574_g))(t9225_g)
    t66098_ar = (((t8548_g))(t66097_ar))(t66096_ar)
    t66099_ar = (((t8548_g))(t66098_ar))(t66095_ar)
    t66100_ar = (((t8548_g))(t66099_ar))(t66093_ar)
    t66101_ar = (((t8548_g))(t66100_ar))(t66092_ar)
    t66102_ar = (((t8548_g))(t66101_ar))(t66090_ar)
    t66103_ar = (((t8548_g))(t66102_ar))(t66089_ar)
    t66104_ar = (((t8548_g))(t66103_ar))(t9062_g)
    t66105_ar = (((t8548_g))(t66104_ar))(t66088_ar)
    t66106_ar = (((t8548_g))(t66105_ar))(t66085_ar)
    t66107_tp = (((t8548_g))(t66106_ar))(t66081_ar)
    t66108_tp = t5809_g("!x y:real. x / y = &1 <=> x = y /\\ ~(x = &0) /\\ ~(y = &0)")
    t66109_ar = (t66108_tp, t66107_tp)
    t9927_g(t66109_ar)
end
# source real.ml:769:1709782
const t66110_g = let
    t66111_ar = t11320_g(PCons(t65659_g, NIL))
    t66112_ar = t8160_g(t66042_g)
    t66113_ar = (((t301_g))(t8981_g))(t66112_ar)
    t66114_ar = ((t8710_g))(t66113_ar)
    t66115_c = ((t6377_g))(t65795_g)
    t66116_ar = PCons(t66115_c, NIL)
    t66117_ar = t11320_g(t66116_ar)
    t66118_ar = t9360_g(t65947_g)
    t66119_ar = ((t11330_g))(PCons(t63054_g, PCons(t65656_g, NIL)))
    t66120_ar = t5809_g("x = &0")
    t66121_ar = t13728_g(t66120_ar)
    t66122_ar = ((t8871_g))(t6323_g)
    t66123_ar = (((t8548_g))(t9225_g))(t66122_ar)
    t66124_ar = (((t8548_g))(t66123_ar))(t66121_ar)
    t66125_ar = (((t8548_g))(t66124_ar))(t66119_ar)
    t66126_ar = (((t8548_g))(t66125_ar))(t66118_ar)
    t66127_ar = (((t8548_g))(t66126_ar))(t66117_ar)
    t66128_ar = (((t8548_g))(t66127_ar))(t66114_ar)
    t66129_tp = (((t8548_g))(t66128_ar))(t66111_ar)
    t66130_tp = t5809_g("!x. abs(inv x) = inv(abs x)")
    t66131_ar = (t66130_tp, t66129_tp)
    t9927_g(t66131_ar)
end
# source real.ml:778:1710114
const t66132_g = let
    t66133_tp = t11320_g(PCons(t63128_g, PCons(t66110_g, PCons(t65795_g, NIL))))
    t66134_tp = t5809_g("!x y. abs(x / y) = abs(x) / abs(y)")
    t66135_ar = (t66134_tp, t66133_tp)
    t9927_g(t66135_ar)
end
# source real.ml:782:1710235
const t66136_g = let
    t66137_ar = t11320_g(PCons(t63046_g, NIL))
    t66138_ar = t8160_g(t63055_g)
    t66139_ar = (((t301_g))(t8981_g))(t66138_ar)
    t66140_ar = t8736_g(t66139_ar)
    t66141_ar = t5809_g("(a * b) * (c * d) = (a * c) * (b * d)")
    t66142_c = (((t11484_g))(t65395_g))(t66141_ar)
    t66143_ar = PCons(t66142_c, NIL)
    t66144_ar = t11326_g(t66143_ar)
    t66145_ar = t9360_g(t65928_g)
    t66146_ar = ((t11330_g))(PCons(t63054_g, PCons(t63765_g, PCons(t63761_g, NIL))))
    t66147_c = t5809_g("y = &0")
    t66148_c = PCons(t66147_c, NIL)
    t66149_c = t5809_g("x = &0")
    t66150_ar = PCons(t66149_c, t66148_c)
    t66151_ar = t8592_g(t13728_g, t66150_ar)
    t66152_ar = ((t8574_g))(t9225_g)
    t66153_ar = (((t8548_g))(t66152_ar))(t66151_ar)
    t66154_ar = (((t8548_g))(t66153_ar))(t66146_ar)
    t66155_ar = (((t8548_g))(t66154_ar))(t66145_ar)
    t66156_ar = (((t8548_g))(t66155_ar))(t66144_ar)
    t66157_ar = (((t8548_g))(t66156_ar))(t66140_ar)
    t66158_tp = (((t8548_g))(t66157_ar))(t66137_ar)
    t66159_tp = t5809_g("!x y. inv(x * y) = inv(x) * inv(y)")
    t66160_ar = (t66159_tp, t66158_tp)
    t9927_g(t66160_ar)
end
# source real.ml:792:1710648
const t66161_g = let
    t66162_ar = ((t9342_g))(t63044_g)
    t66163_ar = t11320_g(PCons(t63128_g, PCons(t65953_g, PCons(t66136_g, NIL))))
    t66164_tp = (((t8548_g))(t66163_ar))(t66162_ar)
    t66165_tp = t5809_g("!x y. inv(x / y) = y / x")
    t66166_ar = (t66165_tp, t66164_tp)
    t9927_g(t66166_ar)
end
# source real.ml:797:1710796
const t66167_g = let
    t66168_ar = ((t11330_g))(PCons(t63126_g, PCons(t63046_g, PCons(t65395_g, NIL))))
    t66169_ar = (((t8548_g))(t9225_g))(t9225_g)
    t66170_ar = (((t8548_g))(t66169_ar))(t43188_g)
    t66171_tp = (((t8548_g))(t66170_ar))(t66168_ar)
    t66172_tp = t5809_g("!x y n. (x * y) pow n = (x pow n) * (y pow n)")
    t66173_ar = (t66172_tp, t66171_tp)
    t9927_g(t66173_ar)
end
# source real.ml:802:1710975
const t66174_g = let
    t66175_ar = ((t11330_g))(PCons(t63126_g, PCons(t66048_g, PCons(t66136_g, NIL))))
    t66176_ar = (((t8548_g))(t9225_g))(t43188_g)
    t66177_tp = (((t8548_g))(t66176_ar))(t66175_ar)
    t66178_tp = t5809_g("!x n. (inv x) pow n = inv(x pow n)")
    t66179_ar = (t66178_tp, t66177_tp)
    t9927_g(t66179_ar)
end
# source real.ml:807:1711129
const t66180_g = let
    t66181_tp = t11320_g(PCons(t66174_g, NIL))
    t66182_tp = t5809_g("!x n. inv(x pow n) = (inv x) pow n")
    t66183_ar = (t66182_tp, t66181_tp)
    t9927_g(t66183_ar)
end
# source real.ml:811:1711226
const t66184_g = let
    t66185_tp = t11320_g(PCons(t63128_g, PCons(t66167_g, PCons(t66174_g, NIL))))
    t66186_tp = t5809_g("!x y n. (x / y) pow n = (x pow n) / (y pow n)")
    t66187_ar = (t66186_tp, t66185_tp)
    t9927_g(t66187_ar)
end
# source real.ml:815:1711358
const t66188_g = let
    t66189_tp = t11320_g(PCons(t63128_g, PCons(t65961_g, PCons(t64429_g, NIL))))
    t66190_tp = t5809_g("!x y. x / y = &0 <=> x = &0 \\/ y = &0")
    t66191_ar = (t66190_tp, t66189_tp)
    t9927_g(t66191_ar)
end
# source real.ml:819:1711483
const t66192_g = let
    t66193_ar = ((t11330_g))(PCons(t43735_g, PCons(t63126_g, PCons(t63046_g, PCons(t63045_g, NIL)))))
    t66194_ar = (((t8548_g))(t9225_g))(t43188_g)
    t66195_tp = (((t8548_g))(t66194_ar))(t66193_ar)
    t66196_tp = t5809_g("!x m n. x pow (m + n) = x pow m * x pow n")
    t66197_ar = (t66196_tp, t66195_tp)
    t9927_g(t66197_ar)
end
# source real.ml:824:1711661
const t66198_g = let
    t66199_ar = ((t17434_g))(PCons(t64429_g, NIL))
    t66200_ar = t11320_g(PCons(t63126_g, PCons(t63056_g, PCons(t48349_g, NIL))))
    t66201_ar = (((t8548_g))(t9225_g))(t43188_g)
    t66202_ar = (((t8548_g))(t66201_ar))(t66200_ar)
    t66203_tp = (((t8548_g))(t66202_ar))(t66199_ar)
    t66204_tp = t5809_g("!x n. ~(x = &0) ==> ~(x pow n = &0)")
    t66205_ar = (t66204_tp, t66203_tp)
    t9927_g(t66205_ar)
end
# source real.ml:830:1711842
const t66206_g = let
    t66207_ar = ((t11330_g))(NIL)
    t66208_ar = t9360_g(t66198_g)
    t66209_ar = t9360_g(t63055_g)
    t66210_ar = ((t8871_g))(t6323_g)
    t66211_ar = t11320_g(PCons(t63045_g, NIL))
    t66212_c = ((t6377_g))(t63046_g)
    t66213_ar = PCons(t66212_c, NIL)
    t66214_ar = t11311_g(t5990_g, t66213_ar)
    t66215_ar = t11326_g(PCons(t63044_g, NIL))
    t66216_ar = t11320_g(PCons(t63128_g, NIL))
    t66217_ar = t11320_g(PCons(t66192_g, NIL))
    t66218_ar = t11320_g(PCons(t45060_g, NIL))
    t66219_ar = ((t9489_g))(t8981_g)
    t66220_ar = t9477_g(t66219_ar)
    t66221_ar = t11320_g(PCons(t44253_g, NIL))
    t66222_ar = (((t9434_g))(t8694_g))(t9046_g)
    t66223_ar = t9477_g(t66222_ar)
    t66224_ar = ((t8574_g))(t9225_g)
    t66225_ar = (((t8548_g))(t66224_ar))(t66223_ar)
    t66226_ar = (((t8548_g))(t66225_ar))(t66221_ar)
    t66227_ar = (((t8548_g))(t66226_ar))(t66220_ar)
    t66228_ar = (((t8548_g))(t66227_ar))(t66218_ar)
    t66229_ar = (((t8548_g))(t66228_ar))(t66217_ar)
    t66230_ar = (((t8548_g))(t66229_ar))(t66216_ar)
    t66231_ar = (((t8548_g))(t66230_ar))(t66215_ar)
    t66232_ar = (((t8548_g))(t66231_ar))(t66214_ar)
    t66233_ar = (((t8548_g))(t66232_ar))(t66211_ar)
    t66234_ar = (((t8548_g))(t66233_ar))(t8969_g)
    t66235_ar = (((t8548_g))(t66234_ar))(t8963_g)
    t66236_ar = (((t8548_g))(t66235_ar))(t66210_ar)
    t66237_ar = (((t8548_g))(t66236_ar))(t66209_ar)
    t66238_ar = (((t8548_g))(t66237_ar))(t66208_ar)
    t66239_tp = (((t8548_g))(t66238_ar))(t66207_ar)
    t66240_tp = t5809_g("!x m n. ~(x = &0) /\\ m <= n ==> (x pow (n - m) = x pow n / x pow m)")
    t66241_ar = (t66240_tp, t66239_tp)
    t9927_g(t66241_ar)
end
# source real.ml:843:1712444
const t66242_g = let
    t66243_ar = ((t11330_g))(PCons(t63045_g, PCons(t63046_g, NIL)))
    t66244_ar = t8160_g(t65635_g)
    t66245_ar = t8160_g(t63055_g)
    t66246_ar = (((t301_g))(t8694_g))(t66245_ar)
    t66247_ar = (((t301_g))(t66246_ar))(t66244_ar)
    t66248_ar = ((t8710_g))(t66247_ar)
    t66249_ar = t8160_g(t65896_g)
    t66250_ar = (((t301_g))(t9046_g))(t66249_ar)
    t66251_ar = t9477_g(t66250_ar)
    t66252_ar = t8160_g(t65974_g)
    t66253_ar = (((t309_g))(t66252_ar))(t282_g)
    t66254_ar = ((t275_g))(t6508_g)
    t66255_ar = (((t301_g))(t9046_g))(t66254_ar)
    t66256_ar = (((t301_g))(t66255_ar))(t66253_ar)
    t66257_ar = (((t301_g))(t66256_ar))(t6602_g)
    t66258_ar = t9477_g(t66257_ar)
    t66263_ar = t9477_g((t66259_a) -> begin
    @nospecialize t66259_a
        t66260_ar = ((t9046_g))(t66259_a)
        t66261_ar = ((t6550_g))(t66259_a)
        t66262_ar = ((t8694_g))(t66261_ar)
    return (((t8548_g))(t66262_ar))(t66260_ar)
end)
    t66264_ar = ((t8574_g))(t9225_g)
    t66265_ar = (((t8548_g))(t66264_ar))(t66263_ar)
    t66266_ar = (((t8548_g))(t66265_ar))(t66258_ar)
    t66267_ar = (((t8548_g))(t66266_ar))(t66251_ar)
    t66268_ar = (((t8548_g))(t66267_ar))(t66248_ar)
    t66269_tp = (((t8548_g))(t66268_ar))(t66243_ar)
    t66270_tp = t5809_g("!x y z. &0 < x /\\ x * y < x * z ==> y < z")
    t66271_ar = (t66270_tp, t66269_tp)
    t9927_g(t66271_ar)
end
# source real.ml:852:1712882
const t66272_g = let
    t66273_ar = t11320_g(PCons(t66242_g, NIL))
    t66274_ar = t11326_g(PCons(t63044_g, NIL))
    t66275_tp = (((t8548_g))(t66274_ar))(t66273_ar)
    t66276_tp = t5809_g("!x y z. &0 < z /\\ x * z < y * z ==> x < y")
    t66277_ar = (t66276_tp, t66275_tp)
    t9927_g(t66277_ar)
end
# source real.ml:856:1713036
const t66278_g = let
    t66279_ar = ((t11330_g))(NIL)
    t66280_ar = t5809_g("x:real")
    t66281_ar = ((t9224_g))(t66280_ar)
    t66282_ar = t9360_g(t66242_g)
    t66283_ar = ((t11330_g))(NIL)
    t66284_ar = ((t11330_g))(PCons(t64413_g, NIL))
    t66285_ar = t5809_g("x = &0")
    t66286_ar = t13728_g(t66285_ar)
    t66287_ar = t11320_g(PCons(t64372_g, PCons(t65911_g, NIL)))
    t66288_ar = ((t8574_g))(t9225_g)
    t66289_ar = (((t8548_g))(t66288_ar))(t66287_ar)
    t66290_ar = (((t8548_g))(t66289_ar))(t66286_ar)
    t66291_ar = (((t8548_g))(t66290_ar))(t66284_ar)
    t66292_ar = (((t8548_g))(t66291_ar))(t9550_g)
    t66293_ar = (((t8548_g))(t66292_ar))(t66283_ar)
    t66294_ar = (((t8548_g))(t66293_ar))(t9281_g)
    t66295_ar = (((t8548_g))(t66294_ar))(t66282_ar)
    t66296_ar = (((t8548_g))(t66295_ar))(t66281_ar)
    t66297_tp = (((t8548_g))(t66296_ar))(t66279_ar)
    t66298_tp = t5809_g("!x y z. &0 < x /\\ x * y <= x * z ==> y <= z")
    t66299_ar = (t66298_tp, t66297_tp)
    t9927_g(t66299_ar)
end
# source real.ml:864:1713398
const t66300_g = let
    t66301_ar = t11320_g(PCons(t66278_g, NIL))
    t66302_ar = t11326_g(PCons(t63044_g, NIL))
    t66303_tp = (((t8548_g))(t66302_ar))(t66301_ar)
    t66304_tp = t5809_g("!x y z. &0 < z /\\ x * z <= y * z ==> x <= y")
    t66305_ar = (t66304_tp, t66303_tp)
    t9927_g(t66305_ar)
end
# source real.ml:868:1713554
const t66306_g = let
    t66307_tp = t17435_g(PCons(t65892_g, PCons(t66300_g, PCons(t64335_g, NIL))))
    t66308_tp = t5809_g("!x y z. &0 < z ==> (x * z <= y * z <=> x <= y)")
    t66309_ar = (t66308_tp, t66307_tp)
    t9927_g(t66309_ar)
end
# source real.ml:872:1713701
const t66310_g = let
    t66311_tp = t17435_g(PCons(t66306_g, PCons(t63044_g, NIL)))
    t66312_tp = t5809_g("!x y z. &0 < z ==> (z * x <= z * y <=> x <= y)")
    t66313_ar = (t66312_tp, t66311_tp)
    t9927_g(t66313_ar)
end
# source real.ml:876:1713828
const t66314_g = let
    t66315_c = ((t6377_g))(t65471_g)
    t66316_ar = PCons(t66315_c, PCons(t66306_g, NIL))
    t66317_tp = t11388_g(t66316_ar)
    t66318_tp = t5809_g("!x y z. &0 < z ==> (x * z < y * z <=> x < y)")
    t66319_ar = (t66318_tp, t66317_tp)
    t9927_g(t66319_ar)
end
# source real.ml:880:1713956
const t66320_g = let
    t66321_c = ((t6377_g))(t65471_g)
    t66322_ar = PCons(t66321_c, PCons(t66310_g, NIL))
    t66323_tp = t11388_g(t66322_ar)
    t66324_tp = t5809_g("!x y z. &0 < z ==> (z * x < z * y <=> x < y)")
    t66325_ar = (t66324_tp, t66323_tp)
    t9927_g(t66325_ar)
end
# source real.ml:884:1714084
const t66326_g = let
    t66327_tp = t17435_g(PCons(t66310_g, PCons(t66306_g, PCons(t63765_g, PCons(t63761_g, NIL)))))
    t66328_tp = t5809_g("(!x y. &0 < x ==> (&0 <= x * y <=> &0 <= y)) /\\\n   (!x y. &0 < y ==> (&0 <= x * y <=> &0 <= x))")
    t66329_ar = (t66328_tp, t66327_tp)
    t9927_g(t66329_ar)
end
# source real.ml:889:1714294
const t66330_g = let
    t66331_tp = t17435_g(PCons(t66320_g, PCons(t66314_g, PCons(t63765_g, PCons(t63761_g, NIL)))))
    t66332_tp = t5809_g("(!x y. &0 < x ==> (&0 < x * y <=> &0 < y)) /\\\n   (!x y. &0 < y ==> (&0 < x * y <=> &0 < x))")
    t66333_ar = (t66332_tp, t66331_tp)
    t9927_g(t66333_ar)
end
# source real.ml:894:1714500
const t66334_g = let
    t66335_ar = ((t8710_g))(t9046_g)
    t66336_ar = ((t8574_g))(t66335_ar)
    t66337_ar = ((t476_g))(t6508_g)
    t66338_ar = t8160_g(t65430_g)
    t66339_ar = (((t301_g))(t9046_g))(t66338_ar)
    t66340_ar = (((t301_g))(t66339_ar))(t66337_ar)
    t66341_ar = ((t8720_g))(t66340_ar)
    t66342_ar = ((t11330_g))(PCons(t63765_g, PCons(t63761_g, PCons(t64413_g, NIL))))
    t66343_ar = t5809_g("y:real")
    t66344_ar = (((t6794_g))(t66343_ar))(t65492_g)
    t66345_ar = ((t9517_g))(t66344_ar)
    t66346_ar = t5809_g("x:real")
    t66347_ar = (((t6794_g))(t66346_ar))(t65492_g)
    t66348_ar = ((t9517_g))(t66347_ar)
    t66349_ar = ((t8574_g))(t9550_g)
    t66350_ar = (((t8548_g))(t66349_ar))(t66348_ar)
    t66351_ar = (((t8548_g))(t66350_ar))(t66345_ar)
    t66352_ar = (((t8548_g))(t66351_ar))(t66342_ar)
    t66353_ar = (((t8548_g))(t66352_ar))(t66341_ar)
    t66354_ar = (((t8548_g))(t66353_ar))(t66336_ar)
    t66355_tp = (((t8548_g))(t66354_ar))(t65434_g)
    t66356_tp = t5809_g("!x y. &0 < x * y <=> &0 < x /\\ &0 < y \\/ x < &0 /\\ y < &0")
    t66357_ar = (t66356_tp, t66355_tp)
    t9927_g(t66357_ar)
end
# source real.ml:903:1714914
const t66358_g = let
    t66359_ar = t11320_g(PCons(t66334_g, PCons(t64429_g, NIL)))
    t66360_ar = t5809_g("&0 <= x <=> x = &0 \\/ &0 < x")
    t66361_c = ((t65320_g))(t66360_ar)
    t66362_ar = PCons(t66361_c, NIL)
    t66363_ar = t11320_g(t66362_ar)
    t66364_ar = (((t8548_g))(t66363_ar))(t66359_ar)
    t66365_tp = (((t8548_g))(t66364_ar))(t65434_g)
    t66366_tp = t5809_g("!x y. &0 <= x * y <=>\n         x = &0 \\/ y = &0 \\/ &0 < x /\\ &0 < y \\/ x < &0 /\\ y < &0")
    t66367_ar = (t66366_tp, t66365_tp)
    t9927_g(t66367_ar)
end
# source real.ml:909:1715165
const t66368_g = let
    t66369_c = ((t6377_g))(t63045_g)
    t66370_c = PCons(t66369_c, PCons(t63055_g, PCons(t64474_g, PCons(t65635_g, NIL))))
    t66371_ar = PCons(t63128_g, t66370_c)
    t66372_ar = ((t11397_g))(t66371_ar)
    t66377_ar = ((t8739_g))((t66373_a) -> begin
    @nospecialize t66373_a
        t66374_ar = (((t8160_g))(t66306_g))(t66373_a)
        t66375_c = ((t6377_g))(t66374_ar)
        t66376_ar = PCons(t66375_c, NIL)
    return t11311_g(t5990_g, t66376_ar)
end)
    t66378_ar = ((t8574_g))(t9550_g)
    t66379_ar = (((t8548_g))(t66378_ar))(t66377_ar)
    t66380_tp = (((t8548_g))(t66379_ar))(t66372_ar)
    t66381_tp = t5809_g("!x y z. &0 < z ==> (x <= y / z <=> x * z <= y)")
    t66382_ar = (t66381_tp, t66380_tp)
    t9927_g(t66382_ar)
end
# source real.ml:917:1715475
const t66383_g = let
    t66384_c = ((t6377_g))(t63045_g)
    t66385_c = PCons(t66384_c, PCons(t63055_g, PCons(t64474_g, PCons(t65635_g, NIL))))
    t66386_ar = PCons(t63128_g, t66385_c)
    t66387_ar = ((t11397_g))(t66386_ar)
    t66392_ar = ((t8739_g))((t66388_a) -> begin
    @nospecialize t66388_a
        t66389_ar = (((t8160_g))(t66306_g))(t66388_a)
        t66390_c = ((t6377_g))(t66389_ar)
        t66391_ar = PCons(t66390_c, NIL)
    return t11311_g(t5990_g, t66391_ar)
end)
    t66393_ar = ((t8574_g))(t9550_g)
    t66394_ar = (((t8548_g))(t66393_ar))(t66392_ar)
    t66395_tp = (((t8548_g))(t66394_ar))(t66387_ar)
    t66396_tp = t5809_g("!x y z. &0 < z ==> (x / z <= y <=> x <= y * z)")
    t66397_ar = (t66396_tp, t66395_tp)
    t9927_g(t66397_ar)
end
# source real.ml:925:1715785
const t66398_g = let
    t66399_c = ((t6377_g))(t65471_g)
    t66400_ar = PCons(t66399_c, PCons(t66383_g, NIL))
    t66401_tp = t11388_g(t66400_ar)
    t66402_tp = t5809_g("!x y z. &0 < z ==> (x < y / z <=> x * z < y)")
    t66403_ar = (t66402_tp, t66401_tp)
    t9927_g(t66403_ar)
end
# source real.ml:929:1715913
const t66404_g = let
    t66405_c = ((t6377_g))(t65471_g)
    t66406_ar = PCons(t66405_c, PCons(t66368_g, NIL))
    t66407_tp = t11388_g(t66406_ar)
    t66408_tp = t5809_g("!x y z. &0 < z ==> (x / z < y <=> x < y * z)")
    t66409_ar = (t66408_tp, t66407_tp)
    t9927_g(t66409_ar)
end
# source real.ml:933:1716041
const t66410_g = let
    t66411_ar = t11388_g(PCons(t66368_g, PCons(t66383_g, NIL)))
    t66412_c = ((t6377_g))(t63049_g)
    t66413_ar = PCons(t66412_c, NIL)
    t66414_ar = t11320_g(t66413_ar)
    t66415_tp = (((t8548_g))(t66414_ar))(t66411_ar)
    t66416_tp = t5809_g("!x y z. &0 < z ==> ((x = y / z) <=> (x * z = y))")
    t66417_ar = (t66416_tp, t66415_tp)
    t9927_g(t66417_ar)
end
# source real.ml:938:1716213
const t66418_g = let
    t66419_ar = t11388_g(PCons(t66368_g, PCons(t66383_g, NIL)))
    t66420_c = ((t6377_g))(t63049_g)
    t66421_ar = PCons(t66420_c, NIL)
    t66422_ar = t11320_g(t66421_ar)
    t66423_tp = (((t8548_g))(t66422_ar))(t66419_ar)
    t66424_tp = t5809_g("!x y z. &0 < z ==> ((x / z = y) <=> (x = y * z))")
    t66425_ar = (t66424_tp, t66423_tp)
    t9927_g(t66425_ar)
end
# source real.ml:943:1716385
const t66426_g = let
    t66427_tp = t11388_g(PCons(t63128_g, PCons(t66314_g, PCons(t66012_g, NIL))))
    t66428_tp = t5809_g("!x y z. &0 < z ==> (x / z < y / z <=> x < y)")
    t66429_ar = (t66428_tp, t66427_tp)
    t9927_g(t66429_ar)
end
# source real.ml:947:1716521
const t66430_g = let
    t66431_tp = t11388_g(PCons(t63128_g, PCons(t66306_g, PCons(t66012_g, NIL))))
    t66432_tp = t5809_g("!x y z. &0 < z ==> (x / z <= y / z <=> x <= y)")
    t66433_ar = (t66432_tp, t66431_tp)
    t9927_g(t66433_ar)
end
# source real.ml:951:1716659
const t66434_g = let
    t66435_tp = t5809_g("!x. &2 * x = x + x")
    t66436_ar = (t66435_tp, t65434_g)
    t9927_g(t66436_ar)
end
# source real.ml:955:1716727
const t66437_g = let
    t66438_c = ((t8871_g))(t14044_g)
    t66439_c = PCons(t66438_c, NIL)
    t66440_ar = PCons(t65434_g, t66439_c)
    t66441_ar = ((t11330_g))(PCons(t43185_g, PCons(t63126_g, PCons(t64429_g, NIL))))
    t66442_ar = (((t8548_g))(t9225_g))(t43188_g)
    t66443_ar = (((t8548_g))(t66442_ar))(t66441_ar)
    t66444_tp = (((t8549_g))(t66443_ar))(t66440_ar)
    t66445_tp = t5809_g("!x n. (x pow n = &0) <=> (x = &0) /\\ ~(n = 0)")
    t66446_ar = (t66445_tp, t66444_tp)
    t9927_g(t66446_ar)
end
# source real.ml:962:1716934
const t66447_g = let
    t66448_ar = ((t11330_g))(NIL)
    t66449_ar = t5809_g("y:real")
    t66450_ar = ((t9224_g))(t66449_ar)
    t66451_ar = t9360_g(t63050_g)
    t66452_ar = ((t11330_g))(NIL)
    t66453_c = t9360_g(t65892_g)
    t66454_c = PCons(t66453_c, NIL)
    t66455_c = t9360_g(t65881_g)
    t66456_ar = PCons(t66455_c, t66454_c)
    t66457_ar = t5809_g("w * z")
    t66458_ar = ((t9224_g))(t66457_ar)
    t66459_ar = t9360_g(t63050_g)
    t66460_ar = ((t8574_g))(t9550_g)
    t66461_ar = (((t8548_g))(t66460_ar))(t66459_ar)
    t66462_ar = (((t8548_g))(t66461_ar))(t66458_ar)
    t66463_ar = (((t8548_g))(t66462_ar))(t9267_g)
    t66464_ar = (((t8549_g))(t66463_ar))(t66456_ar)
    t66465_ar = (((t8548_g))(t66464_ar))(t66452_ar)
    t66466_ar = (((t8548_g))(t66465_ar))(t66451_ar)
    t66467_ar = (((t8548_g))(t66466_ar))(t66450_ar)
    t66468_tp = (((t8548_g))(t66467_ar))(t66448_ar)
    t66469_tp = t5809_g("!w x y z. &0 <= w /\\ w <= x /\\ &0 <= y /\\ y <= z\n             ==> w * y <= x * z")
    t66470_ar = (t66469_tp, t66468_tp)
    t9927_g(t66470_ar)
end
# source real.ml:972:1717313
const t66471_g = let
    t66472_ar = ((t11330_g))(NIL)
    t66473_ar = t5809_g("y:real")
    t66474_ar = ((t9224_g))(t66473_ar)
    t66475_ar = t9360_g(t64343_g)
    t66476_ar = (((t8548_g))(t66475_ar))(t66474_ar)
    t66477_c = (((t8548_g))(t66476_ar))(t66472_ar)
    t66478_c = PCons(t66477_c, NIL)
    t66479_ar = ((t11330_g))(NIL)
    t66480_ar = t9360_g(t64335_g)
    t66481_c = (((t8548_g))(t66480_ar))(t66479_ar)
    t66482_ar = PCons(t66481_c, t66478_c)
    t66483_ar = ((t11330_g))(NIL)
    t66484_c = t9360_g(t65907_g)
    t66485_c = PCons(t66484_c, NIL)
    t66486_c = t9360_g(t65881_g)
    t66487_ar = PCons(t66486_c, t66485_c)
    t66488_ar = t5809_g("w * z")
    t66489_ar = ((t9224_g))(t66488_ar)
    t66490_ar = t9360_g(t64343_g)
    t66491_ar = ((t8574_g))(t9550_g)
    t66492_ar = (((t8548_g))(t66491_ar))(t66490_ar)
    t66493_ar = (((t8548_g))(t66492_ar))(t66489_ar)
    t66494_ar = (((t8548_g))(t66493_ar))(t9267_g)
    t66495_ar = (((t8549_g))(t66494_ar))(t66487_ar)
    t66496_ar = (((t8548_g))(t66495_ar))(t66483_ar)
    t66497_tp = (((t8549_g))(t66496_ar))(t66482_ar)
    t66498_tp = t5809_g("!w x y z. &0 <= w /\\ w < x /\\ &0 <= y /\\ y < z\n             ==> w * y < x * z")
    t66499_ar = (t66498_tp, t66497_tp)
    t9927_g(t66499_ar)
end
# source real.ml:983:1717753
const t66500_g = let
    t66501_tp = ((t40967_g))(PCons(t64429_g, PCons(t64460_g, PCons(t64409_g, NIL))))
    t66502_tp = t5809_g("!x. (&0 < x * x) <=> ~(x = &0)")
    t66503_ar = (t66502_tp, t66501_tp)
    t9927_g(t66503_ar)
end
# source real.ml:987:1717871
const t66504_g = let
    t66505_ar = t11320_g(PCons(t63126_g, PCons(t64474_g, NIL)))
    t66506_ar = t5809_g("1")
    t66507_c = ((t50572_g))(t66506_ar)
    t66508_ar = PCons(t66507_c, NIL)
    t66509_ar = t11320_g(t66508_ar)
    t66510_tp = (((t8548_g))(t66509_ar))(t66505_ar)
    t66511_tp = t5809_g("!x. x pow 1 = x")
    t66512_ar = (t66511_tp, t66510_tp)
    t9927_g(t66512_ar)
end
# source real.ml:992:1717990
const t66513_g = let
    t66514_ar = ((t11330_g))(PCons(t63126_g, PCons(t63046_g, NIL)))
    t66515_tp = (((t8548_g))(t43188_g))(t66514_ar)
    t66516_tp = t5809_g("!n. &1 pow n = &1")
    t66517_ar = (t66516_tp, t66515_tp)
    t9927_g(t66517_ar)
end
# source real.ml:996:1718100
const t66518_g = let
    t66519_c = ((t6377_g))(t63045_g)
    t66520_ar = PCons(t66519_c, PCons(t64474_g, NIL))
    t66521_ar = ((t11330_g))(t66520_ar)
    t66522_ar = (((t301_g))(t5990_g))(t5990_g)
    t66523_ar = t11311_g(t66522_ar, PCons(t63044_g, NIL))
    t66524_ar = ((t11330_g))(PCons(t63045_g, PCons(t63046_g, NIL)))
    t66525_ar = (((t8548_g))(t66524_ar))(t66523_ar)
    t66526_c = (((t8548_g))(t66525_ar))(t66521_ar)
    t66527_c = PCons(t66526_c, NIL)
    t66528_ar = ((t476_g))(t6508_g)
    t66529_ar = (((t301_g))(t9046_g))(t66528_ar)
    t66530_ar = ((t8728_g))(t66529_ar)
    t66531_ar = t9360_g(t63055_g)
    t66532_ar = (((t8548_g))(t9267_g))(t66531_ar)
    t66533_ar = (((t8548_g))(t66532_ar))(t66530_ar)
    t66534_c = (((t8548_g))(t66533_ar))(t65434_g)
    t66535_ar = PCons(t66534_c, t66527_c)
    t66536_ar = t5809_g("(inv x * x = &1) /\\ (inv y * y = &1)")
    t66537_ar = (((t9575_g))(t66536_ar))(t8694_g)
    t66538_c = (((t8549_g))(t66537_ar))(t66535_ar)
    t66539_c = PCons(t66538_c, NIL)
    t66540_ar = ((t476_g))(t6508_g)
    t66541_ar = (((t301_g))(t9046_g))(t66540_ar)
    t66542_ar = ((t8728_g))(t66541_ar)
    t66543_ar = t9360_g(t65430_g)
    t66544_ar = (((t8548_g))(t66543_ar))(t66542_ar)
    t66545_c = (((t8548_g))(t66544_ar))(t65434_g)
    t66546_ar = PCons(t66545_c, t66539_c)
    t66547_ar = t5809_g("x * y")
    t66548_ar = ((t9224_g))(t66547_ar)
    t66549_ar = t9360_g(t66272_g)
    t66550_ar = ((t8574_g))(t9550_g)
    t66551_ar = (((t8548_g))(t66550_ar))(t66549_ar)
    t66552_ar = (((t8548_g))(t66551_ar))(t66548_ar)
    t66553_ar = (((t8548_g))(t66552_ar))(t9267_g)
    t66554_tp = (((t8549_g))(t66553_ar))(t66546_ar)
    t66555_tp = t5809_g("!x y. &0 < x /\\ x < y ==> inv(y) < inv(x)")
    t66556_ar = (t66555_tp, t66554_tp)
    t9927_g(t66556_ar)
end
# source real.ml:1009:1718754
const t66557_g = let
    t66558_ar = ((t11330_g))(NIL)
    t66559_ar = t9360_g(t66518_g)
    t66560_ar = ((t11330_g))(NIL)
    t66561_ar = t5809_g("x:real = y")
    t66562_ar = t13728_g(t66561_ar)
    t66563_ar = t11320_g(PCons(t64372_g, NIL))
    t66564_ar = ((t8574_g))(t9225_g)
    t66565_ar = (((t8548_g))(t66564_ar))(t66563_ar)
    t66566_ar = (((t8548_g))(t66565_ar))(t66562_ar)
    t66567_ar = (((t8548_g))(t66566_ar))(t66560_ar)
    t66568_ar = (((t8548_g))(t66567_ar))(t9550_g)
    t66569_ar = (((t8548_g))(t66568_ar))(t9281_g)
    t66570_ar = (((t8548_g))(t66569_ar))(t66559_ar)
    t66571_tp = (((t8548_g))(t66570_ar))(t66558_ar)
    t66572_tp = t5809_g("!x y. &0 < x /\\ x <= y ==> inv(y) <= inv(x)")
    t66573_ar = (t66572_tp, t66571_tp)
    t9927_g(t66573_ar)
end
# source real.ml:1016:1719023
const t66574_g = let
    t66575_tp = ((t40967_g))(PCons(t65953_g, PCons(t65974_g, PCons(t66518_g, NIL))))
    t66576_tp = t5809_g("!x y. &0 < y /\\ inv y < x ==> inv x < y")
    t66577_ar = (t66576_tp, t66575_tp)
    t9927_g(t66577_ar)
end
# source real.ml:1020:1719148
const t66578_g = let
    t66579_tp = ((t40967_g))(PCons(t65953_g, PCons(t66518_g, NIL)))
    t66580_tp = t5809_g("!x y. &0 < x /\\ x < inv y ==> y < inv x")
    t66581_ar = (t66580_tp, t66579_tp)
    t9927_g(t66581_ar)
end
# source real.ml:1024:1719260
const t66582_g = let
    t66583_tp = ((t40967_g))(PCons(t65953_g, PCons(t66557_g, PCons(t65974_g, NIL))))
    t66584_tp = t5809_g("!x y. &0 < y /\\ inv y <= x ==> inv x <= y")
    t66585_ar = (t66584_tp, t66583_tp)
    t9927_g(t66585_ar)
end
# source real.ml:1028:1719387
const t66586_g = let
    t66587_tp = ((t40967_g))(PCons(t65953_g, PCons(t66557_g, NIL)))
    t66588_tp = t5809_g("!x y. &0 < x /\\ x <= inv y ==> y <= inv x")
    t66589_ar = (t66588_tp, t66587_tp)
    t9927_g(t66589_ar)
end
# source real.ml:1032:1719501
const t66590_g = let
    t66591_ar = ((t11330_g))(PCons(t65498_g, NIL))
    t66592_ar = t9360_g(t66557_g)
    t66593_c = ((t6377_g))(t66048_g)
    t66594_ar = PCons(t66593_c, NIL)
    t66595_ar = t11326_g(t66594_ar)
    t66596_ar = ((t8574_g))(t9550_g)
    t66597_ar = (((t8548_g))(t66596_ar))(t66595_ar)
    t66598_ar = (((t8548_g))(t66597_ar))(t66592_ar)
    t66599_tp = (((t8548_g))(t66598_ar))(t66591_ar)
    t66600_tp = t5809_g("!x. &1 <= x ==> inv(x) <= &1")
    t66601_ar = (t66600_tp, t66599_tp)
    t9927_g(t66601_ar)
end
# source real.ml:1037:1719689
const t66602_g = let
    t66603_ar = ((t11330_g))(PCons(t65498_g, NIL))
    t66604_ar = t9360_g(t66557_g)
    t66605_c = ((t6377_g))(t66048_g)
    t66606_ar = PCons(t66605_c, NIL)
    t66607_ar = t11326_g(t66606_ar)
    t66608_ar = ((t8574_g))(t9550_g)
    t66609_ar = (((t8548_g))(t66608_ar))(t66607_ar)
    t66610_ar = (((t8548_g))(t66609_ar))(t66604_ar)
    t66611_tp = (((t8548_g))(t66610_ar))(t66603_ar)
    t66612_tp = t5809_g("!x. &0 < x /\\ x <= &1 ==> &1 <= inv(x)")
    t66613_ar = (t66612_tp, t66611_tp)
    t9927_g(t66613_ar)
end
# source real.ml:1042:1719887
const t66614_g = let
    t66615_ar = ((t11330_g))(PCons(t65498_g, NIL))
    t66616_ar = t9360_g(t66518_g)
    t66617_c = ((t6377_g))(t66048_g)
    t66618_ar = PCons(t66617_c, NIL)
    t66619_ar = t11326_g(t66618_ar)
    t66620_ar = ((t8574_g))(t9550_g)
    t66621_ar = (((t8548_g))(t66620_ar))(t66619_ar)
    t66622_ar = (((t8548_g))(t66621_ar))(t66616_ar)
    t66623_tp = (((t8548_g))(t66622_ar))(t66615_ar)
    t66624_tp = t5809_g("!x. &1 < x ==> inv(x) < &1")
    t66625_ar = (t66624_tp, t66623_tp)
    t9927_g(t66625_ar)
end
# source real.ml:1047:1720073
const t66626_g = let
    t66627_ar = ((t11330_g))(PCons(t65498_g, NIL))
    t66628_ar = t9360_g(t66518_g)
    t66629_c = ((t6377_g))(t66048_g)
    t66630_ar = PCons(t66629_c, NIL)
    t66631_ar = t11326_g(t66630_ar)
    t66632_ar = ((t8574_g))(t9550_g)
    t66633_ar = (((t8548_g))(t66632_ar))(t66631_ar)
    t66634_ar = (((t8548_g))(t66633_ar))(t66628_ar)
    t66635_tp = (((t8548_g))(t66634_ar))(t66627_ar)
    t66636_tp = t5809_g("!x. &0 < x /\\ x < &1 ==> &1 < inv(x)")
    t66637_ar = (t66636_tp, t66635_tp)
    t9927_g(t66637_ar)
end
# source real.ml:1052:1720269
const t66638_g = let
    t66639_ar = t11388_g(PCons(t66074_g, NIL))
    t66640_c = ((t6377_g))(t63128_g)
    t66641_ar = PCons(t66640_c, NIL)
    t66642_ar = t11320_g(t66641_ar)
    t66643_c = ((t6377_g))(t63045_g)
    t66644_ar = PCons(t66643_c, NIL)
    t66645_ar = t11320_g(t66644_ar)
    t66646_ar = t11388_g(PCons(t63045_g, PCons(t66042_g, PCons(t63046_g, NIL))))
    t66647_ar = t11320_g(PCons(t63128_g, PCons(t65650_g, PCons(t66136_g, NIL))))
    t66648_ar = (((t8548_g))(t66647_ar))(t66646_ar)
    t66649_ar = (((t8548_g))(t66648_ar))(t66645_ar)
    t66650_ar = (((t8548_g))(t66649_ar))(t66642_ar)
    t66651_tp = (((t8548_g))(t66650_ar))(t66639_ar)
    t66652_tp = t5809_g("!x y. ~(x = &0) /\\ ~(y = &0) ==> (inv(x) - inv(y) = (y - x) / (x * y))")
    t66653_ar = (t66652_tp, t66651_tp)
    t9927_g(t66653_ar)
end
# source real.ml:1059:1720595
const t66654_g = let
    t66655_ar = t5809_g("&0 < d")
    t66656_ar = ((t9082_g))(t66655_ar)
    t66657_c = ((t6377_g))(t63045_g)
    t66658_c = PCons(t66657_c, PCons(t64474_g, NIL))
    t66659_ar = PCons(t63128_g, t66658_c)
    t66660_ar = ((t11330_g))(t66659_ar)
    t66661_ar = t5809_g("&2")
    t66662_ar = ((t9224_g))(t66661_ar)
    t66663_ar = t9360_g(t66272_g)
    t66664_ar = t5809_g("~(&2 = &0)")
    t66665_ar = ((t65320_g))(t66664_ar)
    t66666_ar = (((t8160_g))(t63055_g))(t66665_ar)
    t66667_ar = ((t8694_g))(t66666_ar)
    t66668_ar = t5809_g("&0 < &2")
    t66669_ar = ((t65320_g))(t66668_ar)
    t66670_ar = ((t8694_g))(t66669_ar)
    t66671_ar = t5809_g("d / &2")
    t66672_ar = ((t9224_g))(t66671_ar)
    t66673_ar = (((t8548_g))(t9225_g))(t9020_g)
    t66674_ar = (((t8548_g))(t66673_ar))(t66672_ar)
    t66675_ar = (((t8548_g))(t66674_ar))(t66670_ar)
    t66676_ar = (((t8548_g))(t66675_ar))(t66667_ar)
    t66677_ar = (((t8548_g))(t66676_ar))(t9267_g)
    t66678_ar = (((t8548_g))(t66677_ar))(t66663_ar)
    t66679_ar = (((t8548_g))(t66678_ar))(t66662_ar)
    t66680_ar = (((t8548_g))(t66679_ar))(t66660_ar)
    t66681_ar = (((t8548_g))(t66680_ar))(t66656_ar)
    t66682_tp = (((t8548_g))(t66681_ar))(t65434_g)
    t66683_tp = t5809_g("!d. &0 < d ==> ?e. &0 < e /\\ e < d")
    t66684_ar = (t66683_tp, t66682_tp)
    t9927_g(t66684_ar)
end
# source real.ml:1068:1721010
const t66685_g = let
    t66686_ar = ((t476_g))(t6508_g)
    t66687_ar = (((t301_g))(t9046_g))(t66686_ar)
    t66688_ar = ((t8728_g))(t66687_ar)
    t66689_ar = t5809_g("e:real")
    t66690_ar = ((t9224_g))(t66689_ar)
    t66691_ar = t5809_g("e:real")
    t66692_ar = (((t9480_g))(t66691_ar))(t9517_g)
    t66693_ar = t9477_g(t66692_ar)
    t66694_ar = ((t11330_g))(NIL)
    t66695_ar = t5809_g("d2:real")
    t66696_ar = (((t6794_g))(t66695_ar))(t66654_g)
    t66697_c = ((t9046_g))(t66696_ar)
    t66698_c = PCons(t66697_c, NIL)
    t66699_ar = t5809_g("d1:real")
    t66700_ar = (((t6794_g))(t66699_ar))(t66654_g)
    t66701_c = ((t9046_g))(t66700_ar)
    t66702_ar = PCons(t66701_c, t66698_c)
    t66703_c = t5809_g("d2:real")
    t66704_c = PCons(t66703_c, NIL)
    t66705_c = t5809_g("d1:real")
    t66706_ar = PCons(t66705_c, t66704_c)
    t66707_ar = t6823_g(t66706_ar, t63051_g)
    t66708_ar = t9309_g(t66707_ar)
    t66709_ar = ((t8574_g))(t9225_g)
    t66710_ar = (((t8548_g))(t66709_ar))(t9550_g)
    t66711_ar = (((t8548_g))(t66710_ar))(t66708_ar)
    t66712_ar = (((t8549_g))(t66711_ar))(t66702_ar)
    t66713_ar = (((t8548_g))(t66712_ar))(t66694_ar)
    t66714_ar = (((t8548_g))(t66713_ar))(t66693_ar)
    t66715_ar = (((t8548_g))(t66714_ar))(t66690_ar)
    t66716_ar = (((t8548_g))(t66715_ar))(t66688_ar)
    t66717_tp = (((t8548_g))(t66716_ar))(t65434_g)
    t66718_tp = t5809_g("!d1 d2. &0 < d1 /\\ &0 < d2 ==> ?e. &0 < e /\\ e < d1 /\\ e < d2")
    t66719_ar = (t66718_tp, t66717_tp)
    t9927_g(t66719_ar)
end
# source real.ml:1080:1721465
const t66720_g = let
    t66721_ar = ((t11330_g))(NIL)
    t66722_ar = ((t8739_g))(t9360_g)
    t66723_c = (((t8548_g))(t66722_ar))(t66721_ar)
    t66724_c = PCons(t66723_c, NIL)
    t66725_ar = ((t11330_g))(NIL)
    t66726_ar = t9360_g(t65843_g)
    t66727_c = (((t8548_g))(t66726_ar))(t66725_ar)
    t66728_ar = PCons(t66727_c, t66724_c)
    t66729_ar = ((t11330_g))(NIL)
    t66730_ar = t9360_g(t66447_g)
    t66731_ar = ((t8574_g))(t9550_g)
    t66732_ar = t11320_g(PCons(t63126_g, PCons(t63048_g, NIL)))
    t66733_ar = (((t8548_g))(t43188_g))(t66732_ar)
    t66734_ar = (((t8548_g))(t66733_ar))(t66731_ar)
    t66735_ar = (((t8548_g))(t66734_ar))(t66730_ar)
    t66736_ar = (((t8548_g))(t66735_ar))(t66729_ar)
    t66737_ar = (((t8548_g))(t66736_ar))(t9267_g)
    t66738_tp = (((t8549_g))(t66737_ar))(t66728_ar)
    t66739_tp = t5809_g("!n x y. &0 <= x /\\ x <= y ==> x pow n <= y pow n")
    t66740_ar = (t66739_tp, t66738_tp)
    t9927_g(t66740_ar)
end
# source real.ml:1088:1721808
const t66741_g = let
    t66742_ar = ((t11330_g))(PCons(t66513_g, PCons(t64504_g, NIL)))
    t66743_c = t5809_g("x:real")
    t66744_c = PCons(t66743_c, NIL)
    t66745_c = t5809_g("&1")
    t66746_c = PCons(t66745_c, t66744_c)
    t66747_c = t5809_g("n:num")
    t66748_ar = PCons(t66747_c, t66746_c)
    t66749_ar = t6823_g(t66748_ar, t66720_g)
    t66750_ar = ((t9046_g))(t66749_ar)
    t66751_ar = ((t8574_g))(t9550_g)
    t66752_ar = (((t8548_g))(t66751_ar))(t66750_ar)
    t66753_tp = (((t8548_g))(t66752_ar))(t66742_ar)
    t66754_tp = t5809_g("!n x. &1 <= x ==> &1 <= x pow n")
    t66755_ar = (t66754_tp, t66753_tp)
    t9927_g(t66755_ar)
end
# source real.ml:1094:1722001
const t66756_g = let
    t66757_tp = ((t40967_g))(PCons(t66720_g, PCons(t66513_g, NIL)))
    t66758_tp = t5809_g("!n x. &0 <= x /\\ x <= &1 ==> x pow n <= &1")
    t66759_ar = (t66758_tp, t66757_tp)
    t9927_g(t66759_ar)
end
# source real.ml:1098:1722117
const t66760_g = let
    t66761_ar = ((t11330_g))(NIL)
    t66762_ar = t9360_g(t66741_g)
    t66763_c = (((t8548_g))(t66762_ar))(t66761_ar)
    t66764_c = PCons(t66763_c, NIL)
    t66765_ar = ((t11330_g))(NIL)
    t66766_ar = t9360_g(t66741_g)
    t66767_ar = t11320_g(PCons(t63057_g, PCons(t48349_g, NIL)))
    t66768_ar = t5809_g("&1")
    t66769_ar = ((t9224_g))(t66768_ar)
    t66770_ar = t9360_g(t63050_g)
    t66771_ar = (((t8548_g))(t66770_ar))(t66769_ar)
    t66772_ar = (((t8548_g))(t66771_ar))(t66767_ar)
    t66773_ar = (((t8548_g))(t66772_ar))(t66766_ar)
    t66774_c = (((t8548_g))(t66773_ar))(t66765_ar)
    t66775_ar = PCons(t66774_c, t66764_c)
    t66776_ar = t9360_g(t65881_g)
    t66777_c = ((t6377_g))(t64474_g)
    t66778_ar = PCons(t66777_c, NIL)
    t66779_ar = t11311_g(t5990_g, t66778_ar)
    t66780_ar = t11320_g(PCons(t66192_g, NIL))
    t66781_ar = t5809_g("d:num")
    t66782_ar = (((t9480_g))(t66781_ar))(t8981_g)
    t66783_ar = t9477_g(t66782_ar)
    t66784_ar = (((t9434_g))(t8694_g))(t9046_g)
    t66785_ar = t9477_g(t66784_ar)
    t66786_ar = t11320_g(PCons(t44253_g, NIL))
    t66787_ar = ((t8574_g))(t9225_g)
    t66788_ar = (((t8548_g))(t66787_ar))(t66786_ar)
    t66789_ar = (((t8548_g))(t66788_ar))(t66785_ar)
    t66790_ar = (((t8548_g))(t66789_ar))(t66783_ar)
    t66791_ar = (((t8548_g))(t66790_ar))(t66780_ar)
    t66792_ar = (((t8548_g))(t66791_ar))(t66779_ar)
    t66793_ar = (((t8548_g))(t66792_ar))(t66776_ar)
    t66794_ar = (((t8548_g))(t66793_ar))(t9267_g)
    t66795_tp = (((t8549_g))(t66794_ar))(t66775_ar)
    t66796_tp = t5809_g("!m n x. &1 <= x /\\ m <= n ==> x pow m <= x pow n")
    t66797_ar = (t66796_tp, t66795_tp)
    t9927_g(t66797_ar)
end
# source real.ml:1111:1722701
const t66798_g = let
    t66799_ar = ((t11330_g))(NIL)
    t66800_ar = ((t8739_g))(t9360_g)
    t66801_c = (((t8548_g))(t66800_ar))(t66799_ar)
    t66802_c = PCons(t66801_c, NIL)
    t66803_ar = ((t11330_g))(NIL)
    t66804_ar = t9360_g(t65843_g)
    t66805_c = (((t8548_g))(t66804_ar))(t66803_ar)
    t66806_ar = PCons(t66805_c, t66802_c)
    t66807_ar = ((t11330_g))(NIL)
    t66808_ar = t9360_g(t66471_g)
    t66809_ar = ((t11330_g))(PCons(t63126_g, PCons(t64474_g, NIL)))
    t66810_ar = t5809_g("n = 0")
    t66811_ar = t13728_g(t66810_ar)
    t66812_ar = ((t8574_g))(t9550_g)
    t66813_ar = t11320_g(PCons(t43185_g, PCons(t63126_g, NIL)))
    t66814_ar = (((t8548_g))(t43188_g))(t66813_ar)
    t66815_ar = (((t8548_g))(t66814_ar))(t66812_ar)
    t66816_ar = (((t8548_g))(t66815_ar))(t66811_ar)
    t66817_ar = (((t8548_g))(t66816_ar))(t66809_ar)
    t66818_ar = (((t8548_g))(t66817_ar))(t66808_ar)
    t66819_ar = (((t8548_g))(t66818_ar))(t66807_ar)
    t66820_ar = (((t8548_g))(t66819_ar))(t9267_g)
    t66821_tp = (((t8549_g))(t66820_ar))(t66806_ar)
    t66822_tp = t5809_g("!n x y. ~(n = 0) /\\ &0 <= x /\\ x < y ==> x pow n < y pow n")
    t66823_ar = (t66822_tp, t66821_tp)
    t9927_g(t66823_ar)
end
# source real.ml:1119:1723121
const t66824_g = let
    t66825_tp = ((t40967_g))(PCons(t64504_g, PCons(t66798_g, PCons(t66513_g, NIL))))
    t66826_tp = t5809_g("!n x. ~(n = 0) /\\ &1 < x ==> &1 < x pow n")
    t66827_ar = (t66826_tp, t66825_tp)
    t9927_g(t66827_ar)
end
# source real.ml:1123:1723246
const t66828_g = let
    t66829_tp = ((t40967_g))(PCons(t66798_g, PCons(t66513_g, NIL)))
    t66830_tp = t5809_g("!n x. ~(n = 0) /\\ &0 <= x /\\ x < &1 ==> x pow n < &1")
    t66831_ar = (t66830_tp, t66829_tp)
    t9927_g(t66831_ar)
end
# source real.ml:1127:1723372
const t66832_g = let
    t66833_ar = ((t11330_g))(PCons(t63057_g, PCons(t48349_g, NIL)))
    t66834_ar = t9360_g(t66471_g)
    t66835_c = ((t6377_g))(t63046_g)
    t66836_ar = PCons(t66835_c, NIL)
    t66837_ar = t11311_g(t5990_g, t66836_ar)
    t66838_c = ((t11330_g))(PCons(t63126_g, PCons(t64474_g, NIL)))
    t66839_ar = PCons(t66838_c, PCons(t8567_g, NIL))
    t66840_ar = t11326_g(PCons(t63126_g, NIL))
    t66841_tp = t5809_g("d:num")
    t66842_tp = t5809_g("d:num")
    t66843_ar = (t66842_tp, t66841_tp)
    t66844_ar = ((t9106_g))(t66843_ar)
    t66845_ar = (((t8548_g))(t66844_ar))(t43188_g)
    t66846_ar = (((t8548_g))(t66845_ar))(t66840_ar)
    t66847_ar = (((t8549_g))(t66846_ar))(t66839_ar)
    t66848_ar = (((t8548_g))(t66847_ar))(t66837_ar)
    t66849_ar = (((t8548_g))(t66848_ar))(t66834_ar)
    t66850_c = (((t8548_g))(t66849_ar))(t66833_ar)
    t66851_c = PCons(t66850_c, NIL)
    t66852_ar = ((t11330_g))(PCons(t65328_g, PCons(t48349_g, NIL)))
    t66853_ar = t5809_g("&1")
    t66854_ar = ((t9224_g))(t66853_ar)
    t66855_ar = t9360_g(t64347_g)
    t66856_ar = t9360_g(t65859_g)
    t66857_ar = (((t8548_g))(t66856_ar))(t66855_ar)
    t66858_ar = (((t8548_g))(t66857_ar))(t66854_ar)
    t66859_c = (((t8548_g))(t66858_ar))(t66852_ar)
    t66860_ar = PCons(t66859_c, t66851_c)
    t66861_ar = t9360_g(t65896_g)
    t66862_c = ((t6377_g))(t64474_g)
    t66863_ar = PCons(t66862_c, NIL)
    t66864_ar = t11311_g(t5990_g, t66863_ar)
    t66865_ar = t11320_g(PCons(t66192_g, NIL))
    t66866_ar = ((t9489_g))(t8984_g)
    t66867_ar = t9477_g(t66866_ar)
    t66868_ar = (((t9434_g))(t8694_g))(t9046_g)
    t66869_ar = t9477_g(t66868_ar)
    t66870_ar = t11320_g(PCons(t44303_g, NIL))
    t66871_ar = ((t8574_g))(t9225_g)
    t66872_ar = (((t8548_g))(t66871_ar))(t66870_ar)
    t66873_ar = (((t8548_g))(t66872_ar))(t66869_ar)
    t66874_ar = (((t8548_g))(t66873_ar))(t66867_ar)
    t66875_ar = (((t8548_g))(t66874_ar))(t66865_ar)
    t66876_ar = (((t8548_g))(t66875_ar))(t66864_ar)
    t66877_ar = (((t8548_g))(t66876_ar))(t66861_ar)
    t66878_ar = (((t8548_g))(t66877_ar))(t9267_g)
    t66879_tp = (((t8549_g))(t66878_ar))(t66860_ar)
    t66880_tp = t5809_g("!m n x. &1 < x /\\ m < n ==> x pow m < x pow n")
    t66881_ar = (t66880_tp, t66879_tp)
    t9927_g(t66881_ar)
end
# source real.ml:1145:1724156
const t66882_g = let
    t66883_ar = ((t11330_g))(PCons(t63126_g, PCons(t43829_g, PCons(t66192_g, NIL))))
    t66884_ar = (((t8548_g))(t9225_g))(t9225_g)
    t66885_ar = (((t8548_g))(t66884_ar))(t43188_g)
    t66886_tp = (((t8548_g))(t66885_ar))(t66883_ar)
    t66887_tp = t5809_g("!x m n. (x pow m) pow n = x pow (m * n)")
    t66888_ar = (t66887_tp, t66886_tp)
    t9927_g(t66888_ar)
end
# source real.ml:1150:1724330
const t66889_g = let
    t66890_ar = ((t8871_g))(t14044_g)
    t66891_c = ((t6377_g))(t65650_g)
    t66892_c = PCons(t66891_c, PCons(t64429_g, NIL))
    t66893_ar = PCons(t65599_g, t66892_c)
    t66894_ar = t11320_g(t66893_ar)
    t66895_c = ((t6377_g))(t64392_g)
    t66896_ar = PCons(t66895_c, NIL)
    t66897_ar = t11326_g(t66896_ar)
    t66898_ar = ((t8574_g))(t9225_g)
    t66899_ar = (((t8548_g))(t66898_ar))(t66897_ar)
    t66900_ar = (((t8548_g))(t66899_ar))(t66894_ar)
    t66901_tp = (((t8548_g))(t66900_ar))(t66890_ar)
    t66902_tp = t5809_g("!x y z. ~(z = &0) /\\ (x * z = y * z) ==> (x = y)")
    t66903_ar = (t66902_tp, t66901_tp)
    t9927_g(t66903_ar)
end
# source real.ml:1156:1724569
const t66904_g = let
    t66905_ar = ((t9342_g))(t66889_g)
    t66906_ar = t11326_g(PCons(t63044_g, NIL))
    t66907_tp = (((t8548_g))(t66906_ar))(t66905_ar)
    t66908_tp = t5809_g("!x y z. ~(z = &0) /\\ (z * x = z * y) ==> (x = y)")
    t66909_ar = (t66908_tp, t66907_tp)
    t9927_g(t66909_ar)
end
# source real.ml:1160:1724734
const t66910_g = let
    t66911_tp = t11388_g(PCons(t65430_g, PCons(t66012_g, PCons(t63128_g, NIL))))
    t66912_tp = t5809_g("!x y. &0 < x /\\ &0 < y ==> &0 < x / y")
    t66913_ar = (t66912_tp, t66911_tp)
    t9927_g(t66913_ar)
end
# source real.ml:1164:1724855
const t66914_g = let
    t66915_tp = t11388_g(PCons(t63053_g, PCons(t66032_g, PCons(t63128_g, NIL))))
    t66916_tp = t5809_g("!x y. &0 <= x /\\ &0 <= y ==> &0 <= x / y")
    t66917_ar = (t66916_tp, t66915_tp)
    t9927_g(t66917_ar)
end
# source real.ml:1168:1724979
const t66918_g = let
    t66919_tp = ((t40967_g))(PCons(t44225_g, PCons(t44179_g, PCons(t66161_g, PCons(t66206_g, NIL)))))
    t66920_tp = t5809_g("!x m n. ~(x = &0)\n           ==> (x pow m / x pow n = if n <= m then x pow (m - n)\n                                    else inv(x pow (n - m)))")
    t66921_ar = (t66920_tp, t66919_tp)
    t9927_g(t66921_ar)
end
# source real.ml:1174:1725215
const t66922_g = let
    t66923_tp = ((t40967_g))(PCons(t44179_g, PCons(t66918_g, PCons(t66161_g, PCons(t65953_g, NIL)))))
    t66924_tp = t5809_g("!x m n. ~(x = &0)\n           ==> (x pow m / x pow n = if n < m then x pow (m - n)\n                                    else inv(x pow (n - m)))")
    t66925_ar = (t66924_tp, t66923_tp)
    t9927_g(t66925_ar)
end
# source real.ml:1180:1725458
const t66926_g = let
    t66927_tp = t11388_g(PCons(t65859_g, PCons(t65328_g, PCons(t48349_g, NIL))))
    t66928_tp = t5809_g("!n. &0 < &2 pow n")
    t66929_ar = (t66928_tp, t66927_tp)
    t9927_g(t66929_ar)
end
# source real.ml:1184:1725557
const t66930_g = let
    t66931_ar = t11320_g(PCons(t63126_g, PCons(t63048_g, NIL)))
    t66932_ar = t11388_g(PCons(t66760_g, PCons(t44018_g, PCons(t63057_g, PCons(t48349_g, NIL)))))
    t66933_ar = t5809_g("&2 pow 0")
    t66934_ar = ((t9224_g))(t66933_ar)
    t66935_ar = t9360_g(t63050_g)
    t66936_ar = (((t8548_g))(t9225_g))(t66935_ar)
    t66937_ar = (((t8548_g))(t66936_ar))(t66934_ar)
    t66938_ar = (((t8548_g))(t66937_ar))(t66932_ar)
    t66939_tp = (((t8548_g))(t66938_ar))(t66931_ar)
    t66940_tp = t5809_g("!n. &1 <= &2 pow n")
    t66941_ar = (t66940_tp, t66939_tp)
    t9927_g(t66941_ar)
end
# source real.ml:1190:1725782
const t66942_g = let
    t66943_ar = ((t11330_g))(PCons(t63890_g, PCons(t48183_g, NIL)))
    t66944_ar = t11320_g(PCons(t63124_g, NIL))
    t66945_ar = (((t8548_g))(t9225_g))(t66944_ar)
    t66946_ar = (((t8548_g))(t66945_ar))(t14101_g)
    t66947_tp = (((t8548_g))(t66946_ar))(t66943_ar)
    t66948_tp = t5809_g("!x. abs(x) pow 2 = x pow 2")
    t66949_ar = (t66948_tp, t66947_tp)
    t9927_g(t66949_ar)
end
# source real.ml:1195:1725950
const t66950_g = let
    t66951_ar = t5809_g("2 = 0")
    t66952_c = ((t50257_g))(t66951_ar)
    t66953_c = PCons(t66952_c, PCons(t66798_g, PCons(t65471_g, NIL)))
    t66954_c = PCons(t65671_g, t66953_c)
    t66955_ar = PCons(t66720_g, t66954_c)
    t66956_ar = t17435_g(t66955_ar)
    t66957_c = ((t6377_g))(t66942_g)
    t66958_ar = PCons(t66957_c, NIL)
    t66959_ar = t11326_g(t66958_ar)
    t66960_ar = ((t8574_g))(t9225_g)
    t66961_ar = (((t8548_g))(t66960_ar))(t66959_ar)
    t66962_tp = (((t8548_g))(t66961_ar))(t66956_ar)
    t66963_tp = t5809_g("!x y. abs(x) <= abs(y) <=> x pow 2 <= y pow 2")
    t66964_ar = (t66963_tp, t66962_tp)
    t9927_g(t66964_ar)
end
# source real.ml:1201:1726200
const t66965_g = let
    t66966_c = ((t6377_g))(t65471_g)
    t66967_ar = PCons(t66966_c, PCons(t66950_g, NIL))
    t66968_tp = t11320_g(t66967_ar)
    t66969_tp = t5809_g("!x y. abs(x) < abs(y) <=> x pow 2 < y pow 2")
    t66970_ar = (t66969_tp, t66968_tp)
    t9927_g(t66970_ar)
end
# source real.ml:1205:1726336
const t66971_g = let
    t66972_c = ((t6377_g))(t63049_g)
    t66973_ar = PCons(t66972_c, PCons(t66950_g, NIL))
    t66974_tp = t11320_g(t66973_ar)
    t66975_tp = t5809_g("!x y. abs x = abs y <=> x pow 2 = y pow 2")
    t66976_ar = (t66975_tp, t66974_tp)
    t9927_g(t66976_ar)
end
# source real.ml:1209:1726474
const t66977_g = let
    t66978_tp = t11320_g(PCons(t64478_g, PCons(t64460_g, NIL)))
    t66979_tp = t5809_g("!x. &0 <= x pow 2")
    t66980_ar = (t66979_tp, t66978_tp)
    t9927_g(t66980_ar)
end
# source real.ml:1213:1726569
const t66981_g = let
    t66982_ar = t11320_g(PCons(t66437_g, PCons(t48349_g, NIL)))
    t66983_ar = t5809_g("&0 < x <=> &0 <= x /\\ ~(x = &0)")
    t66984_c = ((t65320_g))(t66983_ar)
    t66985_c = PCons(t66984_c, NIL)
    t66986_ar = PCons(t66977_g, t66985_c)
    t66987_ar = t11320_g(t66986_ar)
    t66988_tp = (((t8548_g))(t66987_ar))(t66982_ar)
    t66989_tp = t5809_g("!x. &0 < x pow 2 <=> ~(x = &0)")
    t66990_ar = (t66989_tp, t66988_tp)
    t9927_g(t66990_ar)
end
# source real.ml:1218:1726751
const t66991_g = let
    t66992_ar = t11320_g(PCons(t64460_g, PCons(t64429_g, NIL)))
    t66993_ar = t5809_g("x + y = &0 ==> &0 <= x /\\ &0 <= y ==> x = &0 /\\ y = &0")
    t66994_ar = ((t65320_g))(t66993_ar)
    t66995_ar = t8160_g(t66994_ar)
    t66996_ar = (((t301_g))(t9046_g))(t66995_ar)
    t66997_ar = t9477_g(t66996_ar)
    t66998_ar = t11388_g(PCons(t64478_g, PCons(t63765_g, PCons(t63042_g, NIL))))
    t66999_ar = ((t8574_g))(t9225_g)
    t67000_ar = (((t8548_g))(t66999_ar))(t9062_g)
    t67001_ar = (((t8548_g))(t67000_ar))(t66998_ar)
    t67002_ar = (((t8548_g))(t67001_ar))(t66997_ar)
    t67003_tp = (((t8548_g))(t67002_ar))(t66992_ar)
    t67004_tp = t5809_g("!x y. x pow 2 + y pow 2 = &0 <=> x = &0 /\\ y = &0")
    t67005_ar = (t67004_tp, t67003_tp)
    t9927_g(t67005_ar)
end
# source real.ml:1226:1727081
const t67006_g = let
    t67007_ar = t11320_g(PCons(t63126_g, PCons(t43185_g, PCons(t63765_g, NIL))))
    t67008_tp = (((t8548_g))(t43188_g))(t67007_ar)
    t67009_tp = t5809_g("!n. &0 pow n = if n = 0 then &1 else &0")
    t67010_ar = (t67009_tp, t67008_tp)
    t9927_g(t67010_ar)
end
# source real.ml:1230:1727221
const t67011_g = let
    t67012_ar = ((t11330_g))(PCons(t64409_g, NIL))
    t67013_ar = t9360_g(t66602_g)
    t67014_ar = ((t11330_g))(NIL)
    t67015_ar = t9360_g(t66760_g)
    t67016_ar = (((t8548_g))(t67015_ar))(t67014_ar)
    t67017_c = (((t8548_g))(t67016_ar))(t67013_ar)
    t67018_c = PCons(t67017_c, NIL)
    t67019_ar = t11320_g(PCons(t66012_g, NIL))
    t67020_ar = t9360_g(t65859_g)
    t67021_c = (((t8548_g))(t67020_ar))(t67019_ar)
    t67022_ar = PCons(t67021_c, t67018_c)
    t67023_c = ((t6377_g))(t66174_g)
    t67024_ar = PCons(t67023_c, NIL)
    t67025_ar = t11320_g(t67024_ar)
    t67026_ar = t9360_g(t66557_g)
    t67027_c = ((t6377_g))(t65953_g)
    t67028_ar = PCons(t67027_c, NIL)
    t67029_ar = t11311_g(t6067_g, t67028_ar)
    t67030_ar = (((t8548_g))(t67029_ar))(t67026_ar)
    t67031_ar = (((t8548_g))(t67030_ar))(t67025_ar)
    t67032_ar = (((t8548_g))(t67031_ar))(t9267_g)
    t67033_ar = (((t8549_g))(t67032_ar))(t67022_ar)
    t67034_c = (((t8548_g))(t67033_ar))(t67012_ar)
    t67035_c = PCons(t67034_c, NIL)
    t67036_ar = ((t11330_g))(PCons(t43982_g, NIL))
    t67037_ar = t5809_g("n:num <= m")
    t67038_ar = ((t9082_g))(t67037_ar)
    t67039_ar = t11320_g(PCons(t64504_g, PCons(t63048_g, NIL)))
    t67040_ar = (((t8548_g))(t14101_g))(t67039_ar)
    t67041_ar = ((t8574_g))(t67040_ar)
    t67042_ar = ((t11330_g))(PCons(t67006_g, NIL))
    t67043_ar = (((t8548_g))(t67042_ar))(t67041_ar)
    t67044_ar = (((t8548_g))(t67043_ar))(t67038_ar)
    t67045_c = (((t8548_g))(t67044_ar))(t67036_ar)
    t67046_ar = PCons(t67045_c, t67035_c)
    t67047_ar = t5809_g("x = &0")
    t67048_ar = t13728_g(t67047_ar)
    t67049_ar = ((t8574_g))(t9550_g)
    t67050_ar = (((t8548_g))(t67049_ar))(t67048_ar)
    t67051_tp = (((t8549_g))(t67050_ar))(t67046_ar)
    t67052_tp = t5809_g("!m n x. &0 <= x /\\ x <= &1 /\\ n <= m ==> x pow m <= x pow n")
    t67053_ar = (t67052_tp, t67051_tp)
    t9927_g(t67053_ar)
end
# source real.ml:1244:1727885
const t67054_g = let
    t67055_tp = t17435_g(PCons(t66798_g, PCons(t65471_g, NIL)))
    t67056_tp = t5809_g("!n x y. ~(n = 0) /\\ &0 <= y /\\ x pow n <= y pow n ==> x <= y")
    t67057_ar = (t67056_tp, t67055_tp)
    t9927_g(t67057_ar)
end
# source real.ml:1248:1728023
const t67058_g = let
    t67059_tp = t17435_g(PCons(t66720_g, PCons(t65471_g, NIL)))
    t67060_tp = t5809_g("!n x y. &0 <= y /\\ x pow n < y pow n ==> x < y")
    t67061_ar = (t67060_tp, t67059_tp)
    t9927_g(t67061_ar)
end
# source real.ml:1252:1728147
const t67062_g = let
    t67063_ar = t17435_g(PCons(t67054_g, NIL))
    t67064_c = ((t6377_g))(t63049_g)
    t67065_ar = PCons(t67064_c, NIL)
    t67066_ar = t11320_g(t67065_ar)
    t67067_tp = (((t8548_g))(t67066_ar))(t67063_ar)
    t67068_tp = t5809_g("!n x y. ~(n = 0) /\\ &0 <= x /\\ &0 <= y /\\ x pow n = y pow n ==> x = y")
    t67069_ar = (t67068_tp, t67067_tp)
    t9927_g(t67069_ar)
end
# source real.ml:1256:1728319
const t67070_g = let
    t67071_c = ((t6377_g))(t65875_g)
    t67072_c = PCons(t67071_c, NIL)
    t67073_ar = PCons(t65671_g, t67072_c)
    t67074_ar = ((t11330_g))(t67073_ar)
    t67075_ar = t5809_g("n:num")
    t67076_ar = ((t9224_g))(t67075_ar)
    t67077_ar = t9360_g(t67062_g)
    t67078_ar = ((t8574_g))(t9550_g)
    t67079_ar = (((t8548_g))(t67078_ar))(t67077_ar)
    t67080_ar = (((t8548_g))(t67079_ar))(t67076_ar)
    t67081_tp = (((t8548_g))(t67080_ar))(t67074_ar)
    t67082_tp = t5809_g("!n x y. ~(n = 0) /\\ x pow n = y pow n ==> abs x = abs y")
    t67083_ar = (t67082_tp, t67081_tp)
    t9927_g(t67083_ar)
end
# source real.ml:1261:1728541
const t67084_g = let
    t67085_ar = ((t11330_g))(PCons(t66513_g, NIL))
    t67086_ar = t5809_g("n:num")
    t67087_ar = ((t9224_g))(t67086_ar)
    t67088_ar = t9360_g(t67070_g)
    t67089_c = ((t6377_g))(t63901_g)
    t67090_ar = PCons(t67089_c, NIL)
    t67091_ar = t11311_g(t5977_g, t67090_ar)
    t67092_ar = ((t8574_g))(t9550_g)
    t67093_ar = (((t8548_g))(t67092_ar))(t67091_ar)
    t67094_ar = (((t8548_g))(t67093_ar))(t67088_ar)
    t67095_ar = (((t8548_g))(t67094_ar))(t67087_ar)
    t67096_tp = (((t8548_g))(t67095_ar))(t67085_ar)
    t67097_tp = t5809_g("!x n. ~(n = 0) /\\ x pow n = &1 ==> abs(x) = &1")
    t67098_ar = (t67097_tp, t67096_tp)
    t9927_g(t67098_ar)
end
# source real.ml:1267:1728794
const t67099_g = let
    t67100_ar = ((t11330_g))(NIL)
    t67101_ar = ((t8574_g))(t14101_g)
    t67102_ar = ((t11330_g))(PCons(t63890_g, PCons(t66513_g, NIL)))
    t67103_ar = t5809_g("abs x = a ==> x = a \\/ x = --a")
    t67104_ar = ((t65320_g))(t67103_ar)
    t67105_ar = t8160_g(t67104_ar)
    t67106_ar = ((t9476_g))(t8981_g)
    t67107_ar = (((t301_g))(t67106_ar))(t67105_ar)
    t67108_ar = t9571_g(t67107_ar)
    t67109_ar = ((t11330_g))(NIL)
    t67110_c = ((t17434_g))(PCons(t67084_g, NIL))
    t67111_c = PCons(t67110_c, NIL)
    t67112_ar = PCons(t8567_g, t67111_c)
    t67113_ar = t5809_g("abs(x) = &1")
    t67114_ar = t13728_g(t67113_ar)
    t67115_ar = ((t11330_g))(PCons(t63126_g, NIL))
    t67116_ar = t5809_g("n = 0")
    t67117_ar = t13728_g(t67116_ar)
    t67118_ar = ((t8574_g))(t9225_g)
    t67119_ar = (((t8548_g))(t67118_ar))(t67117_ar)
    t67120_ar = (((t8548_g))(t67119_ar))(t67115_ar)
    t67121_ar = (((t8548_g))(t67120_ar))(t67114_ar)
    t67122_ar = (((t8549_g))(t67121_ar))(t67112_ar)
    t67123_ar = (((t8548_g))(t67122_ar))(t67109_ar)
    t67124_ar = (((t8548_g))(t67123_ar))(t67108_ar)
    t67125_ar = (((t8548_g))(t67124_ar))(t67102_ar)
    t67126_ar = (((t8548_g))(t67125_ar))(t67101_ar)
    t67127_ar = (((t8548_g))(t67126_ar))(t67100_ar)
    t67128_tp = (((t8548_g))(t67127_ar))(t65434_g)
    t67129_tp = t5809_g("!x n. x pow n = &1 <=> abs(x) = &1 /\\ (x < &0 ==> EVEN(n)) \\/ n = 0")
    t67130_ar = (t67129_tp, t67128_tp)
    t9927_g(t67130_ar)
end
# source real.ml:1279:1729319
const t67131_g = let
    t67132_ar = ((t8710_g))(t9046_g)
    t67133_ar = ((t8574_g))(t67132_ar)
    t67134_c = ((t6377_g))(t44763_g)
    t67135_c = PCons(t67134_c, NIL)
    t67136_ar = PCons(t63890_g, t67135_c)
    t67137_c = ((t11330_g))(t67136_ar)
    t67138_c = PCons(t67137_c, NIL)
    t67139_ar = ((t11330_g))(NIL)
    t67140_ar = t9360_g(t66798_g)
    t67141_c = (((t8548_g))(t67140_ar))(t67139_ar)
    t67142_ar = PCons(t67141_c, t67138_c)
    t67143_ar = t5809_g("--y pow n < --x pow n")
    t67144_ar = (((t9575_g))(t67143_ar))(t9046_g)
    t67145_ar = (((t8549_g))(t67144_ar))(t67142_ar)
    t67146_ar = (((t8548_g))(t67145_ar))(t67133_ar)
    t67147_c = (((t8548_g))(t67146_ar))(t65434_g)
    t67148_c = PCons(t67147_c, NIL)
    t67149_c = ((t6377_g))(t44763_g)
    t67150_c = PCons(t67149_c, NIL)
    t67151_ar = PCons(t63890_g, t67150_c)
    t67152_ar = ((t11330_g))(t67151_ar)
    t67153_c = (((t8548_g))(t67152_ar))(t65434_g)
    t67154_c = PCons(t67153_c, NIL)
    t67155_c = ((t11397_g))(PCons(t65843_g, PCons(t65859_g, NIL)))
    t67156_ar = PCons(t67155_c, t67154_c)
    t67157_ar = t5809_g("&0 < --x pow n /\\ &0 <= y pow n")
    t67158_ar = (((t9575_g))(t67157_ar))(t9046_g)
    t67159_ar = ((t11397_g))(PCons(t66798_g, NIL))
    t67160_ar = t5809_g("&0 <= x \\/ &0 < --x")
    t67161_ar = ((t65320_g))(t67160_ar)
    t67162_ar = t9309_g(t67161_ar)
    t67163_ar = (((t8548_g))(t67162_ar))(t67159_ar)
    t67164_ar = (((t8548_g))(t67163_ar))(t67158_ar)
    t67165_c = (((t8549_g))(t67164_ar))(t67156_ar)
    t67166_ar = PCons(t67165_c, t67148_c)
    t67167_ar = t5809_g("y:real")
    t67168_ar = (((t6794_g))(t67167_ar))(t64456_g)
    t67169_ar = t9309_g(t67168_ar)
    t67170_ar = ((t11330_g))(PCons(t48349_g, NIL))
    t67171_ar = t5809_g("n = 0")
    t67172_ar = t13728_g(t67171_ar)
    t67173_ar = ((t8574_g))(t9225_g)
    t67174_ar = (((t8548_g))(t67173_ar))(t67172_ar)
    t67175_ar = (((t8548_g))(t67174_ar))(t67170_ar)
    t67176_ar = (((t8548_g))(t67175_ar))(t9550_g)
    t67177_ar = (((t8548_g))(t67176_ar))(t67169_ar)
    t67178_tp = (((t8549_g))(t67177_ar))(t67166_ar)
    t67179_tp = t5809_g("!n x y. x < y /\\ ODD n ==> x pow n < y pow n")
    t67180_ar = (t67179_tp, t67178_tp)
    t9927_g(t67180_ar)
end
# source real.ml:1294:1730043
const t67181_g = let
    t67182_ar = ((t11397_g))(PCons(t67131_g, NIL))
    t67183_ar = ((t8574_g))(t9550_g)
    t67184_ar = t11320_g(PCons(t64372_g, NIL))
    t67185_ar = (((t8548_g))(t67184_ar))(t67183_ar)
    t67186_tp = (((t8548_g))(t67185_ar))(t67182_ar)
    t67187_tp = t5809_g("!n x y. x <= y /\\ ODD n ==> x pow n <= y pow n")
    t67188_ar = (t67187_tp, t67186_tp)
    t9927_g(t67188_ar)
end
# source real.ml:1299:1730214
const t67189_g = let
    t67190_tp = t17435_g(PCons(t67131_g, PCons(t67181_g, PCons(t65471_g, NIL))))
    t67191_tp = t5809_g("!n x y. ODD n ==> (x pow n < y pow n <=> x < y)")
    t67192_ar = (t67191_tp, t67190_tp)
    t9927_g(t67192_ar)
end
# source real.ml:1303:1730364
const t67193_g = let
    t67194_tp = t17435_g(PCons(t67131_g, PCons(t67181_g, PCons(t65471_g, NIL))))
    t67195_tp = t5809_g("!n x y. ODD n ==> (x pow n <= y pow n <=> x <= y)")
    t67196_ar = (t67195_tp, t67194_tp)
    t9927_g(t67196_ar)
end
# source real.ml:1307:1730516
const t67197_g = let
    t67198_c = ((t6377_g))(t63049_g)
    t67199_ar = PCons(t67198_c, PCons(t67193_g, NIL))
    t67200_tp = t11388_g(t67199_ar)
    t67201_tp = t5809_g("!n x y. ODD n ==> (x pow n = y pow n <=> x = y)")
    t67202_ar = (t67201_tp, t67200_tp)
    t9927_g(t67202_ar)
end
# source real.ml:1311:1730658
const t67203_g = let
    t67204_tp = t17435_g(PCons(t67197_g, NIL))
    t67205_tp = t5809_g("!n x y. ODD n /\\ x pow n = y pow n ==> x = y")
    t67206_ar = (t67205_tp, t67204_tp)
    t9927_g(t67206_ar)
end
# source real.ml:1315:1730772
const t67207_g = let
    t67208_c = ((t6377_g))(t66882_g)
    t67209_ar = PCons(t67208_c, NIL)
    t67210_ar = ((t11330_g))(t67209_ar)
    t67211_ar = t11270_g(PCons(t44918_g, NIL))
    t67212_ar = t5809_g("m:num")
    t67213_ar = (((t9480_g))(t67212_ar))(t8981_g)
    t67214_ar = (((t301_g))(t67213_ar))(t67211_ar)
    t67215_ar = t9571_g(t67214_ar)
    t67216_ar = t11320_g(PCons(t66971_g, NIL))
    t67217_c = ((t17434_g))(PCons(t67070_g, NIL))
    t67218_ar = PCons(t67217_c, PCons(t8567_g, NIL))
    t67219_c = ((t6377_g))(t44758_g)
    t67220_c = PCons(t67219_c, NIL)
    t67221_ar = PCons(t67197_g, t67220_c)
    t67222_ar = ((t11397_g))(t67221_ar)
    t67223_ar = ((t11330_g))(PCons(t63126_g, PCons(t48349_g, NIL)))
    t67224_ar = t5809_g("n = 0")
    t67225_ar = t13728_g(t67224_ar)
    t67226_ar = ((t8574_g))(t9225_g)
    t67227_ar = (((t8548_g))(t67226_ar))(t67225_ar)
    t67228_ar = (((t8548_g))(t67227_ar))(t67223_ar)
    t67229_ar = (((t8548_g))(t67228_ar))(t14101_g)
    t67230_ar = (((t8548_g))(t67229_ar))(t67222_ar)
    t67231_ar = (((t8548_g))(t67230_ar))(t9062_g)
    t67232_ar = (((t8549_g))(t67231_ar))(t67218_ar)
    t67233_ar = (((t8548_g))(t67232_ar))(t67216_ar)
    t67234_ar = (((t8548_g))(t67233_ar))(t9020_g)
    t67235_ar = (((t8548_g))(t67234_ar))(t67215_ar)
    t67236_tp = (((t8548_g))(t67235_ar))(t67210_ar)
    t67237_tp = t5809_g("!n x y. x pow n = y pow n <=>\n           if EVEN n then n = 0 \\/ abs x = abs y else x = y")
    t67238_ar = (t67237_tp, t67236_tp)
    t9927_g(t67238_ar)
end
# source real.ml:1326:1731300
const t67239_g = let
    t67240_tp = t11388_g(PCons(t67207_g, PCons(t65680_g, NIL)))
    t67241_tp = t5809_g("!x n. EVEN n ==> abs x pow n = x pow n")
    t67242_ar = (t67241_tp, t67240_tp)
    t9927_g(t67242_ar)
end
# source real.ml:1330:1731418
const t67243_g = let
    t67244_ar = t17435_g(PCons(t45535_g, PCons(t43739_g, NIL)))
    t67245_ar = t11320_g(PCons(t65391_g, NIL))
    t67246_ar = t11320_g(PCons(t65620_g, NIL))
    t67247_ar = ((t8574_g))(t9225_g)
    t67248_ar = (((t8548_g))(t67247_ar))(t67246_ar)
    t67249_ar = (((t8548_g))(t67248_ar))(t67245_ar)
    t67250_tp = (((t8548_g))(t67249_ar))(t67244_ar)
    t67251_tp = t5809_g("!m n. &(m MOD n):real = &m - &(m DIV n) * &n")
    t67252_ar = (t67251_tp, t67250_tp)
    t9927_g(t67252_ar)
end
# source real.ml:1336:1731633
const t67253_g = let
    t67254_ar = t11320_g(PCons(t67243_g, NIL))
    t67255_ar = ((t11397_g))(PCons(t65647_g, PCons(t66074_g, PCons(t63056_g, NIL))))
    t67256_ar = t5809_g("&n:real")
    t67257_ar = ((t9224_g))(t67256_ar)
    t67258_ar = t9360_g(t66904_g)
    t67259_ar = (((t8548_g))(t67258_ar))(t67257_ar)
    t67260_ar = (((t8548_g))(t67259_ar))(t67255_ar)
    t67261_ar = (((t8548_g))(t67260_ar))(t67254_ar)
    t67262_c = (((t8548_g))(t67261_ar))(t65434_g)
    t67263_c = PCons(t67262_c, NIL)
    t67264_c = ((t11330_g))(PCons(t45527_g, PCons(t63128_g, PCons(t63054_g, PCons(t63761_g, PCons(t65536_g, NIL))))))
    t67265_ar = PCons(t67264_c, t67263_c)
    t67266_ar = t5809_g("n = 0")
    t67267_ar = t13728_g(t67266_ar)
    t67268_ar = ((t8574_g))(t9225_g)
    t67269_ar = (((t8548_g))(t67268_ar))(t67267_ar)
    t67270_tp = (((t8549_g))(t67269_ar))(t67265_ar)
    t67271_tp = t5809_g("!m n. &(m DIV n):real = &m / &n - &(m MOD n) / &n")
    t67272_ar = (t67271_tp, t67270_tp)
    t9927_g(t67272_ar)
end
# source real.ml:1349:1732309
const t67273_g = let
    t67274_ar = ((t8710_g))(t9046_g)
    t67275_ar = ((t8574_g))(t67274_ar)
    t67276_ar = t9360_g(t65896_g)
    t67277_ar = ((t11397_g))(PCons(t65881_g, PCons(t64335_g, NIL)))
    t67278_ar = t9360_g(t65605_g)
    t67279_ar = ((t8574_g))(t9550_g)
    t67280_ar = (((t8548_g))(t67279_ar))(t67278_ar)
    t67281_c = (((t8548_g))(t67280_ar))(t67277_ar)
    t67282_c = PCons(t67281_c, NIL)
    t67283_ar = ((t8574_g))(t9550_g)
    t67284_ar = ((t11330_g))(PCons(t63765_g, PCons(t63042_g, NIL)))
    t67285_c = (((t8548_g))(t67284_ar))(t67283_ar)
    t67286_ar = PCons(t67285_c, t67282_c)
    t67287_ar = t5809_g("u = &0")
    t67288_ar = t13728_g(t67287_ar)
    t67289_ar = ((t8574_g))(t9225_g)
    t67290_ar = (((t8548_g))(t67289_ar))(t67288_ar)
    t67291_ar = (((t8549_g))(t67290_ar))(t67286_ar)
    t67292_ar = (((t8548_g))(t67291_ar))(t67276_ar)
    t67293_ar = (((t8548_g))(t67292_ar))(t67275_ar)
    t67294_tp = (((t8548_g))(t67293_ar))(t65434_g)
    t67295_tp = t5809_g("!x y a u v. x < a /\\ y < b /\\ &0 <= u /\\ &0 <= v /\\ u + v = &1\n               ==> u * x + v * y < u * a + v * b")
    t67296_ar = (t67295_tp, t67294_tp)
    t9927_g(t67296_ar)
end
# source real.ml:1359:1732779
const t67297_g = let
    t67298_tp = ((t40967_g))(PCons(t65510_g, PCons(t65881_g, NIL)))
    t67299_tp = t5809_g("!x y a u v. x <= a /\\ y <= b /\\ &0 <= u /\\ &0 <= v /\\ u + v = &1\n               ==> u * x + v * y <= u * a + v * b")
    t67300_ar = (t67299_tp, t67298_tp)
    t9927_g(t67300_ar)
end
# source real.ml:1364:1732975
const t67301_g = let
    t67302_ar = t5809_g("u + v = &1 ==> u * a + v * a = a")
    t67303_c = t17440_g(PCons(t63046_g, PCons(t65407_g, NIL)), t67302_ar)
    t67304_c = PCons(t67303_c, NIL)
    t67305_ar = PCons(t67273_g, t67304_c)
    t67306_tp = t17435_g(t67305_ar)
    t67307_tp = t5809_g("!x y a u v. x < a /\\ y < a /\\ &0 <= u /\\ &0 <= v /\\ (u + v = &1)\n               ==> u * x + v * y < a")
    t67308_ar = (t67307_tp, t67306_tp)
    t9927_g(t67308_ar)
end
# source real.ml:1370:1733232
const t67309_g = let
    t67310_ar = t5809_g("u + v = &1 ==> u * a + v * a = a")
    t67311_c = t17440_g(PCons(t63046_g, PCons(t65407_g, NIL)), t67310_ar)
    t67312_c = PCons(t67311_c, NIL)
    t67313_ar = PCons(t67297_g, t67312_c)
    t67314_tp = t17435_g(t67313_ar)
    t67315_tp = t5809_g("!x y a u v. x <= a /\\ y <= a /\\ &0 <= u /\\ &0 <= v /\\ (u + v = &1)\n               ==> u * x + v * y <= a")
    t67316_ar = (t67315_tp, t67314_tp)
    t9927_g(t67316_ar)
end
# source real.ml:1376:1733492
const t67317_g = let
    t67318_ar = t5809_g("u + v = &1 ==> u * a + v * a = a")
    t67319_c = t17440_g(PCons(t63046_g, PCons(t65407_g, NIL)), t67318_ar)
    t67320_c = PCons(t67319_c, NIL)
    t67321_ar = PCons(t67273_g, t67320_c)
    t67322_tp = t17435_g(t67321_ar)
    t67323_tp = t5809_g("!x y a u v.\n        a < x /\\ a < y /\\ &0 <= u /\\ &0 <= v /\\ u + v = &1\n        ==> a < u * x + v * y")
    t67324_ar = (t67323_tp, t67322_tp)
    t9927_g(t67324_ar)
end
# source real.ml:1383:1733748
const t67325_g = let
    t67326_ar = t5809_g("u + v = &1 ==> u * a + v * a = a")
    t67327_c = t17440_g(PCons(t63046_g, PCons(t65407_g, NIL)), t67326_ar)
    t67328_c = PCons(t67327_c, NIL)
    t67329_ar = PCons(t67297_g, t67328_c)
    t67330_tp = t17435_g(t67329_ar)
    t67331_tp = t5809_g("!x y a u v.\n        a <= x /\\ a <= y /\\ &0 <= u /\\ &0 <= v /\\ u + v = &1\n        ==> a <= u * x + v * y")
    t67332_ar = (t67331_tp, t67330_tp)
    t9927_g(t67332_ar)
end
# source real.ml:1390:1734007
const t67333_g = let
    t67334_ar = t5809_g("u + v = &1 ==> u * a + v * a = a")
    t67335_c = t17440_g(PCons(t63046_g, PCons(t65407_g, NIL)), t67334_ar)
    t67336_c = PCons(t67335_c, NIL)
    t67337_ar = PCons(t67297_g, t67336_c)
    t67338_tp = t17435_g(t67337_ar)
    t67339_tp = t5809_g("!x y a b u v.\n        a <= x /\\ x <= b /\\ a <= y /\\ y <= b /\\\n        &0 <= u /\\ &0 <= v /\\ u + v = &1\n        ==> a <= u * x + v * y /\\ u * x + v * y <= b")
    t67340_ar = (t67339_tp, t67338_tp)
    t9927_g(t67340_ar)
end
# source real.ml:1398:1734319
const t67341_g = let
    t67342_ar = t5809_g("u + v = &1 ==> u * a + v * a = a")
    t67343_c = t17440_g(PCons(t63046_g, PCons(t65407_g, NIL)), t67342_ar)
    t67344_c = PCons(t67343_c, NIL)
    t67345_ar = PCons(t67273_g, t67344_c)
    t67346_tp = t17435_g(t67345_ar)
    t67347_tp = t5809_g("!x y a b u v.\n        a < x /\\ x < b /\\ a < y /\\ y < b /\\\n        &0 <= u /\\ &0 <= v /\\ u + v = &1\n        ==> a < u * x + v * y /\\ u * x + v * y < b")
    t67348_ar = (t67347_tp, t67346_tp)
    t9927_g(t67348_ar)
end
# source real.ml:1410:1734866
const t67349_g = let
    t67350_tp = t17435_g(NIL)
    t67351_tp = t5809_g("(!x. (?n. x = &n) ==> P x) <=> !n. P(&n)")
    t67352_ar = (t67351_tp, t67350_tp)
    l67353_lemma = t9927_g(t67352_ar)
    t67354_ar = t5809_g("~(M <= M - &1)")
    t67355_c = ((t65320_g))(t67354_ar)
    t67356_c = PCons(t67355_c, NIL)
    t67357_c = PCons(t63051_g, t67356_c)
    t67358_c = PCons(t63058_g, t67357_c)
    t67359_ar = PCons(t65587_g, t67358_c)
    t67360_ar = t17435_g(t67359_ar)
    t67361_ar = t11320_g(PCons(l67353_lemma, NIL))
    t67362_ar = t5809_g("\\y. ?n. y = &n")
    t67363_ar = (((t6794_g))(t67362_ar))(t63430_g)
    t67364_ar = ((t9046_g))(t67363_ar)
    t67365_ar = (((t8548_g))(t67364_ar))(t67361_ar)
    t67366_tp = (((t8548_g))(t67365_ar))(t67360_ar)
    t67367_tp = t5809_g("!x. ?n. x <= &n")
    t67368_ar = (t67367_tp, t67366_tp)
    t9927_g(t67368_ar)
end
# source real.ml:1417:1735177
const t67369_g = let
    t67370_ar = t5809_g("x <= n ==> x < n + &1")
    t67371_c = ((t65320_g))(t67370_ar)
    t67372_c = PCons(t67371_c, NIL)
    t67373_c = PCons(t63058_g, t67372_c)
    t67374_ar = PCons(t67349_g, t67373_c)
    t67375_tp = t17435_g(t67374_ar)
    t67376_tp = t5809_g("!x. ?n. x < &n")
    t67377_ar = (t67376_tp, t67375_tp)
    t9927_g(t67377_ar)
end
# source real.ml:1422:1735321
const t67378_g = let
    t67379_tp = t17435_g(PCons(t67369_g, PCons(t66404_g, NIL)))
    t67380_tp = t5809_g("!x. &0 < x ==> !y. ?n. y < &n * x")
    t67381_ar = (t67380_tp, t67379_tp)
    t9927_g(t67381_ar)
end
# source real.ml:1426:1735429
const t67382_g = let
    t67383_ar = ((t17434_g))(PCons(t66518_g, PCons(t65953_g, PCons(t66012_g, PCons(t64347_g, PCons(t65462_g, NIL))))))
    t67384_ar = t9360_g(t11751_g)
    t67385_ar = t5809_g("inv(e)")
    t67386_ar = (((t6794_g))(t67385_ar))(t67369_g)
    t67387_ar = ((t9046_g))(t67386_ar)
    t67388_c = t17435_g(PCons(t64347_g, NIL))
    t67389_c = PCons(t67388_c, NIL)
    t67390_ar = PCons(t8567_g, t67389_c)
    t67391_ar = (((t8548_g))(t9225_g))(t9062_g)
    t67392_ar = (((t8549_g))(t67391_ar))(t67390_ar)
    t67393_ar = (((t8548_g))(t67392_ar))(t9020_g)
    t67394_ar = (((t8548_g))(t67393_ar))(t67387_ar)
    t67395_ar = (((t8548_g))(t67394_ar))(t67384_ar)
    t67396_tp = (((t8548_g))(t67395_ar))(t67383_ar)
    t67397_tp = t5809_g("!e. &0 < e <=> ?n. ~(n = 0) /\\ &0 < inv(&n) /\\ inv(&n) < e")
    t67398_ar = (t67397_tp, t67396_tp)
    t9927_g(t67398_ar)
end
# source real.ml:1434:1735789
const t67399_g = let
    t67400_ar = t5809_g("&1 + (n + &1) * x <= (&1 + x) * (&1 + n * x) <=> &0 <= n * x * x")
    t67401_c = ((t65320_g))(t67400_ar)
    t67402_c = PCons(t67401_c, NIL)
    t67403_c = PCons(t64504_g, t67402_c)
    t67404_ar = PCons(t63053_g, t67403_c)
    t67405_ar = ((t11397_g))(t67404_ar)
    t67406_ar = t5809_g("&0 <= x ==> &0 <= &1 + x")
    t67407_c = ((t65320_g))(t67406_ar)
    t67408_c = PCons(t67407_c, NIL)
    t67409_ar = PCons(t65881_g, t67408_c)
    t67410_ar = ((t11397_g))(t67409_ar)
    t67411_ar = t5809_g("(&1 + x) * (&1 + &n * x)")
    t67412_ar = ((t9224_g))(t67411_ar)
    t67413_ar = t9360_g(t63050_g)
    t67414_c = ((t6377_g))(t65361_g)
    t67415_ar = PCons(t67414_c, NIL)
    t67416_ar = t11320_g(t67415_ar)
    t67417_ar = t11320_g(PCons(t63126_g, PCons(t63765_g, PCons(t63803_g, PCons(t63048_g, NIL)))))
    t67418_ar = t11320_g(PCons(t11720_g, NIL))
    t67419_ar = (((t8548_g))(t9225_g))(t67418_ar)
    t67420_ar = (((t8548_g))(t67419_ar))(t9020_g)
    t67421_ar = (((t8548_g))(t67420_ar))(t43188_g)
    t67422_ar = (((t8548_g))(t67421_ar))(t67417_ar)
    t67423_ar = (((t8548_g))(t67422_ar))(t67416_ar)
    t67424_ar = (((t8548_g))(t67423_ar))(t67413_ar)
    t67425_ar = (((t8548_g))(t67424_ar))(t67412_ar)
    t67426_ar = (((t8548_g))(t67425_ar))(t67410_ar)
    t67427_tp = (((t8548_g))(t67426_ar))(t67405_ar)
    t67428_tp = t5809_g("!x n. &0 <= x ==> &1 + &n * x <= (&1 + x) pow n")
    t67429_ar = (t67428_tp, t67427_tp)
    t9927_g(t67429_ar)
end
# source real.ml:1445:1736345
const t67430_g = let
    t67431_ar = t5809_g("&1 < x ==> &0 <= x - &1")
    t67432_c = ((t65320_g))(t67431_ar)
    t67433_c = PCons(t67432_c, NIL)
    t67434_c = PCons(t65533_g, t67433_c)
    t67435_ar = PCons(t67399_g, t67434_c)
    t67436_ar = ((t17434_g))(t67435_ar)
    t67437_ar = t5809_g("x < y ==> x < &1 + y")
    t67438_c = ((t65320_g))(t67437_ar)
    t67439_ar = PCons(t67438_c, NIL)
    t67440_ar = ((t11397_g))(t67439_ar)
    t67441_ar = t5809_g("&1 + &n * (x - &1)")
    t67442_ar = ((t9224_g))(t67441_ar)
    t67443_ar = t9360_g(t64339_g)
    t67444_ar = t5809_g("n:num")
    t67445_ar = ((t9222_g))(t67444_ar)
    t67446_ar = t9360_g(t11751_g)
    t67447_ar = t5809_g("y:real")
    t67448_ar = ((t6794_g))(t67447_ar)
    t67449_ar = (((t301_g))(t9046_g))(t67448_ar)
    t67450_ar = t9477_g(t67449_ar)
    t67451_ar = ((t11330_g))(PCons(t64378_g, NIL))
    t67452_ar = t5809_g("x - &1")
    t67453_ar = (((t6794_g))(t67452_ar))(t67378_g)
    t67454_ar = ((t9046_g))(t67453_ar)
    t67455_ar = ((t8574_g))(t9550_g)
    t67456_ar = (((t8548_g))(t67455_ar))(t67454_ar)
    t67457_ar = (((t8548_g))(t67456_ar))(t67451_ar)
    t67458_ar = (((t8548_g))(t67457_ar))(t67450_ar)
    t67459_ar = (((t8548_g))(t67458_ar))(t67446_ar)
    t67460_ar = (((t8548_g))(t67459_ar))(t67445_ar)
    t67461_ar = (((t8548_g))(t67460_ar))(t9020_g)
    t67462_ar = (((t8548_g))(t67461_ar))(t67443_ar)
    t67463_ar = (((t8548_g))(t67462_ar))(t67442_ar)
    t67464_ar = (((t8548_g))(t67463_ar))(t67440_ar)
    t67465_tp = (((t8548_g))(t67464_ar))(t67436_ar)
    t67466_tp = t5809_g("!x y. &1 < x ==> ?n. y < x pow n")
    t67467_ar = (t67466_tp, t67465_tp)
    t9927_g(t67467_ar)
end
# source real.ml:1456:1736839
const t67468_g = let
    t67469_tp = t11388_g(PCons(t67430_g, PCons(t65328_g, PCons(t48349_g, NIL))))
    t67470_tp = t5809_g("!x. ?n. x < &2 pow n")
    t67471_ar = (t67470_tp, t67469_tp)
    t9927_g(t67471_ar)
end
# source real.ml:1460:1736945
const t67472_g = let
    t67473_c = ((t6377_g))(t66174_g)
    t67474_ar = PCons(t67473_c, PCons(t65974_g, PCons(t66518_g, NIL)))
    t67475_ar = ((t11397_g))(t67474_ar)
    t67476_c = ((t6377_g))(t65953_g)
    t67477_ar = PCons(t67476_c, NIL)
    t67478_ar = t11311_g(t6067_g, t67477_ar)
    t67479_ar = t9360_g(t11751_g)
    t67480_ar = t8160_g(t67430_g)
    t67481_ar = t5809_g("inv(y)")
    t67482_ar = ((t6794_g))(t67481_ar)
    t67483_ar = (((t301_g))(t9046_g))(t67482_ar)
    t67484_ar = (((t301_g))(t67483_ar))(t67480_ar)
    t67485_ar = t9477_g(t67484_ar)
    t67486_c = t11320_g(PCons(t66048_g, NIL))
    t67487_c = PCons(t67486_c, NIL)
    t67488_c = ((t11397_g))(PCons(t66518_g, NIL))
    t67489_ar = PCons(t67488_c, t67487_c)
    t67490_ar = t5809_g("inv(&1) < inv(x)")
    t67491_ar = (((t9575_g))(t67490_ar))(t9046_g)
    t67492_c = ((t17434_g))(PCons(t66504_g, PCons(t64343_g, PCons(t64388_g, NIL))))
    t67493_c = PCons(t67492_c, NIL)
    t67494_ar = PCons(t8567_g, t67493_c)
    t67495_ar = t5809_g("&0 < x")
    t67496_ar = t13728_g(t67495_ar)
    t67497_ar = ((t8574_g))(t9550_g)
    t67498_ar = (((t8548_g))(t67497_ar))(t67496_ar)
    t67499_ar = (((t8549_g))(t67498_ar))(t67494_ar)
    t67500_ar = (((t8548_g))(t67499_ar))(t67491_ar)
    t67501_ar = (((t8549_g))(t67500_ar))(t67489_ar)
    t67502_ar = (((t8548_g))(t67501_ar))(t67485_ar)
    t67503_ar = (((t8548_g))(t67502_ar))(t67479_ar)
    t67504_ar = (((t8548_g))(t67503_ar))(t9225_g)
    t67505_ar = (((t8548_g))(t67504_ar))(t9020_g)
    t67506_ar = (((t8548_g))(t67505_ar))(t67478_ar)
    t67507_tp = (((t8548_g))(t67506_ar))(t67475_ar)
    t67508_tp = t5809_g("!x y. &0 < y /\\ x < &1 ==> ?n. x pow n < y")
    t67509_ar = (t67508_tp, t67507_tp)
    t9927_g(t67509_ar)
end
# source real.ml:1475:1737746
const t67510_g = let
    t67511_ar = t5809_g("(real_sgn:real->real) x =\n        if &0 < x then &1 else if x < &0 then -- &1 else &0")
    ((t41122_g))(t67511_ar)
end
# source real.ml:1479:1737868
const t67512_g = let
    t67513_ar = t11320_g(PCons(t67510_g, NIL))
    t67514_tp = (((t8548_g))(t67513_ar))(t65434_g)
    t67515_tp = t5809_g("real_sgn(&0) = &0")
    t67516_ar = (t67515_tp, t67514_tp)
    t9927_g(t67516_ar)
end
# source real.ml:1483:1737962
const t67517_g = let
    t67518_ar = t11320_g(PCons(t67510_g, NIL))
    t67519_tp = (((t8548_g))(t67518_ar))(t65434_g)
    t67520_tp = t5809_g("!x. real_sgn(--x) = --(real_sgn x)")
    t67521_ar = (t67520_tp, t67519_tp)
    t9927_g(t67521_ar)
end
# source real.ml:1487:1738075
const t67522_g = let
    t67523_ar = t11320_g(PCons(t67510_g, NIL))
    t67524_tp = (((t8548_g))(t67523_ar))(t65434_g)
    t67525_tp = t5809_g("!x. real_sgn(x) * abs(x) = x")
    t67526_ar = (t67525_tp, t67524_tp)
    t9927_g(t67526_ar)
end
# source real.ml:1491:1738182
const t67527_g = let
    t67528_ar = t11320_g(PCons(t67510_g, NIL))
    t67529_ar = (((t8548_g))(t9225_g))(t67528_ar)
    t67530_tp = (((t8548_g))(t67529_ar))(t65434_g)
    t67531_tp = t5809_g("!x. real_sgn x * x = abs x")
    t67532_ar = (t67531_tp, t67530_tp)
    t9927_g(t67532_ar)
end
# source real.ml:1495:1738304
const t67533_g = let
    t67534_tp = t17435_g(PCons(t67522_g, NIL))
    t67535_tp = t5809_g("!x y:real. x = y <=> real_sgn x = real_sgn y /\\ abs x = abs y")
    t67536_ar = (t67535_tp, t67534_tp)
    t9927_g(t67536_ar)
end
# source real.ml:1499:1738429
const t67537_g = let
    t67538_ar = t11320_g(PCons(t67510_g, NIL))
    t67539_tp = (((t8548_g))(t67538_ar))(t65434_g)
    t67540_tp = t5809_g("!x. abs(real_sgn x) = real_sgn(abs x)")
    t67541_ar = (t67540_tp, t67539_tp)
    t9927_g(t67541_ar)
end
# source real.ml:1503:1738545
const t67542_g = let
    t67543_c = ((t6377_g))(t63045_g)
    t67544_c = PCons(t67543_c, PCons(t65653_g, PCons(t66042_g, PCons(t64474_g, NIL))))
    t67545_ar = PCons(t63128_g, t67544_c)
    t67546_ar = ((t11397_g))(t67545_ar)
    t67547_c = ((t6377_g))(t67522_g)
    t67548_ar = PCons(t67547_c, NIL)
    t67549_ar = (((t301_g))(t5977_g))(t5990_g)
    t67550_ar = t11311_g(t67549_ar, t67548_ar)
    t67551_c = (((t8548_g))(t67550_ar))(t67546_ar)
    t67552_c = PCons(t67551_c, NIL)
    t67553_c = ((t11330_g))(PCons(t63128_g, PCons(t63765_g, PCons(t67512_g, NIL))))
    t67554_ar = PCons(t67553_c, t67552_c)
    t67555_ar = t5809_g("x = &0")
    t67556_ar = t13728_g(t67555_ar)
    t67557_ar = (((t8548_g))(t9225_g))(t67556_ar)
    t67558_tp = (((t8549_g))(t67557_ar))(t67554_ar)
    t67559_tp = t5809_g("!x. real_sgn x = x / abs x")
    t67560_ar = (t67559_tp, t67558_tp)
    t9927_g(t67560_ar)
end
# source real.ml:1511:1738884
const t67561_g = let
    t67562_ar = t11320_g(PCons(t67542_g, PCons(t65795_g, PCons(t63128_g, PCons(t66136_g, NIL)))))
    t67563_tp = (((t8548_g))(t67562_ar))(t65434_g)
    t67564_tp = t5809_g("!x y. real_sgn(x * y) = real_sgn(x) * real_sgn(y)")
    t67565_ar = (t67564_tp, t67563_tp)
    t9927_g(t67565_ar)
end
# source real.ml:1516:1739052
const t67566_g = let
    t67567_ar = t5809_g("x < &0 <=> &0 < --x")
    t67568_c = ((t65320_g))(t67567_ar)
    t67569_c = PCons(t67568_c, NIL)
    t67570_c = ((t6377_g))(t66016_g)
    t67571_c = PCons(t67570_c, t67569_c)
    t67572_c = PCons(t66012_g, t67571_c)
    t67573_ar = PCons(t67510_g, t67572_c)
    t67574_tp = t11320_g(t67573_ar)
    t67575_tp = t5809_g("!x. real_sgn(inv x) = real_sgn x")
    t67576_ar = (t67575_tp, t67574_tp)
    t9927_g(t67576_ar)
end
# source real.ml:1521:1739226
const t67577_g = let
    t67578_ar = t11320_g(PCons(t63128_g, PCons(t66136_g, PCons(t65953_g, NIL))))
    t67579_ar = t11320_g(PCons(t67542_g, PCons(t66132_g, NIL)))
    t67580_ar = (((t8548_g))(t67579_ar))(t67578_ar)
    t67581_tp = (((t8548_g))(t67580_ar))(t65434_g)
    t67582_tp = t5809_g("!x y. real_sgn(x / y) = real_sgn(x) / real_sgn(y)")
    t67583_ar = (t67582_tp, t67581_tp)
    t9927_g(t67583_ar)
end
# source real.ml:1527:1739427
const t67584_g = let
    t67585_ar = t11320_g(PCons(t67510_g, NIL))
    t67586_tp = (((t8548_g))(t67585_ar))(t65434_g)
    t67587_tp = t5809_g("(!x. real_sgn x = &0 <=> x = &0) /\\\n   (!x. real_sgn x = &1 <=> x > &0) /\\\n   (!x. real_sgn x = -- &1 <=> x < &0)")
    t67588_ar = (t67587_tp, t67586_tp)
    t9927_g(t67588_ar)
end
# source real.ml:1533:1739618
const t67589_g = let
    t67590_ar = t17435_g(NIL)
    t67591_ar = t11320_g(PCons(t67510_g, NIL))
    t67592_tp = (((t8548_g))(t67591_ar))(t67590_ar)
    t67593_tp = t5809_g("!x. real_sgn x = &0 \\/ real_sgn x = &1 \\/ real_sgn x = -- &1")
    t67594_ar = (t67593_tp, t67592_tp)
    t9927_g(t67594_ar)
end
# source real.ml:1537:1739756
const t67595_g = let
    t67596_ar = t11320_g(PCons(t67510_g, NIL))
    t67597_tp = (((t8548_g))(t67596_ar))(t65434_g)
    t67598_tp = t5809_g("(!x. &0 <= real_sgn x <=> &0 <= x) /\\\n   (!x. &0 < real_sgn x <=> &0 < x) /\\\n   (!x. &0 >= real_sgn x <=> &0 >= x) /\\\n   (!x. &0 > real_sgn x <=> &0 > x) /\\\n   (!x. &0 = real_sgn x <=> &0 = x) /\\\n   (!x. real_sgn x <= &0 <=> x <= &0) /\\\n   (!x. real_sgn x < &0 <=> x < &0) /\\\n   (!x. real_sgn x >= &0 <=> x >= &0) /\\\n   (!x. real_sgn x > &0 <=> x > &0) /\\\n   (!x. real_sgn x = &0 <=> x = &0)")
    t67599_ar = (t67598_tp, t67597_tp)
    t9927_g(t67599_ar)
end
# source real.ml:1550:1740228
const t67600_g = let
    t67601_ar = t11320_g(PCons(t67510_g, PCons(t65498_g, NIL)))
    t67602_ar = ((t11330_g))(PCons(t67561_g, PCons(t63126_g, NIL)))
    t67603_ar = (((t8548_g))(t9225_g))(t43188_g)
    t67604_ar = (((t8548_g))(t67603_ar))(t67602_ar)
    t67605_tp = (((t8548_g))(t67604_ar))(t67601_ar)
    t67606_tp = t5809_g("!x n. real_sgn(x pow n) = real_sgn(x) pow n")
    t67607_ar = (t67606_tp, t67605_tp)
    t9927_g(t67607_ar)
end
# source real.ml:1555:1740418
const t67608_g = let
    t67609_ar = t11320_g(PCons(t66437_g, PCons(t65653_g, PCons(t48349_g, NIL))))
    t67610_ar = t5809_g("&0 <= x ==> (x <= &0 <=> x = &0)")
    t67611_c = ((t65320_g))(t67610_ar)
    t67612_c = PCons(t67611_c, NIL)
    t67613_c = PCons(t66977_g, t67612_c)
    t67614_c = PCons(t65671_g, t67613_c)
    t67615_c = ((t6377_g))(t65471_g)
    t67616_ar = PCons(t67615_c, t67614_c)
    t67617_ar = t11388_g(t67616_ar)
    t67618_ar = t11320_g(PCons(t67510_g, NIL))
    t67619_ar = (((t8548_g))(t67618_ar))(t67617_ar)
    t67620_tp = (((t8548_g))(t67619_ar))(t67609_ar)
    t67621_tp = t5809_g("!x. real_sgn(x pow 2) = real_sgn(abs x)")
    t67622_ar = (t67621_tp, t67620_tp)
    t9927_g(t67622_ar)
end
# source real.ml:1562:1740695
const t67623_g = let
    t67624_ar = t11320_g(PCons(t67510_g, NIL))
    t67625_tp = (((t8548_g))(t67624_ar))(t65434_g)
    t67626_tp = t5809_g("!x. real_sgn(real_sgn x) = real_sgn x")
    t67627_ar = (t67626_tp, t67625_tp)
    t9927_g(t67627_ar)
end
# source real.ml:1566:1740816
const t67628_g = let
    t67629_ar = t11320_g(PCons(t63054_g, PCons(t66048_g, PCons(t66016_g, NIL))))
    t67630_ar = ((t8574_g))(t14101_g)
    t67631_ar = t11320_g(PCons(t67510_g, NIL))
    t67632_ar = (((t8548_g))(t9225_g))(t67631_ar)
    t67633_ar = (((t8548_g))(t67632_ar))(t67630_ar)
    t67634_tp = (((t8548_g))(t67633_ar))(t67629_ar)
    t67635_tp = t5809_g("!x. real_inv(real_sgn x) = real_sgn x")
    t67636_ar = (t67635_tp, t67634_tp)
    t9927_g(t67636_ar)
end
# source real.ml:1572:1741011
const t67637_g = let
    t67638_ar = t11320_g(PCons(t67510_g, NIL))
    t67639_tp = (((t8548_g))(t67638_ar))(t65434_g)
    t67640_tp = t5809_g("!x y. real_sgn x = real_sgn y <=>\n         x = y \\/ abs(x - y) < max (abs x) (abs y)")
    t67641_ar = (t67640_tp, t67639_tp)
    t9927_g(t67641_ar)
end
# source real.ml:1577:1741178
const t67642_g = let
    t67643_ar = t11320_g(PCons(t67510_g, NIL))
    t67644_tp = (((t8548_g))(t67643_ar))(t65434_g)
    t67645_tp = t5809_g("!x y. real_sgn x = real_sgn y <=>\n         (x = &0 <=> y = &0) /\\\n         (x > &0 <=> y > &0) /\\\n         (x < &0 <=> y < &0)")
    t67646_ar = (t67645_tp, t67644_tp)
    t9927_g(t67646_ar)
end
# source real.ml:1584:1741383
const t67647_g = let
    t67648_ar = t11320_g(PCons(t67510_g, NIL))
    t67649_tp = (((t8548_g))(t67648_ar))(t65434_g)
    t67650_tp = t5809_g("!x y. real_sgn x = real_sgn y <=>\n         (x = &0 ==> y = &0) /\\\n         (x > &0 ==> y > &0) /\\\n         (x < &0 ==> y < &0)")
    t67651_ar = (t67650_tp, t67649_tp)
    t9927_g(t67651_ar)
end
# source real.ml:1595:1741833
const t67652_g = let
    t67653_tp = t17435_g(PCons(t63051_g, NIL))
    t67654_tp = t5809_g("(!x y. P x y <=> P y x) /\\ (!x y. x <= y ==> P x y) ==> !x y. P x y")
    t67655_ar = (t67654_tp, t67653_tp)
    t9927_g(t67655_ar)
end
# source real.ml:1599:1741962
const t67656_g = let
    t67657_tp = t17435_g(PCons(t65489_g, NIL))
    t67658_tp = t5809_g("(!x. P x x) /\\ (!x y. P x y <=> P y x) /\\ (!x y. x < y ==> P x y)\n   ==> !x y. P x y")
    t67659_ar = (t67658_tp, t67657_tp)
    t9927_g(t67659_ar)
end
# source real.ml:1604:1742108
const t67660_g = let
    t67661_tp = ((t40967_g))(PCons(t63051_g, NIL))
    t67662_tp = t5809_g("!P. (!x y z. P x y z ==> P y x z /\\ P x z y) /\\\n       (!x y z:real. x <= y /\\ y <= z ==> P x y z)\n       ==> !x y z. P x y z")
    t67663_ar = (t67662_tp, t67661_tp)
    t9927_g(t67663_ar)
end
# source real.ml:1617:1742776
const t67664_g = let
    t67665_ar = t5809_g("sqrt(x) = @y. real_sgn y = real_sgn x /\\ y pow 2 = abs x")
    ((t41122_g))(t67665_ar)
end
# source real.ml:1620:1742865
const t67666_g = let
    t67667_ar = ((t8710_g))(t9046_g)
    t67668_ar = ((t8574_g))(t67667_ar)
    t67669_ar = t11320_g(PCons(t67510_g, NIL))
    t67670_ar = t5809_g("x pow 2 = y pow 2 <=> (x - y) * (x - --y) = &0")
    t67671_c = ((t65320_g))(t67670_ar)
    t67672_c = PCons(t67671_c, NIL)
    t67673_c = PCons(t64392_g, t67672_c)
    t67674_ar = PCons(t64429_g, t67673_c)
    t67675_ar = t11320_g(t67674_ar)
    t67676_ar = ((t11330_g))(PCons(t63124_g, NIL))
    t67677_ar = t5809_g("z:real")
    t67678_ar = ((t9222_g))(t67677_ar)
    t67679_ar = t11320_g(PCons(t67608_g, PCons(t65875_g, NIL)))
    t67680_ar = (((t301_g))(t8981_g))(t5870_g)
    t67681_ar = t9571_g(t67680_ar)
    t67682_ar = t9360_g(t13627_g)
    t67683_ar = t11320_g(PCons(t67664_g, NIL))
    t67684_ar = ((t8574_g))(t9550_g)
    t67685_ar = (((t8548_g))(t67684_ar))(t67683_ar)
    t67686_ar = (((t8548_g))(t67685_ar))(t67682_ar)
    t67687_ar = (((t8548_g))(t67686_ar))(t67681_ar)
    t67688_ar = (((t8548_g))(t67687_ar))(t67679_ar)
    t67689_ar = (((t8548_g))(t67688_ar))(t67678_ar)
    t67690_ar = (((t8548_g))(t67689_ar))(t67676_ar)
    t67691_ar = (((t8548_g))(t67690_ar))(t67675_ar)
    t67692_ar = (((t8548_g))(t67691_ar))(t67669_ar)
    t67693_ar = (((t8548_g))(t67692_ar))(t67668_ar)
    t67694_tp = (((t8548_g))(t67693_ar))(t65434_g)
    t67695_tp = t5809_g("!x y. &0 <= y /\\ y pow 2 = x ==> sqrt(x) = y")
    t67696_ar = (t67695_tp, t67694_tp)
    t9927_g(t67696_ar)
end
# source real.ml:1631:1743352
const t67697_g = let
    t67698_tp = t17435_g(PCons(t67666_g, NIL))
    t67699_tp = t5809_g("!x. &0 <= x ==> sqrt(x pow 2) = x")
    t67700_ar = (t67699_tp, t67698_tp)
    t9927_g(t67700_ar)
end
# source real.ml:1635:1743443
const t67701_g = let
    t67702_tp = t17435_g(PCons(t67666_g, PCons(t64478_g, PCons(t63765_g, PCons(t64504_g, NIL)))))
    t67703_tp = t5809_g("sqrt(&0) = &0")
    t67704_ar = (t67703_tp, t67702_tp)
    t9927_g(t67704_ar)
end
# source real.ml:1639:1743548
const t67705_g = let
    t67706_tp = t17435_g(PCons(t67666_g, PCons(t64478_g, PCons(t63046_g, PCons(t64504_g, NIL)))))
    t67707_tp = t5809_g("sqrt(&1) = &1")
    t67708_ar = (t67707_tp, t67706_tp)
    t9927_g(t67708_ar)
end
# source real.ml:1643:1743652
const t67709_g = let
    t67710_ar = t11320_g(PCons(t63124_g, PCons(t64460_g, NIL)))
    t67711_c = ((t6377_g))(t65795_g)
    t67712_c = PCons(t67711_c, NIL)
    t67713_c = PCons(t64478_g, t67712_c)
    t67714_ar = PCons(t65671_g, t67713_c)
    t67715_ar = t11320_g(t67714_ar)
    t67716_ar = t9360_g(t67666_g)
    t67717_ar = (((t8548_g))(t9225_g))(t67716_ar)
    t67718_ar = (((t8548_g))(t67717_ar))(t67715_ar)
    t67719_tp = (((t8548_g))(t67718_ar))(t67710_ar)
    t67720_tp = t5809_g("!x. sqrt(x pow 2) = abs(x)")
    t67721_ar = (t67720_tp, t67719_tp)
    t9927_g(t67721_ar)
end
# source real.ml:1649:1743864
const t67722_g = let
    t67723_ar = ((t11397_g))(PCons(t66404_g, PCons(t66320_g, PCons(t64378_g, NIL))))
    t67724_c = ((t6377_g))(t63128_g)
    t67725_ar = PCons(t67724_c, NIL)
    t67726_ar = t11320_g(t67725_ar)
    t67727_ar = t5809_g("(a * inv b) * c = (a * c) * inv b")
    t67728_c = ((t65320_g))(t67727_ar)
    t67729_c = PCons(t67728_c, NIL)
    t67730_ar = PCons(t63128_g, t67729_c)
    t67731_ar = t11388_g(t67730_ar)
    t67732_ar = (((t8548_g))(t67731_ar))(t67726_ar)
    t67733_ar = (((t8548_g))(t67732_ar))(t67723_ar)
    t67734_c = (((t8548_g))(t67733_ar))(t65434_g)
    t67735_c = PCons(t67734_c, NIL)
    t67736_ar = t11320_g(PCons(t65501_g, PCons(t65764_g, PCons(t63048_g, NIL))))
    t67737_ar = ((t11397_g))(PCons(t64351_g, PCons(t64504_g, PCons(t63053_g, PCons(t65671_g, PCons(t64335_g, PCons(t66910_g, PCons(t64378_g, PCons(t65752_g, NIL)))))))))
    t67738_ar = t11320_g(PCons(t65752_g, PCons(t64504_g, PCons(t65764_g, PCons(t63048_g, NIL)))))
    t67739_ar = t9360_g(t66447_g)
    t67740_ar = (((t8548_g))(t67739_ar))(t67738_ar)
    t67741_ar = (((t8548_g))(t67740_ar))(t67737_ar)
    t67742_c = (((t8548_g))(t67741_ar))(t67736_ar)
    t67743_ar = PCons(t67742_c, t67735_c)
    t67744_ar = t5809_g("(y - x pow 2) / (&2 * abs x + &2) * (&2 * abs x + &1)")
    t67745_ar = (((t9405_g))(t64343_g))(t67744_ar)
    t67746_c = ((t6377_g))(t65584_g)
    t67747_c = PCons(t67746_c, NIL)
    t67748_ar = PCons(t66942_g, t67747_c)
    t67749_ar = t11320_g(t67748_ar)
    t67750_ar = t5809_g("(x + e) pow 2 = e * (&2 * x + e) + x pow 2")
    t67751_c = ((t65320_g))(t67750_ar)
    t67752_ar = PCons(t67751_c, NIL)
    t67753_ar = t11320_g(t67752_ar)
    t67754_ar = t5809_g("&0 < y ==> x < abs x + min (&1) y")
    t67755_c = ((t65320_g))(t67754_ar)
    t67756_c = PCons(t67755_c, NIL)
    t67757_c = PCons(t64378_g, t67756_c)
    t67758_ar = PCons(t66910_g, t67757_c)
    t67759_ar = ((t11397_g))(t67758_ar)
    t67760_ar = t5809_g("&0 < &2 * abs x + &1 /\\ &0 < &2 * abs x + &2")
    t67761_ar = ((t65320_g))(t67760_ar)
    t67762_ar = ((t8694_g))(t67761_ar)
    t67763_ar = t5809_g("abs x + min (&1) ((y - x pow 2) / (&2 * abs x + &2))")
    t67764_ar = ((t9224_g))(t67763_ar)
    t67765_ar = ((t8574_g))(t9550_g)
    t67766_ar = (((t8548_g))(t67765_ar))(t67764_ar)
    t67767_ar = (((t8548_g))(t67766_ar))(t67762_ar)
    t67768_ar = (((t8548_g))(t67767_ar))(t67759_ar)
    t67769_ar = (((t8548_g))(t67768_ar))(t67753_ar)
    t67770_ar = (((t8548_g))(t67769_ar))(t67749_ar)
    t67771_ar = (((t8548_g))(t67770_ar))(t67745_ar)
    t67772_ar = (((t8548_g))(t67771_ar))(t9267_g)
    t67773_tp = (((t8549_g))(t67772_ar))(t67743_ar)
    t67774_tp = t5809_g("!x y. x pow 2 < y ==> ?x'. x < x' /\\ x' pow 2 < y")
    t67775_ar = (t67774_tp, t67773_tp)
    l67776_lemma = t9927_g(t67775_ar)
    t67777_ar = ((t8710_g))(t9046_g)
    t67778_ar = ((t8574_g))(t67777_ar)
    t67779_ar = ((t11330_g))(PCons(t66012_g, PCons(t66981_g, NIL)))
    t67780_ar = ((t8710_g))(t9046_g)
    t67781_ar = ((t8574_g))(t67780_ar)
    t67782_c = (((t8548_g))(t67781_ar))(t65434_g)
    t67783_c = PCons(t67782_c, NIL)
    t67784_ar = PCons(t8567_g, t67783_c)
    t67785_ar = (((t8549_g))(t9267_g))(t67784_ar)
    t67786_ar = t9360_g(t66518_g)
    t67787_c = ((t6377_g))(t65953_g)
    t67788_ar = PCons(t67787_c, NIL)
    t67789_ar = t11311_g(t5990_g, t67788_ar)
    t67790_ar = ((t8710_g))(t9046_g)
    t67791_ar = ((t8574_g))(t67790_ar)
    t67792_c = (((t8548_g))(t67791_ar))(t65434_g)
    t67793_ar = PCons(t67792_c, PCons(t8567_g, NIL))
    t67794_ar = (((t8549_g))(t9267_g))(t67793_ar)
    t67795_c = (((t8548_g))(t67794_ar))(t67789_ar)
    t67796_c = PCons(t67795_c, NIL)
    t67797_c = ((t6377_g))(t65953_g)
    t67798_ar = PCons(t67797_c, NIL)
    t67799_c = t11311_g(t5977_g, t67798_ar)
    t67800_ar = PCons(t67799_c, t67796_c)
    t67801_ar = t11320_g(PCons(t66012_g, NIL))
    t67802_ar = t11320_g(PCons(t66174_g, NIL))
    t67803_ar = t5809_g("inv x':real")
    t67804_ar = ((t9224_g))(t67803_ar)
    t67805_ar = t5809_g("x':real")
    t67806_ar = (((t9480_g))(t67805_ar))(t9517_g)
    t67807_ar = t9477_g(t67806_ar)
    t67808_c = ((t6377_g))(t66110_g)
    t67809_ar = PCons(t67808_c, NIL)
    t67810_ar = t11320_g(t67809_ar)
    t67811_ar = ((t11397_g))(PCons(t66174_g, PCons(t66942_g, PCons(t66518_g, NIL))))
    t67812_c = t5809_g("inv y:real")
    t67813_c = PCons(t67812_c, NIL)
    t67814_c = t5809_g("inv(abs x):real")
    t67815_ar = PCons(t67814_c, t67813_c)
    t67816_ar = t6879_g(t67815_ar, l67776_lemma)
    t67817_ar = ((t9046_g))(t67816_ar)
    t67818_ar = ((t8574_g))(t9550_g)
    t67819_ar = (((t8548_g))(t67818_ar))(t67817_ar)
    t67820_ar = (((t8548_g))(t67819_ar))(t67811_ar)
    t67821_ar = (((t8548_g))(t67820_ar))(t67810_ar)
    t67822_ar = (((t8548_g))(t67821_ar))(t67807_ar)
    t67823_ar = (((t8548_g))(t67822_ar))(t67804_ar)
    t67824_ar = (((t8548_g))(t67823_ar))(t67802_ar)
    t67825_ar = (((t8548_g))(t67824_ar))(t67801_ar)
    t67826_ar = (((t8548_g))(t67825_ar))(t9267_g)
    t67827_ar = (((t8549_g))(t67826_ar))(t67800_ar)
    t67828_ar = (((t8548_g))(t67827_ar))(t67786_ar)
    t67829_ar = (((t8548_g))(t67828_ar))(t67785_ar)
    t67830_ar = (((t8548_g))(t67829_ar))(t67779_ar)
    t67831_ar = (((t8548_g))(t67830_ar))(t67778_ar)
    t67832_tp = (((t8548_g))(t67831_ar))(t65434_g)
    t67833_tp = t5809_g("!x y. &0 < x /\\ &0 < y /\\ y < x pow 2\n           ==> ?x'. x' < x /\\ &0 < x' /\\ y < x' pow 2")
    t67834_ar = (t67833_tp, t67832_tp)
    l67835_lemma_ = t9927_g(t67834_ar)
    t67836_ar = ((t11397_g))(PCons(t65671_g, PCons(t66942_g, PCons(t64335_g, NIL))))
    t67837_ar = t9571_g(t9360_g)
    t67838_ar = t5809_g("abs z <= s ==> s < z ==> F")
    t67839_ar = ((t65320_g))(t67838_ar)
    t67840_ar = t9360_g(t67839_ar)
    t67841_ar = (((t9434_g))(t9046_g))(t8694_g)
    t67842_ar = t5809_g("z:real")
    t67843_ar = (((t9480_g))(t67842_ar))(t67841_ar)
    t67844_ar = t9477_g(t67843_ar)
    t67845_ar = ((t11330_g))(NIL)
    t67846_c = t5809_g("y:real")
    t67847_c = PCons(t67846_c, NIL)
    t67848_c = t5809_g("s:real")
    t67849_ar = PCons(t67848_c, t67847_c)
    t67850_ar = t6879_g(t67849_ar, l67776_lemma)
    t67851_ar = ((t9046_g))(t67850_ar)
    t67852_ar = (((t8548_g))(t67851_ar))(t67845_ar)
    t67853_ar = (((t8548_g))(t67852_ar))(t67844_ar)
    t67854_ar = (((t8548_g))(t67853_ar))(t67840_ar)
    t67855_ar = (((t8548_g))(t67854_ar))(t67837_ar)
    t67856_c = (((t8548_g))(t67855_ar))(t67836_ar)
    t67857_c = PCons(t67856_c, NIL)
    t67858_ar = ((t8710_g))(t9046_g)
    t67859_ar = ((t8574_g))(t67858_ar)
    t67860_c = ((t6377_g))(t66950_g)
    t67861_ar = PCons(t67860_c, NIL)
    t67862_ar = ((t11330_g))(t67861_ar)
    t67863_ar = t5809_g("(z:real) pow 2")
    t67864_ar = (((t9405_g))(t64339_g))(t67863_ar)
    t67865_ar = t11320_g(PCons(t65471_g, NIL))
    t67866_c = ((t6377_g))(t13768_g)
    t67867_ar = PCons(t67866_c, NIL)
    t67868_ar = t11311_g(t282_g, t67867_ar)
    t67869_ar = (((t9434_g))(t8694_g))(t9046_g)
    t67870_ar = t9477_g(t67869_ar)
    t67871_ar = t5809_g("x:real")
    t67872_ar = ((t9222_g))(t67871_ar)
    t67873_ar = t9571_g(t9360_g)
    t67874_ar = t11320_g(PCons(t64388_g, NIL))
    t67875_ar = (((t9434_g))(t9046_g))(t9517_g)
    t67876_ar = t5809_g("z:real")
    t67877_ar = (((t9480_g))(t67876_ar))(t67875_ar)
    t67878_ar = t9477_g(t67877_ar)
    t67879_ar = (((t8548_g))(t67878_ar))(t67874_ar)
    t67880_ar = (((t8548_g))(t67879_ar))(t67873_ar)
    t67881_ar = (((t8548_g))(t67880_ar))(t67872_ar)
    t67882_ar = (((t8548_g))(t67881_ar))(t67870_ar)
    t67883_ar = (((t8548_g))(t67882_ar))(t67868_ar)
    t67884_ar = (((t8548_g))(t67883_ar))(t67865_ar)
    t67885_ar = (((t8548_g))(t67884_ar))(t9020_g)
    t67886_ar = (((t8548_g))(t67885_ar))(t67864_ar)
    t67887_ar = (((t8548_g))(t67886_ar))(t67862_ar)
    t67888_ar = (((t8548_g))(t67887_ar))(t67859_ar)
    t67889_c = (((t8548_g))(t67888_ar))(t65434_g)
    t67890_c = PCons(t67889_c, NIL)
    t67891_ar = t5809_g("&0 < y")
    t67892_ar = ((t9082_g))(t67891_ar)
    t67893_ar = t9571_g(t9360_g)
    t67894_ar = ((t11330_g))(PCons(t65471_g, NIL))
    t67895_ar = ((t8871_g))(t50553_g)
    t67896_ar = t11320_g(PCons(t67006_g, NIL))
    t67897_ar = ((t11330_g))(PCons(t64409_g, NIL))
    t67898_ar = t5809_g("s = &0")
    t67899_ar = t13728_g(t67898_ar)
    t67900_ar = t5809_g("y:real < s pow 2")
    t67901_ar = ((t9082_g))(t67900_ar)
    t67902_ar = (((t8548_g))(t67901_ar))(t67899_ar)
    t67903_ar = (((t8548_g))(t67902_ar))(t67897_ar)
    t67904_ar = (((t8548_g))(t67903_ar))(t67896_ar)
    t67905_ar = (((t8548_g))(t67904_ar))(t67895_ar)
    t67906_ar = (((t8548_g))(t67905_ar))(t67894_ar)
    t67907_ar = (((t8548_g))(t67906_ar))(t9550_g)
    t67908_ar = (((t8548_g))(t67907_ar))(t67893_ar)
    t67909_ar = (((t8548_g))(t67908_ar))(t67892_ar)
    t67910_c = (((t8548_g))(t67909_ar))(t65434_g)
    t67911_ar = PCons(t67910_c, t67890_c)
    t67912_ar = ((t11330_g))(PCons(t13766_g, NIL))
    t67913_c = t5809_g("y:real")
    t67914_c = PCons(t67913_c, NIL)
    t67915_c = t5809_g("s:real")
    t67916_ar = PCons(t67915_c, t67914_c)
    t67917_ar = t6879_g(t67916_ar, l67835_lemma_)
    t67918_ar = ((t9046_g))(t67917_ar)
    t67919_ar = (((t8548_g))(t67918_ar))(t67912_ar)
    t67920_ar = (((t8548_g))(t67919_ar))(t9267_g)
    t67921_c = (((t8549_g))(t67920_ar))(t67911_ar)
    t67922_ar = PCons(t67921_c, t67857_c)
    t67923_ar = ((t8574_g))(t9550_g)
    t67924_c = ((t6377_g))(t64388_g)
    t67925_c = PCons(t67924_c, NIL)
    t67926_c = ((t6377_g))(t63049_g)
    t67927_ar = PCons(t67926_c, t67925_c)
    t67928_ar = t11320_g(t67927_ar)
    t67929_ar = t5809_g("s:real")
    t67930_ar = ((t9222_g))(t67929_ar)
    t67931_ar = t9360_g(t11751_g)
    t67932_ar = (((t8548_g))(t67931_ar))(t67930_ar)
    t67933_c = (((t8548_g))(t67932_ar))(t9550_g)
    t67934_c = PCons(t67933_c, NIL)
    t67935_ar = ((t8710_g))(t9046_g)
    t67936_ar = ((t8574_g))(t67935_ar)
    t67937_ar = t5809_g("&0 < y /\\ &0 < y pow 2 ==> y <= (y + &1) pow 2")
    t67938_c = ((t65320_g))(t67937_ar)
    t67939_c = PCons(t67938_c, NIL)
    t67940_c = PCons(t65859_g, t67939_c)
    t67941_c = ((t6377_g))(t66965_g)
    t67942_ar = PCons(t67941_c, t67940_c)
    t67943_ar = ((t11397_g))(t67942_ar)
    t67944_ar = t5809_g("(y + &1) pow 2")
    t67945_ar = (((t9405_g))(t64343_g))(t67944_ar)
    t67946_ar = t11320_g(PCons(t65471_g, NIL))
    t67947_c = ((t6377_g))(t13768_g)
    t67948_ar = PCons(t67947_c, NIL)
    t67949_ar = t11311_g(t282_g, t67948_ar)
    t67950_ar = (((t9434_g))(t8694_g))(t9046_g)
    t67951_ar = t9477_g(t67950_ar)
    t67952_ar = t5809_g("x:real")
    t67953_ar = ((t9222_g))(t67952_ar)
    t67954_ar = t5809_g("y + &1")
    t67955_ar = ((t9224_g))(t67954_ar)
    t67956_ar = ((t8710_g))(t9046_g)
    t67957_ar = ((t8574_g))(t67956_ar)
    t67958_ar = t5809_g("&0")
    t67959_ar = ((t9224_g))(t67958_ar)
    t67960_ar = (((t8548_g))(t67959_ar))(t67957_ar)
    t67961_c = (((t8548_g))(t67960_ar))(t65434_g)
    t67962_ar = PCons(t67961_c, PCons(t8567_g, NIL))
    t67963_ar = (((t8549_g))(t9267_g))(t67962_ar)
    t67964_ar = (((t8548_g))(t67963_ar))(t67955_ar)
    t67965_ar = (((t8548_g))(t67964_ar))(t67953_ar)
    t67966_ar = (((t8548_g))(t67965_ar))(t67951_ar)
    t67967_ar = (((t8548_g))(t67966_ar))(t67949_ar)
    t67968_ar = (((t8548_g))(t67967_ar))(t67946_ar)
    t67969_ar = (((t8548_g))(t67968_ar))(t9020_g)
    t67970_ar = (((t8548_g))(t67969_ar))(t67945_ar)
    t67971_ar = (((t8548_g))(t67970_ar))(t67943_ar)
    t67972_ar = (((t8548_g))(t67971_ar))(t67936_ar)
    t67973_c = (((t8548_g))(t67972_ar))(t65434_g)
    t67974_ar = PCons(t67973_c, t67934_c)
    t67975_ar = t11320_g(NIL)
    t67976_ar = t5809_g("\\x. &0 <= x /\\ x pow 2 <= y")
    t67977_ar = t6857_g(t67976_ar, t63430_g)
    t67978_ar = ((t9046_g))(t67977_ar)
    t67979_ar = t8160_g(t65635_g)
    t67980_ar = (((t301_g))(t8694_g))(t67979_ar)
    t67981_ar = ((t8739_g))(t67980_ar)
    t67982_ar = ((t8574_g))(t9550_g)
    t67983_ar = (((t8548_g))(t67982_ar))(t67981_ar)
    t67984_ar = (((t8548_g))(t67983_ar))(t67978_ar)
    t67985_ar = (((t8548_g))(t67984_ar))(t67975_ar)
    t67986_ar = (((t8548_g))(t67985_ar))(t9693_g)
    t67987_ar = (((t8549_g))(t67986_ar))(t67974_ar)
    t67988_ar = (((t8548_g))(t67987_ar))(t67928_ar)
    t67989_ar = (((t8548_g))(t67988_ar))(t67923_ar)
    t67990_tp = (((t8549_g))(t67989_ar))(t67922_ar)
    t67991_tp = t5809_g("!y. &0 < y ==> ?x. x pow 2 = y")
    t67992_ar = (t67991_tp, t67990_tp)
    l67993_main_lemma = t9927_g(t67992_ar)
    t67994_ar = t11320_g(PCons(t63046_g, PCons(t64474_g, NIL)))
    t67995_ar = t5809_g("&0 < abs x <=> ~(x = &0)")
    t67996_c = ((t65320_g))(t67995_ar)
    t67997_c = PCons(t67996_c, NIL)
    t67998_ar = PCons(t67510_g, t67997_c)
    t67999_ar = ((t11397_g))(t67998_ar)
    t68000_ar = t11320_g(PCons(t67561_g, PCons(t67623_g, NIL)))
    t68001_c = ((t6377_g))(t67600_g)
    t68002_c = PCons(t68001_c, PCons(t67608_g, NIL))
    t68003_ar = PCons(t66167_g, t68002_c)
    t68004_ar = ((t11330_g))(t68003_ar)
    t68005_ar = t5809_g("real_sgn x * y")
    t68006_ar = ((t9224_g))(t68005_ar)
    t68007_ar = t5809_g("y:real")
    t68008_ar = (((t9480_g))(t68007_ar))(t9517_g)
    t68009_ar = t9477_g(t68008_ar)
    t68010_c = ((t6377_g))(t65677_g)
    t68011_ar = PCons(t68010_c, NIL)
    t68012_ar = ((t11330_g))(t68011_ar)
    t68013_ar = t5809_g("abs x")
    t68014_ar = ((t6794_g))(t68013_ar)
    t68015_ar = (((t301_g))(t9046_g))(t68014_ar)
    t68016_ar = t9571_g(t68015_ar)
    t68017_ar = t11320_g(PCons(t63901_g, PCons(t67006_g, PCons(t48349_g, NIL))))
    t68018_ar = ((t11330_g))(PCons(t67512_g, PCons(t67584_g, PCons(t11624_g, NIL))))
    t68019_ar = t5809_g("x = &0")
    t68020_ar = t13728_g(t68019_ar)
    t68021_ar = (((t8548_g))(t68020_ar))(t68018_ar)
    t68022_ar = (((t8548_g))(t68021_ar))(t68017_ar)
    t68023_ar = (((t8548_g))(t68022_ar))(t68016_ar)
    t68024_ar = (((t8548_g))(t68023_ar))(t68012_ar)
    t68025_ar = (((t8548_g))(t68024_ar))(t68009_ar)
    t68026_ar = (((t8548_g))(t68025_ar))(t68006_ar)
    t68027_ar = (((t8548_g))(t68026_ar))(t68004_ar)
    t68028_ar = (((t8548_g))(t68027_ar))(t68000_ar)
    t68029_ar = (((t8548_g))(t68028_ar))(t67999_ar)
    t68030_c = (((t8548_g))(t68029_ar))(t67994_ar)
    t68031_c = PCons(t68030_c, NIL)
    t68032_ar = ((t8710_g))(t9046_g)
    t68033_ar = ((t8574_g))(t68032_ar)
    t68034_ar = t9477_g(t8984_g)
    t68035_c = ((t6377_g))(t65677_g)
    t68036_c = PCons(t68035_c, NIL)
    t68037_ar = PCons(t66942_g, t68036_c)
    t68038_ar = ((t11330_g))(t68037_ar)
    t68039_ar = t5809_g("abs y:real")
    t68040_ar = ((t9224_g))(t68039_ar)
    t68041_ar = t5809_g("y:real")
    t68042_ar = ((t9222_g))(t68041_ar)
    t68043_ar = ((t11330_g))(PCons(t11723_g, NIL))
    t68044_ar = t5809_g("x:real")
    t68045_ar = (((t6794_g))(t68044_ar))(l67993_main_lemma)
    t68046_ar = ((t9046_g))(t68045_ar)
    t68047_ar = ((t8574_g))(t9550_g)
    t68048_ar = (((t8548_g))(t68047_ar))(t68046_ar)
    t68049_ar = (((t8548_g))(t68048_ar))(t68043_ar)
    t68050_ar = (((t8548_g))(t68049_ar))(t68042_ar)
    t68051_ar = (((t8548_g))(t68050_ar))(t9550_g)
    t68052_ar = (((t8548_g))(t68051_ar))(t68040_ar)
    t68053_ar = (((t8548_g))(t68052_ar))(t68038_ar)
    t68054_ar = (((t8548_g))(t68053_ar))(t68034_ar)
    t68055_ar = (((t8548_g))(t68054_ar))(t68033_ar)
    t68056_c = (((t8548_g))(t68055_ar))(t65434_g)
    t68057_ar = PCons(t68056_c, t68031_c)
    t68058_ar = t5809_g("!x. &0 < x ==> ?y. &0 < y /\\ y pow 2 = x")
    t68059_ar = (((t9575_g))(t68058_ar))(t8694_g)
    t68060_ar = ((t8871_g))(t13592_g)
    t68061_ar = t11320_g(PCons(t67664_g, NIL))
    t68062_ar = (((t8548_g))(t9225_g))(t68061_ar)
    t68063_ar = (((t8548_g))(t68062_ar))(t68060_ar)
    t68064_ar = (((t8548_g))(t68063_ar))(t68059_ar)
    t68065_tp = (((t8549_g))(t68064_ar))(t68057_ar)
    t68066_tp = t5809_g("!x. real_sgn(sqrt x) = real_sgn x /\\ sqrt(x) pow 2 = abs x")
    t68067_ar = (t68066_tp, t68065_tp)
    t9927_g(t68067_ar)
end
# source real.ml:1754:1749352
const t68068_g = let
    t68069_ar = t5809_g("--x = x <=> x = &0")
    t68070_c = ((t65320_g))(t68069_ar)
    t68071_ar = PCons(t68070_c, PCons(t67584_g, PCons(t63807_g, PCons(t67701_g, NIL))))
    t68072_ar = t11388_g(t68071_ar)
    t68073_ar = ((t11330_g))(PCons(t67517_g, NIL))
    t68074_ar = t11320_g(PCons(t11521_g, NIL))
    t68075_ar = ((t284_g))(t8567_g)
    t68076_ar = t9477_g(t68075_ar)
    t68077_ar = t5809_g("x pow 2 = y pow 2 <=> (x:real - y) * (x - --y) = &0")
    t68078_c = ((t65320_g))(t68077_ar)
    t68079_c = PCons(t68078_c, NIL)
    t68080_c = PCons(t64392_g, t68079_c)
    t68081_ar = PCons(t64429_g, t68080_c)
    t68082_ar = t11388_g(t68081_ar)
    t68083_ar = t5809_g("x:real")
    t68084_ar = (((t6794_g))(t68083_ar))(t67722_g)
    t68085_ar = ((t6377_g))(t68084_ar)
    t68086_ar = ((t9046_g))(t68085_ar)
    t68087_ar = ((t8574_g))(t9225_g)
    t68088_ar = (((t8548_g))(t68087_ar))(t68086_ar)
    t68089_ar = (((t8548_g))(t68088_ar))(t68082_ar)
    t68090_ar = (((t8548_g))(t68089_ar))(t68076_ar)
    t68091_ar = (((t8548_g))(t68090_ar))(t68074_ar)
    t68092_ar = (((t8548_g))(t68091_ar))(t9550_g)
    t68093_ar = (((t8548_g))(t68092_ar))(t68073_ar)
    t68094_tp = (((t8548_g))(t68093_ar))(t68072_ar)
    t68095_tp = t5809_g("!x y. real_sgn y = real_sgn x /\\ y pow 2 = abs x ==> sqrt x = y")
    t68096_ar = (t68095_tp, t68094_tp)
    t9927_g(t68096_ar)
end
# source real.ml:1764:1749825
const t68097_g = let
    t68098_ar = t11320_g(PCons(t67722_g, NIL))
    t68099_ar = t11320_g(PCons(t67517_g, PCons(t63890_g, PCons(t63905_g, PCons(t48349_g, NIL)))))
    t68100_ar = t9360_g(t68068_g)
    t68101_ar = (((t8548_g))(t9225_g))(t68100_ar)
    t68102_ar = (((t8548_g))(t68101_ar))(t68099_ar)
    t68103_tp = (((t8548_g))(t68102_ar))(t68098_ar)
    t68104_tp = t5809_g("!x. sqrt(--x) = --sqrt(x)")
    t68105_ar = (t68104_tp, t68103_tp)
    t9927_g(t68105_ar)
end
# source real.ml:1770:1750028
const t68106_g = let
    t68107_tp = t11320_g(PCons(t67722_g, NIL))
    t68108_tp = t5809_g("!x. real_sgn(sqrt x) = real_sgn x")
    t68109_ar = (t68108_tp, t68107_tp)
    t9927_g(t68109_ar)
end
# source real.ml:1774:1750127
const t68110_g = let
    t68111_ar = ((t8710_g))(t9046_g)
    t68112_ar = ((t8574_g))(t68111_ar)
    t68113_ar = t11320_g(PCons(t67510_g, NIL))
    t68114_ar = t5809_g("x:real")
    t68115_ar = (((t6794_g))(t68114_ar))(t67722_g)
    t68116_ar = ((t9046_g))(t68115_ar)
    t68117_ar = ((t8574_g))(t9550_g)
    t68118_ar = (((t8548_g))(t68117_ar))(t68116_ar)
    t68119_ar = (((t8548_g))(t68118_ar))(t68113_ar)
    t68120_ar = (((t8548_g))(t68119_ar))(t68112_ar)
    t68121_tp = (((t8548_g))(t68120_ar))(t65434_g)
    t68122_tp = t5809_g("!x. &0 <= x ==> &0 <= sqrt(x) /\\ sqrt(x) pow 2 = x")
    t68123_ar = (t68122_tp, t68121_tp)
    t9927_g(t68123_ar)
end
# source real.ml:1779:1750350
const t68124_g = let
    t68125_tp = t17435_g(PCons(t66977_g, PCons(t68110_g, NIL)))
    t68126_tp = t5809_g("!x. &0 <= x <=> ?y. y pow 2 = x")
    t68127_ar = (t68126_tp, t68125_tp)
    t9927_g(t68127_ar)
end
# source real.ml:1783:1750461
const t68128_g = let
    t68129_tp = t17435_g(PCons(t68110_g, NIL))
    t68130_tp = t5809_g("!x. &0 <= x ==> &0 <= sqrt(x)")
    t68131_ar = (t68130_tp, t68129_tp)
    t9927_g(t68131_ar)
end
# source real.ml:1787:1750548
const t68132_g = let
    t68133_tp = t17435_g(PCons(t68110_g, NIL))
    t68134_tp = t5809_g("!x. &0 <= x ==> sqrt(x) pow 2 = x")
    t68135_ar = (t68134_tp, t68133_tp)
    t9927_g(t68135_ar)
end
# source real.ml:1791:1750638
const t68136_g = let
    t68137_tp = t17435_g(PCons(t64478_g, PCons(t64460_g, PCons(t68132_g, NIL))))
    t68138_tp = t5809_g("!x. sqrt(x) pow 2 = x <=> &0 <= x")
    t68139_ar = (t68138_tp, t68137_tp)
    t9927_g(t68139_ar)
end
# source real.ml:1795:1750755
const t68140_g = let
    t68141_ar = t11320_g(PCons(t67561_g, PCons(t66167_g, PCons(t67722_g, PCons(t65795_g, NIL)))))
    t68142_ar = t9360_g(t68068_g)
    t68143_ar = ((t8574_g))(t9225_g)
    t68144_ar = (((t8548_g))(t68143_ar))(t68142_ar)
    t68145_tp = (((t8548_g))(t68144_ar))(t68141_ar)
    t68146_tp = t5809_g("!x y. sqrt(x * y) = sqrt x * sqrt y")
    t68147_ar = (t68146_tp, t68145_tp)
    t9927_g(t68147_ar)
end
# source real.ml:1800:1750949
const t68148_g = let
    t68149_ar = t11320_g(PCons(t67566_g, PCons(t66174_g, PCons(t66110_g, PCons(t67722_g, NIL)))))
    t68150_ar = t9360_g(t68068_g)
    t68151_ar = (((t8548_g))(t9225_g))(t68150_ar)
    t68152_tp = (((t8548_g))(t68151_ar))(t68149_ar)
    t68153_tp = t5809_g("!x. sqrt (inv x) = inv(sqrt x)")
    t68154_ar = (t68153_tp, t68152_tp)
    t9927_g(t68154_ar)
end
# source real.ml:1805:1751131
const t68155_g = let
    t68156_tp = t11320_g(PCons(t63128_g, PCons(t68140_g, PCons(t68148_g, NIL))))
    t68157_tp = t5809_g("!x y. sqrt (x / y) = sqrt x / sqrt y")
    t68158_ar = (t68157_tp, t68156_tp)
    t9927_g(t68158_ar)
end
# source real.ml:1809:1751242
const t68159_g = let
    t68160_c = ((t6377_g))(t67584_g)
    t68161_c = PCons(t68160_c, PCons(t68106_g, NIL))
    t68162_c = ((t6377_g))(t63122_g)
    t68163_ar = PCons(t68162_c, t68161_c)
    t68164_tp = t11320_g(t68163_ar)
    t68165_tp = t5809_g("!x. &0 < sqrt x <=> &0 < x")
    t68166_ar = (t68165_tp, t68164_tp)
    t9927_g(t68166_ar)
end
# source real.ml:1813:1751361
const t68167_g = let
    t68168_ar = t11320_g(PCons(t68106_g, NIL))
    t68169_c = ((t6377_g))(t67584_g)
    t68170_ar = PCons(t68169_c, NIL)
    t68171_ar = t11326_g(t68170_ar)
    t68172_tp = (((t8548_g))(t68171_ar))(t68168_ar)
    t68173_tp = t5809_g("!x. sqrt x = &0 <=> x = &0")
    t68174_ar = (t68173_tp, t68172_tp)
    t9927_g(t68174_ar)
end
# source real.ml:1817:1751488
const t68175_g = let
    t68176_ar = t11320_g(PCons(t68159_g, PCons(t68167_g, NIL)))
    t68177_ar = t5809_g("&0 <= x <=> &0 < x \\/ x = &0")
    t68178_c = ((t65320_g))(t68177_ar)
    t68179_ar = PCons(t68178_c, NIL)
    t68180_ar = t11320_g(t68179_ar)
    t68181_tp = (((t8548_g))(t68180_ar))(t68176_ar)
    t68182_tp = t5809_g("!x. &0 <= sqrt x <=> &0 <= x")
    t68183_ar = (t68182_tp, t68181_tp)
    t9927_g(t68183_ar)
end
# source real.ml:1822:1751646
const t68184_g = let
    t68185_ar = ((t11330_g))(PCons(t68097_g, NIL))
    t68186_ar = t11320_g(PCons(t63124_g, PCons(t68175_g, NIL)))
    t68187_ar = (((t8548_g))(t9225_g))(t68186_ar)
    t68188_ar = (((t8548_g))(t68187_ar))(t14101_g)
    t68189_tp = (((t8548_g))(t68188_ar))(t68185_ar)
    t68190_tp = t5809_g("!x. abs(sqrt x) = sqrt(abs x)")
    t68191_ar = (t68190_tp, t68189_tp)
    t9927_g(t68191_ar)
end
# source real.ml:1827:1751812
const t68192_g = let
    t68193_ar = ((t8710_g))(t9046_g)
    t68194_ar = ((t8574_g))(t68193_ar)
    t68195_ar = t11320_g(PCons(t68097_g, NIL))
    t68196_c = t5809_g("--x:real")
    t68197_c = PCons(t68196_c, NIL)
    t68198_c = t5809_g("--y:real")
    t68199_ar = PCons(t68198_c, t68197_c)
    t68200_ar = ((t6823_g))(t68199_ar)
    t68201_ar = (((t301_g))(t9046_g))(t68200_ar)
    t68202_ar = t9571_g(t68201_ar)
    t68203_ar = (((t8548_g))(t68202_ar))(t68195_ar)
    t68204_ar = (((t8548_g))(t68203_ar))(t68194_ar)
    t68205_c = (((t8548_g))(t68204_ar))(t65434_g)
    t68206_c = PCons(t68205_c, NIL)
    t68207_c = ((t6377_g))(t65471_g)
    t68208_ar = PCons(t68207_c, PCons(t68175_g, NIL))
    t68209_ar = ((t11330_g))(t68208_ar)
    t68210_ar = t5809_g("&0")
    t68211_ar = ((t9224_g))(t68210_ar)
    t68212_ar = t9360_g(t64339_g)
    t68213_ar = (((t8548_g))(t68212_ar))(t68211_ar)
    t68214_c = (((t8548_g))(t68213_ar))(t68209_ar)
    t68215_ar = PCons(t68214_c, t68206_c)
    t68216_ar = t5809_g("&0 <= y")
    t68217_ar = t13728_g(t68216_ar)
    t68218_ar = ((t11397_g))(NIL)
    t68219_ar = t5809_g("&0 <= x")
    t68220_ar = t13728_g(t68219_ar)
    t68221_ar = ((t8574_g))(t9550_g)
    t68222_ar = (((t8548_g))(t68221_ar))(t68220_ar)
    t68223_ar = (((t8548_g))(t68222_ar))(t68218_ar)
    t68224_ar = (((t8548_g))(t68223_ar))(t68217_ar)
    t68225_c = (((t8549_g))(t68224_ar))(t68215_ar)
    t68226_c = PCons(t68225_c, NIL)
    t68227_ar = ((t8710_g))(t9046_g)
    t68228_ar = ((t8574_g))(t68227_ar)
    t68229_ar = ((t11330_g))(PCons(t67722_g, PCons(t68175_g, NIL)))
    t68230_ar = t5809_g("2")
    t68231_ar = ((t9224_g))(t68230_ar)
    t68232_ar = t9360_g(t67058_g)
    t68233_ar = ((t8574_g))(t9550_g)
    t68234_ar = (((t8548_g))(t68233_ar))(t68232_ar)
    t68235_ar = (((t8548_g))(t68234_ar))(t68231_ar)
    t68236_ar = (((t8548_g))(t68235_ar))(t68229_ar)
    t68237_ar = (((t8548_g))(t68236_ar))(t68228_ar)
    t68238_c = (((t8548_g))(t68237_ar))(t65434_g)
    t68239_ar = PCons(t68238_c, t68226_c)
    t68240_ar = t5809_g("!x y. &0 <= x /\\ x < y ==> sqrt x < sqrt y")
    t68241_ar = (((t9575_g))(t68240_ar))(t8694_g)
    t68242_tp = (((t8549_g))(t68241_ar))(t68239_ar)
    t68243_tp = t5809_g("!x y. x < y ==> sqrt(x) < sqrt(y)")
    t68244_ar = (t68243_tp, t68242_tp)
    t9927_g(t68244_ar)
end
# source real.ml:1840:1752507
const t68245_g = let
    t68246_tp = t17435_g(PCons(t64372_g, PCons(t68192_g, NIL)))
    t68247_tp = t5809_g("!x y. x <= y ==> sqrt(x) <= sqrt(y)")
    t68248_ar = (t68247_tp, t68246_tp)
    t9927_g(t68248_ar)
end
# source real.ml:1844:1752615
const t68249_g = let
    t68250_tp = t17435_g(PCons(t64388_g, PCons(t68192_g, PCons(t68245_g, NIL))))
    t68251_tp = t5809_g("!x y. sqrt(x) < sqrt(y) <=> x < y")
    t68252_ar = (t68251_tp, t68250_tp)
    t9927_g(t68252_ar)
end
# source real.ml:1848:1752739
const t68253_g = let
    t68254_tp = t17435_g(PCons(t64388_g, PCons(t68192_g, PCons(t68245_g, NIL))))
    t68255_tp = t5809_g("!x y. sqrt(x) <= sqrt(y) <=> x <= y")
    t68256_ar = (t68255_tp, t68254_tp)
    t9927_g(t68256_ar)
end
# source real.ml:1852:1752865
const t68257_g = let
    t68258_c = ((t6377_g))(t63049_g)
    t68259_ar = PCons(t68258_c, PCons(t68253_g, NIL))
    t68260_tp = t11388_g(t68259_ar)
    t68261_tp = t5809_g("!x y. sqrt(x) = sqrt(y) <=> x = y")
    t68262_ar = (t68261_tp, t68260_tp)
    t9927_g(t68262_ar)
end
# source real.ml:1856:1752979
const t68263_g = let
    t68264_tp = t17435_g(PCons(t68257_g, PCons(t67705_g, NIL)))
    t68265_tp = t5809_g("!x. sqrt x = &1 <=> x = &1")
    t68266_ar = (t68265_tp, t68264_tp)
    t9927_g(t68266_ar)
end
# source real.ml:1860:1753067
const t68267_g = let
    t68268_tp = t17435_g(PCons(t64409_g, PCons(t68128_g, PCons(t68167_g, NIL))))
    t68269_tp = t5809_g("!x. &0 < x ==> &0 < sqrt(x)")
    t68270_ar = (t68269_tp, t68268_tp)
    t9927_g(t68270_ar)
end
# source real.ml:1864:1753176
const t68271_g = let
    t68272_tp = t17435_g(PCons(t68245_g, PCons(t65843_g, PCons(t67697_g, NIL))))
    t68273_tp = t5809_g("!x y. &0 <= y /\\ x <= y pow 2 ==> sqrt(x) <= y")
    t68274_ar = (t68273_tp, t68272_tp)
    t9927_g(t68274_ar)
end
# source real.ml:1868:1753309
const t68275_g = let
    t68276_tp = ((t40967_g))(PCons(t63051_g, PCons(t68245_g, PCons(t68128_g, PCons(t64478_g, PCons(t64460_g, PCons(t63050_g, PCons(t67697_g, NIL))))))))
    t68277_tp = t5809_g("!x y. x pow 2 <= y ==> x <= sqrt(y)")
    t68278_ar = (t68277_tp, t68276_tp)
    t9927_g(t68278_ar)
end
# source real.ml:1873:1753499
const t68279_g = let
    t68280_tp = t17435_g(PCons(t68192_g, PCons(t65843_g, PCons(t67697_g, NIL))))
    t68281_tp = t5809_g("!x y. &0 <= y /\\ x < y pow 2 ==> sqrt x < y")
    t68282_ar = (t68281_tp, t68280_tp)
    t9927_g(t68282_ar)
end
# source real.ml:1877:1753629
const t68283_g = let
    t68284_ar = ((t11330_g))(PCons(t64478_g, PCons(t64460_g, NIL)))
    t68285_ar = t9360_g(t68192_g)
    t68286_c = ((t6377_g))(t67709_g)
    t68287_ar = PCons(t68286_c, NIL)
    t68288_ar = t11320_g(t68287_ar)
    t68289_ar = t5809_g("abs x < a ==> x < a")
    t68290_ar = ((t65320_g))(t68289_ar)
    t68291_ar = t9360_g(t68290_ar)
    t68292_ar = ((t8574_g))(t9550_g)
    t68293_ar = (((t8548_g))(t68292_ar))(t68291_ar)
    t68294_ar = (((t8548_g))(t68293_ar))(t68288_ar)
    t68295_ar = (((t8548_g))(t68294_ar))(t68285_ar)
    t68296_tp = (((t8548_g))(t68295_ar))(t68284_ar)
    t68297_tp = t5809_g("!x y. x pow 2 < y ==> x < sqrt(y)")
    t68298_ar = (t68297_tp, t68296_tp)
    t9927_g(t68298_ar)
end
# source real.ml:1883:1753891
const t68299_g = let
    t68300_ar = t17435_g(PCons(t67666_g, PCons(t66882_g, PCons(t43833_g, PCons(t65843_g, PCons(t64504_g, NIL))))))
    t68301_ar = t11388_g(PCons(t44918_g, PCons(t11723_g, PCons(t45726_g, PCons(t48297_g, NIL)))))
    t68302_tp = (((t8548_g))(t68301_ar))(t68300_ar)
    t68303_tp = t5809_g("!n. EVEN n ==> (sqrt(&2 pow n) = &2 pow (n DIV 2))")
    t68304_ar = (t68303_tp, t68302_tp)
    t9927_g(t68304_ar)
end
# source real.ml:1888:1754120
const t68305_g = let
    t68306_ar = ((t11397_g))(PCons(t68132_g, PCons(t64335_g, NIL)))
    t68307_c = ((t6377_g))(t64478_g)
    t68308_c = PCons(t68307_c, NIL)
    t68309_c = PCons(t68267_g, t68308_c)
    t68310_ar = PCons(t66418_g, t68309_c)
    t68311_ar = ((t11397_g))(t68310_ar)
    t68312_c = ((t17434_g))(PCons(t67701_g, PCons(t63128_g, PCons(t63765_g, NIL))))
    t68313_c = PCons(t68312_c, NIL)
    t68314_ar = PCons(t8567_g, t68313_c)
    t68315_ar = ((t8574_g))(t9550_g)
    t68316_ar = t11320_g(PCons(t64372_g, NIL))
    t68317_ar = (((t8548_g))(t68316_ar))(t68315_ar)
    t68318_ar = (((t8549_g))(t68317_ar))(t68314_ar)
    t68319_ar = (((t8548_g))(t68318_ar))(t68311_ar)
    t68320_tp = (((t8548_g))(t68319_ar))(t68306_ar)
    t68321_tp = t5809_g("!x. &0 <= x ==> x / sqrt(x) = sqrt(x)")
    t68322_ar = (t68321_tp, t68320_tp)
    t9927_g(t68322_ar)
end
# source real.ml:1895:1754424
const t68323_g = let
    t68324_tp = t17435_g(PCons(t66720_g, PCons(t68132_g, NIL)))
    t68325_tp = t5809_g("!x y. &0 <= x /\\ &0 <= y /\\ x <= sqrt y ==> x pow 2 <= y")
    t68326_ar = (t68325_tp, t68324_tp)
    t9927_g(t68326_ar)
end
# source real.ml:1899:1754554
const t68327_g = let
    t68328_tp = t17435_g(PCons(t66720_g, PCons(t68128_g, PCons(t63050_g, PCons(t68132_g, NIL)))))
    t68329_tp = t5809_g("!x y. &0 <= x /\\ sqrt x <= y ==> x <= y pow 2")
    t68330_ar = (t68329_tp, t68328_tp)
    t9927_g(t68330_ar)
end
# source real.ml:1903:1754701
const t68331_g = let
    t68332_tp = t11320_g(PCons(t67722_g, NIL))
    t68333_tp = t5809_g("!x. sqrt x pow 2 = abs x")
    t68334_ar = (t68333_tp, t68332_tp)
    t9927_g(t68334_ar)
end
# source real.ml:1907:1754793
const t68335_g = let
    t68336_ar = ((t11397_g))(PCons(t68132_g, PCons(t63048_g, NIL)))
    t68337_ar = t5809_g("(x - y:real) * (x + y) = x pow 2 - y pow 2")
    t68338_c = ((t65320_g))(t68337_ar)
    t68339_c = PCons(t68338_c, NIL)
    t68340_c = ((t6377_g))(t65795_g)
    t68341_ar = PCons(t68340_c, t68339_c)
    t68342_ar = t11320_g(t68341_ar)
    t68343_c = (((t8548_g))(t68342_ar))(t68336_ar)
    t68344_c = PCons(t68343_c, NIL)
    t68345_ar = ((t11397_g))(PCons(t68128_g, NIL))
    t68346_ar = t5809_g("&0 <= x /\\ &0 <= y ==> abs(x - y) <= abs(x + y)")
    t68347_ar = ((t65320_g))(t68346_ar)
    t68348_ar = t9360_g(t68347_ar)
    t68349_ar = t11320_g(PCons(t65671_g, NIL))
    t68350_ar = t9360_g(t65881_g)
    t68351_ar = (((t8548_g))(t68350_ar))(t68349_ar)
    t68352_ar = (((t8548_g))(t68351_ar))(t68348_ar)
    t68353_c = (((t8548_g))(t68352_ar))(t68345_ar)
    t68354_ar = PCons(t68353_c, t68344_c)
    t68355_ar = t5809_g("abs(sqrt x - sqrt y) * abs(sqrt x + sqrt y)")
    t68356_ar = (((t9405_g))(t63050_g))(t68355_ar)
    t68357_ar = t11320_g(PCons(t64478_g, NIL))
    t68358_ar = t9360_g(t68275_g)
    t68359_ar = ((t8574_g))(t9550_g)
    t68360_ar = (((t8548_g))(t68359_ar))(t68358_ar)
    t68361_ar = (((t8548_g))(t68360_ar))(t68357_ar)
    t68362_ar = (((t8548_g))(t68361_ar))(t68356_ar)
    t68363_ar = (((t8548_g))(t68362_ar))(t9267_g)
    t68364_tp = (((t8549_g))(t68363_ar))(t68354_ar)
    t68365_tp = t5809_g("!x y. &0 <= x /\\ &0 <= y ==> abs(sqrt x - sqrt y) <= sqrt(abs(x - y))")
    t68366_ar = (t68365_tp, t68364_tp)
    t9927_g(t68366_ar)
end
# source real.ml:1921:1755418
const t68367_g = let
    t68368_ar = ((t8710_g))(t9046_g)
    t68369_ar = ((t8574_g))(t68368_ar)
    t68370_ar = t11320_g(PCons(t68097_g, PCons(t63905_g, NIL)))
    t68371_ar = t11320_g(PCons(t68331_g, NIL))
    t68372_ar = t5809_g("(x - y:real) pow 2 = (x pow 2 + y pow 2) - &2 * x * y")
    t68373_c = ((t65320_g))(t68372_ar)
    t68374_ar = PCons(t68373_c, NIL)
    t68375_ar = t11320_g(t68374_ar)
    t68376_ar = t5809_g("sqrt(--x) - sqrt y")
    t68377_ar = (((t6794_g))(t68376_ar))(t66977_g)
    t68378_ar = ((t9046_g))(t68377_ar)
    t68379_ar = t9360_g(t68275_g)
    t68380_ar = t5809_g("~(&0 <= x) /\\ &0 <= y ==> abs(x - y) = y - x")
    t68381_c = ((t65320_g))(t68380_ar)
    t68382_c = PCons(t68381_c, NIL)
    t68383_ar = PCons(t68175_g, t68382_c)
    t68384_ar = ((t11397_g))(t68383_ar)
    t68385_ar = ((t8710_g))(t9046_g)
    t68386_ar = ((t8574_g))(t68385_ar)
    t68387_ar = t9360_g(t68335_g)
    t68388_ar = t5809_g("abs x <= &2 * abs x")
    t68389_c = ((t65320_g))(t68388_ar)
    t68390_c = PCons(t68389_c, NIL)
    t68391_ar = PCons(t68253_g, t68390_c)
    t68392_ar = t11320_g(t68391_ar)
    t68393_ar = t5809_g("sqrt(abs(--x - --y))")
    t68394_ar = (((t9405_g))(t63050_g))(t68393_ar)
    t68395_c = ((t6377_g))(t68097_g)
    t68396_ar = PCons(t68395_c, NIL)
    t68397_ar = t11320_g(t68396_ar)
    t68398_ar = t5809_g("abs(x - y) = abs(--x - --y)")
    t68399_c = ((t65320_g))(t68398_ar)
    t68400_ar = PCons(t68399_c, NIL)
    t68401_ar = t11326_g(t68400_ar)
    t68402_ar = (((t8548_g))(t68401_ar))(t68397_ar)
    t68403_ar = (((t8548_g))(t68402_ar))(t68394_ar)
    t68404_ar = (((t8548_g))(t68403_ar))(t68392_ar)
    t68405_ar = (((t8548_g))(t68404_ar))(t68387_ar)
    t68406_ar = (((t8548_g))(t68405_ar))(t68386_ar)
    t68407_c = (((t8548_g))(t68406_ar))(t65434_g)
    t68408_c = PCons(t68407_c, NIL)
    t68409_ar = PCons(t8567_g, t68408_c)
    t68410_ar = t5809_g("&0 <= y")
    t68411_ar = t13728_g(t68410_ar)
    t68412_ar = ((t8710_g))(t9046_g)
    t68413_ar = ((t8574_g))(t68412_ar)
    t68414_ar = t9360_g(t68335_g)
    t68415_ar = t5809_g("abs x <= &2 * abs x")
    t68416_c = ((t65320_g))(t68415_ar)
    t68417_c = PCons(t68416_c, NIL)
    t68418_ar = PCons(t68253_g, t68417_c)
    t68419_ar = t11320_g(t68418_ar)
    t68420_ar = t5809_g("sqrt(abs(x - y))")
    t68421_ar = (((t9405_g))(t63050_g))(t68420_ar)
    t68422_ar = (((t8548_g))(t68421_ar))(t68419_ar)
    t68423_ar = (((t8548_g))(t68422_ar))(t68414_ar)
    t68424_ar = (((t8548_g))(t68423_ar))(t68413_ar)
    t68425_c = (((t8548_g))(t68424_ar))(t65434_g)
    t68426_ar = PCons(t68425_c, PCons(t8567_g, NIL))
    t68427_ar = t5809_g("&0 <= x")
    t68428_ar = t13728_g(t68427_ar)
    t68429_c = t5809_g("y:real")
    t68430_c = PCons(t68429_c, NIL)
    t68431_c = t5809_g("x:real")
    t68432_ar = PCons(t68431_c, t68430_c)
    t68433_ar = t8592_g(t9222_g, t68432_ar)
    t68434_c = t11320_g(PCons(t65674_g, NIL))
    t68435_ar = PCons(t68434_c, PCons(t8567_g, NIL))
    t68436_ar = t9360_g(t67652_g)
    t68437_ar = (((t8548_g))(t68436_ar))(t9267_g)
    t68438_ar = (((t8549_g))(t68437_ar))(t68435_ar)
    t68439_ar = (((t8548_g))(t68438_ar))(t68433_ar)
    t68440_ar = (((t8548_g))(t68439_ar))(t9020_g)
    t68441_ar = (((t8548_g))(t68440_ar))(t68428_ar)
    t68442_ar = (((t8549_g))(t68441_ar))(t68426_ar)
    t68443_ar = (((t8548_g))(t68442_ar))(t68411_ar)
    t68444_ar = (((t8549_g))(t68443_ar))(t68409_ar)
    t68445_ar = (((t8548_g))(t68444_ar))(t68384_ar)
    t68446_ar = (((t8548_g))(t68445_ar))(t68379_ar)
    t68447_ar = (((t8548_g))(t68446_ar))(t68378_ar)
    t68448_ar = (((t8548_g))(t68447_ar))(t68375_ar)
    t68449_ar = (((t8548_g))(t68448_ar))(t68371_ar)
    t68450_ar = (((t8548_g))(t68449_ar))(t68370_ar)
    t68451_ar = (((t8548_g))(t68450_ar))(t68369_ar)
    t68452_tp = (((t8548_g))(t68451_ar))(t65434_g)
    t68453_tp = t5809_g("!x y. abs(sqrt x - sqrt y) <= sqrt(&2 * abs(x - y))")
    t68454_ar = (t68453_tp, t68452_tp)
    t9927_g(t68454_ar)
end
# source real.ml:1949:1756720
