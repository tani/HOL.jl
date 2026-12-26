# Generated from HOL Light source `printer.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source printer.ml:18:98582
const t2715_initres = let
    l2718_charcode = (t2716_a) -> begin
    @nospecialize t2716_a
        t2717_ar = ml_string_get_char(t2716_a, 0)
    return ml_char_code(t2717_ar)
end
    l2719_spaces = " \t\n\r"
    l2720_separators = ",;"
    l2721_brackets = "()[]{}"
    l2722_symbs = "\\!@#\$%^&*-+|<=>/?~.:"
    l2723_alphas = "'abcdefghijklmnopqrstuvwxyz_ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    l2724_nums = "0123456789"
    t2725_ar = ml_string_concat(l2723_alphas, l2724_nums)
    t2726_ar = ml_string_concat(l2722_symbs, t2725_ar)
    t2727_ar = ml_string_concat(l2721_brackets, t2726_ar)
    t2728_ar = ml_string_concat(l2720_separators, t2727_ar)
    l2729_allchars = ml_string_concat(l2719_spaces, t2728_ar)
    t2730_ar = t926_g(l2729_allchars)
    t2731_ar = (((t301_g))(ml_curried(ml_max, 2)))(l2718_charcode)
    l2732_csetsize = t450_g(t2731_ar, t2730_ar, 256)
    l2733_ctable = ml_array_make(l2732_csetsize, 0)
    t2734_ar = t926_g(l2719_spaces)
    t2737_disc = t878_g((t2735_a) -> begin
    @nospecialize t2735_a
        t2736_ar = ((l2718_charcode))(t2735_a)
    return ml_array_set!(l2733_ctable, t2736_ar, 1)
end, t2734_ar)
    t2738_ar = t926_g(l2720_separators)
    t2741_disc = t878_g((t2739_a) -> begin
    @nospecialize t2739_a
        t2740_ar = ((l2718_charcode))(t2739_a)
    return ml_array_set!(l2733_ctable, t2740_ar, 2)
end, t2738_ar)
    t2742_ar = t926_g(l2721_brackets)
    t2745_disc = t878_g((t2743_a) -> begin
    @nospecialize t2743_a
        t2744_ar = ((l2718_charcode))(t2743_a)
    return ml_array_set!(l2733_ctable, t2744_ar, 4)
end, t2742_ar)
    t2746_ar = t926_g(l2722_symbs)
    t2749_disc = t878_g((t2747_a) -> begin
    @nospecialize t2747_a
        t2748_ar = ((l2718_charcode))(t2747_a)
    return ml_array_set!(l2733_ctable, t2748_ar, 8)
end, t2746_ar)
    t2750_ar = t926_g(l2723_alphas)
    t2753_disc = t878_g((t2751_a) -> begin
    @nospecialize t2751_a
        t2752_ar = ((l2718_charcode))(t2751_a)
    return ml_array_set!(l2733_ctable, t2752_ar, 16)
end, t2750_ar)
    t2754_ar = t926_g(l2724_nums)
    t2757_disc = t878_g((t2755_a) -> begin
    @nospecialize t2755_a
        t2756_ar = ((l2718_charcode))(t2755_a)
    return ml_array_set!(l2733_ctable, t2756_ar, 32)
end, t2754_ar)
    l2761_isspace = (t2758_a) -> begin
    @nospecialize t2758_a
        t2759_ar = ((l2718_charcode))(t2758_a)
        t2760_ar = ml_array_get(l2733_ctable, t2759_ar)
    return ml_eq(t2760_ar, 1)
end
    l2765_issep = (t2762_a) -> begin
    @nospecialize t2762_a
        t2763_ar = ((l2718_charcode))(t2762_a)
        t2764_ar = ml_array_get(l2733_ctable, t2763_ar)
    return ml_eq(t2764_ar, 2)
end
    l2769_isbra = (t2766_a) -> begin
    @nospecialize t2766_a
        t2767_ar = ((l2718_charcode))(t2766_a)
        t2768_ar = ml_array_get(l2733_ctable, t2767_ar)
    return ml_eq(t2768_ar, 4)
end
    l2773_issymb = (t2770_a) -> begin
    @nospecialize t2770_a
        t2771_ar = ((l2718_charcode))(t2770_a)
        t2772_ar = ml_array_get(l2733_ctable, t2771_ar)
    return ml_eq(t2772_ar, 8)
end
    l2777_isalpha = (t2774_a) -> begin
    @nospecialize t2774_a
        t2775_ar = ((l2718_charcode))(t2774_a)
        t2776_ar = ml_array_get(l2733_ctable, t2775_ar)
    return ml_eq(t2776_ar, 16)
end
    l2781_isnum = (t2778_a) -> begin
    @nospecialize t2778_a
        t2779_ar = ((l2718_charcode))(t2778_a)
        t2780_ar = ml_array_get(l2733_ctable, t2779_ar)
    return ml_eq(t2780_ar, 32)
end
    l2785_isalnum = (t2782_a) -> begin
    @nospecialize t2782_a
        t2783_ar = ((l2718_charcode))(t2782_a)
        t2784_ar = ml_array_get(l2733_ctable, t2783_ar)
    return ml_ge(t2784_ar, 16)
end
    t2786_lv = (l2761_isspace, l2765_issep, l2769_isbra, l2773_issymb, l2777_isalpha, l2781_isnum, l2785_isalnum)
    l2787_isspace = getfield((t2786_lv), 1)
    l2788_issep = getfield((t2786_lv), 2)
    l2789_isbra = getfield((t2786_lv), 3)
    l2790_issymb = getfield((t2786_lv), 4)
    l2791_isalpha = getfield((t2786_lv), 5)
    l2792_isnum = getfield((t2786_lv), 6)
    l2793_isalnum = getfield((t2786_lv), 7)
    (l2787_isspace, l2788_issep, l2789_isbra, l2790_issymb, l2791_isalpha, l2792_isnum, l2793_isalnum)
end
const t2794_g = getfield(t2715_initres, 1)
const t2795_g = getfield(t2715_initres, 2)
const t2796_g = getfield(t2715_initres, 3)
const t2797_g = getfield(t2715_initres, 4)
const t2798_g = getfield(t2715_initres, 5)
const t2799_g = getfield(t2715_initres, 6)
const t2800_g = getfield(t2715_initres, 7)
# source printer.ml:48:100163
const t2801_initres = let
    l2802_reswords = ml_ref(PCons("(", PCons(")", PCons("[", PCons("]", PCons("{", PCons("}", PCons(":", PCons(";", PCons(".", PCons("|", PCons("let", PCons("in", PCons("and", PCons("if", PCons("then", PCons("else", PCons("match", PCons("with", PCons("function", PCons("->", PCons("when", NIL))))))))))))))))))))))
    t2812_lv = ((t2803_a) -> begin
    @nospecialize t2803_a
        t2804_ar = ml_deref(l2802_reswords)
        t2805_ar = t783_g(t2804_ar, t2803_a)
    return ml_assign!(l2802_reswords, t2805_ar)
end, (t2806_a) -> begin
    @nospecialize t2806_a
        t2807_ar = ml_deref(l2802_reswords)
        t2808_ar = t796_g(t2807_ar, t2806_a)
    return ml_assign!(l2802_reswords, t2808_ar)
end, (t2809_a) -> begin
    @nospecialize t2809_a
        t2810_ar = ml_deref(l2802_reswords)
    return t764_g(t2809_a, t2810_ar)
end, (t2811_a) -> begin
    @nospecialize t2811_a
    return ml_deref(l2802_reswords)
end)
    l2813_reserve_words = getfield((t2812_lv), 1)
    l2814_unreserve_words = getfield((t2812_lv), 2)
    l2815_is_reserved_word = getfield((t2812_lv), 3)
    l2816_reserved_words = getfield((t2812_lv), 4)
    (l2813_reserve_words, l2814_unreserve_words, l2815_is_reserved_word, l2816_reserved_words)
end
const t2817_g = getfield(t2801_initres, 1)
const t2818_g = getfield(t2801_initres, 2)
const t2819_g = getfield(t2801_initres, 3)
const t2820_g = getfield(t2801_initres, 4)
# source printer.ml:71:101588
const t2821_initres = let
    l2822_binder_list = ml_ref(NIL)
    t2832_lv = ((t2823_a) -> begin
    @nospecialize t2823_a
        t2824_ar = ml_deref(l2822_binder_list)
        t2825_ar = t796_g(t2824_ar, PCons(t2823_a, NIL))
    return ml_assign!(l2822_binder_list, t2825_ar)
end, (t2826_a) -> begin
    @nospecialize t2826_a
        t2827_ar = ml_deref(l2822_binder_list)
        t2828_ar = t783_g(t2827_ar, PCons(t2826_a, NIL))
    return ml_assign!(l2822_binder_list, t2828_ar)
end, (t2829_a) -> begin
    @nospecialize t2829_a
        t2830_ar = ml_deref(l2822_binder_list)
    return t764_g(t2829_a, t2830_ar)
end, (t2831_a) -> begin
    @nospecialize t2831_a
    return ml_deref(l2822_binder_list)
end)
    l2833_unparse_as_binder = getfield((t2832_lv), 1)
    l2834_parse_as_binder = getfield((t2832_lv), 2)
    l2835_parses_as_binder = getfield((t2832_lv), 3)
    l2836_binders = getfield((t2832_lv), 4)
    (l2833_unparse_as_binder, l2834_parse_as_binder, l2835_parses_as_binder, l2836_binders)
end
const t2837_g = getfield(t2821_initres, 1)
const t2838_g = getfield(t2821_initres, 2)
const t2839_g = getfield(t2821_initres, 3)
const t2840_g = getfield(t2821_initres, 4)
# source printer.ml:78:101876
const t2841_initres = let
    l2842_prefix_list = ml_ref(NIL)
    t2852_lv = ((t2843_a) -> begin
    @nospecialize t2843_a
        t2844_ar = ml_deref(l2842_prefix_list)
        t2845_ar = t796_g(t2844_ar, PCons(t2843_a, NIL))
    return ml_assign!(l2842_prefix_list, t2845_ar)
end, (t2846_a) -> begin
    @nospecialize t2846_a
        t2847_ar = ml_deref(l2842_prefix_list)
        t2848_ar = t783_g(t2847_ar, PCons(t2846_a, NIL))
    return ml_assign!(l2842_prefix_list, t2848_ar)
end, (t2849_a) -> begin
    @nospecialize t2849_a
        t2850_ar = ml_deref(l2842_prefix_list)
    return t764_g(t2849_a, t2850_ar)
end, (t2851_a) -> begin
    @nospecialize t2851_a
    return ml_deref(l2842_prefix_list)
end)
    l2853_unparse_as_prefix = getfield((t2852_lv), 1)
    l2854_parse_as_prefix = getfield((t2852_lv), 2)
    l2855_is_prefix = getfield((t2852_lv), 3)
    l2856_prefixes = getfield((t2852_lv), 4)
    (l2853_unparse_as_prefix, l2854_parse_as_prefix, l2855_is_prefix, l2856_prefixes)
end
const t2857_g = getfield(t2841_initres, 1)
const t2858_g = getfield(t2841_initres, 2)
const t2859_g = getfield(t2841_initres, 3)
const t2860_g = getfield(t2841_initres, 4)
# source printer.ml:85:102158
const t2861_initres = let
    l2880_cmp = (t2862_a) -> begin
    @nospecialize t2862_a
        l2863_s = getfield((t2862_a), 1)
        l2864_x = getfield((getfield((t2862_a), 2)), 1)
        l2865_a = getfield((getfield((t2862_a), 2)), 2)
        return (t2866_a) -> begin
    @nospecialize t2866_a
            l2867_t = getfield((t2866_a), 1)
            l2868_y = getfield((getfield((t2866_a), 2)), 1)
            l2869_b = getfield((getfield((t2866_a), 2)), 2)
            t2870_bl = ml_lt(l2864_x, l2868_y)
            t2871_br = true
            if !(t2870_bl)
                t2872_bl = ml_eq(l2864_x, l2868_y)
                t2873_br = false
                if t2872_bl
                    t2873_br = ml_gt(l2865_a, l2869_b)
                end
                t2874_bl = t2873_br
                t2875_br = true
                if !(t2874_bl)
                    t2876_bl = ml_eq(l2864_x, l2868_y)
                    t2877_br = false
                    if t2876_bl
                        t2878_bl = ml_eq(l2865_a, l2869_b)
                        t2879_br = false
                        if t2878_bl
                            t2879_br = ml_lt(l2863_s, l2867_t)
                        end
                        t2877_br = t2879_br
                    end
                    t2875_br = t2877_br
                end
                t2871_br = t2875_br
            end
    return t2871_br
end
end
    l2881_infix_list = ml_ref(NIL)
    t2899_lv = ((t2882_a) -> begin
    @nospecialize t2882_a
        t2883_ar = ml_deref(l2881_infix_list)
        t2884_ar = ((ml_curried(ml_neq, 2)))(t2882_a)
        t2885_ar = (((t301_g))(t2884_ar))(ml_fst)
        t2886_ar = t640_g(t2885_ar, t2883_ar)
    return ml_assign!(l2881_infix_list, t2886_ar)
end, (t2887_a) -> begin
    @nospecialize t2887_a
        l2888_n = getfield((t2887_a), 1)
        l2889_d = getfield((t2887_a), 2)
        t2890_ar = ml_deref(l2881_infix_list)
        t2891_ar = ((ml_curried(ml_neq, 2)))(l2888_n)
        t2892_ar = (((t301_g))(t2891_ar))(ml_fst)
        t2893_c = t640_g(t2892_ar, t2890_ar)
        t2894_ar = PCons((l2888_n, l2889_d), t2893_c)
        t2895_ar = t889_g(l2880_cmp, t2894_ar)
    return ml_assign!(l2881_infix_list, t2895_ar)
end, (t2896_a) -> begin
    @nospecialize t2896_a
        t2897_ar = ml_deref(l2881_infix_list)
    return t816_g(t2896_a, t2897_ar)
end, (t2898_a) -> begin
    @nospecialize t2898_a
    return ml_deref(l2881_infix_list)
end)
    l2900_unparse_as_infix = getfield((t2899_lv), 1)
    l2901_parse_as_infix = getfield((t2899_lv), 2)
    l2902_get_infix_status = getfield((t2899_lv), 3)
    l2903_infixes = getfield((t2899_lv), 4)
    (l2900_unparse_as_infix, l2901_parse_as_infix, l2902_get_infix_status, l2903_infixes)
end
const t2904_g = getfield(t2861_initres, 1)
const t2905_g = getfield(t2861_initres, 2)
const t2906_g = getfield(t2861_initres, 3)
const t2907_g = getfield(t2861_initres, 4)
# source printer.ml:99:102852
const t2908_g = let
    ml_ref(NIL)
end
# source printer.ml:101:102921
const t2909_g = let
    ml_ref(NIL)
end
# source printer.ml:107:103230
# source printer.ml:109:103248
const t2910_evalres = let
    t2911_d = ml_format_set_max_boxes(100)
    nothing
end
# source printer.ml:115:103510
const t2912_g = let
    ml_ref(true)
end
# source printer.ml:121:103795
const t2913_g = let
    ml_ref(PCons(",", PCons("..", PCons("\$", NIL))))
end
# source printer.ml:127:104082
const t2914_g = let
    ml_ref(PCons("==>", NIL))
end
# source printer.ml:133:104361
const t2915_g = let
    ml_ref(false)
end
# source printer.ml:139:104654
const t2916_g = let
    ml_ref(true)
end
# source printer.ml:145:104934
const t2917_g = let
    ml_ref(true)
end
# source printer.ml:154:105447
const t2918_g = let
    ml_ref(1)
end
# source printer.ml:160:105727
function t2919_g(t2920_a)
    @nospecialize t2920_a
    t2921_scrut = t2920_a
    t2922_m = nothing
    t2923_md = false
    if !t2923_md
        l2924_x = nothing
        l2925_ty = nothing
        l2924_x = nothing
        l2925_ty = nothing
        if ((t2921_scrut) isa Variable)
            l2924_x = getfield((t2921_scrut), :name)
            l2925_ty = getfield((t2921_scrut), :ty)
            t2922_m = l2924_x
            t2923_md = true
        elseif ((t2921_scrut) isa Constant)
            l2924_x = getfield((t2921_scrut), :name)
            l2925_ty = getfield((t2921_scrut), :ty)
            t2922_m = l2924_x
            t2923_md = true
        end
    end
    if !t2923_md
        t2922_m = ""
        t2923_md = true
    end
    if !t2923_md
        throw(Match_failure("printer.ml", 161, 2))
    end
    return t2922_m
