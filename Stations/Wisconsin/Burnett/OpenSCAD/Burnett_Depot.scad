// =====================================================================
//  MILWAUKEE ROAD - BURNETT, WIS. DEPOT (at the crossing; standing in 1946)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: F.R. Ritzman Collection, Lake States Railway Historical Association: 23 June 1946, from beyond the crossing.
//  ESTIMATE: every size (by eye, about 46 x 22 ft), the sides that no photograph shows, rooms, colours (black and white photographs; drawn in Milwaukee standard light gray). The photograph shows only one end, from some way off.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#8E8676"; COL_TRIM = "#57503F"; COL_STUC = "#8E8676";
DEPOT_BRACKETS = false; GABLE_OUT = 2.4; WAIN = 2.1;
blocks = [[0, 46, 0, 22, 12.4, 0.66, 1, 2.6, 0], [14.5, 11, 13, 11.5, 10.284, 0.5, 5, 0, 1]];
wins  = [[8, 2, 2.6, 6, 3.6, 0], [14, 2, 2.6, 6, 3.6, 0], [41, 1, 2.8, 6, 3.6, 0], [6, 1, 2.8, 6, 3.6, 0], [8, 0, 2.8, 6, 3.6, 0], [30, 0, 2.8, 6, 3.6, 0], [17.585, 1, 2.7, 4.884, 3.8, 1], [22.415, 1, 2.7, 4.884, 3.8, 1], [23.4, 2, 1.5, 4.884, 3.8, 1], [23.4, 3, 1.5, 4.884, 3.8, 1]];
doors = [[11.5, 1, 3.2, 7.2, 0, 0], [35, 1, 6.5, 7.8, 2, 0], [35, 0, 6.5, 7.8, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[5, 11, 23.5]], plat = [-8, 62, 12, 0.5], main = 0, rooms = [[0, 14, 0], [14, 12, 1], [26, 20, 3]]);
paint("trim") for (x = [14.4, 25.25]) fbox(x, 24.22, 0.5, 0.35, 0.35, 9.784);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 12.6, 6.5, "BURNETT");
