# Generated from HOL Light source `recursion.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source recursion.ml:18:1168412
const t43467_g = let
    l43532_prove_raw_recursive_functions_exist = (t43468_a) -> begin
    @nospecialize t43468_a
        return (t43469_a) -> begin
    @nospecialize t43469_a
            l43470_rawcls = ((t2141_g))(t43469_a)
            t43471_ar = (((t301_g))(ml_snd))(t2146_g)
            l43472_spcls = (((t339_g))(t43471_ar))(l43470_rawcls)
            t43473_ar = (((t301_g))(t1829_g))(t5817_g)
            l43474_lpats = (((t339_g))(t43473_ar))(l43472_spcls)
            t43475_ar = (((t301_g))(t777_g))(ml_fst)
            l43476_ufns = t450_g(t43475_ar, l43474_lpats, NIL)
            l43477_axth = ((t6839_g))(t43468_a)
            t43478_ar = concl(l43477_axth)
            t43479_lv = ((t2149_g))(t43478_ar)
            l43480_exvs = getfield((t43479_lv), 1)
            l43481_axbody = getfield((t43479_lv), 2)
            l43482_axcls = ((t2141_g))(l43481_axbody)
            t43483_ar = ((t441_g))(rator)
            t43484_ar = (((t301_g))(ml_fst))(dest_const)
            t43485_ar = (((t301_g))(t43484_ar))(t43483_ar)
            t43486_ar = (((t301_g))(t43485_ar))(rand)
            t43487_ar = (((t301_g))(t43486_ar))(t5817_g)
            t43488_ar = (((t301_g))(t43487_ar))(ml_snd)
            l43489_f = (((t301_g))(t43488_ar))(t2146_g)
            t43492_ar = (((t339_g))((t43490_a) -> begin
    @nospecialize t43490_a
                t43491_tp = ((l43489_f))(t43490_a)
    return (t43491_tp, t43490_a)
end))(l43482_axcls)
            l43493_findax = (((t289_g))(t816_g))(t43492_ar)
            t43494_ar = ((t441_g))(rator)
            t43495_ar = (((t301_g))(l43493_findax))(ml_fst)
            t43496_ar = (((t301_g))(t43495_ar))(dest_const)
            t43497_ar = (((t301_g))(t43496_ar))(t43494_ar)
            t43498_ar = (((t301_g))(t43497_ar))(t325_g)
            t43499_ar = (((t301_g))(t43498_ar))(ml_snd)
            l43500_raxs = (((t339_g))(t43499_ar))(l43474_lpats)
            t43501_ar = ((t441_g))(rator)
            t43502_ar = (((t301_g))(t43501_ar))(t5817_g)
            t43503_ar = (((t301_g))(t43502_ar))(ml_snd)
            t43504_ar = (((t301_g))(t43503_ar))(t2146_g)
            l43505_axfns = (((t339_g))(t43504_ar))(l43500_raxs)
            l43510_urfns = (((t339_g))((t43506_a) -> begin
    @nospecialize t43506_a
                t43507_ar = (((t339_g))(ml_fst))(l43474_lpats)
                t43508_ar = t842_g(l43505_axfns, t43507_ar)
                t43509_ar = t918_g(t43508_ar)
    return t1045_g(t43506_a, t43509_ar, t43506_a)
end))(l43480_exvs)
            t43511_tp = ((t6506_g))(l43500_raxs)
            t43512_ar = (l43480_exvs, t43511_tp)
            l43513_axtm = t6932_g(t43512_ar)
            l43514_urtm = t6932_g((l43510_urfns, t43469_a))
            l43515_insts = ((((t7544_g))(NIL))(l43513_axtm))(l43514_urtm)
            l43516_ixth = (((t7437_g))(l43515_insts))(l43477_axth)
            t43517_ar = concl(l43516_ixth)
            t43518_lv = ((t2149_g))(t43517_ar)
            l43519_ixvs = getfield((t43518_lv), 1)
            l43520_ixbody = getfield((t43518_lv), 2)
            t43521_ar = t842_g(l43510_urfns, l43519_ixvs)
            l43522_ixtm = (((t1894_g))(t43521_ar))(l43520_ixbody)
            t43523_ar = ASSUME(l43522_ixtm)
            l43524_ixths = ((t6609_g))(t43523_ar)
            l43528_rixths = (((t339_g))((t43525_a) -> begin
    @nospecialize t43525_a
                t43526_ar = ((ml_curried(aconv, 2)))(t43525_a)
                t43527_ar = (((t301_g))(t43526_ar))(concl)
    return t684_g(t43527_ar, l43524_ixths)
end))(l43470_rawcls)
            t43529_ar = t476_g(t6508_g, l43528_rixths)
            l43530_rixth = t450_g(t6974_g, l43476_ufns, t43529_ar)
            t43531_ar = t450_g(t7028_g, l43510_urfns, l43530_rixth)
    return t6468_g(l43516_ixth, t43531_ar)
