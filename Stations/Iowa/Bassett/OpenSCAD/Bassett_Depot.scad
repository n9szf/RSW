// =====================================================================
//  MILWAUKEE ROAD - BASSETT, IA DEPOT
//  Rib Side Works, last batch with a 1940 population (86 stations), 2026-12-22.  Built: about 1898 or later (standard plan dated November 1898).
//  EVIDENCE: from a company plan - Bassett is named on the standard 24 x 40 ft plan, album sheet 4.
//  This is the hand-built standard model of 24 Nov 2026 (Standard depots, Standard_04_Depot) under this town's name.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: anything this town did differently from the standard plan; heights; colours.
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// turned round so the track side reads left to right like the sheet (the 24 Nov standard model is a mirror image)
// heights, eaves and roof ends measured off the sheet, 22 Dec 2026
GABLE_OUT = 4.9;
depot(blocks = [[0, 40, 0, 24, 13.45, 0.545, 1, 4.5, 0]],
      pavs   = [],
      wins   = [[36.5, 1, 3, 6, 3.65], [12, 3, 3, 6, 3.65]],
      doors  = [[31, 1, 3, 7.5, 0], [11, 1, 6, 8, 2], [11, 0, 6, 8, 2]],
      bays   = [[21.5, 1, 8, 3]],
      chims  = [[24, 12, 23.4]],
      plat   = [-6, 52, 12, 0.6],
      rooms  = [[0, 17.4, 3], [17.4, 10, 1], [27.4, 12.6, 0]]);
