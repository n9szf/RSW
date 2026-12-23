// =====================================================================
//  MILWAUKEE ROAD - PASSENGER STATION, WESTBY, WIS. (C.M.&ST.P. ENGINEERING DEPT., BUILT 1913)
//  Album of Depot Plans (1919), sheet 20. Private reference (in copyright):
//  Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
//  Rib Side Works, 24 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (from the sheet): about 76 x 24 ft: general waiting room 21 ft 6 x 20 ft 4, ticket office with bay, smoking room, freight room 40 x 22; gable roof, lap siding, two chimneys.
//  REV 2, 22 Dec 2026: size, windows, eaves, roof and openings measured off the full-size sheet (MPL MilwRoad 6192); drawn as seen from the track.
//  ESTIMATE: colours, brackets, openings the sheet shows only on the plan; cresting left off.
//  INTERIOR (DEPOT_INTERIOR, DEPOT_ROOF = false to look in): rooms from the plan.
//  Shared depot builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

GABLE_OUT = 2.7;      // the roof runs this far past the end walls, from the sheet
depot(blocks = [[0.0, 76.75, 0, 24, 15.4, 0.6, 1, 3, 0]],
      pavs   = [],
      wins   = [[71.75, 1, 3, 6.4, 4.2], [65.05, 1, 3, 6.4, 4.2], [37.25, 1, 3, 6.4, 4.2], [70.35, 0, 3, 6.4, 4.2], [62.65, 0, 3, 6.4, 4.2], [50.45, 0, 3, 6.4, 4.2], [39.35, 0, 3, 6.4, 4.2], [4.4, 3, 3, 6.4, 4.2], [12, 3, 3, 6.4, 4.2], [19.6, 3, 3, 6.4, 4.2]],
      doors  = [[59.15, 1, 3, 7.5, 0], [42.35, 1, 3, 7.5, 0], [25.55, 1, 7.5, 8.0, 2], [17.15, 0, 7.3, 8.0, 2], [12, 2, 7, 8.0, 2]],
      bays   = [[50.75, 1, 10.5, 3]],
      chims  = [[55.15, 12, 25.6], [32.85, 14, 25.6]],
      plat   = [-6, 88.75, 12, 0.6],
      rooms  = [[0.0, 33.35, 3], [33.35, 11.6, 0], [44.95, 11, 1], [55.95, 20.8, 0]]);
