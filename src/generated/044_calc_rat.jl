# Generated from HOL Light source `calc_rat.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# Type and constructor declarations from calc_rat.ml
mutable struct _C253
    f1;
end
ml_tag(::_C253) = 1000000
ml_fields(x::_C253) = (x.f1)
mutable struct _C254
    f1;
end
ml_tag(::_C254) = 1000001
ml_fields(x::_C254) = (x.f1)
# source calc_rat.ml:16:1758808
const t68455_g = let
    t68456_ar = t5809_g("DECIMAL x y = &x / &y")
    ((t41122_g))(t68456_ar)
end
# source calc_rat.ml:23:1759107
const t68457_g = let
    t68458_ar = ((t11330_g))(NIL)
    t68459_ar = t9360_g(t66042_g)
    t68460_ar = ((t8871_g))(t6323_g)
    t68461_ar = t11320_g(PCons(t65911_g, NIL))
    t68462_c = ((t6377_g))(t63045_g)
    t68463_ar = PCons(t68462_c, NIL)
    t68464_ar = t11320_g(t68463_ar)
    t68465_c = ((t6377_g))(t64474_g)
    t68466_ar = PCons(t68465_c, NIL)
    t68467_ar = t11311_g(t5990_g, t68466_ar)
    t68468_ar = t11320_g(PCons(t63045_g, NIL))
    t68469_ar = (((t8548_g))(t68468_ar))(t8969_g)
    t68470_c = (((t8548_g))(t68469_ar))(t8963_g)
    t68471_c = PCons(t68470_c, NIL)
    t68472_ar = t5809_g("a * b * c = (b * a) * c")
    t68473_c = (((t11484_g))(t65395_g))(t68472_ar)
    t68474_ar = PCons(t68473_c, NIL)
    t68475_ar = t11326_g(t68474_ar)
    t68476_c = ((t6377_g))(t63045_g)
    t68477_ar = PCons(t68476_c, NIL)
    t68478_ar = t11320_g(t68477_ar)
    t68479_ar = (((t8548_g))(t68478_ar))(t8963_g)
    t68480_c = (((t8548_g))(t68479_ar))(t68475_ar)
    t68481_ar = PCons(t68480_c, t68471_c)
    t68482_ar = t11320_g(PCons(t63128_g, PCons(t65407_g, NIL)))
    t68483_ar = (((t8548_g))(t9550_g))(t68482_ar)
    t68484_ar = (((t8548_g))(t68483_ar))(t8975_g)
    t68485_ar = (((t8549_g))(t68484_ar))(t68481_ar)
    t68486_ar = (((t8548_g))(t68485_ar))(t68467_ar)
    t68487_ar = (((t8548_g))(t68486_ar))(t68464_ar)
    t68488_ar = (((t8548_g))(t68487_ar))(t68461_ar)
    t68489_ar = (((t8548_g))(t68488_ar))(t9295_g)
    t68490_ar = (((t8548_g))(t68489_ar))(t68460_ar)
    t68491_ar = (((t8548_g))(t68490_ar))(t68459_ar)
    t68492_tp = (((t8548_g))(t68491_ar))(t68458_ar)
    t68493_tp = t5809_g("~(y1 = &0) /\\ ~(y2 = &0) ==>\n      ((x1 / y1) + (x2 / y2) = (x1 * y2 + x2 * y1) * inv(y1) * inv(y2))")
    t68494_ar = (t68493_tp, t68492_tp)
    t9927_g(t68494_ar)
end
# source calc_rat.ml:35:1759738
const t68495_g = let
    t68496_tp = ((t40967_g))(PCons(t68457_g, PCons(t64413_g, NIL)))
    t68497_tp = t5809_g("&0 < y1 /\\ &0 < y2 ==>\n      ((x1 / y1) + (x2 / y2) = (x1 * y2 + x2 * y1) * inv(y1) * inv(y2))")
    t68498_ar = (t68497_tp, t68496_tp)
    t9927_g(t68498_ar)
end
# source calc_rat.ml:40:1759901
const t68499_g = let
    t68500_c = ((t6377_g))(t63777_g)
    t68501_c = PCons(t68500_c, NIL)
    t68502_ar = PCons(t63116_g, t68501_c)
    t68503_ar = ((t11330_g))(t68502_ar)
    t68504_ar = t11320_g(PCons(t63128_g, NIL))
    t68505_ar = t8160_g(t68495_g)
    t68506_ar = (((t301_g))(t9046_g))(t6921_g)
    t68507_ar = (((t301_g))(t68506_ar))(t68505_ar)
    t68508_ar = t9477_g(t68507_ar)
    t68509_ar = (((t8548_g))(t68508_ar))(t68504_ar)
    t68510_ar = (((t8548_g))(t68509_ar))(t9020_g)
    t68511_tp = (((t8548_g))(t68510_ar))(t68503_ar)
    t68512_tp = t5809_g("&0 < y1 /\\ &0 < y2 ==>\n      ((x1 / y1) - (x2 / y2) = (x1 * y2 - x2 * y1) * inv(y1) * inv(y2))")
    t68513_ar = (t68512_tp, t68511_tp)
    t9927_g(t68513_ar)
end
# source calc_rat.ml:47:1760178
const t68514_g = let
    t68515_ar = ((t11330_g))(NIL)
    t68516_ar = t9360_g(t64335_g)
    t68517_ar = ((t11330_g))(NIL)
    t68518_ar = t9360_g(t63053_g)
    t68519_ar = (((t8548_g))(t68518_ar))(t68517_ar)
    t68520_ar = (((t8548_g))(t68519_ar))(t68516_ar)
    t68521_c = (((t8548_g))(t68520_ar))(t68515_ar)
    t68522_c = PCons(t68521_c, NIL)
    t68523_ar = t5809_g("&0 < y")
    t68524_ar = ((t9082_g))(t68523_ar)
    t68525_ar = t9360_g(t66042_g)
    t68527_ar = t5809_g("y * inv y = &1")
    t68528_ar = (((t9575_g))(t68527_ar))((t68526_a) -> begin
    @nospecialize t68526_a
    return t11320_g(PCons(t68526_a, PCons(t64474_g, NIL)))
end)
    t68529_ar = (((t8548_g))(t68528_ar))(t68525_ar)
    t68530_ar = (((t8548_g))(t68529_ar))(t68524_ar)
    t68531_c = (((t8548_g))(t68530_ar))(t65434_g)
    t68532_c = PCons(t68531_c, NIL)
    t68533_ar = ((t11330_g))(NIL)
    t68534_ar = t9360_g(t64335_g)
    t68535_ar = t9360_g(t66038_g)
    t68536_ar = ((t11330_g))(NIL)
    t68537_ar = t9360_g(t63053_g)
    t68538_ar = t11320_g(PCons(t63045_g, NIL))
    t68539_ar = (((t8548_g))(t68538_ar))(t68537_ar)
    t68540_ar = (((t8548_g))(t68539_ar))(t68536_ar)
    t68541_ar = (((t8548_g))(t68540_ar))(t68535_ar)
    t68542_ar = (((t8548_g))(t68541_ar))(t68534_ar)
    t68543_c = (((t8548_g))(t68542_ar))(t68533_ar)
    t68544_ar = PCons(t68543_c, t68532_c)
    t68545_ar = t5809_g("&0 <= x * (y * inv y)")
    t68546_ar = (((t9575_g))(t68545_ar))(t9046_g)
    t68547_c = (((t8549_g))(t68546_ar))(t68544_ar)
    t68548_ar = PCons(t68547_c, t68522_c)
    t68549_ar = (((t8548_g))(t9020_g))(t9062_g)
    t68550_ar = (((t8548_g))(t68549_ar))(t9020_g)
    t68551_tp = (((t8549_g))(t68550_ar))(t68548_ar)
    t68552_tp = t5809_g("&0 < y ==> (&0 <= x * y <=> &0 <= x)")
    t68553_ar = (t68552_tp, t68551_tp)
    l68554_lemma = t9927_g(t68553_ar)
    t68555_ar = ((t11330_g))(NIL)
    t68556_ar = t9360_g(t65974_g)
    t68557_ar = t9360_g(l68554_lemma)
    t68558_ar = t11320_g(PCons(t63045_g, NIL))
    t68559_ar = t5809_g("&0 <= (x2 * y1 - x1 * y2) * inv y2")
    t68560_ar = ((t9224_g))(t68559_ar)
    t68561_ar = t9360_g(t11477_g)
    t68565_ar = ((t8739_g))((t68562_a) -> begin
    @nospecialize t68562_a
        t68563_c = (((t8160_g))(t68499_g))(t68562_a)
        t68564_ar = PCons(t68563_c, NIL)
    return t11320_g(t68564_ar)
end)
    t68566_ar = t5809_g("a <= b <=> &0 <= b - a")
    t68567_c = ((t65320_g))(t68566_ar)
    t68568_ar = PCons(t68567_c, NIL)
    t68569_ar = t11326_g(t68568_ar)
    t68570_ar = t11326_g(PCons(t11502_g, NIL))
    t68571_ar = (((t8548_g))(t68570_ar))(t9020_g)
    t68572_ar = (((t8548_g))(t68571_ar))(t68569_ar)
    t68573_ar = (((t8548_g))(t68572_ar))(t68565_ar)
    t68574_ar = (((t8548_g))(t68573_ar))(t68561_ar)
    t68575_ar = (((t8548_g))(t68574_ar))(t68560_ar)
    t68576_ar = (((t8548_g))(t68575_ar))(t68558_ar)
    t68577_ar = (((t8548_g))(t68576_ar))(t9267_g)
    t68578_ar = (((t8548_g))(t68577_ar))(t68557_ar)
    t68579_ar = (((t8548_g))(t68578_ar))(t68556_ar)
    t68580_tp = (((t8548_g))(t68579_ar))(t68555_ar)
    t68581_tp = t5809_g("&0 < y1 /\\ &0 < y2 ==> (x1 / y1 <= x2 / y2 <=> x1 * y2 <= x2 * y1)")
    t68582_ar = (t68581_tp, t68580_tp)
    t9927_g(t68582_ar)
end
# source calc_rat.ml:71:1761328
const t68583_g = let
    t68584_ar = ((t11330_g))(NIL)
    t68585_ar = t9360_g(t68514_g)
    t68586_ar = t5809_g("(a <=> a') /\\ (b <=> b') ==> (a /\\ b <=> a' /\\ b')")
    t68587_ar = ((t14044_g))(t68586_ar)
    t68588_ar = t9360_g(t68587_ar)
    t68589_c = ((t6377_g))(t63049_g)
    t68590_ar = PCons(t68589_c, NIL)
    t68591_ar = t11320_g(t68590_ar)
    t68592_ar = ((t8574_g))(t9020_g)
    t68593_ar = (((t8548_g))(t68592_ar))(t68591_ar)
    t68594_ar = (((t8548_g))(t68593_ar))(t68588_ar)
    t68595_ar = (((t8548_g))(t68594_ar))(t9267_g)
    t68596_ar = (((t8548_g))(t68595_ar))(t68585_ar)
    t68597_tp = (((t8548_g))(t68596_ar))(t68584_ar)
    t68598_tp = t5809_g("&0 < y1 /\\ &0 < y2 ==> ((x1 / y1 = x2 / y2) <=> (x1 * y2 = x2 * y1))")
    t68599_ar = (t68598_tp, t68597_tp)
    t9927_g(t68599_ar)
end
# source calc_rat.ml:81:1761875
const t68600_g = let
    t68601_ar = t11320_g(PCons(t63128_g, PCons(t63777_g, NIL)))
    t68602_ar = t11320_g(PCons(t66058_g, PCons(t68455_g, NIL)))
    t68603_tp = (((t8548_g))(t68602_ar))(t68601_ar)
    t68604_tp = t5809_g("(&x = &x / &1) /\\\n     (--(&x) = --(&x) / &1) /\\\n     (DECIMAL x y = &x / &y) /\\\n     (--(DECIMAL x y) = --(&x) / &y)")
    t68605_ar = (t68604_tp, t68603_tp)
    l68606_pth = t9927_g(t68605_ar)
    t68607_ar = t11246_g(t282_g, PCons(l68606_pth, NIL))
    t5964_g(t68607_ar)
end
# source calc_rat.ml:96:1762490
function t68608_g(t68609_a, t68610_a, t68611_a)
    @nospecialize t68609_a
    @nospecialize t68610_a
    @nospecialize t68611_a
    t68612_scrut = t68611_a
    t68613_m = nothing
    t68614_md = false
    if !t68614_md
        l68615_l = nothing
        l68616_r = nothing
        if (((t68612_scrut) isa Application) && ((getfield((t68612_scrut), :fn)) isa Application))
            l68615_l = getfield((getfield((t68612_scrut), :fn)), :arg)
            l68616_r = getfield((t68612_scrut), :arg)
            t68617_bl = t63661_g(l68615_l)
            t68618_br = false
            if t68617_bl
                t68618_br = t63661_g(l68616_r)
            end
            if (t68618_br)
                t68613_m = ((t68609_a))(t68611_a)
                t68614_md = true
            end
        end
    end
    if !t68614_md
        t68613_m = ((t68610_a))(t68611_a)
        t68614_md = true
    end
    if !t68614_md
        throw(Match_failure("calc_rat.ml", 97, 2))
    end
    return t68613_m
end
function t68608_g(t68619_a)
    @nospecialize t68619_a
    return (t68620_a) -> begin
    @nospecialize t68620_a
        return (t68621_a) -> begin
    @nospecialize t68621_a
        return t68608_g(t68619_a, t68620_a, t68621_a)
end
end
end
# source calc_rat.ml:105:1762904
const t68622_g = let
    t68623_tp = t11320_g(PCons(t11520_g, PCons(t68514_g, NIL)))
    t68624_tp = t5809_g("&0 < y1 ==> &0 < y2 ==> (x1 / y1 <= x2 / y2 <=> x1 * y2 <= x2 * y1)")
    t68625_ar = (t68624_tp, t68623_tp)
    l68626_pth = t9927_g(t68625_ar)
    l68627_x1 = t5809_g("x1:real")
    l68628_x2 = t5809_g("x2:real")
    l68629_y1 = t5809_g("y1:real")
    l68630_y2 = t5809_g("y2:real")
    t68631_ar = t5809_g("(<=)")
    l68632_dest_le = ((t2115_g))(t68631_ar)
    t68633_ar = t5809_g("(/)")
    l68634_dest_div = ((t2115_g))(t68633_ar)
    l68652_RAW_REAL_RAT_LE_CONV = (t68635_a) -> begin
    @nospecialize t68635_a
        t68636_lv = ((l68632_dest_le))(t68635_a)
        l68637_l = getfield((t68636_lv), 1)
        l68638_r = getfield((t68636_lv), 2)
        t68639_lv = ((l68634_dest_div))(l68637_l)
        l68640_lx = getfield((t68639_lv), 1)
        l68641_ly = getfield((t68639_lv), 2)
        t68642_lv = ((l68634_dest_div))(l68638_r)
        l68643_rx = getfield((t68642_lv), 1)
        l68644_ry = getfield((t68642_lv), 2)
        l68645_th0 = INST(PCons((l68640_lx, l68627_x1), PCons((l68641_ly, l68629_y1), PCons((l68643_rx, l68628_x2), PCons((l68644_ry, l68630_y2), NIL)))), l68626_pth)
        t68646_ar = ((t7346_g))(t64048_g)
        l68647_th1 = t431_g(2, t68646_ar, l68645_th0)
        t68648_ar = concl(l68647_th1)
        t68649_ar = rand(t68648_ar)
        t68650_ar = ((t6067_g))(t64057_g)
        l68651_th2 = t5919_g(t68650_ar, t64047_g, t68649_ar)
    return TRANS(l68647_th1, l68651_th2)
end
    t68653_ar = ((t6067_g))(t68600_g)
    t68654_ar = (((t5919_g))(t68653_ar))(l68652_RAW_REAL_RAT_LE_CONV)
    (((t68608_g))(t64047_g))(t68654_ar)
end
# source calc_rat.ml:125:1763670
const t68655_g = let
    t68656_ar = t5809_g("(~a <=> ~b) <=> (a <=> b)")
    t68657_c = ((t14044_g))(t68656_ar)
    t68658_ar = PCons(t68657_c, PCons(t68514_g, NIL))
    t68659_ar = t11388_g(t68658_ar)
    t68660_c = ((t6377_g))(t65471_g)
    t68661_ar = PCons(t68660_c, NIL)
    t68662_ar = (((t301_g))(t5977_g))(t6261_g)
    t68663_ar = t11311_g(t68662_ar, t68661_ar)
    t68664_ar = t11320_g(PCons(t11520_g, NIL))
    t68665_ar = (((t8548_g))(t68664_ar))(t68663_ar)
    t68666_tp = (((t8548_g))(t68665_ar))(t68659_ar)
    t68667_tp = t5809_g("&0 < y1 ==> &0 < y2 ==> (x1 / y1 < x2 / y2 <=> x1 * y2 < x2 * y1)")
    t68668_ar = (t68667_tp, t68666_tp)
    l68669_pth = t9927_g(t68668_ar)
    l68670_x1 = t5809_g("x1:real")
    l68671_x2 = t5809_g("x2:real")
    l68672_y1 = t5809_g("y1:real")
    l68673_y2 = t5809_g("y2:real")
    t68674_ar = t5809_g("(<)")
    l68675_dest_lt = ((t2115_g))(t68674_ar)
    t68676_ar = t5809_g("(/)")
    l68677_dest_div = ((t2115_g))(t68676_ar)
    l68695_RAW_REAL_RAT_LT_CONV = (t68678_a) -> begin
    @nospecialize t68678_a
        t68679_lv = ((l68675_dest_lt))(t68678_a)
        l68680_l = getfield((t68679_lv), 1)
        l68681_r = getfield((t68679_lv), 2)
        t68682_lv = ((l68677_dest_div))(l68680_l)
        l68683_lx = getfield((t68682_lv), 1)
        l68684_ly = getfield((t68682_lv), 2)
        t68685_lv = ((l68677_dest_div))(l68681_r)
        l68686_rx = getfield((t68685_lv), 1)
        l68687_ry = getfield((t68685_lv), 2)
        l68688_th0 = INST(PCons((l68683_lx, l68670_x1), PCons((l68684_ly, l68672_y1), PCons((l68686_rx, l68671_x2), PCons((l68687_ry, l68673_y2), NIL)))), l68669_pth)
        t68689_ar = ((t7346_g))(t64048_g)
        l68690_th1 = t431_g(2, t68689_ar, l68688_th0)
        t68691_ar = concl(l68690_th1)
        t68692_ar = rand(t68691_ar)
        t68693_ar = ((t6067_g))(t64057_g)
        l68694_th2 = t5919_g(t68693_ar, t64048_g, t68692_ar)
    return TRANS(l68690_th1, l68694_th2)
end
    t68696_ar = ((t6067_g))(t68600_g)
    t68697_ar = (((t5919_g))(t68696_ar))(l68695_RAW_REAL_RAT_LT_CONV)
    (((t68608_g))(t64048_g))(t68697_ar)
end
# source calc_rat.ml:147:1764559
const t68698_g = let
    t68699_ar = t11246_g(t282_g, PCons(t63120_g, NIL))
    (((t5919_g))(t68699_ar))(t68622_g)
end
# source calc_rat.ml:150:1764639
const t68700_g = let
    t68701_ar = t11246_g(t282_g, PCons(t63122_g, NIL))
    (((t5919_g))(t68701_ar))(t68655_g)
end
# source calc_rat.ml:153:1764719
const t68702_g = let
    t68703_tp = t11320_g(PCons(t11520_g, PCons(t68583_g, NIL)))
    t68704_tp = t5809_g("&0 < y1 ==> &0 < y2 ==> ((x1 / y1 = x2 / y2) <=> (x1 * y2 = x2 * y1))")
    t68705_ar = (t68704_tp, t68703_tp)
    l68706_pth = t9927_g(t68705_ar)
    l68707_x1 = t5809_g("x1:real")
    l68708_x2 = t5809_g("x2:real")
    l68709_y1 = t5809_g("y1:real")
    l68710_y2 = t5809_g("y2:real")
    t68711_ar = t5809_g("(=) :real->real->bool")
    l68712_dest_eq = ((t2115_g))(t68711_ar)
    t68713_ar = t5809_g("(/)")
    l68714_dest_div = ((t2115_g))(t68713_ar)
    l68732_RAW_REAL_RAT_EQ_CONV = (t68715_a) -> begin
    @nospecialize t68715_a
        t68716_lv = ((l68712_dest_eq))(t68715_a)
        l68717_l = getfield((t68716_lv), 1)
        l68718_r = getfield((t68716_lv), 2)
        t68719_lv = ((l68714_dest_div))(l68717_l)
        l68720_lx = getfield((t68719_lv), 1)
        l68721_ly = getfield((t68719_lv), 2)
        t68722_lv = ((l68714_dest_div))(l68718_r)
        l68723_rx = getfield((t68722_lv), 1)
        l68724_ry = getfield((t68722_lv), 2)
        l68725_th0 = INST(PCons((l68720_lx, l68707_x1), PCons((l68721_ly, l68709_y1), PCons((l68723_rx, l68708_x2), PCons((l68724_ry, l68710_y2), NIL)))), l68706_pth)
        t68726_ar = ((t7346_g))(t64048_g)
        l68727_th1 = t431_g(2, t68726_ar, l68725_th0)
        t68728_ar = concl(l68727_th1)
        t68729_ar = rand(t68728_ar)
        t68730_ar = ((t6067_g))(t64057_g)
        l68731_th2 = t5919_g(t68730_ar, t64051_g, t68729_ar)
    return TRANS(l68727_th1, l68731_th2)
end
    t68733_ar = ((t6067_g))(t68600_g)
    t68734_ar = (((t5919_g))(t68733_ar))(l68732_RAW_REAL_RAT_EQ_CONV)
    (((t68608_g))(t64051_g))(t68734_ar)
end
# source calc_rat.ml:173:1765504
const t68735_g = let
    t68736_ar = t11246_g(t282_g, PCons(t13940_g, NIL))
    t68737_ar = ((t5990_g))(t68655_g)
    t68738_ar = ((t5966_g))(t68737_ar)
    t68739_ar = ((t6839_g))(t13940_g)
    t68740_c = ((t6576_g))(t68739_ar)
    t68741_ar = PCons(t68740_c, NIL)
    t68742_ar = t11246_g(t282_g, t68741_ar)
    t68743_ar = (((t5919_g))(t68742_ar))(t68738_ar)
    t68744_ar = (((t5919_g))(t68743_ar))(t68736_ar)
    t68745_ar = ((t6839_g))(t13940_g)
    t68746_c = ((t6550_g))(t68745_ar)
    t68747_ar = PCons(t68746_c, NIL)
    t68748_ar = t11246_g(t282_g, t68747_ar)
    t68749_ar = (((t5930_g))(t68748_ar))(t68744_ar)
    t68750_ar = ((t5990_g))(t68655_g)
    t68751_ar = ((t5966_g))(t68750_ar)
    t68752_ar = t11246_g(t282_g, PCons(t67510_g, NIL))
    t68753_ar = (((t5919_g))(t68752_ar))(t68751_ar)
    (((t5919_g))(t68753_ar))(t68749_ar)
end
# source calc_rat.ml:185:1766075
const t68754_g = let
    t68755_tp = t11320_g(PCons(t63128_g, PCons(t66016_g, PCons(t63777_g, PCons(t63769_g, PCons(t63807_g, PCons(t68455_g, NIL)))))))
    t68756_tp = t5809_g("(--(&0) = &0) /\\\n     (--(--(&n)) = &n) /\\\n     (--(&m / &n) = --(&m) / &n) /\\\n     (--(--(&m) / &n) = &m / &n) /\\\n     (--(DECIMAL m n) = --(&m) / &n)")
    t68757_ar = (t68756_tp, t68755_tp)
    l68758_pth = t9927_g(t68757_ar)
    l68759_ptm = t5809_g("(--)")
    l68760_conv1 = t11246_g(t282_g, PCons(l68758_pth, NIL))
    (t68761_a) -> begin
    @nospecialize t68761_a
        t68762_tryr = nothing
        try
            t68762_tryr = ((l68760_conv1))(t68761_a)
        catch t68764_exn
            if !(t68764_exn isa MLException); rethrow(); end
            t68763_tryd = false
            if !t68763_tryd
                if ((t68764_exn) isa HolError)
                    t68765_tryr = nothing
                    try
                        t68767_lv = dest_comb(t68761_a)
                        l68768_l = getfield((t68767_lv), 1)
                        l68769_r = getfield((t68767_lv), 2)
                        t68770_bl = ml_eq(l68768_l, l68759_ptm)
                        t68771_br = false
                        if t68770_bl
                            t68772_bl = t63661_g(l68769_r)
                            t68773_br = false
                            if t68772_bl
                                t68774_ar = t63672_g(l68769_r)
                                t68773_br = bn_gt_slash(t68774_ar, t948_g)
                            end
                            t68771_br = t68773_br
                        end
                        t68775_ifr = nothing
                        if (t68771_br)
                            t68775_ifr = REFL(t68761_a)
                        else
                            t68775_ifr = t266_g(nothing)
                        end
                        t68765_tryr = t68775_ifr
                    catch t68776_exn
                        if !(t68776_exn isa MLException); rethrow(); end
                        t68766_tryd = false
                        if !t68766_tryd
                            if ((t68776_exn) isa HolError)
                                t68765_tryr = ml_failwith("REAL_RAT_NEG_CONV")
                                t68766_tryd = true
                            end
                        end
                        if !t68766_tryd; rethrow(); end
                    end
                    t68762_tryr = t68765_tryr
                    t68763_tryd = true
                end
            end
            if !t68763_tryd; rethrow(); end
        end
    return t68762_tryr
end
end
# source calc_rat.ml:204:1766736
const t68777_g = let
    t68778_tp = t11320_g(PCons(t68455_g, PCons(t66132_g, PCons(t63905_g, PCons(t63901_g, NIL)))))
    t68779_tp = t5809_g("(abs(&n) = &n) /\\\n     (abs(--(&n)) = &n) /\\\n     (abs(&m / &n) = &m / &n) /\\\n     (abs(--(&m) / &n) = &m / &n) /\\\n     (abs(DECIMAL m n) = &m / &n) /\\\n     (abs(--(DECIMAL m n)) = &m / &n)")
    t68780_ar = (t68779_tp, t68778_tp)
    l68781_pth = t9927_g(t68780_ar)
    t11246_g(t282_g, PCons(l68781_pth, NIL))
end
# source calc_rat.ml:215:1767076
const t68782_g = let
    t68783_ar = t11320_g(PCons(t63128_g, PCons(t66016_g, PCons(t63773_g, PCons(t66048_g, PCons(t64474_g, NIL))))))
    t68784_ar = t11320_g(PCons(t63054_g, PCons(t66048_g, PCons(t66016_g, PCons(t66161_g, PCons(t66058_g, NIL))))))
    t68785_tp = (((t8548_g))(t68784_ar))(t68783_ar)
    t68786_tp = t5809_g("(inv(&0) = &0) /\\\n     (inv(&1) = &1) /\\\n     (inv(-- &1) = --(&1)) /\\\n     (inv(&1 / &n) = &n) /\\\n     (inv(-- &1 / &n) = -- &n)")
    t68787_ar = (t68786_tp, t68785_tp)
    l68788_pth1 = t9927_g(t68787_ar)
    t68789_ar = t11320_g(PCons(t66016_g, PCons(t63128_g, PCons(t63773_g, PCons(t65395_g, PCons(t63046_g, PCons(t63777_g, PCons(t66136_g, PCons(t65953_g, NIL)))))))))
    t68790_ar = t11320_g(PCons(t68455_g, PCons(t66161_g, NIL)))
    t68791_tp = (((t8548_g))(t68790_ar))(t68789_ar)
    t68792_tp = t5809_g("(inv(&n) = &1 / &n) /\\\n     (inv(--(&n)) = --(&1) / &n) /\\\n     (inv(&m / &n) = &n / &m) /\\\n     (inv(--(&m) / &n) = --(&n) / &m) /\\\n     (inv(DECIMAL m n) = &n / &m) /\\\n     (inv(--(DECIMAL m n)) = --(&n) / &m)")
    t68793_ar = (t68792_tp, t68791_tp)
    l68794_pth2 = t9927_g(t68793_ar)
    t68795_ar = t11246_g(t282_g, PCons(l68794_pth2, NIL))
    t68796_ar = t11246_g(t282_g, PCons(l68788_pth1, NIL))
    (((t5930_g))(t68796_ar))(t68795_ar)
