// =====================================================================
//  MILWAUKEE ROAD - CHERRY, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Cherry 1930; also a postcard, St. Paul Depot, Cherry, Ill.
//  The photographs show: hip-roofed frame depot, wide eaves, tall central chimney, dark band.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 54 x 22 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 54, 0, 22, 13, 0.5, 0, 4, 0]];
wins   = [[5, 1, 2.8, 5.9, 3.9, 0], [19, 1, 2.8, 5.9, 3.9, 0], [16, 2, 2.8, 6, 3.9, 0], [9, 0, 2.8, 5.9, 3.9, 0], [27, 0, 2.8, 5.9, 3.9, 0], [45, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[12, 1, 3.2, 7, 0, 0], [38, 1, 3.2, 7, 0, 0], [47, 1, 5.4, 7, 1, 0], [9, 2, 3.2, 7, 0, 0], [11, 3, 5.4, 7, 1, 0]];
bays   = [[28, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[24, 11.8, 21.5]],
      plat  = [-8, 70, 12, 0.6],
      main  = 0, rooms = [[0, 22, 0], [22, 12, 1], [34, 20, 3]]);
x_band(blocks, wins, doors, bays, 3.4);
