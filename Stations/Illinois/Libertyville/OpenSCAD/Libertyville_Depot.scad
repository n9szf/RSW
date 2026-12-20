// =====================================================================
//  MILWAUKEE ROAD - LIBERTYVILLE, IL DEPOT (1880-81 branch from Rondout reached Libertyville (first depot on First St); later passenger depot east of Milwaukee Ave after extension to Fox Lake; MPL has a 1900 20x50 passenger depot plan found under 'Libertyville')
//  Rib Side Works, nightly buildings 2026-12-19 (evening run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: MPL MilwRoad 6181 '20' X 50' Passenger Depot' (1900, elevations and floor plan, Album of Depot Plans) - turned up by the Libertyville search; link to this town not confirmed
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: (size 50 x 20 ft from the sources) plate 12.5 ft, roof, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: default Milwaukee Road light gray body, dark gray trim (no colour photo found)
depot(blocks = [[0.0, 50.0, 0, 20.0, 12.5, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[27.5, 0, 2.8, 5.5, 3.0], [41.0, 0, 2.8, 5.5, 3.0], [41.0, 1, 2.8, 5.5, 3.0], [6.0, 2, 2.8, 5.5, 3.0], [14.0, 2, 2.8, 5.5, 3.0]],
      doors  = [[11.5, 1, 8, 8, 2], [11.5, 0, 8, 8, 2], [35.5, 1, 3.5, 8, 0], [35.5, 0, 3.5, 8, 0]],
      bays   = [],
      chims  = [[27.5, 10.0, 21.0], [41.0, 10.0, 21.0]],
      plat   = [-8, 66.0, 12, 0.4],
      rooms  = [[0.0, 23.0, 3], [23.0, 9.0, 1], [32.0, 18.0, 0]]);
