// =====================================================================
//  MILWAUKEE ROAD - MARENGO, WA JOINT DEPOT (UP / Milwaukee Road junction, Adams County)
//  Rib Side Works, nightly buildings 2026-12-16.  FIRST SHAPE MODEL on the shared builder (no plan found yet - first shape) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: 1936 photos (Barriger library, via Cascade Rail Foundation): joint agency depot on the UP level and a tall elevator tower carrying baggage and express up to the Milwaukee platform; 1976 joint agency staffed by a UP agent.
//  ERA: about 1936.
//  ESTIMATE: everything: depot 20 x 40, gable roof, tower 10 x 10 x 30 ft, openings, rooms, colours (RSW default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE:
//   waiting room 0-16 ft, agent's office 16-28 ft, baggage and express 28-40 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";

depot(blocks = [[0, 40, 0, 20, 11, 0.5, 1, 2.5, 0], [44, 10, 4, 10, 30, 0.6, 0, 1.5, 0]],
      pavs   = [],
      wins   = [[4.0, 0, 2.8, 5.5, 3.0], [4.0, 1, 2.8, 5.5, 3.0], [12.0, 0, 2.8, 5.5, 3.0], [22.0, 0, 2.8, 5.5, 3.0], [6.0, 2, 2.8, 5.5, 3.0], [14.0, 2, 2.8, 5.5, 3.0]],
      doors  = [[8.0, 1, 3.5, 8, 0], [8.0, 0, 3.5, 8, 0], [34.0, 0, 5, 8, 1], [34.0, 1, 5, 8, 1]],
      bays   = [[22, 1, 8, 2.5]],
      chims  = [[8.0, 10.0, 19.0], [22.0, 10.0, 19.0]],
      plat   = [-8, 56, 12, 0.4],
      rooms  = [[0, 16, 0], [16, 12, 1], [28, 12, 2]]);
