# Generated from HOL Light source `define.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source define.ml:13:2337524
const t90994_g = let
    t90995_ar = t5809_g("(CASEWISE [] f x = @y. T) /\\\n  (CASEWISE (CONS h t) f x =\n        if ?y. FST h y = x then SND h f (@y. FST h y = x)\n        else CASEWISE t f x)")
    (((t43648_g))(t54848_g))(t90995_ar)
end
# source define.ml:19:2337734
const t90996_g = let
    t90997_tp = t11320_g(PCons(t90994_g, NIL))
    t90998_tp = t5809_g("(CASEWISE [] f x = @y. T) /\\\n   (CASEWISE (CONS (s,t) clauses) f x =\n        if ?y. s y = x then t f (@y. s y = x) else CASEWISE clauses f x)")
    t90999_ar = (t90998_tp, t90997_tp)
    t9927_g(t90999_ar)
end
# source define.ml:29:2338175
const t91000_g = let
    t91001_ar = ((t40975_g))(NIL)
    t91002_ar = ((t8574_g))(t9550_g)
    t91003_ar = t11320_g(PCons(t57346_g, PCons(t90996_g, PCons(t41529_g, PCons(t41022_g, NIL)))))
    t91004_ar = t9360_g(t54847_g)
    t91005_ar = (((t8548_g))(t91004_ar))(t91003_ar)
    t91006_ar = (((t8548_g))(t91005_ar))(t91002_ar)
    t91007_ar = (((t8548_g))(t91006_ar))(t14101_g)
    t91008_tp = (((t8548_g))(t91007_ar))(t91001_ar)
    t91009_tp = t5809_g("!clauses c x.\n    (?s t a. MEM (s,t) clauses /\\ (s a = x) /\\\n             (CASEWISE clauses c x = t c a)) \\/\n    ~(?s t a. MEM (s,t) clauses /\\ (s a = x)) /\\\n    (CASEWISE clauses c x = @y. T)")
    t91010_ar = (t91009_tp, t91008_tp)
    t9927_g(t91010_ar)
end
# source define.ml:39:2338554
const t91011_g = let
    t91012_ar = ((t40967_g))(PCons(t91000_g, NIL))
    t91013_c = ((t6377_g))(t57627_g)
    t91014_ar = PCons(t91013_c, PCons(t41529_g, NIL))
    t91015_ar = t11320_g(t91014_ar)
    t91016_tp = (((t8548_g))(t91015_ar))(t91012_ar)
    t91017_tp = t5809_g("!clauses c:C.\n     (!s t s' t' x y. MEM (s,t) clauses /\\ MEM (s',t') clauses /\\ (s x = s' y)\n                      ==> (t c x = t' c y))\n     ==> ALL (\\(s:P->A,t). !x. CASEWISE clauses c (s x) :B = t c x) clauses")
    t91018_ar = (t91017_tp, t91016_tp)
    t9927_g(t91018_ar)
end
# source define.ml:51:2339120
const t91019_g = let
    t91020_ar = t5809_g("admissible(<<) p s t <=>\n        !f g a. p f a /\\ p g a /\\ (!z. z << s(a) ==> (f z = g z))\n                ==> (t f a = t g a)")
    ((t41122_g))(t91020_ar)
end
# source define.ml:56:2339285
const t91021_g = let
    t91022_ar = t5809_g("tailadmissible(<<) p s t <=>\n        ?P G H. (!f a y. P f a /\\ y << G f a ==> y << s a) /\\\n                (!f g a. (!z. z << s(a) ==> (f z = g z))\n                         ==> (P f a = P g a) /\\\n                             (G f a = G g a) /\\ (H f a = H g a)) /\\\n                (!f a:P. p f a ==> (t (f:A->B) a =\n                                    if P f a then f(G f a) else H f a))")
    ((t41122_g))(t91022_ar)
end
# source define.ml:65:2339714
const t91023_g = let
    t91024_ar = t5809_g("superadmissible(<<) p s t <=>\n        admissible(<<) (\\f a. T) s p ==> tailadmissible(<<) p s t")
    ((t41122_g))(t91024_ar)
end
# source define.ml:73:2340094
const t91025_g = let
    t91026_ar = t17435_g(NIL)
    t91027_ar = t11320_g(PCons(t40999_g, PCons(t40993_g, NIL)))
    t91028_tp = (((t8548_g))(t91027_ar))(t91026_ar)
    t91029_tp = t5809_g("_MATCH x (_SEQPATTERN r s) =\n   if ?y. r x y then _MATCH x r else _MATCH x s")
    t91030_ar = (t91029_tp, t91028_tp)
    t9927_g(t91030_ar)
end
# source define.ml:82:2340502
const t91031_g = let
    t91032_tp = t11320_g(PCons(t91019_g, NIL))
    t91033_tp = t5809_g("!p s c. admissible(<<) p s (\\f. c)")
    t91034_ar = (t91033_tp, t91032_tp)
    t9927_g(t91034_ar)
end
# source define.ml:86:2340601
const t91035_g = let
    t91036_ar = t17435_g(NIL)
    t91037_ar = t11320_g(PCons(t91019_g, NIL))
    t91038_tp = (((t8548_g))(t91037_ar))(t91036_ar)
    t91039_tp = t5809_g("!(<<) p s t.\n        (!f a. p f a ==> t a << s a)\n        ==> admissible((<<):A->A->bool) p s (\\f:A->B x:P. f(t x))")
    t91040_ar = (t91039_tp, t91038_tp)
    t9927_g(t91040_ar)
end
# source define.ml:92:2340797
const t91041_g = let
    t91042_tp = ((t40967_g))(PCons(t91019_g, NIL))
    t91043_tp = t5809_g("!(<<) p s:P->A g:(A->B)->P->C->D y:(A->B)->P->C.\n        admissible(<<) p s g /\\ admissible(<<) p s y\n        ==> admissible(<<) p s (\\f x. (g f x) (y f x))")
    t91044_ar = (t91043_tp, t91042_tp)
    t9927_g(t91044_ar)
end
# source define.ml:98:2341013
const t91045_g = let
    t91046_tp = ((t40967_g))(PCons(t91019_g, NIL))
    t91047_tp = t5809_g("!(<<) p s:P->A g:P->C->D y:(A->B)->P->C.\n        admissible(<<) p s y\n        ==> admissible(<<) p s (\\f x. (g x) (y f x))")
    t91048_ar = (t91047_tp, t91046_tp)
    t9927_g(t91048_ar)
end
# source define.ml:104:2341195
const t91049_g = let
    t91050_ar = t17435_g(NIL)
    t91051_ar = t11320_g(PCons(t91019_g, PCons(t13527_g, PCons(t41529_g, NIL))))
    t91052_tp = (((t8548_g))(t91051_ar))(t91050_ar)
    t91053_tp = t5809_g("!(<<) p s:P->A t:(A->B)->C->P->bool.\n     admissible(<<) (\\f (u,x). p f x) (\\(u,x). s x) (\\f (u,x). t f u x)\n     ==> admissible(<<) p s (\\f x. \\u. t f u x)")
    t91054_ar = (t91053_tp, t91052_tp)
    t9927_g(t91054_ar)
end
# source define.ml:110:2341463
const t91055_g = let
    t91056_ar = t17435_g(NIL)
    t91057_ar = t11320_g(PCons(t91019_g, NIL))
    t91058_tp = (((t8548_g))(t91057_ar))(t91056_ar)
    t91059_tp = t5809_g("!(<<) p s t.\n        admissible(<<) p s t /\\\n        (!f a. p f a ==> t f a << s a)\n        ==> admissible((<<):A->A->bool) p s (\\f:A->B x:P. f(t f x))")
    t91060_ar = (t91059_tp, t91058_tp)
    t9927_g(t91060_ar)
end
# source define.ml:117:2341695
const t91061_g = let
    t91062_tp = ((t40967_g))(PCons(t91019_g, NIL))
    t91063_tp = t5809_g("!(<<) p P s h k.\n        admissible(<<) p s P /\\\n        admissible(<<) (\\f x. p f x /\\ P f x) s h /\\\n        admissible(<<) (\\f x. p f x /\\ ~P f x) s k\n        ==> admissible(<<) p s (\\f x:P. if P f x then h f x else k f x)")
    t91064_ar = (t91063_tp, t91062_tp)
    t9927_g(t91064_ar)
end
# source define.ml:125:2341979
const t91065_g = let
    t91066_ar = ((t40975_g))(NIL)
    t91067_ar = ((t8574_g))(t14101_g)
    t91068_ar = ((t8574_g))(t9550_g)
    t91069_ar = t11320_g(PCons(t91019_g, PCons(t40999_g, NIL)))
    t91070_ar = (((t8548_g))(t91069_ar))(t91068_ar)
    t91071_ar = (((t8548_g))(t91070_ar))(t91067_ar)
    t91072_tp = (((t8548_g))(t91071_ar))(t91066_ar)
    t91073_tp = t5809_g("!(<<) p s e c.\n        admissible(<<) p s e /\\ admissible(<<) p s (\\f x. c f x (e f x))\n        ==> admissible(<<) p s (\\f x:P. _MATCH (e f x) (c f x))")
    t91074_ar = (t91073_tp, t91072_tp)
    t9927_g(t91074_ar)
end
# source define.ml:132:2342273
const t91075_g = let
    t91076_ar = ((t40967_g))(NIL)
    t91077_ar = t11320_g(PCons(t40993_g, PCons(t91019_g, NIL)))
    t91078_tp = (((t8548_g))(t91077_ar))(t91076_ar)
    t91079_tp = t5809_g("!(<<) p s c1 c2 e.\n        admissible(<<) p s (\\f x:P. ?y. c1 f x (e f x) y) /\\\n        admissible(<<) (\\f x. p f x /\\ ?y. c1 f x (e f x) y) s\n                       (\\f x. c1 f x (e f x)) /\\\n        admissible(<<) (\\f x. p f x /\\ ~(?y. c1 f x (e f x) y)) s\n                       (\\f x. c2 f x (e f x))\n        ==> admissible(<<) p s (\\f x. _SEQPATTERN (c1 f x) (c2 f x) (e f x))")
    t91080_ar = (t91079_tp, t91078_tp)
    t9927_g(t91080_ar)
end
# source define.ml:142:2342751
const t91081_g = let
    t91082_tp = ((t40967_g))(PCons(t40991_g, PCons(t40995_g, PCons(t91019_g, NIL))))
    t91083_tp = t5809_g("!(<<) p s pat e t y.\n      admissible (<<) p s pat /\\\n      admissible (<<) p s e /\\\n      admissible (<<) (\\f x. p f x /\\ pat f x = e f x) s t /\\\n      admissible (<<) (\\f x. p f x /\\ pat f x = e f x) s y\n        ==> admissible(<<) p s\n             (\\f x:P. _UNGUARDED_PATTERN (GEQ (pat f x) (e f x))\n                                         (GEQ (t f x) (y f x)))")
    t91084_ar = (t91083_tp, t91082_tp)
    t9927_g(t91084_ar)
end
# source define.ml:153:2343218
const t91085_g = let
    t91086_ar = ((t40975_g))(NIL)
    t91087_ar = t5809_g("x = x' /\\ y = y' ==> (x = y <=> x' = y')")
    t91088_ar = t17440_g(NIL, t91087_ar)
    t91089_ar = t9360_g(t91088_ar)
    t91090_ar = t8572_g(t91089_ar)
    t91091_ar = ((t8574_g))(t9550_g)
    t91092_ar = t5809_g("(a <=> a') /\\ (a /\\ a' ==> (b <=> b'))\n                            ==> (a /\\ b <=> a' /\\ b')")
    t91093_ar = ((t14044_g))(t91092_ar)
    t91094_ar = t9360_g(t91093_ar)
    t91095_ar = (((t8548_g))(t91094_ar))(t91091_ar)
    t91096_ar = ((t8574_g))(t91095_ar)
    t91097_ar = ((t8574_g))(t9550_g)
    t91098_ar = t11320_g(PCons(t40991_g, NIL))
    t91099_ar = t11320_g(PCons(t91019_g, PCons(t41529_g, PCons(t40997_g, NIL))))
    t91100_ar = ((t8574_g))(t9225_g)
    t91101_ar = (((t8548_g))(t91100_ar))(t91099_ar)
    t91102_ar = (((t8548_g))(t91101_ar))(t91098_ar)
    t91103_ar = (((t8548_g))(t91102_ar))(t91097_ar)
    t91104_ar = (((t8548_g))(t91103_ar))(t91096_ar)
    t91105_ar = (((t8548_g))(t91104_ar))(t91090_ar)
    t91106_tp = (((t8548_g))(t91105_ar))(t91086_ar)
    t91107_tp = t5809_g("!(<<) p s pat q e t y.\n      admissible (<<) p s pat /\\\n      admissible (<<) p s e /\\\n      admissible (<<) (\\f x. p f x /\\ pat f x = e f x /\\ q f x) s t /\\\n      admissible (<<) (\\f x. p f x /\\ pat f x = e f x) s q /\\\n      admissible (<<) (\\f x. p f x /\\ pat f x = e f x /\\ q f x) s y\n        ==> admissible(<<) p s\n             (\\f x:P. _GUARDED_PATTERN (GEQ (pat f x) (e f x))\n                                       (q f x)\n                                       (GEQ (t f x) (y f x)))")
    t91108_ar = (t91107_tp, t91106_tp)
    t9927_g(t91108_ar)
end
# source define.ml:173:2344148
const t91109_g = let
    t91110_ar = ((t40975_g))(NIL)
    t91111_ar = t9360_g(t87779_g)
    t91112_ar = ((t8574_g))(t9550_g)
    t91113_ar = t11320_g(PCons(t91019_g, PCons(t41529_g, NIL)))
    t91114_ar = (((t8548_g))(t91113_ar))(t91112_ar)
    t91115_ar = (((t8548_g))(t91114_ar))(t91111_ar)
    t91116_tp = (((t8548_g))(t91115_ar))(t91110_ar)
    t91117_tp = t5809_g("!(<<) p:(B->C)->P->bool s:P->A h a b.\n        admissible(<<) (\\f (k,x). a(x) <= k /\\ k <= b(x) /\\ p f x)\n                       (\\(k,x). s x) (\\f (k,x). h f x k)\n   ==> admissible(<<) p s (\\f x. nsum(a(x)..b(x)) (h f x))")
    t91118_ar = (t91117_tp, t91116_tp)
    t9927_g(t91118_ar)
end
# source define.ml:181:2344525
const t91119_g = let
    t91120_ar = ((t40975_g))(NIL)
    t91121_ar = t9360_g(t89160_g)
    t91122_ar = ((t8574_g))(t9550_g)
    t91123_ar = t11320_g(PCons(t91019_g, PCons(t41529_g, NIL)))
    t91124_ar = (((t8548_g))(t91123_ar))(t91122_ar)
    t91125_ar = (((t8548_g))(t91124_ar))(t91121_ar)
    t91126_tp = (((t8548_g))(t91125_ar))(t91120_ar)
    t91127_tp = t5809_g("!(<<) p:(B->C)->P->bool s:P->A h a b.\n        admissible(<<) (\\f (k,x). a(x) <= k /\\ k <= b(x) /\\ p f x)\n                       (\\(k,x). s x) (\\f (k,x). h f x k)\n   ==> admissible(<<) p s (\\f x. sum(a(x)..b(x)) (h f x))")
    t91128_ar = (t91127_tp, t91126_tp)
    t9927_g(t91128_ar)
end
# source define.ml:189:2344899
const t91129_g = let
    t91130_ar = ((t17434_g))(NIL)
    t91131_ar = ((t11330_g))(PCons(t41529_g, NIL))
    t91132_ar = t9571_g(t9360_g)
    t91133_ar = ((t8574_g))(t9550_g)
    t91134_c = ((t6377_g))(t57627_g)
    t91135_ar = PCons(t91134_c, NIL)
    t91136_ar = t11320_g(t91135_ar)
    t91137_ar = t9360_g(t57498_g)
    t91138_c = ((t17434_g))(NIL)
    t91139_ar = PCons(t91138_c, PCons(t8567_g, NIL))
    t91140_ar = t5809_g("x = y /\\ MAP f x = MAP g x ==> MAP f x = MAP g y")
    t91141_ar = t17440_g(NIL, t91140_ar)
    t91142_ar = t9360_g(t91141_ar)
    t91143_ar = ((t8574_g))(t9550_g)
    t91144_ar = t11320_g(PCons(t91019_g, PCons(t41529_g, NIL)))
    t91145_ar = (((t8548_g))(t91144_ar))(t91143_ar)
    t91146_ar = (((t8548_g))(t91145_ar))(t91142_ar)
    t91147_ar = (((t8548_g))(t91146_ar))(t9267_g)
    t91148_ar = (((t8549_g))(t91147_ar))(t91139_ar)
    t91149_ar = (((t8548_g))(t91148_ar))(t91137_ar)
    t91150_ar = (((t8548_g))(t91149_ar))(t91136_ar)
    t91151_ar = (((t8548_g))(t91150_ar))(t91133_ar)
    t91152_ar = (((t8548_g))(t91151_ar))(t91132_ar)
    t91153_ar = (((t8548_g))(t91152_ar))(t91131_ar)
    t91154_tp = (((t8548_g))(t91153_ar))(t91130_ar)
    t91155_tp = t5809_g("!(<<) p s h l.\n        admissible(<<) p s l /\\\n        admissible (<<) (\\f (y,x). p f x /\\ MEM y (l f x))\n                        (\\(y,x). s x) (\\f (y,x). h f x y)\n   ==> admissible (<<) p s (\\f:A->B x:P. MAP (h f x) (l f x))")
    t91156_ar = (t91155_tp, t91154_tp)
    t9927_g(t91156_ar)
