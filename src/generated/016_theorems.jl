# Generated from HOL Light source `theorems.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source theorems.ml:17:333057
const t11452_g = let
    t11453_tp = (((t8548_g))(t9225_g))(t8893_g)
    t11454_tp = t5809_g("!x:A. x = x")
    t11455_ar = (t11454_tp, t11453_tp)
    t9927_g(t11455_ar)
end
# source theorems.ml:21:333122
const t11456_g = let
    t11457_ar = ((t6839_g))(t11452_g)
    t11458_ar = ((t6490_g))(t11457_ar)
    t11459_ar = ((t9342_g))(t11458_ar)
    t11460_tp = (((t8548_g))(t9225_g))(t11459_ar)
    t11461_tp = t5809_g("!x:A. (x = x) <=> T")
    t11462_ar = (t11461_tp, t11460_tp)
    t9927_g(t11462_ar)
end
# source theorems.ml:25:333236
const t11463_g = let
    t11464_ar = (((t301_g))(t8859_g))(t5870_g)
    t11465_ar = t9477_g(t11464_ar)
    t11466_ar = ((t8574_g))(t9225_g)
    t11467_tp = (((t8548_g))(t11466_ar))(t11465_ar)
    t11468_tp = t5809_g("!(x:A) y. (x = y) ==> (y = x)")
    t11469_ar = (t11468_tp, t11467_tp)
    t9927_g(t11469_ar)
end
# source theorems.ml:29:333345
const t11470_g = let
    t11471_ar = ((t9342_g))(t11463_g)
    t11472_ar = ((t8574_g))(t9225_g)
    t11473_ar = (((t8548_g))(t11472_ar))(t9062_g)
    t11474_tp = (((t8548_g))(t11473_ar))(t11471_ar)
    t11475_tp = t5809_g("!(x:A) y. (x = y) <=> (y = x)")
    t11476_ar = (t11475_tp, t11474_tp)
    t9927_g(t11476_ar)
end
# source theorems.ml:33:333464
const t11477_g = let
    t11478_ar = ((t11329_g))(NIL)
    t11479_ar = ((t8574_g))(t9550_g)
    t11480_ar = (((t8548_g))(t11479_ar))(t11478_ar)
    t11481_tp = (((t8548_g))(t11480_ar))(t8893_g)
    t11482_tp = t5809_g("!(x:A) y z. (x = y) /\\ (y = z) ==> (x = z)")
    t11483_ar = (t11482_tp, t11481_tp)
    t9927_g(t11483_ar)
end
# source theorems.ml:41:333839
function t11484_g(t11485_a)
    @nospecialize t11485_a
    t11486_ar = t11251_g(PCons(t11485_a, PCons(t11456_g, NIL)))
    return (((t301_g))(t6484_g))(t11486_ar)
end
# source theorems.ml:47:334151
const t11487_g = let
    t11488_ar = ((t8574_g))(t9225_g)
    t11489_ar = (((t8548_g))(t11488_ar))(t8989_g)
    t11490_tp = (((t8548_g))(t11489_ar))(t8893_g)
    t11491_tp = t5809_g("!(f:A->B) y. (\\x. (f:A->B) x) y = f y")
    t11492_ar = (t11491_tp, t11490_tp)
    t9927_g(t11492_ar)
end
# source theorems.ml:51:334264
const t11493_g = let
    t11494_ar = t11320_g(PCons(t11487_g, PCons(t11456_g, NIL)))
    t11495_ar = ((t8574_g))(t9225_g)
    t11496_tp = (((t8548_g))(t11495_ar))(t11494_ar)
    t11497_tp = t5809_g("!(t1:A) (t2:B). (\\x. t1) t2 = t1")
    t11498_ar = (t11497_tp, t11496_tp)
    t9927_g(t11498_ar)
end
# source theorems.ml:59:334625
const t11499_g = let
    t11500_tp = t5809_g("!t1 t2 t3. t1 /\\ t2 /\\ t3 <=> (t1 /\\ t2) /\\ t3")
    t11501_ar = (t11500_tp, t10103_g)
    t9927_g(t11501_ar)
end
# source theorems.ml:63:334716
const t11502_g = let
    t11503_tp = t5809_g("!t1 t2. t1 /\\ t2 <=> t2 /\\ t1")
    t11504_ar = (t11503_tp, t10103_g)
    t9927_g(t11504_ar)
end
# source theorems.ml:67:334788
const t11505_g = let
    t11506_tp = t5809_g("(p /\\ q <=> q /\\ p) /\\\n   ((p /\\ q) /\\ r <=> p /\\ (q /\\ r)) /\\\n   (p /\\ (q /\\ r) <=> q /\\ (p /\\ r)) /\\\n   (p /\\ p <=> p) /\\\n   (p /\\ (p /\\ q) <=> p /\\ q)")
    t11507_ar = (t11506_tp, t10103_g)
    t9927_g(t11507_ar)
end
# source theorems.ml:75:334984
const t11508_g = let
    t11509_tp = t5809_g("!t1 t2 t3. t1 \\/ t2 \\/ t3 <=> (t1 \\/ t2) \\/ t3")
    t11510_ar = (t11509_tp, t10103_g)
    t9927_g(t11510_ar)
end
# source theorems.ml:79:335075
const t11511_g = let
    t11512_tp = t5809_g("!t1 t2. t1 \\/ t2 <=> t2 \\/ t1")
    t11513_ar = (t11512_tp, t10103_g)
    t9927_g(t11513_ar)
end
# source theorems.ml:83:335147
const t11514_g = let
    t11515_tp = t5809_g("(p \\/ q <=> q \\/ p) /\\\n   ((p \\/ q) \\/ r <=> p \\/ (q \\/ r)) /\\\n   (p \\/ (q \\/ r) <=> q \\/ (p \\/ r)) /\\\n   (p \\/ p <=> p) /\\\n   (p \\/ (p \\/ q) <=> p \\/ q)")
    t11516_ar = (t11515_tp, t10103_g)
    t9927_g(t11516_ar)
end
# source theorems.ml:91:335343
const t11517_g = let
    t11518_tp = t5809_g("p /\\ q ==> r <=> p ==> q ==> r")
    t11519_ar = (t11518_tp, t10103_g)
    t9927_g(t11519_ar)
end
# source theorems.ml:95:335416
const t11520_g = let
    ((t6377_g))(t11517_g)
end
# source theorems.ml:97:335447
const t11521_g = let
    t11522_tp = t5809_g("p /\\ q ==> r <=> q ==> p ==> r")
    t11523_ar = (t11522_tp, t10103_g)
    t9927_g(t11523_ar)
end
# source theorems.ml:105:335765
const t11524_g = let
    t11525_tp = t5809_g("!p q r. p /\\ (q \\/ r) <=> p /\\ q \\/ p /\\ r")
    t11526_ar = (t11525_tp, t10103_g)
    t9927_g(t11526_ar)
end
# source theorems.ml:109:335857
const t11527_g = let
    t11528_tp = t5809_g("!p q r. (p \\/ q) /\\ r <=> p /\\ r \\/ q /\\ r")
    t11529_ar = (t11528_tp, t10103_g)
    t9927_g(t11529_ar)
end
# source theorems.ml:117:336191
const t11530_g = let
    t11531_tp = t5809_g("!t. (!x:A. t) = t")
    t11532_ar = (t11531_tp, t10103_g)
    t9927_g(t11532_ar)
