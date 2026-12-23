// =====================================================================
//  MILWAUKEE ROAD - TRAIL CITY, SD DEPOT
//  Rib Side Works, nightly buildings 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found; sized like the company 24 x 48 Class B standard (MPL 6297) - ESTIMATE.
//  Built: about 1910-1911 (branches built 1910; town founded 1911).
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 48 x 24 ft, plate 12 ft, roof pitch, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photo checked)
depot(blocks = [[0, 48, 0, 24, 12, 0.5, 1, 1.5, 0]],
      pavs   = [],
      wins   = [[9.0, 0, 2.8, 5.5, 4.0], [9.0, 1, 2.8, 5.5, 4.0], [19.0, 0, 2.8, 5.5, 4.0], [12.0, 2, 2.8, 5.5, 4.0]],
      doors  = [[1.6, 0, 3.5, 8, 0], [1.6, 1, 3.5, 8, 0], [36.0, 0, 8, 8, 2], [36.0, 1, 8, 8, 2]],
      bays   = [[19.0, 1, 8, 3]],
      chims  = [[19.0, 12.0, 21.0]],
      plat   = [-8, 64, 12, 0.4],
      rooms  = [[0, 14, 0], [14, 10, 1], [24, 24, 3]]);
