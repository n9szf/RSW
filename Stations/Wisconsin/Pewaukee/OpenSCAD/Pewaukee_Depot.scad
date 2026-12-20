// =====================================================================
//  MILWAUKEE ROAD - PEWAUKEE, WI DEPOT (unknown - line opened 1855; ICC valuation photos 1921)
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found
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
      wins   = [[5.0, 0, 2.8, 5.5, 3.0], [5.0, 1, 2.8, 5.5, 3.0], [15.0, 0, 2.8, 5.5, 3.0], [15.0, 1, 2.8, 5.5, 3.0], [25.0, 0, 2.8, 5.5, 3.0], [25.0, 1, 2.8, 5.5, 3.0], [36.0, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.0, 1, 3.5, 8, 0], [51.0, 1, 6, 8, 1], [51.0, 0, 6, 8, 1]],
      bays   = [[36.0, 1, 10, 3]],
      chims  = [[18.0, 12.0, 21.5], [36.0, 12.0, 21.5]],
      plat   = [-8, 76.0, 12, 0.4],
      rooms  = [[0.0, 30.0, 0], [30.0, 12.0, 1], [42.0, 18.0, 2]]);
