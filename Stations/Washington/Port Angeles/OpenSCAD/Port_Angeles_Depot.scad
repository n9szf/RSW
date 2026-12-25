// =====================================================================
//  MILWAUKEE ROAD - PORT ANGELES, WA DEPOT (about 1913-14, for the Seattle, Port Angeles & Lake Crescent / Seattle, Port Angeles & Western (Milwaukee-controlled); line opened 21 July 1914)
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 72 x 24 ft, plate 12.5 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0.0, 72.0, 0, 24.0, 12.5, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[5.3, 0, 2.8, 5.5, 3.0], [7.1, 1, 2.8, 5.5, 3.0], [16.0, 0, 2.8, 5.5, 3.0], [16.0, 1, 2.8, 5.5, 3.0], [27.4, 1, 2.8, 5.5, 3.0], [27.4, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.0, 1, 3.5, 8, 0], [39.9, 1, 6, 8, 1], [39.9, 0, 6, 8, 1], [59.1, 1, 8, 8, 2], [59.1, 0, 8, 8, 2], [12.0, 3, 8, 8, 2]],
      bays   = [],
      chims  = [[12.8, 12.0, 22.1], [27.4, 12.0, 22.1]],
      plat   = [-8, 88.0, 12, 0.4],
      rooms  = [[0.0, 21.4, 0], [21.4, 12.0, 1], [33.4, 12.9, 2], [46.3, 25.7, 3]]);
