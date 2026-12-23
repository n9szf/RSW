// =====================================================================
//  MILWAUKEE ROAD - ITASCA, IL DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: date and basics documented, sizes guessed.  Built: 1873.
//  Plan: none found.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: size, wall heights, every opening, the rooms and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 3;   // the roof runs past the end walls (photograph or usual practice; ESTIMATE)
depot(blocks = [[0, 40, 0, 20, 14.07, 0.52, 1, 3.6, 0]],
      pavs   = [],
      wins   = [[36.28, 1, 2.8, 6.3, 4], [35.66, 0, 2.8, 6.3, 4], [23.1, 0, 2.8, 6.3, 4], [6, 3, 2.8, 6.3, 4], [14, 3, 2.8, 6.3, 4], [10, 2, 4, 2, 7.6]],
      doors  = [[30.6, 1, 3, 7.4, 0], [10.79, 1, 6, 7.7, 2], [10.79, 0, 6, 7.7, 2]],
      bays   = [[23.1, 1, 7.5, 2.8]],
      chims  = [[27.6, 10, 22.67]],
      plat   = [-8, 54, 12, 0.6],
      rooms  = [[0, 18.6, 3], [18.6, 9, 1], [27.6, 12.4, 0]]);
