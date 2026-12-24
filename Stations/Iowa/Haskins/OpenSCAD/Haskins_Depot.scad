// =====================================================================
//  MILWAUKEE ROAD - HASKINS DEPOT (company standard plan, January 1902)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: the company's standard plan of January 1902 (album sheet 31), whose list names Haskins;
//   University of Iowa, John P. Vander Maas Railroadiana Collection (Iowa Heritage), photograph 14779: the freight end agrees (dark foot, wide low window); 14780: the small shelter that came after.
//  ESTIMATE: colours, the name boards, and anything this town did differently from the standard plan.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#D3D0C6"; COL_STONE = "#7C776C"; GABLE_OUT = 5.2;   // the roof runs this far past the end walls (drawing)
blocks = [[0, 56, 0, 24, 15.5, 0.5, 1, 6, 0]];
wins  = [[50.5, 1, 2.8, 6.4, 4.4, 0], [29.4, 1, 2.8, 6.4, 4.4, 0], [23.8, 1, 2.8, 6.4, 4.4, 0], [47.6, 0, 2.8, 6.4, 4.4, 0], [34, 0, 2.8, 6.4, 4.4, 0], [25.7, 0, 2.8, 6.4, 4.4, 0], [8, 3, 2.8, 6.4, 4.4, 0], [16, 3, 2.8, 6.4, 4.4, 0], [12, 2, 5, 1.7, 9.4, 0]];
doors = [[47.2, 1, 3, 7.3, 0, 0], [20, 0, 3, 7.3, 0, 0], [13.1, 1, 6, 7.6, 2, 0], [13.1, 0, 6, 7.6, 2, 0]];
bays  = [[36.4, 1, 9, 3, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[39.1, 12, 25]], plat = [-6, 68, 12, 0.6], rooms = [[0, 16.5, 3], [16.5, 13, 5], [29.5, 10.5, 1], [40, 16, 0]]);
g_band(blocks, wins, doors, bays, 3.9, [0]);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 15.6, 8.04, "HASKINS");
board(3, 15.6, 8.04, "HASKINS");
module fringe(e, z) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { h = blocks[0][3] / 2; paint("trim") { translate([-ft(h), ft(z), 0]) cube([ft(2 * h), ft(0.3), ft(0.2)]); for (u = [-h + 0.4 : 0.8 : h]) translate([ft(u), ft(z + 0.05), 0]) linear_extrude(ft(0.17)) polygon([[-ft(0.4), 0], [ft(0.4), 0], [0, -ft(0.7)]]); }
    paint("walls") for (u = [-h + 0.5 : 1.1 : h]) translate([ft(u - 0.11), ft(z + 0.3), 0]) cube([ft(0.22), ft(max(0.2, blocks[0][4] - z + blocks[0][5] * (h - abs(u)) - 0.5)), ft(0.13)]); }
for (e = [2, 3]) fringe(e, 13.4);
for (e = [2, 3]) x_rake(blocks[0], e);
