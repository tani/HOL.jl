# Generated from HOL Light source `smt.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# Type and constructor declarations from smt.ml
mutable struct _R202
    f1;
    f2;
    f3;
    f4;
    f5;
    f6;
end
ml_tag(::_R202) = 0
ml_fields(x::_R202) = (x.f1, x.f2, x.f3, x.f4, x.f5, x.f6)
mutable struct _R203
    f1;
    f2;
    f3;
    f4;
    f5;
    f6;
    f7;
    f8;
    f9;
    f10;
    f11;
    f12;
    f13;
    f14;
    f15;
    f16;
    f17;
    f18;
    f19;
    f20;
    f21;
    f22;
    f23;
    f24;
    f25;
    f26;
    f27;
    f28;
    f29;
    f30;
    f31;
    f32;
    f33;
    f34;
    f35;
    f36;
    f37;
    f38;
end
ml_tag(::_R203) = 0
ml_fields(x::_R203) = (x.f1, x.f2, x.f3, x.f4, x.f5, x.f6, x.f7, x.f8, x.f9, x.f10, x.f11, x.f12, x.f13, x.f14, x.f15, x.f16, x.f17, x.f18, x.f19, x.f20, x.f21, x.f22, x.f23, x.f24, x.f25, x.f26, x.f27, x.f28, x.f29, x.f30, x.f31, x.f32, x.f33, x.f34, x.f35, x.f36, x.f37, x.f38)
# source smt.ml:112:1008952
const t37875_g = let
    ml_ref(false)
end
# source smt.ml:113:1009031
const t37876_g = let
    ml_ref(false)
end
# source smt.ml:114:1009110
const t37877_g = let
    ml_ref(20000)
end
# source smt.ml:115:1009189
const t37878_g = let
    ml_ref(5)
end
# source smt.ml:116:1009268
const t37879_g = let
    ml_ref(30)
end
# source smt.ml:117:1009347
const t37880_g = let
    ml_ref(0)
end
# source smt.ml:140:1011028
# source smt.ml:148:1011521
# source smt.ml:190:1014235
function t37881_g(t37882_a)
    @nospecialize t37882_a
    t37883_rf = ml_hashtbl_create(100)
    t37884_rf = ml_hashtbl_create(100)
    t37885_rf = ml_hashtbl_create(1000)
    t37886_rf = ml_hashtbl_create(100)
    t37887_rf = ml_hashtbl_create(1000)
    t37888_rf = ml_hashtbl_create(20)
    t37889_rf = ml_hashtbl_create(20)
    t37890_rf = ml_hashtbl_create(100)
    t37891_rf = ml_hashtbl_create(100)
    t37892_rf = ml_hashtbl_create(1000)
    t37893_rf = ml_hashtbl_create(1000)
    t37894_rf = ml_hashtbl_create(1000)
    t37895_rf = t36989_g(nothing)
    return _R203(t37895_rf, t37882_a, t37894_rf, t37893_rf, t37892_rf, 0, MLArray(Any[]), MLArray(Any[]), MLArray(Any[]), MLArray(Any[]), MLArray(Any[]), MLArray(Any[]), t37891_rf, t37890_rf, t37889_rf, t37888_rf, 0, NIL, NIL, NIL, MLArray(Any[]), MLArray(Any[]), MLArray(Any[]), MLArray(Any[]), 0, t37887_rf, NIL, t37886_rf, NIL, t37885_rf, t37884_rf, NIL, t37883_rf, 1, false, 1, 0, 0)
end
# source smt.ml:212:1015470
function t37896_g(t37897_a, t37898_a)
    @nospecialize t37897_a
    @nospecialize t37898_a
    l37899_n = getfield((t37897_a), :f36)
    t37900_sv = ml_iadd(l37899_n, 1)
    setfield!(t37897_a, :f36, t37900_sv)
    t37901_disc = nothing
    return t1683_g((l37899_n, t37898_a))
end
function t37896_g(t37902_a)
    @nospecialize t37902_a
    return (t37903_a) -> begin
    @nospecialize t37903_a
        return t37896_g(t37902_a, t37903_a)
end
end
# source smt.ml:216:1015555
function t37904_g(t37905_a, t37906_a, t37907_a, t37908_a)
    @nospecialize t37905_a
    @nospecialize t37906_a
    @nospecialize t37907_a
    @nospecialize t37908_a
    l37909_k = getfield((t37905_a), :f6)
    t37910_sv = ml_iadd(l37909_k, 1)
    setfield!(t37905_a, :f6, t37910_sv)
    t37911_disc = nothing
    t37912_sv = t36975_g(getfield((t37905_a), :f7), l37909_k, t37906_a)
    setfield!(t37905_a, :f7, t37912_sv)
    t37913_disc = nothing
    t37914_sv = t36975_g(getfield((t37905_a), :f8), l37909_k, -1)
    setfield!(t37905_a, :f8, t37914_sv)
    t37915_disc = nothing
    t37916_sv = t36975_g(getfield((t37905_a), :f9), l37909_k, -1)
    setfield!(t37905_a, :f9, t37916_sv)
    t37917_disc = nothing
    t37918_sv = t36975_g(getfield((t37905_a), :f10), l37909_k, -1)
    setfield!(t37905_a, :f10, t37918_sv)
    t37919_disc = nothing
    t37920_sv = t36975_g(getfield((t37905_a), :f11), l37909_k, 0)
    setfield!(t37905_a, :f11, t37920_sv)
    t37921_disc = nothing
    t37922_sv = t36975_g(getfield((t37905_a), :f12), l37909_k, false)
    setfield!(t37905_a, :f12, t37922_sv)
    t37923_disc = nothing
    t37924_disc = ml_array_set!(getfield((t37905_a), :f7), l37909_k, t37906_a)
    t37925_disc = ml_array_set!(getfield((t37905_a), :f8), l37909_k, t37907_a)
    t37926_disc = ml_array_set!(getfield((t37905_a), :f9), l37909_k, t37908_a)
    t37927_ifr = nothing
    if (ml_lt(t37907_a, 0))
        t37927_ifr = getfield((t37905_a), :f17)
    else
        t37928_ar = ml_array_get(getfield((t37905_a), :f11), t37908_a)
        t37929_ar = ml_array_get(getfield((t37905_a), :f11), t37907_a)
        t37930_ar = ml_max(t37929_ar, t37928_ar)
        t37927_ifr = ml_max(getfield((t37905_a), :f17), t37930_ar)
    end
    t37931_ar = t37927_ifr
    t37932_disc = ml_array_set!(getfield((t37905_a), :f11), l37909_k, t37931_ar)
    return l37909_k
end
function t37904_g(t37933_a)
    @nospecialize t37933_a
    return (t37934_a) -> begin
    @nospecialize t37934_a
        return (t37935_a) -> begin
    @nospecialize t37935_a
        return (t37936_a) -> begin
    @nospecialize t37936_a
        return t37904_g(t37933_a, t37934_a, t37935_a, t37936_a)
end
end
end
end
# source smt.ml:236:1016433
function t37937_g(t37940_a, t37941_a)
    @nospecialize t37940_a
    @nospecialize t37941_a
    t37942_tryr = nothing
    try
        t37942_tryr = ml_hashtbl_find(getfield((t37940_a), :f5), t37941_a)
    catch t37944_exn
        if !(t37944_exn isa MLException); rethrow(); end
        t37943_tryd = false
        if !t37943_tryd
            if ((t37944_exn) isa Not_found)
                l37945_k = t37938_g(t37940_a, t37941_a)
                t37946_disc = ml_hashtbl_add(getfield((t37940_a), :f5), t37941_a, l37945_k)
                t37942_tryr = l37945_k
                t37943_tryd = true
            end
        end
        if !t37943_tryd; rethrow(); end
    end
    l37947_k = t37942_tryr
    t37948_ar = ml_array_get(getfield((t37940_a), :f12), l37947_k)
    t37949_ifr = nothing
    if (ml_not(t37948_ar))
        l37959_add = (t37950_a) -> begin
    @nospecialize t37950_a
            return (t37951_a) -> begin
    @nospecialize t37951_a
                t37952_tryr = nothing
                try
                    l37954_r = ml_hashtbl_find(t37950_a, t37951_a)
                    t37955_c = ml_deref(l37954_r)
                    t37956_ar = PCons(l37947_k, t37955_c)
                    t37952_tryr = ml_assign!(l37954_r, t37956_ar)
                catch t37957_exn
                    if !(t37957_exn isa MLException); rethrow(); end
                    t37953_tryd = false
                    if !t37953_tryd
                        if ((t37957_exn) isa Not_found)
                            t37958_ar = ml_ref(PCons(l37947_k, NIL))
                            t37952_tryr = ml_hashtbl_add(t37950_a, t37951_a, t37958_ar)
                            t37953_tryd = true
                        end
                    end
                    if !t37953_tryd; rethrow(); end
                end
    return t37952_tryr
end
end
        t37960_disc = ml_array_set!(getfield((t37940_a), :f12), l37947_k, true)
        t37961_ar = ml_hashtbl_mem(getfield((t37940_a), :f16), t37941_a)
        t37962_ifr = nothing
        if (ml_not(t37961_ar))
            t37963_ar = type_of(t37941_a)
            t37962_ifr = (((l37959_add))(getfield((t37940_a), :f13)))(t37963_ar)
        end
        t37964_disc = t37962_ifr
        t37965_ar = ((t1829_g))(t37941_a)
        t37966_scrut = ml_fst(t37965_ar)
        t37967_m = nothing
        t37968_md = false
        if !t37968_md
            l37969_s = nothing
            l37969_s = nothing
            if ((t37966_scrut) isa Constant)
                l37969_s = getfield((t37966_scrut), :name)
                if (is_comb(t37941_a))
                    t37967_m = (((l37959_add))(getfield((t37940_a), :f14)))(l37969_s)
                    t37968_md = true
                end
            elseif ((t37966_scrut) isa Variable)
                l37969_s = getfield((t37966_scrut), :name)
                if (is_comb(t37941_a))
                    t37967_m = (((l37959_add))(getfield((t37940_a), :f14)))(l37969_s)
                    t37968_md = true
                end
            end
        end
        if !t37968_md
            t37967_m = nothing
            t37968_md = true
        end
        if !t37968_md
            throw(Match_failure("smt.ml", 245, 4))
        end
        t37949_ifr = t37967_m
    end
    t37970_disc = t37949_ifr
    return l37947_k
end
function t37937_g(t37971_a)
    @nospecialize t37971_a
    return (t37972_a) -> begin
    @nospecialize t37972_a
        return t37937_g(t37971_a, t37972_a)
end
end
function t37938_g(t37973_a, t37974_a)
    @nospecialize t37973_a
    @nospecialize t37974_a
    t37975_scrut = t37974_a
    t37976_m = nothing
    t37977_md = false
    if !t37977_md
        l37978_f = nothing
        l37979_x = nothing
        if ((t37975_scrut) isa Application)
            l37978_f = getfield((t37975_scrut), :fn)
            l37979_x = getfield((t37975_scrut), :arg)
            t37980_scrut = l37978_f
            t37981_m = nothing
            t37982_md = false
            if !t37982_md
                if (((t37980_scrut) isa Constant) && (ml_equal((getfield((t37980_scrut), :name)), "NUMERAL")))
                    t37981_m = false
                    t37982_md = true
                end
            end
            if !t37982_md
                t37981_m = true
                t37982_md = true
            end
            if !t37982_md
                throw(Match_failure("smt.ml", 252, 19))
            end
            if (t37981_m)
                l37983_i = t37938_g(t37973_a, l37978_f)
                t37984_scrut = l37978_f
                t37985_m = nothing
                t37986_md = false
                if !t37986_md
                    if (((t37984_scrut) isa Constant) && (ml_equal((getfield((t37984_scrut), :name)), "!")))
                        l37987_j = t37938_g(t37973_a, l37979_x)
                        l37988_ty = type_of(l37979_x)
                        t37989_tryr = nothing
                        try
                            t37989_tryr = ml_hashtbl_find(getfield((t37973_a), :f15), l37988_ty)
                        catch t37991_exn
                            if !(t37991_exn isa MLException); rethrow(); end
                            t37990_tryd = false
                            if !t37990_tryd
                                if ((t37991_exn) isa Not_found)
                                    l37992_r = ml_ref(NIL)
                                    t37993_disc = ml_hashtbl_add(getfield((t37973_a), :f15), l37988_ty, l37992_r)
                                    t37989_tryr = l37992_r
                                    t37990_tryd = true
                                end
                            end
                            if !t37990_tryd; rethrow(); end
                        end
                        l37994_r = t37989_tryr
                        t37995_ar = ml_deref(l37994_r)
                        t37996_ar = t764_g(l37987_j, t37995_ar)
                        t37997_ifr = nothing
                        if (ml_not(t37996_ar))
                            t37998_c = ml_deref(l37994_r)
                            t37999_ar = PCons(l37987_j, t37998_c)
                            t37997_ifr = ml_assign!(l37994_r, t37999_ar)
                        end
                        t38000_disc = t37997_ifr
                        t37985_m = l37987_j
                        t37986_md = true
                    elseif (((t37984_scrut) isa Constant) && (ml_equal((getfield((t37984_scrut), :name)), "?")))
                        l37987_j = t37938_g(t37973_a, l37979_x)
                        l37988_ty = type_of(l37979_x)
                        t38001_tryr = nothing
                        try
                            t38001_tryr = ml_hashtbl_find(getfield((t37973_a), :f15), l37988_ty)
                        catch t38003_exn
                            if !(t38003_exn isa MLException); rethrow(); end
                            t38002_tryd = false
                            if !t38002_tryd
                                if ((t38003_exn) isa Not_found)
                                    l37992_r = ml_ref(NIL)
                                    t38004_disc = ml_hashtbl_add(getfield((t37973_a), :f15), l37988_ty, l37992_r)
                                    t38001_tryr = l37992_r
                                    t38002_tryd = true
                                end
                            end
                            if !t38002_tryd; rethrow(); end
                        end
                        l37994_r = t38001_tryr
                        t38005_ar = ml_deref(l37994_r)
                        t38006_ar = t764_g(l37987_j, t38005_ar)
                        t38007_ifr = nothing
                        if (ml_not(t38006_ar))
                            t38008_c = ml_deref(l37994_r)
                            t38009_ar = PCons(l37987_j, t38008_c)
                            t38007_ifr = ml_assign!(l37994_r, t38009_ar)
                        end
                        t38010_disc = t38007_ifr
                        t37985_m = l37987_j
                        t37986_md = true
                    end
                end
                if !t37986_md
                    t37985_m = t37937_g(t37973_a, l37979_x)
                    t37986_md = true
                end
                if !t37986_md
                    throw(Match_failure("smt.ml", 255, 14))
                end
                l38011_j = t37985_m
                t38012_tryr = nothing
                try
                    t38012_tryr = ml_hashtbl_find(getfield((t37973_a), :f4), (l37983_i, l38011_j))
                catch t38014_exn
                    if !(t38014_exn isa MLException); rethrow(); end
                    t38013_tryd = false
                    if !t38013_tryd
                        if ((t38014_exn) isa Not_found)
                            l38015_k = t37904_g(t37973_a, t37974_a, l37983_i, l38011_j)
                            t38016_disc = ml_hashtbl_add(getfield((t37973_a), :f4), (l37983_i, l38011_j), l38015_k)
                            t38017_ar = type_of(l37979_x)
                            t38018_bl = ml_eq(t38017_ar, bool_ty)
                            t38019_br = false
                            if t38018_bl
                                t38020_ar = ((t1829_g))(l37978_f)
                                t38021_scrut = ml_fst(t38020_ar)
                                t38022_m = nothing
                                t38023_md = false
                                if !t38023_md
                                    if (((t38021_scrut) isa Constant) && (ml_equal((getfield((t38021_scrut), :name)), "/\\")))
                                        t38022_m = false
                                        t38023_md = true
                                    elseif (((t38021_scrut) isa Constant) && (ml_equal((getfield((t38021_scrut), :name)), "\\/")))
                                        t38022_m = false
                                        t38023_md = true
                                    elseif (((t38021_scrut) isa Constant) && (ml_equal((getfield((t38021_scrut), :name)), "==>")))
                                        t38022_m = false
                                        t38023_md = true
                                    elseif (((t38021_scrut) isa Constant) && (ml_equal((getfield((t38021_scrut), :name)), "~")))
                                        t38022_m = false
                                        t38023_md = true
                                    elseif (((t38021_scrut) isa Constant) && (ml_equal((getfield((t38021_scrut), :name)), "=")))
                                        t38022_m = false
                                        t38023_md = true
                                    elseif (((t38021_scrut) isa Constant) && (ml_equal((getfield((t38021_scrut), :name)), "COND")))
                                        t38022_m = false
                                        t38023_md = true
                                    end
                                end
                                if !t38023_md
                                    t38022_m = true
                                    t38023_md = true
                                end
                                if !t38023_md
                                    throw(Match_failure("smt.ml", 268, 10))
                                end
                                t38019_br = t38022_m
                            end
                            t38024_ifr = nothing
                            if (t38019_br)
                                setfield!(t37973_a, :f18, PCons(l38011_j, getfield((t37973_a), :f18)))
                                t38024_ifr = nothing
                            end
                            t38025_disc = t38024_ifr
                            t38012_tryr = l38015_k
                            t38013_tryd = true
                        end
                    end
                    if !t38013_tryd; rethrow(); end
                end
                t37976_m = t38012_tryr
                t37977_md = true
            end
        end
    end
    if !t37977_md
        l38026_tm_ = ((t37770_g))(t37974_a)
        t38027_tryr = nothing
        try
            t38027_tryr = ml_hashtbl_find(getfield((t37973_a), :f3), l38026_tm_)
        catch t38029_exn
            if !(t38029_exn isa MLException); rethrow(); end
            t38028_tryd = false
            if !t38028_tryd
                if ((t38029_exn) isa Not_found)
                    l38030_k = t37904_g(t37973_a, t37974_a, -1, -1)
                    t38031_disc = ml_hashtbl_add(getfield((t37973_a), :f3), l38026_tm_, l38030_k)
                    t38032_ifr = nothing
                    if (is_abs(t37974_a))
                        t38033_ar = t37939_g(t37973_a, NIL, t37974_a)
                        t38032_ifr = ml_ignore(t38033_ar)
                    end
                    t38034_disc = t38032_ifr
                    t38027_tryr = l38030_k
                    t38028_tryd = true
                end
            end
            if !t38028_tryd; rethrow(); end
        end
        t37976_m = t38027_tryr
        t37977_md = true
    end
    if !t37977_md
        throw(Match_failure("smt.ml", 251, 2))
    end
    return t37976_m
end
function t37938_g(t38035_a)
    @nospecialize t38035_a
    return (t38036_a) -> begin
    @nospecialize t38036_a
        return t37938_g(t38035_a, t38036_a)
end
end
function t37939_g(t38037_a, t38038_a, t38039_a)
    @nospecialize t38037_a
    @nospecialize t38038_a
    @nospecialize t38039_a
    t38040_scrut = t38039_a
    t38041_m = nothing
    t38042_md = false
    if !t38042_md
        if ((t38040_scrut) isa Variable)
            t38041_m = t764_g(t38039_a, t38038_a)
            t38042_md = true
        end
    end
    if !t38042_md
        if ((t38040_scrut) isa Constant)
            t38041_m = false
            t38042_md = true
        end
    end
    if !t38042_md
        l38043_v = nothing
        l38044_b = nothing
        if ((t38040_scrut) isa Abstraction)
            l38043_v = getfield((t38040_scrut), :binder)
            l38044_b = getfield((t38040_scrut), :body)
            t38045_ifr = nothing
            if (t37939_g(t38037_a, PCons(l38043_v, t38038_a), l38044_b))
                t38045_ifr = t620_g((t38046_a) -> begin
    @nospecialize t38046_a
    return vfree_in(t38046_a, t38039_a)
end, t38038_a)
            else
                t38047_ar = t37937_g(t38037_a, l38044_b)
                t38048_disc = ml_ignore(t38047_ar)
                t38045_ifr = false
            end
            t38041_m = t38045_ifr
            t38042_md = true
        end
    end
    if !t38042_md
        l38049_f = nothing
        l38050_x = nothing
        if ((t38040_scrut) isa Application)
            l38049_f = getfield((t38040_scrut), :fn)
            l38050_x = getfield((t38040_scrut), :arg)
            l38051_hf = t37939_g(t38037_a, t38038_a, l38049_f)
            l38052_hx = t37939_g(t38037_a, t38038_a, l38050_x)
            t38053_bl = l38051_hf
            t38054_br = false
            if t38053_bl
                t38054_br = ml_not(l38052_hx)
            end
            t38055_ifr = nothing
            if (t38054_br)
                t38056_ar = t37937_g(t38037_a, l38050_x)
                t38055_ifr = ml_ignore(t38056_ar)
            else
                t38057_bl = l38052_hx
                t38058_br = false
                if t38057_bl
                    t38058_br = ml_not(l38051_hf)
                end
                t38059_ifr = nothing
                if (t38058_br)
                    t38060_ar = t37938_g(t38037_a, l38049_f)
                    t38059_ifr = ml_ignore(t38060_ar)
                end
                t38055_ifr = t38059_ifr
            end
            t38061_disc = t38055_ifr
            t38062_bl = l38051_hf
            t38063_br = true
            if !(t38062_bl)
                t38063_br = l38052_hx
            end
            t38041_m = t38063_br
            t38042_md = true
        end
    end
    if !t38042_md
        throw(Match_failure("smt.ml", 288, 2))
    end
    return t38041_m
end
function t37939_g(t38064_a)
    @nospecialize t38064_a
    return (t38065_a) -> begin
    @nospecialize t38065_a
        return (t38066_a) -> begin
    @nospecialize t38066_a
        return t37939_g(t38064_a, t38065_a, t38066_a)
end
end
end
# source smt.ml:306:1019315
function t38067_g(t38068_a, t38069_a)
    @nospecialize t38068_a
    @nospecialize t38069_a
    t38070_tryr = nothing
    try
        t38070_tryr = ml_hashtbl_find(getfield((t38068_a), :f5), t38069_a)
    catch t38072_exn
        if !(t38072_exn isa MLException); rethrow(); end
        t38071_tryd = false
        if !t38071_tryd
            if ((t38072_exn) isa Not_found)
                t38073_scrut = t38069_a
                t38074_m = nothing
                t38075_md = false
                if !t38075_md
                    l38076_f = nothing
                    l38077_x = nothing
                    if ((t38073_scrut) isa Application)
                        l38076_f = getfield((t38073_scrut), :fn)
                        l38077_x = getfield((t38073_scrut), :arg)
                        t38078_scrut = l38076_f
                        t38079_m = nothing
                        t38080_md = false
                        if !t38080_md
                            if (((t38078_scrut) isa Constant) && (ml_equal((getfield((t38078_scrut), :name)), "NUMERAL")))
                                t38079_m = false
                                t38080_md = true
                            end
                        end
                        if !t38080_md
                            t38079_m = true
                            t38080_md = true
                        end
                        if !t38080_md
                            throw(Match_failure("smt.ml", 310, 17))
                        end
                        if (t38079_m)
                            l38081_i = t38067_g(t38068_a, l38076_f)
                            t38082_tp = t38067_g(t38068_a, l38077_x)
                            t38083_ar = (l38081_i, t38082_tp)
                            t38074_m = ml_hashtbl_find(getfield((t38068_a), :f4), t38083_ar)
                            t38075_md = true
                        end
                    end
                end
                if !t38075_md
                    t38084_ar = ((t37770_g))(t38069_a)
                    t38074_m = ml_hashtbl_find(getfield((t38068_a), :f3), t38084_ar)
                    t38075_md = true
                end
                if !t38075_md
                    throw(Match_failure("smt.ml", 308, 10))
                end
                l38085_k = t38074_m
                t38086_disc = ml_hashtbl_add(getfield((t38068_a), :f5), t38069_a, l38085_k)
                t38070_tryr = l38085_k
                t38071_tryd = true
            end
        end
        if !t38071_tryd; rethrow(); end
    end
    return t38070_tryr
end
function t38067_g(t38087_a)
    @nospecialize t38087_a
    return (t38088_a) -> begin
    @nospecialize t38088_a
        return t38067_g(t38087_a, t38088_a)
end
end
# source smt.ml:316:1019702
function t38089_g(t38090_a, t38091_a)
    @nospecialize t38090_a
    @nospecialize t38091_a
    t38092_scrut = t38091_a
    t38093_m = nothing
    t38094_md = false
    if !t38094_md
        l38095_t = nothing
        if (((t38092_scrut) isa Application) && (((getfield((t38092_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t38092_scrut), :fn)), :name)), "~"))))
            l38095_t = getfield((t38092_scrut), :arg)
            t38096_ar = t38089_g(t38090_a, l38095_t)
            t38093_m = ml_ilxor(t38096_ar, 1)
            t38094_md = true
        end
    end
    if !t38094_md
        t38097_ar = t38067_g(t38090_a, t38091_a)
        l38098_v = ml_array_get(getfield((t38090_a), :f10), t38097_ar)
        t38099_ifr = nothing
        if (ml_lt(l38098_v, 0))
            t38099_ifr = ml_raise(Not_found())
        else
            t38099_ifr = ml_imul(2, l38098_v)
        end
        t38093_m = t38099_ifr
        t38094_md = true
    end
    if !t38094_md
        throw(Match_failure("smt.ml", 317, 2))
    end
    return t38093_m
end
function t38089_g(t38100_a)
    @nospecialize t38100_a
    return (t38101_a) -> begin
    @nospecialize t38101_a
        return t38089_g(t38100_a, t38101_a)
end
end
# source smt.ml:328:1020300
function t38102_g(t38103_a, t38104_a)
    @nospecialize t38103_a
    @nospecialize t38104_a
    t38105_scrut = t38104_a
    t38106_m = nothing
    t38107_md = false
    if !t38107_md
        l38108_t = nothing
        if (((t38105_scrut) isa Application) && (((getfield((t38105_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t38105_scrut), :fn)), :name)), "~"))))
            l38108_t = getfield((t38105_scrut), :arg)
            t38109_ar = t38102_g(t38103_a, l38108_t)
            t38106_m = ml_ilxor(t38109_ar, 1)
            t38107_md = true
        end
    end
    if !t38107_md
        l38110_i = t37937_g(t38103_a, t38104_a)
        t38111_ar = ml_array_get(getfield((t38103_a), :f10), l38110_i)
        t38112_ifr = nothing
        if (ml_ge(t38111_ar, 0))
            t38113_ar = ml_array_get(getfield((t38103_a), :f10), l38110_i)
            t38112_ifr = ml_imul(2, t38113_ar)
        else
            l38114_v = t36991_g(getfield((t38103_a), :f1), t38104_a)
            t38115_disc = ml_array_set!(getfield((t38103_a), :f10), l38110_i, l38114_v)
            t38116_sv = t36975_g(getfield((t38103_a), :f21), l38114_v, l38110_i)
            setfield!(t38103_a, :f21, t38116_sv)
            t38117_disc = nothing
            t38118_disc = ml_array_set!(getfield((t38103_a), :f21), l38114_v, l38110_i)
            t38119_sv = t36975_g(getfield((t38103_a), :f22), l38114_v, 0)
            setfield!(t38103_a, :f22, t38119_sv)
            t38120_disc = nothing
            t38121_sv = t36975_g(getfield((t38103_a), :f23), l38114_v, NIL)
            setfield!(t38103_a, :f23, t38121_sv)
            t38122_disc = nothing
            t38123_ar = ((t38102_g))(t38103_a)
            t38124_lv = (((((t37698_g))(getfield((t38103_a), :f1)))(t38123_ar))(l38114_v))(t38104_a)
            l38125_k = getfield((t38124_lv), 1)
            l38126_args = getfield((t38124_lv), 2)
            t38127_disc = ml_array_set!(getfield((t38103_a), :f22), l38114_v, l38125_k)
            t38128_disc = ml_array_set!(getfield((t38103_a), :f23), l38114_v, l38126_args)
            t38112_ifr = ml_imul(2, l38114_v)
        end
        t38106_m = t38112_ifr
        t38107_md = true
    end
    if !t38107_md
        throw(Match_failure("smt.ml", 329, 2))
    end
    return t38106_m
end
function t38102_g(t38129_a)
    @nospecialize t38129_a
    return (t38130_a) -> begin
    @nospecialize t38130_a
        return t38102_g(t38129_a, t38130_a)
end
end
# source smt.ml:350:1021263
const t38131_g = let
    l38132_f = t5809_g("F")
    (t38133_a) -> begin
    @nospecialize t38133_a
        return (t38134_a) -> begin
    @nospecialize t38134_a
            return (t38135_a) -> begin
    @nospecialize t38135_a
                l38136_guards = (((t339_g))(t38133_a))(t38134_a)
                t38137_ar = ((t36926_g))(t38135_a)
    return (((t339_g))((t38138_a) -> begin
    @nospecialize t38138_a
                    l38139_tm = concl(t38138_a)
                    t38140_ifr = nothing
                    if (ml_eq(l38139_tm, l38132_f))
                        t38140_ifr = NIL
                    else
                        t38141_ar = ((t36844_g))(l38139_tm)
                        t38140_ifr = (((t339_g))(t38133_a))(t38141_ar)
                    end
                    t38142_tp = t38140_ifr
    return (l38136_guards, t38142_tp, t38138_a)
end))(t38137_ar)
end
end
end
end
# source smt.ml:359:1021505
function t38143_g(t38144_a)
    @nospecialize t38144_a
    l38145_guards = getfield((t38144_a), 1)
    l38146_disjs = getfield((t38144_a), 2)
    t38148_ar = (((t339_g))((t38147_a) -> begin
    @nospecialize t38147_a
    return ml_ilxor(t38147_a, 1)
end))(l38145_guards)
    t38149_ar = ml_append_list(t38148_ar, l38146_disjs)
    return t918_g(t38149_ar)
end
# source smt.ml:367:1021916
const t38150_g = let
    l38151_f = t5809_g("F")
    (t38152_a) -> begin
    @nospecialize t38152_a
        return (t38153_a) -> begin
    @nospecialize t38153_a
            return (t38154_a) -> begin
    @nospecialize t38154_a
                return (t38155_a) -> begin
    @nospecialize t38155_a
                    t38156_ar = ((t38102_g))(t38152_a)
                    t38157_ar = ((((t38131_g))(t38156_ar))(t38153_a))(t38155_a)
    return ml_list_iter((t38158_a) -> begin
    @nospecialize t38158_a
                        l38162_c = t38158_a
                        l38159_guards = getfield((t38158_a), 1)
                        l38160_disjs = getfield((t38158_a), 2)
                        l38161_th_ = getfield((t38158_a), 3)
                        l38163_key = t38143_g(l38162_c)
                        t38164_ar = ml_hashtbl_mem(getfield((t38152_a), :f26), l38163_key)
                        t38165_ifr = nothing
                        if (ml_not(t38164_ar))
                            t38166_disc = ml_hashtbl_add(getfield((t38152_a), :f26), l38163_key, nothing)
                            t38167_ifr = nothing
                            if (ml_neq(l38160_disjs, NIL))
                                t38168_sv = t36975_g(getfield((t38152_a), :f24), getfield((t38152_a), :f25), (NIL, NIL))
                                setfield!(t38152_a, :f24, t38168_sv)
                                t38169_disc = nothing
                                t38170_disc = ml_array_set!(getfield((t38152_a), :f24), getfield((t38152_a), :f25), (l38159_guards, l38160_disjs))
                                t38171_sv = ml_iadd(getfield((t38152_a), :f25), 1)
                                setfield!(t38152_a, :f25, t38171_sv)
                                t38167_ifr = nothing
                            end
                            t38172_disc = t38167_ifr
                            t38173_lazy = ml_lazy(() -> begin
                                l38174_tm = concl(l38161_th_)
                                t38175_ifr = nothing
                                if (ml_eq(l38174_tm, l38151_f))
                                    t38175_ifr = l38161_th_
                                else
                                    t38176_ar = ((t36870_g))(l38174_tm)
                                    t38175_ifr = EQ_MP(t38176_ar, l38161_th_)
                                end
                                l38177_th__ = t38175_ifr
                                t38178_ifr = nothing
                                if (t38154_a)
                                    t38178_ifr = ((t36819_g))(l38177_th__)
                                else
                                    t38178_ifr = l38177_th__
                                end
                                return t38178_ifr
                            end)
                            t38179_c = t38173_lazy
                            t38180_ar = _C199(t38179_c)
                            t38165_ifr = t37124_g(getfield((t38152_a), :f1), l38163_key, t38180_ar)
                        end
    return t38165_ifr
end, t38157_ar)
end
end
end
end
end
# source smt.ml:389:1022883
function t38181_g(t38182_a, t38183_a)
    @nospecialize t38182_a
    @nospecialize t38183_a
    t38184_tryr = nothing
    try
        t38186_ar = hyp(t38183_a)
        t38187_ar = ((t38089_g))(t38182_a)
        t38188_ar = ((((t38131_g))(t38187_ar))(t38186_ar))(t38183_a)
        t38184_tryr = t620_g((t38189_a) -> begin
    @nospecialize t38189_a
            t38190_ar = t38143_g(t38189_a)
            t38191_ar = ml_hashtbl_mem(getfield((t38182_a), :f26), t38190_ar)
    return ml_not(t38191_ar)
end, t38188_ar)
    catch t38192_exn
        if !(t38192_exn isa MLException); rethrow(); end
        t38185_tryd = false
        if !t38185_tryd
            if ((t38192_exn) isa Not_found)
                t38184_tryr = true
                t38185_tryd = true
            end
        end
        if !t38185_tryd; rethrow(); end
    end
    return t38184_tryr
end
function t38181_g(t38193_a)
    @nospecialize t38193_a
    return (t38194_a) -> begin
    @nospecialize t38194_a
        return t38181_g(t38193_a, t38194_a)
end
end
# source smt.ml:404:1023780
function t38195_g(t38196_a)
    @nospecialize t38196_a
    l38197_s = getfield((t38196_a), :f1)
    l38198_rel = ml_array_make(getfield((l38197_s), :f1), false)
    l38201_holds = (t38199_a) -> begin
    @nospecialize t38199_a
        t38200_ar = ml_array_get(getfield((l38197_s), :f3), t38199_a)
    return ml_eq(t38200_ar, 1)
end
    l38204_tl = (t38202_a) -> begin
    @nospecialize t38202_a
        t38203_ifr = nothing
        if (((l38201_holds))(t38202_a))
            t38203_ifr = t38202_a
        else
            t38203_ifr = ml_ilxor(t38202_a, 1)
        end
    return t38203_ifr
end
    t38205_cell = MLRef(nothing)
    t38206_cell = MLRef(nothing)
    t38205_cell[] = (t38207_a) -> begin
    @nospecialize t38207_a
        l38208_v = ml_ilsr(t38207_a, 1)
        t38209_ar = ml_array_get(l38198_rel, l38208_v)
        t38210_ifr = nothing
        if (ml_not(t38209_ar))
            t38211_disc = ml_array_set!(l38198_rel, l38208_v, true)
            t38212_ar = ml_iland(t38207_a, 1)
            l38213_pos = ml_eq(t38212_ar, 0)
            t38214_tp = ml_array_get(getfield((t38196_a), :f23), l38208_v)
            t38215_tp = ml_array_get(getfield((t38196_a), :f22), l38208_v)
            t38216_scrut = (t38215_tp, t38214_tp)
            t38217_m = nothing
            t38218_md = false
            if !t38218_md
                l38220_a = nothing
                l38219_b = nothing
                if ((ml_equal((getfield((t38216_scrut), 1)), 1)) && (((getfield((t38216_scrut), 2)) isa PCons) && (((getfield((getfield((t38216_scrut), 2)), :tail)) isa PCons) && ((getfield((getfield((getfield((t38216_scrut), 2)), :tail)), :tail)) isa PNil))))
                    l38220_a = getfield((getfield((t38216_scrut), 2)), :head)
                    l38219_b = getfield((getfield((getfield((t38216_scrut), 2)), :tail)), :head)
                    t38221_ifr = nothing
                    if (l38213_pos)
                        t38222_disc = ((t38205_cell[]))(l38220_a)
                        t38221_ifr = ((t38205_cell[]))(l38219_b)
                    else
                        t38223_c = ml_ilxor(l38219_b, 1)
                        t38224_c = PCons(t38223_c, NIL)
                        t38225_c = ml_ilxor(l38220_a, 1)
                        t38226_ar = PCons(t38225_c, t38224_c)
                        t38221_ifr = ((t38206_cell[]))(t38226_ar)
                    end
                    t38217_m = t38221_ifr
                    t38218_md = true
                end
            end
            if !t38218_md
                l38228_a = nothing
                l38227_b = nothing
                if ((ml_equal((getfield((t38216_scrut), 1)), 2)) && (((getfield((t38216_scrut), 2)) isa PCons) && (((getfield((getfield((t38216_scrut), 2)), :tail)) isa PCons) && ((getfield((getfield((getfield((t38216_scrut), 2)), :tail)), :tail)) isa PNil))))
                    l38228_a = getfield((getfield((t38216_scrut), 2)), :head)
                    l38227_b = getfield((getfield((getfield((t38216_scrut), 2)), :tail)), :head)
                    t38229_ifr = nothing
                    if (l38213_pos)
                        t38229_ifr = ((t38206_cell[]))(PCons(l38228_a, PCons(l38227_b, NIL)))
                    else
                        t38230_ar = ml_ilxor(l38228_a, 1)
                        t38231_disc = ((t38205_cell[]))(t38230_ar)
                        t38232_ar = ml_ilxor(l38227_b, 1)
                        t38229_ifr = ((t38205_cell[]))(t38232_ar)
                    end
                    t38217_m = t38229_ifr
                    t38218_md = true
                end
            end
            if !t38218_md
                l38234_a = nothing
                l38233_b = nothing
                if ((ml_equal((getfield((t38216_scrut), 1)), 3)) && (((getfield((t38216_scrut), 2)) isa PCons) && (((getfield((getfield((t38216_scrut), 2)), :tail)) isa PCons) && ((getfield((getfield((getfield((t38216_scrut), 2)), :tail)), :tail)) isa PNil))))
                    l38234_a = getfield((getfield((t38216_scrut), 2)), :head)
                    l38233_b = getfield((getfield((getfield((t38216_scrut), 2)), :tail)), :head)
                    t38235_ifr = nothing
                    if (l38213_pos)
                        t38236_c = ml_ilxor(l38234_a, 1)
                        t38237_ar = PCons(t38236_c, PCons(l38233_b, NIL))
                        t38235_ifr = ((t38206_cell[]))(t38237_ar)
                    else
                        t38238_disc = ((t38205_cell[]))(l38234_a)
                        t38239_ar = ml_ilxor(l38233_b, 1)
                        t38235_ifr = ((t38205_cell[]))(t38239_ar)
                    end
                    t38217_m = t38235_ifr
                    t38218_md = true
                end
            end
            if !t38218_md
                l38241_a = nothing
                l38240_b = nothing
                if ((ml_equal((getfield((t38216_scrut), 1)), 4)) && (((getfield((t38216_scrut), 2)) isa PCons) && (((getfield((getfield((t38216_scrut), 2)), :tail)) isa PCons) && ((getfield((getfield((getfield((t38216_scrut), 2)), :tail)), :tail)) isa PNil))))
                    l38241_a = getfield((getfield((t38216_scrut), 2)), :head)
                    l38240_b = getfield((getfield((getfield((t38216_scrut), 2)), :tail)), :head)
                    t38242_ar = ((l38204_tl))(l38241_a)
                    t38243_disc = ((t38205_cell[]))(t38242_ar)
                    t38244_ar = ((l38204_tl))(l38240_b)
                    t38217_m = ((t38205_cell[]))(t38244_ar)
                    t38218_md = true
                end
            end
            if !t38218_md
                l38247_a = nothing
                l38246_b = nothing
                l38245_c = nothing
                if ((ml_equal((getfield((t38216_scrut), 1)), 5)) && (((getfield((t38216_scrut), 2)) isa PCons) && (((getfield((getfield((t38216_scrut), 2)), :tail)) isa PCons) && (((getfield((getfield((getfield((t38216_scrut), 2)), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((getfield((t38216_scrut), 2)), :tail)), :tail)), :tail)) isa PNil)))))
                    l38247_a = getfield((getfield((t38216_scrut), 2)), :head)
                    l38246_b = getfield((getfield((getfield((t38216_scrut), 2)), :tail)), :head)
                    l38245_c = getfield((getfield((getfield((getfield((t38216_scrut), 2)), :tail)), :tail)), :head)
                    t38248_ar = ((l38204_tl))(l38245_c)
                    t38249_disc = ((t38205_cell[]))(t38248_ar)
                    t38250_ifr = nothing
                    if (((l38201_holds))(l38245_c))
                        t38250_ifr = l38247_a
                    else
                        t38250_ifr = l38246_b
                    end
                    t38251_ar = t38250_ifr
                    t38252_ar = ((l38204_tl))(t38251_ar)
                    t38217_m = ((t38205_cell[]))(t38252_ar)
                    t38218_md = true
                end
            end
            if !t38218_md
                t38217_m = nothing
                t38218_md = true
            end
            if !t38218_md
                throw(Match_failure("smt.ml", 414, 6))
            end
            t38210_ifr = t38217_m
        end
    return t38210_ifr
