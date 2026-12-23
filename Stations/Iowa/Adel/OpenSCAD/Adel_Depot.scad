// =====================================================================
//  MILWAUKEE ROAD - ADEL, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.
//  Plan: album sheet 60, drawing A-7138, 23 April 1906 (MPL MilwRoad 6233).
//  Source: MPL MilwRoad 6233, album sheet 60, drawing A-7138, 23 April 1906 (company drawing, private reference).
//  Rev 1 is kept as Notes/Adel_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: the row of upright boards along the bottom, the arched lattice window in the gable and the seats on the porch left off; the coal room and toilets not drawn; colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// roof parts written for the drawn direction (left to right seen from the track), turned round with the building
translate([ft(96), 0, 0]) mirror([1, 0, 0]) {
if (DEPOT_ROOF) roof(0, 120, 0, 24, 15.6, 0.52, 0, 6);    // one roof over the building and the open pavilion
}
depot(blocks = [[0, 96, 0, 24, 15.6, 0.52, 5, 0, 0], [26.2, 16.2, -5.5, 34, 15.9, 0.74, 2, 4.4, 0]],
      pavs   = [[-24, 24, 0, 24, 15.6, 0.52, 5, 0, 2, 2]],
      wins   = [[55.83, 1, 3.2, 6.3, 4.3], [45.68, 1, 3.2, 6.3, 4.3], [21.41, 1, 3.2, 6.3, 4.3], [7.5, 1, 3.2, 6.3, 4.3], [37.52, 1, 3.2, 6.3, 4.3, 1], [32.44, 1, 3.2, 6.3, 4.3, 1], [55.83, 0, 3.2, 6.3, 4.3], [45.68, 0, 3.2, 6.3, 4.3], [21.41, 0, 3.2, 6.3, 4.3], [7.5, 0, 3.2, 6.3, 4.3], [38.62, 0, 2.4, 3.5, 6.8, 1], [31.34, 0, 2.4, 3.5, 6.8, 1], [5.5, 2, 3.2, 6.3, 4.3], [18.5, 2, 3.2, 6.3, 4.3]],
      doors  = [[75.92, 1, 6, 8.4, 1], [50.76, 1, 3.2, 7.5, 0], [14.34, 1, 3.2, 7.5, 0], [11.5, 3, 5.5, 8.4, 1]],
      bays   = [],
      chims  = [[61.5, 12, 25.7]],
      plat   = [-36, 140, 16, 0.4],
      rooms  = [[0, 25.7, 0], [25.7, 15.5, 1], [41.2, 17.5, 4], [58.7, 37.3, 2]]);
