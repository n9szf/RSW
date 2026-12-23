// =====================================================================
//  MILWAUKEE ROAD - NORA SPRINGS, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the photograph.
//  Source: University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 13762 (Iowa Heritage) https://www.iowaheritage.org/items/show/13762.
//  Rev 1 is kept as Notes/Nora_Springs_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 3;   // the roof runs this far past the end walls (ESTIMATE)
depot(blocks = [[0, 72, 0, 24, 14.07, 0.52, 1, 3.6, 0]],
      pavs   = [],
      wins   = [[65.3, 1, 2.8, 6.3, 4], [64.19, 0, 2.8, 6.3, 4], [44.43, 0, 2.8, 6.3, 4], [59.8, 1, 2.8, 6.3, 4], [7.2, 3, 2.8, 6.3, 4], [16.8, 3, 2.8, 6.3, 4]],
      doors  = [[52.68, 1, 3, 7.4, 0], [22.72, 1, 6, 7.7, 2], [22.72, 0, 6, 7.7, 2], [12, 2, 6, 7.7, 2]],
      bays   = [[44.43, 1, 9, 2.8]],
      chims  = [[49.68, 12, 23.71]],
      plat   = [-8, 86, 12, 0.6],
      rooms  = [[0, 39.18, 3], [39.18, 10.5, 1], [49.68, 22.32, 0]]);
