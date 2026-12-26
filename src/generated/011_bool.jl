# Generated from HOL Light source `bool.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source bool.ml:16:201313
const t6408_evalres = let
    t6409_d = ((t2858_g))("~")
    nothing
end
# source bool.ml:18:201336
const t6410_evalres = let
    t6411_d = ((t2838_g))("\\")
    nothing
end
# source bool.ml:19:201359
const t6412_evalres = let
    t6413_d = ((t2838_g))("!")
    nothing
end
# source bool.ml:20:201381
const t6414_evalres = let
    t6415_d = ((t2838_g))("?")
    nothing
end
# source bool.ml:21:201403
const t6416_evalres = let
    t6417_d = ((t2838_g))("?!")
    nothing
end
# source bool.ml:23:201427
const t6418_evalres = let
    t6419_d = ((t2905_g))(("==>", (4, "right")))
    nothing
end
# source bool.ml:24:201464
const t6420_evalres = let
    t6421_d = ((t2905_g))(("\\/", (6, "right")))
    nothing
end
# source bool.ml:25:201501
const t6422_evalres = let
    t6423_d = ((t2905_g))(("/\\", (8, "right")))
    nothing
end
# source bool.ml:31:201780
const t6424_evalres = let
    t6425_d = ((t2905_g))(("<=>", (2, "right")))
    nothing
end
# source bool.ml:32:201816
const t6426_evalres = let
    t6427_tp = t5809_g("(=):bool->bool->bool")
    t6428_ar = ("<=>", t6427_tp)
    t6429_d = t4096_g(t6428_ar)
    nothing
end
# source bool.ml:33:201868
const t6430_evalres = let
    t6431_d = ((t2905_g))(("=", (12, "right")))
    nothing
end
# source bool.ml:39:202145
function t6432_g(t6433_a)
    Base.Experimental.@force_compile
    @nospecialize t6433_a
    t6434_scrut = t6433_a
    t6435_m = nothing
    t6436_md = false
    if !t6436_md
        l6437_l = nothing
        l6438_r = nothing
        if (((t6434_scrut) isa Application) && (((getfield((t6434_scrut), :fn)) isa Application) && (((getfield((getfield((t6434_scrut), :fn)), :fn)) isa Constant) && ((ml_equal((getfield((getfield((getfield((t6434_scrut), :fn)), :fn)), :name)), "=")) && (((getfield((getfield((getfield((t6434_scrut), :fn)), :fn)), :ty)) isa TypeApplication) && ((ml_equal((getfield((getfield((getfield((getfield((t6434_scrut), :fn)), :fn)), :ty)), :name)), "fun")) && (((ml_tyarg_list((getfield((getfield((getfield((t6434_scrut), :fn)), :fn)), :ty)))) isa PCons) && ((((getfield((ml_tyarg_list((getfield((getfield((getfield((t6434_scrut), :fn)), :fn)), :ty)))), :head)) isa TypeApplication) && ((ml_equal((getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((t6434_scrut), :fn)), :fn)), :ty)))), :head)), :name)), "bool")) && ((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((getfield((t6434_scrut), :fn)), :fn)), :ty)))), :head)))) isa PNil))) && (((getfield((ml_tyarg_list((getfield((getfield((getfield((t6434_scrut), :fn)), :fn)), :ty)))), :tail)) isa PCons) && ((getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((t6434_scrut), :fn)), :fn)), :ty)))), :tail)), :tail)) isa PNil))))))))))
            l6437_l = getfield((getfield((t6434_scrut), :fn)), :arg)
            l6438_r = getfield((t6434_scrut), :arg)
            t6435_m = true
            t6436_md = true
        end
    end
    if !t6436_md
        t6435_m = false
        t6436_md = true
    end
    if !t6436_md
        throw(Match_failure("bool.ml", 40, 2))
    end
    return t6435_m
end
# source bool.ml:44:202268
function t6439_g(t6440_a)
    Base.Experimental.@force_compile
    @nospecialize t6440_a
    t6441_scrut = t6440_a
    t6442_m = nothing
    t6443_md = false
    if !t6443_md
        l6444_l = nothing
        l6445_r = nothing
        if (((t6441_scrut) isa Application) && (((getfield((t6441_scrut), :fn)) isa Application) && (((getfield((getfield((t6441_scrut), :fn)), :fn)) isa Constant) && ((ml_equal((getfield((getfield((getfield((t6441_scrut), :fn)), :fn)), :name)), "=")) && (((getfield((getfield((getfield((t6441_scrut), :fn)), :fn)), :ty)) isa TypeApplication) && ((ml_equal((getfield((getfield((getfield((getfield((t6441_scrut), :fn)), :fn)), :ty)), :name)), "fun")) && (((ml_tyarg_list((getfield((getfield((getfield((t6441_scrut), :fn)), :fn)), :ty)))) isa PCons) && ((((getfield((ml_tyarg_list((getfield((getfield((getfield((t6441_scrut), :fn)), :fn)), :ty)))), :head)) isa TypeApplication) && ((ml_equal((getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((t6441_scrut), :fn)), :fn)), :ty)))), :head)), :name)), "bool")) && ((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((getfield((t6441_scrut), :fn)), :fn)), :ty)))), :head)))) isa PNil))) && (((getfield((ml_tyarg_list((getfield((getfield((getfield((t6441_scrut), :fn)), :fn)), :ty)))), :tail)) isa PCons) && ((getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((t6441_scrut), :fn)), :fn)), :ty)))), :tail)), :tail)) isa PNil))))))))))
            l6444_l = getfield((getfield((t6441_scrut), :fn)), :arg)
            l6445_r = getfield((t6441_scrut), :arg)
            t6442_m = (l6444_l, l6445_r)
            t6443_md = true
        end
    end
    if !t6443_md
        t6442_m = ml_failwith("dest_iff")
        t6443_md = true
    end
    if !t6443_md
        throw(Match_failure("bool.ml", 45, 2))
    end
    return t6442_m
