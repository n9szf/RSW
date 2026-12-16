// =====================================================================
//  MILWAUKEE ROAD - MOUNT CARROLL, IL PASSENGER DEPOT (1898, 20 x 60, J. U. Nettenstrom)
//  Rib Side Works, nightly buildings 2026-12-16.  FIRST SHAPE MODEL on the shared builder (no plan found yet - first shape) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: MPL 6299 'Plan of a 20 x 60 Passenger Depot, Mount Carroll, Ill.' (1898, B&B Dept., J. U. Nettenstrom); 1877 annual report lists a Mt. Carroll water tank.
//  ERA: as built, about 1900.
//  ESTIMATE: 20 x 60 is from the plan title; roof, heights, openings, room order and lengths, colours (RSW default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE (passenger depot: women's waiting, office, men's waiting, baggage - the MPL 6299 plan is not yet downloaded):
//   women's waiting room 0-16 ft, agent's office 16-28 ft, waiting room 28-44 ft, baggage and express 44-60 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";

depot(blocks = [[0, 60, 0, 20, 11, 0.6, 0, 3.5, 0]],
      pavs   = [],
      wins   = [[4.0, 0, 2.8, 5.5, 3.0], [4.0, 1, 2.8, 5.5, 3.0], [12.0, 0, 2.8, 5.5, 3.0], [22.0, 0, 2.8, 5.5, 3.0], [32.0, 0, 2.8, 5.5, 3.0], [32.0, 1, 2.8, 5.5, 3.0], [40.0, 0, 2.8, 5.5, 3.0], [6.0, 2, 2.8, 5.5, 3.0], [14.0, 2, 2.8, 5.5, 3.0]],
      doors  = [[8.0, 1, 3.5, 8, 0], [36.0, 1, 3.5, 8, 0], [52.0, 0, 5, 8, 1], [52.0, 1, 5, 8, 1]],
      bays   = [[22, 1, 9, 2.5]],
      chims  = [[8.0, 10.0, 20.0], [22.0, 10.0, 20.0]],
      plat   = [-8, 76, 12, 0.4],
      rooms  = [[0, 16, 4], [16, 12, 1], [28, 16, 0], [44, 16, 2]]);
