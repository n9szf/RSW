// =====================================================================
//  MILWAUKEE ROAD - STANDARD 20 X 48 FT DEPOT (C.M.&ST.P., NOV 1898)
//  Album of Depot Plans (1919), sheet 05. Private reference (in copyright):
//  Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
//  Rib Side Works, 24 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (from the sheet): 20 x 48 ft; waiting room 19 ft 8, office 10 with bay, freight room 27 ft 6; shingle roof, drop siding; built at Summit, Morrisonville, Pierpont.
//  REV 2, 22 Dec 2026: heights, eaves, roof ends and openings measured off the full-size sheet (MPL MilwRoad 6177); drawn as on the sheet.
//  ESTIMATE: colours, brackets; cresting left off.  INTERIOR (DEPOT_INTERIOR, DEPOT_ROOF = false to look in): rooms from the plan.
//  Shared depot builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// same numbers as the Summit depot, 22 Dec 2026
GABLE_OUT = 4.8;      // the roof runs this far past the end walls, from the sheet
depot(blocks = [[0, 48, 0, 20, 15, 0.66, 1, 4.8, 0]],
      pavs   = [],
      wins   = [[45, 1, 2.8, 6, 4.4], [42.5, 0, 2.8, 6, 4.4], [33, 0, 2.8, 6, 4.4], [10, 3, 2.8, 6, 4.4]],
      doors  = [[40.6, 1, 3, 7.3, 0], [14.2, 1, 6, 7.5, 2], [14.2, 0, 6, 7.5, 2]],
      bays   = [[31.9, 1, 9, 3]],
      chims  = [[27.6, 10, 25.1]],
      plat   = [-6, 60, 12, 0.5],
      rooms  = [[0, 27.6, 3], [27.6, 9.2, 1], [36.8, 11.2, 0]]);
