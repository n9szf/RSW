// =====================================================================
//  MILWAUKEE ROAD - STILES JUNCTION, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Stiles Junction 1948 (two photos)
//  The photographs show: light gable depot, name board high on the side wall, one chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 50 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[0, 50, 0, 24, 13, 0.5, 1, 2.5, 0]];
wins   = [[6, 1, 2.8, 6, 3.9, 0], [40.35, 1, 2.6, 6, 3.9, 0], [43.65, 1, 2.6, 6, 3.9, 0], [12, 2, 2.8, 6, 3.9, 0], [8.33, 0, 2.8, 6, 3.9, 0], [25, 0, 2.8, 6, 3.9, 0], [41.67, 0, 2.8, 6, 3.9, 0]];
doors  = [[13, 1, 3.2, 7, 0, 0], [33, 1, 3.2, 7, 0, 0], [12, 3, 5.4, 7, 1, 0]];
bays   = [[23, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[16, 12, 22]],
      plat  = [-8, 66, 12, 0.6],
      main  = 0, rooms = [[0, 17, 0], [17, 9.95, 1], [26.95, 23.05, 3]]);
x_band(blocks, wins, doors, bays, 3.4);
