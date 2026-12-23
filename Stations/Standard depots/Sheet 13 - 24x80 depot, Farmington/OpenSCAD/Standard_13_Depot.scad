// =====================================================================
//  MILWAUKEE ROAD - STANDARD 24 X 90 FT DEPOT, FARMINGTON (C.M.&ST.P., NOV 1898)
//  Album of Depot Plans (1919), sheet 13. Private reference (in copyright):
//  Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
//  Rib Side Works, 24 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (from the sheet): 24 x 90 ft (the sheet says 24 x 90): waiting room 14, office 14 with bay, waiting room 14, baggage room 12, freight room 35; flared hipped shingle roof with cresting, lap siding over drop siding.
//  REV 2, 22 Dec 2026: size, windows, eaves, roof and openings measured off the full-size sheet (MPL MilwRoad 6185); drawn as seen from the track.
//  ESTIMATE: colours, brackets, openings the sheet shows only on the plan; cresting left off.
//  INTERIOR (DEPOT_INTERIOR, DEPOT_ROOF = false to look in): rooms from the plan.
//  Shared depot builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// same numbers as the Farmington depot
depot(blocks = [[0, 90, 0, 24, 15.81, 0.56, 3, 7.7, 0]],
      pavs   = [],
      wins   = [[85.6, 1, 3, 6.3, 3.6], [50.8, 1, 3, 6.3, 3.6], [85.6, 0, 3, 6.3, 3.6], [9, 3, 3, 6.3, 3.6], [15, 3, 3, 6.3, 3.6], [54, 0, 3, 6.3, 3.6]],
      doors  = [[79.3, 1, 3, 7.4, 0], [73.4, 1, 3, 7.4, 0], [57.7, 1, 3, 7.4, 0], [39.5, 1, 6, 8, 2], [18, 1, 6, 8, 2], [39.5, 0, 6, 8, 2], [18, 0, 6, 8, 2]],
      bays   = [[65.5, 1, 8.5, 2.5]],
      chims  = [[76.2, 12, 30.73], [47, 12, 30.73]],
      plat   = [-8, 106, 14, 0.4],
      rooms  = [[0, 36, 3], [36, 12, 2], [48, 14, 4], [62, 14, 1], [76, 14, 0]]);
