# Generated from HOL Light source `ind_defs.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source ind_defs.ml:16:354835
const t12114_g = let
    t12115_cell = MLRef(nothing)
    t12115_cell[] = (t12116_a) -> begin
    @nospecialize t12116_a
        l12117_n = getfield((t12116_a), 1)
        l12118_tm = getfield((t12116_a), 2)
        l12119_acc = getfield((t12116_a), 3)
        t12120_ifr = nothing
        if (ml_lt(l12117_n, 1))
            t12120_ifr = (l12118_tm, l12119_acc)
        else
            t12121_lv = dest_comb(l12118_tm)
            l12122_l = getfield((t12121_lv), 1)
            l12123_r = getfield((t12121_lv), 2)
            t12124_tp = ml_isub(l12117_n, 1)
            t12125_ar = (t12124_tp, l12122_l, PCons(l12123_r, l12119_acc))
            t12120_ifr = ((t12115_cell[]))(t12125_ar)
        end
    return t12120_ifr
end
    (t12126_a) -> begin
    @nospecialize t12126_a
        return (t12127_a) -> begin
    @nospecialize t12127_a
    return ((t12115_cell[]))((t12126_a, t12127_a, NIL))
end
end
end
# source ind_defs.ml:27:355243
const t12128_g = let
    ((t463_g))((t12129_a) -> begin
    @nospecialize t12129_a
        t12130_ar = (((t289_g))(t5860_g))(t12129_a)
        t12131_ar = ((t5977_g))(t5839_g)
        t12132_ar = ((t6333_g))(t12131_ar)
    return (((t301_g))(t12132_ar))(t12130_ar)
end)
end
# source ind_defs.ml:36:355734
const t12133_g = let
    t12134_ar = ((t8739_g))(t9360_g)
    t12135_ar = t5809_g("t:A")
    t12136_ar = ((t9224_g))(t12135_ar)
    t12137_ar = ((t8739_g))(t9360_g)
    t12138_ar = ((t8574_g))(t9550_g)
    t12139_ar = t11320_g(PCons(t6929_g, NIL))
    t12140_ar = (((t8548_g))(t12139_ar))(t8989_g)
    t12141_ar = (((t8548_g))(t12140_ar))(t12138_ar)
    t12142_ar = (((t8548_g))(t12141_ar))(t12137_ar)
    t12143_ar = (((t8548_g))(t12142_ar))(t12136_ar)
    t12144_ar = (((t8548_g))(t12143_ar))(t12134_ar)
    t12145_tp = (((t8548_g))(t12144_ar))(t8893_g)
    t12146_tp = t5809_g("!P t. (!x:A. (x = t) ==> P x) ==> (?) P")
    t12147_ar = (t12146_tp, t12145_tp)
    l12148_pth = t9927_g(t12147_ar)
    (t12149_a) -> begin
    @nospecialize t12149_a
        return (t12150_a) -> begin
    @nospecialize t12150_a
            t12151_lv = dest_eq(t12149_a)
            l12152_l = getfield((t12151_lv), 1)
            l12153_r = getfield((t12151_lv), 2)
            t12154_tp = concl(t12150_a)
            t12155_ar = (l12152_l, t12154_tp)
            l12156_P = mk_abs(t12155_ar)
            t12157_ar = mk_comb((l12156_P, l12152_l))
            l12158_th1 = t5839_g(t12157_ar)
            l12159_th2 = t6879_g(PCons(l12156_P, PCons(l12153_r, NIL)), l12148_pth)
            t12160_ar = t5870_g(l12158_th1)
            l12161_th3 = EQ_MP(t12160_ar, t12150_a)
            t12162_ar = (((t6650_g))(t12149_a))(l12161_th3)
            l12163_th4 = (((t6899_g))(l12152_l))(t12162_ar)
    return (((t6613_g))(l12159_th2))(l12163_th4)
end
end
end
# source ind_defs.ml:58:356643
const t12164_initres = let
    l12172_getconcl = (t12165_a) -> begin
    @nospecialize t12165_a
        t12166_ar = (((t301_g))(ml_snd))(t2145_g)
        l12167_bod = t441_g(t12166_ar, t12165_a)
        t12168_tryr = nothing
        try
            t12170_ar = ((t2143_g))(l12167_bod)
            t12168_tryr = ml_snd(t12170_ar)
        catch t12171_exn
            if !(t12171_exn isa MLException); rethrow(); end
            t12169_tryd = false
            if !t12169_tryd
                if ((t12171_exn) isa HolError)
                    t12168_tryr = l12167_bod
                    t12169_tryd = true
                end
            end
            if !t12169_tryd; rethrow(); end
        end
    return t12168_tryr
end
    l12173_CONJ_ACI_RULE = t11484_g(t11505_g)
    l12186_SIMPLE_DISJ_PAIR = (t12174_a) -> begin
    @nospecialize t12174_a
        t12175_ar = hyp(t12174_a)
        t12176_ar = t325_g(t12175_ar)
        t12177_lv = ((t2151_g))(t12176_ar)
        l12178_l = getfield((t12177_lv), 1)
        l12179_r = getfield((t12177_lv), 2)
        t12180_ar = ASSUME(l12179_r)
        t12181_ar = (((t7078_g))(l12178_l))(t12180_ar)
        t12182_tp = t6468_g(t12181_ar, t12174_a)
        t12183_ar = ASSUME(l12178_l)
        t12184_ar = (((t7044_g))(t12183_ar))(l12179_r)
        t12185_tp = t6468_g(t12184_ar, t12174_a)
    return (t12185_tp, t12182_tp)
end
    l12190_HALF_BETA_EXPAND = (t12187_a) -> begin
    @nospecialize t12187_a
        return (t12188_a) -> begin
    @nospecialize t12188_a
            t12189_ar = (((t12128_g))(t12187_a))(t12188_a)
    return (((t6920_g))(t12187_a))(t12189_ar)
end
end
    l12228_AND_IMPS_CONV = (t12191_a) -> begin
    @nospecialize t12191_a
        t12192_ar = ASSUME(t12191_a)
        l12193_ths = ((t6609_g))(t12192_ar)
        t12194_ar = t325_g(l12193_ths)
        t12195_ar = concl(t12194_ar)
        t12196_ar = ((t2146_g))(t12195_ar)
        l12197_avs = ml_fst(t12196_ar)
        t12198_ar = ((t6650_g))(t12191_a)
        t12199_ar = (((t301_g))(t12198_ar))(t6678_g)
        t12200_ar = (((t301_g))(t12199_ar))(t6839_g)
        l12201_thl = (((t339_g))(t12200_ar))(l12193_ths)
        l12202_th1 = t476_g(t7152_g, l12201_thl)
        t12203_ar = hyp(l12202_th1)
        l12204_tm1 = t325_g(t12203_ar)
        t12205_ar = t6678_g(l12202_th1)
        t12206_ar = (((t6650_g))(l12204_tm1))(t12205_ar)
        l12207_th2 = (((t6920_g))(l12197_avs))(t12206_ar)
        l12208_tm2 = concl(l12207_th2)
        t12209_ar = ASSUME(l12208_tm2)
        t12210_ar = ((t6839_g))(t12209_ar)
        t12211_ar = t6678_g(t12210_ar)
        l12212_th3 = (((t6650_g))(l12208_tm2))(t12211_ar)
        t12213_ar = t332_g(l12193_ths)
        t12214_lv = t561_g(l12186_SIMPLE_DISJ_PAIR, t12213_ar, l12212_th3)
        l12215_thts = getfield((t12214_lv), 1)
        l12216_tht = getfield((t12214_lv), 2)
        l12222_proc_fn = (t12217_a) -> begin
    @nospecialize t12217_a
            t12218_ar = hyp(t12217_a)
            l12219_t = t325_g(t12218_ar)
            t12220_ar = t6678_g(t12217_a)
            t12221_ar = (((t6650_g))(l12219_t))(t12220_ar)
    return (((t6920_g))(l12197_avs))(t12221_ar)
end
        t12223_ar = ((l12222_proc_fn))(l12216_tht)
        t12224_ar = (((t301_g))(t6508_g))(l12222_proc_fn)
        l12225_th4 = t450_g(t12224_ar, l12215_thts, t12223_ar)
        t12226_ar = t6670_g(l12225_th4)
        t12227_ar = t6670_g(l12207_th2)
    return (((t6692_g))(t12227_ar))(t12226_ar)
end
    l12229_t_tm = t5809_g("T")
    t12230_cell = MLRef(nothing)
    t12230_cell[] = (t12231_a) -> begin
    @nospecialize t12231_a
        l12232_avs = getfield((t12231_a), 1)
        l12233_plis = getfield((t12231_a), 2)
        t12234_ifr = nothing
        if (ml_eq(l12233_plis, NIL))
            t12234_ifr = NIL
        else
            t12235_scrut = l12233_plis
            t12236_m = nothing
            t12237_md = false
            if !t12237_md
                l12239_h = nothing
                l12238_t = nothing
                if ((t12235_scrut) isa PCons)
                    l12239_h = getfield((t12235_scrut), :head)
                    l12238_t = getfield((t12235_scrut), :tail)
                    l12240_r = ml_snd(l12239_h)
                    t12241_ifr = nothing
                    if (t764_g(l12240_r, l12232_avs))
                        t12242_ar = ((ml_curried(ml_neq, 2)))(l12240_r)
                        t12243_ar = (((t301_g))(t12242_ar))(ml_snd)
                        t12244_tp = t640_g(t12243_ar, l12238_t)
                        t12245_ar = (l12232_avs, t12244_tp)
                        t12246_c = ((t12230_cell[]))(t12245_ar)
                        t12241_ifr = PCons(l12239_h, t12246_c)
                    else
                        t12241_ifr = ((t12230_cell[]))((l12232_avs, l12238_t))
                    end
                    t12236_m = t12241_ifr
                    t12237_md = true
                end
            end
            if !t12237_md
                throw(Match_failure("ind_defs.ml", 86, 6))
            end
            t12234_ifr = t12236_m
        end
    return t12234_ifr
end
    l12251_calculate_simp_sequence = (t12247_a) -> begin
    @nospecialize t12247_a
        return (t12248_a) -> begin
    @nospecialize t12248_a
            l12249_oks = ((t12230_cell[]))((t12247_a, t12248_a))
            t12250_tp = t796_g(t12248_a, l12249_oks)
    return (l12249_oks, t12250_tp)
end
end
    l12275_FORALL_IMPS_CONV = (t12252_a) -> begin
    @nospecialize t12252_a
        t12253_lv = ((t2146_g))(t12252_a)
        l12254_avs = getfield((t12253_lv), 1)
        l12255_bod = getfield((t12253_lv), 2)
        t12256_ar = ASSUME(t12252_a)
        t12257_ar = ((t6839_g))(t12256_ar)
        t12258_ar = t6678_g(t12257_ar)
        l12259_th1 = (((t6650_g))(t12252_a))(t12258_ar)
        l12260_th2 = t450_g(t7028_g, l12254_avs, l12259_th1)
        t12261_ar = hyp(l12260_th2)
        l12262_tm2 = t325_g(t12261_ar)
        t12263_ar = t6678_g(l12260_th2)
        l12264_th3 = (((t6650_g))(l12262_tm2))(t12263_ar)
        t12265_ar = concl(l12264_th3)
        l12266_th4 = ASSUME(t12265_ar)
        l12267_ant = ((t5817_g))(l12255_bod)
        t12268_ar = ASSUME(l12267_ant)
        l12269_th5 = t450_g(t6974_g, l12254_avs, t12268_ar)
        t12270_ar = (((t6613_g))(l12266_th4))(l12269_th5)
        t12271_ar = (((t6650_g))(l12267_ant))(t12270_ar)
        l12272_th6 = (((t6920_g))(l12254_avs))(t12271_ar)
        t12273_ar = t6670_g(l12272_th6)
        t12274_ar = t6670_g(l12264_th3)
    return (((t6692_g))(t12274_ar))(t12273_ar)
