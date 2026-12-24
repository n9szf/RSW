// =====================================================================
//  MILWAUKEE ROAD - ROCK CITY, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Rock City 1950
//  The photographs show: small hip-roofed depot, light walls over a dark band, one chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 40 x 20 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 40, 0, 20, 12.3, 0.45, 0, 3, 0]];
wins   = [[34, 1, 2.8, 5.85, 3.9, 0], [21, 1, 2.8, 5.85, 3.9, 0], [5.35, 1, 2.6, 5.85, 3.9, 0], [8.65, 1, 2.6, 5.85, 3.9, 0], [14, 3, 2.8, 6, 3.9, 0], [6, 3, 2.8, 6, 3.9, 0], [10, 0, 2.8, 5.85, 3.9, 0], [30, 0, 2.8, 5.85, 3.9, 0]];
doors  = [[27, 1, 3.2, 6.95, 0, 0], [15, 1, 3.2, 6.95, 0, 0], [10, 2, 5.4, 7, 1, 0]];
bays   = [];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[22, 10.8, 19.8]],
      plat  = [-8, 56, 12, 0.6],
      main  = 0, rooms = [[0, 15.05, 3], [15.05, 10.95, 1], [26, 14, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