end
# source theorems.ml:121:336254
const t11533_g = let
    t11534_tp = t5809_g("!t. (?x:A. t) = t")
    t11535_ar = (t11534_tp, t10103_g)
    t9927_g(t11535_ar)
end
# source theorems.ml:129:336558
const t11536_g = let
    t11537_ar = t5809_g("(a <=> b) ==> a ==> b")
    t10223_g(t11537_ar)
end
# source theorems.ml:135:336845
const t11538_g = let
    t11539_tp = t5809_g("!t. ((T <=> t) <=> t) /\\ ((t <=> T) <=> t) /\\\n       ((F <=> t) <=> ~t) /\\ ((t <=> F) <=> ~t)")
    t11540_ar = (t11539_tp, t10103_g)
    t9927_g(t11540_ar)
end
# source theorems.ml:140:336983
const t11541_g = let
    t11542_tp = t5809_g("(~T <=> F) /\\ (~F <=> T)")
    t11543_ar = (t11542_tp, t10103_g)
    t9927_g(t11543_ar)
end
# source theorems.ml:144:337058
const t11544_g = let
    t11545_tp = t5809_g("!t. (T /\\ t <=> t) /\\ (t /\\ T <=> t) /\\ (F /\\ t <=> F) /\\\n       (t /\\ F <=> F) /\\ (t /\\ t <=> t)")
    t11546_ar = (t11545_tp, t10103_g)
    t9927_g(t11546_ar)
end
# source theorems.ml:149:337201
const t11547_g = let
    t11548_tp = t5809_g("!t. (T \\/ t <=> T) /\\ (t \\/ T <=> T) /\\ (F \\/ t <=> t) /\\\n       (t \\/ F <=> t) /\\ (t \\/ t <=> t)")
    t11549_ar = (t11548_tp, t10103_g)
    t9927_g(t11549_ar)
end
# source theorems.ml:154:337343
const t11550_g = let
    t11551_tp = t5809_g("!t. (T ==> t <=> t) /\\ (t ==> T <=> T) /\\ (F ==> t <=> T) /\\\n       (t ==> t <=> T) /\\ (t ==> F <=> ~t)")
    t11552_ar = (t11551_tp, t10103_g)
    t9927_g(t11552_ar)
end
# source theorems.ml:159:337492
const t11553_evalres = let
    t11554_ar = ((t6839_g))(t11452_g)
    t11555_c = ((t6490_g))(t11554_ar)
    t11556_ar = PCons(t11555_c, PCons(t11550_g, NIL))
    t11557_tp = t11320_g(t11556_ar)
    t11558_tp = t5809_g("((x = x) ==> p) <=> p")
    t11559_ar = (t11558_tp, t11557_tp)
    l11560_IMP_EQ_CLAUSE = t9927_g(t11559_ar)
    t11561_c = l11560_IMP_EQ_CLAUSE
    t11562_c = PCons(t11561_c, NIL)
    t11563_c = PCons(t11487_g, t11562_c)
    t11564_c = PCons(t11533_g, t11563_c)
    t11565_c = PCons(t11530_g, t11564_c)
    t11566_c = PCons(t11550_g, t11565_c)
    t11567_c = PCons(t11547_g, t11566_c)
    t11568_c = PCons(t11544_g, t11567_c)
    t11569_c = PCons(t11541_g, t11568_c)
    t11570_c = PCons(t11538_g, t11569_c)
    t11571_ar = PCons(t11456_g, t11570_c)
    t11572_d = ((t11212_g))(t11571_ar)
    nothing
end
# source theorems.ml:174:337801
const t11573_evalres = let
    t11574_ar = t5809_g("(p <=> p') ==> (p' ==> (q <=> q')) ==> (p ==> q <=> p' ==> q')")
    t11575_c = t10223_g(t11574_ar)
    t11576_ar = PCons(t11575_c, NIL)
    t11577_d = ((t11230_g))(t11576_ar)
    nothing
end
# source theorems.ml:181:338139
const t11578_g = let
    t11579_ar = t11320_g(PCons(t7259_g, NIL))
    t11580_tp = (((t8548_g))(t9225_g))(t11579_ar)
    t11581_tp = t5809_g("!P. (?!x:A. P x) <=> (?x. P x) /\\ (!x x'. P x /\\ P x' ==> (x = x'))")
    t11582_ar = (t11581_tp, t11580_tp)
    t9927_g(t11582_ar)
end
# source theorems.ml:189:338533
const t11583_g = let
    t11584_ar = t5809_g("a:A")
    t11585_ar = ((t9224_g))(t11584_ar)
    t11586_ar = (((t8548_g))(t9225_g))(t11585_ar)
    t11587_tp = (((t8548_g))(t11586_ar))(t8893_g)
    t11588_tp = t5809_g("!a:A. ?x. x = a")
    t11589_ar = (t11588_tp, t11587_tp)
    t9927_g(t11589_ar)
end
# source theorems.ml:193:338628
const t11590_g = let
    t11591_c = ((t11330_g))(NIL)
    t11592_c = PCons(t11591_c, NIL)
    t11593_ar = t5809_g("a:A")
    t11594_c = ((t9224_g))(t11593_ar)
    t11595_ar = PCons(t11594_c, t11592_c)
    t11596_ar = (((t8551_g))(t9062_g))(t9550_g)
    t11597_ar = ((t8574_g))(t11596_ar)
    t11598_ar = t11320_g(PCons(t11578_g, NIL))
    t11599_ar = (((t8548_g))(t9225_g))(t11598_ar)
    t11600_ar = (((t8548_g))(t11599_ar))(t11597_ar)
    t11601_ar = (((t8549_g))(t11600_ar))(t11595_ar)
    t11602_tp = (((t8548_g))(t11601_ar))(t8893_g)
    t11603_tp = t5809_g("!a:A. ?!x. x = a")
    t11604_ar = (t11603_tp, t11602_tp)
    t9927_g(t11604_ar)
end
# source theorems.ml:204:339074
const t11605_g = let
    t11606_ar = ((t8739_g))(t9342_g)
    t11607_ar = t8572_g(t11606_ar)
    t11608_ar = t5809_g("a:A")
    t11609_ar = ((t9224_g))(t11608_ar)
    t11610_ar = (((t8548_g))(t9020_g))(t11609_ar)
    t11611_ar = (((t8548_g))(t11610_ar))(t9267_g)
    t11612_ar = (((t8548_g))(t11611_ar))(t11607_ar)
    t11613_c = (((t8548_g))(t11612_ar))(t8893_g)
    t11614_c = PCons(t11613_c, NIL)
    t11615_ar = (((t9434_g))(t8981_g))(t8859_g)
    t11616_ar = ((t9489_g))(t11615_ar)
    t11617_c = t9477_g(t11616_ar)
    t11618_ar = PCons(t11617_c, t11614_c)
    t11619_ar = ((t8574_g))(t9225_g)
    t11620_ar = (((t8548_g))(t11619_ar))(t9062_g)
    t11621_tp = (((t8549_g))(t11620_ar))(t11618_ar)
    t11622_tp = t5809_g("!P (a:A). (?x. a = x /\\ P x) <=> P a")
    t11623_ar = (t11622_tp, t11621_tp)
    t9927_g(t11623_ar)
