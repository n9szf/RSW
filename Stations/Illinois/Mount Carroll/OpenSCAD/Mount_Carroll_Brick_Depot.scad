// =====================================================================
//  MILWAUKEE ROAD - MOUNT CARROLL, ILL. BRICK DEPOT (standing by 1947; building date not found)
//  Rib Side Works, 23 Dec 2026.  Second model for this town (Tom, TDQ-1245); the frame depot of the 1898 plan is Mount_Carroll_Depot.scad.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection: 29 June 1947 and three of 2 May 1965,
//   showing the whole track side and both ends.
//  ESTIMATE: every size (scaled by eye, about 76 x 24 ft, from the freight door), the town side, rooms, colours (the photographs are black and white).
//  Data in feet: x along the track, low x = passenger end = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BRICK = "#8A4636"; COL_BODY = "#E4E1D8"; COL_TRIM = "#DEDACF"; COL_SASH = "#E4E1D8"; COL_STONE = "#C4BFB2"; COL_ROOF = "#77736E"; COL_DOOR = "#5C4A3C"; COL_PLAT = "#A9A59C";
FLOOR = 1.2; L = 76; W = 24; C = 33;
blocks = [[0, L, 0, W, 11.2, 0.5, 5, 1.2, 2], [C - 6.5, 13, 14, 12.6, 11, 0.5, 5, 1.2, 2]];     // the second block is the square bay
wins  = concat([for (s = [0, 1], x = [3.8, 16.8, 22.4]) [x, s, 3, 5.4, 3.4, 0]], [for (s = [0, 1], x = [47.8, 68]) [x, s, 2.8, 2.8, 6, 0]], [for (y = [5, 19]) [y, 2, 3, 5.4, 3.4, 0]],
               [for (k = [-3.4, 0, 3.4]) [C + k, 1, 3, 5.2, 3.6, 1]], [[25.4, 2, 1.7, 5.2, 3.6, 1], [25.4, 3, 1.7, 5.2, 3.6, 1]]);
doors = [[9.9, 1, 3.4, 7, 0, 0], [41.6, 1, 3.2, 7, 0, 0], [57.8, 1, 8, 8, 1, 0], [12, 2, 3.4, 7, 0, 0], [12, 3, 7, 8, 1, 0], [57.8, 0, 8, 8, 1, 0], [9.9, 0, 3.4, 7, 0, 0]];
depot(blocks = blocks, wins = wins, doors = doors, chims = [], plat = [-14, 104, 14, 0.4], main = 0, rooms = [[0, 26, 0], [26, 13.8, 1], [39.8, 36.2, 3]]);
// concrete foot, stone sills
paint("stone") for (B = blocks) difference() { fbox(B[0] - 0.15, B[2] - 0.15, 0.1, B[1] + 0.3, B[3] + 0.3, 1.0); fbox(0.3, 0.3, 0, L - 0.6, W - 0.6, 3); if (B[2] > 1) fbox(C - 6, 0, 0, 12, 26.2, 3);
    for (d = doors) on_face(blocks[0], d[0], d[1]) translate([-ft(d[2] / 2), 0, -ft(1)]) cube([ft(d[2]), ft(3), ft(2)]); }
for (w = wins) on_face(blocks[w[5]], w[0], w[1]) paint("stone") translate([-ft(w[2] / 2 + 0.4), ft(w[4] - 0.65), 0]) cube([ft(w[2] + 0.8), ft(0.35), ft(0.35)]);
// main door: white surround with a flat head
for (s = [0, 1]) on_face(blocks[0], 9.9, s) paint("trim") { for (k = [-1, 1]) translate([ft(k * 2.6 - 0.45), ft(0.4), 0]) cube([ft(0.9), ft(9.9), ft(0.35)]); translate([-ft(3.3), ft(10), 0]) cube([ft(6.6), ft(0.9), ft(0.55)]); }
// roof with white gables, boxed cornice right round, arched vents
P = [[13.2, 10.6], [0, 17.2]];
g_roof(-1, L + 1, 12, P);
for (x = [0, L - 0.6]) g_end(x, 12, 12, P, 11.1);
for (x = [-0.98, L + 0.63]) g_barge(x, 12, P, 99, 0.8);
if (DEPOT_ROOF) { paint("trim") difference() { fbox(-1, -1.2, 10.5, L + 2, W + 2.4, 0.7); fbox(0.4, 0.4, 0, L - 0.8, W - 0.8, 20); fbox(C - 6.1, 20, 0, 12.2, 6.2, 20); }
    for (e = [2, 3]) on_face(blocks[0], 12, e) { paint("doors") translate([-ft(4.2), ft(11.6), 0]) cube([ft(8.4), ft(1.1), ft(0.25)]);
        translate([0, ft(13.3), 0]) intersection() { translate([-ft(3), 0, -1]) cube([ft(6), ft(3), ft(2)]); union() { paint("doors") cylinder(r = ft(1.5), h = ft(0.12), $fn = 32); paint("trim") { difference() { cylinder(r = ft(1.8), h = ft(0.3), $fn = 32); translate([0, 0, -1]) cylinder(r = ft(1.45), h = ft(2), $fn = 32); } for (z = [0 : 0.4 : 1.3]) translate([-ft(sqrt(1.5 * 1.5 - z * z)), ft(z), 0]) cube([ft(2 * sqrt(1.5 * 1.5 - z * z)), ft(0.16), ft(0.24)]); } } } }
    paint("chimney") { fbox(49, 10.8, 15.5, 3, 2.4, 3); fbox(48.8, 10.6, 18.3, 3.4, 2.8, 0.35); }
    // bay: small pediment
    paint("trim") difference() { fbox(C - 7.5, 24, 10.5, 15, 3.8, 0.7); fbox(C - 6.1, 20, 0, 12.2, 6.2, 20); } }
g_at(C, 26.6, 1) g_cross(7.5, 11.1, 14.7, 7, 11, 11, 11, 0, 1.1);
