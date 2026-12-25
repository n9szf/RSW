// =====================================================================
//  MILWAUKEE ROAD - SOUTH WAYNE, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: South Wayne 1948 and 1956; also three other views
//  The photographs show: tall board-and-batten depot with a row of small attic windows under the eaves, freight door and high platform at one end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 66 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
FLOOR = 2;   // high floor, level with the platform
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[0, 66, 0, 26, 16.5, 0.62, 1, 2.5, 0]];
wins   = [[13, 1, 2.8, 6, 4.4, 0], [40, 1, 2.8, 6, 4.4, 0], [14, 1, 2.4, 2, 11.6, 0], [26, 1, 2.4, 2, 11.6, 0], [38, 1, 2.4, 2, 11.6, 0], [50, 1, 2.4, 2, 11.6, 0], [21, 2, 2.8, 6, 4.4, 0], [9, 2, 2.8, 6, 4.4, 0], [10.4, 2, 2.4, 4, 14, 0], [15.6, 2, 2.4, 4, 14, 0], [10.4, 3, 2.4, 4, 14, 0], [15.6, 3, 2.4, 4, 14, 0], [8.25, 0, 2.8, 6, 4.4, 0], [8.25, 0, 2.8, -0.75, 14.5, 0], [24.75, 0, 2.8, 6, 4.4, 0], [24.75, 0, 2.8, -0.75, 14.5, 0], [41.25, 0, 2.8, 6, 4.4, 0], [41.25, 0, 2.8, -0.75, 14.5, 0]];
doors  = [[7, 1, 3.2, 7, 0, 0], [33, 1, 3.2, 7, 0, 0], [54, 1, 7, 8, 2, 0], [15, 2, 3.2, 7, 0, 0], [17, 3, 7, 8, 2, 0], [54, 0, 7, 8, 2, 0]];
bays   = [[23, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[22, 13, 27.56]],
      plat  = [-8, 82, 12, 1.1],
      main  = 0, rooms = [[0, 17, 0], [17, 9.95, 1], [26.95, 39.05, 3]]);
x_batten(blocks, wins, doors, bays, 4.4, [0]);
x_band(blocks, wins, doors, bays, 3.9);
x_lid(blocks, bays);
