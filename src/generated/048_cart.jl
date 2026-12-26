# Generated from HOL Light source `cart.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source cart.ml:14:2307204
const t90092_g = let
    t90093_ar = t5809_g("dimindex(s:A->bool) = if FINITE(:A) then CARD(:A) else 1")
    ((t41122_g))(t90093_ar)
end
# source cart.ml:17:2307298
const t90094_g = let
    t90095_ar = ((t76218_g))(NIL)
    t90096_ar = ((t11397_g))(PCons(t78788_g, PCons(t48349_g, NIL)))
    t90097_ar = t11320_g(PCons(t90092_g, NIL))
    t90098_ar = (((t8548_g))(t9225_g))(t90097_ar)
    t90099_ar = (((t8548_g))(t90098_ar))(t14101_g)
    t90100_ar = (((t8548_g))(t90099_ar))(t90096_ar)
    t90101_tp = (((t8548_g))(t90100_ar))(t90095_ar)
    t90102_tp = t5809_g("!s:A->bool. ~(dimindex(s) = 0)")
    t90103_ar = (t90102_tp, t90101_tp)
    t9927_g(t90103_ar)
end
# source cart.ml:22:2307477
const t90104_g = let
    t90105_ar = t5809_g("1 <= x <=> ~(x = 0)")
    t90106_c = ((t74695_g))(t90105_ar)
    t90107_ar = PCons(t90106_c, PCons(t90094_g, NIL))
    t90108_tp = t11320_g(t90107_ar)
    t90109_tp = t5809_g("!s:A->bool. 1 <= dimindex(s)")
    t90110_ar = (t90109_tp, t90108_tp)
    t9927_g(t90110_ar)
end
# source cart.ml:26:2307607
const t90111_g = let
    t90112_tp = t11320_g(PCons(t90092_g, NIL))
    t90113_tp = t5809_g("!s. dimindex(s:A->bool) = dimindex(:A)")
    t90114_ar = (t90113_tp, t90112_tp)
    t9927_g(t90114_ar)
end
# source cart.ml:30:2307705
const t90115_g = let
    t90116_tp = t17435_g(PCons(t90092_g, PCons(t78852_g, NIL)))
    t90117_tp = t5809_g("(:A) HAS_SIZE n ==> dimindex(:A) = n")
    t90118_ar = (t90117_tp, t90116_tp)
    t9927_g(t90118_ar)
end
# source cart.ml:34:2307811
const t90119_g = let
    t90120_tp = t17435_g(PCons(t78852_g, PCons(t90092_g, NIL)))
    t90121_tp = t5809_g("(:N) HAS_SIZE dimindex (:N) <=> FINITE(:N)")
    t90122_ar = (t90121_tp, t90120_tp)
    t9927_g(t90122_ar)
end
# source cart.ml:38:2307930
const t90123_g = let
    t90124_c = t11388_g(PCons(t76070_g, PCons(t78852_g, PCons(t76053_g, PCons(t78651_g, PCons(t48349_g, NIL))))))
    t90125_c = PCons(t90124_c, NIL)
    t90126_ar = t17435_g(PCons(t14289_g, NIL))
    t90127_ar = t11320_g(PCons(t75995_g, PCons(t76074_g, PCons(t76112_g, NIL))))
    t90128_c = (((t8548_g))(t90127_ar))(t90126_ar)
    t90129_ar = PCons(t90128_c, t90125_c)
    t90130_ar = t5809_g("(:1) = {one}")
    t90131_ar = (((t9575_g))(t90130_ar))(t8981_g)
    t90132_tp = (((t8549_g))(t90131_ar))(t90129_ar)
    t90133_tp = t5809_g("(:1) HAS_SIZE 1")
    t90134_ar = (t90133_tp, t90132_tp)
    t9927_g(t90134_ar)
end
# source cart.ml:44:2308164
const t90135_g = let
    t90136_tp = t11320_g(PCons(t84916_g, PCons(t90094_g, NIL)))
    t90137_tp = t5809_g("{i | i < dimindex(:N)} = 0..dimindex(:N)-1")
    t90138_ar = (t90137_tp, t90136_tp)
    t9927_g(t90138_ar)
end
# source cart.ml:48:2308290
const t90139_g = let
    (((t8160_g))(t90115_g))(t90123_g)
end
# source cart.ml:54:2308587
const t90140_g = let
    t90141_ar = t11320_g(PCons(t84657_g, PCons(t44027_g, PCons(t90104_g, NIL))))
    t90142_ar = t5809_g("1")
    t90143_ar = ((t9224_g))(t90142_ar)
    t90144_tp = (((t8548_g))(t90143_ar))(t90141_ar)
    t90145_tp = t5809_g("?x. x IN 1..dimindex(:A)")
    t90146_ar = (t90145_tp, t90144_tp)
    t90147_ar = t9927_g(t90146_ar)
    t13641_g("finite_image", ("finite_index", "dest_finite_image"), t90147_ar)
end
# source cart.ml:60:2308803
const t90148_g = let
    t90149_ar = t17435_g(PCons(t90140_g, NIL))
    t90150_ar = t11320_g(PCons(t75995_g, PCons(t76074_g, PCons(t76116_g, NIL))))
    t90151_tp = (((t8548_g))(t90150_ar))(t90149_ar)
    t90152_tp = t5809_g("UNIV:(A)finite_image->bool = IMAGE finite_index (1..dimindex(:A))")
    t90153_ar = (t90152_tp, t90151_tp)
    t9927_g(t90153_ar)
end
# source cart.ml:69:2309231
const t90154_g = let
    t90155_ar = t17435_g(PCons(t90140_g, NIL))
    t90156_ar = t11320_g(PCons(t84751_g, NIL))
    t90157_ar = t11326_g(PCons(t90111_g, NIL))
    t90158_ar = t9360_g(t79460_g)
    t90159_ar = t11388_g(PCons(t90148_g, NIL))
    t90160_ar = (((t8548_g))(t9225_g))(t90159_ar)
    t90161_ar = (((t8548_g))(t90160_ar))(t90158_ar)
    t90162_ar = (((t8548_g))(t90161_ar))(t90157_ar)
    t90163_ar = (((t8548_g))(t90162_ar))(t90156_ar)
    t90164_tp = (((t8548_g))(t90163_ar))(t90155_ar)
    t90165_tp = t5809_g("!s. (UNIV:(A)finite_image->bool) HAS_SIZE dimindex(s:A->bool)")
    t90166_ar = (t90165_tp, t90164_tp)
    t9927_g(t90166_ar)
end
# source cart.ml:76:2309531
const t90167_g = let
    t90168_tp = t17435_g(PCons(t90154_g, PCons(t78852_g, NIL)))
    t90169_tp = t5809_g("!s. CARD(UNIV:(A)finite_image->bool) = dimindex(s:A->bool)")
    t90170_ar = (t90169_tp, t90168_tp)
    t9927_g(t90170_ar)
end
# source cart.ml:80:2309674
const t90171_g = let
    t90172_tp = t17435_g(PCons(t90154_g, PCons(t78852_g, NIL)))
    t90173_tp = t5809_g("FINITE(UNIV:(A)finite_image->bool)")
    t90174_ar = (t90173_tp, t90172_tp)
    t9927_g(t90174_ar)
end
# source cart.ml:84:2309795
const t90175_g = let
    t90176_tp = ((t40967_g))(PCons(t78852_g, PCons(t90154_g, PCons(t90092_g, NIL))))
    t90177_tp = t5809_g("!s t. dimindex(s:(A)finite_image->bool) = dimindex(t:A->bool)")
    t90178_ar = (t90177_tp, t90176_tp)
    t9927_g(t90178_ar)
end
# source cart.ml:88:2309953
const t90179_g = let
    t90180_ar = t17435_g(PCons(t90140_g, NIL))
    t90181_c = ((t6377_g))(t84657_g)
    t90182_c = PCons(t90181_c, NIL)
    t90183_ar = PCons(t11499_g, t90182_c)
    t90184_ar = t11320_g(t90183_ar)
    t90185_tp = (((t8548_g))(t90184_ar))(t90180_ar)
    t90186_tp = t5809_g("!i:(A)finite_image.\n        ?!n. 1 <= n /\\ n <= dimindex(:A) /\\ (finite_index n = i)")
    t90187_ar = (t90186_tp, t90185_tp)
    t9927_g(t90187_ar)
end
# source cart.ml:93:2310155
const t90188_g = let
    t90189_tp = t17435_g(PCons(t90179_g, NIL))
    t90190_tp = t5809_g("!i j. 1 <= i /\\ i <= dimindex(:A) /\\\n         1 <= j /\\ j <= dimindex(:A)\n         ==> ((finite_index i :A finite_image = finite_index j) <=>\n              (i = j))")
    t90191_ar = (t90190_tp, t90189_tp)
    t9927_g(t90191_ar)
end
# source cart.ml:100:2310390
const t90192_g = let
    t90193_tp = t17435_g(PCons(t90179_g, NIL))
    t90194_tp = t5809_g("(!k:(N)finite_image. P k) =\n   (!i. 1 <= i /\\ i <= dimindex(:N) ==> P(finite_index i))")
    t90195_ar = (t90194_tp, t90193_tp)
    t9927_g(t90195_ar)
end
# source cart.ml:109:2310791
const t90196_g = let
    t90197_tp = t11320_g(NIL)
    t90198_tp = t5809_g("?f:(B)finite_image->A. T")
    t90199_ar = (t90198_tp, t90197_tp)
    t90200_ar = t9927_g(t90199_ar)
    t13641_g("cart", ("mk_cart", "dest_cart"), t90200_ar)
end
# source cart.ml:113:2310917
const t90201_evalres = let
    t90202_d = ((t2905_g))(("\$", (25, "left")))
    nothing
end
# source cart.ml:115:2310952
const t90203_g = let
    t90204_ar = t5809_g("(x:A^N)\$i = dest_cart x (finite_index i)")
    ((t41122_g))(t90204_ar)
