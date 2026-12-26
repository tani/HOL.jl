# Generated from HOL Light source `class.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source class.ml:16:385000
const t13483_g = let
    t13484_ar = t5809_g("!t:A->B. (\\x. t x) = t")
    new_axiom(t13484_ar)
end
# source class.ml:19:385053
const t13485_g = let
    l13486_t = t5809_g("t:A->B")
    t13487_tp = ((t9342_g))(t13483_g)
    t13488_tp = t5809_g("(\\x. (t:A->B) x) = t")
    t13489_ar = (t13488_tp, t13487_tp)
    l13490_pth = t9927_g(t13489_ar)
    (t13491_a) -> begin
    @nospecialize t13491_a
        t13492_tryr = nothing
        try
            t13494_lv = dest_abs(t13491_a)
            l13495_bv = getfield((t13494_lv), 1)
            l13496_bod = getfield((t13494_lv), 2)
            t13497_lv = dest_comb(l13496_bod)
            l13498_l = getfield((t13497_lv), 1)
            l13499_r = getfield((t13497_lv), 2)
            t13500_bl = ml_eq(l13499_r, l13495_bv)
            t13501_br = false
            if t13500_bl
                t13502_ar = vfree_in(l13495_bv, l13498_l)
                t13501_br = ml_not(t13502_ar)
            end
            t13503_ifr = nothing
            if (t13501_br)
                t13504_tp = type_of(l13496_bod)
                t13505_c = (t13504_tp, bty)
                t13506_c = PCons(t13505_c, NIL)
                t13507_tp = type_of(l13495_bv)
                t13508_c = (t13507_tp, aty)
                t13509_ar = PCons(t13508_c, t13506_c)
                t13510_ar = ((((t6453_g))(t13509_ar))(PCons((l13498_l, l13486_t), NIL)))(l13490_pth)
                t13511_ar = REFL(t13491_a)
                t13503_ifr = TRANS(t13511_ar, t13510_ar)
            else
                t13503_ifr = t266_g(nothing)
            end
            t13492_tryr = t13503_ifr
        catch t13512_exn
            if !(t13512_exn isa MLException); rethrow(); end
            t13493_tryd = false
            if !t13493_tryd
                if ((t13512_exn) isa HolError)
                    t13492_tryr = ml_failwith("ETA_CONV")
                    t13493_tryd = true
                end
            end
            if !t13493_tryd; rethrow(); end
        end
    return t13492_tryr
end
end
# source class.ml:30:385431
const t13513_g = let
    t13514_ar = t11320_g(PCons(t13483_g, NIL))
    t13515_ar = t5809_g("x:A")
    t13516_ar = ((t6794_g))(t13515_ar)
    t13517_ar = t5809_g("x:A")
    t13518_ar = ((ml_curried(ABS, 2)))(t13517_ar)
    t13519_ar = (((t301_g))(t9046_g))(t13518_ar)
    t13520_ar = (((t301_g))(t13519_ar))(t13516_ar)
    t13521_ar = t9477_g(t13520_ar)
    t13522_ar = ((t8574_g))(t9225_g)
    t13523_ar = (((t8548_g))(t13522_ar))(t13521_ar)
    t13524_tp = (((t8548_g))(t13523_ar))(t13514_ar)
    t13525_tp = t5809_g("!(f:A->B) g. (!x. f x = g x) ==> f = g")
    t13526_ar = (t13525_tp, t13524_tp)
    t9927_g(t13526_ar)
end
# source class.ml:35:385591
const t13527_g = let
    t13528_c = ((t9342_g))(t13513_g)
    t13529_c = PCons(t13528_c, NIL)
    t13530_ar = t9477_g(t8981_g)
    t13531_ar = (((t8548_g))(t13530_ar))(t9225_g)
    t13532_c = (((t8548_g))(t13531_ar))(t8893_g)
    t13533_ar = PCons(t13532_c, t13529_c)
    t13534_ar = ((t8574_g))(t9225_g)
    t13535_ar = (((t8548_g))(t13534_ar))(t9062_g)
    t13536_tp = (((t8549_g))(t13535_ar))(t13533_ar)
    t13537_tp = t5809_g("!(f:A->B) g. f = g <=> (!x. f x = g x)")
    t13538_ar = (t13537_tp, t13536_tp)
    t9927_g(t13538_ar)
end
# source class.ml:45:386021
const t13539_evalres = let
    t13540_tp = t5802_g("(A->bool)->A")
    t13541_ar = ("@", t13540_tp)
    t13542_d = new_constant(t13541_ar)
    nothing
end
# source class.ml:47:386058
const t13543_evalres = let
    t13544_d = ((t2838_g))("@")
    nothing
end
# source class.ml:49:386081
const t13545_g = let
    ((t2074_g))("@")
end
# source class.ml:50:386113
const t13546_g = let
    ((t2083_g))("@")
end
# source class.ml:51:386149
const t13547_g = let
    t2094_g("@")
end
# source class.ml:53:386182
const t13548_g = let
    t13549_ar = t5809_g("!P (x:A). P x ==> P((@) P)")
    new_axiom(t13549_ar)
end
# source class.ml:60:386482
const t13550_g = let
    t13551_ar = ((t8710_g))(t8859_g)
    t13552_ar = t5809_g("((@) P):A")
    t13553_ar = ((t9224_g))(t13552_ar)
    t13554_ar = (((t8548_g))(t9020_g))(t13553_ar)
    t13555_c = (((t8548_g))(t13554_ar))(t13551_ar)
    t13556_c = PCons(t13555_c, NIL)
    t13557_ar = ((t9342_g))(t13548_g)
    t13558_ar = ((t9489_g))(t9046_g)
    t13559_ar = t9477_g(t13558_ar)
    t13560_c = (((t8548_g))(t13559_ar))(t13557_ar)
    t13561_ar = PCons(t13560_c, t13556_c)
    t13562_c = ((t6377_g))(t13483_g)
    t13563_ar = PCons(t13562_c, NIL)
    t13564_ar = (((t301_g))(t5990_g))(t5977_g)
    t13565_ar = t11311_g(t13564_ar, t13563_ar)
    t13566_ar = t5809_g("P:A->bool")
    t13567_ar = ((t9222_g))(t13566_ar)
    t13568_ar = t9360_g(t13513_g)
    t13569_ar = (((t8548_g))(t13568_ar))(t8989_g)
    t13570_ar = (((t8548_g))(t13569_ar))(t13567_ar)
    t13571_ar = (((t8548_g))(t13570_ar))(t13565_ar)
    t13572_ar = (((t8548_g))(t13571_ar))(t9062_g)
    t13573_tp = (((t8549_g))(t13572_ar))(t13561_ar)
    t13574_tp = t5809_g("(?) = \\P:A->bool. P ((@) P)")
    t13575_ar = (t13574_tp, t13573_tp)
    t9927_g(t13575_ar)
