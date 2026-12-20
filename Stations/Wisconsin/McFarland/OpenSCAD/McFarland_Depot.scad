// =====================================================================
//  MILWAUKEE ROAD - MCFARLAND, WI DEPOT (probably about 1881-83 (second depot; the first, built by William H. McFarland about 1855-56, was moved off the railroad in 1881-83, so its replacement probably dates from then))
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 48 x 24 ft, plate 12.5 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0.0, 48.0, 0, 24.0, 12.5, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[8.2, 0, 2.8, 5.5, 3.0], [8.2, 1, 2.8, 5.5, 3.0], [22.4, 1, 2.8, 5.5, 3.0], [22.4, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.0, 1, 3.5, 8, 0], [38.2, 1, 8, 8, 2], [38.2, 0, 8, 8, 2], [12.0, 3, 8, 8, 2]],
      bays   = [],
      chims  = [[9.8, 12.0, 22.1], [22.4, 12.0, 22.1]],
      plat   = [-8, 64.0, 12, 0.4],
      rooms  = [[0.0, 16.4, 0], [16.4, 12.0, 1], [28.4, 19.6, 3]]);
