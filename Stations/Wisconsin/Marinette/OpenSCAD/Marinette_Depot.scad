// =====================================================================
//  MILWAUKEE ROAD - MARINETTE, WI DEPOT (1903 (plans April 1903, opened September 1903; NRHP))
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: J. U. Nettenstrom, CM&StP bridge and building department, Chicago
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: heights, roof pitch, cross-gable centre drawn as a plain gable, openings, the 24 ft pavilion posts.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: description.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[24.0, 88.0, 0, 24.0, 12.5, 0.55, 1, 2.5, 0]],
      pavs   = [[0, 24, 0, 24.0, 11.5, 0.55, 1, 1, 4, 2]],
      wins   = [[29.9, 0, 2.8, 5.5, 3.0], [29.9, 1, 2.8, 5.5, 3.0], [41.7, 0, 2.8, 5.5, 3.0], [41.7, 1, 2.8, 5.5, 3.0], [55.1, 0, 2.8, 5.5, 3.0], [68.5, 0, 2.8, 5.5, 3.0], [68.5, 1, 2.8, 5.5, 3.0], [80.3, 0, 2.8, 5.5, 3.0], [80.3, 1, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[27.0, 1, 3.5, 8, 0], [65.6, 1, 3.5, 8, 0], [99.1, 1, 6, 8, 1], [99.1, 0, 6, 8, 1]],
      bays   = [[55.1, 1, 10, 3]],
      chims  = [[38.2, 12.0, 22.1], [55.1, 12.0, 22.1]],
      plat   = [-8, 152.0, 12, 0.4],
      rooms  = [[0, 23.6, 4], [23.6, 15, 1], [38.6, 23.6, 0], [62.2, 25.8, 2]]);