end
    t38206_cell[] = (t38253_a) -> begin
    @nospecialize t38253_a
        l38254_ts = t640_g(l38201_holds, t38253_a)
        t38257_ar = t620_g((t38255_a) -> begin
    @nospecialize t38255_a
            t38256_ar = ml_ilsr(t38255_a, 1)
    return ml_array_get(l38198_rel, t38256_ar)
end, l38254_ts)
        t38258_ifr = nothing
        if (ml_not(t38257_ar))
            t38259_ar = t325_g(l38254_ts)
            t38258_ifr = ((t38205_cell[]))(t38259_ar)
        end
    return t38258_ifr
end
    t38262_disc = ml_list_iter((t38260_a) -> begin
    @nospecialize t38260_a
        t38261_ar = ((l38204_tl))(t38260_a)
    return ((t38205_cell[]))(t38261_ar)
end, getfield((t38196_a), :f19))
    l38263_progress = ml_ref(true)
    while true
        if !(ml_deref(l38263_progress)); break; end
        t38264_disc = ml_assign!(l38263_progress, false)
        t38265_lo = 0
        t38266_hi = ml_isub(getfield((t38196_a), :f25), 1)
        for l38267_i = t38265_lo:t38266_hi
            t38268_lv = ml_array_get(getfield((t38196_a), :f24), l38267_i)
            l38269_guards = getfield((t38268_lv), 1)
            l38270_disjs = getfield((t38268_lv), 2)
            t38275_bl = t592_g((t38271_a) -> begin
    @nospecialize t38271_a
                t38272_bl = ((l38201_holds))(t38271_a)
                t38273_br = false
                if t38272_bl
                    t38274_ar = ml_ilsr(t38271_a, 1)
                    t38273_br = ml_array_get(l38198_rel, t38274_ar)
                end
    return t38273_br
end, l38269_guards)
            t38276_br = false
            if t38275_bl
                t38281_ar = t620_g((t38277_a) -> begin
    @nospecialize t38277_a
                    t38278_bl = ((l38201_holds))(t38277_a)
                    t38279_br = false
                    if t38278_bl
                        t38280_ar = ml_ilsr(t38277_a, 1)
                        t38279_br = ml_array_get(l38198_rel, t38280_ar)
                    end
    return t38279_br
end, l38270_disjs)
                t38276_br = ml_not(t38281_ar)
            end
            t38282_ifr = nothing
            if (t38276_br)
                t38283_disc = ((t38206_cell[]))(l38270_disjs)
                t38282_ifr = ml_assign!(l38263_progress, true)
            end
            t38284_disc = t38282_ifr
        end
        t38285_disc = nothing
    end
    t38286_disc = nothing
    l38287_vars = ml_ref(NIL)
    t38288_lo = ml_isub(getfield((l38197_s), :f1), 1)
    t38289_hi = 0
    for l38290_v = t38288_lo:-1:t38289_hi
        t38291_bl = ml_array_get(l38198_rel, l38290_v)
        t38292_br = false
        if t38291_bl
            t38293_ar = ml_array_get(getfield((t38196_a), :f22), l38290_v)
            t38292_br = ml_lt(t38293_ar, 6)
        end
        t38294_ifr = nothing
        if (t38292_br)
            t38295_c = ml_deref(l38287_vars)
            t38296_ar = ml_imul(2, l38290_v)
            t38297_tp = ((l38201_holds))(t38296_ar)
            t38298_c = (l38290_v, t38297_tp)
            t38299_ar = PCons(t38298_c, t38295_c)
            t38294_ifr = ml_assign!(l38287_vars, t38299_ar)
        end
        t38300_disc = t38294_ifr
    end
    t38301_disc = nothing
    return ml_deref(l38287_vars)
end
# source smt.ml:461:1026467
const t38302_g = let
    l38303_t = t5809_g("T")
    l38304_f = t5809_g("F")
    l38305_nt = t5809_g("~T")
    l38306_nf = t5809_g("~F")
    t38307_ar = t5809_g("~T <=> F")
    l38308_pth_nt = ((t14044_g))(t38307_ar)
    t38309_ar = t5809_g("~F <=> T")
    l38310_pth_nf = ((t14044_g))(t38309_ar)
    (t38311_a) -> begin
    @nospecialize t38311_a
        return (t38312_a) -> begin
    @nospecialize t38312_a
            l38313_s = getfield((t38311_a), :f1)
            l38314_tt = t37937_g(t38311_a, l38303_t)
            l38315_ff = t37937_g(t38311_a, l38304_f)
            t38316_cell = MLRef(nothing)
            t38316_cell[] = (t38317_a) -> begin
    @nospecialize t38317_a
                return (t38318_a) -> begin
    @nospecialize t38318_a
                    t38319_ifr = nothing
                    if (t764_g(t38317_a, t38318_a))
                        t38319_ifr = t38318_a
                    else
                        t38320_scrut = ml_array_get(getfield((t38311_a), :f7), t38317_a)
                        t38321_m = nothing
                        t38322_md = false
                        if !t38322_md
                            if (((t38320_scrut) isa Application) && (((getfield((t38320_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t38320_scrut), :fn)), :name)), "~"))))
                                t38323_ar = ml_array_get(getfield((t38311_a), :f9), t38317_a)
                                t38321_m = (((t38316_cell[]))(t38323_ar))(PCons(t38317_a, t38318_a))
                                t38322_md = true
                            end
                        end
                        if !t38322_md
                            t38321_m = PCons(t38317_a, t38318_a)
                            t38322_md = true
                        end
                        if !t38322_md
                            throw(Match_failure("smt.ml", 471, 6))
                        end
                        t38319_ifr = t38321_m
                    end
    return t38319_ifr
end
end
            l38324_bargs = t450_g(t38316_cell[], getfield((t38311_a), :f18), NIL)
            l38327_negs = t620_g((t38325_a) -> begin
    @nospecialize t38325_a
                t38326_ar = ml_array_get(getfield((t38311_a), :f7), t38325_a)
    return t2153_g(t38326_ar)
end, l38324_bargs)
            t38328_ifr = nothing
            if (l38327_negs)
                t38328_ifr = t37937_g(t38311_a, l38305_nt)
            else
                t38328_ifr = -1
            end
            l38329_tnt = t38328_ifr
            t38330_ifr = nothing
            if (l38327_negs)
                t38330_ifr = t37937_g(t38311_a, l38306_nf)
            else
                t38330_ifr = -1
            end
            l38331_tnf = t38330_ifr
            l38336_sides = (t38332_a) -> begin
    @nospecialize t38332_a
                t38333_tp = ml_array_get(getfield((t38311_a), :f9), t38332_a)
                t38334_ar = ml_array_get(getfield((t38311_a), :f8), t38332_a)
                t38335_tp = ml_array_get(getfield((t38311_a), :f9), t38334_ar)
    return (t38335_tp, t38333_tp)
end
            t38347_ar = (((t339_g))((t38337_a) -> begin
    @nospecialize t38337_a
                l38338_v = getfield((t38337_a), 1)
                l38339_b = getfield((t38337_a), 2)
                l38340_i = ml_array_get(getfield((t38311_a), :f21), l38338_v)
                t38341_bl = l38339_b
                t38342_br = false
                if t38341_bl
                    t38343_ar = ml_array_get(getfield((l38313_s), :f2), l38338_v)
                    t38342_br = is_eq(t38343_ar)
                end
                t38344_ifr = nothing
                if (t38342_br)
                    t38344_ifr = ((l38336_sides))(l38340_i)
                else
                    t38345_ifr = nothing
                    if (l38339_b)
                        t38345_ifr = l38314_tt
                    else
                        t38345_ifr = l38315_ff
                    end
                    t38346_tp = t38345_ifr
                    t38344_ifr = (l38340_i, t38346_tp)
                end
    return t38344_ifr
end))(t38312_a)
            l38348_ends = ml_array_of_list(t38347_ar)
            l38349_atoms = ml_array_of_list(t38312_a)
            l38350_n = getfield((t38311_a), :f6)
            l38351_active = ml_array_make(l38350_n, false)
            l38353_uf = ml_array_init_ml(l38350_n, (t38352_a) -> begin
    @nospecialize t38352_a
    return t38352_a
end)
            l38354_size = ml_array_make(l38350_n, 1)
            l38355_uses = ml_array_make(l38350_n, NIL)
            l38356_sigs = ml_hashtbl_create(1000)
            l38357_parent = ml_array_make(l38350_n, -1)
            l38358_label = ml_array_make(l38350_n, -1)
            t38359_cell = MLRef(nothing)
            t38359_cell[] = (t38360_a) -> begin
    @nospecialize t38360_a
                l38361_j = ml_array_get(l38353_uf, t38360_a)
                t38362_ifr = nothing
                if (ml_eq(l38361_j, t38360_a))
                    t38362_ifr = t38360_a
                else
                    l38363_k = ((t38359_cell[]))(l38361_j)
                    t38364_disc = ml_array_set!(l38353_uf, t38360_a, l38363_k)
                    t38362_ifr = l38363_k
                end
    return t38362_ifr
end
            t38365_cell = MLRef(nothing)
            t38365_cell[] = (t38366_a) -> begin
    @nospecialize t38366_a
                t38367_ar = ml_array_get(l38351_active, t38366_a)
                t38368_ifr = nothing
                if (ml_not(t38367_ar))
                    t38369_disc = ml_array_set!(l38351_active, t38366_a, true)
                    l38370_j = ml_array_get(getfield((t38311_a), :f8), t38366_a)
                    t38371_ifr = nothing
                    if (ml_ge(l38370_j, 0))
                        l38372_k = ml_array_get(getfield((t38311_a), :f9), t38366_a)
                        t38373_disc = ((t38365_cell[]))(l38370_j)
                        t38374_disc = ((t38365_cell[]))(l38372_k)
                        t38375_c = ml_array_get(l38355_uses, l38370_j)
                        t38376_ar = PCons(t38366_a, t38375_c)
                        t38377_disc = ml_array_set!(l38355_uses, l38370_j, t38376_ar)
                        t38378_c = ml_array_get(l38355_uses, l38372_k)
                        t38379_ar = PCons(t38366_a, t38378_c)
                        t38380_disc = ml_array_set!(l38355_uses, l38372_k, t38379_ar)
                        t38371_ifr = ml_hashtbl_add(l38356_sigs, (l38370_j, l38372_k), t38366_a)
                    end
                    t38368_ifr = t38371_ifr
                end
    return t38368_ifr
end
            t38381_cell = MLRef(nothing)
            t38381_cell[] = (t38382_a) -> begin
    @nospecialize t38382_a
                return (t38383_a) -> begin
    @nospecialize t38383_a
                    return (t38384_a) -> begin
    @nospecialize t38384_a
                        l38385_i_ = ml_array_get(l38357_parent, t38382_a)
                        l38386_l_ = ml_array_get(l38358_label, t38382_a)
                        t38387_disc = ml_array_set!(l38357_parent, t38382_a, t38383_a)
                        t38388_disc = ml_array_set!(l38358_label, t38382_a, t38384_a)
                        t38389_ifr = nothing
                        if (ml_ge(l38385_i_, 0))
                            t38389_ifr = ((((t38381_cell[]))(l38385_i_))(t38382_a))(l38386_l_)
                        end
    return t38389_ifr
end
end
end
            t38390_cell = MLRef(nothing)
            t38390_cell[] = (t38391_a) -> begin
    @nospecialize t38391_a
                t38392_scrut = t38391_a
                t38393_m = nothing
                t38394_md = false
                if !t38394_md
                    if ((t38392_scrut) isa PNil)
                        t38393_m = nothing
                        t38394_md = true
                    end
                end
                if !t38394_md
                    l38396_a = nothing
                    l38397_b = nothing
                    l38398_l = nothing
                    l38395_rest = nothing
                    if ((t38392_scrut) isa PCons)
                        l38396_a = getfield((getfield((t38392_scrut), :head)), 1)
                        l38397_b = getfield((getfield((t38392_scrut), :head)), 2)
                        l38398_l = getfield((getfield((t38392_scrut), :head)), 3)
                        l38395_rest = getfield((t38392_scrut), :tail)
                        l38399_ra = ((t38359_cell[]))(l38396_a)
                        l38400_rb = ((t38359_cell[]))(l38397_b)
                        t38401_ifr = nothing
                        if (ml_eq(l38399_ra, l38400_rb))
                            t38401_ifr = ((t38390_cell[]))(l38395_rest)
                        else
                            t38402_ar = ml_array_get(l38354_size, l38400_rb)
                            t38403_ar = ml_array_get(l38354_size, l38399_ra)
                            t38404_ifr = nothing
                            if (ml_le(t38403_ar, t38402_ar))
                                t38404_ifr = (l38399_ra, l38400_rb)
                            else
                                t38404_ifr = (l38400_rb, l38399_ra)
                            end
                            t38405_lv = t38404_ifr
                            l38406_ra = getfield((t38405_lv), 1)
                            l38407_rb = getfield((t38405_lv), 2)
                            t38408_disc = ((((t38381_cell[]))(l38396_a))(l38397_b))(l38398_l)
                            t38409_disc = ml_array_set!(l38353_uf, l38406_ra, l38407_rb)
                            t38410_ar = ml_array_get(l38354_size, l38406_ra)
                            t38411_ar = ml_array_get(l38354_size, l38407_rb)
                            t38412_ar = ml_iadd(t38411_ar, t38410_ar)
                            t38413_disc = ml_array_set!(l38354_size, l38407_rb, t38412_ar)
                            t38414_ar = ml_array_get(l38355_uses, l38406_ra)
                            l38430_more = t450_g((t38415_a) -> begin
    @nospecialize t38415_a
                                return (t38416_a) -> begin
    @nospecialize t38416_a
                                    t38417_ar = ml_array_get(getfield((t38311_a), :f9), t38415_a)
                                    t38418_tp = ((t38359_cell[]))(t38417_ar)
                                    t38419_ar = ml_array_get(getfield((t38311_a), :f8), t38415_a)
                                    t38420_tp = ((t38359_cell[]))(t38419_ar)
                                    l38421_key = (t38420_tp, t38418_tp)
                                    t38422_tryr = nothing
                                    try
                                        l38424_q = ml_hashtbl_find(l38356_sigs, l38421_key)
                                        t38425_ar = ((t38359_cell[]))(t38415_a)
                                        t38426_ar = ((t38359_cell[]))(l38424_q)
                                        t38427_ifr = nothing
                                        if (ml_eq(t38426_ar, t38425_ar))
                                            t38427_ifr = t38416_a
                                        else
                                            t38427_ifr = PCons((t38415_a, l38424_q, -1), t38416_a)
                                        end
                                        t38422_tryr = t38427_ifr
                                    catch t38428_exn
                                        if !(t38428_exn isa MLException); rethrow(); end
                                        t38423_tryd = false
                                        if !t38423_tryd
                                            if ((t38428_exn) isa Not_found)
                                                t38429_disc = ml_hashtbl_add(l38356_sigs, l38421_key, t38415_a)
                                                t38422_tryr = t38416_a
                                                t38423_tryd = true
                                            end
                                        end
                                        if !t38423_tryd; rethrow(); end
                                    end
    return t38422_tryr
end
end, t38414_ar, l38395_rest)
                            t38431_ar = ml_array_get(l38355_uses, l38407_rb)
                            t38432_ar = ml_array_get(l38355_uses, l38406_ra)
                            t38433_ar = ml_list_rev_append(t38432_ar, t38431_ar)
                            t38434_disc = ml_array_set!(l38355_uses, l38407_rb, t38433_ar)
                            t38401_ifr = ((t38390_cell[]))(l38430_more)
                        end
                        t38393_m = t38401_ifr
                        t38394_md = true
                    end
                end
                if !t38394_md
                    throw(Match_failure("smt.ml", 506, 6))
                end
    return t38393_m
end
            l38443_is_diseq = (t38435_a) -> begin
    @nospecialize t38435_a
                t38436_ar = ml_array_get(l38349_atoms, t38435_a)
                t38437_ar = ml_snd(t38436_ar)
                t38438_bl = ml_not(t38437_ar)
                t38439_br = false
                if t38438_bl
                    t38440_ar = ml_array_get(l38349_atoms, t38435_a)
                    t38441_ar = ml_fst(t38440_ar)
                    t38442_ar = ml_array_get(getfield((l38313_s), :f2), t38441_ar)
                    t38439_br = is_eq(t38442_ar)
                end
    return t38439_br
end
            t38444_disc = ((t38365_cell[]))(l38314_tt)
            t38445_disc = ((t38365_cell[]))(l38315_ff)
            t38450_disc = ml_array_iter((t38446_a) -> begin
    @nospecialize t38446_a
                l38447_a = getfield((t38446_a), 1)
                l38448_b = getfield((t38446_a), 2)
                t38449_disc = ((t38365_cell[]))(l38447_a)
    return ((t38365_cell[]))(l38448_b)
end, l38348_ends)
            t38451_ifr = nothing
            if (ml_eq(l38324_bargs, NIL))
                t38451_ifr = MLArray(Any[])
            else
                t38452_ar = ml_array_to_list(l38349_atoms)
                t38468_ar = t669_g((t38453_a) -> begin
    @nospecialize t38453_a
                    l38454_v = getfield((t38453_a), 1)
                    l38455_b = getfield((t38453_a), 2)
                    l38456_tm = ml_array_get(getfield((l38313_s), :f2), l38454_v)
                    t38457_ar = is_eq(l38456_tm)
                    t38458_ifr = nothing
                    if (ml_not(t38457_ar))
                        t38458_ifr = t266_g(nothing)
                    else
                        l38459_e = ml_array_get(getfield((t38311_a), :f21), l38454_v)
                        t38460_ar = t764_g(l38459_e, l38324_bargs)
                        t38461_ifr = nothing
                        if (ml_not(t38460_ar))
                            t38461_ifr = t266_g(nothing)
                        else
                            t38462_ifr = nothing
                            if (l38455_b)
                                t38463_ar = ASSUME(l38456_tm)
                                t38464_tp = ((t6490_g))(t38463_ar)
                                t38462_ifr = (l38459_e, l38314_tt, t38464_tp)
                            else
                                t38465_ar = ((t7168_g))(l38456_tm)
                                t38466_ar = ASSUME(t38465_ar)
                                t38467_tp = ((t7204_g))(t38466_ar)
                                t38462_ifr = (l38459_e, l38315_ff, t38467_tp)
                            end
                            t38461_ifr = t38462_ifr
                        end
                        t38458_ifr = t38461_ifr
                    end
    return t38458_ifr
end, t38452_ar)
                t38469_ifr = nothing
                if (l38327_negs)
                    t38469_ifr = PCons((l38329_tnt, l38315_ff, l38308_pth_nt), PCons((l38331_tnf, l38314_tt, l38310_pth_nf), NIL))
                else
                    t38469_ifr = NIL
                end
                t38470_ar = t38469_ifr
                t38471_ar = ml_append_list(t38470_ar, t38468_ar)
                t38451_ifr = ml_array_of_list(t38471_ar)
            end
            l38472_extras = t38451_ifr
            t38477_disc = ml_array_iter((t38473_a) -> begin
    @nospecialize t38473_a
                l38474_a = getfield((t38473_a), 1)
                l38475_b = getfield((t38473_a), 2)
                t38476_disc = ((t38365_cell[]))(l38474_a)
    return ((t38365_cell[]))(l38475_b)
end, l38472_extras)
            t38486_disc = ml_array_iteri((t38478_a) -> begin
    @nospecialize t38478_a
                return (t38479_a) -> begin
    @nospecialize t38479_a
                    l38480_a = getfield((t38479_a), 1)
                    l38481_b = getfield((t38479_a), 2)
                    t38482_bl = ml_neq(l38480_a, l38481_b)
                    t38483_br = false
                    if t38482_bl
                        t38484_ar = ((l38443_is_diseq))(t38478_a)
                        t38483_br = ml_not(t38484_ar)
                    end
                    t38485_ifr = nothing
                    if (t38483_br)
                        t38485_ifr = ((t38390_cell[]))(PCons((l38480_a, l38481_b, t38478_a), NIL))
                    end
    return t38485_ifr
end
end, l38348_ends)
            t38494_disc = ml_array_iteri((t38487_a) -> begin
    @nospecialize t38487_a
                return (t38488_a) -> begin
    @nospecialize t38488_a
                    l38489_a = getfield((t38488_a), 1)
                    l38490_b = getfield((t38488_a), 2)
                    t38491_tp = ml_isub(-2, t38487_a)
                    t38492_c = (l38489_a, l38490_b, t38491_tp)
                    t38493_ar = PCons(t38492_c, NIL)
    return ((t38390_cell[]))(t38493_ar)
end
end, l38472_extras)
            l38495_memo = ml_array_make(l38350_n, nothing)
            t38496_cell = MLRef(nothing)
            t38497_cell = MLRef(nothing)
            t38498_cell = MLRef(nothing)
            t38496_cell[] = (t38499_a) -> begin
    @nospecialize t38499_a
                return (t38500_a) -> begin
    @nospecialize t38500_a
                    t38501_cell = MLRef(nothing)
                    t38501_cell[] = (t38502_a) -> begin
    @nospecialize t38502_a
                        return (t38503_a) -> begin
    @nospecialize t38503_a
                            t38504_ifr = nothing
                            if (ml_lt(t38502_a, 0))
                                t38504_ifr = t38503_a
                            else
                                t38505_ar = ml_array_get(l38357_parent, t38502_a)
                                t38504_ifr = (((t38501_cell[]))(t38505_ar))(PCons(t38502_a, t38503_a))
                            end
    return t38504_ifr
end
end
                    t38506_cell = MLRef(nothing)
                    t38506_cell[] = (t38507_a) -> begin
    @nospecialize t38507_a
                        return (t38508_a) -> begin
    @nospecialize t38508_a
                            return (t38509_a) -> begin
    @nospecialize t38509_a
                                t38510_scrut = (t38507_a, t38508_a)
                                t38511_m = nothing
                                t38512_md = false
                                if !t38512_md
                                    l38514_h1 = nothing
                                    l38513_t1 = nothing
                                    l38516_h2 = nothing
                                    l38515_t2 = nothing
                                    if (((getfield((t38510_scrut), 1)) isa PCons) && ((getfield((t38510_scrut), 2)) isa PCons))
                                        l38514_h1 = getfield((getfield((t38510_scrut), 1)), :head)
                                        l38513_t1 = getfield((getfield((t38510_scrut), 1)), :tail)
                                        l38516_h2 = getfield((getfield((t38510_scrut), 2)), :head)
                                        l38515_t2 = getfield((getfield((t38510_scrut), 2)), :tail)
                                        if (ml_eq(l38514_h1, l38516_h2))
                                            t38511_m = ((((t38506_cell[]))(l38513_t1))(l38515_t2))(l38514_h1)
                                            t38512_md = true
                                        end
                                    end
                                end
                                if !t38512_md
                                    t38511_m = t38509_a
                                    t38512_md = true
                                end
                                if !t38512_md
                                    throw(Match_failure("smt.ml", 552, 8))
                                end
    return t38511_m
end
end
end
                    t38517_ar = (((t38501_cell[]))(t38500_a))(NIL)
                    t38518_ar = (((t38501_cell[]))(t38499_a))(NIL)
                    l38519_c = ((((t38506_cell[]))(t38518_ar))(t38517_ar))(-1)
                    t38520_ifr = nothing
                    if (ml_lt(l38519_c, 0))
                        t38520_ifr = ml_failwith("smt_cc: chain")
                    else
                        t38521_cell = MLRef(nothing)
                        t38521_cell[] = (t38522_a) -> begin
    @nospecialize t38522_a
                            t38523_ifr = nothing
                            if (ml_eq(t38522_a, l38519_c))
                                t38523_ifr = NIL
                            else
                                t38524_ar = ml_array_get(l38357_parent, t38522_a)
                                t38525_c = ((t38521_cell[]))(t38524_ar)
                                t38526_c = ((t38498_cell[]))(t38522_a)
                                t38523_ifr = PCons(t38526_c, t38525_c)
                            end
    return t38523_ifr
end
                        t38527_ar = ((t38521_cell[]))(t38500_a)
                        t38528_ar = (((t339_g))(t5870_g))(t38527_ar)
                        t38529_ar = ((t374_g))(t38528_ar)
                        t38530_ar = ((t38521_cell[]))(t38499_a)
                        t38520_ifr = ml_append_list(t38530_ar, t38529_ar)
                    end
    return t38520_ifr
end
end
            t38497_cell[] = (t38531_a) -> begin
    @nospecialize t38531_a
                return (t38532_a) -> begin
    @nospecialize t38532_a
                    t38533_ifr = nothing
                    if (ml_eq(t38531_a, t38532_a))
                        t38534_ar = ml_array_get(getfield((t38311_a), :f7), t38531_a)
                        t38533_ifr = REFL(t38534_ar)
                    else
                        t38535_ar = (((t38496_cell[]))(t38531_a))(t38532_a)
                        t38533_ifr = t476_g(ml_curried(TRANS, 2), t38535_ar)
                    end
    return t38533_ifr
end
end
            t38498_cell[] = (t38536_a) -> begin
    @nospecialize t38536_a
                t38537_scrut = ml_array_get(l38495_memo, t38536_a)
                t38538_m = nothing
                t38539_md = false
                if !t38539_md
                    l38540_th = nothing
                    if ((t38537_scrut) isa Some)
                        l38540_th = getfield((t38537_scrut), :value)
                        t38538_m = l38540_th
                        t38539_md = true
                    end
                end
                if !t38539_md
                    if ((t38537_scrut) === nothing)
                        l38541_j = ml_array_get(l38357_parent, t38536_a)
                        l38542_l = ml_array_get(l38358_label, t38536_a)
                        t38543_ifr = nothing
                        if (ml_lt(l38542_l, -1))
                            t38544_ar = ml_isub(-2, l38542_l)
                            t38545_lv = ml_array_get(l38472_extras, t38544_ar)
                            l38546_a = getfield((t38545_lv), 1)
                            l38547_th = getfield((t38545_lv), 3)
                            t38548_ifr = nothing
                            if (ml_eq(l38546_a, t38536_a))
                                t38548_ifr = l38547_th
                            else
                                t38548_ifr = t5870_g(l38547_th)
                            end
                            t38543_ifr = t38548_ifr
                        else
                            t38549_ifr = nothing
                            if (ml_lt(l38542_l, 0))
                                t38550_ar = ml_array_get(getfield((t38311_a), :f9), l38541_j)
                                t38551_ar = ml_array_get(getfield((t38311_a), :f9), t38536_a)
                                t38552_tp = (((t38497_cell[]))(t38551_ar))(t38550_ar)
                                t38553_ar = ml_array_get(getfield((t38311_a), :f8), l38541_j)
                                t38554_ar = ml_array_get(getfield((t38311_a), :f8), t38536_a)
                                t38555_tp = (((t38497_cell[]))(t38554_ar))(t38553_ar)
                                t38556_ar = (t38555_tp, t38552_tp)
                                t38549_ifr = MK_COMB(t38556_ar)
                            else
                                t38557_lv = ml_array_get(l38349_atoms, l38542_l)
                                l38558_v = getfield((t38557_lv), 1)
                                l38559_b = getfield((t38557_lv), 2)
                                l38560_tm = ml_array_get(getfield((l38313_s), :f2), l38558_v)
                                t38561_ifr = nothing
                                if (ml_not(l38559_b))
                                    t38562_ar = ((t7168_g))(l38560_tm)
                                    t38563_ar = ASSUME(t38562_ar)
                                    t38561_ifr = ((t7204_g))(t38563_ar)
                                else
                                    t38564_ifr = nothing
                                    if (is_eq(l38560_tm))
                                        t38564_ifr = ASSUME(l38560_tm)
                                    else
                                        t38565_ar = ASSUME(l38560_tm)
                                        t38564_ifr = ((t6490_g))(t38565_ar)
                                    end
                                    t38561_ifr = t38564_ifr
                                end
                                l38566_th = t38561_ifr
                                t38567_ar = ml_array_get(l38348_ends, l38542_l)
                                t38568_ar = ml_fst(t38567_ar)
                                t38569_ifr = nothing
                                if (ml_eq(t38568_ar, t38536_a))
                                    t38569_ifr = l38566_th
                                else
                                    t38569_ifr = t5870_g(l38566_th)
                                end
                                t38549_ifr = t38569_ifr
                            end
                            t38543_ifr = t38549_ifr
                        end
                        l38570_th = t38543_ifr
                        t38571_disc = ml_array_set!(l38495_memo, t38536_a, Some(l38570_th))
                        t38538_m = l38570_th
                        t38539_md = true
                    end
                end
                if !t38539_md
                    throw(Match_failure("smt.ml", 562, 6))
                end
    return t38538_m
end
            l38577_lookup = (t38572_a) -> begin
    @nospecialize t38572_a
                l38573_i = t38067_g(t38311_a, t38572_a)
                t38574_bl = ml_lt(l38573_i, l38350_n)
                t38575_br = false
                if t38574_bl
                    t38575_br = ml_array_get(l38351_active, l38573_i)
                end
                t38576_ifr = nothing
                if (t38575_br)
                    t38576_ifr = l38573_i
                else
                    t38576_ifr = ml_raise(Not_found())
                end
    return t38576_ifr
end
            l38584_rep = (t38578_a) -> begin
    @nospecialize t38578_a
                t38579_tryr = nothing
                try
                    t38581_ar = ((l38577_lookup))(t38578_a)
                    t38582_ar = ((t38359_cell[]))(t38581_ar)
                    t38579_tryr = ml_array_get(getfield((t38311_a), :f7), t38582_ar)
                catch t38583_exn
                    if !(t38583_exn isa MLException); rethrow(); end
                    t38580_tryd = false
                    if !t38580_tryd
                        if ((t38583_exn) isa Not_found)
                            t38579_tryr = t38578_a
                            t38580_tryd = true
                        end
                    end
                    if !t38580_tryd; rethrow(); end
                end
    return t38579_tryr
end
            l38595_prove_eq = (t38585_a) -> begin
    @nospecialize t38585_a
                return (t38586_a) -> begin
    @nospecialize t38586_a
                    t38587_tryr = nothing
                    try
                        l38589_a = ((l38577_lookup))(t38585_a)
                        l38590_b = ((l38577_lookup))(t38586_a)
                        t38591_ar = ((t38359_cell[]))(l38590_b)
                        t38592_ar = ((t38359_cell[]))(l38589_a)
                        t38593_ifr = nothing
                        if (ml_eq(t38592_ar, t38591_ar))
                            t38593_ifr = (((t38497_cell[]))(l38589_a))(l38590_b)
                        else
                            t38593_ifr = ml_failwith("smt_cc: prove_eq")
                        end
                        t38587_tryr = t38593_ifr
                    catch t38594_exn
                        if !(t38594_exn isa MLException); rethrow(); end
                        t38588_tryd = false
                        if !t38588_tryd
                            if ((t38594_exn) isa Not_found)
                                t38587_tryr = ml_failwith("smt_cc: prove_eq")
                                t38588_tryd = true
                            end
                        end
                        if !t38588_tryd; rethrow(); end
                    end
    return t38587_tryr
end
end
            t38596_ar = t918_g(getfield((t38311_a), :f18))
            l38607_open_bools = t669_g((t38597_a) -> begin
    @nospecialize t38597_a
                t38598_bl = ml_array_get(l38351_active, t38597_a)
                t38599_br = false
                if t38598_bl
                    t38600_ar = ((t38359_cell[]))(l38314_tt)
                    t38601_ar = ((t38359_cell[]))(t38597_a)
                    t38602_bl = ml_neq(t38601_ar, t38600_ar)
                    t38603_br = false
                    if t38602_bl
                        t38604_ar = ((t38359_cell[]))(l38315_ff)
                        t38605_ar = ((t38359_cell[]))(t38597_a)
                        t38603_br = ml_neq(t38605_ar, t38604_ar)
                    end
                    t38599_br = t38603_br
                end
                t38606_ifr = nothing
                if (t38599_br)
                    t38606_ifr = ml_array_get(getfield((t38311_a), :f7), t38597_a)
                else
                    t38606_ifr = t266_g(nothing)
                end
    return t38606_ifr
end, t38596_ar)
            t38608_ar = ((t38359_cell[]))(l38315_ff)
            t38609_ar = ((t38359_cell[]))(l38314_tt)
            t38610_ifr = nothing
            if (ml_eq(t38609_ar, t38608_ar))
                t38611_ar = (((t38497_cell[]))(l38314_tt))(l38315_ff)
                t38612_c = EQ_MP(t38611_ar, t6480_g)
                t38610_ifr = PCons(t38612_c, NIL)
            else
                t38613_cell = MLRef(nothing)
                t38613_cell[] = (t38614_a) -> begin
    @nospecialize t38614_a
                    t38615_ar = ml_array_length(l38348_ends)
                    t38616_ifr = nothing
                    if (ml_ge(t38614_a, t38615_ar))
                        t38616_ifr = NIL
                    else
                        t38617_ifr = nothing
                        if (((l38443_is_diseq))(t38614_a))
                            t38618_ar = ml_array_get(l38349_atoms, t38614_a)
                            t38619_ar = ml_fst(t38618_ar)
                            l38620_tm = ml_array_get(getfield((l38313_s), :f2), t38619_ar)
                            t38621_ar = ml_array_get(l38349_atoms, t38614_a)
                            t38622_ar = ml_fst(t38621_ar)
                            t38623_ar = ml_array_get(getfield((t38311_a), :f21), t38622_ar)
                            t38624_lv = ((l38336_sides))(t38623_ar)
                            l38625_a = getfield((t38624_lv), 1)
                            l38626_b = getfield((t38624_lv), 2)
                            t38627_ar = ((t38359_cell[]))(l38626_b)
                            t38628_ar = ((t38359_cell[]))(l38625_a)
                            t38629_ifr = nothing
                            if (ml_neq(t38628_ar, t38627_ar))
                                t38630_ar = ml_iadd(t38614_a, 1)
                                t38629_ifr = ((t38613_cell[]))(t38630_ar)
                            else
                                t38631_ifr = nothing
                                if (ml_eq(l38625_a, l38626_b))
                                    t38632_ar = ((t5817_g))(l38620_tm)
                                    t38633_ar = REFL(t38632_ar)
                                    t38634_ar = ((t7168_g))(l38620_tm)
                                    t38635_ar = ASSUME(t38634_ar)
                                    t38636_ar = ((t7204_g))(t38635_ar)
                                    t38637_c = EQ_MP(t38636_ar, t38633_ar)
                                    t38631_ifr = PCons(t38637_c, NIL)
                                else
                                    l38638_ths = (((t38496_cell[]))(l38625_a))(l38626_b)
                                    l38639_th1 = t325_g(l38638_ths)
                                    t38640_ar = t332_g(l38638_ths)
                                    t38641_ifr = nothing
                                    if (ml_eq(t38640_ar, NIL))
                                        t38641_ifr = PCons(l38639_th1, NIL)
                                    else
                                        t38641_ifr = NIL
                                    end
                                    t38642_tp = t38641_ifr
                                    t38643_ar = (l38639_th1, t38642_tp)
                                    t38644_ar = t332_g(l38638_ths)
                                    t38652_ar = t463_g((t38645_a) -> begin
    @nospecialize t38645_a
                                        return (t38646_a) -> begin
    @nospecialize t38646_a
                                            l38647_prev = getfield((t38646_a), 1)
                                            l38648_acc = getfield((t38646_a), 2)
                                            l38649_th_ = TRANS(l38647_prev, t38645_a)
                                            t38650_ar = concl(l38649_th_)
                                            t38651_tp = ASSUME(t38650_ar)
    return (t38651_tp, PCons(l38649_th_, l38648_acc))
end
end, t38644_ar, t38643_ar)
                                    t38631_ifr = ml_snd(t38652_ar)
                                end
                                t38629_ifr = t38631_ifr
                            end
                            t38617_ifr = t38629_ifr
                        else
                            t38653_ar = ml_iadd(t38614_a, 1)
                            t38617_ifr = ((t38613_cell[]))(t38653_ar)
                        end
                        t38616_ifr = t38617_ifr
                    end
    return t38616_ifr
end
                t38610_ifr = ((t38613_cell[]))(0)
            end
            l38654_contr = t38610_ifr
            t38655_lazy = ml_lazy(() -> begin
                l38656_c = ml_array_make(l38350_n, NIL)
                t38657_lo = ml_isub(l38350_n, 1)
                t38658_hi = 0
                for l38659_i = t38657_lo:-1:t38658_hi
                    t38660_ifr = nothing
                    if (ml_array_get(l38351_active, l38659_i))
                        l38661_r = ((t38359_cell[]))(l38659_i)
                        t38662_c = ml_array_get(l38656_c, l38661_r)
                        t38663_ar = PCons(l38659_i, t38662_c)
                        t38660_ifr = ml_array_set!(l38656_c, l38661_r, t38663_ar)
                    end
                    t38664_disc = t38660_ifr
                end
                t38665_disc = nothing
                return l38656_c
            end)
            l38666_classes = t38655_lazy
            l38671_find_ = (t38667_a) -> begin
    @nospecialize t38667_a
                t38668_bl = ml_lt(t38667_a, l38350_n)
                t38669_br = false
                if t38668_bl
                    t38669_br = ml_array_get(l38351_active, t38667_a)
                end
                t38670_ifr = nothing
                if (t38669_br)
                    t38670_ifr = ((t38359_cell[]))(t38667_a)
                else
                    t38670_ifr = t38667_a
                end
    return t38670_ifr
