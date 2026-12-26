# Generated from HOL Light source `normalizer.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source normalizer.ml:9:1344512
const t50662_g = let
    t50663_ar = ((t11330_g))(PCons(t43829_g, NIL))
    t50665_ar = t5809_g("!x:A m:num n. pwr (pwr x m) n = pwr x (m * n)")
    t50666_ar = (((t9575_g))(t50665_ar))((t50664_a) -> begin
    @nospecialize t50664_a
    return ((t40975_g))(PCons(t50664_a, NIL))
end)
    t50667_ar = ((t11330_g))(NIL)
    t50668_ar = (((t8548_g))(t9225_g))(t9225_g)
    t50669_ar = (((t8548_g))(t50668_ar))(t43188_g)
    t50670_c = (((t8548_g))(t50669_ar))(t50667_ar)
    t50671_ar = PCons(t50670_c, PCons(t8567_g, NIL))
    t50672_ar = t5809_g("!x:A y:A n:num. pwr (mul x y) n = mul (pwr x n) (pwr y n)")
    t50673_ar = (((t9575_g))(t50672_ar))(t8694_g)
    t50674_ar = ((t11330_g))(PCons(t43735_g, NIL))
    t50675_ar = (((t8548_g))(t9225_g))(t43188_g)
    t50676_c = (((t8548_g))(t50675_ar))(t50674_ar)
    t50677_ar = PCons(t50676_c, PCons(t8567_g, NIL))
    t50678_ar = t5809_g("!m n:num x:A. pwr x (m + n) :A = mul (pwr x m) (pwr x n)")
    t50679_ar = (((t9575_g))(t50678_ar))(t8694_g)
    t50680_ar = t5809_g("1")
    t50681_c = ((t50572_g))(t50680_ar)
    t50682_c = PCons(t50681_c, NIL)
    t50683_ar = t5809_g("2")
    t50684_c = ((t50572_g))(t50683_ar)
    t50685_ar = PCons(t50684_c, t50682_c)
    t50686_ar = ((t11330_g))(t50685_ar)
    t50687_c = t5809_g("!x:A y. mul x y :A = mul y x")
    t50688_c = PCons(t50687_c, NIL)
    t50689_c = t5809_g("!x:A y z. mul x (mul y z) = mul (mul x y) z")
    t50690_c = PCons(t50689_c, t50688_c)
    t50691_c = t5809_g("!x:A y. add x y :A = add y x")
    t50692_c = PCons(t50691_c, t50690_c)
    t50693_c = t5809_g("!x:A y z. add x (add y z) = add (add x y) z")
    t50694_ar = PCons(t50693_c, t50692_c)
    t50697_ar = t8592_g((t50695_a) -> begin
    @nospecialize t50695_a
        t50696_ar = ((t284_g))(t8567_g)
    return (((t9555_g))(t50695_a))(t50696_ar)
end, t50694_ar)
    t50698_c = (((t8548_g))(t50697_ar))(t9550_g)
    t50699_c = PCons(t50698_c, NIL)
    t50700_c = ((t17434_g))(NIL)
    t50701_ar = PCons(t50700_c, t50699_c)
    t50702_ar = t5809_g("(!m:A n. add m n = add n m) /\\\n      (!m n p. add (add m n) p = add m (add n p)) /\\\n      (!m n p. add m (add n p) = add n (add m p)) /\\\n      (!x. add x r0 = x) /\\\n      (!m n. mul m n = mul n m) /\\\n      (!m n p. mul (mul m n) p = mul m (mul n p)) /\\\n      (!m n p. mul m (mul n p) = mul n (mul m p)) /\\\n      (!m n p. mul (add m n) p = add (mul m p) (mul n p)) /\\\n      (!x. mul x r1 = x) /\\\n      (!x. mul x r0 = r0)")
    t50703_ar = (((t9575_g))(t50702_ar))(t9046_g)
    t50704_ar = (((t8548_g))(t9550_g))(t50703_ar)
    t50705_ar = (((t8549_g))(t50704_ar))(t50701_ar)
    t50706_ar = (((t8548_g))(t50705_ar))(t50686_ar)
    t50707_ar = (((t8548_g))(t50706_ar))(t50679_ar)
    t50708_ar = (((t8549_g))(t50707_ar))(t50677_ar)
    t50709_ar = (((t8548_g))(t50708_ar))(t50673_ar)
    t50710_ar = (((t8549_g))(t50709_ar))(t50671_ar)
    t50711_ar = (((t8548_g))(t50710_ar))(t50666_ar)
    t50712_ar = (((t8548_g))(t50711_ar))(t9225_g)
    t50713_ar = (((t8548_g))(t50712_ar))(t9225_g)
    t50714_ar = (((t8548_g))(t50713_ar))(t43188_g)
    t50715_tp = (((t8548_g))(t50714_ar))(t50663_ar)
    t50716_tp = t5809_g("(!x:A y z. add x (add y z) = add (add x y) z) /\\\n     (!x y. add x y = add y x) /\\\n     (!x. add r0 x = x) /\\\n     (!x y z. mul x (mul y z) = mul (mul x y) z) /\\\n     (!x y. mul x y = mul y x) /\\\n     (!x. mul r1 x = x) /\\\n     (!x. mul r0 x = r0) /\\\n     (!x y z. mul x (add y z) = add (mul x y) (mul x z)) /\\\n     (!x. pwr x 0 = r1) /\\\n     (!x n. pwr x (SUC n) = mul x (pwr x n))\n     ==> (mul r1 x = x) /\\\n         (add (mul a m) (mul b m) = mul (add a b) m) /\\\n         (add (mul a m) m = mul (add a r1) m) /\\\n         (add m (mul a m) = mul (add a r1) m) /\\\n         (add m m = mul (add r1 r1) m) /\\\n         (mul r0 m = r0) /\\\n         (add r0 a = a) /\\\n         (add a r0 = a) /\\\n         (mul a b = mul b a) /\\\n         (mul (add a b) c = add (mul a c) (mul b c)) /\\\n         (mul r0 a = r0) /\\\n         (mul a r0 = r0) /\\\n         (mul r1 a = a) /\\\n         (mul a r1 = a) /\\\n         (mul (mul lx ly) (mul rx ry) = mul (mul lx rx) (mul ly ry)) /\\\n         (mul (mul lx ly) (mul rx ry) = mul lx (mul ly (mul rx ry))) /\\\n         (mul (mul lx ly) (mul rx ry) = mul rx (mul (mul lx ly) ry)) /\\\n         (mul (mul lx ly) rx = mul (mul lx rx) ly) /\\\n         (mul (mul lx ly) rx = mul lx (mul ly rx)) /\\\n         (mul lx rx = mul rx lx) /\\\n         (mul lx (mul rx ry) = mul (mul lx rx) ry) /\\\n         (mul lx (mul rx ry) = mul rx (mul lx ry)) /\\\n         (add (add a b) (add c d) = add (add a c) (add b d)) /\\\n         (add (add a b) c = add a (add b c)) /\\\n         (add a (add c d) = add c (add a d)) /\\\n         (add (add a b) c = add (add a c) b) /\\\n         (add a c = add c a) /\\\n         (add a (add c d) = add (add a c) d) /\\\n         (mul (pwr x p) (pwr x q) = pwr x (p + q)) /\\\n         (mul x (pwr x q) = pwr x (SUC q)) /\\\n         (mul (pwr x q) x = pwr x (SUC q)) /\\\n         (mul x x = pwr x 2) /\\\n         (pwr (mul x y) q = mul (pwr x q) (pwr y q)) /\\\n         (pwr (pwr x p) q = pwr x (p * q)) /\\\n         (pwr x 0 = r1) /\\\n         (pwr x 1 = x) /\\\n         (mul x (add y z) = add (mul x y) (mul x z)) /\\\n         (pwr x (SUC q) = mul x (pwr x q))")
    t50717_ar = (t50716_tp, t50715_tp)
    l50718_SEMIRING_PTHS = t9927_g(t50717_ar)
    l50719_true_tm = concl(t6480_g)
    (t50720_a) -> begin
    @nospecialize t50720_a
        return (t50721_a) -> begin
    @nospecialize t50721_a
            return (t50722_a) -> begin
    @nospecialize t50722_a
                l50723_is_semiring_constant = getfield((t50722_a), 1)
                l50724_SEMIRING_ADD_CONV = getfield((t50722_a), 2)
                l50725_SEMIRING_MUL_CONV = getfield((t50722_a), 3)
                l50726_SEMIRING_POW_CONV = getfield((t50722_a), 4)
                t50727_ar = (((t8160_g))(l50718_SEMIRING_PTHS))(t50720_a)
                t50728_scrut = ((t6609_g))(t50727_ar)
                t50729_m = nothing
                t50730_md = false
                if !t50730_md
                    l50768_pthm_01 = nothing
                    l50767_pthm_02 = nothing
                    l50766_pthm_03 = nothing
                    l50765_pthm_04 = nothing
                    l50764_pthm_05 = nothing
                    l50763_pthm_06 = nothing
                    l50762_pthm_07 = nothing
                    l50761_pthm_08 = nothing
                    l50760_pthm_09 = nothing
                    l50759_pthm_10 = nothing
                    l50758_pthm_11 = nothing
                    l50757_pthm_12 = nothing
                    l50756_pthm_13 = nothing
                    l50755_pthm_14 = nothing
                    l50754_pthm_15 = nothing
                    l50753_pthm_16 = nothing
                    l50752_pthm_17 = nothing
                    l50751_pthm_18 = nothing
                    l50750_pthm_19 = nothing
                    l50749_pthm_20 = nothing
                    l50748_pthm_21 = nothing
                    l50747_pthm_22 = nothing
                    l50746_pthm_23 = nothing
                    l50745_pthm_24 = nothing
                    l50744_pthm_25 = nothing
                    l50743_pthm_26 = nothing
                    l50742_pthm_27 = nothing
                    l50741_pthm_28 = nothing
                    l50740_pthm_29 = nothing
                    l50739_pthm_30 = nothing
                    l50738_pthm_31 = nothing
                    l50737_pthm_32 = nothing
                    l50736_pthm_33 = nothing
                    l50735_pthm_34 = nothing
                    l50734_pthm_35 = nothing
                    l50733_pthm_36 = nothing
                    l50732_pthm_37 = nothing
                    l50731_pthm_38 = nothing
                    if (((t50728_scrut) isa PCons) && (((getfield((t50728_scrut), :tail)) isa PCons) && (((getfield((getfield((t50728_scrut), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && (((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)) isa PNil)))))))))))))))))))))))))))))))))))))))
                        l50768_pthm_01 = getfield((t50728_scrut), :head)
                        l50767_pthm_02 = getfield((getfield((t50728_scrut), :tail)), :head)
                        l50766_pthm_03 = getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :head)
                        l50765_pthm_04 = getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :head)
                        l50764_pthm_05 = getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :head)
                        l50763_pthm_06 = getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50762_pthm_07 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50761_pthm_08 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50760_pthm_09 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50759_pthm_10 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50758_pthm_11 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50757_pthm_12 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50756_pthm_13 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50755_pthm_14 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50754_pthm_15 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50753_pthm_16 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50752_pthm_17 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50751_pthm_18 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50750_pthm_19 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50749_pthm_20 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50748_pthm_21 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50747_pthm_22 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50746_pthm_23 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50745_pthm_24 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50744_pthm_25 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50743_pthm_26 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50742_pthm_27 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50741_pthm_28 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50740_pthm_29 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50739_pthm_30 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50738_pthm_31 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50737_pthm_32 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50736_pthm_33 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50735_pthm_34 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50734_pthm_35 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50733_pthm_36 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50732_pthm_37 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        l50731_pthm_38 = getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((getfield((t50728_scrut), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :tail)), :head)
                        t50769_ar = concl(l50762_pthm_07)
                        t50770_ar = ((t5817_g))(t50769_ar)
                        t50771_ar = rator(t50770_ar)
                        l50772_add_tm = rator(t50771_ar)
                        t50773_ar = concl(l50756_pthm_13)
                        t50774_ar = ((t5817_g))(t50773_ar)
                        t50775_ar = rator(t50774_ar)
                        l50776_mul_tm = rator(t50775_ar)
                        t50777_ar = concl(l50737_pthm_32)
                        t50778_ar = rand(t50777_ar)
                        t50779_ar = rator(t50778_ar)
                        l50780_pow_tm = rator(t50779_ar)
                        t50781_ar = concl(l50763_pthm_06)
                        l50782_zero_tm = rand(t50781_ar)
                        t50783_ar = concl(l50755_pthm_14)
                        t50784_ar = ((t5817_g))(t50783_ar)
                        l50785_one_tm = rand(t50784_ar)
                        t50786_ar = concl(l50768_pthm_01)
                        t50787_ar = rand(t50786_ar)
                        l50788_ty = type_of(t50787_ar)
                        l50789_p_tm = t5809_g("p:num")
                        l50790_q_tm = t5809_g("q:num")
                        l50791_zeron_tm = t5809_g("0")
                        l50792_onen_tm = t5809_g("1")
                        l50793_a_tm = mk_var(("a", l50788_ty))
                        l50794_b_tm = mk_var(("b", l50788_ty))
                        l50795_c_tm = mk_var(("c", l50788_ty))
                        l50796_d_tm = mk_var(("d", l50788_ty))
                        l50797_lx_tm = mk_var(("lx", l50788_ty))
                        l50798_ly_tm = mk_var(("ly", l50788_ty))
                        l50799_m_tm = mk_var(("m", l50788_ty))
                        l50800_rx_tm = mk_var(("rx", l50788_ty))
                        l50801_ry_tm = mk_var(("ry", l50788_ty))
                        l50802_x_tm = mk_var(("x", l50788_ty))
                        l50803_y_tm = mk_var(("y", l50788_ty))
                        l50804_z_tm = mk_var(("z", l50788_ty))
                        l50805_dest_add = ((t2115_g))(l50772_add_tm)
                        l50806_dest_mul = ((t2115_g))(l50776_mul_tm)
                        l50812_dest_pow = (t50807_a) -> begin
    @nospecialize t50807_a
                            t50808_lv = t2115_g(l50780_pow_tm, t50807_a)
                            l50809_l = getfield((t50808_lv), 1)
                            l50810_r = getfield((t50808_lv), 2)
                            t50811_ifr = nothing
                            if (((t43361_g))(l50810_r))
                                t50811_ifr = (l50809_l, l50810_r)
                            else
                                t50811_ifr = ml_failwith("dest_pow")
                            end
    return t50811_ifr