end
    l12414_canonicalize_clause = (t12276_a) -> begin
    @nospecialize t12276_a
        return (t12277_a) -> begin
    @nospecialize t12277_a
            t12278_lv = ((t2146_g))(t12276_a)
            l12279_avs = getfield((t12278_lv), 1)
            l12280_bimp = getfield((t12278_lv), 2)
            t12281_tryr = nothing
            try
                t12281_tryr = ((t2143_g))(l12280_bimp)
            catch t12283_exn
                if !(t12283_exn isa MLException); rethrow(); end
                t12282_tryd = false
                if !t12282_tryd
                    if ((t12283_exn) isa HolError)
                        t12281_tryr = (l12229_t_tm, l12280_bimp)
                        t12282_tryd = true
                    end
                end
                if !t12282_tryd; rethrow(); end
            end
            t12284_lv = t12281_tryr
            l12285_ant = getfield((t12284_lv), 1)
            l12286_con = getfield((t12284_lv), 2)
            t12287_lv = ((t1829_g))(l12286_con)
            l12288_rel = getfield((t12287_lv), 1)
            l12289_xargs = getfield((t12287_lv), 2)
            l12290_plis = t842_g(t12277_a, l12289_xargs)
            t12291_lv = (((l12251_calculate_simp_sequence))(l12279_avs))(l12290_plis)
            l12292_yes = getfield((t12291_lv), 1)
            l12293_no = getfield((t12291_lv), 2)
            t12294_ar = (((t339_g))(ml_snd))(l12292_yes)
            t12295_ar = (((t289_g))(t764_g))(t12294_ar)
            t12296_ar = (((t301_g))(ml_not))(t12295_ar)
            l12297_nvs = t640_g(t12296_ar, l12279_avs)
            l12318_SPEC_CLAUSE = (t12298_a) -> begin
    @nospecialize t12298_a
                l12299_c5 = concl(t12298_a)
                t12300_ar = ((t1872_g))(l12299_c5)
                l12301_nvs_ = t1862_g(t12300_ar, l12297_nvs)
                t12302_ar = (((t301_g))(t1812_g))(rand)
                t12303_ar = ((t632_g))(l12297_nvs)
                t12304_ar = ((t632_g))(t12277_a)
                t12305_ar = ml_iadd(t12304_ar, t12303_ar)
                l12306_bod = t431_g(t12305_ar, t12302_ar, l12299_c5)
                t12307_ar = t842_g(l12301_nvs_, l12297_nvs)
                t12308_tp = vsubst(t12307_ar, l12306_bod)
                t12309_ar = (l12301_nvs_, t12308_tp)
                t12310_tp = t6789_g(t12309_ar)
                t12311_ar = (t12277_a, t12310_tp)
                l12312_c5_ = t6789_g(t12311_ar)
                t12313_ar = ASSUME(l12299_c5)
                t12314_ar = t5882_g(l12299_c5, l12312_c5_)
                t12315_ar = EQ_MP(t12314_ar, t12313_ar)
                t12316_ar = (((t339_g))(ml_snd))(l12290_plis)
                t12317_ar = t6823_g(t12316_ar, t12315_ar)
    return t6823_g(l12297_nvs, t12317_ar)
end
            t12319_ifr = nothing
            if (((t2142_g))(l12280_bimp))
                t12320_ar = ml_append_list(l12292_yes, l12293_no)
                t12321_ar = ((t268_g))(t6505_g)
                t12322_ar = (((t301_g))(t12321_ar))(mk_eq)
                l12323_atm = t450_g(t12322_ar, t12320_ar, l12285_ant)
                t12324_ar = ASSUME(l12323_atm)
                t12325_lv = t561_g(t6602_g, l12290_plis, t12324_ar)
                l12326_ths = getfield((t12325_lv), 1)
                l12327_tth = getfield((t12325_lv), 2)
                l12332_thl = (((t339_g))((t12328_a) -> begin
    @nospecialize t12328_a
    return t684_g((t12329_a) -> begin
    @nospecialize t12329_a
                        t12330_ar = concl(t12329_a)
                        t12331_ar = ((t5818_g))(t12330_ar)
    return ml_eq(t12331_ar, t12328_a)
end, l12326_ths)
end))(t12277_a)
                t12333_ar = ASSUME(t12276_a)
                t12334_ar = t6823_g(l12279_avs, t12333_ar)
                l12335_th0 = (((t6613_g))(t12334_ar))(l12327_tth)
                t12336_ar = REFL(l12288_rel)
                t12337_ar = ((t268_g))(MK_COMB)
                t12338_ar = ((t289_g))(t12337_ar)
                l12339_th1 = t463_g(t12338_ar, l12332_thl, t12336_ar)
                t12340_ar = t5870_g(l12339_th1)
                l12341_th2 = EQ_MP(t12340_ar, l12335_th0)
                t12342_ar = (((t6650_g))(l12323_atm))(l12341_th2)
                l12343_th3 = INST(l12292_yes, t12342_ar)
                t12344_ar = concl(l12343_th3)
                t12345_ar = ((t5817_g))(t12344_ar)
                t12346_ar = ((t632_g))(l12292_yes)
                l12347_tm4 = t431_g(t12346_ar, rand, t12345_ar)
                t12348_ar = ASSUME(l12347_tm4)
                t12349_ar = (((t301_g))(t6508_g))(REFL)
                t12350_ar = (((t301_g))(t12349_ar))(ml_fst)
                l12351_th4 = t450_g(t12350_ar, l12292_yes, t12348_ar)
                t12352_ar = (((t6613_g))(l12343_th3))(l12351_th4)
                t12353_ar = (((t6650_g))(l12347_tm4))(t12352_ar)
                t12354_ar = (((t6920_g))(l12297_nvs))(t12353_ar)
                l12355_th5 = (((t6920_g))(t12277_a))(t12354_ar)
                l12356_th6 = ((l12318_SPEC_CLAUSE))(l12355_th5)
                t12357_ar = ASSUME(l12285_ant)
                t12358_ar = (((t301_g))(t6508_g))(REFL)
                t12359_ar = (((t301_g))(t12358_ar))(ml_snd)
                l12360_th7 = t450_g(t12359_ar, l12293_no, t12357_ar)
                t12361_ar = (((t6613_g))(l12356_th6))(l12360_th7)
                t12362_ar = (((t6650_g))(l12285_ant))(t12361_ar)
                l12363_th8 = (((t6920_g))(l12279_avs))(t12362_ar)
                t12364_ar = t6670_g(l12363_th8)
                t12365_ar = t6670_g(l12355_th5)
                t12319_ifr = (((t6692_g))(t12365_ar))(t12364_ar)
            else
                t12366_ar = ml_append_list(l12292_yes, l12293_no)
                t12367_ar = (((t339_g))(mk_eq))(t12366_ar)
                l12368_atm = ((t6506_g))(t12367_ar)
                t12369_ar = ASSUME(l12368_atm)
                l12370_ths = ((t6609_g))(t12369_ar)
                l12375_thl = (((t339_g))((t12371_a) -> begin
    @nospecialize t12371_a
    return t684_g((t12372_a) -> begin
    @nospecialize t12372_a
                        t12373_ar = concl(t12372_a)
                        t12374_ar = ((t5818_g))(t12373_ar)
    return ml_eq(t12374_ar, t12371_a)
end, l12370_ths)
end))(t12277_a)
                t12376_ar = ASSUME(t12276_a)
                l12377_th0 = t6823_g(l12279_avs, t12376_ar)
                t12378_ar = REFL(l12288_rel)
                t12379_ar = ((t268_g))(MK_COMB)
                t12380_ar = ((t289_g))(t12379_ar)
                l12381_th1 = t463_g(t12380_ar, l12375_thl, t12378_ar)
                t12382_ar = t5870_g(l12381_th1)
                l12383_th2 = EQ_MP(t12382_ar, l12377_th0)
                t12384_ar = (((t6650_g))(l12368_atm))(l12383_th2)
                l12385_th3 = INST(l12292_yes, t12384_ar)
                t12386_ar = concl(l12385_th3)
                t12387_ar = ((t5817_g))(t12386_ar)
                t12388_ar = ((t632_g))(l12292_yes)
                l12389_tm4 = t431_g(t12388_ar, rand, t12387_ar)
                t12390_ar = ASSUME(l12389_tm4)
                t12391_ar = (((t301_g))(t6508_g))(REFL)
                t12392_ar = (((t301_g))(t12391_ar))(ml_fst)
                l12393_th4 = t450_g(t12392_ar, l12292_yes, t12390_ar)
                t12394_ar = (((t6613_g))(l12385_th3))(l12393_th4)
                t12395_ar = (((t6650_g))(l12389_tm4))(t12394_ar)
                t12396_ar = (((t6920_g))(l12297_nvs))(t12395_ar)
                l12397_th5 = (((t6920_g))(t12277_a))(t12396_ar)
                l12398_th6 = ((l12318_SPEC_CLAUSE))(l12397_th5)
                t12399_ar = (((t301_g))(REFL))(ml_snd)
                t12400_ar = (((t339_g))(t12399_ar))(l12293_no)
                l12401_th7 = t476_g(t6508_g, t12400_ar)
                t12402_ar = (((t6613_g))(l12398_th6))(l12401_th7)
                l12403_th8 = (((t6920_g))(l12279_avs))(t12402_ar)
                t12404_ar = t6670_g(l12403_th8)
                t12405_ar = t6670_g(l12397_th5)
                t12319_ifr = (((t6692_g))(t12405_ar))(t12404_ar)
            end
            l12406_eth = t12319_ifr
            t12407_ar = concl(l12406_eth)
            t12408_ar = rand(t12407_ar)
            t12409_ar = (((t301_g))(t1812_g))(rand)
            t12410_ar = ((t632_g))(t12277_a)
            l12411_ftm = t431_g(t12410_ar, t12409_ar, t12408_ar)
            t12412_ar = ((l12275_FORALL_IMPS_CONV))(l12411_ftm)
            t12413_ar = t450_g(t7328_g, t12277_a, t12412_ar)
    return TRANS(l12406_eth, t12413_ar)
end
end
    l12485_canonicalize_clauses = (t12415_a) -> begin
    @nospecialize t12415_a
        l12416_concls = (((t339_g))(l12172_getconcl))(t12415_a)
        l12417_uncs = (((t339_g))(t1829_g))(l12416_concls)
        t12418_ar = (((t301_g))(t777_g))(ml_fst)
        l12419_rels = t450_g(t12418_ar, l12417_uncs, NIL)
        t12420_ar = (((t289_g))(t816_g))(l12417_uncs)
        l12421_xargs = (((t339_g))(t12420_ar))(l12419_rels)
        l12422_closed = ((t6506_g))(t12415_a)
        l12423_avoids = ((t1872_g))(l12422_closed)
        t12424_ar = t476_g(ml_curried(ml_append_list, 2), l12421_xargs)
        t12425_ar = (((t339_g))(type_of))(t12424_ar)
        l12426_flargs = ((((t2373_g))("a"))(l12423_avoids))(t12425_ar)
        t12427_ar = t865_g(l12421_xargs, l12426_flargs)
        l12428_zargs = t842_g(l12419_rels, t12427_ar)
        l12432_cargs = (((t339_g))((t12429_a) -> begin
    @nospecialize t12429_a
            l12430_r = getfield((t12429_a), 1)
            l12431_a = getfield((t12429_a), 2)
    return t816_g(l12430_r, l12428_zargs)
end))(l12417_uncs)
        l12433_cthms = t384_g(l12414_canonicalize_clause, t12415_a, l12432_cargs)
        t12434_ar = (((t301_g))(rand))(concl)
        l12435_pclauses = (((t339_g))(t12434_ar))(l12433_cthms)
        l12442_collectclauses = (t12436_a) -> begin
    @nospecialize t12436_a
            t12437_ar = (((t339_g))(ml_fst))(l12417_uncs)
            t12438_ar = t842_g(t12437_ar, l12435_pclauses)
    return t669_g((t12439_a) -> begin
    @nospecialize t12439_a
                t12440_ar = ml_fst(t12439_a)
                t12441_ifr = nothing
                if (ml_eq(t12440_ar, t12436_a))
                    t12441_ifr = ml_snd(t12439_a)
                else
                    t12441_ifr = t266_g(nothing)
                end
    return t12441_ifr
end, t12438_ar)
end
        l12443_clausell = (((t339_g))(l12442_collectclauses))(l12419_rels)
        l12444_cclausel = (((t339_g))(t6506_g))(l12443_clausell)
        l12445_cclauses = ((t6506_g))(l12444_cclausel)
        l12446_oclauses = ((t6506_g))(l12435_pclauses)
        t12447_cell = MLRef(nothing)
        t12447_cell[] = (t12448_a) -> begin
    @nospecialize t12448_a
            return (t12449_a) -> begin
    @nospecialize t12449_a
                t12450_ifr = nothing
                if (((t2139_g))(t12449_a))
                    t12451_lv = ((t2140_g))(t12449_a)
                    l12452_l = getfield((t12451_lv), 1)
                    l12453_r = getfield((t12451_lv), 2)
                    t12454_lv = (((t12447_cell[]))(t12448_a))(l12452_l)
                    l12455_lth = getfield((t12454_lv), 1)
                    l12456_ths_ = getfield((t12454_lv), 2)
                    t12457_lv = (((t12447_cell[]))(l12456_ths_))(l12453_r)
                    l12458_rth = getfield((t12457_lv), 1)
                    l12459_ths__ = getfield((t12457_lv), 2)
                    t12460_tp = (((t6508_g))(l12455_lth))(l12458_rth)
                    t12450_ifr = (t12460_tp, l12459_ths__)
                else
                    t12461_tp = t332_g(t12448_a)
                    t12462_tp = t325_g(t12448_a)
                    t12450_ifr = (t12462_tp, t12461_tp)
                end
    return t12450_ifr
