# Generated from HOL Light source `compute.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# Type and constructor declarations from compute.ml
struct _C204 end
const _Cs205 = _C204()
ml_tag(::_C204) = 0
ml_fields(::_C204) = ()
mutable struct _C206
    f1;
    f2;
end
ml_tag(::_C206) = 1000000
ml_fields(x::_C206) = (x.f1, x.f2)
mutable struct _C207
    f1;
    f2;
end
ml_tag(::_C207) = 1000001
ml_fields(x::_C207) = (x.f1, x.f2)
mutable struct _C208
    f1;
    f2;
end
ml_tag(::_C208) = 1000002
ml_fields(x::_C208) = (x.f1, x.f2)
mutable struct _E209 <: MLException
    f1;
end
ml_tag(::_E209) = 1000009
ml_fields(x::_E209) = (x.f1)
ml_exn_name(::_E209) = "Dead_code"
mutable struct _C210
    f1;
end
ml_tag(::_C210) = 1000000
ml_fields(x::_C210) = (x.f1)
mutable struct _C211
    f1;
    f2;
end
ml_tag(::_C211) = 1000001
ml_fields(x::_C211) = (x.f1, x.f2)
mutable struct _R212
    f1;
    f2;
    f3;
    f4;
end
ml_tag(::_R212) = 0
ml_fields(x::_R212) = (x.f1, x.f2, x.f3, x.f4)
mutable struct _R213
    f1;
    f2;
end
ml_tag(::_R213) = 0
ml_fields(x::_R213) = (x.f1, x.f2)
mutable struct _C214
    f1;
end
ml_tag(::_C214) = 1000000
ml_fields(x::_C214) = (x.f1)
struct _C215 end
const _Cs216 = _C215()
ml_tag(::_C215) = 0
ml_fields(::_C215) = ()
mutable struct _C217
    f1;
end
ml_tag(::_C217) = 1000001
ml_fields(x::_C217) = (x.f1)
mutable struct _C218
    f1;
end
ml_tag(::_C218) = 1000000
ml_fields(x::_C218) = (x.f1)
struct _C219 end
const _Cs220 = _C219()
ml_tag(::_C219) = 0
ml_fields(::_C219) = ()
mutable struct _C221
    f1;
    f2;
end
ml_tag(::_C221) = 1000001
ml_fields(x::_C221) = (x.f1, x.f2)
mutable struct _C222
    f1;
    f2;
end
ml_tag(::_C222) = 1000002
ml_fields(x::_C222) = (x.f1, x.f2)
mutable struct _C223
    f1;
end
ml_tag(::_C223) = 1000003
ml_fields(x::_C223) = (x.f1)
mutable struct _C224
    f1;
end
ml_tag(::_C224) = 1000000
ml_fields(x::_C224) = (x.f1)
mutable struct _C225
    f1;
end
ml_tag(::_C225) = 1000001
ml_fields(x::_C225) = (x.f1)
mutable struct _R226
    f1;
    f2;
    f3;
end
ml_tag(::_R226) = 0
ml_fields(x::_R226) = (x.f1, x.f2, x.f3)
struct _C227 end
const _Cs228 = _C227()
ml_tag(::_C227) = 0
ml_fields(::_C227) = ()
mutable struct _C229
    f1;
end
ml_tag(::_C229) = 1000000
ml_fields(x::_C229) = (x.f1)
mutable struct _C230
    f1;
end
ml_tag(::_C230) = 1000001
ml_fields(x::_C230) = (x.f1)
mutable struct _R231
    f1;
    f2;
    f3;
    f4;
    f5;
end
ml_tag(::_R231) = 0
ml_fields(x::_R231) = (x.f1, x.f2, x.f3, x.f4, x.f5)
mutable struct _C232
    f1;
end
ml_tag(::_C232) = 1000000
ml_fields(x::_C232) = (x.f1)
mutable struct _C233
    f1;
end
ml_tag(::_C233) = 1000000
ml_fields(x::_C233) = (x.f1)
mutable struct _C234
    f1;
end
ml_tag(::_C234) = 1000000
ml_fields(x::_C234) = (x.f1)
mutable struct _C235
    f1;
end
ml_tag(::_C235) = 1000001
ml_fields(x::_C235) = (x.f1)
struct _E236 <: MLException end
const _Es237 = _E236()
ml_tag(::_E236) = 1000010
ml_fields(::_E236) = ()
ml_exn_name(::_E236) = "No_match"
mutable struct _R238
    f1;
    f2;
end
ml_tag(::_R238) = 0
ml_fields(x::_R238) = (x.f1, x.f2)
# source compute.ml:13:1122373
# source compute.ml:60:1123637
function t41862_g(t41863_a, t41864_a, t41865_a)
    @nospecialize t41863_a
    @nospecialize t41864_a
    @nospecialize t41865_a
    l41866_flag = getfield((t41863_a), 1)
    l41867_b = getfield((t41863_a), 2)
    l41868_fval = ml_deref(l41866_flag)
    t41869_scrut = ml_assign!(l41866_flag, l41867_b)
    t41870_m = nothing
    t41871_md = false
    if !t41871_md
        t41872_tryr = nothing
        try
            t41872_tryr = ((t41864_a))(t41865_a)
        catch t41874_exn
            if !(t41874_exn isa MLException); rethrow(); end
            t41873_tryd = false
            if !t41873_tryd
                l41875_e = t41874_exn
                t41876_disc = ml_assign!(l41866_flag, l41868_fval)
                t41872_tryr = ml_raise(l41875_e)
                t41873_tryd = true
            end
            if !t41873_tryd; rethrow(); end
        end
        l41877_res = t41872_tryr
        t41878_disc = ml_assign!(l41866_flag, l41868_fval)
        t41870_m = l41877_res
        t41871_md = true
    end
    if !t41871_md
        throw(Match_failure("compute.ml", 64, 2))
    end
    return t41870_m
end
function t41862_g(t41879_a)
    @nospecialize t41879_a
    return (t41880_a) -> begin
    @nospecialize t41880_a
        return (t41881_a) -> begin
    @nospecialize t41881_a
        return t41862_g(t41879_a, t41880_a, t41881_a)
end
end
end
function t41882_g(t41883_a)
    @nospecialize t41883_a
    t41884_tryr = nothing
    try
        t41886_ar = concl(t41883_a)
        t41887_ar = ((t5819_g))(t41886_ar)
        t41888_ar = t5839_g(t41887_ar)
        t41884_tryr = TRANS(t41883_a, t41888_ar)
    catch t41889_exn
        if !(t41889_exn isa MLException); rethrow(); end
        t41885_tryd = false
        if !t41885_tryd
            t41884_tryr = ml_failwith("RIGHT_BETA")
            t41885_tryd = true
        end
        if !t41885_tryd; rethrow(); end
    end
    return t41884_tryr
end
function t41890_g(t41891_a)
    @nospecialize t41891_a
    t41892_tryr = nothing
    try
        t41894_ar = concl(t41891_a)
        t41895_ar = ((t5819_g))(t41894_ar)
        t41896_ar = ((t13485_g))(t41895_ar)
        t41892_tryr = TRANS(t41891_a, t41896_ar)
    catch t41897_exn
        if !(t41897_exn isa MLException); rethrow(); end
        t41893_tryd = false
        if !t41893_tryd
            t41892_tryr = ml_failwith("RIGHT_ETA")
            t41893_tryd = true
        end
        if !t41893_tryd; rethrow(); end
    end
    return t41892_tryr
end
function t41898_g(t41899_a)
    @nospecialize t41899_a
    t41900_ar = concl(t41899_a)
    t41901_ar = ((t5819_g))(t41900_ar)
    t41902_lv = dest_comb(t41901_ar)
    l41903_rator = getfield((t41902_lv), 1)
    l41904_rand = getfield((t41902_lv), 2)
    l41908_mka = (t41905_a) -> begin
    @nospecialize t41905_a
        return (t41906_a) -> begin
    @nospecialize t41906_a
            t41907_ar = MK_COMB((t41905_a, t41906_a))
    return TRANS(t41899_a, t41907_ar)
end
end
    t41909_tp = REFL(l41904_rand)
    t41910_tp = REFL(l41903_rator)
    return (t41910_tp, t41909_tp, l41908_mka)
end
function t41911_g(t41912_a)
    @nospecialize t41912_a
    t41913_ar = concl(t41912_a)
    t41914_ar = ((t5819_g))(t41913_ar)
    t41915_lv = dest_abs(t41914_ar)
    l41916_bvar = getfield((t41915_lv), 1)
    l41917_body = getfield((t41915_lv), 2)
    t41920_tp = REFL(l41917_body)
    return (l41916_bvar, t41920_tp, (t41918_a) -> begin
    @nospecialize t41918_a
        t41919_ar = ABS(l41916_bvar, t41918_a)
    return TRANS(t41912_a, t41919_ar)
end)
end
function t41921_g(t41922_a)
    @nospecialize t41922_a
    t41923_ar = concl(t41922_a)
    t41924_ifr = nothing
    if (((t2144_g))(t41923_ar))
        t41925_ar = ((t6839_g))(t41922_a)
        t41924_ifr = t41921_g(t41925_ar)
    else
        t41926_ar = concl(t41922_a)
        t41927_ifr = nothing
        if (((t2139_g))(t41926_ar))
            t41928_ar = ((t6576_g))(t41922_a)
            t41929_ar = t41921_g(t41928_ar)
            t41930_ar = ((t6550_g))(t41922_a)
            t41931_ar = t41921_g(t41930_ar)
            t41927_ifr = ml_append_list(t41931_ar, t41929_ar)
        else
            t41927_ifr = PCons(t41922_a, NIL)
        end
        t41924_ifr = t41927_ifr
    end
    return t41924_ifr
end
const t41932_g = let
    (((t301_g))(rand))(concl)
end
const t41933_g = let
    REFL
end
const t41934_g = let
    ml_curried(TRANS, 2)
end
const t41935_g = let
    t41882_g
end
function t41936_g(t41937_a)
    @nospecialize t41937_a
    return t41937_a
end
function t41938_g(t41939_a)
    @nospecialize t41939_a
    t41940_tryr = nothing
    try
        t41940_tryr = t41890_g(t41939_a)
    catch t41942_exn
        if !(t41942_exn isa MLException); rethrow(); end
        t41941_tryd = false
        if !t41941_tryd
            t41940_tryr = t41939_a
            t41941_tryd = true
        end
        if !t41941_tryd; rethrow(); end
    end
    return t41940_tryr
end
function t41943_g(t41944_a, t41945_a, t41946_a)
    @nospecialize t41944_a
    @nospecialize t41945_a
    @nospecialize t41946_a
    l41947_th = getfield((t41946_a), 1)
    l41948_stk = getfield((t41946_a), 2)
    t41949_lv = t41898_g(l41947_th)
    l41950_tha = getfield((t41949_lv), 1)
    l41951_thb = getfield((t41949_lv), 2)
    l41952_mka = getfield((t41949_lv), 3)
    t41953_tp = ((t41944_a))(t41945_a)
    t41954_tp = (l41951_thb, t41953_tp)
    t41955_c = (l41952_mka, t41954_tp)
    t41956_tp = _C206(t41955_c, l41948_stk)
    return (l41950_tha, t41956_tp)
end
function t41943_g(t41957_a)
    @nospecialize t41957_a
    return (t41958_a) -> begin
    @nospecialize t41958_a
        return (t41959_a) -> begin
    @nospecialize t41959_a
        return t41943_g(t41957_a, t41958_a, t41959_a)
end
end
end
function t41960_g(t41961_a, t41962_a, t41963_a)
    @nospecialize t41961_a
    @nospecialize t41962_a
    @nospecialize t41963_a
    l41964_th = getfield((t41963_a), 1)
    l41965_stk = getfield((t41963_a), 2)
    t41966_lv = t41898_g(l41964_th)
    l41967_tha = getfield((t41966_lv), 1)
    l41968_thb = getfield((t41966_lv), 2)
    l41969_mka = getfield((t41966_lv), 3)
    t41970_tp = ((t41961_a))(t41962_a)
    t41971_tp = (l41968_thb, t41970_tp)
    t41972_tp = ((t289_g))(l41969_mka)
    t41973_c = (t41972_tp, true, t41971_tp)
    t41974_tp = _C207(t41973_c, l41965_stk)
    return (l41967_tha, t41974_tp)
end
function t41960_g(t41975_a)
    @nospecialize t41975_a
    return (t41976_a) -> begin
    @nospecialize t41976_a
        return (t41977_a) -> begin
    @nospecialize t41977_a
        return t41960_g(t41975_a, t41976_a, t41977_a)
end
end
end
function t41978_g(t41979_a)
    @nospecialize t41979_a
    l41980_th = getfield((t41979_a), 1)
    l41981_stk = getfield((t41979_a), 2)
    t41982_lv = t41911_g(l41980_th)
    l41983_thb = getfield((t41982_lv), 2)
    l41984_mkl = getfield((t41982_lv), 3)
    t41985_c = (((t301_g))(t41938_g))(l41984_mkl)
    t41986_tp = _C208(t41985_c, l41981_stk)
    return (l41983_thb, t41986_tp)
