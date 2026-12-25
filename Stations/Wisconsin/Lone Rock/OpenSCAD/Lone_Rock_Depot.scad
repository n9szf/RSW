// =====================================================================
//  MILWAUKEE ROAD - LONE ROCK, WI DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the photograph.
//  Source: MPL MilwRoad 7452, ICC valuation photograph 166, 19 June 1919.
//  Rev 1 is kept as Notes/Lone_Rock_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours; that the walls are brick, as they look.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
BRK_WALLS = [0, 2]; BRK_STEP = 6; BRK_MAX = 2;
COL_PLAT = "#9A948A";
GABLE_OUT = 1.6;   // the roof runs this far past the end walls (ESTIMATE)
depot(blocks = [[0, 84, 0, 26, 13.8, 0.54, 1, 2.4, 2]],
      pavs   = [],
      wins   = [[77, 1, 3, 6.2, 4], [68, 1, 3, 6.2, 4], [53, 1, 3, 6.2, 4], [47, 1, 3, 6.2, 4], [77, 0, 3, 6.2, 4], [66, 0, 3, 6.2, 4], [52, 0, 3, 6.2, 4], [38, 0, 3, 6.2, 4], [4, 3, 3, 6.2, 4], [22, 3, 3, 6.2, 4]],
      doors  = [[10, 3, 3.2, 7.6, 0], [16, 3, 3.2, 7.6, 0], [61, 1, 3.2, 7.6, 0], [41, 1, 3.2, 7.6, 0], [22, 1, 6.4, 8, 2], [22, 0, 6.4, 8, 2], [13, 2, 6.4, 8, 2]],
      bays   = [],
      chims  = [[73, 13, 24.5], [48, 13, 24.5]],
      plat   = [-18, 110, 14, 0.6],
      rooms  = [[0, 45, 3], [45, 14, 1], [59, 25, 0]]);
