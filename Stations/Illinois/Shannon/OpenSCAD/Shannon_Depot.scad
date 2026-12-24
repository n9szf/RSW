// =====================================================================
//  MILWAUKEE ROAD - SHANNON, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Shannon 1952 and undated (six photos)
//  The photographs show: frame depot with clipped gables, freight door and window in one end and a blank wall at the other, dark lower walls.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 62 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 62, 0, 24, 12.5, 0.45, 5, 3, 0]];
wins   = [[18, 1, 2.8, 6, 3.9, 0], [46, 1, 2.8, 6, 3.9, 0], [54, 1, 2.8, 6, 3.9, 0], [17, 2, 2.8, 6, 3.9, 0], [23.25, 0, 2.8, 6, 3.9, 0], [38.75, 0, 2.8, 6, 3.9, 0], [54.25, 0, 2.8, 6, 3.9, 0]];
doors  = [[9, 1, 7, 8, 2, 0], [38, 1, 3.2, 7, 0, 0], [7, 2, 7, 8, 2, 0], [9, 0, 7, 8, 2, 0]];
bays   = [[28, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[26, 12, 20.9]],
      plat  = [-8, 78, 12, 0.6],
      main  = 0, rooms = [[0, 23.05, 3], [23.05, 10.95, 1], [34, 28, 0]]);
x_jroof(blocks[0]);
x_eave(blocks[0], 2, 61);
x_band(blocks, wins, doors, bays, 3.4);
