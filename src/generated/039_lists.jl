# Generated from HOL Light source `lists.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source lists.ml:17:1511131
const t57309_g = let
    t57310_tp = ((t9342_g))(t54847_g)
    t57311_tp = t5809_g("!P:(A)list->bool. P [] /\\ (!h t. P t ==> P (CONS h t)) ==> !l. P l")
    t57312_ar = (t57311_tp, t57310_tp)
    l57313_list_INDUCT = t9927_g(t57312_ar)
    t57314_ar = (((t8548_g))(t9225_g))(t9225_g)
    t57315_c = (((t8548_g))(t57314_ar))(t9020_g)
    t57316_c = PCons(t57315_c, NIL)
    t57317_ar = PCons(t8567_g, t57316_c)
    t57318_ar = t9360_g(l57313_list_INDUCT)
    t57319_ar = (((t8548_g))(t57318_ar))(t9267_g)
    (((t8549_g))(t57319_ar))(t57317_ar)
end
# source lists.ml:28:1511630
const t57320_g = let
    t57321_ar = t5809_g("HD(CONS (h:A) t) = h")
    (((t43648_g))(t54848_g))(t57321_ar)
end
# source lists.ml:31:1511707
const t57322_g = let
    t57323_ar = t5809_g("TL(CONS (h:A) t) = t")
    (((t43648_g))(t54848_g))(t57323_ar)
end
# source lists.ml:34:1511784
const t57324_g = let
    t57325_ar = t5809_g("(!l:(A)list. APPEND [] l = l) /\\\n   (!h t l. APPEND (CONS h t) l = CONS h (APPEND t l))")
    (((t43648_g))(t54848_g))(t57325_ar)
end
# source lists.ml:38:1511932
const t57326_g = let
    t57327_ar = t5809_g("(REVERSE [] = []) /\\\n   (REVERSE (CONS (x:A) l) = APPEND (REVERSE l) [x])")
    (((t43648_g))(t54848_g))(t57327_ar)
end
# source lists.ml:42:1512067
const t57328_g = let
    t57329_ar = t5809_g("(LENGTH [] = 0) /\\\n   (!h:A. !t. LENGTH (CONS h t) = SUC (LENGTH t))")
    (((t43648_g))(t54848_g))(t57329_ar)
end
# source lists.ml:46:1512196
const t57330_g = let
    t57331_ar = t5809_g("(!f:A->B. MAP f NIL = NIL) /\\\n   (!f h t. MAP f (CONS h t) = CONS (f h) (MAP f t))")
    (((t43648_g))(t54848_g))(t57331_ar)
end
# source lists.ml:50:1512336
const t57332_g = let
    t57333_ar = t5809_g("LAST (CONS (h:A) t) = if t = [] then h else LAST t")
    (((t43648_g))(t54848_g))(t57333_ar)
end
# source lists.ml:53:1512445
const t57334_g = let
    t57335_ar = t5809_g("(BUTLAST [] = []) /\\\n  (BUTLAST (CONS (h:A) t) = if t = [] then [] else CONS h (BUTLAST t))")
    (((t43648_g))(t54848_g))(t57335_ar)
end
# source lists.ml:57:1512597
const t57336_g = let
    t57337_ar = t5809_g("(REPLICATE 0 (x:A) = []) /\\\n   (REPLICATE (SUC n) x = CONS x (REPLICATE n x))")
    (((t43648_g))(t43194_g))(t57337_ar)
end
# source lists.ml:61:1512737
const t57338_g = let
    t57339_ar = t5809_g("(NULL [] = T) /\\\n   (NULL (CONS (h:A) t) = F)")
    (((t43648_g))(t54848_g))(t57339_ar)
end
# source lists.ml:65:1512841
const t57340_g = let
    t57341_ar = t5809_g("(ALL P [] = T) /\\\n   (ALL P (CONS (h:A) t) <=> P h /\\ ALL P t)")
    (((t43648_g))(t54848_g))(t57341_ar)
end
# source lists.ml:69:1512961
const t57342_g = let
    t57343_ar = t5809_g("(EX P [] = F) /\\\n   (EX P (CONS (h:A) t) <=> P h \\/ EX P t)")
    (((t43648_g))(t54848_g))(t57343_ar)
end
# source lists.ml:73:1513077
const t57344_g = let
    t57345_ar = t5809_g("(ITLIST (f:A->B->B) [] b = b) /\\\n   (ITLIST f (CONS h t) b = f h (ITLIST f t b))")
    (((t43648_g))(t54848_g))(t57345_ar)
end
# source lists.ml:77:1513218
const t57346_g = let
    t57347_ar = t5809_g("(MEM (x:A) [] <=> F) /\\\n   (MEM x (CONS h t) <=> (x = h) \\/ MEM x t)")
    (((t43648_g))(t54848_g))(t57347_ar)
end
# source lists.ml:81:1513344
const t57348_g = let
    t57349_ar = t5809_g("(ALL2 (P:A->B->bool) [] l2 <=> (l2 = [])) /\\\n   (ALL2 P (CONS h1 t1) l2 <=>\n        if l2 = [] then F\n        else P h1 (HD l2) /\\ ALL2 P t1 (TL l2))")
    (((t43648_g))(t54848_g))(t57349_ar)
end
# source lists.ml:87:1513556
const t57350_g = let
    t57351_c = t55844_g("list")
    t57352_ar = PCons(t57351_c, PCons(t57348_g, PCons(t57320_g, PCons(t57322_g, NIL))))
    t57353_tp = t11320_g(t57352_ar)
    t57354_tp = t5809_g("(ALL2 (P:A->B->bool) [] [] <=> T) /\\\n   (ALL2 P (CONS h1 t1) [] <=> F) /\\\n   (ALL2 P [] (CONS h2 t2) <=> F) /\\\n   (ALL2 P (CONS h1 t1) (CONS h2 t2) <=> P h1 h2 /\\ ALL2 P t1 t2)")
    t57355_ar = (t57354_tp, t57353_tp)
    t9927_g(t57355_ar)
end
# source lists.ml:94:1513812
const t57356_g = let
    t57357_ar = t5809_g("(MAP2 (f:A->B->C) [] l = []) /\\\n   (MAP2 f (CONS h1 t1) l = CONS (f h1 (HD l)) (MAP2 f t1 (TL l)))")
    (((t43648_g))(t54848_g))(t57357_ar)
end
# source lists.ml:98:1513973
const t57358_g = let
    t57359_tp = t11320_g(PCons(t57356_g, PCons(t57320_g, PCons(t57322_g, NIL))))
    t57360_tp = t5809_g("(MAP2 (f:A->B->C) [] [] = []) /\\\n   (MAP2 f (CONS h1 t1) (CONS h2 t2) = CONS (f h1 h2) (MAP2 f t1 t2))")
    t57361_ar = (t57360_tp, t57359_tp)
    t9927_g(t57361_ar)
end
# source lists.ml:103:1514134
const t57362_g = let
    t57363_ar = t5809_g("(EL 0 l :A = HD l) /\\\n   (EL (SUC n) l = EL n (TL l))")
    (((t43648_g))(t43194_g))(t57363_ar)
end
# source lists.ml:107:1514243
const t57364_g = let
    t57365_ar = t5809_g("(FILTER (P:A->bool) [] = []) /\\\n   (FILTER P (CONS h t) = if P h then CONS h (FILTER P t) else FILTER P t)")
    (((t43648_g))(t54848_g))(t57365_ar)
end
# source lists.ml:111:1514410
const t57366_g = let
    t57367_ar = t5809_g("ASSOC a (CONS (h:A#B) t) = if FST h = a then SND h else ASSOC a t")
    (((t43648_g))(t54848_g))(t57367_ar)
end
# source lists.ml:114:1514535
const t57368_g = let
    t57369_ar = t5809_g("(ITLIST2 (f:A->B->C->C) [] l2 b = b) /\\\n   (ITLIST2 f (CONS h1 t1) l2 b = f h1 (HD l2) (ITLIST2 f t1 (TL l2) b))")
    (((t43648_g))(t54848_g))(t57369_ar)
end
# source lists.ml:118:1514713
const t57370_g = let
    t57371_tp = t11320_g(PCons(t57368_g, PCons(t57320_g, PCons(t57322_g, NIL))))
    t57372_tp = t5809_g("(ITLIST2 (f:A->B->C->C) [] [] b = b) /\\\n   (ITLIST2 f (CONS h1 t1) (CONS h2 t2) b = f h1 h2 (ITLIST2 f t1 t2 b))")
    t57373_ar = (t57372_tp, t57371_tp)
    t9927_g(t57373_ar)
end
# source lists.ml:123:1514890
const t57374_g = let
    t57375_ar = t5809_g("(ZIP [] l2 :(A#B)list = []) /\\\n   (ZIP (CONS h1 t1) l2:(A#B)list = CONS (h1,HD l2) (ZIP t1 (TL l2)))")
    (((t43648_g))(t54848_g))(t57375_ar)
end
# source lists.ml:127:1515052
const t57376_g = let
    t57377_tp = t11320_g(PCons(t57374_g, PCons(t57320_g, PCons(t57322_g, NIL))))
    t57378_tp = t5809_g("(ZIP [] [] :(A#B)list = []) /\\\n   (ZIP (CONS h1 t1) (CONS h2 t2) :(A#B)list = CONS (h1,h2) (ZIP t1 t2))")
    t57379_ar = (t57378_tp, t57377_tp)
    t9927_g(t57379_ar)
end
# source lists.ml:132:1515212
const t57380_g = let
    t57381_ar = t5809_g("(ALLPAIRS (f:A->B->bool) [] l <=> T) /\\\n   (ALLPAIRS f (CONS h t) l <=> ALL (f h) l /\\ ALLPAIRS f t l)")
    (((t43648_g))(t54848_g))(t57381_ar)
end
# source lists.ml:136:1515377
const t57382_g = let
    t57383_ar = t5809_g("(PAIRWISE (r:A->A->bool) [] <=> T) /\\\n   (PAIRWISE (r:A->A->bool) (CONS h t) <=> ALL (r h) t /\\ PAIRWISE r t)")
    (((t43648_g))(t54848_g))(t57383_ar)
end
# source lists.ml:140:1515549
const t57384_g = let
    t57385_ar = t5809_g("list_of_seq (s:num->A) 0 = [] /\\\n  list_of_seq s (SUC n) = APPEND (list_of_seq s n) [s n]")
    (((t43648_g))(t43194_g))(t57385_ar)
end
# source lists.ml:148:1515943
const t57386_g = let
    t57387_c = t55844_g("list")
    t57388_ar = PCons(t57387_c, NIL)
    t57389_tp = t11320_g(t57388_ar)
    t57390_tp = t5809_g("!(h:A) t. ~(CONS h t = [])")
    t57391_ar = (t57390_tp, t57389_tp)
    t9927_g(t57391_ar)
end
# source lists.ml:152:1516039
const t57392_g = let
    t57393_tp = t11320_g(PCons(t57332_g, PCons(t57386_g, NIL)))
    t57394_tp = t5809_g("(LAST [h:A] = h) /\\\n   (LAST (CONS h (CONS k t)) = LAST (CONS k t))")
    t57395_ar = (t57394_tp, t57393_tp)
    t9927_g(t57395_ar)
end
# source lists.ml:157:1516175
const t57396_g = let
    t57397_ar = ((t11330_g))(PCons(t57324_g, NIL))
    t57398_tp = (((t8548_g))(t57309_g))(t57397_ar)
    t57399_tp = t5809_g("!l:A list. APPEND l [] = l")
    t57400_ar = (t57399_tp, t57398_tp)
    t9927_g(t57400_ar)
end
# source lists.ml:161:1516281
const t57401_g = let
    t57402_ar = ((t11330_g))(PCons(t57324_g, NIL))
    t57403_tp = (((t8548_g))(t57309_g))(t57402_ar)
    t57404_tp = t5809_g("!(l:A list) m n. APPEND l (APPEND m n) = APPEND (APPEND l m) n")
    t57405_ar = (t57404_tp, t57403_tp)
    t9927_g(t57405_ar)
end
# source lists.ml:165:1516425
const t57406_g = let
    t57407_ar = ((t11330_g))(PCons(t57324_g, PCons(t57326_g, PCons(t57396_g, PCons(t57401_g, NIL)))))
    t57408_tp = (((t8548_g))(t57309_g))(t57407_ar)
    t57409_tp = t5809_g("!(l:A list) m. REVERSE (APPEND l m) = APPEND (REVERSE m) (REVERSE l)")
    t57410_ar = (t57409_tp, t57408_tp)
    t9927_g(t57410_ar)
end
# source lists.ml:170:1516614
const t57411_g = let
    t57412_ar = ((t11330_g))(PCons(t57326_g, PCons(t57406_g, PCons(t57324_g, NIL))))
    t57413_tp = (((t8548_g))(t57309_g))(t57412_ar)
    t57414_tp = t5809_g("!l:A list. REVERSE(REVERSE l) = l")
    t57415_ar = (t57414_tp, t57413_tp)
    t9927_g(t57415_ar)
end
# source lists.ml:174:1516757
const t57416_g = let
    t57417_tp = t17435_g(PCons(t57411_g, PCons(t57326_g, NIL)))
    t57418_tp = t5809_g("!l:A list. REVERSE l = [] <=> l = []")
    t57419_ar = (t57418_tp, t57417_tp)
    t9927_g(t57419_ar)
end
# source lists.ml:178:1516870
const t57420_g = let
    t57421_c = t55847_g("list")
    t57422_ar = PCons(t57421_c, NIL)
    t57423_tp = t11320_g(t57422_ar)
    t57424_tp = t5809_g("!(h1:A) h2 t1 t2. (CONS h1 t1 = CONS h2 t2) <=> (h1 = h2) /\\ (t1 = t2)")
    t57425_ar = (t57424_tp, t57423_tp)
    t9927_g(t57425_ar)
end
# source lists.ml:182:1517004
const t57426_g = let
    t57427_ar = t17435_g(NIL)
    t57428_ar = t11320_g(PCons(t57420_g, PCons(t57386_g, NIL)))
    t57429_ar = (((t8548_g))(t57309_g))(t57428_ar)
    t57430_tp = (((t8548_g))(t57429_ar))(t57427_ar)
    t57431_tp = t5809_g("!l:(A)list. (l = []) \\/ ?h t. l = CONS h t")
    t57432_ar = (t57431_tp, t57430_tp)
    t9927_g(t57432_ar)
end
# source lists.ml:187:1517156
const t57433_g = let
    t57434_ar = t11320_g(PCons(t57362_g, PCons(t57320_g, PCons(t57322_g, PCons(t44023_g, PCons(t44014_g, PCons(t11505_g, NIL)))))))
    t57435_ar = t5809_g("(!n. P n) <=> P 0 /\\ (!n. P(SUC n))")
    t57436_c = t17440_g(PCons(t43200_g, NIL), t57435_ar)
    t57437_ar = PCons(t57436_c, NIL)
    t57438_ar = (((t301_g))(t5977_g))(t5977_g)
    t57439_ar = t11311_g(t57438_ar, t57437_ar)
    t57440_ar = ((t11330_g))(PCons(t42965_g, NIL))
    t57441_c = ((t6550_g))(t43984_g)
    t57442_c = PCons(t57441_c, PCons(t43185_g, NIL))
    t57443_c = PCons(t57328_g, t57442_c)
    t57444_c = PCons(t57420_g, t57443_c)
    t57445_ar = PCons(t57386_g, t57444_c)
    t57446_ar = t11320_g(t57445_ar)
    t57447_ar = ((t8574_g))(t57309_g)
    t57448_ar = (((t8548_g))(t57447_ar))(t57446_ar)
    t57449_ar = (((t8548_g))(t57448_ar))(t57440_ar)
    t57450_ar = (((t8548_g))(t57449_ar))(t57439_ar)
    t57451_tp = (((t8548_g))(t57450_ar))(t57434_ar)
    t57452_tp = t5809_g("!l1 l2:A list.\n        l1 = l2 <=>\n        LENGTH l1 = LENGTH l2 /\\ !n. n < LENGTH l2 ==> EL n l1 = EL n l2")
    t57453_ar = (t57452_tp, t57451_tp)
    t9927_g(t57453_ar)
end
# source lists.ml:198:1517585
const t57454_g = let
    t57455_ar = ((t11330_g))(PCons(t57324_g, PCons(t57328_g, PCons(t43735_g, NIL))))
    t57456_tp = (((t8548_g))(t57309_g))(t57455_ar)
    t57457_tp = t5809_g("!(l:A list) m. LENGTH(APPEND l m) = LENGTH l + LENGTH m")
    t57458_ar = (t57457_tp, t57456_tp)
    t9927_g(t57458_ar)
end
# source lists.ml:202:1517744
const t57459_g = let
    t57460_ar = ((t11330_g))(PCons(t57330_g, PCons(t57324_g, NIL)))
    t57461_ar = (((t8548_g))(t9225_g))(t57309_g)
    t57462_tp = (((t8548_g))(t57461_ar))(t57460_ar)
    t57463_tp = t5809_g("!f:A->B. !l1 l2. MAP f (APPEND l1 l2) = APPEND (MAP f l1) (MAP f l2)")
    t57464_ar = (t57463_tp, t57462_tp)
    t9927_g(t57464_ar)
end
# source lists.ml:206:1517910
const t57465_g = let
    t57466_ar = ((t11330_g))(PCons(t57330_g, PCons(t57328_g, NIL)))
    t57467_tp = (((t8548_g))(t57309_g))(t57466_ar)
    t57468_tp = t5809_g("!l. !f:A->B. LENGTH (MAP f l) = LENGTH l")
    t57469_ar = (t57468_tp, t57467_tp)
    t9927_g(t57469_ar)
end
# source lists.ml:210:1518035
const t57470_g = let
    t57471_ar = t11320_g(PCons(t57328_g, PCons(t57386_g, PCons(t43185_g, NIL))))
    t57472_tp = (((t8548_g))(t57309_g))(t57471_ar)
    t57473_tp = t5809_g("!l:A list. (LENGTH l = 0) <=> (l = [])")
    t57474_ar = (t57473_tp, t57472_tp)
    t9927_g(t57474_ar)
