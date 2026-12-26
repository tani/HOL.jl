# Generated from HOL Light source `parser.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# Type and constructor declarations from parser.ml
struct _E22 <: MLException end
const _Es23 = _E22()
ml_tag(::_E22) = 1000001
ml_fields(::_E22) = ()
mutable struct _C24
    f1;
end
ml_tag(::_C24) = 1000000
ml_fields(x::_C24) = (x.f1)
mutable struct _C25
    f1;
end
ml_tag(::_C25) = 1000001
ml_fields(x::_C25) = (x.f1)
# source parser.ml:17:156726
const t4738_evalres = let
    t4739_d = ((t2905_g))((",", (14, "right")))
    nothing
end
# source parser.ml:23:157014
# source parser.ml:25:157025
function t4740_g(t4741_a, t4742_a, t4743_a)
    Base.Experimental.@force_compile
    @nospecialize t4741_a
    @nospecialize t4742_a
    @nospecialize t4743_a
    t4744_tryr = nothing
    try
        t4744_tryr = ((t4741_a))(t4743_a)
    catch t4746_exn
        if !(t4746_exn isa MLException); rethrow(); end
        t4745_tryd = false
        if !t4745_tryd
            if ((t4746_exn) isa _E22)
                t4744_tryr = ((t4742_a))(t4743_a)
                t4745_tryd = true
            end
        end
        if !t4745_tryd; rethrow(); end
    end
    return t4744_tryr
