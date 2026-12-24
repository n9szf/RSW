// =====================================================================
//  MILWAUKEE ROAD - STAR LAKE, WIS. DEPOT (end of the Hiawatha's branch line)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: an old photograph "The depot, Star Lake Wis." on the Friends of Star Lake web site, and an HO kit of the depot and shelter sold on the web.
//  ESTIMATE: every size (by eye), town side, rooms, colours (the photograph is black and white; the kit is cream and brown).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#D9CBA6"; COL_STONE = "#6E4A3A"; COL_TRIM = "#5B4033"; COL_STUC = "#D9CBA6"; DEPOT_BRACKETS = false; GABLE_OUT = 3; WAIN = 2.1;
blocks = [[0, 30, 0, 18, 11.6, 0.55, 5, 3.4, 0]];
wins  = [[9, 2, 4.4, 2.8, 6, 0], [12.8, 1, 2.8, 4.6, 4.2, 0], [16.4, 1, 2.8, 4.6, 4.2, 0], [9, 3, 2.8, 4.6, 4.2, 0], [22, 0, 2.8, 4.6, 4.2, 0], [13, 0, 2.8, 4.6, 4.2, 0]];
doors = [[24.5, 1, 3, 7, 0, 0], [5, 1, 5, 7.4, 2, 0], [5, 0, 5, 7.4, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[15, 9, 21]], plat = [-6, 82, 12, 0.6], main = 0, rooms = [[0, 11, 3], [11, 8, 1], [19, 11, 0]]);
g_band(blocks, wins, doors, bays, 3.6, [0]);
x_jroof(blocks[0]);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 11.9, 7.5, "STAR LAKE");
board(3, 11.9, 7.5, "STAR LAKE");
if (DEPOT_ROOF) for (e = [2, 3]) on_face(blocks[0], 9, e) paint("trim") { translate([-ft(9), ft(11.2), 0]) cube([ft(18), ft(0.4), ft(0.2)]); for (u = [-4.6, 4.3]) translate([ft(u), ft(11.4), 0]) cube([ft(0.4), ft(2.4), ft(0.2)]); }
// platform shelter: posts, back wall, benches, gable roof
paint("platform") fbox(30, 2, 0, 39, 16.1, 0.6);
translate([ft(3), 0, 0]) {
paint("trim") { for (x = [35, 49, 63], y = [4, 14]) fbox(x, y, 0, 0.7, 0.7, 9.4); for (y = [4, 14]) fbox(34, y, 9, 31, 0.7, 0.7); for (x = [35, 49, 63]) fbox(x, 4, 9, 0.5, 10.5, 0.6); }
paint("walls") fbox(36, 5, 1, 27, 0.4, 7.4);
paint("doors") for (x = [37.5, 46, 54.5]) { fbox(x, 5.6, 0.6, 7, 1.6, 1.5); fbox(x, 5.5, 0.6, 7, 0.3, 3); }
if (DEPOT_ROOF) paint("roof") g_along(32.6, 66.4, 9.35) g_shell([[7.6, 8.6], [0, 12.6]], 0.5); }
