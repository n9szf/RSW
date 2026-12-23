// =====================================================================
//  MILWAUKEE ROAD - LYTTON, IA DEPOT
//  Rib Side Works, second batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: 1900 (plan dated January 1900, "as built").
//  Plan: see Sources; followed for size, rooms and roof.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: wall and ridge heights, window spacing, colours. heights scaled from the sheet; upstairs rooms not drawn; the pointed ornament in the gable and the cresting left off; town side and end windows are guesses.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
// the office bay, stopped under the eave and drawn with its sash bars
BAY_TOP = 20.1;
module bay(B, x, side, w, d, plate, sid) {
    yb = side == 1 ? B[2] + B[3] : B[2];  s = side == 1 ? 1 : -1;  f = w - 1.4 * d;  gh = min(5.5, BAY_TOP - 0.8 - FLOOR - 2.8);
    pts = [[-w / 2, 0], [w / 2, 0], [f / 2, s * d], [-f / 2, s * d]];
    wall_paint(sid) translate([ft(x), ft(yb), ft(0.5)]) linear_extrude(ft(BAY_TOP - 0.5)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
    for (z = [FLOOR + 2.8, 14]) translate([ft(x), ft(yb + s * d), 0]) rotate([90, 0, side == 1 ? 180 : 0]) translate([-ft(f / 2 - 0.4), ft(z), 0]) {
        paint("glass") cube([ft(f - 0.8), ft(gh), ft(0.08)]);
        paint("sash") { for (q = [0, (f - 0.8) / 2 - 0.1, f - 1]) translate([ft(q), 0, 0]) cube([ft(0.2), ft(gh), ft(0.2)]);
                        for (q = [-0.25, gh / 2, gh]) translate([0, ft(q), 0]) cube([ft(f - 0.8), ft(0.25), ft(0.2)]); } }
}
depot(blocks = [[0, 29.2, 0, 24, 22.42, 0.7, 1, 2.6, 0], [-0, 11.4, 12, 12, 21.8, 1.2, 2, 1.2, 4], [-30.8, 30.8, 0, 24, 13, 0.65, 0, 3.6, 0]],
      pavs   = [],
      wins   = [[23, 1, 3, 6.3, 3.4], [23, 0, 3, 6.3, 3.4], [7.2, 0, 3, 6.3, 3.4], [23.2, 1, 3, 5.2, 14.2], [14.7, 1, 3, 5.2, 14.2], [23.2, 0, 3, 5.2, 14.2], [14.7, 0, 3, 5.2, 14.2], [6.2, 0, 3, 5.2, 14.2], [7, 3, 3, 6.3, 3.4], [7, 3, 3, 5.2, 14.2], [17, 3, 3, 6.3, 3.4], [17, 3, 3, 5.2, 14.2]],
      doors  = [[14.7, 1, 3, 7.3, 0], [18.2, 0, 3, 7.3, 0], [-15.8, 1, 6, 7.6, 2, 2], [-15.8, 0, 6, 7.6, 2, 2]],
      bays   = [[5.7, 1, 10, 3]],
      chims  = [[11.2, 12, 34.32]],
      plat   = [-36.8, 72, 12, 0.6],
      rooms  = [[0, 11.2, 1], [11.2, 18, 0]]);