end
function t4740_g(t4747_a)
    Base.Experimental.@force_compile
    @nospecialize t4747_a
    return (t4748_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4748_a
        return (t4749_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4749_a
        return t4740_g(t4747_a, t4748_a, t4749_a)
end
end
end
# source parser.ml:29:157114
function t4750_g(t4751_a, t4752_a, t4753_a)
    Base.Experimental.@force_compile
    @nospecialize t4751_a
    @nospecialize t4752_a
    @nospecialize t4753_a
    t4754_lv = ((t4751_a))(t4753_a)
    l4755_result1 = getfield((t4754_lv), 1)
    l4756_rest1 = getfield((t4754_lv), 2)
    t4757_lv = ((t4752_a))(l4756_rest1)
    l4758_result2 = getfield((t4757_lv), 1)
    l4759_rest2 = getfield((t4757_lv), 2)
    return ((l4755_result1, l4758_result2), l4759_rest2)
end
function t4750_g(t4760_a)
    Base.Experimental.@force_compile
    @nospecialize t4760_a
    return (t4761_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4761_a
        return (t4762_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4762_a
        return t4750_g(t4760_a, t4761_a, t4762_a)
end
end
end
# source parser.ml:34:157254
function t4763_g(t4764_a, t4765_a)
    Base.Experimental.@force_compile
    @nospecialize t4764_a
    @nospecialize t4765_a
    t4766_tryr = nothing
    try
        t4768_lv = ((t4764_a))(t4765_a)
        l4769_result = getfield((t4768_lv), 1)
        l4770_next = getfield((t4768_lv), 2)
        t4771_lv = t4763_g(t4764_a, l4770_next)
        l4772_results = getfield((t4771_lv), 1)
        l4773_rest = getfield((t4771_lv), 2)
        t4766_tryr = (PCons(l4769_result, l4772_results), l4773_rest)
    catch t4774_exn
        if !(t4774_exn isa MLException); rethrow(); end
        t4767_tryd = false
        if !t4767_tryd
            if ((t4774_exn) isa _E22)
                t4766_tryr = (NIL, t4765_a)
                t4767_tryd = true
            end
        end
        if !t4767_tryd; rethrow(); end
    end
    return t4766_tryr
end
function t4763_g(t4775_a)
    Base.Experimental.@force_compile
    @nospecialize t4775_a
    return (t4776_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4776_a
        return t4763_g(t4775_a, t4776_a)
end
end
# source parser.ml:40:157417
function t4777_g(t4778_a, t4779_a, t4780_a)
    Base.Experimental.@force_compile
    @nospecialize t4778_a
    @nospecialize t4779_a
    @nospecialize t4780_a
    t4781_lv = ((t4778_a))(t4780_a)
    l4782_result = getfield((t4781_lv), 1)
    l4783_rest = getfield((t4781_lv), 2)
    t4784_tp = ((t4779_a))(l4782_result)
    return (t4784_tp, l4783_rest)
end
function t4777_g(t4785_a)
    Base.Experimental.@force_compile
    @nospecialize t4785_a
    return (t4786_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4786_a
        return (t4787_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4787_a
        return t4777_g(t4785_a, t4786_a, t4787_a)
end
end
end
# source parser.ml:44:157509
function t4788_g(t4789_a, t4790_a, t4791_a)
    Base.Experimental.@force_compile
    @nospecialize t4789_a
    @nospecialize t4790_a
    @nospecialize t4791_a
    t4792_tryr = nothing
    try
        t4792_tryr = ((t4790_a))(t4791_a)
    catch t4794_exn
        if !(t4794_exn isa MLException); rethrow(); end
        t4793_tryd = false
        if !t4793_tryd
            if ((t4794_exn) isa _E22)
                t4795_ar = ml_string_concat(t4789_a, " expected")
                t4792_tryr = ml_failwith(t4795_ar)
                t4793_tryd = true
            end
        end
        if !t4793_tryd; rethrow(); end
    end
    return t4792_tryr
end
function t4788_g(t4796_a)
    Base.Experimental.@force_compile
    @nospecialize t4796_a
    return (t4797_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4797_a
        return (t4798_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4798_a
        return t4788_g(t4796_a, t4797_a, t4798_a)
end
end
end
# source parser.ml:48:157599
function t4799_g(t4800_a, t4801_a, t4802_a)
    Base.Experimental.@force_compile
    @nospecialize t4800_a
    @nospecialize t4801_a
    @nospecialize t4802_a
    t4806_ar = (((t4788_g))(t4802_a))(t4800_a)
    t4807_ar = (((t4750_g))(t4801_a))(t4806_ar)
    t4808_ar = (((t4777_g))(t4807_ar))(ml_snd)
    t4809_ar = ((t4763_g))(t4808_ar)
    t4810_ar = (((t4750_g))(t4800_a))(t4809_ar)
    return (((t4777_g))(t4810_ar))((t4803_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4803_a
        l4804_h = getfield((t4803_a), 1)
        l4805_t = getfield((t4803_a), 2)
    return PCons(l4804_h, l4805_t)
end)
end
function t4799_g(t4811_a)
    Base.Experimental.@force_compile
    @nospecialize t4811_a
    return (t4812_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4812_a
        return (t4813_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4813_a
        return t4799_g(t4811_a, t4812_a, t4813_a)
end
end
end
# source parser.ml:51:157696
function t4814_g(t4815_a)
    Base.Experimental.@force_compile
    @nospecialize t4815_a
    return (NIL, t4815_a)
end
# source parser.ml:53:157728
function t4816_g(t4817_a, t4818_a, t4819_a)
    Base.Experimental.@force_compile
    @nospecialize t4817_a
    @nospecialize t4818_a
    @nospecialize t4819_a
    t4820_ar = t4799_g(t4817_a, t4818_a, t4819_a)
    return (((t4740_g))(t4820_ar))(t4814_g)
end
function t4816_g(t4821_a)
    Base.Experimental.@force_compile
    @nospecialize t4821_a
    return (t4822_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4822_a
        return (t4823_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4823_a
        return t4816_g(t4821_a, t4822_a, t4823_a)
end
end
end
# source parser.ml:56:157790
function t4824_g(t4825_a, t4826_a, t4827_a, t4828_a)
    Base.Experimental.@force_compile
    @nospecialize t4825_a
    @nospecialize t4826_a
    @nospecialize t4827_a
    @nospecialize t4828_a
    t4840_ar = (((t4788_g))(t4828_a))(t4825_a)
    t4841_ar = (((t4750_g))(t4826_a))(t4840_ar)
    t4842_ar = ((t4763_g))(t4841_ar)
    t4843_ar = (((t4750_g))(t4825_a))(t4842_ar)
    return (((t4777_g))(t4843_ar))((t4829_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4829_a
        l4830_x = getfield((t4829_a), 1)
        l4831_opxs = getfield((t4829_a), 2)
        t4832_lv = t855_g(l4831_opxs)
        l4833_ops = getfield((t4832_lv), 1)
        l4834_xs = getfield((t4832_lv), 2)
        t4835_ar = ((t374_g))(l4834_xs)
        t4836_ar = ((t374_g))(l4833_ops)
    return t488_g((t4837_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4837_a
            return (t4838_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4838_a
                return (t4839_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4839_a
    return ((((t4827_a))(t4837_a))(t4839_a))(t4838_a)
end
end
end, t4836_ar, t4835_ar, l4830_x)
end)
end
function t4824_g(t4844_a)
    Base.Experimental.@force_compile
    @nospecialize t4844_a
    return (t4845_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4845_a
        return (t4846_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4846_a
        return (t4847_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4847_a
        return t4824_g(t4844_a, t4845_a, t4846_a, t4847_a)
end
end
end
end
# source parser.ml:61:157985
function t4848_g(t4849_a, t4850_a, t4851_a, t4852_a)
    Base.Experimental.@force_compile
    @nospecialize t4849_a
    @nospecialize t4850_a
    @nospecialize t4851_a
    @nospecialize t4852_a
    t4863_ar = (((t4788_g))(t4852_a))(t4849_a)
    t4864_ar = (((t4750_g))(t4850_a))(t4863_ar)
    t4865_ar = ((t4763_g))(t4864_ar)
    t4866_ar = (((t4750_g))(t4849_a))(t4865_ar)
    return (((t4777_g))(t4866_ar))((t4853_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4853_a
        l4854_x = getfield((t4853_a), 1)
        l4855_opxs = getfield((t4853_a), 2)
        t4856_ifr = nothing
        if (ml_eq(l4855_opxs, NIL))
            t4856_ifr = l4854_x
        else
            t4857_lv = t855_g(l4855_opxs)
            l4858_ops = getfield((t4857_lv), 1)
            l4859_xs = getfield((t4857_lv), 2)
            t4860_ar = t350_g(l4859_xs)
            t4861_c = t358_g(l4859_xs)
            t4862_ar = PCons(l4854_x, t4861_c)
            t4856_ifr = t488_g(t4851_a, l4858_ops, t4862_ar, t4860_ar)
        end
    return t4856_ifr
end)
end
function t4848_g(t4867_a)
    Base.Experimental.@force_compile
    @nospecialize t4867_a
    return (t4868_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4868_a
        return (t4869_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4869_a
        return (t4870_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4870_a
        return t4848_g(t4867_a, t4868_a, t4869_a, t4870_a)
end
end
end
end
# source parser.ml:67:158211
function t4871_g(t4872_a, t4873_a)
    Base.Experimental.@force_compile
    @nospecialize t4872_a
    @nospecialize t4873_a
    t4874_tryr = nothing
    try
        t4876_lv = ((t4872_a))(t4873_a)
        l4877_x = getfield((t4876_lv), 1)
        l4878_rest = getfield((t4876_lv), 2)
        t4874_tryr = (PCons(l4877_x, NIL), l4878_rest)
    catch t4879_exn
        if !(t4879_exn isa MLException); rethrow(); end
        t4875_tryd = false
        if !t4875_tryd
            if ((t4879_exn) isa _E22)
                t4874_tryr = (NIL, t4873_a)
                t4875_tryd = true
            end
        end
        if !t4875_tryd; rethrow(); end
    end
    return t4874_tryr
end
function t4871_g(t4880_a)
    Base.Experimental.@force_compile
    @nospecialize t4880_a
    return (t4881_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4881_a
        return t4871_g(t4880_a, t4881_a)
end
end
# source parser.ml:71:158307
function t4882_g(t4883_a, t4884_a)
    Base.Experimental.@force_compile
    @nospecialize t4883_a
    @nospecialize t4884_a
    t4885_m = nothing
    t4886_md = false
    if !t4886_md
        if ((t4884_a) isa PNil)
            t4885_m = ml_raise(_Es23)
            t4886_md = true
        end
    end
    if !t4886_md
        l4888_h = nothing
        l4887_t = nothing
        if ((t4884_a) isa PCons)
            l4888_h = getfield((t4884_a), :head)
            l4887_t = getfield((t4884_a), :tail)
            t4889_ifr = nothing
            if (((t4883_a))(l4888_h))
                t4889_ifr = (l4888_h, l4887_t)
            else
                t4889_ifr = ml_raise(_Es23)
            end
            t4885_m = t4889_ifr
            t4886_md = true
        end
    end
    if !t4886_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t4885_m
end
function t4882_g(t4890_a)
    Base.Experimental.@force_compile
    @nospecialize t4890_a
    return (t4891_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4891_a
        return t4882_g(t4890_a, t4891_a)
end
end
# source parser.ml:76:158413
function t4892_g(t4893_a)
    Base.Experimental.@force_compile
    @nospecialize t4893_a
    return ((t4882_g))((t4894_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4894_a
    return ml_eq(t4894_a, t4893_a)
end)
end
# source parser.ml:78:158458
function t4895_g(t4896_a, t4897_a, t4898_a)
    Base.Experimental.@force_compile
    @nospecialize t4896_a
    @nospecialize t4897_a
    @nospecialize t4898_a
    t4899_ifr = nothing
    if (ml_le(t4896_a, 0))
        t4899_ifr = ((t4763_g))(t4897_a)
    else
        t4903_ar = ml_isub(t4896_a, 1)
        t4904_ar = (((t4895_g))(t4903_ar))(t4897_a)
        t4905_ar = (((t4750_g))(t4897_a))(t4904_ar)
        t4899_ifr = (((t4777_g))(t4905_ar))((t4900_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4900_a
            l4901_h = getfield((t4900_a), 1)
            l4902_t = getfield((t4900_a), 2)
    return PCons(l4901_h, l4902_t)
end)
    end
    t4906_fn = t4899_ifr
    return ((t4906_fn))(t4898_a)
end
function t4895_g(t4907_a)
    Base.Experimental.@force_compile
    @nospecialize t4907_a
    return (t4908_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4908_a
        return (t4909_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4909_a
        return t4895_g(t4907_a, t4908_a, t4909_a)
end
end
end
# source parser.ml:82:158575
function t4910_g(t4911_a)
    Base.Experimental.@force_compile
    @nospecialize t4911_a
    t4912_ifr = nothing
    if (ml_eq(t4911_a, NIL))
        t4912_ifr = (0, t4911_a)
    else
        t4912_ifr = ml_failwith("Unparsed input")
    end
    return t4912_ifr
end
# source parser.ml:89:158900
# source parser.ml:98:159368
const t4913_evalres = let
    t4914_d = ((t2817_g))(PCons("//", NIL))
    nothing
end
# source parser.ml:100:159392
const t4915_g = let
    ml_ref(_C25("//"))
end
# source parser.ml:102:159434
const t4916_g = let
    l4920_collect = (t4917_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4917_a
        l4918_h = getfield((t4917_a), 1)
        l4919_t = getfield((t4917_a), 2)
    return t476_g(ml_curried(ml_string_concat, 2), PCons(l4918_h, l4919_t))
end
    l4928_reserve = (t4921_a) -> begin
    @nospecialize t4921_a
        t4922_m = nothing
        t4923_md = false
        if !t4923_md
            l4925_tok = nothing
            l4924_n = nothing
            if ((t4921_a) isa _C24)
                l4925_tok = t4921_a
                l4924_n = getfield((t4921_a), :f1)
                t4926_ifr = nothing
                if (((t2819_g))(l4924_n))
                    t4926_ifr = _C25(l4924_n)
                else
                    t4926_ifr = l4925_tok
                end
                t4922_m = t4926_ifr
                t4923_md = true
            end
        end
        if !t4923_md
            l4927_t = t4921_a
            t4922_m = l4927_t
            t4923_md = true
        end
        if !t4923_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t4922_m
end
    l4932_stringof = (t4929_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4929_a
        t4930_ar = ((t476_g))(ml_curried(ml_string_concat, 2))
        t4931_ar = (((t4895_g))(1))(t4929_a)
    return (((t4777_g))(t4931_ar))(t4930_ar)
end
    t4933_ar = ((t4882_g))(t2797_g)
    t4934_ar = ((l4932_stringof))(t4933_ar)
    t4935_ar = ((t4882_g))(t2800_g)
    t4936_ar = ((l4932_stringof))(t4935_ar)
    l4937_simple_ident = (((t4740_g))(t4936_ar))(t4934_ar)
    t4938_ar = ((t4871_g))(l4937_simple_ident)
    t4939_ar = t4892_g("_")
    t4940_ar = ((l4932_stringof))(t4939_ar)
    t4941_ar = (((t4750_g))(t4940_ar))(t4938_ar)
    l4942_undertail = (((t4777_g))(t4941_ar))(l4920_collect)
    t4943_ar = ((t4763_g))(l4942_undertail)
    t4944_ar = (((t4740_g))(l4942_undertail))(l4937_simple_ident)
    t4945_ar = (((t4750_g))(t4944_ar))(t4943_ar)
    l4946_ident = (((t4777_g))(t4945_ar))(l4920_collect)
    t4947_ar = ((t4882_g))(t2795_g)
    l4948_septok = ((l4932_stringof))(t4947_ar)
    l4978_escapecode = (t4949_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4949_a
        t4950_scrut = t4949_a
        t4951_m = nothing
        t4952_md = false
        if !t4952_md
            l4953_rst = nothing
            if (((t4950_scrut) isa PCons) && (ml_equal((getfield((t4950_scrut), :head)), "\\")))
                l4953_rst = getfield((t4950_scrut), :tail)
                t4951_m = ("\\", l4953_rst)
                t4952_md = true
            end
        end
        if !t4952_md
            l4954_rst = nothing
            if (((t4950_scrut) isa PCons) && (ml_equal((getfield((t4950_scrut), :head)), "\"")))
                l4954_rst = getfield((t4950_scrut), :tail)
                t4951_m = ("\"", l4954_rst)
                t4952_md = true
            end
        end
        if !t4952_md
            l4955_rst = nothing
            if (((t4950_scrut) isa PCons) && (ml_equal((getfield((t4950_scrut), :head)), "'")))
                l4955_rst = getfield((t4950_scrut), :tail)
                t4951_m = ("'", l4955_rst)
                t4952_md = true
            end
        end
        if !t4952_md
            l4956_rst = nothing
            if (((t4950_scrut) isa PCons) && (ml_equal((getfield((t4950_scrut), :head)), "n")))
                l4956_rst = getfield((t4950_scrut), :tail)
                t4951_m = ("\n", l4956_rst)
                t4952_md = true
            end
        end
        if !t4952_md
            l4957_rst = nothing
            if (((t4950_scrut) isa PCons) && (ml_equal((getfield((t4950_scrut), :head)), "r")))
                l4957_rst = getfield((t4950_scrut), :tail)
                t4951_m = ("\r", l4957_rst)
                t4952_md = true
            end
        end
        if !t4952_md
            l4958_rst = nothing
            if (((t4950_scrut) isa PCons) && (ml_equal((getfield((t4950_scrut), :head)), "t")))
                l4958_rst = getfield((t4950_scrut), :tail)
                t4951_m = ("\t", l4958_rst)
                t4952_md = true
            end
        end
        if !t4952_md
            l4959_rst = nothing
            if (((t4950_scrut) isa PCons) && (ml_equal((getfield((t4950_scrut), :head)), "b")))
                l4959_rst = getfield((t4950_scrut), :tail)
                t4951_m = ("\b", l4959_rst)
                t4952_md = true
            end
        end
        if !t4952_md
            l4960_rst = nothing
            if (((t4950_scrut) isa PCons) && (ml_equal((getfield((t4950_scrut), :head)), " ")))
                l4960_rst = getfield((t4950_scrut), :tail)
                t4951_m = (" ", l4960_rst)
                t4952_md = true
            end
        end
        if !t4952_md
            l4963_h = nothing
            l4962_l = nothing
            l4961_rst = nothing
            if (((t4950_scrut) isa PCons) && ((ml_equal((getfield((t4950_scrut), :head)), "x")) && (((getfield((t4950_scrut), :tail)) isa PCons) && ((getfield((getfield((t4950_scrut), :tail)), :tail)) isa PCons))))
                l4963_h = getfield((getfield((t4950_scrut), :tail)), :head)
                l4962_l = getfield((getfield((getfield((t4950_scrut), :tail)), :tail)), :head)
                l4961_rst = getfield((getfield((getfield((t4950_scrut), :tail)), :tail)), :tail)
                t4964_ar = ml_string_concat(l4963_h, l4962_l)
                t4965_ar = ml_string_concat("0x", t4964_ar)
                t4966_ar = ml_int_of_string(t4965_ar)
                t4967_ar = ml_char_chr(t4966_ar)
                t4968_tp = ml_string_make(1, t4967_ar)
                t4951_m = (t4968_tp, l4961_rst)
                t4952_md = true
            end
        end
        if !t4952_md
            l4972_a = nothing
            l4971_b = nothing
            l4970_c = nothing
            l4969_rst = nothing
            if (((t4950_scrut) isa PCons) && (((getfield((t4950_scrut), :tail)) isa PCons) && ((getfield((getfield((t4950_scrut), :tail)), :tail)) isa PCons)))
                l4972_a = getfield((t4950_scrut), :head)
                l4971_b = getfield((getfield((t4950_scrut), :tail)), :head)
                l4970_c = getfield((getfield((getfield((t4950_scrut), :tail)), :tail)), :head)
                l4969_rst = getfield((getfield((getfield((t4950_scrut), :tail)), :tail)), :tail)
                if (t592_g(t2799_g, PCons(l4972_a, PCons(l4971_b, PCons(l4970_c, NIL)))))
                    t4973_ar = ml_string_concat(l4971_b, l4970_c)
                    t4974_ar = ml_string_concat(l4972_a, t4973_ar)
                    t4975_ar = ml_int_of_string(t4974_ar)
                    t4976_ar = ml_char_chr(t4975_ar)
                    t4977_tp = ml_string_make(1, t4976_ar)
                    t4951_m = (t4977_tp, l4969_rst)
                    t4952_md = true
                end
            end
        end
        if !t4952_md
            t4951_m = ml_failwith("lex:unrecognized OCaml-style escape in string")
            t4952_md = true
        end
        if !t4952_md
            throw(Match_failure("parser.ml", 115, 4))
        end
    return t4951_m
end
    t4979_ar = t4892_g("\\")
    t4980_ar = (((t4750_g))(t4979_ar))(l4978_escapecode)
    t4981_ar = (((t4777_g))(t4980_ar))(ml_snd)
    t4985_ar = ((t4882_g))((t4982_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4982_a
        t4983_bl = ml_neq(t4982_a, "\\")
        t4984_br = false
        if t4983_bl
            t4984_br = ml_neq(t4982_a, "\"")
        end
    return t4984_br
end)
    l4986_stringchar = (((t4740_g))(t4985_ar))(t4981_ar)
    t4991_ar = t4892_g("\"")
    t4992_ar = ((t4763_g))(l4986_stringchar)
    t4993_ar = t4892_g("\"")
    t4994_ar = (((t4750_g))(t4993_ar))(t4992_ar)
    t4995_ar = (((t4750_g))(t4994_ar))(t4991_ar)
    l4996_string = (((t4777_g))(t4995_ar))((t4987_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4987_a
        l4988_s = getfield((getfield((t4987_a), 1)), 2)
        t4989_ar = t924_g(l4988_s)
        t4990_ar = ml_string_concat(t4989_ar, "\"")
    return ml_string_concat("\"", t4990_ar)
end)
    t4998_ar = ((t4882_g))(t2796_g)
    t4999_ar = (((t4740_g))(l4996_string))(t4998_ar)
    t5000_ar = (((t4740_g))(t4999_ar))(l4948_septok)
    t5001_ar = (((t4740_g))(t5000_ar))(l4946_ident)
    l5002_rawtoken = (((t4777_g))(t5001_ar))((t4997_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t4997_a
    return _C24(t4997_a)
end)
    t5003_ar = (((t301_g))(l4928_reserve))(ml_snd)
    t5004_ar = ((t4882_g))(t2794_g)
    t5005_ar = ((t4763_g))(t5004_ar)
    t5006_ar = (((t4750_g))(t5005_ar))(l5002_rawtoken)
    l5007_simptoken = (((t4777_g))(t5006_ar))(t5003_ar)
    t5008_cell = MLRef(nothing)
    t5008_cell[] = (t5009_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5009_a
        t5010_tryr = nothing
        try
            t5012_lv = ((l5007_simptoken))(t5009_a)
            l5013_t = getfield((t5012_lv), 1)
            l5014_rst = getfield((t5012_lv), 2)
            t5015_ar = ml_deref(t4915_g)
            t5016_ifr = nothing
            if (ml_eq(l5013_t, t5015_ar))
                t5023_ar = ((t4763_g))((t5017_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5017_a
                    t5018_bl = ml_neq(t5017_a, NIL)
                    t5019_br = false
                    if t5018_bl
                        t5020_ar = t325_g(t5017_a)
                        t5019_br = ml_neq(t5020_ar, "\n")
                    end
                    t5021_ifr = nothing
                    if (t5019_br)
                        t5022_tp = t332_g(t5017_a)
                        t5021_ifr = (1, t5022_tp)
                    else
                        t5021_ifr = ml_raise(_Es23)
                    end
    return t5021_ifr
end)
                t5024_ar = (((t4750_g))(t5023_ar))(t5008_cell[])
                t5016_ifr = t4777_g(t5024_ar, ml_snd, l5014_rst)
            else
                t5025_lv = ((t5008_cell[]))(l5014_rst)
                l5026_toks = getfield((t5025_lv), 1)
                l5027_rst1 = getfield((t5025_lv), 2)
                t5016_ifr = (PCons(l5013_t, l5026_toks), l5027_rst1)
            end
            t5010_tryr = t5016_ifr
        catch t5028_exn
            if !(t5028_exn isa MLException); rethrow(); end
            t5011_tryd = false
            if !t5011_tryd
                if ((t5028_exn) isa _E22)
                    t5010_tryr = (NIL, t5009_a)
                    t5011_tryd = true
                end
            end
            if !t5011_tryd; rethrow(); end
        end
    return t5010_tryr
end
    t5029_ar = (((t301_g))(ml_fst))(ml_fst)
    t5030_ar = ((t4882_g))(t2794_g)
    t5031_ar = ((t4763_g))(t5030_ar)
    t5032_ar = (((t4750_g))(t5008_cell[]))(t5031_ar)
    t5033_ar = (((t4750_g))(t5032_ar))(t4910_g)
    t5034_ar = (((t4777_g))(t5033_ar))(t5029_ar)
    (((t301_g))(ml_fst))(t5034_ar)
end
# source parser.ml:181:163861
const t5035_g = let
    t5036_cell = MLRef(nothing)
    t5036_cell[] = (t5037_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5037_a
        t5038_ifr = nothing
        if (bn_eq_slash(t5037_a, t949_g))
            t5038_ifr = _C15("1", NIL)
        else
            t5039_ar = bn_mod_num(t5037_a, t950_g)
            t5040_ifr = nothing
            if (bn_eq_slash(t5039_ar, t948_g))
                t5040_ifr = "tybit0"
            else
                t5040_ifr = "tybit1"
            end
            l5041_c = t5040_ifr
            t5042_ar = bn_quo_num(t5037_a, t950_g)
            t5043_c = ((t5036_cell[]))(t5042_ar)
            t5044_c = PCons(t5043_c, NIL)
            t5038_ifr = _C15(l5041_c, t5044_c)
        end
    return t5038_ifr
end
    l5050_mk_prefinty = (t5045_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5045_a
        t5046_ar = bn_is_integer_num(t5045_a)
        t5047_bl = ml_not(t5046_ar)
        t5048_br = true
        if !(t5047_bl)
            t5048_br = bn_lt_slash(t5045_a, t949_g)
        end
        t5049_ifr = nothing
        if (t5048_br)
            t5049_ifr = ml_failwith("mk_prefinty")
        else
            t5049_ifr = ((t5036_cell[]))(t5045_a)
        end
    return t5049_ifr
end
    l5055_btyop = (t5051_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5051_a
        return (t5052_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5052_a
            return (t5053_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5053_a
                return (t5054_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5054_a
    return _C15(t5051_a, PCons(t5053_a, PCons(t5054_a, NIL)))
end
end
end
end
    l5062_mk_apptype = (t5056_a) -> begin
    @nospecialize t5056_a
        t5057_m = nothing
        t5058_md = false
        if !t5058_md
            l5059_s = nothing
            if ((((getfield((t5056_a), 1)) isa PCons) && ((getfield((getfield((t5056_a), 1)), :tail)) isa PNil)) && ((getfield((t5056_a), 2)) isa PNil))
                l5059_s = getfield((getfield((t5056_a), 1)), :head)
                t5057_m = l5059_s
                t5058_md = true
            end
        end
        if !t5058_md
            l5060_tys = nothing
            l5061_c = nothing
            if (((getfield((t5056_a), 2)) isa PCons) && ((getfield((getfield((t5056_a), 2)), :tail)) isa PNil))
                l5060_tys = getfield((t5056_a), 1)
                l5061_c = getfield((getfield((t5056_a), 2)), :head)
                t5057_m = _C15(l5061_c, l5060_tys)
                t5058_md = true
            end
        end
        if !t5058_md
            t5057_m = ml_failwith("Bad type construction")
            t5058_md = true
        end
        if !t5058_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t5057_m
end
    l5084_type_atom = (t5063_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5063_a
        t5064_scrut = t5063_a
        t5065_m = nothing
        t5066_md = false
        if !t5066_md
            l5068_s = nothing
            l5067_rest = nothing
            if (((t5064_scrut) isa PCons) && ((getfield((t5064_scrut), :head)) isa _C24))
                l5068_s = getfield((getfield((t5064_scrut), :head)), :f1)
                l5067_rest = getfield((t5064_scrut), :tail)
                t5069_tryr = nothing
                try
                    t5071_ar = ((t4178_g))(nothing)
                    t5072_ar = t816_g(l5068_s, t5071_ar)
                    t5069_tryr = t4200_g(t5072_ar)
                catch t5073_exn
                    if !(t5073_exn isa MLException); rethrow(); end
                    t5070_tryd = false
                    if !t5070_tryd
                        if ((t5073_exn) isa HolError)
                            t5074_tryr = nothing
                            try
                                t5076_ar = ((t1609_g))(l5068_s)
                                t5074_tryr = ((l5050_mk_prefinty))(t5076_ar)
                            catch t5077_exn
                                if !(t5077_exn isa MLException); rethrow(); end
                                t5075_tryd = false
                                if !t5075_tryd
                                    if ((t5077_exn) isa HolError)
                                        t5078_tryr = nothing
                                        try
                                            t5080_ar = get_type_arity(l5068_s)
                                            t5078_tryr = ml_eq(t5080_ar, 0)
                                        catch t5081_exn
                                            if !(t5081_exn isa MLException); rethrow(); end
                                            t5079_tryd = false
                                            if !t5079_tryd
                                                if ((t5081_exn) isa HolError)
                                                    t5078_tryr = false
                                                    t5079_tryd = true
                                                end
                                            end
                                            if !t5079_tryd; rethrow(); end
                                        end
                                        t5082_ifr = nothing
                                        if (t5078_tryr)
                                            t5082_ifr = _C15(l5068_s, NIL)
                                        else
                                            t5082_ifr = _C14(l5068_s)
                                        end
                                        t5074_tryr = t5082_ifr
                                        t5075_tryd = true
                                    end
                                end
                                if !t5075_tryd; rethrow(); end
                            end
                            t5069_tryr = t5074_tryr
                            t5070_tryd = true
                        end
                    end
                    if !t5070_tryd; rethrow(); end
                end
                t5083_tp = t5069_tryr
                t5065_m = (t5083_tp, l5067_rest)
                t5066_md = true
            end
        end
        if !t5066_md
            t5065_m = ml_raise(_Es23)
            t5066_md = true
        end
        if !t5066_md
            throw(Match_failure("parser.ml", 197, 4))
        end
    return t5065_m
end
    l5096_type_constructor = (t5085_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5085_a
        t5086_scrut = t5085_a
        t5087_m = nothing
        t5088_md = false
        if !t5088_md
            l5090_s = nothing
            l5089_rest = nothing
            if (((t5086_scrut) isa PCons) && ((getfield((t5086_scrut), :head)) isa _C24))
                l5090_s = getfield((getfield((t5086_scrut), :head)), :f1)
                l5089_rest = getfield((t5086_scrut), :tail)
                t5091_tryr = nothing
                try
                    t5093_ar = get_type_arity(l5090_s)
                    t5091_tryr = ml_gt(t5093_ar, 0)
                catch t5094_exn
                    if !(t5094_exn isa MLException); rethrow(); end
                    t5092_tryd = false
                    if !t5092_tryd
                        if ((t5094_exn) isa HolError)
                            t5091_tryr = false
                            t5092_tryd = true
                        end
                    end
                    if !t5092_tryd; rethrow(); end
                end
                t5095_ifr = nothing
                if (t5091_tryr)
                    t5095_ifr = (l5090_s, l5089_rest)
                else
                    t5095_ifr = ml_raise(_Es23)
                end
                t5087_m = t5095_ifr
                t5088_md = true
            end
        end
        if !t5088_md
            t5087_m = ml_raise(_Es23)
            t5088_md = true
        end
        if !t5088_md
            throw(Match_failure("parser.ml", 205, 4))
        end
    return t5087_m
end
    t5097_cell = MLRef(nothing)
    t5098_cell = MLRef(nothing)
    t5099_cell = MLRef(nothing)
    t5100_cell = MLRef(nothing)
    t5101_cell = MLRef(nothing)
    t5102_cell = MLRef(nothing)
    t5103_cell = MLRef(nothing)
    t5097_cell[] = (t5104_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5104_a
        t5105_ar = ((l5055_btyop))("fun")
        t5106_ar = t4892_g(_C25("->"))
    return ((((((t4848_g))(t5098_cell[]))(t5106_ar))(t5105_ar))("proper use of type operator (->)"))(t5104_a)
end
    t5098_cell[] = (t5107_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5107_a
        t5108_ar = ((l5055_btyop))("sum")
        t5109_ar = t4892_g(_C24("+"))
    return ((((((t4848_g))(t5099_cell[]))(t5109_ar))(t5108_ar))("proper use of type operator (+)"))(t5107_a)
end
    t5099_cell[] = (t5110_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5110_a
        t5111_ar = ((l5055_btyop))("prod")
        t5112_ar = t4892_g(_C24("#"))
    return ((((((t4848_g))(t5100_cell[]))(t5112_ar))(t5111_ar))("proper use of type operator (#)"))(t5110_a)
end
    t5100_cell[] = (t5113_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5113_a
        t5114_ar = ((l5055_btyop))("cart")
        t5115_ar = t4892_g(_C24("^"))
    return ((((((t4824_g))(t5101_cell[]))(t5115_ar))(t5114_ar))("proper use of type operator (^)"))(t5113_a)
end
    t5101_cell[] = (t5116_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5116_a
        t5118_ar = (((t4777_g))(l5096_type_constructor))((t5117_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5117_a
    return PCons(t5117_a, NIL)
end)
        t5119_ar = (((t4740_g))(t5118_ar))(t4814_g)
        t5120_ar = (((t4750_g))(t5102_cell[]))(t5119_ar)
    return t4777_g(t5120_ar, l5062_mk_apptype, t5116_a)
end
    t5102_cell[] = (t5121_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5121_a
        t5123_ar = (((t4777_g))(l5084_type_atom))((t5122_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5122_a
    return PCons(t5122_a, NIL)
end)
        t5124_ar = (((t301_g))(ml_snd))(ml_fst)
        t5125_ar = t4892_g(_C25(")"))
        t5126_ar = t4892_g(_C25("("))
        t5127_ar = (((t4750_g))(t5126_ar))(t5103_cell[])
        t5128_ar = (((t4750_g))(t5127_ar))(t5125_ar)
        t5129_ar = (((t4777_g))(t5128_ar))(t5124_ar)
    return t4740_g(t5129_ar, t5123_ar, t5121_a)
end
    t5103_cell[] = (t5130_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5130_a
        t5131_ar = t4892_g(_C24(","))
    return (((((t4799_g))(t5097_cell[]))(t5131_ar))("comma separated list for type constructor"))(t5130_a)
end
    t5097_cell[]
end
# source parser.ml:226:165999
const t5132_initres = let
    t5133_cell = MLRef(nothing)
    t5133_cell[] = (t5134_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5134_a
        return (t5135_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5135_a
            t5136_ifr = nothing
            if (ml_eq(t5134_a, NIL))
                t5136_ifr = ml_raise(_Es23)
            else
                t5137_tryr = nothing
                try
                    t5139_ar = t325_g(t5134_a)
                    t5137_tryr = (((ml_snd))(t5139_ar))(t5135_a)
                catch t5140_exn
                    if !(t5140_exn isa MLException); rethrow(); end
                    t5138_tryd = false
                    if !t5138_tryd
                        if ((t5140_exn) isa _E22)
                            t5141_ar = t332_g(t5134_a)
                            t5137_tryr = (((t5133_cell[]))(t5141_ar))(t5135_a)
                            t5138_tryd = true
                        end
                    end
                    if !t5138_tryd; rethrow(); end
                end
                t5136_ifr = t5137_tryr
            end
    return t5136_ifr
end
end
    l5142_parser_list = ml_ref(NIL)
    t5158_lv = ((t5143_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5143_a
        t5144_c = ml_deref(l5142_parser_list)
        t5145_ar = PCons(t5143_a, t5144_c)
    return ml_assign!(l5142_parser_list, t5145_ar)
end, (t5146_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5146_a
        t5147_tryr = nothing
        try
            t5149_ar = ml_deref(l5142_parser_list)
            t5152_ar = t710_g((t5150_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5150_a
                l5151_key_ = getfield((t5150_a), 1)
    return ml_eq(t5146_a, l5151_key_)
end, t5149_ar)
            t5153_ar = ml_snd(t5152_ar)
            t5147_tryr = ml_assign!(l5142_parser_list, t5153_ar)
        catch t5154_exn
            if !(t5154_exn isa MLException); rethrow(); end
            t5148_tryd = false
            if !t5148_tryd
                if ((t5154_exn) isa HolError)
                    t5147_tryr = nothing
                    t5148_tryd = true
                end
            end
            if !t5148_tryd; rethrow(); end
        end
    return t5147_tryr
end, (t5155_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5155_a
    return ml_deref(l5142_parser_list)
end, (t5156_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5156_a
        t5157_ar = ml_deref(l5142_parser_list)
    return (((t5133_cell[]))(t5157_ar))(t5156_a)
end)
    l5159_install_parser = getfield((t5158_lv), 1)
    l5160_delete_parser = getfield((t5158_lv), 2)
    l5161_installed_parsers = getfield((t5158_lv), 3)
    l5162_try_user_parser = getfield((t5158_lv), 4)
    (l5159_install_parser, l5160_delete_parser, l5161_installed_parsers, l5162_try_user_parser)
end
const t5163_g = getfield(t5132_initres, 1)
const t5164_g = getfield(t5132_initres, 2)
const t5165_g = getfield(t5132_initres, 3)
const t5166_g = getfield(t5132_initres, 4)
# source parser.ml:272:169152
const t5167_g = let
    t5168_cell = MLRef(nothing)
    t5168_cell[] = (t5169_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5169_a
        return (t5170_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5170_a
            t5171_scrut = t5170_a
            t5172_m = nothing
            t5173_md = false
            if !t5173_md
                if ((t5171_scrut) isa PNil)
                    t5172_m = true
                    t5173_md = true
                end
            end
            if !t5173_md
                l5175_h = nothing
                l5174_t = nothing
                if ((t5171_scrut) isa PCons)
                    l5175_h = getfield((t5171_scrut), :head)
                    l5174_t = getfield((t5171_scrut), :tail)
                    t5176_ar = ((t5169_a))(l5175_h)
                    t5177_bl = t592_g(t5176_ar, l5174_t)
                    t5178_br = false
                    if t5177_bl
                        t5178_br = (((t5168_cell[]))(t5169_a))(l5174_t)
                    end
                    t5172_m = t5178_br
                    t5173_md = true
                end
            end
            if !t5173_md
                throw(Match_failure("parser.ml", 274, 4))
            end
    return t5172_m
end
end
    t5179_cell = MLRef(nothing)
    t5179_cell[] = (t5180_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5180_a
        t5181_scrut = t5180_a
        t5182_m = nothing
        t5183_md = false
        if !t5183_md
            l5184_v = nothing
            l5185_pty = nothing
            if ((t5181_scrut) isa _C17)
                l5184_v = getfield((t5181_scrut), :f1)
                l5185_pty = getfield((t5181_scrut), :f2)
                t5186_bl = ml_eq(l5184_v, "")
                t5187_br = false
                if t5186_bl
                    t5187_br = ml_eq(l5185_pty, t4199_g)
                end
                t5188_ifr = nothing
                if (t5187_br)
                    t5188_ifr = NIL
                else
                    t5189_bl = t416_g(get_const_type, l5184_v)
                    t5190_br = true
                    if !(t5189_bl)
                        t5191_bl = t416_g(t1609_g, l5184_v)
                        t5192_br = true
                        if !(t5191_bl)
                            t5193_ar = ml_deref(t2908_g)
                            t5192_br = t620_g((t5194_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5194_a
                                l5195_w = getfield((t5194_a), 1)
    return ml_eq(l5184_v, l5195_w)
end, t5193_ar)
                        end
                        t5190_br = t5192_br
                    end
                    t5196_ifr = nothing
                    if (t5190_br)
                        t5196_ifr = NIL
                    else
                        t5196_ifr = PCons(t5180_a, NIL)
                    end
                    t5188_ifr = t5196_ifr
                end
                t5182_m = t5188_ifr
                t5183_md = true
            end
        end
        if !t5183_md
            if ((t5181_scrut) isa _C18)
                t5182_m = NIL
                t5183_md = true
            end
        end
        if !t5183_md
            l5197_p1 = nothing
            l5198_p2 = nothing
            if ((t5181_scrut) isa _C19)
                l5197_p1 = getfield((t5181_scrut), :f1)
                l5198_p2 = getfield((t5181_scrut), :f2)
                t5199_ar = ((t5179_cell[]))(l5198_p2)
                t5200_ar = ((t5179_cell[]))(l5197_p1)
                t5182_m = t783_g(t5200_ar, t5199_ar)
                t5183_md = true
            end
        end
        if !t5183_md
            l5201_p1 = nothing
            l5202_p2 = nothing
            if ((t5181_scrut) isa _C20)
                l5201_p1 = getfield((t5181_scrut), :f1)
                l5202_p2 = getfield((t5181_scrut), :f2)
                t5203_ar = ((t5179_cell[]))(l5201_p1)
                t5204_ar = ((t5179_cell[]))(l5202_p2)
                t5182_m = t796_g(t5204_ar, t5203_ar)
                t5183_md = true
            end
        end
        if !t5183_md
            l5205_p = nothing
            if ((t5181_scrut) isa _C21)
                l5205_p = getfield((t5181_scrut), :f1)
                t5182_m = ((t5179_cell[]))(l5205_p)
                t5183_md = true
            end
        end
        if !t5183_md
            throw(Match_failure("parser.ml", 278, 4))
        end
    return t5182_m
end
    l5209_pdest_eq = (t5206_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5206_a
        l5207_l = nothing
        l5208_r = nothing
        if (((t5206_a) isa _C19) && (((getfield((t5206_a), :f1)) isa _C19) && (((getfield((getfield((t5206_a), :f1)), :f1)) isa _C17) && (ml_equal((getfield((getfield((getfield((t5206_a), :f1)), :f1)), :f1)), "=")))))
            l5207_l = getfield((getfield((t5206_a), :f1)), :f2)
            l5208_r = getfield((t5206_a), :f2)
        elseif (((t5206_a) isa _C19) && (((getfield((t5206_a), :f1)) isa _C19) && (((getfield((getfield((t5206_a), :f1)), :f1)) isa _C17) && (ml_equal((getfield((getfield((getfield((t5206_a), :f1)), :f1)), :f1)), "<=>")))))
            l5207_l = getfield((getfield((t5206_a), :f1)), :f2)
            l5208_r = getfield((t5206_a), :f2)
        else
            throw(Match_failure("parser.ml", 288, 57))
        end
    return (l5207_l, l5208_r)
end
    l5232_pmk_let = (t5210_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5210_a
        l5211_letbindings = getfield((t5210_a), 1)
        l5212_body = getfield((t5210_a), 2)
        t5213_ar = (((t339_g))(l5209_pdest_eq))(l5211_letbindings)
        t5214_lv = t855_g(t5213_ar)
        l5215_vars = getfield((t5214_lv), 1)
        l5216_tms = getfield((t5214_lv), 2)
        t5222_ar = (((t5168_cell[]))((t5217_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5217_a
            return (t5218_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5218_a
                t5219_ar = ((t5179_cell[]))(t5218_a)
                t5220_ar = ((t5179_cell[]))(t5217_a)
                t5221_ar = t790_g(t5220_ar, t5219_ar)
    return ml_eq(t5221_ar, NIL)
end
end))(l5215_vars)
        t5223_ar = ml_not(t5222_ar)
        t5224_d = t1007_g(t5223_ar, "duplicate names on left of let-binding: latest is used")
        l5225_lend = _C19(_C17("LET_END", t4199_g), l5212_body)
        l5228_abs = t450_g((t5226_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5226_a
            return (t5227_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5227_a
    return _C20(t5226_a, t5227_a)
end
end, l5215_vars, l5225_lend)
        l5229_labs = _C19(_C17("LET", t4199_g), l5228_abs)
    return t463_g((t5230_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5230_a
            return (t5231_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5231_a
    return _C19(t5231_a, t5230_a)
end
end, l5216_tms, l5229_labs)
end
    l5238_pmk_vbinder = (t5233_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5233_a
        l5234_n = getfield((t5233_a), 1)
        l5235_v = getfield((t5233_a), 2)
        l5236_bod = getfield((t5233_a), 3)
        t5237_ifr = nothing
        if (ml_eq(l5234_n, "\\"))
            t5237_ifr = _C20(l5235_v, l5236_bod)
        else
            t5237_ifr = _C19(_C17(l5234_n, t4199_g), _C20(l5235_v, l5236_bod))
        end
    return t5237_ifr
end
    l5245_pmk_binder = (t5239_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5239_a
        l5240_n = getfield((t5239_a), 1)
        l5241_vs = getfield((t5239_a), 2)
        l5242_bod = getfield((t5239_a), 3)
    return t450_g((t5243_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5243_a
            return (t5244_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5244_a
    return ((l5238_pmk_vbinder))((l5240_n, t5243_a, t5244_a))
end
end, l5241_vs, l5242_bod)
end
    l5249_pmk_set_enum = (t5246_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5246_a
    return t450_g((t5247_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5247_a
            return (t5248_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5248_a
    return _C19(_C19(_C17("INSERT", t4199_g), t5247_a), t5248_a)
end
end, t5246_a, _C17("EMPTY", t4199_g))
end
    l5253_pgenvar = (t5250_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5250_a
        t5251_ar = ml_string_of_int(t5250_a)
        t5252_c = ml_string_concat("GEN%PVAR%", t5251_ar)
    return _C17(t5252_c, t4199_g)
end
    l5257_pmk_exists = (t5254_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5254_a
        l5255_v = getfield((t5254_a), 1)
        l5256_ptm = getfield((t5254_a), 2)
    return _C19(_C17("?", t4199_g), _C20(l5255_v, l5256_ptm))
end
    l5261_pmk_list = (t5258_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5258_a
    return t450_g((t5259_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5259_a
            return (t5260_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5260_a
    return _C19(_C19(_C17("CONS", t4199_g), t5259_a), t5260_a)
end
end, t5258_a, _C17("NIL", t4199_g))
end
    l5262_tt = _C17("T", t4199_g)
    l5263_ff = _C17("F", t4199_g)
    l5266_pmk_bool = (t5264_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5264_a
        t5265_ifr = nothing
        if (t5264_a)
            t5265_ifr = l5262_tt
        else
            t5265_ifr = l5263_ff
        end
    return t5265_ifr
end
    l5277_pmk_char = (t5267_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5267_a
        t5268_ar = t584_g(0, 7)
        l5274_lis = (((t339_g))((t5269_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5269_a
            t5270_ar = ml_ilsl(1, t5269_a)
            t5271_ar = ml_idiv(t5267_a, t5270_ar)
            t5272_ar = ml_imod(t5271_ar, 2)
            t5273_ar = ml_eq(t5272_ar, 1)
    return ((l5266_pmk_bool))(t5273_ar)
end))(t5268_ar)
    return t450_g((t5275_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5275_a
            return (t5276_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5276_a
    return _C19(t5276_a, t5275_a)
end
end, l5274_lis, _C17("ASCII", t4199_g))
end
    l5286_pmk_string = (t5278_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5278_a
        t5279_ar = ml_string_length(t5278_a)
        t5280_ar = ml_isub(t5279_ar, 1)
        t5281_ar = t584_g(0, t5280_ar)
        l5284_ns = (((t339_g))((t5282_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5282_a
            t5283_ar = ml_string_get_char(t5278_a, t5282_a)
    return ml_char_code(t5283_ar)
end))(t5281_ar)
        t5285_ar = (((t339_g))(l5277_pmk_char))(l5284_ns)
    return ((l5261_pmk_list))(t5285_ar)
end
    l5296_pmk_setcompr = (t5287_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5287_a
        return (t5288_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5288_a
            l5289_fabs = getfield((t5288_a), 1)
            l5290_bvs = getfield((t5288_a), 2)
            l5291_babs = getfield((t5288_a), 3)
            t5292_ar = ml_imul(3, t5287_a)
            l5293_v = ((l5253_pgenvar))(t5292_ar)
            t5294_ar = ((t268_g))(l5257_pmk_exists)
            l5295_bod = t450_g(t5294_ar, l5290_bvs, _C19(_C19(_C19(_C17("SETSPEC", t4199_g), l5293_v), l5291_babs), l5289_fabs))
    return _C19(_C17("GSPEC", t4199_g), _C20(l5293_v, l5295_bod))
end
end
    l5308_pmk_setabs = (t5297_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5297_a
        return (t5298_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5298_a
            l5299_fabs = getfield((t5298_a), 1)
            l5300_babs = getfield((t5298_a), 2)
            l5301_fvs = ((t5179_cell[]))(l5299_fabs)
            l5302_bvs = ((t5179_cell[]))(l5300_babs)
            t5303_ar = ((t632_g))(l5301_fvs)
            t5304_bl = ml_le(t5303_ar, 1)
            t5305_br = true
            if !(t5304_bl)
                t5305_br = ml_eq(l5302_bvs, NIL)
            end
            t5306_ifr = nothing
            if (t5305_br)
                t5306_ifr = l5301_fvs
            else
                t5306_ifr = t790_g(l5301_fvs, l5302_bvs)
            end
            l5307_evs = t5306_ifr
    return (((l5296_pmk_setcompr))(t5297_a))((l5299_fabs, l5307_evs, l5300_babs))
end
end
    t5309_cell = MLRef(nothing)
    t5309_cell[] = (t5310_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5310_a
        return (t5311_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5311_a
            return (t5312_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5312_a
                t5313_scrut = t5310_a
                t5314_m = nothing
                t5315_md = false
                if !t5315_md
                    l5316_s = nothing
                    l5317_p = nothing
                    l5318_at = nothing
                    if ((t5313_scrut) isa PCons)
                        l5316_s = getfield((getfield((t5313_scrut), :head)), 1)
                        l5317_p = getfield((getfield((getfield((t5313_scrut), :head)), 2)), 1)
                        l5318_at = getfield((getfield((getfield((t5313_scrut), :head)), 2)), 2)
                        t5322_lv = t653_g((t5319_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5319_a
                            l5320_s_ = getfield((t5319_a), 1)
                            l5321_pat_ = getfield((t5319_a), 2)
    return ml_eq(l5321_pat_, (l5317_p, l5318_at))
end, t5310_a)
                        l5323_topins = getfield((t5322_lv), 1)
                        l5324_rest = getfield((t5322_lv), 2)
                        t5331_ar = (((t339_g))((t5329_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5329_a
                            l5330_s = getfield((t5329_a), 1)
    return t4892_g(_C24(l5330_s))
end))(l5323_topins)
                        t5332_ar = t476_g(t4740_g, t5331_ar)
                        t5333_ar = (((t5309_cell[]))(l5324_rest))(t5311_a)
                        t5334_ifr = nothing
                        if (ml_eq(l5318_at, "right"))
                            t5334_ifr = t4848_g
                        else
                            t5334_ifr = t4824_g
                        end
                        t5335_fn = t5334_ifr
                        t5314_m = ((((((t5335_fn))(t5333_ar))(t5332_ar))((t5325_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5325_a
                            l5326_op = nothing
                            if ((t5325_a) isa _C24)
                                l5326_op = getfield((t5325_a), :f1)
                            else
                                throw(Match_failure("parser.ml", 349, 26))
                            end
                            return (t5327_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5327_a
                                return (t5328_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5328_a
    return _C19(_C19(_C17(l5326_op, t4199_g), t5327_a), t5328_a)
end
end
end))("term after binary operator"))(t5312_a)
                        t5315_md = true
                    end
                end
                if !t5315_md
                    t5314_m = ((t5311_a))(t5312_a)
                    t5315_md = true
                end
                if !t5315_md
                    throw(Match_failure("parser.ml", 343, 4))
                end
    return t5314_m
end
end
end
    l5338_pmk_geq = (t5336_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5336_a
        return (t5337_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5337_a
    return _C19(_C19(_C17("GEQ", t4199_g), t5336_a), t5337_a)
end
end
    l5364_pmk_pattern = (t5339_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5339_a
        return (t5340_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5340_a
            l5341_pat = getfield((getfield((t5340_a), 1)), 1)
            l5342_guards = getfield((getfield((t5340_a), 1)), 2)
            l5343_res = getfield((t5340_a), 2)
            t5344_ar = ml_imul(3, t5339_a)
            t5345_ar = ml_iadd(t5344_ar, 1)
            l5346_x = ((l5253_pgenvar))(t5345_ar)
            t5347_ar = ml_imul(3, t5339_a)
            t5348_ar = ml_iadd(t5347_ar, 2)
            l5349_y = ((l5253_pgenvar))(t5348_ar)
            l5350_vs = ((t5179_cell[]))(l5341_pat)
            t5351_ifr = nothing
            if (ml_eq(l5342_guards, NIL))
                t5352_c = (((l5338_pmk_geq))(l5343_res))(l5349_y)
                t5353_c = (((l5338_pmk_geq))(l5341_pat))(l5346_x)
                t5354_c = _C19(_C17("_UNGUARDED_PATTERN", t4199_g), t5353_c)
                t5351_ifr = _C19(t5354_c, t5352_c)
            else
                t5355_c = (((l5338_pmk_geq))(l5343_res))(l5349_y)
                t5356_c = t325_g(l5342_guards)
                t5357_c = (((l5338_pmk_geq))(l5341_pat))(l5346_x)
                t5358_c = _C19(_C17("_GUARDED_PATTERN", t4199_g), t5357_c)
                t5359_c = _C19(t5358_c, t5356_c)
                t5351_ifr = _C19(t5359_c, t5355_c)
            end
            l5360_bod = t5351_ifr
            t5361_ar = ((t268_g))(l5257_pmk_exists)
            t5362_c = t450_g(t5361_ar, l5350_vs, l5360_bod)
            t5363_c = _C20(l5349_y, t5362_c)
    return _C20(l5346_x, t5363_c)
end
end
    l5365_pretype = t5035_g
    l5384_string = (t5366_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5366_a
        t5367_scrut = t5366_a
        t5368_m = nothing
        t5369_md = false
        if !t5369_md
            l5371_s = nothing
            l5370_rst = nothing
            if (((t5367_scrut) isa PCons) && ((getfield((t5367_scrut), :head)) isa _C24))
                l5371_s = getfield((getfield((t5367_scrut), :head)), :f1)
                l5370_rst = getfield((t5367_scrut), :tail)
                t5372_ar = ml_string_length(l5371_s)
                t5373_bl = ml_ge(t5372_ar, 2)
                t5374_br = false
                if t5373_bl
                    t5375_ar = ml_string_sub(l5371_s, 0, 1)
                    t5376_bl = ml_eq(t5375_ar, "\"")
                    t5377_br = false
                    if t5376_bl
                        t5378_ar = ml_string_length(l5371_s)
                        t5379_ar = ml_isub(t5378_ar, 1)
                        t5380_ar = ml_string_sub(l5371_s, t5379_ar, 1)
                        t5377_br = ml_eq(t5380_ar, "\"")
                    end
                    t5374_br = t5377_br
                end
                if (t5374_br)
                    t5381_ar = ml_string_length(l5371_s)
                    t5382_ar = ml_isub(t5381_ar, 2)
                    t5383_tp = ml_string_sub(l5371_s, 1, t5382_ar)
                    t5368_m = (t5383_tp, l5370_rst)
                    t5369_md = true
                end
            end
        end
        if !t5369_md
            t5368_m = ml_raise(_Es23)
            t5369_md = true
        end
        if !t5369_md
            throw(Match_failure("parser.ml", 368, 4))
        end
    return t5368_m
end
    l5386_singleton1 = (t5385_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5385_a
    return PCons(t5385_a, NIL)
end
    l5391_lmk_ite = (t5387_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5387_a
        l5388_b = getfield((getfield((getfield((getfield((getfield((t5387_a), 1)), 1)), 1)), 1)), 2)
        l5389_l = getfield((getfield((getfield((t5387_a), 1)), 1)), 2)
        l5390_r = getfield((t5387_a), 2)
    return _C19(_C19(_C19(_C17("COND", t4199_g), l5388_b), l5389_l), l5390_r)
end
    l5398_lmk_typed = (t5392_a) -> begin
    @nospecialize t5392_a
        t5393_m = nothing
        t5394_md = false
        if !t5394_md
            l5395_p = nothing
            if ((getfield((t5392_a), 2)) isa PNil)
                l5395_p = getfield((t5392_a), 1)
                t5393_m = l5395_p
                t5394_md = true
            end
        end
        if !t5394_md
            l5396_p = nothing
            l5397_ty = nothing
            if (((getfield((t5392_a), 2)) isa PCons) && ((getfield((getfield((t5392_a), 2)), :tail)) isa PNil))
                l5396_p = getfield((t5392_a), 1)
                l5397_ty = getfield((getfield((t5392_a), 2)), :head)
                t5393_m = _C21(l5396_p, l5397_ty)
                t5394_md = true
            end
        end
        if !t5394_md
            t5393_m = t266_g(nothing)
            t5394_md = true
        end
        if !t5394_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t5393_m
end
    l5402_lmk_let = (t5399_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5399_a
        l5400_bnds = getfield((getfield((getfield((t5399_a), 1)), 1)), 2)
        l5401_ptm = getfield((t5399_a), 2)
    return ((l5232_pmk_let))((l5400_bnds, l5401_ptm))
end
    l5408_lmk_binder = (t5403_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5403_a
        l5404_s = getfield((getfield((getfield((getfield((t5403_a), 1)), 1)), 1)), 1)
        l5405_h = getfield((getfield((getfield((getfield((t5403_a), 1)), 1)), 1)), 2)
        l5406_t = getfield((getfield((getfield((t5403_a), 1)), 1)), 2)
        l5407_p = getfield((t5403_a), 2)
    return ((l5245_pmk_binder))((l5404_s, PCons(l5405_h, l5406_t), l5407_p))
end
    l5411_lmk_setenum = (t5409_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5409_a
        l5410_l = getfield((t5409_a), 1)
    return ((l5249_pmk_set_enum))(l5410_l)
end
    l5416_lmk_setabs = (t5412_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5412_a
        return (t5413_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5413_a
            l5414_l = getfield((getfield((getfield((t5413_a), 1)), 1)), 1)
            l5415_r = getfield((getfield((t5413_a), 1)), 2)
    return (((l5308_pmk_setabs))(t5412_a))((l5414_l, l5415_r))
end
end
    l5424_lmk_setcompr = (t5417_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5417_a
        return (t5418_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5418_a
            l5419_f = getfield((getfield((getfield((getfield((getfield((t5418_a), 1)), 1)), 1)), 1)), 1)
            l5420_vs = getfield((getfield((getfield((getfield((t5418_a), 1)), 1)), 1)), 2)
            l5421_b = getfield((getfield((t5418_a), 1)), 2)
            t5422_tp = ((t5179_cell[]))(l5420_vs)
            t5423_ar = (l5419_f, t5422_tp, l5421_b)
    return (((l5296_pmk_setcompr))(t5417_a))(t5423_ar)
end
end
    l5443_lmk_decimal = (t5425_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5425_a
        l5426_l0 = getfield((getfield((t5425_a), 1)), 2)
        l5427_ropt = getfield((t5425_a), 2)
        t5428_ifr = nothing
        if (ml_eq(l5427_ropt, NIL))
            t5428_ifr = (l5426_l0, "1")
        else
            l5429_r0 = t325_g(l5427_ropt)
            l5430_n_l = ((t1609_g))(l5426_l0)
            l5431_n_r = ((t1609_g))(l5429_r0)
            t5432_ar = ml_string_length(l5429_r0)
            t5433_ar = bn_num_of_int(t5432_ar)
            t5434_ar = bn_num_of_int(10)
            l5435_n_d = bn_power_num(t5434_ar, t5433_ar)
            t5436_ar = bn_mul_slash(l5430_n_l, l5435_n_d)
            l5437_n_n = bn_add_slash(t5436_ar, l5431_n_r)
            t5438_tp = bn_string_of_num(l5435_n_d)
            t5439_tp = bn_string_of_num(l5437_n_n)
            t5428_ifr = (t5439_tp, t5438_tp)
        end
        t5440_lv = t5428_ifr
        l5441_l = getfield((t5440_lv), 1)
        l5442_r = getfield((t5440_lv), 2)
    return _C19(_C19(_C17("DECIMAL", t4199_g), _C17(l5441_l, t4199_g)), _C17(l5442_r, t4199_g))
end
    l5446_lmk_univ = (t5444_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5444_a
        l5445_pty = getfield((getfield((t5444_a), 1)), 2)
    return _C21(_C17("UNIV", t4199_g), _C15("fun", PCons(l5445_pty, PCons(_C15("bool", NIL), NIL))))
end
    l5452_any_identifier = (t5447_a) -> begin
    @nospecialize t5447_a
        t5448_m = nothing
        t5449_md = false
        if !t5449_md
            l5451_s = nothing
            l5450_rest = nothing
            if (((t5447_a) isa PCons) && ((getfield((t5447_a), :head)) isa _C24))
                l5451_s = getfield((getfield((t5447_a), :head)), :f1)
                l5450_rest = getfield((t5447_a), :tail)
                t5448_m = (l5451_s, l5450_rest)
                t5449_md = true
            end
        end
        if !t5449_md
            t5448_m = ml_raise(_Es23)
            t5449_md = true
        end
        if !t5449_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t5448_m
end
    l5463_identifier = (t5453_a) -> begin
    @nospecialize t5453_a
        t5454_m = nothing
        t5455_md = false
        if !t5455_md
            l5457_s = nothing
            l5456_rest = nothing
            if (((t5453_a) isa PCons) && ((getfield((t5453_a), :head)) isa _C24))
                l5457_s = getfield((getfield((t5453_a), :head)), :f1)
                l5456_rest = getfield((t5453_a), :tail)
                t5458_bl = t416_g(t2906_g, l5457_s)
                t5459_br = true
                if !(t5458_bl)
                    t5460_bl = ((t2859_g))(l5457_s)
                    t5461_br = true
                    if !(t5460_bl)
                        t5461_br = ((t2839_g))(l5457_s)
                    end
                    t5459_br = t5461_br
                end
                t5462_ifr = nothing
                if (t5459_br)
                    t5462_ifr = ml_raise(_Es23)
                else
                    t5462_ifr = (l5457_s, l5456_rest)
                end
                t5454_m = t5462_ifr
                t5455_md = true
            end
        end
        if !t5455_md
            t5454_m = ml_raise(_Es23)
            t5455_md = true
        end
        if !t5455_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t5454_m
end
    l5470_binder = (t5464_a) -> begin
    @nospecialize t5464_a
        t5465_m = nothing
        t5466_md = false
        if !t5466_md
            l5468_s = nothing
            l5467_rest = nothing
            if (((t5464_a) isa PCons) && ((getfield((t5464_a), :head)) isa _C24))
                l5468_s = getfield((getfield((t5464_a), :head)), :f1)
                l5467_rest = getfield((t5464_a), :tail)
                t5469_ifr = nothing
                if (((t2839_g))(l5468_s))
                    t5469_ifr = (l5468_s, l5467_rest)
                else
                    t5469_ifr = ml_raise(_Es23)
                end
                t5465_m = t5469_ifr
                t5466_md = true
            end
        end
        if !t5466_md
            t5465_m = ml_raise(_Es23)
            t5466_md = true
        end
        if !t5466_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t5465_m
end
    l5477_pre_fix = (t5471_a) -> begin
    @nospecialize t5471_a
        t5472_m = nothing
        t5473_md = false
        if !t5473_md
            l5475_s = nothing
            l5474_rest = nothing
            if (((t5471_a) isa PCons) && ((getfield((t5471_a), :head)) isa _C24))
                l5475_s = getfield((getfield((t5471_a), :head)), :f1)
                l5474_rest = getfield((t5471_a), :tail)
                t5476_ifr = nothing
                if (((t2859_g))(l5475_s))
                    t5476_ifr = (l5475_s, l5474_rest)
                else
                    t5476_ifr = ml_raise(_Es23)
                end
                t5472_m = t5476_ifr
                t5473_md = true
            end
        end
        if !t5473_md
            t5472_m = ml_raise(_Es23)
            t5473_md = true
        end
        if !t5473_md
            throw(Match_failure("_none_", 1, -1))
        end
    return t5472_m
end
    t5478_cell = MLRef(nothing)
    t5479_cell = MLRef(nothing)
    t5480_cell = MLRef(nothing)
    t5481_cell = MLRef(nothing)
    t5482_cell = MLRef(nothing)
    t5483_cell = MLRef(nothing)
    t5484_cell = MLRef(nothing)
    t5485_cell = MLRef(nothing)
    t5486_cell = MLRef(nothing)
    t5487_cell = MLRef(nothing)
    t5478_cell[] = (t5488_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5488_a
        t5489_ar = ((t2907_g))(nothing)
    return ((((t5309_cell[]))(t5489_ar))(t5480_cell[]))(t5488_a)
end
    t5479_cell[] = (t5490_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5490_a
        t5491_ar = ((t2907_g))(nothing)
        l5494_infs = t640_g((t5492_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5492_a
            l5493_s = getfield((t5492_a), 1)
    return ml_neq(l5493_s, ",")
end, t5491_ar)
    return ((((t5309_cell[]))(l5494_infs))(t5480_cell[]))(t5490_a)
end
    t5480_cell[] = (t5495_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5495_a
        t5496_ar = t4892_g(_C25(":"))
        t5497_ar = (((t4750_g))(t5496_ar))(l5365_pretype)
        t5498_ar = (((t4777_g))(t5497_ar))(ml_snd)
        t5499_ar = ((t4871_g))(t5498_ar)
        t5500_ar = (((t4750_g))(t5481_cell[]))(t5499_ar)
    return t4777_g(t5500_ar, l5398_lmk_typed, t5495_a)
end
    t5481_cell[] = (t5501_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5501_a
        t5508_ar = ((t4763_g))(t5482_cell[])
        t5509_ar = (((t4750_g))(t5482_cell[]))(t5508_ar)
        t5510_ar = (((t4777_g))(t5509_ar))((t5502_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5502_a
            l5503_h = getfield((t5502_a), 1)
            l5504_t = getfield((t5502_a), 2)
            t5505_ar = ((t374_g))(l5504_t)
    return t450_g((t5506_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5506_a
                return (t5507_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5507_a
    return _C19(t5507_a, t5506_a)
end
end, t5505_ar, l5503_h)
end)
        t5514_ar = (((t4750_g))(l5477_pre_fix))(t5481_cell[])
        t5515_ar = (((t4777_g))(t5514_ar))((t5511_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5511_a
            l5512_x = getfield((t5511_a), 1)
            l5513_y = getfield((t5511_a), 2)
    return _C19(_C17(l5512_x, t4199_g), l5513_y)
end)
    return t4740_g(t5515_ar, t5510_ar, t5501_a)
end
    t5482_cell[] = (t5516_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5516_a
        t5517_ar = t4892_g(_C25("."))
        t5518_ar = ((t4763_g))(t5483_cell[])
        t5519_ar = (((t4750_g))(l5470_binder))(t5483_cell[])
        t5520_ar = (((t4750_g))(t5519_ar))(t5518_ar)
        t5521_ar = (((t4750_g))(t5520_ar))(t5517_ar)
        t5522_ar = (((t4750_g))(t5521_ar))(t5478_cell[])
        t5523_ar = (((t4777_g))(t5522_ar))(l5408_lmk_binder)
        t5524_ar = t4892_g(_C25("in"))
        t5525_ar = ((t284_g))(ml_curried(ml_append_list, 2))
        t5526_ar = t4892_g(_C25("and"))
        t5527_ar = (((t4777_g))(t5478_cell[]))(l5386_singleton1)
        t5528_ar = t4824_g(t5527_ar, t5526_ar, t5525_ar, "binding")
        t5529_ar = t4892_g(_C25("let"))
        t5530_ar = (((t4750_g))(t5529_ar))(t5528_ar)
        t5531_ar = (((t4750_g))(t5530_ar))(t5524_ar)
        t5532_ar = (((t4750_g))(t5531_ar))(t5478_cell[])
        t5533_ar = (((t4777_g))(t5532_ar))(l5402_lmk_let)
        t5534_ar = (((t4740_g))(t5533_ar))(t5523_ar)
    return t4740_g(t5534_ar, t5484_cell[], t5516_a)
end
    t5483_cell[] = (t5535_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5535_a
        t5536_ar = t4892_g(_C25(":"))
        t5537_ar = (((t4750_g))(t5536_ar))(l5365_pretype)
        t5538_ar = (((t4777_g))(t5537_ar))(ml_snd)
        t5539_ar = ((t4871_g))(t5538_ar)
        t5540_ar = (((t4750_g))(t5484_cell[]))(t5539_ar)
    return t4777_g(t5540_ar, l5398_lmk_typed, t5535_a)
end
    t5484_cell[] = (t5541_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5541_a
        t5543_ar = (((t4777_g))(l5463_identifier))((t5542_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5542_a
    return _C17(t5542_a, t4199_g)
end)
        t5545_ar = t4892_g(_C24("#"))
        t5546_ar = (((t4777_g))(t5545_ar))((t5544_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5544_a
    return ml_failwith("malformed numerical # identifier")
end)
        t5547_ar = t4892_g(_C25("."))
        t5548_ar = (((t4750_g))(t5547_ar))(l5463_identifier)
        t5549_ar = (((t4777_g))(t5548_ar))(ml_snd)
        t5550_ar = ((t4871_g))(t5549_ar)
        t5551_ar = t4892_g(_C24("#"))
        t5552_ar = (((t4750_g))(t5551_ar))(l5463_identifier)
        t5553_ar = (((t4750_g))(t5552_ar))(t5550_ar)
        t5554_ar = (((t4777_g))(t5553_ar))(l5443_lmk_decimal)
        t5556_ar = t4892_g(_C25("function"))
        t5557_ar = (((t4777_g))(t5556_ar))((t5555_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5555_a
    return ml_failwith("malformed function and pattern clauses")
end)
        t5560_ar = t4892_g(_C25("function"))
        t5561_ar = (((t4750_g))(t5560_ar))(t5487_cell[])
        t5562_ar = (((t4777_g))(t5561_ar))((t5558_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5558_a
            l5559_c = getfield((t5558_a), 2)
    return _C19(_C17("_FUNCTION", t4199_g), l5559_c)
end)
        t5564_ar = t4892_g(_C25("match"))
        t5565_ar = (((t4777_g))(t5564_ar))((t5563_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5563_a
    return ml_failwith("malformed match-with statement")
end)
        t5569_ar = t4892_g(_C25("with"))
        t5570_ar = t4892_g(_C25("match"))
        t5571_ar = (((t4750_g))(t5570_ar))(t5478_cell[])
        t5572_ar = (((t4750_g))(t5571_ar))(t5569_ar)
        t5573_ar = (((t4750_g))(t5572_ar))(t5487_cell[])
        t5574_ar = (((t4777_g))(t5573_ar))((t5566_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5566_a
            l5567_e = getfield((getfield((getfield((t5566_a), 1)), 1)), 2)
            l5568_c = getfield((t5566_a), 2)
    return _C19(_C19(_C17("_MATCH", t4199_g), l5567_e), l5568_c)
end)
        t5576_ar = t4892_g(_C25("{"))
        t5577_ar = (((t4777_g))(t5576_ar))((t5575_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5575_a
    return ml_failwith("malformed set {}")
end)
        t5580_ar = t4892_g(_C25("}"))
        t5581_ar = t4892_g(_C25("|"))
        t5582_ar = t4892_g(_C25("|"))
        t5583_ar = (((t4750_g))(t5478_cell[]))(t5582_ar)
        t5584_ar = (((t4750_g))(t5583_ar))(t5478_cell[])
        t5585_ar = (((t4750_g))(t5584_ar))(t5581_ar)
        t5586_ar = (((t4750_g))(t5585_ar))(t5478_cell[])
        t5587_ar = (((t4750_g))(t5586_ar))(t5580_ar)
        t5588_ar = (((t4777_g))(t5587_ar))((t5578_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5578_a
            t5579_ar = ((t632_g))(t5541_a)
    return (((l5424_lmk_setcompr))(t5579_ar))(t5578_a)
end)
        t5591_ar = t4892_g(_C25("}"))
        t5592_ar = t4892_g(_C25("|"))
        t5593_ar = (((t4750_g))(t5478_cell[]))(t5592_ar)
        t5594_ar = (((t4750_g))(t5593_ar))(t5478_cell[])
        t5595_ar = (((t4750_g))(t5594_ar))(t5591_ar)
        t5596_ar = (((t4777_g))(t5595_ar))((t5589_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5589_a
            t5590_ar = ((t632_g))(t5541_a)
    return (((l5416_lmk_setabs))(t5590_ar))(t5589_a)
end)
        t5597_ar = t4892_g(_C25("}"))
        t5598_ar = t4892_g(_C24(","))
        t5599_ar = t4816_g(t5479_cell[], t5598_ar, "comma separated list of terms")
        t5600_ar = (((t4750_g))(t5599_ar))(t5597_ar)
        t5601_ar = (((t4777_g))(t5600_ar))(l5411_lmk_setenum)
        t5602_ar = (((t4740_g))(t5601_ar))(t5596_ar)
        t5603_ar = (((t4740_g))(t5602_ar))(t5588_ar)
        t5604_ar = t4892_g(_C25("{"))
        t5605_ar = (((t4750_g))(t5604_ar))(t5603_ar)
        t5606_ar = (((t4777_g))(t5605_ar))(ml_snd)
        t5608_ar = t4892_g(_C25(";"))
        t5609_ar = t4816_g(t5478_cell[], t5608_ar, "semicolon separated list of terms")
        t5610_ar = t4892_g(_C25("["))
        t5611_ar = (((t4750_g))(t5610_ar))(t5609_ar)
        t5612_ar = (((t4777_g))(t5611_ar))((t5607_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5607_a
    return ml_failwith("closing square bracket of list expected")
end)
        t5613_ar = (((t301_g))(l5261_pmk_list))(ml_snd)
        t5614_ar = (((t301_g))(t5613_ar))(ml_fst)
        t5615_ar = t4892_g(_C25("]"))
        t5616_ar = t4892_g(_C25(";"))
        t5617_ar = t4816_g(t5478_cell[], t5616_ar, "semicolon separated list of terms")
        t5618_ar = t4892_g(_C25("["))
        t5619_ar = (((t4750_g))(t5618_ar))(t5617_ar)
        t5620_ar = (((t4750_g))(t5619_ar))(t5615_ar)
        t5621_ar = (((t4777_g))(t5620_ar))(t5614_ar)
        t5623_ar = t4892_g(_C25("if"))
        t5624_ar = (((t4777_g))(t5623_ar))((t5622_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5622_a
    return ml_failwith("malformed if-then-else")
end)
        t5626_ar = t4892_g(_C25("if"))
        t5627_ar = (((t4750_g))(t5626_ar))(t5478_cell[])
        t5628_ar = (((t4777_g))(t5627_ar))((t5625_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5625_a
    return ml_failwith("missing 'then' reserved word in if-then-else statement")
end)
        t5630_ar = t4892_g(_C25("then"))
        t5631_ar = t4892_g(_C25("if"))
        t5632_ar = (((t4750_g))(t5631_ar))(t5478_cell[])
        t5633_ar = (((t4750_g))(t5632_ar))(t5630_ar)
        t5634_ar = (((t4777_g))(t5633_ar))((t5629_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5629_a
    return ml_failwith("malformed then clause in if-then-else statement")
end)
        t5636_ar = t4892_g(_C25("then"))
        t5637_ar = t4892_g(_C25("if"))
        t5638_ar = (((t4750_g))(t5637_ar))(t5478_cell[])
        t5639_ar = (((t4750_g))(t5638_ar))(t5636_ar)
        t5640_ar = (((t4750_g))(t5639_ar))(t5478_cell[])
        t5641_ar = (((t4777_g))(t5640_ar))((t5635_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5635_a
    return ml_failwith("missing else following then clause")
end)
        t5643_ar = t4892_g(_C25("else"))
        t5644_ar = t4892_g(_C25("then"))
        t5645_ar = t4892_g(_C25("if"))
        t5646_ar = (((t4750_g))(t5645_ar))(t5478_cell[])
        t5647_ar = (((t4750_g))(t5646_ar))(t5644_ar)
        t5648_ar = (((t4750_g))(t5647_ar))(t5478_cell[])
        t5649_ar = (((t4750_g))(t5648_ar))(t5643_ar)
        t5650_ar = (((t4777_g))(t5649_ar))((t5642_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5642_a
    return ml_failwith("malformed else clause")
end)
        t5651_ar = t4892_g(_C25("else"))
        t5652_ar = t4892_g(_C25("then"))
        t5653_ar = t4892_g(_C25("if"))
        t5654_ar = (((t4750_g))(t5653_ar))(t5478_cell[])
        t5655_ar = (((t4750_g))(t5654_ar))(t5652_ar)
        t5656_ar = (((t4750_g))(t5655_ar))(t5478_cell[])
        t5657_ar = (((t4750_g))(t5656_ar))(t5651_ar)
        t5658_ar = (((t4750_g))(t5657_ar))(t5478_cell[])
        t5659_ar = (((t4777_g))(t5658_ar))(l5391_lmk_ite)
        t5660_ar = (((t301_g))(ml_snd))(ml_fst)
        t5661_ar = t4892_g(_C25(")"))
        t5662_ar = t4892_g(_C25("("))
        t5663_ar = (((t4750_g))(t5662_ar))(t5478_cell[])
        t5664_ar = (((t4750_g))(t5663_ar))(t5661_ar)
        t5665_ar = (((t4777_g))(t5664_ar))(t5660_ar)
        t5666_ar = (((t301_g))(ml_snd))(ml_fst)
        t5667_ar = t4892_g(_C25(")"))
        t5669_ar = (((t4777_g))(l5452_any_identifier))((t5668_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5668_a
    return _C17(t5668_a, t4199_g)
end)
        t5670_ar = t4892_g(_C25("("))
        t5671_ar = (((t4750_g))(t5670_ar))(t5669_ar)
        t5672_ar = (((t4750_g))(t5671_ar))(t5667_ar)
        t5673_ar = (((t4777_g))(t5672_ar))(t5666_ar)
        t5674_ar = (((t4777_g))(l5384_string))(l5286_pmk_string)
        t5676_ar = t4892_g(_C25(":"))
        t5677_ar = t4892_g(_C25("("))
        t5678_ar = (((t4750_g))(t5677_ar))(t5676_ar)
        t5679_ar = (((t4777_g))(t5678_ar))((t5675_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5675_a
    return ml_failwith("type in universe construction expected")
end)
        t5681_ar = t4892_g(_C25(":"))
        t5682_ar = t4892_g(_C25("("))
        t5683_ar = (((t4750_g))(t5682_ar))(t5681_ar)
        t5684_ar = (((t4750_g))(t5683_ar))(l5365_pretype)
        t5685_ar = (((t4777_g))(t5684_ar))((t5680_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5680_a
    return ml_failwith("closing right parenthesis on universe expected")
end)
        t5686_ar = t4892_g(_C25(")"))
        t5687_ar = t4892_g(_C25(":"))
        t5688_ar = t4892_g(_C25("("))
        t5689_ar = (((t4750_g))(t5688_ar))(t5687_ar)
        t5690_ar = (((t4750_g))(t5689_ar))(l5365_pretype)
        t5691_ar = (((t4750_g))(t5690_ar))(t5686_ar)
        t5692_ar = (((t4777_g))(t5691_ar))(l5446_lmk_univ)
        t5693_ar = (((t4740_g))(t5166_g))(t5692_ar)
        t5694_ar = (((t4740_g))(t5693_ar))(t5685_ar)
        t5695_ar = (((t4740_g))(t5694_ar))(t5679_ar)
        t5696_ar = (((t4740_g))(t5695_ar))(t5674_ar)
        t5697_ar = (((t4740_g))(t5696_ar))(t5673_ar)
        t5698_ar = (((t4740_g))(t5697_ar))(t5665_ar)
        t5699_ar = (((t4740_g))(t5698_ar))(t5659_ar)
        t5700_ar = (((t4740_g))(t5699_ar))(t5650_ar)
        t5701_ar = (((t4740_g))(t5700_ar))(t5641_ar)
        t5702_ar = (((t4740_g))(t5701_ar))(t5634_ar)
        t5703_ar = (((t4740_g))(t5702_ar))(t5628_ar)
        t5704_ar = (((t4740_g))(t5703_ar))(t5624_ar)
        t5705_ar = (((t4740_g))(t5704_ar))(t5621_ar)
        t5706_ar = (((t4740_g))(t5705_ar))(t5612_ar)
        t5707_ar = (((t4740_g))(t5706_ar))(t5606_ar)
        t5708_ar = (((t4740_g))(t5707_ar))(t5577_ar)
        t5709_ar = (((t4740_g))(t5708_ar))(t5574_ar)
        t5710_ar = (((t4740_g))(t5709_ar))(t5565_ar)
        t5711_ar = (((t4740_g))(t5710_ar))(t5562_ar)
        t5712_ar = (((t4740_g))(t5711_ar))(t5557_ar)
        t5713_ar = (((t4740_g))(t5712_ar))(t5554_ar)
        t5714_ar = (((t4740_g))(t5713_ar))(t5546_ar)
    return t4740_g(t5714_ar, t5543_ar, t5541_a)
end
    t5485_cell[] = (t5715_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5715_a
        t5716_ar = t4892_g(_C25("when"))
        t5717_ar = (((t4750_g))(t5716_ar))(t5478_cell[])
        t5718_ar = (((t4777_g))(t5717_ar))(ml_snd)
        t5719_ar = ((t4871_g))(t5718_ar)
    return t4750_g(t5478_cell[], t5719_ar, t5715_a)
end
    t5486_cell[] = (t5720_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5720_a
        t5723_ar = t4892_g(_C25("->"))
        t5724_ar = (((t4750_g))(t5723_ar))(t5478_cell[])
        t5725_ar = (((t4777_g))(t5724_ar))(ml_snd)
        t5726_ar = (((t4750_g))(t5485_cell[]))(t5725_ar)
    return t4777_g(t5726_ar, (t5721_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5721_a
            t5722_ar = ((t632_g))(t5720_a)
    return (((l5364_pmk_pattern))(t5722_ar))(t5721_a)
end, t5720_a)
end
    t5487_cell[] = (t5727_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5727_a
        t5730_ar = ((t476_g))((t5728_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5728_a
            return (t5729_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5729_a
    return _C19(_C19(_C17("_SEQPATTERN", t4199_g), t5728_a), t5729_a)
end
end)
        t5731_ar = t4892_g(_C25("|"))
        t5732_ar = t4799_g(t5486_cell[], t5731_ar, "pattern-match clause")
        t5733_ar = t4892_g(_C25("|"))
        t5734_ar = ((t4871_g))(t5733_ar)
        t5735_ar = (((t4750_g))(t5734_ar))(t5732_ar)
        t5736_ar = (((t4777_g))(t5735_ar))(ml_snd)
    return t4777_g(t5736_ar, t5730_ar, t5727_a)
end
    l5742_is_pvar = (t5737_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5737_a
        t5738_ar = ml_string_length(t5737_a)
        t5739_bl = ml_gt(t5738_ar, 9)
        t5740_br = false
        if t5739_bl
            t5741_ar = ml_string_sub(t5737_a, 0, 9)
            t5740_br = ml_eq(t5741_ar, "GEN%PVAR%")
        end
    return t5740_br
end
    t5743_cell = MLRef(nothing)
    t5743_cell[] = (t5744_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5744_a
        return (t5745_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5745_a
            return (t5746_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5746_a
                t5747_scrut = t5746_a
                t5748_m = nothing
                t5749_md = false
                if !t5749_md
                    l5750_s = nothing
                    l5751_ty = nothing
                    if ((t5747_scrut) isa _C17)
                        l5750_s = getfield((t5747_scrut), :f1)
                        l5751_ty = getfield((t5747_scrut), :f2)
                        t5752_ifr = nothing
                        if (ml_eq(t5744_a, NIL))
                            t5752_ifr = t5746_a
                        else
                            t5753_tryr = nothing
                            try
                                t5755_c = t816_g(l5750_s, t5744_a)
                                t5753_tryr = _C17(t5755_c, l5751_ty)
                            catch t5756_exn
                                if !(t5756_exn isa MLException); rethrow(); end
                                t5754_tryd = false
                                if !t5754_tryd
                                    if ((t5756_exn) isa HolError)
                                        t5753_tryr = t5746_a
                                        t5754_tryd = true
                                    end
                                end
                                if !t5754_tryd; rethrow(); end
                            end
                            t5752_ifr = t5753_tryr
                        end
                        t5748_m = t5752_ifr
                        t5749_md = true
                    end
                end
                if !t5749_md
                    if ((t5747_scrut) isa _C18)
                        t5748_m = t5746_a
                        t5749_md = true
                    end
                end
                if !t5749_md
                    l5757_l = nothing
                    l5758_r = nothing
                    if ((t5747_scrut) isa _C19)
                        l5757_l = getfield((t5747_scrut), :f1)
                        l5758_r = getfield((t5747_scrut), :f2)
                        l5759_l_ = ((((t5743_cell[]))(t5744_a))(t5745_a))(l5757_l)
                        l5760_r_ = ((((t5743_cell[]))(t5744_a))(t5745_a))(l5758_r)
                        t5761_bl = ml_phys_eq(l5759_l_, l5757_l)
                        t5762_br = false
                        if t5761_bl
                            t5762_br = ml_phys_eq(l5760_r_, l5758_r)
                        end
                        t5763_ifr = nothing
                        if (t5762_br)
                            t5763_ifr = t5746_a
                        else
                            t5763_ifr = _C19(l5759_l_, l5760_r_)
                        end
                        t5748_m = t5763_ifr
                        t5749_md = true
                    end
                end
                if !t5749_md
                    l5764_s = nothing
                    l5765_ty = nothing
                    l5766_bod = nothing
                    if (((t5747_scrut) isa _C20) && ((getfield((t5747_scrut), :f1)) isa _C17))
                        l5764_s = getfield((getfield((t5747_scrut), :f1)), :f1)
                        l5765_ty = getfield((getfield((t5747_scrut), :f1)), :f2)
                        l5766_bod = getfield((t5747_scrut), :f2)
                        if (((l5742_is_pvar))(l5764_s))
                            t5767_ar = ml_string_of_int(t5745_a)
                            l5768_s_ = ml_string_concat("GEN%PVAR%", t5767_ar)
                            t5769_ar = ml_iadd(t5745_a, 1)
                            t5770_c = ((((t5743_cell[]))(PCons((l5764_s, l5768_s_), t5744_a)))(t5769_ar))(l5766_bod)
                            t5748_m = _C20(_C17(l5768_s_, l5765_ty), t5770_c)
                            t5749_md = true
                        end
                    end
                end
                if !t5749_md
                    l5771_v = nothing
                    l5772_bod = nothing
                    if ((t5747_scrut) isa _C20)
                        l5771_v = getfield((t5747_scrut), :f1)
                        l5772_bod = getfield((t5747_scrut), :f2)
                        l5773_v_ = ((((t5743_cell[]))(t5744_a))(t5745_a))(l5771_v)
                        l5774_bod_ = ((((t5743_cell[]))(t5744_a))(t5745_a))(l5772_bod)
                        t5775_bl = ml_phys_eq(l5773_v_, l5771_v)
                        t5776_br = false
                        if t5775_bl
                            t5776_br = ml_phys_eq(l5774_bod_, l5772_bod)
                        end
                        t5777_ifr = nothing
                        if (t5776_br)
                            t5777_ifr = t5746_a
                        else
                            t5777_ifr = _C20(l5773_v_, l5774_bod_)
                        end
                        t5748_m = t5777_ifr
                        t5749_md = true
                    end
                end
                if !t5749_md
                    l5778_p = nothing
                    l5779_ty = nothing
                    if ((t5747_scrut) isa _C21)
                        l5778_p = getfield((t5747_scrut), :f1)
                        l5779_ty = getfield((t5747_scrut), :f2)
                        l5780_p_ = ((((t5743_cell[]))(t5744_a))(t5745_a))(l5778_p)
                        t5781_ifr = nothing
                        if (ml_phys_eq(l5780_p_, l5778_p))
                            t5781_ifr = t5746_a
                        else
                            t5781_ifr = _C21(l5780_p_, l5779_ty)
                        end
                        t5748_m = t5781_ifr
                        t5749_md = true
                    end
                end
                if !t5749_md
                    throw(Match_failure("parser.ml", 532, 6))
                end
    return t5748_m
end
end
end
    l5782_canonicalize = (((t5743_cell[]))(NIL))(0)
    (t5783_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t5783_a
        t5784_scrut = t5783_a
        t5785_m = nothing
        t5786_md = false
        if !t5786_md
            l5787_s = nothing
            if (((t5784_scrut) isa PCons) && (((getfield((t5784_scrut), :head)) isa _C24) && ((getfield((t5784_scrut), :tail)) isa PNil)))
                l5787_s = getfield((getfield((t5784_scrut), :head)), :f1)
                t5788_ar = ml_string_length(l5787_s)
                t5789_bl = ml_ge(t5788_ar, 2)
                t5790_br = false
                if t5789_bl
                    t5791_ar = ml_string_sub(l5787_s, 0, 1)
                    t5792_bl = ml_eq(t5791_ar, "\"")
                    t5793_br = false
                    if t5792_bl
                        t5794_ar = ml_string_length(l5787_s)
                        t5795_ar = ml_isub(t5794_ar, 1)
                        t5796_ar = ml_string_sub(l5787_s, t5795_ar, 1)
                        t5793_br = ml_eq(t5796_ar, "\"")
                    end
                    t5790_br = t5793_br
                end
                t5797_ar = t5790_br
                if (ml_not(t5797_ar))
                    t5785_m = (_C17(l5787_s, t4199_g), NIL)
                    t5786_md = true
                end
            end
        end
        if !t5786_md
            t5798_lv = ((t5478_cell[]))(t5783_a)
            l5799_ptm = getfield((t5798_lv), 1)
            l5800_rst = getfield((t5798_lv), 2)
            t5801_tp = ((l5782_canonicalize))(l5799_ptm)
            t5785_m = (t5801_tp, l5800_rst)
            t5786_md = true
        end
        if !t5786_md
            throw(Match_failure("parser.ml", 547, 4))
        end
    return t5785_m
end
end
# source parser.ml:559:181906
function t5802_g(t5803_a)
    Base.Experimental.@force_compile
    @nospecialize t5803_a
    t5804_ar = (((t301_g))(t5035_g))(t4916_g)
    t5805_lv = t301_g(t5804_ar, t926_g, t5803_a)
    l5806_pty = getfield((t5805_lv), 1)
    l5807_l = getfield((t5805_lv), 2)
    t5808_ifr = nothing
    if (ml_eq(l5807_l, NIL))
        t5808_ifr = ((t4735_g))(l5806_pty)
    else
        t5808_ifr = ml_failwith("Unparsed input following type")
    end
    return t5808_ifr
end
# source parser.ml:564:182064
function t5809_g(t5810_a)
    Base.Experimental.@force_compile
    @nospecialize t5810_a
    t5811_ar = (((t301_g))(t5167_g))(t4916_g)
    t5812_lv = t301_g(t5811_ar, t926_g, t5810_a)
    l5813_ptm = getfield((t5812_lv), 1)
    l5814_l = getfield((t5812_lv), 2)
    t5815_ifr = nothing
    if (ml_eq(l5814_l, NIL))
        t5816_ar = ((t4737_g))(NIL)
        t5815_ifr = t301_g(t4736_g, t5816_ar, l5813_ptm)
    else
        t5815_ifr = ml_failwith("Unparsed input following term")
    end
    return t5815_ifr
end
# source parser.ml:570:182265
