// =====================================================================
//  MILWAUKEE ROAD - GRAYLAND (CHICAGO), IL DEPOT
//  Rib Side Works, nightly buildings 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found.
//  Built: 1873 (built by John Gray and deeded to the CM&StP).
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built (about 1873-1900).
//  ESTIMATE: size 36 x 18 ft, plate 11 ft, roof pitch, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photo checked)
depot(blocks = [[0, 36, 0, 18, 11, 0.55, 0, 1.5, 0]],
      pavs   = [],
      wins   = [[15.0, 0, 2.8, 5.5, 4.0], [15.0, 1, 2.8, 5.5, 4.0], [25.0, 0, 2.8, 5.5, 4.0], [9.0, 2, 2.8, 5.5, 4.0]],
      doors  = [[5.0, 0, 3.5, 8, 0], [5.0, 1, 3.5, 8, 0], [33.0, 0, 6, 8, 1], [33.0, 1, 6, 8, 1]],
      bays   = [[25.0, 1, 8, 3]],
      chims  = [[25.0, 9.0, 18.95]],
      plat   = [-8, 52, 12, 0.4],
      rooms  = [[0, 20, 0], [20, 10, 1], [30, 6, 2]]);
