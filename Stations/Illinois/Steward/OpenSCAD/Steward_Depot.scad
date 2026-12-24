// =====================================================================
//  MILWAUKEE ROAD - STEWARD, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Steward Junction 1933 (three photos)
//  The photographs show: the depot at the junction with the CB&Q: low hip roof with deep eaves, dark boarded walls.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 44 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 44, 0, 24, 11, 0.32, 0, 4, 0]];
wins   = [[18, 1, 2.8, 4.62, 3.9, 0], [11, 0, 2.8, 4.62, 3.9, 0], [33, 0, 2.8, 4.62, 3.9, 0]];
doors  = [[9, 1, 5.4, 6.2, 1, 0], [35, 1, 3.2, 6.2, 0, 0], [12, 3, 5.4, 7, 1, 0]];
bays   = [[26, 1, 8, 2, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [],
      plat  = [-8, 60, 12, 0.6],
      main  = 0, rooms = [[0, 20, 0], [20, 12, 1], [32, 12, 3]]);