end
# source printer.ml:171:106103
const t2926_g = let
    ml_ref(Some("32"))
end
# source printer.ml:173:106223
const t2927_g = let
    ml_ref(Some("34"))
end
# source printer.ml:175:106312
const t2928_g = let
    ml_ref(Some("35"))
end
# source printer.ml:177:106402
const t2929_g = let
    ml_ref(nothing)
end
# source printer.ml:179:106472
const t2930_g = let
    ml_ref(nothing)
end
# source printer.ml:181:106540
const t2931_g = let
    ml_ref(Some("36"))
end
# source printer.ml:183:106639
const t2932_g = let
    ml_ref(Some("34"))
end
# source printer.ml:185:106744
const t2933_g = let
    ml_ref(Some("31"))
end
# source printer.ml:187:106820
function t2934_g(t2935_a, t2936_a, t2937_a)
    @nospecialize t2935_a
    @nospecialize t2936_a
    @nospecialize t2937_a
    t2938_scrut = t2935_a
    t2939_m = nothing
    t2940_md = false
    if !t2940_md
        l2941_thecode = nothing
        if ((t2938_scrut) isa Some)
            l2941_thecode = getfield((t2938_scrut), :value)
            t2942_ar = ml_string_concat(l2941_thecode, "m")
            l2943_ansicmd = ml_string_concat(ml_string_from_bytes(UInt8[27, 91]), t2942_ar)
            l2944_endcmd = ml_string_from_bytes(UInt8[27, 91, 48, 109])
            t2945_disc = ml_format_pp_print_as(t2936_a, 0, l2943_ansicmd)
            t2946_disc = ml_format_pp_print_string(t2936_a, t2937_a)
            t2939_m = ml_format_pp_print_as(t2936_a, 0, l2944_endcmd)
            t2940_md = true
        end
    end
    if !t2940_md
        if ((t2938_scrut) === nothing)
            t2939_m = ml_format_pp_print_string(t2936_a, t2937_a)
            t2940_md = true
        end
    end
    if !t2940_md
        throw(Match_failure("printer.ml", 188, 2))
    end
    return t2939_m
end
function t2934_g(t2947_a)
    @nospecialize t2947_a
    return (t2948_a) -> begin
    @nospecialize t2948_a
        return (t2949_a) -> begin
    @nospecialize t2949_a
        return t2934_g(t2947_a, t2948_a, t2949_a)
end
end
end
# source printer.ml:199:107325
const t2950_initres = let
    t2971_lv = ((t2951_a) -> begin
    @nospecialize t2951_a
        return (t2952_a) -> begin
    @nospecialize t2952_a
            t2953_ar = ml_deref(t2926_g)
    return t2934_g(t2953_ar, t2951_a, t2952_a)
end
end, (t2954_a) -> begin
    @nospecialize t2954_a
        return (t2955_a) -> begin
    @nospecialize t2955_a
            t2956_ar = ml_deref(t2927_g)
    return t2934_g(t2956_ar, t2954_a, t2955_a)
end
end, (t2957_a) -> begin
    @nospecialize t2957_a
        return (t2958_a) -> begin
    @nospecialize t2958_a
            t2959_ar = ml_deref(t2928_g)
    return t2934_g(t2959_ar, t2957_a, t2958_a)
end
end, (t2960_a) -> begin
    @nospecialize t2960_a
        return (t2961_a) -> begin
    @nospecialize t2961_a
            t2962_ar = ml_deref(t2929_g)
    return t2934_g(t2962_ar, t2960_a, t2961_a)
end
end, (t2963_a) -> begin
    @nospecialize t2963_a
        return (t2964_a) -> begin
    @nospecialize t2964_a
            t2965_ar = ml_deref(t2930_g)
    return t2934_g(t2965_ar, t2963_a, t2964_a)
end
end, (t2966_a) -> begin
    @nospecialize t2966_a
        return (t2967_a) -> begin
    @nospecialize t2967_a
            t2968_ar = ml_string_get_char(t2967_a, 0)
            t2969_ifr = nothing
            if (ml_eq(t2968_ar, UInt8(63)))
                t2969_ifr = ml_deref(t2933_g)
            else
                t2969_ifr = ml_deref(t2932_g)
            end
            t2970_ar = t2969_ifr
    return t2934_g(t2970_ar, t2966_a, t2967_a)
end
end)
    l2972_pp_print_colored_const = getfield((t2971_lv), 1)
    l2973_pp_print_colored_resword = getfield((t2971_lv), 2)
    l2974_pp_print_colored_binder = getfield((t2971_lv), 3)
    l2975_pp_print_colored_infix = getfield((t2971_lv), 4)
    l2976_pp_print_colored_prefix = getfield((t2971_lv), 5)
    l2977_pp_print_colored_tyvar = getfield((t2971_lv), 6)
    (l2972_pp_print_colored_const, l2973_pp_print_colored_resword, l2974_pp_print_colored_binder, l2975_pp_print_colored_infix, l2976_pp_print_colored_prefix, l2977_pp_print_colored_tyvar)
end
const t2978_g = getfield(t2950_initres, 1)
const t2979_g = getfield(t2950_initres, 2)
const t2980_g = getfield(t2950_initres, 3)
const t2981_g = getfield(t2950_initres, 4)
const t2982_g = getfield(t2950_initres, 5)
const t2983_g = getfield(t2950_initres, 6)
# source printer.ml:214:108249
const t2984_initres = let
    l2995_soc = (t2985_a) -> begin
    @nospecialize t2985_a
        return (t2986_a) -> begin
    @nospecialize t2986_a
            return (t2987_a) -> begin
    @nospecialize t2987_a
                t2988_ifr = nothing
                if (ml_eq(t2987_a, NIL))
                    t2988_ifr = ""
                else
                    l2992_s = t476_g((t2989_a) -> begin
    @nospecialize t2989_a
                        return (t2990_a) -> begin
    @nospecialize t2990_a
                            t2991_ar = ml_string_concat(t2985_a, t2990_a)
    return ml_string_concat(t2989_a, t2991_ar)
end
end, t2987_a)
                    t2993_ifr = nothing
                    if (t2986_a)
                        t2994_ar = ml_string_concat(l2992_s, ")")
                        t2993_ifr = ml_string_concat("(", t2994_ar)
                    else
                        t2993_ifr = l2992_s
                    end
                    t2988_ifr = t2993_ifr
                end
    return t2988_ifr
end
end
end
    t2996_cell = MLRef(nothing)
    t2996_cell[] = (t2997_a) -> begin
    @nospecialize t2997_a
        return (t2998_a) -> begin
    @nospecialize t2998_a
            t2999_tryr = nothing
            try
                t2999_tryr = dest_vartype(t2998_a)
            catch t3001_exn
                if !(t3001_exn isa MLException); rethrow(); end
                t3000_tryd = false
                if !t3000_tryd
                    if ((t3001_exn) isa HolError)
                        t3002_tryr = nothing
                        try
                            t3004_ar = t2364_g(t2998_a)
                            t3002_tryr = bn_string_of_num(t3004_ar)
                        catch t3005_exn
                            if !(t3005_exn isa MLException); rethrow(); end
                            t3003_tryd = false
                            if !t3003_tryd
                                if ((t3005_exn) isa HolError)
                                    t3006_scrut = dest_type(t2998_a)
                                    t3007_m = nothing
                                    t3008_md = false
                                    if !t3008_md
                                        l3009_con = nothing
                                        if ((getfield((t3006_scrut), 2)) isa PNil)
                                            l3009_con = getfield((t3006_scrut), 1)
                                            t3007_m = l3009_con
                                            t3008_md = true
                                        end
                                    end
                                    if !t3008_md
                                        l3011_ty1 = nothing
                                        l3010_ty2 = nothing
                                        if ((ml_equal((getfield((t3006_scrut), 1)), "fun")) && (((getfield((t3006_scrut), 2)) isa PCons) && (((getfield((getfield((t3006_scrut), 2)), :tail)) isa PCons) && ((getfield((getfield((getfield((t3006_scrut), 2)), :tail)), :tail)) isa PNil))))
                                            l3011_ty1 = getfield((getfield((t3006_scrut), 2)), :head)
                                            l3010_ty2 = getfield((getfield((getfield((t3006_scrut), 2)), :tail)), :head)
                                            t3012_c = (((t2996_cell[]))(0))(l3010_ty2)
                                            t3013_c = PCons(t3012_c, NIL)
                                            t3014_c = (((t2996_cell[]))(1))(l3011_ty1)
                                            t3015_ar = PCons(t3014_c, t3013_c)
                                            t3016_ar = ml_gt(t2997_a, 0)
                                            t3007_m = ((((l2995_soc))("->"))(t3016_ar))(t3015_ar)
                                            t3008_md = true
                                        end
                                    end
                                    if !t3008_md
                                        l3018_ty1 = nothing
                                        l3017_ty2 = nothing
                                        if ((ml_equal((getfield((t3006_scrut), 1)), "sum")) && (((getfield((t3006_scrut), 2)) isa PCons) && (((getfield((getfield((t3006_scrut), 2)), :tail)) isa PCons) && ((getfield((getfield((getfield((t3006_scrut), 2)), :tail)), :tail)) isa PNil))))
                                            l3018_ty1 = getfield((getfield((t3006_scrut), 2)), :head)
                                            l3017_ty2 = getfield((getfield((getfield((t3006_scrut), 2)), :tail)), :head)
                                            t3019_c = (((t2996_cell[]))(2))(l3017_ty2)
                                            t3020_c = PCons(t3019_c, NIL)
                                            t3021_c = (((t2996_cell[]))(3))(l3018_ty1)
                                            t3022_ar = PCons(t3021_c, t3020_c)
                                            t3023_ar = ml_gt(t2997_a, 2)
                                            t3007_m = ((((l2995_soc))("+"))(t3023_ar))(t3022_ar)
                                            t3008_md = true
                                        end
                                    end
                                    if !t3008_md
                                        l3025_ty1 = nothing
                                        l3024_ty2 = nothing
                                        if ((ml_equal((getfield((t3006_scrut), 1)), "prod")) && (((getfield((t3006_scrut), 2)) isa PCons) && (((getfield((getfield((t3006_scrut), 2)), :tail)) isa PCons) && ((getfield((getfield((getfield((t3006_scrut), 2)), :tail)), :tail)) isa PNil))))
                                            l3025_ty1 = getfield((getfield((t3006_scrut), 2)), :head)
                                            l3024_ty2 = getfield((getfield((getfield((t3006_scrut), 2)), :tail)), :head)
                                            t3026_c = (((t2996_cell[]))(4))(l3024_ty2)
                                            t3027_c = PCons(t3026_c, NIL)
                                            t3028_c = (((t2996_cell[]))(5))(l3025_ty1)
                                            t3029_ar = PCons(t3028_c, t3027_c)
                                            t3030_ar = ml_gt(t2997_a, 4)
                                            t3007_m = ((((l2995_soc))("#"))(t3030_ar))(t3029_ar)
                                            t3008_md = true
                                        end
                                    end
                                    if !t3008_md
                                        l3032_ty1 = nothing
                                        l3031_ty2 = nothing
                                        if ((ml_equal((getfield((t3006_scrut), 1)), "cart")) && (((getfield((t3006_scrut), 2)) isa PCons) && (((getfield((getfield((t3006_scrut), 2)), :tail)) isa PCons) && ((getfield((getfield((getfield((t3006_scrut), 2)), :tail)), :tail)) isa PNil))))
                                            l3032_ty1 = getfield((getfield((t3006_scrut), 2)), :head)
                                            l3031_ty2 = getfield((getfield((getfield((t3006_scrut), 2)), :tail)), :head)
                                            t3033_c = (((t2996_cell[]))(7))(l3031_ty2)
                                            t3034_c = PCons(t3033_c, NIL)
                                            t3035_c = (((t2996_cell[]))(6))(l3032_ty1)
                                            t3036_ar = PCons(t3035_c, t3034_c)
                                            t3037_ar = ml_gt(t2997_a, 6)
                                            t3007_m = ((((l2995_soc))("^"))(t3037_ar))(t3036_ar)
                                            t3008_md = true
                                        end
                                    end
                                    if !t3008_md
                                        l3038_con = getfield((t3006_scrut), 1)
                                        l3039_args = getfield((t3006_scrut), 2)
                                        t3040_ar = ((t2996_cell[]))(0)
                                        t3041_ar = (((t339_g))(t3040_ar))(l3039_args)
                                        t3042_ar = ((((l2995_soc))(","))(true))(t3041_ar)
                                        t3007_m = ml_string_concat(t3042_ar, l3038_con)
                                        t3008_md = true
                                    end
                                    if !t3008_md
                                        throw(Match_failure("printer.ml", 222, 4))
                                    end
                                    t3002_tryr = t3007_m
                                    t3003_tryd = true
                                end
                            end
                            if !t3003_tryd; rethrow(); end
                        end
                        t2999_tryr = t3002_tryr
                        t3000_tryd = true
                    end
                end
                if !t3000_tryd; rethrow(); end
            end
    return t2999_tryr
end
end
    t3051_lv = ((t3043_a) -> begin
    @nospecialize t3043_a
        return (t3044_a) -> begin
    @nospecialize t3044_a
            t3045_ar = (((t2996_cell[]))(0))(t3044_a)
    return ml_format_pp_print_string(t3043_a, t3045_ar)
end
end, (t3046_a) -> begin
    @nospecialize t3046_a
        return (t3047_a) -> begin
    @nospecialize t3047_a
            t3048_disc = ml_format_pp_print_string(t3046_a, "`:")
            t3049_ar = (((t2996_cell[]))(0))(t3047_a)
            t3050_disc = ml_format_pp_print_string(t3046_a, t3049_ar)
    return ml_format_pp_print_string(t3046_a, "`")
end
end)
    l3052_pp_print_type = getfield((t3051_lv), 1)
    l3053_pp_print_qtype = getfield((t3051_lv), 2)
    (l3052_pp_print_type, l3053_pp_print_qtype)
end
const t3054_g = getfield(t2984_initres, 1)
const t3055_g = getfield(t2984_initres, 2)
# source printer.ml:235:109191
const t3056_initres = let
    l3060_color_print_str = (t3057_a) -> begin
    @nospecialize t3057_a
        return (t3058_a) -> begin
    @nospecialize t3058_a
            t3059_ar = ml_deref(t2931_g)
    return t2934_g(t3059_ar, t3057_a, t3058_a)
end
end
    l3080_soc = (t3061_a) -> begin
    @nospecialize t3061_a
        return (t3062_a) -> begin
    @nospecialize t3062_a
            return (t3063_a) -> begin
    @nospecialize t3063_a
                return (t3064_a) -> begin
    @nospecialize t3064_a
                    t3065_ifr = nothing
                    if (ml_eq(t3063_a, NIL))
                        t3065_ifr = nothing
                    else
                        t3066_ifr = nothing
                        if (t3062_a)
                            t3066_ifr = (((l3060_color_print_str))(t3064_a))("(")
                        end
                        t3067_scrut = t3066_ifr
                        t3068_m = nothing
                        t3069_md = false
                        if !t3069_md
                            l3075_tuple_printer = t476_g((t3070_a) -> begin
    @nospecialize t3070_a
                                return (t3071_a) -> begin
    @nospecialize t3071_a
                                    return (t3072_a) -> begin
    @nospecialize t3072_a
                                        t3073_disc = ((t3070_a))(t3072_a)
                                        t3074_disc = (((l3060_color_print_str))(t3072_a))(t3061_a)
    return ((t3071_a))(t3072_a)
end
end
end, t3063_a)
                            t3076_scrut = ((l3075_tuple_printer))(t3064_a)
                            t3077_m = nothing
                            t3078_md = false
                            if !t3078_md
                                t3079_ifr = nothing
                                if (t3062_a)
                                    t3079_ifr = (((l3060_color_print_str))(t3064_a))(")")
                                end
                                t3077_m = t3079_ifr
                                t3078_md = true
                            end
                            if !t3078_md
                                throw(Match_failure("printer.ml", 245, 4))
                            end
                            t3068_m = t3077_m
                            t3069_md = true
                        end
                        if !t3069_md
                            throw(Match_failure("printer.ml", 241, 4))
                        end
                        t3065_ifr = t3068_m
                    end
    return t3065_ifr
