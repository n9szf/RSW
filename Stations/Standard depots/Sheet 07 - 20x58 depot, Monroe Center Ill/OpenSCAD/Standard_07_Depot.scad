// =====================================================================
//  MILWAUKEE ROAD - STANDARD 20 X 58 FT DEPOT, MONROE CENTER, ILL. (C.M.&ST.P., NOV 1898)
//  Album of Depot Plans (1919), sheet 07. Private reference (in copyright):
//  Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
//  Rib Side Works, 24 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (from the sheet): 20 x 58 ft; waiting room 17 x 19, office 10 x 19 with bay, freight room 29 x 19; shingle roof, board-and-batten gables, drop siding below.
//  REV 2, 22 Dec 2026: size, windows, eaves, roof and openings measured off the full-size sheet (MPL MilwRoad 6179); drawn as seen from the track.
//  ESTIMATE: colours, brackets, openings the sheet shows only on the plan; cresting left off.
//  INTERIOR (DEPOT_INTERIOR, DEPOT_ROOF = false to look in): rooms from the plan.
//  Shared depot builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

GABLE_OUT = 6;      // the roof runs this far past the end walls, from the sheet
depot(blocks = [[0.0, 58, 0, 20, 14.31, 0.51, 1, 6.3, 0]],
      pavs   = [],
      wins   = [[45.3, 1, 3, 6.0, 3.5], [49.2, 0, 3, 6.0, 3.5], [10, 3, 3, 6.0, 3.5]],
      doors  = [[52.1, 1, 3, 7.35, 0], [15.0, 1, 6, 8.0, 2], [9.9, 2, 6, 8.0, 2]],
      bays   = [[34.0, 1, 9, 2.8]],
      chims  = [[29.0, 10, 22.4]],
      plat   = [-6, 70.0, 12, 0.6],
      rooms  = [[0.0, 29.5, 3], [29.5, 11, 1], [40.5, 17.5, 0]]);
