// =====================================================================
//  MILWAUKEE ROAD - GENOA, IL DEPOT (1882 (Kishwaukee Valley Heritage Society); line opened about 1876)
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: (size 108 x 24 ft from the sources) plate 12.5 ft, roof, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: gold with maroon trim (original colours found when repainted 1990)
COL_BODY = "#C9A23A";
COL_TRIM = "#6B1E1E";
COL_SASH = COL_TRIM;
PAINTS = [["walls", COL_BODY], ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM],
          ["roof", COL_ROOF], ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT], ["chimney", COL_BRICK], ["sash", COL_SASH]];
depot(blocks = [[0.0, 108.0, 0, 24.0, 12.5, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[5.0, 0, 2.8, 5.5, 3.0], [7.1, 1, 2.8, 5.5, 3.0], [15.0, 0, 2.8, 5.5, 3.0], [15.0, 1, 2.8, 5.5, 3.0], [25.0, 0, 2.8, 5.5, 3.0], [25.0, 1, 2.8, 5.5, 3.0], [36.0, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.0, 1, 3.5, 8, 0], [50.0, 1, 6, 8, 1], [50.0, 0, 6, 8, 1], [83.0, 1, 8, 8, 2], [83.0, 0, 8, 8, 2], [12.0, 3, 8, 8, 2]],
      bays   = [[36.0, 1, 10, 3]],
      chims  = [[18.0, 12.0, 22.1], [36.0, 12.0, 22.1]],
      plat   = [-8, 124.0, 12, 0.4],
      rooms  = [[0.0, 30.0, 0], [30.0, 12.0, 1], [42.0, 16.0, 2], [58.0, 50.0, 3]]);
