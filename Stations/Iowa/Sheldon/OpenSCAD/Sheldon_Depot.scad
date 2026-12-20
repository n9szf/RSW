// =====================================================================
//  MILWAUKEE ROAD - SHELDON, IA DEPOT (1907 (MPL drawings dated 1906 for a replacement union depot after the 1887 depot burned in 1906))
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: Bridge and Building Dept., C.M.&St.P. Ry., 1906, a union depot shared with the Chicago, St. Paul, Minneapolis & Omaha Ry. (MPL A7929, A8413)
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 90 x 28 ft, plate 14 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0.0, 90.0, 0, 28.0, 14, 0.5, 0, 2, 2]],
      pavs   = [],
      wins   = [[5.6, 0, 2.8, 5.5, 3.0], [5.6, 1, 2.8, 5.5, 3.0], [16.9, 0, 2.8, 5.5, 3.0], [16.9, 1, 2.8, 5.5, 3.0], [28.2, 0, 2.8, 5.5, 3.0], [28.2, 1, 2.8, 5.5, 3.0], [39.9, 0, 2.8, 5.5, 3.0], [51.8, 0, 2.8, 5.5, 3.0], [51.8, 1, 2.8, 5.5, 3.0], [63.7, 0, 2.8, 5.5, 3.0], [63.7, 1, 2.8, 5.5, 3.0], [8.4, 2, 2.8, 5.5, 3.0], [19.599999999999998, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.0, 1, 3.5, 8, 0], [48.9, 1, 3.5, 8, 0], [79.8, 1, 6, 8, 1], [79.8, 0, 6, 8, 1]],
      bays   = [[39.9, 1, 10, 3]],
      chims  = [[20.3, 14.0, 24.0], [39.9, 14.0, 24.0]],
      plat   = [-8, 106.0, 12, 0.4],
      rooms  = [[0.0, 33.9, 0], [33.9, 12.0, 1], [45.9, 23.7, 4], [69.6, 20.4, 2]]);