end
# source calc_rat.ml:243:1768180
const t68797_g = let
    t68801_c = t9477_g((t68798_a) -> begin
    @nospecialize t68798_a
        t68799_c = (((t8160_g))(t68583_g))(t68798_a)
        t68800_ar = PCons(t68799_c, NIL)
    return ((t11330_g))(t68800_ar)
end)
    t68802_c = PCons(t68801_c, NIL)
    t68803_ar = ((t11330_g))(NIL)
    t68804_ar = t9360_g(t65430_g)
    t68805_ar = ((t11330_g))(NIL)
    t68806_ar = (((t8548_g))(t68805_ar))(t68804_ar)
    t68807_c = (((t8548_g))(t68806_ar))(t68803_ar)
    t68808_ar = PCons(t68807_c, t68802_c)
    t68809_ar = t5809_g("&0 < y1 * y2 /\\ &0 < y3")
    t68810_ar = (((t9575_g))(t68809_ar))(t9046_g)
    t68811_c = ((t6377_g))(t63128_g)
    t68812_c = PCons(t68811_c, NIL)
    t68813_c = ((t6377_g))(t66136_g)
    t68814_ar = PCons(t68813_c, t68812_c)
    t68815_ar = t11320_g(t68814_ar)
    t68816_ar = t9477_g(t8981_g)
    t68817_ar = ((t11330_g))(NIL)
    t68818_ar = ((t9046_g))(t68495_g)
    t68819_ar = ((t8574_g))(t9020_g)
    t68820_ar = (((t8548_g))(t68819_ar))(t68818_ar)
    t68821_ar = (((t8548_g))(t68820_ar))(t68817_ar)
    t68822_ar = (((t8548_g))(t68821_ar))(t68816_ar)
    t68823_ar = (((t8548_g))(t68822_ar))(t68815_ar)
    t68824_ar = (((t8548_g))(t68823_ar))(t68810_ar)
    t68825_tp = (((t8549_g))(t68824_ar))(t68808_ar)
    t68826_tp = t5809_g("&0 < y1 ==> &0 < y2 ==> &0 < y3 ==>\n     ((x1 * y2 + x2 * y1) * y3 = x3 * y1 * y2)\n     ==> (x1 / y1 + x2 / y2 = x3 / y3)")
    t68827_ar = (t68826_tp, t68825_tp)
    l68828_pth = t9927_g(t68827_ar)
    t68829_ar = t5809_g("(/)")
    l68830_dest_divop = ((t2115_g))(t68829_ar)
    t68831_ar = t5809_g("(+)")
    l68832_dest_addop = ((t2115_g))(t68831_ar)
    l68833_x1 = t5809_g("x1:real")
    l68834_x2 = t5809_g("x2:real")
    l68835_x3 = t5809_g("x3:real")
    l68836_y1 = t5809_g("y1:real")
    l68837_y2 = t5809_g("y2:real")
    l68838_y3 = t5809_g("y3:real")
    l68886_RAW_REAL_RAT_ADD_CONV = (t68839_a) -> begin
    @nospecialize t68839_a
        t68840_lv = ((l68832_dest_addop))(t68839_a)
        l68841_r1 = getfield((t68840_lv), 1)
        l68842_r2 = getfield((t68840_lv), 2)
        t68843_lv = ((l68830_dest_divop))(l68841_r1)
        l68844_x1_ = getfield((t68843_lv), 1)
        l68845_y1_ = getfield((t68843_lv), 2)
        t68846_lv = ((l68830_dest_divop))(l68842_r2)
        l68847_x2_ = getfield((t68846_lv), 1)
        l68848_y2_ = getfield((t68846_lv), 2)
        l68849_x1n = t63672_g(l68844_x1_)
        l68850_y1n = t63672_g(l68845_y1_)
        l68851_x2n = t63672_g(l68847_x2_)
        l68852_y2n = t63672_g(l68848_y2_)
        t68853_ar = bn_mul_slash(l68851_x2n, l68850_y1n)
        t68854_ar = bn_mul_slash(l68849_x1n, l68852_y2n)
        l68855_x3n = bn_add_slash(t68854_ar, t68853_ar)
        l68856_y3n = bn_mul_slash(l68850_y1n, l68852_y2n)
        l68857_d = bn_gcd_num(l68855_x3n, l68856_y3n)
        l68858_x3n_ = bn_quo_num(l68855_x3n, l68857_d)
        l68859_y3n_ = bn_quo_num(l68856_y3n, l68857_d)
        t68860_ar = bn_num_of_int(0)
        t68861_ifr = nothing
        if (bn_gt_slash(l68859_y3n_, t68860_ar))
            t68861_ifr = (l68858_x3n_, l68859_y3n_)
        else
            t68862_tp = bn_minus_num(l68859_y3n_)
            t68863_tp = bn_minus_num(l68858_x3n_)
            t68861_ifr = (t68863_tp, t68862_tp)
        end
        t68864_lv = t68861_ifr
        l68865_x3n__ = getfield((t68864_lv), 1)
        l68866_y3n__ = getfield((t68864_lv), 2)
        l68867_x3_ = ((t63682_g))(l68865_x3n__)
        l68868_y3_ = ((t63682_g))(l68866_y3n__)
        l68869_th0 = INST(PCons((l68844_x1_, l68833_x1), PCons((l68845_y1_, l68836_y1), PCons((l68847_x2_, l68834_x2), PCons((l68848_y2_, l68837_y2), PCons((l68867_x3_, l68835_x3), PCons((l68868_y3_, l68838_y3), NIL)))))), l68828_pth)
        t68870_ar = ((t7346_g))(t64048_g)
        l68871_th1 = t431_g(3, t68870_ar, l68869_th0)
        t68872_ar = concl(l68871_th1)
        t68873_ar = ((t2143_g))(t68872_ar)
        t68874_ar = ml_fst(t68873_ar)
        t68875_lv = dest_eq(t68874_ar)
        l68876_tm2 = getfield((t68875_lv), 1)
        l68877_tm3 = getfield((t68875_lv), 2)
        t68878_ar = ((t6067_g))(t64057_g)
        t68879_ar = (((t5919_g))(t68878_ar))(t64081_g)
        t68880_ar = ((t5990_g))(t68879_ar)
        l68881_th2 = t5919_g(t68880_ar, t64057_g, l68876_tm2)
        t68882_ar = ((t5977_g))(t64057_g)
        l68883_th3 = t5919_g(t68882_ar, t64057_g, l68877_tm3)
        t68884_ar = t5870_g(l68883_th3)
        t68885_ar = TRANS(l68881_th2, t68884_ar)
    return (((t6613_g))(l68871_th1))(t68885_ar)
end
    t68887_ar = t11246_g(t282_g, PCons(t66058_g, NIL))
    t68888_ar = t5964_g(t68887_ar)
    t68889_ar = ((t6067_g))(t68600_g)
    t68890_ar = (((t5919_g))(t68889_ar))(l68886_RAW_REAL_RAT_ADD_CONV)
    t68891_ar = (((t5919_g))(t68890_ar))(t68888_ar)
    (((t68608_g))(t64081_g))(t68891_ar)
end
# source calc_rat.ml:290:1770384
const t68892_g = let
    t68893_tp = t11320_g(PCons(t63116_g, NIL))
    t68894_tp = t5809_g("x - y = x + --y")
    t68895_ar = (t68894_tp, t68893_tp)
    l68896_pth = t9927_g(t68895_ar)
    t68897_ar = ((t5977_g))(t68754_g)
    t68898_ar = t11246_g(t282_g, PCons(l68896_pth, NIL))
    t68899_ar = (((t5919_g))(t68898_ar))(t68897_ar)
    t68900_ar = (((t5919_g))(t68899_ar))(t68797_g)
    (((t68608_g))(t64230_g))(t68900_ar)
end
# source calc_rat.ml:302:1770858
const t68901_g = let
    t68902_tp = t11320_g(PCons(t63128_g, PCons(t66136_g, PCons(t65395_g, NIL))))
    t68903_tp = t5809_g("(x1 / y1) * (x2 / y2) = (x1 * x2) / (y1 * y2)")
    t68904_ar = (t68903_tp, t68902_tp)
    l68905_pth_nocancel = t9927_g(t68904_ar)
    t68906_ar = ((t11397_g))(PCons(t63055_g, PCons(t64474_g, NIL)))
    t68907_ar = t5809_g("((d1 * u1) * (id2 * iv1)) * ((d2 * u2) * id1 * iv2) =\n      (u1 * u2) * (iv1 * iv2) * (id2 * d2) * (id1 * d1)")
    t68908_c = (((t11484_g))(t65395_g))(t68907_ar)
    t68909_ar = PCons(t68908_c, NIL)
    t68910_ar = t11326_g(t68909_ar)
    t68911_ar = ((t11330_g))(PCons(t63128_g, PCons(t66136_g, NIL)))
    t68912_ar = (((t301_g))(t8981_g))(t5870_g)
    t68913_ar = (((t8648_g))(t9463_g))(t68912_ar)
    t68914_ar = t9477_g(t68913_ar)
    t68915_ar = (((t9434_g))(t8694_g))(t9046_g)
    t68916_ar = t9477_g(t68915_ar)
    t68917_ar = (((t9434_g))(t8694_g))(t9046_g)
    t68918_ar = t9477_g(t68917_ar)
    t68919_ar = (((t8548_g))(t68918_ar))(t68916_ar)
    t68920_ar = (((t8548_g))(t68919_ar))(t68914_ar)
    t68921_ar = (((t8548_g))(t68920_ar))(t68911_ar)
    t68922_ar = (((t8548_g))(t68921_ar))(t68910_ar)
    t68923_tp = (((t8548_g))(t68922_ar))(t68906_ar)
    t68924_tp = t5809_g("~(d1 = &0) /\\ ~(d2 = &0) /\\\n     (d1 * u1 = x1) /\\ (d2 * u2 = x2) /\\\n     (d2 * v1 = y1) /\\ (d1 * v2 = y2)\n     ==> ((x1 / y1) * (x2 / y2) = (u1 * u2) / (v1 * v2))")
    t68925_ar = (t68924_tp, t68923_tp)
    l68926_pth_cancel = t9927_g(t68925_ar)
    t68927_ar = t5809_g("(/)")
    l68928_dest_divop = ((t2115_g))(t68927_ar)
    t68929_ar = t5809_g("(*)")
    l68930_dest_mulop = ((t2115_g))(t68929_ar)
    l68931_x1 = t5809_g("x1:real")
    l68932_x2 = t5809_g("x2:real")
    l68933_y1 = t5809_g("y1:real")
    l68934_y2 = t5809_g("y2:real")
    l68935_u1 = t5809_g("u1:real")
    l68936_u2 = t5809_g("u2:real")
    l68937_v1 = t5809_g("v1:real")
    l68938_v2 = t5809_g("v2:real")
    l68939_d1 = t5809_g("d1:real")
    l68940_d2 = t5809_g("d2:real")
    l68983_RAW_REAL_RAT_MUL_CONV = (t68941_a) -> begin
    @nospecialize t68941_a
        t68942_lv = ((l68930_dest_mulop))(t68941_a)
        l68943_r1 = getfield((t68942_lv), 1)
        l68944_r2 = getfield((t68942_lv), 2)
        t68945_lv = ((l68928_dest_divop))(l68943_r1)
        l68946_x1_ = getfield((t68945_lv), 1)
        l68947_y1_ = getfield((t68945_lv), 2)
        t68948_lv = ((l68928_dest_divop))(l68944_r2)
        l68949_x2_ = getfield((t68948_lv), 1)
        l68950_y2_ = getfield((t68948_lv), 2)
        l68951_x1n = t63672_g(l68946_x1_)
        l68952_y1n = t63672_g(l68947_y1_)
        l68953_x2n = t63672_g(l68949_x2_)
        l68954_y2n = t63672_g(l68950_y2_)
        l68955_d1n = bn_gcd_num(l68951_x1n, l68954_y2n)
        l68956_d2n = bn_gcd_num(l68953_x2n, l68952_y1n)
        t68957_bl = bn_eq_slash(l68955_d1n, t949_g)
        t68958_br = false
        if t68957_bl
            t68958_br = bn_eq_slash(l68956_d2n, t949_g)
        end
        t68959_ifr = nothing
        if (t68958_br)
            l68960_th0 = INST(PCons((l68946_x1_, l68931_x1), PCons((l68947_y1_, l68933_y1), PCons((l68949_x2_, l68932_x2), PCons((l68950_y2_, l68934_y2), NIL)))), l68905_pth_nocancel)
            t68961_ar = concl(l68960_th0)
            t68962_ar = rand(t68961_ar)
            l68963_th1 = t6067_g(t64057_g, t68962_ar)
            t68959_ifr = TRANS(l68960_th0, l68963_th1)
        else
            l68964_u1n = bn_quo_num(l68951_x1n, l68955_d1n)
            l68965_u2n = bn_quo_num(l68953_x2n, l68956_d2n)
            l68966_v1n = bn_quo_num(l68952_y1n, l68956_d2n)
            l68967_v2n = bn_quo_num(l68954_y2n, l68955_d1n)
            l68968_u1_ = ((t63682_g))(l68964_u1n)
            l68969_u2_ = ((t63682_g))(l68965_u2n)
            l68970_v1_ = ((t63682_g))(l68966_v1n)
            l68971_v2_ = ((t63682_g))(l68967_v2n)
            l68972_d1_ = ((t63682_g))(l68955_d1n)
            l68973_d2_ = ((t63682_g))(l68956_d2n)
            l68974_th0 = INST(PCons((l68946_x1_, l68931_x1), PCons((l68947_y1_, l68933_y1), PCons((l68949_x2_, l68932_x2), PCons((l68950_y2_, l68934_y2), PCons((l68968_u1_, l68935_u1), PCons((l68970_v1_, l68937_v1), PCons((l68969_u2_, l68936_u2), PCons((l68971_v2_, l68938_v2), PCons((l68972_d1_, l68939_d1), PCons((l68973_d2_, l68940_d2), NIL)))))))))), l68926_pth_cancel)
            t68975_ar = concl(l68974_th0)
            t68976_ar = ((t5817_g))(t68975_ar)
            t68977_ar = ((t64305_g))(t68976_ar)
            l68978_th1 = t6484_g(t68977_ar)
            l68979_th2 = (((t6613_g))(l68974_th0))(l68978_th1)
            t68980_ar = concl(l68979_th2)
            t68981_ar = rand(t68980_ar)
            l68982_th3 = t6067_g(t64057_g, t68981_ar)
            t68959_ifr = TRANS(l68979_th2, l68982_th3)
        end
    return t68959_ifr
end
    t68984_ar = t11246_g(t282_g, PCons(t66058_g, NIL))
    t68985_ar = t5964_g(t68984_ar)
    t68986_ar = ((t6067_g))(t68600_g)
    t68987_ar = (((t5919_g))(t68986_ar))(l68983_RAW_REAL_RAT_MUL_CONV)
    t68988_ar = (((t5919_g))(t68987_ar))(t68985_ar)
    (((t68608_g))(t64057_g))(t68988_ar)
end
# source calc_rat.ml:364:1773559
const t68989_g = let
    t68990_tp = t11320_g(PCons(t63128_g, NIL))
    t68991_tp = t5809_g("x / y = x * inv(y)")
    t68992_ar = (t68991_tp, t68990_tp)
    l68993_pth = t9927_g(t68992_ar)
    t68994_ar = ((t5977_g))(t68782_g)
    t68995_ar = t11246_g(t282_g, PCons(l68993_pth, NIL))
    t68996_ar = (((t5919_g))(t68995_ar))(t68994_ar)
    (((t5919_g))(t68996_ar))(t68901_g)
end
# source calc_rat.ml:375:1773988
const t68997_g = let
    t68998_tp = t11320_g(PCons(t66184_g, NIL))
    t68999_tp = t5809_g("(x / y) pow n = (x pow n) / (y pow n)")
    t69000_ar = (t68999_tp, t68998_tp)
    l69001_pth = t9927_g(t69000_ar)
    t69002_ar = ((t6067_g))(t64235_g)
    t69003_ar = t11246_g(t282_g, PCons(l69001_pth, NIL))
    t69004_ar = ((t5990_g))(t68600_g)
    t69005_ar = (((t5919_g))(t69004_ar))(t69003_ar)
    t69006_ar = (((t5919_g))(t69005_ar))(t69002_ar)
    (((t5930_g))(t64235_g))(t69006_ar)
end
# source calc_rat.ml:388:1774485
const t69007_g = let
    t69008_ar = t11246_g(t282_g, PCons(t13940_g, NIL))
    t69009_ar = ((t5977_g))(t68622_g)
    t69010_ar = ((t5966_g))(t69009_ar)
    t69011_ar = ((t5966_g))(t69010_ar)
    t69012_ar = ((t10225_g))(t63130_g)
    t69013_ar = (((t5919_g))(t69012_ar))(t69011_ar)
    (((t5919_g))(t69013_ar))(t69008_ar)
end
# source calc_rat.ml:393:1774634
const t69014_g = let
    t69015_ar = t11246_g(t282_g, PCons(t13940_g, NIL))
    t69016_ar = ((t5977_g))(t68622_g)
    t69017_ar = ((t5966_g))(t69016_ar)
    t69018_ar = ((t5966_g))(t69017_ar)
    t69019_ar = ((t10225_g))(t63132_g)
    t69020_ar = (((t5919_g))(t69019_ar))(t69018_ar)
    (((t5919_g))(t69020_ar))(t69015_ar)
end
# source calc_rat.ml:402:1775024
const t69021_g = let
    t69022_tp = t5809_g("min x y")
    t69023_c = (t69022_tp, t69014_g)
    t69024_c = PCons(t69023_c, NIL)
    t69025_tp = t5809_g("max x y")
    t69026_c = (t69025_tp, t69007_g)
    t69027_c = PCons(t69026_c, t69024_c)
    t69028_tp = t5809_g("x pow n")
    t69029_c = (t69028_tp, t68997_g)
    t69030_c = PCons(t69029_c, t69027_c)
    t69031_tp = ((t5953_g))(t68989_g)
    t69032_tp = t5809_g("x / y")
    t69033_c = (t69032_tp, t69031_tp)
    t69034_c = PCons(t69033_c, t69030_c)
    t69035_tp = t5809_g("x * y")
    t69036_c = (t69035_tp, t68901_g)
    t69037_c = PCons(t69036_c, t69034_c)
    t69038_tp = t5809_g("x - y")
    t69039_c = (t69038_tp, t68892_g)
    t69040_c = PCons(t69039_c, t69037_c)
    t69041_tp = t5809_g("x + y")
    t69042_c = (t69041_tp, t68797_g)
    t69043_c = PCons(t69042_c, t69040_c)
    t69044_tp = t5809_g("inv(x)")
    t69045_c = (t69044_tp, t68782_g)
    t69046_c = PCons(t69045_c, t69043_c)
    t69047_tp = t5809_g("abs(x)")
    t69048_c = (t69047_tp, t68777_g)
    t69049_c = PCons(t69048_c, t69046_c)
    t69050_tp = t5809_g("real_sgn(x)")
    t69051_c = (t69050_tp, t68735_g)
    t69052_c = PCons(t69051_c, t69049_c)
    t69053_tp = ((t5953_g))(t68754_g)
    t69054_tp = t5809_g("--x")
    t69055_c = (t69054_tp, t69053_tp)
    t69056_c = PCons(t69055_c, t69052_c)
    t69057_tp = t5809_g("x:real = y")
    t69058_c = (t69057_tp, t68702_g)
    t69059_c = PCons(t69058_c, t69056_c)
    t69060_tp = t5809_g("x > y")
    t69061_c = (t69060_tp, t68700_g)
    t69062_c = PCons(t69061_c, t69059_c)
    t69063_tp = t5809_g("x >= y")
    t69064_c = (t69063_tp, t68698_g)
    t69065_c = PCons(t69064_c, t69062_c)
    t69066_tp = t5809_g("x < y")
    t69067_c = (t69066_tp, t68655_g)
    t69068_c = PCons(t69067_c, t69065_c)
    t69069_tp = t5809_g("x <= y")
    t69070_c = (t69069_tp, t68622_g)
    PCons(t69070_c, t69068_c)
end
# source calc_rat.ml:420:1775576
const t69071_g = let
    t69072_ar = ((t11217_g))(nothing)
    t69073_ar = ((t275_g))(t10366_g)
    l69074_gconv_net = t450_g(t69073_ar, t69021_g, t69072_ar)
    ((t10454_g))(l69074_gconv_net)
end
# source calc_rat.ml:425:1775720
const t69075_g = let
    ((t6262_g))(t69071_g)
end
# source calc_rat.ml:427:1775779
const t69076_g = let
    l69084_convlist = (((t339_g))((t69077_a) -> begin
    @nospecialize t69077_a
        l69078_pat = getfield((t69077_a), 1)
        l69079_the_conv = getfield((t69077_a), 2)
        t69080_lv = ((t1829_g))(l69078_pat)
        l69081_c = getfield((t69080_lv), 1)
        l69082_args = getfield((t69080_lv), 2)
        t69083_tp = ((t632_g))(l69082_args)
    return (l69081_c, t69083_tp, l69079_the_conv)
end))(t69021_g)
    (t69085_a) -> begin
    @nospecialize t69085_a
    return t450_g((t69086_a) -> begin
    @nospecialize t69086_a
            return (t69087_a) -> begin
    @nospecialize t69087_a
    return t42807_g(t69086_a, t69085_a)
end
end, l69084_convlist, nothing)
end
end
# source calc_rat.ml:434:1776053
const t69088_g = let
    l69089_cs = t42832_g(nothing)
    t69090_ar = t5809_g("COND: bool -> A -> A -> A")
    t69091_disc = t42817_g(l69089_cs, t69090_ar, Some(1))
    t69092_disc = ((t69076_g))(l69089_cs)
    t42785_g(l69089_cs)
end
# source calc_rat.ml:444:1776483
const t69093_initres = let
    t69094_lv = (((((t50662_g))(t64490_g))(t64500_g))((t63694_g, t68797_g, t68901_g, t68997_g)))(ml_curried(ml_lt, 2))
    l69095_REAL_POLY_NEG_CONV = getfield((t69094_lv), 1)
    l69096_REAL_POLY_ADD_CONV = getfield((t69094_lv), 2)
    l69097_REAL_POLY_SUB_CONV = getfield((t69094_lv), 3)
    l69098_REAL_POLY_MUL_CONV = getfield((t69094_lv), 4)
    l69099_REAL_POLY_POW_CONV = getfield((t69094_lv), 5)
    l69100_REAL_POLY_CONV = getfield((t69094_lv), 6)
    (l69095_REAL_POLY_NEG_CONV, l69096_REAL_POLY_ADD_CONV, l69097_REAL_POLY_SUB_CONV, l69098_REAL_POLY_MUL_CONV, l69099_REAL_POLY_POW_CONV, l69100_REAL_POLY_CONV)
end
const t69101_g = getfield(t69093_initres, 1)
const t69102_g = getfield(t69093_initres, 2)
const t69103_g = getfield(t69093_initres, 3)
const t69104_g = getfield(t69093_initres, 4)
const t69105_g = getfield(t69093_initres, 5)
const t69106_g = getfield(t69093_initres, 6)
# source calc_rat.ml:456:1777079
const t69107_g = let
    l69108_neg_tm = t5809_g("(--):real->real")
    l69109_inv_tm = t5809_g("inv:real->real")
    l69110_add_tm = t5809_g("(+):real->real->real")
    l69111_sub_tm = t5809_g("(-):real->real->real")
    l69112_mul_tm = t5809_g("(*):real->real->real")
    l69113_div_tm = t5809_g("(/):real->real->real")
    l69114_pow_tm = t5809_g("(pow):real->num->real")
    l69115_abs_tm = t5809_g("abs:real->real")
    l69116_max_tm = t5809_g("max:real->real->real")
    l69117_min_tm = t5809_g("min:real->real->real")
    l69118_div_conv = ((t10225_g))(t63128_g)
    t69119_cell = MLRef(nothing)
    t69119_cell[] = (t69120_a) -> begin
    @nospecialize t69120_a
        t69121_ar = is_comb(t69120_a)
        t69122_bl = ml_not(t69121_ar)
        t69123_br = true
        if !(t69122_bl)
            t69123_br = t63694_g(t69120_a)
        end
        t69124_ifr = nothing
        if (t69123_br)
            t69124_ifr = REFL(t69120_a)
        else
            t69125_lv = dest_comb(t69120_a)
            l69126_lop = getfield((t69125_lv), 1)
            l69127_r = getfield((t69125_lv), 2)
            t69128_ifr = nothing
            if (ml_eq(l69126_lop, l69108_neg_tm))
                t69129_ar = ((t69119_cell[]))(l69127_r)
                l69130_th1 = (((t5853_g))(l69126_lop))(t69129_ar)
                t69131_ar = concl(l69130_th1)
                t69132_ar = rand(t69131_ar)
                t69133_ar = ((t69101_g))(t69132_ar)
                t69128_ifr = TRANS(l69130_th1, t69133_ar)
            else
                t69134_ifr = nothing
                if (ml_eq(l69126_lop, l69109_inv_tm))
                    t69135_ar = ((t69119_cell[]))(l69127_r)
                    l69136_th1 = (((t5853_g))(l69126_lop))(t69135_ar)
                    t69137_ar = concl(l69136_th1)
                    t69138_ar = rand(t69137_ar)
                    t69139_ar = (((t5964_g))(t68782_g))(t69138_ar)
                    t69134_ifr = TRANS(l69136_th1, t69139_ar)
                else
                    t69140_ifr = nothing
                    if (ml_eq(l69126_lop, l69115_abs_tm))
                        t69141_ar = ((t69119_cell[]))(l69127_r)
                        t69140_ifr = (((t5853_g))(l69126_lop))(t69141_ar)
                    else
                        t69142_ar = is_comb(l69126_lop)
                        t69143_ifr = nothing
                        if (ml_not(t69142_ar))
                            t69143_ifr = REFL(t69120_a)
                        else
                            t69144_lv = dest_comb(l69126_lop)
                            l69145_op = getfield((t69144_lv), 1)
                            l69146_l = getfield((t69144_lv), 2)
                            t69147_ifr = nothing
                            if (ml_eq(l69145_op, l69114_pow_tm))
                                t69148_ar = ((t69119_cell[]))(l69146_l)
                                t69149_ar = (((t5853_g))(l69145_op))(t69148_ar)
                                l69150_th1 = t5860_g(t69149_ar, l69127_r)
                                t69151_ar = concl(l69150_th1)
                                t69152_ar = rand(t69151_ar)
                                t69153_ar = (((t5964_g))(t69105_g))(t69152_ar)
                                t69147_ifr = TRANS(l69150_th1, t69153_ar)
                            else
                                t69154_bl = ml_eq(l69145_op, l69110_add_tm)
                                t69155_br = true
                                if !(t69154_bl)
                                    t69156_bl = ml_eq(l69145_op, l69112_mul_tm)
                                    t69157_br = true
                                    if !(t69156_bl)
                                        t69157_br = ml_eq(l69145_op, l69111_sub_tm)
                                    end
                                    t69155_br = t69157_br
                                end
                                t69158_ifr = nothing
                                if (t69155_br)
                                    t69159_tp = ((t69119_cell[]))(l69127_r)
                                    t69160_ar = ((t69119_cell[]))(l69146_l)
                                    t69161_tp = (((t5853_g))(l69145_op))(t69160_ar)
                                    t69162_ar = (t69161_tp, t69159_tp)
                                    l69163_th1 = MK_COMB(t69162_ar)
                                    t69164_ifr = nothing
                                    if (ml_eq(l69145_op, l69110_add_tm))
                                        t69164_ifr = t69102_g
                                    else
                                        t69165_ifr = nothing
                                        if (ml_eq(l69145_op, l69112_mul_tm))
                                            t69165_ifr = t69104_g
                                        else
                                            t69165_ifr = t69103_g
                                        end
                                        t69164_ifr = t69165_ifr
                                    end
                                    l69166_fn = t69164_ifr
                                    t69167_ar = concl(l69163_th1)
                                    t69168_ar = rand(t69167_ar)
                                    t69169_ar = ((l69166_fn))(t69168_ar)
                                    t69158_ifr = TRANS(l69163_th1, t69169_ar)
                                else
                                    t69170_ifr = nothing
                                    if (ml_eq(l69145_op, l69113_div_tm))
                                        l69171_th1 = ((l69118_div_conv))(t69120_a)
                                        t69172_ar = concl(l69171_th1)
                                        t69173_ar = rand(t69172_ar)
                                        t69174_ar = ((t69119_cell[]))(t69173_ar)
                                        t69170_ifr = TRANS(l69171_th1, t69174_ar)
                                    else
                                        t69175_bl = ml_eq(l69145_op, l69117_min_tm)
                                        t69176_br = true
                                        if !(t69175_bl)
                                            t69176_br = ml_eq(l69145_op, l69116_max_tm)
                                        end
                                        t69177_ifr = nothing
                                        if (t69176_br)
                                            t69178_tp = ((t69119_cell[]))(l69127_r)
                                            t69179_ar = ((t69119_cell[]))(l69146_l)
                                            t69180_tp = (((t5853_g))(l69145_op))(t69179_ar)
                                            t69181_ar = (t69180_tp, t69178_tp)
                                            t69177_ifr = MK_COMB(t69181_ar)
                                        else
                                            t69177_ifr = REFL(t69120_a)
                                        end
                                        t69170_ifr = t69177_ifr
                                    end
                                    t69158_ifr = t69170_ifr
                                end
                                t69147_ifr = t69158_ifr
                            end
                            t69143_ifr = t69147_ifr
                        end
                        t69140_ifr = t69143_ifr
                    end
                    t69134_ifr = t69140_ifr
                end
                t69128_ifr = t69134_ifr
            end
            t69124_ifr = t69128_ifr
        end
    return t69124_ifr
