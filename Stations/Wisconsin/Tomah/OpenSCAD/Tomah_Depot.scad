// =====================================================================
//  MILWAUKEE ROAD - TOMAH, WI DEPOT (about 1903 (railfan caption '1903 built'; Amtrak and Wikipedia say early 1900s; MPL holds a 1919 ICC valuation photo))
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found (wood depot described as typical of Milwaukee design of its period)
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 80 x 24 ft, plate 12.5 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0.0, 80.0, 0, 24.0, 12.5, 0.5, 0, 2.5, 0]],
      pavs   = [],
      wins   = [[5.3, 0, 2.8, 5.5, 3.0], [5.3, 1, 2.8, 5.5, 3.0], [15.9, 0, 2.8, 5.5, 3.0], [15.9, 1, 2.8, 5.5, 3.0], [26.6, 0, 2.8, 5.5, 3.0], [26.6, 1, 2.8, 5.5, 3.0], [37.2, 0, 2.8, 5.5, 3.0], [37.2, 1, 2.8, 5.5, 3.0], [48.5, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.0, 1, 3.5, 8, 0], [67.2, 1, 6, 8, 1], [67.2, 0, 6, 8, 1]],
      bays   = [[48.5, 1, 10, 3]],
      chims  = [[25.5, 12.0, 21.5], [48.5, 12.0, 21.5]],
      plat   = [-8, 96.0, 12, 0.4],
      rooms  = [[0.0, 42.5, 0], [42.5, 12.0, 1], [54.5, 25.5, 2]]);
