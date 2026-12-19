// =====================================================================
//  MILWAUKEE ROAD - LOMBARD, MT DEPOT (unknown - probably after 1895 (Montana Railroad); Milwaukee from 1908)
//  Rib Side Works, nightly buildings 2026-12-18.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: possibly the 20 x 60 "Lombard Type" passenger and freight depot named on a 1909 CM&PS drawing (MPL 8510) - not confirmed
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 60 x 20 ft, plate 13 ft, gable roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE (20 x 60 combination layout).
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 60, 0, 20, 13, 0.45, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[4.5, 0, 2.8, 5.5, 3.0], [4.5, 1, 2.8, 5.5, 3.0], [13.5, 0, 2.8, 5.5, 3.0], [13.5, 1, 2.8, 5.5, 3.0], [23.0, 0, 2.8, 5.5, 3.0], [6.0, 2, 2.8, 5.5, 3.0], [14.0, 2, 2.8, 5.5, 3.0]],
      doors  = [[4, 1, 3.5, 8, 0], [4, 0, 3.5, 8, 0], [44.0, 1, 8, 8, 2], [44.0, 0, 8, 8, 2]],
      bays   = [[23.0, 1, 10, 3]],
      chims  = [[9.0, 10.0, 20.0], [23.0, 10.0, 20.0]],
      plat   = [-8, 76, 12, 0.4],
      rooms  = [[0, 18, 0], [18, 10, 1], [28, 32, 3]]);
