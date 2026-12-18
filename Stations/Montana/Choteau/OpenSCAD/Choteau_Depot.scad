// =====================================================================
//  MILWAUKEE ROAD - CHOTEAU, MT DEPOT (probably about 1913-14, when the Milwaukee laid its Great Falls - Chot)
//  Rib Side Works, nightly buildings 2026-12-17.  FIRST SHAPE MODEL on the shared builder (no plan seen) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ERA: as built.
//  ESTIMATE: size 48 x 24 ft, plate 12 ft, gable roof, every opening, room lengths, colours (default gray unless noted).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE (no plan or description found).
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 48, 0, 24, 12, 0.6, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[4, 0, 2.8, 5.5, 3.0], [14, 0, 2.8, 5.5, 3.0], [4, 1, 2.8, 5.5, 3.0], [14, 1, 2.8, 5.5, 3.0], [23.0, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[38.0, 1, 8, 8, 2], [38.0, 0, 8, 8, 2], [9.0, 1, 3.5, 8, 0], [9.0, 0, 3.5, 8, 0]],
      bays   = [[23.0, 1, 10, 3]],
      chims  = [[9.0, 12.0, 21.7], [23.0, 12.0, 21.7]],
      plat   = [-8, 64, 12, 0.4],
      rooms  = [[0, 18, 0], [18, 10, 1], [28, 20, 3]]);
