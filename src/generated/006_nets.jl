# Generated from HOL Light source `nets.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# Type and constructor declarations from nets.ml
struct _C7 end
const _Cs8 = _C7()
ml_tag(::_C7) = 0
ml_fields(::_C7) = ()
mutable struct _C9
    f1;
end
ml_tag(::_C9) = 1000000
ml_fields(x::_C9) = (x.f1)
mutable struct _C10
    f1;
end
ml_tag(::_C10) = 1000001
ml_fields(x::_C10) = (x.f1)
mutable struct _C11
    f1;
end
ml_tag(::_C11) = 1000002
ml_fields(x::_C11) = (x.f1)
mutable struct _R12
    f1;
    f2;
    f3;
    f4;
    f5;
end
ml_tag(::_R12) = 0
ml_fields(x::_R12) = (x.f1, x.f2, x.f3, x.f4, x.f5)
mutable struct _C13
    f1;
end
ml_tag(::_C13) = 1000000
ml_fields(x::_C13) = (x.f1)
# source nets.ml:21:89328
# source nets.ml:33:90130
function t2453_g(t2454_a, t2455_a)
    Base.Experimental.@force_compile
    @nospecialize t2454_a
    @nospecialize t2455_a
    l2456_s1 = getfield((t2454_a), 1)
    l2457_i1 = getfield((t2454_a), 2)
    l2458_s2 = getfield((t2455_a), 1)
    l2459_i2 = getfield((t2455_a), 2)
    l2460_c = ml_string_compare(l2456_s1, l2458_s2)
    t2461_ifr = nothing
    if (ml_neq(l2460_c, 0))
        t2461_ifr = l2460_c
    else
        t2461_ifr = ml_compare(l2457_i1, l2459_i2)
    end
    return t2461_ifr