end
                        l50813_is_add = ((t2106_g))(l50772_add_tm)
                        l50814_is_mul = ((t2106_g))(l50776_mul_tm)
                        t50815_ar = concl(t50721_a)
                        t50816_ifr = nothing
                        if (ml_eq(t50815_ar, l50719_true_tm))
                            t50817_tp = ((t284_g))(false)
                            t50816_ifr = (t50721_a, t50721_a, l50719_true_tm, l50719_true_tm, (t50818_a) -> begin
    @nospecialize t50818_a
    return (t50818_a, t50818_a)
end, t50817_tp)
                        else
                            t50819_ar = ((t6550_g))(t50721_a)
                            l50820_nthm_1 = (((t6794_g))(l50802_x_tm))(t50819_ar)
                            t50821_ar = ((t6576_g))(t50721_a)
                            l50822_nthm_2 = t6823_g(PCons(l50802_x_tm, PCons(l50803_y_tm, NIL)), t50821_ar)
                            t50823_ar = concl(l50822_nthm_2)
                            t50824_ar = ((t5817_g))(t50823_ar)
                            t50825_ar = rator(t50824_ar)
                            l50826_sub_tm = rator(t50825_ar)
                            t50827_ar = concl(l50820_nthm_1)
                            t50828_ar = ((t5817_g))(t50827_ar)
                            l50829_neg_tm = rator(t50828_ar)
                            l50830_dest_sub = ((t2115_g))(l50826_sub_tm)
                            l50831_is_sub = ((t2106_g))(l50826_sub_tm)
                            t50816_ifr = (l50820_nthm_1, l50822_nthm_2, l50826_sub_tm, l50829_neg_tm, l50830_dest_sub, l50831_is_sub)
                        end
                        t50832_lv = t50816_ifr
                        l50833_nthm_1 = getfield((t50832_lv), 1)
                        l50834_nthm_2 = getfield((t50832_lv), 2)
                        l50835_sub_tm = getfield((t50832_lv), 3)
                        l50836_neg_tm = getfield((t50832_lv), 4)
                        l50837_dest_sub = getfield((t50832_lv), 5)
                        l50838_is_sub = getfield((t50832_lv), 6)
                        t50729_m = (t50839_a) -> begin
    @nospecialize t50839_a
                            l50889_POWVAR_MUL_CONV = (t50840_a) -> begin
    @nospecialize t50840_a
                                t50841_lv = ((l50806_dest_mul))(t50840_a)
                                l50842_l = getfield((t50841_lv), 1)
                                l50843_r = getfield((t50841_lv), 2)
                                t50844_bl = ((l50723_is_semiring_constant))(l50842_l)
                                t50845_br = false
                                if t50844_bl
                                    t50845_br = ((l50723_is_semiring_constant))(l50843_r)
                                end
                                t50846_ifr = nothing
                                if (t50845_br)
                                    t50846_ifr = ((l50725_SEMIRING_MUL_CONV))(t50840_a)
                                else
                                    t50847_tryr = nothing
                                    try
                                        t50849_lv = ((l50812_dest_pow))(l50842_l)
                                        l50850_lx = getfield((t50849_lv), 1)
                                        l50851_ln = getfield((t50849_lv), 2)
                                        t50852_tryr = nothing
                                        try
                                            t50854_lv = ((l50812_dest_pow))(l50843_r)
                                            l50855_rx = getfield((t50854_lv), 1)
                                            l50856_rn = getfield((t50854_lv), 2)
                                            l50857_th1 = INST(PCons((l50850_lx, l50802_x_tm), PCons((l50851_ln, l50789_p_tm), PCons((l50856_rn, l50790_q_tm), NIL))), l50740_pthm_29)
                                            t50858_ar = concl(l50857_th1)
                                            t50859_ar = rand(t50858_ar)
                                            t50860_lv = dest_comb(t50859_ar)
                                            l50861_tm1 = getfield((t50860_lv), 1)
                                            l50862_tm2 = getfield((t50860_lv), 2)
                                            t50863_ar = ((t50252_g))(l50862_tm2)
                                            t50864_ar = (((t5853_g))(l50861_tm1))(t50863_ar)
                                            t50852_tryr = TRANS(l50857_th1, t50864_ar)
                                        catch t50865_exn
                                            if !(t50865_exn isa MLException); rethrow(); end
                                            t50853_tryd = false
                                            if !t50853_tryd
                                                if ((t50865_exn) isa HolError)
                                                    l50866_th1 = INST(PCons((l50850_lx, l50802_x_tm), PCons((l50851_ln, l50790_q_tm), NIL)), l50738_pthm_31)
                                                    t50867_ar = concl(l50866_th1)
                                                    t50868_ar = rand(t50867_ar)
                                                    t50869_lv = dest_comb(t50868_ar)
                                                    l50870_tm1 = getfield((t50869_lv), 1)
                                                    l50871_tm2 = getfield((t50869_lv), 2)
                                                    t50872_ar = ((t50251_g))(l50871_tm2)
                                                    t50873_ar = (((t5853_g))(l50870_tm1))(t50872_ar)
                                                    t50852_tryr = TRANS(l50866_th1, t50873_ar)
                                                    t50853_tryd = true
                                                end
                                            end
                                            if !t50853_tryd; rethrow(); end
                                        end
                                        t50847_tryr = t50852_tryr
                                    catch t50874_exn
                                        if !(t50874_exn isa MLException); rethrow(); end
                                        t50848_tryd = false
                                        if !t50848_tryd
                                            if ((t50874_exn) isa HolError)
                                                t50875_tryr = nothing
                                                try
                                                    t50877_lv = ((l50812_dest_pow))(l50843_r)
                                                    l50878_rx = getfield((t50877_lv), 1)
                                                    l50879_rn = getfield((t50877_lv), 2)
                                                    l50880_th1 = INST(PCons((l50878_rx, l50802_x_tm), PCons((l50879_rn, l50790_q_tm), NIL)), l50739_pthm_30)
                                                    t50881_ar = concl(l50880_th1)
                                                    t50882_ar = rand(t50881_ar)
                                                    t50883_lv = dest_comb(t50882_ar)
                                                    l50884_tm1 = getfield((t50883_lv), 1)
                                                    l50885_tm2 = getfield((t50883_lv), 2)
                                                    t50886_ar = ((t50251_g))(l50885_tm2)
                                                    t50887_ar = (((t5853_g))(l50884_tm1))(t50886_ar)
                                                    t50875_tryr = TRANS(l50880_th1, t50887_ar)
                                                catch t50888_exn
                                                    if !(t50888_exn isa MLException); rethrow(); end
                                                    t50876_tryd = false
                                                    if !t50876_tryd
                                                        if ((t50888_exn) isa HolError)
                                                            t50875_tryr = INST(PCons((l50842_l, l50802_x_tm), NIL), l50737_pthm_32)
                                                            t50876_tryd = true
                                                        end
                                                    end
                                                    if !t50876_tryd; rethrow(); end
                                                end
                                                t50847_tryr = t50875_tryr
                                                t50848_tryd = true
                                            end
                                        end
                                        if !t50848_tryd; rethrow(); end
                                    end
                                    t50846_ifr = t50847_tryr
                                end
    return t50846_ifr