end
end
        t12463_ar = ASSUME(l12446_oclauses)
        l12464_oths = ((t6609_g))(t12463_ar)
        t12465_ar = ASSUME(l12445_cclauses)
        l12466_cths = ((t6609_g))(t12465_ar)
        t12467_ar = t708_g(l12443_clausell)
        t12468_bl = ml_eq(t12467_ar, l12435_pclauses)
        t12469_br = false
        if t12468_bl
            t12470_ar = (((t339_g))(concl))(l12464_oths)
            t12471_bl = ml_eq(t12470_ar, l12435_pclauses)
            t12472_br = false
            if t12471_bl
                t12473_ar = (((t339_g))(concl))(l12466_cths)
                t12472_br = ml_eq(t12473_ar, l12435_pclauses)
            end
            t12469_br = t12472_br
        end
        t12474_ifr = nothing
        if (t12469_br)
            t12475_ar = (((t12447_cell[]))(l12464_oths))(l12445_cclauses)
            t12476_ar = ml_fst(t12475_ar)
            t12477_ar = (((t12447_cell[]))(l12466_cths))(l12446_oclauses)
            t12478_ar = ml_fst(t12477_ar)
            t12474_ifr = DEDUCT_ANTISYM_RULE(t12478_ar, t12476_ar)
        else
            t12479_ar = mk_eq((l12446_oclauses, l12445_cclauses))
            t12474_ifr = ((l12173_CONJ_ACI_RULE))(t12479_ar)
        end
        l12480_eth = t12474_ifr
        t12481_ar = t476_g(t7316_g, l12433_cthms)
        l12482_pth = TRANS(t12481_ar, l12480_eth)
        t12483_ar = (((t339_g))(l12228_AND_IMPS_CONV))(l12444_cclausel)
        t12484_ar = t476_g(t7316_g, t12483_ar)
    return TRANS(l12482_pth, t12484_ar)
end
    l12644_derive_canon_inductive_relations = (t12486_a) -> begin
    @nospecialize t12486_a
        l12487_closed = ((t6506_g))(t12486_a)
        l12488_clauses = ((t2141_g))(l12487_closed)
        t12489_ar = (((t339_g))(t2146_g))(l12488_clauses)
        t12490_lv = t855_g(t12489_ar)
        l12491_vargs = getfield((t12490_lv), 1)
        l12492_bodies = getfield((t12490_lv), 2)
        t12493_ar = (((t339_g))(t2143_g))(l12492_bodies)
        t12494_lv = t855_g(t12493_ar)
        l12495_ants = getfield((t12494_lv), 1)
        l12496_concs = getfield((t12494_lv), 2)
        t12497_ar = ((t441_g))(rator)
        l12498_rels = (((t339_g))(t12497_ar))(l12496_concs)
        l12499_avoids = ((t1872_g))(l12487_closed)
        l12500_rels_ = t1862_g(l12499_avoids, l12498_rels)
        l12501_crels = t842_g(l12500_rels_, l12498_rels)
        l12502_prime_fn = ((t1894_g))(l12501_crels)
        l12503_closed_ = ((l12502_prime_fn))(l12487_closed)
        l12515_mk_def = (t12504_a) -> begin
    @nospecialize t12504_a
            return (t12505_a) -> begin
    @nospecialize t12505_a
                t12506_tp = ((l12502_prime_fn))(t12505_a)
                t12507_ar = (l12503_closed_, t12506_tp)
                t12508_tp = ((t6612_g))(t12507_ar)
                t12509_ar = (l12500_rels_, t12508_tp)
                t12510_tp = t6789_g(t12509_ar)
                t12511_ar = (t12504_a, t12510_tp)
                t12512_tp = t1824_g(t12511_ar)
                t12513_tp = t441_g(rator, t12505_a)
                t12514_ar = (t12513_tp, t12512_tp)
    return mk_eq(t12514_ar)
end
end
        l12516_deftms = t384_g(l12515_mk_def, l12491_vargs, l12496_concs)
        t12517_ar = (((t339_g))(ASSUME))(l12516_deftms)
        l12518_defthms = t384_g(l12190_HALF_BETA_EXPAND, l12491_vargs, t12517_ar)
        l12530_mk_ind = (t12519_a) -> begin
    @nospecialize t12519_a
            return (t12520_a) -> begin
    @nospecialize t12520_a
                t12521_ar = ((t6839_g))(t12520_a)
                t12522_ar = ((t6735_g))(t12521_ar)
                l12523_th1 = ml_fst(t12522_ar)
                t12524_ar = concl(l12523_th1)
                l12525_ant = ((t5817_g))(t12524_ar)
                t12526_ar = t6678_g(l12523_th1)
                l12527_th2 = t6823_g(l12500_rels_, t12526_ar)
                t12528_ar = t6678_g(l12527_th2)
                t12529_ar = (((t6650_g))(l12525_ant))(t12528_ar)
    return (((t6920_g))(t12519_a))(t12529_ar)
end
end
        l12531_indthms = t384_g(l12530_mk_ind, l12491_vargs, l12518_defthms)
        l12532_indthmr = t476_g(t6508_g, l12531_indthms)
        t12533_ar = (((t6650_g))(l12503_closed_))(l12532_indthmr)
        l12534_indthm = (((t6920_g))(l12500_rels_))(t12533_ar)
        l12541_mconcs = t384_g((t12535_a) -> begin
    @nospecialize t12535_a
            return (t12536_a) -> begin
    @nospecialize t12536_a
                t12537_tp = ((l12502_prime_fn))(t12536_a)
                t12538_ar = (t12536_a, t12537_tp)
                t12539_tp = ((t6612_g))(t12538_ar)
                t12540_ar = (t12535_a, t12539_tp)
    return t6789_g(t12540_ar)
end
end, l12491_vargs, l12495_ants)
        t12542_tp = ((t6506_g))(l12541_mconcs)
        t12543_tp = concl(l12532_indthmr)
        t12544_ar = (t12543_tp, t12542_tp)
        l12545_monotm = ((t6612_g))(t12544_ar)
        t12546_tp = t6789_g((l12500_rels_, l12545_monotm))
        t12547_ar = (l12498_rels, t12546_tp)
        t12548_ar = t6789_g(t12547_ar)
        l12549_monothm = ASSUME(t12548_ar)
        l12550_closthm = ASSUME(l12503_closed_)
        t12551_ar = t6823_g(l12500_rels_, l12534_indthm)
        t12552_ar = (((t6613_g))(t12551_ar))(l12550_closthm)
        t12553_ar = ((t6839_g))(l12549_monothm)
        t12554_ar = (((t6613_g))(t12553_ar))(t12552_ar)
        l12555_monothms = ((t6609_g))(t12554_ar)
        l12556_closthms = ((t6609_g))(l12550_closthm)
        l12576_prove_rule = (t12557_a) -> begin
    @nospecialize t12557_a
            return (t12558_a) -> begin
    @nospecialize t12558_a
                l12559_cth = getfield((t12558_a), 1)
                l12560_dth = getfield((t12558_a), 2)
                t12561_ar = concl(t12557_a)
                t12562_lv = ((t2146_g))(t12561_ar)
                l12563_avs = getfield((t12562_lv), 1)
                l12564_bod = getfield((t12562_lv), 2)
                t12565_ar = t6823_g(l12563_avs, l12559_cth)
                t12566_ar = t6823_g(l12563_avs, t12557_a)
                l12567_th1 = (((t6760_g))(t12566_ar))(t12565_ar)
                t12568_ar = t6678_g(l12567_th1)
                t12569_ar = (((t6650_g))(l12503_closed_))(t12568_ar)
                l12570_th2 = (((t6920_g))(l12500_rels_))(t12569_ar)
                t12571_ar = t6823_g(l12563_avs, l12560_dth)
                t12572_ar = t5870_g(t12571_ar)
                l12573_th3 = EQ_MP(t12572_ar, l12570_th2)
                t12574_ar = ((t5817_g))(l12564_bod)
                t12575_ar = (((t6650_g))(t12574_ar))(l12573_th3)
    return (((t6920_g))(l12563_avs))(t12575_ar)
end
end
        t12577_ar = t842_g(l12556_closthms, l12518_defthms)
        l12578_rulethms = t384_g(l12576_prove_rule, l12555_monothms, t12577_ar)
        l12579_rulethm = t476_g(t6508_g, l12578_rulethms)
        t12580_ar = ((t268_g))(t1824_g)
        l12581_dtms = t384_g(t12580_ar, l12491_vargs, l12495_ants)
        t12582_ar = t842_g(l12581_dtms, l12498_rels)
        l12583_double_fn = ((t1894_g))(t12582_ar)
        l12610_mk_unbetas = (t12584_a) -> begin
    @nospecialize t12584_a
            return (t12585_a) -> begin
    @nospecialize t12585_a
                t12586_lv = ((t2146_g))(t12584_a)
                l12587_avs = getfield((t12586_lv), 1)
                l12588_bod = getfield((t12586_lv), 2)
                t12589_lv = dest_comb(l12588_bod)
                l12590_il = getfield((t12589_lv), 1)
                l12591_r = getfield((t12589_lv), 2)
                t12592_lv = dest_comb(l12590_il)
                l12593_i = getfield((t12592_lv), 1)
                l12594_l = getfield((t12592_lv), 2)
                t12595_ar = REFL(t12585_a)
                l12596_bth = (((t12128_g))(l12587_avs))(t12595_ar)
                t12597_ar = (((t5853_g))(l12593_i))(l12596_bth)
                l12598_munb = t5860_g(t12597_ar, l12591_r)
                t12599_tp = ((l12583_double_fn))(l12594_l)
                t12600_ar = (l12593_i, t12599_tp)
                t12601_ar = mk_comb(t12600_ar)
                l12602_iunb = (((t5853_g))(t12601_ar))(l12596_bth)
                t12603_ar = mk_comb((l12593_i, l12591_r))
                l12604_junb = (((t5853_g))(t12603_ar))(l12596_bth)
                l12605_quantify = (((t450_g))(t7328_g))(l12587_avs)
                t12606_tp = ((l12605_quantify))(l12604_junb)
                t12607_tp = ((l12605_quantify))(l12602_iunb)
                t12608_tp = (t12607_tp, t12606_tp)
                t12609_tp = ((l12605_quantify))(l12598_munb)
    return (t12609_tp, t12608_tp)
end
end
        l12611_unths = t384_g(l12610_mk_unbetas, l12488_clauses, l12581_dtms)
        t12612_ar = (((t339_g))(ml_fst))(l12611_unths)
        t12613_ar = t476_g(t7316_g, t12612_ar)
        t12614_ar = t5870_g(t12613_ar)
        l12615_irthm = EQ_MP(t12614_ar, l12579_rulethm)
        t12616_ar = t6823_g(l12581_dtms, l12549_monothm)
        t12617_ar = t6823_g(l12498_rels, t12616_ar)
        l12618_mrthm = (((t6613_g))(t12617_ar))(l12615_irthm)
        t12619_ar = (((t301_g))(ml_fst))(ml_snd)
        t12620_ar = (((t339_g))(t12619_ar))(l12611_unths)
        t12621_ar = t476_g(t7316_g, t12620_ar)
        t12622_ar = t5870_g(t12621_ar)
        l12623_imrth = EQ_MP(t12622_ar, l12618_mrthm)
        t12624_ar = t6823_g(l12581_dtms, l12534_indthm)
        l12625_ifthm = (((t6613_g))(t12624_ar))(l12623_imrth)
        t12626_ar = (((t301_g))(ml_snd))(ml_snd)
        t12627_ar = (((t339_g))(t12626_ar))(l12611_unths)
        t12628_ar = t476_g(t7316_g, t12627_ar)
        l12629_fthm = EQ_MP(t12628_ar, l12625_ifthm)
        l12638_mk_case = (t12630_a) -> begin
    @nospecialize t12630_a
            return (t12631_a) -> begin
    @nospecialize t12631_a
                t12632_ar = concl(t12630_a)
                t12633_ar = ((t2146_g))(t12632_ar)
                l12634_avs = ml_fst(t12633_ar)
                t12635_ar = ((t6839_g))(t12631_a)
                t12636_ar = ((t6839_g))(t12630_a)
                t12637_ar = (((t6692_g))(t12636_ar))(t12635_ar)
    return (((t6920_g))(l12634_avs))(t12637_ar)
