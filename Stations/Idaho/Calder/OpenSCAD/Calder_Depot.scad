// =====================================================================
//  MILWAUKEE ROAD - CALDER, ID DEPOT (probably about 1909-11 with the Pacific Extension along the St. Joe (not confirmed))
//  Rib Side Works, nightly buildings 2026-12-19 (evening run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found - probably a small standard frame Pacific Extension depot (ESTIMATE)
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: (size 40 x 20 ft ESTIMATE) plate 12.5 ft, roof, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: default Milwaukee Road light gray body, dark gray trim (no colour photo found)
depot(blocks = [[0.0, 40.0, 0, 20.0, 12.5, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[21.5, 0, 2.8, 5.5, 3.0], [32.5, 0, 2.8, 5.5, 3.0], [32.5, 1, 2.8, 5.5, 3.0], [6.0, 2, 2.8, 5.5, 3.0], [14.0, 2, 2.8, 5.5, 3.0]],
      doors  = [[9.0, 1, 8, 8, 2], [9.0, 0, 8, 8, 2], [28.5, 1, 3.5, 8, 0], [28.5, 0, 3.5, 8, 0]],
      bays   = [],
      chims  = [[21.5, 10.0, 21.0], [32.5, 10.0, 21.0]],
      plat   = [-8, 56.0, 12, 0.4],
      rooms  = [[0.0, 18.0, 3], [18.0, 7.0, 1], [25.0, 15.0, 0]]);