end
# source lists.ml:214:1518175
const t57475_g = let
    t57476_ar = t17435_g(NIL)
    t57477_ar = ((t11330_g))(PCons(t42965_g, PCons(t57420_g, NIL)))
    t57478_ar = t11320_g(PCons(t57328_g, PCons(t43185_g, PCons(t57386_g, NIL))))
    t57479_ar = (((t8548_g))(t57309_g))(t57478_ar)
    t57480_ar = (((t8548_g))(t57479_ar))(t57477_ar)
    t57481_tp = (((t8548_g))(t57480_ar))(t57476_ar)
    t57482_tp = t5809_g("!(l:A list) n. LENGTH l = SUC n <=> ?h t. (l = CONS h t) /\\ (LENGTH t = n)")
    t57483_ar = (t57482_tp, t57481_tp)
    t9927_g(t57483_ar)
end
# source lists.ml:219:1518410
const t57484_g = let
    t57485_ar = t11320_g(PCons(t43735_g, PCons(t43829_g, NIL)))
    t57486_ar = ((t11330_g))(PCons(t57326_g, PCons(t57454_g, PCons(t57328_g, NIL))))
    t57487_ar = (((t8548_g))(t57309_g))(t57486_ar)
    t57488_tp = (((t8548_g))(t57487_ar))(t57485_ar)
    t57489_tp = t5809_g("!l:A list. LENGTH(REVERSE l) = LENGTH l")
    t57490_ar = (t57489_tp, t57488_tp)
    t9927_g(t57490_ar)
end
# source lists.ml:225:1518605
const t57491_g = let
    t57492_ar = ((t11330_g))(PCons(t57330_g, PCons(t14248_g, NIL)))
    t57493_ar = (((t8548_g))(t9225_g))(t9225_g)
    t57494_ar = (((t8548_g))(t57493_ar))(t57309_g)
    t57495_tp = (((t8548_g))(t57494_ar))(t57492_ar)
    t57496_tp = t5809_g("!f:A->B. !g:B->C. !l. MAP (g o f) l = MAP g (MAP f l)")
    t57497_ar = (t57496_tp, t57495_tp)
    t9927_g(t57497_ar)
end
# source lists.ml:230:1518765
const t57498_g = let
    t57499_ar = ((t17434_g))(NIL)
    t57500_ar = t11320_g(PCons(t57330_g, PCons(t57340_g, NIL)))
    t57501_ar = (((t8548_g))(t9225_g))(t9225_g)
    t57502_ar = (((t8548_g))(t57501_ar))(t57309_g)
    t57503_ar = (((t8548_g))(t57502_ar))(t57500_ar)
    t57504_tp = (((t8548_g))(t57503_ar))(t57499_ar)
    t57505_tp = t5809_g("!(f:A->B) g l. ALL (\\x. f x = g x) l ==> (MAP f l = MAP g l)")
    t57506_ar = (t57505_tp, t57504_tp)
    t9927_g(t57506_ar)
end
# source lists.ml:235:1518948
const t57507_g = let
    t57508_ar = ((t17434_g))(NIL)
    t57509_ar = t11320_g(PCons(t57346_g, PCons(t57340_g, NIL)))
    t57510_ar = (((t8548_g))(t9225_g))(t9225_g)
    t57511_ar = (((t8548_g))(t57510_ar))(t57309_g)
    t57512_ar = (((t8548_g))(t57511_ar))(t57509_ar)
    t57513_tp = (((t8548_g))(t57512_ar))(t57508_ar)
    t57514_tp = t5809_g("!P Q l:A list. (!x. MEM x l /\\ P x ==> Q x) /\\ ALL P l ==> ALL Q l")
    t57515_ar = (t57514_tp, t57513_tp)
    t9927_g(t57515_ar)
end
# source lists.ml:240:1519138
const t57516_g = let
    t57517_ar = ((t11330_g))(PCons(t57342_g, PCons(t57340_g, PCons(t13762_g, NIL))))
    t57518_ar = (((t8548_g))(t9225_g))(t57309_g)
    t57519_tp = (((t8548_g))(t57518_ar))(t57517_ar)
    t57520_tp = t5809_g("!P l:A list. ~(EX P l) <=> ALL (\\x. ~(P x)) l")
    t57521_ar = (t57520_tp, t57519_tp)
    t9927_g(t57521_ar)
end
# source lists.ml:245:1519290
const t57522_g = let
    t57523_ar = ((t11330_g))(PCons(t57342_g, PCons(t57340_g, PCons(t13762_g, NIL))))
    t57524_ar = (((t8548_g))(t9225_g))(t57309_g)
    t57525_tp = (((t8548_g))(t57524_ar))(t57523_ar)
    t57526_tp = t5809_g("!P l:A list. ~(ALL P l) <=> EX (\\x. ~(P x)) l")
    t57527_ar = (t57526_tp, t57525_tp)
    t9927_g(t57527_ar)
end
# source lists.ml:250:1519443
const t57528_g = let
    t57529_ar = ((t11330_g))(PCons(t57340_g, PCons(t57330_g, PCons(t14248_g, NIL))))
    t57530_ar = (((t8548_g))(t9225_g))(t9225_g)
    t57531_ar = (((t8548_g))(t57530_ar))(t57309_g)
    t57532_tp = (((t8548_g))(t57531_ar))(t57529_ar)
    t57533_tp = t5809_g("!P (f:A->B) l. ALL P (MAP f l) <=> ALL (P o f) l")
    t57534_ar = (t57533_tp, t57532_tp)
    t9927_g(t57534_ar)
end
# source lists.ml:255:1519605
const t57535_g = let
    t57536_ar = ((t11330_g))(NIL)
    t57537_ar = ((t8739_g))(t9360_g)
    t57538_ar = t11320_g(PCons(t57340_g, NIL))
    t57539_ar = (((t8548_g))(t57309_g))(t57538_ar)
    t57540_ar = (((t8548_g))(t57539_ar))(t9550_g)
    t57541_ar = (((t8548_g))(t57540_ar))(t8975_g)
    t57542_ar = (((t8548_g))(t57541_ar))(t57537_ar)
    t57543_tp = (((t8548_g))(t57542_ar))(t57536_ar)
    t57544_tp = t5809_g("!l:A list.\n        ALL R l /\\ (!x. R x ==> (P x <=> Q x)) ==> (ALL P l <=> ALL Q l)")
    t57545_ar = (t57544_tp, t57543_tp)
    t9927_g(t57545_ar)
end
# source lists.ml:262:1519844
const t57546_g = let
    t57547_ar = ((t11330_g))(PCons(t57340_g, NIL))
    t57548_tp = (((t8548_g))(t57309_g))(t57547_ar)
    t57549_tp = t5809_g("!l:A list. ALL (\\x. T) l")
    t57550_ar = (t57549_tp, t57548_tp)
    t9927_g(t57550_ar)
end
# source lists.ml:266:1519940
const t57551_g = let
    t57552_ar = ((t17434_g))(NIL)
    t57553_ar = ((t11330_g))(PCons(t57330_g, PCons(t57350_g, PCons(t57420_g, NIL))))
    t57554_ar = ((t8574_g))(t57309_g)
    t57555_ar = (((t8548_g))(t9225_g))(t57554_ar)
    t57556_ar = (((t8548_g))(t57555_ar))(t57553_ar)
    t57557_tp = (((t8548_g))(t57556_ar))(t57552_ar)
    t57558_tp = t5809_g("!(f:A->B) l m. ALL2 (\\x y. f x = f y) l m ==> MAP f l = MAP f m")
    t57559_ar = (t57558_tp, t57557_tp)
    t9927_g(t57559_ar)
end
# source lists.ml:272:1520141
const t57560_g = let
    t57561_ar = ((t11330_g))(PCons(t57350_g, PCons(t57330_g, PCons(t57340_g, NIL))))
    t57562_ar = (((t8548_g))(t9225_g))(t9225_g)
    t57563_ar = (((t8548_g))(t57562_ar))(t57309_g)
    t57564_tp = (((t8548_g))(t57563_ar))(t57561_ar)
    t57565_tp = t5809_g("!P (f:A->B) l. ALL2 P (MAP f l) l <=> ALL (\\a. P (f a) a) l")
    t57566_ar = (t57565_tp, t57564_tp)
    t9927_g(t57566_ar)
end
# source lists.ml:277:1520314
const t57567_g = let
    t57568_ar = ((t11330_g))(NIL)
    t57569_ar = ((t8739_g))(t9360_g)
    t57570_ar = ((t11330_g))(NIL)
    t57571_ar = ((t8574_g))(t9550_g)
    t57572_ar = t11320_g(PCons(t57340_g, PCons(t57330_g, PCons(t57420_g, NIL))))
    t57573_ar = (((t8548_g))(t57309_g))(t57572_ar)
    t57574_ar = (((t8548_g))(t57573_ar))(t57571_ar)
    t57575_ar = (((t8548_g))(t57574_ar))(t57570_ar)
    t57576_ar = (((t8548_g))(t57575_ar))(t57569_ar)
    t57577_tp = (((t8548_g))(t57576_ar))(t57568_ar)
    t57578_tp = t5809_g("!l (f:A->A). ALL (\\x. f(x) = x) l ==> (MAP f l = l)")
    t57579_ar = (t57578_tp, t57577_tp)
    t9927_g(t57579_ar)
end
# source lists.ml:283:1520556
const t57580_g = let
    t57581_ar = t11320_g(PCons(t11505_g, NIL))
    t57582_ar = ((t11330_g))(PCons(t57340_g, PCons(t57350_g, NIL)))
    t57583_ar = ((t11330_g))(PCons(t57340_g, PCons(t57350_g, NIL)))
    t57584_ar = (((t8548_g))(t57309_g))(t57583_ar)
    t57585_ar = (((t8548_g))(t57584_ar))(t57309_g)
    t57586_ar = (((t8548_g))(t57585_ar))(t57582_ar)
    t57587_tp = (((t8548_g))(t57586_ar))(t57581_ar)
    t57588_tp = t5809_g("!l m P Q. ALL2 (\\(x:A) (y:B). P x /\\ Q x y) l m <=> ALL P l /\\ ALL2 Q l m")
    t57589_ar = (t57588_tp, t57587_tp)
    t9927_g(t57589_ar)
end
# source lists.ml:289:1520800
const t57590_g = let
    t57591_ar = ((t11330_g))(PCons(t57344_g, PCons(t57324_g, NIL)))
    t57592_ar = (((t8548_g))(t9225_g))(t9225_g)
    t57593_ar = (((t8548_g))(t57592_ar))(t57309_g)
    t57594_tp = (((t8548_g))(t57593_ar))(t57591_ar)
    t57595_tp = t5809_g("!(f:A->B->B) a l1 l2.\n        ITLIST f (APPEND l1 l2) a = ITLIST f l1 (ITLIST f l2 a)")
    t57596_ar = (t57595_tp, t57594_tp)
    t9927_g(t57596_ar)
end
# source lists.ml:295:1521004
const t57597_g = let
    t57598_tp = t11320_g(PCons(t57590_g, PCons(t57344_g, NIL)))
    t57599_tp = t5809_g("!(f:A->B->B) l. ITLIST f (APPEND l [a]) b = ITLIST f l (f a b)")
    t57600_ar = (t57599_tp, t57598_tp)
    t9927_g(t57600_ar)
end
# source lists.ml:299:1521138
const t57601_g = let
    t57602_ar = ((t17434_g))(NIL)
    t57603_ar = t11320_g(PCons(t57340_g, NIL))
    t57604_ar = (((t8548_g))(t9225_g))(t9225_g)
    t57605_ar = (((t8548_g))(t57604_ar))(t57309_g)
    t57606_ar = (((t8548_g))(t57605_ar))(t57603_ar)
    t57607_tp = (((t8548_g))(t57606_ar))(t57602_ar)
    t57608_tp = t5809_g("!P Q (l:A list). ALL (\\x. P x ==> Q x) l /\\ ALL P l ==> ALL Q l")
    t57609_ar = (t57608_tp, t57607_tp)
    t9927_g(t57609_ar)
end
# source lists.ml:304:1521319
const t57610_g = let
    t57611_ar = ((t11330_g))(PCons(t57340_g, PCons(t11505_g, NIL)))
    t57612_ar = ((t6261_g))(t6323_g)
    t57613_ar = ((t8871_g))(t57612_ar)
    t57614_ar = (((t8548_g))(t57613_ar))(t57309_g)
    t57615_tp = (((t8548_g))(t57614_ar))(t57611_ar)
    t57616_tp = t5809_g("!l:A list. ALL P l /\\ ALL Q l <=> ALL (\\x. P x /\\ Q x) l")
    t57617_ar = (t57616_tp, t57615_tp)
    t9927_g(t57617_ar)
end
# source lists.ml:309:1521501
const t57618_g = let
    t57619_ar = ((t17434_g))(NIL)
    t57620_ar = t11320_g(PCons(t57346_g, PCons(t57342_g, NIL)))
    t57621_ar = (((t8548_g))(t9225_g))(t9225_g)
    t57622_ar = (((t8548_g))(t57621_ar))(t57309_g)
    t57623_ar = (((t8548_g))(t57622_ar))(t57620_ar)
    t57624_tp = (((t8548_g))(t57623_ar))(t57619_ar)
    t57625_tp = t5809_g("!P Q (l:A list). (!x. MEM x l /\\ P x ==> Q x) /\\ EX P l ==> EX Q l")
    t57626_ar = (t57625_tp, t57624_tp)
    t9927_g(t57626_ar)
end
# source lists.ml:314:1521689
const t57627_g = let
    t57628_ar = ((t17434_g))(NIL)
    t57629_ar = t11320_g(PCons(t57340_g, PCons(t57346_g, NIL)))
    t57630_ar = (((t8548_g))(t9225_g))(t57309_g)
    t57631_ar = (((t8548_g))(t57630_ar))(t57629_ar)
    t57632_tp = (((t8548_g))(t57631_ar))(t57628_ar)
    t57633_tp = t5809_g("!P (l:A list). (!x. MEM x l ==> P x) <=> ALL P l")
    t57634_ar = (t57633_tp, t57632_tp)
    t9927_g(t57634_ar)
end
# source lists.ml:319:1521848
const t57635_g = let
    t57636_ar = ((t11330_g))(PCons(t57328_g, PCons(t57336_g, NIL)))
    t57637_tp = (((t8548_g))(t43188_g))(t57636_ar)
    t57638_tp = t5809_g("!n x:A. LENGTH(REPLICATE n x) = n")
    t57639_ar = (t57638_tp, t57637_tp)
    t9927_g(t57639_ar)
end
# source lists.ml:323:1521973
const t57640_g = let
    t57641_ar = t17435_g(NIL)
    t57642_ar = ((t11330_g))(PCons(t57346_g, PCons(t57336_g, PCons(t43185_g, NIL))))
    t57643_ar = (((t8548_g))(t43188_g))(t57642_ar)
    t57644_tp = (((t8548_g))(t57643_ar))(t57641_ar)
    t57645_tp = t5809_g("!n x y:A. MEM x (REPLICATE n y) <=> x = y /\\ ~(n = 0)")
    t57646_ar = (t57645_tp, t57644_tp)
    t9927_g(t57646_ar)
end
# source lists.ml:328:1522140
const t57647_g = let
    t57648_ar = ((t11330_g))(PCons(t57330_g, PCons(t57342_g, PCons(t14248_g, NIL))))
    t57649_ar = (((t8548_g))(t9225_g))(t9225_g)
    t57650_ar = (((t8548_g))(t57649_ar))(t57309_g)
    t57651_tp = (((t8548_g))(t57650_ar))(t57648_ar)
    t57652_tp = t5809_g("!P (f:A->B) l. EX P (MAP f l) <=> EX (P o f) l")
    t57653_ar = (t57652_tp, t57651_tp)
    t9927_g(t57653_ar)
end
# source lists.ml:333:1522298
const t57654_g = let
    t57655_ar = ((t17434_g))(NIL)
    t57656_ar = ((t11330_g))(PCons(t57342_g, NIL))
    t57657_ar = (((t8548_g))(t9225_g))(t57309_g)
    t57658_ar = (((t8548_g))(t57657_ar))(t57656_ar)
    t57659_tp = (((t8548_g))(t57658_ar))(t57655_ar)
    t57660_tp = t5809_g("!(P:A->B->bool) l. (?x. EX (P x) l) <=> EX (\\s. ?x. P x s) l")
    t57661_ar = (t57660_tp, t57659_tp)
    t9927_g(t57661_ar)
end
# source lists.ml:338:1522469
const t57662_g = let
    t57663_ar = ((t17434_g))(NIL)
    t57664_ar = ((t11330_g))(PCons(t57340_g, NIL))
    t57665_ar = (((t8548_g))(t9225_g))(t57309_g)
    t57666_ar = (((t8548_g))(t57665_ar))(t57664_ar)
    t57667_tp = (((t8548_g))(t57666_ar))(t57663_ar)
    t57668_tp = t5809_g("!(P:A->B->bool) l. (!x. ALL (P x) l) <=> ALL (\\s. !x. P x s) l")
    t57669_ar = (t57668_tp, t57667_tp)
    t9927_g(t57669_ar)
end
# source lists.ml:343:1522644
const t57670_g = let
    t57671_ar = ((t11330_g))(PCons(t57346_g, PCons(t57324_g, PCons(t11514_g, NIL))))
    t57672_ar = (((t8548_g))(t9225_g))(t57309_g)
    t57673_tp = (((t8548_g))(t57672_ar))(t57671_ar)
    t57674_tp = t5809_g("!(x:A) l1 l2. MEM x (APPEND l1 l2) <=> MEM x l1 \\/ MEM x l2")
    t57675_ar = (t57674_tp, t57673_tp)
    t9927_g(t57675_ar)