end
    t69119_cell[]
end
# source calc_rat.ml:503:1779042
const t69182_initres = let
    t69183_c = ((t6377_g))(t64429_g)
    t69184_ar = PCons(t69183_c, NIL)
    t69185_ar = t11320_g(t69184_ar)
    t69186_c = ((t6377_g))(t64392_g)
    t69187_ar = PCons(t69186_c, NIL)
    t69188_ar = t11326_g(t69187_ar)
    t69189_c = ((t6377_g))(t63059_g)
    t69190_c = PCons(t69189_c, NIL)
    t69191_c = ((t6377_g))(t63058_g)
    t69192_c = PCons(t69191_c, t69190_c)
    t69193_c = ((t6377_g))(t63056_g)
    t69194_ar = PCons(t69193_c, t69192_c)
    t69195_ar = t11320_g(t69194_ar)
    t69196_ar = t11320_g(PCons(t43829_g, PCons(t43759_g, NIL)))
    t69197_ar = (((t8548_g))(t69196_ar))(t69195_ar)
    t69198_ar = (((t8548_g))(t69197_ar))(t69188_ar)
    t69199_ar = (((t8548_g))(t69198_ar))(t69185_ar)
    t69200_tp = (((t8548_g))(t69199_ar))(t65434_g)
    t69201_tp = t5809_g("(!x. &0 * x = &0) /\\\n     (!x y z. (x + y = x + z) <=> (y = z)) /\\\n     (!w x y z. (w * y + x * z = w * z + x * y) <=> (w = x) \\/ (y = z))")
    t69202_ar = (t69201_tp, t69200_tp)
    l69203_REAL_INTEGRAL = t9927_g(t69202_ar)
    t69204_ar = t5809_g("~(&1 = &0)")
    t69205_c = ((t65320_g))(t69204_ar)
    t69206_c = PCons(t69205_c, NIL)
    t69207_c = PCons(t63765_g, t69206_c)
    t69208_ar = PCons(t66042_g, t69207_c)
    t69209_ar = t17435_g(t69208_ar)
    t69210_c = ((t6377_g))(t64392_g)
    t69211_ar = PCons(t69210_c, NIL)
    t69212_ar = (((t301_g))(t5990_g))(t5977_g)
    t69213_ar = t11311_g(t69212_ar, t69211_ar)
    t69214_ar = ((t8574_g))(t9225_g)
    t69215_ar = (((t8548_g))(t69214_ar))(t69213_ar)
    t69216_tp = (((t8548_g))(t69215_ar))(t69209_ar)
    t69217_tp = t5809_g("!x y:real. ~(x = y) <=> ?z. (x - y) * z = &1")
    t69218_ar = (t69217_tp, t69216_tp)
    l69219_REAL_RABINOWITSCH = t9927_g(t69218_ar)
    l69220_init = t11246_g(t6261_g, PCons(t68455_g, NIL))
    l69221_real_ty = t5802_g("real")
    t69222_tp = t5809_g("(pow):real->num->real")
    t69223_tp = t5809_g("(/):real->real->real")
    t69224_tp = t5809_g("(*):real->real->real")
    t69225_tp = t5809_g("(inv):real->real")
    t69226_tp = t5809_g("(-):real->real->real")
    t69227_tp = t5809_g("(+):real->real->real")
    t69228_tp = t5809_g("(--):real->real")
    t69229_ar = (t63710_g, t63723_g, t68702_g, t69228_tp, t69227_tp, t69226_tp, t69225_tp, t69224_tp, t69223_tp, t69222_tp, l69203_REAL_INTEGRAL, l69219_REAL_RABINOWITSCH, t69107_g)
    t69230_lv = ((t51534_g))(t69229_ar)
    l69231_pure = getfield((t69230_lv), 1)
    l69232_ideal = getfield((t69230_lv), 2)
    t69244_lv = ((t69233_a) -> begin
    @nospecialize t69233_a
        l69234_th = ((l69220_init))(t69233_a)
        t69235_ar = concl(l69234_th)
        t69236_ar = rand(t69235_ar)
        t69237_ar = ((l69231_pure))(t69236_ar)
        t69238_ar = t5870_g(l69234_th)
    return EQ_MP(t69238_ar, t69237_ar)
end, (t69239_a) -> begin
    @nospecialize t69239_a
        return (t69240_a) -> begin
    @nospecialize t69240_a
            t69243_ifr = nothing
            if (t592_g((t69241_a) -> begin
    @nospecialize t69241_a
                t69242_ar = type_of(t69241_a)
    return ml_eq(t69242_ar, l69221_real_ty)
end, PCons(t69240_a, t69239_a)))
                t69243_ifr = (((l69232_ideal))(t69239_a))(t69240_a)
            else
                t69243_ifr = ml_failwith("real_ideal_cofactors: not all terms have type :real")
            end
    return t69243_ifr
end
end)
    l69245_REAL_RING = getfield((t69244_lv), 1)
    l69246_real_ideal_cofactors = getfield((t69244_lv), 2)
    (l69245_REAL_RING, l69246_real_ideal_cofactors)
end
const t69247_g = getfield(t69182_initres, 1)
const t69248_g = getfield(t69182_initres, 2)
# source calc_rat.ml:537:1780695
const t69249_g = let
    t69250_ar = t5809_g("( + ):real->real->real")
    l69251_mk_add = ((t2126_g))(t69250_ar)
    t69252_ar = t5809_g("( * ):real->real->real")
    l69253_mk_mul = ((t2126_g))(t69252_ar)
    (t69254_a) -> begin
    @nospecialize t69254_a
        return (t69255_a) -> begin
    @nospecialize t69255_a
            l69256_cfs = (((t69248_g))(t69254_a))(t69255_a)
            t69257_ar = t384_g(l69253_mk_mul, l69256_cfs, t69254_a)
            l69258_tm_ = t476_g(l69251_mk_add, t69257_ar)
            l69259_th = ((t69107_g))(t69255_a)
            l69260_th_ = ((t69107_g))(l69258_tm_)
            t69261_ar = t5870_g(l69260_th_)
    return TRANS(l69259_th, t69261_ar)
end
end
end
# source calc_rat.ml:550:1781266
function t69262_g(t69263_a)
    @nospecialize t69263_a
    return ((t65223_g))((t63723_g, t68702_g, t68698_g, t68700_g, t69107_g, t69101_g, t69102_g, t69104_g, t69263_a))
end
# source calc_rat.ml:557:1781476
const t69264_g = let
    l69265_init = t11246_g(t6261_g, PCons(t68455_g, NIL))
    l69266_pure = t69262_g(t64867_g)
    (t69267_a) -> begin
    @nospecialize t69267_a
        t69268_tryr = nothing
        try
            l69270_th = ((l69265_init))(t69267_a)
            t69271_ar = concl(l69270_th)
            t69272_ar = rand(t69271_ar)
            t69273_ar = ((l69266_pure))(t69272_ar)
            t69274_ar = t5870_g(l69270_th)
            t69268_tryr = EQ_MP(t69274_ar, t69273_ar)
        catch t69275_exn
            if !(t69275_exn isa MLException); rethrow(); end
            t69269_tryd = false
            if !t69269_tryd
                l69276_m = nothing
                if ((t69275_exn) isa HolError)
                    l69276_m = getfield((t69275_exn), :message)
                    t69277_ar = ml_string_concat(": ", l69276_m)
                    t69278_ar = ((t4043_g))(t69267_a)
                    t69279_ar = ml_string_concat(t69278_ar, t69277_ar)
                    t69280_ar = ml_string_concat("REAL_ARITH ", t69279_ar)
                    t69268_tryr = ml_failwith(t69280_ar)
                    t69269_tryd = true
                end
            end
            if !t69269_tryd; rethrow(); end
        end
    return t69268_tryr
end
end
# source calc_rat.ml:566:1781776
const t69281_g = let
    ((t8871_g))(t69264_g)
end
# source calc_rat.ml:580:1782701
function t69282_g(t69283_a, t69284_a, t69285_a, t69286_a)
    @nospecialize t69283_a
    @nospecialize t69284_a
    @nospecialize t69285_a
    @nospecialize t69286_a
    l69287_f_tm = mk_const(("F", NIL))
    l69297_is_rel = (t69288_a) -> begin
    @nospecialize t69288_a
        t69289_scrut = t69288_a
        t69290_m = nothing
        t69291_md = false
        if !t69291_md
            l69292_s = nothing
            l69293_l = nothing
            if (((t69289_scrut) isa Application) && (((getfield((t69289_scrut), :fn)) isa Application) && ((getfield((getfield((t69289_scrut), :fn)), :fn)) isa Constant)))
                l69292_s = getfield((getfield((getfield((t69289_scrut), :fn)), :fn)), :name)
                l69293_l = getfield((getfield((t69289_scrut), :fn)), :arg)
                t69294_bl = t764_g(l69292_s, t69284_a)
                t69295_br = false
                if t69294_bl
                    t69296_ar = type_of(l69293_l)
                    t69295_br = ml_eq(t69296_ar, t69283_a)
                end
                t69290_m = t69295_br
                t69291_md = true
            end
        end
        if !t69291_md
            t69290_m = false
            t69291_md = true
        end
        if !t69291_md
            throw(Match_failure("calc_rat.ml", 583, 4))
        end
    return t69290_m
end
    t69298_cell = MLRef(nothing)
    t69298_cell[] = (t69299_a) -> begin
    @nospecialize t69299_a
        t69300_ifr = nothing
        if (t2153_g(t69299_a))
            t69301_ar = rand(t69299_a)
            t69300_ifr = ((t69298_cell[]))(t69301_ar)
        else
            t69302_bl = ((t2139_g))(t69299_a)
            t69303_br = true
            if !(t69302_bl)
                t69304_bl = ((t2150_g))(t69299_a)
                t69305_br = true
                if !(t69304_bl)
                    t69306_bl = ((t2142_g))(t69299_a)
                    t69307_br = true
                    if !(t69306_bl)
                        t69307_br = t6432_g(t69299_a)
                    end
                    t69305_br = t69307_br
                end
                t69303_br = t69305_br
            end
            t69308_ifr = nothing
            if (t69303_br)
                t69309_ar = ((t5817_g))(t69299_a)
                t69310_bl = ((t69298_cell[]))(t69309_ar)
                t69311_br = false
                if t69310_bl
                    t69312_ar = rand(t69299_a)
                    t69311_br = ((t69298_cell[]))(t69312_ar)
                end
                t69308_ifr = t69311_br
            else
                t69308_ifr = ((l69297_is_rel))(t69299_a)
            end
            t69300_ifr = t69308_ifr
        end
    return t69300_ifr
end
    t69313_cell = MLRef(nothing)
    t69313_cell[] = (t69314_a) -> begin
    @nospecialize t69314_a
        return (t69315_a) -> begin
    @nospecialize t69315_a
            t69316_ifr = nothing
            if (((t43361_g))(t69314_a))
                t69316_ifr = t69315_a
            else
                t69317_scrut = ((t1829_g))(t69314_a)
                t69318_m = nothing
                t69319_md = false
                if !t69319_md
                    l69320_s = nothing
                    l69321_args = nothing
                    if ((getfield((t69317_scrut), 1)) isa Constant)
                        l69320_s = getfield((getfield((t69317_scrut), 1)), :name)
                        l69321_args = getfield((t69317_scrut), 2)
                        if (t764_g(l69320_s, t69285_a))
                            t69318_m = t450_g(t69313_cell[], l69321_args, t69315_a)
                            t69319_md = true
                        end
                    end
                end
                if !t69319_md
                    t69318_m = t777_g(t69314_a, t69315_a)
                    t69319_md = true
                end
                if !t69319_md
                    throw(Match_failure("calc_rat.ml", 593, 4))
                end
                t69316_ifr = t69318_m
            end
    return t69316_ifr
end
end
    t69322_cell = MLRef(nothing)
    t69322_cell[] = (t69323_a) -> begin
    @nospecialize t69323_a
        return (t69324_a) -> begin
    @nospecialize t69324_a
            t69325_ifr = nothing
            if (t2153_g(t69323_a))
                t69326_ar = rand(t69323_a)
                t69325_ifr = (((t69322_cell[]))(t69326_ar))(t69324_a)
            else
                t69327_bl = ((t2139_g))(t69323_a)
                t69328_br = true
                if !(t69327_bl)
                    t69329_bl = ((t2150_g))(t69323_a)
                    t69330_br = true
                    if !(t69329_bl)
                        t69331_bl = ((t2142_g))(t69323_a)
                        t69332_br = true
                        if !(t69331_bl)
                            t69332_br = t6432_g(t69323_a)
                        end
                        t69330_br = t69332_br
                    end
                    t69328_br = t69330_br
                end
                t69333_ifr = nothing
                if (t69328_br)
                    t69334_ar = rand(t69323_a)
                    t69335_ar = (((t69322_cell[]))(t69334_ar))(t69324_a)
                    t69336_ar = ((t5817_g))(t69323_a)
                    t69333_ifr = (((t69322_cell[]))(t69336_ar))(t69335_ar)
                else
                    t69337_ifr = nothing
                    if (((l69297_is_rel))(t69323_a))
                        t69338_ar = rand(t69323_a)
                        t69339_ar = (((t69313_cell[]))(t69338_ar))(t69324_a)
                        t69340_ar = ((t5817_g))(t69323_a)
                        t69337_ifr = (((t69313_cell[]))(t69340_ar))(t69339_ar)
                    else
                        t69337_ifr = t69324_a
                    end
                    t69333_ifr = t69337_ifr
                end
                t69325_ifr = t69333_ifr
            end
    return t69325_ifr
end
end
    t69341_cell = MLRef(nothing)
    t69341_cell[] = (t69342_a) -> begin
    @nospecialize t69342_a
        return (t69343_a) -> begin
    @nospecialize t69343_a
            t69347_lv = t653_g((t69344_a) -> begin
    @nospecialize t69344_a
                l69345_a = getfield((t69344_a), 2)
                t69346_ar = (((t289_g))(t764_g))(t69342_a)
    return t620_g(t69346_ar, l69345_a)
end, t69343_a)
            l69348_tths1 = getfield((t69347_lv), 1)
            l69349_tths2 = getfield((t69347_lv), 2)
            t69350_ifr = nothing
            if (ml_eq(l69348_tths1, NIL))
                t69350_ifr = NIL
            else
                t69351_ar = (((t301_g))(t783_g))(ml_snd)
                t69352_ar = t450_g(t69351_ar, l69348_tths1, t69342_a)
                t69353_ar = (((t69341_cell[]))(t69352_ar))(l69349_tths2)
                t69354_ar = (((t339_g))(ml_fst))(l69348_tths1)
                t69350_ifr = ml_append_list(t69354_ar, t69353_ar)
            end
    return t69350_ifr
end
end
    t69355_ar = (((t301_g))(ml_not))(t2144_g)
    t69356_ar = (((t301_g))(t69355_ar))(concl)
    t69357_ar = ((t425_g))(t69356_ar)
    t69358_ar = (((t301_g))(t9046_g))(t69357_ar)
    t69359_ar = t9571_g(t69358_ar)
    t69360_ar = ((t8574_g))(t69359_ar)
    l69361_full = (((t8548_g))(t69360_ar))(t69286_a)
    return (t69362_a) -> begin
    @nospecialize t69362_a
        l69365_g = t69362_a
        l69363_asl = getfield((t69362_a), 1)
        l69364_w = getfield((t69362_a), 2)
        t69366_ar = (((t339_g))(ml_snd))(l69363_asl)
        t69367_ar = (((t301_g))(ml_not))(t2144_g)
        t69368_ar = (((t301_g))(t69367_ar))(concl)
        l69369_ths = t640_g(t69368_ar, t69366_ar)
        t69370_ar = (((t301_g))(t69298_cell[]))(concl)
        t69371_ar = t640_g(t69370_ar, l69369_ths)
        l69375_tths = (((t339_g))((t69372_a) -> begin
    @nospecialize t69372_a
            t69373_ar = concl(t69372_a)
            t69374_tp = (((t69322_cell[]))(t69373_ar))(NIL)
    return (t69372_a, t69374_tp)
end))(t69371_ar)
        t69376_ar = (((t69322_cell[]))(l69364_w))(NIL)
        l69377_rel = (((t69341_cell[]))(t69376_ar))(l69375_tths)
        t69378_ar = ((t632_g))(l69369_ths)
        t69379_ar = ((t632_g))(l69377_rel)
        t69380_bl = ml_eq(t69379_ar, t69378_ar)
        t69381_br = true
        if !(t69380_bl)
            t69381_br = t620_g((t69382_a) -> begin
    @nospecialize t69382_a
                t69383_ar = concl(t69382_a)
    return ml_eq(t69383_ar, l69287_f_tm)
end, l69369_ths)
        end
        t69384_ifr = nothing
        if (t69381_br)
            t69384_ifr = ((l69361_full))(l69365_g)
        else
            t69385_tryr = nothing
            try
                t69387_ar = t8592_g(t9046_g, l69377_rel)
                t69385_tryr = ((((t8548_g))(t69387_ar))(t69286_a))(l69365_g)
            catch t69388_exn
                if !(t69388_exn isa MLException); rethrow(); end
                t69386_tryd = false
                if !t69386_tryd
                    if ((t69388_exn) isa HolError)
                        t69385_tryr = ((l69361_full))(l69365_g)
                        t69386_tryd = true
                    end
                end
                if !t69386_tryd; rethrow(); end
            end
            t69384_ifr = t69385_tryr
        end
    return t69384_ifr
end
end
function t69282_g(t69389_a)
    @nospecialize t69389_a
    return (t69390_a) -> begin
    @nospecialize t69390_a
        return (t69391_a) -> begin
    @nospecialize t69391_a
        return (t69392_a) -> begin
    @nospecialize t69392_a
        return t69282_g(t69389_a, t69390_a, t69391_a, t69392_a)
end
end
end
end
# source calc_rat.ml:617:1784282
const t69393_g = let
    t69394_ar = t5802_g("real")
    t69282_g(t69394_ar, PCons("=", PCons("real_lt", PCons("real_le", PCons("real_gt", PCons("real_ge", NIL))))), PCons("real_add", PCons("real_sub", PCons("real_mul", PCons("real_neg", PCons("real_abs", PCons("real_max", PCons("real_min", PCons("real_pow", PCons("real_div", PCons("real_inv", PCons("real_of_num", NIL))))))))))), t69281_g)
end
# source calc_rat.ml:627:1784790
const t69395_g = let
    t69396_tp = t17435_g(PCons(t63050_g, PCons(t63048_g, NIL)))
    t69397_tp = t5809_g("!x y:real. x <= y <=> (!z. y <= z ==> x <= z)")
    t69398_ar = (t69397_tp, t69396_tp)
    t9927_g(t69398_ar)
end
# source calc_rat.ml:631:1784915
const t69399_g = let
    t69400_ar = t5809_g("y + (x - y) / &2")
    t69401_ar = ((t6794_g))(t69400_ar)
    t69402_ar = (((t301_g))(t9046_g))(t69401_ar)
    t69403_ar = t9477_g(t69402_ar)
    t69404_ar = ((t8574_g))(t9225_g)
    t69405_ar = (((t8548_g))(t69404_ar))(t9062_g)
    t69406_ar = (((t8549_g))(t69405_ar))(PCons(t69281_g, PCons(t8567_g, NIL)))
    t69407_ar = (((t8548_g))(t69406_ar))(t69403_ar)
    t69408_tp = (((t8548_g))(t69407_ar))(t69281_g)
    t69409_tp = t5809_g("!x y:real. x <= y <=> (!z. y < z ==> x <= z)")
    t69410_ar = (t69409_tp, t69408_tp)
    t9927_g(t69410_ar)
end
# source calc_rat.ml:636:1785132
const t69411_g = let
    t69412_ar = t5809_g("y + (x - y) / &2")
    t69413_ar = ((t6794_g))(t69412_ar)
    t69414_ar = (((t301_g))(t9046_g))(t69413_ar)
    t69415_ar = t9477_g(t69414_ar)
    t69416_ar = ((t8574_g))(t9225_g)
    t69417_ar = (((t8548_g))(t69416_ar))(t9062_g)
    t69418_ar = (((t8549_g))(t69417_ar))(PCons(t69281_g, PCons(t8567_g, NIL)))
    t69419_ar = (((t8548_g))(t69418_ar))(t69415_ar)
    t69420_tp = (((t8548_g))(t69419_ar))(t69281_g)
    t69421_tp = t5809_g("!x y:real. x <= y <=> (!z. y < z ==> x < z)")
    t69422_ar = (t69421_tp, t69420_tp)
    t9927_g(t69422_ar)
end
# source calc_rat.ml:645:1785588
const t69423_g = let
    t69424_ar = (((t301_g))(t43361_g))(rand)
    t69425_ar = (((t301_g))(t69424_ar))(rand)
    t69426_ar = ((t425_g))(t69425_ar)
    t69427_ar = ((t6377_g))(t66174_g)
    t69428_ar = ((t10225_g))(t69427_ar)
    t69429_ar = (((t301_g))(t69428_ar))(t69426_ar)
    t69430_ar = t5809_g("inv((x:real) pow n)")
    t69431_ar = t10366_g(t69430_ar, t69429_ar, t2471_g)
    t69432_ar = ((t10286_g))(false)
    t69433_ar = (((t301_g))(t69432_ar))(t6839_g)
    l69434_norm_net = t450_g(t69433_ar, PCons(t11530_g, PCons(t11533_g, PCons(t63128_g, PCons(t65953_g, PCons(t66136_g, PCons(t66192_g, NIL)))))), t69431_ar)
    t69435_ar = t5809_g("(T ==> p) <=> p")
    t69436_c = ((t14044_g))(t69435_ar)
    t69437_ar = PCons(t69436_c, NIL)
    t69438_ar = t11246_g(t282_g, t69437_ar)
    t69439_ar = ((t5990_g))(t69075_g)
    t69440_ar = (((t5919_g))(t69439_ar))(t69438_ar)
    t69441_ar = t5964_g(t69440_ar)
    t69442_ar = t5809_g("~(x pow n = &0) <=>\n        ~((x:real) = &0) \\/ (&n = &0) \\/ ~(x pow n = &0)")
    t69443_c = t17440_g(PCons(t66437_g, PCons(t63056_g, NIL)), t69442_ar)
    t69444_ar = PCons(t69443_c, NIL)
    t69445_ar = t11246_g(t5964_g, t69444_ar)
    t69446_ar = ((t5990_g))(t69445_ar)
    l69447_easy_nz_conv = (((t5919_g))(t69446_ar))(t69441_ar)
    t69448_ar = t5809_g("x < y <=> x < y /\\ ~(x = y)")
    t69449_c = ((t69264_g))(t69448_ar)
    t69450_ar = PCons(t69449_c, NIL)
    t69451_ar = t11258_g(t69450_ar)
    t69452_ar = t5809_g("(/\\)")
    t69453_ar = (((t6266_g))(t69452_ar))(t15564_g)
    t69454_ar = ((t10454_g))(l69434_norm_net)
    t69455_ar = ((t6264_g))(t69454_ar)
    t69456_ar = ((t6264_g))(t5839_g)
    t69457_ar = (((t5919_g))(t69456_ar))(t50553_g)
    t69458_ar = (((t5919_g))(t69457_ar))(t69455_ar)
    t69459_ar = (((t5919_g))(t69458_ar))(t15058_g)
    t69460_ar = (((t5919_g))(t69459_ar))(t69453_ar)
    t69461_ar = (((t5919_g))(t69460_ar))(t15066_g)
    l69462_prenex_conv = (((t5919_g))(t69461_ar))(t69451_ar)
    t69463_ar = (((t5919_g))(t15053_g))(t15211_g)
    l69464_setup_conv = (((t5919_g))(t69463_ar))(t14484_g)
    l69469_core_rule = (t69465_a) -> begin
    @nospecialize t69465_a
        t69466_tryr = nothing
        try
            t69466_tryr = ((t69247_g))(t69465_a)
        catch t69468_exn
            if !(t69468_exn isa MLException); rethrow(); end
            t69467_tryd = false
            if !t69467_tryd
                if ((t69468_exn) isa HolError)
                    t69466_tryr = ((t69264_g))(t69465_a)
                    t69467_tryd = true
                end
            end
            if !t69467_tryd; rethrow(); end
        end
    return t69466_tryr
end
    l69470_inv_tm = t5809_g("inv:real->real")
    t69471_ar = t5809_g("(/):real->real->real")
    l69472_is_div = ((t2106_g))(t69471_ar)
    l69483_is_inv = (t69473_a) -> begin
    @nospecialize t69473_a
        t69474_bl = ((l69472_is_div))(t69473_a)
        t69475_br = true
        if !(t69474_bl)
            t69476_bl = is_comb(t69473_a)
            t69477_br = false
            if t69476_bl
                t69478_ar = rator(t69473_a)
                t69477_br = ml_eq(t69478_ar, l69470_inv_tm)
            end
            t69475_br = t69477_br
        end
        t69479_bl = t69475_br
        t69480_br = false
        if t69479_bl
            t69481_ar = rand(t69473_a)
            t69482_ar = t63694_g(t69481_ar)
            t69480_br = ml_not(t69482_ar)
        end
    return t69480_br
end
    l69509_BASIC_REAL_FIELD = (t69484_a) -> begin
    @nospecialize t69484_a
        l69488_is_freeinv = (t69485_a) -> begin
    @nospecialize t69485_a
            t69486_bl = ((l69483_is_inv))(t69485_a)
            t69487_br = false
            if t69486_bl
                t69487_br = t2027_g(t69485_a, t69484_a)
            end
    return t69487_br
end
        t69489_ar = (((t2061_g))(l69488_is_freeinv))(t69484_a)
        t69490_ar = (((t339_g))(rand))(t69489_ar)
        l69491_itms = t918_g(t69490_ar)
        l69494_hyps = (((t339_g))((t69492_a) -> begin
    @nospecialize t69492_a
            t69493_ar = (((t6794_g))(t69492_a))(t66042_g)
    return t6333_g(l69447_easy_nz_conv, t69493_ar)
end))(l69491_itms)
        l69499_tm_ = t450_g((t69495_a) -> begin
    @nospecialize t69495_a
            return (t69496_a) -> begin
    @nospecialize t69496_a
                t69497_tp = concl(t69495_a)
                t69498_ar = (t69497_tp, t69496_a)
    return ((t6612_g))(t69498_ar)
end
end, l69494_hyps, t69484_a)
        l69500_th1 = ((l69464_setup_conv))(l69499_tm_)
        t69501_ar = concl(l69500_th1)
        t69502_ar = rand(t69501_ar)
        l69503_cjs = ((t2141_g))(t69502_ar)
        l69504_ths = (((t339_g))(l69469_core_rule))(l69503_cjs)
        t69505_ar = t476_g(t6508_g, l69504_ths)
        t69506_ar = t5870_g(l69500_th1)
        l69507_th2 = EQ_MP(t69506_ar, t69505_ar)
        t69508_ar = ((t289_g))(t6613_g)
    return t463_g(t69508_ar, l69494_hyps, l69507_th2)