end
function t41987_g(t41988_a)
    @nospecialize t41988_a
    t41989_tryr = nothing
    try
        t41991_ar = concl(t41988_a)
        t41992_ar = ((t5818_g))(t41991_ar)
        l41993_x = rand(t41992_ar)
        t41994_ar = ABS(l41993_x, t41988_a)
        t41995_ar = t11251_g(PCons(t13483_g, NIL))
        t41996_ar = ((t5953_g))(t41995_ar)
        t41997_ar = ((t5977_g))(t41996_ar)
        t41998_ar = ((t5966_g))(t41997_ar)
        t41989_tryr = t6333_g(t41998_ar, t41994_ar)
    catch t41999_exn
        if !(t41999_exn isa MLException); rethrow(); end
        t41990_tryd = false
        if !t41990_tryd
            t41989_tryr = ml_failwith("FUNIFY")
            t41990_tryd = true
        end
        if !t41990_tryd; rethrow(); end
    end
    return t41989_tryr
end
function t42000_g(t42001_a)
    @nospecialize t42001_a
    t42002_tryr = nothing
    try
        t42004_ar = concl(t42001_a)
        t42005_lv = dest_eq(t42004_ar)
        l42006_lhs = getfield((t42005_lv), 1)
        l42007_rhs = getfield((t42005_lv), 2)
        t42008_ar = dest_abs(l42007_rhs)
        t42009_ar = ml_fst(t42008_ar)
        t42010_ar = frees(l42006_lhs)
        l42011_x = variant(t42010_ar, t42009_ar)
        t42012_ar = t5860_g(t42001_a, l42011_x)
        t42013_ar = ((t5977_g))(t5839_g)
        t42002_tryr = t6333_g(t42013_ar, t42012_ar)
    catch t42014_exn
        if !(t42014_exn isa MLException); rethrow(); end
        t42003_tryd = false
        if !t42003_tryd
            t42002_tryr = ml_failwith("UNFUNIFY")
            t42003_tryd = true
        end
        if !t42003_tryd; rethrow(); end
    end
    return t42002_tryr
end
function t42015_g(t42016_a, t42017_a)
    @nospecialize t42016_a
    @nospecialize t42017_a
    t42018_cell = MLRef(nothing)
    t42018_cell[] = (t42019_a) -> begin
    @nospecialize t42019_a
        t42020_tryr = nothing
        try
            t42022_ar = ((t42016_a))(t42019_a)
            t42020_tryr = ((t42018_cell[]))(t42022_ar)
        catch t42023_exn
            if !(t42023_exn isa MLException); rethrow(); end
            t42021_tryd = false
            if !t42021_tryd
                t42020_tryr = t42019_a
                t42021_tryd = true
            end
            if !t42021_tryd; rethrow(); end
        end
    return t42020_tryr
end
    t42024_ar = t41921_g(t42017_a)
    t42025_ar = ml_list_map(t42018_cell[], t42024_ar)
    return t476_g(t6508_g, t42025_ar)
end
function t42015_g(t42026_a)
    @nospecialize t42026_a
    return (t42027_a) -> begin
    @nospecialize t42027_a
        return t42015_g(t42026_a, t42027_a)
end
end
const t42028_g = let
    ((t42015_g))(t41987_g)
end
const t42029_g = let
    ((t42015_g))(t42000_g)
end
function t42030_g(t42031_a)
    @nospecialize t42031_a
    t42032_ar = concl(t42031_a)
    t42033_ifr = nothing
    if (is_eq(t42032_ar))
        t42033_ifr = t42031_a
    else
        t42034_ar = concl(t42031_a)
        t42035_ifr = nothing
        if (t2153_g(t42034_ar))
            t42035_ifr = ((t7204_g))(t42031_a)
        else
            t42035_ifr = ((t6490_g))(t42031_a)
        end
        t42033_ifr = t42035_ifr
    end
    return t42033_ifr
end
function t42036_g(t42037_a)
    @nospecialize t42037_a
    t42038_cell = MLRef(nothing)
    t42038_cell[] = (t42039_a) -> begin
    @nospecialize t42039_a
        return (t42040_a) -> begin
    @nospecialize t42040_a
            return (t42041_a) -> begin
    @nospecialize t42041_a
                t42042_ifr = nothing
                if (is_comb(t42039_a))
                    t42043_lv = dest_comb(t42039_a)
                    l42044_rator = getfield((t42043_lv), 1)
                    l42045_rand = getfield((t42043_lv), 2)
                    t42046_lv = ((((t42038_cell[]))(l42045_rand))(NIL))(t42041_a)
                    l42047_free_ = getfield((t42046_lv), 1)
                    l42048_pat1 = getfield((t42046_lv), 2)
                    t42042_ifr = ((((t42038_cell[]))(l42044_rator))(PCons(l42048_pat1, t42040_a)))(l42047_free_)
                else
                    t42049_ifr = nothing
                    if (is_var(t42039_a))
                        t42050_ifr = nothing
                        if (ml_eq(t42040_a, NIL))
                            l42051_newi = ml_list_length(t42041_a)
                            t42052_tryr = nothing
                            try
                                t42054_ar = t752_g(t42039_a, t42041_a)
                                t42055_ar = ml_isub(l42051_newi, t42054_ar)
                                t42056_c = ml_isub(t42055_ar, 1)
                                t42057_tp = _C210(t42056_c)
                                t42052_tryr = (t42041_a, t42057_tp)
                            catch t42058_exn
                                if !(t42058_exn isa MLException); rethrow(); end
                                t42053_tryd = false
                                if !t42053_tryd
                                    t42052_tryr = (PCons(t42039_a, t42041_a), _C210(l42051_newi))
                                    t42053_tryd = true
                                end
                                if !t42053_tryd; rethrow(); end
                            end
                            t42050_ifr = t42052_tryr
                        else
                            t42059_ar = dest_var(t42039_a)
                            t42060_ar = ml_fst(t42059_ar)
                            t42061_ar = ml_string_concat(t42060_ar, " occurs as a variable on lhs")
                            t42062_ar = ml_string_concat("check_arg_form: ", t42061_ar)
                            t42050_ifr = ml_failwith(t42062_ar)
                        end
                        t42049_ifr = t42050_ifr
                    else
                        t42063_ifr = nothing
                        if (is_const(t42039_a))
                            t42064_c = ml_list_rev(t42040_a)
                            t42065_tp = _C211(t42039_a, t42064_c)
                            t42063_ifr = (t42041_a, t42065_tp)
                        else
                            t42066_ar = ((t4041_g))(t42037_a)
                            t42067_ar = ml_string_concat(t42066_ar, "`")
                            t42068_ar = ml_string_concat("check_arg_form: lambda abstraction not allowed on lhs: `", t42067_ar)
                            t42063_ifr = ml_failwith(t42068_ar)
                        end
                        t42049_ifr = t42063_ifr
                    end
                    t42042_ifr = t42049_ifr
                end
    return t42042_ifr
end
end
end
    t42069_scrut = ((((t42038_cell[]))(t42037_a))(NIL))(NIL)
    t42070_m = nothing
    t42071_md = false
    if !t42071_md
        l42072_fv = nothing
        l42073_head = nothing
        l42074_args = nothing
        if ((getfield((t42069_scrut), 2)) isa _C211)
            l42072_fv = getfield((t42069_scrut), 1)
            l42073_head = getfield((getfield((t42069_scrut), 2)), :f1)
            l42074_args = getfield((getfield((t42069_scrut), 2)), :f2)
            t42075_tp = ml_list_rev(l42072_fv)
            t42070_m = (t42075_tp, l42073_head, l42074_args)
            t42071_md = true
        end
    end
    if !t42071_md
        t42070_m = ml_failwith("check_arg_form: ill-formed lhs")
        t42071_md = true
    end
    if !t42071_md
        throw(Match_failure("compute.ml", 195, 2))
    end
    return t42070_m
end
function t42076_g(t42077_a)
    @nospecialize t42077_a
    t42078_m = nothing
    t42079_md = false
    if !t42079_md
        l42080_a = nothing
        l42081_l1 = nothing
        l42082_arg = nothing
        if ((getfield((t42077_a), 1)) isa _C222)
            l42080_a = getfield((getfield((t42077_a), 1)), :f1)
            l42081_l1 = getfield((getfield((t42077_a), 1)), :f2)
            l42082_arg = getfield((t42077_a), 2)
            t42078_m = _C222(l42080_a, PCons(l42082_arg, l42081_l1))
            t42079_md = true
        end
    end
    if !t42079_md
        l42083_t = getfield((t42077_a), 1)
        l42084_arg = getfield((t42077_a), 2)
        t42078_m = _C222(l42083_t, PCons(l42084_arg, NIL))
        t42079_md = true
    end
    if !t42079_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t42078_m
end
function t42085_g(t42086_a)
    @nospecialize t42086_a
    t42087_m = nothing
    t42088_md = false
    if !t42088_md
        l42089_v = nothing
        if ((getfield((t42086_a), 1)) isa PNil)
            l42089_v = getfield((t42086_a), 2)
            t42087_m = l42089_v
            t42088_md = true
        end
    end
    if !t42088_md
        l42090_tysub = getfield((t42086_a), 1)
        l42091_v = getfield((t42086_a), 2)
        t42092_cell = MLRef(nothing)
        t42092_cell[] = (t42093_a) -> begin
    @nospecialize t42093_a
            t42094_m = nothing
            t42095_md = false
            if !t42095_md
                l42096_c = nothing
                l42097_dbsk = nothing
                if ((t42093_a) isa _C221)
                    l42096_c = getfield((t42093_a), :f1)
                    l42097_dbsk = getfield((t42093_a), :f2)
                    t42098_c = inst(l42090_tysub, l42096_c)
                    t42094_m = _C221(t42098_c, l42097_dbsk)
                    t42095_md = true
                end
            end
            if !t42095_md
                l42099_h = nothing
                l42100_l = nothing
                if ((t42093_a) isa _C222)
                    l42099_h = getfield((t42093_a), :f1)
                    l42100_l = getfield((t42093_a), :f2)
                    t42101_c = (((t339_g))(t42092_cell[]))(l42100_l)
                    t42102_c = ((t42092_cell[]))(l42099_h)
                    t42094_m = _C222(t42102_c, t42101_c)
                    t42095_md = true
                end
            end
            if !t42095_md
                l42103_v = nothing
                if ((t42093_a) isa _C223)
                    l42103_v = getfield((t42093_a), :f1)
                    t42104_c = ((t42092_cell[]))(l42103_v)
                    t42094_m = _C223(t42104_c)
                    t42095_md = true
                end
            end
            if !t42095_md
                l42105_v = t42093_a
                t42094_m = l42105_v
                t42095_md = true
            end
            if !t42095_md
                throw(Match_failure("_none_", 1, -1))
            end
    return t42094_m
end
        t42087_m = ((t42092_cell[]))(l42091_v)
        t42088_md = true
    end
    if !t42088_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t42087_m