end
# source theorems.ml:212:339360
const t11624_g = let
    t11625_ar = ((t9342_g))(t11605_g)
    t11626_ar = ((t6261_g))(t6323_g)
    t11627_ar = ((t5990_g))(t11626_ar)
    t11628_ar = ((t8871_g))(t11627_ar)
    t11629_ar = ((t8574_g))(t9225_g)
    t11630_ar = (((t8548_g))(t11629_ar))(t11628_ar)
    t11631_tp = (((t8548_g))(t11630_ar))(t11625_ar)
    t11632_tp = t5809_g("!P (a:A). (?x. x = a /\\ P x) <=> P a")
    t11633_ar = (t11632_tp, t11631_tp)
    t9927_g(t11633_ar)
end
# source theorems.ml:217:339534
const t11634_g = let
    t11635_ar = ((t11330_g))(NIL)
    t11636_ar = t9477_g(t8981_g)
    t11637_ar = (((t8548_g))(t9020_g))(t9225_g)
    t11638_ar = (((t8548_g))(t11637_ar))(t11636_ar)
    t11639_c = (((t8548_g))(t11638_ar))(t11635_ar)
    t11640_c = PCons(t11639_c, NIL)
    t11641_ar = t11320_g(NIL)
    t11642_ar = t5809_g("a:A")
    t11643_ar = ((t6794_g))(t11642_ar)
    t11644_ar = (((t301_g))(t9046_g))(t11643_ar)
    t11645_ar = t9477_g(t11644_ar)
    t11646_c = (((t8548_g))(t11645_ar))(t11641_ar)
    t11647_ar = PCons(t11646_c, t11640_c)
    t11648_ar = ((t8574_g))(t9225_g)
    t11649_ar = (((t8548_g))(t11648_ar))(t9062_g)
    t11650_tp = (((t8549_g))(t11649_ar))(t11647_ar)
    t11651_tp = t5809_g("!P (a:A). (!x. x = a ==> P x) <=> P a")
    t11652_ar = (t11651_tp, t11650_tp)
    t9927_g(t11652_ar)
end
# source theorems.ml:224:339785
const t11653_g = let
    t11654_ar = ((t9342_g))(t11634_g)
    t11655_ar = ((t6261_g))(t6323_g)
    t11656_ar = ((t5990_g))(t11655_ar)
    t11657_ar = ((t8871_g))(t11656_ar)
    t11658_ar = ((t8574_g))(t9225_g)
    t11659_ar = (((t8548_g))(t11658_ar))(t11657_ar)
    t11660_tp = (((t8548_g))(t11659_ar))(t11654_ar)
    t11661_tp = t5809_g("!P (a:A). (!x. a = x ==> P x) <=> P a")
    t11662_ar = (t11661_tp, t11660_tp)
    t9927_g(t11662_ar)
end
# source theorems.ml:233:340215
const t11663_g = let
    t11664_tp = t5809_g("!P:A->B->bool. (!x y. P x y) <=> (!y x. P x y)")
    t11665_ar = (t11664_tp, t10103_g)
    t9927_g(t11665_ar)
end
# source theorems.ml:237:340311
const t11666_g = let
    t11667_tp = t5809_g("!P:A->B->bool. (?x y. P x y) <=> (?y x. P x y)")
    t11668_ar = (t11667_tp, t10103_g)
    t9927_g(t11668_ar)
end
# source theorems.ml:245:340648
const t11669_g = let
    t11670_tp = t5809_g("!P Q. (!x:A. P x /\\ Q x) <=> (!x. P x) /\\ (!x. Q x)")
    t11671_ar = (t11670_tp, t10103_g)
    t9927_g(t11671_ar)
end
# source theorems.ml:249:340748
const t11672_g = let
    t11673_tp = t5809_g("!P Q. (!x. P x) /\\ (!x. Q x) <=> (!x:A. P x /\\ Q x)")
    t11674_ar = (t11673_tp, t10103_g)
    t9927_g(t11674_ar)
end
# source theorems.ml:253:340848
const t11675_g = let
    t11676_tp = t5809_g("!P Q. (!x:A. P x) /\\ Q <=> (!x:A. P x /\\ Q)")
    t11677_ar = (t11676_tp, t10103_g)
    t9927_g(t11677_ar)
end
# source theorems.ml:257:340945
const t11678_g = let
    t11679_tp = t5809_g("!P Q. P /\\ (!x:A. Q x) <=> (!x. P /\\ Q x)")
    t11680_ar = (t11679_tp, t10103_g)
    t9927_g(t11680_ar)
end
# source theorems.ml:265:341282
const t11681_g = let
    t11682_tp = t5809_g("!P Q. (?x:A. P x \\/ Q x) <=> (?x. P x) \\/ (?x. Q x)")
    t11683_ar = (t11682_tp, t10103_g)
    t9927_g(t11683_ar)
end
# source theorems.ml:269:341381
const t11684_g = let
    t11685_tp = t5809_g("!P Q. (?x. P x) \\/ (?x. Q x) <=> (?x:A. P x \\/ Q x)")
    t11686_ar = (t11685_tp, t10103_g)
    t9927_g(t11686_ar)
end
# source theorems.ml:273:341480
const t11687_g = let
    t11688_tp = t5809_g("!P Q. (?x. P x) \\/ Q <=> (?x:A. P x \\/ Q)")
    t11689_ar = (t11688_tp, t10103_g)
    t9927_g(t11689_ar)
end
# source theorems.ml:277:341574
const t11690_g = let
    t11691_tp = t5809_g("!P Q. P \\/ (?x. Q x) <=> (?x:A. P \\/ Q x)")
    t11692_ar = (t11691_tp, t10103_g)
    t9927_g(t11692_ar)
end
# source theorems.ml:285:341910
const t11693_g = let
    t11694_tp = t5809_g("!P Q. (?x:A. P x /\\ Q) <=> (?x:A. P x) /\\ Q")
    t11695_ar = (t11694_tp, t10103_g)
    t9927_g(t11695_ar)
end
# source theorems.ml:289:342007
const t11696_g = let
    t11697_tp = t5809_g("!P Q. (?x:A. P /\\ Q x) <=> P /\\ (?x:A. Q x)")
    t11698_ar = (t11697_tp, t10103_g)
    t9927_g(t11698_ar)
end
# source theorems.ml:293:342105
const t11699_g = let
    t11700_tp = t5809_g("!P Q. (?x:A. P /\\ Q) <=> (?x:A. P) /\\ (?x:A. Q)")
    t11701_ar = (t11700_tp, t10103_g)
    t9927_g(t11701_ar)
end
# source theorems.ml:297:342206
const t11702_g = let
    t11703_tp = t5809_g("!P Q. (?x:A. P x) /\\ Q <=> (?x:A. P x /\\ Q)")
    t11704_ar = (t11703_tp, t10103_g)
    t9927_g(t11704_ar)
end
# source theorems.ml:301:342303
const t11705_g = let
    t11706_tp = t5809_g("!P Q. P /\\ (?x:A. Q x) <=> (?x:A. P /\\ Q x)")
    t11707_ar = (t11706_tp, t10103_g)
    t9927_g(t11707_ar)
end
# source theorems.ml:305:342401
const t11708_g = let
    t11709_tp = t5809_g("!P Q. (?x:A. P) /\\ (?x:A. Q) <=> (?x:A. P /\\ Q)")
    t11710_ar = (t11709_tp, t10103_g)
    t9927_g(t11710_ar)