end
# source lists.ml:347:1522811
const t57676_g = let
    t57677_ar = t17435_g(NIL)
    t57678_ar = ((t11330_g))(PCons(t57346_g, PCons(t57330_g, NIL)))
    t57679_ar = (((t8548_g))(t9225_g))(t9225_g)
    t57680_ar = (((t8548_g))(t57679_ar))(t57309_g)
    t57681_ar = (((t8548_g))(t57680_ar))(t57678_ar)
    t57682_tp = (((t8548_g))(t57681_ar))(t57677_ar)
    t57683_tp = t5809_g("!(f:A->B) y l. MEM y (MAP f l) <=> ?x. MEM x l /\\ (y = f x)")
    t57684_ar = (t57683_tp, t57682_tp)
    t9927_g(t57684_ar)
end
# source lists.ml:352:1522994
const t57685_g = let
    t57686_ar = ((t11330_g))(PCons(t57324_g, NIL))
    t57687_ar = ((t11330_g))(PCons(t57364_g, PCons(t57324_g, NIL)))
    t57688_ar = (((t8548_g))(t9225_g))(t57309_g)
    t57689_ar = (((t8548_g))(t57688_ar))(t57687_ar)
    t57690_ar = (((t8548_g))(t57689_ar))(t9225_g)
    t57691_ar = (((t8548_g))(t57690_ar))(t14101_g)
    t57692_tp = (((t8548_g))(t57691_ar))(t57686_ar)
    t57693_tp = t5809_g("!(P:A->bool) l1 l2.\n        FILTER P (APPEND l1 l2) = APPEND (FILTER P l1) (FILTER P l2)")
    t57694_ar = (t57693_tp, t57692_tp)
    t9927_g(t57694_ar)
end
# source lists.ml:358:1523250
const t57695_g = let
    t57696_ar = t11320_g(PCons(t57330_g, NIL))
    t57697_ar = ((t11330_g))(PCons(t57330_g, PCons(t57364_g, PCons(t14248_g, NIL))))
    t57698_ar = (((t8548_g))(t9225_g))(t9225_g)
    t57699_ar = (((t8548_g))(t57698_ar))(t57309_g)
    t57700_ar = (((t8548_g))(t57699_ar))(t57697_ar)
    t57701_ar = (((t8548_g))(t57700_ar))(t14101_g)
    t57702_tp = (((t8548_g))(t57701_ar))(t57696_ar)
    t57703_tp = t5809_g("!P (f:A->B) l. FILTER P (MAP f l) = MAP f (FILTER (P o f) l)")
    t57704_ar = (t57703_tp, t57702_tp)
    t9927_g(t57704_ar)
end
# source lists.ml:364:1523474
const t57705_g = let
    t57706_ar = ((t17434_g))(NIL)
    t57707_ar = ((t11330_g))(PCons(t57346_g, NIL))
    t57708_ar = ((t11330_g))(PCons(t57346_g, PCons(t57364_g, NIL)))
    t57709_ar = (((t8548_g))(t9225_g))(t57309_g)
    t57710_ar = (((t8548_g))(t57709_ar))(t57708_ar)
    t57711_ar = (((t8548_g))(t57710_ar))(t9225_g)
    t57712_ar = (((t8548_g))(t57711_ar))(t14101_g)
    t57713_ar = (((t8548_g))(t57712_ar))(t57707_ar)
    t57714_tp = (((t8548_g))(t57713_ar))(t57706_ar)
    t57715_tp = t5809_g("!P l (x:A). MEM x (FILTER P l) <=> P x /\\ MEM x l")
    t57716_ar = (t57715_tp, t57714_tp)
    t9927_g(t57716_ar)
end
# source lists.ml:370:1523705
const t57717_g = let
    t57718_ar = ((t17434_g))(PCons(t44077_g, PCons(t43982_g, NIL)))
    t57719_ar = ((t11330_g))(PCons(t57328_g, PCons(t44010_g, NIL)))
    t57720_ar = ((t11330_g))(PCons(t57364_g, PCons(t44027_g, NIL)))
    t57721_ar = (((t8548_g))(t9225_g))(t57309_g)
    t57722_ar = (((t8548_g))(t57721_ar))(t57720_ar)
    t57723_ar = (((t8548_g))(t57722_ar))(t14101_g)
    t57724_ar = (((t8548_g))(t57723_ar))(t57719_ar)
    t57725_tp = (((t8548_g))(t57724_ar))(t57718_ar)
    t57726_tp = t5809_g("!P l:A list. LENGTH(FILTER P l) <= LENGTH l")
    t57727_ar = (t57726_tp, t57725_tp)
    t9927_g(t57727_ar)
end
# source lists.ml:376:1523947
const t57728_g = let
    t57729_ar = ((t17434_g))(NIL)
    t57730_ar = ((t11330_g))(PCons(t57342_g, PCons(t57346_g, NIL)))
    t57731_ar = (((t8548_g))(t9225_g))(t57309_g)
    t57732_ar = (((t8548_g))(t57731_ar))(t57730_ar)
    t57733_tp = (((t8548_g))(t57732_ar))(t57729_ar)
    t57734_tp = t5809_g("!P (l:A list). (?x. P x /\\ MEM x l) <=> EX P l")
    t57735_ar = (t57734_tp, t57733_tp)
    t9927_g(t57735_ar)
end
# source lists.ml:381:1524106
const t57736_g = let
    t57737_ar = ((t11397_g))(PCons(t57328_g, PCons(t42965_g, PCons(t57330_g, PCons(t41064_g, PCons(t57376_g, PCons(t43185_g, NIL)))))))
    t57738_ar = (((t8548_g))(t57309_g))(t57309_g)
    t57739_tp = (((t8548_g))(t57738_ar))(t57737_ar)
    t57740_tp = t5809_g("!(l1:A list) (l2:B list).\n    LENGTH l1 = LENGTH l2 ==> MAP FST (ZIP l1 l2) = l1")
    t57741_ar = (t57740_tp, t57739_tp)
    t9927_g(t57741_ar)
end
# source lists.ml:387:1524320
const t57742_g = let
    t57743_ar = ((t11397_g))(PCons(t57328_g, PCons(t42965_g, PCons(t57330_g, PCons(t41064_g, PCons(t57376_g, PCons(t43185_g, NIL)))))))
    t57744_ar = (((t8548_g))(t57309_g))(t57309_g)
    t57745_tp = (((t8548_g))(t57744_ar))(t57743_ar)
    t57746_tp = t5809_g("!(l1:A list) (l2:B list).\n    LENGTH l1 = LENGTH l2 ==> MAP SND (ZIP l1 l2) = l2")
    t57747_ar = (t57746_tp, t57745_tp)
    t9927_g(t57747_ar)
end
# source lists.ml:393:1524534
const t57748_g = let
    t57749_ar = ((t11397_g))(PCons(t57328_g, PCons(t43185_g, PCons(t57376_g, PCons(t42965_g, NIL)))))
    t57750_ar = (((t8551_g))(t57309_g))(t9225_g)
    t57751_ar = ((t8574_g))(t57750_ar)
    t57752_tp = (((t8548_g))(t57751_ar))(t57749_ar)
    t57753_tp = t5809_g("!(l1:A list) (l2:B list).\n    LENGTH l1 = LENGTH l2 ==> LENGTH(ZIP l1 l2) = LENGTH l2")
    t57754_ar = (t57753_tp, t57752_tp)
    t9927_g(t57754_ar)
end
# source lists.ml:399:1524744
const t57755_g = let
    t57756_ar = ((t17434_g))(PCons(t41072_g, PCons(t41064_g, NIL)))
    t57757_ar = ((t11330_g))(NIL)
    t57758_ar = ((t11330_g))(PCons(t57346_g, PCons(t57330_g, PCons(t57366_g, NIL))))
    t57759_ar = (((t8548_g))(t57309_g))(t57758_ar)
    t57760_ar = (((t8548_g))(t57759_ar))(t9225_g)
    t57761_ar = (((t8548_g))(t57760_ar))(t14101_g)
    t57762_ar = (((t8548_g))(t57761_ar))(t57757_ar)
    t57763_tp = (((t8548_g))(t57762_ar))(t57756_ar)
    t57764_tp = t5809_g("!(l:(A#B)list) x. MEM (x,ASSOC x l) l <=> MEM x (MAP FST l)")
    t57765_ar = (t57764_tp, t57763_tp)
    t9927_g(t57765_ar)
end
# source lists.ml:405:1524981
const t57766_g = let
    t57767_c = ((t6377_g))(t11499_g)
    t57768_c = PCons(t57767_c, NIL)
    t57769_c = PCons(t57324_g, t57768_c)
    t57770_ar = PCons(t57340_g, t57769_c)
    t57771_ar = ((t11330_g))(t57770_ar)
    t57772_ar = (((t8548_g))(t9225_g))(t57309_g)
    t57773_tp = (((t8548_g))(t57772_ar))(t57771_ar)
    t57774_tp = t5809_g("!P l1 l2:A list. ALL P (APPEND l1 l2) <=> ALL P l1 /\\ ALL P l2")
    t57775_ar = (t57774_tp, t57773_tp)
    t9927_g(t57775_ar)
end
# source lists.ml:410:1525160
const t57776_g = let
    t57777_ar = ((t11397_g))(PCons(t57362_g, PCons(t57320_g, PCons(t44014_g, PCons(t57322_g, NIL)))))
    t57778_c = ((t6550_g))(t43984_g)
    t57779_c = PCons(t57778_c, PCons(t57328_g, NIL))
    t57780_ar = PCons(t57346_g, t57779_c)
    t57781_ar = t11320_g(t57780_ar)
    t57782_ar = (((t8548_g))(t57309_g))(t57781_ar)
    t57783_ar = (((t8548_g))(t57782_ar))(t43188_g)
    t57784_tp = (((t8548_g))(t57783_ar))(t57777_ar)
    t57785_tp = t5809_g("!(l:A list) n. n < LENGTH l ==> MEM (EL n l) l")
    t57786_ar = (t57785_tp, t57784_tp)
    t9927_g(t57786_ar)
end
# source lists.ml:415:1525353
const t57787_g = let
    t57788_ar = t11320_g(PCons(t44014_g, PCons(t44023_g, PCons(t57362_g, PCons(t57320_g, PCons(t57322_g, NIL))))))
    t57789_ar = t5809_g("(?i. P i) <=> P 0 \\/ (?i. P(SUC i))")
    t57790_c = t17440_g(PCons(t43200_g, NIL), t57789_ar)
    t57791_ar = PCons(t57790_c, NIL)
    t57792_ar = t11311_g(t5977_g, t57791_ar)
    t57793_c = ((t6550_g))(t43984_g)
    t57794_c = PCons(t57793_c, NIL)
    t57795_c = PCons(t57346_g, t57794_c)
    t57796_c = PCons(t57362_g, t57795_c)
    t57797_ar = PCons(t57328_g, t57796_c)
    t57798_ar = ((t11330_g))(t57797_ar)
    t57799_ar = (((t8548_g))(t57309_g))(t57798_ar)
    t57800_ar = (((t8548_g))(t57799_ar))(t9225_g)
    t57801_ar = (((t8548_g))(t57800_ar))(t57792_ar)
    t57802_tp = (((t8548_g))(t57801_ar))(t57788_ar)
    t57803_tp = t5809_g("!(l:A list) x. MEM x l <=> ?i. i < LENGTH l /\\ x = EL i l")
    t57804_ar = (t57803_tp, t57802_tp)
    t9927_g(t57804_ar)
end
# source lists.ml:422:1525667
const t57805_g = let
    t57806_ar = t17435_g(NIL)
    t57807_c = ((t6377_g))(t57627_g)
    t57808_ar = PCons(t57807_c, PCons(t57787_g, NIL))
    t57809_ar = t11320_g(t57808_ar)
    t57810_tp = (((t8548_g))(t57809_ar))(t57806_ar)
    t57811_tp = t5809_g("!P (l:A list). (!i. i < LENGTH l ==> P (EL i l)) <=> ALL P l")
    t57812_ar = (t57811_tp, t57810_tp)
    t9927_g(t57812_ar)
end
# source lists.ml:426:1525816
const t57813_g = let
    t57814_ar = ((t11330_g))(PCons(t57350_g, PCons(t57330_g, NIL)))
    t57815_ar = (((t8548_g))(t9225_g))(t9225_g)
    t57816_ar = (((t8548_g))(t57815_ar))(t57309_g)
    t57817_ar = (((t8548_g))(t57816_ar))(t57309_g)
    t57818_tp = (((t8548_g))(t57817_ar))(t57814_ar)
    t57819_tp = t5809_g("!(f:A->B) (g:C->D) l m.\n        ALL2 P (MAP f l) (MAP g m) = ALL2 (\\x y. P (f x) (g y)) l m")
    t57820_ar = (t57819_tp, t57818_tp)
    t9927_g(t57820_ar)
end
# source lists.ml:432:1526038
const t57821_g = let
    t57822_ar = t11320_g(PCons(t11505_g, NIL))
    t57823_ar = ((t11330_g))(PCons(t57350_g, NIL))
    t57824_ar = ((t6261_g))(t6323_g)
    t57825_ar = ((t8871_g))(t57824_ar)
    t57826_ar = (((t8548_g))(t9225_g))(t9225_g)
    t57827_ar = (((t8548_g))(t57826_ar))(t57825_ar)
    t57828_ar = (((t8548_g))(t57827_ar))(t57309_g)
    t57829_ar = (((t8548_g))(t57828_ar))(t57309_g)
    t57830_ar = (((t8548_g))(t57829_ar))(t57823_ar)
    t57831_tp = (((t8548_g))(t57830_ar))(t57822_ar)
    t57832_tp = t5809_g("!(P:A->B->bool) Q l m.\n        ALL2 P l m /\\ ALL2 Q l m <=> ALL2 (\\x y. P x y /\\ Q x y) l m")
    t57833_ar = (t57832_tp, t57831_tp)
    t9927_g(t57833_ar)
end
# source lists.ml:439:1526323
const t57834_g = let
    t57835_ar = ((t40975_g))(NIL)
    t57836_ar = ((t11330_g))(PCons(t57380_g, PCons(t57340_g, NIL)))
    t57837_ar = t11320_g(PCons(t57380_g, NIL))
    t57838_ar = (((t8548_g))(t9225_g))(t57309_g)
    t57839_ar = (((t8548_g))(t57838_ar))(t57837_ar)
    t57840_ar = (((t8548_g))(t57839_ar))(t57309_g)
    t57841_ar = (((t8548_g))(t57840_ar))(t57836_ar)
    t57842_tp = (((t8548_g))(t57841_ar))(t57835_ar)
    t57843_tp = t5809_g("!(P:A->B->bool) l m. ALLPAIRS P l m <=> ALLPAIRS (\\x y. P y x) m l")
    t57844_ar = (t57843_tp, t57842_tp)
    t9927_g(t57844_ar)
end
# source lists.ml:445:1526562
const t57845_g = let
    t57846_ar = ((t17434_g))(NIL)
    t57847_c = ((t6377_g))(t57627_g)
    t57848_c = PCons(t57847_c, PCons(t57346_g, NIL))
    t57849_ar = PCons(t57380_g, t57848_c)
    t57850_ar = t11320_g(t57849_ar)
    t57851_ar = (((t8548_g))(t9225_g))(t57309_g)
    t57852_ar = (((t8548_g))(t57851_ar))(t57850_ar)
    t57853_tp = (((t8548_g))(t57852_ar))(t57846_ar)
    t57854_tp = t5809_g("!(P:A->B->bool) l m.\n        (!x y. MEM x l /\\ MEM y m ==> P x y) <=> ALLPAIRS P l m")
    t57855_ar = (t57854_tp, t57853_tp)
    t9927_g(t57855_ar)
end
# source lists.ml:452:1526783
const t57856_g = let
    t57857_ar = t17435_g(NIL)
    t57858_c = ((t6377_g))(t57845_g)
    t57859_ar = PCons(t57858_c, PCons(t57676_g, NIL))
    t57860_ar = t11320_g(t57859_ar)
    t57861_tp = (((t8548_g))(t57860_ar))(t57857_ar)
    t57862_tp = t5809_g("!P (f:A->B) (g:C->D) l m.\n        ALLPAIRS P (MAP f l) (MAP g m) <=>\n        ALLPAIRS (\\x y. P (f x) (g y)) l m")
    t57863_ar = (t57862_tp, t57861_tp)
    t9927_g(t57863_ar)
end
# source lists.ml:458:1526988
const t57864_g = let
    t57865_ar = t17435_g(NIL)
    t57866_c = ((t6377_g))(t57627_g)
    t57867_c = PCons(t57866_c, NIL)
    t57868_c = ((t6377_g))(t57845_g)
    t57869_ar = PCons(t57868_c, t57867_c)
    t57870_ar = t11320_g(t57869_ar)
    t57871_tp = (((t8548_g))(t57870_ar))(t57865_ar)
    t57872_tp = t5809_g("!l m. !P Q. ALL P (l:A list) /\\ ALL Q (m:B list) /\\\n               (!p q. P p /\\ Q q ==> (R p q <=> R' p q))\n               ==> (ALLPAIRS R l m <=> ALLPAIRS R' l m)")
    t57873_ar = (t57872_tp, t57871_tp)
    t9927_g(t57873_ar)
end
# source lists.ml:464:1527250
const t57874_g = let
    t57875_ar = ((t11330_g))(PCons(t57350_g, PCons(t57340_g, NIL)))
    t57876_ar = (((t8548_g))(t9225_g))(t57309_g)
    t57877_tp = (((t8548_g))(t57876_ar))(t57875_ar)
    t57878_tp = t5809_g("!P (l:A list). ALL2 P l l <=> ALL (\\x. P x x) l")
    t57879_ar = (t57878_tp, t57877_tp)
    t9927_g(t57879_ar)
end
# source lists.ml:469:1527393
const t57880_g = let
    t57881_c = ((t6377_g))(t57470_g)
    t57882_ar = PCons(t57881_c, PCons(t57454_g, PCons(t43753_g, NIL)))
    t57883_tp = t11320_g(t57882_ar)
    t57884_tp = t5809_g("!l m:A list. (APPEND l m = []) <=> (l = []) /\\ (m = [])")
    t57885_ar = (t57884_tp, t57883_tp)
    t9927_g(t57885_ar)
