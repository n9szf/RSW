// =====================================================================
//  MILWAUKEE ROAD - MENDOTA, MN DEPOT (first station opened September 1865 (Minnesota Central Railway); later building unknown)
//  Rib Side Works, nightly buildings 2026-12-20 (rerun 21 Dec).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: unknown
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 48 x 24 ft, plate 12.5 ft, roof, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: default Milwaukee Road light gray body, dark gray trim (no colour photo found)
depot(blocks = [[0.0, 48, 0, 24, 12.5, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[26.0, 0, 2.8, 5.5, 3.0], [40.0, 0, 2.8, 5.5, 3.0], [40.0, 1, 2.8, 5.5, 3.0], [44.8, 0, 2.8, 5.5, 3.0], [44.8, 1, 2.8, 5.5, 3.0], [7.2, 2, 2.8, 5.5, 3.0], [16.8, 3, 2.8, 5.5, 3.0]],
      doors  = [[10.0, 1, 8, 8, 2], [10.0, 0, 8, 8, 2], [35.5, 1, 3.5, 8, 0], [35.5, 0, 3.5, 8, 0]],
      bays   = [[26.0, 1, 8, 3]],
      chims  = [[26.0, 12.0, 21.6], [41.6, 12.0, 21.6]],
      plat   = [-8, 64, 12, 0.4],
      rooms  = [[0.0, 20.0, 3], [20.0, 12.0, 1], [32.0, 16.0, 0]]);