end
# source theorems.ml:313:342743
const t11711_g = let
    t11712_tp = t5809_g("!P Q. (!x:A. P \\/ Q) <=> (!x:A. P) \\/ (!x:A. Q)")
    t11713_ar = (t11712_tp, t10103_g)
    t9927_g(t11713_ar)
end
# source theorems.ml:317:342843
const t11714_g = let
    t11715_tp = t5809_g("!P Q. (!x:A. P) \\/ (!x:A. Q) <=> (!x:A. P \\/ Q)")
    t11716_ar = (t11715_tp, t10103_g)
    t9927_g(t11716_ar)
end
# source theorems.ml:325:343184
const t11717_g = let
    t11718_tp = t5809_g("!P Q. (P ==> !x:A. Q x) <=> (!x. P ==> Q x)")
    t11719_ar = (t11718_tp, t10103_g)
    t9927_g(t11719_ar)
end
# source theorems.ml:329:343282
const t11720_g = let
    t11721_tp = t5809_g("!P Q. (!x. P ==> Q x) <=> (P ==> !x:A. Q x)")
    t11722_ar = (t11721_tp, t10103_g)
    t9927_g(t11722_ar)
end
# source theorems.ml:333:343380
const t11723_g = let
    t11724_tp = t5809_g("!P Q. ((?x:A. P x) ==> Q) <=> (!x. P x ==> Q)")
    t11725_ar = (t11724_tp, t10103_g)
    t9927_g(t11725_ar)
end
# source theorems.ml:337:343479
const t11726_g = let
    t11727_tp = t5809_g("!P Q. (!x. P x ==> Q) <=> ((?x:A. P x) ==> Q)")
    t11728_ar = (t11727_tp, t10103_g)
    t9927_g(t11728_ar)
end
# source theorems.ml:341:343578
const t11729_g = let
    t11730_tp = t5809_g("!P Q. (!x:A. P ==> Q) <=> ((?x:A. P) ==> (!x:A. Q))")
    t11731_ar = (t11730_tp, t10103_g)
    t9927_g(t11731_ar)
end
# source theorems.ml:345:343683
const t11732_g = let
    t11733_tp = t5809_g("!P Q. (?x:A. P ==> Q) <=> ((!x:A. P) ==> (?x:A. Q))")
    t11734_ar = (t11733_tp, t10103_g)
    t9927_g(t11734_ar)
end
# source theorems.ml:353:344029
const t11735_g = let
    t11736_ar = t5809_g("(A ==> B) /\\ (C ==> D) ==> (A /\\ C ==> B /\\ D)")
    t10223_g(t11736_ar)
end
# source theorems.ml:355:344102
const t11737_g = let
    t11738_ar = t5809_g("(A ==> B) /\\ (C ==> D) ==> (A \\/ C ==> B \\/ D)")
    t10223_g(t11738_ar)
end
# source theorems.ml:357:344174
const t11739_g = let
    t11740_ar = t5809_g("(B ==> A) /\\ (C ==> D) ==> ((A ==> C) ==> (B ==> D))")
    t10223_g(t11740_ar)
end
# source theorems.ml:359:344253
const t11741_g = let
    t11742_ar = t5809_g("(B ==> A) ==> (~A ==> ~B)")
    t10223_g(t11742_ar)
end
# source theorems.ml:361:344305
const t11743_g = let
    t11744_ar = ((t11330_g))(NIL)
    t11745_ar = ((t8739_g))(t9360_g)
    t11746_ar = ((t8574_g))(t9550_g)
    t11747_ar = (((t8548_g))(t11746_ar))(t11745_ar)
    t11748_tp = (((t8548_g))(t11747_ar))(t11744_ar)
    t11749_tp = t5809_g("(!x:A. P x ==> Q x) ==> ((!x. P x) ==> (!x. Q x))")
    t11750_ar = (t11749_tp, t11748_tp)
    t9927_g(t11750_ar)
end
# source theorems.ml:366:344462
const t11751_g = let
    t11752_ar = ((t11330_g))(NIL)
    t11753_ar = ((t8739_g))(t9360_g)
    t11754_ar = t5809_g("x:A")
    t11755_ar = ((t9224_g))(t11754_ar)
    t11756_ar = t5809_g("x:A")
    t11757_ar = ((t9223_g))(t11756_ar)
    t11758_ar = t9477_g(t11757_ar)
    t11759_ar = (((t8548_g))(t9020_g))(t11758_ar)
    t11760_ar = (((t8548_g))(t11759_ar))(t11755_ar)
    t11761_ar = (((t8548_g))(t11760_ar))(t11753_ar)
    t11762_tp = (((t8548_g))(t11761_ar))(t11752_ar)
    t11763_tp = t5809_g("(!x:A. P x ==> Q x) ==> ((?x. P x) ==> (?x. Q x))")
    t11764_ar = (t11763_tp, t11762_tp)
    t9927_g(t11764_ar)
end
# source theorems.ml:376:344913
const t11765_g = let
    t11766_ar = ((t11397_g))(NIL)
    t11767_ar = t9360_g(t11743_g)
    t11768_ar = (((t8548_g))(t11767_ar))(t9225_g)
    t11769_ar = ((t8574_g))(t11768_ar)
    t11770_ar = (((t9434_g))(t9046_g))(t8694_g)
    t11771_ar = (((t9434_g))(t8694_g))(t11770_ar)
    t11772_ar = t9477_g(t11771_ar)
    t11773_ar = ((t8574_g))(t9225_g)
    t11774_ar = (((t8548_g))(t11773_ar))(t11772_ar)
    t11775_ar = (((t8548_g))(t11774_ar))(t11769_ar)
    t11776_ar = (((t8548_g))(t11775_ar))(t9550_g)
    t11777_tp = (((t8548_g))(t11776_ar))(t11766_ar)
    t11778_tp = t5809_g("!R P. (!x y. P x y ==> P y x) /\\\n         (!x y. R x y \\/ R y x) /\\\n         (!x y. R x y ==> P x y)\n         ==> !x y:A. P x y")
    t11779_ar = (t11778_tp, t11777_tp)
    t9927_g(t11779_ar)
