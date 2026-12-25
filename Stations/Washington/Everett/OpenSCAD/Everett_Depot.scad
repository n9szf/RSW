// =====================================================================
//  MILWAUKEE ROAD - EVERETT, WA DEPOT (about 1911 - company valuation record: a large frame freight depot with 'temporary passenger facilities' at the end of the Everett branch)
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 100 x 30 ft, plate 12.5 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0.0, 100.0, 0, 30.0, 12.5, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[5.0, 0, 2.8, 5.5, 3.0], [7.1, 1, 2.8, 5.5, 3.0], [15.0, 0, 2.8, 5.5, 3.0], [15.0, 1, 2.8, 5.5, 3.0], [25.0, 0, 2.8, 5.5, 3.0], [25.0, 1, 2.8, 5.5, 3.0], [35.0, 0, 2.8, 5.5, 3.0], [35.0, 1, 2.8, 5.5, 3.0], [46.0, 1, 2.8, 5.5, 3.0], [46.0, 0, 2.8, 5.5, 3.0], [9.0, 2, 2.8, 5.5, 3.0], [21.0, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.0, 1, 3.5, 8, 0], [76.0, 1, 8, 8, 2], [76.0, 0, 8, 8, 2], [15.0, 3, 8, 8, 2]],
      bays   = [],
      chims  = [[24.0, 15.0, 23.8], [46.0, 15.0, 23.8]],
      plat   = [-8, 116.0, 12, 0.4],
      rooms  = [[0.0, 40.0, 0], [40.0, 12.0, 1], [52.0, 48.0, 3]]);
