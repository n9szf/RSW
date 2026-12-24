// =====================================================================
//  MILWAUKEE ROAD - CRESTON, S.D. DEPOT (later at Draper, now at the Pioneer Auto Museum, Murdo)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Flickr album "South Dakota Milwaukee Depots" (89330988@N04): 24 June 2010.
//  ESTIMATE: every size (by eye, about 60 x 24 ft), the freight end, the sides that the photograph does not show, rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#D4623A"; COL_TRIM = "#46362B"; COL_STONE = "#46362B"; COL_STUC = "#D4623A";
DEPOT_BRACKETS = false; GABLE_OUT = 4.6; WAIN = 2.1;
blocks = [[0, 60, 0, 24, 15, 0.5, 1, 5.4, 0], [35.5, 12, 14, 13, 11.9, 0.5, 5, 0, 1]];
wins  = [[55, 1, 2.8, 6.4, 4.4, 0], [6, 3, 2.8, 6.4, 4.4, 0], [17, 3, 2.8, 6.4, 4.4, 0], [33, 1, 2.8, 6.4, 4.4, 0], [52, 0, 2.8, 6.4, 4.4, 0], [38, 0, 2.8, 6.4, 4.4, 0], [38.855, 1, 2.7, 5, 4.6, 1], [44.145, 1, 2.7, 5, 4.6, 1], [25.65, 2, 1.7, 5, 4.6, 1], [25.65, 3, 1.7, 5, 4.6, 1]];
doors = [[50.3, 1, 3.2, 7.2, 0, 0], [20, 1, 6.5, 7.8, 2, 0], [20, 0, 6.5, 7.8, 2, 0], [27, 1, 3.2, 7.2, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[41, 12, 25]], plat = [-8, 76, 12, 0.5], main = 0, rooms = [[0, 31, 3], [31, 14, 1], [45, 15, 0]]);
paint("trim") for (x = [35.4, 47.25]) fbox(x, 26.72, 0.5, 0.35, 0.35, 11.4);
g_band(blocks, wins, doors, bays, 3.9, [0, 1]);
module fringe(e, z) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { h = blocks[0][3] / 2; paint("trim") { translate([-ft(h), ft(z), 0]) cube([ft(2 * h), ft(0.3), ft(0.2)]); for (u = [-h + 0.4 : 0.8 : h]) translate([ft(u), ft(z + 0.05), 0]) linear_extrude(ft(0.17)) polygon([[-ft(0.4), 0], [ft(0.4), 0], [0, -ft(0.7)]]); }
    paint("walls") for (u = [-h + 0.5 : 1.1 : h]) translate([ft(u - 0.11), ft(z + 0.3), 0]) cube([ft(0.22), ft(max(0.2, blocks[0][4] - z + blocks[0][5] * (h - abs(u)) - 0.5)), ft(0.13)]); }
for (e = [2, 3]) fringe(e, 12.6);
for (s = [0, 1], x = [2, 12, 30, 48.5, 58]) if (s == 0 || abs(x - 41.5) > 6.4) g_brk(blocks[0], s, x, x, 1, 11.7, 4.428, 2.43);
for (e = [2, 3]) x_rake(blocks[0], e);