end
# source lists.ml:473:1527543
const t57886_g = let
    t57887_ar = ((t11330_g))(PCons(t57324_g, PCons(t57420_g, NIL)))
    t57888_tp = (((t8548_g))(t57309_g))(t57887_ar)
    t57889_tp = t5809_g("!l1 l2 l3:A list. APPEND l1 l2 = APPEND l1 l3 <=> l2 = l3")
    t57890_ar = (t57889_tp, t57888_tp)
    t9927_g(t57890_ar)
end
# source lists.ml:477:1527693
const t57891_g = let
    t57892_tp = ((t40967_g))(PCons(t57886_g, PCons(t57406_g, PCons(t57411_g, NIL))))
    t57893_tp = t5809_g("!l1 l2 l3:A list. APPEND l1 l3 = APPEND l2 l3 <=> l1 = l2")
    t57894_ar = (t57893_tp, t57892_tp)
    t9927_g(t57894_ar)
end
# source lists.ml:481:1527846
const t57895_g = let
    t57896_ar = ((t11397_g))(PCons(t57328_g, PCons(t57386_g, PCons(t43185_g, PCons(t57358_g, PCons(t42965_g, NIL))))))
    t57897_ar = (((t8548_g))(t9225_g))(t57309_g)
    t57898_ar = (((t8548_g))(t57897_ar))(t57309_g)
    t57899_tp = (((t8548_g))(t57898_ar))(t57896_ar)
    t57900_tp = t5809_g("!(f:A->B->C) l m. LENGTH l = LENGTH m ==> LENGTH(MAP2 f l m) = LENGTH m")
    t57901_ar = (t57900_tp, t57899_tp)
    t9927_g(t57901_ar)
end
# source lists.ml:486:1528069
const t57902_g = let
    t57903_ar = ((t11397_g))(PCons(t57328_g, PCons(t57358_g, PCons(t57362_g, PCons(t57320_g, PCons(t57322_g, PCons(t44014_g, NIL)))))))
    t57904_c = ((t6550_g))(t43984_g)
    t57905_c = PCons(t57904_c, NIL)
    t57906_ar = PCons(t57328_g, t57905_c)
    t57907_ar = ((t11397_g))(t57906_ar)
    t57908_ar = (((t8548_g))(t9225_g))(t57309_g)
    t57909_ar = (((t8548_g))(t57908_ar))(t57309_g)
    t57910_ar = (((t8548_g))(t57909_ar))(t57907_ar)
    t57911_ar = (((t8548_g))(t57910_ar))(t43188_g)
    t57912_tp = (((t8548_g))(t57911_ar))(t57903_ar)
    t57913_tp = t5809_g("!(f:A->B->C) l m k.\n        k < LENGTH l /\\ k < LENGTH m\n        ==> EL k (MAP2 f l m) = f (EL k l) (EL k m)")
    t57914_ar = (t57913_tp, t57912_tp)
    t9927_g(t57914_ar)
end
# source lists.ml:494:1528371
const t57915_g = let
    t57916_ar = t11320_g(PCons(t57330_g, PCons(t57386_g, NIL)))
    t57917_ar = (((t8548_g))(t9225_g))(t57309_g)
    t57918_tp = (((t8548_g))(t57917_ar))(t57916_ar)
    t57919_tp = t5809_g("!(f:A->B) l. MAP f l = [] <=> l = []")
    t57920_ar = (t57919_tp, t57918_tp)
    t9927_g(t57920_ar)
end
# source lists.ml:498:1528508
const t57921_g = let
    t57922_ar = ((t17434_g))(NIL)
    t57923_ar = ((t11397_g))(PCons(t57330_g, PCons(t57386_g, PCons(t57420_g, NIL))))
    t57924_ar = ((t8574_g))(t57309_g)
    t57925_ar = (((t8548_g))(t57924_ar))(t57923_ar)
    t57926_c = (((t8548_g))(t57925_ar))(t57922_ar)
    t57927_c = PCons(t57926_c, NIL)
    t57928_ar = ((t11330_g))(PCons(t57330_g, PCons(t57420_g, NIL)))
    t57929_c = t5809_g("[y:A]")
    t57930_c = PCons(t57929_c, NIL)
    t57931_c = t5809_g("[x:A]")
    t57932_ar = PCons(t57931_c, t57930_c)
    t57933_ar = ((t6823_g))(t57932_ar)
    t57934_ar = (((t301_g))(t9046_g))(t57933_ar)
    t57935_ar = t9571_g(t57934_ar)
    t57936_c = t5809_g("y:A")
    t57937_c = PCons(t57936_c, NIL)
    t57938_c = t5809_g("x:A")
    t57939_ar = PCons(t57938_c, t57937_c)
    t57940_ar = t8592_g(t9222_g, t57939_ar)
    t57941_ar = (((t8548_g))(t57940_ar))(t9020_g)
    t57942_ar = (((t8548_g))(t57941_ar))(t57935_ar)
    t57943_c = (((t8548_g))(t57942_ar))(t57928_ar)
    t57944_ar = PCons(t57943_c, t57927_c)
    t57945_ar = (((t8548_g))(t9225_g))(t9062_g)
    t57946_ar = (((t8548_g))(t57945_ar))(t9020_g)
    t57947_tp = (((t8549_g))(t57946_ar))(t57944_ar)
    t57948_tp = t5809_g("!f:A->B. (!l m. MAP f l = MAP f m ==> l = m) <=>\n            (!x y. f x = f y ==> x = y)")
    t57949_ar = (t57948_tp, t57947_tp)
    t9927_g(t57949_ar)
end
# source lists.ml:508:1528926
const t57950_g = let
    t57951_ar = ((t17434_g))(PCons(t57330_g, NIL))
    t57952_c = t9360_g(t54847_g)
    t57953_c = PCons(t57952_c, NIL)
    t57954_ar = t11320_g(PCons(t57330_g, PCons(t57420_g, PCons(t57386_g, PCons(t57915_g, NIL)))))
    t57955_ar = t11320_g(PCons(t11723_g, NIL))
    t57956_ar = t5809_g("[y:B]")
    t57957_ar = ((t6794_g))(t57956_ar)
    t57958_ar = (((t301_g))(t9046_g))(t57957_ar)
    t57959_ar = t9571_g(t57958_ar)
    t57960_ar = t5809_g("y:B")
    t57961_ar = ((t9222_g))(t57960_ar)
    t57962_ar = (((t8548_g))(t57961_ar))(t57959_ar)
    t57963_ar = (((t8548_g))(t57962_ar))(t57955_ar)
    t57964_ar = (((t8548_g))(t57963_ar))(t57309_g)
    t57965_c = (((t8548_g))(t57964_ar))(t57954_ar)
    t57966_ar = PCons(t57965_c, t57953_c)
    t57967_ar = (((t8548_g))(t9225_g))(t9062_g)
    t57968_ar = (((t8548_g))(t57967_ar))(t9020_g)
    t57969_ar = (((t8549_g))(t57968_ar))(t57966_ar)
    t57970_tp = (((t8548_g))(t57969_ar))(t57951_ar)
    t57971_tp = t5809_g("!f:A->B. (!m. ?l. MAP f l = m) <=> (!y. ?x. f x = y)")
    t57972_ar = (t57971_tp, t57970_tp)
    t9927_g(t57972_ar)
end
# source lists.ml:517:1529301
const t57973_g = let
    t57974_ar = ((t11330_g))(PCons(t57330_g, NIL))
    t57975_tp = (((t8548_g))(t57309_g))(t57974_ar)
    t57976_tp = t5809_g("!l. MAP (\\x:A. x) l = l")
    t57977_ar = (t57976_tp, t57975_tp)
    t9927_g(t57977_ar)
end
# source lists.ml:521:1529397
const t57978_g = let
    t57979_tp = t11320_g(PCons(t13527_g, PCons(t14246_g, PCons(t57973_g, NIL))))
    t57980_tp = t5809_g("MAP (I:A->A) = I")
    t57981_ar = (t57980_tp, t57979_tp)
    t9927_g(t57981_ar)
end
# source lists.ml:525:1529482
const t57982_g = let
    t57983_tp = t11320_g(PCons(t57334_g, PCons(t57386_g, NIL)))
    t57984_tp = t5809_g("BUTLAST([]:A list) = [] /\\\n   (!a:A. BUTLAST [a] = []) /\\\n   (!(a:A) h t. BUTLAST(CONS a (CONS h t)) = CONS a (BUTLAST(CONS h t)))")
    t57985_ar = (t57984_tp, t57983_tp)
    t9927_g(t57985_ar)
end
# source lists.ml:531:1529687
const t57986_g = let
    t57987_ar = ((t11397_g))(PCons(t57324_g, PCons(t57334_g, PCons(t57880_g, NIL))))
    t57988_ar = t5809_g("(if p then T else q) <=> ~p ==> q")
    t57989_c = t17440_g(NIL, t57988_ar)
    t57990_c = PCons(t57989_c, NIL)
    t57991_c = PCons(t57396_g, t57990_c)
    t57992_ar = PCons(t14008_g, t57991_c)
    t57993_ar = t11388_g(t57992_ar)
    t57994_ar = (((t8548_g))(t57993_ar))(t57309_g)
    t57995_tp = (((t8548_g))(t57994_ar))(t57987_ar)
    t57996_tp = t5809_g("!l m:A list. BUTLAST(APPEND l m) =\n                if m = [] then BUTLAST l else APPEND l (BUTLAST m)")
    t57997_ar = (t57996_tp, t57995_tp)
    t9927_g(t57997_ar)
end
# source lists.ml:538:1529980
const t57998_g = let
    t57999_ar = ((t11397_g))(PCons(t57324_g, NIL))
    t58000_ar = t11320_g(PCons(t57332_g, PCons(t57334_g, PCons(t57386_g, NIL))))
    t58001_ar = (((t8548_g))(t57309_g))(t58000_ar)
    t58002_ar = (((t8548_g))(t58001_ar))(t14101_g)
    t58003_tp = (((t8548_g))(t58002_ar))(t57999_ar)
    t58004_tp = t5809_g("!l:A list. ~(l = []) ==> APPEND (BUTLAST l) [LAST l] = l")
    t58005_ar = (t58004_tp, t58003_tp)
    t9927_g(t58005_ar)
end
# source lists.ml:543:1530190
const t58006_g = let
    t58007_ar = t11320_g(PCons(t57454_g, PCons(t57328_g, PCons(t43735_g, NIL))))
    t58012_ar = ((t8739_g))((t58008_a) -> begin
    @nospecialize t58008_a
        t58009_c = t5870_g(t58008_a)
        t58010_ar = PCons(t58009_c, NIL)
        t58011_ar = (((t301_g))(t5990_g))(t5977_g)
    return t11311_g(t58011_ar, t58010_ar)
end)
    t58013_c = ((t11330_g))(NIL)
    t58014_ar = PCons(t58013_c, PCons(t8567_g, NIL))
    t58015_ar = t8160_g(t57998_g)
    t58016_ar = (((t301_g))(t8694_g))(t58015_ar)
    t58017_ar = ((t8739_g))(t58016_ar)
    t58018_c = t5809_g("LAST(l:A list)")
    t58019_c = PCons(t58018_c, NIL)
    t58020_c = t5809_g("BUTLAST(l:A list)")
    t58021_ar = PCons(t58020_c, t58019_c)
    t58022_ar = t8592_g(t9224_g, t58021_ar)
    t58023_ar = ((t8574_g))(t9550_g)
    t58024_ar = (((t8548_g))(t58023_ar))(t58022_ar)
    t58025_ar = (((t8548_g))(t58024_ar))(t58017_ar)
    t58026_ar = (((t8548_g))(t58025_ar))(t9267_g)
    t58027_ar = (((t8549_g))(t58026_ar))(t58014_ar)
    t58028_ar = (((t8548_g))(t58027_ar))(t58012_ar)
    t58029_tp = (((t8548_g))(t58028_ar))(t58007_ar)
    t58030_tp = t5809_g("!l:A list.\n        ~(l = []) ==> ?l0 x. l = APPEND l0 [x] /\\ LENGTH l = SUC(LENGTH l0)")
    t58031_ar = (t58030_tp, t58029_tp)
    t9927_g(t58031_ar)
end
# source lists.ml:553:1530649
const t58032_g = let
    t58033_ar = t17435_g(NIL)
    t58034_ar = ((t11330_g))(PCons(t57324_g, PCons(t57332_g, PCons(t57880_g, NIL))))
    t58035_ar = (((t8548_g))(t57309_g))(t58034_ar)
    t58036_tp = (((t8548_g))(t58035_ar))(t58033_ar)
    t58037_tp = t5809_g("!p q:A list. LAST(APPEND p q) = if q = [] then LAST p else LAST q")
    t58038_ar = (t58037_tp, t58036_tp)
    t9927_g(t58038_ar)
end
# source lists.ml:558:1530835
const t58039_g = let
    t58040_ar = t11320_g(PCons(t57328_g, PCons(t57322_g, PCons(t48349_g, PCons(t45139_g, NIL)))))
    t58041_tp = (((t8548_g))(t57309_g))(t58040_ar)
    t58042_tp = t5809_g("!l:A list. ~(l = []) ==> LENGTH(TL l) = LENGTH l - 1")
    t58043_ar = (t58042_tp, t58041_tp)
    t9927_g(t58043_ar)
end
# source lists.ml:562:1530983
const t58044_g = let
    t58045_ar = t11320_g(PCons(t57320_g, PCons(t57326_g, PCons(t57332_g, PCons(t58032_g, PCons(t57386_g, NIL))))))
    t58046_tp = (((t8548_g))(t57309_g))(t58045_ar)
    t58047_tp = t5809_g("!l:A list. ~(l = []) ==> LAST(REVERSE l) = HD l")
    t58048_ar = (t58047_tp, t58046_tp)
    t9927_g(t58048_ar)
end
# source lists.ml:567:1531148
const t58049_g = let
    t58050_tp = t17435_g(PCons(t58044_g, PCons(t57411_g, PCons(t57416_g, NIL))))
    t58051_tp = t5809_g("!l:A list. ~(l = []) ==> HD(REVERSE l) = LAST l")
    t58052_ar = (t58051_tp, t58050_tp)
    t9927_g(t58052_ar)
end
# source lists.ml:571:1531289
const t58053_g = let
    t58054_ar = ((t11330_g))(PCons(t57322_g, PCons(t44014_g, PCons(t45043_g, NIL))))
    t58055_c = ((t6550_g))(t43984_g)
    t58056_c = PCons(t58055_c, NIL)
    t58057_c = PCons(t44023_g, t58056_c)
    t58058_c = PCons(t57362_g, t58057_c)
    t58059_c = PCons(t45030_g, t58058_c)
    t58060_c = PCons(t57328_g, t58059_c)
    t58061_c = PCons(t57324_g, t58060_c)
    t58062_ar = PCons(t57320_g, t58061_c)
    t58063_ar = t11320_g(t58062_ar)
    t58064_ar = t11320_g(PCons(t57362_g, NIL))
    t58065_ar = (((t8548_g))(t43188_g))(t58064_ar)
    t58066_ar = (((t8548_g))(t58065_ar))(t57309_g)
    t58067_ar = (((t8548_g))(t58066_ar))(t58063_ar)
    t58068_tp = (((t8548_g))(t58067_ar))(t58054_ar)
    t58069_tp = t5809_g("!k l m:A list.\n        EL k (APPEND l m) = if k < LENGTH l then EL k l\n                            else EL (k - LENGTH l) m")
    t58070_ar = (t58069_tp, t58068_tp)
    t9927_g(t58070_ar)
end
# source lists.ml:580:1531615
const t58071_g = let
    t58072_c = ((t6377_g))(t43813_g)
    t58073_ar = PCons(t58072_c, PCons(t57362_g, NIL))
    t58074_tp = t11320_g(t58073_ar)
    t58075_tp = t5809_g("!n. EL n (TL l):A = EL (n + 1) l")
    t58076_ar = (t58075_tp, t58074_tp)
    t9927_g(t58076_ar)
end
# source lists.ml:584:1531704
const t58077_g = let
    t58078_ar = t11320_g(PCons(t57362_g, PCons(t57320_g, PCons(t57322_g, PCons(t43185_g, PCons(t45139_g, NIL))))))
    t58079_tp = (((t8548_g))(t43188_g))(t58078_ar)
    t58080_tp = t5809_g("!n (h:A) t. EL n (CONS h t) = if n = 0 then h else EL (n - 1) t")
    t58081_ar = (t58080_tp, t58079_tp)
    t9927_g(t58081_ar)
end
# source lists.ml:588:1531858
const t58082_g = let
    t58083_ar = ((t11397_g))(PCons(t57328_g, PCons(t57362_g, PCons(t57320_g, PCons(t58077_g, PCons(t57470_g, NIL))))))
    t58084_ar = t11320_g(PCons(t57332_g, PCons(t57328_g, PCons(t45139_g, NIL))))
    t58085_ar = (((t8548_g))(t57309_g))(t58084_ar)
    t58086_ar = (((t8548_g))(t58085_ar))(t9020_g)
    t58087_ar = (((t8548_g))(t58086_ar))(t14101_g)
    t58088_tp = (((t8548_g))(t58087_ar))(t58083_ar)
    t58089_tp = t5809_g("!l:A list. ~(l = []) ==> LAST l = EL (LENGTH l - 1) l")
    t58090_ar = (t58089_tp, t58088_tp)
    t9927_g(t58090_ar)
end
# source lists.ml:594:1532097
const t58091_g = let
    t58092_ar = t11320_g(PCons(t57320_g, PCons(t57324_g, PCons(t57386_g, NIL))))
    t58093_tp = (((t8548_g))(t57309_g))(t58092_ar)
    t58094_tp = t5809_g("!l m:A list. HD(APPEND l m) = if l = [] then HD m else HD l")
    t58095_ar = (t58094_tp, t58093_tp)
    t9927_g(t58095_ar)
end
# source lists.ml:598:1532249
const t58096_g = let
    t58097_ar = t11320_g(PCons(t57386_g, PCons(t57320_g, PCons(t57322_g, NIL))))
    t58098_tp = (((t8548_g))(t57309_g))(t58097_ar)
    t58099_tp = t5809_g("!l:A list. ~(l = []) ==> l = CONS (HD l) (TL l)")
    t58100_ar = (t58099_tp, t58098_tp)
    t9927_g(t58100_ar)