end
                            l50901_MONOMIAL_DEONE = (t50890_a) -> begin
    @nospecialize t50890_a
                                t50891_tryr = nothing
                                try
                                    t50893_ar = concl(t50890_a)
                                    t50894_ar = rand(t50893_ar)
                                    t50895_lv = ((l50806_dest_mul))(t50894_ar)
                                    l50896_l = getfield((t50895_lv), 1)
                                    l50897_r = getfield((t50895_lv), 2)
                                    t50898_ifr = nothing
                                    if (ml_eq(l50896_l, l50785_one_tm))
                                        t50899_ar = INST(PCons((l50897_r, l50802_x_tm), NIL), l50768_pthm_01)
                                        t50898_ifr = TRANS(t50890_a, t50899_ar)
                                    else
                                        t50898_ifr = t50890_a
                                    end
                                    t50891_tryr = t50898_ifr
                                catch t50900_exn
                                    if !(t50900_exn isa MLException); rethrow(); end
                                    t50892_tryd = false
                                    if !t50892_tryd
                                        if ((t50900_exn) isa HolError)
                                            t50891_tryr = t50890_a
                                            t50892_tryd = true
                                        end
                                    end
                                    if !t50892_tryd; rethrow(); end
                                end
    return t50891_tryr
end
                            t50902_cell = MLRef(nothing)
                            t50902_cell[] = (t50903_a) -> begin
    @nospecialize t50903_a
                                return (t50904_a) -> begin
    @nospecialize t50904_a
                                    return (t50905_a) -> begin
    @nospecialize t50905_a
                                        t50906_ar = is_comb(t50904_a)
                                        t50907_ifr = nothing
                                        if (ml_not(t50906_ar))
                                            t50907_ifr = REFL(t50903_a)
                                        else
                                            t50908_ifr = nothing
                                            if (((l50723_is_semiring_constant))(t50904_a))
                                                t50908_ifr = ((l50726_SEMIRING_POW_CONV))(t50903_a)
                                            else
                                                t50909_lv = dest_comb(t50904_a)
                                                l50910_lop = getfield((t50909_lv), 1)
                                                l50911_r = getfield((t50909_lv), 2)
                                                t50912_ar = is_comb(l50910_lop)
                                                t50913_ifr = nothing
                                                if (ml_not(t50912_ar))
                                                    t50913_ifr = REFL(t50903_a)
                                                else
                                                    t50914_lv = dest_comb(l50910_lop)
                                                    l50915_op = getfield((t50914_lv), 1)
                                                    l50916_l = getfield((t50914_lv), 2)
                                                    t50917_bl = ml_eq(l50915_op, l50780_pow_tm)
                                                    t50918_br = false
                                                    if t50917_bl
                                                        t50918_br = ((t43361_g))(l50911_r)
                                                    end
                                                    t50919_ifr = nothing
                                                    if (t50918_br)
                                                        l50920_th1 = INST(PCons((l50916_l, l50802_x_tm), PCons((l50911_r, l50789_p_tm), PCons((t50905_a, l50790_q_tm), NIL))), l50735_pthm_34)
                                                        t50921_ar = concl(l50920_th1)
                                                        t50922_ar = rand(t50921_ar)
                                                        t50923_lv = dest_comb(t50922_ar)
                                                        l50924_l = getfield((t50923_lv), 1)
                                                        l50925_r = getfield((t50923_lv), 2)
                                                        t50926_ar = ((t50253_g))(l50925_r)
                                                        t50927_ar = (((t5853_g))(l50924_l))(t50926_ar)
                                                        t50919_ifr = TRANS(l50920_th1, t50927_ar)
                                                    else
                                                        t50928_ifr = nothing
                                                        if (ml_eq(l50915_op, l50776_mul_tm))
                                                            l50929_th1 = INST(PCons((l50916_l, l50802_x_tm), PCons((l50911_r, l50803_y_tm), PCons((t50905_a, l50790_q_tm), NIL))), l50736_pthm_33)
                                                            t50930_ar = concl(l50929_th1)
                                                            t50931_ar = rand(t50930_ar)
                                                            t50932_lv = dest_comb(t50931_ar)
                                                            l50933_xy = getfield((t50932_lv), 1)
                                                            l50934_z = getfield((t50932_lv), 2)
                                                            t50935_lv = dest_comb(l50933_xy)
                                                            l50936_x = getfield((t50935_lv), 1)
                                                            l50937_y = getfield((t50935_lv), 2)
                                                            l50938_thl = ((((t50902_cell[]))(l50937_y))(l50916_l))(t50905_a)
                                                            l50939_thr = ((((t50902_cell[]))(l50934_z))(l50911_r))(t50905_a)
                                                            t50940_tp = (((t5853_g))(l50936_x))(l50938_thl)
                                                            t50941_ar = (t50940_tp, l50939_thr)
                                                            t50942_ar = MK_COMB(t50941_ar)
                                                            t50928_ifr = TRANS(l50929_th1, t50942_ar)
                                                        else
                                                            t50928_ifr = REFL(t50903_a)
                                                        end
                                                        t50919_ifr = t50928_ifr
                                                    end
                                                    t50913_ifr = t50919_ifr
                                                end
                                                t50908_ifr = t50913_ifr
                                            end
                                            t50907_ifr = t50908_ifr
                                        end
    return t50907_ifr
end
end
end
                            l50957_MONOMIAL_POW_CONV = (t50943_a) -> begin
    @nospecialize t50943_a
                                t50944_lv = dest_comb(t50943_a)
                                l50945_lop = getfield((t50944_lv), 1)
                                l50946_r = getfield((t50944_lv), 2)
                                t50947_lv = dest_comb(l50945_lop)
                                l50948_op = getfield((t50947_lv), 1)
                                l50949_l = getfield((t50947_lv), 2)
                                t50950_bl = ml_neq(l50948_op, l50780_pow_tm)
                                t50951_br = true
                                if !(t50950_bl)
                                    t50952_ar = ((t43361_g))(l50946_r)
                                    t50951_br = ml_not(t50952_ar)
                                end
                                t50953_ifr = nothing
                                if (t50951_br)
                                    t50953_ifr = ml_failwith("MONOMIAL_POW_CONV")
                                else
                                    t50954_ifr = nothing
                                    if (ml_eq(l50946_r, l50791_zeron_tm))
                                        t50954_ifr = INST(PCons((l50949_l, l50802_x_tm), NIL), l50734_pthm_35)
                                    else
                                        t50955_ifr = nothing
                                        if (ml_eq(l50946_r, l50792_onen_tm))
                                            t50955_ifr = INST(PCons((l50949_l, l50802_x_tm), NIL), l50733_pthm_36)
                                        else
                                            t50956_ar = ((((t50902_cell[]))(t50943_a))(l50949_l))(l50946_r)
                                            t50955_ifr = ((l50901_MONOMIAL_DEONE))(t50956_ar)
                                        end
                                        t50954_ifr = t50955_ifr
                                    end
                                    t50953_ifr = t50954_ifr
                                end
    return t50953_ifr
end
                            l50972_powvar = (t50958_a) -> begin
    @nospecialize t50958_a
                                t50959_ifr = nothing
                                if (((l50723_is_semiring_constant))(t50958_a))
                                    t50959_ifr = l50785_one_tm
                                else
                                    t50960_tryr = nothing
                                    try
                                        t50962_lv = dest_comb(t50958_a)
                                        l50963_lop = getfield((t50962_lv), 1)
                                        l50964_r = getfield((t50962_lv), 2)
                                        t50965_lv = dest_comb(l50963_lop)
                                        l50966_op = getfield((t50965_lv), 1)
                                        l50967_l = getfield((t50965_lv), 2)
                                        t50968_bl = ml_eq(l50966_op, l50780_pow_tm)
                                        t50969_br = false
                                        if t50968_bl
                                            t50969_br = ((t43361_g))(l50964_r)
                                        end
                                        t50970_ifr = nothing
                                        if (t50969_br)
                                            t50970_ifr = l50967_l
                                        else
                                            t50970_ifr = ml_failwith("")
                                        end
                                        t50960_tryr = t50970_ifr
                                    catch t50971_exn
                                        if !(t50971_exn isa MLException); rethrow(); end
                                        t50961_tryd = false
                                        if !t50961_tryd
                                            if ((t50971_exn) isa HolError)
                                                t50960_tryr = t50958_a
                                                t50961_tryd = true
                                            end
                                        end
                                        if !t50961_tryd; rethrow(); end
                                    end
                                    t50959_ifr = t50960_tryr
                                end
    return t50959_ifr
end
                            l50979_vorder = (t50973_a) -> begin
    @nospecialize t50973_a
                                return (t50974_a) -> begin
    @nospecialize t50974_a
                                    t50975_ifr = nothing
                                    if (ml_eq(t50973_a, t50974_a))
                                        t50975_ifr = 0
                                    else
                                        t50976_ifr = nothing
                                        if (ml_eq(t50973_a, l50785_one_tm))
                                            t50976_ifr = -1
                                        else
                                            t50977_ifr = nothing
                                            if (ml_eq(t50974_a, l50785_one_tm))
                                                t50977_ifr = 1
                                            else
                                                t50978_ifr = nothing
                                                if ((((t50839_a))(t50973_a))(t50974_a))
                                                    t50978_ifr = -1
                                                else
                                                    t50978_ifr = 1
                                                end
                                                t50977_ifr = t50978_ifr
                                            end
                                            t50976_ifr = t50977_ifr
                                        end
                                        t50975_ifr = t50976_ifr
                                    end
    return t50975_ifr
