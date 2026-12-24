// =====================================================================
//  MILWAUKEE ROAD - BOUTON, IA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: three copies of an early view of Bouton with a train
//  The photographs show: small gable frame depot; seen at a distance.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 40 x 20 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[0, 40, 0, 20, 12.1, 0.55, 1, 2, 0]];
wins   = [[34, 1, 2.8, 5.9, 3.9, 0], [30, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[27, 1, 3.2, 7, 0, 0], [8, 1, 7, 8, 2, 0], [10, 2, 7, 8, 2, 0], [8, 0, 7, 8, 2, 0]];
bays   = [[19, 1, 8, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[22, 10, 20.6]],
      plat  = [-8, 56, 12, 0.6],
      main  = 0, rooms = [[0, 15.05, 3], [15.05, 9.95, 1], [25, 15, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
