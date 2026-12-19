// =====================================================================
//  MILWAUKEE ROAD - PIPESTONE, MN DEPOT (between 1892 and 1898 (replaced a small two-storey depot))
//  Rib Side Works, nightly buildings 2026-12-18.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: unknown; 1.5 storeys at the east end, 1 storey at the west
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 64 x 24 ft (30 ft 1.5-storey east part, 34 ft 1-storey west part), heights, gable roofs, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 30, 0, 24, 16, 0.55, 1, 2.5, 0], [30, 34, 0, 24, 12.5, 0.5, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[4.5, 0, 2.8, 5.5, 3.0], [4.5, 1, 2.8, 5.5, 3.0], [13.5, 0, 2.8, 5.5, 3.0], [13.5, 1, 2.8, 5.5, 3.0], [24.0, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[4, 1, 3.5, 8, 0], [4, 0, 3.5, 8, 0], [36.0, 1, 6, 8, 1], [36.0, 0, 6, 8, 1], [53.0, 1, 8, 8, 2], [53.0, 0, 8, 8, 2]],
      bays   = [[24.0, 1, 10, 3]],
      chims  = [[9.0, 12.0, 24.5], [24.0, 12.0, 24.5]],
      plat   = [-8, 80, 12, 0.4],
      rooms  = [[0, 18, 0], [18, 12, 1], [30, 12, 2], [42, 22, 3]]);
