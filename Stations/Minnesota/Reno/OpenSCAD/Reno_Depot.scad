// =====================================================================
//  MILWAUKEE ROAD - RENO, MN DEPOT (unknown (an original station and a later one))
//  Rib Side Works, nightly buildings 2026-12-20 (rerun 21 Dec).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: unknown
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 40 x 20 ft, plate 12 ft, roof, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: default Milwaukee Road light gray body, dark gray trim (no colour photo found)
depot(blocks = [[0.0, 40, 0, 20, 12, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[23.0, 0, 2.8, 5.5, 3.0], [34.5, 0, 2.8, 5.5, 3.0], [34.5, 1, 2.8, 5.5, 3.0], [37.8, 0, 2.8, 5.5, 3.0], [37.8, 1, 2.8, 5.5, 3.0], [6.0, 2, 2.8, 5.5, 3.0], [14.0, 3, 2.8, 5.5, 3.0]],
      doors  = [[8.5, 1, 8, 8, 2], [8.5, 0, 8, 8, 2], [32.5, 1, 3.5, 8, 0], [32.5, 0, 3.5, 8, 0]],
      bays   = [[23.0, 1, 8, 3]],
      chims  = [[23.0, 10.0, 20.0], [35.6, 10.0, 20.0]],
      plat   = [-8, 56, 12, 0.4],
      rooms  = [[0.0, 17.0, 3], [17.0, 12.0, 1], [29.0, 11.0, 0]]);
