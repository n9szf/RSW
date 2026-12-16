// =====================================================================
//  MILWAUKEE ROAD - HETTINGER, ND DEPOT (about 1907 (town founded 1907 on the Pacific Extension))
//  Rib Side Works, nightly buildings 2026-12-15.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: town founded 1907 on the Pacific Extension; 100,000-gallon steel water tank 1941 (1941 annual report); depot stood on Railroad Ave between 5th and 6th Sts (blog inference); gone.
//  ERA: as built about 1907 (ESTIMATE).
//  ESTIMATE: size 24 x 80, gable roof, plate 13 ft, openings, rooms incl. agent living quarters, colours (RSW default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE:
//   waiting room 0-24 ft, agent's office 24-36 ft, freight room 36-56 ft, living quarters 56-80 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";

depot(blocks = [[0, 80, 0, 24, 13, 0.5, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[10.0, 0, 2.8, 5.5, 3.0], [10.0, 1, 2.8, 5.5, 3.0], [18.0, 0, 2.8, 5.5, 3.0], [18.0, 1, 2.8, 5.5, 3.0], [30.0, 0, 2.8, 5.5, 3.0], [66.0, 0, 2.8, 5.5, 3.0], [66.0, 1, 2.8, 5.5, 3.0], [74.0, 0, 2.8, 5.5, 3.0], [74.0, 1, 2.8, 5.5, 3.0], [7.2, 2, 2.8, 5.5, 3.0], [7.2, 3, 2.8, 4.5, 3.5], [16.8, 2, 2.8, 5.5, 3.0], [16.8, 3, 2.8, 4.5, 3.5]],
      doors  = [[4, 1, 3.5, 8, 0], [4, 0, 3.5, 8, 0], [46.0, 0, 8, 8, 2], [46.0, 1, 8, 8, 2], [60, 1, 3.5, 8, 0]],
      bays   = [[30.0, 1, 9, 3]],
      chims  = [[12.0, 12.0, 22.0], [30.0, 12.0, 22.0]],
      plat   = [-8, 96, 12, 0.4],
      rooms  = [[0, 24, 0], [24, 12, 1], [36, 20, 3], [56, 24, 5]]);