end
end
        t12639_ar = ((t6609_g))(l12579_rulethm)
        t12640_ar = ((t6609_g))(l12629_fthm)
        t12641_ar = t384_g(l12638_mk_case, t12640_ar, t12639_ar)
        l12642_casethm = t476_g(t6508_g, t12641_ar)
        t12643_ar = (((t6508_g))(l12534_indthm))(l12642_casethm)
    return (((t6508_g))(l12579_rulethm))(t12643_ar)
end
    l12855_derive_canon_coinductive_relations = (t12645_a) -> begin
    @nospecialize t12645_a
        l12646_closed = ((t6506_g))(t12645_a)
        l12647_clauses = ((t2141_g))(l12646_closed)
        t12648_ar = (((t339_g))(t2146_g))(l12647_clauses)
        t12649_lv = t855_g(t12648_ar)
        l12650_vargs = getfield((t12649_lv), 1)
        l12651_bodies = getfield((t12649_lv), 2)
        t12652_ar = (((t339_g))(t2143_g))(l12651_bodies)
        t12653_lv = t855_g(t12652_ar)
        l12654_ants = getfield((t12653_lv), 1)
        l12655_concs = getfield((t12653_lv), 2)
        t12656_ar = ((t441_g))(rator)
        l12657_rels = (((t339_g))(t12656_ar))(l12655_concs)
        l12658_avoids = ((t1872_g))(l12646_closed)
        l12659_rels_ = t1862_g(l12658_avoids, l12657_rels)
        l12660_crels = t842_g(l12659_rels_, l12657_rels)
        l12661_prime_fn = ((t1894_g))(l12660_crels)
        t12662_ar = t842_g(l12654_ants, l12655_concs)
        t12672_ar = t384_g((t12663_a) -> begin
    @nospecialize t12663_a
            return (t12664_a) -> begin
    @nospecialize t12664_a
                l12665_t = getfield((t12664_a), 1)
                l12666_c = getfield((t12664_a), 2)
                t12667_tp = ((l12661_prime_fn))(l12665_t)
                t12668_tp = ((l12661_prime_fn))(l12666_c)
                t12669_ar = (t12668_tp, t12667_tp)
                t12670_tp = ((t6612_g))(t12669_ar)
                t12671_ar = (t12663_a, t12670_tp)
    return t6789_g(t12671_ar)
end
end, l12650_vargs, t12662_ar)
        l12673_closed_ = ((t6506_g))(t12672_ar)
        l12685_mk_def = (t12674_a) -> begin
    @nospecialize t12674_a
            return (t12675_a) -> begin
    @nospecialize t12675_a
                t12676_tp = ((l12661_prime_fn))(t12675_a)
                t12677_ar = (l12673_closed_, t12676_tp)
                t12678_tp = ((t6505_g))(t12677_ar)
                t12679_ar = (l12659_rels_, t12678_tp)
                t12680_tp = t6932_g(t12679_ar)
                t12681_ar = (t12674_a, t12680_tp)
                t12682_tp = t1824_g(t12681_ar)
                t12683_tp = t441_g(rator, t12675_a)
                t12684_ar = (t12683_tp, t12682_tp)
    return mk_eq(t12684_ar)
end
end
        l12686_deftms = t384_g(l12685_mk_def, l12650_vargs, l12655_concs)
        t12687_ar = (((t339_g))(ASSUME))(l12686_deftms)
        l12688_defthms = t384_g(l12190_HALF_BETA_EXPAND, l12650_vargs, t12687_ar)
        l12689_closthm = ASSUME(l12673_closed_)
        l12702_mk_coind = (t12690_a) -> begin
    @nospecialize t12690_a
            return (t12691_a) -> begin
    @nospecialize t12691_a
                l12692_con = getfield((t12691_a), 1)
                l12693_dth = getfield((t12691_a), 2)
                l12694_pcon = ((l12661_prime_fn))(l12692_con)
                t12695_ar = ASSUME(l12694_pcon)
                t12696_ar = (((t6508_g))(l12689_closthm))(t12695_ar)
                l12697_th1 = t450_g(t6974_g, l12659_rels_, t12696_ar)
                t12698_ar = t6823_g(t12690_a, l12693_dth)
                t12699_ar = t5870_g(t12698_ar)
                t12700_ar = EQ_MP(t12699_ar, l12697_th1)
                t12701_ar = (((t6650_g))(l12694_pcon))(t12700_ar)
    return (((t6920_g))(t12690_a))(t12701_ar)
end
end
        t12703_ar = t842_g(l12655_concs, l12688_defthms)
        t12704_ar = t384_g(l12702_mk_coind, l12650_vargs, t12703_ar)
        l12705_coindthmr = t476_g(t6508_g, t12704_ar)
        t12706_ar = (((t6650_g))(l12673_closed_))(l12705_coindthmr)
        l12707_coindthm = (((t6920_g))(l12659_rels_))(t12706_ar)
        l12714_mconcs = t384_g((t12708_a) -> begin
    @nospecialize t12708_a
            return (t12709_a) -> begin
    @nospecialize t12709_a
                t12710_tp = ((l12661_prime_fn))(t12709_a)
                t12711_ar = (t12709_a, t12710_tp)
                t12712_tp = ((t6612_g))(t12711_ar)
                t12713_ar = (t12708_a, t12712_tp)
    return t6789_g(t12713_ar)
end
end, l12650_vargs, l12654_ants)
        l12721_sconcs = t384_g((t12715_a) -> begin
    @nospecialize t12715_a
            return (t12716_a) -> begin
    @nospecialize t12716_a
                t12717_tp = ((l12661_prime_fn))(t12716_a)
                t12718_ar = (t12716_a, t12717_tp)
                t12719_tp = ((t6612_g))(t12718_ar)
                t12720_ar = (t12715_a, t12719_tp)
    return t6789_g(t12720_ar)
end
end, l12650_vargs, l12655_concs)
        t12722_tp = ((t6506_g))(l12714_mconcs)
        t12723_tp = ((t6506_g))(l12721_sconcs)
        t12724_ar = (t12723_tp, t12722_tp)
        l12725_monotm = ((t6612_g))(t12724_ar)
        t12726_tp = t6789_g((l12659_rels_, l12725_monotm))
        t12727_ar = (l12657_rels, t12726_tp)
        t12728_ar = t6789_g(t12727_ar)
        l12729_monothm = ASSUME(t12728_ar)
        t12730_ar = t6823_g(l12659_rels_, l12729_monothm)
        l12731_monothm_ = t6823_g(l12657_rels, t12730_ar)
        t12732_cell = MLRef(nothing)
        t12732_cell[] = (t12733_a) -> begin
    @nospecialize t12733_a
            return (t12734_a) -> begin
    @nospecialize t12734_a
                return (t12735_a) -> begin
    @nospecialize t12735_a
                    t12736_scrut = t12733_a
                    t12737_m = nothing
                    t12738_md = false
                    if !t12738_md
                        if ((t12736_scrut) isa PNil)
                            t12737_m = t6468_g(t12734_a, t12735_a)
                            t12738_md = true
                        end
                    end
                    if !t12738_md
                        l12740_v = nothing
                        l12739_ovs = nothing
                        if ((t12736_scrut) isa PCons)
                            l12740_v = getfield((t12736_scrut), :head)
                            l12739_ovs = getfield((t12736_scrut), :tail)
                            t12741_ar = concl(t12734_a)
                            t12742_lv = ((t2148_g))(t12741_ar)
                            l12743_v_ = getfield((t12742_lv), 1)
                            l12744_bod = getfield((t12742_lv), 2)
                            t12745_ar = ASSUME(l12744_bod)
                            t12746_ar = ((((t12732_cell[]))(l12739_ovs))(t12745_ar))(t12735_a)
                            t12737_m = (((t6983_g))((l12743_v_, t12734_a)))(t12746_ar)
                            t12738_md = true
                        end
                    end
                    if !t12738_md
                        throw(Match_failure("ind_defs.ml", 296, 6))
                    end
    return t12737_m
end
end
end
        l12777_prove_unfold = (t12747_a) -> begin
    @nospecialize t12747_a
            return (t12748_a) -> begin
    @nospecialize t12748_a
                return (t12749_a) -> begin
    @nospecialize t12749_a
                    t12750_ar = t6823_g(t12748_a, t12749_a)
                    t12751_ar = concl(t12750_ar)
                    l12752_rtm = ((t5818_g))(t12751_ar)
                    t12753_ar = t6823_g(t12748_a, t12749_a)
                    t12754_ar = ((t6735_g))(t12753_ar)
                    t12755_ar = ml_fst(t12754_ar)
                    l12756_th0 = t6678_g(t12755_ar)
                    t12757_ar = concl(l12756_th0)
                    t12758_ar = ((t2149_g))(t12757_ar)
                    l12759_bod = ml_snd(t12758_ar)
                    t12760_ar = ASSUME(l12759_bod)
                    t12761_lv = t6602_g(t12760_ar)
                    l12762_cth = getfield((t12761_lv), 1)
                    l12763_rth = getfield((t12761_lv), 2)
                    t12764_ar = ((t6609_g))(l12762_cth)
                    t12765_ar = t366_g(t12747_a, t12764_ar)
                    t12766_ar = t6823_g(t12748_a, t12765_ar)
                    l12767_th1 = (((t6613_g))(t12766_ar))(l12763_rth)
                    t12768_ar = t6823_g(l12659_rels_, l12707_coindthm)
                    t12769_ar = (((t6613_g))(t12768_ar))(l12762_cth)
                    l12770_th2 = (((t6613_g))(l12731_monothm_))(t12769_ar)
                    t12771_ar = ((t6609_g))(l12770_th2)
                    t12772_ar = t366_g(t12747_a, t12771_ar)
                    t12773_ar = t6823_g(t12748_a, t12772_ar)
                    l12774_th3 = (((t6613_g))(t12773_ar))(l12767_th1)
                    t12775_ar = ((((t12732_cell[]))(l12659_rels_))(l12756_th0))(l12774_th3)
                    t12776_ar = (((t6650_g))(l12752_rtm))(t12775_ar)
    return (((t6920_g))(t12748_a))(t12776_ar)
end
end
end
        t12778_ar = ((t632_g))(l12647_clauses)
        t12779_ar = ml_isub(t12778_ar, 1)
        t12780_ar = t584_g(0, t12779_ar)
        t12781_ar = t842_g(t12780_ar, l12650_vargs)
        l12786_unfoldthms = t384_g((t12782_a) -> begin
    @nospecialize t12782_a
            l12783_n = getfield((t12782_a), 1)
            l12784_a = getfield((t12782_a), 2)
            return (t12785_a) -> begin
    @nospecialize t12785_a
    return ((((l12777_prove_unfold))(l12783_n))(l12784_a))(t12785_a)
end
end, t12781_ar, l12688_defthms)
        t12787_ar = ((t268_g))(t1824_g)
        l12788_dtms = t384_g(t12787_ar, l12650_vargs, l12654_ants)
        t12789_ar = t842_g(l12788_dtms, l12657_rels)
        l12790_double_fn = ((t1894_g))(t12789_ar)
        l12791_imp_tm = t5809_g("(==>)")
        l12809_mk_unbetas = (t12792_a) -> begin
    @nospecialize t12792_a
            return (t12793_a) -> begin
    @nospecialize t12793_a
                return (t12794_a) -> begin
    @nospecialize t12794_a
                    return (t12795_a) -> begin
    @nospecialize t12795_a
                        t12796_ar = REFL(t12795_a)
                        l12797_bth = (((t12128_g))(t12792_a))(t12796_ar)
                        l12798_quantify = (((t450_g))(t7328_g))(t12792_a)
                        t12799_ar = (((t5853_g))(l12791_imp_tm))(l12797_bth)
                        t12800_ar = t5860_g(t12799_ar, t12794_a)
                        t12801_tp = ((l12798_quantify))(t12800_ar)
                        t12802_ar = ((l12790_double_fn))(t12793_a)
                        t12803_ar = (((t5853_g))(l12791_imp_tm))(l12797_bth)
                        t12804_ar = t5860_g(t12803_ar, t12802_ar)
                        t12805_tp = ((l12798_quantify))(t12804_ar)
                        t12806_ar = mk_comb((l12791_imp_tm, t12794_a))
                        t12807_ar = (((t5853_g))(t12806_ar))(l12797_bth)
                        t12808_tp = ((l12798_quantify))(t12807_ar)
    return (t12808_tp, t12805_tp, t12801_tp)
