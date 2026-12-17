// =====================================================================
//  MILWAUKEE ROAD - LOHRVILLE, IA DEPOT (unknown)
//  Rib Side Works, nightly buildings 2026-12-16 (second run).  FIRST SHAPE MODEL on the shared builder (no plan found yet) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: single-storey wooden depot with two large doors (photo 27 Oct 1978); "No Office" in the 1960 timetable.
//  ERA: as built.
//  ESTIMATE: size 48 x 20, plate 13 ft, roof form, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE:
//   waiting room 0-18 ft, agent's office 18-28 ft, freight room 28-48 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 48, 0, 20, 13, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[4.5, 0, 2.8, 5.5, 3.0], [4.5, 1, 2.8, 5.5, 3.0], [13.5, 0, 2.8, 5.5, 3.0], [13.5, 1, 2.8, 5.5, 3.0], [23.0, 0, 2.8, 5.5, 3.0], [6.0, 2, 2.8, 5.5, 3.0], [14.0, 2, 2.8, 5.5, 3.0]],
      doors  = [[9.0, 1, 3.5, 8, 0], [9.0, 0, 3.5, 8, 0], [38.0, 1, 8, 8, 2], [38.0, 0, 8, 8, 2]],
      bays   = [[23.0, 1, 8, 3]],
      chims  = [[23.0, 10.0, 21.5], [9.0, 10.0, 21.5]],
      plat   = [-8, 64, 12, 0.4],
      rooms  = [[0, 18, 0], [18, 10, 1], [28, 20, 3]]);
