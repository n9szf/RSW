// =====================================================================
//  MILWAUKEE ROAD - STANDARD 24 X 66 FT PASSENGER DEPOT, LYONS, IOWA (C.M.&ST.P., NOV 1898)
//  Album of Depot Plans (1919), sheet 18. Private reference (in copyright):
//  Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
//  Rib Side Works, 24 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (from the sheet): 24 x 66 ft; men's waiting room 20, office 12 with bay, women's waiting room 19, baggage room 12 ft 6; steep flared hipped shingle roof with iron cresting, lap siding with vertical boards below.
//  REV 2, 22 Dec 2026: size, windows, eaves, roof and openings measured off the full-size sheet (MPL MilwRoad 6190); drawn as seen from the track.
//  ESTIMATE: colours, brackets, openings the sheet shows only on the plan; cresting left off; the washrooms in the baggage end are not drawn.
//  INTERIOR (DEPOT_INTERIOR, DEPOT_ROOF = false to look in): rooms from the plan.
//  Shared depot builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

depot(blocks = [[0.0, 66, 0, 24, 16.66, 0.55, 3, 8, 0]],
      pavs   = [],
      wins   = [[61.9, 1, 3, 5.75, 4.25], [48.9, 1, 3, 5.75, 4.25], [29.6, 1, 3, 5.75, 4.25], [17.2, 1, 3, 5.75, 4.25], [61.9, 0, 3, 5.75, 4.25], [48.9, 0, 3, 5.75, 4.25], [39.0, 0, 3, 5.75, 4.25], [29.6, 0, 3, 5.75, 4.25], [17.2, 0, 3, 5.75, 4.25], [6, 3, 3, 5.75, 4.25], [17.9, 3, 3, 5.75, 4.25]],
      doors  = [[55.4, 1, 3, 7.5, 0], [23.3, 1, 3, 7.5, 0], [9.4, 1, 5.8, 7.5, 1], [55.4, 0, 3, 7.5, 0], [23.3, 0, 3, 7.5, 0]],
      bays   = [[38.7, 1, 11.5, 3.6]],
      chims  = [[32.0, 12, 30.9]],
      plat   = [-6, 78.0, 12, 0.6],
      rooms  = [[0.0, 13.2, 2], [13.2, 19.5, 4], [32.7, 12.5, 1], [45.2, 20.8, 0]]);