end
# source theorems.ml:390:345508
const t11780_g = let
    t11781_ar = (((t301_g))(t8981_g))(t5870_g)
    t11782_ar = ((t9463_g))(t11781_ar)
    t11783_ar = t9477_g(t11782_ar)
    t11784_ar = ((t8574_g))(t9225_g)
    t11785_c = ((t6377_g))(t11583_g)
    t11786_ar = PCons(t11785_c, NIL)
    t11787_ar = ((t11330_g))(t11786_ar)
    t11788_ar = t5809_g("x:A")
    t11789_ar = ((t9223_g))(t11788_ar)
    t11790_ar = t9477_g(t11789_ar)
    t11791_ar = (((t8548_g))(t11790_ar))(t11787_ar)
    t11792_ar = (((t8548_g))(t11791_ar))(t11784_ar)
    t11793_ar = (((t8548_g))(t11792_ar))(t11783_ar)
    t11794_c = (((t8548_g))(t11793_ar))(t8893_g)
    t11795_c = PCons(t11794_c, NIL)
    t11796_ar = ((t8739_g))(t9342_g)
    t11797_ar = (((t301_g))(t8981_g))(t5870_g)
    t11798_ar = t9477_g(t11797_ar)
    t11799_c = (((t8548_g))(t11798_ar))(t11796_ar)
    t11800_c = PCons(t11799_c, NIL)
    t11801_ar = ((t11330_g))(NIL)
    t11802_ar = ((t8739_g))(t9360_g)
    t11803_ar = (((t8548_g))(t9020_g))(t11802_ar)
    t11804_c = (((t8548_g))(t11803_ar))(t11801_ar)
    t11805_ar = PCons(t11804_c, t11800_c)
    t11806_ar = t5809_g("x:A")
    t11807_ar = ((t9224_g))(t11806_ar)
    t11808_ar = t5809_g("x:A")
    t11809_ar = ((t9223_g))(t11808_ar)
    t11810_ar = (((t9434_g))(t11809_ar))(t8694_g)
    t11811_ar = t9477_g(t11810_ar)
    t11812_ar = (((t8548_g))(t11811_ar))(t11807_ar)
    t11813_ar = (((t8548_g))(t11812_ar))(t9225_g)
    t11814_ar = (((t8548_g))(t11813_ar))(t9062_g)
    t11815_c = (((t8549_g))(t11814_ar))(t11805_ar)
    t11816_ar = PCons(t11815_c, t11795_c)
    t11817_ar = t11320_g(PCons(t11578_g, NIL))
    t11818_ar = (((t8548_g))(t9225_g))(t11817_ar)
    t11819_ar = (((t8548_g))(t11818_ar))(t9062_g)
    t11820_tp = (((t8549_g))(t11819_ar))(t11816_ar)
    t11821_tp = t5809_g("!P:A->bool. (?!x. P x) <=> (?x. !y. P y <=> (x = y))")
    t11822_ar = (t11821_tp, t11820_tp)
    t9927_g(t11822_ar)
end
# source theorems.ml:401:346094
const t11823_g = let
    t11824_ar = t11320_g(PCons(t11505_g, NIL))
    t11825_ar = t11320_g(PCons(t11726_g, PCons(t11583_g, NIL)))
    t11826_ar = t11388_g(NIL)
    t11827_ar = t11320_g(PCons(t11669_g, NIL))
    t11828_ar = (((t301_g))(t5990_g))(t6261_g)
    t11829_ar = t11311_g(t11828_ar, PCons(t11470_g, NIL))
    t11830_ar = t5809_g("(a <=> b) <=> (a ==> b) /\\ (b ==> a)")
    t11831_c = t10223_g(t11830_ar)
    t11832_ar = PCons(t11831_c, NIL)
    t11833_ar = (((t301_g))(t5990_g))(t6052_g)
    t11834_ar = t11311_g(t11833_ar, t11832_ar)
    t11835_ar = t11320_g(PCons(t11780_g, NIL))
    t11836_ar = (((t8548_g))(t9225_g))(t11835_ar)
    t11837_ar = (((t8548_g))(t11836_ar))(t8963_g)
    t11838_ar = (((t8548_g))(t11837_ar))(t8903_g)
    t11839_ar = (((t8548_g))(t11838_ar))(t11834_ar)
    t11840_ar = (((t8548_g))(t11839_ar))(t11829_ar)
    t11841_ar = (((t8548_g))(t11840_ar))(t11827_ar)
    t11842_ar = (((t8548_g))(t11841_ar))(t11826_ar)
    t11843_ar = (((t8548_g))(t11842_ar))(t11825_ar)
    t11844_tp = (((t8548_g))(t11843_ar))(t11824_ar)
    t11845_tp = t5809_g("!P:A->bool. (?!x. P x) <=> (?x. P x /\\ !y. P y ==> (y = x))")
    t11846_ar = (t11845_tp, t11844_tp)
    t9927_g(t11846_ar)
end
# source theorems.ml:418:346965
const t11847_initres = let
    l11861_PURE_GEN_TAC = (t11848_a) -> begin
    @nospecialize t11848_a
        l11849_asl = getfield((t11848_a), 1)
        l11850_w = getfield((t11848_a), 2)
        t11851_tryr = nothing
        try
            t11853_ar = ((t2145_g))(l11850_w)
            l11854_x = ml_fst(t11853_ar)
            t11855_ar = frees(l11850_w)
            t11856_ar = (((t301_g))(t783_g))(t2020_g)
            t11857_ar = (((t301_g))(t11856_ar))(ml_snd)
            l11858_avoids = t450_g(t11857_ar, l11849_asl, t11855_ar)
            t11859_ifr = nothing
            if (t764_g(l11854_x, l11858_avoids))
                t11859_ifr = t266_g(nothing)
            else
                t11859_ifr = (((t9222_g))(l11854_x))((l11849_asl, l11850_w))
            end
            t11851_tryr = t11859_ifr
        catch t11860_exn
            if !(t11860_exn isa MLException); rethrow(); end
            t11852_tryd = false
            if !t11852_tryd
                if ((t11860_exn) isa HolError)
                    t11851_tryr = ml_failwith("PURE_GEN_TAC")
                    t11852_tryd = true
                end
            end
            if !t11852_tryd; rethrow(); end
        end
    return t11851_tryr
end
    l11869_NAME_GEN_TAC = (t11862_a) -> begin
    @nospecialize t11862_a
        return (t11863_a) -> begin
    @nospecialize t11863_a
            t11864_ar = (((t301_g))(ml_snd))(dest_var)
            t11865_ar = (((t301_g))(t11864_ar))(ml_fst)
            t11866_ar = (((t301_g))(t11865_ar))(t2145_g)
            l11867_ty = t301_g(t11866_ar, ml_snd, t11863_a)
            t11868_ar = mk_var((t11862_a, l11867_ty))
    return (((t9222_g))(t11868_ar))(t11863_a)
end
end
    l11878_OBTAIN_THEN = (t11870_a) -> begin
    @nospecialize t11870_a
        return (t11871_a) -> begin
    @nospecialize t11871_a
            return (t11872_a) -> begin
    @nospecialize t11872_a
                t11873_ar = (((t301_g))(ml_snd))(dest_var)
                t11874_ar = (((t301_g))(t11873_ar))(ml_fst)
                t11875_ar = (((t301_g))(t11874_ar))(t2148_g)
                l11876_ty = t301_g(t11875_ar, concl, t11872_a)
                t11877_ar = mk_var((t11870_a, l11876_ty))
    return t9480_g(t11877_ar, t11871_a, t11872_a)
end
end
end
    l11881_CONJ_LIST_TAC = ((t476_g))((t11879_a) -> begin
    @nospecialize t11879_a
        return (t11880_a) -> begin
    @nospecialize t11880_a
    return (((t8549_g))(t9267_g))(PCons(t11879_a, PCons(t11880_a, NIL)))
end
end)
    l11887_NUM_DISJ_TAC = (t11882_a) -> begin
    @nospecialize t11882_a
        t11883_ifr = nothing
        if (ml_le(t11882_a, 0))
            t11883_ifr = ml_failwith("NUM_DISJ_TAC")
        else
            t11884_ar = ((t8574_g))(t9281_g)
            t11885_ar = ml_isub(t11882_a, 1)
            t11886_ar = t8620_g(t11885_ar, t9295_g)
            t11883_ifr = (((t8548_g))(t11886_ar))(t11884_ar)
        end
    return t11883_ifr
