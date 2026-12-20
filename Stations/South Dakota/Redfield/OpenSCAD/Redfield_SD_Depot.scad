// =====================================================================
//  MILWAUKEE ROAD - REDFIELD, SD DEPOT (probably 1881 or soon after (Milwaukee Road Mitchell-Aberdeen line built 1881))
//  Rib Side Works, nightly buildings 2026-12-19 (evening run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found - probably a Milwaukee Road standard frame combination depot (guess)
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: (size 72 x 24 ft ESTIMATE) plate 12.5 ft, roof, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: default Milwaukee Road light gray body, dark gray trim (no colour photo found)
depot(blocks = [[0.0, 72.0, 0, 24.0, 12.5, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[39.5, 0, 2.8, 5.5, 3.0], [54.7, 0, 2.8, 5.5, 3.0], [54.7, 1, 2.8, 5.5, 3.0], [63.3, 0, 2.8, 5.5, 3.0], [63.3, 1, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[16.5, 1, 8, 8, 2], [16.5, 0, 8, 8, 2], [49.5, 1, 3.5, 8, 0], [49.5, 0, 3.5, 8, 0]],
      bays   = [[39.5, 1, 10, 3]],
      chims  = [[39.5, 12.0, 22.1], [59.0, 12.0, 22.1]],
      plat   = [-8, 88.0, 12, 0.4],
      rooms  = [[0.0, 33.0, 3], [33.0, 13.0, 1], [46.0, 26.0, 0]]);
