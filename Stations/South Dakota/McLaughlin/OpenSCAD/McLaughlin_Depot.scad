// =====================================================================
//  MILWAUKEE ROAD - McLAUGHLIN, SD DEPOT (Pacific Extension, about 1910)
//  Rib Side Works, nightly buildings 2026-12-16.  FIRST SHAPE MODEL on the shared builder (no plan found yet - first shape) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: town and line date only (Mobridge - McIntosh, 1909-10).
//  ERA: as built, about 1912.
//  ESTIMATE: everything: size 24 x 70, gable roof, plate 12 ft, openings, rooms (combination depot with agent's living rooms), colours (RSW default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE (living quarters, waiting room, office, freight room):
//   agent's living quarters 0-18 ft, waiting room 18-34 ft, agent's office 34-44 ft, freight room 44-70 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";

depot(blocks = [[0, 70, 0, 24, 12, 0.6, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[4.5, 0, 2.8, 5.5, 3.0], [4.5, 1, 2.8, 5.5, 3.0], [13.5, 0, 2.8, 5.5, 3.0], [13.5, 1, 2.8, 5.5, 3.0], [22.0, 0, 2.8, 5.5, 3.0], [22.0, 1, 2.8, 5.5, 3.0], [30.0, 0, 2.8, 5.5, 3.0], [39.0, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[9.0, 0, 3.5, 8, 0], [26.0, 1, 3.5, 8, 0], [57.0, 0, 8, 8, 2], [57.0, 1, 8, 8, 2]],
      bays   = [[39, 1, 9, 3]],
      chims  = [[9.0, 12.0, 22.2], [26.0, 12.0, 22.2]],
      plat   = [-8, 86, 12, 0.4],
      rooms  = [[0, 18, 5], [18, 16, 0], [34, 10, 1], [44, 26, 3]]);
