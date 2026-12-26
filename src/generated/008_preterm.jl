# Generated from HOL Light source `preterm.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# Type and constructor declarations from preterm.ml
mutable struct _C14
    f1;
end
ml_tag(::_C14) = 1000000
ml_fields(x::_C14) = (x.f1)
mutable struct _C15
    f1;
    f2;
end
ml_tag(::_C15) = 1000001
ml_fields(x::_C15) = (x.f1, x.f2)
mutable struct _C16
    f1;
end
ml_tag(::_C16) = 1000002
ml_fields(x::_C16) = (x.f1)
mutable struct _C17
    f1;
    f2;
end
ml_tag(::_C17) = 1000000
ml_fields(x::_C17) = (x.f1, x.f2)
mutable struct _C18
    f1;
    f2;
end
ml_tag(::_C18) = 1000001
ml_fields(x::_C18) = (x.f1, x.f2)
mutable struct _C19
    f1;
    f2;
end
ml_tag(::_C19) = 1000002
ml_fields(x::_C19) = (x.f1, x.f2)
mutable struct _C20
    f1;
    f2;
end
ml_tag(::_C20) = 1000003
ml_fields(x::_C20) = (x.f1, x.f2)
mutable struct _C21
    f1;
    f2;
end
ml_tag(::_C21) = 1000004
ml_fields(x::_C21) = (x.f1, x.f2)
# source preterm.ml:18:133566
const t4062_g = let
    ml_ref(true)
end
# source preterm.ml:25:133931
const t4063_g = let
    ml_ref(true)
end
# source preterm.ml:27:133972
const t4064_g = let
    ml_ref(false)
end
# source preterm.ml:33:134253
const t4065_g = let
    ml_ref(NIL)
end
# source preterm.ml:39:134553
function t4066_g(t4067_a, t4068_a)
    Base.Experimental.@force_compile
    @nospecialize t4067_a
    @nospecialize t4068_a
    t4069_ar = ml_deref(t2909_g)
    t4070_ar = ((t816_g))(t4067_a)
    t4071_ifr = nothing
    if (t416_g(t4070_ar, t4069_ar))
        t4072_ar = ml_deref(t2909_g)
        t4073_ar = t816_g(t4067_a, t4072_ar)
        t4074_ifr = nothing
        if (ml_eq(t4073_ar, t4068_a))
            t4074_ifr = nothing
        else
            t4074_ifr = ml_failwith("make_overloadable: differs from existing skeleton")
        end
        t4071_ifr = t4074_ifr
    else
        t4075_c = ml_deref(t2909_g)
        t4076_ar = PCons((t4067_a, t4068_a), t4075_c)
        t4071_ifr = ml_assign!(t2909_g, t4076_ar)
    end
    return t4071_ifr
