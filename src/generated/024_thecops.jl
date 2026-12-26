# Generated from HOL Light source `thecops.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# Type and constructor declarations from thecops.ml
struct _E162 <: MLException end
const _Es163 = _E162()
ml_tag(::_E162) = 1000008
ml_fields(::_E162) = ()
ml_exn_name(::_E162) = "End_of_strom"
mutable struct _R164
    f1;
    f2;
    f3;
    f4;
    f5;
    f6;
    f7;
end
ml_tag(::_R164) = 0
ml_fields(x::_R164) = (x.f1, x.f2, x.f3, x.f4, x.f5, x.f6, x.f7)
struct _C165 end
const _Cs166 = _C165()
ml_tag(::_C165) = 0
ml_fields(::_C165) = ()
struct _C167 end
const _Cs168 = _C167()
ml_tag(::_C167) = 1
ml_fields(::_C167) = ()
mutable struct _C169
    f1;
    f2;
end
ml_tag(::_C169) = 1000000
ml_fields(x::_C169) = (x.f1, x.f2)
mutable struct _C170
    f1;
end
ml_tag(::_C170) = 1000000
ml_fields(x::_C170) = (x.f1)
mutable struct _C171
    f1;
end
ml_tag(::_C171) = 1000001
ml_fields(x::_C171) = (x.f1)
struct _C172 end
const _Cs173 = _C172()
ml_tag(::_C172) = 0
ml_fields(::_C172) = ()
struct _C174 end
const _Cs175 = _C174()
ml_tag(::_C174) = 1
ml_fields(::_C174) = ()
mutable struct _C176
    f1;
    f2;
    f3;
end
ml_tag(::_C176) = 1000000
ml_fields(x::_C176) = (x.f1, x.f2, x.f3)
mutable struct _C177
    f1;
    f2;
    f3;
end
ml_tag(::_C177) = 1000001
ml_fields(x::_C177) = (x.f1, x.f2, x.f3)
mutable struct _C178
    f1;
    f2;
end
ml_tag(::_C178) = 1000000
ml_fields(x::_C178) = (x.f1, x.f2)
mutable struct _C179
    f1;
    f2;
    f3;
end
ml_tag(::_C179) = 1000001
ml_fields(x::_C179) = (x.f1, x.f2, x.f3)
mutable struct _R180
    f1;
    f2;
    f3;
    f4;
end
ml_tag(::_R180) = 0
ml_fields(x::_R180) = (x.f1, x.f2, x.f3, x.f4)
# source thecops.ml:14:836937
const t30966_g = let
    t30967_ar = t5809_g("hashek = T")
    t8298_g(t30967_ar)
end
const t30968_g = let
    t5809_g("hashek")
end
const t30969_g = let
    t30970_tp = t11388_g(PCons(t30966_g, NIL))
    t30971_tp = t5809_g("hashek")
    t30972_ar = (t30971_tp, t30970_tp)
    t9927_g(t30972_ar)
end
const t30973_g = let
    t30974_tp = t11388_g(PCons(t30966_g, NIL))
    t30975_tp = t5809_g("((x /\\ hashek) ==> (y /\\ hashek)) ==> (x ==> y)")
    t30976_ar = (t30975_tp, t30974_tp)
    t9927_g(t30976_ar)
end
const t30977_g = let
    t30978_tp = t11388_g(PCons(t30966_g, NIL))
    t30979_tp = t5809_g("~ hashek <=> F")
    t30980_ar = (t30979_tp, t30978_tp)
    t9927_g(t30980_ar)
end
function t30981_g(t30982_a)
    @nospecialize t30982_a
    t30983_ar = ((t13798_g))(t8694_g)
    t30987_ar = t9477_g((t30984_a) -> begin
    @nospecialize t30984_a
        t30985_ar = ((t6609_g))(t30984_a)
        t30986_ar = (((t339_g))(t8694_g))(t30985_ar)
    return t8581_g(t30986_ar)
end)
    t30988_ar = t9360_g(t30973_g)
    t30989_ar = (((t301_g))(t9082_g))(concl)
    t30990_ar = (((t301_g))(t30989_ar))(ml_snd)
    t30991_ar = ((t8592_g))(t30990_ar)
    t30992_ar = (((t301_g))(t30991_ar))(ml_fst)
    t30993_ar = ((t296_g))(t30992_ar)
    t31001_ar = ((t8728_g))((t30998_a) -> begin
    @nospecialize t30998_a
        t30999_ifr = nothing
        if (ml_eq(t30998_a, NIL))
            t30999_ifr = t6480_g
        else
            t30999_ifr = t476_g(t6508_g, t30998_a)
        end
        t31000_ar = t30999_ifr
    return ((t8694_g))(t31000_ar)
end)
    t31002_ar = t5809_g("!t. (~t ==> F <=> t)")
    t31003_c = ((t14044_g))(t31002_ar)
    t31004_ar = PCons(t31003_c, NIL)
    t31005_ar = t11320_g(t31004_ar)
    t31016_ar = (((t8764_g))(t30982_a))((t31014_a) -> begin
    @nospecialize t31014_a
        t31015_ar = concl(t31014_a)
    return ((t9082_g))(t31015_ar)
end)
    t31017_ar = (((t8548_g))(t31016_ar))((t31006_a) -> begin
    @nospecialize t31006_a
        t31007_ar = ml_snd(t31006_a)
        if !(((t2142_g))(t31007_ar)); ml_assert_failure("thecops.ml", 27); end
        t31008_disc = nothing
        t31009_ar = t5809_g("F")
        t31010_ar = ml_snd(t31006_a)
        t31011_ar = ((t2143_g))(t31010_ar)
        t31012_ar = ml_snd(t31011_ar)
        if !(ml_eq(t31012_ar, t31009_ar)); ml_assert_failure("thecops.ml", 30); end
        t31013_disc = nothing
    return t8567_g(t31006_a)
end)
    t31018_ar = (((t8548_g))(t31017_ar))(t31005_ar)
    t31019_ar = (((t8548_g))(t31018_ar))(t31001_ar)
    t31020_ar = (((t8548_g))(t31019_ar))((t30994_a) -> begin
    @nospecialize t30994_a
        t30995_ar = ml_fst(t30994_a)
        t30996_ar = ((t632_g))(t30995_ar)
        if !(ml_eq(t30996_ar, 1)); ml_assert_failure("thecops.ml", 36); end
        t30997_disc = nothing
    return t8567_g(t30994_a)
end)
    t31021_ar = (((t8548_g))(t31020_ar))(t30993_ar)
    t31022_ar = (((t8548_g))(t31021_ar))(t30988_ar)
    t31023_ar = (((t8548_g))(t31022_ar))(t30987_ar)
    return (((t8548_g))(t31023_ar))(t30983_ar)
end
const t31024_g = let
    t31025_ar = t5809_g("hashek")
    t31026_ar = ((t6650_g))(t31025_ar)
    ((t8749_g))(t31026_ar)
end
# source thecops.ml:51:838223
function t31027_g(t31028_a)
    @nospecialize t31028_a
    return ml_raise(_Es163)
end
function t31029_g(t31030_a, t31031_a)
    @nospecialize t31030_a
    @nospecialize t31031_a
    l31032_past = ml_ref(false)
    return (t31033_a) -> begin
    @nospecialize t31033_a
        t31034_ifr = nothing
        if (ml_deref(l31032_past))
            t31034_ifr = ((t31031_a))(nothing)
        else
            t31035_disc = ml_assign!(l31032_past, true)
            t31034_ifr = t31030_a
        end
    return t31034_ifr
end
end
function t31029_g(t31036_a)
    @nospecialize t31036_a
    return (t31037_a) -> begin
    @nospecialize t31037_a
        return t31029_g(t31036_a, t31037_a)
end
end
function t31038_g(t31039_a, t31040_a)
    @nospecialize t31039_a
    @nospecialize t31040_a
    l31041_past = ml_ref(false)
    return (t31042_a) -> begin
    @nospecialize t31042_a
        t31043_ifr = nothing
        if (ml_deref(l31041_past))
            t31043_ifr = ((t31040_a))(nothing)
        else
            t31044_tryr = nothing
            try
                t31044_tryr = ((t31039_a))(nothing)
            catch t31046_exn
                if !(t31046_exn isa MLException); rethrow(); end
                t31045_tryd = false
                if !t31045_tryd
                    if ((t31046_exn) isa _E162)
                        t31047_disc = ml_assign!(l31041_past, true)
                        t31044_tryr = ((t31040_a))(nothing)
                        t31045_tryd = true
                    end
                end
                if !t31045_tryd; rethrow(); end
            end
            t31043_ifr = t31044_tryr
        end
    return t31043_ifr
end
end
function t31038_g(t31048_a)
    @nospecialize t31048_a
    return (t31049_a) -> begin
    @nospecialize t31049_a
        return t31038_g(t31048_a, t31049_a)
end
end
function t31050_g(t31051_a)
    @nospecialize t31051_a
    l31052_r = ml_ref(t31051_a)
    return (t31053_a) -> begin
    @nospecialize t31053_a
        t31054_scrut = ml_deref(l31052_r)
        t31055_m = nothing
        t31056_md = false
        if !t31056_md
            if ((t31054_scrut) isa PNil)
                t31055_m = ml_raise(_Es163)
                t31056_md = true
            end
        end
        if !t31056_md
            l31058_x = nothing
            l31057_xs = nothing
            if ((t31054_scrut) isa PCons)
                l31058_x = getfield((t31054_scrut), :head)
                l31057_xs = getfield((t31054_scrut), :tail)
                t31059_disc = ml_assign!(l31052_r, l31057_xs)
                t31055_m = l31058_x
                t31056_md = true
            end
        end
        if !t31056_md
            throw(Match_failure("thecops.ml", 70, 13))
        end
    return t31055_m
end
end
function t31060_g(t31061_a)
    @nospecialize t31061_a
    t31062_tryr = nothing
    try
        l31064_x = ((t31061_a))(nothing)
        t31065_c = t31060_g(t31061_a)
        t31062_tryr = PCons(l31064_x, t31065_c)
    catch t31066_exn
        if !(t31066_exn isa MLException); rethrow(); end
        t31063_tryd = false
        if !t31063_tryd
            if ((t31066_exn) isa _E162)
                t31062_tryr = NIL
                t31063_tryd = true
            end
        end
        if !t31063_tryd; rethrow(); end
    end
    return t31062_tryr
end
function t31067_g(t31068_a, t31069_a)
    @nospecialize t31068_a
    @nospecialize t31069_a
    t31070_cell = MLRef(nothing)
    t31070_cell[] = (t31071_a) -> begin
    @nospecialize t31071_a
        l31072_x = ((t31069_a))(nothing)
        t31073_disc = ((t31068_a))(l31072_x)
    return ((t31070_cell[]))(nothing)
end
    t31074_tryr = nothing
    try
        t31074_tryr = ((t31070_cell[]))(nothing)
    catch t31076_exn
        if !(t31076_exn isa MLException); rethrow(); end
        t31075_tryd = false
        if !t31075_tryd
            if ((t31076_exn) isa _E162)
                t31074_tryr = nothing
                t31075_tryd = true
            end
        end
        if !t31075_tryd; rethrow(); end
    end
    return t31074_tryr
end
function t31067_g(t31077_a)
    @nospecialize t31077_a
    return (t31078_a) -> begin
    @nospecialize t31078_a
        return t31067_g(t31077_a, t31078_a)
end
end
function t31079_g(t31080_a, t31081_a, t31082_a)
    @nospecialize t31080_a
    @nospecialize t31081_a
    @nospecialize t31082_a
    t31083_ar = ((t31081_a))(nothing)
    return ((t31080_a))(t31083_ar)
end
function t31079_g(t31084_a)
    @nospecialize t31084_a
    return (t31085_a) -> begin
    @nospecialize t31085_a
        return (t31086_a) -> begin
    @nospecialize t31086_a
        return t31079_g(t31084_a, t31085_a, t31086_a)
end
end
end
function t31087_g(t31088_a, t31089_a)
    @nospecialize t31088_a
    @nospecialize t31089_a
    l31090_i = ml_ref(0)
    return (t31091_a) -> begin
    @nospecialize t31091_a
        l31092_h = ml_deref(l31090_i)
        t31093_disc = ml_incr(l31090_i)
        t31094_ar = ((t31089_a))(nothing)
    return (((t31088_a))(l31092_h))(t31094_ar)
end
end
function t31087_g(t31095_a)
    @nospecialize t31095_a
    return (t31096_a) -> begin
    @nospecialize t31096_a
        return t31087_g(t31095_a, t31096_a)
end
end
function t31097_g(t31098_a, t31099_a)
    @nospecialize t31098_a
    @nospecialize t31099_a
    l31100_i = ml_ref(t31098_a)
    return (t31101_a) -> begin
    @nospecialize t31101_a
        t31102_ar = ml_deref(l31100_i)
        t31103_ifr = nothing
        if (ml_eq(t31102_ar, 0))
            t31103_ifr = ml_raise(_Es163)
        else
            t31104_disc = ml_decr(l31100_i)
            t31103_ifr = ((t31099_a))(nothing)
        end
    return t31103_ifr
end
end
function t31097_g(t31105_a)
    @nospecialize t31105_a
    return (t31106_a) -> begin
    @nospecialize t31106_a
        return t31097_g(t31105_a, t31106_a)
end
end
function t31107_g(t31108_a, t31109_a, t31110_a)
    @nospecialize t31108_a
    @nospecialize t31109_a
    @nospecialize t31110_a
    l31111_x = ((t31109_a))(nothing)
    t31112_ifr = nothing
    if (((t31108_a))(l31111_x))
        t31112_ifr = l31111_x
    else
        t31112_ifr = ml_raise(_Es163)
    end
    return t31112_ifr
end
function t31107_g(t31113_a)
    @nospecialize t31113_a
    return (t31114_a) -> begin
    @nospecialize t31114_a
        return (t31115_a) -> begin
    @nospecialize t31115_a
        return t31107_g(t31113_a, t31114_a, t31115_a)
end
end
end
function t31116_g(t31117_a, t31118_a, t31119_a)
    @nospecialize t31117_a
    @nospecialize t31118_a
    @nospecialize t31119_a
    l31120_x = ((t31118_a))(nothing)
    t31121_ifr = nothing
    if (((t31117_a))(l31120_x))
        t31121_ifr = l31120_x
    else
        t31121_ifr = t31116_g(t31117_a, t31118_a, nothing)
    end
    return t31121_ifr
end
function t31116_g(t31122_a)
    @nospecialize t31122_a
    return (t31123_a) -> begin
    @nospecialize t31123_a
        return (t31124_a) -> begin
    @nospecialize t31124_a
        return t31116_g(t31122_a, t31123_a, t31124_a)
end
end
end
function t31125_g(t31126_a, t31127_a, t31128_a)
    @nospecialize t31126_a
    @nospecialize t31127_a
    @nospecialize t31128_a
    t31129_ar = ((t31127_a))(nothing)
    t31130_scrut = ((t31126_a))(t31129_ar)
    t31131_m = nothing
    t31132_md = false
    if !t31132_md
        if ((t31130_scrut) === nothing)
            t31131_m = t31125_g(t31126_a, t31127_a, nothing)
            t31132_md = true
        end
    end
    if !t31132_md
        l31133_y = nothing
        if ((t31130_scrut) isa Some)
            l31133_y = getfield((t31130_scrut), :value)
            t31131_m = l31133_y
            t31132_md = true
        end
    end
    if !t31132_md
        throw(Match_failure("thecops.ml", 99, 2))
    end
    return t31131_m
end
function t31125_g(t31134_a)
    @nospecialize t31134_a
    return (t31135_a) -> begin
    @nospecialize t31135_a
        return (t31136_a) -> begin
    @nospecialize t31136_a
        return t31125_g(t31134_a, t31135_a, t31136_a)
end
end
end
function t31137_g(t31138_a)
    @nospecialize t31138_a
    l31139_last = ml_ref(t31027_g)
    t31140_cell = MLRef(nothing)
    t31140_cell[] = (t31141_a) -> begin
    @nospecialize t31141_a
        t31142_tryr = nothing
        try
            t31144_fn = ml_deref(l31139_last)
            t31142_tryr = ((t31144_fn))(nothing)
        catch t31145_exn
            if !(t31145_exn isa MLException); rethrow(); end
            t31143_tryd = false
            if !t31143_tryd
                if ((t31145_exn) isa _E162)
                    t31146_ar = ((t31138_a))(nothing)
                    t31147_disc = ml_assign!(l31139_last, t31146_ar)
                    t31142_tryr = ((t31140_cell[]))(nothing)
                    t31143_tryd = true
                end
            end
            if !t31143_tryd; rethrow(); end
        end
    return t31142_tryr
end
    return t31140_cell[]
end
function t31148_g(t31149_a, t31150_a)
    @nospecialize t31149_a
    @nospecialize t31150_a
    l31151_last = ml_ref(t31027_g)
    t31152_cell = MLRef(nothing)
    t31152_cell[] = (t31153_a) -> begin
    @nospecialize t31153_a
        t31154_tryr = nothing
        try
            t31156_fn = ml_deref(l31151_last)
            t31154_tryr = ((t31156_fn))(nothing)
        catch t31157_exn
            if !(t31157_exn isa MLException); rethrow(); end
            t31155_tryd = false
            if !t31155_tryd
                if ((t31157_exn) isa _E162)
                    t31158_ar = ((t31150_a))(nothing)
                    t31159_ar = ((t31149_a))(t31158_ar)
                    t31160_disc = ml_assign!(l31151_last, t31159_ar)
                    t31154_tryr = ((t31152_cell[]))(nothing)
                    t31155_tryd = true
                end
            end
            if !t31155_tryd; rethrow(); end
        end
    return t31154_tryr
end
    return t31152_cell[]
end
function t31148_g(t31161_a)
    @nospecialize t31161_a
    return (t31162_a) -> begin
    @nospecialize t31162_a
        return t31148_g(t31161_a, t31162_a)
end
end
function t31163_g(t31164_a)
    @nospecialize t31164_a
    t31165_tryr = nothing
    try
        t31167_c = ((t31164_a))(nothing)
        t31165_tryr = Some(t31167_c)
    catch t31168_exn
        if !(t31168_exn isa MLException); rethrow(); end
        t31166_tryd = false
        if !t31166_tryd
            if ((t31168_exn) isa _E162)
                t31165_tryr = nothing
                t31166_tryd = true
            end
        end
        if !t31166_tryd; rethrow(); end
    end
    return t31165_tryr
end
function t31169_g(t31170_a)
    @nospecialize t31170_a
    l31171_result = ml_ref(nothing)
    return (t31172_a) -> begin
    @nospecialize t31172_a
        t31173_scrut = ml_deref(l31171_result)
        t31174_m = nothing
        t31175_md = false
        if !t31175_md
            if ((t31173_scrut) === nothing)
                l31176_l = ((t31170_a))(nothing)
                t31177_disc = ml_assign!(l31171_result, Some(l31176_l))
                t31174_m = ((l31176_l))(nothing)
                t31175_md = true
            end
        end
        if !t31175_md
            l31178_l = nothing
            if ((t31173_scrut) isa Some)
                l31178_l = getfield((t31173_scrut), :value)
                t31174_m = ((l31178_l))(nothing)
                t31175_md = true
            end
        end
        if !t31175_md
            throw(Match_failure("thecops.ml", 119, 12))
        end
    return t31174_m
end
end
function t31179_g(t31180_a, t31181_a)
    @nospecialize t31180_a
    @nospecialize t31181_a
    l31182_cut = ml_ref(false)
    l31183_past = ml_ref(false)
    return (t31184_a) -> begin
    @nospecialize t31184_a
        t31185_ifr = nothing
        if (ml_deref(l31183_past))
            t31185_ifr = ((t31181_a))(nothing)
        else
            t31186_ifr = nothing
            if (ml_deref(l31182_cut))
                t31186_ifr = t31027_g(nothing)
            else
                t31187_tryr = nothing
                try
                    l31189_x = ((t31180_a))(nothing)
                    t31190_disc = ml_assign!(l31182_cut, true)
                    t31187_tryr = l31189_x
                catch t31191_exn
                    if !(t31191_exn isa MLException); rethrow(); end
                    t31188_tryd = false
                    if !t31188_tryd
                        if ((t31191_exn) isa _E162)
                            t31192_disc = ml_assign!(l31183_past, true)
                            t31187_tryr = ((t31181_a))(nothing)
                            t31188_tryd = true
                        end
                    end
                    if !t31188_tryd; rethrow(); end
                end
                t31186_ifr = t31187_tryr
            end
            t31185_ifr = t31186_ifr
        end
    return t31185_ifr
end
end
function t31179_g(t31193_a)
    @nospecialize t31193_a
    return (t31194_a) -> begin
    @nospecialize t31194_a
        return t31179_g(t31193_a, t31194_a)
end
end
function t31195_g(t31196_a)
    @nospecialize t31196_a
    l31197_i = ml_ref(t31196_a)
    return (t31198_a) -> begin
    @nospecialize t31198_a
        l31199_h = ml_deref(l31197_i)
        t31200_disc = ml_incr(l31197_i)
    return l31199_h
end
end
# source thecops.ml:141:840542
function t31201_g(t31202_a)
    @nospecialize t31202_a
    return _C32(t31202_a)
end
function t31203_g(t31204_a)
    @nospecialize t31204_a
    l31205_i = getfield((t31204_a), 1)
    l31206_l = getfield((t31204_a), 2)
    t31207_tp = ml_ineg(l31205_i)
    return (t31207_tp, l31206_l)
end
function t31208_g(t31209_a, t31210_a)
    @nospecialize t31209_a
    @nospecialize t31210_a
    t31211_m = nothing
    t31212_md = false
    if !t31212_md
        l31213_x = nothing
        if ((t31210_a) isa _C32)
            l31213_x = getfield((t31210_a), :f1)
            t31211_m = ml_max(t31209_a, l31213_x)
            t31212_md = true
        end
    end
    if !t31212_md
        l31214_l = nothing
        if ((t31210_a) isa _C33)
            l31214_l = getfield((t31210_a), :f2)
            t31211_m = ml_list_fold_left(t31208_g, t31209_a, l31214_l)
            t31212_md = true
        end
    end
    if !t31212_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t31211_m
end
function t31208_g(t31215_a)
    @nospecialize t31215_a
    return (t31216_a) -> begin
    @nospecialize t31216_a
        return t31208_g(t31215_a, t31216_a)
end
end
function t31217_g(t31218_a, t31219_a)
    @nospecialize t31218_a
    @nospecialize t31219_a
    l31220_a = getfield((t31219_a), 2)
    return ml_list_fold_left(t31208_g, t31218_a, l31220_a)
end
function t31217_g(t31221_a)
    @nospecialize t31221_a
    return (t31222_a) -> begin
    @nospecialize t31222_a
        return t31217_g(t31221_a, t31222_a)
end
end
function t31223_g(t31224_a, t31225_a)
    @nospecialize t31224_a
    @nospecialize t31225_a
    t31226_m = nothing
    t31227_md = false
    if !t31227_md
        l31228_v = nothing
        if ((t31225_a) isa _C32)
            l31228_v = getfield((t31225_a), :f1)
            t31226_m = ((t31224_a))(l31228_v)
            t31227_md = true
        end
    end
    if !t31227_md
        l31229_p = nothing
        l31230_t = nothing
        if ((t31225_a) isa _C33)
            l31229_p = getfield((t31225_a), :f1)
            l31230_t = getfield((t31225_a), :f2)
            t31231_ar = ((t31223_g))(t31224_a)
            t31232_c = ml_list_map(t31231_ar, l31230_t)
            t31226_m = _C33(l31229_p, t31232_c)
            t31227_md = true
        end
    end
    if !t31227_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t31226_m
end
function t31223_g(t31233_a)
    @nospecialize t31233_a
    return (t31234_a) -> begin
    @nospecialize t31234_a
        return t31223_g(t31233_a, t31234_a)
end
end
function t31235_g(t31236_a, t31237_a)
    @nospecialize t31236_a
    @nospecialize t31237_a
    l31238_p = getfield((t31237_a), 1)
    l31239_a = getfield((t31237_a), 2)
    t31240_ar = ((t31223_g))(t31236_a)
    t31241_tp = ml_list_map(t31240_ar, l31239_a)
    return (l31238_p, t31241_tp)
end
function t31235_g(t31242_a)
    @nospecialize t31242_a
    return (t31243_a) -> begin
    @nospecialize t31243_a
        return t31235_g(t31242_a, t31243_a)
end
end
function t31244_g(t31245_a, t31246_a, t31247_a)
    @nospecialize t31245_a
    @nospecialize t31246_a
    @nospecialize t31247_a
    t31248_m = nothing
    t31249_md = false
    if !t31249_md
        l31250_v = nothing
        if ((t31247_a) isa _C32)
            l31250_v = getfield((t31247_a), :f1)
            t31248_m = ((t31245_a))(l31250_v)
            t31249_md = true
        end
    end
    if !t31249_md
        l31251_p = nothing
        l31252_a = nothing
        if ((t31247_a) isa _C33)
            l31251_p = getfield((t31247_a), :f1)
            l31252_a = getfield((t31247_a), :f2)
            t31248_m = ((t31246_a))((l31251_p, l31252_a))
            t31249_md = true
        end
    end
    if !t31249_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t31248_m
end
function t31244_g(t31253_a)
    @nospecialize t31253_a
    return (t31254_a) -> begin
    @nospecialize t31254_a
        return (t31255_a) -> begin
    @nospecialize t31255_a
        return t31244_g(t31253_a, t31254_a, t31255_a)
end
end
end
function t31256_g(t31258_a)
    @nospecialize t31258_a
    t31259_ar = ((t17479_g))(false)
    return t31244_g(t31259_ar, t31257_g, t31258_a)
end
function t31257_g(t31260_a)
    @nospecialize t31260_a
    l31261_p = getfield((t31260_a), 1)
    l31262_a = getfield((t31260_a), 2)
    return ml_list_for_all(t31256_g, l31262_a)
end
# source thecops.ml:173:841426
function t31263_g(t31264_a, t31265_a, t31266_a, t31267_a)
    @nospecialize t31264_a
    @nospecialize t31265_a
    @nospecialize t31266_a
    @nospecialize t31267_a
    t31268_m = nothing
    t31269_md = false
    if !t31269_md
        l31271_x = nothing
        l31270_xs = nothing
        if (((t31267_a) isa PCons) && ((getfield((t31267_a), :tail)) isa PCons))
            l31271_x = getfield((t31267_a), :head)
            l31270_xs = getfield((t31267_a), :tail)
            t31272_disc = (((t31265_a))(t31266_a))(l31271_x)
            t31273_disc = ((t31264_a))(t31266_a)
            t31268_m = t31263_g(t31264_a, t31265_a, t31266_a, l31270_xs)
            t31269_md = true
        end
    end
    if !t31269_md
        l31274_x = nothing
        if (((t31267_a) isa PCons) && ((getfield((t31267_a), :tail)) isa PNil))
            l31274_x = getfield((t31267_a), :head)
            t31268_m = (((t31265_a))(t31266_a))(l31274_x)
            t31269_md = true
        end
    end
    if !t31269_md
        if ((t31267_a) isa PNil)
            t31268_m = nothing
            t31269_md = true
        end
    end
    if !t31269_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t31268_m
end
function t31263_g(t31275_a)
    @nospecialize t31275_a
    return (t31276_a) -> begin
    @nospecialize t31276_a
        return (t31277_a) -> begin
    @nospecialize t31277_a
        return (t31278_a) -> begin
    @nospecialize t31278_a
        return t31263_g(t31275_a, t31276_a, t31277_a, t31278_a)
end
end
end
end
function t31279_g(t31280_a)
    @nospecialize t31280_a
    return ((t31263_g))((t31281_a) -> begin
    @nospecialize t31281_a
    return ml_format_pp_print_string(t31281_a, t31280_a)
end)
end
function t31282_g(t31283_a, t31284_a)
    @nospecialize t31283_a
    @nospecialize t31284_a
    l31288_sep = (t31285_a) -> begin
    @nospecialize t31285_a
        t31286_disc = ml_format_pp_print_char(t31285_a, UInt8(32))
        t31287_disc = ml_format_pp_print_string(t31285_a, t31283_a)
    return ml_format_pp_print_space(t31285_a, nothing)
end
    return (((t31263_g))(l31288_sep))(t31284_a)
end
function t31282_g(t31289_a)
    @nospecialize t31289_a
    return (t31290_a) -> begin
    @nospecialize t31290_a
        return t31282_g(t31289_a, t31290_a)
end
end
function t31291_g(t31292_a, t31293_a, t31294_a, t31295_a, t31296_a)
    @nospecialize t31292_a
    @nospecialize t31293_a
    @nospecialize t31294_a
    @nospecialize t31295_a
    @nospecialize t31296_a
    t31297_disc = ml_format_pp_print_string(t31295_a, t31292_a)
    t31298_disc = (((t31294_a))(t31295_a))(t31296_a)
    return ml_format_pp_print_string(t31295_a, t31293_a)
end
function t31291_g(t31299_a)
    @nospecialize t31299_a
    return (t31300_a) -> begin
    @nospecialize t31300_a
        return (t31301_a) -> begin
    @nospecialize t31301_a
        return (t31302_a) -> begin
    @nospecialize t31302_a
        return (t31303_a) -> begin
    @nospecialize t31303_a
        return t31291_g(t31299_a, t31300_a, t31301_a, t31302_a, t31303_a)
end
end
end
end
end
function t31304_g(t31305_a, t31306_a, t31307_a)
    @nospecialize t31305_a
    @nospecialize t31306_a
    @nospecialize t31307_a
    return ((((t31291_g))(t31305_a))(t31306_a))((t31308_a) -> begin
    @nospecialize t31308_a
        return (t31309_a) -> begin
    @nospecialize t31309_a
            t31310_disc = (((t31307_a))(t31308_a))(t31309_a)
    return ml_format_pp_print_cut(t31308_a, nothing)
end
end)
end
function t31304_g(t31311_a)
    @nospecialize t31311_a
    return (t31312_a) -> begin
    @nospecialize t31312_a
        return (t31313_a) -> begin
    @nospecialize t31313_a
        return t31304_g(t31311_a, t31312_a, t31313_a)
end
end
end
function t31314_g(t31315_a, t31316_a, t31317_a, t31318_a)
    @nospecialize t31315_a
    @nospecialize t31316_a
    @nospecialize t31317_a
    @nospecialize t31318_a
    t31319_ar = (((t31279_g))(t31315_a))(t31318_a)
    return ((((t31291_g))(t31316_a))(t31317_a))(t31319_ar)
end
function t31314_g(t31320_a)
    @nospecialize t31320_a
    return (t31321_a) -> begin
    @nospecialize t31321_a
        return (t31322_a) -> begin
    @nospecialize t31322_a
        return (t31323_a) -> begin
    @nospecialize t31323_a
        return t31314_g(t31320_a, t31321_a, t31322_a, t31323_a)
end
end
end
end
function t31324_g(t31325_a, t31326_a, t31327_a, t31328_a)
    @nospecialize t31325_a
    @nospecialize t31326_a
    @nospecialize t31327_a
    @nospecialize t31328_a
    t31329_disc = ml_format_pp_open_box(t31327_a, t31325_a)
    t31330_disc = (((t31326_a))(t31327_a))(t31328_a)
    return ml_format_pp_close_box(t31327_a, nothing)
end
function t31324_g(t31331_a)
    @nospecialize t31331_a
    return (t31332_a) -> begin
    @nospecialize t31332_a
        return (t31333_a) -> begin
    @nospecialize t31333_a
        return (t31334_a) -> begin
    @nospecialize t31334_a
        return t31324_g(t31331_a, t31332_a, t31333_a, t31334_a)
end
end
end
end
function t31335_g(t31336_a, t31337_a, t31338_a)
    @nospecialize t31336_a
    @nospecialize t31337_a
    @nospecialize t31338_a
    t31339_disc = (((t31336_a))(t31337_a))(t31338_a)
    return ml_format_pp_print_newline(t31337_a, nothing)
end
function t31335_g(t31340_a)
    @nospecialize t31340_a
    return (t31341_a) -> begin
    @nospecialize t31341_a
        return (t31342_a) -> begin
    @nospecialize t31342_a
        return t31335_g(t31340_a, t31341_a, t31342_a)
end
end
end
function t31343_g(t31344_a, t31345_a)
    @nospecialize t31344_a
    @nospecialize t31345_a
    return nothing
end
function t31343_g(t31346_a)
    @nospecialize t31346_a
    return (t31347_a) -> begin
    @nospecialize t31347_a
        return t31343_g(t31346_a, t31347_a)
