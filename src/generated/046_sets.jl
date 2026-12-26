# Generated from HOL Light source `sets.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source sets.ml:18:1953198
const t75965_evalres = let
    t75966_d = ((t2905_g))(("IN", (11, "right")))
    nothing
end
# source sets.ml:19:1953234
const t75967_evalres = let
    t75968_d = ((t2905_g))(("SUBSET", (12, "right")))
    nothing
end
# source sets.ml:20:1953274
const t75969_evalres = let
    t75970_d = ((t2905_g))(("PSUBSET", (12, "right")))
    nothing
end
# source sets.ml:21:1953315
const t75971_evalres = let
    t75972_d = ((t2905_g))(("INTER", (20, "right")))
    nothing
end
# source sets.ml:22:1953354
const t75973_evalres = let
    t75974_d = ((t2905_g))(("UNION", (16, "right")))
    nothing
end
# source sets.ml:23:1953393
const t75975_evalres = let
    t75976_d = ((t2905_g))(("DIFF", (18, "left")))
    nothing
end
# source sets.ml:24:1953430
const t75977_evalres = let
    t75978_d = ((t2905_g))(("INSERT", (21, "right")))
    nothing
end
# source sets.ml:25:1953470
const t75979_evalres = let
    t75980_d = ((t2905_g))(("DELETE", (21, "left")))
    nothing
end
# source sets.ml:27:1953510
const t75981_evalres = let
    t75982_d = ((t2905_g))(("HAS_SIZE", (12, "right")))
    nothing
end
# source sets.ml:28:1953552
const t75983_evalres = let
    t75984_d = ((t2905_g))(("<=_c", (12, "right")))
    nothing
end
# source sets.ml:29:1953590
const t75985_evalres = let
    t75986_d = ((t2905_g))(("<_c", (12, "right")))
    nothing
end
# source sets.ml:30:1953627
const t75987_evalres = let
    t75988_d = ((t2905_g))((">=_c", (12, "right")))
    nothing
end
# source sets.ml:31:1953665
const t75989_evalres = let
    t75990_d = ((t2905_g))((">_c", (12, "right")))
    nothing
end
# source sets.ml:32:1953702
const t75991_evalres = let
    t75992_d = ((t2905_g))(("=_c", (12, "right")))
    nothing
end
# source sets.ml:38:1953981
const t75993_g = let
    t75994_ar = t5809_g("!P:A->bool. !x. x IN P <=> P x")
    ((t41122_g))(t75994_ar)
end
# source sets.ml:45:1954284
const t75995_g = let
    t75996_tp = t11320_g(PCons(t75993_g, PCons(t13527_g, NIL)))
    t75997_tp = t5809_g("!s t. (s = t) <=> !x:A. x IN s <=> x IN t")
    t75998_ar = (t75997_tp, t75996_tp)
    t9927_g(t75998_ar)
end
# source sets.ml:53:1954628
const t75999_g = let
    t76000_ar = t5809_g("GSPEC (p:A->bool) = p")
    ((t41122_g))(t76000_ar)
end
# source sets.ml:56:1954684
const t76001_g = let
    t76002_ar = t5809_g("SETSPEC (v:A) P t <=> P /\\ (v = t)")
    ((t41122_g))(t76002_ar)
end
# source sets.ml:63:1954996
const t76003_g = let
    t76004_ar = t17435_g(NIL)
    t76005_ar = t11320_g(PCons(t76001_g, NIL))
    t76006_ar = t11320_g(PCons(t13527_g, NIL))
    t76007_ar = (((t8548_g))(t8963_g))(t76006_ar)
    t76008_ar = t8572_g(t76007_ar)
    t76009_ar = t11320_g(PCons(t75993_g, PCons(t75999_g, NIL)))
    t76010_ar = ((t8574_g))(t9550_g)
    t76011_ar = (((t8548_g))(t76010_ar))(t76009_ar)
    t76012_ar = (((t8548_g))(t76011_ar))(t76008_ar)
    t76013_ar = (((t8548_g))(t76012_ar))(t76005_ar)
    t76014_tp = (((t8548_g))(t76013_ar))(t76004_ar)
    t76015_tp = t5809_g("(!P x:A. x IN GSPEC (\\v. P (SETSPEC v)) <=> P (\\p t. p /\\ (x = t))) /\\\n   (!p x:A. x IN GSPEC (\\v. ?y. SETSPEC v (p y) y) <=> p x) /\\\n   (!P x:A. GSPEC (\\v. P (SETSPEC v)) x <=> P (\\p t. p /\\ (x = t))) /\\\n   (!p x:A. GSPEC (\\v. ?y. SETSPEC v (p y) y) x <=> p x) /\\\n   (!p x:A. x IN (\\y. p y) <=> p x)")
    t76016_ar = (t76015_tp, t76014_tp)
    t9927_g(t76016_ar)
end
# source sets.ml:77:1955716
const t76017_g = let
    t76018_ar = t5809_g("EMPTY = (\\x:A. F)")
    ((t41122_g))(t76018_ar)
end
# source sets.ml:80:1955768
const t76019_g = let
    t76020_ar = t5809_g("x INSERT s = \\y:A. y IN s \\/ (y = x)")
    ((t41122_g))(t76020_ar)
end
# source sets.ml:87:1956085
const t76021_g = let
    t76022_ar = t5809_g("UNIV = (\\x:A. T)")
    ((t41122_g))(t76022_ar)
end
# source sets.ml:90:1956135
const t76023_g = let
    t76024_ar = t5809_g("s UNION t = {x:A | x IN s \\/ x IN t}")
    ((t41122_g))(t76024_ar)
end
# source sets.ml:93:1956206
const t76025_g = let
    t76026_ar = t5809_g("UNIONS s = {x:A | ?u. u IN s /\\ x IN u}")
    ((t41122_g))(t76026_ar)
end
# source sets.ml:96:1956281
const t76027_g = let
    t76028_ar = t5809_g("s INTER t = {x:A | x IN s /\\ x IN t}")
    ((t41122_g))(t76028_ar)
end
# source sets.ml:99:1956352
const t76029_g = let
    t76030_ar = t5809_g("INTERS s = {x:A | !u. u IN s ==> x IN u}")
    ((t41122_g))(t76030_ar)
end
# source sets.ml:102:1956428
const t76031_g = let
    t76032_ar = t5809_g("s DIFF t =  {x:A | x IN s /\\ ~(x IN t)}")
    ((t41122_g))(t76032_ar)
end
# source sets.ml:105:1956501
const t76033_g = let
    t76034_tp = t11320_g(PCons(t75995_g, PCons(t76019_g, PCons(t76003_g, NIL))))
    t76035_tp = t5809_g("x INSERT s = {y:A | y IN s \\/ (y = x)}")
    t76036_ar = (t76035_tp, t76034_tp)
    t9927_g(t76036_ar)
end
# source sets.ml:109:1956618
const t76037_g = let
    t76038_ar = t5809_g("s DELETE x = {y:A | y IN s /\\ ~(y = x)}")
    ((t41122_g))(t76038_ar)
end
# source sets.ml:116:1956934
const t76039_g = let
    t76040_ar = t5809_g("s SUBSET t <=> !x:A. x IN s ==> x IN t")
    ((t41122_g))(t76040_ar)
end
# source sets.ml:119:1957008
const t76041_g = let
    t76042_ar = t5809_g("(s:A->bool) PSUBSET t <=> s SUBSET t /\\ ~(s = t)")
    ((t41122_g))(t76042_ar)
end
# source sets.ml:122:1957093
const t76043_g = let
    t76044_ar = t5809_g("DISJOINT (s:A->bool) t <=> (s INTER t = EMPTY)")
    ((t41122_g))(t76044_ar)
end
# source sets.ml:125:1957177
const t76045_g = let
    t76046_ar = t5809_g("SING s = ?x:A. s = {x}")
    ((t41122_g))(t76046_ar)
end
# source sets.ml:132:1957474
const t76047_initres = let
    t76048_ar = t5809_g("FINITE (EMPTY:A->bool) /\\\n     !(x:A) s. FINITE s ==> FINITE (x INSERT s)")
    t76049_lv = ((t13173_g))(t76048_ar)
    l76050_FINITE_RULES = getfield((t76049_lv), 1)
    l76051_FINITE_INDUCT = getfield((t76049_lv), 2)
    l76052_FINITE_CASES = getfield((t76049_lv), 3)
    (l76050_FINITE_RULES, l76051_FINITE_INDUCT, l76052_FINITE_CASES)
end
const t76053_g = getfield(t76047_initres, 1)
const t76054_g = getfield(t76047_initres, 2)
const t76055_g = getfield(t76047_initres, 3)
# source sets.ml:137:1957630
const t76056_g = let
    t76057_ar = t5809_g("INFINITE (s:A->bool) <=> ~(FINITE s)")
    ((t41122_g))(t76057_ar)
end
# source sets.ml:144:1957945
const t76058_g = let
    t76059_ar = t5809_g("IMAGE (f:A->B) s = { y | ?x. x IN s /\\ (y = f x)}")
    ((t41122_g))(t76059_ar)
end
# source sets.ml:147:1958029
const t76060_g = let
    t76061_ar = t5809_g("INJ (f:A->B) s t <=>\n     (!x. x IN s ==> (f x) IN t) /\\\n     (!x y. x IN s /\\ y IN s /\\ (f x = f y) ==> (x = y))")
    ((t41122_g))(t76061_ar)
end
# source sets.ml:152:1958175
const t76062_g = let
    t76063_ar = t5809_g("SURJ (f:A->B) s t <=>\n     (!x. x IN s ==> (f x) IN t) /\\\n     (!x. (x IN t) ==> ?y. y IN s /\\ (f y = x))")
    ((t41122_g))(t76063_ar)
end
# source sets.ml:157:1958314
const t76064_g = let
    t76065_ar = t5809_g("BIJ (f:A->B) s t <=> INJ f s t /\\ SURJ f s t")
    ((t41122_g))(t76065_ar)
end
# source sets.ml:164:1958632
const t76066_g = let
    t76067_ar = t5809_g("CHOICE s = @x:A. x IN s")
    ((t41122_g))(t76067_ar)
end
# source sets.ml:167:1958691
const t76068_g = let
    t76069_ar = t5809_g("REST (s:A->bool) = s DELETE (CHOICE s)")
    ((t41122_g))(t76069_ar)
end
# source sets.ml:174:1959004
const t76070_g = let
    t76071_tp = t11320_g(PCons(t75993_g, PCons(t76017_g, NIL)))
    t76072_tp = t5809_g("!x:A. ~(x IN EMPTY)")
    t76073_ar = (t76072_tp, t76071_tp)
    t9927_g(t76073_ar)
end
# source sets.ml:178:1959083
const t76074_g = let
    t76075_tp = t11320_g(PCons(t76021_g, PCons(t75993_g, NIL)))
    t76076_tp = t5809_g("!x:A. x IN UNIV")
    t76077_ar = (t76076_tp, t76075_tp)
    t9927_g(t76077_ar)
end
# source sets.ml:182:1959152
const t76078_g = let
    t76079_tp = t11320_g(PCons(t76003_g, PCons(t76023_g, NIL)))
    t76080_tp = t5809_g("!s t (x:A). x IN (s UNION t) <=> x IN s \\/ x IN t")
    t76081_ar = (t76080_tp, t76079_tp)
    t9927_g(t76081_ar)
end
# source sets.ml:186:1959266
const t76082_g = let
    t76083_tp = t11320_g(PCons(t76003_g, PCons(t76025_g, NIL)))
    t76084_tp = t5809_g("!s (x:A). x IN (UNIONS s) <=> ?t. t IN s /\\ x IN t")
    t76085_ar = (t76084_tp, t76083_tp)
    t9927_g(t76085_ar)
end
# source sets.ml:190:1959383
const t76086_g = let
    t76087_tp = t11320_g(PCons(t76003_g, PCons(t76027_g, NIL)))
    t76088_tp = t5809_g("!s t (x:A). x IN (s INTER t) <=> x IN s /\\ x IN t")
    t76089_ar = (t76088_tp, t76087_tp)
    t9927_g(t76089_ar)
end
# source sets.ml:194:1959497
const t76090_g = let
    t76091_tp = t11320_g(PCons(t76003_g, PCons(t76029_g, NIL)))
    t76092_tp = t5809_g("!s (x:A). x IN (INTERS s) <=> !t. t IN s ==> x IN t")
    t76093_ar = (t76092_tp, t76091_tp)
    t9927_g(t76093_ar)
end
# source sets.ml:198:1959615
const t76094_g = let
    t76095_tp = t11320_g(PCons(t76003_g, PCons(t76031_g, NIL)))
    t76096_tp = t5809_g("!(s:A->bool) t x. x IN (s DIFF t) <=> x IN s /\\ ~(x IN t)")
    t76097_ar = (t76096_tp, t76095_tp)
    t9927_g(t76097_ar)
end
# source sets.ml:202:1959735
const t76098_g = let
    t76099_ar = t11320_g(PCons(t76003_g, PCons(t76033_g, NIL)))
    t76100_ar = t11326_g(PCons(t11511_g, NIL))
    t76101_tp = (((t8548_g))(t76100_ar))(t76099_ar)
    t76102_tp = t5809_g("!x:A. !y s. x IN (y INSERT s) <=> (x = y) \\/ x IN s")
    t76103_ar = (t76102_tp, t76101_tp)
    t9927_g(t76103_ar)
end
# source sets.ml:206:1959885
const t76104_g = let
    t76105_tp = t11320_g(PCons(t76003_g, PCons(t76037_g, NIL)))
    t76106_tp = t5809_g("!s. !x:A. !y. x IN (s DELETE y) <=> x IN s /\\ ~(x = y)")
    t76107_ar = (t76106_tp, t76105_tp)
    t9927_g(t76107_ar)
end
# source sets.ml:215:1960327
const t76108_evalres = let
    t76109_d = t39141_g(PCons(t76003_g, NIL))
    nothing
end
# source sets.ml:217:1960364
const t76110_evalres = let
    t76111_d = t40557_g(PCons(t75995_g, PCons(t76039_g, PCons(t76070_g, PCons(t76074_g, PCons(t76098_g, PCons(t76104_g, PCons(t76078_g, PCons(t76086_g, PCons(t76094_g, NIL))))))))))
    nothing
end
# source sets.ml:221:1960482
const t76112_g = let
    t76113_tp = t11320_g(PCons(t76098_g, PCons(t76070_g, NIL)))
    t76114_tp = t5809_g("!x y. x IN {y:A} <=> (x = y)")
    t76115_ar = (t76114_tp, t76113_tp)
    t9927_g(t76115_ar)
end
# source sets.ml:225:1960579
const t76116_g = let
    t76117_ar = t11320_g(PCons(t76003_g, PCons(t76058_g, NIL)))
    t76118_ar = t11326_g(PCons(t11502_g, NIL))
    t76119_tp = (((t8548_g))(t76118_ar))(t76117_ar)
    t76120_tp = t5809_g("!y:B. !s f. (y IN (IMAGE f s)) <=> ?x:A. (y = f x) /\\ x IN s")
    t76121_ar = (t76120_tp, t76119_tp)
    t9927_g(t76121_ar)
end
# source sets.ml:229:1960736
const t76122_g = let
    t76123_tp = t11320_g(PCons(t76068_g, PCons(t76104_g, NIL)))
    t76124_tp = t5809_g("!x:A. !s. x IN (REST s) <=> x IN s /\\ ~(x = CHOICE s)")
    t76125_ar = (t76124_tp, t76123_tp)
    t9927_g(t76125_ar)
end
# source sets.ml:233:1960850
const t76126_g = let
    t76127_ar = t17435_g(NIL)
    t76128_ar = t11320_g(PCons(t76098_g, NIL))
    t76129_tp = (((t8548_g))(t76128_ar))(t76127_ar)
    t76130_tp = t5809_g("!P a s. (!x:A. x IN (a INSERT s) ==> P x) <=> P a /\\ (!x. x IN s ==> P x)")
    t76131_ar = (t76130_tp, t76129_tp)
    t9927_g(t76131_ar)
end
# source sets.ml:237:1961004
const t76132_g = let
    t76133_ar = t17435_g(NIL)
    t76134_ar = t11320_g(PCons(t76098_g, NIL))
    t76135_tp = (((t8548_g))(t76134_ar))(t76133_ar)
    t76136_tp = t5809_g("!P a s. (?x:A. x IN (a INSERT s) /\\ P x) <=> P a \\/ ?x. x IN s /\\ P x")
    t76137_ar = (t76136_tp, t76135_tp)
    t9927_g(t76137_ar)
end
# source sets.ml:241:1961154
const t76138_g = let
    t76139_ar = t17435_g(NIL)
    t76140_ar = t11320_g(PCons(t76078_g, NIL))
    t76141_tp = (((t8548_g))(t76140_ar))(t76139_ar)
    t76142_tp = t5809_g("!P s t:A->bool.\n        (!x. x IN s UNION t ==> P x) <=>\n        (!x. x IN s ==> P x) /\\ (!x. x IN t ==> P x)")
    t76143_ar = (t76142_tp, t76141_tp)
    t9927_g(t76143_ar)
end
# source sets.ml:247:1961342
const t76144_g = let
    t76145_ar = t17435_g(NIL)
    t76146_ar = t11320_g(PCons(t76078_g, NIL))
    t76147_tp = (((t8548_g))(t76146_ar))(t76145_ar)
    t76148_tp = t5809_g("!P s t:A->bool.\n        (?x. x IN s UNION t /\\ P x) <=>\n        (?x. x IN s /\\ P x) \\/ (?x. x IN t /\\ P x)")
    t76149_ar = (t76148_tp, t76147_tp)
    t9927_g(t76149_ar)
end
# source sets.ml:253:1961527
const t76150_g = let
    t76151_ar = t17435_g(NIL)
    t76152_ar = t11320_g(PCons(t76116_g, NIL))
    t76153_tp = (((t8548_g))(t76152_ar))(t76151_ar)
    t76154_tp = t5809_g("!(f:A->B) s. (!y. y IN IMAGE f s ==> P y) <=> (!x. x IN s ==> P(f x))")
    t76155_ar = (t76154_tp, t76153_tp)
    t9927_g(t76155_ar)
end
# source sets.ml:257:1961675
const t76156_g = let
    t76157_ar = t17435_g(NIL)
    t76158_ar = t11320_g(PCons(t76116_g, NIL))
    t76159_tp = (((t8548_g))(t76158_ar))(t76157_ar)
    t76160_tp = t5809_g("!(f:A->B) s. (?y. y IN IMAGE f s /\\ P y) <=> ?x. x IN s /\\ P(f x)")
    t76161_ar = (t76160_tp, t76159_tp)
    t9927_g(t76161_ar)
end
# source sets.ml:261:1961819
const t76162_g = let
    t76163_ar = ((t40967_g))(NIL)
    t76164_ar = t11320_g(PCons(t75999_g, PCons(t76003_g, NIL)))
    t76165_tp = (((t8548_g))(t76164_ar))(t76163_ar)
    t76166_tp = t5809_g("(!P Q (f:A->B). (!z. z IN {f x | P x} ==> Q z) <=> (!x. P x ==> Q(f x))) /\\\n   (!P Q (f:A->B->C).\n        (!z. z IN {f x y | P x y} ==> Q z) <=>\n        (!x y. P x y ==> Q(f x y))) /\\\n   (!P Q (f:A->B->C->D).\n        (!z. z IN {f w x y | P w x y} ==> Q z) <=>\n        (!w x y. P w x y ==> Q(f w x y))) /\\\n   (!P Q (f:A->B->C->D->E).\n        (!z. z IN {f v w x y | P v w x y} ==> Q z) <=>\n        (!v w x y. P v w x y ==> Q(f v w x y)))")
    t76167_ar = (t76166_tp, t76165_tp)
    t9927_g(t76167_ar)
end
# source sets.ml:274:1962341
const t76168_g = let
    t76169_ar = ((t40967_g))(NIL)
    t76170_ar = t11320_g(PCons(t75999_g, PCons(t76003_g, NIL)))
    t76171_tp = (((t8548_g))(t76170_ar))(t76169_ar)
    t76172_tp = t5809_g("(!P Q (f:A->B). (?z. z IN {f x | P x} /\\ Q z) <=> (?x. P x /\\ Q(f x))) /\\\n   (!P Q (f:A->B->C).\n        (?z. z IN {f x y | P x y} /\\ Q z) <=>\n        (?x y. P x y /\\ Q(f x y))) /\\\n   (!P Q (f:A->B->C->D).\n        (?z. z IN {f w x y | P w x y} /\\ Q z) <=>\n        (?w x y. P w x y /\\ Q(f w x y))) /\\\n   (!P Q (f:A->B->C->D->E).\n        (?z. z IN {f v w x y | P v w x y} /\\ Q z) <=>\n        (?v w x y. P v w x y /\\ Q(f v w x y)))")
    t76173_ar = (t76172_tp, t76171_tp)
    t9927_g(t76173_ar)
end
# source sets.ml:287:1962855
const t76174_g = let
    t76175_ar = t17435_g(NIL)
    t76176_ar = t11320_g(PCons(t76082_g, PCons(t76116_g, PCons(t76003_g, NIL))))
    t76177_ar = t11311_g(t282_g, PCons(t75995_g, NIL))
    t76178_ar = ((t8574_g))(t9225_g)
    t76179_ar = (((t8548_g))(t76178_ar))(t76177_ar)
    t76180_ar = (((t8548_g))(t76179_ar))(t76176_ar)
    t76181_tp = (((t8548_g))(t76180_ar))(t76175_ar)
    t76182_tp = t5809_g("!(f:A->B->bool) s. UNIONS (IMAGE f s) = {y | ?x. x IN s /\\ y IN f x}")
    t76183_ar = (t76182_tp, t76181_tp)
    t9927_g(t76183_ar)
end
# source sets.ml:292:1963081
const t76184_g = let
    t76185_ar = t17435_g(NIL)
    t76186_ar = t11320_g(PCons(t76090_g, PCons(t76116_g, PCons(t76003_g, NIL))))
    t76187_ar = t11311_g(t282_g, PCons(t75995_g, NIL))
    t76188_ar = ((t8574_g))(t9225_g)
    t76189_ar = (((t8548_g))(t76188_ar))(t76187_ar)
    t76190_ar = (((t8548_g))(t76189_ar))(t76186_ar)
    t76191_tp = (((t8548_g))(t76190_ar))(t76185_ar)
    t76192_tp = t5809_g("!(f:A->B->bool) s. INTERS (IMAGE f s) = {y | !x. x IN s ==> y IN f x}")
    t76193_ar = (t76192_tp, t76191_tp)
    t9927_g(t76193_ar)
end
# source sets.ml:297:1963308
const t76194_g = let
    t76195_ar = t17435_g(NIL)
    t76196_ar = t11320_g(PCons(t76082_g, PCons(t76003_g, NIL)))
    t76197_ar = t11311_g(t282_g, PCons(t75995_g, NIL))
    t76198_ar = ((t8574_g))(t9550_g)
    t76199_ar = (((t8548_g))(t76198_ar))(t76197_ar)
    t76200_ar = (((t8548_g))(t76199_ar))(t76196_ar)
    t76201_tp = (((t8548_g))(t76200_ar))(t76195_ar)
    t76202_tp = t5809_g("(!P (f:A->B->bool).\n        UNIONS {f x | P x} = {a | ?x. P x /\\ a IN (f x)}) /\\\n   (!P (f:A->B->C->bool).\n        UNIONS {f x y | P x y} = {a | ?x y. P x y /\\ a IN (f x y)}) /\\\n   (!P (f:A->B->C->D->bool).\n        UNIONS {f x y z | P x y z} =\n        {a | ?x y z. P x y z /\\ a IN (f x y z)})")
    t76203_ar = (t76202_tp, t76201_tp)
    t9927_g(t76203_ar)
end
# source sets.ml:308:1963749
const t76204_g = let
    t76205_ar = t17435_g(NIL)
    t76206_ar = t11320_g(PCons(t76090_g, PCons(t76003_g, NIL)))
    t76207_ar = t11311_g(t282_g, PCons(t75995_g, NIL))
    t76208_ar = ((t8574_g))(t9550_g)
    t76209_ar = (((t8548_g))(t76208_ar))(t76207_ar)
    t76210_ar = (((t8548_g))(t76209_ar))(t76206_ar)
    t76211_tp = (((t8548_g))(t76210_ar))(t76205_ar)
    t76212_tp = t5809_g("(!P (f:A->B->bool).\n        INTERS {f x | P x} = {a | !x. P x ==> a IN (f x)}) /\\\n   (!P (f:A->B->C->bool).\n        INTERS {f x y | P x y} = {a | !x y. P x y ==> a IN (f x y)}) /\\\n   (!P (f:A->B->C->D->bool).\n        INTERS {f x y z | P x y z} =\n        {a | !x y z. P x y z ==> a IN (f x y z)})")
    t76213_ar = (t76212_tp, t76211_tp)
    t9927_g(t76213_ar)
end
# source sets.ml:323:1964434
const t76214_g = let
    t76215_tp = t11320_g(PCons(t76066_g, PCons(t75995_g, PCons(t76070_g, PCons(t13844_g, PCons(t13550_g, NIL))))))
    t76216_tp = t5809_g("!s:A->bool. ~(s = EMPTY) ==> (CHOICE s) IN s")
    t76217_ar = (t76216_tp, t76215_tp)
    t9927_g(t76217_ar)
end
# source sets.ml:334:1965067
const t76218_g = let
    t76219_ar = t11253_g(PCons(t76070_g, PCons(t76074_g, PCons(t76078_g, PCons(t76086_g, PCons(t76094_g, PCons(t76098_g, PCons(t76104_g, PCons(t76122_g, PCons(t76090_g, PCons(t76082_g, PCons(t76116_g, PCons(t76003_g, PCons(t75993_g, NIL))))))))))))))
    t76220_ar = t11253_g(PCons(t75995_g, PCons(t76039_g, PCons(t76041_g, PCons(t76043_g, PCons(t76045_g, PCons(t76064_g, PCons(t76060_g, PCons(t76062_g, NIL)))))))))
    t76221_ar = t11253_g(PCons(t76184_g, PCons(t76204_g, PCons(t76174_g, PCons(t76194_g, NIL)))))
    t76222_ar = (((t5919_g))(t76221_ar))(t76220_ar)
    l76223_PRESET_CONV = (((t5919_g))(t76222_ar))(t76219_ar)
    l76228_SMT_QUICK_TAC = (t76224_a) -> begin
    @nospecialize t76224_a
        l76225_asl = getfield((t76224_a), 1)
        l76226_w = getfield((t76224_a), 2)
        t76227_ar = ((((t40835_g))(300))(NIL))(l76226_w)
    return (((t8859_g))(t76227_ar))((l76225_asl, l76226_w))
end
    (t76229_a) -> begin
    @nospecialize t76229_a
        t76230_ar = t17435_g(NIL)
        t76231_ar = (((t8551_g))(l76228_SMT_QUICK_TAC))(t76230_ar)
        t76232_ar = t11320_g(PCons(t75993_g, NIL))
        t76235_ar = t640_g((t76233_a) -> begin
    @nospecialize t76233_a
            t76234_ar = t6333_g(l76223_PRESET_CONV, t76233_a)
    return ml_eq(t76234_ar, t6480_g)
end, t76229_a)
        t76236_ar = t8592_g(t9046_g, t76235_ar)
        t76237_ar = ((t8871_g))(l76223_PRESET_CONV)
        t76238_ar = ((t8710_g))(t9046_g)
        t76239_ar = (((t8548_g))(t14101_g))(t76238_ar)
        t76240_ar = ((t8574_g))(t76239_ar)
        t76241_ar = ((t284_g))(t8567_g)
        t76242_ar = ((t8728_g))(t76241_ar)
        t76243_ar = t8592_g(t9046_g, t76229_a)
        t76244_ar = (((t8548_g))(t76243_ar))(t76242_ar)
        t76245_ar = (((t8548_g))(t76244_ar))(t76240_ar)
        t76246_ar = (((t8548_g))(t76245_ar))(t76237_ar)
        t76247_ar = (((t8548_g))(t76246_ar))(t76236_ar)
        t76248_ar = (((t8548_g))(t76247_ar))(t76232_ar)
    return (((t8548_g))(t76248_ar))(t76231_ar)
end
end
# source sets.ml:350:1965843
function t76249_g(t76250_a)
    @nospecialize t76250_a
    t76251_tp = ((t76218_g))(NIL)
    t76252_ar = (t76250_a, t76251_tp)
    return t9927_g(t76252_ar)
end
# source sets.ml:356:1966125
const t76253_g = let
    t76254_tp = ((t76218_g))(NIL)
    t76255_tp = t5809_g("!s:A->bool. !t. ~(s = t) <=> ?x. x IN t <=> ~(x IN s)")
    t76256_ar = (t76255_tp, t76254_tp)
    t9927_g(t76256_ar)
end
# source sets.ml:360:1966227
const t76257_g = let
    t76258_ar = (((t8824_g))(t76218_g))(NIL)
    t76259_ar = ((t8574_g))(t9225_g)
    t76260_ar = (((t8548_g))(t76259_ar))(t14101_g)
    t76261_tp = (((t8548_g))(t76260_ar))(t76258_ar)
    t76262_tp = t5809_g("!P s a:A.\n        {x | x IN a INSERT s /\\ P x} =\n        if P a then a INSERT {x | x IN s /\\ P x} else {x | x IN s /\\ P x}")
    t76263_ar = (t76262_tp, t76261_tp)
    t9927_g(t76263_ar)
end
# source sets.ml:366:1966443
const t76264_g = let
    t76265_tp = ((t76218_g))(PCons(t14289_g, NIL))
    t76266_tp = t5809_g("(:1) = {one}")
    t76267_ar = (t76266_tp, t76265_tp)
    t9927_g(t76267_ar)
end
# source sets.ml:374:1966740
const t76268_g = let
    t76269_tp = ((t76218_g))(NIL)
    t76270_tp = t5809_g("!s:A->bool. (?x. x IN s) <=> ~(s = EMPTY)")
    t76271_ar = (t76270_tp, t76269_tp)
    t9927_g(t76271_ar)
end
# source sets.ml:382:1967073
const t76272_g = let
    t76273_tp = ((t76218_g))(NIL)
    t76274_tp = t5809_g("~(UNIV:A->bool = EMPTY)")
    t76275_ar = (t76274_tp, t76273_tp)
    t9927_g(t76275_ar)
end
# source sets.ml:386:1967145
const t76276_g = let
    t76277_tp = ((t76218_g))(NIL)
    t76278_tp = t5809_g("~(EMPTY:A->bool = UNIV)")
    t76279_ar = (t76278_tp, t76277_tp)
    t9927_g(t76279_ar)
end
# source sets.ml:390:1967217
const t76280_g = let
    t76281_tp = ((t76218_g))(NIL)
    t76282_tp = t5809_g("(!x:A. x IN s) <=> (s = UNIV)")
    t76283_ar = (t76282_tp, t76281_tp)
    t9927_g(t76283_ar)
end
# source sets.ml:398:1967529
const t76284_g = let
    t76285_tp = ((t76218_g))(NIL)
    t76286_tp = t5809_g("!(s:A->bool) t u. s SUBSET t /\\ t SUBSET u ==> s SUBSET u")
    t76287_ar = (t76286_tp, t76285_tp)
    t9927_g(t76287_ar)
end
# source sets.ml:402:1967633
const t76288_g = let
    t76289_tp = ((t76218_g))(NIL)
    t76290_tp = t5809_g("!s:A->bool. s SUBSET s")
    t76291_ar = (t76290_tp, t76289_tp)
    t9927_g(t76291_ar)
end
# source sets.ml:406:1967701
const t76292_g = let
    t76293_tp = ((t76218_g))(NIL)
    t76294_tp = t5809_g("!(s:A->bool) t. s SUBSET t /\\ t SUBSET s ==> s = t")
    t76295_ar = (t76294_tp, t76293_tp)
    t9927_g(t76295_ar)
end
# source sets.ml:410:1967800
const t76296_g = let
    t76297_tp = ((t76218_g))(NIL)
    t76298_tp = t5809_g("!(s:A->bool) t. s SUBSET t /\\ t SUBSET s <=> s = t")
    t76299_ar = (t76298_tp, t76297_tp)
    t9927_g(t76299_ar)
end
# source sets.ml:414:1967902
const t76300_g = let
    t76301_tp = ((t76218_g))(NIL)
    t76302_tp = t5809_g("!s:A->bool. EMPTY SUBSET s")
    t76303_ar = (t76302_tp, t76301_tp)
    t9927_g(t76303_ar)
end
# source sets.ml:418:1967975
const t76304_g = let
    t76305_tp = ((t76218_g))(NIL)
    t76306_tp = t5809_g("!s:A->bool. s SUBSET EMPTY <=> (s = EMPTY)")
    t76307_ar = (t76306_tp, t76305_tp)
    t9927_g(t76307_ar)
end
# source sets.ml:422:1968064
const t76308_g = let
    t76309_tp = ((t76218_g))(NIL)
    t76310_tp = t5809_g("!s:A->bool. s SUBSET UNIV")
    t76311_ar = (t76310_tp, t76309_tp)
    t9927_g(t76311_ar)
end
# source sets.ml:426:1968135
const t76312_g = let
    t76313_tp = ((t76218_g))(NIL)
    t76314_tp = t5809_g("!s:A->bool. UNIV SUBSET s <=> (s = UNIV)")
    t76315_ar = (t76314_tp, t76313_tp)
    t9927_g(t76315_ar)
end
# source sets.ml:430:1968221
const t76316_g = let
    t76317_tp = ((t76218_g))(NIL)
    t76318_tp = t5809_g("!s x:A. {x} SUBSET s <=> x IN s")
    t76319_ar = (t76318_tp, t76317_tp)
    t9927_g(t76319_ar)
end
# source sets.ml:434:1968298
const t76320_g = let
    t76321_tp = t11388_g(PCons(t76039_g, PCons(t76003_g, NIL)))
    t76322_tp = t5809_g("!s P. {x:A | x IN s /\\ P x} SUBSET s")
    t76323_ar = (t76322_tp, t76321_tp)
    t9927_g(t76323_ar)
end
# source sets.ml:442:1968645
const t76324_g = let
    t76325_tp = ((t76218_g))(NIL)
    t76326_tp = t5809_g("!(s:A->bool) t u. s PSUBSET t /\\ t PSUBSET u ==> s PSUBSET u")
    t76327_ar = (t76326_tp, t76325_tp)
    t9927_g(t76327_ar)
end
# source sets.ml:446:1968753
const t76328_g = let
    t76329_tp = ((t76218_g))(NIL)
    t76330_tp = t5809_g("!(s:A->bool) t u. s PSUBSET t /\\ t SUBSET u ==> s PSUBSET u")
    t76331_ar = (t76330_tp, t76329_tp)
    t9927_g(t76331_ar)
end
# source sets.ml:450:1968867
const t76332_g = let
    t76333_tp = ((t76218_g))(NIL)
    t76334_tp = t5809_g("!(s:A->bool) t u. s SUBSET t /\\ t PSUBSET u ==> s PSUBSET u")
    t76335_ar = (t76334_tp, t76333_tp)
    t9927_g(t76335_ar)
end
# source sets.ml:454:1968981
const t76336_g = let
    t76337_tp = ((t76218_g))(NIL)
    t76338_tp = t5809_g("!s:A->bool. ~(s PSUBSET s)")
    t76339_ar = (t76338_tp, t76337_tp)
    t9927_g(t76339_ar)
end
# source sets.ml:458:1969056
const t76340_g = let
    t76341_tp = ((t76218_g))(NIL)
    t76342_tp = t5809_g("!s:A->bool. ~(s PSUBSET EMPTY)")
    t76343_ar = (t76342_tp, t76341_tp)
    t9927_g(t76343_ar)
end
# source sets.ml:462:1969138
const t76344_g = let
    t76345_tp = ((t76218_g))(NIL)
    t76346_tp = t5809_g("!s:A->bool. ~(UNIV PSUBSET s)")
    t76347_ar = (t76346_tp, t76345_tp)
    t9927_g(t76347_ar)
end
# source sets.ml:466:1969218
const t76348_g = let
    t76349_tp = ((t76218_g))(NIL)
    t76350_tp = t5809_g("!s:A->bool. s PSUBSET UNIV <=> ?x. ~(x IN s)")
    t76351_ar = (t76350_tp, t76349_tp)
    t9927_g(t76351_ar)
end
# source sets.ml:470:1969309
const t76352_g = let
    t76353_ar = ((t76218_g))(NIL)
    t76354_ar = t11320_g(PCons(t76041_g, NIL))
    t76355_tp = (((t8548_g))(t76354_ar))(t76353_ar)
    t76356_tp = t5809_g("!s t:A->bool. s PSUBSET t <=> s SUBSET t /\\ (?a. a IN t /\\ ~(a IN s))")
    t76357_ar = (t76356_tp, t76355_tp)
    t9927_g(t76357_ar)
end
# source sets.ml:478:1969691
const t76358_g = let
    t76359_tp = ((t76218_g))(NIL)
    t76360_tp = t5809_g("!(s:A->bool) t u. (s UNION t) UNION u = s UNION (t UNION u)")
    t76361_ar = (t76360_tp, t76359_tp)
    t9927_g(t76361_ar)
end
# source sets.ml:482:1969796
const t76362_g = let
    t76363_tp = ((t76218_g))(NIL)
    t76364_tp = t5809_g("!s:A->bool. s UNION s = s")
    t76365_ar = (t76364_tp, t76363_tp)
    t9927_g(t76365_ar)
end
# source sets.ml:486:1969869
const t76366_g = let
    t76367_tp = ((t76218_g))(NIL)
    t76368_tp = t5809_g("!(s:A->bool) t. s UNION t = t UNION s")
    t76369_ar = (t76368_tp, t76367_tp)
    t9927_g(t76369_ar)
end
# source sets.ml:490:1969951
const t76370_g = let
    t76371_tp = ((t76218_g))(NIL)
    t76372_tp = t5809_g("(!s:A->bool. !t. s SUBSET (s UNION t)) /\\\n   (!s:A->bool. !t. s SUBSET (t UNION s))")
    t76373_ar = (t76372_tp, t76371_tp)
    t9927_g(t76373_ar)
end
# source sets.ml:495:1970081
const t76374_g = let
    t76375_tp = ((t76218_g))(NIL)
    t76376_tp = t5809_g("!s:A->bool. !t. s SUBSET t <=> (s UNION t = t)")
    t76377_ar = (t76376_tp, t76375_tp)
    t9927_g(t76377_ar)
end
# source sets.ml:499:1970185
const t76378_g = let
    t76379_tp = ((t76218_g))(NIL)
    t76380_tp = t5809_g("(!s:A->bool. EMPTY UNION s = s) /\\\n   (!s:A->bool. s UNION EMPTY = s)")
    t76381_ar = (t76380_tp, t76379_tp)
    t9927_g(t76381_ar)
end
# source sets.ml:504:1970300
const t76382_g = let
    t76383_tp = ((t76218_g))(NIL)
    t76384_tp = t5809_g("(!s:A->bool. UNIV UNION s = UNIV) /\\\n   (!s:A->bool. s UNION UNIV = UNIV)")
    t76385_ar = (t76384_tp, t76383_tp)
    t9927_g(t76385_ar)
end
# source sets.ml:509:1970418
const t76386_g = let
    t76387_tp = ((t76218_g))(NIL)
    t76388_tp = t5809_g("!s:A->bool. !t. (s UNION t = EMPTY) <=> (s = EMPTY) /\\ (t = EMPTY)")
    t76389_ar = (t76388_tp, t76387_tp)
    t9927_g(t76389_ar)
end
# source sets.ml:513:1970530
const t76390_g = let
    t76391_tp = ((t76218_g))(NIL)
    t76392_tp = t5809_g("!s t u:A->bool. (s UNION t) SUBSET u <=> s SUBSET u /\\ t SUBSET u")
    t76393_ar = (t76392_tp, t76391_tp)
    t9927_g(t76393_ar)
end
# source sets.ml:517:1970642
const t76394_g = let
    t76395_tp = ((t76218_g))(NIL)
    t76396_tp = t5809_g("!P s t:A->bool.\n        {x | x IN (s UNION t) /\\ P x} =\n        {x | x IN s /\\ P x} UNION {x | x IN t /\\ P x}")
    t76397_ar = (t76396_tp, t76395_tp)
    t9927_g(t76397_ar)
end
# source sets.ml:523:1970800
const t76398_g = let
    t76399_ar = (((t8824_g))(t76218_g))(NIL)
    t76400_ar = t9360_g(t11536_g)
    t76401_c = (((t8548_g))(t76400_ar))(t8963_g)
    t76402_c = PCons(t76401_c, NIL)
    t76403_ar = PCons(t8567_g, t76402_c)
    t76404_c = t5809_g("s INTER u:A->bool")
    t76405_c = PCons(t76404_c, NIL)
    t76406_c = t5809_g("s INTER t:A->bool")
    t76407_ar = PCons(t76406_c, t76405_c)
    t76408_ar = ((t6823_g))(t76407_ar)
    t76409_ar = (((t301_g))(t9046_g))(t76408_ar)
    t76410_ar = ((t8739_g))(t76409_ar)
    t76411_ar = t5809_g("s:A->bool")
    t76412_ar = ((t9222_g))(t76411_ar)
    t76413_ar = (((t8548_g))(t9020_g))(t76412_ar)
    t76414_ar = (((t8548_g))(t76413_ar))(t9020_g)
    t76415_ar = (((t8548_g))(t76414_ar))(t76410_ar)
    t76416_ar = (((t8548_g))(t76415_ar))(t9693_g)
    t76417_ar = (((t8549_g))(t76416_ar))(t76403_ar)
    t76418_c = (((t8548_g))(t76417_ar))(t76399_ar)
    t76419_c = PCons(t76418_c, NIL)
    t76420_ar = (((t8824_g))(t76218_g))(NIL)
    t76421_ar = t9571_g(t9360_g)
    t76422_ar = ((t8574_g))(t9550_g)
    t76423_ar = (((t8548_g))(t76422_ar))(t76421_ar)
    t76424_c = (((t8548_g))(t76423_ar))(t76420_ar)
    t76425_ar = PCons(t76424_c, t76419_c)
    t76426_ar = ((t8574_g))(t9225_g)
    t76427_ar = (((t8548_g))(t76426_ar))(t9062_g)
    t76428_tp = (((t8549_g))(t76427_ar))(t76425_ar)
    t76429_tp = t5809_g("!t u:A->bool.\n        (!s. s SUBSET t UNION u ==> P s) <=>\n        (!t' u'. t' SUBSET t /\\ u' SUBSET u ==> P(t' UNION u'))")
    t76430_ar = (t76429_tp, t76428_tp)
    t9927_g(t76430_ar)
end
# source sets.ml:534:1971304
const t76431_g = let
    t76432_ar = t17435_g(NIL)
    t76433_ar = t11320_g(PCons(t76398_g, NIL))
    t76434_ar = t5809_g("(?x. P x /\\ Q x) <=> ~(!x. P x ==> ~Q x)")
    t76435_c = t17440_g(NIL, t76434_ar)
    t76436_ar = PCons(t76435_c, NIL)
    t76437_ar = t11320_g(t76436_ar)
    t76438_ar = (((t8548_g))(t76437_ar))(t76433_ar)
    t76439_tp = (((t8548_g))(t76438_ar))(t76432_ar)
    t76440_tp = t5809_g("!t u:A->bool.\n        (?s. s SUBSET t UNION u /\\ P s) <=>\n        (?t' u'. t' SUBSET t /\\ u' SUBSET u /\\ P(t' UNION u'))")
    t76441_ar = (t76440_tp, t76439_tp)
    t9927_g(t76441_ar)
end
# source sets.ml:541:1971589
const t76442_g = let
    t76443_ar = t17435_g(PCons(t76378_g, NIL))
    t76444_ar = t5809_g("s SUBSET {a} <=> s = {} \\/ s = {a}")
    t76445_c = t76249_g(t76444_ar)
    t76446_c = PCons(t76445_c, NIL)
    t76447_ar = PCons(t76398_g, t76446_c)
    t76448_ar = t11320_g(t76447_ar)
    t76449_ar = t5809_g("a INSERT s = {a} UNION s")
    t76450_c = t76249_g(t76449_ar)
    t76451_ar = PCons(t76450_c, NIL)
    t76452_ar = t11326_g(t76451_ar)
    t76453_ar = ((t8574_g))(t9225_g)
    t76454_ar = (((t8548_g))(t76453_ar))(t76452_ar)
    t76455_ar = (((t8548_g))(t76454_ar))(t76448_ar)
    t76456_tp = (((t8548_g))(t76455_ar))(t76443_ar)
    t76457_tp = t5809_g("!a:A t. (!s. s SUBSET a INSERT t ==> P s) <=>\n           (!s. s SUBSET t ==> P s /\\ P (a INSERT s))")
    t76458_ar = (t76457_tp, t76456_tp)
    t9927_g(t76458_ar)
end
# source sets.ml:550:1971929
const t76459_g = let
    t76460_ar = t17435_g(NIL)
    t76461_ar = t11320_g(PCons(t76442_g, NIL))
    t76462_ar = t5809_g("(?x. P x /\\ Q x) <=> ~(!x. P x ==> ~Q x)")
    t76463_c = t17440_g(NIL, t76462_ar)
    t76464_ar = PCons(t76463_c, NIL)
    t76465_ar = t11320_g(t76464_ar)
    t76466_ar = (((t8548_g))(t76465_ar))(t76461_ar)
    t76467_tp = (((t8548_g))(t76466_ar))(t76460_ar)
    t76468_tp = t5809_g("!a:A t. (?s. s SUBSET a INSERT t /\\ P s) <=>\n           (?s. s SUBSET t /\\ (P s \\/ P (a INSERT s)))")
    t76469_ar = (t76468_tp, t76467_tp)
    t9927_g(t76469_ar)
end
# source sets.ml:560:1972436
const t76470_g = let
    t76471_tp = ((t76218_g))(NIL)
    t76472_tp = t5809_g("!(s:A->bool) t u. (s INTER t) INTER u = s INTER (t INTER u)")
    t76473_ar = (t76472_tp, t76471_tp)
    t9927_g(t76473_ar)
end
# source sets.ml:564:1972541
const t76474_g = let
    t76475_tp = ((t76218_g))(NIL)
    t76476_tp = t5809_g("!s:A->bool. s INTER s = s")
    t76477_ar = (t76476_tp, t76475_tp)
    t9927_g(t76477_ar)
end
# source sets.ml:568:1972614
const t76478_g = let
    t76479_tp = ((t76218_g))(NIL)
    t76480_tp = t5809_g("!(s:A->bool) t. s INTER t = t INTER s")
    t76481_ar = (t76480_tp, t76479_tp)
    t9927_g(t76481_ar)
end
# source sets.ml:572:1972696
const t76482_g = let
    t76483_tp = ((t76218_g))(NIL)
    t76484_tp = t5809_g("(!s:A->bool. !t. (s INTER t) SUBSET s) /\\\n   (!s:A->bool. !t. (t INTER s) SUBSET s)")
    t76485_ar = (t76484_tp, t76483_tp)
    t9927_g(t76485_ar)
end
# source sets.ml:577:1972826
const t76486_g = let
    t76487_tp = ((t76218_g))(NIL)
    t76488_tp = t5809_g("!s:A->bool. !t. s SUBSET t <=> (s INTER t = s)")
    t76489_ar = (t76488_tp, t76487_tp)
    t9927_g(t76489_ar)
end
# source sets.ml:581:1972930
const t76490_g = let
    t76491_tp = ((t76218_g))(NIL)
    t76492_tp = t5809_g("(!s:A->bool. EMPTY INTER s = EMPTY) /\\\n   (!s:A->bool. s INTER EMPTY = EMPTY)")
    t76493_ar = (t76492_tp, t76491_tp)
    t9927_g(t76493_ar)
end
# source sets.ml:586:1973053
const t76494_g = let
    t76495_tp = ((t76218_g))(NIL)
    t76496_tp = t5809_g("(!s:A->bool. UNIV INTER s = s) /\\\n   (!s:A->bool. s INTER UNIV = s)")
    t76497_ar = (t76496_tp, t76495_tp)
    t9927_g(t76497_ar)
end
# source sets.ml:591:1973165
const t76498_g = let
    t76499_tp = ((t76218_g))(NIL)
    t76500_tp = t5809_g("!s t u:A->bool. s SUBSET (t INTER u) <=> s SUBSET t /\\ s SUBSET u")
    t76501_ar = (t76500_tp, t76499_tp)
    t9927_g(t76501_ar)
end
# source sets.ml:595:1973277
const t76502_g = let
    t76503_tp = ((t76218_g))(NIL)
    t76504_tp = t5809_g("!P s (t:A->bool).\n        {x | x IN (s INTER t) /\\ P x} =\n        {x | x IN s /\\ P x} INTER {x | x IN t /\\ P x}")
    t76505_ar = (t76504_tp, t76503_tp)
    t9927_g(t76505_ar)
end
# source sets.ml:605:1973678
const t76506_g = let
    t76507_tp = ((t76218_g))(NIL)
    t76508_tp = t5809_g("!s:A->bool. !t u. s INTER (t UNION u) = (s INTER t) UNION (s INTER u)")
    t76509_ar = (t76508_tp, t76507_tp)
    t9927_g(t76509_ar)
end
# source sets.ml:609:1973798
const t76510_g = let
    t76511_tp = ((t76218_g))(NIL)
    t76512_tp = t5809_g("!s:A->bool. !t u. s UNION (t INTER u) = (s UNION t) INTER (s UNION u)")
    t76513_ar = (t76512_tp, t76511_tp)
    t9927_g(t76513_ar)
end
# source sets.ml:617:1974159
const t76514_g = let
    t76515_tp = ((t76218_g))(NIL)
    t76516_tp = t5809_g("!s:A->bool. !t. DISJOINT s t <=> ~(?x. x IN s /\\ x IN t)")
    t76517_ar = (t76516_tp, t76515_tp)
    t9927_g(t76517_ar)
end
# source sets.ml:621:1974261
const t76518_g = let
    t76519_tp = ((t76218_g))(NIL)
    t76520_tp = t5809_g("!s:A->bool. !t. DISJOINT s t <=> DISJOINT t s")
    t76521_ar = (t76520_tp, t76519_tp)
    t9927_g(t76521_ar)
end
# source sets.ml:625:1974353
const t76522_g = let
    t76523_tp = ((t76218_g))(NIL)
    t76524_tp = t5809_g("!s:A->bool. DISJOINT EMPTY s /\\ DISJOINT s EMPTY")
    t76525_ar = (t76524_tp, t76523_tp)
    t9927_g(t76525_ar)
end
# source sets.ml:629:1974450
const t76526_g = let
    t76527_tp = ((t76218_g))(NIL)
    t76528_tp = t5809_g("!s:A->bool. (s = EMPTY) <=> (DISJOINT s s)")
    t76529_ar = (t76528_tp, t76527_tp)
    t9927_g(t76529_ar)
end
# source sets.ml:633:1974546
const t76530_g = let
    t76531_tp = ((t76218_g))(NIL)
    t76532_tp = t5809_g("!s:A->bool. !t u. DISJOINT (s UNION t) u <=> DISJOINT s u /\\ DISJOINT t u")
    t76533_ar = (t76532_tp, t76531_tp)
    t9927_g(t76533_ar)
end
# source sets.ml:637:1974668
const t76534_g = let
    t76535_tp = ((t76218_g))(NIL)
    t76536_tp = t5809_g("(!s a:A. DISJOINT s {a} <=> ~(a IN s)) /\\\n   (!s a:A. DISJOINT {a} s <=> ~(a IN s))")
    t76537_ar = (t76536_tp, t76535_tp)
    t9927_g(t76537_ar)
end
# source sets.ml:646:1975040
const t76538_g = let
    t76539_tp = ((t76218_g))(NIL)
    t76540_tp = t5809_g("!s:A->bool. s DIFF EMPTY = s")
    t76541_ar = (t76540_tp, t76539_tp)
    t9927_g(t76541_ar)
end
# source sets.ml:650:1975113
const t76542_g = let
    t76543_tp = ((t76218_g))(NIL)
    t76544_tp = t5809_g("!s:A->bool. EMPTY DIFF s = EMPTY")
    t76545_ar = (t76544_tp, t76543_tp)
    t9927_g(t76545_ar)
end
# source sets.ml:654:1975190
const t76546_g = let
    t76547_tp = ((t76218_g))(NIL)
    t76548_tp = t5809_g("!s:A->bool. s DIFF UNIV = EMPTY")
    t76549_ar = (t76548_tp, t76547_tp)
    t9927_g(t76549_ar)
end
# source sets.ml:658:1975265
const t76550_g = let
    t76551_tp = ((t76218_g))(NIL)
    t76552_tp = t5809_g("!s:A->bool. !t. (s DIFF t) DIFF t = s DIFF t")
    t76553_ar = (t76552_tp, t76551_tp)
    t9927_g(t76553_ar)
end
# source sets.ml:662:1975353
const t76554_g = let
    t76555_tp = ((t76218_g))(NIL)
    t76556_tp = t5809_g("!s:A->bool. s DIFF s = EMPTY")
    t76557_ar = (t76556_tp, t76555_tp)
    t9927_g(t76557_ar)
end
# source sets.ml:666:1975429
const t76558_g = let
    t76559_tp = ((t76218_g))(NIL)
    t76560_tp = t5809_g("!s t:A->bool. (s DIFF t) SUBSET s")
    t76561_ar = (t76560_tp, t76559_tp)
    t9927_g(t76561_ar)
end
# source sets.ml:670:1975508
const t76562_g = let
    t76563_tp = ((t76218_g))(NIL)
    t76564_tp = t5809_g("!s. (:A) DIFF ((:A) DIFF s) = s")
    t76565_ar = (t76564_tp, t76563_tp)
    t9927_g(t76565_ar)
end
# source sets.ml:674:1975585
const t76566_g = let
    t76567_tp = ((t76218_g))(NIL)
    t76568_tp = t5809_g("!P s (t:A->bool).\n        {x | x IN (s DIFF t) /\\ P x} =\n        {x | x IN s /\\ P x} DIFF {x | x IN t /\\ P x}")
    t76569_ar = (t76568_tp, t76567_tp)
    t9927_g(t76569_ar)
end
# source sets.ml:684:1975983
const t76570_g = let
    t76571_tp = ((t76218_g))(NIL)
    t76572_tp = t5809_g("!x:A. !s. x IN (x INSERT s)")
    t76573_ar = (t76572_tp, t76571_tp)
    t9927_g(t76573_ar)
end
# source sets.ml:688:1976054
const t76574_g = let
    t76575_ar = ((t76218_g))(NIL)
    t76576_ar = ((t8710_g))(t9046_g)
    t76577_ar = t5809_g("s DELETE x:A")
    t76578_ar = ((t9224_g))(t76577_ar)
    t76579_ar = ((t11330_g))(PCons(t76098_g, NIL))
    t76580_ar = ((t8574_g))(t9225_g)
    t76581_ar = (((t8548_g))(t76580_ar))(t9062_g)
    t76582_ar = (((t8548_g))(t76581_ar))(t9550_g)
    t76583_ar = (((t8548_g))(t76582_ar))(t76579_ar)
    t76584_ar = (((t8548_g))(t76583_ar))(t76578_ar)
    t76585_ar = (((t8548_g))(t76584_ar))(t76576_ar)
    t76586_tp = (((t8548_g))(t76585_ar))(t76575_ar)
    t76587_tp = t5809_g("!s:A->bool. !x. x IN s <=> ?t. (s = x INSERT t) /\\ ~(x IN t)")
    t76588_ar = (t76587_tp, t76586_tp)
    t9927_g(t76588_ar)
end
# source sets.ml:694:1976298
const t76589_g = let
    t76590_tp = t17435_g(PCons(t76268_g, PCons(t76574_g, NIL)))
    t76591_tp = t5809_g("!s:A->bool. (s = EMPTY) \\/ ?x:A. ?t. (s = x INSERT t) /\\ ~(x IN t)")
    t76592_ar = (t76591_tp, t76590_tp)
    t9927_g(t76592_ar)
end
# source sets.ml:698:1976441
const t76593_g = let
    t76594_tp = ((t76218_g))(NIL)
    t76595_tp = t5809_g("!x:A. !s. x IN s <=> (x INSERT s = s)")
    t76596_ar = (t76595_tp, t76594_tp)
    t9927_g(t76596_ar)
end
# source sets.ml:702:1976523
const t76597_g = let
    t76598_tp = ((t76218_g))(NIL)
    t76599_tp = t5809_g("!x:A. !s. x INSERT (x INSERT s) = x INSERT s")
    t76600_ar = (t76599_tp, t76598_tp)
    t9927_g(t76600_ar)
end
# source sets.ml:706:1976615
const t76601_g = let
    t76602_tp = ((t76218_g))(NIL)
    t76603_tp = t5809_g("!x:A. !y s. x INSERT (y INSERT s) = y INSERT (x INSERT s)")
    t76604_ar = (t76603_tp, t76602_tp)
    t9927_g(t76604_ar)
end
# source sets.ml:710:1976718
const t76605_g = let
    t76606_tp = ((t76218_g))(NIL)
    t76607_tp = t5809_g("!x:A. x INSERT UNIV = UNIV")
    t76608_ar = (t76607_tp, t76606_tp)
    t9927_g(t76608_ar)
end
# source sets.ml:714:1976790
const t76609_g = let
    t76610_tp = ((t76218_g))(NIL)
    t76611_tp = t5809_g("!x:A. !s. ~(x INSERT s = EMPTY)")
    t76612_ar = (t76611_tp, t76610_tp)
    t9927_g(t76612_ar)
end
# source sets.ml:718:1976872
const t76613_g = let
    t76614_tp = ((t76218_g))(NIL)
    t76615_tp = t5809_g("!x:A. !s. ~(EMPTY = x INSERT s)")
    t76616_ar = (t76615_tp, t76614_tp)
    t9927_g(t76616_ar)
end
# source sets.ml:722:1976954
const t76617_g = let
    t76618_ar = ((t76218_g))(NIL)
    t76619_ar = ((t8710_g))(t9046_g)
    t76620_ar = ((t8574_g))(t9225_g)
    t76621_ar = (((t8548_g))(t76620_ar))(t14101_g)
    t76622_ar = (((t8548_g))(t76621_ar))(t76619_ar)
    t76623_tp = (((t8548_g))(t76622_ar))(t76618_ar)
    t76624_tp = t5809_g("!x:A. !s t. (x INSERT s) UNION t =\n               if x IN t then s UNION t else x INSERT (s UNION t)")
    t76625_ar = (t76624_tp, t76623_tp)
    t9927_g(t76625_ar)
end
# source sets.ml:728:1977165
const t76626_g = let
    t76627_tp = ((t76218_g))(NIL)
    t76628_tp = t5809_g("!x:A. !s t. (x INSERT s) UNION t = x INSERT (s UNION t)")
    t76629_ar = (t76628_tp, t76627_tp)
    t9927_g(t76629_ar)
end
# source sets.ml:732:1977270
const t76630_g = let
    t76631_ar = ((t76218_g))(NIL)
    t76632_ar = ((t8710_g))(t9046_g)
    t76633_ar = ((t8574_g))(t9225_g)
    t76634_ar = (((t8548_g))(t76633_ar))(t14101_g)
    t76635_ar = (((t8548_g))(t76634_ar))(t76632_ar)
    t76636_tp = (((t8548_g))(t76635_ar))(t76631_ar)
    t76637_tp = t5809_g("!x:A. !s t. (x INSERT s) INTER t =\n               if x IN t then x INSERT (s INTER t) else s INTER t")
    t76638_ar = (t76637_tp, t76636_tp)
    t9927_g(t76638_ar)
end
# source sets.ml:738:1977481
const t76639_g = let
    t76640_tp = ((t76218_g))(NIL)
    t76641_tp = t5809_g("!(x:A) s t. DISJOINT (x INSERT s) t <=> (DISJOINT s t) /\\ ~(x IN t)")
    t76642_ar = (t76641_tp, t76640_tp)
    t9927_g(t76642_ar)
end
# source sets.ml:742:1977598
const t76643_g = let
    t76644_tp = ((t76218_g))(NIL)
    t76645_tp = t5809_g("!x:A. !s t. (x INSERT s) SUBSET t <=> (x IN t /\\ s SUBSET t)")
    t76646_ar = (t76645_tp, t76644_tp)
    t9927_g(t76646_ar)
end
# source sets.ml:746:1977706
const t76647_g = let
    t76648_tp = ((t76218_g))(NIL)
    t76649_tp = t5809_g("!x:A. !s. ~(x IN s) ==> !t. s SUBSET (x INSERT t) <=> s SUBSET t")
    t76650_ar = (t76649_tp, t76648_tp)
    t9927_g(t76650_ar)
end
# source sets.ml:750:1977818
const t76651_g = let
    t76652_ar = ((t76218_g))(NIL)
    t76653_ar = ((t8710_g))(t9046_g)
    t76654_ar = ((t8574_g))(t9225_g)
    t76655_ar = (((t8548_g))(t76654_ar))(t14101_g)
    t76656_ar = (((t8548_g))(t76655_ar))(t76653_ar)
    t76657_tp = (((t8548_g))(t76656_ar))(t76652_ar)
    t76658_tp = t5809_g("!s t. !x:A. (x INSERT s) DIFF t =\n               if x IN t then s DIFF t else x INSERT (s DIFF t)")
    t76659_ar = (t76658_tp, t76657_tp)
    t9927_g(t76659_ar)
end
# source sets.ml:756:1978025
const t76660_g = let
    t76661_tp = t11320_g(PCons(t76601_g, PCons(t76597_g, NIL)))
    t76662_tp = t5809_g("(x:A) INSERT (y INSERT s) = y INSERT (x INSERT s) /\\\n   x INSERT (x INSERT s) = x INSERT s")
    t76663_ar = (t76662_tp, t76661_tp)
    t9927_g(t76663_ar)
end
# source sets.ml:761:1978189
const t76664_g = let
    t76665_tp = ((t76218_g))(NIL)
    t76666_tp = t5809_g("((p:A->bool) INTER q = q INTER p) /\\\n   ((p INTER q) INTER r = p INTER q INTER r) /\\\n   (p INTER q INTER r = q INTER p INTER r) /\\\n   (p INTER p = p) /\\\n   (p INTER p INTER q = p INTER q)")
    t76667_ar = (t76666_tp, t76665_tp)
    t9927_g(t76667_ar)
end
# source sets.ml:769:1978420
const t76668_g = let
    t76669_tp = ((t76218_g))(NIL)
    t76670_tp = t5809_g("((p:A->bool) UNION q = q UNION p) /\\\n   ((p UNION q) UNION r = p UNION q UNION r) /\\\n   (p UNION q UNION r = q UNION p UNION r) /\\\n   (p UNION p = p) /\\\n   (p UNION p UNION q = p UNION q)")
    t76671_ar = (t76670_tp, t76669_tp)
    t9927_g(t76671_ar)
end
# source sets.ml:777:1978651
const t76672_g = let
    t76673_tp = ((t76218_g))(NIL)
    t76674_tp = t5809_g("!x:A. !s. ~(x IN s) <=> (s DELETE x = s)")
    t76675_ar = (t76674_tp, t76673_tp)
    t9927_g(t76675_ar)
end
# source sets.ml:781:1978744
const t76676_g = let
    t76677_tp = ((t76218_g))(NIL)
    t76678_tp = t5809_g("!s x. !x':A.\n     (x IN s <=> x' IN s) <=> (x IN (s DELETE x') <=> x' IN (s DELETE x))")
    t76679_ar = (t76678_tp, t76677_tp)
    t9927_g(t76679_ar)
end
# source sets.ml:786:1978877
const t76680_g = let
    t76681_tp = ((t76218_g))(NIL)
    t76682_tp = t5809_g("!x:A. EMPTY DELETE x = EMPTY")
    t76683_ar = (t76682_tp, t76681_tp)
    t9927_g(t76683_ar)
end
# source sets.ml:790:1978952
const t76684_g = let
    t76685_tp = ((t76218_g))(NIL)
    t76686_tp = t5809_g("!x:A. !s. (s DELETE x) DELETE x = s DELETE x")
    t76687_ar = (t76686_tp, t76685_tp)
    t9927_g(t76687_ar)
end
# source sets.ml:794:1979044
const t76688_g = let
    t76689_tp = ((t76218_g))(NIL)
    t76690_tp = t5809_g("!x:A. !y. !s. (s DELETE x) DELETE y = (s DELETE y) DELETE x")
    t76691_ar = (t76690_tp, t76689_tp)
    t9927_g(t76691_ar)
end
# source sets.ml:798:1979149
const t76692_g = let
    t76693_tp = ((t76218_g))(NIL)
    t76694_tp = t5809_g("!x:A. !s. (s DELETE x) SUBSET s")
    t76695_ar = (t76694_tp, t76693_tp)
    t9927_g(t76695_ar)
end
# source sets.ml:802:1979228
const t76696_g = let
    t76697_tp = ((t76218_g))(NIL)
    t76698_tp = t5809_g("!x:A. !s t. s SUBSET (t DELETE x) <=> ~(x IN s) /\\ (s SUBSET t)")
    t76699_ar = (t76698_tp, t76697_tp)
    t9927_g(t76699_ar)
end
# source sets.ml:806:1979339
const t76700_g = let
    t76701_tp = ((t76218_g))(NIL)
    t76702_tp = t5809_g("!x:A. !s t. s SUBSET (x INSERT t) <=> ((s DELETE x) SUBSET t)")
    t76703_ar = (t76702_tp, t76701_tp)
    t9927_g(t76703_ar)
end
# source sets.ml:810:1979455
const t76704_g = let
    t76705_tp = ((t76218_g))(NIL)
    t76706_tp = t5809_g("!s t. !x:A. s DIFF (x INSERT t) = (s DELETE x) DIFF t")
    t76707_ar = (t76706_tp, t76705_tp)
    t9927_g(t76707_ar)
end
# source sets.ml:814:1979554
const t76708_g = let
    t76709_tp = ((t76218_g))(NIL)
    t76710_tp = t5809_g("!s t. s PSUBSET t <=> ?x:A. ~(x IN s) /\\ (x INSERT s) SUBSET t")
    t76711_ar = (t76710_tp, t76709_tp)
    t9927_g(t76711_ar)
end
# source sets.ml:818:1979672
const t76712_g = let
    t76713_ar = ((t76218_g))(NIL)
    t76714_ar = ((t8710_g))(t9046_g)
    t76715_ar = ((t8574_g))(t9225_g)
    t76716_ar = (((t8548_g))(t76715_ar))(t14101_g)
    t76717_ar = (((t8548_g))(t76716_ar))(t76714_ar)
    t76718_tp = (((t8548_g))(t76717_ar))(t76713_ar)
    t76719_tp = t5809_g("!x:A. !y s.\n      (x INSERT s) DELETE y =\n        if x = y then s DELETE y else x INSERT (s DELETE y)")
    t76720_ar = (t76719_tp, t76718_tp)
    t9927_g(t76720_ar)
end
# source sets.ml:825:1979885
const t76721_g = let
    t76722_tp = ((t76218_g))(NIL)
    t76723_tp = t5809_g("!x:A. !s. x IN s ==> (x INSERT (s DELETE x) = s)")
    t76724_ar = (t76723_tp, t76722_tp)
    t9927_g(t76724_ar)
end
# source sets.ml:829:1979981
const t76725_g = let
    t76726_tp = ((t76218_g))(NIL)
    t76727_tp = t5809_g("!s t. !x:A. (s DELETE x) INTER t = (s INTER t) DELETE x")
    t76728_ar = (t76727_tp, t76726_tp)
    t9927_g(t76728_ar)
end
# source sets.ml:833:1980083
const t76729_g = let
    t76730_tp = ((t76218_g))(NIL)
    t76731_tp = t5809_g("!s t. !x:A. DISJOINT (s DELETE x) t = DISJOINT (t DELETE x) s")
    t76732_ar = (t76731_tp, t76730_tp)
    t9927_g(t76732_ar)
end
# source sets.ml:841:1980439
const t76733_g = let
    t76734_tp = ((t76218_g))(NIL)
    t76735_tp = t5809_g("UNIONS {}:A->bool = {}")
    t76736_ar = (t76735_tp, t76734_tp)
    t9927_g(t76736_ar)
end
# source sets.ml:845:1980504
const t76737_g = let
    t76738_tp = ((t76218_g))(NIL)
    t76739_tp = t5809_g("!s:A->bool. UNIONS {s} = s")
    t76740_ar = (t76739_tp, t76738_tp)
    t9927_g(t76740_ar)
end
# source sets.ml:849:1980573
const t76741_g = let
    t76742_tp = ((t76218_g))(NIL)
    t76743_tp = t5809_g("!s (t:A->bool). UNIONS {s,t} = s UNION t")
    t76744_ar = (t76743_tp, t76742_tp)
    t9927_g(t76744_ar)
end
# source sets.ml:853:1980656
const t76745_g = let
    t76746_tp = ((t76218_g))(NIL)
    t76747_tp = t5809_g("!(s:A->bool) u. UNIONS (s INSERT u) = s UNION (UNIONS u)")
    t76748_ar = (t76747_tp, t76746_tp)
    t9927_g(t76748_ar)
end
# source sets.ml:857:1980760
const t76749_g = let
    t76750_tp = ((t76218_g))(NIL)
    t76751_tp = t5809_g("!P s. (!x:A. x IN UNIONS s ==> P x) <=> !t x. t IN s /\\ x IN t ==> P x")
    t76752_ar = (t76751_tp, t76750_tp)
    t9927_g(t76752_ar)
end
# source sets.ml:861:1980881
const t76753_g = let
    t76754_tp = ((t76218_g))(NIL)
    t76755_tp = t5809_g("!P s. (?x:A. x IN UNIONS s /\\ P x) <=> (?t x. t IN s /\\ x IN t /\\ P x)")
    t76756_ar = (t76755_tp, t76754_tp)
    t9927_g(t76756_ar)
end
# source sets.ml:865:1981002
const t76757_g = let
    t76758_tp = ((t76218_g))(NIL)
    t76759_tp = t5809_g("!s. (UNIONS s = {}) <=> !t:A->bool. t IN s ==> t = {}")
    t76760_ar = (t76759_tp, t76758_tp)
    t9927_g(t76760_ar)
end
# source sets.ml:869:1981102
const t76761_g = let
    t76762_ar = t17435_g(PCons(t76086_g, NIL))
    t76763_ar = t11320_g(PCons(t76082_g, PCons(t76003_g, PCons(t76086_g, NIL))))
    t76764_ar = t11326_g(PCons(t75995_g, NIL))
    t76765_ar = (((t8548_g))(t76764_ar))(t76763_ar)
    t76766_tp = (((t8548_g))(t76765_ar))(t76762_ar)
    t76767_tp = t5809_g("(!s (t:A->bool). UNIONS s INTER t = UNIONS {x INTER t | x IN s}) /\\\n   (!s (t:A->bool). t INTER UNIONS s = UNIONS {t INTER x | x IN s})")
    t76768_ar = (t76767_tp, t76766_tp)
    t9927_g(t76768_ar)
end
# source sets.ml:876:1981382
const t76769_g = let
    t76770_tp = ((t76218_g))(NIL)
    t76771_tp = t5809_g("!f (t:A->bool). UNIONS f SUBSET t <=> !s. s IN f ==> s SUBSET t")
    t76772_ar = (t76771_tp, t76770_tp)
    t9927_g(t76772_ar)
end
# source sets.ml:880:1981493
const t76773_g = let
    t76774_tp = ((t76218_g))(NIL)
    t76775_tp = t5809_g("!(f:(A->bool)->bool) g. f SUBSET g ==> UNIONS f SUBSET UNIONS g")
    t76776_ar = (t76775_tp, t76774_tp)
    t9927_g(t76776_ar)
end
# source sets.ml:884:1981604
const t76777_g = let
    t76778_tp = ((t76218_g))(NIL)
    t76779_tp = t5809_g("!s t:(A->bool)->bool. UNIONS(s UNION t) = (UNIONS s) UNION (UNIONS t)")
    t76780_ar = (t76779_tp, t76778_tp)
    t9927_g(t76780_ar)
end
# source sets.ml:888:1981720
const t76781_g = let
    t76782_tp = ((t76218_g))(NIL)
    t76783_tp = t5809_g("!s t:(A->bool)->bool. INTERS (s UNION t) = INTERS s INTER INTERS t")
    t76784_ar = (t76783_tp, t76782_tp)
    t9927_g(t76784_ar)
end
# source sets.ml:892:1981833
const t76785_g = let
    t76786_tp = ((t76218_g))(NIL)
    t76787_tp = t5809_g("!s t:(A->bool)->bool.\n    (!x. x IN s ==> ?y. y IN t /\\ x SUBSET y) ==> UNIONS s SUBSET UNIONS t")
    t76788_ar = (t76787_tp, t76786_tp)
    t9927_g(t76788_ar)
end
# source sets.ml:897:1981975
const t76789_g = let
    t76790_tp = ((t76218_g))(NIL)
    t76791_tp = t5809_g("!(f:A->B->bool) g s.\n        (!x. x IN s ==> f x SUBSET g x)\n        ==> UNIONS(IMAGE f s) SUBSET UNIONS(IMAGE g s)")
    t76792_ar = (t76791_tp, t76790_tp)
    t9927_g(t76792_ar)
end
# source sets.ml:903:1982142
const t76793_g = let
    t76794_ar = t17435_g(PCons(t76112_g, NIL))
    t76795_ar = t11320_g(PCons(t75995_g, PCons(t76082_g, PCons(t76074_g, NIL))))
    t76796_tp = (((t8548_g))(t76795_ar))(t76794_ar)
    t76797_tp = t5809_g("UNIONS (:A->bool) = (:A)")
    t76798_ar = (t76797_tp, t76796_tp)
    t9927_g(t76798_ar)
end
# source sets.ml:908:1982271
const t76799_g = let
    t76800_ar = t17435_g(PCons(t76070_g, NIL))
    t76801_ar = t11320_g(PCons(t76082_g, PCons(t76098_g, NIL)))
    t76802_ar = t11326_g(PCons(t75995_g, NIL))
    t76803_ar = (((t8548_g))(t76802_ar))(t76801_ar)
    t76804_tp = (((t8548_g))(t76803_ar))(t76800_ar)
    t76805_tp = t5809_g("!s:(A->bool)->bool. UNIONS({} INSERT s) = UNIONS s")
    t76806_ar = (t76805_tp, t76804_tp)
    t9927_g(t76806_ar)
end
# source sets.ml:913:1982463
const t76807_g = let
    t76808_ar = t17435_g(PCons(t76070_g, NIL))
    t76809_ar = t11320_g(PCons(t76082_g, PCons(t76104_g, NIL)))
    t76810_ar = t11326_g(PCons(t75995_g, NIL))
    t76811_ar = (((t8548_g))(t76810_ar))(t76809_ar)
    t76812_tp = (((t8548_g))(t76811_ar))(t76808_ar)
    t76813_tp = t5809_g("!s:(A->bool)->bool. UNIONS(s DELETE {}) = UNIONS s")
    t76814_ar = (t76813_tp, t76812_tp)
    t9927_g(t76814_ar)
end
# source sets.ml:922:1982896
const t76815_g = let
    t76816_tp = ((t76218_g))(NIL)
    t76817_tp = t5809_g("INTERS {} = (:A)")
    t76818_ar = (t76817_tp, t76816_tp)
    t9927_g(t76818_ar)
end
# source sets.ml:926:1982955
const t76819_g = let
    t76820_tp = ((t76218_g))(NIL)
    t76821_tp = t5809_g("!s:A->bool. INTERS {s} = s")
    t76822_ar = (t76821_tp, t76820_tp)
    t9927_g(t76822_ar)
end
# source sets.ml:930:1983024
const t76823_g = let
    t76824_tp = ((t76218_g))(NIL)
    t76825_tp = t5809_g("!s (t:A->bool). INTERS {s,t} = s INTER t")
    t76826_ar = (t76825_tp, t76824_tp)
    t9927_g(t76826_ar)
end
# source sets.ml:934:1983107
const t76827_g = let
    t76828_tp = ((t76218_g))(NIL)
    t76829_tp = t5809_g("!(s:A->bool) u. INTERS (s INSERT u) = s INTER (INTERS u)")
    t76830_ar = (t76829_tp, t76828_tp)
    t9927_g(t76830_ar)
end
# source sets.ml:938:1983211
const t76831_g = let
    t76832_tp = ((t76218_g))(NIL)
    t76833_tp = t5809_g("!(s:A->bool) f. s SUBSET INTERS f <=> (!t. t IN f ==> s SUBSET t)")
    t76834_ar = (t76833_tp, t76832_tp)
    t9927_g(t76834_ar)
end
# source sets.ml:942:1983324
const t76835_g = let
    t76836_tp = ((t76218_g))(NIL)
    t76837_tp = t5809_g("!u s:A->bool.\n    ~(u = {}) /\\ (!t. t IN u ==> t SUBSET s) ==> INTERS u SUBSET s")
    t76838_ar = (t76837_tp, t76836_tp)
    t9927_g(t76838_ar)
end
# source sets.ml:947:1983452
const t76839_g = let
    t76840_tp = ((t76218_g))(NIL)
    t76841_tp = t5809_g("!u s:A->bool. (?t. t IN u /\\ t SUBSET s) ==> INTERS u SUBSET s")
    t76842_ar = (t76841_tp, t76840_tp)
    t9927_g(t76842_ar)
end
# source sets.ml:951:1983569
const t76843_g = let
    t76844_tp = ((t76218_g))(NIL)
    t76845_tp = t5809_g("!(f:(A->bool)->bool) g. g SUBSET f ==> INTERS f SUBSET INTERS g")
    t76846_ar = (t76845_tp, t76844_tp)
    t9927_g(t76846_ar)
end
# source sets.ml:955:1983682
const t76847_g = let
    t76848_tp = ((t76218_g))(NIL)
    t76849_tp = t5809_g("!f. INTERS f = (:A) <=> !s. s IN f ==> s = (:A)")
    t76850_ar = (t76849_tp, t76848_tp)
    t9927_g(t76850_ar)
end
# source sets.ml:959:1983778
const t76851_g = let
    t76852_tp = ((t76218_g))(NIL)
    t76853_tp = t5809_g("!s (t:(A->bool)->bool).\n        (!y. y IN t ==> ?x. x IN s /\\ x SUBSET y)\n        ==> INTERS s SUBSET INTERS t")
    t76854_ar = (t76853_tp, t76852_tp)
    t9927_g(t76854_ar)
end
# source sets.ml:969:1984183
const t76855_g = let
    t76856_ar = t17435_g(NIL)
    t76857_ar = t11320_g(PCons(t76058_g, PCons(t76003_g, PCons(t76070_g, PCons(t76098_g, PCons(t75995_g, NIL))))))
    t76858_tp = (((t8548_g))(t76857_ar))(t76856_ar)
    t76859_tp = t5809_g("(IMAGE (f:A->B) {} = {}) /\\\n   (IMAGE f (x INSERT s) = (f x) INSERT (IMAGE f s))")
    t76860_ar = (t76859_tp, t76858_tp)
    t9927_g(t76860_ar)
end
# source sets.ml:975:1984388
const t76861_g = let
    t76862_ar = t17435_g(NIL)
    t76863_ar = t11320_g(PCons(t75995_g, PCons(t76116_g, PCons(t76078_g, NIL))))
    t76864_tp = (((t8548_g))(t76863_ar))(t76862_ar)
    t76865_tp = t5809_g("!(f:A->B) s t. IMAGE f (s UNION t) = (IMAGE f s) UNION (IMAGE f t)")
    t76866_ar = (t76865_tp, t76864_tp)
    t9927_g(t76866_ar)
end
# source sets.ml:979:1984550
const t76867_g = let
    t76868_tp = t11320_g(PCons(t75995_g, PCons(t76116_g, PCons(t11605_g, NIL))))
    t76869_tp = t5809_g("!s:A->bool. IMAGE (\\x. x) s = s")
    t76870_ar = (t76869_tp, t76868_tp)
    t9927_g(t76870_ar)
end
# source sets.ml:983:1984660
const t76871_g = let
    t76872_tp = t11320_g(PCons(t14246_g, PCons(t76867_g, NIL)))
    t76873_tp = t5809_g("!s:A->bool. IMAGE I s = s")
    t76874_ar = (t76873_tp, t76872_tp)
    t9927_g(t76874_ar)
end
# source sets.ml:987:1984746
const t76875_g = let
    t76876_ar = t17435_g(NIL)
    t76877_ar = t11320_g(PCons(t75995_g, PCons(t76116_g, PCons(t14248_g, NIL))))
    t76878_tp = (((t8548_g))(t76877_ar))(t76876_ar)
    t76879_tp = t5809_g("!(f:B->C) (g:A->B) s. IMAGE (f o g) s = IMAGE f (IMAGE g s)")
    t76880_ar = (t76879_tp, t76878_tp)
    t9927_g(t76880_ar)
end
# source sets.ml:991:1984894
const t76881_g = let
    t76882_ar = t17435_g(NIL)
    t76883_ar = t11320_g(PCons(t76039_g, PCons(t76116_g, NIL)))
    t76884_tp = (((t8548_g))(t76883_ar))(t76882_ar)
    t76885_tp = t5809_g("!(f:A->B) s t. s SUBSET t ==> (IMAGE f s) SUBSET (IMAGE f t)")
    t76886_ar = (t76885_tp, t76884_tp)
    t9927_g(t76886_ar)
end
# source sets.ml:995:1985038
const t76887_g = let
    t76888_ar = t17435_g(NIL)
    t76889_ar = t11320_g(PCons(t75995_g, PCons(t76116_g, PCons(t76086_g, NIL))))
    t76890_tp = (((t8548_g))(t76889_ar))(t76888_ar)
    t76891_tp = t5809_g("!(f:A->B) s t.\n        (!x y. f(x) = f(y) ==> x = y)\n        ==> (IMAGE f (s INTER t) = (IMAGE f s) INTER (IMAGE f t))")
    t76892_ar = (t76891_tp, t76890_tp)
    t9927_g(t76892_ar)
end
# source sets.ml:1001:1985256
const t76893_g = let
    t76894_tp = ((t76218_g))(NIL)
    t76895_tp = t5809_g("!f:A->B s t.\n        (!x y. x IN s /\\ y IN t /\\ f x = f y ==> x = y)\n        ==> IMAGE f (s DIFF t) = IMAGE f s DIFF IMAGE f t")
    t76896_ar = (t76895_tp, t76894_tp)
    t9927_g(t76896_ar)
end
# source sets.ml:1007:1985431
const t76897_g = let
    t76898_tp = ((t76218_g))(NIL)
    t76899_tp = t5809_g("!f:A->B s t.\n        (!x y. x IN s /\\ y IN s /\\ f x = f y ==> x = y) /\\ t SUBSET s\n        ==> IMAGE f (s DIFF t) = IMAGE f s DIFF IMAGE f t")
    t76900_ar = (t76899_tp, t76898_tp)
    t9927_g(t76900_ar)
end
# source sets.ml:1013:1985624
const t76901_g = let
    t76902_tp = ((t76218_g))(NIL)
    t76903_tp = t5809_g("!f:A->B s a.\n        (!x. x IN s /\\ f x = f a ==> x = a)\n        ==> IMAGE f (s DELETE a) = IMAGE f s DELETE f a")
    t76904_ar = (t76903_tp, t76902_tp)
    t9927_g(t76904_ar)
end
# source sets.ml:1019:1985787
const t76905_g = let
    t76906_tp = ((t76218_g))(NIL)
    t76907_tp = t5809_g("!f:A->B s a.\n        (!x y. x IN s /\\ y IN s /\\ f x = f y ==> x = y) /\\ a IN s\n        ==> IMAGE f (s DELETE a) = IMAGE f s DELETE f a")
    t76908_ar = (t76907_tp, t76906_tp)
    t9927_g(t76908_ar)
end
# source sets.ml:1025:1985976
const t76909_g = let
    t76910_ar = t17435_g(NIL)
    t76911_ar = t11320_g(PCons(t75995_g, PCons(t76070_g, PCons(t76116_g, NIL))))
    t76912_tp = (((t8548_g))(t76911_ar))(t76910_ar)
    t76913_tp = t5809_g("!(f:A->B) s. (IMAGE f s = {}) <=> (s = {})")
    t76914_ar = (t76913_tp, t76912_tp)
    t9927_g(t76914_ar)
end
# source sets.ml:1029:1986121
const t76915_g = let
    t76916_tp = ((t76218_g))(NIL)
    t76917_tp = t5809_g("!(f:A->B) P s. (!x y. x IN IMAGE f s /\\ y IN IMAGE f s ==> P x y) <=>\n                 (!x y. x IN s /\\ y IN s ==> P (f x) (f y))")
    t76918_ar = (t76917_tp, t76916_tp)
    t9927_g(t76918_ar)
end
# source sets.ml:1034:1986302
const t76919_g = let
    t76920_ar = ((t17434_g))(PCons(t76268_g, NIL))
    t76921_ar = t11320_g(PCons(t75995_g, PCons(t76116_g, PCons(t76112_g, NIL))))
    t76922_ar = ((t11330_g))(PCons(t76855_g, NIL))
    t76923_ar = ((t8574_g))(t9225_g)
    t76924_ar = (((t8548_g))(t76923_ar))(t14101_g)
    t76925_ar = (((t8548_g))(t76924_ar))(t76922_ar)
    t76926_ar = (((t8548_g))(t76925_ar))(t76921_ar)
    t76927_tp = (((t8548_g))(t76926_ar))(t76920_ar)
    t76928_tp = t5809_g("!(s:A->bool) (c:B). IMAGE (\\x. c) s = if s = {} then {} else {c}")
    t76929_ar = (t76928_tp, t76927_tp)
    t9927_g(t76929_ar)
end
# source sets.ml:1041:1986563
const t76930_g = let
    t76931_ar = t17435_g(NIL)
    t76932_ar = t11320_g(PCons(t75995_g, PCons(t76003_g, PCons(t76116_g, NIL))))
    t76933_tp = (((t8548_g))(t76932_ar))(t76931_ar)
    t76934_tp = t5809_g("!(f:A->B) s. {f x | x IN s} = IMAGE f s")
    t76935_ar = (t76934_tp, t76933_tp)
    t9927_g(t76935_ar)
end
# source sets.ml:1045:1986702
const t76936_g = let
    t76937_tp = ((t76218_g))(NIL)
    t76938_tp = t5809_g("!(f:A->B) P. {f x | P x} = IMAGE f {x | P x}")
    t76939_ar = (t76938_tp, t76937_tp)
    t9927_g(t76939_ar)
end
# source sets.ml:1049:1986797
const t76940_g = let
    t76941_ar = t17435_g(NIL)
    t76942_c = ((t6377_g))(t11499_g)
    t76943_ar = PCons(t76942_c, PCons(t11624_g, PCons(t76116_g, NIL)))
    t76944_ar = t11320_g(t76943_ar)
    t76945_ar = t11326_g(PCons(t11666_g, NIL))
    t76946_ar = t11320_g(PCons(t11702_g, NIL))
    t76947_ar = t11320_g(PCons(t76082_g, PCons(t76116_g, NIL)))
    t76948_ar = t11326_g(PCons(t75995_g, NIL))
    t76949_ar = (((t8548_g))(t76948_ar))(t76947_ar)
    t76950_ar = (((t8548_g))(t76949_ar))(t76946_ar)
    t76951_ar = (((t8548_g))(t76950_ar))(t76945_ar)
    t76952_ar = (((t8548_g))(t76951_ar))(t76944_ar)
    t76953_tp = (((t8548_g))(t76952_ar))(t76941_ar)
    t76954_tp = t5809_g("!(f:A->B) s. IMAGE f (UNIONS s) = UNIONS (IMAGE (IMAGE f) s)")
    t76955_ar = (t76954_tp, t76953_tp)
    t9927_g(t76955_ar)
end
# source sets.ml:1057:1987119
const t76956_g = let
    t76957_tp = ((t76218_g))(NIL)
    t76958_tp = t5809_g("!(f:A->B) s x. x IN s ==> f(x) IN IMAGE f s")
    t76959_ar = (t76958_tp, t76957_tp)
    t9927_g(t76959_ar)
end
# source sets.ml:1061:1987209
const t76960_g = let
    t76961_tp = ((t76218_g))(NIL)
    t76962_tp = t5809_g("!(f:A->B) s t.\n        (!y. y IN t ==> ?x. f x = y) /\\ (!x. (f x) IN t <=> x IN s)\n        ==> IMAGE f s = t")
    t76963_ar = (t76962_tp, t76961_tp)
    t9927_g(t76963_ar)
end
# source sets.ml:1067:1987371
const t76964_g = let
    t76965_tp = ((t76218_g))(NIL)
    t76966_tp = t5809_g("!(f:A->B) g s. (!x. x IN s ==> f x = g x) ==> IMAGE f s = IMAGE g s")
    t76967_ar = (t76966_tp, t76965_tp)
    t9927_g(t76967_ar)
end
# source sets.ml:1075:1987722
const t76968_g = let
    t76969_tp = ((t76218_g))(NIL)
    t76970_tp = t5809_g("{x:A | F} = {}")
    t76971_ar = (t76970_tp, t76969_tp)
    t9927_g(t76971_ar)
end
# source sets.ml:1079:1987782
const t76972_g = let
    t76973_tp = ((t76218_g))(NIL)
    t76974_tp = t5809_g("{x | T} = (:A)")
    t76975_ar = (t76974_tp, t76973_tp)
    t9927_g(t76975_ar)
end
# source sets.ml:1083:1987841
const t76976_g = let
    t76977_tp = ((t76218_g))(NIL)
    t76978_tp = t5809_g("(!a:A. {x | x = a} = {a}) /\\\n   (!a:A. {x | a = x} = {a})")
    t76979_ar = (t76978_tp, t76977_tp)
    t9927_g(t76979_ar)
end
# source sets.ml:1088:1987943
const t76980_g = let
    t76981_tp = ((t76218_g))(NIL)
    t76982_tp = t5809_g("!s:A->bool. (?x. s = {x}) <=> ?!x. x IN s")
    t76983_ar = (t76982_tp, t76981_tp)
    t9927_g(t76983_ar)
end
# source sets.ml:1092:1988027
const t76984_g = let
    t76985_tp = ((t76218_g))(NIL)
    t76986_tp = t5809_g("!s:A->bool. {x | x IN s} = s")
    t76987_ar = (t76986_tp, t76985_tp)
    t9927_g(t76987_ar)
end
# source sets.ml:1096:1988098
const t76988_g = let
    t76989_tp = ((t40967_g))(NIL)
    t76990_tp = t5809_g("!(P:A->B->bool) a b. (a,b) IN {(x,y) | P x y} <=> P a b")
    t76991_ar = (t76990_tp, t76989_tp)
    t9927_g(t76991_ar)
end
# source sets.ml:1100:1988204
const t76992_g = let
    t76993_tp = ((t40967_g))(NIL)
    t76994_tp = t5809_g("(!(P:A->B->C->bool) a b c. (a,b,c) IN {(x,y,z) | P x y z} <=> P a b c) /\\\n   (!(P:A->B->C->bool) a b c. ((a,b),c) IN {((x,y),z) | P x y z} <=> P a b c)")
    t76995_ar = (t76994_tp, t76993_tp)
    t9927_g(t76995_ar)
end
# source sets.ml:1105:1988408
const t76996_g = let
    t76997_tp = ((t40967_g))(NIL)
    t76998_tp = t5809_g("(!(P:A->B->C->D->bool) a b c d.\n        (a,b,c,d) IN {w,x,y,z | P w x y z} <=> P a b c d) /\\\n   (!(P:A->B->C->D->bool) a b c d.\n        ((a,b),(c,d)) IN {(w,x),(y,z) | P w x y z} <=> P a b c d) /\\\n   (!(P:A->B->C->D->bool) a b c d.\n        (((a,b),c),d) IN {(((w,x),y),z) | P w x y z} <=> P a b c d)")
    t76999_ar = (t76998_tp, t76997_tp)
    t9927_g(t76999_ar)
end
# source sets.ml:1114:1988758
const t77000_g = let
    t77001_tp = t11320_g(PCons(t75995_g, PCons(t41529_g, PCons(t76003_g, PCons(t76988_g, NIL)))))
    t77002_tp = t5809_g("!(P:A#B->bool). {p | P p} = {(a,b) | P(a,b)}")
    t77003_ar = (t77002_tp, t77001_tp)
    t9927_g(t77003_ar)
end
# source sets.ml:1118:1988910
const t77004_g = let
    t77005_tp = t17435_g(PCons(t76589_g, NIL))
    t77006_tp = t5809_g("!P:(A->bool)->bool.\n       P {} /\\ (!a s. ~(a IN s) ==> P(a INSERT s))\n       ==> !s. P s")
    t77007_ar = (t77006_tp, t77005_tp)
    t9927_g(t77007_ar)
end
# source sets.ml:1124:1989060
const t77008_g = let
    t77009_ar = ((t76218_g))(NIL)
    t77010_ar = t11320_g(PCons(t76194_g, NIL))
    t77011_tp = (((t8548_g))(t77010_ar))(t77009_ar)
    t77012_tp = t5809_g("!P:A->bool. UNIONS {{x} | P x} = {x | P x}")
    t77013_ar = (t77012_tp, t77011_tp)
    t9927_g(t77013_ar)
end
# source sets.ml:1128:1989184
const t77014_g = let
    t77015_ar = ((t76218_g))(NIL)
    t77016_ar = t11320_g(PCons(t76194_g, NIL))
    t77017_tp = (((t8548_g))(t77016_ar))(t77015_ar)
    t77018_tp = t5809_g("!s:A->bool. UNIONS {{x} | x IN s} = s")
    t77019_ar = (t77018_tp, t77017_tp)
    t9927_g(t77019_ar)
end
# source sets.ml:1132:1989299
const t77020_g = let
    t77021_ar = ((t76218_g))(NIL)
    t77022_ar = t11320_g(PCons(t76184_g, NIL))
    t77023_tp = (((t8548_g))(t77022_ar))(t77021_ar)
    t77024_tp = t5809_g("!(f:A->B) s.\n        ~(s = {}) /\\\n        (!x y. x IN UNIONS s /\\ y IN UNIONS s /\\ f x = f y ==> x = y)\n        ==> IMAGE f (INTERS s) = INTERS(IMAGE (IMAGE f) s)")
    t77025_ar = (t77024_tp, t77023_tp)
    t9927_g(t77025_ar)
end
# source sets.ml:1139:1989539
const t77026_g = let
    t77027_ar = ((t76218_g))(NIL)
    t77028_ar = t11320_g(PCons(t76194_g, NIL))
    t77029_tp = (((t8548_g))(t77028_ar))(t77027_ar)
    t77030_tp = t5809_g("!(u:A->bool) s. u DIFF INTERS s = UNIONS {u DIFF t | t IN s}")
    t77031_ar = (t77030_tp, t77029_tp)
    t9927_g(t77031_ar)
end
# source sets.ml:1143:1989676
const t77032_g = let
    t77033_ar = ((t76218_g))(NIL)
    t77034_c = ((t6377_g))(t77026_g)
    t77035_ar = PCons(t77034_c, NIL)
    t77036_ar = t11320_g(t77035_ar)
    t77037_tp = (((t8548_g))(t77036_ar))(t77033_ar)
    t77038_tp = t5809_g("!s. INTERS s = UNIV DIFF (UNIONS {(:A) DIFF t | t IN s})")
    t77039_ar = (t77038_tp, t77037_tp)
    t9927_g(t77039_ar)
end
# source sets.ml:1147:1989815
const t77040_g = let
    t77041_ar = t17435_g(NIL)
    t77042_ar = t11320_g(PCons(t76082_g, PCons(t76074_g, PCons(t76094_g, PCons(t76204_g, PCons(t76003_g, NIL))))))
    t77043_ar = t11311_g(t282_g, PCons(t75995_g, NIL))
    t77044_ar = (((t8548_g))(t9225_g))(t77043_ar)
    t77045_ar = (((t8548_g))(t77044_ar))(t77042_ar)
    t77046_tp = (((t8548_g))(t77045_ar))(t77041_ar)
    t77047_tp = t5809_g("!s. UNIONS s = UNIV DIFF (INTERS {(:A) DIFF t | t IN s})")
    t77048_ar = (t77047_tp, t77046_tp)
    t9927_g(t77048_ar)
end
# source sets.ml:1153:1990046
const t77049_g = let
    t77050_ar = ((t76218_g))(NIL)
    t77051_ar = t11320_g(PCons(t76194_g, NIL))
    t77052_tp = (((t8548_g))(t77051_ar))(t77050_ar)
    t77053_tp = t5809_g("!s t:A->bool. UNIONS s DIFF t = UNIONS {x DIFF t | x IN s}")
    t77054_ar = (t77053_tp, t77052_tp)
    t9927_g(t77054_ar)
end
# source sets.ml:1157:1990181
const t77055_g = let
    t77056_ar = ((t76218_g))(NIL)
    t77057_ar = t11320_g(PCons(t76204_g, NIL))
    t77058_tp = (((t8548_g))(t77057_ar))(t77056_ar)
    t77059_tp = t5809_g("!(u:A->bool) s. u DIFF UNIONS s = u INTER INTERS {u DIFF t | t IN s}")
    t77060_ar = (t77059_tp, t77058_tp)
    t9927_g(t77060_ar)
end
# source sets.ml:1161:1990326
const t77061_g = let
    t77062_ar = ((t76218_g))(NIL)
    t77063_ar = t11320_g(PCons(t76204_g, NIL))
    t77064_tp = (((t8548_g))(t77063_ar))(t77062_ar)
    t77065_tp = t5809_g("!(u:A->bool) s. ~(s = {}) ==> u DIFF UNIONS s = INTERS {u DIFF t | t IN s}")
    t77066_ar = (t77065_tp, t77064_tp)
    t9927_g(t77066_ar)
end
# source sets.ml:1165:1990486
const t77067_g = let
    t77068_ar = t17435_g(NIL)
    t77069_ar = t11320_g(PCons(t13922_g, PCons(t14127_g, NIL)))
    t77070_ar = t5809_g("b:B")
    t77071_ar = ((t9222_g))(t77070_ar)
    t77072_ar = t11320_g(PCons(t76082_g, PCons(t76003_g, NIL)))
    t77073_ar = t11320_g(PCons(t76930_g, PCons(t76184_g, PCons(t76174_g, PCons(t76194_g, NIL)))))
    t77074_ar = t11311_g(t282_g, PCons(t75995_g, NIL))
    t77075_ar = ((t8574_g))(t9225_g)
    t77076_ar = (((t8548_g))(t77075_ar))(t77074_ar)
    t77077_ar = (((t8548_g))(t77076_ar))(t77073_ar)
    t77078_ar = (((t8548_g))(t77077_ar))(t77072_ar)
    t77079_ar = (((t8548_g))(t77078_ar))(t77071_ar)
    t77080_ar = (((t8548_g))(t77079_ar))(t77069_ar)
    t77081_tp = (((t8548_g))(t77080_ar))(t77068_ar)
    t77082_tp = t5809_g("!f:A->(B->bool)->bool s.\n        INTERS { UNIONS(f x) | x IN s} =\n        UNIONS { INTERS {g x | x IN s} |g| !x. x IN s ==> g x IN f x}")
    t77083_ar = (t77082_tp, t77081_tp)
    t9927_g(t77083_ar)
end
# source sets.ml:1175:1990925
const t77084_g = let
    t77085_ar = (((t8824_g))(t76218_g))(NIL)
    t77086_ar = ((t11330_g))(PCons(t76815_g, PCons(t76494_g, PCons(t76204_g, NIL))))
    t77087_ar = ((t8574_g))(t9550_g)
    t77088_ar = (((t8548_g))(t77087_ar))(t14101_g)
    t77089_ar = (((t8548_g))(t77088_ar))(t77086_ar)
    t77090_tp = (((t8548_g))(t77089_ar))(t77085_ar)
    t77091_tp = t5809_g("(!f s:A->bool.\n        s INTER INTERS f =\n        if f = {} then s else INTERS {s INTER t | t IN f}) /\\\n   (!f s:A->bool.\n        INTERS f INTER s =\n        if f = {} then s else INTERS {t INTER s | t IN f})")
    t77092_ar = (t77091_tp, t77090_tp)
    t9927_g(t77092_ar)
end
# source sets.ml:1186:1991286
const t77093_g = let
    t77094_ar = t17435_g(NIL)
    t77095_c = ((t6377_g))(t14127_g)
    t77096_c = PCons(t77095_c, NIL)
    t77097_ar = PCons(t11672_g, t77096_c)
    t77098_ar = t11320_g(t77097_ar)
    t77099_ar = t11320_g(PCons(t13844_g, PCons(t13766_g, PCons(t13812_g, NIL))))
    t77100_ar = t5809_g("(p <=> q) <=> (~p <=> ~q)")
    t77101_c = ((t14044_g))(t77100_ar)
    t77102_ar = PCons(t77101_c, NIL)
    t77103_ar = t11326_g(t77102_ar)
    t77104_ar = t11320_g(PCons(t76090_g, PCons(t76003_g, NIL)))
    t77105_ar = t11320_g(PCons(t76930_g, PCons(t76184_g, PCons(t76174_g, PCons(t76204_g, NIL)))))
    t77106_ar = t11311_g(t282_g, PCons(t75995_g, NIL))
    t77107_ar = ((t8574_g))(t9225_g)
    t77108_ar = (((t8548_g))(t77107_ar))(t77106_ar)
    t77109_ar = (((t8548_g))(t77108_ar))(t77105_ar)
    t77110_ar = (((t8548_g))(t77109_ar))(t77104_ar)
    t77111_ar = (((t8548_g))(t77110_ar))(t9225_g)
    t77112_ar = (((t8548_g))(t77111_ar))(t77103_ar)
    t77113_ar = (((t8548_g))(t77112_ar))(t77099_ar)
    t77114_ar = (((t8548_g))(t77113_ar))(t77098_ar)
    t77115_tp = (((t8548_g))(t77114_ar))(t77094_ar)
    t77116_tp = t5809_g("!f:A->(B->bool)->bool s.\n        UNIONS { INTERS(f x) | x IN s} =\n        INTERS { UNIONS {g x | x IN s} |g| !x. x IN s ==> g x IN f x}")
    t77117_ar = (t77116_tp, t77115_tp)
    t9927_g(t77117_ar)
end
# source sets.ml:1197:1991832
const t77118_g = let
    t77119_ar = ((t76218_g))(NIL)
    t77120_ar = t5809_g("(?s. f = {s}) <=> ~(f = {}) /\\ !s t. s IN f /\\ t IN f ==> s = t")
    t77121_c = t76249_g(t77120_ar)
    t77122_ar = PCons(t77121_c, NIL)
    t77123_ar = t11320_g(t77122_ar)
    t77124_tp = (((t8548_g))(t77123_ar))(t77119_ar)
    t77125_tp = t5809_g("!f:(A->bool)->bool. UNIONS f = INTERS f <=> ?s. f = {s}")
    t77126_ar = (t77125_tp, t77124_tp)
    t9927_g(t77126_ar)
end
# source sets.ml:1203:1992036
const t77127_g = let
    t77128_ar = ((t76218_g))(NIL)
    t77129_ar = t11320_g(PCons(t77118_g, NIL))
    t77130_tp = (((t8548_g))(t77129_ar))(t77128_ar)
    t77131_tp = t5809_g("!P. (?!s:A->bool. P s) <=> UNIONS {s | P s} = INTERS {s | P s}")
    t77132_ar = (t77131_tp, t77130_tp)
    t9927_g(t77132_ar)
end
# source sets.ml:1207:1992195
const t77133_g = let
    t77134_ar = ((t76218_g))(NIL)
    t77135_ar = t11320_g(PCons(t76184_g, NIL))
    t77136_tp = (((t8548_g))(t77135_ar))(t77134_ar)
    t77137_tp = t5809_g("!(f:A->B) g. IMAGE f (INTERS g) SUBSET INTERS (IMAGE (IMAGE f) g)")
    t77138_ar = (t77137_tp, t77136_tp)
    t9927_g(t77138_ar)
end
# source sets.ml:1211:1992345
const t77139_g = let
    t77140_tp = ((t76218_g))(NIL)
    t77141_tp = t5809_g("!(f:A->B) s t. IMAGE f (s INTER t) SUBSET IMAGE f s INTER IMAGE f t")
    t77142_ar = (t77141_tp, t77140_tp)
    t9927_g(t77142_ar)
end
# source sets.ml:1215:1992465
const t77143_g = let
    t77144_tp = ((t76218_g))(NIL)
    t77145_tp = t5809_g("!f:A->B s t u.\n        {x | x IN u /\\ f(x) IN IMAGE f s} SUBSET s /\\ t SUBSET u \\/\n        {x | x IN u /\\ f(x) IN IMAGE f t} SUBSET t /\\ s SUBSET u\n        ==> IMAGE f (s INTER t) = IMAGE f s INTER IMAGE f t")
    t77146_ar = (t77145_tp, t77144_tp)
    t9927_g(t77146_ar)
end
# source sets.ml:1222:1992732
const t77147_g = let
    t77148_ar = ((t76218_g))(NIL)
    t77149_ar = t11320_g(PCons(t11517_g, PCons(t11634_g, NIL)))
    t77150_ar = t11326_g(PCons(t11663_g, NIL))
    t77151_ar = t11320_g(PCons(t11723_g, PCons(t76003_g, PCons(t76070_g, NIL))))
    t77152_ar = t11320_g(PCons(t76184_g, PCons(t76090_g, PCons(t76116_g, NIL))))
    t77153_ar = t11326_g(PCons(t75995_g, NIL))
    t77154_ar = (((t8548_g))(t77153_ar))(t77152_ar)
    t77155_ar = (((t8548_g))(t77154_ar))(t77151_ar)
    t77156_ar = (((t8548_g))(t77155_ar))(t77150_ar)
    t77157_ar = (((t8548_g))(t77156_ar))(t77149_ar)
    t77158_tp = (((t8548_g))(t77157_ar))(t77148_ar)
    t77159_tp = t5809_g("~(g = {}) /\\\n     (!t. t IN g ==> t SUBSET u /\\ {x | x IN u /\\ f(x) IN IMAGE f t} SUBSET t)\n     ==> IMAGE f (INTERS g) = INTERS (IMAGE (IMAGE f) g)")
    t77160_ar = (t77159_tp, t77158_tp)
    l77161_lemma = t9927_g(t77160_ar)
    t77162_ar = (((t8824_g))(t76218_g))(NIL)
    t77163_ar = t9360_g(l77161_lemma)
    t77164_c = (((t8548_g))(t77163_ar))(t77162_ar)
    t77165_c = PCons(t77164_c, NIL)
    t77166_ar = (((t8824_g))(t76218_g))(NIL)
    t77167_ar = t5809_g("u:A->bool")
    t77168_ar = ((t9224_g))(t77167_ar)
    t77169_ar = t9360_g(t77143_g)
    t77170_ar = (((t8548_g))(t77169_ar))(t77168_ar)
    t77171_c = (((t8548_g))(t77170_ar))(t77166_ar)
    t77172_ar = PCons(t77171_c, t77165_c)
    t77173_ar = t5809_g("IMAGE f (s INTER t) = IMAGE f s INTER IMAGE f t /\\\n    IMAGE f t = u ==> IMAGE f (s INTER t) = IMAGE f s INTER u")
    t77174_ar = t40917_g(NIL, t77173_ar)
    t77175_ar = t9360_g(t77174_ar)
    t77176_ar = t11320_g(PCons(t76855_g, PCons(t76827_g, NIL)))
    t77177_ar = ((t11330_g))(PCons(t76855_g, PCons(t76815_g, PCons(t76819_g, NIL))))
    t77178_ar = t5809_g("g DELETE (s:A->bool) = {}")
    t77179_ar = t13728_g(t77178_ar)
    t77180_ar = t11320_g(PCons(t76126_g, PCons(t76609_g, NIL)))
    t77181_ar = t5809_g("x IN s ==> s = x INSERT (s DELETE x)")
    t77182_ar = t76249_g(t77181_ar)
    t77183_ar = t8160_g(t77182_ar)
    t77184_ar = (((t301_g))(t8981_g))(t77183_ar)
    t77185_ar = t9571_g(t77184_ar)
    t77186_ar = (((t9434_g))(t9046_g))(t8694_g)
    t77187_ar = t9477_g(t77186_ar)
    t77188_ar = t11320_g(PCons(t11499_g, NIL))
    t77189_c = t17435_g(PCons(l77161_lemma, NIL))
    t77190_c = PCons(t77189_c, NIL)
    t77191_ar = PCons(t8567_g, t77190_c)
    t77192_ar = t5809_g("~(s IN g) ==> g DELETE s = g")
    t77193_c = t76249_g(t77192_ar)
    t77194_ar = PCons(t77193_c, NIL)
    t77195_ar = ((t11397_g))(t77194_ar)
    t77196_ar = t5809_g("(s:A->bool) IN g")
    t77197_ar = t13728_g(t77196_ar)
    t77198_ar = ((t8574_g))(t9225_g)
    t77199_ar = (((t8548_g))(t77198_ar))(t77197_ar)
    t77200_ar = (((t8548_g))(t77199_ar))(t77195_ar)
    t77201_ar = (((t8549_g))(t77200_ar))(t77191_ar)
    t77202_ar = (((t8548_g))(t77201_ar))(t77188_ar)
    t77203_ar = (((t8548_g))(t77202_ar))(t77187_ar)
    t77204_ar = (((t8548_g))(t77203_ar))(t77185_ar)
    t77205_ar = (((t8548_g))(t77204_ar))(t77180_ar)
    t77206_ar = (((t8548_g))(t77205_ar))(t9550_g)
    t77207_ar = (((t8548_g))(t77206_ar))(t77179_ar)
    t77208_ar = (((t8548_g))(t77207_ar))(t77177_ar)
    t77209_ar = (((t8548_g))(t77208_ar))(t77176_ar)
    t77210_ar = (((t8548_g))(t77209_ar))(t77175_ar)
    t77211_ar = (((t8548_g))(t77210_ar))(t9267_g)
    t77212_tp = (((t8549_g))(t77211_ar))(t77172_ar)
    t77213_tp = t5809_g("!f:A->B g s u.\n        ~(g = {}) /\\\n        (!t. t IN g ==> t SUBSET u) /\\\n        (!t. t IN g DELETE s ==> {x | x IN u /\\ f(x) IN IMAGE f t} SUBSET t)\n        ==> IMAGE f (INTERS g) = INTERS (IMAGE (IMAGE f) g)")
    t77214_ar = (t77213_tp, t77212_tp)
    t9927_g(t77214_ar)
end
# source sets.ml:1256:1994303
const t77215_g = let
    t77216_tp = ((t76218_g))(NIL)
    t77217_tp = t5809_g("!f:A->B s t.\n        {x | f(x) IN IMAGE f s} SUBSET s \\/ {x | f(x) IN IMAGE f t} SUBSET t\n         ==> IMAGE f (s INTER t) = IMAGE f s INTER IMAGE f t")
    t77218_ar = (t77217_tp, t77216_tp)
    t9927_g(t77218_ar)
end
# source sets.ml:1262:1994509
const t77219_g = let
    t77220_ar = ((t11330_g))(PCons(t76074_g, PCons(t76308_g, NIL)))
    t77221_c = t5809_g("(:A)")
    t77222_c = PCons(t77221_c, NIL)
    t77223_c = t5809_g("s:A->bool")
    t77224_ar = PCons(t77223_c, t77222_c)
    t77225_ar = t8592_g(t9224_g, t77224_ar)
    t77226_ar = t9360_g(t77147_g)
    t77227_ar = ((t8574_g))(t9550_g)
    t77228_ar = (((t8548_g))(t77227_ar))(t77226_ar)
    t77229_ar = (((t8548_g))(t77228_ar))(t77225_ar)
    t77230_tp = (((t8548_g))(t77229_ar))(t77220_ar)
    t77231_tp = t5809_g("!f:A->B g s.\n        ~(g = {}) /\\ (!t. t IN g DELETE s ==> {x | f(x) IN IMAGE f t} SUBSET t)\n        ==> IMAGE f (INTERS g) = INTERS (IMAGE (IMAGE f) g)")
    t77232_ar = (t77231_tp, t77230_tp)
    t9927_g(t77232_ar)
end
# source sets.ml:1274:1995106
const t77233_g = let
    t77234_ar = ((t11330_g))(NIL)
    t77235_ar = ((t8739_g))(t9360_g)
    t77236_c = (((t8548_g))(t77235_ar))(t77234_ar)
    t77237_c = PCons(t77236_c, NIL)
    t77238_ar = ((t76218_g))(NIL)
    t77239_ar = t5809_g("x:A IN s")
    t77240_ar = ((t9082_g))(t77239_ar)
    t77242_ar = t5809_g("x:A INSERT s = s")
    t77243_ar = (((t9575_g))(t77242_ar))((t77241_a) -> begin
    @nospecialize t77241_a
    return ((t11330_g))(PCons(t77241_a, NIL))
end)
    t77244_ar = (((t8548_g))(t77243_ar))(t77240_ar)
    t77245_c = (((t8548_g))(t77244_ar))(t77238_ar)
    t77246_ar = PCons(t77245_c, t77237_c)
    t77247_ar = t5809_g("x:A IN s")
    t77248_ar = t13728_g(t77247_ar)
    t77249_ar = ((t11330_g))(NIL)
    t77250_ar = ((t8574_g))(t9550_g)
    t77251_ar = ((t11397_g))(PCons(t76053_g, NIL))
    t77252_ar = t9360_g(t76054_g)
    t77253_c = t17435_g(NIL)
    t77254_c = PCons(t77253_c, NIL)
    t77255_ar = PCons(t8567_g, t77254_c)
    t77256_ar = t5809_g("!s:A->bool. FINITE s ==> FINITE s /\\ P s")
    t77257_ar = (((t9575_g))(t77256_ar))(t9046_g)
    t77258_ar = (((t8548_g))(t9225_g))(t9550_g)
    t77259_ar = (((t8548_g))(t77258_ar))(t77257_ar)
    t77260_ar = (((t8549_g))(t77259_ar))(t77255_ar)
    t77261_ar = (((t8548_g))(t77260_ar))(t77252_ar)
    t77262_ar = (((t8548_g))(t77261_ar))(t77251_ar)
    t77263_ar = (((t8548_g))(t77262_ar))(t77250_ar)
    t77264_ar = (((t8548_g))(t77263_ar))(t77249_ar)
    t77265_ar = (((t8548_g))(t77264_ar))(t77248_ar)
    t77266_tp = (((t8549_g))(t77265_ar))(t77246_ar)
    t77267_tp = t5809_g("!P:(A->bool)->bool.\n        P {} /\\ (!x s. P s /\\ ~(x IN s) /\\ FINITE s ==> P(x INSERT s))\n        ==> !s. FINITE s ==> P s")
    t77268_ar = (t77267_tp, t77266_tp)
    t9927_g(t77268_ar)
end
# source sets.ml:1291:1995958
const t77269_g = let
    t77270_tp = t17435_g(NIL)
    t77271_tp = t5809_g("!P f:A->B.\n        (!x y. P x /\\ P y /\\ f x = f y ==> x = y) <=>\n        (!x y. P x /\\ P y ==> (f x = f y <=> x = y))")
    t77272_ar = (t77271_tp, t77270_tp)
    t9927_g(t77272_ar)
end
# source sets.ml:1297:1996128
const t77273_g = let
    t77274_tp = t17435_g(NIL)
    t77275_tp = t5809_g("!f:A->B. (!x y. f x = f y ==> x = y) <=> (!x y. f x = f y <=> x = y)")
    t77276_ar = (t77275_tp, t77274_tp)
    t9927_g(t77276_ar)
end
# source sets.ml:1301:1996246
const t77277_g = let
    t77278_tp = t11320_g(PCons(t13922_g, PCons(t14127_g, NIL)))
    t77279_tp = t5809_g("!(f:A->B) t.\n        (!y. y IN t ==> ?x. x IN s /\\ (f(x) = y)) <=>\n        (?g. !y. y IN t ==> g(y) IN s /\\ (f(g(y)) = y))")
    t77280_ar = (t77279_tp, t77278_tp)
    t9927_g(t77280_ar)
end
# source sets.ml:1307:1996466
const t77281_g = let
    t77282_ar = t5809_g("(!x. x IN s ==> (g(f(x)) = x)) <=>\n    (!y x. x IN s /\\ (y = (f:A->B) x) ==> (g y = x))")
    l77283_lemma = t17440_g(NIL, t77282_ar)
    t77284_ar = t17435_g(NIL)
    t77285_c = ((t6377_g))(t14127_g)
    t77286_c = PCons(t77285_c, NIL)
    t77287_ar = PCons(l77283_lemma, t77286_c)
    t77288_ar = t11320_g(t77287_ar)
    t77289_tp = (((t8548_g))(t77288_ar))(t77284_ar)
    t77290_tp = t5809_g("!(f:A->B) s. (!x y. x IN s /\\ y IN s /\\ (f x = f y) ==> (x = y)) <=>\n         (?g. !x. x IN s ==> (g(f(x)) = x))")
    t77291_ar = (t77290_tp, t77289_tp)
    t9927_g(t77291_ar)
end
# source sets.ml:1315:1996799
const t77292_g = let
    t77293_ar = ((t40975_g))(NIL)
    t77294_ar = t11320_g(PCons(t11517_g, PCons(t11720_g, PCons(t76150_g, NIL))))
    t77295_ar = t11441_g("t")
    t77296_ar = ((t8574_g))(t9550_g)
    t77297_ar = (((t8548_g))(t77296_ar))(t77295_ar)
    t77298_ar = (((t8548_g))(t77297_ar))(t77294_ar)
    t77299_tp = (((t8548_g))(t77298_ar))(t77293_ar)
    t77300_tp = t5809_g("!(f:A->B) (g:C->D) (p:A->C) (q:B->D) s t s'.\n        (!x. x IN s ==> f x IN s') /\\\n        (!x y. x IN s' /\\ y IN s' /\\ q x = q y ==> x = y) /\\\n        (!x y. x IN s /\\ y IN s /\\ p x = p y ==> x = y) /\\\n        IMAGE p s = t /\\\n        (!x. x IN s ==> q(f x) = g(p x))\n        ==> ((!x y. x IN s /\\ y IN s /\\ f x = f y ==> x = y) <=>\n             (!x y. x IN t /\\ y IN t /\\ g x = g y ==> x = y))")
    t77301_ar = (t77300_tp, t77299_tp)
    t9927_g(t77301_ar)
end
# source sets.ml:1328:1997374
const t77302_g = let
    t77303_ar = ((t17434_g))(NIL)
    t77304_ar = t11320_g(PCons(t11705_g, NIL))
    t77305_ar = t11320_g(PCons(t77281_g, PCons(t77277_g, NIL)))
    t77306_ar = ((t8574_g))(t9225_g)
    t77307_ar = (((t8548_g))(t77306_ar))(t9020_g)
    t77308_ar = (((t8548_g))(t77307_ar))(t77305_ar)
    t77309_ar = (((t8548_g))(t77308_ar))(t77304_ar)
    t77310_ar = (((t8548_g))(t77309_ar))(t8963_g)
    t77311_ar = (((t8548_g))(t77310_ar))(t8903_g)
    t77312_ar = (((t8548_g))(t77311_ar))(t9062_g)
    t77313_tp = (((t8548_g))(t77312_ar))(t77303_ar)
    t77314_tp = t5809_g("!(f:A->B) s t.\n        (!x. x IN s ==> f(x) IN t)\n        ==> ((!x y. x IN s /\\ y IN s /\\ f(x) = f(y) ==> x = y) /\\\n             (!y. y IN t ==> ?x. x IN s /\\ f x = y) <=>\n            ?g. (!y. y IN t ==> g(y) IN s) /\\\n                (!y. y IN t ==> (f(g(y)) = y)) /\\\n                (!x. x IN s ==> (g(f(x)) = x)))")
    t77315_ar = (t77314_tp, t77313_tp)
    t9927_g(t77315_ar)
end
# source sets.ml:1341:1997956
const t77316_g = let
    t77317_tp = ((t40967_g))(NIL)
    t77318_tp = t5809_g("!f:A->B. (!y. ?x. f(x) = y) <=> (?g. !y. f(g(y)) = y)")
    t77319_ar = (t77318_tp, t77317_tp)
    t9927_g(t77319_ar)
end
# source sets.ml:1345:1998068
const t77320_g = let
    t77321_c = t5809_g("UNIV:A->bool")
    t77322_c = PCons(t77321_c, NIL)
    t77323_c = t5809_g("f:A->B")
    t77324_ar = PCons(t77323_c, t77322_c)
    t77325_ar = t6879_g(t77324_ar, t77281_g)
    l77326_th = (((t11270_g))(PCons(t76074_g, NIL)))(t77325_ar)
    t77327_tp = t11320_g(PCons(l77326_th, NIL))
    t77328_tp = t5809_g("!f:A->B. (!x y. f x = f y ==> x = y) <=> (?g. !x. g(f(x)) = x)")
    t77329_ar = (t77328_tp, t77327_tp)
    t9927_g(t77329_ar)
end
# source sets.ml:1351:1998294
const t77330_g = let
    t77331_ar = t11320_g(PCons(t76074_g, NIL))
    t77332_c = t5809_g("(:B)")
    t77333_c = PCons(t77332_c, NIL)
    t77334_c = t5809_g("(:A)")
    t77335_c = PCons(t77334_c, t77333_c)
    t77336_c = t5809_g("f:A->B")
    t77337_ar = PCons(t77336_c, t77335_c)
    t77338_ar = t6879_g(t77337_ar, t77302_g)
    t77339_ar = ((t9046_g))(t77338_ar)
    t77340_ar = (((t8548_g))(t9225_g))(t77339_ar)
    t77341_tp = (((t8548_g))(t77340_ar))(t77331_ar)
    t77342_tp = t5809_g("!f:A->B.\n       (!x y. f(x) = f(y) ==> x = y) /\\ (!y. ?x. f x = y) <=>\n       ?g. (!y. f(g(y)) = y) /\\ (!x. g(f(x)) = x)")
    t77343_ar = (t77342_tp, t77341_tp)
    t9927_g(t77343_ar)
end
# source sets.ml:1359:1998584
const t77344_g = let
    t77345_ar = t17435_g(NIL)
    t77346_c = ((t6377_g))(t14127_g)
    t77347_ar = PCons(t77346_c, NIL)
    t77348_ar = t11320_g(t77347_ar)
    t77349_ar = t5809_g("(!x. P x ==> f(x) = g(k x)) <=> (!y x. P x /\\ y = k x ==> f x = g y)")
    t77350_c = t17440_g(NIL, t77349_ar)
    t77351_ar = PCons(t77350_c, NIL)
    t77352_ar = t11326_g(t77351_ar)
    t77353_ar = (((t8548_g))(t77352_ar))(t77348_ar)
    t77354_tp = (((t8548_g))(t77353_ar))(t77345_ar)
    t77355_tp = t5809_g("!P (f:A->B) (g:A->C).\n        (!x y. P x /\\ P y /\\ g x = g y ==> f x = f y) <=>\n        (?h. !x. P x ==> f(x) = h(g x))")
    t77356_ar = (t77355_tp, t77354_tp)
    t9927_g(t77356_ar)
end
# source sets.ml:1367:1998906
const t77357_g = let
    t77358_ar = t5809_g("\\x. T")
    t77359_ar = t6857_g(t77358_ar, t77344_g)
    t77360_ar = (((t11270_g))(NIL))(t77359_ar)
    t77361_c = ((t6377_g))(t77360_ar)
    t77362_c = PCons(t77361_c, NIL)
    t77363_c = PCons(t14248_g, t77362_c)
    t77364_ar = PCons(t13527_g, t77363_c)
    t77365_tp = t11320_g(t77364_ar)
    t77366_tp = t5809_g("!(f:A->B) (g:A->C). (!x y. g x = g y ==> f x = f y) <=> ?h. f = h o g")
    t77367_ar = (t77366_tp, t77365_tp)
    t9927_g(t77367_ar)
end
# source sets.ml:1372:1999119
const t77368_g = let
    t77369_ar = t17435_g(NIL)
    t77370_c = ((t6377_g))(t14127_g)
    t77371_ar = PCons(t77370_c, NIL)
    t77372_ar = t11320_g(t77371_ar)
    t77373_tp = (((t8548_g))(t77372_ar))(t77369_ar)
    t77374_tp = t5809_g("!P (f:A->C) (g:B->C).\n        (!x. P x ==> ?y. g(y) = f(x)) <=>\n        (?h. !x. P x ==> f(x) = g(h x))")
    t77375_ar = (t77374_tp, t77373_tp)
    t9927_g(t77375_ar)
end
# source sets.ml:1378:1999319
const t77376_g = let
    t77377_ar = t17435_g(NIL)
    t77378_c = ((t6377_g))(t14127_g)
    t77379_c = PCons(t77378_c, NIL)
    t77380_c = PCons(t14248_g, t77379_c)
    t77381_ar = PCons(t13527_g, t77380_c)
    t77382_ar = t11320_g(t77381_ar)
    t77383_tp = (((t8548_g))(t77382_ar))(t77377_ar)
    t77384_tp = t5809_g("!(f:A->C) (g:B->C). (!x. ?y. g(y) = f(x)) <=> ?h. f = g o h")
    t77385_ar = (t77384_tp, t77383_tp)
    t9927_g(t77385_ar)
end
# source sets.ml:1382:1999490
const t77386_g = let
    t77387_ar = t17435_g(NIL)
    t77391_ar = t9477_g((t77388_a) -> begin
    @nospecialize t77388_a
        t77389_c = ((t6377_g))(t77388_a)
        t77390_ar = PCons(t77389_c, NIL)
    return t11326_g(t77390_ar)
end)
    t77392_c = t17435_g(NIL)
    t77393_ar = PCons(t77392_c, PCons(t8567_g, NIL))
    t77394_ar = (((t8548_g))(t9225_g))(t9062_g)
    t77395_ar = (((t8549_g))(t77394_ar))(t77393_ar)
    t77396_ar = (((t8548_g))(t77395_ar))(t77391_ar)
    t77397_tp = (((t8548_g))(t77396_ar))(t77387_ar)
    t77398_tp = t5809_g("!f:A->B. (!y. ?x. f x = y) <=> (!P. (!x. P(f x)) <=> (!y. P y))")
    t77399_ar = (t77398_tp, t77397_tp)
    t9927_g(t77399_ar)
end
# source sets.ml:1387:1999720
const t77400_g = let
    t77401_ar = t17435_g(NIL)
    t77402_ar = t5809_g("\\y:B. !x:A. ~(f x = y)")
    t77403_ar = ((t6794_g))(t77402_ar)
    t77404_ar = (((t301_g))(t9046_g))(t77403_ar)
    t77405_ar = t9477_g(t77404_ar)
    t77406_c = t17435_g(NIL)
    t77407_ar = PCons(t77406_c, PCons(t8567_g, NIL))
    t77408_ar = (((t8548_g))(t9225_g))(t9062_g)
    t77409_ar = (((t8549_g))(t77408_ar))(t77407_ar)
    t77410_ar = (((t8548_g))(t77409_ar))(t77405_ar)
    t77411_tp = (((t8548_g))(t77410_ar))(t77401_ar)
    t77412_tp = t5809_g("!f:A->B. (!y. ?x. f x = y) <=> (!P. (?x. P(f x)) <=> (?y. P y))")
    t77413_ar = (t77412_tp, t77411_tp)
    t9927_g(t77413_ar)
end
# source sets.ml:1392:1999953
const t77414_g = let
    t77415_ar = t17435_g(NIL)
    t77416_ar = t5809_g("\\y:B. T")
    t77417_ar = ((t6794_g))(t77416_ar)
    t77418_ar = (((t301_g))(t9046_g))(t77417_ar)
    t77419_c = t9477_g(t77418_ar)
    t77420_c = PCons(t77419_c, NIL)
    t77421_ar = PCons(t8567_g, t77420_c)
    t77422_ar = t11320_g(PCons(t75995_g, PCons(t76116_g, PCons(t76003_g, NIL))))
    t77423_ar = (((t8548_g))(t9225_g))(t77422_ar)
    t77424_ar = (((t8548_g))(t77423_ar))(t9062_g)
    t77425_ar = (((t8549_g))(t77424_ar))(t77421_ar)
    t77426_tp = (((t8548_g))(t77425_ar))(t77415_ar)
    t77427_tp = t5809_g("!f:A->B. (!y. ?x. f x = y) <=> (!P. IMAGE f {x | P(f x)} = {x | P x})")
    t77428_ar = (t77427_tp, t77426_tp)
    t9927_g(t77428_ar)
end
# source sets.ml:1398:2000212
const t77429_g = let
    t77430_ar = (((t8824_g))(t76218_g))(NIL)
    t77431_ar = t5809_g("IMAGE (g:B->A) (IMAGE (f:A->B) s)")
    t77432_ar = ((t9224_g))(t77431_ar)
    t77433_c = (((t8548_g))(t77432_ar))(t77430_ar)
    t77434_c = PCons(t77433_c, NIL)
    t77435_ar = ((t76218_g))(NIL)
    t77436_c = ((t6377_g))(t77277_g)
    t77437_ar = PCons(t77436_c, NIL)
    t77438_ar = t11320_g(t77437_ar)
    t77439_c = (((t8548_g))(t77438_ar))(t77435_ar)
    t77440_ar = PCons(t77439_c, t77434_c)
    t77441_ar = t5809_g("?g. !y. y IN IMAGE (f:A->B) s ==> g(y) IN s /\\ f(g(y)) = y")
    t77442_ar = (((t9575_g))(t77441_ar))(t9517_g)
    t77443_ar = ((t8574_g))(t9225_g)
    t77444_ar = (((t8548_g))(t77443_ar))(t77442_ar)
    t77445_tp = (((t8549_g))(t77444_ar))(t77440_ar)
    t77446_tp = t5809_g("!f:A->B s.\n     ?t. t SUBSET s /\\\n         IMAGE f s = IMAGE f t /\\\n         (!x y. x IN t /\\ y IN t /\\ f x = f y ==> x = y)")
    t77447_ar = (t77446_tp, t77445_tp)
    t9927_g(t77447_ar)
end
# source sets.ml:1414:2000894
const t77448_g = let
    t77449_tp = t11320_g(PCons(t76053_g, NIL))
    t77450_tp = t5809_g("FINITE ({}:A->bool)")
    t77451_ar = (t77450_tp, t77449_tp)
    t9927_g(t77451_ar)
end
# source sets.ml:1418:2000976
const t77452_g = let
    t77453_ar = ((t76218_g))(NIL)
    t77454_ar = t5809_g("~(x:A IN t)")
    t77455_ar = ((t9082_g))(t77454_ar)
    t77456_ar = t5809_g("t SUBSET x:A INSERT u")
    t77457_ar = ((t9082_g))(t77456_ar)
    t77458_ar = ((t8739_g))(t9360_g)
    t77459_ar = (((t8548_g))(t77458_ar))(t77457_ar)
    t77460_ar = (((t8548_g))(t77459_ar))(t77455_ar)
    t77461_c = (((t8548_g))(t77460_ar))(t77453_ar)
    t77462_c = PCons(t77461_c, NIL)
    t77463_c = ((t11330_g))(NIL)
    t77464_c = PCons(t77463_c, NIL)
    t77465_ar = ((t76218_g))(NIL)
    t77466_ar = t5809_g("x:A IN t")
    t77467_ar = ((t9082_g))(t77466_ar)
    t77468_c = (((t8548_g))(t77467_ar))(t77465_ar)
    t77469_ar = PCons(t77468_c, t77464_c)
    t77470_ar = t5809_g("x:A INSERT (t DELETE x) = t")
    t77471_ar = (((t9575_g))(t77470_ar))(t8984_g)
    t77472_c = (((t8549_g))(t77471_ar))(t77469_ar)
    t77473_ar = PCons(t77472_c, t77462_c)
    t77474_ar = t5809_g("x:A IN t")
    t77475_ar = t13728_g(t77474_ar)
    t77476_c = (((t8549_g))(t77475_ar))(t77473_ar)
    t77477_c = PCons(t77476_c, NIL)
    t77478_ar = ((t76218_g))(NIL)
    t77479_ar = t5809_g("t SUBSET (x:A INSERT u)")
    t77480_ar = ((t9082_g))(t77479_ar)
    t77481_ar = ((t8739_g))(t9360_g)
    t77482_ar = ((t6576_g))(t76053_g)
    t77483_ar = t9360_g(t77482_ar)
    t77484_ar = (((t8548_g))(t77483_ar))(t77481_ar)
    t77485_ar = (((t8548_g))(t77484_ar))(t77480_ar)
    t77486_c = (((t8548_g))(t77485_ar))(t77478_ar)
    t77487_ar = PCons(t77486_c, t77477_c)
    t77488_ar = t5809_g("FINITE((x:A) INSERT (t DELETE x))")
    t77489_ar = (((t9575_g))(t77488_ar))(t8694_g)
    t77490_ar = t5809_g("t:A->bool")
    t77491_ar = ((t9222_g))(t77490_ar)
    t77492_ar = t5809_g("u:A->bool")
    t77493_ar = ((t9222_g))(t77492_ar)
    t77494_ar = t5809_g("x:A")
    t77495_ar = ((t9222_g))(t77494_ar)
    t77496_c = t17435_g(PCons(t76304_g, PCons(t76053_g, NIL)))
    t77497_ar = PCons(t77496_c, PCons(t8567_g, NIL))
    t77498_ar = t9360_g(t76054_g)
    t77499_ar = t11320_g(PCons(t11720_g, NIL))
    t77500_ar = t11320_g(PCons(t11517_g, NIL))
    t77501_ar = t11326_g(PCons(t11663_g, NIL))
    t77502_ar = (((t8548_g))(t77501_ar))(t77500_ar)
    t77503_ar = (((t8548_g))(t77502_ar))(t77499_ar)
    t77504_ar = (((t8548_g))(t77503_ar))(t77498_ar)
    t77505_ar = (((t8548_g))(t77504_ar))(t9267_g)
    t77506_ar = (((t8549_g))(t77505_ar))(t77497_ar)
    t77507_ar = (((t8548_g))(t77506_ar))(t77495_ar)
    t77508_ar = (((t8548_g))(t77507_ar))(t77493_ar)
    t77509_ar = (((t8548_g))(t77508_ar))(t9020_g)
    t77510_ar = (((t8548_g))(t77509_ar))(t77491_ar)
    t77511_ar = (((t8548_g))(t77510_ar))(t9020_g)
    t77512_ar = (((t8548_g))(t77511_ar))(t77489_ar)
    t77513_tp = (((t8549_g))(t77512_ar))(t77487_ar)
    t77514_tp = t5809_g("!(s:A->bool) t. FINITE t /\\ s SUBSET t ==> FINITE s")
    t77515_ar = (t77514_tp, t77513_tp)
    t9927_g(t77515_ar)
end
# source sets.ml:1437:2001896
const t77516_g = let
    t77517_tp = t17435_g(PCons(t76320_g, PCons(t77452_g, NIL)))
    t77518_tp = t5809_g("!s:A->bool P. FINITE s ==> FINITE {x | x IN s /\\ P x}")
    t77519_ar = (t77518_tp, t77517_tp)
    t9927_g(t77519_ar)
end
# source sets.ml:1441:2002031
const t77520_g = let
    t77521_c = t17435_g(PCons(t76053_g, NIL))
    t77522_c = PCons(t77521_c, NIL)
    t77523_c = ((t76218_g))(NIL)
    t77524_ar = PCons(t77523_c, t77522_c)
    t77526_ar = t5809_g("!x s t. (x:A INSERT s) UNION t = x INSERT (s UNION t)")
    t77527_ar = (((t9575_g))(t77526_ar))((t77525_a) -> begin
    @nospecialize t77525_a
    return t11320_g(PCons(t77525_a, NIL))
end)
    t77528_ar = t11320_g(PCons(t76378_g, NIL))
    t77529_ar = t9360_g(t76054_g)
    t77530_ar = t11320_g(PCons(t11720_g, NIL))
    t77531_ar = t11320_g(PCons(t11517_g, NIL))
    t77532_ar = (((t8548_g))(t77531_ar))(t77530_ar)
    t77533_ar = (((t8548_g))(t77532_ar))(t77529_ar)
    t77534_ar = (((t8548_g))(t77533_ar))(t77528_ar)
    t77535_ar = (((t8548_g))(t77534_ar))(t77527_ar)
    t77536_tp = (((t8549_g))(t77535_ar))(t77524_ar)
    t77537_tp = t5809_g("!(s:A->bool) t. FINITE s /\\ FINITE t ==> FINITE (s UNION t)")
    t77538_ar = (t77537_tp, t77536_tp)
    t9927_g(t77538_ar)
end
# source sets.ml:1450:2002412
const t77539_g = let
    t77540_c = ((t9342_g))(t77520_g)
    t77541_c = PCons(t77540_c, NIL)
    t77542_ar = ((t76218_g))(NIL)
    t77543_ar = ((t11330_g))(NIL)
    t77544_ar = t5809_g("(s:A->bool) UNION t")
    t77545_ar = ((t9224_g))(t77544_ar)
    t77546_ar = t9360_g(t77452_g)
    t77547_ar = ((t8574_g))(t9550_g)
    t77548_ar = (((t8548_g))(t77547_ar))(t77546_ar)
    t77549_ar = (((t8548_g))(t77548_ar))(t77545_ar)
    t77550_ar = (((t8548_g))(t77549_ar))(t77543_ar)
    t77551_c = (((t8548_g))(t77550_ar))(t77542_ar)
    t77552_ar = PCons(t77551_c, t77541_c)
    t77553_ar = ((t8574_g))(t9225_g)
    t77554_ar = (((t8548_g))(t77553_ar))(t9062_g)
    t77555_tp = (((t8549_g))(t77554_ar))(t77552_ar)
    t77556_tp = t5809_g("!(s:A->bool) t. FINITE(s UNION t) <=> FINITE(s) /\\ FINITE(t)")
    t77557_ar = (t77556_tp, t77555_tp)
    t9927_g(t77557_ar)
end
# source sets.ml:1457:2002715
const t77558_g = let
    t77559_tp = t17435_g(PCons(t76482_g, PCons(t77452_g, NIL)))
    t77560_tp = t5809_g("!(s:A->bool) t. FINITE s \\/ FINITE t ==> FINITE (s INTER t)")
    t77561_ar = (t77560_tp, t77559_tp)
    t9927_g(t77561_ar)
end
# source sets.ml:1461:2002850
const t77562_g = let
    t77563_ar = ((t11330_g))(NIL)
    t77564_ar = ((t6576_g))(t76053_g)
    t77565_ar = t9360_g(t77564_ar)
    t77566_c = (((t8548_g))(t77565_ar))(t77563_ar)
    t77567_c = PCons(t77566_c, NIL)
    t77568_ar = ((t76218_g))(NIL)
    t77569_ar = ((t11330_g))(NIL)
    t77570_ar = t5809_g("x:A INSERT s")
    t77571_ar = ((t9224_g))(t77570_ar)
    t77572_ar = t9360_g(t77452_g)
    t77573_ar = (((t8548_g))(t77572_ar))(t77571_ar)
    t77574_ar = (((t8548_g))(t77573_ar))(t77569_ar)
    t77575_c = (((t8548_g))(t77574_ar))(t77568_ar)
    t77576_ar = PCons(t77575_c, t77567_c)
    t77577_ar = ((t8574_g))(t9225_g)
    t77578_ar = (((t8548_g))(t77577_ar))(t9062_g)
    t77579_ar = (((t8548_g))(t77578_ar))(t9020_g)
    t77580_tp = (((t8549_g))(t77579_ar))(t77576_ar)
    t77581_tp = t5809_g("!(s:A->bool) x. FINITE (x INSERT s) <=> FINITE s")
    t77582_ar = (t77581_tp, t77580_tp)
    t9927_g(t77582_ar)
end
# source sets.ml:1469:2003158
const t77583_g = let
    t77584_tp = t11320_g(PCons(t77562_g, PCons(t76053_g, NIL)))
    t77585_tp = t5809_g("!a:A. FINITE {a}")
    t77586_ar = (t77585_tp, t77584_tp)
    t9927_g(t77586_ar)
end
# source sets.ml:1473:2003251
const t77587_g = let
    t77588_ar = (((t8824_g))(t76218_g))(NIL)
    t77589_ar = ((t11330_g))(NIL)
    t77590_ar = t9360_g(t77452_g)
    t77591_ar = ((t8574_g))(t9550_g)
    t77592_ar = (((t8548_g))(t77591_ar))(t77590_ar)
    t77593_ar = (((t8548_g))(t77592_ar))(t77589_ar)
    t77594_tp = (((t8548_g))(t77593_ar))(t77588_ar)
    t77595_tp = t5809_g("!(s:A->bool) x. FINITE s ==> FINITE (s DELETE x)")
    t77596_ar = (t77595_tp, t77594_tp)
    t9927_g(t77596_ar)
end
# source sets.ml:1478:2003434
const t77597_g = let
    t77598_ar = ((t76218_g))(NIL)
    t77599_ar = ((t8710_g))(t9046_g)
    t77601_ar = t5809_g("s DELETE x:A = s")
    t77602_ar = (((t9575_g))(t77601_ar))((t77600_a) -> begin
    @nospecialize t77600_a
    return t11320_g(PCons(t77600_a, NIL))
end)
    t77603_ar = (((t8548_g))(t77602_ar))(t77599_ar)
    t77604_c = (((t8548_g))(t77603_ar))(t77598_ar)
    t77605_c = PCons(t77604_c, NIL)
    t77606_ar = ((t76218_g))(NIL)
    t77607_ar = ((t8710_g))(t9046_g)
    t77608_ar = t11320_g(PCons(t77562_g, NIL))
    t77611_ar = t5809_g("s = x INSERT (s DELETE x:A)")
    t77612_ar = (((t9575_g))(t77611_ar))((t77609_a) -> begin
    @nospecialize t77609_a
        t77610_ar = (((t301_g))(t5977_g))(t5977_g)
    return t11311_g(t77610_ar, PCons(t77609_a, NIL))
end)
    t77613_ar = (((t8548_g))(t77612_ar))(t77608_ar)
    t77614_ar = (((t8548_g))(t77613_ar))(t77607_ar)
    t77615_c = (((t8548_g))(t77614_ar))(t77606_ar)
    t77616_ar = PCons(t77615_c, t77605_c)
    t77617_ar = t5809_g("x:A IN s")
    t77618_ar = t13728_g(t77617_ar)
    t77619_ar = t11320_g(PCons(t77587_g, NIL))
    t77620_ar = ((t8574_g))(t9225_g)
    t77621_ar = (((t8548_g))(t77620_ar))(t9062_g)
    t77622_ar = (((t8548_g))(t77621_ar))(t77619_ar)
    t77623_ar = (((t8548_g))(t77622_ar))(t77618_ar)
    t77624_tp = (((t8549_g))(t77623_ar))(t77616_ar)
    t77625_tp = t5809_g("!(s:A->bool) x. FINITE (s DELETE x) <=> FINITE s")
    t77626_ar = (t77625_tp, t77624_tp)
    t9927_g(t77626_ar)
end
# source sets.ml:1488:2003909
const t77627_g = let
    t77628_ar = t17435_g(NIL)
    t77629_ar = t11320_g(PCons(t77539_g, PCons(t76053_g, NIL)))
    t77630_ar = t11320_g(PCons(t76098_g, PCons(t76070_g, PCons(t76733_g, PCons(t76745_g, NIL)))))
    t77631_ar = t9360_g(t76054_g)
    t77632_ar = (((t8548_g))(t77631_ar))(t77630_ar)
    t77633_ar = (((t8548_g))(t77632_ar))(t77629_ar)
    t77634_tp = (((t8548_g))(t77633_ar))(t77628_ar)
    t77635_tp = t5809_g("!s:(A->bool)->bool.\n        FINITE(s) ==> (FINITE(UNIONS s) <=> (!t. t IN s ==> FINITE(t)))")
    t77636_ar = (t77635_tp, t77634_tp)
    t9927_g(t77636_ar)
end
# source sets.ml:1495:2004205
const t77637_g = let
    t77638_c = t11320_g(PCons(t77539_g, PCons(t77562_g, PCons(t76053_g, NIL))))
    t77639_c = PCons(t77638_c, NIL)
    t77640_ar = t17435_g(NIL)
    t77641_ar = t11320_g(PCons(t75995_g, PCons(t76003_g, PCons(t76098_g, PCons(t76078_g, PCons(t76070_g, NIL))))))
    t77642_c = (((t8548_g))(t77641_ar))(t77640_ar)
    t77643_ar = PCons(t77642_c, t77639_c)
    t77645_ar = t5809_g("{y | ?z. z IN (x INSERT s) /\\ (y = (f:A->B) z)} =\n                {y | ?z. z IN s /\\ (y = f z)} UNION {(f x)}")
    t77646_ar = (((t9575_g))(t77645_ar))((t77644_a) -> begin
    @nospecialize t77644_a
    return t11320_g(PCons(t77644_a, NIL))
end)
    t77647_ar = ((t8574_g))(t9225_g)
    t77648_c = (((t11270_g))(NIL))(t76968_g)
    t77649_c = PCons(t77648_c, PCons(t76053_g, NIL))
    t77650_ar = PCons(t76070_g, t77649_c)
    t77651_ar = t11320_g(t77650_ar)
    t77652_ar = t9360_g(t76054_g)
    t77653_ar = (((t8548_g))(t9225_g))(t77652_ar)
    t77654_ar = (((t8548_g))(t77653_ar))(t77651_ar)
    t77655_ar = (((t8548_g))(t77654_ar))(t77647_ar)
    t77656_ar = (((t8548_g))(t77655_ar))(t77646_ar)
    t77657_tp = (((t8549_g))(t77656_ar))(t77643_ar)
    t77658_tp = t5809_g("!(f:A->B) s. FINITE s ==> FINITE {y | ?x. x IN s /\\ (y = f x)}")
    t77659_ar = (t77658_tp, t77657_tp)
    t9927_g(t77659_ar)
end
# source sets.ml:1507:2004773
const t77660_g = let
    t77661_tp = t11320_g(PCons(t76058_g, PCons(t77637_g, NIL)))
    t77662_tp = t5809_g("!(f:A->B) s. FINITE s ==> FINITE (IMAGE f s)")
    t77663_ar = (t77662_tp, t77661_tp)
    t9927_g(t77663_ar)
end
# source sets.ml:1511:2004894
const t77664_g = let
    t77665_ar = (((t8824_g))(t76218_g))(NIL)
    t77666_ar = ((t11397_g))(PCons(t77660_g, NIL))
    t77667_ar = t5809_g("IMAGE (g:B->A) A")
    t77668_ar = ((t9224_g))(t77667_ar)
    t77669_ar = t9360_g(t77452_g)
    t77670_ar = t5809_g("g:B->A")
    t77671_ar = ((t9223_g))(t77670_ar)
    t77672_ar = t9477_g(t77671_ar)
    t77673_ar = t11261_g(t282_g, PCons(t77281_g, NIL))
    t77674_ar = (((t301_g))(t9046_g))(t77673_ar)
    t77675_ar = t9571_g(t77674_ar)
    t77676_ar = ((t8574_g))(t9550_g)
    t77677_ar = (((t8548_g))(t77676_ar))(t77675_ar)
    t77678_ar = (((t8548_g))(t77677_ar))(t77672_ar)
    t77679_ar = (((t8548_g))(t77678_ar))(t77669_ar)
    t77680_ar = (((t8548_g))(t77679_ar))(t77668_ar)
    t77681_ar = (((t8548_g))(t77680_ar))(t77666_ar)
    t77682_tp = (((t8548_g))(t77681_ar))(t77665_ar)
    t77683_tp = t5809_g("!(f:A->B) A s.\n        (!x y. x IN s /\\ y IN s /\\ f(x) = f(y) ==> x = y) /\\\n        FINITE A\n        ==> FINITE {x | x IN s /\\ f(x) IN A}")
    t77684_ar = (t77683_tp, t77682_tp)
    t9927_g(t77684_ar)
end
# source sets.ml:1522:2005338
const t77685_g = let
    t77686_c = ((t11397_g))(PCons(t77627_g, PCons(t77660_g, PCons(t76150_g, NIL))))
    t77687_c = PCons(t77686_c, NIL)
    t77688_ar = ((t76218_g))(NIL)
    t77689_ar = t11320_g(PCons(t76156_g, NIL))
    t77690_ar = t11320_g(PCons(t76003_g, PCons(t76082_g, NIL)))
    t77691_ar = t11311_g(t282_g, PCons(t75995_g, NIL))
    t77692_ar = (((t8548_g))(t77691_ar))(t77690_ar)
    t77693_ar = (((t8548_g))(t77692_ar))(t77689_ar)
    t77694_c = (((t8548_g))(t77693_ar))(t77688_ar)
    t77695_ar = PCons(t77694_c, t77687_c)
    t77696_ar = t5809_g("{x | x IN s /\\ (f:A->B)(x) IN t} =\n    UNIONS (IMAGE (\\a. {x | x IN s /\\ f x = a}) t)")
    t77697_ar = (((t9575_g))(t77696_ar))(t8981_g)
    t77698_ar = ((t8574_g))(t9550_g)
    t77699_ar = (((t8548_g))(t77698_ar))(t77697_ar)
    t77700_tp = (((t8549_g))(t77699_ar))(t77695_ar)
    t77701_tp = t5809_g("!f:A->B s t.\n        FINITE t /\\\n        (!y. y IN t ==> FINITE {x | x IN s /\\ f(x) = y})\n        ==> FINITE {x | x IN s /\\ f(x) IN t}")
    t77702_ar = (t77701_tp, t77700_tp)
    t9927_g(t77702_ar)
end
# source sets.ml:1536:2005874
const t77703_g = let
    t77704_ar = t11320_g(PCons(t76074_g, NIL))
    t77705_c = t5809_g("t:B->bool")
    t77706_c = PCons(t77705_c, NIL)
    t77707_c = t5809_g("(:A)")
    t77708_c = PCons(t77707_c, t77706_c)
    t77709_c = t5809_g("f:A->B")
    t77710_ar = PCons(t77709_c, t77708_c)
    t77711_ar = t6879_g(t77710_ar, t77685_g)
    t77712_ar = ((t9046_g))(t77711_ar)
    t77713_ar = ((t8574_g))(t9225_g)
    t77714_ar = (((t8548_g))(t77713_ar))(t77712_ar)
    t77715_tp = (((t8548_g))(t77714_ar))(t77704_ar)
    t77716_tp = t5809_g("!f:A->B t.\n        FINITE t /\\\n        (!y. y IN t ==> FINITE {x | f(x) = y})\n        ==> FINITE {x | f(x) IN t}")
    t77717_ar = (t77716_tp, t77715_tp)
    t9927_g(t77717_ar)
end
# source sets.ml:1545:2006163
const t77718_g = let
    t77719_ar = ((t76218_g))(NIL)
    t77720_ar = t9360_g(t11536_g)
    t77721_ar = t8160_g(t77664_g)
    t77722_ar = (((t301_g))(t9046_g))(t77721_ar)
    t77723_ar = t9477_g(t77722_ar)
    t77724_ar = t11320_g(PCons(t11520_g, NIL))
    t77725_ar = ((t8710_g))(t9046_g)
    t77726_ar = ((t11397_g))(PCons(t77660_g, NIL))
    t77727_ar = ((t8574_g))(t9550_g)
    t77728_ar = (((t8548_g))(t77727_ar))(t9062_g)
    t77729_ar = (((t8548_g))(t77728_ar))(t77726_ar)
    t77730_ar = (((t8548_g))(t77729_ar))(t77725_ar)
    t77731_ar = (((t8548_g))(t77730_ar))(t77724_ar)
    t77732_ar = (((t8548_g))(t77731_ar))(t77723_ar)
    t77733_ar = (((t8548_g))(t77732_ar))(t77720_ar)
    t77734_ar = (((t8548_g))(t77733_ar))(t8963_g)
    t77735_tp = (((t8548_g))(t77734_ar))(t77719_ar)
    t77736_tp = t5809_g("!(f:A->B) s.\n        (!x y. x IN s /\\ y IN s /\\ f(x) = f(y) ==> x = y)\n        ==> (FINITE(IMAGE f s) <=> FINITE s)")
    t77737_ar = (t77736_tp, t77735_tp)
    t9927_g(t77737_ar)
end
# source sets.ml:1554:2006554
const t77738_g = let
    t77739_ar = t11320_g(PCons(t76074_g, NIL))
    t77740_c = t5809_g("UNIV:A->bool")
    t77741_c = PCons(t77740_c, NIL)
    t77742_c = t5809_g("A:B->bool")
    t77743_c = PCons(t77742_c, t77741_c)
    t77744_c = t5809_g("f:A->B")
    t77745_ar = PCons(t77744_c, t77743_c)
    t77746_ar = t6823_g(t77745_ar, t77664_g)
    t77747_ar = ((t9046_g))(t77746_ar)
    t77748_ar = ((t8574_g))(t9225_g)
    t77749_ar = (((t8548_g))(t77748_ar))(t77747_ar)
    t77750_tp = (((t8548_g))(t77749_ar))(t77739_ar)
    t77751_tp = t5809_g("!(f:A->B) A.\n        (!x y. f(x) = f(y) ==> x = y) /\\ FINITE A\n        ==> FINITE {x | f(x) IN A}")
    t77752_ar = (t77751_tp, t77750_tp)
    t9927_g(t77752_ar)
end
# source sets.ml:1562:2006823
const t77753_g = let
    t77754_c = ((t17434_g))(PCons(t77660_g, PCons(t77452_g, NIL)))
    t77755_c = PCons(t77754_c, NIL)
    t77756_c = (((t8824_g))(t76218_g))(NIL)
    t77757_ar = PCons(t77756_c, t77755_c)
    t77758_ar = t5809_g("IMAGE g s = IMAGE (h:B->C) (IMAGE (f:A->B) s)")
    t77759_ar = (((t9575_g))(t77758_ar))(t8981_g)
    t77760_ar = t5809_g("h:B->C")
    t77761_ar = ((t9223_g))(t77760_ar)
    t77762_ar = t9477_g(t77761_ar)
    t77763_ar = t11261_g(t282_g, PCons(t77344_g, NIL))
    t77764_ar = (((t301_g))(t9046_g))(t77763_ar)
    t77765_ar = t9571_g(t77764_ar)
    t77766_ar = ((t8574_g))(t9550_g)
    t77767_ar = (((t8548_g))(t77766_ar))(t77765_ar)
    t77768_ar = (((t8548_g))(t77767_ar))(t77762_ar)
    t77769_ar = (((t8548_g))(t77768_ar))(t77759_ar)
    t77770_tp = (((t8549_g))(t77769_ar))(t77757_ar)
    t77771_tp = t5809_g("!(f:A->B) (g:A->C) s t.\n        IMAGE f s SUBSET t /\\ FINITE t /\\\n        (!x y. x IN s /\\ y IN s /\\ f x = f y ==> g x = g y)\n        ==> FINITE(IMAGE g s)")
    t77772_ar = (t77771_tp, t77770_tp)
    t9927_g(t77772_ar)
end
# source sets.ml:1573:2007303
const t77773_g = let
    t77774_ar = ((t11330_g))(NIL)
    t77775_ar = t9360_g(t77660_g)
    t77776_c = (((t8548_g))(t77775_ar))(t77774_ar)
    t77777_c = PCons(t77776_c, NIL)
    t77778_c = (((t8824_g))(t76218_g))(NIL)
    t77779_ar = PCons(t77778_c, t77777_c)
    t77780_ar = t5809_g("s = IMAGE (g:B->A) (IMAGE f s)")
    t77781_ar = (((t9575_g))(t77780_ar))(t8981_g)
    t77782_ar = t11320_g(PCons(t76056_g, PCons(t13768_g, NIL)))
    t77783_ar = t5809_g("g:B->A")
    t77784_ar = ((t9223_g))(t77783_ar)
    t77785_ar = t9477_g(t77784_ar)
    t77786_ar = t11320_g(PCons(t11521_g, PCons(t77281_g, NIL)))
    t77787_ar = ((t8574_g))(t9225_g)
    t77788_ar = (((t8548_g))(t77787_ar))(t77786_ar)
    t77789_ar = (((t8548_g))(t77788_ar))(t77785_ar)
    t77790_ar = (((t8548_g))(t77789_ar))(t77782_ar)
    t77791_ar = (((t8548_g))(t77790_ar))(t9020_g)
    t77792_ar = (((t8548_g))(t77791_ar))(t77781_ar)
    t77793_tp = (((t8549_g))(t77792_ar))(t77779_ar)
    t77794_tp = t5809_g("!f:A->B s.\n        INFINITE s /\\ (!x y. x IN s /\\ y IN s /\\ f x = f y ==> x = y)\n        ==> INFINITE (IMAGE f s)")
    t77795_ar = (t77794_tp, t77793_tp)
    t9927_g(t77795_ar)
end
# source sets.ml:1583:2007767
const t77796_g = let
    t77797_tp = t17435_g(PCons(t77773_g, NIL))
    t77798_tp = t5809_g("!f:A->B. (!x y. (f x = f y) ==> (x = y))\n            ==> !s. INFINITE s ==> INFINITE(IMAGE f s)")
    t77799_ar = (t77798_tp, t77797_tp)
    t9927_g(t77799_ar)
end
# source sets.ml:1588:2007931
const t77800_g = let
    t77801_tp = t17435_g(PCons(t76056_g, PCons(t76053_g, NIL)))
    t77802_tp = t5809_g("!s:A->bool. INFINITE(s) ==> ~(s = EMPTY)")
    t77803_ar = (t77802_tp, t77801_tp)
    t9927_g(t77803_ar)
end
# source sets.ml:1592:2008047
const t77804_g = let
    t77805_ar = ((t76218_g))(NIL)
    t77806_ar = ((t11330_g))(PCons(t77539_g, NIL))
    t77807_ar = t5809_g("(t:A->bool) UNION (s DIFF t)")
    t77808_ar = ((t9224_g))(t77807_ar)
    t77809_ar = t9360_g(t77452_g)
    t77810_ar = t11320_g(PCons(t76056_g, NIL))
    t77811_ar = t5809_g("(b /\\ ~c ==> ~a) ==> a /\\ b ==> c")
    t77812_ar = ((t14044_g))(t77811_ar)
    t77813_ar = t9360_g(t77812_ar)
    t77814_ar = ((t8574_g))(t9225_g)
    t77815_ar = (((t8548_g))(t77814_ar))(t77813_ar)
    t77816_ar = (((t8548_g))(t77815_ar))(t77810_ar)
    t77817_ar = (((t8548_g))(t77816_ar))(t9550_g)
    t77818_ar = (((t8548_g))(t77817_ar))(t77809_ar)
    t77819_ar = (((t8548_g))(t77818_ar))(t77808_ar)
    t77820_ar = (((t8548_g))(t77819_ar))(t77806_ar)
    t77821_tp = (((t8548_g))(t77820_ar))(t77805_ar)
    t77822_tp = t5809_g("!s:A->bool t. INFINITE(s) /\\ FINITE(t) ==> INFINITE(s DIFF t)")
    t77823_ar = (t77822_tp, t77821_tp)
    t9927_g(t77823_ar)
end
# source sets.ml:1601:2008409
const t77824_g = let
    t77825_ar = (((t8824_g))(t76218_g))(NIL)
    t77826_ar = t5809_g("IMAGE (g:B->A) s")
    t77827_ar = ((t9224_g))(t77826_ar)
    t77828_ar = t5809_g("g:B->A")
    t77829_ar = ((t9223_g))(t77828_ar)
    t77830_ar = t9477_g(t77829_ar)
    t77831_ar = t11320_g(PCons(t77277_g, NIL))
    t77832_ar = t5809_g("s SUBSET IMAGE f t ==> !x. x IN s ==> ?y. y IN t /\\ f y = x")
    t77833_ar = t76249_g(t77832_ar)
    t77834_ar = t8160_g(t77833_ar)
    t77835_ar = (((t301_g))(t9046_g))(t77834_ar)
    t77836_ar = ((t8739_g))(t77835_ar)
    t77837_c = t17435_g(PCons(t76881_g, NIL))
    t77838_c = PCons(t77837_c, NIL)
    t77839_ar = PCons(t8567_g, t77838_c)
    t77840_ar = ((t8574_g))(t9225_g)
    t77841_ar = (((t8548_g))(t77840_ar))(t9062_g)
    t77842_ar = (((t8549_g))(t77841_ar))(t77839_ar)
    t77843_ar = (((t8548_g))(t77842_ar))(t9020_g)
    t77844_ar = (((t8548_g))(t77843_ar))(t77836_ar)
    t77845_ar = (((t8548_g))(t77844_ar))(t77831_ar)
    t77846_ar = (((t8548_g))(t77845_ar))(t77830_ar)
    t77847_ar = (((t8548_g))(t77846_ar))(t77827_ar)
    t77848_tp = (((t8548_g))(t77847_ar))(t77825_ar)
    t77849_tp = t5809_g("!f:A->B s t.\n        s SUBSET (IMAGE f t) <=>\n        ?u. u SUBSET t /\\\n            (!x y. x IN u /\\ y IN u ==> (f x = f y <=> x = y)) /\\\n            s = IMAGE f u")
    t77850_ar = (t77849_tp, t77848_tp)
    t9927_g(t77850_ar)
end
# source sets.ml:1614:2008955
const t77851_g = let
    t77852_ar = ((t76218_g))(NIL)
    t77853_ar = t9360_g(t11751_g)
    t77854_ar = t11320_g(PCons(t77824_g, NIL))
    t77855_c = t17435_g(PCons(t76881_g, NIL))
    t77856_c = PCons(t77855_c, NIL)
    t77857_ar = PCons(t8567_g, t77856_c)
    t77858_ar = ((t8574_g))(t9225_g)
    t77859_ar = (((t8548_g))(t77858_ar))(t9062_g)
    t77860_ar = (((t8549_g))(t77859_ar))(t77857_ar)
    t77861_ar = (((t8548_g))(t77860_ar))(t77854_ar)
    t77862_ar = (((t8548_g))(t77861_ar))(t77853_ar)
    t77863_tp = (((t8548_g))(t77862_ar))(t77852_ar)
    t77864_tp = t5809_g("!f:A->B s t. s SUBSET (IMAGE f t) <=> ?u. u SUBSET t /\\ (s = IMAGE f u)")
    t77865_ar = (t77864_tp, t77863_tp)
    t9927_g(t77865_ar)
end
# source sets.ml:1619:2009213
const t77866_g = let
    t77867_ar = t17435_g(NIL)
    t77868_ar = t11320_g(PCons(t77851_g, NIL))
    t77869_tp = (((t8548_g))(t77868_ar))(t77867_ar)
    t77870_tp = t5809_g("!P (f:A->B) s.\n    (?t. t SUBSET IMAGE f s /\\ P t) <=> (?t. t SUBSET s /\\ P (IMAGE f t))")
    t77871_ar = (t77870_tp, t77869_tp)
    t9927_g(t77871_ar)
end
# source sets.ml:1624:2009388
const t77872_g = let
    t77873_ar = t17435_g(NIL)
    t77874_ar = t11320_g(PCons(t77851_g, NIL))
    t77875_tp = (((t8548_g))(t77874_ar))(t77873_ar)
    t77876_tp = t5809_g("!P (f:A->B) s.\n        (!t. t SUBSET IMAGE f s ==> P t) <=>\n        (!t. t SUBSET s ==> P(IMAGE f t))")
    t77877_ar = (t77876_tp, t77875_tp)
    t9927_g(t77877_ar)
end
# source sets.ml:1630:2009576
const t77878_g = let
    t77879_ar = ((t40967_g))(NIL)
    t77880_ar = t11320_g(PCons(t77824_g, NIL))
    t77881_tp = (((t8548_g))(t77880_ar))(t77879_ar)
    t77882_tp = t5809_g("!P (f:A->B) s.\n    (?t. t SUBSET IMAGE f s /\\ P t) <=>\n    (?t. t SUBSET s /\\\n         (!x y. x IN t /\\ y IN t ==> (f x = f y <=> x = y)) /\\\n         P (IMAGE f t))")
    t77883_ar = (t77882_tp, t77881_tp)
    t9927_g(t77883_ar)
end
# source sets.ml:1638:2009833
const t77884_g = let
    t77885_c = ((t6377_g))(t11499_g)
    t77886_c = PCons(t77885_c, NIL)
    t77887_c = PCons(t77878_g, t77886_c)
    t77888_ar = PCons(t13766_g, t77887_c)
    t77889_ar = t11320_g(t77888_ar)
    t77890_ar = t5809_g("(!t. p t) <=> ~(?t. ~p t)")
    t77891_c = t17440_g(NIL, t77890_ar)
    t77892_ar = PCons(t77891_c, NIL)
    t77893_ar = t11326_g(t77892_ar)
    t77894_ar = ((t8574_g))(t9225_g)
    t77895_ar = (((t8548_g))(t77894_ar))(t77893_ar)
    t77896_tp = (((t8548_g))(t77895_ar))(t77889_ar)
    t77897_tp = t5809_g("!P (f:A->B) s.\n        (!t. t SUBSET IMAGE f s ==> P t) <=>\n        (!t. t SUBSET s /\\\n             (!x y. x IN t /\\ y IN t ==> (f x = f y <=> x = y))\n             ==> P(IMAGE f t))")
    t77898_ar = (t77897_tp, t77896_tp)
    t9927_g(t77898_ar)
end
# source sets.ml:1648:2010208
const t77899_g = let
    t77900_ar = ((t40967_g))(PCons(t77718_g, NIL))
    t77901_ar = t11320_g(PCons(t77878_g, NIL))
    t77902_ar = ((t8574_g))(t9225_g)
    t77903_ar = t5809_g("p /\\ q /\\ r <=> q /\\ p /\\ r")
    t77904_c = ((t14044_g))(t77903_ar)
    t77905_ar = PCons(t77904_c, NIL)
    t77906_ar = t11326_g(t77905_ar)
    t77907_ar = (((t8548_g))(t77906_ar))(t77902_ar)
    t77908_ar = (((t8548_g))(t77907_ar))(t77901_ar)
    t77909_ar = (((t8548_g))(t77908_ar))(t8963_g)
    t77910_ar = (((t8548_g))(t77909_ar))(t8903_g)
    t77911_tp = (((t8548_g))(t77910_ar))(t77900_ar)
    t77912_tp = t5809_g("!P (f:A->B) s.\n    (?t. FINITE t /\\ t SUBSET IMAGE f s /\\ P t) <=>\n    (?t. FINITE t /\\ t SUBSET s /\\\n         (!x y. x IN t /\\ y IN t ==> (f x = f y <=> x = y)) /\\\n         P (IMAGE f t))")
    t77913_ar = (t77912_tp, t77911_tp)
    t9927_g(t77913_ar)
end
# source sets.ml:1658:2010634
const t77914_g = let
    t77915_c = ((t6377_g))(t11499_g)
    t77916_c = PCons(t77915_c, NIL)
    t77917_c = PCons(t77899_g, t77916_c)
    t77918_ar = PCons(t13766_g, t77917_c)
    t77919_ar = t11320_g(t77918_ar)
    t77920_ar = t5809_g("(!t. p t) <=> ~(?t. ~p t)")
    t77921_c = t17440_g(NIL, t77920_ar)
    t77922_ar = PCons(t77921_c, NIL)
    t77923_ar = t11326_g(t77922_ar)
    t77924_ar = ((t8574_g))(t9225_g)
    t77925_ar = (((t8548_g))(t77924_ar))(t77923_ar)
    t77926_tp = (((t8548_g))(t77925_ar))(t77919_ar)
    t77927_tp = t5809_g("!P (f:A->B) s.\n        (!t. FINITE t /\\ t SUBSET IMAGE f s ==> P t) <=>\n        (!t. FINITE t /\\ t SUBSET s /\\\n             (!x y. x IN t /\\ y IN t ==> (f x = f y <=> x = y))\n             ==> P(IMAGE f t))")
    t77928_ar = (t77927_tp, t77926_tp)
    t9927_g(t77928_ar)
end
# source sets.ml:1668:2011047
const t77929_g = let
    t77930_c = t17435_g(PCons(t77660_g, PCons(t76881_g, NIL)))
    t77931_c = PCons(t77930_c, NIL)
    t77932_ar = t17435_g(NIL)
    t77933_ar = t11320_g(PCons(t77899_g, NIL))
    t77934_c = (((t8548_g))(t77933_ar))(t77932_ar)
    t77935_ar = PCons(t77934_c, t77931_c)
    t77936_ar = ((t8574_g))(t9225_g)
    t77937_ar = (((t8548_g))(t77936_ar))(t9062_g)
    t77938_tp = (((t8549_g))(t77937_ar))(t77935_ar)
    t77939_tp = t5809_g("!P (f:A->B) s.\n    (?t. FINITE t /\\ t SUBSET IMAGE f s /\\ P t) <=>\n    (?t. FINITE t /\\ t SUBSET s /\\ P (IMAGE f t))")
    t77940_ar = (t77939_tp, t77938_tp)
    t9927_g(t77940_ar)
end
# source sets.ml:1676:2011356
const t77941_g = let
    t77942_c = ((t6377_g))(t11499_g)
    t77943_c = PCons(t77942_c, PCons(t77929_g, NIL))
    t77944_ar = PCons(t13766_g, t77943_c)
    t77945_ar = t11320_g(t77944_ar)
    t77946_ar = t5809_g("(!x. P x) <=> ~(?x. ~P x)")
    t77947_c = t17440_g(NIL, t77946_ar)
    t77948_ar = PCons(t77947_c, NIL)
    t77949_ar = t11326_g(t77948_ar)
    t77950_ar = ((t8574_g))(t9225_g)
    t77951_ar = (((t8548_g))(t77950_ar))(t77949_ar)
    t77952_tp = (((t8548_g))(t77951_ar))(t77945_ar)
    t77953_tp = t5809_g("!P (f:A->B) s.\n        (!t. FINITE t /\\ t SUBSET IMAGE f s ==> P t) <=>\n        (!t. FINITE t /\\ t SUBSET s ==> P(IMAGE f t))")
    t77954_ar = (t77953_tp, t77952_tp)
    t9927_g(t77954_ar)
end
# source sets.ml:1684:2011681
const t77955_g = let
    t77956_ar = t17435_g(NIL)
    t77957_ar = t11320_g(PCons(t77941_g, NIL))
    t77958_tp = t5809_g("t:B->bool")
    t77959_tp = t5809_g("t:B->bool")
    t77960_ar = (t77959_tp, t77958_tp)
    t77961_ar = ((t9106_g))(t77960_ar)
    t77962_c = ((t17434_g))(PCons(t77660_g, PCons(t76881_g, NIL)))
    t77963_c = PCons(t77962_c, NIL)
    t77964_ar = PCons(t8567_g, t77963_c)
    t77965_ar = ((t8574_g))(t9225_g)
    t77966_ar = (((t8548_g))(t77965_ar))(t9062_g)
    t77967_ar = (((t8549_g))(t77966_ar))(t77964_ar)
    t77968_ar = (((t8548_g))(t77967_ar))(t77961_ar)
    t77969_ar = (((t8548_g))(t77968_ar))(t77957_ar)
    t77970_tp = (((t8548_g))(t77969_ar))(t77956_ar)
    t77971_tp = t5809_g("!f:A->B s t.\n        FINITE(t) /\\ t SUBSET (IMAGE f s) <=>\n        ?s'. FINITE s' /\\ s' SUBSET s /\\ (t = IMAGE f s')")
    t77972_ar = (t77971_tp, t77970_tp)
    t9927_g(t77972_ar)
end
# source sets.ml:1693:2012035
const t77973_g = let
    t77974_tp = t17435_g(PCons(t76288_g, PCons(t77955_g, NIL)))
    t77975_tp = t5809_g("!f:A->B s t.\n        FINITE(t) /\\ t SUBSET (IMAGE f s)\n        ==> ?s'. FINITE s' /\\ s' SUBSET s /\\ t SUBSET (IMAGE f s')")
    t77976_ar = (t77975_tp, t77974_tp)
    t9927_g(t77976_ar)
end
# source sets.ml:1699:2012248
const t77977_g = let
    t77978_tp = t17435_g(PCons(t77955_g, PCons(t77660_g, PCons(t76288_g, NIL))))
    t77979_tp = t5809_g("!(f:A->B) s. FINITE(IMAGE f s) <=>\n                ?t. FINITE t /\\ t SUBSET s /\\ IMAGE f s = IMAGE f t")
    t77980_ar = (t77979_tp, t77978_tp)
    t9927_g(t77980_ar)
end
# source sets.ml:1704:2012448
const t77981_g = let
    t77982_ar = ((t40975_g))(PCons(t77718_g, NIL))
    t77983_ar = t9360_g(t11751_g)
    t77984_ar = t11320_g(PCons(t76288_g, NIL))
    t77985_c = t5809_g("s:A->bool")
    t77986_c = PCons(t77985_c, NIL)
    t77987_c = t5809_g("IMAGE (f:A->B) s")
    t77988_c = PCons(t77987_c, t77986_c)
    t77989_c = t5809_g("f:A->B")
    t77990_ar = PCons(t77989_c, t77988_c)
    t77991_ar = t6879_g(t77990_ar, t77824_g)
    t77992_ar = ((t9046_g))(t77991_ar)
    t77993_c = t17435_g(PCons(t77660_g, NIL))
    t77994_c = PCons(t77993_c, NIL)
    t77995_ar = PCons(t8567_g, t77994_c)
    t77996_ar = ((t8574_g))(t9225_g)
    t77997_ar = (((t8548_g))(t77996_ar))(t9062_g)
    t77998_ar = (((t8549_g))(t77997_ar))(t77995_ar)
    t77999_ar = (((t8548_g))(t77998_ar))(t9020_g)
    t78000_ar = (((t8548_g))(t77999_ar))(t77992_ar)
    t78001_ar = (((t8548_g))(t78000_ar))(t77984_ar)
    t78002_ar = (((t8548_g))(t78001_ar))(t77983_ar)
    t78003_tp = (((t8548_g))(t78002_ar))(t77982_ar)
    t78004_tp = t5809_g("!(f:A->B) s. FINITE(IMAGE f s) <=>\n                ?t. FINITE t /\\ t SUBSET s /\\ IMAGE f s = IMAGE f t /\\\n                    (!x y. x IN t /\\ y IN t ==> (f x = f y <=> x = y))")
    t78005_ar = (t78004_tp, t78003_tp)
    t9927_g(t78005_ar)
end
# source sets.ml:1715:2012946
const t78006_g = let
    t78007_tp = t17435_g(PCons(t77452_g, PCons(t76558_g, NIL)))
    t78008_tp = t5809_g("!s t:A->bool. FINITE s ==> FINITE(s DIFF t)")
    t78009_ar = (t78008_tp, t78007_tp)
    t9927_g(t78009_ar)
end
# source sets.ml:1719:2013063
const t78010_g = let
    t78011_ar = t17435_g(PCons(t77452_g, NIL))
    t78012_ar = t11320_g(PCons(t76056_g, NIL))
    t78013_tp = (((t8548_g))(t78012_ar))(t78011_ar)
    t78014_tp = t5809_g("!s t:A->bool. INFINITE s /\\ s SUBSET t ==> INFINITE t")
    t78015_ar = (t78014_tp, t78013_tp)
    t9927_g(t78015_ar)
end
# source sets.ml:1723:2013210
const t78016_g = let
    t78017_ar = ((t40967_g))(NIL)
    t78018_ar = t11320_g(PCons(t76070_g, NIL))
    t78019_ar = t9360_g(t77233_g)
    t78020_ar = t11326_g(PCons(t11517_g, NIL))
    t78021_ar = (((t8548_g))(t9225_g))(t78020_ar)
    t78022_ar = (((t8548_g))(t78021_ar))(t78019_ar)
    t78023_ar = (((t8548_g))(t78022_ar))(t78018_ar)
    t78024_tp = (((t8548_g))(t78023_ar))(t78017_ar)
    t78025_tp = t5809_g("!R s:A->bool.\n        FINITE s /\\\n        (!x. ~(R x x)) /\\\n        (!x y z. R x y /\\ R y z ==> R x z) /\\\n        (!x. x IN s ==> ?y. y IN s /\\ R x y)\n        ==> s = {}")
    t78026_ar = (t78025_tp, t78024_tp)
    t9927_g(t78026_ar)
end
# source sets.ml:1734:2013558
const t78027_g = let
    t78028_ar = ((t17434_g))(PCons(t76324_g, PCons(t76332_g, PCons(t76041_g, NIL))))
    t78029_c = (((t8824_g))(t76218_g))(NIL)
    t78030_c = PCons(t78029_c, NIL)
    t78031_c = PCons(t8567_g, t78030_c)
    t78032_c = ((t76218_g))(NIL)
    t78033_c = PCons(t78032_c, t78031_c)
    t78034_c = ((t76218_g))(NIL)
    t78035_ar = PCons(t78034_c, t78033_c)
    t78036_ar = ((t8574_g))(t9267_g)
    t78037_ar = ((t11397_g))(PCons(t13766_g, PCons(t77516_g, PCons(t76162_g, PCons(t76168_g, NIL)))))
    t78038_c = t5809_g("{t:A->bool | t IN f /\\ s SUBSET t}")
    t78039_c = PCons(t78038_c, NIL)
    t78040_c = t5809_g("\\t u:A->bool. s SUBSET t /\\ t PSUBSET u")
    t78041_ar = PCons(t78040_c, t78039_c)
    t78042_ar = t6879_g(t78041_ar, t78016_g)
    t78043_ar = ((t9046_g))(t78042_ar)
    t78044_ar = t5809_g("p <=> ~ ~ p")
    t78045_c = ((t14044_g))(t78044_ar)
    t78046_ar = PCons(t78045_c, NIL)
    t78047_ar = t11311_g(t282_g, t78046_ar)
    t78048_ar = t11320_g(PCons(t76168_g, NIL))
    t78049_ar = t5809_g("s:A->bool")
    t78050_ar = ((t9222_g))(t78049_ar)
    t78051_ar = t9360_g(t76785_g)
    t78052_ar = ((t8574_g))(t9550_g)
    t78053_c = ((t6377_g))(t76296_g)
    t78054_ar = PCons(t78053_c, PCons(t76773_g, PCons(t76320_g, NIL)))
    t78055_ar = t11388_g(t78054_ar)
    t78056_ar = (((t8548_g))(t78055_ar))(t78052_ar)
    t78057_ar = (((t8548_g))(t78056_ar))(t78051_ar)
    t78058_ar = (((t8548_g))(t78057_ar))(t78050_ar)
    t78059_ar = (((t8548_g))(t78058_ar))(t9020_g)
    t78060_ar = (((t8548_g))(t78059_ar))(t78048_ar)
    t78061_ar = (((t8548_g))(t78060_ar))(t78047_ar)
    t78062_ar = (((t8548_g))(t78061_ar))(t9020_g)
    t78063_ar = (((t8548_g))(t78062_ar))(t78043_ar)
    t78064_ar = (((t8548_g))(t78063_ar))(t78037_ar)
    t78065_ar = (((t8548_g))(t78064_ar))(t78036_ar)
    t78066_ar = (((t8549_g))(t78065_ar))(t78035_ar)
    t78067_tp = (((t8548_g))(t78066_ar))(t78028_ar)
    t78068_tp = t5809_g("!f. FINITE f\n       ==> UNIONS {t:A->bool | t IN f /\\ !u. u IN f ==> ~(t PSUBSET u)} =\n           UNIONS f")
    t78069_ar = (t78068_tp, t78067_tp)
    t9927_g(t78069_ar)
end
# source sets.ml:1748:2014322
const t78070_g = let
    t78071_ar = (((t8824_g))(t76218_g))(NIL)
    t78072_ar = ((t11397_g))(PCons(t77660_g, PCons(t76174_g, NIL)))
    t78073_ar = t5809_g("IMAGE (u:A->A->bool) s")
    t78074_ar = ((t9224_g))(t78073_ar)
    t78075_ar = t5809_g("u:A->A->bool")
    t78076_ar = ((t9222_g))(t78075_ar)
    t78077_ar = t11320_g(PCons(t14127_g, PCons(t11723_g, NIL)))
    t78078_ar = (((t301_g))(t5990_g))(t6264_g)
    t78079_ar = t11311_g(t78078_ar, PCons(t76082_g, PCons(t13922_g, NIL)))
    t78080_ar = t11261_g(t282_g, PCons(t76039_g, NIL))
    t78081_ar = (((t301_g))(t9046_g))(t78080_ar)
    t78082_ar = t9571_g(t78081_ar)
    t78083_ar = ((t8574_g))(t9550_g)
    t78084_ar = (((t8548_g))(t78083_ar))(t78082_ar)
    t78085_ar = (((t8548_g))(t78084_ar))(t78079_ar)
    t78086_ar = (((t8548_g))(t78085_ar))(t78077_ar)
    t78087_ar = (((t8548_g))(t78086_ar))(t78076_ar)
    t78088_ar = (((t8548_g))(t78087_ar))(t9020_g)
    t78089_ar = (((t8548_g))(t78088_ar))(t78074_ar)
    t78090_ar = (((t8548_g))(t78089_ar))(t78072_ar)
    t78091_tp = (((t8548_g))(t78090_ar))(t78071_ar)
    t78092_tp = t5809_g("!f s:A->bool.\n        FINITE s /\\ s SUBSET UNIONS f\n        ==> ?f'. FINITE f' /\\ f' SUBSET f /\\ s SUBSET UNIONS f'")
    t78093_ar = (t78092_tp, t78091_tp)
    t9927_g(t78093_ar)
end
# source sets.ml:1761:2014856
const t78094_g = let
    t78095_ar = (((t8824_g))(t76218_g))(NIL)
    t78096_ar = t5809_g("s UNION t = s \\/ s UNION t = t\n    ==> t IN f ==> s UNION t = s \\/ s UNION t IN f")
    t78097_ar = t17440_g(NIL, t78096_ar)
    t78098_ar = t9360_g(t78097_ar)
    t78099_ar = ((t11330_g))(NIL)
    t78102_ar = t9477_g((t78100_a) -> begin
    @nospecialize t78100_a
        t78101_ar = ((t9046_g))(t78100_a)
    return (((t8548_g))(t9550_g))(t78101_ar)
end)
    t78103_ar = ((t11330_g))(PCons(t76733_g, PCons(t76098_g, PCons(t76378_g, NIL))))
    t78104_ar = t5809_g("f:(A->bool)->bool = {}")
    t78105_ar = t13728_g(t78104_ar)
    t78106_c = t5809_g("f:(A->bool)->bool")
    t78107_c = PCons(t78106_c, NIL)
    t78108_c = t5809_g("s:A->bool")
    t78109_ar = PCons(t78108_c, t78107_c)
    t78110_ar = t8592_g(t9222_g, t78109_ar)
    t78111_ar = t5809_g("p ==> q /\\ r <=> (p ==> q) /\\ (p ==> r)")
    t78112_c = ((t14044_g))(t78111_ar)
    t78113_c = PCons(t78112_c, PCons(t76609_g, NIL))
    t78114_ar = PCons(t11669_g, t78113_c)
    t78115_ar = t11320_g(t78114_ar)
    t78116_ar = t11320_g(PCons(t11720_g, PCons(t76126_g, PCons(t76745_g, NIL))))
    t78117_ar = t9360_g(t76054_g)
    t78118_ar = t11320_g(PCons(t11517_g, NIL))
    t78119_ar = (((t8548_g))(t78118_ar))(t78117_ar)
    t78120_ar = (((t8548_g))(t78119_ar))(t78116_ar)
    t78121_ar = (((t8548_g))(t78120_ar))(t78115_ar)
    t78122_ar = (((t8548_g))(t78121_ar))(t78110_ar)
    t78123_ar = (((t8548_g))(t78122_ar))(t78105_ar)
    t78124_ar = (((t8548_g))(t78123_ar))(t78103_ar)
    t78125_ar = (((t8548_g))(t78124_ar))(t78102_ar)
    t78126_ar = (((t8548_g))(t78125_ar))(t78099_ar)
    t78127_ar = (((t8548_g))(t78126_ar))(t78098_ar)
    t78128_tp = (((t8548_g))(t78127_ar))(t78095_ar)
    t78129_tp = t5809_g("!f:(A->bool)->bool.\n        FINITE f /\\ ~(f = {}) /\\\n        (!s t. s IN f /\\ t IN f ==> s SUBSET t \\/ t SUBSET s)\n        ==> UNIONS f IN f")
    t78130_ar = (t78129_tp, t78128_tp)
    t9927_g(t78130_ar)
end
# source sets.ml:1779:2015658
const t78131_g = let
    t78132_ar = (((t8824_g))(t76218_g))(NIL)
    t78133_ar = t5809_g("s INTER t = s \\/ s INTER t = t\n    ==> t IN f ==> s INTER t = s \\/ s INTER t IN f")
    t78134_ar = t17440_g(NIL, t78133_ar)
    t78135_ar = t9360_g(t78134_ar)
    t78136_ar = ((t11330_g))(NIL)
    t78139_ar = t9477_g((t78137_a) -> begin
    @nospecialize t78137_a
        t78138_ar = ((t9046_g))(t78137_a)
    return (((t8548_g))(t9550_g))(t78138_ar)
end)
    t78140_ar = ((t11330_g))(PCons(t76815_g, PCons(t76098_g, PCons(t76494_g, NIL))))
    t78141_ar = t5809_g("f:(A->bool)->bool = {}")
    t78142_ar = t13728_g(t78141_ar)
    t78143_c = t5809_g("f:(A->bool)->bool")
    t78144_c = PCons(t78143_c, NIL)
    t78145_c = t5809_g("s:A->bool")
    t78146_ar = PCons(t78145_c, t78144_c)
    t78147_ar = t8592_g(t9222_g, t78146_ar)
    t78148_ar = t5809_g("p ==> q /\\ r <=> (p ==> q) /\\ (p ==> r)")
    t78149_c = ((t14044_g))(t78148_ar)
    t78150_c = PCons(t78149_c, PCons(t76609_g, NIL))
    t78151_ar = PCons(t11669_g, t78150_c)
    t78152_ar = t11320_g(t78151_ar)
    t78153_ar = t11320_g(PCons(t11720_g, PCons(t76126_g, PCons(t76827_g, NIL))))
    t78154_ar = t9360_g(t76054_g)
    t78155_ar = t11320_g(PCons(t11517_g, NIL))
    t78156_ar = (((t8548_g))(t78155_ar))(t78154_ar)
    t78157_ar = (((t8548_g))(t78156_ar))(t78153_ar)
    t78158_ar = (((t8548_g))(t78157_ar))(t78152_ar)
    t78159_ar = (((t8548_g))(t78158_ar))(t78147_ar)
    t78160_ar = (((t8548_g))(t78159_ar))(t78142_ar)
    t78161_ar = (((t8548_g))(t78160_ar))(t78140_ar)
    t78162_ar = (((t8548_g))(t78161_ar))(t78139_ar)
    t78163_ar = (((t8548_g))(t78162_ar))(t78136_ar)
    t78164_ar = (((t8548_g))(t78163_ar))(t78135_ar)
    t78165_tp = (((t8548_g))(t78164_ar))(t78132_ar)
    t78166_tp = t5809_g("!f:(A->bool)->bool.\n        FINITE f /\\ ~(f = {}) /\\\n        (!s t. s IN f /\\ t IN f ==> s SUBSET t \\/ t SUBSET s)\n        ==> INTERS f IN f")
    t78167_ar = (t78166_tp, t78165_tp)
    t9927_g(t78167_ar)
end
# source sets.ml:1797:2016459
const t78168_g = let
    t78169_ar = (((t8824_g))(t76218_g))(NIL)
    t78170_ar = t11388_g(PCons(t76643_g, NIL))
    t78171_ar = t9360_g(t77233_g)
    t78172_ar = ((t8574_g))(t9020_g)
    t78173_ar = t11320_g(PCons(t11517_g, PCons(t11720_g, NIL)))
    t78174_ar = (((t8548_g))(t78173_ar))(t9225_g)
    t78175_ar = (((t8548_g))(t78174_ar))(t78172_ar)
    t78176_ar = (((t8548_g))(t78175_ar))(t78171_ar)
    t78177_ar = (((t8548_g))(t78176_ar))(t78170_ar)
    t78178_tp = (((t8548_g))(t78177_ar))(t78169_ar)
    t78179_tp = t5809_g("!f s:A->bool.\n        ~(f = {}) /\\\n        (!t u. t IN f /\\ u IN f\n               ==> ?v. v IN f /\\ t SUBSET v /\\ u SUBSET v) /\\\n        FINITE s\n        ==> (s SUBSET UNIONS f <=> ?t. t IN f /\\ s SUBSET t)")
    t78180_ar = (t78179_tp, t78178_tp)
    t9927_g(t78180_ar)
end
# source sets.ml:1808:2016892
const t78181_g = let
    t78182_ar = ((t17434_g))(PCons(t76288_g, NIL))
    t78183_ar = t9360_g(t78168_g)
    t78184_ar = ((t8574_g))(t9550_g)
    t78185_ar = (((t8548_g))(t78184_ar))(t78183_ar)
    t78186_tp = (((t8548_g))(t78185_ar))(t78182_ar)
    t78187_tp = t5809_g("!f s:A->bool.\n        ~(f = {}) /\\\n        (!t u. t IN f /\\ u IN f ==> t SUBSET u \\/ u SUBSET t) /\\\n        FINITE s\n        ==> (s SUBSET UNIONS f <=> ?t. t IN f /\\ s SUBSET t)")
    t78188_ar = (t78187_tp, t78186_tp)
    t1019_g(t9927_g, t78188_ar)
end
# source sets.ml:1817:2017230
const t78189_g = let
    t78190_tp = ((t40967_g))(PCons(t78181_g, NIL))
    t78191_tp = t5809_g("!f s:A->bool.\n        FINITE s /\\ s SUBSET UNIONS f /\\ ~(f = {}) /\\\n        (!t u. t IN f /\\ u IN f ==> t SUBSET u \\/ u SUBSET t)\n        ==> ?t. t IN f /\\ s SUBSET t")
    t78192_ar = (t78191_tp, t78190_tp)
    t9927_g(t78192_ar)
end
# source sets.ml:1828:2017727
const t78193_g = let
    t78194_ar = t5809_g("(FINREC (f:A->B->B) b s a 0 <=> (s = {}) /\\ (a = b)) /\\\n   (FINREC (f:A->B->B) b s a (SUC n) <=>\n                ?x c. x IN s /\\\n                      FINREC f b (s DELETE x) c n  /\\\n                      (a = f x c))")
    (((t43648_g))(t43194_g))(t78194_ar)
end
# source sets.ml:1835:2018004
const t78195_g = let
    t78196_ar = ((t76218_g))(NIL)
    t78197_ar = ((t8574_g))(t9225_g)
    t78198_ar = t11320_g(PCons(t78193_g, NIL))
    t78199_ar = (((t8548_g))(t78198_ar))(t78197_ar)
    t78200_ar = (((t8548_g))(t78199_ar))(t8963_g)
    t78201_ar = (((t8548_g))(t78200_ar))(t8903_g)
    t78202_tp = (((t8548_g))(t78201_ar))(t78196_ar)
    t78203_tp = t5809_g("!(f:A->B->B) b s a. FINREC f b s a (SUC 0) <=> ?x. s = {x} /\\ a = f x b")
    t78204_ar = (t78203_tp, t78202_tp)
    t9927_g(t78204_ar)
end
# source sets.ml:1840:2018201
const t78205_g = let
    t78206_tp = ((t76218_g))(NIL)
    t78207_tp = t5809_g("s DELETE (x:A) DELETE y = s DELETE y DELETE x")
    t78208_ar = (t78207_tp, t78206_tp)
    l78209_lem = t9927_g(t78208_ar)
    t78210_ar = ((t11330_g))(NIL)
    t78211_ar = ((t8739_g))(t9360_g)
    t78212_c = (((t8548_g))(t78211_ar))(t78210_ar)
    t78213_c = PCons(t78212_c, NIL)
    t78214_ar = ((t11330_g))(PCons(t76104_g, NIL))
    t78215_ar = t11326_g(PCons(l78209_lem, NIL))
    t78216_c = t5809_g("v:B")
    t78217_c = PCons(t78216_c, NIL)
    t78218_c = t5809_g("y:A")
    t78219_ar = PCons(t78218_c, t78217_c)
    t78220_ar = t8592_g(t9224_g, t78219_ar)
    t78221_ar = (((t8548_g))(t78220_ar))(t78215_ar)
    t78222_c = (((t8548_g))(t78221_ar))(t78214_ar)
    t78223_ar = PCons(t78222_c, t78213_c)
    t78224_ar = ((t11330_g))(PCons(t78193_g, NIL))
    t78225_ar = t5809_g("(f:A->B->B) y v")
    t78226_ar = ((t9224_g))(t78225_ar)
    t78227_ar = t5809_g("v:B")
    t78228_ar = (((t9480_g))(t78227_ar))(t9517_g)
    t78229_ar = t9477_g(t78228_ar)
    t78230_ar = ((t11330_g))(PCons(t76104_g, NIL))
    t78231_ar = t5809_g("x:A")
    t78232_ar = ((t6794_g))(t78231_ar)
    t78233_ar = (((t301_g))(t9046_g))(t78232_ar)
    t78234_ar = ((t9497_g))(t78233_ar)
    t78235_ar = t9477_g(t78234_ar)
    t78236_ar = t5809_g("FINREC (f:A->B->B) b (s DELETE y) c (SUC n)")
    t78237_ar = ((t9082_g))(t78236_ar)
    t78238_ar = (((t8548_g))(t78237_ar))(t78235_ar)
    t78239_ar = (((t8548_g))(t78238_ar))(t78230_ar)
    t78240_ar = (((t8548_g))(t78239_ar))(t78229_ar)
    t78241_ar = (((t8548_g))(t78240_ar))(t78226_ar)
    t78242_ar = (((t8548_g))(t78241_ar))(t78224_ar)
    t78243_ar = (((t8548_g))(t78242_ar))(t9267_g)
    t78244_c = (((t8549_g))(t78243_ar))(t78223_ar)
    t78245_c = PCons(t78244_c, NIL)
    t78246_ar = ((t11330_g))(NIL)
    t78247_ar = t5809_g("c:B")
    t78248_ar = ((t9224_g))(t78247_ar)
    t78249_c = (((t8548_g))(t78248_ar))(t78246_ar)
    t78250_ar = PCons(t78249_c, t78245_c)
    t78251_ar = ((t11330_g))(NIL)
    t78252_ar = t5809_g("x:A = y")
    t78253_ar = t13728_g(t78252_ar)
    t78254_ar = t5809_g("x:A")
    t78255_ar = ((t9222_g))(t78254_ar)
    t78256_ar = t5809_g("c:B")
    t78257_ar = (((t9480_g))(t78256_ar))(t9517_g)
    t78258_ar = t9477_g(t78257_ar)
    t78259_ar = t5809_g("y:A")
    t78260_ar = (((t9480_g))(t78259_ar))(t9046_g)
    t78261_ar = t9477_g(t78260_ar)
    t78262_ar = t11311_g(t5990_g, PCons(t78193_g, NIL))
    t78263_ar = ((t8574_g))(t9225_g)
    t78264_ar = (((t8548_g))(t78263_ar))(t78262_ar)
    t78265_ar = (((t8548_g))(t78264_ar))(t78261_ar)
    t78266_ar = (((t8548_g))(t78265_ar))(t78258_ar)
    t78267_ar = (((t8548_g))(t78266_ar))(t78255_ar)
    t78268_ar = (((t8548_g))(t78267_ar))(t9020_g)
    t78269_ar = (((t8548_g))(t78268_ar))(t78253_ar)
    t78270_ar = (((t8548_g))(t78269_ar))(t78251_ar)
    t78271_c = (((t8549_g))(t78270_ar))(t78250_ar)
    t78272_c = PCons(t78271_c, NIL)
    t78273_ar = ((t76218_g))(NIL)
    t78274_ar = ((t11330_g))(NIL)
    t78275_ar = t5809_g("b:B")
    t78276_ar = ((t9224_g))(t78275_ar)
    t78277_ar = t9477_g(t8981_g)
    t78278_ar = ((t11330_g))(PCons(t76098_g, PCons(t76070_g, NIL)))
    t78279_ar = ((t8574_g))(t9225_g)
    t78280_ar = t11320_g(PCons(t78193_g, NIL))
    t78281_ar = t11320_g(PCons(t78195_g, NIL))
    t78282_ar = (((t8548_g))(t78281_ar))(t78280_ar)
    t78283_ar = (((t8548_g))(t78282_ar))(t78279_ar)
    t78284_ar = (((t8548_g))(t78283_ar))(t9550_g)
    t78285_ar = (((t8548_g))(t78284_ar))(t9550_g)
    t78286_ar = (((t8548_g))(t78285_ar))(t78278_ar)
    t78287_ar = (((t8548_g))(t78286_ar))(t78277_ar)
    t78288_ar = (((t8548_g))(t78287_ar))(t78276_ar)
    t78289_ar = (((t8548_g))(t78288_ar))(t78274_ar)
    t78290_c = (((t8548_g))(t78289_ar))(t78273_ar)
    t78291_ar = PCons(t78290_c, t78272_c)
    t78292_ar = ((t8574_g))(t9225_g)
    t78293_ar = (((t8548_g))(t78292_ar))(t9020_g)
    t78294_ar = (((t8548_g))(t78293_ar))(t43188_g)
    t78295_tp = (((t8549_g))(t78294_ar))(t78291_ar)
    t78296_tp = t5809_g("!(f:A->B->B) b.\n         (!x y s. ~(x = y) ==> (f x (f y s) = f y (f x s)))\n         ==> !n s z.\n                FINREC f b s z (SUC n)\n                ==> !x. x IN s ==> ?w. FINREC f b (s DELETE x) w n /\\\n                                       (z = f x w)")
    t78297_ar = (t78296_tp, t78295_tp)
    t9927_g(t78297_ar)
end
# source sets.ml:1871:2019692
const t78298_g = let
    t78299_ar = ((t40975_g))(NIL)
    t78300_ar = t11320_g(PCons(t78193_g, NIL))
    t78301_ar = ((t9497_g))(t8694_g)
    t78302_ar = ((t9463_g))(t78301_ar)
    t78303_ar = t9477_g(t78302_ar)
    t78308_ar = t9477_g((t78304_a) -> begin
    @nospecialize t78304_a
        t78305_ar = ((t9046_g))(t78304_a)
        t78306_ar = ((t6550_g))(t78304_a)
        t78307_ar = ((t9046_g))(t78306_ar)
    return (((t8548_g))(t78307_ar))(t78305_ar)
end)
    t78309_ar = ((t8574_g))(t9225_g)
    t78310_ar = t9507_g(t8694_g, t78205_g)
    t78311_ar = (((t8548_g))(t78310_ar))(t78309_ar)
    t78312_ar = (((t8548_g))(t78311_ar))(t78308_ar)
    t78313_ar = (((t8548_g))(t78312_ar))(t78303_ar)
    t78314_ar = (((t8548_g))(t78313_ar))(t78300_ar)
    t78315_ar = (((t8548_g))(t78314_ar))(t9550_g)
    t78316_c = (((t8548_g))(t78315_ar))(t78299_ar)
    t78317_c = PCons(t78316_c, NIL)
    t78318_ar = t17435_g(PCons(t76070_g, NIL))
    t78319_ar = t11320_g(PCons(t78193_g, NIL))
    t78320_c = (((t8548_g))(t78319_ar))(t78318_ar)
    t78321_c = PCons(t78320_c, t78317_c)
    t78322_ar = t17435_g(PCons(t76070_g, NIL))
    t78323_ar = t11320_g(PCons(t78193_g, NIL))
    t78324_c = (((t8548_g))(t78323_ar))(t78322_ar)
    t78325_c = PCons(t78324_c, t78321_c)
    t78326_ar = t17435_g(PCons(t76070_g, NIL))
    t78327_ar = t11320_g(PCons(t78193_g, NIL))
    t78328_c = (((t8548_g))(t78327_ar))(t78326_ar)
    t78329_ar = PCons(t78328_c, t78325_c)
    t78330_ar = ((t8574_g))(t9225_g)
    t78331_ar = (((t8548_g))(t78330_ar))(t9020_g)
    t78332_ar = (((t8548_g))(t78331_ar))(t43188_g)
    t78333_ar = (((t8548_g))(t78332_ar))(t43188_g)
    t78334_tp = (((t8549_g))(t78333_ar))(t78329_ar)
    t78335_tp = t5809_g("!(f:A->B->B) b.\n         (!x y s. ~(x = y) ==> (f x (f y s) = f y (f x s)))\n         ==> !n1 n2 s a1 a2.\n                FINREC f b s a1 n1 /\\ FINREC f b s a2 n2\n                ==> (a1 = a2) /\\ (n1 = n2)")
    t78336_ar = (t78335_tp, t78334_tp)
    t9927_g(t78336_ar)
end
# source sets.ml:1887:2020431
const t78337_g = let
    t78338_tp = ((t76218_g))(NIL)
    t78339_tp = t5809_g("~(x IN s ) ==> ((x:A INSERT s) DELETE x = s)")
    t78340_ar = (t78339_tp, t78338_tp)
    l78341_lem = t9927_g(t78340_ar)
    t78345_ar = ((t8739_g))((t78342_a) -> begin
    @nospecialize t78342_a
        t78343_c = (((t8160_g))(l78341_lem))(t78342_a)
        t78344_ar = PCons(t78343_c, PCons(t76098_g, NIL))
    return ((t11330_g))(t78344_ar)
end)
    t78346_c = t5809_g("a:B")
    t78347_c = PCons(t78346_c, NIL)
    t78348_c = t5809_g("x:A")
    t78349_ar = PCons(t78348_c, t78347_c)
    t78350_ar = t8592_g(t9224_g, t78349_ar)
    t78351_ar = t11320_g(PCons(t78193_g, NIL))
    t78352_c = t5809_g("SUC n")
    t78353_c = PCons(t78352_c, NIL)
    t78354_c = t5809_g("(f:A->B->B) x a")
    t78355_ar = PCons(t78354_c, t78353_c)
    t78356_ar = t8592_g(t9224_g, t78355_ar)
    t78357_ar = (((t8548_g))(t78356_ar))(t78351_ar)
    t78358_ar = (((t8548_g))(t78357_ar))(t78350_ar)
    t78359_c = (((t8548_g))(t78358_ar))(t78345_ar)
    t78360_c = PCons(t78359_c, NIL)
    t78361_ar = t11320_g(PCons(t78193_g, NIL))
    t78362_c = t5809_g("0")
    t78363_c = PCons(t78362_c, NIL)
    t78364_c = t5809_g("b:B")
    t78365_ar = PCons(t78364_c, t78363_c)
    t78366_ar = t8592_g(t9224_g, t78365_ar)
    t78367_c = (((t8548_g))(t78366_ar))(t78361_ar)
    t78368_ar = PCons(t78367_c, t78360_c)
    t78369_ar = ((t8574_g))(t9550_g)
    t78370_ar = t9360_g(t77233_g)
    t78371_ar = (((t8548_g))(t9225_g))(t9225_g)
    t78372_ar = (((t8548_g))(t78371_ar))(t78370_ar)
    t78373_ar = (((t8548_g))(t78372_ar))(t78369_ar)
    t78374_tp = (((t8549_g))(t78373_ar))(t78368_ar)
    t78375_tp = t5809_g("!(f:A->B->B) b s. FINITE s ==> ?a n. FINREC f b s a n")
    t78376_ar = (t78375_tp, t78374_tp)
    t9927_g(t78376_ar)
end
# source sets.ml:1897:2020962
const t78377_g = let
    t78378_tp = ((t40967_g))(NIL)
    t78379_tp = t5809_g("!P (R:A->B->C->bool).\n       (!s. P s ==> ?a n. R s a n) /\\\n       (!n1 n2 s a1 a2. R s a1 n1 /\\ R s a2 n2 ==> (a1 = a2) /\\ (n1 = n2))\n       ==> ?f. !s a. P s ==> ((?n. R s a n) <=> (f s = a))")
    t78380_ar = (t78379_tp, t78378_tp)
    t9927_g(t78380_ar)
end
# source sets.ml:1904:2021206
const t78381_g = let
    t78382_c = ((t11330_g))(NIL)
    t78383_c = PCons(t78382_c, NIL)
    t78384_ar = ((t11330_g))(NIL)
    t78385_ar = t5809_g("n:num")
    t78386_ar = ((t9224_g))(t78385_ar)
    t78388_ar = t9477_g((t78387_a) -> begin
    @nospecialize t78387_a
    return t11320_g(PCons(t78387_a, NIL))
end)
    t78389_ar = (((t301_g))(t9046_g))(t6377_g)
    t78390_ar = ((t9497_g))(t78389_ar)
    t78391_ar = t9477_g(t78390_ar)
    t78392_ar = (((t8548_g))(t78391_ar))(t78388_ar)
    t78393_ar = (((t8548_g))(t78392_ar))(t78386_ar)
    t78394_c = (((t8548_g))(t78393_ar))(t78384_ar)
    t78395_c = PCons(t78394_c, NIL)
    t78396_ar = ((t76218_g))(NIL)
    t78397_ar = ((t11330_g))(NIL)
    t78398_ar = t5809_g("s:A->bool")
    t78399_ar = ((t9224_g))(t78398_ar)
    t78400_ar = t9360_g(t77452_g)
    t78401_ar = (((t8548_g))(t78400_ar))(t78399_ar)
    t78402_ar = (((t8548_g))(t78401_ar))(t78397_ar)
    t78403_c = (((t8548_g))(t78402_ar))(t78396_ar)
    t78404_ar = PCons(t78403_c, t78395_c)
    t78405_ar = t5809_g("FINITE(s DELETE x:A)")
    t78406_ar = (((t9575_g))(t78405_ar))(t9046_g)
    t78407_c = (((t8549_g))(t78406_ar))(t78404_ar)
    t78408_ar = PCons(t78407_c, t78383_c)
    t78409_ar = t5809_g("(g (s DELETE x:A) = w:B)")
    t78410_ar = (((t9575_g))(t78409_ar))(t8981_g)
    t78411_ar = ((t9463_g))(t8694_g)
    t78412_ar = t5809_g("w:B")
    t78413_ar = (((t9480_g))(t78412_ar))(t78411_ar)
    t78414_ar = t9477_g(t78413_ar)
    t78415_ar = ((t11330_g))(NIL)
    t78416_ar = t5809_g("x:A")
    t78417_ar = ((t6794_g))(t78416_ar)
    t78418_ar = (((t301_g))(t9046_g))(t78417_ar)
    t78419_ar = ((t9497_g))(t78418_ar)
    t78420_ar = t9477_g(t78419_ar)
    t78421_ar = t9507_g(t8694_g, t78205_g)
    t78422_ar = (((t8548_g))(t78421_ar))(t78420_ar)
    t78423_ar = (((t8548_g))(t78422_ar))(t78415_ar)
    t78424_ar = (((t8548_g))(t78423_ar))(t78414_ar)
    t78425_ar = (((t8548_g))(t78424_ar))(t78410_ar)
    t78426_c = (((t8549_g))(t78425_ar))(t78408_ar)
    t78427_c = PCons(t78426_c, NIL)
    t78428_ar = ((t11330_g))(PCons(t76070_g, NIL))
    t78429_ar = t5809_g("x:A IN s")
    t78430_ar = ((t9082_g))(t78429_ar)
    t78431_ar = ((t11330_g))(PCons(t78193_g, NIL))
    t78432_ar = (((t8548_g))(t78431_ar))(t9020_g)
    t78433_ar = (((t8548_g))(t78432_ar))(t78430_ar)
    t78434_c = (((t8548_g))(t78433_ar))(t78428_ar)
    t78435_ar = PCons(t78434_c, t78427_c)
    t78436_ar = t11320_g(PCons(t11723_g, NIL))
    t78437_ar = t11320_g(NIL)
    t78438_ar = t5809_g("(g:(A->bool)->B) s")
    t78439_ar = ((t6794_g))(t78438_ar)
    t78440_ar = (((t301_g))(t9046_g))(t78439_ar)
    t78441_ar = ((t8739_g))(t78440_ar)
    t78442_ar = ((t11330_g))(NIL)
    t78443_ar = (((t301_g))(t8694_g))(t6377_g)
    t78444_ar = t9477_g(t78443_ar)
    t78445_ar = t5809_g("FINITE(s:A->bool)")
    t78446_ar = ASSUME(t78445_ar)
    t78447_ar = t9497_g(t9046_g, t78446_ar)
    t78448_ar = ((t8574_g))(t9550_g)
    t78449_ar = (((t8548_g))(t78448_ar))(t78447_ar)
    t78450_ar = (((t8548_g))(t78449_ar))(t78444_ar)
    t78451_ar = (((t8548_g))(t78450_ar))(t78442_ar)
    t78452_ar = (((t8548_g))(t78451_ar))(t78441_ar)
    t78453_ar = (((t8548_g))(t78452_ar))(t78437_ar)
    t78454_ar = (((t8548_g))(t78453_ar))(t78436_ar)
    t78455_ar = (((t8548_g))(t78454_ar))(t43188_g)
    t78456_c = (((t8549_g))(t78455_ar))(t78435_ar)
    t78457_c = PCons(t78456_c, NIL)
    t78458_ar = t11320_g(PCons(t78193_g, NIL))
    t78459_ar = t5809_g("0")
    t78460_ar = ((t9224_g))(t78459_ar)
    t78461_c = (((t8548_g))(t78460_ar))(t78458_ar)
    t78462_c = PCons(t78461_c, NIL)
    t78463_c = t11320_g(PCons(t76053_g, NIL))
    t78464_ar = PCons(t78463_c, t78462_c)
    t78468_ar = ((t9497_g))((t78465_a) -> begin
    @nospecialize t78465_a
        t78466_c = ((t6377_g))(t78465_a)
        t78467_ar = PCons(t78466_c, NIL)
    return t11311_g(t282_g, t78467_ar)
end)
    t78469_ar = t5809_g("FINITE(EMPTY:A->bool)")
    t78470_ar = (((t9575_g))(t78469_ar))(t78468_ar)
    t78471_c = (((t8549_g))(t78470_ar))(t78464_ar)
    t78472_ar = PCons(t78471_c, t78457_c)
    t78473_ar = t5809_g("g:(A->bool)->B")
    t78474_ar = ((t9224_g))(t78473_ar)
    t78475_ar = t5809_g("g:(A->bool)->B")
    t78476_ar = ((t9223_g))(t78475_ar)
    t78477_ar = t9477_g(t78476_ar)
    t78478_ar = t8160_g(t78377_g)
    t78479_ar = (((t301_g))(t9046_g))(t78478_ar)
    t78480_ar = t9477_g(t78479_ar)
    t78481_c = t5809_g("b:B")
    t78482_c = PCons(t78481_c, NIL)
    t78483_c = t5809_g("f:A->B->B")
    t78484_ar = PCons(t78483_c, t78482_c)
    t78485_ar = t6823_g(t78484_ar, t78337_g)
    t78486_ar = ((t6508_g))(t78485_ar)
    t78487_ar = (((t301_g))(t9046_g))(t78486_ar)
    t78488_ar = t9477_g(t78487_ar)
    t78489_ar = t5809_g("b:B")
    t78490_ar = ((t6794_g))(t78489_ar)
    t78491_ar = (((t301_g))(t9046_g))(t78490_ar)
    t78492_ar = t9477_g(t78491_ar)
    t78493_ar = t9507_g(t9046_g, t78298_g)
    t78494_ar = ((t8574_g))(t9550_g)
    t78495_ar = (((t8548_g))(t78494_ar))(t78493_ar)
    t78496_ar = (((t8548_g))(t78495_ar))(t78492_ar)
    t78497_ar = (((t8548_g))(t78496_ar))(t78488_ar)
    t78498_ar = (((t8548_g))(t78497_ar))(t78480_ar)
    t78499_ar = (((t8548_g))(t78498_ar))(t78477_ar)
    t78500_ar = (((t8548_g))(t78499_ar))(t78474_ar)
    t78501_ar = (((t8548_g))(t78500_ar))(t9267_g)
    t78502_tp = (((t8549_g))(t78501_ar))(t78472_ar)
    t78503_tp = t5809_g("!(f:A->B->B) b.\n        (!x y s. ~(x = y) ==> (f x (f y s) = f y (f x s)))\n        ==> ?g. (g {} = b) /\\\n                !s x. FINITE s /\\ x IN s\n                      ==> (g s = f x (g (s DELETE x)))")
    t78504_ar = (t78503_tp, t78502_tp)
    t9927_g(t78504_ar)
end
# source sets.ml:1941:2023011
const t78505_g = let
    t78506_ar = ((t76218_g))(NIL)
    t78507_ar = t5809_g("~(x:A IN s)")
    t78508_ar = ((t9082_g))(t78507_ar)
    t78509_ar = ((t8574_g))(t8963_g)
    t78510_ar = ((t9497_g))(t8981_g)
    t78511_ar = t9477_g(t78510_ar)
    t78512_ar = (((t8548_g))(t78511_ar))(t78509_ar)
    t78513_ar = (((t8548_g))(t78512_ar))(t78508_ar)
    t78514_c = (((t8548_g))(t78513_ar))(t78506_ar)
    t78515_c = PCons(t78514_c, NIL)
    t78516_ar = ((t17434_g))(PCons(t76053_g, NIL))
    t78517_ar = t11320_g(PCons(t76098_g, NIL))
    t78518_c = (((t8548_g))(t78517_ar))(t78516_ar)
    t78519_ar = PCons(t78518_c, t78515_c)
    t78520_ar = t5809_g("FINITE(x:A INSERT s) /\\ x IN (x INSERT s)")
    t78521_ar = (((t9575_g))(t78520_ar))(t9046_g)
    t78522_c = (((t8549_g))(t78521_ar))(t78519_ar)
    t78523_c = PCons(t78522_c, NIL)
    t78524_ar = ((t11330_g))(NIL)
    t78525_c = ((t6377_g))(t76593_g)
    t78526_ar = PCons(t78525_c, NIL)
    t78527_ar = t11320_g(t78526_ar)
    t78528_ar = (((t8548_g))(t8963_g))(t78527_ar)
    t78529_c = (((t8548_g))(t78528_ar))(t78524_ar)
    t78530_ar = PCons(t78529_c, t78523_c)
    t78531_ar = ((t11330_g))(NIL)
    t78532_ar = ((t8574_g))(t9225_g)
    t78533_ar = ((t11330_g))(NIL)
    t78534_ar = t5809_g("g:(A->bool)->B")
    t78535_ar = ((t9224_g))(t78534_ar)
    t78536_ar = t5809_g("g:(A->bool)->B")
    t78537_ar = (((t9480_g))(t78536_ar))(t9517_g)
    t78538_ar = t9477_g(t78537_ar)
    t78539_ar = t8160_g(t78381_g)
    t78540_ar = t5809_g("b:B")
    t78541_ar = ((t6794_g))(t78540_ar)
    t78542_ar = (((t301_g))(t9046_g))(t78541_ar)
    t78543_ar = (((t301_g))(t78542_ar))(t78539_ar)
    t78544_ar = t9477_g(t78543_ar)
    t78545_ar = ((t8574_g))(t9225_g)
    t78546_ar = (((t8548_g))(t78545_ar))(t78544_ar)
    t78547_ar = (((t8548_g))(t78546_ar))(t78538_ar)
    t78548_ar = (((t8548_g))(t78547_ar))(t78535_ar)
    t78549_ar = (((t8548_g))(t78548_ar))(t78533_ar)
    t78550_ar = (((t8548_g))(t78549_ar))(t78532_ar)
    t78551_ar = (((t8548_g))(t78550_ar))(t14101_g)
    t78552_ar = (((t8548_g))(t78551_ar))(t78531_ar)
    t78553_ar = (((t8548_g))(t78552_ar))(t9020_g)
    t78554_tp = (((t8549_g))(t78553_ar))(t78530_ar)
    t78555_tp = t5809_g("!(f:A->B->B) b.\n        (!x y s. ~(x = y) ==> (f x (f y s) = f y (f x s)))\n        ==> ?g. (g {} = b) /\\\n                !x s. FINITE s\n                      ==> (g (x INSERT s) =\n                                if x IN s then g s else f x (g s))")
    t78556_ar = (t78555_tp, t78554_tp)
    t9927_g(t78556_ar)
end
# source sets.ml:1960:2023922
const t78557_g = let
    t78558_ar = t5809_g("ITSET (f:A->B->B) s b =\n        (@g. (g {} = b) /\\\n             !x s. FINITE s\n                   ==> (g (x INSERT s) = if x IN s then g s else f x (g s)))\n        s")
    ((t41122_g))(t78558_ar)
end
# source sets.ml:1967:2024122
const t78559_g = let
    t78560_ar = ((t11330_g))(NIL)
    t78561_ar = t9360_g(t78505_g)
    t78562_ar = ((t8871_g))(t13592_g)
    t78563_ar = t11320_g(PCons(t78557_g, NIL))
    t78564_ar = ((t8574_g))(t9225_g)
    t78565_ar = (((t8548_g))(t78564_ar))(t9020_g)
    t78566_ar = (((t8548_g))(t78565_ar))(t78563_ar)
    t78567_ar = (((t8548_g))(t78566_ar))(t78562_ar)
    t78568_ar = (((t8548_g))(t78567_ar))(t78561_ar)
    t78569_tp = (((t8548_g))(t78568_ar))(t78560_ar)
    t78570_tp = t5809_g("!(f:A->B->B) b.\n        (!x y s. ~(x = y) ==> (f x (f y s) = f y (f x s)))\n        ==> (ITSET f {} b = b) /\\\n            !x s. FINITE s\n                  ==> (ITSET f (x INSERT s) b =\n                       if x IN s then ITSET f s b\n                                 else f x (ITSET f s b))")
    t78571_ar = (t78570_tp, t78569_tp)
    t9927_g(t78571_ar)
end
# source sets.ml:1979:2024598
const t78572_g = let
    t78573_ar = ((t76218_g))(NIL)
    t78574_ar = t5809_g("~(x:A IN s)")
    t78575_ar = ((t9082_g))(t78574_ar)
    t78576_ar = (((t8548_g))(t9020_g))(t8969_g)
    t78577_ar = (((t8548_g))(t78576_ar))(t8963_g)
    t78578_ar = (((t8548_g))(t78577_ar))(t78575_ar)
    t78579_c = (((t8548_g))(t78578_ar))(t78573_ar)
    t78580_c = PCons(t78579_c, NIL)
    t78581_ar = ((t76218_g))(NIL)
    t78582_ar = t5809_g("x:A IN s")
    t78583_ar = ((t9082_g))(t78582_ar)
    t78584_ar = (((t301_g))(t8981_g))(t5870_g)
    t78585_ar = t9477_g(t78584_ar)
    t78586_ar = t11320_g(PCons(t76104_g, NIL))
    t78587_ar = t5809_g("x:A")
    t78588_ar = ((t6794_g))(t78587_ar)
    t78589_ar = (((t301_g))(t9046_g))(t78588_ar)
    t78590_ar = t9477_g(t78589_ar)
    t78591_ar = t5809_g("x:A")
    t78592_ar = ((t6794_g))(t78591_ar)
    t78593_ar = ((t9497_g))(t9046_g)
    t78594_ar = (((t301_g))(t78593_ar))(t78592_ar)
    t78595_ar = t9477_g(t78594_ar)
    t78596_ar = t8160_g(t77587_g)
    t78597_ar = (((t301_g))(t9046_g))(t78596_ar)
    t78598_ar = t9477_g(t78597_ar)
    t78599_ar = (((t8548_g))(t78598_ar))(t78595_ar)
    t78600_ar = (((t8548_g))(t78599_ar))(t78590_ar)
    t78601_ar = (((t8548_g))(t78600_ar))(t78586_ar)
    t78602_ar = (((t8548_g))(t78601_ar))(t78585_ar)
    t78603_ar = (((t8548_g))(t78602_ar))(t8969_g)
    t78604_ar = (((t8548_g))(t78603_ar))(t8963_g)
    t78605_ar = (((t8548_g))(t78604_ar))(t78583_ar)
    t78606_c = (((t8548_g))(t78605_ar))(t78581_ar)
    t78607_ar = PCons(t78606_c, t78580_c)
    t78608_ar = ((t11330_g))(NIL)
    t78609_ar = t5809_g("x:A IN s")
    t78610_ar = t13728_g(t78609_ar)
    t78611_ar = ((t8574_g))(t9225_g)
    t78612_ar = ((t11330_g))(NIL)
    t78613_ar = t5809_g("b:B")
    t78614_ar = ((t6794_g))(t78613_ar)
    t78615_ar = (((t301_g))(t9517_g))(t78614_ar)
    t78616_ar = t9477_g(t78615_ar)
    t78617_ar = t8160_g(t78559_g)
    t78618_ar = (((t301_g))(t9046_g))(t78617_ar)
    t78619_ar = t9477_g(t78618_ar)
    t78620_ar = ((t8574_g))(t9225_g)
    t78621_ar = (((t8548_g))(t78620_ar))(t78619_ar)
    t78622_ar = (((t8548_g))(t78621_ar))(t78616_ar)
    t78623_ar = (((t8548_g))(t78622_ar))(t78612_ar)
    t78624_ar = (((t8548_g))(t78623_ar))(t78611_ar)
    t78625_ar = (((t8548_g))(t78624_ar))(t78610_ar)
    t78626_ar = (((t8548_g))(t78625_ar))(t78608_ar)
    t78627_tp = (((t8549_g))(t78626_ar))(t78607_ar)
    t78628_tp = t5809_g("!(f:A->B->B) b.\n        (!x y s. ~(x = y) ==> (f x (f y s) = f y (f x s)))\n        ==> (ITSET f {} b = b) /\\\n            !x s. FINITE s\n                  ==> (ITSET f s b =\n                       if x IN s then f x (ITSET f (s DELETE x) b)\n                                 else ITSET f (s DELETE x) b)")
    t78629_ar = (t78628_tp, t78627_tp)
    t9927_g(t78629_ar)
end
# source sets.ml:1998:2025560
const t78630_g = let
    t78631_ar = ((t17434_g))(NIL)
    t78632_ar = t11270_g(PCons(t11717_g, NIL))
    t78633_ar = (((t301_g))(t9360_g))(t78632_ar)
    t78634_ar = ((t8739_g))(t78633_ar)
    t78635_ar = ((t8574_g))(t9550_g)
    t78636_ar = t11388_g(PCons(t78559_g, PCons(t76070_g, PCons(t76098_g, NIL))))
    t78637_ar = t9360_g(t77233_g)
    t78638_ar = t11320_g(PCons(t11720_g, NIL))
    t78639_ar = t11326_g(PCons(t11517_g, NIL))
    t78640_ar = (((t8548_g))(t78639_ar))(t78638_ar)
    t78641_ar = (((t8548_g))(t78640_ar))(t78637_ar)
    t78642_ar = (((t8548_g))(t78641_ar))(t78636_ar)
    t78643_ar = (((t8548_g))(t78642_ar))(t78635_ar)
    t78644_ar = (((t8548_g))(t78643_ar))(t8963_g)
    t78645_ar = (((t8548_g))(t78644_ar))(t78634_ar)
    t78646_tp = (((t8548_g))(t78645_ar))(t78631_ar)
    t78647_tp = t5809_g("!s (f:A->B->B) g b.\n        FINITE(s) /\\ (!x. x IN s ==> (f x = g x)) /\\\n        (!x y s. ~(x = y) ==> (f x (f y s) = f y (f x s))) /\\\n        (!x y s. ~(x = y) ==> (g x (g y s) = g y (g x s)))\n        ==> (ITSET f s b = ITSET g s b)")
    t78648_ar = (t78647_tp, t78646_tp)
    t9927_g(t78648_ar)
end
# source sets.ml:2016:2026369
const t78649_g = let
    t78650_ar = t5809_g("CARD (s:A->bool) = ITSET (\\x n. SUC n) s 0")
    ((t41122_g))(t78650_ar)
end
# source sets.ml:2019:2026444
const t78651_g = let
    t78652_ar = t11320_g(PCons(t78649_g, NIL))
    t78653_c = t5809_g("0")
    t78654_c = PCons(t78653_c, NIL)
    t78655_c = t5809_g("\\(x:A) n. SUC n")
    t78656_ar = PCons(t78655_c, t78654_c)
    t78657_ar = t6879_g(t78656_ar, t78559_g)
    t78658_ar = ((t9046_g))(t78657_ar)
    t78659_tp = (((t8548_g))(t78658_ar))(t78652_ar)
    t78660_tp = t5809_g("(CARD ({}:A->bool) = 0) /\\\n   (!(x:A) s. FINITE s ==>\n                 (CARD (x INSERT s) =\n                      if x IN s then CARD s else SUC(CARD s)))")
    t78661_ar = (t78660_tp, t78659_tp)
    t9927_g(t78661_ar)
end
# source sets.ml:2027:2026717
const t78662_g = let
    t78663_ar = ((t76218_g))(NIL)
    t78664_ar = t5809_g("x:A INSERT s INTER t = EMPTY")
    t78665_ar = ((t9082_g))(t78664_ar)
    t78666_ar = ((t11330_g))(NIL)
    t78667_ar = ((t8739_g))(t9360_g)
    t78668_ar = ((t11330_g))(PCons(t42965_g, PCons(t43735_g, NIL)))
    t78669_ar = (((t8548_g))(t78668_ar))(t78667_ar)
    t78670_ar = (((t8548_g))(t78669_ar))(t78666_ar)
    t78671_ar = (((t8548_g))(t78670_ar))(t78665_ar)
    t78672_c = (((t8548_g))(t78671_ar))(t78663_ar)
    t78673_c = PCons(t78672_c, NIL)
    t78674_ar = t17435_g(NIL)
    t78675_ar = t11320_g(PCons(t75995_g, PCons(t76098_g, PCons(t76086_g, PCons(t76070_g, NIL)))))
    t78676_ar = t5809_g("(x:A INSERT s) INTER t = EMPTY")
    t78677_ar = ((t9082_g))(t78676_ar)
    t78678_ar = ((t11330_g))(PCons(t76078_g, NIL))
    t78679_ar = (((t8548_g))(t78678_ar))(t78677_ar)
    t78680_ar = (((t8548_g))(t78679_ar))(t78675_ar)
    t78681_c = (((t8548_g))(t78680_ar))(t78674_ar)
    t78682_ar = PCons(t78681_c, t78673_c)
    t78683_ar = t5809_g("~(x:A IN (s UNION t))")
    t78684_ar = (((t9575_g))(t78683_ar))(t8694_g)
    t78685_ar = ((t11330_g))(NIL)
    t78686_ar = ((t11330_g))(NIL)
    t78687_ar = ((t6576_g))(t78651_g)
    t78688_c = t5809_g("s:A->bool UNION t")
    t78689_c = PCons(t78688_c, NIL)
    t78690_c = t5809_g("x:A")
    t78691_ar = PCons(t78690_c, t78689_c)
    t78692_ar = t6879_g(t78691_ar, t78687_ar)
    t78693_ar = ((t9046_g))(t78692_ar)
    t78694_ar = ((t6576_g))(t78651_g)
    t78695_c = t5809_g("s:A->bool")
    t78696_c = PCons(t78695_c, NIL)
    t78697_c = t5809_g("x:A")
    t78698_ar = PCons(t78697_c, t78696_c)
    t78699_ar = t6879_g(t78698_ar, t78694_ar)
    t78700_ar = ((t9046_g))(t78699_ar)
    t78701_ar = ((t11330_g))(NIL)
    t78702_ar = t9360_g(t77520_g)
    t78703_ar = ((t11330_g))(NIL)
    t78704_ar = (((t8548_g))(t78703_ar))(t78702_ar)
    t78705_c = (((t8548_g))(t78704_ar))(t78701_ar)
    t78706_ar = PCons(t78705_c, PCons(t8567_g, NIL))
    t78707_ar = t5809_g("FINITE ((s:A->bool) UNION t) /\\ FINITE s")
    t78708_ar = (((t9575_g))(t78707_ar))(t9517_g)
    t78709_c = ((t76218_g))(NIL)
    t78710_ar = PCons(t78709_c, PCons(t8567_g, NIL))
    t78711_ar = t5809_g("(x:A INSERT s) UNION t = x INSERT (s UNION t)")
    t78712_ar = (((t9575_g))(t78711_ar))(t8981_g)
    t78713_ar = ((t8574_g))(t9550_g)
    t78714_ar = t5809_g("s:A->bool")
    t78715_ar = ((t9222_g))(t78714_ar)
    t78716_ar = t5809_g("x:A")
    t78717_ar = ((t9222_g))(t78716_ar)
    t78718_ar = t11320_g(PCons(t76378_g, PCons(t78651_g, PCons(t76490_g, PCons(t43735_g, NIL)))))
    t78719_ar = t9360_g(t77233_g)
    t78720_ar = t11320_g(PCons(t11720_g, NIL))
    t78721_ar = t5809_g("a /\\ b /\\ c ==> d <=> a ==> b /\\ c ==> d")
    t78722_c = ((t14044_g))(t78721_ar)
    t78723_ar = PCons(t78722_c, NIL)
    t78724_ar = t11320_g(t78723_ar)
    t78725_ar = (((t8548_g))(t78724_ar))(t78720_ar)
    t78726_ar = (((t8548_g))(t78725_ar))(t78719_ar)
    t78727_ar = (((t8548_g))(t78726_ar))(t78718_ar)
    t78728_ar = (((t8548_g))(t78727_ar))(t78717_ar)
    t78729_ar = (((t8548_g))(t78728_ar))(t78715_ar)
    t78730_ar = (((t8548_g))(t78729_ar))(t78713_ar)
    t78731_ar = (((t8548_g))(t78730_ar))(t78712_ar)
    t78732_ar = (((t8549_g))(t78731_ar))(t78710_ar)
    t78733_ar = (((t8548_g))(t78732_ar))(t78708_ar)
    t78734_ar = (((t8549_g))(t78733_ar))(t78706_ar)
    t78735_ar = (((t8548_g))(t78734_ar))(t78700_ar)
    t78736_ar = (((t8548_g))(t78735_ar))(t78693_ar)
    t78737_ar = (((t8548_g))(t78736_ar))(t78686_ar)
    t78738_ar = (((t8548_g))(t78737_ar))(t9020_g)
    t78739_ar = (((t8548_g))(t78738_ar))(t9020_g)
    t78740_ar = (((t8548_g))(t78739_ar))(t78685_ar)
    t78741_ar = (((t8548_g))(t78740_ar))(t78684_ar)
    t78742_tp = (((t8549_g))(t78741_ar))(t78682_ar)
    t78743_tp = t5809_g("!(s:A->bool) t. FINITE(s) /\\ FINITE(t) /\\ (s INTER t = EMPTY)\n         ==> (CARD (s UNION t) = CARD s + CARD t)")
    t78744_ar = (t78743_tp, t78742_tp)
    t9927_g(t78744_ar)
end
# source sets.ml:2053:2028063
const t78745_g = let
    t78746_ar = ((t76218_g))(NIL)
    t78747_ar = t5809_g("~(x:A IN s)")
    t78748_ar = ((t9082_g))(t78747_ar)
    t78749_ar = (((t8548_g))(t8963_g))(t78748_ar)
    t78750_c = (((t8548_g))(t78749_ar))(t78746_ar)
    t78751_c = PCons(t78750_c, NIL)
    t78752_ar = ((t11397_g))(PCons(t78651_g, PCons(t77597_g, PCons(t76104_g, PCons(t45139_g, NIL)))))
    t78753_ar = ((t76218_g))(NIL)
    t78754_ar = t5809_g("x:A IN s")
    t78755_ar = ((t9082_g))(t78754_ar)
    t78756_c = (((t8548_g))(t78755_ar))(t78753_ar)
    t78757_ar = PCons(t78756_c, PCons(t8567_g, NIL))
    t78760_ar = t5809_g("s = x:A INSERT (s DELETE x)")
    t78761_ar = (((t9575_g))(t78760_ar))((t78758_a) -> begin
    @nospecialize t78758_a
        t78759_ar = (((t301_g))(t5977_g))(t6261_g)
    return t11311_g(t78759_ar, PCons(t78758_a, NIL))
end)
    t78762_ar = (((t8549_g))(t78761_ar))(t78757_ar)
    t78763_c = (((t8548_g))(t78762_ar))(t78752_ar)
    t78764_ar = PCons(t78763_c, t78751_c)
    t78765_ar = ((t8574_g))(t9550_g)
    t78766_ar = (((t8548_g))(t78765_ar))(t14101_g)
    t78767_tp = (((t8549_g))(t78766_ar))(t78764_ar)
    t78768_tp = t5809_g("!x:A s. FINITE(s)\n           ==> (CARD(s DELETE x) = if x IN s then CARD(s) - 1 else CARD(s))")
    t78769_ar = (t78768_tp, t78767_tp)
    t9927_g(t78769_ar)
end
# source sets.ml:2063:2028545
const t78770_g = let
    t78771_tp = t17435_g(PCons(t78662_g, PCons(t77452_g, PCons(t76370_g, NIL))))
    t78772_tp = t5809_g("!s t u:A->bool.\n        FINITE u /\\ s INTER t = {} /\\ s UNION t = u\n        ==> (CARD s + CARD t = CARD u)")
    t78773_ar = (t78772_tp, t78771_tp)
    t9927_g(t78773_ar)
end
# source sets.ml:2069:2028740
const t78774_g = let
    t78775_ar = (((t8824_g))(t76218_g))(NIL)
    t78776_ar = ((t11397_g))(NIL)
    t78777_ar = t9360_g(t78770_g)
    t78778_ar = t5809_g("a + b:num = c ==> a = c - b")
    t78779_ar = ((t74695_g))(t78778_ar)
    t78780_ar = t9360_g(t78779_ar)
    t78781_ar = ((t8574_g))(t9550_g)
    t78782_ar = (((t8548_g))(t78781_ar))(t78780_ar)
    t78783_ar = (((t8548_g))(t78782_ar))(t78777_ar)
    t78784_ar = (((t8548_g))(t78783_ar))(t78776_ar)
    t78785_tp = (((t8548_g))(t78784_ar))(t78775_ar)
    t78786_tp = t5809_g("!s t:A->bool. FINITE s /\\ t SUBSET s ==> CARD(s DIFF t) = CARD s - CARD t")
    t78787_ar = (t78786_tp, t78785_tp)
    t9927_g(t78787_ar)
end
# source sets.ml:2075:2028999
const t78788_g = let
    t78789_ar = t11388_g(PCons(t78651_g, PCons(t76609_g, PCons(t43185_g, NIL))))
    t78790_ar = t9360_g(t77233_g)
    t78791_tp = (((t8548_g))(t78790_ar))(t78789_ar)
    t78792_tp = t5809_g("!s:A->bool. FINITE s ==> ((CARD s = 0) <=> (s = {}))")
    t78793_ar = (t78792_tp, t78791_tp)
    t9927_g(t78793_ar)
end
# source sets.ml:2080:2029176
const t78794_g = let
    t78795_tp = t11388_g(PCons(t78651_g, PCons(t77562_g, PCons(t77448_g, PCons(t76070_g, PCons(t48349_g, NIL))))))
    t78796_tp = t5809_g("!a:A. CARD {a} = 1")
    t78797_ar = (t78796_tp, t78795_tp)
    t9927_g(t78797_ar)
end
# source sets.ml:2084:2029301
const t78798_g = let
    t78799_tp = ((t40967_g))(PCons(t78651_g, PCons(t77448_g, PCons(t77562_g, NIL))))
    t78800_tp = t5809_g("!a (b:A). CARD{a,b} <= 2")
    t78801_ar = (t78800_tp, t78799_tp)
    t9927_g(t78801_ar)
end
# source sets.ml:2088:2029410
const t78802_g = let
    t78803_tp = ((t40967_g))(PCons(t78651_g, PCons(t77448_g, PCons(t77562_g, NIL))))
    t78804_tp = t5809_g("!a b (c:A). CARD{a,b,c} <= 3")
    t78805_ar = (t78804_tp, t78803_tp)
    t9927_g(t78805_ar)
end
# source sets.ml:2092:2029523
const t78806_g = let
    t78807_tp = ((t40967_g))(PCons(t78651_g, PCons(t77448_g, PCons(t77562_g, NIL))))
    t78808_tp = t5809_g("!a b c (d:A). CARD{a,b,c,d} <= 4")
    t78809_ar = (t78808_tp, t78807_tp)
    t9927_g(t78809_ar)
end
# source sets.ml:2100:2029881
const t78810_g = let
    t78811_ar = t5809_g("n - 1 < n <=> ~(n = 0)")
    t78812_c = ((t74695_g))(t78811_ar)
    t78813_c = PCons(t78812_c, NIL)
    t78814_c = PCons(t78788_g, t78813_c)
    t78815_c = PCons(t78745_g, t78814_c)
    t78816_ar = PCons(t77597_g, t78815_c)
    t78817_ar = ((t11397_g))(t78816_ar)
    t78818_ar = t5809_g("s DELETE (x:A)")
    t78819_ar = ((t6794_g))(t78818_ar)
    t78820_ar = (((t301_g))(t9046_g))(t78819_ar)
    t78821_ar = t9571_g(t78820_ar)
    t78822_ar = (((t9434_g))(t8694_g))(t9360_g)
    t78823_ar = t5809_g("x:A")
    t78824_ar = (((t9480_g))(t78823_ar))(t78822_ar)
    t78825_ar = t9477_g(t78824_ar)
    t78826_ar = ((t11330_g))(NIL)
    t78827_ar = t5809_g("s:A->bool")
    t78828_ar = ((t6794_g))(t78827_ar)
    t78829_ar = (((t301_g))(t9046_g))(t78828_ar)
    t78830_ar = t9477_g(t78829_ar)
    t78831_ar = t5809_g("!s. FINITE s /\\ ~(s = {}) ==> ?x:A. x IN s /\\ (P(s DELETE x) ==> P s)")
    t78832_ar = ((t9082_g))(t78831_ar)
    t78833_ar = ((t11330_g))(NIL)
    t78834_ar = t5809_g("s:A->bool = {}")
    t78835_ar = t13728_g(t78834_ar)
    t78836_ar = t5809_g("CARD(s:A->bool)")
    t78837_ar = ((t48051_g))(t78836_ar)
    t78838_ar = (((t8548_g))(t9225_g))(t9550_g)
    t78839_ar = (((t8548_g))(t78838_ar))(t9225_g)
    t78840_ar = (((t8548_g))(t78839_ar))(t78837_ar)
    t78841_ar = (((t8548_g))(t78840_ar))(t78835_ar)
    t78842_ar = (((t8548_g))(t78841_ar))(t78833_ar)
    t78843_ar = (((t8548_g))(t78842_ar))(t9020_g)
    t78844_ar = (((t8548_g))(t78843_ar))(t78832_ar)
    t78845_ar = (((t8548_g))(t78844_ar))(t78830_ar)
    t78846_ar = (((t8548_g))(t78845_ar))(t78826_ar)
    t78847_ar = (((t8548_g))(t78846_ar))(t78825_ar)
    t78848_ar = (((t8548_g))(t78847_ar))(t78821_ar)
    t78849_tp = (((t8548_g))(t78848_ar))(t78817_ar)
    t78850_tp = t5809_g("!P. P {} /\\\n       (!s. FINITE s /\\ ~(s = {}) ==> ?x. x IN s /\\ (P(s DELETE x) ==> P s))\n       ==> !s:A->bool. FINITE s ==> P s")
    t78851_ar = (t78850_tp, t78849_tp)
    t9927_g(t78851_ar)
end
# source sets.ml:2118:2030851
const t78852_g = let
    t78853_ar = t5809_g("(s:A->bool) HAS_SIZE n <=> FINITE s /\\ CARD s = n")
    ((t41122_g))(t78853_ar)
end
# source sets.ml:2121:2030938
const t78854_g = let
    t78855_tp = t11388_g(PCons(t78852_g, NIL))
    t78856_tp = t5809_g("!(s:A->bool) n. s HAS_SIZE n ==> CARD s = n")
    t78857_ar = (t78856_tp, t78855_tp)
    t9927_g(t78857_ar)
end
# source sets.ml:2125:2031038
const t78858_g = let
    t78859_ar = ((t11330_g))(PCons(t43185_g, NIL))
    t78864_ar = ((t8739_g))((t78860_a) -> begin
    @nospecialize t78860_a
        t78861_ar = ((t6576_g))(t78651_g)
        t78862_c = (((t8160_g))(t78861_ar))(t78860_a)
        t78863_ar = PCons(t78862_c, NIL)
    return t11320_g(t78863_ar)
end)
    t78865_ar = ((t8574_g))(t9225_g)
    t78866_ar = t11320_g(PCons(t76609_g, NIL))
    t78867_ar = t9360_g(t77233_g)
    t78868_tp = t5809_g("s:A->bool")
    t78869_tp = t5809_g("s:A->bool")
    t78870_ar = (t78869_tp, t78868_tp)
    t78871_ar = ((t9106_g))(t78870_ar)
    t78872_ar = (((t301_g))(t9046_g))(t6550_g)
    t78873_ar = ((t8739_g))(t78872_ar)
    t78874_ar = (((t301_g))(t9046_g))(t6576_g)
    t78875_ar = ((t8739_g))(t78874_ar)
    t78876_ar = ((t11330_g))(PCons(t76053_g, PCons(t78651_g, NIL)))
    t78877_ar = t11320_g(PCons(t78852_g, NIL))
    t78878_ar = ((t8574_g))(t9225_g)
    t78879_ar = (((t8548_g))(t78878_ar))(t78877_ar)
    t78880_ar = (((t8548_g))(t78879_ar))(t9062_g)
    t78881_ar = (((t8548_g))(t78880_ar))(t9020_g)
    t78882_ar = (((t8548_g))(t78881_ar))(t78876_ar)
    t78883_ar = (((t8548_g))(t78882_ar))(t78875_ar)
    t78884_ar = (((t8548_g))(t78883_ar))(t78873_ar)
    t78885_ar = (((t8548_g))(t78884_ar))(t78871_ar)
    t78886_ar = (((t8548_g))(t78885_ar))(t78867_ar)
    t78887_ar = (((t8548_g))(t78886_ar))(t78866_ar)
    t78888_ar = (((t8548_g))(t78887_ar))(t78865_ar)
    t78889_ar = (((t8548_g))(t78888_ar))(t9550_g)
    t78890_ar = (((t8548_g))(t78889_ar))(t78864_ar)
    t78891_tp = (((t8548_g))(t78890_ar))(t78859_ar)
    t78892_tp = t5809_g("!(s:A->bool). s HAS_SIZE 0 <=> (s = {})")
    t78893_ar = (t78892_tp, t78891_tp)
    t9927_g(t78893_ar)
end
# source sets.ml:2139:2031580
const t78894_g = let
    t78895_c = ((t17434_g))(NIL)
    t78896_c = PCons(t78895_c, NIL)
    t78897_ar = ((t76218_g))(NIL)
    t78898_ar = t5809_g("a:A IN s")
    t78899_ar = ((t9082_g))(t78898_ar)
    t78900_c = (((t8548_g))(t78899_ar))(t78897_ar)
    t78901_ar = PCons(t78900_c, t78896_c)
    t78902_ar = t5809_g("a INSERT (s DELETE a:A) = s")
    t78903_ar = (((t9575_g))(t78902_ar))(t8981_g)
    t78904_ar = ((t11330_g))(PCons(t77597_g, PCons(t76104_g, NIL)))
    t78905_ar = ((t6576_g))(t78651_g)
    t78906_c = t5809_g("s DELETE a:A")
    t78907_c = PCons(t78906_c, NIL)
    t78908_c = t5809_g("a:A")
    t78909_ar = PCons(t78908_c, t78907_c)
    t78910_ar = t6879_g(t78909_ar, t78905_ar)
    t78911_ar = ((t9046_g))(t78910_ar)
    t78912_ar = t5809_g("a:A")
    t78913_ar = ((t9223_g))(t78912_ar)
    t78914_ar = t9477_g(t78913_ar)
    t78915_c = ((t6377_g))(t76268_g)
    t78916_ar = PCons(t78915_c, NIL)
    t78917_ar = t11261_g(t282_g, t78916_ar)
    t78918_ar = (((t301_g))(t9046_g))(t78917_ar)
    t78919_ar = ((t8739_g))(t78918_ar)
    t78920_ar = (((t8548_g))(t78919_ar))(t78914_ar)
    t78921_ar = (((t8548_g))(t78920_ar))(t78911_ar)
    t78922_ar = (((t8548_g))(t78921_ar))(t78904_ar)
    t78923_ar = (((t8548_g))(t78922_ar))(t78903_ar)
    t78924_c = (((t8549_g))(t78923_ar))(t78901_ar)
    t78925_c = PCons(t78924_c, NIL)
    t78926_ar = t17435_g(NIL)
    t78927_ar = ((t11330_g))(PCons(t42965_g, NIL))
    t78928_c = (((t8548_g))(t78927_ar))(t78926_ar)
    t78929_c = PCons(t78928_c, NIL)
    t78930_ar = ((t76218_g))(NIL)
    t78931_ar = t5809_g("a:A IN s")
    t78932_ar = ((t9082_g))(t78931_ar)
    t78933_c = (((t8548_g))(t78932_ar))(t78930_ar)
    t78934_ar = PCons(t78933_c, t78929_c)
    t78935_ar = t5809_g("a INSERT (s DELETE a:A) = s")
    t78936_ar = (((t9575_g))(t78935_ar))(t8981_g)
    t78937_ar = ((t11330_g))(PCons(t77597_g, PCons(t76104_g, NIL)))
    t78938_ar = ((t6576_g))(t78651_g)
    t78939_c = t5809_g("s DELETE a:A")
    t78940_c = PCons(t78939_c, NIL)
    t78941_c = t5809_g("a:A")
    t78942_ar = PCons(t78941_c, t78940_c)
    t78943_ar = t6879_g(t78942_ar, t78938_ar)
    t78944_ar = ((t9046_g))(t78943_ar)
    t78945_ar = (((t8548_g))(t78944_ar))(t78937_ar)
    t78946_ar = (((t8548_g))(t78945_ar))(t78936_ar)
    t78947_c = (((t8549_g))(t78946_ar))(t78934_ar)
    t78948_ar = PCons(t78947_c, t78925_c)
    t78949_ar = ((t8574_g))(t9550_g)
    t78950_ar = ((t11330_g))(PCons(t13844_g, PCons(t76268_g, NIL)))
    t78951_ar = t5809_g("FINITE(s:A->bool)")
    t78952_ar = t13728_g(t78951_ar)
    t78953_ar = t11320_g(PCons(t77597_g, NIL))
    t78954_ar = ((t11330_g))(PCons(t78651_g, PCons(t76053_g, PCons(t76070_g, PCons(t43185_g, NIL)))))
    t78955_ar = t5809_g("s:A->bool = {}")
    t78956_ar = t13728_g(t78955_ar)
    t78957_ar = t11320_g(PCons(t78852_g, NIL))
    t78958_ar = ((t8574_g))(t9225_g)
    t78959_ar = (((t8548_g))(t78958_ar))(t78957_ar)
    t78960_ar = (((t8548_g))(t78959_ar))(t78956_ar)
    t78961_ar = (((t8548_g))(t78960_ar))(t78954_ar)
    t78962_ar = (((t8548_g))(t78961_ar))(t78953_ar)
    t78963_ar = (((t8548_g))(t78962_ar))(t78952_ar)
    t78964_ar = (((t8548_g))(t78963_ar))(t78950_ar)
    t78965_ar = (((t8548_g))(t78964_ar))(t9062_g)
    t78966_ar = (((t8548_g))(t78965_ar))(t78949_ar)
    t78967_tp = (((t8549_g))(t78966_ar))(t78948_ar)
    t78968_tp = t5809_g("!(s:A->bool) n. s HAS_SIZE (SUC n) <=>\n                   ~(s = {}) /\\ !a. a IN s ==> (s DELETE a) HAS_SIZE n")
    t78969_ar = (t78968_tp, t78967_tp)
    t9927_g(t78969_ar)
end
# source sets.ml:2162:2032708
const t78970_g = let
    t78971_tp = t11388_g(PCons(t78852_g, PCons(t77539_g, PCons(t76043_g, PCons(t78662_g, NIL)))))
    t78972_tp = t5809_g("!(s:A->bool) t m n.\n        s HAS_SIZE m /\\ t HAS_SIZE n /\\ DISJOINT s t\n        ==> (s UNION t) HAS_SIZE (m + n)")
    t78973_ar = (t78972_tp, t78971_tp)
    t9927_g(t78973_ar)
end
# source sets.ml:2168:2032915
const t78974_g = let
    t78975_tp = t11388_g(PCons(t78852_g, PCons(t78006_g, PCons(t78774_g, NIL))))
    t78976_tp = t5809_g("!(s:A->bool) t m n.\n        s HAS_SIZE m /\\ t HAS_SIZE n /\\ t SUBSET s\n        ==> (s DIFF t) HAS_SIZE (m - n)")
    t78977_ar = (t78976_tp, t78975_tp)
    t9927_g(t78977_ar)
end
# source sets.ml:2174:2033106
const t78978_g = let
    t78979_ar = ((t40975_g))(PCons(t76098_g, NIL))
    t78980_ar = ((t11397_g))(PCons(t76003_g, PCons(t11723_g, NIL)))
    t78981_ar = t5809_g("DISJOINT a (UNIONS s) <=> !x. x IN s ==> DISJOINT a x")
    t78982_c = t76249_g(t78981_ar)
    t78983_ar = PCons(t78982_c, NIL)
    t78984_ar = t11320_g(t78983_ar)
    t78985_ar = ((t11397_g))(PCons(t76098_g, NIL))
    t78986_ar = t9360_g(t78970_g)
    t78987_ar = t5809_g("SUC a * b = b + a * b")
    t78988_c = ((t74695_g))(t78987_ar)
    t78989_ar = PCons(t78988_c, NIL)
    t78990_ar = t11320_g(t78989_ar)
    t78991_ar = t5809_g("UNIONS {t y | y IN x INSERT s} = t x UNION UNIONS {t y | y IN s}")
    t78992_c = t76249_g(t78991_ar)
    t78993_ar = PCons(t78992_c, NIL)
    t78994_ar = t11320_g(t78993_ar)
    t78995_ar = (((t301_g))(t8981_g))(t5870_g)
    t78996_ar = (((t9434_g))(t78995_ar))(t9517_g)
    t78997_ar = t9477_g(t78996_ar)
    t78998_ar = ((t11397_g))(PCons(t78651_g, NIL))
    t78999_c = t5809_g("n:num")
    t79000_c = PCons(t78999_c, NIL)
    t79001_c = t5809_g("m:num")
    t79002_c = PCons(t79001_c, t79000_c)
    t79003_c = t5809_g("t:A->B->bool")
    t79004_ar = PCons(t79003_c, t79002_c)
    t79005_ar = t8592_g(t9222_g, t79004_ar)
    t79006_c = t5809_g("s:A->bool")
    t79007_c = PCons(t79006_c, NIL)
    t79008_c = t5809_g("x:A")
    t79009_ar = PCons(t79008_c, t79007_c)
    t79010_ar = t8592_g(t9222_g, t79009_ar)
    t79011_ar = t11320_g(PCons(t76003_g, PCons(t76070_g, NIL)))
    t79012_ar = t11320_g(PCons(t43829_g, PCons(t78858_g, PCons(t76757_g, NIL))))
    t79013_ar = ((t284_g))(t8567_g)
    t79014_ar = (((t301_g))(t8981_g))(t5870_g)
    t79015_ar = (((t9434_g))(t79014_ar))(t79013_ar)
    t79016_ar = t9477_g(t79015_ar)
    t79017_ar = t11320_g(PCons(t78651_g, NIL))
    t79018_ar = ((t8574_g))(t9225_g)
    t79019_ar = (((t8548_g))(t79018_ar))(t79017_ar)
    t79020_ar = (((t8548_g))(t79019_ar))(t79016_ar)
    t79021_ar = (((t8548_g))(t79020_ar))(t79012_ar)
    t79022_c = (((t8548_g))(t79021_ar))(t79011_ar)
    t79023_ar = PCons(t79022_c, PCons(t8567_g, NIL))
    t79024_ar = t9360_g(t77233_g)
    t79025_ar = t11320_g(PCons(t11720_g, NIL))
    t79026_ar = t11326_g(PCons(t11517_g, NIL))
    t79027_c = ((t6377_g))(t11499_g)
    t79028_ar = PCons(t79027_c, NIL)
    t79029_ar = t11320_g(t79028_ar)
    t79030_ar = (((t431_g))(2))(t5990_g)
    t79031_ar = (((t431_g))(4))(t6052_g)
    t79032_ar = (((t301_g))(t79031_ar))(t79030_ar)
    t79033_ar = t11311_g(t79032_ar, PCons(t78852_g, NIL))
    t79034_ar = (((t8548_g))(t79033_ar))(t79029_ar)
    t79035_ar = (((t8548_g))(t79034_ar))(t79026_ar)
    t79036_ar = (((t8548_g))(t79035_ar))(t79025_ar)
    t79037_ar = (((t8548_g))(t79036_ar))(t79024_ar)
    t79038_ar = (((t8548_g))(t79037_ar))(t9267_g)
    t79039_ar = (((t8549_g))(t79038_ar))(t79023_ar)
    t79040_ar = (((t8548_g))(t79039_ar))(t79010_ar)
    t79041_ar = (((t8548_g))(t79040_ar))(t9550_g)
    t79042_ar = (((t8548_g))(t79041_ar))(t79005_ar)
    t79043_ar = (((t8548_g))(t79042_ar))(t78998_ar)
    t79044_ar = (((t8548_g))(t79043_ar))(t78997_ar)
    t79045_ar = (((t8548_g))(t79044_ar))(t78994_ar)
    t79046_ar = (((t8548_g))(t79045_ar))(t78990_ar)
    t79047_ar = (((t8548_g))(t79046_ar))(t78986_ar)
    t79048_ar = (((t8548_g))(t79047_ar))(t78985_ar)
    t79049_ar = (((t8548_g))(t79048_ar))(t78984_ar)
    t79050_ar = (((t8548_g))(t79049_ar))(t78980_ar)
    t79051_tp = (((t8548_g))(t79050_ar))(t78979_ar)
    t79052_tp = t5809_g("!s t:A->B->bool m n.\n        s HAS_SIZE m /\\\n        (!x. x IN s ==> t(x) HAS_SIZE n) /\\\n        (!x y. x IN s /\\ y IN s /\\ ~(x = y) ==> DISJOINT (t x) (t y))\n        ==> UNIONS {t(x) | x IN s} HAS_SIZE (m * n)")
    t79053_ar = (t79052_tp, t79051_tp)
    t9927_g(t79053_ar)
end
# source sets.ml:2202:2034458
const t79054_g = let
    t79055_tp = t11320_g(PCons(t78852_g, NIL))
    t79056_tp = t5809_g("!s:A->bool. FINITE s <=> s HAS_SIZE CARD s")
    t79057_ar = (t79056_tp, t79055_tp)
    t9927_g(t79057_ar)
end
# source sets.ml:2210:2034803
const t79058_g = let
    t79059_ar = t5809_g("a IN s ==> (s = a INSERT (s DELETE a))")
    l79060_lemma = t76249_g(t79059_ar)
    t79061_c = t11388_g(PCons(t11723_g, PCons(t78852_g, PCons(t78651_g, PCons(t77562_g, NIL)))))
    t79062_c = PCons(t79061_c, NIL)
    t79063_ar = t17435_g(PCons(l79060_lemma, PCons(t76104_g, NIL)))
    t79064_c = ((t6377_g))(t76268_g)
    t79065_c = PCons(t79064_c, NIL)
    t79066_ar = PCons(t78894_g, t79065_c)
    t79067_ar = t11320_g(t79066_ar)
    t79068_c = (((t8548_g))(t79067_ar))(t79063_ar)
    t79069_ar = PCons(t79068_c, t79062_c)
    t79070_ar = ((t8574_g))(t9550_g)
    t79071_ar = t11320_g(PCons(t78858_g, NIL))
    t79072_ar = (((t8548_g))(t79071_ar))(t79070_ar)
    t79073_ar = (((t8548_g))(t79072_ar))(t9062_g)
    t79074_tp = (((t8549_g))(t79073_ar))(t79069_ar)
    t79075_tp = t5809_g("(s HAS_SIZE 0 <=> s = {}) /\\\n   (s HAS_SIZE (SUC n) <=>\n        ?(a:A) t. t HAS_SIZE n /\\ ~(a IN t) /\\ (s = a INSERT t))")
    t79076_ar = (t79075_tp, t79074_tp)
    t9927_g(t79076_ar)
end
# source sets.ml:2224:2035501
const t79077_g = let
    t79078_tp = ((t76218_g))(NIL)
    t79079_tp = t5809_g("(~((a:A) IN {}) /\\ P <=> P) /\\\n     (~(a IN {b}) /\\ P <=> ~(a = b) /\\ P) /\\\n     (~(a IN (b INSERT cs)) /\\ P <=> ~(a = b) /\\ ~(a IN cs) /\\ P)")
    t79080_ar = (t79079_tp, t79078_tp)
    l79081_pth = t9927_g(t79080_ar)
    t79082_ar = t17435_g(NIL)
    t79083_ar = t11320_g(PCons(t79058_g, NIL))
    t79084_tp = (((t8548_g))(t79083_ar))(t79082_ar)
    t79085_tp = t5809_g("((?s. s HAS_SIZE 0 /\\ P s) <=> P {}) /\\\n     ((?s. s HAS_SIZE (SUC n) /\\ P s) <=>\n      (?(a:A) s. s HAS_SIZE n /\\ ~(a IN s) /\\ P(a INSERT s)))")
    t79086_ar = (t79085_tp, t79084_tp)
    l79087_qth = t9927_g(t79086_ar)
    t79088_c = ((t6550_g))(l79087_qth)
    t79089_ar = PCons(t79088_c, NIL)
    l79090_qconv_0 = t11246_g(t282_g, t79089_ar)
    t79091_c = ((t6576_g))(l79087_qth)
    t79092_ar = PCons(t79091_c, NIL)
    l79093_qconv_1 = t11246_g(t282_g, t79092_ar)
    t79094_c = ((t6550_g))(l79081_pth)
    t79095_ar = PCons(t79094_c, NIL)
    l79096_rconv_0 = t11246_g(t282_g, t79095_ar)
    t79097_c = ((t6576_g))(l79081_pth)
    t79098_ar = PCons(t79097_c, NIL)
    l79099_rconv_1 = t11246_g(t282_g, t79098_ar)
    t79100_cell = MLRef(nothing)
    t79100_cell[] = (t79101_a) -> begin
    @nospecialize t79101_a
        t79102_ar = ((t6052_g))(t79100_cell[])
        t79103_ar = ((t5977_g))(t50572_g)
        t79104_ar = ((t5990_g))(t79103_ar)
        t79105_ar = ((t6052_g))(t79104_ar)
        t79106_ar = (((t5919_g))(t79105_ar))(l79093_qconv_1)
        t79107_ar = (((t5919_g))(t79106_ar))(t79102_ar)
    return t5930_g(l79090_qconv_0, t79107_ar, t79101_a)
end
    t79108_cell = MLRef(nothing)
    t79108_cell[] = (t79109_a) -> begin
    @nospecialize t79109_a
        t79110_ar = ((t5977_g))(t79108_cell[])
        t79111_ar = (((t5919_g))(l79099_rconv_1))(t79110_ar)
        t79112_ar = (((t5919_g))(l79096_rconv_0))(t79108_cell[])
        t79113_ar = (((t5930_g))(t79112_ar))(t79111_ar)
    return t5930_g(t79113_ar, t5918_g, t79109_a)
end
    t79114_ar = ((t6052_g))(t79100_cell[])
    t79115_c = ((t6576_g))(t79058_g)
    t79116_ar = PCons(t79115_c, NIL)
    t79117_ar = t11246_g(t282_g, t79116_ar)
    t79118_ar = ((t5977_g))(t50572_g)
    t79119_ar = (((t5919_g))(t79118_ar))(t79117_ar)
    t79120_ar = (((t5919_g))(t79119_ar))(t79114_ar)
    t79121_c = ((t6550_g))(t79058_g)
    t79122_ar = PCons(t79121_c, NIL)
    t79123_ar = t11246_g(t282_g, t79122_ar)
    l79124_HAS_SIZE_CONV = (((t5930_g))(t79123_ar))(t79120_ar)
    (t79125_a) -> begin
    @nospecialize t79125_a
        l79126_th = ((l79124_HAS_SIZE_CONV))(t79125_a)
        t79127_ar = concl(l79126_th)
        l79128_tm_ = rand(t79127_ar)
        t79129_lv = ((t2149_g))(l79128_tm_)
        l79130_evs = getfield((t79129_lv), 1)
        l79131_bod = getfield((t79129_lv), 2)
        t79132_ifr = nothing
        if (ml_eq(l79130_evs, NIL))
            t79132_ifr = l79126_th
        else
            t79133_ar = ((t632_g))(l79130_evs)
            l79134_th_ = (((((t431_g))(t79133_ar))(t6052_g))(t79108_cell[]))(l79128_tm_)
            t79132_ifr = TRANS(l79126_th, l79134_th_)
        end
    return t79132_ifr
end
end
# source sets.ml:2265:2037169
const t79135_g = let
    t79136_ar = ((t76218_g))(NIL)
    t79137_ar = t5809_g("a:A->bool SUBSET b")
    t79138_ar = ((t9082_g))(t79137_ar)
    t79139_c = (((t8548_g))(t79138_ar))(t79136_ar)
    t79140_c = PCons(t79139_c, NIL)
    t79141_ar = ((t11330_g))(PCons(t78852_g, NIL))
    t79142_c = ((t6377_g))(t78858_g)
    t79143_ar = PCons(t79142_c, NIL)
    t79144_ar = t11320_g(t79143_ar)
    t79145_c = (((t8548_g))(t79144_ar))(t79141_ar)
    t79146_ar = PCons(t79145_c, t79140_c)
    t79147_ar = t5809_g("b:A->bool DIFF a = EMPTY")
    t79148_ar = (((t9575_g))(t79147_ar))(t9046_g)
    t79149_ar = t5809_g("(a = a + b) <=> (b = 0)")
    t79150_c = ((t74695_g))(t79149_ar)
    t79151_ar = PCons(t79150_c, NIL)
    t79152_ar = t11320_g(t79151_ar)
    t79153_ar = ((t11330_g))(NIL)
    t79154_ar = ((t76218_g))(NIL)
    t79155_ar = t5809_g("a:A->bool SUBSET b")
    t79156_ar = ((t9082_g))(t79155_ar)
    t79157_c = (((t8548_g))(t79156_ar))(t79154_ar)
    t79158_ar = PCons(t79157_c, PCons(t8567_g, NIL))
    t79159_ar = t5809_g("a UNION (b:A->bool DIFF a) = b")
    t79160_ar = (((t9575_g))(t79159_ar))(t8694_g)
    t79161_ar = ((t11330_g))(NIL)
    t79162_c = ((t76218_g))(NIL)
    t79163_ar = PCons(t79162_c, PCons(t8567_g, NIL))
    t79164_ar = t5809_g("a:A->bool INTER (b DIFF a) = EMPTY")
    t79165_ar = (((t9575_g))(t79164_ar))(t8694_g)
    t79166_ar = ((t76218_g))(NIL)
    t79167_ar = ((t11330_g))(NIL)
    t79168_ar = t5809_g("b:A->bool")
    t79169_ar = ((t9224_g))(t79168_ar)
    t79170_ar = t9360_g(t77452_g)
    t79171_ar = (((t8548_g))(t79170_ar))(t79169_ar)
    t79172_ar = (((t8548_g))(t79171_ar))(t79167_ar)
    t79173_c = (((t8548_g))(t79172_ar))(t79166_ar)
    t79174_ar = PCons(t79173_c, PCons(t8567_g, NIL))
    t79175_ar = t5809_g("FINITE(b:A->bool DIFF a)")
    t79176_ar = (((t9575_g))(t79175_ar))(t8694_g)
    t79177_c = ((t17434_g))(PCons(t77452_g, NIL))
    t79178_ar = PCons(t79177_c, PCons(t8567_g, NIL))
    t79179_ar = t5809_g("FINITE(a:A->bool)")
    t79180_ar = (((t9575_g))(t79179_ar))(t8694_g)
    t79181_c = t5809_g("b DIFF (a:A->bool)")
    t79182_c = PCons(t79181_c, NIL)
    t79183_c = t5809_g("a:A->bool")
    t79184_ar = PCons(t79183_c, t79182_c)
    t79185_ar = t6823_g(t79184_ar, t78662_g)
    t79186_ar = ((t9046_g))(t79185_ar)
    t79187_ar = ((t8574_g))(t9550_g)
    t79188_ar = (((t8548_g))(t79187_ar))(t79186_ar)
    t79189_ar = (((t8548_g))(t79188_ar))(t79180_ar)
    t79190_ar = (((t8549_g))(t79189_ar))(t79178_ar)
    t79191_ar = (((t8548_g))(t79190_ar))(t79176_ar)
    t79192_ar = (((t8549_g))(t79191_ar))(t79174_ar)
    t79193_ar = (((t8548_g))(t79192_ar))(t79165_ar)
    t79194_ar = (((t8549_g))(t79193_ar))(t79163_ar)
    t79195_ar = (((t8548_g))(t79194_ar))(t79161_ar)
    t79196_ar = (((t8548_g))(t79195_ar))(t79160_ar)
    t79197_ar = (((t8549_g))(t79196_ar))(t79158_ar)
    t79198_ar = (((t8548_g))(t79197_ar))(t79153_ar)
    t79199_ar = (((t8548_g))(t79198_ar))(t79152_ar)
    t79200_ar = (((t8548_g))(t79199_ar))(t9020_g)
    t79201_ar = (((t8548_g))(t79200_ar))(t79148_ar)
    t79202_tp = (((t8549_g))(t79201_ar))(t79146_ar)
    t79203_tp = t5809_g("!(a:A->bool) b. FINITE b /\\ a SUBSET b /\\ (CARD a = CARD b) ==> (a = b)")
    t79204_ar = (t79203_tp, t79202_tp)
    t9927_g(t79204_ar)
end
# source sets.ml:2286:2038173
const t79205_g = let
    t79206_c = ((t76218_g))(NIL)
    t79207_c = PCons(t79206_c, NIL)
    t79208_ar = ((t76218_g))(NIL)
    t79209_ar = ((t11330_g))(NIL)
    t79210_ar = t5809_g("b:A->bool")
    t79211_ar = ((t9224_g))(t79210_ar)
    t79212_ar = t9360_g(t77452_g)
    t79213_ar = (((t8548_g))(t79212_ar))(t79211_ar)
    t79214_ar = (((t8548_g))(t79213_ar))(t79209_ar)
    t79215_c = (((t8548_g))(t79214_ar))(t79208_ar)
    t79216_c = PCons(t79215_c, t79207_c)
    t79217_ar = ((t11330_g))(NIL)
    t79218_ar = t5809_g("b:A->bool")
    t79219_ar = ((t9224_g))(t79218_ar)
    t79220_ar = t9360_g(t77452_g)
    t79221_ar = (((t8548_g))(t79220_ar))(t79219_ar)
    t79222_c = (((t8548_g))(t79221_ar))(t79217_ar)
    t79223_ar = PCons(t79222_c, t79216_c)
    t79224_ar = ((t8574_g))(t9267_g)
    t79225_ar = t9360_g(t78662_g)
    t79226_ar = (((t8548_g))(t79225_ar))(t79224_ar)
    t79227_c = (((t8549_g))(t79226_ar))(t79223_ar)
    t79228_ar = PCons(t79227_c, PCons(t74756_g, NIL))
    t79229_ar = t5809_g("CARD (a UNION b DIFF a) = CARD(a:A->bool) + CARD(b DIFF a)")
    t79230_ar = (((t9575_g))(t79229_ar))(t8981_g)
    t79231_ar = ((t76218_g))(NIL)
    t79232_ar = t5809_g("a:A->bool SUBSET b")
    t79233_ar = ((t9082_g))(t79232_ar)
    t79234_c = (((t8548_g))(t79233_ar))(t79231_ar)
    t79235_ar = PCons(t79234_c, PCons(t8567_g, NIL))
    t79236_ar = t5809_g("b:A->bool = a UNION (b DIFF a)")
    t79237_ar = (((t9575_g))(t79236_ar))(t8981_g)
    t79238_ar = ((t8574_g))(t9550_g)
    t79239_ar = (((t8548_g))(t79238_ar))(t79237_ar)
    t79240_ar = (((t8549_g))(t79239_ar))(t79235_ar)
    t79241_ar = (((t8548_g))(t79240_ar))(t79230_ar)
    t79242_tp = (((t8549_g))(t79241_ar))(t79228_ar)
    t79243_tp = t5809_g("!(a:A->bool) b. a SUBSET b /\\ FINITE(b) ==> CARD(a) <= CARD(b)")
    t79244_ar = (t79243_tp, t79242_tp)
    t9927_g(t79244_ar)
end
# source sets.ml:2302:2038808
const t79245_g = let
    t79246_tp = t17435_g(PCons(t79205_g, PCons(t79135_g, PCons(t44043_g, NIL))))
    t79247_tp = t5809_g("!(a:A->bool) b. FINITE b /\\ a SUBSET b /\\ CARD b <= CARD a ==> a = b")
    t79248_ar = (t79247_tp, t79246_tp)
    t9927_g(t79248_ar)
end
# source sets.ml:2306:2038966
const t79249_g = let
    t79250_tp = t17435_g(PCons(t79135_g, PCons(t44043_g, PCons(t79205_g, NIL))))
    t79251_tp = t5809_g("!s t:A->bool. FINITE t /\\ s SUBSET t ==> (CARD s = CARD t <=> s = t)")
    t79252_ar = (t79251_tp, t79250_tp)
    t9927_g(t79252_ar)
end
# source sets.ml:2310:2039124
const t79253_g = let
    t79254_tp = t17435_g(PCons(t77452_g, PCons(t79205_g, PCons(t44077_g, NIL))))
    t79255_tp = t5809_g("!s (t:A->bool) n.\n        s SUBSET t /\\ FINITE t /\\ CARD t <= n\n        ==> FINITE s /\\ CARD s <= n")
    t79256_ar = (t79255_tp, t79254_tp)
    t9927_g(t79256_ar)
end
# source sets.ml:2316:2039317
const t79257_g = let
    t79258_ar = ((t17434_g))(PCons(t78788_g, PCons(t76268_g, NIL)))
    t79259_ar = t5809_g("n - 1 < n <=> ~(n = 0)")
    t79260_c = ((t74695_g))(t79259_ar)
    t79261_c = PCons(t79260_c, NIL)
    t79262_ar = PCons(t78745_g, t79261_c)
    t79263_ar = ((t11397_g))(t79262_ar)
    t79264_ar = ((t11397_g))(PCons(t79205_g, PCons(t77597_g, NIL)))
    t79265_ar = t5809_g("CARD(b DELETE (x:A))")
    t79266_ar = ((t9224_g))(t79265_ar)
    t79267_ar = t9360_g(t44093_g)
    t79268_ar = t5809_g("x:A")
    t79269_ar = (((t9480_g))(t79268_ar))(t9517_g)
    t79270_ar = t9477_g(t79269_ar)
    t79271_ar = (((t9434_g))(t9046_g))(t8694_g)
    t79272_ar = t9477_g(t79271_ar)
    t79273_ar = t5809_g("a PSUBSET b <=> ?x. x IN b /\\ ~(x IN a) /\\ a SUBSET (b DELETE x)")
    t79274_c = t76249_g(t79273_ar)
    t79275_ar = PCons(t79274_c, NIL)
    t79276_ar = t11320_g(t79275_ar)
    t79277_ar = ((t8574_g))(t9225_g)
    t79278_ar = (((t8548_g))(t79277_ar))(t79276_ar)
    t79279_ar = (((t8548_g))(t79278_ar))(t79272_ar)
    t79280_ar = (((t8548_g))(t79279_ar))(t79270_ar)
    t79281_ar = (((t8548_g))(t79280_ar))(t79267_ar)
    t79282_ar = (((t8548_g))(t79281_ar))(t79266_ar)
    t79283_ar = (((t8548_g))(t79282_ar))(t79264_ar)
    t79284_ar = (((t8548_g))(t79283_ar))(t79263_ar)
    t79285_tp = (((t8548_g))(t79284_ar))(t79258_ar)
    t79286_tp = t5809_g("!(a:A->bool) b. a PSUBSET b /\\ FINITE(b) ==> CARD(a) < CARD(b)")
    t79287_ar = (t79286_tp, t79285_tp)
    t9927_g(t79287_ar)
end
# source sets.ml:2327:2039875
const t79288_g = let
    t79289_ar = t17435_g(NIL)
    t79290_ar = t11320_g(PCons(t76041_g, NIL))
    t79291_tp = (((t8548_g))(t79290_ar))(t79289_ar)
    t79292_tp = t5809_g("!a b:A->bool. a SUBSET b /\\ ~(CARD a = CARD b) ==> a PSUBSET b")
    t79293_ar = (t79292_tp, t79291_tp)
    t9927_g(t79293_ar)
end
# source sets.ml:2331:2040016
const t79294_g = let
    t79295_tp = t17435_g(PCons(t79288_g, PCons(t79257_g, PCons(t44032_g, NIL))))
    t79296_tp = t5809_g("!a b:A->bool. FINITE b /\\ a SUBSET b ==> (a PSUBSET b <=> CARD a < CARD b)")
    t79297_ar = (t79296_tp, t79295_tp)
    t9927_g(t79297_ar)
end
# source sets.ml:2335:2040181
const t79298_g = let
    t79299_ar = ((t76218_g))(NIL)
    t79300_ar = ((t11397_g))(PCons(t78006_g, NIL))
    t79301_ar = t9360_g(t78662_g)
    t79302_ar = t5809_g("s UNION t = s UNION (t DIFF s)")
    t79303_c = t76249_g(t79302_ar)
    t79304_ar = PCons(t79303_c, NIL)
    t79305_ar = t11326_g(t79304_ar)
    t79306_ar = t9360_g(t44233_g)
    t79307_ar = ((t11397_g))(PCons(t44374_g, PCons(t79205_g, PCons(t76558_g, PCons(t78006_g, NIL)))))
    t79308_ar = t5809_g("CARD(s:A->bool) + CARD(t DIFF s)")
    t79309_ar = ((t9224_g))(t79308_ar)
    t79310_ar = t9360_g(t44077_g)
    t79311_ar = ((t8574_g))(t9550_g)
    t79312_ar = (((t8548_g))(t79311_ar))(t79310_ar)
    t79313_ar = (((t8548_g))(t79312_ar))(t79309_ar)
    t79314_ar = (((t8548_g))(t79313_ar))(t79307_ar)
    t79315_ar = (((t8548_g))(t79314_ar))(t79306_ar)
    t79316_ar = (((t8548_g))(t79315_ar))(t79305_ar)
    t79317_ar = (((t8548_g))(t79316_ar))(t79301_ar)
    t79318_ar = (((t8548_g))(t79317_ar))(t79300_ar)
    t79319_tp = (((t8548_g))(t79318_ar))(t79299_ar)
    t79320_tp = t5809_g("!s t:A->bool.\n        FINITE s /\\ FINITE t ==> CARD(s UNION t) <= CARD(s) + CARD(t)")
    t79321_ar = (t79320_tp, t79319_tp)
    t9927_g(t79321_ar)
end
# source sets.ml:2345:2040648
const t79322_g = let
    t79323_tp = t17435_g(PCons(t77539_g, PCons(t79298_g, PCons(t44400_g, PCons(t44077_g, NIL)))))
    t79324_tp = t5809_g("!s (t:A->bool) m n.\n        (FINITE s /\\ CARD s <= m) /\\\n        (FINITE t /\\ CARD t <= n)\n        ==> FINITE(s UNION t) /\\ CARD(s UNION t) <= m + n")
    t79325_ar = (t79324_tp, t79323_tp)
    t9927_g(t79325_ar)
end
# source sets.ml:2352:2040899
const t79326_g = let
    t79327_ar = ((t11397_g))(PCons(t76098_g, NIL))
    t79328_ar = t5809_g("a <= n /\\ b <= x * n ==> a + b <= SUC x * n")
    t79329_ar = ((t74695_g))(t79328_ar)
    t79330_ar = t9360_g(t79329_ar)
    t79331_c = (((t8548_g))(t79330_ar))(t79327_ar)
    t79332_c = PCons(t79331_c, NIL)
    t79333_ar = ((t11397_g))(PCons(t77627_g, PCons(t77660_g, PCons(t76150_g, PCons(t76098_g, NIL)))))
    t79334_ar = t5809_g("{t x | x IN s} = IMAGE t s")
    t79335_c = t76249_g(t79334_ar)
    t79336_ar = PCons(t79335_c, NIL)
    t79337_ar = t11320_g(t79336_ar)
    t79338_ar = ((t11397_g))(PCons(t76098_g, NIL))
    t79339_ar = t9360_g(t79298_g)
    t79340_ar = (((t8548_g))(t79339_ar))(t79338_ar)
    t79341_ar = (((t8548_g))(t79340_ar))(t79337_ar)
    t79342_c = (((t8548_g))(t79341_ar))(t79333_ar)
    t79343_ar = PCons(t79342_c, t79332_c)
    t79344_ar = t5809_g("CARD((t:A->B->bool) x) + CARD(UNIONS {(t:A->B->bool) y | y IN s})")
    t79345_ar = ((t9224_g))(t79344_ar)
    t79346_ar = t9360_g(t44077_g)
    t79347_ar = t5809_g("UNIONS {t x | x IN a INSERT s} = t(a) UNION UNIONS {t x | x IN s}")
    t79348_c = t76249_g(t79347_ar)
    t79349_ar = PCons(t79348_c, NIL)
    t79350_ar = t11320_g(t79349_ar)
    t79351_ar = (((t301_g))(t8984_g))(t5870_g)
    t79352_ar = (((t9434_g))(t79351_ar))(t8694_g)
    t79353_ar = t9477_g(t79352_ar)
    t79354_ar = ((t11397_g))(PCons(t78651_g, PCons(t76053_g, NIL)))
    t79355_ar = ((t8574_g))(t9225_g)
    t79356_ar = ((t8574_g))(t9225_g)
    t79357_ar = t5809_g("UNIONS {t x | x IN {}} = {}")
    t79358_c = t76249_g(t79357_ar)
    t79359_ar = PCons(t79358_c, PCons(t78651_g, PCons(t44018_g, NIL)))
    t79360_ar = t11320_g(t79359_ar)
    t79361_ar = t9360_g(t77233_g)
    t79362_ar = t11320_g(PCons(t11720_g, NIL))
    t79363_ar = t11326_g(PCons(t11517_g, NIL))
    t79364_c = ((t6377_g))(t11499_g)
    t79365_ar = PCons(t79364_c, NIL)
    t79366_ar = t11320_g(t79365_ar)
    t79367_ar = (((t431_g))(2))(t5990_g)
    t79368_ar = (((t431_g))(4))(t6052_g)
    t79369_ar = (((t301_g))(t79368_ar))(t79367_ar)
    t79370_ar = t11311_g(t79369_ar, PCons(t78852_g, NIL))
    t79371_ar = (((t8548_g))(t79370_ar))(t79366_ar)
    t79372_ar = (((t8548_g))(t79371_ar))(t79363_ar)
    t79373_ar = (((t8548_g))(t79372_ar))(t79362_ar)
    t79374_ar = (((t8548_g))(t79373_ar))(t79361_ar)
    t79375_ar = (((t8548_g))(t79374_ar))(t9267_g)
    t79376_ar = (((t8548_g))(t79375_ar))(t79360_ar)
    t79377_ar = (((t8548_g))(t79376_ar))(t79356_ar)
    t79378_ar = (((t8548_g))(t79377_ar))(t9550_g)
    t79379_ar = (((t8548_g))(t79378_ar))(t79355_ar)
    t79380_ar = (((t8548_g))(t79379_ar))(t79354_ar)
    t79381_ar = (((t8548_g))(t79380_ar))(t79353_ar)
    t79382_ar = (((t8548_g))(t79381_ar))(t79350_ar)
    t79383_ar = (((t8548_g))(t79382_ar))(t79346_ar)
    t79384_ar = (((t8548_g))(t79383_ar))(t79345_ar)
    t79385_ar = (((t8548_g))(t79384_ar))(t9267_g)
    t79386_tp = (((t8549_g))(t79385_ar))(t79343_ar)
    t79387_tp = t5809_g("!s t:A->B->bool m n.\n        s HAS_SIZE m /\\ (!x. x IN s ==> FINITE(t x) /\\ CARD(t x) <= n)\n        ==> CARD(UNIONS {t(x) | x IN s}) <= m * n")
    t79388_ar = (t79387_tp, t79386_tp)
    t9927_g(t79388_ar)
end
# source sets.ml:2376:2042137
const t79389_g = let
    t79390_ar = ((t76218_g))(NIL)
    t79391_ar = ((t11397_g))(PCons(t78006_g, NIL))
    t79392_ar = t9360_g(t78662_g)
    t79393_ar = t5809_g("t DIFF (s INTER t) = t DIFF s")
    t79394_c = t76249_g(t79393_ar)
    t79395_ar = PCons(t79394_c, NIL)
    t79396_ar = t11320_g(t79395_ar)
    t79397_c = ((t6377_g))(t78774_g)
    t79398_c = PCons(t79397_c, NIL)
    t79399_c = PCons(t76482_g, t79398_c)
    t79400_c = PCons(t79205_g, t79399_c)
    t79401_ar = t5809_g("x:num <= y ==> (a + y) - x = a + (y - x)")
    t79402_c = ((t74695_g))(t79401_ar)
    t79403_ar = PCons(t79402_c, t79400_c)
    t79404_ar = ((t11397_g))(t79403_ar)
    t79405_ar = t5809_g("s UNION t = s UNION (t DIFF s)")
    t79406_c = t76249_g(t79405_ar)
    t79407_ar = PCons(t79406_c, NIL)
    t79408_ar = t11326_g(t79407_ar)
    t79409_ar = ((t8574_g))(t9550_g)
    t79410_ar = (((t8548_g))(t79409_ar))(t79408_ar)
    t79411_ar = (((t8548_g))(t79410_ar))(t79404_ar)
    t79412_ar = (((t8548_g))(t79411_ar))(t79396_ar)
    t79413_ar = (((t8548_g))(t79412_ar))(t79392_ar)
    t79414_ar = (((t8548_g))(t79413_ar))(t79391_ar)
    t79415_tp = (((t8548_g))(t79414_ar))(t79390_ar)
    t79416_tp = t5809_g("!s t:A->bool.\n        FINITE s /\\ FINITE t\n        ==> CARD(s UNION t) = (CARD(s) + CARD(t)) - CARD(s INTER t)")
    t79417_ar = (t79416_tp, t79415_tp)
    t9927_g(t79417_ar)
end
# source sets.ml:2387:2042641
const t79418_g = let
    t79419_ar = ((t76218_g))(NIL)
    t79420_ar = ((t11397_g))(PCons(t43753_g, PCons(t78788_g, PCons(t77558_g, NIL))))
    t79421_ar = t5809_g("a - b = a <=> b = 0 \\/ a = 0")
    t79422_c = ((t74695_g))(t79421_ar)
    t79423_ar = PCons(t79422_c, NIL)
    t79424_ar = t11320_g(t79423_ar)
    t79425_ar = ((t11397_g))(PCons(t79389_g, NIL))
    t79426_ar = ((t8574_g))(t9225_g)
    t79427_ar = (((t8548_g))(t79426_ar))(t9550_g)
    t79428_ar = (((t8548_g))(t79427_ar))(t79425_ar)
    t79429_ar = (((t8548_g))(t79428_ar))(t79424_ar)
    t79430_ar = (((t8548_g))(t79429_ar))(t79420_ar)
    t79431_tp = (((t8548_g))(t79430_ar))(t79419_ar)
    t79432_tp = t5809_g("!s t:A->bool.\n        FINITE s /\\ FINITE t\n        ==> (CARD(s UNION t) = CARD s + CARD t <=> s INTER t = {})")
    t79433_ar = (t79432_tp, t79431_tp)
    t9927_g(t79433_ar)
end
# source sets.ml:2396:2042994
const t79434_g = let
    t79435_c = ((t6377_g))(t79418_g)
    t79436_ar = PCons(t79435_c, NIL)
    t79437_ar = t11388_g(t79436_ar)
    t79438_tp = (((t8548_g))(t79437_ar))(t74756_g)
    t79439_tp = t5809_g("!s t:A->bool.\n        FINITE s /\\ FINITE t /\\ CARD(s UNION t) < CARD(s) + CARD(t)\n        ==> ~(s INTER t = {})")
    t79440_ar = (t79439_tp, t79438_tp)
    t9927_g(t79440_ar)
end
# source sets.ml:2406:2043441
const t79441_g = let
    t79442_ar = ((t17434_g))(PCons(t76098_g, NIL))
    t79443_ar = ((t11397_g))(PCons(t78651_g, PCons(t77660_g, PCons(t76116_g, NIL))))
    t79444_ar = ((t8574_g))(t9550_g)
    t79445_ar = t11320_g(PCons(t76070_g, PCons(t76855_g, NIL)))
    t79446_ar = t9360_g(t77233_g)
    t79447_ar = t5809_g("a /\\ b ==> c <=> b ==> a ==> c")
    t79448_c = ((t14044_g))(t79447_ar)
    t79449_ar = PCons(t79448_c, NIL)
    t79450_ar = t11320_g(t79449_ar)
    t79451_ar = (((t8548_g))(t9225_g))(t79450_ar)
    t79452_ar = (((t8548_g))(t79451_ar))(t79446_ar)
    t79453_ar = (((t8548_g))(t79452_ar))(t79445_ar)
    t79454_ar = (((t8548_g))(t79453_ar))(t79444_ar)
    t79455_ar = (((t8548_g))(t79454_ar))(t79443_ar)
    t79456_ar = (((t8548_g))(t79455_ar))(t14101_g)
    t79457_tp = (((t8548_g))(t79456_ar))(t79442_ar)
    t79458_tp = t5809_g("!(f:A->B) s. (!x y. x IN s /\\ y IN s /\\ (f(x) = f(y)) ==> (x = y)) /\\\n                FINITE s ==> (CARD (IMAGE f s) = CARD s)")
    t79459_ar = (t79458_tp, t79457_tp)
    t9927_g(t79459_ar)
end
# source sets.ml:2417:2043895
const t79460_g = let
    t79461_ar = ((t40967_g))(PCons(t79441_g, NIL))
    t79462_ar = t11388_g(PCons(t78852_g, PCons(t77660_g, NIL)))
    t79463_tp = (((t8548_g))(t79462_ar))(t79461_ar)
    t79464_tp = t5809_g("!(f:A->B) s n.\n        (!x y. x IN s /\\ y IN s /\\ (f(x) = f(y)) ==> (x = y)) /\\ s HAS_SIZE n\n        ==> (IMAGE f s) HAS_SIZE n")
    t79465_ar = (t79464_tp, t79463_tp)
    t9927_g(t79465_ar)
end
# source sets.ml:2423:2044127
const t79466_g = let
    t79467_ar = (((t301_g))(t9046_g))(t6550_g)
    t79468_ar = t9477_g(t79467_ar)
    t79469_ar = ((t8574_g))(t9225_g)
    t79470_ar = t11388_g(PCons(t76855_g, PCons(t78651_g, PCons(t77660_g, PCons(t44027_g, NIL)))))
    t79471_ar = t9360_g(t77233_g)
    t79472_ar = (((t8548_g))(t9225_g))(t79471_ar)
    t79473_ar = (((t8548_g))(t79472_ar))(t79470_ar)
    t79474_ar = (((t8548_g))(t79473_ar))(t79469_ar)
    t79475_ar = (((t8548_g))(t79474_ar))(t14101_g)
    t79476_ar = (((t8548_g))(t79475_ar))(t79468_ar)
    t79477_tp = (((t8548_g))(t79476_ar))(t74756_g)
    t79478_tp = t5809_g("!(f:A->B) s. FINITE s ==> CARD(IMAGE f s) <= CARD s")
    t79479_ar = (t79478_tp, t79477_tp)
    t9927_g(t79479_ar)
end
# source sets.ml:2430:2044426
const t79480_g = let
    t79481_tp = t17435_g(PCons(t79466_g, PCons(t44077_g, PCons(t77660_g, NIL))))
    t79482_tp = t5809_g("!(f:A->B) s n.\n        FINITE s /\\ CARD s <= n ==> FINITE(IMAGE f s) /\\ CARD(IMAGE f s) <= n")
    t79483_ar = (t79482_tp, t79481_tp)
    t9927_g(t79483_ar)
end
# source sets.ml:2435:2044612
const t79484_g = let
    t79485_ar = ((t17434_g))(NIL)
    t79486_ar = t9360_g(t79441_g)
    t79487_c = (((t8548_g))(t79486_ar))(t79485_ar)
    t79488_c = PCons(t79487_c, NIL)
    t79489_ar = ((t17434_g))(NIL)
    t79490_ar = t11320_g(PCons(t75995_g, PCons(t76116_g, NIL)))
    t79491_c = (((t8548_g))(t79490_ar))(t79489_ar)
    t79492_ar = PCons(t79491_c, t79488_c)
    t79493_ar = t5809_g("t = IMAGE (f:A->B) s")
    t79494_ar = (((t9575_g))(t79493_ar))(t8981_g)
    t79495_ar = ((t8574_g))(t9550_g)
    t79496_ar = (((t8548_g))(t79495_ar))(t79494_ar)
    t79497_tp = (((t8549_g))(t79496_ar))(t79492_ar)
    t79498_tp = t5809_g("!f:A->B s t.\n        FINITE s /\\\n        (!x. x IN s ==> f(x) IN t) /\\\n        (!y. y IN t ==> ?!x. x IN s /\\ f(x) = y)\n        ==> CARD t = CARD s")
    t79499_ar = (t79498_tp, t79497_tp)
    t9927_g(t79499_ar)
end
# source sets.ml:2446:2044991
const t79500_g = let
    t79501_tp = t17435_g(PCons(t44077_g, PCons(t77660_g, PCons(t79466_g, PCons(t79205_g, NIL)))))
    t79502_tp = t5809_g("!(f:A->B) s t. FINITE t /\\ s SUBSET IMAGE f t ==> CARD s <= CARD t")
    t79503_ar = (t79502_tp, t79501_tp)
    t9927_g(t79503_ar)
end
# source sets.ml:2450:2045161
const t79504_g = let
    t79505_tp = ((t40967_g))(PCons(t79441_g, PCons(t77718_g, PCons(t78852_g, NIL))))
    t79506_tp = t5809_g("!(f:A->B) s n.\n        (!x y. x IN s /\\ y IN s /\\ f x = f y ==> x = y)\n        ==> ((IMAGE f s) HAS_SIZE n <=> s HAS_SIZE n)")
    t79507_ar = (t79506_tp, t79505_tp)
    t9927_g(t79507_ar)
end
# source sets.ml:2456:2045386
const t79508_g = let
    t79509_ar = (((t8824_g))(t76218_g))(NIL)
    t79510_ar = t5809_g("n - 1 < n <=> ~(n = 0)")
    t79511_c = ((t74695_g))(t79510_ar)
    t79512_c = PCons(t79511_c, NIL)
    t79513_c = PCons(t78788_g, t79512_c)
    t79514_ar = PCons(t78745_g, t79513_c)
    t79515_ar = ((t11397_g))(t79514_ar)
    t79516_ar = ((t11397_g))(PCons(t79466_g, PCons(t77597_g, NIL)))
    t79517_ar = t5809_g("CARD(s DELETE (y:A))")
    t79518_ar = ((t9224_g))(t79517_ar)
    t79519_ar = t5809_g("!n. m <= n /\\ n < p ==> ~(m:num = p)")
    t79520_ar = ((t74695_g))(t79519_ar)
    t79521_ar = t9360_g(t79520_ar)
    t79522_c = t11320_g(NIL)
    t79523_c = PCons(t79522_c, NIL)
    t79524_c = (((t8824_g))(t76218_g))(NIL)
    t79525_ar = PCons(t79524_c, t79523_c)
    t79526_ar = t5809_g("IMAGE  (f:A->B) s = IMAGE f (s DELETE y)")
    t79527_ar = (((t9575_g))(t79526_ar))(t8981_g)
    t79528_ar = t5809_g("CARD(IMAGE (f:A->B) s) = CARD s")
    t79529_ar = ((t9082_g))(t79528_ar)
    t79530_ar = ((t11330_g))(NIL)
    t79531_ar = t5809_g("x:A = y")
    t79532_ar = t13728_g(t79531_ar)
    t79533_c = t5809_g("y:A")
    t79534_c = PCons(t79533_c, NIL)
    t79535_c = t5809_g("x:A")
    t79536_ar = PCons(t79535_c, t79534_c)
    t79537_ar = t8592_g(t9222_g, t79536_ar)
    t79538_c = ((t40975_g))(PCons(t79441_g, NIL))
    t79539_c = PCons(t79538_c, NIL)
    t79540_ar = PCons(t9020_g, t79539_c)
    t79541_ar = ((t8574_g))(t9550_g)
    t79542_ar = (((t8548_g))(t79541_ar))(t9062_g)
    t79543_ar = (((t8549_g))(t79542_ar))(t79540_ar)
    t79544_ar = (((t8548_g))(t79543_ar))(t79537_ar)
    t79545_ar = (((t8548_g))(t79544_ar))(t9550_g)
    t79546_ar = (((t8548_g))(t79545_ar))(t79532_ar)
    t79547_ar = (((t8548_g))(t79546_ar))(t79530_ar)
    t79548_ar = (((t8548_g))(t79547_ar))(t79529_ar)
    t79549_ar = (((t8548_g))(t79548_ar))(t79527_ar)
    t79550_ar = (((t8549_g))(t79549_ar))(t79525_ar)
    t79551_ar = (((t8548_g))(t79550_ar))(t79521_ar)
    t79552_ar = (((t8548_g))(t79551_ar))(t79518_ar)
    t79553_ar = (((t8548_g))(t79552_ar))(t79516_ar)
    t79554_ar = (((t8548_g))(t79553_ar))(t79515_ar)
    t79555_tp = (((t8548_g))(t79554_ar))(t79509_ar)
    t79556_tp = t5809_g("!f:A->B s.\n        FINITE s\n        ==> (CARD(IMAGE f s) = CARD s <=>\n             !x y. x IN s /\\ y IN s /\\ f x = f y ==> x = y)")
    t79557_ar = (t79556_tp, t79555_tp)
    t9927_g(t79557_ar)
end
# source sets.ml:2475:2046193
const t79558_g = let
    t79559_ar = ((t40967_g))(PCons(t79441_g, PCons(t77718_g, NIL)))
    t79560_ar = t5809_g("(p ==> (q <=> s)) /\\ (p /\\ s ==> (r <=> t))\n    ==> ((p /\\ q) /\\ r <=> (p /\\ s) /\\ t)")
    t79561_ar = ((t14044_g))(t79560_ar)
    t79562_ar = t9360_g(t79561_ar)
    t79563_ar = t11320_g(PCons(t11499_g, NIL))
    t79564_ar = t11320_g(PCons(t77878_g, NIL))
    t79565_ar = ((t8574_g))(t9225_g)
    t79566_ar = t5809_g("p /\\ q /\\ r /\\ s <=> r /\\ s /\\ p /\\ q")
    t79567_c = ((t14044_g))(t79566_ar)
    t79568_ar = PCons(t79567_c, NIL)
    t79569_ar = t11326_g(t79568_ar)
    t79570_ar = (((t8548_g))(t79569_ar))(t79565_ar)
    t79571_ar = (((t8548_g))(t79570_ar))(t79564_ar)
    t79572_ar = (((t8548_g))(t79571_ar))(t79563_ar)
    t79573_ar = (((t8548_g))(t79572_ar))(t8963_g)
    t79574_ar = (((t8548_g))(t79573_ar))(t8903_g)
    t79575_ar = (((t8548_g))(t79574_ar))(t79562_ar)
    t79576_tp = (((t8548_g))(t79575_ar))(t79559_ar)
    t79577_tp = t5809_g("!P (f:A->B) s n.\n    (?t. FINITE t /\\ CARD t < n /\\ t SUBSET IMAGE f s /\\ P t) <=>\n    (?t. FINITE t /\\ CARD t < n /\\ t SUBSET s /\\\n         (!x y. x IN t /\\ y IN t ==> (f x = f y <=> x = y)) /\\\n         P (IMAGE f t))")
    t79578_ar = (t79577_tp, t79576_tp)
    t9927_g(t79578_ar)
end
# source sets.ml:2489:2046822
const t79579_g = let
    t79580_c = ((t6377_g))(t11499_g)
    t79581_c = PCons(t79580_c, NIL)
    t79582_c = PCons(t79558_g, t79581_c)
    t79583_ar = PCons(t13766_g, t79582_c)
    t79584_ar = t11320_g(t79583_ar)
    t79585_ar = t5809_g("(!t. p t) <=> ~(?t. ~p t)")
    t79586_c = t17440_g(NIL, t79585_ar)
    t79587_ar = PCons(t79586_c, NIL)
    t79588_ar = t11326_g(t79587_ar)
    t79589_ar = ((t8574_g))(t9225_g)
    t79590_ar = (((t8548_g))(t79589_ar))(t79588_ar)
    t79591_tp = (((t8548_g))(t79590_ar))(t79584_ar)
    t79592_tp = t5809_g("!P (f:A->B) s n.\n    (!t. FINITE t /\\ CARD t < n /\\ t SUBSET IMAGE f s ==> P t) <=>\n    (!t. FINITE t /\\ CARD t < n /\\ t SUBSET s /\\\n         (!x y. x IN t /\\ y IN t ==> (f x = f y <=> x = y))\n         ==> P (IMAGE f t))")
    t79593_ar = (t79592_tp, t79591_tp)
    t9927_g(t79593_ar)
end
# source sets.ml:2499:2047248
const t79594_g = let
    t79595_c = t17435_g(PCons(t77660_g, PCons(t79466_g, PCons(t44093_g, PCons(t76881_g, NIL)))))
    t79596_c = PCons(t79595_c, NIL)
    t79597_ar = t17435_g(NIL)
    t79598_ar = t11320_g(PCons(t79558_g, NIL))
    t79599_c = (((t8548_g))(t79598_ar))(t79597_ar)
    t79600_ar = PCons(t79599_c, t79596_c)
    t79601_ar = ((t8574_g))(t9225_g)
    t79602_ar = (((t8548_g))(t79601_ar))(t9062_g)
    t79603_tp = (((t8549_g))(t79602_ar))(t79600_ar)
    t79604_tp = t5809_g("!P (f:A->B) s n.\n    (?t. FINITE t /\\ CARD t < n /\\ t SUBSET IMAGE f s /\\ P t) <=>\n    (?t. FINITE t /\\ CARD t < n /\\ t SUBSET s /\\\n         P (IMAGE f t))")
    t79605_ar = (t79604_tp, t79603_tp)
    t9927_g(t79605_ar)
end
# source sets.ml:2508:2047620
const t79606_g = let
    t79607_c = ((t6377_g))(t11499_g)
    t79608_c = PCons(t79607_c, NIL)
    t79609_c = PCons(t79594_g, t79608_c)
    t79610_ar = PCons(t13766_g, t79609_c)
    t79611_ar = t11320_g(t79610_ar)
    t79612_ar = t5809_g("(!t. p t) <=> ~(?t. ~p t)")
    t79613_c = t17440_g(NIL, t79612_ar)
    t79614_ar = PCons(t79613_c, NIL)
    t79615_ar = t11326_g(t79614_ar)
    t79616_ar = ((t8574_g))(t9225_g)
    t79617_ar = (((t8548_g))(t79616_ar))(t79615_ar)
    t79618_tp = (((t8548_g))(t79617_ar))(t79611_ar)
    t79619_tp = t5809_g("!P (f:A->B) s n.\n    (!t. FINITE t /\\ CARD t < n /\\ t SUBSET IMAGE f s ==> P t) <=>\n    (!t. FINITE t /\\ CARD t < n /\\ t SUBSET s ==> P (IMAGE f t))")
    t79620_ar = (t79619_tp, t79618_tp)
    t9927_g(t79620_ar)
end
# source sets.ml:2516:2047966
const t79621_g = let
    t79622_ar = (((t8824_g))(t76218_g))(NIL)
    t79623_ar = t9360_g(t44233_g)
    t79624_ar = ((t11397_g))(PCons(t76875_g, PCons(t79466_g, PCons(t77660_g, NIL))))
    t79625_ar = t5809_g("CARD(IMAGE ((h:C->B) o (g:A->C)) s)")
    t79626_ar = (((t9405_g))(t44077_g))(t79625_ar)
    t79627_ar = t11261_g(t282_g, PCons(t77344_g, NIL))
    t79628_ar = t5809_g("h:C->B")
    t79629_ar = ((t9223_g))(t79628_ar)
    t79630_ar = (((t301_g))(t79629_ar))(t79627_ar)
    t79631_ar = t9571_g(t79630_ar)
    t79632_ar = ((t8574_g))(t9550_g)
    t79633_ar = (((t8548_g))(t79632_ar))(t79631_ar)
    t79634_ar = (((t8548_g))(t79633_ar))(t79626_ar)
    t79635_ar = (((t8548_g))(t79634_ar))(t79624_ar)
    t79636_ar = (((t8548_g))(t79635_ar))(t79623_ar)
    t79637_ar = (((t8548_g))(t79636_ar))(t8963_g)
    t79638_tp = (((t8548_g))(t79637_ar))(t79622_ar)
    t79639_tp = t5809_g("!(f:A->B) (g:A->C) s.\n        FINITE s /\\\n        (!x y. x IN s /\\ y IN s /\\ g x = g y ==> f x = f y)\n        ==> CARD(IMAGE f s) <= CARD(IMAGE g s)")
    t79640_ar = (t79639_tp, t79638_tp)
    t9927_g(t79640_ar)
end
# source sets.ml:2527:2048453
const t79641_g = let
    t79642_ar = (((t8824_g))(t76218_g))(NIL)
    t79643_ar = ((t11397_g))(PCons(t44157_g, PCons(t79466_g, PCons(t77660_g, PCons(t79508_g, NIL)))))
    t79644_c = (((t8824_g))(t76218_g))(NIL)
    t79645_ar = PCons(t79644_c, PCons(t8567_g, NIL))
    t79646_ar = t5809_g("IMAGE f s = IMAGE (h:C->B) (IMAGE (g:A->C) s)")
    t79647_ar = (((t9575_g))(t79646_ar))(t8981_g)
    t79648_ar = t11261_g(t282_g, PCons(t77344_g, NIL))
    t79649_ar = t5809_g("h:C->B")
    t79650_ar = ((t9223_g))(t79649_ar)
    t79651_ar = (((t301_g))(t79650_ar))(t79648_ar)
    t79652_ar = t9571_g(t79651_ar)
    t79653_ar = ((t8574_g))(t9550_g)
    t79654_ar = (((t8548_g))(t79653_ar))(t79652_ar)
    t79655_ar = (((t8548_g))(t79654_ar))(t79647_ar)
    t79656_ar = (((t8549_g))(t79655_ar))(t79645_ar)
    t79657_ar = (((t8548_g))(t79656_ar))(t79643_ar)
    t79658_tp = (((t8548_g))(t79657_ar))(t79642_ar)
    t79659_tp = t5809_g("!(f:A->B) (g:A->C) s.\n        FINITE s /\\\n        (!x y. x IN s /\\ y IN s /\\ g x = g y ==> f x = f y) /\\\n        ~(!x y. x IN s /\\ y IN s /\\ f x = f y ==> g x = g y)\n        ==> CARD(IMAGE f s) < CARD(IMAGE g s)")
    t79660_ar = (t79659_tp, t79658_tp)
    t9927_g(t79660_ar)
end
# source sets.ml:2544:2049265
const t79661_g = let
    t79662_ar = (((t8824_g))(t76218_g))(NIL)
    t79663_ar = t11320_g(PCons(t45139_g, NIL))
    t79664_ar = ((t11397_g))(PCons(t78852_g, PCons(t78745_g, PCons(t77562_g, PCons(t77597_g, PCons(t78651_g, NIL))))))
    t79665_ar = t11270_g(PCons(t78852_g, NIL))
    t79666_ar = ((t8749_g))(t79665_ar)
    t79667_c = (((t8824_g))(t76218_g))(NIL)
    t79668_ar = PCons(t79667_c, PCons(t8567_g, NIL))
    t79669_ar = (((t8549_g))(t9267_g))(t79668_ar)
    t79670_ar = ((t8574_g))(t79669_ar)
    t79671_ar = t5809_g("(a:A) INSERT t")
    t79672_ar = ((t9224_g))(t79671_ar)
    t79673_ar = t5809_g("t:A->bool")
    t79674_ar = (((t9480_g))(t79673_ar))(t9517_g)
    t79675_ar = t9477_g(t79674_ar)
    t79676_ar = ((t11330_g))(NIL)
    t79677_ar = t5809_g("s:A->bool")
    t79678_ar = ((t6794_g))(t79677_ar)
    t79679_ar = (((t301_g))(t9046_g))(t79678_ar)
    t79680_ar = t9571_g(t79679_ar)
    t79681_ar = ((t11397_g))(PCons(t78651_g, PCons(t77562_g, PCons(t44010_g, NIL))))
    t79682_c = t5809_g("s:A->bool")
    t79683_c = PCons(t79682_c, NIL)
    t79684_c = t5809_g("a:A")
    t79685_ar = PCons(t79684_c, t79683_c)
    t79686_ar = t8592_g(t9222_g, t79685_ar)
    t79687_ar = t5809_g("~(SUC n <= 0)")
    t79688_c = ((t74695_g))(t79687_ar)
    t79689_c = PCons(t79688_c, NIL)
    t79690_c = PCons(t78651_g, t79689_c)
    t79691_ar = PCons(t77448_g, t79690_c)
    t79692_ar = t11320_g(t79691_ar)
    t79693_ar = t9360_g(t77004_g)
    t79694_c = t17435_g(PCons(t76300_g, NIL))
    t79695_ar = PCons(t79694_c, PCons(t8567_g, NIL))
    t79696_ar = t11320_g(PCons(t78858_g, PCons(t78894_g, NIL)))
    t79697_ar = (((t8548_g))(t43188_g))(t79696_ar)
    t79698_ar = (((t8549_g))(t79697_ar))(t79695_ar)
    t79699_ar = (((t8548_g))(t79698_ar))(t79693_ar)
    t79700_ar = (((t8548_g))(t79699_ar))(t79692_ar)
    t79701_ar = (((t8548_g))(t79700_ar))(t79686_ar)
    t79702_ar = (((t8548_g))(t79701_ar))(t9020_g)
    t79703_ar = (((t8548_g))(t79702_ar))(t79681_ar)
    t79704_ar = (((t8548_g))(t79703_ar))(t9020_g)
    t79705_ar = (((t8548_g))(t79704_ar))(t79680_ar)
    t79706_ar = (((t8548_g))(t79705_ar))(t79676_ar)
    t79707_ar = (((t8548_g))(t79706_ar))(t79675_ar)
    t79708_ar = (((t8548_g))(t79707_ar))(t79672_ar)
    t79709_ar = (((t8548_g))(t79708_ar))(t79670_ar)
    t79710_ar = (((t8548_g))(t79709_ar))(t79666_ar)
    t79711_ar = (((t8548_g))(t79710_ar))(t79664_ar)
    t79712_ar = (((t8548_g))(t79711_ar))(t9225_g)
    t79713_ar = (((t8548_g))(t79712_ar))(t14101_g)
    t79714_ar = (((t8548_g))(t79713_ar))(t79663_ar)
    t79715_tp = (((t8548_g))(t79714_ar))(t79662_ar)
    t79716_tp = t5809_g("!n s:A->bool.\n        (FINITE s ==> n <= CARD s) ==> ?t. t SUBSET s /\\ t HAS_SIZE n")
    t79717_ar = (t79716_tp, t79715_tp)
    t9927_g(t79717_ar)
end
# source sets.ml:2563:2050191
const t79718_g = let
    t79719_tp = ((t40967_g))(PCons(t79205_g, PCons(t79661_g, PCons(t78852_g, NIL))))
    t79720_tp = t5809_g("!n s:A->bool.\n     (FINITE s ==> n <= CARD s) <=> (?t. t SUBSET s /\\ t HAS_SIZE n)")
    t79721_ar = (t79720_tp, t79719_tp)
    t9927_g(t79721_ar)
end
# source sets.ml:2568:2050367
const t79722_g = let
    t79723_tp = t17435_g(PCons(t79661_g, NIL))
    t79724_tp = t5809_g("!s:A->bool. FINITE s ==> !n. n <= CARD s ==> ?t. t SUBSET s /\\ t HAS_SIZE n")
    t79725_ar = (t79724_tp, t79723_tp)
    t9927_g(t79725_ar)
end
# source sets.ml:2572:2050512
const t79726_g = let
    t79727_ar = (((t8824_g))(t76218_g))(NIL)
    t79728_ar = ((t11330_g))(PCons(t78852_g, NIL))
    t79729_ar = ((t11330_g))(NIL)
    t79730_c = t9360_g(t78970_g)
    t79731_c = PCons(t79730_c, NIL)
    t79732_ar = PCons(t74758_g, t79731_c)
    t79733_ar = t5809_g("n:num = CARD(s) + (n - CARD(s:A->bool))")
    t79734_ar = (((t9575_g))(t79733_ar))(t8981_g)
    t79735_c = (((t8824_g))(t76218_g))(NIL)
    t79736_ar = PCons(t79735_c, PCons(t8567_g, NIL))
    t79737_ar = (((t8549_g))(t9267_g))(t79736_ar)
    t79738_ar = ((t8574_g))(t79737_ar)
    t79739_ar = t5809_g("s UNION t:A->bool")
    t79740_ar = ((t9224_g))(t79739_ar)
    t79741_ar = t5809_g("t:A->bool")
    t79742_ar = (((t9480_g))(t79741_ar))(t9517_g)
    t79743_ar = t9477_g(t79742_ar)
    t79744_ar = (((t8548_g))(t79743_ar))(t79740_ar)
    t79745_ar = (((t8548_g))(t79744_ar))(t79738_ar)
    t79746_ar = (((t8548_g))(t79745_ar))(t79734_ar)
    t79747_ar = (((t8549_g))(t79746_ar))(t79732_ar)
    t79748_ar = (((t8548_g))(t79747_ar))(t79729_ar)
    t79749_ar = (((t8548_g))(t79748_ar))(t79728_ar)
    t79750_c = (((t8548_g))(t79749_ar))(t79727_ar)
    t79751_c = PCons(t79750_c, NIL)
    t79752_ar = t5809_g("u SUBSET (u DIFF s) UNION s")
    t79753_c = t76249_g(t79752_ar)
    t79754_c = PCons(t79753_c, NIL)
    t79755_c = PCons(t77452_g, t79754_c)
    t79756_ar = PCons(t77539_g, t79755_c)
    t79757_ar = ((t17434_g))(t79756_ar)
    t79758_ar = t5809_g("~p ==> p ==> q")
    t79759_ar = ((t14044_g))(t79758_ar)
    t79760_ar = t9360_g(t79759_ar)
    t79761_ar = t5809_g("n:num <= m ==> n - x <= m - x")
    t79762_c = ((t74695_g))(t79761_ar)
    t79763_c = PCons(t79762_c, NIL)
    t79764_ar = PCons(t78774_g, t79763_c)
    t79765_ar = ((t11397_g))(t79764_ar)
    t79766_ar = t5809_g("FINITE(u:A->bool)")
    t79767_ar = t13728_g(t79766_ar)
    t79768_ar = (((t8548_g))(t79767_ar))(t79765_ar)
    t79769_ar = (((t8548_g))(t79768_ar))(t79760_ar)
    t79770_c = (((t8548_g))(t79769_ar))(t79757_ar)
    t79771_ar = PCons(t79770_c, t79751_c)
    t79772_c = t5809_g("u DIFF s:A->bool")
    t79773_c = PCons(t79772_c, NIL)
    t79774_c = t5809_g("n - CARD(s:A->bool)")
    t79775_ar = PCons(t79774_c, t79773_c)
    t79776_ar = t6879_g(t79775_ar, t79661_g)
    t79777_ar = ((t9046_g))(t79776_ar)
    t79778_ar = ((t8574_g))(t9550_g)
    t79779_ar = (((t8548_g))(t79778_ar))(t79777_ar)
    t79780_ar = (((t8548_g))(t79779_ar))(t9693_g)
    t79781_tp = (((t8549_g))(t79780_ar))(t79771_ar)
    t79782_tp = t5809_g("!n s u:A->bool.\n        s SUBSET u /\\ FINITE s /\\ CARD s <= n /\\ (FINITE u ==> n <= CARD u)\n        ==> ?t. s SUBSET t /\\ t SUBSET u /\\ t HAS_SIZE n")
    t79783_ar = (t79782_tp, t79781_tp)
    t9927_g(t79783_ar)
end
# source sets.ml:2593:2051471
const t79784_g = let
    t79785_ar = ((t11330_g))(NIL)
    t79786_ar = t9360_g(t78189_g)
    t79787_ar = ((t11330_g))(NIL)
    t79788_ar = t11320_g(PCons(t78852_g, NIL))
    t79789_ar = t5809_g("s:A->bool")
    t79790_ar = ((t9222_g))(t79789_ar)
    t79791_ar = t9360_g(t11751_g)
    t79792_ar = t11326_g(PCons(t11666_g, NIL))
    t79793_ar = t11320_g(PCons(t11705_g, NIL))
    t79794_ar = t11320_g(PCons(t79718_g, NIL))
    t79795_ar = t5809_g("~(x <= n) <=> SUC n <= x")
    t79796_c = ((t74695_g))(t79795_ar)
    t79797_ar = PCons(t79796_c, NIL)
    t79798_ar = t11320_g(t79797_ar)
    t79799_ar = t5809_g("~(p /\\ q) <=> p ==> ~q")
    t79800_c = ((t14044_g))(t79799_ar)
    t79801_c = PCons(t79800_c, NIL)
    t79802_c = PCons(t13766_g, t79801_c)
    t79803_ar = PCons(t13844_g, t79802_c)
    t79804_ar = t11320_g(t79803_ar)
    t79805_c = ((t6377_g))(t13768_g)
    t79806_ar = PCons(t79805_c, NIL)
    t79807_ar = t11311_g(t282_g, t79806_ar)
    t79808_ar = (((t9434_g))(t8694_g))(t9046_g)
    t79809_ar = t9477_g(t79808_ar)
    t79810_ar = ((t11330_g))(PCons(t76733_g, PCons(t77448_g, PCons(t78651_g, PCons(t44018_g, NIL)))))
    t79811_ar = t5809_g("f:(A->bool)->bool = {}")
    t79812_ar = t13728_g(t79811_ar)
    t79813_ar = ((t8574_g))(t9225_g)
    t79814_ar = (((t8548_g))(t79813_ar))(t79812_ar)
    t79815_ar = (((t8548_g))(t79814_ar))(t79810_ar)
    t79816_ar = (((t8548_g))(t79815_ar))(t79809_ar)
    t79817_ar = (((t8548_g))(t79816_ar))(t79807_ar)
    t79818_ar = (((t8548_g))(t79817_ar))(t79804_ar)
    t79819_ar = (((t8548_g))(t79818_ar))(t79798_ar)
    t79820_ar = (((t8548_g))(t79819_ar))(t79794_ar)
    t79821_ar = (((t8548_g))(t79820_ar))(t79793_ar)
    t79822_ar = (((t8548_g))(t79821_ar))(t79792_ar)
    t79823_ar = (((t8548_g))(t79822_ar))(t79791_ar)
    t79824_ar = (((t8548_g))(t79823_ar))(t79790_ar)
    t79825_ar = (((t8548_g))(t79824_ar))(t79788_ar)
    t79826_ar = (((t8548_g))(t79825_ar))(t9550_g)
    t79827_ar = (((t8548_g))(t79826_ar))(t79787_ar)
    t79828_ar = (((t8548_g))(t79827_ar))(t79786_ar)
    t79829_tp = (((t8548_g))(t79828_ar))(t79785_ar)
    t79830_tp = t5809_g("!(f:(A->bool)->bool) n.\n        (!t u. t IN f /\\ u IN f ==> t SUBSET u \\/ u SUBSET t) /\\\n        (!t. t IN f ==> FINITE t /\\ CARD t <= n)\n        ==> FINITE(UNIONS f) /\\ CARD(UNIONS f) <= n")
    t79831_ar = (t79830_tp, t79829_tp)
    t9927_g(t79831_ar)
end
# source sets.ml:2611:2052378
const t79832_g = let
    t79833_ar = ((t76218_g))(NIL)
    t79834_ar = ((t6261_g))(t79077_g)
    t79835_ar = ((t8871_g))(t79834_ar)
    t79836_c = ((t6377_g))(t78852_g)
    t79837_c = PCons(t79836_c, NIL)
    t79838_ar = PCons(t11524_g, t79837_c)
    t79839_ar = t11320_g(t79838_ar)
    t79840_ar = t5809_g("c <= 1 <=> c = 0 \\/ c = 1")
    t79841_c = ((t74695_g))(t79840_ar)
    t79842_ar = PCons(t79841_c, NIL)
    t79843_ar = t11320_g(t79842_ar)
    t79844_ar = (((t8548_g))(t9225_g))(t79843_ar)
    t79845_ar = (((t8548_g))(t79844_ar))(t79839_ar)
    t79846_ar = (((t8548_g))(t79845_ar))(t79835_ar)
    t79847_tp = (((t8548_g))(t79846_ar))(t79833_ar)
    t79848_tp = t5809_g("!s:A->bool. FINITE s /\\ CARD s <= 1 <=> ?a. s SUBSET {a}")
    t79849_ar = (t79848_tp, t79847_tp)
    t9927_g(t79849_ar)
end
# source sets.ml:2621:2052887
const t79850_g = let
    t79851_c = ((t40975_g))(NIL)
    t79852_c = PCons(t79851_c, NIL)
    t79853_ar = PCons(t74758_g, t79852_c)
    t79854_ar = t9477_g(t9360_g)
    t79855_ar = ((t11330_g))(PCons(t48349_g, NIL))
    t79856_ar = t5809_g("n = 2")
    t79857_ar = t13728_g(t79856_ar)
    t79858_ar = t5809_g("n <= 2 <=> n = 0 \\/ n = 1 \\/ n = 2")
    t79859_c = ((t74695_g))(t79858_ar)
    t79860_ar = PCons(t79859_c, NIL)
    t79861_ar = ((t11330_g))(t79860_ar)
    t79862_ar = ((t11397_g))(PCons(t77597_g, PCons(t78745_g, PCons(t45143_g, PCons(t48349_g, NIL)))))
    t79863_ar = t5809_g("s DELETE (f:A->A) a")
    t79864_ar = ((t6794_g))(t79863_ar)
    t79865_ar = (((t301_g))(t9046_g))(t79864_ar)
    t79866_ar = t9477_g(t79865_ar)
    t79867_ar = t5809_g("n - 2")
    t79868_ar = ((t6794_g))(t79867_ar)
    t79869_ar = (((t301_g))(t9046_g))(t79868_ar)
    t79870_ar = t9571_g(t79869_ar)
    t79871_ar = ((t8574_g))(t9550_g)
    t79872_ar = t5809_g("SUC n = 1 <=> n = 0")
    t79873_c = ((t74695_g))(t79872_ar)
    t79874_ar = PCons(t79873_c, PCons(t78788_g, PCons(t76070_g, NIL)))
    t79875_ar = ((t11397_g))(t79874_ar)
    t79876_ar = t5809_g("n = 1")
    t79877_ar = t13728_g(t79876_ar)
    t79878_ar = ((t11330_g))(NIL)
    t79879_ar = t5809_g("f(a:A) = a")
    t79880_ar = t13728_g(t79879_ar)
    t79881_ar = t11320_g(PCons(t76098_g, NIL))
    t79882_ar = t11388_g(PCons(t77562_g, PCons(t11517_g, PCons(t78651_g, PCons(t76126_g, NIL)))))
    t79883_c = t5809_g("s:A->bool")
    t79884_c = PCons(t79883_c, NIL)
    t79885_c = t5809_g("a:A")
    t79886_ar = PCons(t79885_c, t79884_c)
    t79887_ar = t8592_g(t9222_g, t79886_ar)
    t79888_ar = ((t11330_g))(PCons(t78651_g, NIL))
    t79889_ar = t9360_g(t77004_g)
    t79890_ar = ((t11330_g))(PCons(t48349_g, NIL))
    t79891_ar = t5809_g("n = 0")
    t79892_ar = t13728_g(t79891_ar)
    t79893_ar = t5809_g("n:num")
    t79894_ar = ((t9222_g))(t79893_ar)
    t79895_ar = t9360_g(t44597_g)
    t79896_c = t5809_g("n:num")
    t79897_c = PCons(t79896_c, NIL)
    t79898_c = t5809_g("s:A->bool")
    t79899_ar = PCons(t79898_c, t79897_c)
    t79901_ar = t8592_g((t79900_a) -> begin
    @nospecialize t79900_a
    return ((t9106_g))((t79900_a, t79900_a))
end, t79899_ar)
    t79902_ar = t5809_g("p ==> q /\\ r ==> s <=> (q /\\ p) /\\ r ==> s")
    t79903_c = ((t14044_g))(t79902_ar)
    t79904_ar = PCons(t79903_c, NIL)
    t79905_ar = t11320_g(t79904_ar)
    t79906_ar = ((t8710_g))(t9046_g)
    t79907_ar = t5809_g("n = CARD(s:A->bool)")
    t79908_ar = t11400_g(t79907_ar)
    t79909_ar = ((t8574_g))(t9225_g)
    t79910_ar = (((t8548_g))(t79909_ar))(t79908_ar)
    t79911_ar = (((t8548_g))(t79910_ar))(t79906_ar)
    t79912_ar = (((t8548_g))(t79911_ar))(t79905_ar)
    t79913_ar = (((t8548_g))(t79912_ar))(t79901_ar)
    t79914_ar = (((t8548_g))(t79913_ar))(t79895_ar)
    t79915_ar = (((t8548_g))(t79914_ar))(t79894_ar)
    t79916_ar = (((t8548_g))(t79915_ar))(t9020_g)
    t79917_ar = (((t8548_g))(t79916_ar))(t79892_ar)
    t79918_ar = (((t8548_g))(t79917_ar))(t79890_ar)
    t79919_ar = (((t8548_g))(t79918_ar))(t79889_ar)
    t79920_ar = (((t8548_g))(t79919_ar))(t79888_ar)
    t79921_ar = (((t8548_g))(t79920_ar))(t79887_ar)
    t79922_ar = (((t8548_g))(t79921_ar))(t79882_ar)
    t79923_ar = (((t8548_g))(t79922_ar))(t79881_ar)
    t79924_ar = (((t8548_g))(t79923_ar))(t79880_ar)
    t79925_ar = (((t8548_g))(t79924_ar))(t79878_ar)
    t79926_ar = (((t8548_g))(t79925_ar))(t79877_ar)
    t79927_ar = (((t8548_g))(t79926_ar))(t79875_ar)
    t79928_ar = (((t8548_g))(t79927_ar))(t79871_ar)
    t79929_ar = (((t8548_g))(t79928_ar))(t79870_ar)
    t79930_ar = (((t8548_g))(t79929_ar))(t9693_g)
    t79931_ar = (((t8549_g))(t79930_ar))(PCons(t74758_g, PCons(t8567_g, NIL)))
    t79932_ar = (((t8548_g))(t79931_ar))(t79866_ar)
    t79933_ar = (((t8548_g))(t79932_ar))(t79862_ar)
    t79934_ar = (((t8548_g))(t79933_ar))(t79861_ar)
    t79935_ar = (((t8548_g))(t79934_ar))(t79857_ar)
    t79936_ar = (((t8548_g))(t79935_ar))(t79855_ar)
    t79937_ar = (((t8548_g))(t79936_ar))(t79854_ar)
    t79938_ar = (((t8548_g))(t79937_ar))(t9267_g)
    t79939_tp = (((t8549_g))(t79938_ar))(t79853_ar)
    t79940_tp = t5809_g("!f (s:A->bool).\n        FINITE s /\\ (!x. x IN s ==> f x IN s /\\ ~(f x = x) /\\ f(f x) = x)\n        ==> EVEN(CARD s)")
    t79941_ar = (t79940_tp, t79939_tp)
    t9927_g(t79941_ar)
end
# source sets.ml:2646:2054219
const t79942_g = let
    t79943_ar = (((t8824_g))(t76218_g))(NIL)
    t79944_ar = ((t11397_g))(PCons(t77516_g, NIL))
    t79945_ar = t5809_g("f:A->A")
    t79946_ar = ((t9224_g))(t79945_ar)
    t79947_ar = t9360_g(t79850_g)
    t79948_ar = t5809_g("(p <=> (p <=> q)) <=> q")
    t79949_c = ((t14044_g))(t79948_ar)
    t79950_ar = PCons(t79949_c, NIL)
    t79951_ar = t11320_g(t79950_ar)
    t79952_ar = t5809_g("{x | x IN s /\\ P x} INTER {x | x IN s /\\ ~P x} = {}")
    t79953_c = t76249_g(t79952_ar)
    t79954_c = PCons(t79953_c, NIL)
    t79955_c = PCons(t77516_g, t79954_c)
    t79956_c = PCons(t78662_g, t79955_c)
    t79957_ar = PCons(t44786_g, t79956_c)
    t79958_ar = ((t11397_g))(t79957_ar)
    t79959_ar = ((t76218_g))(NIL)
    t79960_ar = (((t8548_g))(t8963_g))(t8963_g)
    t79961_c = (((t8548_g))(t79960_ar))(t79959_ar)
    t79962_c = PCons(t79961_c, NIL)
    t79963_ar = PCons(t8567_g, t79962_c)
    t79964_ar = t5809_g("EVEN(CARD({x:A | x IN s /\\ f x = x} UNION {x | x IN s /\\ ~(f x = x)}))")
    t79965_ar = (((t9405_g))(t11477_g))(t79964_ar)
    t79966_ar = ((t8574_g))(t9550_g)
    t79967_ar = (((t8548_g))(t79966_ar))(t79965_ar)
    t79968_ar = (((t8548_g))(t79967_ar))(t9267_g)
    t79969_ar = (((t8549_g))(t79968_ar))(t79963_ar)
    t79970_ar = (((t8548_g))(t79969_ar))(t79958_ar)
    t79971_ar = (((t8548_g))(t79970_ar))(t79951_ar)
    t79972_ar = (((t8548_g))(t79971_ar))(t79947_ar)
    t79973_ar = (((t8548_g))(t79972_ar))(t79946_ar)
    t79974_ar = (((t8548_g))(t79973_ar))(t79944_ar)
    t79975_tp = (((t8548_g))(t79974_ar))(t79943_ar)
    t79976_tp = t5809_g("!f (s:A->bool).\n        FINITE s /\\ (!x. x IN s ==> f x IN s /\\ f(f x) = x)\n        ==> (EVEN(CARD {x | x IN s /\\ f x = x}) <=> EVEN(CARD s))")
    t79977_ar = (t79976_tp, t79975_tp)
    t9927_g(t79977_ar)
end
# source sets.ml:2664:2055152
const t79978_g = let
    t79979_ar = ((t40975_g))(PCons(t41022_g, NIL))
    t79980_ar = ((t8574_g))(t9550_g)
    t79981_ar = t11320_g(PCons(t76043_g, PCons(t76116_g, PCons(t76003_g, PCons(t76086_g, PCons(t75995_g, PCons(t76070_g, PCons(t41533_g, PCons(t41022_g, NIL)))))))))
    t79982_ar = ((t11397_g))(PCons(t79460_g, PCons(t41022_g, NIL)))
    t79983_ar = t9360_g(t78970_g)
    t79984_ar = t5809_g("{(x,y) | (x = a \\/ x IN s) /\\ y IN t(x)} =\n     {(x,y) | x IN s /\\ y IN t(x)} UNION\n     IMAGE (\\y. (a,y)) (t a)")
    t79985_c = t76249_g(t79984_ar)
    t79986_ar = PCons(t79985_c, NIL)
    t79987_ar = t11320_g(t79986_ar)
    t79988_ar = ((t11330_g))(PCons(t43829_g, NIL))
    t79989_ar = t5809_g("CARD(s:A->bool)")
    t79990_ar = ((t6794_g))(t79989_ar)
    t79991_ar = (((t301_g))(t9046_g))(t79990_ar)
    t79992_ar = t9571_g(t79991_ar)
    t79993_ar = t11388_g(PCons(t11669_g, PCons(t11726_g, PCons(t11583_g, NIL))))
    t79994_ar = t5809_g("a \\/ b ==> c <=> (a ==> c) /\\ (b ==> c)")
    t79995_c = ((t14044_g))(t79994_ar)
    t79996_ar = PCons(t79995_c, NIL)
    t79997_ar = t11320_g(t79996_ar)
    t79998_c = t5809_g("n:num")
    t79999_c = PCons(t79998_c, NIL)
    t80000_c = t5809_g("t:A->B->bool")
    t80001_ar = PCons(t80000_c, t79999_c)
    t80002_ar = t8592_g(t9222_g, t80001_ar)
    t80003_ar = (((t301_g))(t8694_g))(t5870_g)
    t80004_ar = t9477_g(t80003_ar)
    t80005_ar = t5809_g("m:num")
    t80006_ar = ((t9222_g))(t80005_ar)
    t80007_c = t5809_g("s:A->bool")
    t80008_c = PCons(t80007_c, NIL)
    t80009_c = t5809_g("x:A")
    t80010_ar = PCons(t80009_c, t80008_c)
    t80011_ar = t8592_g(t9222_g, t80010_ar)
    t80012_ar = ((t76218_g))(NIL)
    t80013_ar = t11320_g(PCons(t43829_g, PCons(t78858_g, NIL)))
    t80014_ar = (((t301_g))(t8981_g))(t5870_g)
    t80015_ar = t9477_g(t80014_ar)
    t80016_ar = (((t8548_g))(t9225_g))(t80015_ar)
    t80017_ar = (((t8548_g))(t80016_ar))(t80013_ar)
    t80018_c = (((t8548_g))(t80017_ar))(t80012_ar)
    t80019_ar = PCons(t80018_c, PCons(t8567_g, NIL))
    t80020_ar = t11388_g(PCons(t78651_g, PCons(t76070_g, PCons(t76098_g, NIL))))
    t80021_ar = t9360_g(t77233_g)
    t80022_ar = t11320_g(PCons(t11517_g, PCons(t11720_g, NIL)))
    t80023_ar = (((t431_g))(2))(t5990_g)
    t80024_ar = (((t431_g))(4))(t6052_g)
    t80025_ar = (((t301_g))(t80024_ar))(t80023_ar)
    t80026_ar = t11311_g(t80025_ar, PCons(t78852_g, NIL))
    t80027_ar = (((t8548_g))(t80026_ar))(t80022_ar)
    t80028_ar = (((t8548_g))(t80027_ar))(t80021_ar)
    t80029_ar = (((t8548_g))(t80028_ar))(t80020_ar)
    t80030_ar = (((t8548_g))(t80029_ar))(t9267_g)
    t80031_ar = (((t8549_g))(t80030_ar))(t80019_ar)
    t80032_ar = (((t8548_g))(t80031_ar))(t80011_ar)
    t80033_ar = (((t8548_g))(t80032_ar))(t9550_g)
    t80034_ar = (((t8548_g))(t80033_ar))(t80006_ar)
    t80035_ar = (((t8548_g))(t80034_ar))(t80004_ar)
    t80036_ar = (((t8548_g))(t80035_ar))(t80002_ar)
    t80037_ar = (((t8548_g))(t80036_ar))(t79997_ar)
    t80038_ar = (((t8548_g))(t80037_ar))(t79993_ar)
    t80039_ar = (((t8548_g))(t80038_ar))(t9550_g)
    t80040_ar = (((t8548_g))(t80039_ar))(t79992_ar)
    t80041_ar = (((t8548_g))(t80040_ar))(t79988_ar)
    t80042_ar = (((t8548_g))(t80041_ar))(t9020_g)
    t80043_ar = (((t8548_g))(t80042_ar))(t79987_ar)
    t80044_ar = (((t8548_g))(t80043_ar))(t79983_ar)
    t80045_ar = (((t8548_g))(t80044_ar))(t79982_ar)
    t80046_ar = (((t8548_g))(t80045_ar))(t79981_ar)
    t80047_ar = (((t8548_g))(t80046_ar))(t79980_ar)
    t80048_tp = (((t8548_g))(t80047_ar))(t79979_ar)
    t80049_tp = t5809_g("!s m t n.\n         s HAS_SIZE m /\\ (!x. x IN s ==> t(x) HAS_SIZE n)\n         ==> {(x:A,y:B) | x IN s /\\ y IN t(x)} HAS_SIZE (m * n)")
    t80050_ar = (t80049_tp, t80048_tp)
    t9927_g(t80050_ar)
end
# source sets.ml:2692:2056532
const t80051_g = let
    t80052_ar = t17435_g(NIL)
    t80053_ar = t11320_g(PCons(t75995_g, PCons(t76116_g, PCons(t76003_g, PCons(t76098_g, PCons(t76078_g, NIL))))))
    t80055_ar = t5809_g("{(x:A,y:B) | x IN (a INSERT s) /\\ y IN (t x)} =\n    IMAGE (\\y. a,y) (t a) UNION {(x,y) | x IN s /\\ y IN (t x)}")
    t80056_ar = (((t9575_g))(t80055_ar))((t80054_a) -> begin
    @nospecialize t80054_a
    return ((t11397_g))(PCons(t76098_g, PCons(t77660_g, PCons(t77539_g, PCons(t80054_a, NIL)))))
end)
    t80057_ar = t5809_g("t:A->B->bool")
    t80058_ar = ((t9222_g))(t80057_ar)
    t80059_c = t5809_g("s:A->bool")
    t80060_c = PCons(t80059_c, NIL)
    t80061_c = t5809_g("a:A")
    t80062_ar = PCons(t80061_c, t80060_c)
    t80063_ar = t8592_g(t9222_g, t80062_ar)
    t80064_ar = t11320_g(PCons(t75995_g, PCons(t76003_g, PCons(t76070_g, NIL))))
    t80066_ar = t5809_g("{(x:A,y:B) | x IN {} /\\ y IN (t x)} = {}")
    t80067_ar = (((t9575_g))(t80066_ar))((t80065_a) -> begin
    @nospecialize t80065_a
    return t11320_g(PCons(t80065_a, PCons(t76053_g, NIL)))
end)
    t80068_ar = (((t8548_g))(t9225_g))(t80067_ar)
    t80069_c = (((t8548_g))(t80068_ar))(t80064_ar)
    t80070_ar = PCons(t80069_c, PCons(t8567_g, NIL))
    t80071_ar = t9360_g(t77233_g)
    t80072_ar = t11320_g(PCons(t11720_g, NIL))
    t80073_c = t5809_g("s:A->bool")
    t80074_c = PCons(t80073_c, NIL)
    t80075_c = t5809_g("t:A->B->bool")
    t80076_ar = PCons(t80075_c, t80074_c)
    t80078_ar = t8592_g((t80077_a) -> begin
    @nospecialize t80077_a
    return ((t9106_g))((t80077_a, t80077_a))
end, t80076_ar)
    t80079_c = t5809_g("FINITE(s:A->bool)")
    t80080_c = PCons(t80079_c, NIL)
    t80081_c = t5809_g("!x:A. x IN s ==> FINITE(t x :B->bool)")
    t80082_ar = PCons(t80081_c, t80080_c)
    t80083_ar = t8592_g(t9082_g, t80082_ar)
    t80084_c = t17435_g(NIL)
    t80085_c = PCons(t80084_c, NIL)
    t80086_c = t9360_g(t77660_g)
    t80087_ar = PCons(t80086_c, t80085_c)
    t80088_ar = t11320_g(PCons(t76162_g, NIL))
    t80089_ar = t11320_g(PCons(t76039_g, PCons(t76116_g, PCons(t41533_g, PCons(t76988_g, NIL)))))
    t80090_ar = t5809_g("IMAGE (\\(x,y). (f:A->B->C) x y) {x,y | x IN s /\\ y IN t x}")
    t80091_ar = ((t9224_g))(t80090_ar)
    t80092_ar = t9360_g(t77452_g)
    t80093_ar = ((t8574_g))(t9550_g)
    t80094_ar = (((t8548_g))(t80093_ar))(t80092_ar)
    t80095_ar = (((t8548_g))(t80094_ar))(t80091_ar)
    t80096_ar = (((t8548_g))(t80095_ar))(t80089_ar)
    t80097_ar = (((t8548_g))(t80096_ar))(t80088_ar)
    t80098_ar = (((t8548_g))(t80097_ar))(t9267_g)
    t80099_ar = (((t8549_g))(t80098_ar))(t80087_ar)
    t80100_ar = (((t8548_g))(t80099_ar))(t80083_ar)
    t80101_ar = (((t8548_g))(t80100_ar))(t80078_ar)
    t80102_ar = (((t8548_g))(t80101_ar))(t80072_ar)
    t80103_ar = (((t8548_g))(t80102_ar))(t80071_ar)
    t80104_ar = (((t8548_g))(t80103_ar))(t9267_g)
    t80105_ar = (((t8549_g))(t80104_ar))(t80070_ar)
    t80106_ar = (((t8548_g))(t80105_ar))(t80063_ar)
    t80107_ar = (((t8548_g))(t80106_ar))(t9550_g)
    t80108_ar = (((t8548_g))(t80107_ar))(t80058_ar)
    t80109_ar = (((t8548_g))(t80108_ar))(t80056_ar)
    t80110_ar = (((t8548_g))(t80109_ar))(t80053_ar)
    t80111_tp = (((t8548_g))(t80110_ar))(t80052_ar)
    t80112_tp = t5809_g("!f:A->B->C s t.\n        FINITE s /\\ (!x. x IN s ==> FINITE(t x))\n        ==> FINITE {f x y | x IN s /\\ y IN (t x)}")
    t80113_ar = (t80112_tp, t80111_tp)
    t9927_g(t80113_ar)
end
# source sets.ml:2719:2057851
const t80114_g = let
    t80115_tp = t11388_g(PCons(t80051_g, NIL))
    t80116_tp = t5809_g("!s t. FINITE s /\\ FINITE t ==> FINITE {(x:A,y:B) | x IN s /\\ y IN t}")
    t80117_ar = (t80116_tp, t80115_tp)
    t9927_g(t80117_ar)
end
# source sets.ml:2723:2057993
const t80118_g = let
    t80119_ar = ((t11397_g))(PCons(t78852_g, NIL))
    t80120_c = t5809_g("CARD(t:B->bool)")
    t80121_c = PCons(t80120_c, NIL)
    t80122_c = t5809_g("\\x:A. t:B->bool")
    t80123_c = PCons(t80122_c, t80121_c)
    t80124_c = t5809_g("CARD(s:A->bool)")
    t80125_c = PCons(t80124_c, t80123_c)
    t80126_c = t5809_g("s:A->bool")
    t80127_ar = PCons(t80126_c, t80125_c)
    t80128_ar = t6823_g(t80127_ar, t79978_g)
    t80129_ar = ((t9046_g))(t80128_ar)
    t80130_ar = ((t8574_g))(t9550_g)
    t80131_ar = (((t8548_g))(t80130_ar))(t80129_ar)
    t80132_tp = (((t8548_g))(t80131_ar))(t80119_ar)
    t80133_tp = t5809_g("!s t. FINITE s /\\ FINITE t\n         ==> (CARD {(x:A,y:B) | x IN s /\\ y IN t} = CARD s * CARD t)")
    t80134_ar = (t80133_tp, t80132_tp)
    t9927_g(t80134_ar)
end
# source sets.ml:2731:2058309
const t80135_g = let
    t80136_tp = t11388_g(PCons(t78852_g, PCons(t80118_g, PCons(t80114_g, NIL))))
    t80137_tp = t5809_g("!s m t n. s HAS_SIZE m /\\ t HAS_SIZE n\n             ==> {(x:A,y:B) | x IN s /\\ y IN t} HAS_SIZE (m * n)")
    t80138_ar = (t80137_tp, t80136_tp)
    t9927_g(t80138_ar)
end
# source sets.ml:2740:2058743
const t80139_evalres = let
    t80140_d = ((t2905_g))(("CROSS", (22, "right")))
    nothing
end
# source sets.ml:2742:2058783
const t80141_g = let
    t80142_ar = t5809_g("(s:A->bool) CROSS (t:B->bool) = {x,y | x IN s /\\ y IN t}")
    ((t41122_g))(t80142_ar)
end
# source sets.ml:2745:2058873
const t80143_g = let
    t80144_tp = t11320_g(PCons(t80141_g, PCons(t76988_g, NIL)))
    t80145_tp = t5809_g("!(x:A) (y:B) s t. (x,y) IN (s CROSS t) <=> x IN s /\\ y IN t")
    t80146_ar = (t80145_tp, t80144_tp)
    t9927_g(t80146_ar)
end
# source sets.ml:2749:2059002
const t80147_g = let
    t80148_tp = t11320_g(PCons(t41529_g, PCons(t80143_g, PCons(t41064_g, PCons(t41068_g, NIL)))))
    t80149_tp = t5809_g("!(p:X#Y) s t. p IN s CROSS t <=> FST p IN s /\\ SND p IN t")
    t80150_ar = (t80149_tp, t80148_tp)
    t9927_g(t80150_ar)
end
# source sets.ml:2753:2059149
const t80151_g = let
    t80152_tp = t11320_g(PCons(t80141_g, PCons(t80135_g, NIL)))
    t80153_tp = t5809_g("!(s:A->bool) (t:B->bool) m n.\n        s HAS_SIZE m /\\ t HAS_SIZE n ==> (s CROSS t) HAS_SIZE (m * n)")
    t80154_ar = (t80153_tp, t80152_tp)
    t9927_g(t80154_ar)
end
# source sets.ml:2758:2059324
const t80155_g = let
    t80156_tp = t11388_g(PCons(t80141_g, PCons(t80114_g, NIL)))
    t80157_tp = t5809_g("!(s:A->bool) (t:B->bool). FINITE s /\\ FINITE t ==> FINITE(s CROSS t)")
    t80158_ar = (t80157_tp, t80156_tp)
    t9927_g(t80158_ar)
end
# source sets.ml:2762:2059461
const t80159_g = let
    t80160_tp = t11388_g(PCons(t80141_g, PCons(t80118_g, NIL)))
    t80161_tp = t5809_g("!(s:A->bool) (t:B->bool). FINITE s /\\ FINITE t ==> CARD(s CROSS t) = CARD s * CARD t")
    t80162_ar = (t80161_tp, t80160_tp)
    t9927_g(t80162_ar)
end
# source sets.ml:2766:2059610
const t80163_g = let
    t80164_ar = t17435_g(NIL)
    t80165_ar = t11320_g(PCons(t75995_g, PCons(t41529_g, PCons(t80143_g, PCons(t76070_g, NIL)))))
    t80166_tp = (((t8548_g))(t80165_ar))(t80164_ar)
    t80167_tp = t5809_g("!(s:A->bool) (t:B->bool). s CROSS t = {} <=> s = {} \\/ t = {}")
    t80168_ar = (t80167_tp, t80166_tp)
    t9927_g(t80168_ar)
end
# source sets.ml:2771:2059793
const t80169_g = let
    t80170_tp = t11320_g(PCons(t80163_g, NIL))
    t80171_tp = t5809_g("(!s:A->bool. s CROSS {} = {}) /\\ (!t:B->bool. {} CROSS t = {})")
    t80172_ar = (t80171_tp, t80170_tp)
    t9927_g(t80172_ar)
end
# source sets.ml:2775:2059919
const t80173_g = let
    t80174_tp = t11320_g(PCons(t75995_g, PCons(t41529_g, PCons(t76112_g, PCons(t80143_g, PCons(t41022_g, NIL))))))
    t80175_tp = t5809_g("!x:A y:B. {x} CROSS {y} = {(x,y)}")
    t80176_ar = (t80175_tp, t80174_tp)
    t9927_g(t80176_ar)
end
# source sets.ml:2779:2060055
const t80177_g = let
    t80178_tp = t11320_g(PCons(t80141_g, PCons(t75995_g, PCons(t76988_g, PCons(t41529_g, PCons(t76074_g, NIL))))))
    t80179_tp = t5809_g("(:A) CROSS (:B) = (:A#B)")
    t80180_ar = (t80179_tp, t80178_tp)
    t9927_g(t80180_ar)
end
# source sets.ml:2783:2060188
const t80181_g = let
    t80182_ar = (((t8824_g))(t76218_g))(NIL)
    t80183_ar = t11320_g(PCons(t76039_g, PCons(t76116_g, PCons(t41533_g, PCons(t80143_g, NIL)))))
    t80184_ar = (((t11270_g))(PCons(t11521_g, NIL)))(t77452_g)
    t80185_ar = t9360_g(t80184_ar)
    t80186_ar = t5809_g("SND:A#B->B")
    t80187_ar = t6857_g(t80186_ar, t77660_g)
    t80188_ar = t8160_g(t80187_ar)
    t80189_ar = (((t301_g))(t9046_g))(t80188_ar)
    t80190_c = ((t8739_g))(t80189_ar)
    t80191_c = PCons(t80190_c, NIL)
    t80192_ar = t5809_g("FST:A#B->A")
    t80193_ar = t6857_g(t80192_ar, t77660_g)
    t80194_ar = t8160_g(t80193_ar)
    t80195_ar = (((t301_g))(t9046_g))(t80194_ar)
    t80196_c = ((t8739_g))(t80195_ar)
    t80197_ar = PCons(t80196_c, t80191_c)
    t80198_ar = ((t8574_g))(t9550_g)
    t80199_ar = t11320_g(PCons(t80155_g, NIL))
    t80200_ar = ((t11330_g))(PCons(t80169_g, PCons(t77448_g, NIL)))
    t80201_ar = t5809_g("t:B->bool = {}")
    t80202_ar = t13728_g(t80201_ar)
    t80203_ar = ((t11330_g))(PCons(t80169_g, PCons(t77448_g, NIL)))
    t80204_ar = t5809_g("s:A->bool = {}")
    t80205_ar = t13728_g(t80204_ar)
    t80206_ar = ((t8574_g))(t9225_g)
    t80207_ar = (((t8548_g))(t80206_ar))(t80205_ar)
    t80208_ar = (((t8548_g))(t80207_ar))(t80203_ar)
    t80209_ar = (((t8548_g))(t80208_ar))(t80202_ar)
    t80210_ar = (((t8548_g))(t80209_ar))(t80200_ar)
    t80211_ar = (((t8548_g))(t80210_ar))(t9062_g)
    t80212_ar = (((t8548_g))(t80211_ar))(t80199_ar)
    t80213_ar = (((t8548_g))(t80212_ar))(t80198_ar)
    t80214_ar = (((t8549_g))(t80213_ar))(t80197_ar)
    t80215_ar = (((t8548_g))(t80214_ar))(t80185_ar)
    t80216_ar = (((t8548_g))(t80215_ar))(t80183_ar)
    t80217_tp = (((t8548_g))(t80216_ar))(t80182_ar)
    t80218_tp = t5809_g("!s:A->bool t:B->bool.\n        FINITE(s CROSS t) <=> s = {} \\/ t = {} \\/ FINITE s /\\ FINITE t")
    t80219_ar = (t80218_tp, t80217_tp)
    t9927_g(t80219_ar)
end
# source sets.ml:2798:2060869
const t80220_g = let
    t80221_ar = t17435_g(PCons(t77448_g, NIL))
    t80222_ar = t11320_g(PCons(t76056_g, PCons(t80181_g, NIL)))
    t80223_tp = (((t8548_g))(t80222_ar))(t80221_ar)
    t80224_tp = t5809_g("!(s:A->bool) (t:B->bool).\n        INFINITE(s CROSS t) <=>\n        ~(s = {}) /\\ INFINITE t \\/ INFINITE s /\\ ~(t = {})")
    t80225_ar = (t80224_tp, t80223_tp)
    t9927_g(t80225_ar)
end
# source sets.ml:2804:2061095
const t80226_g = let
    t80227_c = ((t6377_g))(t80177_g)
    t80228_ar = PCons(t80227_c, PCons(t80181_g, PCons(t76272_g, NIL)))
    t80229_tp = t11320_g(t80228_ar)
    t80230_tp = t5809_g("FINITE(:A#B) <=> FINITE(:A) /\\ FINITE(:B)")
    t80231_ar = (t80230_tp, t80229_tp)
    t9927_g(t80231_ar)
end
# source sets.ml:2808:2061240
const t80232_g = let
    t80233_ar = t17435_g(NIL)
    t80234_c = ((t6377_g))(t80177_g)
    t80235_ar = PCons(t80234_c, PCons(t80220_g, PCons(t76272_g, NIL)))
    t80236_ar = t11320_g(t80235_ar)
    t80237_tp = (((t8548_g))(t80236_ar))(t80233_ar)
    t80238_tp = t5809_g("INFINITE(:A#B) <=> INFINITE(:A) \\/ INFINITE(:B)")
    t80239_ar = (t80238_tp, t80237_tp)
    t9927_g(t80239_ar)
end
# source sets.ml:2813:2061414
const t80240_g = let
    t80241_tp = t11320_g(PCons(t80226_g, NIL))
    t80242_tp = t5809_g("FINITE(:A#A) <=> FINITE(:A)")
    t80243_ar = (t80242_tp, t80241_tp)
    t9927_g(t80243_ar)
end
# source sets.ml:2817:2061513
const t80244_g = let
    t80245_tp = t11320_g(PCons(t80232_g, NIL))
    t80246_tp = t5809_g("INFINITE(:A#A) <=> INFINITE(:A)")
    t80247_ar = (t80246_tp, t80245_tp)
    t9927_g(t80247_ar)
end
# source sets.ml:2821:2061620
const t80248_g = let
    t80249_tp = t11320_g(PCons(t41529_g, PCons(t80143_g, NIL)))
    t80250_tp = t5809_g("!P s t. (!z:A#B. z IN s CROSS t ==> P z) <=>\n           (!x y. x IN s /\\ y IN t ==> P(x,y))")
    t80251_ar = (t80250_tp, t80249_tp)
    t9927_g(t80251_ar)
end
# source sets.ml:2826:2061790
const t80252_g = let
    t80253_c = ((t6377_g))(t11499_g)
    t80254_c = PCons(t80253_c, PCons(t80143_g, NIL))
    t80255_ar = PCons(t41533_g, t80254_c)
    t80256_tp = t11320_g(t80255_ar)
    t80257_tp = t5809_g("!P s t. (?z:A#B. z IN s CROSS t /\\ P z) <=>\n           (?x y. x IN s /\\ y IN t /\\ P(x,y))")
    t80258_ar = (t80257_tp, t80256_tp)
    t9927_g(t80258_ar)
end
# source sets.ml:2831:2061975
const t80259_g = let
    t80260_ar = t17435_g(NIL)
    t80261_ar = t11388_g(PCons(t80141_g, PCons(t75995_g, PCons(t76988_g, PCons(t76039_g, PCons(t41529_g, PCons(t80143_g, PCons(t76070_g, NIL))))))))
    t80262_tp = (((t8548_g))(t80261_ar))(t80260_ar)
    t80263_tp = t5809_g("!(s:A->bool) (t:B->bool) s' t'.\n        s CROSS t SUBSET s' CROSS t' <=>\n        s = {} \\/ t = {} \\/ s SUBSET s' /\\ t SUBSET t'")
    t80264_ar = (t80263_tp, t80262_tp)
    t9927_g(t80264_ar)
end
# source sets.ml:2838:2062253
const t80265_g = let
    t80266_tp = t11388_g(PCons(t80259_g, NIL))
    t80267_tp = t5809_g("!(s:A->bool) (t:B->bool) s' t'. s SUBSET s' /\\ t SUBSET t' ==> s CROSS t SUBSET s' CROSS t'")
    t80268_ar = (t80267_tp, t80266_tp)
    t9927_g(t80268_ar)
end
# source sets.ml:2842:2062402
const t80269_g = let
    t80270_ar = ((t40967_g))(NIL)
    t80271_c = ((t6377_g))(t76296_g)
    t80272_ar = PCons(t80271_c, PCons(t80259_g, NIL))
    t80273_ar = t11320_g(t80272_ar)
    t80274_tp = (((t8548_g))(t80273_ar))(t80270_ar)
    t80275_tp = t5809_g("!s s':A->bool t t':B->bool.\n        s CROSS t = s' CROSS t' <=>\n        (s = {} \\/ t = {}) /\\ (s' = {} \\/ t' = {}) \\/ s = s' /\\ t = t'")
    t80276_ar = (t80275_tp, t80274_tp)
    t9927_g(t80276_ar)
end
# source sets.ml:2848:2062634
const t80277_g = let
    t80278_ar = (((t8824_g))(t76218_g))(NIL)
    t80279_ar = t11320_g(PCons(t80252_g, PCons(t41064_g, NIL)))
    t80280_ar = t11326_g(PCons(t11502_g, NIL))
    t80281_ar = t11320_g(PCons(t75995_g, PCons(t76116_g, NIL)))
    t80282_ar = ((t11330_g))(PCons(t80169_g, PCons(t76855_g, NIL)))
    t80283_ar = ((t8574_g))(t9225_g)
    t80284_ar = (((t8548_g))(t80283_ar))(t14101_g)
    t80285_ar = (((t8548_g))(t80284_ar))(t80282_ar)
    t80286_ar = (((t8548_g))(t80285_ar))(t80281_ar)
    t80287_ar = (((t8548_g))(t80286_ar))(t80280_ar)
    t80288_ar = (((t8548_g))(t80287_ar))(t80279_ar)
    t80289_tp = (((t8548_g))(t80288_ar))(t80278_ar)
    t80290_tp = t5809_g("!s:A->bool t:B->bool.\n        IMAGE FST (s CROSS t) = if t = {} then {} else s")
    t80291_ar = (t80290_tp, t80289_tp)
    t9927_g(t80291_ar)
end
# source sets.ml:2856:2062970
const t80292_g = let
    t80293_ar = (((t8824_g))(t76218_g))(NIL)
    t80294_ar = t11320_g(PCons(t80252_g, PCons(t41068_g, NIL)))
    t80295_ar = t11326_g(PCons(t11502_g, NIL))
    t80296_ar = t11320_g(PCons(t75995_g, PCons(t76116_g, NIL)))
    t80297_ar = ((t11330_g))(PCons(t80169_g, PCons(t76855_g, NIL)))
    t80298_ar = ((t8574_g))(t9225_g)
    t80299_ar = (((t8548_g))(t80298_ar))(t14101_g)
    t80300_ar = (((t8548_g))(t80299_ar))(t80297_ar)
    t80301_ar = (((t8548_g))(t80300_ar))(t80296_ar)
    t80302_ar = (((t8548_g))(t80301_ar))(t80295_ar)
    t80303_ar = (((t8548_g))(t80302_ar))(t80294_ar)
    t80304_tp = (((t8548_g))(t80303_ar))(t80293_ar)
    t80305_tp = t5809_g("!s:A->bool t:B->bool.\n        IMAGE SND (s CROSS t) = if s = {} then {} else t")
    t80306_ar = (t80305_tp, t80304_tp)
    t9927_g(t80306_ar)
end
# source sets.ml:2864:2063306
const t80307_g = let
    t80308_ar = t17435_g(NIL)
    t80309_ar = t11320_g(PCons(t75995_g, PCons(t76116_g, PCons(t41533_g, PCons(t80143_g, PCons(t41529_g, PCons(t41022_g, NIL)))))))
    t80310_tp = (((t8548_g))(t80309_ar))(t80308_ar)
    t80311_tp = t5809_g("!(f:A->B) (g:C->D) s t.\n         IMAGE (\\(x,y). f x,g y) (s CROSS t) = (IMAGE f s) CROSS (IMAGE g t)")
    t80312_ar = (t80311_tp, t80310_tp)
    t9927_g(t80312_ar)
end
# source sets.ml:2871:2063568
const t80313_g = let
    t80314_ar = ((t8871_g))(t14044_g)
    t80315_ar = ((t8574_g))(t9550_g)
    t80316_ar = t11320_g(PCons(t75995_g, PCons(t41529_g, PCons(t76086_g, PCons(t80143_g, NIL)))))
    t80317_ar = (((t8548_g))(t80316_ar))(t80315_ar)
    t80318_tp = (((t8548_g))(t80317_ar))(t80314_ar)
    t80319_tp = t5809_g("(!(s:A->bool) (t:B->bool) u.\n        s CROSS (t INTER u) = (s CROSS t) INTER (s CROSS u)) /\\\n   (!(s:A->bool) t (u:B->bool).\n        (s INTER t) CROSS u = (s CROSS u) INTER (t CROSS u))")
    t80320_ar = (t80319_tp, t80318_tp)
    t9927_g(t80320_ar)
end
# source sets.ml:2879:2063892
const t80321_g = let
    t80322_ar = ((t8871_g))(t14044_g)
    t80323_ar = ((t8574_g))(t9550_g)
    t80324_ar = t11320_g(PCons(t75995_g, PCons(t41529_g, PCons(t76078_g, PCons(t80143_g, NIL)))))
    t80325_ar = (((t8548_g))(t80324_ar))(t80323_ar)
    t80326_tp = (((t8548_g))(t80325_ar))(t80322_ar)
    t80327_tp = t5809_g("(!(s:A->bool) (t:B->bool) u.\n        s CROSS (t UNION u) = (s CROSS t) UNION (s CROSS u)) /\\\n   (!(s:A->bool) t (u:B->bool).\n        (s UNION t) CROSS u = (s CROSS u) UNION (t CROSS u))")
    t80328_ar = (t80327_tp, t80326_tp)
    t9927_g(t80328_ar)
end
# source sets.ml:2887:2064216
const t80329_g = let
    t80330_ar = ((t8871_g))(t14044_g)
    t80331_ar = ((t8574_g))(t9550_g)
    t80332_ar = t11320_g(PCons(t75995_g, PCons(t41529_g, PCons(t76094_g, PCons(t80143_g, NIL)))))
    t80333_ar = (((t8548_g))(t80332_ar))(t80331_ar)
    t80334_tp = (((t8548_g))(t80333_ar))(t80330_ar)
    t80335_tp = t5809_g("(!(s:A->bool) (t:B->bool) u.\n        s CROSS (t DIFF u) = (s CROSS t) DIFF (s CROSS u)) /\\\n   (!(s:A->bool) t (u:B->bool).\n        (s DIFF t) CROSS u = (s CROSS u) DIFF (t CROSS u))")
    t80336_ar = (t80335_tp, t80334_tp)
    t9927_g(t80336_ar)
end
# source sets.ml:2895:2064534
const t80337_g = let
    t80338_ar = ((t8871_g))(t14044_g)
    t80339_ar = t11320_g(PCons(t75995_g, PCons(t76086_g, PCons(t41529_g, PCons(t80143_g, NIL)))))
    t80340_tp = (((t8548_g))(t80339_ar))(t80338_ar)
    t80341_tp = t5809_g("!(s:A->bool) s' (t:B->bool) t'.\n      (s CROSS t) INTER (s' CROSS t') = (s INTER s') CROSS (t INTER t')")
    t80342_ar = (t80341_tp, t80340_tp)
    t9927_g(t80342_ar)
end
# source sets.ml:2901:2064754
const t80343_initres = let
    t80344_ar = ((t76218_g))(NIL)
    t80345_ar = t11320_g(PCons(t76194_g, PCons(t75995_g, PCons(t41529_g, PCons(t76003_g, PCons(t80143_g, NIL))))))
    t80346_tp = (((t8548_g))(t80345_ar))(t80344_ar)
    t80347_tp = t5809_g("(!(f:(A->bool)->bool) (g:(B->bool)->bool).\n        (UNIONS f) CROSS (UNIONS g) =\n        UNIONS {s CROSS t | s IN f /\\ t IN g}) /\\\n   (!(s:A->bool) (f:(A->bool)->bool).\n        s CROSS (UNIONS f) = UNIONS {s CROSS t | t IN f}) /\\\n   (!(f:(A->bool)->bool) (t:B->bool).\n        (UNIONS f) CROSS t = UNIONS {s CROSS t | s IN f})")
    t80348_ar = (t80347_tp, t80346_tp)
    t80349_lv = t301_g(t6602_g, t9927_g, t80348_ar)
    l80350_CROSS_UNIONS_UNIONS = getfield((t80349_lv), 1)
    l80351_CROSS_UNIONS = getfield((t80349_lv), 2)
    (l80350_CROSS_UNIONS_UNIONS, l80351_CROSS_UNIONS)
end
const t80352_g = getfield(t80343_initres, 1)
const t80353_g = getfield(t80343_initres, 2)
# source sets.ml:2913:2065258
const t80354_initres = let
    t80355_ar = (((t8824_g))(t76218_g))(NIL)
    t80356_ar = ((t11330_g))(PCons(t76204_g, PCons(t75995_g, PCons(t41529_g, PCons(t76003_g, PCons(t80143_g, PCons(t76070_g, NIL)))))))
    t80357_ar = t11320_g(NIL)
    t80358_ar = (((t8548_g))(t14101_g))(t80357_ar)
    t80359_ar = ((t8574_g))(t80358_ar)
    t80360_ar = ((t8574_g))(t9550_g)
    t80361_ar = (((t8548_g))(t80360_ar))(t80359_ar)
    t80362_ar = (((t8548_g))(t80361_ar))(t80356_ar)
    t80363_tp = (((t8548_g))(t80362_ar))(t80355_ar)
    t80364_tp = t5809_g("(!(f:(A->bool)->bool) (g:(B->bool)->bool).\n        (INTERS f) CROSS (INTERS g) =\n        if f = {} then INTERS {UNIV CROSS t | t IN g}\n        else if g = {} then INTERS {s CROSS UNIV | s IN f}\n        else INTERS {s CROSS t | s IN f /\\ t IN g}) /\\\n   (!(s:A->bool) (f:(A->bool)->bool).\n        s CROSS (INTERS f) =\n        if f = {} then s CROSS UNIV else INTERS {s CROSS t | t IN f}) /\\\n   (!(f:(A->bool)->bool) (t:B->bool).\n        (INTERS f) CROSS t =\n        if f = {} then UNIV CROSS t else INTERS {s CROSS t | s IN f})")
    t80365_ar = (t80364_tp, t80363_tp)
    t80366_lv = t301_g(t6602_g, t9927_g, t80365_ar)
    l80367_CROSS_INTERS_INTERS = getfield((t80366_lv), 1)
    l80368_CROSS_INTERS = getfield((t80366_lv), 2)
    (l80367_CROSS_INTERS_INTERS, l80368_CROSS_INTERS)
end
const t80369_g = getfield(t80354_initres, 1)
const t80370_g = getfield(t80354_initres, 2)
# source sets.ml:2930:2066060
const t80371_g = let
    t80372_tp = t11320_g(PCons(t76043_g, PCons(t80337_g, PCons(t80163_g, NIL))))
    t80373_tp = t5809_g("!s:A->bool t:B->bool s' t'.\n        DISJOINT (s CROSS t) (s' CROSS t') <=>\n        DISJOINT s s' \\/ DISJOINT t t'")
    t80374_ar = (t80373_tp, t80372_tp)
    t9927_g(t80374_ar)
end
# source sets.ml:2942:2066664
const t80375_g = let
    t80376_ar = t5809_g("ARB = (@x:A. F)")
    ((t41122_g))(t80376_ar)
end
# source sets.ml:2945:2066712
const t80377_g = let
    t80378_ar = t5809_g("EXTENSIONAL s = {f:A->B | !x. ~(x IN s) ==> f x = ARB}")
    ((t41122_g))(t80378_ar)
end
# source sets.ml:2948:2066807
const t80379_g = let
    t80380_tp = t11320_g(PCons(t80377_g, PCons(t76003_g, NIL)))
    t80381_tp = t5809_g("!s f:A->B. f IN EXTENSIONAL s <=> (!x. ~(x IN s) ==> f x = ARB)")
    t80382_ar = (t80381_tp, t80380_tp)
    t9927_g(t80382_ar)
end
# source sets.ml:2952:2066947
const t80383_g = let
    t80384_tp = t11388_g(PCons(t80379_g, NIL))
    t80385_tp = t5809_g("!s f:A->B x. f IN EXTENSIONAL s /\\ ~(x IN s) ==> f x = ARB")
    t80386_ar = (t80385_tp, t80384_tp)
    t9927_g(t80386_ar)
end
# source sets.ml:2956:2067079
const t80387_g = let
    t80388_ar = t11320_g(PCons(t13527_g, NIL))
    t80389_ar = t11320_g(PCons(t75995_g, PCons(t80379_g, PCons(t76112_g, PCons(t76070_g, NIL)))))
    t80390_tp = (((t8548_g))(t80389_ar))(t80388_ar)
    t80391_tp = t5809_g("EXTENSIONAL {} = {\\x:A. ARB:B}")
    t80392_ar = (t80391_tp, t80390_tp)
    t9927_g(t80392_ar)
end
# source sets.ml:2961:2067244
const t80393_g = let
    t80394_tp = t11320_g(PCons(t80377_g, PCons(t76074_g, PCons(t76003_g, NIL))))
    t80395_tp = t5809_g("!f:A->B. EXTENSIONAL (:A) f")
    t80396_ar = (t80395_tp, t80394_tp)
    t9927_g(t80396_ar)
end
# source sets.ml:2965:2067359
const t80397_g = let
    t80398_tp = ((t40967_g))(PCons(t13527_g, PCons(t80383_g, NIL)))
    t80399_tp = t5809_g("!s f g:A->B.\n     f IN EXTENSIONAL s /\\ g IN EXTENSIONAL s /\\ (!x. x IN s ==> f x = g x)\n     ==> f = g")
    t80400_ar = (t80399_tp, t80398_tp)
    t9927_g(t80400_ar)
end
# source sets.ml:2975:2067788
const t80401_g = let
    t80402_ar = t5809_g("RESTRICTION s (f:A->B) x = if x IN s then f x else ARB")
    ((t41122_g))(t80402_ar)
end
# source sets.ml:2978:2067883
const t80403_g = let
    t80404_tp = t11320_g(PCons(t13527_g, PCons(t80401_g, NIL)))
    t80405_tp = t5809_g("!s (f:A->B). RESTRICTION s f = \\x. if x IN s then f x else ARB")
    t80406_ar = (t80405_tp, t80404_tp)
    t9927_g(t80406_ar)
end
# source sets.ml:2982:2068022
const t80407_g = let
    t80408_tp = t11388_g(PCons(t80401_g, NIL))
    t80409_tp = t5809_g("!s f:A->B x. x IN s ==> RESTRICTION s f x = f x")
    t80410_ar = (t80409_tp, t80408_tp)
    t9927_g(t80410_ar)
end
# source sets.ml:2986:2068135
const t80411_g = let
    t80412_tp = t11388_g(PCons(t80401_g, NIL))
    t80413_tp = t5809_g("!s f:A->B x. ~(x IN s) ==> RESTRICTION s f x = ARB")
    t80414_ar = (t80413_tp, t80412_tp)
    t9927_g(t80414_ar)
end
# source sets.ml:2990:2068253
const t80415_g = let
    t80416_tp = t11388_g(PCons(t80407_g, NIL))
    t80417_tp = t5809_g("!s f:A->B x y. x IN s /\\ f x = y ==> RESTRICTION s f x = y")
    t80418_ar = (t80417_tp, t80416_tp)
    t9927_g(t80418_ar)
end
# source sets.ml:2994:2068380
const t80419_g = let
    t80420_tp = t11388_g(PCons(t80379_g, PCons(t80401_g, NIL)))
    t80421_tp = t5809_g("!s f:A->B. RESTRICTION s f IN EXTENSIONAL s")
    t80422_ar = (t80421_tp, t80420_tp)
    t9927_g(t80422_ar)
end
# source sets.ml:2998:2068512
const t80423_g = let
    t80424_ar = t17435_g(NIL)
    t80425_ar = t11320_g(PCons(t80401_g, PCons(t13527_g, NIL)))
    t80426_ar = ((t8574_g))(t9225_g)
    t80427_ar = (((t8548_g))(t80426_ar))(t80425_ar)
    t80428_tp = (((t8548_g))(t80427_ar))(t80424_ar)
    t80429_tp = t5809_g("!s f g:A->B. RESTRICTION s f = RESTRICTION s g <=>\n                (!x. x IN s ==> f x = g x)")
    t80430_ar = (t80429_tp, t80428_tp)
    t9927_g(t80430_ar)
end
# source sets.ml:3003:2068725
const t80431_g = let
    t80432_ar = t17435_g(NIL)
    t80433_ar = t11320_g(PCons(t80379_g, PCons(t13527_g, PCons(t80401_g, NIL))))
    t80434_tp = (((t8548_g))(t80433_ar))(t80432_ar)
    t80435_tp = t5809_g("!s f:A->B. RESTRICTION s f = f <=> f IN EXTENSIONAL s")
    t80436_ar = (t80435_tp, t80434_tp)
    t9927_g(t80436_ar)
end
# source sets.ml:3007:2068893
const t80437_g = let
    t80438_tp = t11320_g(PCons(t13527_g, PCons(t80401_g, PCons(t76074_g, NIL))))
    t80439_tp = t5809_g("!f:A->B. RESTRICTION UNIV f = f")
    t80440_ar = (t80439_tp, t80438_tp)
    t9927_g(t80440_ar)
end
# source sets.ml:3011:2069011
const t80441_g = let
    t80442_ar = ((t76218_g))(NIL)
    t80443_ar = t11320_g(PCons(t13527_g, PCons(t80401_g, NIL)))
    t80444_tp = (((t8548_g))(t80443_ar))(t80442_ar)
    t80445_tp = t5809_g("!s t f:A->B.\n        s SUBSET t ==> RESTRICTION s (RESTRICTION t f) = RESTRICTION s f")
    t80446_ar = (t80445_tp, t80444_tp)
    t9927_g(t80446_ar)
end
# source sets.ml:3016:2069196
const t80447_g = let
    t80448_tp = t11320_g(PCons(t80431_g, PCons(t80419_g, NIL)))
    t80449_tp = t5809_g("!s f:A->B. RESTRICTION s (RESTRICTION s f) = RESTRICTION s f")
    t80450_ar = (t80449_tp, t80448_tp)
    t9927_g(t80450_ar)
end
# source sets.ml:3020:2069360
const t80451_g = let
    t80452_ar = ((t76218_g))(NIL)
    t80453_ar = t11320_g(PCons(t75995_g, PCons(t76116_g, PCons(t80401_g, NIL))))
    t80454_tp = (((t8548_g))(t80453_ar))(t80452_ar)
    t80455_tp = t5809_g("!f:A->B s t. s SUBSET t ==> IMAGE (RESTRICTION t f) s = IMAGE f s")
    t80456_ar = (t80455_tp, t80454_tp)
    t9927_g(t80456_ar)
end
# source sets.ml:3024:2069528
const t80457_g = let
    t80458_ar = ((t76218_g))(NIL)
    t80459_ar = t11388_g(PCons(t76039_g, PCons(t76150_g, NIL)))
    t80460_ar = t11320_g(PCons(t13527_g, PCons(t14244_g, PCons(t80401_g, NIL))))
    t80461_ar = (((t8548_g))(t80460_ar))(t80459_ar)
    t80462_tp = (((t8548_g))(t80461_ar))(t80458_ar)
    t80463_tp = t5809_g("!f:A->B g:B->C s.\n        RESTRICTION s (g o RESTRICTION s f) =\n        RESTRICTION s (g o f)")
    t80464_ar = (t80463_tp, t80462_tp)
    t9927_g(t80464_ar)
end
# source sets.ml:3031:2069771
const t80465_g = let
    t80466_ar = ((t76218_g))(NIL)
    t80467_ar = t11388_g(PCons(t76039_g, PCons(t76150_g, NIL)))
    t80468_ar = t11320_g(PCons(t13527_g, PCons(t14244_g, PCons(t80401_g, NIL))))
    t80469_ar = (((t8548_g))(t80468_ar))(t80467_ar)
    t80470_tp = (((t8548_g))(t80469_ar))(t80466_ar)
    t80471_tp = t5809_g("!f:A->B g:B->C s t.\n        IMAGE f s SUBSET t\n        ==> RESTRICTION s (RESTRICTION t g o f) =\n            RESTRICTION s (g o f)")
    t80472_ar = (t80471_tp, t80470_tp)
    t9927_g(t80472_ar)
end
# source sets.ml:3039:2070050
const t80473_g = let
    t80474_tp = t11388_g(PCons(t80465_g, PCons(t80457_g, NIL)))
    t80475_tp = t5809_g("!f:A->B g:B->C s t.\n        IMAGE f s SUBSET t\n        ==> RESTRICTION s (RESTRICTION t g o RESTRICTION s f) =\n            RESTRICTION s (g o f)")
    t80476_ar = (t80475_tp, t80474_tp)
    t9927_g(t80476_ar)
end
# source sets.ml:3046:2070300
const t80477_g = let
    t80478_ar = t17435_g(NIL)
    t80479_ar = t11320_g(PCons(t13527_g, PCons(t80401_g, PCons(t80377_g, PCons(t76003_g, NIL)))))
    t80480_tp = (((t8548_g))(t80479_ar))(t80478_ar)
    t80481_tp = t5809_g("!s (f:A->B) g.\n        RESTRICTION s f = g <=> EXTENSIONAL s g /\\ !x. x IN s ==> f x = g x")
    t80482_ar = (t80481_tp, t80480_tp)
    t9927_g(t80482_ar)
end
# source sets.ml:3052:2070515
const t80483_g = let
    t80484_ar = t17435_g(NIL)
    t80485_ar = t11320_g(PCons(t13527_g, PCons(t80401_g, PCons(t80377_g, PCons(t76003_g, NIL)))))
    t80486_tp = (((t8548_g))(t80485_ar))(t80484_ar)
    t80487_tp = t5809_g("!s (f:A->B) g.\n        f = RESTRICTION s g <=> EXTENSIONAL s f /\\ !x. x IN s ==> f x = g x")
    t80488_ar = (t80487_tp, t80486_tp)
    t9927_g(t80488_ar)
end
# source sets.ml:3062:2070975
const t80489_g = let
    t80490_ar = t5809_g("cartesian_product k s =\n        {f:K->A | EXTENSIONAL k f /\\ !i. i IN k ==> f i IN s i}")
    ((t41122_g))(t80490_ar)
end
# source sets.ml:3066:2071108
const t80491_g = let
    t80492_tp = t11320_g(PCons(t80489_g, PCons(t76003_g, NIL)))
    t80493_tp = t5809_g("!k s (x:K->A).\n        x IN cartesian_product k s <=>\n        EXTENSIONAL k x /\\ (!i. i IN k ==> x i IN s i)")
    t80494_ar = (t80493_tp, t80492_tp)
    t9927_g(t80494_ar)
end
# source sets.ml:3072:2071305
const t80495_g = let
    t80496_ar = t17435_g(PCons(t76112_g, NIL))
    t80497_ar = t11320_g(PCons(t80489_g, PCons(t76003_g, PCons(t80377_g, NIL))))
    t80498_ar = t11311_g(t282_g, PCons(t75995_g, NIL))
    t80499_ar = ((t8574_g))(t9225_g)
    t80500_ar = (((t8548_g))(t80499_ar))(t80498_ar)
    t80501_ar = (((t8548_g))(t80500_ar))(t80497_ar)
    t80502_tp = (((t8548_g))(t80501_ar))(t80496_ar)
    t80503_tp = t5809_g("!k s. cartesian_product k s =\n         {f:K->A | !i. f i IN (if i IN k then s i else {ARB})}")
    t80504_ar = (t80503_tp, t80502_tp)
    t9927_g(t80504_ar)
end
# source sets.ml:3079:2071579
const t80505_g = let
    t80506_ar = ((t76218_g))(NIL)
    t80507_ar = t11320_g(PCons(t80401_g, PCons(t80489_g, PCons(t80377_g, PCons(t76003_g, NIL)))))
    t80508_tp = (((t8548_g))(t80507_ar))(t80506_ar)
    t80509_tp = t5809_g("!k s (f:K->A).\n        RESTRICTION k f IN cartesian_product k s <=>\n        !i. i IN k ==> (f i) IN (s i)")
    t80510_ar = (t80509_tp, t80508_tp)
    t9927_g(t80510_ar)
end
# source sets.ml:3086:2071828
const t80511_g = let
    t80512_ar = ((t17434_g))(NIL)
    t80513_ar = ((t11330_g))(PCons(t13527_g, PCons(t80401_g, NIL)))
    t80514_ar = t5809_g("x:K->A")
    t80515_ar = ((t9224_g))(t80514_ar)
    t80516_ar = t11320_g(PCons(t80489_g, PCons(t76003_g, PCons(t80377_g, NIL))))
    t80517_ar = t5809_g("x:K->A")
    t80518_ar = ((t9222_g))(t80517_ar)
    t80519_ar = t11320_g(PCons(t80505_g, NIL))
    t80520_c = ((t6377_g))(t76296_g)
    t80521_ar = PCons(t80520_c, PCons(t76039_g, PCons(t76162_g, NIL)))
    t80522_ar = t11320_g(t80521_ar)
    t80523_ar = ((t8574_g))(t9225_g)
    t80524_ar = (((t8548_g))(t80523_ar))(t80522_ar)
    t80525_ar = (((t8548_g))(t80524_ar))(t80519_ar)
    t80526_ar = (((t8548_g))(t80525_ar))(t80518_ar)
    t80527_ar = (((t8548_g))(t80526_ar))(t80516_ar)
    t80528_ar = (((t8548_g))(t80527_ar))(t9550_g)
    t80529_ar = (((t8548_g))(t80528_ar))(t80515_ar)
    t80530_ar = (((t8548_g))(t80529_ar))(t80513_ar)
    t80531_tp = (((t8548_g))(t80530_ar))(t80512_ar)
    t80532_tp = t5809_g("!k (s:K->A->bool).\n      cartesian_product k s =\n      {RESTRICTION k f |f| !i. i IN k ==> f i IN s i}")
    t80533_ar = (t80532_tp, t80531_tp)
    t9927_g(t80533_ar)
end
# source sets.ml:3098:2072325
const t80534_g = let
    t80535_ar = t11388_g(NIL)
    t80536_ar = t11320_g(PCons(t80377_g, PCons(t76003_g, NIL)))
    t80537_ar = t5809_g("\\i. if i IN k then (f:K->A) i else ARB")
    t80538_ar = ((t6794_g))(t80537_ar)
    t80539_ar = (((t301_g))(t9046_g))(t80538_ar)
    t80540_ar = t9571_g(t80539_ar)
    t80541_ar = t5809_g("f:K->A")
    t80542_ar = ((t9222_g))(t80541_ar)
    t80543_ar = t11320_g(PCons(t76003_g, PCons(t76070_g, NIL)))
    t80544_ar = t11320_g(PCons(t14127_g, PCons(t13812_g, PCons(t80489_g, NIL))))
    t80545_ar = t5809_g("(?i. i IN k /\\ s i = {}) <=> ~(!i. ?a. i IN k ==> a IN s i)")
    t80546_c = t76249_g(t80545_ar)
    t80547_ar = PCons(t80546_c, NIL)
    t80548_ar = t11320_g(t80547_ar)
    t80549_ar = t11311_g(t5990_g, PCons(t75995_g, NIL))
    t80550_ar = ((t8574_g))(t9225_g)
    t80551_ar = (((t8548_g))(t80550_ar))(t80549_ar)
    t80552_ar = (((t8548_g))(t80551_ar))(t80548_ar)
    t80553_ar = (((t8548_g))(t80552_ar))(t80544_ar)
    t80554_ar = (((t8548_g))(t80553_ar))(t80543_ar)
    t80555_ar = (((t8548_g))(t80554_ar))(t9062_g)
    t80556_ar = (((t8548_g))(t80555_ar))(t9020_g)
    t80557_ar = (((t8548_g))(t80556_ar))(t80542_ar)
    t80558_ar = (((t8548_g))(t80557_ar))(t80540_ar)
    t80559_ar = (((t8548_g))(t80558_ar))(t80536_ar)
    t80560_tp = (((t8548_g))(t80559_ar))(t80535_ar)
    t80561_tp = t5809_g("!k s:K->A->bool.\n        cartesian_product k s = {} <=> ?i. i IN k /\\ s i = {}")
    t80562_ar = (t80561_tp, t80560_tp)
    t9927_g(t80562_ar)
end
# source sets.ml:3110:2072909
const t80563_g = let
    t80564_ar = t11320_g(PCons(t13527_g, NIL))
    t80565_ar = t11320_g(PCons(t76003_g, PCons(t76112_g, NIL)))
    t80566_ar = t11320_g(PCons(t80495_g, PCons(t76070_g, PCons(t75995_g, NIL))))
    t80567_ar = (((t8548_g))(t80566_ar))(t80565_ar)
    t80568_tp = (((t8548_g))(t80567_ar))(t80564_ar)
    t80569_tp = t5809_g("!(s:K->A->bool). cartesian_product {} s = {(\\i. ARB)}")
    t80570_ar = (t80569_tp, t80568_tp)
    t9927_g(t80570_ar)
end
# source sets.ml:3115:2073136
const t80571_g = let
    t80572_ar = ((t11330_g))(PCons(t75993_g, NIL))
    t80573_ar = t5809_g("k:K->bool")
    t80574_ar = ((t9224_g))(t80573_ar)
    t80575_ar = t9360_g(t80397_g)
    t80576_ar = ((t8574_g))(t9550_g)
    t80577_ar = t11320_g(PCons(t80489_g, PCons(t76003_g, NIL)))
    t80578_ar = (((t8548_g))(t80577_ar))(t80576_ar)
    t80579_ar = (((t8548_g))(t80578_ar))(t80575_ar)
    t80580_ar = (((t8548_g))(t80579_ar))(t80574_ar)
    t80581_tp = (((t8548_g))(t80580_ar))(t80572_ar)
    t80582_tp = t5809_g("!k s x y:K->A.\n        x IN cartesian_product k s /\\ y IN cartesian_product k s /\\\n        (!i. i IN k ==> x i = y i)\n        ==> x = y")
    t80583_ar = (t80582_tp, t80581_tp)
    t9927_g(t80583_ar)
end
# source sets.ml:3124:2073480
const t80584_g = let
    t80585_tp = ((t40967_g))(PCons(t80571_g, NIL))
    t80586_tp = t5809_g("!k s x y:K->A.\n        x IN cartesian_product k s /\\\n        y IN cartesian_product k s\n        ==> (x = y <=> !i. i IN k ==> x i = y i)")
    t80587_ar = (t80586_tp, t80585_tp)
    t9927_g(t80587_ar)
end
# source sets.ml:3131:2073710
const t80588_g = let
    t80589_ar = ((t17434_g))(NIL)
    t80590_ar = t11388_g(NIL)
    t80591_ar = t11320_g(PCons(t80377_g, PCons(t76003_g, NIL)))
    t80592_ar = t5809_g("(\\j. if j IN k then if j = i then x else z j else ARB):K->A")
    t80593_ar = ((t6794_g))(t80592_ar)
    t80594_ar = (((t301_g))(t9046_g))(t80593_ar)
    t80595_ar = t9571_g(t80594_ar)
    t80596_ar = t5809_g("x:A")
    t80597_ar = ((t9222_g))(t80596_ar)
    t80598_ar = t5809_g("i:K")
    t80599_ar = ((t9222_g))(t80598_ar)
    t80600_ar = t5809_g("z:K->A")
    t80601_ar = ((t9222_g))(t80600_ar)
    t80602_ar = t11320_g(PCons(t14127_g, PCons(t11723_g, NIL)))
    t80603_ar = t5809_g("~(?i. i IN k /\\ s i = {}) <=> (!i. ?a. i IN k ==> a IN s i)")
    t80604_c = t76249_g(t80603_ar)
    t80605_ar = PCons(t80604_c, NIL)
    t80606_ar = t11320_g(t80605_ar)
    t80607_ar = t11261_g(t5977_g, PCons(t80534_g, NIL))
    t80608_ar = (((t301_g))(t9046_g))(t80607_ar)
    t80609_ar = t9571_g(t80608_ar)
    t80610_c = t17435_g(NIL)
    t80611_c = PCons(t80610_c, NIL)
    t80612_ar = PCons(t8567_g, t80611_c)
    t80613_ar = t11320_g(PCons(t76039_g, PCons(t80489_g, PCons(t76003_g, NIL))))
    t80614_ar = ((t11330_g))(PCons(t76300_g, NIL))
    t80615_ar = t5809_g("cartesian_product k (s:K->A->bool) = {}")
    t80616_ar = t13728_g(t80615_ar)
    t80617_ar = ((t8574_g))(t9225_g)
    t80618_ar = (((t8548_g))(t80617_ar))(t80616_ar)
    t80619_ar = (((t8548_g))(t80618_ar))(t80614_ar)
    t80620_ar = (((t8548_g))(t80619_ar))(t80613_ar)
    t80621_ar = (((t8548_g))(t80620_ar))(t9062_g)
    t80622_ar = (((t8549_g))(t80621_ar))(t80612_ar)
    t80623_ar = (((t8548_g))(t80622_ar))(t80609_ar)
    t80624_ar = (((t8548_g))(t80623_ar))(t80606_ar)
    t80625_ar = (((t8548_g))(t80624_ar))(t80602_ar)
    t80626_ar = (((t8548_g))(t80625_ar))(t80601_ar)
    t80627_ar = (((t8548_g))(t80626_ar))(t9020_g)
    t80628_ar = (((t8548_g))(t80627_ar))(t9020_g)
    t80629_ar = (((t8548_g))(t80628_ar))(t80599_ar)
    t80630_ar = (((t8548_g))(t80629_ar))(t9020_g)
    t80631_ar = (((t8548_g))(t80630_ar))(t80597_ar)
    t80632_ar = (((t8548_g))(t80631_ar))(t9020_g)
    t80633_ar = (((t8548_g))(t80632_ar))(t80595_ar)
    t80634_ar = (((t8548_g))(t80633_ar))(t80591_ar)
    t80635_ar = (((t8548_g))(t80634_ar))(t80590_ar)
    t80636_tp = (((t8548_g))(t80635_ar))(t80589_ar)
    t80637_tp = t5809_g("!k s t:K->A->bool.\n        cartesian_product k s SUBSET cartesian_product k t <=>\n        cartesian_product k s = {} \\/ !i. i IN k ==> s i SUBSET t i")
    t80638_ar = (t80637_tp, t80636_tp)
    t9927_g(t80638_ar)
end
# source sets.ml:3151:2074675
const t80639_g = let
    t80640_ar = (((t8824_g))(t76218_g))(NIL)
    t80641_c = ((t6377_g))(t76296_g)
    t80642_ar = PCons(t80641_c, PCons(t80588_g, NIL))
    t80643_ar = ((t11330_g))(t80642_ar)
    t80644_ar = ((t11330_g))(NIL)
    t80645_ar = t5809_g("cartesian_product k (s:K->A->bool) = {}")
    t80646_ar = t13728_g(t80645_ar)
    t80647_ar = ((t11330_g))(NIL)
    t80648_ar = t5809_g("cartesian_product k (t:K->A->bool) = {}")
    t80649_ar = t13728_g(t80648_ar)
    t80650_ar = (((t8548_g))(t80649_ar))(t80647_ar)
    t80651_ar = (((t8548_g))(t80650_ar))(t80646_ar)
    t80652_ar = (((t8548_g))(t80651_ar))(t80644_ar)
    t80653_ar = (((t8548_g))(t80652_ar))(t80643_ar)
    t80654_c = (((t8548_g))(t80653_ar))(t80640_ar)
    t80655_c = PCons(t80654_c, NIL)
    t80656_c = ((t11397_g))(PCons(t80489_g, PCons(t75995_g, PCons(t76003_g, NIL))))
    t80657_ar = PCons(t80656_c, t80655_c)
    t80658_ar = ((t11330_g))(NIL)
    t80659_ar = t5809_g("!i. i IN k ==> (s:K->A->bool) i = t i")
    t80660_ar = t13728_g(t80659_ar)
    t80661_ar = ((t8574_g))(t9225_g)
    t80662_ar = (((t8548_g))(t80661_ar))(t80660_ar)
    t80663_ar = (((t8548_g))(t80662_ar))(t80658_ar)
    t80664_tp = (((t8549_g))(t80663_ar))(t80657_ar)
    t80665_tp = t5809_g("!k s t:K->A->bool.\n        cartesian_product k s = cartesian_product k t <=>\n        cartesian_product k s = {} /\\ cartesian_product k t = {} \\/\n        !i. i IN k ==> s i = t i")
    t80666_ar = (t80665_tp, t80664_tp)
    t9927_g(t80666_ar)
end
# source sets.ml:3167:2075343
const t80667_g = let
    t80668_ar = ((t76218_g))(NIL)
    t80669_ar = t11320_g(PCons(t75995_g, PCons(t80489_g, PCons(t76086_g, PCons(t76003_g, NIL)))))
    t80670_tp = (((t8548_g))(t80669_ar))(t80668_ar)
    t80671_tp = t5809_g("!k s t:K->A->bool.\n        (cartesian_product k s) INTER (cartesian_product k t) =\n        cartesian_product k (\\i. s i INTER t i)")
    t80672_ar = (t80671_tp, t80670_tp)
    t9927_g(t80672_ar)
end
# source sets.ml:3174:2075603
const t80673_g = let
    t80674_ar = t11320_g(PCons(t80393_g, NIL))
    t80675_ar = t11320_g(PCons(t75995_g, PCons(t76074_g, PCons(t80489_g, PCons(t76003_g, NIL)))))
    t80676_tp = (((t8548_g))(t80675_ar))(t80674_ar)
    t80677_tp = t5809_g("cartesian_product (:K) (\\i. (:A)) = (:K->A)")
    t80678_ar = (t80677_tp, t80676_tp)
    t9927_g(t80678_ar)
end
# source sets.ml:3179:2075794
const t80679_g = let
    t80680_ar = t17435_g(NIL)
    t80681_ar = t11320_g(PCons(t13527_g, NIL))
    t80682_ar = t11320_g(PCons(t75995_g, PCons(t80377_g, PCons(t76003_g, PCons(t76112_g, NIL)))))
    t80683_ar = t11320_g(PCons(t80489_g, PCons(t76112_g, NIL)))
    t80684_ar = (((t8548_g))(t80683_ar))(t80682_ar)
    t80685_ar = (((t8548_g))(t80684_ar))(t80681_ar)
    t80686_tp = (((t8548_g))(t80685_ar))(t80680_ar)
    t80687_tp = t5809_g("!k x:K->A. EXTENSIONAL k x ==> cartesian_product k (\\i. {x i}) = {x}")
    t80688_ar = (t80687_tp, t80686_tp)
    t9927_g(t80688_ar)
end
# source sets.ml:3185:2076063
const t80689_g = let
    t80690_ar = t17435_g(NIL)
    t80691_ar = t11320_g(PCons(t13527_g, PCons(t80401_g, NIL)))
    t80692_ar = t11320_g(PCons(t75995_g, PCons(t80377_g, PCons(t76003_g, PCons(t76112_g, NIL)))))
    t80693_ar = t11320_g(PCons(t80489_g, PCons(t76112_g, NIL)))
    t80694_ar = (((t8548_g))(t80693_ar))(t80692_ar)
    t80695_ar = (((t8548_g))(t80694_ar))(t80691_ar)
    t80696_tp = (((t8548_g))(t80695_ar))(t80690_ar)
    t80697_tp = t5809_g("!k (x:K->A). cartesian_product k (\\i. {x i}) = {RESTRICTION k x}")
    t80698_ar = (t80697_tp, t80696_tp)
    t9927_g(t80698_ar)
end
# source sets.ml:3191:2076345
const t80699_g = let
    t80700_ar = ((t40975_g))(PCons(t76112_g, NIL))
    t80701_ar = ((t11330_g))(NIL)
    t80702_ar = t5809_g("\\j. if j = i then x else if j IN k then (z:K->A) j else ARB")
    t80703_ar = ((t9224_g))(t80702_ar)
    t80704_ar = t11320_g(PCons(t76116_g, PCons(t76003_g, NIL)))
    t80705_ar = t5809_g("z:K->A")
    t80706_ar = ((t9222_g))(t80705_ar)
    t80707_ar = t11320_g(PCons(t14127_g, PCons(t11723_g, NIL)))
    t80708_ar = t5809_g("~(?i. i IN k /\\ s i = {}) <=> (!i. ?a. i IN k ==> a IN s i)")
    t80709_c = t76249_g(t80708_ar)
    t80710_ar = PCons(t80709_c, NIL)
    t80711_ar = t11320_g(t80710_ar)
    t80712_ar = t11261_g(t5977_g, PCons(t80534_g, NIL))
    t80713_ar = (((t301_g))(t9046_g))(t80712_ar)
    t80714_ar = t9571_g(t80713_ar)
    t80715_ar = t5809_g("x:A")
    t80716_ar = ((t9222_g))(t80715_ar)
    t80717_ar = t11388_g(PCons(t80495_g, PCons(t76003_g, NIL)))
    t80718_c = ((t6377_g))(t76296_g)
    t80719_ar = PCons(t80718_c, PCons(t76039_g, PCons(t76150_g, NIL)))
    t80720_ar = t11320_g(t80719_ar)
    t80721_ar = ((t11330_g))(PCons(t76855_g, NIL))
    t80722_ar = t5809_g("cartesian_product k (s:K->A->bool) = {}")
    t80723_ar = t13728_g(t80722_ar)
    t80724_ar = ((t8574_g))(t9225_g)
    t80725_ar = (((t8548_g))(t80724_ar))(t80723_ar)
    t80726_ar = (((t8548_g))(t80725_ar))(t80721_ar)
    t80727_ar = (((t8548_g))(t80726_ar))(t80720_ar)
    t80728_ar = (((t8548_g))(t80727_ar))(t80717_ar)
    t80729_ar = (((t8548_g))(t80728_ar))(t80716_ar)
    t80730_ar = (((t8548_g))(t80729_ar))(t9020_g)
    t80731_ar = (((t8548_g))(t80730_ar))(t80714_ar)
    t80732_ar = (((t8548_g))(t80731_ar))(t80711_ar)
    t80733_ar = (((t8548_g))(t80732_ar))(t80707_ar)
    t80734_ar = (((t8548_g))(t80733_ar))(t80706_ar)
    t80735_ar = (((t8548_g))(t80734_ar))(t9020_g)
    t80736_ar = (((t8548_g))(t80735_ar))(t80704_ar)
    t80737_ar = (((t8548_g))(t80736_ar))(t80703_ar)
    t80738_ar = (((t8548_g))(t80737_ar))(t80701_ar)
    t80739_tp = (((t8548_g))(t80738_ar))(t80700_ar)
    t80740_tp = t5809_g("!k s:K->A->bool i.\n        IMAGE (\\x. x i) (cartesian_product k s) =\n        if cartesian_product k s = {} then {}\n        else if i IN k then s i else {ARB}")
    t80741_ar = (t80740_tp, t80739_tp)
    t9927_g(t80741_ar)
end
# source sets.ml:3212:2077283
const t80742_g = let
    t80743_ar = ((t17434_g))(NIL)
    t80744_ar = ((t11330_g))(PCons(t80377_g, PCons(t76003_g, NIL)))
    t80745_c = t5809_g("i:K")
    t80746_c = PCons(t80745_c, NIL)
    t80747_c = t5809_g("\\j. if j = i then x else if j IN k then (z:K->A) j else ARB")
    t80748_ar = PCons(t80747_c, t80746_c)
    t80749_ar = ((t6823_g))(t80748_ar)
    t80750_ar = (((t301_g))(t9046_g))(t80749_ar)
    t80751_ar = t9571_g(t80750_ar)
    t80752_c = t5809_g("x:A")
    t80753_c = PCons(t80752_c, NIL)
    t80754_c = t5809_g("i:K")
    t80755_ar = PCons(t80754_c, t80753_c)
    t80756_ar = t8592_g(t9222_g, t80755_ar)
    t80757_ar = t5809_g("z:K->A")
    t80758_ar = ((t9222_g))(t80757_ar)
    t80759_ar = t5809_g("~(?i. i IN k /\\ s i = {}) <=> (!i. ?x. i IN k ==> x IN s i)")
    t80760_c = t76249_g(t80759_ar)
    t80761_c = PCons(t80760_c, NIL)
    t80762_c = PCons(t11723_g, t80761_c)
    t80763_ar = PCons(t14127_g, t80762_c)
    t80764_ar = t11320_g(t80763_ar)
    t80765_ar = t11261_g(t5977_g, PCons(t80534_g, NIL))
    t80766_ar = (((t301_g))(t9046_g))(t80765_ar)
    t80767_ar = ((t8739_g))(t80766_ar)
    t80768_c = t17435_g(NIL)
    t80769_c = PCons(t80768_c, NIL)
    t80770_ar = PCons(t9020_g, t80769_c)
    t80771_ar = t11320_g(PCons(t80489_g, PCons(t76003_g, NIL)))
    t80772_ar = ((t11330_g))(PCons(t76070_g, NIL))
    t80773_ar = t5809_g("cartesian_product k (s:K->A->bool) = {}")
    t80774_ar = t13728_g(t80773_ar)
    t80775_ar = ((t8574_g))(t9225_g)
    t80776_ar = (((t8548_g))(t80775_ar))(t80774_ar)
    t80777_ar = (((t8548_g))(t80776_ar))(t80772_ar)
    t80778_ar = (((t8548_g))(t80777_ar))(t80771_ar)
    t80779_ar = (((t8548_g))(t80778_ar))(t9062_g)
    t80780_ar = (((t8549_g))(t80779_ar))(t80770_ar)
    t80781_ar = (((t8548_g))(t80780_ar))(t80767_ar)
    t80782_ar = (((t8548_g))(t80781_ar))(t80764_ar)
    t80783_ar = (((t8548_g))(t80782_ar))(t80758_ar)
    t80784_ar = (((t8548_g))(t80783_ar))(t9020_g)
    t80785_ar = (((t8548_g))(t80784_ar))(t80756_ar)
    t80786_ar = (((t8548_g))(t80785_ar))(t9550_g)
    t80787_ar = (((t8548_g))(t80786_ar))(t80751_ar)
    t80788_ar = (((t8548_g))(t80787_ar))(t80744_ar)
    t80789_tp = (((t8548_g))(t80788_ar))(t80743_ar)
    t80790_tp = t5809_g("!P k s:K->A->bool.\n        (!z i. z IN cartesian_product k s /\\ i IN k ==> P i (z i)) <=>\n        cartesian_product k s = {} \\/\n        (!i x. i IN k /\\ x IN s i ==> P i x)")
    t80791_ar = (t80790_tp, t80789_tp)
    t9927_g(t80791_ar)
end
# source sets.ml:3232:2078221
const t80792_g = let
    t80793_tp = t11388_g(PCons(t80742_g, NIL))
    t80794_tp = t5809_g("!P k (s:K->A->bool).\n        ~(cartesian_product k s = {})\n        ==> ((!i x. i IN k /\\ x IN s i ==> P i x) <=>\n             !z i. z IN cartesian_product k s /\\ i IN k ==> P i (z i))")
    t80795_ar = (t80794_tp, t80793_tp)
    t9927_g(t80795_ar)
end
# source sets.ml:3239:2078509
const t80796_g = let
    t80797_ar = t17435_g(NIL)
    t80798_ar = t11388_g(PCons(t80401_g, NIL))
    t80799_ar = t11320_g(PCons(t80511_g, PCons(t76168_g, NIL)))
    t80800_ar = ((t8574_g))(t9225_g)
    t80801_ar = (((t8548_g))(t80800_ar))(t80799_ar)
    t80802_ar = (((t8548_g))(t80801_ar))(t80798_ar)
    t80803_tp = (((t8548_g))(t80802_ar))(t80797_ar)
    t80804_tp = t5809_g("!P k s:K->A->bool.\n        (?z. z IN cartesian_product k s /\\ (!i. i IN k ==> P i (z i))) <=>\n        (!i. i IN k ==> ?x. x IN (s i) /\\ P i x)")
    t80805_ar = (t80804_tp, t80803_tp)
    t9927_g(t80805_ar)
end
# source sets.ml:3251:2079081
const t80806_g = let
    t80807_ar = t5809_g("product_map k (f:K->A->B) = \\x. RESTRICTION k (\\i. f i (x i))")
    ((t41122_g))(t80807_ar)
end
# source sets.ml:3254:2079182
const t80808_g = let
    t80809_tp = t11388_g(PCons(t80806_g, PCons(t80401_g, PCons(t14248_g, PCons(t13527_g, NIL)))))
    t80810_tp = t5809_g("!(f:K->A->B) k x.\n        product_map k f (RESTRICTION k x) = RESTRICTION k (\\i. f i (x i))")
    t80811_ar = (t80810_tp, t80809_tp)
    t9927_g(t80811_ar)
end
# source sets.ml:3259:2079375
const t80812_g = let
    t80813_ar = (((t8824_g))(t76218_g))(NIL)
    t80814_ar = ((t11330_g))(PCons(t80423_g, NIL))
    t80815_ar = t11320_g(PCons(t76116_g, PCons(t80401_g, PCons(t76003_g, NIL))))
    t80816_ar = t5809_g("g:K->B")
    t80817_ar = ((t9222_g))(t80816_ar)
    t80818_ar = t11311_g(t282_g, PCons(t75995_g, NIL))
    t80819_c = ((t6377_g))(t76875_g)
    t80820_c = PCons(t80819_c, PCons(t14244_g, NIL))
    t80821_ar = PCons(t80806_g, t80820_c)
    t80822_ar = t11320_g(t80821_ar)
    t80823_ar = t11326_g(PCons(t76936_g, NIL))
    t80824_ar = t11320_g(PCons(t80511_g, NIL))
    t80825_ar = ((t8574_g))(t9225_g)
    t80826_ar = (((t8548_g))(t80825_ar))(t80824_ar)
    t80827_ar = (((t8548_g))(t80826_ar))(t80823_ar)
    t80828_ar = (((t8548_g))(t80827_ar))(t80822_ar)
    t80829_ar = (((t8548_g))(t80828_ar))(t80818_ar)
    t80830_ar = (((t8548_g))(t80829_ar))(t80817_ar)
    t80831_ar = (((t8548_g))(t80830_ar))(t80815_ar)
    t80832_ar = (((t8548_g))(t80831_ar))(t9062_g)
    t80833_ar = (((t8548_g))(t80832_ar))(t9550_g)
    t80834_ar = (((t8548_g))(t80833_ar))(t80814_ar)
    t80835_tp = (((t8548_g))(t80834_ar))(t80813_ar)
    t80836_tp = t5809_g("!(f:K->A->B) k s.\n        IMAGE (product_map k f) (cartesian_product k s) =\n        cartesian_product k (\\i. IMAGE (f i) (s i))")
    t80837_ar = (t80836_tp, t80835_tp)
    t9927_g(t80837_ar)
end
# source sets.ml:3276:2080159
const t80838_g = let
    t80839_ar = t5809_g("disjoint_union (k:K->bool) (s:K->A->bool) = { (i,x) | i IN k /\\ x IN s i}")
    ((t41122_g))(t80839_ar)
end
# source sets.ml:3279:2080275
const t80840_g = let
    t80841_ar = ((t76218_g))(NIL)
    t80842_ar = t11320_g(PCons(t76988_g, NIL))
    t80843_ar = t11320_g(PCons(t76039_g, PCons(t80838_g, PCons(t76162_g, NIL))))
    t80844_ar = (((t8548_g))(t80843_ar))(t80842_ar)
    t80845_tp = (((t8548_g))(t80844_ar))(t80841_ar)
    t80846_tp = t5809_g("!k (s:K->A->bool) t.\n        disjoint_union k s SUBSET disjoint_union k t <=>\n        !i. i IN k ==> s i SUBSET t i")
    t80847_ar = (t80846_tp, t80845_tp)
    t9927_g(t80847_ar)
end
# source sets.ml:3286:2080541
const t80848_g = let
    t80849_ar = ((t76218_g))(NIL)
    t80850_c = ((t6377_g))(t76296_g)
    t80851_ar = PCons(t80850_c, PCons(t80840_g, NIL))
    t80852_ar = t11320_g(t80851_ar)
    t80853_tp = (((t8548_g))(t80852_ar))(t80849_ar)
    t80854_tp = t5809_g("!k (s:K->A->bool) t.\n        disjoint_union k s = disjoint_union k t <=>\n        !i. i IN k ==> s i = t i")
    t80855_ar = (t80854_tp, t80853_tp)
    t9927_g(t80855_ar)
end
# source sets.ml:3293:2080764
const t80856_g = let
    t80857_ar = ((t76218_g))(NIL)
    t80858_ar = t11320_g(PCons(t80838_g, PCons(t41529_g, PCons(t76988_g, NIL))))
    t80859_ar = t11320_g(PCons(t76039_g, PCons(t75995_g, NIL)))
    t80860_ar = ((t8710_g))(t9046_g)
    t80861_ar = t5809_g("\\i. {x | (i,x) IN (u:K#A->bool)}")
    t80862_ar = ((t9224_g))(t80861_ar)
    t80863_c = t17435_g(PCons(t80840_g, NIL))
    t80864_c = PCons(t80863_c, NIL)
    t80865_ar = PCons(t9020_g, t80864_c)
    t80866_ar = ((t8574_g))(t9225_g)
    t80867_ar = (((t8548_g))(t80866_ar))(t9062_g)
    t80868_ar = (((t8549_g))(t80867_ar))(t80865_ar)
    t80869_ar = (((t8548_g))(t80868_ar))(t80862_ar)
    t80870_ar = (((t8548_g))(t80869_ar))(t80860_ar)
    t80871_ar = (((t8548_g))(t80870_ar))(t80859_ar)
    t80872_ar = (((t8548_g))(t80871_ar))(t80858_ar)
    t80873_tp = (((t8548_g))(t80872_ar))(t80857_ar)
    t80874_tp = t5809_g("!k (s:K->A->bool) u.\n        u SUBSET disjoint_union k s <=>\n        ?t. u = disjoint_union k t /\\ !i. i IN k ==> t i SUBSET s i")
    t80875_ar = (t80874_tp, t80873_tp)
    t9927_g(t80875_ar)
end
# source sets.ml:3304:2081227
const t80876_g = let
    t80877_ar = t17435_g(PCons(t41022_g, NIL))
    t80878_ar = t11320_g(PCons(t75995_g, PCons(t80838_g, PCons(t76086_g, PCons(t76003_g, NIL)))))
    t80879_ar = ((t8574_g))(t9225_g)
    t80880_ar = (((t8548_g))(t80879_ar))(t80878_ar)
    t80881_tp = (((t8548_g))(t80880_ar))(t80877_ar)
    t80882_tp = t5809_g("!k s t:K->A->bool.\n        (disjoint_union k s) INTER (disjoint_union k t) =\n        disjoint_union k (\\i. s i INTER t i)")
    t80883_ar = (t80882_tp, t80881_tp)
    t9927_g(t80883_ar)
end
# source sets.ml:3312:2081503
const t80884_g = let
    t80885_ar = t17435_g(PCons(t41022_g, NIL))
    t80886_ar = t11320_g(PCons(t75995_g, PCons(t80838_g, PCons(t76078_g, PCons(t76003_g, NIL)))))
    t80887_ar = ((t8574_g))(t9225_g)
    t80888_ar = (((t8548_g))(t80887_ar))(t80886_ar)
    t80889_tp = (((t8548_g))(t80888_ar))(t80885_ar)
    t80890_tp = t5809_g("!k s t:K->A->bool.\n        (disjoint_union k s) UNION (disjoint_union k t) =\n        disjoint_union k (\\i. s i UNION t i)")
    t80891_ar = (t80890_tp, t80889_tp)
    t9927_g(t80891_ar)
end
# source sets.ml:3320:2081779
const t80892_g = let
    t80893_ar = ((t76218_g))(NIL)
    t80894_ar = t11320_g(PCons(t75995_g, PCons(t41529_g, PCons(t80838_g, PCons(t76988_g, PCons(t76070_g, NIL))))))
    t80895_tp = (((t8548_g))(t80894_ar))(t80893_ar)
    t80896_tp = t5809_g("!k s:K->A->bool.\n        disjoint_union k s = {} <=> !i. i IN k ==> s i = {}")
    t80897_ar = (t80896_tp, t80895_tp)
    t9927_g(t80897_ar)
end
# source sets.ml:3327:2082022
const t80898_g = let
    t80899_ar = t11320_g(PCons(t76043_g, PCons(t80876_g, PCons(t80892_g, NIL))))
    t80900_ar = ((t8574_g))(t9225_g)
    t80901_tp = (((t8548_g))(t80900_ar))(t80899_ar)
    t80902_tp = t5809_g("!k s t:K->A->bool.\n        DISJOINT (disjoint_union k s) (disjoint_union k t) =\n        !i. i IN k ==> DISJOINT (s i) (t i)")
    t80903_ar = (t80902_tp, t80901_tp)
    t9927_g(t80903_ar)
end
# source sets.ml:3338:2082525
const t80904_g = let
    t80905_ar = ((t40975_g))(NIL)
    t80906_ar = t5809_g("x:A")
    t80907_ar = ((t6794_g))(t80906_ar)
    t80908_ar = (((t301_g))(t9046_g))(t80907_ar)
    t80909_ar = t9571_g(t80908_ar)
    t80910_ar = t5809_g("x:A")
    t80911_ar = ((t9222_g))(t80910_ar)
    t80912_ar = (((t8548_g))(t80911_ar))(t80909_ar)
    t80913_c = (((t8548_g))(t80912_ar))(t80905_ar)
    t80914_c = PCons(t80913_c, NIL)
    t80915_ar = t11320_g(NIL)
    t80916_ar = t5809_g("a:A")
    t80917_ar = ((t6794_g))(t80916_ar)
    t80918_ar = (((t301_g))(t9046_g))(t80917_ar)
    t80919_ar = t9571_g(t80918_ar)
    t80920_c = (((t8548_g))(t80919_ar))(t80915_ar)
    t80921_ar = PCons(t80920_c, t80914_c)
    t80922_ar = ((t8574_g))(t9225_g)
    t80923_ar = t11320_g(PCons(t13527_g, NIL))
    t80924_ar = ((t6261_g))(t41256_g)
    t80925_ar = ((t8871_g))(t80924_ar)
    t80926_c = (((t11276_g))(PCons(t11502_g, NIL)))(t11605_g)
    t80927_ar = PCons(t80926_c, NIL)
    t80928_ar = t11320_g(t80927_ar)
    t80929_ar = t11320_g(PCons(t41529_g, PCons(t76003_g, PCons(t41022_g, PCons(t11499_g, NIL)))))
    t80930_ar = ((t11397_g))(PCons(t43914_g, PCons(t80135_g, NIL)))
    t80931_ar = t9360_g(t79460_g)
    t80932_ar = ((t40975_g))(NIL)
    t80933_ar = ((t11330_g))(NIL)
    t80934_ar = t5809_g("g:A->B")
    t80935_ar = (((t9480_g))(t80934_ar))(t9517_g)
    t80936_ar = t5809_g("b:B")
    t80937_ar = (((t9480_g))(t80936_ar))(t80935_ar)
    t80938_ar = t9477_g(t80937_ar)
    t80939_ar = (((t8548_g))(t80938_ar))(t80933_ar)
    t80940_c = (((t8548_g))(t80939_ar))(t80932_ar)
    t80941_c = PCons(t80940_c, NIL)
    t80942_ar = ((t40975_g))(NIL)
    t80943_ar = t11320_g(PCons(t13527_g, NIL))
    t80944_c = t5809_g("\\x. if x IN s then (f:A->B) x else d")
    t80945_c = PCons(t80944_c, NIL)
    t80946_c = t5809_g("(f:A->B) a")
    t80947_ar = PCons(t80946_c, t80945_c)
    t80948_ar = t8592_g(t9224_g, t80947_ar)
    t80949_ar = (((t8548_g))(t9550_g))(t80948_ar)
    t80950_ar = (((t8548_g))(t80949_ar))(t80943_ar)
    t80951_c = (((t8548_g))(t80950_ar))(t80942_ar)
    t80952_ar = PCons(t80951_c, t80941_c)
    t80953_ar = t11320_g(PCons(t76098_g, NIL))
    t80954_ar = t5809_g("f:A->B")
    t80955_ar = ((t9222_g))(t80954_ar)
    t80956_c = (((t11276_g))(PCons(t11502_g, NIL)))(t11605_g)
    t80957_c = PCons(t80956_c, NIL)
    t80958_c = PCons(t11499_g, t80957_c)
    t80959_ar = PCons(t41022_g, t80958_c)
    t80960_ar = t11320_g(t80959_ar)
    t80961_ar = t11320_g(PCons(t75995_g, PCons(t76116_g, PCons(t41529_g, PCons(t76003_g, PCons(t41533_g, NIL))))))
    t80962_ar = (((t8548_g))(t80961_ar))(t80960_ar)
    t80963_ar = (((t8548_g))(t80962_ar))(t80955_ar)
    t80964_ar = (((t8548_g))(t80963_ar))(t80953_ar)
    t80965_ar = (((t8548_g))(t80964_ar))(t9062_g)
    t80966_c = (((t8549_g))(t80965_ar))(t80952_ar)
    t80967_ar = PCons(t80966_c, PCons(t8567_g, NIL))
    t80968_ar = t5809_g("{f:A->B | (!x. x IN a INSERT s ==> f x IN t) /\\\n              (!x. ~(x IN a INSERT s) ==> (f x = d))} =\n    IMAGE (\\(b,g) x. if x = a then b else g(x))\n          {b,g | b IN t /\\\n                 g IN {f | (!x. x IN s ==> f x IN t) /\\\n                           (!x. ~(x IN s) ==> (f x = d))}}")
    t80969_ar = (((t9575_g))(t80968_ar))(t8981_g)
    t80970_ar = ((t11330_g))(NIL)
    t80971_ar = t5809_g("s:A->bool")
    t80972_ar = ((t6794_g))(t80971_ar)
    t80973_ar = (((t301_g))(t9046_g))(t80972_ar)
    t80974_ar = t9571_g(t80973_ar)
    t80975_c = t5809_g("s:A->bool")
    t80976_c = PCons(t80975_c, NIL)
    t80977_c = t5809_g("a:A")
    t80978_c = PCons(t80977_c, t80976_c)
    t80979_c = t5809_g("s0:A->bool")
    t80980_ar = PCons(t80979_c, t80978_c)
    t80981_ar = t8592_g(t9222_g, t80980_ar)
    t80982_c = t11320_g(PCons(t11723_g, PCons(t11702_g, NIL)))
    t80983_c = PCons(t80982_c, NIL)
    t80984_ar = t11320_g(PCons(t13527_g, NIL))
    t80985_ar = t11320_g(PCons(t75995_g, PCons(t76003_g, PCons(t76112_g, NIL))))
    t80986_ar = t5809_g("(\\x. d):A->B")
    t80987_ar = ((t9224_g))(t80986_ar)
    t80988_ar = ((t8871_g))(t79077_g)
    t80989_ar = ((t11330_g))(PCons(t76070_g, PCons(t43914_g, NIL)))
    t80990_ar = ((t8574_g))(t9550_g)
    t80991_ar = (((t8548_g))(t80990_ar))(t80989_ar)
    t80992_ar = (((t8548_g))(t80991_ar))(t80988_ar)
    t80993_ar = (((t8548_g))(t80992_ar))(t80987_ar)
    t80994_ar = (((t8548_g))(t80993_ar))(t80985_ar)
    t80995_c = (((t8548_g))(t80994_ar))(t80984_ar)
    t80996_ar = PCons(t80995_c, t80983_c)
    t80997_ar = t11320_g(PCons(t79058_g, NIL))
    t80998_ar = (((t8548_g))(t9225_g))(t9225_g)
    t80999_ar = (((t8548_g))(t80998_ar))(t9225_g)
    t81000_ar = (((t8548_g))(t80999_ar))(t43188_g)
    t81001_ar = (((t8548_g))(t81000_ar))(t80997_ar)
    t81002_ar = (((t8549_g))(t81001_ar))(t80996_ar)
    t81003_ar = (((t8548_g))(t81002_ar))(t80981_ar)
    t81004_ar = (((t8548_g))(t81003_ar))(t9550_g)
    t81005_ar = (((t8548_g))(t81004_ar))(t80974_ar)
    t81006_ar = (((t8548_g))(t81005_ar))(t80970_ar)
    t81007_ar = (((t8548_g))(t81006_ar))(t9550_g)
    t81008_ar = (((t8548_g))(t81007_ar))(t80969_ar)
    t81009_ar = (((t8549_g))(t81008_ar))(t80967_ar)
    t81010_ar = (((t8548_g))(t81009_ar))(t80931_ar)
    t81011_ar = (((t8548_g))(t81010_ar))(t80930_ar)
    t81012_ar = (((t8548_g))(t81011_ar))(t80929_ar)
    t81013_ar = (((t8548_g))(t81012_ar))(t80928_ar)
    t81014_ar = (((t8548_g))(t81013_ar))(t80925_ar)
    t81015_ar = (((t8548_g))(t81014_ar))(t80923_ar)
    t81016_ar = (((t8548_g))(t81015_ar))(t80922_ar)
    t81017_ar = (((t8548_g))(t81016_ar))(t9550_g)
    t81018_ar = (((t8548_g))(t81017_ar))(t9267_g)
    t81019_tp = (((t8549_g))(t81018_ar))(t80921_ar)
    t81020_tp = t5809_g("!d n t:B->bool m s:A->bool.\n        s HAS_SIZE m /\\ t HAS_SIZE n\n        ==> {f | (!x. x IN s ==> f(x) IN t) /\\ (!x. ~(x IN s) ==> (f x = d))}\n            HAS_SIZE (n EXP m)")
    t81021_ar = (t81020_tp, t81019_tp)
    t9927_g(t81021_ar)
end
# source sets.ml:3382:2084663
const t81022_g = let
    t81023_tp = t17435_g(PCons(t80904_g, PCons(t78852_g, NIL)))
    t81024_tp = t5809_g("!s t. FINITE s /\\ FINITE t\n         ==> (CARD {f:A->B | (!x. x IN s ==> f(x) IN t) /\\\n                             (!x. ~(x IN s) ==> (f x = d))} =\n             (CARD t) EXP (CARD s))")
    t81025_ar = (t81024_tp, t81023_tp)
    t9927_g(t81025_ar)
end
# source sets.ml:3389:2084923
const t81026_g = let
    t81027_tp = t17435_g(PCons(t80904_g, PCons(t78852_g, NIL)))
    t81028_tp = t5809_g("!s t. FINITE s /\\ FINITE t\n         ==> FINITE {f:A->B | (!x. x IN s ==> f(x) IN t) /\\\n                              (!x. ~(x IN s) ==> (f x = d))}")
    t81029_ar = (t81028_tp, t81027_tp)
    t9927_g(t81029_ar)
end
# source sets.ml:3395:2085149
const t81030_g = let
    t81031_ar = t11320_g(PCons(t76074_g, PCons(t76972_g, NIL)))
    t81032_ar = t8160_g(t80904_g)
    t81033_ar = (((t301_g))(t9046_g))(t81032_ar)
    t81034_ar = t9477_g(t81033_ar)
    t81035_ar = ((t8574_g))(t9225_g)
    t81036_ar = (((t8548_g))(t81035_ar))(t81034_ar)
    t81037_tp = (((t8548_g))(t81036_ar))(t81031_ar)
    t81038_tp = t5809_g("!m n. (:A) HAS_SIZE m /\\ (:B) HAS_SIZE n ==> (:A->B) HAS_SIZE (n EXP m)")
    t81039_ar = (t81038_tp, t81037_tp)
    t9927_g(t81039_ar)
end
# source sets.ml:3401:2085377
const t81040_g = let
    t81041_tp = ((t40967_g))(PCons(t78852_g, PCons(t81030_g, NIL)))
    t81042_tp = t5809_g("FINITE(:A) /\\ FINITE(:B) ==> CARD(:A->B) = CARD(:B) EXP CARD(:A)")
    t81043_ar = (t81042_tp, t81041_tp)
    t9927_g(t81043_ar)
end
# source sets.ml:3405:2085526
const t81044_g = let
    t81045_tp = t17435_g(PCons(t81030_g, PCons(t78852_g, NIL)))
    t81046_tp = t5809_g("FINITE(:A) /\\ FINITE(:B) ==> FINITE(:A->B)")
    t81047_ar = (t81046_tp, t81045_tp)
    t9927_g(t81047_ar)
end
# source sets.ml:3413:2085898
const t81048_g = let
    t81049_c = t11388_g(PCons(t78852_g, PCons(t78651_g, PCons(t77562_g, PCons(t77448_g, PCons(t48349_g, PCons(t76112_g, PCons(t76070_g, NIL))))))))
    t81050_c = PCons(t81049_c, NIL)
    t81051_ar = ((t8871_g))(t14044_g)
    t81052_ar = t11320_g(PCons(t75995_g, PCons(t76074_g, PCons(t76098_g, NIL))))
    t81053_c = (((t8548_g))(t81052_ar))(t81051_ar)
    t81054_ar = PCons(t81053_c, t81050_c)
    t81055_ar = t5809_g("(:bool) = {F,T}")
    t81056_ar = (((t9575_g))(t81055_ar))(t8981_g)
    t81057_tp = (((t8549_g))(t81056_ar))(t81054_ar)
    t81058_tp = t5809_g("(:bool) HAS_SIZE 2")
    t81059_ar = (t81058_tp, t81057_tp)
    t9927_g(t81059_ar)
end
# source sets.ml:3420:2086179
const t81060_g = let
    t81061_tp = t17435_g(PCons(t81048_g, PCons(t78852_g, NIL)))
    t81062_tp = t5809_g("CARD(:bool) = 2")
    t81063_ar = (t81062_tp, t81061_tp)
    t9927_g(t81063_ar)
end
# source sets.ml:3424:2086263
const t81064_g = let
    t81065_tp = t17435_g(PCons(t81048_g, PCons(t78852_g, NIL)))
    t81066_tp = t5809_g("FINITE(:bool)")
    t81067_ar = (t81066_tp, t81065_tp)
    t9927_g(t81067_ar)
end
# source sets.ml:3432:2086588
const t81068_g = let
    t81069_ar = ((t8871_g))(t14044_g)
    t81070_ar = t11320_g(PCons(t75995_g, PCons(t76074_g, PCons(t76098_g, PCons(t76070_g, NIL)))))
    t81071_c = t5809_g("F")
    t81072_c = PCons(t81071_c, NIL)
    t81073_c = t5809_g("T")
    t81074_ar = PCons(t81073_c, t81072_c)
    t81075_ar = t8592_g(t9224_g, t81074_ar)
    t81076_ar = ((t8871_g))(t79077_g)
    t81077_ar = ((t11330_g))(NIL)
    t81078_ar = t9360_g(t80904_g)
    t81079_ar = (((t8548_g))(t81078_ar))(t81077_ar)
    t81080_ar = (((t8548_g))(t81079_ar))(t81076_ar)
    t81081_ar = (((t8548_g))(t81080_ar))(t81075_ar)
    t81082_ar = (((t8548_g))(t81081_ar))(t81070_ar)
    t81083_c = (((t8548_g))(t81082_ar))(t81069_ar)
    t81084_c = PCons(t81083_c, NIL)
    t81085_c = t11320_g(PCons(t75995_g, PCons(t76003_g, PCons(t76074_g, PCons(t76039_g, PCons(t75993_g, PCons(t13768_g, NIL)))))))
    t81086_ar = PCons(t81085_c, t81084_c)
    t81087_ar = t5809_g("{t | t SUBSET s} =\n    {f | (!x:A. x IN s ==> f(x) IN UNIV) /\\ (!x. ~(x IN s) ==> (f x = F))}")
    t81088_ar = (((t9575_g))(t81087_ar))(t8981_g)
    t81089_ar = ((t8574_g))(t9550_g)
    t81090_ar = (((t8548_g))(t81089_ar))(t81088_ar)
    t81091_tp = (((t8549_g))(t81090_ar))(t81086_ar)
    t81092_tp = t5809_g("!(s:A->bool) n. s HAS_SIZE n ==> {t | t SUBSET s} HAS_SIZE (2 EXP n)")
    t81093_ar = (t81092_tp, t81091_tp)
    t9927_g(t81093_ar)
end
# source sets.ml:3444:2087145
const t81094_g = let
    t81095_tp = t17435_g(PCons(t81068_g, PCons(t78852_g, NIL)))
    t81096_tp = t5809_g("!s:A->bool. FINITE s ==> (CARD {t | t SUBSET s} = 2 EXP (CARD s))")
    t81097_ar = (t81096_tp, t81095_tp)
    t9927_g(t81097_ar)
end
# source sets.ml:3448:2087287
const t81098_g = let
    t81099_tp = t17435_g(PCons(t81068_g, PCons(t78852_g, NIL)))
    t81100_tp = t5809_g("!s:A->bool. FINITE s ==> FINITE {t | t SUBSET s}")
    t81101_ar = (t81100_tp, t81099_tp)
    t9927_g(t81101_ar)
end
# source sets.ml:3452:2087414
const t81102_g = let
    t81103_ar = ((t76218_g))(NIL)
    t81104_ar = t9360_g(t77718_g)
    t81105_ar = t9360_g(t11536_g)
    t81106_ar = (((t8548_g))(t81105_ar))(t81104_ar)
    t81107_c = (((t8548_g))(t81106_ar))(t81103_ar)
    t81108_c = PCons(t81107_c, NIL)
    t81109_ar = t11388_g(PCons(t76039_g, PCons(t76150_g, PCons(t76003_g, PCons(t76112_g, NIL)))))
    t81110_ar = (((t11270_g))(PCons(t11517_g, NIL)))(t77452_g)
    t81111_ar = t8160_g(t81110_ar)
    t81112_ar = (((t301_g))(t9360_g))(t81111_ar)
    t81113_ar = t9571_g(t81112_ar)
    t81114_c = (((t8548_g))(t81113_ar))(t81109_ar)
    t81115_ar = PCons(t81114_c, t81108_c)
    t81116_ar = t5809_g("FINITE(IMAGE (\\x:A. {x}) s)")
    t81117_ar = (((t9575_g))(t81116_ar))(t9046_g)
    t81118_ar = t11320_g(PCons(t81098_g, NIL))
    t81119_ar = (((t8548_g))(t9225_g))(t9062_g)
    t81120_ar = (((t8548_g))(t81119_ar))(t81118_ar)
    t81121_ar = (((t8548_g))(t81120_ar))(t9020_g)
    t81122_ar = (((t8548_g))(t81121_ar))(t81117_ar)
    t81123_tp = (((t8549_g))(t81122_ar))(t81115_ar)
    t81124_tp = t5809_g("!s:A->bool. FINITE {t | t SUBSET s} <=> FINITE s")
    t81125_ar = (t81124_tp, t81123_tp)
    t9927_g(t81125_ar)
end
# source sets.ml:3462:2087875
const t81126_g = let
    t81127_ar = ((t76218_g))(NIL)
    t81128_ar = ((t11397_g))(PCons(t81098_g, NIL))
    t81129_ar = t5809_g("{t:A->bool | t SUBSET s}")
    t81130_ar = ((t9224_g))(t81129_ar)
    t81131_ar = t9360_g(t77452_g)
    t81132_ar = ((t8574_g))(t9550_g)
    t81133_ar = (((t8548_g))(t81132_ar))(t81131_ar)
    t81134_ar = (((t8548_g))(t81133_ar))(t81130_ar)
    t81135_ar = (((t8548_g))(t81134_ar))(t81128_ar)
    t81136_tp = (((t8548_g))(t81135_ar))(t81127_ar)
    t81137_tp = t5809_g("!P s:A->bool. FINITE s ==> FINITE {t | t SUBSET s /\\ P t}")
    t81138_ar = (t81137_tp, t81136_tp)
    t9927_g(t81138_ar)
end
# source sets.ml:3468:2088128
const t81139_g = let
    t81140_ar = ((t76218_g))(NIL)
    t81141_ar = (((t11270_g))(PCons(t11521_g, NIL)))(t77452_g)
    t81142_ar = t9360_g(t81141_ar)
    t81143_ar = t11320_g(PCons(t13768_g, NIL))
    t81144_ar = ((t8710_g))(t9046_g)
    t81145_ar = t8160_g(t81098_g)
    t81146_ar = (((t301_g))(t9046_g))(t81145_ar)
    t81147_ar = t9477_g(t81146_ar)
    t81148_ar = ((t11397_g))(PCons(t77627_g, NIL))
    t81149_ar = t5809_g("FINITE(s:(A->bool)->bool)")
    t81150_ar = t13728_g(t81149_ar)
    t81151_ar = (((t8548_g))(t9225_g))(t81150_ar)
    t81152_ar = (((t8548_g))(t81151_ar))(t81148_ar)
    t81153_ar = (((t8548_g))(t81152_ar))(t81147_ar)
    t81154_ar = (((t8548_g))(t81153_ar))(t81144_ar)
    t81155_ar = (((t8548_g))(t81154_ar))(t81143_ar)
    t81156_ar = (((t8548_g))(t81155_ar))(t81142_ar)
    t81157_tp = (((t8548_g))(t81156_ar))(t81140_ar)
    t81158_tp = t5809_g("!s:(A->bool)->bool.\n        FINITE(UNIONS s) <=> FINITE s /\\ (!t. t IN s ==> FINITE t)")
    t81159_ar = (t81158_tp, t81157_tp)
    t9927_g(t81159_ar)
end
# source sets.ml:3477:2088535
const t81160_g = let
    t81161_ar = ((t11330_g))(PCons(t78852_g, NIL))
    t81162_ar = t9360_g(t79326_g)
    t81163_c = ((t6377_g))(t76930_g)
    t81164_ar = PCons(t81163_c, PCons(t44515_g, NIL))
    t81165_ar = ((t11330_g))(t81164_ar)
    t81166_ar = t5809_g("CARD(s:A->bool) * n")
    t81167_ar = (((t9405_g))(t44077_g))(t81166_ar)
    t81168_ar = ((t11397_g))(PCons(t81139_g, PCons(t76162_g, PCons(t77660_g, PCons(t76930_g, NIL)))))
    t81169_ar = ((t8574_g))(t9550_g)
    t81170_ar = (((t8548_g))(t81169_ar))(t81168_ar)
    t81171_ar = (((t8548_g))(t81170_ar))(t81167_ar)
    t81172_ar = (((t8548_g))(t81171_ar))(t81165_ar)
    t81173_ar = (((t8548_g))(t81172_ar))(t81162_ar)
    t81174_tp = (((t8548_g))(t81173_ar))(t81161_ar)
    t81175_tp = t5809_g("!s (t:A->B->bool) m n.\n        (!x. x IN s ==> FINITE(t x) /\\ CARD(t x) <= n) /\\\n        FINITE s /\\ CARD s <= m\n        ==> FINITE(UNIONS {t x | x IN s}) /\\\n            CARD(UNIONS {t x | x IN s}) <= m * n")
    t81176_ar = (t81175_tp, t81174_tp)
    t9927_g(t81176_ar)
end
# source sets.ml:3489:2089057
const t81177_g = let
    t81178_ar = (((t8824_g))(t76218_g))(NIL)
    t81179_ar = t5809_g("s DELETE (a:A)")
    t81180_ar = ((t9224_g))(t81179_ar)
    t81181_c = (((t8824_g))(t76218_g))(NIL)
    t81182_c = PCons(t81181_c, NIL)
    t81183_ar = PCons(t8567_g, t81182_c)
    t81184_ar = t5809_g("(a:A) IN s")
    t81185_ar = t13728_g(t81184_ar)
    t81186_ar = t5809_g("s:A->bool")
    t81187_ar = ((t9222_g))(t81186_ar)
    t81188_c = ((t76218_g))(NIL)
    t81189_c = PCons(t81188_c, NIL)
    t81190_ar = PCons(t8567_g, t81189_c)
    t81191_ar = t11320_g(PCons(t76003_g, PCons(t76078_g, PCons(t76116_g, NIL))))
    t81192_ar = t11320_g(PCons(t76150_g, PCons(t76162_g, NIL)))
    t81193_ar = t11326_g(PCons(t76039_g, NIL))
    t81194_ar = t11320_g(PCons(t76390_g, NIL))
    t81195_ar = t9360_g(t76292_g)
    t81196_c = t5809_g("t:A->bool")
    t81197_c = PCons(t81196_c, NIL)
    t81198_c = t5809_g("a:A")
    t81199_ar = PCons(t81198_c, t81197_c)
    t81200_ar = t8592_g(t9222_g, t81199_ar)
    t81201_ar = t11320_g(PCons(t76700_g, PCons(t76304_g, PCons(t76976_g, NIL))))
    t81202_ar = (((t8548_g))(t81201_ar))(t81200_ar)
    t81203_ar = (((t8548_g))(t81202_ar))(t81195_ar)
    t81204_ar = (((t8548_g))(t81203_ar))(t81194_ar)
    t81205_ar = (((t8548_g))(t81204_ar))(t81193_ar)
    t81206_ar = (((t8548_g))(t81205_ar))(t81192_ar)
    t81207_ar = (((t8548_g))(t81206_ar))(t81191_ar)
    t81208_ar = (((t8548_g))(t81207_ar))(t9267_g)
    t81209_ar = (((t8549_g))(t81208_ar))(t81190_ar)
    t81210_ar = (((t8548_g))(t81209_ar))(t81187_ar)
    t81211_ar = (((t8548_g))(t81210_ar))(t81185_ar)
    t81212_ar = (((t8549_g))(t81211_ar))(t81183_ar)
    t81213_ar = (((t8548_g))(t81212_ar))(t9550_g)
    t81214_ar = (((t8548_g))(t81213_ar))(t9295_g)
    t81215_ar = (((t8548_g))(t81214_ar))(t81180_ar)
    t81216_tp = (((t8548_g))(t81215_ar))(t81178_ar)
    t81217_tp = t5809_g("{s:A->bool | s SUBSET {}} = {{}} /\\\n   (!a:A t. {s | s SUBSET (a INSERT t)} =\n            {s | s SUBSET t} UNION IMAGE (\\s. a INSERT s) {s | s SUBSET t})")
    t81218_ar = (t81217_tp, t81216_tp)
    t9927_g(t81218_ar)
end
# source sets.ml:3505:2089785
const t81219_g = let
    t81220_ar = ((t11397_g))(PCons(t81139_g, PCons(t76930_g, PCons(t77660_g, PCons(t76150_g, NIL)))))
    t81221_ar = ((t76218_g))(NIL)
    t81222_ar = t11320_g(PCons(t76194_g, NIL))
    t81223_c = (((t8548_g))(t81222_ar))(t81221_ar)
    t81224_ar = PCons(t81223_c, PCons(t8567_g, NIL))
    t81225_ar = t5809_g("s = UNIONS {{x | x IN s /\\ (f:A->B) x = y} |y| y IN IMAGE f s}")
    t81226_ar = (((t9575_g))(t81225_ar))(t8981_g)
    t81227_ar = t5809_g("~(p /\\ q) <=> p ==> ~q")
    t81228_c = ((t14044_g))(t81227_ar)
    t81229_c = PCons(t81228_c, NIL)
    t81230_c = PCons(t76056_g, t81229_c)
    t81231_ar = PCons(t13812_g, t81230_c)
    t81232_ar = t11320_g(t81231_ar)
    t81233_c = ((t6377_g))(t13768_g)
    t81234_ar = PCons(t81233_c, NIL)
    t81235_ar = t11311_g(t282_g, t81234_ar)
    t81236_ar = t11320_g(PCons(t11521_g, NIL))
    t81237_ar = ((t8574_g))(t9225_g)
    t81238_ar = (((t8548_g))(t81237_ar))(t81236_ar)
    t81239_ar = (((t8548_g))(t81238_ar))(t9020_g)
    t81240_ar = (((t8548_g))(t81239_ar))(t81235_ar)
    t81241_ar = (((t8548_g))(t81240_ar))(t81232_ar)
    t81242_ar = (((t8548_g))(t81241_ar))(t9020_g)
    t81243_ar = (((t8548_g))(t81242_ar))(t81226_ar)
    t81244_ar = (((t8549_g))(t81243_ar))(t81224_ar)
    t81245_tp = (((t8548_g))(t81244_ar))(t81220_ar)
    t81246_tp = t5809_g("!f:A->B s.\n        INFINITE s /\\ FINITE(IMAGE f s)\n        ==> ?a. a IN s /\\ INFINITE {x | x IN s /\\ f x = f a}")
    t81247_ar = (t81246_tp, t81245_tp)
    t9927_g(t81247_ar)
end
# source sets.ml:3517:2090378
const t81248_g = let
    t81249_ar = ((t11397_g))(PCons(t44246_g, NIL))
    t81250_ar = ((t11330_g))(PCons(t76316_g, PCons(t77583_g, PCons(t78794_g, NIL))))
    t81251_ar = t9360_g(t79726_g)
    t81252_ar = t5809_g("P /\\ x IN t <=> {x} SUBSET t /\\ P")
    t81253_c = t76249_g(t81252_ar)
    t81254_ar = PCons(t81253_c, NIL)
    t81255_ar = t11326_g(t81254_ar)
    t81256_ar = t11320_g(PCons(t76194_g, PCons(t76003_g, NIL)))
    t81257_ar = t5809_g("x:A")
    t81258_ar = ((t9222_g))(t81257_ar)
    t81259_ar = t11311_g(t282_g, PCons(t76039_g, NIL))
    t81260_ar = (((t8548_g))(t81259_ar))(t81258_ar)
    t81261_ar = (((t8548_g))(t81260_ar))(t9020_g)
    t81262_ar = (((t8548_g))(t81261_ar))(t81256_ar)
    t81263_ar = (((t8548_g))(t81262_ar))(t81255_ar)
    t81264_ar = (((t8548_g))(t81263_ar))(t81251_ar)
    t81265_ar = (((t8548_g))(t81264_ar))(t81250_ar)
    t81266_c = (((t8548_g))(t81265_ar))(t81249_ar)
    t81267_c = PCons(t81266_c, NIL)
    t81268_ar = t11388_g(PCons(t78852_g, NIL))
    t81269_ar = ((t11397_g))(PCons(t81139_g, PCons(t76162_g, NIL)))
    t81270_c = (((t8548_g))(t81269_ar))(t81268_ar)
    t81271_ar = PCons(t81270_c, t81267_c)
    t81272_ar = t5809_g("UNIONS {t:A->bool | t SUBSET s /\\ t HAS_SIZE n}")
    t81273_ar = ((t9224_g))(t81272_ar)
    t81274_ar = t9360_g(t77452_g)
    t81275_c = ((t11330_g))(NIL)
    t81276_c = PCons(t81275_c, NIL)
    t81277_ar = PCons(t8567_g, t81276_c)
    t81278_ar = t5809_g("FINITE(s:A->bool)")
    t81279_ar = (((t9575_g))(t81278_ar))(t9046_g)
    t81280_ar = (((t8548_g))(t9020_g))(t81279_ar)
    t81281_ar = (((t8549_g))(t81280_ar))(t81277_ar)
    t81282_ar = (((t8548_g))(t81281_ar))(t81274_ar)
    t81283_ar = (((t8548_g))(t81282_ar))(t81273_ar)
    t81284_ar = (((t8548_g))(t81283_ar))(t9267_g)
    t81285_c = (((t8549_g))(t81284_ar))(t81271_ar)
    t81286_c = PCons(t81285_c, NIL)
    t81287_ar = ((t11397_g))(PCons(t77516_g, PCons(t81098_g, NIL)))
    t81288_ar = t5809_g("{x | P x /\\ Q x} = {x | x IN {y | P y} /\\ Q x}")
    t81289_c = t76249_g(t81288_ar)
    t81290_ar = PCons(t81289_c, NIL)
    t81291_ar = t11326_g(t81290_ar)
    t81292_c = (((t8548_g))(t81291_ar))(t81287_ar)
    t81293_ar = PCons(t81292_c, t81286_c)
    t81294_ar = ((t11330_g))(NIL)
    t81295_ar = t5809_g("FINITE(s:A->bool)")
    t81296_ar = t13728_g(t81295_ar)
    t81297_ar = (((t8548_g))(t81296_ar))(t81294_ar)
    t81298_c = (((t8549_g))(t81297_ar))(t81293_ar)
    t81299_c = PCons(t81298_c, NIL)
    t81300_ar = t11320_g(PCons(t76976_g, PCons(t77583_g, NIL)))
    t81301_ar = t5809_g("t SUBSET s /\\ t = {} <=> t = {}")
    t81302_c = t76249_g(t81301_ar)
    t81303_c = PCons(t81302_c, NIL)
    t81304_ar = PCons(t78858_g, t81303_c)
    t81305_ar = t11320_g(t81304_ar)
    t81306_c = (((t8548_g))(t81305_ar))(t81300_ar)
    t81307_ar = PCons(t81306_c, t81299_c)
    t81308_ar = ((t11330_g))(NIL)
    t81309_ar = t5809_g("n = 0")
    t81310_ar = t13728_g(t81309_ar)
    t81311_ar = ((t8574_g))(t9225_g)
    t81312_ar = (((t8548_g))(t81311_ar))(t81310_ar)
    t81313_ar = (((t8548_g))(t81312_ar))(t81308_ar)
    t81314_tp = (((t8549_g))(t81313_ar))(t81307_ar)
    t81315_tp = t5809_g("!(s:A->bool) n.\n        FINITE {t | t SUBSET s /\\ t HAS_SIZE n} <=>\n        FINITE s \\/ n = 0")
    t81316_ar = (t81315_tp, t81314_tp)
    t9927_g(t81316_ar)
end
# source sets.ml:3541:2091591
const t81317_g = let
    t81318_ar = ((t11330_g))(NIL)
    t81319_ar = t5809_g("(f:A->B) x = k x")
    t81320_ar = t13728_g(t81319_ar)
    t81321_c = ((t6377_g))(t11499_g)
    t81322_ar = PCons(t81321_c, PCons(t11605_g, PCons(t11624_g, NIL)))
    t81323_ar = t11320_g(t81322_ar)
    t81324_ar = t11320_g(PCons(t76116_g, PCons(t76003_g, PCons(t41022_g, NIL))))
    t81325_ar = t5809_g("x:A")
    t81326_ar = ((t9222_g))(t81325_ar)
    t81327_ar = t11320_g(PCons(t13527_g, NIL))
    t81328_ar = (((t8824_g))(t76218_g))(NIL)
    t81329_ar = t11320_g(PCons(t76039_g, PCons(t76150_g, PCons(t76003_g, PCons(t80143_g, NIL)))))
    t81330_c = (((t8548_g))(t81329_ar))(t81328_ar)
    t81331_c = PCons(t81330_c, NIL)
    t81332_ar = PCons(t8567_g, t81331_c)
    t81333_ar = ((t11397_g))(PCons(t77660_g, NIL))
    t81334_ar = t5809_g("IMAGE (\\x. x,(f:A->B) x) {x | ~(f x = k x)}")
    t81335_ar = ((t9224_g))(t81334_ar)
    t81336_ar = t11320_g(PCons(t76116_g, PCons(t76003_g, NIL)))
    t81337_ar = t5809_g("f:A->B")
    t81338_ar = ((t9222_g))(t81337_ar)
    t81339_ar = t11320_g(PCons(t76162_g, NIL))
    t81340_ar = t11311_g(t282_g, PCons(t76039_g, NIL))
    t81341_ar = ((t11397_g))(PCons(t81098_g, PCons(t80155_g, PCons(t77660_g, NIL))))
    t81342_ar = t5809_g("IMAGE (\\u:(A#B)->bool x. if ?y. (x,y) IN u then @y. (x,y) IN u else k x)\n          {u | u SUBSET (s CROSS t)}")
    t81343_ar = ((t9224_g))(t81342_ar)
    t81344_ar = t9360_g(t77452_g)
    t81345_ar = ((t8574_g))(t9550_g)
    t81346_ar = (((t8548_g))(t81345_ar))(t81344_ar)
    t81347_ar = (((t8548_g))(t81346_ar))(t81343_ar)
    t81348_ar = (((t8548_g))(t81347_ar))(t81341_ar)
    t81349_ar = (((t8548_g))(t81348_ar))(t81340_ar)
    t81350_ar = (((t8548_g))(t81349_ar))(t81339_ar)
    t81351_ar = (((t8548_g))(t81350_ar))(t81338_ar)
    t81352_ar = (((t8548_g))(t81351_ar))(t9550_g)
    t81353_ar = (((t8548_g))(t81352_ar))(t81336_ar)
    t81354_ar = (((t8548_g))(t81353_ar))(t81335_ar)
    t81355_ar = (((t8548_g))(t81354_ar))(t81333_ar)
    t81356_ar = (((t8548_g))(t81355_ar))(t9267_g)
    t81357_ar = (((t8549_g))(t81356_ar))(t81332_ar)
    t81358_ar = (((t8548_g))(t81357_ar))(t81327_ar)
    t81359_ar = (((t8548_g))(t81358_ar))(t81326_ar)
    t81360_ar = (((t8548_g))(t81359_ar))(t81324_ar)
    t81361_ar = (((t8548_g))(t81360_ar))(t81323_ar)
    t81362_ar = (((t8548_g))(t81361_ar))(t81320_ar)
    t81363_tp = (((t8548_g))(t81362_ar))(t81318_ar)
    t81364_tp = t5809_g("!s:A->bool t:B->bool k.\n        FINITE s /\\ FINITE t\n        ==> FINITE {f | IMAGE f s SUBSET t /\\ {x | ~(f x = k x)} SUBSET s}")
    t81365_ar = (t81364_tp, t81363_tp)
    t9927_g(t81365_ar)
end
# source sets.ml:3563:2092614
const t81366_g = let
    t81367_ar = t17435_g(NIL)
    t81368_ar = t11320_g(PCons(t76039_g, PCons(t80491_g, PCons(t76003_g, PCons(t76082_g, PCons(t76156_g, PCons(t80377_g, PCons(t76003_g, NIL))))))))
    t81369_c = (((t8548_g))(t81368_ar))(t81367_ar)
    t81370_c = PCons(t81369_c, NIL)
    t81371_ar = ((t11397_g))(PCons(t81139_g, PCons(t77660_g, PCons(t76150_g, NIL))))
    t81372_ar = t9360_g(t81026_g)
    t81373_c = (((t8548_g))(t81372_ar))(t81371_ar)
    t81374_ar = PCons(t81373_c, t81370_c)
    t81375_ar = t5809_g("{f:K->A | (!i. i IN k ==> f i IN UNIONS(IMAGE s k)) /\\\n                        (!i. ~(i IN k) ==> f i = ARB)}")
    t81376_ar = ((t9224_g))(t81375_ar)
    t81377_ar = t9360_g(t77452_g)
    t81378_ar = ((t8574_g))(t9550_g)
    t81379_ar = (((t8548_g))(t81378_ar))(t81377_ar)
    t81380_ar = (((t8548_g))(t81379_ar))(t81376_ar)
    t81381_ar = (((t8548_g))(t81380_ar))(t9267_g)
    t81382_tp = (((t8549_g))(t81381_ar))(t81374_ar)
    t81383_tp = t5809_g("!(k:K->bool) (s:K->A->bool).\n        FINITE k /\\ (!i. i IN k ==> FINITE(s i))\n        ==> FINITE(cartesian_product k s)")
    t81384_ar = (t81383_tp, t81382_tp)
    t9927_g(t81384_ar)
end
# source sets.ml:3581:2093484
const t81385_g = let
    t81386_ar = ((t76218_g))(NIL)
    t81387_ar = t11320_g(PCons(t43984_g, NIL))
    t81388_tp = (((t8548_g))(t81387_ar))(t81386_ar)
    t81389_tp = t5809_g("{i | i < 0} = {} /\\\n   (!k. {i | i < SUC k} = k INSERT {i | i < k})")
    t81390_ar = (t81389_tp, t81388_tp)
    t9927_g(t81390_ar)
end
# source sets.ml:3586:2093624
const t81391_g = let
    t81392_ar = ((t11397_g))(PCons(t81385_g, PCons(t77448_g, PCons(t78651_g, PCons(t77562_g, PCons(t76003_g, PCons(t44032_g, NIL)))))))
    t81393_ar = t11320_g(PCons(t78852_g, NIL))
    t81394_ar = (((t8548_g))(t81393_ar))(t43188_g)
    t81395_tp = (((t8548_g))(t81394_ar))(t81392_ar)
    t81396_tp = t5809_g("!n. {m | m < n} HAS_SIZE n")
    t81397_ar = (t81396_tp, t81395_tp)
    t9927_g(t81397_ar)
end
# source sets.ml:3592:2093850
const t81398_g = let
    t81399_c = (((t11270_g))(PCons(t78852_g, NIL)))(t81391_g)
    t81400_ar = PCons(t81399_c, NIL)
    t81401_tp = t11320_g(t81400_ar)
    t81402_tp = t5809_g("!n. CARD {m | m < n} = n")
    t81403_ar = (t81402_tp, t81401_tp)
    t9927_g(t81403_ar)
end
# source sets.ml:3596:2093968
const t81404_g = let
    t81405_c = (((t11270_g))(PCons(t78852_g, NIL)))(t81391_g)
    t81406_ar = PCons(t81405_c, NIL)
    t81407_tp = t11320_g(t81406_ar)
    t81408_tp = t5809_g("!n:num. FINITE {m | m < n}")
    t81409_ar = (t81408_tp, t81407_tp)
    t9927_g(t81409_ar)
end
# source sets.ml:3600:2094090
const t81410_g = let
    t81411_ar = ((t76218_g))(NIL)
    t81412_ar = t11320_g(PCons(t43982_g, NIL))
    t81413_tp = (((t8548_g))(t81412_ar))(t81411_ar)
    t81414_tp = t5809_g("{i | i <= 0} = {0} /\\\n   (!k. {i | i <= SUC k} = SUC k INSERT {i | i <= k})")
    t81415_ar = (t81414_tp, t81413_tp)
    t9927_g(t81415_ar)
end
# source sets.ml:3605:2094238
const t81416_g = let
    t81417_c = ((t6377_g))(t44000_g)
    t81418_ar = PCons(t81417_c, PCons(t81391_g, PCons(t43813_g, NIL)))
    t81419_tp = t11320_g(t81418_ar)
    t81420_tp = t5809_g("!n. {m | m <= n} HAS_SIZE (n + 1)")
    t81421_ar = (t81420_tp, t81419_tp)
    t9927_g(t81421_ar)
end
# source sets.ml:3609:2094368
const t81422_g = let
    t81423_c = (((t11270_g))(PCons(t78852_g, NIL)))(t81416_g)
    t81424_ar = PCons(t81423_c, NIL)
    t81425_tp = t11320_g(t81424_ar)
    t81426_tp = t5809_g("!n. FINITE {m | m <= n}")
    t81427_ar = (t81426_tp, t81425_tp)
    t9927_g(t81427_ar)
end
# source sets.ml:3613:2094487
const t81428_g = let
    t81429_c = (((t11270_g))(PCons(t78852_g, NIL)))(t81416_g)
    t81430_ar = PCons(t81429_c, NIL)
    t81431_tp = t11320_g(t81430_ar)
    t81432_tp = t5809_g("!n. CARD {m | m <= n} = n + 1")
    t81433_ar = (t81432_tp, t81431_tp)
    t9927_g(t81433_ar)
end
# source sets.ml:3617:2094610
const t81434_g = let
    t81435_ar = ((t11397_g))(PCons(t76039_g, PCons(t76003_g, NIL)))
    t81436_ar = t11320_g(PCons(t81422_g, NIL))
    t81437_ar = t5809_g("{m:num | m <= n}")
    t81438_ar = ((t9224_g))(t81437_ar)
    t81439_ar = t9360_g(t77452_g)
    t81440_ar = t5809_g("n:num")
    t81441_ar = ((t9223_g))(t81440_ar)
    t81442_ar = t9477_g(t81441_ar)
    t81443_ar = (((t8548_g))(t81442_ar))(t81439_ar)
    t81444_ar = (((t8548_g))(t81443_ar))(t81438_ar)
    t81445_ar = (((t8548_g))(t81444_ar))(t81436_ar)
    t81446_c = (((t8548_g))(t81445_ar))(t81435_ar)
    t81447_c = PCons(t81446_c, NIL)
    t81448_ar = ((t40967_g))(PCons(t44109_g, PCons(t44077_g, NIL)))
    t81449_ar = t11320_g(PCons(t76098_g, PCons(t76070_g, NIL)))
    t81450_ar = t9360_g(t77233_g)
    t81451_tp = t5809_g("s:num->bool")
    t81452_tp = t5809_g("s:num->bool")
    t81453_ar = (t81452_tp, t81451_tp)
    t81454_ar = ((t9106_g))(t81453_ar)
    t81455_ar = (((t8548_g))(t81454_ar))(t81450_ar)
    t81456_ar = (((t8548_g))(t81455_ar))(t81449_ar)
    t81457_c = (((t8548_g))(t81456_ar))(t81448_ar)
    t81458_ar = PCons(t81457_c, t81447_c)
    t81459_ar = (((t8548_g))(t9225_g))(t9062_g)
    t81460_tp = (((t8549_g))(t81459_ar))(t81458_ar)
    t81461_tp = t5809_g("!s:num->bool. FINITE s <=> ?a. !x. x IN s ==> x <= a")
    t81462_ar = (t81461_tp, t81460_tp)
    t9927_g(t81462_ar)
end
# source sets.ml:3627:2095075
const t81463_g = let
    t81464_tp = t17435_g(PCons(t81434_g, PCons(t43984_g, PCons(t44202_g, NIL))))
    t81465_tp = t5809_g("!s:num->bool. FINITE(s) ==> ?a. ~(a IN s)")
    t81466_ar = (t81465_tp, t81464_tp)
    t9927_g(t81466_ar)
end
# source sets.ml:3631:2095191
const t81467_g = let
    t81468_ar = t17435_g(PCons(t44179_g, PCons(t44225_g, PCons(t43994_g, NIL))))
    t81469_ar = t11320_g(PCons(t76056_g, PCons(t81434_g, NIL)))
    t81470_ar = (((t8548_g))(t9225_g))(t81469_ar)
    t81471_tp = (((t8548_g))(t81470_ar))(t81468_ar)
    t81472_tp = t5809_g("!s:num->bool. INFINITE s <=> !N. ?n. N <= n /\\ n IN s")
    t81473_ar = (t81472_tp, t81471_tp)
    t9927_g(t81473_ar)
end
# source sets.ml:3636:2095378
const t81474_g = let
    t81475_ar = t17435_g(PCons(t81463_g, PCons(t76074_g, NIL)))
    t81476_ar = t11320_g(PCons(t76056_g, NIL))
    t81477_tp = (((t8548_g))(t81476_ar))(t81475_ar)
    t81478_tp = t5809_g("INFINITE(:num)")
    t81479_ar = (t81478_tp, t81477_tp)
    t9927_g(t81479_ar)
end
# source sets.ml:3644:2095734
const t81480_g = let
    t81481_ar = t17435_g(PCons(t57635_g, NIL))
    t81482_ar = t11320_g(PCons(t75995_g, PCons(t76074_g, PCons(t76116_g, NIL))))
    t81483_ar = t9360_g(t11536_g)
    t81484_ar = t8160_g(t77660_g)
    t81485_ar = t5809_g("LENGTH:string->num")
    t81486_ar = ((t6857_g))(t81485_ar)
    t81487_ar = (((t301_g))(t9046_g))(t81486_ar)
    t81488_ar = (((t301_g))(t81487_ar))(t81484_ar)
    t81489_ar = t9477_g(t81488_ar)
    t81490_ar = t11320_g(PCons(t76056_g, PCons(t13768_g, NIL)))
    t81491_ar = ((t9046_g))(t81474_g)
    t81492_ar = (((t8548_g))(t81491_ar))(t81490_ar)
    t81493_ar = (((t8548_g))(t81492_ar))(t81489_ar)
    t81494_ar = (((t8548_g))(t81493_ar))(t81483_ar)
    t81495_ar = (((t8548_g))(t81494_ar))(t8963_g)
    t81496_ar = (((t8548_g))(t81495_ar))(t81482_ar)
    t81497_tp = (((t8548_g))(t81496_ar))(t81481_ar)
    t81498_tp = t5809_g("INFINITE(:string)")
    t81499_ar = (t81498_tp, t81497_tp)
    t9927_g(t81499_ar)
end
# source sets.ml:3655:2096299
const t81500_g = let
    t81501_ar = ((t11330_g))(PCons(t76968_g, PCons(t77448_g, NIL)))
    t81502_ar = t5809_g("b:real <= a")
    t81503_ar = t13728_g(t81502_ar)
    t81504_ar = t5809_g("{x | p x \\/ q x} = {x | p x} UNION {x | q x}")
    t81505_c = t76249_g(t81504_ar)
    t81506_c = PCons(t81505_c, NIL)
    t81507_ar = PCons(t77539_g, t81506_c)
    t81508_ar = ((t11330_g))(t81507_ar)
    t81509_ar = t5809_g("~(b:real = a) ==>\n        (a <= x /\\ x <= b <=> (a < x /\\ x < b) \\/ ~(b <= a) /\\ x = a \\/\n        ~(b <= a) /\\ x = b)")
    t81510_c = ((t69264_g))(t81509_ar)
    t81511_ar = PCons(t81510_c, NIL)
    t81512_ar = ((t11397_g))(t81511_ar)
    t81513_ar = ((t11397_g))(PCons(t63049_g, PCons(t63048_g, PCons(t76976_g, PCons(t77583_g, NIL)))))
    t81514_ar = t5809_g("b:real = a")
    t81515_ar = t13728_g(t81514_ar)
    t81516_ar = (((t8548_g))(t81515_ar))(t81513_ar)
    t81517_c = (((t8548_g))(t81516_ar))(t81512_ar)
    t81518_c = PCons(t81517_c, NIL)
    t81519_ar = t5809_g("a:real < x /\\ x <= b <=> (a < x /\\ x < b) \\/ ~(b <= a) /\\ x = b")
    t81520_c = ((t69264_g))(t81519_ar)
    t81521_ar = PCons(t81520_c, NIL)
    t81522_c = t11320_g(t81521_ar)
    t81523_c = PCons(t81522_c, t81518_c)
    t81524_ar = t5809_g("a:real <= x /\\ x < b <=> (a < x /\\ x < b) \\/ ~(b <= a) /\\ x = a")
    t81525_c = ((t69264_g))(t81524_ar)
    t81526_ar = PCons(t81525_c, NIL)
    t81527_c = t11320_g(t81526_ar)
    t81528_c = PCons(t81527_c, t81523_c)
    t81529_ar = ((t11330_g))(PCons(t76039_g, PCons(t76003_g, NIL)))
    t81530_ar = (((t11270_g))(PCons(t11517_g, NIL)))(t77452_g)
    t81531_ar = t8160_g(t81530_ar)
    t81532_ar = t5809_g("{x:real | b - &1 < x /\\ x < b}")
    t81533_ar = ((t6794_g))(t81532_ar)
    t81534_ar = (((t301_g))(t9046_g))(t81533_ar)
    t81535_ar = (((t301_g))(t81534_ar))(t81531_ar)
    t81536_ar = t9477_g(t81535_ar)
    t81537_ar = (((t8548_g))(t81536_ar))(t81529_ar)
    t81538_c = (((t8548_g))(t81537_ar))(t69281_g)
    t81539_c = PCons(t81538_c, t81528_c)
    t81540_ar = ((t11330_g))(PCons(t76039_g, PCons(t76003_g, NIL)))
    t81541_ar = (((t11270_g))(PCons(t11517_g, NIL)))(t77452_g)
    t81542_ar = t8160_g(t81541_ar)
    t81543_ar = t5809_g("{x:real | b - &1 < x /\\ x < b}")
    t81544_ar = ((t6794_g))(t81543_ar)
    t81545_ar = (((t301_g))(t9046_g))(t81544_ar)
    t81546_ar = (((t301_g))(t81545_ar))(t81542_ar)
    t81547_ar = t9477_g(t81546_ar)
    t81548_ar = (((t8548_g))(t81547_ar))(t81540_ar)
    t81549_c = (((t8548_g))(t81548_ar))(t69281_g)
    t81550_c = PCons(t81549_c, t81539_c)
    t81551_ar = ((t11330_g))(PCons(t76039_g, PCons(t76003_g, NIL)))
    t81552_ar = (((t11270_g))(PCons(t11517_g, NIL)))(t77452_g)
    t81553_ar = t8160_g(t81552_ar)
    t81554_ar = t5809_g("{x:real | a < x /\\ x < a + &1}")
    t81555_ar = ((t6794_g))(t81554_ar)
    t81556_ar = (((t301_g))(t9046_g))(t81555_ar)
    t81557_ar = (((t301_g))(t81556_ar))(t81553_ar)
    t81558_ar = t9477_g(t81557_ar)
    t81559_ar = (((t8548_g))(t81558_ar))(t81551_ar)
    t81560_c = (((t8548_g))(t81559_ar))(t69281_g)
    t81561_c = PCons(t81560_c, t81550_c)
    t81562_ar = ((t11330_g))(PCons(t76039_g, PCons(t76003_g, NIL)))
    t81563_ar = (((t11270_g))(PCons(t11517_g, NIL)))(t77452_g)
    t81564_ar = t8160_g(t81563_ar)
    t81565_ar = t5809_g("{x:real | a < x /\\ x < a + &1}")
    t81566_ar = ((t6794_g))(t81565_ar)
    t81567_ar = (((t301_g))(t9046_g))(t81566_ar)
    t81568_ar = (((t301_g))(t81567_ar))(t81564_ar)
    t81569_ar = t9477_g(t81568_ar)
    t81570_ar = (((t8548_g))(t81569_ar))(t81562_ar)
    t81571_c = (((t8548_g))(t81570_ar))(t69281_g)
    t81572_ar = PCons(t81571_c, t81561_c)
    t81573_ar = ((t8574_g))(t9225_g)
    t81574_ar = ((t8574_g))(t9267_g)
    t81575_ar = ((t11330_g))(NIL)
    t81576_ar = t5809_g("a < b ==> (a + (b - a) / (&n + &2) = a + (b - a) / (&m + &2) <=>\n                 &n:real = &m)")
    t81577_c = ((t69423_g))(t81576_ar)
    t81578_c = PCons(t81577_c, NIL)
    t81579_ar = PCons(t63056_g, t81578_c)
    t81580_ar = ((t11397_g))(t81579_ar)
    t81581_ar = t9360_g(t77718_g)
    t81582_ar = ((t8871_g))(t6323_g)
    t81583_ar = t9360_g(t11536_g)
    t81584_ar = t11320_g(PCons(t76056_g, NIL))
    t81585_ar = ((t9046_g))(t81474_g)
    t81586_ar = t5809_g("&0:real < &n + &1")
    t81587_c = ((t69264_g))(t81586_ar)
    t81588_c = PCons(t81587_c, NIL)
    t81589_c = PCons(t65430_g, t81588_c)
    t81590_ar = PCons(t64378_g, t81589_c)
    t81591_ar = ((t11397_g))(t81590_ar)
    t81592_ar = t5809_g("x:real < x * (n + &2) <=> &0 < x * (n + &1)")
    t81593_c = ((t69264_g))(t81592_ar)
    t81594_ar = PCons(t81593_c, NIL)
    t81595_ar = t11320_g(t81594_ar)
    t81596_ar = t5809_g("&0:real < &n + &2")
    t81597_c = ((t69264_g))(t81596_ar)
    t81598_c = PCons(t81597_c, NIL)
    t81599_c = PCons(t13766_g, t81598_c)
    t81600_c = PCons(t66404_g, t81599_c)
    t81601_c = PCons(t64378_g, t81600_c)
    t81602_ar = PCons(t66910_g, t81601_c)
    t81603_ar = ((t11397_g))(t81602_ar)
    t81604_ar = t5809_g("a + x / y < b <=> x / y < b - a")
    t81605_c = ((t69264_g))(t81604_ar)
    t81606_c = PCons(t81605_c, NIL)
    t81607_ar = PCons(t65569_g, t81606_c)
    t81608_ar = t11388_g(t81607_ar)
    t81609_ar = t11320_g(PCons(t76039_g, PCons(t76150_g, PCons(t76074_g, PCons(t76003_g, NIL)))))
    t81610_ar = t5809_g("IMAGE (\\n. a + (b - a) / (&n + &2)) (:num)")
    t81611_ar = ((t6794_g))(t81610_ar)
    t81612_ar = (((t301_g))(t9046_g))(t81611_ar)
    t81613_ar = t9477_g(t81612_ar)
    t81614_ar = (((t11270_g))(PCons(t11517_g, NIL)))(t77452_g)
    t81615_ar = t8160_g(t81614_ar)
    t81616_ar = (((t301_g))(t9046_g))(t81615_ar)
    t81617_ar = t9477_g(t81616_ar)
    t81618_ar = t11320_g(PCons(t76968_g, PCons(t77448_g, NIL)))
    t81619_ar = t5809_g("~(a:real < b) ==> ~(a < x /\\ x < b)")
    t81620_c = ((t69264_g))(t81619_ar)
    t81621_ar = PCons(t81620_c, NIL)
    t81622_ar = ((t11397_g))(t81621_ar)
    t81623_ar = t5809_g("a:real < b")
    t81624_ar = t13728_g(t81623_ar)
    t81625_c = ((t6377_g))(t64388_g)
    t81626_ar = PCons(t81625_c, NIL)
    t81627_ar = t11320_g(t81626_ar)
    t81628_ar = ((t8574_g))(t9225_g)
    t81629_ar = (((t8548_g))(t81628_ar))(t81627_ar)
    t81630_ar = (((t8548_g))(t81629_ar))(t81624_ar)
    t81631_ar = (((t8548_g))(t81630_ar))(t81622_ar)
    t81632_ar = (((t8548_g))(t81631_ar))(t81618_ar)
    t81633_ar = (((t8548_g))(t81632_ar))(t81617_ar)
    t81634_ar = (((t8548_g))(t81633_ar))(t81613_ar)
    t81635_ar = (((t8548_g))(t81634_ar))(t81609_ar)
    t81636_ar = (((t8548_g))(t81635_ar))(t81608_ar)
    t81637_ar = (((t8548_g))(t81636_ar))(t81603_ar)
    t81638_ar = (((t8548_g))(t81637_ar))(t81595_ar)
    t81639_ar = (((t8548_g))(t81638_ar))(t81591_ar)
    t81640_ar = (((t8548_g))(t81639_ar))(t81585_ar)
    t81641_ar = (((t8548_g))(t81640_ar))(t81584_ar)
    t81642_ar = (((t8548_g))(t81641_ar))(t81583_ar)
    t81643_ar = (((t8548_g))(t81642_ar))(t8963_g)
    t81644_ar = (((t8548_g))(t81643_ar))(t81582_ar)
    t81645_ar = (((t8548_g))(t81644_ar))(t81581_ar)
    t81646_c = (((t8548_g))(t81645_ar))(t81580_ar)
    t81647_ar = PCons(t81646_c, PCons(t8567_g, NIL))
    t81648_ar = t5809_g("!a b. FINITE {x:real | a < x /\\ x < b} <=> b <= a")
    t81649_ar = (((t9575_g))(t81648_ar))(t8694_g)
    t81650_ar = (((t8549_g))(t81649_ar))(t81647_ar)
    t81651_ar = (((t8548_g))(t81650_ar))(t81575_ar)
    t81652_ar = (((t8548_g))(t81651_ar))(t81574_ar)
    t81653_ar = (((t8548_g))(t81652_ar))(t81573_ar)
    t81654_ar = (((t8549_g))(t81653_ar))(t81572_ar)
    t81655_ar = (((t8548_g))(t81654_ar))(t81508_ar)
    t81656_ar = (((t8548_g))(t81655_ar))(t81503_ar)
    t81657_tp = (((t8548_g))(t81656_ar))(t81501_ar)
    t81658_tp = t5809_g("(!a. ~FINITE {x:real | a < x}) /\\\n   (!a. ~FINITE {x:real | a <= x}) /\\\n   (!b. ~FINITE {x:real | x < b}) /\\\n   (!b. ~FINITE {x:real | x <= b}) /\\\n   (!a b. FINITE {x:real | a < x /\\ x < b} <=> b <= a) /\\\n   (!a b. FINITE {x:real | a <= x /\\ x < b} <=> b <= a) /\\\n   (!a b. FINITE {x:real | a < x /\\ x <= b} <=> b <= a) /\\\n   (!a b. FINITE {x:real | a <= x /\\ x <= b} <=> b <= a)")
    t81659_ar = (t81658_tp, t81657_tp)
    t9927_g(t81659_ar)
end
# source sets.ml:3713:2099408
const t81660_g = let
    t81661_ar = t11320_g(PCons(t81500_g, PCons(t76308_g, NIL)))
    t81662_ar = (((t11270_g))(PCons(t11517_g, NIL)))(t77452_g)
    t81663_ar = t8160_g(t81662_ar)
    t81664_ar = t5809_g("{x:real | &0 <= x}")
    t81665_ar = ((t6794_g))(t81664_ar)
    t81666_ar = (((t301_g))(t9046_g))(t81665_ar)
    t81667_ar = (((t301_g))(t81666_ar))(t81663_ar)
    t81668_ar = t9477_g(t81667_ar)
    t81669_ar = t11320_g(PCons(t76056_g, NIL))
    t81670_ar = (((t8548_g))(t81669_ar))(t81668_ar)
    t81671_tp = (((t8548_g))(t81670_ar))(t81661_ar)
    t81672_tp = t5809_g("INFINITE(:real)")
    t81673_ar = (t81672_tp, t81671_tp)
    t9927_g(t81673_ar)
end
# source sets.ml:3724:2099889
const t81674_g = let
    t81675_ar = ((t40975_g))(PCons(t44032_g, PCons(t76104_g, NIL)))
    t81676_ar = ((t11397_g))(NIL)
    t81677_ar = t5809_g("a:A = x")
    t81678_ar = t13728_g(t81677_ar)
    t81679_ar = ((t6261_g))(t14100_g)
    t81680_ar = ((t8871_g))(t81679_ar)
    t81681_ar = ((t11330_g))(PCons(t76104_g, NIL))
    t81682_ar = t5809_g("x:A")
    t81683_ar = ((t6794_g))(t81682_ar)
    t81684_ar = (((t301_g))(t9046_g))(t81683_ar)
    t81685_ar = t9571_g(t81684_ar)
    t81686_ar = ((t11330_g))(NIL)
    t81687_ar = t5809_g("x:A")
    t81688_ar = ((t9222_g))(t81687_ar)
    t81689_ar = ((t17434_g))(PCons(t76104_g, NIL))
    t81690_ar = t11320_g(NIL)
    t81691_ar = (((t8548_g))(t9225_g))(t81690_ar)
    t81692_ar = (((t8548_g))(t81691_ar))(t14101_g)
    t81693_c = (((t8548_g))(t81692_ar))(t81689_ar)
    t81694_ar = PCons(t81693_c, PCons(t8567_g, NIL))
    t81695_ar = t5809_g("\\m:num. if m < n then f(m) else a:A")
    t81696_ar = ((t9224_g))(t81695_ar)
    t81697_ar = t5809_g("f:num->A")
    t81698_ar = (((t9480_g))(t81697_ar))(t9517_g)
    t81699_ar = t9477_g(t81698_ar)
    t81700_ar = ((t11330_g))(NIL)
    t81701_ar = t5809_g("s DELETE (a:A)")
    t81702_ar = ((t6794_g))(t81701_ar)
    t81703_ar = (((t301_g))(t9046_g))(t81702_ar)
    t81704_ar = t9571_g(t81703_ar)
    t81705_ar = ((t11330_g))(NIL)
    t81706_ar = t5809_g("a:A")
    t81707_ar = ((t6794_g))(t81706_ar)
    t81708_ar = (((t301_g))(t9046_g))(t81707_ar)
    t81709_ar = t5809_g("a:A")
    t81710_ar = ((t9223_g))(t81709_ar)
    t81711_ar = (((t9434_g))(t81710_ar))(t81708_ar)
    t81712_ar = t9477_g(t81711_ar)
    t81713_ar = t11320_g(PCons(t13844_g, NIL))
    t81714_ar = t11320_g(PCons(t75995_g, PCons(t76070_g, NIL)))
    t81715_ar = t5809_g("s:A->bool")
    t81716_ar = ((t9222_g))(t81715_ar)
    t81717_ar = t11388_g(PCons(t78858_g, PCons(t78894_g, PCons(t43984_g, PCons(t76070_g, NIL)))))
    t81718_ar = t11326_g(PCons(t11663_g, NIL))
    t81719_ar = (((t8548_g))(t81718_ar))(t43188_g)
    t81720_ar = (((t8548_g))(t81719_ar))(t81717_ar)
    t81721_ar = (((t8548_g))(t81720_ar))(t81716_ar)
    t81722_ar = (((t8548_g))(t81721_ar))(t81714_ar)
    t81723_ar = (((t8548_g))(t81722_ar))(t81713_ar)
    t81724_ar = (((t8548_g))(t81723_ar))(t81712_ar)
    t81725_ar = (((t8548_g))(t81724_ar))(t81705_ar)
    t81726_ar = (((t8548_g))(t81725_ar))(t9020_g)
    t81727_ar = (((t8548_g))(t81726_ar))(t81704_ar)
    t81728_ar = (((t8548_g))(t81727_ar))(t81700_ar)
    t81729_ar = (((t8548_g))(t81728_ar))(t81699_ar)
    t81730_ar = (((t8548_g))(t81729_ar))(t81696_ar)
    t81731_ar = (((t8548_g))(t81730_ar))(t9267_g)
    t81732_ar = (((t8549_g))(t81731_ar))(t81694_ar)
    t81733_ar = (((t8548_g))(t81732_ar))(t81688_ar)
    t81734_ar = (((t8548_g))(t81733_ar))(t9020_g)
    t81735_ar = (((t8548_g))(t81734_ar))(t81686_ar)
    t81736_ar = (((t8548_g))(t81735_ar))(t81685_ar)
    t81737_ar = (((t8548_g))(t81736_ar))(t81681_ar)
    t81738_ar = (((t8548_g))(t81737_ar))(t81680_ar)
    t81739_ar = (((t8548_g))(t81738_ar))(t81678_ar)
    t81740_ar = (((t8548_g))(t81739_ar))(t81676_ar)
    t81741_tp = (((t8548_g))(t81740_ar))(t81675_ar)
    t81742_tp = t5809_g("!s n. s HAS_SIZE n\n         ==> ?f:num->A. (!m. m < n ==> f(m) IN s) /\\\n                        (!x. x IN s ==> ?!m. m < n /\\ (f m = x))")
    t81743_ar = (t81742_tp, t81741_tp)
    t9927_g(t81743_ar)
end
# source sets.ml:3746:2100981
const t81744_g = let
    t81745_ar = ((t17434_g))(PCons(t44018_g, NIL))
    t81746_c = ((t6377_g))(t44202_g)
    t81747_c = PCons(t81746_c, NIL)
    t81748_c = ((t6377_g))(t44043_g)
    t81749_ar = PCons(t81748_c, t81747_c)
    t81750_ar = ((t11330_g))(t81749_ar)
    t81751_ar = t5809_g("0")
    t81752_ar = ((t9224_g))(t81751_ar)
    t81753_ar = (((t8548_g))(t81752_ar))(t81750_ar)
    t81754_c = (((t8548_g))(t81753_ar))(t81745_ar)
    t81755_c = PCons(t81754_c, NIL)
    t81756_ar = t5809_g("r < p <=> r + 1 <= p")
    t81757_c = ((t74695_g))(t81756_ar)
    t81758_c = PCons(t81757_c, NIL)
    t81759_ar = PCons(t44179_g, t81758_c)
    t81760_ar = ((t17434_g))(t81759_ar)
    t81761_c = ((t6377_g))(t44202_g)
    t81762_c = PCons(t81761_c, NIL)
    t81763_c = ((t6377_g))(t44043_g)
    t81764_ar = PCons(t81763_c, t81762_c)
    t81765_ar = ((t11330_g))(t81764_ar)
    t81766_ar = t5809_g("SUC q")
    t81767_c = ((t9224_g))(t81766_ar)
    t81768_c = PCons(t81767_c, NIL)
    t81769_c = ((t17434_g))(NIL)
    t81770_ar = PCons(t81769_c, t81768_c)
    t81771_ar = ((t9489_g))(t8984_g)
    t81772_ar = t5809_g("?q. p = (r:num->num) q")
    t81773_ar = (((t9575_g))(t81772_ar))(t81771_ar)
    t81774_ar = t5809_g("p:num")
    t81775_ar = (((t9480_g))(t81774_ar))(t9517_g)
    t81776_ar = t9477_g(t81775_ar)
    t81777_c = t17435_g(PCons(t44225_g, NIL))
    t81778_ar = PCons(t81777_c, PCons(t8567_g, NIL))
    t81779_ar = t5809_g("p /\\ (q ==> r) ==> (p <=> q) ==> r")
    t81780_ar = ((t14044_g))(t81779_ar)
    t81781_ar = t9360_g(t81780_ar)
    t81782_ar = ((t11330_g))(NIL)
    t81783_ar = t5809_g("\\m:num. m < n /\\ m IN s")
    t81784_ar = (((t6794_g))(t81783_ar))(t44625_g)
    t81785_ar = ((t9046_g))(t81784_ar)
    t81786_ar = (((t8548_g))(t81785_ar))(t81782_ar)
    t81787_ar = (((t8548_g))(t81786_ar))(t81781_ar)
    t81788_ar = (((t8548_g))(t81787_ar))(t9267_g)
    t81789_ar = (((t8549_g))(t81788_ar))(t81778_ar)
    t81790_ar = (((t8548_g))(t81789_ar))(t81776_ar)
    t81791_ar = (((t8548_g))(t81790_ar))(t81773_ar)
    t81792_ar = (((t8549_g))(t81791_ar))(t81770_ar)
    t81793_ar = (((t8548_g))(t81792_ar))(t81765_ar)
    t81794_c = (((t8548_g))(t81793_ar))(t81760_ar)
    t81795_ar = PCons(t81794_c, t81755_c)
    t81796_ar = t5809_g("?m:num. m < n /\\ m IN s")
    t81797_ar = t13728_g(t81796_ar)
    t81798_ar = ((t8574_g))(t9550_g)
    t81799_ar = t5809_g("n:num")
    t81800_ar = ((t9222_g))(t81799_ar)
    t81801_ar = t9360_g(t44597_g)
    t81802_ar = ((t17434_g))(NIL)
    t81803_c = (((t8548_g))(t43188_g))(t81802_ar)
    t81804_ar = PCons(t81803_c, PCons(t8567_g, NIL))
    t81805_ar = t11320_g(PCons(t76116_g, PCons(t76074_g, NIL)))
    t81806_c = ((t6377_g))(t76296_g)
    t81807_ar = PCons(t81806_c, PCons(t76150_g, PCons(t76039_g, NIL)))
    t81808_ar = ((t11330_g))(t81807_ar)
    t81809_ar = t5809_g("m <= n /\\ n + 1 <= p ==> m < p")
    t81810_c = ((t74695_g))(t81809_ar)
    t81811_ar = PCons(t81810_c, PCons(t44149_g, NIL))
    t81812_ar = ((t17434_g))(t81811_ar)
    t81813_ar = ((t11330_g))(PCons(t43984_g, NIL))
    t81814_ar = (((t8548_g))(t9225_g))(t43188_g)
    t81815_ar = (((t8548_g))(t81814_ar))(t81813_ar)
    t81816_c = (((t8548_g))(t81815_ar))(t81812_ar)
    t81817_ar = PCons(t81816_c, PCons(t9020_g, NIL))
    t81818_ar = t5809_g("p /\\ (p ==> q) ==> p /\\ q")
    t81819_ar = ((t14044_g))(t81818_ar)
    t81820_ar = t9360_g(t81819_ar)
    t81821_ar = t5809_g("r:num->num")
    t81822_ar = ((t9222_g))(t81821_ar)
    t81823_ar = t9360_g(t11751_g)
    t81824_ar = t5809_g("(f(0) = next 0) /\\ (!n. f(SUC n) = next(f n + 1))")
    t81825_ar = ((t43467_g))(t43194_g)
    t81826_ar = t301_g(t9046_g, t81825_ar, t81824_ar)
    t81827_ar = t5809_g("next:num->num")
    t81828_ar = ((t9222_g))(t81827_ar)
    t81829_ar = t5809_g("p ==> ~(q /\\ r) <=> q /\\ p ==> ~r")
    t81830_c = ((t14044_g))(t81829_ar)
    t81831_ar = PCons(t81830_c, NIL)
    t81832_ar = t11320_g(t81831_ar)
    t81833_ar = t11320_g(PCons(t14127_g, PCons(t11723_g, PCons(t11669_g, NIL))))
    t81834_ar = (((t301_g))(t5990_g))(t6052_g)
    t81835_c = t11311_g(t81834_ar, PCons(t44608_g, NIL))
    t81836_c = PCons(t81835_c, NIL)
    t81837_c = ((t17434_g))(PCons(t76056_g, PCons(t81434_g, PCons(t44225_g, PCons(t44179_g, NIL)))))
    t81838_ar = PCons(t81837_c, t81836_c)
    t81839_ar = t5809_g("!n:num. ?x. n <= x /\\ x IN s")
    t81840_ar = (((t9575_g))(t81839_ar))(t9046_g)
    t81841_ar = ((t8574_g))(t9550_g)
    t81842_ar = (((t8548_g))(t81841_ar))(t81840_ar)
    t81843_ar = (((t8549_g))(t81842_ar))(t81838_ar)
    t81844_ar = (((t8548_g))(t81843_ar))(t81833_ar)
    t81845_ar = (((t8548_g))(t81844_ar))(t81832_ar)
    t81846_ar = (((t8548_g))(t81845_ar))(t81828_ar)
    t81847_ar = (((t8548_g))(t81846_ar))(t9550_g)
    t81848_ar = (((t8548_g))(t81847_ar))(t81826_ar)
    t81849_ar = (((t8548_g))(t81848_ar))(t81823_ar)
    t81850_ar = (((t8548_g))(t81849_ar))(t81822_ar)
    t81851_ar = (((t8548_g))(t81850_ar))(t9550_g)
    t81852_ar = (((t8548_g))(t81851_ar))(t81820_ar)
    t81853_ar = (((t8548_g))(t81852_ar))(t9267_g)
    t81854_ar = (((t8549_g))(t81853_ar))(t81817_ar)
    t81855_ar = (((t8548_g))(t81854_ar))(t81808_ar)
    t81856_ar = (((t8548_g))(t81855_ar))(t81805_ar)
    t81857_ar = (((t8548_g))(t81856_ar))(t9267_g)
    t81858_ar = (((t8549_g))(t81857_ar))(t81804_ar)
    t81859_ar = (((t8548_g))(t81858_ar))(t81801_ar)
    t81860_ar = (((t8548_g))(t81859_ar))(t81800_ar)
    t81861_ar = (((t8548_g))(t81860_ar))(t81798_ar)
    t81862_ar = (((t8548_g))(t81861_ar))(t81797_ar)
    t81863_tp = (((t8549_g))(t81862_ar))(t81795_ar)
    t81864_tp = t5809_g("!s:num->bool.\n       INFINITE s\n       ==> ?r:num->num. (!m n. m < n ==> r(m) < r(n)) /\\\n                        IMAGE r (:num) = s")
    t81865_ar = (t81864_tp, t81863_tp)
    t9927_g(t81865_ar)
end
# source sets.ml:3782:2102849
const t81866_g = let
    t81867_ar = ((t17434_g))(PCons(t44032_g, NIL))
    t81868_ar = t9360_g(t44589_g)
    t81869_ar = t11320_g(PCons(t81474_g, PCons(t76074_g, NIL)))
    t81870_ar = t9360_g(t77773_g)
    t81871_ar = ((t11330_g))(NIL)
    t81872_ar = (((t301_g))(t9517_g))(t6377_g)
    t81873_ar = t5809_g("r:num->num")
    t81874_ar = (((t9480_g))(t81873_ar))(t81872_ar)
    t81875_ar = t9477_g(t81874_ar)
    t81876_ar = t11320_g(PCons(t81744_g, NIL))
    t81877_ar = (((t8548_g))(t9225_g))(t9062_g)
    t81878_ar = (((t8548_g))(t81877_ar))(t81876_ar)
    t81879_ar = (((t8548_g))(t81878_ar))(t81875_ar)
    t81880_ar = (((t8548_g))(t81879_ar))(t81871_ar)
    t81881_ar = (((t8548_g))(t81880_ar))(t81870_ar)
    t81882_ar = (((t8548_g))(t81881_ar))(t81869_ar)
    t81883_ar = (((t8548_g))(t81882_ar))(t81868_ar)
    t81884_tp = (((t8548_g))(t81883_ar))(t81867_ar)
    t81885_tp = t5809_g("!s:num->bool.\n     INFINITE s <=> ?r. (!m n:num. m < n ==> r m < r n) /\\ IMAGE r (:num) = s")
    t81886_ar = (t81885_tp, t81884_tp)
    t9927_g(t81886_ar)
end
# source sets.ml:3791:2103271
const t81887_g = let
    t81888_ar = ((t17434_g))(PCons(t77796_g, PCons(t81474_g, NIL)))
    t81889_ar = ((t11330_g))(PCons(t76039_g, PCons(t76150_g, NIL)))
    t81890_ar = t5809_g("IMAGE (f:num->A) (:num)")
    t81891_ar = ((t9224_g))(t81890_ar)
    t81892_ar = t9360_g(t78010_g)
    t81893_ar = (((t8548_g))(t81892_ar))(t81891_ar)
    t81894_ar = (((t8548_g))(t81893_ar))(t81889_ar)
    t81895_c = (((t8548_g))(t81894_ar))(t81888_ar)
    t81896_c = PCons(t81895_c, NIL)
    t81897_ar = (((t8824_g))(t76218_g))(NIL)
    t81898_ar = t9360_g(t44589_g)
    t81899_ar = ((t11330_g))(NIL)
    t81900_ar = t9360_g(t11751_g)
    t81901_ar = (((t8548_g))(t81900_ar))(t9225_g)
    t81902_ar = (((t8548_g))(t81901_ar))(t9550_g)
    t81903_ar = (((t8548_g))(t81902_ar))(t81899_ar)
    t81904_ar = (((t8548_g))(t81903_ar))(t81898_ar)
    t81905_c = (((t8548_g))(t81904_ar))(t81897_ar)
    t81906_c = PCons(t81905_c, NIL)
    t81907_ar = ((t76218_g))(NIL)
    t81908_ar = t8160_g(t77800_g)
    t81909_ar = (((t301_g))(t9046_g))(t81908_ar)
    t81910_ar = t9477_g(t81909_ar)
    t81911_ar = t11388_g(PCons(t77660_g, PCons(t81404_g, NIL)))
    t81912_ar = (((t11270_g))(PCons(t11517_g, NIL)))(t77804_g)
    t81913_ar = t8160_g(t81912_ar)
    t81914_ar = t5809_g("IMAGE (f:num->A) {m | m < n}")
    t81915_ar = ((t6794_g))(t81914_ar)
    t81916_ar = (((t301_g))(t9046_g))(t81915_ar)
    t81917_ar = (((t301_g))(t81916_ar))(t81913_ar)
    t81918_ar = ((t8739_g))(t81917_ar)
    t81919_c = t5809_g("n:num")
    t81920_c = PCons(t81919_c, NIL)
    t81921_c = t5809_g("f:num->A")
    t81922_ar = PCons(t81921_c, t81920_c)
    t81923_ar = t8592_g(t9222_g, t81922_ar)
    t81924_ar = t11388_g(NIL)
    t81925_ar = (((t8160_g))(t47563_g))(t47754_g)
    t81926_ar = t9360_g(t81925_ar)
    t81927_ar = (((t8548_g))(t81926_ar))(t81924_ar)
    t81928_ar = (((t8548_g))(t81927_ar))(t81923_ar)
    t81929_ar = (((t8548_g))(t81928_ar))(t9550_g)
    t81930_ar = (((t8548_g))(t81929_ar))(t81918_ar)
    t81931_ar = (((t8548_g))(t81930_ar))(t81911_ar)
    t81932_ar = (((t8548_g))(t81931_ar))(t81910_ar)
    t81933_c = (((t8548_g))(t81932_ar))(t81907_ar)
    t81934_ar = PCons(t81933_c, t81906_c)
    t81935_ar = t5809_g("?f:num->A. !n. f n IN s /\\ !m. m < n ==> ~(f m = f n)")
    t81936_ar = (((t9575_g))(t81935_ar))(t9046_g)
    t81937_c = (((t8549_g))(t81936_ar))(t81934_ar)
    t81938_ar = PCons(t81937_c, t81896_c)
    t81939_ar = (((t8548_g))(t9225_g))(t9062_g)
    t81940_ar = (((t8548_g))(t81939_ar))(t9550_g)
    t81941_tp = (((t8549_g))(t81940_ar))(t81938_ar)
    t81942_tp = t5809_g("!s. INFINITE s <=>\n       ?f:num->A. (!x. f x IN s) /\\ (!x y. f x = f y ==> x = y)")
    t81943_ar = (t81942_tp, t81941_tp)
    t9927_g(t81943_ar)
end
# source sets.ml:3817:2104738
const t81944_g = let
    t81945_ar = t5809_g("m < SUC m")
    t81946_c = ((t74695_g))(t81945_ar)
    t81947_ar = PCons(t81946_c, NIL)
    t81948_ar = t11320_g(t81947_ar)
    t81949_ar = t5809_g("m:num")
    t81950_ar = ((t6794_g))(t81949_ar)
    t81951_ar = (((t301_g))(t9046_g))(t81950_ar)
    t81952_ar = t9477_g(t81951_ar)
    t81953_ar = t5809_g("!i. i < SUC m ==> (c:num->A->bool) i SUBSET c(SUC i)")
    t81954_ar = ((t9082_g))(t81953_ar)
    t81955_ar = ((t11330_g))(PCons(t44027_g, PCons(t76041_g, NIL)))
    t81956_ar = t5809_g("i:num = k")
    t81957_ar = (((t9575_g))(t81956_ar))(t8981_g)
    t81958_ar = t9571_g(t9360_g)
    t81959_c = (((t8548_g))(t81958_ar))(t74758_g)
    t81960_c = PCons(t81959_c, NIL)
    t81961_ar = PCons(t74758_g, t81960_c)
    t81963_ar = t5809_g("i:num <= k")
    t81964_ar = (((t9575_g))(t81963_ar))((t81962_a) -> begin
    @nospecialize t81962_a
    return t11320_g(PCons(t81962_a, NIL))
end)
    t81965_c = (((t8549_g))(t81964_ar))(t81961_ar)
    t81966_ar = PCons(t81965_c, PCons(t8567_g, NIL))
    t81967_ar = ((t11330_g))(NIL)
    t81968_ar = t5809_g("SUC i <= k")
    t81969_ar = t13728_g(t81968_ar)
    t81970_ar = t5809_g("i:num")
    t81971_ar = ((t9222_g))(t81970_ar)
    t81972_ar = (((t8548_g))(t81971_ar))(t9020_g)
    t81973_ar = (((t8548_g))(t81972_ar))(t81969_ar)
    t81974_ar = (((t8548_g))(t81973_ar))(t81967_ar)
    t81975_ar = (((t8549_g))(t81974_ar))(t81966_ar)
    t81976_ar = (((t8548_g))(t81975_ar))(t81957_ar)
    t81977_ar = (((t8549_g))(t81976_ar))(PCons(t74758_g, PCons(t8567_g, NIL)))
    t81978_ar = (((t8548_g))(t81977_ar))(t81955_ar)
    t81979_ar = (((t8548_g))(t81978_ar))(t81954_ar)
    t81980_ar = (((t8548_g))(t81979_ar))(t81952_ar)
    t81981_c = (((t8548_g))(t81980_ar))(t81948_ar)
    t81982_c = PCons(t81981_c, NIL)
    t81983_ar = t11320_g(PCons(t44027_g, NIL))
    t81984_ar = t5809_g("SUC m")
    t81985_ar = ((t9224_g))(t81984_ar)
    t81986_c = (((t8548_g))(t81985_ar))(t81983_ar)
    t81987_c = PCons(t81986_c, NIL)
    t81988_ar = t5809_g("j <= m ==> j <= SUC m")
    t81989_c = ((t74695_g))(t81988_ar)
    t81990_ar = PCons(t81989_c, NIL)
    t81991_ar = t17435_g(t81990_ar)
    t81992_ar = ((t11330_g))(NIL)
    t81993_ar = t5809_g("i:num")
    t81994_ar = ((t6794_g))(t81993_ar)
    t81995_ar = (((t301_g))(t9046_g))(t81994_ar)
    t81996_ar = t9477_g(t81995_ar)
    t81997_ar = t5809_g("!i. i <= k\n            ==> ?j. j <= m /\\ (d:num->A->bool) i = (c:num->A->bool) j")
    t81998_ar = ((t9082_g))(t81997_ar)
    t81999_ar = (((t8548_g))(t81998_ar))(t81996_ar)
    t82000_ar = (((t8548_g))(t81999_ar))(t81992_ar)
    t82001_c = (((t8548_g))(t82000_ar))(t81991_ar)
    t82002_ar = PCons(t82001_c, t81987_c)
    t82003_ar = t5809_g("i:num")
    t82004_ar = ((t9222_g))(t82003_ar)
    t82005_ar = (((t8548_g))(t82004_ar))(t9020_g)
    t82006_ar = (((t8548_g))(t82005_ar))(t14101_g)
    t82007_c = (((t8549_g))(t82006_ar))(t82002_ar)
    t82008_ar = PCons(t82007_c, t81982_c)
    t82009_ar = ((t11330_g))(NIL)
    t82010_ar = t5809_g("~(SUC k <= k)")
    t82011_c = ((t74695_g))(t82010_ar)
    t82012_c = PCons(t82011_c, NIL)
    t82013_ar = PCons(t44018_g, t82012_c)
    t82014_ar = t11320_g(t82013_ar)
    t82015_ar = t5809_g("\\i. if i <= k then (d:num->A->bool) i else c(SUC m)")
    t82016_ar = ((t9224_g))(t82015_ar)
    t82017_ar = ((t11397_g))(PCons(t78651_g, PCons(t76003_g, PCons(t44032_g, NIL))))
    t82018_ar = ((t11330_g))(NIL)
    t82019_ar = t5809_g("i:num = m")
    t82020_ar = t13728_g(t82019_ar)
    t82021_ar = t5809_g("i:num")
    t82022_ar = ((t9222_g))(t82021_ar)
    t82023_ar = t11320_g(PCons(t76003_g, PCons(t76098_g, PCons(t43984_g, NIL))))
    t82024_ar = t11311_g(t282_g, PCons(t75995_g, NIL))
    t82025_ar = (((t8548_g))(t82024_ar))(t82023_ar)
    t82026_ar = (((t8548_g))(t82025_ar))(t82022_ar)
    t82027_ar = (((t8548_g))(t82026_ar))(t82020_ar)
    t82028_c = (((t8548_g))(t82027_ar))(t82018_ar)
    t82029_ar = PCons(t82028_c, PCons(t8567_g, NIL))
    t82030_ar = t5809_g("{i | i < SUC m /\\ ~((c:num->A->bool) i = c(SUC i))} =\n    m INSERT {i | i < m /\\ ~(c i = c(SUC i))}")
    t82031_ar = (((t9575_g))(t82030_ar))(t8981_g)
    t82032_ar = t5809_g("j <= m ==> j <= SUC m")
    t82033_c = ((t74695_g))(t82032_ar)
    t82034_ar = PCons(t82033_c, NIL)
    t82035_ar = t17435_g(t82034_ar)
    t82036_ar = t5809_g("!i. i <= k\n          ==> ?j. j <= m /\\ (d:num->A->bool) i = (c:num->A->bool) j")
    t82037_ar = ((t9082_g))(t82036_ar)
    t82038_ar = ((t11330_g))(NIL)
    t82039_ar = t5809_g("d:num->A->bool")
    t82040_ar = ((t9224_g))(t82039_ar)
    t82041_c = ((t11330_g))(NIL)
    t82042_c = PCons(t82041_c, NIL)
    t82043_ar = ((t40975_g))(NIL)
    t82044_ar = t11320_g(PCons(t75995_g, PCons(t76003_g, PCons(t43984_g, NIL))))
    t82045_c = (((t8548_g))(t82044_ar))(t82043_ar)
    t82046_ar = PCons(t82045_c, t82042_c)
    t82047_ar = t5809_g("{i | i < SUC m /\\ ~((c:num->A->bool) i = c(SUC i))} =\n      {i | i < m /\\ ~(c i = c(SUC i))}")
    t82048_ar = (((t9575_g))(t82047_ar))(t8981_g)
    t82049_ar = (((t8549_g))(t82048_ar))(t82046_ar)
    t82050_ar = (((t8548_g))(t82049_ar))(t82040_ar)
    t82051_ar = (((t8548_g))(t82050_ar))(t82038_ar)
    t82052_ar = (((t8548_g))(t82051_ar))(t82037_ar)
    t82053_c = (((t8548_g))(t82052_ar))(t82035_ar)
    t82054_ar = PCons(t82053_c, PCons(t8567_g, NIL))
    t82055_ar = t5809_g("(c:num->A->bool) m = c(SUC m)")
    t82056_ar = t13728_g(t82055_ar)
    t82057_ar = ((t76218_g))(NIL)
    t82058_ar = t11320_g(PCons(t81404_g, NIL))
    t82059_ar = t5809_g("{i:num | i < m}")
    t82060_ar = ((t9224_g))(t82059_ar)
    t82061_ar = t9360_g(t77452_g)
    t82062_ar = (((t8548_g))(t82061_ar))(t82060_ar)
    t82063_ar = (((t8548_g))(t82062_ar))(t82058_ar)
    t82064_c = (((t8548_g))(t82063_ar))(t82057_ar)
    t82065_ar = PCons(t82064_c, PCons(t8567_g, NIL))
    t82066_ar = t5809_g("FINITE {i | i < m /\\ ~((c:num->A->bool) i = c(SUC i))}")
    t82067_ar = (((t9575_g))(t82066_ar))(t8694_g)
    t82068_ar = t5809_g("d:num->A->bool")
    t82069_ar = (((t9480_g))(t82068_ar))(t9517_g)
    t82070_ar = t9477_g(t82069_ar)
    t82071_ar = t5809_g("k = CARD {i | i < m /\\ ~((c:num->A->bool) i = c(SUC i))}")
    t82072_ar = t11400_g(t82071_ar)
    t82073_ar = t9571_g(t9360_g)
    t82074_ar = t5809_g("i:num")
    t82075_ar = ((t9222_g))(t82074_ar)
    t82076_ar = (((t8548_g))(t82075_ar))(t9020_g)
    t82077_ar = (((t8548_g))(t82076_ar))(t82073_ar)
    t82078_c = (((t8548_g))(t82077_ar))(t74758_g)
    t82079_ar = PCons(t82078_c, PCons(t8567_g, NIL))
    t82080_ar = (((t301_g))(t2142_g))(concl)
    t82081_ar = ((t425_g))(t82080_ar)
    t82082_ar = (((t301_g))(t9046_g))(t82081_ar)
    t82083_ar = t9571_g(t82082_ar)
    t82084_ar = t17435_g(NIL)
    t82085_ar = t11320_g(PCons(t43984_g, PCons(t76968_g, PCons(t78651_g, PCons(t43982_g, NIL)))))
    t82086_ar = t5809_g("c:num->A->bool")
    t82087_ar = ((t9224_g))(t82086_ar)
    t82088_ar = (((t8548_g))(t9020_g))(t82087_ar)
    t82089_ar = (((t8548_g))(t82088_ar))(t82085_ar)
    t82090_c = (((t8548_g))(t82089_ar))(t82084_ar)
    t82091_ar = PCons(t82090_c, PCons(t8567_g, NIL))
    t82092_ar = (((t8548_g))(t9225_g))(t43188_g)
    t82093_ar = (((t8549_g))(t82092_ar))(t82091_ar)
    t82094_ar = (((t8548_g))(t82093_ar))(t9020_g)
    t82095_ar = (((t8548_g))(t82094_ar))(t82083_ar)
    t82096_ar = (((t8548_g))(t82095_ar))(t9693_g)
    t82097_ar = (((t8549_g))(t82096_ar))(t82079_ar)
    t82098_ar = (((t8548_g))(t82097_ar))(t82072_ar)
    t82099_ar = (((t8548_g))(t82098_ar))(t82070_ar)
    t82100_ar = (((t8548_g))(t82099_ar))(t82067_ar)
    t82101_ar = (((t8549_g))(t82100_ar))(t82065_ar)
    t82102_ar = (((t8548_g))(t82101_ar))(t82056_ar)
    t82103_ar = (((t8549_g))(t82102_ar))(t82054_ar)
    t82104_ar = (((t8548_g))(t82103_ar))(t82031_ar)
    t82105_ar = (((t8549_g))(t82104_ar))(t82029_ar)
    t82106_ar = (((t8548_g))(t82105_ar))(t82017_ar)
    t82107_ar = (((t8548_g))(t82106_ar))(t82016_ar)
    t82108_ar = (((t8548_g))(t82107_ar))(t82014_ar)
    t82109_ar = (((t8548_g))(t82108_ar))(t82009_ar)
    t82110_ar = (((t8548_g))(t82109_ar))(t9267_g)
    t82111_tp = (((t8549_g))(t82110_ar))(t82008_ar)
    t82112_tp = t5809_g("!(c:num->A->bool) m.\n        (!i. i < m ==> c i SUBSET c(SUC i))\n        ==> ?d. d 0 = c 0 /\\\n                d(CARD {i | i < m /\\ ~(c i = c(SUC i))}) = c m /\\\n                (!i. i <= CARD {i | i < m /\\ ~(c i = c(SUC i))}\n                     ==> ?j. j <= m /\\ d i = c j) /\\\n                (!i. i < CARD {i | i < m /\\ ~(c i = c(SUC i))}\n                     ==> d i PSUBSET d(SUC i))")
    t82113_ar = (t82112_tp, t82111_tp)
    t9927_g(t82113_ar)
end
# source sets.ml:3886:2107872
const t82114_g = let
    t82115_ar = ((t17434_g))(NIL)
    t82116_ar = ((t11330_g))(NIL)
    t82117_ar = t5809_g("d:num->A->bool")
    t82118_ar = ((t9224_g))(t82117_ar)
    t82119_ar = t9571_g(t9360_g)
    t82120_ar = t5809_g("d:num->A->bool")
    t82121_ar = (((t9480_g))(t82120_ar))(t9517_g)
    t82122_ar = t9477_g(t82121_ar)
    t82123_ar = ((t11330_g))(NIL)
    t82124_c = t5809_g("m:num")
    t82125_c = PCons(t82124_c, NIL)
    t82126_c = t5809_g("c:num->A->bool")
    t82127_ar = PCons(t82126_c, t82125_c)
    t82128_ar = t6879_g(t82127_ar, t81944_g)
    t82129_ar = ((t9046_g))(t82128_ar)
    t82130_ar = ((t8574_g))(t9550_g)
    t82131_ar = (((t8548_g))(t82130_ar))(t82129_ar)
    t82132_ar = (((t8548_g))(t82131_ar))(t82123_ar)
    t82133_ar = (((t8548_g))(t82132_ar))(t82122_ar)
    t82134_ar = (((t8548_g))(t82133_ar))(t82119_ar)
    t82135_ar = (((t8548_g))(t82134_ar))(t82118_ar)
    t82136_ar = (((t8548_g))(t82135_ar))(t82116_ar)
    t82137_tp = (((t8548_g))(t82136_ar))(t82115_ar)
    t82138_tp = t5809_g("!P (c:num->A->bool) m N.\n        (!d n. (!i. i <= n ==> P(d i)) /\\\n               (!i. i < n ==> d i PSUBSET d(SUC i))\n               ==> n <= N) /\\\n        (!i. i <= m ==> P(c i)) /\\ (!i. i < m ==> c i SUBSET c(SUC i))\n        ==> CARD {i | i < m /\\ ~(c i = c(SUC i))} <= N")
    t82139_ar = (t82138_tp, t82137_tp)
    t9927_g(t82139_ar)
end
# source sets.ml:3900:2108499
const t82140_g = let
    t82141_c = ((t11397_g))(NIL)
    t82142_c = PCons(t82141_c, NIL)
    t82143_c = ((t8739_g))(t8859_g)
    t82144_ar = PCons(t82143_c, t82142_c)
    t82145_ar = (((t8549_g))(t9267_g))(t82144_ar)
    t82146_ar = t5809_g("Q:(B->bool)->bool")
    t82147_c = ((t9224_g))(t82146_ar)
    t82148_c = PCons(t82147_c, NIL)
    t82149_ar = t5809_g("P:(A->bool)->bool")
    t82150_c = ((t9224_g))(t82149_ar)
    t82151_ar = PCons(t82150_c, t82148_c)
    t82152_ar = t9360_g(t82114_g)
    t82153_ar = t9360_g(t44400_g)
    t82154_ar = (((t8548_g))(t82153_ar))(t9267_g)
    t82155_ar = (((t8548_g))(t82154_ar))(t82152_ar)
    t82156_ar = (((t8549_g))(t82155_ar))(t82151_ar)
    t82157_c = (((t8548_g))(t82156_ar))(t82145_ar)
    t82158_c = PCons(t82157_c, NIL)
    t82159_ar = ((t76218_g))(NIL)
    t82160_ar = t11320_g(PCons(t81404_g, NIL))
    t82161_ar = t5809_g("{i:num | i < n}")
    t82162_ar = ((t9224_g))(t82161_ar)
    t82163_ar = t9360_g(t77452_g)
    t82164_ar = t9360_g(t79298_g)
    t82165_ar = (((t8548_g))(t82164_ar))(t9267_g)
    t82166_ar = (((t8548_g))(t82165_ar))(t82163_ar)
    t82167_ar = (((t8548_g))(t82166_ar))(t82162_ar)
    t82168_ar = (((t8548_g))(t82167_ar))(t82160_ar)
    t82169_c = (((t8548_g))(t82168_ar))(t82159_ar)
    t82170_c = PCons(t82169_c, NIL)
    t82171_ar = ((t76218_g))(NIL)
    t82172_ar = t11320_g(PCons(t81404_g, NIL))
    t82173_ar = t5809_g("{i:num | i < n}")
    t82174_ar = ((t9224_g))(t82173_ar)
    t82175_ar = t9360_g(t77452_g)
    t82176_ar = t9360_g(t77520_g)
    t82177_ar = (((t8548_g))(t82176_ar))(t9267_g)
    t82178_ar = (((t8548_g))(t82177_ar))(t82175_ar)
    t82179_ar = (((t8548_g))(t82178_ar))(t82174_ar)
    t82180_ar = (((t8548_g))(t82179_ar))(t82172_ar)
    t82181_c = (((t8548_g))(t82180_ar))(t82171_ar)
    t82182_c = PCons(t82181_c, NIL)
    t82183_ar = ((t11330_g))(NIL)
    t82184_ar = t5809_g("j:num")
    t82185_ar = ((t6794_g))(t82184_ar)
    t82186_ar = (((t301_g))(t9046_g))(t82185_ar)
    t82187_ar = t9571_g(t82186_ar)
    t82188_ar = t5809_g("j:num")
    t82189_ar = ((t9222_g))(t82188_ar)
    t82190_ar = t11320_g(PCons(t76039_g, PCons(t76078_g, PCons(t76003_g, NIL))))
    t82191_ar = (((t8548_g))(t82190_ar))(t82189_ar)
    t82192_ar = (((t8548_g))(t82191_ar))(t9020_g)
    t82193_ar = (((t8548_g))(t82192_ar))(t82187_ar)
    t82194_c = (((t8548_g))(t82193_ar))(t82183_ar)
    t82195_ar = PCons(t82194_c, t82182_c)
    t82196_ar = t9360_g(t79205_g)
    t82197_c = ((t6377_g))(t81398_g)
    t82198_ar = PCons(t82197_c, NIL)
    t82199_ar = t11311_g(t5990_g, t82198_ar)
    t82200_ar = (((t8548_g))(t82199_ar))(t82196_ar)
    t82201_ar = (((t8548_g))(t82200_ar))(t9267_g)
    t82202_c = (((t8549_g))(t82201_ar))(t82195_ar)
    t82203_ar = PCons(t82202_c, t82170_c)
    t82204_ar = t5809_g("CARD({i | i < n /\\ ~((a:num->A->bool) i = a(SUC i))} UNION\n                     {i | i < n /\\ ~((b:num->B->bool) i = b(SUC i))})")
    t82205_ar = ((t9224_g))(t82204_ar)
    t82206_ar = t9360_g(t44077_g)
    t82207_ar = (((t8548_g))(t82206_ar))(t82205_ar)
    t82208_ar = (((t8548_g))(t82207_ar))(t9267_g)
    t82209_c = (((t8549_g))(t82208_ar))(t82203_ar)
    t82210_ar = PCons(t82209_c, t82158_c)
    t82211_ar = t5809_g("CARD {i | i < n /\\ ~((a:num->A->bool) i = a(SUC i))} +\n              CARD {i | i < n /\\ ~((b:num->B->bool) i = b(SUC i))}")
    t82212_ar = ((t9224_g))(t82211_ar)
    t82213_ar = t9360_g(t44077_g)
    t82214_ar = ((t8574_g))(t9550_g)
    t82215_ar = (((t8548_g))(t82214_ar))(t82213_ar)
    t82216_ar = (((t8548_g))(t82215_ar))(t82212_ar)
    t82217_ar = (((t8548_g))(t82216_ar))(t9267_g)
    t82218_tp = (((t8549_g))(t82217_ar))(t82210_ar)
    t82219_tp = t5809_g("!P Q (a:num->A->bool) (b:num->B->bool) n M N.\n        (!d m. (!i. i <= m ==> P(d i)) /\\\n               (!i. i < m ==> d i PSUBSET d(SUC i))\n               ==> m <= M) /\\\n        (!d m. (!i. i <= m ==> Q(d i)) /\\\n               (!i. i < m ==> d i PSUBSET d(SUC i))\n               ==> m <= N) /\\\n        (!i. i <= n ==> P(a i) /\\ Q(b i)) /\\\n        (!i. i < n ==> a i SUBSET a(SUC i) /\\ b i SUBSET b(SUC i)) /\\\n        (!i. i < n ==> ~(a i = a(SUC i)) \\/ ~(b i = b(SUC i)))\n        ==> n <= M + N")
    t82220_ar = (t82219_tp, t82218_tp)
    t9927_g(t82220_ar)
end
# source sets.ml:3940:2110568
const t82221_g = let
    t82222_ar = t5809_g("(set_of_list ([]:A list) = {}) /\\\n   (set_of_list (CONS (h:A) t) = h INSERT (set_of_list t))")
    (((t43648_g))(t54848_g))(t82222_ar)
end
# source sets.ml:3944:2110726
const t82223_g = let
    t82224_ar = t5809_g("list_of_set s = @l:A list. set_of_list l = s /\\ LENGTH l = CARD s")
    ((t41122_g))(t82224_ar)
end
# source sets.ml:3947:2110832
const t82225_g = let
    t82226_ar = ((t11330_g))(NIL)
    t82231_ar = ((t8739_g))((t82227_a) -> begin
    @nospecialize t82227_a
        t82228_ar = ((t6576_g))(t78651_g)
        t82229_c = (((t8160_g))(t82228_ar))(t82227_a)
        t82230_ar = PCons(t82229_c, NIL)
    return t11320_g(t82230_ar)
end)
    t82232_ar = ((t11330_g))(PCons(t82221_g, NIL))
    t82233_ar = ((t11330_g))(PCons(t57328_g, NIL))
    t82234_ar = t5809_g("CONS (x:A) l")
    t82235_ar = ((t9224_g))(t82234_ar)
    t82236_ar = (((t8548_g))(t82235_ar))(t82233_ar)
    t82237_ar = (((t8548_g))(t82236_ar))(t82232_ar)
    t82238_ar = (((t8548_g))(t82237_ar))(t82231_ar)
    t82239_c = (((t8548_g))(t82238_ar))(t82226_ar)
    t82240_c = PCons(t82239_c, NIL)
    t82241_ar = t11320_g(PCons(t78651_g, PCons(t57328_g, PCons(t82221_g, NIL))))
    t82242_ar = t5809_g("[]:A list")
    t82243_ar = ((t9224_g))(t82242_ar)
    t82244_c = (((t8548_g))(t82243_ar))(t82241_ar)
    t82245_ar = PCons(t82244_c, t82240_c)
    t82246_ar = ((t8574_g))(t9550_g)
    t82247_ar = t9360_g(t77233_g)
    t82248_ar = ((t5977_g))(t13592_g)
    t82249_ar = ((t6052_g))(t82248_ar)
    t82250_ar = ((t8871_g))(t82249_ar)
    t82251_ar = t11320_g(PCons(t82223_g, NIL))
    t82252_ar = (((t8548_g))(t82251_ar))(t82250_ar)
    t82253_ar = (((t8548_g))(t82252_ar))(t82247_ar)
    t82254_ar = (((t8548_g))(t82253_ar))(t82246_ar)
    t82255_tp = (((t8549_g))(t82254_ar))(t82245_ar)
    t82256_tp = t5809_g("!s:A->bool. FINITE(s)\n               ==> (set_of_list(list_of_set s) = s) /\\\n                   (LENGTH(list_of_set s) = CARD s)")
    t82257_ar = (t82256_tp, t82255_tp)
    t9927_g(t82257_ar)
end
# source sets.ml:3961:2111446
const t82258_g = let
    t82259_tp = t17435_g(PCons(t82225_g, NIL))
    t82260_tp = t5809_g("!s:A->bool. FINITE(s) ==> (set_of_list(list_of_set s) = s)")
    t82261_ar = (t82260_tp, t82259_tp)
    t9927_g(t82261_ar)
end
# source sets.ml:3965:2111581
const t82262_g = let
    t82263_tp = t17435_g(PCons(t82225_g, NIL))
    t82264_tp = t5809_g("!s:A->bool. FINITE(s) ==> (LENGTH(list_of_set s) = CARD s)")
    t82265_ar = (t82264_tp, t82263_tp)
    t9927_g(t82265_ar)
end
# source sets.ml:3969:2111716
const t82266_g = let
    t82267_ar = ((t11330_g))(PCons(t76098_g, NIL))
    t82268_ar = t11320_g(PCons(t57346_g, PCons(t82221_g, PCons(t76070_g, NIL))))
    t82269_tp = t5809_g("l:A list")
    t82270_tp = t5809_g("list_of_set(s:A->bool)")
    t82271_ar = (t82270_tp, t82269_tp)
    t82272_ar = ((t9106_g))(t82271_ar)
    t82278_ar = t9477_g((t82273_a) -> begin
    @nospecialize t82273_a
        t82274_c = ((t6377_g))(t82273_a)
        t82275_ar = PCons(t82274_c, NIL)
        t82276_ar = (((t431_g))(2))(t5977_g)
        t82277_ar = (((t301_g))(t6052_g))(t82276_ar)
    return t11311_g(t82277_ar, t82275_ar)
end)
    t82279_ar = t8160_g(t82258_g)
    t82280_ar = (((t301_g))(t9046_g))(t82279_ar)
    t82281_ar = t9477_g(t82280_ar)
    t82282_ar = (((t8548_g))(t9225_g))(t82281_ar)
    t82283_ar = (((t8548_g))(t82282_ar))(t82278_ar)
    t82284_ar = (((t8548_g))(t82283_ar))(t82272_ar)
    t82285_ar = (((t8548_g))(t82284_ar))(t57309_g)
    t82286_ar = (((t8548_g))(t82285_ar))(t82268_ar)
    t82287_tp = (((t8548_g))(t82286_ar))(t82267_ar)
    t82288_tp = t5809_g("!s:A->bool. FINITE(s) ==> !x. MEM x (list_of_set s) <=> x IN s")
    t82289_ar = (t82288_tp, t82287_tp)
    t9927_g(t82289_ar)
end
# source sets.ml:3978:2112133
const t82290_g = let
    t82291_ar = ((t11397_g))(PCons(t82221_g, PCons(t76053_g, NIL)))
    t82292_tp = (((t8548_g))(t57309_g))(t82291_ar)
    t82293_tp = t5809_g("!l:A list. FINITE(set_of_list l)")
    t82294_ar = (t82293_tp, t82292_tp)
    t9927_g(t82294_ar)
end
# source sets.ml:3982:2112269
const t82295_g = let
    t82296_ar = t17435_g(NIL)
    t82297_ar = t11320_g(PCons(t57324_g, PCons(t57420_g, PCons(t57386_g, NIL))))
    t82298_ar = t5809_g("p:A list")
    t82299_ar = t6857_g(t82298_ar, t57426_g)
    t82300_ar = ((t9540_g))(t82299_ar)
    t82301_ar = t5809_g("p:A list")
    t82302_ar = ((t9222_g))(t82301_ar)
    t82303_ar = t11320_g(PCons(t76039_g, PCons(t76003_g, PCons(t76098_g, PCons(t76116_g, NIL)))))
    t82304_ar = ((t11397_g))(PCons(t77562_g, PCons(t77660_g, NIL)))
    t82305_ar = t5809_g("[]:A list INSERT IMAGE (CONS (h:A)) {p | ?a q. t = APPEND p (CONS a q)}")
    t82306_ar = ((t9224_g))(t82305_ar)
    t82307_ar = t9360_g(t77452_g)
    t82308_ar = (((t8548_g))(t82307_ar))(t82306_ar)
    t82309_ar = (((t8548_g))(t82308_ar))(t82304_ar)
    t82310_ar = (((t8548_g))(t82309_ar))(t82303_ar)
    t82311_ar = (((t8548_g))(t82310_ar))(t82302_ar)
    t82312_ar = (((t8548_g))(t82311_ar))(t82300_ar)
    t82313_ar = (((t8548_g))(t82312_ar))(t82297_ar)
    t82314_c = (((t8548_g))(t82313_ar))(t82296_ar)
    t82315_c = PCons(t82314_c, NIL)
    t82316_ar = t17435_g(PCons(t57880_g, PCons(t57386_g, NIL)))
    t82317_ar = t11320_g(PCons(t75995_g, PCons(t76070_g, PCons(t76003_g, NIL))))
    t82318_ar = t5809_g("s = {} ==> FINITE(s:A list->bool)")
    t82319_ar = t17440_g(PCons(t77448_g, NIL), t82318_ar)
    t82320_ar = t9360_g(t82319_ar)
    t82321_ar = (((t8548_g))(t82320_ar))(t82317_ar)
    t82322_c = (((t8548_g))(t82321_ar))(t82316_ar)
    t82323_ar = PCons(t82322_c, t82315_c)
    t82324_tp = (((t8549_g))(t57309_g))(t82323_ar)
    t82325_tp = t5809_g("!l:A list. FINITE {p | ?a q. l = APPEND p (CONS a q)}")
    t82326_ar = (t82325_tp, t82324_tp)
    t9927_g(t82326_ar)
end
# source sets.ml:3997:2112972
const t82327_g = let
    t82328_ar = ((t17434_g))(NIL)
    t82329_ar = t11320_g(PCons(t76098_g, PCons(t76070_g, PCons(t57346_g, PCons(t82221_g, NIL)))))
    t82330_ar = (((t8548_g))(t9225_g))(t57309_g)
    t82331_ar = (((t8548_g))(t82330_ar))(t82329_ar)
    t82332_tp = (((t8548_g))(t82331_ar))(t82328_ar)
    t82333_tp = t5809_g("!x l:A list. x IN (set_of_list l) <=> MEM x l")
    t82334_ar = (t82333_tp, t82332_tp)
    t9927_g(t82334_ar)
end
# source sets.ml:4003:2113170
const t82335_g = let
    t82336_tp = t11320_g(PCons(t75995_g, PCons(t82327_g, PCons(t76078_g, PCons(t57670_g, NIL)))))
    t82337_tp = t5809_g("!l1 l2:A list.\n        set_of_list(APPEND l1 l2) = set_of_list(l1) UNION set_of_list(l2)")
    t82338_ar = (t82337_tp, t82336_tp)
    t9927_g(t82338_ar)
end
# source sets.ml:4008:2113362
const t82339_g = let
    t82340_ar = ((t11330_g))(PCons(t82221_g, PCons(t57330_g, PCons(t76855_g, NIL))))
    t82341_ar = (((t8548_g))(t9225_g))(t57309_g)
    t82342_tp = (((t8548_g))(t82341_ar))(t82340_ar)
    t82343_tp = t5809_g("!(f:A->B) l. set_of_list(MAP f l) = IMAGE f (set_of_list l)")
    t82344_ar = (t82343_tp, t82342_tp)
    t9927_g(t82344_ar)
end
# source sets.ml:4013:2113546
const t82345_g = let
    t82346_ar = t11320_g(PCons(t82221_g, PCons(t57386_g, PCons(t76609_g, NIL))))
    t82347_tp = (((t8548_g))(t57309_g))(t82346_ar)
    t82348_tp = t5809_g("!l:A list. set_of_list l = {} <=> l = []")
    t82349_ar = (t82348_tp, t82347_tp)
    t9927_g(t82349_ar)
end
# source sets.ml:4018:2113711
const t82350_g = let
    t82351_ar = t11388_g(PCons(t82262_g, PCons(t77448_g, PCons(t78651_g, NIL))))
    t82352_c = ((t6377_g))(t57470_g)
    t82353_ar = PCons(t82352_c, NIL)
    t82354_ar = t11320_g(t82353_ar)
    t82355_tp = (((t8548_g))(t82354_ar))(t82351_ar)
    t82356_tp = t5809_g("list_of_set {}:A list = []")
    t82357_ar = (t82356_tp, t82355_tp)
    t9927_g(t82357_ar)
end
# source sets.ml:4023:2113875
const t82358_g = let
    t82359_ar = ((t76218_g))(NIL)
    t82360_ar = t11388_g(PCons(t57328_g, PCons(t82221_g, PCons(t57420_g, PCons(t42965_g, PCons(t57386_g, PCons(t43185_g, NIL)))))))
    t82361_ar = ((t284_g))(t8567_g)
    t82362_ar = t9477_g(t82361_ar)
    t82363_ar = t11388_g(PCons(t57328_g, PCons(t78651_g, PCons(t77448_g, PCons(t76070_g, PCons(t43185_g, NIL))))))
    t82364_ar = t11320_g(PCons(t57386_g, NIL))
    t82365_ar = t9360_g(t54847_g)
    t82366_ar = t9360_g(t13627_g)
    t82367_ar = t11320_g(PCons(t82223_g, NIL))
    t82368_ar = (((t8548_g))(t9225_g))(t82367_ar)
    t82369_ar = (((t8548_g))(t82368_ar))(t82366_ar)
    t82370_ar = (((t8548_g))(t82369_ar))(t82365_ar)
    t82371_ar = (((t8548_g))(t82370_ar))(t82364_ar)
    t82372_ar = (((t8548_g))(t82371_ar))(t82363_ar)
    t82373_ar = (((t8548_g))(t82372_ar))(t9225_g)
    t82374_ar = (((t8548_g))(t82373_ar))(t57309_g)
    t82375_ar = (((t8548_g))(t82374_ar))(t82362_ar)
    t82376_ar = (((t8548_g))(t82375_ar))(t82360_ar)
    t82377_tp = (((t8548_g))(t82376_ar))(t82359_ar)
    t82378_tp = t5809_g("!a:A. list_of_set {a} = [a]")
    t82379_ar = (t82378_tp, t82377_tp)
    t9927_g(t82379_ar)
end
# source sets.ml:4037:2114552
const t82380_g = let
    t82381_ar = ((t1840_g))("INSERT")
    l82382_fn = ((t522_g))(t82381_ar)
    (t82383_a) -> begin
    @nospecialize t82383_a
        t82384_lv = ((l82382_fn))(t82383_a)
        l82385_l = getfield((t82384_lv), 1)
        l82386_n = getfield((t82384_lv), 2)
        t82387_bl = is_const(l82386_n)
        t82388_br = false
        if t82387_bl
            t82389_ar = dest_const(l82386_n)
            t82390_ar = ml_fst(t82389_ar)
            t82388_br = ml_eq(t82390_ar, "EMPTY")
        end
        t82391_ifr = nothing
        if (t82388_br)
            t82391_ifr = l82385_l
        else
            t82391_ifr = ml_failwith("dest_setenum: not a finite set enumeration")
        end
    return t82391_ifr
end
end
# source sets.ml:4043:2114787
const t82392_g = let
    ((t416_g))(t82380_g)
end
# source sets.ml:4045:2114824
const t82393_g = let
    l82394_insert_atm = t5809_g("(INSERT):A->(A->bool)->(A->bool)")
    l82395_nil_atm = t5809_g("(EMPTY):A->bool")
    (t82396_a) -> begin
    @nospecialize t82396_a
        l82397_l = getfield((t82396_a), 1)
        l82398_ty = getfield((t82396_a), 2)
        l82399_insert_tm = inst(PCons((l82398_ty, aty), NIL), l82394_insert_atm)
        l82400_nil_tm = inst(PCons((l82398_ty, aty), NIL), l82395_nil_atm)
        t82401_ar = ((t2126_g))(l82399_insert_tm)
    return t450_g(t82401_ar, l82397_l, l82400_nil_tm)
end
end
# source sets.ml:4053:2115079
function t82402_g(t82403_a)
    @nospecialize t82403_a
    t82404_ar = t325_g(t82403_a)
    t82405_tp = type_of(t82404_ar)
    t82406_ar = (t82403_a, t82405_tp)
    return ((t82393_g))(t82406_ar)
end
# source sets.ml:4059:2115367
const t82407_g = let
    t82408_ar = t5809_g("pairwise r (s:A->bool) <=> !x y. x IN s /\\ y IN s /\\ ~(x = y) ==> r x y")
    ((t41122_g))(t82408_ar)
end
# source sets.ml:4062:2115476
const t82409_g = let
    t82410_ar = t17435_g(NIL)
    t82411_ar = t11320_g(PCons(t82407_g, PCons(t76070_g, NIL)))
    t82412_tp = (((t8548_g))(t82411_ar))(t82410_ar)
    t82413_tp = t5809_g("!r:A->A->bool. pairwise r {} <=> T")
    t82414_ar = (t82413_tp, t82412_tp)
    t9927_g(t82414_ar)
end
# source sets.ml:4066:2115602
const t82415_g = let
    t82416_ar = t17435_g(NIL)
    t82417_ar = t11320_g(PCons(t82407_g, PCons(t76112_g, NIL)))
    t82418_tp = (((t8548_g))(t82417_ar))(t82416_ar)
    t82419_tp = t5809_g("!r x:A. pairwise r {x} <=> T")
    t82420_ar = (t82419_tp, t82418_tp)
    t9927_g(t82420_ar)
end
# source sets.ml:4070:2115716
const t82421_g = let
    t82422_ar = ((t76218_g))(NIL)
    t82423_ar = t11320_g(PCons(t82407_g, NIL))
    t82424_tp = (((t8548_g))(t82423_ar))(t82422_ar)
    t82425_tp = t5809_g("!P Q s:A->bool.\n        pairwise P s /\\\n        (!x y. x IN s /\\ y IN s /\\ P x y /\\ ~(x = y) ==> Q x y)\n        ==> pairwise Q s")
    t82426_ar = (t82425_tp, t82424_tp)
    t9927_g(t82426_ar)
end
# source sets.ml:4077:2115918
const t82427_g = let
    t82428_ar = ((t76218_g))(NIL)
    t82429_ar = t11320_g(PCons(t82407_g, NIL))
    t82430_tp = (((t8548_g))(t82429_ar))(t82428_ar)
    t82431_tp = t5809_g("!(r:A->A->bool) s t. pairwise r s /\\ t SUBSET s ==> pairwise r t")
    t82432_ar = (t82431_tp, t82430_tp)
    t9927_g(t82432_ar)
end
# source sets.ml:4081:2116057
const t82433_g = let
    t82434_ar = ((t76218_g))(NIL)
    t82435_ar = t11320_g(PCons(t82407_g, NIL))
    t82436_tp = (((t8548_g))(t82435_ar))(t82434_ar)
    t82437_tp = t5809_g("!R R' s. pairwise R s /\\ pairwise R' s <=>\n            pairwise (\\x y:A. R x y /\\ R' x y) s")
    t82438_ar = (t82437_tp, t82436_tp)
    t9927_g(t82438_ar)
end
# source sets.ml:4086:2116222
const t82439_g = let
    t82440_ar = t17435_g(NIL)
    t82441_ar = t11320_g(PCons(t82407_g, PCons(t76098_g, NIL)))
    t82442_tp = (((t8548_g))(t82441_ar))(t82440_ar)
    t82443_tp = t5809_g("!r x s.\n        pairwise r (x INSERT s) <=>\n        (!y:A. y IN s /\\ ~(y = x) ==> r x y /\\ r y x) /\\\n        pairwise r s")
    t82444_ar = (t82443_tp, t82442_tp)
    t9927_g(t82444_ar)
end
# source sets.ml:4093:2116433
const t82445_g = let
    t82446_ar = t17435_g(NIL)
    t82447_ar = t11320_g(PCons(t82439_g, NIL))
    t82448_tp = (((t8548_g))(t82447_ar))(t82446_ar)
    t82449_tp = t5809_g("!r (x:A) s.\n        (!y. y IN s ==> (r x y <=> r y x))\n        ==> (pairwise r (x INSERT s) <=>\n             (!y. y IN s /\\ ~(y = x) ==> r x y) /\\ pairwise r s)")
    t82450_ar = (t82449_tp, t82448_tp)
    t9927_g(t82450_ar)
end
# source sets.ml:4100:2116689
const t82451_g = let
    t82452_ar = t17435_g(NIL)
    t82453_ar = t11320_g(PCons(t82407_g, PCons(t76116_g, NIL)))
    t82454_tp = (((t8548_g))(t82453_ar))(t82452_ar)
    t82455_tp = t5809_g("!r (f:A->B).\n        pairwise r (IMAGE f s) <=>\n        pairwise (\\x y. ~(f x = f y) ==> r (f x) (f y)) s")
    t82456_ar = (t82455_tp, t82454_tp)
    t9927_g(t82456_ar)
end
# source sets.ml:4106:2116882
const t82457_g = let
    t82458_ar = ((t76218_g))(NIL)
    t82459_ar = t11320_g(PCons(t82407_g, NIL))
    t82460_tp = (((t8548_g))(t82459_ar))(t82458_ar)
    t82461_tp = t5809_g("!R s t. pairwise R (s UNION t) <=>\n           pairwise R s /\\ pairwise R t /\\\n           (!x y:A. x IN s DIFF t /\\ y IN t DIFF s ==> R x y /\\ R y x)")
    t82462_ar = (t82461_tp, t82460_tp)
    t9927_g(t82462_ar)
end
# source sets.ml:4112:2117106
const t82463_g = let
    t82464_ar = ((t76218_g))(NIL)
    t82465_ar = t11320_g(PCons(t82407_g, NIL))
    t82466_tp = (((t8548_g))(t82465_ar))(t82464_ar)
    t82467_tp = t5809_g("!R:A->A->bool c.\n        (!s. s IN c ==> pairwise R s) /\\\n        (!s t. s IN c /\\ t IN c ==> s SUBSET t \\/ t SUBSET s)\n        ==> pairwise R (UNIONS c)")
    t82468_ar = (t82467_tp, t82466_tp)
    t9927_g(t82468_ar)
end
# source sets.ml:4119:2117342
const t82469_g = let
    t82470_ar = ((t17434_g))(NIL)
    t82471_c = (((t8824_g))(t76218_g))(NIL)
    t82472_ar = PCons(t82471_c, PCons(t8567_g, NIL))
    t82473_ar = (((t8549_g))(t9267_g))(t82472_ar)
    t82474_ar = ((t8574_g))(t82473_ar)
    t82475_ar = t9571_g(t9360_g)
    t82476_ar = ((t8574_g))(t9550_g)
    t82477_ar = t11320_g(PCons(t76043_g, PCons(t76094_g, NIL)))
    t82478_ar = t11261_g(t282_g, PCons(t82407_g, NIL))
    t82479_ar = (((t301_g))(t9046_g))(t82478_ar)
    t82480_ar = t9571_g(t82479_ar)
    t82481_ar = t11320_g(PCons(t76043_g, PCons(t76761_g, PCons(t76757_g, PCons(t76162_g, NIL)))))
    t82482_ar = (((t8548_g))(t82481_ar))(t82480_ar)
    t82483_ar = (((t8548_g))(t82482_ar))(t82477_ar)
    t82484_ar = (((t8548_g))(t82483_ar))(t82476_ar)
    t82485_ar = (((t8548_g))(t82484_ar))(t82475_ar)
    t82486_ar = (((t8548_g))(t82485_ar))(t82474_ar)
    t82487_c = (((t8548_g))(t82486_ar))(t82470_ar)
    t82488_c = PCons(t82487_c, NIL)
    t82489_ar = (((t8824_g))(t76218_g))(NIL)
    t82490_c = ((t6377_g))(t76777_g)
    t82491_ar = PCons(t82490_c, NIL)
    t82492_ar = t11320_g(t82491_ar)
    t82493_ar = (((t8548_g))(t82492_ar))(t8963_g)
    t82494_c = (((t8548_g))(t82493_ar))(t82489_ar)
    t82495_ar = PCons(t82494_c, t82488_c)
    t82496_ar = t5809_g("t UNION u = s /\\ DISJOINT t u ==> s DIFF t = u")
    t82497_ar = t76249_g(t82496_ar)
    t82498_ar = t9360_g(t82497_ar)
    t82499_ar = ((t8574_g))(t9550_g)
    t82500_ar = (((t8548_g))(t82499_ar))(t82498_ar)
    t82501_ar = (((t8548_g))(t82500_ar))(t9267_g)
    t82502_tp = (((t8549_g))(t82501_ar))(t82495_ar)
    t82503_tp = t5809_g("!s t:(A->bool)->bool.\n        pairwise DISJOINT s /\\ t SUBSET s\n        ==> UNIONS s DIFF UNIONS t = UNIONS(s DIFF t)")
    t82504_ar = (t82503_tp, t82502_tp)
    t9927_g(t82504_ar)
end
# source sets.ml:4133:2118014
const t82505_g = let
    t82506_c = (((t8824_g))(t76218_g))(NIL)
    t82507_c = PCons(t82506_c, NIL)
    t82508_c = ((t17434_g))(NIL)
    t82509_ar = PCons(t82508_c, t82507_c)
    t82510_ar = ((t11330_g))(NIL)
    t82511_ar = t5809_g("u:A->bool = v")
    t82512_ar = t13728_g(t82511_ar)
    t82513_c = t5809_g("v:A->bool")
    t82514_c = PCons(t82513_c, NIL)
    t82515_c = t5809_g("u:A->bool")
    t82516_ar = PCons(t82515_c, t82514_c)
    t82517_ar = ((t6823_g))(t82516_ar)
    t82518_ar = (((t301_g))(t9046_g))(t82517_ar)
    t82519_ar = t9571_g(t82518_ar)
    t82520_c = t5809_g("v:A->bool")
    t82521_c = PCons(t82520_c, NIL)
    t82522_c = t5809_g("u:A->bool")
    t82523_ar = PCons(t82522_c, t82521_c)
    t82524_ar = t8592_g(t9222_g, t82523_ar)
    t82525_c = t17435_g(NIL)
    t82526_c = PCons(t82525_c, NIL)
    t82527_c = t11320_g(PCons(t11723_g, NIL))
    t82528_ar = PCons(t82527_c, t82526_c)
    t82529_ar = t11320_g(PCons(t11705_g, NIL))
    t82530_ar = t5809_g("z:A")
    t82531_ar = ((t9222_g))(t82530_ar)
    t82532_ar = t11320_g(PCons(t82407_g, PCons(t76082_g, PCons(t76086_g, PCons(t76003_g, PCons(t76078_g, NIL))))))
    t82533_ar = t11311_g(t5977_g, PCons(t75995_g, NIL))
    t82534_ar = t11320_g(PCons(t76761_g, PCons(t76930_g, PCons(t76174_g, NIL))))
    t82535_ar = ((t8574_g))(t9225_g)
    t82536_ar = (((t8548_g))(t82535_ar))(t82534_ar)
    t82537_ar = (((t8548_g))(t82536_ar))(t82533_ar)
    t82538_ar = (((t8548_g))(t82537_ar))(t82532_ar)
    t82539_ar = (((t8548_g))(t82538_ar))(t9020_g)
    t82540_ar = (((t8548_g))(t82539_ar))(t82531_ar)
    t82541_ar = (((t8548_g))(t82540_ar))(t82529_ar)
    t82542_ar = (((t8548_g))(t82541_ar))(t9062_g)
    t82543_ar = (((t8549_g))(t82542_ar))(t82528_ar)
    t82544_ar = (((t8548_g))(t82543_ar))(t82524_ar)
    t82545_ar = (((t8548_g))(t82544_ar))(t9550_g)
    t82546_ar = (((t8548_g))(t82545_ar))(t82519_ar)
    t82547_ar = (((t8548_g))(t82546_ar))(t82512_ar)
    t82548_ar = (((t8548_g))(t82547_ar))(t82510_ar)
    t82549_tp = (((t8549_g))(t82548_ar))(t82509_ar)
    t82550_tp = t5809_g("!s t:(A->bool)->bool.\n        pairwise DISJOINT (s UNION t)\n        ==> UNIONS s INTER UNIONS t = UNIONS(s INTER t)")
    t82551_ar = (t82550_tp, t82549_tp)
    t9927_g(t82551_ar)
end
# source sets.ml:4148:2118758
const t82552_g = let
    t82553_ar = t17435_g(NIL)
    t82554_ar = t11320_g(PCons(t76104_g, PCons(t76094_g, NIL)))
    t82555_ar = t11261_g(t282_g, PCons(t76352_g, NIL))
    t82556_ar = (((t301_g))(t9046_g))(t6576_g)
    t82557_ar = (((t301_g))(t82556_ar))(t82555_ar)
    t82558_ar = ((t8739_g))(t82557_ar)
    t82559_ar = t11320_g(PCons(t76757_g, NIL))
    t82560_c = t9477_g(t8981_g)
    t82561_c = PCons(t82560_c, NIL)
    t82562_c = (((t8824_g))(t76218_g))(NIL)
    t82563_ar = PCons(t82562_c, t82561_c)
    t82564_ar = (((t301_g))(t5817_g))(rand)
    t82565_ar = (((t8158_g))(t82564_ar))(t82469_g)
    t82566_ar = (((t301_g))(t9046_g))(t82565_ar)
    t82567_ar = (((t301_g))(t82566_ar))(t5817_g)
    t82568_ar = (((t301_g))(t82567_ar))(rand)
    t82569_ar = (((t301_g))(t82568_ar))(ml_snd)
    t82570_ar = ((t296_g))(t82569_ar)
    t82571_c = (((t8824_g))(t76218_g))(NIL)
    t82572_ar = PCons(t82571_c, PCons(t8567_g, NIL))
    t82573_ar = t5809_g("u SUBSET v /\\ ~(v DIFF u = {}) ==> u PSUBSET v")
    t82574_ar = t76249_g(t82573_ar)
    t82575_ar = t9360_g(t82574_ar)
    t82576_ar = ((t8574_g))(t9550_g)
    t82577_ar = (((t8548_g))(t82576_ar))(t82575_ar)
    t82578_ar = (((t8548_g))(t82577_ar))(t9267_g)
    t82579_ar = (((t8549_g))(t82578_ar))(t82572_ar)
    t82580_ar = (((t8548_g))(t82579_ar))(t82570_ar)
    t82581_ar = (((t8548_g))(t82580_ar))(t9693_g)
    t82582_ar = (((t8549_g))(t82581_ar))(t82563_ar)
    t82583_ar = (((t8548_g))(t82582_ar))(t82559_ar)
    t82584_ar = (((t8548_g))(t82583_ar))(t82558_ar)
    t82585_ar = (((t8548_g))(t82584_ar))(t82554_ar)
    t82586_tp = (((t8548_g))(t82585_ar))(t82553_ar)
    t82587_tp = t5809_g("!u v:(A->bool)->bool.\n        pairwise DISJOINT v /\\ u PSUBSET (v DELETE {})\n        ==> UNIONS u PSUBSET UNIONS v")
    t82588_ar = (t82587_tp, t82586_tp)
    t9927_g(t82588_ar)
end
# source sets.ml:4166:2119639
const t82589_evalres = let
    t82590_d = ((t2905_g))(("UNION_OF", (20, "right")))
    nothing
end
# source sets.ml:4167:2119681
const t82591_evalres = let
    t82592_d = ((t2905_g))(("INTERSECTION_OF", (20, "right")))
    nothing
end
# source sets.ml:4169:2119731
const t82593_g = let
    t82594_ar = t5809_g("P UNION_OF Q =\n   \\s:A->bool. ?u. P u /\\ (!c. c IN u ==> Q c) /\\ UNIONS u = s")
    ((t41122_g))(t82594_ar)
end
# source sets.ml:4173:2119845
const t82595_g = let
    t82596_ar = t5809_g("P INTERSECTION_OF Q =\n   \\s:A->bool. ?u. P u /\\ (!c. c IN u ==> Q c) /\\ INTERS u = s")
    ((t41122_g))(t82596_ar)
end
# source sets.ml:4177:2119973
const t82597_g = let
    t82598_ar = ((t11397_g))(PCons(t76737_g, PCons(t76112_g, NIL)))
    t82599_ar = t5809_g("{s:A->bool}")
    t82600_ar = ((t9224_g))(t82599_ar)
    t82601_ar = t11320_g(PCons(t82593_g, NIL))
    t82602_ar = ((t8574_g))(t9550_g)
    t82603_ar = (((t8548_g))(t82602_ar))(t82601_ar)
    t82604_ar = (((t8548_g))(t82603_ar))(t82600_ar)
    t82605_tp = (((t8548_g))(t82604_ar))(t82598_ar)
    t82606_tp = t5809_g("!P Q s:A->bool. P {s} /\\ Q s ==> (P UNION_OF Q) s")
    t82607_ar = (t82606_tp, t82605_tp)
    t9927_g(t82607_ar)
end
# source sets.ml:4182:2120172
const t82608_g = let
    t82609_ar = ((t11397_g))(PCons(t76819_g, PCons(t76112_g, NIL)))
    t82610_ar = t5809_g("{s:A->bool}")
    t82611_ar = ((t9224_g))(t82610_ar)
    t82612_ar = t11320_g(PCons(t82595_g, NIL))
    t82613_ar = ((t8574_g))(t9550_g)
    t82614_ar = (((t8548_g))(t82613_ar))(t82612_ar)
    t82615_ar = (((t8548_g))(t82614_ar))(t82611_ar)
    t82616_tp = (((t8548_g))(t82615_ar))(t82609_ar)
    t82617_tp = t5809_g("!P Q s:A->bool. P {s} /\\ Q s ==> (P INTERSECTION_OF Q) s")
    t82618_ar = (t82617_tp, t82616_tp)
    t9927_g(t82618_ar)
end
# source sets.ml:4187:2120392
const t82619_g = let
    t82620_ar = t17435_g(NIL)
    t82621_ar = t11320_g(PCons(t82593_g, NIL))
    t82622_tp = (((t8548_g))(t82621_ar))(t82620_ar)
    t82623_tp = t5809_g("!P Q Q' s:A->bool.\n        (P UNION_OF Q) s /\\ (!x. Q x ==> Q' x) ==> (P UNION_OF Q') s")
    t82624_ar = (t82623_tp, t82622_tp)
    t9927_g(t82624_ar)
end
# source sets.ml:4192:2120556
const t82625_g = let
    t82626_ar = t17435_g(NIL)
    t82627_ar = t11320_g(PCons(t82595_g, NIL))
    t82628_tp = (((t8548_g))(t82627_ar))(t82626_ar)
    t82629_tp = t5809_g("!P Q Q' s:A->bool.\n        (P INTERSECTION_OF Q) s /\\ (!x. Q x ==> Q' x)\n        ==> (P INTERSECTION_OF Q') s")
    t82630_ar = (t82629_tp, t82628_tp)
    t9927_g(t82630_ar)
end
# source sets.ml:4198:2120756
const t82631_g = let
    t82632_ar = t17435_g(NIL)
    t82633_ar = t11320_g(PCons(t82593_g, NIL))
    t82634_tp = (((t8548_g))(t82633_ar))(t82632_ar)
    t82635_tp = t5809_g("(!s:A->bool. (P UNION_OF Q) s ==> R s) <=>\n   (!t. P t /\\ (!c. c IN t ==> Q c) ==> R(UNIONS t))")
    t82636_ar = (t82635_tp, t82634_tp)
    t9927_g(t82636_ar)
end
# source sets.ml:4203:2120930
const t82637_g = let
    t82638_ar = t17435_g(NIL)
    t82639_ar = t11320_g(PCons(t82595_g, NIL))
    t82640_tp = (((t8548_g))(t82639_ar))(t82638_ar)
    t82641_tp = t5809_g("(!s:A->bool. (P INTERSECTION_OF Q) s ==> R s) <=>\n   (!t. P t /\\ (!c. c IN t ==> Q c) ==> R(INTERS t))")
    t82642_ar = (t82641_tp, t82640_tp)
    t9927_g(t82642_ar)
end
# source sets.ml:4208:2121125
const t82643_g = let
    t82644_ar = ((t11330_g))(PCons(t76733_g, PCons(t76070_g, NIL)))
    t82645_ar = t5809_g("{}:(A->bool)->bool")
    t82646_ar = ((t9224_g))(t82645_ar)
    t82647_ar = t11320_g(PCons(t82593_g, NIL))
    t82648_ar = ((t8574_g))(t9550_g)
    t82649_ar = (((t8548_g))(t82648_ar))(t82647_ar)
    t82650_ar = (((t8548_g))(t82649_ar))(t82646_ar)
    t82651_tp = (((t8548_g))(t82650_ar))(t82644_ar)
    t82652_tp = t5809_g("!P Q:(A->bool)->bool. P {} ==> (P UNION_OF Q) {}")
    t82653_ar = (t82652_tp, t82651_tp)
    t9927_g(t82653_ar)
end
# source sets.ml:4214:2121342
const t82654_g = let
    t82655_ar = ((t11330_g))(PCons(t76815_g, PCons(t76070_g, NIL)))
    t82656_ar = t5809_g("{}:(A->bool)->bool")
    t82657_ar = ((t9224_g))(t82656_ar)
    t82658_ar = t11320_g(PCons(t82595_g, NIL))
    t82659_ar = ((t8574_g))(t9550_g)
    t82660_ar = (((t8548_g))(t82659_ar))(t82658_ar)
    t82661_ar = (((t8548_g))(t82660_ar))(t82657_ar)
    t82662_tp = (((t8548_g))(t82661_ar))(t82655_ar)
    t82663_tp = t5809_g("!P Q:(A->bool)->bool. P {} ==> (P INTERSECTION_OF Q) UNIV")
    t82664_ar = (t82663_tp, t82662_tp)
    t9927_g(t82664_ar)
end
# source sets.ml:4224:2121823
const t82665_g = let
    t82666_ar = t5809_g("ARBITRARY (s:(A->bool)->bool) <=> T")
    ((t41122_g))(t82666_ar)
end
# source sets.ml:4227:2121896
const t82667_g = let
    t82668_ar = (((t8824_g))(t76218_g))(NIL)
    t82669_ar = t5809_g("{u:A->bool | u IN B /\\ u SUBSET s}")
    t82670_ar = ((t9224_g))(t82669_ar)
    t82671_ar = t11320_g(PCons(t82665_g, PCons(t82593_g, NIL)))
    t82672_ar = t5809_g("s:A->bool")
    t82673_ar = ((t9222_g))(t82672_ar)
    t82674_c = ((t76218_g))(NIL)
    t82675_ar = PCons(t82674_c, PCons(t8567_g, NIL))
    t82676_ar = t11320_g(PCons(t82631_g, PCons(t82665_g, NIL)))
    t82677_ar = t5809_g("(p <=> q) <=> (p ==> q) /\\ (q ==> p)")
    t82678_c = ((t14044_g))(t82677_ar)
    t82679_c = PCons(t82678_c, NIL)
    t82680_ar = PCons(t11669_g, t82679_c)
    t82681_ar = t11320_g(t82680_ar)
    t82682_ar = (((t8548_g))(t9225_g))(t82681_ar)
    t82683_ar = (((t8548_g))(t82682_ar))(t82676_ar)
    t82684_ar = (((t8548_g))(t82683_ar))(t9267_g)
    t82685_ar = (((t8549_g))(t82684_ar))(t82675_ar)
    t82686_ar = (((t8548_g))(t82685_ar))(t82673_ar)
    t82687_ar = (((t8548_g))(t82686_ar))(t9020_g)
    t82688_ar = (((t8548_g))(t82687_ar))(t82671_ar)
    t82689_ar = (((t8548_g))(t82688_ar))(t82670_ar)
    t82690_tp = (((t8548_g))(t82689_ar))(t82668_ar)
    t82691_tp = t5809_g("!B s:A->bool.\n        (ARBITRARY UNION_OF B) s <=>\n        !x. x IN s ==>  ?u. u IN B /\\ x IN u /\\ u SUBSET s")
    t82692_ar = (t82691_tp, t82690_tp)
    t9927_g(t82692_ar)
end
# source sets.ml:4239:2122389
const t82693_g = let
    t82694_tp = t11388_g(PCons(t82643_g, PCons(t82665_g, NIL)))
    t82695_tp = t5809_g("!P:(A->bool)->bool. (ARBITRARY UNION_OF P) {}")
    t82696_ar = (t82695_tp, t82694_tp)
    t9927_g(t82696_ar)
end
# source sets.ml:4243:2122519
const t82697_g = let
    t82698_tp = t11388_g(PCons(t82654_g, PCons(t82665_g, NIL)))
    t82699_tp = t5809_g("!P:(A->bool)->bool. (ARBITRARY INTERSECTION_OF P) UNIV")
    t82700_ar = (t82699_tp, t82698_tp)
    t9927_g(t82700_ar)
end
# source sets.ml:4247:2122672
const t82701_g = let
    t82702_tp = t11388_g(PCons(t82597_g, PCons(t82665_g, NIL)))
    t82703_tp = t5809_g("!P s:A->bool. P s ==> (ARBITRARY UNION_OF P) s")
    t82704_ar = (t82703_tp, t82702_tp)
    t9927_g(t82704_ar)
end
# source sets.ml:4251:2122799
const t82705_g = let
    t82706_tp = t11388_g(PCons(t82608_g, PCons(t82665_g, NIL)))
    t82707_tp = t5809_g("!P s:A->bool. P s ==> (ARBITRARY INTERSECTION_OF P) s")
    t82708_ar = (t82707_tp, t82706_tp)
    t9927_g(t82708_ar)
end
# source sets.ml:4255:2122947
const t82709_g = let
    t82710_ar = ((t11330_g))(PCons(t76867_g, PCons(t76562_g, NIL)))
    t82711_ar = t5809_g("{f y | y IN IMAGE g s} = IMAGE (\\x. f(g x)) s")
    t82712_c = t76249_g(t82711_ar)
    t82713_ar = PCons(t82712_c, NIL)
    t82714_ar = t11320_g(t82713_ar)
    t82715_ar = t11326_g(PCons(t77040_g, PCons(t77032_g, NIL)))
    t82716_ar = ((t11397_g))(PCons(t82665_g, PCons(t76150_g, PCons(t76562_g, NIL))))
    t82717_ar = t5809_g("IMAGE (\\c. (:A) DIFF c) u")
    t82718_ar = ((t9224_g))(t82717_ar)
    t82719_ar = t5809_g("u:(A->bool)->bool")
    t82720_ar = (((t9480_g))(t82719_ar))(t9517_g)
    t82721_ar = t9477_g(t82720_ar)
    t82722_ar = t11320_g(PCons(t82593_g, PCons(t82595_g, NIL)))
    t82723_ar = ((t8574_g))(t9225_g)
    t82724_ar = (((t8548_g))(t82723_ar))(t82722_ar)
    t82725_ar = (((t8548_g))(t82724_ar))(t9062_g)
    t82726_ar = (((t8548_g))(t82725_ar))(t82721_ar)
    t82727_ar = (((t8548_g))(t82726_ar))(t82718_ar)
    t82728_ar = (((t8548_g))(t82727_ar))(t82716_ar)
    t82729_ar = (((t8548_g))(t82728_ar))(t82715_ar)
    t82730_ar = (((t8548_g))(t82729_ar))(t82714_ar)
    t82731_tp = (((t8548_g))(t82730_ar))(t82710_ar)
    t82732_tp = t5809_g("!P s. (ARBITRARY UNION_OF P) s <=>\n         (ARBITRARY INTERSECTION_OF (\\s. P((:A) DIFF s))) ((:A) DIFF s)")
    t82733_ar = (t82732_tp, t82731_tp)
    t9927_g(t82733_ar)
end
# source sets.ml:4267:2123534
const t82734_g = let
    t82735_ar = t11320_g(PCons(t13483_g, PCons(t76562_g, NIL)))
    t82736_ar = t11320_g(PCons(t82709_g, NIL))
    t82737_tp = (((t8548_g))(t82736_ar))(t82735_ar)
    t82738_tp = t5809_g("!P s. (ARBITRARY INTERSECTION_OF P) s <=>\n         (ARBITRARY UNION_OF (\\s. P((:A) DIFF s))) ((:A) DIFF s)")
    t82739_ar = (t82738_tp, t82737_tp)
    t9927_g(t82739_ar)
end
# source sets.ml:4273:2123784
const t82740_g = let
    t82741_ar = (((t8824_g))(t76218_g))(NIL)
    t82742_ar = t11320_g(PCons(t76168_g, NIL))
    t82743_c = t11320_g(PCons(t76174_g, NIL))
    t82744_c = PCons(t82743_c, NIL)
    t82745_c = (((t8824_g))(t76218_g))(NIL)
    t82746_ar = PCons(t82745_c, t82744_c)
    t82747_ar = t11320_g(PCons(t76150_g, PCons(t76162_g, NIL)))
    t82748_ar = ((t11397_g))(PCons(t82665_g, NIL))
    t82749_ar = t5809_g("IMAGE SND {s,t | s IN u /\\ t IN (f:(A->bool)->(A->bool)->bool) s}")
    t82750_ar = ((t9224_g))(t82749_ar)
    t82751_ar = t5809_g("f:(A->bool)->(A->bool)->bool")
    t82752_ar = ((t9222_g))(t82751_ar)
    t82753_ar = t11320_g(PCons(t14127_g, PCons(t11723_g, NIL)))
    t82754_ar = (((t301_g))(t5990_g))(t6261_g)
    t82755_ar = t11311_g(t82754_ar, PCons(t13922_g, NIL))
    t82756_ar = (((t301_g))(t8981_g))(t5870_g)
    t82757_ar = (((t9434_g))(t9046_g))(t82756_ar)
    t82758_ar = t9477_g(t82757_ar)
    t82759_ar = (((t9434_g))(t8694_g))(t9046_g)
    t82760_ar = t9477_g(t82759_ar)
    t82761_ar = t5809_g("u:(A->bool)->bool")
    t82762_ar = ((t9222_g))(t82761_ar)
    t82763_ar = t11320_g(PCons(t82593_g, PCons(t11723_g, NIL)))
    t82764_ar = t11320_g(PCons(t82701_g, NIL))
    t82765_ar = t5809_g("s:A->bool")
    t82766_ar = ((t9222_g))(t82765_ar)
    t82767_ar = t11320_g(PCons(t13527_g, NIL))
    t82768_ar = (((t8548_g))(t9225_g))(t82767_ar)
    t82769_ar = (((t8548_g))(t82768_ar))(t82766_ar)
    t82770_ar = (((t8548_g))(t82769_ar))(t9062_g)
    t82771_ar = (((t8548_g))(t82770_ar))(t82764_ar)
    t82772_ar = (((t8548_g))(t82771_ar))(t82763_ar)
    t82773_ar = (((t8548_g))(t82772_ar))(t82762_ar)
    t82774_ar = (((t8548_g))(t82773_ar))(t82760_ar)
    t82775_ar = (((t8548_g))(t82774_ar))(t82758_ar)
    t82776_ar = (((t8548_g))(t82775_ar))(t82755_ar)
    t82777_ar = (((t8548_g))(t82776_ar))(t82753_ar)
    t82778_ar = (((t8548_g))(t82777_ar))(t82752_ar)
    t82779_ar = (((t8548_g))(t82778_ar))(t9020_g)
    t82780_ar = (((t8548_g))(t82779_ar))(t82750_ar)
    t82781_ar = (((t8548_g))(t82780_ar))(t82748_ar)
    t82782_ar = (((t8548_g))(t82781_ar))(t82747_ar)
    t82783_ar = (((t8548_g))(t82782_ar))(t9267_g)
    t82784_ar = (((t8549_g))(t82783_ar))(t82746_ar)
    t82785_ar = (((t8548_g))(t82784_ar))(t82742_ar)
    t82786_tp = (((t8548_g))(t82785_ar))(t82741_ar)
    t82787_tp = t5809_g("!P:(A->bool)->bool.\n        ARBITRARY UNION_OF ARBITRARY UNION_OF P = ARBITRARY UNION_OF P")
    t82788_ar = (t82787_tp, t82786_tp)
    t9927_g(t82788_ar)
end
# source sets.ml:4292:2124730
const t82789_g = let
    t82790_ar = t11320_g(PCons(t82740_g, NIL))
    t82791_c = ((t6377_g))(t13527_g)
    t82792_ar = PCons(t82791_c, PCons(t13483_g, NIL))
    t82793_c = (((t11270_g))(t82792_ar))(t82734_g)
    t82794_c = PCons(t82793_c, NIL)
    t82795_c = PCons(t13483_g, t82794_c)
    t82796_ar = PCons(t76562_g, t82795_c)
    t82797_ar = t11320_g(t82796_ar)
    t82798_tp = (((t8548_g))(t82797_ar))(t82790_ar)
    t82799_tp = t5809_g("!P:(A->bool)->bool.\n        ARBITRARY INTERSECTION_OF ARBITRARY INTERSECTION_OF P =\n        ARBITRARY INTERSECTION_OF P")
    t82800_ar = (t82799_tp, t82798_tp)
    t9927_g(t82800_ar)
end
# source sets.ml:4300:2125077
const t82801_g = let
    t82802_ar = ((t11330_g))(PCons(t82665_g, NIL))
    t82803_ar = t5809_g("u:(A->bool)->bool")
    t82804_ar = ((t9224_g))(t82803_ar)
    t82805_ar = t11320_g(NIL)
    t82806_ar = t11326_g(PCons(t82593_g, NIL))
    t82807_c = ((t6377_g))(t82740_g)
    t82808_ar = PCons(t82807_c, NIL)
    t82809_ar = t11326_g(t82808_ar)
    t82810_ar = ((t8574_g))(t9550_g)
    t82811_ar = (((t8548_g))(t82810_ar))(t82809_ar)
    t82812_ar = (((t8548_g))(t82811_ar))(t82806_ar)
    t82813_ar = (((t8548_g))(t82812_ar))(t82805_ar)
    t82814_ar = (((t8548_g))(t82813_ar))(t82804_ar)
    t82815_tp = (((t8548_g))(t82814_ar))(t82802_ar)
    t82816_tp = t5809_g("!P u:(A->bool)->bool.\n        (!s. s IN u ==> (ARBITRARY UNION_OF P) s)\n        ==> (ARBITRARY UNION_OF P) (UNIONS u)")
    t82817_ar = (t82816_tp, t82815_tp)
    t9927_g(t82817_ar)
end
# source sets.ml:4308:2125439
const t82818_g = let
    t82819_ar = t11320_g(PCons(t82665_g, PCons(t76070_g, NIL)))
    t82820_ar = ((t11330_g))(PCons(t82665_g, PCons(t76126_g, NIL)))
    t82821_ar = t9360_g(t82801_g)
    t82822_c = ((t6377_g))(t76741_g)
    t82823_ar = PCons(t82822_c, NIL)
    t82824_ar = t11320_g(t82823_ar)
    t82825_ar = ((t8574_g))(t9550_g)
    t82826_ar = (((t8548_g))(t82825_ar))(t82824_ar)
    t82827_ar = (((t8548_g))(t82826_ar))(t82821_ar)
    t82828_ar = (((t8548_g))(t82827_ar))(t82820_ar)
    t82829_tp = (((t8548_g))(t82828_ar))(t82819_ar)
    t82830_tp = t5809_g("!P s t:A->bool.\n        (ARBITRARY UNION_OF P) s /\\ (ARBITRARY UNION_OF P) t\n        ==> (ARBITRARY UNION_OF P) (s UNION t)")
    t82831_ar = (t82830_tp, t82829_tp)
    t9927_g(t82831_ar)
end
# source sets.ml:4317:2125802
const t82832_g = let
    t82833_ar = ((t11330_g))(PCons(t82665_g, NIL))
    t82834_ar = t5809_g("u:(A->bool)->bool")
    t82835_ar = ((t9224_g))(t82834_ar)
    t82836_ar = t11320_g(NIL)
    t82837_ar = t11326_g(PCons(t82595_g, NIL))
    t82838_c = ((t6377_g))(t82789_g)
    t82839_ar = PCons(t82838_c, NIL)
    t82840_ar = t11326_g(t82839_ar)
    t82841_ar = ((t8574_g))(t9550_g)
    t82842_ar = (((t8548_g))(t82841_ar))(t82840_ar)
    t82843_ar = (((t8548_g))(t82842_ar))(t82837_ar)
    t82844_ar = (((t8548_g))(t82843_ar))(t82836_ar)
    t82845_ar = (((t8548_g))(t82844_ar))(t82835_ar)
    t82846_tp = (((t8548_g))(t82845_ar))(t82833_ar)
    t82847_tp = t5809_g("!P u:(A->bool)->bool.\n        (!s. s IN u ==> (ARBITRARY INTERSECTION_OF P) s)\n        ==> (ARBITRARY INTERSECTION_OF P) (INTERS u)")
    t82848_ar = (t82847_tp, t82846_tp)
    t9927_g(t82848_ar)
end
# source sets.ml:4326:2126201
const t82849_g = let
    t82850_ar = t11320_g(PCons(t82665_g, PCons(t76070_g, NIL)))
    t82851_ar = ((t11330_g))(PCons(t82665_g, PCons(t76126_g, NIL)))
    t82852_ar = t9360_g(t82832_g)
    t82853_c = ((t6377_g))(t76823_g)
    t82854_ar = PCons(t82853_c, NIL)
    t82855_ar = t11320_g(t82854_ar)
    t82856_ar = ((t8574_g))(t9550_g)
    t82857_ar = (((t8548_g))(t82856_ar))(t82855_ar)
    t82858_ar = (((t8548_g))(t82857_ar))(t82852_ar)
    t82859_ar = (((t8548_g))(t82858_ar))(t82851_ar)
    t82860_tp = (((t8548_g))(t82859_ar))(t82850_ar)
    t82861_tp = t5809_g("!P s t:A->bool.\n        (ARBITRARY INTERSECTION_OF P) s /\\ (ARBITRARY INTERSECTION_OF P) t\n        ==> (ARBITRARY INTERSECTION_OF P) (s INTER t)")
    t82862_ar = (t82861_tp, t82860_tp)
    t9927_g(t82862_ar)
end
# source sets.ml:4335:2126599
const t82863_g = let
    t82864_ar = ((t8574_g))(t9550_g)
    t82865_ar = ((t11397_g))(PCons(t76930_g, PCons(t82665_g, PCons(t76150_g, NIL))))
    t82866_ar = t9360_g(t82801_g)
    t82867_ar = (((t8548_g))(t82866_ar))(t82865_ar)
    t82868_ar = (((t8548_g))(t82867_ar))(t82864_ar)
    t82869_ar = t8620_g(2, t82868_ar)
    t82870_ar = ((t11330_g))(PCons(t76761_g, NIL))
    t82871_ar = (((t301_g))(t9517_g))(t6377_g)
    t82872_ar = t9477_g(t82871_ar)
    t82873_ar = t11320_g(NIL)
    t82874_ar = (((t301_g))(t5990_g))(t6261_g)
    t82875_ar = t11311_g(t82874_ar, PCons(t82593_g, NIL))
    t82876_ar = ((t8574_g))(t9225_g)
    t82877_c = t17435_g(PCons(t82701_g, NIL))
    t82878_ar = PCons(t82877_c, PCons(t9020_g, NIL))
    t82879_ar = (((t8548_g))(t9225_g))(t9062_g)
    t82880_ar = (((t8549_g))(t82879_ar))(t82878_ar)
    t82881_ar = (((t8548_g))(t82880_ar))(t82876_ar)
    t82882_ar = (((t8548_g))(t82881_ar))(t82875_ar)
    t82883_ar = (((t8548_g))(t82882_ar))(t82873_ar)
    t82884_ar = (((t8548_g))(t82883_ar))(t82872_ar)
    t82885_ar = (((t8548_g))(t82884_ar))(t82870_ar)
    t82886_tp = (((t8548_g))(t82885_ar))(t82869_ar)
    t82887_tp = t5809_g("!P:(A->bool)->bool.\n        (!s t. (ARBITRARY UNION_OF P) s /\\ (ARBITRARY UNION_OF P) t\n               ==> (ARBITRARY UNION_OF P) (s INTER t)) <=>\n        (!s t. P s /\\ P t ==> (ARBITRARY UNION_OF P) (s INTER t))")
    t82888_ar = (t82887_tp, t82886_tp)
    t9927_g(t82888_ar)
end
# source sets.ml:4351:2127280
const t82889_g = let
    t82890_ar = t17435_g(PCons(t82701_g, NIL))
    t82891_ar = t11320_g(PCons(t82863_g, NIL))
    t82892_tp = (((t8548_g))(t82891_ar))(t82890_ar)
    t82893_tp = t5809_g("!P:(A->bool)->bool.\n        (!s t. P s /\\ P t ==> P(s INTER t))\n        ==> (!s t. (ARBITRARY UNION_OF P) s /\\ (ARBITRARY UNION_OF P) t\n                   ==> (ARBITRARY UNION_OF P) (s INTER t))")
    t82894_ar = (t82893_tp, t82892_tp)
    t9927_g(t82894_ar)
end
# source sets.ml:4359:2127605
const t82895_g = let
    t82896_ar = t11320_g(PCons(t76562_g, NIL))
    t82897_ar = t5809_g("(!s. P(UNIV DIFF s)) <=> (!s. P s)")
    t82898_c = t17440_g(PCons(t76562_g, NIL), t82897_ar)
    t82899_ar = PCons(t82898_c, NIL)
    t82900_ar = t11320_g(t82899_ar)
    t82901_ar = t5809_g("s INTER t = UNIV DIFF ((UNIV DIFF s) UNION (UNIV DIFF t))")
    t82902_c = t76249_g(t82901_ar)
    t82903_ar = PCons(t82902_c, NIL)
    t82904_ar = t11320_g(t82903_ar)
    t82905_ar = t11320_g(PCons(t82863_g, NIL))
    t82906_ar = t5809_g("(!s. P(UNIV DIFF s)) <=> (!s. P s)")
    t82907_c = t17440_g(PCons(t76562_g, NIL), t82906_ar)
    t82908_ar = PCons(t82907_c, NIL)
    t82909_ar = t11320_g(t82908_ar)
    t82910_ar = t5809_g("UNIV DIFF (s UNION t) = (UNIV DIFF s) INTER (UNIV DIFF t)")
    t82911_c = t76249_g(t82910_ar)
    t82912_ar = PCons(t82911_c, NIL)
    t82913_ar = t11320_g(t82912_ar)
    t82914_ar = t11326_g(PCons(t82734_g, NIL))
    t82915_ar = (((t8548_g))(t82914_ar))(t82913_ar)
    t82916_ar = (((t8548_g))(t82915_ar))(t82909_ar)
    t82917_ar = (((t8548_g))(t82916_ar))(t82905_ar)
    t82918_ar = (((t8548_g))(t82917_ar))(t82904_ar)
    t82919_ar = (((t8548_g))(t82918_ar))(t82900_ar)
    t82920_tp = (((t8548_g))(t82919_ar))(t82896_ar)
    t82921_tp = t5809_g("!P:(A->bool)->bool.\n        (!s t. (ARBITRARY INTERSECTION_OF P) s /\\\n               (ARBITRARY INTERSECTION_OF P) t\n               ==> (ARBITRARY INTERSECTION_OF P) (s UNION t)) <=>\n        (!s t. P s /\\ P t ==> (ARBITRARY INTERSECTION_OF P) (s UNION t))")
    t82922_ar = (t82921_tp, t82920_tp)
    t9927_g(t82922_ar)
end
# source sets.ml:4375:2128391
const t82923_g = let
    t82924_ar = t17435_g(PCons(t82705_g, NIL))
    t82925_ar = t11320_g(PCons(t82895_g, NIL))
    t82926_tp = (((t8548_g))(t82925_ar))(t82924_ar)
    t82927_tp = t5809_g("!P:(A->bool)->bool.\n        (!s t. P s /\\ P t ==> P(s UNION t))\n        ==> (!s t. (ARBITRARY INTERSECTION_OF P) s /\\\n                   (ARBITRARY INTERSECTION_OF P) t\n                   ==> (ARBITRARY INTERSECTION_OF P) (s UNION t))")
    t82928_ar = (t82927_tp, t82926_tp)
    t9927_g(t82928_ar)
end
# source sets.ml:4384:2128777
const t82929_g = let
    t82930_tp = t11388_g(PCons(t82643_g, PCons(t77448_g, NIL)))
    t82931_tp = t5809_g("!P:(A->bool)->bool. (FINITE UNION_OF P) {}")
    t82932_ar = (t82931_tp, t82930_tp)
    t9927_g(t82932_ar)
end
# source sets.ml:4388:2128904
const t82933_g = let
    t82934_tp = t11388_g(PCons(t82654_g, PCons(t77448_g, NIL)))
    t82935_tp = t5809_g("!P:(A->bool)->bool. (FINITE INTERSECTION_OF P) UNIV")
    t82936_ar = (t82935_tp, t82934_tp)
    t9927_g(t82936_ar)
end
# source sets.ml:4392:2129054
const t82937_g = let
    t82938_tp = t11388_g(PCons(t82597_g, PCons(t77583_g, NIL)))
    t82939_tp = t5809_g("!P s:A->bool. P s ==> (FINITE UNION_OF P) s")
    t82940_ar = (t82939_tp, t82938_tp)
    t9927_g(t82940_ar)
end
# source sets.ml:4396:2129177
const t82941_g = let
    t82942_tp = t11388_g(PCons(t82608_g, PCons(t77583_g, NIL)))
    t82943_tp = t5809_g("!P s:A->bool. P s ==> (FINITE INTERSECTION_OF P) s")
    t82944_ar = (t82943_tp, t82942_tp)
    t9927_g(t82944_ar)
end
# source sets.ml:4400:2129321
const t82945_g = let
    t82946_ar = ((t11330_g))(PCons(t76867_g, PCons(t76562_g, NIL)))
    t82947_ar = t5809_g("{f y | y IN IMAGE g s} = IMAGE (\\x. f(g x)) s")
    t82948_c = t76249_g(t82947_ar)
    t82949_ar = PCons(t82948_c, NIL)
    t82950_ar = t11320_g(t82949_ar)
    t82951_ar = t11326_g(PCons(t77040_g, PCons(t77032_g, NIL)))
    t82952_ar = ((t11397_g))(PCons(t77660_g, PCons(t76150_g, PCons(t76562_g, NIL))))
    t82953_ar = t5809_g("IMAGE (\\c. (:A) DIFF c) u")
    t82954_ar = ((t9224_g))(t82953_ar)
    t82955_ar = t5809_g("u:(A->bool)->bool")
    t82956_ar = (((t9480_g))(t82955_ar))(t9517_g)
    t82957_ar = t9477_g(t82956_ar)
    t82958_ar = t11320_g(PCons(t82593_g, PCons(t82595_g, NIL)))
    t82959_ar = ((t8574_g))(t9225_g)
    t82960_ar = (((t8548_g))(t82959_ar))(t82958_ar)
    t82961_ar = (((t8548_g))(t82960_ar))(t9062_g)
    t82962_ar = (((t8548_g))(t82961_ar))(t82957_ar)
    t82963_ar = (((t8548_g))(t82962_ar))(t82954_ar)
    t82964_ar = (((t8548_g))(t82963_ar))(t82952_ar)
    t82965_ar = (((t8548_g))(t82964_ar))(t82951_ar)
    t82966_ar = (((t8548_g))(t82965_ar))(t82950_ar)
    t82967_tp = (((t8548_g))(t82966_ar))(t82946_ar)
    t82968_tp = t5809_g("!P s. (FINITE UNION_OF P) s <=>\n         (FINITE INTERSECTION_OF (\\s. P((:A) DIFF s))) ((:A) DIFF s)")
    t82969_ar = (t82968_tp, t82967_tp)
    t9927_g(t82969_ar)
end
# source sets.ml:4412:2129902
const t82970_g = let
    t82971_ar = t11320_g(PCons(t13483_g, PCons(t76562_g, NIL)))
    t82972_ar = t11320_g(PCons(t82945_g, NIL))
    t82973_tp = (((t8548_g))(t82972_ar))(t82971_ar)
    t82974_tp = t5809_g("!P s. (FINITE INTERSECTION_OF P) s <=>\n         (FINITE UNION_OF (\\s. P((:A) DIFF s))) ((:A) DIFF s)")
    t82975_ar = (t82974_tp, t82973_tp)
    t9927_g(t82975_ar)
end
# source sets.ml:4418:2130140
const t82976_g = let
    t82977_ar = (((t8824_g))(t76218_g))(NIL)
    t82978_ar = t11320_g(PCons(t76168_g, NIL))
    t82979_c = t11320_g(PCons(t76174_g, NIL))
    t82980_c = PCons(t82979_c, NIL)
    t82981_c = (((t8824_g))(t76218_g))(NIL)
    t82982_ar = PCons(t82981_c, t82980_c)
    t82983_ar = t11320_g(PCons(t76150_g, PCons(t76162_g, NIL)))
    t82984_ar = ((t11397_g))(PCons(t77660_g, PCons(t80051_g, NIL)))
    t82985_ar = t5809_g("IMAGE SND {s,t | s IN u /\\ t IN (f:(A->bool)->(A->bool)->bool) s}")
    t82986_ar = ((t9224_g))(t82985_ar)
    t82987_ar = t5809_g("f:(A->bool)->(A->bool)->bool")
    t82988_ar = ((t9222_g))(t82987_ar)
    t82989_ar = t11320_g(PCons(t14127_g, PCons(t11723_g, NIL)))
    t82990_ar = (((t301_g))(t5990_g))(t6261_g)
    t82991_ar = t11311_g(t82990_ar, PCons(t13922_g, NIL))
    t82992_ar = (((t301_g))(t8981_g))(t5870_g)
    t82993_ar = (((t9434_g))(t9046_g))(t82992_ar)
    t82994_ar = t9477_g(t82993_ar)
    t82995_ar = (((t9434_g))(t8694_g))(t9046_g)
    t82996_ar = t9477_g(t82995_ar)
    t82997_ar = t5809_g("u:(A->bool)->bool")
    t82998_ar = ((t9222_g))(t82997_ar)
    t82999_ar = t11320_g(PCons(t82593_g, PCons(t11723_g, NIL)))
    t83000_ar = t11320_g(PCons(t82937_g, NIL))
    t83001_ar = t5809_g("s:A->bool")
    t83002_ar = ((t9222_g))(t83001_ar)
    t83003_ar = t11320_g(PCons(t13527_g, NIL))
    t83004_ar = (((t8548_g))(t9225_g))(t83003_ar)
    t83005_ar = (((t8548_g))(t83004_ar))(t83002_ar)
    t83006_ar = (((t8548_g))(t83005_ar))(t9062_g)
    t83007_ar = (((t8548_g))(t83006_ar))(t83000_ar)
    t83008_ar = (((t8548_g))(t83007_ar))(t82999_ar)
    t83009_ar = (((t8548_g))(t83008_ar))(t82998_ar)
    t83010_ar = (((t8548_g))(t83009_ar))(t82996_ar)
    t83011_ar = (((t8548_g))(t83010_ar))(t82994_ar)
    t83012_ar = (((t8548_g))(t83011_ar))(t82991_ar)
    t83013_ar = (((t8548_g))(t83012_ar))(t82989_ar)
    t83014_ar = (((t8548_g))(t83013_ar))(t82988_ar)
    t83015_ar = (((t8548_g))(t83014_ar))(t9020_g)
    t83016_ar = (((t8548_g))(t83015_ar))(t82986_ar)
    t83017_ar = (((t8548_g))(t83016_ar))(t82984_ar)
    t83018_ar = (((t8548_g))(t83017_ar))(t82983_ar)
    t83019_ar = (((t8548_g))(t83018_ar))(t9267_g)
    t83020_ar = (((t8549_g))(t83019_ar))(t82982_ar)
    t83021_ar = (((t8548_g))(t83020_ar))(t82978_ar)
    t83022_tp = (((t8548_g))(t83021_ar))(t82977_ar)
    t83023_tp = t5809_g("!P:(A->bool)->bool.\n        FINITE UNION_OF FINITE UNION_OF P = FINITE UNION_OF P")
    t83024_ar = (t83023_tp, t83022_tp)
    t9927_g(t83024_ar)
end
# source sets.ml:4437:2131100
const t83025_g = let
    t83026_ar = t11320_g(PCons(t82976_g, NIL))
    t83027_c = ((t6377_g))(t13527_g)
    t83028_ar = PCons(t83027_c, PCons(t13483_g, NIL))
    t83029_c = (((t11270_g))(t83028_ar))(t82970_g)
    t83030_c = PCons(t83029_c, NIL)
    t83031_c = PCons(t13483_g, t83030_c)
    t83032_ar = PCons(t76562_g, t83031_c)
    t83033_ar = t11320_g(t83032_ar)
    t83034_tp = (((t8548_g))(t83033_ar))(t83026_ar)
    t83035_tp = t5809_g("!P:(A->bool)->bool.\n        FINITE INTERSECTION_OF FINITE INTERSECTION_OF P =\n        FINITE INTERSECTION_OF P")
    t83036_ar = (t83035_tp, t83034_tp)
    t9927_g(t83036_ar)
end
# source sets.ml:4445:2131429
const t83037_g = let
    t83038_ar = ((t11330_g))(NIL)
    t83039_ar = t5809_g("u:(A->bool)->bool")
    t83040_ar = ((t9224_g))(t83039_ar)
    t83041_ar = t11320_g(NIL)
    t83042_ar = t11326_g(PCons(t82593_g, NIL))
    t83043_c = ((t6377_g))(t82976_g)
    t83044_ar = PCons(t83043_c, NIL)
    t83045_ar = t11326_g(t83044_ar)
    t83046_ar = ((t8574_g))(t9550_g)
    t83047_ar = (((t8548_g))(t83046_ar))(t83045_ar)
    t83048_ar = (((t8548_g))(t83047_ar))(t83042_ar)
    t83049_ar = (((t8548_g))(t83048_ar))(t83041_ar)
    t83050_ar = (((t8548_g))(t83049_ar))(t83040_ar)
    t83051_tp = (((t8548_g))(t83050_ar))(t83038_ar)
    t83052_tp = t5809_g("!P u:(A->bool)->bool.\n        FINITE u /\\ (!s. s IN u ==> (FINITE UNION_OF P) s)\n        ==> (FINITE UNION_OF P) (UNIONS u)")
    t83053_ar = (t83052_tp, t83051_tp)
    t9927_g(t83053_ar)
end
# source sets.ml:4453:2131782
const t83054_g = let
    t83055_ar = t11320_g(PCons(t77448_g, PCons(t76070_g, NIL)))
    t83056_ar = ((t11330_g))(PCons(t77562_g, PCons(t76126_g, NIL)))
    t83057_ar = t9360_g(t83037_g)
    t83058_c = ((t6377_g))(t76741_g)
    t83059_ar = PCons(t83058_c, NIL)
    t83060_ar = t11320_g(t83059_ar)
    t83061_ar = ((t8574_g))(t9550_g)
    t83062_ar = (((t8548_g))(t83061_ar))(t83060_ar)
    t83063_ar = (((t8548_g))(t83062_ar))(t83057_ar)
    t83064_ar = (((t8548_g))(t83063_ar))(t83056_ar)
    t83065_tp = (((t8548_g))(t83064_ar))(t83055_ar)
    t83066_tp = t5809_g("!P s t:A->bool.\n        (FINITE UNION_OF P) s /\\ (FINITE UNION_OF P) t\n        ==> (FINITE UNION_OF P) (s UNION t)")
    t83067_ar = (t83066_tp, t83065_tp)
    t9927_g(t83067_ar)
end
# source sets.ml:4462:2132137
const t83068_g = let
    t83069_ar = ((t11330_g))(NIL)
    t83070_ar = t5809_g("u:(A->bool)->bool")
    t83071_ar = ((t9224_g))(t83070_ar)
    t83072_ar = t11320_g(NIL)
    t83073_ar = t11326_g(PCons(t82595_g, NIL))
    t83074_c = ((t6377_g))(t83025_g)
    t83075_ar = PCons(t83074_c, NIL)
    t83076_ar = t11326_g(t83075_ar)
    t83077_ar = ((t8574_g))(t9550_g)
    t83078_ar = (((t8548_g))(t83077_ar))(t83076_ar)
    t83079_ar = (((t8548_g))(t83078_ar))(t83073_ar)
    t83080_ar = (((t8548_g))(t83079_ar))(t83072_ar)
    t83081_ar = (((t8548_g))(t83080_ar))(t83071_ar)
    t83082_tp = (((t8548_g))(t83081_ar))(t83069_ar)
    t83083_tp = t5809_g("!P u:(A->bool)->bool.\n        FINITE u /\\ (!s. s IN u ==> (FINITE INTERSECTION_OF P) s)\n        ==> (FINITE INTERSECTION_OF P) (INTERS u)")
    t83084_ar = (t83083_tp, t83082_tp)
    t9927_g(t83084_ar)
end
# source sets.ml:4471:2132527
const t83085_g = let
    t83086_ar = t11320_g(PCons(t77448_g, PCons(t76070_g, NIL)))
    t83087_ar = ((t11330_g))(PCons(t77562_g, PCons(t76126_g, NIL)))
    t83088_ar = t9360_g(t83068_g)
    t83089_c = ((t6377_g))(t76823_g)
    t83090_ar = PCons(t83089_c, NIL)
    t83091_ar = t11320_g(t83090_ar)
    t83092_ar = ((t8574_g))(t9550_g)
    t83093_ar = (((t8548_g))(t83092_ar))(t83091_ar)
    t83094_ar = (((t8548_g))(t83093_ar))(t83088_ar)
    t83095_ar = (((t8548_g))(t83094_ar))(t83087_ar)
    t83096_tp = (((t8548_g))(t83095_ar))(t83086_ar)
    t83097_tp = t5809_g("!P s t:A->bool.\n        (FINITE INTERSECTION_OF P) s /\\ (FINITE INTERSECTION_OF P) t\n        ==> (FINITE INTERSECTION_OF P) (s INTER t)")
    t83098_ar = (t83097_tp, t83096_tp)
    t9927_g(t83098_ar)
end
# source sets.ml:4480:2132917
const t83099_g = let
    t83100_ar = ((t8574_g))(t9550_g)
    t83101_ar = ((t11397_g))(PCons(t76930_g, PCons(t77660_g, PCons(t76150_g, NIL))))
    t83102_ar = t9360_g(t83037_g)
    t83103_ar = (((t8548_g))(t83102_ar))(t83101_ar)
    t83104_ar = (((t8548_g))(t83103_ar))(t83100_ar)
    t83105_ar = t8620_g(2, t83104_ar)
    t83106_ar = ((t11330_g))(PCons(t76761_g, NIL))
    t83107_ar = (((t301_g))(t9517_g))(t6377_g)
    t83108_ar = t9477_g(t83107_ar)
    t83109_ar = t11320_g(NIL)
    t83110_ar = (((t301_g))(t5990_g))(t6261_g)
    t83111_ar = t11311_g(t83110_ar, PCons(t82593_g, NIL))
    t83112_ar = ((t8574_g))(t9225_g)
    t83113_c = t17435_g(PCons(t82937_g, NIL))
    t83114_ar = PCons(t83113_c, PCons(t9020_g, NIL))
    t83115_ar = (((t8548_g))(t9225_g))(t9062_g)
    t83116_ar = (((t8549_g))(t83115_ar))(t83114_ar)
    t83117_ar = (((t8548_g))(t83116_ar))(t83112_ar)
    t83118_ar = (((t8548_g))(t83117_ar))(t83111_ar)
    t83119_ar = (((t8548_g))(t83118_ar))(t83109_ar)
    t83120_ar = (((t8548_g))(t83119_ar))(t83108_ar)
    t83121_ar = (((t8548_g))(t83120_ar))(t83106_ar)
    t83122_tp = (((t8548_g))(t83121_ar))(t83105_ar)
    t83123_tp = t5809_g("!P:(A->bool)->bool.\n        (!s t. (FINITE UNION_OF P) s /\\ (FINITE UNION_OF P) t\n                   ==> (FINITE UNION_OF P) (s INTER t)) <=>\n        (!s t. P s /\\ P t ==> (FINITE UNION_OF P) (s INTER t))")
    t83124_ar = (t83123_tp, t83122_tp)
    t9927_g(t83124_ar)
end
# source sets.ml:4496:2133584
const t83125_g = let
    t83126_ar = t17435_g(PCons(t82937_g, NIL))
    t83127_ar = t11320_g(PCons(t83099_g, NIL))
    t83128_tp = (((t8548_g))(t83127_ar))(t83126_ar)
    t83129_tp = t5809_g("!P:(A->bool)->bool.\n        (!s t. P s /\\ P t ==> P(s INTER t))\n        ==> (!s t. (FINITE UNION_OF P) s /\\ (FINITE UNION_OF P) t\n                   ==> (FINITE UNION_OF P) (s INTER t))")
    t83130_ar = (t83129_tp, t83128_tp)
    t9927_g(t83130_ar)
end
# source sets.ml:4504:2133891
const t83131_g = let
    t83132_ar = t11320_g(PCons(t76562_g, NIL))
    t83133_ar = t5809_g("(!s. P(UNIV DIFF s)) <=> (!s. P s)")
    t83134_c = t17440_g(PCons(t76562_g, NIL), t83133_ar)
    t83135_ar = PCons(t83134_c, NIL)
    t83136_ar = t11320_g(t83135_ar)
    t83137_ar = t5809_g("s INTER t = UNIV DIFF ((UNIV DIFF s) UNION (UNIV DIFF t))")
    t83138_c = t76249_g(t83137_ar)
    t83139_ar = PCons(t83138_c, NIL)
    t83140_ar = t11320_g(t83139_ar)
    t83141_ar = t11320_g(PCons(t83099_g, NIL))
    t83142_ar = t5809_g("(!s. P(UNIV DIFF s)) <=> (!s. P s)")
    t83143_c = t17440_g(PCons(t76562_g, NIL), t83142_ar)
    t83144_ar = PCons(t83143_c, NIL)
    t83145_ar = t11320_g(t83144_ar)
    t83146_ar = t5809_g("UNIV DIFF (s UNION t) = (UNIV DIFF s) INTER (UNIV DIFF t)")
    t83147_c = t76249_g(t83146_ar)
    t83148_ar = PCons(t83147_c, NIL)
    t83149_ar = t11320_g(t83148_ar)
    t83150_ar = t11326_g(PCons(t82970_g, NIL))
    t83151_ar = (((t8548_g))(t83150_ar))(t83149_ar)
    t83152_ar = (((t8548_g))(t83151_ar))(t83145_ar)
    t83153_ar = (((t8548_g))(t83152_ar))(t83141_ar)
    t83154_ar = (((t8548_g))(t83153_ar))(t83140_ar)
    t83155_ar = (((t8548_g))(t83154_ar))(t83136_ar)
    t83156_tp = (((t8548_g))(t83155_ar))(t83132_ar)
    t83157_tp = t5809_g("!P:(A->bool)->bool.\n        (!s t. (FINITE INTERSECTION_OF P) s /\\\n               (FINITE INTERSECTION_OF P) t\n               ==> (FINITE INTERSECTION_OF P) (s UNION t)) <=>\n        (!s t. P s /\\ P t ==> (FINITE INTERSECTION_OF P) (s UNION t))")
    t83158_ar = (t83157_tp, t83156_tp)
    t9927_g(t83158_ar)
end
# source sets.ml:4520:2134656
const t83159_g = let
    t83160_ar = t17435_g(PCons(t82941_g, NIL))
    t83161_ar = t11320_g(PCons(t83131_g, NIL))
    t83162_tp = (((t8548_g))(t83161_ar))(t83160_ar)
    t83163_tp = t5809_g("!P:(A->bool)->bool.\n        (!s t. P s /\\ P t ==> P(s UNION t))\n        ==> (!s t. (FINITE INTERSECTION_OF P) s /\\\n                   (FINITE INTERSECTION_OF P) t\n                   ==> (FINITE INTERSECTION_OF P) (s UNION t))")
    t83164_ar = (t83163_tp, t83162_tp)
    t9927_g(t83164_ar)
end
# source sets.ml:4533:2135265
const t83165_g = let
    t83166_ar = t11388_g(PCons(t57328_g, PCons(t82221_g, PCons(t78651_g, PCons(t82290_g, NIL)))))
    t83167_ar = (((t8548_g))(t57309_g))(t83166_ar)
    t83168_tp = (((t8548_g))(t83167_ar))(t74758_g)
    t83169_tp = t5809_g("!l:A list. CARD(set_of_list l) <= LENGTH l")
    t83170_ar = (t83169_tp, t83168_tp)
    t9927_g(t83170_ar)
end
# source sets.ml:4539:2135459
const t83171_g = let
    t83172_ar = t5809_g("~(SUC n <= n)")
    t83173_c = ((t74695_g))(t83172_ar)
    t83174_c = PCons(t83173_c, NIL)
    t83175_ar = PCons(t83165_g, t83174_c)
    t83176_ar = ((t40975_g))(t83175_ar)
    t83177_ar = ((t11330_g))(PCons(t42965_g, NIL))
    t83178_c = ((t6377_g))(t57627_g)
    t83179_c = PCons(t83178_c, PCons(t82327_g, NIL))
    t83180_c = PCons(t82290_g, t83179_c)
    t83181_c = PCons(t57340_g, t83180_c)
    t83182_c = PCons(t57382_g, t83181_c)
    t83183_c = PCons(t82221_g, t83182_c)
    t83184_c = PCons(t57328_g, t83183_c)
    t83185_ar = PCons(t78651_g, t83184_c)
    t83186_ar = ((t11397_g))(t83185_ar)
    t83187_ar = t11320_g(PCons(t78852_g, PCons(t82290_g, NIL)))
    t83188_ar = (((t8548_g))(t83187_ar))(t57309_g)
    t83189_ar = (((t8548_g))(t83188_ar))(t83186_ar)
    t83190_ar = (((t8548_g))(t83189_ar))(t14101_g)
    t83191_ar = (((t8548_g))(t83190_ar))(t83177_ar)
    t83192_tp = (((t8548_g))(t83191_ar))(t83176_ar)
    t83193_tp = t5809_g("!l. (set_of_list l) HAS_SIZE (LENGTH l) <=> PAIRWISE (\\x y:A. ~(x = y)) l")
    t83194_ar = (t83193_tp, t83192_tp)
    t9927_g(t83194_ar)
end
# source sets.ml:4551:2136136
const t83195_g = let
    t83196_ar = ((t40975_g))(PCons(t79135_g, PCons(t79441_g, NIL)))
    t83197_c = ((t40975_g))(PCons(t75995_g, PCons(t76116_g, NIL)))
    t83198_c = PCons(t83197_c, NIL)
    t83199_ar = PCons(t8567_g, t83198_c)
    t83200_ar = t5809_g("IMAGE (f:A->B) s = t")
    t83201_ar = (((t9575_g))(t83200_ar))(t9046_g)
    t83202_ar = (((t8549_g))(t83201_ar))(t83199_ar)
    t83203_c = (((t8548_g))(t83202_ar))(t83196_ar)
    t83204_c = PCons(t83203_c, NIL)
    t83205_ar = ((t17434_g))(PCons(t78788_g, PCons(t76268_g, NIL)))
    t83206_ar = t5809_g("x - 1 < x <=> ~(x = 0)")
    t83207_c = ((t74695_g))(t83206_ar)
    t83208_c = PCons(t83207_c, NIL)
    t83209_ar = PCons(t78745_g, t83208_c)
    t83210_ar = ((t11397_g))(t83209_ar)
    t83211_ar = ((t11397_g))(PCons(t79466_g, PCons(t77597_g, NIL)))
    t83212_ar = t5809_g("CARD(s DELETE (y:A))")
    t83213_ar = ((t9224_g))(t83212_ar)
    t83214_ar = t9360_g(t44093_g)
    t83215_ar = t11320_g(PCons(t44179_g, NIL))
    t83216_ar = (((t8548_g))(t83215_ar))(t83214_ar)
    t83217_ar = (((t8548_g))(t83216_ar))(t83213_ar)
    t83218_ar = (((t8548_g))(t83217_ar))(t83211_ar)
    t83219_ar = (((t8548_g))(t83218_ar))(t83210_ar)
    t83220_c = (((t8548_g))(t83219_ar))(t83205_ar)
    t83221_c = PCons(t83220_c, NIL)
    t83222_ar = ((t17434_g))(NIL)
    t83223_ar = t11320_g(PCons(t76039_g, PCons(t76116_g, PCons(t76104_g, NIL))))
    t83224_ar = ((t11397_g))(PCons(t77660_g, PCons(t77597_g, NIL)))
    t83225_ar = t9360_g(t79205_g)
    t83226_ar = ((t11330_g))(NIL)
    t83227_ar = (((t8548_g))(t83226_ar))(t83225_ar)
    t83228_ar = (((t8548_g))(t83227_ar))(t83224_ar)
    t83229_ar = (((t8548_g))(t83228_ar))(t83223_ar)
    t83230_c = (((t8548_g))(t83229_ar))(t83222_ar)
    t83231_ar = PCons(t83230_c, t83221_c)
    t83232_ar = t5809_g("CARD s <= CARD (IMAGE (f:A->B) (s DELETE y))")
    t83233_ar = (((t9575_g))(t83232_ar))(t9046_g)
    t83234_ar = ((t11330_g))(NIL)
    t83235_ar = t5809_g("x:A = y")
    t83236_ar = t13728_g(t83235_ar)
    t83237_ar = (((t8548_g))(t83236_ar))(t83234_ar)
    t83238_ar = (((t8548_g))(t83237_ar))(t83233_ar)
    t83239_c = (((t8549_g))(t83238_ar))(t83231_ar)
    t83240_ar = PCons(t83239_c, t83204_c)
    t83241_ar = ((t8574_g))(t9550_g)
    t83242_ar = ((t8574_g))(t9550_g)
    t83243_ar = (((t8548_g))(t83242_ar))(t9062_g)
    t83244_ar = (((t8548_g))(t83243_ar))(t83241_ar)
    t83245_tp = (((t8549_g))(t83244_ar))(t83240_ar)
    t83246_tp = t5809_g("!s t f:A->B.\n        FINITE s /\\ FINITE t /\\ (CARD s = CARD t) /\\ (IMAGE f s) SUBSET t\n        ==> ((!y. y IN t ==> ?x. x IN s /\\ (f x = y)) <=>\n             (!x y. x IN s /\\ y IN s /\\ (f x = f y) ==> (x = y)))")
    t83247_ar = (t83246_tp, t83245_tp)
    t9927_g(t83247_ar)
end
# source sets.ml:4571:2137209
const t83248_g = let
    t83249_tp = t11388_g(PCons(t83195_g, NIL))
    t83250_tp = t5809_g("!s f:A->A.\n        FINITE s /\\ (IMAGE f s) SUBSET s\n        ==> ((!y. y IN s ==> ?x. x IN s /\\ (f x = y)) <=>\n             (!x y. x IN s /\\ y IN s /\\ (f x = f y) ==> (x = y)))")
    t83251_ar = (t83250_tp, t83249_tp)
    t9927_g(t83251_ar)
end
# source sets.ml:4578:2137472
const t83252_g = let
    t83253_ar = ((t40975_g))(PCons(t75995_g, PCons(t76116_g, NIL)))
    t83254_ar = ((t11397_g))(PCons(t76288_g, PCons(t77660_g, NIL)))
    t83255_c = t5809_g("f:A->B")
    t83256_c = PCons(t83255_c, NIL)
    t83257_c = t5809_g("t:B->bool")
    t83258_c = PCons(t83257_c, t83256_c)
    t83259_c = t5809_g("s:A->bool")
    t83260_ar = PCons(t83259_c, t83258_c)
    t83261_ar = t6879_g(t83260_ar, t83195_g)
    t83262_ar = ((t9046_g))(t83261_ar)
    t83263_ar = (((t301_g))(t8694_g))(t6377_g)
    t83264_ar = t9477_g(t83263_ar)
    t83265_ar = ((t8574_g))(t9225_g)
    t83266_ar = (((t8548_g))(t83265_ar))(t83264_ar)
    t83267_ar = (((t8548_g))(t83266_ar))(t83262_ar)
    t83268_ar = (((t8548_g))(t83267_ar))(t83254_ar)
    t83269_tp = (((t8548_g))(t83268_ar))(t83253_ar)
    t83270_tp = t5809_g("!s t f:A->B.\n        FINITE s /\\ (CARD s = CARD t) /\\ (IMAGE f s = t)\n        ==> !x y. x IN s /\\ y IN s /\\ (f x = f y) ==> (x = y)")
    t83271_ar = (t83270_tp, t83269_tp)
    t9927_g(t83271_ar)
end
# source sets.ml:4588:2137892
const t83272_g = let
    t83273_tp = t17435_g(PCons(t83252_g, NIL))
    t83274_tp = t5809_g("!s f:A->A.\n        FINITE s /\\ IMAGE f s = s\n        ==> !x y. x IN s /\\ y IN s /\\ f x = f y ==> x = y")
    t83275_ar = (t83274_tp, t83273_tp)
    t9927_g(t83275_ar)
end
# source sets.ml:4594:2138073
const t83276_g = let
    t83277_ar = (((t8824_g))(t76218_g))(NIL)
    t83278_ar = ((t11330_g))(NIL)
    t83279_ar = t9360_g(t79460_g)
    t83280_ar = (((t8548_g))(t83279_ar))(t83278_ar)
    t83281_c = (((t8548_g))(t83280_ar))(t83277_ar)
    t83282_c = PCons(t83281_c, NIL)
    t83283_ar = (((t8824_g))(t76218_g))(NIL)
    t83284_ar = ((t11330_g))(NIL)
    t83285_c = t5809_g("f:A->B")
    t83286_c = PCons(t83285_c, NIL)
    t83287_c = t5809_g("t:B->bool")
    t83288_c = PCons(t83287_c, t83286_c)
    t83289_c = t5809_g("s:A->bool")
    t83290_ar = PCons(t83289_c, t83288_c)
    t83291_ar = t6879_g(t83290_ar, t83195_g)
    t83292_ar = ((t9046_g))(t83291_ar)
    t83293_ar = (((t8548_g))(t83292_ar))(t83284_ar)
    t83294_c = (((t8548_g))(t83293_ar))(t83283_ar)
    t83295_ar = PCons(t83294_c, t83282_c)
    t83296_ar = t5809_g("{x | x IN t /\\ P x} = IMAGE (f:A->B) {x | x IN s /\\ P(f x)}")
    t83297_ar = (((t9575_g))(t83296_ar))(t8981_g)
    t83298_ar = ((t8574_g))(t9550_g)
    t83299_ar = (((t8548_g))(t83298_ar))(t83297_ar)
    t83300_tp = (((t8549_g))(t83299_ar))(t83295_ar)
    t83301_tp = t5809_g("!(f:A->B) s t P n.\n      FINITE s /\\ FINITE t /\\ CARD s = CARD t /\\\n      IMAGE f s SUBSET t /\\\n      (!x y. x IN s /\\ y IN s /\\ f x = f y ==> x = y) /\\\n      {x | x IN s /\\ P(f x)} HAS_SIZE n\n      ==> {x | x IN t /\\ P x} HAS_SIZE n")
    t83302_ar = (t83301_tp, t83300_tp)
    t9927_g(t83302_ar)
end
# source sets.ml:4615:2138943
const t83303_g = let
    t83304_ar = ((t40975_g))(PCons(t76039_g, PCons(t76116_g, NIL)))
    t83305_ar = t11320_g(PCons(t76098_g, PCons(t76039_g, PCons(t76116_g, NIL))))
    t83306_ar = t5809_g("\\z:A. if z = x then (y:B) else f(z)")
    t83307_ar = ((t9224_g))(t83306_ar)
    t83308_ar = t5809_g("f:A->B")
    t83309_ar = (((t9480_g))(t83308_ar))(t9517_g)
    t83310_ar = t9477_g(t83309_ar)
    t83311_ar = ((t11330_g))(NIL)
    t83312_ar = t5809_g("t:B->bool")
    t83313_ar = ((t6794_g))(t83312_ar)
    t83314_ar = (((t301_g))(t9046_g))(t83313_ar)
    t83315_ar = t9571_g(t83314_ar)
    t83316_ar = t11320_g(PCons(t44010_g, NIL))
    t83317_ar = ((t284_g))(t8567_g)
    t83318_ar = (((t9434_g))(t83317_ar))(t9517_g)
    t83319_ar = t9477_g(t83318_ar)
    t83320_ar = t11388_g(PCons(t78651_g, NIL))
    t83321_c = t5809_g("t:B->bool")
    t83322_c = PCons(t83321_c, NIL)
    t83323_c = t5809_g("y:B")
    t83324_ar = PCons(t83323_c, t83322_c)
    t83325_ar = t8592_g(t9222_g, t83324_ar)
    t83326_ar = t11320_g(PCons(t78651_g, PCons(t43982_g, PCons(t43185_g, NIL))))
    t83327_ar = t9360_g(t77233_g)
    t83328_c = t5809_g("s:A->bool")
    t83329_c = PCons(t83328_c, NIL)
    t83330_c = t5809_g("x:A")
    t83331_ar = PCons(t83330_c, t83329_c)
    t83332_ar = t8592_g(t9222_g, t83331_ar)
    t83333_ar = t11388_g(PCons(t78651_g, NIL))
    t83334_ar = t11320_g(PCons(t76855_g, PCons(t76300_g, PCons(t76070_g, NIL))))
    t83335_ar = t9360_g(t77233_g)
    t83336_ar = t11320_g(PCons(t11720_g, NIL))
    t83337_ar = t11320_g(PCons(t11517_g, NIL))
    t83338_ar = (((t8548_g))(t83337_ar))(t83336_ar)
    t83339_ar = (((t8548_g))(t83338_ar))(t83335_ar)
    t83340_ar = (((t8548_g))(t83339_ar))(t83334_ar)
    t83341_ar = (((t8548_g))(t83340_ar))(t83333_ar)
    t83342_ar = (((t8548_g))(t83341_ar))(t83332_ar)
    t83343_ar = (((t8548_g))(t83342_ar))(t9550_g)
    t83344_ar = (((t8548_g))(t83343_ar))(t83327_ar)
    t83345_ar = (((t8548_g))(t83344_ar))(t83326_ar)
    t83346_ar = (((t8548_g))(t83345_ar))(t83325_ar)
    t83347_ar = (((t8548_g))(t83346_ar))(t83320_ar)
    t83348_ar = (((t8548_g))(t83347_ar))(t83319_ar)
    t83349_ar = (((t8548_g))(t83348_ar))(t83316_ar)
    t83350_ar = (((t8548_g))(t83349_ar))(t9550_g)
    t83351_ar = (((t8548_g))(t83350_ar))(t83315_ar)
    t83352_ar = (((t8548_g))(t83351_ar))(t83311_ar)
    t83353_ar = (((t8548_g))(t83352_ar))(t83310_ar)
    t83354_ar = (((t8548_g))(t83353_ar))(t83307_ar)
    t83355_ar = (((t8548_g))(t83354_ar))(t83305_ar)
    t83356_tp = (((t8548_g))(t83355_ar))(t83304_ar)
    t83357_tp = t5809_g("!s t. FINITE s /\\ FINITE t /\\ CARD s <= CARD t\n   ==> ?f:A->B. (IMAGE f s) SUBSET t /\\\n                !x y. x IN s /\\ y IN s /\\ (f x = f y) ==> (x = y)")
    t83358_ar = (t83357_tp, t83356_tp)
    t9927_g(t83358_ar)
end
# source sets.ml:4640:2140171
const t83359_g = let
    t83360_ar = t17435_g(NIL)
    t83361_ar = t11320_g(PCons(t76098_g, PCons(t76070_g, NIL)))
    t83362_tp = (((t8548_g))(t83361_ar))(t83360_ar)
    t83363_tp = t5809_g("(!P. (!x:A. x IN {} ==> P x) <=> T) /\\\n   (!P a s. (!x:A. x IN (a INSERT s) ==> P x) <=> P a /\\ (!x. x IN s ==> P x))")
    t83364_ar = (t83363_tp, t83362_tp)
    t9927_g(t83364_ar)
end
# source sets.ml:4645:2140384
const t83365_g = let
    t83366_ar = t17435_g(NIL)
    t83367_ar = t11320_g(PCons(t76098_g, PCons(t76070_g, NIL)))
    t83368_tp = (((t8548_g))(t83367_ar))(t83366_ar)
    t83369_tp = t5809_g("(!P. (?x:A. x IN {} /\\ P x) <=> F) /\\\n   (!P a s. (?x:A. x IN (a INSERT s) /\\ P x) <=> P a \\/ (?x. x IN s /\\ P x))")
    t83370_ar = (t83369_tp, t83368_tp)
    t9927_g(t83370_ar)
end
# source sets.ml:4654:2140835
const t83371_g = let
    t83372_ar = ((t76218_g))(NIL)
    t83373_ar = ((t11330_g))(PCons(t76316_g, PCons(t76855_g, NIL)))
    t83374_c = t5809_g("{y:A}")
    t83375_c = PCons(t83374_c, NIL)
    t83376_c = t5809_g("{x:A}")
    t83377_ar = PCons(t83376_c, t83375_c)
    t83378_ar = ((t6823_g))(t83377_ar)
    t83379_ar = (((t301_g))(t9046_g))(t83378_ar)
    t83380_ar = t9571_g(t83379_ar)
    t83381_c = t5809_g("y:A")
    t83382_c = PCons(t83381_c, NIL)
    t83383_c = t5809_g("x:A")
    t83384_ar = PCons(t83383_c, t83382_c)
    t83385_ar = t8592_g(t9222_g, t83384_ar)
    t83386_c = ((t76218_g))(NIL)
    t83387_c = PCons(t83386_c, NIL)
    t83388_ar = PCons(t9020_g, t83387_c)
    t83389_ar = ((t8574_g))(t9225_g)
    t83390_ar = (((t8548_g))(t83389_ar))(t9062_g)
    t83391_ar = (((t8549_g))(t83390_ar))(t83388_ar)
    t83392_ar = (((t8548_g))(t83391_ar))(t83385_ar)
    t83393_ar = (((t8548_g))(t83392_ar))(t9550_g)
    t83394_ar = (((t8548_g))(t83393_ar))(t83380_ar)
    t83395_ar = (((t8548_g))(t83394_ar))(t83373_ar)
    t83396_tp = (((t8548_g))(t83395_ar))(t83372_ar)
    t83397_tp = t5809_g("!f:A->B u.\n    (!s t. s SUBSET u /\\ t SUBSET u /\\ IMAGE f s = IMAGE f t ==> s = t) <=>\n    (!x y. x IN u /\\ y IN u /\\ f x = f y ==> x = y)")
    t83398_ar = (t83397_tp, t83396_tp)
    t9927_g(t83398_ar)
end
# source sets.ml:4663:2141251
const t83399_g = let
    t83400_ar = t11320_g(PCons(t76074_g, PCons(t76308_g, NIL)))
    t83401_c = t5809_g("(:A)")
    t83402_c = PCons(t83401_c, NIL)
    t83403_c = t5809_g("f:A->B")
    t83404_ar = PCons(t83403_c, t83402_c)
    t83405_ar = t6879_g(t83404_ar, t83371_g)
    t83406_ar = ((t9046_g))(t83405_ar)
    t83407_ar = (((t8548_g))(t9225_g))(t83406_ar)
    t83408_tp = (((t8548_g))(t83407_ar))(t83400_ar)
    t83409_tp = t5809_g("!f:A->B.\n    (!s t. IMAGE f s = IMAGE f t ==> s = t) <=> (!x y. f x = f y ==> x = y)")
    t83410_ar = (t83409_tp, t83408_tp)
    t9927_g(t83410_ar)
end
# source sets.ml:4669:2141482
const t83411_g = let
    t83412_ar = (((t8824_g))(t76218_g))(NIL)
    t83413_ar = t5809_g("{x | x IN u /\\ (f:A->B) x IN t}")
    t83414_ar = ((t9224_g))(t83413_ar)
    t83415_ar = t5809_g("t:B->bool")
    t83416_ar = ((t9222_g))(t83415_ar)
    t83417_ar = (((t8548_g))(t9020_g))(t83416_ar)
    t83418_ar = (((t8548_g))(t83417_ar))(t9020_g)
    t83419_ar = (((t8548_g))(t83418_ar))(t83414_ar)
    t83420_c = (((t8548_g))(t83419_ar))(t83412_ar)
    t83421_c = PCons(t83420_c, NIL)
    t83422_ar = (((t8824_g))(t76218_g))(NIL)
    t83423_ar = t5809_g("{y:B}")
    t83424_ar = ((t6794_g))(t83423_ar)
    t83425_ar = (((t301_g))(t9046_g))(t83424_ar)
    t83426_ar = t9571_g(t83425_ar)
    t83427_ar = t5809_g("y:B")
    t83428_ar = ((t9222_g))(t83427_ar)
    t83429_ar = (((t8548_g))(t9020_g))(t83428_ar)
    t83430_ar = (((t8548_g))(t83429_ar))(t9020_g)
    t83431_ar = (((t8548_g))(t83430_ar))(t83426_ar)
    t83432_c = (((t8548_g))(t83431_ar))(t83422_ar)
    t83433_ar = PCons(t83432_c, t83421_c)
    t83434_ar = ((t8574_g))(t9225_g)
    t83435_ar = (((t8548_g))(t83434_ar))(t9062_g)
    t83436_tp = (((t8549_g))(t83435_ar))(t83433_ar)
    t83437_tp = t5809_g("!f:A->B u v.\n        (!t. t SUBSET v ==> ?s. s SUBSET u /\\ IMAGE f s = t) <=>\n        (!y. y IN v ==> ?x. x IN u /\\ f x = y)")
    t83438_ar = (t83437_tp, t83436_tp)
    t9927_g(t83438_ar)
end
# source sets.ml:4679:2141929
const t83439_g = let
    t83440_ar = t11320_g(PCons(t76074_g, PCons(t76308_g, NIL)))
    t83441_c = t5809_g("(:B)")
    t83442_c = PCons(t83441_c, NIL)
    t83443_c = t5809_g("(:A)")
    t83444_c = PCons(t83443_c, t83442_c)
    t83445_c = t5809_g("f:A->B")
    t83446_ar = PCons(t83445_c, t83444_c)
    t83447_ar = t6879_g(t83446_ar, t83411_g)
    t83448_ar = ((t9046_g))(t83447_ar)
    t83449_ar = (((t8548_g))(t9225_g))(t83448_ar)
    t83450_tp = (((t8548_g))(t83449_ar))(t83440_ar)
    t83451_tp = t5809_g("!f:A->B. (!t. ?s. IMAGE f s = t) <=> (!y. ?x. f x = y)")
    t83452_ar = (t83451_tp, t83450_tp)
    t9927_g(t83452_ar)
end
# source sets.ml:4685:2142142
const t83453_g = let
    t83454_ar = (((t8824_g))(t76218_g))(NIL)
    t83455_c = t5809_g("{}:B->bool")
    t83456_c = PCons(t83455_c, NIL)
    t83457_c = t5809_g("{y:B}")
    t83458_ar = PCons(t83457_c, t83456_c)
    t83459_ar = ((t6823_g))(t83458_ar)
    t83460_ar = (((t301_g))(t9046_g))(t83459_ar)
    t83461_ar = t9571_g(t83460_ar)
    t83462_ar = t5809_g("y:B")
    t83463_ar = ((t9222_g))(t83462_ar)
    t83464_ar = t11320_g(PCons(t76039_g, NIL))
    t83465_c = (((t8824_g))(t76218_g))(NIL)
    t83466_c = PCons(t83465_c, NIL)
    t83467_ar = PCons(t8567_g, t83466_c)
    t83468_ar = ((t8574_g))(t9225_g)
    t83469_ar = (((t8548_g))(t83468_ar))(t9062_g)
    t83470_ar = (((t8548_g))(t83469_ar))(t9020_g)
    t83471_ar = (((t8549_g))(t83470_ar))(t83467_ar)
    t83472_ar = (((t8548_g))(t83471_ar))(t83464_ar)
    t83473_ar = (((t8548_g))(t83472_ar))(t83463_ar)
    t83474_ar = (((t8548_g))(t83473_ar))(t83461_ar)
    t83475_tp = (((t8548_g))(t83474_ar))(t83454_ar)
    t83476_tp = t5809_g("!f:A->B s u.\n        (!t t'. t SUBSET u /\\ t' SUBSET u /\\\n                {x | x IN s /\\ f x IN t} = {x | x IN s /\\ f x IN t'}\n                ==> t = t') <=>\n        u SUBSET IMAGE f s")
    t83477_ar = (t83476_tp, t83475_tp)
    t9927_g(t83477_ar)
end
# source sets.ml:4695:2142574
const t83478_g = let
    t83479_ar = (((t8824_g))(t76218_g))(NIL)
    t83480_ar = t5809_g("IMAGE (f:A->B) k")
    t83481_ar = ((t9224_g))(t83480_ar)
    t83482_ar = t5809_g("k:A->bool")
    t83483_ar = ((t9222_g))(t83482_ar)
    t83484_ar = (((t8548_g))(t83483_ar))(t9550_g)
    t83485_ar = (((t8548_g))(t83484_ar))(t83481_ar)
    t83486_c = (((t8548_g))(t83485_ar))(t83479_ar)
    t83487_c = PCons(t83486_c, NIL)
    t83488_ar = (((t8824_g))(t76218_g))(NIL)
    t83489_ar = t5809_g("{x:A}")
    t83490_ar = ((t6794_g))(t83489_ar)
    t83491_ar = (((t301_g))(t9046_g))(t83490_ar)
    t83492_ar = t9571_g(t83491_ar)
    t83493_c = t5809_g("y:A")
    t83494_c = PCons(t83493_c, NIL)
    t83495_c = t5809_g("x:A")
    t83496_ar = PCons(t83495_c, t83494_c)
    t83497_ar = t8592_g(t9222_g, t83496_ar)
    t83498_ar = (((t8548_g))(t83497_ar))(t9550_g)
    t83499_ar = (((t8548_g))(t83498_ar))(t83492_ar)
    t83500_c = (((t8548_g))(t83499_ar))(t83488_ar)
    t83501_c = PCons(t83500_c, NIL)
    t83502_ar = (((t8824_g))(t76218_g))(NIL)
    t83503_ar = t5809_g("{x:A}")
    t83504_ar = ((t6794_g))(t83503_ar)
    t83505_ar = (((t301_g))(t9046_g))(t83504_ar)
    t83506_ar = t9571_g(t83505_ar)
    t83507_ar = t5809_g("x:A")
    t83508_ar = ((t9222_g))(t83507_ar)
    t83509_ar = t11320_g(PCons(t76039_g, PCons(t76150_g, NIL)))
    t83510_ar = (((t8548_g))(t83509_ar))(t83508_ar)
    t83511_ar = (((t8548_g))(t83510_ar))(t9020_g)
    t83512_ar = (((t8548_g))(t83511_ar))(t83506_ar)
    t83513_c = (((t8548_g))(t83512_ar))(t83502_ar)
    t83514_ar = PCons(t83513_c, t83501_c)
    t83515_c = (((t8549_g))(t9267_g))(t83514_ar)
    t83516_ar = PCons(t83515_c, t83487_c)
    t83517_ar = ((t8574_g))(t9550_g)
    t83518_ar = (((t8548_g))(t83517_ar))(t9062_g)
    t83519_ar = (((t8548_g))(t83518_ar))(t9020_g)
    t83520_tp = (((t8549_g))(t83519_ar))(t83516_ar)
    t83521_tp = t5809_g("!f:A->B s u.\n        (!k. k SUBSET s\n             ==> ?t. t SUBSET u /\\ {x | x IN s /\\ f x IN t} = k) <=>\n        IMAGE f s SUBSET u /\\\n        (!x y. x IN s /\\ y IN s /\\ f x = f y ==> x = y)")
    t83522_ar = (t83521_tp, t83520_tp)
    t9927_g(t83522_ar)
end
# source sets.ml:4710:2143253
const t83523_g = let
    t83524_ar = ((t76218_g))(NIL)
    t83525_ar = t11320_g(PCons(t76074_g, PCons(t76308_g, NIL)))
    t83526_c = t5809_g("(:B)")
    t83527_c = PCons(t83526_c, NIL)
    t83528_c = t5809_g("(:A)")
    t83529_c = PCons(t83528_c, t83527_c)
    t83530_c = t5809_g("f:A->B")
    t83531_ar = PCons(t83530_c, t83529_c)
    t83532_ar = t6879_g(t83531_ar, t83453_g)
    t83533_ar = ((t9046_g))(t83532_ar)
    t83534_ar = ((t8574_g))(t9225_g)
    t83535_ar = (((t8548_g))(t83534_ar))(t83533_ar)
    t83536_ar = (((t8548_g))(t83535_ar))(t83525_ar)
    t83537_tp = (((t8548_g))(t83536_ar))(t83524_ar)
    t83538_tp = t5809_g("!f:A->B.\n        (!t t'. {x | f x IN t} = {x | f x IN t'} ==> t = t') <=>\n        IMAGE f UNIV = UNIV")
    t83539_ar = (t83538_tp, t83537_tp)
    t9927_g(t83539_ar)
end
# source sets.ml:4719:2143547
const t83540_g = let
    t83541_ar = ((t76218_g))(NIL)
    t83542_ar = t11320_g(PCons(t76074_g, PCons(t76308_g, NIL)))
    t83543_c = t5809_g("(:B)")
    t83544_c = PCons(t83543_c, NIL)
    t83545_c = t5809_g("(:A)")
    t83546_c = PCons(t83545_c, t83544_c)
    t83547_c = t5809_g("f:A->B")
    t83548_ar = PCons(t83547_c, t83546_c)
    t83549_ar = t6879_g(t83548_ar, t83478_g)
    t83550_ar = ((t9046_g))(t83549_ar)
    t83551_ar = ((t8574_g))(t9225_g)
    t83552_ar = (((t8548_g))(t83551_ar))(t83550_ar)
    t83553_ar = (((t8548_g))(t83552_ar))(t83542_ar)
    t83554_tp = (((t8548_g))(t83553_ar))(t83541_ar)
    t83555_tp = t5809_g("!f:A->B. (!k. ?t. {x | f x IN t} = k) <=> (!x y. f x = f y ==> x = y)")
    t83556_ar = (t83555_tp, t83554_tp)
    t9927_g(t83556_ar)
end
# source sets.ml:4730:2144052
const t83557_g = let
    t83558_tp = ((t40967_g))(PCons(t83303_g, PCons(t76116_g, PCons(t44027_g, PCons(t83195_g, NIL)))))
    t83559_tp = t5809_g("!s t. FINITE s /\\ FINITE t /\\ CARD s = CARD t\n   ==> ?f:A->B. (!x. x IN s ==> f(x) IN t) /\\\n                (!y. y IN t ==> ?x. x IN s /\\ f x = y) /\\\n                !x y. x IN s /\\ y IN s /\\ (f x = f y) ==> (x = y)")
    t83560_ar = (t83559_tp, t83558_tp)
    t9927_g(t83560_ar)
end
# source sets.ml:4737:2144379
const t83561_g = let
    t83562_ar = t17435_g(NIL)
    t83563_ar = t9360_g(t11751_g)
    t83564_ar = t11320_g(PCons(t11702_g, PCons(t11705_g, NIL)))
    t83565_ar = t11320_g(PCons(t77277_g, NIL))
    t83566_ar = t9360_g(t11751_g)
    t83567_ar = t8160_g(t83557_g)
    t83568_ar = (((t301_g))(t9046_g))(t83567_ar)
    t83569_ar = t9477_g(t83568_ar)
    t83570_ar = ((t8574_g))(t9225_g)
    t83571_ar = (((t8548_g))(t83570_ar))(t83569_ar)
    t83572_ar = (((t8548_g))(t83571_ar))(t83566_ar)
    t83573_ar = (((t8548_g))(t83572_ar))(t83565_ar)
    t83574_ar = (((t8548_g))(t83573_ar))(t9225_g)
    t83575_ar = (((t8548_g))(t83574_ar))(t83564_ar)
    t83576_ar = (((t8548_g))(t83575_ar))(t83563_ar)
    t83577_tp = (((t8548_g))(t83576_ar))(t83562_ar)
    t83578_tp = t5809_g("!s t. FINITE s /\\ FINITE t /\\ CARD s = CARD t\n   ==> ?f:A->B g. (!x. x IN s ==> f(x) IN t /\\ g(f x) = x) /\\\n                  (!y. y IN t ==> g(y) IN s /\\ f(g y) = y)")
    t83579_ar = (t83578_tp, t83577_tp)
    t9927_g(t83579_ar)
end
# source sets.ml:4746:2144858
const t83580_g = let
    t83581_ar = ((t40975_g))(NIL)
    t83582_ar = t5809_g("\\y. if y = b then a else (g:B->A) y")
    t83583_ar = ((t9224_g))(t83582_ar)
    t83584_ar = t5809_g("\\x. if x = a then b else (f:A->B) x")
    t83585_ar = ((t9224_g))(t83584_ar)
    t83586_c = t5809_g("g:B->A")
    t83587_c = PCons(t83586_c, NIL)
    t83588_c = t5809_g("f:A->B")
    t83589_ar = PCons(t83588_c, t83587_c)
    t83590_ar = t8592_g(t9222_g, t83589_ar)
    t83591_ar = ((t11397_g))(PCons(t77597_g, PCons(t78745_g, PCons(t76104_g, PCons(t11723_g, NIL)))))
    t83592_c = t5809_g("t DELETE (b:B)")
    t83593_c = PCons(t83592_c, NIL)
    t83594_c = t5809_g("s DELETE (a:A)")
    t83595_ar = PCons(t83594_c, t83593_c)
    t83596_ar = t6879_g(t83595_ar, t83561_g)
    t83597_ar = ((t9046_g))(t83596_ar)
    t83598_ar = ((t8574_g))(t9550_g)
    t83599_ar = (((t8548_g))(t83598_ar))(t83597_ar)
    t83600_ar = (((t8548_g))(t83599_ar))(t83591_ar)
    t83601_ar = (((t8548_g))(t83600_ar))(t83590_ar)
    t83602_ar = (((t8548_g))(t83601_ar))(t9550_g)
    t83603_ar = (((t8548_g))(t83602_ar))(t83585_ar)
    t83604_ar = (((t8548_g))(t83603_ar))(t83583_ar)
    t83605_tp = (((t8548_g))(t83604_ar))(t83581_ar)
    t83606_tp = t5809_g("!s t (a:A) (b:B).\n         FINITE s /\\ FINITE t /\\ CARD s = CARD t /\\ a IN s /\\ b IN t\n         ==> ?f g. f a = b /\\ g b = a /\\\n                   (!x. x IN s ==> f x IN t /\\ g (f x) = x) /\\\n                   (!y. y IN t ==> g y IN s /\\ f (g y) = y)")
    t83607_ar = (t83606_tp, t83605_tp)
    t9927_g(t83607_ar)
end
# source sets.ml:4761:2145538
const t83608_g = let
    t83609_ar = ((t40975_g))(NIL)
    t83610_ar = t11320_g(NIL)
    t83611_ar = t5809_g("\\y. (g:C->L->K) ((q:L->C) y) y")
    t83612_ar = ((t9224_g))(t83611_ar)
    t83613_ar = t5809_g("\\x. (f:C->K->L) ((p:K->C) x) x")
    t83614_ar = ((t9224_g))(t83613_ar)
    t83615_ar = t5809_g("g:C->L->K")
    t83616_ar = ((t9223_g))(t83615_ar)
    t83617_ar = t5809_g("f:C->K->L")
    t83618_ar = (((t9480_g))(t83617_ar))(t83616_ar)
    t83619_ar = t9477_g(t83618_ar)
    t83620_ar = t11320_g(PCons(t14127_g, PCons(t76003_g, NIL)))
    t83621_ar = (((t8548_g))(t83620_ar))(t83619_ar)
    t83622_ar = (((t8548_g))(t83621_ar))(t83614_ar)
    t83623_ar = (((t8548_g))(t83622_ar))(t83612_ar)
    t83624_ar = (((t8548_g))(t83623_ar))(t83610_ar)
    t83625_c = (((t8548_g))(t83624_ar))(t83609_ar)
    t83626_c = PCons(t83625_c, NIL)
    t83627_ar = ((t11397_g))(PCons(t77516_g, NIL))
    t83628_ar = t9360_g(t83561_g)
    t83629_ar = (((t8548_g))(t9225_g))(t83628_ar)
    t83630_c = (((t8548_g))(t83629_ar))(t83627_ar)
    t83631_ar = PCons(t83630_c, t83626_c)
    t83632_ar = t5809_g("!z. ?f g. (!x. x IN {x | x IN s /\\ (p:K->C) x = z}\n                   ==> (f:K->L) x IN {y | y IN t /\\ (q:L->C) y = z} /\\\n                       (g:L->K)(f x) = x) /\\\n              (!y. y IN {y | y IN t /\\ q y = z}\n                   ==> g y IN {x | x IN s /\\ p x = z} /\\ f(g y) = y)")
    t83633_ar = (((t9575_g))(t83632_ar))(t9046_g)
    t83634_ar = ((t8574_g))(t9550_g)
    t83635_ar = (((t8548_g))(t83634_ar))(t83633_ar)
    t83636_tp = (((t8549_g))(t83635_ar))(t83631_ar)
    t83637_tp = t5809_g("!(s:K->bool) (t:L->bool) (p:K->C) (q:L->C).\n        FINITE s /\\ FINITE t /\\\n        (!z. CARD {x | x IN s /\\ p x = z} = CARD {y | y IN t /\\ q y = z})\n        ==> ?f g. (!x. x IN s ==> f x IN t /\\ g(f x) = x /\\ q(f x) = p x) /\\\n                  (!y. y IN t ==> g y IN s /\\ f(g y) = y)")
    t83638_ar = (t83637_tp, t83636_tp)
    t9927_g(t83638_ar)
end
# source sets.ml:4783:2146565
const t83639_g = let
    t83640_ar = ((t17434_g))(NIL)
    t83641_ar = t9360_g(t79460_g)
    t83642_c = (((t8548_g))(t83641_ar))(t83640_ar)
    t83643_c = PCons(t83642_c, NIL)
    t83644_c = (((t8824_g))(t76218_g))(NIL)
    t83645_ar = PCons(t83644_c, t83643_c)
    t83646_ar = t5809_g("t = IMAGE (f:A->B) s")
    t83647_ar = (((t9575_g))(t83646_ar))(t8984_g)
    t83648_ar = ((t8574_g))(t9550_g)
    t83649_ar = (((t8548_g))(t83648_ar))(t83647_ar)
    t83650_tp = (((t8549_g))(t83649_ar))(t83645_ar)
    t83651_tp = t5809_g("!s t f:A->B g.\n        (!x. x IN s ==> f(x) IN t /\\ g(f x) = x) /\\\n        (!y. y IN t ==> g(y) IN s /\\ f(g y) = y) /\\\n        s HAS_SIZE n\n        ==> t HAS_SIZE n")
    t83652_ar = (t83651_tp, t83650_tp)
    t9927_g(t83652_ar)
end
# source sets.ml:4793:2146928
const t83653_g = let
    t83654_ar = ((t17434_g))(NIL)
    t83655_c = t5809_g("f:A->B")
    t83656_c = PCons(t83655_c, NIL)
    t83657_c = t5809_g("g:B->A")
    t83658_ar = PCons(t83657_c, t83656_c)
    t83659_c = t8592_g(t9224_g, t83658_ar)
    t83660_c = PCons(t83659_c, NIL)
    t83661_c = t5809_g("g:B->A")
    t83662_c = PCons(t83661_c, NIL)
    t83663_c = t5809_g("f:A->B")
    t83664_ar = PCons(t83663_c, t83662_c)
    t83665_c = t8592_g(t9224_g, t83664_ar)
    t83666_ar = PCons(t83665_c, t83660_c)
    t83667_ar = t5809_g("a /\\ b /\\ c ==> d <=> a /\\ b ==> c ==> d")
    t83668_c = ((t14044_g))(t83667_ar)
    t83669_ar = PCons(t83668_c, NIL)
    t83670_ar = (((t11276_g))(t83669_ar))(t83639_g)
    t83671_ar = t9360_g(t83670_ar)
    t83672_ar = ((t8574_g))(t9550_g)
    t83673_ar = (((t8548_g))(t83672_ar))(t9062_g)
    t83674_ar = (((t8548_g))(t83673_ar))(t83671_ar)
    t83675_ar = (((t8549_g))(t83674_ar))(t83666_ar)
    t83676_tp = (((t8548_g))(t83675_ar))(t83654_ar)
    t83677_tp = t5809_g("!s t f:A->B g.\n        (!x. x IN s ==> f(x) IN t /\\ g(f x) = x) /\\\n        (!y. y IN t ==> g(y) IN s /\\ f(g y) = y)\n        ==> !n. s HAS_SIZE n <=> t HAS_SIZE n")
    t83678_ar = (t83677_tp, t83676_tp)
    t9927_g(t83678_ar)
end
# source sets.ml:4805:2147399
const t83679_g = let
    t83680_ar = t17435_g(PCons(t78852_g, NIL))
    t83681_ar = t8160_g(t83653_g)
    t83682_ar = (((t301_g))(t9046_g))(t83681_ar)
    t83683_ar = (((t9434_g))(t9046_g))(t83682_ar)
    t83684_ar = t9477_g(t83683_ar)
    t83685_ar = ((t8574_g))(t9225_g)
    t83686_ar = (((t8548_g))(t83685_ar))(t83684_ar)
    t83687_tp = (((t8548_g))(t83686_ar))(t83680_ar)
    t83688_tp = t5809_g("!s t f:A->B g.\n        (FINITE s \\/ FINITE t) /\\\n        (!x. x IN s ==> f(x) IN t /\\ g(f x) = x) /\\\n        (!y. y IN t ==> g(y) IN s /\\ f(g y) = y)\n        ==> CARD s = CARD t")
    t83689_ar = (t83688_tp, t83687_tp)
    t9927_g(t83689_ar)
end
# source sets.ml:4819:2147988
const t83690_g = let
    t83691_ar = ((t17434_g))(PCons(t44023_g, NIL))
    t83692_ar = t11320_g(PCons(t76003_g, NIL))
    t83693_ar = t11320_g(PCons(t76039_g, PCons(t76150_g, PCons(t76074_g, PCons(t76098_g, NIL)))))
    t83694_ar = ((t11330_g))(PCons(t77562_g, NIL))
    t83695_ar = t5809_g("s(0) INSERT {y:A | y << s(0)}")
    t83696_ar = ((t9224_g))(t83695_ar)
    t83697_ar = t9360_g(t77452_g)
    t83698_ar = t11320_g(PCons(t76056_g, NIL))
    t83699_ar = t11320_g(PCons(t81474_g, NIL))
    t83700_ar = t5809_g("(:num)")
    t83701_ar = ((t6794_g))(t83700_ar)
    t83702_ar = (((t301_g))(t9046_g))(t83701_ar)
    t83703_ar = t9477_g(t83702_ar)
    t83704_c = ((t40975_g))(PCons(t44115_g, NIL))
    t83705_ar = PCons(t83704_c, PCons(t8567_g, NIL))
    t83706_ar = t5809_g("s:num->A")
    t83707_ar = t6857_g(t83706_ar, t77796_g)
    t83708_ar = ((t9046_g))(t83707_ar)
    t83709_ar = ((t17434_g))(NIL)
    t83710_ar = t9360_g(t47164_g)
    t83711_c = (((t8548_g))(t83710_ar))(t83709_ar)
    t83712_ar = PCons(t83711_c, PCons(t8567_g, NIL))
    t83713_ar = t5809_g("!m n. m < n ==> (s:num->A) n << s m")
    t83714_ar = (((t9575_g))(t83713_ar))(t8694_g)
    t83715_ar = t5809_g("s:num->A")
    t83716_ar = (((t9480_g))(t83715_ar))(t9517_g)
    t83717_ar = t9477_g(t83716_ar)
    t83718_ar = t11320_g(PCons(t47308_g, NIL))
    t83719_ar = ((t8574_g))(t9550_g)
    t83720_ar = (((t8548_g))(t83719_ar))(t83718_ar)
    t83721_ar = (((t8548_g))(t83720_ar))(t83717_ar)
    t83722_ar = (((t8548_g))(t83721_ar))(t83714_ar)
    t83723_ar = (((t8549_g))(t83722_ar))(t83712_ar)
    t83724_ar = (((t8548_g))(t83723_ar))(t83708_ar)
    t83725_ar = (((t8548_g))(t83724_ar))(t9693_g)
    t83726_ar = (((t8549_g))(t83725_ar))(t83705_ar)
    t83727_ar = (((t8548_g))(t83726_ar))(t83703_ar)
    t83728_ar = (((t8548_g))(t83727_ar))(t83699_ar)
    t83729_ar = (((t8548_g))(t83728_ar))(t83698_ar)
    t83730_ar = (((t8548_g))(t83729_ar))(t83697_ar)
    t83731_ar = (((t8548_g))(t83730_ar))(t83696_ar)
    t83732_ar = (((t8548_g))(t83731_ar))(t83694_ar)
    t83733_ar = (((t8548_g))(t83732_ar))(t83693_ar)
    t83734_ar = (((t8548_g))(t83733_ar))(t43188_g)
    t83735_ar = (((t8548_g))(t83734_ar))(t83692_ar)
    t83736_tp = (((t8548_g))(t83735_ar))(t83691_ar)
    t83737_tp = t5809_g("!(<<). (!x. ~(x << x)) /\\ (!x y z. x << y /\\ y << z ==> x << z) /\\\n          (!x:A. FINITE {y | y << x})\n          ==> WF(<<)")
    t83738_ar = (t83737_tp, t83736_tp)
    t9927_g(t83738_ar)
end
# source sets.ml:4837:2148867
const t83739_g = let
    t83740_ar = ((t76218_g))(NIL)
    t83741_ar = ((t11397_g))(PCons(t81098_g, NIL))
    t83742_ar = t5809_g("{t:A->bool | t SUBSET s}")
    t83743_ar = ((t9224_g))(t83742_ar)
    t83744_ar = t9360_g(t77452_g)
    t83745_ar = t5809_g("t:A->bool")
    t83746_c = ((t9222_g))(t83745_ar)
    t83747_c = PCons(t83746_c, NIL)
    t83748_c = ((t76218_g))(NIL)
    t83749_ar = PCons(t83748_c, t83747_c)
    t83750_ar = t11388_g(PCons(t11499_g, NIL))
    t83751_ar = t9360_g(t83690_g)
    t83752_ar = ((t8574_g))(t9550_g)
    t83753_ar = (((t8548_g))(t83752_ar))(t83751_ar)
    t83754_ar = (((t8548_g))(t83753_ar))(t83750_ar)
    t83755_ar = (((t8548_g))(t83754_ar))(t9267_g)
    t83756_ar = (((t8549_g))(t83755_ar))(t83749_ar)
    t83757_ar = (((t8548_g))(t83756_ar))(t83744_ar)
    t83758_ar = (((t8548_g))(t83757_ar))(t83743_ar)
    t83759_ar = (((t8548_g))(t83758_ar))(t83741_ar)
    t83760_tp = (((t8548_g))(t83759_ar))(t83740_ar)
    t83761_tp = t5809_g("!s:A->bool. FINITE s ==> WF (\\t1 t2. t1 PSUBSET t2 /\\ t2 SUBSET s)")
    t83762_ar = (t83761_tp, t83760_tp)
    t9927_g(t83762_ar)
end
# source sets.ml:4848:2149466
const t83763_g = let
    t83764_ar = t5809_g("s <=_c t <=>\n   ?f:A->B. (!x. x IN s ==> f(x) IN t) /\\\n            (!x y. x IN s /\\ y IN s /\\ f(x) = f(y) ==> x = y)")
    ((t41122_g))(t83764_ar)
end
# source sets.ml:4853:2149616
const t83765_g = let
    t83766_ar = t5809_g("(s:A->bool) <_c (t:B->bool) <=> s <=_c t /\\ ~(t <=_c s)")
    ((t41122_g))(t83766_ar)
end
# source sets.ml:4856:2149705
const t83767_g = let
    t83768_ar = t5809_g("(s:A->bool) =_c (t:B->bool) <=>\n   ?f. (!x. x IN s ==> f(x) IN t) /\\\n       !y. y IN t ==> ?!x. x IN s /\\ (f x = y)")
    ((t41122_g))(t83768_ar)
end
# source sets.ml:4861:2149854
const t83769_g = let
    t83770_ar = t5809_g("(s:A->bool) >=_c (t:B->bool) <=> t <=_c s")
    ((t41122_g))(t83770_ar)
end
# source sets.ml:4864:2149928
const t83771_g = let
    t83772_ar = t5809_g("(s:A->bool) >_c (t:B->bool) <=> t <_c s")
    ((t41122_g))(t83772_ar)
end
# source sets.ml:4867:2150000
const t83773_g = let
    t83774_ar = t17435_g(NIL)
    t83775_ar = t11320_g(PCons(t83763_g, PCons(t77281_g, PCons(t77277_g, PCons(t13922_g, PCons(t14127_g, PCons(t11705_g, NIL)))))))
    t83776_tp = (((t8548_g))(t83775_ar))(t83774_ar)
    t83777_tp = t5809_g("!s t. s <=_c t <=> ?g:A->B. !x. x IN s ==> ?y. y IN t /\\ g y = x")
    t83778_ar = (t83777_tp, t83776_tp)
    t9927_g(t83778_ar)
end
# source sets.ml:4873:2150256
const t83779_g = let
    t83780_ar = t17435_g(NIL)
    t83781_ar = t11320_g(PCons(t83769_g, PCons(t83773_g, NIL)))
    t83782_tp = (((t8548_g))(t83781_ar))(t83780_ar)
    t83783_tp = t5809_g("!s t. s >=_c t <=> ?f:A->B. !y. y IN t ==> ?x. x IN s /\\ (y = f x)")
    t83784_ar = (t83783_tp, t83782_tp)
    t9927_g(t83784_ar)
end
# source sets.ml:4877:2150392
const t83785_g = let
    t83786_ar = t5809_g("COUNTABLE (t:A->bool) <=> (:num) >=_c t")
    ((t41122_g))(t83786_ar)
end
# source sets.ml:4884:2150711
const t83787_g = let
    t83788_ar = t5809_g("sup s = @a:real. (!x. x IN s ==> x <= a) /\\\n                    !b. (!x. x IN s ==> x <= b) ==> a <= b")
    ((t41122_g))(t83788_ar)
end
# source sets.ml:4888:2150846
const t83789_g = let
    t83790_tp = t11388_g(PCons(t83787_g, NIL))
    t83791_tp = t5809_g("!s t. (!b. (!x. x IN s ==> x <= b) <=> (!x. x IN t ==> x <= b))\n         ==> sup s = sup t")
    t83792_ar = (t83791_tp, t83790_tp)
    t9927_g(t83792_ar)
end
# source sets.ml:4893:2150981
const t83793_g = let
    t83794_ar = ((t17434_g))(PCons(t76268_g, NIL))
    t83795_ar = t9360_g(t63430_g)
    t83796_ar = ((t8574_g))(t9550_g)
    t83797_ar = ((t6261_g))(t13592_g)
    t83798_ar = ((t8871_g))(t83797_ar)
    t83799_ar = t11320_g(PCons(t83787_g, NIL))
    t83800_ar = (((t8548_g))(t83799_ar))(t83798_ar)
    t83801_ar = (((t8548_g))(t83800_ar))(t83796_ar)
    t83802_ar = (((t8548_g))(t83801_ar))(t83795_ar)
    t83803_tp = (((t8548_g))(t83802_ar))(t83794_ar)
    t83804_tp = t5809_g("!s. ~(s = {}) /\\ (?b. !x. x IN s ==> x <= b)\n       ==> (!x. x IN s ==> x <= sup s) /\\\n           !b. (!x. x IN s ==> x <= b) ==> sup s <= b")
    t83805_ar = (t83804_tp, t83803_tp)
    t9927_g(t83805_ar)
end
# source sets.ml:4901:2151304
const t83806_g = let
    t83807_ar = ((t40967_g))(PCons(t63051_g, PCons(t63050_g, NIL)))
    t83808_c = ((t6377_g))(t76268_g)
    t83809_ar = PCons(t83808_c, NIL)
    t83810_ar = t11320_g(t83809_ar)
    t83811_ar = t11320_g(PCons(t76609_g, PCons(t76098_g, NIL)))
    t83812_ar = t9360_g(t77233_g)
    t83813_ar = t11320_g(PCons(t11517_g, NIL))
    t83814_ar = (((t8548_g))(t83813_ar))(t83812_ar)
    t83815_ar = (((t8548_g))(t83814_ar))(t83811_ar)
    t83816_ar = (((t8548_g))(t83815_ar))(t83810_ar)
    t83817_tp = (((t8548_g))(t83816_ar))(t83807_ar)
    t83818_tp = t5809_g("!s. FINITE s /\\ ~(s = {}) ==> ?b:real. b IN s /\\ !x. x IN s ==> x <= b")
    t83819_ar = (t83818_tp, t83817_tp)
    t9927_g(t83819_ar)
end
# source sets.ml:4909:2151613
const t83820_g = let
    t83821_tp = ((t40967_g))(PCons(t63049_g, PCons(t83793_g, PCons(t83806_g, NIL))))
    t83822_tp = t5809_g("!s. FINITE s /\\ ~(s = {}) ==> (sup s) IN s /\\ !x. x IN s ==> x <= sup s")
    t83823_ar = (t83822_tp, t83821_tp)
    t9927_g(t83823_ar)
end
# source sets.ml:4913:2151767
const t83824_g = let
    t83825_tp = t17435_g(PCons(t83820_g, PCons(t63050_g, NIL)))
    t83826_tp = t5809_g("!s a. FINITE s /\\ ~(s = {}) ==> (a <= sup s <=> ?x. x IN s /\\ a <= x)")
    t83827_ar = (t83826_tp, t83825_tp)
    t9927_g(t83827_ar)
end
# source sets.ml:4917:2151916
const t83828_g = let
    t83829_tp = t17435_g(PCons(t83820_g, PCons(t63050_g, NIL)))
    t83830_tp = t5809_g("!s a. FINITE s /\\ ~(s = {}) ==> (sup s <= a <=> !x. x IN s ==> x <= a)")
    t83831_ar = (t83830_tp, t83829_tp)
    t9927_g(t83831_ar)
end
# source sets.ml:4921:2152066
const t83832_g = let
    t83833_tp = t17435_g(PCons(t83820_g, PCons(t64339_g, NIL)))
    t83834_tp = t5809_g("!s a. FINITE s /\\ ~(s = {}) ==> (a < sup s <=> ?x. x IN s /\\ a < x)")
    t83835_ar = (t83834_tp, t83833_tp)
    t9927_g(t83835_ar)
end
# source sets.ml:4925:2152214
const t83836_g = let
    t83837_tp = t17435_g(PCons(t83820_g, PCons(t64343_g, NIL)))
    t83838_tp = t5809_g("!s a. FINITE s /\\ ~(s = {}) ==> (sup s < a <=> !x. x IN s ==> x < a)")
    t83839_ar = (t83838_tp, t83837_tp)
    t9927_g(t83839_ar)
end
# source sets.ml:4929:2152363
const t83840_g = let
    t83841_ar = ((t17434_g))(PCons(t65471_g, PCons(t63049_g, NIL)))
    t83842_ar = t9360_g(t13627_g)
    t83843_ar = t11320_g(PCons(t83787_g, NIL))
    t83844_ar = ((t8574_g))(t9550_g)
    t83845_ar = (((t8548_g))(t83844_ar))(t83843_ar)
    t83846_ar = (((t8548_g))(t83845_ar))(t83842_ar)
    t83847_tp = (((t8548_g))(t83846_ar))(t83841_ar)
    t83848_tp = t5809_g("!s b. (!x. x IN s ==> x <= b) /\\\n         (!b'. b' < b ==> ?x. x IN s /\\ b' < x)\n         ==> sup s = b")
    t83849_ar = (t83848_tp, t83847_tp)
    t9927_g(t83849_ar)
end
# source sets.ml:4936:2152628
const t83850_g = let
    t83851_tp = t17435_g(PCons(t83793_g, NIL))
    t83852_tp = t5809_g("!b. ~(s = {}) /\\ (!x. x IN s ==> x <= b) ==> sup s <= b")
    t83853_ar = (t83852_tp, t83851_tp)
    t9927_g(t83853_ar)
end
# source sets.ml:4940:2152734
const t83854_g = let
    t83855_ar = (((t8824_g))(t76218_g))(NIL)
    t83856_ar = t5809_g("t:real->bool")
    t83857_ar = (((t6794_g))(t83856_ar))(t83793_g)
    t83858_ar = ((t9046_g))(t83857_ar)
    t83859_ar = t9360_g(t83850_g)
    t83860_ar = ((t8574_g))(t9550_g)
    t83861_ar = (((t8548_g))(t83860_ar))(t83859_ar)
    t83862_ar = (((t8548_g))(t83861_ar))(t83858_ar)
    t83863_tp = (((t8548_g))(t83862_ar))(t83855_ar)
    t83864_tp = t5809_g("!s t. ~(s = {}) /\\ s SUBSET t /\\ (?b. !x. x IN t ==> x <= b)\n         ==> sup s <= sup t")
    t83865_ar = (t83864_tp, t83863_tp)
    t9927_g(t83865_ar)
end
# source sets.ml:4946:2152970
const t83866_g = let
    t83867_tp = ((t40967_g))(PCons(t83793_g, NIL))
    t83868_tp = t5809_g("!s a b. ~(s = {}) /\\ (!x. x IN s ==> a <= x /\\ x <= b)\n           ==> a <= sup s /\\ sup s <= b")
    t83869_ar = (t83868_tp, t83867_tp)
    t9927_g(t83869_ar)
end
# source sets.ml:4951:2153117
const t83870_g = let
    t83871_c = ((t6377_g))(t65725_g)
    t83872_ar = PCons(t83871_c, PCons(t83866_g, NIL))
    t83873_tp = t11320_g(t83872_ar)
    t83874_tp = t5809_g("!s a. ~(s = {}) /\\ (!x. x IN s ==> abs(x) <= a) ==> abs(sup s) <= a")
    t83875_ar = (t83874_tp, t83873_tp)
    t9927_g(t83875_ar)
end
# source sets.ml:4955:2153274
const t83876_g = let
    t83877_ar = t11320_g(PCons(t83866_g, NIL))
    t83878_ar = t5809_g("abs(x - l):real <= e <=> l - e <= x /\\ x <= l + e")
    t83879_c = ((t69264_g))(t83878_ar)
    t83880_ar = PCons(t83879_c, NIL)
    t83881_ar = t11388_g(t83880_ar)
    t83882_tp = (((t8548_g))(t83881_ar))(t83877_ar)
    t83883_tp = t5809_g("!s l e. ~(s = {}) /\\ (!x. x IN s ==> abs(x - l) <= e)\n           ==> abs(sup s - l) <= e")
    t83884_ar = (t83883_tp, t83882_tp)
    t9927_g(t83884_ar)
end
# source sets.ml:4961:2153512
const t83885_g = let
    t83886_ar = t17435_g(PCons(t63048_g, PCons(t63050_g, PCons(t63049_g, NIL))))
    t83887_c = ((t6377_g))(t63049_g)
    t83888_ar = PCons(t83887_c, PCons(t83824_g, PCons(t83828_g, PCons(t76609_g, PCons(t77562_g, PCons(t77448_g, NIL))))))
    t83889_ar = ((t11397_g))(t83888_ar)
    t83890_tp = (((t8548_g))(t83889_ar))(t83886_ar)
    t83891_tp = t5809_g("!s. FINITE s /\\ ~(s = {})\n       ==> (sup s = a <=> a IN s /\\ !y. y IN s ==> y <= a)")
    t83892_ar = (t83891_tp, t83890_tp)
    t9927_g(t83892_ar)
end
# source sets.ml:4968:2153840
const t83893_g = let
    t83894_ar = ((t17434_g))(PCons(t83820_g, PCons(t63051_g, PCons(t63050_g, NIL))))
    t83895_ar = ((t11397_g))(PCons(t83820_g, PCons(t76098_g, PCons(t63048_g, NIL))))
    t83896_ar = t11320_g(PCons(t63130_g, NIL))
    t83897_ar = t11320_g(PCons(t76112_g, PCons(t63048_g, NIL)))
    t83898_ar = ((t11397_g))(PCons(t83885_g, PCons(t77562_g, PCons(t77448_g, PCons(t76609_g, PCons(t76126_g, PCons(t76070_g, NIL)))))))
    t83899_ar = ((t8574_g))(t9550_g)
    t83900_ar = (((t8548_g))(t83899_ar))(t14101_g)
    t83901_ar = (((t8548_g))(t83900_ar))(t83898_ar)
    t83902_ar = (((t8548_g))(t83901_ar))(t83897_ar)
    t83903_ar = (((t8548_g))(t83902_ar))(t83896_ar)
    t83904_ar = (((t8548_g))(t83903_ar))(t14101_g)
    t83905_ar = (((t8548_g))(t83904_ar))(t83895_ar)
    t83906_tp = (((t8548_g))(t83905_ar))(t83894_ar)
    t83907_tp = t5809_g("!x s. FINITE s ==> sup(x INSERT s) = if s = {} then x else max x (sup s)")
    t83908_ar = (t83907_tp, t83906_tp)
    t9927_g(t83908_ar)
end
# source sets.ml:4978:2154336
const t83909_g = let
    t83910_tp = t11388_g(PCons(t83893_g, PCons(t77448_g, NIL)))
    t83911_tp = t5809_g("!a. sup {a} = a")
    t83912_ar = (t83911_tp, t83910_tp)
    t9927_g(t83912_ar)
end
# source sets.ml:4982:2154426
const t83913_g = let
    t83914_ar = ((t11330_g))(NIL)
    t83915_ar = t5809_g("!x:real. x IN s ==> x <= c")
    t83916_ar = t13728_g(t83915_ar)
    t83917_ar = t11320_g(PCons(t76126_g, NIL))
    t83918_ar = t5809_g("c:real")
    t83919_ar = ((t9222_g))(t83918_ar)
    t83920_ar = t9360_g(t83789_g)
    t83921_ar = ((t8574_g))(t9225_g)
    t83922_ar = (((t8548_g))(t83921_ar))(t83920_ar)
    t83923_ar = (((t8548_g))(t83922_ar))(t83919_ar)
    t83924_ar = (((t8548_g))(t83923_ar))(t83917_ar)
    t83925_ar = (((t8548_g))(t83924_ar))(t83916_ar)
    t83926_ar = (((t8548_g))(t83925_ar))(t83914_ar)
    t83927_tp = (((t8548_g))(t83926_ar))(t69281_g)
    t83928_tp = t5809_g("!a b s. sup (b INSERT a INSERT s) = sup (max a b INSERT s)")
    t83929_ar = (t83928_tp, t83927_tp)
    t9927_g(t83929_ar)
end
# source sets.ml:4989:2154722
const t83930_g = let
    t83931_tp = ((t40967_g))(PCons(t83793_g, NIL))
    t83932_tp = t5809_g("!s a b y. y IN s /\\ a <= y /\\ (!x. x IN s ==> x <= b) ==> a <= sup s")
    t83933_ar = (t83932_tp, t83931_tp)
    t9927_g(t83933_ar)
end
# source sets.ml:4993:2154839
const t83934_g = let
    t83935_tp = ((t40967_g))(PCons(t83793_g, NIL))
    t83936_tp = t5809_g("!s y. ~(s = {}) /\\ (?b. !x. x IN s ==> x <= b)\n         ==> (sup s <= y <=> !x. x IN s ==> x <= y)")
    t83937_ar = (t83936_tp, t83935_tp)
    t9927_g(t83937_ar)
end
# source sets.ml:4998:2154989
const t83938_g = let
    t83939_ar = (((t8824_g))(t76218_g))(NIL)
    t83940_ar = t9360_g(t83789_g)
    t83941_c = ((t6377_g))(t83909_g)
    t83942_ar = PCons(t83941_c, NIL)
    t83943_ar = t11311_g(t5977_g, t83942_ar)
    t83944_ar = ((t8574_g))(t9550_g)
    t83945_ar = (((t8548_g))(t83944_ar))(t83943_ar)
    t83946_ar = (((t8548_g))(t83945_ar))(t83940_ar)
    t83947_tp = (((t8548_g))(t83946_ar))(t83939_ar)
    t83948_tp = t5809_g("!s b. (!c. (!x. x IN s ==> x <= c) <=> b <= c) ==> sup s = b")
    t83949_ar = (t83948_tp, t83947_tp)
    t9927_g(t83949_ar)
end
# source sets.ml:5003:2155194
const t83950_g = let
    t83951_ar = ((t40975_g))(PCons(t83793_g, PCons(t63050_g, NIL)))
    t83952_ar = t11320_g(PCons(t76138_g, PCons(t65761_g, NIL)))
    t83953_ar = t9360_g(t83938_g)
    t83954_ar = ((t8574_g))(t9550_g)
    t83955_ar = (((t8548_g))(t83954_ar))(t83953_ar)
    t83956_ar = (((t8548_g))(t83955_ar))(t83952_ar)
    t83957_tp = (((t8548_g))(t83956_ar))(t83951_ar)
    t83958_tp = t5809_g("!s t. ~(s = {}) /\\ ~(t = {}) /\\\n         (?b. !x. x IN s ==> x <= b) /\\ (?c. !x. x IN t ==> x <= c)\n         ==> sup(s UNION t) = max (sup s) (sup t)")
    t83959_ar = (t83958_tp, t83957_tp)
    t9927_g(t83959_ar)
end
# source sets.ml:5011:2155511
const t83960_g = let
    t83961_tp = t17435_g(PCons(t83930_g, PCons(t63048_g, NIL)))
    t83962_tp = t5809_g("!s a. (?b. !x. x IN s ==> x <= b) /\\ a IN s ==> a <= sup s")
    t83963_ar = (t83962_tp, t83961_tp)
    t9927_g(t83963_ar)
end
# source sets.ml:5015:2155645
const t83964_g = let
    t83965_ar = ((t17434_g))(NIL)
    t83966_ar = (((t8779_g))("sup"))(t9360_g)
    t83967_ar = ((t12106_g))("_ sup")
    t83968_ar = ((t476_g))(t6508_g)
    t83969_ar = t8160_g(t83793_g)
    t83970_ar = (((t301_g))(t9046_g))(t83969_ar)
    t83971_ar = (((t301_g))(t83970_ar))(t83968_ar)
    t83972_ar = ((((t8836_g))(t83971_ar))("npty bound"))(NIL)
    t83973_ar = t11320_g(PCons(t64388_g, NIL))
    t83974_ar = (((t8779_g))("lt"))(t9046_g)
    t83975_ar = t11270_g(PCons(t13812_g, PCons(t13762_g, PCons(t64388_g, NIL))))
    t83976_ar = ((t8681_g))("hp")
    t83977_ar = (((t301_g))(t83976_ar))(t83975_ar)
    t83978_ar = ((t13798_g))(t83977_ar)
    t83979_ar = ((t12106_g))("!s c; npty bound lt")
    t83980_ar = (((t8548_g))(t83979_ar))(t83978_ar)
    t83981_ar = (((t8548_g))(t83980_ar))(t83974_ar)
    t83982_ar = (((t8548_g))(t83981_ar))(t83973_ar)
    t83983_ar = (((t8548_g))(t83982_ar))(t83972_ar)
    t83984_ar = (((t8548_g))(t83983_ar))(t83967_ar)
    t83985_ar = (((t8548_g))(t83984_ar))(t83966_ar)
    t83986_tp = (((t8548_g))(t83985_ar))(t83965_ar)
    t83987_tp = t5809_g("!s c. ~(s = {}) /\\ (?b. !x. x IN s ==> x <= b) /\\ c < sup s\n         ==> ?x. x IN s /\\ c < x")
    t83988_ar = (t83987_tp, t83986_tp)
    t9927_g(t83988_ar)
end
# source sets.ml:5026:2156119
const t83989_g = let
    t83990_ar = t17435_g(PCons(t63051_g, NIL))
    t83991_ar = t11320_g(PCons(t76098_g, PCons(t76070_g, NIL)))
    t83992_c = ((t6377_g))(t63049_g)
    t83993_ar = PCons(t83992_c, PCons(t83828_g, PCons(t83824_g, PCons(t76053_g, PCons(t76609_g, PCons(t65761_g, PCons(t65749_g, NIL)))))))
    t83994_ar = t11388_g(t83993_ar)
    t83995_ar = (((t8548_g))(t83994_ar))(t83991_ar)
    t83996_tp = (((t8548_g))(t83995_ar))(t83990_ar)
    t83997_tp = t5809_g("!x y. max x y = sup {x,y}")
    t83998_ar = (t83997_tp, t83996_tp)
    t9927_g(t83998_ar)
end
# source sets.ml:5032:2156395
const t83999_g = let
    t84000_ar = t5809_g("inf s = @a:real. (!x. x IN s ==> a <= x) /\\\n                    !b. (!x. x IN s ==> b <= x) ==> b <= a")
    ((t41122_g))(t84000_ar)
end
# source sets.ml:5036:2156530
const t84001_g = let
    t84002_tp = t11388_g(PCons(t83999_g, NIL))
    t84003_tp = t5809_g("!s t. (!a. (!x. x IN s ==> a <= x) <=> (!x. x IN t ==> a <= x))\n         ==> inf s = inf t")
    t84004_ar = (t84003_tp, t84002_tp)
    t9927_g(t84004_ar)
end
# source sets.ml:5041:2156665
const t84005_g = let
    t84006_ar = ((t17434_g))(PCons(t63769_g, PCons(t76268_g, PCons(t63842_g, NIL))))
    t84007_c = ((t6377_g))(t76268_g)
    t84008_ar = PCons(t84007_c, PCons(t76116_g, NIL))
    t84009_ar = t11320_g(t84008_ar)
    t84010_ar = t5809_g("a = sup (IMAGE (--) s)")
    t84011_ar = t11400_g(t84010_ar)
    t84012_ar = t11320_g(PCons(t63769_g, NIL))
    t84013_ar = t5809_g("IMAGE (--) (s:real->bool)")
    t84014_ar = (((t6794_g))(t84013_ar))(t83793_g)
    t84015_ar = ((t9046_g))(t84014_ar)
    t84016_ar = t5809_g("--(sup (IMAGE (--) s))")
    t84017_ar = ((t9224_g))(t84016_ar)
    t84018_c = ((t6377_g))(t63842_g)
    t84019_ar = PCons(t84018_c, NIL)
    t84020_ar = t11326_g(t84019_ar)
    t84021_ar = ((t6261_g))(t13592_g)
    t84022_ar = ((t8871_g))(t84021_ar)
    t84023_ar = t11320_g(PCons(t83999_g, NIL))
    t84024_ar = (((t8548_g))(t9225_g))(t9550_g)
    t84025_ar = (((t8548_g))(t84024_ar))(t84023_ar)
    t84026_ar = (((t8548_g))(t84025_ar))(t84022_ar)
    t84027_ar = (((t8548_g))(t84026_ar))(t84020_ar)
    t84028_ar = (((t8548_g))(t84027_ar))(t84017_ar)
    t84029_ar = (((t8548_g))(t84028_ar))(t84015_ar)
    t84030_ar = (((t8548_g))(t84029_ar))(t84012_ar)
    t84031_ar = (((t8548_g))(t84030_ar))(t84011_ar)
    t84032_ar = (((t8548_g))(t84031_ar))(t84009_ar)
    t84033_tp = (((t8548_g))(t84032_ar))(t84006_ar)
    t84034_tp = t5809_g("!s. ~(s = {}) /\\ (?b. !x. x IN s ==> b <= x)\n       ==> (!x. x IN s ==> inf s <= x) /\\\n           !b. (!x. x IN s ==> b <= x) ==> b <= inf s")
    t84035_ar = (t84034_tp, t84033_tp)
    t9927_g(t84035_ar)
end
# source sets.ml:5055:2157256
const t84036_g = let
    t84037_ar = ((t40967_g))(PCons(t63051_g, PCons(t63050_g, NIL)))
    t84038_c = ((t6377_g))(t76268_g)
    t84039_ar = PCons(t84038_c, NIL)
    t84040_ar = t11320_g(t84039_ar)
    t84041_ar = t11320_g(PCons(t76609_g, PCons(t76098_g, NIL)))
    t84042_ar = t9360_g(t77233_g)
    t84043_ar = t11320_g(PCons(t11517_g, NIL))
    t84044_ar = (((t8548_g))(t84043_ar))(t84042_ar)
    t84045_ar = (((t8548_g))(t84044_ar))(t84041_ar)
    t84046_ar = (((t8548_g))(t84045_ar))(t84040_ar)
    t84047_tp = (((t8548_g))(t84046_ar))(t84037_ar)
    t84048_tp = t5809_g("!s. FINITE s /\\ ~(s = {}) ==> ?b:real. b IN s /\\ !x. x IN s ==> b <= x")
    t84049_ar = (t84048_tp, t84047_tp)
    t9927_g(t84049_ar)
end
# source sets.ml:5063:2157565
const t84050_g = let
    t84051_tp = ((t40967_g))(PCons(t84005_g, PCons(t84036_g, PCons(t63049_g, NIL))))
    t84052_tp = t5809_g("!s. FINITE s /\\ ~(s = {}) ==> (inf s) IN s /\\ !x. x IN s ==> inf s <= x")
    t84053_ar = (t84052_tp, t84051_tp)
    t9927_g(t84053_ar)
end
# source sets.ml:5067:2157719
const t84054_g = let
    t84055_tp = t17435_g(PCons(t84050_g, PCons(t63050_g, NIL)))
    t84056_tp = t5809_g("!s a. FINITE s /\\ ~(s = {}) ==> (a <= inf s <=> !x. x IN s ==> a <= x)")
    t84057_ar = (t84056_tp, t84055_tp)
    t9927_g(t84057_ar)
end
# source sets.ml:5071:2157868
const t84058_g = let
    t84059_tp = t17435_g(PCons(t84050_g, PCons(t63050_g, NIL)))
    t84060_tp = t5809_g("!s a. FINITE s /\\ ~(s = {}) ==> (inf s <= a <=> ?x. x IN s /\\ x <= a)")
    t84061_ar = (t84060_tp, t84059_tp)
    t9927_g(t84061_ar)
end
# source sets.ml:5075:2158017
const t84062_g = let
    t84063_tp = t17435_g(PCons(t84050_g, PCons(t64339_g, NIL)))
    t84064_tp = t5809_g("!s a. FINITE s /\\ ~(s = {}) ==> (a < inf s <=> !x. x IN s ==> a < x)")
    t84065_ar = (t84064_tp, t84063_tp)
    t9927_g(t84065_ar)
end
# source sets.ml:5079:2158166
const t84066_g = let
    t84067_tp = t17435_g(PCons(t84050_g, PCons(t64343_g, NIL)))
    t84068_tp = t5809_g("!s a. FINITE s /\\ ~(s = {}) ==> (inf s < a <=> ?x. x IN s /\\ x < a)")
    t84069_ar = (t84068_tp, t84067_tp)
    t9927_g(t84069_ar)
end
# source sets.ml:5083:2158314
const t84070_g = let
    t84071_ar = ((t17434_g))(PCons(t65471_g, PCons(t63049_g, NIL)))
    t84072_ar = t9360_g(t13627_g)
    t84073_ar = t11320_g(PCons(t83999_g, NIL))
    t84074_ar = ((t8574_g))(t9550_g)
    t84075_ar = (((t8548_g))(t84074_ar))(t84073_ar)
    t84076_ar = (((t8548_g))(t84075_ar))(t84072_ar)
    t84077_tp = (((t8548_g))(t84076_ar))(t84071_ar)
    t84078_tp = t5809_g("!s b. (!x. x IN s ==> b <= x) /\\\n         (!b'. b < b' ==> ?x. x IN s /\\ x < b')\n         ==> inf s = b")
    t84079_ar = (t84078_tp, t84077_tp)
    t9927_g(t84079_ar)
end
# source sets.ml:5090:2158579
const t84080_g = let
    t84081_tp = t17435_g(PCons(t84005_g, NIL))
    t84082_tp = t5809_g("!b. ~(s = {}) /\\ (!x. x IN s ==> b <= x) ==> b <= inf s")
    t84083_ar = (t84082_tp, t84081_tp)
    t9927_g(t84083_ar)
end
# source sets.ml:5094:2158685
const t84084_g = let
    t84085_ar = (((t8824_g))(t76218_g))(NIL)
    t84086_ar = t5809_g("s:real->bool")
    t84087_ar = (((t6794_g))(t84086_ar))(t84005_g)
    t84088_ar = ((t9046_g))(t84087_ar)
    t84089_ar = t9360_g(t84080_g)
    t84090_ar = ((t8574_g))(t9550_g)
    t84091_ar = (((t8548_g))(t84090_ar))(t84089_ar)
    t84092_ar = (((t8548_g))(t84091_ar))(t84088_ar)
    t84093_tp = (((t8548_g))(t84092_ar))(t84085_ar)
    t84094_tp = t5809_g("!s t. ~(t = {}) /\\ t SUBSET s /\\ (?b. !x. x IN s ==> b <= x)\n         ==> inf s <= inf t")
    t84095_ar = (t84094_tp, t84093_tp)
    t9927_g(t84095_ar)
end
# source sets.ml:5100:2158921
const t84096_g = let
    t84097_tp = ((t40967_g))(PCons(t84005_g, NIL))
    t84098_tp = t5809_g("!s a b. ~(s = {}) /\\ (!x. x IN s ==> a <= x /\\ x <= b)\n           ==> a <= inf s /\\ inf s <= b")
    t84099_ar = (t84098_tp, t84097_tp)
    t9927_g(t84099_ar)
end
# source sets.ml:5105:2159068
const t84100_g = let
    t84101_c = ((t6377_g))(t65725_g)
    t84102_ar = PCons(t84101_c, PCons(t84096_g, NIL))
    t84103_tp = t11320_g(t84102_ar)
    t84104_tp = t5809_g("!s a. ~(s = {}) /\\ (!x. x IN s ==> abs(x) <= a) ==> abs(inf s) <= a")
    t84105_ar = (t84104_tp, t84103_tp)
    t9927_g(t84105_ar)
end
# source sets.ml:5109:2159225
const t84106_g = let
    t84107_ar = t11320_g(PCons(t84096_g, NIL))
    t84108_ar = t5809_g("abs(x - l):real <= e <=> l - e <= x /\\ x <= l + e")
    t84109_c = ((t69264_g))(t84108_ar)
    t84110_ar = PCons(t84109_c, NIL)
    t84111_ar = t11388_g(t84110_ar)
    t84112_tp = (((t8548_g))(t84111_ar))(t84107_ar)
    t84113_tp = t5809_g("!s l e. ~(s = {}) /\\ (!x. x IN s ==> abs(x - l) <= e)\n           ==> abs(inf s - l) <= e")
    t84114_ar = (t84113_tp, t84112_tp)
    t9927_g(t84114_ar)
end
# source sets.ml:5115:2159463
const t84115_g = let
    t84116_tp = ((t40967_g))(PCons(t84058_g, PCons(t84054_g, NIL)))
    t84117_tp = t5809_g("!s. FINITE s /\\ ~(s = {})\n       ==> (inf s = a <=> a IN s /\\ !y. y IN s ==> a <= y)")
    t84118_ar = (t84117_tp, t84116_tp)
    t9927_g(t84118_ar)
end
# source sets.ml:5120:2159638
const t84119_g = let
    t84120_ar = ((t17434_g))(PCons(t84050_g, PCons(t63051_g, PCons(t63050_g, NIL))))
    t84121_ar = ((t11397_g))(PCons(t84050_g, PCons(t76098_g, PCons(t63048_g, NIL))))
    t84122_ar = t11320_g(PCons(t63132_g, NIL))
    t84123_ar = t11320_g(PCons(t76112_g, PCons(t63048_g, NIL)))
    t84124_ar = ((t11397_g))(PCons(t84115_g, PCons(t77562_g, PCons(t77448_g, PCons(t76609_g, PCons(t76126_g, PCons(t76070_g, NIL)))))))
    t84125_ar = ((t8574_g))(t9550_g)
    t84126_ar = (((t8548_g))(t84125_ar))(t14101_g)
    t84127_ar = (((t8548_g))(t84126_ar))(t84124_ar)
    t84128_ar = (((t8548_g))(t84127_ar))(t84123_ar)
    t84129_ar = (((t8548_g))(t84128_ar))(t84122_ar)
    t84130_ar = (((t8548_g))(t84129_ar))(t14101_g)
    t84131_ar = (((t8548_g))(t84130_ar))(t84121_ar)
    t84132_tp = (((t8548_g))(t84131_ar))(t84120_ar)
    t84133_tp = t5809_g("!x s. FINITE s ==> inf(x INSERT s) = if s = {} then x else min x (inf s)")
    t84134_ar = (t84133_tp, t84132_tp)
    t9927_g(t84134_ar)
end
# source sets.ml:5130:2160134
const t84135_g = let
    t84136_tp = t11388_g(PCons(t84119_g, PCons(t77448_g, NIL)))
    t84137_tp = t5809_g("!a. inf {a} = a")
    t84138_ar = (t84137_tp, t84136_tp)
    t9927_g(t84138_ar)
end
# source sets.ml:5134:2160224
const t84139_g = let
    t84140_ar = ((t11330_g))(NIL)
    t84141_ar = t5809_g("!x:real. x IN s ==> c <= x")
    t84142_ar = t13728_g(t84141_ar)
    t84143_ar = t11320_g(PCons(t76126_g, NIL))
    t84144_ar = t5809_g("c:real")
    t84145_ar = ((t9222_g))(t84144_ar)
    t84146_ar = t9360_g(t84001_g)
    t84147_ar = ((t8574_g))(t9225_g)
    t84148_ar = (((t8548_g))(t84147_ar))(t84146_ar)
    t84149_ar = (((t8548_g))(t84148_ar))(t84145_ar)
    t84150_ar = (((t8548_g))(t84149_ar))(t84143_ar)
    t84151_ar = (((t8548_g))(t84150_ar))(t84142_ar)
    t84152_ar = (((t8548_g))(t84151_ar))(t84140_ar)
    t84153_tp = (((t8548_g))(t84152_ar))(t69281_g)
    t84154_tp = t5809_g("!a b s. inf (b INSERT a INSERT s) = inf (min a b INSERT s)")
    t84155_ar = (t84154_tp, t84153_tp)
    t9927_g(t84155_ar)
end
# source sets.ml:5141:2160520
const t84156_g = let
    t84157_ar = ((t11397_g))(PCons(t83893_g, PCons(t84119_g, PCons(t77448_g, NIL))))
    t84158_c = (((t8548_g))(t9550_g))(t84157_ar)
    t84159_c = PCons(t84158_c, NIL)
    t84160_ar = ((t17434_g))(PCons(t83793_g, PCons(t65722_g, PCons(t84005_g, NIL))))
    t84161_c = ((t6377_g))(t63049_g)
    t84162_ar = PCons(t84161_c, NIL)
    t84163_ar = ((t11330_g))(t84162_ar)
    t84164_ar = t5809_g("~(s = {}) /\\ (!x. x IN s ==> x = a) ==> s = {a}")
    t84165_ar = t76249_g(t84164_ar)
    t84166_ar = t9360_g(t84165_ar)
    t84167_ar = t5809_g("sup s")
    t84168_ar = ((t9224_g))(t84167_ar)
    t84169_ar = (((t8548_g))(t9020_g))(t84168_ar)
    t84170_ar = (((t8548_g))(t84169_ar))(t84166_ar)
    t84171_ar = (((t8548_g))(t84170_ar))(t84163_ar)
    t84172_c = (((t8548_g))(t84171_ar))(t84160_ar)
    t84173_ar = PCons(t84172_c, t84159_c)
    t84174_ar = ((t8574_g))(t9550_g)
    t84175_ar = (((t8548_g))(t84174_ar))(t9062_g)
    t84176_tp = (((t8549_g))(t84175_ar))(t84173_ar)
    t84177_tp = t5809_g("!s. ~(s = {}) /\\ (?B. !x. x IN s ==> abs(x) <= B)\n       ==> (sup s = inf s <=> ?a. s = {a})")
    t84178_ar = (t84177_tp, t84176_tp)
    t9927_g(t84178_ar)
end
# source sets.ml:5152:2160996
const t84179_g = let
    t84180_tp = ((t40967_g))(PCons(t84005_g, NIL))
    t84181_tp = t5809_g("!s a b y. y IN s /\\ y <= b /\\ (!x. x IN s ==> a <= x) ==> inf s <= b")
    t84182_ar = (t84181_tp, t84180_tp)
    t9927_g(t84182_ar)
end
# source sets.ml:5156:2161113
const t84183_g = let
    t84184_tp = ((t40967_g))(PCons(t84005_g, NIL))
    t84185_tp = t5809_g("!s y. ~(s = {}) /\\ (?b. !x. x IN s ==> b <= x)\n         ==> (y <= inf s <=> !x. x IN s ==> y <= x)")
    t84186_ar = (t84185_tp, t84184_tp)
    t9927_g(t84186_ar)
end
# source sets.ml:5161:2161263
const t84187_g = let
    t84188_ar = (((t8824_g))(t76218_g))(NIL)
    t84189_ar = t9360_g(t84001_g)
    t84190_c = ((t6377_g))(t84135_g)
    t84191_ar = PCons(t84190_c, NIL)
    t84192_ar = t11311_g(t5977_g, t84191_ar)
    t84193_ar = ((t8574_g))(t9550_g)
    t84194_ar = (((t8548_g))(t84193_ar))(t84192_ar)
    t84195_ar = (((t8548_g))(t84194_ar))(t84189_ar)
    t84196_tp = (((t8548_g))(t84195_ar))(t84188_ar)
    t84197_tp = t5809_g("!s b. (!c. (!x. x IN s ==> c <= x) <=> c <= b) ==> inf s = b")
    t84198_ar = (t84197_tp, t84196_tp)
    t9927_g(t84198_ar)
end
# source sets.ml:5166:2161468
const t84199_g = let
    t84200_ar = ((t40975_g))(PCons(t84005_g, PCons(t63050_g, NIL)))
    t84201_ar = t11320_g(PCons(t76138_g, PCons(t65752_g, NIL)))
    t84202_ar = t9360_g(t84187_g)
    t84203_ar = ((t8574_g))(t9550_g)
    t84204_ar = (((t8548_g))(t84203_ar))(t84202_ar)
    t84205_ar = (((t8548_g))(t84204_ar))(t84201_ar)
    t84206_tp = (((t8548_g))(t84205_ar))(t84200_ar)
    t84207_tp = t5809_g("!s t. ~(s = {}) /\\ ~(t = {}) /\\\n         (?b. !x. x IN s ==> b <= x) /\\ (?c. !x. x IN t ==> c <= x)\n         ==> inf(s UNION t) = min (inf s) (inf t)")
    t84208_ar = (t84207_tp, t84206_tp)
    t9927_g(t84208_ar)
end
# source sets.ml:5174:2161785
const t84209_g = let
    t84210_tp = t17435_g(PCons(t84179_g, PCons(t63048_g, NIL)))
    t84211_tp = t5809_g("!s a. (?b. !x. x IN s ==> b <= x) /\\ a IN s ==> inf s <= a")
    t84212_ar = (t84211_tp, t84210_tp)
    t9927_g(t84212_ar)
end
# source sets.ml:5178:2161919
const t84213_g = let
    t84214_ar = ((t17434_g))(NIL)
    t84215_ar = (((t8779_g))("inf"))(t9360_g)
    t84216_ar = ((t12106_g))("_ inf")
    t84217_ar = ((t476_g))(t6508_g)
    t84218_ar = t8160_g(t84005_g)
    t84219_ar = (((t301_g))(t9046_g))(t84218_ar)
    t84220_ar = (((t301_g))(t84219_ar))(t84217_ar)
    t84221_ar = ((((t8836_g))(t84220_ar))("npty bound"))(NIL)
    t84222_ar = t11320_g(PCons(t64388_g, NIL))
    t84223_ar = (((t8779_g))("lt"))(t9046_g)
    t84224_ar = t11270_g(PCons(t13812_g, PCons(t13762_g, PCons(t64388_g, NIL))))
    t84225_ar = ((t8681_g))("hp")
    t84226_ar = (((t301_g))(t84225_ar))(t84224_ar)
    t84227_ar = ((t13798_g))(t84226_ar)
    t84228_ar = ((t12106_g))("!s c; npty bound lt")
    t84229_ar = (((t8548_g))(t84228_ar))(t84227_ar)
    t84230_ar = (((t8548_g))(t84229_ar))(t84223_ar)
    t84231_ar = (((t8548_g))(t84230_ar))(t84222_ar)
    t84232_ar = (((t8548_g))(t84231_ar))(t84221_ar)
    t84233_ar = (((t8548_g))(t84232_ar))(t84216_ar)
    t84234_ar = (((t8548_g))(t84233_ar))(t84215_ar)
    t84235_tp = (((t8548_g))(t84234_ar))(t84214_ar)
    t84236_tp = t5809_g("!s c. ~(s = {}) /\\ (?b. !x. x IN s ==> b <= x) /\\ inf s < c\n         ==> ?x. x IN s /\\ x < c")
    t84237_ar = (t84236_tp, t84235_tp)
    t9927_g(t84237_ar)
end
# source sets.ml:5189:2162393
const t84238_g = let
    t84239_ar = t17435_g(PCons(t63051_g, NIL))
    t84240_ar = t11320_g(PCons(t76098_g, PCons(t76070_g, NIL)))
    t84241_c = ((t6377_g))(t63049_g)
    t84242_ar = PCons(t84241_c, PCons(t84058_g, PCons(t84054_g, PCons(t76053_g, PCons(t76609_g, PCons(t65764_g, PCons(t65752_g, NIL)))))))
    t84243_ar = t11388_g(t84242_ar)
    t84244_ar = (((t8548_g))(t84243_ar))(t84240_ar)
    t84245_tp = (((t8548_g))(t84244_ar))(t84239_ar)
    t84246_tp = t5809_g("!x y. min x y = inf {x,y}")
    t84247_ar = (t84246_tp, t84245_tp)
    t9927_g(t84247_ar)
end
# source sets.ml:5199:2162910
const t84248_evalres = let
    t84249_d = ((t2905_g))(("has_inf", (12, "right")))
    nothing
end
# source sets.ml:5200:2162952
const t84250_evalres = let
    t84251_d = ((t2905_g))(("has_sup", (12, "right")))
    nothing
end
# source sets.ml:5202:2162995
const t84252_g = let
    t84253_ar = t5809_g("s has_inf b <=> (!c. (!x:real. x IN s ==> c <= x) <=> c <= b)")
    ((t41122_g))(t84253_ar)
end
# source sets.ml:5205:2163093
const t84254_g = let
    t84255_ar = t5809_g("s has_sup b <=> (!c. (!x:real. x IN s ==> x <= c) <=> b <= c)")
    ((t41122_g))(t84255_ar)
end
# source sets.ml:5208:2163191
const t84256_g = let
    t84257_ar = t17435_g(PCons(t63048_g, NIL))
    t84258_ar = t11320_g(PCons(t84252_g, NIL))
    t84259_ar = ((t8574_g))(t9225_g)
    t84260_ar = (((t8548_g))(t84259_ar))(t84258_ar)
    t84261_tp = (((t8548_g))(t84260_ar))(t84257_ar)
    t84262_tp = t5809_g("!s b x. s has_inf b /\\ x IN s ==> b <= x")
    t84263_ar = (t84262_tp, t84261_tp)
    t9927_g(t84263_ar)
end
# source sets.ml:5212:2163340
const t84264_g = let
    t84265_ar = t17435_g(PCons(t63048_g, NIL))
    t84266_ar = t11320_g(PCons(t84254_g, NIL))
    t84267_ar = ((t8574_g))(t9225_g)
    t84268_ar = (((t8548_g))(t84267_ar))(t84266_ar)
    t84269_tp = (((t8548_g))(t84268_ar))(t84265_ar)
    t84270_tp = t5809_g("!s b x. s has_sup b /\\ x IN s ==> x <= b")
    t84271_ar = (t84270_tp, t84269_tp)
    t9927_g(t84271_ar)
end
# source sets.ml:5216:2163489
const t84272_g = let
    t84273_ar = ((t11397_g))(NIL)
    t84274_ar = t5809_g("l:real")
    t84275_ar = (((t9405_g))(t63050_g))(t84274_ar)
    t84276_ar = ((t8574_g))(t9550_g)
    t84277_ar = ((t11330_g))(NIL)
    t84278_ar = ((t8710_g))(t8984_g)
    t84279_ar = ((t17434_g))(NIL)
    t84280_ar = ((t11330_g))(NIL)
    t84281_c = (((t8548_g))(t84280_ar))(t84279_ar)
    t84282_ar = PCons(t84281_c, PCons(t8567_g, NIL))
    t84283_ar = t5809_g("s:real->bool")
    t84284_ar = (((t6794_g))(t84283_ar))(t84005_g)
    t84285_ar = ((t9046_g))(t84284_ar)
    t84286_ar = (((t8548_g))(t9225_g))(t84285_ar)
    t84287_ar = (((t8548_g))(t84286_ar))(t9693_g)
    t84288_ar = (((t8549_g))(t84287_ar))(t84282_ar)
    t84289_ar = (((t8548_g))(t84288_ar))(t84278_ar)
    t84290_ar = (((t8548_g))(t84289_ar))(t9550_g)
    t84291_ar = (((t8548_g))(t84290_ar))(t9062_g)
    t84292_ar = (((t8548_g))(t84291_ar))(t84277_ar)
    t84293_ar = (((t8548_g))(t84292_ar))(t84276_ar)
    t84294_ar = (((t8548_g))(t84293_ar))(t84275_ar)
    t84295_c = (((t8548_g))(t84294_ar))(t84273_ar)
    t84296_c = PCons(t84295_c, NIL)
    t84297_ar = ((t11330_g))(NIL)
    t84298_ar = t9360_g(t84187_g)
    t84299_ar = t17435_g(PCons(t63048_g, NIL))
    t84300_ar = ((t11330_g))(NIL)
    t84301_c = (((t8548_g))(t84300_ar))(t84299_ar)
    t84302_ar = PCons(t84301_c, PCons(t8567_g, NIL))
    t84303_ar = t5809_g("l + &1:real")
    t84304_ar = ((t9224_g))(t84303_ar)
    t84305_ar = t11320_g(PCons(t76070_g, PCons(t13844_g, NIL)))
    t84306_ar = ((t8710_g))(t9046_g)
    t84307_ar = ((t13798_g))(t8984_g)
    t84308_ar = (((t8548_g))(t84307_ar))(t84306_ar)
    t84309_ar = (((t8548_g))(t84308_ar))(t84305_ar)
    t84310_ar = (((t8548_g))(t84309_ar))(t84304_ar)
    t84311_c = (((t8548_g))(t84310_ar))(t69281_g)
    t84312_ar = PCons(t84311_c, PCons(t8567_g, NIL))
    t84313_ar = (((t8549_g))(t9267_g))(t84312_ar)
    t84314_ar = (((t8548_g))(t84313_ar))(t9267_g)
    t84315_ar = (((t8549_g))(t84314_ar))(t84302_ar)
    t84316_ar = (((t8548_g))(t84315_ar))(t84298_ar)
    t84317_c = (((t8548_g))(t84316_ar))(t84297_ar)
    t84318_ar = PCons(t84317_c, t84296_c)
    t84319_ar = t11320_g(PCons(t84252_g, NIL))
    t84320_ar = (((t8548_g))(t9225_g))(t9225_g)
    t84321_ar = (((t8548_g))(t84320_ar))(t84319_ar)
    t84322_ar = (((t8548_g))(t84321_ar))(t9062_g)
    t84323_ar = (((t8548_g))(t84322_ar))(t9550_g)
    t84324_tp = (((t8549_g))(t84323_ar))(t84318_ar)
    t84325_tp = t5809_g("!s l. s has_inf l <=>\n         ~(s = {}) /\\\n         (?b. !x. x IN s ==> b <= x) /\\\n         inf s = l")
    t84326_ar = (t84325_tp, t84324_tp)
    t9927_g(t84326_ar)
end
# source sets.ml:5237:2164329
const t84327_g = let
    t84328_ar = ((t11397_g))(NIL)
    t84329_ar = t5809_g("l:real")
    t84330_ar = (((t9405_g))(t63050_g))(t84329_ar)
    t84331_ar = ((t8574_g))(t9550_g)
    t84332_ar = ((t11330_g))(NIL)
    t84333_ar = ((t8710_g))(t8984_g)
    t84334_ar = ((t17434_g))(NIL)
    t84335_ar = ((t11330_g))(NIL)
    t84336_c = (((t8548_g))(t84335_ar))(t84334_ar)
    t84337_ar = PCons(t84336_c, PCons(t8567_g, NIL))
    t84338_ar = t5809_g("s:real->bool")
    t84339_ar = (((t6794_g))(t84338_ar))(t83793_g)
    t84340_ar = ((t9046_g))(t84339_ar)
    t84341_ar = (((t8548_g))(t9225_g))(t84340_ar)
    t84342_ar = (((t8548_g))(t84341_ar))(t9693_g)
    t84343_ar = (((t8549_g))(t84342_ar))(t84337_ar)
    t84344_ar = (((t8548_g))(t84343_ar))(t84333_ar)
    t84345_ar = (((t8548_g))(t84344_ar))(t9550_g)
    t84346_ar = (((t8548_g))(t84345_ar))(t9062_g)
    t84347_ar = (((t8548_g))(t84346_ar))(t84332_ar)
    t84348_ar = (((t8548_g))(t84347_ar))(t84331_ar)
    t84349_ar = (((t8548_g))(t84348_ar))(t84330_ar)
    t84350_c = (((t8548_g))(t84349_ar))(t84328_ar)
    t84351_c = PCons(t84350_c, NIL)
    t84352_ar = ((t11330_g))(NIL)
    t84353_ar = t9360_g(t83938_g)
    t84354_ar = t17435_g(PCons(t63048_g, NIL))
    t84355_ar = ((t11330_g))(NIL)
    t84356_c = (((t8548_g))(t84355_ar))(t84354_ar)
    t84357_ar = PCons(t84356_c, PCons(t8567_g, NIL))
    t84358_ar = t5809_g("l - &1:real")
    t84359_ar = ((t9224_g))(t84358_ar)
    t84360_ar = t11320_g(PCons(t76070_g, PCons(t13844_g, NIL)))
    t84361_ar = ((t8710_g))(t9046_g)
    t84362_ar = ((t13798_g))(t8984_g)
    t84363_ar = (((t8548_g))(t84362_ar))(t84361_ar)
    t84364_ar = (((t8548_g))(t84363_ar))(t84360_ar)
    t84365_ar = (((t8548_g))(t84364_ar))(t84359_ar)
    t84366_c = (((t8548_g))(t84365_ar))(t69281_g)
    t84367_ar = PCons(t84366_c, PCons(t8567_g, NIL))
    t84368_ar = (((t8549_g))(t9267_g))(t84367_ar)
    t84369_ar = (((t8548_g))(t84368_ar))(t9267_g)
    t84370_ar = (((t8549_g))(t84369_ar))(t84357_ar)
    t84371_ar = (((t8548_g))(t84370_ar))(t84353_ar)
    t84372_c = (((t8548_g))(t84371_ar))(t84352_ar)
    t84373_ar = PCons(t84372_c, t84351_c)
    t84374_ar = t11320_g(PCons(t84254_g, NIL))
    t84375_ar = (((t8548_g))(t9225_g))(t9225_g)
    t84376_ar = (((t8548_g))(t84375_ar))(t84374_ar)
    t84377_ar = (((t8548_g))(t84376_ar))(t9062_g)
    t84378_ar = (((t8548_g))(t84377_ar))(t9550_g)
    t84379_tp = (((t8549_g))(t84378_ar))(t84373_ar)
    t84380_tp = t5809_g("!s l. s has_sup l <=>\n         ~(s = {}) /\\\n         (?b. !x. x IN s ==> x <= b) /\\\n         sup s = l")
    t84381_ar = (t84380_tp, t84379_tp)
    t9927_g(t84381_ar)
end
# source sets.ml:5259:2165173
const t84382_g = let
    t84383_tp = t17435_g(PCons(t84272_g, NIL))
    t84384_tp = t5809_g("!s. (?l. s has_inf l) <=> ~(s = {}) /\\ (?b. !x. x IN s ==> b <= x)")
    t84385_ar = (t84384_tp, t84383_tp)
    t9927_g(t84385_ar)
end
# source sets.ml:5263:2165297
const t84386_g = let
    t84387_tp = t17435_g(PCons(t84327_g, NIL))
    t84388_tp = t5809_g("!s. (?l. s has_sup l) <=> ~(s = {}) /\\ (?b. !x. x IN s ==> x <= b)")
    t84389_ar = (t84388_tp, t84387_tp)
    t9927_g(t84389_ar)
end
# source sets.ml:5267:2165421
const t84390_g = let
    t84391_ar = ((t40967_g))(PCons(t84213_g, NIL))
    t84392_ar = t11320_g(PCons(t84272_g, NIL))
    t84393_tp = (((t8548_g))(t84392_ar))(t84391_ar)
    t84394_tp = t5809_g("!s l c. s has_inf l /\\ l < c ==> ?x. x IN s /\\ x < c")
    t84395_ar = (t84394_tp, t84393_tp)
    t9927_g(t84395_ar)
end
# source sets.ml:5271:2165566
const t84396_g = let
    t84397_tp = ((t40967_g))(PCons(t84327_g, PCons(t83964_g, NIL)))
    t84398_tp = t5809_g("!s l c. s has_sup l /\\ c < l ==> ?x. x IN s /\\ c < x")
    t84399_ar = (t84398_tp, t84397_tp)
    t9927_g(t84399_ar)
end
# source sets.ml:5275:2165694
const t84400_g = let
    t84401_ar = ((t11397_g))(NIL)
    t84402_ar = t5809_g("l:real")
    t84403_ar = (((t9405_g))(t63050_g))(t84402_ar)
    t84404_ar = ((t12106_g))("hp; !x; x")
    t84405_ar = (((t8548_g))(t84404_ar))(t84403_ar)
    t84406_c = (((t8548_g))(t84405_ar))(t84401_ar)
    t84407_c = PCons(t84406_c, NIL)
    t84408_ar = ((t289_g))(t8160_g)
    t84409_ar = ((t12107_g))("hp")
    t84410_ar = (((t301_g))(t84409_ar))(t84408_ar)
    t84411_ar = (((t8764_g))("x0"))(t84410_ar)
    t84412_c = ((t12106_g))("@x0. x0 +")
    t84413_c = PCons(t84412_c, NIL)
    t84414_ar = PCons(t69393_g, t84413_c)
    t84415_ar = t5809_g("(l + c) / &2")
    t84416_ar = ((t6794_g))(t84415_ar)
    t84417_ar = (((t301_g))(t9046_g))(t84416_ar)
    t84418_ar = (((t8779_g))("approach"))(t84417_ar)
    t84419_ar = ((t12106_g))("lc")
    t84420_c = ((t6377_g))(t64388_g)
    t84421_ar = PCons(t84420_c, NIL)
    t84422_ar = t11320_g(t84421_ar)
    t84423_ar = ((t12106_g))("hp")
    t84424_ar = (((t8548_g))(t84423_ar))(t84422_ar)
    t84425_ar = (((t8548_g))(t84424_ar))(t84419_ar)
    t84426_ar = (((t8548_g))(t84425_ar))(t84418_ar)
    t84427_ar = (((t8548_g))(t84426_ar))(t9693_g)
    t84428_ar = (((t8549_g))(t84427_ar))(t84414_ar)
    t84429_ar = (((t8548_g))(t84428_ar))(t84411_ar)
    t84430_c = (((t8548_g))(t84429_ar))(t69393_g)
    t84431_ar = PCons(t84430_c, t84407_c)
    t84432_ar = ((t11330_g))(PCons(t84252_g, NIL))
    t84433_ar = ((t12106_g))("ne bound approach")
    t84434_c = ((t17434_g))(PCons(t84390_g, NIL))
    t84435_c = PCons(t84434_c, NIL)
    t84436_c = ((t17434_g))(PCons(t84256_g, NIL))
    t84437_ar = PCons(t84436_c, t84435_c)
    t84438_ar = ((t11330_g))(NIL)
    t84439_ar = t11270_g(PCons(t84272_g, NIL))
    t84440_ar = (((t12107_g))("hp"))(t84439_ar)
    t84441_c = (((t8548_g))(t84440_ar))(t84438_ar)
    t84442_ar = PCons(t84441_c, PCons(t8567_g, NIL))
    t84443_ar = ((t12106_g))("hp")
    t84444_ar = (((t8548_g))(t84443_ar))(t9267_g)
    t84445_ar = (((t8549_g))(t84444_ar))(t84442_ar)
    t84446_ar = (((t8548_g))(t84445_ar))(t9267_g)
    t84447_c = (((t8549_g))(t84446_ar))(t84437_ar)
    t84448_ar = PCons(t84447_c, PCons(t8567_g, NIL))
    t84449_ar = ((t8574_g))(t9225_g)
    t84450_ar = (((t8548_g))(t84449_ar))(t9062_g)
    t84451_ar = (((t8549_g))(t84450_ar))(t84448_ar)
    t84452_ar = (((t8548_g))(t84451_ar))(t84433_ar)
    t84453_ar = (((t8548_g))(t84452_ar))(t84432_ar)
    t84454_ar = (((t8548_g))(t84453_ar))(t9225_g)
    t84455_ar = (((t8548_g))(t84454_ar))(t9062_g)
    t84456_tp = (((t8549_g))(t84455_ar))(t84431_ar)
    t84457_tp = t5809_g("!s l. s has_inf l <=>\n         ~(s = {}) /\\\n         (!x. x IN s ==> l <= x) /\\\n         (!c. l < c ==> ?x. x IN s /\\ x < c)")
    t84458_ar = (t84457_tp, t84456_tp)
    t9927_g(t84458_ar)
end
# source sets.ml:5296:2166571
const t84459_g = let
    t84460_ar = ((t11397_g))(NIL)
    t84461_ar = t5809_g("l:real")
    t84462_ar = (((t9405_g))(t63050_g))(t84461_ar)
    t84463_ar = ((t12106_g))("hp; !x; x")
    t84464_ar = (((t8548_g))(t84463_ar))(t84462_ar)
    t84465_c = (((t8548_g))(t84464_ar))(t84460_ar)
    t84466_c = PCons(t84465_c, NIL)
    t84467_ar = ((t289_g))(t8160_g)
    t84468_ar = ((t12107_g))("hp")
    t84469_ar = (((t301_g))(t84468_ar))(t84467_ar)
    t84470_ar = (((t8764_g))("x0"))(t84469_ar)
    t84471_c = ((t12106_g))("@x0. x0 +")
    t84472_c = PCons(t84471_c, NIL)
    t84473_ar = PCons(t69393_g, t84472_c)
    t84474_ar = t5809_g("(l + c) / &2")
    t84475_ar = ((t6794_g))(t84474_ar)
    t84476_ar = (((t301_g))(t9046_g))(t84475_ar)
    t84477_ar = (((t8779_g))("approach"))(t84476_ar)
    t84478_ar = ((t12106_g))("lc")
    t84479_c = ((t6377_g))(t64388_g)
    t84480_ar = PCons(t84479_c, NIL)
    t84481_ar = t11320_g(t84480_ar)
    t84482_ar = ((t12106_g))("hp")
    t84483_ar = (((t8548_g))(t84482_ar))(t84481_ar)
    t84484_ar = (((t8548_g))(t84483_ar))(t84478_ar)
    t84485_ar = (((t8548_g))(t84484_ar))(t84477_ar)
    t84486_ar = (((t8548_g))(t84485_ar))(t9693_g)
    t84487_ar = (((t8549_g))(t84486_ar))(t84473_ar)
    t84488_ar = (((t8548_g))(t84487_ar))(t84470_ar)
    t84489_c = (((t8548_g))(t84488_ar))(t69393_g)
    t84490_ar = PCons(t84489_c, t84466_c)
    t84491_ar = ((t11330_g))(PCons(t84254_g, NIL))
    t84492_ar = ((t12106_g))("ne bound approach")
    t84493_c = ((t17434_g))(PCons(t84396_g, NIL))
    t84494_c = PCons(t84493_c, NIL)
    t84495_c = ((t17434_g))(PCons(t84264_g, NIL))
    t84496_ar = PCons(t84495_c, t84494_c)
    t84497_ar = ((t11330_g))(NIL)
    t84498_ar = t11270_g(PCons(t84327_g, NIL))
    t84499_ar = (((t12107_g))("hp"))(t84498_ar)
    t84500_c = (((t8548_g))(t84499_ar))(t84497_ar)
    t84501_ar = PCons(t84500_c, PCons(t8567_g, NIL))
    t84502_ar = ((t12106_g))("hp")
    t84503_ar = (((t8548_g))(t84502_ar))(t9267_g)
    t84504_ar = (((t8549_g))(t84503_ar))(t84501_ar)
    t84505_ar = (((t8548_g))(t84504_ar))(t9267_g)
    t84506_c = (((t8549_g))(t84505_ar))(t84496_ar)
    t84507_ar = PCons(t84506_c, PCons(t8567_g, NIL))
    t84508_ar = ((t8574_g))(t9225_g)
    t84509_ar = (((t8548_g))(t84508_ar))(t9062_g)
    t84510_ar = (((t8549_g))(t84509_ar))(t84507_ar)
    t84511_ar = (((t8548_g))(t84510_ar))(t84492_ar)
    t84512_ar = (((t8548_g))(t84511_ar))(t84491_ar)
    t84513_ar = (((t8548_g))(t84512_ar))(t9225_g)
    t84514_ar = (((t8548_g))(t84513_ar))(t9062_g)
    t84515_tp = (((t8549_g))(t84514_ar))(t84490_ar)
    t84516_tp = t5809_g("!s l. s has_sup l <=>\n         ~(s = {}) /\\\n         (!x. x IN s ==> x <= l) /\\\n         (!c. c < l ==> ?x. x IN s /\\ c < x)")
    t84517_ar = (t84516_tp, t84515_tp)
    t9927_g(t84517_ar)
end
# source sets.ml:5317:2167448
const t84518_g = let
    t84519_tp = ((t40967_g))(PCons(t84400_g, PCons(t65471_g, NIL)))
    t84520_tp = t5809_g("!s t l m. s has_inf l /\\ t has_inf m /\\\n             (!y. y IN t ==> ?x. x IN s /\\ x <= y)\n             ==> l <= m")
    t84521_ar = (t84520_tp, t84519_tp)
    t9927_g(t84521_ar)
end
# source sets.ml:5323:2167627
const t84522_g = let
    t84523_tp = ((t40967_g))(PCons(t84459_g, PCons(t65471_g, NIL)))
    t84524_tp = t5809_g("!s t l m. s has_sup l /\\ t has_sup m /\\\n             (!y. y IN t ==> ?x. x IN s /\\ y <= x)\n             ==> m <= l")
    t84525_ar = (t84524_tp, t84523_tp)
    t9927_g(t84525_ar)
end
# source sets.ml:5334:2168126
const t84526_initres = let
    l84531_const_of_var = (t84527_a) -> begin
    @nospecialize t84527_a
        t84528_tp = type_of(t84527_a)
        t84529_tp = t2919_g(t84527_a)
        t84530_ar = (t84529_tp, t84528_tp)
    return t1981_g(t84530_ar)
end
    t84532_cell = MLRef(nothing)
    t84532_cell[] = (t84533_a) -> begin
    @nospecialize t84533_a
        return (t84534_a) -> begin
    @nospecialize t84534_a
    return (t84535_a) -> begin
    @nospecialize t84535_a
                t84536_m = nothing
                t84537_md = false
                if !t84537_md
                    if ((t84535_a) isa PNil)
                        t84536_m = t84534_a
                        t84537_md = true
                    end
                end
                if !t84537_md
                    l84539_ty = nothing
                    l84538_tys = nothing
                    if ((t84535_a) isa PCons)
                        l84539_ty = getfield((t84535_a), :head)
                        l84538_tys = getfield((t84535_a), :tail)
                        t84540_ar = ml_string_of_int(t84533_a)
                        t84541_tp = ml_string_concat("x", t84540_ar)
                        t84542_ar = (t84541_tp, l84539_ty)
                        t84543_ar = mk_var(t84542_ar)
                        t84544_ar = ((t1872_g))(t84534_a)
                        l84545_v = variant(t84544_ar, t84543_ar)
                        t84546_ar = mk_comb((t84534_a, l84545_v))
                        t84547_ar = ml_iadd(t84533_a, 1)
                        t84536_m = ((((t84532_cell[]))(t84547_ar))(t84546_ar))(l84538_tys)
                        t84537_md = true
                    end
                end
                if !t84537_md
                    throw(Match_failure("_none_", 1, -1))
                end
    return t84536_m
end
end
end
    l84552_comb_all = (t84548_a) -> begin
    @nospecialize t84548_a
        t84549_ar = type_of(t84548_a)
        t84550_ar = t522_g(t1772_g, t84549_ar)
        l84551_tys = ml_fst(t84550_ar)
    return ((((t84532_cell[]))(0))(t84548_a))(l84551_tys)
end
    t84553_ar = ((t6377_g))(t75993_g)
    t84554_ar = ((t10225_g))(t84553_ar)
    l84555_mk_eqin = (((t301_g))(t84554_ar))(l84552_comb_all)
    l84558_transf = (t84556_a) -> begin
    @nospecialize t84556_a
        t84557_ar = (((t301_g))(t5819_g))(concl)
    return (((t301_g))(t84557_ar))(t84556_a)
end
    l84569_remove_in_conv = (t84559_a) -> begin
    @nospecialize t84559_a
        t84560_ar = ((l84555_mk_eqin))(t84559_a)
        t84561_ar = t5870_g(t84560_ar)
        l84562_rconv = ((t10225_g))(t84561_ar)
    return (t84563_a) -> begin
    @nospecialize t84563_a
            t84564_ar = t1840_g("IN", t84563_a)
            t84565_ar = ml_snd(t84564_ar)
            t84566_ar = ((t1829_g))(t84565_ar)
            l84567_htm = ml_fst(t84566_ar)
            t84568_ifr = nothing
            if (ml_eq(l84567_htm, t84559_a))
                t84568_ifr = ((l84562_rconv))(t84563_a)
            else
                t84568_ifr = t266_g(nothing)
            end
    return t84568_ifr
end
end
    t84570_ar = t339_g(l84569_remove_in_conv)
    t84571_ar = (((t301_g))(l84558_transf))(t6261_g)
    t84572_ar = (((t301_g))(t84571_ar))(t5940_g)
    l84573_remove_in_transf = (((t301_g))(t84572_ar))(t84570_ar)
    l84584_rule_head = (t84574_a) -> begin
    @nospecialize t84574_a
        t84575_ar = ((t2146_g))(t84574_a)
        l84576_tm = ml_snd(t84575_ar)
        t84577_ar = t5809_g("(==>)")
        t84578_ar = ((t2115_g))(t84577_ar)
        t84579_ar = t522_g(t84578_ar, l84576_tm)
        l84580_tm = ml_snd(t84579_ar)
        t84581_ar = t1840_g("IN", l84580_tm)
        l84582_tm = ml_snd(t84581_ar)
        t84583_ar = ((t1829_g))(l84582_tm)
    return ml_fst(t84583_ar)
end
    t84585_ar = t5809_g("(/\\)")
    t84586_ar = t2136_g(t84585_ar)
    t84587_ar = t339_g(l84584_rule_head)
    t84588_ar = (((t301_g))(t918_g))(t84587_ar)
    l84589_find_pvars = (((t301_g))(t84588_ar))(t84586_ar)
    l84604_new_set_definition = (t84590_a) -> begin
    @nospecialize t84590_a
        return (t84591_a) -> begin
    @nospecialize t84591_a
            l84592_pvars = ((l84589_find_pvars))(t84591_a)
            l84593_dtm = (((l84573_remove_in_transf))(l84592_pvars))(t84591_a)
            t84594_lv = ((t84590_a))(l84593_dtm)
            l84595_th_rules = getfield((t84594_lv), 1)
            l84596_th_induct = getfield((t84594_lv), 2)
            l84597_th_cases = getfield((t84594_lv), 3)
            t84598_ar = (((t301_g))(l84555_mk_eqin))(l84531_const_of_var)
            t84599_ar = (((t339_g))(t84598_ar))(l84592_pvars)
            l84600_insert_in_rule = t11270_g(t84599_ar)
            t84601_tp = ((l84600_insert_in_rule))(l84597_th_cases)
            t84602_tp = ((l84600_insert_in_rule))(l84596_th_induct)
            t84603_tp = ((l84600_insert_in_rule))(l84595_th_rules)
    return (t84603_tp, t84602_tp, t84601_tp)
end
end
    t84605_tp = ((l84604_new_set_definition))(t13175_g)
    t84606_tp = ((l84604_new_set_definition))(t13173_g)
    t84607_lv = (t84606_tp, t84605_tp)
    l84608_new_inductive_set = getfield((t84607_lv), 1)
    l84609_new_coinductive_set = getfield((t84607_lv), 2)
    (l84608_new_inductive_set, l84609_new_coinductive_set)
end
const t84610_g = getfield(t84526_initres, 1)
const t84611_g = getfield(t84526_initres, 2)
# source sets.ml:5369:2169675
