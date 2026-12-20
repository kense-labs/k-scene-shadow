import std;
import scene_shadow from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ress: i64[2] = [300, 1024];
    let fds:  i64[3] = [490, 505, 520];
    for ri in 0..2 {
        for fi in 0..3 {
            for b_ok in 0..2 {
                let mr = ress[ri];
                let fd = fds[fi];
                let bs: i64 = if b_ok == 1 { 10 } else { -1 };
                var q = scene_shadow::ShadowQuery { map_res: mr, frag_depth: fd, shadow_depth: 500, bias: bs };
                let res = scene_shadow::render_depth(q);
                let exp = (mr == 1024) && (b_ok == 1);
                let exp_lit = (fd - 10) <= 500;
                let post = if exp {
                    res.rc == 0 && res.lit == exp_lit
                } else {
                    res.rc > 0 && !res.lit
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