end
end
function t31348_g(t31349_a, t31350_a)
    @nospecialize t31349_a
    @nospecialize t31350_a
    t31351_ar = ml_imod(t31350_a, 26)
    t31352_ar = ml_iadd(65, t31351_ar)
    t31353_ar = ml_char_chr(t31352_ar)
    t31354_disc = ml_format_pp_print_char(t31349_a, t31353_ar)
    t31355_ifr = nothing
    if (ml_gt(t31350_a, 25))
        t31356_ar = ml_idiv(t31350_a, 26)
        t31355_ifr = ml_format_pp_print_int(t31349_a, t31356_ar)
    end
    return t31355_ifr
end
function t31348_g(t31357_a)
    @nospecialize t31357_a
    return (t31358_a) -> begin
    @nospecialize t31358_a
        return t31348_g(t31357_a, t31358_a)
end
end
function t31359_g(t31360_a, t31361_a)
    @nospecialize t31360_a
    @nospecialize t31361_a
    t31362_m = nothing
    t31363_md = false
    if !t31363_md
        l31364_i = nothing
        if ((t31361_a) isa _C32)
            l31364_i = getfield((t31361_a), :f1)
            t31362_m = t31348_g(t31360_a, l31364_i)
            t31363_md = true
        end
    end
    if !t31363_md
        l31365_i = nothing
        l31366_l = nothing
        if ((t31361_a) isa _C33)
            l31365_i = getfield((t31361_a), :f1)
            l31366_l = getfield((t31361_a), :f2)
            t31367_ar = ((t15915_g))(l31365_i)
            t31368_disc = (((t3958_g))(t31360_a))(t31367_ar)
            t31369_ifr = nothing
            if (ml_neq(l31366_l, NIL))
                t31369_ifr = (((((((t31314_g))(","))("("))(")"))(t31359_g))(t31360_a))(l31366_l)
            end
            t31362_m = t31369_ifr
            t31363_md = true
        end
    end
    if !t31363_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t31362_m
end
function t31359_g(t31370_a)
    @nospecialize t31370_a
    return (t31371_a) -> begin
    @nospecialize t31371_a
        return t31359_g(t31370_a, t31371_a)
end
end
function t31372_g(t31373_a, t31374_a)
    @nospecialize t31373_a
    @nospecialize t31374_a
    l31375_i = getfield((t31374_a), 1)
    l31376_l = getfield((t31374_a), 2)
    t31377_ifr = nothing
    if (ml_lt(l31375_i, 0))
        t31377_ifr = ml_format_pp_print_char(t31373_a, UInt8(126))
    end
    t31378_disc = t31377_ifr
    t31379_ar = ml_iabs(l31375_i)
    t31380_ar = ((t15915_g))(t31379_ar)
    t31381_disc = (((t3958_g))(t31373_a))(t31380_ar)
    t31382_ifr = nothing
    if (ml_neq(l31376_l, NIL))
        t31382_ifr = (((((((t31314_g))(","))("("))(")"))(t31359_g))(t31373_a))(l31376_l)
    end
    return t31382_ifr
end
function t31372_g(t31383_a)
    @nospecialize t31383_a
    return (t31384_a) -> begin
    @nospecialize t31384_a
        return t31372_g(t31383_a, t31384_a)
end
end
const t31385_g = let
    t4016_g(t31359_g)
end
const t31386_g = let
    t4016_g(t31372_g)
end
const t31387_g = let
    t31388_ar = (((t31279_g))(", "))(t31372_g)
    t4016_g(t31388_ar)
end
# source thecops.ml:228:843100
function t31389_g(t31390_a)
    @nospecialize t31390_a
    t31391_ar = ml_list_fold_left(t31217_g, -1, t31390_a)
    return ml_iadd(1, t31391_ar)
end
function t31392_g(t31393_a)
    @nospecialize t31393_a
    l31394_cl_rest = getfield((getfield((t31393_a), 1)), 1)
    l31395_p = getfield((getfield((getfield((t31393_a), 1)), 2)), 1)
    l31396_args = getfield((getfield((getfield((t31393_a), 1)), 2)), 2)
    l31397_th = getfield((t31393_a), 2)
    t31398_tp = t31389_g(PCons((l31395_p, l31396_args), l31394_cl_rest))
    return (l31396_args, l31394_cl_rest, t31398_tp, l31397_th)
end
const t31399_g = let
    ml_hashtbl_create(10017)
end
function t31400_g(t31401_a)
    @nospecialize t31401_a
    t31402_disc = ml_hashtbl_clear(t31399_g)
    t31408_ar = ((ml_curried(ml_list_iter, 2)))((t31403_a) -> begin
    @nospecialize t31403_a
        l31404_p = getfield((t31403_a), 1)
        l31405_l = getfield((t31403_a), 2)
        t31406_ar = (((t339_g))(t31392_g))(l31405_l)
        t31407_ar = ml_ineg(l31404_p)
    return ml_hashtbl_add(t31399_g, t31407_ar, t31406_ar)
end)
    t31409_ar = ((t17885_g))(t31401_a)
    return t320_g(t31409_ar, t31408_ar)
end
function t31410_g(t31411_a)
    @nospecialize t31411_a
    t31412_tryr = nothing
    try
        t31414_ar = ml_fst(t31411_a)
        t31412_tryr = ml_hashtbl_find(t31399_g, t31414_ar)
    catch t31415_exn
        if !(t31415_exn isa MLException); rethrow(); end
        t31413_tryd = false
        if !t31413_tryd
            if ((t31415_exn) isa Not_found)
                t31412_tryr = NIL
                t31413_tryd = true
            end
        end
        if !t31413_tryd; rethrow(); end
    end
    return t31412_tryr
end
# source thecops.ml:254:843977
# source thecops.ml:255:844008
# source thecops.ml:257:844031
function t31416_g(t31417_a, t31418_a)
    @nospecialize t31417_a
    @nospecialize t31418_a
    t31419_scrut = t31418_a
    t31420_m = nothing
    t31421_md = false
    if !t31421_md
        l31422_v = nothing
        if ((t31419_scrut) isa _C32)
            l31422_v = getfield((t31419_scrut), :f1)
            t31423_c = ml_iadd(l31422_v, t31417_a)
            t31420_m = _C32(t31423_c)
            t31421_md = true
        end
    end
    if !t31421_md
        l31424_f = nothing
        l31425_a = nothing
        if ((t31419_scrut) isa _C33)
            l31424_f = getfield((t31419_scrut), :f1)
            l31425_a = getfield((t31419_scrut), :f2)
            t31426_ar = ((t31416_g))(t31417_a)
            t31427_c = ml_list_map(t31426_ar, l31425_a)
            t31420_m = _C33(l31424_f, t31427_c)
            t31421_md = true
        end
    end
    if !t31421_md
        throw(Match_failure("thecops.ml", 257, 29))
    end
    return t31420_m
end
function t31416_g(t31428_a)
    @nospecialize t31428_a
    return (t31429_a) -> begin
    @nospecialize t31429_a
        return t31416_g(t31428_a, t31429_a)
end
end
# source thecops.ml:261:844164
function t31430_g(t31431_a, t31432_a)
    @nospecialize t31431_a
    @nospecialize t31432_a
    l31433_p = getfield((t31432_a), 1)
    l31434_pa = getfield((t31432_a), 2)
    t31435_ar = ((t31416_g))(t31431_a)
    t31436_tp = ml_list_map(t31435_ar, l31434_pa)
    return (l31433_p, t31436_tp)
end
function t31430_g(t31437_a)
    @nospecialize t31437_a
    return (t31438_a) -> begin
    @nospecialize t31438_a
        return t31430_g(t31437_a, t31438_a)
end
end
# source thecops.ml:264:844228
# source thecops.ml:279:844655
function t31439_g(t31440_a, t31441_a, t31442_a)
    @nospecialize t31440_a
    @nospecialize t31441_a
    @nospecialize t31442_a
    t31443_m = nothing
    t31444_md = false
    if !t31444_md
        l31445_y = nothing
        if ((t31442_a) isa _C32)
            l31445_y = getfield((t31442_a), :f1)
            t31446_bl = ml_eq(l31445_y, t31441_a)
            t31447_br = true
            if !(t31446_bl)
                t31448_tryr = nothing
                try
                    l31450_t = ml_list_assoc(l31445_y, t31440_a)
                    t31448_tryr = t31439_g(t31440_a, t31441_a, l31450_t)
                catch t31451_exn
                    if !(t31451_exn isa MLException); rethrow(); end
                    t31449_tryd = false
                    if !t31449_tryd
                        if ((t31451_exn) isa Not_found)
                            t31448_tryr = false
                            t31449_tryd = true
                        end
                    end
                    if !t31449_tryd; rethrow(); end
                end
                t31447_br = t31448_tryr
            end
            t31443_m = t31447_br
            t31444_md = true
        end
    end
    if !t31444_md
        l31452_f = nothing
        l31453_a = nothing
        if ((t31442_a) isa _C33)
            l31452_f = getfield((t31442_a), :f1)
            l31453_a = getfield((t31442_a), :f2)
            t31454_ar = (((t31439_g))(t31440_a))(t31441_a)
            t31455_bl = ml_list_exists(t31454_ar, l31453_a)
            t31456_br = false
            if t31455_bl
                t31456_br = ml_raise(_Es161)
            end
            t31443_m = t31456_br
            t31444_md = true
        end
    end
    if !t31444_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t31443_m
end
function t31439_g(t31457_a)
    @nospecialize t31457_a
    return (t31458_a) -> begin
    @nospecialize t31458_a
        return (t31459_a) -> begin
    @nospecialize t31459_a
        return t31439_g(t31457_a, t31458_a, t31459_a)
end
end
end
function t31460_g(t31461_a, t31462_a, t31463_a)
    @nospecialize t31461_a
    @nospecialize t31462_a
    @nospecialize t31463_a
    t31464_ifr = nothing
    if (t31439_g(t31461_a, t31462_a, t31463_a))
        t31464_ifr = t31461_a
    else
        t31464_ifr = PCons((t31462_a, t31463_a), t31461_a)
    end
    return t31464_ifr
end
function t31460_g(t31465_a)
    @nospecialize t31465_a
    return (t31466_a) -> begin
    @nospecialize t31466_a
        return (t31467_a) -> begin
    @nospecialize t31467_a
        return t31460_g(t31465_a, t31466_a, t31467_a)
end
end
end
function t31468_g(t31470_a, t31471_a, t31472_a)
    @nospecialize t31470_a
    @nospecialize t31471_a
    @nospecialize t31472_a
    t31473_scrut = (t31471_a, t31472_a)
    t31474_m = nothing
    t31475_md = false
    if !t31475_md
        l31476_f = nothing
        l31477_fargs = nothing
        l31478_g = nothing
        l31479_gargs = nothing
        if (((getfield((t31473_scrut), 1)) isa _C33) && ((getfield((t31473_scrut), 2)) isa _C33))
            l31476_f = getfield((getfield((t31473_scrut), 1)), :f1)
            l31477_fargs = getfield((getfield((t31473_scrut), 1)), :f2)
            l31478_g = getfield((getfield((t31473_scrut), 2)), :f1)
            l31479_gargs = getfield((getfield((t31473_scrut), 2)), :f2)
            t31480_ifr = nothing
            if (ml_neq(l31476_f, l31478_g))
                t31480_ifr = ml_raise(_Es161)
            else
                t31480_ifr = t31469_g(t31470_a, l31477_fargs, l31479_gargs)
            end
            t31474_m = t31480_ifr
            t31475_md = true
        end
    end
    if !t31475_md
        l31482_tm = nothing
        l31481_x = nothing
        l31481_x = nothing
        l31482_tm = nothing
        if ((getfield((t31473_scrut), 2)) isa _C32)
            l31482_tm = getfield((t31473_scrut), 1)
            l31481_x = getfield((getfield((t31473_scrut), 2)), :f1)
            t31483_tryr = nothing
            try
                l31485_t = ml_list_assoc(l31481_x, t31470_a)
                t31483_tryr = t31468_g(t31470_a, l31482_tm, l31485_t)
            catch t31486_exn
                if !(t31486_exn isa MLException); rethrow(); end
                t31484_tryd = false
                if !t31484_tryd
                    if ((t31486_exn) isa Not_found)
                        t31483_tryr = t31460_g(t31470_a, l31481_x, l31482_tm)
                        t31484_tryd = true
                    end
                end
                if !t31484_tryd; rethrow(); end
            end
            t31474_m = t31483_tryr
            t31475_md = true
        elseif ((getfield((t31473_scrut), 1)) isa _C32)
            l31481_x = getfield((getfield((t31473_scrut), 1)), :f1)
            l31482_tm = getfield((t31473_scrut), 2)
            t31487_tryr = nothing
            try
                l31485_t = ml_list_assoc(l31481_x, t31470_a)
                t31487_tryr = t31468_g(t31470_a, l31482_tm, l31485_t)
            catch t31489_exn
                if !(t31489_exn isa MLException); rethrow(); end
                t31488_tryd = false
                if !t31488_tryd
                    if ((t31489_exn) isa Not_found)
                        t31487_tryr = t31460_g(t31470_a, l31481_x, l31482_tm)
                        t31488_tryd = true
                    end
                end
                if !t31488_tryd; rethrow(); end
            end
            t31474_m = t31487_tryr
            t31475_md = true
        end
    end
    if !t31475_md
        throw(Match_failure("thecops.ml", 293, 31))
    end
    return t31474_m
end
function t31468_g(t31490_a)
    @nospecialize t31490_a
    return (t31491_a) -> begin
    @nospecialize t31491_a
        return (t31492_a) -> begin
    @nospecialize t31492_a
        return t31468_g(t31490_a, t31491_a, t31492_a)
end
end
end
function t31469_g(t31493_a, t31494_a, t31495_a)
    @nospecialize t31493_a
    @nospecialize t31494_a
    @nospecialize t31495_a
    return ml_list_fold_left2(t31468_g, t31493_a, t31494_a, t31495_a)
end
function t31469_g(t31496_a)
    @nospecialize t31496_a
    return (t31497_a) -> begin
    @nospecialize t31497_a
        return (t31498_a) -> begin
    @nospecialize t31498_a
        return t31469_g(t31496_a, t31497_a, t31498_a)
end
end
end
function t31499_g(t31500_a, t31501_a, t31502_a)
    @nospecialize t31500_a
    @nospecialize t31501_a
    @nospecialize t31502_a
    l31503_h1 = getfield((t31501_a), 1)
    l31504_l1 = getfield((t31501_a), 2)
    l31505_h2 = getfield((t31502_a), 1)
    l31506_l2 = getfield((t31502_a), 2)
    t31507_ifr = nothing
    if (ml_neq(l31503_h1, l31505_h2))
        t31507_ifr = ml_raise(_Es161)
    else
        t31507_ifr = t31469_g(t31500_a, l31504_l1, l31506_l2)
    end
    return t31507_ifr
end
function t31499_g(t31508_a)
    @nospecialize t31508_a
    return (t31509_a) -> begin
    @nospecialize t31509_a
        return (t31510_a) -> begin
    @nospecialize t31510_a
        return t31499_g(t31508_a, t31509_a, t31510_a)
end
end
end
function t31511_g(t31513_a, t31514_a, t31515_a, t31516_a)
    @nospecialize t31513_a
    @nospecialize t31514_a
    @nospecialize t31515_a
    @nospecialize t31516_a
    t31517_scrut = (t31515_a, t31516_a)
    t31518_m = nothing
    t31519_md = false
    if !t31519_md
        l31520_f = nothing
        l31521_fargs = nothing
        l31522_g = nothing
        l31523_gargs = nothing
        if (((getfield((t31517_scrut), 1)) isa _C33) && ((getfield((t31517_scrut), 2)) isa _C33))
            l31520_f = getfield((getfield((t31517_scrut), 1)), :f1)
            l31521_fargs = getfield((getfield((t31517_scrut), 1)), :f2)
            l31522_g = getfield((getfield((t31517_scrut), 2)), :f1)
            l31523_gargs = getfield((getfield((t31517_scrut), 2)), :f2)
            t31524_ifr = nothing
            if (ml_neq(l31520_f, l31522_g))
                t31524_ifr = ml_raise(_Es161)
            else
                t31524_ifr = (((((t31512_g))(t31513_a))(t31514_a))(l31521_fargs))(l31523_gargs)
            end
            t31518_m = t31524_ifr
            t31519_md = true
        end
    end
    if !t31519_md
        l31525_x = nothing
        if ((getfield((t31517_scrut), 2)) isa _C32)
            l31525_x = getfield((getfield((t31517_scrut), 2)), :f1)
            l31526_x = ml_iadd(l31525_x, t31513_a)
            t31527_tryr = nothing
            try
                l31529_t = ml_list_assoc(l31526_x, t31514_a)
                t31527_tryr = t31511_g(0, t31514_a, t31515_a, l31529_t)
            catch t31530_exn
                if !(t31530_exn isa MLException); rethrow(); end
                t31528_tryd = false
                if !t31528_tryd
                    if ((t31530_exn) isa Not_found)
                        t31527_tryr = t31460_g(t31514_a, l31526_x, t31515_a)
                        t31528_tryd = true
                    end
                end
                if !t31528_tryd; rethrow(); end
            end
            t31518_m = t31527_tryr
            t31519_md = true
        end
    end
    if !t31519_md
        l31531_x = nothing
        if ((getfield((t31517_scrut), 1)) isa _C32)
            l31531_x = getfield((getfield((t31517_scrut), 1)), :f1)
            t31532_tryr = nothing
            try
                l31534_t = ml_list_assoc(l31531_x, t31514_a)
                t31532_tryr = t31511_g(t31513_a, t31514_a, l31534_t, t31516_a)
            catch t31535_exn
                if !(t31535_exn isa MLException); rethrow(); end
                t31533_tryd = false
                if !t31533_tryd
                    if ((t31535_exn) isa Not_found)
                        t31536_ar = t31416_g(t31513_a, t31516_a)
                        t31532_tryr = t31460_g(t31514_a, l31531_x, t31536_ar)
                        t31533_tryd = true
                    end
                end
                if !t31533_tryd; rethrow(); end
            end
            t31518_m = t31532_tryr
            t31519_md = true
        end
    end
    if !t31519_md
        throw(Match_failure("thecops.ml", 305, 37))
    end
    return t31518_m
end
function t31511_g(t31537_a)
    @nospecialize t31537_a
    return (t31538_a) -> begin
    @nospecialize t31538_a
        return (t31539_a) -> begin
    @nospecialize t31539_a
        return (t31540_a) -> begin
    @nospecialize t31540_a
        return t31511_g(t31537_a, t31538_a, t31539_a, t31540_a)
end
end
end
end
function t31512_g(t31541_a)
    @nospecialize t31541_a
    t31542_ar = ((t31511_g))(t31541_a)
    return ((ml_curried(ml_list_fold_left2, 4)))(t31542_ar)
end
function t31543_g(t31544_a, t31545_a, t31546_a)
    @nospecialize t31544_a
    @nospecialize t31545_a
    @nospecialize t31546_a
    t31547_m = nothing
    t31548_md = false
    if !t31548_md
        l31549_y = nothing
        if ((t31546_a) isa _C32)
            l31549_y = getfield((t31546_a), :f1)
            t31550_bl = ml_eq(l31549_y, t31545_a)
            t31551_br = true
            if !(t31550_bl)
                t31552_tryr = nothing
                try
                    l31554_t = ml_list_assoc(l31549_y, t31544_a)
                    t31552_tryr = t31543_g(t31544_a, t31545_a, l31554_t)
                catch t31555_exn
                    if !(t31555_exn isa MLException); rethrow(); end
                    t31553_tryd = false
                    if !t31553_tryd
                        if ((t31555_exn) isa Not_found)
                            t31552_tryr = false
                            t31553_tryd = true
                        end
                    end
                    if !t31553_tryd; rethrow(); end
                end
                t31551_br = t31552_tryr
            end
            t31547_m = t31551_br
            t31548_md = true
        end
    end
    if !t31548_md
        l31556_f = nothing
        l31557_a = nothing
        if ((t31546_a) isa _C33)
            l31556_f = getfield((t31546_a), :f1)
            l31557_a = getfield((t31546_a), :f2)
            t31547_m = false
            t31548_md = true
        end
    end
    if !t31548_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t31547_m
end
function t31543_g(t31558_a)
    @nospecialize t31558_a
    return (t31559_a) -> begin
    @nospecialize t31559_a
        return (t31560_a) -> begin
    @nospecialize t31560_a
        return t31543_g(t31558_a, t31559_a, t31560_a)
end
end
end
function t31561_g(t31563_a, t31564_a, t31565_a)
    @nospecialize t31563_a
    @nospecialize t31564_a
    @nospecialize t31565_a
    t31566_scrut = (t31564_a, t31565_a)
    t31567_m = nothing
    t31568_md = false
    if !t31568_md
        l31569_f = nothing
        l31570_fa = nothing
        l31571_g = nothing
        l31572_ga = nothing
        if (((getfield((t31566_scrut), 1)) isa _C33) && ((getfield((t31566_scrut), 2)) isa _C33))
            l31569_f = getfield((getfield((t31566_scrut), 1)), :f1)
            l31570_fa = getfield((getfield((t31566_scrut), 1)), :f2)
            l31571_g = getfield((getfield((t31566_scrut), 2)), :f1)
            l31572_ga = getfield((getfield((t31566_scrut), 2)), :f2)
            t31573_bl = ml_eq(l31569_f, l31571_g)
            t31574_br = false
            if t31573_bl
                t31574_br = ((((t31562_g))(t31563_a))(l31570_fa))(l31572_ga)
            end
            t31567_m = t31574_br
            t31568_md = true
        end
    end
    if !t31568_md
        l31575_x = nothing
        if ((getfield((t31566_scrut), 2)) isa _C32)
            l31575_x = getfield((getfield((t31566_scrut), 2)), :f1)
            t31576_tryr = nothing
            try
                l31578_t = ml_list_assoc(l31575_x, t31563_a)
                t31576_tryr = t31561_g(t31563_a, t31564_a, l31578_t)
            catch t31579_exn
                if !(t31579_exn isa MLException); rethrow(); end
                t31577_tryd = false
                if !t31577_tryd
                    if ((t31579_exn) isa Not_found)
                        t31576_tryr = t31543_g(t31563_a, l31575_x, t31564_a)
                        t31577_tryd = true
                    end
                end
                if !t31577_tryd; rethrow(); end
            end
            t31567_m = t31576_tryr
            t31568_md = true
        end
    end
    if !t31568_md
        l31580_x = nothing
        if ((getfield((t31566_scrut), 1)) isa _C32)
            l31580_x = getfield((getfield((t31566_scrut), 1)), :f1)
            t31581_tryr = nothing
            try
                l31583_t = ml_list_assoc(l31580_x, t31563_a)
                t31581_tryr = t31561_g(t31563_a, l31583_t, t31565_a)
            catch t31584_exn
                if !(t31584_exn isa MLException); rethrow(); end
                t31582_tryd = false
                if !t31582_tryd
                    if ((t31584_exn) isa Not_found)
                        t31581_tryr = t31543_g(t31563_a, l31580_x, t31565_a)
                        t31582_tryd = true
                    end
                end
                if !t31582_tryd; rethrow(); end
            end
            t31567_m = t31581_tryr
            t31568_md = true
        end
    end
    if !t31568_md
        throw(Match_failure("thecops.ml", 321, 2))
    end
    return t31567_m
end
function t31561_g(t31585_a)
    @nospecialize t31585_a
    return (t31586_a) -> begin
    @nospecialize t31586_a
        return (t31587_a) -> begin
    @nospecialize t31587_a
        return t31561_g(t31585_a, t31586_a, t31587_a)
end
end
end
function t31562_g(t31588_a)
    @nospecialize t31588_a
    t31589_ar = ((t31561_g))(t31588_a)
    return ((ml_curried(ml_list_for_all2, 3)))(t31589_ar)
end
function t31590_g(t31591_a, t31592_a, t31593_a)
    @nospecialize t31591_a
    @nospecialize t31592_a
    @nospecialize t31593_a
    l31594_p = getfield((t31592_a), 1)
    l31595_pa = getfield((t31592_a), 2)
    l31596_q = getfield((t31593_a), 1)
    l31597_qa = getfield((t31593_a), 2)
    t31598_bl = ml_eq(l31594_p, l31596_q)
    t31599_br = false
    if t31598_bl
        t31599_br = ((((t31562_g))(t31591_a))(l31595_pa))(l31597_qa)
    end
    return t31599_br
end
function t31590_g(t31600_a)
    @nospecialize t31600_a
    return (t31601_a) -> begin
    @nospecialize t31601_a
        return (t31602_a) -> begin
    @nospecialize t31602_a
        return t31590_g(t31600_a, t31601_a, t31602_a)
end
end
end
function t31603_g(t31604_a, t31605_a)
    @nospecialize t31604_a
    @nospecialize t31605_a
    t31606_m = nothing
    t31607_md = false
    if !t31607_md
        l31608_v = nothing
        if ((t31605_a) isa _C32)
            l31608_v = getfield((t31605_a), :f1)
            t31609_tryr = nothing
            try
                l31611_t = ml_list_assoc(l31608_v, t31604_a)
                t31609_tryr = t31603_g(t31604_a, l31611_t)
            catch t31612_exn
                if !(t31612_exn isa MLException); rethrow(); end
                t31610_tryd = false
                if !t31610_tryd
                    if ((t31612_exn) isa Not_found)
                        t31609_tryr = _C32(l31608_v)
                        t31610_tryd = true
                    end
                end
                if !t31610_tryd; rethrow(); end
            end
            t31606_m = t31609_tryr
            t31607_md = true
        end
    end
    if !t31607_md
        l31613_f = nothing
        l31614_args = nothing
        if ((t31605_a) isa _C33)
            l31613_f = getfield((t31605_a), :f1)
            l31614_args = getfield((t31605_a), :f2)
            t31615_ar = ((t31603_g))(t31604_a)
            t31616_c = ml_list_map(t31615_ar, l31614_args)
            t31606_m = _C33(l31613_f, t31616_c)
            t31607_md = true
        end
    end
    if !t31607_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t31606_m
end
function t31603_g(t31617_a)
    @nospecialize t31617_a
    return (t31618_a) -> begin
    @nospecialize t31618_a
        return t31603_g(t31617_a, t31618_a)
end
end
function t31619_g(t31620_a, t31621_a)
    @nospecialize t31620_a
    @nospecialize t31621_a
    l31622_p = getfield((t31621_a), 1)
    l31623_l = getfield((t31621_a), 2)
    t31624_ar = ((t31603_g))(t31620_a)
    t31625_tp = ml_list_map(t31624_ar, l31623_l)
    return (l31622_p, t31625_tp)
end
function t31619_g(t31626_a)
    @nospecialize t31626_a
    return (t31627_a) -> begin
    @nospecialize t31627_a
        return t31619_g(t31626_a, t31627_a)
end
end
function t31628_g(t31629_a, t31630_a)
    @nospecialize t31629_a
    @nospecialize t31630_a
    t31631_m = nothing
    t31632_md = false
    if !t31632_md
        l31633_v = nothing
        if ((t31630_a) isa _C32)
            l31633_v = getfield((t31630_a), :f1)
            t31634_tryr = nothing
            try
                l31636_t = ml_list_assoc(l31633_v, t31629_a)
                t31634_tryr = t31628_g(t31629_a, l31636_t)
            catch t31637_exn
                if !(t31637_exn isa MLException); rethrow(); end
                t31635_tryd = false
                if !t31635_tryd
                    if ((t31637_exn) isa Not_found)
                        t31634_tryr = false
                        t31635_tryd = true
                    end
                end
                if !t31635_tryd; rethrow(); end
            end
            t31631_m = t31634_tryr
            t31632_md = true
        end
    end
    if !t31632_md
        l31638_f = nothing
        l31639_args = nothing
        if ((t31630_a) isa _C33)
            l31638_f = getfield((t31630_a), :f1)
            l31639_args = getfield((t31630_a), :f2)
            t31640_ar = ((t31628_g))(t31629_a)
            t31631_m = ml_list_for_all(t31640_ar, l31639_args)
            t31632_md = true
        end
    end
    if !t31632_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t31631_m
end
function t31628_g(t31641_a)
    @nospecialize t31641_a
    return (t31642_a) -> begin
    @nospecialize t31642_a
        return t31628_g(t31641_a, t31642_a)
end
end
function t31643_g(t31644_a, t31645_a)
    @nospecialize t31644_a
    @nospecialize t31645_a
    l31646_p = getfield((t31645_a), 1)
    l31647_l = getfield((t31645_a), 2)
    t31648_ar = ((t31628_g))(t31644_a)
    return ml_list_for_all(t31648_ar, l31647_l)
end
function t31643_g(t31649_a)
    @nospecialize t31649_a
    return (t31650_a) -> begin
    @nospecialize t31650_a
        return t31643_g(t31649_a, t31650_a)
end
end
function t31651_g(t31652_a)
    @nospecialize t31652_a
    return NIL
end
function t31653_g(t31654_a)
    @nospecialize t31654_a
    return t31654_a
end
# source thecops.ml:347:847278
function t31655_g(t31656_a)
    @nospecialize t31656_a
    l31657_suba = getfield((getfield((t31656_a), 1)), 1)
    l31658_env = getfield((getfield((t31656_a), 1)), 2)
    l31659_subl = getfield((t31656_a), 2)
    while true
        t31660_ar = ml_deref(l31658_env)
        t31661_ar = ml_phys_eq(t31660_ar, l31659_subl)
        if !(ml_not(t31661_ar)); break; end
        t31662_scrut = ml_deref(l31658_env)
        t31663_m = nothing
        t31664_md = false
        if !t31664_md
            l31666_h = nothing
            l31665_t = nothing
            if ((t31662_scrut) isa PCons)
                l31666_h = getfield((t31662_scrut), :head)
                l31665_t = getfield((t31662_scrut), :tail)
                t31667_disc = ml_array_set!(l31657_suba, l31666_h, nothing)
                t31663_m = ml_assign!(l31658_env, l31665_t)
                t31664_md = true
            end
        end
        if !t31664_md
            if ((t31662_scrut) isa PNil)
                t31663_m = ml_failwith("restore_subst")
                t31664_md = true
            end
        end
        if !t31664_md
            throw(Match_failure("thecops.ml", 356, 4))
        end
        t31668_disc = t31663_m
    end
    return nothing
end
function t31669_g(t31670_a, t31671_a, t31672_a)
    @nospecialize t31670_a
    @nospecialize t31671_a
    @nospecialize t31672_a
    t31673_m = nothing
    t31674_md = false
    if !t31674_md
        l31675_y = nothing
        if ((t31672_a) isa _C32)
            l31675_y = getfield((t31672_a), :f1)
            t31676_bl = ml_eq(l31675_y, t31671_a)
            t31677_br = true
            if !(t31676_bl)
                t31678_scrut = ml_array_get(t31670_a, l31675_y)
                t31679_m = nothing
                t31680_md = false
                if !t31680_md
                    l31681_t = nothing
                    if ((t31678_scrut) isa Some)
                        l31681_t = getfield((t31678_scrut), :value)
                        t31679_m = t31669_g(t31670_a, t31671_a, l31681_t)
                        t31680_md = true
                    end
                end
                if !t31680_md
                    if ((t31678_scrut) === nothing)
                        t31679_m = false
                        t31680_md = true
                    end
                end
                if !t31680_md
                    throw(Match_failure("thecops.ml", 362, 23))
                end
                t31677_br = t31679_m
            end
            t31673_m = t31677_br
            t31674_md = true
        end
    end
    if !t31674_md
        l31682_f = nothing
        l31683_a = nothing
        if ((t31672_a) isa _C33)
            l31682_f = getfield((t31672_a), :f1)
            l31683_a = getfield((t31672_a), :f2)
            t31684_ar = (((t31669_g))(t31670_a))(t31671_a)
            t31685_bl = ml_list_exists(t31684_ar, l31683_a)
            t31686_br = false
            if t31685_bl
                t31686_br = ml_raise(_Es161)
            end
            t31673_m = t31686_br
            t31674_md = true
        end
    end
    if !t31674_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t31673_m
end
function t31669_g(t31687_a)
    @nospecialize t31687_a
    return (t31688_a) -> begin
    @nospecialize t31688_a
        return (t31689_a) -> begin
    @nospecialize t31689_a
        return t31669_g(t31687_a, t31688_a, t31689_a)
end
end
end
function t31690_g(t31691_a, t31692_a, t31693_a)
    @nospecialize t31691_a
    @nospecialize t31692_a
    @nospecialize t31693_a
    l31697_sub = t31691_a
    l31694_suba = getfield((getfield((t31691_a), 1)), 1)
    l31695_env = getfield((getfield((t31691_a), 1)), 2)
    l31696_subl = getfield((t31691_a), 2)
    t31698_ifr = nothing
    if (t31669_g(l31694_suba, t31692_a, t31693_a))
        t31698_ifr = l31697_sub
    else
        t31699_disc = ml_array_set!(l31694_suba, t31692_a, Some(t31693_a))
        t31700_c = ml_deref(l31695_env)
        t31701_ar = PCons(t31692_a, t31700_c)
        t31702_disc = ml_assign!(l31695_env, t31701_ar)
        t31703_tp = ml_deref(l31695_env)
        t31698_ifr = ((l31694_suba, l31695_env), t31703_tp)
    end
    return t31698_ifr
