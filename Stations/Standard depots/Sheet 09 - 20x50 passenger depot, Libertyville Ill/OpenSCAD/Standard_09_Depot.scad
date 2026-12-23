// =====================================================================
//  MILWAUKEE ROAD - STANDARD 20 X 50 FT PASSENGER DEPOT, LIBERTYVILLE, ILL. (C.M.&ST.P., JAN 15 1900)
//  Album of Depot Plans (1919), sheet 09. Private reference (in copyright):
//  Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
//  Rib Side Works, 24 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (from the sheet): 20 x 50 ft; two waiting rooms 12 ft 6, octagonal office bay 11 ft, baggage room 11 ft 6; steep flared hipped roof with cresting, lap siding.
//  REV 2, 22 Dec 2026: size, windows, eaves, roof and openings measured off the full-size sheet (MPL MilwRoad 6181); drawn as seen from the track.
//  ESTIMATE: colours, brackets, openings the sheet shows only on the plan; cresting left off.
//  INTERIOR (DEPOT_INTERIOR, DEPOT_ROOF = false to look in): rooms from the plan.
//  Shared depot builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

depot(blocks = [[0.0, 50, 0, 20, 15.19, 0.57, 3, 6.7, 0]],
      pavs   = [],
      wins   = [[46.1, 1, 3, 5.8, 4.2], [16.2, 1, 3, 5.8, 4.2], [45.6, 0, 3, 5.8, 4.2], [37.2, 0, 3, 5.8, 4.2], [25.4, 0, 3, 5.8, 4.2], [17.3, 0, 3, 5.8, 4.2], [6, 3, 3, 5.8, 4.2], [14, 3, 3, 5.8, 4.2], [10, 2, 6, 1.6, 8.4]],
      doors  = [[40.4, 1, 3, 7.5, 0], [21.7, 1, 3, 7.5, 0], [8.7, 1, 5, 7.5, 1]],
      bays   = [[31.2, 1, 11, 3.6]],
      chims  = [[31.5, 10, 27.9]],
      plat   = [-6, 62.0, 12, 0.6],
      rooms  = [[0.0, 12.5, 2], [12.5, 13, 4], [25.5, 11.5, 1], [37.0, 13, 0]]);
