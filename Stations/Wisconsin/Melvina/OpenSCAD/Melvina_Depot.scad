// =====================================================================
//  MILWAUKEE ROAD - MELVINA, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Melvina 1959
//  The photographs show: the small late shelter, a one-room hut with a window in the end and a stovepipe.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 16 x 10 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 16, 0, 10, 9.5, 0.45, 1, 1, 0]];
wins   = [[5, 2, 2.8, 4.7, 3.9, 0], [8, 0, 2.8, 3.95, 3.9, 0]];
doors  = [[10, 1, 3.2, 6.2, 0, 0]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[12, 5, 14.75]],
      plat  = [-8, 32, 12, 0.6],
      main  = 0, rooms = [[0, 16, 0]]);

