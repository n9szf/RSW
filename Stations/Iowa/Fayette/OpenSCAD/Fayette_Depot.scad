// =====================================================================
//  MILWAUKEE ROAD - FAYETTE, IA DEPOT (1874 (24' x 48' addition 1913))
//  Rib Side Works, nightly buildings 2026-12-16 (evening run).  FIRST SHAPE MODEL on the shared builder (no plan seen) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: The CM&StP reached Fayette in 1874 and built the depot [NRHP nomination 78001219 (web)]; 24x48 one-storey addition built 1913 [NRHP (web)]
//  ERA: as built.
//  ESTIMATE: heights, plate height, roof form unless named in the README, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: rooms named in the NRHP nomination (waiting rooms, office with bay, passageway, baggage room, freight house in the 1913 addition); lengths ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 60, 0, 20, 15.5, 0.5, 0, 3, 0], [60, 48, -4, 24, 14, 0.4, 1, 3, 0]],
      pavs   = [],
      wins   = [[6.48, 0, 2.8, 5.5, 3.0], [6.48, 1, 2.8, 5.5, 3.0], [17.52, 0, 2.8, 5.5, 3.0], [17.52, 1, 2.8, 5.5, 3.0], [29.0, 0, 2.8, 5.5, 3.0], [49.0, 0, 2.8, 5.5, 3.0], [6.0, 2, 2.8, 5.5, 3.0], [14.0, 2, 2.8, 5.5, 3.0], [8.0, 3, 2.8, 5.5, 3.0, 1]],
      doors  = [[12.0, 1, 3.5, 8, 0], [12.0, 0, 3.5, 8, 0], [49.0, 1, 5, 8, 1], [84.0, 1, 8, 8, 2, 1], [84.0, 0, 8, 8, 2, 1]],
      bays   = [[29, 1, 10, 3]],
      chims  = [[29.0, 10.0, 23.5], [12.0, 10.0, 23.5]],
      plat   = [-8, 124, 12, 0.4],
      rooms  = [[0, 24, 0], [24, 10, 1], [34, 4, 6], [38, 22, 2]]);
