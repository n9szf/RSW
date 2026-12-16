// =====================================================================
//  MILWAUKEE ROAD - SAGOLA, MI DEPOT (by 1912 (photo))
//  Rib Side Works, nightly buildings 2026-12-15.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: frame depot east of the main line near the Sagola Ave crossing (1912 photo, michiganrailroads.com; MNRHS); one day agent in 1918; gone.
//  ERA: as about 1912 (ESTIMATE).
//  ESTIMATE: size 20 x 56, gable roof, plate 12 ft, openings, rooms, colours (RSW default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE:
//   waiting room 0-22 ft, agent's office 22-32 ft, freight room 32-56 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";

depot(blocks = [[0, 56, 0, 20, 12, 0.5, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[9.5, 0, 2.8, 5.5, 3.0], [9.5, 1, 2.8, 5.5, 3.0], [16.5, 0, 2.8, 5.5, 3.0], [16.5, 1, 2.8, 5.5, 3.0], [27.0, 0, 2.8, 5.5, 3.0], [6.0, 2, 2.8, 5.5, 3.0], [6.0, 3, 2.8, 4.5, 3.5], [14.0, 2, 2.8, 5.5, 3.0], [14.0, 3, 2.8, 4.5, 3.5]],
      doors  = [[4, 1, 3.5, 8, 0], [4, 0, 3.5, 8, 0], [44.0, 0, 8, 8, 2], [44.0, 1, 8, 8, 2]],
      bays   = [[27.0, 1, 8, 3]],
      chims  = [[11.0, 10.0, 20.0], [27.0, 10.0, 20.0]],
      plat   = [-8, 72, 12, 0.4],
      rooms  = [[0, 22, 0], [22, 10, 1], [32, 24, 3]]);
