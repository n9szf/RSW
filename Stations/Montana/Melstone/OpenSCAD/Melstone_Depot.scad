// =====================================================================
//  MILWAUKEE ROAD - MELSTONE, MT DEPOT (probably 1908 (track reached Melstone 30 Dec 1907))
//  Rib Side Works, nightly buildings 2026-12-18.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: unknown; company history says standard combination depots went at the important stations
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 72 x 24 ft, plate 13 ft, gable roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE (crew-change point, larger combination depot).
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 72, 0, 24, 13, 0.45, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[8.1, 0, 2.8, 5.5, 3.0], [8.1, 1, 2.8, 5.5, 3.0], [15.0, 0, 2.8, 5.5, 3.0], [15.0, 1, 2.8, 5.5, 3.0], [26.0, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[4, 1, 3.5, 8, 0], [4, 0, 3.5, 8, 0], [39.0, 1, 6, 8, 1], [39.0, 0, 6, 8, 1], [59.0, 1, 8, 8, 2], [59.0, 0, 8, 8, 2]],
      bays   = [[26.0, 1, 10, 3]],
      chims  = [[10.0, 12.0, 20.9], [26.0, 12.0, 20.9]],
      plat   = [-8, 88, 12, 0.4],
      rooms  = [[0, 20, 0], [20, 12, 1], [32, 14, 2], [46, 26, 3]]);