end
function t2453_g(t2462_a)
    Base.Experimental.@force_compile
    @nospecialize t2462_a
    return (t2463_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2463_a
        return t2453_g(t2462_a, t2463_a)
end
end
# source nets.ml:40:90297
function t2464_g(t2465_a, t2466_a)
    Base.Experimental.@force_compile
    @nospecialize t2465_a
    @nospecialize t2466_a
    return ml_compare(t2465_a, t2466_a)
end
function t2464_g(t2467_a)
    Base.Experimental.@force_compile
    @nospecialize t2467_a
    return (t2468_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2468_a
        return t2464_g(t2467_a, t2468_a)
end
end
# source nets.ml:45:90384
const t2469_mod = ml_std_map_make(t2453_g)
# source nets.ml:46:90418
const t2470_mod = ml_std_map_make(t2464_g)
# source nets.ml:48:90453
# source nets.ml:61:90882
const t2471_g = let
    _C13(_R12(nothing, getfield(t2469_mod, :empty), getfield(t2469_mod, :empty), getfield(t2470_mod, :empty), NIL))
end
# source nets.ml:72:91293
const t2472_g = let
    l2501_label_to_store = (t2473_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2473_a
        return (t2474_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2474_a
            t2475_lv = ((t1829_g))(t2474_a)
            l2476_op = getfield((t2475_lv), 1)
            l2477_args = getfield((t2475_lv), 2)
            t2478_ifr = nothing
            if (is_const(l2476_op))
                t2479_tp = ((t632_g))(l2477_args)
                t2480_ar = dest_const(l2476_op)
                t2481_tp = ml_fst(t2480_ar)
                t2482_c = (t2481_tp, t2479_tp)
                t2483_tp = _C10(t2482_c)
                t2478_ifr = (t2483_tp, l2477_args)
            else
                t2484_ifr = nothing
                if (is_abs(l2476_op))
                    t2485_lv = dest_abs(l2476_op)
                    l2486_bv = getfield((t2485_lv), 1)
                    l2487_bod = getfield((t2485_lv), 2)
                    t2488_ifr = nothing
                    if (t764_g(l2486_bv, t2473_a))
                        t2489_tp = variant(t2473_a, l2486_bv)
                        t2490_c = (t2489_tp, l2486_bv)
                        t2491_ar = PCons(t2490_c, NIL)
                        t2488_ifr = vsubst(t2491_ar, l2487_bod)
                    else
                        t2488_ifr = l2487_bod
                    end
                    l2492_bod_ = t2488_ifr
                    t2493_c = ((t632_g))(l2477_args)
                    t2494_tp = _C11(t2493_c)
                    t2484_ifr = (t2494_tp, PCons(l2492_bod_, l2477_args))
                else
                    t2495_ifr = nothing
                    if (t764_g(l2476_op, t2473_a))
                        t2496_tp = ((t632_g))(l2477_args)
                        t2497_ar = dest_var(l2476_op)
                        t2498_tp = ml_fst(t2497_ar)
                        t2499_c = (t2498_tp, t2496_tp)
                        t2500_tp = _C9(t2499_c)
                        t2495_ifr = (t2500_tp, l2477_args)
                    else
                        t2495_ifr = (_Cs8, NIL)
                    end
                    t2484_ifr = t2495_ifr
                end
                t2478_ifr = t2484_ifr
            end
    return t2478_ifr
end
end
    l2508_canon_eq = (t2502_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2502_a
        return (t2503_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2503_a
            t2504_tryr = nothing
            try
                t2506_ar = ml_compare(t2502_a, t2503_a)
                t2504_tryr = ml_eq(t2506_ar, 0)
            catch t2507_exn
                if !(t2507_exn isa MLException); rethrow(); end
                t2505_tryd = false
                if !t2505_tryd
                    if ((t2507_exn) isa Invalid_argument)
                        t2504_tryr = false
                        t2505_tryd = true
                    end
                end
                if !t2505_tryd; rethrow(); end
            end
    return t2504_tryr
end
end
    l2515_canon_lt = (t2509_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2509_a
        return (t2510_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2510_a
            t2511_tryr = nothing
            try
                t2513_ar = ml_compare(t2509_a, t2510_a)
                t2511_tryr = ml_lt(t2513_ar, 0)
            catch t2514_exn
                if !(t2514_exn isa MLException); rethrow(); end
                t2512_tryd = false
                if !t2512_tryd
                    if ((t2514_exn) isa Invalid_argument)
                        t2511_tryr = false
                        t2512_tryd = true
                    end
                end
                if !t2512_tryd; rethrow(); end
            end
    return t2511_tryr
end
end
    t2516_cell = MLRef(nothing)
    t2516_cell[] = (t2517_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2517_a
        return (t2518_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2518_a
            t2519_ifr = nothing
            if (ml_eq(t2518_a, NIL))
                t2519_ifr = PCons(t2517_a, NIL)
            else
                l2520_h = t325_g(t2518_a)
                t2521_ifr = nothing
                if ((((l2508_canon_eq))(l2520_h))(t2517_a))
                    t2521_ifr = ml_failwith("sinsert")
                else
                    t2522_ifr = nothing
                    if ((((l2515_canon_lt))(t2517_a))(l2520_h))
                        t2522_ifr = PCons(t2517_a, t2518_a)
                    else
                        t2523_ar = t332_g(t2518_a)
                        t2524_c = (((t2516_cell[]))(t2517_a))(t2523_ar)
                        t2522_ifr = PCons(l2520_h, t2524_c)
                    end
                    t2521_ifr = t2522_ifr
                end
                t2519_ifr = t2521_ifr
            end
    return t2519_ifr
end
end
    l2530_set_insert = (t2525_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2525_a
        return (t2526_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2526_a
            t2527_tryr = nothing
            try
                t2527_tryr = (((t2516_cell[]))(t2525_a))(t2526_a)
            catch t2529_exn
                if !(t2529_exn isa MLException); rethrow(); end
                t2528_tryd = false
                if !t2528_tryd
                    if (((t2529_exn) isa HolError) && (ml_equal((getfield((t2529_exn), :message)), "sinsert")))
                        t2527_tryr = t2526_a
                        t2528_tryd = true
                    end
                end
                if !t2528_tryd; rethrow(); end
            end
    return t2527_tryr
end
end
    l2539_update_si = (t2531_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2531_a
        return (t2532_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2532_a
            return (t2533_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2533_a
                t2534_tryr = nothing
                try
                    t2534_tryr = (((getfield(t2469_mod, :find)))(t2531_a))(t2533_a)
                catch t2536_exn
                    if !(t2536_exn isa MLException); rethrow(); end
                    t2535_tryd = false
                    if !t2535_tryd
                        if ((t2536_exn) isa Not_found)
                            t2534_tryr = t2471_g
                            t2535_tryd = true
                        end
                    end
                    if !t2535_tryd; rethrow(); end
                end
                l2537_child0 = t2534_tryr
                t2538_ar = ((t2532_a))(l2537_child0)
    return ((((getfield(t2469_mod, :add)))(t2531_a))(t2538_ar))(t2533_a)
end
end
end
    l2548_update_int = (t2540_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2540_a
        return (t2541_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2541_a
            return (t2542_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2542_a
                t2543_tryr = nothing
                try
                    t2543_tryr = (((getfield(t2470_mod, :find)))(t2540_a))(t2542_a)
                catch t2545_exn
                    if !(t2545_exn isa MLException); rethrow(); end
                    t2544_tryd = false
                    if !t2544_tryd
                        if ((t2545_exn) isa Not_found)
                            t2543_tryr = t2471_g
                            t2544_tryd = true
                        end
                    end
                    if !t2544_tryd; rethrow(); end
                end
                l2546_child0 = t2543_tryr
                t2547_ar = ((t2541_a))(l2546_child0)
    return ((((getfield(t2470_mod, :add)))(t2540_a))(t2547_ar))(t2542_a)
end
end
end
    t2549_cell = MLRef(nothing)
    t2549_cell[] = (t2550_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2550_a
        return (t2551_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2551_a
            return (t2552_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2552_a
                return (t2553_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2553_a
                    t2554_scrut = t2553_a
                    t2555_m = nothing
                    t2556_md = false
                    if !t2556_md
                        l2557_r = nothing
                        if ((t2554_scrut) isa _C13)
                            l2557_r = getfield((t2554_scrut), :f1)
                            t2558_scrut = t2552_a
                            t2559_m = nothing
                            t2560_md = false
                            if !t2560_md
                                if ((t2558_scrut) isa PNil)
                                    t2561_rf = (((l2530_set_insert))(t2551_a))(getfield((l2557_r), :f5))
                                    t2562_c = _R12(getfield((l2557_r), :f1), getfield((l2557_r), :f2), getfield((l2557_r), :f3), getfield((l2557_r), :f4), t2561_rf)
                                    t2559_m = _C13(t2562_c)
                                    t2560_md = true
                                end
                            end
                            if !t2560_md
                                l2564_tm = nothing
                                l2563_rtms = nothing
                                if ((t2558_scrut) isa PCons)
                                    l2564_tm = getfield((t2558_scrut), :head)
                                    l2563_rtms = getfield((t2558_scrut), :tail)
                                    t2565_lv = (((l2501_label_to_store))(t2550_a))(l2564_tm)
                                    l2566_label = getfield((t2565_lv), 1)
                                    l2567_ntms = getfield((t2565_lv), 2)
                                    l2570_upd = (t2568_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2568_a
                                        t2569_ar = ml_append_list(l2567_ntms, l2563_rtms)
    return (((((t2549_cell[]))(t2550_a))(t2551_a))(t2569_ar))(t2568_a)
end
                                    t2571_scrut = l2566_label
                                    t2572_m = nothing
                                    t2573_md = false
                                    if !t2573_md
                                        if ((t2571_scrut) isa _C7)
                                            t2574_scrut = getfield((l2557_r), :f1)
                                            t2575_m = nothing
                                            t2576_md = false
                                            if !t2576_md
                                                l2577_c = nothing
                                                if ((t2574_scrut) isa Some)
                                                    l2577_c = getfield((t2574_scrut), :value)
                                                    t2575_m = l2577_c
                                                    t2576_md = true
                                                end
                                            end
                                            if !t2576_md
                                                if ((t2574_scrut) === nothing)
                                                    t2575_m = t2471_g
                                                    t2576_md = true
                                                end
                                            end
                                            if !t2576_md
                                                throw(Match_failure("nets.ml", 111, 14))
                                            end
                                            l2578_child0 = t2575_m
                                            t2579_c = ((l2570_upd))(l2578_child0)
                                            t2580_rf = Some(t2579_c)
                                            t2581_c = _R12(t2580_rf, getfield((l2557_r), :f2), getfield((l2557_r), :f3), getfield((l2557_r), :f4), getfield((l2557_r), :f5))
                                            t2572_m = _C13(t2581_c)
                                            t2573_md = true
                                        end
                                    end
                                    if !t2573_md
                                        l2582_k = nothing
                                        if ((t2571_scrut) isa _C10)
                                            l2582_k = getfield((t2571_scrut), :f1)
                                            t2583_rf = ((((l2539_update_si))(l2582_k))(l2570_upd))(getfield((l2557_r), :f2))
                                            t2584_c = _R12(getfield((l2557_r), :f1), t2583_rf, getfield((l2557_r), :f3), getfield((l2557_r), :f4), getfield((l2557_r), :f5))
                                            t2572_m = _C13(t2584_c)
                                            t2573_md = true
                                        end
                                    end
                                    if !t2573_md
                                        l2585_k = nothing
                                        if ((t2571_scrut) isa _C9)
                                            l2585_k = getfield((t2571_scrut), :f1)
                                            t2586_rf = ((((l2539_update_si))(l2585_k))(l2570_upd))(getfield((l2557_r), :f3))
                                            t2587_c = _R12(getfield((l2557_r), :f1), getfield((l2557_r), :f2), t2586_rf, getfield((l2557_r), :f4), getfield((l2557_r), :f5))
                                            t2572_m = _C13(t2587_c)
                                            t2573_md = true
                                        end
                                    end
                                    if !t2573_md
                                        l2588_k = nothing
                                        if ((t2571_scrut) isa _C11)
                                            l2588_k = getfield((t2571_scrut), :f1)
                                            t2589_rf = ((((l2548_update_int))(l2588_k))(l2570_upd))(getfield((l2557_r), :f4))
                                            t2590_c = _R12(getfield((l2557_r), :f1), getfield((l2557_r), :f2), getfield((l2557_r), :f3), t2589_rf, getfield((l2557_r), :f5))
                                            t2572_m = _C13(t2590_c)
                                            t2573_md = true
                                        end
                                    end
                                    if !t2573_md
                                        throw(Match_failure("nets.ml", 108, 8))
                                    end
                                    t2559_m = t2572_m
                                    t2560_md = true
                                end
                            end
                            if !t2560_md
                                throw(Match_failure("nets.ml", 103, 4))
                            end
                            t2555_m = t2559_m
                            t2556_md = true
                        end
                    end
                    if !t2556_md
                        throw(Match_failure("nets.ml", 102, 4))
                    end
    return t2555_m
end
end
end
end
    (t2591_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2591_a
        return (t2592_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2592_a
            l2593_tm = getfield((t2592_a), 1)
            l2594_elem = getfield((t2592_a), 2)
            return (t2595_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2595_a
    return (((((t2549_cell[]))(t2591_a))(l2594_elem))(PCons(l2593_tm, NIL)))(t2595_a)
end
end
end
end
# source nets.ml:125:93578
const t2596_g = let
    t2597_cell = MLRef(nothing)
    t2597_cell[] = (t2598_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2598_a
        return (t2599_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2599_a
            t2600_scrut = t2598_a
            t2601_m = nothing
            t2602_md = false
            if !t2602_md
                l2603_l = nothing
                if ((t2600_scrut) isa Application)
                    l2603_l = getfield((t2600_scrut), :fn)
                    t2604_ar = ml_iadd(t2599_a, 1)
                    t2601_m = (((t2597_cell[]))(l2603_l))(t2604_ar)
                    t2602_md = true
                end
            end
            if !t2602_md
                t2601_m = (t2598_a, t2599_a)
                t2602_md = true
            end
            if !t2602_md
                throw(Match_failure("nets.ml", 127, 4))
            end
    return t2601_m
end
end
    t2605_cell = MLRef(nothing)
    t2605_cell[] = (t2606_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2606_a
        return (t2607_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2607_a
            return (t2608_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2608_a
                t2609_scrut = t2606_a
                t2610_m = nothing
                t2611_md = false
                if !t2611_md
                    l2612_l = nothing
                    l2613_r = nothing
                    if ((t2609_scrut) isa Application)
                        l2612_l = getfield((t2609_scrut), :fn)
                        l2613_r = getfield((t2609_scrut), :arg)
                        if (ml_gt(t2607_a, 0))
                            t2614_ar = ml_isub(t2607_a, 1)
                            t2610_m = ((((t2605_cell[]))(l2612_l))(t2614_ar))(PCons(l2613_r, t2608_a))
                            t2611_md = true
                        end
                    end
                end
                if !t2611_md
                    t2610_m = t2608_a
                    t2611_md = true
                end
                if !t2611_md
                    throw(Match_failure("nets.ml", 131, 4))
                end
    return t2610_m
end
end
end
    t2615_cell = MLRef(nothing)
    t2615_cell[] = (t2616_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2616_a
        return (t2617_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2617_a
            t2618_scrut = t2617_a
            t2619_m = nothing
            t2620_md = false
            if !t2620_md
                l2621_r = nothing
                if ((t2618_scrut) isa _C13)
                    l2621_r = getfield((t2618_scrut), :f1)
                    t2622_scrut = t2616_a
                    t2623_m = nothing
                    t2624_md = false
                    if !t2624_md
                        if ((t2622_scrut) isa PNil)
                            t2623_m = getfield((l2621_r), :f5)
                            t2624_md = true
                        end
                    end
                    if !t2624_md
                        l2626_tm = nothing
                        l2625_rtms = nothing
                        if ((t2622_scrut) isa PCons)
                            l2626_tm = getfield((t2622_scrut), :head)
                            l2625_rtms = getfield((t2622_scrut), :tail)
                            t2627_lv = (((t2597_cell[]))(l2626_tm))(0)
                            l2628_op = getfield((t2627_lv), 1)
                            l2629_n = getfield((t2627_lv), 2)
                            t2630_scrut = l2628_op
                            t2631_m = nothing
                            t2632_md = false
                            if !t2632_md
                                l2633_s = nothing
                                if ((t2630_scrut) isa Constant)
                                    l2633_s = getfield((t2630_scrut), :name)
                                    t2631_m = (((getfield(t2469_mod, :find_opt)))((l2633_s, l2629_n)))(getfield((l2621_r), :f2))
                                    t2632_md = true
                                end
                            end
                            if !t2632_md
                                l2634_s = nothing
                                if ((t2630_scrut) isa Variable)
                                    l2634_s = getfield((t2630_scrut), :name)
                                    t2631_m = (((getfield(t2469_mod, :find_opt)))((l2634_s, l2629_n)))(getfield((l2621_r), :f3))
                                    t2632_md = true
                                end
                            end
                            if !t2632_md
                                t2631_m = (((getfield(t2470_mod, :find_opt)))(l2629_n))(getfield((l2621_r), :f4))
                                t2632_md = true
                            end
                            if !t2632_md
                                throw(Match_failure("nets.ml", 143, 16))
                            end
                            t2635_scrut = t2631_m
                            t2636_m = nothing
                            t2637_md = false
                            if !t2637_md
                                if ((t2635_scrut) === nothing)
                                    t2636_m = NIL
                                    t2637_md = true
                                end
                            end
                            if !t2637_md
                                l2638_child = nothing
                                if ((t2635_scrut) isa Some)
                                    l2638_child = getfield((t2635_scrut), :value)
                                    l2639_ntms = ((((t2605_cell[]))(l2626_tm))(l2629_n))(l2625_rtms)
                                    t2640_scrut = l2628_op
                                    t2641_m = nothing
                                    t2642_md = false
                                    if !t2642_md
                                        l2643_bod = nothing
                                        if ((t2640_scrut) isa Abstraction)
                                            l2643_bod = getfield((t2640_scrut), :body)
                                            t2641_m = PCons(l2643_bod, l2639_ntms)
                                            t2642_md = true
                                        end
                                    end
                                    if !t2642_md
                                        t2641_m = l2639_ntms
                                        t2642_md = true
                                    end
                                    if !t2642_md
                                        throw(Match_failure("nets.ml", 150, 21))
                                    end
                                    t2644_ar = t2641_m
                                    t2636_m = (((t2615_cell[]))(t2644_ar))(l2638_child)
                                    t2637_md = true
                                end
                            end
                            if !t2637_md
                                throw(Match_failure("nets.ml", 143, 10))
                            end
                            l2645_collection = t2636_m
                            t2646_scrut = getfield((l2621_r), :f1)
                            t2647_m = nothing
                            t2648_md = false
                            if !t2648_md
                                if ((t2646_scrut) === nothing)
                                    t2647_m = l2645_collection
                                    t2648_md = true
                                end
                            end
                            if !t2648_md
                                l2649_vchild = nothing
                                if ((t2646_scrut) isa Some)
                                    l2649_vchild = getfield((t2646_scrut), :value)
                                    t2650_ar = (((t2615_cell[]))(l2625_rtms))(l2649_vchild)
                                    t2647_m = ml_append_list(l2645_collection, t2650_ar)
                                    t2648_md = true
                                end
                            end
                            if !t2648_md
                                throw(Match_failure("nets.ml", 152, 8))
                            end
                            t2623_m = t2647_m
                            t2624_md = true
                        end
                    end
                    if !t2624_md
                        throw(Match_failure("nets.ml", 138, 4))
                    end
                    t2619_m = t2623_m
                    t2620_md = true
                end
            end
            if !t2620_md
                throw(Match_failure("nets.ml", 137, 4))
            end
    return t2619_m
end
end
    (t2651_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2651_a
        return (t2652_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2652_a
    return (((t2615_cell[]))(PCons(t2651_a, NIL)))(t2652_a)
end
end
end
# source nets.ml:161:94979
const t2653_g = let
    l2660_canon_eq = (t2654_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2654_a
        return (t2655_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2655_a
            t2656_tryr = nothing
            try
                t2658_ar = ml_compare(t2654_a, t2655_a)
                t2656_tryr = ml_eq(t2658_ar, 0)
            catch t2659_exn
                if !(t2659_exn isa MLException); rethrow(); end
                t2657_tryd = false
                if !t2657_tryd
                    if ((t2659_exn) isa Invalid_argument)
                        t2656_tryr = false
                        t2657_tryd = true
                    end
                end
                if !t2657_tryd; rethrow(); end
            end
    return t2656_tryr
end
end
    l2667_canon_lt = (t2661_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2661_a
        return (t2662_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2662_a
            t2663_tryr = nothing
            try
                t2665_ar = ml_compare(t2661_a, t2662_a)
                t2663_tryr = ml_lt(t2665_ar, 0)
            catch t2666_exn
                if !(t2666_exn isa MLException); rethrow(); end
                t2664_tryd = false
                if !t2664_tryd
                    if ((t2666_exn) isa Invalid_argument)
                        t2663_tryr = false
                        t2664_tryd = true
                    end
                end
                if !t2664_tryd; rethrow(); end
            end
    return t2663_tryr
end
end
    t2668_cell = MLRef(nothing)
    t2668_cell[] = (t2669_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2669_a
        return (t2670_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2670_a
            t2671_ifr = nothing
            if (ml_eq(t2669_a, NIL))
                t2671_ifr = t2670_a
            else
                t2672_ifr = nothing
                if (ml_eq(t2670_a, NIL))
                    t2672_ifr = t2669_a
                else
                    l2673_h1 = t325_g(t2669_a)
                    l2674_t1 = t332_g(t2669_a)
                    l2675_h2 = t325_g(t2670_a)
                    l2676_t2 = t332_g(t2670_a)
                    t2677_ifr = nothing
                    if ((((l2660_canon_eq))(l2673_h1))(l2675_h2))
                        t2678_c = (((t2668_cell[]))(l2674_t1))(l2676_t2)
                        t2677_ifr = PCons(l2673_h1, t2678_c)
                    else
                        t2679_ifr = nothing
                        if ((((l2667_canon_lt))(l2673_h1))(l2675_h2))
                            t2680_c = (((t2668_cell[]))(l2674_t1))(t2670_a)
                            t2679_ifr = PCons(l2673_h1, t2680_c)
                        else
                            t2681_c = (((t2668_cell[]))(t2669_a))(l2676_t2)
                            t2679_ifr = PCons(l2675_h2, t2681_c)
                        end
                        t2677_ifr = t2679_ifr
                    end
                    t2672_ifr = t2677_ifr
                end
                t2671_ifr = t2672_ifr
            end
    return t2671_ifr
end
end
    t2682_cell = MLRef(nothing)
    t2682_cell[] = (t2683_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2683_a
        l2684_n1 = getfield((t2683_a), 1)
        l2685_n2 = getfield((t2683_a), 2)
        t2686_lv = l2684_n1
        l2687_r1 = nothing
        if ((t2686_lv) isa _C13)
            l2687_r1 = getfield((t2686_lv), :f1)
        else
            throw(Match_failure("nets.ml", 175, 8))
        end
        t2688_lv = l2685_n2
        l2689_r2 = nothing
        if ((t2688_lv) isa _C13)
            l2689_r2 = getfield((t2688_lv), :f1)
        else
            throw(Match_failure("nets.ml", 175, 28))
        end
        l2698_merge_opt = (t2690_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2690_a
            return (t2691_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2691_a
                t2692_scrut = (t2690_a, t2691_a)
                t2693_m = nothing
                t2694_md = false
                if !t2694_md
                    l2695_x = nothing
                    l2696_y = nothing
                    if (((getfield((t2692_scrut), 1)) isa Some) && ((getfield((t2692_scrut), 2)) isa Some))
                        l2695_x = getfield((getfield((t2692_scrut), 1)), :value)
                        l2696_y = getfield((getfield((t2692_scrut), 2)), :value)
                        t2697_c = ((t2682_cell[]))((l2695_x, l2696_y))
                        t2693_m = Some(t2697_c)
                        t2694_md = true
                    end
                end
                if !t2694_md
                    if (((getfield((t2692_scrut), 1)) isa Some) && ((getfield((t2692_scrut), 2)) === nothing))
                        t2693_m = t2690_a
                        t2694_md = true
                    end
                end
                if !t2694_md
                    if ((getfield((t2692_scrut), 1)) === nothing)
                        t2693_m = t2691_a
                        t2694_md = true
                    end
                end
                if !t2694_md
                    throw(Match_failure("nets.ml", 177, 6))
                end
    return t2693_m
end
end
        l2703_merge_si = ((getfield(t2469_mod, :union)))((t2699_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2699_a
            return (t2700_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2700_a
                return (t2701_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2701_a
                    t2702_c = ((t2682_cell[]))((t2700_a, t2701_a))
    return Some(t2702_c)
end
end
end)
        l2708_merge_int = ((getfield(t2470_mod, :union)))((t2704_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2704_a
            return (t2705_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2705_a
                return (t2706_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2706_a
                    t2707_c = ((t2682_cell[]))((t2705_a, t2706_a))
    return Some(t2707_c)
end
end
end)
        t2709_rf = (((t2668_cell[]))(getfield((l2687_r1), :f5)))(getfield((l2689_r2), :f5))
        t2710_rf = (((l2708_merge_int))(getfield((l2687_r1), :f4)))(getfield((l2689_r2), :f4))
        t2711_rf = (((l2703_merge_si))(getfield((l2687_r1), :f3)))(getfield((l2689_r2), :f3))
        t2712_rf = (((l2703_merge_si))(getfield((l2687_r1), :f2)))(getfield((l2689_r2), :f2))
        t2713_rf = (((l2698_merge_opt))(getfield((l2687_r1), :f1)))(getfield((l2689_r2), :f1))
        t2714_c = _R12(t2713_rf, t2712_rf, t2711_rf, t2710_rf, t2709_rf)
    return _C13(t2714_c)
end
    t2682_cell[]
end
# source nets.ml:194:96098
