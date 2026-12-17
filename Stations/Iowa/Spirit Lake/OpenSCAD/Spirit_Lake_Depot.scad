// =====================================================================
//  MILWAUKEE ROAD - SPIRIT LAKE, IA DEPOT (1883 (DAR marker 'Train Depot 1883-1972'; vacationokoboji.co)
//  Rib Side Works, nightly buildings 2026-12-16 (evening run).  FIRST SHAPE MODEL on the shared builder (no plan seen) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: Milwaukee line reached Spirit Lake in 1882; 1883 depot handled passengers and freight, up to 14 arrivals a day at times [vacationokoboji.com (web)]; Passenger service ended 1952; last freight 1974 [vacationokoboji.com (web)]
//  ERA: as built.
//  ESTIMATE: every size, plate height, roof form unless named in the README, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE (now a museum; original layout not described).
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 60, 0, 24, 13, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[5.94, 0, 2.8, 5.5, 3.0], [5.94, 1, 2.8, 5.5, 3.0], [16.06, 0, 2.8, 5.5, 3.0], [16.06, 1, 2.8, 5.5, 3.0], [28.0, 0, 2.8, 5.5, 3.0], [7.2, 2, 2.8, 5.5, 3.0], [16.8, 2, 2.8, 5.5, 3.0]],
      doors  = [[11.0, 1, 3.5, 8, 0], [11.0, 0, 3.5, 8, 0], [47.0, 1, 8, 8, 2], [47.0, 0, 8, 8, 2]],
      bays   = [[28, 1, 10, 3]],
      chims  = [[28.0, 12.0, 22.6], [11.0, 12.0, 22.6]],
      plat   = [-8, 76, 12, 0.4],
      rooms  = [[0, 22, 0], [22, 12, 1], [34, 26, 3]]);