end
function t42106_g(t42107_a)
    @nospecialize t42107_a
    t42108_m = nothing
    t42109_md = false
    if !t42109_md
        l42110_n = nothing
        l42111_cst = nothing
        l42112_act = nothing
        if ((getfield((t42107_a), 4)) isa _C227)
            l42110_n = getfield((t42107_a), 1)
            l42111_cst = getfield((t42107_a), 2)
            l42112_act = getfield((t42107_a), 3)
            t42108_m = t431_g(l42110_n, (t42113_a) -> begin
    @nospecialize t42113_a
    return _C230(t42113_a)
end, _C229(_R226(l42111_cst, l42112_act, _Cs228)))
            t42109_md = true
        end
    end
    if !t42109_md
        l42114_cst = nothing
        l42116_act = nothing
        l42115_nrws = nothing
        l42117_hcst = nothing
        l42119_rw = nothing
        l42118_rws = nothing
        l42120_tail = nothing
        if ((ml_equal((getfield((t42107_a), 1)), 0)) && (((getfield((t42107_a), 3)) isa _C224) && (((getfield((t42107_a), 4)) isa _C229) && ((getfield((getfield((getfield((t42107_a), 4)), :f1)), :f2)) isa _C224))))
            l42114_cst = getfield((t42107_a), 2)
            l42116_act = getfield((t42107_a), 3)
            l42115_nrws = getfield((getfield((t42107_a), 3)), :f1)
            l42117_hcst = getfield((getfield((getfield((t42107_a), 4)), :f1)), :f1)
            l42119_rw = getfield((getfield((getfield((t42107_a), 4)), :f1)), :f2)
            l42118_rws = getfield((getfield((getfield((getfield((t42107_a), 4)), :f1)), :f2)), :f1)
            l42120_tail = getfield((getfield((getfield((t42107_a), 4)), :f1)), :f3)
            t42121_ifr = nothing
            if (ml_eq(l42114_cst, l42117_hcst))
                t42122_c = ml_append_list(l42115_nrws, l42118_rws)
                t42123_rf = _C224(t42122_c)
                t42124_c = _R226(l42117_hcst, t42123_rf, l42120_tail)
                t42121_ifr = _C229(t42124_c)
            else
                t42125_rf = t42106_g((0, l42114_cst, l42116_act, l42120_tail))
                t42126_c = _R226(l42117_hcst, l42119_rw, t42125_rf)
                t42121_ifr = _C229(t42126_c)
            end
            t42108_m = t42121_ifr
            t42109_md = true
        end
    end
    if !t42109_md
        l42127_n = nothing
        l42128_cst = nothing
        l42129_act = nothing
        l42130_hcst = nothing
        l42131_rws = nothing
        l42132_tail = nothing
        if ((getfield((t42107_a), 4)) isa _C229)
            l42127_n = getfield((t42107_a), 1)
            l42128_cst = getfield((t42107_a), 2)
            l42129_act = getfield((t42107_a), 3)
            l42130_hcst = getfield((getfield((getfield((t42107_a), 4)), :f1)), :f1)
            l42131_rws = getfield((getfield((getfield((t42107_a), 4)), :f1)), :f2)
            l42132_tail = getfield((getfield((getfield((t42107_a), 4)), :f1)), :f3)
            t42133_rf = t42106_g((l42127_n, l42128_cst, l42129_act, l42132_tail))
            t42134_c = _R226(l42130_hcst, l42131_rws, t42133_rf)
            t42108_m = _C229(t42134_c)
            t42109_md = true
        end
    end
    if !t42109_md
        l42135_cst = nothing
        l42136_act = nothing
        l42137_db = nothing
        if (ml_equal((getfield((t42107_a), 1)), 0))
            l42135_cst = getfield((t42107_a), 2)
            l42136_act = getfield((t42107_a), 3)
            l42137_db = getfield((t42107_a), 4)
            t42108_m = _C229(_R226(l42135_cst, l42136_act, l42137_db))
            t42109_md = true
        end
    end
    if !t42109_md
        l42138_n = nothing
        l42139_cst = nothing
        l42140_act = nothing
        l42141_tail = nothing
        if ((getfield((t42107_a), 4)) isa _C230)
            l42138_n = getfield((t42107_a), 1)
            l42139_cst = getfield((t42107_a), 2)
            l42140_act = getfield((t42107_a), 3)
            l42141_tail = getfield((getfield((t42107_a), 4)), :f1)
            t42142_tp = ml_isub(l42138_n, 1)
            t42143_ar = (t42142_tp, l42139_cst, l42140_act, l42141_tail)
            t42144_c = t42106_g(t42143_ar)
            t42108_m = _C230(t42144_c)
            t42109_md = true
        end
    end
    if !t42109_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t42108_m
end
function t42145_g(t42146_a)
    @nospecialize t42146_a
    l42147_cst = nothing
    l42148_lhs = nothing
    if ((t42146_a) isa _C232)
        l42147_cst = getfield((getfield((t42146_a), :f1)), :f1)
        l42148_lhs = getfield((getfield((t42146_a), :f1)), :f2)
    else
        throw(Match_failure("compute.ml", 305, 2))
    end
    t42149_lv = dest_const(l42147_cst)
    l42150_name = getfield((t42149_lv), 1)
    t42151_tp = ((t632_g))(l42148_lhs)
    return (l42150_name, t42151_tp, l42147_cst)
end
function t42152_g(t42153_a)
    @nospecialize t42153_a
    t42154_m = nothing
    t42155_md = false
    if !t42155_md
        l42156_args = nothing
        l42157_n = nothing
        if (((getfield((t42153_a), 2)) isa _C214) && ((getfield((getfield((getfield((t42153_a), 2)), :f1)), :f4)) isa Some))
            l42156_args = getfield((getfield((getfield((t42153_a), 2)), :f1)), :f2)
            l42157_n = getfield((getfield((getfield((getfield((t42153_a), 2)), :f1)), :f4)), :value)
            t42158_ar = ml_list_length(l42156_args)
            t42154_m = ml_le(l42157_n, t42158_ar)
            t42155_md = true
        end
    end
    if !t42155_md
        t42154_m = false
        t42155_md = true
    end
    if !t42155_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t42154_m
end
function t42159_g(t42160_a, t42161_a)
    @nospecialize t42160_a
    @nospecialize t42161_a
    t42162_scrut = t42160_a
    t42163_m = nothing
    t42164_md = false
    if !t42164_md
        l42165_n = nothing
        if ((t42162_scrut) isa Some)
            l42165_n = getfield((t42162_scrut), :value)
            l42166_len = ml_list_length(t42161_a)
            t42167_ifr = nothing
            if (ml_le(l42165_n, l42166_len))
                t42168_ar = ml_isub(l42166_len, l42165_n)
                t42167_ifr = t724_g(t42168_ar, t42161_a)
            else
                t42167_ifr = (NIL, t42161_a)
            end
            t42163_m = t42167_ifr
            t42164_md = true
        end
    end
    if !t42164_md
        if ((t42162_scrut) === nothing)
            t42163_m = (NIL, t42161_a)
            t42164_md = true
        end
    end
    if !t42164_md
        throw(Match_failure("compute.ml", 313, 2))
    end
    return t42163_m
end
function t42159_g(t42169_a)
    @nospecialize t42169_a
    return (t42170_a) -> begin
    @nospecialize t42170_a
        return t42159_g(t42169_a, t42170_a)
end
end
function t42171_g(t42172_a)
    @nospecialize t42172_a
    t42173_c = ml_hashtbl_create(100)
    return _C233(t42173_c)
end
function t42174_g(t42175_a, t42176_a)
    @nospecialize t42175_a
    @nospecialize t42176_a
    l42177_rws = nothing
    if ((t42175_a) isa _C233)
        l42177_rws = getfield((t42175_a), :f1)
    else
        throw(Match_failure("compute.ml", 334, 27))
    end
    t42178_tryr = nothing
    try
        t42178_tryr = ml_hashtbl_find(l42177_rws, t42176_a)
    catch t42180_exn
        if !(t42180_exn isa MLException); rethrow(); end
        t42179_tryd = false
        if !t42179_tryd
            if ((t42180_exn) isa Not_found)
                l42181_mt = ml_ref((_Cs228, nothing))
                t42182_disc = ml_hashtbl_add(l42177_rws, t42176_a, l42181_mt)
                t42178_tryr = l42181_mt
                t42179_tryd = true
            end
        end
        if !t42179_tryd; rethrow(); end
    end
    return t42178_tryr
end
function t42174_g(t42183_a)
    @nospecialize t42183_a
    if !(((t42183_a) isa _C233))
        throw(Match_failure("compute.ml", 334, 27))
    end
    return (t42184_a) -> begin
    @nospecialize t42184_a
        return t42174_g(t42183_a, t42184_a)
end
end
function t42185_g(t42186_a, t42187_a, t42188_a)
    @nospecialize t42186_a
    @nospecialize t42187_a
    @nospecialize t42188_a
    l42189_name = getfield((t42187_a), 1)
    l42190_arity = getfield((t42187_a), 2)
    l42191_hcst = getfield((t42187_a), 3)
    t42192_lv = t42174_g(t42186_a, l42189_name)
    l42195_rl = nothing
    l42193_db = nothing
    l42194_sk = nothing
    if ((t42192_lv) isa MLRef)
        l42195_rl = t42192_lv
        l42193_db = getfield((getfield((t42192_lv), :contents)), 1)
        l42194_sk = getfield((getfield((t42192_lv), :contents)), 2)
    else
        throw(Match_failure("compute.ml", 342, 6))
    end
    t42196_tp = t42106_g((l42190_arity, l42191_hcst, t42188_a, l42193_db))
    t42197_ar = (t42196_tp, l42194_sk)
    return ml_assign!(l42195_rl, t42197_ar)
end
function t42185_g(t42198_a)
    @nospecialize t42198_a
    return (t42199_a) -> begin
    @nospecialize t42199_a
        return (t42200_a) -> begin
    @nospecialize t42200_a
        return t42185_g(t42198_a, t42199_a, t42200_a)
end
end
end
function t42201_g(t42202_a, t42203_a, t42204_a)
    @nospecialize t42202_a
    @nospecialize t42203_a
    @nospecialize t42204_a
    l42206_rws = nothing
    l42205_htbl = nothing
    if ((t42202_a) isa _C233)
        l42206_rws = t42202_a
        l42205_htbl = getfield((t42202_a), :f1)
    else
        throw(Match_failure("compute.ml", 345, 36))
    end
    t42207_lv = t42174_g(l42206_rws, t42203_a)
    l42209_rl = nothing
    l42208_db = nothing
    if ((t42207_lv) isa MLRef)
        l42209_rl = t42207_lv
        l42208_db = getfield((getfield((t42207_lv), :contents)), 1)
    else
        throw(Match_failure("compute.ml", 346, 6))
    end
    return ml_assign!(l42209_rl, (l42208_db, t42204_a))
end
function t42201_g(t42210_a)
    @nospecialize t42210_a
    if !(((t42210_a) isa _C233))
        throw(Match_failure("compute.ml", 345, 36))
    end
    return (t42211_a) -> begin
    @nospecialize t42211_a
        return (t42212_a) -> begin
    @nospecialize t42212_a
        return t42201_g(t42210_a, t42211_a, t42212_a)
end
end
end
function t42213_g(t42214_a, t42215_a)
    @nospecialize t42214_a
    @nospecialize t42215_a
    l42216_htbl = nothing
    if ((t42214_a) isa _C233)
        l42216_htbl = getfield((t42214_a), :f1)
    else
        throw(Match_failure("compute.ml", 349, 27))
    end
    t42217_lv = dest_const(t42215_a)
    l42218_name = getfield((t42217_lv), 1)
    return ml_hashtbl_remove(l42216_htbl, l42218_name)
end
function t42213_g(t42219_a)
    @nospecialize t42219_a
    if !(((t42219_a) isa _C233))
        throw(Match_failure("compute.ml", 349, 27))
    end
    return (t42220_a) -> begin
    @nospecialize t42220_a
        return t42213_g(t42219_a, t42220_a)
end
end
function t42221_g(t42222_a)
    @nospecialize t42222_a
    l42223_rws = getfield((t42222_a), 1)
    l42224_env = getfield((t42222_a), 2)
    l42225_t = getfield((t42222_a), 3)
    t42226_cell = MLRef(nothing)
    t42227_cell = MLRef(nothing)
    t42226_cell[] = (t42228_a) -> begin
    @nospecialize t42228_a
        l42229_env = getfield((t42228_a), 1)
        l42230_t = getfield((t42228_a), 2)
        l42231_c = getfield((t42228_a), 3)
        t42232_scrut = l42230_t
        t42233_m = nothing
        t42234_md = false
        if !t42234_md
            if ((t42232_scrut) isa Variable)
                t42235_tryr = nothing
                try
                    t42237_c = t752_g(l42230_t, l42229_env)
                    t42235_tryr = _C218(t42237_c)
                catch t42238_exn
                    if !(t42238_exn isa MLException); rethrow(); end
                    t42236_tryd = false
                    if !t42236_tryd
                        t42235_tryr = _Cs220
                        t42236_tryd = true
                    end
                    if !t42236_tryd; rethrow(); end
                end
                t42239_tp = t42235_tryr
                t42240_ar = (t42239_tp, l42231_c)
                t42233_m = ((t42227_cell[]))(t42240_ar)
                t42234_md = true
            end
        end
        if !t42234_md
            l42241_name = nothing
            if ((t42232_scrut) isa Constant)
                l42241_name = getfield((t42232_scrut), :name)
                t42242_c = t42174_g(l42223_rws, l42241_name)
                t42243_tp = _C221(l42230_t, t42242_c)
                t42244_ar = (t42243_tp, l42231_c)
                t42233_m = ((t42227_cell[]))(t42244_ar)
                t42234_md = true
            end
        end
        if !t42234_md
            l42245_rator = nothing
            l42246_rand = nothing
            if ((t42232_scrut) isa Application)
                l42245_rator = getfield((t42232_scrut), :fn)
                l42246_rand = getfield((t42232_scrut), :arg)
                t42233_m = ((t42226_cell[]))((l42229_env, l42245_rator, _C206((l42229_env, l42246_rand), l42231_c)))
                t42234_md = true
            end
        end
        if !t42234_md
            l42247_bvar = nothing
            l42248_body = nothing
            if ((t42232_scrut) isa Abstraction)
                l42247_bvar = getfield((t42232_scrut), :binder)
                l42248_body = getfield((t42232_scrut), :body)
                t42233_m = ((t42226_cell[]))((PCons(l42247_bvar, l42229_env), l42248_body, _C208(nothing, l42231_c)))
                t42234_md = true
            end
        end
        if !t42234_md
            throw(Match_failure("compute.ml", 355, 4))
        end
    return t42233_m
