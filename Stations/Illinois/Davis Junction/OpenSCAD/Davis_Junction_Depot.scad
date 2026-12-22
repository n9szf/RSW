// =====================================================================
//  MILWAUKEE ROAD - DAVIS JUNCTION, IL DEPOT (1906 plan (J. U. Nettenstrom); later joint depot with the CB&Q)
//  Rib Side Works, nightly buildings 2026-12-20 (rerun 21 Dec).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: 1919 Album of Depot Plans - Davis Junction passenger depot, 1906, J. U. Nettenstrom (MPL 6234); album sheet not applied tonight
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 60 x 24 ft, plate 12.5 ft, roof, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: default Milwaukee Road light gray body, dark gray trim (no colour photo found)
depot(blocks = [[0.0, 60, 0, 24, 12.5, 0.45, 0, 2.5, 0]],
      pavs   = [],
      wins   = [[31.5, 0, 2.8, 5.5, 3.0], [49.0, 0, 2.8, 5.5, 3.0], [49.0, 1, 2.8, 5.5, 3.0], [55.6, 0, 2.8, 5.5, 3.0], [55.6, 1, 2.8, 5.5, 3.0], [7.2, 2, 2.8, 5.5, 3.0], [16.8, 3, 2.8, 5.5, 3.0]],
      doors  = [[12.5, 1, 8, 8, 2], [12.5, 0, 8, 8, 2], [41.5, 1, 3.5, 8, 0], [41.5, 0, 3.5, 8, 0]],
      bays   = [[31.5, 1, 8, 3]],
      chims  = [[31.5, 12.0, 20.4], [51.2, 12.0, 20.4]],
      plat   = [-8, 76, 12, 0.4],
      rooms  = [[0.0, 25.0, 3], [25.0, 13.0, 1], [38.0, 22.0, 0]]);
