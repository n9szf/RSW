// =====================================================================
//  MILWAUKEE ROAD - CHATSWORTH, IA DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: about 1898 (standard plan dated November 1898); burned about 1914.
//  Plan: the company's standard 24 x 40 ft plan of November 1898 (album sheet 4).
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: wall details not on the sheet, colours; anything this town did differently from the plan.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// same numbers as the Bassett depot, 22 Dec 2026
GABLE_OUT = 4.9;      // the roof runs this far past the end walls, from the sheet
depot(blocks = [[0, 40, 0, 24, 13.45, 0.545, 1, 4.5, 0]],
      pavs   = [],
      wins   = [[36.5, 1, 3, 6, 3.65], [12, 3, 3, 6, 3.65]],
      doors  = [[31, 1, 3, 7.5, 0], [11, 1, 6, 8, 2], [11, 0, 6, 8, 2]],
      bays   = [[21.5, 1, 8, 3]],
      chims  = [[24, 12, 23.4]],
      plat   = [-6, 52, 12, 0.6],
      rooms  = [[0, 17.4, 3], [17.4, 10, 1], [27.4, 12.6, 0]]);
