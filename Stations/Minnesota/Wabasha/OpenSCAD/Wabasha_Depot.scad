// =====================================================================
//  MILWAUKEE ROAD - WABASHA, MN DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.
//  Plan: album sheet 55, drawing A-6266, 26 August 1905 (MPL MilwRoad 6228).
//  Source: MPL MilwRoad 6228, album sheet 55, drawing A-6266, 26 August 1905 (company drawing, private reference).
//  Rev 1 is kept as Notes/Wabasha_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: lattice sash and the arched pavilion braces drawn plain; the lunch counter, kitchen and toilets not drawn; colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// roof parts written for the drawn direction (left to right seen from the track), turned round with the building
translate([ft(189.5), 0, 0]) mirror([1, 0, 0]) {
if (DEPOT_ROOF) roof(0, 189.5, 0, 24, 16.2, 0.62, 0, 6);    // one roof over the building and the open pavilion
}
depot(blocks = [[64.1, 70.7, 0, 24, 16.28, 0.63, 3, 6, 0], [134.8, 54.7, 0, 24, 16.2, 0.62, 5, 0, 0], [0, 32.5, 0, 24, 16.2, 0.62, 5, 0, 0], [88, 17, -3.5, 4.5, 12.4, 0, 5, 0, 0]],
      pavs   = [[32.5, 31.6, 0, 24, 16.2, 0.62, 5, 0, 2, 2]],
      wins   = [[128.34, 1, 3.2, 6.2, 4.2], [123.44, 1, 3.2, 6.2, 4.2], [118.55, 1, 3.2, 6.2, 4.2], [77.85, 1, 3.2, 6.2, 4.2], [73.18, 1, 3.2, 6.2, 4.2], [166.15, 1, 3.2, 6.2, 4.2, 1], [158.58, 1, 3.2, 6.2, 4.2, 1], [150.8, 1, 3.2, 6.2, 4.2, 1], [129.5, 0, 3.2, 6.2, 4.2], [120.5, 0, 3.2, 6.2, 4.2], [111.5, 0, 3.2, 6.2, 4.2], [83.5, 0, 3.2, 6.2, 4.2], [75.5, 0, 3.2, 6.2, 4.2], [100.5, 0, 2.6, 4, 6.2, 3], [92.5, 0, 2.6, 4, 6.2, 3], [165.5, 0, 3.2, 6.2, 4.2, 1], [156.5, 0, 3.2, 6.2, 4.2, 1], [147.5, 0, 3.2, 6.2, 4.2, 1], [139.5, 0, 3.2, 6.2, 4.2, 1], [8, 3, 3.2, 6.2, 4.2, 1]],
      doors  = [[109.43, 1, 3.4, 8.2, 0], [90.08, 1, 3.4, 8.2, 0], [83.85, 1, 3.4, 8.2, 0], [173.71, 1, 3.4, 8.2, 0, 1], [141.68, 1, 5.6, 8.4, 1, 1], [23.13, 1, 6.2, 8.4, 1, 2], [9.34, 1, 6.2, 8.4, 1, 2], [86.5, 0, 3.2, 8.2, 0], [23.13, 0, 6.2, 8.4, 1, 2], [9.34, 0, 6.2, 8.4, 1, 2]],
      bays   = [[99.42, 1, 13.6, 4, 0]],
      chims  = [[174.5, 12, 31.5], [135.1, 12, 31.5], [66.1, 12, 31.5]],
      plat   = [-8.5, 206, 14, 0.4],
      rooms  = [[0, 22, 4], [22, 16.7, 1], [38.7, 32, 0]]);
