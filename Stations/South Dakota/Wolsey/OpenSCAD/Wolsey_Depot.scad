// =====================================================================
//  MILWAUKEE ROAD - WOLSEY, SD DEPOT (about 1883)
//  Rib Side Works, nightly buildings 12 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: Milwaukee "south line" built through Wolsey in 1883 (C&NW came 1881); T. R. Hulbert was agent at the Milwaukee station for 20 years (1917 county history).
//  ESTIMATE: everything: 22 x 60 frame combination depot, gable roof, openings, colours.
//  Shape: 60 x 22 one storey, frame, lap siding, gable roof; passenger end at x = 0, freight / baggage end at x = 60.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS (see README) - RSW default light gray / dark gray unless noted
COL_PLAT = "#8E4A36";

depot(blocks = [[0, 60, 0, 22, 12, 0.67, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[5, 1, 2.8, 5.5, 3.0], [5, 0, 2.8, 5.5, 3.0], [26.9, 1, 2.8, 5.5, 3.0], [29, 0, 2.8, 5.5, 3.0], [6.0, 2, 2.8, 5.5, 3.0], [16.0, 2, 2.8, 5.5, 3.0], [11.0, 3, 2.8, 4.5, 3.5]],
      doors  = [[11, 1, 3.5, 8, 0], [11, 0, 3.5, 8, 0], [31, 1, 3.5, 8, 0], [48, 1, 8, 8, 2], [48, 0, 8, 8, 2]],
      bays   = [[20, 1, 9, 3]],
      chims  = [[17, 11.0, 22.4], [29, 11.0, 22.4]],
      plat   = [-8, 76, 12, 0.4]);
