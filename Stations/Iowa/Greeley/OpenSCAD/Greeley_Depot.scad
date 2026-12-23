// =====================================================================
//  MILWAUKEE ROAD - GREELEY, IA DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.  Built: unknown.
//  Plan: none found; shape from the photograph.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 3;   // the roof runs past the end walls (photograph or usual practice; ESTIMATE)
depot(blocks = [[0, 60, 0, 24, 14.07, 0.52, 1, 3.6, 0]],
      pavs   = [],
      wins   = [[5.58, 1, 2.8, 6.3, 4], [6.51, 0, 2.8, 6.3, 4], [23.85, 0, 2.8, 6.3, 4], [11.08, 1, 2.8, 6.3, 4], [7.2, 2, 2.8, 6.3, 4], [16.8, 2, 2.8, 6.3, 4], [12, 3, 4, 2, 7.6]],
      doors  = [[15.6, 1, 3, 7.4, 0], [42.08, 1, 6, 7.7, 2], [42.08, 0, 6, 7.7, 2]],
      bays   = [[23.85, 1, 9, 2.8]],
      chims  = [[18.6, 12, 23.71]],
      plat   = [-6, 74, 12, 0.6],
      rooms  = [[0, 18.6, 0], [18.6, 10.5, 1], [29.1, 30.9, 3]]);
