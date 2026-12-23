// =====================================================================
//  MILWAUKEE ROAD - EAU CLAIRE, WI DEPOT
//  Rib Side Works, batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: proposed plan dated 6 Oct 1885; building to this plan not confirmed.
//  Plan: see Sources; followed for size, rooms and roof.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: wall and ridge heights, window spacing, colours. 16 x 20 ft hall widths scaled from the drawing (the 56 ft main part is written on it); the end roofs are drawn as separate low sheds.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
depot(blocks = [[0, 67.5, 0, 20, 13.6, 0.7, 0, 3, 0], [22.6, 10.6, 12, 11.5, 14.5, 0.95, 2, 1.5, 0]],
      pavs   = [[-12, 12, 0, 20, 11.5, 0.35, 0, 2, 3, 3], [67.5, 10, 0, 20, 11.5, 0.35, 0, 2, 2, 2]],
      wins   = [[50.5, 1, 2.8, 6, 3], [36.3, 1, 2.8, 6, 3], [19.5, 1, 2.8, 6, 3], [3.5, 1, 2.8, 6, 3], [51.5, 0, 2.8, 6, 3], [45.5, 0, 2.8, 6, 3], [39.5, 0, 2.8, 6, 3], [17.5, 0, 2.8, 6, 3], [11.5, 0, 2.8, 6, 3], [5.5, 0, 2.8, 6, 3], [6, 2, 2.8, 6, 3], [14, 2, 2.8, 6, 3], [27.9, 1, 8, 6, 3, 1]],
      doors  = [[61.5, 1, 5, 8, 1], [43, 1, 3.5, 8, 0], [12.5, 1, 3.5, 8, 0], [10, 2, 3.5, 8, 0]],
      bays   = [],
      chims  = [[27.9, 8, 24.1]],
      plat   = [-22.5, 110, 14, 0.4],
      rooms  = [[0, 22.6, 0], [22.6, 10.6, 1], [33.2, 22.8, 4], [56, 11.5, 2]]);
