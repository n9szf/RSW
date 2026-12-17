// =====================================================================
//  MILWAUKEE ROAD - CLARKIA, ID DEPOT (unknown)
//  Rib Side Works, nightly buildings 2026-12-16 (evening run).  FIRST SHAPE MODEL on the shared builder (no plan seen) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: Milwaukee steam changed at Clarkia: 2-8-0s St. Maries-Clarkia, 2-6-2s to Elk River [Burg, phs1102 (web)]; Clarkia station closure approved 8 January 1937 [Burg (web)]
//  ERA: as built.
//  ESTIMATE: every size, plate height, roof form unless named in the README, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 40, 0, 20, 12, 0.6, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[4.32, 0, 2.8, 5.5, 3.0], [4.32, 1, 2.8, 5.5, 3.0], [11.68, 0, 2.8, 5.5, 3.0], [11.68, 1, 2.8, 5.5, 3.0], [21.0, 0, 2.8, 5.5, 3.0], [6.0, 2, 2.8, 5.5, 3.0], [14.0, 2, 2.8, 5.5, 3.0]],
      doors  = [[8.0, 1, 3.5, 8, 0], [8.0, 0, 3.5, 8, 0], [33.0, 1, 8, 8, 2], [33.0, 0, 8, 8, 2]],
      bays   = [[21, 1, 10, 3]],
      chims  = [[21.0, 10.0, 21.0], [8.0, 10.0, 21.0]],
      plat   = [-8, 56, 12, 0.4],
      rooms  = [[0, 16, 0], [16, 10, 1], [26, 14, 3]]);
