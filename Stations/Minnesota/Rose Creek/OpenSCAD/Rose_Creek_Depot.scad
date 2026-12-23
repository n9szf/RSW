// =====================================================================
//  MILWAUKEE ROAD - ROSE CREEK, MN DEPOT
//  Rib Side Works, last batch with a 1940 population (86 stations), 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: date and basics documented, sizes guessed.  Built: 1878.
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
depot(blocks = [[0, 56, 0, 24, 13.3, 0.6, 1, 3, 0]],
      pavs   = [],
      wins   = [[4.87, 0, 2.8, 5.5, 4], [4.87, 1, 2.8, 5.5, 4], [18.94, 0, 2.8, 5.5, 4], [31.89, 0, 2.8, 5.5, 4], [31.89, 1, 2.8, 5.5, 4], [7.2, 2, 2.8, 5.5, 4], [16.8, 2, 2.8, 5.5, 4], [12, 3, 2.8, 2.5, 7]],
      doors  = [[10.44, 0, 3.5, 8, 0], [10.44, 1, 3.5, 8, 0], [27.44, 0, 3.5, 8, 0], [27.44, 1, 3.5, 8, 0], [45.82, 0, 8, 8, 2], [45.82, 1, 8, 8, 2]],
      bays   = [[18.94, 1, 9, 3]],
      chims  = [[6.72, 12, 24], [18.94, 12, 24]],
      plat   = [-8, 72, 12, 0.4],
      rooms  = [[0, 13.44, 0], [13.44, 11, 1], [24.44, 11.2, 4], [35.64, 20.36, 3]]);
