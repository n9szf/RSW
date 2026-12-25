// =====================================================================
//  MILWAUKEE ROAD - WEBSTER, SD DEPOT (unknown - probably about 1880-81, when the Milwaukee built Big Stone City-Webster (1880) and the town was founded (1881))
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found - probably an early Milwaukee standard frame combination depot
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 64 x 24 ft, plate 12.5 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0.0, 64.0, 0, 24.0, 12.5, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[34.4, 0, 2.8, 5.5, 3.0], [46.3, 0, 2.8, 5.5, 3.0], [47.5, 1, 2.8, 5.5, 3.0], [58.1, 0, 2.8, 5.5, 3.0], [58.1, 1, 2.8, 5.5, 3.0], [7.199999999999999, 3, 2.8, 5.5, 3.0], [16.799999999999997, 3, 2.8, 5.5, 3.0]],
      doors  = [[14.2, 1, 8, 8, 2], [14.2, 0, 8, 8, 2], [43.4, 1, 3.5, 8, 0]],
      bays   = [[34.4, 1, 10, 3]],
      chims  = [[17.0, 12.0, 22.1], [34.4, 12.0, 22.1]],
      plat   = [-8, 80.0, 12, 0.4],
      rooms  = [[0.0, 28.4, 3], [28.4, 12.0, 1], [40.4, 23.6, 0]]);