end
function t31690_g(t31704_a)
    @nospecialize t31704_a
    return (t31705_a) -> begin
    @nospecialize t31705_a
        return (t31706_a) -> begin
    @nospecialize t31706_a
        return t31690_g(t31704_a, t31705_a, t31706_a)
end
end
end
function t31707_g(t31708_a, t31709_a, t31710_a)
    @nospecialize t31708_a
    @nospecialize t31709_a
    @nospecialize t31710_a
    l31714_sub = t31708_a
    l31711_suba = getfield((getfield((t31708_a), 1)), 1)
    l31712_env = getfield((getfield((t31708_a), 1)), 2)
    l31713_subl = getfield((t31708_a), 2)
    t31715_scrut = (t31709_a, t31710_a)
    t31716_m = nothing
    t31717_md = false
    if !t31717_md
        l31718_f = nothing
        l31719_fargs = nothing
        l31720_g = nothing
        l31721_gargs = nothing
        if (((getfield((t31715_scrut), 1)) isa _C33) && ((getfield((t31715_scrut), 2)) isa _C33))
            l31718_f = getfield((getfield((t31715_scrut), 1)), :f1)
            l31719_fargs = getfield((getfield((t31715_scrut), 1)), :f2)
            l31720_g = getfield((getfield((t31715_scrut), 2)), :f1)
            l31721_gargs = getfield((getfield((t31715_scrut), 2)), :f2)
            t31722_ifr = nothing
            if (ml_neq(l31718_f, l31720_g))
                t31722_ifr = ml_raise(_Es161)
            else
                t31722_ifr = ml_list_fold_left2(t31707_g, l31714_sub, l31719_fargs, l31721_gargs)
            end
            t31716_m = t31722_ifr
            t31717_md = true
        end
    end
    if !t31717_md
        l31724_tm = nothing
        l31723_x = nothing
        l31723_x = nothing
        l31724_tm = nothing
        if ((getfield((t31715_scrut), 2)) isa _C32)
            l31724_tm = getfield((t31715_scrut), 1)
            l31723_x = getfield((getfield((t31715_scrut), 2)), :f1)
            t31725_scrut = ml_array_get(l31711_suba, l31723_x)
            t31726_m = nothing
            t31727_md = false
            if !t31727_md
                l31728_t = nothing
                if ((t31725_scrut) isa Some)
                    l31728_t = getfield((t31725_scrut), :value)
                    t31726_m = t31707_g(l31714_sub, l31724_tm, l31728_t)
                    t31727_md = true
                end
            end
            if !t31727_md
                if ((t31725_scrut) === nothing)
                    t31726_m = t31690_g(l31714_sub, l31723_x, l31724_tm)
                    t31727_md = true
                end
            end
            if !t31727_md
                throw(Match_failure("thecops.ml", 372, 31))
            end
            t31716_m = t31726_m
            t31717_md = true
        elseif ((getfield((t31715_scrut), 1)) isa _C32)
            l31723_x = getfield((getfield((t31715_scrut), 1)), :f1)
            l31724_tm = getfield((t31715_scrut), 2)
            t31729_scrut = ml_array_get(l31711_suba, l31723_x)
            t31730_m = nothing
            t31731_md = false
            if !t31731_md
                l31728_t = nothing
                if ((t31729_scrut) isa Some)
                    l31728_t = getfield((t31729_scrut), :value)
                    t31730_m = t31707_g(l31714_sub, l31724_tm, l31728_t)
                    t31731_md = true
                end
            end
            if !t31731_md
                if ((t31729_scrut) === nothing)
                    t31730_m = t31690_g(l31714_sub, l31723_x, l31724_tm)
                    t31731_md = true
                end
            end
            if !t31731_md
                throw(Match_failure("thecops.ml", 372, 31))
            end
            t31716_m = t31730_m
            t31717_md = true
        end
    end
    if !t31717_md
        throw(Match_failure("thecops.ml", 369, 54))
    end
    return t31716_m
end
function t31707_g(t31732_a)
    @nospecialize t31732_a
    return (t31733_a) -> begin
    @nospecialize t31733_a
        return (t31734_a) -> begin
    @nospecialize t31734_a
        return t31707_g(t31732_a, t31733_a, t31734_a)
end
end
end
function t31735_g(t31736_a, t31737_a, t31738_a)
    @nospecialize t31736_a
    @nospecialize t31737_a
    @nospecialize t31738_a
    t31739_disc = t31655_g(t31736_a)
    return ml_list_fold_left2(t31707_g, t31736_a, t31737_a, t31738_a)
end
function t31735_g(t31740_a)
    @nospecialize t31740_a
    return (t31741_a) -> begin
    @nospecialize t31741_a
        return (t31742_a) -> begin
    @nospecialize t31742_a
        return t31735_g(t31740_a, t31741_a, t31742_a)
end
end
end
function t31743_g(t31744_a, t31745_a, t31746_a)
    @nospecialize t31744_a
    @nospecialize t31745_a
    @nospecialize t31746_a
    l31747_h1 = getfield((t31745_a), 1)
    l31748_l1 = getfield((t31745_a), 2)
    l31749_h2 = getfield((t31746_a), 1)
    l31750_l2 = getfield((t31746_a), 2)
    t31751_ifr = nothing
    if (ml_neq(l31747_h1, l31749_h2))
        t31751_ifr = ml_raise(_Es161)
    else
        t31751_ifr = t31735_g(t31744_a, l31748_l1, l31750_l2)
    end
    return t31751_ifr
end
function t31743_g(t31752_a)
    @nospecialize t31752_a
    return (t31753_a) -> begin
    @nospecialize t31753_a
        return (t31754_a) -> begin
    @nospecialize t31754_a
        return t31743_g(t31752_a, t31753_a, t31754_a)
end
end
end
function t31755_g(t31756_a, t31757_a)
    @nospecialize t31756_a
    @nospecialize t31757_a
    t31758_m = nothing
    t31759_md = false
    if !t31759_md
        l31760_x = nothing
        if ((t31757_a) isa _C32)
            l31760_x = getfield((t31757_a), :f1)
            t31761_c = ml_iadd(l31760_x, t31756_a)
            t31758_m = _C32(t31761_c)
            t31759_md = true
        end
    end
    if !t31759_md
        l31762_x = nothing
        l31763_l = nothing
        if ((t31757_a) isa _C33)
            l31762_x = getfield((t31757_a), :f1)
            l31763_l = getfield((t31757_a), :f2)
            t31764_ar = ((t31755_g))(t31756_a)
            t31765_c = ml_list_map(t31764_ar, l31763_l)
            t31758_m = _C33(l31762_x, t31765_c)
            t31759_md = true
        end
    end
    if !t31759_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t31758_m
end
function t31755_g(t31766_a)
    @nospecialize t31766_a
    return (t31767_a) -> begin
    @nospecialize t31767_a
        return t31755_g(t31766_a, t31767_a)
end
end
function t31768_g(t31769_a, t31770_a, t31771_a, t31772_a)
    @nospecialize t31769_a
    @nospecialize t31770_a
    @nospecialize t31771_a
    @nospecialize t31772_a
    l31776_sub = t31770_a
    l31773_suba = getfield((getfield((t31770_a), 1)), 1)
    l31774_env = getfield((getfield((t31770_a), 1)), 2)
    l31775_subl = getfield((t31770_a), 2)
    t31777_scrut = (t31771_a, t31772_a)
    t31778_m = nothing
    t31779_md = false
    if !t31779_md
        l31780_f = nothing
        l31781_fargs = nothing
        l31782_g = nothing
        l31783_gargs = nothing
        if (((getfield((t31777_scrut), 1)) isa _C33) && ((getfield((t31777_scrut), 2)) isa _C33))
            l31780_f = getfield((getfield((t31777_scrut), 1)), :f1)
            l31781_fargs = getfield((getfield((t31777_scrut), 1)), :f2)
            l31782_g = getfield((getfield((t31777_scrut), 2)), :f1)
            l31783_gargs = getfield((getfield((t31777_scrut), 2)), :f2)
            t31784_ifr = nothing
            if (ml_neq(l31780_f, l31782_g))
                t31784_ifr = ml_raise(_Es161)
            else
                t31785_ar = ((t31768_g))(t31769_a)
                t31784_ifr = ml_list_fold_left2(t31785_ar, l31776_sub, l31781_fargs, l31783_gargs)
            end
            t31778_m = t31784_ifr
            t31779_md = true
        end
    end
    if !t31779_md
        l31786_x = nothing
        if ((getfield((t31777_scrut), 2)) isa _C32)
            l31786_x = getfield((getfield((t31777_scrut), 2)), :f1)
            l31787_x = ml_iadd(l31786_x, t31769_a)
            t31788_scrut = ml_array_get(l31773_suba, l31787_x)
            t31789_m = nothing
            t31790_md = false
            if !t31790_md
                l31791_t = nothing
                if ((t31788_scrut) isa Some)
                    l31791_t = getfield((t31788_scrut), :value)
                    t31789_m = t31768_g(0, l31776_sub, t31771_a, l31791_t)
                    t31790_md = true
                end
            end
            if !t31790_md
                if ((t31788_scrut) === nothing)
                    t31789_m = t31690_g(l31776_sub, l31787_x, t31771_a)
                    t31790_md = true
                end
            end
            if !t31790_md
                throw(Match_failure("thecops.ml", 389, 36))
            end
            t31778_m = t31789_m
            t31779_md = true
        end
    end
    if !t31779_md
        l31792_x = nothing
        if ((getfield((t31777_scrut), 1)) isa _C32)
            l31792_x = getfield((getfield((t31777_scrut), 1)), :f1)
            t31793_scrut = ml_array_get(l31773_suba, l31792_x)
            t31794_m = nothing
            t31795_md = false
            if !t31795_md
                l31796_t = nothing
                if ((t31793_scrut) isa Some)
                    l31796_t = getfield((t31793_scrut), :value)
                    t31794_m = t31768_g(t31769_a, l31776_sub, l31796_t, t31772_a)
                    t31795_md = true
                end
            end
            if !t31795_md
                if ((t31793_scrut) === nothing)
                    l31797_t2_ = t31755_g(t31769_a, t31772_a)
                    t31794_m = t31690_g(l31776_sub, l31792_x, l31797_t2_)
                    t31795_md = true
                end
            end
            if !t31795_md
                throw(Match_failure("thecops.ml", 392, 16))
            end
            t31778_m = t31794_m
            t31779_md = true
        end
    end
    if !t31779_md
        throw(Match_failure("thecops.ml", 386, 60))
    end
    return t31778_m
end
function t31768_g(t31798_a)
    @nospecialize t31798_a
    return (t31799_a) -> begin
    @nospecialize t31799_a
        return (t31800_a) -> begin
    @nospecialize t31800_a
        return (t31801_a) -> begin
    @nospecialize t31801_a
        return t31768_g(t31798_a, t31799_a, t31800_a, t31801_a)
end
end
end
end
function t31802_g(t31803_a, t31804_a, t31805_a, t31806_a)
    @nospecialize t31803_a
    @nospecialize t31804_a
    @nospecialize t31805_a
    @nospecialize t31806_a
    t31807_disc = t31655_g(t31804_a)
    t31808_ar = ((t31768_g))(t31803_a)
    return ml_list_fold_left2(t31808_ar, t31804_a, t31805_a, t31806_a)
end
function t31802_g(t31809_a)
    @nospecialize t31809_a
    return (t31810_a) -> begin
    @nospecialize t31810_a
        return (t31811_a) -> begin
    @nospecialize t31811_a
        return (t31812_a) -> begin
    @nospecialize t31812_a
        return t31802_g(t31809_a, t31810_a, t31811_a, t31812_a)
end
end
end
end
function t31813_g(t31814_a, t31815_a, t31816_a)
    @nospecialize t31814_a
    @nospecialize t31815_a
    @nospecialize t31816_a
    t31817_m = nothing
    t31818_md = false
    if !t31818_md
        l31819_y = nothing
        if ((t31816_a) isa _C32)
            l31819_y = getfield((t31816_a), :f1)
            t31820_bl = ml_eq(l31819_y, t31815_a)
            t31821_br = true
            if !(t31820_bl)
                t31822_scrut = ml_array_get(t31814_a, l31819_y)
                t31823_m = nothing
                t31824_md = false
                if !t31824_md
                    l31825_t = nothing
                    if ((t31822_scrut) isa Some)
                        l31825_t = getfield((t31822_scrut), :value)
                        t31823_m = t31813_g(t31814_a, t31815_a, l31825_t)
                        t31824_md = true
                    end
                end
                if !t31824_md
                    if ((t31822_scrut) === nothing)
                        t31823_m = false
                        t31824_md = true
                    end
                end
                if !t31824_md
                    throw(Match_failure("thecops.ml", 401, 23))
                end
                t31821_br = t31823_m
            end
            t31817_m = t31821_br
            t31818_md = true
        end
    end
    if !t31818_md
        l31826_f = nothing
        l31827_a = nothing
        if ((t31816_a) isa _C33)
            l31826_f = getfield((t31816_a), :f1)
            l31827_a = getfield((t31816_a), :f2)
            t31817_m = false
            t31818_md = true
        end
    end
    if !t31818_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t31817_m
end
function t31813_g(t31828_a)
    @nospecialize t31828_a
    return (t31829_a) -> begin
    @nospecialize t31829_a
        return (t31830_a) -> begin
    @nospecialize t31830_a
        return t31813_g(t31828_a, t31829_a, t31830_a)
end
end
end
function t31831_g(t31832_a, t31833_a, t31834_a)
    @nospecialize t31832_a
    @nospecialize t31833_a
    @nospecialize t31834_a
    t31835_scrut = (t31833_a, t31834_a)
    t31836_m = nothing
    t31837_md = false
    if !t31837_md
        l31838_f = nothing
        l31839_fargs = nothing
        l31840_g = nothing
        l31841_gargs = nothing
        if (((getfield((t31835_scrut), 1)) isa _C33) && ((getfield((t31835_scrut), 2)) isa _C33))
            l31838_f = getfield((getfield((t31835_scrut), 1)), :f1)
            l31839_fargs = getfield((getfield((t31835_scrut), 1)), :f2)
            l31840_g = getfield((getfield((t31835_scrut), 2)), :f1)
            l31841_gargs = getfield((getfield((t31835_scrut), 2)), :f2)
            t31842_bl = ml_eq(l31838_f, l31840_g)
            t31843_br = false
            if t31842_bl
                t31844_ar = ((t31831_g))(t31832_a)
                t31843_br = ml_list_for_all2(t31844_ar, l31839_fargs, l31841_gargs)
            end
            t31836_m = t31843_br
            t31837_md = true
        end
    end
    if !t31837_md
        l31845_x = nothing
        if ((getfield((t31835_scrut), 2)) isa _C32)
            l31845_x = getfield((getfield((t31835_scrut), 2)), :f1)
            t31846_scrut = ml_array_get(t31832_a, l31845_x)
            t31847_m = nothing
            t31848_md = false
            if !t31848_md
                l31849_t = nothing
                if ((t31846_scrut) isa Some)
                    l31849_t = getfield((t31846_scrut), :value)
                    t31847_m = t31831_g(t31832_a, t31833_a, l31849_t)
                    t31848_md = true
                end
            end
            if !t31848_md
                if ((t31846_scrut) === nothing)
                    t31847_m = t31813_g(t31832_a, l31845_x, t31833_a)
                    t31848_md = true
                end
            end
            if !t31848_md
                throw(Match_failure("thecops.ml", 407, 17))
            end
            t31836_m = t31847_m
            t31837_md = true
        end
    end
    if !t31837_md
        l31850_x = nothing
        if ((getfield((t31835_scrut), 1)) isa _C32)
            l31850_x = getfield((getfield((t31835_scrut), 1)), :f1)
            t31851_scrut = ml_array_get(t31832_a, l31850_x)
            t31852_m = nothing
            t31853_md = false
            if !t31853_md
                l31854_t = nothing
                if ((t31851_scrut) isa Some)
                    l31854_t = getfield((t31851_scrut), :value)
                    t31852_m = t31831_g(t31832_a, l31854_t, t31834_a)
                    t31853_md = true
                end
            end
            if !t31853_md
                if ((t31851_scrut) === nothing)
                    t31852_m = t31813_g(t31832_a, l31850_x, t31834_a)
                    t31853_md = true
                end
            end
            if !t31853_md
                throw(Match_failure("thecops.ml", 408, 17))
            end
            t31836_m = t31852_m
            t31837_md = true
        end
    end
    if !t31837_md
        throw(Match_failure("thecops.ml", 405, 2))
    end
    return t31836_m
end
function t31831_g(t31855_a)
    @nospecialize t31855_a
    return (t31856_a) -> begin
    @nospecialize t31856_a
        return (t31857_a) -> begin
    @nospecialize t31857_a
        return t31831_g(t31855_a, t31856_a, t31857_a)
end
end
end
function t31858_g(t31859_a, t31860_a, t31861_a)
    @nospecialize t31859_a
    @nospecialize t31860_a
    @nospecialize t31861_a
    l31863_sub = t31859_a
    l31862_suba = getfield((getfield((t31859_a), 1)), 1)
    l31864_p1 = getfield((t31860_a), 1)
    l31865_args1 = getfield((t31860_a), 2)
    l31866_p2 = getfield((t31861_a), 1)
    l31867_args2 = getfield((t31861_a), 2)
    t31868_bl = ml_eq(l31864_p1, l31866_p2)
    t31869_br = false
    if t31868_bl
        t31870_disc = t31655_g(l31863_sub)
        t31871_ar = ((t31831_g))(l31862_suba)
        t31869_br = ml_list_for_all2(t31871_ar, l31865_args1, l31867_args2)
    end
    return t31869_br
end
function t31858_g(t31872_a)
    @nospecialize t31872_a
    return (t31873_a) -> begin
    @nospecialize t31873_a
        return (t31874_a) -> begin
    @nospecialize t31874_a
        return t31858_g(t31872_a, t31873_a, t31874_a)
end
end
end
function t31875_g(t31876_a)
    @nospecialize t31876_a
    l31877_suba = ml_array_make(t31876_a, nothing)
    l31878_env = ml_ref(NIL)
    l31879_subl = NIL
    return ((l31877_suba, l31878_env), l31879_subl)
end
function t31880_g(t31881_a)
    @nospecialize t31881_a
    l31882_suba = getfield((getfield((t31881_a), 1)), 1)
    l31883_env = getfield((getfield((t31881_a), 1)), 2)
    l31884_subl = getfield((t31881_a), 2)
    return ml_list_map((t31885_a) -> begin
    @nospecialize t31885_a
        t31886_scrut = ml_array_get(l31882_suba, t31885_a)
        t31887_m = nothing
        t31888_md = false
        if !t31888_md
            if ((t31886_scrut) === nothing)
                t31887_m = ml_failwith("convert_subst")
                t31888_md = true
            end
        end
        if !t31888_md
            l31889_t = nothing
            if ((t31886_scrut) isa Some)
                l31889_t = getfield((t31886_scrut), :value)
                t31887_m = (t31885_a, l31889_t)
                t31888_md = true
            end
        end
        if !t31888_md
            throw(Match_failure("thecops.ml", 420, 12))
        end
    return t31887_m
end, l31884_subl)
end
function t31890_g(t31891_a, t31892_a)
    @nospecialize t31891_a
    @nospecialize t31892_a
    t31893_m = nothing
    t31894_md = false
    if !t31894_md
        l31895_x = nothing
        if ((t31892_a) isa _C32)
            l31895_x = getfield((t31892_a), :f1)
            t31896_scrut = ml_array_get(t31891_a, l31895_x)
            t31897_m = nothing
            t31898_md = false
            if !t31898_md
                l31899_t = nothing
                if ((t31896_scrut) isa Some)
                    l31899_t = getfield((t31896_scrut), :value)
                    t31897_m = t31890_g(t31891_a, l31899_t)
                    t31898_md = true
                end
            end
            if !t31898_md
                if ((t31896_scrut) === nothing)
                    t31897_m = _C32(l31895_x)
                    t31898_md = true
                end
            end
            if !t31898_md
                throw(Match_failure("thecops.ml", 423, 14))
            end
            t31893_m = t31897_m
            t31894_md = true
        end
    end
    if !t31894_md
        l31900_f = nothing
        l31901_a = nothing
        if ((t31892_a) isa _C33)
            l31900_f = getfield((t31892_a), :f1)
            l31901_a = getfield((t31892_a), :f2)
            t31902_ar = ((t31890_g))(t31891_a)
            t31903_c = ml_list_map(t31902_ar, l31901_a)
            t31893_m = _C33(l31900_f, t31903_c)
            t31894_md = true
        end
    end
    if !t31894_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t31893_m
end
function t31890_g(t31904_a)
    @nospecialize t31904_a
    return (t31905_a) -> begin
    @nospecialize t31905_a
        return t31890_g(t31904_a, t31905_a)
end
end
function t31906_g(t31907_a, t31908_a)
    @nospecialize t31907_a
    @nospecialize t31908_a
    l31910_sub = t31907_a
    l31909_suba = getfield((getfield((t31907_a), 1)), 1)
    t31911_disc = t31655_g(l31910_sub)
    return t31890_g(l31909_suba, t31908_a)
end
function t31906_g(t31912_a)
    @nospecialize t31912_a
    return (t31913_a) -> begin
    @nospecialize t31913_a
        return t31906_g(t31912_a, t31913_a)
end
end
function t31914_g(t31915_a, t31916_a)
    @nospecialize t31915_a
    @nospecialize t31916_a
    l31918_sub = t31915_a
    l31917_suba = getfield((getfield((t31915_a), 1)), 1)
    l31919_p = getfield((t31916_a), 1)
    l31920_l = getfield((t31916_a), 2)
    t31921_disc = t31655_g(l31918_sub)
    t31922_ar = ((t31890_g))(l31917_suba)
    t31923_tp = ml_list_map(t31922_ar, l31920_l)
    return (l31919_p, t31923_tp)
end
function t31914_g(t31924_a)
    @nospecialize t31924_a
    return (t31925_a) -> begin
    @nospecialize t31925_a
        return t31914_g(t31924_a, t31925_a)
end
end
function t31926_g(t31927_a, t31928_a)
    @nospecialize t31927_a
    @nospecialize t31928_a
    t31929_m = nothing
    t31930_md = false
    if !t31930_md
        l31931_x = nothing
        if ((t31928_a) isa _C32)
            l31931_x = getfield((t31928_a), :f1)
            t31932_scrut = ml_array_get(t31927_a, l31931_x)
            t31933_m = nothing
            t31934_md = false
            if !t31934_md
                l31935_t = nothing
                if ((t31932_scrut) isa Some)
                    l31935_t = getfield((t31932_scrut), :value)
                    t31933_m = t31926_g(t31927_a, l31935_t)
                    t31934_md = true
                end
            end
            if !t31934_md
                if ((t31932_scrut) === nothing)
                    t31933_m = false
                    t31934_md = true
                end
            end
            if !t31934_md
                throw(Match_failure("thecops.ml", 433, 14))
            end
            t31929_m = t31933_m
            t31930_md = true
        end
    end
    if !t31930_md
        l31936_f = nothing
        l31937_a = nothing
        if ((t31928_a) isa _C33)
            l31936_f = getfield((t31928_a), :f1)
            l31937_a = getfield((t31928_a), :f2)
            t31938_ar = ((t31926_g))(t31927_a)
            t31929_m = ml_list_for_all(t31938_ar, l31937_a)
            t31930_md = true
        end
    end
    if !t31930_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t31929_m
end
function t31926_g(t31939_a)
    @nospecialize t31939_a
    return (t31940_a) -> begin
    @nospecialize t31940_a
        return t31926_g(t31939_a, t31940_a)
end
end
function t31941_g(t31942_a, t31943_a)
    @nospecialize t31942_a
    @nospecialize t31943_a
    l31945_sub = t31942_a
    l31944_suba = getfield((getfield((t31942_a), 1)), 1)
    l31946_p = getfield((t31943_a), 1)
    l31947_l = getfield((t31943_a), 2)
    t31948_disc = t31655_g(l31945_sub)
    t31949_ar = ((t31926_g))(l31944_suba)
    return ml_list_for_all(t31949_ar, l31947_l)
end
function t31941_g(t31950_a)
    @nospecialize t31950_a
    return (t31951_a) -> begin
    @nospecialize t31951_a
        return t31941_g(t31950_a, t31951_a)
end
end
# source thecops.ml:441:850671
# source thecops.ml:463:851453
function t31952_g(t31953_a, t31954_a, t31955_a)
    @nospecialize t31953_a
    @nospecialize t31954_a
    @nospecialize t31955_a
    l31956_sub = getfield((t31953_a), 1)
    l31957_off = getfield((t31953_a), 2)
    return t31858_g(l31956_sub, t31954_a, t31955_a)
end
function t31952_g(t31958_a)
    @nospecialize t31958_a
    return (t31959_a) -> begin
    @nospecialize t31959_a
        return (t31960_a) -> begin
    @nospecialize t31960_a
        return t31952_g(t31958_a, t31959_a, t31960_a)
end
end
end
function t31961_g(t31962_a, t31963_a, t31964_a)
    @nospecialize t31962_a
    @nospecialize t31963_a
    @nospecialize t31964_a
    l31965_sub = getfield((t31962_a), 1)
    l31966_off = getfield((t31962_a), 2)
    t31967_tryr = nothing
    try
        t31969_tp = t31743_g(l31965_sub, t31963_a, t31964_a)
        t31970_c = (t31969_tp, l31966_off)
        t31967_tryr = Some(t31970_c)
    catch t31971_exn
        if !(t31971_exn isa MLException); rethrow(); end
        t31968_tryd = false
        if !t31968_tryd
            if ((t31971_exn) isa _E160)
                t31967_tryr = nothing
                t31968_tryd = true
            end
        end
        if !t31968_tryd; rethrow(); end
    end
    return t31967_tryr
end
function t31961_g(t31972_a)
    @nospecialize t31972_a
    return (t31973_a) -> begin
    @nospecialize t31973_a
        return (t31974_a) -> begin
    @nospecialize t31974_a
        return t31961_g(t31972_a, t31973_a, t31974_a)
end
end
end
function t31975_g(t31976_a, t31977_a, t31978_a, t31979_a, t31980_a)
    @nospecialize t31976_a
    @nospecialize t31977_a
    @nospecialize t31978_a
    @nospecialize t31979_a
    @nospecialize t31980_a
    t31981_ar = ((t31430_g))(t31976_a)
    t31982_tp = ml_list_map(t31981_ar, t31980_a)
    t31983_tp = t31802_g(t31976_a, t31979_a, t31977_a, t31978_a)
    return (t31983_tp, t31982_tp)
end
function t31975_g(t31984_a)
    @nospecialize t31984_a
    return (t31985_a) -> begin
    @nospecialize t31985_a
        return (t31986_a) -> begin
    @nospecialize t31986_a
        return (t31987_a) -> begin
    @nospecialize t31987_a
        return (t31988_a) -> begin
    @nospecialize t31988_a
        return t31975_g(t31984_a, t31985_a, t31986_a, t31987_a, t31988_a)
end
end
end
end
end
function t31989_g(t31990_a, t31991_a, t31992_a)
    @nospecialize t31990_a
    @nospecialize t31991_a
    @nospecialize t31992_a
    l31993_s = getfield((t31990_a), 1)
    l31994_off = getfield((t31990_a), 2)
    l31995_args2 = getfield((t31992_a), 1)
    l31996_rest = getfield((t31992_a), 2)
    l31997_vars = getfield((t31992_a), 3)
    t31998_tryr = nothing
    try
        t32000_ifr = nothing
        if (ml_eq(l31997_vars, 0))
            t32001_tp = t31735_g(l31993_s, t31991_a, l31995_args2)
            t32002_tp = (t32001_tp, l31994_off)
            t32000_ifr = (t32002_tp, l31996_rest)
        else
            t32003_lv = t31975_g(l31994_off, t31991_a, l31995_args2, l31993_s, l31996_rest)
            l32004_s = getfield((t32003_lv), 1)
            l32005_rest = getfield((t32003_lv), 2)
            t32006_tp = ml_iadd(l31994_off, l31997_vars)
            t32007_tp = (l32004_s, t32006_tp)
            t32000_ifr = (t32007_tp, l32005_rest)
        end
        t32008_c = t32000_ifr
        t31998_tryr = Some(t32008_c)
    catch t32009_exn
        if !(t32009_exn isa MLException); rethrow(); end
        t31999_tryd = false
        if !t31999_tryd
            if ((t32009_exn) isa _E160)
                t31998_tryr = nothing
                t31999_tryd = true
            end
        end
        if !t31999_tryd; rethrow(); end
    end
    return t31998_tryr
end
function t31989_g(t32010_a)
    @nospecialize t32010_a
    return (t32011_a) -> begin
    @nospecialize t32011_a
        return (t32012_a) -> begin
    @nospecialize t32012_a
        return t31989_g(t32010_a, t32011_a, t32012_a)
end
end
end
const t32013_g = let
    _R164(true, true, true, 7, true, true, true)
end
function t32014_g(t32015_a, t32016_a)
    @nospecialize t32015_a
    @nospecialize t32016_a
    t32017_scrut = ((t32015_a))(t32016_a)
    t32018_m = nothing
    t32019_md = false
    if !t32019_md
        l32020_x = nothing
        if ((t32017_scrut) isa Some)
            l32020_x = getfield((t32017_scrut), :value)
            t32018_m = l32020_x
            t32019_md = true
        end
    end
    if !t32019_md
        if ((t32017_scrut) === nothing)
            t32021_ar = ml_iadd(t32016_a, 1)
            t32018_m = t32014_g(t32015_a, t32021_ar)
            t32019_md = true
        end
    end
    if !t32019_md
        throw(Match_failure("thecops.ml", 487, 21))
    end
    return t32018_m
end
function t32014_g(t32022_a)
    @nospecialize t32022_a
    return (t32023_a) -> begin
    @nospecialize t32023_a
        return t32014_g(t32022_a, t32023_a)
end
end
function t32024_g(t32025_a, t32026_a, t32027_a)
    @nospecialize t32025_a
    @nospecialize t32026_a
    @nospecialize t32027_a
    t32028_ifr = nothing
    if (ml_gt(t32027_a, t32025_a))
        t32028_ifr = nothing
    else
        t32029_scrut = ((t32026_a))(t32027_a)
        t32030_m = nothing
        t32031_md = false
        if !t32031_md
            if ((t32029_scrut) === nothing)
                t32032_ar = ml_iadd(t32027_a, 1)
                t32030_m = t32024_g(t32025_a, t32026_a, t32032_ar)
                t32031_md = true
            end
        end
        if !t32031_md
            l32033_s = t32029_scrut
            t32030_m = l32033_s
            t32031_md = true
        end
        if !t32031_md
            throw(Match_failure("thecops.ml", 490, 7))
        end
        t32028_ifr = t32030_m
    end
    return t32028_ifr
end
function t32024_g(t32034_a)
    @nospecialize t32034_a
    return (t32035_a) -> begin
    @nospecialize t32035_a
        return (t32036_a) -> begin
    @nospecialize t32036_a
        return t32024_g(t32034_a, t32035_a, t32036_a)
end
end
end
function t32037_g(t32038_a, t32039_a)
    @nospecialize t32038_a
    @nospecialize t32039_a
    t32040_bl = getfield((t32038_a), :f1)
    t32041_br = true
    if !(t32040_bl)
        t32042_bl = getfield((t32038_a), :f2)
        t32043_br = true
        if !(t32042_bl)
            t32043_br = getfield((t32038_a), :f3)
        end
        t32041_br = t32043_br
    end
    t32044_ifr = nothing
    if (t32041_br)
        t32045_ar = ((t32039_a))(t32038_a)
        t32046_scrut = t32024_g(getfield((t32038_a), :f4), t32045_ar, 0)
        t32047_m = nothing
        t32048_md = false
        if !t32048_md
            if ((t32046_scrut) === nothing)
                t32049_ar = ((t32039_a))(_R164(false, false, false, getfield((t32038_a), :f4), getfield((t32038_a), :f5), getfield((t32038_a), :f6), getfield((t32038_a), :f7)))
                t32047_m = t32014_g(t32049_ar, 0)
                t32048_md = true
            end
        end
        if !t32048_md
            l32050_prf = nothing
            if ((t32046_scrut) isa Some)
                l32050_prf = getfield((t32046_scrut), :value)
                t32047_m = l32050_prf
                t32048_md = true
            end
        end
        if !t32048_md
            throw(Match_failure("thecops.ml", 494, 4))
        end
        t32044_ifr = t32047_m
    else
        t32051_ar = ((t32039_a))(t32038_a)
        t32044_ifr = t32014_g(t32051_ar, 0)
    end
    return t32044_ifr
