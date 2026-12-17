// =====================================================================
//  MILWAUKEE ROAD - MARQUETTE, IA DEPOT (1879)
//  Rib Side Works, nightly buildings 2026-12-16 (second run).  FIRST SHAPE MODEL on the shared builder (no plan found yet) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: 1879 annual report lists a depot and roundhouse at North McGregor; MPL 6249 "Passenger Depot at N. McGregor IA" (not yet downloaded).
//  ERA: as built.
//  ESTIMATE: size 90 x 26, plate 14 ft, roof form, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE:
//   waiting room 0-26 ft, agent's office 26-40 ft, baggage and express 40-60 ft, freight room 60-90 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 90, 0, 26, 14, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[4.33, 0, 2.8, 5.5, 3.0], [4.33, 1, 2.8, 5.5, 3.0], [10.0, 0, 2.8, 5.5, 3.0], [10.0, 1, 2.8, 5.5, 3.0], [21.67, 0, 2.8, 5.5, 3.0], [21.67, 1, 2.8, 5.5, 3.0], [33.0, 0, 2.8, 5.5, 3.0], [7.8, 2, 2.8, 5.5, 3.0], [18.2, 2, 2.8, 5.5, 3.0]],
      doors  = [[13.0, 1, 3.5, 8, 0], [13.0, 0, 3.5, 8, 0], [50.0, 1, 6, 8, 1], [50.0, 0, 6, 8, 1], [67.5, 1, 8, 8, 2], [67.5, 0, 8, 8, 2], [82.5, 1, 8, 8, 2], [82.5, 0, 8, 8, 2]],
      bays   = [[33.0, 1, 10, 3]],
      chims  = [[33.0, 13.0, 24.15], [13.0, 13.0, 24.15]],
      plat   = [-8, 106, 12, 0.4],
      rooms  = [[0, 26, 0], [26, 14, 1], [40, 20, 2], [60, 30, 3]]);
