// =====================================================================
//  MILWAUKEE ROAD - LOST NATION, IA DEPOT
//  Rib Side Works, second batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company photograph.  Built: unknown (before 1920).
//  Plan: none found; shape from the photograph.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: all sizes worked out from the photograph (a door taken as 3 ft 2 in); room use, town side and far end guessed; room lengths, town side, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
// row of cresting along the ridge, from the photograph
module cresting() if (DEPOT_ROOF) paint("trim") { z = 13.9 + 0.52 * 12 + 0.5; fbox(12, 11.92, z, 52, 0.16, 0.35); for (x = [12 : 1.5 : 64]) fbox(x - 0.12, 11.92, z, 0.24, 0.16, 0.9); }
cresting();
// the office bay, stopped under the eave and drawn with its sash bars
BAY_TOP = 11.53;
module bay(B, x, side, w, d, plate, sid) {
    yb = side == 1 ? B[2] + B[3] : B[2];  s = side == 1 ? 1 : -1;  f = w - 1.4 * d;  gh = min(5.5, BAY_TOP - 0.8 - FLOOR - 2.8);
    pts = [[-w / 2, 0], [w / 2, 0], [f / 2, s * d], [-f / 2, s * d]];
    wall_paint(sid) translate([ft(x), ft(yb), ft(0.5)]) linear_extrude(ft(BAY_TOP - 0.5)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
    for (z = [FLOOR + 2.8]) translate([ft(x), ft(yb + s * d), 0]) rotate([90, 0, side == 1 ? 180 : 0]) translate([-ft(f / 2 - 0.4), ft(z), 0]) {
        paint("glass") cube([ft(f - 0.8), ft(gh), ft(0.08)]);
        paint("sash") { for (q = [0, (f - 0.8) / 2 - 0.1, f - 1]) translate([ft(q), 0, 0]) cube([ft(0.2), ft(gh), ft(0.2)]);
                        for (q = [-0.25, gh / 2, gh]) translate([0, ft(q), 0]) cube([ft(f - 0.8), ft(0.25), ft(0.2)]); } }
}
depot(blocks = [[0, 76, 0, 24, 13.9, 0.52, 0, 3.6, 0]],
      pavs   = [],
      wins   = [[42.6, 1, 2.8, 6.2, 3.8], [33, 1, 1.6, 2, 8], [7.2, 1, 2.8, 6.2, 3.8], [8, 3, 5, 2, 8], [42.6, 0, 2.8, 6.2, 3.8], [33, 0, 2.8, 6.2, 3.8], [22.5, 0, 2.8, 6.2, 3.8], [7.2, 0, 2.8, 6.2, 3.8], [8, 2, 2.8, 6.2, 3.8], [16, 2, 2.8, 6.2, 3.8]],
      doors  = [[36.4, 1, 3.2, 7.5, 0], [15.2, 1, 3.2, 7.5, 0], [61.7, 1, 6.2, 9, 2], [61.7, 0, 6.2, 9, 2]],
      bays   = [[25.2, 1, 10.5, 2.5]],
      chims  = [[30, 12, 23.64], [17, 12, 23.64]],
      plat   = [-8, 92, 12, 0.4],
      rooms  = [[0, 17, 0], [17, 11, 1], [28, 10, 0], [38, 7, 2], [45, 31, 3]]);