end
# source lists.ml:602:1532384
const t58101_g = let
    t58102_c = ((t6550_g))(t43984_g)
    t58103_c = PCons(t58102_c, PCons(t44023_g, PCons(t57362_g, PCons(t57320_g, PCons(t57322_g, PCons(t57330_g, PCons(t44014_g, NIL)))))))
    t58104_ar = PCons(t57328_g, t58103_c)
    t58105_ar = ((t11330_g))(t58104_ar)
    t58106_ar = (((t8548_g))(t9225_g))(t43188_g)
    t58107_ar = (((t8548_g))(t58106_ar))(t57309_g)
    t58108_tp = (((t8548_g))(t58107_ar))(t58105_ar)
    t58109_tp = t5809_g("!(f:A->B) n l. n < LENGTH l ==> EL n (MAP f l) = f(EL n l)")
    t58110_ar = (t58109_tp, t58108_tp)
    t9927_g(t58110_ar)
end
# source lists.ml:607:1532594
const t58111_g = let
    t58112_ar = ((t11330_g))(PCons(t57330_g, PCons(t57326_g, PCons(t57459_g, NIL))))
    t58113_ar = (((t8548_g))(t9225_g))(t57309_g)
    t58114_tp = (((t8548_g))(t58113_ar))(t58112_ar)
    t58115_tp = t5809_g("!(f:A->B) l. REVERSE(MAP f l) = MAP f (REVERSE l)")
    t58116_ar = (t58115_tp, t58114_tp)
    t9927_g(t58116_ar)
end
# source lists.ml:612:1532757
const t58117_g = let
    t58118_ar = ((t11330_g))(PCons(t57340_g, NIL))
    t58119_ar = t11320_g(PCons(t57340_g, PCons(t57364_g, NIL)))
    t58120_ar = (((t8548_g))(t9225_g))(t9225_g)
    t58121_ar = (((t8548_g))(t58120_ar))(t57309_g)
    t58122_ar = (((t8548_g))(t58121_ar))(t58119_ar)
    t58123_ar = (((t8548_g))(t58122_ar))(t14101_g)
    t58124_tp = (((t8548_g))(t58123_ar))(t58118_ar)
    t58125_tp = t5809_g("!P Q l:A list. ALL P (FILTER Q l) <=> ALL (\\x. Q x ==> P x) l")
    t58126_ar = (t58125_tp, t58124_tp)
    t9927_g(t58126_ar)
end
# source lists.ml:618:1532975
const t58127_g = let
    t58128_tp = t11320_g(PCons(t57324_g, NIL))
    t58129_tp = t5809_g("!(h:A) t. APPEND [h] t = CONS h t")
    t58130_ar = (t58129_tp, t58128_tp)
    t9927_g(t58130_ar)
end
# source lists.ml:622:1533064
const t58131_g = let
    t58132_ar = ((t17434_g))(PCons(t57346_g, PCons(t57324_g, NIL)))
    t58133_ar = t5809_g("x:A = y")
    t58134_ar = t13728_g(t58133_ar)
    t58135_c = t5809_g("l:A list")
    t58136_c = PCons(t58135_c, NIL)
    t58137_c = t5809_g("y:A")
    t58138_ar = PCons(t58137_c, t58136_c)
    t58139_ar = t8592_g(t9222_g, t58138_ar)
    t58140_ar = t11320_g(PCons(t57346_g, NIL))
    t58141_ar = t9360_g(t54847_g)
    t58142_ar = t5809_g("x:A")
    t58143_ar = ((t9222_g))(t58142_ar)
    t58144_ar = t11388_g(PCons(t11723_g, PCons(t57670_g, PCons(t57346_g, NIL))))
    t58145_ar = t5809_g("(p <=> q) <=> (p ==> q) /\\ (q ==> p)")
    t58146_c = ((t14044_g))(t58145_ar)
    t58147_ar = PCons(t58146_c, NIL)
    t58148_ar = t11320_g(t58147_ar)
    t58149_ar = (((t8548_g))(t58148_ar))(t58144_ar)
    t58150_ar = (((t8548_g))(t58149_ar))(t58143_ar)
    t58151_ar = (((t8548_g))(t58150_ar))(t58141_ar)
    t58152_ar = (((t8548_g))(t58151_ar))(t58140_ar)
    t58153_ar = (((t8548_g))(t58152_ar))(t58139_ar)
    t58154_ar = (((t8548_g))(t58153_ar))(t58134_ar)
    t58155_tp = (((t8548_g))(t58154_ar))(t58132_ar)
    t58156_tp = t5809_g("!x:A l. MEM x l <=> ?l1 l2. ~(MEM x l1) /\\ l = APPEND l1 (CONS x l2)")
    t58157_ar = (t58156_tp, t58155_tp)
    t9927_g(t58157_ar)
end
# source lists.ml:630:1533478
const t58158_g = let
    t58159_tp = ((t40967_g))(PCons(t57670_g, PCons(t58131_g, NIL)))
    t58160_tp = t5809_g("!x:A l. MEM x l <=> ?l1 l2. l = APPEND l1 (CONS x l2)")
    t58161_ar = (t58160_tp, t58159_tp)
    t9927_g(t58161_ar)
end
# source lists.ml:634:1533623
const t58162_g = let
    t58163_ar = ((t40967_g))(NIL)
    t58164_c = ((t6377_g))(t57627_g)
    t58165_c = PCons(t58164_c, NIL)
    t58166_c = PCons(t57766_g, t58165_c)
    t58167_c = PCons(t57346_g, t58166_c)
    t58168_c = PCons(t57382_g, t58167_c)
    t58169_ar = PCons(t57324_g, t58168_c)
    t58170_ar = t11320_g(t58169_ar)
    t58171_ar = t9360_g(t54847_g)
    t58172_ar = (((t8548_g))(t9225_g))(t58171_ar)
    t58173_ar = (((t8548_g))(t58172_ar))(t58170_ar)
    t58174_tp = (((t8548_g))(t58173_ar))(t58163_ar)
    t58175_tp = t5809_g("!R:A->A->bool l m.\n        PAIRWISE R (APPEND l m) <=>\n        PAIRWISE R l /\\ PAIRWISE R m /\\ (!x y. MEM x l /\\ MEM y m ==> R x y)")
    t58176_ar = (t58175_tp, t58174_tp)
    t9927_g(t58176_ar)
end
# source lists.ml:642:1533917
const t58177_g = let
    t58178_ar = ((t11330_g))(PCons(t57382_g, PCons(t57330_g, PCons(t57528_g, PCons(t14244_g, NIL)))))
    t58179_ar = (((t8548_g))(t9225_g))(t9225_g)
    t58180_ar = (((t8548_g))(t58179_ar))(t57309_g)
    t58181_tp = (((t8548_g))(t58180_ar))(t58178_ar)
    t58182_tp = t5809_g("!R f:A->B l.\n        PAIRWISE R (MAP f l) <=> PAIRWISE (\\x y. R (f x) (f y)) l")
    t58183_ar = (t58182_tp, t58181_tp)
    t9927_g(t58183_ar)
end
# source lists.ml:648:1534128
const t58184_g = let
    t58185_ar = t17435_g(NIL)
    t58186_c = ((t6377_g))(t57627_g)
    t58187_c = PCons(t58186_c, PCons(t57346_g, NIL))
    t58188_ar = PCons(t57382_g, t58187_c)
    t58189_ar = t11320_g(t58188_ar)
    t58190_ar = t9360_g(t54847_g)
    t58191_ar = (((t8548_g))(t9225_g))(t9225_g)
    t58192_ar = (((t8548_g))(t58191_ar))(t58190_ar)
    t58193_ar = (((t8548_g))(t58192_ar))(t58189_ar)
    t58194_tp = (((t8548_g))(t58193_ar))(t58185_ar)
    t58195_tp = t5809_g("!R:A->A->bool R' l.\n        PAIRWISE R l /\\ (!x y. MEM x l /\\ MEM y l /\\ R x y ==> R' x y)\n        ==> PAIRWISE R' l")
    t58196_ar = (t58195_tp, t58194_tp)
    t9927_g(t58196_ar)
end
# source lists.ml:655:1534401
const t58197_g = let
    t58198_tp = ((t40967_g))(PCons(t57340_g, PCons(t57507_g, PCons(t57382_g, NIL))))
    t58199_tp = t5809_g("!R x y:A l.\n      (!x y z. R x y /\\ R y z ==> R x z)\n      ==> (PAIRWISE R (CONS x (CONS y l)) <=> R x y /\\ PAIRWISE R (CONS y l))")
    t58200_ar = (t58199_tp, t58198_tp)
    t9927_g(t58200_ar)
end
# source lists.ml:661:1534607
const t58201_g = let
    t58202_ar = ((t11330_g))(PCons(t57384_g, PCons(t57328_g, PCons(t57454_g, PCons(t43735_g, NIL)))))
    t58203_ar = (((t8548_g))(t9225_g))(t43188_g)
    t58204_tp = (((t8548_g))(t58203_ar))(t58202_ar)
    t58205_tp = t5809_g("!s:num->A n. LENGTH(list_of_seq s n) = n")
    t58206_ar = (t58205_tp, t58204_tp)
    t9927_g(t58206_ar)
end
# source lists.ml:666:1534786
const t58207_g = let
    t58208_ar = ((t11397_g))(PCons(t45049_g, PCons(t57362_g, PCons(t57320_g, PCons(t44032_g, NIL)))))
    t58209_ar = ((t8574_g))(t9550_g)
    t58210_ar = t11320_g(PCons(t57384_g, PCons(t43984_g, PCons(t58053_g, PCons(t58201_g, NIL)))))
    t58211_ar = t11326_g(PCons(t11663_g, NIL))
    t58212_ar = (((t8548_g))(t9225_g))(t58211_ar)
    t58213_ar = (((t8548_g))(t58212_ar))(t43188_g)
    t58214_ar = (((t8548_g))(t58213_ar))(t58210_ar)
    t58215_ar = (((t8548_g))(t58214_ar))(t58209_ar)
    t58216_tp = (((t8548_g))(t58215_ar))(t58208_ar)
    t58217_tp = t5809_g("!s:num->A m n. m < n ==> EL m (list_of_seq s n) = s m")
    t58218_ar = (t58217_tp, t58216_tp)
    t9927_g(t58218_ar)
end
# source lists.ml:673:1535079
const t58219_g = let
    t58220_c = ((t6377_g))(t57470_g)
    t58221_ar = PCons(t58220_c, PCons(t58201_g, PCons(t57328_g, NIL)))
    t58222_tp = t11320_g(t58221_ar)
    t58223_tp = t5809_g("!s:num->A n. list_of_seq s n = [] <=> n = 0")
    t58224_ar = (t58223_tp, t58222_tp)
    t9927_g(t58224_ar)
end
# source lists.ml:677:1535225
const t58225_g = let
    t58226_tp = t11388_g(PCons(t57433_g, PCons(t58201_g, PCons(t58207_g, NIL))))
    t58227_tp = t5809_g("!l:A list. list_of_seq (\\i. EL i l) (LENGTH l) = l")
    t58228_ar = (t58227_tp, t58226_tp)
    t9927_g(t58228_ar)
end
# source lists.ml:681:1535373
const t58229_g = let
    t58230_tp = t17435_g(PCons(t58225_g, PCons(t58201_g, NIL)))
    t58231_tp = t5809_g("!(l:A list) n. LENGTH l = n <=> l = list_of_seq (\\i. EL i l) n")
    t58232_ar = (t58231_tp, t58230_tp)
    t9927_g(t58232_ar)
end
# source lists.ml:685:1535532
const t58233_g = let
    t58234_ar = ((t11330_g))(PCons(t57330_g, PCons(t57384_g, PCons(t57459_g, PCons(t14248_g, NIL)))))
    t58235_ar = (((t8548_g))(t9225_g))(t9225_g)
    t58236_ar = (((t8548_g))(t58235_ar))(t43188_g)
    t58237_tp = (((t8548_g))(t58236_ar))(t58234_ar)
    t58238_tp = t5809_g("!f (g:A->B) n. MAP g (list_of_seq f n) = list_of_seq (g o f) n")
    t58239_ar = (t58238_tp, t58237_tp)
    t9927_g(t58239_ar)
end
# source lists.ml:690:1535731
const t58240_g = let
    t58241_ar = ((t11397_g))(PCons(t44014_g, PCons(t45139_g, PCons(t58207_g, PCons(t14248_g, NIL)))))
    t58242_ar = ((t11397_g))(PCons(t43185_g, PCons(t58207_g, NIL)))
    t58243_ar = t11320_g(PCons(t57433_g, PCons(t58201_g, PCons(t57328_g, PCons(t58077_g, NIL)))))
    t58244_ar = ((t8574_g))(t9225_g)
    t58245_c = ((t6550_g))(t57384_g)
    t58246_ar = PCons(t58245_c, NIL)
    t58247_ar = t11320_g(t58246_ar)
    t58248_ar = (((t8548_g))(t58247_ar))(t58244_ar)
    t58249_ar = (((t8548_g))(t58248_ar))(t58243_ar)
    t58250_ar = (((t8548_g))(t58249_ar))(t43188_g)
    t58251_ar = (((t8548_g))(t58250_ar))(t58242_ar)
    t58252_tp = (((t8548_g))(t58251_ar))(t58241_ar)
    t58253_tp = t5809_g("(!(f:num->A). list_of_seq f 0 = []) /\\\n   (!(f:num->A) n.\n        list_of_seq f (SUC n) = CONS (f 0) (list_of_seq (f o SUC) n))")
    t58254_ar = (t58253_tp, t58252_tp)
    t9927_g(t58254_ar)
end
# source lists.ml:703:1536377
function t58255_g(t58256_a, t58257_a)
    @nospecialize t58256_a
    @nospecialize t58257_a
    t58258_tryr = nothing
    try
        t58260_tp = type_of(t58256_a)
        t58261_c = (t58260_tp, aty)
        t58262_tp = PCons(t58261_c, NIL)
        t58263_ar = ("CONS", t58262_tp)
        l58264_cons = mk_const(t58263_ar)
        t58265_tp = mk_comb((l58264_cons, t58256_a))
        t58266_ar = (t58265_tp, t58257_a)
        t58258_tryr = mk_comb(t58266_ar)
    catch t58267_exn
        if !(t58267_exn isa MLException); rethrow(); end
        t58259_tryd = false
        if !t58259_tryd
            if ((t58267_exn) isa HolError)
                t58258_tryr = ml_failwith("mk_cons")
                t58259_tryd = true
            end
        end
        if !t58259_tryd; rethrow(); end
    end
    return t58258_tryr
end
function t58255_g(t58268_a)
    @nospecialize t58268_a
    return (t58269_a) -> begin
    @nospecialize t58269_a
        return t58255_g(t58268_a, t58269_a)
end
end
# source lists.ml:708:1536523
function t58270_g(t58271_a)
    @nospecialize t58271_a
    l58272_tms = getfield((t58271_a), 1)
    l58273_ty = getfield((t58271_a), 2)
    t58274_tryr = nothing
    try
        l58276_nil = mk_const(("NIL", PCons((l58273_ty, aty), NIL)))
        t58277_ifr = nothing
        if (ml_eq(l58272_tms, NIL))
            t58277_ifr = l58276_nil
        else
            l58278_cons = mk_const(("CONS", PCons((l58273_ty, aty), NIL)))
            t58279_ar = ((t2126_g))(l58278_cons)
            t58277_ifr = t450_g(t58279_ar, l58272_tms, l58276_nil)
        end
        t58274_tryr = t58277_ifr
    catch t58280_exn
        if !(t58280_exn isa MLException); rethrow(); end
        t58275_tryd = false
        if !t58275_tryd
            if ((t58280_exn) isa HolError)
                t58274_tryr = ml_failwith("mk_list")
                t58275_tryd = true
            end
        end
        if !t58275_tryd; rethrow(); end
    end
    return t58274_tryr
end
# source lists.ml:715:1536747
function t58281_g(t58282_a)
    @nospecialize t58282_a
    t58283_tryr = nothing
    try
        t58285_ar = t325_g(t58282_a)
        t58286_tp = type_of(t58285_ar)
        t58287_ar = (t58282_a, t58286_tp)
        t58283_tryr = t58270_g(t58287_ar)
    catch t58288_exn
        if !(t58288_exn isa MLException); rethrow(); end
        t58284_tryd = false
        if !t58284_tryd
            if ((t58288_exn) isa HolError)
                t58283_tryr = ml_failwith("mk_flist")
                t58284_tryd = true
            end
        end
        if !t58284_tryd; rethrow(); end
    end
    return t58283_tryr
end
# source lists.ml:723:1537085
const t58289_g = let
    t58290_ar = ((t17434_g))(NIL)
    t58291_ar = ((t11330_g))(PCons(t57340_g, NIL))
    t58292_tp = t5809_g("l:A list")
    t58293_tp = t5809_g("l:A list")
    t58294_ar = (t58293_tp, t58292_tp)
    t58295_ar = ((t9106_g))(t58294_ar)
    t58296_ar = (((t8548_g))(t9020_g))(t58295_ar)
    t58297_ar = (((t8548_g))(t58296_ar))(t57309_g)
    t58298_ar = (((t8548_g))(t58297_ar))(t58291_ar)
    t58299_tp = (((t8548_g))(t58298_ar))(t58290_ar)
    t58300_tp = t5809_g("(!x:A. P x ==> Q x) ==> ALL P l ==> ALL Q l")
    t58301_ar = (t58300_tp, t58299_tp)
    t9927_g(t58301_ar)
