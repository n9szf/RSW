// =====================================================================
//  MILWAUKEE ROAD - LA CRESCENT, MN DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: date and basics documented, sizes guessed.  Built: 1939 (the later, smaller station).
//  Plan: none found for this town; stand-in: the company's standard 16 x 24 ft plan of November 1898 (album sheet 1).
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: that the depot followed this standard plan at all, so its size, every opening, the rooms and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// same numbers as the Bell Center depot, 22 Dec 2026
GABLE_OUT = 4.5;      // the roof runs this far past the end walls, from the sheet
depot(blocks = [[0, 24, 0, 16, 13.9, 0.69, 1, 4.3, 0]],
      pavs   = [],
      wins   = [[16.7, 0, 3, 6.1, 4.05], [3.8, 3, 3, 6.1, 4.05]],
      doors  = [[8.8, 1, 5, 7.5, 2], [8.8, 0, 5, 7.5, 2], [8.2, 3, 3, 7.5, 0]],
      bays   = [[16.4, 1, 8, 2.8]],
      chims  = [[12.5, 8, 23]],
      plat   = [-4, 32, 10, 0.6],
      rooms  = [[0, 12.7, 3], [12.7, 11.3, 1]]);
