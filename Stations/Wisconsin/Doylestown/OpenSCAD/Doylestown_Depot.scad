// =====================================================================
//  MILWAUKEE ROAD - DOYLESTOWN, WI DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: date and basics documented, sizes guessed.  Built: unknown.
//  Plan: none found for this town; stand-in: the company's standard Class B 24 x 48 ft plan of 1891 (album sheet 126).
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: that the depot followed this standard plan at all, so its size, every opening, the rooms and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 2.3;   // the roof runs this far past the end walls (drawing)
depot(blocks = [[0, 48, 0, 24, 14.3, 0.5, 1, 3.6, 0]],
      pavs   = [],
      wins   = [[44, 1, 2.8, 6.5, 3.1], [44, 0, 2.8, 6.5, 3.1], [28.5, 0, 2.8, 6.5, 3.1], [8, 3, 2.8, 6.5, 3.1], [16, 3, 2.8, 6.5, 3.1]],
      doors  = [[37, 1, 3.5, 8, 0], [13, 1, 7, 8, 2], [13, 0, 7, 8, 2]],
      bays   = [[28.5, 1, 8, 2.5]],
      chims  = [[33, 12, 23.8]],
      plat   = [-8, 62, 12, 0.6],
      rooms  = [[0, 24, 3], [24, 9, 1], [33, 15, 0]]);
