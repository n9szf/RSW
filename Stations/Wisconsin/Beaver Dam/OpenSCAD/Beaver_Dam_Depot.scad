// =====================================================================
//  MILWAUKEE ROAD - BEAVER DAM, WI DEPOT (1900 (NRHP; Wisconsin AHI gives 1882, probably the year the downtown 'Frying Pan' spur was built))
//  Rib Side Works, nightly buildings 2026-12-19 (evening run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: Frost & Granger, Chicago (architects) - individual design, Late Victorian
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: (size 80 x 30 ft ESTIMATE) plate 12.5 ft, roof, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: brick (colour from the sources: red brick, stone sills), dark gray trim
depot(blocks = [[0.0, 80.0, 0, 30.0, 12.5, 0.55, 1, 2.5, 2]],
      pavs   = [],
      wins   = [[8.0, 0, 2.8, 5.5, 3.0], [8.0, 1, 2.8, 5.5, 3.0], [16.0, 0, 2.8, 5.5, 3.0], [16.0, 1, 2.8, 5.5, 3.0], [24.0, 0, 2.8, 5.5, 3.0], [24.0, 1, 2.8, 5.5, 3.0], [32.0, 0, 2.8, 5.5, 3.0], [32.0, 1, 2.8, 5.5, 3.0], [50.0, 0, 2.8, 5.5, 3.0], [9.0, 2, 2.8, 5.5, 3.0], [21.0, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.5, 1, 3.5, 8, 0], [3.5, 0, 3.5, 8, 0], [70.0, 1, 6, 8, 1], [70.0, 0, 6, 8, 1]],
      bays   = [],
      chims  = [[20.0, 15.0, 23.8], [50.0, 15.0, 23.8]],
      plat   = [-8, 96.0, 12, 0.4],
      rooms  = [[0.0, 40.0, 0], [40.0, 20.0, 1], [60.0, 20.0, 2]]);
