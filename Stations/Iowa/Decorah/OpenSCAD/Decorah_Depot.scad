// =====================================================================
//  MILWAUKEE ROAD - DECORAH, IA DEPOT (1888 passenger depot (Wikipedia/NRHP nomination; a marker caption says 1883, SAH Archipedia says about 1880); replaced the 1869 combination depot, which stands at 203 W Pearl St)
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found (Queen Anne style, not a standard plan)
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 70 x 26 ft, plate 16 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0.0, 70.0, 0, 26.0, 16, 0.55, 3, 2.5, 0]],
      pavs   = [],
      wins   = [[5.6, 0, 2.8, 5.5, 3.0], [5.6, 1, 2.8, 5.5, 3.0], [16.7, 0, 2.8, 5.5, 3.0], [16.7, 1, 2.8, 5.5, 3.0], [28.3, 0, 2.8, 5.5, 3.0], [39.9, 0, 2.8, 5.5, 3.0], [39.9, 1, 2.8, 5.5, 3.0], [51.0, 0, 2.8, 5.5, 3.0], [51.0, 1, 2.8, 5.5, 3.0], [7.8, 2, 2.8, 5.5, 3.0], [18.2, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.0, 1, 3.5, 8, 0], [37.3, 1, 3.5, 8, 0], [63.3, 1, 6, 8, 1], [63.3, 0, 6, 8, 1]],
      bays   = [[28.3, 1, 10, 3]],
      chims  = [[13.4, 13.0, 26.1], [28.3, 13.0, 26.1]],
      plat   = [-8, 86.0, 12, 0.4],
      rooms  = [[0.0, 22.3, 0], [22.3, 12.0, 1], [34.3, 22.3, 0], [56.6, 13.4, 2]]);
