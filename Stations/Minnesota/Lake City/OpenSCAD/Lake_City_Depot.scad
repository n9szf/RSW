// =====================================================================
//  MILWAUKEE ROAD - LAKE CITY, MN DEPOT (1899)
//  Rib Side Works, nightly buildings 12 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: 24 x 144 passenger station, J. U. Nettenstrom, B&B Dept. 1899 (MPL 6195, 6306, 6307 - Album of Depot Plans); burned 6 Aug 1921, replaced on the same site, opened 7 Dec 1923 (west2k).
//  ESTIMATE: plate 12, hip roof 7 in 12, frame lap siding, window and door layout, baggage end, all heights; RSW default colours.
//  Shape: 144 x 24 one storey, frame, lap siding, hip roof; passenger end at x = 0, freight / baggage end at x = 144.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS (see README) - RSW default light gray / dark gray unless noted
COL_PLAT = "#8E4A36";

depot(blocks = [[0, 144, 0, 24, 12, 0.58, 0, 2.5, 0]],
      pavs   = [],
      wins   = [[5, 1, 2.8, 5.5, 3.0], [5, 0, 2.8, 5.5, 3.0], [13, 1, 2.8, 5.5, 3.0], [13, 0, 2.8, 5.5, 3.0], [21, 1, 2.8, 5.5, 3.0], [21, 0, 2.8, 5.5, 3.0], [29, 1, 2.8, 5.5, 3.0], [29, 0, 2.8, 5.5, 3.0], [37, 1, 2.8, 5.5, 3.0], [37, 0, 2.8, 5.5, 3.0], [61, 1, 2.8, 5.5, 3.0], [61, 0, 2.8, 5.5, 3.0], [69, 1, 2.8, 5.5, 3.0], [69, 0, 2.8, 5.5, 3.0], [77, 1, 2.8, 5.5, 3.0], [77, 0, 2.8, 5.5, 3.0], [7.0, 2, 2.8, 5.5, 3.0], [17.0, 2, 2.8, 5.5, 3.0], [12.0, 3, 2.8, 4.5, 3.5]],
      doors  = [[26, 1, 3.5, 8, 0], [26, 0, 3.5, 8, 0], [73, 1, 3.5, 8, 0], [115, 1, 8, 8, 2], [115, 0, 8, 8, 2]],
      bays   = [[48, 1, 9, 3]],
      chims  = [[32, 12.0, 22.0], [69, 12.0, 22.0]],
      plat   = [-8, 160, 12, 0.4]);