end
# source define.ml:202:2345530
const t91157_g = let
    t91158_tp = t11320_g(PCons(t91025_g, PCons(t91061_g, NIL)))
    t91159_tp = t5809_g("!(<<) p s c1 c2 e.\n        admissible(<<) p s (\\f x. ?y. c1 f x (e f x) y) /\\\n        admissible(<<) (\\f x. p f x /\\ ?y. c1 f x (e f x) y) s\n                       (\\f x. _MATCH (e f x) (c1 f x)) /\\\n        admissible(<<) (\\f x. p f x /\\ ~(?y. c1 f x (e f x) y)) s\n                       (\\f x. _MATCH (e f x) (c2 f x))\n        ==> admissible(<<) p s\n              (\\f x:P. _MATCH (e f x) (_SEQPATTERN (c1 f x) (c2 f x)))")
    t91160_ar = (t91159_tp, t91158_tp)
    t9927_g(t91160_ar)
end
# source define.ml:224:2346851
const t91161_g = let
    t91162_ar = ((t17434_g))(NIL)
    t91163_ar = ((t11330_g))(NIL)
    t91164_c = t5809_g("\\f:A->B a:P. if p f a then t f a :B else fixed")
    t91165_c = PCons(t91164_c, NIL)
    t91166_c = t5809_g("\\f:A->B. (anything:P->A)")
    t91167_c = PCons(t91166_c, t91165_c)
    t91168_c = t5809_g("\\f:A->B x:P. F")
    t91169_ar = PCons(t91168_c, t91167_c)
    t91170_ar = t8592_g(t9224_g, t91169_ar)
    t91171_ar = ((t8574_g))(t9550_g)
    t91172_ar = t11320_g(PCons(t91019_g, PCons(t91023_g, PCons(t91021_g, NIL))))
    t91173_ar = (((t8548_g))(t91172_ar))(t91171_ar)
    t91174_ar = (((t8548_g))(t91173_ar))(t91170_ar)
    t91175_ar = (((t8548_g))(t91174_ar))(t91163_ar)
    t91176_tp = (((t8548_g))(t91175_ar))(t91162_ar)
    t91177_tp = t5809_g("!(<<) p s t:(A->B)->P->B.\n      admissible(<<) p s t ==> superadmissible(<<) p s t")
    t91178_ar = (t91177_tp, t91176_tp)
    t9927_g(t91178_ar)
end
# source define.ml:235:2347251
const t91179_g = let
    t91180_ar = t11320_g(PCons(t91031_g, NIL))
    t91181_ar = t9360_g(t91161_g)
    t91182_ar = ((t8574_g))(t9225_g)
    t91183_ar = (((t8548_g))(t91182_ar))(t91181_ar)
    t91184_tp = (((t8548_g))(t91183_ar))(t91180_ar)
    t91185_tp = t5809_g("!p s c. superadmissible(<<) p s (\\f. c)")
    t91186_ar = (t91185_tp, t91184_tp)
    t9927_g(t91186_ar)
end
# source define.ml:241:2347439
const t91187_g = let
    t91188_ar = ((t17434_g))(NIL)
    t91189_ar = ((t11330_g))(NIL)
    t91190_c = t5809_g("\\f:A->B. anything:P->B")
    t91191_c = PCons(t91190_c, NIL)
    t91192_c = t5809_g("\\f:A->B a:P. if p f a then t f a :A else s a")
    t91193_c = PCons(t91192_c, t91191_c)
    t91194_c = t5809_g("\\f:A->B x:P. T")
    t91195_ar = PCons(t91194_c, t91193_c)
    t91196_ar = t8592_g(t9224_g, t91195_ar)
    t91197_ar = ((t8574_g))(t9550_g)
    t91198_ar = t11320_g(PCons(t91019_g, PCons(t91023_g, PCons(t91021_g, NIL))))
    t91199_ar = (((t8548_g))(t91198_ar))(t91197_ar)
    t91200_ar = (((t8548_g))(t91199_ar))(t91196_ar)
    t91201_ar = (((t8548_g))(t91200_ar))(t91189_ar)
    t91202_tp = (((t8548_g))(t91201_ar))(t91188_ar)
    t91203_tp = t5809_g("!(<<) p s t:(A->B)->P->A.\n      admissible(<<) p s t /\\\n      (!f a. p f a ==> !y. y << t f a ==> y << s a)\n      ==> superadmissible(<<) p s (\\f x. f(t f x))")
    t91204_ar = (t91203_tp, t91202_tp)
    t9927_g(t91204_ar)
end
# source define.ml:253:2347899
const t91205_g = let
    t91206_ar = ((t40975_g))(NIL)
    t91207_ar = ((t11330_g))(NIL)
    t91210_ar = t9477_g((t91208_a) -> begin
    @nospecialize t91208_a
        t91209_ar = ((t9046_g))(t91208_a)
    return (((t8548_g))(t9020_g))(t91209_ar)
end)
    t91211_ar = t9360_g(t11743_g)
    t91212_ar = (((t8548_g))(t91211_ar))(t9225_g)
    t91213_ar = ((t8574_g))(t91212_ar)
    t91214_ar = t11320_g(PCons(t11520_g, PCons(t11672_g, NIL)))
    t91215_ar = ((t476_g))(t6508_g)
    t91216_ar = (((t301_g))(t9046_g))(t91215_ar)
    t91217_c = ((t8728_g))(t91216_ar)
    t91218_c = PCons(t91217_c, PCons(t8567_g, NIL))
    t91219_c = ((t17434_g))(NIL)
    t91220_ar = PCons(t91219_c, t91218_c)
    t91221_ar = t9360_g(t11735_g)
    t91222_ar = (((t8548_g))(t91221_ar))(t9267_g)
    t91223_ar = ((t8574_g))(t91222_ar)
    t91224_ar = t11320_g(NIL)
    t91234_ar = t9477_g((t91225_a) -> begin
    @nospecialize t91225_a
        t91226_ar = ((t9046_g))(t91225_a)
        t91227_c = t5809_g("\\f:A->B a:P. if p f a then if P f a then H2 f a else H1 f a else w:B")
        t91228_c = PCons(t91227_c, NIL)
        t91229_c = t5809_g("\\f:A->B a:P. if p f a then if P f a then G2 f a else G1 f a else z:A")
        t91230_c = PCons(t91229_c, t91228_c)
        t91231_c = t5809_g("\\f:A->B a:P. if p f a then if P f a then P2 f a else P1 f a else F")
        t91232_ar = PCons(t91231_c, t91230_c)
        t91233_ar = t8592_g(t9224_g, t91232_ar)
    return (((t8548_g))(t91233_ar))(t91226_ar)
end)
    t91235_ar = t5809_g("(a1 /\\ b1 /\\ c1 ==> a2 /\\ b2 /\\ c2 ==> x) <=>\n                    (a1 /\\ a2) /\\ (b1 /\\ b2) /\\ (c1 /\\ c2) ==> x")
    t91236_c = ((t14044_g))(t91235_ar)
    t91237_ar = PCons(t91236_c, NIL)
    t91238_ar = t11320_g(t91237_ar)
    t91239_c = t5809_g("H2:(A->B)->P->B")
    t91240_c = PCons(t91239_c, NIL)
    t91241_c = t5809_g("G2:(A->B)->P->A")
    t91242_c = PCons(t91241_c, t91240_c)
    t91243_c = t5809_g("P2:(A->B)->P->bool")
    t91244_c = PCons(t91243_c, t91242_c)
    t91245_c = t5809_g("H1:(A->B)->P->B")
    t91246_c = PCons(t91245_c, t91244_c)
    t91247_c = t5809_g("G1:(A->B)->P->A")
    t91248_c = PCons(t91247_c, t91246_c)
    t91249_c = t5809_g("P1:(A->B)->P->bool")
    t91250_ar = PCons(t91249_c, t91248_c)
    t91251_ar = t8592_g(t9222_g, t91250_ar)
    t91252_ar = t11320_g(PCons(t11723_g, PCons(t11717_g, NIL)))
    t91253_ar = t11320_g(PCons(t91021_g, NIL))
    t91259_ar = t9477_g((t91254_a) -> begin
    @nospecialize t91254_a
        t91255_c = ((t9046_g))(t91254_a)
        t91256_c = PCons(t91255_c, NIL)
        t91257_c = ((t40975_g))(NIL)
        t91258_ar = PCons(t91257_c, t91256_c)
    return (((t8549_g))(t9693_g))(t91258_ar)
end)
    t91260_c = ((t40975_g))(NIL)
    t91261_ar = PCons(t91260_c, PCons(t8567_g, NIL))
    t91264_ar = t9477_g((t91262_a) -> begin
    @nospecialize t91262_a
        t91263_ar = (((t9463_g))(t9046_g))(t91262_a)
    return (((t8548_g))(t9020_g))(t91263_ar)
end)
    t91265_ar = (((t9434_g))(t8694_g))(t9046_g)
    t91266_ar = t9477_g(t91265_ar)
    t91267_ar = ((t8574_g))(t9225_g)
    t91268_ar = t11320_g(PCons(t91023_g, PCons(t91019_g, NIL)))
    t91269_ar = (((t8548_g))(t91268_ar))(t91267_ar)
    t91270_ar = (((t8548_g))(t91269_ar))(t91266_ar)
    t91271_ar = (((t8548_g))(t91270_ar))(t91264_ar)
    t91272_ar = (((t8548_g))(t91271_ar))(t9693_g)
    t91273_ar = (((t8549_g))(t91272_ar))(t91261_ar)
    t91274_ar = (((t8548_g))(t91273_ar))(t91259_ar)
    t91275_ar = (((t8548_g))(t91274_ar))(t91253_ar)
    t91276_ar = (((t8548_g))(t91275_ar))(t91252_ar)
    t91277_ar = (((t8548_g))(t91276_ar))(t91251_ar)
    t91278_ar = (((t8548_g))(t91277_ar))(t91238_ar)
    t91279_ar = (((t8548_g))(t91278_ar))(t91234_ar)
    t91280_ar = (((t8548_g))(t91279_ar))(t91224_ar)
    t91281_ar = (((t8548_g))(t91280_ar))(t91223_ar)
    t91282_ar = (((t8549_g))(t91281_ar))(t91220_ar)
    t91283_ar = (((t8548_g))(t91282_ar))(t91214_ar)
    t91284_ar = (((t8548_g))(t91283_ar))(t91213_ar)
    t91285_ar = (((t8548_g))(t91284_ar))(t91210_ar)
    t91286_ar = (((t8548_g))(t91285_ar))(t91207_ar)
    t91287_tp = (((t8548_g))(t91286_ar))(t91206_ar)
    t91288_tp = t5809_g("!(<<) p P s h k:(A->B)->P->B.\n        admissible(<<) p s P /\\\n        superadmissible(<<) (\\f x. p f x /\\ P f x) s h /\\\n        superadmissible(<<) (\\f x. p f x /\\ ~P f x) s k\n        ==> superadmissible(<<) p s (\\f x. if P f x then h f x else k f x)")
    t91289_ar = (t91288_tp, t91287_tp)
    t9927_g(t91289_ar)
end
# source define.ml:286:2349531
const t91290_g = let
    t91291_tp = t11320_g(PCons(t91025_g, PCons(t91205_g, NIL)))
    t91292_tp = t5809_g("!(<<) p s c1 c2 e.\n        admissible(<<) p s (\\f x. ?y. c1 f x (e f x) y) /\\\n        superadmissible(<<) (\\f x. p f x /\\ ?y. c1 f x (e f x) y) s\n                            (\\f x. _MATCH (e f x) (c1 f x)) /\\\n        superadmissible(<<) (\\f x. p f x /\\ ~(?y. c1 f x (e f x) y)) s\n                            (\\f x. _MATCH (e f x) (c2 f x))\n        ==> superadmissible(<<) p s\n              (\\f x:P. _MATCH (e f x) (_SEQPATTERN (c1 f x) (c2 f x)))")
    t91293_ar = (t91292_tp, t91291_tp)
    t9927_g(t91293_ar)
end
# source define.ml:297:2350086
const t91294_g = let
    t91295_ar = ((t17434_g))(NIL)
    t91296_ar = t11388_g(NIL)
    t91297_ar = t11270_g(PCons(t91019_g, NIL))
    t91298_ar = ((t8749_g))(t91297_ar)
    t91299_c = t5809_g("\\(f:A->B) x:P. (@z:B. F)")
    t91300_c = PCons(t91299_c, NIL)
    t91301_c = t5809_g("\\f:A->B x:P. arg x (@t. (pat:Q->D) t = e x):A")
    t91302_c = PCons(t91301_c, t91300_c)
    t91303_c = t5809_g("\\(f:A->B) x:P. p f x /\\ ?t:Q. pat t:D = e x")
    t91304_ar = PCons(t91303_c, t91302_c)
    t91305_ar = t8592_g(t9224_g, t91304_ar)
    t91306_c = ((t17434_g))(NIL)
    t91307_ar = PCons(t91306_c, PCons(t8567_g, NIL))
    t91309_ar = t5809_g("!f:A->B x:P.\n     p f x ==> ((?!v. ?t:Q. pat t:D = e x /\\ f(arg x t) = v) <=>\n                ?t. pat t = e x)")
    t91310_ar = (((t9575_g))(t91309_ar))((t91308_a) -> begin
    @nospecialize t91308_a
    return t11388_g(PCons(t91308_a, NIL))
end)
    t91311_ar = t11320_g(PCons(t91021_g, NIL))
    t91312_ar = t11320_g(PCons(t40995_g, PCons(t40991_g, PCons(t40999_g, NIL))))
    t91313_ar = t11320_g(PCons(t91023_g, NIL))
    t91314_ar = ((t8574_g))(t9225_g)
    t91315_ar = (((t8548_g))(t91314_ar))(t9550_g)
    t91316_ar = (((t8548_g))(t91315_ar))(t91313_ar)
    t91317_ar = (((t8548_g))(t91316_ar))(t9020_g)
    t91318_ar = (((t8548_g))(t91317_ar))(t91312_ar)
    t91319_ar = (((t8548_g))(t91318_ar))(t91311_ar)
    t91320_ar = (((t8548_g))(t91319_ar))(t91310_ar)
    t91321_ar = (((t8549_g))(t91320_ar))(t91307_ar)
    t91322_ar = (((t8548_g))(t91321_ar))(t91305_ar)
    t91323_ar = (((t8548_g))(t91322_ar))(t91298_ar)
    t91324_ar = (((t8548_g))(t91323_ar))(t91296_ar)
    t91325_tp = (((t8548_g))(t91324_ar))(t91295_ar)
    t91326_tp = t5809_g("!(<<) p s e:P->D pat:Q->D arg.\n      (!f a t u. p f a /\\ pat t = e a /\\ pat u = e a ==> arg a t = arg a u) /\\\n      (!f a t. p f a /\\ pat t = e a ==> !y. y << arg a t ==> y << s a)\n      ==> superadmissible(<<) p s\n           (\\f:A->B x. _MATCH (e x)\n                    (\\u v. ?t. _UNGUARDED_PATTERN (GEQ (pat t) u)\n                                                  (GEQ (f(arg x t)) v)))")
    t91327_ar = (t91326_tp, t91325_tp)
    t9927_g(t91327_ar)