end
# source cart.ml:118:2311034
const t90205_g = let
    t90206_ar = t17435_g(PCons(t90196_g, NIL))
    t90207_c = ((t6377_g))(t13527_g)
    t90208_ar = PCons(t90207_c, PCons(t13483_g, NIL))
    t90209_ar = t11320_g(t90208_ar)
    t90210_c = ((t6377_g))(t90192_g)
    t90211_c = PCons(t90210_c, NIL)
    t90212_ar = PCons(t90203_g, t90211_c)
    t90213_ar = t11320_g(t90212_ar)
    t90214_ar = ((t8574_g))(t9225_g)
    t90215_ar = (((t8548_g))(t90214_ar))(t90213_ar)
    t90216_ar = (((t8548_g))(t90215_ar))(t90209_ar)
    t90217_tp = (((t8548_g))(t90216_ar))(t90206_ar)
    t90218_tp = t5809_g("!x:A^B y.\n    (x = y) <=> !i. 1 <= i /\\ i <= dimindex(:B) ==> (x\$i = y\$i)")
    t90219_ar = (t90218_tp, t90217_tp)
    t9927_g(t90219_ar)
end
# source cart.ml:124:2311282
const t90220_evalres = let
    t90221_d = ((t2838_g))("lambda")
    nothing
end
# source cart.ml:126:2311310
const t90222_g = let
    t90223_ar = t5809_g("(lambda) g =\n     @f:A^B. !i. 1 <= i /\\ i <= dimindex(:B) ==> (f\$i = g i)")
    ((t41122_g))(t90223_ar)
end
# source cart.ml:130:2311419
const t90224_g = let
    t90225_ar = ((t17434_g))(PCons(t90188_g, PCons(t90175_g, NIL)))
    t90226_ar = t11320_g(NIL)
    t90227_ar = t9360_g(t13627_g)
    t90228_ar = ((t8574_g))(t9550_g)
    t90229_c = (((t11270_g))(NIL))(t90196_g)
    t90230_c = PCons(t90229_c, NIL)
    t90231_ar = PCons(t90203_g, t90230_c)
    t90232_ar = t11320_g(t90231_ar)
    t90233_ar = t5809_g("mk_cart(\\k. g(@i. 1 <= i /\\  i <= dimindex(:B) /\\\n                                (finite_index i = k))):A^B")
    t90234_ar = ((t9224_g))(t90233_ar)
    t90235_ar = ((t8871_g))(t13592_g)
    t90236_ar = t11320_g(PCons(t90222_g, NIL))
    t90237_ar = (((t8548_g))(t90236_ar))(t90235_ar)
    t90238_ar = (((t8548_g))(t90237_ar))(t90234_ar)
    t90239_ar = (((t8548_g))(t90238_ar))(t90232_ar)
    t90240_ar = (((t8548_g))(t90239_ar))(t90228_ar)
    t90241_ar = (((t8548_g))(t90240_ar))(t8963_g)
    t90242_ar = (((t8548_g))(t90241_ar))(t90227_ar)
    t90243_ar = (((t8548_g))(t90242_ar))(t9225_g)
    t90244_ar = (((t8548_g))(t90243_ar))(t90226_ar)
    t90245_tp = (((t8548_g))(t90244_ar))(t90225_ar)
    t90246_tp = t5809_g("!i. 1 <= i /\\ i <= dimindex(:B)\n       ==> (((lambda) g:A^B) \$i = g i)")
    t90247_ar = (t90246_tp, t90245_tp)
    t9927_g(t90247_ar)
end
# source cart.ml:141:2311929
const t90248_g = let
    t90249_ar = t17435_g(NIL)
    t90250_ar = t11388_g(PCons(t90205_g, PCons(t90224_g, NIL)))
    t90251_tp = (((t8548_g))(t90250_ar))(t90249_ar)
    t90252_tp = t5809_g("!f:A^B g.\n        (!i. 1 <= i /\\ i <= dimindex(:B) ==> (f\$i = g i)) <=>\n        ((lambda) g = f)")
    t90253_ar = (t90252_tp, t90251_tp)
    t9927_g(t90253_ar)
end
# source cart.ml:147:2312111
const t90254_g = let
    t90255_tp = t11320_g(PCons(t90205_g, PCons(t90224_g, NIL)))
    t90256_tp = t5809_g("!g. (lambda i. g\$i):A^B = g")
    t90257_ar = (t90256_tp, t90255_tp)
    t9927_g(t90257_ar)
end
# source cart.ml:155:2312448
const t90258_g = let
    t90259_ar = t17435_g(PCons(t90179_g, NIL))
    t90260_ar = t11320_g(PCons(t90203_g, NIL))
    t90261_tp = (((t8548_g))(t90260_ar))(t90259_ar)
    t90262_tp = t5809_g("!i. ?k. 1 <= k /\\ k <= dimindex(:N) /\\ !x:A^N. x\$i = x\$k")
    t90263_ar = (t90262_tp, t90261_tp)
    t9927_g(t90263_ar)
end
# source cart.ml:159:2312610
const t90264_g = let
    t90265_ar = t17435_g(PCons(t90179_g, NIL))
    t90266_ar = t11320_g(PCons(t90203_g, NIL))
    t90267_tp = (((t8548_g))(t90266_ar))(t90265_ar)
    t90268_tp = t5809_g("!i. ?k. 1 <= k /\\ k <= dimindex(:N) /\\\n           (!x:A^N. x\$i = x\$k) /\\ (!y:B^N. y\$i = y\$k)")
    t90269_ar = (t90268_tp, t90267_tp)
    t9927_g(t90269_ar)
end
# source cart.ml:164:2312810
const t90270_g = let
    t90271_ar = t11388_g(PCons(t90205_g, NIL))
    t90272_ar = t11388_g(NIL)
    t90273_ar = ((t8574_g))(t9225_g)
    t90274_ar = (((t8548_g))(t90273_ar))(t9062_g)
    t90275_ar = (((t8548_g))(t90274_ar))(t90272_ar)
    t90276_tp = (((t8548_g))(t90275_ar))(t90271_ar)
    t90277_tp = t5809_g("!x y:A^N. x = y <=> !i. x\$i = y\$i")
    t90278_ar = (t90277_tp, t90276_tp)
    t9927_g(t90278_ar)
end
# source cart.ml:172:2313187
const t90279_g = let
    t90280_ar = t5809_g("1 <= a ==> 1 <= a + b")
    t90281_c = ((t74695_g))(t90280_ar)
    t90282_c = PCons(t90281_c, NIL)
    t90283_c = PCons(t90104_g, t90282_c)
    t90284_c = PCons(t44027_g, t90283_c)
    t90285_ar = PCons(t84657_g, t90284_c)
    t90286_ar = t11388_g(t90285_ar)
    t90287_ar = t5809_g("1")
    t90288_ar = ((t9224_g))(t90287_ar)
    t90289_tp = (((t8548_g))(t90288_ar))(t90286_ar)
    t90290_tp = t5809_g("?x. x IN 1..(dimindex(:A) + dimindex(:B))")
    t90291_ar = (t90290_tp, t90289_tp)
    l90292_th = t9927_g(t90291_ar)
    t13641_g("finite_sum", ("mk_finite_sum", "dest_finite_sum"), l90292_th)
end
# source cart.ml:179:2313467
const t90293_g = let
    t90294_ar = t5809_g("(pastecart:A^M->A^N->A^(M,N)finite_sum) f g =\n        lambda i. if i <= dimindex(:M) then f\$i\n                  else g\$(i - dimindex(:M))")
    ((t41122_g))(t90294_ar)
end
# source cart.ml:184:2313643
const t90295_g = let
    t90296_ar = t5809_g("(fstcart:A^(M,N)finite_sum->A^M) f = lambda i. f\$i")
    ((t41122_g))(t90296_ar)
end
# source cart.ml:187:2313730
const t90297_g = let
    t90298_ar = t5809_g("(sndcart:A^(M,N)finite_sum->A^N) f =\n        lambda i. f\$(i + dimindex(:M))")
    ((t41122_g))(t90298_ar)
end
# source cart.ml:191:2313842
const t90299_g = let
    t90300_ar = t17435_g(PCons(t90279_g, NIL))
    t90301_ar = t11320_g(PCons(t75995_g, PCons(t76074_g, PCons(t76116_g, NIL))))
    t90302_tp = (((t8548_g))(t90301_ar))(t90300_ar)
    t90303_tp = t5809_g("UNIV:(A,B)finite_sum->bool =\n       IMAGE mk_finite_sum (1..(dimindex(:A)+dimindex(:B)))")
    t90304_ar = (t90303_tp, t90302_tp)
    t9927_g(t90304_ar)
end
# source cart.ml:197:2314048
const t90305_g = let
    t90306_ar = t17435_g(PCons(t90279_g, NIL))
    t90307_ar = t11320_g(PCons(t84751_g, NIL))
    t90308_ar = t11326_g(PCons(t90111_g, NIL))
    t90309_ar = t9360_g(t79460_g)
    t90310_ar = t11388_g(PCons(t90299_g, NIL))
    t90311_ar = (((t8548_g))(t90310_ar))(t90309_ar)
    t90312_ar = (((t8548_g))(t90311_ar))(t90308_ar)
    t90313_ar = (((t8548_g))(t90312_ar))(t90307_ar)
    t90314_tp = (((t8548_g))(t90313_ar))(t90306_ar)
    t90315_tp = t5809_g("(UNIV:(M,N)finite_sum->bool) HAS_SIZE (dimindex(:M) + dimindex(:N))")
    t90316_ar = (t90315_tp, t90314_tp)
    t9927_g(t90316_ar)
end
# source cart.ml:204:2314344
const t90317_g = let
    t90318_c = (((t11270_g))(PCons(t78852_g, NIL)))(t90305_g)
    t90319_ar = PCons(t90318_c, NIL)
    t90320_ar = t11320_g(t90319_ar)
    t90321_ar = t11311_g(t5990_g, PCons(t90092_g, NIL))
    t90322_tp = (((t8548_g))(t90321_ar))(t90320_ar)
    t90323_tp = t5809_g("dimindex(:(M,N)finite_sum) = dimindex(:M) + dimindex(:N)")
    t90324_ar = (t90323_tp, t90322_tp)
    t9927_g(t90324_ar)
end
# source cart.ml:209:2314553
const t90325_g = let
    t90326_ar = t5809_g("a <= b ==> a <= b + c")
    t90327_c = ((t74695_g))(t90326_ar)
    t90328_c = PCons(t90327_c, NIL)
    t90329_c = PCons(t90317_g, t90328_c)
    t90330_c = PCons(t90224_g, t90329_c)
    t90331_c = PCons(t90205_g, t90330_c)
    t90332_c = PCons(t90295_g, t90331_c)
    t90333_ar = PCons(t90293_g, t90332_c)
    t90334_tp = t11388_g(t90333_ar)
    t90335_tp = t5809_g("!x y. fstcart(pastecart (x:A^M) (y:A^N)) = x")
    t90336_ar = (t90335_tp, t90334_tp)
    t9927_g(t90336_ar)
