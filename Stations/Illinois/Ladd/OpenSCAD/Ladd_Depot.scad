// =====================================================================
//  MILWAUKEE ROAD - LADD, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Ladd 1960 (two photos)
//  The photographs show: hip-roofed frame depot with bracketed eaves, two thin chimneys.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 50 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 50, 0, 24, 12.7, 0.48, 0, 3.5, 0]];
wins   = [[44, 1, 2.8, 5.92, 3.9, 0], [8, 3, 2.8, 6, 3.9, 0], [25, 0, 2.8, 5.92, 3.9, 0], [41.67, 0, 2.8, 5.92, 3.9, 0]];
doors  = [[37, 1, 3.2, 7, 0, 0], [19, 1, 3.2, 7, 0, 0], [8, 1, 7, 8, 2, 0], [17, 3, 3.2, 7, 0, 0], [12, 2, 5.4, 7, 1, 0], [8, 0, 7, 8, 2, 0]];
bays   = [[28, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[26, 12.8, 21.46], [14, 12.8, 21.46]],
      plat  = [-8, 66, 12, 0.6],
      main  = 0, rooms = [[0, 23.05, 3], [23.05, 10.95, 1], [34, 16, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
