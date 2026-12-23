// =====================================================================
//  MILWAUKEE ROAD - STILLWATER, MN DEPOT
//  Rib Side Works, batch of 75 stations, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: date and basics documented, sizes guessed.  Built: 1883.
//  Plan: none found.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: Size, wall height, roof shape, every opening, room layout and colours are guesses.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence) - body is brick
depot(blocks = [[0, 100, 0, 36, 14, 0.6, 1, 3, 2]],
      pavs   = [],
      wins   = [[10, 0, 3, 6, 3], [10, 1, 3, 6, 3], [18, 2, 3, 6, 3]],
      doors  = [[27, 0, 8, 8.5, 2], [27, 1, 8, 8.5, 2], [45, 0, 8, 8.5, 2], [45, 1, 8, 8.5, 2], [63, 0, 8, 8.5, 2], [63, 1, 8, 8.5, 2], [81, 0, 8, 8.5, 2], [81, 1, 8, 8.5, 2], [4, 0, 3.5, 8, 0]],
      bays   = [],
      chims  = [[8, 18, 28.3]],
      plat   = [-8, 116, 12, 0.4],
      rooms  = [[0, 16, 1], [16, 84, 3]]);
