namespace core;

import std;

fn triangulate(focal: f64, baseline: f64, disp: f64) -> f64 {
    return (focal * baseline) / disp;
}
