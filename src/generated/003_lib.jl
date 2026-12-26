# Generated from HOL Light source `lib.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# Type and constructor declarations from lib.ml
struct _E1 <: MLException end
const _Es2 = _E1()
ml_tag(::_E1) = 1000000
ml_fields(::_E1) = ()
struct _C3 end
const _Cs4 = _C3()
ml_tag(::_C3) = 0
ml_fields(::_C3) = ()
mutable struct _C5
    f1;
    f2;
end
ml_tag(::_C5) = 1000000
ml_fields(x::_C5) = (x.f1, x.f2)
mutable struct _C6
    f1;
    f2;
    f3;
    f4;
end
ml_tag(::_C6) = 1000001
ml_fields(x::_C6) = (x.f1, x.f2, x.f3, x.f4)
# source lib.ml:10:5142
function t266_g(t267_a)
    Base.Experimental.@force_compile
    @nospecialize t267_a
    return ml_failwith("")
end
# source lib.ml:16:5411
function t268_g(t269_a, t270_a, t271_a)
    Base.Experimental.@force_compile
    @nospecialize t269_a
    @nospecialize t270_a
    @nospecialize t271_a
    return ((t269_a))((t270_a, t271_a))
end
function t268_g(t272_a)
    Base.Experimental.@force_compile
    @nospecialize t272_a
    return (t273_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t273_a
        return (t274_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t274_a
        return t268_g(t272_a, t273_a, t274_a)
end
end
end
# source lib.ml:18:5439
function t275_g(t276_a, t277_a)
    Base.Experimental.@force_compile
    @nospecialize t276_a
    @nospecialize t277_a
    l278_x = getfield((t277_a), 1)
    l279_y = getfield((t277_a), 2)
    return (((t276_a))(l278_x))(l279_y)
end
function t275_g(t280_a)
    Base.Experimental.@force_compile
    @nospecialize t280_a
    return (t281_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t281_a
        return t275_g(t280_a, t281_a)
end
end
# source lib.ml:20:5469
function t282_g(t283_a)
    Base.Experimental.@force_compile
    @nospecialize t283_a
    return t283_a
end
# source lib.ml:22:5484
function t284_g(t285_a, t286_a)
    Base.Experimental.@force_compile
    @nospecialize t285_a
    @nospecialize t286_a
    return t285_a
end
function t284_g(t287_a)
    Base.Experimental.@force_compile
    @nospecialize t287_a
    return (t288_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t288_a
        return t284_g(t287_a, t288_a)
end
end
# source lib.ml:24:5501
function t289_g(t290_a, t291_a, t292_a)
    Base.Experimental.@force_compile
    @nospecialize t290_a
    @nospecialize t291_a
    @nospecialize t292_a
    return (((t290_a))(t292_a))(t291_a)
end
function t289_g(t293_a)
    Base.Experimental.@force_compile
    @nospecialize t293_a
    return (t294_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t294_a
        return (t295_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t295_a
        return t289_g(t293_a, t294_a, t295_a)
end
end
end
# source lib.ml:26:5524
function t296_g(t297_a, t298_a)
    Base.Experimental.@force_compile
    @nospecialize t297_a
    @nospecialize t298_a
    return (((t297_a))(t298_a))(t298_a)
end
function t296_g(t299_a)
    Base.Experimental.@force_compile
    @nospecialize t299_a
    return (t300_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t300_a
        return t296_g(t299_a, t300_a)
end
end
# source lib.ml:28:5545
function t301_g(t302_a, t303_a, t304_a)
    Base.Experimental.@force_compile
    @nospecialize t302_a
    @nospecialize t303_a
    @nospecialize t304_a
    t305_ar = ((t303_a))(t304_a)
    return ((t302_a))(t305_ar)
end
function t301_g(t306_a)
    Base.Experimental.@force_compile
    @nospecialize t306_a
    return (t307_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t307_a
        return (t308_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t308_a
        return t301_g(t306_a, t307_a, t308_a)
end
end
end
# source lib.ml:30:5578
function t309_g(t310_a, t311_a, t312_a)
    Base.Experimental.@force_compile
    @nospecialize t310_a
    @nospecialize t311_a
    @nospecialize t312_a
    l313_x = getfield((t312_a), 1)
    l314_y = getfield((t312_a), 2)
    t315_tp = ((t311_a))(l314_y)
    t316_tp = ((t310_a))(l313_x)
    return (t316_tp, t315_tp)
end
function t309_g(t317_a)
    Base.Experimental.@force_compile
    @nospecialize t317_a
    return (t318_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t318_a
        return (t319_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t319_a
        return t309_g(t317_a, t318_a, t319_a)
end
end
end
# source lib.ml:32:5620
function t320_g(t321_a, t322_a)
    Base.Experimental.@force_compile
    @nospecialize t321_a
    @nospecialize t322_a
    return ((t322_a))(t321_a)
end
function t320_g(t323_a)
    Base.Experimental.@force_compile
    @nospecialize t323_a
    return (t324_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t324_a
        return t320_g(t323_a, t324_a)
end
end
# source lib.ml:38:5890
function t325_g(t326_a)
    Base.Experimental.@force_compile
    @nospecialize t326_a
    t327_scrut = t326_a
    t328_m = nothing
    t329_md = false
    if !t329_md
        l331_h = nothing
        l330_t = nothing
        if ((t327_scrut) isa PCons)
            l331_h = getfield((t327_scrut), :head)
            l330_t = getfield((t327_scrut), :tail)
            t328_m = l331_h
            t329_md = true
        end
    end
    if !t329_md
        t328_m = ml_failwith("hd")
        t329_md = true
    end
    if !t329_md
        throw(Match_failure("lib.ml", 39, 2))
    end
    return t328_m
end
# source lib.ml:43:5955
function t332_g(t333_a)
    Base.Experimental.@force_compile
    @nospecialize t333_a
    t334_scrut = t333_a
    t335_m = nothing
    t336_md = false
    if !t336_md
        l338_h = nothing
        l337_t = nothing
        if ((t334_scrut) isa PCons)
            l338_h = getfield((t334_scrut), :head)
            l337_t = getfield((t334_scrut), :tail)
            t335_m = l337_t
            t336_md = true
        end
    end
    if !t336_md
        t335_m = ml_failwith("tl")
        t336_md = true
    end
    if !t336_md
        throw(Match_failure("lib.ml", 44, 2))
    end
    return t335_m
end
# source lib.ml:48:6020
function t339_g(t340_a)
    Base.Experimental.@force_compile
    @nospecialize t340_a
    t341_cell = MLRef(nothing)
    t341_cell[] = (t342_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t342_a
        t343_scrut = t342_a
        t344_m = nothing
        t345_md = false
        if !t345_md
            if ((t343_scrut) isa PNil)
                t344_m = NIL
                t345_md = true
            end
        end
        if !t345_md
            l347_x = nothing
            l346_t = nothing
            if ((t343_scrut) isa PCons)
                l347_x = getfield((t343_scrut), :head)
                l346_t = getfield((t343_scrut), :tail)
                l348_y = ((t340_a))(l347_x)
                t349_c = ((t341_cell[]))(l346_t)
                t344_m = PCons(l348_y, t349_c)
                t345_md = true
            end
        end
        if !t345_md
            throw(Match_failure("lib.ml", 50, 4))
        end
    return t344_m
end
    return t341_cell[]
end
# source lib.ml:55:6139
function t350_g(t351_a)
    Base.Experimental.@force_compile
    @nospecialize t351_a
    t352_scrut = t351_a
    t353_m = nothing
    t354_md = false
    if !t354_md
        l355_x = nothing
        if (((t352_scrut) isa PCons) && ((getfield((t352_scrut), :tail)) isa PNil))
            l355_x = getfield((t352_scrut), :head)
            t353_m = l355_x
            t354_md = true
        end
    end
    if !t354_md
        l357_h = nothing
        l356_t = nothing
        if ((t352_scrut) isa PCons)
            l357_h = getfield((t352_scrut), :head)
            l356_t = getfield((t352_scrut), :tail)
            t353_m = t350_g(l356_t)
            t354_md = true
        end
    end
    if !t354_md
        if ((t352_scrut) isa PNil)
            t353_m = ml_failwith("last")
            t354_md = true
        end
    end
    if !t354_md
        throw(Match_failure("lib.ml", 56, 2))
    end
    return t353_m
end
# source lib.ml:61:6234
function t358_g(t359_a)
    Base.Experimental.@force_compile
    @nospecialize t359_a
    t360_scrut = t359_a
    t361_m = nothing
    t362_md = false
    if !t362_md
        if (((t360_scrut) isa PCons) && ((getfield((t360_scrut), :tail)) isa PNil))
            t361_m = NIL
            t362_md = true
        end
    end
    if !t362_md
        l364_h = nothing
        l363_t = nothing
        if ((t360_scrut) isa PCons)
            l364_h = getfield((t360_scrut), :head)
            l363_t = getfield((t360_scrut), :tail)
            t365_c = t358_g(l363_t)
            t361_m = PCons(l364_h, t365_c)
            t362_md = true
        end
    end
    if !t362_md
        if ((t360_scrut) isa PNil)
            t361_m = ml_failwith("butlast")
            t362_md = true
        end
    end
    if !t362_md
        throw(Match_failure("lib.ml", 62, 2))
    end
    return t361_m
end
# source lib.ml:67:6344
function t366_g(t367_a, t368_a)
    Base.Experimental.@force_compile
    @nospecialize t367_a
    @nospecialize t368_a
    t369_ifr = nothing
    if (ml_eq(t367_a, 0))
        t369_ifr = t325_g(t368_a)
    else
        t370_ar = t332_g(t368_a)
        t371_ar = ml_isub(t367_a, 1)
        t369_ifr = t366_g(t371_ar, t370_ar)
    end
    return t369_ifr
end
function t366_g(t372_a)
    Base.Experimental.@force_compile
    @nospecialize t372_a
    return (t373_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t373_a
        return t366_g(t372_a, t373_a)
end
end
# source lib.ml:70:6408
const t374_g = let
    t375_cell = MLRef(nothing)
    t375_cell[] = (t376_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t376_a
        return (t377_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t377_a
            t378_scrut = t377_a
            t379_m = nothing
            t380_md = false
            if !t380_md
                if ((t378_scrut) isa PNil)
                    t379_m = t376_a
                    t380_md = true
                end
            end
            if !t380_md
                l382_h = nothing
                l381_t = nothing
                if ((t378_scrut) isa PCons)
                    l382_h = getfield((t378_scrut), :head)
                    l381_t = getfield((t378_scrut), :tail)
                    t379_m = (((t375_cell[]))(PCons(l382_h, t376_a)))(l381_t)
                    t380_md = true
                end
            end
            if !t380_md
                throw(Match_failure("lib.ml", 72, 4))
            end
    return t379_m
end
end
    (t383_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t383_a
    return (((t375_cell[]))(NIL))(t383_a)
end
end
# source lib.ml:77:6549
function t384_g(t385_a, t386_a, t387_a)
    Base.Experimental.@force_compile
    @nospecialize t385_a
    @nospecialize t386_a
    @nospecialize t387_a
    t388_scrut = (t386_a, t387_a)
    t389_m = nothing
    t390_md = false
    if !t390_md
        if (((getfield((t388_scrut), 1)) isa PNil) && ((getfield((t388_scrut), 2)) isa PNil))
            t389_m = NIL
            t390_md = true
        end
    end
    if !t390_md
        l392_h1 = nothing
        l391_t1 = nothing
        l394_h2 = nothing
        l393_t2 = nothing
        if (((getfield((t388_scrut), 1)) isa PCons) && ((getfield((t388_scrut), 2)) isa PCons))
            l392_h1 = getfield((getfield((t388_scrut), 1)), :head)
            l391_t1 = getfield((getfield((t388_scrut), 1)), :tail)
            l394_h2 = getfield((getfield((t388_scrut), 2)), :head)
            l393_t2 = getfield((getfield((t388_scrut), 2)), :tail)
            l395_h = (((t385_a))(l392_h1))(l394_h2)
            t396_c = t384_g(t385_a, l391_t1, l393_t2)
            t389_m = PCons(l395_h, t396_c)
            t390_md = true
        end
    end
    if !t390_md
        t389_m = ml_failwith("map2: length mismatch")
        t390_md = true
    end
    if !t390_md
        throw(Match_failure("lib.ml", 78, 2))
    end
    return t389_m
end
function t384_g(t397_a)
    Base.Experimental.@force_compile
    @nospecialize t397_a
    return (t398_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t398_a
        return (t399_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t399_a
        return t384_g(t397_a, t398_a, t399_a)
end
end
end
# source lib.ml:83:6716
function t400_g(t401_a, t402_a)
    Base.Experimental.@force_compile
    @nospecialize t401_a
    @nospecialize t402_a
    t403_cell = MLRef(nothing)
    t403_cell[] = (t404_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t404_a
        return (t405_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t405_a
            return (t406_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t406_a
                t407_m = nothing
                t408_md = false
                if !t408_md
                    if ((t406_a) isa PNil)
                        t407_m = NIL
                        t408_md = true
                    end
                end
                if !t408_md
                    l410_h = nothing
                    l409_tl = nothing
                    if ((t406_a) isa PCons)
                        l410_h = getfield((t406_a), :head)
                        l409_tl = getfield((t406_a), :tail)
                        t411_ar = ml_iadd(t404_a, 1)
                        t412_c = ((((t403_cell[]))(t411_ar))(t405_a))(l409_tl)
                        t413_c = (((t405_a))(t404_a))(l410_h)
                        t407_m = PCons(t413_c, t412_c)
                        t408_md = true
                    end
                end
                if !t408_md
                    throw(Match_failure("_none_", 1, -1))
                end
    return t407_m
end
end
end
    return ((((t403_cell[]))(0))(t401_a))(t402_a)
end
function t400_g(t414_a)
    Base.Experimental.@force_compile
    @nospecialize t414_a
    return (t415_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t415_a
        return t400_g(t414_a, t415_a)
end
end
# source lib.ml:93:7077
function t416_g(t417_a, t418_a)
    Base.Experimental.@force_compile
    @nospecialize t417_a
    @nospecialize t418_a
    t419_tryr = nothing
    try
        t421_disc = ((t417_a))(t418_a)
        t419_tryr = true
    catch t422_exn
        if !(t422_exn isa MLException); rethrow(); end
        t420_tryd = false
        if !t420_tryd
            if ((t422_exn) isa HolError)
                t419_tryr = false
                t420_tryd = true
            end
        end
        if !t420_tryd; rethrow(); end
    end
    return t419_tryr
end
function t416_g(t423_a)
    Base.Experimental.@force_compile
    @nospecialize t423_a
    return (t424_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t424_a
        return t416_g(t423_a, t424_a)
end
end
# source lib.ml:95:7134
function t425_g(t426_a, t427_a)
    Base.Experimental.@force_compile
    @nospecialize t426_a
    @nospecialize t427_a
    t428_ifr = nothing
    if (((t426_a))(t427_a))
        t428_ifr = t427_a
    else
        t428_ifr = ml_failwith("check")
    end
    return t428_ifr
end
function t425_g(t429_a)
    Base.Experimental.@force_compile
    @nospecialize t429_a
    return (t430_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t430_a
        return t425_g(t429_a, t430_a)
end
end
# source lib.ml:101:7430
function t431_g(t432_a, t433_a, t434_a)
    Base.Experimental.@force_compile
    @nospecialize t432_a
    @nospecialize t433_a
    @nospecialize t434_a
    t435_ifr = nothing
    if (ml_lt(t432_a, 1))
        t435_ifr = t434_a
    else
        t436_ar = ((t433_a))(t434_a)
        t437_ar = ml_isub(t432_a, 1)
        t435_ifr = t431_g(t437_ar, t433_a, t436_ar)
    end
    return t435_ifr
end
function t431_g(t438_a)
    Base.Experimental.@force_compile
    @nospecialize t438_a
    return (t439_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t439_a
        return (t440_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t440_a
        return t431_g(t438_a, t439_a, t440_a)
end
end
end
# source lib.ml:104:7500
function t441_g(t442_a, t443_a)
    Base.Experimental.@force_compile
    @nospecialize t442_a
    @nospecialize t443_a
    t444_tryr = nothing
    try
        l446_y = ((t442_a))(t443_a)
        t444_tryr = t441_g(t442_a, l446_y)
    catch t447_exn
        if !(t447_exn isa MLException); rethrow(); end
        t445_tryd = false
        if !t445_tryd
            if ((t447_exn) isa HolError)
                t444_tryr = t443_a
                t445_tryd = true
            end
        end
        if !t445_tryd; rethrow(); end
    end
    return t444_tryr
end
function t441_g(t448_a)
    Base.Experimental.@force_compile
    @nospecialize t448_a
    return (t449_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t449_a
        return t441_g(t448_a, t449_a)
end
end
# source lib.ml:112:7907
# source lib.ml:118:8161
function t450_g(t451_a, t452_a, t453_a)
    Base.Experimental.@force_compile
    @nospecialize t451_a
    @nospecialize t452_a
    @nospecialize t453_a
    t454_scrut = t452_a
    t455_m = nothing
    t456_md = false
    if !t456_md
        if ((t454_scrut) isa PNil)
            t455_m = t453_a
            t456_md = true
        end
    end
    if !t456_md
        l458_h = nothing
        l457_t = nothing
        if ((t454_scrut) isa PCons)
            l458_h = getfield((t454_scrut), :head)
            l457_t = getfield((t454_scrut), :tail)
            t459_ar = t450_g(t451_a, l457_t, t453_a)
            t455_m = (((t451_a))(l458_h))(t459_ar)
            t456_md = true
        end
    end
    if !t456_md
        throw(Match_failure("lib.ml", 119, 2))
    end
    return t455_m
end
function t450_g(t460_a)
    Base.Experimental.@force_compile
    @nospecialize t460_a
    return (t461_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t461_a
        return (t462_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t462_a
        return t450_g(t460_a, t461_a, t462_a)
end
end
end
# source lib.ml:123:8247
function t463_g(t464_a, t465_a, t466_a)
    Base.Experimental.@force_compile
    @nospecialize t464_a
    @nospecialize t465_a
    @nospecialize t466_a
    t467_scrut = t465_a
    t468_m = nothing
    t469_md = false
    if !t469_md
        if ((t467_scrut) isa PNil)
            t468_m = t466_a
            t469_md = true
        end
    end
    if !t469_md
        l471_h = nothing
        l470_t = nothing
        if ((t467_scrut) isa PCons)
            l471_h = getfield((t467_scrut), :head)
            l470_t = getfield((t467_scrut), :tail)
            t472_ar = (((t464_a))(l471_h))(t466_a)
            t468_m = t463_g(t464_a, l470_t, t472_ar)
            t469_md = true
        end
    end
    if !t469_md
        throw(Match_failure("lib.ml", 124, 2))
    end
    return t468_m
end
function t463_g(t473_a)
    Base.Experimental.@force_compile
    @nospecialize t473_a
    return (t474_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t474_a
        return (t475_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t475_a
        return t463_g(t473_a, t474_a, t475_a)
end
end
end
# source lib.ml:128:8341
function t476_g(t477_a, t478_a)
    Base.Experimental.@force_compile
    @nospecialize t477_a
    @nospecialize t478_a
    t479_scrut = t478_a
    t480_m = nothing
    t481_md = false
    if !t481_md
        if ((t479_scrut) isa PNil)
            t480_m = ml_failwith("end_itlist")
            t481_md = true
        end
    end
    if !t481_md
        l482_x = nothing
        if (((t479_scrut) isa PCons) && ((getfield((t479_scrut), :tail)) isa PNil))
            l482_x = getfield((t479_scrut), :head)
            t480_m = l482_x
            t481_md = true
        end
    end
    if !t481_md
        l484_h = nothing
        l483_t = nothing
        if ((t479_scrut) isa PCons)
            l484_h = getfield((t479_scrut), :head)
            l483_t = getfield((t479_scrut), :tail)
            t485_ar = t476_g(t477_a, l483_t)
            t480_m = (((t477_a))(l484_h))(t485_ar)
            t481_md = true
        end
    end
    if !t481_md
        throw(Match_failure("lib.ml", 129, 2))
    end
    return t480_m
end
function t476_g(t486_a)
    Base.Experimental.@force_compile
    @nospecialize t486_a
    return (t487_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t487_a
        return t476_g(t486_a, t487_a)
end
end
# source lib.ml:134:8483
function t488_g(t489_a, t490_a, t491_a, t492_a)
    Base.Experimental.@force_compile
    @nospecialize t489_a
    @nospecialize t490_a
    @nospecialize t491_a
    @nospecialize t492_a
    t493_scrut = (t490_a, t491_a)
    t494_m = nothing
    t495_md = false
    if !t495_md
        if (((getfield((t493_scrut), 1)) isa PNil) && ((getfield((t493_scrut), 2)) isa PNil))
            t494_m = t492_a
            t495_md = true
        end
    end
    if !t495_md
        l497_h1 = nothing
        l496_t1 = nothing
        l499_h2 = nothing
        l498_t2 = nothing
        if (((getfield((t493_scrut), 1)) isa PCons) && ((getfield((t493_scrut), 2)) isa PCons))
            l497_h1 = getfield((getfield((t493_scrut), 1)), :head)
            l496_t1 = getfield((getfield((t493_scrut), 1)), :tail)
            l499_h2 = getfield((getfield((t493_scrut), 2)), :head)
            l498_t2 = getfield((getfield((t493_scrut), 2)), :tail)
            t500_ar = t488_g(t489_a, l496_t1, l498_t2, t492_a)
            t494_m = ((((t489_a))(l497_h1))(l499_h2))(t500_ar)
            t495_md = true
        end
    end
    if !t495_md
        t494_m = ml_failwith("itlist2")
        t495_md = true
    end
    if !t495_md
        throw(Match_failure("lib.ml", 135, 2))
    end
    return t494_m
end
function t488_g(t501_a)
    Base.Experimental.@force_compile
    @nospecialize t501_a
    return (t502_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t502_a
        return (t503_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t503_a
        return (t504_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t504_a
        return t488_g(t501_a, t502_a, t503_a, t504_a)
end
end
end
end
# source lib.ml:140:8631
function t505_g(t506_a, t507_a, t508_a, t509_a)
    Base.Experimental.@force_compile
    @nospecialize t506_a
    @nospecialize t507_a
    @nospecialize t508_a
    @nospecialize t509_a
    t510_scrut = (t507_a, t508_a)
    t511_m = nothing
    t512_md = false
    if !t512_md
        if (((getfield((t510_scrut), 1)) isa PNil) && ((getfield((t510_scrut), 2)) isa PNil))
            t511_m = t509_a
            t512_md = true
        end
    end
    if !t512_md
        l514_h1 = nothing
        l513_t1 = nothing
        l516_h2 = nothing
        l515_t2 = nothing
        if (((getfield((t510_scrut), 1)) isa PCons) && ((getfield((t510_scrut), 2)) isa PCons))
            l514_h1 = getfield((getfield((t510_scrut), 1)), :head)
            l513_t1 = getfield((getfield((t510_scrut), 1)), :tail)
            l516_h2 = getfield((getfield((t510_scrut), 2)), :head)
            l515_t2 = getfield((getfield((t510_scrut), 2)), :tail)
            t517_ar = ((((t506_a))(l514_h1))(l516_h2))(t509_a)
            t511_m = t505_g(t506_a, l513_t1, l515_t2, t517_ar)
            t512_md = true
        end
    end
    if !t512_md
        t511_m = ml_failwith("rev_itlist2")
        t512_md = true
    end
    if !t512_md
        throw(Match_failure("lib.ml", 141, 3))
    end
    return t511_m
end
function t505_g(t518_a)
    Base.Experimental.@force_compile
    @nospecialize t518_a
    return (t519_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t519_a
        return (t520_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t520_a
        return (t521_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t521_a
        return t505_g(t518_a, t519_a, t520_a, t521_a)
end
end
end
end
# source lib.ml:150:9039
function t522_g(t523_a, t524_a)
    Base.Experimental.@force_compile
    @nospecialize t523_a
    @nospecialize t524_a
    t525_tryr = nothing
    try
        t527_lv = ((t523_a))(t524_a)
        l528_l = getfield((t527_lv), 1)
        l529_r = getfield((t527_lv), 2)
        t530_lv = t522_g(t523_a, l529_r)
        l531_ls = getfield((t530_lv), 1)
        l532_res = getfield((t530_lv), 2)
        t525_tryr = (PCons(l528_l, l531_ls), l532_res)
    catch t533_exn
        if !(t533_exn isa MLException); rethrow(); end
        t526_tryd = false
        if !t526_tryd
            if ((t533_exn) isa HolError)
                t525_tryr = (NIL, t524_a)
                t526_tryd = true
            end
        end
        if !t526_tryd; rethrow(); end
    end
    return t525_tryr
end
function t522_g(t534_a)
    Base.Experimental.@force_compile
    @nospecialize t534_a
    return (t535_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t535_a
        return t522_g(t534_a, t535_a)
end
end
# source lib.ml:156:9179
function t536_g(t537_a)
    Base.Experimental.@force_compile
    @nospecialize t537_a
    t538_cell = MLRef(nothing)
    t538_cell[] = (t539_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t539_a
        return (t540_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t540_a
            t541_tryr = nothing
            try
                t543_lv = ((t537_a))(t540_a)
                l544_l = getfield((t543_lv), 1)
                l545_r = getfield((t543_lv), 2)
                t541_tryr = (((t538_cell[]))(PCons(l545_r, t539_a)))(l544_l)
            catch t546_exn
                if !(t546_exn isa MLException); rethrow(); end
                t542_tryd = false
                if !t542_tryd
                    if ((t546_exn) isa HolError)
                        t541_tryr = (t540_a, t539_a)
                        t542_tryd = true
                    end
                end
                if !t542_tryd; rethrow(); end
            end
    return t541_tryr
end
end
    return (t547_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t547_a
    return (((t538_cell[]))(NIL))(t547_a)
end
end
# source lib.ml:163:9342
function t548_g(t549_a)
    Base.Experimental.@force_compile
    @nospecialize t549_a
    t550_cell = MLRef(nothing)
    t550_cell[] = (t551_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t551_a
        return (t552_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t552_a
            t553_tryr = nothing
            try
                t555_lv = ((t549_a))(t551_a)
                l556_l = getfield((t555_lv), 1)
                l557_r = getfield((t555_lv), 2)
                t558_ar = (((t550_cell[]))(l557_r))(t552_a)
                t553_tryr = (((t550_cell[]))(l556_l))(t558_ar)
            catch t559_exn
                if !(t559_exn isa MLException); rethrow(); end
                t554_tryd = false
                if !t554_tryd
                    if ((t559_exn) isa HolError)
                        t553_tryr = PCons(t551_a, t552_a)
                        t554_tryd = true
                    end
                end
                if !t554_tryd; rethrow(); end
            end
    return t553_tryr
end
end
    return (t560_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t560_a
    return (((t550_cell[]))(t560_a))(NIL)
end
end
# source lib.ml:174:9743
function t561_g(t562_a, t563_a, t564_a)
    Base.Experimental.@force_compile
    @nospecialize t562_a
    @nospecialize t563_a
    @nospecialize t564_a
    t565_ifr = nothing
    if (ml_eq(t563_a, NIL))
        t565_ifr = (NIL, t564_a)
    else
        t566_lv = ((t562_a))(t564_a)
        l567_l = getfield((t566_lv), 1)
        l568_r = getfield((t566_lv), 2)
        t569_ar = t332_g(t563_a)
        t570_lv = t561_g(t562_a, t569_ar, l568_r)
        l571_ll = getfield((t570_lv), 1)
        l572_y = getfield((t570_lv), 2)
        t565_ifr = (PCons(l567_l, l571_ll), l572_y)
    end
    return t565_ifr
end
function t561_g(t573_a)
    Base.Experimental.@force_compile
    @nospecialize t573_a
    return (t574_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t574_a
        return (t575_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t575_a
        return t561_g(t573_a, t574_a, t575_a)
end
end
end
# source lib.ml:184:10121
function t576_g(t577_a, t578_a)
    Base.Experimental.@force_compile
    @nospecialize t577_a
    @nospecialize t578_a
    t579_ifr = nothing
    if (ml_lt(t578_a, 1))
        t579_ifr = NIL
    else
        t580_ar = ml_isub(t578_a, 1)
        t581_c = t576_g(t577_a, t580_ar)
        t579_ifr = PCons(t577_a, t581_c)
    end
    return t579_ifr
end
function t576_g(t582_a)
    Base.Experimental.@force_compile
    @nospecialize t582_a
    return (t583_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t583_a
        return t576_g(t582_a, t583_a)
end
end
# source lib.ml:188:10203
function t584_g(t585_a, t586_a)
    Base.Experimental.@force_compile
    @nospecialize t585_a
    @nospecialize t586_a
    t587_ifr = nothing
    if (ml_gt(t585_a, t586_a))
        t587_ifr = NIL
    else
        t588_ar = ml_iadd(t585_a, 1)
        t589_c = t584_g(t588_ar, t586_a)
        t587_ifr = PCons(t585_a, t589_c)
    end
    return t587_ifr
end
function t584_g(t590_a)
    Base.Experimental.@force_compile
    @nospecialize t590_a
    return (t591_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t591_a
        return t584_g(t590_a, t591_a)
end
end
# source lib.ml:194:10513
function t592_g(t593_a, t594_a)
    Base.Experimental.@force_compile
    @nospecialize t593_a
    @nospecialize t594_a
    t595_scrut = t594_a
    t596_m = nothing
    t597_md = false
    if !t597_md
        if ((t595_scrut) isa PNil)
            t596_m = true
            t597_md = true
        end
    end
    if !t597_md
        l599_h = nothing
        l598_t = nothing
        if ((t595_scrut) isa PCons)
            l599_h = getfield((t595_scrut), :head)
            l598_t = getfield((t595_scrut), :tail)
            t600_bl = ((t593_a))(l599_h)
            t601_br = false
            if t600_bl
                t601_br = t592_g(t593_a, l598_t)
            end
            t596_m = t601_br
            t597_md = true
        end
    end
    if !t597_md
        throw(Match_failure("lib.ml", 195, 2))
    end
    return t596_m
end
function t592_g(t602_a)
    Base.Experimental.@force_compile
    @nospecialize t602_a
    return (t603_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t603_a
        return t592_g(t602_a, t603_a)
end
end
# source lib.ml:199:10598
function t604_g(t605_a, t606_a, t607_a)
    Base.Experimental.@force_compile
    @nospecialize t605_a
    @nospecialize t606_a
    @nospecialize t607_a
    t608_scrut = (t606_a, t607_a)
    t609_m = nothing
    t610_md = false
    if !t610_md
        if (((getfield((t608_scrut), 1)) isa PNil) && ((getfield((t608_scrut), 2)) isa PNil))
            t609_m = true
            t610_md = true
        end
    end
    if !t610_md
        l612_h1 = nothing
        l611_t1 = nothing
        l614_h2 = nothing
        l613_t2 = nothing
        if (((getfield((t608_scrut), 1)) isa PCons) && ((getfield((t608_scrut), 2)) isa PCons))
            l612_h1 = getfield((getfield((t608_scrut), 1)), :head)
            l611_t1 = getfield((getfield((t608_scrut), 1)), :tail)
            l614_h2 = getfield((getfield((t608_scrut), 2)), :head)
            l613_t2 = getfield((getfield((t608_scrut), 2)), :tail)
            t615_bl = (((t605_a))(l612_h1))(l614_h2)
            t616_br = false
            if t615_bl
                t616_br = t604_g(t605_a, l611_t1, l613_t2)
            end
            t609_m = t616_br
            t610_md = true
        end
    end
    if !t610_md
        t609_m = false
        t610_md = true
    end
    if !t610_md
        throw(Match_failure("lib.ml", 200, 2))
    end
    return t609_m
end
function t604_g(t617_a)
    Base.Experimental.@force_compile
    @nospecialize t617_a
    return (t618_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t618_a
        return (t619_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t619_a
        return t604_g(t617_a, t618_a, t619_a)
end
end
end
# source lib.ml:205:10731
function t620_g(t621_a, t622_a)
    Base.Experimental.@force_compile
    @nospecialize t621_a
    @nospecialize t622_a
    t623_scrut = t622_a
    t624_m = nothing
    t625_md = false
    if !t625_md
        if ((t623_scrut) isa PNil)
            t624_m = false
            t625_md = true
        end
    end
    if !t625_md
        l627_h = nothing
        l626_t = nothing
        if ((t623_scrut) isa PCons)
            l627_h = getfield((t623_scrut), :head)
            l626_t = getfield((t623_scrut), :tail)
            t628_bl = ((t621_a))(l627_h)
            t629_br = true
            if !(t628_bl)
                t629_br = t620_g(t621_a, l626_t)
            end
            t624_m = t629_br
            t625_md = true
        end
    end
    if !t625_md
        throw(Match_failure("lib.ml", 206, 2))
    end
    return t624_m
end
function t620_g(t630_a)
    Base.Experimental.@force_compile
    @nospecialize t630_a
    return (t631_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t631_a
        return t620_g(t630_a, t631_a)
end
end
# source lib.ml:210:10817
const t632_g = let
    t633_cell = MLRef(nothing)
    t633_cell[] = (t634_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t634_a
        return (t635_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t635_a
            t636_ifr = nothing
            if (ml_eq(t635_a, NIL))
                t636_ifr = t634_a
            else
                t637_ar = t332_g(t635_a)
                t638_ar = ml_iadd(t634_a, 1)
                t636_ifr = (((t633_cell[]))(t638_ar))(t637_ar)
            end
    return t636_ifr
end
end
    (t639_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t639_a
    return (((t633_cell[]))(0))(t639_a)
end
end
# source lib.ml:215:10920
function t640_g(t641_a, t642_a)
    Base.Experimental.@force_compile
    @nospecialize t641_a
    @nospecialize t642_a
    t643_scrut = t642_a
    t644_m = nothing
    t645_md = false
    if !t645_md
        if ((t643_scrut) isa PNil)
            t644_m = t642_a
            t645_md = true
        end
    end
    if !t645_md
        l647_h = nothing
        l646_t = nothing
        if ((t643_scrut) isa PCons)
            l647_h = getfield((t643_scrut), :head)
            l646_t = getfield((t643_scrut), :tail)
            l648_t_ = t640_g(t641_a, l646_t)
            t649_ifr = nothing
            if (((t641_a))(l647_h))
                t650_ifr = nothing
                if (ml_phys_eq(l648_t_, l646_t))
                    t650_ifr = t642_a
                else
                    t650_ifr = PCons(l647_h, l648_t_)
                end
                t649_ifr = t650_ifr
            else
                t649_ifr = l648_t_
            end
            t644_m = t649_ifr
            t645_md = true
        end
    end
    if !t645_md
        throw(Match_failure("lib.ml", 216, 2))
    end
    return t644_m
end
function t640_g(t651_a)
    Base.Experimental.@force_compile
    @nospecialize t651_a
    return (t652_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t652_a
        return t640_g(t651_a, t652_a)
end
end
# source lib.ml:222:11078
function t653_g(t654_a, t655_a)
    Base.Experimental.@force_compile
    @nospecialize t654_a
    @nospecialize t655_a
    t656_scrut = t655_a
    t657_m = nothing
    t658_md = false
    if !t658_md
        if ((t656_scrut) isa PNil)
            t657_m = (NIL, t655_a)
            t658_md = true
        end
    end
    if !t658_md
        l660_h = nothing
        l659_t = nothing
        if ((t656_scrut) isa PCons)
            l660_h = getfield((t656_scrut), :head)
            l659_t = getfield((t656_scrut), :tail)
            t661_lv = t653_g(t654_a, l659_t)
            l662_yes = getfield((t661_lv), 1)
            l663_no = getfield((t661_lv), 2)
            t664_ifr = nothing
            if (((t654_a))(l660_h))
                t665_ifr = nothing
                if (ml_phys_eq(l662_yes, l659_t))
                    t665_ifr = (t655_a, NIL)
                else
                    t665_ifr = (PCons(l660_h, l662_yes), l663_no)
                end
                t664_ifr = t665_ifr
            else
                t666_ifr = nothing
                if (ml_phys_eq(l663_no, l659_t))
                    t666_ifr = (NIL, t655_a)
                else
                    t666_ifr = (l662_yes, PCons(l660_h, l663_no))
                end
                t664_ifr = t666_ifr
            end
            t657_m = t664_ifr
            t658_md = true
        end
    end
    if !t658_md
        throw(Match_failure("lib.ml", 223, 2))
    end
    return t657_m
end
function t653_g(t667_a)
    Base.Experimental.@force_compile
    @nospecialize t667_a
    return (t668_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t668_a
        return t653_g(t667_a, t668_a)
end
end
# source lib.ml:229:11296
function t669_g(t670_a, t671_a)
    Base.Experimental.@force_compile
    @nospecialize t670_a
    @nospecialize t671_a
    t672_scrut = t671_a
    t673_m = nothing
    t674_md = false
    if !t674_md
        if ((t672_scrut) isa PNil)
            t673_m = NIL
            t674_md = true
        end
    end
    if !t674_md
        l676_h = nothing
        l675_t = nothing
        if ((t672_scrut) isa PCons)
            l676_h = getfield((t672_scrut), :head)
            l675_t = getfield((t672_scrut), :tail)
            l677_rest = t669_g(t670_a, l675_t)
            t678_tryr = nothing
            try
                t680_c = ((t670_a))(l676_h)
                t678_tryr = PCons(t680_c, l677_rest)
            catch t681_exn
                if !(t681_exn isa MLException); rethrow(); end
                t679_tryd = false
                if !t679_tryd
                    if ((t681_exn) isa HolError)
                        t678_tryr = l677_rest
                        t679_tryd = true
                    end
                end
                if !t679_tryd; rethrow(); end
            end
            t673_m = t678_tryr
            t674_md = true
        end
    end
    if !t674_md
        throw(Match_failure("lib.ml", 230, 2))
    end
    return t673_m
end
function t669_g(t682_a)
    Base.Experimental.@force_compile
    @nospecialize t682_a
    return (t683_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t683_a
        return t669_g(t682_a, t683_a)
end
end
# source lib.ml:235:11446
function t684_g(t685_a, t686_a)
    Base.Experimental.@force_compile
    @nospecialize t685_a
    @nospecialize t686_a
    t687_scrut = t686_a
    t688_m = nothing
    t689_md = false
    if !t689_md
        if ((t687_scrut) isa PNil)
            t688_m = ml_failwith("find")
            t689_md = true
        end
    end
    if !t689_md
        l691_h = nothing
        l690_t = nothing
        if ((t687_scrut) isa PCons)
            l691_h = getfield((t687_scrut), :head)
            l690_t = getfield((t687_scrut), :tail)
            t692_ifr = nothing
            if (((t685_a))(l691_h))
                t692_ifr = l691_h
            else
                t692_ifr = t684_g(t685_a, l690_t)
            end
            t688_m = t692_ifr
            t689_md = true
        end
    end
    if !t689_md
        throw(Match_failure("lib.ml", 236, 2))
    end
    return t688_m
end
function t684_g(t693_a)
    Base.Experimental.@force_compile
    @nospecialize t693_a
    return (t694_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t694_a
        return t684_g(t693_a, t694_a)
end
end
# source lib.ml:240:11556
function t695_g(t696_a, t697_a)
    Base.Experimental.@force_compile
    @nospecialize t696_a
    @nospecialize t697_a
    t698_scrut = t697_a
    t699_m = nothing
    t700_md = false
    if !t700_md
        if ((t698_scrut) isa PNil)
            t699_m = ml_failwith("tryfind")
            t700_md = true
        end
    end
    if !t700_md
        l702_h = nothing
        l701_t = nothing
        if ((t698_scrut) isa PCons)
            l702_h = getfield((t698_scrut), :head)
            l701_t = getfield((t698_scrut), :tail)
            t703_tryr = nothing
            try
                t703_tryr = ((t696_a))(l702_h)
            catch t705_exn
                if !(t705_exn isa MLException); rethrow(); end
                t704_tryd = false
                if !t704_tryd
                    if ((t705_exn) isa HolError)
                        t703_tryr = t695_g(t696_a, l701_t)
                        t704_tryd = true
                    end
                end
                if !t704_tryd; rethrow(); end
            end
            t699_m = t703_tryr
            t700_md = true
        end
    end
    if !t700_md
        throw(Match_failure("lib.ml", 241, 2))
    end
    return t699_m
end
function t695_g(t706_a)
    Base.Experimental.@force_compile
    @nospecialize t706_a
    return (t707_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t707_a
        return t695_g(t706_a, t707_a)
end
end
# source lib.ml:245:11681
function t708_g(t709_a)
    Base.Experimental.@force_compile
    @nospecialize t709_a
    return t450_g(ml_curried(ml_append_list, 2), t709_a, NIL)
end
# source lib.ml:247:11713
function t710_g(t711_a, t712_a)
    Base.Experimental.@force_compile
    @nospecialize t711_a
    @nospecialize t712_a
    t713_scrut = t712_a
    t714_m = nothing
    t715_md = false
    if !t715_md
        if ((t713_scrut) isa PNil)
            t714_m = ml_failwith("remove")
            t715_md = true
        end
    end
    if !t715_md
        l717_h = nothing
        l716_t = nothing
        if ((t713_scrut) isa PCons)
            l717_h = getfield((t713_scrut), :head)
            l716_t = getfield((t713_scrut), :tail)
            t718_ifr = nothing
            if (((t711_a))(l717_h))
                t718_ifr = (l717_h, l716_t)
            else
                t719_lv = t710_g(t711_a, l716_t)
                l720_y = getfield((t719_lv), 1)
                l721_n = getfield((t719_lv), 2)
                t718_ifr = (l720_y, PCons(l717_h, l721_n))
            end
            t714_m = t718_ifr
            t715_md = true
        end
    end
    if !t715_md
        throw(Match_failure("lib.ml", 248, 2))
    end
    return t714_m
end
function t710_g(t722_a)
    Base.Experimental.@force_compile
    @nospecialize t722_a
    return (t723_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t723_a
        return t710_g(t722_a, t723_a)
end
end
# source lib.ml:253:11861
function t724_g(t725_a, t726_a)
    Base.Experimental.@force_compile
    @nospecialize t725_a
    @nospecialize t726_a
    t727_ifr = nothing
    if (ml_eq(t725_a, 0))
        t727_ifr = (NIL, t726_a)
    else
        t728_tryr = nothing
        try
            t730_ar = t332_g(t726_a)
            t731_ar = ml_isub(t725_a, 1)
            t732_lv = t724_g(t731_ar, t730_ar)
            l733_m = getfield((t732_lv), 1)
            l734_l_ = getfield((t732_lv), 2)
            t735_c = t325_g(t726_a)
            t736_tp = PCons(t735_c, l733_m)
            t728_tryr = (t736_tp, l734_l_)
        catch t737_exn
            if !(t737_exn isa MLException); rethrow(); end
            t729_tryd = false
            if !t729_tryd
                if ((t737_exn) isa HolError)
                    t728_tryr = ml_failwith("chop_list")
                    t729_tryd = true
                end
            end
            if !t729_tryd; rethrow(); end
        end
        t727_ifr = t728_tryr
    end
    return t727_ifr
end
function t724_g(t738_a)
    Base.Experimental.@force_compile
    @nospecialize t738_a
    return (t739_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t739_a
        return t724_g(t738_a, t739_a)
end
end
# source lib.ml:258:12011
function t740_g(t741_a)
    Base.Experimental.@force_compile
    @nospecialize t741_a
    t742_cell = MLRef(nothing)
    t742_cell[] = (t743_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t743_a
        return (t744_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t744_a
            t745_scrut = t744_a
            t746_m = nothing
            t747_md = false
            if !t747_md
                if ((t745_scrut) isa PNil)
                    t746_m = nothing
                    t747_md = true
                end
            end
            if !t747_md
                l749_h = nothing
                l748_t = nothing
                if ((t745_scrut) isa PCons)
                    l749_h = getfield((t745_scrut), :head)
                    l748_t = getfield((t745_scrut), :tail)
                    t750_ifr = nothing
                    if (((t741_a))(l749_h))
                        t750_ifr = Some(t743_a)
                    else
                        t751_ar = ml_iadd(t743_a, 1)
                        t750_ifr = (((t742_cell[]))(t751_ar))(l748_t)
                    end
                    t746_m = t750_ifr
                    t747_md = true
                end
            end
            if !t747_md
                throw(Match_failure("lib.ml", 260, 4))
            end
    return t746_m
end
end
    return ((t742_cell[]))(0)
end
# source lib.ml:265:12152
function t752_g(t753_a, t754_a)
    Base.Experimental.@force_compile
    @nospecialize t753_a
    @nospecialize t754_a
    t755_ar = ((ml_curried(ml_compare, 2)))(t753_a)
    t756_ar = ((ml_curried(ml_eq, 2)))(0)
    t757_ar = (((t301_g))(t756_ar))(t755_ar)
    t758_scrut = (((t740_g))(t757_ar))(t754_a)
    t759_m = nothing
    t760_md = false
    if !t760_md
        l761_n = nothing
        if ((t758_scrut) isa Some)
            l761_n = getfield((t758_scrut), :value)
            t759_m = l761_n
            t760_md = true
        end
    end
    if !t760_md
        if ((t758_scrut) === nothing)
            t759_m = ml_failwith("index")
            t760_md = true
        end
    end
    if !t760_md
        throw(Match_failure("lib.ml", 266, 2))
    end
    return t759_m
end
function t752_g(t762_a)
    Base.Experimental.@force_compile
    @nospecialize t762_a
    return (t763_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t763_a
        return t752_g(t762_a, t763_a)
end
end
# source lib.ml:274:12503
function t764_g(t765_a, t766_a)
    Base.Experimental.@force_compile
    @nospecialize t765_a
    @nospecialize t766_a
    t767_scrut = t766_a
    t768_m = nothing
    t769_md = false
    if !t769_md
        if ((t767_scrut) isa PNil)
            t768_m = false
            t769_md = true
        end
    end
    if !t769_md
        l771_h = nothing
        l770_t = nothing
        if ((t767_scrut) isa PCons)
            l771_h = getfield((t767_scrut), :head)
            l770_t = getfield((t767_scrut), :tail)
            t772_ar = ml_compare(t765_a, l771_h)
            t773_bl = ml_eq(t772_ar, 0)
            t774_br = true
            if !(t773_bl)
                t774_br = t764_g(t765_a, l770_t)
            end
            t768_m = t774_br
            t769_md = true
        end
    end
    if !t769_md
        throw(Match_failure("lib.ml", 275, 2))
    end
    return t768_m
end
function t764_g(t775_a)
    Base.Experimental.@force_compile
    @nospecialize t775_a
    return (t776_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t776_a
        return t764_g(t775_a, t776_a)
end
end
# source lib.ml:279:12600
function t777_g(t778_a, t779_a)
    Base.Experimental.@force_compile
    @nospecialize t778_a
    @nospecialize t779_a
    t780_ifr = nothing
    if (t764_g(t778_a, t779_a))
        t780_ifr = t779_a
    else
        t780_ifr = PCons(t778_a, t779_a)
    end
    return t780_ifr
end
function t777_g(t781_a)
    Base.Experimental.@force_compile
    @nospecialize t781_a
    return (t782_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t782_a
        return t777_g(t781_a, t782_a)
end
end
# source lib.ml:282:12650
function t783_g(t784_a, t785_a)
    Base.Experimental.@force_compile
    @nospecialize t784_a
    @nospecialize t785_a
    return t450_g(t777_g, t784_a, t785_a)
end
function t783_g(t786_a)
    Base.Experimental.@force_compile
    @nospecialize t786_a
    return (t787_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t787_a
        return t783_g(t786_a, t787_a)
end
end
# source lib.ml:284:12691
function t788_g(t789_a)
    Base.Experimental.@force_compile
    @nospecialize t789_a
    return t450_g(t783_g, t789_a, NIL)
end
# source lib.ml:286:12727
function t790_g(t791_a, t792_a)
    Base.Experimental.@force_compile
    @nospecialize t791_a
    @nospecialize t792_a
    return t640_g((t793_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t793_a
    return t764_g(t793_a, t792_a)
end, t791_a)
end
function t790_g(t794_a)
    Base.Experimental.@force_compile
    @nospecialize t794_a
    return (t795_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t795_a
        return t790_g(t794_a, t795_a)
end
end
# source lib.ml:288:12782
function t796_g(t797_a, t798_a)
    Base.Experimental.@force_compile
    @nospecialize t797_a
    @nospecialize t798_a
    return t640_g((t799_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t799_a
        t800_ar = t764_g(t799_a, t798_a)
    return ml_not(t800_ar)
end, t797_a)
end
function t796_g(t801_a)
    Base.Experimental.@force_compile
    @nospecialize t801_a
    return (t802_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t802_a
        return t796_g(t801_a, t802_a)
end
end
# source lib.ml:290:12842
function t803_g(t804_a, t805_a)
    Base.Experimental.@force_compile
    @nospecialize t804_a
    @nospecialize t805_a
    return t592_g((t806_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t806_a
    return t764_g(t806_a, t805_a)
end, t804_a)
end
function t803_g(t807_a)
    Base.Experimental.@force_compile
    @nospecialize t807_a
    return (t808_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t808_a
        return t803_g(t807_a, t808_a)
end
end
# source lib.ml:292:12894
function t809_g(t810_a, t811_a)
    Base.Experimental.@force_compile
    @nospecialize t810_a
    @nospecialize t811_a
    t812_bl = t803_g(t810_a, t811_a)
    t813_br = false
    if t812_bl
        t813_br = t803_g(t811_a, t810_a)
    end
    return t813_br
end
function t809_g(t814_a)
    Base.Experimental.@force_compile
    @nospecialize t814_a
    return (t815_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t815_a
        return t809_g(t814_a, t815_a)
end
end
# source lib.ml:298:13186
function t816_g(t817_a, t818_a)
    Base.Experimental.@force_compile
    @nospecialize t817_a
    @nospecialize t818_a
    t819_scrut = t818_a
    t820_m = nothing
    t821_md = false
    if !t821_md
        l823_x = nothing
        l824_y = nothing
        l822_t = nothing
        if ((t819_scrut) isa PCons)
            l823_x = getfield((getfield((t819_scrut), :head)), 1)
            l824_y = getfield((getfield((t819_scrut), :head)), 2)
            l822_t = getfield((t819_scrut), :tail)
            t825_ar = ml_compare(l823_x, t817_a)
            t826_ifr = nothing
            if (ml_eq(t825_ar, 0))
                t826_ifr = l824_y
            else
                t826_ifr = t816_g(t817_a, l822_t)
            end
            t820_m = t826_ifr
            t821_md = true
        end
    end
    if !t821_md
        if ((t819_scrut) isa PNil)
            t820_m = ml_failwith("find")
            t821_md = true
        end
    end
    if !t821_md
        throw(Match_failure("lib.ml", 299, 2))
    end
    return t820_m
end
function t816_g(t827_a)
    Base.Experimental.@force_compile
    @nospecialize t827_a
    return (t828_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t828_a
        return t816_g(t827_a, t828_a)
end
end
# source lib.ml:303:13307
function t829_g(t830_a, t831_a)
    Base.Experimental.@force_compile
    @nospecialize t830_a
    @nospecialize t831_a
    t832_scrut = t831_a
    t833_m = nothing
    t834_md = false
    if !t834_md
        l836_x = nothing
        l837_y = nothing
        l835_t = nothing
        if ((t832_scrut) isa PCons)
            l836_x = getfield((getfield((t832_scrut), :head)), 1)
            l837_y = getfield((getfield((t832_scrut), :head)), 2)
            l835_t = getfield((t832_scrut), :tail)
            t838_ar = ml_compare(l837_y, t830_a)
            t839_ifr = nothing
            if (ml_eq(t838_ar, 0))
                t839_ifr = l836_x
            else
                t839_ifr = t829_g(t830_a, l835_t)
            end
            t833_m = t839_ifr
            t834_md = true
        end
    end
    if !t834_md
        if ((t832_scrut) isa PNil)
            t833_m = ml_failwith("find")
            t834_md = true
        end
    end
    if !t834_md
        throw(Match_failure("lib.ml", 304, 2))
    end
    return t833_m
end
function t829_g(t840_a)
    Base.Experimental.@force_compile
    @nospecialize t840_a
    return (t841_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t841_a
        return t829_g(t840_a, t841_a)
end
end
# source lib.ml:312:13677
function t842_g(t843_a, t844_a)
    Base.Experimental.@force_compile
    @nospecialize t843_a
    @nospecialize t844_a
    t845_scrut = (t843_a, t844_a)
    t846_m = nothing
    t847_md = false
    if !t847_md
        if (((getfield((t845_scrut), 1)) isa PNil) && ((getfield((t845_scrut), 2)) isa PNil))
            t846_m = NIL
            t847_md = true
        end
    end
    if !t847_md
        l849_h1 = nothing
        l848_t1 = nothing
        l851_h2 = nothing
        l850_t2 = nothing
        if (((getfield((t845_scrut), 1)) isa PCons) && ((getfield((t845_scrut), 2)) isa PCons))
            l849_h1 = getfield((getfield((t845_scrut), 1)), :head)
            l848_t1 = getfield((getfield((t845_scrut), 1)), :tail)
            l851_h2 = getfield((getfield((t845_scrut), 2)), :head)
            l850_t2 = getfield((getfield((t845_scrut), 2)), :tail)
            t852_c = t842_g(l848_t1, l850_t2)
            t846_m = PCons((l849_h1, l851_h2), t852_c)
            t847_md = true
        end
    end
    if !t847_md
        t846_m = ml_failwith("zip")
        t847_md = true
    end
    if !t847_md
        throw(Match_failure("lib.ml", 313, 2))
    end
    return t846_m
end
function t842_g(t853_a)
    Base.Experimental.@force_compile
    @nospecialize t853_a
    return (t854_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t854_a
        return t842_g(t853_a, t854_a)
end
end
# source lib.ml:318:13819
function t855_g(t856_a)
    Base.Experimental.@force_compile
    @nospecialize t856_a
    t857_m = nothing
    t858_md = false
    if !t858_md
        if ((t856_a) isa PNil)
            t857_m = (NIL, NIL)
            t858_md = true
        end
    end
    if !t858_md
        l860_a = nothing
        l861_b = nothing
        l859_rest = nothing
        if ((t856_a) isa PCons)
            l860_a = getfield((getfield((t856_a), :head)), 1)
            l861_b = getfield((getfield((t856_a), :head)), 2)
            l859_rest = getfield((t856_a), :tail)
            t862_lv = t855_g(l859_rest)
            l863_alist = getfield((t862_lv), 1)
            l864_blist = getfield((t862_lv), 2)
            t857_m = (PCons(l860_a, l863_alist), PCons(l861_b, l864_blist))
            t858_md = true
        end
    end
    if !t858_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t857_m
end
# source lib.ml:327:14210
function t865_g(t866_a, t867_a)
    Base.Experimental.@force_compile
    @nospecialize t866_a
    @nospecialize t867_a
    t868_ifr = nothing
    if (ml_eq(t866_a, NIL))
        t868_ifr = NIL
    else
        t869_ar = t325_g(t866_a)
        t870_ar = ((t632_g))(t869_ar)
        t871_lv = t724_g(t870_ar, t867_a)
        l872_l = getfield((t871_lv), 1)
        l873_r = getfield((t871_lv), 2)
        t874_ar = t332_g(t866_a)
        t875_c = t865_g(t874_ar, l873_r)
        t868_ifr = PCons(l872_l, t875_c)
    end
    return t868_ifr
end
function t865_g(t876_a)
    Base.Experimental.@force_compile
    @nospecialize t876_a
    return (t877_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t877_a
        return t865_g(t876_a, t877_a)
end
end
# source lib.ml:336:14582
function t878_g(t879_a, t880_a)
    Base.Experimental.@force_compile
    @nospecialize t879_a
    @nospecialize t880_a
    t881_scrut = t880_a
    t882_m = nothing
    t883_md = false
    if !t883_md
        if ((t881_scrut) isa PNil)
            t882_m = nothing
            t883_md = true
        end
    end
    if !t883_md
        l885_h = nothing
        l884_t = nothing
        if ((t881_scrut) isa PCons)
            l885_h = getfield((t881_scrut), :head)
            l884_t = getfield((t881_scrut), :tail)
            t886_disc = ((t879_a))(l885_h)
            t882_m = t878_g(t879_a, l884_t)
            t883_md = true
        end
    end
    if !t883_md
        throw(Match_failure("lib.ml", 337, 2))
    end
    return t882_m
end
function t878_g(t887_a)
    Base.Experimental.@force_compile
    @nospecialize t887_a
    return (t888_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t888_a
        return t878_g(t887_a, t888_a)
end
end
# source lib.ml:345:14909
function t889_g(t890_a, t891_a)
    Base.Experimental.@force_compile
    @nospecialize t890_a
    @nospecialize t891_a
    t892_scrut = t891_a
    t893_m = nothing
    t894_md = false
    if !t894_md
        if ((t892_scrut) isa PNil)
            t893_m = NIL
            t894_md = true
        end
    end
    if !t894_md
        l896_piv = nothing
        l895_rest = nothing
        if ((t892_scrut) isa PCons)
            l896_piv = getfield((t892_scrut), :head)
            l895_rest = getfield((t892_scrut), :tail)
            t897_ar = ((t890_a))(l896_piv)
            t898_lv = t653_g(t897_ar, l895_rest)
            l899_r = getfield((t898_lv), 1)
            l900_l = getfield((t898_lv), 2)
            t901_c = t889_g(t890_a, l899_r)
            t902_ar = PCons(l896_piv, t901_c)
            t903_ar = t889_g(t890_a, l900_l)
            t893_m = ml_append_list(t903_ar, t902_ar)
            t894_md = true
        end
    end
    if !t894_md
        throw(Match_failure("lib.ml", 346, 2))
    end
    return t893_m
end
function t889_g(t904_a)
    Base.Experimental.@force_compile
    @nospecialize t904_a
    return (t905_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t905_a
        return t889_g(t904_a, t905_a)
end
end
# source lib.ml:356:15308
function t906_g(t907_a)
    Base.Experimental.@force_compile
    @nospecialize t907_a
    t908_scrut = t907_a
    t909_m = nothing
    t910_md = false
    if !t910_md
        l913_x = nothing
        l912_t = nothing
        l911_y = nothing
        if (((t908_scrut) isa PCons) && ((getfield((t908_scrut), :tail)) isa PCons))
            l913_x = getfield((t908_scrut), :head)
            l912_t = getfield((t908_scrut), :tail)
            l911_y = getfield((getfield((t908_scrut), :tail)), :head)
            l914_t_ = t906_g(l912_t)
            t915_ar = ml_compare(l913_x, l911_y)
            t916_ifr = nothing
            if (ml_eq(t915_ar, 0))
                t916_ifr = l914_t_
            else
                t917_ifr = nothing
                if (ml_phys_eq(l914_t_, l912_t))
                    t917_ifr = t907_a
                else
                    t917_ifr = PCons(l913_x, l914_t_)
                end
                t916_ifr = t917_ifr
            end
            t909_m = t916_ifr
            t910_md = true
        end
    end
    if !t910_md
        t909_m = t907_a
        t910_md = true
    end
    if !t910_md
        throw(Match_failure("lib.ml", 357, 2))
    end
    return t909_m
end
# source lib.ml:367:15738
function t918_g(t919_a)
    Base.Experimental.@force_compile
    @nospecialize t919_a
    t923_ar = t889_g((t920_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t920_a
        return (t921_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t921_a
            t922_ar = ml_compare(t920_a, t921_a)
    return ml_le(t922_ar, 0)
end
end, t919_a)
    return t906_g(t923_ar)
end
# source lib.ml:373:16041
function t924_g(t925_a)
    Base.Experimental.@force_compile
    @nospecialize t925_a
    return t450_g(ml_curried(ml_string_concat, 2), t925_a, "")
end
# source lib.ml:375:16076
function t926_g(t927_a)
    Base.Experimental.@force_compile
    @nospecialize t927_a
    t928_cell = MLRef(nothing)
    t928_cell[] = (t929_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t929_a
        return (t930_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t930_a
            t931_ifr = nothing
            if (ml_lt(t929_a, 0))
                t931_ifr = t930_a
            else
                t932_c = ml_string_sub(t927_a, t929_a, 1)
                t933_ar = PCons(t932_c, t930_a)
                t934_ar = ml_isub(t929_a, 1)
                t931_ifr = (((t928_cell[]))(t934_ar))(t933_ar)
            end
    return t931_ifr
end
end
    t935_ar = ml_string_length(t927_a)
    t936_ar = ml_isub(t935_ar, 1)
    return (((t928_cell[]))(t936_ar))(NIL)
end
# source lib.ml:385:16462
const t937_g = let
    t938_cell = MLRef(nothing)
    t938_cell[] = (t939_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t939_a
        return (t940_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t940_a
            t941_ifr = nothing
            if (ml_eq(t940_a, 0))
                t941_ifr = t939_a
            else
                t942_ar = ml_imod(t939_a, t940_a)
                t941_ifr = (((t938_cell[]))(t940_a))(t942_ar)
            end
    return t941_ifr
end
end
    (t943_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t943_a
        return (t944_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t944_a
            l945_x_ = ml_iabs(t943_a)
            l946_y_ = ml_iabs(t944_a)
            t947_ifr = nothing
            if (ml_lt(l945_x_, l946_y_))
                t947_ifr = (((t938_cell[]))(l946_y_))(l945_x_)
            else
                t947_ifr = (((t938_cell[]))(l945_x_))(l946_y_)
            end
    return t947_ifr
end
end
end
# source lib.ml:395:16881
const t948_g = let
    bn_num_of_int(0)
end
const t949_g = let
    bn_num_of_int(1)
end
const t950_g = let
    bn_num_of_int(2)
end
const t951_g = let
    bn_num_of_int(10)
end
# source lib.ml:400:16958
function t952_g(t953_a)
    Base.Experimental.@force_compile
    @nospecialize t953_a
    t954_ar = bn_num_of_int(t953_a)
    return bn_power_num(t950_g, t954_ar)
end
# source lib.ml:401:16997
function t955_g(t956_a)
    Base.Experimental.@force_compile
    @nospecialize t956_a
    t957_ar = bn_num_of_int(t956_a)
    return bn_power_num(t951_g, t957_ar)
end
# source lib.ml:403:17039
const t958_g = let
    (((t301_g))(ml_fst))(bn_numdom)
end
const t959_g = let
    (((t301_g))(ml_snd))(bn_numdom)
end
# source lib.ml:408:17154
function t960_g(t961_a, t962_a)
    Base.Experimental.@force_compile
    @nospecialize t961_a
    @nospecialize t962_a
    t963_bl = bn_eq_slash(t961_a, t948_g)
    t964_br = false
    if t963_bl
        t964_br = bn_eq_slash(t962_a, t948_g)
    end
    t965_ifr = nothing
    if (t964_br)
        t965_ifr = t948_g
    else
        t966_ar = bn_gcd_num(t961_a, t962_a)
        t967_ar = bn_mul_slash(t961_a, t962_a)
        t968_ar = bn_div_slash(t967_ar, t966_ar)
        t965_ifr = bn_abs_num(t968_ar)
    end
    return t965_ifr
end
function t960_g(t969_a)
    Base.Experimental.@force_compile
    @nospecialize t969_a
    return (t970_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t970_a
        return t960_g(t969_a, t970_a)
end
end
# source lib.ml:412:17256
const t971_g = let
    l972_digits = PCons("0", PCons("1", PCons("2", PCons("3", PCons("4", PCons("5", PCons("6", PCons("7", PCons("8", PCons("9", PCons("a", PCons("b", PCons("c", PCons("d", PCons("e", PCons("f", NIL))))))))))))))))
    t973_cell = MLRef(nothing)
    t973_cell[] = (t974_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t974_a
        return (t975_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t975_a
            l976_n0 = bn_mod_num(t975_a, t974_a)
            l977_n1 = bn_quo_num(t975_a, t974_a)
            t978_ar = bn_int_of_num(l976_n0)
            l979_d0 = t366_g(t978_ar, l972_digits)
            t980_ifr = nothing
            if (bn_eq_slash(l977_n1, t948_g))
                t980_ifr = l979_d0
            else
                t981_ar = (((t973_cell[]))(t974_a))(l977_n1)
                t980_ifr = ml_string_concat(t981_ar, l979_d0)
            end
    return t980_ifr
end
end
    (t982_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t982_a
        return (t983_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t983_a
            t984_ar = bn_num_of_int(t982_a)
    return (((t973_cell[]))(t984_ar))(t983_a)
end
end
end
# source lib.ml:421:17632
function t985_g(t986_a)
    Base.Experimental.@force_compile
    @nospecialize t986_a
    t987_ar = (((t971_g))(16))(t986_a)
    return ml_string_concat("0x", t987_ar)
end
# source lib.ml:427:17933
function t988_g(t989_a, t990_a, t991_a)
    Base.Experimental.@force_compile
    @nospecialize t989_a
    @nospecialize t990_a
    @nospecialize t991_a
    t992_scrut = t990_a
    t993_m = nothing
    t994_md = false
    if !t994_md
        l996_h1 = nothing
        l995_t1 = nothing
        if ((t992_scrut) isa PCons)
            l996_h1 = getfield((t992_scrut), :head)
            l995_t1 = getfield((t992_scrut), :tail)
            t997_ar = t988_g(t989_a, l995_t1, t991_a)
            t993_m = t450_g((t998_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t998_a
                return (t999_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t999_a
                    t1000_c = (((t989_a))(l996_h1))(t998_a)
    return PCons(t1000_c, t999_a)
end
end, t991_a, t997_ar)
            t994_md = true
        end
    end
    if !t994_md
        if ((t992_scrut) isa PNil)
            t993_m = NIL
            t994_md = true
        end
    end
    if !t994_md
        throw(Match_failure("lib.ml", 428, 2))
    end
    return t993_m
end
function t988_g(t1001_a)
    Base.Experimental.@force_compile
    @nospecialize t1001_a
    return (t1002_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1002_a
        return (t1003_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1003_a
        return t988_g(t1001_a, t1002_a, t1003_a)
end
end
end
# source lib.ml:436:18301
function t1004_g(t1005_a)
    Base.Experimental.@force_compile
    @nospecialize t1005_a
    t1006_disc = ml_format_print_string(t1005_a)
    return ml_format_print_newline(nothing)
end
# source lib.ml:443:18608
function t1007_g(t1008_a, t1009_a)
    Base.Experimental.@force_compile
    @nospecialize t1008_a
    @nospecialize t1009_a
    t1010_ifr = nothing
    if (t1008_a)
        t1011_ar = ml_string_concat("Warning: ", t1009_a)
        t1010_ifr = t1004_g(t1011_ar)
    end
    return t1010_ifr
end
function t1007_g(t1012_a)
    Base.Experimental.@force_compile
    @nospecialize t1012_a
    return (t1013_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1013_a
        return t1007_g(t1012_a, t1013_a)
end
end
# source lib.ml:450:18916
const t1014_g = let
    ml_ref(true)
end
# source lib.ml:451:18941
const t1015_g = let
    ml_ref(true)
end
# source lib.ml:457:19214
function t1016_g(t1017_a)
    Base.Experimental.@force_compile
    @nospecialize t1017_a
    t1018_ifr = nothing
    if (ml_deref(t1014_g))
        t1018_ifr = t1004_g(t1017_a)
    end
    return t1018_ifr
end
# source lib.ml:464:19509
function t1019_g(t1020_a, t1021_a)
    Base.Experimental.@force_compile
    @nospecialize t1020_a
    @nospecialize t1021_a
    t1022_ar = ml_deref(t1015_g)
    t1023_ifr = nothing
    if (ml_not(t1022_ar))
        t1023_ifr = ((t1020_a))(t1021_a)
    else
        l1024_start_time = ml_sys_time(nothing)
        t1025_tryr = nothing
        try
            l1027_result = ((t1020_a))(t1021_a)
            l1028_finish_time = ml_sys_time(nothing)
            t1029_ar = ml_fsub(l1028_finish_time, l1024_start_time)
            t1030_ar = ml_string_of_float(t1029_ar)
            t1031_ar = ml_string_concat("CPU time (user): ", t1030_ar)
            t1032_disc = t1004_g(t1031_ar)
            t1025_tryr = l1027_result
        catch t1033_exn
            if !(t1033_exn isa MLException); rethrow(); end
            t1026_tryd = false
            if !t1026_tryd
                l1034_e = t1033_exn
                l1035_finish_time = ml_sys_time(nothing)
                l1036_msg = ml_printexc_to_string(l1034_e)
                t1037_ar = ml_string_concat(": ", l1036_msg)
                t1038_ar = ml_fsub(l1035_finish_time, l1024_start_time)
                t1039_ar = ml_string_of_float(t1038_ar)
                t1040_ar = ml_string_concat(t1039_ar, t1037_ar)
                t1041_ar = ml_string_concat("Failed after (user) CPU time of ", t1040_ar)
                t1042_disc = t1004_g(t1041_ar)
                t1025_tryr = ml_raise(l1034_e)
                t1026_tryd = true
            end
            if !t1026_tryd; rethrow(); end
        end
        t1023_ifr = t1025_tryr
    end
    return t1023_ifr
end
function t1019_g(t1043_a)
    Base.Experimental.@force_compile
    @nospecialize t1043_a
    return (t1044_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1044_a
        return t1019_g(t1043_a, t1044_a)
end
end
# source lib.ml:482:20220
function t1045_g(t1046_a, t1047_a, t1048_a)
    Base.Experimental.@force_compile
    @nospecialize t1046_a
    @nospecialize t1047_a
    @nospecialize t1048_a
    t1049_scrut = t1047_a
    t1050_m = nothing
    t1051_md = false
    if !t1051_md
        if ((t1049_scrut) isa PNil)
            t1050_m = t1048_a
            t1051_md = true
        end
    end
    if !t1051_md
        l1053_x = nothing
        l1054_y = nothing
        l1052_t = nothing
        if ((t1049_scrut) isa PCons)
            l1053_x = getfield((getfield((t1049_scrut), :head)), 1)
            l1054_y = getfield((getfield((t1049_scrut), :head)), 2)
            l1052_t = getfield((t1049_scrut), :tail)
            t1055_ar = ml_compare(l1053_x, t1046_a)
            t1056_ifr = nothing
            if (ml_eq(t1055_ar, 0))
                t1056_ifr = l1054_y
            else
                t1056_ifr = t1045_g(t1046_a, l1052_t, t1048_a)
            end
            t1050_m = t1056_ifr
            t1051_md = true
        end
    end
    if !t1051_md
        throw(Match_failure("lib.ml", 483, 2))
    end
    return t1050_m
end
function t1045_g(t1057_a)
    Base.Experimental.@force_compile
    @nospecialize t1057_a
    return (t1058_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1058_a
        return (t1059_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1059_a
        return t1045_g(t1057_a, t1058_a, t1059_a)
end
end
end
# source lib.ml:487:20333
function t1060_g(t1061_a, t1062_a, t1063_a)
    Base.Experimental.@force_compile
    @nospecialize t1061_a
    @nospecialize t1062_a
    @nospecialize t1063_a
    t1064_scrut = t1062_a
    t1065_m = nothing
    t1066_md = false
    if !t1066_md
        if ((t1064_scrut) isa PNil)
            t1065_m = t1063_a
            t1066_md = true
        end
    end
    if !t1066_md
        l1068_x = nothing
        l1069_y = nothing
        l1067_t = nothing
        if ((t1064_scrut) isa PCons)
            l1068_x = getfield((getfield((t1064_scrut), :head)), 1)
            l1069_y = getfield((getfield((t1064_scrut), :head)), 2)
            l1067_t = getfield((t1064_scrut), :tail)
            t1070_ar = ml_compare(l1069_y, t1061_a)
            t1071_ifr = nothing
            if (ml_eq(t1070_ar, 0))
                t1071_ifr = l1068_x
            else
                t1071_ifr = t1060_g(t1061_a, l1067_t, t1063_a)
            end
            t1065_m = t1071_ifr
            t1066_md = true
        end
    end
    if !t1066_md
        throw(Match_failure("lib.ml", 488, 2))
    end
    return t1065_m
end
function t1060_g(t1072_a)
    Base.Experimental.@force_compile
    @nospecialize t1072_a
    return (t1073_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1073_a
        return (t1074_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1074_a
        return t1060_g(t1072_a, t1073_a, t1074_a)
end
end
end
# source lib.ml:496:20695
function t1075_g(t1076_a, t1077_a)
    Base.Experimental.@force_compile
    @nospecialize t1076_a
    @nospecialize t1077_a
    t1078_scrut = t1077_a
    t1079_m = nothing
    t1080_md = false
    if !t1080_md
        l1082_h = nothing
        l1081_t = nothing
        if ((t1078_scrut) isa PCons)
            l1082_h = getfield((t1078_scrut), :head)
            l1081_t = getfield((t1078_scrut), :tail)
            l1083_h_ = ((t1076_a))(l1082_h)
            l1084_t_ = t1075_g(t1076_a, l1081_t)
            t1085_bl = ml_phys_eq(l1083_h_, l1082_h)
            t1086_br = false
            if t1085_bl
                t1086_br = ml_phys_eq(l1084_t_, l1081_t)
            end
            t1087_ifr = nothing
            if (t1086_br)
                t1087_ifr = t1077_a
            else
                t1087_ifr = PCons(l1083_h_, l1084_t_)
            end
            t1079_m = t1087_ifr
            t1080_md = true
        end
    end
    if !t1080_md
        t1079_m = t1077_a
        t1080_md = true
    end
    if !t1080_md
        throw(Match_failure("lib.ml", 497, 2))
    end
    return t1079_m
end
function t1075_g(t1088_a)
    Base.Experimental.@force_compile
    @nospecialize t1088_a
    return (t1089_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1089_a
        return t1075_g(t1088_a, t1089_a)
end
end
# source lib.ml:506:21083
function t1090_g(t1091_a, t1092_a, t1093_a)
    Base.Experimental.@force_compile
    @nospecialize t1091_a
    @nospecialize t1092_a
    @nospecialize t1093_a
    t1094_scrut = t1092_a
    t1095_m = nothing
    t1096_md = false
    if !t1096_md
        if ((t1094_scrut) isa PNil)
            t1095_m = t1093_a
            t1096_md = true
        end
    end
    if !t1096_md
        l1098_h1 = nothing
        l1097_t1 = nothing
        if ((t1094_scrut) isa PCons)
            l1098_h1 = getfield((t1094_scrut), :head)
            l1097_t1 = getfield((t1094_scrut), :tail)
            t1099_scrut = t1093_a
            t1100_m = nothing
            t1101_md = false
            if !t1101_md
                if ((t1099_scrut) isa PNil)
                    t1100_m = t1092_a
                    t1101_md = true
                end
            end
            if !t1101_md
                l1103_h2 = nothing
                l1102_t2 = nothing
                if ((t1099_scrut) isa PCons)
                    l1103_h2 = getfield((t1099_scrut), :head)
                    l1102_t2 = getfield((t1099_scrut), :tail)
                    t1104_ifr = nothing
                    if ((((t1091_a))(l1098_h1))(l1103_h2))
                        t1105_c = t1090_g(t1091_a, l1097_t1, t1093_a)
                        t1104_ifr = PCons(l1098_h1, t1105_c)
                    else
                        t1106_c = t1090_g(t1091_a, t1092_a, l1102_t2)
                        t1104_ifr = PCons(l1103_h2, t1106_c)
                    end
                    t1100_m = t1104_ifr
                    t1101_md = true
                end
            end
            if !t1101_md
                throw(Match_failure("lib.ml", 509, 14))
            end
            t1095_m = t1100_m
            t1096_md = true
        end
    end
    if !t1096_md
        throw(Match_failure("lib.ml", 507, 2))
    end
    return t1095_m
end
function t1090_g(t1107_a)
    Base.Experimental.@force_compile
    @nospecialize t1107_a
    return (t1108_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1108_a
        return (t1109_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1109_a
        return t1090_g(t1107_a, t1108_a, t1109_a)
end
end
end
# source lib.ml:514:21313
function t1110_g(t1111_a)
    Base.Experimental.@force_compile
    @nospecialize t1111_a
    t1112_cell = MLRef(nothing)
    t1112_cell[] = (t1113_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1113_a
        return (t1114_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1114_a
            t1115_scrut = (t1113_a, t1114_a)
            t1116_m = nothing
            t1117_md = false
            if !t1117_md
                l1118_s = nothing
                if ((((getfield((t1115_scrut), 1)) isa PCons) && ((getfield((getfield((t1115_scrut), 1)), :tail)) isa PNil)) && ((getfield((t1115_scrut), 2)) isa PNil))
                    l1118_s = getfield((getfield((t1115_scrut), 1)), :head)
                    t1116_m = l1118_s
                    t1117_md = true
                end
            end
            if !t1117_md
                l1119_l = nothing
                if ((getfield((t1115_scrut), 2)) isa PNil)
                    l1119_l = getfield((t1115_scrut), 1)
                    t1116_m = (((t1112_cell[]))(NIL))(l1119_l)
                    t1117_md = true
                end
            end
            if !t1117_md
                l1120_l = nothing
                l1121_s1 = nothing
                if (((getfield((t1115_scrut), 2)) isa PCons) && ((getfield((getfield((t1115_scrut), 2)), :tail)) isa PNil))
                    l1120_l = getfield((t1115_scrut), 1)
                    l1121_s1 = getfield((getfield((t1115_scrut), 2)), :head)
                    t1116_m = (((t1112_cell[]))(PCons(l1121_s1, l1120_l)))(NIL)
                    t1117_md = true
                end
            end
            if !t1117_md
                l1122_l = nothing
                l1125_s1 = nothing
                l1124_s2 = nothing
                l1123_ss = nothing
                if (((getfield((t1115_scrut), 2)) isa PCons) && ((getfield((getfield((t1115_scrut), 2)), :tail)) isa PCons))
                    l1122_l = getfield((t1115_scrut), 1)
                    l1125_s1 = getfield((getfield((t1115_scrut), 2)), :head)
                    l1124_s2 = getfield((getfield((getfield((t1115_scrut), 2)), :tail)), :head)
                    l1123_ss = getfield((getfield((getfield((t1115_scrut), 2)), :tail)), :tail)
                    t1126_c = t1090_g(t1111_a, l1125_s1, l1124_s2)
                    t1127_ar = PCons(t1126_c, l1122_l)
                    t1116_m = (((t1112_cell[]))(t1127_ar))(l1123_ss)
                    t1117_md = true
                end
            end
            if !t1117_md
                throw(Match_failure("lib.ml", 516, 4))
            end
    return t1116_m
end
end
    return (t1128_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1128_a
        t1129_ifr = nothing
        if (ml_eq(t1128_a, NIL))
            t1129_ifr = NIL
        else
            t1131_ar = (((t339_g))((t1130_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1130_a
    return PCons(t1130_a, NIL)
end))(t1128_a)
            t1129_ifr = (((t1112_cell[]))(NIL))(t1131_ar)
        end
    return t1129_ifr
end
end
# source lib.ml:527:21866
function t1132_g(t1133_a, t1134_a, t1135_a)
    Base.Experimental.@force_compile
    @nospecialize t1133_a
    @nospecialize t1134_a
    @nospecialize t1135_a
    t1136_ar = ((t1133_a))(t1135_a)
    t1137_ar = ((t1133_a))(t1134_a)
    t1138_ar = ml_compare(t1137_ar, t1136_ar)
    return ml_lt(t1138_ar, 0)
end
function t1132_g(t1139_a)
    Base.Experimental.@force_compile
    @nospecialize t1139_a
    return (t1140_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1140_a
        return (t1141_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1141_a
        return t1132_g(t1139_a, t1140_a, t1141_a)
end
end
end
# source lib.ml:529:21916
function t1142_g(t1143_a, t1144_a, t1145_a)
    Base.Experimental.@force_compile
    @nospecialize t1143_a
    @nospecialize t1144_a
    @nospecialize t1145_a
    t1146_ar = ((t1143_a))(t1145_a)
    t1147_ar = ((t1143_a))(t1144_a)
    t1148_ar = ml_compare(t1147_ar, t1146_ar)
    return ml_gt(t1148_ar, 0)
end
function t1142_g(t1149_a)
    Base.Experimental.@force_compile
    @nospecialize t1149_a
    return (t1150_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1150_a
        return (t1151_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1151_a
        return t1142_g(t1149_a, t1150_a, t1151_a)
end
end
end
# source lib.ml:540:22607
# source lib.ml:549:22959
const t1152_g = let
    _Cs4
end
# source lib.ml:555:23225
function t1153_g(t1154_a)
    Base.Experimental.@force_compile
    @nospecialize t1154_a
    t1155_scrut = t1154_a
    t1156_m = nothing
    t1157_md = false
    if !t1157_md
        if ((t1155_scrut) isa _C3)
            t1156_m = true
            t1157_md = true
        end
    end
    if !t1157_md
        t1156_m = false
        t1157_md = true
    end
    if !t1157_md
        throw(Match_failure("lib.ml", 556, 2))
    end
    return t1156_m
end
# source lib.ml:564:23538
const t1158_g = let
    t1159_cell = MLRef(nothing)
    t1159_cell[] = (t1160_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1160_a
        return (t1161_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1161_a
            t1162_scrut = t1161_a
            t1163_m = nothing
            t1164_md = false
            if !t1164_md
                if ((t1162_scrut) isa PNil)
                    t1163_m = NIL
                    t1164_md = true
                end
            end
            if !t1164_md
                l1166_x = nothing
                l1167_y = nothing
                l1165_t = nothing
                if ((t1162_scrut) isa PCons)
                    l1166_x = getfield((getfield((t1162_scrut), :head)), 1)
                    l1167_y = getfield((getfield((t1162_scrut), :head)), 2)
                    l1165_t = getfield((t1162_scrut), :tail)
                    t1168_c = (((t1159_cell[]))(t1160_a))(l1165_t)
                    t1169_tp = ((t1160_a))(l1167_y)
                    t1170_c = (l1166_x, t1169_tp)
                    t1163_m = PCons(t1170_c, t1168_c)
                    t1164_md = true
                end
            end
            if !t1164_md
                throw(Match_failure("lib.ml", 566, 4))
            end
    return t1163_m
end
end
    t1171_cell = MLRef(nothing)
    t1171_cell[] = (t1172_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1172_a
        return (t1173_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1173_a
            t1174_scrut = t1173_a
            t1175_m = nothing
            t1176_md = false
            if !t1176_md
                if ((t1174_scrut) isa _C3)
                    t1175_m = _Cs4
                    t1176_md = true
                end
            end
            if !t1176_md
                l1177_h = nothing
                l1178_l = nothing
                if ((t1174_scrut) isa _C5)
                    l1177_h = getfield((t1174_scrut), :f1)
                    l1178_l = getfield((t1174_scrut), :f2)
                    t1179_c = (((t1159_cell[]))(t1172_a))(l1178_l)
                    t1175_m = _C5(l1177_h, t1179_c)
                    t1176_md = true
                end
            end
            if !t1176_md
                l1180_p = nothing
                l1181_b = nothing
                l1182_l = nothing
                l1183_r = nothing
                if ((t1174_scrut) isa _C6)
                    l1180_p = getfield((t1174_scrut), :f1)
                    l1181_b = getfield((t1174_scrut), :f2)
                    l1182_l = getfield((t1174_scrut), :f3)
                    l1183_r = getfield((t1174_scrut), :f4)
                    t1184_c = (((t1171_cell[]))(t1172_a))(l1183_r)
                    t1185_c = (((t1171_cell[]))(t1172_a))(l1182_l)
                    t1175_m = _C6(l1180_p, l1181_b, t1185_c, t1184_c)
                    t1176_md = true
                end
            end
            if !t1176_md
                throw(Match_failure("lib.ml", 570, 4))
            end
    return t1175_m
end
end
    t1171_cell[]
end
# source lib.ml:580:24060
const t1186_g = let
    t1187_cell = MLRef(nothing)
    t1187_cell[] = (t1188_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1188_a
        return (t1189_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1189_a
            return (t1190_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1190_a
                t1191_scrut = t1190_a
                t1192_m = nothing
                t1193_md = false
                if !t1193_md
                    if ((t1191_scrut) isa PNil)
                        t1192_m = t1189_a
                        t1193_md = true
                    end
                end
                if !t1193_md
                    l1195_x = nothing
                    l1196_y = nothing
                    l1194_t = nothing
                    if ((t1191_scrut) isa PCons)
                        l1195_x = getfield((getfield((t1191_scrut), :head)), 1)
                        l1196_y = getfield((getfield((t1191_scrut), :head)), 2)
                        l1194_t = getfield((t1191_scrut), :tail)
                        t1197_ar = ((((t1188_a))(t1189_a))(l1195_x))(l1196_y)
                        t1192_m = ((((t1187_cell[]))(t1188_a))(t1197_ar))(l1194_t)
                        t1193_md = true
                    end
                end
                if !t1193_md
                    throw(Match_failure("lib.ml", 582, 4))
                end
    return t1192_m
end
end
end
    t1198_cell = MLRef(nothing)
    t1198_cell[] = (t1199_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1199_a
        return (t1200_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1200_a
            return (t1201_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1201_a
                t1202_scrut = t1201_a
                t1203_m = nothing
                t1204_md = false
                if !t1204_md
                    if ((t1202_scrut) isa _C3)
                        t1203_m = t1200_a
                        t1204_md = true
                    end
                end
                if !t1204_md
                    l1205_h = nothing
                    l1206_l = nothing
                    if ((t1202_scrut) isa _C5)
                        l1205_h = getfield((t1202_scrut), :f1)
                        l1206_l = getfield((t1202_scrut), :f2)
                        t1203_m = ((((t1187_cell[]))(t1199_a))(t1200_a))(l1206_l)
                        t1204_md = true
                    end
                end
                if !t1204_md
                    l1207_p = nothing
                    l1208_b = nothing
                    l1209_l = nothing
                    l1210_r = nothing
                    if ((t1202_scrut) isa _C6)
                        l1207_p = getfield((t1202_scrut), :f1)
                        l1208_b = getfield((t1202_scrut), :f2)
                        l1209_l = getfield((t1202_scrut), :f3)
                        l1210_r = getfield((t1202_scrut), :f4)
                        t1211_ar = ((((t1198_cell[]))(t1199_a))(t1200_a))(l1209_l)
                        t1203_m = ((((t1198_cell[]))(t1199_a))(t1211_ar))(l1210_r)
                        t1204_md = true
                    end
                end
                if !t1204_md
                    throw(Match_failure("lib.ml", 586, 4))
                end
    return t1203_m
end
end
end
    t1198_cell[]
end
# source lib.ml:592:24335
const t1212_g = let
    t1213_cell = MLRef(nothing)
    t1213_cell[] = (t1214_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1214_a
        return (t1215_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1215_a
            return (t1216_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1216_a
                t1217_scrut = t1215_a
                t1218_m = nothing
                t1219_md = false
                if !t1219_md
                    if ((t1217_scrut) isa PNil)
                        t1218_m = t1216_a
                        t1219_md = true
                    end
                end
                if !t1219_md
                    l1221_x = nothing
                    l1222_y = nothing
                    l1220_t = nothing
                    if ((t1217_scrut) isa PCons)
                        l1221_x = getfield((getfield((t1217_scrut), :head)), 1)
                        l1222_y = getfield((getfield((t1217_scrut), :head)), 2)
                        l1220_t = getfield((t1217_scrut), :tail)
                        t1223_ar = ((((t1213_cell[]))(t1214_a))(l1220_t))(t1216_a)
                        t1218_m = ((((t1214_a))(l1221_x))(l1222_y))(t1223_ar)
                        t1219_md = true
                    end
                end
                if !t1219_md
                    throw(Match_failure("lib.ml", 594, 4))
                end
    return t1218_m
end
end
end
    t1224_cell = MLRef(nothing)
    t1224_cell[] = (t1225_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1225_a
        return (t1226_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1226_a
            return (t1227_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1227_a
                t1228_scrut = t1226_a
                t1229_m = nothing
                t1230_md = false
                if !t1230_md
                    if ((t1228_scrut) isa _C3)
                        t1229_m = t1227_a
                        t1230_md = true
                    end
                end
                if !t1230_md
                    l1231_h = nothing
                    l1232_l = nothing
                    if ((t1228_scrut) isa _C5)
                        l1231_h = getfield((t1228_scrut), :f1)
                        l1232_l = getfield((t1228_scrut), :f2)
                        t1229_m = ((((t1213_cell[]))(t1225_a))(l1232_l))(t1227_a)
                        t1230_md = true
                    end
                end
                if !t1230_md
                    l1233_p = nothing
                    l1234_b = nothing
                    l1235_l = nothing
                    l1236_r = nothing
                    if ((t1228_scrut) isa _C6)
                        l1233_p = getfield((t1228_scrut), :f1)
                        l1234_b = getfield((t1228_scrut), :f2)
                        l1235_l = getfield((t1228_scrut), :f3)
                        l1236_r = getfield((t1228_scrut), :f4)
                        t1237_ar = ((((t1224_cell[]))(t1225_a))(l1236_r))(t1227_a)
                        t1229_m = ((((t1224_cell[]))(t1225_a))(l1235_l))(t1237_ar)
                        t1230_md = true
                    end
                end
                if !t1230_md
                    throw(Match_failure("lib.ml", 598, 4))
                end
    return t1229_m
end
end
end
    t1224_cell[]
end
# source lib.ml:608:24851
function t1238_g(t1239_a)
    Base.Experimental.@force_compile
    @nospecialize t1239_a
    t1243_ar = ((((t1186_g))((t1240_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1240_a
        return (t1241_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1241_a
            return (t1242_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1242_a
    return PCons((t1241_a, t1242_a), t1240_a)
end
end
end))(NIL))(t1239_a)
    return t918_g(t1243_ar)
end
# source lib.ml:610:24912
function t1244_g(t1245_a)
    Base.Experimental.@force_compile
    @nospecialize t1245_a
    t1249_ar = ((((t1186_g))((t1246_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1246_a
        return (t1247_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1247_a
            return (t1248_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1248_a
    return PCons(t1247_a, t1246_a)
end
end
end))(NIL))(t1245_a)
    return t918_g(t1249_ar)
end
# source lib.ml:612:24966
function t1250_g(t1251_a)
    Base.Experimental.@force_compile
    @nospecialize t1251_a
    t1255_ar = ((((t1186_g))((t1252_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1252_a
        return (t1253_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1253_a
            return (t1254_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1254_a
    return PCons(t1254_a, t1252_a)
end
end
end))(NIL))(t1251_a)
    return t918_g(t1255_ar)
end
# source lib.ml:618:25261
const t1256_g = let
    t1257_cell = MLRef(nothing)
    t1257_cell[] = (t1258_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1258_a
        return (t1259_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1259_a
            return (t1260_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1260_a
                t1261_scrut = t1258_a
                t1262_m = nothing
                t1263_md = false
                if !t1263_md
                    l1265_a = nothing
                    l1266_b = nothing
                    l1264_t = nothing
                    if ((t1261_scrut) isa PCons)
                        l1265_a = getfield((getfield((t1261_scrut), :head)), 1)
                        l1266_b = getfield((getfield((t1261_scrut), :head)), 2)
                        l1264_t = getfield((t1261_scrut), :tail)
                        l1267_c = ml_compare(t1260_a, l1265_a)
                        t1268_ifr = nothing
                        if (ml_eq(l1267_c, 0))
                            t1268_ifr = l1266_b
                        else
                            t1269_ifr = nothing
                            if (ml_gt(l1267_c, 0))
                                t1269_ifr = ((((t1257_cell[]))(l1264_t))(t1259_a))(t1260_a)
                            else
                                t1269_ifr = ((t1259_a))(t1260_a)
                            end
                            t1268_ifr = t1269_ifr
                        end
                        t1262_m = t1268_ifr
                        t1263_md = true
                    end
                end
                if !t1263_md
                    if ((t1261_scrut) isa PNil)
                        t1262_m = ((t1259_a))(t1260_a)
                        t1263_md = true
                    end
                end
                if !t1263_md
                    throw(Match_failure("lib.ml", 620, 4))
                end
    return t1262_m
end
end
end
    (t1270_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1270_a
        return (t1271_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1271_a
            return (t1272_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1272_a
                l1273_k = ml_hash(t1272_a)
                t1274_cell = MLRef(nothing)
                t1274_cell[] = (t1275_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1275_a
                    t1276_scrut = t1275_a
                    t1277_m = nothing
                    t1278_md = false
                    if !t1278_md
                        l1279_h = nothing
                        l1280_l = nothing
                        if ((t1276_scrut) isa _C5)
                            l1279_h = getfield((t1276_scrut), :f1)
                            l1280_l = getfield((t1276_scrut), :f2)
                            if (ml_eq(l1279_h, l1273_k))
                                t1277_m = ((((t1257_cell[]))(l1280_l))(t1271_a))(t1272_a)
                                t1278_md = true
                            end
                        end
                    end
                    if !t1278_md
                        l1281_p = nothing
                        l1282_b = nothing
                        l1283_l = nothing
                        l1284_r = nothing
                        if ((t1276_scrut) isa _C6)
                            l1281_p = getfield((t1276_scrut), :f1)
                            l1282_b = getfield((t1276_scrut), :f2)
                            l1283_l = getfield((t1276_scrut), :f3)
                            l1284_r = getfield((t1276_scrut), :f4)
                            t1285_ar = ml_isub(l1282_b, 1)
                            t1286_ar = ml_ilxor(l1273_k, l1281_p)
                            t1287_ar = ml_iland(t1286_ar, t1285_ar)
                            if (ml_eq(t1287_ar, 0))
                                t1288_ar = ml_iland(l1273_k, l1282_b)
                                t1289_ifr = nothing
                                if (ml_eq(t1288_ar, 0))
                                    t1289_ifr = l1283_l
                                else
                                    t1289_ifr = l1284_r
                                end
                                t1290_ar = t1289_ifr
                                t1277_m = ((t1274_cell[]))(t1290_ar)
                                t1278_md = true
                            end
                        end
                    end
                    if !t1278_md
                        t1277_m = ((t1271_a))(t1272_a)
                        t1278_md = true
                    end
                    if !t1278_md
                        throw(Match_failure("lib.ml", 627, 6))
                    end
    return t1277_m
end
    return ((t1274_cell[]))(t1270_a)
end
end
end
end
# source lib.ml:634:25743
function t1291_g(t1292_a)
    Base.Experimental.@force_compile
    @nospecialize t1292_a
    return (((t1256_g))(t1292_a))((t1293_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1293_a
    return ml_failwith("apply")
end)
end
# source lib.ml:636:25797
function t1294_g(t1295_a, t1296_a, t1297_a)
    Base.Experimental.@force_compile
    @nospecialize t1295_a
    @nospecialize t1296_a
    @nospecialize t1297_a
    return ((((t1256_g))(t1295_a))((t1298_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1298_a
    return t1297_a
end))(t1296_a)
end
function t1294_g(t1299_a)
    Base.Experimental.@force_compile
    @nospecialize t1299_a
    return (t1300_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1300_a
        return (t1301_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1301_a
        return t1294_g(t1299_a, t1300_a, t1301_a)
end
end
end
# source lib.ml:638:25846
function t1302_g(t1303_a, t1304_a)
    Base.Experimental.@force_compile
    @nospecialize t1303_a
    @nospecialize t1304_a
    t1305_tryr = nothing
    try
        t1307_disc = (((t1291_g))(t1303_a))(t1304_a)
        t1305_tryr = true
    catch t1308_exn
        if !(t1308_exn isa MLException); rethrow(); end
        t1306_tryd = false
        if !t1306_tryd
            if ((t1308_exn) isa HolError)
                t1305_tryr = false
                t1306_tryd = true
            end
        end
        if !t1306_tryd; rethrow(); end
    end
    return t1305_tryr
end
function t1302_g(t1309_a)
    Base.Experimental.@force_compile
    @nospecialize t1309_a
    return (t1310_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1310_a
        return t1302_g(t1309_a, t1310_a)
end
end
# source lib.ml:644:26152
const t1311_g = let
    t1312_cell = MLRef(nothing)
    t1312_cell[] = (t1313_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1313_a
        return (t1314_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1314_a
            t1315_scrut = t1314_a
            t1316_m = nothing
            t1317_md = false
            if !t1317_md
                l1321_ab = nothing
                l1319_a = nothing
                l1320_b = nothing
                l1318_t = nothing
                if ((t1315_scrut) isa PCons)
                    l1321_ab = getfield((t1315_scrut), :head)
                    l1319_a = getfield((getfield((t1315_scrut), :head)), 1)
                    l1320_b = getfield((getfield((t1315_scrut), :head)), 2)
                    l1318_t = getfield((t1315_scrut), :tail)
                    l1322_c = ml_compare(t1313_a, l1319_a)
                    t1323_ifr = nothing
                    if (ml_eq(l1322_c, 0))
                        t1323_ifr = l1318_t
                    else
                        t1324_ifr = nothing
                        if (ml_lt(l1322_c, 0))
                            t1324_ifr = t1314_a
                        else
                            l1325_t_ = (((t1312_cell[]))(t1313_a))(l1318_t)
                            t1326_ifr = nothing
                            if (ml_phys_eq(l1325_t_, l1318_t))
                                t1326_ifr = t1314_a
                            else
                                t1326_ifr = PCons(l1321_ab, l1325_t_)
                            end
                            t1324_ifr = t1326_ifr
                        end
                        t1323_ifr = t1324_ifr
                    end
                    t1316_m = t1323_ifr
                    t1317_md = true
                end
            end
            if !t1317_md
                if ((t1315_scrut) isa PNil)
                    t1316_m = NIL
                    t1317_md = true
                end
            end
            if !t1317_md
                throw(Match_failure("lib.ml", 646, 4))
            end
    return t1316_m
end
end
    (t1327_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1327_a
        l1328_k = ml_hash(t1327_a)
        t1329_cell = MLRef(nothing)
        t1329_cell[] = (t1330_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1330_a
            t1331_scrut = t1330_a
            t1332_m = nothing
            t1333_md = false
            if !t1333_md
                l1334_h = nothing
                l1335_l = nothing
                if ((t1331_scrut) isa _C5)
                    l1334_h = getfield((t1331_scrut), :f1)
                    l1335_l = getfield((t1331_scrut), :f2)
                    if (ml_eq(l1334_h, l1328_k))
                        l1336_l_ = (((t1312_cell[]))(t1327_a))(l1335_l)
                        t1337_ifr = nothing
                        if (ml_phys_eq(l1336_l_, l1335_l))
                            t1337_ifr = t1330_a
                        else
                            t1338_ifr = nothing
                            if (ml_eq(l1336_l_, NIL))
                                t1338_ifr = _Cs4
                            else
                                t1338_ifr = _C5(l1334_h, l1336_l_)
                            end
                            t1337_ifr = t1338_ifr
                        end
                        t1332_m = t1337_ifr
                        t1333_md = true
                    end
                end
            end
            if !t1333_md
                l1339_p = nothing
                l1340_b = nothing
                l1341_l = nothing
                l1342_r = nothing
                if ((t1331_scrut) isa _C6)
                    l1339_p = getfield((t1331_scrut), :f1)
                    l1340_b = getfield((t1331_scrut), :f2)
                    l1341_l = getfield((t1331_scrut), :f3)
                    l1342_r = getfield((t1331_scrut), :f4)
                    t1343_ar = ml_isub(l1340_b, 1)
                    t1344_ar = ml_iland(l1328_k, t1343_ar)
                    if (ml_eq(t1344_ar, l1339_p))
                        t1345_ar = ml_iland(l1328_k, l1340_b)
                        t1346_ifr = nothing
                        if (ml_eq(t1345_ar, 0))
                            l1347_l_ = ((t1329_cell[]))(l1341_l)
                            t1348_ifr = nothing
                            if (ml_phys_eq(l1347_l_, l1341_l))
                                t1348_ifr = t1330_a
                            else
                                t1349_scrut = l1347_l_
                                t1350_m = nothing
                                t1351_md = false
                                if !t1351_md
                                    if ((t1349_scrut) isa _C3)
                                        t1350_m = l1342_r
                                        t1351_md = true
                                    end
                                end
                                if !t1351_md
                                    t1350_m = _C6(l1339_p, l1340_b, l1347_l_, l1342_r)
                                    t1351_md = true
                                end
                                if !t1351_md
                                    throw(Match_failure("lib.ml", 667, 17))
                                end
                                t1348_ifr = t1350_m
                            end
                            t1346_ifr = t1348_ifr
                        else
                            l1352_r_ = ((t1329_cell[]))(l1342_r)
                            t1353_ifr = nothing
                            if (ml_phys_eq(l1352_r_, l1342_r))
                                t1353_ifr = t1330_a
                            else
                                t1354_scrut = l1352_r_
                                t1355_m = nothing
                                t1356_md = false
                                if !t1356_md
                                    if ((t1354_scrut) isa _C3)
                                        t1355_m = l1341_l
                                        t1356_md = true
                                    end
                                end
                                if !t1356_md
                                    t1355_m = _C6(l1339_p, l1340_b, l1341_l, l1352_r_)
                                    t1356_md = true
                                end
                                if !t1356_md
                                    throw(Match_failure("lib.ml", 671, 17))
                                end
                                t1353_ifr = t1355_m
                            end
                            t1346_ifr = t1353_ifr
                        end
                        t1332_m = t1346_ifr
                        t1333_md = true
                    end
                end
            end
            if !t1333_md
                t1332_m = t1330_a
                t1333_md = true
            end
            if !t1333_md
                throw(Match_failure("lib.ml", 657, 6))
            end
    return t1332_m
end
    return t1329_cell[]
end
end
# source lib.ml:679:27297
const t1357_initres = let
    l1369_newbranch = (t1358_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1358_a
        return (t1359_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1359_a
            return (t1360_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1360_a
                return (t1361_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1361_a
                    l1362_zp = ml_ilxor(t1358_a, t1360_a)
                    t1363_ar = ml_ineg(l1362_zp)
                    l1364_b = ml_iland(l1362_zp, t1363_ar)
                    t1365_ar = ml_isub(l1364_b, 1)
                    l1366_p = ml_iland(t1358_a, t1365_ar)
                    t1367_ar = ml_iland(t1358_a, l1364_b)
                    t1368_ifr = nothing
                    if (ml_eq(t1367_ar, 0))
                        t1368_ifr = _C6(l1366_p, l1364_b, t1359_a, t1361_a)
                    else
                        t1368_ifr = _C6(l1366_p, l1364_b, t1361_a, t1359_a)
                    end
    return t1368_ifr
end
end
end
end
    t1370_cell = MLRef(nothing)
    t1371_cell = MLRef(nothing)
    t1370_cell[] = (t1372_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1372_a
        l1375_xy = t1372_a
        l1373_x = getfield((t1372_a), 1)
        l1374_y = getfield((t1372_a), 2)
        return (t1376_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1376_a
            t1377_scrut = t1376_a
            t1378_m = nothing
            t1379_md = false
            if !t1379_md
                l1383_ab = nothing
                l1381_a = nothing
                l1382_b = nothing
                l1380_t = nothing
                if ((t1377_scrut) isa PCons)
                    l1383_ab = getfield((t1377_scrut), :head)
                    l1381_a = getfield((getfield((t1377_scrut), :head)), 1)
                    l1382_b = getfield((getfield((t1377_scrut), :head)), 2)
                    l1380_t = getfield((t1377_scrut), :tail)
                    l1384_c = ml_compare(l1373_x, l1381_a)
                    t1385_ifr = nothing
                    if (ml_eq(l1384_c, 0))
                        t1385_ifr = PCons(l1375_xy, l1380_t)
                    else
                        t1386_ifr = nothing
                        if (ml_lt(l1384_c, 0))
                            t1386_ifr = PCons(l1375_xy, t1376_a)
                        else
                            t1387_c = (((t1370_cell[]))(l1375_xy))(l1380_t)
                            t1386_ifr = PCons(l1383_ab, t1387_c)
                        end
                        t1385_ifr = t1386_ifr
                    end
                    t1378_m = t1385_ifr
                    t1379_md = true
                end
            end
            if !t1379_md
                if ((t1377_scrut) isa PNil)
                    t1378_m = PCons(l1375_xy, NIL)
                    t1379_md = true
                end
            end
            if !t1379_md
                throw(Match_failure("lib.ml", 687, 4))
            end
    return t1378_m
end
end
    t1371_cell[] = (t1388_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1388_a
        return (t1389_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1389_a
            return (t1390_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1390_a
                return (t1391_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1391_a
                    t1392_scrut = (t1390_a, t1391_a)
                    t1393_m = nothing
                    t1394_md = false
                    if !t1394_md
                        if ((getfield((t1392_scrut), 1)) isa PNil)
                            t1393_m = t1391_a
                            t1394_md = true
                        end
                    end
                    if !t1394_md
                        if ((getfield((t1392_scrut), 2)) isa PNil)
                            t1393_m = t1390_a
                            t1394_md = true
                        end
                    end
                    if !t1394_md
                        l1398_xy1 = nothing
                        l1396_x1 = nothing
                        l1397_y1 = nothing
                        l1395_t1 = nothing
                        l1402_xy2 = nothing
                        l1400_x2 = nothing
                        l1401_y2 = nothing
                        l1399_t2 = nothing
                        if (((getfield((t1392_scrut), 1)) isa PCons) && ((getfield((t1392_scrut), 2)) isa PCons))
                            l1398_xy1 = getfield((getfield((t1392_scrut), 1)), :head)
                            l1396_x1 = getfield((getfield((getfield((t1392_scrut), 1)), :head)), 1)
                            l1397_y1 = getfield((getfield((getfield((t1392_scrut), 1)), :head)), 2)
                            l1395_t1 = getfield((getfield((t1392_scrut), 1)), :tail)
                            l1402_xy2 = getfield((getfield((t1392_scrut), 2)), :head)
                            l1400_x2 = getfield((getfield((getfield((t1392_scrut), 2)), :head)), 1)
                            l1401_y2 = getfield((getfield((getfield((t1392_scrut), 2)), :head)), 2)
                            l1399_t2 = getfield((getfield((t1392_scrut), 2)), :tail)
                            l1403_c = ml_compare(l1396_x1, l1400_x2)
                            t1404_ifr = nothing
                            if (ml_lt(l1403_c, 0))
                                t1405_c = (((((t1371_cell[]))(t1388_a))(t1389_a))(l1395_t1))(t1391_a)
                                t1404_ifr = PCons(l1398_xy1, t1405_c)
                            else
                                t1406_ifr = nothing
                                if (ml_gt(l1403_c, 0))
                                    t1407_c = (((((t1371_cell[]))(t1388_a))(t1389_a))(t1390_a))(l1399_t2)
                                    t1406_ifr = PCons(l1402_xy2, t1407_c)
                                else
                                    l1408_y = (((t1388_a))(l1397_y1))(l1401_y2)
                                    l1409_l = (((((t1371_cell[]))(t1388_a))(t1389_a))(l1395_t1))(l1399_t2)
                                    t1410_ifr = nothing
                                    if (((t1389_a))(l1408_y))
                                        t1410_ifr = l1409_l
                                    else
                                        t1410_ifr = PCons((l1396_x1, l1408_y), l1409_l)
                                    end
                                    t1406_ifr = t1410_ifr
                                end
                                t1404_ifr = t1406_ifr
                            end
                            t1393_m = t1404_ifr
                            t1394_md = true
                        end
                    end
                    if !t1394_md
                        throw(Match_failure("lib.ml", 695, 4))
                    end
    return t1393_m
end
end
end
end
    l1434____ = (t1411_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1411_a
        return (t1412_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1412_a
            l1413_k = ml_hash(t1411_a)
            t1414_cell = MLRef(nothing)
            t1414_cell[] = (t1415_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1415_a
                t1416_scrut = t1415_a
                t1417_m = nothing
                t1418_md = false
                if !t1418_md
                    if ((t1416_scrut) isa _C3)
                        t1417_m = _C5(l1413_k, PCons((t1411_a, t1412_a), NIL))
                        t1418_md = true
                    end
                end
                if !t1418_md
                    l1419_h = nothing
                    l1420_l = nothing
                    if ((t1416_scrut) isa _C5)
                        l1419_h = getfield((t1416_scrut), :f1)
                        l1420_l = getfield((t1416_scrut), :f2)
                        t1421_ifr = nothing
                        if (ml_eq(l1419_h, l1413_k))
                            t1422_c = (((t1370_cell[]))((t1411_a, t1412_a)))(l1420_l)
                            t1421_ifr = _C5(l1419_h, t1422_c)
                        else
                            t1421_ifr = (((((l1369_newbranch))(l1419_h))(t1415_a))(l1413_k))(_C5(l1413_k, PCons((t1411_a, t1412_a), NIL)))
                        end
                        t1417_m = t1421_ifr
                        t1418_md = true
                    end
                end
                if !t1418_md
                    l1423_p = nothing
                    l1424_b = nothing
                    l1425_l = nothing
                    l1426_r = nothing
                    if ((t1416_scrut) isa _C6)
                        l1423_p = getfield((t1416_scrut), :f1)
                        l1424_b = getfield((t1416_scrut), :f2)
                        l1425_l = getfield((t1416_scrut), :f3)
                        l1426_r = getfield((t1416_scrut), :f4)
                        t1427_ar = ml_isub(l1424_b, 1)
                        t1428_ar = ml_iland(l1413_k, t1427_ar)
                        t1429_ifr = nothing
                        if (ml_neq(t1428_ar, l1423_p))
                            t1429_ifr = (((((l1369_newbranch))(l1423_p))(t1415_a))(l1413_k))(_C5(l1413_k, PCons((t1411_a, t1412_a), NIL)))
                        else
                            t1430_ar = ml_iland(l1413_k, l1424_b)
                            t1431_ifr = nothing
                            if (ml_eq(t1430_ar, 0))
                                t1432_c = ((t1414_cell[]))(l1425_l)
                                t1431_ifr = _C6(l1423_p, l1424_b, t1432_c, l1426_r)
                            else
                                t1433_c = ((t1414_cell[]))(l1426_r)
                                t1431_ifr = _C6(l1423_p, l1424_b, l1425_l, t1433_c)
                            end
                            t1429_ifr = t1431_ifr
                        end
                        t1417_m = t1429_ifr
                        t1418_md = true
                    end
                end
                if !t1418_md
                    throw(Match_failure("lib.ml", 707, 6))
                end
    return t1417_m
end
    return t1414_cell[]
end
end
    t1435_cell = MLRef(nothing)
    t1435_cell[] = (t1436_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1436_a
        return (t1437_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1437_a
            return (t1438_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1438_a
                return (t1439_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1439_a
                    t1440_scrut = (t1438_a, t1439_a)
                    t1441_m = nothing
                    t1442_md = false
                    if !t1442_md
                        if ((getfield((t1440_scrut), 1)) isa _C3)
                            t1441_m = t1439_a
                            t1442_md = true
                        end
                    end
                    if !t1442_md
                        if ((getfield((t1440_scrut), 2)) isa _C3)
                            t1441_m = t1438_a
                            t1442_md = true
                        end
                    end
                    if !t1442_md
                        l1443_h1 = nothing
                        l1444_l1 = nothing
                        l1445_h2 = nothing
                        l1446_l2 = nothing
                        if (((getfield((t1440_scrut), 1)) isa _C5) && ((getfield((t1440_scrut), 2)) isa _C5))
                            l1443_h1 = getfield((getfield((t1440_scrut), 1)), :f1)
                            l1444_l1 = getfield((getfield((t1440_scrut), 1)), :f2)
                            l1445_h2 = getfield((getfield((t1440_scrut), 2)), :f1)
                            l1446_l2 = getfield((getfield((t1440_scrut), 2)), :f2)
                            t1447_ifr = nothing
                            if (ml_eq(l1443_h1, l1445_h2))
                                l1448_l = (((((t1371_cell[]))(t1436_a))(t1437_a))(l1444_l1))(l1446_l2)
                                t1449_ifr = nothing
                                if (ml_eq(l1448_l, NIL))
                                    t1449_ifr = _Cs4
                                else
                                    t1449_ifr = _C5(l1443_h1, l1448_l)
                                end
                                t1447_ifr = t1449_ifr
                            else
                                t1447_ifr = (((((l1369_newbranch))(l1443_h1))(t1438_a))(l1445_h2))(t1439_a)
                            end
                            t1441_m = t1447_ifr
                            t1442_md = true
                        end
                    end
                    if !t1442_md
                        l1452_lf = nothing
                        l1450_k = nothing
                        l1451_lis = nothing
                        l1457_br = nothing
                        l1453_p = nothing
                        l1454_b = nothing
                        l1455_l = nothing
                        l1456_r = nothing
                        if (((getfield((t1440_scrut), 1)) isa _C5) && ((getfield((t1440_scrut), 2)) isa _C6))
                            l1452_lf = getfield((t1440_scrut), 1)
                            l1450_k = getfield((getfield((t1440_scrut), 1)), :f1)
                            l1451_lis = getfield((getfield((t1440_scrut), 1)), :f2)
                            l1457_br = getfield((t1440_scrut), 2)
                            l1453_p = getfield((getfield((t1440_scrut), 2)), :f1)
                            l1454_b = getfield((getfield((t1440_scrut), 2)), :f2)
                            l1455_l = getfield((getfield((t1440_scrut), 2)), :f3)
                            l1456_r = getfield((getfield((t1440_scrut), 2)), :f4)
                            t1458_ar = ml_isub(l1454_b, 1)
                            t1459_ar = ml_iland(l1450_k, t1458_ar)
                            t1460_ifr = nothing
                            if (ml_eq(t1459_ar, l1453_p))
                                t1461_ar = ml_iland(l1450_k, l1454_b)
                                t1462_ifr = nothing
                                if (ml_eq(t1461_ar, 0))
                                    t1463_scrut = (((((t1435_cell[]))(t1436_a))(t1437_a))(l1452_lf))(l1455_l)
                                    t1464_m = nothing
                                    t1465_md = false
                                    if !t1465_md
                                        if ((t1463_scrut) isa _C3)
                                            t1464_m = l1456_r
                                            t1465_md = true
                                        end
                                    end
                                    if !t1465_md
                                        l1466_l_ = t1463_scrut
                                        t1464_m = _C6(l1453_p, l1454_b, l1466_l_, l1456_r)
                                        t1465_md = true
                                    end
                                    if !t1465_md
                                        throw(Match_failure("lib.ml", 729, 14))
                                    end
                                    t1462_ifr = t1464_m
                                else
                                    t1467_scrut = (((((t1435_cell[]))(t1436_a))(t1437_a))(l1452_lf))(l1456_r)
                                    t1468_m = nothing
                                    t1469_md = false
                                    if !t1469_md
                                        if ((t1467_scrut) isa _C3)
                                            t1468_m = l1455_l
                                            t1469_md = true
                                        end
                                    end
                                    if !t1469_md
                                        l1470_r_ = t1467_scrut
                                        t1468_m = _C6(l1453_p, l1454_b, l1455_l, l1470_r_)
                                        t1469_md = true
                                    end
                                    if !t1469_md
                                        throw(Match_failure("lib.ml", 732, 14))
                                    end
                                    t1462_ifr = t1468_m
                                end
                                t1460_ifr = t1462_ifr
                            else
                                t1460_ifr = (((((l1369_newbranch))(l1450_k))(l1452_lf))(l1453_p))(l1457_br)
                            end
                            t1441_m = t1460_ifr
                            t1442_md = true
                        end
                    end
                    if !t1442_md
                        l1475_br = nothing
                        l1471_p = nothing
                        l1472_b = nothing
                        l1473_l = nothing
                        l1474_r = nothing
                        l1478_lf = nothing
                        l1476_k = nothing
                        l1477_lis = nothing
                        if (((getfield((t1440_scrut), 1)) isa _C6) && ((getfield((t1440_scrut), 2)) isa _C5))
                            l1475_br = getfield((t1440_scrut), 1)
                            l1471_p = getfield((getfield((t1440_scrut), 1)), :f1)
                            l1472_b = getfield((getfield((t1440_scrut), 1)), :f2)
                            l1473_l = getfield((getfield((t1440_scrut), 1)), :f3)
                            l1474_r = getfield((getfield((t1440_scrut), 1)), :f4)
                            l1478_lf = getfield((t1440_scrut), 2)
                            l1476_k = getfield((getfield((t1440_scrut), 2)), :f1)
                            l1477_lis = getfield((getfield((t1440_scrut), 2)), :f2)
                            t1479_ar = ml_isub(l1472_b, 1)
                            t1480_ar = ml_iland(l1476_k, t1479_ar)
                            t1481_ifr = nothing
                            if (ml_eq(t1480_ar, l1471_p))
                                t1482_ar = ml_iland(l1476_k, l1472_b)
                                t1483_ifr = nothing
                                if (ml_eq(t1482_ar, 0))
                                    t1484_scrut = (((((t1435_cell[]))(t1436_a))(t1437_a))(l1473_l))(l1478_lf)
                                    t1485_m = nothing
                                    t1486_md = false
                                    if !t1486_md
                                        if ((t1484_scrut) isa _C3)
                                            t1485_m = l1474_r
                                            t1486_md = true
                                        end
                                    end
                                    if !t1486_md
                                        l1487_l_ = t1484_scrut
                                        t1485_m = _C6(l1471_p, l1472_b, l1487_l_, l1474_r)
                                        t1486_md = true
                                    end
                                    if !t1486_md
                                        throw(Match_failure("lib.ml", 739, 14))
                                    end
                                    t1483_ifr = t1485_m
                                else
                                    t1488_scrut = (((((t1435_cell[]))(t1436_a))(t1437_a))(l1474_r))(l1478_lf)
                                    t1489_m = nothing
                                    t1490_md = false
                                    if !t1490_md
                                        if ((t1488_scrut) isa _C3)
                                            t1489_m = l1473_l
                                            t1490_md = true
                                        end
                                    end
                                    if !t1490_md
                                        l1491_r_ = t1488_scrut
                                        t1489_m = _C6(l1471_p, l1472_b, l1473_l, l1491_r_)
                                        t1490_md = true
                                    end
                                    if !t1490_md
                                        throw(Match_failure("lib.ml", 742, 14))
                                    end
                                    t1483_ifr = t1489_m
                                end
                                t1481_ifr = t1483_ifr
                            else
                                t1481_ifr = (((((l1369_newbranch))(l1471_p))(l1475_br))(l1476_k))(l1478_lf)
                            end
                            t1441_m = t1481_ifr
                            t1442_md = true
                        end
                    end
                    if !t1442_md
                        l1492_p1 = nothing
                        l1493_b1 = nothing
                        l1494_l1 = nothing
                        l1495_r1 = nothing
                        l1496_p2 = nothing
                        l1497_b2 = nothing
                        l1498_l2 = nothing
                        l1499_r2 = nothing
                        if (((getfield((t1440_scrut), 1)) isa _C6) && ((getfield((t1440_scrut), 2)) isa _C6))
                            l1492_p1 = getfield((getfield((t1440_scrut), 1)), :f1)
                            l1493_b1 = getfield((getfield((t1440_scrut), 1)), :f2)
                            l1494_l1 = getfield((getfield((t1440_scrut), 1)), :f3)
                            l1495_r1 = getfield((getfield((t1440_scrut), 1)), :f4)
                            l1496_p2 = getfield((getfield((t1440_scrut), 2)), :f1)
                            l1497_b2 = getfield((getfield((t1440_scrut), 2)), :f2)
                            l1498_l2 = getfield((getfield((t1440_scrut), 2)), :f3)
                            l1499_r2 = getfield((getfield((t1440_scrut), 2)), :f4)
                            t1500_ifr = nothing
                            if (ml_lt(l1493_b1, l1497_b2))
                                t1501_ar = ml_isub(l1493_b1, 1)
                                t1502_ar = ml_iland(l1496_p2, t1501_ar)
                                t1503_ifr = nothing
                                if (ml_neq(t1502_ar, l1492_p1))
                                    t1503_ifr = (((((l1369_newbranch))(l1492_p1))(t1438_a))(l1496_p2))(t1439_a)
                                else
                                    t1504_ar = ml_iland(l1496_p2, l1493_b1)
                                    t1505_ifr = nothing
                                    if (ml_eq(t1504_ar, 0))
                                        t1506_scrut = (((((t1435_cell[]))(t1436_a))(t1437_a))(l1494_l1))(t1439_a)
                                        t1507_m = nothing
                                        t1508_md = false
                                        if !t1508_md
                                            if ((t1506_scrut) isa _C3)
                                                t1507_m = l1495_r1
                                                t1508_md = true
                                            end
                                        end
                                        if !t1508_md
                                            l1509_l = t1506_scrut
                                            t1507_m = _C6(l1492_p1, l1493_b1, l1509_l, l1495_r1)
                                            t1508_md = true
                                        end
                                        if !t1508_md
                                            throw(Match_failure("lib.ml", 750, 14))
                                        end
                                        t1505_ifr = t1507_m
                                    else
                                        t1510_scrut = (((((t1435_cell[]))(t1436_a))(t1437_a))(l1495_r1))(t1439_a)
                                        t1511_m = nothing
                                        t1512_md = false
                                        if !t1512_md
                                            if ((t1510_scrut) isa _C3)
                                                t1511_m = l1494_l1
                                                t1512_md = true
                                            end
                                        end
                                        if !t1512_md
                                            l1513_r = t1510_scrut
                                            t1511_m = _C6(l1492_p1, l1493_b1, l1494_l1, l1513_r)
                                            t1512_md = true
                                        end
                                        if !t1512_md
                                            throw(Match_failure("lib.ml", 753, 14))
                                        end
                                        t1505_ifr = t1511_m
                                    end
                                    t1503_ifr = t1505_ifr
                                end
                                t1500_ifr = t1503_ifr
                            else
                                t1514_ifr = nothing
                                if (ml_lt(l1497_b2, l1493_b1))
                                    t1515_ar = ml_isub(l1497_b2, 1)
                                    t1516_ar = ml_iland(l1492_p1, t1515_ar)
                                    t1517_ifr = nothing
                                    if (ml_neq(t1516_ar, l1496_p2))
                                        t1517_ifr = (((((l1369_newbranch))(l1492_p1))(t1438_a))(l1496_p2))(t1439_a)
                                    else
                                        t1518_ar = ml_iland(l1492_p1, l1497_b2)
                                        t1519_ifr = nothing
                                        if (ml_eq(t1518_ar, 0))
                                            t1520_scrut = (((((t1435_cell[]))(t1436_a))(t1437_a))(t1438_a))(l1498_l2)
                                            t1521_m = nothing
                                            t1522_md = false
                                            if !t1522_md
                                                if ((t1520_scrut) isa _C3)
                                                    t1521_m = l1499_r2
                                                    t1522_md = true
                                                end
                                            end
                                            if !t1522_md
                                                l1523_l = t1520_scrut
                                                t1521_m = _C6(l1496_p2, l1497_b2, l1523_l, l1499_r2)
                                                t1522_md = true
                                            end
                                            if !t1522_md
                                                throw(Match_failure("lib.ml", 758, 14))
                                            end
                                            t1519_ifr = t1521_m
                                        else
                                            t1524_scrut = (((((t1435_cell[]))(t1436_a))(t1437_a))(t1438_a))(l1499_r2)
                                            t1525_m = nothing
                                            t1526_md = false
                                            if !t1526_md
                                                if ((t1524_scrut) isa _C3)
                                                    t1525_m = l1498_l2
                                                    t1526_md = true
                                                end
                                            end
                                            if !t1526_md
                                                l1527_r = t1524_scrut
                                                t1525_m = _C6(l1496_p2, l1497_b2, l1498_l2, l1527_r)
                                                t1526_md = true
                                            end
                                            if !t1526_md
                                                throw(Match_failure("lib.ml", 761, 14))
                                            end
                                            t1519_ifr = t1525_m
                                        end
                                        t1517_ifr = t1519_ifr
                                    end
                                    t1514_ifr = t1517_ifr
                                else
                                    t1528_ifr = nothing
                                    if (ml_eq(l1492_p1, l1496_p2))
                                        t1529_tp = (((((t1435_cell[]))(t1436_a))(t1437_a))(l1495_r1))(l1499_r2)
                                        t1530_tp = (((((t1435_cell[]))(t1436_a))(t1437_a))(l1494_l1))(l1498_l2)
                                        t1531_scrut = (t1530_tp, t1529_tp)
                                        t1532_m = nothing
                                        t1533_md = false
                                        if !t1533_md
                                            l1534_r = nothing
                                            if ((getfield((t1531_scrut), 1)) isa _C3)
                                                l1534_r = getfield((t1531_scrut), 2)
                                                t1532_m = l1534_r
                                                t1533_md = true
                                            end
                                        end
                                        if !t1533_md
                                            l1535_l = nothing
                                            if ((getfield((t1531_scrut), 2)) isa _C3)
                                                l1535_l = getfield((t1531_scrut), 1)
                                                t1532_m = l1535_l
                                                t1533_md = true
                                            end
                                        end
                                        if !t1533_md
                                            l1536_l = getfield((t1531_scrut), 1)
                                            l1537_r = getfield((t1531_scrut), 2)
                                            t1532_m = _C6(l1492_p1, l1493_b1, l1536_l, l1537_r)
                                            t1533_md = true
                                        end
                                        if !t1533_md
                                            throw(Match_failure("lib.ml", 764, 11))
                                        end
                                        t1528_ifr = t1532_m
                                    else
                                        t1528_ifr = (((((l1369_newbranch))(l1492_p1))(t1438_a))(l1496_p2))(t1439_a)
                                    end
                                    t1514_ifr = t1528_ifr
                                end
                                t1500_ifr = t1514_ifr
                            end
                            t1441_m = t1500_ifr
                            t1442_md = true
                        end
                    end
                    if !t1442_md
                        throw(Match_failure("lib.ml", 718, 4))
                    end
    return t1441_m
end
end
end
end
    t1538_lv = (l1434____, t1435_cell[])
    l1539____ = getfield((t1538_lv), 1)
    l1540_combine = getfield((t1538_lv), 2)
    (l1539____, l1540_combine)
end
const t1541_g = getfield(t1357_initres, 1)
const t1542_g = getfield(t1357_initres, 2)
# source lib.ml:774:30868
function t1543_g(t1544_a, t1545_a)
    Base.Experimental.@force_compile
    @nospecialize t1544_a
    @nospecialize t1545_a
    return ((((t1541_g))(t1544_a))(t1545_a))(t1152_g)
end
function t1543_g(t1546_a)
    Base.Experimental.@force_compile
    @nospecialize t1546_a
    return (t1547_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1547_a
        return t1543_g(t1546_a, t1547_a)
end
end
# source lib.ml:780:31155
function t1548_g(t1549_a)
    Base.Experimental.@force_compile
    @nospecialize t1549_a
    t1550_scrut = t1549_a
    t1551_m = nothing
    t1552_md = false
    if !t1552_md
        if ((t1550_scrut) isa _C3)
            t1551_m = ml_failwith("choose: completely undefined function")
            t1552_md = true
        end
    end
    if !t1552_md
        l1553_h = nothing
        l1554_l = nothing
        if ((t1550_scrut) isa _C5)
            l1553_h = getfield((t1550_scrut), :f1)
            l1554_l = getfield((t1550_scrut), :f2)
            t1551_m = t325_g(l1554_l)
            t1552_md = true
        end
    end
    if !t1552_md
        l1555_b = nothing
        l1556_p = nothing
        l1557_t1 = nothing
        l1558_t2 = nothing
        if ((t1550_scrut) isa _C6)
            l1555_b = getfield((t1550_scrut), :f1)
            l1556_p = getfield((t1550_scrut), :f2)
            l1557_t1 = getfield((t1550_scrut), :f3)
            l1558_t2 = getfield((t1550_scrut), :f4)
            t1551_m = t1548_g(l1557_t1)
            t1552_md = true
        end
    end
    if !t1552_md
        throw(Match_failure("lib.ml", 781, 2))
    end
    return t1551_m
end
# source lib.ml:790:31552
function t1559_g(t1560_a, t1561_a)
    Base.Experimental.@force_compile
    @nospecialize t1560_a
    @nospecialize t1561_a
    return ml_format_pp_print_string(t1560_a, "<func>")
end
function t1559_g(t1562_a)
    Base.Experimental.@force_compile
    @nospecialize t1562_a
    return (t1563_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1563_a
        return t1559_g(t1562_a, t1563_a)
end
end
# source lib.ml:792:31630
function t1564_g(t1565_a)
    Base.Experimental.@force_compile
    @nospecialize t1565_a
    return t1559_g(ml_format_std_formatter(), t1565_a)
end
# source lib.ml:798:31928
function t1566_g(t1567_a)
    Base.Experimental.@force_compile
    @nospecialize t1567_a
    t1568_cell = MLRef(nothing)
    t1568_cell[] = (t1569_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1569_a
        return (t1570_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1570_a
            t1571_scrut = t1570_a
            t1572_m = nothing
            t1573_md = false
            if !t1573_md
                if ((t1571_scrut) isa PNil)
                    t1572_m = false
                    t1573_md = true
                end
            end
            if !t1573_md
                l1575_h = nothing
                l1574_t = nothing
                if ((t1571_scrut) isa PCons)
                    l1575_h = getfield((t1571_scrut), :head)
                    l1574_t = getfield((t1571_scrut), :tail)
                    t1576_bl = (((t1567_a))(t1569_a))(l1575_h)
                    t1577_br = true
                    if !(t1576_bl)
                        t1577_br = (((t1568_cell[]))(t1569_a))(l1574_t)
                    end
                    t1572_m = t1577_br
                    t1573_md = true
                end
            end
            if !t1573_md
                throw(Match_failure("lib.ml", 800, 4))
            end
    return t1572_m
end
end
    return t1568_cell[]
end
# source lib.ml:805:32051
function t1578_g(t1579_a, t1580_a, t1581_a)
    Base.Experimental.@force_compile
    @nospecialize t1579_a
    @nospecialize t1580_a
    @nospecialize t1581_a
    t1582_ifr = nothing
    if (((((t1566_g))(t1579_a))(t1580_a))(t1581_a))
        t1582_ifr = t1581_a
    else
        t1582_ifr = PCons(t1580_a, t1581_a)
    end
    return t1582_ifr
end
function t1578_g(t1583_a)
    Base.Experimental.@force_compile
    @nospecialize t1583_a
    return (t1584_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1584_a
        return (t1585_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1585_a
        return t1578_g(t1583_a, t1584_a, t1585_a)
end
end
end
# source lib.ml:808:32109
function t1586_g(t1587_a, t1588_a, t1589_a)
    Base.Experimental.@force_compile
    @nospecialize t1587_a
    @nospecialize t1588_a
    @nospecialize t1589_a
    t1590_ar = ((t1578_g))(t1587_a)
    return t450_g(t1590_ar, t1588_a, t1589_a)
end
function t1586_g(t1591_a)
    Base.Experimental.@force_compile
    @nospecialize t1591_a
    return (t1592_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1592_a
        return (t1593_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1593_a
        return t1586_g(t1591_a, t1592_a, t1593_a)
end
end
end
# source lib.ml:810:32160
function t1594_g(t1595_a, t1596_a)
    Base.Experimental.@force_compile
    @nospecialize t1595_a
    @nospecialize t1596_a
    t1597_ar = ((t1586_g))(t1595_a)
    return t450_g(t1597_ar, t1596_a, NIL)
end
function t1594_g(t1598_a)
    Base.Experimental.@force_compile
    @nospecialize t1598_a
    return (t1599_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1599_a
        return t1594_g(t1598_a, t1599_a)
end
end
# source lib.ml:812:32206
function t1600_g(t1601_a, t1602_a, t1603_a)
    Base.Experimental.@force_compile
    @nospecialize t1601_a
    @nospecialize t1602_a
    @nospecialize t1603_a
    return t640_g((t1604_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1604_a
        t1605_ar = ((((t1566_g))(t1601_a))(t1604_a))(t1603_a)
    return ml_not(t1605_ar)
end, t1602_a)
end
function t1600_g(t1606_a)
    Base.Experimental.@force_compile
    @nospecialize t1606_a
    return (t1607_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1607_a
        return (t1608_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1608_a
        return t1600_g(t1606_a, t1607_a, t1608_a)
end
end
end
# source lib.ml:819:32595
const t1609_g = let
    l1610_values = PCons(("0", 0), PCons(("1", 1), PCons(("2", 2), PCons(("3", 3), PCons(("4", 4), PCons(("5", 5), PCons(("6", 6), PCons(("7", 7), PCons(("8", 8), PCons(("9", 9), PCons(("a", 10), PCons(("A", 10), PCons(("b", 11), PCons(("B", 11), PCons(("c", 12), PCons(("C", 12), PCons(("d", 13), PCons(("D", 13), PCons(("e", 14), PCons(("E", 14), PCons(("f", 15), PCons(("F", 15), NIL))))))))))))))))))))))
    l1616_valof = (t1611_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1611_a
        return (t1612_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1612_a
            t1613_ar = t816_g(t1612_a, l1610_values)
            l1614_v = bn_num_of_int(t1613_ar)
            t1615_ifr = nothing
            if (bn_lt_slash(l1614_v, t1611_a))
                t1615_ifr = l1614_v
            else
                t1615_ifr = ml_failwith("num_of_string: invalid digit for base")
            end
    return t1615_ifr
end
end
    l1617_two = t950_g
    l1618_ten = t951_g
    l1619_sixteen = bn_num_of_int(16)
    t1620_cell = MLRef(nothing)
    t1620_cell[] = (t1621_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1621_a
        return (t1622_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1622_a
            t1623_scrut = t1622_a
            t1624_m = nothing
            t1625_md = false
            if !t1625_md
                if ((t1623_scrut) isa PNil)
                    t1624_m = ml_failwith("num_of_string: no digits after base indicator")
                    t1625_md = true
                end
            end
            if !t1625_md
                l1626_h = nothing
                if (((t1623_scrut) isa PCons) && ((getfield((t1623_scrut), :tail)) isa PNil))
                    l1626_h = getfield((t1623_scrut), :head)
                    t1624_m = (((l1616_valof))(t1621_a))(l1626_h)
                    t1625_md = true
                end
            end
            if !t1625_md
                l1628_h = nothing
                l1627_t = nothing
                if ((t1623_scrut) isa PCons)
                    l1628_h = getfield((t1623_scrut), :head)
                    l1627_t = getfield((t1623_scrut), :tail)
                    t1629_ar = (((t1620_cell[]))(t1621_a))(l1627_t)
                    t1630_ar = bn_mul_slash(t1621_a, t1629_ar)
                    t1631_ar = (((l1616_valof))(t1621_a))(l1628_h)
                    t1624_m = bn_add_slash(t1631_ar, t1630_ar)
                    t1625_md = true
                end
            end
            if !t1625_md
                throw(Match_failure("lib.ml", 831, 4))
            end
    return t1624_m
end
end
    (t1632_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1632_a
        t1633_scrut = t926_g(t1632_a)
        t1634_m = nothing
        t1635_md = false
        if !t1635_md
            if ((t1633_scrut) isa PNil)
                t1634_m = ml_failwith("num_of_string: no digits")
                t1635_md = true
            end
        end
        if !t1635_md
            l1636_hexdigits = nothing
            if (((t1633_scrut) isa PCons) && ((ml_equal((getfield((t1633_scrut), :head)), "0")) && (((getfield((t1633_scrut), :tail)) isa PCons) && (ml_equal((getfield((getfield((t1633_scrut), :tail)), :head)), "x")))))
                l1636_hexdigits = getfield((getfield((t1633_scrut), :tail)), :tail)
                t1637_ar = ((t374_g))(l1636_hexdigits)
                t1634_m = (((t1620_cell[]))(l1619_sixteen))(t1637_ar)
                t1635_md = true
            end
        end
        if !t1635_md
            l1638_bindigits = nothing
            if (((t1633_scrut) isa PCons) && ((ml_equal((getfield((t1633_scrut), :head)), "0")) && (((getfield((t1633_scrut), :tail)) isa PCons) && (ml_equal((getfield((getfield((t1633_scrut), :tail)), :head)), "b")))))
                l1638_bindigits = getfield((getfield((t1633_scrut), :tail)), :tail)
                t1639_ar = ((t374_g))(l1638_bindigits)
                t1634_m = (((t1620_cell[]))(l1617_two))(t1639_ar)
                t1635_md = true
            end
        end
        if !t1635_md
            l1640_decdigits = t1633_scrut
            t1641_ar = ((t374_g))(l1640_decdigits)
            t1634_m = (((t1620_cell[]))(l1618_ten))(t1641_ar)
            t1635_md = true
        end
        if !t1635_md
            throw(Match_failure("lib.ml", 836, 4))
        end
    return t1634_m
end
end
# source lib.ml:846:33738
function t1642_g(t1643_a)
    Base.Experimental.@force_compile
    @nospecialize t1643_a
    t1644_tryr = nothing
    try
        t1644_tryr = ml_open_in(t1643_a)
    catch t1646_exn
        if !(t1646_exn isa MLException); rethrow(); end
        t1645_tryd = false
        if !t1645_tryd
            if ((t1646_exn) isa Sys_error)
                t1647_ar = ml_string_concat("strings_of_file: can't open ", t1643_a)
                t1644_tryr = ml_failwith(t1647_ar)
                t1645_tryd = true
            end
        end
        if !t1645_tryd; rethrow(); end
    end
    l1648_fd = t1644_tryr
    t1649_cell = MLRef(nothing)
    t1649_cell[] = (t1650_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1650_a
        t1651_tryr = nothing
        try
            t1653_c = ml_input_line(l1648_fd)
            t1651_tryr = PCons(t1653_c, NIL)
        catch t1654_exn
            if !(t1654_exn isa MLException); rethrow(); end
            t1652_tryd = false
            if !t1652_tryd
                if ((t1654_exn) isa End_of_file)
                    t1651_tryr = NIL
                    t1652_tryd = true
                end
            end
            if !t1652_tryd; rethrow(); end
        end
        l1655_l = t1651_tryr
        t1656_ifr = nothing
        if (ml_eq(l1655_l, NIL))
            t1656_ifr = ((t374_g))(t1650_a)
        else
            t1657_c = t325_g(l1655_l)
            t1658_ar = PCons(t1657_c, t1650_a)
            t1656_ifr = ((t1649_cell[]))(t1658_ar)
        end
    return t1656_ifr
end
    l1659_data = ((t1649_cell[]))(NIL)
    t1660_disc = ml_close_in(l1648_fd)
    return l1659_data
end
# source lib.ml:856:34080
function t1661_g(t1662_a)
    Base.Experimental.@force_compile
    @nospecialize t1662_a
    l1663_fd = ml_open_in_bin(t1662_a)
    t1664_ar = ml_in_channel_length(l1663_fd)
    l1665_data = ml_really_input_string(l1663_fd, t1664_ar)
    t1666_disc = ml_close_in(l1663_fd)
    return l1665_data
end
# source lib.ml:861:34232
function t1667_g(t1668_a, t1669_a)
    Base.Experimental.@force_compile
    @nospecialize t1668_a
    @nospecialize t1669_a
    l1670_fd = ml_open_out(t1668_a)
    t1671_disc = ml_output_string(l1670_fd, t1669_a)
    return ml_close_out(l1670_fd)
end
function t1667_g(t1672_a)
    Base.Experimental.@force_compile
    @nospecialize t1672_a
    return (t1673_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1673_a
        return t1667_g(t1672_a, t1673_a)
end
end
# source lib.ml:865:34353
