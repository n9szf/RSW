// =====================================================================
//  MILWAUKEE ROAD - SOLON MILLS DEPOT (company standard plan, September 1900)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: the company's standard plan of September 1900 (album sheet 29), whose list names Solon Mills;
//   Photographs of 1974 and 1978 show only a small shelter with the name on it, so the depot had gone by then.
//  ESTIMATE: colours, the name boards, and anything this town did differently from the standard plan.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#D3D0C6"; COL_STONE = "#7C776C"; COL_STUC = "#D3D0C6"; GABLE_OUT = 6.25;   // the roof runs this far past the end walls (drawing)
blocks = [[0, 48, 0, 20, 16.95, 0.5, 1, 6.3, 0], [19.6, 9, 12, 10.6, 12.6, 0.5, 5, 0, 1]];     // the second block is the square bay (photographs)
wins  = [[43.2, 1, 2.6, 6.3, 4.9, 0], [39.6, 0, 2.8, 6.3, 4.9, 0], [25.8, 0, 2.8, 6.3, 4.9, 0], [5.6, 3, 2.8, 6.3, 4.9, 0], [14, 3, 2.8, 6.3, 4.9, 0], [22, 1, 2.5, 6.3, 4.9, 1], [26.2, 1, 2.5, 6.3, 4.9, 1], [21.4, 2, 1.4, 6.3, 4.9, 1], [21.4, 3, 1.4, 6.3, 4.9, 1]];
doors = [[36, 1, 3, 7.4, 0, 0], [10.2, 1, 5.6, 7.8, 2, 0], [10.2, 0, 5.6, 7.8, 2, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = [], chims = [[31.2, 10, 25.45]], plat = [-6, 60, 14, 0.5], main = 0, rooms = [[0, 20, 3], [20, 11.4, 1], [31.4, 16.6, 0]]);
paint("trim") for (x = [19.5, 28.35]) fbox(x, 22.32, 0.5, 0.35, 0.35, 12.1);
g_band(blocks, wins, doors, [], 4.4, [0, 1]);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 15.4, 10.92, "SOLON MILLS");
board(3, 15.4, 10.92, "SOLON MILLS");
module fringe(e, z) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { h = blocks[0][3] / 2; paint("trim") { translate([-ft(h), ft(z), 0]) cube([ft(2 * h), ft(0.3), ft(0.2)]); for (u = [-h + 0.4 : 0.8 : h]) translate([ft(u), ft(z + 0.05), 0]) linear_extrude(ft(0.17)) polygon([[-ft(0.4), 0], [ft(0.4), 0], [0, -ft(0.7)]]); }
    paint("walls") for (u = [-h + 0.5 : 1.1 : h]) translate([ft(u - 0.11), ft(z + 0.3), 0]) cube([ft(0.22), ft(max(0.2, blocks[0][4] - z + blocks[0][5] * (h - abs(u)) - 0.5)), ft(0.13)]); }
for (e = [2, 3]) fringe(e, 14.4);
for (e = [2, 3]) x_rake(blocks[0], e);
