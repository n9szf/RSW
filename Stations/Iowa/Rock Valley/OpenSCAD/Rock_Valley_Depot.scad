// =====================================================================
//  MILWAUKEE ROAD - ROCK VALLEY, IA DEPOT (unknown (line and town 1879))
//  Rib Side Works, nightly buildings 2026-12-16 (evening run).  FIRST SHAPE MODEL on the shared builder (no plan seen) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: Town platted 1879 by Col. Warren and the Chicago Milwaukee & St. Paul Railway on Warren's land [City of Rock Valley history page (web)]; A railroad agent also ran 'Jacobs Tours' to places in the U.S. and abroad [City of Rock Valley history page (web)]
//  ERA: as built.
//  ESTIMATE: every size, plate height, roof form unless named in the README, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 52, 0, 24, 13, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[5.4, 0, 2.8, 5.5, 3.0], [5.4, 1, 2.8, 5.5, 3.0], [14.6, 0, 2.8, 5.5, 3.0], [14.6, 1, 2.8, 5.5, 3.0], [26.0, 0, 2.8, 5.5, 3.0], [7.2, 2, 2.8, 5.5, 3.0], [16.8, 2, 2.8, 5.5, 3.0]],
      doors  = [[10.0, 1, 3.5, 8, 0], [10.0, 0, 3.5, 8, 0], [42.0, 1, 8, 8, 2], [42.0, 0, 8, 8, 2]],
      bays   = [[26, 1, 10, 3]],
      chims  = [[26.0, 12.0, 22.6], [10.0, 12.0, 22.6]],
      plat   = [-8, 68, 12, 0.4],
      rooms  = [[0, 20, 0], [20, 12, 1], [32, 20, 3]]);
