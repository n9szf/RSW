// =====================================================================
//  MILWAUKEE ROAD - WILMOT, SD DEPOT
//  Rib Side Works.  REV 2, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: Sanborn fire insurance map, 1910: named "R.R. Station", the north-west end two storeys, the rest one storey, with a small bay on the north-east side at the joint.
//  The version before it is kept as Notes/Wilmot_Depot_rev1.scad.
//  ESTIMATE: heights, roof shapes, every door and window (they follow the company's combination depots with rooms upstairs), room lengths and colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
WAIN = 2.1; GABLE_OUT = 1.8;
blocks = [[0, 31, 0, 24.5, 22.12, 0.6, 1, 2.6, 0], [31, 40, 0, 24.5, 13, 0.55, 5, 3.2, 0]];
wins   = [[6.2, 0, 2.8, 4.4, 14.6, 0], [15.5, 0, 2.8, 4.4, 14.6, 0], [24.8, 0, 2.8, 4.4, 14.6, 0], [6.2, 1, 2.8, 4.4, 14.6, 0], [15.5, 1, 2.8, 4.4, 14.6, 0], [24.8, 1, 2.8, 4.4, 14.6, 0], [5.27, 1, 2.8, 6, 4.1, 0], [5.27, 0, 2.8, 6, 4.1, 0], [24.18, 0, 2.8, 6, 4.1, 0], [7.35, 2, 2.8, 6, 4.1, 0], [7.35, 2, 2.8, 4.4, 14.6, 0], [17.15, 2, 2.8, 6, 4.1, 0], [17.15, 2, 2.8, 4.4, 14.6, 0], [12.25, 3, 4, 2, 8, 1]];
doors  = [[13.95, 1, 3.2, 7.3, 0, 0], [14.57, 0, 3.2, 7.3, 0, 0], [55.8, 1, 6.5, 7.6, 2, 1], [55.8, 0, 6.5, 7.6, 2, 1]];
bays   = [[27, 1, 7.7, 2.4, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[19.22, 12.25, 32.47]], plat = [-6, 83, 12, 0.6], main = 0, rooms = [[0, 19.5, 0], [19.5, 11.5, 1]]);
x_roof(blocks[1], 1, 0, 2.5, [blocks[0]], false, true);
x_eave(blocks[1], 34, 69);
x_floor2(blocks[0], 12.6);
x_lid(blocks, bays);
