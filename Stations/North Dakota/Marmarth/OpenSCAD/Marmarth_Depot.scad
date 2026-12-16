// =====================================================================
//  MILWAUKEE ROAD - MARMARTH, ND DEPOT (1908, Pacific Extension division point)
//  Rib Side Works, nightly buildings 2026-12-16.  FIRST SHAPE MODEL on the shared builder (no plan found yet - first shape) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: MPL 6237 'Passenger Depot at Marmarth, No. Dak.' (1908, elevations and floor plan; architect catalogued as J. A. Lindstraud). Division point with yard, roundhouse and turntable.
//  ERA: as built, about 1910.
//  ESTIMATE: everything: size 24 x 90, one storey, hip roof, plate 13 ft, openings, rooms, colours (RSW default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE (the MPL 6237 floor plan is not yet downloaded):
//   waiting room 0-28 ft, agent's office 28-42 ft, baggage and express 42-56 ft, freight room 56-90 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";

depot(blocks = [[0, 90, 0, 24, 13, 0.5, 0, 3.5, 0]],
      pavs   = [],
      wins   = [[4.7, 0, 2.8, 5.5, 3.0], [4.7, 1, 2.8, 5.5, 3.0], [14.0, 0, 2.8, 5.5, 3.0], [23.3, 0, 2.8, 5.5, 3.0], [23.3, 1, 2.8, 5.5, 3.0], [35.0, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[14.0, 1, 3.5, 8, 0], [14.0, 0, 3.5, 8, 0], [49.0, 0, 5, 8, 1], [49.0, 1, 5, 8, 1], [73.0, 0, 8, 8, 2], [73.0, 1, 8, 8, 2]],
      bays   = [[35, 1, 10, 3]],
      chims  = [[14.0, 12.0, 22.0], [35.0, 12.0, 22.0]],
      plat   = [-8, 106, 12, 0.4],
      rooms  = [[0, 28, 0], [28, 14, 1], [42, 14, 2], [56, 34, 3]]);
