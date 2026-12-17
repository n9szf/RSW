// =====================================================================
//  MILWAUKEE ROAD - RACINE, WI DEPOT (1879)
//  Rib Side Works, nightly buildings 2026-12-16 (second run).  FIRST SHAPE MODEL on the shared builder (no plan found yet) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: 1879 annual report "New Depot, Racine" $9,840.90; MPL 9475-9481 drawings (elevations, basement, first- and second-storey plans - not yet downloaded); east of Main Street south of the Root River bridge.
//  ERA: as built.
//  ESTIMATE: size 80 x 28, plate 22 ft, roof form, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE:
//   waiting room 0-26 ft, women's waiting room 26-40 ft, agent's office 40-54 ft, baggage and express 54-80 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 80, 0, 28, 22, 0.55, 0, 3, 0]],
      pavs   = [],
      wins   = [[4.33, 0, 2.8, 5.5, 3.0], [4.33, 1, 2.8, 5.5, 3.0], [10.0, 0, 2.8, 5.5, 3.0], [10.0, 1, 2.8, 5.5, 3.0], [21.67, 0, 2.8, 5.5, 3.0], [21.67, 1, 2.8, 5.5, 3.0], [36.0, 0, 2.8, 5.5, 3.0], [36.0, 1, 2.8, 5.5, 3.0], [47.0, 0, 2.8, 5.5, 3.0], [8.4, 2, 2.8, 5.5, 3.0], [19.599999999999998, 2, 2.8, 5.5, 3.0], [5.0, 0, 2.8, 5.5, 13.5], [5.0, 1, 2.8, 5.5, 13.5], [15.0, 0, 2.8, 5.5, 13.5], [15.0, 1, 2.8, 5.5, 13.5], [25.0, 0, 2.8, 5.5, 13.5], [25.0, 1, 2.8, 5.5, 13.5], [35.0, 0, 2.8, 5.5, 13.5], [35.0, 1, 2.8, 5.5, 13.5], [45.0, 0, 2.8, 5.5, 13.5], [45.0, 1, 2.8, 5.5, 13.5], [55.0, 0, 2.8, 5.5, 13.5], [55.0, 1, 2.8, 5.5, 13.5], [65.0, 0, 2.8, 5.5, 13.5], [65.0, 1, 2.8, 5.5, 13.5], [75.0, 0, 2.8, 5.5, 13.5], [75.0, 1, 2.8, 5.5, 13.5], [8.4, 3, 2.8, 5.5, 13.5], [19.599999999999998, 3, 2.8, 5.5, 13.5]],
      doors  = [[13.0, 1, 3.5, 8, 0], [13.0, 0, 3.5, 8, 0], [33.0, 1, 3.5, 8, 0], [33.0, 0, 3.5, 8, 0], [67.0, 1, 6, 8, 1], [67.0, 0, 6, 8, 1]],
      bays   = [[47.0, 1, 10, 3]],
      chims  = [[47.0, 14.0, 32.7], [13.0, 14.0, 32.7]],
      plat   = [-8, 96, 12, 0.4],
      rooms  = [[0, 26, 0], [26, 14, 4], [40, 14, 1], [54, 26, 2]]);