end
    (t69510_a) -> begin
    @nospecialize t69510_a
        l69511_th0 = ((l69462_prenex_conv))(t69510_a)
        t69512_ar = concl(l69511_th0)
        l69513_tm0 = rand(t69512_ar)
        t69514_lv = ((t2146_g))(l69513_tm0)
        l69515_avs = getfield((t69514_lv), 1)
        l69516_bod = getfield((t69514_lv), 2)
        l69517_th1 = ((l69464_setup_conv))(l69516_bod)
        t69518_ar = concl(l69517_th1)
        t69519_ar = rand(t69518_ar)
        t69520_ar = ((t2141_g))(t69519_ar)
        l69521_ths = (((t339_g))(l69509_BASIC_REAL_FIELD))(t69520_ar)
        t69522_ar = t476_g(t6508_g, l69521_ths)
        t69523_ar = t5870_g(l69517_th1)
        t69524_ar = EQ_MP(t69523_ar, t69522_ar)
        t69525_ar = (((t6920_g))(l69515_avs))(t69524_ar)
        t69526_ar = t5870_g(l69511_th0)
    return EQ_MP(t69526_ar, t69525_ar)
end
end
# source calc_rat.ml:698:1787851
const t69527_g = let
    t69528_ar = t5809_g("&0 < &1 + abs x")
    t69529_c = ((t69264_g))(t69528_ar)
    t69530_c = PCons(t69529_c, NIL)
    t69531_ar = PCons(t66404_g, t69530_c)
    t69532_ar = t11388_g(t69531_ar)
    t69533_ar = t5809_g("abs(&1 + abs x) = &1 + abs x")
    t69534_c = ((t69264_g))(t69533_ar)
    t69535_c = PCons(t69534_c, NIL)
    t69536_ar = PCons(t66132_g, t69535_c)
    t69537_ar = t11320_g(t69536_ar)
    t69538_ar = (((t8548_g))(t9225_g))(t69537_ar)
    t69539_ar = (((t8548_g))(t69538_ar))(t69532_ar)
    t69540_tp = (((t8548_g))(t69539_ar))(t69281_g)
    t69541_tp = t5809_g("!x. abs(x / (&1 + abs x)) < &1")
    t69542_ar = (t69541_tp, t69540_tp)
    t9927_g(t69542_ar)
end
# source calc_rat.ml:705:1788092
const t69543_g = let
    t69544_ar = t5809_g("&0 < &1 + abs x")
    t69545_c = ((t69264_g))(t69544_ar)
    t69546_c = PCons(t69545_c, NIL)
    t69547_ar = PCons(t66404_g, t69546_c)
    t69548_ar = t11388_g(t69547_ar)
    t69549_ar = t5809_g("a / b * c:real = (a * c) / b")
    t69550_c = ((t69264_g))(t69549_ar)
    t69551_ar = PCons(t69550_c, NIL)
    t69552_ar = t11326_g(t69551_ar)
    t69553_ar = t5809_g("&0 < &1 + abs x")
    t69554_c = ((t69264_g))(t69553_ar)
    t69555_c = PCons(t69554_c, NIL)
    t69556_ar = PCons(t66398_g, t69555_c)
    t69557_ar = t11388_g(t69556_ar)
    t69558_ar = t5809_g("abs(&1 + abs x) = &1 + abs x")
    t69559_c = ((t69264_g))(t69558_ar)
    t69560_c = PCons(t69559_c, NIL)
    t69561_ar = PCons(t66132_g, t69560_c)
    t69562_ar = t11320_g(t69561_ar)
    t69563_ar = ((t8574_g))(t9225_g)
    t69564_ar = t5809_g("(!x y. P x y /\\ P y x) <=> (!x y. P x y)")
    t69565_c = t17440_g(NIL, t69564_ar)
    t69566_ar = PCons(t69565_c, NIL)
    t69567_ar = t11320_g(t69566_ar)
    t69568_c = t5809_g("x:real")
    t69569_c = PCons(t69568_c, NIL)
    t69570_c = t5809_g("y:real")
    t69571_ar = PCons(t69570_c, t69569_c)
    t69573_ar = t8592_g((t69572_a) -> begin
    @nospecialize t69572_a
    return ((t9106_g))((t69572_a, t69572_a))
end, t69571_ar)
    t69574_ar = t5809_g("&0 < &1 + abs x")
    t69575_c = ((t69264_g))(t69574_ar)
    t69576_c = PCons(t69575_c, PCons(t63765_g, NIL))
    t69577_ar = PCons(t66398_g, t69576_c)
    t69578_ar = t11388_g(t69577_ar)
    t69579_ar = t5809_g("(&0 < x' <=> &0 < x) /\\ (&0 < y' <=> &0 < y) /\\\n    (abs x' < abs y' <=> abs x < abs y) /\\ (abs y' < abs x' <=> abs y < abs x)\n    ==> (x' < y' <=> x < y)")
    t69580_ar = ((t69264_g))(t69579_ar)
    t69581_ar = t9360_g(t69580_ar)
    t69582_ar = ((t8574_g))(t9225_g)
    t69583_ar = (((t8548_g))(t69582_ar))(t69581_ar)
    t69584_ar = (((t8548_g))(t69583_ar))(t69578_ar)
    t69585_ar = (((t8548_g))(t69584_ar))(t69573_ar)
    t69586_ar = (((t8548_g))(t69585_ar))(t69567_ar)
    t69587_ar = (((t8548_g))(t69586_ar))(t69563_ar)
    t69588_ar = (((t8548_g))(t69587_ar))(t69562_ar)
    t69589_ar = (((t8548_g))(t69588_ar))(t69557_ar)
    t69590_ar = (((t8548_g))(t69589_ar))(t69552_ar)
    t69591_ar = (((t8548_g))(t69590_ar))(t69548_ar)
    t69592_tp = (((t8548_g))(t69591_ar))(t69281_g)
    t69593_tp = t5809_g("!x y. x / (&1 + abs x) < y / (&1 + abs y) <=> x < y")
    t69594_ar = (t69593_tp, t69592_tp)
    t9927_g(t69594_ar)
end
# source calc_rat.ml:721:1788913
const t69595_g = let
    t69596_c = ((t6377_g))(t64388_g)
    t69597_ar = PCons(t69596_c, PCons(t69543_g, NIL))
    t69598_tp = t11320_g(t69597_ar)
    t69599_tp = t5809_g("!x y. x / (&1 + abs x) <= y / (&1 + abs y) <=> x <= y")
    t69600_ar = (t69599_tp, t69598_tp)
    t9927_g(t69600_ar)
end
# source calc_rat.ml:725:1789051
const t69601_g = let
    t69602_c = ((t6377_g))(t63049_g)
    t69603_ar = PCons(t69602_c, PCons(t69595_g, NIL))
    t69604_tp = t11320_g(t69603_ar)
    t69605_tp = t5809_g("!x y. x / (&1 + abs x) = y / (&1 + abs y) <=> x = y")
    t69606_ar = (t69605_tp, t69604_tp)
    t9927_g(t69606_ar)
end
# source calc_rat.ml:729:1789191
const t69607_g = let
    t69608_ar = ((t8871_g))(t69423_g)
    t69609_ar = ((t8710_g))(t9046_g)
    t69610_ar = ((t8574_g))(t69609_ar)
    t69611_ar = t5809_g("x * y = &1 ==> inv x * inv y = &1")
    t69612_ar = ((t69423_g))(t69611_ar)
    t69613_ar = t9360_g(t69612_ar)
    t69614_ar = t5809_g("x * inv y * inv z = x * &1 ==> x / y / z = x")
    t69615_ar = ((t69264_g))(t69614_ar)
    t69616_ar = t9360_g(t69615_ar)
    t69617_ar = t5809_g("abs y < &1 ==> abs(&1 - abs y) = &1 - abs y")
    t69618_c = ((t69264_g))(t69617_ar)
    t69619_c = PCons(t69618_c, NIL)
    t69620_ar = t5809_g("abs(&1 + abs x) = &1 + abs x")
    t69621_c = ((t69264_g))(t69620_ar)
    t69622_c = PCons(t69621_c, t69619_c)
    t69623_ar = PCons(t66132_g, t69622_c)
    t69624_ar = ((t11397_g))(t69623_ar)
    t69625_ar = ((t11330_g))(PCons(t69527_g, NIL))
    t69626_ar = (((t301_g))(t8981_g))(t5870_g)
    t69627_ar = t9571_g(t69626_ar)
    t69628_ar = ((t8574_g))(t9225_g)
    t69629_ar = (((t8548_g))(t69628_ar))(t9062_g)
    t69630_ar = (((t8548_g))(t69629_ar))(t9550_g)
    t69631_ar = (((t8548_g))(t69630_ar))(t69627_ar)
    t69632_ar = (((t8548_g))(t69631_ar))(t69625_ar)
    t69633_ar = (((t8548_g))(t69632_ar))(t69624_ar)
    t69634_ar = (((t8548_g))(t69633_ar))(t69616_ar)
    t69635_ar = (((t8548_g))(t69634_ar))(t8963_g)
    t69636_ar = (((t8548_g))(t69635_ar))(t69613_ar)
    t69637_ar = (((t8548_g))(t69636_ar))(t69610_ar)
    t69638_tp = (((t8548_g))(t69637_ar))(t69608_ar)
    t69639_tp = t5809_g("!x y. x / (&1 + abs x) = y <=> abs y < &1 /\\ y / (&1 - abs y) = x")
    t69640_ar = (t69639_tp, t69638_tp)
    t9927_g(t69640_ar)
end
# source calc_rat.ml:741:1789795
const t69641_g = let
    t69642_tp = t17435_g(PCons(t69607_g, PCons(t69527_g, NIL)))
    t69643_tp = t5809_g("!x. x / (&1 + abs x) / (&1 - abs(x / (&1 + abs x))) = x")
    t69644_ar = (t69643_tp, t69642_tp)
    t9927_g(t69644_ar)
end
# source calc_rat.ml:745:1789940
const t69645_g = let
    t69646_tp = t17435_g(PCons(t69607_g, PCons(t69527_g, NIL)))
    t69647_tp = t5809_g("!x. x / (&1 - abs x) / (&1 + abs(x / (&1 - abs x))) = x <=> abs x < &1")
    t69648_ar = (t69647_tp, t69646_tp)
    t9927_g(t69648_ar)
end
# source calc_rat.ml:749:1790103
const t69649_g = let
    t69650_tp = t11320_g(PCons(t69645_g, NIL))
    t69651_tp = t5809_g("!x. abs x < &1\n       ==> x / (&1 - abs x) / (&1 + abs(x / (&1 - abs x))) = x")
    t69652_ar = (t69651_tp, t69650_tp)
    t9927_g(t69652_ar)
end
# source calc_rat.ml:759:1790575
const t69653_evalres = let
    t69660_d = t39150_g((t69654_a) -> begin
    @nospecialize t69654_a
        t69655_bl = t63694_g(t69654_a)
        t69656_br = true
        if !(t69655_bl)
            t69657_scrut = t69654_a
            t69658_m = nothing
            t69659_md = false
            if !t69659_md
                if (((t69657_scrut) isa Application) && (((getfield((t69657_scrut), :fn)) isa Application) && (((getfield((getfield((t69657_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t69657_scrut), :fn)), :fn)), :name)), "DECIMAL")))))
                    t69658_m = true
                    t69659_md = true
                end
            end
            if !t69659_md
                t69658_m = false
                t69659_md = true
            end
            if !t69659_md
                throw(Match_failure("calc_rat.ml", 761, 12))
            end
            t69656_br = t69658_m
        end
    return t69656_br
end, t69021_g)
    nothing
end
# source calc_rat.ml:791:1792684
const t69661_g = let
    t69662_lv = (((((t50662_g))(t64490_g))(t64500_g))((t63661_g, t64081_g, t64057_g, t64235_g)))(ml_curried(ml_lt, 2))
    l69663_conv = getfield((t69662_lv), 6)
    (((t5919_g))(l69663_conv))(t69107_g)
end
# source calc_rat.ml:798:1792915
# source calc_rat.ml:801:1793018
const t69664_g = let
    l69665_one_tm = t5809_g("&1:real")
    l69666_zero_tm = t5809_g("&0:real")
    l69667_add_tm = t5809_g("(+):real->real->real")
    l69668_mul_tm = t5809_g("(*):real->real->real")
    l69669_x_tm = t5809_g("x:real")
    l69670_y_tm = t5809_g("y:real")
    l69671_c_tm = t5809_g("c:real")
    l69672_n_tm = t5809_g("n:num")
    t69673_ar = (((t6794_g))(l69672_n_tm))(t64504_g)
    t69674_c = ((t6377_g))(t63120_g)
    t69675_ar = PCons(t69674_c, NIL)
    l69676_pth = (((t11270_g))(t69675_ar))(t69673_ar)
    t69677_ar = t5809_g("&0:real >= &0")
    l69678_pth_0 = ((t69264_g))(t69677_ar)
    t69679_tp = t11388_g(PCons(t63761_g, PCons(t63042_g, NIL)))
    t69680_tp = t5809_g("x:real = &0 ==> y >= &0 ==> c * x + y >= &0")
    t69681_ar = (t69680_tp, t69679_tp)
    l69682_pth_eq = t9927_g(t69681_ar)
    t69683_tp = t11388_g(PCons(t63120_g, PCons(t64351_g, PCons(t63053_g, PCons(t64504_g, NIL)))))
    t69684_tp = t5809_g("x:real >= &0 ==> y >= &0 ==> &n * x + y >= &0")
    t69685_ar = (t69684_tp, t69683_tp)
    l69686_pth_ge = t9927_g(t69685_ar)
    t69687_tp = t11388_g(PCons(t63120_g, PCons(t63122_g, PCons(t64351_g, PCons(t63053_g, PCons(t64504_g, PCons(t64335_g, NIL)))))))
    t69688_tp = t5809_g("x:real > &0 ==> y >= &0 ==> &n * x + y >= &0")
    t69689_ar = (t69688_tp, t69687_tp)
    l69690_pth_gt = t9927_g(t69689_ar)
    t69691_ar = t5809_g("&0:real < &n + &1")
    t69692_c = ((t69264_g))(t69691_ar)
    t69693_c = PCons(t69692_c, NIL)
    t69694_c = PCons(t65430_g, t69693_c)
    t69695_c = PCons(t64417_g, t69694_c)
    t69696_c = PCons(t63122_g, t69695_c)
    t69697_ar = PCons(t63120_g, t69696_c)
    t69698_tp = t11388_g(t69697_ar)
    t69699_tp = t5809_g("x:real > &0 ==> y >= &0 ==> (&n + &1) * x + y > &0")
    t69700_ar = (t69699_tp, t69698_tp)
    l69701_pth_strict = t9927_g(t69700_ar)
    l69705_linear_add = (t69702_a) -> begin
    @nospecialize t69702_a
        return (t69703_a) -> begin
    @nospecialize t69703_a
    return (((((t1542_g))(ml_curried(bn_add_slash, 2)))((t69704_a) -> begin
    @nospecialize t69704_a
    return bn_eq_slash(t69704_a, t948_g)
end))(t69702_a))(t69703_a)
end
end
    l69708_coeff = (t69706_a) -> begin
    @nospecialize t69706_a
        return (t69707_a) -> begin
    @nospecialize t69707_a
    return t1294_g(t69707_a, t69706_a, t948_g)
end
end
    l69720_mix = (t69709_a) -> begin
    @nospecialize t69709_a
        return (t69710_a) -> begin
    @nospecialize t69710_a
            return (t69711_a) -> begin
    @nospecialize t69711_a
                return (t69712_a) -> begin
    @nospecialize t69712_a
                    l69717_scale = (t69713_a) -> begin
    @nospecialize t69713_a
                        return (t69714_a) -> begin
    @nospecialize t69714_a
                            t69715_ifr = nothing
                            if (bn_eq_slash(t69713_a, t949_g))
                                t69715_ifr = t69714_a
                            else
                                t69715_ifr = (((t1158_g))((t69716_a) -> begin
    @nospecialize t69716_a
    return bn_mul_slash(t69713_a, t69716_a)
end))(t69714_a)
                            end
    return t69715_ifr
end
end
                    t69718_ar = (((l69717_scale))(t69711_a))(t69712_a)
                    t69719_ar = (((l69717_scale))(t69709_a))(t69710_a)
    return (((l69705_linear_add))(t69719_ar))(t69718_ar)
end
end
end
end
    t69721_cell = MLRef(nothing)
    t69721_cell[] = (t69722_a) -> begin
    @nospecialize t69722_a
        t69723_ifr = nothing
        if (ml_eq(t69722_a, l69666_zero_tm))
            t69723_ifr = t1152_g
        else
            t69724_ar = is_comb(t69722_a)
            t69725_ifr = nothing
            if (ml_not(t69724_ar))
                t69726_ar = bn_num_of_int(1)
                t69725_ifr = t1543_g(t69722_a, t69726_ar)
            else
                t69727_ifr = nothing
                if (t63694_g(t69722_a))
                    t69728_ar = t63710_g(t69722_a)
                    t69727_ifr = t1543_g(l69665_one_tm, t69728_ar)
                else
                    t69729_lv = dest_comb(t69722_a)
                    l69730_lop = getfield((t69729_lv), 1)
                    l69731_r = getfield((t69729_lv), 2)
                    t69732_ar = is_comb(l69730_lop)
                    t69733_ifr = nothing
                    if (ml_not(t69732_ar))
                        t69734_ar = bn_num_of_int(1)
                        t69733_ifr = t1543_g(t69722_a, t69734_ar)
                    else
                        t69735_lv = dest_comb(l69730_lop)
                        l69736_op = getfield((t69735_lv), 1)
                        l69737_l = getfield((t69735_lv), 2)
                        t69738_ifr = nothing
                        if (ml_eq(l69736_op, l69667_add_tm))
                            t69739_ar = ((t69721_cell[]))(l69731_r)
                            t69740_ar = ((t69721_cell[]))(l69737_l)
                            t69738_ifr = (((l69705_linear_add))(t69740_ar))(t69739_ar)
                        else
                            t69741_bl = ml_eq(l69736_op, l69668_mul_tm)
                            t69742_br = false
                            if t69741_bl
                                t69742_br = t63694_g(l69737_l)
                            end
                            t69743_ifr = nothing
                            if (t69742_br)
                                t69744_ar = t63710_g(l69737_l)
                                t69743_ifr = t1543_g(l69731_r, t69744_ar)
                            else
                                t69745_ar = bn_num_of_int(1)
                                t69743_ifr = t1543_g(t69722_a, t69745_ar)
                            end
                            t69738_ifr = t69743_ifr
                        end
                        t69733_ifr = t69738_ifr
                    end
                    t69727_ifr = t69733_ifr
                end
                t69725_ifr = t69727_ifr
            end
            t69723_ifr = t69725_ifr
        end
    return t69723_ifr
end
    l69754_eval = (t69746_a) -> begin
    @nospecialize t69746_a
        return (t69747_a) -> begin
    @nospecialize t69747_a
    return ((((t1186_g))((t69748_a) -> begin
    @nospecialize t69748_a
                return (t69749_a) -> begin
    @nospecialize t69749_a
                    return (t69750_a) -> begin
    @nospecialize t69750_a
                        t69751_ifr = nothing
                        if (ml_eq(t69749_a, l69665_one_tm))
                            t69751_ifr = bn_add_slash(t69748_a, t69750_a)
                        else
                            t69752_ar = ((t69746_a))(t69749_a)
                            t69753_ar = bn_mul_slash(t69750_a, t69752_ar)
                            t69751_ifr = bn_add_slash(t69748_a, t69753_ar)
                        end
    return t69751_ifr
end
end
end))(t948_g))(t69747_a)
end
end
    l69763_contradictory = (t69755_a) -> begin
    @nospecialize t69755_a
        return (t69756_a) -> begin
    @nospecialize t69756_a
            l69757_e = getfield((t69756_a), 1)
            t69758_ar = (((t1311_g))(l69665_one_tm))(l69757_e)
            t69759_bl = t1153_g(t69758_ar)
            t69760_br = false
            if t69759_bl
                t69761_ar = (((l69708_coeff))(l69665_one_tm))(l69757_e)
                t69762_ar = ((t69755_a))(t69761_ar)
                t69760_br = ml_not(t69762_ar)
            end
    return t69760_br
end
end
    l69800_pick = (t69764_a) -> begin
    @nospecialize t69764_a
        return (t69765_a) -> begin
    @nospecialize t69765_a
            return (t69766_a) -> begin
    @nospecialize t69766_a
                return (t69767_a) -> begin
    @nospecialize t69767_a
                    t69768_scrut = (t69764_a, t69765_a, t69766_a)
                    t69769_m = nothing
                    t69770_md = false
                    if !t69770_md
                        l69771_l = nothing
                        if ((ml_equal((getfield((t69768_scrut), 1)), 1)) && (((getfield((t69768_scrut), 2)) isa PCons) && ((getfield((getfield((getfield((t69768_scrut), 2)), :head)), 2)) === false)))
                            l69771_l = getfield((getfield((getfield((t69768_scrut), 2)), :head)), 1)
                            t69769_m = l69771_l
                            t69770_md = true
                        end
                    end
                    if !t69770_md
                        l69772_h = nothing
                        if ((ml_equal((getfield((t69768_scrut), 1)), 2)) && (((getfield((t69768_scrut), 3)) isa PCons) && ((getfield((getfield((getfield((t69768_scrut), 3)), :head)), 2)) === false)))
                            l69772_h = getfield((getfield((getfield((t69768_scrut), 3)), :head)), 1)
                            t69769_m = l69772_h
                            t69770_md = true
                        end
                    end
                    if !t69770_md
                        if (((getfield((t69768_scrut), 2)) isa PNil) && ((getfield((t69768_scrut), 3)) isa PNil))
                            t69769_m = t69767_a
                            t69770_md = true
                        end
                    end
                    if !t69770_md
                        l69773_l = nothing
                        if (((getfield((t69768_scrut), 2)) isa PCons) && ((getfield((t69768_scrut), 3)) isa PNil))
                            l69773_l = getfield((getfield((getfield((t69768_scrut), 2)), :head)), 1)
                            t69774_ar = bn_num_of_int(1)
                            t69775_ar = bn_floor_num(l69773_l)
                            t69776_ar = bn_add_slash(t69775_ar, t69774_ar)
                            t69769_m = bn_add_slash(t69776_ar, t69767_a)
                            t69770_md = true
                        end
                    end
                    if !t69770_md
                        l69777_h = nothing
                        if (((getfield((t69768_scrut), 2)) isa PNil) && ((getfield((t69768_scrut), 3)) isa PCons))
                            l69777_h = getfield((getfield((getfield((t69768_scrut), 3)), :head)), 1)
                            t69778_ar = bn_num_of_int(1)
                            t69779_ar = bn_ceiling_num(l69777_h)
                            t69780_ar = bn_sub_slash(t69779_ar, t69778_ar)
                            t69769_m = bn_sub_slash(t69780_ar, t69767_a)
                            t69770_md = true
                        end
                    end
                    if !t69770_md
                        l69781_l = nothing
                        l69782_sl = nothing
                        l69783_h = nothing
                        l69784_sh = nothing
                        if (((getfield((t69768_scrut), 2)) isa PCons) && ((getfield((t69768_scrut), 3)) isa PCons))
                            l69781_l = getfield((getfield((getfield((t69768_scrut), 2)), :head)), 1)
                            l69782_sl = getfield((getfield((getfield((t69768_scrut), 2)), :head)), 2)
                            l69783_h = getfield((getfield((getfield((t69768_scrut), 3)), :head)), 1)
                            l69784_sh = getfield((getfield((getfield((t69768_scrut), 3)), :head)), 2)
                            l69790_ok = (t69785_a) -> begin
    @nospecialize t69785_a
                                t69786_ifr = nothing
                                if (l69782_sl)
                                    t69786_ifr = bn_gt_slash(t69785_a, l69781_l)
                                else
                                    t69786_ifr = bn_ge_slash(t69785_a, l69781_l)
                                end
                                t69787_bl = t69786_ifr
                                t69788_br = false
                                if t69787_bl
                                    t69789_ifr = nothing
                                    if (l69784_sh)
                                        t69789_ifr = bn_lt_slash(t69785_a, l69783_h)
                                    else
                                        t69789_ifr = bn_le_slash(t69785_a, l69783_h)
                                    end
                                    t69788_br = t69789_ifr
                                end
    return t69788_br
end
                            t69791_ar = bn_num_of_int(2)
                            t69792_ar = bn_add_slash(l69781_l, l69783_h)
                            l69793_m = bn_div_slash(t69792_ar, t69791_ar)
                            l69794_c = bn_floor_num(l69793_m)
                            t69795_ifr = nothing
                            if (((l69790_ok))(l69794_c))
                                t69795_ifr = l69794_c
                            else
                                t69796_ar = bn_num_of_int(1)
                                t69797_ar = bn_add_slash(l69794_c, t69796_ar)
                                t69798_ifr = nothing
                                if (((l69790_ok))(t69797_ar))
                                    t69799_ar = bn_num_of_int(1)
                                    t69798_ifr = bn_add_slash(l69794_c, t69799_ar)
                                else
                                    t69798_ifr = l69793_m
                                end
                                t69795_ifr = t69798_ifr
                            end
                            t69769_m = t69795_ifr
                            t69770_md = true
                        end
                    end
                    if !t69770_md
                        throw(Match_failure("calc_rat.ml", 848, 4))
                    end
    return t69769_m
end
end
end
end
    l69819_refuted = (t69801_a) -> begin
    @nospecialize t69801_a
        l69802_les = getfield((t69801_a), 1)
        l69803_lts = getfield((t69801_a), 2)
        return (t69804_a) -> begin
    @nospecialize t69804_a
            t69805_tryr = nothing
            try
                t69808_ar = ((l69763_contradictory))((t69807_a) -> begin
    @nospecialize t69807_a
    return bn_gt_slash(t69807_a, t948_g)
end)
                t69809_ar = t684_g(t69808_ar, l69803_lts)
                t69810_c = ml_snd(t69809_ar)
                t69805_tryr = _C253(t69810_c)
            catch t69811_exn
                if !(t69811_exn isa MLException); rethrow(); end
                t69806_tryd = false
                if !t69806_tryd
                    if ((t69811_exn) isa HolError)
                        t69812_tryr = nothing
                        try
                            t69815_ar = ((l69763_contradictory))((t69814_a) -> begin
    @nospecialize t69814_a
    return bn_ge_slash(t69814_a, t948_g)
end)
                            t69816_ar = t684_g(t69815_ar, l69802_les)
                            t69817_c = ml_snd(t69816_ar)
                            t69812_tryr = _C253(t69817_c)
                        catch t69818_exn
                            if !(t69818_exn isa MLException); rethrow(); end
                            t69813_tryd = false
                            if !t69813_tryd
                                if ((t69818_exn) isa HolError)
                                    t69812_tryr = ((t69804_a))(nothing)
                                    t69813_tryd = true
                                end
                            end
                            if !t69813_tryd; rethrow(); end
                        end
                        t69805_tryr = t69812_tryr
                        t69806_tryd = true
                    end
                end
                if !t69806_tryd; rethrow(); end
            end
    return t69805_tryr