end
# source cart.ml:214:2314758
const t90337_g = let
    t90338_tp = ((t40967_g))(PCons(t90205_g, PCons(t90317_g, PCons(t90224_g, PCons(t90293_g, PCons(t90297_g, NIL))))))
    t90339_tp = t5809_g("!x y. sndcart(pastecart (x:A^M) (y:A^N)) = y")
    t90340_ar = (t90339_tp, t90338_tp)
    t9927_g(t90340_ar)
end
# source cart.ml:218:2314915
const t90341_g = let
    t90342_tp = ((t40967_g))(PCons(t90205_g, PCons(t90317_g, PCons(t90224_g, PCons(t90295_g, PCons(t90293_g, PCons(t90297_g, NIL)))))))
    t90343_tp = t5809_g("!z. pastecart (fstcart z) (sndcart z):A^(M,N)finite_sum = z")
    t90344_ar = (t90343_tp, t90342_tp)
    t9927_g(t90344_ar)
end
# source cart.ml:223:2315106
const t90345_g = let
    t90346_tp = t17435_g(PCons(t90341_g, NIL))
    t90347_tp = t5809_g("!x y:A^(M,N)finite_sum.\n        x = y <=> fstcart x = fstcart y /\\ sndcart x = sndcart y")
    t90348_ar = (t90347_tp, t90346_tp)
    t9927_g(t90348_ar)
end
# source cart.ml:228:2315260
const t90349_g = let
    t90350_tp = t17435_g(PCons(t90341_g, PCons(t90325_g, PCons(t90337_g, NIL))))
    t90351_tp = t5809_g("(!p:A^(M,N)finite_sum. P p) <=> !x y. P (pastecart x y)")
    t90352_ar = (t90351_tp, t90350_tp)
    t9927_g(t90352_ar)
end
# source cart.ml:232:2315423
const t90353_g = let
    t90354_tp = t17435_g(PCons(t90341_g, PCons(t90325_g, PCons(t90337_g, NIL))))
    t90355_tp = t5809_g("(?p:A^(M,N)finite_sum. P p) <=> ?x y. P (pastecart x y)")
    t90356_ar = (t90355_tp, t90354_tp)
    t9927_g(t90356_ar)
end
# source cart.ml:236:2315586
const t90357_g = let
    t90358_tp = t11320_g(PCons(t90345_g, PCons(t90325_g, PCons(t90337_g, NIL))))
    t90359_tp = t5809_g("!x:A^M y:A^N w z. pastecart x y = pastecart w z <=> x = w /\\ y = z")
    t90360_ar = (t90359_tp, t90358_tp)
    t9927_g(t90360_ar)
end
# source cart.ml:240:2315754
const t90361_g = let
    t90362_tp = t11388_g(PCons(t90295_g, PCons(t90224_g, NIL)))
    t90363_tp = t5809_g("!x:A^(M,N)finite_sum i. 1 <= i /\\ i <= dimindex(:M)\n                           ==> fstcart x\$i = x\$i")
    t90364_ar = (t90363_tp, t90362_tp)
    t9927_g(t90364_ar)
end
# source cart.ml:245:2315927
const t90365_g = let
    t90366_tp = t11388_g(PCons(t90297_g, PCons(t90224_g, NIL)))
    t90367_tp = t5809_g("!x:A^(M,N)finite_sum i. 1 <= i /\\ i <= dimindex(:N)\n                           ==> sndcart x\$i = x\$(i + dimindex(:M))")
    t90368_ar = (t90367_tp, t90366_tp)
    t9927_g(t90368_ar)
end
# source cart.ml:250:2316117
const t90369_g = let
    t90370_tp = ((t40967_g))(PCons(t90317_g, PCons(t90224_g, PCons(t90293_g, NIL))))
    t90371_tp = t5809_g("(!u:A^M v:A^N i. 1 <= i /\\ i <= dimindex(:M) ==> pastecart u v\$i = u\$i) /\\\n   (!u:A^M v:A^N i. dimindex(:M) + 1 <= i /\\ i <= dimindex(:M) + dimindex(:N)\n                    ==> pastecart u v\$i = v\$(i - dimindex(:M)))")
    t90372_ar = (t90371_tp, t90370_tp)
    t9927_g(t90372_ar)
end
# source cart.ml:260:2316671
const t90373_g = let
    t90374_ar = t11320_g(PCons(t84657_g, NIL))
    t90375_ar = t5809_g("1")
    t90376_ar = ((t9224_g))(t90375_ar)
    t90377_ar = (((t8548_g))(t90376_ar))(t90374_ar)
    t90378_tp = (((t8548_g))(t90377_ar))(t74756_g)
    t90379_tp = t5809_g("?x. x IN 1..(if dimindex(:B) < dimindex(:A)\n                  then dimindex(:A) - dimindex(:B) else 1)")
    t90380_ar = (t90379_tp, t90378_tp)
    l90381_th = t9927_g(t90380_ar)
    t13641_g("finite_diff", ("mk_finite_diff", "dest_finite_diff"), l90381_th)
end
# source cart.ml:267:2316968
const t90382_g = let
    t90383_ar = t17435_g(PCons(t90373_g, NIL))
    t90384_ar = t11320_g(PCons(t75995_g, PCons(t76074_g, PCons(t76116_g, NIL))))
    t90385_tp = (((t8548_g))(t90384_ar))(t90383_ar)
    t90386_tp = t5809_g("UNIV:(A,B)finite_diff->bool =\n       IMAGE mk_finite_diff\n       (1..(if dimindex(:B) < dimindex(:A)\n                  then dimindex(:A) - dimindex(:B) else 1))")
    t90387_ar = (t90386_tp, t90385_tp)
    t9927_g(t90387_ar)
end
# source cart.ml:275:2317248
const t90388_g = let
    t90389_ar = ((t40967_g))(PCons(t90373_g, NIL))
    t90390_ar = t11320_g(PCons(t84751_g, NIL))
    t90391_ar = t11326_g(PCons(t90111_g, NIL))
    t90392_ar = t9360_g(t79460_g)
    t90393_ar = t11388_g(PCons(t90382_g, NIL))
    t90394_ar = (((t8548_g))(t90393_ar))(t90392_ar)
    t90395_ar = (((t8548_g))(t90394_ar))(t90391_ar)
    t90396_ar = (((t8548_g))(t90395_ar))(t90390_ar)
    t90397_tp = (((t8548_g))(t90396_ar))(t90389_ar)
    t90398_tp = t5809_g("(UNIV:(M,N)finite_diff->bool) HAS_SIZE\n   (if dimindex(:N) < dimindex(:M) then dimindex(:M) - dimindex(:N) else 1)")
    t90399_ar = (t90398_tp, t90397_tp)
    t9927_g(t90399_ar)
end
# source cart.ml:283:2317592
const t90400_g = let
    t90401_c = (((t11270_g))(PCons(t78852_g, NIL)))(t90388_g)
    t90402_ar = PCons(t90401_c, NIL)
    t90403_ar = t11320_g(t90402_ar)
    t90404_ar = t11311_g(t5990_g, PCons(t90092_g, NIL))
    t90405_tp = (((t8548_g))(t90404_ar))(t90403_ar)
    t90406_tp = t5809_g("dimindex(:(M,N)finite_diff) =\n     if dimindex(:N) < dimindex(:M) then dimindex(:M) - dimindex(:N) else 1")
    t90407_ar = (t90406_tp, t90405_tp)
    t9927_g(t90407_ar)
end
# source cart.ml:293:2318093
const t90408_g = let
    t90409_ar = ((t40967_g))(PCons(t44246_g, PCons(t90104_g, PCons(t43863_g, NIL))))
    t90410_ar = t11320_g(PCons(t84657_g, PCons(t44027_g, NIL)))
    t90411_ar = t5809_g("1")
    t90412_ar = ((t9224_g))(t90411_ar)
    t90413_ar = (((t8548_g))(t90412_ar))(t90410_ar)
    t90414_tp = (((t8548_g))(t90413_ar))(t90409_ar)
    t90415_tp = t5809_g("?x. x IN 1..(dimindex(:A) * dimindex(:B))")
    t90416_ar = (t90415_tp, t90414_tp)
    l90417_th = t9927_g(t90416_ar)
    t13641_g("finite_prod", ("mk_finite_prod", "dest_finite_prod"), l90417_th)
end
# source cart.ml:300:2318374
const t90418_g = let
    t90419_ar = t17435_g(PCons(t90408_g, NIL))
    t90420_ar = t11320_g(PCons(t75995_g, PCons(t76074_g, PCons(t76116_g, NIL))))
    t90421_tp = (((t8548_g))(t90420_ar))(t90419_ar)
    t90422_tp = t5809_g("UNIV:(A,B)finite_prod->bool =\n       IMAGE mk_finite_prod (1..(dimindex(:A)*dimindex(:B)))")
    t90423_ar = (t90422_tp, t90421_tp)
    t9927_g(t90423_ar)
end
# source cart.ml:306:2318584
const t90424_g = let
    t90425_ar = t17435_g(PCons(t90408_g, NIL))
    t90426_ar = t11320_g(PCons(t84751_g, NIL))
    t90427_ar = t11326_g(PCons(t90111_g, NIL))
    t90428_ar = t9360_g(t79460_g)
    t90429_ar = t11388_g(PCons(t90418_g, NIL))
    t90430_ar = (((t8548_g))(t90429_ar))(t90428_ar)
    t90431_ar = (((t8548_g))(t90430_ar))(t90427_ar)
    t90432_ar = (((t8548_g))(t90431_ar))(t90426_ar)
    t90433_tp = (((t8548_g))(t90432_ar))(t90425_ar)
    t90434_tp = t5809_g("(UNIV:(M,N)finite_prod->bool) HAS_SIZE (dimindex(:M) * dimindex(:N))")
    t90435_ar = (t90434_tp, t90433_tp)
    t9927_g(t90435_ar)
