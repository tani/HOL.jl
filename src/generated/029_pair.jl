# Generated from HOL Light source `pair.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source pair.ml:17:1097880
const t40985_g = let
    t40986_ar = t5809_g("LET (f:A->B) x = f x")
    t8298_g(t40986_ar)
end
# source pair.ml:20:1097936
const t40987_g = let
    t40988_ar = t5809_g("LET_END (t:A) = t")
    t8298_g(t40988_ar)
end
# source pair.ml:23:1097993
const t40989_g = let
    t40990_ar = t5809_g("GABS (P:A->bool) = (@) P")
    t8298_g(t40990_ar)
end
# source pair.ml:26:1098054
const t40991_g = let
    t40992_ar = t5809_g("GEQ a b = (a:A = b)")
    t8298_g(t40992_ar)
end
# source pair.ml:29:1098109
const t40993_g = let
    t40994_ar = t5809_g("_SEQPATTERN = \\(r:A->B->bool) s x. if ?y. r x y then r x else s x")
    t8298_g(t40994_ar)
end
# source pair.ml:32:1098214
const t40995_g = let
    t40996_ar = t5809_g("_UNGUARDED_PATTERN = \\p r. p /\\ r")
    t8298_g(t40996_ar)
end
# source pair.ml:35:1098294
const t40997_g = let
    t40998_ar = t5809_g("_GUARDED_PATTERN = \\p g r. p /\\ g /\\ r")
    t8298_g(t40998_ar)
end
# source pair.ml:38:1098377
const t40999_g = let
    t41000_ar = t5809_g("_MATCH =  \\e (r:A->B->bool). if (?!) (r e) then (@) (r e) else @z. F")
    t8298_g(t41000_ar)
end
# source pair.ml:41:1098480
const t41001_g = let
    t41002_ar = t5809_g("_FUNCTION = \\(r:A->B->bool) x. if (?!) (r x) then (@) (r x) else @z. F")
    t8298_g(t41002_ar)
end
# source pair.ml:48:1098829
const t41003_g = let
    t41004_ar = t5809_g("mk_pair (x:A) (y:B) = \\a b. (a = x) /\\ (b = y)")
    t8298_g(t41004_ar)
end
# source pair.ml:51:1098916
const t41005_g = let
    t41006_tp = t17435_g(NIL)
    t41007_tp = t5809_g("?x. ?(a:A) (b:B). x = mk_pair a b")
    t41008_ar = (t41007_tp, t41006_tp)
    t9927_g(t41008_ar)
end
# source pair.ml:55:1099001
const t41009_g = let
    t13641_g("prod", ("ABS_prod", "REP_prod"), t41005_g)
end
# source pair.ml:58:1099090
const t41010_g = let
    t41011_tp = t17435_g(PCons(t41009_g, NIL))
    t41012_tp = t5809_g("!(x:A) (y:B). REP_prod (ABS_prod (mk_pair x y)) = mk_pair x y")
    t41013_ar = (t41012_tp, t41011_tp)
    t9927_g(t41013_ar)
end
# source pair.ml:62:1099210
const t41014_evalres = let
    t41015_d = ((t2905_g))((",", (14, "right")))
    nothing
end
# source pair.ml:64:1099247
const t41016_g = let
    t41017_ar = t5809_g("(x:A),(y:B) = ABS_prod(mk_pair x y)")
    t8298_g(t41017_ar)
end
# source pair.ml:67:1099320
const t41018_g = let
    t41019_ar = t5809_g("FST (p:A#B) = @x. ?y. p = x,y")
    t8298_g(t41019_ar)
end
# source pair.ml:70:1099385
const t41020_g = let
    t41021_ar = t5809_g("SND (p:A#B) = @y. ?x. p = x,y")
    t8298_g(t41021_ar)
end
# source pair.ml:73:1099450
const t41022_g = let
    t41023_tp = ((t40967_g))(PCons(t41016_g, PCons(t41010_g, PCons(t41003_g, NIL))))
    t41024_tp = t5809_g("!(x:A) (y:B) a b. (x,y = a,b) <=> (x = a) /\\ (y = b)")
    t41025_ar = (t41024_tp, t41023_tp)
    t9927_g(t41025_ar)
end
# source pair.ml:77:1099580
const t41026_g = let
    t41027_c = t5809_g("b:B")
    t41028_c = PCons(t41027_c, NIL)
    t41029_c = t5809_g("a:A")
    t41030_ar = PCons(t41029_c, t41028_c)
    t41031_ar = t8592_g(t9224_g, t41030_ar)
    t41032_ar = t9477_g(t8981_g)
    t41033_c = ((t6550_g))(t41009_g)
    t41034_ar = PCons(t41033_c, NIL)
    t41035_ar = t11320_g(t41034_ar)
    t41036_ar = t5809_g("ABS_prod:(A->B->bool)->A#B")
    t41037_ar = t5853_g(t41036_ar)
    t41038_ar = (((t301_g))(t9046_g))(t41037_ar)
    t41039_ar = t9477_g(t41038_ar)
    t41040_ar = t5809_g("b:B")
    t41041_ar = (((t9480_g))(t41040_ar))(t9046_g)
    t41042_ar = t5809_g("a:A")
    t41043_ar = (((t9480_g))(t41042_ar))(t41041_ar)
    t41044_ar = t9477_g(t41043_ar)
    t41045_c = ((t6550_g))(t41009_g)
    t41046_ar = PCons(t41045_c, NIL)
    t41047_ar = t11320_g(t41046_ar)
    t41048_ar = ((t6576_g))(t41009_g)
    t41049_ar = t5809_g("REP_prod p :A->B->bool")
    t41050_ar = (((t6794_g))(t41049_ar))(t41048_ar)
    t41051_ar = ((t9046_g))(t41050_ar)
    t41052_ar = t11320_g(PCons(t41016_g, NIL))
    t41053_ar = (((t8548_g))(t9225_g))(t41052_ar)
    t41054_ar = (((t8548_g))(t41053_ar))(t41051_ar)
    t41055_ar = (((t8548_g))(t41054_ar))(t41047_ar)
    t41056_ar = (((t8548_g))(t41055_ar))(t41044_ar)
    t41057_ar = (((t8548_g))(t41056_ar))(t41039_ar)
    t41058_ar = (((t8548_g))(t41057_ar))(t41035_ar)
    t41059_ar = (((t8548_g))(t41058_ar))(t41032_ar)
    t41060_ar = (((t8548_g))(t41059_ar))(t41031_ar)
    t41061_tp = (((t8548_g))(t41060_ar))(t8893_g)
    t41062_tp = t5809_g("!p:A#B. ?x y. p = x,y")
    t41063_ar = (t41062_tp, t41061_tp)
    t9927_g(t41063_ar)
end
# source pair.ml:87:1100044
const t41064_g = let
    t41065_tp = ((t40967_g))(PCons(t41018_g, PCons(t41022_g, NIL)))
    t41066_tp = t5809_g("!(x:A) (y:B). FST(x,y) = x")
    t41067_ar = (t41066_tp, t41065_tp)
    t9927_g(t41067_ar)
end
# source pair.ml:91:1100124
const t41068_g = let
    t41069_tp = ((t40967_g))(PCons(t41022_g, PCons(t41020_g, NIL)))
    t41070_tp = t5809_g("!(x:A) (y:B). SND(x,y) = y")
    t41071_ar = (t41070_tp, t41069_tp)
    t9927_g(t41071_ar)
end
# source pair.ml:95:1100204
const t41072_g = let
    t41073_ar = t11320_g(PCons(t41064_g, PCons(t41068_g, NIL)))
    t41074_ar = t5809_g("x:A#B")
    t41075_ar = (((t6794_g))(t41074_ar))(t41026_g)
    t41076_ar = t5809_g("b:B")
    t41077_ar = (((t9480_g))(t41076_ar))(t8981_g)
    t41078_ar = t5809_g("a:A")
    t41079_ar = t9480_g(t41078_ar, t41077_ar, t41075_ar)
    t41080_ar = (((t8548_g))(t9225_g))(t41079_ar)
    t41081_tp = (((t8548_g))(t41080_ar))(t41073_ar)
    t41082_tp = t5809_g("!x:A#B. FST x,SND x = x")
    t41083_ar = (t41082_tp, t41081_tp)
    t9927_g(t41083_ar)
end
# source pair.ml:102:1100391
const t41084_g = let
    t41085_ar = ((t8739_g))(t9342_g)
    t41086_c = ((t6377_g))(t41072_g)
    t41087_ar = PCons(t41086_c, NIL)
    t41088_ar = t11311_g(t5977_g, t41087_ar)
    t41089_ar = ((t8574_g))(t9550_g)
    t41090_ar = (((t8548_g))(t41089_ar))(t41088_ar)
    t41091_tp = (((t8548_g))(t41090_ar))(t41085_ar)
    t41092_tp = t5809_g("!P:A#B->bool. (!x y. P (x,y)) ==> !p. P p")
    t41093_ar = (t41092_tp, t41091_tp)
    t9927_g(t41093_ar)
