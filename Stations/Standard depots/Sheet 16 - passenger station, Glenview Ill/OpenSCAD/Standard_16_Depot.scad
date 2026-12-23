// =====================================================================
//  MILWAUKEE ROAD - PASSENGER STATION, GLENVIEW, ILL. (C.M.&ST.P. ENGINEERING DEPT., C.1912)
//  Album of Depot Plans (1919), sheet 16. Private reference (in copyright):
//  Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
//  Rib Side Works, 24 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (from the sheet): 66 x 18 ft; smoking room 15 x 17 ft 6, ticket office with bay, general waiting room 33 ft 6 long; built 1914, retired 1961; shingle gable roof with centre dormer, lap siding, three chimneys.
//  REV 2, 22 Dec 2026: size, windows, eaves, roof and openings measured off the full-size sheet (MPL MilwRoad 6188); drawn as seen from the track.
//  ESTIMATE: colours, brackets, openings the sheet shows only on the plan; cresting left off; the bay gable stands flush with the wall; roof vents left off.
//  INTERIOR (DEPOT_INTERIOR, DEPOT_ROOF = false to look in): rooms from the plan.
//  Shared depot builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

GABLE_OUT = 2.8;      // the roof runs this far past the end walls, from the sheet
depot(blocks = [[0.0, 66, 0, 18, 15.01, 0.58, 1, 2.1, 0], [36.8, 11, 7, 11.05, 15.1, 0.89, 2, 0.65, 0]],
      pavs   = [],
      wins   = [[61.0, 1, 3, 5.9, 4.35], [22.3, 1, 3, 5.9, 4.35], [12.8, 1, 3, 5.9, 4.35], [57.0, 0, 3, 5.9, 4.35], [41.0, 0, 3, 5.9, 4.35], [27.0, 0, 3, 5.9, 4.35], [13.0, 0, 3, 5.9, 4.35], [4.5, 3, 3, 5.9, 4.35], [11.5, 3, 3, 5.9, 4.35], [4.5, 2, 3, 5.9, 4.35], [11.5, 2, 3, 5.9, 4.35]],
      doors  = [[50.8, 1, 3, 7.5, 0], [30.3, 1, 3, 7.5, 0]],
      bays   = [[42.3, 1, 10, 3, 1]],
      chims  = [[64.8, 9, 23.2], [34.5, 9, 23.2]],
      plat   = [-6, 78.0, 12, 0.6],
      rooms  = [[0.0, 36.5, 0], [36.5, 12, 1], [48.5, 17.5, 0]]);