end
            l38678_members = (t38672_a) -> begin
    @nospecialize t38672_a
                t38673_bl = ml_lt(t38672_a, l38350_n)
                t38674_br = false
                if t38673_bl
                    t38674_br = ml_array_get(l38351_active, t38672_a)
                end
                t38675_ifr = nothing
                if (t38674_br)
                    t38676_ar = ((t38359_cell[]))(t38672_a)
                    t38677_ar = ml_force(l38666_classes)
                    t38675_ifr = ml_array_get(t38677_ar, t38676_ar)
                else
                    t38675_ifr = PCons(t38672_a, NIL)
                end
    return t38675_ifr
end
    return (l38584_rep, l38595_prove_eq, l38654_contr, l38607_open_bools, (l38671_find_, l38678_members))
end
end
end
# source smt.ml:632:1034297
const t38679_g = let
    t38680_ar = t17435_g(NIL)
    t38681_c = ((t6377_g))(t13483_g)
    t38682_ar = PCons(t38681_c, NIL)
    t38683_ar = (((t301_g))(t6052_g))(t5990_g)
    t38684_ar = (((t301_g))(t38683_ar))(t5977_g)
    t38685_ar = t11311_g(t38684_ar, t38682_ar)
    t38686_ar = (((t8548_g))(t9225_g))(t38685_ar)
    t38687_tp = (((t8548_g))(t38686_ar))(t38680_ar)
    t38688_tp = t5809_g("!P:A->bool. ?y. (?) P ==> P y")
    t38689_ar = (t38688_tp, t38687_tp)
    l38690_pth_ex = t9927_g(t38689_ar)
    t38691_ar = t17435_g(NIL)
    t38692_c = ((t6377_g))(t13483_g)
    t38693_ar = PCons(t38692_c, NIL)
    t38694_ar = (((t301_g))(t6052_g))(t5990_g)
    t38695_ar = (((t301_g))(t38694_ar))(t5977_g)
    t38696_ar = (((t301_g))(t38695_ar))(t5977_g)
    t38697_ar = t11311_g(t38696_ar, t38693_ar)
    t38698_ar = (((t8548_g))(t9225_g))(t38697_ar)
    t38699_tp = (((t8548_g))(t38698_ar))(t38691_ar)
    t38700_tp = t5809_g("!P:A->bool. ?y. ~((!) P) ==> ~P y")
    t38701_ar = (t38700_tp, t38699_tp)
    l38702_pth_all = t9927_g(t38701_ar)
    t38703_ar = t5809_g("(p <=> F) ==> ~p")
    t38704_ar = ((t14044_g))(t38703_ar)
    l38705_pth_neg = t6678_g(t38704_ar)
    l38706_p = t5809_g("p:bool")
    (t38707_a) -> begin
    @nospecialize t38707_a
        return (t38708_a) -> begin
    @nospecialize t38708_a
            t38709_ifr = nothing
            if (((t2147_g))(t38708_a))
                t38710_ar = rand(t38708_a)
                t38711_ar = t6857_g(t38710_ar, l38690_pth_ex)
                t38712_ar = ((t5977_g))(t5839_g)
                t38713_ar = ((t6052_g))(t38712_ar)
                t38709_ifr = t6333_g(t38713_ar, t38711_ar)
            else
                t38714_ar = rand(t38708_a)
                t38715_ar = t6857_g(t38714_ar, l38702_pth_all)
                t38716_ar = ((t5977_g))(t5839_g)
                t38717_ar = ((t5977_g))(t38716_ar)
                t38718_ar = ((t6052_g))(t38717_ar)
                t38709_ifr = t6333_g(t38718_ar, t38715_ar)
            end
            l38719_eth = t38709_ifr
            t38720_ar = concl(l38719_eth)
            t38721_lv = ((t2148_g))(t38720_ar)
            l38722_y = getfield((t38721_lv), 1)
            l38723_bod = getfield((t38721_lv), 2)
            t38724_ar = type_of(l38722_y)
            l38725_v = ((t38707_a))(t38724_ar)
            t38726_ar = vsubst(PCons((l38725_v, l38722_y), NIL), l38723_bod)
            l38727_ath = ASSUME(t38726_ar)
            t38728_ifr = nothing
            if (((t2147_g))(t38708_a))
                t38729_tp = t6678_g(l38727_ath)
                t38728_ifr = (t38708_a, t38729_tp)
            else
                t38730_ar = INST(PCons((t38708_a, l38706_p), NIL), l38705_pth_neg)
                t38731_tp = (((t6613_g))(l38727_ath))(t38730_ar)
                t38732_tp = ((t7168_g))(t38708_a)
                t38728_ifr = (t38732_tp, t38731_tp)
            end
            t38733_tp = t38728_ifr
    return ((l38725_v, l38719_eth), t38733_tp)
end
end
end
# source smt.ml:665:1035652
const t38734_g = let
    t38735_cell = MLRef(nothing)
    t38735_cell[] = (t38736_a) -> begin
    @nospecialize t38736_a
        t38737_ar = ((t6052_g))(t38735_cell[])
        t38738_ar = t5964_g(t38737_ar)
        t38739_ar = t11246_g(t282_g, PCons(t13812_g, NIL))
    return t5919_g(t38739_ar, t38738_ar, t38736_a)
end
    (t38740_a) -> begin
    @nospecialize t38740_a
        return (t38741_a) -> begin
    @nospecialize t38741_a
            t38742_ifr = nothing
            if (t2153_g(t38741_a))
                t38743_ar = ASSUME(t38741_a)
                t38742_ifr = t6333_g(t38735_cell[], t38743_ar)
            else
                t38742_ifr = ASSUME(t38741_a)
            end
            l38744_th = t38742_ifr
            t38745_ar = concl(l38744_th)
            t38746_ar = ((t2146_g))(t38745_ar)
            t38747_ar = ml_fst(t38746_ar)
            t38748_ar = (((t301_g))(t38740_a))(type_of)
            l38749_vs = (((t339_g))(t38748_ar))(t38747_ar)
            t38750_tp = t6823_g(l38749_vs, l38744_th)
    return (l38749_vs, t38750_tp)
end
end
end
# source smt.ml:689:1037089
function t38751_g(t38752_a, t38753_a)
    @nospecialize t38752_a
    @nospecialize t38753_a
    t38754_scrut = t38753_a
    t38755_m = nothing
    t38756_md = false
    if !t38756_md
        l38757_v = nothing
        l38758_p = nothing
        if (((t38754_scrut) isa Application) && ((((getfield((t38754_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t38754_scrut), :fn)), :name)), "!"))) && ((getfield((t38754_scrut), :arg)) isa Abstraction)))
            l38757_v = getfield((getfield((t38754_scrut), :arg)), :binder)
            l38758_p = getfield((getfield((t38754_scrut), :arg)), :body)
            t38755_m = t38751_g(PCons(l38757_v, t38752_a), l38758_p)
            t38756_md = true
        elseif (((t38754_scrut) isa Application) && ((((getfield((t38754_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t38754_scrut), :fn)), :name)), "?"))) && ((getfield((t38754_scrut), :arg)) isa Abstraction)))
            l38757_v = getfield((getfield((t38754_scrut), :arg)), :binder)
            l38758_p = getfield((getfield((t38754_scrut), :arg)), :body)
            t38755_m = t38751_g(PCons(l38757_v, t38752_a), l38758_p)
            t38756_md = true
        end
    end
    if !t38756_md
        l38759_p = nothing
        if (((t38754_scrut) isa Application) && (((getfield((t38754_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t38754_scrut), :fn)), :name)), "~"))))
            l38759_p = getfield((t38754_scrut), :arg)
            t38755_m = t38751_g(t38752_a, l38759_p)
            t38756_md = true
        end
    end
    if !t38756_md
        l38760_p = nothing
        if (((t38754_scrut) isa Application) && (((getfield((t38754_scrut), :fn)) isa Application) && (((getfield((getfield((t38754_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t38754_scrut), :fn)), :fn)), :name)), "/\\")))))
            l38760_p = getfield((getfield((t38754_scrut), :fn)), :arg)
            t38755_m = t38751_g(t38752_a, l38760_p)
            t38756_md = true
        elseif (((t38754_scrut) isa Application) && (((getfield((t38754_scrut), :fn)) isa Application) && (((getfield((getfield((t38754_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t38754_scrut), :fn)), :fn)), :name)), "\\/")))))
            l38760_p = getfield((getfield((t38754_scrut), :fn)), :arg)
            t38755_m = t38751_g(t38752_a, l38760_p)
            t38756_md = true
        elseif (((t38754_scrut) isa Application) && (((getfield((t38754_scrut), :fn)) isa Application) && (((getfield((getfield((t38754_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t38754_scrut), :fn)), :fn)), :name)), "==>")))))
            l38760_p = getfield((getfield((t38754_scrut), :fn)), :arg)
            t38755_m = t38751_g(t38752_a, l38760_p)
            t38756_md = true
        end
    end
    if !t38756_md
        t38761_ar = ((t1829_g))(t38753_a)
        t38762_scrut = ml_fst(t38761_ar)
        t38763_m = nothing
        t38764_md = false
        if !t38764_md
            l38765_s = nothing
            if ((t38762_scrut) isa Constant)
                l38765_s = getfield((t38762_scrut), :name)
                t38763_m = l38765_s
                t38764_md = true
            end
        end
        if !t38764_md
            l38767_v = nothing
            l38766_s = nothing
            if ((t38762_scrut) isa Variable)
                l38767_v = t38762_scrut
                l38766_s = getfield((t38762_scrut), :name)
                t38768_ar = t764_g(l38767_v, t38752_a)
                if (ml_not(t38768_ar))
                    t38763_m = l38766_s
                    t38764_md = true
                end
            end
        end
        if !t38764_md
            t38763_m = ""
            t38764_md = true
        end
        if !t38764_md
            throw(Match_failure("smt.ml", 694, 9))
        end
        t38755_m = t38763_m
        t38756_md = true
    end
    if !t38756_md
        throw(Match_failure("smt.ml", 690, 2))
    end
    return t38755_m
end
function t38751_g(t38769_a)
    @nospecialize t38769_a
    return (t38770_a) -> begin
    @nospecialize t38770_a
        return t38751_g(t38769_a, t38770_a)
end
end
# source smt.ml:699:1037458
const t38771_g = let
    t38772_ar = t17435_g(PCons(t13548_g, NIL))
    t38773_c = ((t6377_g))(t13483_g)
    t38774_ar = PCons(t38773_c, NIL)
    t38775_ar = (((t301_g))(t5990_g))(t5977_g)
    t38776_ar = t11311_g(t38775_ar, t38774_ar)
    t38777_ar = (((t8548_g))(t9225_g))(t38776_ar)
    t38778_tp = (((t8548_g))(t38777_ar))(t38772_ar)
    t38779_tp = t5809_g("!P:A->bool. (?) P <=> P((@) P)")
    t38780_ar = (t38779_tp, t38778_tp)
    l38781_pth_ex = t9927_g(t38780_ar)
    t38782_tp = t17435_g(NIL)
    t38783_tp = t5809_g("!P:A->bool. (!x. P x) <=> ~(?x. ~P x)")
    t38784_ar = (t38783_tp, t38782_tp)
    l38785_pth_all = t9927_g(t38784_ar)
    t38786_ar = t5809_g("~ ~p <=> p")
    l38787_pth_neg = ((t14044_g))(t38786_ar)
    (t38788_a) -> begin
    @nospecialize t38788_a
        return (t38789_a) -> begin
    @nospecialize t38789_a
            return (t38790_a) -> begin
    @nospecialize t38790_a
                l38791_rules = ml_ref(NIL)
                l38792_sks = ml_ref(NIL)
                l38832_skolem = (t38793_a) -> begin
    @nospecialize t38793_a
                    return (t38794_a) -> begin
    @nospecialize t38794_a
                        t38795_lv = ((t2148_g))(t38794_a)
                        l38796_y = getfield((t38795_lv), 1)
                        l38797_q = getfield((t38795_lv), 2)
                        l38799_xs = t640_g((t38798_a) -> begin
    @nospecialize t38798_a
    return vfree_in(t38798_a, t38794_a)
end, t38793_a)
                        t38800_tp = ((t13547_g))((l38796_y, l38797_q))
                        t38801_ar = (l38799_xs, t38800_tp)
                        l38802_lam = t1824_g(t38801_ar)
                        t38803_ar = type_of(l38802_lam)
                        l38804_f = ((t38788_a))(t38803_ar)
                        t38805_tp = t1818_g((l38804_f, l38799_xs))
                        t38806_c = (t38805_tp, l38796_y)
                        t38807_ar = PCons(t38806_c, NIL)
                        t38808_tp = vsubst(t38807_ar, l38797_q)
                        t38809_ar = (t38794_a, t38808_tp)
                        t38810_tp = mk_eq(t38809_ar)
                        t38811_ar = (l38799_xs, t38810_tp)
                        l38812_prop = t6789_g(t38811_ar)
                        t38813_ar = rand(t38794_a)
                        t38814_ar = t6857_g(t38813_ar, l38781_pth_ex)
                        t38815_ar = REFL(l38802_lam)
                        t38816_ar = (((t12128_g))(l38799_xs))(t38815_ar)
                        t38817_c = t5870_g(t38816_ar)
                        t38818_ar = PCons(t38817_c, NIL)
                        t38819_ar = ((t6340_g))(t38818_ar)
                        t38820_ar = (((t5919_g))(t5839_g))(t38819_ar)
                        t38821_ar = ((t5977_g))(t38820_ar)
                        l38822_eth = t6333_g(t38821_ar, t38814_ar)
                        t38823_c = ml_deref(l38792_sks)
                        t38824_ar = (((t6920_g))(l38799_xs))(l38822_eth)
                        t38825_tp = ((t6931_g))((l38804_f, l38812_prop))
                        t38826_ar = (t38825_tp, l38802_lam)
                        t38827_tp = (((t6937_g))(t38826_ar))(t38824_ar)
                        t38828_c = (l38804_f, t38827_tp)
                        t38829_ar = PCons(t38828_c, t38823_c)
                        t38830_disc = ml_assign!(l38792_sks, t38829_ar)
                        t38831_ar = ASSUME(l38812_prop)
    return t6823_g(l38799_xs, t38831_ar)
end
end
                t38833_cell = MLRef(nothing)
                t38833_cell[] = (t38834_a) -> begin
    @nospecialize t38834_a
                    return (t38835_a) -> begin
    @nospecialize t38835_a
                        return (t38836_a) -> begin
    @nospecialize t38836_a
                            t38837_scrut = t38836_a
                            t38838_m = nothing
                            t38839_md = false
                            if !t38839_md
                                l38840_p = nothing
                                if (((t38837_scrut) isa Application) && (((getfield((t38837_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t38837_scrut), :fn)), :name)), "~"))))
                                    l38840_p = getfield((t38837_scrut), :arg)
                                    t38841_ar = ml_ineg(t38834_a)
                                    t38838_m = ((((t38833_cell[]))(t38841_ar))(t38835_a))(l38840_p)
                                    t38839_md = true
                                end
                            end
                            if !t38839_md
                                l38842_p = nothing
                                l38843_q = nothing
                                if (((t38837_scrut) isa Application) && (((getfield((t38837_scrut), :fn)) isa Application) && (((getfield((getfield((t38837_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t38837_scrut), :fn)), :fn)), :name)), "/\\")))))
                                    l38842_p = getfield((getfield((t38837_scrut), :fn)), :arg)
                                    l38843_q = getfield((t38837_scrut), :arg)
                                    t38844_disc = ((((t38833_cell[]))(t38834_a))(t38835_a))(l38842_p)
                                    t38838_m = ((((t38833_cell[]))(t38834_a))(t38835_a))(l38843_q)
                                    t38839_md = true
                                elseif (((t38837_scrut) isa Application) && (((getfield((t38837_scrut), :fn)) isa Application) && (((getfield((getfield((t38837_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t38837_scrut), :fn)), :fn)), :name)), "\\/")))))
                                    l38842_p = getfield((getfield((t38837_scrut), :fn)), :arg)
                                    l38843_q = getfield((t38837_scrut), :arg)
                                    t38845_disc = ((((t38833_cell[]))(t38834_a))(t38835_a))(l38842_p)
                                    t38838_m = ((((t38833_cell[]))(t38834_a))(t38835_a))(l38843_q)
                                    t38839_md = true
                                end
                            end
                            if !t38839_md
                                l38846_p = nothing
                                l38847_q = nothing
                                if (((t38837_scrut) isa Application) && (((getfield((t38837_scrut), :fn)) isa Application) && (((getfield((getfield((t38837_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t38837_scrut), :fn)), :fn)), :name)), "==>")))))
                                    l38846_p = getfield((getfield((t38837_scrut), :fn)), :arg)
                                    l38847_q = getfield((t38837_scrut), :arg)
                                    t38848_ar = ml_ineg(t38834_a)
                                    t38849_disc = ((((t38833_cell[]))(t38848_ar))(t38835_a))(l38846_p)
                                    t38838_m = ((((t38833_cell[]))(t38834_a))(t38835_a))(l38847_q)
                                    t38839_md = true
                                end
                            end
                            if !t38839_md
                                l38850_p = nothing
                                l38851_q = nothing
                                if (((t38837_scrut) isa Application) && (((getfield((t38837_scrut), :fn)) isa Application) && (((getfield((getfield((t38837_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t38837_scrut), :fn)), :fn)), :name)), "=")))))
                                    l38850_p = getfield((getfield((t38837_scrut), :fn)), :arg)
                                    l38851_q = getfield((t38837_scrut), :arg)
                                    t38852_ar = type_of(l38850_p)
                                    if (ml_eq(t38852_ar, bool_ty))
                                        t38853_disc = ((((t38833_cell[]))(0))(t38835_a))(l38850_p)
                                        t38838_m = ((((t38833_cell[]))(0))(t38835_a))(l38851_q)
                                        t38839_md = true
                                    end
                                end
                            end
                            if !t38839_md
                                l38854_c = nothing
                                l38855_x = nothing
                                l38856_p = nothing
                                if (((t38837_scrut) isa Application) && ((((getfield((t38837_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t38837_scrut), :fn)), :name)), "!"))) && ((getfield((t38837_scrut), :arg)) isa Abstraction)))
                                    l38854_c = getfield((getfield((t38837_scrut), :fn)), :name)
                                    l38855_x = getfield((getfield((t38837_scrut), :arg)), :binder)
                                    l38856_p = getfield((getfield((t38837_scrut), :arg)), :body)
                                    t38857_ifr = nothing
                                    if (ml_eq(l38854_c, "!"))
                                        t38857_ifr = 1
                                    else
                                        t38857_ifr = -1
                                    end
                                    l38858_d = t38857_ifr
                                    t38859_ar = ml_ineg(l38858_d)
                                    t38860_ifr = nothing
                                    if (ml_neq(t38834_a, t38859_ar))
                                        t38861_ar = t783_g(PCons(l38855_x, NIL), t38835_a)
                                        t38860_ifr = ((((t38833_cell[]))(l38858_d))(t38861_ar))(l38856_p)
                                    end
                                    t38862_disc = t38860_ifr
                                    t38863_ifr = nothing
                                    if (ml_neq(t38834_a, l38858_d))
                                        t38864_ifr = nothing
                                        if (ml_eq(l38854_c, "?"))
                                            t38864_ifr = (((l38832_skolem))(t38835_a))(t38836_a)
                                        else
                                            t38865_ar = t11246_g(t282_g, PCons(l38787_pth_neg, NIL))
                                            t38866_ar = ((l38832_skolem))(t38835_a)
                                            t38867_ar = ((t5977_g))(t38866_ar)
                                            t38868_ar = t11246_g(t282_g, PCons(l38785_pth_all, NIL))
                                            t38869_ar = (((t5919_g))(t38868_ar))(t38867_ar)
                                            t38864_ifr = t5919_g(t38869_ar, t38865_ar, t38836_a)
                                        end
                                        l38870_eq = t38864_ifr
                                        l38872_xs = t640_g((t38871_a) -> begin
    @nospecialize t38871_a
    return vfree_in(t38871_a, t38836_a)
end, t38835_a)
                                        t38873_c = ml_deref(l38791_rules)
                                        t38874_tp = t38751_g(l38872_xs, t38836_a)
                                        t38875_c = (t38874_tp, (l38872_xs, l38870_eq))
                                        t38876_ar = PCons(t38875_c, t38873_c)
                                        t38877_disc = ml_assign!(l38791_rules, t38876_ar)
                                        t38878_ar = concl(l38870_eq)
                                        t38879_ar = rand(t38878_ar)
                                        t38880_ar = ml_ineg(l38858_d)
                                        t38863_ifr = ((((t38833_cell[]))(t38880_ar))(t38835_a))(t38879_ar)
                                    end
                                    t38838_m = t38863_ifr
                                    t38839_md = true
                                elseif (((t38837_scrut) isa Application) && ((((getfield((t38837_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t38837_scrut), :fn)), :name)), "?"))) && ((getfield((t38837_scrut), :arg)) isa Abstraction)))
                                    l38854_c = getfield((getfield((t38837_scrut), :fn)), :name)
                                    l38855_x = getfield((getfield((t38837_scrut), :arg)), :binder)
                                    l38856_p = getfield((getfield((t38837_scrut), :arg)), :body)
                                    t38881_ifr = nothing
                                    if (ml_eq(l38854_c, "!"))
                                        t38881_ifr = 1
                                    else
                                        t38881_ifr = -1
                                    end
                                    l38858_d = t38881_ifr
                                    t38882_ar = ml_ineg(l38858_d)
                                    t38883_ifr = nothing
                                    if (ml_neq(t38834_a, t38882_ar))
                                        t38884_ar = t783_g(PCons(l38855_x, NIL), t38835_a)
                                        t38883_ifr = ((((t38833_cell[]))(l38858_d))(t38884_ar))(l38856_p)
                                    end
                                    t38885_disc = t38883_ifr
                                    t38886_ifr = nothing
                                    if (ml_neq(t38834_a, l38858_d))
                                        t38887_ifr = nothing
                                        if (ml_eq(l38854_c, "?"))
                                            t38887_ifr = (((l38832_skolem))(t38835_a))(t38836_a)
                                        else
                                            t38888_ar = t11246_g(t282_g, PCons(l38787_pth_neg, NIL))
                                            t38889_ar = ((l38832_skolem))(t38835_a)
                                            t38890_ar = ((t5977_g))(t38889_ar)
                                            t38891_ar = t11246_g(t282_g, PCons(l38785_pth_all, NIL))
                                            t38892_ar = (((t5919_g))(t38891_ar))(t38890_ar)
                                            t38887_ifr = t5919_g(t38892_ar, t38888_ar, t38836_a)
                                        end
                                        l38870_eq = t38887_ifr
                                        l38872_xs = t640_g((t38893_a) -> begin
    @nospecialize t38893_a
    return vfree_in(t38893_a, t38836_a)
end, t38835_a)
                                        t38894_c = ml_deref(l38791_rules)
                                        t38895_tp = t38751_g(l38872_xs, t38836_a)
                                        t38896_c = (t38895_tp, (l38872_xs, l38870_eq))
                                        t38897_ar = PCons(t38896_c, t38894_c)
                                        t38898_disc = ml_assign!(l38791_rules, t38897_ar)
                                        t38899_ar = concl(l38870_eq)
                                        t38900_ar = rand(t38899_ar)
                                        t38901_ar = ml_ineg(l38858_d)
                                        t38886_ifr = ((((t38833_cell[]))(t38901_ar))(t38835_a))(t38900_ar)
                                    end
                                    t38838_m = t38886_ifr
                                    t38839_md = true
                                end
                            end
                            if !t38839_md
                                t38838_m = nothing
                                t38839_md = true
                            end
                            if !t38839_md
                                throw(Match_failure("smt.ml", 725, 6))
                            end
    return t38838_m
end
end
end
                t38902_ar = concl(t38790_a)
                t38903_disc = ((((t38833_cell[]))(1))(t38789_a))(t38902_ar)
                t38904_tp = ml_deref(l38792_sks)
                t38905_tp = ml_deref(l38791_rules)
    return (t38905_tp, t38904_tp)
end
end
end
end
# source smt.ml:758:1040301
const t38906_g = let
    l38907_logical = PCons("/\\", PCons("\\/", PCons("==>", PCons("~", PCons("!", PCons("?", PCons("?!", NIL)))))))
    (t38908_a) -> begin
    @nospecialize t38908_a
        return (t38909_a) -> begin
    @nospecialize t38909_a
            t38910_cell = MLRef(nothing)
            t38910_cell[] = (t38911_a) -> begin
    @nospecialize t38911_a
                return (t38912_a) -> begin
    @nospecialize t38912_a
                    return (t38913_a) -> begin
    @nospecialize t38913_a
                        t38914_scrut = t38912_a
                        t38915_m = nothing
                        t38916_md = false
                        if !t38916_md
                            l38917_v = nothing
                            l38918_b = nothing
                            if ((t38914_scrut) isa Abstraction)
                                l38917_v = getfield((t38914_scrut), :binder)
                                l38918_b = getfield((t38914_scrut), :body)
                                t38915_m = ((((t38910_cell[]))(PCons(l38917_v, t38911_a)))(l38918_b))(t38913_a)
                                t38916_md = true
                            end
                        end
                        if !t38916_md
                            if ((t38914_scrut) isa Application)
                                t38919_lv = ((t1829_g))(t38912_a)
                                l38920_h = getfield((t38919_lv), 1)
                                l38921_args = getfield((t38919_lv), 2)
                                t38922_ar = ((t38910_cell[]))(t38911_a)
                                l38923_acc_ = t450_g(t38922_ar, PCons(l38920_h, l38921_args), t38913_a)
                                t38924_scrut = l38920_h
                                t38925_m = nothing
                                t38926_md = false
                                if !t38926_md
                                    l38927_c = nothing
                                    if ((t38924_scrut) isa Constant)
                                        l38927_c = getfield((t38924_scrut), :name)
                                        t38928_ar = t764_g(l38927_c, l38907_logical)
                                        t38925_m = ml_not(t38928_ar)
                                        t38926_md = true
                                    end
                                end
                                if !t38926_md
                                    if ((t38924_scrut) isa Variable)
                                        t38929_ar = t764_g(l38920_h, t38911_a)
                                        t38925_m = ml_not(t38929_ar)
                                        t38926_md = true
                                    end
                                end
                                if !t38926_md
                                    t38925_m = false
                                    t38926_md = true
                                end
                                if !t38926_md
                                    throw(Match_failure("smt.ml", 767, 13))
                                end
                                t38930_bl = t38925_m
                                t38931_br = false
                                if t38930_bl
                                    t38932_bl = ml_eq(t38908_a, NIL)
                                    t38933_br = true
                                    if !(t38932_bl)
                                        t38933_br = t620_g((t38934_a) -> begin
    @nospecialize t38934_a
    return vfree_in(t38934_a, t38912_a)
end, t38908_a)
                                    end
                                    t38935_bl = t38933_br
                                    t38936_br = false
                                    if t38935_bl
                                        t38938_ar = t620_g((t38937_a) -> begin
    @nospecialize t38937_a
    return vfree_in(t38937_a, t38912_a)
end, t38911_a)
                                        t38936_br = ml_not(t38938_ar)
                                    end
                                    t38931_br = t38936_br
                                end
                                t38939_ifr = nothing
                                if (t38931_br)
                                    t38939_ifr = t777_g(t38912_a, l38923_acc_)
                                else
                                    t38939_ifr = l38923_acc_
                                end
                                t38915_m = t38939_ifr
                                t38916_md = true
                            end
                        end
                        if !t38916_md
                            t38915_m = t38913_a
                            t38916_md = true
                        end
                        if !t38916_md
                            throw(Match_failure("smt.ml", 762, 6))
                        end
    return t38915_m
end
end
end
    return ((((t38910_cell[]))(NIL))(t38909_a))(NIL)
end
end
end
# source smt.ml:783:1041357
function t38940_g(t38941_a, t38942_a)
    @nospecialize t38941_a
    @nospecialize t38942_a
    t38943_scrut = t38942_a
    t38944_m = nothing
    t38945_md = false
    if !t38945_md
        l38946_f = nothing
        l38947_x = nothing
        if ((t38943_scrut) isa Application)
            l38946_f = getfield((t38943_scrut), :fn)
            l38947_x = getfield((t38943_scrut), :arg)
            t38948_bl = ml_neq(l38947_x, t38941_a)
            t38949_br = false
            if t38948_bl
                t38950_bl = t38940_g(t38941_a, l38947_x)
                t38951_br = false
                if t38950_bl
                    t38952_bl = ml_eq(l38946_f, t38941_a)
                    t38953_br = true
                    if !(t38952_bl)
                        t38953_br = t38940_g(t38941_a, l38946_f)
                    end
                    t38951_br = t38953_br
                end
                t38949_br = t38951_br
            end
            t38944_m = t38949_br
            t38945_md = true
        end
    end
    if !t38945_md
        l38954_b = nothing
        if ((t38943_scrut) isa Abstraction)
            l38954_b = getfield((t38943_scrut), :body)
            t38944_m = t38940_g(t38941_a, l38954_b)
            t38945_md = true
        end
    end
    if !t38945_md
        t38944_m = true
        t38945_md = true
    end
    if !t38945_md
        throw(Match_failure("smt.ml", 784, 2))
    end
    return t38944_m
end
function t38940_g(t38955_a)
    @nospecialize t38955_a
    return (t38956_a) -> begin
    @nospecialize t38956_a
        return t38940_g(t38955_a, t38956_a)
end
end
# source smt.ml:789:1041522
function t38957_g(t38958_a, t38959_a, t38960_a)
    @nospecialize t38958_a
    @nospecialize t38959_a
    @nospecialize t38960_a
    t38961_rf = ml_not(t38958_a)
    t38967_rf = t640_g((t38962_a) -> begin
    @nospecialize t38962_a
        t38963_ar = type_of(t38962_a)
        t38964_bl = t416_g(t1772_g, t38963_ar)
        t38965_br = false
        if t38964_bl
            t38966_ar = concl(t38959_a)
            t38965_br = t38940_g(t38962_a, t38966_ar)
        end
    return t38965_br
end, t38960_a)
    t38968_ar = concl(t38959_a)
    t38969_rf = (((t38906_g))(t38960_a))(t38968_ar)
    return _R202(t38960_a, t38959_a, t38969_rf, t38967_rf, t38958_a, t38961_rf)
end
function t38957_g(t38970_a)
    @nospecialize t38970_a
    return (t38971_a) -> begin
    @nospecialize t38971_a
        return (t38972_a) -> begin
    @nospecialize t38972_a
        return t38957_g(t38970_a, t38971_a, t38972_a)
end
end
end
# source smt.ml:811:1042967
const t38973_g = let
    ml_ref(PCons("=", NIL))
end
# source smt.ml:813:1043002
const t38974_g = let
    ml_ref(PCons("=", NIL))
end
# source smt.ml:815:1043037
const t38975_g = let
    l38978_head = (t38976_a) -> begin
    @nospecialize t38976_a
        t38977_ar = ((t1829_g))(t38976_a)
    return ml_fst(t38977_ar)
end
    l38995_singles = (t38979_a) -> begin
    @nospecialize t38979_a
        return (t38980_a) -> begin
    @nospecialize t38980_a
            l38987_l = t640_g((t38981_a) -> begin
    @nospecialize t38981_a
                t38982_ar = ((l38978_head))(t38981_a)
                t38983_ar = t764_g(t38982_ar, t38980_a)
                t38984_bl = ml_not(t38983_ar)
                t38985_br = false
                if t38984_bl
                    t38986_ar = frees(t38981_a)
                    t38985_br = t803_g(t38980_a, t38986_ar)
                end
    return t38985_br
end, t38979_a)
            t38993_ar = t640_g((t38988_a) -> begin
    @nospecialize t38988_a
                t38992_ar = t620_g((t38989_a) -> begin
    @nospecialize t38989_a
                    t38990_bl = ml_neq(t38989_a, t38988_a)
                    t38991_br = false
                    if t38990_bl
                        t38991_br = t2027_g(t38989_a, t38988_a)
                    end
    return t38991_br
end, l38987_l)
    return ml_not(t38992_ar)
end, l38987_l)
    return (((t339_g))((t38994_a) -> begin
    @nospecialize t38994_a
    return PCons(t38994_a, NIL)
end))(t38993_ar)
end
end
    l39028_several = (t38996_a) -> begin
    @nospecialize t38996_a
        return (t38997_a) -> begin
    @nospecialize t38997_a
            t38998_cell = MLRef(nothing)
            t38998_cell[] = (t38999_a) -> begin
    @nospecialize t38999_a
                return (t39000_a) -> begin
    @nospecialize t39000_a
                    l39006_score = (t39001_a) -> begin
    @nospecialize t39001_a
                        t39002_ar = ((l38978_head))(t39001_a)
                        t39003_ifr = nothing
                        if (t764_g(t39002_ar, t38999_a))
                            t39003_ifr = 0
                        else
                            t39004_ar = frees(t39001_a)
                            t39005_ar = t790_g(t39004_ar, t38999_a)
                            t39003_ifr = ((t632_g))(t39005_ar)
                        end
    return t39003_ifr
end
                    t39007_bl = ml_eq(t38999_a, NIL)
                    t39008_br = true
                    if !(t39007_bl)
                        t39008_br = ml_eq(t38996_a, NIL)
                    end
                    t39009_ifr = nothing
                    if (t39008_br)
                        t39010_tp = ((t374_g))(t39000_a)
                        t39009_ifr = (t39010_tp, t38999_a)
                    else
                        t39011_ar = t325_g(t38996_a)
                        l39017_best = t450_g((t39012_a) -> begin
    @nospecialize t39012_a
                            return (t39013_a) -> begin
    @nospecialize t39013_a
                                t39014_ar = ((l39006_score))(t39013_a)
                                t39015_ar = ((l39006_score))(t39012_a)
                                t39016_ifr = nothing
                                if (ml_gt(t39015_ar, t39014_ar))
                                    t39016_ifr = t39012_a
                                else
                                    t39016_ifr = t39013_a
                                end
    return t39016_ifr
end
end, t38996_a, t39011_ar)
                        t39018_ar = ((l39006_score))(l39017_best)
                        t39019_ifr = nothing
                        if (ml_eq(t39018_ar, 0))
                            t39020_tp = ((t374_g))(t39000_a)
                            t39019_ifr = (t39020_tp, t38999_a)
                        else
                            t39021_ar = frees(l39017_best)
                            t39022_ar = t796_g(t38999_a, t39021_ar)
                            t39019_ifr = (((t38998_cell[]))(t39022_ar))(PCons(l39017_best, t39000_a))
                        end
                        t39009_ifr = t39019_ifr
                    end
    return t39009_ifr
end
end
            t39023_lv = (((t38998_cell[]))(t38997_a))(NIL)
            l39024_ps = getfield((t39023_lv), 1)
            l39025_left = getfield((t39023_lv), 2)
            t39026_ifr = nothing
            if (ml_eq(l39024_ps, NIL))
                t39026_ifr = NIL
            else
                t39026_ifr = PCons(l39024_ps, NIL)
            end
            t39027_tp = t39026_ifr
    return (t39027_tp, l39025_left)
end
end
    (t39029_a) -> begin
    @nospecialize t39029_a
        return (t39030_a) -> begin
    @nospecialize t39030_a
            return (t39031_a) -> begin
    @nospecialize t39031_a
                l39037_matches = (t39032_a) -> begin
    @nospecialize t39032_a
                    return (t39033_a) -> begin
    @nospecialize t39033_a
                        t39034_ar = frees(t39032_a)
                        t39035_ar = t796_g(t39034_ar, t39031_a)
                        t39036_ar = (((t7544_g))(t39035_ar))(t39032_a)
    return t416_g(t39036_ar, t39033_a)
end
end
                l39043_grows = (t39038_a) -> begin
    @nospecialize t39038_a
    return t620_g((t39039_a) -> begin
    @nospecialize t39039_a
                        t39040_bl = (((l39037_matches))(t39038_a))(t39039_a)
                        t39041_br = false
                        if t39040_bl
                            t39042_ar = (((l39037_matches))(t39039_a))(t39038_a)
                            t39041_br = ml_not(t39042_ar)
                        end
    return t39041_br
end, t39030_a)
end
                l39053_plain = t640_g((t39044_a) -> begin
    @nospecialize t39044_a
                    t39045_scrut = ((l38978_head))(t39044_a)
                    t39046_m = nothing
                    t39047_md = false
                    if !t39047_md
                        if (((t39045_scrut) isa Constant) && (ml_equal((getfield((t39045_scrut), :name)), "=")))
                            t39046_m = false
                            t39047_md = true
                        end
                    end
                    if !t39047_md
                        l39048_c = nothing
                        if ((t39045_scrut) isa Constant)
                            l39048_c = getfield((t39045_scrut), :name)
                            t39049_ar = ml_deref(t38973_g)
                            if (t764_g(l39048_c, t39049_ar))
                                t39050_bl = ml_not(t39029_a)
                                t39051_br = false
                                if t39050_bl
                                    t39052_ar = ((l39043_grows))(t39044_a)
                                    t39051_br = ml_not(t39052_ar)
                                end
                                t39046_m = t39051_br
                                t39047_md = true
                            end
                        end
                    end
                    if !t39047_md
                        t39046_m = true
                        t39047_md = true
                    end
                    if !t39047_md
                        throw(Match_failure("smt.ml", 838, 6))
                    end
    return t39046_m
end, t39030_a)
                t39054_scrut = (((l38995_singles))(l39053_plain))(t39031_a)
                t39055_m = nothing
                t39056_md = false
                if !t39056_md
                    l39057_ts = nothing
                    if ((t39054_scrut) isa PCons)
                        l39057_ts = t39054_scrut
                        t39055_m = l39057_ts
                        t39056_md = true
                    end
                end
                if !t39056_md
                    if ((t39054_scrut) isa PNil)
                        t39058_ar = (((t301_g))(ml_not))(l39043_grows)
                        l39059_rest = t640_g(t39058_ar, t39030_a)
                        t39060_scrut = (((l38995_singles))(l39059_rest))(t39031_a)
                        t39061_m = nothing
                        t39062_md = false
                        if !t39062_md
                            l39063_ts = nothing
                            if ((t39060_scrut) isa PCons)
                                l39063_ts = t39060_scrut
                                t39061_m = l39063_ts
                                t39062_md = true
                            end
                        end
                        if !t39062_md
                            if ((t39060_scrut) isa PNil)
                                t39064_lv = (((l39028_several))(l39053_plain))(t39031_a)
                                l39065_ts = getfield((t39064_lv), 1)
                                l39066_left = getfield((t39064_lv), 2)
                                t39067_bl = ml_neq(l39065_ts, NIL)
                                t39068_br = false
                                if t39067_bl
                                    t39068_br = ml_eq(l39066_left, NIL)
                                end
                                t39069_ifr = nothing
                                if (t39068_br)
                                    t39069_ifr = l39065_ts
                                else
                                    t39070_lv = (((l39028_several))(l39059_rest))(t39031_a)
                                    l39071_ts_ = getfield((t39070_lv), 1)
                                    l39072_left_ = getfield((t39070_lv), 2)
                                    t39073_bl = ml_eq(l39065_ts, NIL)
                                    t39074_br = true
                                    if !(t39073_bl)
                                        t39075_ar = ((t632_g))(l39066_left)
                                        t39076_ar = ((t632_g))(l39072_left_)
                                        t39074_br = ml_lt(t39076_ar, t39075_ar)
                                    end
                                    t39077_ifr = nothing
                                    if (t39074_br)
                                        t39077_ifr = l39071_ts_
                                    else
                                        t39077_ifr = l39065_ts
                                    end
                                    t39069_ifr = t39077_ifr
                                end
                                t39061_m = t39069_ifr
                                t39062_md = true
                            end
                        end
                        if !t39062_md
                            throw(Match_failure("smt.ml", 847, 8))
                        end
                        t39055_m = t39061_m
                        t39056_md = true
                    end
                end
                if !t39056_md
                    throw(Match_failure("smt.ml", 843, 4))
                end
    return t39055_m
