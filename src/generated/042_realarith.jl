# Generated from HOL Light source `realarith.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# Type and constructor declarations from realarith.ml
mutable struct _C243
    f1;
end
ml_tag(::_C243) = 1000000
ml_fields(x::_C243) = (x.f1)
mutable struct _C244
    f1;
end
ml_tag(::_C244) = 1000001
ml_fields(x::_C244) = (x.f1)
mutable struct _C245
    f1;
end
ml_tag(::_C245) = 1000002
ml_fields(x::_C245) = (x.f1)
mutable struct _C246
    f1;
end
ml_tag(::_C246) = 1000003
ml_fields(x::_C246) = (x.f1)
mutable struct _C247
    f1;
end
ml_tag(::_C247) = 1000004
ml_fields(x::_C247) = (x.f1)
mutable struct _C248
    f1;
end
ml_tag(::_C248) = 1000005
ml_fields(x::_C248) = (x.f1)
mutable struct _C249
    f1;
end
ml_tag(::_C249) = 1000006
ml_fields(x::_C249) = (x.f1)
mutable struct _C250
    f1;
    f2;
end
ml_tag(::_C250) = 1000007
ml_fields(x::_C250) = (x.f1, x.f2)
mutable struct _C251
    f1;
    f2;
end
ml_tag(::_C251) = 1000008
ml_fields(x::_C251) = (x.f1, x.f2)
mutable struct _C252
    f1;
    f2;
end
ml_tag(::_C252) = 1000009
ml_fields(x::_C252) = (x.f1, x.f2)
# source realarith.ml:16:1658224
const t64323_g = let
    t64324_ar = ((t8871_g))(t14044_g)
    t64325_ar = t11320_g(PCons(t63118_g, NIL))
    t64326_tp = (((t8548_g))(t64325_ar))(t64324_ar)
    t64327_tp = t5809_g("!x y. x < y \\/ y <= x")
    t64328_ar = (t64327_tp, t64326_tp)
    t9927_g(t64328_ar)
end
# source realarith.ml:20:1658324
const t64329_g = let
    t64330_ar = ((t8871_g))(t14044_g)
    t64331_ar = t11320_g(PCons(t63118_g, NIL))
    t64332_tp = (((t8548_g))(t64331_ar))(t64330_ar)
    t64333_tp = t5809_g("!x y. x <= y \\/ y < x")
    t64334_ar = (t64333_tp, t64332_tp)
    t9927_g(t64334_ar)
end
# source realarith.ml:24:1658424
const t64335_g = let
    t64336_tp = t17435_g(PCons(t63118_g, PCons(t63051_g, NIL)))
    t64337_tp = t5809_g("!x y. x < y ==> x <= y")
    t64338_ar = (t64337_tp, t64336_tp)
    t9927_g(t64338_ar)
end
# source realarith.ml:28:1658519
const t64339_g = let
    t64340_tp = t17435_g(PCons(t63118_g, PCons(t63050_g, NIL)))
    t64341_tp = t5809_g("!x y z. x < y /\\ y <= z ==> x < z")
    t64342_ar = (t64341_tp, t64340_tp)
    t9927_g(t64342_ar)
end
# source realarith.ml:32:1658625
const t64343_g = let
    t64344_tp = t17435_g(PCons(t63118_g, PCons(t63050_g, NIL)))
    t64345_tp = t5809_g("!x y z. x <= y /\\ y < z ==> x < z")
    t64346_ar = (t64345_tp, t64344_tp)
    t9927_g(t64346_ar)
end
# source realarith.ml:36:1658731
const t64347_g = let
    t64348_tp = t17435_g(PCons(t64339_g, PCons(t64335_g, NIL)))
    t64349_tp = t5809_g("!x y z. x < y /\\ y < z ==> x < z")
    t64350_ar = (t64349_tp, t64348_tp)
    t9927_g(t64350_ar)
end
# source realarith.ml:40:1658843
const t64351_g = let
    t64352_tp = t17435_g(PCons(t63052_g, PCons(t63803_g, PCons(t63050_g, NIL))))
    t64353_tp = t5809_g("!x y. &0 <= x /\\ &0 <= y ==> &0 <= x + y")
    t64354_ar = (t64353_tp, t64352_tp)
    t9927_g(t64354_ar)
end
# source realarith.ml:44:1658976
const t64355_g = let
    t64356_tp = t17435_g(PCons(t63118_g, NIL))
    t64357_tp = t5809_g("!x y. ~(x < y /\\ y <= x)")
    t64358_ar = (t64357_tp, t64356_tp)
    t9927_g(t64358_ar)
end
# source realarith.ml:48:1659060
const t64359_g = let
    t64360_c = ((t6377_g))(t63811_g)
    t64361_c = PCons(t64360_c, PCons(t63842_g, NIL))
    t64362_ar = PCons(t63116_g, t64361_c)
    t64363_tp = t11320_g(t64362_ar)
    t64364_tp = t5809_g("!x y. &0 <= (x - y) <=> y <= x")
    t64365_ar = (t64364_tp, t64363_tp)
    t9927_g(t64365_ar)
end
# source realarith.ml:52:1659181
const t64366_g = let
    t64367_ar = t11320_g(PCons(t63734_g, NIL))
    t64368_ar = t11320_g(PCons(t63116_g, PCons(t63781_g, PCons(t63769_g, NIL))))
    t64369_tp = (((t8548_g))(t64368_ar))(t64367_ar)
    t64370_tp = t5809_g("!x y. --(x - y) = y - x")
    t64371_ar = (t64370_tp, t64369_tp)
    t9927_g(t64371_ar)
end
# source realarith.ml:57:1659323
const t64372_g = let
    t64373_ar = t17435_g(PCons(t63049_g, PCons(t63051_g, NIL)))
    t64374_ar = t11320_g(PCons(t63118_g, NIL))
    t64375_tp = (((t8548_g))(t64374_ar))(t64373_ar)
    t64376_tp = t5809_g("!x y. x <= y <=> x < y \\/ (x = y)")
    t64377_ar = (t64376_tp, t64375_tp)
    t9927_g(t64377_ar)
end
# source realarith.ml:61:1659459
const t64378_g = let
    t64379_ar = t11320_g(PCons(t63811_g, PCons(t63803_g, PCons(t64359_g, NIL))))
    t64380_c = ((t6377_g))(t64366_g)
    t64381_ar = PCons(t64380_c, NIL)
    t64382_ar = t11326_g(t64381_ar)
    t64383_ar = t11320_g(PCons(t63118_g, NIL))
    t64384_ar = (((t8548_g))(t64383_ar))(t64382_ar)
    t64385_tp = (((t8548_g))(t64384_ar))(t64379_ar)
    t64386_tp = t5809_g("!x y. &0 < (x - y) <=> y < x")
    t64387_ar = (t64386_tp, t64385_tp)
    t9927_g(t64387_ar)
end
# source realarith.ml:66:1659645
const t64388_g = let
    t64389_tp = t11320_g(PCons(t63118_g, NIL))
    t64390_tp = t5809_g("!x y. ~(x < y) <=> y <= x")
    t64391_ar = (t64390_tp, t64389_tp)
    t9927_g(t64391_ar)
end
# source realarith.ml:70:1659727
const t64392_g = let
    t64393_ar = t11320_g(PCons(t64388_g, NIL))
    t64394_ar = t11320_g(PCons(t64359_g, PCons(t64378_g, NIL)))
    t64395_c = ((t6377_g))(t64388_g)
    t64396_ar = PCons(t64395_c, NIL)
    t64397_ar = (((t301_g))(t5990_g))(t5990_g)
    t64398_ar = t11311_g(t64397_ar, t64396_ar)
    t64399_c = ((t6377_g))(t63049_g)
    t64400_ar = PCons(t64399_c, NIL)
    t64401_ar = t11320_g(t64400_ar)
    t64402_ar = ((t8574_g))(t9225_g)
    t64403_ar = (((t8548_g))(t64402_ar))(t64401_ar)
    t64404_ar = (((t8548_g))(t64403_ar))(t64398_ar)
    t64405_ar = (((t8548_g))(t64404_ar))(t64394_ar)
    t64406_tp = (((t8548_g))(t64405_ar))(t64393_ar)
    t64407_tp = t5809_g("!x y. (x - y = &0) <=> (x = y)")
    t64408_ar = (t64407_tp, t64406_tp)
    t9927_g(t64408_ar)
end
# source realarith.ml:76:1659987
const t64409_g = let
    t64410_tp = t17435_g(PCons(t63118_g, PCons(t63051_g, PCons(t63049_g, NIL))))
    t64411_tp = t5809_g("!x y. x < y <=> x <= y /\\ ~(x = y)")
    t64412_ar = (t64411_tp, t64410_tp)
    t9927_g(t64412_ar)
end
# source realarith.ml:80:1660107
const t64413_g = let
    t64414_tp = t11320_g(PCons(t63118_g, PCons(t63048_g, NIL)))
    t64415_tp = t5809_g("!x. ~(x < x)")
    t64416_ar = (t64415_tp, t64414_tp)
    t9927_g(t64416_ar)
end
# source realarith.ml:84:1660191
const t64417_g = let
    t64418_tp = t17435_g(PCons(t63052_g, PCons(t63803_g, PCons(t64339_g, NIL))))
    t64419_tp = t5809_g("!x y. &0 < x /\\ &0 <= y ==> &0 < x + y")
    t64420_ar = (t64419_tp, t64418_tp)
    t9927_g(t64420_ar)
end
# source realarith.ml:88:1660324
const t64421_g = let
    t64422_tp = t17435_g(PCons(t64417_g, PCons(t63040_g, NIL)))
    t64423_tp = t5809_g("!x y. &0 <= x /\\ &0 < y ==> &0 < x + y")
    t64424_ar = (t64423_tp, t64422_tp)
    t9927_g(t64424_ar)
end
# source realarith.ml:92:1660437
const t64425_g = let
    t64426_tp = t17435_g(PCons(t64335_g, PCons(t64417_g, NIL)))
    t64427_tp = t5809_g("!x y. &0 < x /\\ &0 < y ==> &0 < x + y")
    t64428_ar = (t64427_tp, t64426_tp)
    t9927_g(t64428_ar)
end
# source realarith.ml:96:1660550
const t64429_g = let
    t64430_ar = t11320_g(PCons(t63046_g, PCons(t63761_g, NIL)))
    t64434_ar = ((t8739_g))((t64431_a) -> begin
    @nospecialize t64431_a
        t64432_c = (((t8160_g))(t63055_g))(t64431_a)
        t64433_ar = PCons(t64432_c, NIL)
    return t11320_g(t64433_ar)
end)
    t64435_ar = t11320_g(PCons(t63045_g, NIL))
    t64436_ar = t5809_g("(*) (inv x)")
    t64437_ar = t5853_g(t64436_ar)
    t64438_ar = (((t301_g))(t9046_g))(t64437_ar)
    t64439_ar = ((t8739_g))(t64438_ar)
    t64440_ar = ((t11330_g))(NIL)
    t64441_ar = t5809_g("x = &0")
    t64442_ar = t13728_g(t64441_ar)
    t64443_ar = ((t11330_g))(PCons(t63765_g, PCons(t63761_g, NIL)))
    t64444_ar = ((t8574_g))(t9225_g)
    t64445_ar = (((t8548_g))(t64444_ar))(t9062_g)
    t64446_ar = (((t8548_g))(t64445_ar))(t9550_g)
    t64447_ar = (((t8548_g))(t64446_ar))(t64443_ar)
    t64448_ar = (((t8548_g))(t64447_ar))(t64442_ar)
    t64449_ar = (((t8548_g))(t64448_ar))(t64440_ar)
    t64450_ar = (((t8548_g))(t64449_ar))(t64439_ar)
    t64451_ar = (((t8548_g))(t64450_ar))(t64435_ar)
    t64452_ar = (((t8548_g))(t64451_ar))(t64434_ar)
    t64453_tp = (((t8548_g))(t64452_ar))(t64430_ar)
    t64454_tp = t5809_g("!x y. (x * y = &0) <=> (x = &0) \\/ (y = &0)")
    t64455_ar = (t64454_tp, t64453_tp)
    t9927_g(t64455_ar)
