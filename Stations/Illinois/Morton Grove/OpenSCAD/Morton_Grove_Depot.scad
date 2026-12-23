// =====================================================================
//  MILWAUKEE ROAD - MORTON GROVE, IL DEPOT
//  Rib Side Works, batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: 1906 (album sheet).
//  Plan: see Sources; followed for size, rooms and roof.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: wall and ridge heights, window spacing, colours. toilets and the passage behind the office not drawn; the roof steps at the ends simplified.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
COL_ROOF = "#7A3B2E";   // red-stained shingles, written on the sheet
// the office bay stops under the eave (the shared builder's bay runs up through a sloping eave)
BAY_TOP = 11.8;
module bay(B, x, side, w, d, plate, sid) {
    yb = side == 1 ? B[2] + B[3] : B[2];  s = side == 1 ? 1 : -1;  f = w - 1.4 * d;  gh = min(5.5, BAY_TOP - 0.8 - FLOOR - 2.8);
    pts = [[-w / 2, 0], [w / 2, 0], [f / 2, s * d], [-f / 2, s * d]];
    wall_paint(sid) translate([ft(x), ft(yb), ft(0.5)]) linear_extrude(ft(BAY_TOP - 0.5)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
    for (z = [FLOOR + 2.8]) translate([ft(x), ft(yb + s * d), 0]) rotate([90, 0, side == 1 ? 180 : 0]) translate([-ft(f / 2 - 0.4), ft(z), 0]) {
        paint("glass") cube([ft(f - 0.8), ft(gh), ft(0.08)]);
        paint("sash") { for (q = [0, (f - 0.8) / 2 - 0.1, f - 1]) translate([ft(q), 0, 0]) cube([ft(0.2), ft(gh), ft(0.2)]);
                        for (q = [-0.25, gh / 2, gh]) translate([0, ft(q), 0]) cube([ft(f - 0.8), ft(0.25), ft(0.2)]); } }
}
depot(blocks = [[0, 66, 0, 24, 14.5, 0.55, 0, 4, 0], [66, 24, 2, 20, 13.65, 0.45, 0, 3, 0]],
      pavs   = [[-22, 22, 2, 20, 13.65, 0.45, 0, 3, 2, 2]],
      wins   = [[62, 1, 2.8, 6, 3.9], [57, 1, 2.8, 6, 3.9], [19, 1, 2.8, 6, 3.9], [13, 1, 2.8, 6, 3.9], [7, 1, 2.8, 6, 3.9], [61, 0, 2.8, 6, 3.9], [54, 0, 2.8, 6, 3.9], [38, 0, 2.8, 6, 3.9], [23, 0, 2.8, 6, 3.9], [16, 0, 2.8, 6, 3.9], [9, 0, 2.8, 6, 3.9], [72, 1, 2.8, 2.5, 7, 1], [6, 3, 2.8, 2.5, 7, 1], [14, 3, 2.8, 2.5, 7, 1], [7, 2, 2.8, 6, 3.9]],
      doors  = [[50.5, 1, 3.5, 8, 0], [25.5, 1, 3.5, 8, 0], [50.5, 0, 3.5, 8, 0], [80, 1, 7, 8, 2, 1], [80, 0, 7, 8, 2, 1], [16, 2, 3.5, 8, 0]],
      bays   = [[38, 1, 10, 3]],
      chims  = [[46, 12, 24.6], [30, 12, 24.6]],
      plat   = [-28, 124, 14, 0.4],
      rooms  = [[0, 30, 0], [30, 16, 1], [46, 20, 0]]);
