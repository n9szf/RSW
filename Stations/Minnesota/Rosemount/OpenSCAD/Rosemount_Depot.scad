// =====================================================================
//  MILWAUKEE ROAD - ROSEMOUNT, MN DEPOT
//  Rib Side Works, second batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: 1894 (plan dated July 1894).
//  Plan: see Sources; followed for size, rooms and roof.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: wall and ridge heights, window spacing, colours. overall length read from a faded figure (about 90 ft, the same as Farmington); second freight door, town side and heights estimated; brackets simplified.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
// the office bay, stopped under the eave and drawn with its sash bars
BAY_TOP = 11;
module bay(B, x, side, w, d, plate, sid) {
    yb = side == 1 ? B[2] + B[3] : B[2];  s = side == 1 ? 1 : -1;  f = w - 1.4 * d;  gh = min(5.5, BAY_TOP - 0.8 - FLOOR - 2.8);
    pts = [[-w / 2, 0], [w / 2, 0], [f / 2, s * d], [-f / 2, s * d]];
    wall_paint(sid) translate([ft(x), ft(yb), ft(0.5)]) linear_extrude(ft(BAY_TOP - 0.5)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
    for (z = [FLOOR + 2.8]) translate([ft(x), ft(yb + s * d), 0]) rotate([90, 0, side == 1 ? 180 : 0]) translate([-ft(f / 2 - 0.4), ft(z), 0]) {
        paint("glass") cube([ft(f - 0.8), ft(gh), ft(0.08)]);
        paint("sash") { for (q = [0, (f - 0.8) / 2 - 0.1, f - 1]) translate([ft(q), 0, 0]) cube([ft(0.2), ft(gh), ft(0.2)]);
                        for (q = [-0.25, gh / 2, gh]) translate([0, ft(q), 0]) cube([ft(f - 0.8), ft(0.25), ft(0.2)]); } }
}
depot(blocks = [[0, 90, 0, 24, 15.81, 0.56, 3, 7.7, 0]],
      pavs   = [],
      wins   = [[85.6, 1, 3.2, 6.3, 3.6], [50.8, 1, 3.2, 6.3, 3.6], [85.6, 0, 3.2, 6.3, 3.6], [9, 3, 3.2, 6.3, 3.6], [15, 3, 3.2, 6.3, 3.6], [54, 0, 3.2, 6.3, 3.6]],
      doors  = [[79.3, 1, 3, 7.4, 0], [73.4, 1, 3, 7.4, 0], [57.7, 1, 3, 7.4, 0], [39.5, 1, 6, 8, 2], [18, 1, 6, 8, 2], [39.5, 0, 6, 8, 2], [18, 0, 6, 8, 2]],
      bays   = [[65.5, 1, 8.5, 2.5]],
      chims  = [[76.2, 12, 30.73], [47, 12, 30.73]],
      plat   = [-8, 106, 14, 0.4],
      rooms  = [[0, 47, 3], [47, 15, 4], [62, 14, 1], [76, 14, 0]]);
