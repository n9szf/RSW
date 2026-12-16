// =====================================================================
//  MILWAUKEE ROAD - FARMINGTON, MN DEPOT (1894; 1919 Album sheet 13, 24 x 90)
//  Rib Side Works, nightly buildings 2026-12-16.  FIRST SHAPE MODEL on the shared builder (1919 Album of Depot Plans sheet 13 (private, in copyright) - shape and rooms) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: 1919 Album of Depot Plans sheet 13 (MPL 6185, 1898): 24 x 90, waiting room 14, office 14 with bay, waiting room 14, baggage room 12, freight room 35; flared hipped shingle roof with cresting, lap siding over drop siding.
//  ERA: as built, about 1900.
//  ESTIMATE: wall and ridge heights (small album copy), window spacing, colours (RSW default gray); cresting left off.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from plan (album sheet 13 room sizes):
//   waiting room 0-14 ft, agent's office 14-28 ft, women's waiting room 28-42 ft, baggage and express 42-54 ft, freight room 54-90 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";

depot(blocks = [[0, 90, 0, 24, 11, 0.7, 3, 4, 0]],
      pavs   = [],
      wins   = [[4.75, 1, 3, 6, 4.2], [10.25, 1, 3, 6, 4.2], [33.0, 1, 3, 6, 4.2], [39.0, 1, 3, 6, 4.2], [12, 2, 3, 6, 3.2], [7, 0, 3, 6, 4.2], [35, 0, 3, 6, 4.2]],
      doors  = [[16, 1, 3, 7.5, 0], [34, 1, 3, 7.5, 0], [48, 1, 6, 8, 2], [72, 1, 6, 8, 2], [48, 0, 6, 8, 2], [72, 0, 6, 8, 2], [7, 2, 3, 7.5, 0]],
      bays   = [[21, 1, 9, 2.5]],
      chims  = [[18, 12, 22.4], [42, 12, 22.4]],
      plat   = [-8, 106, 12, 0.4],
      rooms  = [[0, 14, 0], [14, 14, 1], [28, 14, 4], [42, 12, 2], [54, 36, 3]]);