end
end
end
end
        t12810_ar = t842_g(l12655_concs, l12788_dtms)
        t12811_ar = t842_g(l12650_vargs, l12654_ants)
        l12818_unths = t384_g((t12812_a) -> begin
    @nospecialize t12812_a
            l12813_a = getfield((t12812_a), 1)
            l12814_t = getfield((t12812_a), 2)
            return (t12815_a) -> begin
    @nospecialize t12815_a
                l12816_c = getfield((t12815_a), 1)
                l12817_d = getfield((t12815_a), 2)
    return (((((l12809_mk_unbetas))(l12813_a))(l12814_t))(l12816_c))(l12817_d)
end
end, t12811_ar, t12810_ar)
        l12821_unconj = (t12819_a) -> begin
    @nospecialize t12819_a
            t12820_ar = (((t339_g))(t12819_a))(l12818_unths)
    return t476_g(t7316_g, t12820_ar)
end
        t12822_ar = t476_g(t6508_g, l12786_unfoldthms)
        t12825_ar = ((l12821_unconj))((t12823_a) -> begin
    @nospecialize t12823_a
            l12824_x = getfield((t12823_a), 1)
    return l12824_x
end)
        t12826_ar = t5870_g(t12825_ar)
        l12827_th1 = EQ_MP(t12826_ar, t12822_ar)
        t12828_ar = t6823_g(l12657_rels, l12729_monothm)
        t12829_ar = t6823_g(l12788_dtms, t12828_ar)
        l12830_th2 = (((t6613_g))(t12829_ar))(l12827_th1)
        t12833_ar = ((l12821_unconj))((t12831_a) -> begin
    @nospecialize t12831_a
            l12832_x = getfield((t12831_a), 2)
    return l12832_x
end)
        t12834_ar = t5870_g(t12833_ar)
        l12835_th3 = EQ_MP(t12834_ar, l12830_th2)
        t12836_ar = t6823_g(l12788_dtms, l12707_coindthm)
        l12837_th4 = (((t6613_g))(t12836_ar))(l12835_th3)
        t12840_ar = ((l12821_unconj))((t12838_a) -> begin
    @nospecialize t12838_a
            l12839_x = getfield((t12838_a), 3)
    return l12839_x
end)
        l12841_rulethm = EQ_MP(t12840_ar, l12837_th4)
        l12850_mk_case = (t12842_a) -> begin
    @nospecialize t12842_a
            return (t12843_a) -> begin
    @nospecialize t12843_a
                t12844_ar = concl(t12842_a)
                t12845_ar = ((t2146_g))(t12844_ar)
                l12846_avs = ml_fst(t12845_ar)
                t12847_ar = ((t6839_g))(t12843_a)
                t12848_ar = ((t6839_g))(t12842_a)
                t12849_ar = (((t6692_g))(t12848_ar))(t12847_ar)
    return (((t6920_g))(l12846_avs))(t12849_ar)
end
end
        t12851_ar = ((t6609_g))(l12841_rulethm)
        t12852_ar = t384_g(l12850_mk_case, l12786_unfoldthms, t12851_ar)
        l12853_casethm = t476_g(t6508_g, t12852_ar)
        t12854_ar = (((t6508_g))(l12707_coindthm))(l12853_casethm)
    return (((t6508_g))(l12841_rulethm))(t12854_ar)
end
    l12875_derive_nonschematic_relations = (t12856_a) -> begin
    @nospecialize t12856_a
        return (t12857_a) -> begin
    @nospecialize t12857_a
            return (t12858_a) -> begin
    @nospecialize t12858_a
                l12859_clauses = ((t2141_g))(t12858_a)
                l12860_canonthm = ((l12485_canonicalize_clauses))(l12859_clauses)
                l12861_canonthm_ = t5870_g(l12860_canonthm)
                t12862_ar = concl(l12860_canonthm)
                l12863_pclosed = rand(t12862_ar)
                l12864_pclauses = ((t2141_g))(l12863_pclosed)
                l12865_rawthm = ((t12856_a))(l12864_pclauses)
                t12866_lv = t6602_g(l12865_rawthm)
                l12867_rulethm = getfield((t12866_lv), 1)
                l12868_otherthms = getfield((t12866_lv), 2)
                t12869_lv = t6602_g(l12868_otherthms)
                l12870_indthm = getfield((t12869_lv), 1)
                l12871_casethm = getfield((t12869_lv), 2)
                l12872_rulethm_ = EQ_MP(l12861_canonthm_, l12867_rulethm)
                l12873_indthm_ = (((t12857_a))(l12861_canonthm_))(l12870_indthm)
                t12874_ar = (((t6508_g))(l12873_indthm_))(l12871_casethm)
    return (((t6508_g))(l12872_rulethm_))(t12874_ar)
end
end
end
    t12876_ar = ((t284_g))(t282_g)
    t12877_tp = (((l12875_derive_nonschematic_relations))(l12855_derive_canon_coinductive_relations))(t12876_ar)
    t12881_tp = (((l12875_derive_nonschematic_relations))(l12644_derive_canon_inductive_relations))((t12878_a) -> begin
    @nospecialize t12878_a
        t12879_ar = ((t10225_g))(t12878_a)
        t12880_ar = ((t6261_g))(t12879_ar)
    return ((t6333_g))(t12880_ar)
end)
    t12882_lv = (t12881_tp, t12877_tp)
    l12883_derive_nonschematic_inductive_relations = getfield((t12882_lv), 1)
    l12884_derive_nonschematic_coinductive_relations = getfield((t12882_lv), 2)
    (l12883_derive_nonschematic_inductive_relations, l12884_derive_nonschematic_coinductive_relations)
end
const t12885_g = getfield(t12164_initres, 1)
const t12886_g = getfield(t12164_initres, 2)
# source ind_defs.ml:355:370875
const t12887_g = let
    ml_ref(PCons(t11735_g, PCons(t11737_g, PCons(t11739_g, PCons(t11741_g, PCons(t11751_g, PCons(t11743_g, NIL)))))))
end
# source ind_defs.ml:362:371218
const t12888_g = let
    l12889_imp = t5809_g("(==>)")
    t12890_ar = t5809_g("!p. p ==> p")
    l12891_IMP_REFL = t10223_g(t12890_ar)
    l12907_BACKCHAIN_TAC = (t12892_a) -> begin
    @nospecialize t12892_a
        t12893_ar = (((t301_g))(ml_snd))(t2143_g)
        l12894_match_fn = (((t8158_g))(t12893_ar))(t12892_a)
    return (t12895_a) -> begin
    @nospecialize t12895_a
            l12896_asl = getfield((t12895_a), 1)
            l12897_w = getfield((t12895_a), 2)
            l12898_th1 = ((l12894_match_fn))(l12897_w)
            t12899_ar = concl(l12898_th1)
            t12900_lv = ((t2143_g))(t12899_ar)
            l12901_ant = getfield((t12900_lv), 1)
            l12902_con = getfield((t12900_lv), 2)
    return (t8330_g, PCons((l12896_asl, l12901_ant), NIL), (t12903_a) -> begin
    @nospecialize t12903_a
                return (t12904_a) -> begin
    @nospecialize t12904_a
                    l12905_t = nothing
                    if (((t12904_a) isa PCons) && ((getfield((t12904_a), :tail)) isa PNil))
                        l12905_t = getfield((t12904_a), :head)
                    else
                        throw(Match_failure("ind_defs.ml", 369, 39))
                    end
                    t12906_ar = (((t7437_g))(t12903_a))(l12898_th1)
    return (((t8160_g))(t12906_ar))(l12905_t)
end
end)
end
end
    l12934_MONO_ABS_TAC = (t12908_a) -> begin
    @nospecialize t12908_a
        l12909_asl = getfield((t12908_a), 1)
        l12910_w = getfield((t12908_a), 2)
        t12911_lv = ((t2143_g))(l12910_w)
        l12912_ant = getfield((t12911_lv), 1)
        l12913_con = getfield((t12911_lv), 2)
        t12914_ar = ((t1829_g))(l12913_con)
        l12915_vars = ml_snd(t12914_ar)
        t12916_ar = ((t632_g))(l12915_vars)
        l12917_rnum = ml_isub(t12916_ar, 1)
        t12918_lv = (((t12114_g))(l12917_rnum))(l12912_ant)
        l12919_hd1 = getfield((t12918_lv), 1)
        l12920_args1 = getfield((t12918_lv), 2)
        t12921_lv = (((t12114_g))(l12917_rnum))(l12913_con)
        l12922_hd2 = getfield((t12921_lv), 1)
        l12923_args2 = getfield((t12921_lv), 2)
        t12924_ar = t5839_g(l12919_hd1)
        t12925_ar = ((t289_g))(t5860_g)
        l12926_th1 = t463_g(t12925_ar, l12920_args1, t12924_ar)
        t12927_ar = t5839_g(l12922_hd2)
        t12928_ar = ((t289_g))(t5860_g)
        l12929_th2 = t463_g(t12928_ar, l12920_args1, t12927_ar)
        t12930_tp = (((t5853_g))(l12889_imp))(l12926_th1)
        t12931_ar = (t12930_tp, l12929_th2)
        l12932_th3 = MK_COMB(t12931_ar)
        t12933_ar = ((t10225_g))(l12932_th3)
    return (((t8871_g))(t12933_ar))((l12909_asl, l12910_w))
end
    l12954_APPLY_MONOTAC = (t12935_a) -> begin
    @nospecialize t12935_a
        return (t12936_a) -> begin
    @nospecialize t12936_a
            l12937_asl = getfield((t12936_a), 1)
            l12938_w = getfield((t12936_a), 2)
            t12939_lv = ((t2143_g))(l12938_w)
            l12940_a = getfield((t12939_lv), 1)
            l12941_c = getfield((t12939_lv), 2)
            t12942_ifr = nothing
            if (aconv(l12940_a, l12941_c))
                t12943_ar = (((t6794_g))(l12940_a))(l12891_IMP_REFL)
                t12942_ifr = (((t8859_g))(t12943_ar))((l12937_asl, l12938_w))
            else
                t12944_tryr = nothing
                try
                    t12946_ar = t441_g(rator, l12941_c)
                    t12947_ar = dest_const(t12946_ar)
                    t12944_tryr = ml_fst(t12947_ar)
                catch t12948_exn
                    if !(t12948_exn isa MLException); rethrow(); end
                    t12945_tryd = false
                    if !t12945_tryd
                        if ((t12948_exn) isa HolError)
                            t12944_tryr = ""
                            t12945_tryd = true
                        end
                    end
                    if !t12945_tryd; rethrow(); end
                end
                l12949_cn = t12944_tryr
                t12942_ifr = t695_g((t12950_a) -> begin
    @nospecialize t12950_a
                    l12951_k = getfield((t12950_a), 1)
                    l12952_t = getfield((t12950_a), 2)
                    t12953_ifr = nothing
                    if (ml_eq(l12951_k, l12949_cn))
                        t12953_ifr = ((l12952_t))((l12937_asl, l12938_w))
                    else
                        t12953_ifr = t266_g(nothing)
                    end
    return t12953_ifr
end, t12935_a)
            end
    return t12942_ifr
