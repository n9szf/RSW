// =====================================================================
//  MILWAUKEE ROAD - DUNBAR, IOWA DEPOT
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: University of Iowa, John P. Vander Maas Railroadiana Collection (Iowa Heritage), photograph 14003 (the depot) and 14004 (the sign later).
//  ESTIMATE: every size (by eye), the left-hand end, town side, exact openings, rooms, colours (black and white photographs; drawn in Milwaukee standard light gray).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
DEPOT_BRACKETS = false; GABLE_OUT = 2.6; WAIN = 2.1;
blocks = [[23.5, 28, 0, 22, 19, 0.5, 5, 2.2, 0], [0, 24, -1, 24, 11.8, 0.5, 5, 2.6, 0]];
wins  = [[29, 1, 2.8, 5, 12.4, 0], [38, 1, 2.8, 5, 12.4, 0], [47, 1, 2.8, 5, 12.4, 0], [47, 1, 2.8, 5.8, 3.6, 0], [33, 1, 2.8, 5.8, 3.6, 0], [38, 1, 2.8, 5.8, 3.6, 0], [6, 3, 2.8, 5, 12.4, 0], [16, 3, 2.8, 5, 12.4, 0], [6, 3, 2.8, 5.8, 3.6, 0], [16, 3, 2.8, 5.8, 3.6, 0], [30, 0, 2.8, 5, 12.4, 0], [45, 0, 2.8, 5, 12.4, 0], [30, 0, 2.8, 5.8, 3.6, 0], [45, 0, 2.8, 5.8, 3.6, 0]];
doors = [[42.5, 1, 3.2, 7.2, 0, 0], [37, 0, 3.2, 7.2, 0, 0], [11, 1, 6.5, 8, 2, 1], [11, 0, 6.5, 8, 2, 1]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[37, 11, 28.5]], plat = [-6, 64, 10, 0.5], main = 0, rooms = [[0, 13, 1], [13, 15, 0]]);
x_floor2(blocks[0], 11);
x_roof(blocks[0], 1, 2, 2.2, [blocks[1]]);
x_roof(blocks[1], 1, 2.6, 0, [blocks[0]], true, false);
on_face(blocks[1], 11, 2) { paint("trim") translate([-ft(3.4), ft(9.4), 0]) cube([ft(6.8), ft(1.3), ft(0.25)]); paint("walls") translate([0, ft(9.7), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(5.8), ft(0.75)]) text("DUNBAR", size = 10, halign = "center"); }