end
end
    l69838_count = (t69820_a) -> begin
    @nospecialize t69820_a
        return (t69821_a) -> begin
    @nospecialize t69821_a
            return (t69822_a) -> begin
    @nospecialize t69822_a
    return ml_list_iter((t69823_a) -> begin
    @nospecialize t69823_a
                    l69824_e = getfield((t69823_a), 1)
    return ((((t1186_g))((t69825_a) -> begin
    @nospecialize t69825_a
                        return (t69826_a) -> begin
    @nospecialize t69826_a
                            return (t69827_a) -> begin
    @nospecialize t69827_a
                                t69828_tryr = nothing
                                try
                                    t69828_tryr = ml_hashtbl_find(t69820_a, t69826_a)
                                catch t69830_exn
                                    if !(t69830_exn isa MLException); rethrow(); end
                                    t69829_tryd = false
                                    if !t69829_tryd
                                        if ((t69830_exn) isa Not_found)
                                            t69828_tryr = (0, 0)
                                            t69829_tryd = true
                                        end
                                    end
                                    if !t69829_tryd; rethrow(); end
                                end
                                t69831_lv = t69828_tryr
                                l69832_p = getfield((t69831_lv), 1)
                                l69833_n = getfield((t69831_lv), 2)
                                t69834_ifr = nothing
                                if (bn_gt_slash(t69827_a, t948_g))
                                    t69835_tp = ml_iadd(l69832_p, t69821_a)
                                    t69834_ifr = (t69835_tp, l69833_n)
                                else
                                    t69836_tp = ml_iadd(l69833_n, t69821_a)
                                    t69834_ifr = (l69832_p, t69836_tp)
                                end
                                t69837_ar = t69834_ifr
    return ml_hashtbl_replace(t69820_a, t69826_a, t69837_ar)
end
end
end))(nothing))(l69824_e)
end, t69822_a)
end
end
end
    t69839_cell = MLRef(nothing)
    t69839_cell[] = (t69840_a) -> begin
    @nospecialize t69840_a
        return (t69841_a) -> begin
    @nospecialize t69841_a
            return (t69842_a) -> begin
    @nospecialize t69842_a
                return (t69843_a) -> begin
    @nospecialize t69843_a
                    return (t69844_a) -> begin
    @nospecialize t69844_a
                        l69845_les = getfield((t69844_a), 1)
                        l69846_lts = getfield((t69844_a), 2)
                        t69847_ifr = nothing
                        if (ml_eq(t69843_a, NIL))
                            t69847_ifr = _C254(t1152_g)
                        else
                            t69848_ar = ((t632_g))(l69846_lts)
                            t69849_ar = ((t632_g))(l69845_les)
                            t69850_ar = ml_iadd(t69849_ar, t69848_ar)
                            t69851_ifr = nothing
                            if (ml_gt(t69850_ar, 5000))
                                t69851_ifr = ml_failwith("too many inequalities")
                            else
                                l69859_blowup = (t69852_a) -> begin
    @nospecialize t69852_a
                                    t69853_tryr = nothing
                                    try
                                        t69853_tryr = ml_hashtbl_find(t69842_a, t69852_a)
                                    catch t69855_exn
                                        if !(t69855_exn isa MLException); rethrow(); end
                                        t69854_tryd = false
                                        if !t69854_tryd
                                            if ((t69855_exn) isa Not_found)
                                                t69853_tryr = (0, 0)
                                                t69854_tryd = true
                                            end
                                        end
                                        if !t69854_tryd; rethrow(); end
                                    end
                                    t69856_lv = t69853_tryr
                                    l69857_p = getfield((t69856_lv), 1)
                                    l69858_n = getfield((t69856_lv), 2)
    return ml_imul(l69857_p, l69858_n)
end
                                l69862_special = t640_g((t69860_a) -> begin
    @nospecialize t69860_a
                                    t69861_ar = ((t69840_a))(t69860_a)
    return ml_neq(t69861_ar, 0)
end, t69843_a)
                                t69863_ifr = nothing
                                if (ml_neq(l69862_special, NIL))
                                    t69863_ifr = t684_g((t69864_a) -> begin
    @nospecialize t69864_a
                                        t69868_ar = t620_g((t69865_a) -> begin
    @nospecialize t69865_a
                                            t69866_bl = ml_neq(t69865_a, t69864_a)
                                            t69867_br = false
                                            if t69866_bl
                                                t69867_br = t2027_g(t69864_a, t69865_a)
                                            end
    return t69867_br
end, l69862_special)
    return ml_not(t69868_ar)
end, l69862_special)
                                else
                                    t69869_ar = t325_g(t69843_a)
                                    t69870_ar = t332_g(t69843_a)
                                    t69863_ifr = t450_g((t69871_a) -> begin
    @nospecialize t69871_a
                                        return (t69872_a) -> begin
    @nospecialize t69872_a
                                            t69873_ar = ((l69859_blowup))(t69872_a)
                                            t69874_ar = ((l69859_blowup))(t69871_a)
                                            t69875_ifr = nothing
                                            if (ml_lt(t69874_ar, t69873_ar))
                                                t69875_ifr = t69871_a
                                            else
                                                t69875_ifr = t69872_a
                                            end
    return t69875_ifr
end
end, t69870_ar, t69869_ar)
                                end
                                l69876_v = t69863_ifr
                                l69894_addup = (t69877_a) -> begin
    @nospecialize t69877_a
                                    l69878_e1 = getfield((t69877_a), 1)
                                    l69879_p1 = getfield((t69877_a), 2)
                                    return (t69880_a) -> begin
    @nospecialize t69880_a
                                        l69881_e2 = getfield((t69880_a), 1)
                                        l69882_p2 = getfield((t69880_a), 2)
                                        return (t69883_a) -> begin
    @nospecialize t69883_a
                                            t69884_ar = (((l69708_coeff))(l69876_v))(l69881_e2)
                                            l69885_c1 = bn_abs_num(t69884_ar)
                                            t69886_ar = (((l69708_coeff))(l69876_v))(l69878_e1)
                                            l69887_c2 = bn_abs_num(t69886_ar)
                                            t69888_lazy = ml_lazy(() -> begin
                                                t69889_ar = ml_force(l69882_p2)
                                                t69890_ar = ml_force(l69879_p1)
                                                return (((((l69720_mix))(l69885_c1))(t69890_ar))(l69887_c2))(t69889_ar)
                                            end)
                                            t69891_tp = t69888_lazy
                                            t69892_tp = (((((l69720_mix))(l69885_c1))(l69878_e1))(l69887_c2))(l69881_e2)
                                            t69893_c = (t69892_tp, t69891_tp)
    return PCons(t69893_c, t69883_a)
end
end
end
                                t69898_lv = t653_g((t69895_a) -> begin
    @nospecialize t69895_a
                                    l69896_e = getfield((t69895_a), 1)
                                    t69897_ar = (((l69708_coeff))(l69876_v))(l69896_e)
    return bn_eq_slash(t69897_ar, t948_g)
end, l69845_les)
                                l69899_les0 = getfield((t69898_lv), 1)
                                l69900_les1 = getfield((t69898_lv), 2)
                                t69904_lv = t653_g((t69901_a) -> begin
    @nospecialize t69901_a
                                    l69902_e = getfield((t69901_a), 1)
                                    t69903_ar = (((l69708_coeff))(l69876_v))(l69902_e)
    return bn_eq_slash(t69903_ar, t948_g)
end, l69846_lts)
                                l69905_lts0 = getfield((t69904_lv), 1)
                                l69906_lts1 = getfield((t69904_lv), 2)
                                t69910_lv = t653_g((t69907_a) -> begin
    @nospecialize t69907_a
                                    l69908_e = getfield((t69907_a), 1)
                                    t69909_ar = (((l69708_coeff))(l69876_v))(l69908_e)
    return bn_gt_slash(t69909_ar, t948_g)
end, l69900_les1)
                                l69911_lesp = getfield((t69910_lv), 1)
                                l69912_lesn = getfield((t69910_lv), 2)
                                t69916_lv = t653_g((t69913_a) -> begin
    @nospecialize t69913_a
                                    l69914_e = getfield((t69913_a), 1)
                                    t69915_ar = (((l69708_coeff))(l69876_v))(l69914_e)
    return bn_gt_slash(t69915_ar, t948_g)
end, l69906_lts1)
                                l69917_ltsp = getfield((t69916_lv), 1)
                                l69918_ltsn = getfield((t69916_lv), 2)
                                l69921_les_ = t450_g((t69919_a) -> begin
    @nospecialize t69919_a
                                    t69920_ar = ((l69894_addup))(t69919_a)
    return (((t450_g))(t69920_ar))(l69911_lesp)
end, l69912_lesn, NIL)
                                t69924_ar = t450_g((t69922_a) -> begin
    @nospecialize t69922_a
                                    t69923_ar = ((l69894_addup))(t69922_a)
    return (((t450_g))(t69923_ar))(l69912_lesn)
end, l69917_ltsp, NIL)
                                l69928_lts_ = t450_g((t69925_a) -> begin
    @nospecialize t69925_a
                                    t69926_ar = ml_append_list(l69911_lesp, l69917_ltsp)
                                    t69927_ar = ((l69894_addup))(t69925_a)
    return (((t450_g))(t69927_ar))(t69926_ar)
end, l69918_ltsn, t69924_ar)
                                t69851_ifr = (((l69819_refuted))((l69921_les_, l69928_lts_)))((t69929_a) -> begin
    @nospecialize t69929_a
                                    l69934_proper = ((t640_g))((t69930_a) -> begin
    @nospecialize t69930_a
                                        l69931_e = getfield((t69930_a), 1)
                                        t69932_ar = (((t1311_g))(l69665_one_tm))(l69931_e)
                                        t69933_ar = t1153_g(t69932_ar)
    return ml_not(t69933_ar)
end)
                                    l69935_les_ = ((l69934_proper))(l69921_les_)
                                    l69936_lts_ = ((l69934_proper))(l69928_lts_)
                                    t69937_ar = ml_append_list(l69900_les1, l69906_lts1)
                                    t69938_disc = ((((l69838_count))(t69842_a))(-1))(t69937_ar)
                                    t69939_ar = ml_append_list(l69935_les_, l69936_lts_)
                                    t69940_disc = ((((l69838_count))(t69842_a))(1))(t69939_ar)
                                    t69941_tp = ml_append_list(l69936_lts_, l69905_lts0)
                                    t69942_tp = ml_append_list(l69935_les_, l69899_les0)
                                    t69943_ar = (t69942_tp, t69941_tp)
                                    t69944_ar = t796_g(t69843_a, PCons(l69876_v, NIL))
                                    t69945_scrut = ((((((t69839_cell[]))(t69840_a))(t69841_a))(t69842_a))(t69944_ar))(t69943_ar)
                                    t69946_m = nothing
                                    t69947_md = false
                                    if !t69947_md
                                        l69948_m = nothing
                                        if ((t69945_scrut) isa _C254)
                                            l69948_m = getfield((t69945_scrut), :f1)
                                            l69951_value = (t69949_a) -> begin
    @nospecialize t69949_a
                                                t69950_ar = ((t69841_a))(t69949_a)
    return t1294_g(l69948_m, t69949_a, t69950_ar)
end
                                            l69960_bounds = (t69952_a) -> begin
    @nospecialize t69952_a
    return t339_g((t69953_a) -> begin
    @nospecialize t69953_a
                                                    l69954_e = getfield((t69953_a), 1)
                                                    t69955_ar = (((l69708_coeff))(l69876_v))(l69954_e)
                                                    t69956_ar = (((t1311_g))(l69876_v))(l69954_e)
                                                    t69957_ar = (((l69754_eval))(l69951_value))(t69956_ar)
                                                    t69958_ar = bn_minus_num(t69957_ar)
                                                    t69959_tp = bn_div_slash(t69958_ar, t69955_ar)
    return (t69959_tp, t69952_a)
end)
end
                                            t69961_ar = (((l69960_bounds))(true))(l69917_ltsp)
                                            t69962_ar = (((l69960_bounds))(false))(l69911_lesp)
                                            t69963_ar = ml_append_list(t69962_ar, t69961_ar)
                                            l69974_lo = t889_g((t69964_a) -> begin
    @nospecialize t69964_a
                                                l69965_x = getfield((t69964_a), 1)
                                                l69966_s = getfield((t69964_a), 2)
                                                return (t69967_a) -> begin
    @nospecialize t69967_a
                                                    l69968_y = getfield((t69967_a), 1)
                                                    l69969_s_ = getfield((t69967_a), 2)
                                                    t69970_bl = bn_gt_slash(l69965_x, l69968_y)
                                                    t69971_br = true
                                                    if !(t69970_bl)
                                                        t69972_bl = bn_eq_slash(l69965_x, l69968_y)
                                                        t69973_br = false
                                                        if t69972_bl
                                                            t69973_br = l69966_s
                                                        end
                                                        t69971_br = t69973_br
                                                    end
    return t69971_br
end
end, t69963_ar)
                                            t69975_ar = (((l69960_bounds))(true))(l69918_ltsn)
                                            t69976_ar = (((l69960_bounds))(false))(l69912_lesn)
                                            t69977_ar = ml_append_list(t69976_ar, t69975_ar)
                                            l69988_hi = t889_g((t69978_a) -> begin
    @nospecialize t69978_a
                                                l69979_x = getfield((t69978_a), 1)
                                                l69980_s = getfield((t69978_a), 2)
                                                return (t69981_a) -> begin
    @nospecialize t69981_a
                                                    l69982_y = getfield((t69981_a), 1)
                                                    l69983_s_ = getfield((t69981_a), 2)
                                                    t69984_bl = bn_lt_slash(l69979_x, l69982_y)
                                                    t69985_br = true
                                                    if !(t69984_bl)
                                                        t69986_bl = bn_eq_slash(l69979_x, l69982_y)
                                                        t69987_br = false
                                                        if t69986_bl
                                                            t69987_br = l69980_s
                                                        end
                                                        t69985_br = t69987_br
                                                    end
    return t69985_br
end
end, t69977_ar)
                                            t69989_ar = ((t69841_a))(l69876_v)
                                            t69990_ar = ((t69840_a))(l69876_v)
                                            t69991_ar = (((((l69800_pick))(t69990_ar))(l69974_lo))(l69988_hi))(t69989_ar)
                                            t69992_c = ((((t1541_g))(l69876_v))(t69991_ar))(l69948_m)
                                            t69946_m = _C254(t69992_c)
                                            t69947_md = true
                                        end
                                    end
                                    if !t69947_md
                                        l69993_r = t69945_scrut
                                        t69946_m = l69993_r
                                        t69947_md = true
                                    end
                                    if !t69947_md
                                        throw(Match_failure("calc_rat.ml", 905, 4))
                                    end
    return t69946_m
end)
                            end
                            t69847_ifr = t69851_ifr
                        end
    return t69847_ifr
end
end
end
end
end
    t69994_cell = MLRef(nothing)
    t69994_cell[] = (t69995_a) -> begin
    @nospecialize t69995_a
        return (t69996_a) -> begin
    @nospecialize t69996_a
            return (t69997_a) -> begin
    @nospecialize t69997_a
                l69998_eqs = getfield((t69997_a), 1)
                l69999_les = getfield((t69997_a), 2)
                l70000_lts = getfield((t69997_a), 3)
                t70001_scrut = l69998_eqs
                t70002_m = nothing
                t70003_md = false
                if !t70003_md
                    if ((t70001_scrut) isa PNil)
                        t70002_m = (((l69819_refuted))((l69999_les, l70000_lts)))((t70004_a) -> begin
    @nospecialize t70004_a
                            t70005_ar = ml_append_list(l69999_les, l70000_lts)
                            t70006_ar = (((t301_g))(t783_g))(t1244_g)
                            t70007_ar = (((t301_g))(t70006_ar))(ml_fst)
                            t70008_ar = t450_g(t70007_ar, t70005_ar, NIL)
                            l70009_vars = t796_g(t70008_ar, PCons(l69665_one_tm, NIL))
                            l70010_counts = ml_hashtbl_create(100)
                            t70011_ar = ml_append_list(l69999_les, l70000_lts)
                            t70012_disc = ((((l69838_count))(l70010_counts))(1))(t70011_ar)
    return ((((((t69839_cell[]))(t69995_a))(t69996_a))(l70010_counts))(l70009_vars))((l69999_les, l70000_lts))
end)
                        t70003_md = true
                    end
                end
                if !t70003_md
                    l70014_e = nothing
                    l70015_p = nothing
                    l70013_es = nothing
                    if ((t70001_scrut) isa PCons)
                        l70014_e = getfield((getfield((t70001_scrut), :head)), 1)
                        l70015_p = getfield((getfield((t70001_scrut), :head)), 2)
                        l70013_es = getfield((t70001_scrut), :tail)
                        t70016_ifr = nothing
                        if (t1153_g(l70014_e))
                            t70016_ifr = ((((t69994_cell[]))(t69995_a))(t69996_a))((l70013_es, l69999_les, l70000_lts))
                        else
                            l70017_e_ = (((t1311_g))(l69665_one_tm))(l70014_e)
                            t70018_ifr = nothing
                            if (t1153_g(l70017_e_))
                                t70019_ar = (((t1291_g))(l70014_e))(l69665_one_tm)
                                l70020_k = bn_minus_num(t70019_ar)
                                t70021_lazy = ml_lazy(() -> begin
                                    t70022_ar = ml_force(l70015_p)
                                    return (((t1158_g))((t70023_a) -> begin
    @nospecialize t70023_a
    return bn_mul_slash(l70020_k, t70023_a)
end))(t70022_ar)
                                end)
                                t70024_c = t70021_lazy
                                t70018_ifr = _C253(t70024_c)
                            else
                                t70025_lv = t1548_g(l70017_e_)
                                l70026_x = getfield((t70025_lv), 1)
                                l70027_c = getfield((t70025_lv), 2)
                                l70044_xform = (t70028_a) -> begin
    @nospecialize t70028_a
                                    l70031_inp = t70028_a
                                    l70029_t = getfield((t70028_a), 1)
                                    l70030_q = getfield((t70028_a), 2)
                                    l70032_d = (((l69708_coeff))(l70026_x))(l70029_t)
                                    t70033_ifr = nothing
                                    if (bn_eq_slash(l70032_d, t948_g))
                                        t70033_ifr = l70031_inp
                                    else
                                        t70034_ar = bn_abs_num(l70027_c)
                                        t70035_ar = bn_minus_num(l70032_d)
                                        t70036_ar = bn_mul_slash(t70035_ar, t70034_ar)
                                        l70037_k = bn_div_slash(t70036_ar, l70027_c)
                                        l70038_c_ = bn_abs_num(l70027_c)
                                        t70039_lazy = ml_lazy(() -> begin
                                            t70040_ar = ml_force(l70030_q)
                                            t70041_ar = ml_force(l70015_p)
                                            return (((((l69720_mix))(l70037_k))(t70041_ar))(l70038_c_))(t70040_ar)
                                        end)
                                        t70042_tp = t70039_lazy
                                        t70043_tp = (((((l69720_mix))(l70037_k))(l70014_e))(l70038_c_))(l70029_t)
                                        t70033_ifr = (t70043_tp, t70042_tp)
                                    end
    return t70033_ifr
end
                                t70045_tp = (((t339_g))(l70044_xform))(l70000_lts)
                                t70046_tp = (((t339_g))(l70044_xform))(l69999_les)
                                t70047_tp = (((t339_g))(l70044_xform))(l70013_es)
                                t70048_ar = (t70047_tp, t70046_tp, t70045_tp)
                                t70049_scrut = ((((t69994_cell[]))(t69995_a))(t69996_a))(t70048_ar)
                                t70050_m = nothing
                                t70051_md = false
                                if !t70051_md
                                    l70052_m = nothing
                                    if ((t70049_scrut) isa _C254)
                                        l70052_m = getfield((t70049_scrut), :f1)
                                        l70055_value = (t70053_a) -> begin
    @nospecialize t70053_a
                                            t70054_ar = ((t69996_a))(t70053_a)
    return t1294_g(l70052_m, t70053_a, t70054_ar)
end
                                        t70056_ar = (((t1311_g))(l70026_x))(l70014_e)
                                        t70057_ar = (((l69754_eval))(l70055_value))(t70056_ar)
                                        t70058_ar = bn_minus_num(t70057_ar)
                                        t70059_ar = bn_div_slash(t70058_ar, l70027_c)
                                        t70060_c = ((((t1541_g))(l70026_x))(t70059_ar))(l70052_m)
                                        t70050_m = _C254(t70060_c)
                                        t70051_md = true
                                    end
                                end
                                if !t70051_md
                                    l70061_r = t70049_scrut
                                    t70050_m = l70061_r
                                    t70051_md = true
                                end
                                if !t70051_md
                                    throw(Match_failure("calc_rat.ml", 939, 8))
                                end
                                t70018_ifr = t70050_m
                            end
                            t70016_ifr = t70018_ifr
                        end
                        t70002_m = t70016_ifr
                        t70003_md = true
                    end
                end
                if !t70003_md
                    throw(Match_failure("calc_rat.ml", 919, 4))
                end
    return t70002_m
end
end
end
    l70129_refutation = (t70062_a) -> begin
    @nospecialize t70062_a
        return (t70063_a) -> begin
    @nospecialize t70063_a
            t70064_ar = bn_num_of_int(1)
            l70069_d = ((((t1186_g))((t70065_a) -> begin
    @nospecialize t70065_a
                return (t70066_a) -> begin
    @nospecialize t70066_a
                    return (t70067_a) -> begin
    @nospecialize t70067_a
                        t70068_ar = ((t959_g))(t70067_a)
    return t960_g(t70065_a, t70068_ar)
end
end
end))(t70064_ar))(t70063_a)
            l70104_add = (t70070_a) -> begin
    @nospecialize t70070_a
                return (t70071_a) -> begin
    @nospecialize t70071_a
                    l70072_i = getfield((t70071_a), 1)
                    l70073_c = getfield((t70071_a), 2)
                    return (t70074_a) -> begin
    @nospecialize t70074_a
                        l70075_th = ml_array_get(t70062_a, l70072_i)
                        l70076_k = bn_mul_slash(l70073_c, l70069_d)
                        t70077_scrut = concl(l70075_th)
                        t70078_m = nothing
                        t70079_md = false
                        if !t70079_md
                            if (((t70077_scrut) isa Application) && (((getfield((t70077_scrut), :fn)) isa Application) && (((getfield((getfield((t70077_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t70077_scrut), :fn)), :fn)), :name)), "=")))))
                                t70080_tp = ((t63723_g))(l70076_k)
                                t70081_tp = (t70080_tp, l69671_c_tm)
                                t70078_m = (l69682_pth_eq, t70081_tp)
                                t70079_md = true
                            end
                        end
                        if !t70079_md
                            if (((t70077_scrut) isa Application) && (((getfield((t70077_scrut), :fn)) isa Application) && (((getfield((getfield((t70077_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t70077_scrut), :fn)), :fn)), :name)), "real_ge")))))
                                t70082_tp = ((t43244_g))(l70076_k)
                                t70083_tp = (t70082_tp, l69672_n_tm)
                                t70078_m = (l69686_pth_ge, t70083_tp)
                                t70079_md = true
                            end
                        end
                        if !t70079_md
                            t70084_ifr = nothing
                            if (t70070_a)
                                t70085_ar = bn_num_of_int(1)
                                t70086_ar = bn_sub_slash(l70076_k, t70085_ar)
                                t70087_tp = ((t43244_g))(t70086_ar)
                                t70088_tp = (t70087_tp, l69672_n_tm)
                                t70084_ifr = (l69701_pth_strict, t70088_tp)
                            else
                                t70089_tp = ((t43244_g))(l70076_k)
                                t70090_tp = (t70089_tp, l69672_n_tm)
                                t70084_ifr = (l69690_pth_gt, t70090_tp)
                            end
                            t70078_m = t70084_ifr
                            t70079_md = true
                        end
                        if !t70079_md
                            throw(Match_failure("calc_rat.ml", 954, 8))
                        end
                        t70091_lv = t70078_m
                        l70092_pth = getfield((t70091_lv), 1)
                        l70093_inst = getfield((t70091_lv), 2)
                        t70094_ar = concl(t70074_a)
                        t70095_tp = ((t5817_g))(t70094_ar)
                        t70096_c = (t70095_tp, l69670_y_tm)
                        t70097_c = PCons(t70096_c, PCons(l70093_inst, NIL))
                        t70098_ar = concl(l70075_th)
                        t70099_tp = ((t5817_g))(t70098_ar)
                        t70100_c = (t70099_tp, l69669_x_tm)
                        t70101_ar = PCons(t70100_c, t70097_c)
                        t70102_ar = INST(t70101_ar, l70092_pth)
                        t70103_ar = (((t6613_g))(t70102_ar))(l70075_th)
    return (((t6613_g))(t70103_ar))(t70074_a)
end
end
end
            t70105_ar = t1238_g(t70063_a)
            t70114_lv = t653_g((t70106_a) -> begin
    @nospecialize t70106_a
                l70107_i = getfield((t70106_a), 1)
                t70108_ar = ml_array_get(t70062_a, l70107_i)
                t70109_ar = concl(t70108_ar)
                t70110_ar = rator(t70109_ar)
                t70111_ar = rator(t70110_ar)
                t70112_ar = dest_const(t70111_ar)
                t70113_ar = ml_fst(t70112_ar)
    return ml_eq(t70113_ar, "real_gt")
end, t70105_ar)
            l70115_lts = getfield((t70114_lv), 1)
            l70116_rest = getfield((t70114_lv), 2)
            t70117_scrut = l70115_lts
            t70118_m = nothing
            t70119_md = false
            if !t70119_md
                if ((t70117_scrut) isa PNil)
                    t70120_ar = ((l70104_add))(false)
                    t70118_m = t450_g(t70120_ar, l70116_rest, l69678_pth_0)
                    t70119_md = true
                end
            end
            if !t70119_md
                l70122_l = nothing
                l70121_ls = nothing
                if ((t70117_scrut) isa PCons)
                    l70122_l = getfield((t70117_scrut), :head)
                    l70121_ls = getfield((t70117_scrut), :tail)
                    t70123_ar = ml_append_list(l70121_ls, l70116_rest)
                    t70124_ar = ((l70104_add))(false)
                    t70125_ar = t450_g(t70124_ar, t70123_ar, l69678_pth_0)
                    t70118_m = ((((l70104_add))(true))(l70122_l))(t70125_ar)
                    t70119_md = true
                end
            end
            if !t70119_md
                throw(Match_failure("calc_rat.ml", 964, 13))
            end
            l70126_th = t70118_m
            t70127_ar = ((t5990_g))(t69661_g)
            t70128_ar = (((t5919_g))(t70127_ar))(t69075_g)
    return t6333_g(t70128_ar, l70126_th)
end
end
    l70136_is_alien = (t70130_a) -> begin
    @nospecialize t70130_a
        t70131_scrut = t70130_a
        t70132_m = nothing
        t70133_md = false
        if !t70133_md
            l70134_n = nothing
            if (((t70131_scrut) isa Application) && (((getfield((t70131_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t70131_scrut), :fn)), :name)), "real_of_num"))))
                l70134_n = getfield((t70131_scrut), :arg)
                t70135_ar = ((t43361_g))(l70134_n)
                if (ml_not(t70135_ar))
                    t70132_m = true
                    t70133_md = true
                end
            end
        end
        if !t70133_md
            t70132_m = false
            t70133_md = true
        end
        if !t70133_md
            throw(Match_failure("calc_rat.ml", 969, 4))
        end
    return t70132_m
