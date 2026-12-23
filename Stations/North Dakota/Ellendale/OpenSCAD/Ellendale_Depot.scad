// =====================================================================
//  MILWAUKEE ROAD - ELLENDALE, ND DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.
//  Plan: album sheet 97, built in 1914 (MPL MilwRoad 6268).
//  Source: MPL MilwRoad 6268, album sheet 97, built in 1914 (company drawing, private reference).
//  Rev 1 is kept as Notes/Ellendale_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: the concrete base, about 3 ft high, drawn as wall; roof ventilators left off; colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// a flat-faced wall that stands up past the roof; pts = [across, height]
module face(x, y, pts, along = 1, t = 0.9, p = "stucco") if (DEPOT_ROOF) paint(p) translate([ft(x), ft(y), 0]) rotate([90, 0, along ? 0 : 90]) translate([0, 0, -ft(t / 2)]) linear_extrude(ft(t)) polygon([for (q = pts) [ft(q[0]), ft(q[1])]]);
// roof parts written for the drawn direction (left to right seen from the track), turned round with the building
translate([ft(108.5), 0, 0]) mirror([1, 0, 0]) {
A = [for (a = [0 : 15 : 180]) [6 * cos(a), 6 * sin(a)]];    // round top
face(-0.2, 13, [[-15, 0.5], [15, 0.5], [15, 18.6], [9.5, 18.6], [0, 25.6], [-9.5, 18.6], [-15, 18.6]], 0);
face(108.7, 13, [[-15, 0.5], [15, 0.5], [15, 18.6], [9.5, 18.6], [0, 25.6], [-9.5, 18.6], [-15, 18.6]], 0);
face(76.4, 29.2, concat([[8, 17], [8, 19.2]], [for (a = A) [a[0], 19.2 + a[1] * 0.8]], [[-8, 19.2], [-8, 17]]));
face(76.2, -4, concat([[8.9, 17], [8.9, 19.2]], [for (a = A) [a[0], 19.2 + a[1] * 0.8]], [[-8.9, 19.2], [-8.9, 17]]));
}
depot(blocks = [[0, 108.5, 0, 26, 16.2, 0.55, 1, 1.4, 1], [24.2, 15.8, 23, 6.6, 17.5, 0, 4, 0.2, 1], [23.5, 17.6, -4.4, 6, 17.5, 0, 4, 0.2, 1]],
      pavs   = [],
      wins   = [[59.53, 1, 4, 7.6, 5], [52.43, 1, 4, 7.6, 5], [11.91, 1, 4, 7.6, 5], [4.8, 1, 4, 7.6, 5], [32.26, 1, 10, 7.4, 5, 1], [95.44, 1, 7, 2.8, 9], [4.9, 0, 4, 7.6, 5], [12.1, 0, 4, 7.6, 5], [19.4, 0, 4, 7.6, 5], [45.5, 0, 4, 7.6, 5], [52.5, 0, 4, 7.6, 5], [28.7, 0, 3.4, 5.6, 6.6, 2], [36.1, 0, 3.4, 5.6, 6.6, 2], [76.7, 0, 7, 2.8, 9], [94.5, 0, 7, 2.8, 9], [63.5, 0, 4, 3.6, 8], [13, 2, 14, 6.6, 5], [13, 3, 7, 2.8, 9]],
      doors  = [[45.13, 1, 3.8, 9.6, 0], [19.4, 1, 3.8, 9.6, 0], [77.39, 1, 7.2, 10, 2]],
      bays   = [],
      chims  = [[57.9, 13, 28.5], [25.5, 13, 28.5]],
      plat   = [-7.5, 124, 14, 0.4],
      rooms  = [[0, 24.7, 0], [24.7, 16.5, 1], [41.2, 15.8, 4], [57, 11, 6], [68, 40.5, 3]]);