end
# source define.ml:321:2351159
const t91328_g = let
    t91329_ar = ((t17434_g))(NIL)
    t91330_ar = t11388_g(NIL)
    t91331_ar = t11270_g(PCons(t91019_g, NIL))
    t91332_ar = ((t8749_g))(t91331_ar)
    t91333_c = t5809_g("\\(f:A->B) x:P. (@z:B. F)")
    t91334_c = PCons(t91333_c, NIL)
    t91335_c = t5809_g("\\f:A->B x:P. arg x (@t. (pat:Q->D) t = e x /\\ q x t):A")
    t91336_c = PCons(t91335_c, t91334_c)
    t91337_c = t5809_g("\\(f:A->B) x:P. p f x /\\ ?t:Q. pat t:D = e x /\\ q x t")
    t91338_ar = PCons(t91337_c, t91336_c)
    t91339_ar = t8592_g(t9224_g, t91338_ar)
    t91340_c = ((t40975_g))(NIL)
    t91341_ar = PCons(t91340_c, PCons(t8567_g, NIL))
    t91343_ar = t5809_g("!f:A->B x:P.\n     p f x ==> ((?!v. ?t:Q. pat t:D = e x /\\ q x t /\\ f(arg x t) = v) <=>\n                ?t. pat t = e x /\\ q x t)")
    t91344_ar = (((t9575_g))(t91343_ar))((t91342_a) -> begin
    @nospecialize t91342_a
    return t11388_g(PCons(t91342_a, NIL))
end)
    t91345_ar = t11320_g(PCons(t91021_g, NIL))
    t91346_ar = t11320_g(PCons(t40997_g, PCons(t40991_g, PCons(t40999_g, NIL))))
    t91347_ar = t11320_g(PCons(t91023_g, NIL))
    t91348_ar = ((t8574_g))(t9225_g)
    t91349_ar = (((t8548_g))(t91348_ar))(t9550_g)
    t91350_ar = (((t8548_g))(t91349_ar))(t91347_ar)
    t91351_ar = (((t8548_g))(t91350_ar))(t9020_g)
    t91352_ar = (((t8548_g))(t91351_ar))(t91346_ar)
    t91353_ar = (((t8548_g))(t91352_ar))(t91345_ar)
    t91354_ar = (((t8548_g))(t91353_ar))(t91344_ar)
    t91355_ar = (((t8549_g))(t91354_ar))(t91341_ar)
    t91356_ar = (((t8548_g))(t91355_ar))(t91339_ar)
    t91357_ar = (((t8548_g))(t91356_ar))(t91332_ar)
    t91358_ar = (((t8548_g))(t91357_ar))(t91330_ar)
    t91359_tp = (((t8548_g))(t91358_ar))(t91329_ar)
    t91360_tp = t5809_g("!(<<) p s e:P->D pat:Q->D q arg.\n      (!f a t u. p f a /\\ pat t = e a /\\ q a t /\\ pat u = e a /\\ q a u\n                 ==> arg a t = arg a u) /\\\n      (!f a t. p f a /\\ q a t /\\ pat t = e a ==> !y. y << arg a t ==> y << s a)\n      ==> superadmissible(<<) p s\n           (\\f:A->B x. _MATCH (e x)\n                    (\\u v. ?t. _GUARDED_PATTERN (GEQ (pat t) u)\n                                                (q x t)\n                                                (GEQ (f(arg x t)) v)))")
    t91361_ar = (t91360_tp, t91359_tp)
    t9927_g(t91361_ar)
end
# source define.ml:351:2352601
const t91362_g = let
    t91363_ar = ((t40975_g))(NIL)
    t91364_ar = t9360_g(t47948_g)
    t91365_ar = ((t11330_g))(NIL)
    t91366_ar = ((t8574_g))(t9550_g)
    t91367_ar = (((t8548_g))(t91366_ar))(t91365_ar)
    t91368_ar = (((t8548_g))(t91367_ar))(t91364_ar)
    t91369_tp = (((t8548_g))(t91368_ar))(t91363_ar)
    t91370_tp = t5809_g("!P G H H'.\n         WF (<<) /\\\n         (!f g x. (!z. z << x ==> (f z = g z))\n                  ==> (P f x <=> P g x) /\\\n                      (G f x = G g x) /\\ (H' f x = H' g x)) /\\\n         (!f x y. P f x /\\ y << G f x ==> y << x) /\\\n         (!f x. H f x = if P f x then f(G f x) else H' f x)\n         ==> ?f. !x. f x = H f x")
    t91371_ar = (t91370_tp, t91369_tp)
    t9927_g(t91371_ar)
end
# source define.ml:363:2353074
const t91372_g = let
    t91373_ar = ((t40975_g))(NIL)
    t91374_ar = t5809_g("\\f:A->B x:A. if ?y:P. s y = x\n                           then H2 f (@y. s y = x) else H1 f x:B")
    t91375_ar = ((t9224_g))(t91374_ar)
    t91376_ar = t5809_g("\\f:A->B x:A.\n     if ?y:P. s y = x then G2 f (@y. s y = x) else G1 f x:A")
    t91377_ar = ((t9224_g))(t91376_ar)
    t91378_ar = t5809_g("\\f:A->B x:A. if ?y:P. s y = x then P2 f (@y. s y = x) else P1 f x:bool")
    t91379_ar = ((t9224_g))(t91378_ar)
    t91380_ar = ((t11330_g))(NIL)
    t91381_ar = ((t8574_g))(t9550_g)
    t91382_c = t5809_g("H2:(A->B)->P->B")
    t91383_c = PCons(t91382_c, NIL)
    t91384_c = t5809_g("G2:(A->B)->P->A")
    t91385_c = PCons(t91384_c, t91383_c)
    t91386_c = t5809_g("P2:(A->B)->P->bool")
    t91387_c = PCons(t91386_c, t91385_c)
    t91388_c = t5809_g("H1:(A->B)->A->B")
    t91389_c = PCons(t91388_c, t91387_c)
    t91390_c = t5809_g("G1:(A->B)->A->A")
    t91391_c = PCons(t91390_c, t91389_c)
    t91392_c = t5809_g("P1:(A->B)->A->bool")
    t91393_ar = PCons(t91392_c, t91391_c)
    t91394_ar = t8592_g(t9222_g, t91393_ar)
    t91395_ar = t11320_g(PCons(t11717_g, NIL))
    t91396_ar = t11320_g(PCons(t11723_g, NIL))
    t91397_ar = ((t284_g))(t8567_g)
    t91398_ar = ((t8728_g))(t91397_ar)
    t91399_ar = ((t11330_g))(NIL)
    t91404_ar = t9477_g((t91400_a) -> begin
    @nospecialize t91400_a
        t91401_ar = ((t9046_g))(t91400_a)
        t91402_ar = (((t9434_g))(t9046_g))(t8694_g)
        t91403_ar = t9477_g(t91402_ar)
    return (((t8548_g))(t91403_ar))(t91401_ar)
end)
    t91405_c = t5809_g("clauses:((P->A)#((A->B)->P->B))list")
    t91406_c = PCons(t91405_c, NIL)
    t91407_c = t5809_g("t:(A->B)->P->B")
    t91408_c = PCons(t91407_c, t91406_c)
    t91409_c = t5809_g("s:P->A")
    t91410_ar = PCons(t91409_c, t91408_c)
    t91411_ar = t8592_g(t9222_g, t91410_ar)
    t91412_ar = t11320_g(NIL)
    t91413_c = t5809_g("\\f:A->B x:A. @y:B. T")
    t91414_c = PCons(t91413_c, NIL)
    t91415_c = t5809_g("\\f:A->B. anything:A->A")
    t91416_c = PCons(t91415_c, t91414_c)
    t91417_c = t5809_g("\\f:A->B x:A. F")
    t91418_ar = PCons(t91417_c, t91416_c)
    t91419_ar = t8592_g(t9224_g, t91418_ar)
    t91420_c = (((t8548_g))(t91419_ar))(t91412_ar)
    t91421_ar = PCons(t91420_c, PCons(t8567_g, NIL))
    t91422_ar = t11320_g(PCons(t57340_g, PCons(t90996_g, PCons(t41529_g, NIL))))
    t91423_ar = t9360_g(t54847_g)
    t91424_ar = ((t284_g))(t8567_g)
    t91425_ar = ((t8710_g))(t91424_ar)
    t91426_ar = ((t11330_g))(NIL)
    t91427_tp = t5809_g("clauses:((P->A)#((A->B)->P->B))list")
    t91428_tp = t5809_g("clauses:((P->A)#((A->B)->P->B))list")
    t91429_ar = (t91428_tp, t91427_tp)
    t91430_ar = ((t9106_g))(t91429_ar)
    t91431_ar = ((t1831_g))("ALL")
    t91432_ar = (((t301_g))(t91431_ar))(concl)
    t91433_ar = ((t425_g))(t91432_ar)
    t91434_ar = (((t301_g))(t9046_g))(t91433_ar)
    t91435_ar = t9571_g(t91434_ar)
    t91436_ar = t9360_g(t91362_g)
    t91437_ar = ((t8574_g))(t9550_g)
    t91438_ar = (((t8548_g))(t91437_ar))(t91436_ar)
    t91439_ar = (((t8548_g))(t91438_ar))(t91435_ar)
    t91440_ar = (((t8548_g))(t91439_ar))(t91430_ar)
    t91441_ar = (((t8548_g))(t91440_ar))(t91426_ar)
    t91442_ar = (((t8548_g))(t91441_ar))(t91425_ar)
    t91443_ar = (((t8548_g))(t91442_ar))(t91423_ar)
    t91444_ar = (((t8548_g))(t91443_ar))(t91422_ar)
    t91445_ar = (((t8548_g))(t91444_ar))(t9267_g)
    t91446_ar = (((t8549_g))(t91445_ar))(t91421_ar)
    t91447_ar = (((t8548_g))(t91446_ar))(t91411_ar)
    t91448_ar = (((t8548_g))(t91447_ar))(t91404_ar)
    t91449_ar = (((t8548_g))(t91448_ar))(t91399_ar)
    t91450_ar = (((t8548_g))(t91449_ar))(t91398_ar)
    t91451_ar = (((t8548_g))(t91450_ar))(t91396_ar)
    t91452_ar = (((t8548_g))(t91451_ar))(t91395_ar)
    t91453_ar = (((t8548_g))(t91452_ar))(t91394_ar)
    t91454_ar = (((t8548_g))(t91453_ar))(t91381_ar)
    t91455_ar = (((t8548_g))(t91454_ar))(t91380_ar)
    t91456_ar = (((t8548_g))(t91455_ar))(t91379_ar)
    t91457_ar = (((t8548_g))(t91456_ar))(t91377_ar)
    t91458_ar = (((t8548_g))(t91457_ar))(t91375_ar)
    t91459_tp = (((t8548_g))(t91458_ar))(t91373_ar)
    t91460_tp = t5809_g("!(<<) clauses.\n        WF((<<):A->A->bool) /\\\n        ALL (\\(s,t). ?P G H.\n                     (!f a y. P f a /\\ y << G f a ==> y << s a) /\\\n                     (!f g a. (!z. z << s(a) ==> (f z = g z))\n                              ==> (P f a = P g a) /\\\n                                  (G f a = G g a) /\\ (H f a = H g a)) /\\\n                     (!f a:P. t f a = if P f a then f(G f a) else H f a))\n            clauses\n        ==> ?f:A->B. !x. f x = CASEWISE clauses f x")
    t91461_ar = (t91460_tp, t91459_tp)
    t9927_g(t91461_ar)
end
# source define.ml:403:2354971
const t91462_g = let
    t91463_tp = t11320_g(PCons(t91372_g, PCons(t91021_g, NIL)))
    t91464_tp = t5809_g("!(<<) clauses.\n        WF((<<):A->A->bool) /\\\n        ALL (\\(s,t). tailadmissible(<<) (\\f a. T) s t) clauses\n        ==> ?f:A->B. !x. f x = CASEWISE clauses f x")
    t91465_ar = (t91464_tp, t91463_tp)
    t9927_g(t91465_ar)
end
# source define.ml:410:2355211
const t91466_g = let
    t91467_ar = ((t40975_g))(PCons(t91011_g, NIL))
    t91468_ar = ((t11330_g))(NIL)
    t91469_ar = ((t8574_g))(t9550_g)
    t91470_ar = t9360_g(t11751_g)
    t91471_ar = t8160_g(t91462_g)
    t91472_ar = (((t301_g))(t9046_g))(t91471_ar)
    t91473_ar = ((t9489_g))(t91472_ar)
    t91474_ar = t9477_g(t91473_ar)
    t91475_ar = (((t9434_g))(t9046_g))(t8694_g)
    t91476_ar = t9477_g(t91475_ar)
    t91477_ar = t11320_g(PCons(t11520_g, PCons(t11499_g, NIL)))
    t91478_ar = ((t8574_g))(t9225_g)
    t91479_ar = (((t8548_g))(t91478_ar))(t91477_ar)
    t91480_ar = (((t8548_g))(t91479_ar))(t91476_ar)
    t91481_ar = (((t8548_g))(t91480_ar))(t91474_ar)
    t91482_ar = (((t8548_g))(t91481_ar))(t91470_ar)
    t91483_ar = (((t8548_g))(t91482_ar))(t91469_ar)
    t91484_ar = (((t8548_g))(t91483_ar))(t91468_ar)
    t91485_tp = (((t8548_g))(t91484_ar))(t91467_ar)
    t91486_tp = t5809_g("!clauses.\n   (?(<<). WF(<<) /\\\n           ALL (\\(s:P->A,t). tailadmissible(<<) (\\f a. T) s t) clauses) /\\\n   (!s t s' t' f x y. MEM (s,t) clauses /\\ MEM (s',t') clauses\n                      ==> (s x = s' y) ==> (t f x = t' f y))\n   ==> ?f:A->B. ALL (\\(s,t). !x. f (s x) = t f x) clauses")
    t91487_ar = (t91486_tp, t91485_tp)
    t9927_g(t91487_ar)
end
# source define.ml:423:2355824
const t91488_g = let
    t91489_ar = ((t40975_g))(NIL)
    t91490_c = ((t6377_g))(t57627_g)
    t91491_c = PCons(t91490_c, NIL)
    t91492_c = PCons(t57346_g, t91491_c)
    t91493_ar = PCons(t57382_g, t91492_c)
    t91494_ar = t11320_g(t91493_ar)
    t91495_ar = ((t8574_g))(t9225_g)
    t91496_c = ((t6377_g))(t57627_g)
    t91497_c = PCons(t91496_c, NIL)
    t91498_c = PCons(t11720_g, t91497_c)
    t91499_ar = PCons(t11517_g, t91498_c)
    t91500_ar = t11320_g(t91499_ar)
    t91501_ar = (((t8548_g))(t91500_ar))(t91495_ar)
    t91502_ar = (((t8548_g))(t91501_ar))(t9020_g)
    t91503_ar = (((t8548_g))(t91502_ar))(t57309_g)
    t91504_ar = (((t8548_g))(t91503_ar))(t91494_ar)
    t91505_tp = (((t8548_g))(t91504_ar))(t91489_ar)
    t91506_tp = t5809_g("!P. (!x y. P x y ==> P y x)\n         ==> !l. (!x y. MEM x l /\\ MEM y l ==> P x y) <=>\n                 ALL (\\x. P x x) l /\\ PAIRWISE P l")
    t91507_ar = (t91506_tp, t91505_tp)
    l91508_lemma = t9927_g(t91507_ar)
    t91509_tp = t11320_g(PCons(t13527_g, PCons(t41529_g, NIL)))
    t91510_tp = t5809_g("(\\x. P x) = (\\(a,b). P (a,b))")
    t91511_ar = (t91510_tp, t91509_tp)
    l91512_paired_lambda = t9927_g(t91511_ar)
    t91513_ar = t5809_g("\\(s,t) (s',t'). !c x:A y:A. (s x = s' y) ==> (t c x = t' c y)")
    t91514_ar = t6857_g(t91513_ar, l91508_lemma)
    l91515_pth = (((t11270_g))(PCons(t41529_g, PCons(l91512_paired_lambda, NIL))))(t91514_ar)
    t91516_tp = t17435_g(NIL)
    t91517_ar = concl(l91515_pth)
    t91518_tp = ((t5817_g))(t91517_ar)
    t91519_ar = (t91518_tp, t91516_tp)
    l91520_cth = t9927_g(t91519_ar)
    t91521_ar = t11320_g(PCons(t91466_g, NIL))
    t91522_ar = (((t8160_g))(l91515_pth))(l91520_cth)
    t91523_c = ((t6377_g))(t91522_ar)
    t91524_ar = PCons(t91523_c, PCons(t11717_g, NIL))
    t91525_ar = t11320_g(t91524_ar)
    t91526_tp = (((t8548_g))(t91525_ar))(t91521_ar)
    t91527_tp = t5809_g("!clauses.\n        (?(<<). WF (<<) /\\\n                ALL (\\(s,t). tailadmissible(<<) (\\f a. T) s t) clauses) /\\\n        ALL (\\(s,t). !f x y. (s x = s y) ==> (t f x = t f y)) clauses /\\\n        PAIRWISE (\\(s,t) (s',t'). !f x y. (s x = s' y) ==> (t f x = t' f y))\n                 clauses\n        ==> (?f. ALL (\\(s,t). !x. f (s x) = t f x) clauses)")
    t91528_ar = (t91527_tp, t91526_tp)
    t9927_g(t91528_ar)
end
# source define.ml:447:2356982
const t91529_g = let
    t91530_tp = t11320_g(PCons(t91023_g, PCons(t91019_g, NIL)))
    t91531_tp = t5809_g("superadmissible(<<) (\\f x. T) s t <=> tailadmissible(<<) (\\f x. T) s t")
    t91532_ar = (t91531_tp, t91530_tp)
    t9927_g(t91532_ar)
end
# source define.ml:451:2357135
const t91533_g = let
    t91534_c = ((t6377_g))(t91529_g)
    t91535_ar = PCons(t91534_c, NIL)
    (((t11270_g))(t91535_ar))(t91488_g)
