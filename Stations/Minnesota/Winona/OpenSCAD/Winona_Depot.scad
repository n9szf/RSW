// =====================================================================
//  MILWAUKEE ROAD - WINONA, MINN. PASSENGER STATION (1888; J. T. W. Jennings)
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the first shape is in Notes.
//  ERA: about 1921 (valuation photograph, MPL MilwRoad 7402): dormers and the baggage-room gable there, the two
//   chimneys of the main building already gone, one chimney on the baggage room.
//  KNOWN (National Register 13000327): main building 24 x 73 ft, 13 x 18 ft toilet wing at the east end, 34 ft open
//   breezeway, 24 x 26 ft baggage room at the west end; red pressed brick, cream limestone; waiting rooms 35 ft long.
//  FROM PHOTOGRAPHS: flared and clipped main roof, cross gables, dormers, brackets, bay, doors and windows, steep baggage roof.
//  ESTIMATE: every height and roof slope (from door and window sizes), the exact place of openings, town side, posts, colours of 1921.
//  Data in feet: x along the track, low x = east (right-hand end seen from the track), y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BRICK = "#96402F"; COL_STONE = "#D3C08F"; COL_ROOF = "#4C4A4E"; COL_TRIM = "#3F463F"; COL_BODY = "#6F7D74"; COL_DOOR = "#4A2E1C"; COL_PLAT = "#8A5A4E";
FLOOR = 1.5; C = 49.5;
blocks = [[13, 73, 0, 24, 14.2, 0.45, 5, 5, 2], [0, 13, 3, 18, 9.8, 0.5, 5, 2.5, 2], [120, 26, 0, 24, 12.4, 0.45, 5, 5, 2]];
wins  = concat([for (s = [0, 1], k = [-28, -24, 24, 28]) [C + k, s, 2.7, 7.2, 3.4, 0]], [for (k = [-2.2, 2.2]) [C + k, 0, 2.7, 7.2, 3.4, 0]], [for (y = [5.5, 12, 18.5]) [y, 3, 2.7, 7.2, 3.4, 0]],
               [[7.5, 2, 2.4, 2.4, 6, 1], [16.5, 2, 2.4, 2.4, 6, 1], [6, 1, 1.8, 2.4, 6, 1], [123.6, 1, 2.2, 3.6, 4.4, 2]]);
doors = concat([for (s = [0, 1], k = [-11, 11]) [C + k, s, 4.4, 7.9, 1, 0]], [[130, 1, 6.5, 7.6, 1, 2], [133, 0, 4, 7.6, 1, 2]]);
bays  = [[C, 1, 14, 3, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[133, 10, 30.5]],
      plat = [-14, 176, 14, 0.4], main = 0, rooms = [[0, 30, 4], [30, 13, 1], [43, 30, 0]]);
// limestone
g_quoins(blocks[0], 12.4); g_quoins(blocks[1], 9.2, [0, 2]); g_quoins(blocks[2], 8.6);
g_belt(blocks, 0, 2.3, 0.45, wins, doors, bays); g_belt(blocks, 0, 11, 0.6, [], [], bays);
for (w = wins) if (w[5] != 2) on_face(blocks[w[5]], w[0], w[1]) g_sur(w[2], w[3], w[4], w[5] == 1);
for (d = doors) if (d[5] == 0) on_face(blocks[0], d[0], d[1]) g_sur(d[2], d[3] + 1.3, FLOOR, false);
// main roof: flared eaves, clipped ends
P = [[17, 12.3], [14.5, 13.2], [12, 14.6], [9.5, 17.2], [0, 28.6]];
g_roof(11, 88, 12, P, 21.4, 7);
for (x = [13, 85.4]) g_end(x, 12, 12, P, 14.1, 21.6, 2);
for (x = [11.02, 87.63]) g_barge(x, 12, P, 21.5);
for (s = [2, 3], y = [6.8, 17.2]) if (DEPOT_ROOF) on_face(blocks[0], y, s) { window(2.3, 3.6, 15); g_sur(2.3, 3.6, 15); }
for (s = [0, 1], k = [-33, -19, -15.5, 15.5, 19, 33]) g_brk(blocks[0], s, C + k, C + k, 1, 12.2, 4.2, 2.6);
// cross gables over the bay (track) and in the middle of the town side
module gab(proj) { g_cross(8, 18.6, 28.2, 5, 11.9, 19, 14 + proj); if (DEPOT_ROOF) translate([0, 0.01, 0]) rotate([90, 0, 180]) { g_win(3.8, 3.4, 14.4, 2); g_sur(3.8, 3.4, 14.4, false); window(1.6, 2.4, 22); } }
g_at(C, 26.9, 1) gab(2.9);
g_at(C, -0.4, 0) gab(0.4);
// small many-sided dormers
if (DEPOT_ROOF) for (s = [0, 1], k = [-18, 18]) g_at(C + k, s ? 19.6 : 4.4, s) { paint("walls") translate([0, 0, ft(15)]) rotate(22.5) cylinder(r = ft(2.5), h = ft(6.2), $fn = 8);
    paint("roof") translate([0, 0, ft(21.1)]) rotate(22.5) cylinder(r1 = ft(3.1), r2 = ft(0.15), h = ft(4.6), $fn = 8); translate([0, ft(2.32), 0]) rotate([90, 0, 180]) window(1.3, 1.7, 19); }
