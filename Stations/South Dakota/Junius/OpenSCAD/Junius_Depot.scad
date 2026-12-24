// =====================================================================
//  MILWAUKEE ROAD - JUNIUS, S.D. DEPOT (restored at Prairie Village, Madison)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Flickr album "South Dakota Milwaukee Depots" (89330988@N04): 5 May 2008.
//  ESTIMATE: every size (by eye, about 26 x 13 ft), the right-hand end, town side, rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_TRIM = "#9E3A34";
DEPOT_BRACKETS = false; GABLE_OUT = 2.6; WAIN = 2.1; FLOOR = 1.4;
blocks = [[0, 26, 0, 13, 12, 0.62, 1, 2.6, 0]];
wins  = [[4, 3, 2.8, 6, 3.6, 0], [19, 1, 2.6, 6, 3.6, 0], [9, 1, 2.6, 6, 3.6, 0], [6.5, 2, 2.8, 6, 3.6, 0], [8, 0, 2.8, 6, 3.6, 0]];
doors = [[8.6, 3, 3, 7, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[13, 6.5, 19.5]], plat = [-8, 42, 12, 0.5], main = 0, rooms = [[0, 12, 1], [12, 14, 0]]);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(3, 11.4, 5.4, "JUNIUS");
for (s = [0, 1], x = [2, 24]) if (s == 0 || abs(x - -99) > 0) g_brk(blocks[0], s, x, x, 1, 9.788, 2.132, 1.17);
for (e = [2, 3]) x_rake(blocks[0], e);
paint("doors") for (i = [0 : 1]) fbox(26, 6.4, 0, 1.6 * (2 - i), 4.4, 0.6 + 0.6 * i);     // steps
paint("trim") for (x = [15.6, 22]) fbox(x, 12.95, 0.6, 0.35, 0.25, 9.8);
