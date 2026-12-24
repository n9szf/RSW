// =====================================================================
//  MILWAUKEE ROAD - MIDDLE INLET, WIS. DEPOT (standing in 1948)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 4 Sept 1948.
//  ESTIMATE: every size (by eye, about 24 x 18 ft), the sides that no photograph shows, rooms, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#8E8676"; COL_TRIM = "#57503F"; COL_STUC = "#8E8676";
DEPOT_BRACKETS = false; GABLE_OUT = 0; WAIN = 2.1;
blocks = [[0, 24, 0, 18, 11.4, 0.85, 0, 3.2, 0], [4.75, 9.5, 11, 9.6, 8.28, 0.5, 5, 0, 1]];
wins  = [[4.5, 3, 2.8, 6, 3.6, 0], [12.5, 3, 2.8, 6, 3.6, 0], [12, 0, 2.8, 6, 3.6, 0], [6, 2, 2.8, 6, 3.6, 0], [7.43, 1, 2.7, 2.88, 3.8, 1], [11.57, 1, 2.7, 2.88, 3.8, 1], [19.45, 2, 1.6, 2.88, 3.8, 1], [19.45, 3, 1.6, 2.88, 3.8, 1]];
doors = [[19.6, 1, 3.2, 7.2, 0, 0], [17.5, 0, 3.2, 7.2, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[12.5, 9, 21.5]], plat = [-8, 40, 12, 0.5], main = 0, rooms = [[0, 13.5, 1], [13.5, 10.5, 0]]);
paint("trim") for (x = [4.65, 14]) fbox(x, 20.32, 0.5, 0.35, 0.35, 7.78);
// name board on the edge of the roof
if (DEPOT_ROOF) { paint("trim") fbox(26.1, 3.5, 9.8, 0.3, 11, 1.6); paint("walls") translate([ft(26.41), ft(9), ft(10.2)]) rotate([90, 0, 90]) linear_extrude(ft(0.1)) resize([ft(10), ft(0.85)]) text("MIDDLE INLET", size = 10, halign = "center"); }