end
end
                            t50980_cell = MLRef(nothing)
                            t50980_cell[] = (t50981_a) -> begin
    @nospecialize t50981_a
                                return (t50982_a) -> begin
    @nospecialize t50982_a
                                    return (t50983_a) -> begin
    @nospecialize t50983_a
                                        t50984_tryr = nothing
                                        try
                                            t50986_lv = ((l50806_dest_mul))(t50982_a)
                                            l50987_lx = getfield((t50986_lv), 1)
                                            l50988_ly = getfield((t50986_lv), 2)
                                            l50989_vl = ((l50972_powvar))(l50987_lx)
                                            t50990_tryr = nothing
                                            try
                                                t50992_lv = ((l50806_dest_mul))(t50983_a)
                                                l50993_rx = getfield((t50992_lv), 1)
                                                l50994_ry = getfield((t50992_lv), 2)
                                                l50995_vr = ((l50972_powvar))(l50993_rx)
                                                l50996_ord = (((l50979_vorder))(l50989_vl))(l50995_vr)
                                                t50997_ifr = nothing
                                                if (ml_eq(l50996_ord, 0))
                                                    l50998_th1 = INST(PCons((l50987_lx, l50797_lx_tm), PCons((l50988_ly, l50798_ly_tm), PCons((l50993_rx, l50800_rx_tm), PCons((l50994_ry, l50801_ry_tm), NIL)))), l50754_pthm_15)
                                                    t50999_ar = concl(l50998_th1)
                                                    t51000_ar = rand(t50999_ar)
                                                    t51001_lv = dest_comb(t51000_ar)
                                                    l51002_tm1 = getfield((t51001_lv), 1)
                                                    l51003_tm2 = getfield((t51001_lv), 2)
                                                    t51004_lv = dest_comb(l51002_tm1)
                                                    l51005_tm3 = getfield((t51004_lv), 1)
                                                    l51006_tm4 = getfield((t51004_lv), 2)
                                                    t51007_ar = ((l50889_POWVAR_MUL_CONV))(l51006_tm4)
                                                    t51008_ar = (((t5853_g))(l51005_tm3))(t51007_ar)
                                                    l51009_th2 = t5860_g(t51008_ar, l51003_tm2)
                                                    l51010_th3 = TRANS(l50998_th1, l51009_th2)
                                                    t51011_ar = concl(l51010_th3)
                                                    t51012_ar = rand(t51011_ar)
                                                    t51013_lv = dest_comb(t51012_ar)
                                                    l51014_tm5 = getfield((t51013_lv), 1)
                                                    l51015_tm6 = getfield((t51013_lv), 2)
                                                    t51016_lv = dest_comb(l51015_tm6)
                                                    l51017_tm7 = getfield((t51016_lv), 1)
                                                    l51018_tm8 = getfield((t51016_lv), 2)
                                                    t51019_ar = rand(l51017_tm7)
                                                    l51020_th4 = ((((t50980_cell[]))(l51015_tm6))(t51019_ar))(l51018_tm8)
                                                    t51021_ar = (((t5853_g))(l51014_tm5))(l51020_th4)
                                                    t50997_ifr = TRANS(l51010_th3, t51021_ar)
                                                else
                                                    t51022_ifr = nothing
                                                    if (ml_lt(l50996_ord, 0))
                                                        t51022_ifr = l50753_pthm_16
                                                    else
                                                        t51022_ifr = l50752_pthm_17
                                                    end
                                                    l51023_th0 = t51022_ifr
                                                    l51024_th1 = INST(PCons((l50987_lx, l50797_lx_tm), PCons((l50988_ly, l50798_ly_tm), PCons((l50993_rx, l50800_rx_tm), PCons((l50994_ry, l50801_ry_tm), NIL)))), l51023_th0)
                                                    t51025_ar = concl(l51024_th1)
                                                    t51026_ar = rand(t51025_ar)
                                                    t51027_lv = dest_comb(t51026_ar)
                                                    l51028_tm1 = getfield((t51027_lv), 1)
                                                    l51029_tm2 = getfield((t51027_lv), 2)
                                                    t51030_lv = dest_comb(l51029_tm2)
                                                    l51031_tm3 = getfield((t51030_lv), 1)
                                                    l51032_tm4 = getfield((t51030_lv), 2)
                                                    t51033_ar = rand(l51031_tm3)
                                                    t51034_ar = ((((t50980_cell[]))(l51029_tm2))(t51033_ar))(l51032_tm4)
                                                    t51035_ar = (((t5853_g))(l51028_tm1))(t51034_ar)
                                                    t50997_ifr = TRANS(l51024_th1, t51035_ar)
                                                end
                                                t50990_tryr = t50997_ifr
                                            catch t51036_exn
                                                if !(t51036_exn isa MLException); rethrow(); end
                                                t50991_tryd = false
                                                if !t50991_tryd
                                                    if ((t51036_exn) isa HolError)
                                                        l51037_vr = ((l50972_powvar))(t50983_a)
                                                        l51038_ord = (((l50979_vorder))(l50989_vl))(l51037_vr)
                                                        t51039_ifr = nothing
                                                        if (ml_eq(l51038_ord, 0))
                                                            l51040_th1 = INST(PCons((l50987_lx, l50797_lx_tm), PCons((l50988_ly, l50798_ly_tm), PCons((t50983_a, l50800_rx_tm), NIL))), l50751_pthm_18)
                                                            t51041_ar = concl(l51040_th1)
                                                            t51042_ar = rand(t51041_ar)
                                                            t51043_lv = dest_comb(t51042_ar)
                                                            l51044_tm1 = getfield((t51043_lv), 1)
                                                            l51045_tm2 = getfield((t51043_lv), 2)
                                                            t51046_lv = dest_comb(l51044_tm1)
                                                            l51047_tm3 = getfield((t51046_lv), 1)
                                                            l51048_tm4 = getfield((t51046_lv), 2)
                                                            t51049_ar = ((l50889_POWVAR_MUL_CONV))(l51048_tm4)
                                                            t51050_ar = (((t5853_g))(l51047_tm3))(t51049_ar)
                                                            l51051_th2 = t5860_g(t51050_ar, l51045_tm2)
                                                            t51039_ifr = TRANS(l51040_th1, l51051_th2)
                                                        else
                                                            t51052_ifr = nothing
                                                            if (ml_lt(l51038_ord, 0))
                                                                l51053_th1 = INST(PCons((l50987_lx, l50797_lx_tm), PCons((l50988_ly, l50798_ly_tm), PCons((t50983_a, l50800_rx_tm), NIL))), l50750_pthm_19)
                                                                t51054_ar = concl(l51053_th1)
                                                                t51055_ar = rand(t51054_ar)
                                                                t51056_lv = dest_comb(t51055_ar)
                                                                l51057_tm1 = getfield((t51056_lv), 1)
                                                                l51058_tm2 = getfield((t51056_lv), 2)
                                                                t51059_lv = dest_comb(l51058_tm2)
                                                                l51060_tm3 = getfield((t51059_lv), 1)
                                                                l51061_tm4 = getfield((t51059_lv), 2)
                                                                t51062_ar = rand(l51060_tm3)
                                                                t51063_ar = ((((t50980_cell[]))(l51058_tm2))(t51062_ar))(l51061_tm4)
                                                                t51064_ar = (((t5853_g))(l51057_tm1))(t51063_ar)
                                                                t51052_ifr = TRANS(l51053_th1, t51064_ar)
                                                            else
                                                                t51052_ifr = INST(PCons((t50982_a, l50797_lx_tm), PCons((t50983_a, l50800_rx_tm), NIL)), l50749_pthm_20)
                                                            end
                                                            t51039_ifr = t51052_ifr
                                                        end
                                                        t50990_tryr = t51039_ifr
                                                        t50991_tryd = true
                                                    end
                                                end
                                                if !t50991_tryd; rethrow(); end
                                            end
                                            t50984_tryr = t50990_tryr
                                        catch t51065_exn
                                            if !(t51065_exn isa MLException); rethrow(); end
                                            t50985_tryd = false
                                            if !t50985_tryd
                                                if ((t51065_exn) isa HolError)
                                                    l51066_vl = ((l50972_powvar))(t50982_a)
                                                    t51067_tryr = nothing
                                                    try
                                                        t51069_lv = ((l50806_dest_mul))(t50983_a)
                                                        l51070_rx = getfield((t51069_lv), 1)
                                                        l51071_ry = getfield((t51069_lv), 2)
                                                        l51072_vr = ((l50972_powvar))(l51070_rx)
                                                        l51073_ord = (((l50979_vorder))(l51066_vl))(l51072_vr)
                                                        t51074_ifr = nothing
                                                        if (ml_eq(l51073_ord, 0))
                                                            l51075_th1 = INST(PCons((t50982_a, l50797_lx_tm), PCons((l51070_rx, l50800_rx_tm), PCons((l51071_ry, l50801_ry_tm), NIL))), l50748_pthm_21)
                                                            t51076_ar = concl(l51075_th1)
                                                            t51077_ar = rand(t51076_ar)
                                                            t51078_lv = dest_comb(t51077_ar)
                                                            l51079_tm1 = getfield((t51078_lv), 1)
                                                            l51080_tm2 = getfield((t51078_lv), 2)
                                                            t51081_lv = dest_comb(l51079_tm1)
                                                            l51082_tm3 = getfield((t51081_lv), 1)
                                                            l51083_tm4 = getfield((t51081_lv), 2)
                                                            t51084_ar = ((l50889_POWVAR_MUL_CONV))(l51083_tm4)
                                                            t51085_ar = (((t5853_g))(l51082_tm3))(t51084_ar)
                                                            t51086_ar = t5860_g(t51085_ar, l51080_tm2)
                                                            t51074_ifr = TRANS(l51075_th1, t51086_ar)
                                                        else
                                                            t51087_ifr = nothing
                                                            if (ml_gt(l51073_ord, 0))
                                                                l51088_th1 = INST(PCons((t50982_a, l50797_lx_tm), PCons((l51070_rx, l50800_rx_tm), PCons((l51071_ry, l50801_ry_tm), NIL))), l50747_pthm_22)
                                                                t51089_ar = concl(l51088_th1)
                                                                t51090_ar = rand(t51089_ar)
                                                                t51091_lv = dest_comb(t51090_ar)
                                                                l51092_tm1 = getfield((t51091_lv), 1)
                                                                l51093_tm2 = getfield((t51091_lv), 2)
                                                                t51094_lv = dest_comb(l51093_tm2)
                                                                l51095_tm3 = getfield((t51094_lv), 1)
                                                                l51096_tm4 = getfield((t51094_lv), 2)
                                                                t51097_ar = rand(l51095_tm3)
                                                                t51098_ar = ((((t50980_cell[]))(l51093_tm2))(t51097_ar))(l51096_tm4)
                                                                t51099_ar = (((t5853_g))(l51092_tm1))(t51098_ar)
                                                                t51087_ifr = TRANS(l51088_th1, t51099_ar)
                                                            else
                                                                t51087_ifr = REFL(t50981_a)
                                                            end
                                                            t51074_ifr = t51087_ifr
                                                        end
                                                        t51067_tryr = t51074_ifr
                                                    catch t51100_exn
                                                        if !(t51100_exn isa MLException); rethrow(); end
                                                        t51068_tryd = false
                                                        if !t51068_tryd
                                                            if ((t51100_exn) isa HolError)
                                                                l51101_vr = ((l50972_powvar))(t50983_a)
                                                                l51102_ord = (((l50979_vorder))(l51066_vl))(l51101_vr)
                                                                t51103_ifr = nothing
                                                                if (ml_eq(l51102_ord, 0))
                                                                    t51103_ifr = ((l50889_POWVAR_MUL_CONV))(t50981_a)
                                                                else
                                                                    t51104_ifr = nothing
                                                                    if (ml_gt(l51102_ord, 0))
                                                                        t51104_ifr = INST(PCons((t50982_a, l50797_lx_tm), PCons((t50983_a, l50800_rx_tm), NIL)), l50749_pthm_20)
                                                                    else
                                                                        t51104_ifr = REFL(t50981_a)
                                                                    end
                                                                    t51103_ifr = t51104_ifr
                                                                end
                                                                t51067_tryr = t51103_ifr
                                                                t51068_tryd = true
                                                            end
                                                        end
                                                        if !t51068_tryd; rethrow(); end
                                                    end
                                                    t50984_tryr = t51067_tryr
                                                    t50985_tryd = true
                                                end
                                            end
                                            if !t50985_tryd; rethrow(); end
                                        end
    return t50984_tryr
end
end
end
                            l51110_MONOMIAL_MUL_CONV = (t51105_a) -> begin
    @nospecialize t51105_a
                                t51106_lv = ((l50806_dest_mul))(t51105_a)
                                l51107_l = getfield((t51106_lv), 1)
                                l51108_r = getfield((t51106_lv), 2)
                                t51109_ar = ((((t50980_cell[]))(t51105_a))(l51107_l))(l51108_r)
    return ((l50901_MONOMIAL_DEONE))(t51109_ar)
