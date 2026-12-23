// =====================================================================
//  MILWAUKEE ROAD - NEW ENGLAND, ND DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.
//  Plan: drawings B-761 and B-762, Faith and New England, October 1910 (MPL MilwRoad 8507-8509).
//  Source: MPL MilwRoad 8507-8509, drawings B-761 and B-762, Faith and New England, October 1910 (company drawing, private reference).
//  Rev 1 is kept as Notes/New_England_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: the office bay is square on the drawing and slanted here; the band of upright boards along the bottom and the shingled gables left off; the agent's four rooms drawn as one; colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 5.4;   // the roof runs this far past the end walls (drawing)
depot(blocks = [[0, 118, 0, 26, 12.3, 0.538, 1, 3, 0]],
      pavs   = [],
      wins   = [[110.9, 1, 2.8, 6.4, 3.4], [81.1, 1, 2.8, 6.4, 3.4], [74.3, 1, 2.8, 6.4, 3.4], [111.5, 0, 2.8, 6.4, 3.4], [102.5, 0, 2.8, 6.4, 3.4], [94, 0, 2.8, 6.4, 3.4], [80.5, 0, 2.8, 6.4, 3.4], [72, 0, 2.8, 6.4, 3.4], [7.6, 3, 2.8, 6.4, 3.4], [18, 3, 2.8, 6.4, 3.4], [13, 2, 6, 2, 7.6]],
      doors  = [[102.3, 1, 3, 7.4, 0], [42.8, 1, 6.6, 7.7, 1], [18.4, 1, 6.3, 7.7, 1], [66.4, 0, 3, 7.4, 0], [41.1, 0, 6.6, 7.7, 1], [15, 0, 6.3, 7.7, 1]],
      bays   = [[91, 1, 9.3, 3]],
      chims  = [[98.4, 13, 23.5], [70.5, 13, 23.5]],
      plat   = [-6, 130, 16, 0.6],
      rooms  = [[0, 64, 3], [64, 22.3, 5], [86.3, 12.3, 1], [98.6, 19.4, 0]]);