end
# source cart.ml:313:2318884
const t90436_g = let
    t90437_c = (((t11270_g))(PCons(t78852_g, NIL)))(t90424_g)
    t90438_ar = PCons(t90437_c, NIL)
    t90439_ar = t11320_g(t90438_ar)
    t90440_ar = t11311_g(t5990_g, PCons(t90092_g, NIL))
    t90441_tp = (((t8548_g))(t90440_ar))(t90439_ar)
    t90442_tp = t5809_g("dimindex(:(M,N)finite_prod) = dimindex(:M) * dimindex(:N)")
    t90443_ar = (t90442_tp, t90441_tp)
    t9927_g(t90443_ar)
end
# source cart.ml:322:2319337
const t90444_initres = let
    t90445_lv = t56864_g("tybit0 = mktybit0((A,A)finite_sum)")
    l90446_tybit0_INDUCT = getfield((t90445_lv), 1)
    l90447_tybit0_RECURSION = getfield((t90445_lv), 2)
    (l90446_tybit0_INDUCT, l90447_tybit0_RECURSION)
end
const t90448_g = getfield(t90444_initres, 1)
const t90449_g = getfield(t90444_initres, 2)
# source cart.ml:325:2319428
const t90450_initres = let
    t90451_lv = t56864_g("tybit1 = mktybit1(((A,A)finite_sum,1)finite_sum)")
    l90452_tybit1_INDUCT = getfield((t90451_lv), 1)
    l90453_tybit1_RECURSION = getfield((t90451_lv), 2)
    (l90452_tybit1_INDUCT, l90453_tybit1_RECURSION)
end
const t90454_g = getfield(t90450_initres, 1)
const t90455_g = getfield(t90450_initres, 2)
# source cart.ml:328:2319533
const t90456_g = let
    t90457_c = ((t6377_g))(t43893_g)
    t90458_c = PCons(t90457_c, NIL)
    t90459_ar = PCons(t90317_g, t90458_c)
    t90460_ar = t11320_g(t90459_ar)
    t90461_ar = (((t8158_g))(t5817_g))(t90305_g)
    t90462_ar = (((t301_g))(t9046_g))(t90461_ar)
    t90463_ar = (((t301_g))(t90462_ar))(t5817_g)
    t90464_ar = (((t301_g))(t90463_ar))(ml_snd)
    t90465_ar = ((t296_g))(t90464_ar)
    t90466_c = t55847_g("tybit0")
    t90467_c = PCons(t90466_c, NIL)
    t90468_ar = PCons(t76074_g, t90467_c)
    t90469_ar = t11320_g(t90468_ar)
    t90470_ar = t9360_g(t79460_g)
    t90471_ar = (((t8548_g))(t90470_ar))(t90469_ar)
    t90472_ar = (((t8548_g))(t90471_ar))(t90465_ar)
    t90473_c = (((t8548_g))(t90472_ar))(t90460_ar)
    t90474_c = PCons(t90473_c, NIL)
    t90475_c = t55856_g("tybit0")
    t90476_ar = PCons(t90475_c, NIL)
    t90477_ar = t17435_g(t90476_ar)
    t90478_ar = t11320_g(PCons(t76074_g, NIL))
    t90479_ar = t9360_g(t76960_g)
    t90480_ar = ((t8871_g))(t6323_g)
    t90481_ar = (((t8548_g))(t90480_ar))(t90479_ar)
    t90482_ar = (((t8548_g))(t90481_ar))(t90478_ar)
    t90483_c = (((t8548_g))(t90482_ar))(t90477_ar)
    t90484_ar = PCons(t90483_c, t90474_c)
    t90485_ar = t5809_g("(:(A)tybit0) = IMAGE mktybit0 (:(A,A)finite_sum)")
    t90486_ar = (((t9575_g))(t90485_ar))(t8981_g)
    t90487_tp = (((t8549_g))(t90486_ar))(t90484_ar)
    t90488_tp = t5809_g("(:(A)tybit0) HAS_SIZE 2 * dimindex(:A)")
    t90489_ar = (t90488_tp, t90487_tp)
    t9927_g(t90489_ar)
end
# source cart.ml:341:2320050
const t90490_g = let
    t90491_c = ((t6377_g))(t43893_g)
    t90492_c = PCons(t90491_c, NIL)
    t90493_c = PCons(t90139_g, t90492_c)
    t90494_ar = PCons(t90317_g, t90493_c)
    t90495_ar = t11320_g(t90494_ar)
    t90496_ar = (((t8158_g))(t5817_g))(t90305_g)
    t90497_ar = (((t301_g))(t9046_g))(t90496_ar)
    t90498_ar = (((t301_g))(t90497_ar))(t5817_g)
    t90499_ar = (((t301_g))(t90498_ar))(ml_snd)
    t90500_ar = ((t296_g))(t90499_ar)
    t90501_c = t55847_g("tybit1")
    t90502_c = PCons(t90501_c, NIL)
    t90503_ar = PCons(t76074_g, t90502_c)
    t90504_ar = t11320_g(t90503_ar)
    t90505_ar = t9360_g(t79460_g)
    t90506_ar = (((t8548_g))(t90505_ar))(t90504_ar)
    t90507_ar = (((t8548_g))(t90506_ar))(t90500_ar)
    t90508_c = (((t8548_g))(t90507_ar))(t90495_ar)
    t90509_c = PCons(t90508_c, NIL)
    t90510_c = t55856_g("tybit1")
    t90511_ar = PCons(t90510_c, NIL)
    t90512_ar = t17435_g(t90511_ar)
    t90513_ar = t11320_g(PCons(t76074_g, NIL))
    t90514_ar = t9360_g(t76960_g)
    t90515_ar = ((t8871_g))(t6323_g)
    t90516_ar = (((t8548_g))(t90515_ar))(t90514_ar)
    t90517_ar = (((t8548_g))(t90516_ar))(t90513_ar)
    t90518_c = (((t8548_g))(t90517_ar))(t90512_ar)
    t90519_ar = PCons(t90518_c, t90509_c)
    t90520_ar = t5809_g("(:(A)tybit1) = IMAGE mktybit1 (:((A,A)finite_sum,1)finite_sum)")
    t90521_ar = (((t9575_g))(t90520_ar))(t8981_g)
    t90522_tp = (((t8549_g))(t90521_ar))(t90519_ar)
    t90523_tp = t5809_g("(:(A)tybit1) HAS_SIZE 2 * dimindex(:A) + 1")
    t90524_ar = (t90523_tp, t90522_tp)
    t9927_g(t90524_ar)
end
# source cart.ml:354:2320597
const t90525_g = let
    t90526_ar = ((t9342_g))(t90456_g)
    t90527_ar = t9360_g(t90115_g)
    t90528_tp = (((t8548_g))(t90527_ar))(t90526_ar)
    t90529_tp = t5809_g("dimindex(:(A)tybit0) = 2 * dimindex(:A)")
    t90530_ar = (t90529_tp, t90528_tp)
    t9927_g(t90530_ar)
end
# source cart.ml:358:2320743
const t90531_g = let
    t90532_ar = ((t9342_g))(t90490_g)
    t90533_ar = t9360_g(t90115_g)
    t90534_tp = (((t8548_g))(t90533_ar))(t90532_ar)
    t90535_tp = t5809_g("dimindex(:(A)tybit1) = 2 * dimindex(:A) + 1")
    t90536_ar = (t90535_tp, t90534_tp)
    t9927_g(t90536_ar)
end
# source cart.ml:362:2320893
const t90537_g = let
    t90538_tp = ((t40967_g))(PCons(t90139_g, PCons(t90115_g, PCons(t90456_g, PCons(t90490_g, NIL)))))
    t90539_tp = t5809_g("dimindex(:1) = 1 /\\\n   dimindex(:(A)tybit0) = 2 * dimindex(:A) /\\\n   dimindex(:(A)tybit1) = 2 * dimindex(:A) + 1")
    t90540_ar = (t90539_tp, t90538_tp)
    t9927_g(t90540_ar)
end
# source cart.ml:368:2321116
const t90541_g = let
    t90542_tp = t17435_g(PCons(t90123_g, PCons(t78852_g, NIL)))
    t90543_tp = t5809_g("FINITE (:1)")
    t90544_ar = (t90543_tp, t90542_tp)
    t9927_g(t90544_ar)
end
# source cart.ml:372:2321192
const t90545_g = let
    t90546_tp = t17435_g(PCons(t90456_g, PCons(t78852_g, NIL)))
    t90547_tp = t5809_g("FINITE (:A tybit0)")
    t90548_ar = (t90547_tp, t90546_tp)
    t9927_g(t90548_ar)
end
# source cart.ml:376:2321285
const t90549_g = let
    t90550_tp = t17435_g(PCons(t90490_g, PCons(t78852_g, NIL)))
    t90551_tp = t5809_g("FINITE (:A tybit1)")
    t90552_ar = (t90551_tp, t90550_tp)
    t9927_g(t90552_ar)
end
# source cart.ml:380:2321378
const t90553_g = let
    t90554_tp = t11320_g(PCons(t90541_g, PCons(t90545_g, PCons(t90549_g, NIL))))
    t90555_tp = t5809_g("FINITE(:1) /\\ FINITE(:A tybit0) /\\ FINITE(:A tybit1)")
    t90556_ar = (t90555_tp, t90554_tp)
    t9927_g(t90556_ar)