end
# source class.ml:72:387064
const t13576_g = let
    l13577_P = t5809_g("P:A->bool")
    t13578_tp = t11388_g(PCons(t13548_g, PCons(t13483_g, NIL)))
    t13579_tp = t5809_g("(?) (P:A->bool) ==> P((@) P)")
    t13580_ar = (t13579_tp, t13578_tp)
    l13581_pth = t9927_g(t13580_ar)
    (t13582_a) -> begin
    @nospecialize t13582_a
        t13583_tryr = nothing
        try
            t13585_ar = concl(t13582_a)
            l13586_abs = rand(t13585_ar)
            t13587_ar = t1806_g(l13586_abs)
            l13588_ty = type_of(t13587_ar)
            t13589_ar = ((((t6453_g))(PCons((l13588_ty, aty), NIL)))(PCons((l13586_abs, l13577_P), NIL)))(l13581_pth)
            t13590_ar = (((t6613_g))(t13589_ar))(t13582_a)
            t13583_tryr = t6333_g(t5839_g, t13590_ar)
        catch t13591_exn
            if !(t13591_exn isa MLException); rethrow(); end
            t13584_tryd = false
            if !t13584_tryd
                if ((t13591_exn) isa HolError)
                    t13583_tryr = ml_failwith("SELECT_RULE")
                    t13584_tryd = true
                end
            end
            if !t13584_tryd; rethrow(); end
        end
    return t13583_tryr
end
end
# source class.ml:83:387398
const t13592_g = let
    l13593_P = t5809_g("P:A->bool")
    t13594_ar = t11320_g(PCons(t13550_g, NIL))
    t13595_ar = (((t8548_g))(t13594_ar))(t8989_g)
    t13596_tp = (((t8548_g))(t13595_ar))(t8893_g)
    t13597_tp = t5809_g("(P:A->bool)((@) P) = (?) P")
    t13598_ar = (t13597_tp, t13596_tp)
    l13599_pth = t9927_g(t13598_ar)
    (t13600_a) -> begin
    @nospecialize t13600_a
        t13601_tryr = nothing
        try
            l13610_is_epsok = (t13603_a) -> begin
    @nospecialize t13603_a
                t13604_bl = ((t13545_g))(t13603_a)
                t13605_br = false
                if t13604_bl
                    t13606_lv = ((t13546_g))(t13603_a)
                    l13607_bv = getfield((t13606_lv), 1)
                    l13608_bod = getfield((t13606_lv), 2)
                    t13609_ar = vsubst(PCons((t13603_a, l13607_bv), NIL), l13608_bod)
                    t13605_br = aconv(t13600_a, t13609_ar)
                end
    return t13605_br
end
            l13611_pickeps = t2046_g(l13610_is_epsok, t13600_a)
            l13612_abs = rand(l13611_pickeps)
            t13613_ar = t1806_g(l13612_abs)
            l13614_ty = type_of(t13613_ar)
            t13615_ar = ((((t6453_g))(PCons((l13614_ty, aty), NIL)))(PCons((l13612_abs, l13593_P), NIL)))(l13599_pth)
            t13616_ar = ((t5990_g))(t5839_g)
            t13601_tryr = t6333_g(t13616_ar, t13615_ar)
        catch t13617_exn
            if !(t13617_exn isa MLException); rethrow(); end
            t13602_tryd = false
            if !t13602_tryd
                if ((t13617_exn) isa HolError)
                    t13601_tryr = ml_failwith("SELECT_CONV")
                    t13602_tryd = true
                end
            end
            if !t13602_tryd; rethrow(); end
        end
    return t13601_tryr
end
end
# source class.ml:102:388206
const t13618_g = let
    t13619_ar = t5809_g("x:A")
    t13620_ar = ((t9224_g))(t13619_ar)
    t13621_ar = ((t8871_g))(t13592_g)
    t13622_ar = (((t8548_g))(t9225_g))(t13621_ar)
    t13623_ar = (((t8548_g))(t13622_ar))(t13620_ar)
    t13624_tp = (((t8548_g))(t13623_ar))(t8893_g)
    t13625_tp = t5809_g("!x:A. (@y. y = x) = x")
    t13626_ar = (t13625_tp, t13624_tp)
    t9927_g(t13626_ar)
end
# source class.ml:107:388335
const t13627_g = let
    t13628_ar = ((t11330_g))(PCons(t13618_g, NIL))
    t13629_c = ((t6377_g))(t13483_g)
    t13630_ar = PCons(t13629_c, NIL)
    t13631_ar = (((t301_g))(t5990_g))(t5977_g)
    t13632_ar = t11311_g(t13631_ar, t13630_ar)
    t13633_ar = ((t8574_g))(t9550_g)
    t13634_ar = (((t8548_g))(t13633_ar))(t13632_ar)
    t13635_tp = (((t8548_g))(t13634_ar))(t13628_ar)
    t13636_tp = t5809_g("!P x. (!y:A. P y = (y = x)) ==> ((@) P = x)")
    t13637_ar = (t13636_tp, t13635_tp)
    t9927_g(t13637_ar)
end
# source class.ml:113:388530
const t13638_evalres = let
    t13639_d = ((t11212_g))(PCons(t13618_g, NIL))
    nothing
end
# source class.ml:119:388810
const t13640_g = let
    ml_ref(NIL)
end
# source class.ml:121:388888
function t13641_g(t13642_a, t13643_a, t13644_a)
    @nospecialize t13642_a
    @nospecialize t13643_a
    @nospecialize t13644_a
    l13645_absname = getfield((t13643_a), 1)
    l13646_repname = getfield((t13643_a), 2)
    t13647_tryr = nothing
    try
        t13649_ar = ml_deref(t13640_g)
        t13650_lv = t816_g((t13642_a, l13645_absname, l13646_repname), t13649_ar)
        l13651_th_ = getfield((t13650_lv), 1)
        l13652_tth_ = getfield((t13650_lv), 2)
        t13653_ar = concl(t13644_a)
        t13654_ar = concl(l13651_th_)
        t13655_ifr = nothing
        if (ml_neq(t13654_ar, t13653_ar))
            t13655_ifr = ml_failwith("")
        else
            t13656_disc = t1007_g(true, "Benign redefinition of type")
            t13655_ifr = l13652_tth_
        end
        t13647_tryr = t13655_ifr
    catch t13657_exn
        if !(t13657_exn isa MLException); rethrow(); end
        t13648_tryd = false
        if !t13648_tryd
            if ((t13657_exn) isa HolError)
                t13658_ar = ((t10225_g))(t13550_g)
                t13659_ar = ((t5966_g))(t13658_ar)
                t13660_ar = (((t5919_g))(t13659_ar))(t5839_g)
                l13661_th0 = t6333_g(t13660_ar, t13644_a)
                t13662_lv = new_basic_type_definition(t13642_a, (l13645_absname, l13646_repname), l13661_th0)
                l13663_th1 = getfield((t13662_lv), 1)
                l13664_th2 = getfield((t13662_lv), 2)
                t13665_ar = t5964_g(t5839_g)
                t13666_ar = ((t5990_g))(t13665_ar)
                t13667_ar = t6333_g(t13666_ar, l13664_th2)
                t13668_ar = t6921_g(t13667_ar)
                t13669_ar = t6921_g(l13663_th1)
                l13670_tth = (((t6508_g))(t13669_ar))(t13668_ar)
                t13671_c = ml_deref(t13640_g)
                t13672_ar = PCons(((t13642_a, l13645_absname, l13646_repname), (t13644_a, l13670_tth)), t13671_c)
                t13673_disc = ml_assign!(t13640_g, t13672_ar)
                t13647_tryr = l13670_tth
                t13648_tryd = true
            end
        end
        if !t13648_tryd; rethrow(); end
    end
    return t13647_tryr
