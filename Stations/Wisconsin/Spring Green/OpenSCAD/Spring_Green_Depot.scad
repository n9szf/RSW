// =====================================================================
//  MILWAUKEE ROAD - SPRING GREEN, WI DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.
//  Plan: drawing 5274, "Station for Eagle", September 1892, which also names Spring Green (MPL MilwRoad 7551).
//  Source: MPL MilwRoad 7551, drawing 5274, "Station for Eagle", September 1892, which also names Spring Green (company drawing, private reference).
//  Rev 1 is kept as Notes/Spring_Green_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: plain sash instead of the diamond panes; ridge finials left off; the freight door is on the town side as the plan seems to show, since the track side has none; colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 85, 0, 24, 15.37, 0.569, 3, 6.8, 0]],
      pavs   = [],
      wins   = [[67.5, 1, 9.7, 2.3, 6.8], [34.6, 1, 9.3, 5.9, 3.5], [16.1, 1, 9, 5.9, 3.5], [68.3, 0, 9.7, 2.3, 6.8], [32.3, 0, 8, 5.9, 3.5], [18.5, 0, 7.5, 5.9, 3.5], [45.7, 0, 3, 5.9, 3.5], [4.4, 0, 2.8, 2.3, 6.8]],
      doors  = [[25.2, 1, 5.6, 7.4, 1], [7.4, 1, 4.2, 7.4, 1], [25.7, 0, 5.6, 7.4, 1], [56.5, 0, 6, 7.4, 2]],
      bays   = [[45.6, 1, 10.5, 3]],
      chims  = [[40, 12, 30]],
      plat   = [-10, 105, 14, 0.4],
      rooms  = [[-0, 9.6, 2], [9.6, 30.4, 0], [40, 11, 1], [51, 34, 3]]);
