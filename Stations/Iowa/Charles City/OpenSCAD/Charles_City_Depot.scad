// =====================================================================
//  MILWAUKEE ROAD - CHARLES CITY, IA DEPOT (1912)
//  Rib Side Works, nightly buildings 12 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: 1912 depot, brick (tuckpointing in the 2023 work), new roof; stood about 100 years at N. Main St. and N. Grand Ave.; moved by Thein Moving in Oct 2021 (Charles City Press, towns-and-nature blog).
//  ESTIMATE: size 26 x 90, one storey, hip roof, plate, openings, bay; brick red and dark trim.
//  Shape: 90 x 26 one storey, brick, hip roof; passenger end at x = 0, freight / baggage end at x = 90.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS (see README) - RSW default light gray / dark gray unless noted
COL_PLAT = "#9A948A";

depot(blocks = [[0, 90, 0, 26, 13, 0.5, 0, 2.5, 2]],
      pavs   = [],
      wins   = [[5, 1, 2.8, 5.5, 3.0], [5, 0, 2.8, 5.5, 3.0], [13, 1, 2.8, 5.5, 3.0], [13, 0, 2.8, 5.5, 3.0], [21, 1, 2.8, 5.5, 3.0], [21, 0, 2.8, 5.5, 3.0], [45, 1, 2.8, 5.5, 3.0], [45, 0, 2.8, 5.5, 3.0], [8.0, 2, 2.8, 5.5, 3.0], [18.0, 2, 2.8, 5.5, 3.0], [13.0, 3, 2.8, 4.5, 3.5]],
      doors  = [[16, 1, 3.5, 8, 0], [16, 0, 3.5, 8, 0], [46, 1, 3.5, 8, 0], [72, 1, 8, 8, 2], [72, 0, 8, 8, 2]],
      bays   = [[30, 1, 9, 3]],
      chims  = [[22, 13.0, 22.5], [43, 13.0, 22.5]],
      plat   = [-8, 106, 12, 0.4]);
