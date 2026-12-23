// =====================================================================
//  MILWAUKEE ROAD - WINNECONNE, WI DEPOT
//  Rib Side Works, nightly buildings 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found; layout from the Wisconsin Historical Society survey (waiting room in the east half, office and baggage room in the west half).
//  Built: 1871 (the first depot of 1868 burned).
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as preserved (the survey describes the building as it is today).
//  ESTIMATE: size 48 x 20 ft, plate 12 ft, roof pitch, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: from the state survey description (sizes ESTIMATE).
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photo checked)
COL_ROOF = "#7B7E80";   // standing-seam metal roof (survey), colour ESTIMATE
depot(blocks = [[0, 48, 0, 20, 12, 0.5, 1, 2.0, 0]],
      pavs   = [],
      wins   = [[16.5, 0, 2.8, 5.5, 4.0], [16.5, 1, 2.8, 5.5, 4.0], [27.0, 0, 2.8, 5.5, 4.0], [27.0, 1, 2.8, 5.5, 4.0], [10.0, 2, 2.8, 5.5, 4.0]],
      doors  = [[5.5, 0, 3.5, 8, 0], [5.5, 1, 3.5, 8, 0], [40.0, 0, 6, 8, 1], [40.0, 1, 6, 8, 1]],
      bays   = [],
      chims  = [[27.0, 10.0, 20.0]],
      plat   = [-8, 64, 12, 0.4],
      rooms  = [[0, 22, 0], [22, 10, 1], [32, 16, 2]]);
