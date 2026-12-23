// =====================================================================
//  MILWAUKEE ROAD - STANDARD 24 X 60 FT DEPOT (C.M.&ST.P., NOV 1899)
//  Album of Depot Plans (1919), sheet 08. Private reference (in copyright):
//  Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
//  Rib Side Works, 24 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (from the sheet): 24 x 60 ft; waiting room 17, office 11 with bay, freight room 30; hipped shingle roof with cresting, lap siding over drop siding; built at Elm Springs, Middleton, So. Amana, Dexter and Arlington.
//  REV 2, 22 Dec 2026: size, windows, eaves, roof and openings measured off the full-size sheet (MPL MilwRoad 6180); drawn as seen from the track.
//  ESTIMATE: colours, brackets, openings the sheet shows only on the plan; cresting left off.
//  INTERIOR (DEPOT_INTERIOR, DEPOT_ROOF = false to look in): rooms from the plan.
//  Shared depot builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

depot(blocks = [[0.0, 60, 0, 24, 14.8, 0.48, 0, 6.2, 0]],
      pavs   = [],
      wins   = [[55.1, 1, 3, 6.1, 4.2], [51.0, 0, 3, 6.1, 4.2], [36.7, 0, 3, 6.1, 4.2], [12.1, 3, 3, 6.1, 4.2]],
      doors  = [[47.2, 1, 3, 7.5, 0], [17.3, 1, 6, 8.0, 2], [17.3, 0, 6, 8.0, 2]],
      bays   = [[38.0, 1, 9, 3]],
      chims  = [[41.8, 12, 23.6]],
      plat   = [-6, 72.0, 12, 0.6],
      rooms  = [[0.0, 30.9, 3], [30.9, 11.6, 1], [42.5, 17.5, 0]]);
