// =====================================================================
//  MILWAUKEE ROAD - ROCKLAND, WI DEPOT
//  Rib Side Works.  REV 2, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: Sanborn fire insurance map, 1922: a very small station named "C.M.& St.P. R'y and C.& N.W. R'y Station", used by both railroads, standing end-on between their main lines; two joined one-storey frame parts with 9 ft walls, the station itself and an "American Express" room, with a small bay on the west side.
//  The version before it is kept as Notes/Rockland_Depot_rev1.scad.
//  ESTIMATE: roof shape, every door and window, the rooms, the platforms and colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
DEPOT_BRACKETS = false; GABLE_OUT = 1.2; WAIN = 2.2;
// It stands end-on: the high-x end faces the Milwaukee track, the low-x end the North Western.  "Track side" (+y) here is the side with the bay.
blocks = [[0, 26, 0.6, 14.9, 10.4, 0.45, 5, 1.2, 0], [26, 21.8, 0, 16.2, 10.8, 0.45, 5, 1.2, 0]];
wins   = [[41, 1, 2.8, 5, 4, 1], [30, 0, 2.8, 5, 4, 1], [44, 0, 2.8, 5, 4, 1], [3.6, 3, 2.6, 5, 4, 1], [12.6, 3, 2.6, 5, 4, 1], [7, 2, 3, 2, 7.4, 0]];
doors  = [[45.6, 1, 2.8, 6.8, 0, 1], [37, 0, 3, 6.8, 0, 1], [13, 1, 6, 7, 2, 0], [13, 0, 6, 7, 2, 0]];
bays   = [[32.2, 1, 10, 2.4, 1]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[37.5, 8.1, 17.8]], plat = 0, main = 1, rooms = [[0, 12, 1], [12, 9.8, 0]]);
x_roof(blocks[0], 1, 1.2, 0, [blocks[1]], true, false);
x_roof(blocks[1], 1, 0, 1.2, [blocks[0]], true, true);
paint("platform") { fbox(48, -4, 0, 14, 25, 0.5); fbox(-10, -4, 0, 9.8, 25, 0.5); }