end
                            t51111_cell = MLRef(nothing)
                            t51111_cell[] = (t51112_a) -> begin
    @nospecialize t51112_a
                                t51113_lv = ((l50806_dest_mul))(t51112_a)
                                l51114_l = getfield((t51113_lv), 1)
                                l51115_r = getfield((t51113_lv), 2)
                                t51116_tryr = nothing
                                try
                                    t51118_lv = ((l50805_dest_add))(l51115_r)
                                    l51119_y = getfield((t51118_lv), 1)
                                    l51120_z = getfield((t51118_lv), 2)
                                    l51121_th1 = INST(PCons((l51114_l, l50802_x_tm), PCons((l51119_y, l50803_y_tm), PCons((l51120_z, l50804_z_tm), NIL))), l50732_pthm_37)
                                    t51122_ar = concl(l51121_th1)
                                    t51123_ar = rand(t51122_ar)
                                    t51124_lv = dest_comb(t51123_ar)
                                    l51125_tm1 = getfield((t51124_lv), 1)
                                    l51126_tm2 = getfield((t51124_lv), 2)
                                    t51127_lv = dest_comb(l51125_tm1)
                                    l51128_tm3 = getfield((t51127_lv), 1)
                                    l51129_tm4 = getfield((t51127_lv), 2)
                                    t51130_tp = ((t51111_cell[]))(l51126_tm2)
                                    t51131_ar = ((l51110_MONOMIAL_MUL_CONV))(l51129_tm4)
                                    t51132_tp = (((t5853_g))(l51128_tm3))(t51131_ar)
                                    t51133_ar = (t51132_tp, t51130_tp)
                                    l51134_th2 = MK_COMB(t51133_ar)
                                    t51116_tryr = TRANS(l51121_th1, l51134_th2)
                                catch t51135_exn
                                    if !(t51135_exn isa MLException); rethrow(); end
                                    t51117_tryd = false
                                    if !t51117_tryd
                                        if ((t51135_exn) isa HolError)
                                            t51116_tryr = ((l51110_MONOMIAL_MUL_CONV))(t51112_a)
                                            t51117_tryd = true
                                        end
                                    end
                                    if !t51117_tryd; rethrow(); end
                                end
    return t51116_tryr
end
                            l51136_POLYNOMIAL_MONOMIAL_MUL_CONV = t51111_cell[]
                            l51192_MONOMIAL_ADD_CONV = (t51137_a) -> begin
    @nospecialize t51137_a
                                t51138_lv = ((l50805_dest_add))(t51137_a)
                                l51139_l = getfield((t51138_lv), 1)
                                l51140_r = getfield((t51138_lv), 2)
                                t51141_bl = ((l50723_is_semiring_constant))(l51139_l)
                                t51142_br = false
                                if t51141_bl
                                    t51142_br = ((l50723_is_semiring_constant))(l51140_r)
                                end
                                t51143_ifr = nothing
                                if (t51142_br)
                                    t51143_ifr = ((l50724_SEMIRING_ADD_CONV))(t51137_a)
                                else
                                    t51144_bl = ((l50814_is_mul))(l51139_l)
                                    t51145_br = false
                                    if t51144_bl
                                        t51146_ar = ((t5817_g))(l51139_l)
                                        t51145_br = ((l50723_is_semiring_constant))(t51146_ar)
                                    end
                                    t51147_ifr = nothing
                                    if (t51145_br)
                                        t51148_bl = ((l50814_is_mul))(l51140_r)
                                        t51149_br = false
                                        if t51148_bl
                                            t51150_ar = ((t5817_g))(l51140_r)
                                            t51149_br = ((l50723_is_semiring_constant))(t51150_ar)
                                        end
                                        t51151_ifr = nothing
                                        if (t51149_br)
                                            t51152_tp = rand(l51140_r)
                                            t51153_c = (t51152_tp, l50799_m_tm)
                                            t51154_c = PCons(t51153_c, NIL)
                                            t51155_tp = ((t5817_g))(l51140_r)
                                            t51156_c = (t51155_tp, l50794_b_tm)
                                            t51157_c = PCons(t51156_c, t51154_c)
                                            t51158_tp = ((t5817_g))(l51139_l)
                                            t51159_c = (t51158_tp, l50793_a_tm)
                                            t51160_ar = PCons(t51159_c, t51157_c)
                                            t51151_ifr = INST(t51160_ar, l50767_pthm_02)
                                        else
                                            t51161_tp = ((t5817_g))(l51139_l)
                                            t51162_c = (t51161_tp, l50793_a_tm)
                                            t51163_ar = PCons(t51162_c, PCons((l51140_r, l50799_m_tm), NIL))
                                            t51151_ifr = INST(t51163_ar, l50766_pthm_03)
                                        end
                                        t51147_ifr = t51151_ifr
                                    else
                                        t51164_bl = ((l50814_is_mul))(l51140_r)
                                        t51165_br = false
                                        if t51164_bl
                                            t51166_ar = ((t5817_g))(l51140_r)
                                            t51165_br = ((l50723_is_semiring_constant))(t51166_ar)
                                        end
                                        t51167_ifr = nothing
                                        if (t51165_br)
                                            t51168_tp = ((t5817_g))(l51140_r)
                                            t51169_c = (t51168_tp, l50793_a_tm)
                                            t51170_ar = PCons(t51169_c, PCons((l51139_l, l50799_m_tm), NIL))
                                            t51167_ifr = INST(t51170_ar, l50765_pthm_04)
                                        else
                                            t51167_ifr = INST(PCons((l51140_r, l50799_m_tm), NIL), l50764_pthm_05)
                                        end
                                        t51147_ifr = t51167_ifr
                                    end
                                    l51171_th1 = t51147_ifr
                                    t51172_ar = concl(l51171_th1)
                                    t51173_ar = rand(t51172_ar)
                                    t51174_lv = dest_comb(t51173_ar)
                                    l51175_tm1 = getfield((t51174_lv), 1)
                                    l51176_tm2 = getfield((t51174_lv), 2)
                                    t51177_lv = dest_comb(l51175_tm1)
                                    l51178_tm3 = getfield((t51177_lv), 1)
                                    l51179_tm4 = getfield((t51177_lv), 2)
                                    t51180_ar = ((l50724_SEMIRING_ADD_CONV))(l51179_tm4)
                                    l51181_th2 = (((t5853_g))(l51178_tm3))(t51180_ar)
                                    t51182_ar = t5860_g(l51181_th2, l51176_tm2)
                                    l51183_th3 = TRANS(l51171_th1, t51182_ar)
                                    t51184_ar = concl(l51183_th3)
                                    l51185_tm5 = rand(t51184_ar)
                                    t51186_ar = ((t5817_g))(l51185_tm5)
                                    t51187_ifr = nothing
                                    if (ml_eq(t51186_ar, l50782_zero_tm))
                                        t51188_tp = rand(l51185_tm5)
                                        t51189_c = (t51188_tp, l50799_m_tm)
                                        t51190_ar = PCons(t51189_c, NIL)
                                        t51191_ar = INST(t51190_ar, l50763_pthm_06)
                                        t51187_ifr = TRANS(l51183_th3, t51191_ar)
                                    else
                                        t51187_ifr = ((l50901_MONOMIAL_DEONE))(l51183_th3)
                                    end
                                    t51143_ifr = t51187_ifr
                                end
    return t51143_ifr
end
                            l51197_powervars = (t51193_a) -> begin
    @nospecialize t51193_a
                                l51194_ptms = (((t548_g))(l50806_dest_mul))(t51193_a)
                                t51195_ar = t325_g(l51194_ptms)
                                t51196_ifr = nothing
                                if (((l50723_is_semiring_constant))(t51195_ar))
                                    t51196_ifr = t332_g(l51194_ptms)
                                else
                                    t51196_ifr = l51194_ptms
                                end
    return t51196_ifr
end
                            l51208_dest_varpow = (t51198_a) -> begin
    @nospecialize t51198_a
                                t51199_tryr = nothing
                                try
                                    t51201_lv = ((l50812_dest_pow))(t51198_a)
                                    l51202_x = getfield((t51201_lv), 1)
                                    l51203_n = getfield((t51201_lv), 2)
                                    t51204_tp = ((t2188_g))(l51203_n)
                                    t51199_tryr = (l51202_x, t51204_tp)
                                catch t51205_exn
                                    if !(t51205_exn isa MLException); rethrow(); end
                                    t51200_tryd = false
                                    if !t51200_tryd
                                        if ((t51205_exn) isa HolError)
                                            t51206_ifr = nothing
                                            if (((l50723_is_semiring_constant))(t51198_a))
                                                t51206_ifr = t948_g
                                            else
                                                t51206_ifr = t949_g
                                            end
                                            t51207_tp = t51206_ifr
                                            t51199_tryr = (t51198_a, t51207_tp)
                                            t51200_tryd = true
                                        end
                                    end
                                    if !t51200_tryd; rethrow(); end
                                end
    return t51199_tryr
end
                            t51209_cell = MLRef(nothing)
                            t51209_cell[] = (t51210_a) -> begin
    @nospecialize t51210_a
                                return (t51211_a) -> begin
    @nospecialize t51211_a
                                    t51212_scrut = (t51210_a, t51211_a)
                                    t51213_m = nothing
                                    t51214_md = false
                                    if !t51214_md
                                        if (((getfield((t51212_scrut), 1)) isa PNil) && ((getfield((t51212_scrut), 2)) isa PNil))
                                            t51213_m = 0
                                            t51214_md = true
                                        end
                                    end
                                    if !t51214_md
                                        l51215_vps = nothing
                                        if ((getfield((t51212_scrut), 2)) isa PNil)
                                            l51215_vps = getfield((t51212_scrut), 1)
                                            t51213_m = -1
                                            t51214_md = true
                                        end
                                    end
                                    if !t51214_md
                                        l51216_vps = nothing
                                        if ((getfield((t51212_scrut), 1)) isa PNil)
                                            l51216_vps = getfield((t51212_scrut), 2)
                                            t51213_m = 1
                                            t51214_md = true
                                        end
                                    end
                                    if !t51214_md
                                        l51218_x1 = nothing
                                        l51219_n1 = nothing
                                        l51217_vs1 = nothing
                                        l51221_x2 = nothing
                                        l51222_n2 = nothing
                                        l51220_vs2 = nothing
                                        if (((getfield((t51212_scrut), 1)) isa PCons) && ((getfield((t51212_scrut), 2)) isa PCons))
                                            l51218_x1 = getfield((getfield((getfield((t51212_scrut), 1)), :head)), 1)
                                            l51219_n1 = getfield((getfield((getfield((t51212_scrut), 1)), :head)), 2)
                                            l51217_vs1 = getfield((getfield((t51212_scrut), 1)), :tail)
                                            l51221_x2 = getfield((getfield((getfield((t51212_scrut), 2)), :head)), 1)
                                            l51222_n2 = getfield((getfield((getfield((t51212_scrut), 2)), :head)), 2)
                                            l51220_vs2 = getfield((getfield((t51212_scrut), 2)), :tail)
                                            t51223_ifr = nothing
                                            if ((((t50839_a))(l51218_x1))(l51221_x2))
                                                t51223_ifr = 1
                                            else
                                                t51224_ifr = nothing
                                                if ((((t50839_a))(l51221_x2))(l51218_x1))
                                                    t51224_ifr = -1
                                                else
                                                    t51225_ifr = nothing
                                                    if (bn_lt_slash(l51219_n1, l51222_n2))
                                                        t51225_ifr = -1
                                                    else
                                                        t51226_ifr = nothing
                                                        if (bn_lt_slash(l51222_n2, l51219_n1))
                                                            t51226_ifr = 1
                                                        else
                                                            t51226_ifr = (((t51209_cell[]))(l51217_vs1))(l51220_vs2)
                                                        end
                                                        t51225_ifr = t51226_ifr
                                                    end
                                                    t51224_ifr = t51225_ifr
                                                end
                                                t51223_ifr = t51224_ifr
                                            end
                                            t51213_m = t51223_ifr
                                            t51214_md = true
                                        end
                                    end
                                    if !t51214_md
                                        throw(Match_failure("normalizer.ml", 353, 8))
                                    end
    return t51213_m