end
end
    l43554_canonize = (t43533_a) -> begin
    @nospecialize t43533_a
        t43534_lv = ((t2146_g))(t43533_a)
        l43535_avs = getfield((t43534_lv), 1)
        l43536_bod = getfield((t43534_lv), 2)
        t43537_lv = dest_eq(l43536_bod)
        l43538_l = getfield((t43537_lv), 1)
        l43539_r = getfield((t43537_lv), 2)
        t43540_lv = ((t1829_g))(l43538_l)
        l43541_fn = getfield((t43540_lv), 1)
        l43542_args = getfield((t43540_lv), 2)
        l43543_rarg = t325_g(l43542_args)
        l43544_vargs = t332_g(l43542_args)
        l43545_l_ = mk_comb((l43541_fn, l43543_rarg))
        l43546_r_ = t1824_g((l43544_vargs, l43539_r))
        l43547_fvs = frees(l43543_rarg)
        t43548_tp = mk_eq((l43545_l_, l43546_r_))
        t43549_ar = (l43547_fvs, t43548_tp)
        t43550_ar = t6789_g(t43549_ar)
        l43551_def = ASSUME(t43550_ar)
        t43552_ar = t6823_g(l43547_fvs, l43551_def)
        t43553_ar = (((t12128_g))(l43544_vargs))(t43552_ar)
    return (((t6920_g))(l43535_avs))(t43553_ar)
end
    l43572_prove_canon_recursive_functions_exist = (t43555_a) -> begin
    @nospecialize t43555_a
        return (t43556_a) -> begin
    @nospecialize t43556_a
            t43557_ar = ((t2141_g))(t43556_a)
            l43558_ths = (((t339_g))(l43554_canonize))(t43557_ar)
            t43559_ar = (((t301_g))(t325_g))(hyp)
            t43560_ar = (((t339_g))(t43559_ar))(l43558_ths)
            l43561_atm = ((t6506_g))(t43560_ar)
            t43562_ar = ASSUME(l43561_atm)
            l43563_aths = ((t6609_g))(t43562_ar)
            t43564_ar = t384_g(t6468_g, l43563_aths, l43558_ths)
            l43565_rth = t476_g(t6508_g, t43564_ar)
            l43566_eth = (((l43532_prove_raw_recursive_functions_exist))(t43555_a))(l43561_atm)
            t43567_ar = concl(l43566_eth)
            t43568_ar = ((t2149_g))(t43567_ar)
            l43569_evs = ml_fst(t43568_ar)
            t43570_ar = t450_g(t6974_g, l43569_evs, l43565_rth)
            t43571_ar = t450_g(t7028_g, l43569_evs, t43570_ar)
    return t6468_g(l43566_eth, t43571_ar)
