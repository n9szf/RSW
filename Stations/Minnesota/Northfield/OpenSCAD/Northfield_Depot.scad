// =====================================================================
//  MILWAUKEE ROAD - NORTHFIELD, MN DEPOT (1888 (after the April 1888 fire; some say 1889))
//  Rib Side Works, nightly buildings 2026-12-18.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: unknown standard; joint Milwaukee and Rock Island; brick, wide overhanging roof
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 64 x 24 ft, plate 13 ft, hip roof, every opening, room lengths, colours (default brick).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: room LIST from Carleton campus history and KYMN (men's and women's waiting rooms, office in the bay, baggage room); order and sizes ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 64, 0, 24, 13, 0.5, 0, 6, 2]],
      pavs   = [],
      wins   = [[4.5, 0, 2.8, 5.5, 3.0], [4.5, 1, 2.8, 5.5, 3.0], [13.5, 0, 2.8, 5.5, 3.0], [13.5, 1, 2.8, 5.5, 3.0], [24.0, 0, 2.8, 5.5, 3.0], [34.0, 0, 2.8, 5.5, 3.0], [34.0, 1, 2.8, 5.5, 3.0], [42.0, 0, 2.8, 5.5, 3.0], [42.0, 1, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[4, 1, 3.5, 8, 0], [4, 0, 3.5, 8, 0], [34, 1, 3.5, 8, 0], [34, 0, 3.5, 8, 0], [55.0, 1, 6, 8, 1], [55.0, 0, 6, 8, 1]],
      bays   = [[24.0, 1, 10, 3]],
      chims  = [[9.0, 12.0, 21.5], [24.0, 12.0, 21.5]],
      plat   = [-8, 80, 12, 0.4],
      rooms  = [[0, 18, 0], [18, 12, 1], [30, 16, 4], [46, 18, 2]]);