end
end
                            l51239_morder = (t51227_a) -> begin
    @nospecialize t51227_a
                                return (t51228_a) -> begin
    @nospecialize t51228_a
                                    t51229_ar = ((l51197_powervars))(t51227_a)
                                    l51230_vdegs1 = (((t339_g))(l51208_dest_varpow))(t51229_ar)
                                    t51231_ar = ((l51197_powervars))(t51228_a)
                                    l51232_vdegs2 = (((t339_g))(l51208_dest_varpow))(t51231_ar)
                                    t51233_ar = (((t301_g))(ml_curried(bn_add_slash, 2)))(ml_snd)
                                    l51234_deg1 = t450_g(t51233_ar, l51230_vdegs1, t948_g)
                                    t51235_ar = (((t301_g))(ml_curried(bn_add_slash, 2)))(ml_snd)
                                    l51236_deg2 = t450_g(t51235_ar, l51232_vdegs2, t948_g)
                                    t51237_ifr = nothing
                                    if (bn_lt_slash(l51234_deg1, l51236_deg2))
                                        t51237_ifr = -1
                                    else
                                        t51238_ifr = nothing
                                        if (bn_gt_slash(l51234_deg1, l51236_deg2))
                                            t51238_ifr = 1
                                        else
                                            t51238_ifr = (((t51209_cell[]))(l51230_vdegs1))(l51232_vdegs2)
                                        end
                                        t51237_ifr = t51238_ifr
                                    end
    return t51237_ifr
end
end
                            l51253_DEZERO_RULE = (t51240_a) -> begin
    @nospecialize t51240_a
                                t51241_ar = concl(t51240_a)
                                l51242_tm = rand(t51241_ar)
                                t51243_ar = ((l50813_is_add))(l51242_tm)
                                t51244_ifr = nothing
                                if (ml_not(t51243_ar))
                                    t51244_ifr = t51240_a
                                else
                                    t51245_lv = dest_comb(l51242_tm)
                                    l51246_lop = getfield((t51245_lv), 1)
                                    l51247_r = getfield((t51245_lv), 2)
                                    l51248_l = rand(l51246_lop)
                                    t51249_ifr = nothing
                                    if (ml_eq(l51248_l, l50782_zero_tm))
                                        t51250_ar = INST(PCons((l51247_r, l50793_a_tm), NIL), l50762_pthm_07)
                                        t51249_ifr = TRANS(t51240_a, t51250_ar)
                                    else
                                        t51251_ifr = nothing
                                        if (ml_eq(l51247_r, l50782_zero_tm))
                                            t51252_ar = INST(PCons((l51248_l, l50793_a_tm), NIL), l50761_pthm_08)
                                            t51251_ifr = TRANS(t51240_a, t51252_ar)
                                        else
                                            t51251_ifr = t51240_a
                                        end
                                        t51249_ifr = t51251_ifr
                                    end
                                    t51244_ifr = t51249_ifr
                                end
    return t51244_ifr
end
                            t51254_cell = MLRef(nothing)
                            t51254_cell[] = (t51255_a) -> begin
    @nospecialize t51255_a
                                t51256_lv = ((l50805_dest_add))(t51255_a)
                                l51257_l = getfield((t51256_lv), 1)
                                l51258_r = getfield((t51256_lv), 2)
                                t51259_ifr = nothing
                                if (ml_eq(l51257_l, l50782_zero_tm))
                                    t51259_ifr = INST(PCons((l51258_r, l50793_a_tm), NIL), l50762_pthm_07)
                                else
                                    t51260_ifr = nothing
                                    if (ml_eq(l51258_r, l50782_zero_tm))
                                        t51260_ifr = INST(PCons((l51257_l, l50793_a_tm), NIL), l50761_pthm_08)
                                    else
                                        t51261_ifr = nothing
                                        if (((l50813_is_add))(l51257_l))
                                            t51262_lv = ((l50805_dest_add))(l51257_l)
                                            l51263_a = getfield((t51262_lv), 1)
                                            l51264_b = getfield((t51262_lv), 2)
                                            t51265_ifr = nothing
                                            if (((l50813_is_add))(l51258_r))
                                                t51266_lv = ((l50805_dest_add))(l51258_r)
                                                l51267_c = getfield((t51266_lv), 1)
                                                l51268_d = getfield((t51266_lv), 2)
                                                l51269_ord = (((l51239_morder))(l51263_a))(l51267_c)
                                                t51270_ifr = nothing
                                                if (ml_eq(l51269_ord, 0))
                                                    l51271_th1 = INST(PCons((l51263_a, l50793_a_tm), PCons((l51264_b, l50794_b_tm), PCons((l51267_c, l50795_c_tm), PCons((l51268_d, l50796_d_tm), NIL)))), l50746_pthm_23)
                                                    t51272_ar = concl(l51271_th1)
                                                    t51273_ar = rand(t51272_ar)
                                                    t51274_lv = dest_comb(t51273_ar)
                                                    l51275_tm1 = getfield((t51274_lv), 1)
                                                    l51276_tm2 = getfield((t51274_lv), 2)
                                                    t51277_lv = dest_comb(l51275_tm1)
                                                    l51278_tm3 = getfield((t51277_lv), 1)
                                                    l51279_tm4 = getfield((t51277_lv), 2)
                                                    t51280_ar = ((l51192_MONOMIAL_ADD_CONV))(l51279_tm4)
                                                    l51281_th2 = (((t5853_g))(l51278_tm3))(t51280_ar)
                                                    t51282_tp = ((t51254_cell[]))(l51276_tm2)
                                                    t51283_ar = (l51281_th2, t51282_tp)
                                                    t51284_ar = MK_COMB(t51283_ar)
                                                    t51285_ar = TRANS(l51271_th1, t51284_ar)
                                                    t51270_ifr = ((l51253_DEZERO_RULE))(t51285_ar)
                                                else
                                                    t51286_ifr = nothing
                                                    if (ml_gt(l51269_ord, 0))
                                                        t51286_ifr = INST(PCons((l51263_a, l50793_a_tm), PCons((l51264_b, l50794_b_tm), PCons((l51258_r, l50795_c_tm), NIL))), l50745_pthm_24)
                                                    else
                                                        t51286_ifr = INST(PCons((l51257_l, l50793_a_tm), PCons((l51267_c, l50795_c_tm), PCons((l51268_d, l50796_d_tm), NIL))), l50744_pthm_25)
                                                    end
                                                    l51287_th1 = t51286_ifr
                                                    t51288_ar = concl(l51287_th1)
                                                    t51289_ar = rand(t51288_ar)
                                                    t51290_lv = dest_comb(t51289_ar)
                                                    l51291_tm1 = getfield((t51290_lv), 1)
                                                    l51292_tm2 = getfield((t51290_lv), 2)
                                                    t51293_ar = ((t51254_cell[]))(l51292_tm2)
                                                    t51294_ar = (((t5853_g))(l51291_tm1))(t51293_ar)
                                                    t51295_ar = TRANS(l51287_th1, t51294_ar)
                                                    t51270_ifr = ((l51253_DEZERO_RULE))(t51295_ar)
                                                end
                                                t51265_ifr = t51270_ifr
                                            else
                                                l51296_ord = (((l51239_morder))(l51263_a))(l51258_r)
                                                t51297_ifr = nothing
                                                if (ml_eq(l51296_ord, 0))
                                                    l51298_th1 = INST(PCons((l51263_a, l50793_a_tm), PCons((l51264_b, l50794_b_tm), PCons((l51258_r, l50795_c_tm), NIL))), l50743_pthm_26)
                                                    t51299_ar = concl(l51298_th1)
                                                    t51300_ar = rand(t51299_ar)
                                                    t51301_lv = dest_comb(t51300_ar)
                                                    l51302_tm1 = getfield((t51301_lv), 1)
                                                    l51303_tm2 = getfield((t51301_lv), 2)
                                                    t51304_lv = dest_comb(l51302_tm1)
                                                    l51305_tm3 = getfield((t51304_lv), 1)
                                                    l51306_tm4 = getfield((t51304_lv), 2)
                                                    t51307_ar = ((l51192_MONOMIAL_ADD_CONV))(l51306_tm4)
                                                    t51308_ar = (((t5853_g))(l51305_tm3))(t51307_ar)
                                                    l51309_th2 = t5860_g(t51308_ar, l51303_tm2)
                                                    t51310_ar = TRANS(l51298_th1, l51309_th2)
                                                    t51297_ifr = ((l51253_DEZERO_RULE))(t51310_ar)
                                                else
                                                    t51311_ifr = nothing
                                                    if (ml_gt(l51296_ord, 0))
                                                        l51312_th1 = INST(PCons((l51263_a, l50793_a_tm), PCons((l51264_b, l50794_b_tm), PCons((l51258_r, l50795_c_tm), NIL))), l50745_pthm_24)
                                                        t51313_ar = concl(l51312_th1)
                                                        t51314_ar = rand(t51313_ar)
                                                        t51315_lv = dest_comb(t51314_ar)
                                                        l51316_tm1 = getfield((t51315_lv), 1)
                                                        l51317_tm2 = getfield((t51315_lv), 2)
                                                        t51318_ar = ((t51254_cell[]))(l51317_tm2)
                                                        t51319_ar = (((t5853_g))(l51316_tm1))(t51318_ar)
                                                        t51320_ar = TRANS(l51312_th1, t51319_ar)
                                                        t51311_ifr = ((l51253_DEZERO_RULE))(t51320_ar)
                                                    else
                                                        t51321_ar = INST(PCons((l51257_l, l50793_a_tm), PCons((l51258_r, l50795_c_tm), NIL)), l50742_pthm_27)
                                                        t51311_ifr = ((l51253_DEZERO_RULE))(t51321_ar)
                                                    end
                                                    t51297_ifr = t51311_ifr
                                                end
                                                t51265_ifr = t51297_ifr
                                            end
                                            t51261_ifr = t51265_ifr
                                        else
                                            t51322_ifr = nothing
                                            if (((l50813_is_add))(l51258_r))
                                                t51323_lv = ((l50805_dest_add))(l51258_r)
                                                l51324_c = getfield((t51323_lv), 1)
                                                l51325_d = getfield((t51323_lv), 2)
                                                l51326_ord = (((l51239_morder))(l51257_l))(l51324_c)
                                                t51327_ifr = nothing
                                                if (ml_eq(l51326_ord, 0))
                                                    l51328_th1 = INST(PCons((l51257_l, l50793_a_tm), PCons((l51324_c, l50795_c_tm), PCons((l51325_d, l50796_d_tm), NIL))), l50741_pthm_28)
                                                    t51329_ar = concl(l51328_th1)
                                                    t51330_ar = rand(t51329_ar)
                                                    t51331_lv = dest_comb(t51330_ar)
                                                    l51332_tm1 = getfield((t51331_lv), 1)
                                                    l51333_tm2 = getfield((t51331_lv), 2)
                                                    t51334_lv = dest_comb(l51332_tm1)
                                                    l51335_tm3 = getfield((t51334_lv), 1)
                                                    l51336_tm4 = getfield((t51334_lv), 2)
                                                    t51337_ar = ((l51192_MONOMIAL_ADD_CONV))(l51336_tm4)
                                                    t51338_ar = (((t5853_g))(l51335_tm3))(t51337_ar)
                                                    l51339_th2 = t5860_g(t51338_ar, l51333_tm2)
                                                    t51340_ar = TRANS(l51328_th1, l51339_th2)
                                                    t51327_ifr = ((l51253_DEZERO_RULE))(t51340_ar)
                                                else
                                                    t51341_ifr = nothing
                                                    if (ml_gt(l51326_ord, 0))
                                                        t51341_ifr = REFL(t51255_a)
                                                    else
                                                        l51342_th1 = INST(PCons((l51257_l, l50793_a_tm), PCons((l51324_c, l50795_c_tm), PCons((l51325_d, l50796_d_tm), NIL))), l50744_pthm_25)
                                                        t51343_ar = concl(l51342_th1)
                                                        t51344_ar = rand(t51343_ar)
                                                        t51345_lv = dest_comb(t51344_ar)
                                                        l51346_tm1 = getfield((t51345_lv), 1)
                                                        l51347_tm2 = getfield((t51345_lv), 2)
                                                        t51348_ar = ((t51254_cell[]))(l51347_tm2)
                                                        t51349_ar = (((t5853_g))(l51346_tm1))(t51348_ar)
                                                        t51350_ar = TRANS(l51342_th1, t51349_ar)
                                                        t51341_ifr = ((l51253_DEZERO_RULE))(t51350_ar)
                                                    end
                                                    t51327_ifr = t51341_ifr
                                                end
                                                t51322_ifr = t51327_ifr
                                            else
                                                l51351_ord = (((l51239_morder))(l51257_l))(l51258_r)
                                                t51352_ifr = nothing
                                                if (ml_eq(l51351_ord, 0))
                                                    t51352_ifr = ((l51192_MONOMIAL_ADD_CONV))(t51255_a)
                                                else
                                                    t51353_ifr = nothing
                                                    if (ml_gt(l51351_ord, 0))
                                                        t51354_ar = REFL(t51255_a)
                                                        t51353_ifr = ((l51253_DEZERO_RULE))(t51354_ar)
                                                    else
                                                        t51355_ar = INST(PCons((l51257_l, l50793_a_tm), PCons((l51258_r, l50795_c_tm), NIL)), l50742_pthm_27)
                                                        t51353_ifr = ((l51253_DEZERO_RULE))(t51355_ar)
                                                    end
                                                    t51352_ifr = t51353_ifr
                                                end
                                                t51322_ifr = t51352_ifr
                                            end
                                            t51261_ifr = t51322_ifr
                                        end
                                        t51260_ifr = t51261_ifr
                                    end
                                    t51259_ifr = t51260_ifr
                                end
    return t51259_ifr