end
end
end
end
    t3081_cell = MLRef(nothing)
    t3081_cell[] = (t3082_a) -> begin
    @nospecialize t3082_a
        return (t3083_a) -> begin
    @nospecialize t3083_a
            return (t3084_a) -> begin
    @nospecialize t3084_a
                t3085_tryr = nothing
                try
                    t3087_ar = dest_vartype(t3083_a)
                    t3085_tryr = (((t2983_g))(t3084_a))(t3087_ar)
                catch t3088_exn
                    if !(t3088_exn isa MLException); rethrow(); end
                    t3086_tryd = false
                    if !t3086_tryd
                        if ((t3088_exn) isa HolError)
                            t3089_tryr = nothing
                            try
                                t3091_ar = t2364_g(t3083_a)
                                t3092_ar = bn_string_of_num(t3091_ar)
                                t3089_tryr = (((l3060_color_print_str))(t3084_a))(t3092_ar)
                            catch t3093_exn
                                if !(t3093_exn isa MLException); rethrow(); end
                                t3090_tryd = false
                                if !t3090_tryd
                                    if ((t3093_exn) isa HolError)
                                        t3094_scrut = dest_type(t3083_a)
                                        t3095_m = nothing
                                        t3096_md = false
                                        if !t3096_md
                                            l3097_con = nothing
                                            if ((getfield((t3094_scrut), 2)) isa PNil)
                                                l3097_con = getfield((t3094_scrut), 1)
                                                t3095_m = (((l3060_color_print_str))(t3084_a))(l3097_con)
                                                t3096_md = true
                                            end
                                        end
                                        if !t3096_md
                                            l3099_ty1 = nothing
                                            l3098_ty2 = nothing
                                            if ((ml_equal((getfield((t3094_scrut), 1)), "fun")) && (((getfield((t3094_scrut), 2)) isa PCons) && (((getfield((getfield((t3094_scrut), 2)), :tail)) isa PCons) && ((getfield((getfield((getfield((t3094_scrut), 2)), :tail)), :tail)) isa PNil))))
                                                l3099_ty1 = getfield((getfield((t3094_scrut), 2)), :head)
                                                l3098_ty2 = getfield((getfield((getfield((t3094_scrut), 2)), :tail)), :head)
                                                t3100_c = (((t3081_cell[]))(0))(l3098_ty2)
                                                t3101_c = PCons(t3100_c, NIL)
                                                t3102_c = (((t3081_cell[]))(1))(l3099_ty1)
                                                t3103_ar = PCons(t3102_c, t3101_c)
                                                t3104_ar = ml_gt(t3082_a, 0)
                                                t3095_m = (((((l3080_soc))("->"))(t3104_ar))(t3103_ar))(t3084_a)
                                                t3096_md = true
                                            end
                                        end
                                        if !t3096_md
                                            l3106_ty1 = nothing
                                            l3105_ty2 = nothing
                                            if ((ml_equal((getfield((t3094_scrut), 1)), "sum")) && (((getfield((t3094_scrut), 2)) isa PCons) && (((getfield((getfield((t3094_scrut), 2)), :tail)) isa PCons) && ((getfield((getfield((getfield((t3094_scrut), 2)), :tail)), :tail)) isa PNil))))
                                                l3106_ty1 = getfield((getfield((t3094_scrut), 2)), :head)
                                                l3105_ty2 = getfield((getfield((getfield((t3094_scrut), 2)), :tail)), :head)
                                                t3107_c = (((t3081_cell[]))(2))(l3105_ty2)
                                                t3108_c = PCons(t3107_c, NIL)
                                                t3109_c = (((t3081_cell[]))(3))(l3106_ty1)
                                                t3110_ar = PCons(t3109_c, t3108_c)
                                                t3111_ar = ml_gt(t3082_a, 2)
                                                t3095_m = (((((l3080_soc))("+"))(t3111_ar))(t3110_ar))(t3084_a)
                                                t3096_md = true
                                            end
                                        end
                                        if !t3096_md
                                            l3113_ty1 = nothing
                                            l3112_ty2 = nothing
                                            if ((ml_equal((getfield((t3094_scrut), 1)), "prod")) && (((getfield((t3094_scrut), 2)) isa PCons) && (((getfield((getfield((t3094_scrut), 2)), :tail)) isa PCons) && ((getfield((getfield((getfield((t3094_scrut), 2)), :tail)), :tail)) isa PNil))))
                                                l3113_ty1 = getfield((getfield((t3094_scrut), 2)), :head)
                                                l3112_ty2 = getfield((getfield((getfield((t3094_scrut), 2)), :tail)), :head)
                                                t3114_c = (((t3081_cell[]))(4))(l3112_ty2)
                                                t3115_c = PCons(t3114_c, NIL)
                                                t3116_c = (((t3081_cell[]))(5))(l3113_ty1)
                                                t3117_ar = PCons(t3116_c, t3115_c)
                                                t3118_ar = ml_gt(t3082_a, 4)
                                                t3095_m = (((((l3080_soc))("#"))(t3118_ar))(t3117_ar))(t3084_a)
                                                t3096_md = true
                                            end
                                        end
                                        if !t3096_md
                                            l3120_ty1 = nothing
                                            l3119_ty2 = nothing
                                            if ((ml_equal((getfield((t3094_scrut), 1)), "cart")) && (((getfield((t3094_scrut), 2)) isa PCons) && (((getfield((getfield((t3094_scrut), 2)), :tail)) isa PCons) && ((getfield((getfield((getfield((t3094_scrut), 2)), :tail)), :tail)) isa PNil))))
                                                l3120_ty1 = getfield((getfield((t3094_scrut), 2)), :head)
                                                l3119_ty2 = getfield((getfield((getfield((t3094_scrut), 2)), :tail)), :head)
                                                t3121_c = (((t3081_cell[]))(7))(l3119_ty2)
                                                t3122_c = PCons(t3121_c, NIL)
                                                t3123_c = (((t3081_cell[]))(6))(l3120_ty1)
                                                t3124_ar = PCons(t3123_c, t3122_c)
                                                t3125_ar = ml_gt(t3082_a, 6)
                                                t3095_m = (((((l3080_soc))("^"))(t3125_ar))(t3124_ar))(t3084_a)
                                                t3096_md = true
                                            end
                                        end
                                        if !t3096_md
                                            l3126_con = getfield((t3094_scrut), 1)
                                            l3127_args = getfield((t3094_scrut), 2)
                                            t3128_ar = ((t3081_cell[]))(0)
                                            t3129_ar = (((t339_g))(t3128_ar))(l3127_args)
                                            t3130_disc = (((((l3080_soc))(","))(true))(t3129_ar))(t3084_a)
                                            t3095_m = (((l3060_color_print_str))(t3084_a))(l3126_con)
                                            t3096_md = true
                                        end
                                        if !t3096_md
                                            throw(Match_failure("printer.ml", 252, 4))
                                        end
                                        t3089_tryr = t3095_m
                                        t3090_tryd = true
                                    end
                                end
                                if !t3090_tryd; rethrow(); end
                            end
                            t3085_tryr = t3089_tryr
                            t3086_tryd = true
                        end
                    end
                    if !t3086_tryd; rethrow(); end
                end
    return t3085_tryr
end
end
end
    t3137_lv = ((t3131_a) -> begin
    @nospecialize t3131_a
        return (t3132_a) -> begin
    @nospecialize t3132_a
    return ((((t3081_cell[]))(0))(t3132_a))(t3131_a)
end
end, (t3133_a) -> begin
    @nospecialize t3133_a
        return (t3134_a) -> begin
    @nospecialize t3134_a
            t3135_disc = ml_format_pp_print_string(t3133_a, "`:")
            t3136_disc = ((((t3081_cell[]))(0))(t3134_a))(t3133_a)
    return ml_format_pp_print_string(t3133_a, "`")
end
end)
    l3138_pp_print_colored_type = getfield((t3137_lv), 1)
    l3139_pp_print_colored_qtype = getfield((t3137_lv), 2)
    (l3138_pp_print_colored_type, l3139_pp_print_colored_qtype)
end
const t3140_g = getfield(t3056_initres, 1)
const t3141_g = getfield(t3056_initres, 2)
# source printer.ml:269:110733
const t3142_initres = let
    l3143_user_printers = ml_ref(NIL)
    l3144_user_color_printers = ml_ref(NIL)
    t3173_lv = ((t3145_a) -> begin
    @nospecialize t3145_a
        t3146_c = ml_deref(l3143_user_printers)
        t3147_ar = PCons(t3145_a, t3146_c)
    return ml_assign!(l3143_user_printers, t3147_ar)
end, (t3148_a) -> begin
    @nospecialize t3148_a
        t3149_c = ml_deref(l3144_user_color_printers)
        t3150_ar = PCons(t3148_a, t3149_c)
    return ml_assign!(l3144_user_color_printers, t3150_ar)
end, (t3151_a) -> begin
    @nospecialize t3151_a
        t3152_ar = ml_deref(l3143_user_printers)
        t3155_ar = t710_g((t3153_a) -> begin
    @nospecialize t3153_a
            l3154_s_ = getfield((t3153_a), 1)
    return ml_eq(t3151_a, l3154_s_)
end, t3152_ar)
        t3156_ar = ml_snd(t3155_ar)
    return ml_assign!(l3143_user_printers, t3156_ar)
end, (t3157_a) -> begin
    @nospecialize t3157_a
        t3158_ar = ml_deref(l3144_user_color_printers)
        t3161_ar = t710_g((t3159_a) -> begin
    @nospecialize t3159_a
            l3160_s_ = getfield((t3159_a), 1)
    return ml_eq(t3157_a, l3160_s_)
end, t3158_ar)
        t3162_ar = ml_snd(t3161_ar)
    return ml_assign!(l3144_user_color_printers, t3162_ar)
end, (t3163_a) -> begin
    @nospecialize t3163_a
        return (t3164_a) -> begin
    @nospecialize t3164_a
            t3165_ar = ml_deref(l3143_user_printers)
    return t695_g((t3166_a) -> begin
    @nospecialize t3166_a
                l3167_pr = getfield((t3166_a), 2)
    return (((l3167_pr))(t3163_a))(t3164_a)
end, t3165_ar)
end
end, (t3168_a) -> begin
    @nospecialize t3168_a
        return (t3169_a) -> begin
    @nospecialize t3169_a
            t3170_ar = ml_deref(l3144_user_color_printers)
    return t695_g((t3171_a) -> begin
    @nospecialize t3171_a
                l3172_pr = getfield((t3171_a), 2)
    return (((l3172_pr))(t3168_a))(t3169_a)
end, t3170_ar)
end
end)
    l3174_install_user_printer = getfield((t3173_lv), 1)
    l3175_install_user_color_printer = getfield((t3173_lv), 2)
    l3176_delete_user_printer = getfield((t3173_lv), 3)
    l3177_delete_user_color_printer = getfield((t3173_lv), 4)
    l3178_try_user_printer = getfield((t3173_lv), 5)
    l3179_try_user_color_printer = getfield((t3173_lv), 6)
    (l3174_install_user_printer, l3175_install_user_color_printer, l3176_delete_user_printer, l3177_delete_user_color_printer, l3178_try_user_printer, l3179_try_user_color_printer)
end
const t3180_g = getfield(t3142_initres, 1)
const t3181_g = getfield(t3142_initres, 2)
const t3182_g = getfield(t3142_initres, 3)
const t3183_g = getfield(t3142_initres, 4)
const t3184_g = getfield(t3142_initres, 5)
const t3185_g = getfield(t3142_initres, 6)
# source printer.ml:288:111817
const t3186_initres = let
    l3204_reverse_interface = (t3187_a) -> begin
    @nospecialize t3187_a
        l3188_s0 = getfield((t3187_a), 1)
        l3189_ty0 = getfield((t3187_a), 2)
        t3190_ar = ml_deref(t2912_g)
        t3191_ifr = nothing
        if (ml_not(t3190_ar))
            t3191_ifr = l3188_s0
        else
            t3192_tryr = nothing
            try
                t3194_ar = ml_deref(t2908_g)
                t3202_ar = t684_g((t3195_a) -> begin
    @nospecialize t3195_a
                    l3196_s = getfield((t3195_a), 1)
                    l3197_s_ = getfield((getfield((t3195_a), 2)), 1)
                    l3198_ty = getfield((getfield((t3195_a), 2)), 2)
                    t3199_bl = ml_eq(l3197_s_, l3188_s0)
                    t3200_br = false
                    if t3199_bl
                        t3201_ar = (((t1961_g))(l3198_ty))(l3189_ty0)
                        t3200_br = t416_g(t3201_ar, NIL)
                    end
    return t3200_br
end, t3194_ar)
                t3192_tryr = ml_fst(t3202_ar)
            catch t3203_exn
                if !(t3203_exn isa MLException); rethrow(); end
                t3193_tryd = false
                if !t3193_tryd
                    if ((t3203_exn) isa HolError)
                        t3192_tryr = l3188_s0
                        t3193_tryd = true
                    end
                end
                if !t3193_tryd; rethrow(); end
            end
            t3191_ifr = t3192_tryr
        end
    return t3191_ifr
end
    l3227_DEST_BINARY = (t3205_a) -> begin
    @nospecialize t3205_a
        return (t3206_a) -> begin
    @nospecialize t3206_a
            t3207_tryr = nothing
            try
                t3209_lv = dest_comb(t3206_a)
                l3210_il = getfield((t3209_lv), 1)
                l3211_r = getfield((t3209_lv), 2)
                t3212_lv = dest_comb(l3210_il)
                l3213_i = getfield((t3212_lv), 1)
                l3214_l = getfield((t3212_lv), 2)
                t3215_bl = ml_eq(l3213_i, t3205_a)
                t3216_br = true
                if !(t3215_bl)
                    t3217_bl = is_const(l3213_i)
                    t3218_br = false
                    if t3217_bl
                        t3219_bl = is_const(t3205_a)
                        t3220_br = false
                        if t3219_bl
                            t3221_ar = dest_const(t3205_a)
                            t3222_ar = ((l3204_reverse_interface))(t3221_ar)
                            t3223_ar = dest_const(l3213_i)
                            t3224_ar = ((l3204_reverse_interface))(t3223_ar)
                            t3220_br = ml_eq(t3224_ar, t3222_ar)
                        end
                        t3218_br = t3220_br
                    end
                    t3216_br = t3218_br
                end
                t3225_ifr = nothing
                if (t3216_br)
                    t3225_ifr = (l3214_l, l3211_r)
                else
                    t3225_ifr = t266_g(nothing)
                end
                t3207_tryr = t3225_ifr
            catch t3226_exn
                if !(t3226_exn isa MLException); rethrow(); end
                t3208_tryd = false
                if !t3208_tryd
                    if ((t3226_exn) isa HolError)
                        t3207_tryr = ml_failwith("DEST_BINARY")
                        t3208_tryd = true
                    end
                end
                if !t3208_tryd; rethrow(); end
            end
    return t3207_tryr
end
end
    l3233_ARIGHT = (t3228_a) -> begin
    @nospecialize t3228_a
        t3229_ar = ((t2906_g))(t3228_a)
        t3230_scrut = ml_snd(t3229_ar)
        t3231_m = nothing
        t3232_md = false
        if !t3232_md
            if (ml_equal((t3230_scrut), "right"))
                t3231_m = true
                t3232_md = true
            end
        end
        if !t3232_md
            t3231_m = false
            t3232_md = true
        end
        if !t3232_md
            throw(Match_failure("printer.ml", 303, 4))
        end
    return t3231_m
