// =====================================================================
//  MILWAUKEE ROAD - BELL CENTER, WI DEPOT
//  Rib Side Works, last batch with a 1940 population (86 stations), 2026-12-22.  Built: about 1898 or later (standard plan dated November 1898).
//  EVIDENCE: from a company plan - Bell Center is named on the standard 16 x 24 ft plan, album sheet 1.
//  This is the hand-built standard model of 24 Nov 2026 (Standard depots, Standard_01_Depot) under this town's name.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: anything this town did differently from the standard plan; heights; colours.
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// turned round so the track side reads left to right like the sheet (the 24 Nov standard model is a mirror image)
depot(blocks = [[0, 24, 0, 16, 10.5, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[19, 1, 3, 6, 3.2], [19, 0, 3, 6, 3.2], [8, 3, 3, 6, 3.2]],
      doors  = [[7, 1, 5, 8, 2], [14, 1, 3, 7.5, 0]],
      bays   = [[19, 1, 7, 2.5]],
      chims  = [[12.5, 8, 17.9]],
      plat   = [-4, 32, 10, 0.6],
      rooms  = [[0, 12.7, 3], [12.7, 11.3, 1]]);