end
end
    (t12955_a) -> begin
    @nospecialize t12955_a
        t12956_ar = ml_deref(t12887_g)
        l12971_tacs = t450_g((t12957_a) -> begin
    @nospecialize t12957_a
            return (t12958_a) -> begin
    @nospecialize t12958_a
                t12959_ar = concl(t12957_a)
                t12960_ar = t431_g(2, rand, t12959_ar)
                l12961_ft = t441_g(rator, t12960_ar)
                t12962_tryr = nothing
                try
                    t12964_ar = dest_const(l12961_ft)
                    t12962_tryr = ml_fst(t12964_ar)
                catch t12965_exn
                    if !(t12965_exn isa MLException); rethrow(); end
                    t12963_tryd = false
                    if !t12963_tryd
                        if ((t12965_exn) isa HolError)
                            t12962_tryr = ""
                            t12963_tryd = true
                        end
                    end
                    if !t12963_tryd; rethrow(); end
                end
                l12966_c = t12962_tryr
                t12967_ar = ((t8574_g))(t9267_g)
                t12968_ar = ((l12907_BACKCHAIN_TAC))(t12957_a)
                t12969_tp = (((t8548_g))(t12968_ar))(t12967_ar)
                t12970_c = (l12966_c, t12969_tp)
    return PCons(t12970_c, t12958_a)
end
end, t12956_ar, PCons(("", l12934_MONO_ABS_TAC), NIL))
        t12972_ar = ((l12954_APPLY_MONOTAC))(l12971_tacs)
        t12973_ar = ((t8574_g))(t9225_g)
        l12974_MONO_STEP_TAC = (((t8548_g))(t12973_ar))(t12972_ar)
        t12975_ar = ((t11330_g))(NIL)
        t12976_ar = ((t8574_g))(l12974_MONO_STEP_TAC)
    return ((((t8548_g))(t12976_ar))(t12975_ar))(t12955_a)
end
end
# source ind_defs.ml:398:372881
const t12977_g = let
    t12978_ar = ((t8574_g))(t9267_g)
    t12979_ar = (((t8648_g))(t9463_g))(t8694_g)
    t12980_ar = t9477_g(t12979_ar)
    t12981_ar = ((t8574_g))(t9225_g)
    t12982_ar = (((t8548_g))(t12981_ar))(t12980_ar)
    t12983_ar = (((t8548_g))(t12982_ar))(t12978_ar)
    l12984_tac = (((t8548_g))(t12983_ar))(t12888_g)
    l12986_prove_mth = (t12985_a) -> begin
    @nospecialize t12985_a
    return t9927_g((t12985_a, l12984_tac))
end
    (t12987_a) -> begin
    @nospecialize t12987_a
        t12988_ar = hyp(t12987_a)
        t12989_ar = (((t301_g))(ml_not))(is_eq)
        t12990_ar = t640_g(t12989_ar, t12988_ar)
        l12991_mths = t669_g(l12986_prove_mth, t12990_ar)
    return t450_g(t6468_g, l12991_mths, t12987_a)
end
end
# source ind_defs.ml:411:373429
const t12992_g = let
    ml_ref(NIL)
end
# source ind_defs.ml:413:373471
const t12993_g = let
    ml_ref(NIL)
end
# source ind_defs.ml:415:373515
const t12994_initres = let
    t12995_cell = MLRef(nothing)
    t12995_cell[] = (t12996_a) -> begin
    @nospecialize t12996_a
        return (t12997_a) -> begin
    @nospecialize t12997_a
            t12998_ar = frees(t12997_a)
            t12999_ar = t790_g(t12998_ar, t12996_a)
            t13000_bl = ml_eq(t12999_ar, NIL)
            t13001_br = false
            if t13000_bl
                t13002_ar = ((t1829_g))(t12997_a)
                t13003_ar = ml_snd(t13002_ar)
                t13001_br = t592_g(is_var, t13003_ar)
            end
            t13004_ifr = nothing
            if (t13001_br)
                t13004_ifr = t12997_a
            else
                t13005_ar = rator(t12997_a)
                t13004_ifr = (((t12995_cell[]))(t12996_a))(t13005_ar)
            end
    return t13004_ifr
end
end
    l13044_generalize_schematic_variables = (t13006_a) -> begin
    @nospecialize t13006_a
        return (t13007_a) -> begin
    @nospecialize t13007_a
            l13030_generalize_def = (t13008_a) -> begin
    @nospecialize t13008_a
                return (t13009_a) -> begin
    @nospecialize t13009_a
                    t13010_lv = dest_eq(t13008_a)
                    l13011_l = getfield((t13010_lv), 1)
                    l13012_r = getfield((t13010_lv), 2)
                    t13013_lv = dest_var(l13011_l)
                    l13014_lname = getfield((t13013_lv), 1)
                    l13015_lty = getfield((t13013_lv), 2)
                    t13016_ar = (((t301_g))(ml_curried(mk_fun_ty, 2)))(type_of)
                    t13017_tp = t450_g(t13016_ar, t13007_a, l13015_lty)
                    t13018_ar = (l13014_lname, t13017_tp)
                    l13019_l_ = mk_var(t13018_ar)
                    l13020_r_ = t1824_g((t13007_a, l13012_r))
                    l13021_tm_ = mk_eq((l13019_l_, l13020_r_))
                    t13022_ar = ASSUME(l13021_tm_)
                    l13023_th0 = (((t12128_g))(t13007_a))(t13022_ar)
                    t13024_ar = (((t6650_g))(t13008_a))(t13009_a)
                    t13025_ar = concl(l13023_th0)
                    t13026_tp = ((t5818_g))(t13025_ar)
                    t13027_c = (t13026_tp, l13011_l)
                    t13028_ar = PCons(t13027_c, NIL)
                    l13029_th1 = INST(t13028_ar, t13024_ar)
    return (((t6613_g))(l13029_th1))(l13023_th0)
end
end
    return (t13031_a) -> begin
    @nospecialize t13031_a
                t13032_ar = hyp(t13031_a)
                t13033_lv = t653_g(is_eq, t13032_ar)
                l13034_defs = getfield((t13033_lv), 1)
                l13035_others = getfield((t13033_lv), 2)
                l13036_th1 = t450_g(l13030_generalize_def, l13034_defs, t13031_a)
                t13037_ifr = nothing
                if (t13006_a)
                    l13042_others_ = (((t339_g))((t13038_a) -> begin
    @nospecialize t13038_a
                        l13039_fvs = frees(t13038_a)
                        t13040_ar = t6789_g((l13039_fvs, t13038_a))
                        t13041_ar = ASSUME(t13040_ar)
    return t6823_g(l13039_fvs, t13041_ar)
end))(l13035_others)
                    t13043_ar = t450_g(t6468_g, l13042_others_, l13036_th1)
                    t13037_ifr = (((t6920_g))(t13007_a))(t13043_ar)
                else
                    t13037_ifr = l13036_th1
                end
    return t13037_ifr
end
end
end
    l13048_derive_existence = (t13045_a) -> begin
    @nospecialize t13045_a
        t13046_ar = hyp(t13045_a)
        l13047_defs = t640_g(is_eq, t13046_ar)
    return t450_g(t12133_g, l13047_defs, t13045_a)
end
    l13060_make_definitions = (t13049_a) -> begin
    @nospecialize t13049_a
        t13050_ar = hyp(t13049_a)
        l13051_defs = t640_g(is_eq, t13050_ar)
        l13052_dths = (((t339_g))(t8298_g))(l13051_defs)
        t13053_ar = (((t339_g))(t5818_g))(l13051_defs)
        t13054_ar = (((t301_g))(t5818_g))(concl)
        t13055_ar = (((t339_g))(t13054_ar))(l13052_dths)
        l13056_insts = t842_g(t13055_ar, t13053_ar)
        t13057_ar = t450_g(t6650_g, l13051_defs, t13049_a)
        t13058_ar = INST(l13056_insts, t13057_ar)
        t13059_ar = ((t289_g))(t6613_g)
    return t463_g(t13059_ar, l13052_dths, t13058_ar)
end
    l13098_unschematize_clauses = (t13061_a) -> begin
    @nospecialize t13061_a
        l13071_schem = (((t339_g))((t13062_a) -> begin
    @nospecialize t13062_a
            t13063_lv = ((t2146_g))(t13062_a)
            l13064_avs = getfield((t13063_lv), 1)
            l13065_bod = getfield((t13063_lv), 2)
            t13066_tryr = nothing
            try
                t13068_ar = ((t2143_g))(l13065_bod)
                t13066_tryr = ml_snd(t13068_ar)
            catch t13069_exn
                if !(t13069_exn isa MLException); rethrow(); end
                t13067_tryd = false
                if !t13067_tryd
                    if ((t13069_exn) isa HolError)
                        t13066_tryr = l13065_bod
                        t13067_tryd = true
                    end
                end
                if !t13067_tryd; rethrow(); end
            end
            t13070_ar = t13066_tryr
    return (((t12995_cell[]))(l13064_avs))(t13070_ar)
end))(t13061_a)
        l13072_schems = t918_g(l13071_schem)
        t13073_ar = t325_g(l13071_schem)
        t13074_ifr = nothing
        if (is_var(t13073_ar))
            t13074_ifr = (t13061_a, NIL)
        else
            t13075_ar = (((t301_g))(ml_snd))(t1829_g)
            t13076_ar = (((t339_g))(t13075_ar))(l13072_schems)
            t13077_ar = t918_g(t13076_ar)
            t13078_ar = ((t632_g))(t13077_ar)
            t13079_ar = ml_eq(t13078_ar, 1)
            t13080_ifr = nothing
            if (ml_not(t13079_ar))
                t13080_ifr = ml_failwith("Schematic variables not used consistently")
            else
                t13081_ar = ((t6506_g))(t13061_a)
                l13082_avoids = ((t1872_g))(t13081_ar)
                l13089_hack_fn = (t13083_a) -> begin
    @nospecialize t13083_a
                    t13084_tp = type_of(t13083_a)
                    t13085_ar = t441_g(rator, t13083_a)
                    t13086_ar = dest_var(t13085_ar)
                    t13087_tp = ml_fst(t13086_ar)
                    t13088_ar = (t13087_tp, t13084_tp)
    return mk_var(t13088_ar)
end
                t13090_ar = (((t339_g))(l13089_hack_fn))(l13072_schems)
                l13091_grels = t1862_g(l13082_avoids, t13090_ar)
                l13092_crels = t842_g(l13091_grels, l13072_schems)
                t13093_ar = ((t1894_g))(l13092_crels)
                l13094_clauses_ = (((t339_g))(t13093_ar))(t13061_a)
                t13095_ar = t325_g(l13072_schems)
                t13096_ar = ((t1829_g))(t13095_ar)
                t13097_tp = ml_snd(t13096_ar)
                t13080_ifr = (l13094_clauses_, t13097_tp)
            end
            t13074_ifr = t13080_ifr
        end
    return t13074_ifr
end
    l13106_find_redefinition = (t13099_a) -> begin
    @nospecialize t13099_a
        return (t13100_a) -> begin
    @nospecialize t13100_a
            l13104_trip = t13100_a
            l13101_rth = getfield((t13100_a), 1)
            l13102_ith = getfield((t13100_a), 2)
            l13103_cth = getfield((t13100_a), 3)
            t13105_tp = ((((t8158_g))(t282_g))(l13101_rth))(t13099_a)
    return (l13104_trip, t13105_tp)
end
end
    l13116_prove_properties = (t13107_a) -> begin
    @nospecialize t13107_a
        return (t13108_a) -> begin
    @nospecialize t13108_a
            l13109_clauses = ((t2141_g))(t13108_a)
            t13110_lv = ((l13098_unschematize_clauses))(l13109_clauses)
            l13111_clauses_ = getfield((t13110_lv), 1)
            l13112_fvs = getfield((t13110_lv), 2)
            t13113_ar = ((t6506_g))(l13111_clauses_)
            l13114_th = ((t13107_a))(t13113_ar)
            t13115_tp = ((t12977_g))(l13114_th)
    return (l13112_fvs, t13115_tp)
end
end
    l13123_prove_relations_exist = (t13117_a) -> begin
    @nospecialize t13117_a
        return (t13118_a) -> begin
    @nospecialize t13118_a
            t13119_lv = (((l13116_prove_properties))(t13117_a))(t13118_a)
            l13120_fvs = getfield((t13119_lv), 1)
            l13121_th1 = getfield((t13119_lv), 2)
            l13122_th2 = ((((l13044_generalize_schematic_variables))(true))(l13120_fvs))(l13121_th1)
    return ((l13048_derive_existence))(l13122_th2)