end
# source lists.ml:728:1537278
const t58302_g = let
    t58303_ar = ((t17434_g))(NIL)
    t58304_ar = t11320_g(NIL)
    t58305_ar = t11320_g(PCons(t57348_g, NIL))
    t58306_tp = t5809_g("l:A list")
    t58307_tp = t5809_g("l:A list")
    t58308_ar = (t58307_tp, t58306_tp)
    t58309_ar = ((t9106_g))(t58308_ar)
    t58310_tp = t5809_g("l':B list")
    t58311_tp = t5809_g("l':B list")
    t58312_ar = (t58311_tp, t58310_tp)
    t58313_ar = ((t9106_g))(t58312_ar)
    t58314_ar = (((t8548_g))(t9020_g))(t58313_ar)
    t58315_ar = (((t8548_g))(t58314_ar))(t58309_ar)
    t58316_ar = (((t8548_g))(t58315_ar))(t57309_g)
    t58317_ar = (((t8548_g))(t58316_ar))(t58305_ar)
    t58318_ar = (((t8548_g))(t58317_ar))(t9225_g)
    t58319_ar = (((t8548_g))(t58318_ar))(t14101_g)
    t58320_ar = (((t8548_g))(t58319_ar))(t58304_ar)
    t58321_tp = (((t8548_g))(t58320_ar))(t58303_ar)
    t58322_tp = t5809_g("(!x y. (P:A->B->bool) x y ==> Q x y) ==> ALL2 P l l' ==> ALL2 Q l l'")
    t58323_ar = (t58322_tp, t58321_tp)
    t9927_g(t58323_ar)
end
# source lists.ml:735:1537593
const t58324_evalres = let
    t58325_ar = ml_deref(t12887_g)
    t58326_ar = ml_append_list(PCons(t58289_g, PCons(t58302_g, NIL)), t58325_ar)
    t58327_d = ml_assign!(t12887_g, t58326_ar)
    nothing
end
# source lists.ml:741:1537909
function t58328_g(t58329_a, t58330_a)
    @nospecialize t58329_a
    @nospecialize t58330_a
    t58331_ifr = nothing
    if (((t2175_g))(t58330_a))
        t58332_ar = ((t58328_g))(t58329_a)
        t58333_ar = ((t5977_g))(t58329_a)
        t58331_ifr = t5991_g(t58333_ar, t58332_ar, t58330_a)
    else
        t58334_ar = dest_const(t58330_a)
        t58335_ar = ml_fst(t58334_ar)
        t58336_ifr = nothing
        if (ml_eq(t58335_ar, "NIL"))
            t58336_ifr = REFL(t58330_a)
        else
            t58336_ifr = ml_failwith("LIST_CONV")
        end
        t58331_ifr = t58336_ifr
    end
    return t58331_ifr
end
function t58328_g(t58337_a)
    @nospecialize t58337_a
    return (t58338_a) -> begin
    @nospecialize t58338_a
        return t58328_g(t58337_a, t58338_a)
end
end
# source lists.ml:752:1538412
const t58339_g = let
    t58340_tp = t11320_g(PCons(t57328_g, PCons(t43735_g, NIL)))
    t58341_tp = t5809_g("LENGTH(t:A list) = LENGTH t + 0 /\\\n     LENGTH([]:A list) + n = n /\\\n     LENGTH(CONS (h:A) t) + n = LENGTH t + SUC n")
    t58342_ar = (t58341_tp, t58340_tp)
    l58343_pthc = t9927_g(t58342_ar)
    l58344_pths = ((t6609_g))(l58343_pthc)
    t58345_ar = concl(l58343_pthc)
    t58346_ar = frees(t58345_ar)
    l58347_avars = t889_g(ml_curried(ml_lt, 2), t58346_ar)
    (t58348_a) -> begin
    @nospecialize t58348_a
        t58349_scrut = t58348_a
        t58350_m = nothing
        t58351_md = false
        if !t58351_md
            l58352_ltm = nothing
            if (((t58349_scrut) isa Application) && (((getfield((t58349_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t58349_scrut), :fn)), :name)), "LENGTH"))))
                l58352_ltm = getfield((t58349_scrut), :arg)
                if (((t2187_g))(l58352_ltm))
                    t58353_ar = type_of(l58352_ltm)
                    t58354_ar = dest_type(t58353_ar)
                    t58355_ar = ml_snd(t58354_ar)
                    t58356_tp = t325_g(t58355_ar)
                    t58357_c = (t58356_tp, aty)
                    l58358_tyin = PCons(t58357_c, NIL)
                    t58359_ar = ((ml_curried(inst, 2)))(l58358_tyin)
                    t58360_lv = (((t339_g))(t58359_ar))(l58347_avars)
                    l58363_h_tm = nothing
                    l58362_n_tm = nothing
                    l58361_t_tm = nothing
                    if (((t58360_lv) isa PCons) && (((getfield((t58360_lv), :tail)) isa PCons) && (((getfield((getfield((t58360_lv), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((t58360_lv), :tail)), :tail)), :tail)) isa PNil))))
                        l58363_h_tm = getfield((t58360_lv), :head)
                        l58362_n_tm = getfield((getfield((t58360_lv), :tail)), :head)
                        l58361_t_tm = getfield((getfield((getfield((t58360_lv), :tail)), :tail)), :head)
                    else
                        throw(Match_failure("lists.ml", 764, 12))
                    end
                    t58364_ar = ((ml_curried(INST_TYPE, 2)))(l58358_tyin)
                    t58365_lv = (((t339_g))(t58364_ar))(l58344_pths)
                    l58368_pth_init = nothing
                    l58367_pth_base = nothing
                    l58366_pth_step = nothing
                    if (((t58365_lv) isa PCons) && (((getfield((t58365_lv), :tail)) isa PCons) && (((getfield((getfield((t58365_lv), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((t58365_lv), :tail)), :tail)), :tail)) isa PNil))))
                        l58368_pth_init = getfield((t58365_lv), :head)
                        l58367_pth_base = getfield((getfield((t58365_lv), :tail)), :head)
                        l58366_pth_step = getfield((getfield((getfield((t58365_lv), :tail)), :tail)), :head)
                    else
                        throw(Match_failure("lists.ml", 765, 12))
                    end
                    t58369_cell = MLRef(nothing)
                    t58369_cell[] = (t58370_a) -> begin
    @nospecialize t58370_a
                        t58371_ar = concl(t58370_a)
                        t58372_ar = rand(t58371_ar)
                        t58373_lv = dest_comb(t58372_ar)
                        l58374_altm = getfield((t58373_lv), 1)
                        l58375_ntm = getfield((t58373_lv), 2)
                        t58376_ar = rand(l58374_altm)
                        l58377_ltm = rand(t58376_ar)
                        t58378_ifr = nothing
                        if (((t2175_g))(l58377_ltm))
                            t58379_lv = ((t2174_g))(l58377_ltm)
                            l58380_htm = getfield((t58379_lv), 1)
                            l58381_ttm = getfield((t58379_lv), 2)
                            l58382_th1 = INST(PCons((l58380_htm, l58363_h_tm), PCons((l58381_ttm, l58361_t_tm), PCons((l58375_ntm, l58362_n_tm), NIL))), l58366_pth_step)
                            t58383_ar = concl(l58382_th1)
                            t58384_ar = rand(t58383_ar)
                            t58385_lv = dest_comb(t58384_ar)
                            l58386_ftm = getfield((t58385_lv), 1)
                            l58387_stm = getfield((t58385_lv), 2)
                            t58388_ar = ((t50251_g))(l58387_stm)
                            t58389_ar = (((t5853_g))(l58386_ftm))(t58388_ar)
                            l58390_th2 = TRANS(l58382_th1, t58389_ar)
                            t58391_ar = TRANS(t58370_a, l58390_th2)
                            t58378_ifr = ((t58369_cell[]))(t58391_ar)
                        else
                            t58392_ar = INST(PCons((l58375_ntm, l58362_n_tm), NIL), l58367_pth_base)
                            t58378_ifr = TRANS(t58370_a, t58392_ar)
                        end
    return t58378_ifr
end
                    t58393_tryr = nothing
                    try
                        t58395_tp = rand(t58348_a)
                        t58396_c = (t58395_tp, l58361_t_tm)
                        t58397_ar = PCons(t58396_c, NIL)
                        t58398_ar = INST(t58397_ar, l58368_pth_init)
                        t58393_tryr = ((t58369_cell[]))(t58398_ar)
                    catch t58399_exn
                        if !(t58399_exn isa MLException); rethrow(); end
                        t58394_tryd = false
                        if !t58394_tryd
                            if ((t58399_exn) isa HolError)
                                t58393_tryr = ml_failwith("LENGTH_CONV")
                                t58394_tryd = true
                            end
                        end
                        if !t58394_tryd; rethrow(); end
                    end
                    t58350_m = t58393_tryr
                    t58351_md = true
                end
            end
        end
        if !t58351_md
            t58350_m = ml_failwith("LENGTH_CONV")
            t58351_md = true
        end
        if !t58351_md
            throw(Match_failure("lists.ml", 761, 4))
        end
    return t58350_m
end
end
# source lists.ml:781:1539586
const t58400_g = let
    t58401_tp = t11388_g(PCons(t57362_g, PCons(t57320_g, PCons(t57322_g, NIL))))
    t58402_tp = t5809_g("EL 0 (CONS (h:A) t) = h /\\\n      (n = SUC m ==> EL n (CONS h t) = EL m t)")
    t58403_ar = (t58402_tp, t58401_tp)
    l58404_pthc = t9927_g(t58403_ar)
    t58405_ar = ((t6609_g))(l58404_pthc)
    l58406_pths = (((t339_g))(t6687_g))(t58405_ar)
    t58407_ar = concl(l58404_pthc)
    t58408_ar = frees(t58407_ar)
    l58409_avars = t889_g(ml_curried(ml_lt, 2), t58408_ar)
    (t58410_a) -> begin
    @nospecialize t58410_a
        t58411_scrut = t58410_a
        t58412_m = nothing
        t58413_md = false
        if !t58413_md
            l58414_ntm = nothing
            l58415_ltm = nothing
            if (((t58411_scrut) isa Application) && (((getfield((t58411_scrut), :fn)) isa Application) && (((getfield((getfield((t58411_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t58411_scrut), :fn)), :fn)), :name)), "EL")))))
                l58414_ntm = getfield((getfield((t58411_scrut), :fn)), :arg)
                l58415_ltm = getfield((t58411_scrut), :arg)
                if (((t2187_g))(l58415_ltm))
                    t58416_ar = type_of(l58415_ltm)
                    t58417_ar = dest_type(t58416_ar)
                    t58418_ar = ml_snd(t58417_ar)
                    t58419_tp = t325_g(t58418_ar)
                    t58420_c = (t58419_tp, aty)
                    l58421_tyin = PCons(t58420_c, NIL)
                    t58422_ar = ((ml_curried(inst, 2)))(l58421_tyin)
                    t58423_lv = (((t339_g))(t58422_ar))(l58409_avars)
                    l58427_h_tm = nothing
                    l58426_m_tm = nothing
                    l58425_n_tm = nothing
                    l58424_t_tm = nothing
                    if (((t58423_lv) isa PCons) && (((getfield((t58423_lv), :tail)) isa PCons) && (((getfield((getfield((t58423_lv), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((t58423_lv), :tail)), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((getfield((t58423_lv), :tail)), :tail)), :tail)), :tail)) isa PNil)))))
                        l58427_h_tm = getfield((t58423_lv), :head)
                        l58426_m_tm = getfield((getfield((t58423_lv), :tail)), :head)
                        l58425_n_tm = getfield((getfield((getfield((t58423_lv), :tail)), :tail)), :head)
                        l58424_t_tm = getfield((getfield((getfield((getfield((t58423_lv), :tail)), :tail)), :tail)), :head)
                    else
                        throw(Match_failure("lists.ml", 792, 12))
                    end
                    t58428_ar = ((ml_curried(INST_TYPE, 2)))(l58421_tyin)
                    t58429_lv = (((t339_g))(t58428_ar))(l58406_pths)
                    l58431_pth_base = nothing
                    l58430_pth_step = nothing
                    if (((t58429_lv) isa PCons) && (((getfield((t58429_lv), :tail)) isa PCons) && ((getfield((getfield((t58429_lv), :tail)), :tail)) isa PNil)))
                        l58431_pth_base = getfield((t58429_lv), :head)
                        l58430_pth_step = getfield((getfield((t58429_lv), :tail)), :head)
                    else
                        throw(Match_failure("lists.ml", 793, 12))
                    end
                    t58432_cell = MLRef(nothing)
                    t58432_cell[] = (t58433_a) -> begin
    @nospecialize t58433_a
                        t58434_ar = concl(t58433_a)
                        t58435_ar = rand(t58434_ar)
                        t58436_lv = dest_comb(t58435_ar)
                        l58437_entm = getfield((t58436_lv), 1)
                        l58438_ltm = getfield((t58436_lv), 2)
                        t58439_lv = ((t2174_g))(l58438_ltm)
                        l58440_htm = getfield((t58439_lv), 1)
                        l58441_ttm = getfield((t58439_lv), 2)
                        t58442_lv = dest_comb(l58437_entm)
                        l58443_etm = getfield((t58442_lv), 1)
                        l58444_ntm = getfield((t58442_lv), 2)
                        l58445_n = ((t2188_g))(l58444_ntm)
                        t58446_ifr = nothing
                        if (bn_eq_slash(l58445_n, t948_g))
                            t58447_ar = INST(PCons((l58440_htm, l58427_h_tm), PCons((l58441_ttm, l58424_t_tm), NIL)), l58431_pth_base)
                            t58446_ifr = TRANS(t58433_a, t58447_ar)
                        else
                            l58448_th1 = ((t50572_g))(l58444_ntm)
                            t58449_ar = concl(l58448_th1)
                            t58450_ar = rand(t58449_ar)
                            t58451_tp = rand(t58450_ar)
                            t58452_c = (t58451_tp, l58426_m_tm)
                            t58453_c = PCons(t58452_c, PCons((l58440_htm, l58427_h_tm), PCons((l58441_ttm, l58424_t_tm), NIL)))
                            t58454_ar = PCons((l58444_ntm, l58425_n_tm), t58453_c)
                            l58455_th2 = INST(t58454_ar, l58430_pth_step)
                            t58456_ar = t6468_g(l58448_th1, l58455_th2)
                            l58457_th3 = TRANS(t58433_a, t58456_ar)
                            t58446_ifr = ((t58432_cell[]))(l58457_th3)
                        end
    return t58446_ifr
end
                    t58458_tryr = nothing
                    try
                        t58460_ar = REFL(t58410_a)
                        t58458_tryr = ((t58432_cell[]))(t58460_ar)
                    catch t58461_exn
                        if !(t58461_exn isa MLException); rethrow(); end
                        t58459_tryd = false
                        if !t58459_tryd
                            if ((t58461_exn) isa HolError)
                                t58458_tryr = ml_failwith("EL_CONV")
                                t58459_tryd = true
                            end
                        end
                        if !t58459_tryd; rethrow(); end
                    end
                    t58412_m = t58458_tryr
                    t58413_md = true
                end
            end
        end
        if !t58413_md
            t58412_m = ml_failwith("EL_CONV")
            t58413_md = true
        end
        if !t58413_md
            throw(Match_failure("lists.ml", 789, 4))
        end
    return t58412_m
end
end
# source lists.ml:810:1540741
const t58462_g = let
    t58463_c = ((t6377_g))(t57401_g)
    t58464_c = PCons(t58463_c, NIL)
    t58465_c = PCons(t57326_g, t58464_c)
    t58466_c = PCons(t57396_g, t58465_c)
    t58467_ar = PCons(t57324_g, t58466_c)
    t58468_tp = t11388_g(t58467_ar)
    t58469_tp = t5809_g("l:A list = APPEND l [] /\\\n     APPEND (REVERSE []) l:A list = l /\\\n     APPEND (REVERSE (CONS h t)) l = APPEND (REVERSE t) (CONS h l)")
    t58470_ar = (t58469_tp, t58468_tp)
    l58471_pthc = t9927_g(t58470_ar)
    t58472_ar = ((t6609_g))(l58471_pthc)
    l58473_pths = (((t339_g))(t6687_g))(t58472_ar)
    t58474_ar = concl(l58471_pthc)
    t58475_ar = frees(t58474_ar)
    l58476_avars = t889_g(ml_curried(ml_lt, 2), t58475_ar)
    (t58477_a) -> begin
    @nospecialize t58477_a
        t58478_scrut = t58477_a
        t58479_m = nothing
        t58480_md = false
        if !t58480_md
            l58481_ltm = nothing
            if (((t58478_scrut) isa Application) && (((getfield((t58478_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t58478_scrut), :fn)), :name)), "REVERSE"))))
                l58481_ltm = getfield((t58478_scrut), :arg)
                t58482_ar = type_of(l58481_ltm)
                t58483_ar = dest_type(t58482_ar)
                t58484_ar = ml_snd(t58483_ar)
                t58485_tp = t325_g(t58484_ar)
                t58486_c = (t58485_tp, aty)
                l58487_tyin = PCons(t58486_c, NIL)
                t58488_ar = ((ml_curried(inst, 2)))(l58487_tyin)
                t58489_lv = (((t339_g))(t58488_ar))(l58476_avars)
                l58492_h_tm = nothing
                l58491_l_tm = nothing
                l58490_t_tm = nothing
                if (((t58489_lv) isa PCons) && (((getfield((t58489_lv), :tail)) isa PCons) && (((getfield((getfield((t58489_lv), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((t58489_lv), :tail)), :tail)), :tail)) isa PNil))))
                    l58492_h_tm = getfield((t58489_lv), :head)
                    l58491_l_tm = getfield((getfield((t58489_lv), :tail)), :head)
                    l58490_t_tm = getfield((getfield((getfield((t58489_lv), :tail)), :tail)), :head)
                else
                    throw(Match_failure("lists.ml", 822, 12))
                end
                t58493_ar = ((ml_curried(INST_TYPE, 2)))(l58487_tyin)
                t58494_lv = (((t339_g))(t58493_ar))(l58473_pths)
                l58497_pth_init = nothing
                l58496_pth_base = nothing
                l58495_pth_step = nothing
                if (((t58494_lv) isa PCons) && (((getfield((t58494_lv), :tail)) isa PCons) && (((getfield((getfield((t58494_lv), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((t58494_lv), :tail)), :tail)), :tail)) isa PNil))))
                    l58497_pth_init = getfield((t58494_lv), :head)
                    l58496_pth_base = getfield((getfield((t58494_lv), :tail)), :head)
                    l58495_pth_step = getfield((getfield((getfield((t58494_lv), :tail)), :tail)), :head)
                else
                    throw(Match_failure("lists.ml", 823, 12))
                end
                t58498_cell = MLRef(nothing)
                t58498_cell[] = (t58499_a) -> begin
    @nospecialize t58499_a
                    t58500_ar = concl(t58499_a)
                    t58501_ar = rand(t58500_ar)
                    t58502_lv = dest_comb(t58501_ar)
                    l58503_ahtm = getfield((t58502_lv), 1)
                    l58504_ltm = getfield((t58502_lv), 2)
                    t58505_ar = rand(l58503_ahtm)
                    l58506_httm = rand(t58505_ar)
                    t58507_ifr = nothing
                    if (((t2175_g))(l58506_httm))
                        t58508_lv = ((t2174_g))(l58506_httm)
                        l58509_htm = getfield((t58508_lv), 1)
                        l58510_ttm = getfield((t58508_lv), 2)
                        l58511_th1 = INST(PCons((l58509_htm, l58492_h_tm), PCons((l58504_ltm, l58491_l_tm), PCons((l58510_ttm, l58490_t_tm), NIL))), l58495_pth_step)
                        t58512_ar = TRANS(t58499_a, l58511_th1)
                        t58507_ifr = ((t58498_cell[]))(t58512_ar)
                    else
                        t58513_ar = INST(PCons((l58504_ltm, l58491_l_tm), NIL), l58496_pth_base)
                        t58507_ifr = TRANS(t58499_a, t58513_ar)
                    end
    return t58507_ifr
