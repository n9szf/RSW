// =====================================================================
//  MILWAUKEE ROAD - FARMERSBURG, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the photograph.
//  Source: University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 12908 (Iowa Heritage) https://www.iowaheritage.org/items/show/12908.
//  Rev 1 is kept as Notes/Farmersburg_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 3;   // the roof runs this far past the end walls (ESTIMATE)
depot(blocks = [[0, 48, 0, 20, 14.07, 0.52, 1, 3.6, 0]],
      pavs   = [],
      wins   = [[43.54, 1, 2.8, 6.3, 4], [42.79, 0, 2.8, 6.3, 4], [27.87, 0, 2.8, 6.3, 4], [10, 3, 2.8, 6.3, 4], [10, 2, 4, 2, 7.6]],
      doors  = [[36.12, 1, 3, 7.4, 0], [13.12, 1, 6, 7.7, 2], [13.12, 0, 6, 7.7, 2]],
      bays   = [[27.87, 1, 9, 2.8]],
      chims  = [[33.12, 10, 22.67]],
      plat   = [-8, 62, 12, 0.6],
      rooms  = [[0, 22.62, 3], [22.62, 10.5, 1], [33.12, 14.88, 0]]);
