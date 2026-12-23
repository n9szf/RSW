// =====================================================================
//  MILWAUKEE ROAD - PASSENGER STATION, OAKWOOD, WIS. (C.M.&ST.P. ENGINEERING DEPT., BUILT 1913)
//  Album of Depot Plans (1919), sheet 17. Private reference (in copyright):
//  Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
//  Rib Side Works, 24 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (from the sheet): 48 ft 1 x 20 ft 1; waiting room 16 x 19, office 10 ft 8 x 19 with bay, baggage and freight room 19 ft x 19 ft 8; built 1915; hipped roof (prepared roofing), drop siding with vertical boards below.
//  REV 2, 22 Dec 2026: size, windows, eaves, roof and openings measured off the full-size sheet (MPL MilwRoad 6189); drawn as seen from the track.
//  ESTIMATE: colours, brackets, openings the sheet shows only on the plan; cresting left off.
//  INTERIOR (DEPOT_INTERIOR, DEPOT_ROOF = false to look in): rooms from the plan.
//  Shared depot builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

depot(blocks = [[0.0, 48.08, 0, 20.08, 13.64, 0.46, 0, 4.6, 0]],
      pavs   = [],
      wins   = [[42.58, 1, 3, 6.0, 4.35], [39.58, 0, 3, 6.0, 4.35], [25.78, 0, 3, 6.0, 4.35], [5.9, 3, 3, 6.0, 4.35], [14.2, 3, 3, 6.0, 4.35], [10, 2, 6, 1.9, 8.5]],
      doors  = [[35.58, 1, 3, 7.5, 0], [10.33, 1, 6.3, 8.0, 2], [10.33, 0, 6.3, 8.0, 2]],
      bays   = [[24.48, 1, 8.9, 3]],
      chims  = [[31.08, 10, 21.3]],
      plat   = [-6, 60.08, 12, 0.6],
      rooms  = [[-0.0, 19.78, 3], [19.78, 11.3, 1], [31.08, 17, 0]]);
