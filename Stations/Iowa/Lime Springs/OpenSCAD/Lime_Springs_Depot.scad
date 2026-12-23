// =====================================================================
//  MILWAUKEE ROAD - LIME SPRINGS, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the photograph.
//  Source: University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 13256 (Iowa Heritage) https://www.iowaheritage.org/items/show/13256.
//  Rev 1 is kept as Notes/Lime_Springs_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 3;   // the roof runs this far past the end walls (ESTIMATE)
depot(blocks = [[0, 66, 0, 26, 14.07, 0.52, 1, 3.6, 0]],
      pavs   = [],
      wins   = [[59.86, 1, 2.8, 6.3, 4], [58.84, 0, 2.8, 6.3, 4], [40.29, 0, 2.8, 6.3, 4], [54.36, 1, 2.8, 6.3, 4], [13, 2, 4, 2, 7.6], [6.24, 3, 2.8, 6.3, 4], [19.76, 3, 2.8, 6.3, 4]],
      doors  = [[48.54, 1, 3, 7.4, 0], [20.32, 1, 6, 7.7, 2], [20.32, 0, 6, 7.7, 2], [13, 3, 3.2, 7.4, 0]],
      bays   = [[40.29, 1, 9, 2.8]],
      chims  = [[45.54, 13, 24.23]],
      plat   = [-8, 80, 12, 0.6],
      rooms  = [[0, 35.04, 3], [35.04, 10.5, 1], [45.54, 20.46, 0]]);