end
    t42227_cell[] = (t42249_a) -> begin
    @nospecialize t42249_a
        t42250_m = nothing
        t42251_md = false
        if !t42251_md
            l42252_dt = nothing
            if ((getfield((t42249_a), 2)) isa _C204)
                l42252_dt = getfield((t42249_a), 1)
                t42250_m = l42252_dt
                t42251_md = true
            end
        end
        if !t42251_md
            l42253_dt = nothing
            l42254_env = nothing
            l42255_arg = nothing
            l42256_c = nothing
            if ((getfield((t42249_a), 2)) isa _C206)
                l42253_dt = getfield((t42249_a), 1)
                l42254_env = getfield((getfield((getfield((t42249_a), 2)), :f1)), 1)
                l42255_arg = getfield((getfield((getfield((t42249_a), 2)), :f1)), 2)
                l42256_c = getfield((getfield((t42249_a), 2)), :f2)
                t42250_m = ((t42226_cell[]))((l42254_env, l42255_arg, _C207(l42253_dt, l42256_c)))
                t42251_md = true
            end
        end
        if !t42251_md
            l42257_dt = nothing
            l42258_dr = nothing
            l42259_c = nothing
            if ((getfield((t42249_a), 2)) isa _C207)
                l42257_dt = getfield((t42249_a), 1)
                l42258_dr = getfield((getfield((t42249_a), 2)), :f1)
                l42259_c = getfield((getfield((t42249_a), 2)), :f2)
                t42260_tp = t42076_g((l42258_dr, l42257_dt))
                t42261_ar = (t42260_tp, l42259_c)
                t42250_m = ((t42227_cell[]))(t42261_ar)
                t42251_md = true
            end
        end
        if !t42251_md
            l42262_dt = nothing
            l42263_c = nothing
            if ((getfield((t42249_a), 2)) isa _C208)
                l42262_dt = getfield((t42249_a), 1)
                l42263_c = getfield((getfield((t42249_a), 2)), :f2)
                t42250_m = ((t42227_cell[]))((_C223(l42262_dt), l42263_c))
                t42251_md = true
            end
        end
        if !t42251_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t42250_m
end
    return ((t42226_cell[]))((l42224_env, l42225_t, _Cs205))
end
function t42264_g(t42265_a, t42266_a)
    @nospecialize t42265_a
    @nospecialize t42266_a
    t42267_ar = concl(t42266_a)
    t42268_lv = dest_eq(t42267_ar)
    l42269_lhs = getfield((t42268_lv), 1)
    l42270_rhs = getfield((t42268_lv), 2)
    t42271_lv = t42036_g(l42269_lhs)
    l42272_fv = getfield((t42271_lv), 1)
    l42273_cst = getfield((t42271_lv), 2)
    l42274_pats = getfield((t42271_lv), 3)
    l42275_gen_thm = t450_g(t6899_g, l42272_fv, t42266_a)
    t42276_tp = ((t374_g))(l42272_fv)
    t42277_ar = (t42265_a, t42276_tp, l42270_rhs)
    l42278_rhsc = t42221_g(t42277_ar)
    t42279_rf = ((t632_g))(l42272_fv)
    t42280_c = _R231(l42273_cst, l42274_pats, t42279_rf, l42278_rhsc, l42275_gen_thm)
    return _C232(t42280_c)
end
function t42264_g(t42281_a)
    @nospecialize t42281_a
    return (t42282_a) -> begin
    @nospecialize t42282_a
        return t42264_g(t42281_a, t42282_a)
end
end
function t42283_g(t42284_a)
    @nospecialize t42284_a
    t42285_ar = concl(t42284_a)
    t42286_lv = dest_eq(t42285_ar)
    l42287_l = getfield((t42286_lv), 1)
    l42288_r = getfield((t42286_lv), 2)
    t42289_ar = (((t7544_g))(NIL))(l42287_l)
    return t416_g(t42289_ar, l42288_r)
end
function t42290_g(t42291_a, t42292_a)
    @nospecialize t42291_a
    @nospecialize t42292_a
    l42293_thm = t42030_g(t42292_a)
    t42294_ifr = nothing
    if (t42283_g(l42293_thm))
        t42294_ifr = nothing
    else
        l42295_rw = t42264_g(t42291_a, l42293_thm)
        t42296_ar = t42145_g(l42295_rw)
        t42294_ifr = t42185_g(t42291_a, t42296_ar, _C224(PCons(l42295_rw, NIL)))
    end
    return t42294_ifr
end
function t42290_g(t42297_a)
    @nospecialize t42297_a
    return (t42298_a) -> begin
    @nospecialize t42298_a
        return t42290_g(t42297_a, t42298_a)
end
end
function t42299_g(t42300_a, t42301_a)
    @nospecialize t42300_a
    @nospecialize t42301_a
    t42302_ar = ((t42290_g))(t42301_a)
    t42303_ar = ((ml_curried(ml_list_iter, 2)))(t42302_ar)
    t42304_ar = (((t301_g))(t42303_ar))(t41921_g)
    return ml_list_iter(t42304_ar, t42300_a)
end
function t42299_g(t42305_a)
    @nospecialize t42305_a
    return (t42306_a) -> begin
    @nospecialize t42306_a
        return t42299_g(t42305_a, t42306_a)
end
end
function t42307_g(t42308_a, t42309_a)
    @nospecialize t42308_a
    @nospecialize t42309_a
    l42310_cst = getfield((t42308_a), 1)
    l42311_arity = getfield((t42308_a), 2)
    l42312_fconv = getfield((t42308_a), 3)
    t42313_lv = dest_const(l42310_cst)
    l42314_name = getfield((t42313_lv), 1)
    return t42185_g(t42309_a, (l42314_name, l42311_arity, l42310_cst), _C225(l42312_fconv))
end
function t42307_g(t42315_a)
    @nospecialize t42315_a
    return (t42316_a) -> begin
    @nospecialize t42316_a
        return t42307_g(t42315_a, t42316_a)
end
end
function t42317_g(t42318_a)
    @nospecialize t42318_a
    l42319_rws = t42171_g(nothing)
    t42320_disc = t42299_g(PCons(t11456_g, NIL), l42319_rws)
    return l42319_rws
end
function t42321_g(t42322_a)
    @nospecialize t42322_a
    l42323_rws = t42317_g(nothing)
    t42324_disc = t42299_g(t42322_a, l42323_rws)
    return l42323_rws
end
function t42325_g(t42326_a, t42327_a)
    @nospecialize t42326_a
    @nospecialize t42327_a
    t42328_ar = (((t301_g))(concl))(t325_g)
    t42329_ar = (((t301_g))(t42328_ar))(t41921_g)
    l42330_tmlist = (((t339_g))(t42329_ar))(t42326_a)
    t42331_ar = (((t301_g))(ml_fst))(t1829_g)
    t42332_ar = (((t301_g))(t42331_ar))(t5818_g)
    t42333_ar = (((t301_g))(t42332_ar))(ml_snd)
    t42334_ar = (((t301_g))(t42333_ar))(t2146_g)
    l42335_clist = (((t339_g))(t42334_ar))(l42330_tmlist)
    t42336_ar = ((t42213_g))(t42327_a)
    return ml_list_iter(t42336_ar, l42335_clist)
end
function t42325_g(t42337_a)
    @nospecialize t42337_a
    return (t42338_a) -> begin
    @nospecialize t42338_a
        return t42325_g(t42337_a, t42338_a)
end
end
function t42339_g(t42340_a)
    @nospecialize t42340_a
    l42341_htbl = nothing
    if ((t42340_a) isa _C233)
        l42341_htbl = getfield((t42340_a), :f1)
    else
        throw(Match_failure("compute.ml", 427, 2))
    end
    l42346_dblist = ml_hashtbl_fold((t42342_a) -> begin
    @nospecialize t42342_a
        return (t42343_a) -> begin
    @nospecialize t42343_a
            l42344_db = nothing
            if ((t42343_a) isa MLRef)
                l42344_db = getfield((getfield((t42343_a), :contents)), 1)
            else
                throw(Match_failure("compute.ml", 427, 56))
            end
            return (t42345_a) -> begin
    @nospecialize t42345_a
    return PCons(l42344_db, t42345_a)
end
end
end, l42341_htbl, NIL)
    t42347_cell = MLRef(nothing)
    t42347_cell[] = (t42348_a) -> begin
    @nospecialize t42348_a
        t42349_scrut = t42348_a
        t42350_m = nothing
        t42351_md = false
        if !t42351_md
            if ((t42349_scrut) isa _C227)
                t42350_m = NIL
                t42351_md = true
            end
        end
        if !t42351_md
            l42352_db_ = nothing
            if ((t42349_scrut) isa _C230)
                l42352_db_ = getfield((t42349_scrut), :f1)
                t42350_m = ((t42347_cell[]))(l42352_db_)
                t42351_md = true
            end
        end
        if !t42351_md
            l42353_hcst = nothing
            l42354_rws = nothing
            l42355_tail = nothing
            if ((t42349_scrut) isa _C229)
                l42353_hcst = getfield((getfield((t42349_scrut), :f1)), :f1)
                l42354_rws = getfield((getfield((t42349_scrut), :f1)), :f2)
                l42355_tail = getfield((getfield((t42349_scrut), :f1)), :f3)
                t42356_c = ((t42347_cell[]))(l42355_tail)
                t42350_m = PCons((l42353_hcst, l42354_rws), t42356_c)
                t42351_md = true
            end
        end
        if !t42351_md
            throw(Match_failure("compute.ml", 429, 4))
        end
    return t42350_m
end
    t42357_ar = ml_list_map(t42347_cell[], l42346_dblist)
    l42358_actionlist = ml_list_concat(t42357_ar)
    l42361_dest = (t42359_a) -> begin
    @nospecialize t42359_a
        l42360_thm = nothing
        if ((t42359_a) isa _C232)
            l42360_thm = getfield((getfield((t42359_a), :f1)), :f5)
        else
            throw(Match_failure("compute.ml", 435, 30))
        end
    return l42360_thm
end
    l42369_dest_action = (t42362_a) -> begin
    @nospecialize t42362_a
        t42363_m = nothing
        t42364_md = false
        if !t42364_md
            l42365_hcst = nothing
            l42366_rws = nothing
            if ((getfield((t42362_a), 2)) isa _C224)
                l42365_hcst = getfield((t42362_a), 1)
                l42366_rws = getfield((getfield((t42362_a), 2)), :f1)
                t42367_tp = (((t339_g))(l42361_dest))(l42366_rws)
                t42363_m = (l42365_hcst, t42367_tp)
                t42364_md = true
            end
        end
        if !t42364_md
            l42368_hcst = nothing
            if ((getfield((t42362_a), 2)) isa _C225)
                l42368_hcst = getfield((t42362_a), 1)
                t42363_m = (l42368_hcst, NIL)
                t42364_md = true
            end
        end
        if !t42364_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t42363_m
end
    l42370_rwlist = ml_list_map(l42369_dest_action, l42358_actionlist)
    return l42370_rwlist
end
function t42371_g(t42372_a)
    @nospecialize t42372_a
    l42373_htbl = nothing
    if ((t42372_a) isa _C233)
        l42373_htbl = getfield((t42372_a), :f1)
    else
        throw(Match_failure("compute.ml", 455, 2))
    end
    l42378_dblist = ml_hashtbl_fold((t42374_a) -> begin
    @nospecialize t42374_a
        return (t42375_a) -> begin
    @nospecialize t42375_a
            l42376_db = nothing
            if ((t42375_a) isa MLRef)
                l42376_db = getfield((getfield((t42375_a), :contents)), 1)
            else
                throw(Match_failure("compute.ml", 455, 56))
            end
            return (t42377_a) -> begin
    @nospecialize t42377_a
    return PCons((t42374_a, l42376_db), t42377_a)
end
end
end, l42373_htbl, NIL)
    t42379_cell = MLRef(nothing)
    t42379_cell[] = (t42380_a) -> begin
    @nospecialize t42380_a
        t42381_scrut = t42380_a
        t42382_m = nothing
        t42383_md = false
        if !t42383_md
            if ((t42381_scrut) isa _C227)
                t42382_m = NIL
                t42383_md = true
            end
        end
        if !t42383_md
            l42384_db_ = nothing
            if ((t42381_scrut) isa _C230)
                l42384_db_ = getfield((t42381_scrut), :f1)
                t42382_m = ((t42379_cell[]))(l42384_db_)
                t42383_md = true
            end
        end
        if !t42383_md
            l42385_hcst = nothing
            l42386_rws = nothing
            l42387_tail = nothing
            if ((t42381_scrut) isa _C229)
                l42385_hcst = getfield((getfield((t42381_scrut), :f1)), :f1)
                l42386_rws = getfield((getfield((t42381_scrut), :f1)), :f2)
                l42387_tail = getfield((getfield((t42381_scrut), :f1)), :f3)
                t42388_c = ((t42379_cell[]))(l42387_tail)
                t42382_m = PCons(l42386_rws, t42388_c)
                t42383_md = true
            end
        end
        if !t42383_md
            throw(Match_failure("compute.ml", 457, 4))
        end
    return t42382_m
end
    l42393_actionlist = ml_list_map((t42389_a) -> begin
    @nospecialize t42389_a
        l42390_s = getfield((t42389_a), 1)
        l42391_db = getfield((t42389_a), 2)
        t42392_tp = ((t42379_cell[]))(l42391_db)
    return (l42390_s, t42392_tp)
end, l42378_dblist)
    l42396_dest = (t42394_a) -> begin
    @nospecialize t42394_a
        l42395_thm = nothing
        if ((t42394_a) isa _C232)
            l42395_thm = getfield((getfield((t42394_a), :f1)), :f5)
        else
            throw(Match_failure("compute.ml", 463, 30))
        end
    return l42395_thm
