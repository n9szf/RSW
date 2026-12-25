// =====================================================================
//  MILWAUKEE ROAD - WELLS, MN DEPOT AND LUNCHROOM (1902-03, J. U. Nettenstrom)
//  Rib Side Works, nightly buildings 2026-12-16.  FIRST SHAPE MODEL on the shared builder (no plan found yet - first shape) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: NRHP 1980 (#80004263) 'CM StP&P Depot and Lunchroom': one-storey brick on limestone, flared hip roof with eave braces, bays on both sides, waiting room, agent's office in the middle, freight room at one end; separate brick lunchroom (now a house).
//  ERA: as built, about 1905.
//  ESTIMATE: size 24 x 80, plate 13 ft, every opening, room lengths, lunchroom size 20 x 30 and place, shade of red.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from description (NRHP / MHPI 1979: waiting room, office in the middle, freight room at the end) - room lengths ESTIMATE:
//   waiting room 0-30 ft, agent's office 30-44 ft, freight room 44-80 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// Chimneys raised 24 Dec 2026 (Tom) to about 3 ft above the nearby roof: ESTIMATE, no drawing. They ended at or below the roof.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";
COL_BRICK = "#8A3B2C";   // painted red brick (photos; shade ESTIMATE)
COL_STONE = "#B7AE9A";   // limestone foundation
depot(blocks = [[0, 80, 0, 24, 13, 0.55, 3, 3.5, 2], [-46, 30, 2, 20, 11, 0.55, 3, 2.5, 2]],
      pavs   = [],
      wins   = [[5.0, 0, 2.8, 5.5, 3.0], [5.0, 1, 2.8, 5.5, 3.0], [19.1, 0, 2.8, 5.5, 3.0], [25.0, 0, 2.8, 5.5, 3.0], [25.0, 1, 2.8, 5.5, 3.0], [37.0, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[15.0, 1, 3.5, 8, 0], [15.0, 0, 3.5, 8, 0], [53.0, 0, 8, 8, 2], [53.0, 1, 8, 8, 2], [71.0, 0, 8, 8, 2], [71.0, 1, 8, 8, 2]],
      bays   = [[37, 1, 10, 3], [37, 0, 10, 3]],
      chims  = [[15.0, 12.0, 26], [37.0, 12.0, 26]],
      plat   = [-8, 96, 12, 0.4],
      rooms  = [[0, 30, 0], [30, 14, 1], [44, 36, 3]]);