end
# source define.ml:458:2357484
const t91536_initres = let
    t91537_ar = ((t6261_g))(t6323_g)
    t91538_ar = ((t5990_g))(t91537_ar)
    t91539_ar = ((t6333_g))(t91538_ar)
    t91540_ar = (((t301_g))(t6921_g))(t91539_ar)
    l91541_LSYM = (((t301_g))(t91540_ar))(t6839_g)
    t91542_ar = t11320_g(PCons(t44809_g, PCons(t44786_g, PCons(t48349_g, PCons(t44754_g, NIL)))))
    t91543_ar = t5809_g("EVEN")
    t91544_ar = t5853_g(t91543_ar)
    t91545_ar = (((t301_g))(t9046_g))(t91544_ar)
    t91546_ar = t9477_g(t91545_ar)
    t91547_ar = ((t8574_g))(t9267_g)
    t91548_ar = t11320_g(NIL)
    t91549_ar = (((t8548_g))(t91548_ar))(t91547_ar)
    t91550_ar = (((t8548_g))(t91549_ar))(t91546_ar)
    t91551_tp = (((t8548_g))(t91550_ar))(t91542_ar)
    t91552_tp = t5809_g("((2 * m + 2 = 2 * n + 1) <=> F) /\\\n       ((2 * m + 1 = 2 * n + 2) <=> F) /\\\n       ((2 * m = 2 * n + 1) <=> F) /\\\n       ((2 * m + 1 = 2 * n) <=> F) /\\\n       ((2 * m = SUC(2 * n)) <=> F) /\\\n       ((SUC(2 * m) = 2 * n) <=> F)")
    t91553_ar = (t91552_tp, t91551_tp)
    l91554_evensimps = t9927_g(t91553_ar)
    t91555_ar = t5809_g("(1 = m + n) <=> (m = 1) /\\ (n = 0) \\/ (m = 0) /\\ (n = 1)")
    t91556_c = ((t74695_g))(t91555_ar)
    t91557_c = PCons(t91556_c, PCons(l91554_evensimps, PCons(t48297_g, NIL)))
    t91558_ar = t5809_g("(m + n = 1) <=> (m = 1) /\\ (n = 0) \\/ (m = 0) /\\ (n = 1)")
    t91559_c = ((t74695_g))(t91558_ar)
    t91560_c = PCons(t91559_c, t91557_c)
    t91561_c = ((l91541_LSYM))(t43898_g)
    t91562_c = PCons(t91561_c, t91560_c)
    t91563_c = PCons(t43898_g, t91562_c)
    t91564_c = ((l91541_LSYM))(t43863_g)
    t91565_c = PCons(t91564_c, t91563_c)
    t91566_c = PCons(t43863_g, t91565_c)
    t91567_c = ((l91541_LSYM))(t43753_g)
    t91568_c = PCons(t91567_c, t91566_c)
    t91569_c = PCons(t43753_g, t91568_c)
    t91570_ar = ((t6839_g))(t11452_g)
    t91571_c = ((t6490_g))(t91570_ar)
    t91572_c = PCons(t91571_c, t91569_c)
    t91573_c = PCons(t43869_g, t91572_c)
    t91574_c = PCons(t43887_g, t91573_c)
    t91575_c = ((l91541_LSYM))(t43770_g)
    t91576_c = PCons(t91575_c, t91574_c)
    t91577_c = ((l91541_LSYM))(t43775_g)
    t91578_c = PCons(t91577_c, t91576_c)
    t91579_c = PCons(t43770_g, t91578_c)
    t91580_c = PCons(t43775_g, t91579_c)
    t91581_c = PCons(t43759_g, t91580_c)
    t91582_ar = PCons(t43764_g, t91581_c)
    t91583_ar = ((t10394_g))(false)
    l91584_allsimps = t450_g(t91583_ar, t91582_ar, NIL)
    t91585_ar = t5809_g("((a <=> F) /\\ (b <=> b) ==> ((a ==> b) <=> T)) /\\\n        ((a <=> a') /\\ (a' ==> (b <=> T)) ==> ((a ==> b) <=> T)) /\\\n        ((a <=> a') /\\ (a' ==> (b <=> b')) ==> ((a ==> b) <=> (a' ==> b')))")
    t91586_ar = ((t14044_g))(t91585_ar)
    t91587_ar = ((t6609_g))(t91586_ar)
    t91588_lv = (((t339_g))(t8160_g))(t91587_ar)
    l91591_simp1 = nothing
    l91590_simp2 = nothing
    l91589_simp3 = nothing
    if (((t91588_lv) isa PCons) && (((getfield((t91588_lv), :tail)) isa PCons) && (((getfield((getfield((t91588_lv), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((t91588_lv), :tail)), :tail)), :tail)) isa PNil))))
        l91591_simp1 = getfield((t91588_lv), :head)
        l91590_simp2 = getfield((getfield((t91588_lv), :tail)), :head)
        l91589_simp3 = getfield((getfield((getfield((t91588_lv), :tail)), :tail)), :head)
    else
        throw(Match_failure("define.ml", 491, 8))
    end
    l91592_false_tm = t5809_g("F")
    l91593_and_tm = t5809_g("(/\\)")
    t91594_ar = ((t6839_g))(t11452_g)
    l91595_eq_refl = ((t6490_g))(t91594_ar)
    l91631_SIMPLIFY_WELLDEFINEDNESS_CONV = (t91596_a) -> begin
    @nospecialize t91596_a
        t91597_ar = ml_deref(t55778_g)
        t91598_ar = ((t10286_g))(false)
        l91599_net = t450_g(t91598_ar, l91584_allsimps, t91597_ar)
        t91600_ar = t11246_g(t6262_g, PCons(t11544_g, PCons(t11547_g, NIL)))
        t91601_ar = ((t10454_g))(l91599_net)
        t91602_ar = ((t6265_g))(t91601_ar)
        l91603_RECTYPE_ARITH_EQ_CONV = (((t5919_g))(t91602_ar))(t91600_ar)
        l91628_SIMPLIFY_CASE_DISTINCTNESS_CLAUSE = (t91604_a) -> begin
    @nospecialize t91604_a
            t91605_lv = ((t2146_g))(t91604_a)
            l91606_avs = getfield((t91605_lv), 1)
            l91607_bod = getfield((t91605_lv), 2)
            t91608_lv = ((t2143_g))(l91607_bod)
            l91609_ant = getfield((t91608_lv), 1)
            l91610_cons = getfield((t91608_lv), 2)
            l91611_ath = ((l91603_RECTYPE_ARITH_EQ_CONV))(l91609_ant)
            t91612_ar = concl(l91611_ath)
            l91613_atm = rand(t91612_ar)
            t91614_ifr = nothing
            if (ml_eq(l91613_atm, l91592_false_tm))
                t91614_ifr = REFL(l91610_cons)
            else
                t91615_c = ASSUME(l91613_atm)
                t91616_c = PCons(t91615_c, NIL)
                t91617_ar = PCons(l91595_eq_refl, t91616_c)
                t91618_ar = (((t11251_g))(t91617_ar))(l91610_cons)
                t91614_ifr = (((t6650_g))(l91613_atm))(t91618_ar)
            end
            t91619_ar = t91614_ifr
            l91620_bth = (((t6508_g))(l91611_ath))(t91619_ar)
            t91621_tryr = nothing
            try
                t91621_tryr = ((l91591_simp1))(l91620_bth)
            catch t91623_exn
                if !(t91623_exn isa MLException); rethrow(); end
                t91622_tryd = false
                if !t91622_tryd
                    if ((t91623_exn) isa HolError)
                        t91624_tryr = nothing
                        try
                            t91624_tryr = ((l91590_simp2))(l91620_bth)
                        catch t91626_exn
                            if !(t91626_exn isa MLException); rethrow(); end
                            t91625_tryd = false
                            if !t91625_tryd
                                if ((t91626_exn) isa HolError)
                                    t91624_tryr = ((l91589_simp3))(l91620_bth)
                                    t91625_tryd = true
                                end
                            end
                            if !t91625_tryd; rethrow(); end
                        end
                        t91621_tryr = t91624_tryr
                        t91622_tryd = true
                    end
                end
                if !t91622_tryd; rethrow(); end
            end
            l91627_cth = t91621_tryr
    return t450_g(t7328_g, l91606_avs, l91627_cth)
end
        t91629_ar = t11246_g(t6262_g, PCons(t11530_g, PCons(t11544_g, NIL)))
        t91630_ar = (((t6266_g))(l91593_and_tm))(l91628_SIMPLIFY_CASE_DISTINCTNESS_CLAUSE)
    return t5919_g(t91630_ar, t91629_ar, t91596_a)
end
    t91632_ar = t17435_g(NIL)
    t91633_ar = t11320_g(PCons(t40995_g, PCons(t40997_g, PCons(t40991_g, NIL))))
    t91634_tp = (((t8548_g))(t91633_ar))(t91632_ar)
    t91635_tp = t5809_g("((?y. _UNGUARDED_PATTERN (GEQ s t) (GEQ z y)) <=> s = t) /\\\n       ((?y. _GUARDED_PATTERN (GEQ s t) g (GEQ z y)) <=> g /\\ s = t)")
    t91636_ar = (t91635_tp, t91634_tp)
    l91637_pth = t9927_g(t91636_ar)
    l91638_basecnv = t11246_g(t282_g, PCons(l91637_pth, NIL))
    l91639_pushcnv = t11246_g(t282_g, PCons(t11666_g, NIL))
    t91640_cell = MLRef(nothing)
    t91640_cell[] = (t91641_a) -> begin
    @nospecialize t91641_a
        t91642_ar = ((t6052_g))(t91640_cell[])
        t91643_ar = (((t5919_g))(l91639_pushcnv))(t91642_ar)
    return t5930_g(t91643_ar, l91638_basecnv, t91641_a)
end
    l91646_EXISTS_PAT_CONV = (t91644_a) -> begin
    @nospecialize t91644_a
        t91645_ifr = nothing
        if (((t2147_g))(t91644_a))
            t91645_ifr = ((t91640_cell[]))(t91644_a)
        else
            t91645_ifr = ml_failwith("EXISTS_PAT_CONV")
        end
    return t91645_ifr
end
    t91647_tp = t11320_g(PCons(t13527_g, PCons(t41529_g, NIL)))
    t91648_tp = t5809_g("((!z. GEQ (f z) (g z)) <=> (!x y. GEQ (f(x,y)) (g(x,y)))) /\\\n       ((\\p. P p) = (\\(x,y). P(x,y)))")
    t91649_ar = (t91648_tp, t91647_tp)
    l91650_elemma0 = t9927_g(t91649_ar)
    t91651_ar = t11320_g(PCons(t13527_g, PCons(t41529_g, NIL)))
    t91652_ar = t9360_g(t11536_g)
    t91653_ar = t5809_g("\\d c. (t:C#D->E) (c,d)")
    t91654_ar = ((t6794_g))(t91653_ar)
    t91655_ar = (((t301_g))(t9046_g))(t91654_ar)
    t91656_c = t9571_g(t91655_ar)
    t91657_c = PCons(t91656_c, NIL)
    t91658_ar = t5809_g("\\b d c. (t:B->C#D->E) b (c,d)")
    t91659_ar = ((t6794_g))(t91658_ar)
    t91660_ar = (((t301_g))(t9046_g))(t91659_ar)
    t91661_c = t9571_g(t91660_ar)
    t91662_c = PCons(t91661_c, t91657_c)
    t91663_ar = t5809_g("\\a b d c. (t:A->B->C#D->E) a b (c,d)")
    t91664_ar = ((t6794_g))(t91663_ar)
    t91665_ar = (((t301_g))(t9046_g))(t91664_ar)
    t91666_c = t9571_g(t91665_ar)
    t91667_ar = PCons(t91666_c, t91662_c)
    t91668_ar = ((t11330_g))(NIL)
    t91669_ar = ((t8574_g))(t9550_g)
    t91670_ar = ((t8574_g))(t9550_g)
    t91671_ar = (((t8548_g))(t91670_ar))(t9062_g)
    t91672_ar = (((t8548_g))(t91671_ar))(t91669_ar)
    t91673_ar = (((t8548_g))(t91672_ar))(t91668_ar)
    t91674_ar = (((t8549_g))(t91673_ar))(t91667_ar)
    t91675_ar = (((t8548_g))(t91674_ar))(t91652_ar)
    t91676_ar = (((t8548_g))(t91675_ar))(t8963_g)
    t91677_tp = (((t8548_g))(t91676_ar))(t91651_ar)
    t91678_tp = t5809_g("(!P. (!t:A->B->C#D->E. P t) <=> (!t. P (\\a b (c,d). t a b d c))) /\\\n       (!P. (!t:B->C#D->E. P t) <=> (!t. P (\\b (c,d). t b d c))) /\\\n       (!P. (!t:C#D->E. P t) <=> (!t. P (\\(c,d). t d c)))")
    t91679_ar = (t91678_tp, t91677_tp)
    l91680_elemma1 = t9927_g(t91679_ar)
    l91718_HACK_PROFORMA = (t91681_a) -> begin
    @nospecialize t91681_a
        return (t91682_a) -> begin
    @nospecialize t91682_a
            t91683_ifr = nothing
            if (ml_le(t91681_a, 1))
                t91683_ifr = t91682_a
            else
                l91686_mkname = (t91684_a) -> begin
    @nospecialize t91684_a
                    t91685_ar = ml_string_of_int(t91684_a)
    return ml_string_concat("_P", t91685_ar)
end
                t91687_ar = t584_g(1, t91681_a)
                t91688_ar = (((t301_g))(mk_vartype))(l91686_mkname)
                t91689_ar = (((t339_g))(t91688_ar))(t91687_ar)
                l91692_ty = t476_g((t91690_a) -> begin
    @nospecialize t91690_a
                    return (t91691_a) -> begin
    @nospecialize t91691_a
    return mk_type(("prod", PCons(t91690_a, PCons(t91691_a, NIL))))
end
end, t91689_ar)
                l91707_conv = (t91693_a) -> begin
    @nospecialize t91693_a
                    t91694_ar = ml_string_of_int(t91693_a)
                    l91695_name = ml_string_concat("x", t91694_ar)
                    t91696_ar = ((l91686_mkname))(t91693_a)
                    t91697_tp = mk_vartype(t91696_ar)
                    t91698_ar = (l91695_name, t91697_tp)
                    t91699_ar = mk_var(t91698_ar)
                    l91700_cnv = ((t5892_g))(t91699_ar)
    return (t91701_a) -> begin
    @nospecialize t91701_a
                        t91702_bl = is_abs(t91701_a)
                        t91703_br = false
                        if t91702_bl
                            t91704_ar = t1806_g(t91701_a)
                            t91705_ar = t2919_g(t91704_ar)
                            t91703_br = ml_neq(t91705_ar, l91695_name)
                        end
                        t91706_ifr = nothing
                        if (t91703_br)
                            t91706_ifr = ((l91700_cnv))(t91701_a)
                        else
                            t91706_ifr = ml_failwith("conv")
                        end
    return t91706_ifr
end
end
                t91708_ar = t584_g(1, t91681_a)
                t91709_ar = (((t339_g))(l91707_conv))(t91708_ar)
                l91710_convs = ((t5940_g))(t91709_ar)
                t91711_tp = t5802_g("P")
                t91712_c = (l91692_ty, t91711_tp)
                t91713_ar = PCons(t91712_c, NIL)
                l91714_th1 = INST_TYPE(t91713_ar, t91682_a)
                l91715_th2 = (((t11270_g))(PCons(t41529_g, NIL)))(l91714_th1)
                l91716_th3 = (((t11270_g))(PCons(l91650_elemma0, PCons(l91680_elemma1, NIL))))(l91715_th2)
                t91717_ar = ((t6263_g))(l91710_convs)
                t91683_ifr = t6333_g(t91717_ar, l91716_th3)
            end
    return t91683_ifr
end
end
    l91757_EACK_PROFORMA = (t91719_a) -> begin
    @nospecialize t91719_a
        return (t91720_a) -> begin
    @nospecialize t91720_a
            t91721_ifr = nothing
            if (ml_le(t91719_a, 1))
                t91721_ifr = t91720_a
            else
                l91724_mkname = (t91722_a) -> begin
    @nospecialize t91722_a
                    t91723_ar = ml_string_of_int(t91722_a)
    return ml_string_concat("_Q", t91723_ar)
end
                t91725_ar = t584_g(1, t91719_a)
                t91726_ar = (((t301_g))(mk_vartype))(l91724_mkname)
                t91727_ar = (((t339_g))(t91726_ar))(t91725_ar)
                l91730_ty = t476_g((t91728_a) -> begin
    @nospecialize t91728_a
                    return (t91729_a) -> begin
    @nospecialize t91729_a
    return mk_type(("prod", PCons(t91728_a, PCons(t91729_a, NIL))))
end
end, t91727_ar)
                l91745_conv = (t91731_a) -> begin
    @nospecialize t91731_a
                    t91732_ar = ml_string_of_int(t91731_a)
                    l91733_name = ml_string_concat("t", t91732_ar)
                    t91734_ar = ((l91724_mkname))(t91731_a)
                    t91735_tp = mk_vartype(t91734_ar)
                    t91736_ar = (l91733_name, t91735_tp)
                    t91737_ar = mk_var(t91736_ar)
                    l91738_cnv = ((t5892_g))(t91737_ar)
    return (t91739_a) -> begin
    @nospecialize t91739_a
                        t91740_bl = is_abs(t91739_a)
                        t91741_br = false
                        if t91740_bl
                            t91742_ar = t1806_g(t91739_a)
                            t91743_ar = t2919_g(t91742_ar)
                            t91741_br = ml_neq(t91743_ar, l91733_name)
                        end
                        t91744_ifr = nothing
                        if (t91741_br)
                            t91744_ifr = ((l91738_cnv))(t91739_a)
                        else
                            t91744_ifr = ml_failwith("conv")
                        end
    return t91744_ifr
