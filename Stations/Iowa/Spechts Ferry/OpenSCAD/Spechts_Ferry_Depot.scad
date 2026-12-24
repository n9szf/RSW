// =====================================================================
//  MILWAUKEE ROAD - SPECHTS FERRY, IOWA DEPOT (stone building on the river; standing in 1955)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: three of 7 Oct 1955.
//  ESTIMATE: every size (by eye), exact openings, rooms, colours (black and white photographs). The side with the stair is drawn as the track side; there was a track on the river side too.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STONE = "#A3967F"; COL_TRIM = "#D8D4C8"; COL_DOOR = "#5A4636"; DEPOT_BRACKETS = false; GABLE_OUT = 1.2; WAIN = 2.1;
blocks = [[0, 60, 0, 24, 19.6, 0.5, 1, 1.4, 3]];
wins  = concat([for (x = [5, 14, 23, 32, 55]) [x, 1, 2.8, 5, 12.4, 0]], [for (x = [5, 14, 23, 55]) [x, 1, 2.8, 4.6, 3.6, 0]], [for (x = [5, 14, 24, 34, 44, 54]) [x, 0, 2.8, 5, 12.4, 0]], [for (x = [5, 14, 24, 54]) [x, 0, 2.8, 4.6, 3.6, 0]], [[12, 2, 3, 5, 12.4, 0]]);
doors = [[36, 1, 3.6, 7, 0, 0], [35, 0, 3.6, 7, 0, 0], [44, 0, 3.6, 7, 0, 0], [12, 3, 3.6, 7, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[56.5, 12, 29.5], [22, 12, 28.5]], plat = [-6, 72, 8, 0.4], main = 0, rooms = [[0, 27, 3], [27, 13, 1], [40, 20, 0]]);
x_floor2(blocks[0], 11);
SW = concat(wins, [[46, 1, 3.4, 8.6, 11, 0]], [for (d = doors) [d[0], d[1], d[2], d[3] + 1.8, FLOOR, 0]]);
// rough stone: courses of slightly raised blocks, left out round the openings
module rough(s, len, z1, gable = false) on_face(blocks[0], 0, s) { m = s == 1 || s == 2 ? -1 : 1;
    for (h = [0.1, 0.17]) paint("stone") linear_extrude(ft(h)) for (r = [0 : floor((z1 - 0.6) / 1.15) - 1]) let (z = 0.6 + r * 1.15, q = rands(0, 1, 80, r * 7 + s * 131))
        for (i = [0 : floor(len / 2.1)]) let (a = i * 2.1 + (r % 2) * 1 - 0.6 * q[i], b = a + 1.6 + 0.5 * q[i + 30], lo = max(a, 0.1), hi = min(b, len - 0.1), zt = z + 0.85 + 0.2 * q[i + 45])
            if (hi - lo > 0.5 && (h < 0.12 ? q[i + 20] < 0.5 : q[i + 20] >= 0.5) && len([for (o = SW) if (o[1] == s && abs((lo + hi) / 2 - o[0]) < (hi - lo) / 2 + o[2] / 2 + 0.5 && zt > o[4] - 0.5 && z < o[4] + o[3] + 0.6) 1]) == 0 && (!gable || zt < 19.6 + 0.5 * min(lo, len - hi) - 0.3 && (zt < 19.8 || abs((lo + hi) / 2 - 12) > 3.2)))
                translate([ft(m > 0 ? lo : -hi), ft(z)]) square([ft(hi - lo), ft(zt - z)]); }
rough(0, 60, 19); rough(1, 60, 19); for (e = [2, 3]) rough(e, 24, DEPOT_ROOF ? 25 : 19, DEPOT_ROOF);
// attic windows, cornice, name boards
if (DEPOT_ROOF) { for (e = [2, 3]) on_face(blocks[0], 12, e) translate([0, ft(20.4), 0]) { paint("glass") linear_extrude(ft(0.2)) intersection() { circle(r = ft(1.5), $fn = 32); translate([-ft(2), 0]) square([ft(4), ft(2)]); }
        paint("trim") linear_extrude(ft(0.3)) difference() { intersection() { circle(r = ft(1.85), $fn = 32); translate([-ft(2), -ft(0.35)]) square([ft(4), ft(3)]); } intersection() { circle(r = ft(1.5), $fn = 32); translate([-ft(2), 0]) square([ft(4), ft(2)]); } } }
    paint("trim") for (e = [-1.25, 60.85]) translate([ft(e), 0, 0]) rotate([90, 0, 90]) linear_extrude(ft(0.4)) polygon(g_ft([[-1.4, 18.9], [12, 25.6], [25.4, 18.9], [25.4, 17.8], [12, 24.5], [-1.4, 17.8]])); }
for (e = [2, 3]) on_face(blocks[0], 12, e) { paint("trim") translate([-ft(4.6), ft(9.6), 0]) cube([ft(9.2), ft(1.3), ft(0.35)]); paint("doors") translate([0, ft(9.9), ft(0.34)]) linear_extrude(ft(0.1)) resize([ft(8.2), ft(0.75)]) text("SPECHTS FERRY", size = 10, halign = "center"); }
// outside stair to the upper door on the track side
on_face(blocks[0], 46, 1) translate([0, ft(11 - FLOOR), 0]) door(3.4, 6.8, 0);
paint("doors") { fbox(43.5, 24.1, 10.6, 5.5, 4, 0.35); for (i = [0 : 13]) fbox(48.8 + i * 0.62, 24.3, 10 - i * 0.72, 0.75, 3.6, 0.18); for (y = [24.2, 27.8]) { hull() { fbox(48.8, y, 9.6, 0.3, 0.25, 0.9); fbox(57.4, y, 0.4, 0.3, 0.25, 0.4); } hull() { fbox(48.8, y, 13.6, 0.2, 0.2, 0.2); fbox(57.4, y, 3.4, 0.2, 0.2, 0.2); } fbox(57.4, y, 0.4, 0.25, 0.25, 3.2); }
    for (x = [43.6, 48.7], y = [27.8]) fbox(x, y, 0, 0.35, 0.35, 13.8); fbox(43.6, 27.85, 13.5, 5.4, 0.2, 0.25); fbox(43.6, 24.2, 13.5, 0.2, 3.8, 0.25); }
// timber props against the right-hand end
paint("doors") { for (y = [6.5, 12, 17.5]) hull() { fbox(-0.9, y, 9, 0.8, 0.9, 0.9); fbox(-12, y, 0, 0.9, 0.9, 0.4); } fbox(-1.1, 5, 8.2, 1, 14.8, 1); for (y = [6.5, 17.5]) fbox(-1, y, 0, 0.8, 0.9, 11.4); }
