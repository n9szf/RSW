// =====================================================================
//  MILWAUKEE ROAD - HAYESVILLE, IA DEPOT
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
depot(blocks = [[0, 50, 0, 20, 14.07, 0.52, 1, 3.6, 0]],
      pavs   = [],
      wins   = [[45.35, 1, 2.8, 6.3, 4], [44.58, 0, 2.8, 6.3, 4], [29.25, 0, 2.8, 6.3, 4], [10, 3, 2.8, 6.3, 4], [10, 2, 4, 2, 7.6]],
      doors  = [[37.5, 1, 3, 7.4, 0], [13.92, 1, 6, 7.7, 2], [13.92, 0, 6, 7.7, 2]],
      bays   = [[29.25, 1, 9, 2.8]],
      chims  = [[34.5, 10, 22.67]],
      plat   = [-8, 64, 12, 0.6],
      rooms  = [[0, 24, 3], [24, 10.5, 1], [34.5, 15.5, 0]]);