end
end
                t91746_ar = t584_g(1, t91719_a)
                t91747_ar = (((t339_g))(l91745_conv))(t91746_ar)
                l91748_convs = ((t5940_g))(t91747_ar)
                t91749_tp = t5802_g("Q")
                t91750_c = (l91730_ty, t91749_tp)
                t91751_ar = PCons(t91750_c, NIL)
                l91752_th1 = INST_TYPE(t91751_ar, t91720_a)
                l91753_th2 = (((t11270_g))(PCons(t41533_g, NIL)))(l91752_th1)
                l91754_th3 = (((t11270_g))(PCons(l91680_elemma1, NIL)))(l91753_th2)
                l91755_th4 = (((t11270_g))(PCons(t41529_g, NIL)))(l91754_th3)
                t91756_ar = ((t6263_g))(l91748_convs)
                t91721_ifr = t6333_g(t91756_ar, l91755_th4)
            end
    return t91721_ifr
end
end
    t91758_lv = (l91718_HACK_PROFORMA, l91757_EACK_PROFORMA)
    l91759_HACK_PROFORMA = getfield((t91758_lv), 1)
    l91760_EACK_PROFORMA = getfield((t91758_lv), 2)
    l91776_APPLY_PROFORMA_TAC = (t91761_a) -> begin
    @nospecialize t91761_a
        return (t91762_a) -> begin
    @nospecialize t91762_a
            l91765_gl = t91762_a
            l91763_asl = getfield((t91762_a), 1)
            l91764_w = getfield((t91762_a), 2)
            t91766_ar = rand(l91764_w)
            t91767_ar = t1812_g(t91766_ar)
            t91768_ar = ((t2216_g))(t91767_ar)
            l91769_vs = ml_fst(t91768_ar)
            t91770_ar = t522_g(t41103_g, l91769_vs)
            t91771_ar = ml_fst(t91770_ar)
            t91772_ar = ((t632_g))(t91771_ar)
            l91773_n = ml_iadd(1, t91772_ar)
            t91774_ar = (((l91759_HACK_PROFORMA))(l91773_n))(t91761_a)
            t91775_ar = t9360_g(t91774_ar)
    return ((((t8548_g))(t91775_ar))(t8989_g))(l91765_gl)
end
end
    l91796_is_pattern = (t91777_a) -> begin
    @nospecialize t91777_a
        return (t91778_a) -> begin
    @nospecialize t91778_a
            return (t91779_a) -> begin
    @nospecialize t91779_a
                t91780_tryr = nothing
                try
                    t91782_ar = t1812_g(t91779_a)
                    t91783_ar = t1812_g(t91782_ar)
                    t91784_ar = ((t2149_g))(t91783_ar)
                    t91785_ar = ml_snd(t91784_ar)
                    t91786_lv = ((t1829_g))(t91785_ar)
                    l91787_f = getfield((t91786_lv), 1)
                    l91788_args = getfield((t91786_lv), 2)
                    t91789_bl = is_const(l91787_f)
                    t91790_br = false
                    if t91789_bl
                        t91791_ar = t2919_g(l91787_f)
                        t91792_bl = ml_eq(t91791_ar, t91777_a)
                        t91793_br = false
                        if t91792_bl
                            t91794_ar = ((t632_g))(l91788_args)
                            t91793_br = ml_eq(t91794_ar, t91778_a)
                        end
                        t91790_br = t91793_br
                    end
                    t91780_tryr = t91790_br
                catch t91795_exn
                    if !(t91795_exn isa MLException); rethrow(); end
                    t91781_tryd = false
                    if !t91781_tryd
                        if ((t91795_exn) isa HolError)
                            t91780_tryr = false
                            t91781_tryd = true
                        end
                    end
                    if !t91781_tryd; rethrow(); end
                end
    return t91780_tryr
end
end
end
    t91797_ar = t5809_g("(a /\\ x = k ==> x = y ==> d) ==> (a /\\ x = k /\\ y = k ==> d)")
    l91798_pth0 = t17440_g(NIL, t91797_ar)
    t91799_ar = t5809_g("(a /\\ b /\\ c /\\ x = k ==> x = y ==> d)\n      ==> (a /\\ x = k /\\ b /\\ y = k /\\ c ==> d)")
    l91800_pth1 = t17440_g(NIL, t91799_ar)
    t91801_ar = t11317_g(PCons(t11544_g, PCons(t11550_g, PCons(t11547_g, PCons(t11538_g, PCons(t13764_g, NIL))))))
    t91802_ar = ((t5977_g))(l91631_SIMPLIFY_WELLDEFINEDNESS_CONV)
    t91803_ar = ((t8871_g))(t91802_ar)
    t91804_ar = t9360_g(l91798_pth0)
    t91805_ar = t9360_g(l91800_pth1)
    t91806_ar = (((t8551_g))(t91805_ar))(t91804_ar)
    t91807_ar = ((t8574_g))(t9225_g)
    t91808_ar = (((t8548_g))(t91807_ar))(t91806_ar)
    t91809_ar = (((t8548_g))(t91808_ar))(t91803_ar)
    l91810_SIMPLIFY_MATCH_WELLDEFINED_TAC = (((t8548_g))(t91809_ar))(t91801_ar)
    t91811_cell = MLRef(nothing)
    t91811_cell[] = (t91812_a) -> begin
    @nospecialize t91812_a
        return (t91813_a) -> begin
    @nospecialize t91813_a
            t91814_scrut = t91813_a
            t91815_m = nothing
            t91816_md = false
            if !t91816_md
                l91817_s = nothing
                l91818_t = nothing
                if ((t91814_scrut) isa Application)
                    l91817_s = getfield((t91814_scrut), :fn)
                    l91818_t = getfield((t91814_scrut), :arg)
                    t91819_bl = (((t91811_cell[]))(t91812_a))(l91817_s)
                    t91820_br = false
                    if t91819_bl
                        t91821_bl = (((t91811_cell[]))(t91812_a))(l91818_t)
                        t91822_br = false
                        if t91821_bl
                            t91823_ar = ml_eq(l91818_t, t91812_a)
                            t91822_br = ml_not(t91823_ar)
                        end
                        t91820_br = t91822_br
                    end
                    t91815_m = t91820_br
                    t91816_md = true
                end
            end
            if !t91816_md
                l91824_x = nothing
                l91825_t = nothing
                if ((t91814_scrut) isa Abstraction)
                    l91824_x = getfield((t91814_scrut), :binder)
                    l91825_t = getfield((t91814_scrut), :body)
                    t91815_m = (((t91811_cell[]))(t91812_a))(l91825_t)
                    t91816_md = true
                end
            end
            if !t91816_md
                t91815_m = true
                t91816_md = true
            end
            if !t91816_md
                throw(Match_failure("define.ml", 616, 4))
            end
    return t91815_m
end
end
    l91892_MAIN_ADMISS_TAC = (t91826_a) -> begin
    @nospecialize t91826_a
        l91829_gl = t91826_a
        l91827_asl = getfield((t91826_a), 1)
        l91828_w = getfield((t91826_a), 2)
        t91830_lv = ((t1829_g))(l91828_w)
        l91831_had = getfield((t91830_lv), 1)
        l91832_args = getfield((t91830_lv), 2)
        t91833_ar = is_const(l91831_had)
        t91834_ifr = nothing
        if (ml_not(t91833_ar))
            t91834_ifr = ml_failwith("ADMISS_TAC")
        else
            t91835_ar = t350_g(l91832_args)
            t91836_lv = dest_abs(t91835_ar)
            l91837_f = getfield((t91836_lv), 1)
            l91838_fbod = getfield((t91836_lv), 2)
            t91839_lv = ((t2216_g))(l91838_fbod)
            l91840_xtup = getfield((t91839_lv), 1)
            l91841_bod = getfield((t91839_lv), 2)
            t91842_lv = ((t1829_g))(l91841_bod)
            l91843_hop = getfield((t91842_lv), 1)
            l91844_args = getfield((t91842_lv), 2)
            t91845_tp = t2919_g(l91843_hop)
            t91846_tp = t2919_g(l91831_had)
            t91847_scrut = (t91846_tp, t91845_tp)
            t91848_m = nothing
            t91849_md = false
            if !t91849_md
                if ((ml_equal((getfield((t91847_scrut), 1)), "superadmissible")) && (ml_equal((getfield((t91847_scrut), 2)), "COND")))
                    t91848_m = (((l91776_APPLY_PROFORMA_TAC))(t91205_g))(l91829_gl)
                    t91849_md = true
                end
            end
            if !t91849_md
                if ((ml_equal((getfield((t91847_scrut), 1)), "superadmissible")) && (ml_equal((getfield((t91847_scrut), 2)), "_MATCH")))
                    t91850_ar = t350_g(l91844_args)
                    t91851_ar = t441_g(rator, t91850_ar)
                    t91852_ar = t2919_g(t91851_ar)
                    if (ml_eq(t91852_ar, "_SEQPATTERN"))
                        t91853_ar = ((t6261_g))(l91646_EXISTS_PAT_CONV)
                        t91854_ar = ((t8871_g))(t91853_ar)
                        t91855_ar = ((l91776_APPLY_PROFORMA_TAC))(t91290_g)
                        t91848_m = ((((t8548_g))(t91855_ar))(t91854_ar))(l91829_gl)
                        t91849_md = true
                    end
                end
            end
            if !t91849_md
                if ((ml_equal((getfield((t91847_scrut), 1)), "superadmissible")) && (ml_equal((getfield((t91847_scrut), 2)), "_MATCH")))
                    t91856_ar = t350_g(l91844_args)
                    if (((((l91796_is_pattern))("_UNGUARDED_PATTERN"))(2))(t91856_ar))
                        t91857_ar = t350_g(l91844_args)
                        t91858_ar = t1812_g(t91857_ar)
                        t91859_ar = t1812_g(t91858_ar)
                        t91860_ar = ((t2149_g))(t91859_ar)
                        t91861_ar = ml_fst(t91860_ar)
                        l91862_n = ((t632_g))(t91861_ar)
                        l91863_th = (((l91760_EACK_PROFORMA))(l91862_n))(t91294_g)
                        t91864_ar = ((l91776_APPLY_PROFORMA_TAC))(l91863_th)
                        t91865_ar = (((t8548_g))(t91864_ar))(t9267_g)
                        t91848_m = ((((t8549_g))(t91865_ar))(PCons(l91810_SIMPLIFY_MATCH_WELLDEFINED_TAC, PCons(t8567_g, NIL))))(l91829_gl)
                        t91849_md = true
                    end
                end
            end
            if !t91849_md
                if ((ml_equal((getfield((t91847_scrut), 1)), "superadmissible")) && (ml_equal((getfield((t91847_scrut), 2)), "_MATCH")))
                    t91866_ar = t350_g(l91844_args)
                    if (((((l91796_is_pattern))("_GUARDED_PATTERN"))(3))(t91866_ar))
                        t91867_ar = t350_g(l91844_args)
                        t91868_ar = t1812_g(t91867_ar)
                        t91869_ar = t1812_g(t91868_ar)
                        t91870_ar = ((t2149_g))(t91869_ar)
                        t91871_ar = ml_fst(t91870_ar)
                        l91872_n = ((t632_g))(t91871_ar)
                        l91873_th = (((l91760_EACK_PROFORMA))(l91872_n))(t91328_g)
                        t91874_ar = ((l91776_APPLY_PROFORMA_TAC))(l91873_th)
                        t91875_ar = (((t8548_g))(t91874_ar))(t9267_g)
                        t91848_m = ((((t8549_g))(t91875_ar))(PCons(l91810_SIMPLIFY_MATCH_WELLDEFINED_TAC, PCons(t8567_g, NIL))))(l91829_gl)
                        t91849_md = true
                    end
                end
            end
            if !t91849_md
                if (ml_equal((getfield((t91847_scrut), 1)), "superadmissible"))
                    t91876_bl = is_comb(l91841_bod)
                    t91877_br = false
                    if t91876_bl
                        t91878_ar = rator(l91841_bod)
                        t91877_br = ml_eq(t91878_ar, l91837_f)
                    end
                    if (t91877_br)
                        t91848_m = (((l91776_APPLY_PROFORMA_TAC))(t91187_g))(l91829_gl)
                        t91849_md = true
                    end
                end
            end
            if !t91849_md
                if ((ml_equal((getfield((t91847_scrut), 1)), "admissible")) && (ml_equal((getfield((t91847_scrut), 2)), "sum")))
                    t91848_m = (((l91776_APPLY_PROFORMA_TAC))(t91119_g))(l91829_gl)
                    t91849_md = true
                end
            end
            if !t91849_md
                if ((ml_equal((getfield((t91847_scrut), 1)), "admissible")) && (ml_equal((getfield((t91847_scrut), 2)), "nsum")))
                    t91848_m = (((l91776_APPLY_PROFORMA_TAC))(t91109_g))(l91829_gl)
                    t91849_md = true
                end
            end
            if !t91849_md
                if ((ml_equal((getfield((t91847_scrut), 1)), "admissible")) && (ml_equal((getfield((t91847_scrut), 2)), "MAP")))
                    t91848_m = (((l91776_APPLY_PROFORMA_TAC))(t91129_g))(l91829_gl)
                    t91849_md = true
                end
            end
            if !t91849_md
                if ((ml_equal((getfield((t91847_scrut), 1)), "admissible")) && (ml_equal((getfield((t91847_scrut), 2)), "_MATCH")))
                    t91879_ar = t350_g(l91844_args)
                    t91880_ar = t441_g(rator, t91879_ar)
                    t91881_ar = t2919_g(t91880_ar)
                    if (ml_eq(t91881_ar, "_SEQPATTERN"))
                        t91882_ar = ((t6261_g))(l91646_EXISTS_PAT_CONV)
                        t91883_ar = ((t8871_g))(t91882_ar)
                        t91884_ar = ((l91776_APPLY_PROFORMA_TAC))(t91157_g)
                        t91848_m = ((((t8548_g))(t91884_ar))(t91883_ar))(l91829_gl)
                        t91849_md = true
                    end
                end
            end
            if !t91849_md
                if ((ml_equal((getfield((t91847_scrut), 1)), "admissible")) && (ml_equal((getfield((t91847_scrut), 2)), "_MATCH")))
                    t91848_m = (((l91776_APPLY_PROFORMA_TAC))(t91065_g))(l91829_gl)
                    t91849_md = true
                end
            end
            if !t91849_md
                if ((ml_equal((getfield((t91847_scrut), 1)), "admissible")) && (ml_equal((getfield((t91847_scrut), 2)), "_UNGUARDED_PATTERN")))
                    t91848_m = (((l91776_APPLY_PROFORMA_TAC))(t91081_g))(l91829_gl)
                    t91849_md = true
                end
            end
            if !t91849_md
                if ((ml_equal((getfield((t91847_scrut), 1)), "admissible")) && (ml_equal((getfield((t91847_scrut), 2)), "_GUARDED_PATTERN")))
                    t91848_m = (((l91776_APPLY_PROFORMA_TAC))(t91085_g))(l91829_gl)
                    t91849_md = true
                end
            end
            if !t91849_md
                if (ml_equal((getfield((t91847_scrut), 1)), "admissible"))
                    if (is_abs(l91841_bod))
                        t91848_m = (((l91776_APPLY_PROFORMA_TAC))(t91049_g))(l91829_gl)
                        t91849_md = true
                    end
                end
            end
            if !t91849_md
                if (ml_equal((getfield((t91847_scrut), 1)), "admissible"))
                    t91885_bl = is_comb(l91841_bod)
                    t91886_br = false
                    if t91885_bl
                        t91887_ar = rator(l91841_bod)
                        t91886_br = ml_eq(t91887_ar, l91837_f)
                    end
                    if (t91886_br)
                        t91888_ar = rand(l91841_bod)
                        t91889_ifr = nothing
                        if (t2027_g(l91837_f, t91888_ar))
                            t91889_ifr = (((l91776_APPLY_PROFORMA_TAC))(t91055_g))(l91829_gl)
                        else
                            t91889_ifr = (((l91776_APPLY_PROFORMA_TAC))(t91035_g))(l91829_gl)
                        end
                        t91848_m = t91889_ifr
                        t91849_md = true
                    end
                end
            end
            if !t91849_md
                if (ml_equal((getfield((t91847_scrut), 1)), "admissible"))
                    t91890_bl = is_comb(l91841_bod)
                    t91891_br = false
                    if t91890_bl
                        t91891_br = (((t91811_cell[]))(l91837_f))(l91841_bod)
                    end
                    if (t91891_br)
                        t91848_m = (((l91776_APPLY_PROFORMA_TAC))(t91041_g))(l91829_gl)
                        t91849_md = true
                    end
                end
            end
            if !t91849_md
                t91848_m = ml_failwith("MAIN_ADMISS_TAC")
                t91849_md = true
            end
            if !t91849_md
                throw(Match_failure("define.ml", 627, 4))
            end
            t91834_ifr = t91848_m
        end
    return t91834_ifr
