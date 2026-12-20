// =====================================================================
//  MILWAUKEE ROAD - MAZOMANIE, WI DEPOT (1857 by the Milwaukee & Mississippi RR, after a fire destroyed the first depot that year; remodelled 1880, shortened 1943)
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found (Milwaukee & Mississippi RR, pre-standard plan; Greek Revival)
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 50 x 24 ft, plate 20 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: description.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0.0, 50.0, 0, 24.0, 20, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[8.7, 0, 2.8, 5.5, 3.0], [8.7, 1, 2.8, 5.5, 3.0], [23.3, 1, 2.8, 5.5, 3.0], [23.3, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.0, 1, 3.5, 8, 0], [39.6, 1, 8, 8, 2], [39.6, 0, 8, 8, 2], [12.0, 3, 8, 8, 2]],
      bays   = [],
      chims  = [[10.4, 12.0, 29.6], [23.3, 12.0, 29.6]],
      plat   = [-8, 66.0, 12, 0.4],
      rooms  = [[0.0, 17.3, 0], [17.3, 12.0, 1], [29.3, 20.7, 3]]);