end
    t3234_cell = MLRef(nothing)
    t3234_cell[] = (t3235_a) -> begin
    @nospecialize t3235_a
        t3236_ar = bn_num_of_int(1)
        t3237_ar = bn_abs_num(t3235_a)
        t3238_ifr = nothing
        if (bn_lt_slash(t3237_ar, t3236_ar))
            t3238_ifr = false
        else
            t3239_ar = bn_num_of_int(1)
            t3240_ifr = nothing
            if (bn_eq_slash(t3235_a, t3239_ar))
                t3240_ifr = true
            else
                t3241_ar = bn_num_of_int(10)
                t3242_ar = bn_div_slash(t3235_a, t3241_ar)
                t3240_ifr = ((t3234_cell[]))(t3242_ar)
            end
            t3238_ifr = t3240_ifr
        end
    return t3238_ifr
end
    l3247_bool_of_term = (t3243_a) -> begin
    @nospecialize t3243_a
        t3244_scrut = t3243_a
        t3245_m = nothing
        t3246_md = false
        if !t3246_md
            if (((t3244_scrut) isa Constant) && (ml_equal((getfield((t3244_scrut), :name)), "T")))
                t3245_m = true
                t3246_md = true
            end
        end
        if !t3246_md
            if (((t3244_scrut) isa Constant) && (ml_equal((getfield((t3244_scrut), :name)), "F")))
                t3245_m = false
                t3246_md = true
            end
        end
        if !t3246_md
            t3245_m = ml_failwith("bool_of_term")
            t3246_md = true
        end
        if !t3246_md
            throw(Match_failure("printer.ml", 310, 4))
        end
    return t3245_m
end
    l3268_code_of_term = (t3248_a) -> begin
    @nospecialize t3248_a
        t3249_lv = ((t1829_g))(t3248_a)
        l3250_f = getfield((t3249_lv), 1)
        l3251_tms = getfield((t3249_lv), 2)
        t3252_bl = is_const(l3250_f)
        t3253_br = false
        if t3252_bl
            t3254_ar = dest_const(l3250_f)
            t3255_ar = ml_fst(t3254_ar)
            t3253_br = ml_eq(t3255_ar, "ASCII")
        end
        t3256_ar = t3253_br
        t3257_bl = ml_not(t3256_ar)
        t3258_br = true
        if !(t3257_bl)
            t3259_ar = ((t632_g))(l3251_tms)
            t3260_ar = ml_eq(t3259_ar, 8)
            t3258_br = ml_not(t3260_ar)
        end
        t3261_ifr = nothing
        if (t3258_br)
            t3261_ifr = ml_failwith("code_of_term")
        else
            t3262_ar = ((t374_g))(l3251_tms)
            t3263_ar = (((t339_g))(l3247_bool_of_term))(t3262_ar)
            t3261_ifr = t450_g((t3264_a) -> begin
    @nospecialize t3264_a
                return (t3265_a) -> begin
    @nospecialize t3265_a
                    t3266_ifr = nothing
                    if (t3264_a)
                        t3267_ar = ml_imul(2, t3265_a)
                        t3266_ifr = ml_iadd(1, t3267_ar)
                    else
                        t3266_ifr = ml_imul(2, t3265_a)
                    end
    return t3266_ifr
end
end, t3263_ar, 0)
        end
    return t3261_ifr
end
    t3269_cell = MLRef(nothing)
    t3269_cell[] = (t3270_a) -> begin
    @nospecialize t3270_a
        t3271_ar = t1812_g(t3270_a)
        t3272_ar = t1812_g(t3271_ar)
        t3273_ar = ((t2149_g))(t3272_ar)
        l3274_pbod = ml_snd(t3273_ar)
        t3275_lv = ((t1829_g))(l3274_pbod)
        l3276_s = getfield((t3275_lv), 1)
        l3277_args = getfield((t3275_lv), 2)
        t3278_ar = t2919_g(l3276_s)
        t3279_bl = ml_eq(t3278_ar, "_UNGUARDED_PATTERN")
        t3280_br = false
        if t3279_bl
            t3281_ar = ((t632_g))(l3277_args)
            t3280_br = ml_eq(t3281_ar, 2)
        end
        t3282_ifr = nothing
        if (t3280_br)
            t3283_ar = t332_g(l3277_args)
            t3284_ar = t325_g(t3283_ar)
            t3285_ar = rator(t3284_ar)
            t3286_c = rand(t3285_ar)
            t3287_c = PCons(t3286_c, NIL)
            t3288_ar = t325_g(l3277_args)
            t3289_ar = rator(t3288_ar)
            t3290_c = rand(t3289_ar)
            t3282_ifr = PCons(t3290_c, t3287_c)
        else
            t3291_ar = t2919_g(l3276_s)
            t3292_bl = ml_eq(t3291_ar, "_GUARDED_PATTERN")
            t3293_br = false
            if t3292_bl
                t3294_ar = ((t632_g))(l3277_args)
                t3293_br = ml_eq(t3294_ar, 3)
            end
            t3295_ifr = nothing
            if (t3293_br)
                t3296_ar = t332_g(l3277_args)
                t3297_ar = t332_g(t3296_ar)
                t3298_ar = t325_g(t3297_ar)
                t3299_ar = rator(t3298_ar)
                t3300_c = rand(t3299_ar)
                t3301_c = PCons(t3300_c, NIL)
                t3302_ar = t332_g(l3277_args)
                t3303_c = t325_g(t3302_ar)
                t3304_c = PCons(t3303_c, t3301_c)
                t3305_ar = t325_g(l3277_args)
                t3306_ar = rator(t3305_ar)
                t3307_c = rand(t3306_ar)
                t3295_ifr = PCons(t3307_c, t3304_c)
            else
                t3295_ifr = ml_failwith("dest_clause")
            end
            t3282_ifr = t3295_ifr
        end
    return t3282_ifr
end
    t3308_cell = MLRef(nothing)
    t3308_cell[] = (t3309_a) -> begin
    @nospecialize t3309_a
        t3310_lv = ((t1829_g))(t3309_a)
        l3311_s = getfield((t3310_lv), 1)
        l3312_args = getfield((t3310_lv), 2)
        t3313_ar = t2919_g(l3311_s)
        t3314_bl = ml_eq(t3313_ar, "_SEQPATTERN")
        t3315_br = false
        if t3314_bl
            t3316_ar = ((t632_g))(l3312_args)
            t3315_br = ml_eq(t3316_ar, 2)
        end
        t3317_ifr = nothing
        if (t3315_br)
            t3318_ar = t332_g(l3312_args)
            t3319_ar = t325_g(t3318_ar)
            t3320_c = ((t3308_cell[]))(t3319_ar)
            t3321_ar = t325_g(l3312_args)
            t3322_c = ((t3269_cell[]))(t3321_ar)
            t3317_ifr = PCons(t3322_c, t3320_c)
        else
            t3323_c = ((t3269_cell[]))(t3309_a)
            t3317_ifr = PCons(t3323_c, NIL)
        end
    return t3317_ifr
end
    l3331_pdest_cond = (t3324_a) -> begin
    @nospecialize t3324_a
        t3325_scrut = t3324_a
        t3326_m = nothing
        t3327_md = false
        if !t3327_md
            l3328_i = nothing
            l3329_t = nothing
            l3330_e = nothing
            if (((t3325_scrut) isa Application) && (((getfield((t3325_scrut), :fn)) isa Application) && (((getfield((getfield((t3325_scrut), :fn)), :fn)) isa Application) && (((getfield((getfield((getfield((t3325_scrut), :fn)), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((getfield((t3325_scrut), :fn)), :fn)), :fn)), :name)), "COND"))))))
                l3328_i = getfield((getfield((getfield((t3325_scrut), :fn)), :fn)), :arg)
                l3329_t = getfield((getfield((t3325_scrut), :fn)), :arg)
                l3330_e = getfield((t3325_scrut), :arg)
                t3326_m = ((l3328_i, l3329_t), l3330_e)
                t3327_md = true
            end
        end
        if !t3327_md
            t3326_m = ml_failwith("pdest_cond")
            t3327_md = true
        end
        if !t3327_md
            throw(Match_failure("printer.ml", 335, 4))
        end
    return t3326_m
end
    l3952_print_colored_term = (t3332_a) -> begin
    @nospecialize t3332_a
        return (t3333_a) -> begin
    @nospecialize t3333_a
            l3336_color_switch = (t3334_a) -> begin
    @nospecialize t3334_a
                t3335_ifr = nothing
                if (t3332_a)
                    t3335_ifr = t3334_a
                else
                    t3335_ifr = ml_curried(ml_format_pp_print_string, 2)
                end
    return t3335_ifr
end
            l3342_try_user_printers = (t3337_a) -> begin
    @nospecialize t3337_a
                t3338_ifr = nothing
                if (t3332_a)
                    t3339_tryr = nothing
                    try
                        t3339_tryr = (((t3185_g))(t3333_a))(t3337_a)
                    catch t3341_exn
                        if !(t3341_exn isa MLException); rethrow(); end
                        t3340_tryd = false
                        if !t3340_tryd
                            t3339_tryr = (((t3184_g))(t3333_a))(t3337_a)
                            t3340_tryd = true
                        end
                        if !t3340_tryd; rethrow(); end
                    end
                    t3338_ifr = t3339_tryr
                else
                    t3338_ifr = (((t3184_g))(t3333_a))(t3337_a)
                end
    return t3338_ifr
end
            l3346_print_numeral = (t3343_a) -> begin
    @nospecialize t3343_a
                t3344_ar = ((t2188_g))(t3343_a)
                t3345_ar = bn_string_of_num(t3344_ar)
    return ml_format_pp_print_string(t3333_a, t3345_ar)
end
            t3347_cell = MLRef(nothing)
            t3348_cell = MLRef(nothing)
            t3349_cell = MLRef(nothing)
            t3350_cell = MLRef(nothing)
            t3351_cell = MLRef(nothing)
            t3352_cell = MLRef(nothing)
            t3353_cell = MLRef(nothing)
            t3354_cell = MLRef(nothing)
            t3355_cell = MLRef(nothing)
            t3356_cell = MLRef(nothing)
            t3357_cell = MLRef(nothing)
            t3358_cell = MLRef(nothing)
            t3359_cell = MLRef(nothing)
            t3360_cell = MLRef(nothing)
            t3361_cell = MLRef(nothing)
            t3362_cell = MLRef(nothing)
            t3363_cell = MLRef(nothing)
            t3364_cell = MLRef(nothing)
            t3365_cell = MLRef(nothing)
            t3366_cell = MLRef(nothing)
            t3347_cell[] = (t3367_a) -> begin
    @nospecialize t3367_a
                return (t3368_a) -> begin
    @nospecialize t3368_a
                    t3369_tryr = nothing
                    try
                        t3369_tryr = ((l3342_try_user_printers))(t3368_a)
                    catch t3371_exn
                        if !(t3371_exn isa MLException); rethrow(); end
                        t3370_tryd = false
                        if !t3370_tryd
                            if ((t3371_exn) isa HolError)
                                t3372_tryr = nothing
                                try
                                    t3372_tryr = ((l3346_print_numeral))(t3368_a)
                                catch t3374_exn
                                    if !(t3374_exn isa MLException); rethrow(); end
                                    t3373_tryd = false
                                    if !t3373_tryd
                                        if ((t3374_exn) isa HolError)
                                            t3375_tryr = nothing
                                            try
                                                t3375_tryr = ((t3348_cell[]))(t3368_a)
                                            catch t3377_exn
                                                if !(t3377_exn isa MLException); rethrow(); end
                                                t3376_tryd = false
                                                if !t3376_tryd
                                                    if ((t3377_exn) isa HolError)
                                                        t3378_ifr = nothing
                                                        if (((t2237_g))(t3368_a))
                                                            t3378_ifr = (((t3364_cell[]))(t3367_a))(t3368_a)
                                                        else
                                                            t3379_lv = ((t1829_g))(t3368_a)
                                                            l3380_hop = getfield((t3379_lv), 1)
                                                            l3381_args = getfield((t3379_lv), 2)
                                                            t3382_tp = type_of(l3380_hop)
                                                            t3383_tp = t2919_g(l3380_hop)
                                                            t3384_ar = (t3383_tp, t3382_tp)
                                                            l3385_s = ((l3204_reverse_interface))(t3384_ar)
                                                            t3386_tryr = nothing
                                                            try
                                                                t3386_tryr = ((((t3349_cell[]))(l3385_s))(t3368_a))(l3381_args)
                                                            catch t3388_exn
                                                                if !(t3388_exn isa MLException); rethrow(); end
                                                                t3387_tryd = false
                                                                if !t3387_tryd
                                                                    if ((t3388_exn) isa HolError)
                                                                        t3389_tryr = nothing
                                                                        try
                                                                            t3389_tryr = ((((t3350_cell[]))(l3385_s))(t3368_a))(l3381_args)
                                                                        catch t3391_exn
                                                                            if !(t3391_exn isa MLException); rethrow(); end
                                                                            t3390_tryd = false
                                                                            if !t3390_tryd
                                                                                if ((t3391_exn) isa HolError)
                                                                                    t3392_tryr = nothing
                                                                                    try
                                                                                        t3392_tryr = (((t3351_cell[]))(l3385_s))(t3368_a)
                                                                                    catch t3394_exn
                                                                                        if !(t3394_exn isa MLException); rethrow(); end
                                                                                        t3393_tryd = false
                                                                                        if !t3393_tryd
                                                                                            if ((t3394_exn) isa HolError)
                                                                                                t3395_tryr = nothing
                                                                                                try
                                                                                                    t3395_tryr = (((t3352_cell[]))(l3385_s))(t3368_a)
                                                                                                catch t3397_exn
                                                                                                    if !(t3397_exn isa MLException); rethrow(); end
                                                                                                    t3396_tryd = false
                                                                                                    if !t3396_tryd
                                                                                                        if ((t3397_exn) isa HolError)
                                                                                                            t3398_tryr = nothing
                                                                                                            try
                                                                                                                t3398_tryr = ((((t3353_cell[]))(l3385_s))(t3367_a))(t3368_a)
                                                                                                            catch t3400_exn
                                                                                                                if !(t3400_exn isa MLException); rethrow(); end
                                                                                                                t3399_tryd = false
                                                                                                                if !t3399_tryd
                                                                                                                    if ((t3400_exn) isa HolError)
                                                                                                                        t3401_tryr = nothing
                                                                                                                        try
                                                                                                                            t3401_tryr = (((t3354_cell[]))(l3385_s))(l3381_args)
                                                                                                                        catch t3403_exn
                                                                                                                            if !(t3403_exn isa MLException); rethrow(); end
                                                                                                                            t3402_tryd = false
                                                                                                                            if !t3402_tryd
                                                                                                                                if ((t3403_exn) isa HolError)
                                                                                                                                    t3404_tryr = nothing
                                                                                                                                    try
                                                                                                                                        t3404_tryr = ((((t3355_cell[]))(l3385_s))(t3367_a))(l3381_args)
                                                                                                                                    catch t3406_exn
                                                                                                                                        if !(t3406_exn isa MLException); rethrow(); end
                                                                                                                                        t3405_tryd = false
                                                                                                                                        if !t3405_tryd
                                                                                                                                            if ((t3406_exn) isa HolError)
                                                                                                                                                t3407_tryr = nothing
                                                                                                                                                try
                                                                                                                                                    t3407_tryr = ((((t3356_cell[]))(l3385_s))(t3367_a))(l3381_args)
                                                                                                                                                catch t3409_exn
                                                                                                                                                    if !(t3409_exn isa MLException); rethrow(); end
                                                                                                                                                    t3408_tryd = false
                                                                                                                                                    if !t3408_tryd
                                                                                                                                                        if ((t3409_exn) isa HolError)
                                                                                                                                                            t3410_tryr = nothing
                                                                                                                                                            try
                                                                                                                                                                t3410_tryr = (((((t3357_cell[]))(l3385_s))(t3367_a))(t3368_a))(l3381_args)
                                                                                                                                                            catch t3412_exn
                                                                                                                                                                if !(t3412_exn isa MLException); rethrow(); end
                                                                                                                                                                t3411_tryd = false
                                                                                                                                                                if !t3411_tryd
                                                                                                                                                                    if ((t3412_exn) isa HolError)
                                                                                                                                                                        t3413_tryr = nothing
                                                                                                                                                                        try
                                                                                                                                                                            t3413_tryr = ((((t3358_cell[]))(l3385_s))(t3367_a))(l3381_args)
                                                                                                                                                                        catch t3415_exn
                                                                                                                                                                            if !(t3415_exn isa MLException); rethrow(); end
                                                                                                                                                                            t3414_tryd = false
                                                                                                                                                                            if !t3414_tryd
                                                                                                                                                                                if ((t3415_exn) isa HolError)
                                                                                                                                                                                    t3416_tryr = nothing
                                                                                                                                                                                    try
                                                                                                                                                                                        t3416_tryr = (((((t3359_cell[]))(l3385_s))(t3367_a))(t3368_a))(l3381_args)
                                                                                                                                                                                    catch t3418_exn
                                                                                                                                                                                        if !(t3418_exn isa MLException); rethrow(); end
                                                                                                                                                                                        t3417_tryd = false
                                                                                                                                                                                        if !t3417_tryd
                                                                                                                                                                                            if ((t3418_exn) isa HolError)
                                                                                                                                                                                                t3419_tryr = nothing
                                                                                                                                                                                                try
                                                                                                                                                                                                    t3419_tryr = ((((((t3360_cell[]))(l3385_s))(t3367_a))(t3368_a))(l3380_hop))(l3381_args)
                                                                                                                                                                                                catch t3421_exn
                                                                                                                                                                                                    if !(t3421_exn isa MLException); rethrow(); end
                                                                                                                                                                                                    t3420_tryd = false
                                                                                                                                                                                                    if !t3420_tryd
                                                                                                                                                                                                        if ((t3421_exn) isa HolError)
                                                                                                                                                                                                            t3422_bl = is_const(l3380_hop)
                                                                                                                                                                                                            t3423_br = true
                                                                                                                                                                                                            if !(t3422_bl)
                                                                                                                                                                                                                t3423_br = is_var(l3380_hop)
                                                                                                                                                                                                            end
                                                                                                                                                                                                            t3424_bl = t3423_br
                                                                                                                                                                                                            t3425_br = false
                                                                                                                                                                                                            if t3424_bl
                                                                                                                                                                                                                t3425_br = ml_eq(l3381_args, NIL)
                                                                                                                                                                                                            end
                                                                                                                                                                                                            t3426_ifr = nothing
                                                                                                                                                                                                            if (t3425_br)
                                                                                                                                                                                                                t3426_ifr = (((t3361_cell[]))(l3380_hop))(l3385_s)
                                                                                                                                                                                                            else
                                                                                                                                                                                                                t3426_ifr = (((t3362_cell[]))(t3367_a))(t3368_a)
                                                                                                                                                                                                            end
                                                                                                                                                                                                            t3419_tryr = t3426_ifr
                                                                                                                                                                                                            t3420_tryd = true
                                                                                                                                                                                                        end
                                                                                                                                                                                                    end
                                                                                                                                                                                                    if !t3420_tryd; rethrow(); end
                                                                                                                                                                                                end
                                                                                                                                                                                                t3416_tryr = t3419_tryr
                                                                                                                                                                                                t3417_tryd = true
                                                                                                                                                                                            end
                                                                                                                                                                                        end
                                                                                                                                                                                        if !t3417_tryd; rethrow(); end
                                                                                                                                                                                    end
                                                                                                                                                                                    t3413_tryr = t3416_tryr
                                                                                                                                                                                    t3414_tryd = true
                                                                                                                                                                                end
                                                                                                                                                                            end
                                                                                                                                                                            if !t3414_tryd; rethrow(); end
                                                                                                                                                                        end
                                                                                                                                                                        t3410_tryr = t3413_tryr
                                                                                                                                                                        t3411_tryd = true
                                                                                                                                                                    end
                                                                                                                                                                end
                                                                                                                                                                if !t3411_tryd; rethrow(); end
                                                                                                                                                            end
                                                                                                                                                            t3407_tryr = t3410_tryr
                                                                                                                                                            t3408_tryd = true
                                                                                                                                                        end
                                                                                                                                                    end
                                                                                                                                                    if !t3408_tryd; rethrow(); end
                                                                                                                                                end
                                                                                                                                                t3404_tryr = t3407_tryr
                                                                                                                                                t3405_tryd = true
                                                                                                                                            end
                                                                                                                                        end
                                                                                                                                        if !t3405_tryd; rethrow(); end
                                                                                                                                    end
                                                                                                                                    t3401_tryr = t3404_tryr
                                                                                                                                    t3402_tryd = true
                                                                                                                                end
                                                                                                                            end
                                                                                                                            if !t3402_tryd; rethrow(); end
                                                                                                                        end
                                                                                                                        t3398_tryr = t3401_tryr
                                                                                                                        t3399_tryd = true
                                                                                                                    end
                                                                                                                end
                                                                                                                if !t3399_tryd; rethrow(); end
                                                                                                            end
                                                                                                            t3395_tryr = t3398_tryr
                                                                                                            t3396_tryd = true
                                                                                                        end
                                                                                                    end
                                                                                                    if !t3396_tryd; rethrow(); end
                                                                                                end
                                                                                                t3392_tryr = t3395_tryr
                                                                                                t3393_tryd = true
                                                                                            end
                                                                                        end
                                                                                        if !t3393_tryd; rethrow(); end
                                                                                    end
                                                                                    t3389_tryr = t3392_tryr
                                                                                    t3390_tryd = true
                                                                                end
                                                                            end
                                                                            if !t3390_tryd; rethrow(); end
                                                                        end
                                                                        t3386_tryr = t3389_tryr
                                                                        t3387_tryd = true
                                                                    end
                                                                end
                                                                if !t3387_tryd; rethrow(); end
                                                            end
                                                            t3378_ifr = t3386_tryr
                                                        end
                                                        t3375_tryr = t3378_ifr
                                                        t3376_tryd = true
                                                    end
                                                end
                                                if !t3376_tryd; rethrow(); end
                                            end
                                            t3372_tryr = t3375_tryr
                                            t3373_tryd = true
                                        end
                                    end
                                    if !t3373_tryd; rethrow(); end
                                end
                                t3369_tryr = t3372_tryr
                                t3370_tryd = true
                            end
                        end
                        if !t3370_tryd; rethrow(); end
                    end
    return t3369_tryr