end
    (t70137_a) -> begin
    @nospecialize t70137_a
        return (t70138_a) -> begin
    @nospecialize t70138_a
            t70139_ar = (((t301_g))(is_eq))(concl)
            t70140_lv = t653_g(t70139_ar, t70138_a)
            l70141_eq = getfield((t70140_lv), 1)
            l70142_ineq = getfield((t70140_lv), 2)
            t70149_lv = t653_g((t70143_a) -> begin
    @nospecialize t70143_a
                t70144_ar = concl(t70143_a)
                t70145_ar = rator(t70144_ar)
                t70146_ar = rator(t70145_ar)
                t70147_ar = dest_const(t70146_ar)
                t70148_ar = ml_fst(t70147_ar)
    return ml_eq(t70148_ar, "real_ge")
end, l70142_ineq)
            l70150_le = getfield((t70149_lv), 1)
            l70151_lt = getfield((t70149_lv), 2)
            t70152_ar = (((t301_g))(t69721_cell[]))(t5817_g)
            t70153_ar = (((t301_g))(t70152_ar))(concl)
            l70154_pols = t339_g(t70153_ar)
            l70155_eq_pols = ((l70154_pols))(l70141_eq)
            l70156_le_pols = ((l70154_pols))(l70150_le)
            l70157_lt_pols = ((l70154_pols))(l70151_lt)
            t70158_ar = ml_append_list(l70156_le_pols, l70157_lt_pols)
            t70159_ar = ml_append_list(l70155_eq_pols, t70158_ar)
            t70160_ar = (((t301_g))(t783_g))(t1244_g)
            t70161_ar = t450_g(t70160_ar, t70159_ar, NIL)
            l70162_aliens = t640_g(l70136_is_alien, t70161_ar)
            t70167_ar = (((t339_g))((t70163_a) -> begin
    @nospecialize t70163_a
                t70164_tp = rand(t70163_a)
                t70165_c = (t70164_tp, l69672_n_tm)
                t70166_ar = PCons(t70165_c, NIL)
    return INST(t70166_ar, l69676_pth)
end))(l70162_aliens)
            l70168_le_ = ml_append_list(l70150_le, t70167_ar)
            t70171_ar = (((t339_g))((t70169_a) -> begin
    @nospecialize t70169_a
                t70170_ar = bn_num_of_int(1)
    return t1543_g(t70169_a, t70170_ar)
end))(l70162_aliens)
            l70172_le_pols_ = ml_append_list(l70156_le_pols, t70171_ar)
            l70184_number = (t70173_a) -> begin
    @nospecialize t70173_a
                return (t70174_a) -> begin
    @nospecialize t70174_a
                    t70175_ar = ((t632_g))(t70174_a)
                    t70176_ar = ml_iadd(t70173_a, t70175_ar)
                    t70177_ar = ml_isub(t70176_ar, 1)
                    t70178_ar = t584_g(t70173_a, t70177_ar)
    return t384_g((t70179_a) -> begin
    @nospecialize t70179_a
                        return (t70180_a) -> begin
    @nospecialize t70180_a
                            t70181_lazy = ml_lazy(() -> begin
                                t70182_ar = bn_num_of_int(1)
                                return t1543_g(t70179_a, t70182_ar)
                            end)
                            t70183_tp = t70181_lazy
    return (t70180_a, t70183_tp)
end
end, t70178_ar, t70174_a)
end
end
            l70185_table = ml_hashtbl_create(100)
            l70195_gen = (t70186_a) -> begin
    @nospecialize t70186_a
                t70187_tryr = nothing
                try
                    t70187_tryr = ml_hashtbl_find(l70185_table, t70186_a)
                catch t70189_exn
                    if !(t70189_exn isa MLException); rethrow(); end
                    t70188_tryd = false
                    if !t70188_tryd
                        if ((t70189_exn) isa Not_found)
                            t70190_ar = ml_hashtbl_length(l70185_table)
                            t70191_ar = ml_imul(9973, t70190_ar)
                            t70192_ar = ml_iadd(10007, t70191_ar)
                            l70193_v = bn_num_of_int(t70192_ar)
                            t70194_disc = ml_hashtbl_add(l70185_table, t70186_a, l70193_v)
                            t70187_tryr = l70193_v
                            t70188_tryd = true
                        end
                    end
                    if !t70188_tryd; rethrow(); end
                end
    return t70187_tryr
end
            t70196_ar = ((t632_g))(l70168_le_)
            t70197_ar = ((t632_g))(l70141_eq)
            t70198_ar = ml_iadd(t70197_ar, t70196_ar)
            t70199_tp = (((l70184_number))(t70198_ar))(l70157_lt_pols)
            t70200_ar = ((t632_g))(l70141_eq)
            t70201_tp = (((l70184_number))(t70200_ar))(l70172_le_pols_)
            t70202_tp = (((l70184_number))(0))(l70155_eq_pols)
            t70203_ar = (t70202_tp, t70201_tp, t70199_tp)
            t70204_scrut = ((((t69994_cell[]))(t70137_a))(l70195_gen))(t70203_ar)
            t70205_m = nothing
            t70206_md = false
            if !t70206_md
                l70207_cert = nothing
                if ((t70204_scrut) isa _C253)
                    l70207_cert = getfield((t70204_scrut), :f1)
                    t70209_ar = ml_force(l70207_cert)
                    t70210_ar = ml_append_list(l70168_le_, l70151_lt)
                    t70211_ar = ml_append_list(l70141_eq, t70210_ar)
                    t70212_ar = ml_array_of_list(t70211_ar)
                    t70213_c = (((l70129_refutation))(t70212_ar))(t70209_ar)
                    t70214_tp = Some(t70213_c)
                    t70205_m = (t70214_tp, (t70208_a) -> begin
    @nospecialize t70208_a
    return t948_g
end)
                    t70206_md = true
                end
            end
            if !t70206_md
                l70215_m = nothing
                if ((t70204_scrut) isa _C254)
                    l70215_m = getfield((t70204_scrut), :f1)
                    t70205_m = (nothing, (t70216_a) -> begin
    @nospecialize t70216_a
                        t70217_ar = ((t69721_cell[]))(t70216_a)
    return (((l69754_eval))((t70218_a) -> begin
    @nospecialize t70218_a
                            t70219_ar = ((l70195_gen))(t70218_a)
    return t1294_g(l70215_m, t70218_a, t70219_ar)
end))(t70217_ar)
end)
                    t70206_md = true
                end
            end
            if !t70206_md
                throw(Match_failure("calc_rat.ml", 989, 4))
            end
    return t70205_m
end
end
end
# source calc_rat.ml:1040:1805761
function t70220_g(t70221_a, t70222_a, t70223_a, t70224_a)
    @nospecialize t70221_a
    @nospecialize t70222_a
    @nospecialize t70223_a
    @nospecialize t70224_a
    l70225_rels = getfield((t70221_a), 1)
    l70226_bins = getfield((t70221_a), 2)
    l70227_muls = getfield((t70221_a), 3)
    l70228_pows = getfield((t70221_a), 4)
    l70229_unops = getfield((t70221_a), 5)
    t70230_tp = t5809_g("(x < y <=> y - x > &0) /\\ (x <= y <=> y - x >= &0) /\\\n     (x > y <=> x - y > &0) /\\ (x >= y <=> x - y >= &0) /\\\n     (x:real = y <=> x - y = &0) /\\\n     (~(x < y) <=> x - y >= &0) /\\ (~(x <= y) <=> x - y > &0) /\\\n     (~(x > y) <=> y - x >= &0) /\\ (~(x >= y) <=> y - x > &0)")
    t70231_ar = (t70230_tp, t69281_g)
    l70232_pth_real = t9927_g(t70231_ar)
    l70233_relations = PCons("=", l70225_rels)
    l70234_binops = ml_append_list(l70226_bins, l70227_muls)
    l70235_tynames = (((t339_g))(ml_fst))(t70222_a)
    l70241_is_arith_type = (t70236_a) -> begin
    @nospecialize t70236_a
        t70237_scrut = t70236_a
        t70238_m = nothing
        t70239_md = false
        if !t70239_md
            l70240_s = nothing
            if (((t70237_scrut) isa TypeApplication) && ((ml_tyarg_list((t70237_scrut))) isa PNil))
                l70240_s = getfield((t70237_scrut), :name)
                t70238_m = t764_g(l70240_s, l70235_tynames)
                t70239_md = true
            end
        end
        if !t70239_md
            t70238_m = false
            t70239_md = true
        end
        if !t70239_md
            throw(Match_failure("calc_rat.ml", 1051, 4))
        end
    return t70238_m
end
    l70257_dest_arith = (t70242_a) -> begin
    @nospecialize t70242_a
        t70243_ifr = nothing
        if (t2153_g(t70242_a))
            t70244_tp = rand(t70242_a)
            t70243_ifr = (true, t70244_tp)
        else
            t70243_ifr = (false, t70242_a)
        end
        t70245_lv = t70243_ifr
        l70246_neg = getfield((t70245_lv), 1)
        l70247_atm = getfield((t70245_lv), 2)
        t70248_scrut = l70247_atm
        t70249_m = nothing
        t70250_md = false
        if !t70250_md
            l70251_r = nothing
            l70252_ty = nothing
            l70253_s = nothing
            l70254_t = nothing
            if (((t70248_scrut) isa Application) && (((getfield((t70248_scrut), :fn)) isa Application) && (((getfield((getfield((t70248_scrut), :fn)), :fn)) isa Constant) && (((getfield((getfield((getfield((t70248_scrut), :fn)), :fn)), :ty)) isa TypeApplication) && ((ml_equal((getfield((getfield((getfield((getfield((t70248_scrut), :fn)), :fn)), :ty)), :name)), "fun")) && (((ml_tyarg_list((getfield((getfield((getfield((t70248_scrut), :fn)), :fn)), :ty)))) isa PCons) && ((((getfield((ml_tyarg_list((getfield((getfield((getfield((t70248_scrut), :fn)), :fn)), :ty)))), :head)) isa TypeApplication) && ((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((getfield((t70248_scrut), :fn)), :fn)), :ty)))), :head)))) isa PNil)) && (((getfield((ml_tyarg_list((getfield((getfield((getfield((t70248_scrut), :fn)), :fn)), :ty)))), :tail)) isa PCons) && ((getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((t70248_scrut), :fn)), :fn)), :ty)))), :tail)), :tail)) isa PNil)))))))))
                l70251_r = getfield((getfield((getfield((t70248_scrut), :fn)), :fn)), :name)
                l70252_ty = getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((t70248_scrut), :fn)), :fn)), :ty)))), :head)), :name)
                l70253_s = getfield((getfield((t70248_scrut), :fn)), :arg)
                l70254_t = getfield((t70248_scrut), :arg)
                t70255_bl = t764_g(l70251_r, l70233_relations)
                t70256_br = false
                if t70255_bl
                    t70256_br = t764_g(l70252_ty, l70235_tynames)
                end
                if (t70256_br)
                    t70249_m = (l70246_neg, l70251_r, l70253_s, l70254_t, l70252_ty)
                    t70250_md = true
                end
            end
        end
        if !t70250_md
            t70249_m = ml_failwith("dest_arith")
            t70250_md = true
        end
        if !t70250_md
            throw(Match_failure("calc_rat.ml", 1055, 4))
        end
    return t70249_m
end
    t70258_cell = MLRef(nothing)
    t70259_cell = MLRef(nothing)
    t70258_cell[] = (t70260_a) -> begin
    @nospecialize t70260_a
        return (t70261_a) -> begin
    @nospecialize t70261_a
            return (t70262_a) -> begin
    @nospecialize t70262_a
                t70263_scrut = t70261_a
                t70264_m = nothing
                t70265_md = false
                if !t70265_md
                    l70266_op = nothing
                    l70267_l = nothing
                    l70268_r = nothing
                    if (((t70263_scrut) isa Application) && (((getfield((t70263_scrut), :fn)) isa Application) && ((getfield((getfield((t70263_scrut), :fn)), :fn)) isa Constant)))
                        l70266_op = getfield((getfield((getfield((t70263_scrut), :fn)), :fn)), :name)
                        l70267_l = getfield((getfield((t70263_scrut), :fn)), :arg)
                        l70268_r = getfield((t70263_scrut), :arg)
                        if (t764_g(l70266_op, l70234_binops))
                            t70269_ar = ((((t70258_cell[]))(t70260_a))(l70268_r))(t70262_a)
                            l70270_acc_ = ((((t70258_cell[]))(t70260_a))(l70267_l))(t70269_ar)
                            t70271_bl = t764_g(l70266_op, l70227_muls)
                            t70272_br = false
                            if t70271_bl
                                t70273_ar = ((((t70258_cell[]))(t777_g))(l70267_l))(NIL)
                                t70274_bl = ml_neq(t70273_ar, NIL)
                                t70275_br = false
                                if t70274_bl
                                    t70276_ar = ((((t70258_cell[]))(t777_g))(l70268_r))(NIL)
                                    t70275_br = ml_neq(t70276_ar, NIL)
                                end
                                t70272_br = t70275_br
                            end
                            t70277_ifr = nothing
                            if (t70272_br)
                                t70277_ifr = (((t70260_a))(t70261_a))(l70270_acc_)
                            else
                                t70277_ifr = l70270_acc_
                            end
                            t70264_m = t70277_ifr
                            t70265_md = true
                        end
                    end
                end
                if !t70265_md
                    l70278_op = nothing
                    l70279_x = nothing
                    if (((t70263_scrut) isa Application) && ((getfield((t70263_scrut), :fn)) isa Constant))
                        l70278_op = getfield((getfield((t70263_scrut), :fn)), :name)
                        l70279_x = getfield((t70263_scrut), :arg)
                        if (t764_g(l70278_op, l70229_unops))
                            t70280_ifr = nothing
                            if (ml_eq(l70278_op, "NUMERAL"))
                                t70280_ifr = t70262_a
                            else
                                t70280_ifr = ((((t70258_cell[]))(t70260_a))(l70279_x))(t70262_a)
                            end
                            t70264_m = t70280_ifr
                            t70265_md = true
                        end
                    end
                end
                if !t70265_md
                    l70281_op = nothing
                    l70282_l = nothing
                    l70283_r = nothing
                    if (((t70263_scrut) isa Application) && (((getfield((t70263_scrut), :fn)) isa Application) && ((getfield((getfield((t70263_scrut), :fn)), :fn)) isa Constant)))
                        l70281_op = getfield((getfield((getfield((t70263_scrut), :fn)), :fn)), :name)
                        l70282_l = getfield((getfield((t70263_scrut), :fn)), :arg)
                        l70283_r = getfield((t70263_scrut), :arg)
                        t70284_bl = t764_g(l70281_op, l70228_pows)
                        t70285_br = false
                        if t70284_bl
                            t70285_br = ((t43361_g))(l70283_r)
                        end
                        if (t70285_br)
                            t70264_m = ((((t70258_cell[]))(t70260_a))(l70282_l))(t70262_a)
                            t70265_md = true
                        end
                    end
                end
                if !t70265_md
                    if (((t70263_scrut) isa Application) && (((getfield((t70263_scrut), :fn)) isa Application) && (((getfield((getfield((t70263_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t70263_scrut), :fn)), :fn)), :name)), "DECIMAL")))))
                        t70264_m = t70262_a
                        t70265_md = true
                    end
                end
                if !t70265_md
                    t70286_ifr = nothing
                    if (((t70259_cell[]))(t70261_a))
                        t70287_ar = ((t1829_g))(t70261_a)
                        t70288_ar = ml_snd(t70287_ar)
                        t70289_ar = ((t70258_cell[]))(t70260_a)
                        t70286_ifr = t450_g(t70289_ar, t70288_ar, t70262_a)
                    else
                        t70286_ifr = t70262_a
                    end
                    t70290_ar = t70286_ifr
                    t70264_m = (((t70260_a))(t70261_a))(t70290_ar)
                    t70265_md = true
                end
                if !t70265_md
                    throw(Match_failure("calc_rat.ml", 1060, 4))
                end
    return t70264_m
end
end
end
    t70259_cell[] = (t70291_a) -> begin
    @nospecialize t70291_a
        t70292_ar = ((t1829_g))(t70291_a)
        t70293_scrut = ml_fst(t70292_ar)
        t70294_m = nothing
        t70295_md = false
        if !t70295_md
            l70296_c = nothing
            if ((t70293_scrut) isa Constant)
                l70296_c = getfield((t70293_scrut), :name)
                t70297_ar = ((t816_g))(l70296_c)
                t70294_m = t416_g(t70297_ar, t70224_a)
                t70295_md = true
            end
        end
        if !t70295_md
            t70294_m = false
            t70295_md = true
        end
        if !t70295_md
            throw(Match_failure("calc_rat.ml", 1073, 4))
        end
    return t70294_m
end
    l70315_kind = (t70298_a) -> begin
    @nospecialize t70298_a
        t70299_scrut = t70298_a
        t70300_m = nothing
        t70301_md = false
        if !t70301_md
            l70302_op = nothing
            l70303_t = nothing
            if (((t70299_scrut) isa Application) && ((getfield((t70299_scrut), :fn)) isa Constant))
                l70302_op = getfield((getfield((t70299_scrut), :fn)), :name)
                l70303_t = getfield((t70299_scrut), :arg)
                if (t764_g(l70302_op, l70229_unops))
                    t70300_m = l70303_t
                    t70301_md = true
                end
            end
        end
        if !t70301_md
            t70300_m = t70298_a
            t70301_md = true
        end
        if !t70301_md
            throw(Match_failure("calc_rat.ml", 1079, 14))
        end
        l70304_tm_ = t70300_m
        t70305_ar = ((t1829_g))(l70304_tm_)
        t70306_scrut = ml_fst(t70305_ar)
        t70307_m = nothing
        t70308_md = false
        if !t70308_md
            l70309_c = nothing
            if ((t70306_scrut) isa Constant)
                l70309_c = getfield((t70306_scrut), :name)
                t70310_tryr = nothing
                try
                    t70312_lv = t816_g(l70309_c, t70224_a)
                    l70313_k = getfield((t70312_lv), 3)
                    t70310_tryr = l70313_k
                catch t70314_exn
                    if !(t70314_exn isa MLException); rethrow(); end
                    t70311_tryd = false
                    if !t70311_tryd
                        if ((t70314_exn) isa HolError)
                            t70310_tryr = 0
                            t70311_tryd = true
                        end
                    end
                    if !t70311_tryd; rethrow(); end
                end
                t70307_m = t70310_tryr
                t70308_md = true
            end
        end
        if !t70308_md
            t70307_m = 0
            t70308_md = true
        end
        if !t70308_md
            throw(Match_failure("calc_rat.ml", 1082, 4))
        end
    return t70307_m
end
    t70316_ar = ((t5990_g))(t69661_g)
    t70317_ar = t11246_g(t6264_g, t70223_a)
    t70318_ar = t11246_g(t282_g, PCons(l70232_pth_real, NIL))
    t70319_ar = (((t5919_g))(t70318_ar))(t70317_ar)
    l70320_real_conv = (((t5919_g))(t70319_ar))(t70316_ar)
    l70332_memo = (t70321_a) -> begin
    @nospecialize t70321_a
        l70322_table = ml_hashtbl_create(1000)
    return (t70323_a) -> begin
    @nospecialize t70323_a
            t70324_tryr = nothing
            try
                t70324_tryr = ml_hashtbl_find(l70322_table, t70323_a)
            catch t70326_exn
                if !(t70326_exn isa MLException); rethrow(); end
                t70325_tryd = false
                if !t70325_tryd
                    if ((t70326_exn) isa Not_found)
                        l70327_y = ((t70321_a))(t70323_a)
                        t70328_ar = ml_hashtbl_length(l70322_table)
                        t70329_ifr = nothing
                        if (ml_gt(t70328_ar, 20000))
                            t70329_ifr = ml_hashtbl_reset(l70322_table)
                        end
                        t70330_disc = t70329_ifr
                        t70331_disc = ml_hashtbl_add(l70322_table, t70323_a, l70327_y)
                        t70324_tryr = l70327_y
                        t70325_tryd = true
                    end
                end
                if !t70325_tryd; rethrow(); end
            end
    return t70324_tryr
end
end
    l70345_norm_rule = (t70333_a) -> begin
    @nospecialize t70333_a
        l70334_tm = concl(t70333_a)
        t70335_lv = ((l70257_dest_arith))(l70334_tm)
        l70336_neg = getfield((t70335_lv), 1)
        l70337_r = getfield((t70335_lv), 2)
        l70338_ty = getfield((t70335_lv), 5)
        t70339_bl = l70336_neg
        t70340_br = false
        if t70339_bl
            t70340_br = ml_eq(l70337_r, "=")
        end
        t70341_ifr = nothing
        if (t70340_br)
            t70341_ifr = ml_failwith("norm")
        else
            t70342_ar = t816_g(l70338_ty, t70222_a)
            t70343_ar = ml_fst(t70342_ar)
            t70344_ar = t5919_g(t70343_ar, l70320_real_conv, l70334_tm)
            t70341_ifr = EQ_MP(t70344_ar, t70333_a)
        end
    return t70341_ifr
end
    l70348_norm = ((l70332_memo))((t70346_a) -> begin
    @nospecialize t70346_a
        t70347_ar = ASSUME(t70346_a)
    return ((l70345_norm_rule))(t70347_ar)
end)
    l70358_special_bounds = ((l70332_memo))((t70349_a) -> begin
    @nospecialize t70349_a
        t70350_ar = ((t1829_g))(t70349_a)
        t70351_ar = ml_fst(t70350_ar)
        t70352_ar = dest_const(t70351_ar)
        t70353_ar = ml_fst(t70352_ar)
        t70354_lv = t816_g(t70353_ar, t70224_a)
        l70355_bth = getfield((t70354_lv), 1)
        t70356_ar = ((t6609_g))(l70355_bth)
    return (((t339_g))((t70357_a) -> begin
    @nospecialize t70357_a
    return ((((t8158_g))(rand))(t70357_a))(t70349_a)
end))(t70356_ar)
end)
    l70367_special_cases = (t70359_a) -> begin
    @nospecialize t70359_a
        t70360_ar = ((t1829_g))(t70359_a)
        t70361_ar = ml_fst(t70360_ar)
        t70362_ar = dest_const(t70361_ar)
        t70363_ar = ml_fst(t70362_ar)
        t70364_lv = t816_g(t70363_ar, t70224_a)
        l70365_cth = getfield((t70364_lv), 2)
        t70366_ar = (((t301_g))(t5817_g))(t5817_g)
    return ((((t8158_g))(t70366_ar))(l70365_cth))(t70359_a)
end
    t70368_cell = MLRef(nothing)
    t70368_cell[] = (t70369_a) -> begin
    @nospecialize t70369_a
        return (t70370_a) -> begin
    @nospecialize t70370_a
            t70371_ifr = nothing
            if (t63694_g(t70369_a))
                t70371_ifr = t70370_a
            else
                t70372_scrut = t70369_a
                t70373_m = nothing
                t70374_md = false
                if !t70374_md
                    l70375_l = nothing
                    l70376_r = nothing
                    if (((t70372_scrut) isa Application) && (((getfield((t70372_scrut), :fn)) isa Application) && (((getfield((getfield((t70372_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t70372_scrut), :fn)), :fn)), :name)), "real_add")))))
                        l70375_l = getfield((getfield((t70372_scrut), :fn)), :arg)
                        l70376_r = getfield((t70372_scrut), :arg)
                        t70377_ar = (((t70368_cell[]))(l70376_r))(t70370_a)
                        t70373_m = (((t70368_cell[]))(l70375_l))(t70377_ar)
                        t70374_md = true
                    elseif (((t70372_scrut) isa Application) && (((getfield((t70372_scrut), :fn)) isa Application) && (((getfield((getfield((t70372_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t70372_scrut), :fn)), :fn)), :name)), "real_mul")))))
                        l70375_l = getfield((getfield((t70372_scrut), :fn)), :arg)
                        l70376_r = getfield((t70372_scrut), :arg)
                        t70378_ar = (((t70368_cell[]))(l70376_r))(t70370_a)
                        t70373_m = (((t70368_cell[]))(l70375_l))(t70378_ar)
                        t70374_md = true
                    elseif (((t70372_scrut) isa Application) && (((getfield((t70372_scrut), :fn)) isa Application) && (((getfield((getfield((t70372_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t70372_scrut), :fn)), :fn)), :name)), "real_sub")))))
                        l70375_l = getfield((getfield((t70372_scrut), :fn)), :arg)
                        l70376_r = getfield((t70372_scrut), :arg)
                        t70379_ar = (((t70368_cell[]))(l70376_r))(t70370_a)
                        t70373_m = (((t70368_cell[]))(l70375_l))(t70379_ar)
                        t70374_md = true
                    elseif (((t70372_scrut) isa Application) && (((getfield((t70372_scrut), :fn)) isa Application) && (((getfield((getfield((t70372_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t70372_scrut), :fn)), :fn)), :name)), "real_div")))))
                        l70375_l = getfield((getfield((t70372_scrut), :fn)), :arg)
                        l70376_r = getfield((t70372_scrut), :arg)
                        t70380_ar = (((t70368_cell[]))(l70376_r))(t70370_a)
                        t70373_m = (((t70368_cell[]))(l70375_l))(t70380_ar)
                        t70374_md = true
                    end
                end
                if !t70374_md
                    l70381_l = nothing
                    l70381_l = nothing
                    if (((t70372_scrut) isa Application) && (((getfield((t70372_scrut), :fn)) isa Application) && (((getfield((getfield((t70372_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t70372_scrut), :fn)), :fn)), :name)), "real_pow")))))
                        l70381_l = getfield((getfield((t70372_scrut), :fn)), :arg)
                        t70373_m = (((t70368_cell[]))(l70381_l))(t70370_a)
                        t70374_md = true
                    elseif (((t70372_scrut) isa Application) && (((getfield((t70372_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t70372_scrut), :fn)), :name)), "real_neg"))))
                        l70381_l = getfield((t70372_scrut), :arg)
                        t70373_m = (((t70368_cell[]))(l70381_l))(t70370_a)
                        t70374_md = true
                    end
                end
                if !t70374_md
                    t70373_m = t777_g(t70369_a, t70370_a)
                    t70374_md = true
                end
                if !t70374_md
                    throw(Match_failure("calc_rat.ml", 1115, 4))
                end
                t70371_ifr = t70373_m
            end
    return t70371_ifr
end
end
    t70382_cell = MLRef(nothing)
    t70382_cell[] = (t70383_a) -> begin
    @nospecialize t70383_a
        return (t70384_a) -> begin
    @nospecialize t70384_a
            t70385_scrut = t70383_a
            t70386_m = nothing
            t70387_md = false
            if !t70387_md
                if ((t70385_scrut) isa Application)
                    t70388_ar = ((t43361_g))(t70383_a)
                    if (ml_not(t70388_ar))
                        t70389_scrut = t441_g(rator, t70383_a)
                        t70390_m = nothing
                        t70391_md = false
                        if !t70391_md
                            l70392_c = nothing
                            if ((t70389_scrut) isa Constant)
                                l70392_c = getfield((t70389_scrut), :name)
                                t70393_bl = t764_g(l70392_c, l70234_binops)
                                t70394_br = true
                                if !(t70393_bl)
                                    t70395_bl = t764_g(l70392_c, l70229_unops)
                                    t70396_br = true
                                    if !(t70395_bl)
                                        t70396_br = t764_g(l70392_c, l70233_relations)
                                    end
                                    t70394_br = t70396_br
                                end
                                t70397_ar = t70394_br
                                t70390_m = ml_not(t70397_ar)
                                t70391_md = true
                            end
                        end
                        if !t70391_md
                            if ((t70389_scrut) isa Variable)
                                t70390_m = true
                                t70391_md = true
                            end
                        end
                        if !t70391_md
                            t70390_m = false
                            t70391_md = true
                        end
                        if !t70391_md
                            throw(Match_failure("calc_rat.ml", 1127, 10))
                        end
                        l70398_free = t70390_m
                        t70399_cell = MLRef(nothing)
                        t70400_cell = MLRef(nothing)
                        t70399_cell[] = (t70401_a) -> begin
    @nospecialize t70401_a
                            return (t70402_a) -> begin
    @nospecialize t70402_a
                                t70403_scrut = t70401_a
                                t70404_m = nothing
                                t70405_md = false
                                if !t70405_md
                                    l70406_f = nothing
                                    l70407_x = nothing
                                    if ((t70403_scrut) isa Application)
                                        l70406_f = getfield((t70403_scrut), :fn)
                                        l70407_x = getfield((t70403_scrut), :arg)
                                        t70408_ar = (((t70382_cell[]))(l70407_x))(t70402_a)
                                        t70404_m = (((t70399_cell[]))(l70406_f))(t70408_ar)
                                        t70405_md = true
                                    end
                                end
                                if !t70405_md
                                    t70404_m = t70402_a
                                    t70405_md = true
                                end
                                if !t70405_md
                                    throw(Match_failure("calc_rat.ml", 1132, 10))
                                end
    return t70404_m
