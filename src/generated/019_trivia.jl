# Generated from HOL Light source `trivia.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source trivia.ml:16:406344
const t14242_evalres = let
    t14243_d = ((t2905_g))(("o", (26, "right")))
    nothing
end
# source trivia.ml:18:406381
const t14244_g = let
    t14245_ar = t5809_g("(o) (f:B->C) g = \\x:A. f(g(x))")
    t8298_g(t14245_ar)
end
# source trivia.ml:21:406445
const t14246_g = let
    t14247_ar = t5809_g("I = \\x:A. x")
    t8298_g(t14247_ar)
end
# source trivia.ml:24:406490
const t14248_g = let
    t14249_ar = ((t8574_g))(t9225_g)
    t14250_ar = ((t6262_g))(t5839_g)
    t14251_ar = ((t8871_g))(t14250_ar)
    t14252_ar = t11317_g(PCons(t14244_g, NIL))
    t14253_ar = (((t8548_g))(t14252_ar))(t14251_ar)
    t14254_ar = (((t8548_g))(t14253_ar))(t14249_ar)
    t14255_tp = (((t8548_g))(t14254_ar))(t8893_g)
    t14256_tp = t5809_g("!f:B->C. !g:A->B. !x:A. (f o g) x = f(g(x))")
    t14257_ar = (t14256_tp, t14255_tp)
    t9927_g(t14257_ar)
end
# source trivia.ml:30:406663
const t14258_g = let
    t14259_ar = ((t6263_g))(t5839_g)
    t14260_ar = ((t8871_g))(t14259_ar)
    t14261_ar = t11320_g(PCons(t14244_g, NIL))
    t14262_ar = ((t8574_g))(t9225_g)
    t14263_ar = (((t8548_g))(t14262_ar))(t14261_ar)
    t14264_ar = (((t8548_g))(t14263_ar))(t14260_ar)
    t14265_tp = (((t8548_g))(t14264_ar))(t8893_g)
    t14266_tp = t5809_g("!f:C->D. !g:B->C. !h:A->B. f o (g o h) = (f o g) o h")
    t14267_ar = (t14266_tp, t14265_tp)
    t9927_g(t14267_ar)
end
# source trivia.ml:36:406844
const t14268_g = let
    t14269_tp = t11320_g(PCons(t14246_g, NIL))
    t14270_tp = t5809_g("!x:A. I x = x")
    t14271_ar = (t14270_tp, t14269_tp)
    t9927_g(t14271_ar)
end
# source trivia.ml:40:406907
const t14272_g = let
    t14273_ar = t11320_g(PCons(t13527_g, PCons(t14244_g, PCons(t14268_g, NIL))))
    t14274_ar = ((t8574_g))(t9550_g)
    t14275_tp = (((t8548_g))(t14274_ar))(t14273_ar)
    t14276_tp = t5809_g("!f:A->B. (I o f = f) /\\ (f o I = f)")
    t14277_ar = (t14276_tp, t14275_tp)
    t9927_g(t14277_ar)
end
# source trivia.ml:49:407276
const t14278_g = let
    t14279_ar = ((t8859_g))(t6480_g)
    t14280_ar = t5809_g("T")
    t14281_ar = ((t9224_g))(t14280_ar)
    t14282_ar = (((t8548_g))(t14281_ar))(t8989_g)
    t14283_tp = (((t8548_g))(t14282_ar))(t14279_ar)
    t14284_tp = t5809_g("?b:bool. b")
    t14285_ar = (t14284_tp, t14283_tp)
    t9927_g(t14285_ar)
end
# source trivia.ml:54:407378
const t14286_g = let
    t13641_g("1", ("one_ABS", "one_REP"), t14278_g)
end
# source trivia.ml:57:407460
const t14287_g = let
    t14288_ar = t5809_g("one = @x:1. T")
    t8298_g(t14288_ar)
end
# source trivia.ml:60:407509
const t14289_g = let
    t14290_ar = ((t11330_g))(NIL)
    t14291_ar = ((t6550_g))(t14286_g)
    t14292_c = ((t6377_g))(t14291_ar)
    t14293_ar = PCons(t14292_c, NIL)
    t14294_ar = t11326_g(t14293_ar)
    t14295_c = ((t6550_g))(t14286_g)
    t14296_ar = PCons(t14295_c, NIL)
    t14297_ar = t11320_g(t14296_ar)
    t14298_ar = ((t6576_g))(t14286_g)
    t14299_ar = t5809_g("one_REP a")
    t14300_ar = (((t6794_g))(t14299_ar))(t14298_ar)
    t14301_ar = t6921_g(t14300_ar)
    t14302_ar = ((t9046_g))(t14301_ar)
    t14303_ar = (((t8548_g))(t14302_ar))(t14297_ar)
    t14304_ar = (((t8548_g))(t14303_ar))(t9020_g)
    t14305_ar = (((t8548_g))(t14304_ar))(t14294_ar)
    t14306_tp = (((t8548_g))(t14305_ar))(t14290_ar)
    t14307_tp = t5809_g("!v:1. v = one")
    t14308_ar = (t14307_tp, t14306_tp)
    t9927_g(t14308_ar)