end
end
    l43610_reshuffle = (t43573_a) -> begin
    @nospecialize t43573_a
        return (t43574_a) -> begin
    @nospecialize t43574_a
            return (t43575_a) -> begin
    @nospecialize t43575_a
                return (t43576_a) -> begin
    @nospecialize t43576_a
                    t43577_ar = t653_g(is_var, t43575_a)
                    t43578_ar = ((t289_g))(ml_curried(ml_append_list, 2))
                    l43579_args_ = t275_g(t43578_ar, t43577_ar)
                    t43580_ifr = nothing
                    if (ml_eq(t43575_a, l43579_args_))
                        t43580_ifr = t43576_a
                    else
                        t43581_ar = type_of(t43574_a)
                        t43582_ar = (((t301_g))(t325_g))(t332_g)
                        t43583_ar = (((t301_g))(t43582_ar))(ml_snd)
                        t43584_ar = (((t301_g))(t43583_ar))(dest_type)
                        t43585_ar = ((t632_g))(t43575_a)
                        t43586_ar = t431_g(t43585_ar, t43584_ar, t43581_ar)
                        t43587_ar = (((t301_g))(ml_curried(mk_fun_ty, 2)))(type_of)
                        l43588_lty = t450_g(t43587_ar, l43579_args_, t43586_ar)
                        t43589_c = (((t339_g))(type_of))(t43575_a)
                        t43590_ar = PCons(l43588_lty, t43589_c)
                        t43591_c = (((t339_g))(concl))(t43576_a)
                        t43592_ar = PCons(t43573_a, t43591_c)
                        t43593_scrut = t1742_g(t43592_ar, t43590_ar)
                        t43594_m = nothing
                        t43595_md = false
                        if !t43595_md
                            l43597_fn_ = nothing
                            l43596_gvs = nothing
                            if ((t43593_scrut) isa PCons)
                                l43597_fn_ = getfield((t43593_scrut), :head)
                                l43596_gvs = getfield((t43593_scrut), :tail)
                                t43594_m = (l43597_fn_, l43596_gvs)
                                t43595_md = true
                            end
                        end
                        if !t43595_md
                            if ((t43593_scrut) isa PNil)
                                t43594_m = ml_failwith("reshuffle")
                                t43595_md = true
                            end
                        end
                        if !t43595_md
                            throw(Match_failure("recursion.ml", 73, 6))
                        end
                        t43598_lv = t43594_m
                        l43599_fn_ = getfield((t43598_lv), 1)
                        l43600_gvs = getfield((t43598_lv), 2)
                        t43601_ar = t842_g(t43575_a, l43600_gvs)
                        t43602_ar = (((t289_g))(t816_g))(t43601_ar)
                        l43603_gvs_ = (((t339_g))(t43602_ar))(l43579_args_)
                        t43604_tp = t1818_g((l43599_fn_, l43603_gvs_))
                        t43605_ar = (l43600_gvs, t43604_tp)
                        t43606_tp = t1824_g(t43605_ar)
                        t43607_ar = (t43574_a, t43606_tp)
                        l43608_def = mk_eq(t43607_ar)
                        t43609_c = ASSUME(l43608_def)
                        t43580_ifr = PCons(t43609_c, t43576_a)
                    end
    return t43580_ifr
end
end
end
end
    l43619_scrub_def = (t43611_a) -> begin
    @nospecialize t43611_a
        return (t43612_a) -> begin
    @nospecialize t43612_a
            t43613_lv = dest_eq(t43611_a)
            l43614_l = getfield((t43613_lv), 1)
            l43615_r = getfield((t43613_lv), 2)
            t43616_ar = REFL(l43615_r)
            t43617_ar = (((t6650_g))(t43611_a))(t43612_a)
            t43618_ar = INST(PCons((l43615_r, l43614_l), NIL), t43617_ar)
    return (((t6613_g))(t43618_ar))(t43616_ar)
end
end
    (t43620_a) -> begin
    @nospecialize t43620_a
        return (t43621_a) -> begin
    @nospecialize t43621_a
            l43622_rawcls = ((t2141_g))(t43621_a)
            t43623_ar = (((t301_g))(ml_snd))(t2146_g)
            l43624_spcls = (((t339_g))(t43623_ar))(l43622_rawcls)
            t43625_ar = (((t301_g))(t1829_g))(t5817_g)
            l43626_lpats = (((t339_g))(t43625_ar))(l43624_spcls)
            t43627_ar = (((t301_g))(t777_g))(ml_fst)
            l43628_ufns = t450_g(t43627_ar, l43626_lpats, NIL)
            t43629_ar = (((t289_g))(t816_g))(l43626_lpats)
            l43630_uxargs = (((t339_g))(t43629_ar))(l43628_ufns)
            t43631_ar = ((l43610_reshuffle))(t43621_a)
            l43632_trths = t488_g(t43631_ar, l43628_ufns, l43630_uxargs, NIL)
            l43633_tth = ((((t11246_g))(t6263_g))(PCons(t11487_g, l43632_trths)))(t43621_a)
            t43634_ar = concl(l43633_tth)
            t43635_ar = rand(t43634_ar)
            l43636_eth = (((l43572_prove_canon_recursive_functions_exist))(t43620_a))(t43635_ar)
            t43637_ar = concl(l43636_eth)
            t43638_lv = ((t2149_g))(t43637_ar)
            l43639_evs = getfield((t43638_lv), 1)
            l43640_ebod = getfield((t43638_lv), 2)
            t43641_ar = ASSUME(l43640_ebod)
            t43642_ar = t5870_g(l43633_tth)
            t43643_ar = EQ_MP(t43642_ar, t43641_ar)
            l43644_fth = t450_g(t6974_g, l43628_ufns, t43643_ar)
            t43645_ar = (((t339_g))(concl))(l43632_trths)
            l43646_gth = t450_g(l43619_scrub_def, t43645_ar, l43644_fth)
            t43647_ar = t450_g(t7028_g, l43639_evs, l43646_gth)
    return t6468_g(l43636_eth, t43647_ar)
