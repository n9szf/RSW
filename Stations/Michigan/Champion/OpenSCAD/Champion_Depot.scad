// =====================================================================
//  MILWAUKEE ROAD - CHAMPION, MI DEPOT (by 1888 (maps); union depot with the DSS&A by 1902)
//  Rib Side Works, nightly buildings 2026-12-15.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: last depot 20 ft 6 in x 89 ft 6 in, frame, jointly owned by CM&StP and DSS&A (michiganrailroads.com); DSS&A moved in by 1902; sold 1975 and dismantled, lumber used for a house in Clarksburg (MNRHS citing The Soo, 1993).
//  ERA: as union depot about 1910.
//  ESTIMATE: plate 12 ft, gable roof, openings, rooms, colours (RSW default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE (size from michiganrailroads.com):
//   waiting room 0-26 ft, agent's office 26-38 ft, baggage and express 38-58 ft, freight room 58-89.5 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";

depot(blocks = [[0, 89.5, 0, 20.5, 12, 0.5, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[10.5, 0, 2.8, 5.5, 3.0], [10.5, 1, 2.8, 5.5, 3.0], [19.5, 0, 2.8, 5.5, 3.0], [19.5, 1, 2.8, 5.5, 3.0], [32.0, 0, 2.8, 5.5, 3.0], [6.1, 2, 2.8, 5.5, 3.0], [6.1, 3, 2.8, 4.5, 3.5], [14.3, 2, 2.8, 5.5, 3.0], [14.3, 3, 2.8, 4.5, 3.5]],
      doors  = [[4, 1, 3.5, 8, 0], [4, 0, 3.5, 8, 0], [48.0, 0, 6, 8, 2], [48.0, 1, 6, 8, 2], [73.8, 0, 8, 8, 2], [73.8, 1, 8, 8, 2]],
      bays   = [[32.0, 1, 9, 3]],
      chims  = [[13.0, 10.2, 20.1], [32.0, 10.2, 20.1]],
      plat   = [-8, 105.5, 12, 0.4],
      rooms  = [[0, 26, 0], [26, 12, 1], [38, 20, 2], [58, 31.5, 3]]);
