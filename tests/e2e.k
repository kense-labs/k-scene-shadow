import std;
import scene_shadow from "..";

fn main() {
    var q = scene_shadow::ShadowQuery { map_res: 1024, frag_depth: 505, shadow_depth: 500, bias: 10 };
    let r = scene_shadow::render_depth(q);
    assert(r.ok && r.lit && r.delta == 5);

    var bad = scene_shadow::ShadowQuery { map_res: 300, frag_depth: 500, shadow_depth: 500, bias: 5 };
    let e = scene_shadow::render_depth(bad);
    assert(!e.ok && e.rc == 1);
    assert(scene_shadow::shadow_diagnostic(e.rc) == "invalid_shadow_map_resolution");
    print("E2E OK");
}
