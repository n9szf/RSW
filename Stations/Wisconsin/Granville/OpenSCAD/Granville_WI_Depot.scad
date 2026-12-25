// =====================================================================
//  MILWAUKEE ROAD - GRANVILLE, WIS. DEPOT (standing in 1947)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 2 Nov 1947.
//  ESTIMATE: every size (by eye, about 46 x 22 ft), the sides that no photograph shows, rooms, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
COL_BODY = "#8E8676"; COL_TRIM = "#57503F"; COL_STUC = "#8E8676";
DEPOT_BRACKETS = false; GABLE_OUT = 2.4; WAIN = 2.1;
blocks = [[0, 46, 0, 22, 12.4, 0.62, 1, 2.6, 0], [21, 10, 13, 11.4, 10.388, 0.5, 5, 0, 1]];
wins  = [[38, 1, 2.8, 6, 3.6, 0], [38, 0, 2.8, 6, 3.6, 0], [20, 0, 2.8, 6, 3.6, 0], [23.815, 1, 2.7, 4.988, 3.8, 1], [28.185, 1, 2.7, 4.988, 3.8, 1], [23.35, 2, 1.4, 4.988, 3.8, 1], [23.35, 3, 1.4, 4.988, 3.8, 1]];
doors = [[11, 2, 8, 8.4, 2, 0], [12, 1, 6.5, 7.8, 2, 0], [33, 1, 3.2, 7.2, 0, 0], [12, 0, 6.5, 7.8, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[27, 11, 23]], plat = [-8, 62, 12, 0.5], main = 0, rooms = [[0, 20.75, 3], [20.75, 10.25, 1], [31, 15, 0]]);
paint("trim") for (x = [20.9, 30.75]) fbox(x, 24.12, 0.5, 0.35, 0.35, 9.888);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 12.6, 8, "GRANVILLE");
x_batten(blocks, wins, doors, bays, 0.8, [0]);