end
# source realarith.ml:106:1660983
const t64456_g = let
    t64457_tp = t11320_g(PCons(t63856_g, PCons(t63042_g, PCons(t63051_g, NIL))))
    t64458_tp = t5809_g("!x. &0 <= x \\/ &0 <= --x")
    t64459_ar = (t64458_tp, t64457_tp)
    t9927_g(t64459_ar)
end
# source realarith.ml:110:1661103
const t64460_g = let
    t64461_ar = t11320_g(PCons(t63777_g, PCons(t63773_g, PCons(t63769_g, NIL))))
    t64465_ar = ((t8710_g))((t64462_a) -> begin
    @nospecialize t64462_a
        t64463_ar = (((t6508_g))(t64462_a))(t64462_a)
        t64464_ar = (((t8160_g))(t63053_g))(t64463_ar)
    return ((t9046_g))(t64464_ar)
end)
    t64466_ar = t5809_g("x:real")
    t64467_ar = (((t6794_g))(t64466_ar))(t64456_g)
    t64468_ar = t9309_g(t64467_ar)
    t64469_ar = (((t8548_g))(t9225_g))(t64468_ar)
    t64470_ar = (((t8548_g))(t64469_ar))(t64465_ar)
    t64471_tp = (((t8548_g))(t64470_ar))(t64461_ar)
    t64472_tp = t5809_g("!x. &0 <= x * x")
    t64473_ar = (t64472_tp, t64471_tp)
    t9927_g(t64473_ar)
end
# source realarith.ml:116:1661350
const t64474_g = let
    t64475_tp = t17435_g(PCons(t63046_g, PCons(t63044_g, NIL)))
    t64476_tp = t5809_g("!x. x * &1 = x")
    t64477_ar = (t64476_tp, t64475_tp)
    t9927_g(t64477_ar)
end
# source realarith.ml:120:1661439
const t64478_g = let
    t64479_ar = t11320_g(PCons(t63126_g, PCons(t64474_g, NIL)))
    t64480_ar = t5809_g("1")
    t64481_c = ((t50572_g))(t64480_ar)
    t64482_c = PCons(t64481_c, NIL)
    t64483_ar = t5809_g("2")
    t64484_c = ((t50572_g))(t64483_ar)
    t64485_ar = PCons(t64484_c, t64482_c)
    t64486_ar = t11320_g(t64485_ar)
    t64487_tp = (((t8548_g))(t64486_ar))(t64479_ar)
    t64488_tp = t5809_g("!x. x pow 2 = x * x")
    t64489_ar = (t64488_tp, t64487_tp)
    t9927_g(t64489_ar)
end
# source realarith.ml:125:1661576
const t64490_g = let
    t64491_ar = t11320_g(PCons(t63044_g, NIL))
    t64492_ar = t11320_g(PCons(t63734_g, NIL))
    t64493_ar = t11320_g(PCons(t63045_g, PCons(t63042_g, PCons(t63046_g, NIL))))
    t64494_ar = t11320_g(PCons(t63126_g, PCons(t63047_g, PCons(t63765_g, NIL))))
    t64495_ar = (((t8548_g))(t64494_ar))(t64493_ar)
    t64496_ar = (((t8548_g))(t64495_ar))(t64492_ar)
    t64497_tp = (((t8548_g))(t64496_ar))(t64491_ar)
    t64498_tp = t5809_g("(!x y z. x + (y + z) = (x + y) + z) /\\\n   (!x y. x + y = y + x) /\\\n   (!x. &0 + x = x) /\\\n   (!x y z. x * (y * z) = (x * y) * z) /\\\n   (!x y. x * y = y * x) /\\\n   (!x. &1 * x = x) /\\\n   (!x. &0 * x = &0) /\\\n   (!x y z. x * (y + z) = x * y + x * z) /\\\n   (!x. x pow 0 = &1) /\\\n   (!x n. x pow (SUC n) = x * x pow n)")
    t64499_ar = (t64498_tp, t64497_tp)
    t9927_g(t64499_ar)
end
# source realarith.ml:140:1662115
const t64500_g = let
    t64501_tp = t11320_g(PCons(t63777_g, PCons(t63116_g, PCons(t63046_g, NIL))))
    t64502_tp = t5809_g("(!x. --x = --(&1) * x) /\\\n   (!x y. x - y = x + --(&1) * y)")
    t64503_ar = (t64502_tp, t64501_tp)
    t9927_g(t64503_ar)
end
# source realarith.ml:145:1662271
const t64504_g = let
    t64505_tp = t11320_g(PCons(t63057_g, PCons(t44018_g, NIL)))
    t64506_tp = t5809_g("!n. &0 <= &n")
    t64507_ar = (t64506_tp, t64505_tp)
    t9927_g(t64507_ar)
end
# source realarith.ml:149:1662350
const t64508_g = let
    t64509_tp = ((t40967_g))(PCons(t64409_g, PCons(t64504_g, NIL)))
    t64510_tp = t5809_g("!n. ~(&n = &0) <=> (&0 < &n)")
    t64511_ar = (t64510_tp, t64509_tp)
    t9927_g(t64511_ar)
end
# source realarith.ml:153:1662443
const t64512_g = let
    t64513_tp = ((t40967_g))(PCons(t64508_g, PCons(t63056_g, NIL)))
    t64514_tp = t5809_g("!n. &0 < &(SUC n)")
    t64515_ar = (t64514_tp, t64513_tp)
    t9927_g(t64515_ar)
end
# source realarith.ml:161:1662773
# source realarith.ml:180:1663566
const t64516_g = let
    t64517_ar = t17435_g(PCons(t63049_g, NIL))
    t64518_ar = t11320_g(PCons(t64392_g, PCons(t63118_g, NIL)))
    t64519_ar = t11320_g(PCons(t63122_g, PCons(t63120_g, PCons(t64378_g, PCons(t64359_g, PCons(t64366_g, NIL))))))
    t64520_ar = (((t8548_g))(t64519_ar))(t64518_ar)
    t64521_tp = (((t8548_g))(t64520_ar))(t64517_ar)
    t64522_tp = t5809_g("(x < y <=> y - x > &0) /\\\n     (x <= y <=> y - x >= &0) /\\\n     (x > y <=> x - y > &0) /\\\n     (x >= y <=> x - y >= &0) /\\\n     ((x = y) <=> (x - y = &0)) /\\\n     (~(x < y) <=> x - y >= &0) /\\\n     (~(x <= y) <=> x - y > &0) /\\\n     (~(x > y) <=> y - x >= &0) /\\\n     (~(x >= y) <=> y - x > &0) /\\\n     (~(x = y) <=> x - y > &0 \\/ --(x - y) > &0)")
    t64523_ar = (t64522_tp, t64521_tp)
    l64524_pth = t9927_g(t64523_ar)
    t64525_ar = t5809_g("(~p ==> F) ==> p")
    l64526_pth_final = ((t14044_g))(t64525_ar)
    t64527_ar = t17435_g(PCons(t63042_g, PCons(t63803_g, PCons(t64425_g, NIL))))
    t64528_ar = t11320_g(PCons(t64372_g, NIL))
    t64529_ar = t11388_g(PCons(t63042_g, PCons(t63803_g, PCons(t63120_g, PCons(t63122_g, NIL)))))
    t64530_ar = (((t8548_g))(t64529_ar))(t64528_ar)
    t64531_tp = (((t8548_g))(t64530_ar))(t64527_ar)
    t64532_tp = t5809_g("((x = &0) /\\ (y = &0) ==> (x + y = &0)) /\\\n     ((x = &0) /\\ y >= &0 ==> x + y >= &0) /\\\n     ((x = &0) /\\ y > &0 ==> x + y > &0) /\\\n     (x >= &0 /\\ (y = &0) ==> x + y >= &0) /\\\n     (x >= &0 /\\ y >= &0 ==> x + y >= &0) /\\\n     (x >= &0 /\\ y > &0 ==> x + y > &0) /\\\n     (x > &0 /\\ (y = &0) ==> x + y > &0) /\\\n     (x > &0 /\\ y >= &0 ==> x + y > &0) /\\\n     (x > &0 /\\ y > &0 ==> x + y > &0)")
    t64533_ar = (t64532_tp, t64531_tp)
    l64534_pth_add = t9927_g(t64533_ar)
    t64535_ar = ((t40967_g))(PCons(t64429_g, NIL))
    t64536_ar = t11388_g(PCons(t64409_g, PCons(t63053_g, NIL)))
    t64537_ar = t11388_g(PCons(t63765_g, PCons(t63761_g, PCons(t63120_g, PCons(t63122_g, NIL)))))
    t64538_ar = (((t8548_g))(t64537_ar))(t64536_ar)
    t64539_tp = (((t8548_g))(t64538_ar))(t64535_ar)
    t64540_tp = t5809_g("((x = &0) /\\ (y = &0) ==> (x * y = &0)) /\\\n     ((x = &0) /\\ y >= &0 ==> (x * y = &0)) /\\\n     ((x = &0) /\\ y > &0 ==> (x * y = &0)) /\\\n     (x >= &0 /\\ (y = &0) ==> (x * y = &0)) /\\\n     (x >= &0 /\\ y >= &0 ==> x * y >= &0) /\\\n     (x >= &0 /\\ y > &0 ==> x * y >= &0) /\\\n     (x > &0 /\\ (y = &0) ==> (x * y = &0)) /\\\n     (x > &0 /\\ y >= &0 ==> x * y >= &0) /\\\n     (x > &0 /\\ y > &0 ==> x * y > &0)")
    t64541_ar = (t64540_tp, t64539_tp)
    l64542_pth_mul = t9927_g(t64541_ar)
    t64543_tp = t11388_g(PCons(t63761_g, NIL))
    t64544_tp = t5809_g("(y = &0) ==> !x. x * y = &0")
    t64545_ar = (t64544_tp, t64543_tp)
    l64546_pth_emul = t9927_g(t64545_ar)
    t64547_tp = t11320_g(PCons(t63120_g, PCons(t64478_g, PCons(t64460_g, NIL))))
    t64548_tp = t5809_g("!x. x * x >= &0")
    t64549_ar = (t64548_tp, t64547_tp)
    l64550_pth_square = t9927_g(t64549_ar)
    l64561_MATCH_MP_RULE = (t64551_a) -> begin
    @nospecialize t64551_a
        t64552_ar = ((t6609_g))(t64551_a)
        l64557_net = t450_g((t64553_a) -> begin
    @nospecialize t64553_a
            t64554_ar = (((t8158_g))(t5817_g))(t64553_a)
            t64555_ar = concl(t64553_a)
            t64556_ar = ((t5817_g))(t64555_ar)
    return (((t10366_g))(t64556_ar))(t64554_ar)
end, t64552_ar, t2471_g)
    return (t64558_a) -> begin
    @nospecialize t64558_a
            t64559_ar = concl(t64558_a)
            t64560_ar = t10454_g(l64557_net, t64559_ar)
    return (((t6613_g))(t64560_ar))(t64558_a)