end
# source cart.ml:388:2321762
const t90557_g = let
    t90558_ar = ((t8871_g))(t47220_g)
    t90559_ar = t11320_g(PCons(t90537_g, NIL))
    t90560_c = t11320_g(PCons(t43165_g, PCons(t90092_g, NIL)))
    t90561_ar = PCons(t90560_c, PCons(t8567_g, NIL))
    t90562_ar = (((t8549_g))(t9267_g))(t90561_ar)
    t90563_ar = (((t8548_g))(t90562_ar))(t90559_ar)
    t90564_ar = (((t8548_g))(t90563_ar))(t90558_ar)
    t90565_tp = (((t8548_g))(t90564_ar))(t74756_g)
    t90566_tp = t5809_g("(dimindex(:A) = n <=> dimindex(s:A->bool) = NUMERAL n) /\\\n     (dimindex(:A) = n <=> dimindex(:A tybit0) = BIT0 n) /\\\n     (dimindex(:A) = n <=> dimindex(:A tybit1) = BIT1 n) /\\\n     dimindex(:1) = BIT1 _0")
    t90567_ar = (t90566_tp, t90565_tp)
    t90568_scrut = t301_g(t6609_g, t9927_g, t90567_ar)
    t90569_m = nothing
    t90570_md = false
    if !t90570_md
        l90574_pth_num = nothing
        l90573_pth0 = nothing
        l90572_pth1 = nothing
        l90571_pth_one = nothing
        if (((t90568_scrut) isa PCons) && (((getfield((t90568_scrut), :tail)) isa PCons) && (((getfield((getfield((t90568_scrut), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((t90568_scrut), :tail)), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((getfield((t90568_scrut), :tail)), :tail)), :tail)), :tail)) isa PNil)))))
            l90574_pth_num = getfield((t90568_scrut), :head)
            l90573_pth0 = getfield((getfield((t90568_scrut), :tail)), :head)
            l90572_pth1 = getfield((getfield((getfield((t90568_scrut), :tail)), :tail)), :head)
            l90571_pth_one = getfield((getfield((getfield((getfield((t90568_scrut), :tail)), :tail)), :tail)), :head)
            l90575_nvar = t5809_g("n:num")
            t90576_cell = MLRef(nothing)
            t90576_cell[] = (t90577_a) -> begin
    @nospecialize t90577_a
                t90578_scrut = t90577_a
                t90579_m = nothing
                t90580_md = false
                if !t90580_md
                    if (((t90578_scrut) isa TypeApplication) && (ml_equal((getfield((t90578_scrut), :name)), "1")))
                        t90579_m = l90571_pth_one
                        t90580_md = true
                    end
                end
                if !t90580_md
                    l90581_ty_ = nothing
                    if (((t90578_scrut) isa TypeApplication) && ((ml_equal((getfield((t90578_scrut), :name)), "tybit0")) && ((ml_tyarg_list((t90578_scrut))) isa PCons)))
                        l90581_ty_ = getfield((ml_tyarg_list((t90578_scrut))), :head)
                        l90582_th = ((t90576_cell[]))(l90581_ty_)
                        t90583_ar = concl(l90582_th)
                        l90584_n = rand(t90583_ar)
                        t90585_ar = INST_TYPE(PCons((l90581_ty_, aty), NIL), l90573_pth0)
                        t90586_ar = INST(PCons((l90584_n, l90575_nvar), NIL), t90585_ar)
                        t90579_m = EQ_MP(t90586_ar, l90582_th)
                        t90580_md = true
                    end
                end
                if !t90580_md
                    l90587_ty_ = nothing
                    if (((t90578_scrut) isa TypeApplication) && ((ml_equal((getfield((t90578_scrut), :name)), "tybit1")) && ((ml_tyarg_list((t90578_scrut))) isa PCons)))
                        l90587_ty_ = getfield((ml_tyarg_list((t90578_scrut))), :head)
                        l90588_th = ((t90576_cell[]))(l90587_ty_)
                        t90589_ar = concl(l90588_th)
                        l90590_n = rand(t90589_ar)
                        t90591_ar = INST_TYPE(PCons((l90587_ty_, aty), NIL), l90572_pth1)
                        t90592_ar = INST(PCons((l90590_n, l90575_nvar), NIL), t90591_ar)
                        t90579_m = EQ_MP(t90592_ar, l90588_th)
                        t90580_md = true
                    end
                end
                if !t90580_md
                    t90579_m = t266_g(nothing)
                    t90580_md = true
                end
                if !t90580_md
                    throw(Match_failure("cart.ml", 399, 4))
                end
    return t90579_m
end
            t90569_m = (t90593_a) -> begin
    @nospecialize t90593_a
                t90594_m = nothing
                t90595_md = false
                if !t90595_md
                    l90596_tm = nothing
                    if (((t90593_a) isa Application) && (((getfield((t90593_a), :fn)) isa Constant) && (ml_equal((getfield((getfield((t90593_a), :fn)), :name)), "dimindex"))))
                        l90596_tm = getfield((t90593_a), :arg)
                        l90597_uty = type_of(l90596_tm)
                        t90598_scrut = dest_type(l90597_uty)
                        t90599_m = nothing
                        t90600_md = false
                        if !t90600_md
                            l90601_sty = nothing
                            if ((getfield((t90598_scrut), 2)) isa PCons)
                                l90601_sty = getfield((getfield((t90598_scrut), 2)), :head)
                                l90602_th = ((t90576_cell[]))(l90601_sty)
                                l90603_svar = mk_var(("s", l90597_uty))
                                t90604_ar = concl(l90602_th)
                                l90605_ntm = rand(t90604_ar)
                                t90606_ar = INST_TYPE(PCons((l90601_sty, aty), NIL), l90574_pth_num)
                                l90607_pth = INST(PCons((l90596_tm, l90603_svar), PCons((l90605_ntm, l90575_nvar), NIL)), t90606_ar)
                                t90599_m = EQ_MP(l90607_pth, l90602_th)
                                t90600_md = true
                            end
                        end
                        if !t90600_md
                            throw(Match_failure("cart.ml", 413, 6))
                        end
                        t90594_m = t90599_m
                        t90595_md = true
                    end
                end
                if !t90595_md
                    t90594_m = ml_failwith("DIMINDEX_CONV")
                    t90595_md = true
                end
                if !t90595_md
                    throw(Match_failure("_none_", 1, -1))
                end
    return t90594_m
end
            t90570_md = true
        end
    end
    if !t90570_md
        throw(Match_failure("cart.ml", 389, 2))
    end
    t90569_m
end
# source cart.ml:421:2323010
const t90608_g = let
    t90609_tp = t17435_g(PCons(t90119_g, PCons(t78852_g, NIL)))
    t90610_tp = t5809_g("(:A) HAS_SIZE n <=> FINITE(:A) /\\ dimindex(:A) = n")
    t90611_ar = (t90610_tp, t90609_tp)
    l90612_pth = t9927_g(t90611_ar)
    l90613_htm = t5809_g("(HAS_SIZE) (:A)")
    l90614_conv = t11246_g(t282_g, PCons(l90612_pth, NIL))
    t90615_ar = t11246_g(t282_g, PCons(t90553_g, NIL))
    l90616_rule = (((t301_g))(t6484_g))(t90615_ar)
    (t90617_a) -> begin
    @nospecialize t90617_a
        t90618_ar = t2364_g(t90617_a)
        t90619_tp = ((t43244_g))(t90618_ar)
        t90620_tp = inst(PCons((t90617_a, aty), NIL), l90613_htm)
        t90621_ar = (t90620_tp, t90619_tp)
        l90622_tm = mk_comb(t90621_ar)
        l90623_th1 = ((l90614_conv))(l90622_tm)
        t90624_ar = concl(l90623_th1)
        t90625_ar = rand(t90624_ar)
        t90626_ar = rand(t90625_ar)
        t90627_ar = ((t5817_g))(t90626_ar)
        t90628_ar = ((t90557_g))(t90627_ar)
        t90629_ar = concl(l90623_th1)
        t90630_ar = rand(t90629_ar)
        t90631_ar = ((t5817_g))(t90630_ar)
        t90632_ar = ((l90616_rule))(t90631_ar)
        t90633_ar = (((t6508_g))(t90632_ar))(t90628_ar)
        t90634_ar = t5870_g(l90623_th1)
    return EQ_MP(t90634_ar, t90633_ar)
end
end
# source cart.ml:435:2323542
const t90635_g = let
    t90636_ar = ((t6261_g))(t90557_g)
    ((t8871_g))(t90636_ar)
end
# source cart.ml:442:2323857
const t90637_g = let
    t90638_tp = (((t8548_g))(t90635_g))(t8893_g)
    t90639_tp = t5809_g("dimindex (:2) = 2")
    t90640_ar = (t90639_tp, t90638_tp)
    t9927_g(t90640_ar)
end
# source cart.ml:446:2323936
const t90641_g = let
    t90642_tp = (((t8548_g))(t90635_g))(t8893_g)
    t90643_tp = t5809_g("dimindex (:3) = 3")
    t90644_ar = (t90643_tp, t90642_tp)
    t9927_g(t90644_ar)
end
# source cart.ml:450:2324015
const t90645_g = let
    t90646_tp = (((t8548_g))(t90635_g))(t8893_g)
    t90647_tp = t5809_g("dimindex (:4) = 4")
    t90648_ar = (t90647_tp, t90646_tp)
    t9927_g(t90648_ar)
end
# source cart.ml:454:2324094
const t90649_g = let
    t90650_ar = t5802_g("2")
    ((t90608_g))(t90650_ar)
end
# source cart.ml:455:2324141
const t90651_g = let
    t90652_ar = t5802_g("3")
    ((t90608_g))(t90652_ar)
end
# source cart.ml:456:2324188
const t90653_g = let
    t90654_ar = t5802_g("4")
    ((t90608_g))(t90654_ar)
