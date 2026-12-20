import std;
import math;
import vision_stereo from "..";

fn main() {
    let d = [0.0, 2.0, 4.0];
    let r = vision_stereo::depth_map(d[..], 100.0, 0.2, 0.5);
    assert(r.ok && r.valid_count == 2 && r.invalid_count == 1 && abs(r.depths[1] - 10.0) < 1.0e-12 && abs(r.depths[2] - 5.0) < 1.0e-12);

    let bad = vision_stereo::depth_map(d[..], 0.0, 0.2, 0.5);
    assert(!bad.ok && bad.rc == 1);
    assert(vision_stereo::stereo_diagnostic(bad.rc) == "invalid stereo parameters (focal, baseline, min_disp) or disparity length");
    print("E2E OK");
}
