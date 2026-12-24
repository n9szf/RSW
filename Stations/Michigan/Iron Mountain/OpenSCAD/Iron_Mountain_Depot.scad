// =====================================================================
//  MILWAUKEE ROAD - IRON MOUNTAIN, MICH. PASSENGER STATION (about 1910)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: size 25 x 100 ft with a covered platform 25 x 30 ft from michiganrailroads.com;
//   Lake States Railway Historical Association, F.R. Ritzman Collection: 4 Sept 1948.
//  ESTIMATE: wall height, roof slope, doors and windows (one photograph, from the right-hand end), town side, rooms, colours.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BRICK = "#8A4A38"; COL_STONE = "#C6BDA8"; COL_PLAT = "#8A5A4E"; COL_TRIM = "#5B5140"; COL_STUC = "#BDBDB6";
DEPOT_BRACKETS = false; GABLE_OUT = 0; WAIN = 2.1;
blocks = [[0, 100, 0, 25, 14.4, 0.46, 5, 4.4, 2], [40.5, 13, 14.5, 13.5, 11.976, 0.5, 5, 0, 2]];
wins  = [[12.5, 2, 10, 3, 7.2, 0], [17, 1, 2.8, 6, 3.6, 0], [29, 1, 2.8, 6, 3.6, 0], [58, 1, 2.8, 6, 3.6, 0], [64, 1, 2.8, 6, 3.6, 0], [77, 1, 2.8, 6, 3.6, 0], [84, 1, 2.8, 6, 3.6, 0], [20, 0, 2.8, 6, 3.6, 0], [45, 0, 2.8, 6, 3.6, 0], [60, 0, 2.8, 6, 3.6, 0], [76, 0, 2.8, 6, 3.6, 0], [90, 0, 2.8, 6, 3.6, 0], [8, 3, 2.8, 6, 3.6, 0], [17, 3, 2.8, 6, 3.6, 0], [43.243, 1, 2.7, 5.6, 3.8, 1], [47, 1, 2.7, 5.6, 3.8, 1], [50.757, 1, 2.7, 5.6, 3.8, 1], [26.65, 2, 1.7, 5.6, 3.8, 1], [26.65, 3, 1.7, 5.6, 3.8, 1]];
doors = [[8, 1, 7, 8.4, 2, 0], [23, 1, 3.2, 7.2, 0, 0], [35, 1, 3.2, 7.2, 0, 0], [71, 1, 3.2, 7.2, 0, 0], [92, 1, 3.2, 7.2, 0, 0], [8, 0, 7, 8.4, 2, 0], [68, 0, 3.2, 7.2, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[30, 12.5, 24.5], [60, 12.5, 24.5], [78, 12.5, 24.5]], plat = [-12, 154, 16, 0.5], main = 0, rooms = [[0, 27, 2], [27, 12.25, 2], [39.25, 14.75, 1], [54, 46, 0]]);
// one long hip roof over the building and the covered platform at the left-hand end
if (DEPOT_ROOF) { paint("roof") difference() { roof_solid(-4.4, 138.8, -4.4, 33.8, 12.4, 0.46, 0); translate([0, 0, -ft(0.6)]) roof_solid(-4.4, 138.8, -4.4, 33.8, 12.4, 0.46, 0); }
    paint("trim") difference() { fbox(-4.4, -4.4, 12, 138.8, 33.8, 0.5); fbox(0.1, 0.1, 0, 99.8, 24.8, 30); fbox(101, 1, 0, 28, 23, 30); } }
for (x = [107, 117, 127], y = [1.5, 23.5]) { paint("stone") fbox(x - 1, y - 1, 0, 2, 2, 3); paint("brick") fbox(x - 0.8, y - 0.8, 3, 1.6, 1.6, 9.1); }
paint("trim") for (y = [1, 23]) fbox(100, y, 11.4, 28.5, 1, 0.9);
paint("platform") fbox(100, -3, 0, 34, 28.1, 0.5);
paint("stone") difference() { fbox(-0.15, -0.15, 0.3, 100.3, 25.3, 3); fbox(0.1, 0.1, 0, 99.8, 24.8, 6); for (d = doors) on_face(blocks[0], d[0], d[1]) translate([-ft(d[2] / 2 + 0.35), 0, -ft(1)]) cube([ft(d[2] + 0.7), ft(6), ft(2)]); fbox(40.6, 24, 0, 12.8, 4, 6); }
paint("stone") difference() { fbox(40.35, 24, 0.3, 13.3, 4.15, 3); fbox(41, 23, 0, 12, 4.6, 6); }
for (s = [0, 1], x = [3, 13, 26, 38, 56, 67, 80, 88, 97]) g_brk(blocks[0], s, x, x, 1, 12, 3.6, 1.8);
if (DEPOT_ROOF) { paint("trim") fbox(-4.75, 7, 12.2, 0.3, 12, 1.8); paint("walls") translate([-ft(4.76), ft(13), ft(12.7)]) rotate([90, 0, -90]) linear_extrude(ft(0.1)) resize([ft(11), ft(0.9)]) text("IRON MOUNTAIN", size = 10, halign = "center"); }
