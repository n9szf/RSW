// =====================================================================
//  MILWAUKEE ROAD - PORT EDWARDS, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Port Edwards 1957; also Clio, Port Edwards Former Depot Grounds
//  The photographs show: steep hip roof flaring at the eaves, two chimneys, white walls; used jointly with the C&NW and Soo Line.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 62 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
// Chimneys raised 24 Dec 2026 (Tom) to about 3 ft above the nearby roof: ESTIMATE, no drawing. They ended at or below the roof.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 62, 0, 26, 14.2, 0.7, 3, 4.5, 0]];
wins   = [[57, 1, 2.8, 5.95, 3.9, 0], [51, 1, 2.8, 5.95, 3.9, 0], [39, 1, 2.8, 5.95, 3.9, 0], [33, 1, 2.8, 5.95, 3.9, 0], [19, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [23.25, 0, 2.8, 5.95, 3.9, 0], [38.75, 0, 2.8, 5.95, 3.9, 0], [54.25, 0, 2.8, 5.95, 3.9, 0]];
doors  = [[45, 1, 3.2, 7, 0, 0], [9, 1, 7, 8, 2, 0], [13, 2, 7, 8, 2, 0], [9, 0, 7, 8, 2, 0]];
bays   = [[24, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[46, 13, 31.5], [22, 13, 31.5]],
      plat  = [-8, 78, 12, 0.6],
      main  = 0, rooms = [[0, 19.05, 3], [19.05, 10.95, 1], [30, 32, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