end
end
            t3348_cell[] = (t3427_a) -> begin
    @nospecialize t3427_a
                l3428_tms = t2176_g(t3427_a)
                t3429_tryr = nothing
                try
                    t3431_ar = type_of(t3427_a)
                    t3432_ar = dest_type(t3431_ar)
                    t3433_ar = ml_snd(t3432_ar)
                    t3434_ar = t325_g(t3433_ar)
                    t3435_ar = dest_type(t3434_ar)
                    t3436_ar = ml_fst(t3435_ar)
                    t3437_ifr = nothing
                    if (ml_neq(t3436_ar, "char"))
                        t3437_ifr = t266_g(nothing)
                    else
                        t3438_ar = ((ml_curried(ml_string_make, 2)))(1)
                        t3439_ar = (((t301_g))(t3438_ar))(ml_char_chr)
                        t3440_ar = (((t301_g))(t3439_ar))(l3268_code_of_term)
                        l3441_ccs = (((t339_g))(t3440_ar))(l3428_tms)
                        t3442_ar = t924_g(l3441_ccs)
                        t3443_ar = ml_string_escaped(t3442_ar)
                        t3444_ar = ml_string_concat(t3443_ar, "\"")
                        l3445_s = ml_string_concat("\"", t3444_ar)
                        t3437_ifr = ml_format_pp_print_string(t3333_a, l3445_s)
                    end
                    t3429_tryr = t3437_ifr
                catch t3446_exn
                    if !(t3446_exn isa MLException); rethrow(); end
                    t3430_tryd = false
                    if !t3430_tryd
                        if ((t3446_exn) isa HolError)
                            t3447_disc = ml_format_pp_open_box(t3333_a, 0)
                            t3448_disc = ml_format_pp_print_string(t3333_a, "[")
                            t3449_disc = ml_format_pp_open_box(t3333_a, 0)
                            t3450_disc = (((((t3363_cell[]))(true))(";"))(0))(l3428_tms)
                            t3451_disc = ml_format_pp_close_box(t3333_a, nothing)
                            t3452_disc = ml_format_pp_print_string(t3333_a, "]")
                            t3429_tryr = ml_format_pp_close_box(t3333_a, nothing)
                            t3430_tryd = true
                        end
                    end
                    if !t3430_tryd; rethrow(); end
                end
    return t3429_tryr
end
            t3349_cell[] = (t3453_a) -> begin
    @nospecialize t3453_a
                return (t3454_a) -> begin
    @nospecialize t3454_a
                    return (t3455_a) -> begin
    @nospecialize t3455_a
                        t3456_bl = ml_eq(t3453_a, "EMPTY")
                        t3457_br = false
                        if t3456_bl
                            t3458_bl = is_const(t3454_a)
                            t3459_br = false
                            if t3458_bl
                                t3459_br = ml_eq(t3455_a, NIL)
                            end
                            t3457_br = t3459_br
                        end
                        t3460_ifr = nothing
                        if (t3457_br)
                            t3460_ifr = ml_format_pp_print_string(t3333_a, "{}")
                        else
                            t3460_ifr = t266_g(nothing)
                        end
    return t3460_ifr
end
end
end
            t3350_cell[] = (t3461_a) -> begin
    @nospecialize t3461_a
                return (t3462_a) -> begin
    @nospecialize t3462_a
                    return (t3463_a) -> begin
    @nospecialize t3463_a
                        t3464_bl = ml_eq(t3461_a, "UNIV")
                        t3465_br = false
                        if t3464_bl
                            t3466_bl = ml_deref(t2916_g)
                            t3467_br = false
                            if t3466_bl
                                t3468_bl = is_const(t3462_a)
                                t3469_br = false
                                if t3468_bl
                                    t3469_br = ml_eq(t3463_a, NIL)
                                end
                                t3467_br = t3469_br
                            end
                            t3465_br = t3467_br
                        end
                        t3470_ifr = nothing
                        if (t3465_br)
                            t3471_ar = type_of(t3462_a)
                            t3472_ar = t1772_g(t3471_ar)
                            l3473_ty = ml_fst(t3472_ar)
                            t3474_disc = ml_format_pp_print_string(t3333_a, "(:")
                            t3475_disc = (((t3054_g))(t3333_a))(l3473_ty)
                            t3470_ifr = ml_format_pp_print_string(t3333_a, ")")
                        else
                            t3470_ifr = t266_g(nothing)
                        end
    return t3470_ifr
end
end
end
            t3351_cell[] = (t3476_a) -> begin
    @nospecialize t3476_a
                return (t3477_a) -> begin
    @nospecialize t3477_a
                    t3478_ifr = nothing
                    if (ml_neq(t3476_a, "INSERT"))
                        t3478_ifr = t266_g(nothing)
                    else
                        t3479_ar = ((t1840_g))("INSERT")
                        t3480_lv = t522_g(t3479_ar, t3477_a)
                        l3481_mems = getfield((t3480_lv), 1)
                        l3482_oth = getfield((t3480_lv), 2)
                        t3483_bl = is_const(l3482_oth)
                        t3484_br = false
                        if t3483_bl
                            t3485_ar = dest_const(l3482_oth)
                            t3486_ar = ml_fst(t3485_ar)
                            t3484_br = ml_eq(t3486_ar, "EMPTY")
                        end
                        t3487_ifr = nothing
                        if (t3484_br)
                            t3488_disc = ml_format_pp_open_box(t3333_a, 0)
                            t3489_disc = ml_format_pp_print_string(t3333_a, "{")
                            t3490_disc = ml_format_pp_open_box(t3333_a, 0)
                            t3491_disc = (((((t3363_cell[]))(true))(","))(14))(l3481_mems)
                            t3492_disc = ml_format_pp_close_box(t3333_a, nothing)
                            t3493_disc = ml_format_pp_print_string(t3333_a, "}")
                            t3487_ifr = ml_format_pp_close_box(t3333_a, nothing)
                        else
                            t3487_ifr = t266_g(nothing)
                        end
                        t3478_ifr = t3487_ifr
                    end
    return t3478_ifr
end
end
            t3352_cell[] = (t3494_a) -> begin
    @nospecialize t3494_a
                return (t3495_a) -> begin
    @nospecialize t3495_a
                    t3496_ifr = nothing
                    if (ml_neq(t3494_a, "GSPEC"))
                        t3496_ifr = t266_g(nothing)
                    else
                        t3497_ar = rand(t3495_a)
                        t3498_ar = t1812_g(t3497_ar)
                        t3499_lv = ((t2149_g))(t3498_ar)
                        l3500_evs = getfield((t3499_lv), 1)
                        l3501_bod = getfield((t3499_lv), 2)
                        t3502_lv = dest_comb(l3501_bod)
                        l3503_bod1 = getfield((t3502_lv), 1)
                        l3504_fabs = getfield((t3502_lv), 2)
                        t3505_lv = dest_comb(l3503_bod1)
                        l3506_bod2 = getfield((t3505_lv), 1)
                        l3507_babs = getfield((t3505_lv), 2)
                        l3508_c = rator(l3506_bod2)
                        t3509_ar = dest_const(l3508_c)
                        t3510_ar = ml_fst(t3509_ar)
                        t3511_ifr = nothing
                        if (ml_neq(t3510_ar, "SETSPEC"))
                            t3511_ifr = t266_g(nothing)
                        else
                            t3511_ifr = ml_format_pp_print_string(t3333_a, "{")
                        end
                        t3512_disc = t3511_ifr
                        t3513_disc = (((t3347_cell[]))(0))(l3504_fabs)
                        t3514_disc = ml_format_pp_print_string(t3333_a, " | ")
                        l3515_fvs = frees(l3504_fabs)
                        l3516_bvs = frees(l3507_babs)
                        t3517_ar = ml_deref(t2915_g)
                        t3518_bl = ml_not(t3517_ar)
                        t3519_br = false
                        if t3518_bl
                            t3520_ar = ((t632_g))(l3515_fvs)
                            t3521_bl = ml_le(t3520_ar, 1)
                            t3522_br = true
                            if !(t3521_bl)
                                t3522_br = ml_eq(l3516_bvs, NIL)
                            end
                            t3523_ifr = nothing
                            if (t3522_br)
                                t3523_ifr = l3515_fvs
                            else
                                t3523_ifr = t790_g(l3515_fvs, l3516_bvs)
                            end
                            t3524_ar = t3523_ifr
                            t3519_br = t809_g(l3500_evs, t3524_ar)
                        end
                        t3525_ifr = nothing
                        if (t3519_br)
                            t3525_ifr = nothing
                        else
                            t3526_disc = (((((t3363_cell[]))(false))(","))(14))(l3500_evs)
                            t3525_ifr = ml_format_pp_print_string(t3333_a, " | ")
                        end
                        t3527_disc = t3525_ifr
                        t3528_disc = (((t3347_cell[]))(0))(l3507_babs)
                        t3496_ifr = ml_format_pp_print_string(t3333_a, "}")
                    end
    return t3496_ifr
