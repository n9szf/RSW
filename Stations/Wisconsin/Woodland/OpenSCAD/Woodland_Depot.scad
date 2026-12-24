// =====================================================================
//  MILWAUKEE ROAD - WOODLAND, WIS. DEPOT (standing in 1948)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 4 Sept 1948.
//  ESTIMATE: every size (by eye, about 62 x 24 ft), the sides that no photograph shows, rooms, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#DAD8D0"; COL_TRIM = "#6E6A60"; COL_STUC = "#DAD8D0";
DEPOT_BRACKETS = false; GABLE_OUT = 1.9; WAIN = 2.1; FLOOR = 1;
blocks = [[0, 62, 0, 24, 12.2, 0.56, 1, 2.4, 0], [30.5, 13, 14, 12.2, 10.456, 0.5, 5, 0, 1]];
wins  = [[57, 1, 2.8, 6, 3.6, 0], [7, 3, 2.8, 6, 3.6, 0], [17, 3, 2.8, 6, 3.6, 0], [13, 1, 2.8, 6, 3.6, 0], [52, 0, 2.8, 6, 3.6, 0], [34, 0, 2.8, 6, 3.6, 0], [12, 0, 2.8, 6, 3.6, 0], [33.243, 1, 2.7, 5.056, 3.8, 1], [37, 1, 2.7, 5.056, 3.8, 1], [40.757, 1, 2.7, 5.056, 3.8, 1], [25.25, 2, 1.2, 5.056, 3.8, 1], [25.25, 3, 1.2, 5.056, 3.8, 1]];
doors = [[50, 1, 3.2, 7.2, 0, 0], [24.5, 1, 3.4, 7.2, 0, 0], [7, 1, 3.2, 7.2, 0, 0], [24, 0, 6.5, 7.8, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[37, 12, 22.5]], plat = [-8, 78, 12, 0.5], main = 0, rooms = [[0, 28, 3], [28, 17, 1], [45, 17, 0]]);
paint("trim") for (x = [30.4, 43.25]) fbox(x, 25.92, 0.5, 0.35, 0.35, 9.956);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(3, 11.9, 8, "WOODLAND");
paint("foundation") { fbox(47.8, 24, 0, 4.4, 2, 0.8); fbox(48.2, 25.9, 0, 3.6, 1.2, 0.5); }
