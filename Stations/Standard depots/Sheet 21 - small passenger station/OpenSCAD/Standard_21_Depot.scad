// =====================================================================
//  MILWAUKEE ROAD - SMALL PASSENGER STATION, WEBSTER, MINN. (C.M.&ST.P. ENGINEERING DEPT., BUILT 1916)
//  Album of Depot Plans (1919), sheet 21. Private reference (in copyright):
//  Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
//  Rib Side Works, 24 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (from the sheet): 24 x 16 ft; office with bay on the track side, waiting room behind it, freight room 11 ft 6; gable roof (prepared roofing), 6 in drop siding; Webster, Minn., built 1916.
//  REV 2, 22 Dec 2026: size, windows, eaves, roof and openings measured off the full-size sheet (MPL MilwRoad 6193); drawn as seen from the track.
//  ESTIMATE: colours, brackets, openings the sheet shows only on the plan; cresting left off; the waiting room and office are drawn as one room.
//  INTERIOR (DEPOT_INTERIOR, DEPOT_ROOF = false to look in): rooms from the plan.
//  Shared depot builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

GABLE_OUT = 2.3;      // the roof runs this far past the end walls, from the sheet
depot(blocks = [[0.0, 24, 0, 16, 13.15, 0.71, 1, 2.2, 0]],
      pavs   = [],
      wins   = [[6.0, 0, 3, 6.1, 3.95], [3.3, 2, 3, 6.1, 3.95], [8, 3, 5, 2.0, 8.5]],
      doors  = [[16.2, 1, 5, 8.0, 2], [16.0, 0, 5, 8.0, 2], [8, 2, 3, 7.5, 0]],
      bays   = [[7.4, 1, 9.2, 2.8]],
      chims  = [[10.0, 6.6, 21.8]],
      plat   = [-6, 36.0, 12, 0.6],
      rooms  = [[0.0, 12, 1], [12.0, 12, 3]]);
