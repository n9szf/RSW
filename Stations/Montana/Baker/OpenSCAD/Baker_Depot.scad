// =====================================================================
//  MILWAUKEE ROAD - BAKER, MT DEPOT (unknown - town founded by the Milwaukee about 1908 on its Pacific Extension)
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found (master-list note pointing to 1919 album sheet 62 is wrong - that sheet is West Salem)
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 64 x 24 ft, plate 12.5 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0.0, 64.0, 0, 24.0, 12.5, 0.5, 0, 2.5, 0]],
      pavs   = [],
      wins   = [[4.7, 0, 2.8, 5.5, 3.0], [4.7, 1, 2.8, 5.5, 3.0], [14.0, 0, 2.8, 5.5, 3.0], [14.0, 1, 2.8, 5.5, 3.0], [24.6, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.0, 1, 3.5, 8, 0], [36.1, 1, 6, 8, 1], [36.1, 0, 6, 8, 1], [52.9, 1, 8, 8, 2], [52.9, 0, 8, 8, 2], [12.0, 3, 8, 8, 2]],
      bays   = [[24.6, 1, 10, 3]],
      chims  = [[11.2, 12.0, 21.5], [24.6, 12.0, 21.5]],
      plat   = [-8, 80.0, 12, 0.4],
      rooms  = [[0.0, 18.6, 0], [18.6, 12.0, 1], [30.6, 11.1, 2], [41.7, 22.3, 3]]);
