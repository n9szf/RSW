// =====================================================================
//  MILWAUKEE ROAD - KELDRON, S.D. DEPOT (later at Faith, now on a farm)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Flickr album "South Dakota Milwaukee Depots" (89330988@N04): 26 June 2010.
//  ESTIMATE: every size (by eye, about 60 x 24 ft), the sides that the photograph does not show, rooms, colours (drawn in Milwaukee standard light gray; the building has been repainted since).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STONE = "#7C776C"; COL_STUC = "#BDBDB6";
DEPOT_BRACKETS = false; GABLE_OUT = 5; WAIN = 2.1;
blocks = [[0, 60, 0, 24, 15, 0.5, 1, 5.6, 0], [16, 12, 14, 13, 11.8, 0.5, 5, 0, 1]];
wins  = [[12, 3, 7, 3.2, 7.2, 0], [35, 1, 2, 2.4, 6.4, 0], [31, 1, 2, 2.4, 6.4, 0], [9, 1, 2.8, 6, 3.6, 0], [8, 2, 2.8, 6, 3.6, 0], [16, 2, 2.8, 6, 3.6, 0], [8, 0, 2.8, 6, 3.6, 0], [24, 0, 2.8, 6, 3.6, 0], [18.55, 1, 2.7, 5, 4.6, 1], [22, 1, 2.7, 5, 4.6, 1], [25.45, 1, 2.7, 5, 4.6, 1], [25.65, 2, 1.7, 5, 4.6, 1], [25.65, 3, 1.7, 5, 4.6, 1]];
doors = [[43.5, 1, 4.4, 9, 2, 0], [43.5, 0, 6, 8, 2, 0], [13.5, 1, 3.2, 7.2, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[21, 12, 25]], plat = [-8, 76, 12, 0.5], main = 0, rooms = [[0, 16.5, 0], [16.5, 12.5, 1], [29, 31, 3]]);
paint("trim") for (x = [15.9, 27.75]) fbox(x, 26.72, 0.5, 0.35, 0.35, 11.3);
g_band(blocks, wins, doors, bays, 4, [0, 1]);
module fringe(e, z) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { h = blocks[0][3] / 2; paint("trim") { translate([-ft(h), ft(z), 0]) cube([ft(2 * h), ft(0.3), ft(0.2)]); for (u = [-h + 0.4 : 0.8 : h]) translate([ft(u), ft(z + 0.05), 0]) linear_extrude(ft(0.17)) polygon([[-ft(0.4), 0], [ft(0.4), 0], [0, -ft(0.7)]]); }
    paint("walls") for (u = [-h + 0.5 : 1.1 : h]) translate([ft(u - 0.11), ft(z + 0.3), 0]) cube([ft(0.22), ft(max(0.2, blocks[0][4] - z + blocks[0][5] * (h - abs(u)) - 0.5)), ft(0.13)]); }
for (e = [2, 3]) fringe(e, 12.4);
for (s = [0, 1], x = [2, 29, 38, 50, 58]) if (s == 0 || abs(x - 22) > 6.4) g_brk(blocks[0], s, x, x, 1, 11.6, 4.592, 2.52);
for (e = [2, 3]) x_rake(blocks[0], e);
// upright boards above the saw-tooth trim and on the foot
paint("stone") for (e = [2, 3], y = [0.8 : 1.1 : 23.4]) on_face(blocks[0], y, e) translate([-ft(0.08), ft(0.9), 0]) cube([ft(0.16), ft(2.6), ft(0.14)]);
