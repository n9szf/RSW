// =====================================================================
//  MILWAUKEE ROAD - DELMAR, IA DEPOT (c.1905 (moved 1914 to new concrete foundation when tracks we)
//  Rib Side Works, nightly buildings 2026-12-16 (evening run).  FIRST SHAPE MODEL on the shared builder (no plan seen) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: Two railroads finished track to Delmar on the same day about an hour apart, making Delmar Junction; the Sabula, Ackley & Dakota came a year later [delmariowa.com (web)]; Present depot c.1905, moved 1914 with track relocation and second track [NRHP nomination]
//  ERA: as built.
//  ESTIMATE: heights, plate height, roof form unless named in the README, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: rooms named in the NRHP nomination (west waiting room, hall, agent's office with bay, east waiting room, freight room at the east end); lengths ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 52, 0, 24, 13, 0.6, 3, 3, 0], [52, 46, 0, 24, 12, 0.45, 0, 2, 0]],
      pavs   = [],
      wins   = [[4.86, 0, 2.8, 5.5, 3.0], [4.86, 1, 2.8, 5.5, 3.0], [13.14, 0, 2.8, 5.5, 3.0], [13.14, 1, 2.8, 5.5, 3.0], [28.0, 0, 2.8, 5.5, 3.0], [38.86, 0, 2.8, 5.5, 3.0], [38.86, 1, 2.8, 5.5, 3.0], [47.14, 0, 2.8, 5.5, 3.0], [47.14, 1, 2.8, 5.5, 3.0], [7.2, 2, 2.8, 5.5, 3.0], [16.8, 2, 2.8, 5.5, 3.0], [12.0, 3, 2.8, 5.5, 3.0, 1]],
      doors  = [[9.0, 1, 3.5, 8, 0], [9.0, 0, 3.5, 8, 0], [43.0, 1, 3.5, 8, 0], [75.0, 1, 8, 8, 2, 1], [75.0, 0, 8, 8, 2, 1]],
      bays   = [[28, 1, 10, 3]],
      chims  = [[20.0, 12.0, 23.2], [9.0, 12.0, 23.2]],
      plat   = [-8, 114, 12, 0.4],
      rooms  = [[0, 18, 0], [18, 4, 6], [22, 12, 1], [34, 18, 0]]);