end
# source cart.ml:462:2324477
const t90655_g = let
    t90656_ar = t5809_g("n < i /\\ ~(i = SUC n) ==> SUC n < i")
    t90657_c = ((t74695_g))(t90656_ar)
    t90658_c = PCons(t90657_c, NIL)
    t90659_ar = t5809_g("1 <= SUC n")
    t90660_c = ((t74695_g))(t90659_ar)
    t90661_c = PCons(t90660_c, t90658_c)
    t90662_ar = PCons(t43982_g, t90661_c)
    t90663_ar = ((t40975_g))(t90662_ar)
    t90664_ar = t5809_g("i <= n ==> ~(i = SUC n)")
    t90665_c = ((t74695_g))(t90664_ar)
    t90666_c = PCons(t90665_c, NIL)
    t90667_c = PCons(t90224_g, t90666_c)
    t90668_ar = PCons(t90205_g, t90667_c)
    t90669_ar = t11388_g(t90668_ar)
    t90670_ar = t5809_g("(lambda i. if i = SUC n then @x. F else (v:A^N)\$i):A^N")
    t90671_ar = ((t9224_g))(t90670_ar)
    t90672_ar = t5809_g("(v:A^N)\$(SUC n)")
    t90673_ar = ((t9224_g))(t90672_ar)
    t90674_ar = t11320_g(PCons(t76003_g, NIL))
    t90675_ar = t5809_g("v:A^N")
    t90676_ar = ((t9222_g))(t90675_ar)
    t90677_ar = t11320_g(PCons(t76039_g, PCons(t76116_g, PCons(t76988_g, PCons(t41533_g, NIL)))))
    t90678_ar = t5809_g("SUC n <= m ==> n <= m")
    t90679_c = ((t74695_g))(t90678_ar)
    t90680_c = PCons(t90679_c, NIL)
    t90681_ar = t5809_g("1 <= SUC n")
    t90682_c = ((t74695_g))(t90681_ar)
    t90683_c = PCons(t90682_c, t90680_c)
    t90684_ar = PCons(t80114_g, t90683_c)
    t90685_ar = ((t11397_g))(t90684_ar)
    t90686_ar = t9360_g(t77660_g)
    t90687_c = (((t8548_g))(t90686_ar))(t90685_ar)
    t90688_ar = PCons(t90687_c, PCons(t8567_g, NIL))
    t90689_ar = t5809_g("IMAGE (\\(x:A,v:A^N). (lambda i. if i = SUC n then x else v\$i):A^N)\n          {x,v | x IN {x:A | P (SUC n) x} /\\\n                 v IN {v:A^N | (!i. 1 <= i /\\ i <= dimindex(:N) /\\ i <= n\n                                ==> P i (v\$i)) /\\\n                           (!i. 1 <= i /\\ i <= dimindex (:N) /\\ n < i\n                                ==> v\$i = (@x. F))}}")
    t90690_ar = ((t9224_g))(t90689_ar)
    t90691_ar = t9360_g(t77452_g)
    t90692_ar = t11388_g(PCons(t75995_g, PCons(t76112_g, PCons(t76003_g, PCons(t90205_g, PCons(t90224_g, NIL))))))
    t90694_ar = t5809_g("{v | !i. 1 <= i /\\ i <= dimindex (:N) ==> v\$i = (@x. F)} =\n      {(lambda i. @x. F):A^N}")
    t90695_ar = (((t9575_g))(t90694_ar))((t90693_a) -> begin
    @nospecialize t90693_a
    return t11388_g(PCons(t76053_g, PCons(t90693_a, NIL)))
end)
    t90696_ar = t5809_g("1 <= i /\\ i <= n /\\ 0 < i <=> 1 <= i /\\ i <= n")
    t90697_c = ((t74695_g))(t90696_ar)
    t90698_ar = PCons(t90697_c, NIL)
    t90699_ar = t11388_g(t90698_ar)
    t90700_ar = t5809_g("1 <= i /\\ i <= n /\\ i <= 0 <=> F")
    t90701_c = ((t74695_g))(t90700_ar)
    t90702_ar = PCons(t90701_c, NIL)
    t90703_ar = t11320_g(t90702_ar)
    t90704_ar = (((t8548_g))(t90703_ar))(t90699_ar)
    t90705_ar = (((t8548_g))(t90704_ar))(t90695_ar)
    t90706_c = (((t8548_g))(t90705_ar))(t90692_ar)
    t90707_ar = PCons(t90706_c, PCons(t8567_g, NIL))
    t90708_ar = t11320_g(PCons(t44027_g, PCons(t44063_g, NIL)))
    t90709_ar = t5809_g("dimindex(:N)")
    t90710_ar = ((t6794_g))(t90709_ar)
    t90711_ar = (((t301_g))(t9046_g))(t90710_ar)
    t90712_ar = t5809_g("!n. n <= dimindex(:N)\n        ==> FINITE {v:A^N | (!i. 1 <= i /\\ i <= dimindex(:N) /\\ i <= n\n                                 ==> P i (v\$i)) /\\\n                            (!i. 1 <= i /\\ i <= dimindex(:N) /\\ n < i\n                                 ==> v\$i = @x. F)}")
    t90713_ar = (((t9575_g))(t90712_ar))(t90711_ar)
    t90714_ar = (((t8548_g))(t9225_g))(t9020_g)
    t90715_ar = (((t8548_g))(t90714_ar))(t90713_ar)
    t90716_ar = (((t8548_g))(t90715_ar))(t90708_ar)
    t90717_ar = (((t8548_g))(t90716_ar))(t43188_g)
    t90718_ar = (((t8549_g))(t90717_ar))(t90707_ar)
    t90719_ar = (((t8548_g))(t90718_ar))(t9020_g)
    t90720_ar = (((t8548_g))(t90719_ar))(t90691_ar)
    t90721_ar = (((t8548_g))(t90720_ar))(t90690_ar)
    t90722_ar = (((t8548_g))(t90721_ar))(t9267_g)
    t90723_ar = (((t8549_g))(t90722_ar))(t90688_ar)
    t90724_ar = (((t8548_g))(t90723_ar))(t90677_ar)
    t90725_ar = (((t8548_g))(t90724_ar))(t90676_ar)
    t90726_ar = (((t8548_g))(t90725_ar))(t90674_ar)
    t90727_ar = (((t8548_g))(t90726_ar))(t9550_g)
    t90728_ar = (((t8548_g))(t90727_ar))(t90673_ar)
    t90729_ar = (((t8548_g))(t90728_ar))(t90671_ar)
    t90730_ar = (((t8548_g))(t90729_ar))(t90669_ar)
    t90731_tp = (((t8548_g))(t90730_ar))(t90663_ar)
    t90732_tp = t5809_g("!P. (!i. 1 <= i /\\ i <= dimindex(:N) ==> FINITE {x | P i x})\n       ==> FINITE {v:A^N | !i. 1 <= i /\\ i <= dimindex(:N) ==> P i (v\$i)}")
    t90733_ar = (t90732_tp, t90731_tp)
    t9927_g(t90733_ar)
end
# source cart.ml:507:2326744
const t90734_g = let
    t90735_ar = t17435_g(PCons(t90196_g, NIL))
    t90736_ar = t11320_g(PCons(t76074_g, NIL))
    t90737_ar = t9360_g(t76960_g)
    t90738_c = t9360_g(t11536_g)
    t90739_c = PCons(t90738_c, NIL)
    t90740_c = t17435_g(PCons(t90196_g, NIL))
    t90741_ar = PCons(t90740_c, t90739_c)
    t90742_ar = t11320_g(PCons(t76074_g, NIL))
    t90743_ar = (((t11270_g))(PCons(t11521_g, NIL)))(t79460_g)
    t90744_ar = t8160_g(t90743_ar)
    t90745_ar = t5809_g("mk_cart:((N)finite_image->A)->A^N")
    t90746_ar = ((t6857_g))(t90745_ar)
    t90747_ar = (((t301_g))(t9046_g))(t90746_ar)
    t90748_ar = (((t301_g))(t90747_ar))(t90744_ar)
    t90749_ar = t9477_g(t90748_ar)
    t90750_ar = (((t8548_g))(t90749_ar))(t90742_ar)
    t90751_ar = (((t8548_g))(t90750_ar))(t9693_g)
    t90752_ar = (((t8549_g))(t90751_ar))(t90741_ar)
    t90753_ar = (((t8548_g))(t90752_ar))(t8969_g)
    t90754_ar = (((t8548_g))(t90753_ar))(t8963_g)
    t90755_ar = (((t8548_g))(t90754_ar))(t90737_ar)
    t90756_ar = (((t8548_g))(t90755_ar))(t90736_ar)
    t90757_c = (((t8548_g))(t90756_ar))(t90735_ar)
    t90758_c = PCons(t90757_c, NIL)
    t90759_c = ((t11397_g))(PCons(t81030_g, PCons(t90154_g, NIL)))
    t90760_ar = PCons(t90759_c, t90758_c)
    t90761_ar = t5809_g("(:(N)finite_image->A) HAS_SIZE m EXP (dimindex(:N))")
    t90762_ar = (((t9575_g))(t90761_ar))(t9046_g)
    t90763_ar = ((t8574_g))(t9550_g)
    t90764_ar = (((t8548_g))(t90763_ar))(t90762_ar)
    t90765_tp = (((t8549_g))(t90764_ar))(t90760_ar)
    t90766_tp = t5809_g("!m. (:A) HAS_SIZE m ==> (:A^N) HAS_SIZE m EXP (dimindex(:N))")
    t90767_ar = (t90766_tp, t90765_tp)
    t9927_g(t90767_ar)
end
# source cart.ml:521:2327385
const t90768_g = let
    t90769_tp = t17435_g(PCons(t90734_g, PCons(t78852_g, NIL)))
    t90770_tp = t5809_g("FINITE(:A) ==> CARD(:A^N) = CARD(:A) EXP dimindex(:N)")
    t90771_ar = (t90770_tp, t90769_tp)
    t9927_g(t90771_ar)
end
# source cart.ml:525:2327517
const t90772_g = let
    t90773_tp = t17435_g(PCons(t90734_g, PCons(t78852_g, NIL)))
    t90774_tp = t5809_g("FINITE(:A) ==> FINITE(:A^N)")
    t90775_ar = (t90774_tp, t90773_tp)
    t9927_g(t90775_ar)
end
# source cart.ml:533:2327866
const t90776_g = let
    t90777_ar = t5809_g("(vector l):A^N = lambda i. EL (i - 1) l")
    ((t41122_g))(t90777_ar)
end
# source cart.ml:540:2328182
const t90778_g = let
    t90779_tp = ((t40967_g))(PCons(t90325_g, PCons(t90337_g, NIL)))
    t90780_tp = t5809_g("!P (a:A^M) (b:A^N). pastecart a b IN {pastecart x y | P x y} <=> P a b")
    t90781_ar = (t90780_tp, t90779_tp)
    t9927_g(t90781_ar)
end
# source cart.ml:548:2328585
const t90782_evalres = let
    t90783_d = ((t2905_g))(("PCROSS", (22, "right")))
    nothing
end
# source cart.ml:550:2328626
const t90784_g = let
    t90785_ar = t5809_g("s PCROSS t = {pastecart (x:A^M) (y:A^N) | x IN s /\\ y IN t}")
    ((t41122_g))(t90785_ar)
end
# source cart.ml:553:2328720
const t90786_g = let
    t90787_tp = t11320_g(PCons(t90784_g, PCons(t76162_g, NIL)))
    t90788_tp = t5809_g("(!z:A^(M,N)finite_sum. z IN s PCROSS t ==> P z) <=>\n   (!x y. x IN s /\\ y IN t ==> P(pastecart x y))")
    t90789_ar = (t90788_tp, t90787_tp)
    t9927_g(t90789_ar)