end
                            l51356_POLYNOMIAL_ADD_CONV = t51254_cell[]
                            t51357_cell = MLRef(nothing)
                            t51357_cell[] = (t51358_a) -> begin
    @nospecialize t51358_a
                                t51359_lv = ((l50806_dest_mul))(t51358_a)
                                l51360_l = getfield((t51359_lv), 1)
                                l51361_r = getfield((t51359_lv), 2)
                                t51362_ar = ((l50813_is_add))(l51360_l)
                                t51363_ifr = nothing
                                if (ml_not(t51362_ar))
                                    t51363_ifr = ((l51136_POLYNOMIAL_MONOMIAL_MUL_CONV))(t51358_a)
                                else
                                    t51364_ar = ((l50813_is_add))(l51361_r)
                                    t51365_ifr = nothing
                                    if (ml_not(t51364_ar))
                                        l51366_th1 = INST(PCons((l51360_l, l50793_a_tm), PCons((l51361_r, l50794_b_tm), NIL)), l50760_pthm_09)
                                        t51367_ar = concl(l51366_th1)
                                        t51368_ar = rand(t51367_ar)
                                        t51369_ar = ((l51136_POLYNOMIAL_MONOMIAL_MUL_CONV))(t51368_ar)
                                        t51365_ifr = TRANS(l51366_th1, t51369_ar)
                                    else
                                        t51370_lv = ((l50805_dest_add))(l51360_l)
                                        l51371_a = getfield((t51370_lv), 1)
                                        l51372_b = getfield((t51370_lv), 2)
                                        l51373_th1 = INST(PCons((l51371_a, l50793_a_tm), PCons((l51372_b, l50794_b_tm), PCons((l51361_r, l50795_c_tm), NIL))), l50759_pthm_10)
                                        t51374_ar = concl(l51373_th1)
                                        t51375_ar = rand(t51374_ar)
                                        t51376_lv = dest_comb(t51375_ar)
                                        l51377_tm1 = getfield((t51376_lv), 1)
                                        l51378_tm2 = getfield((t51376_lv), 2)
                                        t51379_lv = dest_comb(l51377_tm1)
                                        l51380_tm3 = getfield((t51379_lv), 1)
                                        l51381_tm4 = getfield((t51379_lv), 2)
                                        t51382_ar = ((l51136_POLYNOMIAL_MONOMIAL_MUL_CONV))(l51381_tm4)
                                        l51383_th2 = (((t5853_g))(l51380_tm3))(t51382_ar)
                                        t51384_tp = ((t51357_cell[]))(l51378_tm2)
                                        t51385_ar = (l51383_th2, t51384_tp)
                                        t51386_ar = MK_COMB(t51385_ar)
                                        l51387_th3 = TRANS(l51373_th1, t51386_ar)
                                        t51388_ar = concl(l51387_th3)
                                        t51389_ar = rand(t51388_ar)
                                        t51390_ar = ((l51356_POLYNOMIAL_ADD_CONV))(t51389_ar)
                                        t51365_ifr = TRANS(l51387_th3, t51390_ar)
                                    end
                                    t51363_ifr = t51365_ifr
                                end
    return t51363_ifr
end
                            t51391_cell = MLRef(nothing)
                            t51391_cell[] = (t51392_a) -> begin
    @nospecialize t51392_a
                                return (t51393_a) -> begin
    @nospecialize t51393_a
                                    t51394_bl = ((l50813_is_add))(t51392_a)
                                    t51395_br = false
                                    if t51394_bl
                                        t51396_ar = ((l50813_is_add))(t51393_a)
                                        t51397_bl = ml_not(t51396_ar)
                                        t51398_br = true
                                        if !(t51397_bl)
                                            t51399_ar = rand(t51393_a)
                                            t51400_ar = rand(t51392_a)
                                            t51398_br = (((t51391_cell[]))(t51400_ar))(t51399_ar)
                                        end
                                        t51395_br = t51398_br
                                    end
    return t51395_br
end
end
                            l51414_POLYNOMIAL_MUL_CONV = (t51401_a) -> begin
    @nospecialize t51401_a
                                t51402_lv = ((l50806_dest_mul))(t51401_a)
                                l51403_l = getfield((t51402_lv), 1)
                                l51404_r = getfield((t51402_lv), 2)
                                t51405_ifr = nothing
                                if (ml_eq(l51403_l, l50782_zero_tm))
                                    t51405_ifr = INST(PCons((l51404_r, l50793_a_tm), NIL), l50758_pthm_11)
                                else
                                    t51406_ifr = nothing
                                    if (ml_eq(l51404_r, l50782_zero_tm))
                                        t51406_ifr = INST(PCons((l51403_l, l50793_a_tm), NIL), l50757_pthm_12)
                                    else
                                        t51407_ifr = nothing
                                        if (ml_eq(l51403_l, l50785_one_tm))
                                            t51407_ifr = INST(PCons((l51404_r, l50793_a_tm), NIL), l50756_pthm_13)
                                        else
                                            t51408_ifr = nothing
                                            if (ml_eq(l51404_r, l50785_one_tm))
                                                t51408_ifr = INST(PCons((l51403_l, l50793_a_tm), NIL), l50755_pthm_14)
                                            else
                                                t51409_ifr = nothing
                                                if ((((t51391_cell[]))(l51403_l))(l51404_r))
                                                    l51410_th1 = INST(PCons((l51403_l, l50793_a_tm), PCons((l51404_r, l50794_b_tm), NIL)), l50760_pthm_09)
                                                    t51411_ar = concl(l51410_th1)
                                                    t51412_ar = rand(t51411_ar)
                                                    t51413_ar = ((t51357_cell[]))(t51412_ar)
                                                    t51409_ifr = TRANS(l51410_th1, t51413_ar)
                                                else
                                                    t51409_ifr = ((t51357_cell[]))(t51401_a)
                                                end
                                                t51408_ifr = t51409_ifr
                                            end
                                            t51407_ifr = t51408_ifr
                                        end
                                        t51406_ifr = t51407_ifr
                                    end
                                    t51405_ifr = t51406_ifr
                                end
    return t51405_ifr