end
    l42403_dest_action = (t42397_a) -> begin
    @nospecialize t42397_a
        t42398_m = nothing
        t42399_md = false
        if !t42399_md
            l42400_rws = nothing
            if ((t42397_a) isa _C224)
                l42400_rws = getfield((t42397_a), :f1)
                t42401_c = (((t339_g))(l42396_dest))(l42400_rws)
                t42398_m = _C235(t42401_c)
                t42399_md = true
            end
        end
        if !t42399_md
            l42402_ecnv = nothing
            if ((t42397_a) isa _C225)
                l42402_ecnv = getfield((t42397_a), :f1)
                t42398_m = _C234(l42402_ecnv)
                t42399_md = true
            end
        end
        if !t42399_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t42398_m
end
    l42408_rwlist = ml_list_map((t42404_a) -> begin
    @nospecialize t42404_a
        l42405_s = getfield((t42404_a), 1)
        l42406_act = getfield((t42404_a), 2)
        t42407_tp = (((t339_g))(l42403_dest_action))(l42406_act)
    return (l42405_s, t42407_tp)
end, l42393_actionlist)
    return l42408_rwlist
end
function t42409_g(t42410_a, t42411_a, t42412_a)
    @nospecialize t42410_a
    @nospecialize t42411_a
    @nospecialize t42412_a
    l42413_bds = getfield((t42410_a), 1)
    l42414_tbds = getfield((t42410_a), 2)
    t42415_lv = dest_const(t42411_a)
    l42416_name = getfield((t42415_lv), 1)
    l42417_ty = getfield((t42415_lv), 2)
    t42418_lv = dest_const(t42412_a)
    l42419_name_ = getfield((t42418_lv), 1)
    l42420_ty_ = getfield((t42418_lv), 2)
    t42421_ifr = nothing
    if (ml_eq(l42416_name, l42419_name_))
        t42422_tryr = nothing
        try
            t42424_tp = t1961_g(l42417_ty, l42420_ty_, l42414_tbds)
            t42422_tryr = (l42413_bds, t42424_tp)
        catch t42425_exn
            if !(t42425_exn isa MLException); rethrow(); end
            t42423_tryd = false
            if !t42423_tryd
                t42422_tryr = ml_raise(_Es237)
                t42423_tryd = true
            end
            if !t42423_tryd; rethrow(); end
        end
        t42421_ifr = t42422_tryr
    else
        t42421_ifr = ml_raise(_Es237)
    end
    return t42421_ifr
end
function t42409_g(t42426_a)
    @nospecialize t42426_a
    return (t42427_a) -> begin
    @nospecialize t42427_a
        return (t42428_a) -> begin
    @nospecialize t42428_a
        return t42409_g(t42426_a, t42427_a, t42428_a)
end
end
end
function t42429_g(t42430_a, t42431_a, t42432_a)
    @nospecialize t42430_a
    @nospecialize t42431_a
    @nospecialize t42432_a
    l42433_bds = getfield((t42430_a), 1)
    l42434_tbds = getfield((t42430_a), 2)
    t42435_scrut = ml_array_get(l42433_bds, t42431_a)
    t42436_m = nothing
    t42437_md = false
    if !t42437_md
        l42438_tm = nothing
        if ((t42435_scrut) isa Some)
            l42438_tm = getfield((getfield((t42435_scrut), :value)), 1)
            t42439_ar = ml_fst(t42432_a)
            t42440_ifr = nothing
            if (aconv(l42438_tm, t42439_ar))
                t42440_ifr = nothing
            else
                t42440_ifr = ml_raise(_Es237)
            end
            t42436_m = t42440_ifr
            t42437_md = true
        end
    end
    if !t42437_md
        if ((t42435_scrut) === nothing)
            t42436_m = ml_array_set!(l42433_bds, t42431_a, Some(t42432_a))
            t42437_md = true
        end
    end
    if !t42437_md
        throw(Match_failure("compute.ml", 496, 10))
    end
    t42441_d = t42436_m
    return (l42433_bds, l42434_tbds)
end
function t42429_g(t42442_a)
    @nospecialize t42442_a
    return (t42443_a) -> begin
    @nospecialize t42443_a
        return (t42444_a) -> begin
    @nospecialize t42444_a
        return t42429_g(t42442_a, t42443_a, t42444_a)
end
end
end
function t42445_g(t42447_a, t42448_a, t42449_a)
    @nospecialize t42447_a
    @nospecialize t42448_a
    @nospecialize t42449_a
    t42450_scrut = (t42448_a, t42449_a)
    t42451_m = nothing
    t42452_md = false
    if !t42452_md
        l42454_pat = nothing
        l42453_pats = nothing
        l42456_arg = nothing
        l42455_args = nothing
        if (((getfield((t42450_scrut), 1)) isa PCons) && ((getfield((t42450_scrut), 2)) isa PCons))
            l42454_pat = getfield((getfield((t42450_scrut), 1)), :head)
            l42453_pats = getfield((getfield((t42450_scrut), 1)), :tail)
            l42456_arg = getfield((getfield((t42450_scrut), 2)), :head)
            l42455_args = getfield((getfield((t42450_scrut), 2)), :tail)
            t42457_ar = t42446_g(t42447_a, l42454_pat, l42456_arg)
            t42451_m = t42445_g(t42457_ar, l42453_pats, l42455_args)
            t42452_md = true
        end
    end
    if !t42452_md
        if (((getfield((t42450_scrut), 1)) isa PNil) && ((getfield((t42450_scrut), 2)) isa PNil))
            t42451_m = t42447_a
            t42452_md = true
        end
    end
    if !t42452_md
        t42451_m = ml_raise(_E209("match_list"))
        t42452_md = true
    end
    if !t42452_md
        throw(Match_failure("compute.ml", 510, 2))
    end
    return t42451_m
end
function t42445_g(t42458_a)
    @nospecialize t42458_a
    return (t42459_a) -> begin
    @nospecialize t42459_a
        return (t42460_a) -> begin
    @nospecialize t42460_a
        return t42445_g(t42458_a, t42459_a, t42460_a)
end
end
end
function t42446_g(t42461_a, t42462_a, t42463_a)
    @nospecialize t42461_a
    @nospecialize t42462_a
    @nospecialize t42463_a
    t42464_scrut = (t42462_a, t42463_a)
    t42465_m = nothing
    t42466_md = false
    if !t42466_md
        l42467_var = nothing
        l42468_arg = nothing
        if ((getfield((t42464_scrut), 1)) isa _C210)
            l42467_var = getfield((getfield((t42464_scrut), 1)), :f1)
            l42468_arg = getfield((t42464_scrut), 2)
            t42465_m = t42429_g(t42461_a, l42467_var, l42468_arg)
            t42466_md = true
        end
    end
    if !t42466_md
        l42469_phead = nothing
        l42470_pargs = nothing
        l42471_head = nothing
        l42472_args = nothing
        if (((getfield((t42464_scrut), 1)) isa _C211) && ((getfield((getfield((t42464_scrut), 2)), 2)) isa _C214))
            l42469_phead = getfield((getfield((t42464_scrut), 1)), :f1)
            l42470_pargs = getfield((getfield((t42464_scrut), 1)), :f2)
            l42471_head = getfield((getfield((getfield((getfield((t42464_scrut), 2)), 2)), :f1)), :f1)
            l42472_args = getfield((getfield((getfield((getfield((t42464_scrut), 2)), 2)), :f1)), :f2)
            t42473_ar = ((t632_g))(l42472_args)
            t42474_ar = ((t632_g))(l42470_pargs)
            t42475_ifr = nothing
            if (ml_eq(t42474_ar, t42473_ar))
                t42476_ar = t42409_g(t42461_a, l42469_phead, l42471_head)
                t42475_ifr = t42445_g(t42476_ar, l42470_pargs, l42472_args)
            else
                t42475_ifr = ml_raise(_Es237)
            end
            t42465_m = t42475_ifr
            t42466_md = true
        end
    end
    if !t42466_md
        t42465_m = ml_raise(_Es237)
        t42466_md = true
    end
    if !t42466_md
        throw(Match_failure("compute.ml", 517, 2))
    end
    return t42465_m
end
function t42446_g(t42477_a)
    @nospecialize t42477_a
    return (t42478_a) -> begin
    @nospecialize t42478_a
        return (t42479_a) -> begin
    @nospecialize t42479_a
        return t42446_g(t42477_a, t42478_a, t42479_a)
end
end
end
function t42480_g(t42481_a, t42482_a)
    @nospecialize t42481_a
    @nospecialize t42482_a
    t42483_cell = MLRef(nothing)
    t42483_cell[] = (t42484_a) -> begin
    @nospecialize t42484_a
        t42485_m = nothing
        t42486_md = false
        if !t42486_md
            if ((t42484_a) isa PNil)
                t42485_m = ml_raise(_Es237)
                t42486_md = true
            end
        end
        if !t42486_md
            l42490_rw = nothing
            l42488_lhs = nothing
            l42489_npv = nothing
            l42487_rwn = nothing
            if (((t42484_a) isa PCons) && ((getfield((t42484_a), :head)) isa _C232))
                l42490_rw = getfield((t42484_a), :head)
                l42488_lhs = getfield((getfield((getfield((t42484_a), :head)), :f1)), :f2)
                l42489_npv = getfield((getfield((getfield((t42484_a), :head)), :f1)), :f3)
                l42487_rwn = getfield((t42484_a), :tail)
                l42491_env = ml_array_make(l42489_npv, nothing)
                t42492_tryr = nothing
                try
                    t42494_rf = t42445_g((l42491_env, t42481_a), l42488_lhs, t42482_a)
                    t42492_tryr = _R238(l42490_rw, t42494_rf)
                catch t42495_exn
                    if !(t42495_exn isa MLException); rethrow(); end
                    t42493_tryd = false
                    if !t42493_tryd
                        if ((t42495_exn) isa _E236)
                            t42492_tryr = ((t42483_cell[]))(l42487_rwn)
                            t42493_tryd = true
                        end
                    end
                    if !t42493_tryd; rethrow(); end
                end
                t42485_m = t42492_tryr
                t42486_md = true
            end
        end
        if !t42486_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t42485_m
end
    return t42483_cell[]
end
function t42480_g(t42496_a)
    @nospecialize t42496_a
    return (t42497_a) -> begin
    @nospecialize t42497_a
        return t42480_g(t42496_a, t42497_a)
end
end
function t42498_g(t42499_a, t42500_a)
    @nospecialize t42499_a
    @nospecialize t42500_a
    t42501_scrut = t42499_a
    t42502_m = nothing
    t42503_md = false
    if !t42503_md
        l42504_head = nothing
        l42505_args = nothing
        l42506_tail = nothing
        l42507_skip = nothing
        if ((getfield((t42501_scrut), :f3)) isa _C230)
            l42504_head = getfield((t42501_scrut), :f1)
            l42505_args = getfield((t42501_scrut), :f2)
            l42506_tail = getfield((getfield((t42501_scrut), :f3)), :f1)
            l42507_skip = getfield((t42501_scrut), :f4)
            t42502_m = _C214(_R212(l42504_head, PCons(t42500_a, l42505_args), l42506_tail, l42507_skip))
            t42503_md = true
        end
    end
    if !t42503_md
        l42508_head = nothing
        l42509_args = nothing
        l42510_skip = nothing
        if ((getfield((t42501_scrut), :f3)) isa _C227)
            l42508_head = getfield((t42501_scrut), :f1)
            l42509_args = getfield((t42501_scrut), :f2)
            l42510_skip = getfield((t42501_scrut), :f4)
            t42502_m = _C214(_R212(l42508_head, PCons(t42500_a, l42509_args), _Cs228, l42510_skip))
            t42503_md = true
        end
    end
    if !t42503_md
        if ((getfield((t42501_scrut), :f3)) isa _C229)
            t42502_m = ml_raise(_E209("comb_ct: yet rules to try"))
            t42503_md = true
        end
    end
    if !t42503_md
        throw(Match_failure("compute.ml", 550, 2))
    end
    return t42502_m
end
function t42498_g(t42511_a)
    @nospecialize t42511_a
    return (t42512_a) -> begin
    @nospecialize t42512_a
        return t42498_g(t42511_a, t42512_a)
