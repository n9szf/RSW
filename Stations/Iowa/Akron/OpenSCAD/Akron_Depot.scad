// =====================================================================
//  MILWAUKEE ROAD - AKRON, IA DEPOT (unknown - town incorporated 1882 on the Milwaukee's Sioux City-Canton line along the Big Sioux)
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found - probably a Milwaukee standard frame combination depot
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 60 x 24 ft, plate 12.5 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0.0, 60.0, 0, 24.0, 12.5, 0.5, 0, 2.5, 0]],
      pavs   = [],
      wins   = [[5.5, 0, 2.8, 5.5, 3.0], [5.5, 1, 2.8, 5.5, 3.0], [16.4, 0, 2.8, 5.5, 3.0], [16.4, 1, 2.8, 5.5, 3.0], [27.8, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.0, 1, 3.5, 8, 0], [46.9, 1, 8, 8, 2], [46.9, 0, 8, 8, 2], [12.0, 3, 8, 8, 2]],
      bays   = [[27.8, 1, 10, 3]],
      chims  = [[13.1, 12.0, 21.5], [27.8, 12.0, 21.5]],
      plat   = [-8, 76.0, 12, 0.4],
      rooms  = [[0.0, 21.8, 0], [21.8, 12.0, 1], [33.8, 26.2, 3]]);