end
# source pair.ml:108:1100566
const t41094_g = let
    t41095_ar = t11320_g(PCons(t41064_g, PCons(t41068_g, NIL)))
    t41096_ar = t5809_g("\\p. (PAIR':A->B->C) (FST p) (SND p)")
    t41097_ar = ((t9224_g))(t41096_ar)
    t41098_ar = (((t8548_g))(t9225_g))(t41097_ar)
    t41099_tp = (((t8548_g))(t41098_ar))(t41095_ar)
    t41100_tp = t5809_g("!PAIR'. ?fn:A#B->C. !a0 a1. fn (a0,a1) = PAIR' a0 a1")
    t41101_ar = (t41100_tp, t41099_tp)
    t9927_g(t41101_ar)
end
# source pair.ml:117:1100989
const t41102_g = let
    ((t1831_g))(",")
end
# source pair.ml:119:1101020
const t41103_g = let
    ((t1840_g))(",")
end
# source pair.ml:121:1101055
const t41104_g = let
    l41105_ptm = mk_const((",", NIL))
    (t41106_a) -> begin
    @nospecialize t41106_a
        l41107_l = getfield((t41106_a), 1)
        l41108_r = getfield((t41106_a), 2)
        t41109_tp = type_of(l41108_r)
        t41110_c = (t41109_tp, bty)
        t41111_c = PCons(t41110_c, NIL)
        t41112_tp = type_of(l41107_l)
        t41113_c = (t41112_tp, aty)
        t41114_ar = PCons(t41113_c, t41111_c)
        t41115_tp = inst(t41114_ar, l41105_ptm)
        t41116_ar = (t41115_tp, l41107_l)
        t41117_tp = mk_comb(t41116_ar)
        t41118_ar = (t41117_tp, l41108_r)
    return mk_comb(t41118_ar)
end
end
# source pair.ml:129:1101422
const t41119_evalres = let
    t41120_d = ((t11212_g))(PCons(t41064_g, PCons(t41068_g, PCons(t41072_g, NIL))))
    nothing
end
# source pair.ml:135:1101705
const t41121_g = let
    ml_ref(PCons(t41020_g, PCons(t41018_g, PCons(t41016_g, PCons(t41003_g, PCons(t40991_g, PCons(t40989_g, PCons(t40987_g, PCons(t40985_g, PCons(t14287_g, PCons(t14246_g, PCons(t14244_g, PCons(t13938_g, PCons(t8394_g, PCons(t7259_g, PCons(t7166_g, PCons(t7164_g, PCons(t7039_g, PCons(t6929_g, PCons(t6786_g, PCons(t6610_g, PCons(t6503_g, PCons(t6478_g, NIL)))))))))))))))))))))))
end
# source pair.ml:150:1102602
const t41122_g = let
    t41123_cell = MLRef(nothing)
    t41123_cell[] = (t41124_a) -> begin
    @nospecialize t41124_a
        return (t41125_a) -> begin
    @nospecialize t41125_a
            t41126_tryr = nothing
            try
                t41128_lv = ((t41103_g))(t41125_a)
                l41129_l = getfield((t41128_lv), 1)
                l41130_r = getfield((t41128_lv), 2)
                t41131_ar = t2006_g("SND", PCons(t41124_a, NIL))
                t41132_ar = (((t41123_cell[]))(t41131_ar))(l41130_r)
                t41133_ar = t2006_g("FST", PCons(t41124_a, NIL))
                t41134_ar = (((t41123_cell[]))(t41133_ar))(l41129_l)
                t41126_tryr = ml_append_list(t41134_ar, t41132_ar)
            catch t41135_exn
                if !(t41135_exn isa MLException); rethrow(); end
                t41127_tryd = false
                if !t41127_tryd
                    if ((t41135_exn) isa HolError)
                        t41126_tryr = PCons((t41124_a, t41125_a), NIL)
                        t41127_tryd = true
                    end
                end
                if !t41127_tryd; rethrow(); end
            end
    return t41126_tryr
end
end
    t41136_cell = MLRef(nothing)
    t41136_cell[] = (t41137_a) -> begin
    @nospecialize t41137_a
        return (t41138_a) -> begin
    @nospecialize t41138_a
            t41139_ifr = nothing
            if (is_var(t41137_a))
                t41139_ifr = PCons(t41137_a, t41138_a)
            else
                t41140_ifr = nothing
                if (is_comb(t41137_a))
                    t41141_ar = rand(t41137_a)
                    t41142_ar = (((t41136_cell[]))(t41141_ar))(t41138_a)
                    t41143_ar = rator(t41137_a)
                    t41140_ifr = (((t41136_cell[]))(t41143_ar))(t41142_ar)
                else
                    t41140_ifr = t41138_a
                end
                t41139_ifr = t41140_ifr
            end
    return t41139_ifr
end
end
    t41144_cell = MLRef(nothing)
    t41144_cell[] = (t41145_a) -> begin
    @nospecialize t41145_a
        return (t41146_a) -> begin
    @nospecialize t41146_a
            return (t41147_a) -> begin
    @nospecialize t41147_a
                t41148_scrut = (t41145_a, t41146_a)
                t41149_m = nothing
                t41150_md = false
                if !t41150_md
                    l41151_orns = nothing
                    l41152_oargs = nothing
                    if ((((getfield((t41148_scrut), 1)) isa PCons) && ((getfield((getfield((t41148_scrut), 1)), :head)) === true)) && ((getfield((t41148_scrut), 2)) isa PCons))
                        l41151_orns = getfield((getfield((t41148_scrut), 1)), :tail)
                        l41152_oargs = getfield((getfield((t41148_scrut), 2)), :tail)
                        t41153_ar = t332_g(t41147_a)
                        t41154_c = ((((t41144_cell[]))(l41151_orns))(l41152_oargs))(t41153_ar)
                        t41155_c = t325_g(t41147_a)
                        t41149_m = PCons(t41155_c, t41154_c)
                        t41150_md = true
                    end
                end
                if !t41150_md
                    l41156_orns = nothing
                    l41158_a = nothing
                    l41157_oargs = nothing
                    if ((((getfield((t41148_scrut), 1)) isa PCons) && ((getfield((getfield((t41148_scrut), 1)), :head)) === false)) && ((getfield((t41148_scrut), 2)) isa PCons))
                        l41156_orns = getfield((getfield((t41148_scrut), 1)), :tail)
                        l41158_a = getfield((getfield((t41148_scrut), 2)), :head)
                        l41157_oargs = getfield((getfield((t41148_scrut), 2)), :tail)
                        t41159_c = ((((t41144_cell[]))(l41156_orns))(l41157_oargs))(t41147_a)
                        t41149_m = PCons(l41158_a, t41159_c)
                        t41150_md = true
                    end
                end
                if !t41150_md
                    t41149_m = NIL
                    t41150_md = true
                end
                if !t41150_md
                    throw(Match_failure("pair.ml", 160, 4))
                end
    return t41149_m