end
end
function t42513_g(t42514_a)
    @nospecialize t42514_a
    l42515_env = getfield((t42514_a), 1)
    l42516_t = getfield((t42514_a), 2)
    t42517_scrut = l42516_t
    t42518_m = nothing
    t42519_md = false
    if !t42519_md
        l42520_hc = nothing
        l42521_db = nothing
        l42522_b = nothing
        if (((t42517_scrut) isa _C221) && ((getfield((t42517_scrut), :f2)) isa MLRef))
            l42520_hc = getfield((t42517_scrut), :f1)
            l42521_db = getfield((getfield((getfield((t42517_scrut), :f2)), :contents)), 1)
            l42522_b = getfield((getfield((getfield((t42517_scrut), :f2)), :contents)), 2)
            t42518_m = _C214(_R212(l42520_hc, NIL, l42521_db, l42522_b))
            t42519_md = true
        end
    end
    if !t42519_md
        l42523_i = nothing
        if ((t42517_scrut) isa _C218)
            l42523_i = getfield((t42517_scrut), :f1)
            t42518_m = ml_list_nth(l42515_env, l42523_i)
            t42519_md = true
        end
    end
    if !t42519_md
        if ((t42517_scrut) isa _C219)
            t42518_m = _Cs216
            t42519_md = true
        end
    end
    if !t42519_md
        t42518_m = _C217(_R213(l42515_env, l42516_t))
        t42519_md = true
    end
    if !t42519_md
        throw(Match_failure("compute.ml", 559, 2))
    end
    return t42518_m
end
function t42524_g(t42525_a, t42526_a)
    @nospecialize t42525_a
    @nospecialize t42526_a
    l42527_thm = getfield((t42525_a), 1)
    l42528_lv = getfield((t42525_a), 2)
    t42529_m = nothing
    t42530_md = false
    if !t42530_md
        l42531_tm = nothing
        l42532_v = nothing
        if ((t42526_a) isa Some)
            l42531_tm = getfield((getfield((t42526_a), :value)), 1)
            l42532_v = getfield((getfield((t42526_a), :value)), 2)
            t42533_tp = (((t6794_g))(l42531_tm))(l42527_thm)
            t42529_m = (t42533_tp, PCons(l42532_v, l42528_lv))
            t42530_md = true
        end
    end
    if !t42530_md
        if ((t42526_a) === nothing)
            t42529_m = ml_raise(_E209("inst_rw"))
            t42530_md = true
        end
    end
    if !t42530_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t42529_m
end
function t42524_g(t42534_a)
    @nospecialize t42534_a
    return (t42535_a) -> begin
    @nospecialize t42535_a
        return t42524_g(t42534_a, t42535_a)
end
end
function t42536_g(t42537_a)
    @nospecialize t42537_a
    l42538_th = nothing
    l42539_monitoring = nothing
    l42540_rhs = nothing
    l42541_thm = nothing
    l42542_bds = nothing
    l42543_tysub = nothing
    if ((getfield((getfield((t42537_a), 3)), :f1)) isa _C232)
        l42538_th = getfield((t42537_a), 1)
        l42539_monitoring = getfield((t42537_a), 2)
        l42540_rhs = getfield((getfield((getfield((getfield((t42537_a), 3)), :f1)), :f1)), :f4)
        l42541_thm = getfield((getfield((getfield((getfield((t42537_a), 3)), :f1)), :f1)), :f5)
        l42542_bds = getfield((getfield((getfield((t42537_a), 3)), :f2)), 1)
        l42543_tysub = getfield((getfield((getfield((t42537_a), 3)), :f2)), 2)
    else
        throw(Match_failure("compute.ml", 574, 2))
    end
    l42544_tirhs = t42085_g((l42543_tysub, l42540_rhs))
    l42545_tithm = INST_TYPE(l42543_tysub, l42541_thm)
    t42546_lv = ml_array_fold_left(t42524_g, (l42545_tithm, NIL), l42542_bds)
    l42547_spec_thm = getfield((t42546_lv), 1)
    l42548_venv = getfield((t42546_lv), 2)
    t42549_ifr = nothing
    if (l42539_monitoring)
        t42550_ar = concl(l42547_spec_thm)
        t42549_ifr = ((t4013_g))(t42550_ar)
    end
    t42551_scrut = t42549_ifr
    t42552_m = nothing
    t42553_md = false
    if !t42553_md
        t42554_tp = t42513_g((l42548_venv, l42544_tirhs))
        t42555_tp = (((t41934_g))(l42538_th))(l42547_spec_thm)
        t42552_m = (t42555_tp, t42554_tp)
        t42553_md = true
    end
    if !t42553_md
        throw(Match_failure("compute.ml", 577, 2))
    end
    return t42552_m
end
const t42556_g = let
    ml_ref(nothing)
end
const t42557_g = let
    ml_ref(nothing)
end
function t42558_g(t42559_a)
    @nospecialize t42559_a
    t42560_m = nothing
    t42561_md = false
    if !t42561_md
        l42562_th = nothing
        l42563_head = nothing
        l42564_args = nothing
        l42565_hcst = nothing
        l42566_rls = nothing
        l42567_tail = nothing
        l42568_skip = nothing
        if (((getfield((getfield((t42559_a), 2)), :f3)) isa _C229) && ((getfield((getfield((getfield((getfield((t42559_a), 2)), :f3)), :f1)), :f2)) isa _C224))
            l42562_th = getfield((t42559_a), 1)
            l42563_head = getfield((getfield((t42559_a), 2)), :f1)
            l42564_args = getfield((getfield((t42559_a), 2)), :f2)
            l42565_hcst = getfield((getfield((getfield((getfield((t42559_a), 2)), :f3)), :f1)), :f1)
            l42566_rls = getfield((getfield((getfield((getfield((getfield((t42559_a), 2)), :f3)), :f1)), :f2)), :f1)
            l42567_tail = getfield((getfield((getfield((getfield((t42559_a), 2)), :f3)), :f1)), :f3)
            l42568_skip = getfield((getfield((t42559_a), 2)), :f4)
            t42569_tryr = nothing
            try
                t42571_scrut = ml_deref(t42557_g)
                t42572_m = nothing
                t42573_md = false
                if !t42573_md
                    if ((t42571_scrut) === nothing)
                        t42572_m = nothing
                        t42573_md = true
                    end
                end
                if !t42573_md
                    l42574_p = nothing
                    if ((t42571_scrut) isa Some)
                        l42574_p = getfield((t42571_scrut), :value)
                        t42575_ifr = nothing
                        if (((l42574_p))(l42563_head))
                            t42575_ifr = ml_raise(_Es237)
                        end
                        t42572_m = t42575_ifr
                        t42573_md = true
                    end
                end
                if !t42573_md
                    throw(Match_failure("compute.ml", 590, 15))
                end
                t42576_scrut = t42572_m
                t42577_m = nothing
                t42578_md = false
                if !t42578_md
                    t42579_tryr = nothing
                    try
                        t42579_tryr = ((((t7544_g))(NIL))(l42565_hcst))(l42563_head)
                    catch t42581_exn
                        if !(t42581_exn isa MLException); rethrow(); end
                        t42580_tryd = false
                        if !t42580_tryd
                            t42579_tryr = ml_raise(_Es237)
                            t42580_tryd = true
                        end
                        if !t42580_tryd; rethrow(); end
                    end
                    t42582_lv = t42579_tryr
                    l42583_tytheta = getfield((t42582_lv), 3)
                    l42584_rule_inst = ((((t42480_g))(l42583_tytheta))(l42564_args))(l42566_rls)
                    t42585_scrut = ml_deref(t42556_g)
                    t42586_m = nothing
                    t42587_md = false
                    if !t42587_md
                        if ((t42585_scrut) === nothing)
                            t42586_m = false
                            t42587_md = true
                        end
                    end
                    if !t42587_md
                        l42588_f = nothing
                        if ((t42585_scrut) isa Some)
                            l42588_f = getfield((t42585_scrut), :value)
                            t42586_m = ((l42588_f))(l42563_head)
                            t42587_md = true
                        end
                    end
                    if !t42587_md
                        throw(Match_failure("compute.ml", 593, 16))
                    end
                    l42589_mon = t42586_m
                    l42590_insted = t42536_g((l42562_th, l42589_mon, l42584_rule_inst))
                    t42577_m = (true, l42590_insted)
                    t42578_md = true
                end
                if !t42578_md
                    throw(Match_failure("compute.ml", 590, 6))
                end
                t42569_tryr = t42577_m
            catch t42591_exn
                if !(t42591_exn isa MLException); rethrow(); end
                t42570_tryd = false
                if !t42570_tryd
                    if ((t42591_exn) isa _E236)
                        t42569_tryr = t42558_g((l42562_th, _R212(l42563_head, l42564_args, l42567_tail, l42568_skip)))
                        t42570_tryd = true
                    end
                end
                if !t42570_tryd; rethrow(); end
            end
            t42560_m = t42569_tryr
            t42561_md = true
        end
    end
    if !t42561_md
        l42592_th = nothing
        l42593_head = nothing
        l42594_args = nothing
        l42595_hcst = nothing
        l42596_fconv = nothing
        l42597_tail = nothing
        l42598_skip = nothing
        if (((getfield((getfield((t42559_a), 2)), :f3)) isa _C229) && ((getfield((getfield((getfield((getfield((t42559_a), 2)), :f3)), :f1)), :f2)) isa _C225))
            l42592_th = getfield((t42559_a), 1)
            l42593_head = getfield((getfield((t42559_a), 2)), :f1)
            l42594_args = getfield((getfield((t42559_a), 2)), :f2)
            l42595_hcst = getfield((getfield((getfield((getfield((t42559_a), 2)), :f3)), :f1)), :f1)
            l42596_fconv = getfield((getfield((getfield((getfield((getfield((t42559_a), 2)), :f3)), :f1)), :f2)), :f1)
            l42597_tail = getfield((getfield((getfield((getfield((t42559_a), 2)), :f3)), :f1)), :f3)
            l42598_skip = getfield((getfield((t42559_a), 2)), :f4)
            t42599_tryr = nothing
            try
                t42601_ar = ((t41932_g))(l42592_th)
                t42602_lv = ((l42596_fconv))(t42601_ar)
                l42603_thm = getfield((t42602_lv), 1)
                l42604_ft = getfield((t42602_lv), 2)
                t42605_tp = (((t41934_g))(l42592_th))(l42603_thm)
                t42606_tp = (t42605_tp, l42604_ft)
                t42599_tryr = (true, t42606_tp)
            catch t42607_exn
                if !(t42607_exn isa MLException); rethrow(); end
                t42600_tryd = false
                if !t42600_tryd
                    t42599_tryr = t42558_g((l42592_th, _R212(l42593_head, l42594_args, l42597_tail, l42598_skip)))
                    t42600_tryd = true
                end
                if !t42600_tryd; rethrow(); end
            end
            t42560_m = t42599_tryr
            t42561_md = true
        end
    end
    if !t42561_md
        l42608_th = getfield((t42559_a), 1)
        l42609_cst = getfield((t42559_a), 2)
        t42560_m = (false, (l42608_th, _C214(l42609_cst)))
        t42561_md = true
    end
    if !t42561_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t42560_m
end
const t42610_g = let
    ml_ref(true)
end
const t42611_g = let
    t42321_g
end
const t42612_g = let
    t42371_g
end
function t42613_g(t42614_a)
    @nospecialize t42614_a
    t42615_m = nothing
    t42616_md = false
    if !t42616_md
        l42617_th = nothing
        if ((getfield((t42614_a), 2)) isa _C204)
            l42617_th = getfield((t42614_a), 1)
            t42615_m = l42617_th
            t42616_md = true
        end
    end
    if !t42616_md
        l42618_th = nothing
        l42619_mka = nothing
        l42620_thb = nothing
        l42621_ctx = nothing
        if ((getfield((t42614_a), 2)) isa _C206)
            l42618_th = getfield((t42614_a), 1)
            l42619_mka = getfield((getfield((getfield((t42614_a), 2)), :f1)), 1)
            l42620_thb = getfield((getfield((getfield((getfield((t42614_a), 2)), :f1)), 2)), 1)
            l42621_ctx = getfield((getfield((t42614_a), 2)), :f2)
            t42622_tp = (((l42619_mka))(l42618_th))(l42620_thb)
            t42623_ar = (t42622_tp, l42621_ctx)
            t42615_m = t42613_g(t42623_ar)
            t42616_md = true
        end
    end
    if !t42616_md
        l42624_th = nothing
        l42625_mka = nothing
        l42626_tha = nothing
        l42627_ctx = nothing
        if ((getfield((t42614_a), 2)) isa _C207)
            l42624_th = getfield((t42614_a), 1)
            l42625_mka = getfield((getfield((getfield((t42614_a), 2)), :f1)), 1)
            l42626_tha = getfield((getfield((getfield((getfield((t42614_a), 2)), :f1)), 3)), 1)
            l42627_ctx = getfield((getfield((t42614_a), 2)), :f2)
            t42628_tp = (((l42625_mka))(l42626_tha))(l42624_th)
            t42629_ar = (t42628_tp, l42627_ctx)
            t42615_m = t42613_g(t42629_ar)
            t42616_md = true
        end
    end
    if !t42616_md
        l42630_th = nothing
        l42631_mkl = nothing
        l42632_ctx = nothing
        if ((getfield((t42614_a), 2)) isa _C208)
            l42630_th = getfield((t42614_a), 1)
            l42631_mkl = getfield((getfield((t42614_a), 2)), :f1)
            l42632_ctx = getfield((getfield((t42614_a), 2)), :f2)
            t42633_tp = ((l42631_mkl))(l42630_th)
            t42634_ar = (t42633_tp, l42632_ctx)
            t42615_m = t42613_g(t42634_ar)
            t42616_md = true
        end
    end
    if !t42616_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t42615_m
