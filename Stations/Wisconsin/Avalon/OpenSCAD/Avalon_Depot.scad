// =====================================================================
//  MILWAUKEE ROAD - AVALON, WI DEPOT (1899-1901 (AHI gives 1899; line built 1900, first train 6 Ju)
//  Rib Side Works, nightly buildings 2026-12-16 (evening run).  FIRST SHAPE MODEL on the shared builder (album sheet 29, MPL 6201) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: CM&StP built through in 1900; first train ran 6 June 1901 [Clinton Community Historical Society (web)]; Emerald Grove wanted the line, but it went farther south and Avalon grew up on it [Clinton Community Historical Society (web)]
//  ERA: as built.
//  REV 2, 22 Dec 2026: rebuilt from the sheet; the first version was made without seeing it.
//  ESTIMATE: colours (default gray). The bay is square on the sheet and slanted here; the upright boards along the bottom and in the gables are left off.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// same numbers as the Spring Grove, Ill., depot (same plan), 22 Dec 2026
GABLE_OUT = 6.25;      // the roof runs this far past the end walls, from the sheet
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
