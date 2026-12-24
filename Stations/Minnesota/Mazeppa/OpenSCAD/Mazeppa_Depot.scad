// =====================================================================
//  MILWAUKEE ROAD - MAZEPPA, MN DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Mazeppa Minnesota depot, view with car
//  The photographs show: plain gable frame depot, door between two windows in the end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 54 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1.5;   // the roof runs this far past the end walls
blocks = [[0, 54, 0, 24, 13, 0.5, 1, 1.5, 0]];
wins   = [[8, 1, 2.8, 6, 3.9, 0], [20, 1, 2.8, 6, 3.9, 0], [19, 2, 2.8, 6, 3.9, 0], [5, 2, 2.8, 6, 3.9, 0], [9, 0, 2.8, 6, 3.9, 0], [27, 0, 2.8, 6, 3.9, 0]];
doors  = [[45, 1, 7, 8, 2, 0], [12, 2, 3.2, 7, 0, 0], [12, 3, 7, 8, 2, 0], [45, 0, 7, 8, 2, 0]];
bays   = [[30, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[26, 12, 22]],
      plat  = [-8, 70, 12, 0.6],
      main  = 0, rooms = [[0, 24, 0], [24, 10.95, 1], [34.95, 19.05, 3]]);
x_band(blocks, wins, doors, bays, 3.4);
