namespace vision_stereo_core;

import std;

inline fn triangulate(focal: f64, baseline: f64, disp: f64) -> f64 {
    return (focal * baseline) / disp;
}
