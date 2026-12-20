// =====================================================================
//  MILWAUKEE ROAD - ROUNDUP, MT DEPOT (about 1907-08 (Milwaukee arrived 1907; built to the 1907 standard two-storey depot plan, MPL 7678))
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: Milwaukee standard two-storey depot with living rooms for western lines, 1907, J. A. Lindstrand (MPL 7678)
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 72 x 24 ft, plate 20 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0.0, 72.0, 0, 24.0, 20, 0.5, 0, 2.5, 0]],
      pavs   = [],
      wins   = [[7.9, 0, 2.8, 5.5, 3.0], [7.9, 1, 2.8, 5.5, 3.0], [21.8, 0, 2.8, 5.5, 3.0], [64.1, 0, 2.8, 5.5, 3.0], [64.1, 1, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.0, 1, 3.5, 8, 0], [32.5, 1, 6, 8, 1], [32.5, 0, 6, 8, 1], [46.8, 1, 8, 8, 2], [46.8, 0, 8, 8, 2], [59.2, 1, 3.5, 8, 0]],
      bays   = [[21.8, 1, 10, 3]],
      chims  = [[9.5, 12.0, 29.0], [21.8, 12.0, 29.0]],
      plat   = [-8, 88.0, 12, 0.4],
      rooms  = [[0.0, 15.8, 0], [15.8, 12.0, 1], [27.8, 9.5, 2], [37.3, 18.9, 3], [56.2, 15.8, 5]]);
