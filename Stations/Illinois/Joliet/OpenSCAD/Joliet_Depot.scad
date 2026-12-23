// =====================================================================
//  MILWAUKEE ROAD - JOLIET, IL COMBINATION DEPOT AND FREIGHT HOUSE
//  Rib Side Works, nightly buildings 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: MPL MilwRoad 8419 (1943 elevations and location plan), 8420 (floor plans and details), 8422 (1915, 1943) - not yet examined, so sizes are ESTIMATE.
//  Built: unknown (first MPL drawing 1915); rebuilt 1943.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as rebuilt in 1943.
//  ESTIMATE: size 80 x 24 ft, plate 14 ft, roof pitch, every opening, room lengths, colours, floor height.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photo checked)
FLOOR = 3.0;   // floor above grade, ft (ESTIMATE)
depot(blocks = [[0, 80, 0, 24, 14, 0.45, 1, 1.5, 0]],
      pavs   = [],
      wins   = [[8.0, 0, 2.8, 5.5, 5.5], [8.0, 1, 2.8, 5.5, 5.5], [18.0, 0, 2.8, 5.5, 5.5], [12.0, 2, 2.8, 5.5, 5.5], [12.0, 3, 2.8, 5.5, 5.5]],
      doors  = [[1.6, 0, 3.5, 8, 0], [1.6, 1, 3.5, 8, 0], [38.0, 0, 8, 8, 2], [66.0, 0, 8, 8, 2], [38.0, 1, 8, 8, 2], [66.0, 1, 8, 8, 2]],
      bays   = [[18.0, 1, 8, 3]],
      chims  = [[18.0, 12.0, 22.4]],
      plat   = [-4, 88, 8, 2.7],
      rooms  = [[0, 12, 0], [12, 12, 1], [24, 56, 3]]);
