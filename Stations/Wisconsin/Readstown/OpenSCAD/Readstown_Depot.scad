// =====================================================================
//  MILWAUKEE ROAD - READSTOWN, WIS. DEPOT (Kickapoo Valley line; standing in 1938)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 15 Oct 1938.
//  ESTIMATE: every size (by eye, about 46 x 22 ft), the sides that no photograph shows, rooms, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#8E8676"; COL_TRIM = "#57503F"; COL_STUC = "#8E8676";
DEPOT_BRACKETS = false; GABLE_OUT = 3; WAIN = 2.1;
blocks = [[0, 46, 0, 22, 12.8, 0.62, 1, 3.8, 0], [13.5, 11, 13, 12, 10.044, 0.5, 5, 0, 1]];
wins  = [[4.5, 1, 2.8, 6, 3.6, 0], [8, 2, 2.8, 6, 3.6, 0], [6, 0, 2.8, 6, 3.6, 0], [18, 0, 2.8, 6, 3.6, 0], [16.585, 1, 2.7, 4.644, 3.8, 1], [21.415, 1, 2.7, 4.644, 3.8, 1], [23.65, 2, 1.7, 4.644, 3.8, 1], [23.65, 3, 1.7, 4.644, 3.8, 1]];
doors = [[9.5, 1, 3.2, 7.2, 0, 0], [27.5, 1, 3.2, 7.2, 0, 0], [37.5, 1, 6.5, 7.8, 2, 0], [37.5, 0, 6.5, 7.8, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[21, 11, 24]], plat = [-10, 68, 14, 1.4], main = 0, rooms = [[0, 13.5, 0], [13.5, 12.5, 1], [26, 20, 3]]);
paint("trim") for (x = [13.4, 24.25]) fbox(x, 24.72, 0.5, 0.35, 0.35, 9.544);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(3, 12.6, 8, "READSTOWN");
for (e = [2, 3]) x_rake(blocks[0], e);