end
function t13641_g(t13674_a)
    @nospecialize t13674_a
    return (t13675_a) -> begin
    @nospecialize t13675_a
        return (t13676_a) -> begin
    @nospecialize t13676_a
        return t13641_g(t13674_a, t13675_a, t13676_a)
end
end
end
# source class.ml:140:389875
const t13677_g = let
    t13678_ar = t5809_g("p \\/ T <=> T")
    t13679_c = t10223_g(t13678_ar)
    t13680_ar = PCons(t13679_c, NIL)
    t13681_ar = ((t11330_g))(t13680_ar)
    t13682_ar = ((t11331_g))(NIL)
    t13683_ar = t5809_g("~(T <=> F)")
    t13684_ar = t10223_g(t13683_ar)
    t13685_ar = ((t9046_g))(t13684_ar)
    t13686_ar = ((t8739_g))(t8859_g)
    t13687_ar = (((t8548_g))(t9281_g))(t13686_ar)
    t13688_ar = t8572_g(t13687_ar)
    t13689_ar = (((t301_g))(t9517_g))(t6377_g)
    t13690_ar = t9477_g(t13689_ar)
    t13691_ar = (((t8548_g))(t13690_ar))(t13688_ar)
    t13692_ar = (((t8548_g))(t13691_ar))(t9295_g)
    t13693_ar = (((t8548_g))(t13692_ar))(t9020_g)
    t13694_ar = (((t8548_g))(t13693_ar))(t13685_ar)
    t13695_ar = (((t8548_g))(t13694_ar))(t13682_ar)
    t13696_c = (((t8548_g))(t13695_ar))(t13681_ar)
    t13697_c = PCons(t13696_c, NIL)
    t13698_ar = t5809_g("T")
    t13699_c = ((t9224_g))(t13698_ar)
    t13700_c = PCons(t13699_c, NIL)
    t13701_ar = t5809_g("F")
    t13702_c = ((t9224_g))(t13701_ar)
    t13703_ar = PCons(t13702_c, t13700_c)
    t13704_ar = ((t8871_g))(t13592_g)
    t13705_ar = (((t8548_g))(t9267_g))(t13704_ar)
    t13706_ar = (((t8549_g))(t13705_ar))(t13703_ar)
    t13707_ar = (((t8548_g))(t13706_ar))(t9281_g)
    t13708_c = (((t8548_g))(t13707_ar))(t8893_g)
    t13709_ar = PCons(t13708_c, t13697_c)
    t13710_ar = t5809_g("(((@x. (x <=> F) \\/ t) <=> F) \\/ t) /\\ (((@x. (x <=> T) \\/ t) <=> T) \\/ t)")
    t13711_ar = (((t9575_g))(t13710_ar))(t9046_g)
    t13712_ar = (((t8548_g))(t9225_g))(t13711_ar)
    t13713_tp = (((t8549_g))(t13712_ar))(t13709_ar)
    t13714_tp = t5809_g("!t. t \\/ ~t")
    t13715_ar = (t13714_tp, t13713_tp)
    t9927_g(t13715_ar)
end
# source class.ml:154:390407
const t13716_g = let
    t13717_ar = ((t11330_g))(NIL)
    t13718_ar = t5809_g("t:bool")
    t13719_ar = (((t6794_g))(t13718_ar))(t13677_g)
    t13720_ar = t9309_g(t13719_ar)
    t13721_ar = (((t8548_g))(t9225_g))(t13720_ar)
    t13722_tp = (((t8548_g))(t13721_ar))(t13717_ar)
    t13723_tp = t5809_g("!t. (t <=> T) \\/ (t <=> F)")
    t13724_ar = (t13723_tp, t13722_tp)
    t9927_g(t13724_ar)
end
# source class.ml:163:390796
function t13725_g(t13726_a)
    @nospecialize t13726_a
    t13727_ar = (((t6794_g))(t13726_a))(t13716_g)
    return ((t9540_g))(t13727_ar)
end
# source class.ml:165:390862
function t13728_g(t13729_a)
    @nospecialize t13729_a
    t13730_ar = (((t6794_g))(t13729_a))(t13677_g)
    return t9309_g(t13730_ar)
end
# source class.ml:171:391167
const t13731_g = let
    l13732_PROP_REWRITE_TAC = t11320_g(NIL)
    l13756_RTAUT_TAC = (t13733_a) -> begin
    @nospecialize t13733_a
        l13734_asl = getfield((t13733_a), 1)
        l13735_w = getfield((t13733_a), 2)
        l13743_ok = (t13736_a) -> begin
    @nospecialize t13736_a
            t13737_ar = type_of(t13736_a)
            t13738_bl = ml_eq(t13737_ar, bool_ty)
            t13739_br = false
            if t13738_bl
                t13740_ar = ((t2046_g))(is_var)
                t13741_bl = t416_g(t13740_ar, t13736_a)
                t13742_br = false
                if t13741_bl
                    t13742_br = t2027_g(t13736_a, l13735_w)
                end
                t13739_br = t13742_br
            end
    return t13739_br
end
        t13744_ar = ((t2061_g))(l13743_ok)
        t13745_ar = ((t889_g))(t2027_g)
        t13746_ar = t11320_g(NIL)
        t13749_ar = (((t13747_a) -> begin
    @nospecialize t13747_a
            return (t13748_a) -> begin
    @nospecialize t13748_a
    return (((t8548_g))(t13747_a))(t13748_a)
end
end))(t13746_ar)
        t13750_ar = (((t301_g))(t13749_ar))(t13725_g)
        t13751_ar = (((t301_g))(t13750_ar))(t325_g)
        t13752_ar = (((t301_g))(t13751_ar))(t13745_ar)
        t13753_ar = (((t301_g))(t13752_ar))(t13744_ar)
        t13754_ar = (((t301_g))(t13753_ar))(ml_snd)
        t13755_ar = ((t296_g))(t13754_ar)
    return ((((t8548_g))(l13732_PROP_REWRITE_TAC))(t13755_ar))((l13734_asl, l13735_w))
end
    t13757_ar = ((t8574_g))(l13756_RTAUT_TAC)
    t13758_ar = (((t8551_g))(t9225_g))(t9267_g)
    t13759_ar = ((t8574_g))(t13758_ar)
    l13760_TAUT_TAC = (((t8548_g))(t13759_ar))(t13757_ar)
    (t13761_a) -> begin
    @nospecialize t13761_a
    return t9927_g((t13761_a, l13760_TAUT_TAC))
end
end
# source class.ml:185:391831
const t13762_g = let
    t13763_ar = t5809_g("!t1 t2. (~(t1 /\\ t2) <=> ~t1 \\/ ~t2) /\\ (~(t1 \\/ t2) <=> ~t1 /\\ ~t2)")
    ((t13731_g))(t13763_ar)
end
# source class.ml:188:391932
const t13764_g = let
    t13765_ar = t5809_g("(!t. ~ ~t <=> t) /\\ (~T <=> F) /\\ (~F <=> T)")
    ((t13731_g))(t13765_ar)
end
# source class.ml:191:392007
const t13766_g = let
    t13767_ar = t5809_g("!t1 t2. ~(t1 ==> t2) <=> t1 /\\ ~t2")
    ((t13731_g))(t13767_ar)
end
# source class.ml:193:392066
const t13768_g = let
    t13769_ar = t5809_g("!t1 t2. (~t1 ==> ~t2) <=> (t2 ==> t1)")
    ((t13731_g))(t13769_ar)
