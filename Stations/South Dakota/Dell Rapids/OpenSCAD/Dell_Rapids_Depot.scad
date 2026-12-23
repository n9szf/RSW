// =====================================================================
//  MILWAUKEE ROAD - DELL RAPIDS, SD DEPOT
//  Rib Side Works, batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: unknown (album sheet, drawing B-360; no date on the index).
//  Plan: see Sources; followed for size, rooms and roof.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: wall and ridge heights, window spacing, colours. the sheet raises the middle of the roof above the ends; drawn here as one hipped roof.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
// the office bay stops under the eave (the shared builder's bay runs up through a sloping eave)
BAY_TOP = 11.76;
module bay(B, x, side, w, d, plate, sid) {
    yb = side == 1 ? B[2] + B[3] : B[2];  s = side == 1 ? 1 : -1;  f = w - 1.4 * d;  gh = min(5.5, BAY_TOP - 0.8 - FLOOR - 2.8);
    pts = [[-w / 2, 0], [w / 2, 0], [f / 2, s * d], [-f / 2, s * d]];
    wall_paint(sid) translate([ft(x), ft(yb), ft(0.5)]) linear_extrude(ft(BAY_TOP - 0.5)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
    for (z = [FLOOR + 2.8]) translate([ft(x), ft(yb + s * d), 0]) rotate([90, 0, side == 1 ? 180 : 0]) translate([-ft(f / 2 - 0.4), ft(z), 0]) {
        paint("glass") cube([ft(f - 0.8), ft(gh), ft(0.08)]);
        paint("sash") { for (q = [0, (f - 0.8) / 2 - 0.1, f - 1]) translate([ft(q), 0, 0]) cube([ft(0.2), ft(gh), ft(0.2)]);
                        for (q = [-0.25, gh / 2, gh]) translate([0, ft(q), 0]) cube([ft(f - 0.8), ft(0.25), ft(0.2)]); } }
}
depot(blocks = [[0, 78, 0, 24, 14.9, 0.6, 0, 4.4, 0]],
      pavs   = [],
      wins   = [[58, 1, 2.8, 5.8, 4.9], [23, 1, 2.8, 5.8, 4.9], [16, 1, 2.8, 5.8, 4.9], [9, 1, 2.8, 5.8, 4.9], [3.5, 1, 2.8, 5.8, 4.9], [58, 0, 2.8, 5.8, 4.9], [38.6, 0, 2.8, 5.8, 4.9], [23, 0, 2.8, 5.8, 4.9], [15, 0, 2.8, 5.8, 4.9], [7, 0, 2.8, 5.8, 4.9], [7, 2, 2.8, 5.8, 4.9], [17, 2, 2.8, 5.8, 4.9], [12, 3, 2.8, 2.5, 7]],
      doors  = [[70.3, 1, 7, 8, 2], [70.3, 0, 7, 8, 2], [50.5, 1, 3.5, 8, 0], [27.2, 1, 3.5, 8, 0], [50.5, 0, 3.5, 8, 0]],
      bays   = [[38.6, 1, 12, 3]],
      chims  = [[62.5, 12, 25.6]],
      plat   = [-8, 94, 14, 0.4],
      rooms  = [[0, 30.7, 0], [30.7, 15.8, 1], [46.5, 16, 0], [62.5, 15.5, 2]]);
