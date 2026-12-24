// =====================================================================
//  MILWAUKEE ROAD - DOWNSVILLE, WIS. DEPOT (standing in 1959)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 11 July 1957 and two of 19 June 1959.
//  ESTIMATE: every size (by eye, about 36 x 18 ft), the sides that no photograph shows, rooms, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#D3D0C6"; COL_STONE = "#7C776C"; COL_STUC = "#D3D0C6";
DEPOT_BRACKETS = false; GABLE_OUT = 1; WAIN = 2.1; FLOOR = 1.4;
blocks = [[0, 36, 0, 18, 10.6, 0.5, 1, 1.1, 0], [13, 10, 11, 9.3, 10.2, 0.5, 5, 0, 1]];
wins  = [[7, 1, 2.8, 6, 3.6, 0], [5, 2, 2.8, 6, 3.6, 0], [8, 0, 2.8, 6, 3.6, 0], [28, 0, 2.8, 6, 3.6, 0], [15.163, 1, 2.1, 4.8, 3.8, 1], [18, 1, 2.1, 4.8, 3.8, 1], [20.837, 1, 2.1, 4.8, 3.8, 1], [19.3, 2, 1.3, 4.8, 3.8, 1], [19.3, 3, 1.3, 4.8, 3.8, 1]];
doors = [[13, 2, 3.2, 7.2, 0, 0], [31, 1, 5.5, 7, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[13, 9, 18]], plat = [-8, 52, 12, 0.5], main = 0, rooms = [[0, 12.5, 0], [12.5, 11.5, 1], [24, 12, 3]]);
paint("trim") for (x = [12.9, 22.75]) fbox(x, 20.02, 0.5, 0.35, 0.35, 9.7);
if (DEPOT_ROOF) paint("roof") hull() { fbox(12.3, 17, 10.2, 11.4, 4.1, 0.35); fbox(14, 17, 10.6, 8, 1, 1.4); }
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 10.9, 8, "DOWNSVILLE");
board(3, 10.9, 8, "DOWNSVILLE");
// steps and railing at the end door
paint("foundation") for (i = [0 : 2]) fbox(-1.4 * (i + 1) - 1.6, 10.5, 0, 1.4 * (i + 1) + 1.6, 5, 1.3 - i * 0.42);
paint("trim") for (y = [10.6, 15.3]) { for (x = [-3, -5.6]) fbox(x, y, 0, 0.2, 0.2, x < -4 ? 3.2 : 4.4); hull() { fbox(-3, y, 4.2, 0.2, 0.2, 0.25); fbox(-5.6, y, 3, 0.2, 0.2, 0.25); } }
