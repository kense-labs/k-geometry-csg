namespace geometry_csg;

import std;
import .internal.core;

struct Box3 {
    x0: i64 = 0, y0: i64 = 0, z0: i64 = 0,
    x1: i64 = 0, y1: i64 = 0, z1: i64 = 0,
}

struct CsgResult {
    ok:     bool = false,
    rc:     i64  = 0,
    volume: i64  = 0,
}

fn csg_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "degenerate_solid_box"; }
    return "unknown_csg_boolean_op";
}

fn combine_solids(a: Box3&, b: Box3&, op: i64) -> CsgResult {
    let va = core::box_vol(a.x0, a.y0, a.z0, a.x1, a.y1, a.z1);
    let vb = core::box_vol(b.x0, b.y0, b.z0, b.x1, b.y1, b.z1);
    if va <= 0 || vb <= 0 {
        return CsgResult { ok: false, rc: 1, .. };
    }
    let ix = core::overlap_len(a.x0, a.x1, b.x0, b.x1);
    let iy = core::overlap_len(a.y0, a.y1, b.y0, b.y1);
    let iz = core::overlap_len(a.z0, a.z1, b.z0, b.z1);
    let vi = ix * iy * iz;
    if op == 1 { return CsgResult { ok: true, rc: 0, volume: va + vb - vi }; }
    if op == 2 { return CsgResult { ok: true, rc: 0, volume: vi }; }
    if op == 3 { return CsgResult { ok: true, rc: 0, volume: va - vi }; }
    return CsgResult { ok: false, rc: 2, .. };
}