end
# source cart.ml:558:2328898
const t90790_g = let
    t90791_tp = t11320_g(PCons(t90784_g, PCons(t76168_g, PCons(t11499_g, NIL))))
    t90792_tp = t5809_g("(?z:A^(M,N)finite_sum. z IN s PCROSS t /\\ P z) <=>\n   (?x y. x IN s /\\ y IN t /\\ P(pastecart x y))")
    t90793_ar = (t90792_tp, t90791_tp)
    t9927_g(t90793_ar)
end
# source cart.ml:563:2329086
const t90794_g = let
    t90795_tp = t11320_g(PCons(t90784_g, PCons(t90778_g, NIL)))
    t90796_tp = t5809_g("!s t (x:A^M) (y:A^N). (pastecart x y) IN (s PCROSS t) <=> x IN s /\\ y IN t")
    t90797_ar = (t90796_tp, t90795_tp)
    t9927_g(t90797_ar)
end
# source cart.ml:567:2329247
const t90798_g = let
    t90799_ar = ((t76218_g))(NIL)
    t90800_ar = t11320_g(PCons(t90784_g, NIL))
    t90801_tp = (((t8548_g))(t90800_ar))(t90799_ar)
    t90802_tp = t5809_g("!(s:A^M->bool) (t:A^N->bool). s PCROSS t = {} <=> s = {} \\/ t = {}")
    t90803_ar = (t90802_tp, t90801_tp)
    t9927_g(t90803_ar)
end
# source cart.ml:571:2329388
const t90804_g = let
    t90805_tp = t11320_g(PCons(t90798_g, NIL))
    t90806_tp = t5809_g("(!s. (s PCROSS {}) :A^(M,N)finite_sum->bool = {}) /\\\n   (!t. ({} PCROSS t) :A^(M,N)finite_sum->bool = {})")
    t90807_ar = (t90806_tp, t90805_tp)
    t9927_g(t90807_ar)
end
# source cart.ml:576:2329559
const t90808_g = let
    t90809_tp = t11320_g(PCons(t75995_g, PCons(t90349_g, PCons(t76112_g, PCons(t90794_g, PCons(t90357_g, NIL))))))
    t90810_tp = t5809_g("!(x:A^M) (y:A^N). {x} PCROSS {y} = {pastecart x y}")
    t90811_ar = (t90810_tp, t90809_tp)
    t9927_g(t90811_ar)
end
# source cart.ml:581:2329745
const t90812_g = let
    t90813_ar = t17435_g(NIL)
    t90814_ar = t11388_g(PCons(t90784_g, PCons(t75995_g, PCons(t90778_g, PCons(t76039_g, PCons(t90349_g, PCons(t90794_g, PCons(t76070_g, NIL))))))))
    t90815_tp = (((t8548_g))(t90814_ar))(t90813_ar)
    t90816_tp = t5809_g("!(s:A^M->bool) (t:A^N->bool) s' t'.\n        s PCROSS t SUBSET s' PCROSS t' <=>\n        s = {} \\/ t = {} \\/ s SUBSET s' /\\ t SUBSET t'")
    t90817_ar = (t90816_tp, t90815_tp)
    t9927_g(t90817_ar)
end
# source cart.ml:588:2330048
const t90818_g = let
    t90819_tp = t11388_g(PCons(t90812_g, NIL))
    t90820_tp = t5809_g("!(s:A^M->bool) (t:A^N->bool) s' t'.\n        s SUBSET s' /\\ t SUBSET t' ==> s PCROSS t SUBSET s' PCROSS t'")
    t90821_ar = (t90820_tp, t90819_tp)
    t9927_g(t90821_ar)
end
# source cart.ml:593:2330213
const t90822_g = let
    t90823_ar = ((t40967_g))(NIL)
    t90824_c = ((t6377_g))(t76296_g)
    t90825_ar = PCons(t90824_c, PCons(t90812_g, NIL))
    t90826_ar = t11320_g(t90825_ar)
    t90827_tp = (((t8548_g))(t90826_ar))(t90823_ar)
    t90828_tp = t5809_g("!s s':real^M->bool t t':real^N->bool.\n        s PCROSS t = s' PCROSS t' <=>\n        (s = {} \\/ t = {}) /\\ (s' = {} \\/ t' = {}) \\/ s = s' /\\ t = t'")
    t90829_ar = (t90828_tp, t90827_tp)
    t9927_g(t90829_ar)
end
# source cart.ml:599:2330459
const t90830_g = let
    t90831_tp = t11320_g(PCons(t75995_g, PCons(t90349_g, PCons(t90794_g, PCons(t76074_g, NIL)))))
    t90832_tp = t5809_g("(:A^M) PCROSS (:A^N) = (:A^(M,N)finite_sum)")
    t90833_ar = (t90832_tp, t90831_tp)
    t9927_g(t90833_ar)
end
# source cart.ml:603:2330614
const t90834_g = let
    t90835_ar = t11320_g(PCons(t90786_g, PCons(t90325_g, PCons(t90337_g, NIL))))
    t90836_ar = t11320_g(PCons(t76988_g, PCons(t90341_g, NIL)))
    t90837_ar = t11320_g(PCons(t76162_g, PCons(t90794_g, NIL)))
    t90838_ar = t5809_g("\\z:A^(M,N)finite_sum. fstcart z,sndcart z")
    t90839_ar = ((t9224_g))(t90838_ar)
    t90840_ar = t5809_g("\\(x:A^M,y:A^N). pastecart x y")
    t90841_ar = ((t9224_g))(t90840_ar)
    t90842_ar = t9360_g(t83653_g)
    t90843_tp = t5809_g("k:num")
    t90844_tp = t5809_g("m * n:num")
    t90845_ar = (t90844_tp, t90843_tp)
    t90846_ar = ((t9106_g))(t90845_ar)
    t90847_ar = t9360_g(t11536_g)
    t90848_ar = t8160_g(t80135_g)
    t90849_ar = (((t301_g))(t9046_g))(t90848_ar)
    t90850_ar = ((t8739_g))(t90849_ar)
    t90851_ar = ((t8574_g))(t9225_g)
    t90852_ar = (((t8548_g))(t90851_ar))(t9020_g)
    t90853_ar = (((t8548_g))(t90852_ar))(t90850_ar)
    t90854_ar = (((t8548_g))(t90853_ar))(t90847_ar)
    t90855_ar = (((t8548_g))(t90854_ar))(t90846_ar)
    t90856_ar = (((t8548_g))(t90855_ar))(t90842_ar)
    t90857_ar = (((t8548_g))(t90856_ar))(t90841_ar)
    t90858_ar = (((t8548_g))(t90857_ar))(t90839_ar)
    t90859_ar = (((t8548_g))(t90858_ar))(t90837_ar)
    t90860_ar = (((t8548_g))(t90859_ar))(t90836_ar)
    t90861_tp = (((t8548_g))(t90860_ar))(t90835_ar)
    t90862_tp = t5809_g("!(s:A^M->bool) (t:A^N->bool) m n.\n        s HAS_SIZE m /\\ t HAS_SIZE n ==> (s PCROSS t) HAS_SIZE (m * n)")
    t90863_ar = (t90862_tp, t90861_tp)
    t9927_g(t90863_ar)
end
# source cart.ml:616:2331248
const t90864_g = let
    t90865_c = (((t11270_g))(PCons(t78852_g, NIL)))(t90834_g)
    t90866_ar = PCons(t90865_c, NIL)
    t90867_tp = t17435_g(t90866_ar)
    t90868_tp = t5809_g("!(s:A^M->bool) (t:A^N->bool).\n        FINITE s /\\ FINITE t ==> FINITE(s PCROSS t)")
    t90869_ar = (t90868_tp, t90867_tp)
    t9927_g(t90869_ar)
end
# source cart.ml:621:2331417
const t90870_g = let
    t90871_ar = (((t8824_g))(t76218_g))(NIL)
    t90872_ar = t11320_g(PCons(t90794_g, PCons(t90325_g, PCons(t90337_g, NIL))))
    t90873_ar = ((t11397_g))(PCons(t77660_g, PCons(t76039_g, PCons(t76116_g, PCons(t90353_g, NIL)))))
    t90874_ar = t5809_g("IMAGE sndcart ((s PCROSS t):A^(M,N)finite_sum->bool)")
    t90875_c = ((t9224_g))(t90874_ar)
    t90876_c = PCons(t90875_c, NIL)
    t90877_ar = t5809_g("IMAGE fstcart ((s PCROSS t):A^(M,N)finite_sum->bool)")
    t90878_c = ((t9224_g))(t90877_ar)
    t90879_ar = PCons(t90878_c, t90876_c)
    t90880_ar = t9360_g(t77452_g)
    t90881_ar = ((t8574_g))(t9550_g)
    t90882_ar = t11388_g(PCons(t90864_g, NIL))
    t90883_ar = ((t11330_g))(PCons(t90804_g, PCons(t77448_g, NIL)))
    t90884_c = t5809_g("t:A^N->bool = {}")
    t90885_c = PCons(t90884_c, NIL)
    t90886_c = t5809_g("s:A^M->bool = {}")
    t90887_ar = PCons(t90886_c, t90885_c)
    t90888_ar = t8592_g(t13728_g, t90887_ar)
    t90889_ar = ((t8574_g))(t9225_g)
    t90890_ar = (((t8548_g))(t90889_ar))(t90888_ar)
    t90891_ar = (((t8548_g))(t90890_ar))(t90883_ar)
    t90892_ar = (((t8548_g))(t90891_ar))(t9062_g)
    t90893_ar = (((t8548_g))(t90892_ar))(t90882_ar)
    t90894_ar = (((t8548_g))(t90893_ar))(t90881_ar)
    t90895_ar = (((t8548_g))(t90894_ar))(t90880_ar)
    t90896_ar = (((t8549_g))(t90895_ar))(t90879_ar)
    t90897_ar = (((t8548_g))(t90896_ar))(t90873_ar)
    t90898_ar = (((t8548_g))(t90897_ar))(t90872_ar)
    t90899_tp = (((t8548_g))(t90898_ar))(t90871_ar)
    t90900_tp = t5809_g("!(s:A^M->bool) (t:A^N->bool).\n        FINITE(s PCROSS t) <=> s = {} \\/ t = {} \\/ FINITE s /\\ FINITE t")
    t90901_ar = (t90900_tp, t90899_tp)
    t9927_g(t90901_ar)
