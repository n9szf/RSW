// =====================================================================
//  MILWAUKEE ROAD - GALLATIN GATEWAY, MT RAILROAD HOTEL AND PASSENGER STATION
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-31.
//  EVIDENCE: Milwaukee Road public timetables, station indexes 1943, 1953 (company); National Register of Historic Places - Gallatin Gateway Inn, 1980 (government); Wikipedia - Gallatin Gateway Inn; Gallatin Gateway, Montana (web)
//  No plan found; Research Library (R:) not reachable tonight.
//  ESTIMATE: every size (lobby 60 x 46, wings 70 x 38 ft), the window and door places, the bay, the rooms, the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: cream stucco, red tile roof, dark brown trim (Spanish Colonial Revival; no colour photograph checked) - ESTIMATE
COL_STUC = "#E6DCC4"; COL_ROOF = "#9C4A32"; COL_TRIM = "#4F3A2A"; COL_SASH = COL_TRIM;
GABLE_OUT = 1.2;
blocks = [[0, 60, 0, 46, 28, 0.35, 0, 3, 1],          // tall lobby (passenger station and hotel lobby)   ESTIMATE
          [-70, 70, 4, 38, 22, 0.40, 0, 2.5, 1],      // west wing, two storeys of rooms                  ESTIMATE
          [60, 70, 4, 38, 22, 0.40, 0, 2.5, 1]];      // east wing (dining room end)                      ESTIMATE
wins   = [for (x = [10 : 10 : 50]) [x, 0, 5, 14, 4],  // tall lobby windows, town side
          for (x = [10 : 10 : 50]) [x, 1, 5, 14, 4],  // tall lobby windows, track side
          for (x = [-64 : 8 : -8]) each [[x, 0, 3, 5, 3.5, 1], [x, 0, 3, 5, 13, 1], [x, 1, 3, 5, 3.5, 1], [x, 1, 3, 5, 13, 1]],
          for (x = [66 : 8 : 124]) each [[x, 0, 3, 5, 3.5, 2], [x, 0, 3, 5, 13, 2], [x, 1, 3, 5, 3.5, 2], [x, 1, 3, 5, 13, 2]]];
doors  = [[30, 0, 6, 9, 0], [30, 1, 6, 9, 0], [120, 1, 6, 8, 1, 2]];
depot(blocks = blocks, wins = wins, doors = doors,
      chims = [[-40, 23, 30], [100, 23, 30], [46, 10, 36]],
      plat  = [-80, 220, 12, 0.6],
      main  = 0, rooms = [[0, 60, 0]]);   // lobby / waiting room; wing rooms not drawn - ESTIMATE
x_floor2(blocks[1], 12);
x_floor2(blocks[2], 12);
