// =====================================================================
//  MILWAUKEE ROAD - HAMPSHIRE, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Hampshire 1960 (the six photos cover two buildings)
//  The photographs show: the small late depot with a low gable and a bay near one end; an older, longer depot with a cross gable stood here in 1940.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 40 x 16 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 40, 0, 16, 11.5, 0.35, 1, 1, 0]];
wins   = [[6.35, 2, 2.6, 6, 3.9, 0], [9.65, 2, 2.6, 6, 3.9, 0], [8, 3, 2.8, 6, 3.9, 0], [10, 0, 2.8, 6, 3.9, 0]];
doors  = [[6, 1, 3.2, 7, 0, 0], [21, 1, 3.2, 7, 0, 0], [33, 1, 7, 8, 2, 0], [33, 0, 7, 8, 2, 0]];
bays   = [[14, 1, 8, 2, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[13, 8, 17.3]],
      plat  = [-8, 56, 12, 0.6],
      main  = 0, rooms = [[0, 8, 0], [8, 12, 1], [20, 20, 3]]);
x_band(blocks, wins, doors, bays, 3.4);
