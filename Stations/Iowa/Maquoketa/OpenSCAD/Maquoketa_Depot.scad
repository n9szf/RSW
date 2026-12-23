// =====================================================================
//  MILWAUKEE ROAD - MAQUOKETA, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: 1918 (the company sheet says "Built in 1918"); line opened 1870.
//  Plan: album sheet 90, built in 1918 (MPL MilwRoad 6261).
//  Source: MPL MilwRoad 6261, album sheet 90, built in 1918 (company drawing, private reference).
//  Rev 1 is kept as Notes/Maquoketa_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: the brick base is drawn in stucco; tiles and name panel left off; the coal and warm-up rooms and toilets not drawn; colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// a flat-faced wall that stands up past the roof; pts = [across, height]
module face(x, y, pts, along = 1, t = 0.9, p = "stucco") if (DEPOT_ROOF) paint(p) translate([ft(x), ft(y), 0]) rotate([90, 0, along ? 0 : 90]) translate([0, 0, -ft(t / 2)]) linear_extrude(ft(t)) polygon([for (q = pts) [ft(q[0]), ft(q[1])]]);
// roof parts written for the drawn direction (left to right seen from the track), turned round with the building
translate([ft(120.4), 0, 0]) mirror([1, 0, 0]) {
E = [[-14.6, 0.5], [14.6, 0.5], [14.6, 15], [9, 17.8], [9, 20], [6, 20], [6, 24], [-6, 24], [-6, 20], [-9, 20], [-9, 17.8], [-14.6, 15]];
face(0, 13.5, E, 0); face(60.2, 13.5, E, 0);
face(120.4, 13.5, [[-14.6, 0.5], [14.6, 0.5], [14.6, 15.4], [9, 15.4], [9, 18], [-9, 18], [-9, 15.4], [-14.6, 15.4]], 0);
for (y = [30.2, -1.7]) face(30.15, y, [[-7.8, 16], [7.8, 16], [7.8, 17], [5, 17], [5, 18.8], [-5, 18.8], [-5, 17], [-7.8, 17]]);
}
depot(blocks = [[60.2, 60.2, 0, 27, 13.2, 0.62, 1, 1.2, 1], [0, 60.2, 0, 27, 12.4, 0.28, 1, 1.2, 1], [82.5, 15.5, 24, 6.5, 16.6, 0, 4, 0.2, 1], [82.5, 15.5, -2, 5, 16.6, 0, 4, 0.2, 1]],
      pavs   = [[120.4, 31.4, 1.5, 24, 11.2, 0, 4, 1.5, 3, 2]],
      wins   = [[116.13, 1, 3.2, 6.3, 3.6], [109.58, 1, 3.2, 6.3, 3.6], [72.87, 1, 3.2, 6.3, 3.6], [66.32, 1, 3.2, 6.3, 3.6], [90.2, 1, 8.4, 6.3, 3.6, 2], [30.17, 1, 6.4, 2.4, 8, 1], [8.54, 1, 6.4, 2.4, 8, 1], [115.45, 0, 3.2, 6.3, 3.6], [110.24, 0, 3.2, 6.3, 3.6], [103.92, 0, 3.2, 6.3, 3.6], [77.82, 0, 3.2, 6.3, 3.6], [71.22, 0, 3.2, 6.3, 3.6], [94.85, 0, 3.2, 5.4, 4.4, 3], [86.61, 0, 3.2, 5.4, 4.4, 3], [66, 0, 3, 2.4, 8], [47.05, 0, 6.4, 2.4, 8, 1], [26.44, 0, 6.4, 2.4, 8, 1], [6, 3, 3, 6.3, 3.6], [21, 3, 3, 6.3, 3.6], [13.5, 2, 6.4, 2.4, 8, 1]],
      doors  = [[103.04, 1, 3.4, 8, 0], [79.41, 1, 3.4, 8, 0], [40.42, 1, 6, 8.6, 1, 1], [19.92, 1, 6, 8.6, 1, 1], [4.74, 0, 6, 8.6, 1, 1], [13.5, 3, 3.4, 8, 0]],
      bays   = [],
      chims  = [[97.9, 13.5, 27], [71.9, 13.5, 27]],
      plat   = [-5.6, 162, 14, 0.4],
      rooms  = [[0, 22.3, 4], [22.3, 15.5, 1], [37.8, 22.4, 0]]);
