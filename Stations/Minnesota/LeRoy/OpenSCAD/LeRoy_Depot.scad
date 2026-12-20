// =====================================================================
//  MILWAUKEE ROAD - LEROY, MN DEPOT (ca. 1893 (MPL record date; second depot on the site))
//  Rib Side Works, nightly buildings 2026-12-19 (evening run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: unknown - probably a Milwaukee standard frame combination depot
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: (size 60 x 24 ft ESTIMATE) plate 12.5 ft, roof, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: default Milwaukee Road light gray body, dark gray trim (no colour photo found)
depot(blocks = [[0.0, 60.0, 0, 24.0, 12.5, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[7.3, 0, 2.8, 5.5, 3.0], [7.3, 1, 2.8, 5.5, 3.0], [14.7, 0, 2.8, 5.5, 3.0], [14.7, 1, 2.8, 5.5, 3.0], [27.5, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.5, 1, 3.5, 8, 0], [3.5, 0, 3.5, 8, 0], [46.5, 1, 8, 8, 2], [46.5, 0, 8, 8, 2]],
      bays   = [],
      chims  = [[11.0, 12.0, 22.1], [27.5, 12.0, 22.1]],
      plat   = [-8, 76.0, 12, 0.4],
      rooms  = [[0.0, 22.0, 0], [22.0, 11.0, 1], [33.0, 27.0, 3]]);
