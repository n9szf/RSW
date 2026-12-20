// =====================================================================
//  MILWAUKEE ROAD - BRITTON, SD DEPOT (probably about 1884-86 (town founded 1884 as a stop on the Milwaukee; exact depot date not found))
//  Rib Side Works, nightly buildings 2026-12-19 (evening run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found - probably a Milwaukee standard frame combination depot (ESTIMATE)
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: (size 64 x 24 ft ESTIMATE) plate 12.5 ft, roof, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: default Milwaukee Road light gray body, dark gray trim (no colour photo found)
depot(blocks = [[0.0, 64.0, 0, 24.0, 12.5, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[35.0, 0, 2.8, 5.5, 3.0], [48.7, 0, 2.8, 5.5, 3.0], [48.7, 1, 2.8, 5.5, 3.0], [56.3, 0, 2.8, 5.5, 3.0], [56.3, 1, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[14.5, 1, 8, 8, 2], [14.5, 0, 8, 8, 2], [44.5, 1, 3.5, 8, 0], [44.5, 0, 3.5, 8, 0]],
      bays   = [[35.0, 1, 10, 3]],
      chims  = [[35.0, 12.0, 22.1], [52.5, 12.0, 22.1]],
      plat   = [-8, 80.0, 12, 0.4],
      rooms  = [[0.0, 29.0, 3], [29.0, 12.0, 1], [41.0, 23.0, 0]]);
