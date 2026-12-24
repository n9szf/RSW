// =====================================================================
//  MILWAUKEE ROAD - GOTHAM, WIS. DEPOT (undated photographs)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: two, undated: both ends and the track side.
//  ESTIMATE: every size (by eye, about 38 x 18 ft), the sides that no photograph shows, rooms, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#D3D0C6"; COL_STONE = "#7C776C"; COL_STUC = "#D3D0C6";
DEPOT_BRACKETS = false; GABLE_OUT = 3.6; WAIN = 2.1;
blocks = [[0, 38, 0, 18, 13, 0.72, 1, 4.2, 0], [14.25, 9.5, 11, 9.8, 9.576, 0.5, 5, 0, 1]];
wins  = [[6, 1, 2.8, 6, 3.6, 0], [8, 2, 2.8, 6, 3.6, 0], [9, 3, 2.6, 2.8, 6, 0], [6, 0, 2.8, 6, 3.6, 0], [18, 0, 2.8, 6, 3.6, 0], [16.93, 1, 2.7, 4.176, 3.8, 1], [21.07, 1, 2.7, 4.176, 3.8, 1], [19.55, 2, 1.7, 4.176, 3.8, 1], [19.55, 3, 1.7, 4.176, 3.8, 1]];
doors = [[11.5, 1, 3.2, 7.2, 0, 0], [29.5, 1, 6, 7.6, 2, 0], [29.5, 0, 6, 7.6, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[19, 9, 25]], plat = [-8, 54, 12, 0.5], main = 0, rooms = [[0, 14, 0], [14, 9, 1], [23, 15, 3]]);
paint("trim") for (x = [14.15, 23.5]) fbox(x, 20.52, 0.5, 0.35, 0.35, 9.076);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 14, 6.5, "GOTHAM");
board(3, 14, 6.5, "GOTHAM");
for (s = [0, 1], x = [2, 9, 25, 34]) if (s == 0 || abs(x - 19) > 5.15) g_brk(blocks[0], s, x, x, 1, 9.376, 3.444, 1.89);
for (e = [2, 3]) x_rake(blocks[0], e);
