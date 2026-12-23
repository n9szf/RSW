// =====================================================================
//  MILWAUKEE ROAD - LIBERTYVILLE, IL DEPOT (1900, the second depot, on the Madison Division)
//  Rib Side Works, nightly buildings 2026-12-19 (evening run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: MPL MilwRoad 6181 '20' X 50' Passenger Depot' (1900, elevations and floor plan, Album of Depot Plans) - turned up by the Libertyville search; the sheet says "as built at Libertyville, Ill."
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  REV 2, 23 Dec 2026: size, windows, eaves, roof and openings measured off the full-size sheet 9 (MPL MilwRoad 6181); same numbers as Standard_09_Depot.scad.
//  ESTIMATE: colours, brackets, openings the sheet shows only on the plan; cresting left off.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: default Milwaukee Road light gray body, dark gray trim (no colour photo found)
depot(blocks = [[0.0, 50, 0, 20, 15.19, 0.57, 3, 6.7, 0]],
      pavs   = [],
      wins   = [[46.1, 1, 3, 5.8, 4.2], [16.2, 1, 3, 5.8, 4.2], [45.6, 0, 3, 5.8, 4.2], [37.2, 0, 3, 5.8, 4.2], [25.4, 0, 3, 5.8, 4.2], [17.3, 0, 3, 5.8, 4.2], [6, 3, 3, 5.8, 4.2], [14, 3, 3, 5.8, 4.2], [10, 2, 6, 1.6, 8.4]],
      doors  = [[40.4, 1, 3, 7.5, 0], [21.7, 1, 3, 7.5, 0], [8.7, 1, 5, 7.5, 1]],
      bays   = [[31.2, 1, 11, 3.6]],
      chims  = [[31.5, 10, 27.9]],
      plat   = [-6, 62.0, 12, 0.6],
      rooms  = [[0.0, 12.5, 2], [12.5, 13, 4], [25.5, 11.5, 1], [37.0, 13, 0]]);
