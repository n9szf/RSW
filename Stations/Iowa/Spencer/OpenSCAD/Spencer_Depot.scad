// =====================================================================
//  MILWAUKEE ROAD - SPENCER, IA DEPOT (by 1878 line; depot date unknown)
//  Rib Side Works, nightly buildings 2026-12-15.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: CM&StP reached Spencer in 1878 (regular service from 15 Sep 1878); photos show a large single-storey frame depot (1952 and undated, Iowa Heritage).
//  ERA: as about 1900 (ESTIMATE).
//  ESTIMATE: size 24 x 80, gable roof, plate 12 ft, every opening, office bay, rooms, colours (RSW default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE:
//   waiting room 0-30 ft, agent's office 30-42 ft, baggage and express 42-56 ft, freight room 56-80 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";

depot(blocks = [[0, 80, 0, 24, 12, 0.5, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[9.7, 0, 2.8, 5.5, 3.0], [9.7, 1, 2.8, 5.5, 3.0], [17.0, 0, 2.8, 5.5, 3.0], [17.0, 1, 2.8, 5.5, 3.0], [24.3, 0, 2.8, 5.5, 3.0], [24.3, 1, 2.8, 5.5, 3.0], [36.0, 0, 2.8, 5.5, 3.0], [7.2, 2, 2.8, 5.5, 3.0], [7.2, 3, 2.8, 4.5, 3.5], [16.8, 2, 2.8, 5.5, 3.0], [16.8, 3, 2.8, 4.5, 3.5]],
      doors  = [[4, 1, 3.5, 8, 0], [4, 0, 3.5, 8, 0], [49.0, 0, 6, 8, 2], [49.0, 1, 6, 8, 2], [68.0, 0, 8, 8, 2], [68.0, 1, 8, 8, 2]],
      bays   = [[36.0, 1, 9, 3]],
      chims  = [[15.0, 12.0, 21.0], [36.0, 12.0, 21.0]],
      plat   = [-8, 96, 12, 0.4],
      rooms  = [[0, 30, 0], [30, 12, 1], [42, 14, 2], [56, 24, 3]]);