end
                            t51415_cell = MLRef(nothing)
                            t51415_cell[] = (t51416_a) -> begin
    @nospecialize t51416_a
                                t51417_lv = ((l50812_dest_pow))(t51416_a)
                                l51418_l = getfield((t51417_lv), 1)
                                l51419_n = getfield((t51417_lv), 2)
                                t51420_ifr = nothing
                                if (ml_eq(l51419_n, l50791_zeron_tm))
                                    t51420_ifr = INST(PCons((l51418_l, l50802_x_tm), NIL), l50734_pthm_35)
                                else
                                    t51421_ifr = nothing
                                    if (ml_eq(l51419_n, l50792_onen_tm))
                                        t51421_ifr = INST(PCons((l51418_l, l50802_x_tm), NIL), l50733_pthm_36)
                                    else
                                        l51422_th1 = ((t50572_g))(l51419_n)
                                        t51423_ar = concl(l51422_th1)
                                        t51424_ar = rand(t51423_ar)
                                        t51425_tp = rand(t51424_ar)
                                        t51426_c = (t51425_tp, l50790_q_tm)
                                        t51427_c = PCons(t51426_c, NIL)
                                        t51428_ar = PCons((l51418_l, l50802_x_tm), t51427_c)
                                        l51429_th2 = INST(t51428_ar, l50731_pthm_38)
                                        t51430_ar = concl(l51429_th2)
                                        t51431_ar = rand(t51430_ar)
                                        t51432_lv = dest_comb(t51431_ar)
                                        l51433_tm1 = getfield((t51432_lv), 1)
                                        l51434_tm2 = getfield((t51432_lv), 2)
                                        t51435_ar = ((t51415_cell[]))(l51434_tm2)
                                        t51436_ar = (((t5853_g))(l51433_tm1))(t51435_ar)
                                        l51437_th3 = TRANS(l51429_th2, t51436_ar)
                                        t51438_ar = rator(t51416_a)
                                        t51439_ar = (((t5853_g))(t51438_ar))(l51422_th1)
                                        l51440_th4 = TRANS(t51439_ar, l51437_th3)
                                        t51441_ar = concl(l51440_th4)
                                        t51442_ar = rand(t51441_ar)
                                        t51443_ar = ((l51414_POLYNOMIAL_MUL_CONV))(t51442_ar)
                                        t51421_ifr = TRANS(l51440_th4, t51443_ar)
                                    end
                                    t51420_ifr = t51421_ifr
                                end
    return t51420_ifr
end
                            l51447_POLYNOMIAL_POW_CONV = (t51444_a) -> begin
    @nospecialize t51444_a
                                t51445_ar = ((t5817_g))(t51444_a)
                                t51446_ifr = nothing
                                if (((l50813_is_add))(t51445_ar))
                                    t51446_ifr = ((t51415_cell[]))(t51444_a)
                                else
                                    t51446_ifr = ((l50957_MONOMIAL_POW_CONV))(t51444_a)
                                end
    return t51446_ifr
end
                            l51457_POLYNOMIAL_NEG_CONV = (t51448_a) -> begin
    @nospecialize t51448_a
                                t51449_lv = dest_comb(t51448_a)
                                l51450_l = getfield((t51449_lv), 1)
                                l51451_r = getfield((t51449_lv), 2)
                                t51452_ifr = nothing
                                if (ml_neq(l51450_l, l50836_neg_tm))
                                    t51452_ifr = ml_failwith("POLYNOMIAL_NEG_CONV")
                                else
                                    l51453_th1 = INST(PCons((l51451_r, l50802_x_tm), NIL), l50833_nthm_1)
                                    t51454_ar = concl(l51453_th1)
                                    t51455_ar = rand(t51454_ar)
                                    t51456_ar = ((l51136_POLYNOMIAL_MONOMIAL_MUL_CONV))(t51455_ar)
                                    t51452_ifr = TRANS(l51453_th1, t51456_ar)
                                end
    return t51452_ifr
end
                            l51474_POLYNOMIAL_SUB_CONV = (t51458_a) -> begin
    @nospecialize t51458_a
                                t51459_lv = ((l50837_dest_sub))(t51458_a)
                                l51460_l = getfield((t51459_lv), 1)
                                l51461_r = getfield((t51459_lv), 2)
                                l51462_th1 = INST(PCons((l51460_l, l50802_x_tm), PCons((l51461_r, l50803_y_tm), NIL)), l50834_nthm_2)
                                t51463_ar = concl(l51462_th1)
                                t51464_ar = rand(t51463_ar)
                                t51465_lv = dest_comb(t51464_ar)
                                l51466_tm1 = getfield((t51465_lv), 1)
                                l51467_tm2 = getfield((t51465_lv), 2)
                                t51468_ar = ((l51136_POLYNOMIAL_MONOMIAL_MUL_CONV))(l51467_tm2)
                                l51469_th2 = (((t5853_g))(l51466_tm1))(t51468_ar)
                                t51470_ar = concl(l51469_th2)
                                t51471_ar = rand(t51470_ar)
                                t51472_ar = ((l51356_POLYNOMIAL_ADD_CONV))(t51471_ar)
                                t51473_ar = TRANS(l51469_th2, t51472_ar)
    return TRANS(l51462_th1, t51473_ar)
end
                            t51475_cell = MLRef(nothing)
                            t51475_cell[] = (t51476_a) -> begin
    @nospecialize t51476_a
                                t51477_ar = is_comb(t51476_a)
                                t51478_bl = ml_not(t51477_ar)
                                t51479_br = true
                                if !(t51478_bl)
                                    t51479_br = ((l50723_is_semiring_constant))(t51476_a)
                                end
                                t51480_ifr = nothing
                                if (t51479_br)
                                    t51480_ifr = REFL(t51476_a)
                                else
                                    t51481_lv = dest_comb(t51476_a)
                                    l51482_lop = getfield((t51481_lv), 1)
                                    l51483_r = getfield((t51481_lv), 2)
                                    t51484_ifr = nothing
                                    if (ml_eq(l51482_lop, l50836_neg_tm))
                                        t51485_ar = ((t51475_cell[]))(l51483_r)
                                        l51486_th1 = (((t5853_g))(l51482_lop))(t51485_ar)
                                        t51487_ar = concl(l51486_th1)
                                        t51488_ar = rand(t51487_ar)
                                        t51489_ar = ((l51457_POLYNOMIAL_NEG_CONV))(t51488_ar)
                                        t51484_ifr = TRANS(l51486_th1, t51489_ar)
                                    else
                                        t51490_ar = is_comb(l51482_lop)
                                        t51491_ifr = nothing
                                        if (ml_not(t51490_ar))
                                            t51491_ifr = REFL(t51476_a)
                                        else
                                            t51492_lv = dest_comb(l51482_lop)
                                            l51493_op = getfield((t51492_lv), 1)
                                            l51494_l = getfield((t51492_lv), 2)
                                            t51495_bl = ml_eq(l51493_op, l50780_pow_tm)
                                            t51496_br = false
                                            if t51495_bl
                                                t51496_br = ((t43361_g))(l51483_r)
                                            end
                                            t51497_ifr = nothing
                                            if (t51496_br)
                                                t51498_ar = ((t51475_cell[]))(l51494_l)
                                                t51499_ar = (((t5853_g))(l51493_op))(t51498_ar)
                                                l51500_th1 = t5860_g(t51499_ar, l51483_r)
                                                t51501_ar = concl(l51500_th1)
                                                t51502_ar = rand(t51501_ar)
                                                t51503_ar = ((l51447_POLYNOMIAL_POW_CONV))(t51502_ar)
                                                t51497_ifr = TRANS(l51500_th1, t51503_ar)
                                            else
                                                t51504_bl = ml_eq(l51493_op, l50772_add_tm)
                                                t51505_br = true
                                                if !(t51504_bl)
                                                    t51506_bl = ml_eq(l51493_op, l50776_mul_tm)
                                                    t51507_br = true
                                                    if !(t51506_bl)
                                                        t51507_br = ml_eq(l51493_op, l50835_sub_tm)
                                                    end
                                                    t51505_br = t51507_br
                                                end
                                                t51508_ifr = nothing
                                                if (t51505_br)
                                                    t51509_tp = ((t51475_cell[]))(l51483_r)
                                                    t51510_ar = ((t51475_cell[]))(l51494_l)
                                                    t51511_tp = (((t5853_g))(l51493_op))(t51510_ar)
                                                    t51512_ar = (t51511_tp, t51509_tp)
                                                    l51513_th1 = MK_COMB(t51512_ar)
                                                    t51514_ifr = nothing
                                                    if (ml_eq(l51493_op, l50772_add_tm))
                                                        t51514_ifr = l51356_POLYNOMIAL_ADD_CONV
                                                    else
                                                        t51515_ifr = nothing
                                                        if (ml_eq(l51493_op, l50776_mul_tm))
                                                            t51515_ifr = l51414_POLYNOMIAL_MUL_CONV
                                                        else
                                                            t51515_ifr = l51474_POLYNOMIAL_SUB_CONV
                                                        end
                                                        t51514_ifr = t51515_ifr
                                                    end
                                                    l51516_fn = t51514_ifr
                                                    t51517_ar = concl(l51513_th1)
                                                    t51518_ar = rand(t51517_ar)
                                                    t51519_ar = ((l51516_fn))(t51518_ar)
                                                    t51508_ifr = TRANS(l51513_th1, t51519_ar)
                                                else
                                                    t51508_ifr = REFL(t51476_a)
                                                end
                                                t51497_ifr = t51508_ifr
                                            end
                                            t51491_ifr = t51497_ifr
                                        end
                                        t51484_ifr = t51491_ifr
                                    end
                                    t51480_ifr = t51484_ifr
                                end
    return t51480_ifr
end
    return (l51457_POLYNOMIAL_NEG_CONV, l51356_POLYNOMIAL_ADD_CONV, l51474_POLYNOMIAL_SUB_CONV, l51414_POLYNOMIAL_MUL_CONV, l51447_POLYNOMIAL_POW_CONV, t51475_cell[])
end
                        t50730_md = true
                    end
                end
                if !t50730_md
                    throw(Match_failure("normalizer.ml", 95, 4))
                end
    return t50729_m
end
end
end
end
# source normalizer.ml:548:1368567
const t51520_g = let
    t51521_ar = t11320_g(PCons(t43749_g, PCons(t43859_g, NIL)))
    t51522_ar = t11320_g(PCons(t43914_g, PCons(t43829_g, PCons(t43735_g, PCons(t43842_g, NIL)))))
    t51523_tp = (((t8548_g))(t51522_ar))(t51521_ar)
    t51524_tp = t5809_g("(!x y z. x + (y + z) = (x + y) + z) /\\\n     (!x y. x + y = y + x) /\\\n     (!x. 0 + x = x) /\\\n     (!x y z. x * (y * z) = (x * y) * z) /\\\n     (!x y. x * y = y * x) /\\\n     (!x. 1 * x = x) /\\\n     (!x. 0 * x = 0) /\\\n     (!x y z. x * (y + z) = x * y + x * z) /\\\n     (!x. x EXP 0 = 1) /\\\n     (!x n. x EXP (SUC n) = x * x EXP n)")
    t51525_ar = (t51524_tp, t51523_tp)
    l51526_sth = t9927_g(t51525_ar)
    l51527_rth = t6480_g
    l51528_is_semiring_constant = t43361_g
    l51529_SEMIRING_ADD_CONV = t50252_g
    l51530_SEMIRING_MUL_CONV = t50253_g
    l51531_SEMIRING_POW_CONV = t50254_g
    t51532_lv = (((((t50662_g))(l51526_sth))(l51527_rth))((l51528_is_semiring_constant, l51529_SEMIRING_ADD_CONV, l51530_SEMIRING_MUL_CONV, l51531_SEMIRING_POW_CONV)))(ml_curried(ml_lt, 2))
    l51533_NUM_NORMALIZE_CONV = getfield((t51532_lv), 6)
    l51533_NUM_NORMALIZE_CONV
end
# source normalizer.ml:574:1369448
