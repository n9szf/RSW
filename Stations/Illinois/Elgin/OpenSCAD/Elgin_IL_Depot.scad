// =====================================================================
//  MILWAUKEE ROAD - ELGIN, ILL. DEPOT (1947)
//  Rib Side Works, 23 Dec 2026.  Drawn from photographs.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection 29 Oct 1949 (freight end); photographs of the building today (Wikimedia Commons, 1 Oct 2023).  It stands, as the Metra station.
//  ESTIMATE: every size (by eye, about 82 x 24 ft), town side, rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
//  Same design as the Mount Carroll brick depot, turned end for end.  Drawn with its freight door in place (now a passenger door).
//  COLOURS: from the photograph of 2023.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BRICK = "#8E4A3A"; COL_BODY = "#E4E1D8"; COL_TRIM = "#E2DFD6"; COL_SASH = "#ECEAE4"; COL_STONE = "#C9C0AC"; COL_ROOF = "#6C6864"; COL_DOOR = "#6B5238"; COL_PLAT = "#8E5F50";
FLOOR = 1.2; L = 82; W = 24; C = 33.5;
blocks = [[0, L, 0, W, 11.2, 0.45, 5, 1.2, 2], [C - 7, 14, 14, 12.6, 11, 0.45, 5, 1.2, 2]];     // the second block is the square bay
wins  = concat([for (s = [0, 1], x = [77, 70, 54.5, 48]) [x, s, 3.4, 5.4, 3.4, 0]], [for (s = [0, 1]) [16.2, s, 2.6, 5, 3.8, 0]], [[19, 3, 3, 5.4, 3.4, 0], [18.5, 2, 2.8, 2.8, 6, 0]],
               [for (k = [-3.4, 0, 3.4]) [C + k, 1, 3, 5.2, 3.6, 1]], [[25.4, 2, 1.7, 5.2, 3.6, 1], [25.4, 3, 1.7, 5.2, 3.6, 1]]);
doors = [[62.3, 1, 6, 7, 1, 0], [21.5, 1, 3.2, 7, 0, 0], [7.5, 1, 7, 7.8, 1, 0], [12, 3, 6, 7, 1, 0], [7, 2, 7, 8, 1, 0], [62.3, 0, 6, 7, 1, 0], [7.5, 0, 7, 7.8, 1, 0]];
depot(blocks = blocks, wins = wins, doors = doors, chims = [], plat = [-14, 112, 14, 0.5], main = 0, rooms = [[0, 23.6, 3], [23.6, 17.5, 1], [41.1, 40.9, 0]]);
paint("stone") for (B = blocks) difference() { fbox(B[0] - 0.15, B[2] - 0.15, 0.1, B[1] + 0.3, B[3] + 0.3, 1.0); fbox(0.3, 0.3, 0, L - 0.6, W - 0.6, 3); if (B[2] > 1) fbox(C - 6.5, 0, 0, 13, 26.2, 3);
    for (d = doors) on_face(blocks[0], d[0], d[1]) translate([-ft(d[2] / 2), 0, -ft(1)]) cube([ft(d[2]), ft(3), ft(2)]); }
for (w = wins) on_face(blocks[w[5]], w[0], w[1]) { paint("stone") translate([-ft(w[2] / 2 + 0.4), ft(w[4] - 0.65), 0]) cube([ft(w[2] + 0.8), ft(0.35), ft(0.35)]); if (w[5] == 0) paint("trim") translate([-ft(w[2] / 2 + 0.4), ft(w[4] + w[3] + 0.3), 0]) cube([ft(w[2] + 0.8), ft(0.8), ft(0.3)]); }
module surround(s, v, hw) on_face(blocks[0], v, s) paint("trim") { for (k = [-1, 1]) translate([ft(k * hw - 0.45), ft(0.4), 0]) cube([ft(0.9), ft(9.9), ft(0.35)]); translate([-ft(hw + 0.7), ft(10), 0]) cube([ft(2 * hw + 1.4), ft(0.9), ft(0.55)]); }
// white doors (the paint "doors" also colours the floor and furniture)
for (d = doors) on_face(blocks[0], d[0], d[1]) { paint("trim") difference() { translate([-ft(d[2] / 2), ft(FLOOR), 0]) cube([ft(d[2]), ft(d[3]), ft(0.3)]); translate([-ft(0.06), ft(FLOOR), ft(0.2)]) cube([ft(d[2] > 4 ? 0.12 : 0.001), ft(d[3]), ft(1)]); }
    if (d[2] < 6.5) paint("glass") for (k = d[2] > 4 ? [-1, 1] : [0]) translate([ft(k * 1.5 - 0.9), ft(FLOOR + 3.4), 0]) cube([ft(1.8), ft(2.8), ft(0.35)]); }
surround(0, 62.3, 3.9); surround(1, 62.3, 3.9); surround(3, 12, 3.9);
P = [[13.2, 10.6], [0, 16.5]];
g_roof(-1, L + 1, 12, P);
for (x = [0, L - 0.6]) g_end(x, 12, 12, P, 11.1);
for (x = [-0.98, L + 0.63]) g_barge(x, 12, P, 99, 0.8);
if (DEPOT_ROOF) { paint("trim") { difference() { fbox(-1, -1.2, 10.5, L + 2, W + 2.4, 0.7); fbox(0.4, 0.4, 0, L - 0.8, W - 0.8, 20); fbox(C - 6.6, 20, 0, 13.2, 6.2, 20); } difference() { fbox(C - 8, 24, 10.5, 16, 3.8, 0.7); fbox(C - 6.6, 20, 0, 13.2, 6.2, 20); } }
    for (e = [2, 3]) on_face(blocks[0], 12, e) { paint("trim") translate([-ft(3.2), ft(11.7), 0]) cube([ft(6.4), ft(1.5), ft(0.2)]); paint("doors") translate([-ft(3), ft(11.9), 0]) cube([ft(6), ft(1.1), ft(0.28)]); }
    paint("chimney") { fbox(44, 10.6, 15, 2.6, 2.6, 4); fbox(43.8, 10.4, 18.8, 3, 3, 0.35); } }
g_at(C, 26.6, 1) g_cross(8, 11.1, 14.6, 7.5, 11, 11, 11, 0, 1.1);
