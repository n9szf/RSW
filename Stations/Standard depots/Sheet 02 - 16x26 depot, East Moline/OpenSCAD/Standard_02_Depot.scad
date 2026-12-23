// =====================================================================
//  MILWAUKEE ROAD - STANDARD 16 X 26 FT DEPOT, EAST MOLINE (C.M.&ST.P., NOV 1898)
//  Album of Depot Plans (1919), sheet 02. Private reference (in copyright):
//  Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
//  Rib Side Works, 24 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (from the sheet): 16 x 26 ft; waiting room 14, office 11 with bay; shingle roof with cresting, drop siding.
//  REV 2, 22 Dec 2026: heights, eaves, roof ends and openings measured off the full-size sheet (MPL MilwRoad 6174); drawn as on the sheet.
//  ESTIMATE: colours, brackets; cresting left off.  INTERIOR (DEPOT_INTERIOR, DEPOT_ROOF = false to look in): rooms from the plan.
//  Shared depot builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// same numbers as the East Moline depot, 22 Dec 2026
GABLE_OUT = 2.6;      // the roof runs this far past the end walls, from the sheet
depot(blocks = [[0, 26, 0, 16, 12.7, 0.63, 1, 3.8, 0]],
      pavs   = [],
      wins   = [[22, 1, 3, 6, 3.6], [22, 0, 3, 6, 3.6], [8, 3, 3, 6, 3.6], [8, 2, 3, 6, 3.6]],
      doors  = [[16.5, 1, 3, 7.5, 0]],
      bays   = [[5.7, 1, 7, 2.5]],
      chims  = [[11.5, 8, 21.24]],
      plat   = [-4, 34, 10, 0.6],
      rooms  = [[0, 11.4, 1], [11.4, 14.6, 0]]);