// toilet wing roof
module low(x, l, y, w, eave, r) difference() { roof_solid(x, l, y, w, eave, r, 0); translate([0, 0, -ft(0.6)]) roof_solid(x, l, y, w, eave, r, 0); }
if (DEPOT_ROOF) { paint("roof") difference() { low(-2.5, 34, 0.5, 23, 9, 0.5); fbox(13.1, -5, 0, 40, 40, 40); fbox(0.7, 3.7, 0, 13, 16.6, 9.7); }
    paint("trim") difference() { fbox(-2.5, 0.5, 8.6, 15.5, 23, 0.5); fbox(0.2, 3.2, 0, 30, 17.6, 20); } }
g_brk(blocks[1], 2, 5, 19, 4.67, 8.7, 2, 1.6);
// breezeway and baggage room: one low hip roof, with the steep roof of the baggage room rising out of it
BG = [[13, 13.2], [0, 27]];
if (DEPOT_ROOF) { paint("roof") difference() { low(60, 91, -5, 34, 11.3, 0.45); fbox(0, -9, 0, 86, 50, 40); fbox(120.7, 0.7, 0, 24.6, 22.6, 12.3); }
    paint("trim") difference() { fbox(86, -5, 10.9, 65, 34, 0.5); fbox(80, -0.2, 0, 66.2, 24.4, 20); }
    translate([ft(133), ft(12), 0]) rotate([0, 0, 90]) { paint("roof") g_along(-8.5, 8.5, 0) g_shell(BG); paint("walls") for (y = [-7.5, 6.9]) g_along(y, y + 0.6, 0) polygon(g_ft([[-12.5, 13.4], [12.5, 13.4], [0, 26.9]])); }
    for (s = [0, 1]) g_at(133, s ? 19.5 : 4.5, s) { rotate([0, 0, 90]) g_barge(0.68, 0, BG);
        rotate([90, 0, 180]) { window(1.4, 2.6, 19); for (k = [-1.9, 1.9]) translate([ft(k), 0, 0]) window(1.2, 1.7, 19); paint("trim") translate([0, ft(21.6), 0]) cylinder(r = ft(0.9), h = ft(0.3), $fn = 24); } } }
BD = [[130, 1, 7.4], [133, 0, 4.8]];
module gaps() for (d = BD) on_face(blocks[2], d[0], d[1]) translate([-ft(d[2] / 2), 0, -ft(1)]) cube([ft(d[2]), ft(10.4), ft(2)]);
paint("walls") difference() { fbox(119.9, -0.1, 8.7, 26.2, 24.2, 2.3); fbox(120.1, 0.1, 0, 25.8, 23.8, 20); gaps(); }
paint("trim") for (z = [8.55, 10.75]) difference() { fbox(119.8, -0.2, z, 26.4, 24.4, 0.35); fbox(120.1, 0.1, 0, 25.8, 23.8, 20); gaps(); }
for (s = [0, 1]) g_brk(blocks[2], s, 122, 144, 7.33, 11, 4, 2.2);
g_brk(blocks[2], 3, 2, 22, 6.67, 11, 4, 2.2);
for (x = [94, 103, 112], y = [0.6, 23.4]) { paint("stone") fbox(x - 0.7, y - 0.7, 0, 1.4, 1.4, 0.9); paint("trim") { fbox(x - 0.35, y - 0.35, 0.9, 0.7, 0.7, 10.1);
    if (DEPOT_ROOF) for (r = [0, 180]) translate([ft(x), ft(y), ft(8.9)]) rotate([0, 0, r]) scale([1.4, 1, 1]) bracket((y > 12) == (r == 0) ? 3.8 : 2, 2.1); } }
if (DEPOT_ROOF) paint("trim") for (y = [0.25, 23.05]) fbox(86, y, 10.3, 34, 0.7, 0.8);
paint("platform") { fbox(-14, 20.95, 0, 27, 3.1, 0.4); fbox(86, -2, 0, 34, 26.05, 0.4); fbox(146, 0, 0, 16, 24.05, 0.4); }   // brick under the breezeway and round the west end
