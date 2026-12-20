// =====================================================================
//  MILWAUKEE ROAD - GERALDINE, MT DEPOT (1913-14 (begun December 1913, opened 23 January 1914; NRHP))
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: Custom design, 'patterned after the California bungalow'; builder/superintendent John Swanson
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: (size 96 x 24 ft from the sources) plate 12.5 ft, roof, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: description.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee orange with maroon trim (1995 repaint in the historic scheme)
COL_BODY = "#C8742E";
COL_TRIM = "#6B1E1E";
COL_SASH = COL_TRIM;
PAINTS = [["walls", COL_BODY], ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM],
          ["roof", COL_ROOF], ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT], ["chimney", COL_BRICK], ["sash", COL_SASH]];
depot(blocks = [[0.0, 96.0, 0, 24.0, 12.5, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[37.5, 0, 2.8, 5.5, 3.0], [50.0, 0, 2.8, 5.5, 3.0], [50.0, 1, 2.8, 5.5, 3.0], [63.1, 0, 2.8, 5.5, 3.0], [63.1, 1, 2.8, 5.5, 3.0], [76.3, 0, 2.8, 5.5, 3.0], [76.3, 1, 2.8, 5.5, 3.0], [89.4, 0, 2.8, 5.5, 3.0], [89.4, 1, 2.8, 5.5, 3.0], [7.199999999999999, 3, 2.8, 5.5, 3.0], [16.799999999999997, 3, 2.8, 5.5, 3.0]],
      doors  = [[15.8, 1, 8, 8, 2], [15.8, 0, 8, 8, 2], [46.5, 1, 3.5, 8, 0], [72.7, 1, 3.5, 8, 0]],
      bays   = [[37.5, 1, 10, 3]],
      chims  = [[18.9, 12.0, 22.1], [37.5, 12.0, 22.1]],
      plat   = [-8, 112.0, 12, 0.4],
      rooms  = [[0.0, 31.5, 3], [31.5, 12.0, 1], [43.5, 26.2, 0], [69.7, 26.3, 0]]);
