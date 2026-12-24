// =====================================================================
//  MILWAUKEE ROAD - WAUKON, IOWA DEPOT (end of the branch; standing in 1954)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: two of 25 July 1954: track side and street side.
//  ESTIMATE: every size (by eye, main part about 48 x 30 ft, freight wing about 38 x 22 ft), exact openings, rooms, materials and colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BRICK = "#A88C6C"; COL_STONE = "#CFC5AE"; COL_TRIM = "#5B5140"; COL_STUC = "#BDBDB6";
DEPOT_BRACKETS = false; GABLE_OUT = 0; WAIN = 2.1;
blocks = [[0, 48, 0, 30, 12.2, 0.42, 0, 2.8, 2], [19.5, 11, 17, 15.4, 10.624, 0.5, 5, 0, 2], [-38, 38.6, 4, 22, 10.4, 0.25, 5, 2, 2]];
wins  = [[3.6, 1, 2.8, 6, 3.6, 0], [8.6, 1, 2.8, 6, 3.6, 0], [41, 1, 2.8, 6, 3.6, 0], [46, 1, 2.8, 6, 3.6, 0], [4, 0, 2.8, 6, 3.6, 0], [9, 0, 2.8, 6, 3.6, 0], [38, 0, 2.8, 6, 3.6, 0], [44, 0, 2.8, 6, 3.6, 0], [8, 3, 2.8, 6, 3.6, 0], [15, 3, 2.8, 6, 3.6, 0], [22, 3, 2.8, 6, 3.6, 0], [21.857, 1, 2.433, 5.224, 3.8, 1], [25, 1, 2.433, 5.224, 3.8, 1], [28.143, 1, 2.433, 5.224, 3.8, 1], [31.35, 2, 1.4, 5.224, 3.8, 1], [31.35, 3, 1.4, 5.224, 3.8, 1]];
doors = [[17, 1, 3.2, 7.2, 0, 0], [33.5, 1, 3.2, 7.2, 0, 0], [17, 0, 3.2, 7.2, 0, 0], [33.5, 0, 3.2, 7.2, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[24, 15, 21.5]], plat = [-8, 64, 12, 0.5], main = 0, rooms = [[0, 17, 4], [17, 14, 1], [31, 17, 0]]);
// freight wing: low roof
if (DEPOT_ROOF) { paint("roof") difference() { roof_solid(-40, 80, 2, 26, 9.9, 0.22, 0); translate([0, 0, -ft(0.6)]) roof_solid(-40, 80, 2, 26, 9.9, 0.22, 0); fbox(0.1, -5, 0, 60, 50, 40); fbox(-37.3, 4.7, 0, 37.5, 20.6, 10.5); } paint("trim") difference() { fbox(-40, 2, 9.5, 40, 26, 0.5); fbox(-37.9, 4.1, 0, 60, 21.8, 30); } }
for (s = [0, 1]) { fd = [-14, s, 7, 7.4, 2]; on_face([-38, 38, 4, 22], fd[0], s) door(7, 7.4, 2); on_face([-38, 38, 4, 22], -30, s) window(2.6, 4, 4.6); on_face([-38, 38, 4, 22], -23, s) window(2.6, 4, 4.6); }
paint("platform") { fbox(-20, 25.9, 0, 20, 10, 3); }     // freight dock on the track side
// rough stone on the bay, and a second bay like it on the street side
paint("stone") { for (x = [19.35, 29.2]) fbox(x, 30.2, 0.3, 1.45, 2.36, 9.9); fbox(19.35, 32.25, 0.3, 11.3, 0.3, 3.1); fbox(19.35, 32.25, 9.4, 11.3, 0.3, 0.9);
    difference() { fbox(19.4, -2.4, 0.3, 11.2, 2.5, 10); } fbox(-38.2, 3.8, 0.2, 38, 22.4, 0.7); }
translate([ft(25), -ft(2.4) - 0.01, 0]) rotate([90, 0, 0]) for (k = [-3.1, 0, 3.1]) translate([ft(k), 0, 0]) window(2.3, 5.4, 3.8);
if (DEPOT_ROOF) for (y = [33.1, -3.2]) { paint("trim") fbox(20.5, y, 10.3, 9, 0.25, 1.4); }
paint("trim") for (z = [2.9]) difference() { fbox(-0.12, -0.12, z, 48.24, 30.24, 0.35); fbox(0.1, 0.1, 0, 47.8, 29.8, 9); for (d = doors) on_face(blocks[0], d[0], d[1]) translate([-ft(d[2] / 2), 0, -ft(1)]) cube([ft(d[2]), ft(9), ft(2)]); fbox(19.4, -3, 0, 11.2, 40, 9); fbox(-1, 4, 0, 1.2, 22, 9); }
