// =====================================================================
//  MILWAUKEE ROAD - STANDARD 24 X 48 FT DEPOT (C.M.&ST.P., NOV 1898)
//  Album of Depot Plans (1919), sheet 06. Private reference (in copyright):
//  Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
//  Rib Side Works, 24 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (from the sheet): 24 x 48 ft; waiting room 18 ft 6, office 14 with bay, freight room 28; shingle roof with cresting, drop siding; built at Grafton, Stiles, Walford and Nekoosa.
//  REV 2, 22 Dec 2026: heights, eaves, roof ends and openings measured off the full-size sheet (MPL MilwRoad 6178); drawn as on the sheet.
//  ESTIMATE: colours, brackets; cresting left off.  INTERIOR (DEPOT_INTERIOR, DEPOT_ROOF = false to look in): rooms from the plan.
//  Shared depot builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// same numbers as the Nekoosa depot, 22 Dec 2026
GABLE_OUT = 5.3;      // the roof runs this far past the end walls, from the sheet
depot(blocks = [[0, 48, 0, 24, 13.82, 0.54, 1, 4.3, 0]],
      pavs   = [],
      wins   = [[44.7, 1, 2.6, 6, 4.2], [42.5, 0, 3, 6, 4.2], [32.5, 0, 3, 6, 4.2], [7, 3, 3, 6, 4.2], [17, 3, 3, 6, 4.2]],
      doors  = [[40.2, 1, 3, 7.5, 0], [17, 1, 7, 8, 2], [17, 0, 7, 8, 2]],
      bays   = [[32.5, 1, 8, 2.5]],
      chims  = [[28, 12, 23.8]],
      plat   = [-6, 60, 12, 0.6],
      rooms  = [[0, 28, 3], [28, 9, 1], [37, 11, 0]]);
