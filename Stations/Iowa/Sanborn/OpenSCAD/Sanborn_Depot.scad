// =====================================================================
//  MILWAUKEE ROAD - SANBORN, IOWA DEPOT (1880-82)
//  Rib Side Works, nightly buildings 12 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: frame depot with the agent's dwelling upstairs (Sanborn 75th anniversary history, 1953); division point of the Iowa & Dakota Division with an 18-stall brick roundhouse (1879-82, levelled by cyclone 1914, razed 1935); single-storey frame depot in a 1972 photo (Univ. of Iowa, iowaheritage 14666), so the two-storey depot was probably cut down or replaced.
//  ESTIMATE: all sizes: 30 ft two-storey centre (plate 20) with 30 ft passenger and 40 ft freight wings, 24 ft wide, gable roofs 8 in 12, bay, openings. RSW default colours. Drawn as built with the upstairs dwelling.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// Chimneys raised 24 Dec 2026 (Tom) to about 3 ft above the nearby roof: ESTIMATE, no drawing. They ended at or below the roof.
SCALE = 29;
include <../../../_common/rsw_depot.scad>

depot(blocks = [[0, 40, 0, 24, 11, 0.67, 1, 2, 0], [40, 30, 0, 24, 20, 0.67, 2, 2, 0], [70, 30, 0, 24, 11, 0.67, 1, 2, 0]],
      pavs   = [],
      wins   = [[76, 0, 2.8, 5.5, 4.0], [84, 0, 2.8, 5.5, 4.0], [92, 0, 2.8, 5.5, 4.0], [76, 1, 2.8, 5.5, 4.0], [84, 1, 2.8, 5.5, 4.0], [92, 1, 2.8, 5.5, 4.0], [46, 0, 2.8, 5.5, 4.0, 1], [64, 0, 2.8, 5.5, 4.0, 1], [46, 0, 2.8, 5.5, 13, 1], [64, 0, 2.8, 5.5, 13, 1], [46, 1, 2.8, 5.5, 13, 1], [64, 1, 2.8, 5.5, 13, 1]],
      doors  = [[80, 1, 3.5, 8, 0, 2], [80, 0, 3.5, 8, 0, 2], [12, 1, 7, 8, 2, 0], [28, 1, 7, 8, 2, 0], [20, 0, 7, 8, 2, 0]],
      bays   = [[55, 1, 9, 3, 1]],
      chims  = [[55, 12, 33.5]],
      plat   = [-6, 112, 10, 0.4]);
