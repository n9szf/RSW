// =====================================================================
//  MILWAUKEE ROAD - GRAYS LAKE, IL DEPOT
//  Rib Side Works, nightly buildings 2026-12-21.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Album of Depot Plans (1919), sheet 12: private reference (in copyright), Research Library / RSW / Stations / Standard depots.
//  Built: plan by J. U. Nettenstrom (Album of Depot Plans, 1919 copy); station opened about 1895-1899.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: wall and ridge heights, window spacing, colours (album copies are small); whether this plan was built at Grays Lake is not confirmed.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: from plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photo checked)
depot(blocks = [[20, 40, 0, 20, 11, 0.7, 3, 3.5, 0], [34, 12, 0, 20, 11.5, 0.9, 2, 2, 0], [80, 16, 0, 20, 11, 0.7, 3, 3, 0]],
      pavs   = [[0, 20, 0, 20, 11, 0.7, 3, 3.5, 2, 2], [60, 20, 0, 20, 11, 0.7, 3, 3.5, 2, 2]],
      wins   = [[24, 1, 3, 6, 3.2], [29, 1, 3, 6, 3.2], [51, 1, 3, 6, 3.2], [56, 1, 3, 6, 3.2], [24, 0, 3, 6, 3.2], [56, 0, 3, 6, 3.2], [10, 2, 3, 6, 3.2], [10, 3, 3, 6, 3.2]],
      doors  = [[33, 1, 3, 7.5, 0], [47, 1, 3, 7.5, 0], [40, 0, 3, 7.5, 0], [88, 1, 5, 8, 1, 2]],
      bays   = [[40, 1, 11, 3]],
      chims  = [[30, 10, 21.0]],
      plat   = [-5, 106, 12, 0.6],
      rooms  = [[0, 13.5, 0], [13.5, 13, 1], [26.5, 13.5, 4]]);
