// =====================================================================
//  MILWAUKEE ROAD - ELK POINT, SD DEPOT
//  Rib Side Works, nightly buildings 2026-12-21.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Album of Depot Plans (1919), sheet 22: private reference (in copyright), Research Library / RSW / Stations / Standard depots.
//  Built: plan dated 17 Nov 1899 (J. U. Nettenstrom); construction to this plan not confirmed.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: wall and ridge heights, window spacing, colours, which waiting room was the women's; whether built to this plan.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: from plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photo checked)
depot(blocks = [[45.5, 54.5, 0, 24, 11, 0.8, 3, 3.5, 0], [0, 45.5, 0, 24, 10, 0.55, 0, 3, 0]],
      pavs   = [],
      wins   = [[53.5, 1, 3, 6, 4.2], [60.5, 1, 3, 6, 4.2], [87.5, 1, 3, 6, 4.2], [94.5, 1, 3, 6, 4.2], [56, 0, 3, 6, 4.2], [90, 0, 3, 6, 4.2], [12, 3, 3, 6, 3.2]],
      doors  = [[66, 1, 3, 7.5, 0], [82, 1, 3, 7.5, 0], [73.5, 0, 3, 7.5, 0], [14, 1, 6, 8, 2, 1], [32, 1, 6, 8, 2, 1], [23, 0, 6, 8, 2, 1]],
      bays   = [[73.5, 1, 10, 3]],
      chims  = [[60, 12, 23.6], [86, 12, 23.6]],
      plat   = [-6, 6, 24, 3.5],
      rooms  = [[0, 19.5, 4], [19.5, 15.5, 1], [35, 19.5, 0]]);
