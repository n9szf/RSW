// =====================================================================
//  MILWAUKEE ROAD - LAVINA, MT DEPOT (about 1907-08 (first train at the new depot 16 Feb 1908))
//  Rib Side Works, nightly buildings 2026-12-19.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found (MPL items listed in README not seen)
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 48 x 24 ft, plate 13 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 48, 0, 24, 13, 0.45, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[7.6, 0, 2.8, 5.5, 3.0], [7.6, 1, 2.8, 5.5, 3.0], [13.5, 0, 2.8, 5.5, 3.0], [13.5, 1, 2.8, 5.5, 3.0], [23.0, 0, 2.8, 5.5, 3.0], [45, 0, 2.8, 4.5, 4.0], [6.0, 2, 2.8, 5.5, 3.0], [18.0, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.5, 1, 3.5, 8, 0], [3.5, 0, 3.5, 8, 0], [38.0, 1, 8, 8, 2], [38.0, 0, 8, 8, 2]],
      bays   = [[23.0, 1, 10, 3]],
      chims  = [[23.0, 12.0, 20.4], [9.0, 12.0, 20.4]],
      plat   = [-8, 64, 12, 0.4],
      rooms  = [[0, 18, 0], [18, 10, 1], [28, 20, 3]]);
