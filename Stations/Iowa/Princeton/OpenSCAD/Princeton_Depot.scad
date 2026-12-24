// =====================================================================
//  MILWAUKEE ROAD - PRINCETON, IA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Princeton Iowa depot, two copies of an early photo
//  The photographs show: long hip-roofed depot with deep bracketed eaves and a decorated gable over the bay.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 66 x 22 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 66, 0, 22, 13.4, 0.6, 0, 4, 0], [47, 10, 11, 14.5, 13.4, 0.95, 2, 1.4, 0]];
wins   = [[50.5, 1, 2.4, 6, 3.9, 1], [53.5, 1, 2.4, 6, 3.9, 1], [28, 1, 2.8, 5.9, 3.9, 0], [11, 3, 2.8, 6, 3.9, 0], [8.25, 0, 2.8, 5.9, 3.9, 0], [24.75, 0, 2.8, 5.9, 3.9, 0], [57.75, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[61, 1, 3.2, 7, 0, 0], [39, 1, 7, 8, 2, 0], [16, 1, 7, 8, 2, 0], [6, 1, 3.2, 7, 0, 0], [11, 2, 5.4, 7, 1, 0], [39, 0, 7, 8, 2, 0]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[56, 11.8, 23]],
      plat  = [-8, 82, 12, 0.6],
      main  = 0, rooms = [[0, 47.05, 3], [47.05, 10.95, 1], [58, 8, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