end
    t91893_ar = t9360_g(t91161_g)
    t91894_ar = ((t9342_g))(t91179_g)
    t91895_ar = ((t9342_g))(t91031_g)
    t91896_ar = (((t8551_g))(t9267_g))(t91895_ar)
    t91897_ar = (((t8551_g))(t91896_ar))(t91894_ar)
    t91898_ar = (((t8551_g))(t91897_ar))(l91892_MAIN_ADMISS_TAC)
    l91899_ADMISS_TAC = (((t8551_g))(t91898_ar))(t91893_ar)
    t91900_tp = t11320_g(PCons(t57340_g, NIL))
    t91901_tp = t5809_g("(ALL (\\(s,t). P s t) [a,b] <=> P a b) /\\\n         (ALL (\\(s,t). P s t) (CONS (a,b) l) <=>\n          P a b /\\ ALL (\\(s,t). P s t) l)")
    t91902_ar = (t91901_tp, t91900_tp)
    t91903_lv = t301_g(t6602_g, t9927_g, t91902_ar)
    l91904_pth0 = getfield((t91903_lv), 1)
    l91905_pth1 = getfield((t91903_lv), 2)
    l91906_conv0 = ((t10225_g))(l91904_pth0)
    l91907_conv1 = ((t10225_g))(l91905_pth1)
    t91908_cell = MLRef(nothing)
    t91908_cell[] = (t91909_a) -> begin
    @nospecialize t91909_a
        t91910_tryr = nothing
        try
            t91910_tryr = ((l91906_conv0))(t91909_a)
        catch t91912_exn
            if !(t91912_exn isa MLException); rethrow(); end
            t91911_tryd = false
            if !t91911_tryd
                if ((t91912_exn) isa HolError)
                    l91913_th = ((l91907_conv1))(t91909_a)
                    t91914_ar = t431_g(2, t5977_g, t91908_cell[])
                    t91910_tryr = t6333_g(t91914_ar, l91913_th)
                    t91911_tryd = true
                end
            end
            if !t91911_tryd; rethrow(); end
        end
    return t91910_tryr
end
    l91915_EXPAND_PAIRED_ALL_CONV = t91908_cell[]
    t91916_c = ((t6377_g))(t41529_g)
    t91917_ar = PCons(t91916_c, NIL)
    l91918_rewr1 = t11261_g(t282_g, t91917_ar)
    l91919_rewr2 = t11246_g(t282_g, PCons(t13527_g, NIL))
    l91946_LAMBDA_PAIR_CONV = (t91920_a) -> begin
    @nospecialize t91920_a
        return (t91921_a) -> begin
    @nospecialize t91921_a
            t91922_ar = ((t268_g))(t41104_g)
            l91923_parm = t476_g(t91922_ar, t91920_a)
            t91924_lv = dest_abs(t91921_a)
            l91925_x = getfield((t91924_lv), 1)
            l91926_bod = getfield((t91924_lv), 2)
            t91927_tp = vsubst(PCons((l91923_parm, l91925_x), NIL), l91926_bod)
            t91928_ar = (l91923_parm, t91927_tp)
            l91929_tm_ = ((t2238_g))(t91928_ar)
            t91930_ar = mk_comb((t91921_a, l91923_parm))
            l91931_th1 = t5839_g(t91930_ar)
            t91932_ar = mk_comb((l91929_tm_, l91923_parm))
            l91933_th2 = ((t41256_g))(t91932_ar)
            t91934_ar = t5870_g(l91933_th2)
            l91935_th3 = TRANS(l91931_th1, t91934_ar)
            t91936_ar = t350_g(t91920_a)
            t91937_ar = (((t6899_g))(t91936_ar))(l91935_th3)
            t91938_ar = t358_g(t91920_a)
            l91942_th4 = t450_g((t91939_a) -> begin
    @nospecialize t91939_a
                return (t91940_a) -> begin
    @nospecialize t91940_a
                    t91941_ar = (((t6899_g))(t91939_a))(t91940_a)
    return ((l91918_rewr1))(t91941_ar)
end
end, t91938_ar, t91937_ar)
            t91943_ar = mk_eq((t91921_a, l91929_tm_))
            t91944_ar = ((l91919_rewr2))(t91943_ar)
            t91945_ar = t5870_g(t91944_ar)
    return EQ_MP(t91945_ar, l91942_th4)
end
end
    t91947_c = ((t6377_g))(t41529_g)
    t91948_ar = PCons(t91947_c, NIL)
    l91949_rule = t11261_g(t5977_g, t91948_ar)
    t91950_cell = MLRef(nothing)
    t91950_cell[] = (t91951_a) -> begin
    @nospecialize t91951_a
        return (t91952_a) -> begin
    @nospecialize t91952_a
            t91953_scrut = t91951_a
            t91954_m = nothing
            t91955_md = false
            if !t91955_md
                l91956_v = nothing
                if (((t91953_scrut) isa PCons) && ((getfield((t91953_scrut), :tail)) isa PNil))
                    l91956_v = getfield((t91953_scrut), :head)
                    t91954_m = REFL(t91952_a)
                    t91955_md = true
                end
            end
            if !t91955_md
                l91958_v = nothing
                l91957_vs = nothing
                if ((t91953_scrut) isa PCons)
                    l91958_v = getfield((t91953_scrut), :head)
                    l91957_vs = getfield((t91953_scrut), :tail)
                    t91959_ar = ((t91950_cell[]))(l91957_vs)
                    t91960_ar = t6052_g(t91959_ar, t91952_a)
                    t91954_m = ((l91949_rule))(t91960_ar)
                    t91955_md = true
                end
            end
            if !t91955_md
                throw(Match_failure("define.ml", 717, 8))
            end
    return t91954_m
end
end
    l91972_FORALL_PAIR_CONV = (t91961_a) -> begin
    @nospecialize t91961_a
        return (t91962_a) -> begin
    @nospecialize t91962_a
            t91963_ar = type_of(t91961_a)
            t91964_tp = mk_fun_ty(t91963_ar, bool_ty)
            t91965_ar = ("P", t91964_tp)
            l91966_p = mk_var(t91965_ar)
            t91967_tp = mk_comb((l91966_p, t91961_a))
            t91968_ar = (t91962_a, t91967_tp)
            l91969_tm = t6789_g(t91968_ar)
            t91970_ar = (((t91950_cell[]))(t91962_a))(l91969_tm)
            t91971_ar = t5870_g(t91970_ar)
    return (((t6899_g))(l91966_p))(t91971_ar)
end
end
    t91973_ar = ((t6264_g))(t41256_g)
    t91974_c = ((t6377_g))(t11499_g)
    t91975_c = PCons(t91974_c, PCons(t11544_g, NIL))
    t91976_c = PCons(t57340_g, t91975_c)
    t91977_ar = PCons(t57382_g, t91976_c)
    t91978_ar = t11251_g(t91977_ar)
    l91979_ELIM_LISTOPS_CONV = (((t5919_g))(t91978_ar))(t91973_ar)
    l92033_tuple_function_existence = (t91980_a) -> begin
    @nospecialize t91980_a
        t91981_lv = ((t2148_g))(t91980_a)
        l91982_f = getfield((t91981_lv), 1)
        l91983_def = getfield((t91981_lv), 2)
        t91984_ar = type_of(l91982_f)
        t91985_lv = t522_g(t1772_g, t91984_ar)
        l91986_domtys0 = getfield((t91985_lv), 1)
        l91987_ranty0 = getfield((t91985_lv), 2)
        t91988_ar = ((t2146_g))(l91983_def)
        t91989_ar = ml_snd(t91988_ar)
        t91990_ar = ((t2141_g))(t91989_ar)
        t91991_ar = (((t301_g))(ml_curried(ml_max, 2)))(t632_g)
        t91992_ar = (((t301_g))(t91991_ar))(ml_snd)
        t91993_ar = (((t301_g))(t91992_ar))(t1829_g)
        t91994_ar = (((t301_g))(t91993_ar))(t5818_g)
        t91995_ar = (((t301_g))(t91994_ar))(ml_snd)
        t91996_ar = (((t301_g))(t91995_ar))(t2146_g)
        l91997_nargs = t450_g(t91996_ar, t91990_ar, 0)
        t91998_lv = t724_g(l91997_nargs, l91986_domtys0)
        l91999_domtys = getfield((t91998_lv), 1)
        l92000_midtys = getfield((t91998_lv), 2)
        l92001_ranty = t450_g(ml_curried(mk_fun_ty, 2), l92000_midtys, l91987_ranty0)
        t92002_ar = ((t632_g))(l91999_domtys)
        t92003_ifr = nothing
        if (ml_le(t92002_ar, 1))
            t92003_ifr = ASSUME(t91980_a)
        else
            l92006_dty = t476_g((t92004_a) -> begin
    @nospecialize t92004_a
                return (t92005_a) -> begin
    @nospecialize t92005_a
    return mk_type(("prod", PCons(t92004_a, PCons(t92005_a, NIL))))
end
end, l91999_domtys)
            t92007_tp = mk_fun_ty(l92006_dty, l92001_ranty)
            t92008_ar = dest_var(l91982_f)
            t92009_tp = ml_fst(t92008_ar)
            t92010_ar = (t92009_tp, t92007_tp)
            t92011_ar = mk_var(t92010_ar)
            t92012_ar = frees(t91980_a)
            l92013_f_ = variant(t92012_ar, t92011_ar)
            l92014_gvs = t1742_g(PCons(t91980_a, PCons(l92013_f_, NIL)), l91999_domtys)
            t92015_ar = ((t268_g))(t41104_g)
            t92016_tp = t476_g(t92015_ar, l92014_gvs)
            t92017_ar = (l92013_f_, t92016_tp)
            t92018_tp = mk_comb(t92017_ar)
            t92019_ar = (l92014_gvs, t92018_tp)
            l92020_f__ = t1824_g(t92019_ar)
            l92021_def_ = (((t1894_g))(PCons((l92020_f__, l91982_f), NIL)))(l91983_def)
            t92022_ar = ASSUME(l92021_def_)
            l92023_th1 = (((t6937_g))((t91980_a, l92020_f__)))(t92022_ar)
            t92024_ar = t1818_g((l92020_f__, l92014_gvs))
            l92025_bth = t7360_g(t92024_ar)
            t92026_ar = hyp(l92023_th1)
            t92027_ar = t325_g(t92026_ar)
            l92028_th2 = ((((t11246_g))(t6264_g))(PCons(l92025_bth, NIL)))(t92027_ar)
            t92029_ar = ((t6735_g))(l92028_th2)
            t92030_ar = ml_snd(t92029_ar)
            t92031_ar = t6678_g(t92030_ar)
            t92032_ar = t6468_g(t92031_ar, l92023_th1)
            t92003_ifr = t7028_g(l92013_f_, t92032_ar)
        end
    return t92003_ifr
end
    l92159_pinstantiate_casewise_recursion = (t92034_a) -> begin
    @nospecialize t92034_a
        t92035_tryr = nothing
        try
            t92035_tryr = ((((t8158_g))(t282_g))(t11583_g))(t92034_a)
        catch t92037_exn
            if !(t92037_exn isa MLException); rethrow(); end
            t92036_tryd = false
            if !t92036_tryd
                if ((t92037_exn) isa HolError)
                    t92038_lv = ((t2148_g))(t92034_a)
                    l92039_f = getfield((t92038_lv), 1)
                    l92040_bod = getfield((t92038_lv), 2)
                    l92041_cjs = ((t2141_g))(l92040_bod)
                    t92042_ar = (((t301_g))(ml_snd))(t2146_g)
                    l92043_eqs = (((t339_g))(t92042_ar))(l92041_cjs)
                    t92044_ar = (((t339_g))(dest_eq))(l92043_eqs)
                    t92045_lv = t855_g(t92044_ar)
                    l92046_lefts = getfield((t92045_lv), 1)
                    l92047_rights = getfield((t92045_lv), 2)
                    t92048_ar = (((t301_g))(ml_snd))(t1829_g)
                    l92049_arglists = (((t339_g))(t92048_ar))(l92046_lefts)
                    t92050_ar = t788_g(l92049_arglists)
                    l92051_parms0 = freesl(t92050_ar)
                    t92052_ifr = nothing
                    if (ml_neq(l92051_parms0, NIL))
                        t92052_ifr = l92051_parms0
                    else
                        t92053_tp = ((t1690_g))(PCons(t92034_a, NIL))
                        t92054_ar = (t92053_tp, aty)
                        t92055_c = t1683_g(t92054_ar)
                        t92052_ifr = PCons(t92055_c, NIL)
                    end
                    l92056_parms = t92052_ifr
                    t92057_ar = ((t268_g))(t41104_g)
                    l92058_parm = t476_g(t92057_ar, l92056_parms)
                    l92063_ss = (((t339_g))((t92059_a) -> begin
    @nospecialize t92059_a
                        t92060_ar = ((t268_g))(t41104_g)
                        t92061_tp = t476_g(t92060_ar, t92059_a)
                        t92062_ar = (l92058_parm, t92061_tp)
    return ((t2238_g))(t92062_ar)
end))(l92049_arglists)
                    l92067_ts = (((t339_g))((t92064_a) -> begin
    @nospecialize t92064_a
                        t92065_tp = ((t2238_g))((l92058_parm, t92064_a))
                        t92066_ar = (l92039_f, t92065_tp)
    return mk_abs(t92066_ar)
end))(l92047_rights)
                    t92068_ar = ((t268_g))(t41104_g)
                    t92069_ar = t384_g(t92068_ar, l92063_ss, l92067_ts)
                    l92070_clauses = t58281_g(t92069_ar)
                    l92071_pth = t6857_g(l92070_clauses, t91533_g)
                    t92072_ar = (((t301_g))(t5990_g))(t5990_g)
                    t92073_ar = (((t301_g))(t92072_ar))(t6052_g)
                    t92074_ar = (((t301_g))(t92073_ar))(t5977_g)
                    t92075_ar = (((t301_g))(t92074_ar))(t5990_g)
                    t92076_ar = (((t301_g))(t92075_ar))(t41238_g)
                    t92077_ar = (((t301_g))(t92076_ar))(t5966_g)
                    t92078_ar = (((t301_g))(t92077_ar))(t5990_g)
                    l92079_FIDDLE_CONV = (((t301_g))(t92078_ar))(t6007_g)
                    t92080_ar = ((l91946_LAMBDA_PAIR_CONV))(l92056_parms)
                    t92081_ar = ((l92079_FIDDLE_CONV))(t92080_ar)
                    t92082_ar = t6333_g(t92081_ar, l92071_pth)
                    l92083_th0 = t6678_g(t92082_ar)
                    t92084_ar = concl(l92083_th0)
                    t92085_ar = t5898_g(l92039_f, t92084_ar)
                    l92086_th1 = EQ_MP(t92085_ar, l92083_th0)
                    t92087_ar = (((l91972_FORALL_PAIR_CONV))(l92058_parm))(l92056_parms)
                    l92088_rewr_forall_th = ((t10225_g))(t92087_ar)
                    t92089_ar = ((t41238_g))(l92088_rewr_forall_th)
                    t92090_ar = ((t5990_g))(t92089_ar)
                    t92091_ar = (((t5919_g))(t92090_ar))(l91915_EXPAND_PAIRED_ALL_CONV)
                    t92092_ar = ((t6052_g))(t92091_ar)
                    l92093_th2 = t6333_g(t92092_ar, l92086_th1)
                    t92094_ar = concl(l92093_th2)
                    t92095_lv = ((t2148_g))(t92094_ar)
                    l92096_f2 = getfield((t92095_lv), 1)
                    l92097_bod2 = getfield((t92095_lv), 2)
                    t92098_ar = ASSUME(l92097_bod2)
                    t92099_ar = ((t6609_g))(t92098_ar)
                    t92100_ar = ((t5966_g))(t5839_g)
                    t92101_ar = (((t5919_g))(t92100_ar))(t41256_g)
                    t92102_ar = t431_g(2, t5977_g, t41256_g)
                    t92103_ar = (((t5991_g))(t92102_ar))(t92101_ar)
                    t92104_ar = ((t6333_g))(t92103_ar)
                    t92105_ar = (((t301_g))(t92104_ar))(t6839_g)
                    l92106_ths3 = (((t339_g))(t92105_ar))(t92099_ar)
                    l92113_ths4 = t384_g((t92107_a) -> begin
    @nospecialize t92107_a
                        return (t92108_a) -> begin
    @nospecialize t92108_a
                            t92109_lv = ((t2146_g))(t92108_a)
                            l92110_avs = getfield((t92109_lv), 1)
                            l92111_tbod = getfield((t92109_lv), 2)
                            t92112_ar = ((((t8158_g))(t282_g))(t92107_a))(l92111_tbod)
    return t450_g(t6899_g, l92110_avs, t92112_ar)
end
end, l92106_ths3, l92041_cjs)
                    t92114_ar = t476_g(t6508_g, l92113_ths4)
                    l92115_th5 = t6974_g(l92039_f, t92114_ar)
                    t92116_ar = t7028_g(l92039_f, l92115_th5)
                    l92117_th6 = t6468_g(l92093_th2, t92116_ar)
                    l92126_rewr_forall_apart = (t92118_a) -> begin
    @nospecialize t92118_a
                        t92119_ar = frees(t92118_a)
                        t92120_ar = ml_append_list(l92056_parms, t92119_ar)
                        l92121_parms_ = t1862_g(t92120_ar, l92056_parms)
                        t92122_ar = ((t268_g))(t41104_g)
                        l92123_parm_ = t476_g(t92122_ar, l92121_parms_)
                        t92124_ar = (((l91972_FORALL_PAIR_CONV))(l92123_parm_))(l92121_parms_)
                        t92125_ar = ((t10225_g))(t92124_ar)
    return t6052_g(t92125_ar, t92118_a)
