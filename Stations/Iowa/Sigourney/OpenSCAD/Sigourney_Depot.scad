// =====================================================================
//  MILWAUKEE ROAD - SIGOURNEY, IA DEPOT (unknown)
//  Rib Side Works, nightly buildings 2026-12-16 (evening run).  FIRST SHAPE MODEL on the shared builder (no plan seen) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: Milwaukee's Chicago - Kansas City route once ran through Sigourney; a 1903 cutoff via Washington to Ottumwa bypassed it [Rails to a County Seat, 1990, Iowa DOT/publications.iowa.gov]; Rock Island reached Sigourney by April 1872; its depot was on land given by Woodin and Clark in the north of town [1
//  ERA: as built.
//  ESTIMATE: every size, plate height, roof form unless named in the README, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 56, 0, 24, 13, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[5.4, 0, 2.8, 5.5, 3.0], [5.4, 1, 2.8, 5.5, 3.0], [14.6, 0, 2.8, 5.5, 3.0], [14.6, 1, 2.8, 5.5, 3.0], [26.0, 0, 2.8, 5.5, 3.0], [7.2, 2, 2.8, 5.5, 3.0], [16.8, 2, 2.8, 5.5, 3.0]],
      doors  = [[10.0, 1, 3.5, 8, 0], [10.0, 0, 3.5, 8, 0], [44.0, 1, 8, 8, 2], [44.0, 0, 8, 8, 2]],
      bays   = [[26, 1, 10, 3]],
      chims  = [[26.0, 12.0, 22.6], [10.0, 12.0, 22.6]],
      plat   = [-8, 72, 12, 0.4],
      rooms  = [[0, 20, 0], [20, 12, 1], [32, 24, 3]]);
