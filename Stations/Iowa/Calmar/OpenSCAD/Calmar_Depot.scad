// =====================================================================
//  MILWAUKEE ROAD - CALMAR, IA DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: 1915 (replaced a depot that burned).
//  Plan: see Sources; followed for size, rooms, roof and openings.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: room lengths, heights and the places of the openings read by eye from the 1918 photograph; the town side; the basement stair; the round columns drawn square.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: pink-toned stucco, dark gray trim
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_STUC = "#C9ADA0";   // stucco with pink quartzite in it (National Register form); the exact tone is an ESTIMATE
depot(blocks = [[0, 72, 0, 34, 13.6, 0.42, 1, 1.5, 1], [72, 30, 3, 31, 11.3, 0, 4, 0.6, 1], [43.5, 15, 24, 14, 13.2, 0.42, 2, 0.5, 1]],
      pavs   = [[-28, 28, 3, 28, 11.4, 0.2, 4, 1, 2, 2]],
      wins   = [[66.5, 1, 3, 5.8, 3.8], [19, 1, 4.2, 5.8, 3.8], [8, 1, 4.2, 5.8, 3.8], [66, 0, 3.4, 5.8, 3.8], [53, 0, 3.4, 5.8, 3.8], [40, 0, 3.4, 5.8, 3.8], [26, 0, 3.4, 5.8, 3.8], [12, 0, 3.4, 5.8, 3.8], [8, 2, 3.4, 5.8, 3.8], [26, 2, 3.4, 5.8, 3.8], [90, 1, 2.4, 2, 6.5, 1], [83, 1, 2.4, 2, 6.5, 1], [54.7, 1, 3, 5.8, 3.8, 2], [47.3, 1, 3, 5.8, 3.8, 2], [51, 1, 3, 5.8, 3.8, 2]],
      doors  = [[61, 1, 3.2, 7.5, 0], [35.5, 1, 3.6, 7.5, 0], [17, 2, 5, 7.5, 1], [32, 0, 3.2, 7.5, 0], [96.5, 1, 5, 7.5, 1, 1], [76.5, 1, 5, 7.5, 1, 1]],
      bays   = [],
      chims  = [[48, 17, 27], [30, 17, 24.5]],
      plat   = [-38, 150, 16, 0.5],
      rooms  = [[0, 43.5, 0], [43.5, 15, 1], [58.5, 13.5, 0]]);
