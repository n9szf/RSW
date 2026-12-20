// =====================================================================
//  MILWAUKEE ROAD - MINERAL POINT, WI DEPOT (1856-57 (Mineral Point Railroad; first train 17 June 1857))
//  Rib Side Works, nightly buildings 2026-12-19 (evening run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found - built by Cornish stonemasons John Toay and Philip Allen for the Mineral Point Railroad
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: (size 60 x 24 ft ESTIMATE) plate 20.0 ft, roof, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: native limestone (colour from the sources), dark gray trim
depot(blocks = [[0.0, 60.0, 0, 24.0, 20.0, 0.55, 1, 2.5, 3]],
      pavs   = [],
      wins   = [[7.3, 0, 2.8, 5.5, 3.0], [7.3, 1, 2.8, 5.5, 3.0], [14.7, 0, 2.8, 5.5, 3.0], [14.7, 1, 2.8, 5.5, 3.0], [27.5, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0], [6, 0, 2.6, 4.5, 12.0], [6, 1, 2.6, 4.5, 12.0], [18, 0, 2.6, 4.5, 12.0], [18, 1, 2.6, 4.5, 12.0], [30, 0, 2.6, 4.5, 12.0], [30, 1, 2.6, 4.5, 12.0], [42, 0, 2.6, 4.5, 12.0], [42, 1, 2.6, 4.5, 12.0], [54, 0, 2.6, 4.5, 12.0], [54, 1, 2.6, 4.5, 12.0]],
      doors  = [[3.5, 1, 3.5, 8, 0], [3.5, 0, 3.5, 8, 0], [46.5, 1, 8, 8, 2], [46.5, 0, 8, 8, 2]],
      bays   = [],
      chims  = [[11.0, 12.0, 29.6], [27.5, 12.0, 29.6]],
      plat   = [-8, 76.0, 12, 0.4],
      rooms  = [[0.0, 22.0, 0], [22.0, 11.0, 1], [33.0, 27.0, 3]]);