end
end
end
    (t41160_a) -> begin
    @nospecialize t41160_a
        t41161_lv = ((t2146_g))(t41160_a)
        l41162_avs = getfield((t41161_lv), 1)
        l41163_def = getfield((t41161_lv), 2)
        t41164_tryr = nothing
        try
            t41166_ar = ((t5818_g))(l41163_def)
            t41167_ar = ((t1829_g))(t41166_ar)
            t41168_ar = ml_fst(t41167_ar)
            t41169_ar = is_const(t41168_ar)
            t41170_ifr = nothing
            if (ml_not(t41169_ar))
                t41170_ifr = t266_g(nothing)
            else
                t41171_ar = ml_deref(t41121_g)
                t41174_lv = t695_g((t41172_a) -> begin
    @nospecialize t41172_a
                    t41173_tp = ((((t8158_g))(t282_g))(t41172_a))(l41163_def)
    return (t41172_a, t41173_tp)
end, t41171_ar)
                l41175_th = getfield((t41174_lv), 1)
                l41176_th_ = getfield((t41174_lv), 2)
                t41177_ar = concl(l41175_th)
                t41178_ar = ((t2146_g))(t41177_ar)
                t41179_ar = ml_snd(t41178_ar)
                t41180_ar = ((((t8158_g))(t282_g))(l41176_th_))(t41179_ar)
                t41181_disc = ml_ignore(t41180_ar)
                t41182_disc = t1007_g(true, "Benign redefinition")
                t41183_ar = (((t6920_g))(l41162_avs))(l41176_th_)
                t41170_ifr = t6921_g(t41183_ar)
            end
            t41164_tryr = t41170_ifr
        catch t41184_exn
            if !(t41184_exn isa MLException); rethrow(); end
            t41165_tryd = false
            if !t41165_tryd
                if ((t41184_exn) isa HolError)
                    t41185_lv = dest_eq(l41163_def)
                    l41186_l = getfield((t41185_lv), 1)
                    l41187_r = getfield((t41185_lv), 2)
                    t41188_lv = ((t1829_g))(l41186_l)
                    l41189_fn = getfield((t41188_lv), 1)
                    l41190_args = getfield((t41188_lv), 2)
                    l41191_avs_ = t450_g(t41136_cell[], l41190_args, NIL)
                    t41192_ar = ((t632_g))(l41191_avs_)
                    t41193_ar = t918_g(l41191_avs_)
                    t41194_ar = ((t632_g))(t41193_ar)
                    t41195_ifr = nothing
                    if (ml_eq(t41194_ar, t41192_ar))
                        t41196_ar = (((t301_g))(ml_not))(is_var)
                        t41195_ifr = (((t339_g))(t41196_ar))(l41190_args)
                    else
                        t41197_ar = ((t284_g))(true)
                        t41195_ifr = (((t339_g))(t41197_ar))(l41190_args)
                    end
                    l41198_rns = t41195_ifr
                    t41199_ar = t842_g(l41198_rns, l41190_args)
                    t41200_ar = t640_g(ml_fst, t41199_ar)
                    t41201_ar = (((t301_g))(type_of))(ml_snd)
                    t41202_ar = (((t339_g))(t41201_ar))(t41200_ar)
                    t41203_ar = ((t1872_g))(l41163_def)
                    l41204_pvs = ((((t2373_g))("p"))(t41203_ar))(t41202_ar)
                    l41205_gargs = ((((t41144_cell[]))(l41198_rns))(l41190_args))(l41204_pvs)
                    t41209_ar = t384_g((t41206_a) -> begin
    @nospecialize t41206_a
                        return (t41207_a) -> begin
    @nospecialize t41207_a
                            t41208_ifr = nothing
                            if (ml_eq(t41206_a, t41207_a))
                                t41208_ifr = NIL
                            else
                                t41208_ifr = (((t41123_cell[]))(t41206_a))(t41207_a)
                            end
    return t41208_ifr
end
end, l41205_gargs, l41190_args)
                    l41210_reps = t788_g(t41209_ar)
                    l41211_l_ = t1818_g((l41189_fn, l41205_gargs))
                    l41212_r_ = (((t1894_g))(l41210_reps))(l41187_r)
                    t41213_ar = mk_eq((l41211_l_, l41212_r_))
                    l41214_th1 = t8298_g(t41213_ar)
                    l41215_slist = t842_g(l41190_args, l41205_gargs)
                    t41216_ar = ((t6839_g))(l41214_th1)
                    l41217_th2 = INST(l41215_slist, t41216_ar)
                    t41218_ar = ((t1894_g))(l41215_slist)
                    t41219_ar = (((t301_g))(t41218_ar))(ml_fst)
                    l41220_xreps = (((t339_g))(t41219_ar))(l41210_reps)
                    t41221_ar = t11251_g(PCons(t41064_g, PCons(t41068_g, NIL)))
                    t41222_ar = (((t301_g))(t5870_g))(t41221_ar)
                    l41223_threps = (((t339_g))(t41222_ar))(l41220_xreps)
                    t41224_ar = t6340_g(l41223_threps, l41187_r)
                    t41225_ar = t5870_g(t41224_ar)
                    l41226_th3 = TRANS(l41217_th2, t41225_ar)
                    t41227_ar = (((t6920_g))(l41162_avs))(l41226_th3)
                    l41228_th4 = t6921_g(t41227_ar)
                    t41229_c = ml_deref(t41121_g)
                    t41230_ar = PCons(l41228_th4, t41229_c)
                    t41231_disc = ml_assign!(t41121_g, t41230_ar)
                    t41164_tryr = l41228_th4
                    t41165_tryd = true
                end
            end
            if !t41165_tryd; rethrow(); end
        end
    return t41164_tryr
end
end
# source pair.ml:196:1104769
const t41232_g = let
    t41233_ar = t5809_g("CURRY(f:A#B->C) x y = f(x,y)")
    ((t41122_g))(t41233_ar)
end
# source pair.ml:199:1104835
const t41234_g = let
    t41235_ar = t5809_g("!f x y. UNCURRY(f:A->B->C)(x,y) = f x y")
    ((t41122_g))(t41235_ar)
end
# source pair.ml:202:1104914
const t41236_g = let
    t41237_ar = t5809_g("!f x y z. PASSOC (f:(A#B)#C->D) (x,y,z) = f ((x,y),z)")
    ((t41122_g))(t41237_ar)
end
# source pair.ml:209:1105247
function t41238_g(t41239_a, t41240_a)
    @nospecialize t41239_a
    @nospecialize t41240_a
    t41241_ifr = nothing
    if (is_abs(t41240_a))
        t41241_ifr = (((t6007_g))(t41239_a))(t41240_a)
    else
        t41242_lv = dest_comb(t41240_a)
        l41243_gabs = getfield((t41242_lv), 1)
        l41244_bod = getfield((t41242_lv), 2)
        t41245_lv = dest_abs(l41244_bod)
        l41246_f = getfield((t41245_lv), 1)
        l41247_qtm = getfield((t41245_lv), 2)
        t41248_lv = ((t2146_g))(l41247_qtm)
        l41249_xs = getfield((t41248_lv), 1)
        l41250_bod = getfield((t41248_lv), 2)
        t41251_ar = t5977_g(t41239_a, l41250_bod)
        t41252_ar = t450_g(t7328_g, l41249_xs, t41251_ar)
        t41253_ar = ABS(l41246_f, t41252_ar)
        t41241_ifr = (((t5853_g))(l41243_gabs))(t41253_ar)
    end
    return t41241_ifr
end
function t41238_g(t41254_a)
    @nospecialize t41254_a
    return (t41255_a) -> begin
    @nospecialize t41255_a
        return t41238_g(t41254_a, t41255_a)
