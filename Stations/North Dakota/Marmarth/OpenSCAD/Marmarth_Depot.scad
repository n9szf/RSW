// =====================================================================
//  MILWAUKEE ROAD - MARMARTH, ND DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.
//  Plan: album sheet 65, drawing B-311, 11 May 1908 (MPL MilwRoad 6237).
//  Source: MPL MilwRoad 6237, album sheet 65, drawing B-311, 11 May 1908 (company drawing, private reference).
//  Rev 1 is kept as Notes/Marmarth_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: town-side windows (the sheet gives only the plan there); the office bay is square on the drawing; lunch counter, kitchen and dining room not drawn; the band of upright boards left off; colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";
GABLE_OUT = 5;   // the roof runs this far past the end walls (drawing)
depot(blocks = [[0, 125, 0, 26, 13.9, 0.48, 1, 6, 0]],
      pavs   = [],
      wins   = [[119.91, 1, 3, 6.2, 4], [90.49, 1, 3, 6.2, 4], [84.51, 1, 3, 6.2, 4], [79.28, 1, 3, 6.2, 4], [67.48, 1, 3, 6.2, 4], [61.06, 1, 3, 6.2, 4], [54.42, 1, 3, 6.2, 4], [40.49, 1, 3, 6.2, 4], [33.85, 1, 3, 6.2, 4], [27.65, 1, 3, 6.2, 4], [20.58, 1, 3, 6.2, 4], [120, 0, 3, 6.2, 4], [110, 0, 3, 6.2, 4], [95, 0, 3, 6.2, 4], [87, 0, 3, 6.2, 4], [79, 0, 3, 6.2, 4], [67, 0, 3, 6.2, 4], [57, 0, 3, 6.2, 4], [47, 0, 3, 6.2, 4], [31, 0, 3, 6.2, 4], [21, 0, 3, 6.2, 4], [5, 3, 3, 6.2, 4], [13, 3, 3, 6.2, 4], [21, 3, 3, 6.2, 4], [8, 2, 3, 6.2, 4], [18, 2, 3, 6.2, 4]],
      doors  = [[112.39, 1, 3.4, 8, 0], [95.35, 1, 3.4, 8, 0], [73.89, 1, 3.4, 8, 0], [48.01, 1, 3.4, 8, 0], [11.5, 1, 5.8, 8, 1], [41, 0, 3.4, 8, 0]],
      bays   = [[103.1, 1, 9, 2]],
      chims  = [[104.4, 13, 24.2], [77.6, 13, 24.2], [28.5, 13, 24.2]],
      plat   = [-8, 141, 14, 0.4],
      rooms  = [[0, 16, 2], [16, 29, 6], [45, 31.5, 6], [76.5, 16, 4], [92.5, 12, 1], [104.5, 20.5, 0]]);
