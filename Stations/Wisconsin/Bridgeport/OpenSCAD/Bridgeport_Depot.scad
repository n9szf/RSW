// =====================================================================
//  MILWAUKEE ROAD - BRIDGEPORT, WIS. DEPOT (under the highway bridge; standing in 1955)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 7 Oct 1955.
//  ESTIMATE: every size (by eye, about 30 x 17 ft), the sides that no photograph shows, rooms, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#DAD8D0"; COL_TRIM = "#6E6A60";
DEPOT_BRACKETS = false; GABLE_OUT = 2.4; WAIN = 2.1; FLOOR = 1.8;
blocks = [[0, 30, 0, 17, 11.4, 0.55, 5, 2.8, 0]];
wins  = [[20, 1, 2.8, 4.6, 5, 0], [9, 1, 2.8, 4.6, 5, 0], [20, 0, 2.8, 4.6, 5, 0]];
doors = [[9, 3, 3.6, 7.2, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[17, 8.5, 20]], plat = [-8, 46, 12, 0.5], main = 0, rooms = [[0, 14, 1], [14, 16, 0]]);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(3, 11.2, 8.5, "BRIDGEPORT");
x_jroof(blocks[0]);
// landing, steps and railing at the left-hand end
paint("foundation") { fbox(29.9, 2, 0, 5, 13, 1.7); fbox(34.8, 6, 0, 1.2, 6, 1.1); fbox(35.9, 6, 0, 1.2, 6, 0.5); }
paint("trim") { for (y = [2, 6, 10.5, 14.8]) fbox(34.6, y, 0, 0.2, 0.2, 4.9); for (z = [3.4, 4.8]) { fbox(34.6, 2, z, 0.2, 4.2, 0.2); fbox(34.6, 10.5, z, 0.2, 4.5, 0.2); fbox(30, 2, z, 4.7, 0.2, 0.2); fbox(30, 14.8, z, 4.7, 0.2, 0.2); } }
