# Generated from HOL Light source `equal.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# Type and constructor declarations from equal.ml
mutable struct _E26 <: MLException
    f1;
    f2;
end
ml_tag(::_E26) = 1000002
ml_fields(x::_E26) = (x.f1, x.f2)
# source equal.ml:16:184581
# source equal.ml:22:184847
const t5817_g = let
    (((t301_g))(rand))(rator)
end
# source equal.ml:24:184875
const t5818_g = let
    (((t301_g))(ml_fst))(dest_eq)
end
# source equal.ml:26:184902
const t5819_g = let
    (((t301_g))(ml_snd))(dest_eq)
end
# source equal.ml:32:185170
const t5820_g = let
    t5821_cell = MLRef(nothing)
    t5821_cell[] = (t5822_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5822_a
        return (t5823_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5823_a
            t5824_bl = t764_g(t5823_a, t5822_a)
            t5825_br = true
            if !(t5824_bl)
                t5826_bl = t416_g(get_const_type, t5823_a)
                t5827_br = false
                if t5826_bl
                    t5828_ar = ((t4198_g))(t5823_a)
                    t5827_br = ml_not(t5828_ar)
                end
                t5825_br = t5827_br
            end
            t5829_ifr = nothing
            if (t5825_br)
                t5830_ar = ml_string_concat(t5823_a, "'")
                t5829_ifr = (((t5821_cell[]))(t5822_a))(t5830_ar)
            else
                t5829_ifr = t5823_a
            end
    return t5829_ifr
end
end
    (t5831_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5831_a
        return (t5832_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5832_a
            t5833_lv = dest_var(t5832_a)
            l5834_s = getfield((t5833_lv), 1)
            l5835_ty = getfield((t5833_lv), 2)
            t5836_ar = (((t301_g))(ml_fst))(dest_var)
            t5837_ar = t669_g(t5836_ar, t5831_a)
            l5838_s_ = (((t5821_cell[]))(t5837_ar))(l5834_s)
    return mk_var((l5838_s_, l5835_ty))
end
end
end
# source equal.ml:46:185702
function t5839_g(t5840_a)
    Base.Experimental.@force_compile
    @nospecialize t5840_a
    t5841_tryr = nothing
    try
        t5841_tryr = BETA(t5840_a)
    catch t5843_exn
        if !(t5843_exn isa MLException); rethrow(); end
        t5842_tryd = false
        if !t5842_tryd
            if ((t5843_exn) isa HolError)
                t5844_tryr = nothing
                try
                    t5846_lv = dest_comb(t5840_a)
                    l5847_f = getfield((t5846_lv), 1)
                    l5848_arg = getfield((t5846_lv), 2)
                    l5849_v = t1806_g(l5847_f)
                    t5850_ar = mk_comb((l5847_f, l5849_v))
                    t5851_ar = BETA(t5850_ar)
                    t5844_tryr = INST(PCons((l5848_arg, l5849_v), NIL), t5851_ar)
                catch t5852_exn
                    if !(t5852_exn isa MLException); rethrow(); end
                    t5845_tryd = false
                    if !t5845_tryd
                        if ((t5852_exn) isa HolError)
                            t5844_tryr = ml_failwith("BETA_CONV: Not a beta-redex")
                            t5845_tryd = true
                        end
                    end
                    if !t5845_tryd; rethrow(); end
                end
                t5841_tryr = t5844_tryr
                t5842_tryd = true
            end
        end
        if !t5842_tryd; rethrow(); end
    end
    return t5841_tryr
end
# source equal.ml:57:186157
function t5853_g(t5854_a)
    Base.Experimental.@force_compile
    @nospecialize t5854_a
    l5855_rth = REFL(t5854_a)
    return (t5856_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5856_a
        t5857_tryr = nothing
        try
            t5857_tryr = MK_COMB((l5855_rth, t5856_a))
        catch t5859_exn
            if !(t5859_exn isa MLException); rethrow(); end
            t5858_tryd = false
            if !t5858_tryd
                if ((t5859_exn) isa HolError)
                    t5857_tryr = ml_failwith("AP_TERM")
                    t5858_tryd = true
                end
            end
            if !t5858_tryd; rethrow(); end
        end
    return t5857_tryr
end
end
# source equal.ml:62:186281
function t5860_g(t5861_a, t5862_a)
    Base.Experimental.@force_compile
    @nospecialize t5861_a
    @nospecialize t5862_a
    t5863_tryr = nothing
    try
        t5865_tp = REFL(t5862_a)
        t5866_ar = (t5861_a, t5865_tp)
        t5863_tryr = MK_COMB(t5866_ar)
    catch t5867_exn
        if !(t5867_exn isa MLException); rethrow(); end
        t5864_tryd = false
        if !t5864_tryd
            if ((t5867_exn) isa HolError)
                t5863_tryr = ml_failwith("AP_THM")
                t5864_tryd = true
            end
        end
        if !t5864_tryd; rethrow(); end
    end
    return t5863_tryr
end
function t5860_g(t5868_a)
    Base.Experimental.@force_compile
    @nospecialize t5868_a
    return (t5869_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5869_a
        return t5860_g(t5868_a, t5869_a)
end
end
# source equal.ml:66:186367
function t5870_g(t5871_a)
    Base.Experimental.@force_compile
    @nospecialize t5871_a
    l5872_tm = concl(t5871_a)
    t5873_lv = dest_eq(l5872_tm)
    l5874_l = getfield((t5873_lv), 1)
    l5875_r = getfield((t5873_lv), 2)
    l5876_lth = REFL(l5874_l)
    t5877_ar = rator(l5872_tm)
    t5878_ar = rator(t5877_ar)
    t5879_tp = (((t5853_g))(t5878_ar))(t5871_a)
    t5880_ar = (t5879_tp, l5876_lth)
    t5881_ar = MK_COMB(t5880_ar)
    return EQ_MP(t5881_ar, l5876_lth)
end
# source equal.ml:72:186511
function t5882_g(t5883_a, t5884_a)
    Base.Experimental.@force_compile
    @nospecialize t5883_a
    @nospecialize t5884_a
    t5885_tryr = nothing
    try
        t5887_ar = REFL(t5884_a)
        t5888_ar = REFL(t5883_a)
        t5885_tryr = TRANS(t5888_ar, t5887_ar)
    catch t5889_exn
        if !(t5889_exn isa MLException); rethrow(); end
        t5886_tryd = false
        if !t5886_tryd
            if ((t5889_exn) isa HolError)
                t5885_tryr = ml_failwith("ALPHA")
                t5886_tryd = true
            end
        end
        if !t5886_tryd; rethrow(); end
    end
    return t5885_tryr
end
function t5882_g(t5890_a)
    Base.Experimental.@force_compile
    @nospecialize t5890_a
    return (t5891_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5891_a
        return t5882_g(t5890_a, t5891_a)
end
end
# source equal.ml:76:186605
function t5892_g(t5893_a, t5894_a)
    Base.Experimental.@force_compile
    @nospecialize t5893_a
    @nospecialize t5894_a
    l5895_res = t1941_g(t5893_a, t5894_a)
    return t5882_g(t5894_a, l5895_res)
end
function t5892_g(t5896_a)
    Base.Experimental.@force_compile
    @nospecialize t5896_a
    return (t5897_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5897_a
        return t5892_g(t5896_a, t5897_a)
end
end
# source equal.ml:80:186671
function t5898_g(t5899_a, t5900_a)
    Base.Experimental.@force_compile
    @nospecialize t5899_a
    @nospecialize t5900_a
    t5901_ifr = nothing
    if (is_abs(t5900_a))
        t5901_ifr = t5892_g(t5899_a, t5900_a)
    else
        t5902_lv = dest_comb(t5900_a)
        l5903_b = getfield((t5902_lv), 1)
        l5904_abs = getfield((t5902_lv), 2)
        t5905_ar = t5892_g(t5899_a, l5904_abs)
        t5901_ifr = (((t5853_g))(l5903_b))(t5905_ar)
    end
    return t5901_ifr
end
function t5898_g(t5906_a)
    Base.Experimental.@force_compile
    @nospecialize t5906_a
    return (t5907_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5907_a
        return t5898_g(t5906_a, t5907_a)
end
end
# source equal.ml:85:186802
function t5908_g(t5909_a)
    Base.Experimental.@force_compile
    @nospecialize t5909_a
    l5910_afn = t5853_g(t5909_a)
    return (t5911_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5911_a
        l5912_lth = getfield((t5911_a), 1)
        l5913_rth = getfield((t5911_a), 2)
        t5914_tp = ((l5910_afn))(l5912_lth)
        t5915_ar = (t5914_tp, l5913_rth)
    return MK_COMB(t5915_ar)
end
end
# source equal.ml:93:187130
function t5916_g(t5917_a)
    Base.Experimental.@force_compile
    @nospecialize t5917_a
    return ml_failwith("NO_CONV")
end
# source equal.ml:95:187183
const t5918_g = let
    REFL
end
# source equal.ml:101:187454
function t5919_g(t5920_a, t5921_a, t5922_a)
    Base.Experimental.@force_compile
    @nospecialize t5920_a
    @nospecialize t5921_a
    @nospecialize t5922_a
    l5923_th1 = ((t5920_a))(t5922_a)
    t5924_ar = concl(l5923_th1)
    t5925_ar = rand(t5924_ar)
    l5926_th2 = ((t5921_a))(t5925_ar)
    return TRANS(l5923_th1, l5926_th2)
end
function t5919_g(t5927_a)
    Base.Experimental.@force_compile
    @nospecialize t5927_a
    return (t5928_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5928_a
        return (t5929_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5929_a
        return t5919_g(t5927_a, t5928_a, t5929_a)
end
end
end
# source equal.ml:107:187601
function t5930_g(t5931_a, t5932_a, t5933_a)
    Base.Experimental.@force_compile
    @nospecialize t5931_a
    @nospecialize t5932_a
    @nospecialize t5933_a
    t5934_tryr = nothing
    try
        t5934_tryr = ((t5931_a))(t5933_a)
    catch t5936_exn
        if !(t5936_exn isa MLException); rethrow(); end
        t5935_tryd = false
        if !t5935_tryd
            if ((t5936_exn) isa HolError)
                t5934_tryr = ((t5932_a))(t5933_a)
                t5935_tryd = true
            end
        end
        if !t5935_tryd; rethrow(); end
    end
    return t5934_tryr
end
function t5930_g(t5937_a)
    Base.Experimental.@force_compile
    @nospecialize t5937_a
    return (t5938_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5938_a
        return (t5939_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5939_a
        return t5930_g(t5937_a, t5938_a, t5939_a)
end
end
end
# source equal.ml:111:187708
const t5940_g = let
    ((t476_g))((t5941_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5941_a
        return (t5942_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5942_a
    return (((t5930_g))(t5941_a))(t5942_a)
end
end)
end
# source equal.ml:113:187788
function t5943_g(t5944_a)
    Base.Experimental.@force_compile
    @nospecialize t5944_a
    return t450_g((t5945_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5945_a
        return (t5946_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5946_a
    return (((t5919_g))(t5945_a))(t5946_a)
end
end, t5944_a, t5918_g)
end
# source equal.ml:116:187884
const t5947_g = let
    t5948_cell = MLRef(nothing)
    t5948_cell[] = (t5949_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5949_a
        return (t5950_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5950_a
            t5951_ar = ((t5948_cell[]))(t5949_a)
            t5952_ar = (((t5919_g))(t5949_a))(t5951_ar)
    return t5930_g(t5952_ar, t5918_g, t5950_a)
end
end
    t5948_cell[]
end
# source equal.ml:121:188007
function t5953_g(t5954_a, t5955_a)
    Base.Experimental.@force_compile
    @nospecialize t5954_a
    @nospecialize t5955_a
    l5956_th = ((t5954_a))(t5955_a)
    t5957_ar = concl(l5956_th)
    t5958_lv = dest_eq(t5957_ar)
    l5959_l = getfield((t5958_lv), 1)
    l5960_r = getfield((t5958_lv), 2)
    t5961_ifr = nothing
    if (aconv(l5959_l, l5960_r))
        t5961_ifr = ml_failwith("CHANGED_CONV")
    else
        t5961_ifr = l5956_th
    end
    return t5961_ifr
end
function t5953_g(t5962_a)
    Base.Experimental.@force_compile
    @nospecialize t5962_a
    return (t5963_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5963_a
        return t5953_g(t5962_a, t5963_a)
end
end
# source equal.ml:127:188173
function t5964_g(t5965_a)
    Base.Experimental.@force_compile
    @nospecialize t5965_a
    return (((t5930_g))(t5965_a))(t5918_g)
end
# source equal.ml:133:188459
function t5966_g(t5967_a, t5968_a)
    Base.Experimental.@force_compile
    @nospecialize t5967_a
    @nospecialize t5968_a
    t5969_scrut = t5968_a
    t5970_m = nothing
    t5971_md = false
    if !t5971_md
        l5972_l = nothing
        l5973_r = nothing
        if ((t5969_scrut) isa Application)
            l5972_l = getfield((t5969_scrut), :fn)
            l5973_r = getfield((t5969_scrut), :arg)
            t5974_ar = ((t5967_a))(l5972_l)
            t5970_m = t5860_g(t5974_ar, l5973_r)
            t5971_md = true
        end
    end
    if !t5971_md
        t5970_m = ml_failwith("RATOR_CONV: Not a combination")
        t5971_md = true
    end
    if !t5971_md
        throw(Match_failure("equal.ml", 135, 4))
    end
    return t5970_m
end
function t5966_g(t5975_a)
    Base.Experimental.@force_compile
    @nospecialize t5975_a
    return (t5976_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5976_a
        return t5966_g(t5975_a, t5976_a)
end
end
# source equal.ml:139:188616
function t5977_g(t5978_a, t5979_a)
    Base.Experimental.@force_compile
    @nospecialize t5978_a
    @nospecialize t5979_a
    t5980_scrut = t5979_a
    t5981_m = nothing
    t5982_md = false
    if !t5982_md
        l5983_l = nothing
        l5984_r = nothing
        if ((t5980_scrut) isa Application)
            l5983_l = getfield((t5980_scrut), :fn)
            l5984_r = getfield((t5980_scrut), :arg)
            t5985_tp = ((t5978_a))(l5984_r)
            t5986_tp = REFL(l5983_l)
            t5987_ar = (t5986_tp, t5985_tp)
            t5981_m = MK_COMB(t5987_ar)
            t5982_md = true
        end
    end
    if !t5982_md
        t5981_m = ml_failwith("RAND_CONV: Not a combination")
        t5982_md = true
    end
    if !t5982_md
        throw(Match_failure("equal.ml", 141, 3))
    end
    return t5981_m
end
function t5977_g(t5988_a)
    Base.Experimental.@force_compile
    @nospecialize t5988_a
    return (t5989_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5989_a
        return t5977_g(t5988_a, t5989_a)
end
end
# source equal.ml:145:188774
const t5990_g = let
    (((t301_g))(t5966_g))(t5977_g)
end
# source equal.ml:147:188816
function t5991_g(t5992_a, t5993_a, t5994_a)
    Base.Experimental.@force_compile
    @nospecialize t5992_a
    @nospecialize t5993_a
    @nospecialize t5994_a
    t5995_scrut = t5994_a
    t5996_m = nothing
    t5997_md = false
    if !t5997_md
        l5998_l = nothing
        l5999_r = nothing
        if ((t5995_scrut) isa Application)
            l5998_l = getfield((t5995_scrut), :fn)
            l5999_r = getfield((t5995_scrut), :arg)
            t6000_tp = ((t5993_a))(l5999_r)
            t6001_tp = ((t5992_a))(l5998_l)
            t6002_ar = (t6001_tp, t6000_tp)
            t5996_m = MK_COMB(t6002_ar)
            t5997_md = true
        end
    end
    if !t5997_md
        t5996_m = ml_failwith("COMB2_CONV: Not a combination")
        t5997_md = true
    end
    if !t5997_md
        throw(Match_failure("equal.ml", 149, 3))
    end
    return t5996_m
end
function t5991_g(t6003_a)
    Base.Experimental.@force_compile
    @nospecialize t6003_a
    return (t6004_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6004_a
        return (t6005_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6005_a
        return t5991_g(t6003_a, t6004_a, t6005_a)
end
end
end
# source equal.ml:153:188990
const t6006_g = let
    ((t296_g))(t5991_g)
end
# source equal.ml:165:189743
const t6007_g = let
    l6018_renamed_conv = (t6008_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6008_a
        return (t6009_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6009_a
            return (t6010_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6010_a
                return (t6011_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6011_a
                    t6012_tp = type_of(t6009_a)
                    t6013_tp = ((t1690_g))(t6011_a)
                    t6014_ar = (t6013_tp, t6012_tp)
                    l6015_gv = t1683_g(t6014_ar)
                    t6016_ar = vsubst(PCons((l6015_gv, t6009_a), NIL), t6010_a)
                    t6017_tp = ((t6008_a))(t6016_ar)
    return (l6015_gv, t6017_tp)
end
end
end
end
    (t6019_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6019_a
        return (t6020_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6020_a
            t6021_lv = dest_abs(t6020_a)
            l6022_v = getfield((t6021_lv), 1)
            l6023_bod = getfield((t6021_lv), 2)
            l6024_th = ((t6019_a))(l6023_bod)
            t6025_tryr = nothing
            try
                t6025_tryr = ABS(l6022_v, l6024_th)
            catch t6027_exn
                if !(t6027_exn isa MLException); rethrow(); end
                t6026_tryd = false
                if !t6026_tryd
                    if ((t6027_exn) isa HolError)
                        t6028_c = hyp(l6024_th)
                        l6029_avoid = PCons(l6023_bod, t6028_c)
                        t6030_lv = (((((l6018_renamed_conv))(t6019_a))(l6022_v))(l6023_bod))(l6029_avoid)
                        l6031_gv = getfield((t6030_lv), 1)
                        l6032_gth = getfield((t6030_lv), 2)
                        t6033_tryr = nothing
                        try
                            t6033_tryr = ABS(l6031_gv, l6032_gth)
                        catch t6035_exn
                            if !(t6035_exn isa MLException); rethrow(); end
                            t6034_tryd = false
                            if !t6034_tryd
                                if ((t6035_exn) isa HolError)
                                    t6036_ar = hyp(l6032_gth)
                                    t6037_ar = ml_append_list(l6029_avoid, t6036_ar)
                                    t6038_lv = (((((l6018_renamed_conv))(t6019_a))(l6022_v))(l6023_bod))(t6037_ar)
                                    l6039_gv_ = getfield((t6038_lv), 1)
                                    l6040_gth_ = getfield((t6038_lv), 2)
                                    t6033_tryr = ABS(l6039_gv_, l6040_gth_)
                                    t6034_tryd = true
                                end
                            end
                            if !t6034_tryd; rethrow(); end
                        end
                        l6041_gth = t6033_tryr
                        l6042_gtm = concl(l6041_gth)
                        t6043_lv = dest_eq(l6042_gtm)
                        l6044_l = getfield((t6043_lv), 1)
                        l6045_r = getfield((t6043_lv), 2)
                        t6046_ar = frees(l6042_gtm)
                        l6047_v_ = variant(t6046_ar, l6022_v)
                        l6048_l_ = t1941_g(l6047_v_, l6044_l)
                        l6049_r_ = t1941_g(l6047_v_, l6045_r)
                        t6050_ar = mk_eq((l6048_l_, l6049_r_))
                        t6051_ar = t5882_g(l6042_gtm, t6050_ar)
                        t6025_tryr = EQ_MP(t6051_ar, l6041_gth)
                        t6026_tryd = true
                    end
                end
                if !t6026_tryd; rethrow(); end
            end
    return t6025_tryr
end
end
end
# source equal.ml:185:190417
function t6052_g(t6053_a, t6054_a)
    Base.Experimental.@force_compile
    @nospecialize t6053_a
    @nospecialize t6054_a
    t6055_ifr = nothing
    if (is_abs(t6054_a))
        t6055_ifr = (((t6007_g))(t6053_a))(t6054_a)
    else
        t6056_ar = ((t6007_g))(t6053_a)
        t6055_ifr = t5977_g(t6056_ar, t6054_a)
    end
    return t6055_ifr
end
function t6052_g(t6057_a)
    Base.Experimental.@force_compile
    @nospecialize t6057_a
    return (t6058_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6058_a
        return t6052_g(t6057_a, t6058_a)
end
end
# source equal.ml:189:190518
function t6059_g(t6060_a, t6061_a)
    Base.Experimental.@force_compile
    @nospecialize t6060_a
    @nospecialize t6061_a
    t6062_scrut = t6061_a
    t6063_m = nothing
    t6064_md = false
    if !t6064_md
        if ((t6062_scrut) isa Application)
            t6063_m = (((t6006_g))(t6060_a))(t6061_a)
            t6064_md = true
        end
    end
    if !t6064_md
        if ((t6062_scrut) isa Abstraction)
            t6063_m = (((t6007_g))(t6060_a))(t6061_a)
            t6064_md = true
        end
    end
    if !t6064_md
        t6063_m = REFL(t6061_a)
        t6064_md = true
    end
    if !t6064_md
        throw(Match_failure("equal.ml", 190, 2))
    end
    return t6063_m
end
function t6059_g(t6065_a)
    Base.Experimental.@force_compile
    @nospecialize t6065_a
    return (t6066_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6066_a
        return t6059_g(t6065_a, t6066_a)
end
end
# source equal.ml:195:190645
function t6067_g(t6068_a, t6069_a)
    Base.Experimental.@force_compile
    @nospecialize t6068_a
    @nospecialize t6069_a
    t6070_lv = dest_comb(t6069_a)
    l6071_lop = getfield((t6070_lv), 1)
    l6072_r = getfield((t6070_lv), 2)
    t6073_lv = dest_comb(l6071_lop)
    l6074_op = getfield((t6073_lv), 1)
    l6075_l = getfield((t6073_lv), 2)
    t6076_tp = ((t6068_a))(l6072_r)
    t6077_ar = ((t6068_a))(l6075_l)
    t6078_tp = (((t5853_g))(l6074_op))(t6077_ar)
    t6079_ar = (t6078_tp, t6076_tp)
    return MK_COMB(t6079_ar)
end
function t6067_g(t6080_a)
    Base.Experimental.@force_compile
    @nospecialize t6080_a
    return (t6081_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6081_a
        return t6067_g(t6080_a, t6081_a)
end
end
# source equal.ml:201:190799
function t6082_g(t6083_a, t6084_a, t6085_a)
    Base.Experimental.@force_compile
    @nospecialize t6083_a
    @nospecialize t6084_a
    @nospecialize t6085_a
    t6086_lv = dest_comb(t6085_a)
    l6087_lop = getfield((t6086_lv), 1)
    l6088_r = getfield((t6086_lv), 2)
    t6089_lv = dest_comb(l6087_lop)
    l6090_op = getfield((t6089_lv), 1)
    l6091_l = getfield((t6089_lv), 2)
    t6092_tp = ((t6084_a))(l6088_r)
    t6093_ar = ((t6083_a))(l6091_l)
    t6094_tp = (((t5853_g))(l6090_op))(t6093_ar)
    t6095_ar = (t6094_tp, t6092_tp)
    return MK_COMB(t6095_ar)
end
function t6082_g(t6096_a)
    Base.Experimental.@force_compile
    @nospecialize t6096_a
    return (t6097_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6097_a
        return (t6098_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6098_a
        return t6082_g(t6096_a, t6097_a, t6098_a)
end
end
end
# source equal.ml:212:191300
# source equal.ml:214:191335
const t6099_initres = let
    l6113_THENQC = (t6100_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6100_a
        return (t6101_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6101_a
            return (t6102_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6102_a
                t6103_tryr = nothing
                try
                    l6105_th1 = ((t6100_a))(t6102_a)
                    t6106_tryr = nothing
                    try
                        t6108_ar = concl(l6105_th1)
                        t6109_ar = rand(t6108_ar)
                        l6110_th2 = ((t6101_a))(t6109_ar)
                        t6106_tryr = TRANS(l6105_th1, l6110_th2)
                    catch t6111_exn
                        if !(t6111_exn isa MLException); rethrow(); end
                        t6107_tryd = false
                        if !t6107_tryd
                            if ((t6111_exn) isa HolError)
                                t6106_tryr = l6105_th1
                                t6107_tryd = true
                            end
                        end
                        if !t6107_tryd; rethrow(); end
                    end
                    t6103_tryr = t6106_tryr
                catch t6112_exn
                    if !(t6112_exn isa MLException); rethrow(); end
                    t6104_tryd = false
                    if !t6104_tryd
                        if ((t6112_exn) isa HolError)
                            t6103_tryr = ((t6101_a))(t6102_a)
                            t6104_tryd = true
                        end
                    end
                    if !t6104_tryd; rethrow(); end
                end
    return t6103_tryr
end
end
end
    l6124_THENCQC = (t6114_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6114_a
        return (t6115_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6115_a
            return (t6116_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6116_a
                l6117_th1 = ((t6114_a))(t6116_a)
                t6118_tryr = nothing
                try
                    t6120_ar = concl(l6117_th1)
                    t6121_ar = rand(t6120_ar)
                    l6122_th2 = ((t6115_a))(t6121_ar)
                    t6118_tryr = TRANS(l6117_th1, l6122_th2)
                catch t6123_exn
                    if !(t6123_exn isa MLException); rethrow(); end
                    t6119_tryd = false
                    if !t6119_tryd
                        if ((t6123_exn) isa HolError)
                            t6118_tryr = l6117_th1
                            t6119_tryd = true
                        end
                    end
                    if !t6119_tryd; rethrow(); end
                end
    return t6118_tryr
end
end
end
    l6141_COMB_QCONV = (t6125_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6125_a
        return (t6126_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6126_a
            t6127_scrut = t6126_a
            t6128_m = nothing
            t6129_md = false
            if !t6129_md
                l6130_l = nothing
                l6131_r = nothing
                if ((t6127_scrut) isa Application)
                    l6130_l = getfield((t6127_scrut), :fn)
                    l6131_r = getfield((t6127_scrut), :arg)
                    t6132_tryr = nothing
                    try
                        l6134_th1 = ((t6125_a))(l6130_l)
                        t6135_tryr = nothing
                        try
                            l6137_th2 = ((t6125_a))(l6131_r)
                            t6135_tryr = MK_COMB((l6134_th1, l6137_th2))
                        catch t6138_exn
                            if !(t6138_exn isa MLException); rethrow(); end
                            t6136_tryd = false
                            if !t6136_tryd
                                if ((t6138_exn) isa HolError)
                                    t6135_tryr = t5860_g(l6134_th1, l6131_r)
                                    t6136_tryd = true
                                end
                            end
                            if !t6136_tryd; rethrow(); end
                        end
                        t6132_tryr = t6135_tryr
                    catch t6139_exn
                        if !(t6139_exn isa MLException); rethrow(); end
                        t6133_tryd = false
                        if !t6133_tryd
                            if ((t6139_exn) isa HolError)
                                t6140_ar = ((t6125_a))(l6131_r)
                                t6132_tryr = (((t5853_g))(l6130_l))(t6140_ar)
                                t6133_tryd = true
                            end
                        end
                        if !t6133_tryd; rethrow(); end
                    end
                    t6128_m = t6132_tryr
                    t6129_md = true
                end
            end
            if !t6129_md
                t6128_m = ml_failwith("COMB_QCONV: Not a combination")
                t6129_md = true
            end
            if !t6129_md
                throw(Match_failure("equal.ml", 229, 4))
            end
    return t6128_m
end
end
    t6142_cell = MLRef(nothing)
    t6142_cell[] = (t6143_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6143_a
        return (t6144_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6144_a
            t6145_ar = ((t6142_cell[]))(t6143_a)
    return ((((l6124_THENCQC))(t6143_a))(t6145_ar))(t6144_a)
end
end
    l6162_CHECKQC = (t6146_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6146_a
        return (t6147_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6147_a
            return (t6148_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6148_a
                l6149_th = ((t6147_a))(t6148_a)
                t6150_ar = hyp(l6149_th)
                t6151_ifr = nothing
                if (ml_eq(t6150_ar, NIL))
                    t6151_ifr = l6149_th
                else
                    t6152_ar = ml_deref(t6146_a)
                    t6156_scrut = t640_g((t6153_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6153_a
                        t6154_ar = hyp(l6149_th)
                        t6155_ar = ((ml_curried(vfree_in, 2)))(t6153_a)
    return t620_g(t6155_ar, t6154_ar)
end, t6152_ar)
                    t6157_m = nothing
                    t6158_md = false
                    if !t6158_md
                        if ((t6156_scrut) isa PNil)
                            t6157_m = l6149_th
                            t6158_md = true
                        end
                    end
                    if !t6158_md
                        l6159_v = nothing
                        if ((t6156_scrut) isa PCons)
                            l6159_v = getfield((t6156_scrut), :head)
                            t6160_c = hyp(l6149_th)
                            t6161_ar = _E26(l6159_v, t6160_c)
                            t6157_m = ml_raise(t6161_ar)
                            t6158_md = true
                        end
                    end
                    if !t6158_md
                        throw(Match_failure("equal.ml", 246, 4))
                    end
                    t6151_ifr = t6157_m
                end
    return t6151_ifr
end
end
end
    l6202_SUB_QCONV = (t6163_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6163_a
        return (t6164_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6164_a
            return (t6165_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6165_a
                t6166_scrut = t6165_a
                t6167_m = nothing
                t6168_md = false
                if !t6168_md
                    l6169_v = nothing
                    l6170_bod = nothing
                    if ((t6166_scrut) isa Abstraction)
                        l6169_v = getfield((t6166_scrut), :binder)
                        l6170_bod = getfield((t6166_scrut), :body)
                        l6171_outer = ml_deref(t6163_a)
                        t6172_tryr = nothing
                        try
                            t6174_disc = ml_assign!(t6163_a, PCons(l6169_v, l6171_outer))
                            l6175_th = (((t6007_g))(t6164_a))(t6165_a)
                            t6176_disc = ml_assign!(t6163_a, l6171_outer)
                            t6172_tryr = l6175_th
                        catch t6177_exn
                            if !(t6177_exn isa MLException); rethrow(); end
                            t6173_tryd = false
                            if !t6173_tryd
                                l6178_e = t6177_exn
                                t6179_disc = ml_assign!(t6163_a, l6171_outer)
                                t6180_scrut = l6178_e
                                t6181_m = nothing
                                t6182_md = false
                                if !t6182_md
                                    l6183_v_ = nothing
                                    l6184_hyps = nothing
                                    if ((t6180_scrut) isa _E26)
                                        l6183_v_ = getfield((t6180_scrut), :f1)
                                        l6184_hyps = getfield((t6180_scrut), :f2)
                                        if (ml_eq(l6183_v_, l6169_v))
                                            t6185_tp = type_of(l6169_v)
                                            t6186_tp = ((t1690_g))(PCons(l6170_bod, l6184_hyps))
                                            t6187_ar = (t6186_tp, t6185_tp)
                                            l6188_gv = t1683_g(t6187_ar)
                                            t6189_tp = vsubst(PCons((l6188_gv, l6169_v), NIL), l6170_bod)
                                            t6190_ar = (l6188_gv, t6189_tp)
                                            t6191_ar = mk_abs(t6190_ar)
                                            l6192_gth = (((t6007_g))(t6164_a))(t6191_ar)
                                            l6193_gtm = concl(l6192_gth)
                                            t6194_ar = frees(l6193_gtm)
                                            l6195_v_ = variant(t6194_ar, l6169_v)
                                            t6196_ar = ((t5817_g))(l6193_gtm)
                                            l6197_l_ = t1941_g(l6195_v_, t6196_ar)
                                            t6198_ar = rand(l6193_gtm)
                                            l6199_r_ = t1941_g(l6195_v_, t6198_ar)
                                            t6200_ar = mk_eq((l6197_l_, l6199_r_))
                                            t6201_ar = t5882_g(l6193_gtm, t6200_ar)
                                            t6181_m = EQ_MP(t6201_ar, l6192_gth)
                                            t6182_md = true
                                        end
                                    end
                                end
                                if !t6182_md
                                    t6181_m = ml_raise(l6178_e)
                                    t6182_md = true
                                end
                                if !t6182_md
                                    throw(Match_failure("equal.ml", 258, 11))
                                end
                                t6172_tryr = t6181_m
                                t6173_tryd = true
                            end
                            if !t6173_tryd; rethrow(); end
                        end
                        t6167_m = t6172_tryr
                        t6168_md = true
                    end
                end
                if !t6168_md
                    t6167_m = (((l6141_COMB_QCONV))(t6164_a))(t6165_a)
                    t6168_md = true
                end
                if !t6168_md
                    throw(Match_failure("equal.ml", 250, 4))
                end
    return t6167_m
end
end
end
    t6203_cell = MLRef(nothing)
    t6204_cell = MLRef(nothing)
    t6205_cell = MLRef(nothing)
    t6206_cell = MLRef(nothing)
    t6207_cell = MLRef(nothing)
    t6203_cell[] = (t6208_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6208_a
        return (t6209_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6209_a
            return (t6210_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6210_a
                t6211_ar = (((t6203_cell[]))(t6208_a))(t6209_a)
                t6212_ar = (((l6202_SUB_QCONV))(t6208_a))(t6211_ar)
    return t5930_g(t6209_a, t6212_ar, t6210_a)
end
end
end
    t6204_cell[] = (t6213_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6213_a
        return (t6214_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6214_a
            return (t6215_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6215_a
                t6216_ar = ((t6142_cell[]))(t6214_a)
                t6217_ar = (((t6204_cell[]))(t6213_a))(t6214_a)
                t6218_ar = (((l6202_SUB_QCONV))(t6213_a))(t6217_ar)
    return ((((l6113_THENQC))(t6218_ar))(t6216_ar))(t6215_a)
end
end
end
    t6205_cell[] = (t6219_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6219_a
        return (t6220_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6220_a
            return (t6221_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6221_a
                t6222_ar = (((t6205_cell[]))(t6219_a))(t6220_a)
                t6223_ar = (((l6124_THENCQC))(t6220_a))(t6222_ar)
                t6224_ar = (((t6205_cell[]))(t6219_a))(t6220_a)
                t6225_ar = (((l6202_SUB_QCONV))(t6219_a))(t6224_ar)
    return ((((l6113_THENQC))(t6225_ar))(t6223_ar))(t6221_a)
end
end
end
    t6206_cell[] = (t6226_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6226_a
        return (t6227_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6227_a
            return (t6228_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6228_a
                t6229_ar = (((t6206_cell[]))(t6226_a))(t6227_a)
                t6230_ar = (((l6124_THENCQC))(t6227_a))(t6229_ar)
                t6231_ar = (((t6206_cell[]))(t6226_a))(t6227_a)
                t6232_ar = (((l6202_SUB_QCONV))(t6226_a))(t6231_ar)
                t6233_ar = (((l6124_THENCQC))(t6232_ar))(t6230_ar)
                t6234_ar = ((t6142_cell[]))(t6227_a)
    return ((((l6113_THENQC))(t6234_ar))(t6233_ar))(t6228_a)
end
end
end
    t6207_cell[] = (t6235_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6235_a
        return (t6236_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6236_a
            return (t6237_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6237_a
                t6238_ar = (((t6207_cell[]))(t6235_a))(t6236_a)
                t6239_ar = (((l6202_SUB_QCONV))(t6235_a))(t6238_ar)
                t6240_ar = ((t6142_cell[]))(t6236_a)
    return ((((l6113_THENQC))(t6240_ar))(t6239_ar))(t6237_a)
end
end
end
    l6249_DEPTH = (t6241_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6241_a
        return (t6242_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6242_a
            return (t6243_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6243_a
                l6244_bvs = ml_ref(NIL)
                t6245_tryr = nothing
                try
                    t6247_ar = (((l6162_CHECKQC))(l6244_bvs))(t6242_a)
                    t6245_tryr = ((((t6241_a))(l6244_bvs))(t6247_ar))(t6243_a)
                catch t6248_exn
                    if !(t6248_exn isa MLException); rethrow(); end
                    t6246_tryd = false
                    if !t6246_tryd
                        if ((t6248_exn) isa HolError)
                            t6245_tryr = REFL(t6243_a)
                            t6246_tryd = true
                        end
                    end
                    if !t6246_tryd; rethrow(); end
                end
    return t6245_tryr
end
end
end
    t6250_tp = ((l6249_DEPTH))(t6207_cell[])
    t6251_tp = ((l6249_DEPTH))(t6206_cell[])
    t6252_tp = ((l6249_DEPTH))(t6205_cell[])
    t6253_tp = ((l6249_DEPTH))(t6204_cell[])
    t6254_tp = ((l6249_DEPTH))(t6203_cell[])
    t6255_lv = (t6254_tp, t6253_tp, t6252_tp, t6251_tp, t6250_tp)
    l6256_ONCE_DEPTH_CONV = getfield((t6255_lv), 1)
    l6257_DEPTH_CONV = getfield((t6255_lv), 2)
    l6258_REDEPTH_CONV = getfield((t6255_lv), 3)
    l6259_TOP_DEPTH_CONV = getfield((t6255_lv), 4)
    l6260_TOP_SWEEP_CONV = getfield((t6255_lv), 5)
    (l6256_ONCE_DEPTH_CONV, l6257_DEPTH_CONV, l6258_REDEPTH_CONV, l6259_TOP_DEPTH_CONV, l6260_TOP_SWEEP_CONV)
end
const t6261_g = getfield(t6099_initres, 1)
const t6262_g = getfield(t6099_initres, 2)
const t6263_g = getfield(t6099_initres, 3)
const t6264_g = getfield(t6099_initres, 4)
const t6265_g = getfield(t6099_initres, 5)
# source equal.ml:293:194756
function t6266_g(t6267_a, t6268_a, t6269_a)
    Base.Experimental.@force_compile
    @nospecialize t6267_a
    @nospecialize t6268_a
    @nospecialize t6269_a
    t6270_scrut = t6269_a
    t6271_m = nothing
    t6272_md = false
    if !t6272_md
        l6273_op_ = nothing
        l6274_l = nothing
        l6275_r = nothing
        if (((t6270_scrut) isa Application) && ((getfield((t6270_scrut), :fn)) isa Application))
            l6273_op_ = getfield((getfield((t6270_scrut), :fn)), :fn)
            l6274_l = getfield((getfield((t6270_scrut), :fn)), :arg)
            l6275_r = getfield((t6270_scrut), :arg)
            t6276_ar = ml_compare(l6273_op_, t6267_a)
            if (ml_eq(t6276_ar, 0))
                t6277_lv = t2115_g(t6267_a, t6269_a)
                l6278_l = getfield((t6277_lv), 1)
                l6279_r = getfield((t6277_lv), 2)
                l6280_lth = t6266_g(t6267_a, t6268_a, l6278_l)
                l6281_rth = t6266_g(t6267_a, t6268_a, l6279_r)
                t6282_tp = (((t5853_g))(l6273_op_))(l6280_lth)
                t6283_ar = (t6282_tp, l6281_rth)
                t6271_m = MK_COMB(t6283_ar)
                t6272_md = true
            end
        end
    end
    if !t6272_md
        t6271_m = ((t6268_a))(t6269_a)
        t6272_md = true
    end
    if !t6272_md
        throw(Match_failure("equal.ml", 294, 2))
    end
    return t6271_m
end
function t6266_g(t6284_a)
    Base.Experimental.@force_compile
    @nospecialize t6284_a
    return (t6285_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6285_a
        return (t6286_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6286_a
        return t6266_g(t6284_a, t6285_a, t6286_a)
end
end
end
# source equal.ml:306:195282
const t6287_g = let
    t6288_cell = MLRef(nothing)
    t6288_cell[] = (t6289_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6289_a
        return (t6290_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6290_a
            t6291_scrut = t6289_a
            t6292_m = nothing
            t6293_md = false
            if !t6293_md
                if ((t6291_scrut) isa PNil)
                    t6292_m = t6290_a
                    t6293_md = true
                end
            end
            if !t6293_md
                l6294_t = nothing
                if (((t6291_scrut) isa PCons) && (ml_equal((getfield((t6291_scrut), :head)), "l")))
                    l6294_t = getfield((t6291_scrut), :tail)
                    t6295_ar = (((t6288_cell[]))(l6294_t))(t6290_a)
                    t6292_m = ((t5966_g))(t6295_ar)
                    t6293_md = true
                end
            end
            if !t6293_md
                l6296_t = nothing
                if (((t6291_scrut) isa PCons) && (ml_equal((getfield((t6291_scrut), :head)), "r")))
                    l6296_t = getfield((t6291_scrut), :tail)
                    t6297_ar = (((t6288_cell[]))(l6296_t))(t6290_a)
                    t6292_m = ((t5977_g))(t6297_ar)
                    t6293_md = true
                end
            end
            if !t6293_md
                l6298_t = nothing
                if ((t6291_scrut) isa PCons)
                    l6298_t = getfield((t6291_scrut), :tail)
                    t6299_ar = (((t6288_cell[]))(l6298_t))(t6290_a)
                    t6292_m = ((t6007_g))(t6299_ar)
                    t6293_md = true
                end
            end
            if !t6293_md
                throw(Match_failure("equal.ml", 308, 4))
            end
    return t6292_m
end
end
    (t6300_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6300_a
        return (t6301_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6301_a
            t6302_ar = t926_g(t6300_a)
    return (((t6288_cell[]))(t6302_ar))(t6301_a)
end
end
end
# source equal.ml:319:195777
const t6303_g = let
    t6304_cell = MLRef(nothing)
    t6304_cell[] = (t6305_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6305_a
        return (t6306_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6306_a
            return (t6307_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6307_a
                t6308_ifr = nothing
                if (t764_g(t6306_a, t6305_a))
                    t6308_ifr = t6307_a
                else
                    t6310_ar = t620_g((t6309_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6309_a
    return t2027_g(t6309_a, t6306_a)
end, t6305_a)
                    t6311_ifr = nothing
                    if (ml_not(t6310_ar))
                        t6311_ifr = t5918_g
                    else
                        t6312_ifr = nothing
                        if (is_comb(t6306_a))
                            t6313_ar = rand(t6306_a)
                            t6314_ar = ((((t6304_cell[]))(t6305_a))(t6313_ar))(t6307_a)
                            t6315_ar = rator(t6306_a)
                            t6316_ar = ((((t6304_cell[]))(t6305_a))(t6315_ar))(t6307_a)
                            t6312_ifr = (((t5991_g))(t6316_ar))(t6314_ar)
                        else
                            t6317_ar = t1812_g(t6306_a)
                            t6318_ar = ((((t6304_cell[]))(t6305_a))(t6317_ar))(t6307_a)
                            t6312_ifr = ((t6007_g))(t6318_ar)
                        end
                        t6311_ifr = t6312_ifr
                    end
                    t6308_ifr = t6311_ifr
                end
    return t6308_ifr
end
end
end
    (t6319_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6319_a
        t6320_lv = ((t1830_g))(t6319_a)
        l6321_xs = getfield((t6320_lv), 1)
        l6322_pbod = getfield((t6320_lv), 2)
    return (((t6304_cell[]))(l6321_xs))(l6322_pbod)
end
end
# source equal.ml:333:196373
function t6323_g(t6324_a)
    Base.Experimental.@force_compile
    @nospecialize t6324_a
    t6325_tryr = nothing
    try
        t6327_ar = ASSUME(t6324_a)
        l6328_th1 = t5870_g(t6327_ar)
        l6329_tm_ = concl(l6328_th1)
        t6330_ar = ASSUME(l6329_tm_)
        l6331_th2 = t5870_g(t6330_ar)
        t6325_tryr = DEDUCT_ANTISYM_RULE(l6331_th2, l6328_th1)
    catch t6332_exn
        if !(t6332_exn isa MLException); rethrow(); end
        t6326_tryd = false
        if !t6326_tryd
            if ((t6332_exn) isa HolError)
                t6325_tryr = ml_failwith("SYM_CONV")
                t6326_tryd = true
            end
        end
        if !t6326_tryd; rethrow(); end
    end
    return t6325_tryr
end
# source equal.ml:344:196807
function t6333_g(t6334_a, t6335_a)
    Base.Experimental.@force_compile
    @nospecialize t6334_a
    @nospecialize t6335_a
    t6336_ar = concl(t6335_a)
    t6337_ar = ((t6334_a))(t6336_ar)
    return EQ_MP(t6337_ar, t6335_a)
end
function t6333_g(t6338_a)
    Base.Experimental.@force_compile
    @nospecialize t6338_a
    return (t6339_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6339_a
        return t6333_g(t6338_a, t6339_a)
end
end
# source equal.ml:353:197270
function t6340_g(t6341_a, t6342_a)
    Base.Experimental.@force_compile
    @nospecialize t6341_a
    @nospecialize t6342_a
    t6343_tryr = nothing
    try
        t6345_ifr = nothing
        if (ml_eq(t6341_a, NIL))
            t6345_ifr = REFL(t6342_a)
        else
            t6346_ar = (((t301_g))(t5817_g))(concl)
            l6347_lefts = (((t339_g))(t6346_ar))(t6341_a)
            t6348_ar = (((t301_g))(is_eq))(concl)
            t6349_bl = t592_g(t6348_ar, t6341_a)
            t6350_br = false
            if t6349_bl
                t6352_ar = t620_g((t6351_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6351_a
    return t2027_g(t6351_a, t6342_a)
end, l6347_lefts)
                t6350_br = ml_not(t6352_ar)
            end
            t6353_ifr = nothing
            if (t6350_br)
                t6353_ifr = REFL(t6342_a)
            else
                t6354_ar = (((t339_g))(type_of))(l6347_lefts)
                t6355_c = (((t339_g))(concl))(t6341_a)
                t6356_ar = PCons(t6342_a, t6355_c)
                l6357_gvs = t1742_g(t6356_ar, t6354_ar)
                t6358_ar = t842_g(l6357_gvs, l6347_lefts)
                l6359_pat = (((t1894_g))(t6358_ar))(t6342_a)
                l6360_abs = t1824_g((l6357_gvs, l6359_pat))
                t6361_ar = REFL(l6360_abs)
                l6368_th = t463_g((t6362_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6362_a
                    return (t6363_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6363_a
                        t6364_ar = MK_COMB((t6363_a, t6362_a))
                        t6365_ar = ((t5990_g))(t5839_g)
                        t6366_ar = ((t5977_g))(t5839_g)
                        t6367_ar = (((t5919_g))(t6366_ar))(t6365_ar)
    return t6333_g(t6367_ar, t6364_ar)
end
end, t6341_a, t6361_ar)
                t6369_ar = concl(l6368_th)
                t6370_ar = rand(t6369_ar)
                t6371_ifr = nothing
                if (ml_eq(t6370_ar, t6342_a))
                    t6371_ifr = REFL(t6342_a)
                else
                    t6371_ifr = l6368_th
                end
                t6353_ifr = t6371_ifr
            end
            t6345_ifr = t6353_ifr
        end
        t6343_tryr = t6345_ifr
    catch t6372_exn
        if !(t6372_exn isa MLException); rethrow(); end
        t6344_tryd = false
        if !t6344_tryd
            if ((t6372_exn) isa HolError)
                t6343_tryr = ml_failwith("SUBS_CONV")
                t6344_tryd = true
            end
        end
        if !t6344_tryd; rethrow(); end
    end
    return t6343_tryr
end
function t6340_g(t6373_a)
    Base.Experimental.@force_compile
    @nospecialize t6373_a
    return (t6374_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6374_a
        return t6340_g(t6373_a, t6374_a)
end
end
# source equal.ml:371:198136
const t6375_g = let
    t6376_ar = ((t6263_g))(t5839_g)
    ((t6333_g))(t6376_ar)
end
# source equal.ml:373:198189
const t6377_g = let
    t6378_ar = ((t6261_g))(t6323_g)
    ((t6333_g))(t6378_ar)
end
# source equal.ml:375:198239
function t6379_g(t6380_a)
    Base.Experimental.@force_compile
    @nospecialize t6380_a
    t6381_ar = ((t6340_g))(t6380_a)
    return ((t6333_g))(t6381_ar)
end
# source equal.ml:381:198524
const t6382_g = let
    l6389_ALPHA_HACK = (t6383_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6383_a
        t6384_ar = concl(t6383_a)
        l6385_tm_ = ((t5817_g))(t6384_ar)
    return (t6386_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6386_a
            t6387_ifr = nothing
            if (ml_eq(l6385_tm_, t6386_a))
                t6387_ifr = t6383_a
            else
                t6388_ar = t5882_g(t6386_a, l6385_tm_)
                t6387_ifr = TRANS(t6388_ar, t6383_a)
            end
    return t6387_ifr
end
end
    (t6390_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6390_a
        l6391_net = ml_ref(t2471_g)
    return (t6392_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6392_a
            t6393_tryr = nothing
            try
                t6395_ar = ml_deref(l6391_net)
                t6396_ar = (((t2596_g))(t6392_a))(t6395_ar)
                t6393_tryr = t695_g((t6397_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t6397_a
    return ((t6397_a))(t6392_a)
end, t6396_ar)
            catch t6398_exn
                if !(t6398_exn isa MLException); rethrow(); end
                t6394_tryd = false
                if !t6394_tryd
                    if ((t6398_exn) isa HolError)
                        l6399_th = ((t6390_a))(t6392_a)
                        t6400_ar = ml_deref(l6391_net)
                        t6401_tp = ((l6389_ALPHA_HACK))(l6399_th)
                        t6402_ar = (t6392_a, t6401_tp)
                        t6403_ar = ((((t2472_g))(NIL))(t6402_ar))(t6400_ar)
                        t6404_disc = ml_assign!(l6391_net, t6403_ar)
                        t6393_tryr = l6399_th
                        t6394_tryd = true
                    end
                end
                if !t6394_tryd; rethrow(); end
            end
    return t6393_tryr
end
end
end
# source equal.ml:396:199148
function t6405_g(t6406_a)
    Base.Experimental.@force_compile
    @nospecialize t6406_a
    t6407_disc = ml_format_printf_tokens(((:alpha,), (:char, UInt8(10))), (t3974_g, t6406_a))
    return ((t5918_g))(t6406_a)
end
# source equal.ml:398:199244
