// =====================================================================
//  MILWAUKEE ROAD - DELMONT, SD DEPOT
//  Rib Side Works.  REV 2, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: Sanborn fire insurance map, edition 003: named "C.M.& St.P. R.R. Station", the north end two storeys, the rest one storey, with a bay on the track (west) side at the joint.
//  The version before it is kept as Notes/Delmont_Depot_rev1.scad.
//  ESTIMATE: heights, roof shapes, every door and window (they follow the company's combination depots with rooms upstairs), room lengths and colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
WAIN = 2.1; GABLE_OUT = 1.8;
blocks = [[40, 30, 0, 22.5, 22.12, 0.6, 1, 2.6, 0], [0, 40, 0, 22.5, 13, 0.55, 5, 3.2, 0]];
wins   = [[64, 0, 2.8, 4.4, 14.6, 0], [55, 0, 2.8, 4.4, 14.6, 0], [46, 0, 2.8, 4.4, 14.6, 0], [64, 1, 2.8, 4.4, 14.6, 0], [55, 1, 2.8, 4.4, 14.6, 0], [46, 1, 2.8, 4.4, 14.6, 0], [64.9, 1, 2.8, 6, 4.1, 0], [64.9, 0, 2.8, 6, 4.1, 0], [46.6, 0, 2.8, 6, 4.1, 0], [6.75, 3, 2.8, 6, 4.1, 0], [6.75, 3, 2.8, 4.4, 14.6, 0], [15.75, 3, 2.8, 6, 4.1, 0], [15.75, 3, 2.8, 4.4, 14.6, 0], [11.25, 2, 4, 2, 8, 1]];
doors  = [[56.5, 1, 3.2, 7.3, 0, 0], [55.9, 0, 3.2, 7.3, 0, 0], [15.2, 1, 6.5, 7.6, 2, 1], [15.2, 0, 6.5, 7.6, 2, 1]];
bays   = [[44, 1, 8.6, 3.9, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[51.4, 11.25, 31.87]], plat = [-6, 82, 12, 0.6], main = 0, rooms = [[0, 11.5, 1], [11.5, 18.5, 0]]);
x_roof(blocks[1], 1, 2.5, 0, [blocks[0]], true, false);
x_eave(blocks[1], 3, 38);
x_floor2(blocks[0], 12.6);
x_lid(blocks, bays);