end
function t42635_g(t42636_a, t42637_a)
    @nospecialize t42636_a
    @nospecialize t42637_a
    t42638_tp = t42221_g((t42636_a, NIL, t42637_a))
    t42639_ar = (NIL, t42638_tp)
    t42640_tp = t42513_g(t42639_ar)
    t42641_tp = ((t41933_g))(t42637_a)
    t42642_tp = (t42641_tp, t42640_tp)
    return (t42642_tp, _Cs205)
end
function t42635_g(t42643_a)
    @nospecialize t42643_a
    return (t42644_a) -> begin
    @nospecialize t42644_a
        return t42635_g(t42643_a, t42644_a)
end
end
function t42645_g(t42647_a)
    @nospecialize t42647_a
    t42648_m = nothing
    t42649_md = false
    if !t42649_md
        l42650_th = nothing
        l42651_env = nothing
        l42652_a = nothing
        l42653_args = nothing
        l42654_stk = nothing
        if (((getfield((getfield((t42647_a), 1)), 2)) isa _C217) && ((getfield((getfield((getfield((getfield((t42647_a), 1)), 2)), :f1)), :f2)) isa _C222))
            l42650_th = getfield((getfield((t42647_a), 1)), 1)
            l42651_env = getfield((getfield((getfield((getfield((t42647_a), 1)), 2)), :f1)), :f1)
            l42652_a = getfield((getfield((getfield((getfield((getfield((t42647_a), 1)), 2)), :f1)), :f2)), :f1)
            l42653_args = getfield((getfield((getfield((getfield((getfield((t42647_a), 1)), 2)), :f1)), :f2)), :f2)
            l42654_stk = getfield((t42647_a), 2)
            t42655_ar = (((t268_g))(t42513_g))(l42651_env)
            t42656_ar = ((t41943_g))(t42655_ar)
            t42657_lv = t463_g(t42656_ar, l42653_args, (l42650_th, l42654_stk))
            l42658_tha = getfield((t42657_lv), 1)
            l42659_stka = getfield((t42657_lv), 2)
            t42660_tp = t42513_g((l42651_env, l42652_a))
            t42661_tp = (l42658_tha, t42660_tp)
            t42662_ar = (t42661_tp, l42659_stka)
            t42648_m = t42645_g(t42662_ar)
            t42649_md = true
        end
    end
    if !t42649_md
        l42663_th = nothing
        l42664_env = nothing
        l42665_body = nothing
        l42666_mka = nothing
        l42667_thb = nothing
        l42668_cl = nothing
        l42669_s_ = nothing
        if ((((getfield((getfield((t42647_a), 1)), 2)) isa _C217) && ((getfield((getfield((getfield((getfield((t42647_a), 1)), 2)), :f1)), :f2)) isa _C223)) && ((getfield((t42647_a), 2)) isa _C206))
            l42663_th = getfield((getfield((t42647_a), 1)), 1)
            l42664_env = getfield((getfield((getfield((getfield((t42647_a), 1)), 2)), :f1)), :f1)
            l42665_body = getfield((getfield((getfield((getfield((getfield((t42647_a), 1)), 2)), :f1)), :f2)), :f1)
            l42666_mka = getfield((getfield((getfield((t42647_a), 2)), :f1)), 1)
            l42667_thb = getfield((getfield((getfield((getfield((t42647_a), 2)), :f1)), 2)), 1)
            l42668_cl = getfield((getfield((getfield((getfield((t42647_a), 2)), :f1)), 2)), 2)
            l42669_s_ = getfield((getfield((t42647_a), 2)), :f2)
            t42670_tp = t42513_g((PCons(l42668_cl, l42664_env), l42665_body))
            t42671_ar = (((l42666_mka))(l42663_th))(l42667_thb)
            t42672_tp = t41935_g(t42671_ar)
            t42673_tp = (t42672_tp, t42670_tp)
            t42674_ar = (t42673_tp, l42669_s_)
            t42648_m = t42645_g(t42674_ar)
            t42649_md = true
        end
    end
    if !t42649_md
        l42675_th = nothing
        l42676_cargs = nothing
        l42677_stk = nothing
        if ((getfield((getfield((t42647_a), 1)), 2)) isa _C214)
            l42675_th = getfield((getfield((t42647_a), 1)), 1)
            l42676_cargs = getfield((getfield((getfield((t42647_a), 1)), 2)), :f1)
            l42677_stk = getfield((t42647_a), 2)
            t42678_lv = t42558_g((l42675_th, l42676_cargs))
            l42679_reduced = getfield((t42678_lv), 1)
            l42680_clos = getfield((t42678_lv), 2)
            t42681_ifr = nothing
            if (l42679_reduced)
                t42681_ifr = t42645_g((l42680_clos, l42677_stk))
            else
                t42681_ifr = t42646_g((l42680_clos, l42677_stk))
            end
            t42648_m = t42681_ifr
            t42649_md = true
        end
    end
    if !t42649_md
        l42682_clos = getfield((t42647_a), 1)
        l42683_stk = getfield((t42647_a), 2)
        t42648_m = t42646_g((l42682_clos, l42683_stk))
        t42649_md = true
    end
    if !t42649_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t42648_m
end
function t42646_g(t42684_a)
    @nospecialize t42684_a
    t42685_m = nothing
    t42686_md = false
    if !t42686_md
        l42687_hcl = nothing
        l42688_mka = nothing
        l42689_clos = nothing
        l42690_ctx = nothing
        if ((getfield((t42684_a), 2)) isa _C206)
            l42687_hcl = getfield((t42684_a), 1)
            l42688_mka = getfield((getfield((getfield((t42684_a), 2)), :f1)), 1)
            l42689_clos = getfield((getfield((getfield((t42684_a), 2)), :f1)), 2)
            l42690_ctx = getfield((getfield((t42684_a), 2)), :f2)
            l42691_new_state = (l42689_clos, _C207((l42688_mka, false, l42687_hcl), l42690_ctx))
            t42692_ifr = nothing
            if (t42152_g(l42687_hcl))
                t42692_ifr = t42646_g(l42691_new_state)
            else
                t42692_ifr = t42645_g(l42691_new_state)
            end
            t42685_m = t42692_ifr
            t42686_md = true
        end
    end
    if !t42686_md
        l42693_thb = nothing
        l42694_v = nothing
        l42695_mka = nothing
        l42696_th = nothing
        l42697_cargs = nothing
        l42698_stk = nothing
        if (((getfield((t42684_a), 2)) isa _C207) && (((getfield((getfield((getfield((t42684_a), 2)), :f1)), 2)) === false) && ((getfield((getfield((getfield((getfield((t42684_a), 2)), :f1)), 3)), 2)) isa _C214)))
            l42693_thb = getfield((getfield((t42684_a), 1)), 1)
            l42694_v = getfield((getfield((t42684_a), 1)), 2)
            l42695_mka = getfield((getfield((getfield((t42684_a), 2)), :f1)), 1)
            l42696_th = getfield((getfield((getfield((getfield((t42684_a), 2)), :f1)), 3)), 1)
            l42697_cargs = getfield((getfield((getfield((getfield((getfield((t42684_a), 2)), :f1)), 3)), 2)), :f1)
            l42698_stk = getfield((getfield((t42684_a), 2)), :f2)
            t42699_tp = ((t41932_g))(l42693_thb)
            t42700_ar = (t42699_tp, l42694_v)
            t42701_tp = t42498_g(l42697_cargs, t42700_ar)
            t42702_tp = (((l42695_mka))(l42696_th))(l42693_thb)
            t42703_tp = (t42702_tp, t42701_tp)
            t42704_ar = (t42703_tp, l42698_stk)
            t42685_m = t42645_g(t42704_ar)
            t42686_md = true
        end
    end
    if !t42686_md
        l42705_thb = nothing
        l42706_mka = nothing
        l42707_th = nothing
        l42708_stk = nothing
        if (((getfield((getfield((t42684_a), 1)), 2)) isa _C215) && (((getfield((t42684_a), 2)) isa _C207) && (((getfield((getfield((getfield((t42684_a), 2)), :f1)), 2)) === false) && ((getfield((getfield((getfield((getfield((t42684_a), 2)), :f1)), 3)), 2)) isa _C215))))
            l42705_thb = getfield((getfield((t42684_a), 1)), 1)
            l42706_mka = getfield((getfield((getfield((t42684_a), 2)), :f1)), 1)
            l42707_th = getfield((getfield((getfield((getfield((t42684_a), 2)), :f1)), 3)), 1)
            l42708_stk = getfield((getfield((t42684_a), 2)), :f2)
            t42709_tp = (((l42706_mka))(l42707_th))(l42705_thb)
            t42710_tp = (t42709_tp, _Cs216)
            t42711_ar = (t42710_tp, l42708_stk)
            t42685_m = t42646_g(t42711_ar)
            t42686_md = true
        end
    end
    if !t42686_md
        l42712_clos = getfield((t42684_a), 1)
        l42713_stk = getfield((t42684_a), 2)
        t42685_m = (l42712_clos, l42713_stk)
        t42686_md = true
    end
    if !t42686_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t42685_m
end
function t42714_g(t42716_a)
    @nospecialize t42716_a
    t42717_m = nothing
    t42718_md = false
    if !t42718_md
        l42719_th = nothing
        l42720_env = nothing
        l42721_t = nothing
        l42722_stk = nothing
        if (((getfield((getfield((t42716_a), 1)), 2)) isa _C217) && ((getfield((getfield((getfield((getfield((t42716_a), 1)), 2)), :f1)), :f2)) isa _C223))
            l42719_th = getfield((getfield((t42716_a), 1)), 1)
            l42720_env = getfield((getfield((getfield((getfield((t42716_a), 1)), 2)), :f1)), :f1)
            l42721_t = getfield((getfield((getfield((getfield((getfield((t42716_a), 1)), 2)), :f1)), :f2)), :f1)
            l42722_stk = getfield((t42716_a), 2)
            t42723_lv = t41978_g((l42719_th, l42722_stk))
            l42724_thb = getfield((t42723_lv), 1)
            l42725_stk_ = getfield((t42723_lv), 2)
            t42726_tp = t42513_g((PCons(_Cs216, l42720_env), l42721_t))
            t42727_tp = (l42724_thb, t42726_tp)
            t42728_ar = (t42727_tp, l42725_stk_)
            t42729_ar = t42645_g(t42728_ar)
            t42717_m = t42714_g(t42729_ar)
            t42718_md = true
        end
    end
    if !t42718_md
        l42730_stk = nothing
        if ((getfield((getfield((t42716_a), 1)), 2)) isa _C217)
            l42730_stk = getfield((t42716_a), 2)
            t42717_m = ml_raise(_E209("strong"))
            t42718_md = true
        end
    end
    if !t42718_md
        l42731_th = nothing
        l42732_args = nothing
        l42733_skip = nothing
        l42734_stk = nothing
        if ((getfield((getfield((t42716_a), 1)), 2)) isa _C214)
            l42731_th = getfield((getfield((t42716_a), 1)), 1)
            l42732_args = getfield((getfield((getfield((getfield((t42716_a), 1)), 2)), :f1)), :f2)
            l42733_skip = getfield((getfield((getfield((getfield((t42716_a), 1)), 2)), :f1)), :f4)
            l42734_stk = getfield((t42716_a), 2)
            t42735_lv = t42159_g(l42733_skip, l42732_args)
            l42736_argssk = getfield((t42735_lv), 1)
            l42737_argsrd = getfield((t42735_lv), 2)
            t42738_ar = ((t41960_g))(ml_snd)
            t42739_lv = t463_g(t42738_ar, l42736_argssk, (l42731_th, l42734_stk))
            l42740_th_ = getfield((t42739_lv), 1)
            l42741_stk_ = getfield((t42739_lv), 2)
            t42742_ar = ((t41943_g))(ml_snd)
            t42743_lv = t463_g(t42742_ar, l42737_argsrd, (l42740_th_, l42741_stk_))
            l42744_th__ = getfield((t42743_lv), 1)
            l42745_stk__ = getfield((t42743_lv), 2)
            t42717_m = t42715_g((l42744_th__, l42745_stk__))
            t42718_md = true
        end
    end
    if !t42718_md
        l42746_th = nothing
        l42747_stk = nothing
        if ((getfield((getfield((t42716_a), 1)), 2)) isa _C215)
            l42746_th = getfield((getfield((t42716_a), 1)), 1)
            l42747_stk = getfield((t42716_a), 2)
            t42717_m = t42715_g((l42746_th, l42747_stk))
            t42718_md = true
        end
    end
    if !t42718_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t42717_m
