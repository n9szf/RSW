// =====================================================================
//  MILWAUKEE ROAD - MINNESOTA LAKE, MN DEPOT
//  Rib Side Works, towns with a 1940 census figure (253 stations), 2026-12-23.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: date and basics documented, sizes guessed.  Built: between 1910 and 1927 (the larger, second depot).
//  Plan: none found for this town; stand-in: the company's "Class A" 24 x 60 ft station of 1888 (MPL 8458-8460).
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: that the depot followed this standard plan at all, so its size, every opening, the rooms and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 60, 0, 24, 16.2, 0.6, 0, 7.2, 0], [29.3, 12, 0, 24, 23.1, 1.25, 2, 1.2, 4]],
      pavs   = [],
      wins   = [[53, 1, 3, 6.1, 4.4], [53.2, 0, 3, 6.1, 4.4], [35.5, 0, 6, 6.1, 4.4], [8, 3, 3, 6.1, 4.4], [16, 3, 3, 6.1, 4.4], [35.3, 1, 5.5, 2, 18.4, 1], [35.3, 0, 5.5, 2, 18.4, 1]],
      doors  = [[45.7, 1, 3, 7.3, 0], [45.6, 0, 3, 7.3, 0], [25, 1, 4.5, 7.5, 1], [4, 0, 7, 8, 2], [10, 1, 7, 8, 2]],
      bays   = [[35.3, 1, 12, 3]],
      chims  = [[42.6, 12, 26.9]],
      plat   = [-9, 78, 14, 0.5],
      rooms  = [[0, 20, 3], [20, 9.3, 2], [29.3, 12.7, 1], [42, 18, 0]]);
