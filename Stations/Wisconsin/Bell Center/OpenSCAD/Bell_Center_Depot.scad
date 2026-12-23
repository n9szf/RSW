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
// heights, eaves and roof ends measured off the sheet, 22 Dec 2026
GABLE_OUT = 4.5;
depot(blocks = [[0, 24, 0, 16, 13.9, 0.69, 1, 4.3, 0]],
      pavs   = [],
      wins   = [[16.7, 0, 3, 6.1, 4.05], [3.8, 3, 3, 6.1, 4.05]],
      doors  = [[8.8, 1, 5, 7.5, 2], [8.8, 0, 5, 7.5, 2], [8.2, 3, 3, 7.5, 0]],
      bays   = [[16.4, 1, 8, 2.8]],
      chims  = [[12.5, 8, 23]],
      plat   = [-4, 32, 10, 0.6],
      rooms  = [[0, 12.7, 3], [12.7, 11.3, 1]]);
