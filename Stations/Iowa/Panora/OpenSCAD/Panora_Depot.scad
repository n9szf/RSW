// =====================================================================
//  MILWAUKEE ROAD - PANORA, IA DEPOT (1902 or 1906)
//  Rib Side Works, nightly buildings 2026-12-16 (second run).  FIRST SHAPE MODEL on the shared builder (no plan found yet) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: separate waiting rooms for men and women (Raccoon Valley Radio).
//  ERA: as built.
//  ESTIMATE: size 56 x 24, plate 13 ft, roof form, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms rooms named in a source (men's and women's waiting rooms), order and lengths ESTIMATE:
//   women's waiting room 0-14 ft, waiting room 14-28 ft, agent's office 28-38 ft, freight room 38-56 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 56, 0, 24, 13, 0.55, 0, 2.5, 0]],
      pavs   = [],
      wins   = [[10.0, 0, 2.8, 5.5, 3.0], [10.0, 1, 2.8, 5.5, 3.0], [24.0, 0, 2.8, 5.5, 3.0], [24.0, 1, 2.8, 5.5, 3.0], [33.0, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[7.0, 1, 3.5, 8, 0], [7.0, 0, 3.5, 8, 0], [21.0, 1, 3.5, 8, 0], [21.0, 0, 3.5, 8, 0], [47.0, 1, 8, 8, 2], [47.0, 0, 8, 8, 2]],
      bays   = [[33.0, 1, 8, 3]],
      chims  = [[33.0, 12.0, 22.6], [7.0, 12.0, 22.6]],
      plat   = [-8, 72, 12, 0.4],
      rooms  = [[0, 14, 4], [14, 14, 0], [28, 10, 1], [38, 18, 3]]);
