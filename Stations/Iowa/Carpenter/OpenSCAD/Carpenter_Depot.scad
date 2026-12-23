// =====================================================================
//  MILWAUKEE ROAD - CARPENTER, IA DEPOT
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
depot(blocks = [[0, 36, 0, 16, 12.45, 0.52, 1, 2.4, 0]],
      pavs   = [],
      wins   = [[32.65, 1, 2.8, 5.6, 3.8], [32.09, 0, 2.8, 5.6, 3.8], [20.34, 0, 2.8, 5.6, 3.8], [4.8, 3, 2.8, 5.6, 3.8], [11.2, 3, 2.8, 5.6, 3.8]],
      doors  = [[27.84, 1, 3, 7.4, 0], [9.19, 1, 5, 7.7, 2], [9.19, 0, 5, 7.7, 2], [8, 2, 4.5, 7.7, 2]],
      bays   = [[20.34, 1, 7.5, 2.8]],
      chims  = [[24.84, 8, 20.01]],
      plat   = [-8, 50, 12, 0.6],
      rooms  = [[0, 15.84, 3], [15.84, 9, 1], [24.84, 11.16, 0]]);
