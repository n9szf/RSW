// =====================================================================
//  MILWAUKEE ROAD - ELM SPRINGS DEPOT (company standard plan, November 1899)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: the company's standard plan of November 1899 (album sheet 8, MPL MilwRoad 6180), whose list names Elm Springs.
//  ESTIMATE: colours, the name boards, and anything this town did differently from the standard plan.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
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