end
    l11888_SWAP_FORALL_CONV = ((t10225_g))(t11663_g)
    l11889_AND_FORALL_CONV = t11246_g(t282_g, PCons(t11672_g, NIL))
    l11890_RIGHT_IMP_FORALL_CONV = t11246_g(t282_g, PCons(t11717_g, NIL))
    l11904_NAME_PULL_FORALL_CONV = (t11891_a) -> begin
    @nospecialize t11891_a
        t11892_cell = MLRef(nothing)
        t11892_cell[] = (t11893_a) -> begin
    @nospecialize t11893_a
            t11894_ifr = nothing
            if (((t2144_g))(t11893_a))
                t11895_ar = ((t2145_g))(t11893_a)
                t11896_ar = ml_fst(t11895_ar)
                t11897_ar = t2919_g(t11896_ar)
                t11898_ifr = nothing
                if (ml_eq(t11897_ar, t11891_a))
                    t11898_ifr = REFL(t11893_a)
                else
                    t11899_ar = ((t6052_g))(t11892_cell[])
                    t11898_ifr = t5919_g(t11899_ar, l11888_SWAP_FORALL_CONV, t11893_a)
                end
                t11894_ifr = t11898_ifr
            else
                t11900_ifr = nothing
                if (((t2142_g))(t11893_a))
                    t11901_ar = ((t5977_g))(t11892_cell[])
                    t11900_ifr = t5919_g(t11901_ar, l11890_RIGHT_IMP_FORALL_CONV, t11893_a)
                else
                    t11902_ifr = nothing
                    if (((t2139_g))(t11893_a))
                        t11903_ar = ((t6067_g))(t11892_cell[])
                        t11902_ifr = t5919_g(t11903_ar, l11889_AND_FORALL_CONV, t11893_a)
                    else
                        t11902_ifr = t266_g(nothing)
                    end
                    t11900_ifr = t11902_ifr
                end
                t11894_ifr = t11900_ifr
            end
    return t11894_ifr
end
    return t11892_cell[]
end
    l11911_pa_ident = (t11905_a) -> begin
    @nospecialize t11905_a
        return (t11906_a) -> begin
    @nospecialize t11906_a
            t11907_m = nothing
            t11908_md = false
            if !t11908_md
                l11910_s = nothing
                l11909_rest = nothing
                if (((t11906_a) isa PCons) && ((getfield((t11906_a), :head)) isa _C24))
                    l11910_s = getfield((getfield((t11906_a), :head)), :f1)
                    l11909_rest = getfield((t11906_a), :tail)
                    if (((t11905_a))(l11910_s))
                        t11907_m = (l11910_s, l11909_rest)
                        t11908_md = true
                    end
                end
            end
            if !t11908_md
                t11907_m = ml_raise(_Es23)
                t11908_md = true
            end
            if !t11908_md
                throw(Match_failure("_none_", 1, -1))
            end
    return t11907_m
end
end
    l11912_pa_label = ((l11911_pa_ident))(t2800_g)
    l11913_pa_var = ((l11911_pa_ident))(t2798_g)
    l11917_fix_var = (t11914_a) -> begin
    @nospecialize t11914_a
        t11915_ar = ((l11904_NAME_PULL_FORALL_CONV))(t11914_a)
        t11916_ar = ((t8871_g))(t11915_ar)
    return (((t8548_g))(t11916_ar))(l11861_PURE_GEN_TAC)
end
    l11927_fix_rename = (t11918_a) -> begin
    @nospecialize t11918_a
        t11919_m = nothing
        t11920_md = false
        if !t11920_md
            l11921_u = nothing
            l11922_v = nothing
            if (((getfield((t11918_a), 2)) isa PCons) && ((getfield((getfield((t11918_a), 2)), :tail)) isa PNil))
                l11921_u = getfield((t11918_a), 1)
                l11922_v = getfield((getfield((t11918_a), 2)), :head)
                t11923_ar = ((l11869_NAME_GEN_TAC))(l11921_u)
                t11924_ar = ((l11904_NAME_PULL_FORALL_CONV))(l11922_v)
                t11925_ar = ((t8871_g))(t11924_ar)
                t11919_m = (((t8548_g))(t11925_ar))(t11923_ar)
                t11920_md = true
            end
        end
        if !t11920_md
            l11926_u = getfield((t11918_a), 1)
            t11919_m = ((l11869_NAME_GEN_TAC))(l11926_u)
            t11920_md = true
        end
        if !t11920_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t11919_m
end
    t11928_ar = t4892_g(_C24("/"))
    t11929_ar = (((t4750_g))(t11928_ar))(l11913_pa_var)
    t11930_ar = (((t4777_g))(t11929_ar))(ml_snd)
    l11931_oname = ((t4871_g))(t11930_ar)
    t11932_ar = t4892_g(_C25("]"))
    t11933_ar = t4892_g(_C25("["))
    t11934_ar = (((t4750_g))(t11933_ar))(l11913_pa_var)
    t11935_ar = (((t4777_g))(t11934_ar))(ml_snd)
    t11936_ar = (((t4750_g))(t11935_ar))(l11931_oname)
    t11937_ar = (((t4750_g))(t11936_ar))(t11932_ar)
    l11938_pa_rename = (((t4777_g))(t11937_ar))(ml_fst)
    t11939_ar = (((t4777_g))(l11913_pa_var))(l11917_fix_var)
    t11940_ar = (((t4777_g))(l11938_pa_rename))(l11927_fix_rename)
    t11941_ar = (((t4740_g))(t11940_ar))(t11939_ar)
    t11942_ar = ((t4763_g))(t11941_ar)
    l11943_vars = (((t4777_g))(t11942_ar))(t8581_g)
    t11944_ar = ((t284_g))(nothing)
    t11945_ar = t4892_g(_C24("*"))
    t11946_ar = (((t4777_g))(t11945_ar))(t11944_ar)
    l11947_star = ((t4871_g))(t11946_ar)
    t11954_ar = (((t4750_g))(l11943_vars))(l11947_star)
    l11955_fix_tac = (((t4777_g))(t11954_ar))((t11948_a) -> begin
    @nospecialize t11948_a
        t11949_m = nothing
        t11950_md = false
        if !t11950_md
            l11951_tac = nothing
            if ((getfield((t11948_a), 2)) isa PNil)
                l11951_tac = getfield((t11948_a), 1)
                t11949_m = l11951_tac
                t11950_md = true
            end
        end
        if !t11950_md
            l11952_tac = getfield((t11948_a), 1)
            t11953_ar = ((t8574_g))(t9225_g)
            t11949_m = (((t8548_g))(l11952_tac))(t11953_ar)
            t11950_md = true
        end
        if !t11950_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t11949_m
end)
    t11956_ar = t339_g(l11878_OBTAIN_THEN)
    l11957_OBTAINL_THEN = (((t301_g))(t8673_g))(t11956_ar)
    t11958_cell = MLRef(nothing)
    t11959_cell = MLRef(nothing)
    t11960_cell = MLRef(nothing)
    t11961_cell = MLRef(nothing)
    t11962_cell = MLRef(nothing)
    t11958_cell[] = (t11963_a) -> begin
    @nospecialize t11963_a
    return ((t11959_cell[]))(t11963_a)
end
    t11959_cell[] = (t11964_a) -> begin
    @nospecialize t11964_a
        l11965_DISJ_CASES_LIST = ((t476_g))(t9464_g)
        t11966_ar = t4892_g(_C25("|"))
        t11967_ar = t4799_g(t11960_cell[], t11966_ar, "Disjunction")
    return t4777_g(t11967_ar, l11965_DISJ_CASES_LIST, t11964_a)