end
end
end
end
# source smt.ml:875:1046188
const t39078_g = let
    l39079_t = t5809_g("T")
    l39080_f = t5809_g("F")
    ml_ref(PCons((t39081_a) -> begin
    @nospecialize t39081_a
        t39082_bl = ml_eq(t39081_a, l39079_t)
        t39083_br = true
        if !(t39082_bl)
            t39083_br = ml_eq(t39081_a, l39080_f)
        end
    return t39083_br
end, NIL))
end
# source smt.ml:879:1046272
function t39084_g(t39085_a)
    @nospecialize t39085_a
    t39086_ar = ml_deref(t39078_g)
    return t620_g((t39087_a) -> begin
    @nospecialize t39087_a
    return ((t39087_a))(t39085_a)
end, t39086_ar)
end
# source smt.ml:881:1046331
const t39088_g = let
    ml_ref(t2471_g)
end
# source smt.ml:882:1046385
const t39089_g = let
    ml_ref(NIL)
end
# source smt.ml:883:1046429
const t39090_g = let
    ml_ref(NIL)
end
# source smt.ml:885:1046472
function t39091_g(t39092_a)
    @nospecialize t39092_a
    t39093_bl = is_abs(t39092_a)
    t39094_br = true
    if !(t39093_bl)
        t39094_br = t39084_g(t39092_a)
    end
    t39095_ar = t39094_br
    t39096_bl = ml_not(t39095_ar)
    t39097_br = false
    if t39096_bl
        t39098_ar = ((t1829_g))(t39092_a)
        t39099_scrut = ml_fst(t39098_ar)
        t39100_m = nothing
        t39101_md = false
        if !t39101_md
            l39102_c = nothing
            if ((t39099_scrut) isa Constant)
                l39102_c = getfield((t39099_scrut), :name)
                t39103_ar = ml_deref(t39089_g)
                t39104_bl = t764_g(l39102_c, t39103_ar)
                t39105_br = true
                if !(t39104_bl)
                    t39106_ar = ml_deref(t39090_g)
                    t39107_bl = t764_g(l39102_c, t39106_ar)
                    t39108_br = false
                    if t39107_bl
                        t39109_ar = type_of(t39092_a)
                        t39108_br = t416_g(t1772_g, t39109_ar)
                    end
                    t39105_br = t39108_br
                end
                t39110_ar = t39105_br
                t39100_m = ml_not(t39110_ar)
                t39101_md = true
            end
        end
        if !t39101_md
            t39100_m = true
            t39101_md = true
        end
        if !t39101_md
            throw(Match_failure("smt.ml", 887, 2))
        end
        t39097_br = t39100_m
    end
    return t39097_br
end
# source smt.ml:892:1046710
const t39111_g = let
    t39112_cell = MLRef(nothing)
    t39112_cell[] = (t39113_a) -> begin
    @nospecialize t39113_a
        t39114_lv = ((t1829_g))(t39113_a)
        l39115_h = getfield((t39114_lv), 1)
        l39116_args = getfield((t39114_lv), 2)
        t39117_scrut = l39115_h
        t39118_m = nothing
        t39119_md = false
        if !t39119_md
            l39120_c = nothing
            if ((t39117_scrut) isa Constant)
                l39120_c = getfield((t39117_scrut), :name)
                t39121_ar = ml_deref(t39089_g)
                t39122_ar = t777_g(l39120_c, t39121_ar)
                t39118_m = ml_assign!(t39089_g, t39122_ar)
                t39119_md = true
            end
        end
        if !t39119_md
            t39118_m = nothing
            t39119_md = true
        end
        if !t39119_md
            throw(Match_failure("smt.ml", 895, 4))
        end
        t39123_disc = t39118_m
    return ml_list_iter(t39112_cell[], l39116_args)
end
    (t39124_a) -> begin
    @nospecialize t39124_a
    return ml_list_iter((t39125_a) -> begin
    @nospecialize t39125_a
            l39126_pat = getfield((t39125_a), 1)
            l39127_conv = getfield((t39125_a), 2)
            t39128_lv = ((t1829_g))(l39126_pat)
            l39129_h = getfield((t39128_lv), 1)
            l39130_args = getfield((t39128_lv), 2)
            t39131_scrut = l39129_h
            t39132_m = nothing
            t39133_md = false
            if !t39133_md
                l39134_c = nothing
                if ((t39131_scrut) isa Constant)
                    l39134_c = getfield((t39131_scrut), :name)
                    t39135_ar = ml_deref(t39090_g)
                    t39136_ar = t777_g(l39134_c, t39135_ar)
                    t39132_m = ml_assign!(t39090_g, t39136_ar)
                    t39133_md = true
                end
            end
            if !t39133_md
                t39132_m = nothing
                t39133_md = true
            end
            if !t39133_md
                throw(Match_failure("smt.ml", 902, 6))
            end
            t39137_disc = t39132_m
            t39138_disc = ml_list_iter(t39112_cell[], l39130_args)
            t39139_ar = ml_deref(t39088_g)
            t39140_ar = t10366_g(l39126_pat, l39127_conv, t39139_ar)
    return ml_assign!(t39088_g, t39140_ar)
end, t39124_a)
end
end
# source smt.ml:908:1047209
function t39141_g(t39142_a)
    @nospecialize t39142_a
    t39143_ar = ((t10394_g))(false)
    t39144_ar = t450_g(t39143_ar, t39142_a, NIL)
    t39149_ar = (((t339_g))((t39145_a) -> begin
    @nospecialize t39145_a
        t39146_tp = ((t10225_g))(t39145_a)
        t39147_ar = concl(t39145_a)
        t39148_tp = ((t5817_g))(t39147_ar)
    return (t39148_tp, t39146_tp)
end))(t39144_ar)
    return ((t39111_g))(t39149_ar)
end
# source smt.ml:913:1047355
function t39150_g(t39151_a, t39152_a)
    @nospecialize t39151_a
    @nospecialize t39152_a
    t39153_c = ml_deref(t39078_g)
    t39154_ar = PCons(t39151_a, t39153_c)
    t39155_disc = ml_assign!(t39078_g, t39154_ar)
    t39167_ar = (((t339_g))((t39156_a) -> begin
    @nospecialize t39156_a
        l39157_pat = getfield((t39156_a), 1)
        l39158_conv = getfield((t39156_a), 2)
    return (l39157_pat, (t39159_a) -> begin
    @nospecialize t39159_a
            t39160_ar = ((t1829_g))(t39159_a)
            t39161_ar = ml_snd(t39160_ar)
            t39162_ar = t592_g(t39084_g, t39161_ar)
            t39163_ifr = nothing
            if (ml_not(t39162_ar))
                t39163_ifr = t266_g(nothing)
            else
                t39164_tryr = nothing
                try
                    t39164_tryr = ((l39158_conv))(t39159_a)
                catch t39166_exn
                    if !(t39166_exn isa MLException); rethrow(); end
                    t39165_tryd = false
                    if !t39165_tryd
                        if ((t39166_exn) isa Division_by_zero)
                            t39164_tryr = ml_failwith("evaluate")
                            t39165_tryd = true
                        elseif ((t39166_exn) isa Match_failure)
                            t39164_tryr = ml_failwith("evaluate")
                            t39165_tryd = true
                        end
                    end
                    if !t39165_tryd; rethrow(); end
                end
                t39163_ifr = t39164_tryr
            end
    return t39163_ifr
end)
end))(t39152_a)
    return ((t39111_g))(t39167_ar)
end
function t39150_g(t39168_a)
    @nospecialize t39168_a
    return (t39169_a) -> begin
    @nospecialize t39169_a
        return t39150_g(t39168_a, t39169_a)
end
end
# source smt.ml:921:1047692
const t39170_evalres = let
    t39171_tp = t5809_g("(\\x:A. s:B) t")
    t39172_c = (t39171_tp, t5839_g)
    t39173_ar = PCons(t39172_c, NIL)
    t39174_d = ((t39111_g))(t39173_ar)
    nothing
end
# source smt.ml:923:1047740
const t39175_evalres = let
    t39176_d = t39141_g(PCons(t11578_g, PCons(t37811_g, PCons(t13940_g, NIL))))
    nothing
end
# source smt.ml:925:1047816
function t39177_g(t39178_a)
    @nospecialize t39178_a
    t39179_ar = ml_deref(t39088_g)
    t39180_ar = ((t10454_g))(t39179_ar)
    return (((t6264_g))(t39180_ar))(t39178_a)
end
# source smt.ml:927:1047892
const t39181_g = let
    t39182_cell = MLRef(nothing)
    t39182_cell[] = (t39183_a) -> begin
    @nospecialize t39183_a
        return (t39184_a) -> begin
    @nospecialize t39184_a
            t39185_ifr = nothing
            if (t764_g(t39184_a, t39183_a))
                t39185_ifr = REFL(t39184_a)
            else
                t39186_scrut = t39184_a
                t39187_m = nothing
                t39188_md = false
                if !t39188_md
                    l39189_f = nothing
                    l39190_x = nothing
                    if ((t39186_scrut) isa Application)
                        l39189_f = getfield((t39186_scrut), :fn)
                        l39190_x = getfield((t39186_scrut), :arg)
                        t39191_tryr = nothing
                        try
                            t39193_c = (((t39182_cell[]))(t39183_a))(l39189_f)
                            t39191_tryr = Some(t39193_c)
                        catch t39194_exn
                            if !(t39194_exn isa MLException); rethrow(); end
                            t39192_tryd = false
                            if !t39192_tryd
                                if ((t39194_exn) isa HolError)
                                    t39191_tryr = nothing
                                    t39192_tryd = true
                                end
                            end
                            if !t39192_tryd; rethrow(); end
                        end
                        t39195_scrut = t39191_tryr
                        t39196_m = nothing
                        t39197_md = false
                        if !t39197_md
                            l39198_th = nothing
                            if ((t39195_scrut) isa Some)
                                l39198_th = getfield((t39195_scrut), :value)
                                t39199_tryr = nothing
                                try
                                    t39199_tryr = (((t39182_cell[]))(t39183_a))(l39190_x)
                                catch t39201_exn
                                    if !(t39201_exn isa MLException); rethrow(); end
                                    t39200_tryd = false
                                    if !t39200_tryd
                                        if ((t39201_exn) isa HolError)
                                            t39199_tryr = REFL(l39190_x)
                                            t39200_tryd = true
                                        end
                                    end
                                    if !t39200_tryd; rethrow(); end
                                end
                                t39202_tp = t39199_tryr
                                t39203_ar = (l39198_th, t39202_tp)
                                t39196_m = MK_COMB(t39203_ar)
                                t39197_md = true
                            end
                        end
                        if !t39197_md
                            if ((t39195_scrut) === nothing)
                                t39204_ar = (((t39182_cell[]))(t39183_a))(l39190_x)
                                t39196_m = (((t5853_g))(l39189_f))(t39204_ar)
                                t39197_md = true
                            end
                        end
                        if !t39197_md
                            throw(Match_failure("smt.ml", 934, 10))
                        end
                        t39187_m = t39196_m
                        t39188_md = true
                    end
                end
                if !t39188_md
                    l39205_v = nothing
                    l39206_b = nothing
                    if ((t39186_scrut) isa Abstraction)
                        l39205_v = getfield((t39186_scrut), :binder)
                        l39206_b = getfield((t39186_scrut), :body)
                        t39207_ar = (((t39182_cell[]))(t39183_a))(l39206_b)
                        t39187_m = ABS(l39205_v, t39207_ar)
                        t39188_md = true
                    end
                end
                if !t39188_md
                    t39187_m = t266_g(nothing)
                    t39188_md = true
                end
                if !t39188_md
                    throw(Match_failure("smt.ml", 932, 6))
                end
                l39208_th = t39187_m
                t39209_ar = concl(l39208_th)
                t39210_ar = rand(t39209_ar)
                t39211_ar = ml_deref(t39088_g)
                t39212_ar = ((t10454_g))(t39211_ar)
                t39213_ar = (((t5919_g))(t39212_ar))(t39177_g)
                t39214_ar = (((t5964_g))(t39213_ar))(t39210_ar)
                t39185_ifr = TRANS(l39208_th, t39214_ar)
            end
    return t39185_ifr
end
end
    (t39215_a) -> begin
    @nospecialize t39215_a
        t39216_ar = ((t39182_cell[]))(t39215_a)
    return t5964_g(t39216_ar)
end
end
# source smt.ml:957:1049541
const t39217_g = let
    l39218_pos_conv = t11246_g(t282_g, PCons(t11723_g, PCons(t11717_g, PCons(t13896_g, PCons(t13901_g, PCons(t13812_g, NIL))))))
    l39219_neg_conv = t11246_g(t282_g, PCons(t11702_g, PCons(t11705_g, PCons(t13844_g, NIL))))
    l39220_refl_conv = t11246_g(t6261_g, PCons(t11456_g, NIL))
    l39221_t_tm = t5809_g("T")
    t39222_cell = MLRef(nothing)
    t39222_cell[] = (t39223_a) -> begin
    @nospecialize t39223_a
        return (t39224_a) -> begin
    @nospecialize t39224_a
            t39225_ar = ((t39222_cell[]))(t39223_a)
            t39226_ar = ((t6052_g))(t39225_ar)
            t39227_ar = (((t5919_g))(t39223_a))(t39226_ar)
    return (((t5964_g))(t39227_ar))(t39224_a)
end
end
    t39228_cell = MLRef(nothing)
    t39229_cell = MLRef(nothing)
    t39228_cell[] = (t39230_a) -> begin
    @nospecialize t39230_a
        t39231_scrut = t39230_a
        t39232_m = nothing
        t39233_md = false
        if !t39233_md
            if (((t39231_scrut) isa Application) && ((((getfield((t39231_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t39231_scrut), :fn)), :name)), "!"))) && ((getfield((t39231_scrut), :arg)) isa Abstraction)))
                t39232_m = t6052_g(t39228_cell[], t39230_a)
                t39233_md = true
            end
        end
        if !t39233_md
            if (((t39231_scrut) isa Application) && (((getfield((t39231_scrut), :fn)) isa Application) && (((getfield((getfield((t39231_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t39231_scrut), :fn)), :fn)), :name)), "==>")))))
                t39234_ar = ((t39222_cell[]))(l39218_pos_conv)
                t39235_ar = ((t5977_g))(t39229_cell[])
                t39236_ar = (((t5991_g))(t39235_ar))(t39228_cell[])
                t39232_m = t5919_g(t39236_ar, t39234_ar, t39230_a)
                t39233_md = true
            end
        end
        if !t39233_md
            if (((t39231_scrut) isa Application) && (((getfield((t39231_scrut), :fn)) isa Application) && (((getfield((getfield((t39231_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t39231_scrut), :fn)), :fn)), :name)), "\\/")))))
                t39237_ar = ((t39222_cell[]))(l39218_pos_conv)
                t39238_ar = ((t6067_g))(t39228_cell[])
                t39232_m = t5919_g(t39238_ar, t39237_ar, t39230_a)
                t39233_md = true
            end
        end
        if !t39233_md
            if (((t39231_scrut) isa Application) && (((getfield((t39231_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t39231_scrut), :fn)), :name)), "~"))))
                t39239_ar = ((t39222_cell[]))(l39218_pos_conv)
                t39240_ar = ((t5977_g))(t39229_cell[])
                t39232_m = t5919_g(t39240_ar, t39239_ar, t39230_a)
                t39233_md = true
            end
        end
        if !t39233_md
            t39232_m = REFL(t39230_a)
            t39233_md = true
        end
        if !t39233_md
            throw(Match_failure("smt.ml", 967, 4))
        end
    return t39232_m
end
    t39229_cell[] = (t39241_a) -> begin
    @nospecialize t39241_a
        t39242_scrut = t39241_a
        t39243_m = nothing
        t39244_md = false
        if !t39244_md
            if (((t39242_scrut) isa Application) && ((((getfield((t39242_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t39242_scrut), :fn)), :name)), "?"))) && ((getfield((t39242_scrut), :arg)) isa Abstraction)))
                t39243_m = t6052_g(t39229_cell[], t39241_a)
                t39244_md = true
            end
        end
        if !t39244_md
            if (((t39242_scrut) isa Application) && (((getfield((t39242_scrut), :fn)) isa Application) && (((getfield((getfield((t39242_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t39242_scrut), :fn)), :fn)), :name)), "/\\")))))
                t39245_ar = ((t39222_cell[]))(l39219_neg_conv)
                t39246_ar = ((t6067_g))(t39229_cell[])
                t39243_m = t5919_g(t39246_ar, t39245_ar, t39241_a)
                t39244_md = true
            end
        end
        if !t39244_md
            if (((t39242_scrut) isa Application) && (((getfield((t39242_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t39242_scrut), :fn)), :name)), "~"))))
                t39247_ar = ((t39222_cell[]))(l39219_neg_conv)
                t39248_ar = ((t5977_g))(t39228_cell[])
                t39243_m = t5919_g(t39248_ar, t39247_ar, t39241_a)
                t39244_md = true
            end
        end
        if !t39244_md
            t39243_m = REFL(t39241_a)
            t39244_md = true
        end
        if !t39244_md
            throw(Match_failure("smt.ml", 976, 4))
        end
    return t39243_m
end
    t39249_cell = MLRef(nothing)
    t39249_cell[] = (t39250_a) -> begin
    @nospecialize t39250_a
        return (t39251_a) -> begin
    @nospecialize t39251_a
            return (t39252_a) -> begin
    @nospecialize t39252_a
                t39253_scrut = t39252_a
                t39254_m = nothing
                t39255_md = false
                if !t39255_md
                    l39256_p = nothing
                    if (((t39253_scrut) isa Application) && (((getfield((t39253_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t39253_scrut), :fn)), :name)), "~"))))
                        l39256_p = getfield((t39253_scrut), :arg)
                        t39257_ar = ml_not(t39250_a)
                        t39254_m = ((((t39249_cell[]))(t39257_ar))(t39251_a))(l39256_p)
                        t39255_md = true
                    end
                end
                if !t39255_md
                    l39258_p = nothing
                    l39259_q = nothing
                    if (((t39253_scrut) isa Application) && (((getfield((t39253_scrut), :fn)) isa Application) && (((getfield((getfield((t39253_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t39253_scrut), :fn)), :fn)), :name)), "==>")))))
                        l39258_p = getfield((getfield((t39253_scrut), :fn)), :arg)
                        l39259_q = getfield((t39253_scrut), :arg)
                        if (t39250_a)
                            t39260_bl = ((((t39249_cell[]))(false))(t39251_a))(l39258_p)
                            t39261_br = true
                            if !(t39260_bl)
                                t39261_br = ((((t39249_cell[]))(true))(t39251_a))(l39259_q)
                            end
                            t39254_m = t39261_br
                            t39255_md = true
                        end
                    end
                end
                if !t39255_md
                    l39262_p = nothing
                    l39263_q = nothing
                    if (((t39253_scrut) isa Application) && (((getfield((t39253_scrut), :fn)) isa Application) && (((getfield((getfield((t39253_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t39253_scrut), :fn)), :fn)), :name)), "\\/")))))
                        l39262_p = getfield((getfield((t39253_scrut), :fn)), :arg)
                        l39263_q = getfield((t39253_scrut), :arg)
                        if (t39250_a)
                            t39264_bl = ((((t39249_cell[]))(true))(t39251_a))(l39262_p)
                            t39265_br = true
                            if !(t39264_bl)
                                t39265_br = ((((t39249_cell[]))(true))(t39251_a))(l39263_q)
                            end
                            t39254_m = t39265_br
                            t39255_md = true
                        end
                    end
                end
                if !t39255_md
                    l39266_p = nothing
                    l39267_q = nothing
                    if (((t39253_scrut) isa Application) && (((getfield((t39253_scrut), :fn)) isa Application) && (((getfield((getfield((t39253_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t39253_scrut), :fn)), :fn)), :name)), "/\\")))))
                        l39266_p = getfield((getfield((t39253_scrut), :fn)), :arg)
                        l39267_q = getfield((t39253_scrut), :arg)
                        if (ml_not(t39250_a))
                            t39268_bl = ((((t39249_cell[]))(false))(t39251_a))(l39266_p)
                            t39269_br = true
                            if !(t39268_bl)
                                t39269_br = ((((t39249_cell[]))(false))(t39251_a))(l39267_q)
                            end
                            t39254_m = t39269_br
                            t39255_md = true
                        end
                    end
                end
                if !t39255_md
                    l39270_x = nothing
                    l39271_p = nothing
                    if (((t39253_scrut) isa Application) && ((((getfield((t39253_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t39253_scrut), :fn)), :name)), "!"))) && ((getfield((t39253_scrut), :arg)) isa Abstraction)))
                        l39270_x = getfield((getfield((t39253_scrut), :arg)), :binder)
                        l39271_p = getfield((getfield((t39253_scrut), :arg)), :body)
                        if (t39250_a)
                            t39254_m = ((((t39249_cell[]))(t39250_a))(PCons(l39270_x, t39251_a)))(l39271_p)
                            t39255_md = true
                        end
                    end
                end
                if !t39255_md
                    l39272_x = nothing
                    l39273_p = nothing
                    if (((t39253_scrut) isa Application) && ((((getfield((t39253_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t39253_scrut), :fn)), :name)), "?"))) && ((getfield((t39253_scrut), :arg)) isa Abstraction)))
                        l39272_x = getfield((getfield((t39253_scrut), :arg)), :binder)
                        l39273_p = getfield((getfield((t39253_scrut), :arg)), :body)
                        if (ml_not(t39250_a))
                            t39254_m = ((((t39249_cell[]))(t39250_a))(PCons(l39272_x, t39251_a)))(l39273_p)
                            t39255_md = true
                        end
                    end
                end
                if !t39255_md
                    l39274_l = nothing
                    l39275_r = nothing
                    if (((t39253_scrut) isa Application) && (((getfield((t39253_scrut), :fn)) isa Application) && (((getfield((getfield((t39253_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t39253_scrut), :fn)), :fn)), :name)), "=")))))
                        l39274_l = getfield((getfield((t39253_scrut), :fn)), :arg)
                        l39275_r = getfield((t39253_scrut), :arg)
                        if (ml_not(t39250_a))
                            t39276_bl = t764_g(l39274_l, t39251_a)
                            t39277_br = false
                            if t39276_bl
                                t39278_ar = vfree_in(l39274_l, l39275_r)
                                t39277_br = ml_not(t39278_ar)
                            end
                            t39279_bl = t39277_br
                            t39280_br = true
                            if !(t39279_bl)
                                t39281_bl = t764_g(l39275_r, t39251_a)
                                t39282_br = false
                                if t39281_bl
                                    t39283_ar = vfree_in(l39275_r, l39274_l)
                                    t39282_br = ml_not(t39283_ar)
                                end
                                t39280_br = t39282_br
                            end
                            t39254_m = t39280_br
                            t39255_md = true
                        end
                    end
                end
                if !t39255_md
                    t39254_m = false
                    t39255_md = true
                end
                if !t39255_md
                    throw(Match_failure("smt.ml", 985, 4))
                end
    return t39254_m
end
end
end
    t39284_cell = MLRef(nothing)
    t39284_cell[] = (t39285_a) -> begin
    @nospecialize t39285_a
        return (t39286_a) -> begin
    @nospecialize t39286_a
            t39287_scrut = t39286_a
            t39288_m = nothing
            t39289_md = false
            if !t39289_md
                l39290_p = nothing
                l39291_q = nothing
                if (((t39287_scrut) isa Application) && (((getfield((t39287_scrut), :fn)) isa Application) && (((getfield((getfield((t39287_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t39287_scrut), :fn)), :fn)), :name)), "/\\")))))
                    l39290_p = getfield((getfield((t39287_scrut), :fn)), :arg)
                    l39291_q = getfield((t39287_scrut), :arg)
                    t39292_bl = (((t39284_cell[]))(t39285_a))(l39290_p)
                    t39293_br = true
                    if !(t39292_bl)
                        t39293_br = (((t39284_cell[]))(t39285_a))(l39291_q)
                    end
                    t39288_m = t39293_br
                    t39289_md = true
                end
            end
            if !t39289_md
                l39294_p = nothing
                l39295_q = nothing
                if (((t39287_scrut) isa Application) && (((getfield((t39287_scrut), :fn)) isa Application) && (((getfield((getfield((t39287_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t39287_scrut), :fn)), :fn)), :name)), "=")))))
                    l39294_p = getfield((getfield((t39287_scrut), :fn)), :arg)
                    l39295_q = getfield((t39287_scrut), :arg)
                    t39296_ar = type_of(l39294_p)
                    if (ml_eq(t39296_ar, bool_ty))
                        t39297_bl = ((((t39249_cell[]))(false))(t39285_a))(l39294_p)
                        t39298_br = true
                        if !(t39297_bl)
                            t39299_bl = ((((t39249_cell[]))(true))(t39285_a))(l39295_q)
                            t39300_br = true
                            if !(t39299_bl)
                                t39301_bl = ((((t39249_cell[]))(false))(t39285_a))(l39295_q)
                                t39302_br = true
                                if !(t39301_bl)
                                    t39302_br = ((((t39249_cell[]))(true))(t39285_a))(l39294_p)
                                end
                                t39300_br = t39302_br
                            end
                            t39298_br = t39300_br
                        end
                        t39288_m = t39298_br
                        t39289_md = true
                    end
                end
            end
            if !t39289_md
                t39288_m = ((((t39249_cell[]))(true))(t39285_a))(t39286_a)
                t39289_md = true
            end
            if !t39289_md
                throw(Match_failure("smt.ml", 999, 4))
            end
    return t39288_m
end
end
    t39303_cell = MLRef(nothing)
    t39303_cell[] = (t39304_a) -> begin
    @nospecialize t39304_a
        l39305_tm = concl(t39304_a)
        t39306_ifr = nothing
        if (((t2139_g))(l39305_tm))
            t39307_ar = ((t6576_g))(t39304_a)
            t39308_ar = ((t39303_cell[]))(t39307_ar)
            t39309_ar = ((t6550_g))(t39304_a)
            t39310_ar = ((t39303_cell[]))(t39309_ar)
            t39306_ifr = ml_append_list(t39310_ar, t39308_ar)
        else
            t39311_ifr = nothing
            if (t6432_g(l39305_tm))
                t39312_lv = ((t6735_g))(t39304_a)
                l39313_th1 = getfield((t39312_lv), 1)
                l39314_th2 = getfield((t39312_lv), 2)
                t39311_ifr = PCons(l39313_th1, PCons(l39314_th2, NIL))
            else
                t39311_ifr = PCons(t39304_a, NIL)
            end
            t39306_ifr = t39311_ifr
        end
    return t39306_ifr
end
    t39315_cell = MLRef(nothing)
    t39315_cell[] = (t39316_a) -> begin
    @nospecialize t39316_a
        return (t39317_a) -> begin
    @nospecialize t39317_a
            t39318_tryr = nothing
            try
                t39320_ar = concl(t39317_a)
                t39321_ar = ((t36844_g))(t39320_ar)
                t39335_c = t695_g((t39322_a) -> begin
    @nospecialize t39322_a
                    t39323_ar = t2161_g(t39322_a)
                    t39324_lv = dest_eq(t39323_ar)
                    l39325_a = getfield((t39324_lv), 1)
                    l39326_b = getfield((t39324_lv), 2)
                    t39327_bl = t764_g(l39325_a, t39316_a)
                    t39328_br = false
                    if t39327_bl
                        t39329_ar = vfree_in(l39325_a, l39326_b)
                        t39328_br = ml_not(t39329_ar)
                    end
                    t39330_ifr = nothing
                    if (t39328_br)
                        t39330_ifr = (l39325_a, l39326_b)
                    else
                        t39331_bl = t764_g(l39326_b, t39316_a)
                        t39332_br = false
                        if t39331_bl
                            t39333_ar = vfree_in(l39326_b, l39325_a)
                            t39332_br = ml_not(t39333_ar)
                        end
                        t39334_ifr = nothing
                        if (t39332_br)
                            t39334_ifr = (l39326_b, l39325_a)
                        else
                            t39334_ifr = t266_g(nothing)
                        end
                        t39330_ifr = t39334_ifr
                    end
    return t39330_ifr
end, t39321_ar)
                t39318_tryr = Some(t39335_c)
            catch t39336_exn
                if !(t39336_exn isa MLException); rethrow(); end
                t39319_tryd = false
                if !t39319_tryd
                    if ((t39336_exn) isa HolError)
                        t39318_tryr = nothing
                        t39319_tryd = true
                    end
                end
                if !t39319_tryd; rethrow(); end
            end
            t39337_scrut = t39318_tryr
            t39338_m = nothing
            t39339_md = false
            if !t39339_md
                l39340_x = nothing
                l39341_t = nothing
                if ((t39337_scrut) isa Some)
                    l39340_x = getfield((getfield((t39337_scrut), :value)), 1)
                    l39341_t = getfield((getfield((t39337_scrut), :value)), 2)
                    t39342_ar = INST(PCons((l39341_t, l39340_x), NIL), t39317_a)
                    t39343_ar = t796_g(t39316_a, PCons(l39340_x, NIL))
                    t39338_m = (((t39315_cell[]))(t39343_ar))(t39342_ar)
                    t39339_md = true
                end
            end
            if !t39339_md
                if ((t39337_scrut) === nothing)
                    t39338_m = (t39316_a, t39317_a)
                    t39339_md = true
                end
            end
            if !t39339_md
                throw(Match_failure("smt.ml", 1010, 4))
            end
    return t39338_m
end
end
    (t39344_a) -> begin
    @nospecialize t39344_a
        return (t39345_a) -> begin
    @nospecialize t39345_a
            return (t39346_a) -> begin
    @nospecialize t39346_a
                t39347_ar = concl(t39346_a)
                t39348_ar = (((t39284_cell[]))(t39345_a))(t39347_ar)
                t39349_ifr = nothing
                if (ml_not(t39348_ar))
                    t39349_ifr = NIL
                else
                    t39350_ar = ((t39303_cell[]))(t39346_a)
                    t39349_ifr = t669_g((t39351_a) -> begin
    @nospecialize t39351_a
                        l39352_th1 = t6333_g(t39228_cell[], t39351_a)
                        t39353_ar = concl(l39352_th1)
                        t39354_ar = ((t2146_g))(t39353_ar)
                        t39355_ar = ml_fst(t39354_ar)
                        t39356_ar = (((t301_g))(t39344_a))(type_of)
                        l39357_ys = (((t339_g))(t39356_ar))(t39355_ar)
                        t39358_ar = t6823_g(l39357_ys, l39352_th1)
                        t39359_ar = ml_append_list(t39345_a, l39357_ys)
                        t39360_lv = (((t39315_cell[]))(t39359_ar))(t39358_ar)
                        l39361_vs_ = getfield((t39360_lv), 1)
                        l39362_th2 = getfield((t39360_lv), 2)
                        t39363_ar = ((t632_g))(l39357_ys)
                        t39364_ar = ((t632_g))(t39345_a)
                        t39365_ar = ml_iadd(t39364_ar, t39363_ar)
                        t39366_ar = ((t632_g))(l39361_vs_)
                        t39367_ifr = nothing
                        if (ml_eq(t39366_ar, t39365_ar))
                            t39367_ifr = t266_g(nothing)
                        else
                            t39368_ar = (((t5919_g))(l39220_refl_conv))(t39177_g)
                            l39369_th3 = t6333_g(t39368_ar, l39362_th2)
                            t39370_ar = concl(l39369_th3)
                            t39371_ifr = nothing
                            if (ml_eq(t39370_ar, l39221_t_tm))
                                t39371_ifr = t266_g(nothing)
                            else
                                t39374_ar = t640_g((t39372_a) -> begin
    @nospecialize t39372_a
                                    t39373_ar = concl(l39369_th3)
    return vfree_in(t39372_a, t39373_ar)
end, l39361_vs_)
                                t39371_ifr = (((t6920_g))(t39374_ar))(l39369_th3)
                            end
                            t39367_ifr = t39371_ifr
                        end
    return t39367_ifr
end, t39350_ar)
                end
    return t39349_ifr
end
end
end
end
# source smt.ml:1041:1053698
function t39375_g(t39376_a, t39377_a, t39378_a, t39379_a)
    @nospecialize t39376_a
    @nospecialize t39377_a
    @nospecialize t39378_a
    @nospecialize t39379_a
    l39383_grows = (t39380_a) -> begin
    @nospecialize t39380_a
        t39381_ar = t764_g(t39380_a, getfield((t39376_a), :f27))
        t39382_ifr = nothing
        if (ml_not(t39381_ar))
            setfield!(t39376_a, :f27, PCons(t39380_a, getfield((t39376_a), :f27)))
            t39382_ifr = nothing
        end
    return t39382_ifr
end
    t39384_scrut = t39379_a
    t39385_m = nothing
    t39386_md = false
    if !t39386_md
        l39387_a = nothing
        if (((t39384_scrut) isa Application) && (((getfield((t39384_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t39384_scrut), :fn)), :name)), "~"))))
            l39387_a = getfield((t39384_scrut), :arg)
            t39388_ar = ml_ineg(t39378_a)
            t39385_m = t39375_g(t39376_a, t39377_a, t39388_ar, l39387_a)
            t39386_md = true
        end
    end
    if !t39386_md
        l39389_a = nothing
        l39390_b = nothing
        if (((t39384_scrut) isa Application) && (((getfield((t39384_scrut), :fn)) isa Application) && (((getfield((getfield((t39384_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t39384_scrut), :fn)), :fn)), :name)), "/\\")))))
            l39389_a = getfield((getfield((t39384_scrut), :fn)), :arg)
            l39390_b = getfield((t39384_scrut), :arg)
            t39391_disc = t39375_g(t39376_a, t39377_a, t39378_a, l39389_a)
            t39385_m = t39375_g(t39376_a, t39377_a, t39378_a, l39390_b)
            t39386_md = true
        elseif (((t39384_scrut) isa Application) && (((getfield((t39384_scrut), :fn)) isa Application) && (((getfield((getfield((t39384_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t39384_scrut), :fn)), :fn)), :name)), "\\/")))))
            l39389_a = getfield((getfield((t39384_scrut), :fn)), :arg)
            l39390_b = getfield((t39384_scrut), :arg)
            t39392_disc = t39375_g(t39376_a, t39377_a, t39378_a, l39389_a)
            t39385_m = t39375_g(t39376_a, t39377_a, t39378_a, l39390_b)
            t39386_md = true
        end
    end
    if !t39386_md
        l39393_a = nothing
        l39394_b = nothing
        if (((t39384_scrut) isa Application) && (((getfield((t39384_scrut), :fn)) isa Application) && (((getfield((getfield((t39384_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t39384_scrut), :fn)), :fn)), :name)), "==>")))))
            l39393_a = getfield((getfield((t39384_scrut), :fn)), :arg)
            l39394_b = getfield((t39384_scrut), :arg)
            t39395_ar = ml_ineg(t39378_a)
            t39396_disc = t39375_g(t39376_a, t39377_a, t39395_ar, l39393_a)
            t39385_m = t39375_g(t39376_a, t39377_a, t39378_a, l39394_b)
            t39386_md = true
        end
    end
    if !t39386_md
        l39397_q = nothing
        l39398_x = nothing
        l39399_b = nothing
        if (((t39384_scrut) isa Application) && ((((getfield((t39384_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t39384_scrut), :fn)), :name)), "!"))) && ((getfield((t39384_scrut), :arg)) isa Abstraction)))
            l39397_q = getfield((getfield((t39384_scrut), :fn)), :name)
            l39398_x = getfield((getfield((t39384_scrut), :arg)), :binder)
            l39399_b = getfield((getfield((t39384_scrut), :arg)), :body)
            t39400_ifr = nothing
            if (ml_eq(l39397_q, "!"))
                t39400_ifr = ml_le(t39378_a, 0)
            else
                t39400_ifr = ml_ge(t39378_a, 0)
            end
            t39401_ifr = nothing
            if (t39400_ifr)
                t39402_ar = type_of(l39398_x)
                t39401_ifr = ((l39383_grows))(t39402_ar)
            end
            t39403_disc = t39401_ifr
            t39385_m = t39375_g(t39376_a, PCons(l39398_x, t39377_a), t39378_a, l39399_b)
            t39386_md = true
        elseif (((t39384_scrut) isa Application) && ((((getfield((t39384_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t39384_scrut), :fn)), :name)), "?"))) && ((getfield((t39384_scrut), :arg)) isa Abstraction)))
            l39397_q = getfield((getfield((t39384_scrut), :fn)), :name)
            l39398_x = getfield((getfield((t39384_scrut), :arg)), :binder)
            l39399_b = getfield((getfield((t39384_scrut), :arg)), :body)
            t39404_ifr = nothing
            if (ml_eq(l39397_q, "!"))
                t39404_ifr = ml_le(t39378_a, 0)
            else
                t39404_ifr = ml_ge(t39378_a, 0)
            end
            t39405_ifr = nothing
            if (t39404_ifr)
                t39406_ar = type_of(l39398_x)
                t39405_ifr = ((l39383_grows))(t39406_ar)
            end
            t39407_disc = t39405_ifr
            t39385_m = t39375_g(t39376_a, PCons(l39398_x, t39377_a), t39378_a, l39399_b)
            t39386_md = true
        end
    end
    if !t39386_md
        l39408_x = nothing
        l39409_b = nothing
        if ((t39384_scrut) isa Abstraction)
            l39408_x = getfield((t39384_scrut), :binder)
            l39409_b = getfield((t39384_scrut), :body)
            t39385_m = t39375_g(t39376_a, PCons(l39408_x, t39377_a), 0, l39409_b)
            t39386_md = true
        end
    end
    if !t39386_md
        l39410_f = nothing
        l39411_x = nothing
        if ((t39384_scrut) isa Application)
            l39410_f = getfield((t39384_scrut), :fn)
            l39411_x = getfield((t39384_scrut), :arg)
            t39413_ifr = nothing
            if (t620_g((t39412_a) -> begin
    @nospecialize t39412_a
    return vfree_in(t39412_a, t39379_a)
end, t39377_a))
                t39414_ar = type_of(t39379_a)
                t39413_ifr = ((l39383_grows))(t39414_ar)
            end
            t39415_disc = t39413_ifr
            t39416_disc = t39375_g(t39376_a, t39377_a, 0, l39410_f)
            t39385_m = t39375_g(t39376_a, t39377_a, 0, l39411_x)
            t39386_md = true
        end
    end
    if !t39386_md
        t39385_m = nothing
        t39386_md = true
    end
    if !t39386_md
        throw(Match_failure("smt.ml", 1044, 2))
    end
    return t39385_m
end
function t39375_g(t39417_a)
    @nospecialize t39417_a
    return (t39418_a) -> begin
    @nospecialize t39418_a
        return (t39419_a) -> begin
    @nospecialize t39419_a
        return (t39420_a) -> begin
    @nospecialize t39420_a
        return t39375_g(t39417_a, t39418_a, t39419_a, t39420_a)
