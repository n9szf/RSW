// =====================================================================
//  MILWAUKEE ROAD - ALDEN, MN DEPOT
//  Rib Side Works, second batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: 1888-89 (plan dated June 1888, J. T. W. Jennings).
//  Plan: see Sources; followed for size, rooms and roof.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: wall and ridge heights, window spacing, colours. heights scaled from the drawing; the lattice in the gables, the ridge cresting and the lower band of upright boards left off; the freight door on the track side is a guess.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
// the office bay, stopped under the eave and drawn with its sash bars
BAY_TOP = 11.38;
module bay(B, x, side, w, d, plate, sid) {
    yb = side == 1 ? B[2] + B[3] : B[2];  s = side == 1 ? 1 : -1;  f = w - 1.4 * d;  gh = min(5.5, BAY_TOP - 0.8 - FLOOR - 2.8);
    pts = [[-w / 2, 0], [w / 2, 0], [f / 2, s * d], [-f / 2, s * d]];
    wall_paint(sid) translate([ft(x), ft(yb), ft(0.5)]) linear_extrude(ft(BAY_TOP - 0.5)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
    for (z = [FLOOR + 2.8]) translate([ft(x), ft(yb + s * d), 0]) rotate([90, 0, side == 1 ? 180 : 0]) translate([-ft(f / 2 - 0.4), ft(z), 0]) {
        paint("glass") cube([ft(f - 0.8), ft(gh), ft(0.08)]);
        paint("sash") { for (q = [0, (f - 0.8) / 2 - 0.1, f - 1]) translate([ft(q), 0, 0]) cube([ft(0.2), ft(gh), ft(0.2)]);
                        for (q = [-0.25, gh / 2, gh]) translate([0, ft(q), 0]) cube([ft(f - 0.8), ft(0.25), ft(0.2)]); } }
}
depot(blocks = [[0, 60, 0, 24, 16.2, 0.6, 0, 7.2, 0], [29.3, 12, 0, 24, 23.1, 1.25, 2, 1.2, 4]],
      pavs   = [],
      wins   = [[53, 1, 3, 6.1, 4.4], [53.2, 0, 3, 6.1, 4.4], [35.5, 0, 6, 6.1, 4.4], [8, 3, 3, 6.1, 4.4], [16, 3, 3, 6.1, 4.4], [35.3, 1, 5.5, 2, 18.4, 1], [35.3, 0, 5.5, 2, 18.4, 1]],
      doors  = [[45.7, 1, 3, 7.3, 0], [45.6, 0, 3, 7.3, 0], [25, 1, 4.5, 7.5, 1], [4, 0, 7, 8, 2], [10, 1, 7, 8, 2]],
      bays   = [[35.3, 1, 12, 3]],
      chims  = [[42.6, 12, 26.9]],
      plat   = [-9, 78, 14, 0.5],
      rooms  = [[0, 20, 3], [20, 9.3, 2], [29.3, 12.7, 1], [42, 18, 0]]);
