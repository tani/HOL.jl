# Generated from HOL Light source `firstorder.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source firstorder.ml:13:491555
const t17462_g = let
    ml_ref(false)
end
# source firstorder.ml:19:491877
function t17463_g(t17464_a, t17465_a, t17466_a)
    Base.Experimental.@force_compile
    @nospecialize t17464_a
    @nospecialize t17465_a
    @nospecialize t17466_a
    t17467_ar = ((t17464_a))(t17466_a)
    return ((t17465_a))(t17467_ar)
end
function t17463_g(t17468_a)
    Base.Experimental.@force_compile
    @nospecialize t17468_a
    return (t17469_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17469_a
        return (t17470_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17470_a
        return t17463_g(t17468_a, t17469_a, t17470_a)
end
end
end
function t17471_g(t17472_a, t17473_a, t17474_a)
    Base.Experimental.@force_compile
    @nospecialize t17472_a
    @nospecialize t17473_a
    @nospecialize t17474_a
    t17475_ar = ((t17473_a))(t17474_a)
    return ((t17472_a))(t17475_ar)
end
function t17471_g(t17476_a)
    Base.Experimental.@force_compile
    @nospecialize t17476_a
    return (t17477_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17477_a
        return (t17478_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17478_a
        return t17471_g(t17476_a, t17477_a, t17478_a)
end
end
end
function t17479_g(t17480_a, t17481_a)
    Base.Experimental.@force_compile
    @nospecialize t17480_a
    @nospecialize t17481_a
    return t17480_a
end
function t17479_g(t17482_a)
    Base.Experimental.@force_compile
    @nospecialize t17482_a
    return (t17483_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17483_a
        return t17479_g(t17482_a, t17483_a)
end
end
function t17484_g(t17485_a, t17486_a)
    Base.Experimental.@force_compile
    @nospecialize t17485_a
    @nospecialize t17486_a
    t17487_scrut = t17485_a
    t17488_m = nothing
    t17489_md = false
    if !t17489_md
        if ((t17487_scrut) === nothing)
            t17488_m = nothing
            t17489_md = true
        end
    end
    if !t17489_md
        l17490_y = nothing
        if ((t17487_scrut) isa Some)
            l17490_y = getfield((t17487_scrut), :value)
            t17488_m = ((t17486_a))(l17490_y)
            t17489_md = true
        end
    end
    if !t17489_md
        throw(Match_failure("firstorder.ml", 27, 18))
    end
    return t17488_m
end
function t17484_g(t17491_a)
    Base.Experimental.@force_compile
    @nospecialize t17491_a
    return (t17492_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17492_a
        return t17484_g(t17491_a, t17492_a)
end
end
function t17493_g(t17494_a, t17495_a)
    Base.Experimental.@force_compile
    @nospecialize t17494_a
    @nospecialize t17495_a
    l17496_x = getfield((t17495_a), 1)
    l17497_y = getfield((t17495_a), 2)
    t17498_tp = ((t17494_a))(l17497_y)
    t17499_tp = ((t17494_a))(l17496_x)
    return (t17499_tp, t17498_tp)
end
function t17493_g(t17500_a)
    Base.Experimental.@force_compile
    @nospecialize t17500_a
    return (t17501_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17501_a
        return t17493_g(t17500_a, t17501_a)
end
end
function t17502_g(t17503_a, t17504_a)
    Base.Experimental.@force_compile
    @nospecialize t17503_a
    @nospecialize t17504_a
    return PCons(t17503_a, t17504_a)
end
function t17502_g(t17505_a)
    Base.Experimental.@force_compile
    @nospecialize t17505_a
    return (t17506_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17506_a
        return t17502_g(t17505_a, t17506_a)
end
end
function t17507_g(t17508_a)
    Base.Experimental.@force_compile
    @nospecialize t17508_a
    t17509_cell = MLRef(nothing)
    t17509_cell[] = (t17510_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17510_a
        return (t17511_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17511_a
            t17512_m = nothing
            t17513_md = false
            if !t17513_md
                l17515_x = nothing
                l17514_xs = nothing
                if ((t17511_a) isa PCons)
                    l17515_x = getfield((t17511_a), :head)
                    l17514_xs = getfield((t17511_a), :tail)
                    t17516_c = (((t17509_cell[]))(PCons(l17515_x, t17510_a)))(l17514_xs)
                    t17512_m = PCons((l17515_x, (t17510_a, l17514_xs)), t17516_c)
                    t17513_md = true
                end
            end
            if !t17513_md
                if ((t17511_a) isa PNil)
                    t17512_m = NIL
                    t17513_md = true
                end
            end
            if !t17513_md
                throw(Match_failure("_none_", 1, -1))
            end
    return t17512_m
end
end
    return (((t17509_cell[]))(NIL))(t17508_a)
end
function t17517_g(t17518_a)
    Base.Experimental.@force_compile
    @nospecialize t17518_a
    t17519_cell = MLRef(nothing)
    t17519_cell[] = (t17520_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17520_a
        return (t17521_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17521_a
            return (t17522_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17522_a
                t17523_m = nothing
                t17524_md = false
                if !t17524_md
                    l17526_x = nothing
                    l17525_xs = nothing
                    if ((t17522_a) isa PCons)
                        l17526_x = getfield((t17522_a), :head)
                        l17525_xs = getfield((t17522_a), :tail)
                        if (ml_gt(t17521_a, 0))
                            t17527_ar = ml_isub(t17521_a, 1)
                            t17523_m = ((((t17519_cell[]))(PCons(l17526_x, t17520_a)))(t17527_ar))(l17525_xs)
                            t17524_md = true
                        end
                    end
                end
                if !t17524_md
                    l17529_x = nothing
                    l17528_xs = nothing
                    if ((t17522_a) isa PCons)
                        l17529_x = getfield((t17522_a), :head)
                        l17528_xs = getfield((t17522_a), :tail)
                        if (ml_eq(t17521_a, 0))
                            t17530_tp = ml_list_rev(t17520_a)
                            t17531_tp = (t17530_tp, l17528_xs)
                            t17523_m = (l17529_x, t17531_tp)
                            t17524_md = true
                        end
                    end
                end
                if !t17524_md
                    t17523_m = ml_failwith("nth_rest")
                    t17524_md = true
                end
                if !t17524_md
                    throw(Match_failure("_none_", 1, -1))
                end
    return t17523_m
end
end
end
    return (((t17519_cell[]))(NIL))(t17518_a)
end
function t17532_g(t17533_a, t17534_a, t17535_a)
    Base.Experimental.@force_compile
    @nospecialize t17533_a
    @nospecialize t17534_a
    @nospecialize t17535_a
    t17536_cell = MLRef(nothing)
    t17536_cell[] = (t17537_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17537_a
        return (t17538_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17538_a
            t17539_m = nothing
            t17540_md = false
            if !t17540_md
                l17541_xs = nothing
                if (ml_equal((getfield((t17538_a), 1)), 0))
                    l17541_xs = getfield((t17538_a), 2)
                    t17539_m = ml_list_rev_append(t17537_a, PCons(t17534_a, l17541_xs))
                    t17540_md = true
                end
            end
            if !t17540_md
                l17542_n = nothing
                if ((getfield((t17538_a), 2)) isa PNil)
                    l17542_n = getfield((t17538_a), 1)
                    t17539_m = ml_failwith("insert_at")
                    t17540_md = true
                end
            end
            if !t17540_md
                l17543_n = nothing
                l17545_x = nothing
                l17544_xs = nothing
                if ((getfield((t17538_a), 2)) isa PCons)
                    l17543_n = getfield((t17538_a), 1)
                    l17545_x = getfield((getfield((t17538_a), 2)), :head)
                    l17544_xs = getfield((getfield((t17538_a), 2)), :tail)
                    t17546_tp = ml_isub(l17543_n, 1)
                    t17547_ar = (t17546_tp, l17544_xs)
                    t17539_m = (((t17536_cell[]))(PCons(l17545_x, t17537_a)))(t17547_ar)
                    t17540_md = true
                end
            end
            if !t17540_md
                throw(Match_failure("_none_", 1, -1))
            end
    return t17539_m
end
end
    return (((t17536_cell[]))(NIL))((t17533_a, t17535_a))
end
function t17532_g(t17548_a)
    Base.Experimental.@force_compile
    @nospecialize t17548_a
    return (t17549_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17549_a
        return (t17550_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17550_a
        return t17532_g(t17548_a, t17549_a, t17550_a)
end
end
end
function t17551_g(t17552_a)
    Base.Experimental.@force_compile
    @nospecialize t17552_a
    t17553_cell = MLRef(nothing)
    t17553_cell[] = (t17554_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17554_a
        return (t17555_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17555_a
            return (t17556_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17556_a
                t17557_m = nothing
                t17558_md = false
                if !t17558_md
                    if ((t17556_a) isa PNil)
                        if (ml_gt(t17555_a, 0))
                            t17557_m = ml_failwith("take_drop")
                            t17558_md = true
                        end
                    end
                end
                if !t17558_md
                    l17560_x = nothing
                    l17559_xs = nothing
                    if ((t17556_a) isa PCons)
                        l17560_x = getfield((t17556_a), :head)
                        l17559_xs = getfield((t17556_a), :tail)
                        if (ml_gt(t17555_a, 0))
                            t17561_ar = ml_isub(t17555_a, 1)
                            t17557_m = ((((t17553_cell[]))(PCons(l17560_x, t17554_a)))(t17561_ar))(l17559_xs)
                            t17558_md = true
                        end
                    end
                end
                if !t17558_md
                    l17562_xs = t17556_a
                    t17563_tp = ml_list_rev(t17554_a)
                    t17557_m = (t17563_tp, l17562_xs)
                    t17558_md = true
                end
                if !t17558_md
                    throw(Match_failure("_none_", 1, -1))
                end
    return t17557_m
end
end
end
    return (((t17553_cell[]))(NIL))(t17552_a)
end
function t17564_g(t17565_a, t17566_a)
    Base.Experimental.@force_compile
    @nospecialize t17565_a
    @nospecialize t17566_a
    t17567_ar = (((t17551_g))(t17565_a))(t17566_a)
    return ml_fst(t17567_ar)
end
function t17564_g(t17568_a)
    Base.Experimental.@force_compile
    @nospecialize t17568_a
    return (t17569_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17569_a
        return t17564_g(t17568_a, t17569_a)
end
end
function t17570_g(t17571_a, t17572_a)
    Base.Experimental.@force_compile
    @nospecialize t17571_a
    @nospecialize t17572_a
    t17573_cell = MLRef(nothing)
    t17573_cell[] = (t17574_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17574_a
        return (t17575_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17575_a
            t17576_m = nothing
            t17577_md = false
            if !t17577_md
                if ((t17575_a) isa PNil)
                    t17576_m = ml_raise(Not_found())
                    t17577_md = true
                end
            end
            if !t17577_md
                l17579_h = nothing
                l17578_t = nothing
                if ((t17575_a) isa PCons)
                    l17579_h = getfield((t17575_a), :head)
                    l17578_t = getfield((t17575_a), :tail)
                    t17580_ifr = nothing
                    if ((((t17571_a))(t17574_a))(l17579_h))
                        t17580_ifr = (t17574_a, l17579_h)
                    else
                        t17581_ar = ml_iadd(t17574_a, 1)
                        t17580_ifr = (((t17573_cell[]))(t17581_ar))(l17578_t)
                    end
                    t17576_m = t17580_ifr
                    t17577_md = true
                end
            end
            if !t17577_md
                throw(Match_failure("_none_", 1, -1))
            end
    return t17576_m
end
end
    return (((t17573_cell[]))(0))(t17572_a)
end
function t17570_g(t17582_a)
    Base.Experimental.@force_compile
    @nospecialize t17582_a
    return (t17583_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17583_a
        return t17570_g(t17582_a, t17583_a)
end
end
function t17584_g(t17585_a, t17586_a)
    Base.Experimental.@force_compile
    @nospecialize t17585_a
    @nospecialize t17586_a
    t17587_ar = ml_list_map(t17585_a, t17586_a)
    return ml_list_concat(t17587_ar)
end
function t17584_g(t17588_a)
    Base.Experimental.@force_compile
    @nospecialize t17588_a
    return (t17589_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17589_a
        return t17584_g(t17588_a, t17589_a)
end
end
const t17590_g = let
    (((ml_curried(ml_list_fold_left, 3)))(ml_curried(ml_fadd, 2)))(0.0)
end
function t17591_g(t17592_a)
    Base.Experimental.@force_compile
    @nospecialize t17592_a
    t17593_m = nothing
    t17594_md = false
    if !t17594_md
        if ((t17592_a) isa PNil)
            t17593_m = ml_failwith("last")
            t17594_md = true
        end
    end
    if !t17594_md
        l17595_h = nothing
        if (((t17592_a) isa PCons) && ((getfield((t17592_a), :tail)) isa PNil))
            l17595_h = getfield((t17592_a), :head)
            t17593_m = l17595_h
            t17594_md = true
        end
    end
    if !t17594_md
        l17597_h = nothing
        l17596_t = nothing
        if ((t17592_a) isa PCons)
            l17597_h = getfield((t17592_a), :head)
            l17596_t = getfield((t17592_a), :tail)
            t17593_m = t17591_g(l17596_t)
            t17594_md = true
        end
    end
    if !t17594_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t17593_m
end
function t17598_g(t17599_a, t17600_a)
    Base.Experimental.@force_compile
    @nospecialize t17599_a
    @nospecialize t17600_a
    t17601_scrut = t17599_a
    t17602_m = nothing
    t17603_md = false
    if !t17603_md
        if ((t17601_scrut) isa PNil)
            t17602_m = t17600_a
            t17603_md = true
        end
    end
    if !t17603_md
        l17605_h = nothing
        l17604_t = nothing
        if ((t17601_scrut) isa PCons)
            l17605_h = getfield((t17601_scrut), :head)
            l17604_t = getfield((t17601_scrut), :tail)
            t17606_ifr = nothing
            if (ml_list_mem(l17605_h, t17600_a))
                t17606_ifr = t17598_g(l17604_t, t17600_a)
            else
                t17607_c = t17598_g(l17604_t, t17600_a)
                t17606_ifr = PCons(l17605_h, t17607_c)
            end
            t17602_m = t17606_ifr
            t17603_md = true
        end
    end
    if !t17603_md
        throw(Match_failure("firstorder.ml", 93, 21))
    end
    return t17602_m
end
function t17598_g(t17608_a)
    Base.Experimental.@force_compile
    @nospecialize t17608_a
    return (t17609_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17609_a
        return t17598_g(t17608_a, t17609_a)
end
end
function t17610_g(t17611_a, t17612_a)
    Base.Experimental.@force_compile
    @nospecialize t17611_a
    @nospecialize t17612_a
    t17613_scrut = t17611_a
    t17614_m = nothing
    t17615_md = false
    if !t17615_md
        if ((t17613_scrut) isa PNil)
            t17614_m = t17612_a
            t17615_md = true
        end
    end
    if !t17615_md
        l17617_h = nothing
        l17616_t = nothing
        if ((t17613_scrut) isa PCons)
            l17617_h = getfield((t17613_scrut), :head)
            l17616_t = getfield((t17613_scrut), :tail)
            t17618_ifr = nothing
            if (ml_list_mem(l17617_h, t17612_a))
                t17618_ifr = t17598_g(l17616_t, t17612_a)
            else
                t17618_ifr = t17610_g(l17616_t, PCons(l17617_h, t17612_a))
            end
            t17614_m = t17618_ifr
            t17615_md = true
        end
    end
    if !t17615_md
        throw(Match_failure("firstorder.ml", 98, 21))
    end
    return t17614_m
end
function t17610_g(t17619_a)
    Base.Experimental.@force_compile
    @nospecialize t17619_a
    return (t17620_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17620_a
        return t17610_g(t17619_a, t17620_a)
end
end
function t17621_g(t17622_a, t17623_a)
    Base.Experimental.@force_compile
    @nospecialize t17622_a
    @nospecialize t17623_a
    t17624_m = nothing
    t17625_md = false
    if !t17625_md
        l17626_x = nothing
        if (((t17623_a) isa PCons) && ((getfield((t17623_a), :tail)) isa PNil))
            l17626_x = getfield((t17623_a), :head)
            t17624_m = l17626_x
            t17625_md = true
        end
    end
    if !t17625_md
        l17628_x = nothing
        l17627_xs = nothing
        if ((t17623_a) isa PCons)
            l17628_x = getfield((t17623_a), :head)
            l17627_xs = getfield((t17623_a), :tail)
            t17629_ar = t17621_g(t17622_a, l17627_xs)
            t17624_m = (((t17622_a))(l17628_x))(t17629_ar)
            t17625_md = true
        end
    end
    if !t17625_md
        if ((t17623_a) isa PNil)
            t17624_m = ml_failwith("fold_right1")
            t17625_md = true
        end
    end
    if !t17625_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t17624_m
end
function t17621_g(t17630_a)
    Base.Experimental.@force_compile
    @nospecialize t17630_a
    return (t17631_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17631_a
        return t17621_g(t17630_a, t17631_a)
end
end
function t17632_g(t17633_a, t17634_a)
    Base.Experimental.@force_compile
    @nospecialize t17633_a
    @nospecialize t17634_a
    return (((ml_curried(ml_list_fold_left, 3)))((t17635_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17635_a
        l17636_acc = getfield((t17635_a), 1)
        l17637_ys = getfield((t17635_a), 2)
        return (t17638_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17638_a
            t17639_lv = (((t17633_a))(l17636_acc))(t17638_a)
            l17640_acc_ = getfield((t17639_lv), 1)
            l17641_y = getfield((t17639_lv), 2)
    return (l17640_acc_, PCons(l17641_y, l17637_ys))
end
end))((t17634_a, NIL))
end
function t17632_g(t17642_a)
    Base.Experimental.@force_compile
    @nospecialize t17642_a
    return (t17643_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17643_a
        return t17632_g(t17642_a, t17643_a)
end
end
function t17644_g(t17645_a, t17646_a, t17647_a)
    Base.Experimental.@force_compile
    @nospecialize t17645_a
    @nospecialize t17646_a
    @nospecialize t17647_a
    return ml_list_fold_right((t17648_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17648_a
        return (t17649_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17649_a
            l17650_acc = getfield((t17649_a), 1)
            l17651_ys = getfield((t17649_a), 2)
            t17652_lv = (((t17645_a))(l17650_acc))(t17648_a)
            l17653_acc_ = getfield((t17652_lv), 1)
            l17654_y = getfield((t17652_lv), 2)
    return (l17653_acc_, PCons(l17654_y, l17651_ys))
end
end, t17647_a, (t17646_a, NIL))
end
function t17644_g(t17655_a)
    Base.Experimental.@force_compile
    @nospecialize t17655_a
    return (t17656_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17656_a
        return (t17657_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17657_a
        return t17644_g(t17655_a, t17656_a, t17657_a)
end
end
end
function t17658_g(t17659_a, t17660_a, t17661_a)
    Base.Experimental.@force_compile
    @nospecialize t17659_a
    @nospecialize t17660_a
    @nospecialize t17661_a
    t17662_lv = ((((t17632_g))(t17659_a))(t17660_a))(t17661_a)
    l17663_sf = getfield((t17662_lv), 1)
    l17664_rev = getfield((t17662_lv), 2)
    t17665_tp = ml_list_rev(l17664_rev)
    return (l17663_sf, t17665_tp)
end
function t17658_g(t17666_a)
    Base.Experimental.@force_compile
    @nospecialize t17666_a
    return (t17667_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17667_a
        return (t17668_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17668_a
        return t17658_g(t17666_a, t17667_a, t17668_a)
end
end
end
function t17669_g(t17670_a, t17671_a)
    Base.Experimental.@force_compile
    @nospecialize t17670_a
    @nospecialize t17671_a
    t17672_m = nothing
    t17673_md = false
    if !t17673_md
        if ((t17671_a) isa PNil)
            t17672_m = NIL
            t17673_md = true
        end
    end
    if !t17673_md
        l17675_x = nothing
        l17674_xs = nothing
        if ((t17671_a) isa PCons)
            l17675_x = getfield((t17671_a), :head)
            l17674_xs = getfield((t17671_a), :tail)
            t17676_scrut = ((t17670_a))(l17675_x)
            t17677_m = nothing
            t17678_md = false
            if !t17678_md
                if ((t17676_scrut) === nothing)
                    t17677_m = t17669_g(t17670_a, l17674_xs)
                    t17678_md = true
                end
            end
            if !t17678_md
                l17679_y = nothing
                if ((t17676_scrut) isa Some)
                    l17679_y = getfield((t17676_scrut), :value)
                    t17680_c = t17669_g(t17670_a, l17674_xs)
                    t17677_m = PCons(l17679_y, t17680_c)
                    t17678_md = true
                end
            end
            if !t17678_md
                throw(Match_failure("firstorder.ml", 117, 15))
            end
            t17672_m = t17677_m
            t17673_md = true
        end
    end
    if !t17673_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t17672_m
end
function t17669_g(t17681_a)
    Base.Experimental.@force_compile
    @nospecialize t17681_a
    return (t17682_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17682_a
        return t17669_g(t17681_a, t17682_a)
end
end
function t17683_g(t17684_a, t17685_a)
    Base.Experimental.@force_compile
    @nospecialize t17684_a
    @nospecialize t17685_a
    t17686_cell = MLRef(nothing)
    t17686_cell[] = (t17687_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17687_a
        return (t17688_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17688_a
            t17689_m = nothing
            t17690_md = false
            if !t17690_md
                if ((t17688_a) isa PNil)
                    t17689_m = t17687_a
                    t17690_md = true
                end
            end
            if !t17690_md
                l17692_x = nothing
                l17691_xs = nothing
                if ((t17688_a) isa PCons)
                    l17692_x = getfield((t17688_a), :head)
                    l17691_xs = getfield((t17688_a), :tail)
                    t17693_ifr = nothing
                    if (((t17684_a))(l17692_x))
                        t17694_ifr = nothing
                        if (t17687_a)
                            t17694_ifr = false
                        else
                            t17694_ifr = (((t17686_cell[]))(true))(l17691_xs)
                        end
                        t17693_ifr = t17694_ifr
                    else
                        t17693_ifr = (((t17686_cell[]))(t17687_a))(l17691_xs)
                    end
                    t17689_m = t17693_ifr
                    t17690_md = true
                end
            end
            if !t17690_md
                throw(Match_failure("_none_", 1, -1))
            end
    return t17689_m
end
end
    return (((t17686_cell[]))(false))(t17685_a)
end
function t17683_g(t17695_a)
    Base.Experimental.@force_compile
    @nospecialize t17695_a
    return (t17696_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17696_a
        return t17683_g(t17695_a, t17696_a)
end
end
# source firstorder.ml:136:494667
const t17697_initres = let
    l17698_vstore = ml_ref(NIL)
    l17699_vcounter = ml_ref(0)
    l17704_inc_vcounter = (t17700_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17700_a
        l17701_n = ml_deref(l17699_vcounter)
        l17702_m = ml_iadd(l17701_n, 1)
        t17703_disc = ml_assign!(l17699_vcounter, l17702_m)
    return l17701_n
end
    l17707_reset_vars = (t17705_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17705_a
        t17706_disc = ml_assign!(l17698_vstore, NIL)
    return ml_assign!(l17699_vcounter, 0)
end
    l17722_fol_of_var = (t17708_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17708_a
        t17709_tryr = nothing
        try
            t17711_ar = ml_deref(l17698_vstore)
            t17709_tryr = t816_g(t17708_a, t17711_ar)
        catch t17712_exn
            if !(t17712_exn isa MLException); rethrow(); end
            t17710_tryd = false
            if !t17710_tryd
                if ((t17712_exn) isa HolError)
                    l17713_n = ((l17704_inc_vcounter))(nothing)
                    t17714_ifr = nothing
                    if (ml_deref(t17462_g))
                        t17715_ar = type_of(t17708_a)
                        t17716_fa = ((t4040_g))(t17715_ar)
                        t17717_fa = ((t4041_g))(t17708_a)
                        t17714_ifr = ml_format_printf_tokens(((:lit, "fol_of_var: "), (:str, 0, -1), (:lit, " (ty = "), (:str, 0, -1), (:lit, ") <- "), (:int, :d, 0, -1), (:char, UInt8(10)), (:flush,)), (t17717_fa, t17716_fa, l17713_n))
                    end
                    t17718_disc = t17714_ifr
                    t17719_c = ml_deref(l17698_vstore)
                    t17720_ar = PCons((t17708_a, l17713_n), t17719_c)
                    t17721_disc = ml_assign!(l17698_vstore, t17720_ar)
                    t17709_tryr = l17713_n
                    t17710_tryd = true
                end
            end
            if !t17710_tryd; rethrow(); end
        end
    return t17709_tryr
end
    t17723_lv = (l17707_reset_vars, l17722_fol_of_var)
    l17724_reset_vars = getfield((t17723_lv), 1)
    l17725_fol_of_var = getfield((t17723_lv), 2)
    (l17724_reset_vars, l17725_fol_of_var)
end
const t17726_g = getfield(t17697_initres, 1)
const t17727_g = getfield(t17697_initres, 2)
function t17728_g(t17729_a)
    Base.Experimental.@force_compile
    @nospecialize t17729_a
    l17730_next = ml_ref(-1)
    l17731_store = ml_ref(NIL)
    return (t17732_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17732_a
        return (t17733_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17733_a
            t17734_tryr = nothing
            try
                t17736_ar = ml_deref(l17731_store)
                t17734_tryr = t829_g(t17732_a, t17736_ar)
            catch t17737_exn
                if !(t17737_exn isa MLException); rethrow(); end
                t17735_tryd = false
                if !t17735_tryd
                    if ((t17737_exn) isa HolError)
                        t17738_ar = ml_deref(l17730_next)
                        t17739_ifr = nothing
                        if (ml_ge(t17738_ar, 0))
                            t17739_ifr = ml_deref(l17730_next)
                        else
                            t17739_ifr = t450_g((t17740_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17740_a
                                return (t17741_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17741_a
                                    t17742_c = hyp(t17740_a)
                                    t17743_c = concl(t17740_a)
                                    t17744_ar = PCons(t17743_c, t17742_c)
                                    t17745_ar = ((t1690_g))(t17744_ar)
    return ml_max(t17741_a, t17745_ar)
end
end, t17729_a, 1)
                        end
                        l17746_n = t17739_ifr
                        l17747_gv = t1683_g((l17746_n, t17733_a))
                        t17748_ar = ml_iadd(l17746_n, 1)
                        t17749_disc = ml_assign!(l17730_next, t17748_ar)
                        t17750_c = ml_deref(l17731_store)
                        t17751_ar = PCons((l17747_gv, t17732_a), t17750_c)
                        t17752_disc = ml_assign!(l17731_store, t17751_ar)
                        t17734_tryr = l17747_gv
                        t17735_tryd = true
                    end
                end
                if !t17735_tryd; rethrow(); end
            end
    return t17734_tryr
end
end
end
const t17753_initres = let
    t17754_lv = (t15913_g, t15914_g, t15915_g)
    l17755_reset_consts = getfield((t17754_lv), 1)
    l17756_fol_of_const = getfield((t17754_lv), 2)
    l17757_hol_of_const = getfield((t17754_lv), 3)
    (l17755_reset_consts, l17756_fol_of_const, l17757_hol_of_const)
end
const t17758_g = getfield(t17753_initres, 1)
const t17759_g = getfield(t17753_initres, 2)
const t17760_g = getfield(t17753_initres, 3)
function t17761_g(t17762_a, t17763_a, t17764_a)
    Base.Experimental.@force_compile
    @nospecialize t17762_a
    @nospecialize t17763_a
    @nospecialize t17764_a
    t17765_bl = is_var(t17764_a)
    t17766_br = false
    if t17765_bl
        t17767_ar = t764_g(t17764_a, t17763_a)
        t17766_br = ml_not(t17767_ar)
    end
    t17768_ifr = nothing
    if (t17766_br)
        t17769_c = ((t17727_g))(t17764_a)
        t17768_ifr = _C32(t17769_c)
    else
        t17770_lv = ((t1829_g))(t17764_a)
        l17771_f = getfield((t17770_lv), 1)
        l17772_args = getfield((t17770_lv), 2)
        t17773_ifr = nothing
        if (t764_g(l17771_f, t17762_a))
            t17773_ifr = ml_failwith("fol_of_term: higher order")
        else
            l17774_ff = ((t17759_g))(l17771_f)
            t17775_ar = (((t17761_g))(t17762_a))(t17763_a)
            t17776_c = (((t339_g))(t17775_ar))(l17772_args)
            t17773_ifr = _C33(l17774_ff, t17776_c)
        end
        t17768_ifr = t17773_ifr
    end
    return t17768_ifr
end
function t17761_g(t17777_a)
    Base.Experimental.@force_compile
    @nospecialize t17777_a
    return (t17778_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17778_a
        return (t17779_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17779_a
        return t17761_g(t17777_a, t17778_a, t17779_a)
end
end
end
function t17780_g(t17781_a, t17782_a, t17783_a)
    Base.Experimental.@force_compile
    @nospecialize t17781_a
    @nospecialize t17782_a
    @nospecialize t17783_a
    t17784_lv = ((t1829_g))(t17783_a)
    l17785_f = getfield((t17784_lv), 1)
    l17786_args = getfield((t17784_lv), 2)
    t17787_ifr = nothing
    if (t764_g(l17785_f, t17781_a))
        t17787_ifr = ml_failwith("fol_of_atom: higher order")
    else
        l17788_ff = ((t17759_g))(l17785_f)
        t17789_ar = (((t17761_g))(t17781_a))(t17782_a)
        t17790_tp = (((t339_g))(t17789_ar))(l17786_args)
        t17787_ifr = (l17788_ff, t17790_tp)
    end
    return t17787_ifr
end
function t17780_g(t17791_a)
    Base.Experimental.@force_compile
    @nospecialize t17791_a
    return (t17792_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17792_a
        return (t17793_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17793_a
        return t17780_g(t17791_a, t17792_a, t17793_a)
end
end
end
function t17794_g(t17795_a, t17796_a, t17797_a)
    Base.Experimental.@force_compile
    @nospecialize t17795_a
    @nospecialize t17796_a
    @nospecialize t17797_a
    t17798_tryr = nothing
    try
        l17800_tm_ = t2161_g(t17797_a)
        t17801_lv = t17780_g(t17795_a, t17796_a, l17800_tm_)
        l17802_p = getfield((t17801_lv), 1)
        l17803_a = getfield((t17801_lv), 2)
        t17804_tp = ml_ineg(l17802_p)
        t17798_tryr = (t17804_tp, l17803_a)
    catch t17805_exn
        if !(t17805_exn isa MLException); rethrow(); end
        t17799_tryd = false
        if !t17799_tryd
            if ((t17805_exn) isa HolError)
                t17798_tryr = t17780_g(t17795_a, t17796_a, t17797_a)
                t17799_tryd = true
            end
        end
        if !t17799_tryd; rethrow(); end
    end
    return t17798_tryr
end
function t17794_g(t17806_a)
    Base.Experimental.@force_compile
    @nospecialize t17806_a
    return (t17807_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17807_a
        return (t17808_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17808_a
        return t17794_g(t17806_a, t17807_a, t17808_a)
end
end
end
function t17809_g(t17810_a, t17811_a, t17812_a)
    Base.Experimental.@force_compile
    @nospecialize t17810_a
    @nospecialize t17811_a
    @nospecialize t17812_a
    t17813_tryr = nothing
    try
        t17815_lv = ((t2145_g))(t17812_a)
        l17816_v = getfield((t17815_lv), 1)
        l17817_bod = getfield((t17815_lv), 2)
        l17818_fv = ((t17727_g))(l17816_v)
        t17819_ar = t796_g(t17811_a, PCons(l17816_v, NIL))
        l17820_fbod = t17809_g(PCons(l17816_v, t17810_a), t17819_ar, l17817_bod)
        t17813_tryr = _C37(l17818_fv, l17820_fbod)
    catch t17821_exn
        if !(t17821_exn isa MLException); rethrow(); end
        t17814_tryd = false
        if !t17814_tryd
            if ((t17821_exn) isa HolError)
                t17822_tryr = nothing
                try
                    t17824_lv = ((t2140_g))(t17812_a)
                    l17825_l = getfield((t17824_lv), 1)
                    l17826_r = getfield((t17824_lv), 2)
                    l17827_fl = t17809_g(t17810_a, t17811_a, l17825_l)
                    l17828_fr = t17809_g(t17810_a, t17811_a, l17826_r)
                    t17822_tryr = _C35(l17827_fl, l17828_fr)
                catch t17829_exn
                    if !(t17829_exn isa MLException); rethrow(); end
                    t17823_tryd = false
                    if !t17823_tryd
                        if ((t17829_exn) isa HolError)
                            t17830_tryr = nothing
                            try
                                t17832_lv = ((t2151_g))(t17812_a)
                                l17833_l = getfield((t17832_lv), 1)
                                l17834_r = getfield((t17832_lv), 2)
                                l17835_fl = t17809_g(t17810_a, t17811_a, l17833_l)
                                l17836_fr = t17809_g(t17810_a, t17811_a, l17834_r)
                                t17830_tryr = _C36(l17835_fl, l17836_fr)
                            catch t17837_exn
                                if !(t17837_exn isa MLException); rethrow(); end
                                t17831_tryd = false
                                if !t17831_tryd
                                    if ((t17837_exn) isa HolError)
                                        t17838_c = t17794_g(t17810_a, t17811_a, t17812_a)
                                        t17830_tryr = _C34(t17838_c)
                                        t17831_tryd = true
                                    end
                                end
                                if !t17831_tryd; rethrow(); end
                            end
                            t17822_tryr = t17830_tryr
                            t17823_tryd = true
                        end
                    end
                    if !t17823_tryd; rethrow(); end
                end
                t17813_tryr = t17822_tryr
                t17814_tryd = true
            end
        end
        if !t17814_tryd; rethrow(); end
    end
    return t17813_tryr
end
function t17809_g(t17839_a)
    Base.Experimental.@force_compile
    @nospecialize t17839_a
    return (t17840_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17840_a
        return (t17841_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17841_a
        return t17809_g(t17839_a, t17840_a, t17841_a)
end
end
end
function t17842_g(t17844_a, t17845_a, t17846_a)
    Base.Experimental.@force_compile
    @nospecialize t17844_a
    @nospecialize t17845_a
    @nospecialize t17846_a
    t17847_scrut = t17846_a
    t17848_m = nothing
    t17849_md = false
    if !t17849_md
        l17850_v = nothing
        if ((t17847_scrut) isa _C32)
            l17850_v = getfield((t17847_scrut), :f1)
            t17848_m = (((t17844_a))(l17850_v))(t17845_a)
            t17849_md = true
        end
    end
    if !t17849_md
        l17851_f = nothing
        l17852_args = nothing
        if ((t17847_scrut) isa _C33)
            l17851_f = getfield((t17847_scrut), :f1)
            l17852_args = getfield((t17847_scrut), :f2)
            t17848_m = t17843_g(t17844_a, (l17851_f, l17852_args))
            t17849_md = true
        end
    end
    if !t17849_md
        throw(Match_failure("firstorder.ml", 222, 4))
    end
    return t17848_m
end
function t17842_g(t17853_a)
    Base.Experimental.@force_compile
    @nospecialize t17853_a
    return (t17854_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17854_a
        return (t17855_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17855_a
        return t17842_g(t17853_a, t17854_a, t17855_a)
end
end
end
function t17843_g(t17856_a, t17857_a)
    Base.Experimental.@force_compile
    @nospecialize t17856_a
    @nospecialize t17857_a
    l17858_f = getfield((t17857_a), 1)
    l17859_args = getfield((t17857_a), 2)
    l17860_f_ = ((t17760_g))(l17858_f)
    t17861_ar = type_of(l17860_f_)
    t17862_ar = t522_g(t1772_g, t17861_ar)
    l17863_tys = ml_fst(t17862_ar)
    t17864_ar = ml_list_length(l17863_tys)
    t17865_ar = ml_list_length(l17859_args)
    if !(ml_le(t17865_ar, t17864_ar)); ml_assert_failure("firstorder.ml", 232); end
    t17866_disc = nothing
    t17867_ar = ml_list_length(l17859_args)
    l17868_tys_ = t17564_g(t17867_ar, l17863_tys)
    t17869_ar = ((t17842_g))(t17856_a)
    t17870_tp = ml_list_map2(t17869_ar, l17868_tys_, l17859_args)
    t17871_ar = (l17860_f_, t17870_tp)
    return t1818_g(t17871_ar)
end
function t17843_g(t17872_a)
    Base.Experimental.@force_compile
    @nospecialize t17872_a
    return (t17873_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17873_a
        return t17843_g(t17872_a, t17873_a)
end
end
function t17874_g(t17875_a, t17876_a)
    Base.Experimental.@force_compile
    @nospecialize t17875_a
    @nospecialize t17876_a
    l17877_p = getfield((t17876_a), 1)
    l17878_args = getfield((t17876_a), 2)
    t17879_ifr = nothing
    if (ml_lt(l17877_p, 0))
        t17880_tp = ml_ineg(l17877_p)
        t17881_ar = (t17880_tp, l17878_args)
        t17882_ar = t17843_g(t17875_a, t17881_ar)
        t17879_ifr = ((t7168_g))(t17882_ar)
    else
        t17879_ifr = t17843_g(t17875_a, (l17877_p, l17878_args))
    end
    return t17879_ifr
end
function t17874_g(t17883_a)
    Base.Experimental.@force_compile
    @nospecialize t17883_a
    return (t17884_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17884_a
        return t17874_g(t17883_a, t17884_a)
end
end
const t17885_g = let
    l17898_eqt = (t17886_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17886_a
        l17887_a1 = getfield((t17886_a), 1)
        l17888_b1 = getfield((getfield((t17886_a), 2)), 1)
        l17889_c1 = getfield((getfield((t17886_a), 2)), 2)
        return (t17890_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17890_a
            l17891_a2 = getfield((t17890_a), 1)
            l17892_b2 = getfield((getfield((t17890_a), 2)), 1)
            l17893_c2 = getfield((getfield((t17890_a), 2)), 2)
            t17894_bl = ml_eq(l17887_a1, l17891_a2)
            t17895_br = false
            if t17894_bl
                t17896_bl = ml_eq(l17888_b1, l17892_b2)
                t17897_br = false
                if t17896_bl
                    t17897_br = equals_thm(l17889_c1, l17893_c2)
                end
                t17895_br = t17897_br
            end
    return t17895_br
end
end
    t17899_cell = MLRef(nothing)
    t17899_cell[] = (t17900_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17900_a
        return (t17901_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17901_a
            return (t17902_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17902_a
                return (t17903_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17903_a
                    return (t17904_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17904_a
                        t17905_scrut = t17903_a
                        t17906_m = nothing
                        t17907_md = false
                        if !t17907_md
                            if ((t17905_scrut) isa PNil)
                                t17906_m = t17904_a
                                t17907_md = true
                            end
                        end
                        if !t17907_md
                            l17909_h = nothing
                            l17908_t = nothing
                            if ((t17905_scrut) isa PCons)
                                l17909_h = getfield((t17905_scrut), :head)
                                l17908_t = getfield((t17905_scrut), :tail)
                                t17910_ar = ml_append_list(t17902_a, l17908_t)
                                t17911_tp = (((t339_g))(t15713_g))(t17910_ar)
                                t17912_tp = (t17911_tp, l17909_h)
                                l17913_nw = (t17912_tp, (t17900_a, t17901_a))
                                t17914_ar = ml_append_list(t17902_a, PCons(l17909_h, NIL))
                                t17915_ar = ml_iadd(t17900_a, 1)
                                t17906_m = ((((((t17899_cell[]))(t17915_ar))(t17901_a))(t17914_ar))(l17908_t))(PCons(l17913_nw, t17904_a))
                                t17907_md = true
                            end
                        end
                        if !t17907_md
                            throw(Match_failure("firstorder.ml", 251, 6))
                        end
    return t17906_m
end
end
end
end
end
    l17930_fol_of_hol_clause = (t17916_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17916_a
        t17917_ar = hyp(t17916_a)
        l17918_lconsts = freesl(t17917_ar)
        l17919_tm = concl(t17916_a)
        l17920_hlits = ((t2152_g))(l17919_tm)
        t17921_ar = (((t17794_g))(NIL))(l17918_lconsts)
        l17922_flits = (((t339_g))(t17921_ar))(l17920_hlits)
        l17923_basics = ((((((t17899_cell[]))(0))(t17916_a))(NIL))(l17922_flits))(NIL)
        t17926_ifr = nothing
        if (t592_g((t17924_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17924_a
            l17925_p = getfield((t17924_a), 1)
    return ml_lt(l17925_p, 0)
end, l17922_flits))
            t17927_tp = (((t339_g))(t15713_g))(l17922_flits)
            t17928_tp = (t17927_tp, (1, NIL))
            t17929_c = (t17928_tp, (-1, t17916_a))
            t17926_ifr = PCons(t17929_c, l17923_basics)
        else
            t17926_ifr = l17923_basics
        end
    return t17926_ifr
end
    (t17931_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17931_a
        t17932_ar = ((t1586_g))(l17898_eqt)
        t17933_ar = (((t301_g))(t17932_ar))(l17930_fol_of_hol_clause)
        l17934_rawrules = t450_g(t17933_ar, t17931_a, NIL)
        t17935_ar = (((t301_g))(ml_fst))(ml_snd)
        t17936_ar = (((t301_g))(t17935_ar))(ml_fst)
        t17937_ar = (((t339_g))(t17936_ar))(l17934_rawrules)
        l17938_prs = t918_g(t17937_ar)
        l17945_prules = (((t339_g))((t17939_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17939_a
            t17940_ar = ((ml_curried(ml_eq, 2)))(t17939_a)
            t17941_ar = (((t301_g))(t17940_ar))(ml_fst)
            t17942_ar = (((t301_g))(t17941_ar))(ml_snd)
            t17943_ar = (((t301_g))(t17942_ar))(ml_fst)
            t17944_tp = t640_g(t17943_ar, l17934_rawrules)
    return (t17939_a, t17944_tp)
end))(l17938_prs)
        l17952_srules = t889_g((t17946_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17946_a
            l17947_p = getfield((t17946_a), 1)
            return (t17948_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t17948_a
                l17949_q = getfield((t17948_a), 1)
                t17950_ar = ml_iabs(l17949_q)
                t17951_ar = ml_iabs(l17947_p)
    return ml_le(t17951_ar, t17950_ar)
end
end, l17945_prules)
    return l17952_srules
end
end
# source firstorder.ml:274:500203
