// =====================================================================
//  MILWAUKEE ROAD - BERLIN, WI DEPOT (1909)
//  Rib Side Works, nightly buildings 2026-12-20 (rerun 21 Dec).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: unknown (Prairie-influenced brick, no architect recorded)
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 72 x 26 ft, plate 13 ft, roof, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: brick (builder default brick colour; no colour photo checked)
depot(blocks = [[0.0, 72, 0, 26, 13, 0.55, 1, 4, 2]],
      pavs   = [],
      wins   = [[36.5, 0, 2.8, 5.5, 3.0], [57.5, 0, 2.8, 5.5, 3.0], [57.5, 1, 2.8, 5.5, 3.0], [66.2, 0, 2.8, 5.5, 3.0], [66.2, 1, 2.8, 5.5, 3.0], [7.8, 2, 2.8, 5.5, 3.0], [18.2, 3, 2.8, 5.5, 3.0]],
      doors  = [[15.0, 1, 8, 8, 2], [15.0, 0, 8, 8, 2], [46.5, 1, 3.5, 8, 0], [46.5, 0, 3.5, 8, 0]],
      bays   = [[36.5, 1, 8, 3]],
      chims  = [[36.5, 13.0, 22.6], [60.4, 13.0, 22.6]],
      plat   = [-8, 88, 12, 0.4],
      rooms  = [[0.0, 30.0, 3], [30.0, 13.0, 1], [43.0, 29.0, 0]]);