end
end
    l13162_new_definition_of = (t13124_a) -> begin
    @nospecialize t13124_a
        return (t13125_a) -> begin
    @nospecialize t13125_a
            return (t13126_a) -> begin
    @nospecialize t13126_a
                return (t13127_a) -> begin
    @nospecialize t13127_a
                    t13128_tryr = nothing
                    try
                        t13130_ar = ((t2146_g))(t13127_a)
                        l13131_tm_ = ml_snd(t13130_ar)
                        t13132_ar = ml_deref(t13125_a)
                        t13133_ar = ((l13106_find_redefinition))(l13131_tm_)
                        t13134_lv = t695_g(t13133_ar, t13132_ar)
                        l13135_th = getfield((t13134_lv), 1)
                        t13136_ar = ml_string_concat(t13126_a, " predicate")
                        t13137_ar = ml_string_concat("Benign redefinition of ", t13136_ar)
                        t13138_disc = t1007_g(true, t13137_ar)
                        t13128_tryr = l13135_th
                    catch t13139_exn
                        if !(t13139_exn isa MLException); rethrow(); end
                        t13129_tryd = false
                        if !t13129_tryd
                            if ((t13139_exn) isa HolError)
                                t13140_lv = (((l13116_prove_properties))(t13124_a))(t13127_a)
                                l13141_fvs = getfield((t13140_lv), 1)
                                l13142_th1 = getfield((t13140_lv), 2)
                                l13143_th2 = ((((l13044_generalize_schematic_variables))(true))(l13141_fvs))(l13142_th1)
                                l13144_th3 = ((l13060_make_definitions))(l13143_th2)
                                t13145_ar = concl(l13144_th3)
                                t13146_ar = ((t2146_g))(t13145_ar)
                                l13147_avs = ml_fst(t13146_ar)
                                t13148_ar = t6823_g(l13147_avs, l13144_th3)
                                t13149_lv = t6602_g(t13148_ar)
                                l13150_r = getfield((t13149_lv), 1)
                                l13151_ic = getfield((t13149_lv), 2)
                                t13152_lv = t6602_g(l13151_ic)
                                l13153_i = getfield((t13152_lv), 1)
                                l13154_c = getfield((t13152_lv), 2)
                                t13155_tp = (((t6920_g))(l13147_avs))(l13154_c)
                                t13156_tp = (((t6920_g))(l13147_avs))(l13153_i)
                                t13157_tp = (((t6920_g))(l13147_avs))(l13150_r)
                                l13158_thtr = (t13157_tp, t13156_tp, t13155_tp)
                                t13159_c = ml_deref(t13125_a)
                                t13160_ar = PCons(l13158_thtr, t13159_c)
                                t13161_disc = ml_assign!(t13125_a, t13160_ar)
                                t13128_tryr = l13158_thtr
                                t13129_tryd = true
                            end
                        end
                        if !t13129_tryd; rethrow(); end
                    end
    return t13128_tryr
end
end
end
end
    t13163_tp = ((((l13162_new_definition_of))(t12886_g))(t12993_g))("coinductive")
    t13164_tp = ((l13123_prove_relations_exist))(t12886_g)
    t13165_tp = ((((l13162_new_definition_of))(t12885_g))(t12992_g))("inductive")
    t13166_tp = ((l13123_prove_relations_exist))(t12885_g)
    t13167_lv = (t13166_tp, t13165_tp, t13164_tp, t13163_tp)
    l13168_prove_inductive_relations_exist = getfield((t13167_lv), 1)
    l13169_new_inductive_definition = getfield((t13167_lv), 2)
    l13170_prove_coinductive_relations_exist = getfield((t13167_lv), 3)
    l13171_new_coinductive_definition = getfield((t13167_lv), 4)
    (l13168_prove_inductive_relations_exist, l13169_new_inductive_definition, l13170_prove_coinductive_relations_exist, l13171_new_coinductive_definition)
end
const t13172_g = getfield(t12994_initres, 1)
const t13173_g = getfield(t12994_initres, 2)
const t13174_g = getfield(t12994_initres, 3)
const t13175_g = getfield(t12994_initres, 4)
# source ind_defs.ml:498:377347
const t13176_g = let
    l13189_dest_ibod = (t13177_a) -> begin
    @nospecialize t13177_a
        t13178_lv = ((t2146_g))(t13177_a)
        l13179_avs = getfield((t13178_lv), 1)
        l13180_ibod = getfield((t13178_lv), 2)
        l13181_n = ((t632_g))(l13179_avs)
        l13182_prator = (((t431_g))(l13181_n))(rator)
        t13183_lv = ((t2143_g))(l13180_ibod)
        l13184_ant = getfield((t13183_lv), 1)
        l13185_con = getfield((t13183_lv), 2)
        t13186_tp = ((l13182_prator))(l13185_con)
        t13187_tp = ((l13182_prator))(l13184_ant)
        t13188_tp = (t13187_tp, t13186_tp)
    return (l13181_n, t13188_tp)
end
    t13190_cell = MLRef(nothing)
    t13190_cell[] = (t13191_a) -> begin
    @nospecialize t13191_a
        t13192_ifr = nothing
        if (((t2139_g))(t13191_a))
            t13193_ar = rand(t13191_a)
            t13194_ar = ((t13190_cell[]))(t13193_ar)
            t13195_ar = ((t5817_g))(t13191_a)
            t13196_ar = ((t13190_cell[]))(t13195_ar)
            t13192_ifr = (((t6508_g))(t13196_ar))(t13194_ar)
        else
            t13197_lv = ((t2146_g))(t13191_a)
            l13198_avs = getfield((t13197_lv), 1)
            l13199_bod = getfield((t13197_lv), 2)
            t13200_lv = ((t2143_g))(l13199_bod)
            l13201_a = getfield((t13200_lv), 1)
            l13202_c = getfield((t13200_lv), 2)
            t13203_ar = ASSUME(l13201_a)
            l13204_ths = ((t6609_g))(t13203_ar)
            t13205_ar = ((ml_curried(aconv, 2)))(l13202_c)
            t13206_ar = (((t301_g))(t13205_ar))(concl)
            l13207_th = t684_g(t13206_ar, l13204_ths)
            t13208_ar = (((t6650_g))(l13201_a))(l13207_th)
            t13192_ifr = (((t6920_g))(l13198_avs))(t13208_ar)
        end
    return t13192_ifr
end
    t13209_cell = MLRef(nothing)
    t13209_cell[] = (t13210_a) -> begin
    @nospecialize t13210_a
        t13211_ar = concl(t13210_a)
        t13212_ifr = nothing
        if (((t2139_g))(t13211_ar))
            t13213_ar = ((t6576_g))(t13210_a)
            t13214_ar = ((t13209_cell[]))(t13213_ar)
            t13215_ar = ((t6550_g))(t13210_a)
            t13216_ar = ((t13209_cell[]))(t13215_ar)
            t13212_ifr = (((t6508_g))(t13216_ar))(t13214_ar)
        else
            t13217_ar = concl(t13210_a)
            t13218_lv = ((t2146_g))(t13217_ar)
            l13219_avs = getfield((t13218_lv), 1)
            l13220_bod = getfield((t13218_lv), 2)
            l13221_th1 = t6823_g(l13219_avs, t13210_a)
            t13222_ar = concl(l13221_th1)
            t13223_ar = ((t2143_g))(t13222_ar)
            l13224_a = ml_fst(t13223_ar)
            t13225_ar = t6678_g(l13221_th1)
            t13226_ar = ((t6576_g))(t13225_ar)
            t13227_ar = (((t6650_g))(l13224_a))(t13226_ar)
            t13212_ifr = (((t6920_g))(l13219_avs))(t13227_ar)
        end
    return t13212_ifr
end
    l13228_MATCH_IMPS = t8160_g(t11735_g)
    (t13229_a) -> begin
    @nospecialize t13229_a
        l13230_rth = getfield((t13229_a), 1)
        l13231_ith = getfield((t13229_a), 2)
        t13232_ar = concl(l13231_ith)
        t13233_lv = ((t2146_g))(t13232_ar)
        l13234_ovs = getfield((t13233_lv), 1)
        l13235_ibod = getfield((t13233_lv), 2)
        t13236_lv = ((t2143_g))(l13235_ibod)
        l13237_iant = getfield((t13236_lv), 1)
        l13238_icon = getfield((t13236_lv), 2)
        t13239_ar = ((t2141_g))(l13238_icon)
        t13240_ar = (((t339_g))(l13189_dest_ibod))(t13239_ar)
        t13241_lv = t855_g(t13240_ar)
        l13242_ns = getfield((t13241_lv), 1)
        l13243_prrs = getfield((t13241_lv), 2)
        t13244_lv = t855_g(l13243_prrs)
        l13245_rs = getfield((t13244_lv), 1)
        l13246_ps = getfield((t13244_lv), 2)
        t13247_ar = ((t1872_g))(l13235_ibod)
        l13248_gs = t1862_g(t13247_ar, l13246_ps)
        t13249_ar = ((t632_g))(l13242_ns)
        t13250_ar = ((t632_g))(l13234_ovs)
        t13251_ar = ml_isub(t13250_ar, t13249_ar)
        t13252_lv = t724_g(t13251_ar, l13234_ovs)
        l13253_svs = getfield((t13252_lv), 1)
        l13254_tvs = getfield((t13252_lv), 2)
        l13255_sth = t6823_g(l13253_svs, l13230_rth)
        l13256_jth = t6823_g(l13253_svs, l13231_ith)
        t13257_ar = t842_g(l13248_gs, l13245_rs)
        l13258_gimps = (((t1894_g))(t13257_ar))(l13238_icon)
        l13274_prs = t384_g((t13259_a) -> begin
    @nospecialize t13259_a
            return (t13260_a) -> begin
    @nospecialize t13260_a
                l13261_r = getfield((t13260_a), 1)
                l13262_p = getfield((t13260_a), 2)
                t13263_ar = type_of(l13261_r)
                t13264_ar = t584_g(1, t13259_a)
                t13265_lv = t561_g(t1772_g, t13264_ar, t13263_ar)
                l13266_tys = getfield((t13265_lv), 1)
                l13267_ty = getfield((t13265_lv), 2)
                l13268_gvs = t1742_g(PCons(l13261_r, PCons(l13262_p, NIL)), l13266_tys)
                t13269_tp = t1818_g((l13262_p, l13268_gvs))
                t13270_tp = t1818_g((l13261_r, l13268_gvs))
                t13271_ar = (t13270_tp, t13269_tp)
                t13272_tp = ((t6505_g))(t13271_ar)
                t13273_ar = (l13268_gvs, t13272_tp)
    return t1824_g(t13273_ar)
end
end, l13242_ns, l13243_prrs)
        l13322_modify_rule = (t13275_a) -> begin
    @nospecialize t13275_a
            return (t13276_a) -> begin
    @nospecialize t13276_a
                t13277_lv = ((t2146_g))(t13276_a)
                l13278_avs = getfield((t13277_lv), 1)
                l13279_bod = getfield((t13277_lv), 2)
                t13280_ifr = nothing
                if (((t2142_g))(l13279_bod))
                    t13281_lv = ((t2143_g))(l13279_bod)
                    l13282_a = getfield((t13281_lv), 1)
                    l13283_c = getfield((t13281_lv), 2)
                    t13284_ar = t842_g(l13248_gs, l13246_ps)
                    t13285_tp = vsubst(t13284_ar, l13282_a)
                    t13286_ar = (t13285_tp, l13282_a)
                    t13287_tp = ((t6612_g))(t13286_ar)
                    t13288_ar = (l13258_gimps, t13287_tp)
                    l13289_mgoal = ((t6612_g))(t13288_ar)
                    t13290_ar = ml_append_list(l13246_ps, l13278_avs)
                    t13291_tp = ml_append_list(l13248_gs, t13290_ar)
                    t13292_ar = (t13291_tp, l13289_mgoal)
                    t13293_ar = t6789_g(t13292_ar)
                    l13294_mth = ASSUME(t13293_ar)
                    t13295_ar = ml_append_list(l13245_rs, l13278_avs)
                    t13296_ar = ml_append_list(l13274_prs, t13295_ar)
                    t13297_ar = t6823_g(t13296_ar, l13294_mth)
                    l13298_ith_r = ((t6375_g))(t13297_ar)
                    t13299_ar = concl(l13298_ith_r)
                    t13300_ar = ((t5817_g))(t13299_ar)
                    t13301_ar = ((t13190_cell[]))(t13300_ar)
                    l13302_jth_r = (((t6613_g))(l13298_ith_r))(t13301_ar)
                    t13303_ar = concl(l13302_jth_r)
                    l13304_t = ((t5817_g))(t13303_ar)
                    l13305_kth_r = t6678_g(l13302_jth_r)
                    t13306_tp = ((t6612_g))((l13304_t, l13283_c))
                    t13307_ar = (l13278_avs, t13306_tp)
                    l13308_ntm = t6789_g(t13307_ar)
                    t13309_ar = t6823_g(l13278_avs, t13275_a)
                    l13310_lth_r = (((t6613_g))(t13309_ar))(l13305_kth_r)
                    t13311_ar = ASSUME(l13308_ntm)
                    t13312_ar = t6823_g(l13278_avs, t13311_ar)
                    l13313_lth_p = t6678_g(t13312_ar)
                    t13314_ar = (((t6508_g))(l13310_lth_r))(l13313_lth_p)
                    t13315_ar = (((t6650_g))(l13304_t))(t13314_ar)
                    t13316_ar = (((t6920_g))(l13278_avs))(t13315_ar)
                    t13280_ifr = (((t6650_g))(l13308_ntm))(t13316_ar)
                else
                    t13317_ar = ASSUME(t13276_a)
                    t13318_ar = t6823_g(l13278_avs, t13317_ar)
                    t13319_ar = t6823_g(l13278_avs, t13275_a)
                    t13320_ar = (((t6508_g))(t13319_ar))(t13318_ar)
                    t13321_ar = (((t6920_g))(l13278_avs))(t13320_ar)
                    t13280_ifr = (((t6650_g))(t13276_a))(t13321_ar)
                end
    return t13280_ifr