end
end
# source pair.ml:220:1105721
const t41256_g = let
    l41257_projection_cache = ml_ref(NIL)
    l41359_create_projections = (t41258_a) -> begin
    @nospecialize t41258_a
        t41259_tryr = nothing
        try
            t41261_ar = ml_deref(l41257_projection_cache)
            t41259_tryr = t816_g(t41258_a, t41261_ar)
        catch t41262_exn
            if !(t41262_exn isa MLException); rethrow(); end
            t41260_tryd = false
            if !t41260_tryd
                if ((t41262_exn) isa HolError)
                    l41263_genty = get_const_type(t41258_a)
                    t41264_ar = (((t301_g))(ml_snd))(t1772_g)
                    t41265_ar = t441_g(t41264_ar, l41263_genty)
                    t41266_ar = dest_type(t41265_ar)
                    l41267_conty = ml_fst(t41266_ar)
                    t41268_ar = ml_deref(t14241_g)
                    t41269_lv = t816_g(l41267_conty, t41268_ar)
                    l41270_rth = getfield((t41269_lv), 3)
                    l41271_sth = ((t6839_g))(l41270_rth)
                    t41272_ar = concl(l41271_sth)
                    t41273_lv = ((t2149_g))(t41272_ar)
                    l41274_evs = getfield((t41273_lv), 1)
                    l41275_bod = getfield((t41273_lv), 2)
                    l41276_cjs = ((t2141_g))(l41275_bod)
                    t41277_ar = ((ml_curried(ml_eq, 2)))(t41258_a)
                    t41278_ar = (((t301_g))(t41277_ar))(ml_fst)
                    t41279_ar = (((t301_g))(t41278_ar))(dest_const)
                    t41280_ar = (((t301_g))(t41279_ar))(ml_fst)
                    t41281_ar = (((t301_g))(t41280_ar))(t1829_g)
                    t41282_ar = (((t301_g))(t41281_ar))(rand)
                    t41283_ar = (((t301_g))(t41282_ar))(t5817_g)
                    t41284_ar = (((t301_g))(t41283_ar))(ml_snd)
                    t41285_ar = (((t301_g))(t41284_ar))(t2146_g)
                    l41286_ourcj = t684_g(t41285_ar, l41276_cjs)
                    l41287_n = t752_g(l41286_ourcj, l41276_cjs)
                    t41288_lv = ((t2146_g))(l41286_ourcj)
                    l41289_avs = getfield((t41288_lv), 1)
                    l41290_eqn = getfield((t41288_lv), 2)
                    t41291_ar = rand(l41290_eqn)
                    t41292_lv = ((t1829_g))(t41291_ar)
                    l41293_con_ = getfield((t41292_lv), 1)
                    l41294_args = getfield((t41292_lv), 2)
                    t41295_ar = ((t632_g))(l41289_avs)
                    t41296_lv = t724_g(t41295_ar, l41294_args)
                    l41297_aargs = getfield((t41296_lv), 1)
                    l41298_zargs = getfield((t41296_lv), 2)
                    t41299_c = (((t339_g))(type_of))(l41298_zargs)
                    t41300_ar = rand(l41290_eqn)
                    t41301_ar = type_of(t41300_ar)
                    t41302_ar = (((t301_g))(ml_curried(mk_fun_ty, 2)))(type_of)
                    t41303_c = t450_g(t41302_ar, l41289_avs, t41301_ar)
                    t41304_ar = PCons(t41303_c, t41299_c)
                    t41305_c = concl(l41271_sth)
                    t41306_ar = PCons(t41305_c, NIL)
                    t41307_scrut = t1742_g(t41306_ar, t41304_ar)
                    t41308_m = nothing
                    t41309_md = false
                    if !t41309_md
                        l41311_gcon = nothing
                        l41310_gargs = nothing
                        if ((t41307_scrut) isa PCons)
                            l41311_gcon = getfield((t41307_scrut), :head)
                            l41310_gargs = getfield((t41307_scrut), :tail)
                            t41308_m = (l41311_gcon, l41310_gargs)
                            t41309_md = true
                        end
                    end
                    if !t41309_md
                        if ((t41307_scrut) isa PNil)
                            t41308_m = ml_failwith("create_projections")
                            t41309_md = true
                        end
                    end
                    if !t41309_md
                        throw(Match_failure("pair.ml", 237, 6))
                    end
                    t41312_lv = t41308_m
                    l41313_gcon = getfield((t41312_lv), 1)
                    l41314_gargs = getfield((t41312_lv), 2)
                    t41315_tp = t1818_g((l41313_gcon, l41289_avs))
                    t41316_tp = ml_append_list(l41297_aargs, l41314_gargs)
                    t41317_ar = (t41316_tp, t41315_tp)
                    t41318_tp = t1824_g(t41317_ar)
                    t41319_c = (t41318_tp, l41293_con_)
                    t41320_ar = PCons(t41319_c, NIL)
                    l41321_bth = INST(t41320_ar, l41271_sth)
                    t41322_ar = concl(l41321_bth)
                    t41323_ar = ((t2149_g))(t41322_ar)
                    t41324_ar = ml_snd(t41323_ar)
                    t41325_ar = ASSUME(t41324_ar)
                    t41326_ar = ((t6609_g))(t41325_ar)
                    l41327_cth = t366_g(l41287_n, t41326_ar)
                    t41328_ar = ((t5977_g))(t7360_g)
                    t41329_ar = ((t632_g))(l41289_avs)
                    t41330_ar = t431_g(t41329_ar, t6052_g, t41328_ar)
                    l41331_dth = t6333_g(t41330_ar, l41327_cth)
                    t41332_ar = concl(l41331_dth)
                    t41333_ar = ((t2146_g))(t41332_ar)
                    t41334_ar = ml_snd(t41333_ar)
                    t41335_ar = ((t5817_g))(t41334_ar)
                    t41336_ar = rator(t41335_ar)
                    l41337_eth = t6974_g(t41336_ar, l41331_dth)
                    t41338_ar = t450_g(t7028_g, l41274_evs, l41337_eth)
                    l41339_fth = t6468_g(l41321_bth, t41338_ar)
                    t41340_ar = concl(l41331_dth)
                    t41341_ar = ((t2146_g))(t41340_ar)
                    t41342_ar = ml_snd(t41341_ar)
                    t41343_ar = rand(t41342_ar)
                    l41344_zty = type_of(t41343_ar)
                    l41354_mk_projector = (t41345_a) -> begin
    @nospecialize t41345_a
                        l41346_ity = type_of(t41345_a)
                        t41347_tp = t1824_g((l41289_avs, t41345_a))
                        t41348_c = (t41347_tp, l41313_gcon)
                        t41349_ar = PCons(t41348_c, NIL)
                        t41350_ar = ((((t6453_g))(PCons((l41346_ity, l41344_zty), NIL)))(t41349_ar))(l41339_fth)
                        l41351_th = ((t6375_g))(t41350_ar)
                        t41352_ar = ((t13576_g))(l41351_th)
                        t41353_ar = ((t6839_g))(t41352_ar)
    return t5870_g(t41353_ar)
end
                    l41355_ths = (((t339_g))(l41354_mk_projector))(l41289_avs)
                    t41356_c = ml_deref(l41257_projection_cache)
                    t41357_ar = PCons((t41258_a, l41355_ths), t41356_c)
                    t41358_disc = ml_assign!(l41257_projection_cache, t41357_ar)
                    t41259_tryr = l41355_ths
                    t41260_tryd = true
                end
            end
            if !t41260_tryd; rethrow(); end
        end
    return t41259_tryr
end
    t41360_ar = ((t6377_g))(t40991_g)
    l41361_GEQ_CONV = ((t10225_g))(t41360_ar)
    t41362_ar = ((t10225_g))(t40991_g)
    l41363_DEGEQ_RULE = ((t6333_g))(t41362_ar)
    t41364_tp = t11388_g(PCons(t40989_g, PCons(t13548_g, PCons(t13483_g, NIL))))
    t41365_tp = t5809_g("(?) P ==> P (GABS P)")
    t41366_ar = (t41365_tp, t41364_tp)
    l41367_pth = t9927_g(t41366_ar)
    l41368_GABS_RULE = t8160_g(l41367_pth)
    t41369_cell = MLRef(nothing)
    t41369_cell[] = (t41370_a) -> begin
    @nospecialize t41370_a
        t41371_ar = frees(t41370_a)
        t41372_ifr = nothing
        if (ml_eq(t41371_ar, NIL))
            t41372_ifr = NIL
        else
            t41373_ifr = nothing
            if (is_var(t41370_a))
                t41374_c = REFL(t41370_a)
                t41373_ifr = PCons(t41374_c, NIL)
            else
                t41375_lv = ((t1829_g))(t41370_a)
                l41376_con = getfield((t41375_lv), 1)
                l41377_args = getfield((t41375_lv), 2)
                t41378_ar = dest_const(l41376_con)
                t41379_ar = ml_fst(t41378_ar)
                l41380_prjths = ((l41359_create_projections))(t41379_ar)
                t41381_ar = t325_g(l41380_prjths)
                t41382_ar = concl(t41381_ar)
                t41383_ar = rand(t41382_ar)
                l41384_atm = rand(t41383_ar)
                l41385_instn = ((((t7544_g))(NIL))(l41384_atm))(t41370_a)
                t41386_ar = ((t7437_g))(l41385_instn)
                l41387_arths = (((t339_g))(t41386_ar))(l41380_prjths)
                l41395_ths = (((t339_g))((t41388_a) -> begin
    @nospecialize t41388_a
                    t41389_ar = concl(t41388_a)
                    t41390_ar = ((t5817_g))(t41389_ar)
                    l41391_sths = ((t41369_cell[]))(t41390_ar)
                    t41392_ar = ((t6340_g))(PCons(t41388_a, NIL))
                    t41393_ar = ((t5977_g))(t41392_ar)
                    t41394_ar = ((t6333_g))(t41393_ar)
    return (((t339_g))(t41394_ar))(l41391_sths)
end))(l41387_arths)
                t41373_ifr = t1594_g(ml_curried(equals_thm, 2), l41395_ths)
            end
            t41372_ifr = t41373_ifr
        end
    return t41372_ifr
end
    l41396_unc_tm = mk_const(("UNCURRY", NIL))
    t41397_cell = MLRef(nothing)
    t41397_cell[] = (t41398_a) -> begin
    @nospecialize t41398_a
        t41399_ifr = nothing
        if (is_var(t41398_a))
            t41399_ifr = PCons(t41398_a, NIL)
        else
            t41400_lv = ((t41103_g))(t41398_a)
            l41401_l = getfield((t41400_lv), 1)
            l41402_r = getfield((t41400_lv), 2)
            t41403_ar = ((t41397_cell[]))(l41402_r)
            t41404_ar = ((t41397_cell[]))(l41401_l)
            t41399_ifr = ml_append_list(t41404_ar, t41403_ar)
        end
    return t41399_ifr
end
    t41405_cell = MLRef(nothing)
    t41405_cell[] = (t41406_a) -> begin
    @nospecialize t41406_a
        return (t41407_a) -> begin
    @nospecialize t41407_a
            t41408_ifr = nothing
            if (is_var(t41406_a))
                t41408_ifr = mk_abs((t41406_a, t41407_a))
            else
                t41409_lv = ((t41103_g))(t41406_a)
                l41410_s = getfield((t41409_lv), 1)
                l41411_t = getfield((t41409_lv), 2)
                t41412_ar = (((t41405_cell[]))(l41411_t))(t41407_a)
                t41413_tp = (((t41405_cell[]))(l41410_s))(t41412_ar)
                t41414_ar = (l41396_unc_tm, t41413_tp)
                t41408_ifr = t1993_g(t41414_ar)
            end
    return t41408_ifr
end
end
    t41415_cell = MLRef(nothing)
    t41415_cell[] = (t41416_a) -> begin
    @nospecialize t41416_a
        return (t41417_a) -> begin
    @nospecialize t41417_a
            t41418_ifr = nothing
            if (is_var(t41416_a))
                t41419_ar = mk_comb((t41417_a, t41416_a))
                t41418_ifr = t5839_g(t41419_ar)
            else
                t41420_lv = ((t41103_g))(t41416_a)
                l41421_s = getfield((t41420_lv), 1)
                l41422_t = getfield((t41420_lv), 2)
                l41423_f = rand(t41417_a)
                l41424_th1 = t6879_g(PCons(l41423_f, PCons(l41421_s, PCons(l41422_t, NIL))), t41234_g)
                l41425_th2 = (((t41415_cell[]))(l41421_s))(l41423_f)
                t41426_ar = concl(l41425_th2)
                t41427_ar = rand(t41426_ar)
                t41428_ar = (((t41415_cell[]))(l41422_t))(t41427_ar)
                t41429_ar = t5860_g(l41425_th2, l41422_t)
                t41430_ar = TRANS(t41429_ar, t41428_ar)
                t41418_ifr = TRANS(l41424_th1, t41430_ar)
            end
    return t41418_ifr