end
end
            t3353_cell[] = (t3529_a) -> begin
    @nospecialize t3529_a
                return (t3530_a) -> begin
    @nospecialize t3530_a
                    return (t3531_a) -> begin
    @nospecialize t3531_a
                        t3532_ifr = nothing
                        if (ml_neq(t3529_a, "LET"))
                            t3532_ifr = t266_g(nothing)
                        else
                            t3533_lv = t2304_g(t3531_a)
                            l3534_eqs = getfield((t3533_lv), 1)
                            l3535_bod = getfield((t3533_lv), 2)
                            t3536_ifr = nothing
                            if (ml_eq(t3530_a, 0))
                                t3536_ifr = ml_format_pp_open_hvbox(t3333_a, 0)
                            else
                                t3537_disc = ml_format_pp_open_hvbox(t3333_a, 1)
                                t3536_ifr = ml_format_pp_print_string(t3333_a, "(")
                            end
                            t3538_disc = t3536_ifr
                            t3539_disc = ((((l3336_color_switch))(t2979_g))(t3333_a))("let ")
                            t3540_ar = t325_g(l3534_eqs)
                            t3541_ar = mk_eq(t3540_ar)
                            t3542_disc = (((t3347_cell[]))(0))(t3541_ar)
                            t3543_ar = t332_g(l3534_eqs)
                            t3550_disc = t878_g((t3544_a) -> begin
    @nospecialize t3544_a
                                l3545_v = getfield((t3544_a), 1)
                                l3546_t = getfield((t3544_a), 2)
                                t3547_disc = ml_format_pp_print_break(t3333_a, 1, 0)
                                t3548_disc = ((((l3336_color_switch))(t2979_g))(t3333_a))("and ")
                                t3549_ar = mk_eq((l3545_v, l3546_t))
    return (((t3347_cell[]))(0))(t3549_ar)
end, t3543_ar)
                            t3551_disc = ((((l3336_color_switch))(t2979_g))(t3333_a))(" in")
                            t3552_disc = ml_format_pp_print_break(t3333_a, 1, 0)
                            t3553_disc = (((t3347_cell[]))(0))(l3535_bod)
                            t3554_ifr = nothing
                            if (ml_eq(t3530_a, 0))
                                t3554_ifr = nothing
                            else
                                t3554_ifr = ml_format_pp_print_string(t3333_a, ")")
                            end
                            t3555_disc = t3554_ifr
                            t3532_ifr = ml_format_pp_close_box(t3333_a, nothing)
                        end
    return t3532_ifr
end
end
end
            t3354_cell[] = (t3556_a) -> begin
    @nospecialize t3556_a
                return (t3557_a) -> begin
    @nospecialize t3557_a
                    t3558_ifr = nothing
                    if (ml_neq(t3556_a, "DECIMAL"))
                        t3558_ifr = t266_g(nothing)
                    else
                        t3559_ar = t325_g(t3557_a)
                        l3560_n_num = ((t2188_g))(t3559_ar)
                        t3561_ar = t332_g(t3557_a)
                        t3562_ar = t325_g(t3561_ar)
                        l3563_n_den = ((t2188_g))(t3562_ar)
                        t3564_ar = ((t3234_cell[]))(l3563_n_den)
                        t3565_ifr = nothing
                        if (ml_not(t3564_ar))
                            t3565_ifr = t266_g(nothing)
                        else
                            t3566_ar = bn_quo_num(l3560_n_num, l3563_n_den)
                            l3567_s_num = bn_string_of_num(t3566_ar)
                            t3568_ar = bn_mod_num(l3560_n_num, l3563_n_den)
                            t3569_ar = bn_add_slash(l3563_n_den, t3568_ar)
                            t3570_ar = bn_string_of_num(t3569_ar)
                            t3571_ar = t926_g(t3570_ar)
                            t3572_ar = t332_g(t3571_ar)
                            l3573_s_den = t924_g(t3572_ar)
                            t3574_ar = bn_num_of_int(1)
                            t3575_ifr = nothing
                            if (bn_eq_slash(l3563_n_den, t3574_ar))
                                t3575_ifr = ""
                            else
                                t3575_ifr = "."
                            end
                            t3576_ar = t3575_ifr
                            t3577_ar = ml_string_concat(t3576_ar, l3573_s_den)
                            t3578_ar = ml_string_concat(l3567_s_num, t3577_ar)
                            t3579_ar = ml_string_concat("#", t3578_ar)
                            t3565_ifr = ml_format_pp_print_string(t3333_a, t3579_ar)
                        end
                        t3558_ifr = t3565_ifr
                    end
    return t3558_ifr
end
end
            t3355_cell[] = (t3580_a) -> begin
    @nospecialize t3580_a
                return (t3581_a) -> begin
    @nospecialize t3581_a
                    return (t3582_a) -> begin
    @nospecialize t3582_a
                        t3583_bl = ml_neq(t3580_a, "_MATCH")
                        t3584_br = true
                        if !(t3583_bl)
                            t3585_ar = ((t632_g))(t3582_a)
                            t3584_br = ml_neq(t3585_ar, 2)
                        end
                        t3586_ifr = nothing
                        if (t3584_br)
                            t3586_ifr = t266_g(nothing)
                        else
                            t3587_ar = t332_g(t3582_a)
                            t3588_ar = t325_g(t3587_ar)
                            l3589_cls = ((t3308_cell[]))(t3588_ar)
                            t3590_ifr = nothing
                            if (ml_eq(t3581_a, 0))
                                t3590_ifr = nothing
                            else
                                t3590_ifr = ml_format_pp_print_string(t3333_a, "(")
                            end
                            t3591_disc = t3590_ifr
                            t3592_disc = ml_format_pp_open_hvbox(t3333_a, 0)
                            t3593_disc = ((((l3336_color_switch))(t2979_g))(t3333_a))("match ")
                            t3594_ar = t325_g(t3582_a)
                            t3595_disc = (((t3347_cell[]))(0))(t3594_ar)
                            t3596_disc = ((((l3336_color_switch))(t2979_g))(t3333_a))(" with")
                            t3597_disc = ml_format_pp_print_break(t3333_a, 1, 2)
                            t3598_disc = ((t3365_cell[]))(l3589_cls)
                            t3599_disc = ml_format_pp_close_box(t3333_a, nothing)
                            t3600_ifr = nothing
                            if (ml_eq(t3581_a, 0))
                                t3600_ifr = nothing
                            else
                                t3600_ifr = ml_format_pp_print_string(t3333_a, ")")
                            end
                            t3586_ifr = t3600_ifr
                        end
    return t3586_ifr
end
end
end
            t3356_cell[] = (t3601_a) -> begin
    @nospecialize t3601_a
                return (t3602_a) -> begin
    @nospecialize t3602_a
                    return (t3603_a) -> begin
    @nospecialize t3603_a
                        t3604_bl = ml_neq(t3601_a, "_FUNCTION")
                        t3605_br = true
                        if !(t3604_bl)
                            t3606_ar = ((t632_g))(t3603_a)
                            t3605_br = ml_neq(t3606_ar, 1)
                        end
                        t3607_ifr = nothing
                        if (t3605_br)
                            t3607_ifr = t266_g(nothing)
                        else
                            t3608_ar = t325_g(t3603_a)
                            l3609_cls = ((t3308_cell[]))(t3608_ar)
                            t3610_ifr = nothing
                            if (ml_eq(t3602_a, 0))
                                t3610_ifr = nothing
                            else
                                t3610_ifr = ml_format_pp_print_string(t3333_a, "(")
                            end
                            t3611_disc = t3610_ifr
                            t3612_disc = ml_format_pp_open_hvbox(t3333_a, 0)
                            t3613_disc = ((((l3336_color_switch))(t2979_g))(t3333_a))("function")
                            t3614_disc = ml_format_pp_print_break(t3333_a, 1, 2)
                            t3615_disc = ((t3365_cell[]))(l3609_cls)
                            t3616_disc = ml_format_pp_close_box(t3333_a, nothing)
                            t3617_ifr = nothing
                            if (ml_eq(t3602_a, 0))
                                t3617_ifr = nothing
                            else
                                t3617_ifr = ml_format_pp_print_string(t3333_a, ")")
                            end
                            t3607_ifr = t3617_ifr
                        end
    return t3607_ifr
end
end
end
            t3357_cell[] = (t3618_a) -> begin
    @nospecialize t3618_a
                return (t3619_a) -> begin
    @nospecialize t3619_a
                    return (t3620_a) -> begin
    @nospecialize t3620_a
                        return (t3621_a) -> begin
    @nospecialize t3621_a
                            t3622_bl = ml_neq(t3618_a, "COND")
                            t3623_br = true
                            if !(t3622_bl)
                                t3624_ar = ((t632_g))(t3621_a)
                                t3623_br = ml_neq(t3624_ar, 3)
                            end
                            t3625_ifr = nothing
                            if (t3623_br)
                                t3625_ifr = t266_g(nothing)
                            else
                                t3626_ifr = nothing
                                if (ml_eq(t3619_a, 0))
                                    t3626_ifr = nothing
                                else
                                    t3626_ifr = ml_format_pp_print_string(t3333_a, "(")
                                end
                                t3627_disc = t3626_ifr
                                t3628_disc = ml_format_pp_open_hvbox(t3333_a, -1)
                                t3629_lv = t522_g(l3331_pdest_cond, t3620_a)
                                l3630_ccls = getfield((t3629_lv), 1)
                                l3631_ecl = getfield((t3629_lv), 2)
                                t3632_ar = ((t632_g))(l3630_ccls)
                                t3633_ifr = nothing
                                if (ml_le(t3632_ar, 4))
                                    t3634_disc = ((((l3336_color_switch))(t2979_g))(t3333_a))("if ")
                                    t3635_ar = t325_g(t3621_a)
                                    t3636_disc = (((t3347_cell[]))(0))(t3635_ar)
                                    t3637_disc = ml_format_pp_print_break(t3333_a, 0, 0)
                                    t3638_disc = ((((l3336_color_switch))(t2979_g))(t3333_a))(" then ")
                                    t3639_ar = t332_g(t3621_a)
                                    t3640_ar = t325_g(t3639_ar)
                                    t3641_disc = (((t3347_cell[]))(0))(t3640_ar)
                                    t3642_disc = ml_format_pp_print_break(t3333_a, 0, 0)
                                    t3643_disc = ((((l3336_color_switch))(t2979_g))(t3333_a))(" else ")
                                    t3644_ar = t332_g(t3621_a)
                                    t3645_ar = t332_g(t3644_ar)
                                    t3646_ar = t325_g(t3645_ar)
                                    t3633_ifr = (((t3347_cell[]))(0))(t3646_ar)
                                else
                                    t3647_disc = ((((l3336_color_switch))(t2979_g))(t3333_a))("if ")
                                    t3648_ar = t325_g(l3630_ccls)
                                    t3649_ar = ml_fst(t3648_ar)
                                    t3650_disc = (((t3347_cell[]))(0))(t3649_ar)
                                    t3651_disc = ((((l3336_color_switch))(t2979_g))(t3333_a))(" then ")
                                    t3652_ar = t325_g(l3630_ccls)
                                    t3653_ar = ml_snd(t3652_ar)
                                    t3654_disc = (((t3347_cell[]))(0))(t3653_ar)
                                    t3655_disc = ml_format_pp_print_break(t3333_a, 0, 0)
                                    t3656_ar = t332_g(l3630_ccls)
                                    t3664_disc = t878_g((t3657_a) -> begin
    @nospecialize t3657_a
                                        l3658_i = getfield((t3657_a), 1)
                                        l3659_t = getfield((t3657_a), 2)
                                        t3660_disc = ((((l3336_color_switch))(t2979_g))(t3333_a))(" else if ")
                                        t3661_disc = (((t3347_cell[]))(0))(l3658_i)
                                        t3662_disc = ((((l3336_color_switch))(t2979_g))(t3333_a))(" then ")
                                        t3663_disc = (((t3347_cell[]))(0))(l3659_t)
    return ml_format_pp_print_break(t3333_a, 0, 0)
end, t3656_ar)
                                    t3665_disc = ((((l3336_color_switch))(t2979_g))(t3333_a))(" else ")
                                    t3633_ifr = (((t3347_cell[]))(0))(l3631_ecl)
                                end
                                t3666_disc = t3633_ifr
                                t3667_disc = ml_format_pp_close_box(t3333_a, nothing)
                                t3668_ifr = nothing
                                if (ml_eq(t3619_a, 0))
                                    t3668_ifr = nothing
                                else
                                    t3668_ifr = ml_format_pp_print_string(t3333_a, ")")
                                end
                                t3625_ifr = t3668_ifr
                            end
    return t3625_ifr
end
end
end
end
            t3358_cell[] = (t3669_a) -> begin
    @nospecialize t3669_a
                return (t3670_a) -> begin
    @nospecialize t3670_a
                    return (t3671_a) -> begin
    @nospecialize t3671_a
                        t3672_bl = ((t2859_g))(t3669_a)
                        t3673_br = false
                        if t3672_bl
                            t3674_ar = ((t632_g))(t3671_a)
                            t3673_br = ml_eq(t3674_ar, 1)
                        end
                        t3675_ar = t3673_br
                        t3676_ifr = nothing
                        if (ml_not(t3675_ar))
                            t3676_ifr = t266_g(nothing)
                        else
                            t3677_ifr = nothing
                            if (ml_eq(t3670_a, 1000))
                                t3677_ifr = ml_format_pp_print_string(t3333_a, "(")
                            end
                            t3678_disc = t3677_ifr
                            t3679_disc = ((((l3336_color_switch))(t2982_g))(t3333_a))(t3669_a)
                            t3680_bl = ((t2800_g))(t3669_a)
                            t3681_br = true
                            if !(t3680_bl)
                                t3682_bl = ml_eq(t3669_a, "--")
                                t3683_br = false
                                if t3682_bl
                                    t3684_ar = ((t632_g))(t3671_a)
                                    t3685_bl = ml_eq(t3684_ar, 1)
                                    t3686_br = false
                                    if t3685_bl
                                        t3687_tryr = nothing
                                        try
                                            t3689_ar = t325_g(t3671_a)
                                            t3690_lv = dest_comb(t3689_ar)
                                            l3691_l = getfield((t3690_lv), 1)
                                            l3692_s0 = t2919_g(l3691_l)
                                            l3693_ty0 = type_of(l3691_l)
                                            t3694_ar = ((l3204_reverse_interface))((l3692_s0, l3693_ty0))
                                            t3695_bl = ml_eq(t3694_ar, "--")
                                            t3696_br = true
                                            if !(t3695_bl)
                                                t3697_ar = dest_const(l3691_l)
                                                t3698_ar = ml_fst(t3697_ar)
                                                t3696_br = t764_g(t3698_ar, PCons("real_of_num", PCons("int_of_num", NIL)))
                                            end
                                            t3687_tryr = t3696_br
                                        catch t3699_exn
                                            if !(t3699_exn isa MLException); rethrow(); end
                                            t3688_tryd = false
                                            if !t3688_tryd
                                                if ((t3699_exn) isa HolError)
                                                    t3687_tryr = false
                                                    t3688_tryd = true
                                                end
                                            end
                                            if !t3688_tryd; rethrow(); end
                                        end
                                        t3686_br = t3687_tryr
                                    end
                                    t3683_br = t3686_br
                                end
                                t3700_bl = t3683_br
                                t3701_br = true
                                if !(t3700_bl)
                                    t3702_bl = ml_eq(t3669_a, "~")
                                    t3703_br = false
                                    if t3702_bl
                                        t3704_ar = ((t632_g))(t3671_a)
                                        t3705_bl = ml_eq(t3704_ar, 1)
                                        t3706_br = false
                                        if t3705_bl
                                            t3707_ar = t325_g(t3671_a)
                                            t3706_br = t2153_g(t3707_ar)
                                        end
                                        t3703_br = t3706_br
                                    end
                                    t3701_br = t3703_br
                                end
                                t3681_br = t3701_br
                            end
                            t3708_ifr = nothing
                            if (t3681_br)
                                t3708_ifr = ml_format_pp_print_string(t3333_a, " ")
                            end
                            t3709_disc = t3708_ifr
                            t3710_ar = t325_g(t3671_a)
                            t3711_disc = (((t3347_cell[]))(999))(t3710_ar)
                            t3712_ifr = nothing
                            if (ml_eq(t3670_a, 1000))
                                t3712_ifr = ml_format_pp_print_string(t3333_a, ")")
                            end
                            t3676_ifr = t3712_ifr
                        end
    return t3676_ifr
end
end
end
            t3359_cell[] = (t3713_a) -> begin
    @nospecialize t3713_a
                return (t3714_a) -> begin
    @nospecialize t3714_a
                    return (t3715_a) -> begin
    @nospecialize t3715_a
                        return (t3716_a) -> begin
    @nospecialize t3716_a
                            t3717_bl = ((t2839_g))(t3713_a)
                            t3718_br = false
                            if t3717_bl
                                t3719_ar = ((t632_g))(t3716_a)
                                t3720_bl = ml_eq(t3719_ar, 1)
                                t3721_br = false
                                if t3720_bl
                                    t3722_ar = t325_g(t3716_a)
                                    t3721_br = ((t2237_g))(t3722_ar)
                                end
                                t3718_br = t3721_br
                            end
                            t3723_ar = t3718_br
                            t3724_ifr = nothing
                            if (ml_not(t3723_ar))
                                t3724_ifr = t266_g(nothing)
                            else
                                t3724_ifr = (((t3364_cell[]))(t3714_a))(t3715_a)
                            end
    return t3724_ifr