end
end
    l64562_x_tm = t5809_g("x:real")
    l64563_y_tm = t5809_g("y:real")
    l64564_neg_tm = t5809_g("(--):real->real")
    l64565_gt_tm = t5809_g("(>):real->real->bool")
    l64566_ge_tm = t5809_g("(>=):real->real->bool")
    l64567_eq_tm = t5809_g("(=):real->real->bool")
    l64568_p_tm = t5809_g("p:bool")
    l64569_or_tm = t5809_g("(\\/)")
    l64570_false_tm = t5809_g("F")
    l64571_z_tm = t5809_g("&0 :real")
    l64572_xy_lt = t5809_g("(x:real) < y")
    l64573_xy_nlt = t5809_g("~((x:real) < y)")
    l64574_xy_le = t5809_g("(x:real) <= y")
    l64575_xy_nle = t5809_g("~((x:real) <= y)")
    l64576_xy_gt = t5809_g("(x:real) > y")
    l64577_xy_ngt = t5809_g("~((x:real) > y)")
    l64578_xy_ge = t5809_g("(x:real) >= y")
    l64579_xy_nge = t5809_g("~((x:real) >= y)")
    l64580_xy_eq = t5809_g("x:real = y")
    l64581_xy_ne = t5809_g("~(x:real = y)")
    l64582_is_ge = ((t2106_g))(l64566_ge_tm)
    l64583_is_gt = ((t2106_g))(l64565_gt_tm)
    l64584_is_req = ((t2106_g))(l64567_eq_tm)
    (t64585_a) -> begin
    @nospecialize t64585_a
        l64586_mk_numeric = getfield((t64585_a), 1)
        l64587_NUMERIC_EQ_CONV = getfield((t64585_a), 2)
        l64588_NUMERIC_GE_CONV = getfield((t64585_a), 3)
        l64589_NUMERIC_GT_CONV = getfield((t64585_a), 4)
        l64590_POLY_CONV = getfield((t64585_a), 5)
        l64591_POLY_NEG_CONV = getfield((t64585_a), 6)
        l64592_POLY_ADD_CONV = getfield((t64585_a), 7)
        l64593_POLY_MUL_CONV = getfield((t64585_a), 8)
        l64594_absconv1 = getfield((t64585_a), 9)
        l64595_absterm = getfield((t64585_a), 10)
        l64596_absconv2 = getfield((t64585_a), 11)
        l64597_prover = getfield((t64585_a), 12)
        l64610_REAL_INEQ_CONV = (t64598_a) -> begin
    @nospecialize t64598_a
            return (t64599_a) -> begin
    @nospecialize t64599_a
                t64600_lv = dest_comb(t64599_a)
                l64601_lop = getfield((t64600_lv), 1)
                l64602_r = getfield((t64600_lv), 2)
                t64603_tp = rand(l64601_lop)
                t64604_c = (t64603_tp, l64562_x_tm)
                t64605_ar = PCons(t64604_c, PCons((l64602_r, l64563_y_tm), NIL))
                l64606_th = INST(t64605_ar, t64598_a)
                t64607_ar = concl(l64606_th)
                t64608_ar = rand(t64607_ar)
                t64609_ar = (((t5990_g))(l64590_POLY_CONV))(t64608_ar)
    return TRANS(l64606_th, t64609_ar)
