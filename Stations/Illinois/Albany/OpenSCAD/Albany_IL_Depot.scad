// =====================================================================
//  MILWAUKEE ROAD - ALBANY, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Albany 1958; also MILW Depot Albany, Illinois
//  The photographs show: small white frame depot, gable roof, two windows in the end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 42 x 20 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[0, 42, 0, 20, 12.5, 0.5, 1, 2.5, 0]];
wins   = [[36, 1, 2.8, 6, 3.9, 0], [15, 3, 2.8, 6, 3.9, 0], [5, 3, 2.8, 6, 3.9, 0], [31.5, 0, 2.8, 6, 3.9, 0]];
doors  = [[29, 1, 3.2, 7, 0, 0], [8, 1, 7, 8, 2, 0], [10, 2, 7, 8, 2, 0], [8, 0, 7, 8, 2, 0]];
bays   = [[20, 1, 8, 2, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[20, 10, 20.5]],
      plat  = [-8, 58, 12, 0.6],
      main  = 0, rooms = [[0, 15.05, 3], [15.05, 10.95, 1], [26, 16, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
