// =====================================================================
//  MILWAUKEE ROAD - LEMMON, SD DEPOT (unknown - main line (Pacific Extension) reached Lemmon about 1907; town platted Sept 1907)
//  Rib Side Works, nightly buildings 2026-12-19.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found (MPL items listed in README not seen)
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 80 x 24 ft, plate 14 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 80, 0, 24, 14, 0.45, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[7.6, 0, 2.8, 5.5, 3.0], [7.6, 1, 2.8, 5.5, 3.0], [19.5, 0, 2.8, 5.5, 3.0], [19.5, 1, 2.8, 5.5, 3.0], [32.0, 0, 2.8, 5.5, 3.0], [50.3, 0, 2.8, 4.5, 4.0], [77, 0, 2.8, 4.5, 4.0], [6.0, 2, 2.8, 5.5, 3.0], [18.0, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.5, 1, 3.5, 8, 0], [3.5, 0, 3.5, 8, 0], [44.0, 1, 8, 8, 2], [44.0, 0, 8, 8, 2], [65.0, 1, 8, 8, 2], [65.0, 0, 8, 8, 2]],
      bays   = [[32.0, 1, 10, 3]],
      chims  = [[32.0, 12.0, 21.4], [13.0, 12.0, 21.4]],
      plat   = [-8, 96, 12, 0.4],
      rooms  = [[0, 26, 0], [26, 12, 1], [38, 12, 2], [50, 30, 3]]);
