// =====================================================================
//  MILWAUKEE ROAD - ALBERT LEA, MN DEPOT
//  Rib Side Works, batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: 1900 (plan dated January 1900, J. U. Nettenstrom).
//  Plan: see Sources; followed for size, rooms and roof.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: wall and ridge heights, window spacing, colours. the turret is drawn square with a pyramid roof (rounder on the sheet); cresting left off.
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
depot(blocks = [[0, 70, 0, 24, 16.12, 0.66, 3, 7, 0], [29, 12, 14, 12, 21.7, 2.2, 0, 1.2, 0]],
      pavs   = [],
      wins   = [[5, 1, 3, 6, 3.9], [12, 1, 3, 6, 3.9], [19, 1, 3, 6, 3.9], [51, 1, 3, 6, 3.9], [58, 1, 3, 6, 3.9], [65, 1, 3, 6, 3.9], [5, 0, 3, 6, 3.9], [12, 0, 3, 6, 3.9], [35, 0, 3, 6, 3.9], [58, 0, 3, 6, 3.9], [65, 0, 3, 6, 3.9], [7, 2, 3, 6, 3.9], [17, 2, 3, 6, 3.9], [7, 3, 3, 6, 3.9], [17, 3, 3, 6, 3.9], [35, 1, 5, 3, 14.6, 1]],
      doors  = [[24.5, 1, 3.5, 8, 0], [45.5, 1, 3.5, 8, 0], [24.5, 0, 3.5, 8, 0]],
      bays   = [[35, 1, 12, 3]],
      chims  = [[2, 12, 29.52], [68, 12, 29.52]],
      plat   = [-8, 86, 14, 0.4],
      rooms  = [[0, 27.5, 0], [27.5, 15, 1], [42.5, 27.5, 4]]);
