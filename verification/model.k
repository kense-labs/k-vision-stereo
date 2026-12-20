import std;
import math;
import vision_stereo from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ns = [0, 2, 4, 16];
    for ni in 0..4 {
        let n = ns[ni];
        for f_ok in 0..2 {
            var d: f64[>..] = [];
            for i in 0..n { d.push(if i % 2 == 0 { 2.0 } else { 0.0 }); }
            let f = if f_ok == 1 { 50.0 } else { 0.0 };
            let res = vision_stereo::depth_map(d[..], f, 0.4, 0.5);
            let expected = n >= 1 && n <= 16 && f_ok == 1;
            let post = if expected {
                res.rc == 0 && (res.valid_count + res.invalid_count) == n && abs(res.depths[0] - 10.0) < 1.0e-12
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
