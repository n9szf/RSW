// =====================================================================
//  MILWAUKEE ROAD - STANDARD 24 X 60 FT DEPOT WITH LIVING ROOMS (C.M.&ST.P., JAN 16 1900) - SHEETS 14 AND 15
//  Album of Depot Plans (1919), sheet 14 (and sheet 15, the plans). Private reference (in copyright):
//  Research Library / RSW / Stations / Standard depots / Album of Depot Plans 1919.
//  Rib Side Works, 24 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//  KNOWN (from the sheet): 60 ft overall: two-storey part 28 ft 6 x 24 (waiting room and office with bay below; kitchen, sitting room and two bedrooms above) and a one-storey freight room 30 x 24; hipped roofs with cresting, cross gable over the bay, lap siding below, drop siding above; built at Rockland Mich., Lavinia, Lytton, Varina, Webb, Gillet Grove, Nemaha and Northam, Iowa.
//  REV 2, 22 Dec 2026: size, windows, eaves, roof and openings measured off the full-size sheet (MPL MilwRoad 6186); drawn as seen from the track.
//  ESTIMATE: colours, brackets, openings the sheet shows only on the plan; cresting left off.
//  INTERIOR (DEPOT_INTERIOR, DEPOT_ROOF = false to look in): rooms from the plan.
//  Shared depot builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE: 29 = G, 48 = O, 87 = HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// same numbers as the Lytton, Iowa, depot
depot(blocks = [[0, 29.2, 0, 24, 22.12, 0.7, 1, 2.6, 0], [-0, 11.4, 12, 12, 21.8, 1.2, 2, 1.2, 4], [-30.8, 30.8, 0, 24, 13, 0.65, 0, 3.6, 0]],
      pavs   = [],
      wins   = [[23, 1, 3, 6.1, 4.1], [23, 0, 3, 6.1, 4.1], [7.2, 0, 3, 6.1, 4.1], [23.2, 1, 3, 4.4, 14.7], [14.7, 1, 3, 4.4, 14.7], [23.2, 0, 3, 4.4, 14.7], [14.7, 0, 3, 4.4, 14.7], [6.2, 0, 3, 4.4, 14.7], [7, 3, 3, 6.1, 4.1], [7, 3, 3, 4.4, 14.7], [17, 3, 3, 6.1, 4.1], [17, 3, 3, 4.4, 14.7]],
      doors  = [[14.7, 1, 3, 7.3, 0], [18.2, 0, 3, 7.3, 0], [-15.8, 1, 6, 7.6, 2, 2], [-15.8, 0, 6, 7.6, 2, 2]],
      bays   = [[5.7, 1, 10, 3]],
      chims  = [[11.2, 12, 34.02]],
      plat   = [-36.8, 72, 12, 0.6],
      rooms  = [[0, 11.2, 1], [11.2, 18, 0]]);
