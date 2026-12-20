// =====================================================================
//  MILWAUKEE ROAD - RAYMOND, WA DEPOT (about 1915 (Puget Sound & Willapa Harbor Ry, Milwaukee subsidiary; track into Raymond completed July 1915))
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 80 x 30 ft, plate 12.5 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0.0, 80.0, 0, 30.0, 12.5, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[6.1, 0, 2.8, 5.5, 3.0], [6.1, 1, 2.8, 5.5, 3.0], [18.2, 0, 2.8, 5.5, 3.0], [18.2, 1, 2.8, 5.5, 3.0], [30.3, 1, 2.8, 5.5, 3.0], [30.3, 0, 2.8, 5.5, 3.0], [43.6, 0, 2.8, 5.5, 3.0], [43.6, 1, 2.8, 5.5, 3.0], [9.0, 2, 2.8, 5.5, 3.0], [21.0, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.0, 1, 3.5, 8, 0], [39.3, 1, 3.5, 8, 0], [65.5, 1, 8, 8, 2], [65.5, 0, 8, 8, 2], [15.0, 3, 8, 8, 2]],
      bays   = [],
      chims  = [[14.6, 15.0, 23.8], [30.3, 15.0, 23.8]],
      plat   = [-8, 96.0, 12, 0.4],
      rooms  = [[0.0, 24.3, 0], [24.3, 12.0, 1], [36.3, 14.6, 6], [50.9, 29.1, 3]]);