end
# source class.ml:195:392134
const t13770_evalres = let
    t13771_c = ((t6550_g))(t13764_g)
    t13772_ar = PCons(t13771_c, NIL)
    t13773_d = ((t11212_g))(t13772_ar)
    nothing
end
# source class.ml:201:392424
const t13774_g = let
    l13775_P = t5809_g("P:bool")
    t13776_ar = t5809_g("(~P ==> F) ==> P")
    l13777_pth = ((t13731_g))(t13776_ar)
    (t13778_a) -> begin
    @nospecialize t13778_a
        return (t13779_a) -> begin
    @nospecialize t13779_a
            t13780_tryr = nothing
            try
                l13782_tm_ = ((t7168_g))(t13778_a)
                t13783_ar = (((t6650_g))(l13782_tm_))(t13779_a)
                t13784_ar = INST(PCons((t13778_a, l13775_P), NIL), l13777_pth)
                t13780_tryr = (((t6613_g))(t13784_ar))(t13783_ar)
            catch t13785_exn
                if !(t13785_exn isa MLException); rethrow(); end
                t13781_tryd = false
                if !t13781_tryd
                    if ((t13785_exn) isa HolError)
                        t13780_tryr = ml_failwith("CCONTR")
                        t13781_tryd = true
                    end
                end
                if !t13781_tryd; rethrow(); end
            end
    return t13780_tryr
end
end
end
# source class.ml:209:392631
const t13786_g = let
    l13787_a = t5809_g("a:bool")
    l13788_b = t5809_g("b:bool")
    t13789_ar = t5809_g("(a ==> b) <=> (~b ==> ~a)")
    l13790_pth = ((t13731_g))(t13789_ar)
    (t13791_a) -> begin
    @nospecialize t13791_a
        t13792_tryr = nothing
        try
            t13794_lv = ((t2143_g))(t13791_a)
            l13795_P = getfield((t13794_lv), 1)
            l13796_Q = getfield((t13794_lv), 2)
            t13792_tryr = INST(PCons((l13795_P, l13787_a), PCons((l13796_Q, l13788_b), NIL)), l13790_pth)
        catch t13797_exn
            if !(t13797_exn isa MLException); rethrow(); end
            t13793_tryd = false
            if !t13793_tryd
                if ((t13797_exn) isa HolError)
                    t13792_tryr = ml_failwith("CONTRAPOS_CONV")
                    t13793_tryd = true
                end
            end
            if !t13793_tryd; rethrow(); end
        end
    return t13792_tryr
end
end
# source class.ml:221:393104
const t13798_g = let
    l13799_f_tm = t5809_g("F")
    t13800_ar = t5809_g("p <=> ~p ==> F")
    t13801_ar = ((t13731_g))(t13800_ar)
    l13802_conv = ((t10225_g))(t13801_ar)
    (t13803_a) -> begin
    @nospecialize t13803_a
        return (t13804_a) -> begin
    @nospecialize t13804_a
            l13807_gl = t13804_a
            l13805_asl = getfield((t13804_a), 1)
            l13806_w = getfield((t13804_a), 2)
            t13808_ifr = nothing
            if (ml_eq(l13806_w, l13799_f_tm))
                t13808_ifr = t8567_g(l13807_gl)
            else
                t13809_ifr = nothing
                if (t2153_g(l13806_w))
                    t13809_ifr = (((t9477_g))(t13803_a))(l13807_gl)
                else
                    t13810_ar = t9477_g(t13803_a)
                    t13811_ar = ((t8871_g))(l13802_conv)
                    t13809_ifr = ((((t8548_g))(t13811_ar))(t13810_ar))(l13807_gl)
                end
                t13808_ifr = t13809_ifr
            end
    return t13808_ifr
end
end
end
# source class.ml:233:393586
const t13812_g = let
    t13813_ar = ((t11330_g))(NIL)
    t13814_ar = ((t9489_g))(t9046_g)
    t13815_ar = t9477_g(t13814_ar)
    t13816_c = (((t8548_g))(t13815_ar))(t13813_ar)
    t13817_c = PCons(t13816_c, NIL)
    t13818_ar = ((t8710_g))(t8859_g)
    t13819_ar = t5809_g("x:A")
    t13820_ar = ((t9224_g))(t13819_ar)
    t13821_ar = t11320_g(NIL)
    t13822_ar = t5809_g("~(?x:A. P x)")
    t13823_ar = ((t9082_g))(t13822_ar)
    t13824_ar = (((t8548_g))(t9225_g))(t9020_g)
    t13825_ar = (((t8548_g))(t13824_ar))(t13823_ar)
    t13826_ar = (((t8548_g))(t13825_ar))(t13821_ar)
    t13827_ar = (((t8548_g))(t13826_ar))(t13820_ar)
    t13828_c = (((t8548_g))(t13827_ar))(t13818_ar)
    t13829_ar = PCons(t13828_c, t13817_c)
    t13830_ar = (((t8548_g))(t9225_g))(t9062_g)
    t13831_ar = (((t8548_g))(t13830_ar))(t9020_g)
    t13832_tp = (((t8549_g))(t13831_ar))(t13829_ar)
    t13833_tp = t5809_g("!P. ~(?x:A. P x) <=> (!x. ~(P x))")
    t13834_ar = (t13833_tp, t13832_tp)
    t9927_g(t13834_ar)
end
# source class.ml:240:393889
const t13835_g = let
    t13836_ar = t11320_g(PCons(t13812_g, NIL))
    t13837_ar = t5809_g("(a <=> ~b) <=> (~a <=> b)")
    t13838_c = ((t13731_g))(t13837_ar)
    t13839_ar = PCons(t13838_c, NIL)
    t13840_ar = t11326_g(t13839_ar)
    t13841_tp = (((t8548_g))(t13840_ar))(t13836_ar)
    t13842_tp = t5809_g("!P. (?x:A. ~(P x)) <=> ~(!x. P x)")
    t13843_ar = (t13842_tp, t13841_tp)
    t9927_g(t13843_ar)
end
# source class.ml:245:394047
const t13844_g = let
    t13845_ar = ((t6377_g))(t13835_g)
    t13846_tp = ((t9342_g))(t13845_ar)
    t13847_tp = t5809_g("!P. ~(!x. P x) <=> (?x:A. ~(P x))")
    t13848_ar = (t13847_tp, t13846_tp)
    t9927_g(t13848_ar)
end
# source class.ml:249:394157
const t13849_g = let
    t13850_ar = ((t6377_g))(t13812_g)
    t13851_tp = ((t9342_g))(t13850_ar)
    t13852_tp = t5809_g("!P. (!x. ~(P x)) <=> ~(?x:A. P x)")
    t13853_ar = (t13852_tp, t13851_tp)
    t9927_g(t13853_ar)
end
# source class.ml:257:394508
const t13854_g = let
    t13855_ar = ((t11330_g))(NIL)
    t13856_ar = t5809_g("b:bool")
    t13857_ar = t13725_g(t13856_ar)
    t13858_ar = ((t11330_g))(NIL)
    t13859_ar = (((t8548_g))(t9062_g))(t9020_g)
    t13860_ar = (((t8548_g))(t13859_ar))(t13858_ar)
    t13861_ar = (((t8548_g))(t13860_ar))(t9225_g)
    t13862_ar = (((t8548_g))(t13861_ar))(t13857_ar)
    t13863_tp = (((t8548_g))(t13862_ar))(t13855_ar)
    t13864_tp = t5809_g("(!b. P b) <=> P T /\\ P F")
    t13865_ar = (t13864_tp, t13863_tp)
    t9927_g(t13865_ar)
