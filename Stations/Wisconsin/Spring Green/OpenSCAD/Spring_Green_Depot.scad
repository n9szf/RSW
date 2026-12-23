// =====================================================================
//  MILWAUKEE ROAD - SPRING GREEN, WI DEPOT
//  Rib Side Works, batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: 1892 (drawing 5274, J. T. W. Jennings).
//  Plan: see Sources; followed for size, rooms and roof.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: wall and ridge heights, window spacing, colours. drawn with plain sash (diamond panes on the sheet), without the ridge finials; the freight room door is a guess because the track elevation shows none.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
// the office bay stops under the eave (the shared builder's bay runs up through a sloping eave)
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
depot(blocks = [[0, 85, 0, 24, 15.37, 0.569, 3, 6.8, 0]],
      pavs   = [],
      wins   = [[67, 1, 9, 2.2, 6.8], [67, 0, 9, 2.2, 6.8], [36, 1, 7, 5.5, 3.6], [15.5, 1, 7, 5.5, 3.6], [36, 0, 7, 5.5, 3.6], [15, 0, 7, 5.5, 3.6], [45.5, 0, 3, 5.5, 3.6]],
      doors  = [[78, 1, 7, 8, 2], [78, 0, 7, 8, 2], [25.5, 1, 5, 8, 1], [25.5, 0, 5, 8, 1], [4.8, 1, 5, 8, 1]],
      bays   = [[45.5, 1, 10, 3]],
      chims  = [[40, 12, 27.41]],
      plat   = [-10, 105, 14, 0.4],
      rooms  = [[-0, 9.6, 2], [9.6, 30.4, 0], [40, 11, 1], [51, 34, 3]]);
