// =====================================================================
//  MILWAUKEE ROAD - SAC CITY, IA DEPOT (about 1900 (line opened 1899; MPL standard plan dated 1900 lists Sac City))
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: Milwaukee standard 24 x 64 ft depot, J. U. Nettenstrom, 1900 (MPL 6300), also built at Rockwell City and Storm Lake
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: (size 64 x 24 ft from the sources) plate 12.5 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0.0, 64.0, 0, 24.0, 12.5, 0.5, 0, 2.5, 0]],
      pavs   = [],
      wins   = [[5.9, 0, 2.8, 5.5, 3.0], [5.9, 1, 2.8, 5.5, 3.0], [17.7, 0, 2.8, 5.5, 3.0], [17.7, 1, 2.8, 5.5, 3.0], [29.6, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.0, 1, 3.5, 8, 0], [49.8, 1, 8, 8, 2], [49.8, 0, 8, 8, 2], [12.0, 3, 8, 8, 2]],
      bays   = [[29.6, 1, 10, 3]],
      chims  = [[14.2, 12.0, 21.5], [29.6, 12.0, 21.5]],
      plat   = [-8, 80.0, 12, 0.4],
      rooms  = [[0.0, 23.6, 0], [23.6, 12.0, 1], [35.6, 28.4, 3]]);