end
end
end
end
            t3360_cell[] = (t3725_a) -> begin
    @nospecialize t3725_a
                return (t3726_a) -> begin
    @nospecialize t3726_a
                    return (t3727_a) -> begin
    @nospecialize t3727_a
                        return (t3728_a) -> begin
    @nospecialize t3728_a
                            return (t3729_a) -> begin
    @nospecialize t3729_a
                                t3730_ar = ((t632_g))(t3729_a)
                                t3731_bl = ml_neq(t3730_ar, 2)
                                t3732_br = true
                                if !(t3731_bl)
                                    t3733_ar = t416_g(t2906_g, t3725_a)
                                    t3732_br = ml_not(t3733_ar)
                                end
                                t3734_ifr = nothing
                                if (t3732_br)
                                    t3734_ifr = t266_g(nothing)
                                else
                                    t3735_ifr = nothing
                                    if (((l3233_ARIGHT))(t3725_a))
                                        t3736_ar = ((l3227_DEST_BINARY))(t3728_a)
                                        t3737_lv = t522_g(t3736_ar, t3727_a)
                                        l3738_tms = getfield((t3737_lv), 1)
                                        l3739_tmt = getfield((t3737_lv), 2)
                                        t3735_ifr = ml_append_list(l3738_tms, PCons(l3739_tmt, NIL))
                                    else
                                        t3740_ar = ((l3227_DEST_BINARY))(t3728_a)
                                        t3741_lv = (((t536_g))(t3740_ar))(t3727_a)
                                        l3742_tmt = getfield((t3741_lv), 1)
                                        l3743_tms = getfield((t3741_lv), 2)
                                        t3735_ifr = PCons(l3742_tmt, l3743_tms)
                                    end
                                    l3744_bargs = t3735_ifr
                                    t3745_ar = ((t2906_g))(t3725_a)
                                    l3746_newprec = ml_fst(t3745_ar)
                                    t3747_ifr = nothing
                                    if (ml_le(l3746_newprec, t3726_a))
                                        t3748_disc = ml_format_pp_open_hvbox(t3333_a, 1)
                                        t3747_ifr = ml_format_pp_print_string(t3333_a, "(")
                                    else
                                        t3747_ifr = ml_format_pp_open_hvbox(t3333_a, 0)
                                    end
                                    t3749_disc = t3747_ifr
                                    t3750_ar = t325_g(l3744_bargs)
                                    t3751_disc = (((t3347_cell[]))(l3746_newprec))(t3750_ar)
                                    t3752_ar = t332_g(l3744_bargs)
                                    t3765_disc = t878_g((t3753_a) -> begin
    @nospecialize t3753_a
                                        t3754_ar = ml_deref(t2913_g)
                                        t3755_ifr = nothing
                                        if (t764_g(t3725_a, t3754_ar))
                                            t3755_ifr = nothing
                                        else
                                            t3756_ar = ml_deref(t2914_g)
                                            t3757_ifr = nothing
                                            if (t764_g(t3725_a, t3756_ar))
                                                t3757_ifr = ml_format_pp_print_break(t3333_a, 1, 0)
                                            else
                                                t3757_ifr = ml_format_pp_print_string(t3333_a, " ")
                                            end
                                            t3755_ifr = t3757_ifr
                                        end
                                        t3758_disc = t3755_ifr
                                        t3759_disc = ((((l3336_color_switch))(t2981_g))(t3333_a))(t3725_a)
                                        t3760_ar = ml_deref(t2913_g)
                                        t3761_ifr = nothing
                                        if (t764_g(t3725_a, t3760_ar))
                                            t3761_ifr = ml_format_pp_print_break(t3333_a, 0, 0)
                                        else
                                            t3762_ar = ml_deref(t2914_g)
                                            t3763_ifr = nothing
                                            if (t764_g(t3725_a, t3762_ar))
                                                t3763_ifr = ml_format_pp_print_string(t3333_a, " ")
                                            else
                                                t3763_ifr = ml_format_pp_print_break(t3333_a, 1, 0)
                                            end
                                            t3761_ifr = t3763_ifr
                                        end
                                        t3764_disc = t3761_ifr
    return (((t3347_cell[]))(l3746_newprec))(t3753_a)
end, t3752_ar)
                                    t3766_ifr = nothing
                                    if (ml_le(l3746_newprec, t3726_a))
                                        t3766_ifr = ml_format_pp_print_string(t3333_a, ")")
                                    end
                                    t3767_disc = t3766_ifr
                                    t3734_ifr = ml_format_pp_close_box(t3333_a, nothing)
                                end
    return t3734_ifr
end
end
end
end
end
            t3361_cell[] = (t3768_a) -> begin
    @nospecialize t3768_a
                return (t3769_a) -> begin
    @nospecialize t3769_a
                    t3770_bl = ((t2839_g))(t3769_a)
                    t3771_br = true
                    if !(t3770_bl)
                        t3772_bl = t416_g(t2906_g, t3769_a)
                        t3773_br = true
                        if !(t3772_bl)
                            t3773_br = ((t2859_g))(t3769_a)
                        end
                        t3771_br = t3773_br
                    end
                    t3774_ifr = nothing
                    if (t3771_br)
                        t3775_ar = ml_string_concat(t3769_a, ")")
                        t3774_ifr = ml_string_concat("(", t3775_ar)
                    else
                        t3774_ifr = t3769_a
                    end
                    l3776_s_ = t3774_ifr
                    t3777_cell = MLRef(nothing)
                    t3777_cell[] = (t3778_a) -> begin
    @nospecialize t3778_a
                        t3779_ifr = nothing
                        if (is_vartype(t3778_a))
                            t3780_ar = dest_vartype(t3778_a)
                            t3781_ar = ml_string_get_char(t3780_ar, 0)
                            t3779_ifr = ml_eq(t3781_ar, UInt8(63))
                        else
                            t3782_ar = dest_type(t3778_a)
                            t3783_ar = ml_snd(t3782_ar)
                            t3779_ifr = ml_list_exists(t3777_cell[], t3783_ar)
                        end
    return t3779_ifr
end
                    t3784_ar = ml_deref(t2918_g)
                    t3785_bl = ml_eq(t3784_ar, 2)
                    t3786_br = true
                    if !(t3785_bl)
                        t3787_ar = ml_deref(t2918_g)
                        t3788_bl = ml_eq(t3787_ar, 1)
                        t3789_br = false
                        if t3788_bl
                            t3790_ar = type_of(t3768_a)
                            t3789_br = ((t3777_cell[]))(t3790_ar)
                        end
                        t3786_br = t3789_br
                    end
                    t3791_ifr = nothing
                    if (t3786_br)
                        t3792_disc = ml_format_pp_open_box(t3333_a, 0)
                        t3793_disc = ml_format_pp_print_string(t3333_a, "(")
                        t3794_ifr = nothing
                        if (is_const(t3768_a))
                            t3794_ifr = ((((l3336_color_switch))(t2978_g))(t3333_a))(l3776_s_)
                        else
                            t3794_ifr = ml_format_pp_print_string(t3333_a, l3776_s_)
                        end
                        t3795_disc = t3794_ifr
                        t3796_ar = ml_string_length(l3776_s_)
                        t3797_bl = ml_gt(t3796_ar, 0)
                        t3798_br = false
                        if t3797_bl
                            t3799_ar = ml_string_length(l3776_s_)
                            t3800_ar = ml_isub(t3799_ar, 1)
                            t3801_ar = ml_string_sub(l3776_s_, t3800_ar, 1)
                            t3798_br = ((t2797_g))(t3801_ar)
                        end
                        t3802_ifr = nothing
                        if (t3798_br)
                            t3802_ifr = ml_format_pp_print_string(t3333_a, " ")
                        end
                        t3803_disc = t3802_ifr
                        t3804_disc = ml_format_pp_print_string(t3333_a, ":")
                        t3805_ar = type_of(t3768_a)
                        t3806_ifr = nothing
                        if (t3332_a)
                            t3806_ifr = t3140_g
                        else
                            t3806_ifr = t3054_g
                        end
                        t3807_fn = t3806_ifr
                        t3808_disc = (((t3807_fn))(t3333_a))(t3805_ar)
                        t3809_disc = ml_format_pp_print_string(t3333_a, ")")
                        t3791_ifr = ml_format_pp_close_box(t3333_a, nothing)
                    else
                        t3810_ifr = nothing
                        if (is_const(t3768_a))
                            t3810_ifr = ((((l3336_color_switch))(t2978_g))(t3333_a))(l3776_s_)
                        else
                            t3810_ifr = ml_format_pp_print_string(t3333_a, l3776_s_)
                        end
                        t3791_ifr = t3810_ifr
                    end
    return t3791_ifr
end
end
            t3362_cell[] = (t3811_a) -> begin
    @nospecialize t3811_a
                return (t3812_a) -> begin
    @nospecialize t3812_a
                    t3813_lv = dest_comb(t3812_a)
                    l3814_l = getfield((t3813_lv), 1)
                    l3815_r = getfield((t3813_lv), 2)
                    t3816_disc = ml_format_pp_open_hvbox(t3333_a, 0)
                    t3817_ifr = nothing
                    if (ml_eq(t3811_a, 1000))
                        t3817_ifr = ml_format_pp_print_string(t3333_a, "(")
                    end
                    t3818_disc = t3817_ifr
                    t3819_disc = (((t3347_cell[]))(999))(l3814_l)
                    t3820_tryr = nothing
                    try
                        t3822_ar = dest_const(l3814_l)
                        t3823_ar = ml_fst(t3822_ar)
                        t3820_tryr = t764_g(t3823_ar, PCons("real_of_num", PCons("int_of_num", NIL)))
                    catch t3824_exn
                        if !(t3824_exn isa MLException); rethrow(); end
                        t3821_tryd = false
                        if !t3821_tryd
                            if ((t3824_exn) isa HolError)
                                t3820_tryr = false
                                t3821_tryd = true
                            end
                        end
                        if !t3821_tryd; rethrow(); end
                    end
                    t3825_ifr = nothing
                    if (t3820_tryr)
                        t3825_ifr = nothing
                    else
                        t3825_ifr = ml_format_pp_print_space(t3333_a, nothing)
                    end
                    t3826_disc = t3825_ifr
                    t3827_disc = (((t3347_cell[]))(1000))(l3815_r)
                    t3828_ifr = nothing
                    if (ml_eq(t3811_a, 1000))
                        t3828_ifr = ml_format_pp_print_string(t3333_a, ")")
                    end
                    t3829_disc = t3828_ifr
    return ml_format_pp_close_box(t3333_a, nothing)
end
end
            t3363_cell[] = (t3830_a) -> begin
    @nospecialize t3830_a
                return (t3831_a) -> begin
    @nospecialize t3831_a
                    return (t3832_a) -> begin
    @nospecialize t3832_a
                        return (t3833_a) -> begin
    @nospecialize t3833_a
                            t3834_ifr = nothing
                            if (ml_eq(t3833_a, NIL))
                                t3834_ifr = nothing
                            else
                                t3835_ar = t325_g(t3833_a)
                                t3836_disc = (((t3347_cell[]))(t3832_a))(t3835_ar)
                                l3837_ttms = t332_g(t3833_a)
                                t3838_ifr = nothing
                                if (ml_eq(l3837_ttms, NIL))
                                    t3838_ifr = nothing
                                else
                                    t3839_disc = ml_format_pp_print_string(t3333_a, t3831_a)
                                    t3840_ifr = nothing
                                    if (t3830_a)
                                        t3840_ifr = ml_format_pp_print_space(t3333_a, nothing)
                                    end
                                    t3841_disc = t3840_ifr
                                    t3838_ifr = (((((t3363_cell[]))(t3830_a))(t3831_a))(t3832_a))(l3837_ttms)
                                end
                                t3834_ifr = t3838_ifr
                            end
    return t3834_ifr
end
end
end
end
            t3364_cell[] = (t3842_a) -> begin
    @nospecialize t3842_a
                return (t3843_a) -> begin
    @nospecialize t3843_a
                    l3844_absf = ((t2237_g))(t3843_a)
                    t3845_ifr = nothing
                    if (l3844_absf)
                        t3845_ifr = ("\\", "\\")
                    else
                        l3846_bt = rator(t3843_a)
                        l3847_sn = t2919_g(l3846_bt)
                        t3848_tp = type_of(l3846_bt)
                        t3849_ar = (l3847_sn, t3848_tp)
                        t3850_tp = ((l3204_reverse_interface))(t3849_ar)
                        t3845_ifr = (l3847_sn, t3850_tp)
                    end
                    t3851_lv = t3845_ifr
                    l3852_s = getfield((t3851_lv), 1)
                    l3853_s_ = getfield((t3851_lv), 2)
                    t3854_cell = MLRef(nothing)
                    t3854_cell[] = (t3855_a) -> begin
    @nospecialize t3855_a
                        t3856_ifr = nothing
                        if (l3844_absf)
                            t3857_ifr = nothing
                            if (is_abs(t3855_a))
                                t3858_lv = dest_abs(t3855_a)
                                l3859_v = getfield((t3858_lv), 1)
                                l3860_t = getfield((t3858_lv), 2)
                                t3861_lv = ((t3854_cell[]))(l3860_t)
                                l3862_vs = getfield((t3861_lv), 1)
                                l3863_bod = getfield((t3861_lv), 2)
                                t3857_ifr = (PCons((false, l3859_v), l3862_vs), l3863_bod)
                            else
                                t3864_ifr = nothing
                                if (((t2237_g))(t3855_a))
                                    t3865_lv = ((t2216_g))(t3855_a)
                                    l3866_v = getfield((t3865_lv), 1)
                                    l3867_t = getfield((t3865_lv), 2)
                                    t3868_lv = ((t3854_cell[]))(l3867_t)
                                    l3869_vs = getfield((t3868_lv), 1)
                                    l3870_bod = getfield((t3868_lv), 2)
                                    t3864_ifr = (PCons((true, l3866_v), l3869_vs), l3870_bod)
                                else
                                    t3864_ifr = (NIL, t3855_a)
                                end
                                t3857_ifr = t3864_ifr
                            end
                            t3856_ifr = t3857_ifr
                        else
                            t3871_bl = is_comb(t3855_a)
                            t3872_br = false
                            if t3871_bl
                                t3873_ar = rator(t3855_a)
                                t3874_ar = t2919_g(t3873_ar)
                                t3872_br = ml_eq(t3874_ar, l3852_s)
                            end
                            t3875_ifr = nothing
                            if (t3872_br)
                                t3876_ar = rand(t3855_a)
                                t3877_ifr = nothing
                                if (is_abs(t3876_ar))
                                    t3878_ar = rand(t3855_a)
                                    t3879_lv = dest_abs(t3878_ar)
                                    l3880_v = getfield((t3879_lv), 1)
                                    l3881_t = getfield((t3879_lv), 2)
                                    t3882_lv = ((t3854_cell[]))(l3881_t)
                                    l3883_vs = getfield((t3882_lv), 1)
                                    l3884_bod = getfield((t3882_lv), 2)
                                    t3877_ifr = (PCons((false, l3880_v), l3883_vs), l3884_bod)
                                else
                                    t3885_ar = rand(t3855_a)
                                    t3886_ifr = nothing
                                    if (((t2237_g))(t3885_ar))
                                        t3887_ar = rand(t3855_a)
                                        t3888_lv = ((t2216_g))(t3887_ar)
                                        l3889_v = getfield((t3888_lv), 1)
                                        l3890_t = getfield((t3888_lv), 2)
                                        t3891_lv = ((t3854_cell[]))(l3890_t)
                                        l3892_vs = getfield((t3891_lv), 1)
                                        l3893_bod = getfield((t3891_lv), 2)
                                        t3886_ifr = (PCons((true, l3889_v), l3892_vs), l3893_bod)
                                    else
                                        t3886_ifr = (NIL, t3855_a)
                                    end
                                    t3877_ifr = t3886_ifr
                                end
                                t3875_ifr = t3877_ifr
                            else
                                t3875_ifr = (NIL, t3855_a)
                            end
                            t3856_ifr = t3875_ifr
                        end
    return t3856_ifr