end
function t32037_g(t32052_a)
    @nospecialize t32052_a
    return (t32053_a) -> begin
    @nospecialize t32053_a
        return t32037_g(t32052_a, t32053_a)
end
end
# source thecops.ml:506:852485
const t32054_g = let
    t32055_ar = ((t8871_g))(t14044_g)
    t32056_ar = ((t11330_g))(NIL)
    t32057_ar = t5809_g("x:A = y")
    t32058_ar = t13728_g(t32057_ar)
    t32059_ar = t11320_g(NIL)
    t32060_ar = (((t8548_g))(t32059_ar))(t32058_ar)
    t32061_ar = (((t8548_g))(t32060_ar))(t32056_ar)
    t32062_tp = (((t8548_g))(t32061_ar))(t32055_ar)
    t32063_tp = t5809_g("(x:A = x) /\\ (~(x = y) \\/ y = x) /\\\n     (~(x:A = y) \\/ ~(x = z) \\/ (y = z))")
    t32064_ar = (t32063_tp, t32062_tp)
    l32065_eq_thms = t301_g(t6609_g, t9927_g, t32064_ar)
    t32066_ar = t5809_g("(a ==> b) <=> ~a \\/ b")
    t32067_ar = ((t14044_g))(t32066_ar)
    l32068_imp_elim_CONV = ((t10225_g))(t32067_ar)
    t32069_ar = t5809_g("(a <=> b) ==> b \\/ ~a")
    t32070_ar = ((t14044_g))(t32069_ar)
    l32071_eq_elim_RULE = t8160_g(t32070_ar)
    t32072_ar = t325_g(l32065_eq_thms)
    t32073_ar = concl(t32072_ar)
    t32074_ar = rator(t32073_ar)
    l32075_veq_tm = rator(t32074_ar)
    l32082_create_equivalence_axioms = (t32076_a) -> begin
    @nospecialize t32076_a
        l32077_eq = getfield((t32076_a), 1)
        t32078_ar = type_of(l32077_eq)
        t32079_ar = type_of(l32075_veq_tm)
        l32080_tyins = t1961_g(t32079_ar, t32078_ar, NIL)
        t32081_ar = ((ml_curried(INST_TYPE, 2)))(l32080_tyins)
    return (((t339_g))(t32081_ar))(l32065_eq_thms)
end
    t32083_cell = MLRef(nothing)
    t32083_cell[] = (t32084_a) -> begin
    @nospecialize t32084_a
        return (t32085_a) -> begin
    @nospecialize t32085_a
            t32086_lv = ((t1829_g))(t32084_a)
            l32087_fn = getfield((t32086_lv), 1)
            l32088_args = getfield((t32086_lv), 2)
            t32089_ifr = nothing
            if (ml_eq(l32088_args, NIL))
                t32089_ifr = t32085_a
            else
                t32090_tp = ((t632_g))(l32088_args)
                t32091_ar = (l32087_fn, t32090_tp)
                t32092_ar = t777_g(t32091_ar, t32085_a)
                t32089_ifr = t450_g(t32083_cell[], l32088_args, t32092_ar)
            end
    return t32089_ifr
end
end
    t32093_cell = MLRef(nothing)
    t32093_cell[] = (t32094_a) -> begin
    @nospecialize t32094_a
        return (t32095_a) -> begin
    @nospecialize t32095_a
            l32098_acc = t32095_a
            l32096_preds = getfield((t32095_a), 1)
            l32097_funs = getfield((t32095_a), 2)
            t32099_tryr = nothing
            try
                t32101_ar = ((t2145_g))(t32094_a)
                t32102_ar = ml_snd(t32101_ar)
                t32099_tryr = (((t32093_cell[]))(t32102_ar))(l32098_acc)
            catch t32103_exn
                if !(t32103_exn isa MLException); rethrow(); end
                t32100_tryd = false
                if !t32100_tryd
                    if ((t32103_exn) isa HolError)
                        t32104_tryr = nothing
                        try
                            t32106_ar = ((t2148_g))(t32094_a)
                            t32107_ar = ml_snd(t32106_ar)
                            t32104_tryr = (((t32093_cell[]))(t32107_ar))(l32098_acc)
                        catch t32108_exn
                            if !(t32108_exn isa MLException); rethrow(); end
                            t32105_tryd = false
                            if !t32105_tryd
                                if ((t32108_exn) isa HolError)
                                    t32109_tryr = nothing
                                    try
                                        t32111_lv = ((t2140_g))(t32094_a)
                                        l32112_l = getfield((t32111_lv), 1)
                                        l32113_r = getfield((t32111_lv), 2)
                                        t32114_ar = (((t32093_cell[]))(l32113_r))(l32098_acc)
                                        t32109_tryr = (((t32093_cell[]))(l32112_l))(t32114_ar)
                                    catch t32115_exn
                                        if !(t32115_exn isa MLException); rethrow(); end
                                        t32110_tryd = false
                                        if !t32110_tryd
                                            if ((t32115_exn) isa HolError)
                                                t32116_tryr = nothing
                                                try
                                                    t32118_lv = ((t2151_g))(t32094_a)
                                                    l32119_l = getfield((t32118_lv), 1)
                                                    l32120_r = getfield((t32118_lv), 2)
                                                    t32121_ar = (((t32093_cell[]))(l32120_r))(l32098_acc)
                                                    t32116_tryr = (((t32093_cell[]))(l32119_l))(t32121_ar)
                                                catch t32122_exn
                                                    if !(t32122_exn isa MLException); rethrow(); end
                                                    t32117_tryd = false
                                                    if !t32117_tryd
                                                        if ((t32122_exn) isa HolError)
                                                            t32123_tryr = nothing
                                                            try
                                                                t32125_lv = ((t2143_g))(t32094_a)
                                                                l32126_l = getfield((t32125_lv), 1)
                                                                l32127_r = getfield((t32125_lv), 2)
                                                                t32128_ar = (((t32093_cell[]))(l32127_r))(l32098_acc)
                                                                t32123_tryr = (((t32093_cell[]))(l32126_l))(t32128_ar)
                                                            catch t32129_exn
                                                                if !(t32129_exn isa MLException); rethrow(); end
                                                                t32124_tryd = false
                                                                if !t32124_tryd
                                                                    if ((t32129_exn) isa HolError)
                                                                        t32130_tryr = nothing
                                                                        try
                                                                            t32132_ar = t2161_g(t32094_a)
                                                                            t32130_tryr = (((t32093_cell[]))(t32132_ar))(l32098_acc)
                                                                        catch t32133_exn
                                                                            if !(t32133_exn isa MLException); rethrow(); end
                                                                            t32131_tryd = false
                                                                            if !t32131_tryd
                                                                                if ((t32133_exn) isa HolError)
                                                                                    t32134_tryr = nothing
                                                                                    try
                                                                                        t32136_lv = dest_eq(t32094_a)
                                                                                        l32137_l = getfield((t32136_lv), 1)
                                                                                        l32138_r = getfield((t32136_lv), 2)
                                                                                        t32139_ar = type_of(l32137_l)
                                                                                        t32140_ifr = nothing
                                                                                        if (ml_eq(t32139_ar, bool_ty))
                                                                                            t32141_ar = (((t32093_cell[]))(l32137_l))(l32098_acc)
                                                                                            t32140_ifr = (((t32093_cell[]))(l32138_r))(t32141_ar)
                                                                                        else
                                                                                            t32140_ifr = ml_failwith("atomic equality")
                                                                                        end
                                                                                        t32134_tryr = t32140_ifr
                                                                                    catch t32142_exn
                                                                                        if !(t32142_exn isa MLException); rethrow(); end
                                                                                        t32135_tryd = false
                                                                                        if !t32135_tryd
                                                                                            if ((t32142_exn) isa HolError)
                                                                                                t32143_lv = ((t1829_g))(t32094_a)
                                                                                                l32144_pred = getfield((t32143_lv), 1)
                                                                                                l32145_args = getfield((t32143_lv), 2)
                                                                                                t32146_ifr = nothing
                                                                                                if (ml_eq(l32145_args, NIL))
                                                                                                    t32146_ifr = l32098_acc
                                                                                                else
                                                                                                    t32147_tp = t450_g(t32083_cell[], l32145_args, l32097_funs)
                                                                                                    t32148_tp = ((t632_g))(l32145_args)
                                                                                                    t32149_ar = (l32144_pred, t32148_tp)
                                                                                                    t32150_tp = t777_g(t32149_ar, l32096_preds)
                                                                                                    t32146_ifr = (t32150_tp, t32147_tp)
                                                                                                end
                                                                                                t32134_tryr = t32146_ifr
                                                                                                t32135_tryd = true
                                                                                            end
                                                                                        end
                                                                                        if !t32135_tryd; rethrow(); end
                                                                                    end
                                                                                    t32130_tryr = t32134_tryr
                                                                                    t32131_tryd = true
                                                                                end
                                                                            end
                                                                            if !t32131_tryd; rethrow(); end
                                                                        end
                                                                        t32123_tryr = t32130_tryr
                                                                        t32124_tryd = true
                                                                    end
                                                                end
                                                                if !t32124_tryd; rethrow(); end
                                                            end
                                                            t32116_tryr = t32123_tryr
                                                            t32117_tryd = true
                                                        end
                                                    end
                                                    if !t32117_tryd; rethrow(); end
                                                end
                                                t32109_tryr = t32116_tryr
                                                t32110_tryd = true
                                            end
                                        end
                                        if !t32110_tryd; rethrow(); end
                                    end
                                    t32104_tryr = t32109_tryr
                                    t32105_tryd = true
                                end
                            end
                            if !t32105_tryd; rethrow(); end
                        end
                        t32099_tryr = t32104_tryr
                        t32100_tryd = true
                    end
                end
                if !t32100_tryd; rethrow(); end
            end
    return t32099_tryr
end
end
    l32184_create_congruence_axiom = (t32151_a) -> begin
    @nospecialize t32151_a
        return (t32152_a) -> begin
    @nospecialize t32152_a
            l32153_tm = getfield((t32152_a), 1)
            l32154_len = getfield((t32152_a), 2)
            t32155_ar = type_of(l32153_tm)
            t32164_lv = t522_g((t32156_a) -> begin
    @nospecialize t32156_a
                t32157_lv = dest_type(t32156_a)
                l32158_op = getfield((t32157_lv), 1)
                l32159_l = getfield((t32157_lv), 2)
                t32160_ifr = nothing
                if (ml_eq(l32158_op, "fun"))
                    t32161_ar = t332_g(l32159_l)
                    t32162_tp = t325_g(t32161_ar)
                    t32163_tp = t325_g(l32159_l)
                    t32160_ifr = (t32163_tp, t32162_tp)
                else
                    t32160_ifr = t266_g(nothing)
                end
    return t32160_ifr
end, t32155_ar)
            l32165_atys = getfield((t32164_lv), 1)
            l32166_rty = getfield((t32164_lv), 2)
            t32167_ar = t724_g(l32154_len, l32165_atys)
            l32168_ctys = ml_fst(t32167_ar)
            l32169_largs = ((((t2373_g))("x"))(PCons(l32153_tm, NIL)))(l32168_ctys)
            l32170_rargs = ((((t2373_g))("y"))(PCons(l32153_tm, NIL)))(l32168_ctys)
            t32171_ar = REFL(l32153_tm)
            t32172_ar = t842_g(l32169_largs, l32170_rargs)
            t32173_ar = (((t301_g))(ASSUME))(mk_eq)
            t32174_ar = (((t339_g))(t32173_ar))(t32172_ar)
            t32175_ar = ((t268_g))(MK_COMB)
            t32176_ar = ((t289_g))(t32175_ar)
            l32177_th1 = t463_g(t32176_ar, t32174_ar, t32171_ar)
            t32178_ifr = nothing
            if (t32151_a)
                t32178_ifr = ((l32071_eq_elim_RULE))(l32177_th1)
            else
                t32178_ifr = l32177_th1
            end
            l32179_th2 = t32178_ifr
            t32180_ar = hyp(l32179_th2)
    return t450_g((t32181_a) -> begin
    @nospecialize t32181_a
                return (t32182_a) -> begin
    @nospecialize t32182_a
                    t32183_ar = (((t6650_g))(t32181_a))(t32182_a)
    return t6333_g(l32068_imp_elim_CONV, t32183_ar)
end
end, t32180_ar, l32179_th2)
end
end
    (t32185_a) -> begin
    @nospecialize t32185_a
        t32186_lv = t450_g(t32093_cell[], t32185_a, (NIL, NIL))
        l32187_preds = getfield((t32186_lv), 1)
        l32188_funs = getfield((t32186_lv), 2)
        t32195_lv = t653_g((t32189_a) -> begin
    @nospecialize t32189_a
            l32190_t = getfield((t32189_a), 1)
            t32191_bl = is_const(l32190_t)
            t32192_br = false
            if t32191_bl
                t32193_ar = dest_const(l32190_t)
                t32194_ar = ml_fst(t32193_ar)
                t32192_br = ml_eq(t32194_ar, "=")
            end
    return t32192_br
end, l32187_preds)
        l32196_eqs0 = getfield((t32195_lv), 1)
        l32197_noneqs = getfield((t32195_lv), 2)
        t32198_ifr = nothing
        if (ml_eq(l32196_eqs0, NIL))
            t32198_ifr = NIL
        else
            t32199_ar = ((l32184_create_congruence_axiom))(true)
            l32200_pcongs = (((t339_g))(t32199_ar))(l32197_noneqs)
            t32201_ar = ((l32184_create_congruence_axiom))(false)
            l32202_fcongs = (((t339_g))(t32201_ar))(l32188_funs)
            t32203_ar = ml_append_list(l32200_pcongs, l32202_fcongs)
            t32204_ar = (((t339_g))(concl))(t32203_ar)
            t32205_lv = t450_g(t32093_cell[], t32204_ar, (NIL, NIL))
            l32206_preds1 = getfield((t32205_lv), 1)
            l32213_eqs1 = t640_g((t32207_a) -> begin
    @nospecialize t32207_a
                l32208_t = getfield((t32207_a), 1)
                t32209_bl = is_const(l32208_t)
                t32210_br = false
                if t32209_bl
                    t32211_ar = dest_const(l32208_t)
                    t32212_ar = ml_fst(t32211_ar)
                    t32210_br = ml_eq(t32212_ar, "=")
                end
    return t32210_br
end, l32206_preds1)
            l32214_eqs = t783_g(l32196_eqs0, l32213_eqs1)
            t32215_ar = ((t1586_g))(ml_curried(equals_thm, 2))
            t32216_ar = (((t301_g))(t32215_ar))(l32082_create_equivalence_axioms)
            l32217_equivs = t450_g(t32216_ar, l32214_eqs, NIL)
            t32218_ar = ml_append_list(l32200_pcongs, l32202_fcongs)
            t32198_ifr = ml_append_list(l32217_equivs, t32218_ar)
        end
    return t32198_ifr
end
end
function t32219_g(t32220_a)
    @nospecialize t32220_a
    t32221_scrut = t32220_a
    t32222_m = nothing
    t32223_md = false
    if !t32223_md
        if ((t32221_scrut) === true)
            t32222_m = t32054_g
            t32223_md = true
        end
    end
    if !t32223_md
        if ((t32221_scrut) === false)
            t32222_m = t16837_g
            t32223_md = true
        end
    end
    if !t32223_md
        throw(Match_failure("thecops.ml", 574, 24))
    end
    return t32222_m
end
# source thecops.ml:584:855966
function t32224_g(t32225_a)
    @nospecialize t32225_a
    t32226_ar = t9571_g(t9249_g)
    t32227_ar = ((t8574_g))(t32226_ar)
    t32228_ar = (((t5919_g))(t15053_g))(t15063_g)
    t32229_ar = ((t6333_g))(t32228_ar)
    t32230_ar = ((t8749_g))(t32229_ar)
    t32231_ar = ((t13798_g))(t8694_g)
    t32232_ar = (((t8551_g))(t9225_g))(t9020_g)
    t32233_ar = ((t8574_g))(t32232_ar)
    t32234_ar = ((t6264_g))(t5839_g)
    t32235_ar = (((t5919_g))(t14375_g))(t32234_ar)
    t32236_ar = (((t5919_g))(t32235_ar))(t15372_g)
    t32237_ar = (((t5919_g))(t32236_ar))(t15564_g)
    t32238_ar = (((t5919_g))(t32237_ar))(t17335_g)
    t32239_ar = ((t8871_g))(t32238_ar)
    t32245_ar = ((t296_g))((t32240_a) -> begin
    @nospecialize t32240_a
        l32241_asl = getfield((t32240_a), 1)
        l32242_w = getfield((t32240_a), 2)
        t32243_ar = frees(l32242_w)
    return t8592_g((t32244_a) -> begin
    @nospecialize t32244_a
    return ((t9106_g))((t32244_a, t32244_a))
end, t32243_ar)
end)
    t32246_ar = (((t301_g))(t9082_g))(concl)
    t32247_ar = (((t301_g))(t32246_ar))(ml_snd)
    t32248_ar = ((t8592_g))(t32247_ar)
    t32249_ar = (((t301_g))(t32248_ar))(ml_fst)
    t32250_ar = ((t296_g))(t32249_ar)
    t32251_ar = t30981_g("copconcl")
    t32252_ar = (((t8551_g))(t32251_ar))(t31024_g)
    t32253_ar = (((t339_g))(t6921_g))(t32225_a)
    t32254_ar = ((t17187_g))(t32253_ar)
    t32255_ar = ((t8681_g))("copconcl")
    t32256_ar = ((t13798_g))(t32255_ar)
    t32257_ar = (((t8548_g))(t32256_ar))(t32254_ar)
    t32258_ar = (((t8548_g))(t32257_ar))(t32252_ar)
    t32259_ar = (((t8548_g))(t32258_ar))(t32250_ar)
    t32260_ar = (((t8548_g))(t32259_ar))(t15265_g)
    t32261_ar = (((t8548_g))(t32260_ar))(t32245_ar)
    t32262_ar = (((t8548_g))(t32261_ar))(t32239_ar)
    t32263_ar = (((t8548_g))(t32262_ar))(t32233_ar)
    t32264_ar = (((t8548_g))(t32263_ar))(t32231_ar)
    t32265_ar = (((t8548_g))(t32264_ar))(t32230_ar)
    t32266_ar = (((t8548_g))(t32265_ar))(t32227_ar)
    return (((t8548_g))(t32266_ar))(t15565_g)
end
# source thecops.ml:615:857052
# source thecops.ml:629:857417
function t32267_g(t32268_a, t32269_a, t32270_a)
    @nospecialize t32268_a
    @nospecialize t32269_a
    @nospecialize t32270_a
    t32271_ifr = nothing
    if (t32268_a)
        t32271_ifr = t31179_g(t32269_a, t32270_a)
    else
        t32271_ifr = t31038_g(t32269_a, t32270_a)
    end
    return t32271_ifr
end
function t32267_g(t32272_a)
    @nospecialize t32272_a
    return (t32273_a) -> begin
    @nospecialize t32273_a
        return (t32274_a) -> begin
    @nospecialize t32274_a
        return t32267_g(t32272_a, t32273_a, t32274_a)
end
end
end
function t32275_g(t32277_a, t32278_a, t32279_a, t32280_a)
    @nospecialize t32277_a
    @nospecialize t32278_a
    @nospecialize t32279_a
    @nospecialize t32280_a
    l32281_path = getfield((t32279_a), 1)
    l32282_lem = getfield((t32279_a), 2)
    l32283_lim = getfield((t32279_a), 3)
    t32284_ifr = nothing
    if (ml_deref(t17462_g))
        t32285_ar = ml_fst(t32278_a)
        t32286_ar = t31914_g(t32285_ar, t32280_a)
        t32287_fa = ((t31386_g))(t32286_ar)
        t32284_ifr = ml_format_printf_tokens(((:lit, "Lit: "), (:str, 0, -1), (:char, UInt8(10)), (:flush,)), (t32287_fa,))
    end
    t32288_disc = t32284_ifr
    t32289_ifr = nothing
    if (ml_deref(t17462_g))
        t32290_ar = ml_fst(t32278_a)
        t32291_ar = ((t31914_g))(t32290_ar)
        t32292_ar = ml_list_map(t32291_ar, l32281_path)
        t32293_fa = ((t31387_g))(t32292_ar)
        t32289_ifr = ml_format_printf_tokens(((:lit, "Path: "), (:str, 0, -1), (:char, UInt8(10)), (:flush,)), (t32293_fa,))
    end
    t32294_disc = t32289_ifr
    t32295_ifr = nothing
    if (ml_deref(t17462_g))
        t32296_ar = ml_fst(t32278_a)
        t32297_ar = ((t31914_g))(t32296_ar)
        t32298_ar = ml_list_map(t32297_ar, l32282_lem)
        t32299_fa = ((t31387_g))(t32298_ar)
        t32295_ifr = ml_format_printf_tokens(((:lit, "Lemmas: "), (:str, 0, -1), (:char, UInt8(10)), (:flush,)), (t32299_fa,))
    end
    t32300_disc = t32295_ifr
    l32301_neglit = t31203_g(t32280_a)
    t32302_ifr = nothing
    if (getfield((t32277_a), :f5))
        t32303_ar = (((t31952_g))(t32278_a))(t32280_a)
        t32304_ifr = nothing
        if (ml_list_exists(t32303_ar, l32282_lem))
            t32305_ifr = nothing
            if (ml_deref(t17462_g))
                t32305_ifr = ml_format_printf_tokens(((:lit, "lemma\n"), (:flush,)), ())
            end
            t32306_disc = t32305_ifr
            t32304_ifr = t31029_g((t32278_a, l32282_lem, _Cs166), t31027_g)
        else
            t32304_ifr = t31027_g
        end
        t32302_ifr = t32304_ifr
    else
        t32310_ar = ((t31079_g))((t32307_a) -> begin
    @nospecialize t32307_a
            t32308_ifr = nothing
            if (ml_deref(t17462_g))
                t32308_ifr = ml_format_printf_tokens(((:lit, "lemma\n"), (:flush,)), ())
            end
            t32309_disc = t32308_ifr
    return (t32278_a, PCons(t32280_a, l32282_lem), _Cs166)
end)
        t32311_ar = (((t31952_g))(t32278_a))(t32280_a)
        t32312_ar = ((t31116_g))(t32311_ar)
        t32313_ar = t31050_g(l32282_lem)
        t32314_ar = t320_g(t32313_ar, t32312_ar)
        t32302_ifr = t320_g(t32314_ar, t32310_ar)
    end
    l32315_lemmas = t32302_ifr
    t32316_ar = t31050_g(l32281_path)
    l32328_reductions = (((t31125_g))((t32317_a) -> begin
    @nospecialize t32317_a
        t32318_ifr = nothing
        if (ml_deref(t17462_g))
            t32319_ar = ml_fst(t32278_a)
            t32320_ar = t31914_g(t32319_ar, t32280_a)
            t32321_fa = ((t31386_g))(t32320_ar)
            t32322_fa = ((t31386_g))(t32317_a)
            t32318_ifr = ml_format_printf_tokens(((:lit, "Reduction try "), (:str, 0, -1), (:lit, " (for lit "), (:str, 0, -1), (:lit, ", lim "), (:int, :d, 0, -1), (:lit, ")\n"), (:flush,)), (t32322_fa, t32321_fa, l32283_lim))
        end
        t32323_disc = t32318_ifr
        t32327_ar = t31961_g(t32278_a, l32301_neglit, t32317_a)
    return t17484_g(t32327_ar, (t32324_a) -> begin
    @nospecialize t32324_a
            t32325_ifr = nothing
            if (ml_deref(t17462_g))
                t32325_ifr = ml_format_printf_tokens(((:lit, "Reduction works\n"), (:flush,)), ())
            end
            t32326_disc = t32325_ifr
    return Some((t32324_a, PCons(t32280_a, l32282_lem), _Cs168))
end)
end))(t32316_ar)
    t32349_ar = ((t31148_g))((t32329_a) -> begin
    @nospecialize t32329_a
        l32332_contra = t32329_a
        l32330_vars = getfield((t32329_a), 3)
        l32331_hsh = getfield((t32329_a), 4)
        t32333_bl = ml_lt(l32283_lim, 0)
        t32334_br = false
        if t32333_bl
            t32334_br = ml_gt(l32330_vars, 0)
        end
        t32335_ifr = nothing
        if (t32334_br)
            t32335_ifr = t31027_g
        else
            t32336_ar = ml_snd(t32280_a)
            t32337_scrut = t31989_g(t32278_a, t32336_ar, l32332_contra)
            t32338_m = nothing
            t32339_md = false
            if !t32339_md
                l32340_sub1 = nothing
                l32341_cla1 = nothing
                if ((t32337_scrut) isa Some)
                    l32340_sub1 = getfield((getfield((t32337_scrut), :value)), 1)
                    l32341_cla1 = getfield((getfield((t32337_scrut), :value)), 2)
                    t32345_ar = ((t31079_g))((t32342_a) -> begin
    @nospecialize t32342_a
                        l32343_sub2 = getfield((t32342_a), 1)
                        l32344_prfs = getfield((t32342_a), 2)
    return (l32343_sub2, PCons(t32280_a, l32282_lem), _C169(l32331_hsh, l32344_prfs))
end)
                    t32346_tp = ml_isub(l32283_lim, 1)
                    t32347_ar = (PCons(t32280_a, l32281_path), l32282_lem, t32346_tp)
                    t32348_ar = t32276_g(t32277_a, l32340_sub1, t32347_ar, (l32341_cla1, l32331_hsh))
                    t32338_m = t320_g(t32348_ar, t32345_ar)
                    t32339_md = true
                end
            end
            if !t32339_md
                if ((t32337_scrut) === nothing)
                    t32338_m = t31027_g
                    t32339_md = true
                end
            end
            if !t32339_md
                throw(Match_failure("thecops.ml", 670, 11))
            end
            t32335_ifr = t32338_m
        end
    return t32335_ifr
end)
    t32350_ar = t31410_g(l32301_neglit)
    t32351_ar = t320_g(t32350_ar, t31050_g)
    l32352_extensions = t320_g(t32351_ar, t32349_ar)
    t32353_ar = t32267_g(getfield((t32277_a), :f3), l32352_extensions, t31027_g)
    t32354_ar = t32267_g(getfield((t32277_a), :f2), l32328_reductions, t32353_ar)
    return t32267_g(getfield((t32277_a), :f1), l32315_lemmas, t32354_ar)
end
function t32275_g(t32355_a)
    @nospecialize t32355_a
    return (t32356_a) -> begin
    @nospecialize t32356_a
        return (t32357_a) -> begin
    @nospecialize t32357_a
        return (t32358_a) -> begin
    @nospecialize t32358_a
        return t32275_g(t32355_a, t32356_a, t32357_a, t32358_a)
end
end
end
end
function t32276_g(t32359_a, t32360_a, t32361_a, t32362_a)
    @nospecialize t32359_a
    @nospecialize t32360_a
    @nospecialize t32361_a
    @nospecialize t32362_a
    l32363_path = getfield((t32361_a), 1)
    l32364_lem = getfield((t32361_a), 2)
    l32365_lim = getfield((t32361_a), 3)
    l32366_cl = getfield((t32362_a), 1)
    l32367_cl_hsh = getfield((t32362_a), 2)
    t32368_scrut = l32366_cl
    t32369_m = nothing
    t32370_md = false
    if !t32370_md
        l32372_lit = nothing
        l32371_lits = nothing
        if ((t32368_scrut) isa PCons)
            l32372_lit = getfield((t32368_scrut), :head)
            l32371_lits = getfield((t32368_scrut), :tail)
            t32375_ifr = nothing
            if (ml_list_exists((t32373_a) -> begin
    @nospecialize t32373_a
                t32374_ar = (((t31952_g))(t32360_a))(t32373_a)
    return ml_list_exists(t32374_ar, l32363_path)
end, l32366_cl))
                t32376_ifr = nothing
                if (ml_deref(t17462_g))
                    t32376_ifr = ml_format_printf_tokens(((:lit, "regularity\n"), (:flush,)), ())
                end
                t32377_disc = t32376_ifr
                t32375_ifr = t31027_g
            else
                t32387_ar = ((t31148_g))((t32378_a) -> begin
    @nospecialize t32378_a
                    l32379_sub1 = getfield((t32378_a), 1)
                    l32380_lem1 = getfield((t32378_a), 2)
                    l32381_prf1 = getfield((t32378_a), 3)
                    t32385_ar = ((t31079_g))((t32382_a) -> begin
    @nospecialize t32382_a
                        l32383_sub2 = getfield((t32382_a), 1)
                        l32384_prfs = getfield((t32382_a), 2)
    return (l32383_sub2, PCons((l32372_lit, l32381_prf1), l32384_prfs))
end)
                    t32386_ar = t32276_g(t32359_a, l32379_sub1, (l32363_path, l32380_lem1, l32365_lim), (l32371_lits, l32367_cl_hsh))
    return t320_g(t32386_ar, t32385_ar)
end)
                t32388_ar = t32275_g(t32359_a, t32360_a, (l32363_path, l32364_lem, l32365_lim), l32372_lit)
                t32375_ifr = t320_g(t32388_ar, t32387_ar)
            end
            t32369_m = t32375_ifr
            t32370_md = true
        end
    end
    if !t32370_md
        if ((t32368_scrut) isa PNil)
            t32369_m = t31029_g((t32360_a, NIL), t31027_g)
            t32370_md = true
        end
    end
    if !t32370_md
        throw(Match_failure("thecops.ml", 681, 57))
    end
    return t32369_m
end
function t32276_g(t32389_a)
    @nospecialize t32389_a
    return (t32390_a) -> begin
    @nospecialize t32390_a
        return (t32391_a) -> begin
    @nospecialize t32391_a
        return (t32392_a) -> begin
    @nospecialize t32392_a
        return t32276_g(t32389_a, t32390_a, t32391_a, t32392_a)
end
end
end
end
# source thecops.ml:698:860475
function t32393_g(t32394_a)
    @nospecialize t32394_a
    t32395_tryr = nothing
    try
        t32395_tryr = t2161_g(t32394_a)
    catch t32397_exn
        if !(t32397_exn isa MLException); rethrow(); end
        t32396_tryd = false
        if !t32396_tryd
            if ((t32397_exn) isa HolError)
                t32395_tryr = ((t7168_g))(t32394_a)
                t32396_tryd = true
            end
        end
        if !t32396_tryd; rethrow(); end
    end
    return t32395_tryr
end
function t32398_g(t32399_a, t32400_a, t32401_a, t32402_a)
    @nospecialize t32399_a
    @nospecialize t32400_a
    @nospecialize t32401_a
    @nospecialize t32402_a
    t32403_ar = t31914_g(t32400_a, t32402_a)
    l32404_liti = t17874_g(t32399_a, t32403_ar)
    return (t32405_a) -> begin
    @nospecialize t32405_a
        t32406_m = nothing
        t32407_md = false
        if !t32407_md
            if ((t32405_a) isa _C165)
                t32406_m = t684_g((t32408_a) -> begin
    @nospecialize t32408_a
                    t32409_ar = concl(t32408_a)
    return ml_eq(t32409_ar, l32404_liti)
end, t32401_a)
                t32407_md = true
            end
        end
        if !t32407_md
            if ((t32405_a) isa _C167)
                t32406_m = ASSUME(l32404_liti)
                t32407_md = true
            end
        end
        if !t32407_md
            l32410_contra = nothing
            l32411_prfs = nothing
            if ((t32405_a) isa _C169)
                l32410_contra = getfield((t32405_a), :f1)
                l32411_prfs = getfield((t32405_a), :f2)
                t32417_lv = t17658_g((t32412_a) -> begin
    @nospecialize t32412_a
                    return (t32413_a) -> begin
    @nospecialize t32413_a
                        l32414_lit = getfield((t32413_a), 1)
                        l32415_prf = getfield((t32413_a), 2)
                        l32416_p = ((((((t32398_g))(t32399_a))(t32400_a))(t32412_a))(l32414_lit))(l32415_prf)
    return (PCons(l32416_p, t32412_a), l32416_p)
end
end, t32401_a, l32411_prfs)
                l32418_ths = getfield((t32417_lv), 2)
                l32419_cth = ((t16759_g))(l32410_contra)
                t32420_ifr = nothing
                if (ml_eq(l32418_ths, NIL))
                    t32420_ifr = l32419_cth
                else
                    t32421_ar = t476_g(t6508_g, l32418_ths)
                    t32420_ifr = (((t8160_g))(l32419_cth))(t32421_ar)
                end
                l32422_hth = t32420_ifr
                l32423_ith = ((((t8158_g))(t282_g))(l32422_hth))(l32404_liti)
                t32424_ar = concl(l32423_ith)
                t32425_ar = t32393_g(t32424_ar)
                t32426_ar = (((t6650_g))(t32425_ar))(l32423_ith)
                t32406_m = ((t16760_g))(t32426_ar)
                t32407_md = true
            end
        end
        if !t32407_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t32406_m
