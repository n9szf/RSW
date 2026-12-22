// =====================================================================
//  MILWAUKEE ROAD - RONDOUT, IL DEPOT (unknown (line 1872; junction with EJ&E 1889))
//  Rib Side Works, nightly buildings 2026-12-20 (rerun 21 Dec).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: unknown
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 30 x 16 ft, plate 11 ft, roof, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: default Milwaukee Road light gray body, dark gray trim (no colour photo found)
depot(blocks = [[0.0, 30, 0, 16, 11, 0.45, 0, 2.5, 0]],
      pavs   = [],
      wins   = [[5.0, 0, 2.8, 5.5, 3.0], [24.0, 0, 2.8, 5.5, 3.0], [24.0, 1, 2.8, 5.5, 3.0], [8.0, 3, 2.8, 5.5, 3.0]],
      doors  = [[13.5, 1, 3.5, 8, 0], [13.5, 0, 3.5, 8, 0]],
      bays   = [[5.0, 1, 7, 2.5]],
      chims  = [[5.0, 8.0, 17.1]],
      plat   = [-8, 46, 12, 0.4],
      rooms  = [[0.0, 10.0, 1], [10.0, 20.0, 0]]);
