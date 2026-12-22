// =====================================================================
//  MILWAUKEE ROAD - COLMAN, SD DEPOT
//  Rib Side Works, nightly buildings 2026-12-21.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found (MPL MilwRoad search, web). Hand-built on the shared builder.
//  Built: unknown (town grew up after the railroad came, about 1880).
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size, plate 12 ft, roof, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photo checked)
depot(blocks = [[0, 60, 0, 24, 12, 0.55, 1, 3, 0]],
      pavs   = [],
      wins   = [[7.0, 0, 2.8, 5.5, 3.0], [7.0, 1, 2.8, 5.5, 3.0], [15.0, 0, 2.8, 5.5, 3.0], [15.0, 1, 2.8, 5.5, 3.0], [12.0, 2, 2.8, 5.5, 3.0], [12.0, 3, 2.8, 5.5, 3.0]],
      doors  = [[12.5, 1, 3.5, 8, 0], [12.5, 0, 3.5, 8, 0], [46.0, 1, 8, 8, 2], [46.0, 0, 8, 8, 2]],
      bays   = [[26.0, 1, 8, 3]],
      chims  = [[26.0, 12.0, 23]],
      plat   = [-8, 76, 12, 0.4],
      rooms  = [[0, 20, 0], [20, 12, 1], [32, 28, 3]]);
