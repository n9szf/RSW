// =====================================================================
//  MILWAUKEE ROAD - LONE ROCK, WI DEPOT (Prairie du Chien line; junction for Richland Center)
//  Rib Side Works, nightly buildings 2026-12-16.  FIRST SHAPE MODEL on the shared builder (no plan found yet - first shape) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: photos 1909 and 1920 (Wisconsin Historical Society) show a frame depot; 1919 ICC valuation photo MPL 7452 (public domain).
//  ERA: about 1910.
//  ESTIMATE: size 22 x 70, gable roof, plate 12 ft, openings, rooms, colours (RSW default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE:
//   waiting room 0-26 ft, agent's office 26-38 ft, baggage and express 38-48 ft, freight room 48-70 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";

depot(blocks = [[0, 70, 0, 22, 12, 0.5, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[4.3, 0, 2.8, 5.5, 3.0], [4.3, 1, 2.8, 5.5, 3.0], [13.0, 0, 2.8, 5.5, 3.0], [21.7, 0, 2.8, 5.5, 3.0], [21.7, 1, 2.8, 5.5, 3.0], [32.0, 0, 2.8, 5.5, 3.0], [6.6, 2, 2.8, 5.5, 3.0], [15.399999999999999, 2, 2.8, 5.5, 3.0]],
      doors  = [[13.0, 1, 3.5, 8, 0], [13.0, 0, 3.5, 8, 0], [43.0, 0, 5, 8, 1], [43.0, 1, 5, 8, 1], [59.0, 0, 8, 8, 2], [59.0, 1, 8, 8, 2]],
      bays   = [[32, 1, 9, 3]],
      chims  = [[13.0, 11.0, 20.5], [32.0, 11.0, 20.5]],
      plat   = [-8, 86, 12, 0.4],
      rooms  = [[0, 26, 0], [26, 12, 1], [38, 10, 2], [48, 22, 3]]);
