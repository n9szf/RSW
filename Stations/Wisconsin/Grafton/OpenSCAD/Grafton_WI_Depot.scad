// =====================================================================
//  MILWAUKEE ROAD - GRAFTON, WI DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: 1895 or soon after (drawing 6279, dated 1895).
//  Plan: the company's standard 24 x 48 ft plan of 1895 (album sheet 6, MPL 8435).
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: wall details not on the sheet, colours; anything this town did differently from the plan.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// same numbers as the Nekoosa depot, 22 Dec 2026
GABLE_OUT = 5.3;      // the roof runs this far past the end walls, from the sheet
depot(blocks = [[0, 48, 0, 24, 13.82, 0.54, 1, 4.3, 0]],
      pavs   = [],
      wins   = [[44.7, 1, 2.6, 6, 4.2], [42.5, 0, 3, 6, 4.2], [32.5, 0, 3, 6, 4.2], [7, 3, 3, 6, 4.2], [17, 3, 3, 6, 4.2]],
      doors  = [[40.2, 1, 3, 7.5, 0], [17, 1, 7, 8, 2], [17, 0, 7, 8, 2]],
      bays   = [[32.5, 1, 8, 2.5]],
      chims  = [[28, 12, 23.8]],
      plat   = [-6, 60, 12, 0.6],
      rooms  = [[0, 28, 3], [28, 9, 1], [37, 11, 0]]);
