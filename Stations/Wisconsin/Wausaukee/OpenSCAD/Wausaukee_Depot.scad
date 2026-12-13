// =====================================================================
//  MILWAUKEE ROAD - WAUSAUKEE, WI DEPOT (about 1883)
//  Rib Side Works, nightly buildings 12 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: circa 1883 Milwaukee & Northern depot, Milwaukee Road by the 1960s (Milwaukee & Northern main line page, MNRHS).
//  ESTIMATE: everything: 20 x 56 frame, gable roof, openings, colours.
//  Shape: 56 x 20 one storey, frame, lap siding, gable roof; passenger end at x = 0, freight / baggage end at x = 56.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS (see README) - RSW default light gray / dark gray unless noted
COL_PLAT = "#8E4A36";

depot(blocks = [[0, 56, 0, 20, 12, 0.67, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[5, 1, 2.8, 5.5, 3.0], [5, 0, 2.8, 5.5, 3.0], [5.0, 2, 2.8, 5.5, 3.0], [15.0, 2, 2.8, 5.5, 3.0], [10.0, 3, 2.8, 4.5, 3.5]],
      doors  = [[9, 1, 3.5, 8, 0], [9, 0, 3.5, 8, 0], [26, 1, 3.5, 8, 0], [43, 1, 8, 8, 2], [43, 0, 8, 8, 2]],
      bays   = [[17, 1, 9, 3]],
      chims  = [[15, 10.0, 21.7], [25, 10.0, 21.7]],
      plat   = [-8, 72, 12, 0.4]);
