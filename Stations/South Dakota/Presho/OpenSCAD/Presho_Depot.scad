// =====================================================================
//  MILWAUKEE ROAD - PRESHO, SD DEPOT
//  Rib Side Works, second batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: date and basics documented, sizes guessed.  Built: about 1905 (line reached Presho that year).
//  Plan: none found for this town; stand-in: the company standard 24 x 60 ft plan of January 1902 (album sheet 31).
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: that the depot followed this standard plan at all, so its size, every opening, the rooms and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
GABLE_OUT = 5.2;   // the roof runs this far past the end walls (drawing)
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
depot(blocks = [[0, 60, 0, 24, 15.5, 0.5, 1, 6, 0]],
      pavs   = [],
      wins   = [[52.5, 1, 2.8, 6.4, 4.4], [29.4, 1, 2.8, 6.4, 4.4], [23.8, 1, 2.8, 6.4, 4.4], [49.6, 0, 2.8, 6.4, 4.4], [34, 0, 2.8, 6.4, 4.4], [25.7, 0, 2.8, 6.4, 4.4], [12, 2, 5, 1.7, 9.4], [12, 3, 2.8, 6.4, 4.4]],
      doors  = [[47.4, 1, 3, 7.3, 0], [20, 0, 3, 7.3, 0], [13.1, 1, 6, 7.6, 2], [13.1, 0, 6, 7.6, 2]],
      bays   = [[36.4, 1, 9, 3]],
      chims  = [[39.1, 12, 25]],
      plat   = [-6, 72, 12, 0.6],
      rooms  = [[0, 16.5, 3], [16.5, 13, 5], [29.5, 10.5, 1], [40, 20, 0]]);
