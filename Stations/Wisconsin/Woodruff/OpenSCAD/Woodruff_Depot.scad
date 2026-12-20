// =====================================================================
//  MILWAUKEE ROAD - WOODRUFF, WI DEPOT (1930 (MPL drawings 1930; dedicated June 1930))
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: Milwaukee Road Engineering Department special design - rustic log cabin station (MPL drawings B3530 etc.)
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 56 x 24 ft, plate 12.5 ft, roof, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: natural log brown (log cabin station) - ESTIMATE, logs drawn as plain walls
COL_BODY = "#6B4A2E";
COL_TRIM = "#3B2A1A";
COL_SASH = COL_TRIM;
PAINTS = [["walls", COL_BODY], ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM],
          ["roof", COL_ROOF], ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT], ["chimney", COL_BRICK], ["sash", COL_SASH]];
depot(blocks = [[0.0, 56.0, 0, 24.0, 12.5, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[4.6, 0, 2.8, 5.5, 3.0], [4.6, 1, 2.8, 5.5, 3.0], [13.8, 0, 2.8, 5.5, 3.0], [13.8, 1, 2.8, 5.5, 3.0], [22.9, 0, 2.8, 5.5, 3.0], [22.9, 1, 2.8, 5.5, 3.0], [33.5, 1, 2.8, 5.5, 3.0], [33.5, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.0, 1, 3.5, 8, 0], [47.8, 1, 6, 8, 1], [47.8, 0, 6, 8, 1]],
      bays   = [],
      chims  = [[16.5, 12.0, 22.1], [33.5, 12.0, 22.1]],
      plat   = [-8, 72.0, 12, 0.4],
      rooms  = [[0.0, 27.5, 0], [27.5, 12.0, 1], [39.5, 16.5, 2]]);
