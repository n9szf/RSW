// =====================================================================
//  MILWAUKEE ROAD - PRESTON, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.
//  Plan: "24 ft by 80 ft Station, Ottumwa Line", marked Preston, 20 August 1890 (MPL MilwRoad 9024).
//  Source: MPL MilwRoad 9024, "24 ft by 80 ft Station, Ottumwa Line", marked Preston, 20 August 1890 (company drawing, private reference).
//  Rev 1 is kept as Notes/Preston_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: the sheet shows the track side and the freight end only, so the town side, the passenger end and all the rooms are estimates; the office bay is square on the drawing; the iron-pattern brackets and the ramp left off; colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 3;   // the roof runs this far past the end walls (drawing)
depot(blocks = [[0, 80, 0, 24, 14.9, 0.58, 1, 3.4, 0]],
      pavs   = [],
      wins   = [[71.05, 1, 3.6, 7, 3.2], [74, 0, 3.6, 7, 3.2], [63, 0, 3.6, 7, 3.2], [45.5, 0, 3.6, 7, 3.2], [7, 3, 3.4, 7, 3.2], [17, 3, 3.4, 7, 3.2]],
      doors  = [[61.39, 1, 3.4, 8.4, 0], [39.93, 1, 5.6, 8.6, 2], [12, 2, 6, 8.6, 2], [39.93, 0, 5.6, 8.6, 2]],
      bays   = [[50.7, 1, 11, 2.4]],
      chims  = [[56.8, 12, 25]],
      plat   = [-8, 96, 14, 0.4],
      rooms  = [[0, 44, 3], [44, 13, 1], [57, 23, 0]]);
