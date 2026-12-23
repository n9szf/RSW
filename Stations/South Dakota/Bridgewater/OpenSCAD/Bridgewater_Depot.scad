// =====================================================================
//  MILWAUKEE ROAD - BRIDGEWATER, SD DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: 1926 (the company sheet says "Built in 1926").
//  Plan: album sheet 116, drawing B-3205, 12 August 1926 (MPL MilwRoad 6287).
//  Source: MPL MilwRoad 6287, album sheet 116, drawing B-3205, 12 August 1926 (company drawing, private reference).
//  Rev 1 is kept as Notes/Bridgewater_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: the length, 64 ft, is worked out from the room sizes because the figure on the sheet is hard to read; the smoking room and toilets behind the office not drawn; colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 64, 0, 22, 13.6, 0.54, 0, 4, 0], [29.7, 12.6, 12, 13, 12.3, 0.6, 2, 1.5, 0]],
      pavs   = [],
      wins   = [[58.06, 1, 3.4, 6.5, 3.9], [53.16, 1, 3.4, 6.5, 3.9], [36, 1, 9, 6.3, 3.9, 1], [20.79, 1, 6.4, 2.5, 7.6], [57.91, 0, 3.4, 6.5, 3.9], [49, 0, 3.4, 6.5, 3.9], [31.48, 0, 3.4, 6.5, 3.9], [40.09, 0, 2.4, 4.6, 5.7], [36.53, 0, 2.4, 4.6, 5.7], [14.26, 0, 6.4, 2.5, 7.6], [6.3, 3, 3.2, 6.3, 3.9], [15.6, 3, 3.2, 6.3, 3.9]],
      doors  = [[46.92, 1, 3.4, 8, 0], [10.25, 1, 6.6, 8.3, 2], [11, 2, 6, 8, 1]],
      bays   = [],
      chims  = [[42.5, 12.5, 21.5]],
      plat   = [-8, 80, 14, 0.4],
      rooms  = [[-0, 28.3, 3], [28.3, 15.7, 1], [44, 20, 0]]);