end
# source class.ml:262:394687
const t13866_g = let
    t13867_ar = t11320_g(PCons(t13762_g, PCons(t13812_g, PCons(t13854_g, NIL))))
    t13868_ar = t5809_g("(~p <=> ~q) ==> (p <=> q)")
    t13869_ar = ((t13731_g))(t13868_ar)
    t13870_ar = t9360_g(t13869_ar)
    t13871_tp = (((t8548_g))(t13870_ar))(t13867_ar)
    t13872_tp = t5809_g("(?b. P b) <=> P T \\/ P F")
    t13873_ar = (t13872_tp, t13871_tp)
    t9927_g(t13873_ar)
end
# source class.ml:271:395106
const t13874_g = let
    t13875_ar = t11320_g(PCons(t13844_g, PCons(t13762_g, PCons(t11693_g, NIL))))
    t13876_ar = t5809_g("(a <=> b) <=> (~a <=> ~b)")
    t13877_c = ((t13731_g))(t13876_ar)
    t13878_ar = PCons(t13877_c, NIL)
    t13879_ar = t11326_g(t13878_ar)
    t13880_ar = ((t8574_g))(t9225_g)
    t13881_ar = (((t8548_g))(t13880_ar))(t13879_ar)
    t13882_tp = (((t8548_g))(t13881_ar))(t13875_ar)
    t13883_tp = t5809_g("!P Q. (!x:A. P x \\/ Q) <=> (!x. P x) \\/ Q")
    t13884_ar = (t13883_tp, t13882_tp)
    t9927_g(t13884_ar)
end
# source class.ml:276:395332
const t13885_g = let
    t13886_ar = t11320_g(PCons(t13844_g, PCons(t13762_g, PCons(t11696_g, NIL))))
    t13887_ar = t5809_g("(a <=> b) <=> (~a <=> ~b)")
    t13888_c = ((t13731_g))(t13887_ar)
    t13889_ar = PCons(t13888_c, NIL)
    t13890_ar = t11326_g(t13889_ar)
    t13891_ar = ((t8574_g))(t9225_g)
    t13892_ar = (((t8548_g))(t13891_ar))(t13890_ar)
    t13893_tp = (((t8548_g))(t13892_ar))(t13886_ar)
    t13894_tp = t5809_g("!P Q. (!x:A. P \\/ Q x) <=> P \\/ (!x. Q x)")
    t13895_ar = (t13894_tp, t13893_tp)
    t9927_g(t13895_ar)
end
# source class.ml:281:395560
const t13896_g = let
    t13897_ar = ((t6377_g))(t13874_g)
    t13898_tp = ((t9342_g))(t13897_ar)
    t13899_tp = t5809_g("!P Q. (!x:A. P x) \\/ Q <=> (!x. P x \\/ Q)")
    t13900_ar = (t13899_tp, t13898_tp)
    t9927_g(t13900_ar)
end
# source class.ml:285:395686
const t13901_g = let
    t13902_ar = ((t6377_g))(t13885_g)
    t13903_tp = ((t9342_g))(t13902_ar)
    t13904_tp = t5809_g("!P Q. P \\/ (!x:A. Q x) <=> (!x. P \\/ Q x)")
    t13905_ar = (t13904_tp, t13903_tp)
    t9927_g(t13905_ar)
end
# source class.ml:293:396055
const t13906_g = let
    t13907_ar = t11320_g(PCons(t13812_g, PCons(t13766_g, PCons(t11675_g, NIL))))
    t13908_ar = t5809_g("(a <=> b) <=> (~a <=> ~b)")
    t13909_c = ((t13731_g))(t13908_ar)
    t13910_ar = PCons(t13909_c, NIL)
    t13911_ar = t11326_g(t13910_ar)
    t13912_ar = ((t8574_g))(t9225_g)
    t13913_ar = (((t8548_g))(t13912_ar))(t13911_ar)
    t13914_tp = (((t8548_g))(t13913_ar))(t13907_ar)
    t13915_tp = t5809_g("!P Q. ((!x:A. P x) ==> Q) <=> (?x. P x ==> Q)")
    t13916_ar = (t13915_tp, t13914_tp)
    t9927_g(t13916_ar)
end
# source class.ml:298:396280
const t13917_g = let
    t13918_ar = ((t6377_g))(t13906_g)
    t13919_tp = ((t9342_g))(t13918_ar)
    t13920_tp = t5809_g("!P Q. (?x. P x ==> Q) <=> ((!x:A. P x) ==> Q)")
    t13921_ar = (t13920_tp, t13919_tp)
    t9927_g(t13921_ar)
end
# source class.ml:302:396412
const t13922_g = let
    t13923_ar = t11320_g(PCons(t13812_g, PCons(t13766_g, PCons(t11678_g, NIL))))
    t13924_ar = t5809_g("(a <=> b) <=> (~a <=> ~b)")
    t13925_c = ((t13731_g))(t13924_ar)
    t13926_ar = PCons(t13925_c, NIL)
    t13927_ar = t11326_g(t13926_ar)
    t13928_ar = ((t8574_g))(t9225_g)
    t13929_ar = (((t8548_g))(t13928_ar))(t13927_ar)
    t13930_tp = (((t8548_g))(t13929_ar))(t13923_ar)
    t13931_tp = t5809_g("!P Q. (P ==> ?x:A. Q x) <=> (?x:A. P ==> Q x)")
    t13932_ar = (t13931_tp, t13930_tp)
    t9927_g(t13932_ar)
end
# source class.ml:307:396639
const t13933_g = let
    t13934_ar = ((t6377_g))(t13922_g)
    t13935_tp = ((t9342_g))(t13934_ar)
    t13936_tp = t5809_g("!P Q. (?x:A. P ==> Q x) <=> (P ==> ?x:A. Q x)")
    t13937_ar = (t13936_tp, t13935_tp)
    t9927_g(t13937_ar)
end
# source class.ml:315:397014
const t13938_g = let
    t13939_ar = t5809_g("COND = \\t t1 t2. @x:A. ((t <=> T) ==> (x = t1)) /\\\n                          ((t <=> F) ==> (x = t2))")
    t8298_g(t13939_ar)
end
# source class.ml:319:397153
const t13940_g = let
    t13941_tp = t11320_g(PCons(t13938_g, NIL))
    t13942_tp = t5809_g("!(t1:A) t2. ((if T then t1 else t2) = t1) /\\\n               ((if F then t1 else t2) = t2)")
    t13943_ar = (t13942_tp, t13941_tp)
    t9927_g(t13943_ar)
end
# source class.ml:324:397301
function t13944_g(t13945_a)
    @nospecialize t13945_a
    t13946_tryr = nothing
    try
        t13948_ar = rator(t13945_a)
        t13949_ar = rator(t13948_ar)
        t13950_ar = rator(t13949_ar)
        t13951_ar = dest_const(t13950_ar)
        t13952_ar = ml_fst(t13951_ar)
        t13946_tryr = ml_eq(t13952_ar, "COND")
    catch t13953_exn
        if !(t13953_exn isa MLException); rethrow(); end
        t13947_tryd = false
        if !t13947_tryd
            if ((t13953_exn) isa HolError)
                t13946_tryr = false
                t13947_tryd = true
            end
        end
        if !t13947_tryd; rethrow(); end
    end
    return t13946_tryr
