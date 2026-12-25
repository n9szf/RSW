// =====================================================================
//  MILWAUKEE ROAD - BIG STONE CITY, SD DEPOT
//  Rib Side Works.  REV 2, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: Sanborn fire insurance map, 1916: named "R.R. Depot", the west end two storeys, the rest one storey, with a small bay on the track (south) side at the joint.
//  The version before it is kept as Notes/Big_Stone_City_Depot_rev1.scad.
//  ESTIMATE: heights, roof shapes, every door and window (they follow the company's combination depots with rooms upstairs), room lengths and colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
WAIN = 2.1; GABLE_OUT = 1.8;
blocks = [[37, 30, 0, 24, 22.12, 0.6, 1, 2.6, 0], [0, 37, 0, 24, 13, 0.55, 5, 3.2, 0]];
wins   = [[61, 0, 2.8, 4.4, 14.6, 0], [52, 0, 2.8, 4.4, 14.6, 0], [43, 0, 2.8, 4.4, 14.6, 0], [61, 1, 2.8, 4.4, 14.6, 0], [52, 1, 2.8, 4.4, 14.6, 0], [43, 1, 2.8, 4.4, 14.6, 0], [61.9, 1, 2.8, 6, 4.1, 0], [61.9, 0, 2.8, 6, 4.1, 0], [43.6, 0, 2.8, 6, 4.1, 0], [7.2, 3, 2.8, 6, 4.1, 0], [7.2, 3, 2.8, 4.4, 14.6, 0], [16.8, 3, 2.8, 6, 4.1, 0], [16.8, 3, 2.8, 4.4, 14.6, 0], [12, 2, 4, 2, 8, 1]];
doors  = [[53.5, 1, 3.2, 7.3, 0, 0], [52.9, 0, 3.2, 7.3, 0, 0], [14.06, 1, 6.5, 7.6, 2, 1], [14.06, 0, 6.5, 7.6, 2, 1]];
bays   = [[41.7, 1, 9, 2.7, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[48.4, 12, 32.32]], plat = [-6, 79, 12, 0.6], main = 0, rooms = [[0, 11.5, 1], [11.5, 18.5, 0]]);
x_roof(blocks[1], 1, 2.5, 0, [blocks[0]], true, false);
x_eave(blocks[1], 3, 35);
x_floor2(blocks[0], 12.6);
x_lid(blocks, bays);