end
end
function t32398_g(t32427_a)
    @nospecialize t32427_a
    return (t32428_a) -> begin
    @nospecialize t32428_a
        return (t32429_a) -> begin
    @nospecialize t32429_a
        return (t32430_a) -> begin
    @nospecialize t32430_a
        return t32398_g(t32427_a, t32428_a, t32429_a, t32430_a)
end
end
end
end
# source thecops.ml:734:861919
function t32431_g(t32432_a, t32433_a)
    @nospecialize t32432_a
    @nospecialize t32433_a
    t32434_ifr = nothing
    if (ml_deref(t17462_g))
        t32435_fa = ml_iadd(t32433_a, 1)
        t32434_ifr = ml_format_printf_tokens(((:lit, "Start "), (:int, :d, 0, -1), (:char, UInt8(10)), (:flush,)), (t32435_fa,))
    end
    t32436_disc = t32434_ifr
    l32437_sub0 = t31875_g(1000000)
    l32438_hashek = t17794_g(NIL, NIL, t30968_g)
    l32439_hashek_neg = t31203_g(l32438_hashek)
    l32440_prfs = t32275_g(t32432_a, (l32437_sub0, 0), (NIL, NIL, t32433_a), l32439_hashek_neg)
    t32441_scrut = t31163_g(l32440_prfs)
    t32442_m = nothing
    t32443_md = false
    if !t32443_md
        l32444_sub = nothing
        l32445_prf = nothing
        if ((t32441_scrut) isa Some)
            l32444_sub = getfield((getfield((t32441_scrut), :value)), 1)
            l32445_prf = getfield((getfield((t32441_scrut), :value)), 3)
            t32446_tp = ml_fst(l32444_sub)
            t32447_c = (t32446_tp, l32445_prf)
            t32442_m = Some(t32447_c)
            t32443_md = true
        end
    end
    if !t32443_md
        if ((t32441_scrut) === nothing)
            t32442_m = nothing
            t32443_md = true
        end
    end
    if !t32443_md
        throw(Match_failure("thecops.ml", 744, 2))
    end
    return t32442_m
end
function t32431_g(t32448_a)
    @nospecialize t32448_a
    return (t32449_a) -> begin
    @nospecialize t32449_a
        return t32431_g(t32448_a, t32449_a)
end
end
function t32450_g(t32451_a, t32452_a)
    @nospecialize t32451_a
    @nospecialize t32452_a
    t32453_disc = ((t16758_g))(nothing)
    t32454_disc = ((t17726_g))(nothing)
    t32455_disc = ((t17758_g))(nothing)
    t32456_ar = (((t339_g))(concl))(t32452_a)
    t32457_ar = (((t32219_g))(getfield((t32451_a), :f7)))(t32456_ar)
    l32458_ths_ = ml_append_list(t32452_a, t32457_ar)
    t32459_disc = t31400_g(l32458_ths_)
    t32460_lv = t32037_g(t32451_a, t32431_g)
    l32461_sub = getfield((t32460_lv), 1)
    l32462_prf = getfield((t32460_lv), 2)
    l32463_hashek = t17794_g(NIL, NIL, t30968_g)
    l32464_hashek_neg = t31203_g(l32463_hashek)
    l32465_hv = t17728_g(l32458_ths_)
    l32466_th = ((((((t32398_g))(l32465_hv))(l32461_sub))(NIL))(l32464_hashek_neg))(l32462_prf)
    return EQ_MP(t30977_g, l32466_th)
end
function t32450_g(t32467_a)
    @nospecialize t32467_a
    return (t32468_a) -> begin
    @nospecialize t32468_a
        return t32450_g(t32467_a, t32468_a)
end
end
function t32469_g(t32470_a)
    @nospecialize t32470_a
    t32471_ar = t9571_g(t8991_g)
    t32472_ar = ((t8574_g))(t32471_ar)
    t32473_ar = t15213_g(t11508_g)
    t32474_ar = ((t6333_g))(t32473_ar)
    t32475_ar = ((t8749_g))(t32474_ar)
    t32476_ar = ((t17308_g))(t8694_g)
    t32477_ar = t9571_g(t32476_ar)
    t32478_ar = ((t8574_g))(t32477_ar)
    t32479_ar = (((t5919_g))(t15066_g))(t15211_g)
    t32480_ar = ((t6333_g))(t32479_ar)
    t32481_ar = ((t8749_g))(t32480_ar)
    t32482_ar = t32224_g(t32470_a)
    t32483_ar = (((t8548_g))(t32482_ar))(t32481_ar)
    t32484_ar = (((t8548_g))(t32483_ar))(t17351_g)
    t32485_ar = (((t8548_g))(t32484_ar))(t32478_ar)
    t32486_ar = (((t8548_g))(t32485_ar))(t32475_ar)
    return (((t8548_g))(t32486_ar))(t32472_ar)
end
function t32487_g(t32488_a, t32489_a)
    @nospecialize t32488_a
    @nospecialize t32489_a
    t32490_ar = t339_g(ml_snd)
    t32491_ar = ((t32450_g))(t32488_a)
    t32492_ar = (((t301_g))(t8859_g))(t32491_ar)
    t32493_ar = (((t301_g))(t32492_ar))(t32490_ar)
    t32494_ar = (((t301_g))(t32493_ar))(ml_fst)
    t32495_ar = ((t296_g))(t32494_ar)
    t32496_ar = ((t8739_g))(t9328_g)
    return t8551_g(t32496_ar, t32495_ar, t32489_a)
end
function t32487_g(t32497_a)
    @nospecialize t32497_a
    return (t32498_a) -> begin
    @nospecialize t32498_a
        return t32487_g(t32497_a, t32498_a)
end
end
function t32499_g(t32500_a, t32501_a)
    @nospecialize t32500_a
    @nospecialize t32501_a
    t32502_ar = ((t32487_g))(t32500_a)
    t32503_ar = t32469_g(t32501_a)
    return (((t8548_g))(t32503_ar))(t32502_ar)
end
function t32499_g(t32504_a)
    @nospecialize t32504_a
    return (t32505_a) -> begin
    @nospecialize t32505_a
        return t32499_g(t32504_a, t32505_a)
end
end
function t32506_g(t32507_a)
    @nospecialize t32507_a
    return t32499_g(t32013_g, t32507_a)
end
function t32508_g(t32509_a, t32510_a)
    @nospecialize t32509_a
    @nospecialize t32510_a
    t32511_tp = t32506_g(t32509_a)
    t32512_ar = (t32510_a, t32511_tp)
    return t9927_g(t32512_ar)
end
function t32508_g(t32513_a)
    @nospecialize t32513_a
    return (t32514_a) -> begin
    @nospecialize t32514_a
        return t32508_g(t32513_a, t32514_a)
end
end
# source thecops.ml:782:863816
function t32515_g(t32516_a, t32517_a, t32518_a)
    @nospecialize t32516_a
    @nospecialize t32517_a
    @nospecialize t32518_a
    t32519_m = nothing
    t32520_md = false
    if !t32520_md
        l32521_lit = nothing
        if ((t32518_a) isa _C170)
            l32521_lit = getfield((t32518_a), :f1)
            t32519_m = ((t32516_a))(l32521_lit)
            t32520_md = true
        end
    end
    if !t32520_md
        l32522_mat = nothing
        if ((t32518_a) isa _C171)
            l32522_mat = getfield((t32518_a), :f1)
            t32519_m = ((t32517_a))(l32522_mat)
            t32520_md = true
        end
    end
    if !t32520_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t32519_m
end
function t32515_g(t32523_a)
    @nospecialize t32523_a
    return (t32524_a) -> begin
    @nospecialize t32524_a
        return (t32525_a) -> begin
    @nospecialize t32525_a
        return t32515_g(t32523_a, t32524_a, t32525_a)
end
end
end
function t32526_g(t32527_a)
    @nospecialize t32527_a
    return _C170(t32527_a)
end
function t32528_g(t32529_a)
    @nospecialize t32529_a
    return _C171(t32529_a)
end
function t32530_g(t32531_a)
    @nospecialize t32531_a
    t32532_m = nothing
    t32533_md = false
    if !t32533_md
        l32534_l = nothing
        if ((t32531_a) isa _C170)
            l32534_l = getfield((t32531_a), :f1)
            t32532_m = Some(l32534_l)
            t32533_md = true
        end
    end
    if !t32533_md
        if ((t32531_a) isa _C171)
            t32532_m = nothing
            t32533_md = true
        end
    end
    if !t32533_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t32532_m
end
function t32535_g(t32536_a)
    @nospecialize t32536_a
    return t17669_g(t32530_g, t32536_a)
end
function t32537_g(t32538_a)
    @nospecialize t32538_a
    t32539_m = nothing
    t32540_md = false
    if !t32540_md
        l32541_c = nothing
        if (((t32538_a) isa PCons) && (((getfield((getfield((getfield((t32538_a), :head)), 1)), 2)) isa PNil) && ((getfield((t32538_a), :tail)) isa PNil)))
            l32541_c = getfield((getfield((t32538_a), :head)), 2)
            t32539_m = l32541_c
            t32540_md = true
        end
    end
    if !t32540_md
        l32542_lm = t32538_a
        t32539_m = PCons(_C171((nothing, l32542_lm)), NIL)
        t32540_md = true
    end
    if !t32540_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t32539_m
end
function t32543_g(t32544_a)
    @nospecialize t32544_a
    t32545_m = nothing
    t32546_md = false
    if !t32546_md
        l32547_l = nothing
        l32548_r = nothing
        if ((t32544_a) isa _C36)
            l32547_l = getfield((t32544_a), :f1)
            l32548_r = getfield((t32544_a), :f2)
            t32549_ar = t32543_g(l32548_r)
            t32550_ar = t32543_g(l32547_l)
            t32545_m = ml_append_list(t32550_ar, t32549_ar)
            t32546_md = true
        end
    end
    if !t32546_md
        l32551_x = t32544_a
        t32545_m = PCons(l32551_x, NIL)
        t32546_md = true
    end
    if !t32546_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t32545_m
end
function t32552_g(t32553_a)
    @nospecialize t32553_a
    t32554_m = nothing
    t32555_md = false
    if !t32555_md
        l32556_l = nothing
        l32557_r = nothing
        if ((t32553_a) isa _C35)
            l32556_l = getfield((t32553_a), :f1)
            l32557_r = getfield((t32553_a), :f2)
            t32558_ar = t32552_g(l32557_r)
            t32559_ar = t32552_g(l32556_l)
            t32554_m = ml_append_list(t32559_ar, t32558_ar)
            t32555_md = true
        end
    end
    if !t32555_md
        l32560_x = t32553_a
        t32554_m = PCons(l32560_x, NIL)
        t32555_md = true
    end
    if !t32555_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t32554_m
end
function t32561_g(t32562_a, t32563_a)
    @nospecialize t32562_a
    @nospecialize t32563_a
    t32564_m = nothing
    t32565_md = false
    if !t32565_md
        l32566_x = nothing
        l32567_t = nothing
        if ((t32563_a) isa _C37)
            l32566_x = getfield((t32563_a), :f1)
            l32567_t = getfield((t32563_a), :f2)
            t32564_m = t32561_g(PCons(l32566_x, t32562_a), l32567_t)
            t32565_md = true
        end
    end
    if !t32565_md
        l32568_t = t32563_a
        t32569_tp = ml_list_rev(t32562_a)
        t32564_m = (t32569_tp, l32568_t)
        t32565_md = true
    end
    if !t32565_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t32564_m
end
function t32561_g(t32570_a)
    @nospecialize t32570_a
    return (t32571_a) -> begin
    @nospecialize t32571_a
        return t32561_g(t32570_a, t32571_a)
end
end
function t32572_g(t32576_a)
    @nospecialize t32576_a
    t32577_m = nothing
    t32578_md = false
    if !t32578_md
        l32579_t = nothing
        if ((t32576_a) isa _C34)
            l32579_t = getfield((t32576_a), :f1)
            t32577_m = _C170(l32579_t)
            t32578_md = true
        end
    end
    if !t32578_md
        l32580_t = nothing
        l32580_t = nothing
        if ((t32576_a) isa _C35)
            l32580_t = t32576_a
            t32581_tp = t32573_g(l32580_t)
            t32582_c = (nothing, t32581_tp)
            t32577_m = _C171(t32582_c)
            t32578_md = true
        elseif ((t32576_a) isa _C37)
            l32580_t = t32576_a
            t32583_tp = t32573_g(l32580_t)
            t32584_c = (nothing, t32583_tp)
            t32577_m = _C171(t32584_c)
            t32578_md = true
        end
    end
    if !t32578_md
        t32577_m = ml_failwith("litmat_of_form")
        t32578_md = true
    end
    if !t32578_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t32577_m
end
function t32573_g(t32585_a)
    @nospecialize t32585_a
    t32586_ar = t32552_g(t32585_a)
    return ml_list_map(t32575_g, t32586_ar)
end
function t32574_g(t32587_a)
    @nospecialize t32587_a
    t32588_ar = t32543_g(t32587_a)
    return ml_list_map(t32572_g, t32588_ar)
end
function t32575_g(t32589_a)
    @nospecialize t32589_a
    t32590_lv = t32561_g(NIL, t32589_a)
    l32591_univ = getfield((t32590_lv), 1)
    l32592_t_ = getfield((t32590_lv), 2)
    t32593_tp = t32574_g(l32592_t_)
    return ((nothing, l32591_univ), t32593_tp)
end
function t32594_g(t32599_a)
    @nospecialize t32599_a
    t32600_ar = ((t32595_g))(t32599_a)
    t32601_ar = ((t31217_g))(t32599_a)
    return (((t32515_g))(t32601_ar))(t32600_ar)
end
function t32595_g(t32602_a, t32603_a)
    @nospecialize t32602_a
    @nospecialize t32603_a
    l32604_m = getfield((t32603_a), 2)
    return t32597_g(t32602_a, l32604_m)
end
function t32595_g(t32605_a)
    @nospecialize t32605_a
    return (t32606_a) -> begin
    @nospecialize t32606_a
        return t32595_g(t32605_a, t32606_a)
end
end
function t32596_g(t32607_a, t32608_a)
    @nospecialize t32607_a
    @nospecialize t32608_a
    l32609_c = getfield((t32608_a), 2)
    return t32598_g(t32607_a, l32609_c)
end
function t32596_g(t32610_a)
    @nospecialize t32610_a
    return (t32611_a) -> begin
    @nospecialize t32611_a
        return t32596_g(t32610_a, t32611_a)
end
end
function t32597_g(t32612_a, t32613_a)
    @nospecialize t32612_a
    @nospecialize t32613_a
    return ml_list_fold_left(t32596_g, t32612_a, t32613_a)
end
function t32597_g(t32614_a)
    @nospecialize t32614_a
    return (t32615_a) -> begin
    @nospecialize t32615_a
        return t32597_g(t32614_a, t32615_a)
end
end
function t32598_g(t32616_a, t32617_a)
    @nospecialize t32616_a
    @nospecialize t32617_a
    return ml_list_fold_left(t32594_g, t32616_a, t32617_a)
end
function t32598_g(t32618_a)
    @nospecialize t32618_a
    return (t32619_a) -> begin
    @nospecialize t32619_a
        return t32598_g(t32618_a, t32619_a)
end
end
function t32620_g(t32621_a)
    @nospecialize t32621_a
    t32622_ar = t32598_g(-1, t32621_a)
    return ml_iadd(1, t32622_ar)
end
function t32623_g(t32624_a)
    @nospecialize t32624_a
    t32625_ar = t32596_g(-1, t32624_a)
    return ml_iadd(1, t32625_ar)
end
function t32626_g(t32627_a)
    @nospecialize t32627_a
    return ml_list_for_all((t32628_a) -> begin
    @nospecialize t32628_a
        t32629_m = nothing
        t32630_md = false
        if !t32630_md
            l32631_l = nothing
            if ((t32628_a) isa _C170)
                l32631_l = getfield((t32628_a), :f1)
                t32629_m = t31257_g(l32631_l)
                t32630_md = true
            end
        end
        if !t32630_md
            if ((t32628_a) isa _C171)
                t32629_m = false
                t32630_md = true
            end
        end
        if !t32630_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t32629_m
end, t32627_a)
end
function t32632_g(t32637_a, t32638_a)
    @nospecialize t32637_a
    @nospecialize t32638_a
    l32639_m = getfield((t32638_a), 2)
    t32640_ar = ml_iadd(t32637_a, 1)
    t32641_lv = t32633_g(t32640_ar, l32639_m)
    l32642_j = getfield((t32641_lv), 1)
    l32643_m_ = getfield((t32641_lv), 2)
    return (l32642_j, (t32637_a, l32643_m_))
end
function t32632_g(t32644_a)
    @nospecialize t32644_a
    return (t32645_a) -> begin
    @nospecialize t32645_a
        return t32632_g(t32644_a, t32645_a)
end
end
function t32633_g(t32646_a, t32647_a)
    @nospecialize t32646_a
    @nospecialize t32647_a
    return t17658_g(t32634_g, t32646_a, t32647_a)
end
function t32633_g(t32648_a)
    @nospecialize t32648_a
    return (t32649_a) -> begin
    @nospecialize t32649_a
        return t32633_g(t32648_a, t32649_a)
end
end
function t32634_g(t32650_a, t32651_a)
    @nospecialize t32650_a
    @nospecialize t32651_a
    l32652_v = getfield((getfield((t32651_a), 1)), 2)
    l32653_c = getfield((t32651_a), 2)
    t32654_ar = ml_iadd(t32650_a, 1)
    t32655_lv = t32635_g(t32654_ar, l32653_c)
    l32656_j = getfield((t32655_lv), 1)
    l32657_c_ = getfield((t32655_lv), 2)
    return (l32656_j, ((t32650_a, l32652_v), l32657_c_))
end
function t32634_g(t32658_a)
    @nospecialize t32658_a
    return (t32659_a) -> begin
    @nospecialize t32659_a
        return t32634_g(t32658_a, t32659_a)
end
end
function t32635_g(t32660_a, t32661_a)
    @nospecialize t32660_a
    @nospecialize t32661_a
    return t17658_g(t32636_g, t32660_a, t32661_a)
end
function t32635_g(t32662_a)
    @nospecialize t32662_a
    return (t32663_a) -> begin
    @nospecialize t32663_a
        return t32635_g(t32662_a, t32663_a)
end
end
function t32636_g(t32664_a, t32665_a)
    @nospecialize t32664_a
    @nospecialize t32665_a
    t32666_m = nothing
    t32667_md = false
    if !t32667_md
        l32668_l = nothing
        if ((t32665_a) isa _C170)
            l32668_l = getfield((t32665_a), :f1)
            t32666_m = (t32664_a, _C170(l32668_l))
            t32667_md = true
        end
    end
    if !t32667_md
        l32669_m = nothing
        if ((t32665_a) isa _C171)
            l32669_m = getfield((t32665_a), :f1)
            t32670_lv = t32632_g(t32664_a, l32669_m)
            l32671_j = getfield((t32670_lv), 1)
            l32672_m_ = getfield((t32670_lv), 2)
            t32666_m = (l32671_j, _C171(l32672_m_))
            t32667_md = true
        end
    end
    if !t32667_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t32666_m
end
function t32636_g(t32673_a)
    @nospecialize t32673_a
    return (t32674_a) -> begin
    @nospecialize t32674_a
        return t32636_g(t32673_a, t32674_a)
end
end
function t32675_g(t32676_a)
    @nospecialize t32676_a
    t32677_ar = t32633_g(0, t32676_a)
    return ml_snd(t32677_ar)
end
function t32678_g(t32682_a, t32683_a)
    @nospecialize t32682_a
    @nospecialize t32683_a
    l32684_t = getfield((t32683_a), 1)
    l32685_m = getfield((t32683_a), 2)
    t32686_tp = (((t32679_g))(t32682_a))(l32685_m)
    t32687_tp = ((t32682_a))(l32684_t)
    return (t32687_tp, t32686_tp)
end
function t32678_g(t32688_a)
    @nospecialize t32688_a
    return (t32689_a) -> begin
    @nospecialize t32689_a
        return t32678_g(t32688_a, t32689_a)
end
end
function t32679_g(t32690_a)
    @nospecialize t32690_a
    t32691_ar = ((t32680_g))(t32690_a)
    return ((ml_curried(ml_list_map, 2)))(t32691_ar)
end
function t32680_g(t32692_a, t32693_a)
    @nospecialize t32692_a
    @nospecialize t32693_a
    l32694_t = getfield((getfield((t32693_a), 1)), 1)
    l32695_v = getfield((getfield((t32693_a), 1)), 2)
    l32696_c = getfield((t32693_a), 2)
    t32697_tp = (((t32681_g))(t32692_a))(l32696_c)
    t32698_tp = ((t32692_a))(l32694_t)
    t32699_tp = (t32698_tp, l32695_v)
    return (t32699_tp, t32697_tp)
end
function t32680_g(t32700_a)
    @nospecialize t32700_a
    return (t32701_a) -> begin
    @nospecialize t32701_a
        return t32680_g(t32700_a, t32701_a)
end
end
function t32681_g(t32702_a)
    @nospecialize t32702_a
    t32703_ar = ((t32678_g))(t32702_a)
    t32704_ar = (((t17471_g))(t32528_g))(t32703_ar)
    t32705_ar = (((t32515_g))(t32526_g))(t32704_ar)
    return ((ml_curried(ml_list_map, 2)))(t32705_ar)
end
function t32706_g(t32707_a)
    @nospecialize t32707_a
    return t32679_g((t32708_a) -> begin
    @nospecialize t32708_a
    return (t32708_a, t32707_a)
end)
end
function t32709_g(t32710_a)
    @nospecialize t32710_a
    return t32681_g((t32711_a) -> begin
    @nospecialize t32711_a
    return (t32711_a, t32710_a)
end)
end
function t32712_g(t32713_a, t32714_a)
    @nospecialize t32713_a
    @nospecialize t32714_a
    t32715_m = nothing
    t32716_md = false
    if !t32716_md
        if ((t32714_a) isa PNil)
            t32715_m = Some(NIL)
            t32716_md = true
        end
    end
    if !t32716_md
        l32718_x = nothing
        l32717_xs = nothing
        if ((t32714_a) isa PCons)
            l32718_x = getfield((t32714_a), :head)
            l32717_xs = getfield((t32714_a), :tail)
            t32722_ar = ((t32713_a))(l32718_x)
            t32715_m = t17484_g(t32722_ar, (t32719_a) -> begin
    @nospecialize t32719_a
                t32721_ar = t32712_g(t32713_a, l32717_xs)
    return t17484_g(t32721_ar, (t32720_a) -> begin
    @nospecialize t32720_a
    return Some(PCons(t32719_a, t32720_a))
end)
end)
            t32716_md = true
        end
    end
    if !t32716_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t32715_m
end
function t32712_g(t32723_a)
    @nospecialize t32723_a
    return (t32724_a) -> begin
    @nospecialize t32724_a
        return t32712_g(t32723_a, t32724_a)
end
end
function t32725_g(t32731_a)
    @nospecialize t32731_a
    return t32515_g(t32726_g, t32727_g, t32731_a)
end
function t32726_g(t32732_a)
    @nospecialize t32732_a
    l32733_p = getfield((t32732_a), 1)
    l32734_a = getfield((t32732_a), 2)
    t32735_ifr = nothing
    if (ml_lt(l32733_p, 0))
        t32735_ifr = Some(_C170((l32733_p, l32734_a)))
    else
        t32735_ifr = nothing
    end
    return t32735_ifr
end
function t32727_g(t32736_a)
    @nospecialize t32736_a
    l32737_i = getfield((t32736_a), 1)
    l32738_m = getfield((t32736_a), 2)
    t32739_scrut = t32728_g(l32738_m)
    t32740_m = nothing
    t32741_md = false
    if !t32741_md
        if ((t32739_scrut) isa PNil)
            t32740_m = nothing
            t32741_md = true
        end
    end
    if !t32741_md
        l32742_m_ = t32739_scrut
        t32740_m = Some(_C171((l32737_i, l32742_m_)))
        t32741_md = true
    end
    if !t32741_md
        throw(Match_failure("thecops.ml", 877, 2))
    end
    return t32740_m
end
function t32728_g(t32743_a)
    @nospecialize t32743_a
    return t17669_g(t32729_g, t32743_a)
end
function t32729_g(t32744_a)
    @nospecialize t32744_a
    l32745_i = getfield((t32744_a), 1)
    l32746_c = getfield((t32744_a), 2)
    t32748_ar = t32730_g(l32746_c)
    return t17484_g(t32748_ar, (t32747_a) -> begin
    @nospecialize t32747_a
    return Some((l32745_i, t32747_a))
end)
end
function t32730_g(t32749_a)
    @nospecialize t32749_a
    return t32712_g(t32725_g, t32749_a)
end
function t32750_g(t32755_a)
    @nospecialize t32755_a
    t32756_ar = ((t32751_g))(t32755_a)
    t32757_ar = (((t17471_g))(t32528_g))(t32756_ar)
    t32758_ar = (((t17471_g))(t31201_g))(t32755_a)
    t32759_ar = ((t31235_g))(t32758_ar)
    t32760_ar = (((t17471_g))(t32526_g))(t32759_ar)
    return (((t32515_g))(t32760_ar))(t32757_ar)
end
function t32751_g(t32761_a, t32762_a)
    @nospecialize t32761_a
    @nospecialize t32762_a
    l32763_i = getfield((t32762_a), 1)
    l32764_m = getfield((t32762_a), 2)
    t32765_tp = t32752_g(t32761_a, l32764_m)
    return (l32763_i, t32765_tp)
end
function t32751_g(t32766_a)
    @nospecialize t32766_a
    return (t32767_a) -> begin
    @nospecialize t32767_a
        return t32751_g(t32766_a, t32767_a)
end
end
function t32752_g(t32768_a, t32769_a)
    @nospecialize t32768_a
    @nospecialize t32769_a
    t32770_ar = ((t32753_g))(t32768_a)
    return ml_list_map(t32770_ar, t32769_a)
end
function t32752_g(t32771_a)
    @nospecialize t32771_a
    return (t32772_a) -> begin
    @nospecialize t32772_a
        return t32752_g(t32771_a, t32772_a)
end
end
function t32753_g(t32773_a, t32774_a)
    @nospecialize t32773_a
    @nospecialize t32774_a
    l32775_i = getfield((getfield((t32774_a), 1)), 1)
    l32776_v = getfield((getfield((t32774_a), 1)), 2)
    l32777_c = getfield((t32774_a), 2)
    t32778_tp = t32754_g(t32773_a, l32777_c)
    t32779_tp = ml_list_map(t32773_a, l32776_v)
    t32780_tp = (l32775_i, t32779_tp)
    return (t32780_tp, t32778_tp)
end
function t32753_g(t32781_a)
    @nospecialize t32781_a
    return (t32782_a) -> begin
    @nospecialize t32782_a
        return t32753_g(t32781_a, t32782_a)
end
end
function t32754_g(t32783_a, t32784_a)
    @nospecialize t32783_a
    @nospecialize t32784_a
    t32785_ar = t32750_g(t32783_a)
    return ml_list_map(t32785_ar, t32784_a)
end
function t32754_g(t32786_a)
    @nospecialize t32786_a
    return (t32787_a) -> begin
    @nospecialize t32787_a
        return t32754_g(t32786_a, t32787_a)
end
end
function t32788_g(t32789_a)
    @nospecialize t32789_a
    t32790_ar = ((ml_curried(ml_iadd, 2)))(t32789_a)
    return ((t32753_g))(t32790_ar)
end
function t32791_g(t32792_a)
    @nospecialize t32792_a
    t32793_ar = ((ml_curried(ml_iadd, 2)))(t32792_a)
    return ((t32754_g))(t32793_ar)
end
function t32794_g(t32795_a)
    @nospecialize t32795_a
    t32796_ar = ((ml_curried(ml_iadd, 2)))(t32795_a)
    return ((t32752_g))(t32796_ar)
end
# source thecops.ml:899:868066
function t32797_g(t32802_a, t32803_a, t32804_a)
    @nospecialize t32802_a
    @nospecialize t32803_a
    @nospecialize t32804_a
    t32805_m = nothing
    t32806_md = false
    if !t32806_md
        l32807_l = nothing
        if ((t32804_a) isa _C170)
            l32807_l = getfield((t32804_a), :f1)
            t32805_m = t31372_g(t32803_a, l32807_l)
            t32806_md = true
        end
    end
    if !t32806_md
        l32808_m = nothing
        if ((t32804_a) isa _C171)
            l32808_m = getfield((t32804_a), :f1)
            t32805_m = t32798_g(t32802_a, t32803_a, l32808_m)
            t32806_md = true
        end
    end
    if !t32806_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t32805_m
end
function t32797_g(t32809_a)
    @nospecialize t32809_a
    return (t32810_a) -> begin
    @nospecialize t32810_a
        return (t32811_a) -> begin
    @nospecialize t32811_a
        return t32797_g(t32809_a, t32810_a, t32811_a)
end
end
end
function t32798_g(t32812_a, t32813_a, t32814_a)
    @nospecialize t32812_a
    @nospecialize t32813_a
    @nospecialize t32814_a
    l32815_i = getfield((t32814_a), 1)
    l32816_m = getfield((t32814_a), 2)
    t32817_disc = ml_format_pp_open_box(t32813_a, 1)
    t32818_disc = (((t32812_a))(t32813_a))(l32815_i)
    t32819_disc = ((((t32799_g))(t32812_a))(t32813_a))(l32816_m)
    return ml_format_pp_close_box(t32813_a, nothing)
end
function t32798_g(t32820_a)
    @nospecialize t32820_a
    return (t32821_a) -> begin
    @nospecialize t32821_a
        return (t32822_a) -> begin
    @nospecialize t32822_a
        return t32798_g(t32820_a, t32821_a, t32822_a)
end
end
end
function t32799_g(t32823_a)
    @nospecialize t32823_a
    t32824_ar = ((t32800_g))(t32823_a)
    t32825_ar = t31282_g("&", t32824_ar)
    t32826_ar = t31304_g("[", "]", t32825_ar)
    return (((t31324_g))(1))(t32826_ar)
end
function t32800_g(t32827_a, t32828_a, t32829_a)
    @nospecialize t32827_a
    @nospecialize t32828_a
    @nospecialize t32829_a
    l32830_i = getfield((getfield((t32829_a), 1)), 1)
    l32831_v = getfield((getfield((t32829_a), 1)), 2)
    l32832_c = getfield((t32829_a), 2)
    t32833_disc = ml_format_pp_open_box(t32828_a, 1)
    t32834_disc = (((t32827_a))(t32828_a))(l32830_i)
    t32835_disc = (((((((t31314_g))(","))("{"))("}"))(t31348_g))(t32828_a))(l32831_v)
    t32836_disc = ml_format_pp_print_char(t32828_a, UInt8(58))
    t32837_disc = ml_format_pp_print_space(t32828_a, nothing)
    t32838_disc = ((((t32801_g))(t32827_a))(t32828_a))(l32832_c)
    return ml_format_pp_close_box(t32828_a, nothing)
end
function t32800_g(t32839_a)
    @nospecialize t32839_a
    return (t32840_a) -> begin
    @nospecialize t32840_a
        return (t32841_a) -> begin
    @nospecialize t32841_a
        return t32800_g(t32839_a, t32840_a, t32841_a)
end
end
end
function t32801_g(t32842_a)
    @nospecialize t32842_a
    t32843_ar = ((t32797_g))(t32842_a)
    t32844_ar = t31282_g("|", t32843_ar)
    t32845_ar = t31304_g("[", "]", t32844_ar)
    return (((t31324_g))(1))(t32845_ar)
end
const t32846_g = let
    ((((t31291_g))("<"))(">"))(ml_curried(ml_format_pp_print_int, 2))
end
function t32847_g(t32848_a)
    @nospecialize t32848_a
    t32849_ar = ((t32797_g))(t31343_g)
    return (((t4016_g))(t32849_ar))(t32848_a)
end
function t32850_g(t32851_a)
    @nospecialize t32851_a
    t32852_ar = ((t32800_g))(t31343_g)
    return (((t4016_g))(t32852_ar))(t32851_a)
end
const t32853_g = let
    t32854_ar = ((t32800_g))(t32846_g)
    t4016_g(t32854_ar)
