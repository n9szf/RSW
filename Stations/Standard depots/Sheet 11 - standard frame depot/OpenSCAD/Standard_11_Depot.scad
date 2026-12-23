// =====================================================================
//  MILWAUKEE ROAD - STANDARD FRAME PASSENGER STATION 17 X 33 FT 4 IN (C.M.&ST.P. ENGINEERING DEPT., C.1916)
//  Album of Depot Plans (1919), sheet 11. Private reference (in copyright):
//  Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
//  Rib Side Works, 24 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (from the sheet): 17 x 39 ft 4 in; waiting room 12, office 9 with bay, baggage and freight room 18 ft 4; asbestos roofing, lap siding; used at Knoke, Iowa (1925), Bethesda, Wis., Dover, S.D..
//  REV 2, 22 Dec 2026: size, windows, eaves, roof and openings measured off the full-size sheet (MPL MilwRoad 6183); drawn as seen from the track.
//  ESTIMATE: colours, brackets, openings the sheet shows only on the plan; cresting left off.
//  INTERIOR (DEPOT_INTERIOR, DEPOT_ROOF = false to look in): rooms from the plan.
//  Shared depot builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

GABLE_OUT = 3;      // the roof runs this far past the end walls, from the sheet
depot(blocks = [[0.0, 39.33, 0, 17, 13.04, 0.51, 1, 3.4, 0]],
      pavs   = [],
      wins   = [[35.83, 1, 3, 6.1, 3.9], [32.33, 0, 3, 6.1, 3.9], [22.63, 0, 3, 6.1, 3.9], [8.5, 3, 3, 6.1, 3.9]],
      doors  = [[31.23, 1, 3, 7.5, 0], [10.03, 1, 6.3, 8.0, 2], [9.03, 0, 6.3, 8.0, 2], [10, 2, 6, 8.0, 2]],
      bays   = [[22.53, 1, 8.8, 3]],
      chims  = [[26.83, 8.5, 20.4]],
      plat   = [-6, 51.33, 12, 0.6],
      rooms  = [[0.03, 18, 3], [18.03, 9, 1], [27.03, 12.3, 0]]);
