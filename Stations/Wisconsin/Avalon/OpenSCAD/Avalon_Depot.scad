// =====================================================================
//  MILWAUKEE ROAD - AVALON, WI DEPOT (1899-1901 (AHI gives 1899; line built 1900, first train 6 Ju)
//  Rib Side Works, nightly buildings 2026-12-16 (evening run).  FIRST SHAPE MODEL on the shared builder (no plan seen) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: CM&StP built through in 1900; first train ran 6 June 1901 [Clinton Community Historical Society (web)]; Emerald Grove wanted the line, but it went farther south and Avalon grew up on it [Clinton Community Historical Society (web)]
//  ERA: as built.
//  ESTIMATE: heights, plate height, roof form unless named in the README, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE - the 1919 album sheet 29 (20 x 48 passenger and freight depot, 1900) has the plan but it is not in the Research Library yet.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 48, 0, 20, 12, 0.6, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[4.86, 0, 2.8, 5.5, 3.0], [4.86, 1, 2.8, 5.5, 3.0], [13.14, 0, 2.8, 5.5, 3.0], [13.14, 1, 2.8, 5.5, 3.0], [23.0, 0, 2.8, 5.5, 3.0], [6.0, 2, 2.8, 5.5, 3.0], [14.0, 2, 2.8, 5.5, 3.0]],
      doors  = [[9.0, 1, 3.5, 8, 0], [9.0, 0, 3.5, 8, 0], [38.0, 1, 8, 8, 2], [38.0, 0, 8, 8, 2]],
      bays   = [[23, 1, 10, 3]],
      chims  = [[23.0, 10.0, 21.0], [9.0, 10.0, 21.0]],
      plat   = [-8, 64, 12, 0.4],
      rooms  = [[0, 18, 0], [18, 10, 1], [28, 20, 3]]);
