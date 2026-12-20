// =====================================================================
//  MILWAUKEE ROAD - PIEDMONT, MT DEPOT (about 1908 (line built 1907-08; MPL 1907 standard two-storey depot plan lists Piedmont))
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: CM&StP 'Standard Two Story Depot with Living Rooms for Western Lines', 1907, J. A. Lindstraud (MPL 7678); also used at Terry, Roundup, Musselshell
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 56 x 24 ft, plate 20 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0.0, 56.0, 0, 24.0, 20, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[6.9, 0, 2.8, 5.5, 3.0], [6.9, 1, 2.8, 5.5, 3.0], [19.8, 0, 2.8, 5.5, 3.0], [49.1, 0, 2.8, 5.5, 3.0], [49.1, 1, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.0, 1, 3.5, 8, 0], [34.0, 1, 8, 8, 2], [34.0, 0, 8, 8, 2], [45.3, 1, 3.5, 8, 0]],
      bays   = [[19.8, 1, 10, 3]],
      chims  = [[8.3, 12.0, 29.6], [19.8, 12.0, 29.6]],
      plat   = [-8, 72.0, 12, 0.4],
      rooms  = [[0.0, 13.8, 0], [13.8, 12.0, 1], [25.8, 16.5, 3], [42.3, 13.7, 5]]);
