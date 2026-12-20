import std;
import geometry_csg from "..";

fn main() {
    var a = geometry_csg::Box3 { x0: 0, y0: 0, z0: 0, x1: 2, y1: 2, z1: 2 };
    var b = geometry_csg::Box3 { x0: 1, y0: 0, z0: 0, x1: 3, y1: 2, z1: 2 };
    let u = geometry_csg::combine_solids(a, b, 1);
    assert(u.ok && u.volume == 12);
    let inter = geometry_csg::combine_solids(a, b, 2);
    assert(inter.ok && inter.volume == 4);
    let diff = geometry_csg::combine_solids(a, b, 3);
    assert(diff.ok && diff.volume == 4);

    let bad = geometry_csg::combine_solids(a, b, 9);
    assert(!bad.ok && bad.rc == 2);
    assert(geometry_csg::csg_diagnostic(bad.rc) == "unknown_csg_boolean_op");

    var deg = geometry_csg::Box3 { x0: 0, y0: 0, z0: 0, x1: 0, y1: 2, z1: 2 };
    let b1 = geometry_csg::combine_solids(deg, b, 1);
    assert(!b1.ok && b1.rc == 1);
    assert(geometry_csg::csg_diagnostic(0) == "ok");
    assert(geometry_csg::csg_diagnostic(1) == "degenerate_solid_box");
    print("E2E OK");
}
