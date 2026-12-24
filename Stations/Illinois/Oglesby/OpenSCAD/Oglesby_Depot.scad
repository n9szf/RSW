// =====================================================================
//  MILWAUKEE ROAD - OGLESBY, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Oglesby 1960; also a 1910 view (CM&StP Station, Oglesby)
//  The photographs show: hip roof with wide eaves and a central chimney, light walls with a dark band.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 52 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 52, 0, 24, 13.2, 0.5, 0, 4.5, 0]];
wins   = [[40, 1, 2.8, 5.85, 3.9, 0], [18, 1, 2.8, 5.85, 3.9, 0], [8.67, 0, 2.8, 5.85, 3.9, 0], [26, 0, 2.8, 5.85, 3.9, 0], [43.33, 0, 2.8, 5.85, 3.9, 0]];
doors  = [[46, 1, 3.2, 6.95, 0, 0], [23, 1, 3.2, 6.95, 0, 0], [9, 1, 5.4, 6.95, 1, 0], [16, 3, 3.2, 7, 0, 0], [8, 3, 5.4, 7, 1, 0], [12, 2, 7, 8, 2, 0]];
bays   = [[31, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[26, 12.8, 22.2]],
      plat  = [-8, 68, 12, 0.6],
      main  = 0, rooms = [[0, 25, 0], [25, 11.95, 1], [36.95, 15.05, 3]]);
x_band(blocks, wins, doors, bays, 3.4);