end
function t32855_g(t32856_a)
    @nospecialize t32856_a
    t32857_ar = t32801_g(t31343_g)
    return (((t4016_g))(t32857_ar))(t32856_a)
end
function t32858_g(t32859_a)
    @nospecialize t32859_a
    t32860_ar = t32799_g(t31343_g)
    return (((t4016_g))(t32860_ar))(t32859_a)
end
function t32861_g(t32862_a, t32863_a)
    @nospecialize t32862_a
    @nospecialize t32863_a
    return ((((t32799_g))(t31343_g))(t32862_a))(t32863_a)
end
function t32861_g(t32864_a)
    @nospecialize t32864_a
    return (t32865_a) -> begin
    @nospecialize t32865_a
        return t32861_g(t32864_a, t32865_a)
end
end
function t32866_g(t32867_a)
    @nospecialize t32867_a
    t32868_ar = ((t32800_g))(t31343_g)
    return t31335_g(t32868_ar, ml_format_std_formatter(), t32867_a)
end
const t32869_g = let
    t32870_ar = ((t32800_g))(t32846_g)
    (((t31335_g))(t32870_ar))(ml_format_std_formatter())
end
function t32871_g(t32872_a)
    @nospecialize t32872_a
    t32873_ar = t32801_g(t31343_g)
    return t31335_g(t32873_ar, ml_format_std_formatter(), t32872_a)
end
const t32874_g = let
    t32875_ar = t32799_g(t32846_g)
    (((t31335_g))(t32875_ar))(ml_format_std_formatter())
end
# source thecops.ml:947:869900
function t32876_g(t32879_a, t32880_a, t32881_a, t32882_a)
    @nospecialize t32879_a
    @nospecialize t32880_a
    @nospecialize t32881_a
    @nospecialize t32882_a
    l32883_fl = getfield((t32879_a), 1)
    l32884_fc = getfield((t32879_a), 2)
    l32885_lit = getfield((t32882_a), 1)
    l32886_prf = getfield((t32882_a), 2)
    t32887_disc = ml_format_pp_open_vbox(t32881_a, 2)
    t32888_ar = (((l32883_fl))(t32880_a))(l32885_lit)
    t32889_disc = ml_format_pp_print_string(t32881_a, t32888_ar)
    t32890_disc = ml_format_pp_print_char(t32881_a, UInt8(32))
    t32891_disc = t32877_g((l32883_fl, l32884_fc), t32880_a, t32881_a, l32886_prf)
    return ml_format_pp_close_box(t32881_a, nothing)
end
function t32876_g(t32892_a)
    @nospecialize t32892_a
    return (t32893_a) -> begin
    @nospecialize t32893_a
        return (t32894_a) -> begin
    @nospecialize t32894_a
        return (t32895_a) -> begin
    @nospecialize t32895_a
        return t32876_g(t32892_a, t32893_a, t32894_a, t32895_a)
end
end
end
end
function t32877_g(t32896_a, t32897_a, t32898_a, t32899_a)
    @nospecialize t32896_a
    @nospecialize t32897_a
    @nospecialize t32898_a
    @nospecialize t32899_a
    l32900_fl = getfield((t32896_a), 1)
    l32901_fc = getfield((t32896_a), 2)
    t32902_m = nothing
    t32903_md = false
    if !t32903_md
        if ((t32899_a) isa _C174)
            t32902_m = ml_format_pp_print_string(t32898_a, "Red")
            t32903_md = true
        end
    end
    if !t32903_md
        if ((t32899_a) isa _C172)
            t32902_m = ml_format_pp_print_string(t32898_a, "Lem")
            t32903_md = true
        end
    end
    if !t32903_md
        l32904_cl = nothing
        l32905_recon = nothing
        l32906_prfs = nothing
        if ((t32899_a) isa _C176)
            l32904_cl = getfield((t32899_a), :f1)
            l32905_recon = getfield((t32899_a), :f2)
            l32906_prfs = getfield((t32899_a), :f3)
            t32907_ar = ((l32901_fc))(l32904_cl)
            t32908_ar = ml_string_concat("Dec ", t32907_ar)
            t32909_disc = ml_format_pp_print_string(t32898_a, t32908_ar)
            t32902_m = (((((t32878_g))((l32900_fl, l32901_fc)))(t32897_a))(t32898_a))(l32906_prfs)
            t32903_md = true
        end
    end
    if !t32903_md
        l32910_cl = nothing
        l32911_recon = nothing
        l32912_prfs = nothing
        if ((t32899_a) isa _C177)
            l32910_cl = getfield((t32899_a), :f1)
            l32911_recon = getfield((t32899_a), :f2)
            l32912_prfs = getfield((t32899_a), :f3)
            t32913_ar = ((l32901_fc))(l32910_cl)
            t32914_ar = ml_string_concat("Ext ", t32913_ar)
            t32915_disc = ml_format_pp_print_string(t32898_a, t32914_ar)
            t32902_m = (((((t32878_g))((l32900_fl, l32901_fc)))(t32897_a))(t32898_a))(l32912_prfs)
            t32903_md = true
        end
    end
    if !t32903_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t32902_m
end
function t32877_g(t32916_a)
    @nospecialize t32916_a
    return (t32917_a) -> begin
    @nospecialize t32917_a
        return (t32918_a) -> begin
    @nospecialize t32918_a
        return (t32919_a) -> begin
    @nospecialize t32919_a
        return t32877_g(t32916_a, t32917_a, t32918_a, t32919_a)
end
end
end
end
function t32878_g(t32920_a, t32921_a, t32922_a)
    @nospecialize t32920_a
    @nospecialize t32921_a
    @nospecialize t32922_a
    l32923_fl = getfield((t32920_a), 1)
    l32924_fc = getfield((t32920_a), 2)
    return ((ml_curried(ml_list_iter, 2)))((t32925_a) -> begin
    @nospecialize t32925_a
        t32926_disc = ml_format_pp_print_cut(t32922_a, nothing)
    return t32876_g((l32923_fl, l32924_fc), t32921_a, t32922_a, t32925_a)
end)
end
function t32878_g(t32927_a)
    @nospecialize t32927_a
    return (t32928_a) -> begin
    @nospecialize t32928_a
        return (t32929_a) -> begin
    @nospecialize t32929_a
        return t32878_g(t32927_a, t32928_a, t32929_a)
end
end
end
function t32930_g(t32931_a, t32932_a)
    @nospecialize t32931_a
    @nospecialize t32932_a
    return t32847_g(t32932_a)
end
function t32930_g(t32933_a)
    @nospecialize t32933_a
    return (t32934_a) -> begin
    @nospecialize t32934_a
        return t32930_g(t32933_a, t32934_a)
end
end
function t32935_g(t32936_a, t32937_a, t32938_a)
    @nospecialize t32936_a
    @nospecialize t32937_a
    @nospecialize t32938_a
    l32939_fl = getfield((t32936_a), 1)
    l32940_fc = getfield((t32936_a), 2)
    t32941_ar = (((t32876_g))((l32939_fl, l32940_fc)))(t32937_a)
    return t31335_g(t32941_ar, ml_format_std_formatter(), t32938_a)
end
function t32935_g(t32942_a)
    @nospecialize t32942_a
    return (t32943_a) -> begin
    @nospecialize t32943_a
        return (t32944_a) -> begin
    @nospecialize t32944_a
        return t32935_g(t32942_a, t32943_a, t32944_a)
end
end
end
function t32945_g(t32946_a, t32947_a)
    @nospecialize t32946_a
    @nospecialize t32947_a
    return t32935_g((t32930_g, t32855_g), t32946_a, t32947_a)
end
function t32945_g(t32948_a)
    @nospecialize t32948_a
    return (t32949_a) -> begin
    @nospecialize t32949_a
        return t32945_g(t32948_a, t32949_a)
end
end
# source thecops.ml:991:871317
function t32950_g(t32951_a, t32952_a)
    @nospecialize t32951_a
    @nospecialize t32952_a
    l32953_i = getfield((t32952_a), 1)
    l32954_v = getfield((t32952_a), 2)
    t32955_ar = ((ml_curried(ml_iadd, 2)))(t32951_a)
    t32956_tp = ml_list_map(t32955_ar, l32954_v)
    return (l32953_i, t32956_tp)
end
function t32950_g(t32957_a)
    @nospecialize t32957_a
    return (t32958_a) -> begin
    @nospecialize t32958_a
        return t32950_g(t32957_a, t32958_a)
end
end
function t32959_g(t32961_a, t32962_a)
    @nospecialize t32961_a
    @nospecialize t32962_a
    t32963_m = nothing
    t32964_md = false
    if !t32964_md
        l32965_claB = nothing
        l32966_claC = nothing
        if ((t32962_a) isa _C178)
            l32965_claB = getfield((t32962_a), :f1)
            l32966_claC = getfield((t32962_a), :f2)
            t32967_c = (((t32791_g))(t32961_a))(l32966_claC)
            t32968_ar = t32791_g(t32961_a)
            t32969_c = t17493_g(t32968_ar, l32965_claB)
            t32963_m = _C178(t32969_c, t32967_c)
            t32964_md = true
        end
    end
    if !t32964_md
        l32970_j = nothing
        l32971_claLR = nothing
        l32972_clext = nothing
        if ((t32962_a) isa _C179)
            l32970_j = getfield((t32962_a), :f1)
            l32971_claLR = getfield((t32962_a), :f2)
            l32972_clext = getfield((t32962_a), :f3)
            t32973_c = t32960_g(t32961_a, l32972_clext)
            t32974_ar = t32791_g(t32961_a)
            t32975_c = t17493_g(t32974_ar, l32971_claLR)
            t32963_m = _C179(l32970_j, t32975_c, t32973_c)
            t32964_md = true
        end
    end
    if !t32964_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t32963_m
end
function t32959_g(t32976_a)
    @nospecialize t32976_a
    return (t32977_a) -> begin
    @nospecialize t32977_a
        return t32959_g(t32976_a, t32977_a)
end
end
function t32960_g(t32978_a, t32979_a)
    @nospecialize t32978_a
    @nospecialize t32979_a
    l32980_iv = getfield((t32979_a), 1)
    l32981_matLR = getfield((t32979_a), 2)
    l32982_lmext = getfield((t32979_a), 3)
    t32983_tp = t32959_g(t32978_a, l32982_lmext)
    t32984_ar = t32794_g(t32978_a)
    t32985_tp = t17493_g(t32984_ar, l32981_matLR)
    t32986_tp = t32950_g(t32978_a, l32980_iv)
    return (t32986_tp, t32985_tp, t32983_tp)
end
function t32960_g(t32987_a)
    @nospecialize t32987_a
    return (t32988_a) -> begin
    @nospecialize t32988_a
        return t32960_g(t32987_a, t32988_a)
end
end
function t32989_g(t32991_a)
    @nospecialize t32991_a
    t32992_m = nothing
    t32993_md = false
    if !t32993_md
        l32994_claL = nothing
        l32995_claR = nothing
        l32996_claC = nothing
        if ((t32991_a) isa _C178)
            l32994_claL = getfield((getfield((t32991_a), :f1)), 1)
            l32995_claR = getfield((getfield((t32991_a), :f1)), 2)
            l32996_claC = getfield((t32991_a), :f2)
            t32997_tp = ml_list_rev_append(l32994_claL, l32995_claR)
            t32992_m = (t32997_tp, l32996_claC)
            t32993_md = true
        end
    end
    if !t32993_md
        l32998_j = nothing
        l32999_claL = nothing
        l33000_claR = nothing
        l33001_clext = nothing
        if ((t32991_a) isa _C179)
            l32998_j = getfield((t32991_a), :f1)
            l32999_claL = getfield((getfield((t32991_a), :f2)), 1)
            l33000_claR = getfield((getfield((t32991_a), :f2)), 2)
            l33001_clext = getfield((t32991_a), :f3)
            t33002_lv = t32990_g(l33001_clext)
            l33003_matB = getfield((t33002_lv), 1)
            l33004_matC = getfield((t33002_lv), 2)
            l33005_claLR = ml_list_rev_append(l32999_claL, l33000_claR)
            t33006_tp = ml_append_list(l33003_matB, l33005_claLR)
            t32992_m = (t33006_tp, PCons(_C171((l32998_j, l33004_matC)), l33005_claLR))
            t32993_md = true
        end
    end
    if !t32993_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t32992_m
end
function t32990_g(t33007_a)
    @nospecialize t33007_a
    l33008_iv = getfield((t33007_a), 1)
    l33009_matL = getfield((getfield((t33007_a), 2)), 1)
    l33010_matR = getfield((getfield((t33007_a), 2)), 2)
    l33011_lmext = getfield((t33007_a), 3)
    t33012_lv = t32989_g(l33011_lmext)
    l33013_claB = getfield((t33012_lv), 1)
    l33014_claC = getfield((t33012_lv), 2)
    t33015_c = ml_list_rev_append(l33009_matL, l33010_matR)
    t33016_tp = PCons((l33008_iv, l33014_claC), t33015_c)
    return (l33013_claB, t33016_tp)
end
function t33017_g(t33019_a)
    @nospecialize t33019_a
    t33020_m = nothing
    t33021_md = false
    if !t33021_md
        l33022_claB = nothing
        l33023_claC = nothing
        if ((t33019_a) isa _C178)
            l33022_claB = getfield((t33019_a), :f1)
            l33023_claC = getfield((t33019_a), :f2)
            t33020_m = (l33022_claB, l33023_claC)
            t33021_md = true
        end
    end
    if !t33021_md
        l33024_clext = nothing
        if ((t33019_a) isa _C179)
            l33024_clext = getfield((t33019_a), :f3)
            t33020_m = t33018_g(l33024_clext)
            t33021_md = true
        end
    end
    if !t33021_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t33020_m
end
function t33018_g(t33025_a)
    @nospecialize t33025_a
    l33026_lmext = getfield((t33025_a), 3)
    return t33017_g(l33026_lmext)
end
function t33027_g(t33029_a, t33030_a)
    @nospecialize t33029_a
    @nospecialize t33030_a
    l33031_iv = getfield((t33030_a), 1)
    l33032_c = getfield((t33030_a), 2)
    t33036_ar = ((ml_curried(ml_list_map, 2)))((t33033_a) -> begin
    @nospecialize t33033_a
        l33034_lit = getfield((t33033_a), 1)
        l33035_lmext = getfield((t33033_a), 2)
    return (l33034_lit, (l33031_iv, t33029_a, l33035_lmext))
end)
    t33042_ar = ((t17584_g))((t33037_a) -> begin
    @nospecialize t33037_a
        l33038_lm = getfield((t33037_a), 1)
        l33039_claLR = getfield((t33037_a), 2)
        t33040_ar = ((t33028_g))(l33039_claLR)
    return t32515_g((t33041_a) -> begin
    @nospecialize t33041_a
    return PCons((t33041_a, _C178(l33039_claLR, l33032_c)), NIL)
end, t33040_ar, l33038_lm)
end)
    t33043_ar = t17507_g(l33032_c)
    t33044_ar = t320_g(t33043_ar, t33042_ar)
    return t320_g(t33044_ar, t33036_ar)
end
function t33027_g(t33045_a)
    @nospecialize t33045_a
    return (t33046_a) -> begin
    @nospecialize t33046_a
        return t33027_g(t33045_a, t33046_a)
end
end
function t33028_g(t33047_a, t33048_a)
    @nospecialize t33047_a
    @nospecialize t33048_a
    l33049_j = getfield((t33048_a), 1)
    l33050_mat = getfield((t33048_a), 2)
    t33054_ar = ((ml_curried(ml_list_map, 2)))((t33051_a) -> begin
    @nospecialize t33051_a
        l33052_lit = getfield((t33051_a), 1)
        l33053_claext = getfield((t33051_a), 2)
    return (l33052_lit, _C179(l33049_j, t33047_a, l33053_claext))
end)
    t33058_ar = ((t17584_g))((t33055_a) -> begin
    @nospecialize t33055_a
        l33056_cla = getfield((t33055_a), 1)
        l33057_matLR = getfield((t33055_a), 2)
    return t33027_g(l33057_matLR, l33056_cla)
end)
    t33059_ar = t17507_g(l33050_mat)
    t33060_ar = t320_g(t33059_ar, t33058_ar)
    return t320_g(t33060_ar, t33054_ar)
end
function t33028_g(t33061_a)
    @nospecialize t33061_a
    return (t33062_a) -> begin
    @nospecialize t33062_a
        return t33028_g(t33061_a, t33062_a)
end
end
function t33063_g(t33064_a)
    @nospecialize t33064_a
    t33068_ar = ((t17584_g))((t33065_a) -> begin
    @nospecialize t33065_a
        l33066_cla = getfield((t33065_a), 1)
        l33067_matLR = getfield((t33065_a), 2)
    return t33027_g(l33067_matLR, l33066_cla)
end)
    t33069_ar = t17507_g(t33064_a)
    return t320_g(t33069_ar, t33068_ar)
end
# source thecops.ml:1060:873972
const t33070_g = let
    ml_hashtbl_create(10000)
end
function t33071_g(t33072_a, t33073_a)
    @nospecialize t33072_a
    @nospecialize t33073_a
    l33074_p = getfield((getfield((t33073_a), 1)), 1)
    l33075_a = getfield((getfield((t33073_a), 1)), 2)
    l33076_clext = getfield((t33073_a), 2)
    t33077_ar = t32990_g(l33076_clext)
    l33078_matC = ml_snd(t33077_ar)
    t33079_ar = t32597_g(-1, l33078_matC)
    l33080_off = ml_iadd(1, t33079_ar)
    t33081_ar = t33018_g(l33076_clext)
    t33082_ar = t320_g(t33081_ar, ml_snd)
    l33083_ground = t320_g(t33082_ar, t32626_g)
    l33084_v = (l33076_clext, l33075_a, l33083_ground, l33080_off)
    t33085_tryr = nothing
    try
        t33087_ar = (((ml_curried(ml_hashtbl_replace, 3)))(t33072_a))(l33074_p)
        t33089_ar = ml_hashtbl_find(t33072_a, l33074_p)
        t33090_ar = t320_g(t33089_ar, (t33088_a) -> begin
    @nospecialize t33088_a
    return PCons(l33084_v, t33088_a)
end)
        t33085_tryr = t320_g(t33090_ar, t33087_ar)
    catch t33091_exn
        if !(t33091_exn isa MLException); rethrow(); end
        t33086_tryd = false
        if !t33086_tryd
            if ((t33091_exn) isa Not_found)
                t33085_tryr = ml_hashtbl_add(t33072_a, l33074_p, PCons(l33084_v, NIL))
                t33086_tryd = true
            end
        end
        if !t33086_tryd; rethrow(); end
    end
    return t33085_tryr
end
function t33071_g(t33092_a)
    @nospecialize t33092_a
    return (t33093_a) -> begin
    @nospecialize t33093_a
        return t33071_g(t33092_a, t33093_a)
end
end
function t33094_g(t33095_a)
    @nospecialize t33095_a
    l33096_predb = t33063_g(t33095_a)
    t33097_disc = ml_hashtbl_clear(t33070_g)
    t33098_ar = ml_list_rev(l33096_predb)
    t33099_ar = ((t33071_g))(t33070_g)
    return ml_list_iter(t33099_ar, t33098_ar)
end
function t33100_g(t33101_a)
    @nospecialize t33101_a
    t33102_tryr = nothing
    try
        t33104_ar = ml_fst(t33101_a)
        t33102_tryr = ml_hashtbl_find(t33070_g, t33104_ar)
    catch t33105_exn
        if !(t33105_exn isa MLException); rethrow(); end
        t33103_tryd = false
        if !t33103_tryd
            if ((t33105_exn) isa Not_found)
                t33102_tryr = NIL
                t33103_tryd = true
            end
        end
        if !t33103_tryd; rethrow(); end
    end
    return t33102_tryr
end
# source thecops.ml:1093:875192
function t33106_g(t33107_a, t33108_a, t33109_a)
    @nospecialize t33107_a
    @nospecialize t33108_a
    @nospecialize t33109_a
    l33110_sub = getfield((t33107_a), 1)
    l33111_off = getfield((t33107_a), 2)
    t33112_tryr = nothing
    try
        t33114_ar = ml_list_map(t31201_g, t33109_a)
        t33115_ar = ml_list_map(t31201_g, t33108_a)
        t33116_tp = t31735_g(l33110_sub, t33115_ar, t33114_ar)
        t33117_c = (t33116_tp, l33111_off)
        t33112_tryr = Some(t33117_c)
    catch t33118_exn
        if !(t33118_exn isa MLException); rethrow(); end
        t33113_tryd = false
        if !t33113_tryd
            if ((t33118_exn) isa _E160)
                t33112_tryr = nothing
                t33113_tryd = true
            end
        end
        if !t33113_tryd; rethrow(); end
    end
    return t33112_tryr
end
function t33106_g(t33119_a)
    @nospecialize t33119_a
    return (t33120_a) -> begin
    @nospecialize t33120_a
        return (t33121_a) -> begin
    @nospecialize t33121_a
        return t33106_g(t33119_a, t33120_a, t33121_a)
end
end
end
function t33122_g(t33123_a, t33124_a, t33125_a)
    @nospecialize t33123_a
    @nospecialize t33124_a
    @nospecialize t33125_a
    l33126_sub = getfield((t33123_a), 1)
    l33127_off = getfield((t33123_a), 2)
    l33128_clext = getfield((t33125_a), 1)
    l33129_args2 = getfield((t33125_a), 2)
    l33130_vars = getfield((t33125_a), 4)
    t33131_tryr = nothing
    try
        t33133_ifr = nothing
        if (ml_eq(l33130_vars, 0))
            t33134_tp = t31735_g(l33126_sub, t33124_a, l33129_args2)
            t33135_tp = (t33134_tp, l33127_off)
            t33133_ifr = (t33135_tp, l33128_clext)
        else
            t33136_tp = t32960_g(l33127_off, l33128_clext)
            t33137_tp = ml_iadd(l33127_off, l33130_vars)
            t33138_tp = t31802_g(l33127_off, l33126_sub, t33124_a, l33129_args2)
            t33139_tp = (t33138_tp, t33137_tp)
            t33133_ifr = (t33139_tp, t33136_tp)
        end
        t33140_c = t33133_ifr
        t33131_tryr = Some(t33140_c)
    catch t33141_exn
        if !(t33141_exn isa MLException); rethrow(); end
        t33132_tryd = false
        if !t33132_tryd
            if ((t33141_exn) isa _E160)
                t33131_tryr = nothing
                t33132_tryd = true
            end
        end
        if !t33132_tryd; rethrow(); end
    end
    return t33131_tryr
end
function t33122_g(t33142_a)
    @nospecialize t33142_a
    return (t33143_a) -> begin
    @nospecialize t33143_a
        return (t33144_a) -> begin
    @nospecialize t33144_a
        return t33122_g(t33142_a, t33143_a, t33144_a)
end
end
end
function t33145_g(t33146_a, t33147_a)
    @nospecialize t33146_a
    @nospecialize t33147_a
    t33148_cell = MLRef(nothing)
    t33148_cell[] = (t33149_a) -> begin
    @nospecialize t33149_a
        return (t33150_a) -> begin
    @nospecialize t33150_a
            t33151_m = nothing
            t33152_md = false
            if !t33152_md
                l33154_x = nothing
                l33153_xs = nothing
                if ((t33150_a) isa PCons)
                    l33154_x = getfield((t33150_a), :head)
                    l33153_xs = getfield((t33150_a), :tail)
                    t33155_scrut = ((t33146_a))(l33154_x)
                    t33156_m = nothing
                    t33157_md = false
                    if !t33157_md
                        l33158_y = nothing
                        if ((t33155_scrut) isa Some)
                            l33158_y = getfield((t33155_scrut), :value)
                            t33156_m = (l33158_y, (t33159_a) -> begin
    @nospecialize t33159_a
    return ml_list_rev_append(t33149_a, PCons(t33159_a, l33153_xs))
end)
                            t33157_md = true
                        end
                    end
                    if !t33157_md
                        if ((t33155_scrut) === nothing)
                            t33156_m = (((t33148_cell[]))(PCons(l33154_x, t33149_a)))(l33153_xs)
                            t33157_md = true
                        end
                    end
                    if !t33157_md
                        throw(Match_failure("thecops.ml", 1119, 15))
                    end
                    t33151_m = t33156_m
                    t33152_md = true
                end
            end
            if !t33152_md
                if ((t33150_a) isa PNil)
                    t33151_m = ml_failwith("pick: no element found")
                    t33152_md = true
                end
            end
            if !t33152_md
                throw(Match_failure("_none_", 1, -1))
            end
    return t33151_m
end
end
    return (((t33148_cell[]))(NIL))(t33147_a)
end
function t33145_g(t33160_a)
    @nospecialize t33160_a
    return (t33161_a) -> begin
    @nospecialize t33161_a
        return t33145_g(t33160_a, t33161_a)
end
end
function t33162_g(t33163_a, t33164_a)
    @nospecialize t33163_a
    @nospecialize t33164_a
    l33168_c = t33164_a
    l33165_j = getfield((getfield((getfield((t33164_a), 1)), 1)), 1)
    l33166_k = getfield((getfield((getfield((t33164_a), 1)), 1)), 2)
    l33167_v = getfield((getfield((t33164_a), 1)), 2)
    t33169_ifr = nothing
    if (ml_eq(t33163_a, l33165_j))
        t33169_ifr = Some(l33168_c)
    else
        t33169_ifr = nothing
    end
    return t33169_ifr
end
function t33162_g(t33170_a)
    @nospecialize t33170_a
    return (t33171_a) -> begin
    @nospecialize t33171_a
        return t33162_g(t33170_a, t33171_a)
end
end
function t33172_g(t33173_a, t33174_a)
    @nospecialize t33173_a
    @nospecialize t33174_a
    t33175_m = nothing
    t33176_md = false
    if !t33176_md
        if ((t33174_a) isa _C170)
            t33175_m = nothing
            t33176_md = true
        end
    end
    if !t33176_md
        l33179_m = nothing
        l33177_j = nothing
        l33178_k = nothing
        if ((t33174_a) isa _C171)
            l33179_m = getfield((t33174_a), :f1)
            l33177_j = getfield((getfield((getfield((t33174_a), :f1)), 1)), 1)
            l33178_k = getfield((getfield((getfield((t33174_a), :f1)), 1)), 2)
            t33180_ifr = nothing
            if (ml_eq(t33173_a, l33177_j))
                t33180_ifr = Some(l33179_m)
            else
                t33180_ifr = nothing
            end
            t33175_m = t33180_ifr
            t33176_md = true
        end
    end
    if !t33176_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t33175_m
end
function t33172_g(t33181_a)
    @nospecialize t33181_a
    return (t33182_a) -> begin
    @nospecialize t33182_a
        return t33172_g(t33181_a, t33182_a)
end
end
function t33183_g(t33184_a, t33185_a)
    @nospecialize t33184_a
    @nospecialize t33185_a
    t33186_ar = t17669_g(t33184_a, t33185_a)
    t33187_ar = ml_list_length(t33186_ar)
    return ml_eq(t33187_ar, 1)
end
function t33183_g(t33188_a)
    @nospecialize t33188_a
    return (t33189_a) -> begin
    @nospecialize t33189_a
        return t33183_g(t33188_a, t33189_a)
end
end
function t33190_g(t33191_a, t33192_a, t33193_a, t33194_a, t33195_a)
    @nospecialize t33191_a
    @nospecialize t33192_a
    @nospecialize t33193_a
    @nospecialize t33194_a
    @nospecialize t33195_a
    l33199_clext = t33193_a
    l33196_i = getfield((getfield((t33193_a), 1)), 1)
    l33197_v = getfield((getfield((t33193_a), 1)), 2)
    l33198_lmext = getfield((t33193_a), 3)
    t33200_ar = ((t33162_g))(l33196_i)
    if !(t33183_g(t33200_ar, t33194_a)); ml_assert_failure("thecops.ml", 1133); end
    t33201_disc = nothing
    t33202_ar = ml_list_length(t33195_a)
    if !(ml_eq(t33202_ar, t33191_a)); ml_assert_failure("thecops.ml", 1134); end
    t33203_disc = nothing
    t33204_ar = ((t33162_g))(l33196_i)
    t33205_lv = t33145_g(t33204_ar, t33194_a)
    l33206_i = getfield((getfield((getfield((getfield((t33205_lv), 1)), 1)), 1)), 1)
    l33207_k1 = getfield((getfield((getfield((getfield((t33205_lv), 1)), 1)), 1)), 2)
    l33208_v1 = getfield((getfield((getfield((t33205_lv), 1)), 1)), 2)
    l33209_cla1 = getfield((getfield((t33205_lv), 1)), 2)
    l33210_miAB = getfield((t33205_lv), 2)
    l33241_alt1 = (t33211_a) -> begin
    @nospecialize t33211_a
        t33212_scrut = l33198_lmext
        t33213_m = nothing
        t33214_md = false
        if !t33214_md
            l33215_j = nothing
            l33216_clext_ = nothing
            if ((t33212_scrut) isa _C179)
                l33215_j = getfield((t33212_scrut), :f1)
                l33216_clext_ = getfield((t33212_scrut), :f3)
                if (ml_list_mem((l33215_j, l33207_k1), t33195_a))
                    t33217_scrut = t33106_g(t33192_a, l33197_v, l33208_v1)
                    t33218_m = nothing
                    t33219_md = false
                    if !t33219_md
                        if ((t33217_scrut) === nothing)
                            t33218_m = t31027_g
                            t33219_md = true
                        end
                    end
                    if !t33219_md
                        l33220_sub2 = nothing
                        if ((t33217_scrut) isa Some)
                            l33220_sub2 = getfield((t33217_scrut), :value)
                            t33221_ar = ((t33172_g))(l33215_j)
                            t33222_lv = t33145_g(t33221_ar, l33209_cla1)
                            l33223_j = getfield((getfield((getfield((t33222_lv), 1)), 1)), 1)
                            l33224_k1_ = getfield((getfield((getfield((t33222_lv), 1)), 1)), 2)
                            l33225_mi2 = getfield((getfield((t33222_lv), 1)), 2)
                            l33226_claDE = getfield((t33222_lv), 2)
                            t33227_ar = ((t33172_g))(l33223_j)
                            if !(t33183_g(t33227_ar, l33209_cla1)); ml_assert_failure("thecops.ml", 1141); end
                            t33228_disc = nothing
                            if !(ml_eq(l33207_k1, l33224_k1_)); ml_assert_failure("thecops.ml", 1142); end
                            t33229_disc = nothing
                            t33239_ar = ((t31079_g))((t33230_a) -> begin
    @nospecialize t33230_a
                                l33231_sub3 = getfield((t33230_a), 1)
                                l33232_prefix = getfield((getfield((t33230_a), 2)), 1)
                                l33233_postfix = getfield((getfield((t33230_a), 2)), 2)
                                l33234_claB1 = getfield((t33230_a), 3)
                                l33235_mi3 = getfield((t33230_a), 4)
                                t33236_tp = ((l33226_claDE))(_C171(((l33223_j, l33207_k1), l33235_mi3)))
                                t33237_ar = (((l33206_i, l33207_k1), l33208_v1), t33236_tp)
                                t33238_tp = ((l33210_miAB))(t33237_ar)
    return (l33231_sub3, (PCons(((l33206_i, l33208_v1), l33223_j), l33232_prefix), l33233_postfix), l33234_claB1, t33238_tp)
end)
                            t33240_ar = t33190_g(t33191_a, l33220_sub2, l33216_clext_, l33225_mi2, t33195_a)
                            t33218_m = t320_g(t33240_ar, t33239_ar)
                            t33219_md = true
                        end
                    end
                    if !t33219_md
                        throw(Match_failure("thecops.ml", 1139, 6))
                    end
                    t33213_m = t33218_m
                    t33214_md = true
                end
            end
        end
        if !t33214_md
            t33213_m = t31027_g
            t33214_md = true
        end
        if !t33214_md
            throw(Match_failure("thecops.ml", 1138, 4))
        end
    return t33213_m
end
    l33256_alt2 = (t33242_a) -> begin
    @nospecialize t33242_a
        t33243_bl = ml_list_mem((l33206_i, l33207_k1), t33195_a)
        t33244_br = false
        if t33243_bl
            t33244_br = ml_eq(l33197_v, NIL)
        end
        t33245_ifr = nothing
        if (t33244_br)
            t33245_ifr = t31027_g
        else
            t33246_lv = t32989_g(l33198_lmext)
            l33247_claB = getfield((t33246_lv), 1)
            l33248_claC = getfield((t33246_lv), 2)
            l33251_index = (t33249_a) -> begin
    @nospecialize t33249_a
                t33250_tp = (((t32709_g))(t33191_a))(t33249_a)
    return (((l33206_i, t33191_a), l33197_v), t33250_tp)