end
                t58514_tryr = nothing
                try
                    t58516_ar = INST(PCons((t58477_a, l58491_l_tm), NIL), l58497_pth_init)
                    t58514_tryr = ((t58498_cell[]))(t58516_ar)
                catch t58517_exn
                    if !(t58517_exn isa MLException); rethrow(); end
                    t58515_tryd = false
                    if !t58515_tryd
                        if ((t58517_exn) isa HolError)
                            t58514_tryr = ml_failwith("REVERSE_CONV")
                            t58515_tryd = true
                        end
                    end
                    if !t58515_tryd; rethrow(); end
                end
                t58479_m = t58514_tryr
                t58480_md = true
            end
        end
        if !t58480_md
            t58479_m = ml_failwith("REVERSE_CONV")
            t58480_md = true
        end
        if !t58480_md
            throw(Match_failure("lists.ml", 819, 4))
        end
    return t58479_m
end
end
# source lists.ml:837:1541834
const t58518_g = let
    t58519_c = ((t6377_g))(t57401_g)
    t58520_c = PCons(t58519_c, NIL)
    t58521_c = PCons(t57384_g, t58520_c)
    t58522_c = PCons(t57396_g, t58521_c)
    t58523_ar = PCons(t57324_g, t58522_c)
    t58524_tp = t11388_g(t58523_ar)
    t58525_tp = t5809_g("l:A list = APPEND l [] /\\\n     APPEND (list_of_seq f 0) l:A list = l /\\\n     (n = SUC m\n      ==> APPEND (list_of_seq f n) l =\n          APPEND (list_of_seq f m) (CONS (f m) l))")
    t58526_ar = (t58525_tp, t58524_tp)
    l58527_pthc = t9927_g(t58526_ar)
    t58528_ar = ((t6609_g))(l58527_pthc)
    l58529_pths = (((t339_g))(t6687_g))(t58528_ar)
    t58530_ar = concl(l58527_pthc)
    t58531_ar = frees(t58530_ar)
    l58532_avars = t889_g(ml_curried(ml_lt, 2), t58531_ar)
    (t58533_a) -> begin
    @nospecialize t58533_a
        t58534_scrut = t58533_a
        t58535_m = nothing
        t58536_md = false
        if !t58536_md
            l58537_ftm = nothing
            l58538_ntm = nothing
            if (((t58534_scrut) isa Application) && (((getfield((t58534_scrut), :fn)) isa Application) && (((getfield((getfield((t58534_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t58534_scrut), :fn)), :fn)), :name)), "list_of_seq")))))
                l58537_ftm = getfield((getfield((t58534_scrut), :fn)), :arg)
                l58538_ntm = getfield((t58534_scrut), :arg)
                t58539_ar = type_of(l58537_ftm)
                t58540_ar = t1772_g(t58539_ar)
                t58541_tp = ml_snd(t58540_ar)
                t58542_c = (t58541_tp, aty)
                l58543_tyin = PCons(t58542_c, NIL)
                t58544_ar = ((ml_curried(inst, 2)))(l58543_tyin)
                t58545_lv = (((t339_g))(t58544_ar))(l58532_avars)
                l58549_f_tm = nothing
                l58548_l_tm = nothing
                l58547_m_tm = nothing
                l58546_n_tm = nothing
                if (((t58545_lv) isa PCons) && (((getfield((t58545_lv), :tail)) isa PCons) && (((getfield((getfield((t58545_lv), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((t58545_lv), :tail)), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((getfield((t58545_lv), :tail)), :tail)), :tail)), :tail)) isa PNil)))))
                    l58549_f_tm = getfield((t58545_lv), :head)
                    l58548_l_tm = getfield((getfield((t58545_lv), :tail)), :head)
                    l58547_m_tm = getfield((getfield((getfield((t58545_lv), :tail)), :tail)), :head)
                    l58546_n_tm = getfield((getfield((getfield((getfield((t58545_lv), :tail)), :tail)), :tail)), :head)
                else
                    throw(Match_failure("lists.ml", 851, 12))
                end
                t58550_ar = ((ml_curried(INST_TYPE, 2)))(l58543_tyin)
                t58551_lv = (((t339_g))(t58550_ar))(l58529_pths)
                l58554_pth_init = nothing
                l58553_pth_base = nothing
                l58552_pth_step = nothing
                if (((t58551_lv) isa PCons) && (((getfield((t58551_lv), :tail)) isa PCons) && (((getfield((getfield((t58551_lv), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((t58551_lv), :tail)), :tail)), :tail)) isa PNil))))
                    l58554_pth_init = getfield((t58551_lv), :head)
                    l58553_pth_base = getfield((getfield((t58551_lv), :tail)), :head)
                    l58552_pth_step = getfield((getfield((getfield((t58551_lv), :tail)), :tail)), :head)
                else
                    throw(Match_failure("lists.ml", 852, 12))
                end
                l58555_bflag = is_abs(l58537_ftm)
                t58556_cell = MLRef(nothing)
                t58556_cell[] = (t58557_a) -> begin
    @nospecialize t58557_a
                    t58558_ar = concl(t58557_a)
                    t58559_ar = rand(t58558_ar)
                    t58560_lv = dest_comb(t58559_ar)
                    l58561_nftm = getfield((t58560_lv), 1)
                    l58562_ltm = getfield((t58560_lv), 2)
                    t58563_ar = rand(l58561_nftm)
                    t58564_lv = dest_comb(t58563_ar)
                    l58565_lftm = getfield((t58564_lv), 1)
                    l58566_ntm = getfield((t58564_lv), 2)
                    l58567_ftm = rand(l58565_lftm)
                    l58568_n = ((t2188_g))(l58566_ntm)
                    t58569_ifr = nothing
                    if (bn_eq_slash(l58568_n, t948_g))
                        t58570_ar = INST(PCons((l58567_ftm, l58549_f_tm), PCons((l58562_ltm, l58548_l_tm), NIL)), l58553_pth_base)
                        t58569_ifr = TRANS(t58557_a, t58570_ar)
                    else
                        l58571_th1 = ((t50572_g))(l58566_ntm)
                        t58572_ar = concl(l58571_th1)
                        t58573_ar = rand(t58572_ar)
                        t58574_tp = rand(t58573_ar)
                        t58575_c = (t58574_tp, l58547_m_tm)
                        t58576_c = PCons(t58575_c, PCons((l58567_ftm, l58549_f_tm), PCons((l58562_ltm, l58548_l_tm), NIL)))
                        t58577_ar = PCons((l58566_ntm, l58546_n_tm), t58576_c)
                        l58578_th2 = INST(t58577_ar, l58552_pth_step)
                        t58579_ar = t6468_g(l58571_th1, l58578_th2)
                        l58580_th3 = TRANS(t58557_a, t58579_ar)
                        t58581_ifr = nothing
                        if (ml_not(l58555_bflag))
                            t58581_ifr = l58580_th3
                        else
                            t58582_ar = concl(l58580_th3)
                            t58583_ar = rand(t58582_ar)
                            t58584_lv = dest_comb(t58583_ar)
                            l58585_jtm = getfield((t58584_lv), 1)
                            l58586_ctxtm = getfield((t58584_lv), 2)
                            t58587_lv = dest_comb(l58586_ctxtm)
                            l58588_cttm = getfield((t58587_lv), 1)
                            l58589_xtm = getfield((t58587_lv), 2)
                            t58590_lv = dest_comb(l58588_cttm)
                            l58591_ctm = getfield((t58590_lv), 1)
                            l58592_ttm = getfield((t58590_lv), 2)
                            t58593_ar = t5839_g(l58592_ttm)
                            t58594_ar = (((t5853_g))(l58591_ctm))(t58593_ar)
                            t58595_ar = t5860_g(t58594_ar, l58589_xtm)
                            t58596_ar = (((t5853_g))(l58585_jtm))(t58595_ar)
                            t58581_ifr = TRANS(l58580_th3, t58596_ar)
                        end
                        l58597_th4 = t58581_ifr
                        t58569_ifr = ((t58556_cell[]))(l58597_th4)
                    end
    return t58569_ifr
end
                t58598_tryr = nothing
                try
                    t58600_ar = INST(PCons((t58533_a, l58548_l_tm), NIL), l58554_pth_init)
                    t58598_tryr = ((t58556_cell[]))(t58600_ar)
                catch t58601_exn
                    if !(t58601_exn isa MLException); rethrow(); end
                    t58599_tryd = false
                    if !t58599_tryd
                        if ((t58601_exn) isa HolError)
                            t58598_tryr = ml_failwith("LIST_OF_SEQ_CONV")
                            t58599_tryd = true
                        end
                    end
                    if !t58599_tryd; rethrow(); end
                end
                t58535_m = t58598_tryr
                t58536_md = true
            end
        end
        if !t58536_md
            t58535_m = ml_failwith("LIST_OF_SEQ_CONV")
            t58536_md = true
        end
        if !t58536_md
            throw(Match_failure("lists.ml", 848, 4))
        end
    return t58535_m
end
end
# source lists.ml:882:1543840
const t58602_initres = let
    t58603_lv = t56864_g("char = ASCII bool bool bool bool bool bool bool bool")
    l58604_char_INDUCT = getfield((t58603_lv), 1)
    l58605_char_RECURSION = getfield((t58603_lv), 2)
    (l58604_char_INDUCT, l58605_char_RECURSION)
end
const t58606_g = getfield(t58602_initres, 1)
const t58607_g = getfield(t58602_initres, 2)
# source lists.ml:885:1543944
const t58608_evalres = let
    t58609_tp = t5802_g("char list")
    t58610_ar = ("string", t58609_tp)
    t58611_d = ((t4176_g))(t58610_ar)
    nothing
end
# source lists.ml:887:1543986
const t58612_initres = let
    l58617_bool_of_term = (t58613_a) -> begin
    @nospecialize t58613_a
        t58614_scrut = t58613_a
        t58615_m = nothing
        t58616_md = false
        if !t58616_md
            if (((t58614_scrut) isa Constant) && (ml_equal((getfield((t58614_scrut), :name)), "T")))
                t58615_m = true
                t58616_md = true
            end
        end
        if !t58616_md
            if (((t58614_scrut) isa Constant) && (ml_equal((getfield((t58614_scrut), :name)), "F")))
                t58615_m = false
                t58616_md = true
            end
        end
        if !t58616_md
            t58615_m = ml_failwith("bool_of_term")
            t58616_md = true
        end
        if !t58616_md
            throw(Match_failure("lists.ml", 889, 4))
        end
    return t58615_m
end
    l58638_code_of_term = (t58618_a) -> begin
    @nospecialize t58618_a
        t58619_lv = ((t1829_g))(t58618_a)
        l58620_f = getfield((t58619_lv), 1)
        l58621_tms = getfield((t58619_lv), 2)
        t58622_bl = is_const(l58620_f)
        t58623_br = false
        if t58622_bl
            t58624_ar = dest_const(l58620_f)
            t58625_ar = ml_fst(t58624_ar)
            t58623_br = ml_eq(t58625_ar, "ASCII")
        end
        t58626_ar = t58623_br
        t58627_bl = ml_not(t58626_ar)
        t58628_br = true
        if !(t58627_bl)
            t58629_ar = ((t632_g))(l58621_tms)
            t58630_ar = ml_eq(t58629_ar, 8)
            t58628_br = ml_not(t58630_ar)
        end
        t58631_ifr = nothing
        if (t58628_br)
            t58631_ifr = ml_failwith("code_of_term")
        else
            t58632_ar = ((t374_g))(l58621_tms)
            t58633_ar = (((t339_g))(l58617_bool_of_term))(t58632_ar)
            t58631_ifr = t450_g((t58634_a) -> begin
    @nospecialize t58634_a
                return (t58635_a) -> begin
    @nospecialize t58635_a
                    t58636_ifr = nothing
                    if (t58634_a)
                        t58637_ar = ml_imul(2, t58635_a)
                        t58636_ifr = ml_iadd(1, t58637_ar)
                    else
                        t58636_ifr = ml_imul(2, t58635_a)
                    end
    return t58636_ifr
end
end, t58633_ar, 0)
        end
    return t58631_ifr
end
    l58639_char_of_term = (((t301_g))(ml_char_chr))(l58638_code_of_term)
    l58656_dest_string = (t58640_a) -> begin
    @nospecialize t58640_a
        t58641_tryr = nothing
        try
            l58643_tms = t2176_g(t58640_a)
            t58644_ar = type_of(t58640_a)
            t58645_ar = dest_type(t58644_ar)
            t58646_ar = ml_snd(t58645_ar)
            t58647_ar = t325_g(t58646_ar)
            t58648_ar = dest_type(t58647_ar)
            t58649_ar = ml_fst(t58648_ar)
            t58650_ifr = nothing
            if (ml_neq(t58649_ar, "char"))
                t58650_ifr = t266_g(nothing)
            else
                t58651_ar = ((ml_curried(ml_string_make, 2)))(1)
                t58652_ar = (((t301_g))(t58651_ar))(l58639_char_of_term)
                l58653_ccs = (((t339_g))(t58652_ar))(l58643_tms)
                t58654_ar = t924_g(l58653_ccs)
                t58650_ifr = ml_string_escaped(t58654_ar)
            end
            t58641_tryr = t58650_ifr
        catch t58655_exn
            if !(t58655_exn isa MLException); rethrow(); end
            t58642_tryd = false
            if !t58642_tryd
                if ((t58655_exn) isa HolError)
                    t58641_tryr = ml_failwith("dest_string")
                    t58642_tryd = true
                end
            end
            if !t58642_tryd; rethrow(); end
        end
    return t58641_tryr
end
    l58664_mk_bool = (t58657_a) -> begin
    @nospecialize t58657_a
        t58658_tp = t5809_g("F")
        t58659_tp = t5809_g("T")
        t58660_lv = (t58659_tp, t58658_tp)
        l58661_true_tm = getfield((t58660_lv), 1)
        l58662_false_tm = getfield((t58660_lv), 2)
        t58663_ifr = nothing
        if (t58657_a)
            t58663_ifr = l58661_true_tm
        else
            t58663_ifr = l58662_false_tm
        end
    return t58663_ifr
end
    l58665_ascii_tm = t5809_g("ASCII")
    l58676_mk_code = (t58666_a) -> begin
    @nospecialize t58666_a
        t58667_ar = t584_g(0, 7)
        l58673_lis = (((t339_g))((t58668_a) -> begin
    @nospecialize t58668_a
            t58669_ar = ml_ilsl(1, t58668_a)
            t58670_ar = ml_idiv(t58666_a, t58669_ar)
            t58671_ar = ml_imod(t58670_ar, 2)
            t58672_ar = ml_eq(t58671_ar, 1)
    return ((l58664_mk_bool))(t58672_ar)
end))(t58667_ar)
    return t450_g((t58674_a) -> begin
    @nospecialize t58674_a
            return (t58675_a) -> begin
    @nospecialize t58675_a
    return mk_comb((t58675_a, t58674_a))
end
end, l58673_lis, l58665_ascii_tm)
end
    t58677_ar = t584_g(0, 255)
    t58678_ar = ml_array_of_list(t58677_ar)
    l58679_codes = ml_array_map(l58676_mk_code, t58678_ar)
    l58681_mk_code = (t58680_a) -> begin
    @nospecialize t58680_a
    return ml_array_get(l58679_codes, t58680_a)
end
    l58682_mk_char = (((t301_g))(l58681_mk_code))(ml_char_code)
    l58693_mk_string = (t58683_a) -> begin
    @nospecialize t58683_a
        t58684_ar = ml_string_length(t58683_a)
        t58685_ar = ml_isub(t58684_ar, 1)
        t58686_ar = t584_g(0, t58685_ar)
        l58689_ns = (((t339_g))((t58687_a) -> begin
    @nospecialize t58687_a
            t58688_ar = ml_string_get_char(t58683_a, t58687_a)
    return ml_char_code(t58688_ar)
end))(t58686_ar)
        t58690_tp = t5802_g("char")
        t58691_tp = (((t339_g))(l58681_mk_code))(l58689_ns)
        t58692_ar = (t58691_tp, t58690_tp)
    return t58270_g(t58692_ar)
