// =====================================================================
//  MILWAUKEE ROAD - FOREST GLEN, IL DEPOT
//  Rib Side Works, nightly buildings 2026-12-21.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found (MPL MilwRoad search, web). Hand-built on the shared builder.
//  Built: unknown (stop by the 1880s; photo dated about 1895).
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size, plate 11 ft, roof, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photo checked)
depot(blocks = [[0, 36, 0, 20, 11, 0.55, 0, 3, 0]],
      pavs   = [],
      wins   = [[8.4, 0, 2.8, 5.5, 3.0], [8.4, 1, 2.8, 5.5, 3.0], [18.0, 0, 2.8, 5.5, 3.0], [18.0, 1, 2.8, 5.5, 3.0], [10.0, 2, 2.8, 5.5, 3.0], [10.0, 3, 2.8, 5.5, 3.0]],
      doors  = [[14.7, 1, 3.5, 8, 0], [14.7, 0, 3.5, 8, 0]],
      bays   = [[30.0, 1, 8, 3]],
      chims  = [[30.0, 10.0, 22]],
      plat   = [-8, 52, 12, 0.4],
      rooms  = [[0, 24, 0], [24, 12, 1]]);
