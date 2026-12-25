// =====================================================================
//  MILWAUKEE ROAD - COSMOPOLIS, WA DEPOT
//  Rib Side Works.  REV 2, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: Sanborn fire insurance map, 1926: one storey, 12 ft walls, named "R.R. Passenger Depot"; from the west the rooms are waiting room, office with a bay 5 ft deep, a second waiting room, and an express and freight house on a 4 ft platform.
//  The version before it is kept as Notes/Cosmopolis_Depot_rev1.scad.
//  ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours. The map does not name the railroad; it is taken for the one the Milwaukee used, because the Northern Pacific depot is marked separately.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 4;   // the roof runs past the end walls as far as the eaves do (map) or by usual practice
module high_platform() paint("platform") { fbox(-12, 0, 0, 12, 24, 4); fbox(0, -6, 0, 41, 5.9, 4); }
high_platform();
blocks = [[0, 85, 0, 24, 14, 0.5, 1, 4, 0]];
wins   = [[43.4, 0, 2.8, 5.8, 4], [43.4, 1, 2.8, 5.8, 4], [59.75, 0, 2.8, 5.8, 4], [75.75, 0, 2.8, 5.8, 4], [81.3, 0, 2.8, 5.8, 4], [75.75, 1, 2.8, 5.8, 4], [81.3, 1, 2.8, 5.8, 4], [12, 2, 4, 2, 8], [7.2, 3, 2.8, 5.8, 4], [16.8, 3, 2.8, 5.8, 4]];
doors  = [[11.48, 0, 6.5, 7.6, 2], [11.48, 1, 6.5, 7.6, 2], [31.16, 0, 6.5, 7.6, 2], [31.16, 1, 6.5, 7.6, 2], [50.12, 0, 3.2, 7.2, 0], [50.12, 1, 3.2, 7.2, 0], [70.94, 0, 3.2, 7.2, 0], [70.94, 1, 3.2, 7.2, 0]];
bays   = [[59.8, 1, 13.5, 5]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[66.5, 12, 23.2]], plat = [-8, 101, 12, 0.6], rooms = [[0, 41, 3], [41, 12, 4], [53, 13.5, 1], [66.5, 18.5, 0]]);
