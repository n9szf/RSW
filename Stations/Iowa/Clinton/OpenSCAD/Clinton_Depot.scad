// =====================================================================
//  MILWAUKEE ROAD - CLINTON, IA DEPOT (unknown)
//  Rib Side Works, nightly buildings 2026-12-16 (second run).  FIRST SHAPE MODEL on the shared builder (no plan found yet) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: shared Burlington / Milwaukee "Union" depot in a photo of about 1920 (Railroad Town, Iowa DOT 2003).
//  ERA: as built.
//  ESTIMATE: size 96 x 28, plate 13 ft, roof form, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE:
//   waiting room 0-28 ft, women's waiting room 28-44 ft, agent's office 44-58 ft, baggage and express 58-76 ft, freight room 76-96 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 96, 0, 28, 13, 0.55, 0, 3, 0]],
      pavs   = [],
      wins   = [[4.67, 0, 2.8, 5.5, 3.0], [4.67, 1, 2.8, 5.5, 3.0], [11.0, 0, 2.8, 5.5, 3.0], [11.0, 1, 2.8, 5.5, 3.0], [23.33, 0, 2.8, 5.5, 3.0], [23.33, 1, 2.8, 5.5, 3.0], [32.0, 0, 2.8, 5.5, 3.0], [32.0, 1, 2.8, 5.5, 3.0], [40.0, 0, 2.8, 5.5, 3.0], [40.0, 1, 2.8, 5.5, 3.0], [51.0, 0, 2.8, 5.5, 3.0], [8.4, 2, 2.8, 5.5, 3.0], [19.599999999999998, 2, 2.8, 5.5, 3.0]],
      doors  = [[14.0, 1, 3.5, 8, 0], [14.0, 0, 3.5, 8, 0], [36.0, 1, 3.5, 8, 0], [36.0, 0, 3.5, 8, 0], [67.0, 1, 6, 8, 1], [67.0, 0, 6, 8, 1], [86.0, 1, 8, 8, 2], [86.0, 0, 8, 8, 2]],
      bays   = [[51.0, 1, 10, 3]],
      chims  = [[51.0, 14.0, 23.7], [14.0, 14.0, 23.7]],
      plat   = [-8, 112, 12, 0.4],
      rooms  = [[0, 28, 0], [28, 16, 4], [44, 14, 1], [58, 18, 2], [76, 20, 3]]);
