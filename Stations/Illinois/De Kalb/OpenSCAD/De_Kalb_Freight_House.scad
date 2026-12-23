// =====================================================================
//  MILWAUKEE ROAD - DE KALB, IL FREIGHT HOUSE
//  Rib Side Works, nightly buildings 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found.
//  Built: about 1904-1910 (CM&G reached DeKalb 1904; freight house there by 1910).
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: about 1910-1940.
//  ESTIMATE: size 50 x 20 ft, plate 13 ft, roof pitch, every opening, room lengths, colours, floor height.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photo checked)
FLOOR = 3.5;   // floor above grade, ft (ESTIMATE)
depot(blocks = [[0, 50, 0, 20, 13, 0.4, 1, 1.5, 0]],
      pavs   = [],
      wins   = [[5.0, 0, 2.8, 5.5, 6.0], [5.0, 1, 2.8, 5.5, 6.0], [10.0, 3, 2.8, 5.5, 6.0]],
      doors  = [[20.0, 0, 8, 8, 2], [40.0, 0, 8, 8, 2], [20.0, 1, 8, 8, 2], [40.0, 1, 8, 8, 2]],
      bays   = [],
      chims  = [[5.0, 10.0, 20.0]],
      plat   = [-4, 58, 8, 3.2],
      rooms  = [[0, 10, 1], [10, 40, 3]]);
