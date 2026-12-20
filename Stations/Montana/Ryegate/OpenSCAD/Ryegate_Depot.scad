// =====================================================================
//  MILWAUKEE ROAD - RYEGATE, MT DEPOT (about 1908 (Wikipedia says the Milwaukee set up Ryegate as a depot and station stop in 1908))
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found - probably a standard Puget Sound Extension frame combination depot
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 56 x 24 ft, plate 12.5 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0.0, 56.0, 0, 24.0, 12.5, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[30.0, 0, 2.8, 5.5, 3.0], [41.0, 0, 2.8, 5.5, 3.0], [41.0, 1, 2.8, 5.5, 3.0], [51.0, 0, 2.8, 5.5, 3.0], [51.0, 1, 2.8, 5.5, 3.0], [7.199999999999999, 3, 2.8, 5.5, 3.0], [16.799999999999997, 3, 2.8, 5.5, 3.0]],
      doors  = [[12.0, 1, 8, 8, 2], [12.0, 0, 8, 8, 2], [39.0, 1, 3.5, 8, 0]],
      bays   = [[30.0, 1, 10, 3]],
      chims  = [[14.4, 12.0, 22.1], [30.0, 12.0, 22.1]],
      plat   = [-8, 72.0, 12, 0.4],
      rooms  = [[0.0, 24.0, 3], [24.0, 12.0, 1], [36.0, 20.0, 0]]);
