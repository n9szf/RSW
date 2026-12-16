// =====================================================================
//  MILWAUKEE ROAD - CANTON, SD DEPOT (1907, CM&StP B&B Dept.)
//  Rib Side Works, nightly buildings 2026-12-16.  FIRST SHAPE MODEL on the shared builder (no plan found yet - first shape) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: 1907 drawing MPL 6236 (architect catalogued as J. A. Lindstraud); men's and ladies' waiting rooms, ticket office, express room and cafe (SD railroad context study and local sources); moved 1997 and restored.
//  ERA: as built, about 1910.
//  ESTIMATE: size 26 x 100, material (frame), hip roof, plate 13 ft, every opening, room order and lengths, colours (RSW default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms rooms named in sources (cafe, ladies' and men's waiting rooms, ticket office, express room, freight) - order and lengths ESTIMATE:
//   cafe / store 0-18 ft, women's waiting room 18-34 ft, agent's office 34-46 ft, waiting room 46-64 ft, baggage and express 64-76 ft, freight room 76-100 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";

depot(blocks = [[0, 100, 0, 26, 13, 0.55, 0, 3.5, 0]],
      pavs   = [],
      wins   = [[4.5, 0, 2.8, 5.5, 3.0], [4.5, 1, 2.8, 5.5, 3.0], [13.5, 0, 2.8, 5.5, 3.0], [13.5, 1, 2.8, 5.5, 3.0], [22.0, 0, 2.8, 5.5, 3.0], [22.0, 1, 2.8, 5.5, 3.0], [30.0, 0, 2.8, 5.5, 3.0], [40.0, 0, 2.8, 5.5, 3.0], [50.5, 0, 2.8, 5.5, 3.0], [50.5, 1, 2.8, 5.5, 3.0], [59.5, 0, 2.8, 5.5, 3.0], [7.8, 2, 2.8, 5.5, 3.0], [18.2, 2, 2.8, 5.5, 3.0]],
      doors  = [[9.0, 0, 3.5, 8, 0], [26.0, 1, 3.5, 8, 0], [55.0, 1, 3.5, 8, 0], [70.0, 0, 5, 8, 1], [70.0, 1, 5, 8, 1], [88.0, 0, 8, 8, 2], [88.0, 1, 8, 8, 2]],
      bays   = [[40, 1, 10, 3]],
      chims  = [[26.0, 13.0, 23.1], [40.0, 13.0, 23.1]],
      plat   = [-8, 116, 12, 0.4],
      rooms  = [[0, 18, 6], [18, 16, 4], [34, 12, 1], [46, 18, 0], [64, 12, 2], [76, 24, 3]]);