end
            t33252_ar = ((l33251_index))(l33248_claC)
            t33253_tp = ((l33210_miAB))(t33252_ar)
            t33254_tp = ((l33251_index))(l33247_claB)
            t33255_ar = (t33192_a, (NIL, l33199_clext), t33254_tp, t33253_tp)
            t33245_ifr = t31029_g(t33255_ar, t31027_g)
        end
    return t33245_ifr
end
    t33257_ar = t31169_g(l33256_alt2)
    t33258_ar = t31169_g(l33241_alt1)
    return t31038_g(t33258_ar, t33257_ar)
end
function t33190_g(t33259_a)
    @nospecialize t33259_a
    return (t33260_a) -> begin
    @nospecialize t33260_a
        return (t33261_a) -> begin
    @nospecialize t33261_a
        return (t33262_a) -> begin
    @nospecialize t33262_a
        return (t33263_a) -> begin
    @nospecialize t33263_a
        return t33190_g(t33259_a, t33260_a, t33261_a, t33262_a, t33263_a)
end
end
end
end
end
function t33264_g(t33265_a, t33266_a, t33267_a)
    @nospecialize t33265_a
    @nospecialize t33266_a
    @nospecialize t33267_a
    t33268_ifr = nothing
    if (t33265_a)
        t33268_ifr = t31179_g(t33266_a, t33267_a)
    else
        t33268_ifr = t31038_g(t33266_a, t33267_a)
    end
    return t33268_ifr
end
function t33264_g(t33269_a)
    @nospecialize t33269_a
    return (t33270_a) -> begin
    @nospecialize t33270_a
        return (t33271_a) -> begin
    @nospecialize t33271_a
        return t33264_g(t33269_a, t33270_a, t33271_a)
end
end
end
function t33272_g(t33276_a, t33277_a, t33278_a, t33279_a)
    @nospecialize t33276_a
    @nospecialize t33277_a
    @nospecialize t33278_a
    @nospecialize t33279_a
    l33280_mi = getfield((t33278_a), 1)
    l33281_path = getfield((t33278_a), 2)
    l33282_pi = getfield((t33278_a), 3)
    l33283_lem = getfield((t33278_a), 4)
    l33284_lim = getfield((t33278_a), 5)
    t33285_ifr = nothing
    if (ml_deref(t17462_g))
        t33286_ar = ml_fst(t33277_a)
        t33287_ar = t31914_g(t33286_ar, t33279_a)
        t33288_fa = ((t31386_g))(t33287_ar)
        t33285_ifr = ml_format_printf_tokens(((:lit, "Lit: "), (:str, 0, -1), (:char, UInt8(10)), (:flush,)), (t33288_fa,))
    end
    t33289_disc = t33285_ifr
    t33290_ifr = nothing
    if (ml_deref(t17462_g))
        t33291_fa = ((t31387_g))(l33281_path)
        t33290_ifr = ml_format_printf_tokens(((:lit, "Path: "), (:str, 0, -1), (:char, UInt8(10)), (:flush,)), (t33291_fa,))
    end
    t33292_disc = t33290_ifr
    t33293_ifr = nothing
    if (ml_deref(t17462_g))
        t33294_fa = ((t31387_g))(l33283_lem)
        t33293_ifr = ml_format_printf_tokens(((:lit, "Lemmas: "), (:str, 0, -1), (:char, UInt8(10)), (:flush,)), (t33294_fa,))
    end
    t33295_disc = t33293_ifr
    l33296_neglit = t31203_g(t33279_a)
    t33297_lazy = ml_lazy(() -> begin
        return ml_list_length(l33282_pi)
    end)
    l33298_k = t33297_lazy
    t33299_ar = (((t31952_g))(t33277_a))(t33279_a)
    t33300_ifr = nothing
    if (ml_list_exists(t33299_ar, l33283_lem))
        t33301_ifr = nothing
        if (ml_deref(t17462_g))
            t33301_ifr = ml_format_printf_tokens(((:lit, "lemma\n"), (:flush,)), ())
        end
        t33302_disc = t33301_ifr
        t33300_ifr = t31029_g((t33277_a, l33283_lem, _Cs173), t31027_g)
    else
        t33300_ifr = t31027_g
    end
    l33303_lemmas = t33300_ifr
    t33314_ar = ((t31125_g))((t33304_a) -> begin
    @nospecialize t33304_a
        t33305_ifr = nothing
        if (ml_deref(t17462_g))
            t33306_fa = ((t31386_g))(t33304_a)
            t33305_ifr = ml_format_printf_tokens(((:lit, "Reduction try "), (:str, 0, -1), (:char, UInt8(10)), (:flush,)), (t33306_fa,))
        end
        t33307_disc = t33305_ifr
        t33308_scrut = t31961_g(t33277_a, l33296_neglit, t33304_a)
        t33309_m = nothing
        t33310_md = false
        if !t33310_md
            l33311_sub1 = nothing
            if ((t33308_scrut) isa Some)
                l33311_sub1 = getfield((t33308_scrut), :value)
                t33312_ifr = nothing
                if (ml_deref(t17462_g))
                    t33312_ifr = ml_format_printf_tokens(((:lit, "Reduction works\n"), (:flush,)), ())
                end
                t33313_disc = t33312_ifr
                t33309_m = Some((l33311_sub1, l33283_lem, _Cs175))
                t33310_md = true
            end
        end
        if !t33310_md
            if ((t33308_scrut) === nothing)
                t33309_m = nothing
                t33310_md = true
            end
        end
        if !t33310_md
            throw(Match_failure("thecops.ml", 1174, 6))
        end
    return t33309_m
end)
    t33315_ar = t31050_g(l33281_path)
    l33316_reductions = t320_g(t33315_ar, t33314_ar)
    t33367_ar = ((t31148_g))((t33317_a) -> begin
    @nospecialize t33317_a
        l33321_contra = t33317_a
        l33318_args = getfield((t33317_a), 2)
        l33319_ground = getfield((t33317_a), 3)
        l33320_vars = getfield((t33317_a), 4)
        t33322_ifr = nothing
        if (ml_deref(t17462_g))
            t33323_ar = ml_list_map(t31385_g, l33318_args)
            t33324_fa = ml_string_concat_list(",", t33323_ar)
            t33325_ar = ml_fst(t33277_a)
            t33326_ar = t31914_g(t33325_ar, t33279_a)
            t33327_fa = ((t31386_g))(t33326_ar)
            t33322_ifr = ml_format_printf_tokens(((:lit, "Extension try (for lit "), (:str, 0, -1), (:lit, ", args ("), (:str, 0, -1), (:lit, "), lim "), (:int, :d, 0, -1), (:lit, ", vars "), (:int, :d, 0, -1), (:lit, ")\n"), (:flush,)), (t33327_fa, t33324_fa, l33284_lim, l33320_vars))
        end
        t33328_disc = t33322_ifr
        t33329_bl = ml_lt(l33284_lim, 0)
        t33330_br = false
        if t33329_bl
            t33330_br = ml_not(l33319_ground)
        end
        t33331_ifr = nothing
        if (t33330_br)
            t33331_ifr = t31027_g
        else
            t33332_ar = ml_snd(t33279_a)
            t33333_scrut = t33122_g(t33277_a, t33332_ar, l33321_contra)
            t33334_m = nothing
            t33335_md = false
            if !t33335_md
                l33336_sub1 = nothing
                l33337_clext = nothing
                if ((t33333_scrut) isa Some)
                    l33336_sub1 = getfield((getfield((t33333_scrut), :value)), 1)
                    l33337_clext = getfield((getfield((t33333_scrut), :value)), 2)
                    t33338_ifr = nothing
                    if (ml_deref(t17462_g))
                        t33339_ar = ml_fst(l33336_sub1)
                        t33340_ar = t31914_g(t33339_ar, t33279_a)
                        t33341_fa = ((t31386_g))(t33340_ar)
                        t33338_ifr = ml_format_printf_tokens(((:lit, "Extension works (for lit "), (:str, 0, -1), (:lit, ", lim "), (:int, :d, 0, -1), (:lit, ")\n"), (:flush,)), (t33341_fa, l33284_lim))
                    end
                    t33342_disc = t33338_ifr
                    t33343_ifr = nothing
                    if (ml_deref(t17462_g))
                        t33344_fa = ml_snd(l33336_sub1)
                        t33345_fa = ml_snd(t33277_a)
                        t33343_ifr = ml_format_printf_tokens(((:lit, "Old/new offsets: "), (:int, :d, 0, -1), (:char, UInt8(47)), (:int, :d, 0, -1), (:char, UInt8(10)), (:flush,)), (t33345_fa, t33344_fa))
                    end
                    t33346_disc = t33343_ifr
                    t33364_ar = ((t31148_g))((t33347_a) -> begin
    @nospecialize t33347_a
                        l33348_sub2 = getfield((t33347_a), 1)
                        l33349_position = getfield((t33347_a), 2)
                        l33350_i = getfield((getfield((getfield((t33347_a), 3)), 1)), 1)
                        l33351_v = getfield((getfield((getfield((t33347_a), 3)), 1)), 2)
                        l33352_claB1 = getfield((getfield((t33347_a), 3)), 2)
                        l33353_mi1 = getfield((t33347_a), 4)
                        t33354_ifr = nothing
                        if (ml_deref(t17462_g))
                            t33355_fa = t32855_g(l33352_claB1)
                            t33354_ifr = ml_format_printf_tokens(((:lit, "Extension clause "), (:str, 0, -1), (:lit, " found\n"), (:flush,)), (t33355_fa,))
                        end
                        t33356_disc = t33354_ifr
                        t33360_ar = ((t31079_g))((t33357_a) -> begin
    @nospecialize t33357_a
                            l33358_sub3 = getfield((t33357_a), 1)
                            l33359_prfs = getfield((t33357_a), 2)
    return (l33358_sub3, PCons(t33279_a, l33283_lem), _C177(PCons(_C170(l33296_neglit), l33352_claB1), l33349_position, l33359_prfs))
end)
                        t33361_tp = ml_isub(l33284_lim, 1)
                        t33362_ar = (l33353_mi1, PCons(t33279_a, l33281_path), PCons(l33350_i, l33282_pi), l33283_lem, t33361_tp)
                        t33363_ar = t33275_g(t33276_a, l33348_sub2, t33362_ar, l33352_claB1)
    return t320_g(t33363_ar, t33360_ar)
end)
                    t33365_ar = ml_force(l33298_k)
                    t33366_ar = t33190_g(t33365_ar, l33336_sub1, l33337_clext, l33280_mi, l33282_pi)
                    t33334_m = t320_g(t33366_ar, t33364_ar)
                    t33335_md = true
                end
            end
            if !t33335_md
                if ((t33333_scrut) === nothing)
                    t33334_m = t31027_g
                    t33335_md = true
                end
            end
            if !t33335_md
                throw(Match_failure("thecops.ml", 1183, 11))
            end
            t33331_ifr = t33334_m
        end
    return t33331_ifr
end)
    t33368_ar = t33100_g(l33296_neglit)
    t33369_ar = t320_g(t33368_ar, t31050_g)
    l33370_extensions = t320_g(t33369_ar, t33367_ar)
    t33375_ar = ((t31079_g))((t33371_a) -> begin
    @nospecialize t33371_a
        l33372_sub1 = getfield((t33371_a), 1)
        l33373_lem1 = getfield((t33371_a), 2)
        l33374_prf1 = getfield((t33371_a), 3)
    return (l33372_sub1, l33373_lem1, (_C170(t33279_a), l33374_prf1))
end)
    t33376_ar = t33264_g(getfield((t33276_a), :f3), l33370_extensions, t31027_g)
    t33377_ar = t33264_g(getfield((t33276_a), :f2), l33316_reductions, t33376_ar)
    t33378_ar = t33264_g(getfield((t33276_a), :f1), l33303_lemmas, t33377_ar)
    t33379_ar = ml_fst(t33277_a)
    t33380_ar = t31941_g(t33379_ar, t33279_a)
    t33381_ar = t33264_g(t33380_ar, t33378_ar, t31027_g)
    return t320_g(t33381_ar, t33375_ar)
end
function t33272_g(t33382_a)
    @nospecialize t33382_a
    return (t33383_a) -> begin
    @nospecialize t33383_a
        return (t33384_a) -> begin
    @nospecialize t33384_a
        return (t33385_a) -> begin
    @nospecialize t33385_a
        return t33272_g(t33382_a, t33383_a, t33384_a, t33385_a)
end
end
end
end
function t33273_g(t33386_a, t33387_a, t33388_a, t33389_a)
    @nospecialize t33386_a
    @nospecialize t33387_a
    @nospecialize t33388_a
    @nospecialize t33389_a
    l33390_mi = getfield((t33388_a), 1)
    l33391_path = getfield((t33388_a), 2)
    l33392_pi = getfield((t33388_a), 3)
    l33393_lem = getfield((t33388_a), 4)
    l33394_lim = getfield((t33388_a), 5)
    l33395_j = getfield((t33389_a), 1)
    l33396_mat1 = getfield((t33389_a), 2)
    t33397_ifr = nothing
    if (ml_deref(t17462_g))
        t33397_ifr = ml_format_printf_tokens(((:lit, "prove_mat\n"), (:flush,)), ())
    end
    t33398_disc = t33397_ifr
    t33411_ar = ((t31148_g))((t33399_a) -> begin
    @nospecialize t33399_a
        l33401_idx = getfield((t33399_a), 1)
        l33400_i = getfield((getfield((t33399_a), 1)), 1)
        l33402_cla1 = getfield((t33399_a), 2)
        t33403_ifr = nothing
        if (ml_deref(t17462_g))
            t33404_fa = t32855_g(l33402_cla1)
            t33403_ifr = ml_format_printf_tokens(((:lit, "Decomposition chose: "), (:str, 0, -1), (:char, UInt8(10)), (:flush,)), (t33404_fa,))
        end
        t33405_disc = t33403_ifr
        t33409_ar = ((t31079_g))((t33406_a) -> begin
    @nospecialize t33406_a
            l33407_sub1 = getfield((t33406_a), 1)
            l33408_prf1 = getfield((t33406_a), 2)
    return (l33407_sub1, l33393_lem, (_C171((l33395_j, l33396_mat1)), _C176(l33402_cla1, l33401_idx, l33408_prf1)))
end)
        t33410_ar = t33275_g(t33386_a, t33387_a, (l33390_mi, l33391_path, PCons(l33400_i, PCons(l33395_j, l33392_pi)), l33393_lem, l33394_lim), l33402_cla1)
    return t320_g(t33410_ar, t33409_ar)
end)
    t33412_ar = t31050_g(l33396_mat1)
    return t320_g(t33412_ar, t33411_ar)
end
function t33273_g(t33413_a)
    @nospecialize t33413_a
    return (t33414_a) -> begin
    @nospecialize t33414_a
        return (t33415_a) -> begin
    @nospecialize t33415_a
        return (t33416_a) -> begin
    @nospecialize t33416_a
        return t33273_g(t33413_a, t33414_a, t33415_a, t33416_a)
end
end
end
end
function t33274_g(t33417_a, t33418_a, t33419_a)
    @nospecialize t33417_a
    @nospecialize t33418_a
    @nospecialize t33419_a
    t33420_ar = ((((t33273_g))(t33417_a))(t33418_a))(t33419_a)
    t33421_ar = ((((t33272_g))(t33417_a))(t33418_a))(t33419_a)
    return (((t32515_g))(t33421_ar))(t33420_ar)
end
function t33274_g(t33422_a)
    @nospecialize t33422_a
    return (t33423_a) -> begin
    @nospecialize t33423_a
        return (t33424_a) -> begin
    @nospecialize t33424_a
        return t33274_g(t33422_a, t33423_a, t33424_a)
end
end
end
function t33275_g(t33425_a, t33426_a, t33427_a, t33428_a)
    @nospecialize t33425_a
    @nospecialize t33426_a
    @nospecialize t33427_a
    @nospecialize t33428_a
    l33429_mi = getfield((t33427_a), 1)
    l33430_path = getfield((t33427_a), 2)
    l33431_pi = getfield((t33427_a), 3)
    l33432_lem = getfield((t33427_a), 4)
    l33433_lim = getfield((t33427_a), 5)
    t33434_m = nothing
    t33435_md = false
    if !t33435_md
        l33437_lm = nothing
        l33436_cla = nothing
        if ((t33428_a) isa PCons)
            l33437_lm = getfield((t33428_a), :head)
            l33436_cla = getfield((t33428_a), :tail)
            l33440_check = ((ml_curried(ml_list_exists, 2)))((t33438_a) -> begin
    @nospecialize t33438_a
                t33439_ar = (((t31952_g))(t33426_a))(t33438_a)
    return ml_list_exists(t33439_ar, l33430_path)
end)
            t33441_ifr = nothing
            if (getfield((t33425_a), :f6))
                t33442_ar = t32535_g(PCons(l33437_lm, l33436_cla))
                t33441_ifr = ((l33440_check))(t33442_ar)
            else
                t33443_scrut = l33437_lm
                t33444_m = nothing
                t33445_md = false
                if !t33445_md
                    if ((t33443_scrut) isa _C171)
                        t33444_m = false
                        t33445_md = true
                    end
                end
                if !t33445_md
                    l33446_l = nothing
                    if ((t33443_scrut) isa _C170)
                        l33446_l = getfield((t33443_scrut), :f1)
                        t33447_c = t32535_g(l33436_cla)
                        t33448_ar = PCons(l33446_l, t33447_c)
                        t33444_m = ((l33440_check))(t33448_ar)
                        t33445_md = true
                    end
                end
                if !t33445_md
                    throw(Match_failure("thecops.ml", 1218, 11))
                end
                t33441_ifr = t33444_m
            end
            l33449_regularity = t33441_ifr
            t33450_ifr = nothing
            if (l33449_regularity)
                t33451_ifr = nothing
                if (ml_deref(t17462_g))
                    t33451_ifr = ml_format_printf_tokens(((:lit, "regularity\n"), (:flush,)), ())
                end
                t33452_disc = t33451_ifr
                t33450_ifr = t31027_g
            else
                t33462_ar = ((t31148_g))((t33453_a) -> begin
    @nospecialize t33453_a
                    l33454_sub1 = getfield((t33453_a), 1)
                    l33455_lem1 = getfield((t33453_a), 2)
                    l33456_prf1 = getfield((t33453_a), 3)
                    t33460_ar = ((t31079_g))((t33457_a) -> begin
    @nospecialize t33457_a
                        l33458_sub2 = getfield((t33457_a), 1)
                        l33459_prf2 = getfield((t33457_a), 2)
    return (l33458_sub2, PCons(l33456_prf1, l33459_prf2))
end)
                    t33461_ar = t33275_g(t33425_a, l33454_sub1, (l33429_mi, l33430_path, l33431_pi, l33455_lem1, l33433_lim), l33436_cla)
    return t320_g(t33461_ar, t33460_ar)
end)
                t33463_ar = (((((t33274_g))(t33425_a))(t33426_a))((l33429_mi, l33430_path, l33431_pi, l33432_lem, l33433_lim)))(l33437_lm)
                t33450_ifr = t320_g(t33463_ar, t33462_ar)
            end
            t33434_m = t33450_ifr
            t33435_md = true
        end
    end
    if !t33435_md
        if ((t33428_a) isa PNil)
            t33464_ifr = nothing
            if (ml_deref(t17462_g))
                t33464_ifr = ml_format_printf_tokens(((:lit, "axiom\n"), (:flush,)), ())
            end
            t33465_disc = t33464_ifr
            t33434_m = t31029_g((t33426_a, NIL), t31027_g)
            t33435_md = true
        end
    end
    if !t33435_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t33434_m
end
function t33275_g(t33466_a)
    @nospecialize t33466_a
    return (t33467_a) -> begin
    @nospecialize t33467_a
        return (t33468_a) -> begin
    @nospecialize t33468_a
        return (t33469_a) -> begin
    @nospecialize t33469_a
        return t33275_g(t33466_a, t33467_a, t33468_a, t33469_a)
end
end
end
end
# source thecops.ml:1234:881528
function t33470_g(t33471_a, t33472_a)
    @nospecialize t33471_a
    @nospecialize t33472_a
    t33473_ar = concl(t33471_a)
    t33474_ar = ((t2152_g))(t33473_ar)
    t33475_ar = ml_list_length(t33474_ar)
    t33476_ar = ml_list_length(t33472_a)
    if !(ml_eq(t33476_ar, t33475_ar)); ml_assert_failure("thecops.ml", 1246); end
    t33477_disc = nothing
    t33478_ar = ml_list_map(hyp, t33472_a)
    t33479_ar = concl(t33471_a)
    t33480_ar = ((t2152_g))(t33479_ar)
    if !(ml_list_for_all2(ml_curried(ml_list_mem, 2), t33480_ar, t33478_ar)); ml_assert_failure("thecops.ml", 1247); end
    t33481_disc = nothing
    t33482_ar = ml_list_hd(t33472_a)
    l33483_c = concl(t33482_ar)
    if !(ml_list_fold_left((t33484_a) -> begin
    @nospecialize t33484_a
        return (t33485_a) -> begin
    @nospecialize t33485_a
            t33486_bl = t33484_a
            t33487_br = false
            if t33486_bl
                t33488_ar = concl(t33485_a)
                t33487_br = ml_eq(t33488_ar, l33483_c)
            end
    return t33487_br
end
end, true, t33472_a)); ml_assert_failure("thecops.ml", 1249); end
    t33489_disc = nothing
    t33490_scrut = t33472_a
    t33491_m = nothing
    t33492_md = false
    if !t33492_md
        if ((t33490_scrut) isa PNil)
            t33491_m = ml_failwith("DISJ_CASES_LIST")
            t33492_md = true
        end
    end
    if !t33492_md
        l33493_p = nothing
        if (((t33490_scrut) isa PCons) && ((getfield((t33490_scrut), :tail)) isa PNil))
            l33493_p = getfield((t33490_scrut), :head)
            t33494_ar = concl(t33471_a)
            t33495_ar = (((t6650_g))(t33494_ar))(l33493_p)
            t33491_m = (((t6613_g))(t33495_ar))(t33471_a)
            t33492_md = true
        end
    end
    if !t33492_md
        l33497_p1 = nothing
        l33496_p2 = nothing
        if (((t33490_scrut) isa PCons) && (((getfield((t33490_scrut), :tail)) isa PCons) && ((getfield((getfield((t33490_scrut), :tail)), :tail)) isa PNil)))
            l33497_p1 = getfield((t33490_scrut), :head)
            l33496_p2 = getfield((getfield((t33490_scrut), :tail)), :head)
            t33491_m = ((((t7113_g))(t33471_a))(l33497_p1))(l33496_p2)
            t33492_md = true
        end
    end
    if !t33492_md
        l33499_p = nothing
        l33498_ps = nothing
        if ((t33490_scrut) isa PCons)
            l33499_p = getfield((t33490_scrut), :head)
            l33498_ps = getfield((t33490_scrut), :tail)
            t33500_ar = concl(t33471_a)
            t33501_ar = ((t2151_g))(t33500_ar)
            t33502_ar = ml_snd(t33501_ar)
            t33503_ar = ASSUME(t33502_ar)
            t33504_ar = t33470_g(t33503_ar, l33498_ps)
            t33491_m = ((((t7113_g))(t33471_a))(l33499_p))(t33504_ar)
            t33492_md = true
        end
    end
    if !t33492_md
        throw(Match_failure("thecops.ml", 1251, 2))
    end
    return t33491_m
end
function t33470_g(t33505_a)
    @nospecialize t33505_a
    return (t33506_a) -> begin
    @nospecialize t33506_a
        return t33470_g(t33505_a, t33506_a)
end
end
const t33507_evalres = let
    t33508_ar = t5809_g("c \\/ b \\/ a")
    t33509_ar = t5809_g("c ==> c \\/ b \\/ a")
    t33510_ar = ((t14044_g))(t33509_ar)
    t33511_c = t320_g(t33510_ar, t6678_g)
    t33512_c = PCons(t33511_c, NIL)
    t33513_ar = t5809_g("b ==> c \\/ b \\/ a")
    t33514_ar = ((t14044_g))(t33513_ar)
    t33515_c = t320_g(t33514_ar, t6678_g)
    t33516_c = PCons(t33515_c, t33512_c)
    t33517_ar = t5809_g("a ==> c \\/ b \\/ a")
    t33518_ar = ((t14044_g))(t33517_ar)
    t33519_c = t320_g(t33518_ar, t6678_g)
    t33520_ar = PCons(t33519_c, t33516_c)
    t33521_ar = t5809_g("a \\/ b \\/ c")
    t33522_ar = ASSUME(t33521_ar)
    t33523_ar = t33470_g(t33522_ar, t33520_ar)
    t33524_ar = t320_g(t33523_ar, concl)
    if !(ml_eq(t33524_ar, t33508_ar)); ml_assert_failure("thecops.ml", 1257); end
    t33525_d = nothing
    nothing
end
function t33526_g(t33527_a, t33528_a)
    @nospecialize t33527_a
    @nospecialize t33528_a
    t33529_tp = concl(t33528_a)
    t33530_tp = concl(t33527_a)
    t33531_lv = (t33530_tp, t33529_tp)
    l33532_xc = getfield((t33531_lv), 1)
    l33533_yc = getfield((t33531_lv), 2)
    t33534_ifr = nothing
    if (ml_deref(t17462_g))
        t33535_fa = ((t4041_g))(l33533_yc)
        t33536_fa = ((t4041_g))(l33532_xc)
        t33534_ifr = ml_format_printf_tokens(((:lit, "contra: "), (:str, 0, -1), (:lit, " with "), (:str, 0, -1), (:char, UInt8(10)), (:flush,)), (t33536_fa, t33535_fa))
    end
    t33537_disc = t33534_ifr
    t33538_bl = t2153_g(l33532_xc)
    t33539_br = false
    if t33538_bl
        t33540_ar = t2153_g(l33533_yc)
        t33539_br = ml_not(t33540_ar)
    end
    t33541_ifr = nothing
    if (t33539_br)
        t33542_ar = ((t7174_g))(t33527_a)
        t33541_ifr = (((t6613_g))(t33542_ar))(t33528_a)
    else
        t33543_bl = t2153_g(l33533_yc)
        t33544_br = false
        if t33543_bl
            t33545_ar = t2153_g(l33532_xc)
            t33544_br = ml_not(t33545_ar)
        end
        t33546_ifr = nothing
        if (t33544_br)
            t33547_ar = ((t7174_g))(t33528_a)
            t33546_ifr = (((t6613_g))(t33547_ar))(t33527_a)
        else
            t33546_ifr = ml_failwith("no contradiction found")
        end
        t33541_ifr = t33546_ifr
    end
    return t33541_ifr
end
function t33526_g(t33548_a)
    @nospecialize t33548_a
    return (t33549_a) -> begin
    @nospecialize t33549_a
        return t33526_g(t33548_a, t33549_a)
end
end
const t33550_evalres = let
    t33551_ar = t5809_g("F")
    t33552_ar = t5809_g("p:bool")
    t33553_ar = ASSUME(t33552_ar)
    t33554_ar = t5809_g("~p")
    t33555_ar = ASSUME(t33554_ar)
    t33556_ar = t33526_g(t33555_ar, t33553_ar)
    t33557_ar = concl(t33556_ar)
    if !(ml_eq(t33557_ar, t33551_ar)); ml_assert_failure("thecops.ml", 1270); end
    t33558_d = nothing
    nothing
end
const t33559_evalres = let
    t33560_ar = t5809_g("F")
    t33561_ar = t5809_g("~p")
    t33562_ar = ASSUME(t33561_ar)
    t33563_ar = t5809_g("p:bool")
    t33564_ar = ASSUME(t33563_ar)
    t33565_ar = t33526_g(t33564_ar, t33562_ar)
    t33566_ar = concl(t33565_ar)
    if !(ml_eq(t33566_ar, t33560_ar)); ml_assert_failure("thecops.ml", 1271); end
    t33567_d = nothing
    nothing
end
function t33568_g(t33569_a)
    @nospecialize t33569_a
    t33570_ifr = nothing
    if (t2153_g(t33569_a))
        t33570_ifr = t2161_g(t33569_a)
    else
        t33570_ifr = ((t7168_g))(t33569_a)
    end
    return t33570_ifr
end
function t33571_g(t33572_a, t33573_a)
    @nospecialize t33572_a
    @nospecialize t33573_a
    t33574_ifr = nothing
    if (ml_deref(t17462_g))
        t33575_ar = concl(t33573_a)
        t33576_fa = ((t4041_g))(t33575_ar)
        t33574_ifr = ml_format_printf_tokens(((:lit, "nth_disj "), (:int, :d, 0, -1), (:char, UInt8(32)), (:str, 0, -1), (:char, UInt8(10)), (:flush,)), (t33572_a, t33576_fa))
    end
    t33577_disc = t33574_ifr
    t33578_ar = t17517_g(t33572_a)
    t33579_ar = ((ml_curried(ml_list_map, 2)))(ASSUME)
    t33580_ar = concl(t33573_a)
    t33581_ar = t320_g(t33580_ar, t2152_g)
    t33582_ar = t320_g(t33581_ar, t33579_ar)
    return t320_g(t33582_ar, t33578_ar)
end
function t33571_g(t33583_a)
    @nospecialize t33583_a
    return (t33584_a) -> begin
    @nospecialize t33584_a
        return t33571_g(t33583_a, t33584_a)
end
end
function t33585_g(t33586_a, t33587_a)
    @nospecialize t33586_a
    @nospecialize t33587_a
    t33588_ifr = nothing
    if (ml_deref(t17462_g))
        t33589_ar = concl(t33587_a)
        t33590_fa = ((t4041_g))(t33589_ar)
        t33588_ifr = ml_format_printf_tokens(((:lit, "nth_conj "), (:int, :d, 0, -1), (:char, UInt8(32)), (:str, 0, -1), (:char, UInt8(10)), (:flush,)), (t33586_a, t33590_fa))
    end
    t33591_disc = t33588_ifr
    t33592_ar = ((t6609_g))(t33587_a)
    return ml_list_nth(t33592_ar, t33586_a)
end
function t33585_g(t33593_a)
    @nospecialize t33593_a
    return (t33594_a) -> begin
    @nospecialize t33594_a
        return t33585_g(t33593_a, t33594_a)
end
end
function t33595_g(t33596_a, t33597_a, t33598_a, t33599_a)
    @nospecialize t33596_a
    @nospecialize t33597_a
    @nospecialize t33598_a
    @nospecialize t33599_a
    l33600_ftm = t31906_g(t33597_a, _C32(t33599_a))
    t33601_tryr = nothing
    try
        t33601_tryr = t17842_g(t33596_a, t33598_a, l33600_ftm)
    catch t33603_exn
        if !(t33603_exn isa MLException); rethrow(); end
        t33602_tryd = false
        if !t33602_tryd
            l33604_e = nothing
            if ((t33603_exn) isa HolError)
                l33604_e = getfield((t33603_exn), :message)
                t33605_ar = ml_string_concat("inst_var: ", l33604_e)
                t33601_tryr = ml_failwith(t33605_ar)
                t33602_tryd = true
            end
        end
        if !t33602_tryd; rethrow(); end
    end
    return t33601_tryr
end
function t33595_g(t33606_a)
    @nospecialize t33606_a
    return (t33607_a) -> begin
    @nospecialize t33607_a
        return (t33608_a) -> begin
    @nospecialize t33608_a
        return (t33609_a) -> begin
    @nospecialize t33609_a
        return t33595_g(t33606_a, t33607_a, t33608_a, t33609_a)
end
end
end
end
function t33610_g(t33611_a, t33612_a, t33613_a, t33614_a)
    @nospecialize t33611_a
    @nospecialize t33612_a
    @nospecialize t33613_a
    @nospecialize t33614_a
    t33615_ifr = nothing
    if (ml_deref(t17462_g))
        t33616_ar = concl(t33614_a)
        t33617_fa = ((t4041_g))(t33616_ar)
        t33618_fa = ml_list_length(t33613_a)
        t33615_ifr = ml_format_printf_tokens(((:lit, "spec_vars: |vars| = "), (:int, :d, 0, -1), (:lit, ", th = "), (:str, 0, -1), (:char, UInt8(10)), (:flush,)), (t33618_fa, t33617_fa))
    end
    t33619_disc = t33615_ifr
    t33620_ar = ((ml_curried(ml_list_map, 2)))(type_of)
    t33621_ar = concl(t33614_a)
    t33622_ar = t320_g(t33621_ar, t2146_g)
    t33623_ar = t320_g(t33622_ar, ml_fst)
    l33624_tys = t320_g(t33623_ar, t33620_ar)
    t33625_ar = ml_list_length(t33613_a)
    t33626_ar = ml_list_length(l33624_tys)
    if !(ml_eq(t33626_ar, t33625_ar)); ml_assert_failure("thecops.ml", 1296); end
    t33627_disc = nothing
    return ml_list_fold_left2((t33628_a) -> begin
    @nospecialize t33628_a
        return (t33629_a) -> begin
    @nospecialize t33629_a
            return (t33630_a) -> begin
    @nospecialize t33630_a
                t33631_ar = t33595_g(t33611_a, t33612_a, t33629_a, t33630_a)
    return (((t6794_g))(t33631_ar))(t33628_a)
end
end
end, t33614_a, l33624_tys, t33613_a)
end
function t33610_g(t33632_a)
    @nospecialize t33632_a
    return (t33633_a) -> begin
    @nospecialize t33633_a
        return (t33634_a) -> begin
    @nospecialize t33634_a
        return (t33635_a) -> begin
    @nospecialize t33635_a
        return t33610_g(t33632_a, t33633_a, t33634_a, t33635_a)