end
end
    l41510_GEN_BETA_CONV = (t41431_a) -> begin
    @nospecialize t41431_a
        t41432_tryr = nothing
        try
            t41432_tryr = t5839_g(t41431_a)
        catch t41434_exn
            if !(t41434_exn isa MLException); rethrow(); end
            t41433_tryd = false
            if !t41433_tryd
                if ((t41434_exn) isa HolError)
                    t41435_lv = dest_comb(t41431_a)
                    l41436_l = getfield((t41435_lv), 1)
                    l41437_r = getfield((t41435_lv), 2)
                    t41438_lv = ((t2216_g))(l41436_l)
                    l41439_vstr = getfield((t41438_lv), 1)
                    l41440_bod = getfield((t41438_lv), 2)
                    l41441_instn = ((((t7544_g))(NIL))(l41439_vstr))(l41437_r)
                    t41442_tryr = nothing
                    try
                        t41442_tryr = ((t41397_cell[]))(l41439_vstr)
                    catch t41444_exn
                        if !(t41444_exn isa MLException); rethrow(); end
                        t41443_tryd = false
                        if !t41443_tryd
                            if ((t41444_exn) isa HolError)
                                t41442_tryr = NIL
                                t41443_tryd = true
                            end
                        end
                        if !t41443_tryd; rethrow(); end
                    end
                    l41445_vs = t41442_tryr
                    t41446_bl = ml_neq(l41445_vs, NIL)
                    t41447_br = false
                    if t41446_bl
                        t41448_ar = ((t632_g))(l41445_vs)
                        t41449_ar = t918_g(l41445_vs)
                        t41450_ar = ((t632_g))(t41449_ar)
                        t41447_br = ml_eq(t41450_ar, t41448_ar)
                    end
                    t41451_ifr = nothing
                    if (t41447_br)
                        l41452_pat = (((t41405_cell[]))(l41439_vstr))(l41440_bod)
                        t41453_tp = (((t41415_cell[]))(l41439_vstr))(l41452_pat)
                        t41451_ifr = (l41452_pat, t41453_tp)
                    else
                        l41454_prjs = ((t41369_cell[]))(l41439_vstr)
                        l41455_th1 = t6340_g(l41454_prjs, l41440_bod)
                        t41456_ar = concl(l41455_th1)
                        l41457_bod_ = rand(t41456_ar)
                        t41458_tp = type_of(l41439_vstr)
                        t41459_tp = ((t1690_g))(PCons(l41439_vstr, PCons(l41457_bod_, NIL)))
                        t41460_ar = (t41459_tp, t41458_tp)
                        l41461_gv = t1683_g(t41460_ar)
                        t41462_tp = (((t1894_g))(PCons((l41461_gv, l41439_vstr), NIL)))(l41457_bod_)
                        t41463_ar = (l41461_gv, t41462_tp)
                        l41464_pat = mk_abs(t41463_ar)
                        t41465_ar = t5870_g(l41455_th1)
                        t41466_ar = mk_comb((l41464_pat, l41439_vstr))
                        t41467_ar = t5839_g(t41466_ar)
                        t41468_tp = TRANS(t41467_ar, t41465_ar)
                        t41451_ifr = (l41464_pat, t41468_tp)
                    end
                    t41469_lv = t41451_ifr
                    l41470_pat = getfield((t41469_lv), 1)
                    l41471_th2 = getfield((t41469_lv), 2)
                    t41472_ar = rand(l41436_l)
                    t41473_ar = t1812_g(t41472_ar)
                    t41474_ar = ((t2146_g))(t41473_ar)
                    l41475_avs = ml_fst(t41474_ar)
                    t41476_ar = rand(l41436_l)
                    t41477_ar = t1812_g(t41476_ar)
                    t41478_ar = ((t2146_g))(t41477_ar)
                    t41479_ar = ml_fst(t41478_ar)
                    l41480_th3 = (((t6920_g))(t41479_ar))(l41471_th2)
                    t41481_ar = rand(l41436_l)
                    l41482_f = t1806_g(t41481_ar)
                    t41483_ar = type_of(l41470_pat)
                    t41484_ar = type_of(l41482_f)
                    t41485_bl = ml_eq(t41484_ar, t41483_ar)
                    t41486_br = false
                    if t41485_bl
                        t41487_ar = concl(l41480_th3)
                        t41488_ar = vfree_in(l41482_f, t41487_ar)
                        t41486_br = ml_not(t41488_ar)
                    end
                    t41489_ifr = nothing
                    if (t41486_br)
                        t41489_ifr = l41482_f
                    else
                        t41490_tp = type_of(l41470_pat)
                        t41491_c = concl(l41480_th3)
                        t41492_ar = PCons(t41491_c, NIL)
                        t41493_tp = ((t1690_g))(t41492_ar)
                        t41494_ar = (t41493_tp, t41490_tp)
                        t41489_ifr = t1683_g(t41494_ar)
                    end
                    l41495_efn = t41489_ifr
                    t41496_ar = concl(l41480_th3)
                    t41497_tp = (((t1894_g))(PCons((l41495_efn, l41470_pat), NIL)))(t41496_ar)
                    t41498_ar = (l41495_efn, t41497_tp)
                    t41499_tp = ((t6931_g))(t41498_ar)
                    t41500_ar = (t41499_tp, l41470_pat)
                    l41501_th4 = (((t6937_g))(t41500_ar))(l41480_th3)
                    t41502_ar = ((t632_g))(l41475_avs)
                    t41503_ar = ml_iadd(t41502_ar, 1)
                    t41504_ar = t431_g(t41503_ar, t6052_g, l41361_GEQ_CONV)
                    l41505_th5 = t6333_g(t41504_ar, l41501_th4)
                    t41506_ar = ((l41368_GABS_RULE))(l41505_th5)
                    l41507_th6 = t6333_g(t5839_g, t41506_ar)
                    t41508_ar = ((t6839_g))(l41507_th6)
                    t41509_ar = ((l41363_DEGEQ_RULE))(t41508_ar)
                    t41432_tryr = (((t7437_g))(l41441_instn))(t41509_ar)
                    t41433_tryd = true
                end
            end
            if !t41433_tryd; rethrow(); end
        end
    return t41432_tryr
end
    l41510_GEN_BETA_CONV
end
# source pair.ml:329:1111018
const t41511_evalres = let
    t41512_tp = t5809_g("GABS (\\a. b) c")
    t41513_tp = (t41512_tp, t41256_g)
    t41514_ar = ("GEN_BETA_CONV", t41513_tp)
    t41515_d = ((t11215_g))(t41514_ar)
    nothing
end
# source pair.ml:337:1111491
const t41516_evalres = let
    t41517_tp = t5809_g("GABS (\\a. b) c")
    t41518_c = (t41517_tp, t41256_g)
    t41519_ar = PCons(t41518_c, NIL)
    t41520_d = ((t39111_g))(t41519_ar)
    nothing
end
# source pair.ml:339:1111544
const t41521_evalres = let
    t41522_d = t39141_g(PCons(t40985_g, PCons(t40987_g, NIL)))
    nothing
end
# source pair.ml:341:1111590
const t41523_evalres = let
    t41524_d = t40557_g(PCons(t41072_g, NIL))
    nothing
end
# source pair.ml:343:1111618
const t41525_evalres = let
    t41526_c = ml_deref(t14241_g)
    t41527_ar = PCons(("prod", (1, t41084_g, t41094_g)), t41526_c)
    t41528_d = ml_assign!(t14241_g, t41527_ar)
    nothing
end
# source pair.ml:350:1111952
const t41529_g = let
    t41530_tp = t17435_g(PCons(t41072_g, NIL))
    t41531_tp = t5809_g("!P:A#B->bool. (!p. P p) <=> (!p1 p2. P(p1,p2))")
    t41532_ar = (t41531_tp, t41530_tp)
    t9927_g(t41532_ar)
end
# source pair.ml:354:1112054
const t41533_g = let
    t41534_tp = t17435_g(PCons(t41072_g, NIL))
    t41535_tp = t5809_g("!P:A#B->bool. (?p. P p) <=> ?p1 p2. P(p1,p2)")
    t41536_ar = (t41535_tp, t41534_tp)
    t9927_g(t41536_ar)
end
# source pair.ml:358:1112154
const t41537_g = let
    t41538_tp = t11320_g(PCons(t41529_g, PCons(t13527_g, NIL)))
    t41539_tp = t5809_g("!t:A#B->C. (\\p. t p) = (\\(x,y). t(x,y))")
    t41540_ar = (t41539_tp, t41538_tp)
    t9927_g(t41540_ar)
