// =====================================================================
//  MILWAUKEE ROAD - AFTON, MN DEPOT
//  Rib Side Works, last batch with a 1940 population (86 stations), 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: date and basics documented, sizes guessed.  Built: 1883; a new depot was finished early in 1942.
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
depot(blocks = [[0, 48, 0, 22, 13.3, 0.6, 1, 3, 0]],
      pavs   = [],
      wins   = [[5.83, 0, 2.8, 5.5, 3], [5.83, 1, 2.8, 5.5, 3], [20.86, 0, 2.8, 5.5, 3], [6.6, 2, 2.8, 5.5, 3], [15.4, 2, 2.8, 5.5, 3], [11, 3, 2.8, 2.5, 7]],
      doors  = [[12.36, 0, 3.5, 8, 0], [12.36, 1, 3.5, 8, 0], [37.18, 0, 8, 8, 2], [37.18, 1, 8, 8, 2]],
      bays   = [[20.86, 1, 9, 3]],
      chims  = [[7.68, 11, 23.4], [20.86, 11, 23.4]],
      plat   = [-8, 64, 12, 0.4],
      rooms  = [[0, 15.36, 0], [15.36, 11, 1], [26.36, 21.64, 3]]);