end
function t4066_g(t4077_a)
    Base.Experimental.@force_compile
    @nospecialize t4077_a
    return (t4078_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4078_a
        return t4066_g(t4077_a, t4078_a)
end
end
# source preterm.ml:45:134830
function t4079_g(t4080_a)
    Base.Experimental.@force_compile
    @nospecialize t4080_a
    t4081_ar = ml_deref(t2908_g)
    t4082_ar = ((ml_curried(ml_neq, 2)))(t4080_a)
    t4083_ar = (((t301_g))(t4082_ar))(ml_fst)
    l4084_interface = t640_g(t4083_ar, t4081_ar)
    return ml_assign!(t2908_g, l4084_interface)
end
# source preterm.ml:49:134950
function t4085_g(t4086_a)
    Base.Experimental.@force_compile
    @nospecialize t4086_a
    l4087_sym = getfield((t4086_a), 1)
    l4088_tm = getfield((t4086_a), 2)
    t4089_tryr = nothing
    try
        t4089_tryr = dest_const(l4088_tm)
    catch t4091_exn
        if !(t4091_exn isa MLException); rethrow(); end
        t4090_tryd = false
        if !t4090_tryd
            if ((t4091_exn) isa HolError)
                t4089_tryr = dest_var(l4088_tm)
                t4090_tryd = true
            end
        end
        if !t4090_tryd; rethrow(); end
    end
    l4092_namty = t4089_tryr
    t4093_ar = ml_deref(t2908_g)
    t4094_ar = ((ml_curried(ml_neq, 2)))((l4087_sym, l4092_namty))
    t4095_ar = t640_g(t4094_ar, t4093_ar)
    return ml_assign!(t2908_g, t4095_ar)
end
# source preterm.ml:53:135112
function t4096_g(t4097_a)
    Base.Experimental.@force_compile
    @nospecialize t4097_a
    l4098_sym = getfield((t4097_a), 1)
    l4099_tm = getfield((t4097_a), 2)
    t4100_tryr = nothing
    try
        t4100_tryr = dest_const(l4099_tm)
    catch t4102_exn
        if !(t4102_exn isa MLException); rethrow(); end
        t4101_tryd = false
        if !t4101_tryd
            if ((t4102_exn) isa HolError)
                t4100_tryr = dest_var(l4099_tm)
                t4101_tryd = true
            end
        end
        if !t4101_tryd; rethrow(); end
    end
    l4103_namty = t4100_tryr
    t4104_ar = ml_deref(t2908_g)
    t4105_ar = ((ml_curried(ml_neq, 2)))(l4098_sym)
    t4106_ar = (((t301_g))(t4105_ar))(ml_fst)
    l4107_interface = t640_g(t4106_ar, t4104_ar)
    return ml_assign!(t2908_g, PCons((l4098_sym, l4103_namty), l4107_interface))
end
# source preterm.ml:58:135317
function t4108_g(t4109_a)
    Base.Experimental.@force_compile
    @nospecialize t4109_a
    l4110_sym = getfield((t4109_a), 1)
    l4111_tm = getfield((t4109_a), 2)
    t4112_tryr = nothing
    try
        t4114_ar = ml_deref(t2909_g)
        t4112_tryr = t816_g(l4110_sym, t4114_ar)
    catch t4115_exn
        if !(t4115_exn isa MLException); rethrow(); end
        t4113_tryd = false
        if !t4113_tryd
            if ((t4115_exn) isa HolError)
                t4116_ar = ml_string_concat(l4110_sym, "\" is not overloadable")
                t4117_ar = ml_string_concat("symbol \"", t4116_ar)
                t4112_tryr = ml_failwith(t4117_ar)
                t4113_tryd = true
            end
        end
        if !t4113_tryd; rethrow(); end
    end
    l4118_gty = t4112_tryr
    t4119_tryr = nothing
    try
        t4119_tryr = dest_const(l4111_tm)
    catch t4121_exn
        if !(t4121_exn isa MLException); rethrow(); end
        t4120_tryd = false
        if !t4120_tryd
            if ((t4121_exn) isa HolError)
                t4119_tryr = dest_var(l4111_tm)
                t4120_tryd = true
            end
        end
        if !t4120_tryd; rethrow(); end
    end
    t4122_lv = t4119_tryr
    l4125_namty = t4122_lv
    l4123_name = getfield((t4122_lv), 1)
    l4124_ty = getfield((t4122_lv), 2)
    t4126_ar = (((t1961_g))(l4118_gty))(l4124_ty)
    t4127_ar = t416_g(t4126_ar, NIL)
    t4128_ifr = nothing
    if (ml_not(t4127_ar))
        t4128_ifr = ml_failwith("Not an instance of type skeleton")
    else
        t4129_ar = ml_deref(t2908_g)
        t4130_ar = ((ml_curried(ml_neq, 2)))((l4110_sym, l4125_namty))
        l4131_interface = t640_g(t4130_ar, t4129_ar)
        t4128_ifr = ml_assign!(t2908_g, PCons((l4110_sym, l4125_namty), l4131_interface))
    end
    return t4128_ifr
end
# source preterm.ml:67:135769
function t4132_g(t4133_a)
    Base.Experimental.@force_compile
    @nospecialize t4133_a
    t4134_ar = ml_deref(t2909_g)
    return t878_g((t4135_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4135_a
        l4136_s = getfield((t4135_a), 1)
        l4137_gty = getfield((t4135_a), 2)
        t4138_tryr = nothing
        try
            t4140_ar = ml_deref(t2908_g)
            t4149_lv = t684_g((t4141_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4141_a
                l4142_s_ = getfield((t4141_a), 1)
                l4143_n = getfield((getfield((t4141_a), 2)), 1)
                l4144_t = getfield((getfield((t4141_a), 2)), 2)
                t4145_bl = ml_eq(l4142_s_, l4136_s)
                t4146_br = false
                if t4145_bl
                    t4147_ar = t1961_g(l4137_gty, l4144_t, NIL)
                    t4148_ar = (((t339_g))(ml_fst))(t4147_ar)
                    t4146_br = t764_g(t4133_a, t4148_ar)
                end
    return t4146_br
end, t4140_ar)
            l4150_n = getfield((getfield((t4149_lv), 2)), 1)
            l4151_t = getfield((getfield((t4149_lv), 2)), 2)
            t4152_tp = mk_var((l4150_n, l4151_t))
            t4153_ar = (l4136_s, t4152_tp)
            t4138_tryr = t4108_g(t4153_ar)
        catch t4154_exn
            if !(t4154_exn isa MLException); rethrow(); end
            t4139_tryd = false
            if !t4139_tryd
                if ((t4154_exn) isa HolError)
                    t4138_tryr = nothing
                    t4139_tryd = true
                end
            end
            if !t4139_tryd; rethrow(); end
        end
    return t4138_tryr
end, t4134_ar)
end
# source preterm.ml:81:136314
const t4155_initres = let
    l4156_the_type_abbreviations = ml_ref(NIL)
    l4162_remove_type_abbrev = (t4157_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4157_a
        t4158_ar = ml_deref(l4156_the_type_abbreviations)
        t4161_ar = t640_g((t4159_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4159_a
            l4160_s_ = getfield((t4159_a), 1)
    return ml_neq(l4160_s_, t4157_a)
end, t4158_ar)
    return ml_assign!(l4156_the_type_abbreviations, t4161_ar)
end
    l4169_new_type_abbrev = (t4163_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4163_a
        l4164_s = getfield((t4163_a), 1)
        l4165_ty = getfield((t4163_a), 2)
        t4166_disc = ((l4162_remove_type_abbrev))(l4164_s)
        t4167_ar = ml_deref(l4156_the_type_abbreviations)
        t4168_ar = t1090_g(ml_curried(ml_lt, 2), PCons((l4164_s, l4165_ty), NIL), t4167_ar)
    return ml_assign!(l4156_the_type_abbreviations, t4168_ar)
end
    l4171_type_abbrevs = (t4170_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4170_a
    return ml_deref(l4156_the_type_abbreviations)
end
    t4172_lv = (l4169_new_type_abbrev, l4162_remove_type_abbrev, l4171_type_abbrevs)
    l4173_new_type_abbrev = getfield((t4172_lv), 1)
    l4174_remove_type_abbrev = getfield((t4172_lv), 2)
    l4175_type_abbrevs = getfield((t4172_lv), 3)
    (l4173_new_type_abbrev, l4174_remove_type_abbrev, l4175_type_abbrevs)
end
const t4176_g = getfield(t4155_initres, 1)
const t4177_g = getfield(t4155_initres, 2)
const t4178_g = getfield(t4155_initres, 3)
# source preterm.ml:96:137036
const t4179_initres = let
    l4180_hcs = ml_ref(NIL)
    l4184_hide_constant = (t4181_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4181_a
        t4182_ar = ml_deref(l4180_hcs)
        t4183_ar = t783_g(PCons(t4181_a, NIL), t4182_ar)
    return ml_assign!(l4180_hcs, t4183_ar)
end
    l4188_unhide_constant = (t4185_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4185_a
        t4186_ar = ml_deref(l4180_hcs)
        t4187_ar = t796_g(t4186_ar, PCons(t4185_a, NIL))
    return ml_assign!(l4180_hcs, t4187_ar)
end
    l4191_is_hidden = (t4189_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4189_a
        t4190_ar = ml_deref(l4180_hcs)
    return t764_g(t4189_a, t4190_ar)
end
    t4192_lv = (l4184_hide_constant, l4188_unhide_constant, l4191_is_hidden)
    l4193_hide_constant = getfield((t4192_lv), 1)
    l4194_unhide_constant = getfield((t4192_lv), 2)
    l4195_is_hidden = getfield((t4192_lv), 3)
    (l4193_hide_constant, l4194_unhide_constant, l4195_is_hidden)
end
const t4196_g = getfield(t4179_initres, 1)
const t4197_g = getfield(t4179_initres, 2)
const t4198_g = getfield(t4179_initres, 3)
# source preterm.ml:107:137541
# source preterm.ml:115:138023
const t4199_g = let
    _C15("", NIL)
end
# source preterm.ml:121:138292
function t4200_g(t4201_a)
    Base.Experimental.@force_compile
    @nospecialize t4201_a
    t4202_scrut = t4201_a
    t4203_m = nothing
    t4204_md = false
    if !t4204_md
        l4205_s = nothing
        if ((t4202_scrut) isa TypeVariable)
            l4205_s = getfield((t4202_scrut), :name)
            t4203_m = _C14(l4205_s)
            t4204_md = true
        end
    end
    if !t4204_md
        l4206_con = nothing
        l4207_args = nothing
        if ((t4202_scrut) isa TypeApplication)
            l4206_con = getfield((t4202_scrut), :name)
            l4207_args = ml_tyarg_list((t4202_scrut))
            t4208_c = (((t339_g))(t4200_g))(l4207_args)
            t4203_m = _C15(l4206_con, t4208_c)
            t4204_md = true
        end
    end
    if !t4204_md
        throw(Match_failure("preterm.ml", 122, 2))
    end
    return t4203_m
end
# source preterm.ml:130:138662
# source preterm.ml:140:139304
function t4209_g(t4210_a)
    Base.Experimental.@force_compile
    @nospecialize t4210_a
    t4211_tryr = nothing
    try
        t4213_lv = dest_var(t4210_a)
        l4214_n = getfield((t4213_lv), 1)
        l4215_ty = getfield((t4213_lv), 2)
        t4216_c = t4200_g(l4215_ty)
        t4211_tryr = _C17(l4214_n, t4216_c)
    catch t4217_exn
        if !(t4217_exn isa MLException); rethrow(); end
        t4212_tryd = false
        if !t4212_tryd
            if ((t4217_exn) isa HolError)
                t4218_tryr = nothing
                try
                    t4220_lv = dest_const(t4210_a)
                    l4221_n = getfield((t4220_lv), 1)
                    l4222_ty = getfield((t4220_lv), 2)
                    t4223_c = t4200_g(l4222_ty)
                    t4218_tryr = _C18(l4221_n, t4223_c)
                catch t4224_exn
                    if !(t4224_exn isa MLException); rethrow(); end
                    t4219_tryd = false
                    if !t4219_tryd
                        if ((t4224_exn) isa HolError)
                            t4225_tryr = nothing
                            try
                                t4227_lv = dest_abs(t4210_a)
                                l4228_v = getfield((t4227_lv), 1)
                                l4229_bod = getfield((t4227_lv), 2)
                                t4230_c = t4209_g(l4229_bod)
                                t4231_c = t4209_g(l4228_v)
                                t4225_tryr = _C20(t4231_c, t4230_c)
                            catch t4232_exn
                                if !(t4232_exn isa MLException); rethrow(); end
                                t4226_tryd = false
                                if !t4226_tryd
                                    if ((t4232_exn) isa HolError)
                                        t4233_lv = dest_comb(t4210_a)
                                        l4234_l = getfield((t4233_lv), 1)
                                        l4235_r = getfield((t4233_lv), 2)
                                        t4236_c = t4209_g(l4235_r)
                                        t4237_c = t4209_g(l4234_l)
                                        t4225_tryr = _C19(t4237_c, t4236_c)
                                        t4226_tryd = true
                                    end
                                end
                                if !t4226_tryd; rethrow(); end
                            end
                            t4218_tryr = t4225_tryr
                            t4219_tryd = true
                        end
                    end
                    if !t4219_tryd; rethrow(); end
                end
                t4211_tryr = t4218_tryr
                t4212_tryd = true
            end
        end
        if !t4212_tryd; rethrow(); end
    end
    return t4211_tryr
end
# source preterm.ml:157:139943
const t4238_initres = let
    l4239_tyv_num = ml_ref(0)
    l4244_new_type_var = (t4240_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4240_a
        l4241_n = ml_deref(l4239_tyv_num)
        t4242_ar = ml_iadd(l4241_n, 1)
        t4243_disc = ml_assign!(l4239_tyv_num, t4242_ar)
    return _C16(l4241_n)
end
    l4249_pmk_cv = (t4245_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4245_a
        l4246_s = getfield((t4245_a), 1)
        l4247_pty = getfield((t4245_a), 2)
        t4248_ifr = nothing
        if (t416_g(get_const_type, l4246_s))
            t4248_ifr = _C18(l4246_s, l4247_pty)
        else
            t4248_ifr = _C17(l4246_s, l4247_pty)
        end
    return t4248_ifr
end
    l4250_num_pty = _C15("num", NIL)
    l4251_NUMERAL = _C18("NUMERAL", _C15("fun", PCons(l4250_num_pty, PCons(l4250_num_pty, NIL))))
    l4252_BIT0 = _C18("BIT0", _C15("fun", PCons(l4250_num_pty, PCons(l4250_num_pty, NIL))))
    l4253_BIT1 = _C18("BIT1", _C15("fun", PCons(l4250_num_pty, PCons(l4250_num_pty, NIL))))
    l4254_t_0 = _C18("_0", l4250_num_pty)
    t4255_cell = MLRef(nothing)
    t4255_cell[] = (t4256_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4256_a
        t4257_ifr = nothing
        if (bn_eq_slash(t4256_a, t948_g))
            t4257_ifr = l4254_t_0
        else
            l4258_m = bn_quo_num(t4256_a, t950_g)
            l4259_b = bn_mod_num(t4256_a, t950_g)
            t4260_ifr = nothing
            if (bn_eq_slash(l4259_b, t948_g))
                t4260_ifr = l4252_BIT0
            else
                t4260_ifr = l4253_BIT1
            end
            l4261_op = t4260_ifr
            t4262_c = ((t4255_cell[]))(l4258_m)
            t4257_ifr = _C19(l4261_op, t4262_c)
        end
    return t4257_ifr
end
    l4265_pmk_numeral = (t4263_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4263_a
        t4264_c = ((t4255_cell[]))(t4263_a)
    return _C19(l4251_NUMERAL, t4264_c)
end
    t4266_cell = MLRef(nothing)
    t4266_cell[] = (t4267_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4267_a
        return (t4268_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4268_a
            t4269_scrut = t4268_a
            t4270_m = nothing
            t4271_md = false
            if !t4271_md
                l4272_tycon = nothing
                l4273_args = nothing
                if ((t4269_scrut) isa _C15)
                    l4272_tycon = getfield((t4269_scrut), :f1)
                    l4273_args = getfield((t4269_scrut), :f2)
                    t4274_ar = ((t4266_cell[]))(t4267_a)
                    t4275_c = (((t339_g))(t4274_ar))(l4273_args)
                    t4270_m = _C15(l4272_tycon, t4275_c)
                    t4271_md = true
                end
            end
            if !t4271_md
                l4276_v = nothing
                if ((t4269_scrut) isa _C14)
                    l4276_v = getfield((t4269_scrut), :f1)
                    t4270_m = t1060_g(t4268_a, t4267_a, t4268_a)
                    t4271_md = true
                end
            end
            if !t4271_md
                t4270_m = ml_failwith("pretype_subst: Unexpected form of pretype")
                t4271_md = true
            end
            if !t4271_md
                throw(Match_failure("preterm.ml", 183, 4))
            end
    return t4270_m
end
end
    l4284_pretype_instance = (t4277_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4277_a
        l4278_gty = t4200_g(t4277_a)
        t4279_ar = tyvars(t4277_a)
        l4280_tyvs = (((t339_g))(t4200_g))(t4279_ar)
        l4283_subs = (((t339_g))((t4281_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4281_a
            t4282_tp = ((l4244_new_type_var))(nothing)
    return (t4282_tp, t4281_a)
end))(l4280_tyvs)
    return (((t4266_cell[]))(l4283_subs))(l4278_gty)
end
    l4295_get_generic_type = (t4285_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4285_a
        t4286_ar = ml_deref(t2908_g)
        t4287_ar = ((ml_curried(ml_eq, 2)))(t4285_a)
        t4288_ar = (((t301_g))(t4287_ar))(ml_fst)
        t4289_scrut = t640_g(t4288_ar, t4286_ar)
        t4290_m = nothing
        t4291_md = false
        if !t4291_md
            l4292_c = nothing
            l4293_ty = nothing
            if (((t4289_scrut) isa PCons) && ((getfield((t4289_scrut), :tail)) isa PNil))
                l4292_c = getfield((getfield((getfield((t4289_scrut), :head)), 2)), 1)
                l4293_ty = getfield((getfield((getfield((t4289_scrut), :head)), 2)), 2)
                t4290_m = l4293_ty
                t4291_md = true
            end
        end
        if !t4291_md
            if (((t4289_scrut) isa PCons) && ((getfield((t4289_scrut), :tail)) isa PCons))
                t4294_ar = ml_deref(t2909_g)
                t4290_m = t816_g(t4285_a, t4294_ar)
                t4291_md = true
            end
        end
        if !t4291_md
            if ((t4289_scrut) isa PNil)
                t4290_m = get_const_type(t4285_a)
                t4291_md = true
            end
        end
        if !t4291_md
            throw(Match_failure("preterm.ml", 203, 4))
        end
    return t4290_m
end
    l4298_get_var_type = (t4296_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4296_a
        t4297_ar = ml_deref(t4065_g)
    return t816_g(t4296_a, t4297_ar)
end
    t4299_cell = MLRef(nothing)
    t4299_cell[] = (t4300_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4300_a
        return (t4301_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4301_a
            t4302_scrut = t4301_a
            t4303_m = nothing
            t4304_md = false
            if !t4304_md
                l4305_f = nothing
                l4306_args = nothing
                if ((t4302_scrut) isa _C15)
                    l4305_f = getfield((t4302_scrut), :f1)
                    l4306_args = getfield((t4302_scrut), :f2)
                    t4307_ar = ((t4299_cell[]))(t4300_a)
                    t4308_c = (((t339_g))(t4307_ar))(l4306_args)
                    t4303_m = _C15(l4305_f, t4308_c)
                    t4304_md = true
                end
            end
            if !t4304_md
                l4309_i = nothing
                if ((t4302_scrut) isa _C16)
                    l4309_i = getfield((t4302_scrut), :f1)
                    t4310_ifr = nothing
                    if (t1302_g(t4300_a, l4309_i))
                        t4311_ar = (((t1291_g))(t4300_a))(l4309_i)
                        t4310_ifr = (((t4299_cell[]))(t4300_a))(t4311_ar)
                    else
                        t4310_ifr = t4301_a
                    end
                    t4303_m = t4310_ifr
                    t4304_md = true
                end
            end
            if !t4304_md
                t4303_m = t4301_a
                t4304_md = true
            end
            if !t4304_md
                throw(Match_failure("preterm.ml", 220, 4))
            end
    return t4303_m
end
end
    t4312_cell = MLRef(nothing)
    t4312_cell[] = (t4313_a) -> begin
    @nospecialize t4313_a
        t4314_m = nothing
        t4315_md = false
        if !t4315_md
            l4316_n = nothing
            if ((t4313_a) isa _C16)
                l4316_n = getfield((t4313_a), :f1)
                t4314_m = PCons(l4316_n, NIL)
                t4315_md = true
            end
        end
        if !t4315_md
            if ((t4313_a) isa _C14)
                t4314_m = NIL
                t4315_md = true
            end
        end
        if !t4315_md
            l4317_args = nothing
            if ((t4313_a) isa _C15)
                l4317_args = getfield((t4313_a), :f2)
                t4318_ar = (((t339_g))(t4312_cell[]))(l4317_args)
                t4314_m = t708_g(t4318_ar)
                t4315_md = true
            end
        end
        if !t4315_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t4314_m
end
    l4319_free_stvs = (((t301_g))(t918_g))(t4312_cell[])
    l4337_string_of_pretype = (t4320_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4320_a
        t4321_cell = MLRef(nothing)
        t4321_cell[] = (t4322_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4322_a
            return (t4323_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4323_a
                t4324_m = nothing
                t4325_md = false
                if !t4325_md
                    l4326_n = nothing
                    if ((t4323_a) isa _C16)
                        l4326_n = getfield((t4323_a), :f1)
                        t4327_ifr = nothing
                        if (t764_g(l4326_n, t4322_a))
                            t4328_ar = ml_string_of_int(l4326_n)
                            t4327_ifr = ml_string_concat("?", t4328_ar)
                        else
                            t4327_ifr = "_"
                        end
                        t4329_ar = t4327_ifr
                        t4324_m = mk_vartype(t4329_ar)
                        t4325_md = true
                    end
                end
                if !t4325_md
                    l4330_v = nothing
                    if ((t4323_a) isa _C14)
                        l4330_v = getfield((t4323_a), :f1)
                        t4324_m = mk_vartype(l4330_v)
                        t4325_md = true
                    end
                end
                if !t4325_md
                    l4331_con = nothing
                    l4332_args = nothing
                    if ((t4323_a) isa _C15)
                        l4331_con = getfield((t4323_a), :f1)
                        l4332_args = getfield((t4323_a), :f2)
                        t4333_ar = ((t4321_cell[]))(t4322_a)
                        t4334_tp = (((t339_g))(t4333_ar))(l4332_args)
                        t4335_ar = (l4331_con, t4334_tp)
                        t4324_m = mk_type(t4335_ar)
                        t4325_md = true
                    end
                end
                if !t4325_md
                    throw(Match_failure("_none_", 1, -1))
                end
    return t4324_m
end
end
        t4336_ar = ((t4321_cell[]))(t4320_a)
    return (((t301_g))(t4040_g))(t4336_ar)
end
    t4338_cell = MLRef(nothing)
    t4338_cell[] = (t4339_a) -> begin
    @nospecialize t4339_a
        t4340_m = nothing
        t4341_md = false
        if !t4341_md
            l4342_s = nothing
            l4343_pty = nothing
            if ((t4339_a) isa _C17)
                l4342_s = getfield((t4339_a), :f1)
                l4343_pty = getfield((t4339_a), :f2)
                t4340_m = mk_var((l4342_s, aty))
                t4341_md = true
            end
        end
        if !t4341_md
            l4344_s = nothing
            l4345_pty = nothing
            if ((t4339_a) isa _C18)
                l4344_s = getfield((t4339_a), :f1)
                l4345_pty = getfield((t4339_a), :f2)
                t4346_tp = get_const_type(l4344_s)
                t4347_ar = (l4344_s, t4346_tp)
                t4340_m = t1981_g(t4347_ar)
                t4341_md = true
            end
        end
        if !t4341_md
            l4348_l = nothing
            l4349_r = nothing
            if ((t4339_a) isa _C19)
                l4348_l = getfield((t4339_a), :f1)
                l4349_r = getfield((t4339_a), :f2)
                t4350_tp = ((t4338_cell[]))(l4349_r)
                t4351_tp = ((t4338_cell[]))(l4348_l)
                t4352_ar = (t4351_tp, t4350_tp)
                t4340_m = mk_comb(t4352_ar)
                t4341_md = true
            end
        end
        if !t4341_md
            l4353_v = nothing
            l4354_bod = nothing
            if ((t4339_a) isa _C20)
                l4353_v = getfield((t4339_a), :f1)
                l4354_bod = getfield((t4339_a), :f2)
                t4355_tp = ((t4338_cell[]))(l4354_bod)
                t4356_tp = ((t4338_cell[]))(l4353_v)
                t4357_ar = (t4356_tp, t4355_tp)
                t4340_m = ((t2238_g))(t4357_ar)
                t4341_md = true
            end
        end
        if !t4341_md
            l4358_ptm = nothing
            l4359_pty = nothing
            if ((t4339_a) isa _C21)
                l4358_ptm = getfield((t4339_a), :f1)
                l4359_pty = getfield((t4339_a), :f2)
                t4340_m = ((t4338_cell[]))(l4358_ptm)
                t4341_md = true
            end
        end
        if !t4341_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t4340_m
end
    l4360_string_of_preterm = (((t301_g))(t4041_g))(t4338_cell[])
    l4395_string_of_ty_error = (t4361_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4361_a
        return (t4362_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4362_a
            t4363_m = nothing
            t4364_md = false
            if !t4364_md
                if ((t4362_a) === nothing)
                    t4363_m = ml_string_concat("unify: types cannot be unified ", "(you should not see this message, please report)")
                    t4364_md = true
                end
            end
            if !t4364_md
                l4365_t = nothing
                l4366_ty1 = nothing
                l4367_ty2 = nothing
                if ((t4362_a) isa Some)
                    l4365_t = getfield((getfield((t4362_a), :value)), 1)
                    l4366_ty1 = getfield((getfield((t4362_a), :value)), 2)
                    l4367_ty2 = getfield((getfield((t4362_a), :value)), 3)
                    l4368_ty1 = (((t4299_cell[]))(t4361_a))(l4366_ty1)
                    l4369_ty2 = (((t4299_cell[]))(t4361_a))(l4367_ty2)
                    t4370_ar = ((l4319_free_stvs))(l4369_ty2)
                    l4371_sty1 = (((l4337_string_of_pretype))(t4370_ar))(l4368_ty1)
                    t4372_ar = ((l4319_free_stvs))(l4368_ty1)
                    l4373_sty2 = (((l4337_string_of_pretype))(t4372_ar))(l4369_ty2)
                    l4380_default_msg = (t4374_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4374_a
                        t4375_ar = ml_string_concat(l4373_sty2, " simultaneously")
                        t4376_ar = ml_string_concat(" and ", t4375_ar)
                        t4377_ar = ml_string_concat(l4371_sty1, t4376_ar)
                        t4378_ar = ml_string_concat(" cannot have type ", t4377_ar)
                        t4379_ar = ml_string_concat(t4374_a, t4378_ar)
    return ml_string_concat(" ", t4379_ar)
end
                    t4381_scrut = l4365_t
                    t4382_m = nothing
                    t4383_md = false
                    if !t4383_md
                        l4384_s = nothing
                        if ((t4381_scrut) isa _C18)
                            l4384_s = getfield((t4381_scrut), :f1)
                            t4385_ar = ml_string_concat("it cannot be used with type ", l4373_sty2)
                            t4386_ar = ml_string_concat(", ", t4385_ar)
                            t4387_ar = get_const_type(l4384_s)
                            t4388_ar = ((t4040_g))(t4387_ar)
                            t4389_ar = ml_string_concat(t4388_ar, t4386_ar)
                            t4390_ar = ml_string_concat(" has type ", t4389_ar)
                            t4391_ar = ml_string_concat(l4384_s, t4390_ar)
                            t4382_m = ml_string_concat(" ", t4391_ar)
                            t4383_md = true
                        end
                    end
                    if !t4383_md
                        l4392_s = nothing
                        if ((t4381_scrut) isa _C17)
                            l4392_s = getfield((t4381_scrut), :f1)
                            t4382_m = ((l4380_default_msg))(l4392_s)
                            t4383_md = true
                        end
                    end
                    if !t4383_md
                        l4393_t = t4381_scrut
                        t4394_ar = ((l4360_string_of_preterm))(l4393_t)
                        t4382_m = ((l4380_default_msg))(t4394_ar)
                        t4383_md = true
                    end
                    if !t4383_md
                        throw(Match_failure("preterm.ml", 271, 8))
                    end
                    t4363_m = t4382_m
                    t4364_md = true
                end
            end
            if !t4364_md
                throw(Match_failure("_none_", 1, -1))
            end
    return t4363_m
end
end
    t4396_cell = MLRef(nothing)
    t4396_cell[] = (t4397_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4397_a
        return (t4398_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4398_a
            return (t4399_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4399_a
                return (t4400_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4400_a
                    t4401_m = nothing
                    t4402_md = false
                    if !t4402_md
                        l4403_y = nothing
                        if ((t4400_a) isa _C16)
                            l4403_y = getfield((t4400_a), :f1)
                            t4404_bl = ml_eq(l4403_y, t4399_a)
                            t4405_br = true
                            if !(t4404_bl)
                                t4406_bl = t1302_g(t4398_a, l4403_y)
                                t4407_br = false
                                if t4406_bl
                                    t4408_ar = (((t1291_g))(t4398_a))(l4403_y)
                                    t4407_br = (((((t4396_cell[]))(t4397_a))(t4398_a))(t4399_a))(t4408_ar)
                                end
                                t4405_br = t4407_br
                            end
                            t4401_m = t4405_br
                            t4402_md = true
                        end
                    end
                    if !t4402_md
                        l4409_f = nothing
                        l4410_args = nothing
                        if ((t4400_a) isa _C15)
                            l4409_f = getfield((t4400_a), :f1)
                            l4410_args = getfield((t4400_a), :f2)
                            t4411_ar = ((((t4396_cell[]))(t4397_a))(t4398_a))(t4399_a)
                            if (t620_g(t4411_ar, l4410_args))
                                t4412_ar = (((l4395_string_of_ty_error))(t4398_a))(t4397_a)
                                t4401_m = ml_failwith(t4412_ar)
                                t4402_md = true
                            end
                        end
                    end
                    if !t4402_md
                        if ((t4400_a) isa _C15)
                            t4401_m = false
                            t4402_md = true
                        elseif ((t4400_a) isa _C14)
                            t4401_m = false
                            t4402_md = true
                        end
                    end
                    if !t4402_md
                        throw(Match_failure("_none_", 1, -1))
                    end
    return t4401_m
end
end
end
end
    l4465_unify = (t4413_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4413_a
        return (t4414_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4414_a
            return (t4415_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4415_a
                return (t4416_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4416_a
                    t4417_cell = MLRef(nothing)
                    t4417_cell[] = (t4418_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4418_a
                        return (t4419_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4419_a
                            t4420_m = nothing
                            t4421_md = false
                            if !t4421_md
                                if ((t4419_a) isa PNil)
                                    t4420_m = t4418_a
                                    t4421_md = true
                                end
                            end
                            if !t4421_md
                                l4423_ty1 = nothing
                                l4424_ty2 = nothing
                                l4422_oth = nothing
                                if ((t4419_a) isa PCons)
                                    l4423_ty1 = getfield((getfield((t4419_a), :head)), 1)
                                    l4424_ty2 = getfield((getfield((t4419_a), :head)), 2)
                                    l4422_oth = getfield((t4419_a), :tail)
                                    if (ml_eq(l4423_ty1, l4424_ty2))
                                        t4420_m = (((t4417_cell[]))(t4418_a))(l4422_oth)
                                        t4421_md = true
                                    end
                                end
                            end
                            if !t4421_md
                                l4426_f = nothing
                                l4427_fargs = nothing
                                l4428_g = nothing
                                l4429_gargs = nothing
                                l4430_ptm = nothing
                                l4425_oth = nothing
                                if (((t4419_a) isa PCons) && (((getfield((getfield((t4419_a), :head)), 1)) isa _C15) && ((getfield((getfield((t4419_a), :head)), 2)) isa _C15)))
                                    l4426_f = getfield((getfield((getfield((t4419_a), :head)), 1)), :f1)
                                    l4427_fargs = getfield((getfield((getfield((t4419_a), :head)), 1)), :f2)
                                    l4428_g = getfield((getfield((getfield((t4419_a), :head)), 2)), :f1)
                                    l4429_gargs = getfield((getfield((getfield((t4419_a), :head)), 2)), :f2)
                                    l4430_ptm = getfield((getfield((t4419_a), :head)), 3)
                                    l4425_oth = getfield((t4419_a), :tail)
                                    t4431_bl = ml_eq(l4426_f, l4428_g)
                                    t4432_br = false
                                    if t4431_bl
                                        t4433_ar = ((t632_g))(l4429_gargs)
                                        t4434_ar = ((t632_g))(l4427_fargs)
                                        t4432_br = ml_eq(t4434_ar, t4433_ar)
                                    end
                                    t4435_ifr = nothing
                                    if (t4432_br)
                                        t4438_ar = t384_g((t4436_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4436_a
                                            return (t4437_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4437_a
    return (t4436_a, t4437_a, l4430_ptm)
end
end, l4427_fargs, l4429_gargs)
                                        t4439_ar = ml_append_list(t4438_ar, l4425_oth)
                                        t4435_ifr = (((t4417_cell[]))(t4418_a))(t4439_ar)
                                    else
                                        t4440_ar = (((l4395_string_of_ty_error))(t4418_a))(l4430_ptm)
                                        t4435_ifr = ml_failwith(t4440_ar)
                                    end
                                    t4420_m = t4435_ifr
                                    t4421_md = true
                                end
                            end
                            if !t4421_md
                                l4442_x = nothing
                                l4443_t = nothing
                                l4444_ptm = nothing
                                l4441_oth = nothing
                                if (((t4419_a) isa PCons) && ((getfield((getfield((t4419_a), :head)), 1)) isa _C16))
                                    l4442_x = getfield((getfield((getfield((t4419_a), :head)), 1)), :f1)
                                    l4443_t = getfield((getfield((t4419_a), :head)), 2)
                                    l4444_ptm = getfield((getfield((t4419_a), :head)), 3)
                                    l4441_oth = getfield((t4419_a), :tail)
                                    t4445_ifr = nothing
                                    if (t1302_g(t4418_a, l4442_x))
                                        t4446_tp = (((t1291_g))(t4418_a))(l4442_x)
                                        t4447_c = (t4446_tp, l4443_t, l4444_ptm)
                                        t4448_ar = PCons(t4447_c, l4441_oth)
                                        t4445_ifr = (((t4417_cell[]))(t4418_a))(t4448_ar)
                                    else
                                        t4449_ifr = nothing
                                        if ((((((t4396_cell[]))(l4444_ptm))(t4418_a))(l4442_x))(l4443_t))
                                            t4449_ifr = t4418_a
                                        else
                                            t4449_ifr = ((((t1541_g))(l4442_x))(l4443_t))(t4418_a)
                                        end
                                        t4450_ar = t4449_ifr
                                        t4445_ifr = (((t4417_cell[]))(t4450_ar))(l4441_oth)
                                    end
                                    t4420_m = t4445_ifr
                                    t4421_md = true
                                end
                            end
                            if !t4421_md
                                l4452_t = nothing
                                l4453_x = nothing
                                l4454_ptm = nothing
                                l4451_oth = nothing
                                if (((t4419_a) isa PCons) && ((getfield((getfield((t4419_a), :head)), 2)) isa _C16))
                                    l4452_t = getfield((getfield((t4419_a), :head)), 1)
                                    l4453_x = getfield((getfield((getfield((t4419_a), :head)), 2)), :f1)
                                    l4454_ptm = getfield((getfield((t4419_a), :head)), 3)
                                    l4451_oth = getfield((t4419_a), :tail)
                                    t4420_m = (((t4417_cell[]))(t4418_a))(PCons((_C16(l4453_x), l4452_t, l4454_ptm), l4451_oth))
                                    t4421_md = true
                                end
                            end
                            if !t4421_md
                                l4456_ptm = nothing
                                l4455_oth = nothing
                                if ((t4419_a) isa PCons)
                                    l4456_ptm = getfield((getfield((t4419_a), :head)), 3)
                                    l4455_oth = getfield((t4419_a), :tail)
                                    t4457_ar = (((l4395_string_of_ty_error))(t4418_a))(l4456_ptm)
                                    t4420_m = ml_failwith(t4457_ar)
                                    t4421_md = true
                                end
                            end
                            if !t4421_md
                                throw(Match_failure("_none_", 1, -1))
                            end
    return t4420_m
end
end
                    t4458_scrut = t4413_a
                    t4459_m = nothing
                    t4460_md = false
                    if !t4460_md
                        if ((t4458_scrut) === nothing)
                            t4459_m = nothing
                            t4460_md = true
                        end
                    end
                    if !t4460_md
                        l4461_t = nothing
                        if ((t4458_scrut) isa Some)
                            l4461_t = getfield((t4458_scrut), :value)
                            t4459_m = Some((l4461_t, t4415_a, t4416_a))
                            t4460_md = true
                        end
                    end
                    if !t4460_md
                        throw(Match_failure("preterm.ml", 305, 23))
                    end
                    t4462_tp = t4459_m
                    t4463_c = (t4415_a, t4416_a, t4462_tp)
                    t4464_ar = PCons(t4463_c, NIL)
    return (((t4417_cell[]))(t4414_a))(t4464_ar)
end
end
end
end
    t4466_cell = MLRef(nothing)
    t4466_cell[] = (t4467_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4467_a
        t4468_scrut = t4467_a
        t4469_m = nothing
        t4470_md = false
        if !t4470_md
            l4471_s = nothing
            if ((t4468_scrut) isa _C17)
                l4471_s = getfield((t4468_scrut), :f1)
                t4472_ar = ((t4198_g))(l4471_s)
                t4473_bl = ml_not(t4472_ar)
                t4474_br = false
                if t4473_bl
                    t4474_br = t416_g(l4295_get_generic_type, l4471_s)
                end
                t4475_ifr = nothing
                if (t4474_br)
                    t4475_ifr = PCons(l4471_s, NIL)
                else
                    t4475_ifr = NIL
                end
                t4469_m = t4475_ifr
                t4470_md = true
            end
        end
        if !t4470_md
            l4476_t = nothing
            if ((t4468_scrut) isa _C21)
                l4476_t = getfield((t4468_scrut), :f1)
                t4469_m = ((t4466_cell[]))(l4476_t)
                t4470_md = true
            end
        end
        if !t4470_md
            l4477_l = nothing
            l4478_r = nothing
            if (((t4468_scrut) isa _C19) && (((getfield((t4468_scrut), :f1)) isa _C19) && (((getfield((getfield((t4468_scrut), :f1)), :f1)) isa _C17) && (ml_equal((getfield((getfield((getfield((t4468_scrut), :f1)), :f1)), :f1)), ",")))))
                l4477_l = getfield((getfield((t4468_scrut), :f1)), :f2)
                l4478_r = getfield((t4468_scrut), :f2)
                t4479_ar = ((t4466_cell[]))(l4478_r)
                t4480_ar = ((t4466_cell[]))(l4477_l)
                t4469_m = t783_g(t4480_ar, t4479_ar)
                t4470_md = true
            end
        end
        if !t4470_md
            t4469_m = NIL
            t4470_md = true
        end
        if !t4470_md
            throw(Match_failure("preterm.ml", 315, 4))
        end
    return t4469_m
end
    t4481_cell = MLRef(nothing)
    t4481_cell[] = (t4482_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4482_a
        return (t4483_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4483_a
            l4484_ptm = getfield((t4483_a), 1)
            l4485_venv = getfield((t4483_a), 2)
            l4486_uenv = getfield((t4483_a), 3)
            t4487_scrut = l4484_ptm
            t4488_m = nothing
            t4489_md = false
            if !t4489_md
                l4490_s = nothing
                if ((t4487_scrut) isa _C17)
                    l4490_s = getfield((t4487_scrut), :f1)
                    t4491_ar = ((t816_g))(l4490_s)
                    if (t416_g(t4491_ar, l4485_venv))
                        l4492_ty_ = t816_g(l4490_s, l4485_venv)
                        t4493_tp = (((((l4465_unify))(Some(l4484_ptm)))(l4486_uenv))(l4492_ty_))(t4482_a)
                        t4488_m = (_C17(l4490_s, l4492_ty_), NIL, t4493_tp)
                        t4489_md = true
                    end
                end
            end
            if !t4489_md
                l4494_s = nothing
                if ((t4487_scrut) isa _C17)
                    l4494_s = getfield((t4487_scrut), :f1)
                    if (t416_g(t1609_g, l4494_s))
                        t4495_ar = ((t1609_g))(l4494_s)
                        l4496_t = ((l4265_pmk_numeral))(t4495_ar)
                        l4497_ty_ = _C15("num", NIL)
                        t4498_tp = (((((l4465_unify))(Some(l4484_ptm)))(l4486_uenv))(l4497_ty_))(t4482_a)
                        t4488_m = (l4496_t, NIL, t4498_tp)
                        t4489_md = true
                    end
                end
            end
            if !t4489_md
                l4499_s = nothing
                if ((t4487_scrut) isa _C17)
                    l4499_s = getfield((t4487_scrut), :f1)
                    t4500_bl = ml_neq(l4499_s, "")
                    t4501_br = false
                    if t4500_bl
                        t4501_br = ((t2799_g))(l4499_s)
                    end
                    t4502_ar = t4501_br
                    t4503_disc = t1007_g(t4502_ar, "Non-numeral begins with a digit")
                    t4504_ar = ((t4198_g))(l4499_s)
                    t4505_bl = ml_not(t4504_ar)
                    t4506_br = false
                    if t4505_bl
                        t4506_br = t416_g(l4295_get_generic_type, l4499_s)
                    end
                    t4507_ifr = nothing
                    if (t4506_br)
                        t4508_ar = ((l4295_get_generic_type))(l4499_s)
                        l4509_pty = ((l4284_pretype_instance))(t4508_ar)
                        l4510_ptm = _C18(l4499_s, l4509_pty)
                        t4511_tp = (((((l4465_unify))(Some(l4510_ptm)))(l4486_uenv))(l4509_pty))(t4482_a)
                        t4507_ifr = (l4510_ptm, NIL, t4511_tp)
                    else
                        l4512_ptm = _C17(l4499_s, t4482_a)
                        t4513_ar = t416_g(l4298_get_var_type, l4499_s)
                        t4514_ifr = nothing
                        if (ml_not(t4513_ar))
                            t4514_ifr = (l4512_ptm, PCons((l4499_s, t4482_a), NIL), l4486_uenv)
                        else
                            t4515_ar = ((l4298_get_var_type))(l4499_s)
                            l4516_pty = ((l4284_pretype_instance))(t4515_ar)
                            t4517_tp = (((((l4465_unify))(Some(l4512_ptm)))(l4486_uenv))(l4516_pty))(t4482_a)
                            t4514_ifr = (l4512_ptm, PCons((l4499_s, t4482_a), NIL), t4517_tp)
                        end
                        t4507_ifr = t4514_ifr
                    end
                    t4488_m = t4507_ifr
                    t4489_md = true
                end
            end
            if !t4489_md
                l4518_f = nothing
                l4519_x = nothing
                if ((t4487_scrut) isa _C19)
                    l4518_f = getfield((t4487_scrut), :f1)
                    l4519_x = getfield((t4487_scrut), :f2)
                    l4520_ty__ = ((l4244_new_type_var))(nothing)
                    l4521_ty_ = _C15("fun", PCons(l4520_ty__, PCons(t4482_a, NIL)))
                    t4522_lv = (((t4481_cell[]))(l4521_ty_))((l4518_f, l4485_venv, l4486_uenv))
                    l4523_f_ = getfield((t4522_lv), 1)
                    l4524_venv1 = getfield((t4522_lv), 2)
                    l4525_uenv1 = getfield((t4522_lv), 3)
                    t4526_tp = ml_append_list(l4524_venv1, l4485_venv)
                    t4527_ar = (l4519_x, t4526_tp, l4525_uenv1)
                    t4528_lv = (((t4481_cell[]))(l4520_ty__))(t4527_ar)
                    l4529_x_ = getfield((t4528_lv), 1)
                    l4530_venv2 = getfield((t4528_lv), 2)
                    l4531_uenv2 = getfield((t4528_lv), 3)
                    t4532_tp = ml_append_list(l4524_venv1, l4530_venv2)
                    t4488_m = (_C19(l4523_f_, l4529_x_), t4532_tp, l4531_uenv2)
                    t4489_md = true
                end
            end
            if !t4489_md
                l4533_tm = nothing
                l4534_pty = nothing
                if ((t4487_scrut) isa _C21)
                    l4533_tm = getfield((t4487_scrut), :f1)
                    l4534_pty = getfield((t4487_scrut), :f2)
                    t4535_tp = (((((l4465_unify))(Some(l4533_tm)))(l4486_uenv))(t4482_a))(l4534_pty)
                    t4536_ar = (l4533_tm, l4485_venv, t4535_tp)
                    t4488_m = (((t4481_cell[]))(t4482_a))(t4536_ar)
                    t4489_md = true
                end
            end
            if !t4489_md
                l4537_v = nothing
                l4538_bod = nothing
                if ((t4487_scrut) isa _C20)
                    l4537_v = getfield((t4487_scrut), :f1)
                    l4538_bod = getfield((t4487_scrut), :f2)
                    t4539_scrut = t4482_a
                    t4540_m = nothing
                    t4541_md = false
                    if !t4541_md
                        l4543_ty_ = nothing
                        l4542_ty__ = nothing
                        if (((t4539_scrut) isa _C15) && ((ml_equal((getfield((t4539_scrut), :f1)), "fun")) && (((getfield((t4539_scrut), :f2)) isa PCons) && (((getfield((getfield((t4539_scrut), :f2)), :tail)) isa PCons) && ((getfield((getfield((getfield((t4539_scrut), :f2)), :tail)), :tail)) isa PNil)))))
                            l4543_ty_ = getfield((getfield((t4539_scrut), :f2)), :head)
                            l4542_ty__ = getfield((getfield((getfield((t4539_scrut), :f2)), :tail)), :head)
                            t4540_m = (l4543_ty_, l4542_ty__)
                            t4541_md = true
                        end
                    end
                    if !t4541_md
                        t4544_tp = ((l4244_new_type_var))(nothing)
                        t4545_tp = ((l4244_new_type_var))(nothing)
                        t4540_m = (t4545_tp, t4544_tp)
                        t4541_md = true
                    end
                    if !t4541_md
                        throw(Match_failure("preterm.ml", 362, 10))
                    end
                    t4546_lv = t4540_m
                    l4547_ty_ = getfield((t4546_lv), 1)
                    l4548_ty__ = getfield((t4546_lv), 2)
                    l4549_ty___ = _C15("fun", PCons(l4547_ty_, PCons(l4548_ty__, NIL)))
                    l4550_uenv0 = (((((l4465_unify))(Some(l4484_ptm)))(l4486_uenv))(l4549_ty___))(t4482_a)
                    t4551_ifr = nothing
                    if (ml_deref(t4062_g))
                        t4552_ar = ((t4466_cell[]))(l4537_v)
                        t4551_ifr = (((t339_g))((t4553_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4553_a
                            t4554_tp = ((l4244_new_type_var))(nothing)
    return (t4553_a, t4554_tp)
end))(t4552_ar)
                    else
                        t4551_ifr = NIL
                    end
                    l4555_cseed = t4551_ifr
                    t4556_lv = (((t4481_cell[]))(l4547_ty_))((l4537_v, l4555_cseed, l4550_uenv0))
                    l4557_v_ = getfield((t4556_lv), 1)
                    l4558_venv1 = getfield((t4556_lv), 2)
                    l4559_uenv1 = getfield((t4556_lv), 3)
                    t4560_tp = ml_append_list(l4555_cseed, l4558_venv1)
                    t4561_lv = (l4557_v_, t4560_tp, l4559_uenv1)
                    l4562_v_ = getfield((t4561_lv), 1)
                    l4563_venv1 = getfield((t4561_lv), 2)
                    l4564_uenv1 = getfield((t4561_lv), 3)
                    t4565_tp = ml_append_list(l4563_venv1, l4485_venv)
                    t4566_ar = (l4538_bod, t4565_tp, l4564_uenv1)
                    t4567_lv = (((t4481_cell[]))(l4548_ty__))(t4566_ar)
                    l4568_bod_ = getfield((t4567_lv), 1)
                    l4569_venv2 = getfield((t4567_lv), 2)
                    l4570_uenv2 = getfield((t4567_lv), 3)
                    t4488_m = (_C20(l4562_v_, l4568_bod_), l4569_venv2, l4570_uenv2)
                    t4489_md = true
                end
            end
            if !t4489_md
                t4488_m = ml_failwith("typify: unexpected constant at this stage")
                t4489_md = true
            end
            if !t4489_md
                throw(Match_failure("preterm.ml", 333, 4))
            end
    return t4488_m
end
end
    t4571_cell = MLRef(nothing)
    t4571_cell[] = (t4572_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4572_a
        return (t4573_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4573_a
            return (t4574_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4574_a
                t4575_scrut = t4572_a
                t4576_m = nothing
                t4577_md = false
                if !t4577_md
                    l4578_f = nothing
                    l4579_x = nothing
                    if ((t4575_scrut) isa _C19)
                        l4578_f = getfield((t4575_scrut), :f1)
                        l4579_x = getfield((t4575_scrut), :f2)
                        t4580_ar = (((t4571_cell[]))(l4579_x))(t4573_a)
                        t4576_m = ((((t4571_cell[]))(l4578_f))(t4580_ar))(t4574_a)
                        t4577_md = true
                    end
                end
                if !t4577_md
                    l4581_v = nothing
                    l4582_bod = nothing
                    if ((t4575_scrut) isa _C20)
                        l4581_v = getfield((t4575_scrut), :f1)
                        l4582_bod = getfield((t4575_scrut), :f2)
                        t4583_ar = (((t4571_cell[]))(l4582_bod))(t4573_a)
                        t4576_m = ((((t4571_cell[]))(l4581_v))(t4583_ar))(t4574_a)
                        t4577_md = true
                    end
                end
                if !t4577_md
                    if ((t4575_scrut) isa _C17)
                        t4576_m = ((t4573_a))(t4574_a)
                        t4577_md = true
                    end
                end
                if !t4577_md
                    l4584_s = nothing
                    l4585_ty = nothing
                    if ((t4575_scrut) isa _C18)
                        l4584_s = getfield((t4575_scrut), :f1)
                        l4585_ty = getfield((t4575_scrut), :f2)
                        t4586_ar = ml_deref(t2908_g)
                        l4589_maps = t640_g((t4587_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4587_a
                            l4588_s_ = getfield((t4587_a), 1)
    return ml_eq(l4588_s_, l4584_s)
end, t4586_ar)
                        t4590_ifr = nothing
                        if (ml_eq(l4589_maps, NIL))
                            t4590_ifr = ((t4573_a))(t4574_a)
                        else
                            t4590_ifr = t695_g((t4591_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4591_a
                                l4592_ty_ = getfield((getfield((t4591_a), 2)), 2)
                                l4593_ty_ = ((l4284_pretype_instance))(l4592_ty_)
                                t4594_ar = (((((l4465_unify))(Some(t4572_a)))(t4574_a))(l4593_ty_))(l4585_ty)
    return ((t4573_a))(t4594_ar)
end, l4589_maps)
                        end
                        t4576_m = t4590_ifr
                        t4577_md = true
                    end
                end
                if !t4577_md
                    throw(Match_failure("preterm.ml", 390, 4))
                end
    return t4576_m
end
end
end
    t4595_cell = MLRef(nothing)
    t4595_cell[] = (t4596_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4596_a
        return (t4597_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4597_a
            t4598_scrut = t4597_a
            t4599_m = nothing
            t4600_md = false
            if !t4600_md
                l4601_s = nothing
                l4602_ty = nothing
                if ((t4598_scrut) isa _C17)
                    l4601_s = getfield((t4598_scrut), :f1)
                    l4602_ty = getfield((t4598_scrut), :f2)
                    t4603_c = (((t4299_cell[]))(t4596_a))(l4602_ty)
                    t4599_m = _C17(l4601_s, t4603_c)
                    t4600_md = true
                end
            end
            if !t4600_md
                l4604_f = nothing
                l4605_x = nothing
                if ((t4598_scrut) isa _C19)
                    l4604_f = getfield((t4598_scrut), :f1)
                    l4605_x = getfield((t4598_scrut), :f2)
                    t4606_c = (((t4595_cell[]))(t4596_a))(l4605_x)
                    t4607_c = (((t4595_cell[]))(t4596_a))(l4604_f)
                    t4599_m = _C19(t4607_c, t4606_c)
                    t4600_md = true
                end
            end
            if !t4600_md
                l4608_v = nothing
                l4609_bod = nothing
                if ((t4598_scrut) isa _C20)
                    l4608_v = getfield((t4598_scrut), :f1)
                    l4609_bod = getfield((t4598_scrut), :f2)
                    t4610_c = (((t4595_cell[]))(t4596_a))(l4609_bod)
                    t4611_c = (((t4595_cell[]))(t4596_a))(l4608_v)
                    t4599_m = _C20(t4611_c, t4610_c)
                    t4600_md = true
                end
            end
            if !t4600_md
                l4612_s = nothing
                l4613_ty = nothing
                if ((t4598_scrut) isa _C18)
                    l4612_s = getfield((t4598_scrut), :f1)
                    l4613_ty = getfield((t4598_scrut), :f2)
                    l4614_tys = (((t4299_cell[]))(t4596_a))(l4613_ty)
                    t4615_tryr = nothing
                    try
                        t4617_ar = ml_deref(t2908_g)
                        t4626_lv = t684_g((t4618_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4618_a
                            l4619_s_ = getfield((t4618_a), 1)
                            l4620_c_ = getfield((getfield((t4618_a), 2)), 1)
                            l4621_ty_ = getfield((getfield((t4618_a), 2)), 2)
                            t4622_bl = ml_eq(l4612_s, l4619_s_)
                            t4623_br = false
                            if t4622_bl
                                t4624_ar = ((l4284_pretype_instance))(l4621_ty_)
                                t4625_ar = ((((l4465_unify))(nothing))(t4596_a))(t4624_ar)
                                t4623_br = t416_g(t4625_ar, l4613_ty)
                            end
    return t4623_br
end, t4617_ar)
                        l4627_c_ = getfield((getfield((t4626_lv), 2)), 1)
                        t4615_tryr = ((l4249_pmk_cv))((l4627_c_, l4614_tys))
                    catch t4628_exn
                        if !(t4628_exn isa MLException); rethrow(); end
                        t4616_tryd = false
                        if !t4616_tryd
                            if ((t4628_exn) isa HolError)
                                t4615_tryr = _C18(l4612_s, l4614_tys)
                                t4616_tryd = true
                            end
                        end
                        if !t4616_tryd; rethrow(); end
                    end
                    t4599_m = t4615_tryr
                    t4600_md = true
                end
            end
            if !t4600_md
                throw(Match_failure("preterm.ml", 407, 4))
            end
    return t4599_m
end
end
    t4629_cell = MLRef(nothing)
    t4629_cell[] = (t4630_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4630_a
        t4631_scrut = t4630_a
        t4632_m = nothing
        t4633_md = false
        if !t4633_md
            l4634_n = nothing
            if ((t4631_scrut) isa _C16)
                l4634_n = getfield((t4631_scrut), :f1)
                t4635_ar = ml_string_of_int(l4634_n)
                l4636_s = ml_string_concat("?", t4635_ar)
                t4637_tp = mk_vartype(l4636_s)
                t4632_m = (t4637_tp, true)
                t4633_md = true
            end
        end
        if !t4633_md
            l4638_v = nothing
            if ((t4631_scrut) isa _C14)
                l4638_v = getfield((t4631_scrut), :f1)
                t4639_tp = mk_vartype(l4638_v)
                t4632_m = (t4639_tp, false)
                t4633_md = true
            end
        end
        if !t4633_md
            l4640_con = nothing
            l4641_args = nothing
            if ((t4631_scrut) isa _C15)
                l4640_con = getfield((t4631_scrut), :f1)
                l4641_args = getfield((t4631_scrut), :f2)
                t4642_ar = (((t339_g))(t4629_cell[]))(l4641_args)
                t4643_lv = t855_g(t4642_ar)
                l4644_args_ = getfield((t4643_lv), 1)
                l4645_translated = getfield((t4643_lv), 2)
                l4646_translated = ml_list_fold_left(ml_curried(ml_bool_or, 2), false, l4645_translated)
                t4647_tp = mk_type((l4640_con, l4644_args_))
                t4632_m = (t4647_tp, l4646_translated)
                t4633_md = true
            end
        end
        if !t4633_md
            throw(Match_failure("preterm.ml", 426, 4))
        end
    return t4632_m
end
    l4650_type_of_pretype = (t4648_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4648_a
        t4649_ar = ((t4629_cell[]))(t4648_a)
    return ml_fst(t4649_ar)
end
    l4651_stvs_translated_terms = ml_ref(NIL)
    t4652_cell = MLRef(nothing)
    t4652_cell[] = (t4653_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4653_a
        t4654_scrut = t4653_a
        t4655_m = nothing
        t4656_md = false
        if !t4656_md
            l4657_s = nothing
            l4658_pty = nothing
            if ((t4654_scrut) isa _C17)
                l4657_s = getfield((t4654_scrut), :f1)
                l4658_pty = getfield((t4654_scrut), :f2)
                t4659_lv = ((t4629_cell[]))(l4658_pty)
                l4660_ty = getfield((t4659_lv), 1)
                l4661_translated = getfield((t4659_lv), 2)
                l4662_v = mk_var((l4657_s, l4660_ty))
                t4663_bl = l4661_translated
                t4664_br = false
                if t4663_bl
                    t4665_ar = ml_deref(l4651_stvs_translated_terms)
                    t4667_ar = t620_g((t4666_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4666_a
    return ml_eq(l4657_s, t4666_a)
end, t4665_ar)
                    t4664_br = ml_not(t4667_ar)
                end
                t4668_ifr = nothing
                if (t4664_br)
                    t4669_c = ml_deref(l4651_stvs_translated_terms)
                    t4670_ar = PCons(l4657_s, t4669_c)
                    t4668_ifr = ml_assign!(l4651_stvs_translated_terms, t4670_ar)
                end
                t4671_d = t4668_ifr
                t4655_m = l4662_v
                t4656_md = true
            end
        end
        if !t4656_md
            l4672_s = nothing
            l4673_pty = nothing
            if ((t4654_scrut) isa _C18)
                l4672_s = getfield((t4654_scrut), :f1)
                l4673_pty = getfield((t4654_scrut), :f2)
                t4674_lv = ((t4629_cell[]))(l4673_pty)
                l4675_ty = getfield((t4674_lv), 1)
                l4676_translated = getfield((t4674_lv), 2)
                l4677_c = t1981_g((l4672_s, l4675_ty))
                t4678_bl = l4676_translated
                t4679_br = false
                if t4678_bl
                    t4680_ar = ml_deref(l4651_stvs_translated_terms)
                    t4682_ar = t620_g((t4681_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4681_a
    return ml_eq(l4672_s, t4681_a)
end, t4680_ar)
                    t4679_br = ml_not(t4682_ar)
                end
                t4683_ifr = nothing
                if (t4679_br)
                    t4684_c = ml_deref(l4651_stvs_translated_terms)
                    t4685_ar = PCons(l4672_s, t4684_c)
                    t4683_ifr = ml_assign!(l4651_stvs_translated_terms, t4685_ar)
                end
                t4686_d = t4683_ifr
                t4655_m = l4677_c
                t4656_md = true
            end
        end
        if !t4656_md
            l4687_l = nothing
            l4688_r = nothing
            if ((t4654_scrut) isa _C19)
                l4687_l = getfield((t4654_scrut), :f1)
                l4688_r = getfield((t4654_scrut), :f2)
                t4689_tp = ((t4652_cell[]))(l4688_r)
                t4690_tp = ((t4652_cell[]))(l4687_l)
                t4691_ar = (t4690_tp, t4689_tp)
                t4655_m = mk_comb(t4691_ar)
                t4656_md = true
            end
        end
        if !t4656_md
            l4692_v = nothing
            l4693_bod = nothing
            if ((t4654_scrut) isa _C20)
                l4692_v = getfield((t4654_scrut), :f1)
                l4693_bod = getfield((t4654_scrut), :f2)
                t4694_tp = ((t4652_cell[]))(l4693_bod)
                t4695_tp = ((t4652_cell[]))(l4692_v)
                t4696_ar = (t4695_tp, t4694_tp)
                t4655_m = ((t2238_g))(t4696_ar)
                t4656_md = true
            end
        end
        if !t4656_md
            l4697_ptm = nothing
            l4698_pty = nothing
            if ((t4654_scrut) isa _C21)
                l4697_ptm = getfield((t4654_scrut), :f1)
                l4698_pty = getfield((t4654_scrut), :f2)
                t4655_m = ((t4652_cell[]))(l4697_ptm)
                t4656_md = true
            end
        end
        if !t4656_md
            throw(Match_failure("preterm.ml", 445, 6))
        end
    return t4655_m
end
    l4707_report_type_invention = (t4699_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4699_a
        t4700_ar = ml_deref(l4651_stvs_translated_terms)
        t4701_ifr = nothing
        if (ml_neq(t4700_ar, NIL))
            t4702_ifr = nothing
            if (ml_deref(t4064_g))
                t4703_ar = ml_deref(l4651_stvs_translated_terms)
                t4704_ar = ml_string_concat_list(", ", t4703_ar)
                t4705_ar = ml_string_concat("typechecking error (cannot infer type of variables): ", t4704_ar)
                t4702_ifr = ml_failwith(t4705_ar)
            else
                t4706_ar = ml_deref(t4063_g)
                t4702_ifr = t1007_g(t4706_ar, "inventing type variables")
            end
            t4701_ifr = t4702_ifr
        end
    return t4701_ifr
end
    l4712_term_of_preterm = (t4708_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4708_a
        t4709_disc = ml_assign!(l4651_stvs_translated_terms, NIL)
        l4710_tm = ((t4652_cell[]))(t4708_a)
        t4711_disc = ((l4707_report_type_invention))(nothing)
    return l4710_tm
end
    l4730_retypecheck = (t4713_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4713_a
        return (t4714_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4714_a
            l4715_ty = ((l4244_new_type_var))(nothing)
            t4716_tryr = nothing
            try
                t4716_tryr = (((t4481_cell[]))(l4715_ty))((t4714_a, t4713_a, t1152_g))
            catch t4718_exn
                if !(t4718_exn isa MLException); rethrow(); end
                t4717_tryd = false
                if !t4717_tryd
                    l4719_e = nothing
                    if ((t4718_exn) isa HolError)
                        l4719_e = getfield((t4718_exn), :message)
                        t4720_ar = ml_string_concat("typechecking error (initial type assignment):", l4719_e)
                        t4716_tryr = ml_failwith(t4720_ar)
                        t4717_tryd = true
                    end
                end
                if !t4717_tryd; rethrow(); end
            end
            t4721_lv = t4716_tryr
            l4722_ptm_ = getfield((t4721_lv), 1)
            l4723_env = getfield((t4721_lv), 3)
            t4724_tryr = nothing
            try
                t4724_tryr = ((((t4571_cell[]))(l4722_ptm_))((t4726_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4726_a
    return t4726_a
end))(l4723_env)
            catch t4727_exn
                if !(t4727_exn isa MLException); rethrow(); end
                t4725_tryd = false
                if !t4725_tryd
                    if ((t4727_exn) isa HolError)
                        t4724_tryr = ml_failwith("typechecking error (overload resolution)")
                        t4725_tryd = true
                    end
                end
                if !t4725_tryd; rethrow(); end
            end
            l4728_env_ = t4724_tryr
            l4729_ptm__ = (((t4595_cell[]))(l4728_env_))(l4722_ptm_)
    return l4729_ptm__
end
end
    t4731_lv = (l4650_type_of_pretype, l4712_term_of_preterm, l4730_retypecheck)
    l4732_type_of_pretype = getfield((t4731_lv), 1)
    l4733_term_of_preterm = getfield((t4731_lv), 2)
    l4734_retypecheck = getfield((t4731_lv), 3)
    (l4732_type_of_pretype, l4733_term_of_preterm, l4734_retypecheck)
end
const t4735_g = getfield(t4238_initres, 1)
const t4736_g = getfield(t4238_initres, 2)
const t4737_g = getfield(t4238_initres, 3)
# source preterm.ml:494:154568