end
    t11960_cell[] = (t11968_a) -> begin
    @nospecialize t11968_a
        t11969_ar = ((t476_g))(t9434_g)
        t11970_ar = (((t4895_g))(1))(t11962_cell[])
    return t4777_g(t11970_ar, t11969_ar, t11968_a)
end
    t11961_cell[] = (t11971_a) -> begin
    @nospecialize t11971_a
        l11972_var_list = (((t4895_g))(1))(l11913_pa_var)
        t11973_ar = t4892_g(_C25("."))
        t11974_ar = t4892_g(_C24("@"))
        t11975_ar = (((t4750_g))(t11974_ar))(l11972_var_list)
        t11976_ar = (((t4777_g))(t11975_ar))(ml_snd)
        t11977_ar = (((t4750_g))(t11976_ar))(t11973_ar)
        l11978_obtain_prfx = (((t4777_g))(t11977_ar))(ml_fst)
        t11979_ar = ((t275_g))(l11957_OBTAINL_THEN)
        t11980_ar = (((t4750_g))(l11978_obtain_prfx))(t11958_cell[])
    return t4777_g(t11980_ar, t11979_ar, t11971_a)
end
    t11962_cell[] = (t11981_a) -> begin
    @nospecialize t11981_a
        l11991_label = (t11982_a) -> begin
    @nospecialize t11982_a
            t11983_m = nothing
            t11984_md = false
            if !t11984_md
                l11985_res = nothing
                if (((t11982_a) isa PCons) && (((getfield((t11982_a), :head)) isa _C24) && (ml_equal((getfield((getfield((t11982_a), :head)), :f1)), "_"))))
                    l11985_res = getfield((t11982_a), :tail)
                    t11986_tp = ((t284_g))(t8567_g)
                    t11983_m = (t11986_tp, l11985_res)
                    t11984_md = true
                end
            end
            if !t11984_md
                l11987_res = nothing
                if (((t11982_a) isa PCons) && (((getfield((t11982_a), :head)) isa _C24) && (ml_equal((getfield((getfield((t11982_a), :head)), :f1)), "+"))))
                    l11987_res = getfield((t11982_a), :tail)
                    t11983_m = (t9046_g, l11987_res)
                    t11984_md = true
                end
            end
            if !t11984_md
                l11989_s = nothing
                l11988_res = nothing
                if (((t11982_a) isa PCons) && ((getfield((t11982_a), :head)) isa _C24))
                    l11989_s = getfield((getfield((t11982_a), :head)), :f1)
                    l11988_res = getfield((t11982_a), :tail)
                    if (((t2800_g))(l11989_s))
                        t11990_tp = ((t8681_g))(l11989_s)
                        t11983_m = (t11990_tp, l11988_res)
                        t11984_md = true
                    end
                end
            end
            if !t11984_md
                t11983_m = ml_raise(_Es23)
                t11984_md = true
            end
            if !t11984_md
                throw(Match_failure("_none_", 1, -1))
            end
    return t11983_m
end
        t11992_ar = t4892_g(_C25(")"))
        t11993_ar = t4892_g(_C25("("))
        t11994_ar = (((t4750_g))(t11993_ar))(t11958_cell[])
        t11995_ar = (((t4777_g))(t11994_ar))(ml_snd)
        t11996_ar = (((t4750_g))(t11995_ar))(t11992_ar)
        l11997_paren = (((t4777_g))(t11996_ar))(ml_fst)
        t11998_ar = (((t4740_g))(t11961_cell[]))(l11991_label)
    return t4740_g(t11998_ar, l11997_paren, t11981_a)
end
    l11999_destruct_tac = t11958_cell[]
    l12011_number = (t12000_a) -> begin
    @nospecialize t12000_a
        t12001_m = nothing
        t12002_md = false
        if !t12002_md
            l12004_s = nothing
            l12003_rest = nothing
            if (((t12000_a) isa PCons) && ((getfield((t12000_a), :head)) isa _C24))
                l12004_s = getfield((getfield((t12000_a), :head)), :f1)
                l12003_rest = getfield((t12000_a), :tail)
                t12005_tryr = nothing
                try
                    t12007_ar = ml_int_of_string(l12004_s)
                    t12008_ar = ((ml_curried(ml_le, 2)))(1)
                    t12009_tp = t425_g(t12008_ar, t12007_ar)
                    t12005_tryr = (t12009_tp, l12003_rest)
                catch t12010_exn
                    if !(t12010_exn isa MLException); rethrow(); end
                    t12006_tryd = false
                    if !t12006_tryd
                        if ((t12010_exn) isa HolError)
                            t12005_tryr = ml_raise(_Es23)
                            t12006_tryd = true
                        end
                    end
                    if !t12006_tryd; rethrow(); end
                end
                t12001_m = t12005_tryr
                t12002_md = true
            end
        end
        if !t12002_md
            t12001_m = ml_raise(_Es23)
            t12002_md = true
        end
        if !t12002_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t12001_m
end
    t12012_ar = t4892_g(_C24("!"))
    t12013_ar = (((t4750_g))(t12012_ar))(l11955_fix_tac)
    l12014_pa_fix = (((t4777_g))(t12013_ar))(ml_snd)
    l12015_pa_dest = (((t4777_g))(l11999_destruct_tac))(t9477_g)
    t12016_ar = t4892_g(_C25(";"))
    t12017_ar = (((t4740_g))(l12014_pa_fix))(l12015_pa_dest)
    l12018_pa_prefix = t4816_g(t12017_ar, t12016_ar, "Prefix intro pattern")
    t12019_cell = MLRef(nothing)
    t12020_cell = MLRef(nothing)
    t12021_cell = MLRef(nothing)
    t12022_cell = MLRef(nothing)
    t12019_cell[] = (t12023_a) -> begin
    @nospecialize t12023_a
        t12024_ar = ((t275_g))(ml_curried(ml_append_list, 2))
        t12025_ar = ((t4871_g))(t12020_cell[])
        t12026_ar = (((t4750_g))(l12018_pa_prefix))(t12025_ar)
        t12027_ar = (((t4777_g))(t12026_ar))(t12024_ar)
    return t4777_g(t12027_ar, t8581_g, t12023_a)
end
    t12020_cell[] = (t12028_a) -> begin
    @nospecialize t12028_a
    return t4740_g(t12021_cell[], t12022_cell[], t12028_a)
end
    t12021_cell[] = (t12029_a) -> begin
    @nospecialize t12029_a
        t12030_ar = t4892_g(_C24("&"))
        t12031_ar = t4799_g(t12019_cell[], t12030_ar, "Intro pattern")
        l12032_conjs = (((t4777_g))(t12031_ar))(l11881_CONJ_LIST_TAC)
        t12033_ar = t4892_g(_C25("}"))
        t12034_ar = t4892_g(_C25("{"))
        t12035_ar = (((t4750_g))(t12034_ar))(l12032_conjs)
        t12036_ar = (((t4777_g))(t12035_ar))(ml_snd)
        t12037_ar = (((t4750_g))(t12036_ar))(t12033_ar)
    return t4777_g(t12037_ar, ml_fst, t12029_a)
