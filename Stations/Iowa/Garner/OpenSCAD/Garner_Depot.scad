// =====================================================================
//  MILWAUKEE ROAD - GARNER, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the photograph.
//  Source: University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 13101 (Iowa Heritage) https://www.iowaheritage.org/items/show/13101; University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 13081 (Iowa Heritage) https://www.iowaheritage.org/items/show/13081.
//  Rev 1 is kept as Notes/Garner_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 42, 0, 24, 14.07, 0.52, 0, 3.6, 0]],
      pavs   = [],
      wins   = [[38.09, 1, 2.8, 6.3, 4], [37.44, 0, 2.8, 6.3, 4], [24.48, 0, 2.8, 6.3, 4], [7.2, 3, 2.8, 6.3, 4], [16.8, 3, 2.8, 6.3, 4], [12, 2, 4, 2, 7.6]],
      doors  = [[31.98, 1, 3, 7.4, 0], [11.59, 1, 6, 7.7, 2], [11.59, 0, 6, 7.7, 2]],
      bays   = [[24.48, 1, 7.5, 2.8]],
      chims  = [[28.98, 12, 23.71]],
      plat   = [-8, 56, 12, 0.6],
      rooms  = [[0, 19.98, 3], [19.98, 9, 1], [28.98, 13.02, 0]]);
