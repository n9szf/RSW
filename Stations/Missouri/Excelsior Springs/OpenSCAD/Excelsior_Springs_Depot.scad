// =====================================================================
//  MILWAUKEE ROAD - EXCELSIOR SPRINGS, MO DEPOT (1887 line opened; depot date unknown)
//  Rib Side Works, nightly buildings 2026-12-17.  FIRST SHAPE MODEL on the shared builder (no plan seen) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ERA: as built.
//  ESTIMATE: size 80 x 24 ft, plate 13 ft, bell-cast hip roof, every opening, room lengths, colours (default gray unless noted).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE (no plan or description found).
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// Chimneys raised 24 Dec 2026 (Tom) to about 3 ft above the nearby roof: ESTIMATE, no drawing. They ended at or below the roof.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 80, 0, 24, 13, 0.55, 3, 2.5, 0]],
      pavs   = [],
      wins   = [[7.0, 0, 2.8, 5.5, 3.0], [7.0, 1, 2.8, 5.5, 3.0], [18, 0, 2.8, 5.5, 3.0], [28, 0, 2.8, 5.5, 3.0], [18, 1, 2.8, 5.5, 3.0], [28, 1, 2.8, 5.5, 3.0], [38.0, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[50.0, 1, 6, 8, 1], [50.0, 0, 6, 8, 1], [68.0, 1, 8, 8, 2], [68.0, 0, 8, 8, 2], [23.0, 1, 3.5, 8, 0], [23.0, 0, 3.5, 8, 0]],
      bays   = [[38.0, 1, 10, 3]],
      chims  = [[23.0, 12.0, 26], [38.0, 12.0, 26]],
      plat   = [-8, 96, 12, 0.4],
      rooms  = [[0, 14, 4], [14, 18, 0], [32, 12, 1], [44, 12, 2], [56, 24, 3]]);