end
# source pair.ml:362:1112274
const t41541_g = let
    t41542_tp = t11320_g(PCons(t41537_g, NIL))
    t41543_tp = t5809_g("!f:A->B->C. (\\(x,y). f x y) = (\\p. f (FST p) (SND p))")
    t41544_ar = (t41543_tp, t41542_tp)
    t9927_g(t41544_ar)
end
# source pair.ml:366:1112392
const t41545_g = let
    t41546_tp = t11320_g(PCons(t41529_g, PCons(t13527_g, NIL)))
    t41547_tp = t5809_g("!f:A#B#C->D. (\\t. f t) = (\\(x,y,z). f(x,y,z))")
    t41548_ar = (t41547_tp, t41546_tp)
    t9927_g(t41548_ar)
end
# source pair.ml:370:1112520
const t41549_g = let
    t41550_tp = t11320_g(PCons(t41545_g, NIL))
    t41551_tp = t5809_g("!f:A->B->C->D.\n   (\\(x,y,z). f x y z) = (\\t. f (FST t) (FST(SND t)) (SND(SND t)))")
    t41552_ar = (t41551_tp, t41550_tp)
    t9927_g(t41552_ar)
end
# source pair.ml:375:1112670
const t41553_g = let
    t41554_ar = t11320_g(PCons(t13527_g, PCons(t41529_g, NIL)))
    t41555_ar = ((t8574_g))(t9550_g)
    t41556_tp = (((t8548_g))(t41555_ar))(t41554_ar)
    t41557_tp = t5809_g("(!f:A#B->C. (\\(x,y). f (x,y)) = f) /\\\n   (!f:A#B#C->D. (\\(x,y,z). f (x,y,z)) = f) /\\\n   (!f:A#B#C#D->E. (\\(w,x,y,z). f (w,x,y,z)) = f)")
    t41558_ar = (t41557_tp, t41556_tp)
    t9927_g(t41558_ar)
end
# source pair.ml:381:1112906
const t41559_g = let
    t41560_ar = t11388_g(PCons(t13483_g, NIL))
    t41561_ar = t5809_g("\\(a,b). (f:A->B->C) a b")
    t41562_ar = ((t6794_g))(t41561_ar)
    t41563_ar = (((t301_g))(t9046_g))(t41562_ar)
    t41564_ar = ((t8739_g))(t41563_ar)
    t41565_ar = t5809_g("f:A->B->C")
    t41566_ar = ((t9222_g))(t41565_ar)
    t41567_ar = t11388_g(NIL)
    t41568_ar = (((t8548_g))(t9225_g))(t9062_g)
    t41569_ar = (((t8548_g))(t41568_ar))(t41567_ar)
    t41570_ar = (((t8548_g))(t41569_ar))(t9020_g)
    t41571_ar = (((t8548_g))(t41570_ar))(t41566_ar)
    t41572_ar = (((t8548_g))(t41571_ar))(t41564_ar)
    t41573_tp = (((t8548_g))(t41572_ar))(t41560_ar)
    t41574_tp = t5809_g("!P. (!f:A->B->C. P f) <=> (!f. P (\\a b. f(a,b)))")
    t41575_ar = (t41574_tp, t41573_tp)
    t9927_g(t41575_ar)
end
# source pair.ml:387:1113155
const t41576_g = let
    t41577_ar = t11320_g(PCons(t41559_g, NIL))
    t41578_ar = t5809_g("(?x. P x) <=> ~(!x. ~P x)")
    t41579_c = t17440_g(NIL, t41578_ar)
    t41580_ar = PCons(t41579_c, NIL)
    t41581_ar = t11326_g(t41580_ar)
    t41582_tp = (((t8548_g))(t41581_ar))(t41577_ar)
    t41583_tp = t5809_g("!P. (?f:A->B->C. P f) <=> (?f. P (\\a b. f(a,b)))")
    t41584_ar = (t41583_tp, t41582_tp)
    t9927_g(t41584_ar)
end
# source pair.ml:392:1113331
const t41585_g = let
    t41586_tp = t11320_g(PCons(t41576_g, PCons(t41553_g, NIL)))
    t41587_tp = t5809_g("!P:(A#B->C)->bool. (?f. P f) <=> (?f. P (\\(a,b). f a b))")
    t41588_ar = (t41587_tp, t41586_tp)
    t9927_g(t41588_ar)
end
# source pair.ml:396:1113468
const t41589_g = let
    t41590_tp = t11320_g(PCons(t41559_g, PCons(t41553_g, NIL)))
    t41591_tp = t5809_g("!P:(A#B->C)->bool. (!f. P f) <=> (!f. P (\\(a,b). f a b))")
    t41592_ar = (t41591_tp, t41590_tp)
    t9927_g(t41592_ar)
end
# source pair.ml:400:1113605
const t41593_g = let
    t41594_ar = t17435_g(NIL)
    t41595_ar = t11320_g(PCons(t41529_g, PCons(t41064_g, PCons(t41068_g, NIL))))
    t41596_tp = (((t8548_g))(t41595_ar))(t41594_ar)
    t41597_tp = t5809_g("!P:A->B->bool. (!x y. P x y) <=> !z. P (FST z) (SND z)")
    t41598_ar = (t41597_tp, t41596_tp)
    t9927_g(t41598_ar)
end
# source pair.ml:404:1113757
const t41599_g = let
    t41600_ar = t17435_g(NIL)
    t41601_ar = t11320_g(PCons(t41533_g, PCons(t41064_g, PCons(t41068_g, NIL))))
    t41602_tp = (((t8548_g))(t41601_ar))(t41600_ar)
    t41603_tp = t5809_g("!P:A->B->bool. (?x y. P x y) <=> ?z. P (FST z) (SND z)")
    t41604_ar = (t41603_tp, t41602_tp)
    t9927_g(t41604_ar)
end
# source pair.ml:408:1113909
const t41605_g = let
    t41606_ar = ((t11329_g))(NIL)
    t41607_c = ((t6377_g))(t41072_g)
    t41608_ar = PCons(t41607_c, NIL)
    t41609_ar = t11311_g(t6052_g, t41608_ar)
    t41610_c = ((t6377_g))(t13483_g)
    t41611_ar = PCons(t41610_c, NIL)
    t41612_ar = t11311_g(t5977_g, t41611_ar)
    t41613_ar = ((t11330_g))(NIL)
    t41614_ar = (((t8548_g))(t9225_g))(t9062_g)
    t41615_ar = (((t8548_g))(t41614_ar))(t9020_g)
    t41616_ar = (((t8548_g))(t41615_ar))(t41613_ar)
    t41617_ar = (((t8548_g))(t41616_ar))(t9225_g)
    t41618_ar = (((t8548_g))(t41617_ar))(t41612_ar)
    t41619_ar = (((t8548_g))(t41618_ar))(t41609_ar)
    t41620_tp = (((t8548_g))(t41619_ar))(t41606_ar)
    t41621_tp = t5809_g("!P. (!f:A->B#C. P f) <=> (!g h. P(\\a. g a,h a))")
    t41622_ar = (t41621_tp, t41620_tp)
    t9927_g(t41622_ar)
end
# source pair.ml:414:1114193
const t41623_g = let
    t41624_ar = t11320_g(PCons(t41605_g, NIL))
    t41625_ar = t5809_g("(?x. P x) <=> ~(!x. ~P x)")
    t41626_c = t17440_g(NIL, t41625_ar)
    t41627_ar = PCons(t41626_c, NIL)
    t41628_ar = t11320_g(t41627_ar)
    t41629_tp = (((t8548_g))(t41628_ar))(t41624_ar)
    t41630_tp = t5809_g("!P. (?f:A->B#C. P f) <=> (?g h. P(\\a. g a,h a))")
    t41631_ar = (t41630_tp, t41629_tp)
    t9927_g(t41631_ar)
end
# source pair.ml:419:1114373
const t41632_g = let
    t41633_tp = t11320_g(PCons(t41605_g, PCons(t14244_g, PCons(t13483_g, NIL))))
    t41634_tp = t5809_g("!P:(A->B)->(A->C)->bool. (!f g. P f g) <=> (!h. P (FST o h) (SND o h))")
    t41635_ar = (t41634_tp, t41633_tp)
    t9927_g(t41635_ar)
end
# source pair.ml:423:1114537
const t41636_g = let
    t41637_tp = t11320_g(PCons(t41623_g, PCons(t14244_g, PCons(t13483_g, NIL))))
    t41638_tp = t5809_g("!P:(A->B)->(A->C)->bool. (?f g. P f g) <=> (?h. P (FST o h) (SND o h))")
    t41639_ar = (t41638_tp, t41637_tp)
    t9927_g(t41639_ar)
