// =====================================================================
//  MILWAUKEE ROAD - NEMAHA, IA DEPOT
//  Rib Side Works, last batch with a 1940 population (86 stations), 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: about 1900 (plan dated January 1900, "as built").
//  Plan: see Sources; followed for size, rooms and roof.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: wall and ridge heights, window spacing, colours. heights scaled from the sheet; upstairs rooms not drawn; the pointed ornament in the gable and the cresting left off; town side and end windows are guesses.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
depot(blocks = [[0, 29.2, 0, 24, 22.42, 0.7, 1, 2.6, 0], [-0, 11.4, 12, 12, 21.8, 1.2, 2, 1.2, 4], [-30.8, 30.8, 0, 24, 13, 0.65, 0, 3.6, 0]],
      pavs   = [],
      wins   = [[23, 1, 3, 6.3, 3.4], [23, 0, 3, 6.3, 3.4], [7.2, 0, 3, 6.3, 3.4], [23.2, 1, 3, 5.2, 14.2], [14.7, 1, 3, 5.2, 14.2], [23.2, 0, 3, 5.2, 14.2], [14.7, 0, 3, 5.2, 14.2], [6.2, 0, 3, 5.2, 14.2], [7, 3, 3, 6.3, 3.4], [7, 3, 3, 5.2, 14.2], [17, 3, 3, 6.3, 3.4], [17, 3, 3, 5.2, 14.2]],
      doors  = [[14.7, 1, 3, 7.3, 0], [18.2, 0, 3, 7.3, 0], [-15.8, 1, 6, 7.6, 2, 2], [-15.8, 0, 6, 7.6, 2, 2]],
      bays   = [[5.7, 1, 10, 3]],
      chims  = [[11.2, 12, 34.32]],
      plat   = [-36.8, 72, 12, 0.6],
      rooms  = [[0, 11.2, 1], [11.2, 18, 0]]);