end
    t58694_c = t5809_g("c7:bool")
    t58695_c = PCons(t58694_c, NIL)
    t58696_c = t5809_g("c6:bool")
    t58697_c = PCons(t58696_c, t58695_c)
    t58698_c = t5809_g("c5:bool")
    t58699_c = PCons(t58698_c, t58697_c)
    t58700_c = t5809_g("c4:bool")
    t58701_c = PCons(t58700_c, t58699_c)
    t58702_c = t5809_g("c3:bool")
    t58703_c = PCons(t58702_c, t58701_c)
    t58704_c = t5809_g("c2:bool")
    t58705_c = PCons(t58704_c, t58703_c)
    t58706_c = t5809_g("c1:bool")
    t58707_tp = PCons(t58706_c, t58705_c)
    t58708_c = t5809_g("b7:bool")
    t58709_c = PCons(t58708_c, NIL)
    t58710_c = t5809_g("b6:bool")
    t58711_c = PCons(t58710_c, t58709_c)
    t58712_c = t5809_g("b5:bool")
    t58713_c = PCons(t58712_c, t58711_c)
    t58714_c = t5809_g("b4:bool")
    t58715_c = PCons(t58714_c, t58713_c)
    t58716_c = t5809_g("b3:bool")
    t58717_c = PCons(t58716_c, t58715_c)
    t58718_c = t5809_g("b2:bool")
    t58719_c = PCons(t58718_c, t58717_c)
    t58720_c = t5809_g("b1:bool")
    t58721_tp = PCons(t58720_c, t58719_c)
    t58722_c = t5809_g("a6:bool")
    t58723_c = PCons(t58722_c, NIL)
    t58724_c = t5809_g("a5:bool")
    t58725_c = PCons(t58724_c, t58723_c)
    t58726_c = t5809_g("a4:bool")
    t58727_c = PCons(t58726_c, t58725_c)
    t58728_c = t5809_g("a3:bool")
    t58729_c = PCons(t58728_c, t58727_c)
    t58730_c = t5809_g("a2:bool")
    t58731_c = PCons(t58730_c, t58729_c)
    t58732_c = t5809_g("a1:bool")
    t58733_c = PCons(t58732_c, t58731_c)
    t58734_c = t5809_g("a0:bool")
    t58735_tp = PCons(t58734_c, t58733_c)
    t58736_lv = (t58735_tp, t58721_tp, t58707_tp)
    l58737_avars = getfield((t58736_lv), 1)
    l58738_bvars = getfield((t58736_lv), 2)
    l58739_cvars = getfield((t58736_lv), 3)
    t58740_c = t55847_g("char")
    t58741_ar = PCons(t58740_c, NIL)
    t58742_tp = t11320_g(t58741_ar)
    t58743_tp = t5809_g("~(ASCII F b1 b2 b3 b4 b5 b6 b7 = ASCII T c1 c2 c3 c4 c5 c6 c7) /\\\n       ~(ASCII a0 F b2 b3 b4 b5 b6 b7 = ASCII a0 T c2 c3 c4 c5 c6 c7) /\\\n       ~(ASCII a0 a1 F b3 b4 b5 b6 b7 = ASCII a0 a1 T c3 c4 c5 c6 c7) /\\\n       ~(ASCII a0 a1 a2 F b4 b5 b6 b7 = ASCII a0 a1 a2 T c4 c5 c6 c7) /\\\n       ~(ASCII a0 a1 a2 a3 F b5 b6 b7 = ASCII a0 a1 a2 a3 T c5 c6 c7) /\\\n       ~(ASCII a0 a1 a2 a3 a4 F b6 b7 = ASCII a0 a1 a2 a3 a4 T c6 c7) /\\\n       ~(ASCII a0 a1 a2 a3 a4 a5 F b7 = ASCII a0 a1 a2 a3 a4 a5 T c7) /\\\n       ~(ASCII a0 a1 a2 a3 a4 a5 a6 F = ASCII a0 a1 a2 a3 a4 a5 a6 T)")
    t58744_ar = (t58743_tp, t58742_tp)
    t58745_ar = t339_g(t7204_g)
    t58746_ar = (((t301_g))(t58745_ar))(t6609_g)
    l58747_ASCII_NEQS_FT = t301_g(t58746_ar, t9927_g, t58744_ar)
    t58748_ar = t842_g(l58739_cvars, l58738_bvars)
    t58749_ar = t842_g(l58738_bvars, l58739_cvars)
    l58750_ilist = ml_append_list(t58749_ar, t58748_ar)
    t58751_ar = ((ml_curried(INST, 2)))(l58750_ilist)
    t58752_ar = (((t301_g))(t7204_g))(t58751_ar)
    t58753_ar = (((t301_g))(t58752_ar))(t6377_g)
    l58754_f = (((t301_g))(t58753_ar))(t7226_g)
    l58755_ASCII_NEQS_TF = (((t339_g))(l58754_f))(l58747_ASCII_NEQS_FT)
    t58756_cell = MLRef(nothing)
    t58756_cell[] = (t58757_a) -> begin
    @nospecialize t58757_a
        return (t58758_a) -> begin
    @nospecialize t58758_a
            t58759_ifr = nothing
            if (ml_eq(t58757_a, 0))
                t58759_ifr = NIL
            else
                t58760_scrut = t58758_a
                t58761_m = nothing
                t58762_md = false
                if !t58762_md
                    l58764_h = nothing
                    l58763_t = nothing
                    if ((t58760_scrut) isa PCons)
                        l58764_h = getfield((t58760_scrut), :head)
                        l58763_t = getfield((t58760_scrut), :tail)
                        t58765_ar = ml_isub(t58757_a, 1)
                        t58766_c = (((t58756_cell[]))(t58765_ar))(l58763_t)
                        t58761_m = PCons(l58764_h, t58766_c)
                        t58762_md = true
                    end
                end
                if !t58762_md
                    t58761_m = t58758_a
                    t58762_md = true
                end
                if !t58762_md
                    throw(Match_failure("lists.ml", 944, 6))
                end
                t58759_ifr = t58761_m
            end
    return t58759_ifr
end
end
    t58767_cell = MLRef(nothing)
    t58767_cell[] = (t58768_a) -> begin
    @nospecialize t58768_a
        return (t58769_a) -> begin
    @nospecialize t58769_a
            return (t58770_a) -> begin
    @nospecialize t58770_a
                return (t58771_a) -> begin
    @nospecialize t58771_a
                    t58772_scrut = (t58770_a, t58771_a)
                    t58773_m = nothing
                    t58774_md = false
                    if !t58774_md
                        l58776_b1 = nothing
                        l58775_a = nothing
                        l58778_b2 = nothing
                        l58777_b = nothing
                        if (((getfield((t58772_scrut), 1)) isa PCons) && ((getfield((t58772_scrut), 2)) isa PCons))
                            l58776_b1 = getfield((getfield((t58772_scrut), 1)), :head)
                            l58775_a = getfield((getfield((t58772_scrut), 1)), :tail)
                            l58778_b2 = getfield((getfield((t58772_scrut), 2)), :head)
                            l58777_b = getfield((getfield((t58772_scrut), 2)), :tail)
                            t58779_ifr = nothing
                            if (ml_neq(l58776_b1, l58778_b2))
                                t58780_tp = ((l58617_bool_of_term))(l58778_b2)
                                t58781_tp = ((t374_g))(t58769_a)
                                t58779_ifr = (t58768_a, t58781_tp, t58780_tp, l58775_a, l58777_b)
                            else
                                t58782_ar = ml_iadd(t58768_a, 1)
                                t58779_ifr = (((((t58767_cell[]))(t58782_ar))(PCons(l58776_b1, t58769_a)))(l58775_a))(l58777_b)
                            end
                            t58773_m = t58779_ifr
                            t58774_md = true
                        end
                    end
                    if !t58774_md
                        t58773_m = t266_g(nothing)
                        t58774_md = true
                    end
                    if !t58774_md
                        throw(Match_failure("lists.ml", 948, 6))
                    end
    return t58773_m
end
end
end
end
    l58806_CHAR_DISTINCTNESS = (t58783_a) -> begin
    @nospecialize t58783_a
        return (t58784_a) -> begin
    @nospecialize t58784_a
            t58785_lv = ((t1829_g))(t58783_a)
            l58786_a = getfield((t58785_lv), 2)
            t58787_lv = ((t1829_g))(t58784_a)
            l58788_b = getfield((t58787_lv), 2)
            t58789_lv = (((((t58767_cell[]))(0))(NIL))(l58786_a))(l58788_b)
            l58790_n = getfield((t58789_lv), 1)
            l58791_p = getfield((t58789_lv), 2)
            l58792_b = getfield((t58789_lv), 3)
            l58793_s1 = getfield((t58789_lv), 4)
            l58794_s2 = getfield((t58789_lv), 5)
            l58795_ss1 = t431_g(l58790_n, t332_g, l58738_bvars)
            l58796_ss2 = t431_g(l58790_n, t332_g, l58739_cvars)
            l58797_pp = (((t58756_cell[]))(l58790_n))(l58737_avars)
            t58798_ifr = nothing
            if (l58792_b)
                t58798_ifr = l58747_ASCII_NEQS_FT
            else
                t58798_ifr = l58755_ASCII_NEQS_TF
            end
            l58799_pth = t58798_ifr
            t58800_ar = t366_g(l58790_n, l58799_pth)
            t58801_ar = t842_g(l58794_s2, l58796_ss2)
            t58802_ar = t842_g(l58793_s1, l58795_ss1)
            t58803_ar = ml_append_list(t58802_ar, t58801_ar)
            t58804_ar = t842_g(l58791_p, l58797_pp)
            t58805_ar = ml_append_list(t58804_ar, t58803_ar)
    return INST(t58805_ar, t58800_ar)
end
end
    t58807_tp = t5809_g("xs:string")
    t58808_tp = t5809_g("x:char")
    t58809_lv = (t58808_tp, t58807_tp)
    l58810_xtm = getfield((t58809_lv), 1)
    l58811_xstm = getfield((t58809_lv), 2)
    t58812_tp = t5809_g("ys:string")
    t58813_tp = t5809_g("y:char")
    t58814_lv = (t58813_tp, t58812_tp)
    l58815_ytm = getfield((t58814_lv), 1)
    l58816_ystm = getfield((t58814_lv), 2)
    l58817_niltm = t5809_g("[]:string")
    t58818_ar = REFL(l58817_niltm)
    l58819_NIL_EQ_THM = ((t6490_g))(t58818_ar)
    t58820_ar = t17435_g(NIL)
    t58821_ar = t11320_g(PCons(t57420_g, NIL))
    t58822_tp = (((t8548_g))(t58821_ar))(t58820_ar)
    t58823_tp = t5809_g("(CONS x xs:string = CONS x ys <=> xs = ys) /\\\n       ((x = y <=> F) ==> (CONS x xs:string = CONS y ys <=> F))")
    t58824_ar = (t58823_tp, t58822_tp)
    t58825_lv = t301_g(t6602_g, t9927_g, t58824_ar)
    l58826_CONS_EQ_THM = getfield((t58825_lv), 1)
    l58827_CONS_NEQ_THM = getfield((t58825_lv), 2)
    t58828_tp = t11320_g(PCons(t57386_g, NIL))
    t58829_tp = t5809_g("(NIL:string = CONS x xs <=> F) /\\\n       (CONS x xs:string = NIL <=> F)")
    t58830_ar = (t58829_tp, t58828_tp)
    t58831_lv = t301_g(t6602_g, t9927_g, t58830_ar)
    l58832_NIL_NEQ_CONS = getfield((t58831_lv), 1)
    l58833_CONS_NEQ_NIL = getfield((t58831_lv), 2)
    t58834_cell = MLRef(nothing)
    t58834_cell[] = (t58835_a) -> begin
    @nospecialize t58835_a
        return (t58836_a) -> begin
    @nospecialize t58836_a
            t58837_ifr = nothing
            if (ml_eq(t58835_a, l58817_niltm))
                t58838_ifr = nothing
                if (ml_eq(t58836_a, l58817_niltm))
                    t58838_ifr = l58819_NIL_EQ_THM
                else
                    t58839_tp = rand(t58836_a)
                    t58840_ar = rator(t58836_a)
                    t58841_tp = rand(t58840_ar)
                    t58842_lv = (t58841_tp, t58839_tp)
                    l58843_c2 = getfield((t58842_lv), 1)
                    l58844_s2 = getfield((t58842_lv), 2)
                    t58838_ifr = INST(PCons((l58843_c2, l58810_xtm), PCons((l58844_s2, l58811_xstm), NIL)), l58832_NIL_NEQ_CONS)
                end
                t58837_ifr = t58838_ifr
            else
                t58845_tp = rand(t58835_a)
                t58846_ar = rator(t58835_a)
                t58847_tp = rand(t58846_ar)
                t58848_lv = (t58847_tp, t58845_tp)
                l58849_c1 = getfield((t58848_lv), 1)
                l58850_s1 = getfield((t58848_lv), 2)
                t58851_ifr = nothing
                if (ml_eq(t58836_a, l58817_niltm))
                    t58851_ifr = INST(PCons((l58849_c1, l58810_xtm), PCons((l58850_s1, l58811_xstm), NIL)), l58833_CONS_NEQ_NIL)
                else
                    t58852_tp = rand(t58836_a)
                    t58853_ar = rator(t58836_a)
                    t58854_tp = rand(t58853_ar)
                    t58855_lv = (t58854_tp, t58852_tp)
                    l58856_c2 = getfield((t58855_lv), 1)
                    l58857_s2 = getfield((t58855_lv), 2)
                    t58858_ifr = nothing
                    if (ml_eq(l58849_c1, l58856_c2))
                        l58859_th1 = INST(PCons((l58849_c1, l58810_xtm), PCons((l58850_s1, l58811_xstm), PCons((l58857_s2, l58816_ystm), NIL))), l58826_CONS_EQ_THM)
                        l58860_th2 = (((t58834_cell[]))(l58850_s1))(l58857_s2)
                        t58858_ifr = TRANS(l58859_th1, l58860_th2)
                    else
                        l58861_ilist = PCons((l58849_c1, l58810_xtm), PCons((l58856_c2, l58815_ytm), PCons((l58850_s1, l58811_xstm), PCons((l58857_s2, l58816_ystm), NIL))))
                        l58862_itm = INST(l58861_ilist, l58827_CONS_NEQ_THM)
                        t58863_ar = (((l58806_CHAR_DISTINCTNESS))(l58849_c1))(l58856_c2)
                        t58858_ifr = (((t6613_g))(l58862_itm))(t58863_ar)
                    end
                    t58851_ifr = t58858_ifr
                end
                t58837_ifr = t58851_ifr
            end
    return t58837_ifr
end
end
    l58864_STRING_DISTINCTNESS = t58834_cell[]
    l58872_CHAR_EQ_CONV = (t58865_a) -> begin
    @nospecialize t58865_a
        t58866_lv = dest_eq(t58865_a)
        l58867_c1 = getfield((t58866_lv), 1)
        l58868_c2 = getfield((t58866_lv), 2)
        t58869_ar = ml_compare(l58867_c1, l58868_c2)
        t58870_ifr = nothing
        if (ml_eq(t58869_ar, 0))
            t58871_ar = REFL(l58867_c1)
            t58870_ifr = ((t6490_g))(t58871_ar)
        else
            t58870_ifr = (((l58806_CHAR_DISTINCTNESS))(l58867_c1))(l58868_c2)
        end
    return t58870_ifr
end
    l58880_STRING_EQ_CONV = (t58873_a) -> begin
    @nospecialize t58873_a
        t58874_lv = dest_eq(t58873_a)
        l58875_ltm = getfield((t58874_lv), 1)
        l58876_rtm = getfield((t58874_lv), 2)
        t58877_ar = ml_compare(l58875_ltm, l58876_rtm)
        t58878_ifr = nothing
        if (ml_eq(t58877_ar, 0))
            t58879_ar = REFL(l58875_ltm)
            t58878_ifr = ((t6490_g))(t58879_ar)
        else
            t58878_ifr = (((l58864_STRING_DISTINCTNESS))(l58875_ltm))(l58876_rtm)
        end
    return t58878_ifr
end
    t58881_lv = (l58639_char_of_term, l58682_mk_char, l58656_dest_string, l58693_mk_string, l58872_CHAR_EQ_CONV, l58880_STRING_EQ_CONV)
    l58882_dest_char = getfield((t58881_lv), 1)
    l58883_mk_char = getfield((t58881_lv), 2)
    l58884_dest_string = getfield((t58881_lv), 3)
    l58885_mk_string = getfield((t58881_lv), 4)
    l58886_CHAR_EQ_CONV = getfield((t58881_lv), 5)
    l58887_STRING_EQ_CONV = getfield((t58881_lv), 6)
    (l58882_dest_char, l58883_mk_char, l58884_dest_string, l58885_mk_string, l58886_CHAR_EQ_CONV, l58887_STRING_EQ_CONV)
end
const t58888_g = getfield(t58612_initres, 1)
const t58889_g = getfield(t58612_initres, 2)
const t58890_g = getfield(t58612_initres, 3)
const t58891_g = getfield(t58612_initres, 4)
const t58892_g = getfield(t58612_initres, 5)
const t58893_g = getfield(t58612_initres, 6)
# source lists.ml:1006:1549279
const t58894_evalres = let
    t58895_ar = t11320_g(PCons(t57320_g, PCons(t57322_g, NIL)))
    t58896_ar = t9360_g(t54847_g)
    t58897_tp = (((t8548_g))(t58896_ar))(t58895_ar)
    t58898_tp = t5809_g("!l:A list. l = [] \\/ l = CONS (HD l) (TL l)")
    t58899_ar = (t58898_tp, t58897_tp)
    t58900_c = t9927_g(t58899_ar)
    t58901_c = PCons(t58900_c, NIL)
    t58902_ar = t11320_g(PCons(t57338_g, PCons(t57386_g, NIL)))
    t58903_ar = t9360_g(t54847_g)
    t58904_tp = (((t8548_g))(t58903_ar))(t58902_ar)
    t58905_tp = t5809_g("!l:A list. NULL l <=> l = []")
    t58906_ar = (t58905_tp, t58904_tp)
    t58907_c = t9927_g(t58906_ar)
    t58908_ar = PCons(t58907_c, t58901_c)
    t58909_d = t40557_g(t58908_ar)
    nothing
end
# source lists.ml:1012:1549546