end
end
        t64611_ar = ((t6609_g))(l64524_pth)
        t64612_lv = (((t339_g))(l64610_REAL_INEQ_CONV))(t64611_ar)
        l64621_REAL_LT_CONV = nothing
        l64620_REAL_LE_CONV = nothing
        l64619_REAL_GT_CONV = nothing
        l64618_REAL_GE_CONV = nothing
        l64617_REAL_EQ_CONV = nothing
        l64616_REAL_NOT_LT_CONV = nothing
        l64615_REAL_NOT_LE_CONV = nothing
        l64614_REAL_NOT_GT_CONV = nothing
        l64613_REAL_NOT_GE_CONV = nothing
        if (((t64612_lv) isa PCons) && (((getfield((t64612_lv), :tail)) isa PCons) && (((getfield((getfield((t64612_lv), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((t64612_lv), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((t64612_lv), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((t64612_lv), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((t64612_lv), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t64612_lv), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t64612_lv), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t64612_lv), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t64612_lv), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PNil)))))))))))
            l64621_REAL_LT_CONV = getfield((t64612_lv), :head)
            l64620_REAL_LE_CONV = getfield((getfield((t64612_lv), :tail)), :head)
            l64619_REAL_GT_CONV = getfield((getfield((getfield((t64612_lv), :tail)), :tail)), :head)
            l64618_REAL_GE_CONV = getfield((getfield((getfield((getfield((t64612_lv), :tail)), :tail)), :tail)), :head)
            l64617_REAL_EQ_CONV = getfield((getfield((getfield((getfield((getfield((t64612_lv), :tail)), :tail)), :tail)), :tail)), :head)
            l64616_REAL_NOT_LT_CONV = getfield((getfield((getfield((getfield((getfield((getfield((t64612_lv), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
            l64615_REAL_NOT_LE_CONV = getfield((getfield((getfield((getfield((getfield((getfield((getfield((t64612_lv), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
            l64614_REAL_NOT_GT_CONV = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t64612_lv), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
            l64613_REAL_NOT_GE_CONV = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t64612_lv), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
        else
            throw(Match_failure("realarith.ml", 261, 6))
        end
        t64622_ar = ((t6609_g))(l64524_pth)
        l64623_pth = t350_g(t64622_ar)
        l64642_REAL_NOT_EQ_CONV = (t64624_a) -> begin
    @nospecialize t64624_a
            t64625_lv = dest_eq(t64624_a)
            l64626_l = getfield((t64625_lv), 1)
            l64627_r = getfield((t64625_lv), 2)
            l64628_th = INST(PCons((l64626_l, l64562_x_tm), PCons((l64627_r, l64563_y_tm), NIL)), l64623_pth)
            t64629_ar = concl(l64628_th)
            t64630_ar = rand(t64629_ar)
            t64631_ar = ((t5817_g))(t64630_ar)
            t64632_ar = ((t5817_g))(t64631_ar)
            l64633_th_p = ((l64590_POLY_CONV))(t64632_ar)
            l64634_th_x = (((t5853_g))(l64564_neg_tm))(l64633_th_p)
            t64635_ar = ((t5977_g))(l64591_POLY_NEG_CONV)
            l64636_th_n = t6333_g(t64635_ar, l64634_th_x)
            t64637_ar = (((t5853_g))(l64565_gt_tm))(l64636_th_n)
            t64638_ar = t5860_g(t64637_ar, l64571_z_tm)
            t64639_ar = (((t5853_g))(l64565_gt_tm))(l64633_th_p)
            t64640_ar = t5860_g(t64639_ar, l64571_z_tm)
            l64641_th_ = (((t7322_g))(t64640_ar))(t64638_ar)
    return TRANS(l64628_th, l64641_th_)
end
        t64653_ar = ((t275_g))(t10366_g)
        l64654_net_single = t450_g(t64653_ar, PCons((l64572_xy_lt, l64621_REAL_LT_CONV), PCons((l64573_xy_nlt, (t64643_a) -> begin
    @nospecialize t64643_a
            t64644_ar = rand(t64643_a)
    return ((l64616_REAL_NOT_LT_CONV))(t64644_ar)
end), PCons((l64574_xy_le, l64620_REAL_LE_CONV), PCons((l64575_xy_nle, (t64645_a) -> begin
    @nospecialize t64645_a
            t64646_ar = rand(t64645_a)
    return ((l64615_REAL_NOT_LE_CONV))(t64646_ar)
end), PCons((l64576_xy_gt, l64619_REAL_GT_CONV), PCons((l64577_xy_ngt, (t64647_a) -> begin
    @nospecialize t64647_a
            t64648_ar = rand(t64647_a)
    return ((l64614_REAL_NOT_GT_CONV))(t64648_ar)
end), PCons((l64578_xy_ge, l64618_REAL_GE_CONV), PCons((l64579_xy_nge, (t64649_a) -> begin
    @nospecialize t64649_a
            t64650_ar = rand(t64649_a)
    return ((l64613_REAL_NOT_GE_CONV))(t64650_ar)
end), PCons((l64580_xy_eq, l64617_REAL_EQ_CONV), PCons((l64581_xy_ne, (t64651_a) -> begin
    @nospecialize t64651_a
            t64652_ar = rand(t64651_a)
    return ((l64642_REAL_NOT_EQ_CONV))(t64652_ar)
end), NIL)))))))))), t2471_g)
        t64670_ar = ((t275_g))(t10366_g)
        l64671_net_double = t450_g(t64670_ar, PCons((l64572_xy_lt, (t64655_a) -> begin
    @nospecialize t64655_a
            t64656_tp = ((l64616_REAL_NOT_LT_CONV))(t64655_a)
            t64657_tp = ((l64621_REAL_LT_CONV))(t64655_a)
    return (t64657_tp, t64656_tp)
end), PCons((l64574_xy_le, (t64658_a) -> begin
    @nospecialize t64658_a
            t64659_tp = ((l64615_REAL_NOT_LE_CONV))(t64658_a)
            t64660_tp = ((l64620_REAL_LE_CONV))(t64658_a)
    return (t64660_tp, t64659_tp)
end), PCons((l64576_xy_gt, (t64661_a) -> begin
    @nospecialize t64661_a
            t64662_tp = ((l64614_REAL_NOT_GT_CONV))(t64661_a)
            t64663_tp = ((l64619_REAL_GT_CONV))(t64661_a)
    return (t64663_tp, t64662_tp)
end), PCons((l64578_xy_ge, (t64664_a) -> begin
    @nospecialize t64664_a
            t64665_tp = ((l64613_REAL_NOT_GE_CONV))(t64664_a)
            t64666_tp = ((l64618_REAL_GE_CONV))(t64664_a)
    return (t64666_tp, t64665_tp)
end), PCons((l64580_xy_eq, (t64667_a) -> begin
    @nospecialize t64667_a
            t64668_tp = ((l64642_REAL_NOT_EQ_CONV))(t64667_a)
            t64669_tp = ((l64617_REAL_EQ_CONV))(t64667_a)
    return (t64669_tp, t64668_tp)
end), NIL))))), t2471_g)
        l64672_REAL_INEQ_NORM_CONV = ((t10454_g))(l64654_net_single)
        l64673_REAL_INEQ_NORM_DCONV = ((t10454_g))(l64671_net_double)
        l64674_NNF_NORM_CONV = (((t14496_g))(false))((l64672_REAL_INEQ_NORM_CONV, l64673_REAL_INEQ_NORM_DCONV))
        l64675_rules = ((l64561_MATCH_MP_RULE))(l64542_pth_mul)
        l64679_MUL_RULE = (t64676_a) -> begin
    @nospecialize t64676_a
            t64677_ar = ((l64675_rules))(t64676_a)
            t64678_ar = ((t5990_g))(l64593_POLY_MUL_CONV)
    return t6333_g(t64678_ar, t64677_ar)
end
        l64680_rules = ((l64561_MATCH_MP_RULE))(l64534_pth_add)
        l64684_ADD_RULE = (t64681_a) -> begin
    @nospecialize t64681_a
            t64682_ar = ((l64680_rules))(t64681_a)
            t64683_ar = ((t5990_g))(l64592_POLY_ADD_CONV)
    return t6333_g(t64683_ar, t64682_ar)
end
        l64685_rule = t8160_g(l64546_pth_emul)
        l64691_EMUL_RULE = (t64686_a) -> begin
    @nospecialize t64686_a
            return (t64687_a) -> begin
    @nospecialize t64687_a
                t64688_ar = ((l64685_rule))(t64687_a)
                t64689_ar = (((t6794_g))(t64686_a))(t64688_ar)
                t64690_ar = ((t5990_g))(l64593_POLY_MUL_CONV)
    return t6333_g(t64690_ar, t64689_ar)
end
end
        l64695_SQUARE_RULE = (t64692_a) -> begin
    @nospecialize t64692_a
            t64693_ar = (((t6794_g))(t64692_a))(l64550_pth_square)
            t64694_ar = ((t5990_g))(l64593_POLY_MUL_CONV)
    return t6333_g(t64694_ar, t64693_ar)
end
        l64746_hol_of_positivstellensatz = (t64696_a) -> begin
    @nospecialize t64696_a
            l64697_eqs = getfield((t64696_a), 1)
            l64698_les = getfield((t64696_a), 2)
            l64699_lts = getfield((t64696_a), 3)
            t64700_cell = MLRef(nothing)
            t64700_cell[] = (t64701_a) -> begin
    @nospecialize t64701_a
                t64702_scrut = t64701_a
                t64703_m = nothing
                t64704_md = false
                if !t64704_md
                    l64705_n = nothing
                    if ((t64702_scrut) isa _C243)
                        l64705_n = getfield((t64702_scrut), :f1)
                        t64703_m = t366_g(l64705_n, l64697_eqs)
                        t64704_md = true
                    end
                end
                if !t64704_md
                    l64706_n = nothing
                    if ((t64702_scrut) isa _C244)
                        l64706_n = getfield((t64702_scrut), :f1)
                        t64703_m = t366_g(l64706_n, l64698_les)
                        t64704_md = true
                    end
                end
                if !t64704_md
                    l64707_n = nothing
                    if ((t64702_scrut) isa _C245)
                        l64707_n = getfield((t64702_scrut), :f1)
                        t64703_m = t366_g(l64707_n, l64699_lts)
                        t64704_md = true
                    end
                end
                if !t64704_md
                    l64708_x = nothing
                    if ((t64702_scrut) isa _C246)
                        l64708_x = getfield((t64702_scrut), :f1)
                        t64709_tp = ((l64586_mk_numeric))(l64708_x)
                        t64710_ar = (l64567_eq_tm, t64709_tp)
                        t64711_tp = mk_comb(t64710_ar)
                        t64712_ar = (t64711_tp, l64571_z_tm)
                        t64713_ar = mk_comb(t64712_ar)
                        t64714_ar = ((l64587_NUMERIC_EQ_CONV))(t64713_ar)
                        t64703_m = t6484_g(t64714_ar)
                        t64704_md = true
                    end
                end
                if !t64704_md
                    l64715_x = nothing
                    if ((t64702_scrut) isa _C247)
                        l64715_x = getfield((t64702_scrut), :f1)
                        t64716_tp = ((l64586_mk_numeric))(l64715_x)
                        t64717_ar = (l64566_ge_tm, t64716_tp)
                        t64718_tp = mk_comb(t64717_ar)
                        t64719_ar = (t64718_tp, l64571_z_tm)
                        t64720_ar = mk_comb(t64719_ar)
                        t64721_ar = ((l64588_NUMERIC_GE_CONV))(t64720_ar)
                        t64703_m = t6484_g(t64721_ar)
                        t64704_md = true
                    end
                end
                if !t64704_md
                    l64722_x = nothing
                    if ((t64702_scrut) isa _C248)
                        l64722_x = getfield((t64702_scrut), :f1)
                        t64723_tp = ((l64586_mk_numeric))(l64722_x)
                        t64724_ar = (l64565_gt_tm, t64723_tp)
                        t64725_tp = mk_comb(t64724_ar)
                        t64726_ar = (t64725_tp, l64571_z_tm)
                        t64727_ar = mk_comb(t64726_ar)
                        t64728_ar = ((l64589_NUMERIC_GT_CONV))(t64727_ar)
                        t64703_m = t6484_g(t64728_ar)
                        t64704_md = true
                    end
                end
                if !t64704_md
                    l64729_t = nothing
                    if ((t64702_scrut) isa _C249)
                        l64729_t = getfield((t64702_scrut), :f1)
                        t64703_m = ((l64695_SQUARE_RULE))(l64729_t)
                        t64704_md = true
                    end
                end
                if !t64704_md
                    l64730_t = nothing
                    l64731_p = nothing
                    if ((t64702_scrut) isa _C250)
                        l64730_t = getfield((t64702_scrut), :f1)
                        l64731_p = getfield((t64702_scrut), :f2)
                        t64732_ar = ((t64700_cell[]))(l64731_p)
                        t64703_m = (((l64691_EMUL_RULE))(l64730_t))(t64732_ar)
                        t64704_md = true
                    end
                end
                if !t64704_md
                    l64733_p1 = nothing
                    l64734_p2 = nothing
                    if ((t64702_scrut) isa _C251)
                        l64733_p1 = getfield((t64702_scrut), :f1)
                        l64734_p2 = getfield((t64702_scrut), :f2)
                        t64735_ar = ((t64700_cell[]))(l64734_p2)
                        t64736_ar = ((t64700_cell[]))(l64733_p1)
                        t64737_ar = (((t6508_g))(t64736_ar))(t64735_ar)
                        t64703_m = ((l64684_ADD_RULE))(t64737_ar)
                        t64704_md = true
                    end
                end
                if !t64704_md
                    l64738_p1 = nothing
                    l64739_p2 = nothing
                    if ((t64702_scrut) isa _C252)
                        l64738_p1 = getfield((t64702_scrut), :f1)
                        l64739_p2 = getfield((t64702_scrut), :f2)
                        t64740_ar = ((t64700_cell[]))(l64739_p2)
                        t64741_ar = ((t64700_cell[]))(l64738_p1)
                        t64742_ar = (((t6508_g))(t64741_ar))(t64740_ar)
                        t64703_m = ((l64679_MUL_RULE))(t64742_ar)
                        t64704_md = true
                    end
                end
                if !t64704_md
                    throw(Match_failure("realarith.ml", 313, 6))
                end
    return t64703_m
end
    return (t64743_a) -> begin
    @nospecialize t64743_a
                t64744_ar = ((t64700_cell[]))(t64743_a)
                t64745_ar = ((t5940_g))(PCons(l64588_NUMERIC_GE_CONV, PCons(l64589_NUMERIC_GT_CONV, PCons(l64587_NUMERIC_EQ_CONV, NIL))))
    return t6333_g(t64745_ar, t64744_ar)
end
end
        l64751_is_quantifier = (t64747_a) -> begin
    @nospecialize t64747_a
            t64748_scrut = t64747_a
            t64749_m = nothing
            t64750_md = false
            if !t64750_md
                if (((t64748_scrut) isa Constant) && (ml_equal((getfield((t64748_scrut), :name)), "!")))
                    t64749_m = true
                    t64750_md = true
                elseif (((t64748_scrut) isa Constant) && (ml_equal((getfield((t64748_scrut), :name)), "?")))
                    t64749_m = true
                    t64750_md = true
                end
            end
            if !t64750_md
                t64749_m = false
                t64750_md = true
            end
            if !t64750_md
                throw(Match_failure("realarith.ml", 332, 6))
            end
    return t64749_m
end
        t64755_ar = (((t6266_g))(l64569_or_tm))(t15563_g)
        t64756_ar = ((t6264_g))(t5839_g)
        t64757_ar = (((t5919_g))(t64756_ar))(t14375_g)
        t64758_ar = (((t5919_g))(t64757_ar))(t15053_g)
        t64759_ar = (((t5919_g))(t64758_ar))(t64755_ar)
        t64760_ar = (((t5919_g))(t64759_ar))(l64674_NNF_NORM_CONV)
        l64761_init_conv = (((t5919_g))(t64760_ar))((t64752_a) -> begin
    @nospecialize t64752_a
            t64753_ar = ((t2046_g))(l64751_is_quantifier)
            t64754_ifr = nothing
            if (t416_g(t64753_ar, t64752_a))
                t64754_ifr = t5919_g(t15063_g, t15066_g, t64752_a)
            else
                t64754_ifr = REFL(t64752_a)
            end
    return t64754_ifr
end)
        t64762_ar = ((t5990_g))(l64590_POLY_CONV)
        t64763_ar = ((t6067_g))(t64762_ar)
        t64764_ar = (((t5919_g))(l64594_absconv1))(t64763_ar)
        l64765_ABS1_CONV = ((t6264_g))(t64764_ar)
        l64771_unused = (t64766_a) -> begin
    @nospecialize t64766_a
            return (t64767_a) -> begin
    @nospecialize t64767_a
                t64768_ar = hyp(t64767_a)
                t64769_ar = ((ml_curried(aconv, 2)))(t64766_a)
                t64770_ar = t620_g(t64769_ar, t64768_ar)
    return ml_not(t64770_ar)
end
end
    return (t64772_a) -> begin
    @nospecialize t64772_a
            t64774_tp = ((t6382_g))(l64672_REAL_INEQ_NORM_CONV)
            t64775_ar = (t64774_tp, (t64773_a) -> begin
    @nospecialize t64773_a
    return ml_failwith("")
end)
            l64776_NNF_NORM_CONV_ = (((t14496_g))(false))(t64775_ar)
            l64782_ABS2_RULE = (t64777_a) -> begin
    @nospecialize t64777_a
                t64778_ar = ((t6067_g))(l64765_ABS1_CONV)
                t64779_ar = ((l64596_absconv2))(t64777_a)
                t64780_ar = (((t5919_g))(t64779_ar))(l64776_NNF_NORM_CONV_)
                t64781_ar = (((t5919_g))(t64780_ar))(t64778_ar)
    return ((t6333_g))(t64781_ar)
end
            t64783_cell = MLRef(nothing)
            t64783_cell[] = (t64784_a) -> begin
    @nospecialize t64784_a
                return (t64785_a) -> begin
    @nospecialize t64785_a
                    return (t64786_a) -> begin
    @nospecialize t64786_a
                        t64787_scrut = t64786_a
                        t64788_m = nothing
                        t64789_md = false
                        if !t64789_md
                            if ((t64787_scrut) isa PNil)
                                t64790_scrut = t64785_a
                                t64791_m = nothing
                                t64792_md = false
                                if !t64792_md
                                    if ((t64790_scrut) isa PNil)
                                        t64793_ar = (((t301_g))(l64584_is_req))(concl)
                                        t64794_lv = t653_g(t64793_ar, t64784_a)
                                        l64795_eq = getfield((t64794_lv), 1)
                                        l64796_ne = getfield((t64794_lv), 2)
                                        t64797_ar = (((t301_g))(l64582_is_ge))(concl)
                                        t64798_lv = t653_g(t64797_ar, l64796_ne)
                                        l64799_le = getfield((t64798_lv), 1)
                                        l64800_nl = getfield((t64798_lv), 2)
                                        t64801_ar = (((t301_g))(l64583_is_gt))(concl)
                                        l64802_lt = t640_g(t64801_ar, l64800_nl)
                                        t64791_m = (((l64597_prover))(l64746_hol_of_positivstellensatz))((l64795_eq, l64799_le, l64802_lt))
                                        t64792_md = true
                                    end
                                end
                                if !t64792_md
                                    l64803_ath = nothing
                                    if ((t64790_scrut) isa PCons)
                                        l64803_ath = getfield((t64790_scrut), :head)
                                        t64804_ar = concl(l64803_ath)
                                        l64805_t = ((l64595_absterm))(t64804_ar)
                                        t64806_ar = ((t2027_g))(l64805_t)
                                        t64807_ar = (((t301_g))(t64806_ar))(concl)
                                        t64808_lv = t653_g(t64807_ar, t64785_a)
                                        l64809_aths = getfield((t64808_lv), 1)
                                        l64810_oths = getfield((t64808_lv), 2)
                                        t64811_ar = t476_g(t6508_g, l64809_aths)
                                        t64812_c = (((l64782_ABS2_RULE))(l64805_t))(t64811_ar)
                                        t64813_ar = PCons(t64812_c, NIL)
                                        t64791_m = ((((t64783_cell[]))(t64784_a))(l64810_oths))(t64813_ar)
                                        t64792_md = true
                                    end
                                end
                                if !t64792_md
                                    throw(Match_failure("realarith.ml", 359, 10))
                                end
                                t64788_m = t64791_m
                                t64789_md = true
                            end
                        end
                        if !t64789_md
                            l64815_th = nothing
                            l64814_oths = nothing
                            if ((t64787_scrut) isa PCons)
                                l64815_th = getfield((t64787_scrut), :head)
                                l64814_oths = getfield((t64787_scrut), :tail)
                                l64816_tm = concl(l64815_th)
                                t64817_ifr = nothing
                                if (((t2139_g))(l64816_tm))
                                    t64818_lv = t6602_g(l64815_th)
                                    l64819_th1 = getfield((t64818_lv), 1)
                                    l64820_th2 = getfield((t64818_lv), 2)
                                    t64817_ifr = ((((t64783_cell[]))(t64784_a))(t64785_a))(PCons(l64819_th1, PCons(l64820_th2, l64814_oths)))
                                else
                                    t64821_ifr = nothing
                                    if (((t2150_g))(l64816_tm))
                                        t64822_ar = ((t5817_g))(l64816_tm)
                                        t64823_c = ASSUME(t64822_ar)
                                        t64824_ar = PCons(t64823_c, l64814_oths)
                                        l64825_th1 = ((((t64783_cell[]))(t64784_a))(t64785_a))(t64824_ar)
                                        t64826_ar = ((t5817_g))(l64816_tm)
                                        t64827_ifr = nothing
                                        if ((((l64771_unused))(t64826_ar))(l64825_th1))
                                            t64827_ifr = l64825_th1
                                        else
                                            t64828_ar = rand(l64816_tm)
                                            t64829_c = ASSUME(t64828_ar)
                                            t64830_ar = PCons(t64829_c, l64814_oths)
                                            l64831_th2 = ((((t64783_cell[]))(t64784_a))(t64785_a))(t64830_ar)
                                            t64832_ar = rand(l64816_tm)
                                            t64833_ifr = nothing
                                            if ((((l64771_unused))(t64832_ar))(l64831_th2))
                                                t64833_ifr = l64831_th2
                                            else
                                                t64833_ifr = ((((t7113_g))(l64815_th))(l64825_th1))(l64831_th2)
                                            end
                                            t64827_ifr = t64833_ifr
                                        end
                                        t64821_ifr = t64827_ifr
                                    else
                                        t64834_ifr = nothing
                                        if (t416_g(l64595_absterm, l64816_tm))
                                            t64834_ifr = ((((t64783_cell[]))(t64784_a))(PCons(l64815_th, t64785_a)))(l64814_oths)
                                        else
                                            t64834_ifr = ((((t64783_cell[]))(PCons(l64815_th, t64784_a)))(t64785_a))(l64814_oths)
                                        end
                                        t64821_ifr = t64834_ifr
                                    end
                                    t64817_ifr = t64821_ifr
                                end
                                t64788_m = t64817_ifr
                                t64789_md = true
                            end
                        end
                        if !t64789_md
                            throw(Match_failure("realarith.ml", 357, 6))
                        end
    return t64788_m
end
end
end
            t64835_ar = ((t7168_g))(t64772_a)
            l64836_th0 = ((l64761_init_conv))(t64835_ar)
            t64837_ar = concl(l64836_th0)
            l64838_tm0 = rand(t64837_ar)
            t64839_ifr = nothing
            if (ml_eq(l64838_tm0, l64570_false_tm))
                t64840_ar = ((t6735_g))(l64836_th0)
                t64839_ifr = ml_fst(t64840_ar)
            else
                t64841_lv = ((t2149_g))(l64838_tm0)
                l64842_evs = getfield((t64841_lv), 1)
                l64843_bod = getfield((t64841_lv), 2)
                t64844_lv = ((t2146_g))(l64843_bod)
                l64845_avs = getfield((t64844_lv), 1)
                l64846_ibod = getfield((t64844_lv), 2)
                t64847_ifr = nothing
                if (ml_eq(l64845_avs, NIL))
                    t64847_ifr = l64765_ABS1_CONV
                else
                    t64847_ifr = (((t5919_g))(l64674_NNF_NORM_CONV))(l64765_ABS1_CONV)
                end
                t64848_fn = t64847_ifr
                t64849_ar = ((t64848_fn))(l64846_ibod)
                l64850_th1 = t450_g(t7328_g, l64845_avs, t64849_ar)
                t64851_ar = concl(l64850_th1)
                t64852_ar = rand(t64851_ar)
                t64853_ar = ASSUME(t64852_ar)
                t64854_c = t6823_g(l64845_avs, t64853_ar)
                t64855_ar = PCons(t64854_c, NIL)
                l64856_th2 = ((((t64783_cell[]))(NIL))(NIL))(t64855_ar)
                t64857_ar = ASSUME(l64843_bod)
                t64858_ar = EQ_MP(l64850_th1, t64857_ar)
                t64859_ar = t6468_g(t64858_ar, l64856_th2)
                l64860_th3 = t450_g(t7028_g, l64842_evs, t64859_ar)
                t64861_ar = ((t7168_g))(t64772_a)
                t64862_ar = ASSUME(t64861_ar)
                t64863_ar = EQ_MP(l64836_th0, t64862_ar)
                t64864_ar = t6468_g(t64863_ar, l64860_th3)
                t64839_ifr = t6670_g(t64864_ar)
            end
            l64865_th = t64839_ifr
            t64866_ar = INST(PCons((t64772_a, l64568_p_tm), NIL), l64526_pth_final)
    return (((t6613_g))(t64866_ar))(l64865_th)
end
end
end
# source realarith.ml:407:1673370
const t64867_g = let
    l64869_linear_add = (((t1542_g))(ml_curried(bn_add_slash, 2)))((t64868_a) -> begin
    @nospecialize t64868_a
    return bn_eq_slash(t64868_a, t948_g)
end)
    l64872_linear_cmul = (t64870_a) -> begin
    @nospecialize t64870_a
    return ((t1158_g))((t64871_a) -> begin
    @nospecialize t64871_a
    return bn_mul_slash(t64870_a, t64871_a)
end)
end
    l64873_one_tm = t5809_g("&1")
    l64887_contradictory = (t64874_a) -> begin
    @nospecialize t64874_a
        return (t64875_a) -> begin
    @nospecialize t64875_a
            l64876_e = getfield((t64875_a), 1)
            t64877_bl = t1153_g(l64876_e)
            t64878_br = false
            if t64877_bl
                t64879_ar = ((t64874_a))(t948_g)
                t64878_br = ml_not(t64879_ar)
            end
            t64880_bl = t64878_br
            t64881_br = true
            if !(t64880_bl)
                t64882_ar = t1244_g(l64876_e)
                t64883_bl = ml_eq(t64882_ar, PCons(l64873_one_tm, NIL))
                t64884_br = false
                if t64883_bl
                    t64885_ar = (((t1291_g))(l64876_e))(l64873_one_tm)
                    t64886_ar = ((t64874_a))(t64885_ar)
                    t64884_br = ml_not(t64886_ar)
                end
                t64881_br = t64884_br
            end
    return t64881_br
end
end
    t64888_cell = MLRef(nothing)
    t64888_cell[] = (t64889_a) -> begin
    @nospecialize t64889_a
        return (t64890_a) -> begin
    @nospecialize t64890_a
            l64891_les = getfield((t64890_a), 1)
            l64892_lts = getfield((t64890_a), 2)
            t64893_tryr = nothing
            try
                t64896_ar = ((l64887_contradictory))((t64895_a) -> begin
    @nospecialize t64895_a
    return bn_gt_slash(t64895_a, t948_g)
end)
                t64893_tryr = t684_g(t64896_ar, l64892_lts)
            catch t64897_exn
                if !(t64897_exn isa MLException); rethrow(); end
                t64894_tryd = false
                if !t64894_tryd
                    if ((t64897_exn) isa HolError)
                        t64898_tryr = nothing
                        try
                            t64901_ar = ((l64887_contradictory))((t64900_a) -> begin
    @nospecialize t64900_a
    return bn_ge_slash(t64900_a, t948_g)
end)
                            t64898_tryr = t684_g(t64901_ar, l64891_les)
                        catch t64902_exn
                            if !(t64902_exn isa MLException); rethrow(); end
                            t64899_tryd = false
                            if !t64899_tryd
                                if ((t64902_exn) isa HolError)
                                    t64903_ifr = nothing
                                    if (ml_eq(t64889_a, NIL))
                                        t64903_ifr = ml_failwith("linear_ineqs: no contradiction")
                                    else
                                        l64904_ineqs = ml_append_list(l64891_les, l64892_lts)
                                        l64916_blowup = (t64905_a) -> begin
    @nospecialize t64905_a
                                            t64909_ar = t640_g((t64906_a) -> begin
    @nospecialize t64906_a
                                                l64907_e = getfield((t64906_a), 1)
                                                t64908_ar = t1294_g(l64907_e, t64905_a, t948_g)
    return bn_lt_slash(t64908_ar, t948_g)
end, l64904_ineqs)
                                            t64910_ar = ((t632_g))(t64909_ar)
                                            t64914_ar = t640_g((t64911_a) -> begin
    @nospecialize t64911_a
                                                l64912_e = getfield((t64911_a), 1)
                                                t64913_ar = t1294_g(l64912_e, t64905_a, t948_g)
    return bn_gt_slash(t64913_ar, t948_g)
end, l64904_ineqs)
                                            t64915_ar = ((t632_g))(t64914_ar)
    return ml_imul(t64915_ar, t64910_ar)
end
                                        t64919_ar = (((t339_g))((t64917_a) -> begin
    @nospecialize t64917_a
                                            t64918_tp = ((l64916_blowup))(t64917_a)
    return (t64917_a, t64918_tp)
end))(t64889_a)
                                        t64924_ar = t889_g((t64920_a) -> begin
    @nospecialize t64920_a
                                            l64921_i = getfield((t64920_a), 2)
                                            return (t64922_a) -> begin
    @nospecialize t64922_a
                                                l64923_j = getfield((t64922_a), 2)
    return ml_lt(l64921_i, l64923_j)
end
end, t64919_ar)
                                        t64925_ar = t325_g(t64924_ar)
                                        l64926_v = ml_fst(t64925_ar)
                                        l64950_addup = (t64927_a) -> begin
    @nospecialize t64927_a
                                            l64928_e1 = getfield((t64927_a), 1)
                                            l64929_p1 = getfield((t64927_a), 2)
                                            return (t64930_a) -> begin
    @nospecialize t64930_a
                                                l64931_e2 = getfield((t64930_a), 1)
                                                l64932_p2 = getfield((t64930_a), 2)
                                                return (t64933_a) -> begin
    @nospecialize t64933_a
                                                    l64934_c1 = t1294_g(l64928_e1, l64926_v, t948_g)
                                                    l64935_c2 = t1294_g(l64931_e2, l64926_v, t948_g)
                                                    t64936_ar = bn_mul_slash(l64934_c1, l64935_c2)
                                                    t64937_ifr = nothing
                                                    if (bn_ge_slash(t64936_ar, t948_g))
                                                        t64937_ifr = t64933_a
                                                    else
                                                        t64938_ar = bn_abs_num(l64935_c2)
                                                        l64939_e1_ = (((l64872_linear_cmul))(t64938_ar))(l64928_e1)
                                                        t64940_ar = bn_abs_num(l64934_c1)
                                                        l64941_e2_ = (((l64872_linear_cmul))(t64940_ar))(l64931_e2)
                                                        t64942_c = bn_abs_num(l64935_c2)
                                                        t64943_c = _C248(t64942_c)
                                                        l64944_p1_ = _C252(t64943_c, l64929_p1)
                                                        t64945_c = bn_abs_num(l64934_c1)
                                                        t64946_c = _C248(t64945_c)
                                                        l64947_p2_ = _C252(t64946_c, l64932_p2)
                                                        t64948_tp = (((l64869_linear_add))(l64939_e1_))(l64941_e2_)
                                                        t64949_c = (t64948_tp, _C251(l64944_p1_, l64947_p2_))
                                                        t64937_ifr = PCons(t64949_c, t64933_a)
                                                    end
    return t64937_ifr
end
end
end
                                        t64954_lv = t653_g((t64951_a) -> begin
    @nospecialize t64951_a
                                            l64952_e = getfield((t64951_a), 1)
                                            t64953_ar = t1294_g(l64952_e, l64926_v, t948_g)
    return bn_eq_slash(t64953_ar, t948_g)
end, l64891_les)
                                        l64955_les0 = getfield((t64954_lv), 1)
                                        l64956_les1 = getfield((t64954_lv), 2)
                                        t64960_lv = t653_g((t64957_a) -> begin
    @nospecialize t64957_a
                                            l64958_e = getfield((t64957_a), 1)
                                            t64959_ar = t1294_g(l64958_e, l64926_v, t948_g)
    return bn_eq_slash(t64959_ar, t948_g)
end, l64892_lts)
                                        l64961_lts0 = getfield((t64960_lv), 1)
                                        l64962_lts1 = getfield((t64960_lv), 2)
                                        t64966_lv = t653_g((t64963_a) -> begin
    @nospecialize t64963_a
                                            l64964_e = getfield((t64963_a), 1)
                                            t64965_ar = t1294_g(l64964_e, l64926_v, t948_g)
    return bn_gt_slash(t64965_ar, t948_g)
end, l64956_les1)
                                        l64967_lesp = getfield((t64966_lv), 1)
                                        l64968_lesn = getfield((t64966_lv), 2)
                                        t64972_lv = t653_g((t64969_a) -> begin
    @nospecialize t64969_a
                                            l64970_e = getfield((t64969_a), 1)
                                            t64971_ar = t1294_g(l64970_e, l64926_v, t948_g)
    return bn_gt_slash(t64971_ar, t948_g)
end, l64962_lts1)
                                        l64973_ltsp = getfield((t64972_lv), 1)
                                        l64974_ltsn = getfield((t64972_lv), 2)
                                        l64977_les_ = t450_g((t64975_a) -> begin
    @nospecialize t64975_a
                                            t64976_ar = ((l64950_addup))(t64975_a)
    return (((t450_g))(t64976_ar))(l64967_lesp)
end, l64968_lesn, l64955_les0)
                                        t64981_ar = t450_g((t64978_a) -> begin
    @nospecialize t64978_a
                                            t64979_ar = ml_append_list(l64968_lesn, l64974_ltsn)
                                            t64980_ar = ((l64950_addup))(t64978_a)
    return (((t450_g))(t64980_ar))(t64979_ar)
end, l64973_ltsp, l64961_lts0)
                                        l64985_lts_ = t450_g((t64982_a) -> begin
    @nospecialize t64982_a
                                            t64983_ar = ml_append_list(l64967_lesp, l64973_ltsp)
                                            t64984_ar = ((l64950_addup))(t64982_a)
    return (((t450_g))(t64984_ar))(t64983_ar)
end, l64974_ltsn, t64981_ar)
                                        t64986_ar = t796_g(t64889_a, PCons(l64926_v, NIL))
                                        t64903_ifr = (((t64888_cell[]))(t64986_ar))((l64977_les_, l64985_lts_))
                                    end
                                    t64898_tryr = t64903_ifr
                                    t64899_tryd = true
                                end
                            end
                            if !t64899_tryd; rethrow(); end
                        end
                        t64893_tryr = t64898_tryr
                        t64894_tryd = true
                    end
                end
                if !t64894_tryd; rethrow(); end
            end
    return t64893_tryr
end
end
    t64987_cell = MLRef(nothing)
    t64987_cell[] = (t64988_a) -> begin
    @nospecialize t64988_a
        l64989_eqs = getfield((t64988_a), 1)
        l64990_les = getfield((t64988_a), 2)
        l64991_lts = getfield((t64988_a), 3)
        t64992_tryr = nothing
        try
            t64995_ar = ((l64887_contradictory))((t64994_a) -> begin
    @nospecialize t64994_a
    return bn_eq_slash(t64994_a, t948_g)
end)
            t64992_tryr = t684_g(t64995_ar, l64989_eqs)
        catch t64996_exn
            if !(t64996_exn isa MLException); rethrow(); end
            t64993_tryd = false
            if !t64993_tryd
                if ((t64996_exn) isa HolError)
                    t64997_scrut = l64989_eqs
                    t64998_m = nothing
                    t64999_md = false
                    if !t64999_md
                        if ((t64997_scrut) isa PNil)
                            t65000_ar = ml_append_list(l64990_les, l64991_lts)
                            t65001_ar = (((t301_g))(t783_g))(t1244_g)
                            t65002_ar = (((t301_g))(t65001_ar))(ml_fst)
                            t65003_ar = t450_g(t65002_ar, t65000_ar, NIL)
                            l65004_vars = t796_g(t65003_ar, PCons(l64873_one_tm, NIL))
                            t64998_m = (((t64888_cell[]))(l65004_vars))((l64990_les, l64991_lts))
                            t64999_md = true
                        end
                    end
                    if !t64999_md
                        l65006_e = nothing
                        l65007_p = nothing
                        l65005_es = nothing
                        if ((t64997_scrut) isa PCons)
                            l65006_e = getfield((getfield((t64997_scrut), :head)), 1)
                            l65007_p = getfield((getfield((t64997_scrut), :head)), 2)
                            l65005_es = getfield((t64997_scrut), :tail)
                            t65008_ifr = nothing
                            if (t1153_g(l65006_e))
                                t65008_ifr = ((t64987_cell[]))((l65005_es, l64990_les, l64991_lts))
                            else
                                t65009_ar = (((t1311_g))(l64873_one_tm))(l65006_e)
                                t65010_lv = t1548_g(t65009_ar)
                                l65011_x = getfield((t65010_lv), 1)
                                l65012_c = getfield((t65010_lv), 2)
                                l65032_xform = (t65013_a) -> begin
    @nospecialize t65013_a
                                    l65016_inp = t65013_a
                                    l65014_t = getfield((t65013_a), 1)
                                    l65015_q = getfield((t65013_a), 2)
                                    l65017_d = t1294_g(l65014_t, l65011_x, t948_g)
                                    t65018_ifr = nothing
                                    if (bn_eq_slash(l65017_d, t948_g))
                                        t65018_ifr = l65016_inp
                                    else
                                        t65019_ar = bn_abs_num(l65012_c)
                                        t65020_ar = bn_minus_num(l65017_d)
                                        t65021_ar = bn_mul_slash(t65020_ar, t65019_ar)
                                        l65022_k = bn_div_slash(t65021_ar, l65012_c)
                                        l65023_e_ = (((l64872_linear_cmul))(l65022_k))(l65006_e)
                                        t65024_ar = bn_abs_num(l65012_c)
                                        l65025_t_ = (((l64872_linear_cmul))(t65024_ar))(l65014_t)
                                        t65026_c = ((t63723_g))(l65022_k)
                                        l65027_p_ = _C250(t65026_c, l65007_p)
                                        t65028_c = bn_abs_num(l65012_c)
                                        t65029_c = _C248(t65028_c)
                                        l65030_q_ = _C252(t65029_c, l65015_q)
                                        t65031_tp = (((l64869_linear_add))(l65023_e_))(l65025_t_)
                                        t65018_ifr = (t65031_tp, _C251(l65027_p_, l65030_q_))
                                    end
    return t65018_ifr
end
                                t65033_tp = (((t339_g))(l65032_xform))(l64991_lts)
                                t65034_tp = (((t339_g))(l65032_xform))(l64990_les)
                                t65035_tp = (((t339_g))(l65032_xform))(l65005_es)
                                t65036_ar = (t65035_tp, t65034_tp, t65033_tp)
                                t65008_ifr = ((t64987_cell[]))(t65036_ar)
                            end
                            t64998_m = t65008_ifr
                            t64999_md = true
                        end
                    end
                    if !t64999_md
                        throw(Match_failure("realarith.ml", 445, 4))
                    end
                    t64992_tryr = t64998_m
                    t64993_tryd = true
                end
            end
            if !t64993_tryd; rethrow(); end
        end
    return t64992_tryr
end
    t65037_cell = MLRef(nothing)
    t65037_cell[] = (t65038_a) -> begin
    @nospecialize t65038_a
        return (t65039_a) -> begin
    @nospecialize t65039_a
            return (t65040_a) -> begin
    @nospecialize t65040_a
                t65041_scrut = t65039_a
                t65042_m = nothing
                t65043_md = false
                if !t65043_md
                    l65044_p1 = nothing
                    l65045_p2 = nothing
                    if ((t65041_scrut) isa _C251)
                        l65044_p1 = getfield((t65041_scrut), :f1)
                        l65045_p2 = getfield((t65041_scrut), :f2)
                        t65046_ar = ((((t65037_cell[]))(t65038_a))(l65045_p2))(t65040_a)
                        t65042_m = ((((t65037_cell[]))(t65038_a))(l65044_p1))(t65046_ar)
                        t65043_md = true
                    end
                end
                if !t65043_md
                    l65047_d = nothing
                    l65048_p = nothing
                    if (((t65041_scrut) isa _C252) && ((getfield((t65041_scrut), :f1)) isa _C248))
                        l65047_d = getfield((getfield((t65041_scrut), :f1)), :f1)
                        l65048_p = getfield((t65041_scrut), :f2)
                        t65049_ar = bn_mul_slash(t65038_a, l65047_d)
                        t65042_m = ((((t65037_cell[]))(t65049_ar))(l65048_p))(t65040_a)
                        t65043_md = true
                    end
                end
                if !t65043_md
                    l65050_t = nothing
                    l65051_p = nothing
                    if ((t65041_scrut) isa _C250)
                        l65050_t = getfield((t65041_scrut), :f1)
                        l65051_p = getfield((t65041_scrut), :f2)
                        t65052_ar = t63710_g(l65050_t)
                        t65053_ar = bn_mul_slash(t65038_a, t65052_ar)
                        t65042_m = ((((t65037_cell[]))(t65053_ar))(l65051_p))(t65040_a)
                        t65043_md = true
                    end
                end
                if !t65043_md
                    t65054_ar = t1294_g(t65040_a, t65039_a, t948_g)
                    t65055_ar = bn_add_slash(t65038_a, t65054_ar)
                    t65042_m = ((((t1541_g))(t65039_a))(t65055_ar))(t65040_a)
                    t65043_md = true
                end
                if !t65043_md
                    throw(Match_failure("realarith.ml", 466, 4))
                end
    return t65042_m
end
end
end
    l65075_combination = (t65056_a) -> begin
    @nospecialize t65056_a
        l65065_scale = (t65057_a) -> begin
    @nospecialize t65057_a
            l65058_p = getfield((t65057_a), 1)
            l65059_c = getfield((t65057_a), 2)
            t65060_ifr = nothing
            if (bn_eq_slash(l65059_c, t949_g))
                t65060_ifr = l65058_p
            else
                t65061_scrut = l65058_p
                t65062_m = nothing
                t65063_md = false
                if !t65063_md
                    if ((t65061_scrut) isa _C243)
                        t65064_c = ((t63723_g))(l65059_c)
                        t65062_m = _C250(t65064_c, l65058_p)
                        t65063_md = true
                    end
                end
                if !t65063_md
                    t65062_m = _C252(_C248(l65059_c), l65058_p)
                    t65063_md = true
                end
                if !t65063_md
                    throw(Match_failure("realarith.ml", 474, 6))
                end
                t65060_ifr = t65062_m
            end
    return t65060_ifr
end
        t65066_ar = ((((t65037_cell[]))(t949_g))(t65056_a))(t1152_g)
        t65067_ar = t1238_g(t65066_ar)
        t65071_ar = t640_g((t65068_a) -> begin
    @nospecialize t65068_a
            l65069_p = getfield((t65068_a), 1)
            l65070_c = getfield((t65068_a), 2)
    return bn_neq_slash(l65070_c, t948_g)
end, t65067_ar)
        t65072_ar = (((t339_g))(l65065_scale))(t65071_ar)
    return t476_g((t65073_a) -> begin
    @nospecialize t65073_a
            return (t65074_a) -> begin
    @nospecialize t65074_a
    return _C251(t65073_a, t65074_a)
end
end, t65072_ar)
end
    l65102_linear_prover = (t65076_a) -> begin
    @nospecialize t65076_a
        l65077_eq = getfield((t65076_a), 1)
        l65078_le = getfield((t65076_a), 2)
        l65079_lt = getfield((t65076_a), 3)
        t65080_ar = ((t632_g))(l65077_eq)
        t65081_ar = ml_isub(t65080_ar, 1)
        t65082_ar = t584_g(0, t65081_ar)
        l65085_eqs = t384_g((t65083_a) -> begin
    @nospecialize t65083_a
            return (t65084_a) -> begin
    @nospecialize t65084_a
    return (t65083_a, _C243(t65084_a))
end
end, l65077_eq, t65082_ar)
        t65086_ar = ((t632_g))(l65078_le)
        t65087_ar = ml_isub(t65086_ar, 1)
        t65088_ar = t584_g(0, t65087_ar)
        l65091_les = t384_g((t65089_a) -> begin
    @nospecialize t65089_a
            return (t65090_a) -> begin
    @nospecialize t65090_a
    return (t65089_a, _C244(t65090_a))
end
end, l65078_le, t65088_ar)
        t65092_ar = ((t632_g))(l65079_lt)
        t65093_ar = ml_isub(t65092_ar, 1)
        t65094_ar = t584_g(0, t65093_ar)
        l65097_lts = t384_g((t65095_a) -> begin
    @nospecialize t65095_a
            return (t65096_a) -> begin
    @nospecialize t65096_a
    return (t65095_a, _C245(t65096_a))
end
end, l65079_lt, t65094_ar)
        t65098_lv = ((t64987_cell[]))((l65085_eqs, l65091_les, l65097_lts))
        l65099_e = getfield((t65098_lv), 1)
        l65100_prf = getfield((t65098_lv), 2)
        t65101_tp = ((l65075_combination))(l65100_prf)
    return (l65099_e, t65101_tp)
end
    l65103_one_tm = t5809_g("&1")
    l65104_zero_tm = t5809_g("&0")
    l65105_add_tm = t5809_g("(+):real->real->real")
    l65106_mul_tm = t5809_g("(*):real->real->real")
    t65107_cell = MLRef(nothing)
    t65107_cell[] = (t65108_a) -> begin
    @nospecialize t65108_a
        t65109_ifr = nothing
        if (ml_eq(t65108_a, l65104_zero_tm))
            t65109_ifr = t1152_g
        else
            t65110_ar = is_comb(t65108_a)
            t65111_ifr = nothing
            if (ml_not(t65110_ar))
                t65112_ar = bn_num_of_int(1)
                t65111_ifr = t1543_g(t65108_a, t65112_ar)
            else
                t65113_ifr = nothing
                if (t63694_g(t65108_a))
                    t65114_ar = t63710_g(t65108_a)
                    t65113_ifr = t1543_g(l65103_one_tm, t65114_ar)
                else
                    t65115_lv = dest_comb(t65108_a)
                    l65116_lop = getfield((t65115_lv), 1)
                    l65117_r = getfield((t65115_lv), 2)
                    t65118_ar = is_comb(l65116_lop)
                    t65119_ifr = nothing
                    if (ml_not(t65118_ar))
                        t65120_ar = bn_num_of_int(1)
                        t65119_ifr = t1543_g(t65108_a, t65120_ar)
                    else
                        t65121_lv = dest_comb(l65116_lop)
                        l65122_op = getfield((t65121_lv), 1)
                        l65123_l = getfield((t65121_lv), 2)
                        t65124_ifr = nothing
                        if (ml_eq(l65122_op, l65105_add_tm))
                            t65125_ar = ((t65107_cell[]))(l65117_r)
                            t65126_ar = ((t65107_cell[]))(l65123_l)
                            t65124_ifr = (((l64869_linear_add))(t65126_ar))(t65125_ar)
                        else
                            t65127_bl = ml_eq(l65122_op, l65106_mul_tm)
                            t65128_br = false
                            if t65127_bl
                                t65128_br = t63694_g(l65123_l)
                            end
                            t65129_ifr = nothing
                            if (t65128_br)
                                t65130_ar = t63710_g(l65123_l)
                                t65129_ifr = t1543_g(l65117_r, t65130_ar)
                            else
                                t65131_ar = bn_num_of_int(1)
                                t65129_ifr = t1543_g(t65108_a, t65131_ar)
                            end
                            t65124_ifr = t65129_ifr
                        end
                        t65119_ifr = t65124_ifr
                    end
                    t65113_ifr = t65119_ifr
                end
                t65111_ifr = t65113_ifr
            end
            t65109_ifr = t65111_ifr
        end
    return t65109_ifr
end
    l65132_lin_of_hol = t65107_cell[]
    l65139_is_alien = (t65133_a) -> begin
    @nospecialize t65133_a
        t65134_scrut = t65133_a
        t65135_m = nothing
        t65136_md = false
        if !t65136_md
            l65137_n = nothing
            if (((t65134_scrut) isa Application) && (((getfield((t65134_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t65134_scrut), :fn)), :name)), "real_of_num"))))
                l65137_n = getfield((t65134_scrut), :arg)
                t65138_ar = ((t43361_g))(l65137_n)
                if (ml_not(t65138_ar))
                    t65135_m = true
                    t65136_md = true
                end
            end
        end
        if !t65136_md
            t65135_m = false
            t65136_md = true
        end
        if !t65136_md
            throw(Match_failure("realarith.ml", 504, 4))
        end
    return t65135_m
end
    l65144_is_suc_alien = (t65140_a) -> begin
    @nospecialize t65140_a
        t65141_scrut = t65140_a
        t65142_m = nothing
        t65143_md = false
        if !t65143_md
            if (((t65141_scrut) isa Application) && ((((getfield((t65141_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t65141_scrut), :fn)), :name)), "real_of_num"))) && (((getfield((t65141_scrut), :arg)) isa Application) && (((getfield((getfield((t65141_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t65141_scrut), :arg)), :fn)), :name)), "SUC"))))))
                t65142_m = true
                t65143_md = true
            end
        end
        if !t65143_md
            t65142_m = false
            t65143_md = true
        end
        if !t65143_md
            throw(Match_failure("realarith.ml", 508, 4))
        end
    return t65142_m
end
    l65150_dest_suc_alien = (t65145_a) -> begin
    @nospecialize t65145_a
        t65146_scrut = t65145_a
        t65147_m = nothing
        t65148_md = false
        if !t65148_md
            l65149_n = nothing
            if (((t65146_scrut) isa Application) && ((((getfield((t65146_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t65146_scrut), :fn)), :name)), "real_of_num"))) && (((getfield((t65146_scrut), :arg)) isa Application) && (((getfield((getfield((t65146_scrut), :arg)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t65146_scrut), :arg)), :fn)), :name)), "SUC"))))))
                l65149_n = getfield((getfield((t65146_scrut), :arg)), :arg)
                t65147_m = l65149_n
                t65148_md = true
            end
        end
        if !t65148_md
            t65147_m = ml_failwith("")
            t65148_md = true
        end
        if !t65148_md
            throw(Match_failure("realarith.ml", 512, 4))
        end
    return t65147_m
end
    l65151_n_tm = t5809_g("n:num")
    t65152_ar = (((t6794_g))(l65151_n_tm))(t64504_g)
    t65153_c = ((t6377_g))(t63120_g)
    t65154_ar = PCons(t65153_c, NIL)
    l65155_pth = (((t11270_g))(t65154_ar))(t65152_ar)
    t65156_ar = (((t6794_g))(l65151_n_tm))(t64512_g)
    t65157_c = ((t6377_g))(t63122_g)
    t65158_ar = PCons(t65157_c, NIL)
    l65159_pth_suc = (((t11270_g))(t65158_ar))(t65156_ar)
    (t65160_a) -> begin
    @nospecialize t65160_a
        return (t65161_a) -> begin
    @nospecialize t65161_a
            l65162_eq = getfield((t65161_a), 1)
            l65163_le = getfield((t65161_a), 2)
            l65164_lt = getfield((t65161_a), 3)
            t65165_ar = (((t301_g))(l65132_lin_of_hol))(t5817_g)
            t65166_ar = (((t301_g))(t65165_ar))(concl)
            l65167_eq_pols = (((t339_g))(t65166_ar))(l65162_eq)
            t65168_ar = (((t301_g))(l65132_lin_of_hol))(t5817_g)
            t65169_ar = (((t301_g))(t65168_ar))(concl)
            l65170_le_pols = (((t339_g))(t65169_ar))(l65163_le)
            t65171_ar = (((t301_g))(l65132_lin_of_hol))(t5817_g)
            t65172_ar = (((t301_g))(t65171_ar))(concl)
            l65173_lt_pols = (((t339_g))(t65172_ar))(l65164_lt)
            t65174_ar = ml_append_list(l65170_le_pols, l65173_lt_pols)
            t65175_ar = ml_append_list(l65167_eq_pols, t65174_ar)
            t65176_ar = (((t301_g))(t783_g))(t1244_g)
            t65177_ar = t450_g(t65176_ar, t65175_ar, NIL)
            l65178_all_aliens = t640_g(l65139_is_alien, t65177_ar)
            t65179_lv = t653_g(l65144_is_suc_alien, l65178_all_aliens)
            l65180_suc_aliens = getfield((t65179_lv), 1)
            l65181_aliens = getfield((t65179_lv), 2)
            t65184_ar = (((t339_g))((t65182_a) -> begin
    @nospecialize t65182_a
                t65183_ar = bn_num_of_int(1)
    return t1543_g(t65182_a, t65183_ar)
end))(l65181_aliens)
            l65185_le_pols_ = ml_append_list(l65170_le_pols, t65184_ar)
            t65188_ar = (((t339_g))((t65186_a) -> begin
    @nospecialize t65186_a
                t65187_ar = bn_num_of_int(1)
    return t1543_g(t65186_a, t65187_ar)
end))(l65180_suc_aliens)
            l65189_lt_pols_ = ml_append_list(l65173_lt_pols, t65188_ar)
            t65190_lv = ((l65102_linear_prover))((l65167_eq_pols, l65185_le_pols_, l65189_lt_pols_))
            l65191_proof = getfield((t65190_lv), 2)
            t65196_ar = (((t339_g))((t65192_a) -> begin
    @nospecialize t65192_a
                t65193_tp = rand(t65192_a)
                t65194_c = (t65193_tp, l65151_n_tm)
                t65195_ar = PCons(t65194_c, NIL)
    return INST(t65195_ar, l65155_pth)
end))(l65181_aliens)
            l65197_le_ = ml_append_list(l65163_le, t65196_ar)
            t65202_ar = (((t339_g))((t65198_a) -> begin
    @nospecialize t65198_a
                t65199_tp = ((l65150_dest_suc_alien))(t65198_a)
                t65200_c = (t65199_tp, l65151_n_tm)
                t65201_ar = PCons(t65200_c, NIL)
    return INST(t65201_ar, l65159_pth_suc)
end))(l65180_suc_aliens)
            l65203_lt_ = ml_append_list(l65164_lt, t65202_ar)
    return (((t65160_a))((l65162_eq, l65197_le_, l65203_lt_)))(l65191_proof)
end
end
end
# source realarith.ml:536:1679614
const t65204_g = let
    t65205_lv = (((((t50662_g))(t64490_g))(t64500_g))((t63661_g, t64081_g, t64057_g, t64235_g)))(ml_curried(ml_lt, 2))
    l65206_REAL_POLY_NEG_CONV = getfield((t65205_lv), 1)
    l65207_REAL_POLY_ADD_CONV = getfield((t65205_lv), 2)
    l65208_REAL_POLY_SUB_CONV = getfield((t65205_lv), 3)
    l65209_REAL_POLY_MUL_CONV = getfield((t65205_lv), 4)
    l65210_REAL_POLY_POW_CONV = getfield((t65205_lv), 5)
    l65211_REAL_POLY_CONV = getfield((t65205_lv), 6)
    t65212_tp = ((t284_g))(t5916_g)
    t65214_ar = (t63682_g, t64051_g, t64049_g, t64050_g, l65211_REAL_POLY_CONV, l65206_REAL_POLY_NEG_CONV, l65207_REAL_POLY_ADD_CONV, l65209_REAL_POLY_MUL_CONV, t5916_g, (t65213_a) -> begin
    @nospecialize t65213_a
    return ml_failwith("")
end, t65212_tp, t64867_g)
    l65215_rule = ((t64516_g))(t65214_ar)
    l65216_deabs_conv = t11253_g(PCons(t63124_g, PCons(t63130_g, PCons(t63132_g, NIL))))
    (t65217_a) -> begin
    @nospecialize t65217_a
        l65218_th1 = ((l65216_deabs_conv))(t65217_a)
        t65219_ar = concl(l65218_th1)
        t65220_ar = rand(t65219_ar)
        t65221_ar = ((l65215_rule))(t65220_ar)
        t65222_ar = t5870_g(l65218_th1)
    return EQ_MP(t65222_ar, t65221_ar)
end
end
# source realarith.ml:559:1680639
const t65223_g = let
    t65224_ar = t5809_g("(--(&1) * abs(x) >= r <=>\n       --(&1) * x >= r /\\ &1 * x >= r) /\\\n      (--(&1) * abs(x) + a >= r <=>\n       a + --(&1) * x >= r /\\ a + &1 * x >= r) /\\\n      (a + --(&1) * abs(x) >= r <=>\n       a + --(&1) * x >= r /\\ a + &1 * x >= r) /\\\n      (a + --(&1) * abs(x) + b >= r <=>\n       a + --(&1) * x + b >= r /\\ a + &1 * x + b >= r) /\\\n      (a + b + --(&1) * abs(x) >= r <=>\n       a + b + --(&1) * x >= r /\\ a + b + &1 * x >= r) /\\\n      (a + b + --(&1) * abs(x) + c >= r <=>\n       a + b + --(&1) * x + c >= r /\\ a + b + &1 * x + c >= r) /\\\n      (--(&1) * max x y >= r <=>\n       --(&1) * x >= r /\\ --(&1) * y >= r) /\\\n      (--(&1) * max x y + a >= r <=>\n       a + --(&1) * x >= r /\\ a + --(&1) * y >= r) /\\\n      (a + --(&1) * max x y >= r <=>\n       a + --(&1) * x >= r /\\ a + --(&1) * y >= r) /\\\n      (a + --(&1) * max x y + b >= r <=>\n       a + --(&1) * x + b >= r /\\ a + --(&1) * y  + b >= r) /\\\n      (a + b + --(&1) * max x y >= r <=>\n       a + b + --(&1) * x >= r /\\ a + b + --(&1) * y >= r) /\\\n      (a + b + --(&1) * max x y + c >= r <=>\n       a + b + --(&1) * x + c >= r /\\ a + b + --(&1) * y  + c >= r) /\\\n      (&1 * min x y >= r <=>\n       &1 * x >= r /\\ &1 * y >= r) /\\\n      (&1 * min x y + a >= r <=>\n       a + &1 * x >= r /\\ a + &1 * y >= r) /\\\n      (a + &1 * min x y >= r <=>\n       a + &1 * x >= r /\\ a + &1 * y >= r) /\\\n      (a + &1 * min x y + b >= r <=>\n       a + &1 * x + b >= r /\\ a + &1 * y  + b >= r) /\\\n      (a + b + &1 * min x y >= r <=>\n       a + b + &1 * x >= r /\\ a + b + &1 * y >= r) /\\\n      (a + b + &1 * min x y + c >= r <=>\n       a + b + &1 * x + c >= r /\\ a + b + &1 * y  + c >= r) /\\\n      (min x y >= r <=>\n        x >= r /\\  y >= r) /\\\n      (min x y + a >= r <=>\n       a + x >= r /\\ a + y >= r) /\\\n      (a + min x y >= r <=>\n       a + x >= r /\\ a + y >= r) /\\\n      (a + min x y + b >= r <=>\n       a + x + b >= r /\\ a + y  + b >= r) /\\\n      (a + b + min x y >= r <=>\n       a + b + x >= r /\\ a + b + y >= r) /\\\n      (a + b + min x y + c >= r <=>\n       a + b + x + c >= r /\\ a + b + y + c >= r) /\\\n      (--(&1) * abs(x) > r <=>\n       --(&1) * x > r /\\ &1 * x > r) /\\\n      (--(&1) * abs(x) + a > r <=>\n       a + --(&1) * x > r /\\ a + &1 * x > r) /\\\n      (a + --(&1) * abs(x) > r <=>\n       a + --(&1) * x > r /\\ a + &1 * x > r) /\\\n      (a + --(&1) * abs(x) + b > r <=>\n       a + --(&1) * x + b > r /\\ a + &1 * x + b > r) /\\\n      (a + b + --(&1) * abs(x) > r <=>\n       a + b + --(&1) * x > r /\\ a + b + &1 * x > r) /\\\n      (a + b + --(&1) * abs(x) + c > r <=>\n       a + b + --(&1) * x + c > r /\\ a + b + &1 * x + c > r) /\\\n      (--(&1) * max x y > r <=>\n       --(&1) * x > r /\\ --(&1) * y > r) /\\\n      (--(&1) * max x y + a > r <=>\n       a + --(&1) * x > r /\\ a + --(&1) * y > r) /\\\n      (a + --(&1) * max x y > r <=>\n       a + --(&1) * x > r /\\ a + --(&1) * y > r) /\\\n      (a + --(&1) * max x y + b > r <=>\n       a + --(&1) * x + b > r /\\ a + --(&1) * y  + b > r) /\\\n      (a + b + --(&1) * max x y > r <=>\n       a + b + --(&1) * x > r /\\ a + b + --(&1) * y > r) /\\\n      (a + b + --(&1) * max x y + c > r <=>\n       a + b + --(&1) * x + c > r /\\ a + b + --(&1) * y  + c > r) /\\\n      (min x y > r <=>\n        x > r /\\  y > r) /\\\n      (min x y + a > r <=>\n       a + x > r /\\ a + y > r) /\\\n      (a + min x y > r <=>\n       a + x > r /\\ a + y > r) /\\\n      (a + min x y + b > r <=>\n       a + x + b > r /\\ a + y  + b > r) /\\\n      (a + b + min x y > r <=>\n       a + b + x > r /\\ a + b + y > r) /\\\n      (a + b + min x y + c > r <=>\n       a + b + x + c > r /\\ a + b + y + c > r)")
    t65225_c = t1019_g(t65204_g, t65224_ar)
    t65226_ar = PCons(t65225_c, NIL)
    l65227_ABSMAXMIN_ELIM_CONV1 = t11246_g(t282_g, t65226_ar)
    t65228_ar = ((t11330_g))(PCons(t63118_g, NIL))
    t65229_ar = t11320_g(PCons(t63124_g, PCons(t63122_g, PCons(t63120_g, NIL))))
    t65230_ar = (((t8548_g))(t65229_ar))(t14101_g)
    t65231_tp = (((t8548_g))(t65230_ar))(t65228_ar)
    t65232_tp = t5809_g("P(abs x) <=> (x >= &0 /\\ P x) \\/ (&0 > x /\\ P (--x))")
    t65233_ar = (t65232_tp, t65231_tp)
    l65234_pth_abs = t9927_g(t65233_ar)
    t65235_ar = ((t11330_g))(PCons(t63118_g, NIL))
    t65236_ar = t11320_g(PCons(t63130_g, PCons(t63122_g, PCons(t63120_g, NIL))))
    t65237_ar = (((t8548_g))(t65236_ar))(t14101_g)
    t65238_tp = (((t8548_g))(t65237_ar))(t65235_ar)
    t65239_tp = t5809_g("P(max x y) <=> (y >= x /\\ P y) \\/ (x > y /\\ P x)")
    t65240_ar = (t65239_tp, t65238_tp)
    l65241_pth_max = t9927_g(t65240_ar)
    t65242_ar = ((t11330_g))(PCons(t63118_g, NIL))
    t65243_ar = t11320_g(PCons(t63132_g, PCons(t63122_g, PCons(t63120_g, NIL))))
    t65244_ar = (((t8548_g))(t65243_ar))(t14101_g)
    t65245_tp = (((t8548_g))(t65244_ar))(t65242_ar)
    t65246_tp = t5809_g("P(min x y) <=> (y >= x /\\ P x) \\/ (x > y /\\ P y)")
    t65247_ar = (t65246_tp, t65245_tp)
    l65248_pth_min = t9927_g(t65247_ar)
    l65249_abs_tm = t5809_g("real_abs")
    l65250_p_tm = t5809_g("P:real->bool")
    l65251_x_tm = t5809_g("x:real")
    l65252_y_tm = t5809_g("y:real")
    t65253_ar = t5809_g("real_max")
    l65254_is_max = ((t2106_g))(t65253_ar)
    t65255_ar = t5809_g("real_min")
    l65256_is_min = ((t2106_g))(t65255_ar)
    l65261_is_abs = (t65257_a) -> begin
    @nospecialize t65257_a
        t65258_bl = is_comb(t65257_a)
        t65259_br = false
        if t65258_bl
            t65260_ar = rator(t65257_a)
            t65259_br = ml_eq(t65260_ar, l65249_abs_tm)
        end
    return t65259_br
end
    t65307_lv = ((t65262_a) -> begin
    @nospecialize t65262_a
    return t2046_g((t65263_a) -> begin
    @nospecialize t65263_a
            t65264_bl = ((l65261_is_abs))(t65263_a)
            t65265_br = true
            if !(t65264_bl)
                t65266_bl = ((l65254_is_max))(t65263_a)
                t65267_br = true
                if !(t65266_bl)
                    t65267_br = ((l65256_is_min))(t65263_a)
                end
                t65265_br = t65267_br
            end
            t65268_bl = t65265_br
            t65269_br = false
            if t65268_bl
                t65269_br = t2027_g(t65263_a, t65262_a)
            end
    return t65269_br
end, t65262_a)
end, (t65270_a) -> begin
    @nospecialize t65270_a
        return (t65271_a) -> begin
    @nospecialize t65271_a
            t65272_tp = type_of(t65270_a)
            t65273_tp = ((t1690_g))(PCons(t65271_a, NIL))
            t65274_ar = (t65273_tp, t65272_tp)
            l65275_v = t1683_g(t65274_ar)
            t65276_tp = (((t1894_g))(PCons((l65275_v, t65270_a), NIL)))(t65271_a)
            t65277_ar = (l65275_v, t65276_tp)
            t65278_tp = mk_abs(t65277_ar)
            t65279_ar = (t65278_tp, t65270_a)
            t65280_ar = mk_comb(t65279_ar)
            t65281_ar = t5839_g(t65280_ar)
            l65282_th0 = t5870_g(t65281_ar)
            t65283_ar = concl(l65282_th0)
            t65284_ar = rand(t65283_ar)
            t65285_lv = dest_comb(t65284_ar)
            l65286_p = getfield((t65285_lv), 1)
            l65287_ax = getfield((t65285_lv), 2)
            t65288_ifr = nothing
            if (((l65261_is_abs))(t65270_a))
                t65289_tp = rand(l65287_ax)
                t65290_c = (t65289_tp, l65251_x_tm)
                t65291_c = PCons(t65290_c, NIL)
                t65292_ar = PCons((l65286_p, l65250_p_tm), t65291_c)
                t65288_ifr = INST(t65292_ar, l65234_pth_abs)
            else
                t65293_ifr = nothing
                if (((l65254_is_max))(t65270_a))
                    t65293_ifr = l65241_pth_max
                else
                    t65293_ifr = l65248_pth_min
                end
                t65294_ar = t65293_ifr
                t65295_tp = rand(l65287_ax)
                t65296_c = (t65295_tp, l65252_y_tm)
                t65297_c = PCons(t65296_c, NIL)
                t65298_tp = ((t5817_g))(l65287_ax)
                t65299_c = (t65298_tp, l65251_x_tm)
                t65300_c = PCons(t65299_c, t65297_c)
                t65301_ar = PCons((l65286_p, l65250_p_tm), t65300_c)
                t65288_ifr = INST(t65301_ar, t65294_ar)
            end
            l65302_th1 = t65288_ifr
            t65303_ar = TRANS(l65282_th0, l65302_th1)
            t65304_ar = ((t5977_g))(t5839_g)
            t65305_ar = ((t6067_g))(t65304_ar)
            t65306_ar = ((t5977_g))(t65305_ar)
    return t6333_g(t65306_ar, t65303_ar)
end
end)
    l65308_ABSMAXMIN_TERM = getfield((t65307_lv), 1)
    l65309_ABSMAXMIN_ELIM_CONV2 = getfield((t65307_lv), 2)
    (t65310_a) -> begin
    @nospecialize t65310_a
        l65311_mkconst = getfield((t65310_a), 1)
        l65312_EQ = getfield((t65310_a), 2)
        l65313_GE = getfield((t65310_a), 3)
        l65314_GT = getfield((t65310_a), 4)
        l65315_NORM = getfield((t65310_a), 5)
        l65316_NEG = getfield((t65310_a), 6)
        l65317_ADD = getfield((t65310_a), 7)
        l65318_MUL = getfield((t65310_a), 8)
        l65319_PROVER = getfield((t65310_a), 9)
    return ((t64516_g))((l65311_mkconst, l65312_EQ, l65313_GE, l65314_GT, l65315_NORM, l65316_NEG, l65317_ADD, l65318_MUL, l65227_ABSMAXMIN_ELIM_CONV1, l65308_ABSMAXMIN_TERM, l65309_ABSMAXMIN_ELIM_CONV2, l65319_PROVER))
end
end
# source realarith.ml:690:1686413
const t65320_g = let
    t65321_lv = (((((t50662_g))(t64490_g))(t64500_g))((t63661_g, t64081_g, t64057_g, t64235_g)))(ml_curried(ml_lt, 2))
    l65322_REAL_POLY_NEG_CONV = getfield((t65321_lv), 1)
    l65323_REAL_POLY_ADD_CONV = getfield((t65321_lv), 2)
    l65324_REAL_POLY_SUB_CONV = getfield((t65321_lv), 3)
    l65325_REAL_POLY_MUL_CONV = getfield((t65321_lv), 4)
    l65326_REAL_POLY_POW_CONV = getfield((t65321_lv), 5)
    l65327_REAL_POLY_CONV = getfield((t65321_lv), 6)
    ((t65223_g))((t63682_g, t64051_g, t64049_g, t64050_g, l65327_REAL_POLY_CONV, l65322_REAL_POLY_NEG_CONV, l65323_REAL_POLY_ADD_CONV, l65325_REAL_POLY_MUL_CONV, t64867_g))
end
# source realarith.ml:703:1686928
