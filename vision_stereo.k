namespace vision_stereo;

import std;
import .internal.vision_stereo_core;

struct DepthResult {
    ok:            bool    = false,
    rc:            i64     = 0,
    valid_count:   i64     = 0,
    invalid_count: i64     = 0,
    depths:        f64[16] = [0.0; 16],
}

inline fn stereo_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid stereo parameters (focal, baseline, min_disp) or disparity length";
}

inline fn depth_map(disparities: const f64[:], focal: f64, baseline: f64, min_disp: f64) -> DepthResult {
    let n = disparities.len;
    if focal <= 0.0 || baseline <= 0.0 || min_disp <= 0.0 || n < 1 || n > 16 {
        return DepthResult { ok: false, rc: 1, .. };
    }
    var out = DepthResult { ok: true, rc: 0, .. };
    for i in 0..n {
        if disparities[i] >= min_disp {
            out.depths[i] = vision_stereo_core::triangulate(focal, baseline, disparities[i]);
            out.valid_count += 1;
        } else {
            out.depths[i] = 0.0;
            out.invalid_count += 1;
        }
    }
    return out;
}
