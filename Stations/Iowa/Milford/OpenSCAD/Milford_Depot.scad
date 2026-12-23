// =====================================================================
//  MILWAUKEE ROAD - MILFORD, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the photograph.
//  Source: University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 13360 (Iowa Heritage) https://www.iowaheritage.org/items/show/13360.
//  Rev 1 is kept as Notes/Milford_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 3;   // the roof runs this far past the end walls (ESTIMATE)
depot(blocks = [[0, 60, 0, 24, 14.07, 0.52, 1, 3.6, 0]],
      pavs   = [],
      wins   = [[54.42, 1, 2.8, 6.3, 4], [53.49, 0, 2.8, 6.3, 4], [36.15, 0, 2.8, 6.3, 4], [48.92, 1, 2.8, 6.3, 4], [12, 2, 4, 2, 7.6], [5.76, 3, 2.8, 6.3, 4], [18.24, 3, 2.8, 6.3, 4]],
      doors  = [[44.4, 1, 3, 7.4, 0], [17.92, 1, 6, 7.7, 2], [17.92, 0, 6, 7.7, 2], [12, 3, 3.2, 7.4, 0]],
      bays   = [[36.15, 1, 9, 2.8]],
      chims  = [[41.4, 12, 23.71]],
      plat   = [-8, 74, 12, 0.6],
      rooms  = [[0, 30.9, 3], [30.9, 10.5, 1], [41.4, 18.6, 0]]);
