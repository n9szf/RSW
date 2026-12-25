// =====================================================================
//  MILWAUKEE ROAD - EMMETSBURG, IA DEPOT (unknown (1880s?))
//  Rib Side Works, nightly buildings 12 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: single-storey wooden depot, signal and Cargill elevator behind ("CMStP&P Depot 1976 Emmetsburg, Iowa" postcard, Iowa Heritage Digital Collections, educational use only).
//  ESTIMATE: size 24 x 70, hip roof, openings, colours, built year.
//  Shape: 70 x 24 one storey, frame, lap siding, hip roof; passenger end at x = 0, freight / baggage end at x = 70.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS (see README) - RSW default light gray / dark gray unless noted
COL_PLAT = "#8E4A36";

depot(blocks = [[0, 70, 0, 24, 12, 0.58, 0, 2.5, 0]],
      pavs   = [],
      wins   = [[5, 1, 2.8, 5.5, 3.0], [5, 0, 2.8, 5.5, 3.0], [8.9, 1, 2.8, 5.5, 3.0], [17.1, 0, 2.8, 5.5, 3.0], [40.1, 1, 2.8, 5.5, 3.0], [37, 0, 2.8, 5.5, 3.0], [7.0, 2, 2.8, 5.5, 3.0], [17.0, 2, 2.8, 5.5, 3.0], [12.0, 3, 2.8, 4.5, 3.5]],
      doors  = [[13, 1, 3.5, 8, 0], [13, 0, 3.5, 8, 0], [36, 1, 3.5, 8, 0], [56, 1, 8, 8, 2], [56, 0, 8, 8, 2]],
      bays   = [[23, 1, 9, 3]],
      chims  = [[19, 12.0, 22.0], [34, 12.0, 22.0]],
      plat   = [-8, 86, 12, 0.4]);