end
# source trivia.ml:67:407739
const t14309_g = let
    t14310_ar = t11326_g(PCons(t14289_g, NIL))
    t14311_ar = t11326_g(PCons(t13527_g, NIL))
    t14312_ar = ((t8574_g))(t9225_g)
    t14313_ar = (((t8548_g))(t14312_ar))(t14311_ar)
    t14314_ar = (((t8548_g))(t14313_ar))(t9225_g)
    t14315_ar = (((t8548_g))(t14314_ar))(t14310_ar)
    t14316_tp = (((t8548_g))(t14315_ar))(t8893_g)
    t14317_tp = t5809_g("!f g. f = (g:A->1)")
    t14318_ar = (t14317_tp, t14316_tp)
    t9927_g(t14318_ar)
end
# source trivia.ml:72:407896
const t14319_g = let
    t14320_ar = t11320_g(NIL)
    t14321_ar = t11326_g(PCons(t14289_g, NIL))
    t14322_tp = (((t8548_g))(t14321_ar))(t14320_ar)
    t14323_tp = t5809_g("!P. P one ==> !x. P x")
    t14324_ar = (t14323_tp, t14322_tp)
    t9927_g(t14324_ar)
end
# source trivia.ml:76:407993
const t14325_g = let
    t14326_ar = t5809_g("\\x:1. e:A")
    t14327_ar = ((t9224_g))(t14326_ar)
    t14328_ar = (((t8548_g))(t9225_g))(t14327_ar)
    t14329_ar = (((t8548_g))(t14328_ar))(t8989_g)
    t14330_tp = (((t8548_g))(t14329_ar))(t8893_g)
    t14331_tp = t5809_g("!e:A. ?fn. fn one = e")
    t14332_ar = (t14331_tp, t14330_tp)
    t9927_g(t14332_ar)
end
# source trivia.ml:80:408116
const t14333_g = let
    t14334_ar = ((t11330_g))(NIL)
    t14335_ar = t11326_g(PCons(t14289_g, NIL))
    t14336_ar = t11326_g(PCons(t13527_g, NIL))
    t14337_ar = ((t8574_g))(t9550_g)
    t14338_ar = t11320_g(PCons(t11578_g, PCons(t14325_g, NIL)))
    t14339_ar = (((t8548_g))(t9225_g))(t14338_ar)
    t14340_ar = (((t8548_g))(t14339_ar))(t14337_ar)
    t14341_ar = (((t8548_g))(t14340_ar))(t14336_ar)
    t14342_ar = (((t8548_g))(t14341_ar))(t14335_ar)
    t14343_tp = (((t8548_g))(t14342_ar))(t14334_ar)
    t14344_tp = t5809_g("!e:A. ?!fn. fn one = e")
    t14345_ar = (t14344_tp, t14343_tp)
    t9927_g(t14345_ar)
end
# source trivia.ml:86:408342
const t14346_g = let
    t14347_ar = t9477_g(t9342_g)
    t14348_ar = t11320_g(PCons(t14319_g, NIL))
    t14349_ar = (((t8548_g))(t9062_g))(t14348_ar)
    t14350_tp = (((t8548_g))(t14349_ar))(t14347_ar)
    t14351_tp = t5809_g("(!x. P x) <=> P one")
    t14352_ar = (t14351_tp, t14350_tp)
    t9927_g(t14352_ar)
end
# source trivia.ml:90:408469
const t14353_g = let
    t14354_ar = t11320_g(PCons(t13812_g, PCons(t14346_g, NIL)))
    t14355_ar = t5809_g("(p <=> q) <=> (~p <=> ~q)")
    t14356_c = ((t14044_g))(t14355_ar)
    t14357_ar = PCons(t14356_c, NIL)
    t14358_ar = t11311_g(t282_g, t14357_ar)
    t14359_tp = (((t8548_g))(t14358_ar))(t14354_ar)
    t14360_tp = t5809_g("(?x. P x) <=> P one")
    t14361_ar = (t14360_tp, t14359_tp)
    t9927_g(t14361_ar)
end
# source trivia.ml:95:408631
const t14362_g = let
    t14363_ar = t11326_g(PCons(t14289_g, NIL))
    t14364_ar = ((t8574_g))(t9225_g)
    t14365_ar = t11320_g(PCons(t13527_g, NIL))
    t14366_ar = (((t8548_g))(t14365_ar))(t14364_ar)
    t14367_ar = (((t8548_g))(t14366_ar))(t14363_ar)
    t14368_tp = (((t8548_g))(t14367_ar))(t8893_g)
    t14369_tp = t5809_g("!f:1->A. (\\x. f one) = f")
    t14370_ar = (t14369_tp, t14368_tp)
    t9927_g(t14370_ar)
end
# source trivia.ml:104:409015
const t14371_evalres = let
    t14372_c = ml_deref(t14241_g)
    t14373_ar = PCons(("1", (1, t14319_g, t14325_g)), t14372_c)
    t14374_d = ml_assign!(t14241_g, t14373_ar)
    nothing
end
# source trivia.ml:107:409123
