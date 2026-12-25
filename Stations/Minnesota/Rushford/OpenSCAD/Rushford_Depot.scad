// =====================================================================
//  MILWAUKEE ROAD - RUSHFORD, MN DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Rushford 1954
//  The photographs show: two-storey board-and-batten depot, nearly blank end wall with two boarded windows, dark band; the roof over the platform is not modelled.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 62 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[0, 62, 0, 26, 20.5, 0.45, 1, 2.5, 0]];
wins   = [[13, 1, 2.8, 6, 3.9, 0], [6, 1, 2.8, 6, 3.9, 0], [54, 1, 2.8, 4.17, 14, 0], [42, 1, 2.8, 4.17, 14, 0], [31, 1, 2.8, 4.17, 14, 0], [19, 1, 2.8, 4.17, 14, 0], [7, 1, 2.8, 4.17, 14, 0], [20, 3, 2.8, 4.6, 14, 0], [6, 3, 2.8, 4.6, 14, 0], [19, 2, 2.8, 6, 3.9, 0], [7, 2, 2.8, 6, 3.9, 0], [19, 2, 2.8, 4.6, 14, 0], [7, 2, 2.8, 4.6, 14, 0], [7.75, 0, 2.8, 6, 3.9, 0], [7.75, 0, 2.8, 4.17, 14, 0], [23.25, 0, 2.8, 6, 3.9, 0], [23.25, 0, 2.8, 4.17, 14, 0], [38.75, 0, 2.8, 6, 3.9, 0], [38.75, 0, 2.8, 4.17, 14, 0]];
doors  = [[52, 1, 7, 8, 2, 0], [42, 1, 3.2, 7, 0, 0], [21, 1, 3.2, 7, 0, 0], [52, 0, 7, 8, 2, 0]];
bays   = [[31, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[20, 13, 29.35]],
      plat  = [-8, 78, 12, 0.6],
      main  = 0, rooms = [[0, 25, 0], [25, 9.95, 1], [34.95, 27.05, 3]]);
x_batten(blocks, wins, doors, bays, 3.9, [0]);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[0], 12);
x_lid(blocks, bays);