end
# source class.ml:328:397403
function t13954_g(t13955_a)
    @nospecialize t13955_a
    l13956_b = getfield((t13955_a), 1)
    l13957_x = getfield((t13955_a), 2)
    l13958_y = getfield((t13955_a), 3)
    t13959_tryr = nothing
    try
        t13961_tp = type_of(l13957_x)
        t13962_c = (t13961_tp, aty)
        t13963_tp = PCons(t13962_c, NIL)
        t13964_ar = ("COND", t13963_tp)
        l13965_c = mk_const(t13964_ar)
        t13966_tp = mk_comb((l13965_c, l13956_b))
        t13967_ar = (t13966_tp, l13957_x)
        t13968_tp = mk_comb(t13967_ar)
        t13969_ar = (t13968_tp, l13958_y)
        t13959_tryr = mk_comb(t13969_ar)
    catch t13970_exn
        if !(t13970_exn isa MLException); rethrow(); end
        t13960_tryd = false
        if !t13960_tryd
            if ((t13970_exn) isa HolError)
                t13959_tryr = ml_failwith("mk_cond")
                t13960_tryd = true
            end
        end
        if !t13960_tryd; rethrow(); end
    end
    return t13959_tryr
end
# source class.ml:333:397558
function t13971_g(t13972_a)
    @nospecialize t13972_a
    t13973_tryr = nothing
    try
        t13975_lv = dest_comb(t13972_a)
        l13976_tm1 = getfield((t13975_lv), 1)
        l13977_y = getfield((t13975_lv), 2)
        t13978_lv = dest_comb(l13976_tm1)
        l13979_tm2 = getfield((t13978_lv), 1)
        l13980_x = getfield((t13978_lv), 2)
        t13981_lv = dest_comb(l13979_tm2)
        l13982_c = getfield((t13981_lv), 1)
        l13983_b = getfield((t13981_lv), 2)
        t13984_ar = dest_const(l13982_c)
        t13985_ar = ml_fst(t13984_ar)
        t13986_ifr = nothing
        if (ml_eq(t13985_ar, "COND"))
            t13986_ifr = (l13983_b, (l13980_x, l13977_y))
        else
            t13986_ifr = t266_g(nothing)
        end
        t13973_tryr = t13986_ifr
    catch t13987_exn
        if !(t13987_exn isa MLException); rethrow(); end
        t13974_tryd = false
        if !t13974_tryd
            if ((t13987_exn) isa HolError)
                t13973_tryr = ml_failwith("dest_cond")
                t13974_tryd = true
            end
        end
        if !t13974_tryd; rethrow(); end
    end
    return t13973_tryr
end
# source class.ml:340:397786
const t13988_evalres = let
    t13989_d = ((t11212_g))(PCons(t13940_g, NIL))
    nothing
end
# source class.ml:342:397826
const t13990_g = let
    t13991_ar = t11320_g(NIL)
    t13992_ar = t5809_g("b:bool")
    t13993_ar = t13725_g(t13992_ar)
    t13994_ar = ((t8574_g))(t9225_g)
    t13995_ar = (((t8548_g))(t13994_ar))(t13993_ar)
    t13996_tp = (((t8548_g))(t13995_ar))(t13991_ar)
    t13997_tp = t5809_g("!b t1 t2. (if b then t1 else t2) <=> (~b \\/ t1) /\\ (b \\/ t2)")
    t13998_ar = (t13997_tp, t13996_tp)
    t9927_g(t13998_ar)
end
# source class.ml:347:397987
const t13999_g = let
    t14000_ar = t11320_g(NIL)
    t14001_ar = t5809_g("b:bool")
    t14002_ar = t13725_g(t14001_ar)
    t14003_ar = ((t8574_g))(t9225_g)
    t14004_ar = (((t8548_g))(t14003_ar))(t14002_ar)
    t14005_tp = (((t8548_g))(t14004_ar))(t14000_ar)
    t14006_tp = t5809_g("!b (t:A). (if b then t else t) = t")
    t14007_ar = (t14006_tp, t14005_tp)
    t9927_g(t14007_ar)
end
# source class.ml:351:398116
const t14008_g = let
    t14009_ar = t11320_g(NIL)
    t14010_ar = t5809_g("b:bool")
    t14011_ar = t13725_g(t14010_ar)
    t14012_ar = ((t8574_g))(t9225_g)
    t14013_ar = (((t8548_g))(t14012_ar))(t14011_ar)
    t14014_tp = (((t8548_g))(t14013_ar))(t14009_ar)
    t14015_tp = t5809_g("!b (f:A->B) x y. f (if b then x else y) = (if b then f x else f y)")
    t14016_ar = (t14015_tp, t14014_tp)
    t9927_g(t14016_ar)
end
# source class.ml:355:398279
const t14017_g = let
    t14018_ar = t11320_g(NIL)
    t14019_ar = t5809_g("b:bool")
    t14020_ar = t13725_g(t14019_ar)
    t14021_ar = ((t8574_g))(t9225_g)
    t14022_ar = (((t8548_g))(t14021_ar))(t14020_ar)
    t14023_tp = (((t8548_g))(t14022_ar))(t14018_ar)
    t14024_tp = t5809_g("!b (f:A->B) g x. (if b then f else g)(x) = (if b then f x else g x)")
    t14025_ar = (t14024_tp, t14023_tp)
    t9927_g(t14025_ar)
end
# source class.ml:359:398444
const t14026_g = let
    t14027_ar = t11320_g(PCons(t13483_g, NIL))
    t14028_ar = t5809_g("b:bool")
    t14029_ar = t13725_g(t14028_ar)
    t14030_ar = ((t8574_g))(t9225_g)
    t14031_ar = (((t8548_g))(t14030_ar))(t14029_ar)
    t14032_tp = (((t8548_g))(t14031_ar))(t14027_ar)
    t14033_tp = t5809_g("!b (f:A->B) g. (\\x. if b then f x else g x) = (if b then f else g)")
    t14034_ar = (t14033_tp, t14032_tp)
    t9927_g(t14034_ar)
end
# source class.ml:363:398612
const t14035_g = let
    t14036_ar = t11320_g(NIL)
    t14037_ar = t5809_g("p:bool")
    t14038_ar = t13725_g(t14037_ar)
    t14039_ar = ((t8574_g))(t9225_g)
    t14040_ar = (((t8548_g))(t14039_ar))(t14038_ar)
    t14041_tp = (((t8548_g))(t14040_ar))(t14036_ar)
    t14042_tp = t5809_g("!p x y:A. (if ~p then x else y) = (if p then y else x)")
    t14043_ar = (t14042_tp, t14041_tp)
    t9927_g(t14043_ar)
end
# source class.ml:371:399004
const t14044_g = let
    l14045_PROP_REWRITE_TAC = t11320_g(NIL)
    l14069_RTAUT_TAC = (t14046_a) -> begin
    @nospecialize t14046_a
        l14047_asl = getfield((t14046_a), 1)
        l14048_w = getfield((t14046_a), 2)
        l14056_ok = (t14049_a) -> begin
    @nospecialize t14049_a
            t14050_ar = type_of(t14049_a)
            t14051_bl = ml_eq(t14050_ar, bool_ty)
            t14052_br = false
            if t14051_bl
                t14053_ar = ((t2046_g))(is_var)
                t14054_bl = t416_g(t14053_ar, t14049_a)
                t14055_br = false
                if t14054_bl
                    t14055_br = t2027_g(t14049_a, l14048_w)
                end
                t14052_br = t14055_br
            end
    return t14052_br
