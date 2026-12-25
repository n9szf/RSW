// =====================================================================
//  MILWAUKEE ROAD - BROWNTOWN, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Browntown 1948 and 1956; also two early views
//  The photographs show: tall board-and-batten depot, two upstairs windows at one end, round vent and freight door at the other.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 58 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[0, 58, 0, 26, 16.5, 0.58, 1, 2, 0]];
wins   = [[41, 1, 2.8, 6, 3.9, 0], [20, 3, 2.8, 6, 3.9, 0], [6, 3, 2.8, 6, 3.9, 0], [20, 3, 2.4, 4, 11.7, 0], [6, 3, 2.4, 4, 11.7, 0], [21.75, 0, 2.8, 6, 3.9, 0], [21.75, 0, 2.8, 0.14, 14, 0], [36.25, 0, 2.8, 6, 3.9, 0], [36.25, 0, 2.8, 0.14, 14, 0], [50.75, 0, 2.8, 6, 3.9, 0], [50.75, 0, 2.8, 0.14, 14, 0]];
doors  = [[49, 1, 3.2, 7, 0, 0], [24, 1, 3.2, 7, 0, 0], [12, 1, 7, 8, 2, 0], [13, 3, 3.2, 7, 0, 0], [13, 2, 7, 8, 2, 0], [12, 0, 7, 8, 2, 0]];
bays   = [[33, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[38, 13, 27.04]],
      plat  = [-8, 74, 12, 0.6],
      main  = 0, rooms = [[0, 27.05, 3], [27.05, 11.95, 1], [39, 19, 0]]);
x_vent(blocks[0], 2, 17.7, 1.5);
x_batten(blocks, wins, doors, bays, 3.9, [0]);
x_band(blocks, wins, doors, bays, 3.4);
x_lid(blocks, bays);
