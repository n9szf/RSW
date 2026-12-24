// =====================================================================
//  MILWAUKEE ROAD - FULTON, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Fulton 1956; also MILW Depot Fulton Ill. 1980
//  The photographs show: low frame depot, hip roof, shallow bay with two pairs of windows, one freight door.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 42 x 17 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 42, 0, 17, 12.5, 0.5, 0, 3, 0]];
wins   = [[13, 3, 2.8, 6, 3.9, 0], [5, 3, 2.8, 6, 3.9, 0], [10.5, 0, 2.8, 5.9, 3.9, 0], [31.5, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[37, 1, 3.2, 7, 0, 0], [17, 1, 7, 8, 2, 0], [9, 2, 5.4, 7, 1, 0], [17, 0, 7, 8, 2, 0]];
bays   = [[28, 1, 8, 2, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[28, 9.3, 19.75]],
      plat  = [-8, 58, 12, 0.6],
      main  = 0, rooms = [[0, 23.05, 3], [23.05, 10.95, 1], [34, 8, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
