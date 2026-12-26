# Generated from HOL Light source `basics.ml` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).
# Translation carries the upstream copyright and licence notice; see LICENSE.
# source basics.ml:17:67006
const t1674_g = let
    l1675_gcounter = ml_ref(1)
    (t1676_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1676_a
        l1677_count = ml_deref(l1675_gcounter)
        t1678_ar = ml_iadd(l1677_count, 1)
        t1679_disc = ml_assign!(l1675_gcounter, t1678_ar)
        t1680_ar = ml_string_of_int(l1677_count)
        t1681_tp = ml_string_concat("_", t1680_ar)
        t1682_ar = (t1681_tp, t1676_a)
    return mk_var(t1682_ar)
end
end
# source basics.ml:37:68215
function t1683_g(t1684_a)
    Base.Experimental.@force_compile
    @nospecialize t1684_a
    l1685_n = getfield((t1684_a), 1)
    l1686_ty = getfield((t1684_a), 2)
    t1687_ar = ml_string_of_int(l1685_n)
    t1688_tp = ml_string_concat("_v", t1687_ar)
    t1689_ar = (t1688_tp, l1686_ty)
    return mk_var(t1689_ar)
end
# source basics.ml:39:68274
const t1690_g = let
    t1691_cell = MLRef(nothing)
    t1691_cell[] = (t1692_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1692_a
        return (t1693_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1693_a
            return (t1694_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1694_a
                return (t1695_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1695_a
                    t1696_ifr = nothing
                    if (ml_eq(t1693_a, t1694_a))
                        t1696_ifr = t1695_a
                    else
                        t1697_ar = ml_string_get_char(t1692_a, t1693_a)
                        t1698_ar = ml_char_code(t1697_ar)
                        l1699_d = ml_isub(t1698_ar, 48)
                        t1700_bl = ml_lt(l1699_d, 0)
                        t1701_br = true
                        if !(t1700_bl)
                            t1702_bl = ml_gt(l1699_d, 9)
                            t1703_br = true
                            if !(t1702_bl)
                                t1704_ar = ml_isub(INT63_MAX, l1699_d)
                                t1705_ar = ml_idiv(t1704_ar, 10)
                                t1703_br = ml_gt(t1695_a, t1705_ar)
                            end
                            t1701_br = t1703_br
                        end
                        t1706_ifr = nothing
                        if (t1701_br)
                            t1706_ifr = -1
                        else
                            t1707_ar = ml_imul(10, t1695_a)
                            t1708_ar = ml_iadd(t1707_ar, l1699_d)
                            t1709_ar = ml_iadd(t1693_a, 1)
                            t1706_ifr = (((((t1691_cell[]))(t1692_a))(t1709_ar))(t1694_a))(t1708_ar)
                        end
                        t1696_ifr = t1706_ifr
                    end
    return t1696_ifr
end
end
end
end
    l1722_index = (t1710_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1710_a
        l1711_l = ml_string_length(t1710_a)
        t1712_bl = ml_lt(l1711_l, 3)
        t1713_br = true
        if !(t1712_bl)
            t1714_ar = ml_string_get_char(t1710_a, 0)
            t1715_bl = ml_neq(t1714_ar, UInt8(95))
            t1716_br = true
            if !(t1715_bl)
                t1717_ar = ml_string_get_char(t1710_a, 1)
                t1716_br = ml_neq(t1717_ar, UInt8(118))
            end
            t1713_br = t1716_br
        end
        t1718_ifr = nothing
        if (t1713_br)
            t1718_ifr = -1
        else
            t1719_ar = ml_string_get_char(t1710_a, 2)
            t1720_ifr = nothing
            if (ml_eq(t1719_ar, UInt8(48)))
                t1721_ifr = nothing
                if (ml_eq(l1711_l, 3))
                    t1721_ifr = 0
                else
                    t1721_ifr = -1
                end
                t1720_ifr = t1721_ifr
            else
                t1720_ifr = (((((t1691_cell[]))(t1710_a))(2))(l1711_l))(0)
            end
            t1718_ifr = t1720_ifr
        end
    return t1718_ifr
end
    t1723_cell = MLRef(nothing)
    t1723_cell[] = (t1724_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1724_a
        return (t1725_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1725_a
            t1726_scrut = t1725_a
            t1727_m = nothing
            t1728_md = false
            if !t1728_md
                l1729_s = nothing
                if ((t1726_scrut) isa Variable)
                    l1729_s = getfield((t1726_scrut), :name)
                    l1730_i = ((l1722_index))(l1729_s)
                    t1731_ifr = nothing
                    if (ml_lt(l1730_i, t1724_a))
                        t1731_ifr = t1724_a
                    else
                        t1732_ifr = nothing
                        if (ml_lt(l1730_i, INT63_MAX))
                            t1732_ifr = ml_iadd(l1730_i, 1)
                        else
                            t1732_ifr = ml_failwith("genvar_index: overflow")
                        end
                        t1731_ifr = t1732_ifr
                    end
                    t1727_m = t1731_ifr
                    t1728_md = true
                end
            end
            if !t1728_md
                if ((t1726_scrut) isa Constant)
                    t1727_m = t1724_a
                    t1728_md = true
                end
            end
            if !t1728_md
                l1733_l = nothing
                l1734_r = nothing
                if ((t1726_scrut) isa Application)
                    l1733_l = getfield((t1726_scrut), :fn)
                    l1734_r = getfield((t1726_scrut), :arg)
                    t1735_ar = (((t1723_cell[]))(t1724_a))(l1733_l)
                    t1727_m = (((t1723_cell[]))(t1735_ar))(l1734_r)
                    t1728_md = true
                end
            end
            if !t1728_md
                l1736_v = nothing
                l1737_bod = nothing
                if ((t1726_scrut) isa Abstraction)
                    l1736_v = getfield((t1726_scrut), :binder)
                    l1737_bod = getfield((t1726_scrut), :body)
                    t1738_ar = (((t1723_cell[]))(t1724_a))(l1736_v)
                    t1727_m = (((t1723_cell[]))(t1738_ar))(l1737_bod)
                    t1728_md = true
                end
            end
            if !t1728_md
                throw(Match_failure("basics.ml", 51, 4))
            end
    return t1727_m
end
end
    (t1739_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1739_a
    return t450_g((t1740_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1740_a
            return (t1741_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1741_a
    return (((t1723_cell[]))(t1741_a))(t1740_a)
end
end, t1739_a, 1)
end
end
# source basics.ml:60:69062
function t1742_g(t1743_a, t1744_a)
    Base.Experimental.@force_compile
    @nospecialize t1743_a
    @nospecialize t1744_a
    t1745_cell = MLRef(nothing)
    t1745_cell[] = (t1746_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1746_a
        return (t1747_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1747_a
            t1748_scrut = t1747_a
            t1749_m = nothing
            t1750_md = false
            if !t1750_md
                if ((t1748_scrut) isa PNil)
                    t1749_m = NIL
                    t1750_md = true
                end
            end
            if !t1750_md
                l1752_ty = nothing
                l1751_otys = nothing
                if ((t1748_scrut) isa PCons)
                    l1752_ty = getfield((t1748_scrut), :head)
                    l1751_otys = getfield((t1748_scrut), :tail)
                    t1753_ar = ml_iadd(t1746_a, 1)
                    t1754_c = (((t1745_cell[]))(t1753_ar))(l1751_otys)
                    t1755_c = t1683_g((t1746_a, l1752_ty))
                    t1749_m = PCons(t1755_c, t1754_c)
                    t1750_md = true
                end
            end
            if !t1750_md
                throw(Match_failure("basics.ml", 62, 4))
            end
    return t1749_m
end
end
    t1756_ifr = nothing
    if (ml_eq(t1744_a, NIL))
        t1756_ifr = NIL
    else
        t1757_ar = ((t1690_g))(t1743_a)
        t1756_ifr = (((t1745_cell[]))(t1757_ar))(t1744_a)
    end
    return t1756_ifr
end
function t1742_g(t1758_a)
    Base.Experimental.@force_compile
    @nospecialize t1758_a
    return (t1759_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1759_a
        return t1742_g(t1758_a, t1759_a)
end
end
# source basics.ml:67:69252
function t1760_g(t1761_a)
    Base.Experimental.@force_compile
    @nospecialize t1761_a
    l1762_asl = getfield((t1761_a), 1)
    l1763_w = getfield((t1761_a), 2)
    t1764_ar = ((t1690_g))(PCons(l1763_w, NIL))
    return t450_g((t1765_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1765_a
        l1766_th = getfield((t1765_a), 2)
        return (t1767_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1767_a
            t1768_c = hyp(l1766_th)
            t1769_c = concl(l1766_th)
            t1770_ar = PCons(t1769_c, t1768_c)
            t1771_ar = ((t1690_g))(t1770_ar)
    return ml_max(t1767_a, t1771_ar)
end
end, l1762_asl, t1764_ar)
end
# source basics.ml:75:69626
function t1772_g(t1773_a)
    Base.Experimental.@force_compile
    @nospecialize t1773_a
    t1774_scrut = t1773_a
    t1775_m = nothing
    t1776_md = false
    if !t1776_md
        l1778_ty1 = nothing
        l1777_ty2 = nothing
        if (((t1774_scrut) isa TypeApplication) && ((ml_equal((getfield((t1774_scrut), :name)), "fun")) && (((ml_tyarg_list((t1774_scrut))) isa PCons) && (((getfield((ml_tyarg_list((t1774_scrut))), :tail)) isa PCons) && ((getfield((getfield((ml_tyarg_list((t1774_scrut))), :tail)), :tail)) isa PNil)))))
            l1778_ty1 = getfield((ml_tyarg_list((t1774_scrut))), :head)
            l1777_ty2 = getfield((getfield((ml_tyarg_list((t1774_scrut))), :tail)), :head)
            t1775_m = (l1778_ty1, l1777_ty2)
            t1776_md = true
        end
    end
    if !t1776_md
        t1775_m = ml_failwith("dest_fun_ty")
        t1776_md = true
    end
    if !t1776_md
        throw(Match_failure("basics.ml", 76, 2))
    end
    return t1775_m
end
# source basics.ml:80:69738
function t1779_g(t1780_a, t1781_a)
    Base.Experimental.@force_compile
    @nospecialize t1780_a
    @nospecialize t1781_a
    t1782_bl = ml_eq(t1781_a, t1780_a)
    t1783_br = true
    if !(t1782_bl)
        t1784_bl = is_type(t1781_a)
        t1785_br = false
        if t1784_bl
            t1786_ar = dest_type(t1781_a)
            t1787_ar = ml_snd(t1786_ar)
            t1788_ar = ((t1779_g))(t1780_a)
            t1785_br = t620_g(t1788_ar, t1787_ar)
        end
        t1783_br = t1785_br
    end
    return t1783_br
end
function t1779_g(t1789_a)
    Base.Experimental.@force_compile
    @nospecialize t1789_a
    return (t1790_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1790_a
        return t1779_g(t1789_a, t1790_a)
end
end
# source basics.ml:84:69850
function t1791_g(t1792_a, t1793_a)
    Base.Experimental.@force_compile
    @nospecialize t1792_a
    @nospecialize t1793_a
    t1794_tryr = nothing
    try
        t1794_tryr = t829_g(t1793_a, t1792_a)
    catch t1796_exn
        if !(t1796_exn isa MLException); rethrow(); end
        t1795_tryd = false
        if !t1795_tryd
            if ((t1796_exn) isa HolError)
                t1797_ifr = nothing
                if (is_vartype(t1793_a))
                    t1797_ifr = t1793_a
                else
                    t1798_lv = dest_type(t1793_a)
                    l1799_tycon = getfield((t1798_lv), 1)
                    l1800_tyvars = getfield((t1798_lv), 2)
                    t1801_ar = ((t1791_g))(t1792_a)
                    t1802_tp = (((t339_g))(t1801_ar))(l1800_tyvars)
                    t1803_ar = (l1799_tycon, t1802_tp)
                    t1797_ifr = mk_type(t1803_ar)
                end
                t1794_tryr = t1797_ifr
                t1795_tryd = true
            end
        end
        if !t1795_tryd; rethrow(); end
    end
    return t1794_tryr
end
function t1791_g(t1804_a)
    Base.Experimental.@force_compile
    @nospecialize t1804_a
    return (t1805_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1805_a
        return t1791_g(t1804_a, t1805_a)
end
end
# source basics.ml:94:70277
function t1806_g(t1807_a)
    Base.Experimental.@force_compile
    @nospecialize t1807_a
    t1808_tryr = nothing
    try
        t1810_ar = dest_abs(t1807_a)
        t1808_tryr = ml_fst(t1810_ar)
    catch t1811_exn
        if !(t1811_exn isa MLException); rethrow(); end
        t1809_tryd = false
        if !t1809_tryd
            if ((t1811_exn) isa HolError)
                t1808_tryr = ml_failwith("bndvar: Not an abstraction")
                t1809_tryd = true
            end
        end
        if !t1809_tryd; rethrow(); end
    end
    return t1808_tryr
end
# source basics.ml:98:70377
function t1812_g(t1813_a)
    Base.Experimental.@force_compile
    @nospecialize t1813_a
    t1814_tryr = nothing
    try
        t1816_ar = dest_abs(t1813_a)
        t1814_tryr = ml_snd(t1816_ar)
    catch t1817_exn
        if !(t1817_exn isa MLException); rethrow(); end
        t1815_tryd = false
        if !t1815_tryd
            if ((t1817_exn) isa HolError)
                t1814_tryr = ml_failwith("body: Not an abstraction")
                t1815_tryd = true
            end
        end
        if !t1815_tryd; rethrow(); end
    end
    return t1814_tryr
end
# source basics.ml:102:70473
function t1818_g(t1819_a)
    Base.Experimental.@force_compile
    @nospecialize t1819_a
    l1820_h = getfield((t1819_a), 1)
    l1821_t = getfield((t1819_a), 2)
    t1822_ar = ((t268_g))(mk_comb)
    t1823_ar = ((t289_g))(t1822_ar)
    return t463_g(t1823_ar, l1821_t, l1820_h)
end
# source basics.ml:104:70535
function t1824_g(t1825_a)
    Base.Experimental.@force_compile
    @nospecialize t1825_a
    l1826_vs = getfield((t1825_a), 1)
    l1827_bod = getfield((t1825_a), 2)
    t1828_ar = ((t268_g))(mk_abs)
    return t450_g(t1828_ar, l1826_vs, l1827_bod)
end
# source basics.ml:106:70593
const t1829_g = let
    t536_g(dest_comb)
end
# source basics.ml:108:70637
const t1830_g = let
    ((t522_g))(dest_abs)
end
# source basics.ml:116:71076
function t1831_g(t1832_a, t1833_a)
    Base.Experimental.@force_compile
    @nospecialize t1832_a
    @nospecialize t1833_a
    t1834_scrut = t1833_a
    t1835_m = nothing
    t1836_md = false
    if !t1836_md
        l1837_s_ = nothing
        if (((t1834_scrut) isa Application) && (((getfield((t1834_scrut), :fn)) isa Application) && ((getfield((getfield((t1834_scrut), :fn)), :fn)) isa Constant)))
            l1837_s_ = getfield((getfield((getfield((t1834_scrut), :fn)), :fn)), :name)
            t1835_m = ml_eq(l1837_s_, t1832_a)
            t1836_md = true
        end
    end
    if !t1836_md
        t1835_m = false
        t1836_md = true
    end
    if !t1836_md
        throw(Match_failure("basics.ml", 117, 2))
    end
    return t1835_m
end
function t1831_g(t1838_a)
    Base.Experimental.@force_compile
    @nospecialize t1838_a
    return (t1839_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1839_a
        return t1831_g(t1838_a, t1839_a)
end
end
# source basics.ml:121:71173
function t1840_g(t1841_a, t1842_a)
    Base.Experimental.@force_compile
    @nospecialize t1841_a
    @nospecialize t1842_a
    t1843_scrut = t1842_a
    t1844_m = nothing
    t1845_md = false
    if !t1845_md
        l1846_s_ = nothing
        l1847_l = nothing
        l1848_r = nothing
        if (((t1843_scrut) isa Application) && (((getfield((t1843_scrut), :fn)) isa Application) && ((getfield((getfield((t1843_scrut), :fn)), :fn)) isa Constant)))
            l1846_s_ = getfield((getfield((getfield((t1843_scrut), :fn)), :fn)), :name)
            l1847_l = getfield((getfield((t1843_scrut), :fn)), :arg)
            l1848_r = getfield((t1843_scrut), :arg)
            if (ml_eq(l1846_s_, t1841_a))
                t1844_m = (l1847_l, l1848_r)
                t1845_md = true
            end
        end
    end
    if !t1845_md
        t1844_m = ml_failwith("dest_binary")
        t1845_md = true
    end
    if !t1845_md
        throw(Match_failure("basics.ml", 122, 2))
    end
    return t1844_m
end
function t1840_g(t1849_a)
    Base.Experimental.@force_compile
    @nospecialize t1849_a
    return (t1850_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1850_a
        return t1840_g(t1849_a, t1850_a)
end
end
# source basics.ml:126:71300
function t1851_g(t1852_a)
    Base.Experimental.@force_compile
    @nospecialize t1852_a
    l1853_c = mk_const((t1852_a, NIL))
    return (t1854_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1854_a
        l1855_l = getfield((t1854_a), 1)
        l1856_r = getfield((t1854_a), 2)
        t1857_tryr = nothing
        try
            t1859_tp = mk_comb((l1853_c, l1855_l))
            t1860_ar = (t1859_tp, l1856_r)
            t1857_tryr = mk_comb(t1860_ar)
        catch t1861_exn
            if !(t1861_exn isa MLException); rethrow(); end
            t1858_tryd = false
            if !t1858_tryd
                if ((t1861_exn) isa HolError)
                    t1857_tryr = ml_failwith("mk_binary")
                    t1858_tryd = true
                end
            end
            if !t1858_tryd; rethrow(); end
        end
    return t1857_tryr
end
end
# source basics.ml:135:71687
function t1862_g(t1863_a, t1864_a)
    Base.Experimental.@force_compile
    @nospecialize t1863_a
    @nospecialize t1864_a
    t1865_ifr = nothing
    if (ml_eq(t1864_a, NIL))
        t1865_ifr = NIL
    else
        t1866_ar = t325_g(t1864_a)
        l1867_vh = variant(t1863_a, t1866_ar)
        t1868_ar = t332_g(t1864_a)
        t1869_c = t1862_g(PCons(l1867_vh, t1863_a), t1868_ar)
        t1865_ifr = PCons(l1867_vh, t1869_c)
    end
    return t1865_ifr
end
function t1862_g(t1870_a)
    Base.Experimental.@force_compile
    @nospecialize t1870_a
    return (t1871_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1871_a
        return t1862_g(t1870_a, t1871_a)
end
end
# source basics.ml:145:72207
const t1872_g = let
    t1873_cell = MLRef(nothing)
    t1873_cell[] = (t1874_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1874_a
        l1877_a = t1874_a
        l1875_acc = getfield((t1874_a), 1)
        l1876_seen = getfield((t1874_a), 2)
        return (t1878_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1878_a
            t1879_scrut = t1878_a
            t1880_m = nothing
            t1881_md = false
            if !t1881_md
                if ((t1879_scrut) isa Variable)
                    t1882_ifr = nothing
                    if (t1294_g(l1876_seen, t1878_a, false))
                        t1882_ifr = l1877_a
                    else
                        t1883_tp = ((((t1541_g))(t1878_a))(true))(l1876_seen)
                        t1882_ifr = (PCons(t1878_a, l1875_acc), t1883_tp)
                    end
                    t1880_m = t1882_ifr
                    t1881_md = true
                end
            end
            if !t1881_md
                if ((t1879_scrut) isa Constant)
                    t1880_m = l1877_a
                    t1881_md = true
                end
            end
            if !t1881_md
                l1884_v = nothing
                l1885_bod = nothing
                if ((t1879_scrut) isa Abstraction)
                    l1884_v = getfield((t1879_scrut), :binder)
                    l1885_bod = getfield((t1879_scrut), :body)
                    t1886_ifr = nothing
                    if (t1294_g(l1876_seen, l1884_v, false))
                        t1886_ifr = l1877_a
                    else
                        t1887_tp = ((((t1541_g))(l1884_v))(true))(l1876_seen)
                        t1886_ifr = (PCons(l1884_v, l1875_acc), t1887_tp)
                    end
                    t1888_ar = t1886_ifr
                    t1880_m = (((t1873_cell[]))(t1888_ar))(l1885_bod)
                    t1881_md = true
                end
            end
            if !t1881_md
                l1889_l = nothing
                l1890_r = nothing
                if ((t1879_scrut) isa Application)
                    l1889_l = getfield((t1879_scrut), :fn)
                    l1890_r = getfield((t1879_scrut), :arg)
                    t1891_ar = (((t1873_cell[]))(l1877_a))(l1889_l)
                    t1880_m = (((t1873_cell[]))(t1891_ar))(l1890_r)
                    t1881_md = true
                end
            end
            if !t1881_md
                throw(Match_failure("basics.ml", 147, 4))
            end
    return t1880_m
end
end
    (t1892_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1892_a
        t1893_ar = (((t1873_cell[]))((NIL, t1152_g)))(t1892_a)
    return ml_fst(t1893_ar)
end
end
# source basics.ml:160:72845
const t1894_g = let
    t1895_cell = MLRef(nothing)
    t1895_cell[] = (t1896_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1896_a
        return (t1897_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1897_a
            t1898_ifr = nothing
            if (ml_eq(t1896_a, NIL))
                t1898_ifr = t1897_a
            else
                t1899_tryr = nothing
                try
                    t1901_ar = ((ml_curried(aconv, 2)))(t1897_a)
                    t1902_ar = (((t301_g))(t1901_ar))(ml_snd)
                    t1903_ar = t684_g(t1902_ar, t1896_a)
                    t1899_tryr = ml_fst(t1903_ar)
                catch t1904_exn
                    if !(t1904_exn isa MLException); rethrow(); end
                    t1900_tryd = false
                    if !t1900_tryd
                        if ((t1904_exn) isa HolError)
                            t1905_scrut = t1897_a
                            t1906_m = nothing
                            t1907_md = false
                            if !t1907_md
                                l1908_f = nothing
                                l1909_x = nothing
                                if ((t1905_scrut) isa Application)
                                    l1908_f = getfield((t1905_scrut), :fn)
                                    l1909_x = getfield((t1905_scrut), :arg)
                                    l1910_f_ = (((t1895_cell[]))(t1896_a))(l1908_f)
                                    l1911_x_ = (((t1895_cell[]))(t1896_a))(l1909_x)
                                    t1912_bl = ml_phys_eq(l1910_f_, l1908_f)
                                    t1913_br = false
                                    if t1912_bl
                                        t1913_br = ml_phys_eq(l1911_x_, l1909_x)
                                    end
                                    t1914_ifr = nothing
                                    if (t1913_br)
                                        t1914_ifr = t1897_a
                                    else
                                        t1914_ifr = mk_comb((l1910_f_, l1911_x_))
                                    end
                                    t1906_m = t1914_ifr
                                    t1907_md = true
                                end
                            end
                            if !t1907_md
                                l1915_v = nothing
                                l1916_bod = nothing
                                if ((t1905_scrut) isa Abstraction)
                                    l1915_v = getfield((t1905_scrut), :binder)
                                    l1916_bod = getfield((t1905_scrut), :body)
                                    t1917_ar = ((ml_curried(vfree_in, 2)))(l1915_v)
                                    t1918_ar = (((t301_g))(ml_not))(t1917_ar)
                                    t1919_ar = (((t301_g))(t1918_ar))(ml_snd)
                                    l1920_ilist_ = t640_g(t1919_ar, t1896_a)
                                    t1921_tp = (((t1895_cell[]))(l1920_ilist_))(l1916_bod)
                                    t1922_ar = (l1915_v, t1921_tp)
                                    t1906_m = mk_abs(t1922_ar)
                                    t1907_md = true
                                end
                            end
                            if !t1907_md
                                t1906_m = t1897_a
                                t1907_md = true
                            end
                            if !t1907_md
                                throw(Match_failure("basics.ml", 164, 4))
                            end
                            t1899_tryr = t1906_m
                            t1900_tryd = true
                        end
                    end
                    if !t1900_tryd; rethrow(); end
                end
                t1898_ifr = t1899_tryr
            end
    return t1898_ifr
end
end
    (t1923_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1923_a
        l1928_theta = t640_g((t1924_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1924_a
            l1925_s = getfield((t1924_a), 1)
            l1926_t = getfield((t1924_a), 2)
            t1927_ar = ml_compare(l1925_s, l1926_t)
    return ml_neq(t1927_ar, 0)
end, t1923_a)
        t1929_ifr = nothing
        if (ml_eq(l1928_theta, NIL))
            t1929_ifr = (t1930_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1930_a
    return t1930_a
end
        else
            t1931_lv = t855_g(l1928_theta)
            l1932_ts = getfield((t1931_lv), 1)
            l1933_xs = getfield((t1931_lv), 2)
            t1929_ifr = (t1934_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1934_a
                t1935_ar = (((t339_g))(type_of))(l1933_xs)
                l1936_gs = t1742_g(PCons(t1934_a, NIL), t1935_ar)
                t1937_ar = t842_g(l1936_gs, l1933_xs)
                l1938_tm_ = (((t1895_cell[]))(t1937_ar))(t1934_a)
                t1939_ifr = nothing
                if (ml_phys_eq(l1938_tm_, t1934_a))
                    t1939_ifr = t1934_a
                else
                    t1940_ar = t842_g(l1932_ts, l1936_gs)
                    t1939_ifr = vsubst(t1940_ar, l1938_tm_)
                end
    return t1939_ifr
end
        end
    return t1929_ifr
end
end
# source basics.ml:184:73831
function t1941_g(t1942_a, t1943_a)
    Base.Experimental.@force_compile
    @nospecialize t1942_a
    @nospecialize t1943_a
    t1944_tryr = nothing
    try
        t1944_tryr = dest_abs(t1943_a)
    catch t1946_exn
        if !(t1946_exn isa MLException); rethrow(); end
        t1945_tryd = false
        if !t1945_tryd
            if ((t1946_exn) isa HolError)
                t1944_tryr = ml_failwith("alpha: Not an abstraction")
                t1945_tryd = true
            end
        end
        if !t1945_tryd; rethrow(); end
    end
    t1947_lv = t1944_tryr
    l1948_v0 = getfield((t1947_lv), 1)
    l1949_bod = getfield((t1947_lv), 2)
    t1950_ifr = nothing
    if (ml_eq(t1942_a, l1948_v0))
        t1950_ifr = t1943_a
    else
        t1951_ar = type_of(l1948_v0)
        t1952_ar = type_of(t1942_a)
        t1953_bl = ml_eq(t1952_ar, t1951_ar)
        t1954_br = false
        if t1953_bl
            t1955_ar = vfree_in(t1942_a, l1949_bod)
            t1954_br = ml_not(t1955_ar)
        end
        t1956_ifr = nothing
        if (t1954_br)
            t1957_tp = vsubst(PCons((t1942_a, l1948_v0), NIL), l1949_bod)
            t1958_ar = (t1942_a, t1957_tp)
            t1956_ifr = mk_abs(t1958_ar)
        else
            t1956_ifr = ml_failwith("alpha: Invalid new variable")
        end
        t1950_ifr = t1956_ifr
    end
    return t1950_ifr
end
function t1941_g(t1959_a)
    Base.Experimental.@force_compile
    @nospecialize t1959_a
    return (t1960_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1960_a
        return t1941_g(t1959_a, t1960_a)
end
end
# source basics.ml:196:74353
function t1961_g(t1962_a, t1963_a, t1964_a)
    Base.Experimental.@force_compile
    @nospecialize t1962_a
    @nospecialize t1963_a
    @nospecialize t1964_a
    t1965_ifr = nothing
    if (is_vartype(t1962_a))
        t1966_tryr = nothing
        try
            t1968_ar = t829_g(t1962_a, t1964_a)
            t1969_ifr = nothing
            if (ml_eq(t1968_ar, t1963_a))
                t1969_ifr = t1964_a
            else
                t1969_ifr = ml_failwith("type_match")
            end
            t1966_tryr = t1969_ifr
        catch t1970_exn
            if !(t1970_exn isa MLException); rethrow(); end
            t1967_tryd = false
            if !t1967_tryd
                if (((t1970_exn) isa HolError) && (ml_equal((getfield((t1970_exn), :message)), "find")))
                    t1966_tryr = PCons((t1963_a, t1962_a), t1964_a)
                    t1967_tryd = true
                end
            end
            if !t1967_tryd; rethrow(); end
        end
        t1965_ifr = t1966_tryr
    else
        t1971_lv = dest_type(t1962_a)
        l1972_vop = getfield((t1971_lv), 1)
        l1973_vargs = getfield((t1971_lv), 2)
        t1974_lv = dest_type(t1963_a)
        l1975_cop = getfield((t1974_lv), 1)
        l1976_cargs = getfield((t1974_lv), 2)
        t1977_ifr = nothing
        if (ml_eq(l1972_vop, l1975_cop))
            t1977_ifr = t488_g(t1961_g, l1973_vargs, l1976_cargs, t1964_a)
        else
            t1977_ifr = ml_failwith("type_match")
        end
        t1965_ifr = t1977_ifr
    end
    return t1965_ifr
end
function t1961_g(t1978_a)
    Base.Experimental.@force_compile
    @nospecialize t1978_a
    return (t1979_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1979_a
        return (t1980_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t1980_a
        return t1961_g(t1978_a, t1979_a, t1980_a)
end
end
end
# source basics.ml:209:74945
function t1981_g(t1982_a)
    Base.Experimental.@force_compile
    @nospecialize t1982_a
    l1983_c = getfield((t1982_a), 1)
    l1984_ty = getfield((t1982_a), 2)
    t1985_tryr = nothing
    try
        l1987_uty = get_const_type(l1983_c)
        l1988_mat = t1961_g(l1987_uty, l1984_ty, NIL)
        l1989_con = mk_const((l1983_c, l1988_mat))
        t1990_ar = type_of(l1989_con)
        t1991_ifr = nothing
        if (ml_eq(t1990_ar, l1984_ty))
            t1991_ifr = l1989_con
        else
            t1991_ifr = t266_g(nothing)
        end
        t1985_tryr = t1991_ifr
    catch t1992_exn
        if !(t1992_exn isa MLException); rethrow(); end
        t1986_tryd = false
        if !t1986_tryd
            if ((t1992_exn) isa HolError)
                t1985_tryr = ml_failwith("mk_const: generic type cannot be instantiated")
                t1986_tryd = true
            end
        end
        if !t1986_tryd; rethrow(); end
    end
    return t1985_tryr
end
# source basics.ml:220:75446
function t1993_g(t1994_a)
    Base.Experimental.@force_compile
    @nospecialize t1994_a
    l1995_tm1 = getfield((t1994_a), 1)
    l1996_tm2 = getfield((t1994_a), 2)
    t1997_ar = type_of(l1995_tm1)
    t1998_scrut = dest_type(t1997_ar)
    t1999_m = nothing
    t2000_md = false
    if !t2000_md
        l2001_ty = nothing
        if ((ml_equal((getfield((t1998_scrut), 1)), "fun")) && (((getfield((t1998_scrut), 2)) isa PCons) && (((getfield((getfield((t1998_scrut), 2)), :tail)) isa PCons) && ((getfield((getfield((getfield((t1998_scrut), 2)), :tail)), :tail)) isa PNil))))
            l2001_ty = getfield((getfield((t1998_scrut), 2)), :head)
            t2002_ar = type_of(l1996_tm2)
            l2003_tyins = t1961_g(l2001_ty, t2002_ar, NIL)
            t2004_tp = inst(l2003_tyins, l1995_tm1)
            t2005_ar = (t2004_tp, l1996_tm2)
            t1999_m = mk_comb(t2005_ar)
            t2000_md = true
        end
    end
    if !t2000_md
        throw(Match_failure("basics.ml", 221, 2))
    end
    return t1999_m
end
# source basics.ml:229:75840
function t2006_g(t2007_a, t2008_a)
    Base.Experimental.@force_compile
    @nospecialize t2007_a
    @nospecialize t2008_a
    t2009_ar = get_const_type(t2007_a)
    t2010_lv = t561_g(t1772_g, t2008_a, t2009_ar)
    l2011_atys = getfield((t2010_lv), 1)
    l2015_tyin = t488_g((t2012_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2012_a
        return (t2013_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2013_a
            t2014_ar = type_of(t2013_a)
    return (((t1961_g))(t2012_a))(t2014_ar)
end
end, l2011_atys, t2008_a, NIL)
    t2016_tp = mk_const((t2007_a, l2015_tyin))
    t2017_ar = (t2016_tp, t2008_a)
    return t1818_g(t2017_ar)
end
function t2006_g(t2018_a)
    Base.Experimental.@force_compile
    @nospecialize t2018_a
    return (t2019_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2019_a
        return t2006_g(t2018_a, t2019_a)
end
end
# source basics.ml:238:76297
function t2020_g(t2021_a)
    Base.Experimental.@force_compile
    @nospecialize t2021_a
    t2022_lv = dest_thm(t2021_a)
    l2023_asl = getfield((t2022_lv), 1)
    l2024_c = getfield((t2022_lv), 2)
    t2025_ar = frees(l2024_c)
    t2026_ar = (((t301_g))(t783_g))(frees)
    return t450_g(t2026_ar, l2023_asl, t2025_ar)
end
# source basics.ml:246:76628
function t2027_g(t2028_a, t2029_a)
    Base.Experimental.@force_compile
    @nospecialize t2028_a
    @nospecialize t2029_a
    t2030_ifr = nothing
    if (aconv(t2028_a, t2029_a))
        t2030_ifr = true
    else
        t2031_ifr = nothing
        if (is_comb(t2029_a))
            t2032_lv = dest_comb(t2029_a)
            l2033_l = getfield((t2032_lv), 1)
            l2034_r = getfield((t2032_lv), 2)
            t2035_bl = t2027_g(t2028_a, l2033_l)
            t2036_br = true
            if !(t2035_bl)
                t2036_br = t2027_g(t2028_a, l2034_r)
            end
            t2031_ifr = t2036_br
        else
            t2037_ifr = nothing
            if (is_abs(t2029_a))
                t2038_lv = dest_abs(t2029_a)
                l2039_bv = getfield((t2038_lv), 1)
                l2040_bod = getfield((t2038_lv), 2)
                t2041_ar = vfree_in(l2039_bv, t2028_a)
                t2042_bl = ml_not(t2041_ar)
                t2043_br = false
                if t2042_bl
                    t2043_br = t2027_g(t2028_a, l2040_bod)
                end
                t2037_ifr = t2043_br
            else
                t2037_ifr = false
            end
            t2031_ifr = t2037_ifr
        end
        t2030_ifr = t2031_ifr
    end
    return t2030_ifr
end
function t2027_g(t2044_a)
    Base.Experimental.@force_compile
    @nospecialize t2044_a
    return (t2045_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2045_a
        return t2027_g(t2044_a, t2045_a)
end
end
# source basics.ml:259:77133
function t2046_g(t2047_a, t2048_a)
    Base.Experimental.@force_compile
    @nospecialize t2047_a
    @nospecialize t2048_a
    t2049_ifr = nothing
    if (((t2047_a))(t2048_a))
        t2049_ifr = t2048_a
    else
        t2050_ifr = nothing
        if (is_abs(t2048_a))
            t2051_ar = t1812_g(t2048_a)
            t2050_ifr = t2046_g(t2047_a, t2051_ar)
        else
            t2052_ifr = nothing
            if (is_comb(t2048_a))
                t2053_lv = dest_comb(t2048_a)
                l2054_l = getfield((t2053_lv), 1)
                l2055_r = getfield((t2053_lv), 2)
                t2056_tryr = nothing
                try
                    t2056_tryr = t2046_g(t2047_a, l2054_l)
                catch t2058_exn
                    if !(t2058_exn isa MLException); rethrow(); end
                    t2057_tryd = false
                    if !t2057_tryd
                        if ((t2058_exn) isa HolError)
                            t2056_tryr = t2046_g(t2047_a, l2055_r)
                            t2057_tryd = true
                        end
                    end
                    if !t2057_tryd; rethrow(); end
                end
                t2052_ifr = t2056_tryr
            else
                t2052_ifr = ml_failwith("find_term")
            end
            t2050_ifr = t2052_ifr
        end
        t2049_ifr = t2050_ifr
    end
    return t2049_ifr
end
function t2046_g(t2059_a)
    Base.Experimental.@force_compile
    @nospecialize t2059_a
    return (t2060_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2060_a
        return t2046_g(t2059_a, t2060_a)
end
end
# source basics.ml:267:77364
const t2061_g = let
    t2062_cell = MLRef(nothing)
    t2062_cell[] = (t2063_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2063_a
        return (t2064_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2064_a
            return (t2065_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2065_a
                t2066_ifr = nothing
                if (((t2064_a))(t2065_a))
                    t2066_ifr = t777_g(t2065_a, t2063_a)
                else
                    t2066_ifr = t2063_a
                end
                l2067_tl_ = t2066_ifr
                t2068_ifr = nothing
                if (is_abs(t2065_a))
                    t2069_ar = t1812_g(t2065_a)
                    t2068_ifr = ((((t2062_cell[]))(l2067_tl_))(t2064_a))(t2069_ar)
                else
                    t2070_ifr = nothing
                    if (is_comb(t2065_a))
                        t2071_ar = rand(t2065_a)
                        t2072_ar = rator(t2065_a)
                        t2073_ar = ((((t2062_cell[]))(l2067_tl_))(t2064_a))(t2072_ar)
                        t2070_ifr = ((((t2062_cell[]))(t2073_ar))(t2064_a))(t2071_ar)
                    else
                        t2070_ifr = l2067_tl_
                    end
                    t2068_ifr = t2070_ifr
                end
    return t2068_ifr
end
end
end
    ((t2062_cell[]))(NIL)
end
# source basics.ml:283:78018
function t2074_g(t2075_a, t2076_a)
    Base.Experimental.@force_compile
    @nospecialize t2075_a
    @nospecialize t2076_a
    t2077_scrut = t2076_a
    t2078_m = nothing
    t2079_md = false
    if !t2079_md
        l2080_s_ = nothing
        if (((t2077_scrut) isa Application) && (((getfield((t2077_scrut), :fn)) isa Constant) && ((getfield((t2077_scrut), :arg)) isa Abstraction)))
            l2080_s_ = getfield((getfield((t2077_scrut), :fn)), :name)
            t2078_m = ml_eq(l2080_s_, t2075_a)
            t2079_md = true
        end
    end
    if !t2079_md
        t2078_m = false
        t2079_md = true
    end
    if !t2079_md
        throw(Match_failure("basics.ml", 284, 2))
    end
    return t2078_m
end
function t2074_g(t2081_a)
    Base.Experimental.@force_compile
    @nospecialize t2081_a
    return (t2082_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2082_a
        return t2074_g(t2081_a, t2082_a)
end
end
# source basics.ml:288:78114
function t2083_g(t2084_a, t2085_a)
    Base.Experimental.@force_compile
    @nospecialize t2084_a
    @nospecialize t2085_a
    t2086_scrut = t2085_a
    t2087_m = nothing
    t2088_md = false
    if !t2088_md
        l2089_s_ = nothing
        l2090_x = nothing
        l2091_t = nothing
        if (((t2086_scrut) isa Application) && (((getfield((t2086_scrut), :fn)) isa Constant) && ((getfield((t2086_scrut), :arg)) isa Abstraction)))
            l2089_s_ = getfield((getfield((t2086_scrut), :fn)), :name)
            l2090_x = getfield((getfield((t2086_scrut), :arg)), :binder)
            l2091_t = getfield((getfield((t2086_scrut), :arg)), :body)
            if (ml_eq(l2089_s_, t2084_a))
                t2087_m = (l2090_x, l2091_t)
                t2088_md = true
            end
        end
    end
    if !t2088_md
        t2087_m = ml_failwith("dest_binder")
        t2088_md = true
    end
    if !t2088_md
        throw(Match_failure("basics.ml", 289, 2))
    end
    return t2087_m
end
function t2083_g(t2092_a)
    Base.Experimental.@force_compile
    @nospecialize t2092_a
    return (t2093_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2093_a
        return t2083_g(t2092_a, t2093_a)
end
end
# source basics.ml:293:78240
function t2094_g(t2095_a)
    Base.Experimental.@force_compile
    @nospecialize t2095_a
    l2096_c = mk_const((t2095_a, NIL))
    return (t2097_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2097_a
        l2098_v = getfield((t2097_a), 1)
        l2099_tm = getfield((t2097_a), 2)
        t2100_tp = mk_abs((l2098_v, l2099_tm))
        t2101_tp = type_of(l2098_v)
        t2102_c = (t2101_tp, aty)
        t2103_ar = PCons(t2102_c, NIL)
        t2104_tp = inst(t2103_ar, l2096_c)
        t2105_ar = (t2104_tp, t2100_tp)
    return mk_comb(t2105_ar)
end
end
# source basics.ml:301:78593
function t2106_g(t2107_a, t2108_a)
    Base.Experimental.@force_compile
    @nospecialize t2107_a
    @nospecialize t2108_a
    t2109_scrut = t2108_a
    t2110_m = nothing
    t2111_md = false
    if !t2111_md
        l2112_op_ = nothing
        if (((t2109_scrut) isa Application) && ((getfield((t2109_scrut), :fn)) isa Application))
            l2112_op_ = getfield((getfield((t2109_scrut), :fn)), :fn)
            t2110_m = ml_eq(l2112_op_, t2107_a)
            t2111_md = true
        end
    end
    if !t2111_md
        t2110_m = false
        t2111_md = true
    end
    if !t2111_md
        throw(Match_failure("basics.ml", 302, 2))
    end
    return t2110_m
end
function t2106_g(t2113_a)
    Base.Experimental.@force_compile
    @nospecialize t2113_a
    return (t2114_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2114_a
        return t2106_g(t2113_a, t2114_a)
end
end
# source basics.ml:306:78684
function t2115_g(t2116_a, t2117_a)
    Base.Experimental.@force_compile
    @nospecialize t2116_a
    @nospecialize t2117_a
    t2118_scrut = t2117_a
    t2119_m = nothing
    t2120_md = false
    if !t2120_md
        l2121_op_ = nothing
        l2122_l = nothing
        l2123_r = nothing
        if (((t2118_scrut) isa Application) && ((getfield((t2118_scrut), :fn)) isa Application))
            l2121_op_ = getfield((getfield((t2118_scrut), :fn)), :fn)
            l2122_l = getfield((getfield((t2118_scrut), :fn)), :arg)
            l2123_r = getfield((t2118_scrut), :arg)
            if (ml_eq(l2121_op_, t2116_a))
                t2119_m = (l2122_l, l2123_r)
                t2120_md = true
            end
        end
    end
    if !t2120_md
        t2119_m = ml_failwith("dest_binop")
        t2120_md = true
    end
    if !t2120_md
        throw(Match_failure("basics.ml", 307, 2))
    end
    return t2119_m
end
function t2115_g(t2124_a)
    Base.Experimental.@force_compile
    @nospecialize t2124_a
    return (t2125_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2125_a
        return t2115_g(t2124_a, t2125_a)
end
end
# source basics.ml:311:78804
function t2126_g(t2127_a, t2128_a)
    Base.Experimental.@force_compile
    @nospecialize t2127_a
    @nospecialize t2128_a
    l2129_f = mk_comb((t2127_a, t2128_a))
    return (t2130_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2130_a
    return mk_comb((l2129_f, t2130_a))
end
end
function t2126_g(t2131_a)
    Base.Experimental.@force_compile
    @nospecialize t2131_a
    return (t2132_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2132_a
        return t2126_g(t2131_a, t2132_a)
end
end
# source basics.ml:315:78886
function t2133_g(t2134_a)
    Base.Experimental.@force_compile
    @nospecialize t2134_a
    t2135_ar = ((t2126_g))(t2134_a)
    return ((t476_g))(t2135_ar)
end
# source basics.ml:317:78937
function t2136_g(t2137_a)
    Base.Experimental.@force_compile
    @nospecialize t2137_a
    t2138_ar = ((t2115_g))(t2137_a)
    return t548_g(t2138_ar)
end
# source basics.ml:323:79223
const t2139_g = let
    ((t1831_g))("/\\")
end
# source basics.ml:324:79255
const t2140_g = let
    ((t1840_g))("/\\")
end
# source basics.ml:325:79291
const t2141_g = let
    t548_g(t2140_g)
end
# source basics.ml:327:79330
const t2142_g = let
    ((t1831_g))("==>")
end
# source basics.ml:328:79361
const t2143_g = let
    ((t1840_g))("==>")
end
# source basics.ml:330:79397
const t2144_g = let
    ((t2074_g))("!")
end
# source basics.ml:331:79429
const t2145_g = let
    ((t2083_g))("!")
end
# source basics.ml:332:79465
const t2146_g = let
    ((t522_g))(t2145_g)
end
# source basics.ml:334:79509
const t2147_g = let
    ((t2074_g))("?")
end
# source basics.ml:335:79541
const t2148_g = let
    ((t2083_g))("?")
end
# source basics.ml:336:79577
const t2149_g = let
    ((t522_g))(t2148_g)
end
# source basics.ml:338:79621
const t2150_g = let
    ((t1831_g))("\\/")
end
# source basics.ml:339:79653
const t2151_g = let
    ((t1840_g))("\\/")
end
# source basics.ml:340:79689
const t2152_g = let
    t548_g(t2151_g)
end
# source basics.ml:342:79728
function t2153_g(t2154_a)
    Base.Experimental.@force_compile
    @nospecialize t2154_a
    t2155_tryr = nothing
    try
        t2157_ar = rator(t2154_a)
        t2158_ar = dest_const(t2157_ar)
        t2159_ar = ml_fst(t2158_ar)
        t2155_tryr = ml_eq(t2159_ar, "~")
    catch t2160_exn
        if !(t2160_exn isa MLException); rethrow(); end
        t2156_tryd = false
        if !t2156_tryd
            if ((t2160_exn) isa HolError)
                t2155_tryr = false
                t2156_tryd = true
            end
        end
        if !t2156_tryd; rethrow(); end
    end
    return t2155_tryr
end
# source basics.ml:346:79811
function t2161_g(t2162_a)
    Base.Experimental.@force_compile
    @nospecialize t2162_a
    t2163_tryr = nothing
    try
        t2165_lv = dest_comb(t2162_a)
        l2166_n = getfield((t2165_lv), 1)
        l2167_p = getfield((t2165_lv), 2)
        t2168_ar = dest_const(l2166_n)
        t2169_ar = ml_fst(t2168_ar)
        t2170_ifr = nothing
        if (ml_eq(t2169_ar, "~"))
            t2170_ifr = l2167_p
        else
            t2170_ifr = t266_g(nothing)
        end
        t2163_tryr = t2170_ifr
    catch t2171_exn
        if !(t2171_exn isa MLException); rethrow(); end
        t2164_tryd = false
        if !t2164_tryd
            if ((t2171_exn) isa HolError)
                t2163_tryr = ml_failwith("dest_neg")
                t2164_tryd = true
            end
        end
        if !t2164_tryd; rethrow(); end
    end
    return t2163_tryr
end
# source basics.ml:351:79956
const t2172_g = let
    ((t2074_g))("?!")
end
# source basics.ml:352:79990
const t2173_g = let
    ((t2083_g))("?!")
end
# source basics.ml:354:80029
const t2174_g = let
    ((t1840_g))("CONS")
end
# source basics.ml:355:80066
const t2175_g = let
    ((t1831_g))("CONS")
end
# source basics.ml:356:80099
function t2176_g(t2177_a)
    Base.Experimental.@force_compile
    @nospecialize t2177_a
    t2178_tryr = nothing
    try
        t2180_lv = t522_g(t2174_g, t2177_a)
        l2181_tms = getfield((t2180_lv), 1)
        l2182_nil = getfield((t2180_lv), 2)
        t2183_ar = dest_const(l2182_nil)
        t2184_ar = ml_fst(t2183_ar)
        t2185_ifr = nothing
        if (ml_eq(t2184_ar, "NIL"))
            t2185_ifr = l2181_tms
        else
            t2185_ifr = t266_g(nothing)
        end
        t2178_tryr = t2185_ifr
    catch t2186_exn
        if !(t2186_exn isa MLException); rethrow(); end
        t2179_tryd = false
        if !t2179_tryd
            if ((t2186_exn) isa HolError)
                t2178_tryr = ml_failwith("dest_list")
                t2179_tryd = true
            end
        end
        if !t2179_tryd; rethrow(); end
    end
    return t2178_tryr
end
# source basics.ml:360:80265
const t2187_g = let
    ((t416_g))(t2176_g)
end
# source basics.ml:366:80537
const t2188_g = let
    t2189_cell = MLRef(nothing)
    t2189_cell[] = (t2190_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2190_a
        t2191_tryr = nothing
        try
            t2193_ar = dest_const(t2190_a)
            t2194_ar = ml_fst(t2193_ar)
            t2191_tryr = ml_eq(t2194_ar, "_0")
        catch t2195_exn
            if !(t2195_exn isa MLException); rethrow(); end
            t2192_tryd = false
            if !t2192_tryd
                if ((t2195_exn) isa HolError)
                    t2191_tryr = false
                    t2192_tryd = true
                end
            end
            if !t2192_tryd; rethrow(); end
        end
        t2196_ifr = nothing
        if (t2191_tryr)
            t2196_ifr = t948_g
        else
            t2197_lv = dest_comb(t2190_a)
            l2198_l = getfield((t2197_lv), 1)
            l2199_r = getfield((t2197_lv), 2)
            t2200_ar = ((t2189_cell[]))(l2199_r)
            l2201_n = bn_mul_slash(t950_g, t2200_ar)
            t2202_ar = dest_const(l2198_l)
            l2203_cn = ml_fst(t2202_ar)
            t2204_ifr = nothing
            if (ml_eq(l2203_cn, "BIT0"))
                t2204_ifr = l2201_n
            else
                t2205_ifr = nothing
                if (ml_eq(l2203_cn, "BIT1"))
                    t2205_ifr = bn_add_slash(l2201_n, t949_g)
                else
                    t2205_ifr = t266_g(nothing)
                end
                t2204_ifr = t2205_ifr
            end
            t2196_ifr = t2204_ifr
        end
    return t2196_ifr
end
    (t2206_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2206_a
        t2207_tryr = nothing
        try
            t2209_lv = dest_comb(t2206_a)
            l2210_l = getfield((t2209_lv), 1)
            l2211_r = getfield((t2209_lv), 2)
            t2212_ar = dest_const(l2210_l)
            t2213_ar = ml_fst(t2212_ar)
            t2214_ifr = nothing
            if (ml_eq(t2213_ar, "NUMERAL"))
                t2214_ifr = ((t2189_cell[]))(l2211_r)
            else
                t2214_ifr = t266_g(nothing)
            end
            t2207_tryr = t2214_ifr
        catch t2215_exn
            if !(t2215_exn isa MLException); rethrow(); end
            t2208_tryd = false
            if !t2208_tryd
                if ((t2215_exn) isa HolError)
                    t2207_tryr = ml_failwith("dest_numeral")
                    t2208_tryd = true
                end
            end
            if !t2208_tryd; rethrow(); end
        end
    return t2207_tryr
end
end
# source basics.ml:390:81818
const t2216_g = let
    l2217_dest_geq = ((t1840_g))("GEQ")
    (t2218_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2218_a
        t2219_tryr = nothing
        try
            t2221_ifr = nothing
            if (is_abs(t2218_a))
                t2221_ifr = dest_abs(t2218_a)
            else
                t2222_lv = dest_comb(t2218_a)
                l2223_l = getfield((t2222_lv), 1)
                l2224_r = getfield((t2222_lv), 2)
                t2225_ar = dest_const(l2223_l)
                t2226_ar = ml_fst(t2225_ar)
                t2227_ar = ml_eq(t2226_ar, "GABS")
                t2228_ifr = nothing
                if (ml_not(t2227_ar))
                    t2228_ifr = t266_g(nothing)
                else
                    t2229_ar = t1812_g(l2224_r)
                    t2230_ar = ((t2146_g))(t2229_ar)
                    t2231_ar = ml_snd(t2230_ar)
                    t2232_lv = ((l2217_dest_geq))(t2231_ar)
                    l2233_ltm = getfield((t2232_lv), 1)
                    l2234_rtm = getfield((t2232_lv), 2)
                    t2235_tp = rand(l2233_ltm)
                    t2228_ifr = (t2235_tp, l2234_rtm)
                end
                t2221_ifr = t2228_ifr
            end
            t2219_tryr = t2221_ifr
        catch t2236_exn
            if !(t2236_exn isa MLException); rethrow(); end
            t2220_tryd = false
            if !t2220_tryd
                if ((t2236_exn) isa HolError)
                    t2219_tryr = ml_failwith("dest_gabs: Not a generalized abstraction")
                    t2220_tryd = true
                end
            end
            if !t2220_tryd; rethrow(); end
        end
    return t2219_tryr
end
end
# source basics.ml:400:82181
const t2237_g = let
    ((t416_g))(t2216_g)
end
# source basics.ml:402:82212
const t2238_g = let
    l2239_consts = ml_ref(nothing)
    l2250_get_consts = (t2240_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2240_a
        t2241_scrut = ml_deref(l2239_consts)
        t2242_m = nothing
        t2243_md = false
        if !t2243_md
            l2244_c = nothing
            if ((t2241_scrut) isa Some)
                l2244_c = getfield((t2241_scrut), :value)
                t2242_m = l2244_c
                t2243_md = true
            end
        end
        if !t2243_md
            if ((t2241_scrut) === nothing)
                t2245_tp = mk_const(("GABS", NIL))
                t2246_tp = mk_const(("GEQ", NIL))
                t2247_tp = mk_const(("!", NIL))
                l2248_c = (t2247_tp, t2246_tp, t2245_tp)
                t2249_disc = ml_assign!(l2239_consts, Some(l2248_c))
                t2242_m = l2248_c
                t2243_md = true
            end
        end
        if !t2243_md
            throw(Match_failure("basics.ml", 405, 4))
        end
    return t2242_m
end
    (t2251_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2251_a
        l2252_tm1 = getfield((t2251_a), 1)
        l2253_tm2 = getfield((t2251_a), 2)
        t2254_ifr = nothing
        if (is_var(l2252_tm1))
            t2254_ifr = mk_abs((l2252_tm1, l2253_tm2))
        else
            t2255_lv = ((l2250_get_consts))(nothing)
            l2256_fa = getfield((t2255_lv), 1)
            l2257_geq = getfield((t2255_lv), 2)
            l2258_gabs = getfield((t2255_lv), 3)
            l2268_mk_forall = (t2259_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2259_a
                l2260_v = getfield((t2259_a), 1)
                l2261_t = getfield((t2259_a), 2)
                t2262_tp = mk_abs((l2260_v, l2261_t))
                t2263_tp = type_of(l2260_v)
                t2264_c = (t2263_tp, aty)
                t2265_ar = PCons(t2264_c, NIL)
                t2266_tp = inst(t2265_ar, l2256_fa)
                t2267_ar = (t2266_tp, t2262_tp)
    return mk_comb(t2267_ar)
end
            l2279_mk_geq = (t2269_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2269_a
                l2270_t1 = getfield((t2269_a), 1)
                l2271_t2 = getfield((t2269_a), 2)
                t2272_tp = type_of(l2270_t1)
                t2273_c = (t2272_tp, aty)
                t2274_ar = PCons(t2273_c, NIL)
                t2275_tp = inst(t2274_ar, l2257_geq)
                t2276_ar = (t2275_tp, l2270_t1)
                t2277_tp = mk_comb(t2276_ar)
                t2278_ar = (t2277_tp, l2271_t2)
    return mk_comb(t2278_ar)
end
            l2280_fvs = frees(l2252_tm1)
            t2281_ar = type_of(l2253_tm2)
            t2282_ar = type_of(l2252_tm1)
            l2283_fty = mk_fun_ty(t2282_ar, t2281_ar)
            t2284_ar = mk_var(("f", l2283_fty))
            t2285_ar = frees(l2253_tm2)
            t2286_ar = frees(l2252_tm1)
            t2287_ar = ml_append_list(t2286_ar, t2285_ar)
            l2288_f = variant(t2287_ar, t2284_ar)
            t2289_tp = mk_comb((l2288_f, l2252_tm1))
            t2290_ar = (t2289_tp, l2253_tm2)
            t2291_ar = ((l2279_mk_geq))(t2290_ar)
            t2292_ar = ((t268_g))(l2268_mk_forall)
            t2293_tp = t450_g(t2292_ar, l2280_fvs, t2291_ar)
            t2294_ar = (l2288_f, t2293_tp)
            l2295_bod = mk_abs(t2294_ar)
            t2296_tp = inst(PCons((l2283_fty, aty), NIL), l2258_gabs)
            t2297_ar = (t2296_tp, l2295_bod)
            t2254_ifr = mk_comb(t2297_ar)
        end
    return t2254_ifr
end
end
# source basics.ml:422:83013
function t2298_g(t2299_a)
    Base.Experimental.@force_compile
    @nospecialize t2299_a
    l2300_vs = getfield((t2299_a), 1)
    l2301_bod = getfield((t2299_a), 2)
    t2302_ar = ((t268_g))(t2238_g)
    return t450_g(t2302_ar, l2300_vs, l2301_bod)
end
# source basics.ml:424:83073
const t2303_g = let
    ((t522_g))(t2216_g)
end
# source basics.ml:430:83354
function t2304_g(t2305_a)
    Base.Experimental.@force_compile
    @nospecialize t2305_a
    t2306_tryr = nothing
    try
        t2308_lv = ((t1829_g))(t2305_a)
        l2309_l = getfield((t2308_lv), 1)
        l2310_aargs = getfield((t2308_lv), 2)
        t2311_ar = dest_const(l2309_l)
        t2312_ar = ml_fst(t2311_ar)
        t2313_ifr = nothing
        if (ml_neq(t2312_ar, "LET"))
            t2313_ifr = t266_g(nothing)
        else
            t2314_ar = t325_g(l2310_aargs)
            t2315_lv = ((t2303_g))(t2314_ar)
            l2316_vars = getfield((t2315_lv), 1)
            l2317_lebod = getfield((t2315_lv), 2)
            t2318_ar = t332_g(l2310_aargs)
            l2319_eqs = t842_g(l2316_vars, t2318_ar)
            t2320_lv = dest_comb(l2317_lebod)
            l2321_le = getfield((t2320_lv), 1)
            l2322_bod = getfield((t2320_lv), 2)
            t2323_ar = dest_const(l2321_le)
            t2324_ar = ml_fst(t2323_ar)
            t2325_ifr = nothing
            if (ml_eq(t2324_ar, "LET_END"))
                t2325_ifr = (l2319_eqs, l2322_bod)
            else
                t2325_ifr = t266_g(nothing)
            end
            t2313_ifr = t2325_ifr
        end
        t2306_tryr = t2313_ifr
    catch t2326_exn
        if !(t2326_exn isa MLException); rethrow(); end
        t2307_tryd = false
        if !t2307_tryd
            if ((t2326_exn) isa HolError)
                t2306_tryr = ml_failwith("dest_let: not a let-term")
                t2307_tryd = true
            end
        end
        if !t2307_tryd; rethrow(); end
    end
    return t2306_tryr
end
# source basics.ml:439:83711
const t2327_g = let
    ((t416_g))(t2304_g)
end
# source basics.ml:441:83740
function t2328_g(t2329_a)
    Base.Experimental.@force_compile
    @nospecialize t2329_a
    l2330_assigs = getfield((t2329_a), 1)
    l2331_bod = getfield((t2329_a), 2)
    t2332_lv = t855_g(l2330_assigs)
    l2333_lefts = getfield((t2332_lv), 1)
    l2334_rights = getfield((t2332_lv), 2)
    t2335_tp = type_of(l2331_bod)
    t2336_c = (t2335_tp, aty)
    t2337_tp = PCons(t2336_c, NIL)
    t2338_ar = ("LET_END", t2337_tp)
    t2339_tp = mk_const(t2338_ar)
    t2340_ar = (t2339_tp, l2331_bod)
    l2341_lend = mk_comb(t2340_ar)
    l2342_lbod = t2298_g((l2333_lefts, l2341_lend))
    t2343_ar = type_of(l2342_lbod)
    t2344_lv = t1772_g(t2343_ar)
    l2345_ty1 = getfield((t2344_lv), 1)
    l2346_ty2 = getfield((t2344_lv), 2)
    l2347_ltm = mk_const(("LET", PCons((l2345_ty1, aty), PCons((l2346_ty2, bty), NIL))))
    return t1818_g((l2347_ltm, PCons(l2342_lbod, l2334_rights)))
end
# source basics.ml:453:84282
const t2348_g = let
    t2349_cell = MLRef(nothing)
    t2349_cell[] = (t2350_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2350_a
        t2351_ifr = nothing
        if (bn_eq_slash(t2350_a, t949_g))
            t2351_ifr = mk_type(("1", NIL))
        else
            t2352_ar = bn_quo_num(t2350_a, t950_g)
            t2353_c = ((t2349_cell[]))(t2352_ar)
            t2354_tp = PCons(t2353_c, NIL)
            t2355_ar = bn_mod_num(t2350_a, t950_g)
            t2356_ifr = nothing
            if (bn_eq_slash(t2355_ar, t948_g))
                t2356_ifr = "tybit0"
            else
                t2356_ifr = "tybit1"
            end
            t2357_tp = t2356_ifr
            t2358_ar = (t2357_tp, t2354_tp)
            t2351_ifr = mk_type(t2358_ar)
        end
    return t2351_ifr
end
    (t2359_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2359_a
        t2360_ar = bn_is_integer_num(t2359_a)
        t2361_bl = ml_not(t2360_ar)
        t2362_br = true
        if !(t2361_bl)
            t2362_br = bn_lt_slash(t2359_a, t949_g)
        end
        t2363_ifr = nothing
        if (t2362_br)
            t2363_ifr = ml_failwith("mk_finty")
        else
            t2363_ifr = ((t2349_cell[]))(t2359_a)
        end
    return t2363_ifr
end
end
# source basics.ml:462:84594
function t2364_g(t2365_a)
    Base.Experimental.@force_compile
    @nospecialize t2365_a
    t2366_m = nothing
    t2367_md = false
    if !t2367_md
        if (((t2365_a) isa TypeApplication) && (ml_equal((getfield((t2365_a), :name)), "1")))
            t2366_m = t949_g
            t2367_md = true
        end
    end
    if !t2367_md
        l2368_ty = nothing
        if (((t2365_a) isa TypeApplication) && ((ml_equal((getfield((t2365_a), :name)), "tybit0")) && (((ml_tyarg_list((t2365_a))) isa PCons) && ((getfield((ml_tyarg_list((t2365_a))), :tail)) isa PNil))))
            l2368_ty = getfield((ml_tyarg_list((t2365_a))), :head)
            t2369_ar = t2364_g(l2368_ty)
            t2366_m = bn_mul_slash(t2369_ar, t950_g)
            t2367_md = true
        end
    end
    if !t2367_md
        l2370_ty = nothing
        if (((t2365_a) isa TypeApplication) && ((ml_equal((getfield((t2365_a), :name)), "tybit1")) && (((ml_tyarg_list((t2365_a))) isa PCons) && ((getfield((ml_tyarg_list((t2365_a))), :tail)) isa PNil))))
            l2370_ty = getfield((ml_tyarg_list((t2365_a))), :head)
            t2371_ar = t2364_g(l2370_ty)
            t2372_ar = bn_mul_slash(t2371_ar, t950_g)
            t2366_m = bn_succ_num(t2372_ar)
            t2367_md = true
        end
    end
    if !t2367_md
        t2366_m = ml_failwith("dest_finty")
        t2367_md = true
    end
    if !t2367_md
        throw(Match_failure("_none_", 1, -1))
    end
    return t2366_m
end
# source basics.ml:473:85054
const t2373_g = let
    t2374_cell = MLRef(nothing)
    t2374_cell[] = (t2375_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2375_a
        return (t2376_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2376_a
            return (t2377_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2377_a
                return (t2378_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2378_a
                    t2379_ifr = nothing
                    if (ml_eq(t2378_a, NIL))
                        t2379_ifr = NIL
                    else
                        t2380_tp = t325_g(t2378_a)
                        t2381_ar = ml_string_of_int(t2375_a)
                        t2382_tp = ml_string_concat(t2376_a, t2381_ar)
                        t2383_ar = (t2382_tp, t2380_tp)
                        t2384_ar = mk_var(t2383_ar)
                        l2385_v = variant(t2377_a, t2384_ar)
                        t2386_ar = t332_g(t2378_a)
                        t2387_ar = ml_iadd(t2375_a, 1)
                        t2388_c = (((((t2374_cell[]))(t2387_ar))(t2376_a))(PCons(l2385_v, t2377_a)))(t2386_ar)
                        t2379_ifr = PCons(l2385_v, t2388_c)
                    end
    return t2379_ifr
end
end
end
end
    (t2389_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2389_a
        return (t2390_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2390_a
            return (t2391_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2391_a
                t2392_ar = ((t632_g))(t2391_a)
                t2393_ifr = nothing
                if (ml_eq(t2392_ar, 1))
                    t2394_tp = t325_g(t2391_a)
                    t2395_ar = (t2389_a, t2394_tp)
                    t2396_ar = mk_var(t2395_ar)
                    t2397_c = variant(t2390_a, t2396_ar)
                    t2393_ifr = PCons(t2397_c, NIL)
                else
                    t2393_ifr = (((((t2374_cell[]))(0))(t2389_a))(t2390_a))(t2391_a)
                end
    return t2393_ifr
end
end
end
end
# source basics.ml:488:85613
const t2398_g = let
    t2399_cell = MLRef(nothing)
    t2399_cell[] = (t2400_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2400_a
        return (t2401_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2401_a
            t2402_ifr = nothing
            if (((t2400_a))(t2401_a))
                t2402_ifr = NIL
            else
                t2403_ifr = nothing
                if (is_abs(t2401_a))
                    t2404_ar = t1812_g(t2401_a)
                    t2405_c = (((t2399_cell[]))(t2400_a))(t2404_ar)
                    t2403_ifr = PCons("b", t2405_c)
                else
                    t2406_tryr = nothing
                    try
                        t2408_ar = rand(t2401_a)
                        t2409_c = (((t2399_cell[]))(t2400_a))(t2408_ar)
                        t2406_tryr = PCons("r", t2409_c)
                    catch t2410_exn
                        if !(t2410_exn isa MLException); rethrow(); end
                        t2407_tryd = false
                        if !t2407_tryd
                            if ((t2410_exn) isa HolError)
                                t2411_ar = rator(t2401_a)
                                t2412_c = (((t2399_cell[]))(t2400_a))(t2411_ar)
                                t2406_tryr = PCons("l", t2412_c)
                                t2407_tryd = true
                            end
                        end
                        if !t2407_tryd; rethrow(); end
                    end
                    t2403_ifr = t2406_tryr
                end
                t2402_ifr = t2403_ifr
            end
    return t2402_ifr
end
end
    (t2413_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2413_a
        return (t2414_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2414_a
            t2415_ar = (((t2399_cell[]))(t2413_a))(t2414_a)
    return t924_g(t2415_ar)
end
end
end
# source basics.ml:496:85870
const t2416_g = let
    t2417_cell = MLRef(nothing)
    t2417_cell[] = (t2418_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2418_a
        return (t2419_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2419_a
            t2420_scrut = t2418_a
            t2421_m = nothing
            t2422_md = false
            if !t2422_md
                if ((t2420_scrut) isa PNil)
                    t2421_m = t2419_a
                    t2422_md = true
                end
            end
            if !t2422_md
                l2423_t = nothing
                if (((t2420_scrut) isa PCons) && (ml_equal((getfield((t2420_scrut), :head)), "l")))
                    l2423_t = getfield((t2420_scrut), :tail)
                    t2424_ar = rator(t2419_a)
                    t2421_m = (((t2417_cell[]))(l2423_t))(t2424_ar)
                    t2422_md = true
                end
            end
            if !t2422_md
                l2425_t = nothing
                if (((t2420_scrut) isa PCons) && (ml_equal((getfield((t2420_scrut), :head)), "r")))
                    l2425_t = getfield((t2420_scrut), :tail)
                    t2426_ar = rand(t2419_a)
                    t2421_m = (((t2417_cell[]))(l2425_t))(t2426_ar)
                    t2422_md = true
                end
            end
            if !t2422_md
                l2427_t = nothing
                if ((t2420_scrut) isa PCons)
                    l2427_t = getfield((t2420_scrut), :tail)
                    t2428_ar = t1812_g(t2419_a)
                    t2421_m = (((t2417_cell[]))(l2427_t))(t2428_ar)
                    t2422_md = true
                end
            end
            if !t2422_md
                throw(Match_failure("basics.ml", 498, 4))
            end
    return t2421_m
end
end
    (t2429_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2429_a
        return (t2430_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2430_a
            t2431_ar = t926_g(t2429_a)
    return (((t2417_cell[]))(t2431_ar))(t2430_a)
end
end
end
# source basics.ml:509:86356
const t2432_g = let
    t2433_cell = MLRef(nothing)
    t2433_cell[] = (t2434_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2434_a
        return (t2435_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2435_a
            t2436_scrut = t2435_a
            t2437_m = nothing
            t2438_md = false
            if !t2438_md
                l2439_l = nothing
                l2440_r = nothing
                l2439_l = nothing
                l2440_r = nothing
                l2439_l = nothing
                l2440_r = nothing
                l2439_l = nothing
                l2440_r = nothing
                if (((t2436_scrut) isa Application) && (((getfield((t2436_scrut), :fn)) isa Application) && (((getfield((getfield((t2436_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t2436_scrut), :fn)), :fn)), :name)), "/\\")))))
                    l2439_l = getfield((getfield((t2436_scrut), :fn)), :arg)
                    l2440_r = getfield((t2436_scrut), :arg)
                    t2441_ar = (((t2433_cell[]))(t2434_a))(l2439_l)
                    t2437_m = (((t2433_cell[]))(t2441_ar))(l2440_r)
                    t2438_md = true
                elseif (((t2436_scrut) isa Application) && (((getfield((t2436_scrut), :fn)) isa Application) && (((getfield((getfield((t2436_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t2436_scrut), :fn)), :fn)), :name)), "\\/")))))
                    l2439_l = getfield((getfield((t2436_scrut), :fn)), :arg)
                    l2440_r = getfield((t2436_scrut), :arg)
                    t2442_ar = (((t2433_cell[]))(t2434_a))(l2439_l)
                    t2437_m = (((t2433_cell[]))(t2442_ar))(l2440_r)
                    t2438_md = true
                elseif (((t2436_scrut) isa Application) && (((getfield((t2436_scrut), :fn)) isa Application) && (((getfield((getfield((t2436_scrut), :fn)), :fn)) isa Constant) && (ml_equal((getfield((getfield((getfield((t2436_scrut), :fn)), :fn)), :name)), "==>")))))
                    l2439_l = getfield((getfield((t2436_scrut), :fn)), :arg)
                    l2440_r = getfield((t2436_scrut), :arg)
                    t2443_ar = (((t2433_cell[]))(t2434_a))(l2439_l)
                    t2437_m = (((t2433_cell[]))(t2443_ar))(l2440_r)
                    t2438_md = true
                elseif (((t2436_scrut) isa Application) && (((getfield((t2436_scrut), :fn)) isa Application) && (((getfield((getfield((t2436_scrut), :fn)), :fn)) isa Constant) && ((ml_equal((getfield((getfield((getfield((t2436_scrut), :fn)), :fn)), :name)), "=")) && (((getfield((getfield((getfield((t2436_scrut), :fn)), :fn)), :ty)) isa TypeApplication) && ((ml_equal((getfield((getfield((getfield((getfield((t2436_scrut), :fn)), :fn)), :ty)), :name)), "fun")) && (((ml_tyarg_list((getfield((getfield((getfield((t2436_scrut), :fn)), :fn)), :ty)))) isa PCons) && ((((getfield((ml_tyarg_list((getfield((getfield((getfield((t2436_scrut), :fn)), :fn)), :ty)))), :head)) isa TypeApplication) && ((ml_equal((getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((t2436_scrut), :fn)), :fn)), :ty)))), :head)), :name)), "bool")) && ((ml_tyarg_list((getfield((ml_tyarg_list((getfield((getfield((getfield((t2436_scrut), :fn)), :fn)), :ty)))), :head)))) isa PNil))) && (((getfield((ml_tyarg_list((getfield((getfield((getfield((t2436_scrut), :fn)), :fn)), :ty)))), :tail)) isa PCons) && ((getfield((getfield((ml_tyarg_list((getfield((getfield((getfield((t2436_scrut), :fn)), :fn)), :ty)))), :tail)), :tail)) isa PNil))))))))))
                    l2439_l = getfield((getfield((t2436_scrut), :fn)), :arg)
                    l2440_r = getfield((t2436_scrut), :arg)
                    t2444_ar = (((t2433_cell[]))(t2434_a))(l2439_l)
                    t2437_m = (((t2433_cell[]))(t2444_ar))(l2440_r)
                    t2438_md = true
                end
            end
            if !t2438_md
                l2445_l = nothing
                if (((t2436_scrut) isa Application) && (((getfield((t2436_scrut), :fn)) isa Constant) && (ml_equal((getfield((getfield((t2436_scrut), :fn)), :name)), "~"))))
                    l2445_l = getfield((t2436_scrut), :arg)
                    t2437_m = (((t2433_cell[]))(t2434_a))(l2445_l)
                    t2438_md = true
                end
            end
            if !t2438_md
                t2437_m = ((((t1541_g))(t2435_a))(nothing))(t2434_a)
                t2438_md = true
            end
            if !t2438_md
                throw(Match_failure("basics.ml", 511, 4))
            end
    return t2437_m
end
end
    (t2446_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2446_a
        t2447_ar = type_of(t2446_a)
        t2448_ifr = nothing
        if (ml_neq(t2447_ar, bool_ty))
            t2448_ifr = ml_failwith("atoms: not Boolean")
        else
            t2449_ar = (((t2433_cell[]))(t1152_g))(t2446_a)
            t2448_ifr = ((((t1186_g))((t2450_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2450_a
                return (t2451_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2451_a
                    return (t2452_a) -> begin
    Base.Experimental.@force_compile
    @nospecialize t2452_a
    return PCons(t2451_a, t2450_a)
end
end
end))(NIL))(t2449_ar)
        end
    return t2448_ifr
end
end
# source basics.ml:522:86857
