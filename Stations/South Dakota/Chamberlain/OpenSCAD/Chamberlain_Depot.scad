// =====================================================================
//  MILWAUKEE ROAD - CHAMBERLAIN, SD DEPOT (unknown (railroad reached the town 1882))
//  Rib Side Works, nightly buildings 2026-12-18.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: unknown
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 72 x 24 ft, plate 13 ft, hip roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 72, 0, 24, 13, 0.5, 0, 2.5, 0]],
      pavs   = [],
      wins   = [[5.5, 0, 2.8, 5.5, 3.0], [5.5, 1, 2.8, 5.5, 3.0], [16.5, 0, 2.8, 5.5, 3.0], [16.5, 1, 2.8, 5.5, 3.0], [28.0, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[4, 1, 3.5, 8, 0], [4, 0, 3.5, 8, 0], [41.0, 1, 6, 8, 1], [41.0, 0, 6, 8, 1], [60.0, 1, 8, 8, 2], [60.0, 0, 8, 8, 2]],
      bays   = [[28.0, 1, 10, 3]],
      chims  = [[11.0, 12.0, 21.5], [28.0, 12.0, 21.5]],
      plat   = [-8, 88, 12, 0.4],
      rooms  = [[0, 22, 0], [22, 12, 1], [34, 14, 2], [48, 24, 3]]);
