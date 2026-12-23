// =====================================================================
//  MILWAUKEE ROAD - BROWNTON, MN DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.  Built: unknown (standing in 1918).
//  Plan: none found; shape from the photograph.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size (worked out by eye from one photograph); the curved window tops, the round window and the two kinds of boards left off; town side, far end and rooms guessed.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 72, 0, 24, 13.9, 0.58, 1, 3.6, 0]],
      pavs   = [],
      wins   = [[68, 1, 2.8, 6.3, 3.9], [37, 1, 2.8, 6.3, 3.9], [5, 1, 2.4, 2, 3.2], [67, 0, 2.8, 6.3, 3.9], [53.5, 0, 2.8, 6.3, 3.9], [40, 0, 2.8, 6.3, 3.9], [7, 3, 2.8, 6.3, 3.9], [17, 3, 2.8, 6.3, 3.9]],
      doors  = [[62.5, 1, 3, 7.4, 0], [43.5, 1, 3, 7.4, 0], [27.5, 1, 6.5, 7.7, 2], [27.5, 0, 6.5, 7.7, 2], [13, 2, 5.5, 7.7, 2]],
      bays   = [[53.2, 1, 10, 3]],
      chims  = [[48.4, 12, 24.4], [35, 12, 24.4]],
      plat   = [-8, 86, 14, 0.5],
      rooms  = [[0, 34.4, 3], [34.4, 14, 4], [48.4, 10, 1], [58.4, 13.6, 0]]);
