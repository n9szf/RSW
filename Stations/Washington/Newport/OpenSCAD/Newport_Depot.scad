// =====================================================================
//  MILWAUKEE ROAD - NEWPORT, WA DEPOT (1908 by the Idaho & Washington Northern (newspapers of April-May 1908 report it nearly finished); Milwaukee control from 1914, bought outright January 1916)
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found (I&WN, not a Milwaukee standard plan)
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 60 x 28 ft, plate 22 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0.0, 60.0, 0, 28.0, 22, 0.5, 0, 1.5, 2]],
      pavs   = [],
      wins   = [[6.0, 0, 2.8, 5.5, 3.0], [17.0, 0, 2.8, 5.5, 3.0], [17.0, 1, 2.8, 5.5, 3.0], [27.0, 0, 2.8, 5.5, 3.0], [27.0, 1, 2.8, 5.5, 3.0], [37.0, 0, 2.8, 5.5, 3.0], [37.0, 1, 2.8, 5.5, 3.0]],
      doors  = [[15.0, 1, 3.5, 8, 0], [51.0, 1, 6, 8, 1], [51.0, 0, 6, 8, 1]],
      bays   = [[6.0, 1, 10, 3]],
      chims  = [[7.2, 14.0, 32.0]],
      plat   = [-8, 76.0, 12, 0.4],
      rooms  = [[0.0, 12.0, 1], [12.0, 30.0, 0], [42.0, 18.0, 2]]);