end
# source pair.ml:427:1114701
const t41640_g = let
    t41641_ar = ((t11330_g))(PCons(t13483_g, NIL))
    t41642_ar = t5809_g("\\b a. (f:B->A->C) a b")
    t41643_ar = ((t9224_g))(t41642_ar)
    t41644_ar = t5809_g("f:B->A->C")
    t41645_ar = ((t9223_g))(t41644_ar)
    t41646_ar = t9477_g(t41645_ar)
    t41647_c = (((t8548_g))(t41646_ar))(t41643_ar)
    t41648_c = PCons(t41647_c, NIL)
    t41649_ar = t5809_g("\\b a. (f:A->B->C) a b")
    t41650_ar = ((t9224_g))(t41649_ar)
    t41651_ar = t5809_g("f:A->B->C")
    t41652_ar = ((t9223_g))(t41651_ar)
    t41653_ar = t9477_g(t41652_ar)
    t41654_c = (((t8548_g))(t41653_ar))(t41650_ar)
    t41655_ar = PCons(t41654_c, t41648_c)
    t41656_ar = ((t8574_g))(t9225_g)
    t41657_ar = (((t8548_g))(t41656_ar))(t9062_g)
    t41658_ar = (((t8549_g))(t41657_ar))(t41655_ar)
    t41659_tp = (((t8548_g))(t41658_ar))(t41641_ar)
    t41660_tp = t5809_g("!P:(A->B->C)->bool. (?f. P f) <=> (?f. P (\\a b. f b a))")
    t41661_ar = (t41660_tp, t41659_tp)
    t9927_g(t41661_ar)
end
# source pair.ml:440:1115277
const t41662_g = let
    t41663_ar = t11320_g(PCons(t13527_g, PCons(t41529_g, NIL)))
    t41664_ar = (((t301_g))(t5990_g))(t5966_g)
    t41665_ar = t11311_g(t41664_ar, PCons(t6786_g, NIL))
    t41666_ar = (((t8548_g))(t9225_g))(t41665_ar)
    t41667_tp = (((t8548_g))(t41666_ar))(t41663_ar)
    t41668_tp = t5809_g("!P:A->B->bool. (!(x,y). P x y) <=> (!x y. P x y)")
    t41669_ar = (t41668_tp, t41667_tp)
    t9927_g(t41669_ar)
end
# source pair.ml:445:1115482
const t41670_g = let
    t41671_c = (((t11270_g))(PCons(t13483_g, NIL)))(t13812_g)
    t41672_ar = PCons(t41671_c, PCons(t41529_g, NIL))
    t41673_ar = t11320_g(t41672_ar)
    t41674_ar = t5809_g("(~p <=> ~q) ==> (p <=> q)")
    t41675_ar = ((t14044_g))(t41674_ar)
    t41676_ar = t9360_g(t41675_ar)
    t41677_ar = (((t8548_g))(t9225_g))(t41676_ar)
    t41678_tp = (((t8548_g))(t41677_ar))(t41673_ar)
    t41679_tp = t5809_g("!P:A->B->bool. (?(x,y). P x y) <=> (?x y. P x y)")
    t41680_ar = (t41679_tp, t41678_tp)
    t9927_g(t41680_ar)
end
# source pair.ml:454:1115946
const t41681_g = let
    t41682_ar = t11320_g(PCons(t13527_g, PCons(t41529_g, NIL)))
    t41683_ar = (((t301_g))(t5990_g))(t5966_g)
    t41684_ar = t11311_g(t41683_ar, PCons(t6786_g, NIL))
    t41685_ar = (((t8548_g))(t9225_g))(t41684_ar)
    t41686_tp = (((t8548_g))(t41685_ar))(t41682_ar)
    t41687_tp = t5809_g("!P:A->B->C->bool. (!(x,y,z). P x y z) <=> (!x y z. P x y z)")
    t41688_ar = (t41687_tp, t41686_tp)
    t9927_g(t41688_ar)
end
# source pair.ml:459:1116163
const t41689_g = let
    t41690_c = (((t11270_g))(PCons(t13483_g, NIL)))(t13812_g)
    t41691_ar = PCons(t41690_c, PCons(t41529_g, NIL))
    t41692_ar = t11320_g(t41691_ar)
    t41693_ar = t5809_g("(~p <=> ~q) ==> (p <=> q)")
    t41694_ar = ((t14044_g))(t41693_ar)
    t41695_ar = t9360_g(t41694_ar)
    t41696_ar = (((t8548_g))(t9225_g))(t41695_ar)
    t41697_tp = (((t8548_g))(t41696_ar))(t41692_ar)
    t41698_tp = t5809_g("!P:A->B->C->bool. (?(x,y,z). P x y z) <=> (?x y z. P x y z)")
    t41699_ar = (t41698_tp, t41697_tp)
    t9927_g(t41699_ar)
end
# source pair.ml:468:1116639
const t41700_g = let
    t41701_tp = t11320_g(PCons(t41541_g, NIL))
    t41702_tp = t5809_g("!P. (@(x:A,y:B). P x y) = (@p. P (FST p) (SND p))")
    t41703_ar = (t41702_tp, t41701_tp)
    t9927_g(t41703_ar)
end
# source pair.ml:472:1116755
const t41704_g = let
    t41705_ar = ((t17434_g))(NIL)
    t41706_ar = t11320_g(PCons(t41533_g, NIL))
    t41707_ar = (((t8779_g))("c"))(t9360_g)
    t41708_ar = (((t8779_g))("PQ"))(t9360_g)
    t41709_c = ((t6377_g))(t41072_g)
    t41710_ar = PCons(t41709_c, NIL)
    t41711_ar = t11326_g(t41710_ar)
    t41712_ar = ((t12106_g))("![c]; c")
    t41713_c = t11320_g(PCons(t41537_g, NIL))
    t41714_ar = PCons(t41713_c, PCons(t15265_g, NIL))
    t41715_ar = t5809_g("(\\ (x:A,y:B). P x y:bool) = (\\p. P (FST p) (SND p))")
    t41716_ar = (((t9575_g))(t41715_ar))(t8981_g)
    t41717_ar = ((t12106_g))("!P Q; (@x0 y0. P0) PQ")
    t41718_ar = (((t8548_g))(t41717_ar))(t41716_ar)
    t41719_ar = (((t8549_g))(t41718_ar))(t41714_ar)
    t41720_ar = (((t8548_g))(t41719_ar))(t41712_ar)
    t41721_ar = (((t8548_g))(t41720_ar))(t41711_ar)
    t41722_ar = (((t8548_g))(t41721_ar))(t41708_ar)
    t41723_ar = (((t8548_g))(t41722_ar))(t41707_ar)
    t41724_ar = (((t8548_g))(t41723_ar))(t41706_ar)
    t41725_tp = (((t8548_g))(t41724_ar))(t41705_ar)
    t41726_tp = t5809_g("!P Q. (?x:A y:B. P x y) /\\ (!x y. P x y ==> Q(x,y)) ==> Q (@(x,y). P x y)")
    t41727_ar = (t41726_tp, t41725_tp)
    t9927_g(t41727_ar)
end
# source pair.ml:486:1117478
const t41728_g = let
    t41729_ar = ((t10225_g))(t40985_g)
    l41730_let1_CONV = (((t5919_g))(t41729_ar))(t41256_g)
    l41731_lete_CONV = ((t10225_g))(t40987_g)
    t41732_cell = MLRef(nothing)
    t41732_cell[] = (t41733_a) -> begin
    @nospecialize t41733_a
        l41734_tm_ = rator(t41733_a)
        t41735_tryr = nothing
        try
            t41735_tryr = ((l41730_let1_CONV))(t41733_a)
        catch t41737_exn
            if !(t41737_exn isa MLException); rethrow(); end
            t41736_tryd = false
            if !t41736_tryd
                if ((t41737_exn) isa HolError)
                    t41738_ar = rand(t41733_a)
                    t41739_ar = ((t41732_cell[]))(l41734_tm_)
                    l41740_th1 = t5860_g(t41739_ar, t41738_ar)
                    t41741_ar = concl(l41740_th1)
                    t41742_ar = rand(t41741_ar)
                    l41743_th2 = ((t41256_g))(t41742_ar)
                    t41735_tryr = TRANS(l41740_th1, l41743_th2)
                    t41736_tryd = true
                end
            end
            if !t41736_tryd; rethrow(); end
        end
    return t41735_tryr
end
    (t41744_a) -> begin
    @nospecialize t41744_a
        t41745_lv = ((t1829_g))(t41744_a)
        l41746_ltm = getfield((t41745_lv), 1)
        l41747_pargs = getfield((t41745_lv), 2)
        t41748_ar = dest_const(l41746_ltm)
        t41749_ar = ml_fst(t41748_ar)
        t41750_bl = ml_neq(t41749_ar, "LET")
        t41751_br = true
        if !(t41750_bl)
            t41751_br = ml_eq(l41747_pargs, NIL)
        end
        t41752_ifr = nothing
        if (t41751_br)
            t41752_ifr = ml_failwith("let_CONV")
        else
            l41753_abstm = t325_g(l41747_pargs)
            t41754_lv = ((t2303_g))(l41753_abstm)
            l41755_vs = getfield((t41754_lv), 1)
            l41756_bod = getfield((t41754_lv), 2)
            l41757_es = t332_g(l41747_pargs)
            l41758_n = ((t632_g))(l41757_es)
            t41759_ar = ((t632_g))(l41755_vs)
            t41760_ifr = nothing
            if (ml_neq(t41759_ar, l41758_n))
                t41760_ifr = ml_failwith("let_CONV")
            else
                t41760_ifr = t5919_g(t41732_cell[], l41731_lete_CONV, t41744_a)
            end
            t41752_ifr = t41760_ifr
        end
    return t41752_ifr
