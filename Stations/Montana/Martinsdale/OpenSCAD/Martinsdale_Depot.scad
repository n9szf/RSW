// =====================================================================
//  MILWAUKEE ROAD - MARTINSDALE, MT DEPOT (first decade of the 1900s (exact year unknown))
//  Rib Side Works, nightly buildings 2026-12-18.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: company standard combination passenger and freight depot, standard privy just east (Van West)
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 60 x 24 ft, plate 13 ft, gable roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE (combination depot, no plan).
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 60, 0, 24, 13, 0.45, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[8.1, 0, 2.8, 5.5, 3.0], [8.1, 1, 2.8, 5.5, 3.0], [13.5, 0, 2.8, 5.5, 3.0], [13.5, 1, 2.8, 5.5, 3.0], [23.0, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[4, 1, 3.5, 8, 0], [4, 0, 3.5, 8, 0], [44.0, 1, 8, 8, 2], [44.0, 0, 8, 8, 2]],
      bays   = [[23.0, 1, 10, 3]],
      chims  = [[9.0, 12.0, 20.9], [23.0, 12.0, 20.9]],
      plat   = [-8, 76, 12, 0.4],
      rooms  = [[0, 18, 0], [18, 10, 1], [28, 32, 3]]);