end
                    t92127_ar = hyp(l92117_th6)
                    t92128_ar = t325_g(t92127_ar)
                    t92129_ar = (((t5919_g))(l92126_rewr_forall_apart))(l92088_rewr_forall_th)
                    t92130_ar = ((t6052_g))(t92129_ar)
                    t92131_ar = t431_g(2, t41238_g, t92130_ar)
                    t92132_ar = ((t5990_g))(t92131_ar)
                    t92133_ar = (((t5919_g))(l92126_rewr_forall_apart))(l92088_rewr_forall_th)
                    t92134_ar = ((t6052_g))(t92133_ar)
                    t92135_ar = ((t41238_g))(t92134_ar)
                    t92136_ar = ((t5990_g))(t92135_ar)
                    t92137_ar = ((t5977_g))(t92136_ar)
                    t92138_ar = (((t5991_g))(t92137_ar))(t92132_ar)
                    t92139_ar = ((t5977_g))(t92138_ar)
                    l92140_th7 = t5919_g(t92139_ar, l91979_ELIM_LISTOPS_CONV, t92128_ar)
                    t92141_ar = ((t6735_g))(l92140_th7)
                    t92142_ar = ml_snd(t92141_ar)
                    t92143_ar = t6678_g(t92142_ar)
                    l92144_th8 = t6468_g(t92143_ar, l92117_th6)
                    t92145_ar = hyp(l92144_th8)
                    t92146_ar = t325_g(t92145_ar)
                    t92147_lv = ((t2140_g))(t92146_ar)
                    l92148_wfasm = getfield((t92147_lv), 1)
                    l92149_cdasm = getfield((t92147_lv), 2)
                    t92150_ar = ASSUME(l92149_cdasm)
                    t92151_ar = ASSUME(l92148_wfasm)
                    t92152_ar = (((t6508_g))(t92151_ar))(t92150_ar)
                    l92153_th9 = t6468_g(t92152_ar, l92144_th8)
                    l92154_th10 = ((l91631_SIMPLIFY_WELLDEFINEDNESS_CONV))(l92149_cdasm)
                    t92155_ar = ((t6735_g))(l92154_th10)
                    t92156_ar = ml_snd(t92155_ar)
                    t92157_ar = t6678_g(t92156_ar)
                    l92158_th11 = t6468_g(t92157_ar, l92153_th9)
                    t92035_tryr = t6468_g(t6480_g, l92158_th11)
                    t92036_tryd = true
                end
            end
            if !t92036_tryd; rethrow(); end
        end
    return t92035_tryr
end
    l92165_instantiate_casewise_recursion = (t92160_a) -> begin
    @nospecialize t92160_a
        l92161_eth = ((l92033_tuple_function_existence))(t92160_a)
        t92162_ar = hyp(l92161_eth)
        l92163_dtm = t325_g(t92162_ar)
        l92164_dth = ((l92159_pinstantiate_casewise_recursion))(l92163_dtm)
    return t6468_g(l92164_dth, l92161_eth)
end
    l92249_break_down_admissibility = (t92166_a) -> begin
    @nospecialize t92166_a
        t92167_ar = hyp(t92166_a)
        t92168_ifr = nothing
        if (ml_eq(t92167_ar, NIL))
            t92168_ifr = t92166_a
        else
            l92169_def = concl(t92166_a)
            t92170_lv = ((t2148_g))(l92169_def)
            l92171_f = getfield((t92170_lv), 1)
            l92172_bod = getfield((t92170_lv), 2)
            l92173_cjs = ((t2141_g))(l92172_bod)
            t92174_ar = (((t301_g))(ml_snd))(t2146_g)
            l92175_eqs = (((t339_g))(t92174_ar))(l92173_cjs)
            t92176_ar = (((t339_g))(dest_eq))(l92175_eqs)
            t92177_lv = t855_g(t92176_ar)
            l92178_lefts = getfield((t92177_lv), 1)
            l92179_rights = getfield((t92177_lv), 2)
            t92180_ar = (((t301_g))(ml_snd))(t1829_g)
            l92181_arglists = (((t339_g))(t92180_ar))(l92178_lefts)
            t92182_ar = t788_g(l92181_arglists)
            l92183_parms0 = freesl(t92182_ar)
            t92184_ifr = nothing
            if (ml_neq(l92183_parms0, NIL))
                t92184_ifr = l92183_parms0
            else
                t92185_c = hyp(t92166_a)
                t92186_ar = PCons(l92169_def, t92185_c)
                t92187_tp = ((t1690_g))(t92186_ar)
                t92188_ar = (t92187_tp, aty)
                t92189_c = t1683_g(t92188_ar)
                t92184_ifr = PCons(t92189_c, NIL)
            end
            l92190_parms = t92184_ifr
            t92191_ar = hyp(t92166_a)
            l92192_wfasm = t684_g(t2147_g, t92191_ar)
            t92193_lv = ((t2148_g))(l92192_wfasm)
            l92194_ord = getfield((t92193_lv), 1)
            l92195_bod = getfield((t92193_lv), 2)
            t92200_ar = ((t296_g))((t92196_a) -> begin
    @nospecialize t92196_a
                l92197_asl = getfield((t92196_a), 1)
                l92198_w = getfield((t92196_a), 2)
                t92199_ar = ASSUME(l92198_w)
    return ((t8859_g))(t92199_ar)
end)
            t92207_ar = ((t296_g))((t92201_a) -> begin
    @nospecialize t92201_a
                l92202_asl = getfield((t92201_a), 1)
                l92203_w = getfield((t92201_a), 2)
                t92204_ar = frees(l92203_w)
                t92205_ar = t796_g(t92204_ar, PCons(l92194_ord, NIL))
    return t8592_g((t92206_a) -> begin
    @nospecialize t92206_a
    return ((t9106_g))((t92206_a, t92206_a))
end, t92205_ar)
end)
            t92208_ar = t11317_g(PCons(t11530_g, NIL))
            t92228_ar = ((t296_g))((t92209_a) -> begin
    @nospecialize t92209_a
                l92210_asl = getfield((t92209_a), 1)
                l92211_w = getfield((t92209_a), 2)
                t92212_ar = ((t2145_g))(l92211_w)
                l92213_v = ml_fst(t92212_ar)
                t92214_ar = ((t374_g))(l92190_parms)
                t92215_ar = ml_append_list(t92214_ar, PCons(l92213_v, NIL))
                t92217_ar = t8592_g((t92216_a) -> begin
    @nospecialize t92216_a
    return ((t9106_g))((t92216_a, t92216_a))
end, t92215_ar)
                t92218_ar = ((t6264_g))(t41256_g)
                t92219_ar = ((t8871_g))(t92218_ar)
                t92224_ar = t8592_g((t92220_a) -> begin
    @nospecialize t92220_a
                    t92221_ar = ((t9222_g))(t92220_a)
                    t92222_ar = t11311_g(t282_g, PCons(t41529_g, NIL))
                    t92223_ar = t8572_g(t92222_ar)
    return (((t8548_g))(t92223_ar))(t92221_ar)
end, l92190_parms)
                t92225_ar = ((t9222_g))(l92213_v)
                t92226_ar = (((t8548_g))(t92225_ar))(t92224_ar)
                t92227_ar = (((t8548_g))(t92226_ar))(t92219_ar)
    return (((t8548_g))(t92227_ar))(t92217_ar)
end)
            t92229_ar = t8572_g(t92228_ar)
            t92230_ar = ((t8574_g))(l91899_ADMISS_TAC)
            t92231_ar = t11320_g(PCons(t40985_g, PCons(t40987_g, NIL)))
            t92232_ar = (((t8548_g))(t92231_ar))(t92230_ar)
            t92233_ar = (((t8548_g))(t92232_ar))(t92229_ar)
            t92234_ar = (((t8548_g))(t92233_ar))(t92208_ar)
            t92235_ar = (((t8548_g))(t92234_ar))(t92207_ar)
            l92236_SIMP_ADMISS_TAC = (((t8548_g))(t92235_ar))(t92200_ar)
            l92237_th2 = t9918_g(((NIL, l92195_bod), l92236_SIMP_ADMISS_TAC))
            l92238_th3 = t6974_g(l92194_ord, l92237_th2)
            l92239_allasms = hyp(l92238_th3)
            t92240_ar = concl(l92237_th2)
            l92241_wfasm = ((t5817_g))(t92240_ar)
            t92242_c = t796_g(l92239_allasms, PCons(l92241_wfasm, NIL))
            t92243_ar = PCons(l92241_wfasm, t92242_c)
            t92244_ar = ((t6506_g))(t92243_ar)
            l92245_th4 = ASSUME(t92244_ar)
            t92246_ar = ((t6609_g))(l92245_th4)
            t92247_ar = t450_g(t6468_g, t92246_ar, l92238_th3)
            l92248_th5 = t7028_g(l92194_ord, t92247_ar)
            t92168_ifr = t6468_g(l92248_th5, t92166_a)
        end
    return t92168_ifr
end
    l92255_pure_prove_recursive_function_exists = (t92250_a) -> begin
    @nospecialize t92250_a
        t92251_ar = ((l92165_instantiate_casewise_recursion))(t92250_a)
        l92252_th = ((l92249_break_down_admissibility))(t92251_ar)
        t92253_ar = concl(l92252_th)
        t92254_ifr = nothing
        if (ml_eq(t92253_ar, t92250_a))
            t92254_ifr = l92252_th
        else
            t92254_ifr = ml_failwith("prove_general_recursive_function_exists: sanity")
        end
    return t92254_ifr
end
    l92256_num_ty = t5802_g("num")
    l92309_prove_depth_measure_exists = (t92257_a) -> begin
    @nospecialize t92257_a
        t92258_ar = ml_deref(t14241_g)
        t92259_lv = t816_g(t92257_a, t92258_ar)
        l92260_sth = getfield((t92259_lv), 3)
        t92261_ar = concl(l92260_sth)
        t92262_ar = ((t2146_g))(t92261_ar)
        t92263_ar = ml_snd(t92262_ar)
        t92264_ar = ((t2148_g))(t92263_ar)
        t92265_ar = ml_fst(t92264_ar)
        t92266_ar = type_of(t92265_ar)
        t92267_lv = t1772_g(t92266_ar)
        l92268_ty = getfield((t92267_lv), 1)
        l92269_zty = getfield((t92267_lv), 2)
        l92270_rth = INST_TYPE(PCons((l92256_num_ty, l92269_zty), NIL), l92260_sth)
        t92271_ar = concl(l92270_rth)
        t92272_lv = ((t2146_g))(t92271_ar)
        l92273_avs = getfield((t92272_lv), 1)
        l92274_bod = getfield((t92272_lv), 2)
        t92275_lv = ((t2148_g))(l92274_bod)
        l92276_ev = getfield((t92275_lv), 1)
        l92277_cbod = getfield((t92275_lv), 2)
        l92303_process_clause = (t92278_a) -> begin
    @nospecialize t92278_a
            return (t92279_a) -> begin
    @nospecialize t92279_a
                t92280_lv = ((t2146_g))(t92279_a)
                l92281_avs = getfield((t92280_lv), 1)
                l92282_eq = getfield((t92280_lv), 2)
                t92283_lv = dest_eq(l92282_eq)
                l92284_l = getfield((t92283_lv), 1)
                l92285_r = getfield((t92283_lv), 2)
                t92286_lv = dest_comb(l92284_l)
                l92287_fn = getfield((t92286_lv), 1)
                l92288_cargs = getfield((t92286_lv), 2)
                t92289_lv = ((t1829_g))(l92288_cargs)
                l92290_con = getfield((t92289_lv), 1)
                l92291_args = getfield((t92289_lv), 2)
                l92294_bargs = t640_g((t92292_a) -> begin
    @nospecialize t92292_a
                    t92293_ar = type_of(t92292_a)
    return ml_eq(t92293_ar, l92268_ty)
end, l92291_args)
                t92295_ar = (((t268_g))(mk_comb))(l92287_fn)
                t92296_c = (((t339_g))(t92295_ar))(l92294_bargs)
                t92297_c = t43355_g(t92278_a)
                t92298_ar = PCons(t92297_c, t92296_c)
                t92299_ar = t5809_g("(+):num->num->num")
                l92300_r_ = (((t2133_g))(t92299_ar))(t92298_ar)
                t92301_tp = mk_eq((l92284_l, l92300_r_))
                t92302_ar = (l92281_avs, t92301_tp)
    return t6789_g(t92302_ar)
end
end
        l92304_cjs = ((t2141_g))(l92277_cbod)
        t92305_ar = ((t632_g))(l92304_cjs)
        t92306_ar = t584_g(1, t92305_ar)
        l92307_def = t384_g(l92303_process_clause, t92306_ar, l92304_cjs)
        t92308_ar = ((t6506_g))(l92307_def)
    return (((t43467_g))(l92260_sth))(t92308_ar)
end
    l92338_INDUCTIVE_MEASURE_THEN = (t92310_a) -> begin
    @nospecialize t92310_a
        return (t92311_a) -> begin
    @nospecialize t92311_a
            l92312_asl = getfield((t92311_a), 1)
            l92313_w = getfield((t92311_a), 2)
            t92314_lv = ((t2148_g))(l92313_w)
            l92315_ev = getfield((t92314_lv), 1)
            l92316_bod = getfield((t92314_lv), 2)
            t92317_ar = type_of(l92315_ev)
            t92318_ar = t1772_g(t92317_ar)
            t92319_ar = ml_fst(t92318_ar)
            t92320_ar = dest_type(t92319_ar)
            l92321_ty = ml_fst(t92320_ar)
            l92322_th = ((l92309_prove_depth_measure_exists))(l92321_ty)
            t92323_ar = concl(l92322_th)
            t92324_lv = ((t2148_g))(t92323_ar)
            l92325_ev_ = getfield((t92324_lv), 1)
            l92326_bod_ = getfield((t92324_lv), 2)
            t92327_ar = type_of(l92315_ev)
            t92328_ar = type_of(l92325_ev_)
            t92329_ar = t1961_g(t92328_ar, t92327_ar, NIL)
            l92330_th_ = INST_TYPE(t92329_ar, l92322_th)
            t92332_ar = t9477_g((t92331_a) -> begin
    @nospecialize t92331_a
    return t11320_g(PCons(t92331_a, NIL))
end)
            t92333_ar = t9360_g(t11751_g)
            t92334_ar = ((t9046_g))(l92330_th_)
            t92335_ar = (((t8548_g))(t92334_ar))(t92333_ar)
            t92336_ar = (((t8548_g))(t92335_ar))(t9225_g)
            t92337_ar = (((t8548_g))(t92336_ar))(t92332_ar)
    return ((((t8548_g))(t92337_ar))(t92310_a))((l92312_asl, l92313_w))
end
end
    l92339_one_tm = t5809_g("1")
    l92356_CONSTANT_MEASURE_THEN = (t92340_a) -> begin
    @nospecialize t92340_a
        return (t92341_a) -> begin
    @nospecialize t92341_a
            l92342_asl = getfield((t92341_a), 1)
            l92343_w = getfield((t92341_a), 2)
            t92344_lv = ((t2148_g))(l92343_w)
            l92345_ev = getfield((t92344_lv), 1)
            l92346_bod = getfield((t92344_lv), 2)
            t92347_ar = type_of(l92345_ev)
            t92348_ar = t1772_g(t92347_ar)
            l92349_ty = ml_fst(t92348_ar)
            t92350_tp = ((t1690_g))(PCons(l92343_w, NIL))
            t92351_ar = (t92350_tp, l92349_ty)
            t92352_tp = t1683_g(t92351_ar)
            t92353_ar = (t92352_tp, l92339_one_tm)
            t92354_ar = mk_abs(t92353_ar)
            t92355_ar = ((t9224_g))(t92354_ar)
    return ((((t8548_g))(t92355_ar))(t92340_a))((l92342_asl, l92343_w))
