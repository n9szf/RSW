// =====================================================================
//  MILWAUKEE ROAD - ELKHART LAKE, WI DEPOT (1897 (replacing an earlier depot of about 1871-73 on the Milwaukee & Northern; line opened 1872))
//  Rib Side Works, nightly buildings 2026-12-19.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found (MPL items listed in README not seen)
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 60 x 24 ft, plate 13 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 60, 0, 24, 13, 0.5, 0, 3, 0]],
      pavs   = [],
      wins   = [[6.0, 0, 2.8, 5.5, 3.0], [6.0, 1, 2.8, 5.5, 3.0], [18.0, 0, 2.8, 5.5, 3.0], [18.0, 1, 2.8, 5.5, 3.0], [30.0, 0, 2.8, 5.5, 3.0], [30.0, 1, 2.8, 5.5, 3.0], [57, 0, 2.8, 4.5, 4.0], [6.0, 2, 2.8, 5.5, 3.0], [18.0, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.5, 1, 3.5, 8, 0], [3.5, 0, 3.5, 8, 0], [48.0, 1, 8, 8, 2], [48.0, 0, 8, 8, 2]],
      bays   = [],
      chims  = [[30.0, 12.0, 21.0], [12.0, 12.0, 21.0]],
      plat   = [-8, 76, 12, 0.4],
      rooms  = [[0, 24, 0], [24, 12, 1], [36, 24, 2]]);
