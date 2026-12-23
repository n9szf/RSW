// =====================================================================
//  MILWAUKEE ROAD - ST. CLAIR, MN DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: date and basics documented, sizes guessed.  Built: unknown (line reached the town in 1907).
//  Plan: none found for this town; stand-in: the company's 20 x 58 ft plan used at Monroe Center, Ill. (album sheet 7).
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: that the depot followed this standard plan at all, so its size, every opening, the rooms and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>

GABLE_OUT = 6;      // the roof runs this far past the end walls, from the sheet
depot(blocks = [[0.0, 58, 0, 20, 14.31, 0.51, 1, 6.3, 0]],
      pavs   = [],
      wins   = [[45.3, 1, 3, 6.0, 3.5], [49.2, 0, 3, 6.0, 3.5], [10, 3, 3, 6.0, 3.5]],
      doors  = [[52.1, 1, 3, 7.35, 0], [15.0, 1, 6, 8.0, 2], [9.9, 2, 6, 8.0, 2]],
      bays   = [[34.0, 1, 9, 2.8]],
      chims  = [[29.0, 10, 22.4]],
      plat   = [-6, 70.0, 12, 0.6],
      rooms  = [[0.0, 29.5, 3], [29.5, 11, 1], [40.5, 17.5, 0]]);
