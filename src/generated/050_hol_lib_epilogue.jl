# Generated from HOL Light source `hol_lib_epilogue.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source hol_lib.ml:111:2385379
function t92569_g(t92570_a)
    @nospecialize t92570_a
    l92571_basic_axioms = PCons(t42905_g, PCons(t13548_g, PCons(t13483_g, NIL)))
    t92572_ar = axioms(nothing)
    l92575_l = t640_g((t92573_a) -> begin
    @nospecialize t92573_a
        t92574_ar = t764_g(t92573_a, l92571_basic_axioms)
    return ml_not(t92574_ar)
end, t92572_ar)
    t92576_ifr = nothing
    if (ml_neq(l92575_l, NIL))
        t92577_ar = (((t339_g))(t4042_g))(l92575_l)
        t92578_ar = ml_string_concat_list(", ", t92577_ar)
        t92579_ar = ml_string_concat(t92578_ar, "]")
        l92580_msg = ml_string_concat("[", t92579_ar)
        t92581_ar = ml_string_concat("check_axioms: ", l92580_msg)
        t92576_ifr = ml_failwith(t92581_ar)
    end
    return t92576_ifr
end
# source hol_lib.ml:118:2385677
