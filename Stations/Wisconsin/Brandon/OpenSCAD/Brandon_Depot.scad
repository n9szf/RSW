// =====================================================================
//  MILWAUKEE ROAD - BRANDON, WI DEPOT
//  Rib Side Works, nightly buildings 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found.
//  Built: unknown - standing by 1907 (postcard).
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: about 1907.
//  ESTIMATE: size 48 x 20 ft, plate 12 ft, roof pitch, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photo checked)
depot(blocks = [[0, 48, 0, 20, 12, 0.55, 1, 1.5, 0]],
      pavs   = [],
      wins   = [[12.0, 0, 2.8, 5.5, 4.0], [12.0, 1, 2.8, 5.5, 4.0], [21.0, 0, 2.8, 5.5, 4.0], [10.0, 2, 2.8, 5.5, 4.0]],
      doors  = [[4.0, 0, 3.5, 8, 0], [4.0, 1, 3.5, 8, 0], [37.0, 0, 8, 8, 2], [37.0, 1, 8, 8, 2]],
      bays   = [[21.0, 1, 8, 3]],
      chims  = [[21.0, 10.0, 20.5]],
      plat   = [-8, 64, 12, 0.4],
      rooms  = [[0, 16, 0], [16, 10, 1], [26, 22, 3]]);
