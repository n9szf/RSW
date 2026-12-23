// =====================================================================
//  MILWAUKEE ROAD - SPRING GROVE, IL DEPOT
//  Rib Side Works, last batch with a 1940 population (86 stations), 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.  Built: about 1900 (plan dated September 1900).
//  Plan: see Sources; followed for size, rooms and roof.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: wall and ridge heights, window spacing, colours. heights scaled from the sheet; the bay is square on the sheet and slanted here; the bands of upright boards along the bottom and in the gables are left off.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
GABLE_OUT = 6.25;   // the roof runs this far past the end walls (drawing)
// row of cresting along the ridge, from the plan
module cresting() if (DEPOT_ROOF) paint("trim") { z = 16.95 + 0.5 * 10 + 0.5; fbox(-GABLE_OUT, 9.92, z, 48 + 2 * GABLE_OUT, 0.16, 0.35); for (x = [-GABLE_OUT : 1.5 : 48 + GABLE_OUT]) fbox(x - 0.12, 9.92, z, 0.24, 0.16, 0.8); }
cresting();
depot(blocks = [[0, 48, 0, 20, 16.95, 0.5, 1, 6.3, 0]],
      pavs   = [],
      wins   = [[43.2, 1, 2.6, 6.3, 4.9], [39.6, 0, 2.8, 6.3, 4.9], [25.8, 0, 2.8, 6.3, 4.9], [5.6, 3, 2.8, 6.3, 4.9], [14, 3, 2.8, 6.3, 4.9]],
      doors  = [[36, 1, 3, 7.4, 0], [10.2, 1, 5.6, 7.8, 2], [10.2, 0, 5.6, 7.8, 2]],
      bays   = [[24.1, 1, 9, 2.6]],
      chims  = [[31.2, 10, 25.45]],
      plat   = [-6, 60, 16, 0.5],
      rooms  = [[0, 20, 3], [20, 11.4, 1], [31.4, 16.6, 0]]);
