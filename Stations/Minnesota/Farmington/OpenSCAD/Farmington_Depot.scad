// =====================================================================
//  MILWAUKEE ROAD - FARMINGTON, MN DEPOT (1894; 1919 Album sheet 13, 24 x 90)
//  Rib Side Works, nightly buildings 2026-12-16.  FIRST SHAPE MODEL on the shared builder (1919 Album of Depot Plans sheet 13 (private, in copyright) - shape and rooms) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: 1919 Album of Depot Plans sheet 13 (MPL 6185, 1898): 24 x 90, waiting room 14, office 14 with bay, waiting room 14, baggage room 12, freight room 35; flared hipped shingle roof with cresting, lap siding over drop siding.
//  ERA: as built, about 1900.
//  ESTIMATE: town side, end windows, colours (RSW default gray); cresting left off (none in the photos).
//  REV 2, 22 Dec 2026: windows, eaves, roof and the order of the openings from the full-size sheet; the first version read backwards.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from plan (album sheet 13 room sizes):
//   freight room 0-36 ft, baggage and express 36-48 ft, women's waiting room 48-62 ft, agent's office 62-76 ft, waiting room 76-90 ft (x = 0 is the right-hand end seen from the track).
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";

// same numbers as the Rosemount depot (same plan), 22 Dec 2026
depot(blocks = [[0, 90, 0, 24, 15.81, 0.56, 3, 7.7, 0]],
      pavs   = [],
      wins   = [[85.6, 1, 3, 6.3, 3.6], [50.8, 1, 3, 6.3, 3.6], [85.6, 0, 3, 6.3, 3.6], [9, 3, 3, 6.3, 3.6], [15, 3, 3, 6.3, 3.6], [54, 0, 3, 6.3, 3.6]],
      doors  = [[79.3, 1, 3, 7.4, 0], [73.4, 1, 3, 7.4, 0], [57.7, 1, 3, 7.4, 0], [39.5, 1, 6, 8, 2], [18, 1, 6, 8, 2], [39.5, 0, 6, 8, 2], [18, 0, 6, 8, 2]],
      bays   = [[65.5, 1, 8.5, 2.5]],
      chims  = [[76.2, 12, 30.73], [47, 12, 30.73]],
      plat   = [-8, 106, 14, 0.4],
      rooms  = [[0, 36, 3], [36, 12, 2], [48, 14, 4], [62, 14, 1], [76, 14, 0]]);
