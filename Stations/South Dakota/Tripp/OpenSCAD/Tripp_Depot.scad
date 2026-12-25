// =====================================================================
//  MILWAUKEE ROAD - TRIPP, SD DEPOT (1915 (per 1919 Album of Depot Plans sheet 38 and MPL 6210 dated 1915); town laid out 1886)
//  Rib Side Works, nightly buildings 2026-12-19.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: 1919 Album of Depot Plans, sheet 38 (passenger station, Tripp, S.D., built 1915) - private, in copyright
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: heights of eaves, ridges and the upper storey scaled by eye; upper-storey width 18 ft; window and door positions approximate; colours (default gray). Plan lengths from the sheet: freight and baggage 39 ft, warm room 10 ft, smoking room 19 ft, ticket office 13 ft 4 in, waiting room 20 ft, 24 ft wide, about 106 ft overall.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: from the album plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// Chimneys raised 24 Dec 2026 (Tom) to about 3 ft above the nearby roof: ESTIMATE, no drawing. They ended at or below the roof.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 106, 0, 24, 11, 0.55, 1, 2.0, 0], [36, 36, 3, 18, 21, 0.6, 1, 1.5, 0]],
      pavs   = [],
      wins   = [[57, 1, 2.8, 5.5, 3.0], [61.9, 1, 2.8, 5.5, 3.0], [90, 1, 2.8, 5.5, 3.0], [52, 0, 2.6, 4, 4.5], [64, 0, 2.6, 4, 4.5], [88, 0, 2.8, 5.5, 3.0], [96, 0, 2.8, 5.5, 3.0], [102, 0, 2.8, 5.5, 3.0], [30, 0, 2.6, 4.5, 4], [22, 0, 2.6, 4.5, 4], [8, 2, 2.8, 5, 3.0], [16, 2, 2.8, 5, 3.0], [44, 0, 2.6, 4.0, 13.5, 1], [50, 0, 2.6, 4.0, 13.5, 1], [58, 0, 2.6, 4.0, 13.5, 1], [64, 0, 2.6, 4.0, 13.5, 1], [46, 1, 2.6, 4.0, 13.5, 1], [54, 1, 2.6, 4.0, 13.5, 1], [62, 1, 2.6, 4.0, 13.5, 1]],
      doors  = [[14, 1, 6, 8, 2], [46, 1, 6, 8, 2], [60, 0, 3.5, 8, 0], [66, 1, 3.5, 8, 0], [98, 1, 3.5, 8, 0], [82, 0, 6, 8, 2], [12, 3, 6, 8, 2]],
      bays   = [[77, 1, 14, 4]],
      chims  = [[54, 12, 30], [94, 12, 20], [4, 12, 21]],
      plat   = [-8, 122, 12, 0.4],
      rooms  = [[0, 39, 3], [39, 11, 6], [50, 20, 0], [70, 14, 1], [84, 22, 4]]);
