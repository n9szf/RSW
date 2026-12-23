// =====================================================================
//  MILWAUKEE ROAD - VERMILLION, SD DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: 1926 (the company sheet says "Built in 1926"); it followed a frame depot of 1914 (album sheet 46, MPL 6218).
//  Plan: album sheet 122, drawing B-3090, built in 1926 (MPL MilwRoad 6293).
//  Source: MPL MilwRoad 6293, album sheet 122, drawing B-3090, built in 1926 (company drawing, private reference).
//  Rev 1 is kept as Notes/Vermillion_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: the brick base is drawn in stucco; tile coping left off; the express office and toilets not drawn; colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// a flat-faced wall that stands up past the roof; pts = [across, height]
module face(x, y, pts, along = 1, t = 0.9, p = "stucco") if (DEPOT_ROOF) paint(p) translate([ft(x), ft(y), 0]) rotate([90, 0, along ? 0 : 90]) translate([0, 0, -ft(t / 2)]) linear_extrude(ft(t)) polygon([for (q = pts) [ft(q[0]), ft(q[1])]]);
// roof parts written for the drawn direction (left to right seen from the track), turned round with the building
translate([ft(155.3), 0, 0]) mirror([1, 0, 0]) {
for (y = [26.2, -0.2]) for (x = [57.2, 152.3]) face(x, y, [[-3, 0.5], [3, 0.5], [3, 16.5], [1.8, 16.5], [1.8, 17.8], [-1.8, 17.8], [-1.8, 16.5], [-3, 16.5]]);
face(103, 29.4, [[-8.5, 16], [8.5, 16], [8.5, 17.2], [6, 17.2], [6, 18.8], [-6, 18.8], [-6, 17.2], [-8.5, 17.2]]);
}
depot(blocks = [[0, 101.1, 0, 26, 14.6, 0.55, 0, 1.6, 1], [101.1, 54.2, 0.5, 25, 13.4, 0.14, 1, 1.5, 1], [43.8, 17, 23, 6.6, 16.8, 0, 4, 0.2, 1], [38.8, 23.5, -3.6, 6, 15.5, 0, 4, 0.2, 1]],
      pavs   = [[-22, 22, 1.5, 23, 13.4, 0.14, 1, 1.5, 2, 2]],
      wins   = [[85.37, 1, 3, 6.8, 4], [78.97, 1, 3, 6.8, 4], [72.58, 1, 3, 6.8, 4], [29.12, 1, 3, 6.8, 4], [22.28, 1, 3, 6.8, 4], [15.66, 1, 3, 6.8, 4], [9.04, 1, 3, 6.8, 4], [51.62, 1, 9, 6.8, 4, 2], [148.24, 1, 5.4, 3, 7.6, 1], [115.37, 1, 3, 6.8, 4, 1], [7.95, 0, 3, 6.8, 4], [14.13, 0, 3, 6.8, 4], [21.19, 0, 3, 6.8, 4], [28.04, 0, 3, 6.8, 4], [71.52, 0, 3, 6.8, 4], [77.7, 0, 3, 6.8, 4], [84.11, 0, 3, 6.8, 4], [58.3, 0, 2.8, 6.4, 4.4, 3], [53.3, 0, 2.8, 6.4, 4.4, 3], [47.8, 0, 2.8, 6.4, 4.4, 3], [42.8, 0, 2.8, 6.4, 4.4, 3], [117, 0, 3, 6.8, 4, 1], [130.02, 0, 5.4, 3, 7.6, 1], [6.5, 2, 3, 6.8, 4], [19.5, 2, 3, 6.8, 4]],
      doors  = [[65.96, 1, 3.4, 8.6, 0], [35.74, 1, 3.4, 8.6, 0], [91.99, 1, 6, 9.4, 1], [130.59, 1, 6.2, 9.4, 1, 1], [108.53, 1, 6.2, 9.4, 1, 1], [120.67, 1, 3.2, 8.4, 0, 1], [34.22, 0, 3.4, 8.6, 0], [65.34, 0, 3.4, 8.6, 0], [90.51, 0, 6, 9.4, 1], [107.95, 0, 6.2, 9.4, 1, 1], [147.24, 0, 6.2, 9.4, 1, 1], [13, 2, 3.4, 8.6, 0], [13, 3, 6.2, 9.4, 1, 1]],
      bays   = [],
      chims  = [[83.3, 13, 26], [40.5, 13, 26]],
      plat   = [-30.7, 194, 14, 0.4],
      rooms  = [[0, 38.3, 0], [38.3, 23.8, 1], [62.1, 24, 4], [86.1, 15, 2]]);