end
end
end
end
# source smt.ml:1065:1054849
const t39421_g = let
    l39422_logical = PCons("/\\", PCons("\\/", PCons("==>", PCons("~", PCons("!", PCons("?", PCons("?!", PCons("COND", PCons("=", PCons("@", NIL))))))))))
    (t39423_a) -> begin
    @nospecialize t39423_a
        return (t39424_a) -> begin
    @nospecialize t39424_a
            t39425_ar = concl(getfield((t39424_a), :f2))
            t39436_ar = (((t2061_g))((t39426_a) -> begin
    @nospecialize t39426_a
                t39427_bl = is_const(t39426_a)
                t39428_br = false
                if t39427_bl
                    t39429_ar = type_of(t39426_a)
                    t39430_ar = tyvars(t39429_ar)
                    t39431_bl = ml_neq(t39430_ar, NIL)
                    t39432_br = false
                    if t39431_bl
                        t39433_ar = dest_const(t39426_a)
                        t39434_ar = ml_fst(t39433_ar)
                        t39435_ar = t764_g(t39434_ar, l39422_logical)
                        t39432_br = ml_not(t39435_ar)
                    end
                    t39428_br = t39432_br
                end
    return t39428_br
end))(t39425_ar)
            t39437_ar = t918_g(t39436_ar)
    return t450_g((t39438_a) -> begin
    @nospecialize t39438_a
                return (t39439_a) -> begin
    @nospecialize t39439_a
                    t39440_lv = dest_const(t39438_a)
                    l39441_name = getfield((t39440_lv), 1)
                    l39442_ty = getfield((t39440_lv), 2)
                    l39451_occs = ml_hashtbl_fold((t39443_a) -> begin
    @nospecialize t39443_a
                        return (t39444_a) -> begin
    @nospecialize t39444_a
                            return (t39445_a) -> begin
    @nospecialize t39445_a
                                t39446_scrut = t39443_a
                                t39447_m = nothing
                                t39448_md = false
                                if !t39448_md
                                    l39449_name_ = nothing
                                    l39450_ty_ = nothing
                                    if ((t39446_scrut) isa Constant)
                                        l39449_name_ = getfield((t39446_scrut), :name)
                                        l39450_ty_ = getfield((t39446_scrut), :ty)
                                        if (ml_eq(l39449_name_, l39441_name))
                                            t39447_m = t777_g(l39450_ty_, t39445_a)
                                            t39448_md = true
                                        end
                                    end
                                end
                                if !t39448_md
                                    t39447_m = t39445_a
                                    t39448_md = true
                                end
                                if !t39448_md
                                    throw(Match_failure("smt.ml", 1071, 8))
                                end
    return t39447_m
end
end
end, getfield((t39423_a), :f3), NIL)
                    t39454_ar = (((t339_g))((t39452_a) -> begin
    @nospecialize t39452_a
    return t669_g((t39453_a) -> begin
    @nospecialize t39453_a
    return t1961_g(l39442_ty, t39453_a, t39452_a)
end, l39451_occs)
end))(t39439_a)
                    t39455_ar = t708_g(t39454_ar)
                    l39456_seeds_ = t918_g(t39455_ar)
                    t39457_bl = ml_eq(l39456_seeds_, NIL)
                    t39458_br = true
                    if !(t39457_bl)
                        t39459_ar = ((t632_g))(l39456_seeds_)
                        t39458_br = ml_gt(t39459_ar, 16)
                    end
                    t39460_ifr = nothing
                    if (t39458_br)
                        t39460_ifr = t39439_a
                    else
                        t39460_ifr = l39456_seeds_
                    end
    return t39460_ifr
end
end, t39437_ar, PCons(NIL, NIL))
end
end
end
# source smt.ml:1086:1055857
function t39461_g(t39462_a)
    @nospecialize t39462_a
    t39463_scrut = t39462_a
    t39464_m = nothing
    t39465_md = false
    if !t39465_md
        l39466_p = nothing
        l39467_q = nothing
        if (((t39463_scrut) isa Application) && (((getfield((t39463_scrut), :fn)) isa Application) && (((getfield((getfield((t39463_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t39463_scrut), :fn)), :fn)), :name)), "/\\")))))
            l39466_p = getfield((getfield((t39463_scrut), :fn)), :arg)
            l39467_q = getfield((t39463_scrut), :arg)
            t39468_ar = t39461_g(l39467_q)
            t39469_ar = t39461_g(l39466_p)
            t39464_m = ml_append_list(t39469_ar, t39468_ar)
            t39465_md = true
        end
    end
    if !t39465_md
        l39470_p = nothing
        l39471_q = nothing
        if (((t39463_scrut) isa Application) && (((getfield((t39463_scrut), :fn)) isa Application) && (((getfield((getfield((t39463_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t39463_scrut), :fn)), :fn)), :name)), "=")))))
            l39470_p = getfield((getfield((t39463_scrut), :fn)), :arg)
            l39471_q = getfield((t39463_scrut), :arg)
            t39472_ar = type_of(l39470_p)
            if (ml_eq(t39472_ar, bool_ty))
                t39473_ar = ((t6612_g))((l39471_q, l39470_p))
                t39474_c = ((t36844_g))(t39473_ar)
                t39475_c = PCons(t39474_c, NIL)
                t39476_ar = ((t6612_g))((l39470_p, l39471_q))
                t39477_c = ((t36844_g))(t39476_ar)
                t39464_m = PCons(t39477_c, t39475_c)
                t39465_md = true
            end
        end
    end
    if !t39465_md
        t39478_c = ((t36844_g))(t39462_a)
        t39464_m = PCons(t39478_c, NIL)
        t39465_md = true
    end
    if !t39465_md
        throw(Match_failure("smt.ml", 1087, 2))
    end
    return t39464_m
end
# source smt.ml:1124:1058516
const t39479_g = let
    l39480_t = t5809_g("T")
    l39481_f = t5809_g("F")
    l39482_logical = PCons("/\\", PCons("\\/", PCons("==>", PCons("~", PCons("!", PCons("?", PCons("?!", PCons("COND", NIL))))))))
    (t39483_a) -> begin
    @nospecialize t39483_a
        return (t39484_a) -> begin
    @nospecialize t39484_a
            l39485_find = getfield((t39484_a), 1)
            l39486_members = getfield((t39484_a), 2)
            return (t39487_a) -> begin
    @nospecialize t39487_a
                return (t39488_a) -> begin
    @nospecialize t39488_a
                    return (t39489_a) -> begin
    @nospecialize t39489_a
                        return (t39490_a) -> begin
    @nospecialize t39490_a
                            return (t39491_a) -> begin
    @nospecialize t39491_a
                                l39497_fixed = (t39492_a) -> begin
    @nospecialize t39492_a
                                    l39493_ty = type_of(t39492_a)
                                    t39494_bl = ml_eq(l39493_ty, bool_ty)
                                    t39495_br = true
                                    if !(t39494_bl)
                                        t39496_ar = t764_g(l39493_ty, getfield((t39483_a), :f27))
                                        t39495_br = ml_not(t39496_ar)
                                    end
    return t39495_br
end
                                l39507_first = (t39498_a) -> begin
    @nospecialize t39498_a
                                    t39499_ar = ml_array_get(getfield((t39483_a), :f11), t39498_a)
                                    t39500_bl = ml_eq(t39499_ar, 0)
                                    t39501_br = false
                                    if t39500_bl
                                        t39502_ar = ((l39486_members))(t39498_a)
                                        t39501_br = t592_g((t39503_a) -> begin
    @nospecialize t39503_a
                                            t39504_ar = ml_array_get(getfield((t39483_a), :f11), t39503_a)
                                            t39505_bl = ml_gt(t39504_ar, 0)
                                            t39506_br = true
                                            if !(t39505_bl)
                                                t39506_br = ml_ge(t39503_a, t39498_a)
                                            end
    return t39506_br
end, t39502_ar)
                                    end
    return t39501_br
end
                                l39551_operators = (t39508_a) -> begin
    @nospecialize t39508_a
                                    return (t39509_a) -> begin
    @nospecialize t39509_a
                                        t39510_scrut = t39508_a
                                        t39511_m = nothing
                                        t39512_md = false
                                        if !t39512_md
                                            if (((t39510_scrut) isa TypeApplication) && (ml_equal((getfield((t39510_scrut), :name)), "fun")))
                                                t39511_m = ml_hashtbl_fold((t39513_a) -> begin
    @nospecialize t39513_a
                                                    return (t39514_a) -> begin
    @nospecialize t39514_a
                                                        return (t39515_a) -> begin
    @nospecialize t39515_a
                                                            t39516_bl = ml_array_get(getfield((t39483_a), :f12), t39514_a)
                                                            t39517_br = true
                                                            if !(t39516_bl)
                                                                t39518_ar = ml_array_get(getfield((t39483_a), :f11), t39514_a)
                                                                t39517_br = ml_gt(t39518_ar, 0)
                                                            end
                                                            t39519_ifr = nothing
                                                            if (t39517_br)
                                                                t39519_ifr = t39515_a
                                                            else
                                                                t39520_scrut = t39513_a
                                                                t39521_m = nothing
                                                                t39522_md = false
                                                                if !t39522_md
                                                                    l39523_c = nothing
                                                                    if ((t39520_scrut) isa Constant)
                                                                        l39523_c = getfield((t39520_scrut), :name)
                                                                        t39524_bl = t764_g(l39523_c, l39482_logical)
                                                                        t39525_br = true
                                                                        if !(t39524_bl)
                                                                            t39526_bl = ml_eq(l39523_c, "=")
                                                                            t39527_br = true
                                                                            if !(t39526_bl)
                                                                                t39528_bl = ml_eq(l39523_c, "@")
                                                                                t39529_br = true
                                                                                if !(t39528_bl)
                                                                                    t39530_ar = ml_deref(t38973_g)
                                                                                    t39529_br = t764_g(l39523_c, t39530_ar)
                                                                                end
                                                                                t39527_br = t39529_br
                                                                            end
                                                                            t39525_br = t39527_br
                                                                        end
                                                                        if (t39525_br)
                                                                            t39521_m = t39515_a
                                                                            t39522_md = true
                                                                        end
                                                                    end
                                                                end
                                                                if !t39522_md
                                                                    l39531_ty_ = nothing
                                                                    l39531_ty_ = nothing
                                                                    if ((t39520_scrut) isa Constant)
                                                                        l39531_ty_ = getfield((t39520_scrut), :ty)
                                                                        t39532_ifr = nothing
                                                                        if (getfield((t39490_a), :f5))
                                                                            t39533_tryr = nothing
                                                                            try
                                                                                t39535_c = t1961_g(t39508_a, l39531_ty_, t39509_a)
                                                                                t39533_tryr = Some(t39535_c)
                                                                            catch t39536_exn
                                                                                if !(t39536_exn isa MLException); rethrow(); end
                                                                                t39534_tryd = false
                                                                                if !t39534_tryd
                                                                                    if ((t39536_exn) isa HolError)
                                                                                        t39533_tryr = nothing
                                                                                        t39534_tryd = true
                                                                                    end
                                                                                end
                                                                                if !t39534_tryd; rethrow(); end
                                                                            end
                                                                            t39537_scrut = t39533_tryr
                                                                            t39538_m = nothing
                                                                            t39539_md = false
                                                                            if !t39539_md
                                                                                l39540_tyin_ = nothing
                                                                                if ((t39537_scrut) isa Some)
                                                                                    l39540_tyin_ = getfield((t39537_scrut), :value)
                                                                                    t39538_m = PCons((t39514_a, l39540_tyin_), t39515_a)
                                                                                    t39539_md = true
                                                                                end
                                                                            end
                                                                            if !t39539_md
                                                                                if ((t39537_scrut) === nothing)
                                                                                    t39538_m = t39515_a
                                                                                    t39539_md = true
                                                                                end
                                                                            end
                                                                            if !t39539_md
                                                                                throw(Match_failure("smt.ml", 1148, 18))
                                                                            end
                                                                            t39532_ifr = t39538_m
                                                                        else
                                                                            t39541_ifr = nothing
                                                                            if (ml_eq(l39531_ty_, t39508_a))
                                                                                t39541_ifr = PCons((t39514_a, t39509_a), t39515_a)
                                                                            else
                                                                                t39541_ifr = t39515_a
                                                                            end
                                                                            t39532_ifr = t39541_ifr
                                                                        end
                                                                        t39521_m = t39532_ifr
                                                                        t39522_md = true
                                                                    elseif ((t39520_scrut) isa Variable)
                                                                        l39531_ty_ = getfield((t39520_scrut), :ty)
                                                                        t39542_ifr = nothing
                                                                        if (getfield((t39490_a), :f5))
                                                                            t39543_tryr = nothing
                                                                            try
                                                                                t39545_c = t1961_g(t39508_a, l39531_ty_, t39509_a)
                                                                                t39543_tryr = Some(t39545_c)
                                                                            catch t39546_exn
                                                                                if !(t39546_exn isa MLException); rethrow(); end
                                                                                t39544_tryd = false
                                                                                if !t39544_tryd
                                                                                    if ((t39546_exn) isa HolError)
                                                                                        t39543_tryr = nothing
                                                                                        t39544_tryd = true
                                                                                    end
                                                                                end
                                                                                if !t39544_tryd; rethrow(); end
                                                                            end
                                                                            t39547_scrut = t39543_tryr
                                                                            t39548_m = nothing
                                                                            t39549_md = false
                                                                            if !t39549_md
                                                                                l39540_tyin_ = nothing
                                                                                if ((t39547_scrut) isa Some)
                                                                                    l39540_tyin_ = getfield((t39547_scrut), :value)
                                                                                    t39548_m = PCons((t39514_a, l39540_tyin_), t39515_a)
                                                                                    t39549_md = true
                                                                                end
                                                                            end
                                                                            if !t39549_md
                                                                                if ((t39547_scrut) === nothing)
                                                                                    t39548_m = t39515_a
                                                                                    t39549_md = true
                                                                                end
                                                                            end
                                                                            if !t39549_md
                                                                                throw(Match_failure("smt.ml", 1148, 18))
                                                                            end
                                                                            t39542_ifr = t39548_m
                                                                        else
                                                                            t39550_ifr = nothing
                                                                            if (ml_eq(l39531_ty_, t39508_a))
                                                                                t39550_ifr = PCons((t39514_a, t39509_a), t39515_a)
                                                                            else
                                                                                t39550_ifr = t39515_a
                                                                            end
                                                                            t39542_ifr = t39550_ifr
                                                                        end
                                                                        t39521_m = t39542_ifr
                                                                        t39522_md = true
                                                                    end
                                                                end
                                                                if !t39522_md
                                                                    t39521_m = t39515_a
                                                                    t39522_md = true
                                                                end
                                                                if !t39522_md
                                                                    throw(Match_failure("smt.ml", 1143, 12))
                                                                end
                                                                t39519_ifr = t39521_m
                                                            end
    return t39519_ifr
end
end
end, getfield((t39483_a), :f3), NIL)
                                                t39512_md = true
                                            end
                                        end
                                        if !t39512_md
                                            t39511_m = NIL
                                            t39512_md = true
                                        end
                                        if !t39512_md
                                            throw(Match_failure("smt.ml", 1139, 6))
                                        end
    return t39511_m
end
end
                                l39564_bodies = (t39552_a) -> begin
    @nospecialize t39552_a
                                    t39553_bl = t39488_a
                                    t39554_br = false
                                    if t39553_bl
                                        t39554_br = t764_g(t39552_a, getfield((t39490_a), :f4))
                                    end
                                    t39555_ifr = nothing
                                    if (t39554_br)
                                        t39555_ifr = ml_hashtbl_fold((t39556_a) -> begin
    @nospecialize t39556_a
                                            return (t39557_a) -> begin
    @nospecialize t39557_a
                                                return (t39558_a) -> begin
    @nospecialize t39558_a
                                                    t39559_ar = ml_deref(t39557_a)
                                                    t39562_tp = t640_g((t39560_a) -> begin
    @nospecialize t39560_a
                                                        t39561_ar = ml_array_get(getfield((t39483_a), :f11), t39560_a)
    return ml_eq(t39561_ar, 0)
end, t39559_ar)
                                                    t39563_c = (t39556_a, t39562_tp)
    return PCons(t39563_c, t39558_a)
end
end
end, getfield((t39483_a), :f15), NIL)
                                    else
                                        t39555_ifr = NIL
                                    end
    return t39555_ifr
end
                                l39608_all_of = (t39565_a) -> begin
    @nospecialize t39565_a
                                    l39566_ty = type_of(t39565_a)
                                    t39567_ifr = nothing
                                    if (ml_eq(l39566_ty, bool_ty))
                                        t39568_c = t37937_g(t39483_a, l39481_f)
                                        t39569_c = PCons(t39568_c, NIL)
                                        t39570_c = t37937_g(t39483_a, l39480_t)
                                        t39567_ifr = PCons(t39570_c, t39569_c)
                                    else
                                        t39571_tryr = nothing
                                        try
                                            t39573_ar = ml_hashtbl_find(getfield((t39483_a), :f13), l39566_ty)
                                            t39571_tryr = ml_deref(t39573_ar)
                                        catch t39574_exn
                                            if !(t39574_exn isa MLException); rethrow(); end
                                            t39572_tryd = false
                                            if !t39572_tryd
                                                if ((t39574_exn) isa Not_found)
                                                    t39571_tryr = NIL
                                                    t39572_tryd = true
                                                end
                                            end
                                            if !t39572_tryd; rethrow(); end
                                        end
                                        l39575_l = t39571_tryr
                                        t39576_tryr = nothing
                                        try
                                            t39578_ar = ((l39564_bodies))(t39565_a)
                                            t39576_tryr = t816_g(l39566_ty, t39578_ar)
                                        catch t39579_exn
                                            if !(t39579_exn isa MLException); rethrow(); end
                                            t39577_tryd = false
                                            if !t39577_tryd
                                                if ((t39579_exn) isa HolError)
                                                    t39576_tryr = NIL
                                                    t39577_tryd = true
                                                end
                                            end
                                            if !t39577_tryd; rethrow(); end
                                        end
                                        t39580_ar = t39576_tryr
                                        t39581_bl = ((l39497_fixed))(t39565_a)
                                        t39582_br = true
                                        if !(t39581_bl)
                                            t39582_br = t39488_a
                                        end
                                        t39583_ifr = nothing
                                        if (t39582_br)
                                            t39584_ar = (((l39551_operators))(l39566_ty))(NIL)
                                            t39583_ifr = (((t339_g))(ml_fst))(t39584_ar)
                                        else
                                            t39583_ifr = NIL
                                        end
                                        t39585_ar = t39583_ifr
                                        l39586_ops = ml_append_list(t39585_ar, t39580_ar)
                                        t39587_bl = ml_eq(l39575_l, NIL)
                                        t39588_br = false
                                        if t39587_bl
                                            t39589_bl = ml_eq(l39586_ops, NIL)
                                            t39590_br = false
                                            if t39589_bl
                                                t39591_bl = ((l39497_fixed))(t39565_a)
                                                t39592_br = true
                                                if !(t39591_bl)
                                                    t39592_br = t39488_a
                                                end
                                                t39590_br = t39592_br
                                            end
                                            t39588_br = t39590_br
                                        end
                                        t39593_ifr = nothing
                                        if (t39588_br)
                                            t39594_ar = t37896_g(t39483_a, l39566_ty)
                                            t39595_c = t37937_g(t39483_a, t39594_ar)
                                            t39593_ifr = PCons(t39595_c, NIL)
                                        else
                                            t39596_ifr = nothing
                                            if (((l39497_fixed))(t39565_a))
                                                t39596_ifr = ml_append_list(l39575_l, l39586_ops)
                                            else
                                                t39597_ifr = nothing
                                                if (t39488_a)
                                                    t39598_ar = t640_g(l39507_first, l39575_l)
                                                    l39599_l_ = ml_append_list(t39598_ar, l39586_ops)
                                                    t39600_ifr = nothing
                                                    if (ml_eq(l39599_l_, NIL))
                                                        t39601_ar = t37896_g(t39483_a, l39566_ty)
                                                        t39602_c = t37937_g(t39483_a, t39601_ar)
                                                        t39600_ifr = PCons(t39602_c, NIL)
                                                    else
                                                        t39600_ifr = l39599_l_
                                                    end
                                                    t39597_ifr = t39600_ifr
                                                else
                                                    t39597_ifr = t640_g((t39603_a) -> begin
    @nospecialize t39603_a
                                                        t39604_ar = ml_array_get(getfield((t39483_a), :f11), t39603_a)
                                                        t39605_bl = ml_lt(t39604_ar, getfield((t39483_a), :f34))
                                                        t39606_br = true
                                                        if !(t39605_bl)
                                                            setfield!(t39483_a, :f35, true)
                                                            t39607_disc = nothing
                                                            t39606_br = false
                                                        end
    return t39606_br
end, l39575_l)
                                                end
                                                t39596_ifr = t39597_ifr
                                            end
                                            t39593_ifr = t39596_ifr
                                        end
                                        t39567_ifr = t39593_ifr
                                    end
    return t39567_ifr
end
                                l39668_candidates = (t39609_a) -> begin
    @nospecialize t39609_a
                                    return (t39610_a) -> begin
    @nospecialize t39610_a
                                        t39611_ifr = nothing
                                        if (ml_not(getfield((t39490_a), :f5)))
                                            t39612_ar = ((l39608_all_of))(t39609_a)
                                            t39611_ifr = (((t339_g))((t39613_a) -> begin
    @nospecialize t39613_a
    return (t39613_a, t39610_a)
end))(t39612_ar)
                                        else
                                            l39614_ty = type_of(t39609_a)
                                            t39615_ar = ((l39564_bodies))(t39609_a)
                                            t39628_ar = (((t339_g))((t39616_a) -> begin
    @nospecialize t39616_a
                                                l39617_ty_ = getfield((t39616_a), 1)
                                                l39618_l = getfield((t39616_a), 2)
                                                t39619_tryr = nothing
                                                try
                                                    t39621_c = t1961_g(l39614_ty, l39617_ty_, t39610_a)
                                                    t39619_tryr = Some(t39621_c)
                                                catch t39622_exn
                                                    if !(t39622_exn isa MLException); rethrow(); end
                                                    t39620_tryd = false
                                                    if !t39620_tryd
                                                        if ((t39622_exn) isa HolError)
                                                            t39619_tryr = nothing
                                                            t39620_tryd = true
                                                        end
                                                    end
                                                    if !t39620_tryd; rethrow(); end
                                                end
                                                t39623_scrut = t39619_tryr
                                                t39624_m = nothing
                                                t39625_md = false
                                                if !t39625_md
                                                    l39626_tyin_ = nothing
                                                    if ((t39623_scrut) isa Some)
                                                        l39626_tyin_ = getfield((t39623_scrut), :value)
                                                        t39624_m = (((t339_g))((t39627_a) -> begin
    @nospecialize t39627_a
    return (t39627_a, l39626_tyin_)
end))(l39618_l)
                                                        t39625_md = true
                                                    end
                                                end
                                                if !t39625_md
                                                    if ((t39623_scrut) === nothing)
                                                        t39624_m = NIL
                                                        t39625_md = true
                                                    end
                                                end
                                                if !t39625_md
                                                    throw(Match_failure("smt.ml", 1193, 9))
                                                end
    return t39624_m
end))(t39615_ar)
                                            t39629_ar = t708_g(t39628_ar)
                                            t39630_ar = (((l39551_operators))(l39614_ty))(t39610_a)
                                            t39631_ar = ml_append_list(t39630_ar, t39629_ar)
                                            t39647_ar = ml_hashtbl_fold((t39632_a) -> begin
    @nospecialize t39632_a
                                                return (t39633_a) -> begin
    @nospecialize t39633_a
                                                    return (t39634_a) -> begin
    @nospecialize t39634_a
                                                        t39635_tryr = nothing
                                                        try
                                                            t39637_c = t1961_g(l39614_ty, t39632_a, t39610_a)
                                                            t39635_tryr = Some(t39637_c)
                                                        catch t39638_exn
                                                            if !(t39638_exn isa MLException); rethrow(); end
                                                            t39636_tryd = false
                                                            if !t39636_tryd
                                                                if ((t39638_exn) isa HolError)
                                                                    t39635_tryr = nothing
                                                                    t39636_tryd = true
                                                                end
                                                            end
                                                            if !t39636_tryd; rethrow(); end
                                                        end
                                                        t39639_scrut = t39635_tryr
                                                        t39640_m = nothing
                                                        t39641_md = false
                                                        if !t39641_md
                                                            l39642_tyin_ = nothing
                                                            if ((t39639_scrut) isa Some)
                                                                l39642_tyin_ = getfield((t39639_scrut), :value)
                                                                t39643_ar = ml_deref(t39633_a)
                                                                t39640_m = t450_g((t39644_a) -> begin
    @nospecialize t39644_a
                                                                    return (t39645_a) -> begin
    @nospecialize t39645_a
                                                                        t39646_ifr = nothing
                                                                        if (((l39507_first))(t39644_a))
                                                                            t39646_ifr = PCons((t39644_a, l39642_tyin_), t39645_a)
                                                                        else
                                                                            t39646_ifr = t39645_a
                                                                        end
    return t39646_ifr
end
end, t39643_ar, t39634_a)
                                                                t39641_md = true
                                                            end
                                                        end
                                                        if !t39641_md
                                                            if ((t39639_scrut) === nothing)
                                                                t39640_m = t39634_a
                                                                t39641_md = true
                                                            end
                                                        end
                                                        if !t39641_md
                                                            throw(Match_failure("smt.ml", 1187, 10))
                                                        end
    return t39640_m
end
end
end, getfield((t39483_a), :f13), NIL)
                                            t39654_ar = t889_g((t39648_a) -> begin
    @nospecialize t39648_a
                                                l39649_i = getfield((t39648_a), 1)
                                                return (t39650_a) -> begin
    @nospecialize t39650_a
                                                    l39651_j = getfield((t39650_a), 1)
                                                    t39652_ar = ml_array_get(getfield((t39483_a), :f11), l39651_j)
                                                    t39653_ar = ml_array_get(getfield((t39483_a), :f11), l39649_i)
    return ml_le(t39653_ar, t39652_ar)
end
end, t39647_ar)
                                            l39655_l = ml_append_list(t39654_ar, t39631_ar)
                                            t39656_bl = ml_neq(l39655_l, NIL)
                                            t39657_br = true
                                            if !(t39656_bl)
                                                t39658_ar = tyvars(l39614_ty)
                                                t39657_br = t620_g((t39659_a) -> begin
    @nospecialize t39659_a
                                                    t39662_ar = t620_g((t39660_a) -> begin
    @nospecialize t39660_a
                                                        l39661_tv_ = getfield((t39660_a), 2)
    return ml_eq(l39661_tv_, t39659_a)
end, t39610_a)
    return ml_not(t39662_ar)
end, t39658_ar)
                                            end
                                            t39663_ifr = nothing
                                            if (t39657_br)
                                                t39663_ifr = l39655_l
                                            else
                                                t39664_ar = type_subst(t39610_a, l39614_ty)
                                                t39665_ar = t37896_g(t39483_a, t39664_ar)
                                                t39666_tp = t37937_g(t39483_a, t39665_ar)
                                                t39667_c = (t39666_tp, t39610_a)
                                                t39663_ifr = PCons(t39667_c, NIL)
                                            end
                                            t39611_ifr = t39663_ifr
                                        end
    return t39611_ifr
end
end
                                t39669_ifr = nothing
                                if (getfield((t39490_a), :f5))
                                    t39669_ifr = NIL
                                else
                                    t39669_ifr = t640_g(l39497_fixed, getfield((t39490_a), :f1))
                                end
                                l39670_fixedvs = t39669_ifr
                                t39671_tryr = nothing
                                try
                                    t39673_lv = ml_hashtbl_find(getfield((t39483_a), :f31), (t39489_a, t39488_a))
                                    l39674_fvs = getfield((t39673_lv), 1)
                                    l39675_plan = getfield((t39673_lv), 2)
                                    t39676_ifr = nothing
                                    if (ml_eq(l39674_fvs, l39670_fixedvs))
                                        t39676_ifr = l39675_plan
                                    else
                                        t39676_ifr = ml_raise(Not_found())
                                    end
                                    t39671_tryr = t39676_ifr
                                catch t39677_exn
                                    if !(t39677_exn isa MLException); rethrow(); end
                                    t39672_tryd = false
                                    if !t39672_tryd
                                        if ((t39677_exn) isa Not_found)
                                            t39678_ar = concl(getfield((t39490_a), :f2))
                                            t39679_ar = ((t36844_g))(t39678_ar)
                                            l39683_lits = (((t339_g))((t39680_a) -> begin
    @nospecialize t39680_a
                                                t39682_tp = t640_g((t39681_a) -> begin
    @nospecialize t39681_a
    return vfree_in(t39681_a, t39680_a)
end, getfield((t39490_a), :f1))
    return (t39680_a, t39682_tp)
end))(t39679_ar)
                                            l39688_negs = t669_g((t39684_a) -> begin
    @nospecialize t39684_a
                                                l39685_l = getfield((t39684_a), 1)
                                                l39686_vs = getfield((t39684_a), 2)
                                                t39687_ifr = nothing
                                                if (ml_eq(l39686_vs, NIL))
                                                    t39687_ifr = t266_g(nothing)
                                                else
                                                    t39687_ifr = t2161_g(l39685_l)
                                                end
    return t39687_ifr
end, l39683_lits)
                                            l39705_usable = (t39689_a) -> begin
    @nospecialize t39689_a
                                                t39690_bl = t764_g(t39689_a, getfield((t39490_a), :f3))
                                                t39691_br = false
                                                if t39690_bl
                                                    t39692_ar = ((t1829_g))(t39689_a)
                                                    t39693_scrut = ml_fst(t39692_ar)
                                                    t39694_m = nothing
                                                    t39695_md = false
                                                    if !t39695_md
                                                        l39696_c = nothing
                                                        if ((t39693_scrut) isa Constant)
                                                            l39696_c = getfield((t39693_scrut), :name)
                                                            t39697_bl = t764_g(l39696_c, l39482_logical)
                                                            t39698_br = true
                                                            if !(t39697_bl)
                                                                t39699_bl = ml_eq(l39696_c, "=")
                                                                t39700_br = true
                                                                if !(t39699_bl)
                                                                    t39701_bl = ml_not(getfield((t39490_a), :f6))
                                                                    t39702_br = false
                                                                    if t39701_bl
                                                                        t39703_ar = ml_deref(t38973_g)
                                                                        t39702_br = t764_g(l39696_c, t39703_ar)
                                                                    end
                                                                    t39700_br = t39702_br
                                                                end
                                                                t39698_br = t39700_br
                                                            end
                                                            t39704_ar = t39698_br
                                                            t39694_m = ml_not(t39704_ar)
                                                            t39695_md = true
                                                        end
                                                    end
                                                    if !t39695_md
                                                        t39694_m = true
                                                        t39695_md = true
                                                    end
                                                    if !t39695_md
                                                        throw(Match_failure("smt.ml", 1222, 8))
                                                    end
                                                    t39691_br = t39694_m
                                                end
    return t39691_br
end
                                            l39711_equation = (t39706_a) -> begin
    @nospecialize t39706_a
                                                t39707_bl = is_eq(t39706_a)
                                                t39708_br = false
                                                if t39707_bl
                                                    t39709_ar = rand(t39706_a)
                                                    t39710_ar = type_of(t39709_ar)
                                                    t39708_br = ml_neq(t39710_ar, bool_ty)
                                                end
    return t39708_br
end
                                            l39712_hyps = t640_g(l39705_usable, l39688_negs)
                                            l39713_eqs = t640_g(l39711_equation, l39688_negs)
                                            l39716_hfix = t640_g((t39714_a) -> begin
    @nospecialize t39714_a
    return t620_g((t39715_a) -> begin
    @nospecialize t39715_a
    return vfree_in(t39715_a, t39714_a)
end, l39670_fixedvs)
end, l39712_hyps)
                                            l39717_need = t796_g(getfield((t39490_a), :f1), l39670_fixedvs)
                                            t39718_ifr = nothing
                                            if (t39488_a)
                                                t39719_ifr = nothing
                                                if (ml_not(getfield((t39490_a), :f6)))
                                                    t39719_ifr = NIL
                                                else
                                                    t39720_ar = concl(getfield((t39490_a), :f2))
                                                    t39721_ar = t39461_g(t39720_ar)
                                                    t39736_ar = t669_g((t39722_a) -> begin
    @nospecialize t39722_a
                                                        l39726_negs = t669_g((t39723_a) -> begin
    @nospecialize t39723_a
                                                            t39725_ifr = nothing
                                                            if (t620_g((t39724_a) -> begin
    @nospecialize t39724_a
    return vfree_in(t39724_a, t39723_a)
end, getfield((t39490_a), :f1)))
                                                                t39725_ifr = t2161_g(t39723_a)
                                                            else
                                                                t39725_ifr = t266_g(nothing)
                                                            end
    return t39725_ifr
end, t39722_a)
                                                        l39734_hs = t640_g((t39727_a) -> begin
    @nospecialize t39727_a
                                                            t39728_bl = t764_g(t39727_a, l39712_hyps)
                                                            t39729_br = true
                                                            if !(t39728_bl)
                                                                t39730_bl = t764_g(t39727_a, l39713_eqs)
                                                                t39731_br = true
                                                                if !(t39730_bl)
                                                                    t39732_bl = ((l39705_usable))(t39727_a)
                                                                    t39733_br = true
                                                                    if !(t39732_bl)
                                                                        t39733_br = ((l39711_equation))(t39727_a)
                                                                    end
                                                                    t39731_br = t39733_br
                                                                end
                                                                t39729_br = t39731_br
                                                            end
    return t39729_br
end, l39726_negs)
                                                        t39735_ifr = nothing
                                                        if (ml_eq(l39734_hs, NIL))
                                                            t39735_ifr = t266_g(nothing)
                                                        else
                                                            t39735_ifr = l39734_hs
                                                        end
    return t39735_ifr
end, t39721_ar)
                                                    t39719_ifr = ml_append_list(t39736_ar, PCons(NIL, NIL))
                                                end
                                                t39718_ifr = t39719_ifr
                                            else
                                                t39737_bl = ml_eq(l39717_need, NIL)
                                                t39738_br = false
                                                if t39737_bl
                                                    t39738_br = ml_not(getfield((t39490_a), :f5))
                                                end
                                                t39739_ifr = nothing
                                                if (t39738_br)
                                                    t39739_ifr = PCons(NIL, NIL)
                                                else
                                                    t39740_ar = ml_not(getfield((t39490_a), :f6))
                                                    l39741_ts = ((((t38975_g))(t39740_ar))(getfield((t39490_a), :f3)))(l39717_need)
                                                    t39742_bl = ml_eq(l39741_ts, NIL)
                                                    t39743_br = false
                                                    if t39742_bl
                                                        t39743_br = ml_not(getfield((t39490_a), :f5))
                                                    end
                                                    t39744_ifr = nothing
                                                    if (t39743_br)
                                                        t39744_ifr = PCons(NIL, NIL)
                                                    else
                                                        t39744_ifr = l39741_ts
                                                    end
                                                    t39739_ifr = t39744_ifr
                                                end
                                                t39745_ar = t39739_ifr
                                                t39718_ifr = (((t339_g))((t39746_a) -> begin
    @nospecialize t39746_a
    return ml_append_list(l39716_hfix, t39746_a)
end))(t39745_ar)
                                            end
                                            l39747_triggers = t39718_ifr
                                            t39748_disc = ml_hashtbl_replace(getfield((t39483_a), :f31), (t39489_a, t39488_a), (l39670_fixedvs, (l39683_lits, l39716_hfix, l39747_triggers)))
                                            t39671_tryr = (l39683_lits, l39716_hfix, l39747_triggers)
                                            t39672_tryd = true
                                        end
                                    end
                                    if !t39672_tryd; rethrow(); end
                                end
                                t39749_lv = t39671_tryr
                                l39750_lits = getfield((t39749_lv), 1)
                                l39751_hfix = getfield((t39749_lv), 2)
                                l39752_triggers = getfield((t39749_lv), 3)
                                l39753_budget = ml_ref(1000)
                                t39754_lazy = ml_lazy(() -> begin
                                    t39755_ar = concl(getfield((t39490_a), :f2))
                                    return type_vars_in_term(t39755_ar)
                                end)
                                l39756_tyvs = t39754_lazy
                                l39819_finish = (t39757_a) -> begin
    @nospecialize t39757_a
                                    l39758_env = getfield((t39757_a), 1)
                                    l39759_tyin = getfield((t39757_a), 2)
                                    return (t39760_a) -> begin
    @nospecialize t39760_a
                                        t39764_ar = t640_g((t39761_a) -> begin
    @nospecialize t39761_a
                                            l39762_ty = getfield((t39761_a), 1)
                                            l39763_ty_ = getfield((t39761_a), 2)
    return ml_neq(l39762_ty, l39763_ty_)
end, l39759_tyin)
                                        l39765_tyin_ = t918_g(t39764_ar)
                                        t39770_tp = (((t339_g))((t39766_a) -> begin
    @nospecialize t39766_a
                                            t39767_tryr = nothing
                                            try
                                                t39767_tryr = t816_g(t39766_a, l39758_env)
                                            catch t39769_exn
                                                if !(t39769_exn isa MLException); rethrow(); end
                                                t39768_tryd = false
                                                if !t39768_tryd
                                                    if ((t39769_exn) isa HolError)
                                                        t39767_tryr = -1
                                                        t39768_tryd = true
                                                    end
                                                end
                                                if !t39768_tryd; rethrow(); end
                                            end
    return t39767_tryr
end))(getfield((t39490_a), :f1))
                                        l39771_key = (t39489_a, t39770_tp, l39765_tyin_)
                                        t39772_disc = ml_decr(l39753_budget)
                                        t39773_ar = ml_hashtbl_mem(getfield((t39483_a), :f30), l39771_key)
                                        t39774_ifr = nothing
                                        if (ml_not(t39773_ar))
                                            t39775_bl = ml_eq(l39765_tyin_, NIL)
                                            t39776_br = false
                                            if t39775_bl
                                                t39776_br = ml_not(getfield((t39490_a), :f5))
                                            end
                                            t39777_bl = t39776_br
                                            t39778_br = true
                                            if !(t39777_bl)
                                                t39779_bl = getfield((t39490_a), :f5)
                                                t39780_br = false
                                                if t39779_bl
                                                    t39781_ar = (((t339_g))(ml_snd))(l39759_tyin)
                                                    t39782_ar = ml_force(l39756_tyvs)
                                                    l39783_tvs = t796_g(t39782_ar, t39781_ar)
                                                    t39784_bl = ml_eq(l39783_tvs, NIL)
                                                    t39785_br = true
                                                    if !(t39784_bl)
                                                        t39789_ar = ml_hashtbl_fold((t39786_a) -> begin
    @nospecialize t39786_a
                                                            return (t39787_a) -> begin
    @nospecialize t39787_a
                                                                t39788_ar = tyvars(t39786_a)
    return ((t783_g))(t39788_ar)
end
end, getfield((t39483_a), :f13), NIL)
                                                        t39785_br = t803_g(l39783_tvs, t39789_ar)
                                                    end
                                                    t39780_br = t39785_br
                                                end
                                                t39778_br = t39780_br
                                            end
                                            t39790_ifr = nothing
                                            if (t39778_br)
                                                l39796_sub = (((t339_g))((t39791_a) -> begin
    @nospecialize t39791_a
                                                    l39792_v = getfield((t39791_a), 1)
                                                    l39793_i = getfield((t39791_a), 2)
                                                    t39794_tp = inst(l39765_tyin_, l39792_v)
                                                    t39795_tp = ml_array_get(getfield((t39483_a), :f7), l39793_i)
    return (t39795_tp, t39794_tp)
end))(l39758_env)
                                                t39797_ar = concl(getfield((t39490_a), :f2))
                                                t39798_ar = inst(l39765_tyin_, t39797_ar)
                                                t39799_ar = vsubst(l39796_sub, t39798_ar)
                                                t39800_ar = ((t39487_a))(t39799_ar)
                                                t39801_ifr = nothing
                                                if (ml_neq(t39800_ar, 1))
                                                    t39802_disc = ml_hashtbl_add(getfield((t39483_a), :f30), l39771_key, nothing)
                                                    l39803_th = (((t7437_g))((NIL, l39796_sub, l39765_tyin_)))(getfield((t39490_a), :f2))
                                                    t39804_ar = (((t339_g))(ml_fst))(l39796_sub)
                                                    t39805_ar = (((t301_g))(ml_not))(t39091_g)
                                                    l39806_tms = t640_g(t39805_ar, t39804_ar)
                                                    t39807_ifr = nothing
                                                    if (ml_eq(l39806_tms, NIL))
                                                        t39807_ifr = l39803_th
                                                    else
                                                        t39808_ar = ((t39181_g))(l39806_tms)
                                                        l39809_th_ = t6333_g(t39808_ar, l39803_th)
                                                        t39810_ar = concl(l39803_th)
                                                        t39811_ar = (((t2061_g))(t39084_g))(t39810_ar)
                                                        t39812_ar = concl(l39809_th_)
                                                        t39813_ar = (((t2061_g))(t39084_g))(t39812_ar)
                                                        t39814_ar = t796_g(t39813_ar, t39811_ar)
                                                        t39816_disc = ml_list_iter((t39815_a) -> begin
    @nospecialize t39815_a
    return ml_hashtbl_replace(getfield((t39483_a), :f16), t39815_a, nothing)
end, t39814_ar)
                                                        t39807_ifr = l39809_th_
                                                    end
                                                    t39817_ar = t39807_ifr
                                                    t39818_ar = t450_g(ml_curried(ml_max, 2), t39760_a, 0)
                                                    t39801_ifr = (((t39491_a))(t39818_ar))(t39817_ar)
                                                end
                                                t39790_ifr = t39801_ifr
                                            end
                                            t39774_ifr = t39790_ifr
                                        end
    return t39774_ifr
