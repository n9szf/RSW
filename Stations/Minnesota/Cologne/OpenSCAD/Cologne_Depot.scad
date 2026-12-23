// =====================================================================
//  MILWAUKEE ROAD - COLOGNE, MN DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the photograph.
//  Source: MPL MilwRoad 7430, ICC valuation photograph, 1918.
//  Rev 1 is kept as Notes/Cologne_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the town side, and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 3;   // the roof runs this far past the end walls (ESTIMATE)
depot(blocks = [[0, 56, 0, 24, 14.07, 0.52, 1, 3.6, 0]],
      pavs   = [],
      wins   = [[5.21, 1, 2.8, 6.3, 4], [6.08, 0, 2.8, 6.3, 4], [22.61, 0, 2.8, 6.3, 4], [7.2, 2, 2.8, 6.3, 4], [16.8, 2, 2.8, 6.3, 4], [12, 3, 4, 2, 7.6]],
      doors  = [[14.36, 1, 3, 7.4, 0], [39.68, 1, 6, 7.7, 2], [39.68, 0, 6, 7.7, 2]],
      bays   = [[22.61, 1, 9, 2.8]],
      chims  = [[17.36, 12, 23.71]],
      plat   = [-6, 70, 12, 0.6],
      rooms  = [[0, 17.36, 0], [17.36, 10.5, 1], [27.86, 28.14, 3]]);
