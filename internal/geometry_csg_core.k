namespace geometry_csg_core;

import std;

inline fn box_vol(x0: i64, y0: i64, z0: i64, x1: i64, y1: i64, z1: i64) -> i64 {
    if x1 <= x0 || y1 <= y0 || z1 <= z0 { return 0; }
    return (x1 - x0) * (y1 - y0) * (z1 - z0);
}

inline fn overlap_len(a0: i64, a1: i64, b0: i64, b1: i64) -> i64 {
    let lo = if a0 > b0 { a0 } else { b0 };
    let hi = if a1 < b1 { a1 } else { b1 };
    return if hi > lo { hi - lo } else { 0 };
}