end
# source cart.ml:635:2332113
const t90902_g = let
    t90903_ar = (((t8824_g))(t76218_g))(NIL)
    t90904_ar = t11320_g(PCons(t90790_g, PCons(t90325_g, NIL)))
    t90905_ar = t11326_g(PCons(t11502_g, NIL))
    t90906_ar = t11320_g(PCons(t75995_g, PCons(t76116_g, NIL)))
    t90907_ar = ((t11330_g))(PCons(t90804_g, PCons(t76855_g, NIL)))
    t90908_ar = ((t8574_g))(t9225_g)
    t90909_ar = (((t8548_g))(t90908_ar))(t14101_g)
    t90910_ar = (((t8548_g))(t90909_ar))(t90907_ar)
    t90911_ar = (((t8548_g))(t90910_ar))(t90906_ar)
    t90912_ar = (((t8548_g))(t90911_ar))(t90905_ar)
    t90913_ar = (((t8548_g))(t90912_ar))(t90904_ar)
    t90914_tp = (((t8548_g))(t90913_ar))(t90903_ar)
    t90915_tp = t5809_g("!s:real^M->bool t:real^N->bool.\n        IMAGE fstcart (s PCROSS t) = if t = {} then {} else s")
    t90916_ar = (t90915_tp, t90914_tp)
    t9927_g(t90916_ar)
end
# source cart.ml:643:2332485
const t90917_g = let
    t90918_ar = (((t8824_g))(t76218_g))(NIL)
    t90919_ar = t11320_g(PCons(t90790_g, PCons(t90337_g, NIL)))
    t90920_ar = t11326_g(PCons(t11502_g, NIL))
    t90921_ar = t11320_g(PCons(t75995_g, PCons(t76116_g, NIL)))
    t90922_ar = ((t11330_g))(PCons(t90804_g, PCons(t76855_g, NIL)))
    t90923_ar = ((t8574_g))(t9225_g)
    t90924_ar = (((t8548_g))(t90923_ar))(t14101_g)
    t90925_ar = (((t8548_g))(t90924_ar))(t90922_ar)
    t90926_ar = (((t8548_g))(t90925_ar))(t90921_ar)
    t90927_ar = (((t8548_g))(t90926_ar))(t90920_ar)
    t90928_ar = (((t8548_g))(t90927_ar))(t90919_ar)
    t90929_tp = (((t8548_g))(t90928_ar))(t90918_ar)
    t90930_tp = t5809_g("!s:real^M->bool t:real^N->bool.\n        IMAGE sndcart (s PCROSS t) = if s = {} then {} else t")
    t90931_ar = (t90930_tp, t90929_tp)
    t9927_g(t90931_ar)
end
# source cart.ml:651:2332857
const t90932_g = let
    t90933_ar = ((t8871_g))(t14044_g)
    t90934_ar = ((t8574_g))(t9550_g)
    t90935_ar = t11320_g(PCons(t75995_g, PCons(t90349_g, PCons(t76086_g, PCons(t90794_g, NIL)))))
    t90936_ar = (((t8548_g))(t90935_ar))(t90934_ar)
    t90937_tp = (((t8548_g))(t90936_ar))(t90933_ar)
    t90938_tp = t5809_g("(!(s:A^M->bool) (t:A^N->bool) u.\n        s PCROSS (t INTER u) = (s PCROSS t) INTER (s PCROSS u)) /\\\n   (!(s:A^M->bool) t (u:A^N->bool).\n        (s INTER t) PCROSS u = (s PCROSS u) INTER (t PCROSS u))")
    t90939_ar = (t90938_tp, t90937_tp)
    t9927_g(t90939_ar)
end
# source cart.ml:659:2333208
const t90940_g = let
    t90941_ar = ((t8871_g))(t14044_g)
    t90942_ar = ((t8574_g))(t9550_g)
    t90943_ar = t11320_g(PCons(t75995_g, PCons(t90349_g, PCons(t76078_g, PCons(t90794_g, NIL)))))
    t90944_ar = (((t8548_g))(t90943_ar))(t90942_ar)
    t90945_tp = (((t8548_g))(t90944_ar))(t90941_ar)
    t90946_tp = t5809_g("(!(s:A^M->bool) (t:A^N->bool) u.\n        s PCROSS (t UNION u) = (s PCROSS t) UNION (s PCROSS u)) /\\\n   (!(s:A^M->bool) t (u:A^N->bool).\n        (s UNION t) PCROSS u = (s PCROSS u) UNION (t PCROSS u))")
    t90947_ar = (t90946_tp, t90945_tp)
    t9927_g(t90947_ar)
end
# source cart.ml:667:2333559
const t90948_g = let
    t90949_ar = ((t8871_g))(t14044_g)
    t90950_ar = ((t8574_g))(t9550_g)
    t90951_ar = t11320_g(PCons(t75995_g, PCons(t90349_g, PCons(t76094_g, PCons(t90794_g, NIL)))))
    t90952_ar = (((t8548_g))(t90951_ar))(t90950_ar)
    t90953_tp = (((t8548_g))(t90952_ar))(t90949_ar)
    t90954_tp = t5809_g("(!(s:A^M->bool) (t:A^N->bool) u.\n        s PCROSS (t DIFF u) = (s PCROSS t) DIFF (s PCROSS u)) /\\\n   (!(s:A^M->bool) t (u:A^N->bool).\n        (s DIFF t) PCROSS u = (s PCROSS u) DIFF (t PCROSS u))")
    t90955_ar = (t90954_tp, t90953_tp)
    t9927_g(t90955_ar)
end
# source cart.ml:675:2333904
const t90956_g = let
    t90957_ar = ((t8871_g))(t14044_g)
    t90958_ar = t11320_g(PCons(t75995_g, PCons(t76086_g, PCons(t90349_g, PCons(t90794_g, NIL)))))
    t90959_tp = (((t8548_g))(t90958_ar))(t90957_ar)
    t90960_tp = t5809_g("!(s:A^M->bool) s' (t:A^N->bool) t'.\n      (s PCROSS t) INTER (s' PCROSS t') = (s INTER s') PCROSS (t INTER t')")
    t90961_ar = (t90960_tp, t90959_tp)
    t9927_g(t90961_ar)
end
# source cart.ml:681:2334144
const t90962_initres = let
    t90963_ar = ((t76218_g))(NIL)
    t90964_ar = t11320_g(PCons(t76194_g, PCons(t75995_g, PCons(t90349_g, PCons(t76003_g, PCons(t90794_g, NIL))))))
    t90965_tp = (((t8548_g))(t90964_ar))(t90963_ar)
    t90966_tp = t5809_g("(!f g. ((UNIONS f) PCROSS (UNIONS g)) :A^(M,N)finite_sum->bool =\n          UNIONS {s PCROSS t | s IN f /\\ t IN g}) /\\\n   (!s f. (s PCROSS (UNIONS f)) :A^(M,N)finite_sum->bool =\n          UNIONS {s PCROSS t | t IN f}) /\\\n   (!f t. ((UNIONS f) PCROSS t) :A^(M,N)finite_sum->bool =\n          UNIONS {s PCROSS t | s IN f})")
    t90967_ar = (t90966_tp, t90965_tp)
    t90968_lv = t301_g(t6602_g, t9927_g, t90967_ar)
    l90969_PCROSS_UNIONS_UNIONS = getfield((t90968_lv), 1)
    l90970_PCROSS_UNIONS = getfield((t90968_lv), 2)
    (l90969_PCROSS_UNIONS_UNIONS, l90970_PCROSS_UNIONS)
end
const t90971_g = getfield(t90962_initres, 1)
const t90972_g = getfield(t90962_initres, 2)
# source cart.ml:692:2334655
const t90973_initres = let
    t90974_ar = (((t8824_g))(t76218_g))(NIL)
    t90975_ar = ((t11330_g))(PCons(t76204_g, PCons(t75995_g, PCons(t90349_g, PCons(t76003_g, PCons(t90794_g, PCons(t76070_g, NIL)))))))
    t90976_ar = t11320_g(NIL)
    t90977_ar = (((t8548_g))(t14101_g))(t90976_ar)
    t90978_ar = ((t8574_g))(t90977_ar)
    t90979_ar = ((t8574_g))(t9550_g)
    t90980_ar = (((t8548_g))(t90979_ar))(t90978_ar)
    t90981_ar = (((t8548_g))(t90980_ar))(t90975_ar)
    t90982_tp = (((t8548_g))(t90981_ar))(t90974_ar)
    t90983_tp = t5809_g("(!f g. ((INTERS f) PCROSS (INTERS g)) :A^(M,N)finite_sum->bool =\n          if f = {} then INTERS {UNIV PCROSS t | t IN g}\n          else if g = {} then INTERS {s PCROSS UNIV | s IN f}\n          else INTERS {s PCROSS t | s IN f /\\ t IN g}) /\\\n   (!s f. (s PCROSS (INTERS f)) :A^(M,N)finite_sum->bool =\n          if f = {} then s PCROSS UNIV else INTERS {s PCROSS t | t IN f}) /\\\n   (!f t. ((INTERS f) PCROSS t) :A^(M,N)finite_sum->bool =\n          if f = {} then UNIV PCROSS t else INTERS {s PCROSS t | s IN f})")
    t90984_ar = (t90983_tp, t90982_tp)
    t90985_lv = t301_g(t6602_g, t9927_g, t90984_ar)
    l90986_PCROSS_INTERS_INTERS = getfield((t90985_lv), 1)
    l90987_PCROSS_INTERS = getfield((t90985_lv), 2)
    (l90986_PCROSS_INTERS_INTERS, l90987_PCROSS_INTERS)
end
const t90988_g = getfield(t90973_initres, 1)
const t90989_g = getfield(t90973_initres, 2)
# source cart.ml:706:2335456
const t90990_g = let
    t90991_tp = t11320_g(PCons(t76043_g, PCons(t90956_g, PCons(t90798_g, NIL))))
    t90992_tp = t5809_g("!s:A^M->bool t:A^N->bool s' t'.\n        DISJOINT (s PCROSS t) (s' PCROSS t') <=>\n        DISJOINT s s' \\/ DISJOINT t t'")
    t90993_ar = (t90992_tp, t90991_tp)
    t9927_g(t90993_ar)
end
# source cart.ml:712:2335687
