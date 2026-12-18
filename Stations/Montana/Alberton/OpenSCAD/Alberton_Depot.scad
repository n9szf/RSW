// =====================================================================
//  MILWAUKEE ROAD - ALBERTON, MT DEPOT (1908 (NRHP nomination, Wikipedia))
//  Rib Side Works, nightly buildings 2026-12-17.  FIRST SHAPE MODEL on the shared builder (no plan seen) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ERA: as built.
//  ESTIMATE: size 64 x 24 ft, plate 13 ft, gable roof, every opening, room lengths, colours (default gray unless noted).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE (no plan or description found).
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: NRHP / current photos - light gray walls, dark gray trim (red-orange lower panels not drawn - ESTIMATE)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 64, 0, 24, 13, 0.6, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[4, 0, 2.8, 5.5, 3.0], [16, 0, 2.8, 5.5, 3.0], [4, 1, 2.8, 5.5, 3.0], [16, 1, 2.8, 5.5, 3.0], [26.0, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[37.0, 1, 6, 8, 1], [37.0, 0, 6, 8, 1], [53.0, 1, 8, 8, 2], [53.0, 0, 8, 8, 2], [10.0, 1, 3.5, 8, 0], [10.0, 0, 3.5, 8, 0]],
      bays   = [[26.0, 1, 10, 3]],
      chims  = [[10.0, 12.0, 22.7], [26.0, 12.0, 22.7]],
      plat   = [-8, 80, 12, 0.4],
      rooms  = [[0, 20, 0], [20, 12, 1], [32, 10, 2], [42, 22, 3]]);
