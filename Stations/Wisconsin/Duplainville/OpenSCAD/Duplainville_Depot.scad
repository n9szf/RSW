// =====================================================================
//  MILWAUKEE ROAD - DUPLAINVILLE, WIS. INTERLOCKING TOWER (crossing of the Soo Line; standing in 1952)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: F.R. Ritzman Collection, Lake States Railway Historical Association: three of 2 April 1952.
//  ESTIMATE: every size (by eye), the two far sides, the inside, exact colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BRICK = "#B09478"; COL_TRIM = "#5B5445"; DEPOT_BRACKETS = false; WAIN = 2.1;
blocks = [[0, 20, 0, 15, 20.5, 0.42, 0, 3.4, 2]];
wins  = [for (o = [[4.5, 1], [10, 1], [15.5, 1], [4.5, 0], [15.5, 0], [4, 2], [11, 2], [11, 3]]) [o[0], o[1], 3, 4.6, 13.4, 0], [6, 1, 2.8, 5, 4, 0], [14, 1, 2.8, 5, 4, 0], [7.5, 3, 2.8, 5, 4, 0], [10, 0, 2.8, 5, 4, 0]];
doors = [[7.5, 2, 3, 7, 0, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = [], chims = [[12, 6, 27]], plat = [-3, 26, 4, 0.3], main = 0, rooms = [[0, 20, 6]]);
x_floor2(blocks[0], 11.4);
for (o = [[10, 1], [7.5, 2]]) on_face(blocks[0], o[0], o[1]) { paint("trim") translate([-ft(5.5), ft(10.6), 0]) cube([ft(11), ft(1.5), ft(0.3)]); paint("walls") translate([0, ft(10.95), ft(0.29)]) linear_extrude(ft(0.1)) resize([ft(9.8), ft(0.85)]) text("DUPLAINVILLE", size = 10, halign = "center"); }
// outside stair at the left-hand end
on_face(blocks[0], 3.4, 3) translate([0, ft(11.4 - FLOOR), 0]) door(3, 6.8, 0);
paint("doors") { fbox(20.1, 0.6, 11, 3.6, 5.6, 0.35); for (i = [0 : 14]) fbox(20.3, 6 + i * 0.62, 10.4 - i * 0.7, 3.2, 0.75, 0.18); for (x = [20.1, 23.5]) { hull() { fbox(x, 6, 10, 0.25, 0.3, 0.9); fbox(x, 15, 0.3, 0.25, 0.3, 0.4); } fbox(x, 0.7, 0, 0.3, 0.3, 14); } fbox(23.5, 0.7, 13.8, 0.25, 5.5, 0.25); hull() { fbox(23.5, 6, 13.8, 0.2, 0.2, 0.25); fbox(23.5, 15, 3.6, 0.2, 0.2, 0.25); } fbox(23.5, 15, 0, 0.25, 0.25, 3.8); }
