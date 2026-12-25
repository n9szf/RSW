// =====================================================================
//  MILWAUKEE ROAD - FAIRWATER, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Fairwater 1951 (two photos)
//  The photographs show: board-and-batten gable depot, high platform at one end, two windows in the other.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 44 x 20 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[0, 44, 0, 20, 13, 0.52, 1, 2.5, 0]];
wins   = [[8, 1, 2.8, 6, 3.9, 0], [8.35, 3, 2.6, 6, 3.9, 0], [11.65, 3, 2.6, 6, 3.9, 0], [14, 2, 2.8, 6, 3.9, 0], [6, 2, 2.8, 6, 3.9, 0], [11, 0, 2.8, 6, 3.9, 0]];
doors  = [[36, 1, 7, 8, 2, 0], [26, 1, 3.2, 7, 0, 0], [36, 0, 7, 8, 2, 0]];
bays   = [[18, 1, 8, 2, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[20, 10, 21.2]],
      plat  = [-8, 60, 12, 0.6],
      main  = 0, rooms = [[0, 12, 0], [12, 12, 1], [24, 20, 3]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_batten(blocks, wins, doors, bays, 3.9, [0]);
x_band(blocks, wins, doors, bays, 3.4);
