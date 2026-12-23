// =====================================================================
//  MILWAUKEE ROAD - FAIRMONT, MN DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: 1904 (drawing dated 19 September 1904), after the fire of July 1904; the old depot was attached as the freight end.
//  Plan: album sheet 137, drawing A-4905, 19 September 1904 (MPL MilwRoad 6308).
//  Source: MPL MilwRoad 6308, album sheet 137, drawing A-4905, 19 September 1904 (company drawing, private reference).
//  Rev 1 is kept as Notes/Fairmont_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: the sheet is a floor plan only, so every height and the roof slope are estimates (the roof line is dotted on the plan); the length and openings of the older freight house, which the plan cuts off; the office bay is square on the plan and slanted here; colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 58, 0, 26, 16.2, 0.55, 0, 6, 0], [58, 56, 0, 24, 14, 0.5, 1, 3.4, 0]],
      pavs   = [],
      wins   = [[46.2, 1, 3.2, 6.6, 4], [39.6, 1, 3.2, 6.6, 4], [11.6, 1, 3.2, 6.6, 4], [6.6, 1, 3.2, 6.6, 4], [53.2, 0, 3.2, 6.6, 4], [46.6, 0, 3.2, 6.6, 4], [33.8, 0, 3.2, 6.6, 4], [20.2, 0, 3.2, 6.6, 4], [9.8, 0, 3.2, 6.6, 4], [8, 2, 3.2, 6.6, 4], [18, 2, 3.2, 6.6, 4]],
      doors  = [[51, 1, 3.5, 8, 0], [19.1, 1, 3.5, 8, 0], [66, 1, 6, 8, 1, 1], [66, 0, 6, 8, 1, 1], [96, 1, 7, 8, 2, 1], [96, 0, 7, 8, 2, 1]],
      bays   = [[29.7, 1, 10, 3, 0]],
      chims  = [[57, 13.5, 29], [25, 13.5, 29]],
      plat   = [-8, 130, 14, 0.4],
      rooms  = [[0, 25.2, 0], [25.2, 16.3, 1], [41.5, 16.5, 4]]);
