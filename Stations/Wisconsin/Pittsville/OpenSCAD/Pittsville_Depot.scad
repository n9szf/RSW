// =====================================================================
//  MILWAUKEE ROAD - PITTSVILLE, WI DEPOT
//  Rib Side Works, second batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: guessed.  Built: unknown (railroad arrived 1883).
//  Plan: none found for this town; stand-in: the company standard Class B 24 x 48 ft plan of 1891 (album sheet 126).
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: that the depot followed this standard plan at all, so its size, every opening, the rooms and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
GABLE_OUT = 2.3;   // the roof runs this far past the end walls (drawing)
// the office bay, stopped under the eave and drawn with its sash bars
BAY_TOP = 12;
module bay(B, x, side, w, d, plate, sid) {
    yb = side == 1 ? B[2] + B[3] : B[2];  s = side == 1 ? 1 : -1;  f = w - 1.4 * d;  gh = min(5.5, BAY_TOP - 0.8 - FLOOR - 2.8);
    pts = [[-w / 2, 0], [w / 2, 0], [f / 2, s * d], [-f / 2, s * d]];
    wall_paint(sid) translate([ft(x), ft(yb), ft(0.5)]) linear_extrude(ft(BAY_TOP - 0.5)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
    for (z = [FLOOR + 2.8]) translate([ft(x), ft(yb + s * d), 0]) rotate([90, 0, side == 1 ? 180 : 0]) translate([-ft(f / 2 - 0.4), ft(z), 0]) {
        paint("glass") cube([ft(f - 0.8), ft(gh), ft(0.08)]);
        paint("sash") { for (q = [0, (f - 0.8) / 2 - 0.1, f - 1]) translate([ft(q), 0, 0]) cube([ft(0.2), ft(gh), ft(0.2)]);
                        for (q = [-0.25, gh / 2, gh]) translate([0, ft(q), 0]) cube([ft(f - 0.8), ft(0.25), ft(0.2)]); } }
}
depot(blocks = [[0, 48, 0, 24, 14.3, 0.5, 1, 3.6, 0]],
      pavs   = [],
      wins   = [[44, 1, 2.8, 6.5, 3.1], [44, 0, 2.8, 6.5, 3.1], [28.5, 0, 2.8, 6.5, 3.1], [8, 3, 2.8, 6.5, 3.1], [16, 3, 2.8, 6.5, 3.1]],
      doors  = [[37, 1, 3.5, 8, 0], [13, 1, 7, 8, 2], [13, 0, 7, 8, 2]],
      bays   = [[28.5, 1, 8, 2.5]],
      chims  = [[33, 12, 23.8]],
      plat   = [-8, 62, 12, 0.6],
      rooms  = [[0, 24, 3], [24, 9, 1], [33, 15, 0]]);