end
end
                        t70400_cell[] = (t70409_a) -> begin
    @nospecialize t70409_a
                            return (t70410_a) -> begin
    @nospecialize t70410_a
                                t70411_scrut = t70409_a
                                t70412_m = nothing
                                t70413_md = false
                                if !t70413_md
                                    l70414_f = nothing
                                    l70415_x = nothing
                                    if ((t70411_scrut) isa Application)
                                        l70414_f = getfield((t70411_scrut), :fn)
                                        l70415_x = getfield((t70411_scrut), :arg)
                                        l70416_acc_ = (((t70400_cell[]))(l70414_f))(t70410_a)
                                        t70417_ar = type_of(l70415_x)
                                        t70418_ifr = nothing
                                        if (((l70241_is_arith_type))(t70417_ar))
                                            t70418_ifr = t777_g((l70414_f, l70415_x), l70416_acc_)
                                        else
                                            t70418_ifr = l70416_acc_
                                        end
                                        t70412_m = t70418_ifr
                                        t70413_md = true
                                    end
                                end
                                if !t70413_md
                                    t70412_m = t70410_a
                                    t70413_md = true
                                end
                                if !t70413_md
                                    throw(Match_failure("calc_rat.ml", 1136, 10))
                                end
    return t70412_m
end
end
                        t70419_ifr = nothing
                        if (l70398_free)
                            t70420_ar = (((t70399_cell[]))(t70383_a))(t70384_a)
                            t70419_ifr = (((t70400_cell[]))(t70383_a))(t70420_ar)
                        else
                            t70419_ifr = (((t70399_cell[]))(t70383_a))(t70384_a)
                        end
                        t70386_m = t70419_ifr
                        t70387_md = true
                    end
                end
            end
            if !t70387_md
                t70386_m = t70384_a
                t70387_md = true
            end
            if !t70387_md
                throw(Match_failure("calc_rat.ml", 1124, 4))
            end
    return t70386_m
end
end
    l70422_apps = ((l70332_memo))((t70421_a) -> begin
    @nospecialize t70421_a
    return (((t70382_cell[]))(t70421_a))(NIL)
end)
    l70447_binary = (t70423_a) -> begin
    @nospecialize t70423_a
        return (t70424_a) -> begin
    @nospecialize t70424_a
            t70425_lv = dest_comb(t70424_a)
            l70426_fl = getfield((t70425_lv), 1)
            l70427_r = getfield((t70425_lv), 2)
            l70432_left = (t70428_a) -> begin
    @nospecialize t70428_a
                t70429_ar = rand(l70426_fl)
                t70430_ar = ((t70423_a))(t70429_ar)
                t70431_ar = rator(l70426_fl)
    return (((t5853_g))(t70431_ar))(t70430_ar)
end
            t70433_tryr = nothing
            try
                t70435_c = ((t70423_a))(l70427_r)
                t70433_tryr = Some(t70435_c)
            catch t70436_exn
                if !(t70436_exn isa MLException); rethrow(); end
                t70434_tryd = false
                if !t70434_tryd
                    if ((t70436_exn) isa HolError)
                        t70433_tryr = nothing
                        t70434_tryd = true
                    end
                end
                if !t70434_tryd; rethrow(); end
            end
            t70437_scrut = t70433_tryr
            t70438_m = nothing
            t70439_md = false
            if !t70439_md
                l70440_th = nothing
                if ((t70437_scrut) isa Some)
                    l70440_th = getfield((t70437_scrut), :value)
                    t70441_tryr = nothing
                    try
                        t70443_tp = ((l70432_left))(nothing)
                        t70444_ar = (t70443_tp, l70440_th)
                        t70441_tryr = MK_COMB(t70444_ar)
                    catch t70445_exn
                        if !(t70445_exn isa MLException); rethrow(); end
                        t70442_tryd = false
                        if !t70442_tryd
                            if ((t70445_exn) isa HolError)
                                t70441_tryr = (((t5853_g))(l70426_fl))(l70440_th)
                                t70442_tryd = true
                            end
                        end
                        if !t70442_tryd; rethrow(); end
                    end
                    t70438_m = t70441_tryr
                    t70439_md = true
                end
            end
            if !t70439_md
                if ((t70437_scrut) === nothing)
                    t70446_ar = ((l70432_left))(nothing)
                    t70438_m = t5860_g(t70446_ar, l70427_r)
                    t70439_md = true
                end
            end
            if !t70439_md
                throw(Match_failure("calc_rat.ml", 1149, 4))
            end
    return t70438_m
end
end
    return (t70448_a) -> begin
    @nospecialize t70448_a
        return (t70449_a) -> begin
    @nospecialize t70449_a
            l70452_arith = t669_g((t70450_a) -> begin
    @nospecialize t70450_a
                t70451_tp = ((l70257_dest_arith))(t70450_a)
    return (t70450_a, t70451_tp)
end, t70449_a)
            t70459_lv = t653_g((t70453_a) -> begin
    @nospecialize t70453_a
                l70454_neg = getfield((getfield((t70453_a), 2)), 1)
                l70455_r = getfield((getfield((t70453_a), 2)), 2)
                t70456_bl = l70454_neg
                t70457_br = false
                if t70456_bl
                    t70457_br = ml_eq(l70455_r, "=")
                end
                t70458_ar = t70457_br
    return ml_not(t70458_ar)
end, l70452_arith)
            l70460_pos = getfield((t70459_lv), 1)
            l70461_neqs = getfield((t70459_lv), 2)
            l70462_firsts = ml_hashtbl_create(100)
            l70463_sums = ml_hashtbl_create(100)
            t70475_disc = ml_list_iter((t70464_a) -> begin
    @nospecialize t70464_a
                l70465_r = getfield((getfield((t70464_a), 2)), 2)
                l70466_s = getfield((getfield((t70464_a), 2)), 3)
                l70467_t = getfield((getfield((t70464_a), 2)), 4)
                t70468_ifr = nothing
                if (ml_eq(l70465_r, "="))
                    t70468_ifr = ml_list_iter((t70469_a) -> begin
    @nospecialize t70469_a
                        l70470_al = ((((t70258_cell[]))(t777_g))(t70469_a))(NIL)
                        t70471_ifr = nothing
                        if (ml_eq(l70470_al, NIL))
                            t70472_ar = ((t70448_a))(t70469_a)
                            t70471_ifr = ml_hashtbl_replace(l70462_firsts, t70472_ar, t70469_a)
                        else
                            t70473_ifr = nothing
                            if (ml_neq(l70470_al, PCons(t70469_a, NIL)))
                                t70474_ar = ((t70448_a))(t70469_a)
                                t70473_ifr = ml_hashtbl_replace(l70463_sums, t70474_ar, t70469_a)
                            end
                            t70471_ifr = t70473_ifr
                        end
    return t70471_ifr
end, PCons(l70466_s, PCons(l70467_t, NIL)))
                end
    return t70468_ifr
end, l70460_pos)
            t70476_cell = MLRef(nothing)
            t70476_cell[] = (t70477_a) -> begin
    @nospecialize t70477_a
                t70478_scrut = t70477_a
                t70479_m = nothing
                t70480_md = false
                if !t70480_md
                    l70481_op = nothing
                    l70482_r = nothing
                    if (((t70478_scrut) isa Application) && (((getfield((t70478_scrut), :fn)) isa Application) && ((getfield((getfield((t70478_scrut), :fn)), :fn)) isa Constant)))
                        l70481_op = getfield((getfield((getfield((t70478_scrut), :fn)), :fn)), :name)
                        l70482_r = getfield((t70478_scrut), :arg)
                        t70483_bl = t764_g(l70481_op, l70234_binops)
                        t70484_br = true
                        if !(t70483_bl)
                            t70485_bl = t764_g(l70481_op, l70233_relations)
                            t70486_br = true
                            if !(t70485_bl)
                                t70487_bl = t764_g(l70481_op, l70228_pows)
                                t70488_br = false
                                if t70487_bl
                                    t70488_br = ((t43361_g))(l70482_r)
                                end
                                t70486_br = t70488_br
                            end
                            t70484_br = t70486_br
                        end
                        if (t70484_br)
                            t70479_m = (((l70447_binary))(t70476_cell[]))(t70477_a)
                            t70480_md = true
                        end
                    end
                end
                if !t70480_md
                    l70490_f = nothing
                    l70489_op = nothing
                    l70491_x = nothing
                    if (((t70478_scrut) isa Application) && ((getfield((t70478_scrut), :fn)) isa Constant))
                        l70490_f = getfield((t70478_scrut), :fn)
                        l70489_op = getfield((getfield((t70478_scrut), :fn)), :name)
                        l70491_x = getfield((t70478_scrut), :arg)
                        t70492_bl = ml_eq(l70489_op, "~")
                        t70493_br = true
                        if !(t70492_bl)
                            t70494_bl = t764_g(l70489_op, l70229_unops)
                            t70495_br = false
                            if t70494_bl
                                t70495_br = ml_neq(l70489_op, "NUMERAL")
                            end
                            t70493_br = t70495_br
                        end
                        if (t70493_br)
                            t70496_ar = ((t70476_cell[]))(l70491_x)
                            t70479_m = (((t5853_g))(l70490_f))(t70496_ar)
                            t70480_md = true
                        end
                    end
                end
                if !t70480_md
                    if (((t70478_scrut) isa Application) && (((getfield((t70478_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t70478_scrut), :fn)), :name)), "NUMERAL"))))
                        t70479_m = t266_g(nothing)
                        t70480_md = true
                    elseif (((t70478_scrut) isa Application) && (((getfield((t70478_scrut), :fn)) isa Application) && (((getfield((getfield((t70478_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t70478_scrut), :fn)), :fn)), :name)), "DECIMAL")))))
                        t70479_m = t266_g(nothing)
                        t70480_md = true
                    end
                end
                if !t70480_md
                    l70497_r = ((t70448_a))(t70477_a)
                    t70498_tryr = nothing
                    try
                        t70498_tryr = ml_hashtbl_find(l70462_firsts, l70497_r)
                    catch t70500_exn
                        if !(t70500_exn isa MLException); rethrow(); end
                        t70499_tryd = false
                        if !t70499_tryd
                            if ((t70500_exn) isa Not_found)
                                t70501_disc = ml_hashtbl_add(l70462_firsts, l70497_r, t70477_a)
                                t70498_tryr = t70477_a
                                t70499_tryd = true
                            end
                        end
                        if !t70499_tryd; rethrow(); end
                    end
                    l70502_a = t70498_tryr
                    t70503_bl = ml_phys_eq(l70502_a, t70477_a)
                    t70504_br = true
                    if !(t70503_bl)
                        t70504_br = ml_eq(l70502_a, t70477_a)
                    end
                    t70505_ifr = nothing
                    if (t70504_br)
                        t70505_ifr = t266_g(nothing)
                    else
                        t70506_ar = mk_eq((t70477_a, l70502_a))
                        t70505_ifr = ASSUME(t70506_ar)
                    end
                    t70479_m = t70505_ifr
                    t70480_md = true
                end
                if !t70480_md
                    throw(Match_failure("calc_rat.ml", 1168, 6))
                end
    return t70479_m
end
            l70516_normal = (t70507_a) -> begin
    @nospecialize t70507_a
                t70508_tryr = nothing
                try
                    t70510_ar = concl(t70507_a)
                    t70511_ar = ((t70476_cell[]))(t70510_ar)
                    t70508_tryr = EQ_MP(t70511_ar, t70507_a)
                catch t70512_exn
                    if !(t70512_exn isa MLException); rethrow(); end
                    t70509_tryd = false
                    if !t70509_tryd
                        if ((t70512_exn) isa HolError)
                            t70508_tryr = t70507_a
                            t70509_tryd = true
                        end
                    end
                    if !t70509_tryd; rethrow(); end
                end
                l70513_th_ = t70508_tryr
                t70514_ar = concl(l70513_th_)
                t70515_ar = ((l70348_norm))(t70514_ar)
    return t6468_g(l70513_th_, t70515_ar)
end
            l70526_poly = (t70517_a) -> begin
    @nospecialize t70517_a
                t70518_tryr = nothing
                try
                    t70520_ar = ((t70476_cell[]))(t70517_a)
                    t70521_ar = concl(t70520_ar)
                    t70518_tryr = rand(t70521_ar)
                catch t70522_exn
                    if !(t70522_exn isa MLException); rethrow(); end
                    t70519_tryd = false
                    if !t70519_tryd
                        if ((t70522_exn) isa HolError)
                            t70518_tryr = t70517_a
                            t70519_tryd = true
                        end
                    end
                    if !t70519_tryd; rethrow(); end
                end
                t70523_ar = t70518_tryr
                t70524_ar = ((l70348_norm))(t70523_ar)
                t70525_ar = concl(t70524_ar)
    return ((t5817_g))(t70525_ar)
end
            l70536_valof = (t70527_a) -> begin
    @nospecialize t70527_a
                return (t70528_a) -> begin
    @nospecialize t70528_a
                    t70529_ar = type_of(t70528_a)
                    t70530_ar = dest_type(t70529_ar)
                    t70531_ar = ml_fst(t70530_ar)
                    t70532_lv = t816_g(t70531_ar, t70222_a)
                    l70533_zero = getfield((getfield((t70532_lv), 2)), 2)
                    t70534_ar = mk_eq((t70528_a, l70533_zero))
                    t70535_ar = ((l70526_poly))(t70534_ar)
    return ((t70527_a))(t70535_ar)
end
end
            l70540_neqpairs = (((t339_g))((t70537_a) -> begin
    @nospecialize t70537_a
                l70538_s = getfield((getfield((t70537_a), 2)), 3)
                l70539_t = getfield((getfield((t70537_a), 2)), 4)
    return (l70538_s, l70539_t)
end))(l70461_neqs)
            l70547_fresh = (t70541_a) -> begin
    @nospecialize t70541_a
                return (t70542_a) -> begin
    @nospecialize t70542_a
                    t70543_ar = ml_hashtbl_mem(t70541_a, t70542_a)
                    t70544_bl = ml_not(t70543_ar)
                    t70545_br = false
                    if t70544_bl
                        t70546_disc = ml_hashtbl_add(t70541_a, t70542_a, nothing)
                        t70545_br = true
                    end
    return t70545_br
end
end
            l70548_seen = ml_hashtbl_create(100)
            l70561_args = t450_g((t70549_a) -> begin
    @nospecialize t70549_a
                t70550_ar = ((l70422_apps))(t70549_a)
    return (((t450_g))((t70551_a) -> begin
    @nospecialize t70551_a
                    l70552_f = getfield((t70551_a), 1)
                    l70553_x = getfield((t70551_a), 2)
                    return (t70554_a) -> begin
    @nospecialize t70554_a
                        t70555_tp = ((t70448_a))(l70553_x)
                        t70556_tp = ((t70448_a))(l70552_f)
                        l70557_key = (t70556_tp, t70555_tp)
                        t70558_ifr = nothing
                        if ((((l70547_fresh))(l70548_seen))(l70557_key))
                            t70559_tp = ml_fst(l70557_key)
                            t70560_c = (t70559_tp, l70553_x)
                            t70558_ifr = PCons(t70560_c, t70554_a)
                        else
                            t70558_ifr = t70554_a
                        end
    return t70558_ifr
end
end))(t70550_ar)
end, t70449_a, NIL)
            l70562_seen = ml_hashtbl_create(100)
            l70566_ins = (t70563_a) -> begin
    @nospecialize t70563_a
                return (t70564_a) -> begin
    @nospecialize t70564_a
                    t70565_ifr = nothing
                    if ((((l70547_fresh))(l70562_seen))(t70563_a))
                        t70565_ifr = PCons(t70563_a, t70564_a)
                    else
                        t70565_ifr = t70564_a
                    end
    return t70565_ifr
end
end
            t70570_ar = t450_g((t70567_a) -> begin
    @nospecialize t70567_a
                l70568_x = getfield((t70567_a), 2)
                return (t70569_a) -> begin
    @nospecialize t70569_a
    return ((((t70258_cell[]))(l70566_ins))(l70568_x))(t70569_a)
end
end, l70561_args, NIL)
            t70574_ar = (((t339_g))((t70571_a) -> begin
    @nospecialize t70571_a
                l70572_s = getfield((getfield((t70571_a), 2)), 3)
                l70573_t = getfield((getfield((t70571_a), 2)), 4)
    return (l70572_s, l70573_t)
end))(l70460_pos)
            t70575_ar = ml_append_list(t70574_ar, l70540_neqpairs)
            l70581_als = t450_g((t70576_a) -> begin
    @nospecialize t70576_a
                l70577_s = getfield((t70576_a), 1)
                l70578_t = getfield((t70576_a), 2)
                return (t70579_a) -> begin
    @nospecialize t70579_a
                    t70580_ar = ((((t70258_cell[]))(l70566_ins))(l70578_t))(t70579_a)
    return ((((t70258_cell[]))(l70566_ins))(l70577_s))(t70580_ar)
end
end, t70575_ar, t70570_ar)
            t70582_cell = MLRef(nothing)
            t70583_cell = MLRef(nothing)
            t70582_cell[] = (t70584_a) -> begin
    @nospecialize t70584_a
                return (t70585_a) -> begin
    @nospecialize t70585_a
                    l70586_c = ((t70448_a))(t70585_a)
                    t70587_tryr = nothing
                    try
                        t70589_c = ml_hashtbl_find(l70463_sums, l70586_c)
                        t70587_tryr = Some(t70589_c)
                    catch t70590_exn
                        if !(t70590_exn isa MLException); rethrow(); end
                        t70588_tryd = false
                        if !t70588_tryd
                            if ((t70590_exn) isa Not_found)
                                t70587_tryr = nothing
                                t70588_tryd = true
                            end
                        end
                        if !t70588_tryd; rethrow(); end
                    end
                    t70591_scrut = t70587_tryr
                    t70592_m = nothing
                    t70593_md = false
                    if !t70593_md
                        l70594_r = nothing
                        if ((t70591_scrut) isa Some)
                            l70594_r = getfield((t70591_scrut), :value)
                            t70595_bl = ml_neq(l70594_r, t70585_a)
                            t70596_br = false
                            if t70595_bl
                                t70597_ar = t764_g(l70586_c, t70584_a)
                                t70596_br = ml_not(t70597_ar)
                            end
                            if (t70596_br)
                                t70598_ar = mk_eq((t70585_a, l70594_r))
                                l70599_th = ASSUME(t70598_ar)
                                t70600_tryr = nothing
                                try
                                    t70602_ar = (((t70583_cell[]))(PCons(l70586_c, t70584_a)))(l70594_r)
                                    t70600_tryr = TRANS(l70599_th, t70602_ar)
                                catch t70603_exn
                                    if !(t70603_exn isa MLException); rethrow(); end
                                    t70601_tryd = false
                                    if !t70601_tryd
                                        if ((t70603_exn) isa HolError)
                                            t70600_tryr = l70599_th
                                            t70601_tryd = true
                                        end
                                    end
                                    if !t70601_tryd; rethrow(); end
                                end
                                t70592_m = t70600_tryr
                                t70593_md = true
                            end
                        end
                    end
                    if !t70593_md
                        t70592_m = (((t70583_cell[]))(t70584_a))(t70585_a)
                        t70593_md = true
                    end
                    if !t70593_md
                        throw(Match_failure("calc_rat.ml", 1216, 6))
                    end
    return t70592_m
end
end
            t70583_cell[] = (t70604_a) -> begin
    @nospecialize t70604_a
                return (t70605_a) -> begin
    @nospecialize t70605_a
                    t70606_scrut = t70605_a
                    t70607_m = nothing
                    t70608_md = false
                    if !t70608_md
                        l70609_op = nothing
                        if (((t70606_scrut) isa Application) && (((getfield((t70606_scrut), :fn)) isa Application) && ((getfield((getfield((t70606_scrut), :fn)), :fn)) isa Constant)))
                            l70609_op = getfield((getfield((getfield((t70606_scrut), :fn)), :fn)), :name)
                            if (t764_g(l70609_op, l70234_binops))
                                t70610_ar = ((t70582_cell[]))(t70604_a)
                                t70607_m = (((l70447_binary))(t70610_ar))(t70605_a)
                                t70608_md = true
                            end
                        end
                    end
                    if !t70608_md
                        l70612_f = nothing
                        l70611_op = nothing
                        l70613_x = nothing
                        if (((t70606_scrut) isa Application) && ((getfield((t70606_scrut), :fn)) isa Constant))
                            l70612_f = getfield((t70606_scrut), :fn)
                            l70611_op = getfield((getfield((t70606_scrut), :fn)), :name)
                            l70613_x = getfield((t70606_scrut), :arg)
                            t70614_bl = t764_g(l70611_op, l70229_unops)
                            t70615_br = false
                            if t70614_bl
                                t70615_br = ml_neq(l70611_op, "NUMERAL")
                            end
                            if (t70615_br)
                                t70616_ar = (((t70582_cell[]))(t70604_a))(l70613_x)
                                t70607_m = (((t5853_g))(l70612_f))(t70616_ar)
                                t70608_md = true
                            end
                        end
                    end
                    if !t70608_md
                        t70607_m = t266_g(nothing)
                        t70608_md = true
                    end
                    if !t70608_md
                        throw(Match_failure("calc_rat.ml", 1222, 6))
                    end
    return t70607_m
end
end
            t70617_ar = ml_hashtbl_length(l70463_sums)
            t70618_ifr = nothing
            if (ml_eq(t70617_ar, 0))
                t70618_ifr = NIL
            else
                t70619_ar = ((t70583_cell[]))(NIL)
                t70620_ar = (((t301_g))(l70516_normal))(t70619_ar)
                t70618_ifr = t669_g(t70620_ar, l70581_als)
            end
            l70621_products = t70618_ifr
            t70622_ar = t640_g(t70259_cell[], l70581_als)
            l70626_specials = (((t339_g))((t70623_a) -> begin
    @nospecialize t70623_a
                t70624_ar = ((l70358_special_bounds))(t70623_a)
                t70625_tp = (((t339_g))(l70516_normal))(t70624_ar)
    return (t70623_a, t70625_tp)
end))(t70622_ar)
            t70627_ar = (((t339_g))(ml_snd))(l70626_specials)
            t70628_ar = t708_g(t70627_ar)
            t70629_ar = ml_append_list(l70621_products, t70628_ar)
            t70630_ar = (((t301_g))(l70516_normal))(ASSUME)
            t70631_ar = (((t301_g))(t70630_ar))(ml_fst)
            t70632_ar = (((t339_g))(t70631_ar))(l70460_pos)
            l70633_cs = ml_append_list(t70632_ar, t70629_ar)
            l70645_wrong = (t70634_a) -> begin
    @nospecialize t70634_a
                return (t70635_a) -> begin
    @nospecialize t70635_a
    return t669_g((t70636_a) -> begin
    @nospecialize t70636_a
                        l70637_tm = getfield((t70636_a), 1)
                        l70638_th = ((l70367_special_cases))(l70637_tm)
                        t70639_ar = concl(l70638_th)
                        t70640_ar = ((t2152_g))(t70639_ar)
                        t70644_ifr = nothing
                        if (t592_g((t70641_a) -> begin
    @nospecialize t70641_a
                            t70642_ar = ((l70526_poly))(t70641_a)
                            t70643_ar = ((t70635_a))(t70642_ar)
    return bn_neq_slash(t70643_ar, t948_g)
end, t70640_ar))
                            t70644_ifr = l70638_th
                        else
                            t70644_ifr = t266_g(nothing)
                        end
    return t70644_ifr
end, t70634_a)
end
end
            t70646_scrut = (((t69664_g))(l70315_kind))(l70633_cs)
            t70647_m = nothing
            t70648_md = false
            if !t70648_md
                l70649_th = nothing
                if ((getfield((t70646_scrut), 1)) isa Some)
                    l70649_th = getfield((getfield((t70646_scrut), 1)), :value)
                    t70647_m = PCons(l70649_th, NIL)
                    t70648_md = true
                end
            end
            if !t70648_md
                l70650_value = nothing
                if ((getfield((t70646_scrut), 1)) === nothing)
                    l70650_value = getfield((t70646_scrut), 2)
                    l70651_ths = (((l70645_wrong))(l70626_specials))(l70650_value)
                    t70652_ifr = nothing
                    if (ml_neq(l70651_ths, NIL))
                        t70652_ifr = l70651_ths
                    else
                        t70653_lazy = ml_lazy(() -> begin
                            t70658_ar = t640_g((t70654_a) -> begin
    @nospecialize t70654_a
                                t70655_ar = concl(t70654_a)
                                t70656_ar = ((t5817_g))(t70655_ar)
                                t70657_ar = ((l70650_value))(t70656_ar)
    return bn_eq_slash(t70657_ar, t948_g)
end, l70633_cs)
                            return t450_g((t70659_a) -> begin
    @nospecialize t70659_a
                                return (t70660_a) -> begin
    @nospecialize t70660_a
                                    t70661_ar = concl(t70659_a)
                                    t70662_ar = ((t5817_g))(t70661_ar)
                                    l70663_a = (((t70368_cell[]))(t70662_ar))(NIL)
                                    t70667_lv = t653_g((t70664_a) -> begin
    @nospecialize t70664_a
                                        l70665_b = getfield((t70664_a), 1)
                                        t70666_ar = t790_g(l70663_a, l70665_b)
    return ml_neq(t70666_ar, NIL)
end, t70660_a)
                                    l70668_yes = getfield((t70667_lv), 1)
                                    l70669_no = getfield((t70667_lv), 2)
                                    t70670_ar = (((t339_g))(ml_snd))(l70668_yes)
                                    t70671_c = t708_g(t70670_ar)
                                    t70672_tp = PCons(t70659_a, t70671_c)
                                    t70673_ar = (((t301_g))(t783_g))(ml_fst)
                                    t70674_tp = t450_g(t70673_ar, l70668_yes, l70663_a)
                                    t70675_c = (t70674_tp, t70672_tp)
    return PCons(t70675_c, l70669_no)
end
end, t70658_ar, NIL)
                        end)
                        l70676_groups = t70653_lazy
                        l70690_connected = (t70677_a) -> begin
    @nospecialize t70677_a
                            t70678_ar = concl(t70677_a)
                            t70679_ar = ((t5817_g))(t70678_ar)
                            l70680_a = (((t70368_cell[]))(t70679_ar))(NIL)
                            t70681_ifr = nothing
                            if (ml_eq(l70680_a, NIL))
                                t70681_ifr = PCons(t70677_a, NIL)
                            else
                                t70682_ar = ml_force(l70676_groups)
                                t70688_ar = t669_g((t70683_a) -> begin
    @nospecialize t70683_a
                                    l70684_b = getfield((t70683_a), 1)
                                    l70685_ths = getfield((t70683_a), 2)
                                    t70686_ar = t790_g(l70680_a, l70684_b)
                                    t70687_ifr = nothing
                                    if (ml_neq(t70686_ar, NIL))
                                        t70687_ifr = l70685_ths
                                    else
                                        t70687_ifr = t266_g(nothing)
                                    end
    return t70687_ifr
end, t70682_ar)
                                t70689_c = t708_g(t70688_ar)
                                t70681_ifr = PCons(t70677_a, t70689_c)
                            end
    return t70681_ifr
