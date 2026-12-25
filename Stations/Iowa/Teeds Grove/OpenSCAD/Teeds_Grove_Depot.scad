// =====================================================================
//  MILWAUKEE ROAD - TEEDS GROVE, IOWA DEPOT
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: University of Iowa, John P. Vander Maas Railroadiana Collection (Iowa Heritage), photograph 12946.
//  ESTIMATE: every size (by eye, about 32 x 18 ft), the sides that no photograph shows, rooms, colours (black and white photographs; drawn in Milwaukee standard light gray).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STONE = "#7C776C";
DEPOT_BRACKETS = false; GABLE_OUT = 2.6; WAIN = 2.1;
blocks = [[0, 32, 0, 18, 11.8, 0.58, 1, 2.8, 0]];
wins  = [[9, 3, 2.8, 6, 3.6, 0], [27, 1, 2.8, 6, 3.6, 0], [20, 1, 2.8, 6, 3.6, 0], [13.6, 0, 2.8, 6, 3.6, 0]];
doors = [[23.5, 1, 3.2, 7.2, 0, 0], [8, 1, 6.5, 7.8, 2, 0], [8, 0, 6.5, 7.8, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[19, 9, 21.5]], plat = [-8, 48, 12, 0.5], main = 0, rooms = [[0, 15, 3], [15, 17, 0]]);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(3, 11.4, 9.5, "TEEDS GROVE");
for (s = [0, 1], x = [2, 14, 30]) if (s == 0 || abs(x - -99) > 0) g_brk(blocks[0], s, x, x, 1, 9.576, 2.296, 1.26);
for (e = [2, 3]) x_rake(blocks[0], e);