end
end
        t13323_ar = ((t2141_g))(l13237_iant)
        t13324_ar = ((t6609_g))(l13255_sth)
        l13325_mimps = t384_g(l13322_modify_rule, t13324_ar, t13323_ar)
        l13329_th1 = t476_g((t13326_a) -> begin
    @nospecialize t13326_a
            return (t13327_a) -> begin
    @nospecialize t13327_a
                t13328_ar = (((t6508_g))(t13326_a))(t13327_a)
    return ((l13228_MATCH_IMPS))(t13328_ar)
end
end, l13325_mimps)
        t13330_ar = t6823_g(l13274_prs, l13256_jth)
        l13331_th2 = ((t6375_g))(t13330_ar)
        l13332_th3 = (((t6760_g))(l13329_th1))(l13331_th2)
        t13333_ar = concl(l13332_th3)
        l13334_nasm = ((t5817_g))(t13333_ar)
        t13335_ar = t6678_g(l13332_th3)
        t13336_ar = ((t13209_cell[]))(t13335_ar)
        t13337_ar = (((t6650_g))(l13334_nasm))(t13336_ar)
        l13338_th4 = (((t6920_g))(l13246_ps))(t13337_ar)
        t13339_ar = ((t12977_g))(l13338_th4)
    return (((t6920_g))(l13253_svs))(t13339_ar)
end
end
# source ind_defs.ml:565:380399
const t13340_g = let
    t13341_cell = MLRef(nothing)
    t13341_cell[] = (t13342_a) -> begin
    @nospecialize t13342_a
        t13343_ar = rator(t13342_a)
        t13344_ifr = nothing
        if (is_abs(t13343_ar))
            t13344_ifr = t5839_g(t13342_a)
        else
            t13345_ar = ((t5966_g))(t13341_cell[])
            t13344_ifr = t5919_g(t13345_ar, t5839_g, t13342_a)
        end
    return t13344_ifr
end
    (t13346_a) -> begin
    @nospecialize t13346_a
        l13347_cth = getfield((t13346_a), 1)
        l13348_coth = getfield((t13346_a), 2)
        t13349_ar = concl(l13348_coth)
        t13350_lv = ((t2146_g))(t13349_ar)
        l13351_ovs = getfield((t13350_lv), 1)
        l13352_cbod = getfield((t13350_lv), 2)
        t13353_lv = ((t2143_g))(l13352_cbod)
        l13354_chyp = getfield((t13353_lv), 1)
        l13355_ccon = getfield((t13353_lv), 2)
        l13356_cconcs = ((t2141_g))(l13355_ccon)
        t13357_ar = ((t632_g))(l13356_cconcs)
        t13358_ar = ((t632_g))(l13351_ovs)
        t13359_ar = ml_isub(t13358_ar, t13357_ar)
        t13360_lv = t724_g(t13359_ar, l13351_ovs)
        l13361_svs = getfield((t13360_lv), 1)
        l13362_rvs = getfield((t13360_lv), 2)
        l13373_trips = (((t339_g))((t13363_a) -> begin
    @nospecialize t13363_a
            t13364_lv = ((t2146_g))(t13363_a)
            l13365_avs = getfield((t13364_lv), 1)
            l13366_bod = getfield((t13364_lv), 2)
            t13367_lv = ((t2143_g))(l13366_bod)
            l13368_l = getfield((t13367_lv), 1)
            l13369_r = getfield((t13367_lv), 2)
            l13370_n = ((t632_g))(l13365_avs)
            t13371_tp = t431_g(l13370_n, rator, l13369_r)
            t13372_tp = t431_g(l13370_n, rator, l13368_l)
    return (l13365_avs, t13372_tp, t13371_tp)
end))(l13356_cconcs)
        l13383_lams = (((t339_g))((t13374_a) -> begin
    @nospecialize t13374_a
            l13375_avs = getfield((t13374_a), 1)
            l13376_p = getfield((t13374_a), 2)
            l13377_r = getfield((t13374_a), 3)
            t13378_tp = t1818_g((l13377_r, l13375_avs))
            t13379_tp = t1818_g((l13376_p, l13375_avs))
            t13380_ar = (t13379_tp, t13378_tp)
            t13381_tp = ((t7041_g))(t13380_ar)
            t13382_ar = (l13375_avs, t13381_tp)
    return t1824_g(t13382_ar)
end))(l13373_trips)
        l13387_LAMS_CONV = (t13384_a) -> begin
    @nospecialize t13384_a
            t13385_ar = t441_g(rator, t13384_a)
            t13386_ifr = nothing
            if (t764_g(t13385_ar, l13383_lams))
                t13386_ifr = ((t13341_cell[]))(t13384_a)
            else
                t13386_ifr = ml_failwith("LAMS_CONV")
            end
    return t13386_ifr
end
        l13388_BCONV = ((t6264_g))(l13387_LAMS_CONV)
        l13403_strengthen = (t13389_a) -> begin
    @nospecialize t13389_a
            t13390_lv = ((t2146_g))(t13389_a)
            l13391_avs = getfield((t13390_lv), 1)
            l13392_bod = getfield((t13390_lv), 2)
            t13393_lv = ((t2143_g))(l13392_bod)
            l13394_l = getfield((t13393_lv), 1)
            l13395_r = getfield((t13393_lv), 2)
            t13396_ar = t842_g(l13383_lams, l13362_rvs)
            t13397_ar = (((t1894_g))(t13396_ar))(l13395_r)
            t13398_ar = ((l13388_BCONV))(t13397_ar)
            t13399_ar = concl(t13398_ar)
            l13400_r_ = rand(t13399_ar)
            t13401_tp = ((t6612_g))((l13394_l, l13400_r_))
            t13402_ar = (l13391_avs, t13401_tp)
    return t6789_g(t13402_ar)
end
        t13404_ar = ((t2141_g))(l13354_chyp)
        t13405_ar = (((t339_g))(l13403_strengthen))(t13404_ar)
        l13406_shyp = ((t6506_g))(t13405_ar)
        t13407_ar = ASSUME(l13406_shyp)
        l13408_sths = ((t6609_g))(t13407_ar)
        l13418_leafths = (((t339_g))((t13409_a) -> begin
    @nospecialize t13409_a
            l13410_avs = getfield((t13409_a), 1)
            l13411_p = getfield((t13409_a), 2)
            l13412_r = getfield((t13409_a), 3)
            l13413_ptm = t1818_g((l13411_p, l13410_avs))
            l13414_rtm = t1818_g((l13412_r, l13410_avs))
            t13415_ar = ASSUME(l13414_rtm)
            t13416_ar = (((t7078_g))(l13413_ptm))(t13415_ar)
            t13417_ar = (((t6650_g))(l13414_rtm))(t13416_ar)
    return (((t6920_g))(l13410_avs))(t13417_ar)
end))(l13373_trips)
        t13419_ar = t6823_g(l13361_svs, l13347_cth)
        l13420_cths = ((t6609_g))(t13419_ar)
        l13454_mk_step = (t13421_a) -> begin
    @nospecialize t13421_a
            l13422_avs = getfield((t13421_a), 1)
            l13423_p = getfield((t13421_a), 2)
            l13424_r = getfield((t13421_a), 3)
            return (t13425_a) -> begin
    @nospecialize t13425_a
                return (t13426_a) -> begin
    @nospecialize t13426_a
                    l13427_sth_ = t6823_g(l13422_avs, t13425_a)
                    t13428_ar = concl(l13427_sth_)
                    l13429_ant_ = rand(t13428_ar)
                    t13430_ar = t6823_g(l13422_avs, t13426_a)
                    t13431_ar = ((t6735_g))(t13430_ar)
                    l13432_cth_ = ml_fst(t13431_ar)
                    t13433_ar = concl(l13432_cth_)
                    l13434_ant = rand(t13433_ar)
                    t13435_tryr = nothing
                    try
                        t13437_ar = t8592_g(t8694_g, l13418_leafths)
                        t13438_tp = (((t8548_g))(t13437_ar))(t12888_g)
                        t13439_tp = ((t6612_g))((l13434_ant, l13429_ant_))
                        t13440_ar = (t13439_tp, t13438_tp)
                        t13435_tryr = t9927_g(t13440_ar)
                    catch t13441_exn
                        if !(t13441_exn isa MLException); rethrow(); end
                        t13436_tryd = false
                        if !t13436_tryd
                            if ((t13441_exn) isa HolError)
                                t13435_tryr = ml_failwith("derive_strong_coinduction: can't prove monotonicity")
                                t13436_tryd = true
                            end
                        end
                        if !t13436_tryd; rethrow(); end
                    end
                    l13442_mth = t13435_tryr
                    l13443_rth = (((t6760_g))(l13432_cth_))(l13442_mth)
                    l13444_ptm = t1818_g((l13423_p, l13422_avs))
                    l13445_rtm = t1818_g((l13424_r, l13422_avs))
                    l13446_dtm = ((t7041_g))((l13444_ptm, l13445_rtm))
                    t13447_ar = ASSUME(l13445_rtm)
                    t13448_ar = (((t6613_g))(l13443_rth))(t13447_ar)
                    t13449_ar = ASSUME(l13444_ptm)
                    t13450_ar = (((t6613_g))(l13427_sth_))(t13449_ar)
                    t13451_ar = ASSUME(l13446_dtm)
                    t13452_ar = ((((t7113_g))(t13451_ar))(t13450_ar))(t13448_ar)
                    t13453_ar = (((t6650_g))(l13446_dtm))(t13452_ar)
    return (((t6920_g))(l13422_avs))(t13453_ar)
end
end
end
        t13455_ar = t842_g(l13408_sths, l13420_cths)
        l13460_steps = t384_g((t13456_a) -> begin
    @nospecialize t13456_a
            return (t13457_a) -> begin
    @nospecialize t13457_a
                l13458_s = getfield((t13457_a), 1)
                l13459_c = getfield((t13457_a), 2)
    return ((((l13454_mk_step))(t13456_a))(l13458_s))(l13459_c)
end
end, l13373_trips, t13455_ar)
        t13461_ar = ml_append_list(l13361_svs, l13383_lams)
        t13462_ar = t6823_g(t13461_ar, l13348_coth)
        l13463_th1 = t6333_g(l13388_BCONV, t13462_ar)
        t13464_ar = t476_g(t6508_g, l13460_steps)
        l13465_th2 = (((t6613_g))(l13463_th1))(t13464_ar)
        l13478_mk_fin = (t13466_a) -> begin
    @nospecialize t13466_a
            l13467_avs = getfield((t13466_a), 1)
            l13468_p = getfield((t13466_a), 2)
            l13469_r = getfield((t13466_a), 3)
            return (t13470_a) -> begin
    @nospecialize t13470_a
                l13471_ptm = t1818_g((l13468_p, l13467_avs))
                l13472_rtm = t1818_g((l13469_r, l13467_avs))
                t13473_ar = ASSUME(l13471_ptm)
                t13474_ar = (((t7044_g))(t13473_ar))(l13472_rtm)
                t13475_ar = t6823_g(l13467_avs, t13470_a)
                t13476_ar = (((t6613_g))(t13475_ar))(t13474_ar)
                t13477_ar = (((t6650_g))(l13471_ptm))(t13476_ar)
    return (((t6920_g))(l13467_avs))(t13477_ar)
end
end
        t13479_ar = ((t6609_g))(l13465_th2)
        t13480_ar = t384_g(l13478_mk_fin, l13373_trips, t13479_ar)
        l13481_th3 = t476_g(t6508_g, t13480_ar)
        t13482_ar = (((t6650_g))(l13406_shyp))(l13481_th3)
    return (((t6920_g))(l13351_ovs))(t13482_ar)
end
end
# source ind_defs.ml:620:382921
