namespace scene_shadow_core;

import std;

inline fn valid_shadow_res(res: i64) -> bool {
    return res == 256 || res == 512 || res == 1024 || res == 2048 || res == 4096;
}
