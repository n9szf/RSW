// =====================================================================
//  MILWAUKEE ROAD - COON RAPIDS, IA DEPOT (about 1898 (MPL Album of Depot Plans sheet dated 1898); line built 1881)
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: 1919 Album of Depot Plans sheet 19, '24 x 95 Coon Rapids Depot', J. U. Nettenstrom, Nov 1898 (MPL 6191)
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: wall and ridge heights (not written on the sheet), window sizes, colours (default gray); the 6 ft at the left of the sheet read as roof overhang.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0.0, 95.0, 0, 24.0, 12.5, 0.5, 0, 2.5, 0]],
      pavs   = [],
      wins   = [[5, 1, 2.8, 5.5, 3.0], [11, 1, 2.8, 5.5, 3.0], [5, 0, 2.8, 5.5, 3.0], [11, 0, 2.8, 5.5, 3.0], [33, 1, 2.8, 5.5, 3.0], [41, 1, 2.8, 5.5, 3.0], [33, 0, 2.8, 5.5, 3.0], [41, 0, 2.8, 5.5, 3.0], [22.5, 0, 2.8, 5.5, 3.0], [8, 2, 2.8, 5.5, 3.0], [16, 2, 2.8, 5.5, 3.0]],
      doors  = [[14.5, 1, 3.5, 8, 0], [29.5, 1, 3.5, 8, 0], [14.5, 0, 3.5, 8, 0], [52, 1, 6, 8, 2], [64, 1, 8, 8, 2], [52, 0, 6, 8, 2], [83, 1, 8, 8, 2], [83, 0, 8, 8, 2], [12, 3, 8, 8, 2]],
      bays   = [[22.5, 1, 10, 3]],
      chims  = [[10.2, 12.0, 21.5], [22.5, 12.0, 21.5]],
      plat   = [-8, 111.0, 12, 0.4],
      rooms  = [[0, 17, 0], [17, 11, 1], [28, 17, 4], [45, 26, 2], [71, 24, 3]]);