end
end
    l92364_GUESS_MEASURE_THEN = (t92357_a) -> begin
    @nospecialize t92357_a
        t92358_ar = ((l92356_CONSTANT_MEASURE_THEN))(t92357_a)
        t92359_ar = ((l92338_INDUCTIVE_MEASURE_THEN))(t92357_a)
        t92360_ar = t5809_g("\\n. n + 1")
        t92361_ar = ((t9224_g))(t92360_ar)
        t92362_ar = (((t8548_g))(t92361_ar))(t92357_a)
        t92363_ar = (((t8551_g))(t92362_ar))(t92359_ar)
    return (((t8551_g))(t92363_ar))(t92358_ar)
end
    t92365_ar = ((t11397_g))(PCons(t47732_g, NIL))
    t92366_ar = t5809_g("\\(x1:A,y1:B) (x2:A,y2:B). r x1 x2 \\/ (x1 = x2) /\\ s y1 y2")
    t92367_ar = ((t9224_g))(t92366_ar)
    t92368_ar = ((t8574_g))(t9550_g)
    t92369_ar = (((t8548_g))(t92368_ar))(t92367_ar)
    t92370_tp = (((t8548_g))(t92369_ar))(t92365_ar)
    t92371_tp = t5809_g("(?r. WF(r) /\\\n            ?s. WF(s) /\\\n                P(\\(x1,y1) (x2,y2). r x1 x2 \\/ (x1 = x2) /\\ s y1 y2))\n       ==> ?t:A#B->A#B->bool. WF(t) /\\ P t")
    t92372_ar = (t92371_tp, t92370_tp)
    l92373_pth_lexleft = t9927_g(t92372_ar)
    t92374_ar = t11320_g(PCons(t13527_g, PCons(t41529_g, NIL)))
    t92379_ar = t9571_g((t92375_a) -> begin
    @nospecialize t92375_a
        t92376_ar = t9360_g(t11536_g)
        t92377_ar = ((t9046_g))(t92375_a)
        t92378_ar = (((t8548_g))(t92377_ar))(t92376_ar)
    return (((t8548_g))(t92378_ar))(t8963_g)
end)
    t92380_c = t5809_g("\\(b:B,a:A). a,b")
    t92381_c = PCons(t92380_c, NIL)
    t92382_c = t5809_g("R:A#B->A#B->bool")
    t92383_ar = PCons(t92382_c, t92381_c)
    t92384_c = t6879_g(t92383_ar, t47633_g)
    t92385_c = PCons(t92384_c, NIL)
    t92386_c = PCons(t13483_g, t92385_c)
    t92387_ar = PCons(t47732_g, t92386_c)
    t92388_ar = ((t11397_g))(t92387_ar)
    t92389_ar = t5809_g("\\u:A#B v:A#B.\n                    (\\(x1:B,y1:A) (x2:B,y2:A). r x1 x2 \\/ (x1 = x2) /\\ s y1 y2)\n                     ((\\(a,b). b,a) u) ((\\(a,b). b,a) v)")
    t92390_ar = ((t9224_g))(t92389_ar)
    t92391_ar = ((t8574_g))(t9550_g)
    t92392_ar = (((t8548_g))(t92391_ar))(t92390_ar)
    t92393_ar = (((t8548_g))(t92392_ar))(t92388_ar)
    t92394_ar = (((t8548_g))(t92393_ar))(t92379_ar)
    t92395_tp = (((t8548_g))(t92394_ar))(t92374_ar)
    t92396_tp = t5809_g("(?r. WF(r) /\\\n            ?s. WF(s) /\\\n                P(\\(x1,y1) (x2,y2). r y1 y2 \\/ (y1 = y2) /\\ s x1 x2))\n       ==> ?t:A#B->A#B->bool. WF(t) /\\ P t")
    t92397_ar = (t92396_tp, t92395_tp)
    l92398_pth_lexright = t9927_g(t92397_ar)
    t92399_tp = t17435_g(PCons(t47765_g, NIL))
    t92400_tp = t5809_g("(?m:A->num. P(MEASURE m)) ==> ?r:A->A->bool. WF(r) /\\ P r")
    t92401_ar = (t92400_tp, t92399_tp)
    l92402_pth_measure = t9927_g(t92401_ar)
    t92403_cell = MLRef(nothing)
    t92403_cell[] = (t92404_a) -> begin
    @nospecialize t92404_a
        return (t92405_a) -> begin
    @nospecialize t92405_a
            l92406_asl = getfield((t92405_a), 1)
            l92407_w = getfield((t92405_a), 2)
            t92408_ar = ((l92364_GUESS_MEASURE_THEN))(t92404_a)
            t92409_ar = t11320_g(PCons(t41529_g, NIL))
            t92410_ar = t11320_g(PCons(t47763_g, PCons(t47775_g, NIL)))
            t92411_ar = t9360_g(l92402_pth_measure)
            t92412_ar = (((t8548_g))(t92411_ar))(t92410_ar)
            t92413_ar = (((t8548_g))(t92412_ar))(t92409_ar)
            t92414_ar = (((t8548_g))(t92413_ar))(t92408_ar)
            t92415_ar = ((t92403_cell[]))(t92404_a)
            t92416_ar = ((t92403_cell[]))(t92415_ar)
            t92417_ar = t9360_g(l92398_pth_lexright)
            t92418_ar = (((t8548_g))(t92417_ar))(t92416_ar)
            t92419_ar = ((t92403_cell[]))(t92404_a)
            t92420_ar = ((t92403_cell[]))(t92419_ar)
            t92421_ar = t9360_g(l92373_pth_lexleft)
            t92422_ar = (((t8548_g))(t92421_ar))(t92420_ar)
            t92423_ar = (((t8551_g))(t92422_ar))(t92418_ar)
    return t8551_g(t92423_ar, t92414_ar, (l92406_asl, l92407_w))
end
end
    t92424_ar = t5964_g(t57110_g)
    t92425_ar = t5964_g(l91631_SIMPLIFY_WELLDEFINEDNESS_CONV)
    t92426_ar = (((t5919_g))(t92425_ar))(t92424_ar)
    t92427_ar = t5809_g("(/\\)")
    t92428_ar = (((t6266_g))(t92427_ar))(t92426_ar)
    t92429_ar = ((t6052_g))(t92428_ar)
    l92430_PRE_GUESS_TAC = ((t8871_g))(t92429_ar)
    l92431_false_tm = t5809_g("\\x:A y:A. F")
    t92432_ar = t11320_g(PCons(t41529_g, NIL))
    t92433_ar = (((t8548_g))(t92432_ar))(t74756_g)
    t92434_ar = ((t92403_cell[]))(t92433_ar)
    t92447_ar = ((t296_g))((t92435_a) -> begin
    @nospecialize t92435_a
        l92436_asl = getfield((t92435_a), 1)
        l92437_w = getfield((t92435_a), 2)
        t92438_ar = ((t2148_g))(l92437_w)
        t92439_ar = ml_fst(t92438_ar)
        t92440_ar = type_of(t92439_ar)
        t92441_ar = t1772_g(t92440_ar)
        l92442_ty = ml_fst(t92441_ar)
        t92443_ar = t11320_g(PCons(t47800_g, NIL))
        t92444_ar = inst(PCons((l92442_ty, aty), NIL), l92431_false_tm)
        t92445_ar = ((t9224_g))(t92444_ar)
        t92446_ar = (((t8548_g))(t92445_ar))(t92443_ar)
    return (((t8548_g))(t92446_ar))(t8566_g)
end)
    l92448_GUESS_ORDERING_TAC = (((t8551_g))(t92447_ar))(t92434_ar)
    l92459_prove_general_recursive_function_exists = (t92449_a) -> begin
    @nospecialize t92449_a
        l92450_th = ((l92255_pure_prove_recursive_function_exists))(t92449_a)
        t92451_tryr = nothing
        try
            t92453_ar = hyp(l92450_th)
            l92454_wtm = t684_g(t2147_g, t92453_ar)
            t92455_tp = (((t8548_g))(l92430_PRE_GUESS_TAC))(l92448_GUESS_ORDERING_TAC)
            t92456_ar = (l92454_wtm, t92455_tp)
            l92457_wth = t9927_g(t92456_ar)
            t92451_tryr = t6468_g(l92457_wth, l92450_th)
        catch t92458_exn
            if !(t92458_exn isa MLException); rethrow(); end
            t92452_tryd = false
            if !t92452_tryd
                if ((t92458_exn) isa HolError)
                    t92451_tryr = l92450_th
                    t92452_tryd = true
                end
            end
            if !t92452_tryd; rethrow(); end
        end
    return t92451_tryr
end
    t92460_lv = (l92165_instantiate_casewise_recursion, l92255_pure_prove_recursive_function_exists, l92459_prove_general_recursive_function_exists)
    l92461_instantiate_casewise_recursion = getfield((t92460_lv), 1)
    l92462_pure_prove_recursive_function_exists = getfield((t92460_lv), 2)
    l92463_prove_general_recursive_function_exists = getfield((t92460_lv), 3)
    (l92461_instantiate_casewise_recursion, l92462_pure_prove_recursive_function_exists, l92463_prove_general_recursive_function_exists)
end
const t92464_g = getfield(t91536_initres, 1)
const t92465_g = getfield(t91536_initres, 2)
const t92466_g = getfield(t91536_initres, 3)
# source define.ml:960:2381158
const t92467_g = let
    l92505_close_definition_clauses = (t92468_a) -> begin
    @nospecialize t92468_a
        t92469_lv = ((t2146_g))(t92468_a)
        l92470_avs = getfield((t92469_lv), 1)
        l92471_bod = getfield((t92469_lv), 2)
        l92472_cjs = ((t2141_g))(l92471_bod)
        t92473_tryr = nothing
        try
            t92475_ar = ((t441_g))(rator)
            t92476_ar = (((t301_g))(t92475_ar))(t5818_g)
            t92477_ar = (((t301_g))(t92476_ar))(ml_snd)
            t92478_ar = (((t301_g))(t92477_ar))(t2146_g)
            t92473_tryr = (((t339_g))(t92478_ar))(l92472_cjs)
        catch t92479_exn
            if !(t92479_exn isa MLException); rethrow(); end
            t92474_tryd = false
            if !t92474_tryd
                if ((t92479_exn) isa HolError)
                    t92473_tryr = ml_failwith("close_definition_clauses: non-equation")
                    t92474_tryd = true
                end
            end
            if !t92474_tryd; rethrow(); end
        end
        l92480_fs = t92473_tryr
        t92481_ar = t918_g(l92480_fs)
        t92482_ar = ((t632_g))(t92481_ar)
        t92483_ifr = nothing
        if (ml_neq(t92482_ar, 1))
            t92483_ifr = ml_failwith("close_definition_clauses: defining multiple functions")
        else
            l92484_f = t325_g(l92480_fs)
            t92485_ifr = nothing
            if (t764_g(l92484_f, l92470_avs))
                t92485_ifr = ml_failwith("close_definition_clauses: fn quantified")
            else
                l92495_do_clause = (t92486_a) -> begin
    @nospecialize t92486_a
                    t92487_lv = ((t2146_g))(t92486_a)
                    l92488_lvs = getfield((t92487_lv), 1)
                    l92489_bod = getfield((t92487_lv), 2)
                    t92490_ar = ((t5818_g))(l92489_bod)
                    t92491_ar = frees(t92490_ar)
                    l92492_fvs = t796_g(t92491_ar, PCons(l92484_f, l92488_lvs))
                    t92493_ar = t6789_g((l92492_fvs, t92486_a))
                    t92494_ar = ASSUME(t92493_ar)
    return t6823_g(l92492_fvs, t92494_ar)
end
                l92496_ths = (((t339_g))(l92495_do_clause))(l92472_cjs)
                t92497_ar = (((t301_g))(t325_g))(hyp)
                l92498_ajs = (((t339_g))(t92497_ar))(l92496_ths)
                t92499_ar = ((t6506_g))(l92498_ajs)
                l92500_th = ASSUME(t92499_ar)
                t92501_ar = t476_g(t6508_g, l92496_ths)
                t92502_ar = ((t6609_g))(l92500_th)
                t92503_ar = t450_g(t6468_g, t92502_ar, t92501_ar)
                t92504_tp = t450_g(t6899_g, l92470_avs, t92503_ar)
                t92485_ifr = (l92484_f, t92504_tp)
            end
            t92483_ifr = t92485_ifr
        end
    return t92483_ifr
end
    l92527_type_instantiate_defining_const = (t92506_a) -> begin
    @nospecialize t92506_a
        l92507_cjs = ((t2141_g))(t92506_a)
        t92508_ar = ((t441_g))(rator)
        t92509_ar = (((t301_g))(t92508_ar))(t5818_g)
        t92510_ar = (((t301_g))(t92509_ar))(ml_snd)
        t92511_ar = (((t301_g))(t92510_ar))(t2146_g)
        l92512_fs = (((t339_g))(t92511_ar))(l92507_cjs)
        l92513_f = t325_g(l92512_fs)
        t92514_ar = is_const(l92513_f)
        t92515_ifr = nothing
        if (ml_not(t92514_ar))
            t92515_ifr = ml_failwith("not a constant")
        else
            l92516_fname = t2919_g(l92513_f)
            l92523_f_occurs = (((t2061_g))((t92517_a) -> begin
    @nospecialize t92517_a
                t92518_bl = is_const(t92517_a)
                t92519_br = false
                if t92518_bl
                    t92520_ar = t2919_g(t92517_a)
                    t92521_bl = ml_eq(t92520_ar, l92516_fname)
                    t92522_br = false
                    if t92521_bl
                        t92522_br = ml_neq(t92517_a, l92513_f)
                    end
                    t92519_br = t92522_br
                end
    return t92519_br
end))(t92506_a)
            t92515_ifr = t450_g((t92524_a) -> begin
    @nospecialize t92524_a
                return (t92525_a) -> begin
    @nospecialize t92525_a
                    t92526_ar = ((((t7544_g))(NIL))(t92524_a))(l92513_f)
    return (((t7366_g))(t92526_ar))(t92525_a)
end
end, l92523_f_occurs, t92506_a)
        end
    return t92515_ifr
end
    (t92528_a) -> begin
    @nospecialize t92528_a
        t92529_ar = ((t2146_g))(t92528_a)
        l92530_tm_ = ml_snd(t92529_ar)
        t92531_tryr = nothing
        try
            l92533_tm_ = ((l92527_type_instantiate_defining_const))(l92530_tm_)
            t92534_ar = ml_deref(t41121_g)
            t92537_lv = t695_g((t92535_a) -> begin
    @nospecialize t92535_a
                t92536_tp = ((((t8158_g))(t282_g))(t92535_a))(l92533_tm_)
    return (t92535_a, t92536_tp)
end, t92534_ar)
            l92538_th = getfield((t92537_lv), 1)
            l92539_th_ = getfield((t92537_lv), 2)
            t92540_ar = concl(l92538_th)
            t92541_ar = (((t8158_g))(t282_g))(l92539_th_)
            t92542_ifr = nothing
            if (t416_g(t92541_ar, t92540_ar))
                t92543_disc = t1007_g(true, "Benign redefinition")
                t92542_ifr = l92539_th_
            else
                t92542_ifr = ml_failwith("")
            end
            t92531_tryr = t92542_ifr
        catch t92544_exn
            if !(t92544_exn isa MLException); rethrow(); end
            t92532_tryd = false
            if !t92532_tryd
                if ((t92544_exn) isa HolError)
                    t92545_lv = ((l92505_close_definition_clauses))(t92528_a)
                    l92546_f = getfield((t92545_lv), 1)
                    l92547_th = getfield((t92545_lv), 2)
                    t92548_ar = is_var(l92546_f)
                    t92549_ifr = nothing
                    if (ml_not(t92548_ar))
                        t92550_ar = ((t4041_g))(l92546_f)
                        t92551_ar = ml_string_concat(t92550_ar, "' is already defined")
                        t92552_ar = ml_string_concat("define: '", t92551_ar)
                        t92549_ifr = ml_failwith(t92552_ar)
                    else
                        t92553_ar = hyp(l92547_th)
                        t92554_tp = t325_g(t92553_ar)
                        t92555_ar = (l92546_f, t92554_tp)
                        l92556_etm = ((t6931_g))(t92555_ar)
                        l92557_th1 = ((t92466_g))(l92556_etm)
                        t92558_ar = dest_var(l92546_f)
                        t92559_c = ml_fst(t92558_ar)
                        t92560_ar = PCons(t92559_c, NIL)
                        l92561_th2 = (((t43363_g))(t92560_ar))(l92557_th1)
                        t92562_ar = dest_var(l92546_f)
                        l92563_g = t1981_g(t92562_ar)
                        t92564_ar = INST(PCons((l92563_g, l92546_f), NIL), l92547_th)
                        l92565_th3 = t6468_g(l92561_th2, t92564_ar)
                        t92566_c = ml_deref(t41121_g)
                        t92567_ar = PCons(l92565_th3, t92566_c)
                        t92568_disc = ml_assign!(t41121_g, t92567_ar)
                        t92549_ifr = l92565_th3
                    end
                    t92531_tryr = t92549_ifr
                    t92532_tryd = true
                end
            end
            if !t92532_tryd; rethrow(); end
        end
    return t92531_tryr
end
end
# source define.ml:1033:2384515
