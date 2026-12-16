// =====================================================================
//  MILWAUKEE ROAD - RINGLING, MT DEPOT (by 1911 (agent from 1911))
//  Rib Side Works, nightly buildings 2026-12-15.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: combination depot, frame; agent from 1911; agent family once lived in the depot; standing but derelict beside US 89 in 2011-2015 (Montana Historic Landscape blog).
//  ERA: as about 1915 (ESTIMATE).
//  ESTIMATE: size 24 x 60, gable roof, plate 12 ft, openings, rooms, colours (RSW default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE (combination depot; agent family lived in it):
//   waiting room 0-20 ft, agent's office 20-32 ft, freight room 32-48 ft, living quarters 48-60 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";

depot(blocks = [[0, 60, 0, 24, 12, 0.5, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[9.0, 0, 2.8, 5.5, 3.0], [9.0, 1, 2.8, 5.5, 3.0], [15.0, 0, 2.8, 5.5, 3.0], [15.0, 1, 2.8, 5.5, 3.0], [26.0, 0, 2.8, 5.5, 3.0], [56.0, 0, 2.8, 5.5, 3.0], [56.0, 1, 2.8, 5.5, 3.0], [7.2, 2, 2.8, 5.5, 3.0], [7.2, 3, 2.8, 4.5, 3.5], [16.8, 2, 2.8, 5.5, 3.0], [16.8, 3, 2.8, 4.5, 3.5]],
      doors  = [[4, 1, 3.5, 8, 0], [4, 0, 3.5, 8, 0], [40.0, 0, 8, 8, 2], [40.0, 1, 8, 8, 2], [52, 1, 3.5, 8, 0]],
      bays   = [[26.0, 1, 9, 3]],
      chims  = [[10.0, 12.0, 21.0], [26.0, 12.0, 21.0]],
      plat   = [-8, 76, 12, 0.4],
      rooms  = [[0, 20, 0], [20, 12, 1], [32, 16, 3], [48, 12, 5]]);
