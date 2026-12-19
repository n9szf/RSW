// =====================================================================
//  MILWAUKEE ROAD - INTERIOR, SD DEPOT (probably 1907 (line came 1907) - no record of the depot found)
//  Rib Side Works, nightly buildings 2026-12-18.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: unknown (perhaps a standard frame combination depot like Kadoka on the same line)
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 48 x 24 ft, plate 13 ft, gable roof, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE (agency station in the 1943/1953 index; no depot record).
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 48, 0, 24, 13, 0.45, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[4.0, 0, 2.8, 5.5, 3.0], [4.0, 1, 2.8, 5.5, 3.0], [12.0, 0, 2.8, 5.5, 3.0], [12.0, 1, 2.8, 5.5, 3.0], [21.0, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[4, 1, 3.5, 8, 0], [4, 0, 3.5, 8, 0], [37.0, 1, 8, 8, 2], [37.0, 0, 8, 8, 2]],
      bays   = [[21.0, 1, 10, 3]],
      chims  = [[8.0, 12.0, 20.9], [21.0, 12.0, 20.9]],
      plat   = [-8, 64, 12, 0.4],
      rooms  = [[0, 16, 0], [16, 10, 1], [26, 22, 3]]);
