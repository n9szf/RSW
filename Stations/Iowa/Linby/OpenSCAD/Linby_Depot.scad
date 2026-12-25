// =====================================================================
//  MILWAUKEE ROAD - LINBY, IOWA UNION DEPOT (Milwaukee Road and Minneapolis & St. Louis)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: University of Iowa, John P. Vander Maas Railroadiana Collection (Iowa Heritage), photographs 13366 and 13372.
//  ESTIMATE: every size (by eye), the sides that no photograph shows, rooms, which wing is the longer one, colours (black and white photographs; drawn in Milwaukee standard light gray).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#D3D0C6"; COL_STONE = "#7C776C"; DEPOT_BRACKETS = false; GABLE_OUT = 0; WAIN = 2.1;
// block 0 the long wing, block 1 the taller office part that stands out toward the track, block 2 the second wing
blocks = [[0, 40, 0, 20, 12, 0.45, 5, 3.6, 0], [39.5, 18, -1.5, 24.5, 15.8, 0.45, 5, 3.6, 0], [57, 26, 0, 20, 12, 0.45, 5, 3.6, 0]];
wins  = [[4.4, 0, 2.8, 6, 3.8, 0], [30, 0, 2.8, 6, 3.8, 0], [34, 1, 2.8, 6, 3.8, 0], [42.8, 1, 3.2, 6, 3.6, 1], [46.7, 1, 3.2, 6, 3.6, 1], [50.4, 1, 3.2, 6, 3.6, 1], [54.2, 1, 3.2, 6, 3.6, 1], [45, 0, 3.2, 6, 3.6, 1], [52, 0, 3.2, 6, 3.6, 1], [64, 1, 2.8, 6, 3.8, 2], [76, 1, 2.8, 6, 3.8, 2], [10, 3, 2.8, 6, 3.8, 2], [70, 0, 2.8, 6, 3.8, 2]];
doors = [[27.5, 1, 3.2, 7.3, 0, 0], [10, 1, 6.5, 8, 2, 0], [10, 0, 6.5, 8, 2, 0], [70, 1, 3.2, 7.3, 0, 2]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[37, 10, 23]], plat = [-8, 104, 14, 0.5], main = 0, rooms = [[0, 23, 3], [23, 17, 0]]);
g_band(blocks, wins, doors, bays, 3.3, [0, 1, 2]);
x_roof(blocks[0], 0, 3.6, 12, [blocks[1]]);
x_roof(blocks[1], 0, 3.6, 3.6, [blocks[0], blocks[2]]);
x_roof(blocks[2], 0, 12, 3.6, [blocks[1]]);
for (s = [0, 1], x = [2, 18, 31]) g_brk(blocks[0], s, x, x, 1, 9.8, 3, 1.8);
// upper panels and name board on the office part
paint("trim") for (z = [10.4, 12.3]) difference() { fbox(39.4, -1.6, z, 18.2, 24.7, 0.3); fbox(39.7, -1.3, 0, 17.6, 24.1, 30); }
on_face(blocks[1], 48.5, 1) { paint("trim") translate([-ft(3), ft(10.8), 0]) cube([ft(6), ft(1.4), ft(0.4)]); paint("walls") translate([0, ft(11.1), ft(0.39)]) linear_extrude(ft(0.1)) resize([ft(5), ft(0.8)]) text("LINBY", size = 10, halign = "center"); }
