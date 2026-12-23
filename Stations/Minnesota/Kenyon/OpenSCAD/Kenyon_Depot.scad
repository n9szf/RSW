// =====================================================================
//  MILWAUKEE ROAD - KENYON, MN DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: date and basics documented, sizes guessed.  Built: December 1923.
//  Plan: none found.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: wall heights, every opening, the rooms and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 3;   // the roof runs past the end walls (photograph or usual practice; ESTIMATE)
depot(blocks = [[0, 82, 0, 24, 14.07, 0.52, 1, 3.6, 0]],
      pavs   = [],
      wins   = [[74.8, 1, 2.8, 6.3, 4], [73.6, 0, 2.8, 6.3, 4], [52.75, 0, 2.8, 6.3, 4], [69.3, 1, 2.8, 6.3, 4], [7.2, 3, 2.8, 6.3, 4], [16.8, 3, 2.8, 6.3, 4], [12, 2, 4, 2, 7.6]],
      doors  = [[61, 1, 3, 7.4, 0], [35.62, 1, 6, 7.7, 2], [11.88, 1, 6, 7.7, 2], [35.62, 0, 6, 7.7, 2]],
      bays   = [[52.75, 1, 9, 2.8]],
      chims  = [[58, 12, 23.71]],
      plat   = [-8, 96, 12, 0.6],
      rooms  = [[0, 47.5, 3], [47.5, 10.5, 1], [58, 24, 0]]);
