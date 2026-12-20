// =====================================================================
//  MILWAUKEE ROAD - MADISON, SD DEPOT (early 1906 (NRHP nomination); line opened 1881)
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: stock company plans, architect unknown (NRHP); MPL Album of Depot Plans sheet 24 x 178 ft Madison (undated)
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: split 90 ft brick passenger end (hip) + 88 ft frame freight end (gable), heights, openings, room lengths.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: description.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0.0, 90.0, 0, 24.0, 14, 0.5, 0, 2, 2], [90.0, 88, 0.0, 24, 12, 0.5, 1, 2, 0]],
      pavs   = [],
      wins   = [[5.5, 0, 2.8, 5.5, 3.0], [5.5, 1, 2.8, 5.5, 3.0], [16.5, 0, 2.8, 5.5, 3.0], [16.5, 1, 2.8, 5.5, 3.0], [29.0, 0, 2.8, 5.5, 3.0], [41.0, 0, 2.8, 5.5, 3.0], [41.0, 1, 2.8, 5.5, 3.0], [51.0, 0, 2.8, 5.5, 3.0], [51.0, 1, 2.8, 5.5, 3.0], [61.0, 0, 2.8, 5.5, 3.0], [61.0, 1, 2.8, 5.5, 3.0], [72.0, 0, 2.8, 5.5, 3.0], [72.0, 1, 2.8, 5.5, 3.0], [84.0, 0, 2.8, 5.5, 3.0], [84.0, 1, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.0, 1, 3.5, 8, 0], [39.0, 1, 3.5, 8, 0], [69.0, 1, 3.5, 8, 0], [116.4, 1, 8, 8, 2, 1], [151.6, 1, 8, 8, 2, 1], [134.0, 0, 8, 8, 2, 1]],
      bays   = [[29.0, 1, 10, 3]],
      chims  = [[13.2, 12.0, 23.0], [29.0, 12.0, 23.0]],
      plat   = [-8, 194.0, 12, 0.4],
      rooms  = [[0, 22, 4], [22, 14, 1], [36, 30, 0], [66, 24, 6]]);
