// =====================================================================
//  MILWAUKEE ROAD - STANDARD 16 X 24 FT DEPOT (C.M.&ST.P., NOV 1898)
//  Album of Depot Plans (1919), sheet 01. Private reference (in copyright):
//  Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
//  Rib Side Works, 24 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (from the sheet): 16 x 24 ft; waiting room 11 x 8, office with bay, freight room 11 ft 4 x 16; shingle roof with cresting, drop siding; as built at Medary(ville?) and Riggs; also used at Arbor Vitae, Oconto Jct and Knowlton Wis., Templeton, Marvin, Bell Center and others.
//  REV 2, 22 Dec 2026: heights, eaves, roof ends and openings measured off the full-size sheet (MPL MilwRoad 6173); drawn as on the sheet.
//  ESTIMATE: colours, brackets; cresting left off.  INTERIOR (DEPOT_INTERIOR, DEPOT_ROOF = false to look in): rooms from the plan.
//  Shared depot builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// same numbers as the Bell Center depot, 22 Dec 2026
GABLE_OUT = 4.5;      // the roof runs this far past the end walls, from the sheet
depot(blocks = [[0, 24, 0, 16, 13.9, 0.69, 1, 4.3, 0]],
      pavs   = [],
      wins   = [[16.7, 0, 3, 6.1, 4.05], [3.8, 3, 3, 6.1, 4.05]],
      doors  = [[8.8, 1, 5, 7.5, 2], [8.8, 0, 5, 7.5, 2], [8.2, 3, 3, 7.5, 0]],
      bays   = [[16.4, 1, 8, 2.8]],
      chims  = [[12.5, 8, 23]],
      plat   = [-4, 32, 10, 0.6],
      rooms  = [[0, 12.7, 3], [12.7, 11.3, 1]]);
