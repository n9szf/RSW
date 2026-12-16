// =====================================================================
//  MILWAUKEE ROAD - WOONSOCKET, SD DEPOT (CM&StP junction, about 1883)
//  Rib Side Works, nightly buildings 2026-12-16.  FIRST SHAPE MODEL on the shared builder (no plan found yet - first shape) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: depot stands as a museum (SD SHPO extant-depot list).
//  ERA: about 1910.
//  ESTIMATE: everything: size 24 x 64, gable roof, plate 12 ft, openings, rooms, colours (RSW default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE:
//   waiting room 0-24 ft, agent's office 24-36 ft, baggage and express 36-44 ft, freight room 44-64 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";

depot(blocks = [[0, 64, 0, 24, 12, 0.6, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[4.0, 0, 2.8, 5.5, 3.0], [4.0, 1, 2.8, 5.5, 3.0], [12.0, 0, 2.8, 5.5, 3.0], [20.0, 0, 2.8, 5.5, 3.0], [20.0, 1, 2.8, 5.5, 3.0], [30.0, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[12.0, 1, 3.5, 8, 0], [12.0, 0, 3.5, 8, 0], [40.0, 0, 5, 8, 1], [40.0, 1, 5, 8, 1], [54.0, 0, 8, 8, 2], [54.0, 1, 8, 8, 2]],
      bays   = [[30, 1, 9, 3]],
      chims  = [[12.0, 12.0, 22.2], [30.0, 12.0, 22.2]],
      plat   = [-8, 80, 12, 0.4],
      rooms  = [[0, 24, 0], [24, 12, 1], [36, 8, 2], [44, 20, 3]]);
