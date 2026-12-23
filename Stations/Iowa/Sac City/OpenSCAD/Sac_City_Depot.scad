// =====================================================================
//  MILWAUKEE ROAD - SAC CITY, IA DEPOT (about 1900 (line opened 1899; MPL standard plan dated 1900 lists Sac City))
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: Milwaukee standard 24 x 64 ft depot, J. U. Nettenstrom, 1900 (MPL 6300), also built at Rockwell City and Storm Lake
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  REV 2, 22 Dec 2026: rebuilt from the sheet (album sheet 129, MPL 6300), with the turret; the first version was a guessed shape.
//  ESTIMATE: town side, baggage-room end, colours (default gray). The turret is drawn square; the raised upper roof with its gable windows and the cresting are left off.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// same numbers as the Rockwell City depot (same plan), 22 Dec 2026
depot(blocks = [[0, 64, 0, 24, 16.78, 0.777, 0, 6.8, 0], [35.8, 11, 14, 11.5, 22, 2.2, 0, 1.2, 0]],
      pavs   = [],
      wins   = [[59, 1, 3, 6.2, 3.5], [22, 1, 3, 6.2, 3.5], [59, 0, 3, 6.2, 3.5], [52, 0, 3, 6.2, 3.5], [41.3, 0, 3, 6.2, 3.5], [28, 0, 3, 6.2, 3.5], [22, 0, 3, 6.2, 3.5], [7, 3, 3, 6.2, 3.5], [17, 3, 3, 6.2, 3.5], [41.3, 1, 4.5, 3, 14.2, 1]],
      doors  = [[51.4, 1, 3.2, 7.6, 0], [29.6, 1, 3.2, 7.6, 0], [8.5, 1, 7, 8, 2], [8.5, 0, 7, 8, 2]],
      bays   = [[41.3, 1, 11, 3]],
      chims  = [[49, 12, 29.6], [17, 12, 29.6]],
      plat   = [-8, 80, 14, 0.4],
      rooms  = [[0, 17, 2], [17, 18, 4], [35, 12.5, 1], [47.5, 16.5, 0]]);