end
    t12022_cell[] = (t12038_a) -> begin
    @nospecialize t12038_a
        l12039_disj = (((t4777_g))(l12011_number))(l11887_NUM_DISJ_TAC)
        t12040_ar = ((t275_g))(t8548_g)
        t12041_ar = t4892_g(_C24("#"))
        t12042_ar = (((t4750_g))(t12041_ar))(l12039_disj)
        t12043_ar = (((t4777_g))(t12042_ar))(ml_snd)
        t12044_ar = (((t4750_g))(t12043_ar))(t12019_cell[])
    return t4777_g(t12044_ar, t12040_ar, t12038_a)
end
    l12045_intro_tac = t12019_cell[]
    l12066_hyp_tac = (t12046_a) -> begin
    @nospecialize t12046_a
        l12052_pa_action = (t12047_a) -> begin
    @nospecialize t12047_a
            t12048_m = nothing
            t12049_md = false
            if !t12049_md
                l12050_rest = nothing
                if (((t12047_a) isa PCons) && (((getfield((t12047_a), :head)) isa _C25) && (ml_equal((getfield((getfield((t12047_a), :head)), :f1)), ":"))))
                    l12050_rest = getfield((t12047_a), :tail)
                    t12048_m = (t8779_g, l12050_rest)
                    t12049_md = true
                end
            end
            if !t12049_md
                l12051_rest = nothing
                if (((t12047_a) isa PCons) && (((getfield((t12047_a), :head)) isa _C25) && (ml_equal((getfield((getfield((t12047_a), :head)), :f1)), "->"))))
                    l12051_rest = getfield((t12047_a), :tail)
                    t12048_m = (t8764_g, l12051_rest)
                    t12049_md = true
                end
            end
            if !t12049_md
                t12048_m = ml_raise(_Es23)
                t12049_md = true
            end
            if !t12049_md
                throw(Match_failure("_none_", 1, -1))
            end
    return t12048_m
end
        t12063_ar = (((t4750_g))(l12052_pa_action))(l11999_destruct_tac)
        t12064_ar = ((t4871_g))(t12063_ar)
        t12065_ar = (((t4750_g))(l11912_pa_label))(t12064_ar)
    return (((t4777_g))(t12065_ar))((t12053_a) -> begin
    @nospecialize t12053_a
            t12054_m = nothing
            t12055_md = false
            if !t12055_md
                l12056_lbl = nothing
                l12057_action = nothing
                l12058_tac = nothing
                if (((getfield((t12053_a), 2)) isa PCons) && ((getfield((getfield((t12053_a), 2)), :tail)) isa PNil))
                    l12056_lbl = getfield((t12053_a), 1)
                    l12057_action = getfield((getfield((getfield((t12053_a), 2)), :head)), 1)
                    l12058_tac = getfield((getfield((getfield((t12053_a), 2)), :head)), 2)
                    t12059_ar = (((t301_g))(l12058_tac))(t12046_a)
                    t12054_m = (((l12057_action))(l12056_lbl))(t12059_ar)
                    t12055_md = true
                end
            end
            if !t12055_md
                l12060_lbl = getfield((t12053_a), 1)
                t12061_ar = ((t8681_g))(l12060_lbl)
                t12062_ar = (((t301_g))(t12061_ar))(t12046_a)
                t12054_m = (((t8779_g))(l12060_lbl))(t12062_ar)
                t12055_md = true
            end
            if !t12055_md
                throw(Match_failure("_none_", 1, -1))
            end
    return t12054_m
end)
end
    l12074_DESTRUCT_TAC = (t12067_a) -> begin
    @nospecialize t12067_a
        t12068_ar = (((t4788_g))("Destruct pattern"))(l11999_destruct_tac)
        t12069_ar = (((t301_g))(t12068_ar))(t4916_g)
        t12070_lv = t301_g(t12069_ar, t926_g, t12067_a)
        l12071_tac = getfield((t12070_lv), 1)
        l12072_rest = getfield((t12070_lv), 2)
        t12073_ifr = nothing
        if (ml_eq(l12072_rest, NIL))
            t12073_ifr = l12071_tac
        else
            t12073_ifr = ml_failwith("Garbage after destruct pattern")
        end
    return t12073_ifr
end
    l12082_INTRO_TAC = (t12075_a) -> begin
    @nospecialize t12075_a
        t12076_ar = (((t4788_g))("Introduction pattern"))(l12045_intro_tac)
        t12077_ar = (((t301_g))(t12076_ar))(t4916_g)
        t12078_lv = t301_g(t12077_ar, t926_g, t12075_a)
        l12079_tac = getfield((t12078_lv), 1)
        l12080_rest = getfield((t12078_lv), 2)
        t12081_ifr = nothing
        if (ml_eq(l12080_rest, NIL))
            t12081_ifr = l12079_tac
        else
            t12081_ifr = ml_failwith("Garbage after intro pattern")
        end
    return t12081_ifr
end
    l12089_FIX_TAC = (t12083_a) -> begin
    @nospecialize t12083_a
        t12084_ar = (((t301_g))(l11955_fix_tac))(t4916_g)
        t12085_lv = t301_g(t12084_ar, t926_g, t12083_a)
        l12086_tac = getfield((t12085_lv), 1)
        l12087_rest = getfield((t12085_lv), 2)
        t12088_ifr = nothing
        if (ml_eq(l12087_rest, NIL))
            t12088_ifr = l12086_tac
        else
            t12088_ifr = ml_failwith("FIX_TAC: invalid pattern")
        end
    return t12088_ifr
end
    l12098_HYP_TAC = (t12090_a) -> begin
    @nospecialize t12090_a
        return (t12091_a) -> begin
    @nospecialize t12091_a
            t12092_ar = ((l12066_hyp_tac))(t12091_a)
            t12093_ar = (((t301_g))(t12092_ar))(t4916_g)
            t12094_lv = t301_g(t12093_ar, t926_g, t12090_a)
            l12095_tac = getfield((t12094_lv), 1)
            l12096_rest = getfield((t12094_lv), 2)
            t12097_ifr = nothing
            if (ml_eq(l12096_rest, NIL))
                t12097_ifr = l12095_tac
            else
                t12097_ifr = ml_failwith("HYP_TAC: invalid pattern")
            end
    return t12097_ifr
end
end
    t12099_lv = (l12074_DESTRUCT_TAC, l12089_FIX_TAC, l12082_INTRO_TAC, l12098_HYP_TAC)
    l12100_DESTRUCT_TAC = getfield((t12099_lv), 1)
    l12101_FIX_TAC = getfield((t12099_lv), 2)
    l12102_INTRO_TAC = getfield((t12099_lv), 3)
    l12103_HYP_TAC = getfield((t12099_lv), 4)
    (l12100_DESTRUCT_TAC, l12101_FIX_TAC, l12102_INTRO_TAC, l12103_HYP_TAC)
end
const t12104_g = getfield(t11847_initres, 1)
const t12105_g = getfield(t11847_initres, 2)
const t12106_g = getfield(t11847_initres, 3)
const t12107_g = getfield(t11847_initres, 4)
# source theorems.ml:545:352670
function t12108_g(t12109_a, t12110_a)
    @nospecialize t12109_a
    @nospecialize t12110_a
    t12111_ar = ((t12104_g))(t12109_a)
    return (((t9575_g))(t12110_a))(t12111_ar)
end
function t12108_g(t12112_a)
    @nospecialize t12112_a
    return (t12113_a) -> begin
    @nospecialize t12113_a
        return t12108_g(t12112_a, t12113_a)
end
end
# source theorems.ml:547:352746
