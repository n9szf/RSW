// =====================================================================
//  MILWAUKEE ROAD - ORTONVILLE, MN DEPOT (1919-20)
//  Rib Side Works, nightly buildings 12 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: Annual report 1919: "Construction was commenced on a new station at Ortonville, Minnesota, to comply with an order of the Minnesota Railroad and Warehouse Commission"; earlier depots c.1879 (two-storey ends) and c.1909-12 one-storey, moved about 1916 with the line change toward Big Stone City (west2k).
//  ESTIMATE: everything: 24 x 80 one-storey frame, hip roof, openings, colours.
//  Shape: 80 x 24 one storey, frame, lap siding, hip roof; passenger end at x = 0, freight / baggage end at x = 80.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS (see README) - RSW default light gray / dark gray unless noted
COL_PLAT = "#8E4A36";

depot(blocks = [[0, 80, 0, 24, 11, 0.58, 0, 2.5, 0]],
      pavs   = [],
      wins   = [[5, 1, 2.8, 5.5, 3.0], [5, 0, 2.8, 5.5, 3.0], [9.9, 1, 2.8, 5.5, 3.0], [9.9, 0, 2.8, 5.5, 3.0], [37, 1, 2.8, 5.5, 3.0], [37, 0, 2.8, 5.5, 3.0], [7.0, 2, 2.8, 5.5, 3.0], [17.0, 2, 2.8, 5.5, 3.0], [12.0, 3, 2.8, 4.5, 3.5]],
      doors  = [[14, 1, 3.5, 8, 0], [14, 0, 3.5, 8, 0], [41, 1, 3.5, 8, 0], [64, 1, 8, 8, 2], [64, 0, 8, 8, 2]],
      bays   = [[26, 1, 9, 3]],
      chims  = [[20, 12.0, 21.0], [38, 12.0, 21.0]],
      plat   = [-8, 96, 12, 0.4]);
