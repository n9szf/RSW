// =====================================================================
//  MILWAUKEE ROAD - WHITE LAKE, SD DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: date and basics documented, sizes guessed.  Built: unknown.
//  Plan: none found for this town; stand-in: the company's standard 24 x 60 ft plan with a hipped roof (album sheet 8).
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: that the depot followed this standard plan at all, so its size, every opening, the rooms and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>

depot(blocks = [[0.0, 60, 0, 24, 14.8, 0.48, 0, 6.2, 0]],
      pavs   = [],
      wins   = [[55.1, 1, 3, 6.1, 4.2], [51.0, 0, 3, 6.1, 4.2], [36.7, 0, 3, 6.1, 4.2], [12.1, 3, 3, 6.1, 4.2]],
      doors  = [[47.2, 1, 3, 7.5, 0], [17.3, 1, 6, 8.0, 2], [17.3, 0, 6, 8.0, 2]],
      bays   = [[38.0, 1, 9, 3]],
      chims  = [[41.8, 12, 23.6]],
      plat   = [-6, 72.0, 12, 0.6],
      rooms  = [[0.0, 30.9, 3], [30.9, 11.6, 1], [42.5, 17.5, 0]]);
