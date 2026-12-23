// =====================================================================
//  MILWAUKEE ROAD - LINTON, ND DEPOT
//  Rib Side Works, nightly buildings 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found; sized like the company 24 x 60 Class A standard (MPL 8459) - ESTIMATE.
//  Built: about 1903 (the branch was working in 1903).
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: size 60 x 24 ft, plate 13 ft, roof pitch, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photo checked)
depot(blocks = [[0, 60, 0, 24, 13, 0.5, 1, 1.5, 0]],
      pavs   = [],
      wins   = [[13.5, 0, 2.8, 5.5, 4.0], [13.5, 1, 2.8, 5.5, 4.0], [24.0, 0, 2.8, 5.5, 4.0], [12.0, 2, 2.8, 5.5, 4.0], [12.0, 3, 2.8, 5.5, 4.0]],
      doors  = [[4.5, 0, 3.5, 8, 0], [4.5, 1, 3.5, 8, 0], [37.5, 0, 8, 8, 2], [52.5, 0, 8, 8, 2], [37.5, 1, 8, 8, 2], [52.5, 1, 8, 8, 2]],
      bays   = [[24.0, 1, 8, 3]],
      chims  = [[24.0, 12.0, 22.0]],
      plat   = [-8, 76, 12, 0.4],
      rooms  = [[0, 18, 0], [18, 12, 1], [30, 30, 3]]);
