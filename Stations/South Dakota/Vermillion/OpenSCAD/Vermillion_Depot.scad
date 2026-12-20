// =====================================================================
//  MILWAUKEE ROAD - VERMILLION, SD DEPOT (probably 1914 (MPL drawing 'Passenger Station Vermillion, So. Dak.' 1914); a second drawing is dated 1926 (alterations?). Line opened 1872.)
//  Rib Side Works, nightly buildings 2026-12-19.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found (MPL items listed in README not seen)
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 72 x 24 ft, plate 14 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 72, 0, 24, 14, 0.5, 0, 3, 0]],
      pavs   = [],
      wins   = [[4.5, 0, 2.8, 5.5, 3.0], [4.5, 1, 2.8, 5.5, 3.0], [13.5, 0, 2.8, 5.5, 3.0], [13.5, 1, 2.8, 5.5, 3.0], [25.0, 0, 2.8, 5.5, 3.0], [25.0, 1, 2.8, 5.5, 3.0], [38.0, 0, 2.8, 5.5, 3.0], [69, 0, 2.8, 4.5, 4.0], [6.0, 2, 2.8, 5.5, 3.0], [18.0, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.5, 1, 3.5, 8, 0], [3.5, 0, 3.5, 8, 0], [21.5, 1, 3.5, 8, 0], [21.5, 0, 3.5, 8, 0], [58.0, 1, 8, 8, 2], [58.0, 0, 8, 8, 2]],
      bays   = [[38.0, 1, 10, 3]],
      chims  = [[38.0, 12.0, 22.0], [9.0, 12.0, 22.0]],
      plat   = [-8, 88, 12, 0.4],
      rooms  = [[0, 18, 0], [18, 14, 4], [32, 12, 1], [44, 28, 2]]);
