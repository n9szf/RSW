// =====================================================================
//  MILWAUKEE ROAD - CHANHASSEN, MN DEPOT
//  Rib Side Works, last batch with a 1940 population (86 stations), 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: date and basics documented, sizes guessed.  Built: 1882.
//  Plan: none found.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: Size, wall height, roof shape, every opening, room layout and colours are guesses.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
depot(blocks = [[0, 28, 0, 16, 11, 0.6, 1, 3, 0]],
      pavs   = [],
      wins   = [[7.11, 0, 2.8, 5.5, 4], [7.11, 1, 2.8, 5.5, 4], [22.96, 0, 2.8, 5.5, 4], [4.8, 2, 2.8, 5.5, 4], [11.2, 2, 2.8, 5.5, 4], [8, 3, 2.8, 2.5, 7]],
      doors  = [[14.92, 0, 3.5, 8, 0], [14.92, 1, 3.5, 8, 0]],
      bays   = [[22.96, 1, 9, 3]],
      chims  = [[8.96, 8, 19.3], [22.96, 8, 19.3]],
      plat   = [-8, 44, 12, 0.4],
      rooms  = [[0, 17.92, 0], [17.92, 10.08, 1]]);
