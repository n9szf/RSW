// =====================================================================
//  MILWAUKEE ROAD - NORTHFIELD, MN DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the photograph.
//  Source: MPL MilwRoad 7413, ICC valuation photograph, about 1918.
//  Rev 1 is kept as Notes/Northfield_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
BRK_WALLS = [0, 2]; BRK_STEP = 8; BRK_MAX = 3.6;
depot(blocks = [[0, 60, 0, 28, 17.3, 0.52, 3, 7.5, 2]],
      pavs   = [],
      wins   = [[54, 1, 3, 5.8, 4.6], [18, 1, 3, 5.8, 4.6], [8, 1, 3, 5.8, 4.6], [34.5, 1, 3, 5.8, 4.6], [53, 0, 3, 5.8, 4.6], [42, 0, 3, 5.8, 4.6], [30, 0, 3, 5.8, 4.6], [18, 0, 3, 5.8, 4.6], [7, 0, 3, 5.8, 4.6], [8, 3, 3, 5.8, 4.6], [20, 3, 3, 5.8, 4.6], [8, 2, 3, 5.8, 4.6]],
      doors  = [[43, 1, 3.2, 7.8, 0], [24, 1, 3.2, 7.8, 0], [18, 2, 5.6, 7.8, 1]],
      bays   = [],
      chims  = [[29, 14, 33]],
      plat   = [-10, 80, 16, 0.6],
      rooms  = [[0, 10, 2], [10, 18, 4], [28, 11, 1], [39, 21, 0]]);
