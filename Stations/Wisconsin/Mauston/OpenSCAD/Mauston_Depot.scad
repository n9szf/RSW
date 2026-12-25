// =====================================================================
//  MILWAUKEE ROAD - MAUSTON, WI DEPOT (unknown)
//  Rib Side Works, nightly buildings 2026-12-16 (second run).  FIRST SHAPE MODEL on the shared builder (no plan found yet) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: north side of the tracks east of Division Street, milepost 214.3; arched service entrance on a 1908 postcard.
//  ERA: as built.
//  ESTIMATE: size 76 x 26, plate 13 ft, roof form, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE:
//   waiting room 0-24 ft, women's waiting room 24-38 ft, agent's office 38-52 ft, baggage and express 52-76 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 76, 0, 26, 13, 0.55, 0, 3, 0]],
      pavs   = [],
      wins   = [[4.0, 0, 2.8, 5.5, 3.0], [4.0, 1, 2.8, 5.5, 3.0], [7.9, 0, 2.8, 5.5, 3.0], [7.9, 1, 2.8, 5.5, 3.0], [20.0, 0, 2.8, 5.5, 3.0], [20.0, 1, 2.8, 5.5, 3.0], [35.1, 0, 2.8, 5.5, 3.0], [35.1, 1, 2.8, 5.5, 3.0], [45.0, 0, 2.8, 5.5, 3.0], [7.8, 2, 2.8, 5.5, 3.0], [18.2, 2, 2.8, 5.5, 3.0]],
      doors  = [[12.0, 1, 3.5, 8, 0], [12.0, 0, 3.5, 8, 0], [31.0, 1, 3.5, 8, 0], [31.0, 0, 3.5, 8, 0], [64.0, 1, 6, 8, 1], [64.0, 0, 6, 8, 1]],
      bays   = [[45.0, 1, 10, 3]],
      chims  = [[45.0, 13.0, 23.15], [12.0, 13.0, 23.15]],
      plat   = [-8, 92, 12, 0.4],
      rooms  = [[0, 24, 0], [24, 14, 4], [38, 14, 1], [52, 24, 2]]);
