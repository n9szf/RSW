// =====================================================================
//  MILWAUKEE ROAD - MEDFORD, MN DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: west2k.com Steele County stations: Medford, three views
//  The photographs show: gable frame depot with deep eaves, triple-window bay, one chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 44 x 20 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 44, 0, 20, 12.5, 0.5, 1, 3, 0]];
wins   = [[5, 1, 2.8, 5.9, 3.9, 0], [10, 3, 2.8, 6, 3.9, 0], [10, 2, 2.8, 6, 3.9, 0], [11, 0, 2.8, 5.9, 3.9, 0], [33, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[35, 1, 3.2, 7, 0, 0], [14, 1, 5.4, 7, 1, 0]];
bays   = [[25, 1, 8, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[22, 10, 20.5]],
      plat  = [-8, 60, 12, 0.6],
      main  = 0, rooms = [[0, 19.05, 3], [19.05, 11.95, 1], [31, 13, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
