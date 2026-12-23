// =====================================================================
//  MILWAUKEE ROAD - EAGLE, WI DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: 1892 or soon after (drawing 5274, September 1892).
//  Plan: see Sources; followed for size, rooms, roof and openings.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: plain sash instead of the diamond panes; ridge finials left off; the freight door is on the town side as the plan seems to show, since the track side has none.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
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
