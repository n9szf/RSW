// =====================================================================
//  MILWAUKEE ROAD - COUNCIL BLUFFS, IA DEPOT (1899 (Rock Island union depot; the Milwaukee used it from about 1939). Milwaukee's own earlier depot about 1882 (MPL proposed-depot drawings ca. 1882, revised 1918))
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: CRI&P Chief Engineer with John Volk & Co. (NRHP); Romanesque Revival
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 130 x 32 ft, plate 16 ft, roof pitch, openings, room lengths.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: description.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: from photos
COL_BRICK = "#7A3A2C";
PAINTS = [["walls", COL_BODY], ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM],
          ["roof", COL_ROOF], ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT], ["chimney", COL_BRICK], ["sash", COL_SASH]];
depot(blocks = [[0.0, 130.0, 0, 32.0, 16, 0.5, 0, 2, 2]],
      pavs   = [],
      wins   = [[5.1, 0, 2.8, 5.5, 3.0], [5.1, 1, 2.8, 5.5, 3.0], [15.4, 0, 2.8, 5.5, 3.0], [15.4, 1, 2.8, 5.5, 3.0], [25.6, 0, 2.8, 5.5, 3.0], [25.6, 1, 2.8, 5.5, 3.0], [35.9, 0, 2.8, 5.5, 3.0], [35.9, 1, 2.8, 5.5, 3.0], [46.2, 0, 2.8, 5.5, 3.0], [46.2, 1, 2.8, 5.5, 3.0], [57.3, 0, 2.8, 5.5, 3.0], [69.3, 0, 2.8, 5.5, 3.0], [69.3, 1, 2.8, 5.5, 3.0], [81.2, 0, 2.8, 5.5, 3.0], [81.2, 1, 2.8, 5.5, 3.0], [93.2, 0, 2.8, 5.5, 3.0], [93.2, 1, 2.8, 5.5, 3.0], [9.6, 2, 2.8, 5.5, 3.0], [22.4, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.0, 1, 3.5, 8, 0], [66.3, 1, 3.5, 8, 0], [114.6, 1, 6, 8, 1], [114.6, 0, 6, 8, 1]],
      bays   = [[57.3, 1, 10, 3]],
      chims  = [[30.8, 16.0, 27.0], [57.3, 16.0, 27.0]],
      plat   = [-8, 146.0, 12, 0.4],
      rooms  = [[0.0, 51.3, 0], [51.3, 12.0, 1], [63.3, 35.9, 4], [99.2, 30.8, 2]]);