end
# source bool.ml:49:202408
const t6446_g = let
    l6447_eq_tm = t5809_g("(<=>)")
    (t6448_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6448_a
        l6449_l = getfield((t6448_a), 1)
        l6450_r = getfield((t6448_a), 2)
        t6451_tp = mk_comb((l6447_eq_tm, l6449_l))
        t6452_ar = (t6451_tp, l6450_r)
    return mk_comb(t6452_ar)
end
end
# source bool.ml:57:202733
function t6453_g(t6454_a, t6455_a)
    Base.Experimental.@force_compile
    @nospecialize t6454_a
    @nospecialize t6455_a
    t6456_ar = ((ml_curried(inst, 2)))(t6454_a)
    t6457_ar = (((t309_g))(t282_g))(t6456_ar)
    t6458_ar = (((t339_g))(t6457_ar))(t6455_a)
    l6459_iterm_fn = ((ml_curried(INST, 2)))(t6458_ar)
    l6460_itype_fn = ((ml_curried(INST_TYPE, 2)))(t6454_a)
    return (t6461_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6461_a
        t6462_tryr = nothing
        try
            t6464_ar = ((l6460_itype_fn))(t6461_a)
            t6462_tryr = ((l6459_iterm_fn))(t6464_ar)
        catch t6465_exn
            if !(t6465_exn isa MLException); rethrow(); end
            t6463_tryd = false
            if !t6463_tryd
                if ((t6465_exn) isa HolError)
                    t6462_tryr = ml_failwith("PINST")
                    t6463_tryd = true
                end
            end
            if !t6463_tryd; rethrow(); end
        end
    return t6462_tryr
end
end
function t6453_g(t6466_a)
    Base.Experimental.@force_compile
    @nospecialize t6466_a
    return (t6467_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6467_a
        return t6453_g(t6466_a, t6467_a)
end
end
# source bool.ml:67:203173
function t6468_g(t6469_a, t6470_a)
    Base.Experimental.@force_compile
    @nospecialize t6469_a
    @nospecialize t6470_a
    t6471_ar = hyp(t6470_a)
    t6472_ar = concl(t6469_a)
    t6473_ar = ((ml_curried(aconv, 2)))(t6472_ar)
    t6474_ifr = nothing
    if (t620_g(t6473_ar, t6471_ar))
        t6475_ar = DEDUCT_ANTISYM_RULE(t6469_a, t6470_a)
        t6474_ifr = EQ_MP(t6475_ar, t6469_a)
    else
        t6474_ifr = t6470_a
    end
    return t6474_ifr
end
function t6468_g(t6476_a)
    Base.Experimental.@force_compile
    @nospecialize t6476_a
    return (t6477_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6477_a
        return t6468_g(t6476_a, t6477_a)
end
end
# source bool.ml:76:203541
const t6478_g = let
    t6479_ar = t5809_g("T = ((\\p:bool. p) = (\\p:bool. p))")
    new_basic_definition(t6479_ar)
end
# source bool.ml:79:203614
const t6480_g = let
    t6481_ar = t5809_g("\\p:bool. p")
    t6482_ar = REFL(t6481_ar)
    t6483_ar = t5870_g(t6478_g)
    EQ_MP(t6483_ar, t6482_ar)
end
# source bool.ml:81:203667
function t6484_g(t6485_a)
    Base.Experimental.@force_compile
    @nospecialize t6485_a
    t6486_tryr = nothing
    try
        t6488_ar = t5870_g(t6485_a)
        t6486_tryr = EQ_MP(t6488_ar, t6480_g)
    catch t6489_exn
        if !(t6489_exn isa MLException); rethrow(); end
        t6487_tryd = false
        if !t6487_tryd
            if ((t6489_exn) isa HolError)
                t6486_tryr = ml_failwith("EQT_ELIM")
                t6487_tryd = true
            end
        end
        if !t6487_tryd; rethrow(); end
    end
    return t6486_tryr
end
# source bool.ml:85:203755
const t6490_g = let
    l6491_t = t5809_g("t:bool")
    t6492_ar = ASSUME(l6491_t)
    l6493_th1 = DEDUCT_ANTISYM_RULE(t6492_ar, t6480_g)
    t6494_ar = concl(l6493_th1)
    t6495_ar = ASSUME(t6494_ar)
    l6496_th2 = t6484_g(t6495_ar)
    l6497_pth = DEDUCT_ANTISYM_RULE(l6496_th2, l6493_th1)
    (t6498_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6498_a
        t6499_tp = concl(t6498_a)
        t6500_c = (t6499_tp, l6491_t)
        t6501_ar = PCons(t6500_c, NIL)
        t6502_ar = INST(t6501_ar, l6497_pth)
    return EQ_MP(t6502_ar, t6498_a)
end
end
# source bool.ml:97:204227
const t6503_g = let
    t6504_ar = t5809_g("(/\\) = \\p q. (\\f:bool->bool->bool. f p q) = (\\f. f T T)")
    new_basic_definition(t6504_ar)
end
# source bool.ml:100:204324
const t6505_g = let
    t1851_g("/\\")
end
# source bool.ml:101:204356
const t6506_g = let
    t6507_ar = ((t268_g))(t6505_g)
    ((t476_g))(t6507_ar)
end
# source bool.ml:103:204405
const t6508_g = let
    l6509_f = t5809_g("f:bool->bool->bool")
    l6510_p = t5809_g("p:bool")
    l6511_q = t5809_g("q:bool")
    t6512_ar = t5860_g(t6503_g, l6510_p)
    t6513_ar = ((t5977_g))(t5839_g)
    l6514_th1 = t6333_g(t6513_ar, t6512_ar)
    t6515_ar = t5860_g(l6514_th1, l6511_q)
    t6516_ar = ((t5977_g))(t5839_g)
    l6517_th2 = t6333_g(t6516_ar, t6515_ar)
    t6518_ar = ((t6505_g))((l6510_p, l6511_q))
    t6519_ar = ASSUME(t6518_ar)
    l6520_th3 = EQ_MP(l6517_th2, t6519_ar)
    t6521_ar = t5809_g("\\(p:bool) (q:bool). q")
    t6522_ar = t5860_g(l6520_th3, t6521_ar)
    t6523_ar = ((t6375_g))(t6522_ar)
    l6524_pth1 = t6484_g(t6523_ar)
    l6525_pth = ASSUME(l6510_p)
    l6526_qth = ASSUME(l6511_q)
    t6527_tp = ((t6490_g))(l6526_qth)
    t6528_ar = ((t6490_g))(l6525_pth)
    t6529_tp = (((t5853_g))(l6509_f))(t6528_ar)
    t6530_ar = (t6529_tp, t6527_tp)
    l6531_th1 = MK_COMB(t6530_ar)
    l6532_th2 = ABS(l6509_f, l6531_th1)
    t6533_ar = t5860_g(t6503_g, l6510_p)
    t6534_ar = t5860_g(t6533_ar, l6511_q)
    l6535_th3 = ((t6375_g))(t6534_ar)
    t6536_ar = t5870_g(l6535_th3)
    l6537_pth2 = EQ_MP(t6536_ar, l6532_th2)
    l6538_pth = DEDUCT_ANTISYM_RULE(l6524_pth1, l6537_pth2)
    (t6539_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6539_a
        return (t6540_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6540_a
            t6541_tp = concl(t6540_a)
            t6542_c = (t6541_tp, l6511_q)
            t6543_c = PCons(t6542_c, NIL)
            t6544_tp = concl(t6539_a)
            t6545_c = (t6544_tp, l6510_p)
            t6546_ar = PCons(t6545_c, t6543_c)
            l6547_th = INST(t6546_ar, l6538_pth)
            t6548_ar = DEDUCT_ANTISYM_RULE(t6539_a, l6547_th)
            t6549_ar = EQ_MP(t6548_ar, t6539_a)
    return EQ_MP(t6549_ar, t6540_a)
end
end
end
# source bool.ml:124:205155
const t6550_g = let
    l6551_P = t5809_g("P:bool")
    l6552_Q = t5809_g("Q:bool")
    t6553_ar = t5860_g(t6503_g, l6551_P)
    t6554_ar = ((t5977_g))(t5839_g)
    l6555_th1 = t6333_g(t6554_ar, t6553_ar)
    t6556_ar = t5860_g(l6555_th1, l6552_Q)
    t6557_ar = ((t5977_g))(t5839_g)
    l6558_th2 = t6333_g(t6557_ar, t6556_ar)
    t6559_ar = ((t6505_g))((l6551_P, l6552_Q))
    t6560_ar = ASSUME(t6559_ar)
    l6561_th3 = EQ_MP(l6558_th2, t6560_ar)
    t6562_ar = t5809_g("\\(p:bool) (q:bool). p")
    t6563_ar = t5860_g(l6561_th3, t6562_ar)
    t6564_ar = ((t6375_g))(t6563_ar)
    l6565_pth = t6484_g(t6564_ar)
    (t6566_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6566_a
        t6567_tryr = nothing
        try
            t6569_ar = concl(t6566_a)
            t6570_lv = ((t2140_g))(t6569_ar)
            l6571_l = getfield((t6570_lv), 1)
            l6572_r = getfield((t6570_lv), 2)
            t6573_ar = INST(PCons((l6571_l, l6551_P), PCons((l6572_r, l6552_Q), NIL)), l6565_pth)
            t6574_ar = DEDUCT_ANTISYM_RULE(t6566_a, t6573_ar)
            t6567_tryr = EQ_MP(t6574_ar, t6566_a)
        catch t6575_exn
            if !(t6575_exn isa MLException); rethrow(); end
            t6568_tryd = false
            if !t6568_tryd
                if ((t6575_exn) isa HolError)
                    t6567_tryr = ml_failwith("CONJUNCT1")
                    t6568_tryd = true
                end
            end
            if !t6568_tryd; rethrow(); end
        end
    return t6567_tryr
end
end
# source bool.ml:136:205631
const t6576_g = let
    l6577_P = t5809_g("P:bool")
    l6578_Q = t5809_g("Q:bool")
    t6579_ar = t5860_g(t6503_g, l6577_P)
    t6580_ar = ((t5977_g))(t5839_g)
    l6581_th1 = t6333_g(t6580_ar, t6579_ar)
    t6582_ar = t5860_g(l6581_th1, l6578_Q)
    t6583_ar = ((t5977_g))(t5839_g)
    l6584_th2 = t6333_g(t6583_ar, t6582_ar)
    t6585_ar = ((t6505_g))((l6577_P, l6578_Q))
    t6586_ar = ASSUME(t6585_ar)
    l6587_th3 = EQ_MP(l6584_th2, t6586_ar)
    t6588_ar = t5809_g("\\(p:bool) (q:bool). q")
    t6589_ar = t5860_g(l6587_th3, t6588_ar)
    t6590_ar = ((t6375_g))(t6589_ar)
    l6591_pth = t6484_g(t6590_ar)
    (t6592_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6592_a
        t6593_tryr = nothing
        try
            t6595_ar = concl(t6592_a)
            t6596_lv = ((t2140_g))(t6595_ar)
            l6597_l = getfield((t6596_lv), 1)
            l6598_r = getfield((t6596_lv), 2)
            t6599_ar = INST(PCons((l6597_l, l6577_P), PCons((l6598_r, l6578_Q), NIL)), l6591_pth)
            t6600_ar = DEDUCT_ANTISYM_RULE(t6592_a, t6599_ar)
            t6593_tryr = EQ_MP(t6600_ar, t6592_a)
        catch t6601_exn
            if !(t6601_exn isa MLException); rethrow(); end
            t6594_tryd = false
            if !t6594_tryd
                if ((t6601_exn) isa HolError)
                    t6593_tryr = ml_failwith("CONJUNCT2")
                    t6594_tryd = true
                end
            end
            if !t6594_tryd; rethrow(); end
        end
    return t6593_tryr
end
end
# source bool.ml:148:206107
function t6602_g(t6603_a)
    Base.Experimental.@force_compile
    @nospecialize t6603_a
    t6604_tryr = nothing
    try
        t6606_tp = ((t6576_g))(t6603_a)
        t6607_tp = ((t6550_g))(t6603_a)
        t6604_tryr = (t6607_tp, t6606_tp)
    catch t6608_exn
        if !(t6608_exn isa MLException); rethrow(); end
        t6605_tryd = false
        if !t6605_tryd
            if ((t6608_exn) isa HolError)
                t6604_tryr = ml_failwith("CONJ_PAIR: Not a conjunction")
                t6605_tryd = true
            end
        end
        if !t6605_tryd; rethrow(); end
    end
    return t6604_tryr
end
# source bool.ml:152:206221
const t6609_g = let
    t548_g(t6602_g)
end
# source bool.ml:158:206501
const t6610_g = let
    t6611_ar = t5809_g("(==>) = \\p q. p /\\ q <=> p")
    new_basic_definition(t6611_ar)
end
# source bool.ml:161:206570
const t6612_g = let
    t1851_g("==>")
end
# source bool.ml:163:206602
const t6613_g = let
    l6614_p = t5809_g("p:bool")
    l6615_q = t5809_g("q:bool")
    t6616_ar = t5860_g(t6610_g, l6614_p)
    t6617_ar = t5860_g(t6616_ar, l6615_q)
    l6618_th1 = ((t6375_g))(t6617_ar)
    t6619_ar = ASSUME(l6615_q)
    t6620_ar = ASSUME(l6614_p)
    l6621_th2 = (((t6508_g))(t6620_ar))(t6619_ar)
    t6622_ar = ((t6505_g))((l6614_p, l6615_q))
    t6623_ar = ASSUME(t6622_ar)
    l6624_th3 = ((t6550_g))(t6623_ar)
    t6625_ar = DEDUCT_ANTISYM_RULE(l6621_th2, l6624_th3)
    t6626_ar = t5870_g(l6618_th1)
    l6627_pth = EQ_MP(t6626_ar, t6625_ar)
    t6628_ar = t5860_g(t6610_g, l6614_p)
    t6629_ar = t5860_g(t6628_ar, l6615_q)
    l6630_th1 = ((t6375_g))(t6629_ar)
    t6631_ar = ((t6612_g))((l6614_p, l6615_q))
    t6632_ar = ASSUME(t6631_ar)
    l6633_th2 = EQ_MP(l6630_th1, t6632_ar)
    t6634_ar = ASSUME(l6614_p)
    t6635_ar = t5870_g(l6633_th2)
    t6636_ar = EQ_MP(t6635_ar, t6634_ar)
    l6637_qth = ((t6576_g))(t6636_ar)
    l6638_rth = DEDUCT_ANTISYM_RULE(l6627_pth, l6637_qth)
    (t6639_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6639_a
        return (t6640_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6640_a
            t6641_ar = concl(t6639_a)
            t6642_lv = ((t2143_g))(t6641_ar)
            l6643_ant = getfield((t6642_lv), 1)
            l6644_con = getfield((t6642_lv), 2)
            t6645_ar = concl(t6640_a)
            t6646_ifr = nothing
            if (aconv(l6643_ant, t6645_ar))
                t6647_ar = INST(PCons((l6643_ant, l6614_p), PCons((l6644_con, l6615_q), NIL)), l6638_rth)
                t6648_ar = DEDUCT_ANTISYM_RULE(t6640_a, t6647_ar)
                t6649_ar = EQ_MP(t6648_ar, t6640_a)
                t6646_ifr = EQ_MP(t6649_ar, t6639_a)
            else
                t6646_ifr = ml_failwith("MP: theorems do not agree")
            end
    return t6646_ifr
end
end
end
# source bool.ml:181:207281
const t6650_g = let
    l6651_p = t5809_g("p:bool")
    l6652_q = t5809_g("q:bool")
    t6653_ar = t5860_g(t6610_g, l6651_p)
    t6654_ar = t5860_g(t6653_ar, l6652_q)
    t6655_ar = ((t6375_g))(t6654_ar)
    l6656_pth = t5870_g(t6655_ar)
    (t6657_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6657_a
        return (t6658_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6658_a
            t6659_ar = ASSUME(t6657_a)
            l6660_th1 = (((t6508_g))(t6659_ar))(t6658_a)
            t6661_ar = concl(l6660_th1)
            t6662_ar = ASSUME(t6661_ar)
            l6663_th2 = ((t6550_g))(t6662_ar)
            l6664_th3 = DEDUCT_ANTISYM_RULE(l6660_th1, l6663_th2)
            t6665_tp = concl(t6658_a)
            t6666_c = (t6665_tp, l6652_q)
            t6667_c = PCons(t6666_c, NIL)
            t6668_ar = PCons((t6657_a, l6651_p), t6667_c)
            l6669_th4 = INST(t6668_ar, l6656_pth)
    return EQ_MP(l6669_th4, l6664_th3)
end
end
end
# source bool.ml:192:207602
function t6670_g(t6671_a)
    Base.Experimental.@force_compile
    @nospecialize t6671_a
    t6672_tryr = nothing
    try
        t6674_ar = hyp(t6671_a)
        t6675_ar = t325_g(t6674_ar)
        t6676_ar = (((t6650_g))(t6675_ar))(t6671_a)
        t6672_tryr = t6670_g(t6676_ar)
    catch t6677_exn
        if !(t6677_exn isa MLException); rethrow(); end
        t6673_tryd = false
        if !t6673_tryd
            if ((t6677_exn) isa HolError)
                t6672_tryr = t6671_a
                t6673_tryd = true
            end
        end
        if !t6673_tryd; rethrow(); end
    end
    return t6672_tryr
end
# source bool.ml:196:207692
function t6678_g(t6679_a)
    Base.Experimental.@force_compile
    @nospecialize t6679_a
    t6680_tryr = nothing
    try
        t6682_ar = concl(t6679_a)
        t6683_ar = rator(t6682_ar)
        t6684_ar = rand(t6683_ar)
        t6685_ar = ASSUME(t6684_ar)
        t6680_tryr = (((t6613_g))(t6679_a))(t6685_ar)
    catch t6686_exn
        if !(t6686_exn isa MLException); rethrow(); end
        t6681_tryd = false
        if !t6681_tryd
            if ((t6686_exn) isa HolError)
                t6680_tryr = ml_failwith("UNDISCH")
                t6681_tryd = true
            end
        end
        if !t6681_tryd; rethrow(); end
    end
    return t6680_tryr
end
# source bool.ml:200:207795
function t6687_g(t6688_a)
    Base.Experimental.@force_compile
    @nospecialize t6688_a
    t6689_ar = concl(t6688_a)
    t6690_ifr = nothing
    if (((t2142_g))(t6689_ar))
        t6691_ar = t6678_g(t6688_a)
        t6690_ifr = t6687_g(t6691_ar)
    else
        t6690_ifr = t6688_a
    end
    return t6690_ifr
end
# source bool.ml:204:207886
const t6692_g = let
    l6693_p = t5809_g("p:bool")
    l6694_q = t5809_g("q:bool")
    l6695_imp_tm = t5809_g("(==>)")
    l6696_pq = ((t6612_g))((l6693_p, l6694_q))
    l6697_qp = ((t6612_g))((l6694_q, l6693_p))
    t6698_ar = ((t6505_g))((l6696_pq, l6697_qp))
    t6699_ar = ASSUME(t6698_ar)
    t6700_lv = t6602_g(t6699_ar)
    l6701_pth1 = getfield((t6700_lv), 1)
    l6702_pth2 = getfield((t6700_lv), 2)
    t6703_ar = t6678_g(l6701_pth1)
    t6704_ar = t6678_g(l6702_pth2)
    l6705_pth3 = DEDUCT_ANTISYM_RULE(t6704_ar, t6703_ar)
    t6706_ar = ASSUME(l6694_q)
    l6707_pth4 = t6670_g(t6706_ar)
    t6708_ar = mk_eq((l6693_p, l6694_q))
    l6709_pth5 = ASSUME(t6708_ar)
    t6710_ar = mk_comb((l6695_imp_tm, l6694_q))
    t6711_ar = (((t5853_g))(t6710_ar))(l6709_pth5)
    t6712_ar = t5870_g(t6711_ar)
    t6713_ar = EQ_MP(t6712_ar, l6707_pth4)
    t6714_ar = (((t5853_g))(l6695_imp_tm))(l6709_pth5)
    t6715_ar = t5860_g(t6714_ar, l6694_q)
    t6716_ar = t5870_g(t6715_ar)
    t6717_ar = EQ_MP(t6716_ar, l6707_pth4)
    l6718_pth6 = (((t6508_g))(t6717_ar))(t6713_ar)
    l6719_pth = DEDUCT_ANTISYM_RULE(l6718_pth6, l6705_pth3)
    (t6720_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6720_a
        return (t6721_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6721_a
            t6722_ar = concl(t6720_a)
            t6723_lv = ((t2143_g))(t6722_ar)
            l6724_p1 = getfield((t6723_lv), 1)
            l6725_q1 = getfield((t6723_lv), 2)
            t6726_ar = (((t6508_g))(t6720_a))(t6721_a)
            t6727_ar = INST(PCons((l6724_p1, l6693_p), PCons((l6725_q1, l6694_q), NIL)), l6719_pth)
    return EQ_MP(t6727_ar, t6726_ar)
end
end
end
# source bool.ml:217:208499
function t6728_g(t6729_a, t6730_a)
    Base.Experimental.@force_compile
    @nospecialize t6729_a
    @nospecialize t6730_a
    t6731_ar = ASSUME(t6729_a)
    t6732_ar = (((t6650_g))(t6729_a))(t6730_a)
    return (((t6613_g))(t6732_ar))(t6731_ar)
end
function t6728_g(t6733_a)
    Base.Experimental.@force_compile
    @nospecialize t6733_a
    return (t6734_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6734_a
        return t6728_g(t6733_a, t6734_a)
end
end
# source bool.ml:219:208553
const t6735_g = let
    l6736_peq = t5809_g("p <=> q")
    t6737_lv = t6439_g(l6736_peq)
    l6738_p = getfield((t6737_lv), 1)
    l6739_q = getfield((t6737_lv), 2)
    t6740_ar = ASSUME(l6738_p)
    t6741_ar = ASSUME(l6736_peq)
    t6742_ar = EQ_MP(t6741_ar, t6740_ar)
    t6743_ar = (((t6650_g))(l6738_p))(t6742_ar)
    l6744_pth1 = (((t6650_g))(l6736_peq))(t6743_ar)
    t6745_ar = ASSUME(l6739_q)
    t6746_ar = ASSUME(l6736_peq)
    t6747_ar = t5870_g(t6746_ar)
    t6748_ar = EQ_MP(t6747_ar, t6745_ar)
    t6749_ar = (((t6650_g))(l6739_q))(t6748_ar)
    l6750_pth2 = (((t6650_g))(l6736_peq))(t6749_ar)
    (t6751_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6751_a
        t6752_ar = concl(t6751_a)
        t6753_lv = t6439_g(t6752_ar)
        l6754_l = getfield((t6753_lv), 1)
        l6755_r = getfield((t6753_lv), 2)
        t6756_ar = INST(PCons((l6754_l, l6738_p), PCons((l6755_r, l6739_q), NIL)), l6750_pth2)
        t6757_tp = (((t6613_g))(t6756_ar))(t6751_a)
        t6758_ar = INST(PCons((l6754_l, l6738_p), PCons((l6755_r, l6739_q), NIL)), l6744_pth1)
        t6759_tp = (((t6613_g))(t6758_ar))(t6751_a)
    return (t6759_tp, t6757_tp)
end
end
# source bool.ml:227:208879
const t6760_g = let
    l6761_pq = t5809_g("p ==> q")
    l6762_qr = t5809_g("q ==> r")
    t6763_lv = ((t2143_g))(l6761_pq)
    l6764_p = getfield((t6763_lv), 1)
    l6765_q = getfield((t6763_lv), 2)
    l6766_r = rand(l6762_qr)
    t6767_ar = ASSUME(l6764_p)
    t6768_ar = ASSUME(l6761_pq)
    t6769_ar = (((t6613_g))(t6768_ar))(t6767_ar)
    t6770_ar = ASSUME(l6762_qr)
    t6771_ar = (((t6613_g))(t6770_ar))(t6769_ar)
    l6772_pth = t450_g(t6650_g, PCons(l6761_pq, PCons(l6762_qr, PCons(l6764_p, NIL))), t6771_ar)
    (t6773_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6773_a
        return (t6774_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6774_a
            t6775_ar = concl(t6773_a)
            t6776_lv = ((t2143_g))(t6775_ar)
            l6777_x = getfield((t6776_lv), 1)
            l6778_y = getfield((t6776_lv), 2)
            t6779_ar = concl(t6774_a)
            t6780_lv = ((t2143_g))(t6779_ar)
            l6781_y_ = getfield((t6780_lv), 1)
            l6782_z = getfield((t6780_lv), 2)
            t6783_ifr = nothing
            if (ml_neq(l6778_y, l6781_y_))
                t6783_ifr = ml_failwith("IMP_TRANS")
            else
                t6784_ar = INST(PCons((l6777_x, l6764_p), PCons((l6778_y, l6765_q), PCons((l6782_z, l6766_r), NIL))), l6772_pth)
                t6785_ar = (((t6613_g))(t6784_ar))(t6773_a)
                t6783_ifr = (((t6613_g))(t6785_ar))(t6774_a)
            end
    return t6783_ifr
end
end
end
# source bool.ml:243:209514
const t6786_g = let
    t6787_ar = t5809_g("(!) = \\P:A->bool. P = \\x. T")
    new_basic_definition(t6787_ar)
end
# source bool.ml:246:209586
const t6788_g = let
    t2094_g("!")
end
# source bool.ml:247:209618
function t6789_g(t6790_a)
    Base.Experimental.@force_compile
    @nospecialize t6790_a
    l6791_vs = getfield((t6790_a), 1)
    l6792_bod = getfield((t6790_a), 2)
    t6793_ar = ((t268_g))(t6788_g)
    return t450_g(t6793_ar, l6791_vs, l6792_bod)
end
# source bool.ml:249:209682
const t6794_g = let
    l6795_P = t5809_g("P:A->bool")
    l6796_x = t5809_g("x:A")
    t6797_ar = t5809_g("(!)(P:A->bool)")
    t6798_ar = ASSUME(t6797_ar)
    t6799_ar = t5809_g("P:A->bool")
    t6800_ar = t5860_g(t6786_g, t6799_ar)
    l6801_th1 = EQ_MP(t6800_ar, t6798_ar)
    t6802_ar = t5809_g("x:A")
    t6803_ar = t6333_g(t5839_g, l6801_th1)
    l6804_th2 = t5860_g(t6803_ar, t6802_ar)
    t6805_ar = ((t5977_g))(t5839_g)
    l6806_th3 = t6333_g(t6805_ar, l6804_th2)
    t6807_ar = t6484_g(l6806_th3)
    l6808_pth = t6670_g(t6807_ar)
    (t6809_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6809_a
        return (t6810_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6810_a
            t6811_tryr = nothing
            try
                t6813_ar = concl(t6810_a)
                l6814_abs = rand(t6813_ar)
                t6815_ar = t1806_g(l6814_abs)
                t6816_ar = dest_var(t6815_ar)
                t6817_tp = ml_snd(t6816_ar)
                t6818_c = (t6817_tp, aty)
                t6819_ar = PCons(t6818_c, NIL)
                t6820_ar = ((((t6453_g))(t6819_ar))(PCons((l6814_abs, l6795_P), PCons((t6809_a, l6796_x), NIL))))(l6808_pth)
                t6821_ar = (((t6613_g))(t6820_ar))(t6810_a)
                t6811_tryr = t6333_g(t5839_g, t6821_ar)
            catch t6822_exn
                if !(t6822_exn isa MLException); rethrow(); end
                t6812_tryd = false
                if !t6812_tryd
                    if ((t6822_exn) isa HolError)
                        t6811_tryr = ml_failwith("SPEC")
                        t6812_tryd = true
                    end
                end
                if !t6812_tryd; rethrow(); end
            end
    return t6811_tryr
end
end
end
# source bool.ml:263:210162
function t6823_g(t6824_a, t6825_a)
    Base.Experimental.@force_compile
    @nospecialize t6824_a
    @nospecialize t6825_a
    t6826_tryr = nothing
    try
        t6826_tryr = t463_g(t6794_g, t6824_a, t6825_a)
    catch t6828_exn
        if !(t6828_exn isa MLException); rethrow(); end
        t6827_tryd = false
        if !t6827_tryd
            if ((t6828_exn) isa HolError)
                t6826_tryr = ml_failwith("SPECL")
                t6827_tryd = true
            end
        end
        if !t6827_tryd; rethrow(); end
    end
    return t6826_tryr
end
function t6823_g(t6829_a)
    Base.Experimental.@force_compile
    @nospecialize t6829_a
    return (t6830_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6830_a
        return t6823_g(t6829_a, t6830_a)
end
end
# source bool.ml:267:210250
function t6831_g(t6832_a)
    Base.Experimental.@force_compile
    @nospecialize t6832_a
    t6833_ar = concl(t6832_a)
    t6834_ar = rand(t6833_ar)
    t6835_ar = t1806_g(t6834_ar)
    t6836_ar = t2020_g(t6832_a)
    l6837_bv = variant(t6836_ar, t6835_ar)
    t6838_tp = (((t6794_g))(l6837_bv))(t6832_a)
    return (l6837_bv, t6838_tp)
end
# source bool.ml:277:210750
const t6839_g = let
    t6840_cell = MLRef(nothing)
    t6840_cell[] = (t6841_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6841_a
        return (t6842_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6842_a
            l6843_tm = concl(t6842_a)
            t6844_ar = ((t2144_g))(l6843_tm)
            t6845_ifr = nothing
            if (ml_not(t6844_ar))
                t6845_ifr = t6842_a
            else
                t6846_lv = ((t2145_g))(l6843_tm)
                l6847_v = getfield((t6846_lv), 1)
                l6848_bod = getfield((t6846_lv), 2)
                l6849_v_ = variant(t6841_a, l6847_v)
                t6850_ar = (((t6794_g))(l6849_v_))(t6842_a)
                t6851_ifr = nothing
                if (vfree_in(l6847_v, l6848_bod))
                    t6851_ifr = PCons(l6849_v_, t6841_a)
                else
                    t6851_ifr = t6841_a
                end
                t6852_ar = t6851_ifr
                t6845_ifr = (((t6840_cell[]))(t6852_ar))(t6850_ar)
            end
    return t6845_ifr
end
end
    (t6853_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6853_a
        t6854_ar = concl(t6853_a)
        t6855_ifr = nothing
        if (((t2144_g))(t6854_ar))
            t6856_ar = t2020_g(t6853_a)
            t6855_ifr = (((t6840_cell[]))(t6856_ar))(t6853_a)
        else
            t6855_ifr = t6853_a
        end
    return t6855_ifr
end
end
# source bool.ml:286:211069
function t6857_g(t6858_a, t6859_a)
    Base.Experimental.@force_compile
    @nospecialize t6858_a
    @nospecialize t6859_a
    t6860_tryr = nothing
    try
        t6862_ar = concl(t6859_a)
        t6860_tryr = ((t2145_g))(t6862_ar)
    catch t6863_exn
        if !(t6863_exn isa MLException); rethrow(); end
        t6861_tryd = false
        if !t6861_tryd
            if ((t6863_exn) isa HolError)
                t6860_tryr = ml_failwith("ISPEC: input theorem not universally quantified")
                t6861_tryd = true
            end
        end
        if !t6861_tryd; rethrow(); end
    end
    t6864_lv = t6860_tryr
    l6865_x = getfield((t6864_lv), 1)
    t6866_tryr = nothing
    try
        t6868_ar = type_of(t6858_a)
        t6869_ar = dest_var(l6865_x)
        t6870_ar = ml_snd(t6869_ar)
        t6866_tryr = t1961_g(t6870_ar, t6868_ar, NIL)
    catch t6871_exn
        if !(t6871_exn isa MLException); rethrow(); end
        t6867_tryd = false
        if !t6867_tryd
            if ((t6871_exn) isa HolError)
                t6866_tryr = ml_failwith("ISPEC can't type-instantiate input theorem")
                t6867_tryd = true
            end
        end
        if !t6867_tryd; rethrow(); end
    end
    l6872_tyins = t6866_tryr
    t6873_tryr = nothing
    try
        t6875_ar = INST_TYPE(l6872_tyins, t6859_a)
        t6873_tryr = (((t6794_g))(t6858_a))(t6875_ar)
    catch t6876_exn
        if !(t6876_exn isa MLException); rethrow(); end
        t6874_tryd = false
        if !t6874_tryd
            if ((t6876_exn) isa HolError)
                t6873_tryr = ml_failwith("ISPEC: type variable(s) free in assumptions")
                t6874_tryd = true
            end
        end
        if !t6874_tryd; rethrow(); end
    end
    return t6873_tryr
end
function t6857_g(t6877_a)
    Base.Experimental.@force_compile
    @nospecialize t6877_a
    return (t6878_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6878_a
        return t6857_g(t6877_a, t6878_a)
end
end
# source bool.ml:294:211461
function t6879_g(t6880_a, t6881_a)
    Base.Experimental.@force_compile
    @nospecialize t6880_a
    @nospecialize t6881_a
    t6882_tryr = nothing
    try
        t6884_ifr = nothing
        if (ml_eq(t6880_a, NIL))
            t6884_ifr = t6881_a
        else
            t6885_ar = concl(t6881_a)
            t6886_ar = ((t2146_g))(t6885_ar)
            t6887_ar = ml_fst(t6886_ar)
            t6888_ar = ((t632_g))(t6880_a)
            t6889_ar = t724_g(t6888_ar, t6887_ar)
            l6890_avs = ml_fst(t6889_ar)
            t6891_ar = (((t339_g))(type_of))(t6880_a)
            t6892_ar = (((t301_g))(ml_snd))(dest_var)
            t6893_ar = (((t339_g))(t6892_ar))(l6890_avs)
            l6894_tyins = t488_g(t1961_g, t6893_ar, t6891_ar, NIL)
            t6895_ar = INST_TYPE(l6894_tyins, t6881_a)
            t6884_ifr = t6823_g(t6880_a, t6895_ar)
        end
        t6882_tryr = t6884_ifr
    catch t6896_exn
        if !(t6896_exn isa MLException); rethrow(); end
        t6883_tryd = false
        if !t6883_tryd
            if ((t6896_exn) isa HolError)
                t6882_tryr = ml_failwith("ISPECL")
                t6883_tryd = true
            end
        end
        if !t6883_tryd; rethrow(); end
    end
    return t6882_tryr
end
function t6879_g(t6897_a)
    Base.Experimental.@force_compile
    @nospecialize t6897_a
    return (t6898_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6898_a
        return t6879_g(t6897_a, t6898_a)
end
end
# source bool.ml:302:211782
const t6899_g = let
    t6900_ar = t5809_g("P:A->bool")
    t6901_ar = t5860_g(t6786_g, t6900_ar)
    t6902_ar = ((t5977_g))(t5839_g)
    t6903_ar = t6333_g(t6902_ar, t6901_ar)
    l6904_pth = t5870_g(t6903_ar)
    (t6905_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6905_a
        t6906_ar = dest_var(t6905_a)
        t6907_tp = ml_snd(t6906_ar)
        t6908_c = (t6907_tp, aty)
        t6909_ar = PCons(t6908_c, NIL)
        l6910_qth = INST_TYPE(t6909_ar, l6904_pth)
        t6911_ar = concl(l6910_qth)
        t6912_ar = rand(t6911_ar)
        l6913_ptm = rand(t6912_ar)
    return (t6914_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6914_a
            t6915_ar = ((t6490_g))(t6914_a)
            l6916_th_ = ABS(t6905_a, t6915_ar)
            t6917_ar = concl(l6916_th_)
            l6918_phi = ((t5817_g))(t6917_ar)
            l6919_rth = INST(PCons((l6918_phi, l6913_ptm), NIL), l6910_qth)
    return EQ_MP(l6919_rth, l6916_th_)
end
end
end
# source bool.ml:314:212162
const t6920_g = let
    ((t450_g))(t6899_g)
end
# source bool.ml:316:212187
function t6921_g(t6922_a)
    Base.Experimental.@force_compile
    @nospecialize t6922_a
    t6923_lv = dest_thm(t6922_a)
    l6924_asl = getfield((t6923_lv), 1)
    l6925_c = getfield((t6923_lv), 2)
    t6926_ar = freesl(l6924_asl)
    t6927_ar = frees(l6925_c)
    l6928_vars = t796_g(t6927_ar, t6926_ar)
    return (((t6920_g))(l6928_vars))(t6922_a)
end
# source bool.ml:325:212540
const t6929_g = let
    t6930_ar = t5809_g("(?) = \\P:A->bool. !q. (!x. P x ==> q) ==> q")
    new_basic_definition(t6930_ar)
end
# source bool.ml:328:212628
const t6931_g = let
    t2094_g("?")
end
# source bool.ml:329:212661
function t6932_g(t6933_a)
    Base.Experimental.@force_compile
    @nospecialize t6933_a
    l6934_vs = getfield((t6933_a), 1)
    l6935_bod = getfield((t6933_a), 2)
    t6936_ar = ((t268_g))(t6931_g)
    return t450_g(t6936_ar, l6934_vs, l6935_bod)
end
# source bool.ml:331:212726
const t6937_g = let
    l6938_P = t5809_g("P:A->bool")
    l6939_x = t5809_g("x:A")
    t6940_ar = t5860_g(t6929_g, l6938_P)
    t6941_ar = ((t5977_g))(t5839_g)
    l6942_th1 = t6333_g(t6941_ar, t6940_ar)
    t6943_ar = t5809_g("!x:A. P x ==> Q")
    t6944_ar = ASSUME(t6943_ar)
    t6945_ar = t5809_g("x:A")
    l6946_th2 = (((t6794_g))(t6945_ar))(t6944_ar)
    t6947_ar = t5809_g("(P:A->bool) x")
    t6948_ar = ASSUME(t6947_ar)
    t6949_ar = (((t6613_g))(l6946_th2))(t6948_ar)
    t6950_ar = t5809_g("!x:A. P x ==> Q")
    l6951_th3 = (((t6650_g))(t6950_ar))(t6949_ar)
    t6952_ar = t5809_g("Q:bool")
    t6953_ar = (((t6899_g))(t6952_ar))(l6951_th3)
    t6954_ar = t5870_g(l6942_th1)
    l6955_pth = EQ_MP(t6954_ar, t6953_ar)
    (t6956_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6956_a
        l6957_etm = getfield((t6956_a), 1)
        l6958_stm = getfield((t6956_a), 2)
        return (t6959_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6959_a
            t6960_tryr = nothing
            try
                t6962_lv = dest_comb(l6957_etm)
                l6963_qf = getfield((t6962_lv), 1)
                l6964_abs = getfield((t6962_lv), 2)
                t6965_ar = mk_comb((l6964_abs, l6958_stm))
                l6966_bth = t5839_g(t6965_ar)
                t6967_tp = type_of(l6958_stm)
                t6968_c = (t6967_tp, aty)
                t6969_ar = PCons(t6968_c, NIL)
                l6970_cth = ((((t6453_g))(t6969_ar))(PCons((l6964_abs, l6938_P), PCons((l6958_stm, l6939_x), NIL))))(l6955_pth)
                t6971_ar = t5870_g(l6966_bth)
                t6972_ar = EQ_MP(t6971_ar, t6959_a)
                t6960_tryr = t6468_g(t6972_ar, l6970_cth)
            catch t6973_exn
                if !(t6973_exn isa MLException); rethrow(); end
                t6961_tryd = false
                if !t6961_tryd
                    if ((t6973_exn) isa HolError)
                        t6960_tryr = ml_failwith("EXISTS")
                        t6961_tryd = true
                    end
                end
                if !t6961_tryd; rethrow(); end
            end
    return t6960_tryr
end
end
end
# source bool.ml:345:213292
function t6974_g(t6975_a, t6976_a)
    Base.Experimental.@force_compile
    @nospecialize t6975_a
    @nospecialize t6976_a
    t6977_tp = concl(t6976_a)
    t6978_ar = (t6975_a, t6977_tp)
    t6979_tp = ((t6931_g))(t6978_ar)
    t6980_ar = (t6979_tp, t6975_a)
    return (((t6937_g))(t6980_ar))(t6976_a)
end
function t6974_g(t6981_a)
    Base.Experimental.@force_compile
    @nospecialize t6981_a
    return (t6982_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6982_a
        return t6974_g(t6981_a, t6982_a)
end
end
# source bool.ml:348:213358
const t6983_g = let
    l6984_P = t5809_g("P:A->bool")
    l6985_Q = t5809_g("Q:bool")
    t6986_ar = t5860_g(t6929_g, l6984_P)
    t6987_ar = ((t5977_g))(t5839_g)
    l6988_th1 = t6333_g(t6987_ar, t6986_ar)
    t6989_ar = ((t6735_g))(l6988_th1)
    t6990_ar = ml_fst(t6989_ar)
    t6991_ar = t6678_g(t6990_ar)
    t6992_ar = t5809_g("Q:bool")
    l6993_th2 = (((t6794_g))(t6992_ar))(t6991_ar)
    t6994_ar = t6678_g(l6993_th2)
    t6995_ar = t5809_g("(?) (P:A->bool)")
    t6996_ar = (((t6650_g))(t6995_ar))(t6994_ar)
    l6997_pth = t6670_g(t6996_ar)
    (t6998_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6998_a
        l6999_v = getfield((t6998_a), 1)
        l7000_th1 = getfield((t6998_a), 2)
        return (t7001_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7001_a
            t7002_tryr = nothing
            try
                t7004_ar = concl(l7000_th1)
                l7005_abs = rand(t7004_ar)
                t7006_lv = dest_abs(l7005_abs)
                l7007_bv = getfield((t7006_lv), 1)
                l7008_bod = getfield((t7006_lv), 2)
                l7009_cmb = mk_comb((l7005_abs, l6999_v))
                l7010_pat = vsubst(PCons((l6999_v, l7007_bv), NIL), l7008_bod)
                t7011_ar = ASSUME(l7009_cmb)
                l7012_th3 = t6333_g(t5839_g, t7011_ar)
                t7013_ar = (((t6650_g))(l7010_pat))(t7001_a)
                t7014_ar = (((t6613_g))(t7013_ar))(l7012_th3)
                t7015_ar = (((t6650_g))(l7009_cmb))(t7014_ar)
                l7016_th4 = (((t6899_g))(l6999_v))(t7015_ar)
                t7017_tp = concl(t7001_a)
                t7018_c = (t7017_tp, l6985_Q)
                t7019_c = PCons(t7018_c, NIL)
                t7020_ar = PCons((l7005_abs, l6984_P), t7019_c)
                t7021_ar = dest_var(l6999_v)
                t7022_tp = ml_snd(t7021_ar)
                t7023_c = (t7022_tp, aty)
                t7024_ar = PCons(t7023_c, NIL)
                l7025_th5 = ((((t6453_g))(t7024_ar))(t7020_ar))(l6997_pth)
                t7026_ar = (((t6613_g))(l7025_th5))(l7016_th4)
                t7002_tryr = (((t6613_g))(t7026_ar))(l7000_th1)
            catch t7027_exn
                if !(t7027_exn isa MLException); rethrow(); end
                t7003_tryd = false
                if !t7003_tryd
                    if ((t7027_exn) isa HolError)
                        t7002_tryr = ml_failwith("CHOOSE")
                        t7003_tryd = true
                    end
                end
                if !t7003_tryd; rethrow(); end
            end
    return t7002_tryr
end
end
end
# source bool.ml:365:214048
function t7028_g(t7029_a, t7030_a)
    Base.Experimental.@force_compile
    @nospecialize t7029_a
    @nospecialize t7030_a
    t7031_ar = hyp(t7030_a)
    t7032_tp = t325_g(t7031_ar)
    t7033_ar = (t7029_a, t7032_tp)
    t7034_ar = ((t6931_g))(t7033_ar)
    t7035_tp = ASSUME(t7034_ar)
    t7036_ar = (t7029_a, t7035_tp)
    return (((t6983_g))(t7036_ar))(t7030_a)
end
function t7028_g(t7037_a)
    Base.Experimental.@force_compile
    @nospecialize t7037_a
    return (t7038_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7038_a
        return t7028_g(t7037_a, t7038_a)
end
end
# source bool.ml:372:214365
const t7039_g = let
    t7040_ar = t5809_g("(\\/) = \\p q. !r. (p ==> r) ==> (q ==> r) ==> r")
    new_basic_definition(t7040_ar)
end
# source bool.ml:375:214452
const t7041_g = let
    t1851_g("\\/")
end
# source bool.ml:376:214484
const t7042_g = let
    t7043_ar = ((t268_g))(t7041_g)
    ((t476_g))(t7043_ar)
end
# source bool.ml:378:214533
const t7044_g = let
    l7045_P = t5809_g("P:bool")
    l7046_Q = t5809_g("Q:bool")
    t7047_ar = t5809_g("P:bool")
    t7048_ar = t5860_g(t7039_g, t7047_ar)
    t7049_ar = ((t5977_g))(t5839_g)
    l7050_th1 = t6333_g(t7049_ar, t7048_ar)
    t7051_ar = t5809_g("Q:bool")
    t7052_ar = t5860_g(l7050_th1, t7051_ar)
    t7053_ar = ((t5977_g))(t5839_g)
    l7054_th2 = t6333_g(t7053_ar, t7052_ar)
    t7055_ar = t5809_g("P:bool")
    t7056_ar = ASSUME(t7055_ar)
    t7057_ar = t5809_g("P ==> t")
    t7058_ar = ASSUME(t7057_ar)
    l7059_th3 = (((t6613_g))(t7058_ar))(t7056_ar)
    t7060_ar = t5809_g("Q ==> t")
    t7061_ar = (((t6650_g))(t7060_ar))(l7059_th3)
    t7062_ar = t5809_g("P ==> t")
    t7063_ar = (((t6650_g))(t7062_ar))(t7061_ar)
    t7064_ar = t5809_g("t:bool")
    l7065_th4 = (((t6899_g))(t7064_ar))(t7063_ar)
    t7066_ar = t5870_g(l7054_th2)
    l7067_pth = EQ_MP(t7066_ar, l7065_th4)
    (t7068_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7068_a
        return (t7069_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7069_a
            t7070_tryr = nothing
            try
                t7072_tp = concl(t7068_a)
                t7073_c = (t7072_tp, l7045_P)
                t7074_ar = PCons(t7073_c, PCons((t7069_a, l7046_Q), NIL))
                t7075_ar = INST(t7074_ar, l7067_pth)
                t7076_ar = DEDUCT_ANTISYM_RULE(t7068_a, t7075_ar)
                t7070_tryr = EQ_MP(t7076_ar, t7068_a)
            catch t7077_exn
                if !(t7077_exn isa MLException); rethrow(); end
                t7071_tryd = false
                if !t7071_tryd
                    if ((t7077_exn) isa HolError)
                        t7070_tryr = ml_failwith("DISJ1")
                        t7071_tryd = true
                    end
                end
                if !t7071_tryd; rethrow(); end
            end
    return t7070_tryr
end
end
end
# source bool.ml:390:215024
const t7078_g = let
    l7079_P = t5809_g("P:bool")
    l7080_Q = t5809_g("Q:bool")
    t7081_ar = t5809_g("P:bool")
    t7082_ar = t5860_g(t7039_g, t7081_ar)
    t7083_ar = ((t5977_g))(t5839_g)
    l7084_th1 = t6333_g(t7083_ar, t7082_ar)
    t7085_ar = t5809_g("Q:bool")
    t7086_ar = t5860_g(l7084_th1, t7085_ar)
    t7087_ar = ((t5977_g))(t5839_g)
    l7088_th2 = t6333_g(t7087_ar, t7086_ar)
    t7089_ar = t5809_g("Q:bool")
    t7090_ar = ASSUME(t7089_ar)
    t7091_ar = t5809_g("Q ==> t")
    t7092_ar = ASSUME(t7091_ar)
    l7093_th3 = (((t6613_g))(t7092_ar))(t7090_ar)
    t7094_ar = t5809_g("Q ==> t")
    t7095_ar = (((t6650_g))(t7094_ar))(l7093_th3)
    t7096_ar = t5809_g("P ==> t")
    t7097_ar = (((t6650_g))(t7096_ar))(t7095_ar)
    t7098_ar = t5809_g("t:bool")
    l7099_th4 = (((t6899_g))(t7098_ar))(t7097_ar)
    t7100_ar = t5870_g(l7088_th2)
    l7101_pth = EQ_MP(t7100_ar, l7099_th4)
    (t7102_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7102_a
        return (t7103_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7103_a
            t7104_tryr = nothing
            try
                t7106_tp = concl(t7103_a)
                t7107_c = (t7106_tp, l7080_Q)
                t7108_c = PCons(t7107_c, NIL)
                t7109_ar = PCons((t7102_a, l7079_P), t7108_c)
                t7110_ar = INST(t7109_ar, l7101_pth)
                t7111_ar = DEDUCT_ANTISYM_RULE(t7103_a, t7110_ar)
                t7104_tryr = EQ_MP(t7111_ar, t7103_a)
            catch t7112_exn
                if !(t7112_exn isa MLException); rethrow(); end
                t7105_tryd = false
                if !t7105_tryd
                    if ((t7112_exn) isa HolError)
                        t7104_tryr = ml_failwith("DISJ2")
                        t7105_tryd = true
                    end
                end
                if !t7105_tryd; rethrow(); end
            end
    return t7104_tryr
end
end
end
# source bool.ml:402:215515
const t7113_g = let
    l7114_P = t5809_g("P:bool")
    l7115_Q = t5809_g("Q:bool")
    l7116_R = t5809_g("R:bool")
    t7117_ar = t5809_g("P:bool")
    t7118_ar = t5860_g(t7039_g, t7117_ar)
    t7119_ar = ((t5977_g))(t5839_g)
    l7120_th1 = t6333_g(t7119_ar, t7118_ar)
    t7121_ar = t5809_g("Q:bool")
    t7122_ar = t5860_g(l7120_th1, t7121_ar)
    t7123_ar = ((t5977_g))(t5839_g)
    l7124_th2 = t6333_g(t7123_ar, t7122_ar)
    t7125_ar = t5809_g("P \\/ Q")
    t7126_ar = ASSUME(t7125_ar)
    t7127_ar = EQ_MP(l7124_th2, t7126_ar)
    t7128_ar = t5809_g("R:bool")
    l7129_th3 = (((t6794_g))(t7128_ar))(t7127_ar)
    t7130_ar = t6678_g(l7129_th3)
    l7131_pth = t6678_g(t7130_ar)
    (t7132_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7132_a
        return (t7133_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7133_a
            return (t7134_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7134_a
                t7135_tryr = nothing
                try
                    l7137_c1 = concl(t7133_a)
                    l7138_c2 = concl(t7134_a)
                    t7139_ar = aconv(l7137_c1, l7138_c2)
                    t7140_ifr = nothing
                    if (ml_not(t7139_ar))
                        t7140_ifr = ml_failwith("DISJ_CASES")
                    else
                        t7141_ar = concl(t7132_a)
                        t7142_lv = ((t2151_g))(t7141_ar)
                        l7143_l = getfield((t7142_lv), 1)
                        l7144_r = getfield((t7142_lv), 2)
                        l7145_th = INST(PCons((l7143_l, l7114_P), PCons((l7144_r, l7115_Q), PCons((l7137_c1, l7116_R), NIL))), l7131_pth)
                        t7146_ar = DEDUCT_ANTISYM_RULE(t7132_a, l7145_th)
                        t7147_ar = EQ_MP(t7146_ar, t7132_a)
                        t7148_ar = (((t6650_g))(l7143_l))(t7133_a)
                        t7149_ar = t6468_g(t7148_ar, t7147_ar)
                        t7150_ar = (((t6650_g))(l7144_r))(t7134_a)
                        t7140_ifr = t6468_g(t7150_ar, t7149_ar)
                    end
                    t7135_tryr = t7140_ifr
                catch t7151_exn
                    if !(t7151_exn isa MLException); rethrow(); end
                    t7136_tryd = false
                    if !t7136_tryd
                        if ((t7151_exn) isa HolError)
                            t7135_tryr = ml_failwith("DISJ_CASES")
                            t7136_tryd = true
                        end
                    end
                    if !t7136_tryd; rethrow(); end
                end
    return t7135_tryr
end
end
end
end
# source bool.ml:418:216212
function t7152_g(t7153_a, t7154_a)
    Base.Experimental.@force_compile
    @nospecialize t7153_a
    @nospecialize t7154_a
    t7155_ar = hyp(t7154_a)
    t7156_tp = t325_g(t7155_ar)
    t7157_ar = hyp(t7153_a)
    t7158_tp = t325_g(t7157_ar)
    t7159_ar = (t7158_tp, t7156_tp)
    t7160_ar = ((t7041_g))(t7159_ar)
    t7161_ar = ASSUME(t7160_ar)
    return ((((t7113_g))(t7161_ar))(t7153_a))(t7154_a)
end
function t7152_g(t7162_a)
    Base.Experimental.@force_compile
    @nospecialize t7162_a
    return (t7163_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7163_a
        return t7152_g(t7162_a, t7163_a)
end
end
# source bool.ml:425:216552
const t7164_g = let
    t7165_ar = t5809_g("F = !p:bool. p")
    new_basic_definition(t7165_ar)
end
# source bool.ml:428:216606
const t7166_g = let
    t7167_ar = t5809_g("(~) = \\p. p ==> F")
    new_basic_definition(t7167_ar)
end
# source bool.ml:431:216665
const t7168_g = let
    l7169_neg_tm = t5809_g("(~)")
    (t7170_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7170_a
        t7171_tryr = nothing
        try
            t7171_tryr = mk_comb((l7169_neg_tm, t7170_a))
        catch t7173_exn
            if !(t7173_exn isa MLException); rethrow(); end
            t7172_tryd = false
            if !t7172_tryd
                if ((t7173_exn) isa HolError)
                    t7171_tryr = ml_failwith("mk_neg")
                    t7172_tryd = true
                end
            end
            if !t7172_tryd; rethrow(); end
        end
    return t7171_tryr
end
end
# source bool.ml:436:216788
const t7174_g = let
    l7175_P = t5809_g("P:bool")
    t7176_ar = t5860_g(t7166_g, l7175_P)
    t7177_ar = ((t5977_g))(t5839_g)
    l7178_pth = t6333_g(t7177_ar, t7176_ar)
    (t7179_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7179_a
        t7180_tryr = nothing
        try
            t7182_ar = concl(t7179_a)
            t7183_tp = rand(t7182_ar)
            t7184_c = (t7183_tp, l7175_P)
            t7185_ar = PCons(t7184_c, NIL)
            t7186_ar = INST(t7185_ar, l7178_pth)
            t7180_tryr = EQ_MP(t7186_ar, t7179_a)
        catch t7187_exn
            if !(t7187_exn isa MLException); rethrow(); end
            t7181_tryd = false
            if !t7181_tryd
                if ((t7187_exn) isa HolError)
                    t7180_tryr = ml_failwith("NOT_ELIM")
                    t7181_tryd = true
                end
            end
            if !t7181_tryd; rethrow(); end
        end
    return t7180_tryr
end
end
# source bool.ml:443:216994
const t7188_g = let
    l7189_P = t5809_g("P:bool")
    t7190_ar = t5860_g(t7166_g, l7189_P)
    t7191_ar = ((t5977_g))(t5839_g)
    t7192_ar = t6333_g(t7191_ar, t7190_ar)
    l7193_pth = t5870_g(t7192_ar)
    (t7194_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7194_a
        t7195_tryr = nothing
        try
            t7197_ar = concl(t7194_a)
            t7198_ar = rator(t7197_ar)
            t7199_tp = rand(t7198_ar)
            t7200_c = (t7199_tp, l7189_P)
            t7201_ar = PCons(t7200_c, NIL)
            t7202_ar = INST(t7201_ar, l7193_pth)
            t7195_tryr = EQ_MP(t7202_ar, t7194_a)
        catch t7203_exn
            if !(t7203_exn isa MLException); rethrow(); end
            t7196_tryd = false
            if !t7196_tryd
                if ((t7203_exn) isa HolError)
                    t7195_tryr = ml_failwith("NOT_INTRO")
                    t7196_tryd = true
                end
            end
            if !t7196_tryd; rethrow(); end
        end
    return t7195_tryr
end
end
# source bool.ml:450:217214
const t7204_g = let
    l7205_P = t5809_g("P:bool")
    t7206_ar = t5809_g("~ P")
    t7207_ar = ASSUME(t7206_ar)
    l7208_th1 = ((t7174_g))(t7207_ar)
    t7209_ar = t5809_g("F")
    t7210_ar = ASSUME(t7209_ar)
    t7211_ar = EQ_MP(t7164_g, t7210_ar)
    t7212_ar = (((t6794_g))(l7205_P))(t7211_ar)
    t7213_ar = t5809_g("F")
    l7214_th2 = (((t6650_g))(t7213_ar))(t7212_ar)
    t7215_ar = (((t6692_g))(l7208_th1))(l7214_th2)
    l7216_pth = t6670_g(t7215_ar)
    (t7217_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7217_a
        t7218_tryr = nothing
        try
            t7220_ar = concl(t7217_a)
            t7221_tp = rand(t7220_ar)
            t7222_c = (t7221_tp, l7205_P)
            t7223_ar = PCons(t7222_c, NIL)
            t7224_ar = INST(t7223_ar, l7216_pth)
            t7218_tryr = (((t6613_g))(t7224_ar))(t7217_a)
        catch t7225_exn
            if !(t7225_exn isa MLException); rethrow(); end
            t7219_tryd = false
            if !t7219_tryd
                if ((t7225_exn) isa HolError)
                    t7218_tryr = ml_failwith("EQF_INTRO")
                    t7219_tryd = true
                end
            end
            if !t7219_tryd; rethrow(); end
        end
    return t7218_tryr
end
end
# source bool.ml:460:217511
const t7226_g = let
    l7227_P = t5809_g("P:bool")
    t7228_ar = t5809_g("P:bool")
    t7229_ar = ASSUME(t7228_ar)
    t7230_ar = t5809_g("P = F")
    t7231_ar = ASSUME(t7230_ar)
    l7232_th1 = EQ_MP(t7231_ar, t7229_ar)
    t7233_ar = (((t6650_g))(l7227_P))(l7232_th1)
    t7234_ar = ((t7188_g))(t7233_ar)
    l7235_pth = t6670_g(t7234_ar)
    (t7236_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7236_a
        t7237_tryr = nothing
        try
            t7239_ar = concl(t7236_a)
            t7240_ar = rator(t7239_ar)
            t7241_tp = rand(t7240_ar)
            t7242_c = (t7241_tp, l7227_P)
            t7243_ar = PCons(t7242_c, NIL)
            t7244_ar = INST(t7243_ar, l7235_pth)
            t7237_tryr = (((t6613_g))(t7244_ar))(t7236_a)
        catch t7245_exn
            if !(t7245_exn isa MLException); rethrow(); end
            t7238_tryd = false
            if !t7238_tryd
                if ((t7245_exn) isa HolError)
                    t7237_tryr = ml_failwith("EQF_ELIM")
                    t7238_tryd = true
                end
            end
            if !t7238_tryd; rethrow(); end
        end
    return t7237_tryr
end
end
# source bool.ml:469:217769
const t7246_g = let
    l7247_P = t5809_g("P:bool")
    l7248_f_tm = t5809_g("F")
    t7249_ar = t5809_g("F")
    t7250_ar = ASSUME(t7249_ar)
    t7251_ar = EQ_MP(t7164_g, t7250_ar)
    l7252_pth = (((t6794_g))(l7247_P))(t7251_ar)
    (t7253_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7253_a
        return (t7254_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7254_a
            t7255_ar = concl(t7254_a)
            t7256_ifr = nothing
            if (ml_neq(t7255_ar, l7248_f_tm))
                t7256_ifr = ml_failwith("CONTR")
            else
                t7257_ar = INST(PCons((t7253_a, l7247_P), NIL), l7252_pth)
                t7258_ar = DEDUCT_ANTISYM_RULE(t7254_a, t7257_ar)
                t7256_ifr = EQ_MP(t7258_ar, t7254_a)
            end
    return t7256_ifr
end
end
end
# source bool.ml:480:218233
const t7259_g = let
    t7260_ar = t5809_g("(?!) = \\P:A->bool. ((?) P) /\\ (!x y. P x /\\ P y ==> x = y)")
    new_basic_definition(t7260_ar)
end
# source bool.ml:483:218343
const t7261_g = let
    t2094_g("?!")
end
# source bool.ml:485:218378
const t7262_g = let
    l7263_P = t5809_g("P:A->bool")
    t7264_ar = t5860_g(t7259_g, l7263_P)
    t7265_ar = ((t5977_g))(t5839_g)
    l7266_th1 = t6333_g(t7265_ar, t7264_ar)
    t7267_ar = ((t6735_g))(l7266_th1)
    t7268_ar = ml_fst(t7267_ar)
    l7269_th2 = t6678_g(t7268_ar)
    t7270_ar = ((t6550_g))(l7269_th2)
    l7271_pth = t6670_g(t7270_ar)
    (t7272_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t7272_a
        t7273_tryr = nothing
        try
            t7275_ar = concl(t7272_a)
            l7276_abs = rand(t7275_ar)
            t7277_ar = t1806_g(l7276_abs)
            t7278_ar = dest_var(t7277_ar)
            l7279_ty = ml_snd(t7278_ar)
            t7280_ar = ((((t6453_g))(PCons((l7279_ty, aty), NIL)))(PCons((l7276_abs, l7263_P), NIL)))(l7271_pth)
            t7273_tryr = (((t6613_g))(t7280_ar))(t7272_a)
        catch t7281_exn
            if !(t7281_exn isa MLException); rethrow(); end
            t7274_tryd = false
            if !t7274_tryd
                if ((t7281_exn) isa HolError)
                    t7273_tryr = ml_failwith("EXISTENCE")
                    t7274_tryd = true
                end
            end
            if !t7274_tryd; rethrow(); end
        end
    return t7273_tryr
end
end
# source bool.ml:502:219094
function t7282_g(t7283_a)
    Base.Experimental.@force_compile
    @nospecialize t7283_a
    t7284_disc = t878_g(t2838_g, PCons("forall", PCons("exists", PCons("existsunique", NIL))))
    t7285_tp = t5809_g("T")
    t7286_ar = ("true", t7285_tp)
    t7287_disc = t4096_g(t7286_ar)
    t7288_tp = t5809_g("F")
    t7289_ar = ("false", t7288_tp)
    t7290_disc = t4096_g(t7289_ar)
    t7291_tp = t5809_g("(!):(A->bool)->bool")
    t7292_ar = ("forall", t7291_tp)
    t7293_disc = t4096_g(t7292_ar)
    t7294_tp = t5809_g("(?):(A->bool)->bool")
    t7295_ar = ("exists", t7294_tp)
    t7296_disc = t4096_g(t7295_ar)
    t7297_tp = t5809_g("(?!):(A->bool)->bool")
    t7298_ar = ("existsunique", t7297_tp)
    return t4096_g(t7298_ar)
end
# source bool.ml:510:219427
function t7299_g(t7300_a)
    Base.Experimental.@force_compile
    @nospecialize t7300_a
    t7301_disc = t878_g(t2837_g, PCons("forall", PCons("exists", PCons("existsunique", NIL))))
    return t878_g(t4079_g, PCons("true", PCons("false", PCons("forall", PCons("exists", PCons("existsunique", NIL))))))
end
# source bool.ml:515:219612
const t7302_evalres = let
    t7303_d = t7282_g(nothing)
    nothing
end
# source bool.ml:517:219656