end
end
end
end
function t33636_g(t33638_a)
    @nospecialize t33638_a
    t33646_ar = ((ml_curried(ml_list_mapi, 2)))((t33639_a) -> begin
    @nospecialize t33639_a
        return (t33640_a) -> begin
    @nospecialize t33640_a
            t33641_m = nothing
            t33642_md = false
            if !t33642_md
                if ((t33640_a) isa _C170)
                    t33641_m = NIL
                    t33642_md = true
                end
            end
            if !t33642_md
                l33643_j = nothing
                l33644_mat = nothing
                if ((t33640_a) isa _C171)
                    l33643_j = getfield((getfield((t33640_a), :f1)), 1)
                    l33644_mat = getfield((getfield((t33640_a), :f1)), 2)
                    t33645_c = t33637_g(l33644_mat)
                    t33641_m = PCons((l33643_j, t33639_a), t33645_c)
                    t33642_md = true
                end
            end
            if !t33642_md
                throw(Match_failure("_none_", 1, -1))
            end
    return t33641_m
end
end)
    t33647_ar = t320_g(t33638_a, t33646_ar)
    return t320_g(t33647_ar, ml_list_concat)
end
function t33637_g(t33648_a)
    @nospecialize t33648_a
    t33655_ar = ((ml_curried(ml_list_mapi, 2)))((t33649_a) -> begin
    @nospecialize t33649_a
        return (t33650_a) -> begin
    @nospecialize t33650_a
            l33651_i = getfield((getfield((t33650_a), 1)), 1)
            l33652_v = getfield((getfield((t33650_a), 1)), 2)
            l33653_cl = getfield((t33650_a), 2)
            t33654_c = t33636_g(l33653_cl)
    return PCons((l33651_i, t33649_a), t33654_c)
end
end)
    t33656_ar = t320_g(t33648_a, t33655_ar)
    return t320_g(t33656_ar, ml_list_concat)
end
function t33657_g(t33658_a)
    @nospecialize t33658_a
    l33659_problem = getfield((t33658_a), 1)
    l33660_mat = getfield((t33658_a), 2)
    l33661_sub = getfield((t33658_a), 3)
    t33662_rf = t17728_g(PCons(l33659_problem, NIL))
    t33663_rf = t33637_g(l33660_mat)
    return _R180(l33659_problem, t33663_rf, l33661_sub, t33662_rf)
end
function t33664_g(t33665_a)
    @nospecialize t33665_a
    l33667_rel = (t33666_a) -> begin
    @nospecialize t33666_a
    return ml_list_assoc(t33666_a, getfield((t33665_a), :f2))
end
    return (((ml_curried(ml_list_fold_left, 3)))((t33668_a) -> begin
    @nospecialize t33668_a
        return (t33669_a) -> begin
    @nospecialize t33669_a
            l33670_i = getfield((getfield((t33669_a), 1)), 1)
            l33671_v = getfield((getfield((t33669_a), 1)), 2)
            l33672_j = getfield((t33669_a), 2)
            t33673_ar = ((l33667_rel))(l33672_j)
            t33674_ar = ((t33571_g))(t33673_ar)
            t33675_ar = ((((t33610_g))(getfield((t33665_a), :f4)))(getfield((t33665_a), :f3)))(l33671_v)
            t33676_ar = ((l33667_rel))(l33670_i)
            t33677_ar = ((t33585_g))(t33676_ar)
            t33678_ar = t320_g(t33668_a, t33677_ar)
            t33679_ar = t320_g(t33678_ar, t33675_ar)
            t33680_ar = t320_g(t33679_ar, t33674_ar)
    return t320_g(t33680_ar, ml_fst)
end
end))(getfield((t33665_a), :f1))
end
function t33681_g(t33685_a)
    @nospecialize t33685_a
    return ((t17658_g))((t33686_a) -> begin
    @nospecialize t33686_a
        l33687_lem = getfield((t33686_a), 1)
        l33688_prfs = getfield((t33686_a), 2)
        return (t33689_a) -> begin
    @nospecialize t33689_a
            t33690_scrut = l33688_prfs
            t33691_m = nothing
            t33692_md = false
            if !t33692_md
                l33694_prf = nothing
                l33693_prfs = nothing
                if ((t33690_scrut) isa PCons)
                    l33694_prf = getfield((t33690_scrut), :head)
                    l33693_prfs = getfield((t33690_scrut), :tail)
                    l33695_bot = t33684_g(t33685_a, l33687_lem, t33689_a, l33694_prf)
                    t33696_tp = concl(t33689_a)
                    t33697_c = (t33696_tp, l33695_bot)
                    t33698_tp = PCons(t33697_c, l33687_lem)
                    t33699_tp = (t33698_tp, l33693_prfs)
                    t33691_m = (t33699_tp, l33695_bot)
                    t33692_md = true
                end
            end
            if !t33692_md
                if ((t33690_scrut) isa PNil)
                    t33691_m = ml_failwith("eat_proofs")
                    t33692_md = true
                end
            end
            if !t33692_md
                throw(Match_failure("thecops.ml", 1334, 4))
            end
    return t33691_m
end
end)
end
function t33682_g(t33700_a, t33701_a, t33702_a, t33703_a)
    @nospecialize t33700_a
    @nospecialize t33701_a
    @nospecialize t33702_a
    @nospecialize t33703_a
    l33704_i = getfield((getfield((t33701_a), 1)), 1)
    l33705_v = getfield((getfield((t33701_a), 1)), 2)
    l33706_matL = getfield((getfield((t33701_a), 2)), 1)
    l33707_matR = getfield((getfield((t33701_a), 2)), 2)
    l33708_lmext = getfield((t33701_a), 3)
    l33709_i_ = ml_list_assoc(l33704_i, getfield((t33700_a), :f2))
    t33710_ar = ml_list_length(l33706_matL)
    if !(ml_eq(l33709_i_, t33710_ar)); ml_assert_failure("thecops.ml", 1343); end
    t33711_disc = nothing
    t33712_ar = ml_append_list(l33706_matL, l33707_matR)
    t33713_ar = ml_list_length(t33712_ar)
    t33714_ar = ml_iadd(1, t33713_ar)
    t33715_ar = ((t6609_g))(t33703_a)
    t33716_ar = ml_list_length(t33715_ar)
    if !(ml_eq(t33716_ar, t33714_ar)); ml_assert_failure("thecops.ml", 1344); end
    t33717_disc = nothing
    t33718_ar = ((((t33610_g))(getfield((t33700_a), :f4)))(getfield((t33700_a), :f3)))(l33705_v)
    t33719_ar = t33585_g(l33709_i_, t33703_a)
    t33720_ar = t320_g(t33719_ar, t33718_ar)
    return t33683_g(t33700_a, t33702_a, t33720_ar, l33708_lmext)
end
function t33682_g(t33721_a)
    @nospecialize t33721_a
    return (t33722_a) -> begin
    @nospecialize t33722_a
        return (t33723_a) -> begin
    @nospecialize t33723_a
        return (t33724_a) -> begin
    @nospecialize t33724_a
        return t33682_g(t33721_a, t33722_a, t33723_a, t33724_a)
end
end
end
end
function t33683_g(t33725_a, t33726_a, t33727_a, t33728_a)
    @nospecialize t33725_a
    @nospecialize t33726_a
    @nospecialize t33727_a
    @nospecialize t33728_a
    t33729_m = nothing
    t33730_md = false
    if !t33730_md
        l33731_claL = nothing
        l33732_claR = nothing
        l33733_claC = nothing
        if ((t33728_a) isa _C178)
            l33731_claL = getfield((getfield((t33728_a), :f1)), 1)
            l33732_claR = getfield((getfield((t33728_a), :f1)), 2)
            l33733_claC = getfield((t33728_a), :f2)
            l33734_j = ml_list_length(l33731_claL)
            t33735_lv = t33571_g(l33734_j, t33727_a)
            l33736_thj = getfield((t33735_lv), 1)
            l33737_thL = getfield((getfield((t33735_lv), 2)), 1)
            l33738_thR = getfield((getfield((t33735_lv), 2)), 2)
            t33739_lv = ((((t33681_g))(t33725_a))(t33726_a))(l33737_thL)
            l33740_acc1 = getfield((t33739_lv), 1)
            l33741_botsL = getfield((t33739_lv), 2)
            t33742_lv = ((((t33681_g))(t33725_a))(l33740_acc1))(l33738_thR)
            l33743_acc2 = getfield((t33742_lv), 1)
            l33744_botsR = getfield((t33742_lv), 2)
            t33745_ifr = nothing
            if (ml_deref(t17462_g))
                t33746_fa = ((t4042_g))(t33727_a)
                t33745_ifr = ml_format_printf_tokens(((:lit, "bot_of_litmat_ext: thi = "), (:str, 0, -1), (:char, UInt8(10)), (:flush,)), (t33746_fa,))
            end
            t33747_disc = t33745_ifr
            l33748_tmj = concl(l33736_thj)
            t33749_bl = ((t2139_g))(l33748_tmj)
            t33750_br = true
            if !(t33749_bl)
                t33750_br = ((t2150_g))(l33748_tmj)
            end
            t33751_ar = t33750_br
            if !(ml_not(t33751_ar)); ml_assert_failure("thecops.ml", 1355); end
            t33752_disc = nothing
            t33753_ar = concl(l33736_thj)
            t33754_ar = t320_g(t33753_ar, t33568_g)
            t33755_ar = t320_g(t33754_ar, ASSUME)
            l33756_botj = t33526_g(l33736_thj, t33755_ar)
            t33757_ar = ml_append_list(l33741_botsL, PCons(l33756_botj, l33744_botsR))
            t33758_tp = t33470_g(t33727_a, t33757_ar)
            t33729_m = (l33743_acc2, t33758_tp)
            t33730_md = true
        end
    end
    if !t33730_md
        l33759_j = nothing
        l33760_claL = nothing
        l33761_claR = nothing
        l33762_clext = nothing
        if ((t33728_a) isa _C179)
            l33759_j = getfield((t33728_a), :f1)
            l33760_claL = getfield((getfield((t33728_a), :f2)), 1)
            l33761_claR = getfield((getfield((t33728_a), :f2)), 2)
            l33762_clext = getfield((t33728_a), :f3)
            l33763_j_ = ml_list_assoc(l33759_j, getfield((t33725_a), :f2))
            t33764_ar = ml_list_length(l33760_claL)
            if !(ml_eq(l33763_j_, t33764_ar)); ml_assert_failure("thecops.ml", 1360); end
            t33765_disc = nothing
            t33766_lv = t33571_g(l33763_j_, t33727_a)
            l33767_thj = getfield((t33766_lv), 1)
            l33768_thL = getfield((getfield((t33766_lv), 2)), 1)
            l33769_thR = getfield((getfield((t33766_lv), 2)), 2)
            t33770_lv = t33682_g(t33725_a, l33762_clext, t33726_a, l33767_thj)
            l33771_acc1 = getfield((t33770_lv), 1)
            l33772_botj = getfield((t33770_lv), 2)
            t33773_lv = ((((t33681_g))(t33725_a))(l33771_acc1))(l33768_thL)
            l33774_acc2 = getfield((t33773_lv), 1)
            l33775_botsL = getfield((t33773_lv), 2)
            t33776_lv = ((((t33681_g))(t33725_a))(l33774_acc2))(l33769_thR)
            l33777_acc3 = getfield((t33776_lv), 1)
            l33778_botsR = getfield((t33776_lv), 2)
            t33779_ar = ml_append_list(l33775_botsL, PCons(l33772_botj, l33778_botsR))
            t33780_tp = t33470_g(t33727_a, t33779_ar)
            t33729_m = (l33777_acc3, t33780_tp)
            t33730_md = true
        end
    end
    if !t33730_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t33729_m
end
function t33683_g(t33781_a)
    @nospecialize t33781_a
    return (t33782_a) -> begin
    @nospecialize t33782_a
        return (t33783_a) -> begin
    @nospecialize t33783_a
        return (t33784_a) -> begin
    @nospecialize t33784_a
        return t33683_g(t33781_a, t33782_a, t33783_a, t33784_a)
end
end
end
end
function t33684_g(t33785_a, t33786_a, t33787_a, t33788_a)
    @nospecialize t33785_a
    @nospecialize t33786_a
    @nospecialize t33787_a
    @nospecialize t33788_a
    t33789_m = nothing
    t33790_md = false
    if !t33790_md
        l33791_j = nothing
        l33792_mat = nothing
        l33793_cla = nothing
        l33794_i = nothing
        l33795_k = nothing
        l33796_v = nothing
        l33797_prfs = nothing
        if (((getfield((t33788_a), 1)) isa _C171) && ((getfield((t33788_a), 2)) isa _C176))
            l33791_j = getfield((getfield((getfield((t33788_a), 1)), :f1)), 1)
            l33792_mat = getfield((getfield((getfield((t33788_a), 1)), :f1)), 2)
            l33793_cla = getfield((getfield((t33788_a), 2)), :f1)
            l33794_i = getfield((getfield((getfield((getfield((t33788_a), 2)), :f2)), 1)), 1)
            l33795_k = getfield((getfield((getfield((getfield((t33788_a), 2)), :f2)), 1)), 2)
            l33796_v = getfield((getfield((getfield((t33788_a), 2)), :f2)), 2)
            l33797_prfs = getfield((getfield((t33788_a), 2)), :f3)
            l33798_i_ = ml_list_assoc(l33794_i, getfield((t33785_a), :f2))
            t33799_ar = ml_list_length(l33792_mat)
            if !(ml_lt(l33798_i_, t33799_ar)); ml_assert_failure("thecops.ml", 1370); end
            t33800_disc = nothing
            t33801_ar = ml_list_nth(l33792_mat, l33798_i_)
            t33802_ar = ml_snd(t33801_ar)
            if !(ml_eq(t33802_ar, l33793_cla)); ml_assert_failure("thecops.ml", 1371); end
            t33803_disc = nothing
            t33804_ifr = nothing
            if (ml_deref(t17462_g))
                t33805_ar = concl(t33787_a)
                t33806_fa = ((t4041_g))(t33805_ar)
                t33804_ifr = ml_format_printf_tokens(((:lit, "Decomposition "), (:int, :d, 0, -1), (:lit, ": "), (:str, 0, -1), (:char, UInt8(10)), (:flush,)), (l33798_i_, t33806_fa))
            end
            t33807_disc = t33804_ifr
            t33808_ar = ((((t33610_g))(getfield((t33785_a), :f4)))(getfield((t33785_a), :f3)))(l33796_v)
            t33809_ar = t33585_g(l33798_i_, t33787_a)
            l33810_thi = t320_g(t33809_ar, t33808_ar)
            t33811_ar = concl(l33810_thi)
            l33812_djs = ((t2152_g))(t33811_ar)
            t33813_ar = ml_list_length(l33797_prfs)
            t33814_ar = ml_list_length(l33812_djs)
            if !(ml_eq(t33814_ar, t33813_ar)); ml_assert_failure("thecops.ml", 1376); end
            t33815_disc = nothing
            t33816_ar = ((t33470_g))(l33810_thi)
            t33817_ar = (((t33681_g))(t33785_a))((t33786_a, l33797_prfs))
            t33818_ar = ml_list_map(ASSUME, l33812_djs)
            t33819_ar = t320_g(t33818_ar, t33817_ar)
            t33820_ar = t320_g(t33819_ar, ml_snd)
            t33789_m = t320_g(t33820_ar, t33816_ar)
            t33790_md = true
        end
    end
    if !t33790_md
        l33821_lit = nothing
        l33822_prf = nothing
        if ((getfield((t33788_a), 1)) isa _C170)
            l33821_lit = getfield((getfield((t33788_a), 1)), :f1)
            l33822_prf = getfield((t33788_a), 2)
            t33823_ar = t31914_g(getfield((t33785_a), :f3), l33821_lit)
            l33824_liti = t17874_g(getfield((t33785_a), :f4), t33823_ar)
            t33825_ifr = nothing
            if (ml_deref(t17462_g))
                t33826_fa = ((t4041_g))(l33824_liti)
                t33825_ifr = ml_format_printf_tokens(((:lit, "bot_of_proof: lit = "), (:str, 0, -1), (:char, UInt8(10)), (:flush,)), (t33826_fa,))
            end
            t33827_disc = t33825_ifr
            t33828_ar = concl(t33787_a)
            if !(ml_eq(l33824_liti, t33828_ar)); ml_assert_failure("thecops.ml", 1384); end
            t33829_disc = nothing
            t33830_scrut = l33822_prf
            t33831_m = nothing
            t33832_md = false
            if !t33832_md
                if ((t33830_scrut) isa _C174)
                    t33833_ar = ((t33526_g))(t33787_a)
                    t33834_ar = t33568_g(l33824_liti)
                    t33835_ar = t320_g(t33834_ar, ASSUME)
                    t33831_m = t320_g(t33835_ar, t33833_ar)
                    t33832_md = true
                end
            end
            if !t33832_md
                if ((t33830_scrut) isa _C172)
                    if !(ml_list_mem_assoc(l33824_liti, t33786_a)); ml_assert_failure("thecops.ml", 1387); end
                    t33836_disc = nothing
                    t33831_m = ml_list_assoc(l33824_liti, t33786_a)
                    t33832_md = true
                end
            end
            if !t33832_md
                l33837_prefix = nothing
                l33838_postfix = nothing
                l33839_prfs = nothing
                if ((t33830_scrut) isa _C177)
                    l33837_prefix = getfield((getfield((t33830_scrut), :f2)), 1)
                    l33838_postfix = getfield((getfield((t33830_scrut), :f2)), 2)
                    l33839_prfs = getfield((t33830_scrut), :f3)
                    l33840_prefix_th = (((t33664_g))(t33785_a))(l33837_prefix)
                    t33841_ifr = nothing
                    if (ml_deref(t17462_g))
                        t33842_fa = ((t4042_g))(l33840_prefix_th)
                        t33841_ifr = ml_format_printf_tokens(((:lit, "prefix_th = "), (:str, 0, -1), (:char, UInt8(10)), (:flush,)), (t33842_fa,))
                    end
                    t33843_disc = t33841_ifr
                    t33844_lv = t33682_g(t33785_a, l33838_postfix, (t33786_a, l33839_prfs), l33840_prefix_th)
                    l33845_prfs_ = getfield((getfield((t33844_lv), 1)), 2)
                    l33846_bot = getfield((t33844_lv), 2)
                    if !(ml_eq(l33845_prfs_, NIL)); ml_assert_failure("thecops.ml", 1394); end
                    t33847_disc = nothing
                    t33848_ar = hyp(l33846_bot)
                    t33849_ar = concl(t33787_a)
                    if !(ml_list_mem(t33849_ar, t33848_ar)); ml_assert_failure("thecops.ml", 1395); end
                    t33850_disc = nothing
                    t33851_ar = concl(t33787_a)
                    t33852_ar = (((t6650_g))(t33851_ar))(l33846_bot)
                    t33831_m = (((t6613_g))(t33852_ar))(t33787_a)
                    t33832_md = true
                end
            end
            if !t33832_md
                t33831_m = ml_failwith("bot_of_proof: not a well-formed proof")
                t33832_md = true
            end
            if !t33832_md
                throw(Match_failure("thecops.ml", 1385, 6))
            end
            t33789_m = t33831_m
            t33790_md = true
        end
    end
    if !t33790_md
        t33789_m = ml_failwith("bot_of_proof: not a well-formed proof")
        t33790_md = true
    end
    if !t33790_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t33789_m
end
function t33684_g(t33853_a)
    @nospecialize t33853_a
    return (t33854_a) -> begin
    @nospecialize t33854_a
        return (t33855_a) -> begin
    @nospecialize t33855_a
        return (t33856_a) -> begin
    @nospecialize t33856_a
        return t33684_g(t33853_a, t33854_a, t33855_a, t33856_a)
end
end
end
end
# source thecops.ml:1407:887900
function t33857_g(t33858_a, t33859_a, t33860_a)
    @nospecialize t33858_a
    @nospecialize t33859_a
    @nospecialize t33860_a
    t33861_ifr = nothing
    if (ml_deref(t17462_g))
        t33862_fa = ml_iadd(t33860_a, 1)
        t33861_ifr = ml_format_printf_tokens(((:lit, "Start "), (:int, :d, 0, -1), (:char, UInt8(10)), (:flush,)), (t33862_fa,))
    end
    t33863_disc = t33861_ifr
    l33864_mati = (((t32706_g))(0))(t33858_a)
    l33865_sub0 = t31875_g(1000000)
    l33866_hashek = t17794_g(NIL, NIL, t30968_g)
    t33885_ar = ((t31125_g))((t33872_a) -> begin
    @nospecialize t33872_a
        t33873_m = nothing
        t33874_md = false
        if !t33874_md
            l33877_idx = nothing
            l33875_i = nothing
            l33876_v = nothing
            l33879_cla = nothing
            l33878_lit = nothing
            if (((getfield((t33872_a), 2)) isa PCons) && (((getfield((getfield((t33872_a), 2)), :head)) isa _C170) && ((getfield((getfield((t33872_a), 2)), :tail)) isa PNil)))
                l33877_idx = getfield((t33872_a), 1)
                l33875_i = getfield((getfield((getfield((t33872_a), 1)), 1)), 1)
                l33876_v = getfield((getfield((t33872_a), 1)), 2)
                l33879_cla = getfield((t33872_a), 2)
                l33878_lit = getfield((getfield((getfield((t33872_a), 2)), :head)), :f1)
                if (ml_eq(l33878_lit, l33866_hashek))
                    t33883_ar = t33275_g(t33859_a, (l33865_sub0, 0), (l33864_mati, NIL, PCons((l33875_i, 0), NIL), NIL, t33860_a), l33879_cla)
                    t33884_ar = t320_g(t33883_ar, t31163_g)
                    t33873_m = t17484_g(t33884_ar, (t33880_a) -> begin
    @nospecialize t33880_a
                        l33881_sub = getfield((t33880_a), 1)
                        l33882_prfs = getfield((t33880_a), 2)
    return Some((l33881_sub, _C176(l33879_cla, l33877_idx, l33882_prfs)))
end)
                    t33874_md = true
                end
            end
        end
        if !t33874_md
            t33873_m = nothing
            t33874_md = true
        end
        if !t33874_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t33873_m
end)
    t33886_ar = t31050_g(l33864_mati)
    t33887_ar = t320_g(t33886_ar, t33885_ar)
    t33888_ar = t320_g(t33887_ar, t31163_g)
    return t17484_g(t33888_ar, (t33867_a) -> begin
    @nospecialize t33867_a
        l33868_sub = getfield((t33867_a), 1)
        l33869_prf = getfield((t33867_a), 2)
        t33870_tp = ml_fst(l33868_sub)
        t33871_c = (t33870_tp, (_C171(((-1, 0), l33864_mati)), l33869_prf))
    return Some(t33871_c)
end)
end
function t33857_g(t33889_a)
    @nospecialize t33889_a
    return (t33890_a) -> begin
    @nospecialize t33890_a
        return (t33891_a) -> begin
    @nospecialize t33891_a
        return t33857_g(t33889_a, t33890_a, t33891_a)
end
end
end
function t33892_g(t33893_a)
    @nospecialize t33893_a
    t33894_ar = hyp(t33893_a)
    l33895_lconsts = freesl(t33894_ar)
    l33896_tm = concl(t33893_a)
    t33897_ar = frees(l33896_tm)
    if !(ml_list_for_all((t33898_a) -> begin
    @nospecialize t33898_a
    return ml_list_mem(t33898_a, l33895_lconsts)
end, t33897_ar)); ml_assert_failure("thecops.ml", 1430); end
    t33899_disc = nothing
    return t17809_g(NIL, l33895_lconsts, l33896_tm)
end
function t33900_g(t33901_a, t33902_a)
    @nospecialize t33901_a
    @nospecialize t33902_a
    t33903_ifr = nothing
    if (ml_deref(t17462_g))
        t33904_disc = ml_format_printf_tokens(((:lit, "NANOCOP_DEEPEN with ths:\n"), (:flush,)), ())
        t33905_ar = ml_format_printf_tokens(((:lit, "  th: "), (:str, 0, -1), (:char, UInt8(10)), (:flush,)), ())
        t33906_ar = (((t301_g))(t33905_ar))(t4042_g)
        t33903_ifr = ml_list_iter(t33906_ar, t33902_a)
    end
    t33907_disc = t33903_ifr
    t33908_disc = ((t17726_g))(nothing)
    t33909_disc = ((t17758_g))(nothing)
    t33910_ar = t339_g(concl)
    t33911_ar = t32219_g(getfield((t33901_a), :f7))
    t33912_ar = t339_g(t6921_g)
    t33913_ar = (((t301_g))(t33912_ar))(t33911_ar)
    l33914_gen_eq = (((t301_g))(t33913_ar))(t33910_ar)
    t33917_ifr = nothing
    if (ml_list_exists((t33915_a) -> begin
    @nospecialize t33915_a
        t33916_ar = concl(t33915_a)
    return ml_eq(t33916_ar, t30968_g)
end, t33902_a))
        t33917_ifr = t33902_a
    else
        t33917_ifr = PCons(t30969_g, t33902_a)
    end
    l33918_ths_ = t33917_ifr
    t33919_ar = ((l33914_gen_eq))(l33918_ths_)
    t33920_ar = ml_append_list(l33918_ths_, t33919_ar)
    l33921_ths_ = t918_g(t33920_ar)
    l33922_th = t476_g(t6508_g, l33921_ths_)
    l33923_fol = t33892_g(l33922_th)
    t33924_ar = t32573_g(l33923_fol)
    l33925_mat = t32675_g(t33924_ar)
    t33926_ifr = nothing
    if (ml_deref(t17462_g))
        t33927_disc = ml_format_printf_tokens(((:lit, "Matrix:\n"), (:flush,)), ())
        t33926_ifr = ((t32874_g))(l33925_mat)
    end
    t33928_disc = t33926_ifr
    t33929_disc = t33094_g(l33925_mat)
    t33930_ifr = nothing
    if (ml_deref(t17462_g))
        t33930_ifr = ml_format_printf_tokens(((:lit, "Matrix loaded.\n"), (:flush,)), ())
    end
    t33931_disc = t33930_ifr
    t33932_ar = ((t33857_g))(l33925_mat)
    t33933_lv = t32037_g(t33901_a, t33932_ar)
    l33934_sub = getfield((t33933_lv), 1)
    l33935_prfs = getfield((t33933_lv), 2)
    t33936_ifr = nothing
    if (ml_deref(t17462_g))
        t33937_disc = ml_format_printf_tokens(((:lit, "Theorem\n"), (:flush,)), ())
        t33936_ifr = t32945_g(l33934_sub, l33935_prfs)
    end
    t33938_disc = t33936_ifr
    l33939_data = t33657_g((l33922_th, l33925_mat, l33934_sub))
    l33940_bot = t33684_g(l33939_data, NIL, l33922_th, l33935_prfs)
    t33941_ifr = nothing
    if (ml_deref(t17462_g))
        t33942_disc = ml_format_printf_tokens(((:lit, "Reconstruction:\n"), (:flush,)), ())
        t33941_ifr = ((t4015_g))(l33940_bot)
    end
    t33943_disc = t33941_ifr
    t33944_ar = hyp(l33922_th)
    t33945_ar = hyp(l33940_bot)
    if !(t809_g(t33945_ar, t33944_ar)); ml_assert_failure("thecops.ml", 1462); end
    t33946_disc = nothing
    t33947_ar = t5809_g("F")
    t33948_ar = concl(l33940_bot)
    if !(ml_eq(t33948_ar, t33947_ar)); ml_assert_failure("thecops.ml", 1463); end
    t33949_disc = nothing
    return l33940_bot
end
function t33900_g(t33950_a)
    @nospecialize t33950_a
    return (t33951_a) -> begin
    @nospecialize t33951_a
        return t33900_g(t33950_a, t33951_a)
end
end
function t33952_g(t33953_a)
    @nospecialize t33953_a
    t33954_ifr = nothing
    if (ml_deref(t17462_g))
        t33954_ifr = ((t9831_g))(t33953_a)
    end
    t33955_disc = t33954_ifr
    return t8567_g(t33953_a)
end
function t33956_g(t33957_a, t33958_a)
    @nospecialize t33957_a
    @nospecialize t33958_a
    t33959_ifr = nothing
    if (ml_deref(t17462_g))
        t33959_ifr = ml_print_endline(t33957_a)
    end
    t33960_disc = t33959_ifr
    return t33952_g(t33958_a)
end
function t33956_g(t33961_a)
    @nospecialize t33961_a
    return (t33962_a) -> begin
    @nospecialize t33962_a
        return t33956_g(t33961_a, t33962_a)
end
end
function t33963_g(t33964_a)
    @nospecialize t33964_a
    t33965_ar = t9571_g(t8991_g)
    t33966_ar = ((t8574_g))(t33965_ar)
    t33967_ar = t15213_g(t11499_g)
    t33968_ar = ((t5953_g))(t33967_ar)
    t33969_ar = ((t6262_g))(t33968_ar)
    t33970_ar = ((t6333_g))(t33969_ar)
    t33971_ar = ((t8749_g))(t33970_ar)
    t33972_ar = t15213_g(t11508_g)
    t33973_ar = ((t5953_g))(t33972_ar)
    t33974_ar = ((t6262_g))(t33973_ar)
    t33975_ar = ((t6333_g))(t33974_ar)
    t33976_ar = ((t8749_g))(t33975_ar)
    t33977_ar = t32224_g(t33964_a)
    t33978_ar = (((t8548_g))(t33977_ar))(t33976_ar)
    t33979_ar = (((t8548_g))(t33978_ar))(t33971_ar)
    return (((t8548_g))(t33979_ar))(t33966_ar)
end
function t33980_g(t33981_a, t33982_a)
    @nospecialize t33981_a
    @nospecialize t33982_a
    t33983_ar = t339_g(ml_snd)
    t33984_ar = ((t33900_g))(t33981_a)
    t33985_ar = (((t301_g))(t8859_g))(t33984_ar)
    t33986_ar = (((t301_g))(t33985_ar))(t33983_ar)
    t33987_ar = (((t301_g))(t33986_ar))(ml_fst)
    t33988_ar = ((t296_g))(t33987_ar)
    t33989_ar = ((t8739_g))(t9328_g)
    return t8551_g(t33989_ar, t33988_ar, t33982_a)
end
function t33980_g(t33990_a)
    @nospecialize t33990_a
    return (t33991_a) -> begin
    @nospecialize t33991_a
        return t33980_g(t33990_a, t33991_a)
end
end
function t33992_g(t33993_a, t33994_a)
    @nospecialize t33993_a
    @nospecialize t33994_a
    t33995_ar = ((t33980_g))(t33993_a)
    t33996_ar = t33963_g(t33994_a)
    return (((t8548_g))(t33996_ar))(t33995_ar)
end
function t33992_g(t33997_a)
    @nospecialize t33997_a
    return (t33998_a) -> begin
    @nospecialize t33998_a
        return t33992_g(t33997_a, t33998_a)
end
end
function t33999_g(t34000_a)
    @nospecialize t34000_a
    return t33992_g(t32013_g, t34000_a)
end
function t34001_g(t34002_a, t34003_a)
    @nospecialize t34002_a
    @nospecialize t34003_a
    t34004_tp = t33999_g(t34002_a)
    t34005_ar = (t34003_a, t34004_tp)
    return t9927_g(t34005_ar)
end
function t34001_g(t34006_a)
    @nospecialize t34006_a
    return (t34007_a) -> begin
    @nospecialize t34007_a
        return t34001_g(t34006_a, t34007_a)
end
end
# source thecops.ml:1491:890933
const t34008_g = let
    t32506_g
end
# source thecops.ml:1493:890974
const t34009_g = let
    t32508_g
end
# source thecops.ml:1495:891007
const t34010_g = let
    t33999_g
end
# source thecops.ml:1497:891048
const t34011_g = let
    t34001_g
end
# source thecops.ml:1499:891100
