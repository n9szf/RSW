// =====================================================================
//  MILWAUKEE ROAD - BABCOCK, WI DEPOT
//  Rib Side Works, nightly buildings 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found.
//  Built: about 1891 or later (built by Joseph W. Babcock).
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: about 1910.
//  ESTIMATE: size 56 x 24 ft, plate 12 ft, roof pitch, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photo checked)
depot(blocks = [[0, 56, 0, 24, 12, 0.5, 0, 1.5, 0]],
      pavs   = [],
      wins   = [[13.5, 0, 2.8, 5.5, 4.0], [13.5, 1, 2.8, 5.5, 4.0], [24.0, 0, 2.8, 5.5, 4.0], [12.0, 2, 2.8, 5.5, 4.0]],
      doors  = [[4.5, 0, 3.5, 8, 0], [4.5, 1, 3.5, 8, 0], [43.0, 0, 6, 8, 1], [43.0, 1, 6, 8, 1]],
      bays   = [[24.0, 1, 8, 3]],
      chims  = [[24.0, 12.0, 21.0]],
      plat   = [-8, 72, 12, 0.4],
      rooms  = [[0, 18, 0], [18, 12, 1], [30, 26, 2]]);
