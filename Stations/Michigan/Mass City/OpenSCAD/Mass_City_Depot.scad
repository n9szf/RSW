// =====================================================================
//  MILWAUKEE ROAD - MASS CITY (MASS STATION / LOWER MASS), MI DEPOT (about 1898-99 (MILW standard plan dated Nov 1898; station listed from 1899; standing in a 1905 photo))
//  Rib Side Works, nightly buildings 2026-12-19 (afternoon 50-building run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: Milwaukee Road standard 24 x 48 ft combined freight and passenger depot, architect J. U. Nettenstrom (same as Grafton and Stiles, Wis.) - attribution per MNRHS
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: (size 48 x 24 ft from the sources) plate 12.5 ft, roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0.0, 48.0, 0, 24.0, 12.5, 0.5, 0, 2.5, 0]],
      pavs   = [],
      wins   = [[8.0, 0, 2.8, 5.5, 3.0], [8.0, 1, 2.8, 5.5, 3.0], [21.0, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.0, 1, 3.5, 8, 0], [37.0, 1, 8, 8, 2], [37.0, 0, 8, 8, 2], [12.0, 3, 8, 8, 2]],
      bays   = [[21.0, 1, 10, 3]],
      chims  = [[9.6, 12.0, 21.5], [21.0, 12.0, 21.5]],
      plat   = [-8, 64.0, 12, 0.4],
      rooms  = [[0.0, 16.0, 0], [16.0, 10.0, 1], [26.0, 22.0, 3]]);
