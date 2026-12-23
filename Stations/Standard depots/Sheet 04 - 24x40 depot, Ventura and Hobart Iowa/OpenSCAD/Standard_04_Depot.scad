// =====================================================================
//  MILWAUKEE ROAD - STANDARD 24 X 40 FT DEPOT, VENTURA AND HOBART, IOWA (C.M.&ST.P., NOV 1898)
//  Album of Depot Plans (1919), sheet 04. Private reference (in copyright):
//  Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
//  Rib Side Works, 24 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (from the sheet): 24 x 40 ft; waiting room 14, freight room 26, office 16 with bay; shingle roof with cresting, drop siding; also at Bassett and Chatsworth, Iowa.
//  REV 2, 22 Dec 2026: heights, eaves, roof ends and openings measured off the full-size sheet (MPL MilwRoad 6176); drawn as on the sheet.
//  ESTIMATE: colours, brackets; cresting left off.  INTERIOR (DEPOT_INTERIOR, DEPOT_ROOF = false to look in): rooms from the plan.
//  Shared depot builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// same numbers as the Bassett depot, 22 Dec 2026
GABLE_OUT = 4.9;      // the roof runs this far past the end walls, from the sheet
depot(blocks = [[0, 40, 0, 24, 13.45, 0.545, 1, 4.5, 0]],
      pavs   = [],
      wins   = [[36.5, 1, 3, 6, 3.65], [12, 3, 3, 6, 3.65]],
      doors  = [[31, 1, 3, 7.5, 0], [11, 1, 6, 8, 2], [11, 0, 6, 8, 2]],
      bays   = [[21.5, 1, 8, 3]],
      chims  = [[24, 12, 23.4]],
      plat   = [-6, 52, 12, 0.6],
      rooms  = [[0, 17.4, 3], [17.4, 10, 1], [27.4, 12.6, 0]]);
