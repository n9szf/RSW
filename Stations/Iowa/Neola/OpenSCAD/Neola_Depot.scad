// =====================================================================
//  MILWAUKEE ROAD - NEOLA, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the photograph.
//  Source: University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 14254 (Iowa Heritage) https://www.iowaheritage.org/items/show/14254.
//  Rev 1 is kept as Notes/Neola_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours; whether this small building is the original depot (it looks like a late replacement).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 3;   // the roof runs this far past the end walls (ESTIMATE)
depot(blocks = [[0, 32, 0, 14, 12.45, 0.52, 1, 2.4, 0]],
      pavs   = [],
      wins   = [[28.7, 1, 2.8, 5.6, 3.8], [28.15, 0, 2.8, 5.6, 3.8], [16.5, 0, 2.8, 5.6, 3.8], [7, 3, 2.8, 5.6, 3.8], [7, 2, 4, 2, 7.6]],
      doors  = [[24, 1, 3, 7.4, 0], [6.96, 1, 5, 7.7, 2], [6.96, 0, 5, 7.7, 2]],
      bays   = [[16.5, 1, 7.5, 2.8]],
      chims  = [[21, 7, 19.49]],
      plat   = [-8, 46, 12, 0.6],
      rooms  = [[0, 12, 3], [12, 9, 1], [21, 11, 0]]);
