// =====================================================================
//  MILWAUKEE ROAD - CORRELL, MN DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: date and basics documented, sizes guessed.  Built: unknown.
//  Plan: none found for this town; stand-in: the company's standard 20 x 48 ft plan of November 1898 (album sheet 5).
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: that the depot followed this standard plan at all, so its size, every opening, the rooms and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// same numbers as the Summit depot, 22 Dec 2026
GABLE_OUT = 4.8;      // the roof runs this far past the end walls, from the sheet
depot(blocks = [[0, 48, 0, 20, 15, 0.66, 1, 4.8, 0]],
      pavs   = [],
      wins   = [[45, 1, 2.8, 6, 4.4], [42.5, 0, 2.8, 6, 4.4], [33, 0, 2.8, 6, 4.4], [10, 3, 2.8, 6, 4.4]],
      doors  = [[40.6, 1, 3, 7.3, 0], [14.2, 1, 6, 7.5, 2], [14.2, 0, 6, 7.5, 2]],
      bays   = [[31.9, 1, 9, 3]],
      chims  = [[27.6, 10, 25.1]],
      plat   = [-6, 60, 12, 0.5],
      rooms  = [[0, 27.6, 3], [27.6, 9.2, 1], [36.8, 11.2, 0]]);
