// =====================================================================
//  MILWAUKEE ROAD - SPAULDING, IL DEPOT
//  Rib Side Works, last batch with a 1940 population (86 stations), 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: guessed.  Built: unknown.
//  Plan: none found.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: Size, wall height, roof shape, material, every opening, room layout and colours are guesses.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
depot(blocks = [[0, 30, 0, 16, 11, 0.6, 1, 3, 0]],
      pavs   = [],
      wins   = [[7.75, 0, 2.8, 5.5, 3], [7.75, 1, 2.8, 5.5, 3], [24.6, 0, 2.8, 5.5, 3], [4.8, 2, 2.8, 5.5, 3], [11.2, 2, 2.8, 5.5, 3], [8, 3, 2.8, 2.5, 7]],
      doors  = [[16.2, 0, 3.5, 8, 0], [16.2, 1, 3.5, 8, 0]],
      bays   = [[24.6, 1, 9, 3]],
      chims  = [[9.6, 8, 19.3], [24.6, 8, 19.3]],
      plat   = [-8, 46, 12, 0.4],
      rooms  = [[0, 19.2, 0], [19.2, 10.8, 1]]);
