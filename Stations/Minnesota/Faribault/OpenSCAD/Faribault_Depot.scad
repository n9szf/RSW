// =====================================================================
//  MILWAUKEE ROAD - FARIBAULT, MN DEPOT (1882 (west2k, Rice County Journal 31 Aug 1882); ICC record says ca. 1897)
//  Rib Side Works, nightly buildings 2026-12-15.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: brick passenger depot begun 1882 (Rice County Journal via west2k); remodeled or enlarged 1944 (1944 annual report); ICC valuation photo 1918 (MPL MilwRoad 7411, public domain); stands in business use at 2nd St NW and 9th Ave NW.
//  ERA: as built, brick (ESTIMATE form).
//  ESTIMATE: size 26 x 80, hip roof, plate 14 ft, openings, rooms, brick red and dark trim.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE:
//   women's waiting room 0-22 ft, waiting room 22-46 ft, agent's office 46-58 ft, baggage and express 58-80 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BRICK = "#8E4A36";   // ESTIMATE brick red
COL_PLAT = "#9A948A";

depot(blocks = [[0, 80, 0, 26, 14, 0.5, 0, 3, 2]],
      pavs   = [],
      wins   = [[9.5, 0, 2.8, 5.5, 3.0], [9.5, 1, 2.8, 5.5, 3.0], [16.5, 0, 2.8, 5.5, 3.0], [16.5, 1, 2.8, 5.5, 3.0], [32.0, 0, 2.8, 5.5, 3.0], [32.0, 1, 2.8, 5.5, 3.0], [40.0, 0, 2.8, 5.5, 3.0], [40.0, 1, 2.8, 5.5, 3.0], [52.0, 0, 2.8, 5.5, 3.0], [7.8, 2, 2.8, 5.5, 3.0], [7.8, 3, 2.8, 4.5, 3.5], [18.2, 2, 2.8, 5.5, 3.0], [18.2, 3, 2.8, 4.5, 3.5]],
      doors  = [[4, 1, 3.5, 8, 0], [4, 0, 3.5, 8, 0], [26, 1, 3.5, 8, 0], [26, 0, 3.5, 8, 0], [69.0, 0, 6, 8, 2], [69.0, 1, 6, 8, 2]],
      bays   = [[52.0, 1, 9, 3]],
      chims  = [[11.0, 13.0, 23.5], [34.0, 13.0, 23.5]],
      plat   = [-8, 96, 12, 0.4],
      rooms  = [[0, 22, 4], [22, 24, 0], [46, 12, 1], [58, 22, 2]]);
