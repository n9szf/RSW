// =====================================================================
//  MILWAUKEE ROAD - MENDOTA, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Mendota 1951 and 1961; also Flickr, Mendota Milwaukee Depot 1952
//  The photographs show: steep hip roof over the passenger end with a big gable on the track side, lower and longer freight end behind, dark lower walls.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 44 x 30 + 46 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[46, 44, 0, 30, 15.2, 0.85, 5, 5, 0], [0, 46, 6, 24, 13, 0.5, 5, 4, 0], [59, 14, 15, 19.5, 15.2, 0.95, 2, 1.4, 0]];
wins   = [[78, 1, 2.8, 5.85, 3.9, 0], [63, 1, 2.4, 6, 3.9, 2], [66, 1, 2.4, 6, 3.9, 2], [69, 1, 2.4, 6, 3.9, 2], [57, 1, 2.8, 5.85, 3.9, 0], [23, 3, 2.8, 6, 3.9, 0], [15, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [57, 0, 2.8, 5.85, 3.9, 0], [79, 0, 2.8, 5.85, 3.9, 0], [7.67, 0, 2.8, 5.9, 3.9, 1], [38.33, 0, 2.8, 5.9, 3.9, 1]];
doors  = [[84, 1, 3.2, 6.95, 0, 0], [51, 1, 3.2, 6.95, 0, 0], [36, 1, 5.4, 7, 1, 1], [18, 1, 7, 8, 2, 1], [18, 2, 7, 8, 2, 1], [18, 0, 7, 8, 2, 1]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[70, 15.8, 30.95], [60, 15.8, 30.95]],
      plat  = [-8, 106, 12, 0.6],
      main  = 0, rooms = [[0, 15.05, 3], [15.05, 10.95, 1], [26, 18, 0]]);
x_roof(blocks[0], 0, 20, 5, [blocks[1]], true, true);
x_eave(blocks[0], 48, 89);
x_roof(blocks[1], 0, 4, 16, [blocks[0]], true, false);
x_eave(blocks[1], 2, 45);
x_band(blocks, wins, doors, bays, 3.4);
