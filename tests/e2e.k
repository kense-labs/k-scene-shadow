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
    assert(scene_shadow::shadow_diagnostic(0) == "ok");
    assert(scene_shadow::shadow_diagnostic(1) == "invalid_shadow_map_resolution");
    assert(scene_shadow::shadow_diagnostic(2) == "depth_or_bias_out_of_range");
    assert(scene_shadow::shadow_diagnostic(99) == "unknown_error");
    var cov_s_1 = scene_shadow::ShadowQuery { map_res: 1024, frag_depth: -1, shadow_depth: 500, bias: 10 };
    let cov_r_1 = scene_shadow::render_depth(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    print("E2E OK");
}
