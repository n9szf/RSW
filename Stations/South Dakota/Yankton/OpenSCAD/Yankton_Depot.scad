// =====================================================================
//  MILWAUKEE ROAD - YANKTON, SD DEPOT (1905 (line reached Yankton as the Dakota Southern 1872-73; Milwaukee acquired it 1881))
//  Rib Side Works, nightly buildings 2026-12-19.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found (MPL items listed in README not seen)
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 90 x 30 ft, plate 15 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 90, 0, 30, 15, 0.5, 0, 3, 2]],
      pavs   = [[-20, 20, 0, 30, 12, 0.4, 0, 1.5, 4, 2]],
      wins   = [[7.6, 0, 2.8, 5.5, 3.0], [7.6, 1, 2.8, 5.5, 3.0], [15.0, 0, 2.8, 5.5, 3.0], [15.0, 1, 2.8, 5.5, 3.0], [25.0, 0, 2.8, 5.5, 3.0], [25.0, 1, 2.8, 5.5, 3.0], [37.0, 0, 2.8, 5.5, 3.0], [57.3, 0, 2.8, 4.5, 4.0], [87, 0, 2.8, 4.5, 4.0], [6.0, 2, 2.8, 5.5, 3.0], [24.0, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.5, 1, 3.5, 8, 0], [3.5, 0, 3.5, 8, 0], [51.0, 1, 8, 8, 2], [51.0, 0, 8, 8, 2], [74.0, 1, 8, 8, 2], [74.0, 0, 8, 8, 2]],
      bays   = [[37.0, 1, 10, 3], [37, 0, 10, 3]],
      chims  = [[37.0, 15.0, 24.5], [15.0, 15.0, 24.5]],
      plat   = [-8, 106, 12, 0.4],
      rooms  = [[0, 30, 0], [30, 14, 1], [44, 14, 2], [58, 32, 3]]);