end
                    t3894_lv = ((t3854_cell[]))(t3843_a)
                    l3895_vs = getfield((t3894_lv), 1)
                    l3896_bod = getfield((t3894_lv), 2)
                    t3897_ifr = nothing
                    if (ml_eq(t3842_a, 0))
                        t3897_ifr = ml_format_pp_open_hvbox(t3333_a, 4)
                    else
                        t3898_disc = ml_format_pp_open_hvbox(t3333_a, 5)
                        t3897_ifr = ml_format_pp_print_string(t3333_a, "(")
                    end
                    t3899_disc = t3897_ifr
                    t3900_disc = ((((l3336_color_switch))(t2980_g))(t3333_a))(l3853_s_)
                    t3901_ifr = nothing
                    if (((t2800_g))(l3853_s_))
                        t3901_ifr = ml_format_pp_print_string(t3333_a, " ")
                    end
                    t3902_disc = t3901_ifr
                    t3903_ar = t358_g(l3895_vs)
                    t3912_disc = t878_g((t3904_a) -> begin
    @nospecialize t3904_a
                        l3905_b = getfield((t3904_a), 1)
                        l3906_x = getfield((t3904_a), 2)
                        t3907_ifr = nothing
                        if (l3905_b)
                            t3907_ifr = ml_format_pp_print_string(t3333_a, "(")
                        end
                        t3908_disc = t3907_ifr
                        t3909_disc = (((t3347_cell[]))(0))(l3906_x)
                        t3910_ifr = nothing
                        if (l3905_b)
                            t3910_ifr = ml_format_pp_print_string(t3333_a, ")")
                        end
                        t3911_disc = t3910_ifr
    return ml_format_pp_print_string(t3333_a, " ")
end, t3903_ar)
                    t3913_ar = t350_g(l3895_vs)
                    t3914_ifr = nothing
                    if (ml_fst(t3913_ar))
                        t3914_ifr = ml_format_pp_print_string(t3333_a, "(")
                    end
                    t3915_disc = t3914_ifr
                    t3916_ar = t350_g(l3895_vs)
                    t3917_ar = ml_snd(t3916_ar)
                    t3918_disc = (((t3347_cell[]))(0))(t3917_ar)
                    t3919_ar = t350_g(l3895_vs)
                    t3920_ifr = nothing
                    if (ml_fst(t3919_ar))
                        t3920_ifr = ml_format_pp_print_string(t3333_a, ")")
                    end
                    t3921_disc = t3920_ifr
                    t3922_disc = ml_format_pp_print_string(t3333_a, ".")
                    t3923_disc = ml_format_pp_print_space(t3333_a, nothing)
                    t3924_disc = (((t3347_cell[]))(0))(l3896_bod)
                    t3925_ifr = nothing
                    if (ml_eq(t3842_a, 0))
                        t3925_ifr = nothing
                    else
                        t3925_ifr = ml_format_pp_print_string(t3333_a, ")")
                    end
                    t3926_disc = t3925_ifr
    return ml_format_pp_close_box(t3333_a, nothing)
end
end
            t3365_cell[] = (t3927_a) -> begin
    @nospecialize t3927_a
                t3928_scrut = t3927_a
                t3929_m = nothing
                t3930_md = false
                if !t3930_md
                    l3931_c = nothing
                    if (((t3928_scrut) isa PCons) && ((getfield((t3928_scrut), :tail)) isa PNil))
                        l3931_c = getfield((t3928_scrut), :head)
                        t3929_m = ((t3366_cell[]))(l3931_c)
                        t3930_md = true
                    end
                end
                if !t3930_md
                    l3933_c = nothing
                    l3932_cs = nothing
                    if ((t3928_scrut) isa PCons)
                        l3933_c = getfield((t3928_scrut), :head)
                        l3932_cs = getfield((t3928_scrut), :tail)
                        t3934_disc = ((t3366_cell[]))(l3933_c)
                        t3935_disc = ml_format_pp_print_break(t3333_a, 1, 0)
                        t3936_disc = ml_format_pp_print_string(t3333_a, "| ")
                        t3929_m = ((t3365_cell[]))(l3932_cs)
                        t3930_md = true
                    end
                end
                if !t3930_md
                    throw(Match_failure("printer.ml", 662, 6))
                end
    return t3929_m
end
            t3366_cell[] = (t3937_a) -> begin
    @nospecialize t3937_a
                t3938_scrut = t3937_a
                t3939_m = nothing
                t3940_md = false
                if !t3940_md
                    l3943_p = nothing
                    l3942_g = nothing
                    l3941_r = nothing
                    if (((t3938_scrut) isa PCons) && (((getfield((t3938_scrut), :tail)) isa PCons) && (((getfield((getfield((t3938_scrut), :tail)), :tail)) isa PCons) && ((getfield((getfield((getfield((t3938_scrut), :tail)), :tail)), :tail)) isa PNil))))
                        l3943_p = getfield((t3938_scrut), :head)
                        l3942_g = getfield((getfield((t3938_scrut), :tail)), :head)
                        l3941_r = getfield((getfield((getfield((t3938_scrut), :tail)), :tail)), :head)
                        t3944_disc = (((t3347_cell[]))(1))(l3943_p)
                        t3945_disc = ml_format_pp_print_string(t3333_a, " when ")
                        t3946_disc = (((t3347_cell[]))(1))(l3942_g)
                        t3947_disc = ml_format_pp_print_string(t3333_a, " -> ")
                        t3939_m = (((t3347_cell[]))(1))(l3941_r)
                        t3940_md = true
                    end
                end
                if !t3940_md
                    l3949_p = nothing
                    l3948_r = nothing
                    if (((t3938_scrut) isa PCons) && (((getfield((t3938_scrut), :tail)) isa PCons) && ((getfield((getfield((t3938_scrut), :tail)), :tail)) isa PNil)))
                        l3949_p = getfield((t3938_scrut), :head)
                        l3948_r = getfield((getfield((t3938_scrut), :tail)), :head)
                        t3950_disc = (((t3347_cell[]))(1))(l3949_p)
                        t3951_disc = ml_format_pp_print_string(t3333_a, " -> ")
                        t3939_m = (((t3347_cell[]))(1))(l3948_r)
                        t3940_md = true
                    end
                end
                if !t3940_md
                    throw(Match_failure("printer.ml", 669, 6))
                end
    return t3939_m
end
    return ((t3347_cell[]))(0)
end
end
    t3953_tp = ((l3952_print_colored_term))(true)
    t3954_tp = ((l3952_print_colored_term))(false)
    t3955_lv = (t3954_tp, t3953_tp)
    l3956_pp_print_term = getfield((t3955_lv), 1)
    l3957_pp_print_colored_term = getfield((t3955_lv), 2)
    (l3956_pp_print_term, l3957_pp_print_colored_term)
end
const t3958_g = getfield(t3186_initres, 1)
const t3959_g = getfield(t3186_initres, 2)
# source printer.ml:686:128001
const t3960_initres = let
    l3968_fn = (t3961_a) -> begin
    @nospecialize t3961_a
        return (t3962_a) -> begin
    @nospecialize t3962_a
            return (t3963_a) -> begin
    @nospecialize t3963_a
                t3964_disc = ml_format_pp_print_string(t3962_a, "`")
                t3965_ifr = nothing
                if (t3961_a)
                    t3965_ifr = t3959_g
                else
                    t3965_ifr = t3958_g
                end
                t3966_fn = t3965_ifr
                t3967_disc = (((t3966_fn))(t3962_a))(t3963_a)
    return ml_format_pp_print_string(t3962_a, "`")
end
end
end
    t3969_tp = ((l3968_fn))(true)
    t3970_tp = ((l3968_fn))(false)
    t3971_lv = (t3970_tp, t3969_tp)
    l3972_pp_print_qterm = getfield((t3971_lv), 1)
    l3973_pp_print_colored_qterm = getfield((t3971_lv), 2)
    (l3972_pp_print_qterm, l3973_pp_print_colored_qterm)
end
const t3974_g = getfield(t3960_initres, 1)
const t3975_g = getfield(t3960_initres, 2)
# source printer.ml:697:128471
const t3976_initres = let
    l4003_fn = (t3977_a) -> begin
    @nospecialize t3977_a
        return (t3978_a) -> begin
    @nospecialize t3978_a
            return (t3979_a) -> begin
    @nospecialize t3979_a
                t3980_lv = dest_thm(t3979_a)
                l3981_asl = getfield((t3980_lv), 1)
                l3982_tm = getfield((t3980_lv), 2)
                t3983_ar = ml_eq(l3981_asl, NIL)
                t3984_ifr = nothing
                if (ml_not(t3983_ar))
                    t3985_ifr = nothing
                    if (ml_deref(t2917_g))
                        t3986_ar = t325_g(l3981_asl)
                        t3987_ifr = nothing
                        if (t3977_a)
                            t3987_ifr = t3959_g
                        else
                            t3987_ifr = t3958_g
                        end
                        t3988_fn = t3987_ifr
                        t3989_disc = (((t3988_fn))(t3978_a))(t3986_ar)
                        t3990_ar = t332_g(l3981_asl)
                        t3985_ifr = t878_g((t3991_a) -> begin
    @nospecialize t3991_a
                            t3992_disc = ml_format_pp_print_string(t3978_a, ",")
                            t3993_disc = ml_format_pp_print_space(t3978_a, nothing)
                            t3994_ifr = nothing
                            if (t3977_a)
                                t3994_ifr = t3959_g
                            else
                                t3994_ifr = t3958_g
                            end
                            t3995_fn = t3994_ifr
    return (((t3995_fn))(t3978_a))(t3991_a)
end, t3990_ar)
                    else
                        t3985_ifr = ml_format_pp_print_string(t3978_a, "...")
                    end
                    t3996_disc = t3985_ifr
                    t3984_ifr = ml_format_pp_print_space(t3978_a, nothing)
                end
                t3997_disc = t3984_ifr
                t3998_disc = ml_format_pp_open_hbox(t3978_a, nothing)
                t3999_disc = ml_format_pp_print_string(t3978_a, "|- ")
                t4000_ifr = nothing
                if (t3977_a)
                    t4000_ifr = t3959_g
                else
                    t4000_ifr = t3958_g
                end
                t4001_fn = t4000_ifr
                t4002_disc = (((t4001_fn))(t3978_a))(l3982_tm)
    return ml_format_pp_close_box(t3978_a, nothing)
end
end
end
    t4004_tp = ((l4003_fn))(true)
    t4005_tp = ((l4003_fn))(false)
    t4006_lv = (t4005_tp, t4004_tp)
    l4007_pp_print_thm = getfield((t4006_lv), 1)
    l4008_pp_print_colored_thm = getfield((t4006_lv), 2)
    (l4007_pp_print_thm, l4008_pp_print_colored_thm)
end
const t4009_g = getfield(t3976_initres, 1)
const t4010_g = getfield(t3976_initres, 2)
# source printer.ml:724:129440
const t4011_g = let
    ((t3054_g))(ml_format_std_formatter())
end
# source printer.ml:725:129487
const t4012_g = let
    ((t3055_g))(ml_format_std_formatter())
end
# source printer.ml:726:129536
const t4013_g = let
    ((t3958_g))(ml_format_std_formatter())
end
# source printer.ml:727:129583
const t4014_g = let
    ((t3974_g))(ml_format_std_formatter())
end
# source printer.ml:728:129632
const t4015_g = let
    ((t4009_g))(ml_format_std_formatter())
end
# source printer.ml:734:129919
function t4016_g(t4017_a)
    @nospecialize t4017_a
    l4018_buf = ml_buffer_create(16)
    l4019_fmt = ml_format_formatter_of_buffer(l4018_buf)
    t4020_scrut = ml_format_pp_set_max_boxes(l4019_fmt, 100)
    t4021_m = nothing
    t4022_md = false
    if !t4022_md
        l4023_print = ((t4017_a))(l4019_fmt)
        l4024_flush = ((ml_curried(ml_format_pp_print_flush, 2)))(l4019_fmt)
        t4021_m = (t4025_a) -> begin
    @nospecialize t4025_a
            t4026_ar = ml_format_get_margin(nothing)
            t4027_scrut = ml_format_pp_set_margin(l4019_fmt, t4026_ar)
            t4028_m = nothing
            t4029_md = false
            if !t4029_md
                t4030_scrut = ((l4023_print))(t4025_a)
                t4031_m = nothing
                t4032_md = false
                if !t4032_md
                    t4033_scrut = ((l4024_flush))(nothing)
                    t4034_m = nothing
                    t4035_md = false
                    if !t4035_md
                        l4036_s = ml_buffer_contents(l4018_buf)
                        t4037_scrut = ml_buffer_reset(l4018_buf)
                        t4038_m = nothing
                        t4039_md = false
                        if !t4039_md
                            t4038_m = l4036_s
                            t4039_md = true
                        end
                        if !t4039_md
                            throw(Match_failure("printer.ml", 745, 4))
                        end
                        t4034_m = t4038_m
                        t4035_md = true
                    end
                    if !t4035_md
                        throw(Match_failure("printer.ml", 743, 4))
                    end
                    t4031_m = t4034_m
                    t4032_md = true
                end
                if !t4032_md
                    throw(Match_failure("printer.ml", 742, 4))
                end
                t4028_m = t4031_m
                t4029_md = true
            end
            if !t4029_md
                throw(Match_failure("printer.ml", 741, 4))
            end
    return t4028_m
end
        t4022_md = true
    end
    if !t4022_md
        throw(Match_failure("printer.ml", 737, 2))
    end
    return t4021_m
end
# source printer.ml:748:130311
const t4040_g = let
    t4016_g(t3054_g)
end
# source printer.ml:749:130364
const t4041_g = let
    t4016_g(t3958_g)
end
# source printer.ml:750:130417
const t4042_g = let
    t4016_g(t4009_g)
end
# source printer.ml:760:131030
const t4043_g = let
    t4044_cell = MLRef(nothing)
    t4044_cell[] = (t4045_a) -> begin
    @nospecialize t4045_a
        return (t4046_a) -> begin
    @nospecialize t4046_a
            t4047_ifr = nothing
            if (ml_le(t4046_a, 0))
                t4047_ifr = t4046_a
            else
                t4048_scrut = t4045_a
                t4049_m = nothing
                t4050_md = false
                if !t4050_md
                    l4051_l = nothing
                    l4052_r = nothing
                    if ((t4048_scrut) isa Application)
                        l4051_l = getfield((t4048_scrut), :fn)
                        l4052_r = getfield((t4048_scrut), :arg)
                        t4053_ar = ml_isub(t4046_a, 1)
                        t4054_ar = (((t4044_cell[]))(l4051_l))(t4053_ar)
                        t4049_m = (((t4044_cell[]))(l4052_r))(t4054_ar)
                        t4050_md = true
                    end
                end
                if !t4050_md
                    l4055_b = nothing
                    if ((t4048_scrut) isa Abstraction)
                        l4055_b = getfield((t4048_scrut), :body)
                        t4056_ar = ml_isub(t4046_a, 1)
                        t4049_m = (((t4044_cell[]))(l4055_b))(t4056_ar)
                        t4050_md = true
                    end
                end
                if !t4050_md
                    t4049_m = ml_isub(t4046_a, 1)
                    t4050_md = true
                end
                if !t4050_md
                    throw(Match_failure("printer.ml", 763, 4))
                end
                t4047_ifr = t4049_m
            end
    return t4047_ifr
end
end
    (t4057_a) -> begin
    @nospecialize t4057_a
        t4058_ar = (((t4044_cell[]))(t4057_a))(201)
        t4059_ifr = nothing
        if (ml_gt(t4058_ar, 0))
            t4060_ar = ((t4041_g))(t4057_a)
            t4061_ar = ml_string_concat(t4060_ar, "`")
            t4059_ifr = ml_string_concat("`", t4061_ar)
        else
            t4059_ifr = "`...`"
        end
    return t4059_ifr
end
end
# source printer.ml:770:131324
