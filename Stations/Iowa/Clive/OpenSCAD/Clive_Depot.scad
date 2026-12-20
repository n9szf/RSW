// =====================================================================
//  MILWAUKEE ROAD - CLIVE, IA DEPOT (about 1882 per Wikipedia (line opened 1882 as St. Louis-Des Moines Northern); the restored building may be a replica)
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 40 x 20 ft, plate 12.5 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0.0, 40.0, 0, 20.0, 12.5, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[6.3, 0, 2.8, 5.5, 3.0], [6.3, 1, 2.8, 5.5, 3.0], [18.7, 0, 2.8, 5.5, 3.0], [6.0, 2, 2.8, 5.5, 3.0], [14.0, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.0, 1, 3.5, 8, 0], [32.4, 1, 8, 8, 2], [32.4, 0, 8, 8, 2], [10.0, 3, 8, 8, 2]],
      bays   = [[18.7, 1, 10, 3]],
      chims  = [[7.6, 10.0, 21.0], [18.7, 10.0, 21.0]],
      plat   = [-8, 56.0, 12, 0.4],
      rooms  = [[0.0, 12.7, 0], [12.7, 12.0, 1], [24.7, 15.3, 3]]);
