namespace scene_shadow;

import std;
import .internal.scene_shadow_core;

struct ShadowQuery {
    map_res:      i64 = 1024,
    frag_depth:   i64 = 505,
    shadow_depth: i64 = 500,
    bias:         i64 = 10,
}

struct ShadowResult {
    ok:    bool = false,
    rc:    i64  = 0,
    lit:   bool = false,
    delta: i64  = 0,
}

inline fn shadow_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_shadow_map_resolution"; }
    if rc == 2 { return "depth_or_bias_out_of_range"; }
    return "unknown_error";
}

inline fn render_depth(req: ShadowQuery&) -> ShadowResult {
    if !scene_shadow_core::valid_shadow_res(req.map_res) {
        return ShadowResult { ok: false, rc: 1, .. };
    }
    if req.frag_depth < 0 || req.frag_depth > 1000 || req.shadow_depth < 0 || req.shadow_depth > 1000 || req.bias < 0 || req.bias > 100 {
        return ShadowResult { ok: false, rc: 2, .. };
    }
    let lit = (req.frag_depth - req.bias) <= req.shadow_depth;
    return ShadowResult { ok: true, rc: 0, lit: lit, delta: req.frag_depth - req.shadow_depth };
}