end
        t14057_ar = ((t2061_g))(l14056_ok)
        t14058_ar = ((t889_g))(t2027_g)
        t14059_ar = t11320_g(NIL)
        t14062_ar = (((t14060_a) -> begin
    @nospecialize t14060_a
            return (t14061_a) -> begin
    @nospecialize t14061_a
    return (((t8548_g))(t14060_a))(t14061_a)
end
end))(t14059_ar)
        t14063_ar = (((t301_g))(t14062_ar))(t13725_g)
        t14064_ar = (((t301_g))(t14063_ar))(t325_g)
        t14065_ar = (((t301_g))(t14064_ar))(t14058_ar)
        t14066_ar = (((t301_g))(t14065_ar))(t14057_ar)
        t14067_ar = (((t301_g))(t14066_ar))(ml_snd)
        t14068_ar = ((t296_g))(t14067_ar)
    return ((((t8548_g))(l14045_PROP_REWRITE_TAC))(t14068_ar))((l14047_asl, l14048_w))
end
    t14070_ar = ((t8574_g))(l14069_RTAUT_TAC)
    t14071_ar = (((t8551_g))(t9225_g))(t9267_g)
    t14072_ar = ((t8574_g))(t14071_ar)
    l14073_TAUT_TAC = (((t8548_g))(t14072_ar))(t14070_ar)
    (t14074_a) -> begin
    @nospecialize t14074_a
        t14075_tryr = nothing
        try
            t14075_tryr = t9927_g((t14074_a, l14073_TAUT_TAC))
        catch t14077_exn
            if !(t14077_exn isa MLException); rethrow(); end
            t14076_tryd = false
            if !t14076_tryd
                if ((t14077_exn) isa HolError)
                    t14078_ar = ((t4043_g))(t14074_a)
                    t14079_ar = ml_string_concat(t14078_ar, ": cannot solve")
                    t14080_ar = ml_string_concat("TAUT ", t14079_ar)
                    t14075_tryr = ml_failwith(t14080_ar)
                    t14076_tryd = true
                end
            end
            if !t14076_tryd; rethrow(); end
        end
    return t14075_tryr
end
end
# source class.ml:388:399768
const t14081_g = let
    t14082_ar = ((t11330_g))(NIL)
    t14083_ar = t5809_g("b:bool")
    t14084_ar = t13725_g(t14083_ar)
    t14085_ar = (((t8548_g))(t9550_g))(t14084_ar)
    t14086_tp = (((t8548_g))(t14085_ar))(t14082_ar)
    t14087_tp = t5809_g("(A ==> B) /\\ (C ==> D) ==> (if b then A else C) ==> (if b then B else D)")
    t14088_ar = (t14087_tp, t14086_tp)
    t9927_g(t14088_ar)
end
# source class.ml:393:399938
const t14089_evalres = let
    t14090_c = ml_deref(t12887_g)
    t14091_ar = PCons(t14081_g, t14090_c)
    t14092_d = ml_assign!(t12887_g, t14091_ar)
    nothing
end
# source class.ml:399:400243
const t14093_g = let
    t14094_ar = t11320_g(NIL)
    t14095_ar = t5809_g("c:bool")
    t14096_ar = t13725_g(t14095_ar)
    t14097_tp = (((t8548_g))(t14096_ar))(t14094_ar)
    t14098_tp = t5809_g("(P:A->bool) (if c then x else y) <=> (c ==> P x) /\\ (~c ==> P y)")
    t14099_ar = (t14098_tp, t14097_tp)
    t9927_g(t14099_ar)
end
# source class.ml:403:400388
const t14100_g = let
    (((t8193_g))(PCons(t14093_g, NIL)))(true)
end
# source class.ml:405:400452
const t14101_g = let
    t14102_ar = t5809_g("~ ~ p <=> p")
    t14103_c = ((t14044_g))(t14102_ar)
    t14104_ar = PCons(t14103_c, NIL)
    l14105_DENEG_RULE = t11261_g(t282_g, t14104_ar)
    t14117_c = t9477_g((t14106_a) -> begin
    @nospecialize t14106_a
        t14107_tryr = nothing
        try
            l14109_th_ = ((l14105_DENEG_RULE))(t14106_a)
            t14110_ar = ((t6490_g))(l14109_th_)
            t14111_ar = t8981_g(t14110_ar)
            t14112_ar = ((t8694_g))(l14109_th_)
            t14107_tryr = (((t8548_g))(t14112_ar))(t14111_ar)
        catch t14113_exn
            if !(t14113_exn isa MLException); rethrow(); end
            t14108_tryd = false
            if !t14108_tryd
                if ((t14113_exn) isa HolError)
                    t14114_ar = ((t7204_g))(t14106_a)
                    t14115_ar = t8981_g(t14114_ar)
                    t14116_ar = ((t8694_g))(t14106_a)
                    t14107_tryr = (((t8548_g))(t14116_ar))(t14115_ar)
                    t14108_tryd = true
                end
            end
            if !t14108_tryd; rethrow(); end
        end
    return t14107_tryr
end)
    t14118_c = PCons(t14117_c, NIL)
    t14123_c = t9477_g((t14119_a) -> begin
    @nospecialize t14119_a
        t14120_ar = ((t6490_g))(t14119_a)
        t14121_ar = t8981_g(t14120_ar)
        t14122_ar = ((t8694_g))(t14119_a)
    return (((t8548_g))(t14122_ar))(t14121_ar)
end)
    t14124_ar = PCons(t14123_c, t14118_c)
    t14125_ar = ((t8871_g))(t14100_g)
    t14126_ar = (((t8548_g))(t14125_ar))(t9267_g)
    (((t8549_g))(t14126_ar))(t14124_ar)
end
# source class.ml:418:401160
const t14127_g = let
    t14128_ar = ((t8710_g))(t9342_g)
    t14129_ar = t5809_g("(y:A->B) x")
    t14130_c = ((t9224_g))(t14129_ar)
    t14131_c = PCons(t14130_c, NIL)
    t14132_ar = ((t8871_g))(t13592_g)
    t14133_ar = t5809_g("\\x:A. @y:B. P x y")
    t14134_ar = ((t9224_g))(t14133_ar)
    t14135_ar = (((t8548_g))(t14134_ar))(t9225_g)
    t14136_ar = (((t8548_g))(t14135_ar))(t8989_g)
    t14137_c = (((t8548_g))(t14136_ar))(t14132_ar)
    t14138_ar = PCons(t14137_c, t14131_c)
    t14139_ar = (((t8551_g))(t9550_g))(t9062_g)
    t14140_ar = ((t8574_g))(t14139_ar)
    t14141_ar = (((t8549_g))(t14140_ar))(t14138_ar)
    t14142_tp = (((t8548_g))(t14141_ar))(t14128_ar)
    t14143_tp = t5809_g("!P. (!x:A. ?y:B. P x y) <=> (?y. !x. P x (y x))")
    t14144_ar = (t14143_tp, t14142_tp)
    t9927_g(t14144_ar)