end
function t42715_g(t42748_a)
    @nospecialize t42748_a
    t42749_m = nothing
    t42750_md = false
    if !t42750_md
        l42751_th = nothing
        if ((getfield((t42748_a), 2)) isa _C204)
            l42751_th = getfield((t42748_a), 1)
            t42749_m = l42751_th
            t42750_md = true
        end
    end
    if !t42750_md
        l42752_th = nothing
        l42753_mka = nothing
        l42754_tha = nothing
        l42755_ctx = nothing
        if (((getfield((t42748_a), 2)) isa _C207) && (((getfield((getfield((getfield((t42748_a), 2)), :f1)), 2)) === false) && ((getfield((getfield((getfield((getfield((t42748_a), 2)), :f1)), 3)), 2)) isa _C215)))
            l42752_th = getfield((t42748_a), 1)
            l42753_mka = getfield((getfield((getfield((t42748_a), 2)), :f1)), 1)
            l42754_tha = getfield((getfield((getfield((getfield((t42748_a), 2)), :f1)), 3)), 1)
            l42755_ctx = getfield((getfield((t42748_a), 2)), :f2)
            t42756_tp = (((l42753_mka))(l42754_tha))(l42752_th)
            t42757_tp = (t42756_tp, _Cs216)
            t42758_ar = (t42757_tp, l42755_ctx)
            t42759_ar = t42645_g(t42758_ar)
            t42749_m = t42714_g(t42759_ar)
            t42750_md = true
        end
    end
    if !t42750_md
        l42760_th = nothing
        l42761_mka = nothing
        l42762_clos = nothing
        l42763_ctx = nothing
        if (((getfield((t42748_a), 2)) isa _C207) && ((getfield((getfield((getfield((t42748_a), 2)), :f1)), 2)) === false))
            l42760_th = getfield((t42748_a), 1)
            l42761_mka = getfield((getfield((getfield((t42748_a), 2)), :f1)), 1)
            l42762_clos = getfield((getfield((getfield((t42748_a), 2)), :f1)), 3)
            l42763_ctx = getfield((getfield((t42748_a), 2)), :f2)
            t42749_m = ml_raise(_E209("strong_up"))
            t42750_md = true
        end
    end
    if !t42750_md
        l42764_th = nothing
        l42765_mka = nothing
        l42766_clos = nothing
        l42767_ctx = nothing
        if ((getfield((t42748_a), 2)) isa _C206)
            l42764_th = getfield((t42748_a), 1)
            l42765_mka = getfield((getfield((getfield((t42748_a), 2)), :f1)), 1)
            l42766_clos = getfield((getfield((getfield((t42748_a), 2)), :f1)), 2)
            l42767_ctx = getfield((getfield((t42748_a), 2)), :f2)
            t42768_ar = t42645_g((l42766_clos, _C207((l42765_mka, true, (l42764_th, _Cs216)), l42767_ctx)))
            t42749_m = t42714_g(t42768_ar)
            t42750_md = true
        end
    end
    if !t42750_md
        l42769_th = nothing
        l42770_mka = nothing
        l42771_tha = nothing
        l42772_ctx = nothing
        if (((getfield((t42748_a), 2)) isa _C207) && ((getfield((getfield((getfield((t42748_a), 2)), :f1)), 2)) === true))
            l42769_th = getfield((t42748_a), 1)
            l42770_mka = getfield((getfield((getfield((t42748_a), 2)), :f1)), 1)
            l42771_tha = getfield((getfield((getfield((getfield((t42748_a), 2)), :f1)), 3)), 1)
            l42772_ctx = getfield((getfield((t42748_a), 2)), :f2)
            t42773_tp = (((l42770_mka))(l42771_tha))(l42769_th)
            t42774_ar = (t42773_tp, l42772_ctx)
            t42749_m = t42715_g(t42774_ar)
            t42750_md = true
        end
    end
    if !t42750_md
        l42775_th = nothing
        l42776_mkl = nothing
        l42777_ctx = nothing
        if ((getfield((t42748_a), 2)) isa _C208)
            l42775_th = getfield((t42748_a), 1)
            l42776_mkl = getfield((getfield((t42748_a), 2)), :f1)
            l42777_ctx = getfield((getfield((t42748_a), 2)), :f2)
            t42778_tp = ((l42776_mkl))(l42775_th)
            t42779_ar = (t42778_tp, l42777_ctx)
            t42749_m = t42715_g(t42779_ar)
            t42750_md = true
        end
    end
    if !t42750_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t42749_m
end
function t42780_g(t42781_a)
    @nospecialize t42781_a
    t42782_ar = ((t42635_g))(t42781_a)
    t42783_ar = (((t301_g))(t41936_g))(t42714_g)
    t42784_ar = (((t301_g))(t42783_ar))(t42645_g)
    return (((t301_g))(t42784_ar))(t42782_ar)
end
function t42785_g(t42786_a)
    @nospecialize t42786_a
    t42787_ar = ((t42635_g))(t42786_a)
    t42791_ar = (((t301_g))(t41936_g))((t42788_a) -> begin
    @nospecialize t42788_a
        l42789_th = getfield((getfield((t42788_a), 1)), 1)
        l42790_stk = getfield((t42788_a), 2)
    return t42613_g((l42789_th, l42790_stk))
end)
    t42792_ar = (((t301_g))(t42791_ar))(t42645_g)
    return (((t301_g))(t42792_ar))(t42787_ar)
end
function t42793_g(t42794_a, t42795_a, t42796_a)
    @nospecialize t42794_a
    @nospecialize t42795_a
    @nospecialize t42796_a
    l42797_thm = ((t42795_a))(t42796_a)
    t42798_ar = concl(l42797_thm)
    t42799_tp = ((t5819_g))(t42798_ar)
    t42800_ar = (t42794_a, NIL, t42799_tp)
    t42801_tp = t42221_g(t42800_ar)
    t42802_ar = (NIL, t42801_tp)
    t42803_tp = t42513_g(t42802_ar)
    return (l42797_thm, t42803_tp)
end
function t42793_g(t42804_a)
    @nospecialize t42804_a
    return (t42805_a) -> begin
    @nospecialize t42805_a
        return (t42806_a) -> begin
    @nospecialize t42806_a
        return t42793_g(t42804_a, t42805_a, t42806_a)
end
end
end
function t42807_g(t42808_a, t42809_a)
    @nospecialize t42808_a
    @nospecialize t42809_a
    l42810_cst = getfield((t42808_a), 1)
    l42811_arity = getfield((t42808_a), 2)
    l42812_conv = getfield((t42808_a), 3)
    t42813_tp = (((t42793_g))(t42809_a))(l42812_conv)
    t42814_ar = (l42810_cst, l42811_arity, t42813_tp)
    return t42307_g(t42814_ar, t42809_a)
end
function t42807_g(t42815_a)
    @nospecialize t42815_a
    return (t42816_a) -> begin
    @nospecialize t42816_a
        return t42807_g(t42815_a, t42816_a)
end
end
function t42817_g(t42818_a, t42819_a, t42820_a)
    @nospecialize t42818_a
    @nospecialize t42819_a
    @nospecialize t42820_a
    t42821_tryr = nothing
    try
        t42823_lv = dest_const(t42819_a)
        l42824_name = getfield((t42823_lv), 1)
        t42821_tryr = t42201_g(t42818_a, l42824_name, t42820_a)
    catch t42825_exn
        if !(t42825_exn isa MLException); rethrow(); end
        t42822_tryd = false
        if !t42822_tryd
            t42821_tryr = ml_failwith("set_skip")
            t42822_tryd = true
        end
        if !t42822_tryd; rethrow(); end
    end
    return t42821_tryr
end
function t42817_g(t42826_a)
    @nospecialize t42826_a
    return (t42827_a) -> begin
    @nospecialize t42827_a
        return (t42828_a) -> begin
    @nospecialize t42828_a
        return t42817_g(t42826_a, t42827_a, t42828_a)
end
end
end
const t42829_g = let
    t42830_c = ml_list_map(t42028_g, PCons(t13940_g, PCons(t13999_g, PCons(t13764_g, PCons(t11544_g, PCons(t11547_g, PCons(t11550_g, PCons(t11538_g, NIL))))))))
    t42831_c = ((t42029_g))(t40985_g)
    PCons(t42831_c, t42830_c)
end
function t42832_g(t42833_a)
    @nospecialize t42833_a
    l42834_base = t42321_g(t42829_g)
    t42835_ar = t5809_g("COND: bool -> A -> A -> A")
    t42836_scrut = t42817_g(l42834_base, t42835_ar, nothing)
    t42837_m = nothing
    t42838_md = false
    if !t42838_md
        t42837_m = l42834_base
        t42838_md = true
    end
    if !t42838_md
        throw(Match_failure("compute.ml", 762, 2))
    end
    return t42837_m
end
function t42839_g(t42840_a)
    @nospecialize t42840_a
    l42841_basic_rws0 = ((t11213_g))(nothing)
    l42842_lhs_lambda_rules = (((t339_g))(t6839_g))(PCons(t13618_g, PCons(t11530_g, PCons(t11533_g, NIL))))
    l42845_basic_rws = ml_list_filter((t42843_a) -> begin
    @nospecialize t42843_a
        t42844_ar = t764_g(t42843_a, l42842_lhs_lambda_rules)
    return ml_not(t42844_ar)
end, l42841_basic_rws0)
    t42846_ar = ml_list_map(t42028_g, l42845_basic_rws)
    l42847_cs = t42611_g(t42846_ar)
    t42848_ar = ((t11216_g))(nothing)
    t42857_disc = ml_list_iter((t42849_a) -> begin
    @nospecialize t42849_a
        l42850_pat = getfield((getfield((t42849_a), 2)), 1)
        l42851_the_conv = getfield((getfield((t42849_a), 2)), 2)
        t42852_lv = ((t1829_g))(l42850_pat)
        l42853_cst = getfield((t42852_lv), 1)
        l42854_args = getfield((t42852_lv), 2)
        t42855_tp = ((t632_g))(l42854_args)
        t42856_ar = (l42853_cst, t42855_tp, l42851_the_conv)
    return t42807_g(t42856_ar, l42847_cs)
end, t42848_ar)
    t42858_tp = t5809_g("LET:(A->B)->A->B")
    t42859_ar = (t42858_tp, 2, t41728_g)
    t42860_disc = t42807_g(t42859_ar, l42847_cs)
    t42861_ar = t5809_g("COND: bool -> A -> A -> A")
    t42862_disc = t42817_g(l42847_cs, t42861_ar, nothing)
    return l42847_cs
end
const t42863_g = let
    t42832_g(nothing)
end
const t42864_g = let
    (((t289_g))(t42299_g))(t42863_g)
end
const t42865_g = let
    t42866_ar = (((t289_g))(t42807_g))(t42863_g)
    ((ml_curried(ml_list_iter, 2)))(t42866_ar)
end
const t42867_g = let
    t42868_ar = ((t42213_g))(t42863_g)
    ((ml_curried(ml_list_iter, 2)))(t42868_ar)
end
const t42869_g = let
    (((t289_g))(t42325_g))(t42863_g)
end
const t42870_g = let
    t42780_g(t42863_g)
end
const t42871_g = let
    ((t6333_g))(t42870_g)
end
const t42872_g = let
    ((t8871_g))(t42870_g)
end
function t42873_g(t42874_a, t42875_a)
    @nospecialize t42874_a
    @nospecialize t42875_a
    t42876_ar = dest_const(t42875_a)
    t42877_ar = ml_fst(t42876_ar)
    t42878_ar = dest_const(t42874_a)
    t42879_ar = ml_fst(t42878_ar)
    return ml_eq(t42879_ar, t42877_ar)
end
function t42873_g(t42880_a)
    @nospecialize t42880_a
    return (t42881_a) -> begin
    @nospecialize t42881_a
        return t42873_g(t42880_a, t42881_a)
end
end
function t42882_g(t42883_a)
    @nospecialize t42883_a
    t42884_m = nothing
    t42885_md = false
    if !t42885_md
        if ((t42883_a) isa PNil)
            t42884_m = ((t284_g))(false)
            t42885_md = true
        end
    end
    if !t42885_md
        l42886_x = nothing
        if (((t42883_a) isa PCons) && ((getfield((t42883_a), :tail)) isa PNil))
            l42886_x = getfield((t42883_a), :head)
            t42884_m = ((t42873_g))(l42886_x)
            t42885_md = true
        end
    end
    if !t42885_md
        l42888_h = nothing
        l42887_t = nothing
        if ((t42883_a) isa PCons)
            l42888_h = getfield((t42883_a), :head)
            l42887_t = getfield((t42883_a), :tail)
            t42884_m = (t42889_a) -> begin
    @nospecialize t42889_a
                t42890_bl = t42873_g(l42888_h, t42889_a)
                t42891_br = true
                if !(t42890_bl)
                    t42891_br = (((t42882_g))(l42887_t))(t42889_a)
                end
    return t42891_br
end
            t42885_md = true
        end
    end
    if !t42885_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t42884_m
end
function t42892_g(t42893_a)
    @nospecialize t42893_a
    t42894_c = t42882_g(t42893_a)
    t42895_tp = Some(t42894_c)
    t42896_ar = (t42557_g, t42895_tp)
    return (((t41862_g))(t42896_ar))(t42870_g)
end
const t42897_g = let
    (((t301_g))(t8871_g))(t42892_g)
end
const t42898_g = let
    (((t301_g))(t6333_g))(t42892_g)
end
# source compute.ml:813:1150904