end
end
# source pair.ml:505:1118160
const t41761_g = let
    l41770_is_trivlet = (t41762_a) -> begin
    @nospecialize t41762_a
        t41763_tryr = nothing
        try
            t41765_lv = t2304_g(t41762_a)
            l41766_assigs = getfield((t41765_lv), 1)
            l41767_bod = getfield((t41765_lv), 2)
            t41768_ar = ((t275_g))(ml_curried(ml_eq, 2))
            t41763_tryr = t592_g(t41768_ar, l41766_assigs)
        catch t41769_exn
            if !(t41769_exn isa MLException); rethrow(); end
            t41764_tryd = false
            if !t41764_tryd
                if ((t41769_exn) isa HolError)
                    t41763_tryr = false
                    t41764_tryd = true
                end
            end
            if !t41764_tryd; rethrow(); end
        end
    return t41763_tryr
end
    t41771_tp = ((t40967_g))(PCons(t41072_g, PCons(t41022_g, NIL)))
    t41772_tp = t5809_g("((x,y) = a) <=> (x = FST a) /\\ (y = SND a)")
    t41773_ar = (t41772_tp, t41771_tp)
    l41774_pth = t9927_g(t41773_ar)
    l41775_rewr1_CONV = t11246_g(t6264_g, PCons(l41774_pth, NIL))
    t41776_ar = t5809_g("a /\\ T <=> a")
    t41777_c = ((t14044_g))(t41776_ar)
    t41778_c = PCons(t41777_c, NIL)
    t41779_ar = t5809_g("(x = x) <=> T")
    t41780_c = ((t14044_g))(t41779_ar)
    t41781_ar = PCons(t41780_c, t41778_c)
    t41782_ar = (((t301_g))(t5990_g))(t6262_g)
    l41783_rewr2_RULE = t11261_g(t41782_ar, t41781_ar)
    l41801_PROVE_DEPAIRING_EXISTS = (t41784_a) -> begin
    @nospecialize t41784_a
        l41785_th1 = ((l41775_rewr1_CONV))(t41784_a)
        t41786_ar = concl(l41785_th1)
        l41787_tm1 = rand(t41786_ar)
        l41788_cjs = ((t2141_g))(l41787_tm1)
        l41789_vars = (((t339_g))(t5817_g))(l41788_cjs)
        t41790_ar = ASSUME(l41787_tm1)
        t41791_ar = t5870_g(l41785_th1)
        l41792_th2 = EQ_MP(t41791_ar, t41790_ar)
        t41793_ar = t450_g(t6974_g, l41789_vars, l41792_th2)
        l41794_th3 = t6670_g(t41793_ar)
        t41798_ar = (((t339_g))((t41795_a) -> begin
    @nospecialize t41795_a
            t41796_tp = ((t5817_g))(t41795_a)
            t41797_tp = rand(t41795_a)
    return (t41797_tp, t41796_tp)
end))(l41788_cjs)
        l41799_th4 = INST(t41798_ar, l41794_th3)
        t41800_ar = ((l41783_rewr2_RULE))(l41799_th4)
    return (((t6613_g))(t41800_ar))(t6480_g)
end
    (t41802_a) -> begin
    @nospecialize t41802_a
        l41805_gl = t41802_a
        l41803_asl = getfield((t41802_a), 1)
        l41804_w = getfield((t41802_a), 2)
        t41806_tryr = nothing
        try
            t41806_tryr = (((t2398_g))(l41770_is_trivlet))(l41804_w)
        catch t41808_exn
            if !(t41808_exn isa MLException); rethrow(); end
            t41807_tryd = false
            if !t41807_tryd
                if ((t41808_exn) isa HolError)
                    t41806_tryr = (((t2398_g))(t2327_g))(l41804_w)
                    t41807_tryd = true
                end
            end
            if !t41807_tryd; rethrow(); end
        end
        l41809_path = t41806_tryr
        l41810_tm = (((t2416_g))(l41809_path))(l41804_w)
        t41811_lv = t2304_g(l41810_tm)
        l41812_assigs = getfield((t41811_lv), 1)
        l41813_bod = getfield((t41811_lv), 2)
        l41818_abbrevs = t669_g((t41814_a) -> begin
    @nospecialize t41814_a
            l41815_x = getfield((t41814_a), 1)
            l41816_y = getfield((t41814_a), 2)
            t41817_ifr = nothing
            if (ml_eq(l41815_x, l41816_y))
                t41817_ifr = t266_g(nothing)
            else
                t41817_ifr = mk_eq((l41815_x, l41816_y))
            end
    return t41817_ifr
end, l41812_assigs)
        t41819_ar = (((t301_g))(t783_g))(frees)
        t41820_ar = (((t301_g))(t41819_ar))(t5818_g)
        l41821_lvars = t450_g(t41820_ar, l41818_abbrevs, NIL)
        t41822_ar = frees(l41804_w)
        t41823_ar = (((t301_g))(t783_g))(t2020_g)
        t41824_ar = (((t301_g))(t41823_ar))(ml_snd)
        l41825_avoids = t450_g(t41824_ar, l41803_asl, t41822_ar)
        t41826_ar = t1862_g(l41825_avoids, l41821_lvars)
        t41827_ar = t842_g(t41826_ar, l41821_lvars)
        l41828_rename = ((ml_curried(vsubst, 2)))(t41827_ar)
        l41835_abbrevs_ = (((t339_g))((t41829_a) -> begin
    @nospecialize t41829_a
            t41830_lv = dest_eq(t41829_a)
            l41831_l = getfield((t41830_lv), 1)
            l41832_r = getfield((t41830_lv), 2)
            t41833_tp = ((l41828_rename))(l41831_l)
            t41834_ar = (t41833_tp, l41832_r)
    return mk_eq(t41834_ar)
end))(l41818_abbrevs)
        l41836_deprths = (((t339_g))(l41801_PROVE_DEPAIRING_EXISTS))(l41835_abbrevs_)
        t41844_ar = ((t296_g))((t41837_a) -> begin
    @nospecialize t41837_a
            l41838_asl_ = getfield((t41837_a), 1)
            l41839_w_ = getfield((t41837_a), 2)
            l41840_tm_ = (((t2416_g))(l41809_path))(l41839_w_)
            t41841_ar = ((t41728_g))(l41840_tm_)
            t41842_ar = ((t284_g))(t41841_ar)
            t41843_ar = (((t6287_g))(l41809_path))(t41842_ar)
    return ((t8871_g))(t41843_ar)
end)
        t41849_ar = (((t8648_g))(t9489_g))((t41845_a) -> begin
    @nospecialize t41845_a
            l41846_th_ = t5870_g(t41845_a)
            t41847_ar = ((t8694_g))(l41846_th_)
            t41848_ar = t8984_g(l41846_th_)
    return (((t8548_g))(t41848_ar))(t41847_ar)
end)
        t41850_ar = t8592_g(t41849_ar, l41836_deprths)
    return ((((t8548_g))(t41850_ar))(t41844_ar))(l41805_gl)
end
end
# source pair.ml:550:1120147
function t41851_g(t41852_a)
    @nospecialize t41852_a
    t41853_cell = MLRef(nothing)
    t41853_cell[] = (t41854_a) -> begin
    @nospecialize t41854_a
        t41855_scrut = t41854_a
        t41856_m = nothing
        t41857_md = false
        if !t41857_md
            if (((t41855_scrut) isa Application) && (((getfield((t41855_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t41855_scrut), :fn)), :name)), "LET"))))
                t41856_m = REFL(t41854_a)
                t41857_md = true
            end
        end
        if !t41857_md
            l41858_l = nothing
            l41859_r = nothing
            if ((t41855_scrut) isa Application)
                l41858_l = getfield((t41855_scrut), :fn)
                l41859_r = getfield((t41855_scrut), :arg)
                t41856_m = t5991_g(t41853_cell[], t41852_a, t41854_a)
                t41857_md = true
            end
        end
        if !t41857_md
            t41856_m = ml_failwith("SUBLET_CONV")
            t41857_md = true
        end
        if !t41857_md
            throw(Match_failure("pair.ml", 552, 4))
        end
    return t41856_m
end
    return (t41860_a) -> begin
    @nospecialize t41860_a
        t41861_ifr = nothing
        if (((t2327_g))(t41860_a))
            t41861_ifr = ((t41853_cell[]))(t41860_a)
        else
            t41861_ifr = ml_failwith("SUBLET_CONV")
        end
    return t41861_ifr
end
end
# source pair.ml:559:1120442