end
end
end
# source recursion.ml:100:1172289
const t43648_g = let
    l43649_the_recursive_definitions = ml_ref(NIL)
    l43656_find_redefinition = (t43650_a) -> begin
    @nospecialize t43650_a
        return (t43651_a) -> begin
    @nospecialize t43651_a
            l43652_th_ = ((((t8158_g))(t282_g))(t43651_a))(t43650_a)
            t43653_ar = concl(t43651_a)
            t43654_ar = ((((t8158_g))(t282_g))(l43652_th_))(t43653_ar)
            t43655_disc = ml_ignore(t43654_ar)
    return l43652_th_
end
end
    (t43657_a) -> begin
    @nospecialize t43657_a
        return (t43658_a) -> begin
    @nospecialize t43658_a
            t43659_tryr = nothing
            try
                t43661_ar = ((t2141_g))(t43658_a)
                t43662_ar = t325_g(t43661_ar)
                t43663_ar = ((t2146_g))(t43662_ar)
                l43664_cl = ml_snd(t43663_ar)
                t43665_ar = ((t5817_g))(l43664_cl)
                t43666_ar = t441_g(rator, t43665_ar)
                t43667_ar = is_const(t43666_ar)
                t43668_ifr = nothing
                if (ml_not(t43667_ar))
                    t43668_ifr = t266_g(nothing)
                else
                    t43669_ar = ml_deref(l43649_the_recursive_definitions)
                    t43670_ar = ((l43656_find_redefinition))(t43658_a)
                    l43671_th = t695_g(t43670_ar, t43669_ar)
                    t43672_disc = t1007_g(true, "Benign redefinition of recursive function")
                    t43668_ifr = l43671_th
                end
                t43659_tryr = t43668_ifr
            catch t43673_exn
                if !(t43673_exn isa MLException); rethrow(); end
                t43660_tryd = false
                if !t43660_tryd
                    if ((t43673_exn) isa HolError)
                        l43674_rawcls = ((t2141_g))(t43658_a)
                        t43675_ar = (((t301_g))(ml_snd))(t2146_g)
                        l43676_spcls = (((t339_g))(t43675_ar))(l43674_rawcls)
                        t43677_ar = (((t301_g))(t1829_g))(t5817_g)
                        l43678_lpats = (((t339_g))(t43677_ar))(l43676_spcls)
                        t43679_ar = (((t301_g))(t777_g))(ml_fst)
                        l43680_ufns = t450_g(t43679_ar, l43678_lpats, NIL)
                        l43683_fvs = (((t339_g))((t43681_a) -> begin
    @nospecialize t43681_a
                            t43682_ar = frees(t43681_a)
    return t796_g(t43682_ar, l43680_ufns)
end))(l43674_rawcls)
                        t43684_ar = ((t268_g))(t6789_g)
                        l43685_gcls = t384_g(t43684_ar, l43683_fvs, l43674_rawcls)
                        t43686_ar = ((t6506_g))(l43685_gcls)
                        l43687_eth = (((t43467_g))(t43657_a))(t43686_ar)
                        t43688_ar = concl(l43687_eth)
                        t43689_lv = ((t2149_g))(t43688_ar)
                        l43690_evs = getfield((t43689_lv), 1)
                        l43691_bod = getfield((t43689_lv), 2)
                        t43692_ar = (((t301_g))(ml_fst))(dest_var)
                        t43693_ar = (((t339_g))(t43692_ar))(l43690_evs)
                        l43694_dth = (((t43363_g))(t43693_ar))(l43687_eth)
                        t43695_ar = ((t6609_g))(l43694_dth)
                        l43696_dths = t384_g(t6823_g, l43683_fvs, t43695_ar)
                        l43697_th = t476_g(t6508_g, l43696_dths)
                        t43698_c = ml_deref(l43649_the_recursive_definitions)
                        t43699_ar = PCons(l43697_th, t43698_c)
                        t43700_disc = ml_assign!(l43649_the_recursive_definitions, t43699_ar)
                        t43659_tryr = l43697_th
                        t43660_tryd = true
                    end
                end
                if !t43660_tryd; rethrow(); end
            end
    return t43659_tryr
end
end
end
# source recursion.ml:124:1173450
