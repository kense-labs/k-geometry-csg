import std;
import geometry_csg from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ops:    const i64[4] = [1, 2, 3, 4];
    let shifts: const i64[4] = [0, 1, 2, 3];
    for oi in 0..4 {
        for si in 0..4 {
            var a = geometry_csg::Box3 { x0: 0, y0: 0, z0: 0, x1: 2, y1: 2, z1: 2 };
            var b = geometry_csg::Box3 { x0: shifts[si], y0: 0, z0: 0, x1: shifts[si] + 2, y1: 2, z1: 2 };
            let exp = ops[oi] >= 1 && ops[oi] <= 3;
            let r = geometry_csg::combine_solids(a, b, ops[oi]);
            let ov = if shifts[si] < 2 { (2 - shifts[si]) * 4 } else { 0 };
            let wv = if ops[oi] == 1 { 16 - ov } else if ops[oi] == 2 { ov } else { 8 - ov };
            let post = if exp { r.rc == 0 && r.volume == wv } else { r.rc == 2 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