end
                        l70691_table = ml_hashtbl_create(100)
                        t70712_ar = t450_g((t70692_a) -> begin
    @nospecialize t70692_a
                            l70693_rf = getfield((t70692_a), 1)
                            l70694_x = getfield((t70692_a), 2)
                            return (t70695_a) -> begin
    @nospecialize t70695_a
                                t70696_ar = (((l70536_valof))(l70650_value))(l70694_x)
                                t70697_tp = bn_string_of_num(t70696_ar)
                                l70698_key = (l70693_rf, t70697_tp)
                                l70699_xs = ml_hashtbl_find_all(l70691_table, l70698_key)
                                t70700_disc = ml_hashtbl_add(l70691_table, l70698_key, l70694_x)
    return t450_g((t70701_a) -> begin
    @nospecialize t70701_a
                                    return (t70702_a) -> begin
    @nospecialize t70702_a
                                        t70703_ar = mk_eq((l70694_x, t70701_a))
                                        t70704_ar = ((t7168_g))(t70703_ar)
                                        t70705_bl = t764_g(t70704_ar, t70449_a)
                                        t70706_br = true
                                        if !(t70705_bl)
                                            t70707_ar = mk_eq((t70701_a, l70694_x))
                                            t70708_ar = ((t7168_g))(t70707_ar)
                                            t70706_br = t764_g(t70708_ar, t70449_a)
                                        end
                                        t70709_ifr = nothing
                                        if (t70706_br)
                                            t70709_ifr = t70702_a
                                        else
                                            t70710_ifr = nothing
                                            if (ml_lt(l70694_x, t70701_a))
                                                t70710_ifr = (l70694_x, t70701_a)
                                            else
                                                t70710_ifr = (t70701_a, l70694_x)
                                            end
                                            t70711_c = t70710_ifr
                                            t70709_ifr = PCons(t70711_c, t70702_a)
                                        end
    return t70709_ifr
end
end, l70699_xs, t70695_a)
end
end, l70561_args, NIL)
                        l70713_argpairs = t918_g(t70712_ar)
                        t70714_ar = ml_append_list(l70540_neqpairs, l70713_argpairs)
                        l70788_ths = t450_g((t70715_a) -> begin
    @nospecialize t70715_a
                            l70716_s = getfield((t70715_a), 1)
                            l70717_t = getfield((t70715_a), 2)
                            return (t70718_a) -> begin
    @nospecialize t70718_a
                                t70719_ar = type_of(l70716_s)
                                t70720_ar = dest_type(t70719_ar)
                                t70721_ar = ml_fst(t70720_ar)
                                t70722_lv = t816_g(t70721_ar, t70222_a)
                                l70723_tri = getfield((getfield((t70722_lv), 2)), 1)
                                l70724_branch = getfield((getfield((t70722_lv), 2)), 3)
                                t70725_scrut = l70724_branch
                                t70726_m = nothing
                                t70727_md = false
                                if !t70727_md
                                    if ((t70725_scrut) === nothing)
                                        t70726_m = true
                                        t70727_md = true
                                    end
                                end
                                if !t70727_md
                                    t70726_m = false
                                    t70727_md = true
                                end
                                if !t70727_md
                                    throw(Match_failure("calc_rat.ml", 1286, 22))
                                end
                                l70728_dense = t70726_m
                                t70729_ar = (((l70536_valof))(l70650_value))(l70717_t)
                                t70730_ar = (((l70536_valof))(l70650_value))(l70716_s)
                                l70731_d = bn_sub_slash(t70730_ar, t70729_ar)
                                t70732_bl = bn_neq_slash(l70731_d, t948_g)
                                t70733_br = false
                                if t70732_bl
                                    t70734_bl = l70728_dense
                                    t70735_br = true
                                    if !(t70734_bl)
                                        t70736_bl = bn_is_integer_num(l70731_d)
                                        t70737_br = true
                                        if !(t70736_bl)
                                            t70738_ar = t764_g((l70716_s, l70717_t), l70540_neqpairs)
                                            t70737_br = ml_not(t70738_ar)
                                        end
                                        t70735_br = t70737_br
                                    end
                                    t70733_br = t70735_br
                                end
                                t70739_ifr = nothing
                                if (t70733_br)
                                    t70739_ifr = t70718_a
                                else
                                    t70740_ar = concl(l70723_tri)
                                    t70741_ar = ((t5817_g))(t70740_ar)
                                    t70742_lv = dest_eq(t70741_ar)
                                    l70743_x = getfield((t70742_lv), 1)
                                    l70744_y = getfield((t70742_lv), 2)
                                    l70745_th = INST(PCons((l70716_s, l70743_x), PCons((l70717_t, l70744_y), NIL)), l70723_tri)
                                    t70746_ar = concl(l70745_th)
                                    t70747_ar = rand(t70746_ar)
                                    t70748_lv = ((t2151_g))(t70747_ar)
                                    l70749_lt1 = getfield((t70748_lv), 1)
                                    l70750_lt2 = getfield((t70748_lv), 2)
                                    t70751_bl = t764_g(l70749_lt1, t70449_a)
                                    t70752_br = true
                                    if !(t70751_bl)
                                        t70752_br = t764_g(l70750_lt2, t70449_a)
                                    end
                                    t70753_ifr = nothing
                                    if (t70752_br)
                                        t70753_ifr = t70718_a
                                    else
                                        t70754_ifr = nothing
                                        if (bn_neq_slash(l70731_d, t948_g))
                                            t70754_ifr = PCons(l70745_th, t70718_a)
                                        else
                                            l70772_rule = (t70755_a) -> begin
    @nospecialize t70755_a
                                                t70756_ar = ASSUME(t70755_a)
                                                t70757_ar = ((l70516_normal))(t70756_ar)
                                                l70758_ths = ((l70690_connected))(t70757_ar)
                                                t70759_scrut = (((t69664_g))(l70315_kind))(l70758_ths)
                                                t70760_m = nothing
                                                t70761_md = false
                                                if !t70761_md
                                                    l70762_th = nothing
                                                    if ((getfield((t70759_scrut), 1)) isa Some)
                                                        l70762_th = getfield((getfield((t70759_scrut), 1)), :value)
                                                        t70763_ar = (((t6650_g))(t70755_a))(l70762_th)
                                                        t70764_c = ((t7188_g))(t70763_ar)
                                                        t70765_tp = PCons(t70764_c, NIL)
                                                        t70760_m = (t70765_tp, NIL)
                                                        t70761_md = true
                                                    end
                                                end
                                                if !t70761_md
                                                    l70766_value_ = nothing
                                                    if ((getfield((t70759_scrut), 1)) === nothing)
                                                        l70766_value_ = getfield((t70759_scrut), 2)
                                                        t70770_ar = t640_g((t70767_a) -> begin
    @nospecialize t70767_a
                                                            l70768_bs = getfield((t70767_a), 2)
                                                            t70769_ar = t790_g(l70768_bs, l70758_ths)
    return ml_neq(t70769_ar, NIL)
end, l70626_specials)
                                                        t70771_tp = (((l70645_wrong))(t70770_ar))(l70766_value_)
                                                        t70760_m = (NIL, t70771_tp)
                                                        t70761_md = true
                                                    end
                                                end
                                                if !t70761_md
                                                    throw(Match_failure("calc_rat.ml", 1299, 12))
                                                end
    return t70760_m
end
                                            t70773_lv = ((l70772_rule))(l70749_lt1)
                                            l70774_ths1 = getfield((t70773_lv), 1)
                                            l70775_ws1 = getfield((t70773_lv), 2)
                                            t70776_lv = ((l70772_rule))(l70750_lt2)
                                            l70777_ths2 = getfield((t70776_lv), 1)
                                            l70778_ws2 = getfield((t70776_lv), 2)
                                            l70779_ths = ml_append_list(l70774_ths1, l70777_ths2)
                                            t70780_bl = ml_neq(l70775_ws1, NIL)
                                            t70781_br = true
                                            if !(t70780_bl)
                                                t70781_br = ml_neq(l70778_ws2, NIL)
                                            end
                                            t70782_ifr = nothing
                                            if (t70781_br)
                                                t70783_ar = ml_append_list(l70778_ws2, t70718_a)
                                                t70782_ifr = ml_append_list(l70775_ws1, t70783_ar)
                                            else
                                                t70784_bl = l70728_dense
                                                t70785_br = false
                                                if t70784_bl
                                                    t70786_ar = ((t632_g))(l70779_ths)
                                                    t70785_br = ml_lt(t70786_ar, 2)
                                                end
                                                t70787_ifr = nothing
                                                if (t70785_br)
                                                    t70787_ifr = t70718_a
                                                else
                                                    t70787_ifr = ml_append_list(PCons(l70745_th, l70779_ths), t70718_a)
                                                end
                                                t70782_ifr = t70787_ifr
                                            end
                                            t70754_ifr = t70782_ifr
                                        end
                                        t70753_ifr = t70754_ifr
                                    end
                                    t70739_ifr = t70753_ifr
                                end
    return t70739_ifr
end
end, t70714_ar, NIL)
                        t70789_bl = ml_neq(l70788_ths, NIL)
                        t70790_br = true
                        if !(t70789_bl)
                            t70791_ar = ml_deref(t37879_g)
                            t70792_ar = ml_deref(t37880_g)
                            t70790_br = ml_ge(t70792_ar, t70791_ar)
                        end
                        t70793_ifr = nothing
                        if (t70790_br)
                            t70793_ifr = l70788_ths
                        else
                            l70802_branch = (t70794_a) -> begin
    @nospecialize t70794_a
                                t70795_ar = type_of(t70794_a)
                                t70796_ar = dest_type(t70795_ar)
                                t70797_ar = ml_fst(t70796_ar)
                                t70798_scrut = t816_g(t70797_ar, t70222_a)
                                t70799_m = nothing
                                t70800_md = false
                                if !t70800_md
                                    l70801_b = nothing
                                    if ((getfield((getfield((t70798_scrut), 2)), 3)) isa Some)
                                        l70801_b = getfield((getfield((getfield((t70798_scrut), 2)), 3)), :value)
                                        t70799_m = l70801_b
                                        t70800_md = true
                                    end
                                end
                                if !t70800_md
                                    t70799_m = t266_g(nothing)
                                    t70800_md = true
                                end
                                if !t70800_md
                                    throw(Match_failure("calc_rat.ml", 1318, 10))
                                end
    return t70799_m
end
                            l70808_fracs = t669_g((t70803_a) -> begin
    @nospecialize t70803_a
                                t70804_ar = ((l70802_branch))(t70803_a)
                                t70805_disc = ml_ignore(t70804_ar)
                                l70806_v = (((l70536_valof))(l70650_value))(t70803_a)
                                t70807_ifr = nothing
                                if (bn_is_integer_num(l70806_v))
                                    t70807_ifr = t266_g(nothing)
                                else
                                    t70807_ifr = (t70803_a, l70806_v)
                                end
    return t70807_ifr
end, l70581_als)
                            t70816_ar = t640_g((t70809_a) -> begin
    @nospecialize t70809_a
                                l70810_a = getfield((t70809_a), 1)
                                t70815_ar = t620_g((t70811_a) -> begin
    @nospecialize t70811_a
                                    l70812_b = getfield((t70811_a), 1)
                                    t70813_bl = ml_neq(l70812_b, l70810_a)
                                    t70814_br = false
                                    if t70813_bl
                                        t70814_br = t2027_g(l70812_b, l70810_a)
                                    end
    return t70814_br
end, l70808_fracs)
    return ml_not(t70815_ar)
end, l70808_fracs)
                            l70823_fracs = t889_g((t70817_a) -> begin
    @nospecialize t70817_a
                                l70818_v = getfield((t70817_a), 2)
                                return (t70819_a) -> begin
    @nospecialize t70819_a
                                    l70820_w = getfield((t70819_a), 2)
                                    t70821_ar = bn_abs_num(l70820_w)
                                    t70822_ar = bn_abs_num(l70818_v)
    return bn_lt_slash(t70822_ar, t70821_ar)
end
end, t70816_ar)
                            t70824_tryr = nothing
                            try
                                t70826_ifr = nothing
                                if (ml_eq(l70823_fracs, NIL))
                                    t70826_ifr = t266_g(nothing)
                                else
                                    t70827_ar = ((t632_g))(l70823_fracs)
                                    t70828_ar = ml_deref(t37880_g)
                                    t70829_ar = ml_imod(t70828_ar, t70827_ar)
                                    t70830_lv = t366_g(t70829_ar, l70823_fracs)
                                    l70831_a = getfield((t70830_lv), 1)
                                    l70832_v = getfield((t70830_lv), 2)
                                    t70833_lv = ((l70802_branch))(l70831_a)
                                    l70834_th = getfield((t70833_lv), 1)
                                    l70835_mk = getfield((t70833_lv), 2)
                                    t70836_ar = concl(l70834_th)
                                    l70837_le = ((t5817_g))(t70836_ar)
                                    t70838_disc = ml_incr(t37880_g)
                                    t70839_tp = rand(l70837_le)
                                    t70840_ar = bn_floor_num(l70832_v)
                                    t70841_tp = ((l70835_mk))(t70840_ar)
                                    t70842_c = (t70841_tp, t70839_tp)
                                    t70843_c = PCons(t70842_c, NIL)
                                    t70844_tp = ((t5817_g))(l70837_le)
                                    t70845_c = (l70831_a, t70844_tp)
                                    t70846_ar = PCons(t70845_c, t70843_c)
                                    t70847_c = INST(t70846_ar, l70834_th)
                                    t70826_ifr = PCons(t70847_c, NIL)
                                end
                                t70824_tryr = t70826_ifr
                            catch t70848_exn
                                if !(t70848_exn isa MLException); rethrow(); end
                                t70825_tryd = false
                                if !t70825_tryd
                                    if ((t70848_exn) isa HolError)
                                        t70824_tryr = NIL
                                        t70825_tryd = true
                                    end
                                end
                                if !t70825_tryd; rethrow(); end
                            end
                            t70793_ifr = t70824_tryr
                        end
                        t70652_ifr = t70793_ifr
                    end
                    t70647_m = t70652_ifr
                    t70648_md = true
                end
            end
            if !t70648_md
                throw(Match_failure("calc_rat.ml", 1242, 4))
            end
    return t70647_m
end
end
end
function t70220_g(t70849_a)
    @nospecialize t70849_a
    return (t70850_a) -> begin
    @nospecialize t70850_a
        return (t70851_a) -> begin
    @nospecialize t70851_a
        return (t70852_a) -> begin
    @nospecialize t70852_a
        return t70220_g(t70849_a, t70850_a, t70851_a, t70852_a)
end
end
end
end
# source calc_rat.ml:1360:1821896
const t70853_g = let
    l70854_syntax = ml_ref((NIL, NIL, NIL, NIL, NIL))
    l70855_types = ml_ref(NIL)
    l70856_pushes = ml_ref(NIL)
    l70857_specials = ml_ref(NIL)
    (t70858_a) -> begin
    @nospecialize t70858_a
        return (t70859_a) -> begin
    @nospecialize t70859_a
            l70860_rels = getfield((t70859_a), 1)
            l70861_bins = getfield((t70859_a), 2)
            l70862_muls = getfield((t70859_a), 3)
            l70863_pows = getfield((t70859_a), 4)
            l70864_unops = getfield((t70859_a), 5)
            return (t70865_a) -> begin
    @nospecialize t70865_a
                l70866_conv = getfield((t70865_a), 1)
                l70867_push = getfield((t70865_a), 2)
                return (t70868_a) -> begin
    @nospecialize t70868_a
                    return (t70869_a) -> begin
    @nospecialize t70869_a
                        t70870_lv = ml_deref(l70854_syntax)
                        l70871_rels0 = getfield((t70870_lv), 1)
                        l70872_bins0 = getfield((t70870_lv), 2)
                        l70873_muls0 = getfield((t70870_lv), 3)
                        l70874_pows0 = getfield((t70870_lv), 4)
                        l70875_unops0 = getfield((t70870_lv), 5)
                        t70876_tp = ml_append_list(l70875_unops0, l70864_unops)
                        t70877_tp = ml_append_list(l70874_pows0, l70863_pows)
                        t70878_tp = ml_append_list(l70873_muls0, l70862_muls)
                        t70879_tp = ml_append_list(l70872_bins0, l70861_bins)
                        t70880_tp = ml_append_list(l70871_rels0, l70860_rels)
                        t70881_ar = (t70880_tp, t70879_tp, t70878_tp, t70877_tp, t70876_tp)
                        t70882_disc = ml_assign!(l70854_syntax, t70881_ar)
                        t70883_ar = ml_deref(l70855_types)
                        t70884_ar = ml_append_list(t70883_ar, PCons((t70858_a, (l70866_conv, t70868_a)), NIL))
                        t70885_disc = ml_assign!(l70855_types, t70884_ar)
                        t70886_ar = ml_deref(l70856_pushes)
                        t70887_ar = ml_append_list(t70886_ar, l70867_push)
                        t70888_disc = ml_assign!(l70856_pushes, t70887_ar)
                        t70889_ar = ml_deref(l70857_specials)
                        t70890_ar = ml_append_list(t70889_ar, t70869_a)
                        t70891_disc = ml_assign!(l70857_specials, t70890_ar)
                        t70892_ar = ml_deref(t38973_g)
                        t70893_ar = ml_append_list(l70864_unops, t70892_ar)
                        t70894_ar = ml_append_list(l70863_pows, t70893_ar)
                        t70895_ar = ml_append_list(l70862_muls, t70894_ar)
                        t70896_ar = ml_append_list(l70861_bins, t70895_ar)
                        t70897_ar = ml_append_list(l70860_rels, t70896_ar)
                        t70898_disc = ml_assign!(t38973_g, t70897_ar)
                        t70899_ar = ml_deref(l70857_specials)
                        t70900_ar = ml_deref(l70856_pushes)
                        t70901_ar = ml_deref(l70855_types)
                        t70902_ar = ml_deref(l70854_syntax)
                        t70903_tp = t70220_g(t70902_ar, t70901_ar, t70900_ar, t70899_ar)
                        t70904_c = ("arith", t70903_tp)
                        t70905_ar = PCons(t70904_c, NIL)
                        t70906_ar = ml_deref(t40576_g)
                        t70909_ar = t640_g((t70907_a) -> begin
    @nospecialize t70907_a
                            l70908_s = getfield((t70907_a), 1)
    return ml_neq(l70908_s, "arith")
end, t70906_ar)
                        t70910_ar = ml_append_list(t70909_ar, t70905_ar)
    return ml_assign!(t40576_g, t70910_ar)
end
end
end
end
end
end
# source calc_rat.ml:1380:1822906
const t70911_evalres = let
    t70912_ar = t5809_g("min x y:real = x \\/ min x y = y")
    t70913_tp = ((t69264_g))(t70912_ar)
    t70914_ar = t5809_g("x:real >= min x y /\\ y >= min x y")
    t70915_tp = ((t69264_g))(t70914_ar)
    t70916_tp = (t70915_tp, t70913_tp, 2)
    t70917_c = ("real_min", t70916_tp)
    t70918_c = PCons(t70917_c, NIL)
    t70919_ar = t5809_g("max x y:real = x \\/ max x y = y")
    t70920_tp = ((t69264_g))(t70919_ar)
    t70921_ar = t5809_g("x:real <= max x y /\\ y <= max x y")
    t70922_tp = ((t69264_g))(t70921_ar)
    t70923_tp = (t70922_tp, t70920_tp, 1)
    t70924_c = ("real_max", t70923_tp)
    t70925_c = PCons(t70924_c, t70918_c)
    t70926_ar = t5809_g("abs x:real = x \\/ abs x = --x")
    t70927_tp = ((t69264_g))(t70926_ar)
    t70928_ar = t5809_g("x:real <= abs x /\\ --x <= abs x")
    t70929_tp = ((t69264_g))(t70928_ar)
    t70930_tp = (t70929_tp, t70927_tp, 1)
    t70931_c = ("real_abs", t70930_tp)
    t70932_ar = PCons(t70931_c, t70925_c)
    t70933_tp = t5809_g("&0:real")
    t70934_ar = t5809_g("x:real = y \\/ x < y \\/ y < x")
    t70935_tp = ((t69264_g))(t70934_ar)
    t70936_ar = (t70935_tp, t70933_tp, nothing)
    t70937_d = ((((((t70853_g))("real"))((PCons("real_lt", PCons("real_le", PCons("real_gt", PCons("real_ge", NIL)))), PCons("real_add", PCons("real_sub", PCons("real_div", NIL))), PCons("real_mul", NIL), PCons("real_pow", NIL), PCons("real_neg", PCons("real_of_num", NIL)))))((t5918_g, PCons(t68455_g, NIL))))(t70936_ar))(t70932_ar)
    nothing
end
# source calc_rat.ml:1401:1824092
const t70938_evalres = let
    t70939_c = ((t6377_g))(t43813_g)
    t70940_ar = PCons(t70939_c, PCons(t43994_g, PCons(t43988_g, PCons(t43986_g, PCons(t44202_g, PCons(t44179_g, NIL))))))
    t70941_ar = t11320_g(t70940_ar)
    t70942_ar = t11320_g(PCons(t63058_g, PCons(t63057_g, PCons(t63056_g, NIL))))
    t70943_tp = (((t8548_g))(t70942_ar))(t70941_ar)
    t70944_tp = t5809_g("(m < n <=> real_of_num m + &1 <= real_of_num n) /\\\n   (m <= n <=> real_of_num m <= real_of_num n) /\\\n   (m > n <=> real_of_num n + &1 <= real_of_num m) /\\\n   (m >= n <=> real_of_num n <= real_of_num m) /\\\n   (m = n <=> real_of_num m = real_of_num n) /\\\n   (~(m < n) <=> real_of_num n <= real_of_num m) /\\\n   (~(m <= n) <=> real_of_num n + &1 <= real_of_num m) /\\\n   (~(m > n) <=> real_of_num m <= real_of_num n) /\\\n   (~(m >= n) <=> real_of_num m + &1 <= real_of_num n)")
    t70945_ar = (t70944_tp, t70943_tp)
    l70946_pth = t9927_g(t70945_ar)
    t70947_tp = t11320_g(PCons(t63059_g, NIL))
    t70948_tp = t5809_g("real_of_num(NUMERAL k * n) = real_of_num(NUMERAL k) * real_of_num n /\\\n   real_of_num(n * NUMERAL k) = real_of_num n * real_of_num(NUMERAL k)")
    t70949_ar = (t70948_tp, t70947_tp)
    l70950_pth_mul = t9927_g(t70949_ar)
    t70951_cell = MLRef(nothing)
    t70951_cell[] = (t70952_a) -> begin
    @nospecialize t70952_a
        t70953_scrut = t70952_a
        t70954_m = nothing
        t70955_md = false
        if !t70955_md
            if (((t70953_scrut) isa Application) && (((getfield((t70953_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t70953_scrut), :fn)), :name)), "SUC"))))
                t70956_ar = t11246_g(t282_g, PCons(t43813_g, NIL))
                t70957_ar = ((t5977_g))(t70951_cell[])
                t70954_m = t5919_g(t70957_ar, t70956_ar, t70952_a)
                t70955_md = true
            end
        end
        if !t70955_md
            if (((t70953_scrut) isa Application) && (((getfield((t70953_scrut), :fn)) isa Application) && (((getfield((getfield((t70953_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t70953_scrut), :fn)), :fn)), :name)), "+")))))
                t70954_m = t6067_g(t70951_cell[], t70952_a)
                t70955_md = true
            elseif (((t70953_scrut) isa Application) && (((getfield((t70953_scrut), :fn)) isa Application) && (((getfield((getfield((t70953_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t70953_scrut), :fn)), :fn)), :name)), "*")))))
                t70954_m = t6067_g(t70951_cell[], t70952_a)
                t70955_md = true
            end
        end
        if !t70955_md
            t70954_m = REFL(t70952_a)
            t70955_md = true
        end
        if !t70955_md
            throw(Match_failure("calc_rat.ml", 1418, 2))
        end
    return t70954_m
end
    l70965_conv = (t70958_a) -> begin
    @nospecialize t70958_a
        t70959_ar = t11246_g(t282_g, PCons(l70946_pth, NIL))
        t70960_ar = (((t5919_g))(t70951_cell[]))(t51520_g)
        t70961_ar = ((t6067_g))(t70960_ar)
        t70962_ifr = nothing
        if (t2153_g(t70958_a))
            t70962_ifr = t5977_g
        else
            t70962_ifr = t282_g
        end
        t70963_fn = t70962_ifr
        t70964_ar = ((t70963_fn))(t70961_ar)
    return t5919_g(t70964_ar, t70959_ar, t70958_a)
end
    t70966_ar = t17435_g(NIL)
    t70967_ar = t11320_g(PCons(t43992_g, NIL))
    t70968_tp = (((t8548_g))(t70967_ar))(t70966_ar)
    t70969_tp = t5809_g("MIN x y = x \\/ MIN x y = y")
    t70970_ar = (t70969_tp, t70968_tp)
    t70971_tp = t9927_g(t70970_ar)
    t70972_ar = t17435_g(PCons(t44109_g, PCons(t44027_g, NIL)))
    t70973_ar = t11320_g(PCons(t43992_g, PCons(t43986_g, NIL)))
    t70974_tp = (((t8548_g))(t70973_ar))(t70972_ar)
    t70975_tp = t5809_g("x >= MIN x y /\\ y >= MIN x y")
    t70976_ar = (t70975_tp, t70974_tp)
    t70977_tp = t9927_g(t70976_ar)
    t70978_tp = (t70977_tp, t70971_tp, 2)
    t70979_c = ("MIN", t70978_tp)
    t70980_c = PCons(t70979_c, NIL)
    t70981_ar = t17435_g(NIL)
    t70982_ar = t11320_g(PCons(t43990_g, NIL))
    t70983_tp = (((t8548_g))(t70982_ar))(t70981_ar)
    t70984_tp = t5809_g("MAX x y = x \\/ MAX x y = y")
    t70985_ar = (t70984_tp, t70983_tp)
    t70986_tp = t9927_g(t70985_ar)
    t70987_ar = t17435_g(PCons(t44109_g, PCons(t44027_g, NIL)))
    t70988_ar = t11320_g(PCons(t43990_g, NIL))
    t70989_tp = (((t8548_g))(t70988_ar))(t70987_ar)
    t70990_tp = t5809_g("x <= MAX x y /\\ y <= MAX x y")
    t70991_ar = (t70990_tp, t70989_tp)
    t70992_tp = t9927_g(t70991_ar)
    t70993_tp = (t70992_tp, t70986_tp, 1)
    t70994_c = ("MAX", t70993_tp)
    t70995_ar = PCons(t70994_c, t70980_c)
    t70996_tp = t11320_g(PCons(t44137_g, NIL))
    t70997_tp = t5809_g("x:num <= k \\/ k < x")
    t70998_ar = (t70997_tp, t70996_tp)
    t70999_tp = t9927_g(t70998_ar)
    t71000_c = (t70999_tp, t43244_g)
    t71001_tp = Some(t71000_c)
    t71002_tp = t5809_g("0")
    t71003_tp = t17435_g(PCons(t44115_g, NIL))
    t71004_tp = t5809_g("x:num = y \\/ x < y \\/ y < x")
    t71005_ar = (t71004_tp, t71003_tp)
    t71006_tp = t9927_g(t71005_ar)
    t71007_ar = (t71006_tp, t71002_tp, t71001_tp)
    t71008_c = ((t6377_g))(t65361_g)
    t71009_c = PCons(t71008_c, PCons(l70950_pth_mul, NIL))
    t71010_c = ((t6377_g))(t63058_g)
    t71011_tp = PCons(t71010_c, t71009_c)
    t71012_ar = (l70965_conv, t71011_tp)
    t71013_d = ((((((t70853_g))("num"))((PCons("<", PCons("<=", PCons(">", PCons(">=", NIL)))), PCons("+", NIL), PCons("*", NIL), NIL, PCons("SUC", PCons("NUMERAL", NIL)))))(t71012_ar))(t71007_ar))(t70995_ar)
    nothing
end
# source calc_rat.ml:1441:1825996
const t71014_evalres = let
    t71015_ar = ml_deref(t38974_g)
    t71016_ar = ml_append_list(PCons("real_add", PCons("real_mul", PCons("+", PCons("*", NIL)))), t71015_ar)
    t71017_d = ml_assign!(t38974_g, t71016_ar)
    nothing
end
# source calc_rat.ml:1448:1826395
const t71018_evalres = let
    t71019_ar = t11320_g(PCons(t43721_g, PCons(t43185_g, PCons(t43813_g, NIL))))
    t71020_tp = (((t8548_g))(t43188_g))(t71019_ar)
    t71021_tp = t5809_g("!n. (n = 0 ==> PRE n = 0) /\\ (~(n = 0) ==> PRE n + 1 = n)")
    t71022_ar = (t71021_tp, t71020_tp)
    t71023_c = t9927_g(t71022_ar)
    t71024_c = PCons(t71023_c, PCons(t45523_g, PCons(t45527_g, PCons(t45531_g, PCons(t46300_g, PCons(t46306_g, NIL))))))
    t71025_tp = t11320_g(PCons(t45084_g, PCons(t45066_g, NIL)))
    t71026_tp = t5809_g("!m n:num. (n <= m ==> (m - n) + n = m) /\\ (m <= n ==> m - n = 0)")
    t71027_ar = (t71026_tp, t71025_tp)
    t71028_c = t9927_g(t71027_ar)
    t71029_ar = PCons(t71028_c, t71024_c)
    t71030_d = t40557_g(t71029_ar)
    nothing
end
# source calc_rat.ml:1455:1826730