end
# source class.ml:426:401436
const t14145_g = let
    t14146_tp = t11320_g(PCons(t13922_g, PCons(t14127_g, NIL)))
    t14147_tp = t5809_g("!P R. (!x:A. P x ==> ?y:B. R x y) <=> (?f. !x. P x ==> R x (f x))")
    t14148_ar = (t14147_tp, t14146_tp)
    t9927_g(t14148_ar)
end
# source class.ml:434:401827
const t14149_g = let
    t14150_ar = t11320_g(PCons(t11780_g, PCons(t14127_g, NIL)))
    t14151_tp = (((t8548_g))(t9225_g))(t14150_ar)
    t14152_tp = t5809_g("!P:A->B->bool. (!x. ?!y. P x y) <=> ?f. !x y. P x y <=> (f x = y)")
    t14153_ar = (t14152_tp, t14151_tp)
    t9927_g(t14153_ar)
end
# source class.ml:442:402231
const t14154_g = let
    t14155_ar = t11320_g(NIL)
    t14156_ar = t5809_g("x:A")
    t14157_ar = (((t289_g))(t5860_g))(t14156_ar)
    t14158_ar = (((t301_g))(t9046_g))(t14157_ar)
    t14159_ar = t9477_g(t14158_ar)
    t14160_c = (((t8548_g))(t14159_ar))(t14155_ar)
    t14161_c = PCons(t14160_c, NIL)
    t14162_ar = ((t11330_g))(NIL)
    t14163_ar = ((t8574_g))(t9550_g)
    t14164_ar = ((t8739_g))(t9360_g)
    t14165_ar = (((t8548_g))(t14164_ar))(t14163_ar)
    t14166_ar = (((t8548_g))(t14165_ar))(t8989_g)
    t14167_ar = (((t8548_g))(t14166_ar))(t14101_g)
    t14168_c = (((t8548_g))(t14167_ar))(t14162_ar)
    t14169_ar = PCons(t14168_c, t14161_c)
    t14170_ar = t5809_g("(\\z. if z = x then y1 else (f:A->B) z) =\n                  (\\z. if z = x then y2 else (f:A->B) z)")
    t14171_ar = (((t9575_g))(t14170_ar))(t9046_g)
    t14172_ar = t5809_g("f:A->B")
    t14173_ar = ((t9223_g))(t14172_ar)
    t14174_ar = ((t8739_g))(t14173_ar)
    t14175_c = t5809_g("y2:B")
    t14176_c = PCons(t14175_c, NIL)
    t14177_c = t5809_g("y1:B")
    t14178_c = PCons(t14177_c, t14176_c)
    t14179_c = t5809_g("x:A")
    t14180_ar = PCons(t14179_c, t14178_c)
    t14181_ar = t8592_g(t9222_g, t14180_ar)
    t14182_ar = (((t8548_g))(t14181_ar))(t9550_g)
    t14183_ar = (((t8548_g))(t14182_ar))(t14174_ar)
    t14184_ar = (((t8548_g))(t14183_ar))(t14171_ar)
    t14185_c = (((t8549_g))(t14184_ar))(t14169_ar)
    t14186_c = PCons(t14185_c, NIL)
    t14187_ar = ((t11330_g))(NIL)
    t14188_ar = t5809_g("x:A")
    t14189_ar = ((t9224_g))(t14188_ar)
    t14190_ar = ((t8739_g))(t9360_g)
    t14191_ar = t5809_g("x:A")
    t14192_ar = ((t9222_g))(t14191_ar)
    t14193_ar = t11326_g(PCons(t13527_g, NIL))
    t14194_ar = ((t8574_g))(t9550_g)
    t14195_ar = (((t8548_g))(t14194_ar))(t14193_ar)
    t14196_ar = (((t8548_g))(t14195_ar))(t14192_ar)
    t14197_ar = (((t8548_g))(t14196_ar))(t14190_ar)
    t14198_ar = (((t8548_g))(t14197_ar))(t14189_ar)
    t14199_c = (((t8548_g))(t14198_ar))(t14187_ar)
    t14200_ar = PCons(t14199_c, t14186_c)
    t14201_ar = ((t11330_g))(NIL)
    t14202_ar = ((t9463_g))(t8694_g)
    t14203_ar = t9477_g(t14202_ar)
    t14204_ar = t11320_g(PCons(t11578_g, PCons(t14127_g, PCons(t11669_g, NIL))))
    t14205_ar = (((t8548_g))(t9225_g))(t14204_ar)
    t14206_ar = (((t8548_g))(t14205_ar))(t9062_g)
    t14207_ar = (((t8548_g))(t14206_ar))(t14203_ar)
    t14208_ar = (((t8548_g))(t14207_ar))(t14201_ar)
    t14209_tp = (((t8549_g))(t14208_ar))(t14200_ar)
    t14210_tp = t5809_g("!P. (!x:A. ?!y:B. P x y) <=> (?!f. !x. P x (f x))")
    t14211_ar = (t14210_tp, t14209_tp)
    t9927_g(t14211_ar)
end
# source class.ml:463:403311
const t14212_evalres = let
    t14213_ar = t5809_g("(g = g') ==>\n        (g' ==> (t = t')) ==>\n        (~g' ==> (e = e')) ==>\n        ((if g then t else e) = (if g' then t' else e'))")
    l14214_COND_CONG = ((t14044_g))(t14213_ar)
    t14215_d = ((t11230_g))(PCons(l14214_COND_CONG, NIL))
    nothing
end
# source class.ml:470:403506
const t14216_evalres = let
    t14217_tp = t11320_g(NIL)
    t14218_tp = t5809_g("(if x = x then y else z) = y")
    t14219_ar = (t14218_tp, t14217_tp)
    l14220_COND_EQ_CLAUSE = t9927_g(t14219_ar)
    t14221_d = ((t11212_g))(PCons(l14220_COND_EQ_CLAUSE, NIL))
    nothing
end
# source class.ml:479:403871
const t14222_g = let
    t14223_ar = ((t11330_g))(NIL)
    t14224_ar = t5809_g("x:bool")
    t14225_ar = (((t6794_g))(t14224_ar))(t13716_g)
    t14226_ar = t9309_g(t14225_ar)
    t14227_ar = ((t8574_g))(t9550_g)
    t14228_ar = (((t8548_g))(t14227_ar))(t14226_ar)
    t14229_tp = (((t8548_g))(t14228_ar))(t14223_ar)
    t14230_tp = t5809_g("!P. P F /\\ P T ==> !x. P x")
    t14231_ar = (t14230_tp, t14229_tp)
    t9927_g(t14231_ar)
end
# source class.ml:484:404024
const t14232_g = let
    t14233_ar = t11320_g(NIL)
    t14234_ar = t5809_g("\\x. if x then b:A else a")
    t14235_ar = ((t9224_g))(t14234_ar)
    t14236_ar = ((t8574_g))(t9225_g)
    t14237_ar = (((t8548_g))(t14236_ar))(t14235_ar)
    t14238_tp = (((t8548_g))(t14237_ar))(t14233_ar)
    t14239_tp = t5809_g("!a b:A. ?f. f F = a /\\ f T = b")
    t14240_ar = (t14239_tp, t14238_tp)
    t9927_g(t14240_ar)
end
# source class.ml:489:404172
const t14241_g = let
    ml_ref(PCons(("bool", (2, t14222_g, t14232_g)), NIL))
end
# source class.ml:492:404266