end
end
                                l39847_dead = (t39820_a) -> begin
    @nospecialize t39820_a
                                    l39821_env = getfield((t39820_a), 1)
                                    l39822_tyin = getfield((t39820_a), 2)
                                    l39826_tyin_ = t640_g((t39823_a) -> begin
    @nospecialize t39823_a
                                        l39824_ty = getfield((t39823_a), 1)
                                        l39825_ty_ = getfield((t39823_a), 2)
    return ml_neq(l39824_ty, l39825_ty_)
end, l39822_tyin)
                                    t39827_bl = ml_eq(l39826_tyin_, NIL)
                                    t39828_br = true
                                    if !(t39827_bl)
                                        t39828_br = getfield((t39490_a), :f5)
                                    end
                                    t39829_bl = t39828_br
                                    t39830_br = false
                                    if t39829_bl
                                        l39836_sub = (((t339_g))((t39831_a) -> begin
    @nospecialize t39831_a
                                            l39832_v = getfield((t39831_a), 1)
                                            l39833_i = getfield((t39831_a), 2)
                                            t39834_tp = inst(l39826_tyin_, l39832_v)
                                            t39835_tp = ml_array_get(getfield((t39483_a), :f7), l39833_i)
    return (t39835_tp, t39834_tp)
end))(l39821_env)
                                        t39830_br = t620_g((t39837_a) -> begin
    @nospecialize t39837_a
                                            l39838_l = getfield((t39837_a), 1)
                                            l39839_vs = getfield((t39837_a), 2)
                                            t39842_bl = t592_g((t39840_a) -> begin
    @nospecialize t39840_a
                                                t39841_ar = ((t816_g))(t39840_a)
    return t416_g(t39841_ar, l39821_env)
end, l39839_vs)
                                            t39843_br = false
                                            if t39842_bl
                                                t39844_ar = inst(l39826_tyin_, l39838_l)
                                                t39845_ar = vsubst(l39836_sub, t39844_ar)
                                                t39846_ar = ((t39487_a))(t39845_ar)
                                                t39843_br = ml_eq(t39846_ar, 1)
                                            end
    return t39843_br
end, l39750_lits)
                                    end
    return t39830_br
end
                                t39848_cell = MLRef(nothing)
                                t39848_cell[] = (t39849_a) -> begin
    @nospecialize t39849_a
                                    return (t39850_a) -> begin
    @nospecialize t39850_a
                                        l39853_e = t39850_a
                                        l39851_env = getfield((t39850_a), 1)
                                        l39852_tyin = getfield((t39850_a), 2)
                                        return (t39854_a) -> begin
    @nospecialize t39854_a
                                            t39855_scrut = t39849_a
                                            t39856_m = nothing
                                            t39857_md = false
                                            if !t39857_md
                                                if ((t39855_scrut) isa PNil)
                                                    t39856_m = (((l39819_finish))(l39853_e))(t39854_a)
                                                    t39857_md = true
                                                end
                                            end
                                            if !t39857_md
                                                l39859_v = nothing
                                                l39858_rest = nothing
                                                if ((t39855_scrut) isa PCons)
                                                    l39859_v = getfield((t39855_scrut), :head)
                                                    l39858_rest = getfield((t39855_scrut), :tail)
                                                    t39860_ar = (((l39668_candidates))(l39859_v))(l39852_tyin)
                                                    t39856_m = ml_list_iter((t39861_a) -> begin
    @nospecialize t39861_a
                                                        l39862_i = getfield((t39861_a), 1)
                                                        l39863_tyin_ = getfield((t39861_a), 2)
                                                        t39864_bl = ml_not(t39488_a)
                                                        t39865_br = true
                                                        if !(t39864_bl)
                                                            t39866_ar = ml_deref(l39753_budget)
                                                            t39865_br = ml_gt(t39866_ar, 0)
                                                        end
                                                        t39867_ifr = nothing
                                                        if (t39865_br)
                                                            l39868_e_ = (PCons((l39859_v, l39862_i), l39851_env), l39863_tyin_)
                                                            t39869_bl = ml_eq(l39858_rest, NIL)
                                                            t39870_br = false
                                                            if t39869_bl
                                                                t39870_br = ml_not(t39488_a)
                                                            end
                                                            t39871_bl = t39870_br
                                                            t39872_br = true
                                                            if !(t39871_bl)
                                                                t39873_ar = ((l39847_dead))(l39868_e_)
                                                                t39872_br = ml_not(t39873_ar)
                                                            end
                                                            t39874_ifr = nothing
                                                            if (t39872_br)
                                                                l39875_g = ml_array_get(getfield((t39483_a), :f11), l39862_i)
                                                                t39876_bl = ((l39497_fixed))(l39859_v)
                                                                t39877_br = false
                                                                if t39876_bl
                                                                    t39878_bl = ml_not(getfield((t39490_a), :f5))
                                                                    t39879_br = false
                                                                    if t39878_bl
                                                                        t39880_bl = t39488_a
                                                                        t39881_br = false
                                                                        if t39880_bl
                                                                            t39881_br = t764_g(l39859_v, getfield((t39490_a), :f4))
                                                                        end
                                                                        t39882_ar = t39881_br
                                                                        t39879_br = ml_not(t39882_ar)
                                                                    end
                                                                    t39877_br = t39879_br
                                                                end
                                                                t39883_ifr = nothing
                                                                if (t39877_br)
                                                                    t39883_ifr = l39875_g
                                                                else
                                                                    t39883_ifr = ml_iadd(l39875_g, 1)
                                                                end
                                                                t39884_c = t39883_ifr
                                                                t39885_ar = PCons(t39884_c, t39854_a)
                                                                t39874_ifr = ((((t39848_cell[]))(l39858_rest))(l39868_e_))(t39885_ar)
                                                            end
                                                            t39867_ifr = t39874_ifr
                                                        end
    return t39867_ifr
end, t39860_ar)
                                                    t39857_md = true
                                                end
                                            end
                                            if !t39857_md
                                                throw(Match_failure("smt.ml", 1298, 6))
                                            end
    return t39856_m
end
end
end
                                t39886_cell = MLRef(nothing)
                                t39887_cell = MLRef(nothing)
                                t39886_cell[] = (t39888_a) -> begin
    @nospecialize t39888_a
                                    return (t39889_a) -> begin
    @nospecialize t39889_a
                                        return (t39890_a) -> begin
    @nospecialize t39890_a
                                            l39893_e = t39890_a
                                            l39891_env = getfield((t39890_a), 1)
                                            l39892_tyin = getfield((t39890_a), 2)
                                            return (t39894_a) -> begin
    @nospecialize t39894_a
                                                t39895_scrut = t39888_a
                                                t39896_m = nothing
                                                t39897_md = false
                                                if !t39897_md
                                                    l39898_ty = nothing
                                                    if ((t39895_scrut) isa Variable)
                                                        l39898_ty = getfield((t39895_scrut), :ty)
                                                        if (t764_g(t39888_a, getfield((t39490_a), :f1)))
                                                            t39899_tryr = nothing
                                                            try
                                                                t39901_ar = ((l39485_find))(t39889_a)
                                                                t39902_ar = t816_g(t39888_a, l39891_env)
                                                                t39903_ar = ((l39485_find))(t39902_ar)
                                                                t39904_ifr = nothing
                                                                if (ml_eq(t39903_ar, t39901_ar))
                                                                    t39904_ifr = ((t39894_a))(l39893_e)
                                                                end
                                                                t39899_tryr = t39904_ifr
                                                            catch t39905_exn
                                                                if !(t39905_exn isa MLException); rethrow(); end
                                                                t39900_tryd = false
                                                                if !t39900_tryd
                                                                    if ((t39905_exn) isa HolError)
                                                                        t39906_tryr = nothing
                                                                        try
                                                                            t39908_ar = ml_array_get(getfield((t39483_a), :f7), t39889_a)
                                                                            t39909_ar = type_of(t39908_ar)
                                                                            t39910_c = t1961_g(l39898_ty, t39909_ar, l39892_tyin)
                                                                            t39906_tryr = Some(t39910_c)
                                                                        catch t39911_exn
                                                                            if !(t39911_exn isa MLException); rethrow(); end
                                                                            t39907_tryd = false
                                                                            if !t39907_tryd
                                                                                if ((t39911_exn) isa HolError)
                                                                                    t39906_tryr = nothing
                                                                                    t39907_tryd = true
                                                                                end
                                                                            end
                                                                            if !t39907_tryd; rethrow(); end
                                                                        end
                                                                        t39912_scrut = t39906_tryr
                                                                        t39913_m = nothing
                                                                        t39914_md = false
                                                                        if !t39914_md
                                                                            l39915_tyin_ = nothing
                                                                            if ((t39912_scrut) isa Some)
                                                                                l39915_tyin_ = getfield((t39912_scrut), :value)
                                                                                t39916_tryr = nothing
                                                                                try
                                                                                    t39918_ar = ((l39486_members))(t39889_a)
                                                                                    t39916_tryr = ml_list_find((t39919_a) -> begin
    @nospecialize t39919_a
                                                                                        l39920_tm = ml_array_get(getfield((t39483_a), :f7), t39919_a)
                                                                                        t39921_ar = t39084_g(l39920_tm)
    return ml_not(t39921_ar)
end, t39918_ar)
                                                                                catch t39922_exn
                                                                                    if !(t39922_exn isa MLException); rethrow(); end
                                                                                    t39917_tryd = false
                                                                                    if !t39917_tryd
                                                                                        if ((t39922_exn) isa Not_found)
                                                                                            t39916_tryr = t39889_a
                                                                                            t39917_tryd = true
                                                                                        end
                                                                                    end
                                                                                    if !t39917_tryd; rethrow(); end
                                                                                end
                                                                                l39923_i_ = t39916_tryr
                                                                                t39913_m = ((t39894_a))((PCons((t39888_a, l39923_i_), l39891_env), l39915_tyin_))
                                                                                t39914_md = true
                                                                            end
                                                                        end
                                                                        if !t39914_md
                                                                            if ((t39912_scrut) === nothing)
                                                                                t39913_m = nothing
                                                                                t39914_md = true
                                                                            end
                                                                        end
                                                                        if !t39914_md
                                                                            throw(Match_failure("smt.ml", 1321, 11))
                                                                        end
                                                                        t39899_tryr = t39913_m
                                                                        t39900_tryd = true
                                                                    end
                                                                end
                                                                if !t39900_tryd; rethrow(); end
                                                            end
                                                            t39896_m = t39899_tryr
                                                            t39897_md = true
                                                        end
                                                    end
                                                end
                                                if !t39897_md
                                                    l39924_pf = nothing
                                                    l39925_px = nothing
                                                    if ((t39895_scrut) isa Application)
                                                        l39924_pf = getfield((t39895_scrut), :fn)
                                                        l39925_px = getfield((t39895_scrut), :arg)
                                                        t39926_scrut = l39924_pf
                                                        t39927_m = nothing
                                                        t39928_md = false
                                                        if !t39928_md
                                                            if (((t39926_scrut) isa Constant) && (ml_equal((getfield((t39926_scrut), :name)), "NUMERAL")))
                                                                t39927_m = false
                                                                t39928_md = true
                                                            end
                                                        end
                                                        if !t39928_md
                                                            t39927_m = true
                                                            t39928_md = true
                                                        end
                                                        if !t39928_md
                                                            throw(Match_failure("smt.ml", 1332, 13))
                                                        end
                                                        if (t39927_m)
                                                            l39929_seen = ml_ref(NIL)
                                                            t39930_ar = ((l39486_members))(t39889_a)
                                                            t39896_m = ml_list_iter((t39931_a) -> begin
    @nospecialize t39931_a
                                                                l39932_j1 = ml_array_get(getfield((t39483_a), :f8), t39931_a)
                                                                t39933_ifr = nothing
                                                                if (ml_ge(l39932_j1, 0))
                                                                    t39934_ar = ml_array_get(getfield((t39483_a), :f9), t39931_a)
                                                                    t39935_tp = ((l39485_find))(t39934_ar)
                                                                    t39936_tp = ((l39485_find))(l39932_j1)
                                                                    l39937_key = (t39936_tp, t39935_tp)
                                                                    t39938_ar = ml_deref(l39929_seen)
                                                                    t39939_ar = t764_g(l39937_key, t39938_ar)
                                                                    t39940_ifr = nothing
                                                                    if (ml_not(t39939_ar))
                                                                        t39941_c = ml_deref(l39929_seen)
                                                                        t39942_ar = PCons(l39937_key, t39941_c)
                                                                        t39943_disc = ml_assign!(l39929_seen, t39942_ar)
                                                                        t39940_ifr = (((((t39887_cell[]))(t39888_a))(t39931_a))(l39893_e))(t39894_a)
                                                                    end
                                                                    t39933_ifr = t39940_ifr
                                                                end
    return t39933_ifr
end, t39930_ar)
                                                            t39897_md = true
                                                        end
                                                    end
                                                end
                                                if !t39897_md
                                                    l39944_c = nothing
                                                    l39945_ty = nothing
                                                    if ((t39895_scrut) isa Constant)
                                                        l39944_c = getfield((t39895_scrut), :name)
                                                        l39945_ty = getfield((t39895_scrut), :ty)
                                                        if (getfield((t39490_a), :f5))
                                                            t39946_ar = ((l39486_members))(t39889_a)
                                                            t39896_m = ml_list_iter((t39947_a) -> begin
    @nospecialize t39947_a
                                                                t39948_scrut = ml_array_get(getfield((t39483_a), :f7), t39947_a)
                                                                t39949_m = nothing
                                                                t39950_md = false
                                                                if !t39950_md
                                                                    l39951_c_ = nothing
                                                                    l39952_ty_ = nothing
                                                                    if ((t39948_scrut) isa Constant)
                                                                        l39951_c_ = getfield((t39948_scrut), :name)
                                                                        l39952_ty_ = getfield((t39948_scrut), :ty)
                                                                        if (ml_eq(l39951_c_, l39944_c))
                                                                            t39953_tryr = nothing
                                                                            try
                                                                                t39955_c = t1961_g(l39945_ty, l39952_ty_, l39892_tyin)
                                                                                t39953_tryr = Some(t39955_c)
                                                                            catch t39956_exn
                                                                                if !(t39956_exn isa MLException); rethrow(); end
                                                                                t39954_tryd = false
                                                                                if !t39954_tryd
                                                                                    if ((t39956_exn) isa HolError)
                                                                                        t39953_tryr = nothing
                                                                                        t39954_tryd = true
                                                                                    end
                                                                                end
                                                                                if !t39954_tryd; rethrow(); end
                                                                            end
                                                                            t39957_scrut = t39953_tryr
                                                                            t39958_m = nothing
                                                                            t39959_md = false
                                                                            if !t39959_md
                                                                                l39960_tyin_ = nothing
                                                                                if ((t39957_scrut) isa Some)
                                                                                    l39960_tyin_ = getfield((t39957_scrut), :value)
                                                                                    t39958_m = ((t39894_a))((l39891_env, l39960_tyin_))
                                                                                    t39959_md = true
                                                                                end
                                                                            end
                                                                            if !t39959_md
                                                                                if ((t39957_scrut) === nothing)
                                                                                    t39958_m = nothing
                                                                                    t39959_md = true
                                                                                end
                                                                            end
                                                                            if !t39959_md
                                                                                throw(Match_failure("smt.ml", 1344, 16))
                                                                            end
                                                                            t39949_m = t39958_m
                                                                            t39950_md = true
                                                                        end
                                                                    end
                                                                end
                                                                if !t39950_md
                                                                    t39949_m = nothing
                                                                    t39950_md = true
                                                                end
                                                                if !t39950_md
                                                                    throw(Match_failure("smt.ml", 1342, 12))
                                                                end
    return t39949_m
end, t39946_ar)
                                                            t39897_md = true
                                                        end
                                                    end
                                                end
                                                if !t39897_md
                                                    t39961_tryr = nothing
                                                    try
                                                        t39963_c = t38067_g(t39483_a, t39888_a)
                                                        t39961_tryr = Some(t39963_c)
                                                    catch t39964_exn
                                                        if !(t39964_exn isa MLException); rethrow(); end
                                                        t39962_tryd = false
                                                        if !t39962_tryd
                                                            if ((t39964_exn) isa Not_found)
                                                                t39961_tryr = nothing
                                                                t39962_tryd = true
                                                            end
                                                        end
                                                        if !t39962_tryd; rethrow(); end
                                                    end
                                                    t39965_scrut = t39961_tryr
                                                    t39966_m = nothing
                                                    t39967_md = false
                                                    if !t39967_md
                                                        l39968_j = nothing
                                                        if ((t39965_scrut) isa Some)
                                                            l39968_j = getfield((t39965_scrut), :value)
                                                            t39969_ar = ((l39485_find))(t39889_a)
                                                            t39970_ar = ((l39485_find))(l39968_j)
                                                            t39971_ifr = nothing
                                                            if (ml_eq(t39970_ar, t39969_ar))
                                                                t39971_ifr = ((t39894_a))(l39893_e)
                                                            end
                                                            t39966_m = t39971_ifr
                                                            t39967_md = true
                                                        end
                                                    end
                                                    if !t39967_md
                                                        if ((t39965_scrut) === nothing)
                                                            t39966_m = nothing
                                                            t39967_md = true
                                                        end
                                                    end
                                                    if !t39967_md
                                                        throw(Match_failure("smt.ml", 1350, 10))
                                                    end
                                                    t39896_m = t39966_m
                                                    t39897_md = true
                                                end
                                                if !t39897_md
                                                    throw(Match_failure("smt.ml", 1318, 6))
                                                end
    return t39896_m
end
end
end
end
                                t39887_cell[] = (t39972_a) -> begin
    @nospecialize t39972_a
                                    return (t39973_a) -> begin
    @nospecialize t39973_a
                                        return (t39974_a) -> begin
    @nospecialize t39974_a
                                            return (t39975_a) -> begin
    @nospecialize t39975_a
                                                l39976_j1 = ml_array_get(getfield((t39483_a), :f8), t39973_a)
                                                t39977_ifr = nothing
                                                if (ml_ge(l39976_j1, 0))
                                                    t39978_scrut = t39972_a
                                                    t39979_m = nothing
                                                    t39980_md = false
                                                    if !t39980_md
                                                        l39982_op = nothing
                                                        l39981_c = nothing
                                                        l39983_pa = nothing
                                                        l39984_pb = nothing
                                                        if (((t39978_scrut) isa Application) && (((getfield((t39978_scrut), :fn)) isa Application) && ((getfield((getfield((t39978_scrut), :fn)), :fn)) isa Constant)))
                                                            l39982_op = getfield((getfield((t39978_scrut), :fn)), :fn)
                                                            l39981_c = getfield((getfield((getfield((t39978_scrut), :fn)), :fn)), :name)
                                                            l39983_pa = getfield((getfield((t39978_scrut), :fn)), :arg)
                                                            l39984_pb = getfield((t39978_scrut), :arg)
                                                            t39985_ar = ml_deref(t38974_g)
                                                            t39986_bl = t764_g(l39981_c, t39985_ar)
                                                            t39987_br = false
                                                            if t39986_bl
                                                                t39988_ar = ml_array_get(getfield((t39483_a), :f8), l39976_j1)
                                                                t39987_br = ml_ge(t39988_ar, 0)
                                                            end
                                                            if (t39987_br)
                                                                l39989_x = ml_array_get(getfield((t39483_a), :f9), l39976_j1)
                                                                l39990_y = ml_array_get(getfield((t39483_a), :f9), t39973_a)
                                                                t39995_ar = ml_array_get(getfield((t39483_a), :f8), l39976_j1)
                                                                t39979_m = (((((t39886_cell[]))(l39982_op))(t39995_ar))(t39974_a))((t39991_a) -> begin
    @nospecialize t39991_a
                                                                    t39993_disc = (((((t39886_cell[]))(l39983_pa))(l39989_x))(t39991_a))((t39992_a) -> begin
    @nospecialize t39992_a
    return (((((t39886_cell[]))(l39984_pb))(l39990_y))(t39992_a))(t39975_a)
end)
    return (((((t39886_cell[]))(l39983_pa))(l39990_y))(t39991_a))((t39994_a) -> begin
    @nospecialize t39994_a
    return (((((t39886_cell[]))(l39984_pb))(l39989_x))(t39994_a))(t39975_a)
end)
end)
                                                                t39980_md = true
                                                            end
                                                        end
                                                    end
                                                    if !t39980_md
                                                        t39999_ar = rator(t39972_a)
                                                        t39979_m = (((((t39886_cell[]))(t39999_ar))(l39976_j1))(t39974_a))((t39996_a) -> begin
    @nospecialize t39996_a
                                                            t39997_ar = ml_array_get(getfield((t39483_a), :f9), t39973_a)
                                                            t39998_ar = rand(t39972_a)
    return (((((t39886_cell[]))(t39998_ar))(t39997_ar))(t39996_a))(t39975_a)
end)
                                                        t39980_md = true
                                                    end
                                                    if !t39980_md
                                                        throw(Match_failure("smt.ml", 1358, 8))
                                                    end
                                                    t39977_ifr = t39979_m
                                                end
    return t39977_ifr
end
end
end
end
                                t40000_cell = MLRef(nothing)
                                t40000_cell[] = (t40001_a) -> begin
    @nospecialize t40001_a
                                    return (t40002_a) -> begin
    @nospecialize t40002_a
                                        l40004_e = t40002_a
                                        l40003_env = getfield((t40002_a), 1)
                                        return (t40005_a) -> begin
    @nospecialize t40005_a
                                            t40006_bl = ml_neq(t40001_a, NIL)
                                            t40007_br = true
                                            if !(t40006_bl)
                                                t40008_bl = getfield((t39490_a), :f5)
                                                t40009_br = false
                                                if t40008_bl
                                                    t40009_br = ml_not(t39488_a)
                                                end
                                                t40007_br = t40009_br
                                            end
                                            t40010_ifr = nothing
                                            if (t40007_br)
                                                t40010_ifr = NIL
                                            else
                                                t40010_ifr = t640_g((t40011_a) -> begin
    @nospecialize t40011_a
                                                    t40012_ar = ((t816_g))(t40011_a)
                                                    t40013_ar = t416_g(t40012_ar, l40003_env)
    return ml_not(t40013_ar)
end, getfield((t39490_a), :f1))
                                            end
                                            l40014_vs = t40010_ifr
                                            t40015_bl = ml_eq(t40001_a, NIL)
                                            t40016_br = false
                                            if t40015_bl
                                                t40017_bl = ml_eq(l40014_vs, NIL)
                                                t40018_br = false
                                                if t40017_bl
                                                    t40018_br = ml_not(t39488_a)
                                                end
                                                t40016_br = t40018_br
                                            end
                                            t40019_ifr = nothing
                                            if (t40016_br)
                                                t40019_ifr = (((l39819_finish))(l40004_e))(t40005_a)
                                            else
                                                t40020_ifr = nothing
                                                if (((l39847_dead))(l40004_e))
                                                    t40020_ifr = nothing
                                                else
                                                    t40021_scrut = t40001_a
                                                    t40022_m = nothing
                                                    t40023_md = false
                                                    if !t40023_md
                                                        if ((t40021_scrut) isa PNil)
                                                            t40022_m = ((((t39848_cell[]))(l40014_vs))(l40004_e))(t40005_a)
                                                            t40023_md = true
                                                        end
                                                    end
                                                    if !t40023_md
                                                        l40025_p = nothing
                                                        l40024_rest = nothing
                                                        if ((t40021_scrut) isa PCons)
                                                            l40025_p = getfield((t40021_scrut), :head)
                                                            l40024_rest = getfield((t40021_scrut), :tail)
                                                            t40026_bl = t39488_a
                                                            t40027_br = false
                                                            if t40026_bl
                                                                t40027_br = is_eq(l40025_p)
                                                            end
                                                            if (t40027_br)
                                                                l40033_next = (t40028_a) -> begin
    @nospecialize t40028_a
                                                                    return (t40029_a) -> begin
    @nospecialize t40029_a
                                                                        t40030_ar = ml_array_get(getfield((t39483_a), :f11), t40028_a)
                                                                        t40031_c = ml_iadd(t40030_ar, 1)
                                                                        t40032_ar = PCons(t40031_c, t40005_a)
    return ((((t40000_cell[]))(l40024_rest))(t40029_a))(t40032_ar)
end
end
                                                                l40102_side = (t40034_a) -> begin
    @nospecialize t40034_a
                                                                    return (t40035_a) -> begin
    @nospecialize t40035_a
                                                                        l40037_avs = t640_g((t40036_a) -> begin
    @nospecialize t40036_a
    return vfree_in(t40036_a, t40034_a)
end, getfield((t39490_a), :f1))
                                                                        t40038_ifr = nothing
                                                                        if (ml_eq(l40037_avs, NIL))
                                                                            t40039_tryr = nothing
                                                                            try
                                                                                l40041_i = t38067_g(t39483_a, t40034_a)
                                                                                t40042_ar = ((l40033_next))(l40041_i)
                                                                                t40039_tryr = (((((t39886_cell[]))(t40035_a))(l40041_i))(l40004_e))(t40042_ar)
                                                                            catch t40043_exn
                                                                                if !(t40043_exn isa MLException); rethrow(); end
                                                                                t40040_tryd = false
                                                                                if !t40040_tryd
                                                                                    if ((t40043_exn) isa Not_found)
                                                                                        t40039_tryr = nothing
                                                                                        t40040_tryd = true
                                                                                    end
                                                                                end
                                                                                if !t40040_tryd; rethrow(); end
                                                                            end
                                                                            t40038_ifr = t40039_tryr
                                                                        else
                                                                            t40046_bl = t592_g((t40044_a) -> begin
    @nospecialize t40044_a
                                                                                t40045_ar = ((t816_g))(t40044_a)
    return t416_g(t40045_ar, l40003_env)
end, l40037_avs)
                                                                            t40047_br = false
                                                                            if t40046_bl
                                                                                t40048_bl = t764_g(t40035_a, getfield((t39490_a), :f1))
                                                                                t40049_br = false
                                                                                if t40048_bl
                                                                                    t40050_ar = ((t816_g))(t40035_a)
                                                                                    t40051_ar = t416_g(t40050_ar, l40003_env)
                                                                                    t40049_br = ml_not(t40051_ar)
                                                                                end
                                                                                t40047_br = t40049_br
                                                                            end
                                                                            t40052_ifr = nothing
                                                                            if (t40047_br)
                                                                                t40053_ar = ml_snd(l40004_e)
                                                                                l40057_tyin_ = t640_g((t40054_a) -> begin
    @nospecialize t40054_a
                                                                                    l40055_ty = getfield((t40054_a), 1)
                                                                                    l40056_ty_ = getfield((t40054_a), 2)
    return ml_neq(l40055_ty, l40056_ty_)
end, t40053_ar)
                                                                                l40063_sub = (((t339_g))((t40058_a) -> begin
    @nospecialize t40058_a
                                                                                    l40059_v = getfield((t40058_a), 1)
                                                                                    l40060_i = getfield((t40058_a), 2)
                                                                                    t40061_tp = inst(l40057_tyin_, l40059_v)
                                                                                    t40062_tp = ml_array_get(getfield((t39483_a), :f7), l40060_i)
    return (t40062_tp, t40061_tp)
end))(l40003_env)
                                                                                t40064_ar = inst(l40057_tyin_, t40034_a)
                                                                                l40065_tm = vsubst(l40063_sub, t40064_ar)
                                                                                l40066_g = getfield((t39483_a), :f17)
                                                                                setfield!(t39483_a, :f17, 1)
                                                                                t40067_disc = nothing
                                                                                l40068_i = t37937_g(t39483_a, l40065_tm)
                                                                                setfield!(t39483_a, :f17, l40066_g)
                                                                                t40069_disc = nothing
                                                                                t40070_ar = ((l40033_next))(l40068_i)
                                                                                t40052_ifr = (((((t39886_cell[]))(t40035_a))(l40068_i))(l40004_e))(t40070_ar)
                                                                            else
                                                                                t40071_ifr = nothing
                                                                                if (is_comb(t40034_a))
                                                                                    t40072_ar = ((t1829_g))(t40034_a)
                                                                                    t40073_scrut = ml_fst(t40072_ar)
                                                                                    t40074_m = nothing
                                                                                    t40075_md = false
                                                                                    if !t40075_md
                                                                                        l40077_h = nothing
                                                                                        l40076_name = nothing
                                                                                        l40076_name = nothing
                                                                                        if ((t40073_scrut) isa Constant)
                                                                                            l40077_h = t40073_scrut
                                                                                            l40076_name = getfield((t40073_scrut), :name)
                                                                                            t40078_ar = t764_g(l40077_h, getfield((t39490_a), :f1))
                                                                                            if (ml_not(t40078_ar))
                                                                                                t40079_tryr = nothing
                                                                                                try
                                                                                                    t40081_ar = ml_hashtbl_find(getfield((t39483_a), :f14), l40076_name)
                                                                                                    t40079_tryr = ml_deref(t40081_ar)
                                                                                                catch t40082_exn
                                                                                                    if !(t40082_exn isa MLException); rethrow(); end
                                                                                                    t40080_tryd = false
                                                                                                    if !t40080_tryd
                                                                                                        if ((t40082_exn) isa Not_found)
                                                                                                            t40079_tryr = NIL
                                                                                                            t40080_tryd = true
                                                                                                        end
                                                                                                    end
                                                                                                    if !t40080_tryd; rethrow(); end
                                                                                                end
                                                                                                t40083_ar = t40079_tryr
                                                                                                t40074_m = ml_list_iter((t40084_a) -> begin
    @nospecialize t40084_a
                                                                                                    t40085_ar = ml_deref(t37878_g)
                                                                                                    t40086_ar = ml_array_get(getfield((t39483_a), :f11), t40084_a)
                                                                                                    t40087_ifr = nothing
                                                                                                    if (ml_lt(t40086_ar, t40085_ar))
                                                                                                        t40087_ifr = (((((t39887_cell[]))(t40034_a))(t40084_a))(l40004_e))((t40088_a) -> begin
    @nospecialize t40088_a
                                                                                                            t40089_ar = ((l40033_next))(t40084_a)
    return (((((t39886_cell[]))(t40035_a))(t40084_a))(t40088_a))(t40089_ar)
end)
                                                                                                    end
    return t40087_ifr
end, t40083_ar)
                                                                                                t40075_md = true
                                                                                            end
                                                                                        elseif ((t40073_scrut) isa Variable)
                                                                                            l40077_h = t40073_scrut
                                                                                            l40076_name = getfield((t40073_scrut), :name)
                                                                                            t40090_ar = t764_g(l40077_h, getfield((t39490_a), :f1))
                                                                                            if (ml_not(t40090_ar))
                                                                                                t40091_tryr = nothing
                                                                                                try
                                                                                                    t40093_ar = ml_hashtbl_find(getfield((t39483_a), :f14), l40076_name)
                                                                                                    t40091_tryr = ml_deref(t40093_ar)
                                                                                                catch t40094_exn
                                                                                                    if !(t40094_exn isa MLException); rethrow(); end
                                                                                                    t40092_tryd = false
                                                                                                    if !t40092_tryd
                                                                                                        if ((t40094_exn) isa Not_found)
                                                                                                            t40091_tryr = NIL
                                                                                                            t40092_tryd = true
                                                                                                        end
                                                                                                    end
                                                                                                    if !t40092_tryd; rethrow(); end
                                                                                                end
                                                                                                t40095_ar = t40091_tryr
                                                                                                t40074_m = ml_list_iter((t40096_a) -> begin
    @nospecialize t40096_a
                                                                                                    t40097_ar = ml_deref(t37878_g)
                                                                                                    t40098_ar = ml_array_get(getfield((t39483_a), :f11), t40096_a)
                                                                                                    t40099_ifr = nothing
                                                                                                    if (ml_lt(t40098_ar, t40097_ar))
                                                                                                        t40099_ifr = (((((t39887_cell[]))(t40034_a))(t40096_a))(l40004_e))((t40100_a) -> begin
    @nospecialize t40100_a
                                                                                                            t40101_ar = ((l40033_next))(t40096_a)
    return (((((t39886_cell[]))(t40035_a))(t40096_a))(t40100_a))(t40101_ar)
end)
                                                                                                    end
    return t40099_ifr
end, t40095_ar)
                                                                                                t40075_md = true
                                                                                            end
                                                                                        end
                                                                                    end
                                                                                    if !t40075_md
                                                                                        t40074_m = nothing
                                                                                        t40075_md = true
                                                                                    end
                                                                                    if !t40075_md
                                                                                        throw(Match_failure("smt.ml", 1401, 14))
                                                                                    end
                                                                                    t40071_ifr = t40074_m
                                                                                end
                                                                                t40052_ifr = t40071_ifr
                                                                            end
                                                                            t40038_ifr = t40052_ifr
                                                                        end
    return t40038_ifr
end
end
                                                                t40103_ar = rand(l40025_p)
                                                                t40104_ar = ((t5817_g))(l40025_p)
                                                                t40105_disc = (((l40102_side))(t40104_ar))(t40103_ar)
                                                                t40106_ar = ((t5817_g))(l40025_p)
                                                                t40107_ar = rand(l40025_p)
                                                                t40022_m = (((l40102_side))(t40107_ar))(t40106_ar)
                                                                t40023_md = true
                                                            end
                                                        end
                                                    end
                                                    if !t40023_md
                                                        l40109_p = nothing
                                                        l40108_rest = nothing
                                                        if ((t40021_scrut) isa PCons)
                                                            l40109_p = getfield((t40021_scrut), :head)
                                                            l40108_rest = getfield((t40021_scrut), :tail)
                                                            t40110_ar = ((t1829_g))(l40109_p)
                                                            l40111_h = ml_fst(t40110_ar)
                                                            t40112_tryr = nothing
                                                            try
                                                                t40114_ar = t816_g(l40111_h, l40003_env)
                                                                t40115_ar = ml_array_get(getfield((t39483_a), :f7), t40114_ar)
                                                                t40116_ar = ((t1829_g))(t40115_ar)
                                                                t40112_tryr = ml_fst(t40116_ar)
                                                            catch t40117_exn
                                                                if !(t40117_exn isa MLException); rethrow(); end
                                                                t40113_tryd = false
                                                                if !t40113_tryd
                                                                    if ((t40117_exn) isa HolError)
                                                                        t40112_tryr = l40111_h
                                                                        t40113_tryd = true
                                                                    end
                                                                end
                                                                if !t40113_tryd; rethrow(); end
                                                            end
                                                            l40118_h_ = t40112_tryr
                                                            t40119_scrut = l40118_h_
                                                            t40120_m = nothing
                                                            t40121_md = false
                                                            if !t40121_md
                                                                l40122_s = nothing
                                                                l40122_s = nothing
                                                                if ((t40119_scrut) isa Constant)
                                                                    l40122_s = getfield((t40119_scrut), :name)
                                                                    t40120_m = l40122_s
                                                                    t40121_md = true
                                                                elseif ((t40119_scrut) isa Variable)
                                                                    l40122_s = getfield((t40119_scrut), :name)
                                                                    t40120_m = l40122_s
                                                                    t40121_md = true
                                                                end
                                                            end
                                                            if !t40121_md
                                                                t40120_m = ""
                                                                t40121_md = true
                                                            end
                                                            if !t40121_md
                                                                throw(Match_failure("smt.ml", 1413, 21))
                                                            end
                                                            l40123_name = t40120_m
                                                            l40124_fx = t764_g(l40109_p, l39751_hfix)
                                                            t40125_tryr = nothing
                                                            try
                                                                t40127_ar = ml_hashtbl_find(getfield((t39483_a), :f14), l40123_name)
                                                                t40125_tryr = ml_deref(t40127_ar)
                                                            catch t40128_exn
                                                                if !(t40128_exn isa MLException); rethrow(); end
                                                                t40126_tryd = false
                                                                if !t40126_tryd
                                                                    if ((t40128_exn) isa Not_found)
                                                                        t40125_tryr = NIL
                                                                        t40126_tryd = true
                                                                    end
                                                                end
                                                                if !t40126_tryd; rethrow(); end
                                                            end
                                                            t40129_ar = t40125_tryr
                                                            t40022_m = ml_list_iter((t40130_a) -> begin
    @nospecialize t40130_a
                                                                l40131_g = ml_array_get(getfield((t39483_a), :f11), t40130_a)
                                                                t40132_bl = ml_not(l40124_fx)
                                                                t40133_br = false
                                                                if t40132_bl
                                                                    t40134_bl = ml_not(t39488_a)
                                                                    t40135_br = false
                                                                    if t40134_bl
                                                                        t40135_br = ml_ge(l40131_g, getfield((t39483_a), :f34))
                                                                    end
                                                                    t40133_br = t40135_br
                                                                end
                                                                t40136_ifr = nothing
                                                                if (t40133_br)
                                                                    setfield!(t39483_a, :f35, true)
                                                                    t40136_ifr = nothing
                                                                else
                                                                    t40137_ar = ml_deref(t37878_g)
                                                                    t40138_ifr = nothing
                                                                    if (ml_lt(l40131_g, t40137_ar))
                                                                        t40138_ifr = (((((t39887_cell[]))(l40109_p))(t40130_a))(l40004_e))((t40139_a) -> begin
    @nospecialize t40139_a
                                                                            t40140_ifr = nothing
                                                                            if (l40124_fx)
                                                                                t40140_ifr = l40131_g
                                                                            else
                                                                                t40140_ifr = ml_iadd(l40131_g, 1)
                                                                            end
                                                                            t40141_c = t40140_ifr
                                                                            t40142_ar = PCons(t40141_c, t40005_a)
    return ((((t40000_cell[]))(l40108_rest))(t40139_a))(t40142_ar)
end)
                                                                    end
                                                                    t40136_ifr = t40138_ifr
                                                                end
    return t40136_ifr
end, t40129_ar)
                                                            t40023_md = true
                                                        end
                                                    end
                                                    if !t40023_md
                                                        throw(Match_failure("smt.ml", 1376, 6))
                                                    end
                                                    t40020_ifr = t40022_m
                                                end
                                                t40019_ifr = t40020_ifr
                                            end
    return t40019_ifr
