// =====================================================================
//  MILWAUKEE ROAD - CHILLICOTHE, MO DEPOT (probably about 1887 (MPL record gives 'ca. 1887'; Kansas City line opened 1887))
//  Rib Side Works, nightly buildings 2026-12-19 (evening run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: (size 80 x 24 ft ESTIMATE) plate 12.5 ft, roof, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: default Milwaukee Road light gray body, dark gray trim (no colour photo found)
depot(blocks = [[0.0, 80.0, 0, 24.0, 12.5, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[49.0, 0, 2.8, 5.5, 3.0], [63.3, 0, 2.8, 5.5, 3.0], [63.3, 1, 2.8, 5.5, 3.0], [71.7, 0, 2.8, 5.5, 3.0], [71.7, 1, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[15.5, 1, 8, 8, 2], [15.5, 0, 8, 8, 2], [37.0, 1, 6, 8, 1], [37.0, 0, 6, 8, 1], [58.5, 1, 3.5, 8, 0], [58.5, 0, 3.5, 8, 0]],
      bays   = [[49.0, 1, 10, 3]],
      chims  = [[49.0, 12.0, 22.1], [67.5, 12.0, 22.1]],
      plat   = [-8, 96.0, 12, 0.4],
      rooms  = [[0.0, 31.0, 3], [31.0, 12.0, 2], [43.0, 12.0, 1], [55.0, 25.0, 0]]);
