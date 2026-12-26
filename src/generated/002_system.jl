# Generated from HOL Light source `system.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source system.ml:7:2830
# source system.ml:13:3127
# source system.ml:19:3392
function t257_g(t258_a, t259_a)
    @nospecialize t258_a
    @nospecialize t259_a
    t260_disc = ml_format_pp_open_hbox(t258_a, nothing)
    t261_ar = bn_string_of_num(t259_a)
    t262_disc = ml_format_pp_print_string(t258_a, t261_ar)
    return ml_format_pp_close_box(t258_a, nothing)
end
function t257_g(t263_a)
    @nospecialize t263_a
    return (t264_a) -> begin
    @nospecialize t264_a
        return t257_g(t263_a, t264_a)
end
end
# source system.ml:24:3527
const t265_g = let
    ((t257_g))(ml_format_std_formatter())
end
# source system.ml:26:3599