end
end
end
                                l40146_vs = t640_g((t40143_a) -> begin
    @nospecialize t40143_a
                                    t40144_ar = ((ml_curried(vfree_in, 2)))(t40143_a)
                                    t40145_ar = t620_g(t40144_ar, l39751_hfix)
    return ml_not(t40145_ar)
end, l39670_fixedvs)
                                t40147_cell = MLRef(nothing)
                                t40147_cell[] = (t40148_a) -> begin
    @nospecialize t40148_a
                                    return (t40149_a) -> begin
    @nospecialize t40149_a
                                        l40152_e = t40149_a
                                        l40150_env = getfield((t40149_a), 1)
                                        l40151_tyin = getfield((t40149_a), 2)
                                        return (t40153_a) -> begin
    @nospecialize t40153_a
                                            t40154_scrut = t40148_a
                                            t40155_m = nothing
                                            t40156_md = false
                                            if !t40156_md
                                                if ((t40154_scrut) isa PNil)
                                                    t40155_m = ml_list_iter((t40157_a) -> begin
    @nospecialize t40157_a
    return ((((t40000_cell[]))(t40157_a))(l40152_e))(t40153_a)
end, l39752_triggers)
                                                    t40156_md = true
                                                end
                                            end
                                            if !t40156_md
                                                l40159_v = nothing
                                                l40158_rest = nothing
                                                if ((t40154_scrut) isa PCons)
                                                    l40159_v = getfield((t40154_scrut), :head)
                                                    l40158_rest = getfield((t40154_scrut), :tail)
                                                    t40160_ar = ((l39608_all_of))(l40159_v)
                                                    t40155_m = ml_list_iter((t40161_a) -> begin
    @nospecialize t40161_a
                                                        t40162_c = ml_array_get(getfield((t39483_a), :f11), t40161_a)
                                                        t40163_ar = PCons(t40162_c, t40153_a)
    return ((((t40147_cell[]))(l40158_rest))((PCons((l40159_v, t40161_a), l40150_env), l40151_tyin)))(t40163_ar)
end, t40160_ar)
                                                    t40156_md = true
                                                end
                                            end
                                            if !t40156_md
                                                throw(Match_failure("smt.ml", 1425, 6))
                                            end
    return t40155_m
end
end
end
                                t40164_bl = t39488_a
                                t40165_br = false
                                if t40164_bl
                                    t40165_br = getfield((t39490_a), :f5)
                                end
                                t40166_ifr = nothing
                                if (t40165_br)
                                    t40166_ifr = (((t39421_g))(t39483_a))(t39490_a)
                                else
                                    t40166_ifr = PCons(NIL, NIL)
                                end
                                l40167_tyseeds = t40166_ifr
                                t40168_ifr = nothing
                                if (ml_eq(l40167_tyseeds, PCons(NIL, NIL)))
                                    t40168_ifr = l40167_tyseeds
                                else
                                    t40168_ifr = ml_append_list(l40167_tyseeds, PCons(NIL, NIL))
                                end
                                t40169_ar = t40168_ifr
    return ml_list_iter((t40170_a) -> begin
    @nospecialize t40170_a
    return ((((t40147_cell[]))(l40146_vs))((NIL, t40170_a)))(NIL)
end, t40169_ar)
end
end
end
end
end
end
end
end
# source smt.ml:1444:1074919
const t40171_g = let
    l40172_logical = PCons("/\\", PCons("\\/", PCons("==>", PCons("~", PCons("!", PCons("?", PCons("?!", PCons("COND", PCons("=", NIL)))))))))
    (t40173_a) -> begin
    @nospecialize t40173_a
        return (t40174_a) -> begin
    @nospecialize t40174_a
            return (t40175_a) -> begin
    @nospecialize t40175_a
                return (t40176_a) -> begin
    @nospecialize t40176_a
                    l40199_atoms = (t40177_a) -> begin
    @nospecialize t40177_a
                        t40178_ar = concl(getfield((t40177_a), :f2))
                        t40179_ar = t39461_g(t40178_ar)
                        t40180_ar = t708_g(t40179_ar)
    return t669_g((t40181_a) -> begin
    @nospecialize t40181_a
                            t40182_ar = t2153_g(t40181_a)
                            l40183_pos = ml_not(t40182_ar)
                            t40184_ifr = nothing
                            if (l40183_pos)
                                t40184_ifr = t40181_a
                            else
                                t40184_ifr = t2161_g(t40181_a)
                            end
                            l40185_a = t40184_ifr
                            t40186_ar = t764_g(l40185_a, getfield((t40177_a), :f3))
                            t40187_ifr = nothing
                            if (ml_not(t40186_ar))
                                t40187_ifr = t266_g(nothing)
                            else
                                t40188_ar = ((t1829_g))(l40185_a)
                                t40189_scrut = ml_fst(t40188_ar)
                                t40190_m = nothing
                                t40191_md = false
                                if !t40191_md
                                    l40192_c = nothing
                                    if ((t40189_scrut) isa Constant)
                                        l40192_c = getfield((t40189_scrut), :name)
                                        t40193_bl = t764_g(l40192_c, l40172_logical)
                                        t40194_br = true
                                        if !(t40193_bl)
                                            t40195_ar = ml_deref(t38973_g)
                                            t40194_br = t764_g(l40192_c, t40195_ar)
                                        end
                                        t40196_ar = t40194_br
                                        if (ml_not(t40196_ar))
                                            t40190_m = (l40183_pos, l40185_a)
                                            t40191_md = true
                                        end
                                    end
                                end
                                if !t40191_md
                                    l40197_h = nothing
                                    if ((t40189_scrut) isa Variable)
                                        l40197_h = t40189_scrut
                                        t40198_ar = t764_g(l40197_h, getfield((t40177_a), :f1))
                                        if (ml_not(t40198_ar))
                                            t40190_m = (l40183_pos, l40185_a)
                                            t40191_md = true
                                        end
                                    end
                                end
                                if !t40191_md
                                    t40190_m = t266_g(nothing)
                                    t40191_md = true
                                end
                                if !t40191_md
                                    throw(Match_failure("smt.ml", 1452, 8))
                                end
                                t40187_ifr = t40190_m
                            end
    return t40187_ifr
end, t40180_ar)
end
                    l40217_equated = (t40200_a) -> begin
    @nospecialize t40200_a
                        t40201_ar = concl(getfield((t40200_a), :f2))
                        t40202_ar = t39461_g(t40201_ar)
                        t40203_ar = t708_g(t40202_ar)
    return t669_g((t40204_a) -> begin
    @nospecialize t40204_a
                            t40205_ar = t2161_g(t40204_a)
                            t40206_lv = dest_eq(t40205_ar)
                            l40207_x = getfield((t40206_lv), 1)
                            l40208_t = getfield((t40206_lv), 2)
                            t40209_bl = t764_g(l40207_x, getfield((t40200_a), :f1))
                            t40210_br = false
                            if t40209_bl
                                t40211_ar = vfree_in(l40207_x, l40208_t)
                                t40210_br = ml_not(t40211_ar)
                            end
                            t40212_ifr = nothing
                            if (t40210_br)
                                t40212_ifr = (l40207_x, l40208_t)
                            else
                                t40213_bl = t764_g(l40208_t, getfield((t40200_a), :f1))
                                t40214_br = false
                                if t40213_bl
                                    t40215_ar = vfree_in(l40208_t, l40207_x)
                                    t40214_br = ml_not(t40215_ar)
                                end
                                t40216_ifr = nothing
                                if (t40214_br)
                                    t40216_ifr = (l40208_t, l40207_x)
                                else
                                    t40216_ifr = t266_g(nothing)
                                end
                                t40212_ifr = t40216_ifr
                            end
    return t40212_ifr
end, t40203_ar)
end
                    l40218_arbs = ml_ref(NIL)
                    l40241_arb = (t40219_a) -> begin
    @nospecialize t40219_a
                        t40220_tryr = nothing
                        try
                            t40222_ar = ml_deref(l40218_arbs)
                            t40220_tryr = t816_g(t40219_a, t40222_ar)
                        catch t40223_exn
                            if !(t40223_exn isa MLException); rethrow(); end
                            t40221_tryd = false
                            if !t40221_tryd
                                if ((t40223_exn) isa HolError)
                                    t40224_tryr = nothing
                                    try
                                        t40226_ar = ml_hashtbl_find(getfield((t40173_a), :f13), t40219_a)
                                        t40224_tryr = ml_deref(t40226_ar)
                                    catch t40227_exn
                                        if !(t40227_exn isa MLException); rethrow(); end
                                        t40225_tryd = false
                                        if !t40225_tryd
                                            if ((t40227_exn) isa Not_found)
                                                t40224_tryr = NIL
                                                t40225_tryd = true
                                            end
                                        end
                                        if !t40225_tryd; rethrow(); end
                                    end
                                    t40228_ar = t40224_tryr
                                    l40231_l = t640_g((t40229_a) -> begin
    @nospecialize t40229_a
                                        t40230_ar = ml_array_get(getfield((t40173_a), :f11), t40229_a)
    return ml_eq(t40230_ar, 0)
end, t40228_ar)
                                    t40232_ifr = nothing
                                    if (ml_eq(l40231_l, NIL))
                                        l40233_v = t37896_g(t40173_a, t40219_a)
                                        t40234_ar = t37937_g(t40173_a, l40233_v)
                                        t40235_disc = ml_ignore(t40234_ar)
                                        t40232_ifr = l40233_v
                                    else
                                        t40236_ar = t350_g(l40231_l)
                                        t40232_ifr = ml_array_get(getfield((t40173_a), :f7), t40236_ar)
                                    end
                                    l40237_tm = t40232_ifr
                                    t40238_c = ml_deref(l40218_arbs)
                                    t40239_ar = PCons((t40219_a, l40237_tm), t40238_c)
                                    t40240_disc = ml_assign!(l40218_arbs, t40239_ar)
                                    t40220_tryr = l40237_tm
                                    t40221_tryd = true
                                end
                            end
                            if !t40221_tryd; rethrow(); end
                        end
    return t40220_tryr
end
                    l40247_tid = (t40242_a) -> begin
    @nospecialize t40242_a
                        l40243_g = getfield((t40173_a), :f17)
                        setfield!(t40173_a, :f17, 1)
                        t40244_disc = nothing
                        l40245_i = t37937_g(t40173_a, t40242_a)
                        setfield!(t40173_a, :f17, l40243_g)
                        t40246_disc = nothing
    return l40245_i
end
                    l40248_count = ml_ref(0)
                    l40279_instance = (t40249_a) -> begin
    @nospecialize t40249_a
                        l40250_owner = getfield((t40249_a), 1)
                        l40251_q = getfield((t40249_a), 2)
                        l40252_fix = getfield((t40249_a), 3)
                        return (t40253_a) -> begin
    @nospecialize t40253_a
                            return (t40254_a) -> begin
    @nospecialize t40254_a
                                return (t40255_a) -> begin
    @nospecialize t40255_a
                                    l40256_ids = (((t339_g))(l40247_tid))(t40255_a)
                                    t40257_tp = t918_g(t40253_a)
                                    l40258_key = (l40250_owner, l40256_ids, t40257_tp)
                                    t40259_ar = ml_hashtbl_mem(getfield((t40173_a), :f30), l40258_key)
                                    t40260_bl = ml_not(t40259_ar)
                                    t40261_br = false
                                    if t40260_bl
                                        t40262_ar = ml_deref(l40248_count)
                                        t40261_br = ml_lt(t40262_ar, 300)
                                    end
                                    t40263_ifr = nothing
                                    if (t40261_br)
                                        l40264_sub = t842_g(t40255_a, t40254_a)
                                        t40265_ar = concl(getfield((l40251_q), :f2))
                                        t40266_ar = inst(t40253_a, t40265_ar)
                                        t40267_ar = vsubst(l40264_sub, t40266_ar)
                                        t40268_ar = ((t40174_a))(t40267_ar)
                                        t40269_ifr = nothing
                                        if (ml_neq(t40268_ar, 1))
                                            t40270_disc = ml_hashtbl_add(getfield((t40173_a), :f30), l40258_key, nothing)
                                            t40271_disc = ml_incr(l40248_count)
                                            t40272_ar = (((t7437_g))((NIL, l40264_sub, t40253_a)))(getfield((l40251_q), :f2))
                                            t40273_ar = t6333_g(t39177_g, t40272_ar)
                                            t40277_ar = t450_g((t40274_a) -> begin
    @nospecialize t40274_a
                                                return (t40275_a) -> begin
    @nospecialize t40275_a
                                                    t40276_ar = ml_array_get(getfield((t40173_a), :f11), t40274_a)
    return ml_max(t40276_ar, t40275_a)
end
end, l40256_ids, 0)
                                            t40278_ar = ml_iadd(1, t40277_ar)
                                            t40269_ifr = ((((t40176_a))(l40252_fix))(t40278_ar))(t40273_ar)
                                        end
                                        t40263_ifr = t40269_ifr
                                    end
    return t40263_ifr
end
end
end
end
                    t40310_ar = (((t339_g))((t40280_a) -> begin
    @nospecialize t40280_a
                        l40282_c = t40280_a
                        l40281_q = getfield((t40280_a), 2)
                        l40283_ats = ((l40199_atoms))(l40281_q)
                        l40284_eqd = ((l40217_equated))(l40281_q)
                        t40285_ifr = nothing
                        if (getfield((l40281_q), :f5))
                            t40285_ifr = (((t39421_g))(t40173_a))(l40281_q)
                        else
                            t40285_ifr = PCons(NIL, NIL)
                        end
                        t40286_ar = t40285_ifr
    return t669_g((t40287_a) -> begin
    @nospecialize t40287_a
                            t40288_ar = (((t339_g))(ml_snd))(t40287_a)
                            t40289_ar = concl(getfield((l40281_q), :f2))
                            t40290_ar = type_vars_in_term(t40289_ar)
                            t40291_ar = t803_g(t40290_ar, t40288_ar)
                            t40292_ifr = nothing
                            if (ml_not(t40291_ar))
                                t40292_ifr = t266_g(nothing)
                            else
                                l40296_tyin_ = t640_g((t40293_a) -> begin
    @nospecialize t40293_a
                                    l40294_x = getfield((t40293_a), 1)
                                    l40295_y = getfield((t40293_a), 2)
    return ml_neq(l40294_x, l40295_y)
end, t40287_a)
                                t40302_tp = (((t339_g))((t40297_a) -> begin
    @nospecialize t40297_a
                                    l40298_x = getfield((t40297_a), 1)
                                    l40299_t = getfield((t40297_a), 2)
                                    t40300_tp = inst(l40296_tyin_, l40299_t)
                                    t40301_tp = inst(l40296_tyin_, l40298_x)
    return (t40301_tp, t40300_tp)
end))(l40284_eqd)
                                t40307_tp = (((t339_g))((t40303_a) -> begin
    @nospecialize t40303_a
                                    l40304_p = getfield((t40303_a), 1)
                                    l40305_a = getfield((t40303_a), 2)
                                    t40306_tp = inst(l40296_tyin_, l40305_a)
    return (l40304_p, t40306_tp)
end))(l40283_ats)
                                t40308_ar = ((ml_curried(inst, 2)))(l40296_tyin_)
                                t40309_tp = (((t339_g))(t40308_ar))(getfield((l40281_q), :f1))
                                t40292_ifr = (l40282_c, l40296_tyin_, t40309_tp, t40307_tp, t40302_tp)
                            end
    return t40292_ifr
end, t40286_ar)
end))(t40175_a)
                    l40311_cls = t708_g(t40310_ar)
    return ml_list_iter((t40312_a) -> begin
    @nospecialize t40312_a
                        l40313_c1 = getfield((t40312_a), 1)
                        l40314_ty1 = getfield((t40312_a), 2)
                        l40315_vs1 = getfield((t40312_a), 3)
                        l40316_as1 = getfield((t40312_a), 4)
                        l40317_eq1 = getfield((t40312_a), 5)
    return ml_list_iter((t40318_a) -> begin
    @nospecialize t40318_a
                            l40319_c2 = getfield((t40318_a), 1)
                            l40320_ty2 = getfield((t40318_a), 2)
                            l40321_vs2 = getfield((t40318_a), 3)
                            l40322_as2 = getfield((t40318_a), 4)
                            l40323_eq2 = getfield((t40318_a), 5)
    return ml_list_iter((t40324_a) -> begin
    @nospecialize t40324_a
                                l40325_p1 = getfield((t40324_a), 1)
                                l40326_a1 = getfield((t40324_a), 2)
                                t40327_ifr = nothing
                                if (l40325_p1)
                                    t40327_ifr = ml_list_iter((t40328_a) -> begin
    @nospecialize t40328_a
                                        l40329_p2 = getfield((t40328_a), 1)
                                        l40330_a2 = getfield((t40328_a), 2)
                                        t40331_bl = ml_not(l40329_p2)
                                        t40332_br = false
                                        if t40331_bl
                                            t40333_bl = ml_phys_eq(l40313_c1, l40319_c2)
                                            t40334_br = false
                                            if t40333_bl
                                                t40334_br = ml_eq(l40326_a1, l40330_a2)
                                            end
                                            t40335_ar = t40334_br
                                            t40332_br = ml_not(t40335_ar)
                                        end
                                        t40336_ifr = nothing
                                        if (t40332_br)
                                            t40337_tryr = nothing
                                            try
                                                t40339_ar = ((t37896_g))(t40173_a)
                                                t40340_ar = (((t301_g))(t40339_ar))(type_of)
                                                l40341_vs2_ = (((t339_g))(t40340_ar))(l40321_vs2)
                                                l40342_ren = t842_g(l40341_vs2_, l40321_vs2)
                                                t40343_ar = vsubst(l40342_ren, l40330_a2)
                                                t40344_ar = ml_append_list(l40315_vs1, l40341_vs2_)
                                                t40345_lv = ((((t7784_g))(t40344_ar))(l40326_a1))(t40343_ar)
                                                l40346_ins = getfield((t40345_lv), 2)
                                                t40352_ar = (((t339_g))((t40347_a) -> begin
    @nospecialize t40347_a
                                                    l40348_x = getfield((t40347_a), 1)
                                                    l40349_t = getfield((t40347_a), 2)
                                                    t40350_tp = vsubst(l40342_ren, l40349_t)
                                                    t40351_tp = vsubst(l40342_ren, l40348_x)
    return (t40351_tp, t40350_tp)
end))(l40323_eq2)
                                                l40353_eqd = ml_append_list(l40317_eq1, t40352_ar)
                                                t40354_cell = MLRef(nothing)
                                                t40354_cell[] = (t40355_a) -> begin
    @nospecialize t40355_a
                                                    return (t40356_a) -> begin
    @nospecialize t40356_a
                                                        l40357_tm_ = vsubst(l40346_ins, t40356_a)
                                                        t40358_ar = ml_append_list(l40315_vs1, l40341_vs2_)
                                                        t40359_ar = frees(l40357_tm_)
                                                        t40360_ar = t790_g(t40359_ar, t40358_ar)
                                                        t40370_ar = (((t339_g))((t40361_a) -> begin
    @nospecialize t40361_a
                                                            t40362_bl = ml_gt(t40355_a, 0)
                                                            t40363_br = false
                                                            if t40362_bl
                                                                t40364_ar = ((t816_g))(t40361_a)
                                                                t40363_br = t416_g(t40364_ar, l40353_eqd)
                                                            end
                                                            t40365_ifr = nothing
                                                            if (t40363_br)
                                                                t40366_ar = t816_g(t40361_a, l40353_eqd)
                                                                t40367_ar = ml_isub(t40355_a, 1)
                                                                t40365_ifr = (((t40354_cell[]))(t40367_ar))(t40366_ar)
                                                            else
                                                                t40368_ar = type_of(t40361_a)
                                                                t40365_ifr = ((l40241_arb))(t40368_ar)
                                                            end
                                                            t40369_tp = t40365_ifr
    return (t40369_tp, t40361_a)
end))(t40360_ar)
    return vsubst(t40370_ar, l40357_tm_)
end
end
                                                t40371_ar = ((t40354_cell[]))(3)
                                                t40372_ar = (((t339_g))(t40371_ar))(l40315_vs1)
                                                t40373_disc = (((((l40279_instance))(l40313_c1))(l40314_ty1))(l40315_vs1))(t40372_ar)
                                                t40374_ar = ((t40354_cell[]))(3)
                                                t40375_ar = (((t339_g))(t40374_ar))(l40341_vs2_)
                                                t40337_tryr = (((((l40279_instance))(l40319_c2))(l40320_ty2))(l40321_vs2))(t40375_ar)
                                            catch t40376_exn
                                                if !(t40376_exn isa MLException); rethrow(); end
                                                t40338_tryd = false
                                                if !t40338_tryd
                                                    if ((t40376_exn) isa HolError)
                                                        t40337_tryr = nothing
                                                        t40338_tryd = true
                                                    end
                                                end
                                                if !t40338_tryd; rethrow(); end
                                            end
                                            t40336_ifr = t40337_tryr
                                        end
    return t40336_ifr
end, l40322_as2)
                                end
    return t40327_ifr
end, l40316_as1)
end, l40311_cls)
end, l40311_cls)
end
end
end
end
end
# source smt.ml:1534:1079142
const t40377_g = let
    l40378_neg_tm = t5809_g("(~)")
    (t40379_a) -> begin
    @nospecialize t40379_a
        return (t40380_a) -> begin
    @nospecialize t40380_a
            return (t40381_a) -> begin
    @nospecialize t40381_a
                return (t40382_a) -> begin
    @nospecialize t40382_a
                    return (t40383_a) -> begin
    @nospecialize t40383_a
                        l40384_s = getfield((t40379_a), :f1)
                        l40385_results = ml_ref(NIL)
                        l40386_count = ml_ref(getfield((t40379_a), :f38))
                        l40397_add = (t40387_a) -> begin
    @nospecialize t40387_a
                            return (t40388_a) -> begin
    @nospecialize t40388_a
                                return (t40389_a) -> begin
    @nospecialize t40389_a
                                    t40390_disc = ml_incr(l40386_count)
                                    t40391_ar = ml_deref(l40386_count)
                                    t40392_ifr = nothing
                                    if (ml_gt(t40391_ar, getfield((t40379_a), :f2)))
                                        t40392_ifr = ml_failwith("too many instances")
                                    else
                                        t40393_c = ml_deref(l40385_results)
                                        t40394_tp = hyp(t40389_a)
                                        t40395_c = (t40388_a, t40394_tp, t40387_a, t40389_a)
                                        t40396_ar = PCons(t40395_c, t40393_c)
                                        t40392_ifr = ml_assign!(l40385_results, t40396_ar)
                                    end
    return t40392_ifr
end
end
end
                        l40398_active = ml_ref(NIL)
                        l40409_instances = (t40399_a) -> begin
    @nospecialize t40399_a
                            return (t40400_a) -> begin
    @nospecialize t40400_a
                                return (t40401_a) -> begin
    @nospecialize t40401_a
                                    t40402_bl = t40382_a
                                    t40403_br = false
                                    if t40402_bl
                                        t40403_br = getfield((t40400_a), :f6)
                                    end
                                    t40404_ifr = nothing
                                    if (t40403_br)
                                        t40405_c = ml_deref(l40398_active)
                                        t40406_ar = PCons((t40399_a, t40400_a, t40401_a), t40405_c)
                                        t40404_ifr = ml_assign!(l40398_active, t40406_ar)
                                    end
                                    t40407_disc = t40404_ifr
                                    t40408_ar = ((l40397_add))(t40401_a)
    return ((((((((t39479_g))(t40379_a))(t40380_a))(t40381_a))(t40382_a))(t40399_a))(t40400_a))(t40408_ar)
end
end
end
                        t40512_disc = ml_list_iter((t40410_a) -> begin
    @nospecialize t40410_a
                            l40411_v = getfield((t40410_a), 1)
                            l40412_b = getfield((t40410_a), 2)
                            l40413_tm = ml_array_get(getfield((l40384_s), :f2), l40411_v)
                            t40414_bl = ((t2144_g))(l40413_tm)
                            t40415_br = true
                            if !(t40414_bl)
                                t40415_br = ((t2147_g))(l40413_tm)
                            end
                            t40416_ifr = nothing
                            if (t40415_br)
                                t40417_ar = ((t2144_g))(l40413_tm)
                                t40418_ifr = nothing
                                if (ml_eq(t40417_ar, l40412_b))
                                    t40419_tryr = nothing
                                    try
                                        t40419_tryr = ml_hashtbl_find(getfield((t40379_a), :f28), l40411_v)
                                    catch t40421_exn
                                        if !(t40421_exn isa MLException); rethrow(); end
                                        t40420_tryd = false
                                        if !t40420_tryd
                                            if ((t40421_exn) isa Not_found)
                                                t40422_ifr = nothing
                                                if (l40412_b)
                                                    t40422_ifr = l40413_tm
                                                else
                                                    t40422_ifr = ((t7168_g))(l40413_tm)
                                                end
                                                t40423_ar = t40422_ifr
                                                t40424_ar = ((t37896_g))(t40379_a)
                                                t40425_lv = (((t38734_g))(t40424_ar))(t40423_ar)
                                                l40426_vs = getfield((t40425_lv), 1)
                                                l40427_th = getfield((t40425_lv), 2)
                                                t40428_ar = ((t37896_g))(t40379_a)
                                                t40429_ar = ((((t39217_g))(t40428_ar))(l40426_vs))(l40427_th)
                                                t40437_disc = ml_list_iter((t40430_a) -> begin
    @nospecialize t40430_a
                                                    t40431_c = ml_deref(l40385_results)
                                                    t40432_tp = hyp(t40430_a)
                                                    t40433_ar = t37937_g(t40379_a, l40413_tm)
                                                    t40434_tp = ml_array_get(getfield((t40379_a), :f11), t40433_ar)
                                                    t40435_c = (t40434_tp, t40432_tp, true, t40430_a)
                                                    t40436_ar = PCons(t40435_c, t40431_c)
    return ml_assign!(l40385_results, t40436_ar)
end, t40429_ar)
                                                l40438_th = t6333_g(t39177_g, l40427_th)
                                                l40439_q = t38957_g(false, l40438_th, l40426_vs)
                                                t40440_ar = ((t37896_g))(t40379_a)
                                                t40441_lv = ((((t38771_g))(t40440_ar))(l40426_vs))(l40438_th)
                                                l40442_rules = getfield((t40441_lv), 1)
                                                l40443_sks = getfield((t40441_lv), 2)
                                                t40447_disc = ml_list_iter((t40444_a) -> begin
    @nospecialize t40444_a
                                                    l40445_k = getfield((t40444_a), 1)
                                                    l40446_r = getfield((t40444_a), 2)
    return ml_hashtbl_add(getfield((t40379_a), :f33), l40445_k, l40446_r)
end, l40442_rules)
                                                t40448_sv = ml_append_list(l40443_sks, getfield((t40379_a), :f32))
                                                setfield!(t40379_a, :f32, t40448_sv)
                                                t40449_disc = nothing
                                                t40453_disc = ml_list_iter((t40450_a) -> begin
    @nospecialize t40450_a
                                                    l40451_f = getfield((t40450_a), 1)
                                                    t40452_ar = t37938_g(t40379_a, l40451_f)
    return ml_ignore(t40452_ar)
end, l40443_sks)
                                                t40454_ifr = nothing
                                                if (l40412_b)
                                                    t40454_ifr = 1
                                                else
                                                    t40454_ifr = -1
                                                end
                                                t40455_ar = t40454_ifr
                                                t40456_disc = t39375_g(t40379_a, NIL, t40455_ar, l40413_tm)
                                                t40457_disc = ml_hashtbl_add(getfield((t40379_a), :f28), l40411_v, l40439_q)
                                                t40419_tryr = l40439_q
                                                t40420_tryd = true
                                            end
                                        end
                                        if !t40420_tryd; rethrow(); end
                                    end
                                    l40458_q = t40419_tryr
                                    t40418_ifr = ((((l40409_instances))(l40411_v))(l40458_q))(true)
                                else
                                    t40459_ar = ml_hashtbl_mem(getfield((t40379_a), :f30), (l40411_v, NIL, NIL))
                                    t40460_ifr = nothing
                                    if (ml_not(t40459_ar))
                                        t40461_disc = ml_hashtbl_add(getfield((t40379_a), :f30), (l40411_v, NIL, NIL), nothing)
                                        t40462_tryr = nothing
                                        try
                                            t40464_ar = ml_hashtbl_find_all(getfield((t40379_a), :f33), "")
                                            t40465_ar = t38751_g(NIL, l40413_tm)
                                            t40466_ar = ml_hashtbl_find_all(getfield((t40379_a), :f33), t40465_ar)
                                            t40467_ar = ml_append_list(t40466_ar, t40464_ar)
                                            t40462_tryr = t695_g((t40468_a) -> begin
    @nospecialize t40468_a
                                                l40469_xs = getfield((t40468_a), 1)
                                                l40470_eq = getfield((t40468_a), 2)
                                                t40471_ar = concl(l40470_eq)
                                                l40472_pat = ((t5817_g))(t40471_ar)
                                                t40473_ar = frees(l40472_pat)
                                                t40474_ar = t796_g(t40473_ar, l40469_xs)
                                                t40475_lv = ((((t7544_g))(t40474_ar))(l40472_pat))(l40413_tm)
                                                l40477_i = t40475_lv
                                                l40476_tyin = getfield((t40475_lv), 3)
                                                t40481_ifr = nothing
                                                if (t620_g((t40478_a) -> begin
    @nospecialize t40478_a
                                                    l40479_ty = getfield((t40478_a), 1)
                                                    l40480_ty_ = getfield((t40478_a), 2)
    return ml_neq(l40479_ty, l40480_ty_)
end, l40476_tyin))
                                                    t40481_ifr = t266_g(nothing)
                                                else
                                                    l40482_eq_ = (((t7437_g))(l40477_i))(l40470_eq)
                                                    t40483_ifr = nothing
                                                    if (((t2147_g))(l40413_tm))
                                                        t40484_ar = ASSUME(l40413_tm)
                                                        t40485_tp = EQ_MP(l40482_eq_, t40484_ar)
                                                        t40483_ifr = (l40413_tm, true, t40485_tp)
                                                    else
                                                        l40486_g = ((t7168_g))(l40413_tm)
                                                        t40487_ar = ASSUME(l40486_g)
                                                        t40488_ar = (((t5853_g))(l40378_neg_tm))(l40482_eq_)
                                                        t40489_tp = EQ_MP(t40488_ar, t40487_ar)
                                                        t40483_ifr = (l40486_g, true, t40489_tp)
                                                    end
                                                    t40481_ifr = t40483_ifr
                                                end
    return t40481_ifr
end, t40467_ar)
                                        catch t40490_exn
                                            if !(t40490_exn isa MLException); rethrow(); end
                                            t40463_tryd = false
                                            if !t40463_tryd
                                                if ((t40490_exn) isa HolError)
                                                    t40491_ar = ((t37896_g))(t40379_a)
                                                    t40492_lv = (((t38679_g))(t40491_ar))(l40413_tm)
                                                    l40493_w = getfield((t40492_lv), 1)
                                                    l40494_g = getfield((getfield((t40492_lv), 2)), 1)
                                                    l40495_th = getfield((getfield((t40492_lv), 2)), 2)
                                                    setfield!(t40379_a, :f32, PCons(l40493_w, getfield((t40379_a), :f32)))
                                                    t40496_disc = nothing
                                                    t40497_ar = ml_fst(l40493_w)
                                                    t40498_ar = type_of(t40497_ar)
                                                    t40499_ifr = nothing
                                                    if (t416_g(t1772_g, t40498_ar))
                                                        t40500_ar = ml_fst(l40493_w)
                                                        t40501_ar = t37938_g(t40379_a, t40500_ar)
                                                        t40499_ifr = ml_ignore(t40501_ar)
                                                    end
                                                    t40502_disc = t40499_ifr
                                                    t40462_tryr = (l40494_g, false, l40495_th)
                                                    t40463_tryd = true
                                                end
                                            end
                                            if !t40463_tryd; rethrow(); end
                                        end
                                        t40503_lv = t40462_tryr
                                        l40504_g = getfield((t40503_lv), 1)
                                        l40505_fix = getfield((t40503_lv), 2)
                                        l40506_th = getfield((t40503_lv), 3)
                                        t40507_c = ml_deref(l40385_results)
                                        t40508_ar = t37937_g(t40379_a, l40413_tm)
                                        t40509_tp = ml_array_get(getfield((t40379_a), :f11), t40508_ar)
                                        t40510_c = (t40509_tp, PCons(l40504_g, NIL), l40505_fix, l40506_th)
                                        t40511_ar = PCons(t40510_c, t40507_c)
                                        t40460_ifr = ml_assign!(l40385_results, t40511_ar)
                                    end
                                    t40418_ifr = t40460_ifr
                                end
                                t40416_ifr = t40418_ifr
                            end
    return t40416_ifr
end, t40383_a)
                        l40513_n = ml_ref(0)
                        t40517_disc = ml_list_iter((t40514_a) -> begin
    @nospecialize t40514_a
                            t40515_disc = ml_decr(l40513_n)
                            t40516_ar = ml_deref(l40513_n)
    return ((((l40409_instances))(t40516_ar))(t40514_a))(false)
end, getfield((t40379_a), :f29))
                        t40518_bl = t40382_a
                        t40519_br = false
                        if t40518_bl
                            t40520_ar = ml_deref(l40385_results)
                            t40519_br = ml_eq(t40520_ar, NIL)
                        end
                        t40521_ifr = nothing
                        if (t40519_br)
                            t40522_ar = ml_deref(l40398_active)
                            t40523_ar = ((t374_g))(t40522_ar)
                            t40521_ifr = (((((t40171_g))(t40379_a))(t40381_a))(t40523_ar))(l40397_add)
                        end
                        t40524_disc = t40521_ifr
    return ml_deref(l40385_results)
end
end
end
end
end
end
# source smt.ml:1610:1082909
function t40525_g(t40526_a, t40527_a)
    @nospecialize t40526_a
    @nospecialize t40527_a
    t40528_cell = MLRef(nothing)
    t40528_cell[] = (t40529_a) -> begin
    @nospecialize t40529_a
        l40530_th_ = ((t6839_g))(t40529_a)
        t40531_ar = concl(l40530_th_)
        t40532_ifr = nothing
        if (((t2139_g))(t40531_ar))
            t40533_ar = ((t6609_g))(l40530_th_)
            t40534_ar = (((t339_g))(t40528_cell[]))(t40533_ar)
            t40532_ifr = t708_g(t40534_ar)
        else
            t40532_ifr = PCons(l40530_th_, NIL)
        end
    return t40532_ifr
end
    l40544_quant = (t40535_a) -> begin
    @nospecialize t40535_a
        l40536_th_ = t6921_g(t40535_a)
        t40537_ar = concl(l40536_th_)
        t40538_ar = ((t2146_g))(t40537_ar)
        t40539_ar = ml_fst(t40538_ar)
        t40540_ar = (((t301_g))(t40526_a))(type_of)
        l40541_vs = (((t339_g))(t40540_ar))(t40539_ar)
        t40542_ar = t6823_g(l40541_vs, l40536_th_)
        t40543_ar = t6333_g(t39177_g, t40542_ar)
    return t38957_g(true, t40543_ar, l40541_vs)
end
    t40545_ar = ((t40528_cell[]))(t40527_a)
    t40552_ar = (((t339_g))((t40546_a) -> begin
    @nospecialize t40546_a
        l40547_q = ((l40544_quant))(t40546_a)
        t40548_ar = ((((t39217_g))(t40526_a))(getfield((l40547_q), :f1)))(getfield((l40547_q), :f2))
        t40549_ar = (((t339_g))(l40544_quant))(t40548_ar)
        t40551_c = t640_g((t40550_a) -> begin
    @nospecialize t40550_a
    return ml_neq(getfield((t40550_a), :f1), NIL)
end, t40549_ar)
    return PCons(l40547_q, t40551_c)
end))(t40545_ar)
    return t708_g(t40552_ar)
end
function t40525_g(t40553_a)
    @nospecialize t40553_a
    return (t40554_a) -> begin
    @nospecialize t40554_a
        return t40525_g(t40553_a, t40554_a)
end
end
# source smt.ml:1630:1083829
const t40555_g = let
    ml_ref(NIL)
end
# source smt.ml:1632:1083872
const t40556_g = let
    ml_ref(1)
end
# source smt.ml:1634:1083903
function t40557_g(t40558_a)
    @nospecialize t40558_a
    return ml_list_iter((t40559_a) -> begin
    @nospecialize t40559_a
        t40560_c = concl(t40559_a)
        t40561_ar = PCons(t40560_c, NIL)
        t40562_ar = ((t1690_g))(t40561_ar)
        t40563_ar = ml_deref(t40556_g)
        t40564_ar = ml_max(t40563_ar, t40562_ar)
        l40565_next = ml_ref(t40564_ar)
        l40570_gv = (t40566_a) -> begin
    @nospecialize t40566_a
            l40567_n = ml_deref(l40565_next)
            t40568_ar = ml_iadd(l40567_n, 1)
            t40569_disc = ml_assign!(l40565_next, t40568_ar)
    return t1683_g((l40567_n, t40566_a))
end
        t40571_ar = t40525_g(l40570_gv, t40559_a)
        t40572_ar = ml_deref(t40555_g)
        t40573_ar = ml_append_list(t40572_ar, t40571_ar)
        t40574_disc = ml_assign!(t40555_g, t40573_ar)
        t40575_ar = ml_deref(l40565_next)
    return ml_assign!(t40556_g, t40575_ar)
end, t40558_a)
end
# source smt.ml:1653:1085069
const t40576_g = let
    ml_ref(NIL)
end
# source smt.ml:1665:1085798
const t40577_g = let
    ml_ref(NIL)
end
# source smt.ml:1667:1085847
function t40578_g(t40579_a, t40580_a, t40581_a)
    @nospecialize t40579_a
    @nospecialize t40580_a
    @nospecialize t40581_a
    t40582_ar = ml_deref(t37875_g)
    t40583_ifr = nothing
    if (ml_not(t40582_ar))
        t40583_ifr = ((t40580_a))(t40581_a)
    else
        l40584_t0 = ml_sys_time(nothing)
        l40600_finish = (t40585_a) -> begin
    @nospecialize t40585_a
            t40586_ar = ml_sys_time(nothing)
            l40587_t = ml_fsub(t40586_ar, l40584_t0)
            t40588_tryr = nothing
            try
                t40590_ar = ml_deref(t40577_g)
                t40588_tryr = t816_g(t40579_a, t40590_ar)
            catch t40591_exn
                if !(t40591_exn isa MLException); rethrow(); end
                t40589_tryd = false
                if !t40589_tryd
                    if ((t40591_exn) isa HolError)
                        t40588_tryr = 0.0
                        t40589_tryd = true
                    end
                end
                if !t40589_tryd; rethrow(); end
            end
            l40592_t_ = t40588_tryr
            t40593_ar = ml_deref(t40577_g)
            t40596_c = t640_g((t40594_a) -> begin
    @nospecialize t40594_a
                l40595_n = getfield((t40594_a), 1)
    return ml_neq(l40595_n, t40579_a)
end, t40593_ar)
            t40597_tp = ml_fadd(l40587_t, l40592_t_)
            t40598_c = (t40579_a, t40597_tp)
            t40599_ar = PCons(t40598_c, t40596_c)
    return ml_assign!(t40577_g, t40599_ar)
end
        t40601_tryr = nothing
        try
            l40603_y = ((t40580_a))(t40581_a)
            t40604_disc = ((l40600_finish))(nothing)
            t40601_tryr = l40603_y
        catch t40605_exn
            if !(t40605_exn isa MLException); rethrow(); end
            t40602_tryd = false
            if !t40602_tryd
                l40606_e = t40605_exn
                t40607_disc = ((l40600_finish))(nothing)
                t40601_tryr = ml_raise(l40606_e)
                t40602_tryd = true
            end
            if !t40602_tryd; rethrow(); end
        end
        t40583_ifr = t40601_tryr
    end
    return t40583_ifr
end
function t40578_g(t40608_a)
    @nospecialize t40608_a
    return (t40609_a) -> begin
    @nospecialize t40609_a
        return (t40610_a) -> begin
    @nospecialize t40610_a
        return t40578_g(t40608_a, t40609_a, t40610_a)
end
end
end
# source smt.ml:1677:1086213
function t40611_g(t40612_a, t40613_a)
    @nospecialize t40612_a
    @nospecialize t40613_a
    l40614_s = getfield((t40612_a), :f1)
    t40615_sv = ml_iadd(getfield((t40612_a), :f37), 1)
    setfield!(t40612_a, :f37, t40615_sv)
    t40616_disc = nothing
    l40617_vars = t40578_g("relevancy", t38195_g, t40612_a)
    l40621_atoms = t640_g((t40618_a) -> begin
    @nospecialize t40618_a
        l40619_v = getfield((t40618_a), 1)
        t40620_ar = ml_array_get(getfield((t40612_a), :f22), l40619_v)
    return ml_eq(t40620_ar, 0)
end, l40617_vars)
    l40627_lits = (((t339_g))((t40622_a) -> begin
    @nospecialize t40622_a
        l40623_v = getfield((t40622_a), 1)
        l40624_b = getfield((t40622_a), 2)
        t40625_ifr = nothing
        if (l40624_b)
            t40625_ifr = ml_array_get(getfield((l40614_s), :f2), l40623_v)
        else
            t40626_ar = ml_array_get(getfield((l40614_s), :f2), l40623_v)
            t40625_ifr = ((t7168_g))(t40626_ar)
        end
    return t40625_ifr
end))(l40621_atoms)
    t40628_ar = ((t38302_g))(t40612_a)
    t40629_lv = t40578_g("congruence", t40628_ar, l40617_vars)
    l40630_rep = getfield((t40629_lv), 1)
    l40631_prove_eq = getfield((t40629_lv), 2)
    l40632_contr = getfield((t40629_lv), 3)
    l40633_open_bools = getfield((t40629_lv), 4)
    l40634_cc = getfield((t40629_lv), 5)
    l40649_discharge = (t40635_a) -> begin
    @nospecialize t40635_a
        t40636_ar = hyp(t40635_a)
    return t450_g((t40637_a) -> begin
    @nospecialize t40637_a
            return (t40638_a) -> begin
    @nospecialize t40638_a
                t40639_bl = t764_g(t40637_a, l40627_lits)
                t40640_br = true
                if !(t40639_bl)
                    t40641_ar = is_eq(t40637_a)
                    t40640_br = ml_not(t40641_ar)
                end
                t40642_ifr = nothing
                if (t40640_br)
                    t40642_ifr = t40638_a
                else
                    t40643_tryr = nothing
                    try
                        t40645_ar = rand(t40637_a)
                        t40646_ar = ((t5817_g))(t40637_a)
                        t40647_ar = (((l40631_prove_eq))(t40646_ar))(t40645_ar)
                        t40643_tryr = t6468_g(t40647_ar, t40638_a)
                    catch t40648_exn
                        if !(t40648_exn isa MLException); rethrow(); end
                        t40644_tryd = false
                        if !t40644_tryd
                            if ((t40648_exn) isa HolError)
                                t40643_tryr = t40638_a
                                t40644_tryd = true
                            end
                        end
                        if !t40644_tryd; rethrow(); end
                    end
                    t40642_ifr = t40643_tryr
                end
    return t40642_ifr
end
end, t40636_ar, t40635_a)
end
    l40650_gaveup = ml_ref("")
    l40669_theory = (t40651_a) -> begin
    @nospecialize t40651_a
        l40652_name = getfield((t40651_a), 1)
        l40653_solver = getfield((t40651_a), 2)
        t40654_tryr = nothing
        try
            t40656_ar = ((l40653_solver))(l40630_rep)
            t40654_tryr = t40578_g(l40652_name, t40656_ar, l40627_lits)
        catch t40657_exn
            if !(t40657_exn isa MLException); rethrow(); end
            t40655_tryd = false
            if !t40655_tryd
                l40658_msg = nothing
                if ((t40657_exn) isa HolError)
                    l40658_msg = getfield((t40657_exn), :message)
                    t40659_ar = ml_string_concat(": ", l40658_msg)
                    t40660_ar = ml_string_concat(l40652_name, t40659_ar)
                    t40661_disc = ml_assign!(l40650_gaveup, t40660_ar)
                    t40654_tryr = NIL
                    t40655_tryd = true
                end
            end
            if !t40655_tryd; rethrow(); end
        end
        l40662_ths = t40654_tryr
        t40663_ar = (((t339_g))(l40649_discharge))(l40662_ths)
        t40664_ar = ((t38181_g))(t40612_a)
        l40665_ths = t640_g(t40664_ar, t40663_ar)
        t40666_ifr = nothing
        if (ml_eq(l40665_ths, NIL))
            t40666_ifr = t266_g(nothing)
        else
            t40666_ifr = (((t339_g))((t40667_a) -> begin
    @nospecialize t40667_a
                t40668_tp = hyp(t40667_a)
    return (0, t40668_tp, true, t40667_a)
end))(l40665_ths)
        end
    return t40666_ifr
end
    l40670_rel = ml_hashtbl_create(100)
    t40674_disc = ml_list_iter((t40671_a) -> begin
    @nospecialize t40671_a
        l40672_v = getfield((t40671_a), 1)
        l40673_b = getfield((t40671_a), 2)
    return ml_hashtbl_replace(l40670_rel, l40672_v, l40673_b)
end, l40617_vars)
    l40675_find = ml_fst(l40634_cc)
    t40676_cell = MLRef(nothing)
    t40677_cell = MLRef(nothing)
    t40676_cell[] = (t40678_a) -> begin
    @nospecialize t40678_a
        t40679_scrut = t40678_a
        t40680_m = nothing
        t40681_md = false
        if !t40681_md
            if (((t40679_scrut) isa Constant) && (ml_equal((getfield((t40679_scrut), :name)), "T")))
                t40680_m = 1
                t40681_md = true
            end
        end
        if !t40681_md
            if (((t40679_scrut) isa Constant) && (ml_equal((getfield((t40679_scrut), :name)), "F")))
                t40680_m = -1
                t40681_md = true
            end
        end
        if !t40681_md
            l40682_p = nothing
            if (((t40679_scrut) isa Application) && (((getfield((t40679_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t40679_scrut), :fn)), :name)), "~"))))
                l40682_p = getfield((t40679_scrut), :arg)
                t40683_ar = ((t40676_cell[]))(l40682_p)
                t40680_m = ml_ineg(t40683_ar)
                t40681_md = true
            end
        end
        if !t40681_md
            l40684_p = nothing
            l40685_q = nothing
            if (((t40679_scrut) isa Application) && (((getfield((t40679_scrut), :fn)) isa Application) && (((getfield((getfield((t40679_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t40679_scrut), :fn)), :fn)), :name)), "/\\")))))
                l40684_p = getfield((getfield((t40679_scrut), :fn)), :arg)
                l40685_q = getfield((t40679_scrut), :arg)
                t40686_ar = ((t40676_cell[]))(l40685_q)
                t40687_ar = ((t40676_cell[]))(l40684_p)
                t40680_m = ml_min(t40687_ar, t40686_ar)
                t40681_md = true
            end
        end
        if !t40681_md
            l40688_p = nothing
            l40689_q = nothing
            if (((t40679_scrut) isa Application) && (((getfield((t40679_scrut), :fn)) isa Application) && (((getfield((getfield((t40679_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t40679_scrut), :fn)), :fn)), :name)), "\\/")))))
                l40688_p = getfield((getfield((t40679_scrut), :fn)), :arg)
                l40689_q = getfield((t40679_scrut), :arg)
                t40690_ar = ((t40676_cell[]))(l40689_q)
                t40691_ar = ((t40676_cell[]))(l40688_p)
                t40680_m = ml_max(t40691_ar, t40690_ar)
                t40681_md = true
            end
        end
        if !t40681_md
            l40692_p = nothing
            l40693_q = nothing
            if (((t40679_scrut) isa Application) && (((getfield((t40679_scrut), :fn)) isa Application) && (((getfield((getfield((t40679_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t40679_scrut), :fn)), :fn)), :name)), "==>")))))
                l40692_p = getfield((getfield((t40679_scrut), :fn)), :arg)
                l40693_q = getfield((t40679_scrut), :arg)
                t40694_ar = ((t40676_cell[]))(l40693_q)
                t40695_ar = ((t40676_cell[]))(l40692_p)
                t40696_ar = ml_ineg(t40695_ar)
                t40680_m = ml_max(t40696_ar, t40694_ar)
                t40681_md = true
            end
        end
        if !t40681_md
            l40697_p = nothing
            l40698_q = nothing
            if (((t40679_scrut) isa Application) && (((getfield((t40679_scrut), :fn)) isa Application) && (((getfield((getfield((t40679_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t40679_scrut), :fn)), :fn)), :name)), "=")))))
                l40697_p = getfield((getfield((t40679_scrut), :fn)), :arg)
                l40698_q = getfield((t40679_scrut), :arg)
                t40699_ar = type_of(l40697_p)
                if (ml_eq(t40699_ar, bool_ty))
                    l40700_a = ((t40676_cell[]))(l40697_p)
                    l40701_b = ((t40676_cell[]))(l40698_q)
                    t40702_bl = ml_eq(l40700_a, 0)
                    t40703_br = true
                    if !(t40702_bl)
                        t40703_br = ml_eq(l40701_b, 0)
                    end
                    t40704_ifr = nothing
                    if (t40703_br)
                        t40704_ifr = ((t40677_cell[]))(t40678_a)
                    else
                        t40705_ifr = nothing
                        if (ml_eq(l40700_a, l40701_b))
                            t40705_ifr = 1
                        else
                            t40705_ifr = -1
                        end
                        t40704_ifr = t40705_ifr
                    end
                    t40680_m = t40704_ifr
                    t40681_md = true
                end
            end
        end
        if !t40681_md
            t40680_m = ((t40677_cell[]))(t40678_a)
            t40681_md = true
        end
        if !t40681_md
            throw(Match_failure("smt.ml", 1703, 4))
        end
    return t40680_m
end
    t40677_cell[] = (t40706_a) -> begin
    @nospecialize t40706_a
        t40707_tryr = nothing
        try
            t40709_ar = t38089_g(t40612_a, t40706_a)
            t40710_ar = ml_ilsr(t40709_ar, 1)
            t40707_tryr = ml_hashtbl_find_opt(l40670_rel, t40710_ar)
        catch t40711_exn
            if !(t40711_exn isa MLException); rethrow(); end
            t40708_tryd = false
            if !t40708_tryd
                if ((t40711_exn) isa Not_found)
                    t40707_tryr = nothing
                    t40708_tryd = true
                end
            end
            if !t40708_tryd; rethrow(); end
        end
        t40712_scrut = t40707_tryr
        t40713_m = nothing
        t40714_md = false
        if !t40714_md
            l40715_b = nothing
            if ((t40712_scrut) isa Some)
                l40715_b = getfield((t40712_scrut), :value)
                t40716_ar = t38089_g(t40612_a, t40706_a)
                t40717_ar = ml_iland(t40716_ar, 1)
                t40718_ar = ml_eq(t40717_ar, 0)
                t40719_ifr = nothing
                if (ml_eq(l40715_b, t40718_ar))
                    t40719_ifr = 1
                else
                    t40719_ifr = -1
                end
                t40713_m = t40719_ifr
                t40714_md = true
            end
        end
        if !t40714_md
            if ((t40712_scrut) === nothing)
                t40720_scrut = t40706_a
                t40721_m = nothing
                t40722_md = false
                if !t40722_md
                    l40723_l = nothing
                    l40724_r = nothing
                    if (((t40720_scrut) isa Application) && (((getfield((t40720_scrut), :fn)) isa Application) && (((getfield((getfield((t40720_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t40720_scrut), :fn)), :fn)), :name)), "=")))))
                        l40723_l = getfield((getfield((t40720_scrut), :fn)), :arg)
                        l40724_r = getfield((t40720_scrut), :arg)
                        t40725_tryr = nothing
                        try
                            t40727_ar = t38067_g(t40612_a, l40724_r)
                            t40728_ar = ((l40675_find))(t40727_ar)
                            t40729_ar = t38067_g(t40612_a, l40723_l)
                            t40730_ar = ((l40675_find))(t40729_ar)
                            t40731_ifr = nothing
                            if (ml_eq(t40730_ar, t40728_ar))
                                t40731_ifr = 1
                            else
                                t40731_ifr = 0
                            end
                            t40725_tryr = t40731_ifr
                        catch t40732_exn
                            if !(t40732_exn isa MLException); rethrow(); end
                            t40726_tryd = false
                            if !t40726_tryd
                                if ((t40732_exn) isa Not_found)
                                    t40725_tryr = 0
                                    t40726_tryd = true
                                end
                            end
                            if !t40726_tryd; rethrow(); end
                        end
                        t40721_m = t40725_tryr
                        t40722_md = true
                    end
                end
                if !t40722_md
                    t40721_m = 0
                    t40722_md = true
                end
                if !t40722_md
                    throw(Match_failure("smt.ml", 1719, 8))
                end
                t40713_m = t40721_m
                t40714_md = true
            end
        end
        if !t40714_md
            throw(Match_failure("smt.ml", 1715, 4))
        end
    return t40713_m
end
    t40733_cell = MLRef(nothing)
    t40733_cell[] = (t40734_a) -> begin
    @nospecialize t40734_a
        setfield!(t40612_a, :f35, false)
        t40735_disc = nothing
        t40736_ar = (((((t40377_g))(t40612_a))(l40634_cc))(t40676_cell[]))(false)
        l40737_l = t40578_g("quantifiers", t40736_ar, l40621_atoms)
        t40738_ifr = nothing
        if (ml_neq(l40737_l, NIL))
            t40738_ifr = l40737_l
        else
            t40739_bl = getfield((t40612_a), :f35)
            t40740_br = false
            if t40739_bl
                t40741_ar = ml_deref(t37878_g)
                t40740_br = ml_lt(getfield((t40612_a), :f34), t40741_ar)
            end
            t40742_ifr = nothing
            if (t40740_br)
                t40743_sv = ml_iadd(getfield((t40612_a), :f34), 1)
                setfield!(t40612_a, :f34, t40743_sv)
                t40744_disc = nothing
                t40742_ifr = ((t40733_cell[]))(nothing)
            else
                t40745_ar = (((((t40377_g))(t40612_a))(l40634_cc))(t40676_cell[]))(true)
                l40746_l = t40578_g("enumeration", t40745_ar, l40621_atoms)
                t40747_ifr = nothing
                if (ml_neq(l40746_l, NIL))
                    t40747_ifr = l40746_l
                else
                    t40747_ifr = t266_g(nothing)
                end
                t40742_ifr = t40747_ifr
            end
            t40738_ifr = t40742_ifr
        end
    return t40738_ifr
end
    l40748_open_new = t796_g(l40633_open_bools, getfield((t40612_a), :f20))
    t40749_tryr = nothing
    try
        t40751_ifr = nothing
        if (ml_neq(l40632_contr, NIL))
            t40751_ifr = (((t339_g))((t40752_a) -> begin
    @nospecialize t40752_a
                t40753_tp = hyp(t40752_a)
    return (0, t40753_tp, true, t40752_a)
end))(l40632_contr)
        else
            t40754_ifr = nothing
            if (ml_neq(l40748_open_new, NIL))
                t40754_ifr = NIL
            else
                t40755_tryr = nothing
                try
                    t40757_ar = ml_deref(t40576_g)
                    t40755_tryr = t695_g(l40669_theory, t40757_ar)
                catch t40758_exn
                    if !(t40758_exn isa MLException); rethrow(); end
                    t40756_tryd = false
                    if !t40756_tryd
                        if ((t40758_exn) isa HolError)
                            t40755_tryr = ((t40733_cell[]))(nothing)
                            t40756_tryd = true
                        end
                    end
                    if !t40756_tryd; rethrow(); end
                end
                t40754_ifr = t40755_tryr
            end
            t40751_ifr = t40754_ifr
        end
        l40759_l = t40751_ifr
        t40760_ar = ((t632_g))(l40759_l)
        t40761_ar = ml_iadd(getfield((t40612_a), :f38), t40760_ar)
        t40762_ifr = nothing
        if (ml_gt(t40761_ar, getfield((t40612_a), :f2)))
            t40762_ifr = ml_failwith("too many instances")
        end
        t40763_disc = t40762_ifr
        t40764_disc = t37100_g(l40614_s, 0)
        t40769_disc = ml_list_iter((t40765_a) -> begin
    @nospecialize t40765_a
            t40766_c = t38102_g(t40612_a, t40765_a)
            t40767_sv = PCons(t40766_c, getfield((t40612_a), :f19))
            setfield!(t40612_a, :f19, t40767_sv)
            t40768_disc = nothing
            setfield!(t40612_a, :f20, PCons(t40765_a, getfield((t40612_a), :f20)))
    return nothing
end, l40748_open_new)
        t40770_ar = ((t374_g))(l40759_l)
        t40780_disc = ml_list_iter((t40771_a) -> begin
    @nospecialize t40771_a
            l40772_g = getfield((t40771_a), 1)
            l40773_gs = getfield((t40771_a), 2)
            l40774_fix = getfield((t40771_a), 3)
            l40775_th = getfield((t40771_a), 4)
            t40776_ifr = nothing
            if (ml_deref(t37876_g))
                t40777_disc = ((t4015_g))(l40775_th)
                t40776_ifr = ml_format_print_newline(nothing)
            end
            t40778_disc = t40776_ifr
            setfield!(t40612_a, :f17, l40772_g)
            t40779_disc = nothing
    return (((((t38150_g))(t40612_a))(l40773_gs))(l40774_fix))(l40775_th)
end, t40770_ar)
        setfield!(t40612_a, :f17, 0)
        t40781_disc = nothing
        t40782_ar = ((t632_g))(l40759_l)
        t40783_sv = ml_iadd(getfield((t40612_a), :f38), t40782_ar)
        setfield!(t40612_a, :f38, t40783_sv)
        t40784_disc = nothing
        t40749_tryr = true
    catch t40785_exn
        if !(t40785_exn isa MLException); rethrow(); end
        t40750_tryd = false
        if !t40750_tryd
            l40786_msg = nothing
            if ((t40785_exn) isa HolError)
                l40786_msg = getfield((t40785_exn), :message)
                t40787_ifr = nothing
                if (ml_eq(l40786_msg, "too many instances"))
                    t40787_ifr = ml_failwith(l40786_msg)
                else
                    t40788_ar = ml_deref(l40650_gaveup)
                    t40789_ifr = nothing
                    if (ml_neq(t40788_ar, ""))
                        t40790_ar = ml_deref(l40650_gaveup)
                        t40791_ar = ml_string_concat(t40790_ar, ")")
                        t40792_ar = ml_string_concat("gave up (", t40791_ar)
                        t40789_ifr = ml_failwith(t40792_ar)
                    else
                        t40793_ifr = nothing
                        if (ml_deref(t37876_g))
                            t40794_ar = ml_string_concat(l40786_msg, "); literals:")
                            t40795_ar = ml_string_concat("SMT: no more to do (", t40794_ar)
                            t40796_disc = ml_format_print_string(t40795_ar)
                            t40797_disc = ml_format_print_newline(nothing)
                            t40793_ifr = ml_list_iter((t40798_a) -> begin
    @nospecialize t40798_a
                                t40799_disc = ((t4013_g))(t40798_a)
    return ml_format_print_newline(nothing)
end, l40627_lits)
                        end
                        t40789_ifr = t40793_ifr
                    end
                    t40787_ifr = t40789_ifr
                end
                t40800_disc = t40787_ifr
                t40749_tryr = false
                t40750_tryd = true
            end
        end
        if !t40750_tryd; rethrow(); end
    end
    return t40749_tryr
end
function t40611_g(t40801_a)
    @nospecialize t40801_a
    return (t40802_a) -> begin
    @nospecialize t40802_a
        return t40611_g(t40801_a, t40802_a)
end
end
# source smt.ml:1770:1090590
const t40803_g = let
    l40808_is_term_cond = (t40804_a) -> begin
    @nospecialize t40804_a
        t40805_bl = t13944_g(t40804_a)
        t40806_br = false
        if t40805_bl
            t40807_ar = type_of(t40804_a)
            t40806_br = ml_neq(t40807_ar, bool_ty)
        end
    return t40806_br
end
    t40809_cell = MLRef(nothing)
    t40809_cell[] = (t40810_a) -> begin
    @nospecialize t40810_a
        t40811_scrut = t40810_a
        t40812_m = nothing
        t40813_md = false
        if !t40813_md
            if (((t40811_scrut) isa Application) && (((getfield((t40811_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t40811_scrut), :fn)), :name)), "~"))))
                t40812_m = t5977_g(t40809_cell[], t40810_a)
                t40813_md = true
            end
        end
        if !t40813_md
            if (((t40811_scrut) isa Application) && (((getfield((t40811_scrut), :fn)) isa Application) && (((getfield((getfield((t40811_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t40811_scrut), :fn)), :fn)), :name)), "/\\")))))
                t40812_m = t6067_g(t40809_cell[], t40810_a)
                t40813_md = true
            elseif (((t40811_scrut) isa Application) && (((getfield((t40811_scrut), :fn)) isa Application) && (((getfield((getfield((t40811_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t40811_scrut), :fn)), :fn)), :name)), "\\/")))))
                t40812_m = t6067_g(t40809_cell[], t40810_a)
                t40813_md = true
            elseif (((t40811_scrut) isa Application) && (((getfield((t40811_scrut), :fn)) isa Application) && (((getfield((getfield((t40811_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t40811_scrut), :fn)), :fn)), :name)), "==>")))))
                t40812_m = t6067_g(t40809_cell[], t40810_a)
                t40813_md = true
            end
        end
        if !t40813_md
            l40814_l = nothing
            if (((t40811_scrut) isa Application) && (((getfield((t40811_scrut), :fn)) isa Application) && (((getfield((getfield((t40811_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t40811_scrut), :fn)), :fn)), :name)), "=")))))
                l40814_l = getfield((getfield((t40811_scrut), :fn)), :arg)
                t40815_ar = type_of(l40814_l)
                if (ml_eq(t40815_ar, bool_ty))
                    t40812_m = t6067_g(t40809_cell[], t40810_a)
                    t40813_md = true
                end
            end
        end
        if !t40813_md
            if (((t40811_scrut) isa Application) && ((((getfield((t40811_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t40811_scrut), :fn)), :name)), "!"))) && ((getfield((t40811_scrut), :arg)) isa Abstraction)))
                t40812_m = t6052_g(t40809_cell[], t40810_a)
                t40813_md = true
            elseif (((t40811_scrut) isa Application) && ((((getfield((t40811_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t40811_scrut), :fn)), :name)), "?"))) && ((getfield((t40811_scrut), :arg)) isa Abstraction)))
                t40812_m = t6052_g(t40809_cell[], t40810_a)
                t40813_md = true
            end
        end
        if !t40813_md
            t40816_bl = t13944_g(t40810_a)
            t40817_br = false
            if t40816_bl
                t40818_ar = ((l40808_is_term_cond))(t40810_a)
                t40817_br = ml_not(t40818_ar)
            end
            t40819_ifr = nothing
            if (t40817_br)
                t40820_ar = ((t6067_g))(t40809_cell[])
                t40819_ifr = t5991_g(t40820_ar, t40809_cell[], t40810_a)
            else
                t40821_ar = ((t2046_g))(l40808_is_term_cond)
                t40822_ifr = nothing
                if (t416_g(t40821_ar, t40810_a))
                    l40823_th = ((t15563_g))(t40810_a)
                    t40824_ar = concl(l40823_th)
                    l40825_tm_ = rand(t40824_ar)
                    t40826_ifr = nothing
                    if (ml_eq(l40825_tm_, t40810_a))
                        t40826_ifr = l40823_th
                    else
                        t40827_ar = ((t40809_cell[]))(l40825_tm_)
                        t40826_ifr = TRANS(l40823_th, t40827_ar)
                    end
                    t40822_ifr = t40826_ifr
                else
                    t40822_ifr = REFL(t40810_a)
                end
                t40819_ifr = t40822_ifr
            end
            t40812_m = t40819_ifr
            t40813_md = true
        end
        if !t40813_md
            throw(Match_failure("smt.ml", 1773, 4))
        end
    return t40812_m
end
    (t40828_a) -> begin
    @nospecialize t40828_a
        l40829_th = t39177_g(t40828_a)
        t40830_ar = concl(l40829_th)
        l40831_tm_ = rand(t40830_ar)
        t40832_ar = ((t2046_g))(l40808_is_term_cond)
        t40833_ifr = nothing
        if (t416_g(t40832_ar, l40831_tm_))
            t40834_ar = ((t40809_cell[]))(l40831_tm_)
            t40833_ifr = TRANS(l40829_th, t40834_ar)
        else
            t40833_ifr = l40829_th
        end
    return t40833_ifr
end
end
# source smt.ml:1791:1091485
const t40835_g = let
    l40836_t_tm = t5809_g("T")
    (t40837_a) -> begin
    @nospecialize t40837_a
        return (t40838_a) -> begin
    @nospecialize t40838_a
            return (t40839_a) -> begin
    @nospecialize t40839_a
                l40840_st = t37881_g(t40837_a)
                t40841_sv = ml_deref(t40555_g)
                setfield!(l40840_st, :f29, t40841_sv)
                t40842_disc = nothing
                t40843_ar = ((t1690_g))(PCons(t40839_a, NIL))
                t40844_ar = ml_deref(t40556_g)
                t40845_ar = ml_max(t40844_ar, t40843_ar)
                t40852_sv = t450_g((t40846_a) -> begin
    @nospecialize t40846_a
                    return (t40847_a) -> begin
    @nospecialize t40847_a
                        t40848_c = hyp(t40846_a)
                        t40849_c = concl(t40846_a)
                        t40850_ar = PCons(t40849_c, t40848_c)
                        t40851_ar = ((t1690_g))(t40850_ar)
    return ml_max(t40847_a, t40851_ar)
end
end, t40838_a, t40845_ar)
                setfield!(l40840_st, :f36, t40852_sv)
                t40853_disc = nothing
                t40876_disc = ml_list_iter((t40854_a) -> begin
    @nospecialize t40854_a
                    t40855_ar = t6921_g(t40854_a)
                    l40856_th_ = t6333_g(t40803_g, t40855_ar)
                    t40857_ar = concl(l40856_th_)
                    t40858_bl = ml_eq(t40857_ar, l40836_t_tm)
                    t40859_br = false
                    if t40858_bl
                        t40860_ar = concl(t40854_a)
                        t40861_ar = ((t2046_g))(is_abs)
                        t40862_ar = t416_g(t40861_ar, t40860_ar)
                        t40859_br = ml_not(t40862_ar)
                    end
                    t40863_ifr = nothing
                    if (t40859_br)
                        t40863_ifr = t40854_a
                    else
                        t40863_ifr = l40856_th_
                    end
                    l40864_th_ = t40863_ifr
                    t40865_ar = concl(l40864_th_)
                    t40866_ar = type_vars_in_term(t40865_ar)
                    t40867_bl = ml_eq(t40866_ar, NIL)
                    t40868_br = true
                    if !(t40867_bl)
                        t40869_ar = hyp(l40864_th_)
                        t40868_br = ml_neq(t40869_ar, NIL)
                    end
                    t40870_ifr = nothing
                    if (t40868_br)
                        t40870_ifr = (((((t38150_g))(l40840_st))(NIL))(false))(l40864_th_)
                    else
                        t40871_ar = ((t37896_g))(l40840_st)
                        t40872_ar = t40525_g(t40871_ar, l40864_th_)
                        t40874_ar = (((t339_g))((t40873_a) -> begin
    @nospecialize t40873_a
    return _R202(getfield((t40873_a), :f1), getfield((t40873_a), :f2), getfield((t40873_a), :f3), getfield((t40873_a), :f4), getfield((t40873_a), :f5), true)
end))(t40872_ar)
                        t40875_sv = ml_append_list(t40874_ar, getfield((l40840_st), :f29))
                        setfield!(l40840_st, :f29, t40875_sv)
                        t40870_ifr = nothing
                    end
    return t40870_ifr
end, t40838_a)
                t40877_ar = ((t7168_g))(t40839_a)
                t40878_ar = ASSUME(t40877_ar)
                t40879_ar = t6333_g(t40803_g, t40878_ar)
                t40880_disc = (((((t38150_g))(l40840_st))(NIL))(false))(t40879_ar)
                l40881_s = getfield((l40840_st), :f1)
                l40893_report = (t40882_a) -> begin
    @nospecialize t40882_a
                    t40883_ifr = nothing
                    if (ml_deref(t37875_g))
                        t40884_ar = ml_printf_sprintf_tokens(((:lit, "SMT: "), (:int, :d, 0, -1), (:lit, " variables, "), (:int, :d, 0, -1), (:lit, " clauses, "), (:int, :d, 0, -1), (:lit, " decisions, "), (:int, :d, 0, -1), (:lit, " conflicts, "), (:int, :d, 0, -1), (:lit, " checks, "), (:int, :d, 0, -1), (:lit, " lemmas, "), (:int, :d, 0, -1), (:lit, " terms\n")), (getfield((l40881_s), :f1), getfield((l40881_s), :f16), getfield((l40881_s), :f28), getfield((l40881_s), :f27), getfield((l40840_st), :f37), getfield((l40840_st), :f38), getfield((l40840_st), :f6)))
                        t40885_disc = ml_format_print_string(t40884_ar)
                        t40886_ar = ml_deref(t40577_g)
                        t40887_ar = ((t374_g))(t40886_ar)
                        t40892_disc = ml_list_iter((t40888_a) -> begin
    @nospecialize t40888_a
                            l40889_n = getfield((t40888_a), 1)
                            l40890_t = getfield((t40888_a), 2)
                            t40891_ar = ml_printf_sprintf_tokens(((:lit, "  "), (:str, 0, -1), (:char, UInt8(32)), (:float, :, :f, 0, 3)), (l40889_n, l40890_t))
    return ml_format_print_string(t40891_ar)
end, t40887_ar)
                        t40883_ifr = ml_format_print_newline(nothing)
                    end
    return t40883_ifr
end
                t40894_disc = ml_assign!(t40577_g, NIL)
                t40895_disc = ml_assign!(t37880_g, 0)
                t40896_tryr = nothing
                try
                    t40898_ar = ((t40611_g))(l40840_st)
                    t40899_ar = ((t37432_g))(l40881_s)
                    t40896_tryr = t40578_g("search", t40899_ar, t40898_ar)
                catch t40900_exn
                    if !(t40900_exn isa MLException); rethrow(); end
                    t40897_tryd = false
                    if !t40897_tryd
                        l40901_msg = nothing
                        if ((t40900_exn) isa HolError)
                            l40901_msg = getfield((t40900_exn), :message)
                            t40902_disc = ((l40893_report))(nothing)
                            t40903_ifr = nothing
                            if (ml_eq(l40901_msg, "satisfiable"))
                                t40903_ifr = "SMT: no proof found"
                            else
                                t40903_ifr = ml_string_concat("SMT: ", l40901_msg)
                            end
                            t40904_ar = t40903_ifr
                            t40896_tryr = ml_failwith(t40904_ar)
                            t40897_tryd = true
                        end
                    end
                    if !t40897_tryd
                        l40905_e = t40900_exn
                        t40906_disc = ((l40893_report))(nothing)
                        t40896_tryr = ml_raise(l40905_e)
                        t40897_tryd = true
                    end
                    if !t40897_tryd; rethrow(); end
                end
                l40907_k = t40896_tryr
                t40908_ar = ((t37490_g))(l40881_s)
                t40909_ar = t40578_g("proof", t40908_ar, l40907_k)
                t40910_ar = t463_g(t6983_g, getfield((l40840_st), :f32), t40909_ar)
                l40911_th = (((t13774_g))(t40839_a))(t40910_ar)
                t40912_disc = ((l40893_report))(nothing)
                t40913_ar = (((t339_g))(hyp))(t40838_a)
                t40914_ar = t788_g(t40913_ar)
                t40915_ar = hyp(l40911_th)
                t40916_ifr = nothing
                if (t803_g(t40915_ar, t40914_ar))
                    t40916_ifr = l40911_th
                else
                    t40916_ifr = ml_failwith("SMT: unexpected hypotheses in result")
                end
    return t40916_ifr
end
end
end
end
# source smt.ml:1836:1093498
function t40917_g(t40918_a, t40919_a)
    @nospecialize t40918_a
    @nospecialize t40919_a
    t40920_ar = ml_deref(t37877_g)
    return ((((t40835_g))(t40920_ar))(t40918_a))(t40919_a)
end
function t40917_g(t40921_a)
    @nospecialize t40921_a
    return (t40922_a) -> begin
    @nospecialize t40922_a
        return t40917_g(t40921_a, t40922_a)
end
end
# source smt.ml:1844:1093955
const t40923_g = let
    t40924_tp = t11320_g(PCons(t13527_g, PCons(t13844_g, NIL)))
    t40925_tp = t5809_g("!f g:A->B. ~(f = g) ==> ?x. ~(f x = g x)")
    t40926_ar = (t40925_tp, t40924_tp)
    l40927_pth = t9927_g(t40926_ar)
    (t40928_a) -> begin
    @nospecialize t40928_a
        return (t40929_a) -> begin
    @nospecialize t40929_a
    return t669_g((t40930_a) -> begin
    @nospecialize t40930_a
                t40931_ifr = nothing
                if (t2153_g(t40930_a))
                    t40931_ifr = rand(t40930_a)
                else
                    t40931_ifr = t40930_a
                end
                t40932_ar = t40931_ifr
                t40933_lv = dest_eq(t40932_ar)
                l40934_l = getfield((t40933_lv), 1)
                l40935_r = getfield((t40933_lv), 2)
                t40936_bl = is_abs(l40934_l)
                t40937_br = true
                if !(t40936_bl)
                    t40937_br = is_abs(l40935_r)
                end
                t40938_ar = t40937_br
                t40939_ifr = nothing
                if (ml_not(t40938_ar))
                    t40939_ifr = t266_g(nothing)
                else
                    t40940_ifr = nothing
                    if (t2153_g(t40930_a))
                        t40941_ar = ASSUME(t40930_a)
                        t40942_ar = t6879_g(PCons(l40934_l, PCons(l40935_r, NIL)), l40927_pth)
                        t40940_ifr = (((t6613_g))(t40942_ar))(t40941_ar)
                    else
                        t40943_ar = ASSUME(t40930_a)
                        t40944_ar = t6879_g(PCons(l40934_l, PCons(l40935_r, NIL)), t13527_g)
                        t40940_ifr = EQ_MP(t40944_ar, t40943_ar)
                    end
                    t40945_ar = t40940_ifr
                    t40939_ifr = t6333_g(t39177_g, t40945_ar)
                end
    return t40939_ifr
end, t40929_a)
end
end
end
# source smt.ml:1856:1094424
const t40946_evalres = let
    t40947_ar = ml_deref(t40576_g)
    t40948_ar = ml_append_list(t40947_ar, PCons(("functions", t40923_g), NIL))
    t40949_d = ml_assign!(t40576_g, t40948_ar)
    nothing
end
# source smt.ml:1863:1094810
const t40950_evalres = let
    t40951_tp = t17435_g(PCons(t13548_g, NIL))
    t40952_tp = t5809_g("!P:A->bool. (?x. P x) ==> P((@) P)")
    t40953_ar = (t40952_tp, t40951_tp)
    t40954_c = t9927_g(t40953_ar)
    t40955_c = PCons(t40954_c, NIL)
    t40956_ar = t11320_g(NIL)
    t40957_ar = t5809_g("b:bool")
    t40958_ar = t13725_g(t40957_ar)
    t40959_ar = ((t8574_g))(t9225_g)
    t40960_ar = (((t8548_g))(t40959_ar))(t40958_ar)
    t40961_tp = (((t8548_g))(t40960_ar))(t40956_ar)
    t40962_tp = t5809_g("!b (x:A) y. (b ==> (if b then x else y) = x) /\\\n                     (~b ==> (if b then x else y) = y)")
    t40963_ar = (t40962_tp, t40961_tp)
    t40964_c = t9927_g(t40963_ar)
    t40965_ar = PCons(t40964_c, t40955_c)
    t40966_d = t40557_g(t40965_ar)
    nothing
end
# source smt.ml:1873:1095327
function t40967_g(t40968_a, t40969_a)
    @nospecialize t40968_a
    @nospecialize t40969_a
    l40970_asl = getfield((t40969_a), 1)
    l40971_w = getfield((t40969_a), 2)
    t40972_ar = t40917_g(t40968_a, l40971_w)
    return (((t8859_g))(t40972_ar))((l40970_asl, l40971_w))
end
function t40967_g(t40973_a)
    @nospecialize t40973_a
    return (t40974_a) -> begin
    @nospecialize t40974_a
        return t40967_g(t40973_a, t40974_a)
end
end
# source smt.ml:1875:1095387
function t40975_g(t40976_a, t40977_a)
    @nospecialize t40976_a
    @nospecialize t40977_a
    l40978_asl = getfield((t40977_a), 1)
    l40979_w = getfield((t40977_a), 2)
    t40980_ar = (((t339_g))(ml_snd))(l40978_asl)
    t40981_ar = ml_append_list(t40980_ar, t40976_a)
    t40982_ar = t40917_g(t40981_ar, l40979_w)
    return (((t8859_g))(t40982_ar))((l40978_asl, l40979_w))
end
function t40975_g(t40983_a)
    @nospecialize t40983_a
    return (t40984_a) -> begin
    @nospecialize t40984_a
        return t40975_g(t40983_a, t40984_a)
end
end
# source smt.ml:1877:1095486
