// =====================================================================
//  MILWAUKEE ROAD - BELOIT, WIS. PASSENGER DEPOT (about 1899, from the annual report)
//  Rib Side Works, 23 Dec 2026.  Drawn from photographs.
//  EVIDENCE: valuation photographs of 22 May 1921 (MPL MilwRoad 7456 town side, 7459 track side); Lake States Railway Historical Association, F.R. Ritzman Collection 17 Jan 1946 and 26 Oct 1964.
//  ESTIMATE: every size (about 176 ft long over the open ends, from the first model and the photographs), heights, roof slopes, exact openings, rooms, colours (after old coloured postcards).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
//  Rev 3.  Rev 2, with two gables facing the track, is kept as Notes/Beloit_Depot_rev2.scad.
//  The 1921 sheet names the company plans 16-1158, sheets 1 to 8: they would settle the sizes.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BRICK = "#9A4B38"; COL_STONE = "#CDBF9F"; COL_ROOF = "#8C4634"; COL_TRIM = "#4F4A3C"; COL_PLAT = "#8A5A4E"; COL_DOOR = "#54331F";
FLOOR = 1.0; C = 67; WM = 30;
// main building, baggage wing (its outer part an open shelter), and the bay with its corbelled upper stage
blocks = [[50, 72, 0, WM, 13.6, 0.5, 5, 2, 2], [22, 28.7, 2, 26, 11, 0.5, 5, 2, 2]];
wins  = concat([[116, 1, 5, 5.6, 3.6, 0], [109.5, 1, 3, 5.6, 3.6, 0], [102, 1, 3, 5.6, 3.6, 0], [96, 1, 3, 5.6, 3.6, 0], [77.5, 1, 3, 5.6, 3.6, 0], [53.3, 1, 2.8, 5.6, 3.6, 0]], [for (x = [115, 102, 78, 58]) [x, 0, 5, 5.6, 3.6, 0]], [[8, 3, 3, 5.6, 3.6, 0], [22, 3, 3, 5.6, 3.6, 0]],
               [[44.5, 1, 3, 4.6, 4.4, 1], [28, 1, 3, 4.6, 4.4, 1], [40, 0, 3, 4.6, 4.4, 1]]);
doors = [[88, 1, 5, 7.4, 1, 0], [56.8, 1, 3, 7.4, 0, 0], [36, 1, 7, 8, 1, 1], [30, 0, 7, 8, 1, 1], [90, 0, 5, 7.4, 1, 0], [15, 3, 5, 7.4, 1, 0], [15, 2, 7, 8, 1, 1]];
bays  = [[C, 1, 15, 4, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [], plat = [-16, 208, 18, 0.4], main = 0, rooms = [[0, 10, 2], [10, 15, 1], [25, 47, 4]]);
paint("platform") { fbox(122, 0, 0, 62, WM + 0.1, 0.4); fbox(-10, 0, 0, 32, WM + 0.1, 0.4); fbox(22, 27.9, 0, 28, 2.2, 0.4); }
g_belt(blocks, 0, 0.45, 0.5, wins, doors, bays); g_belt(blocks, 0, 3, 0.55, wins, doors, bays);
for (d = [WM]) g_belt([[22, 28, 2, 26]], 0, 3, 0.5, [for (w = wins) if (w[5] == 1) [w[0], w[1], w[2], w[3], w[4], 0]], [for (w = doors) if (w[5] == 1) [w[0], w[1], w[2], w[3], w[4], 0]], []);
for (w = wins) if (w[5] == 0) on_face(blocks[0], w[0], w[1]) { paint("stone") translate([-ft(w[2] / 2 + 0.6), ft(w[4] + w[3] + 0.45), 0]) cube([ft(w[2] + 1.2), ft(0.8), ft(0.2)]); if (w[2] > 4) paint("sash") translate([-ft(0.2), ft(w[4]), 0]) cube([ft(0.4), ft(w[3]), ft(0.28)]); }
// a coped brick gable: hw half width of the wall, zs shoulder, zp peak; face at y = 0 looking to +y
module coped(hw, z0, zs, zp, th = 1.3, fin = true, win = true) if (DEPOT_ROOF) { rotate([0, 0, 90]) { paint("brick") g_along(-th, 0, 0) polygon(g_ft([[-hw, z0], [hw, z0], [hw, zs], [0, zp], [-hw, zs]]));
        paint("stone") { g_along(-th - 0.2, 0.25, 0) polygon(g_ft([[-hw - 0.1, zs], [-hw + 0.6, zs + 0.9], [0, zp + 0.9], [hw - 0.6, zs + 0.9], [hw + 0.1, zs], [0, zp]])); for (k = [-hw - 0.3, hw - 1.2]) g_along(-th - 0.2, 0.3, 0) translate([ft(k), ft(zs - 0.7)]) square([ft(1.5), ft(1.6)]); } }
    if (fin) paint("stone") translate([0, -ft(th / 2), ft(zp + 0.6)]) { cylinder(r1 = ft(0.75), r2 = ft(0.45), h = ft(1.2), $fn = 16); translate([0, 0, ft(1.8)]) sphere(r = ft(0.75), $fn = 20); }
    if (win) translate([0, 0.01, ft(zs + 2.2)]) rotate([90, 0, 180]) { linear_extrude(ft(0.1)) gothic(2.2, 4.6, "glass"); paint("stone") linear_extrude(ft(0.22)) difference() { offset(delta = ft(0.5)) gshape(2.2, 4.6); gshape(2.2, 4.6); } } }
module gshape(w, h) union() { translate([-ft(w / 2), 0]) square([ft(w), ft(h - w * 0.8)]); translate([0, ft(h - w * 0.8)]) intersection() { translate([-ft(w / 2), 0]) circle(r = ft(w), $fn = 48); translate([ft(w / 2), 0]) circle(r = ft(w), $fn = 48); translate([-ft(w), 0]) square([ft(2 * w), ft(w)]); } }
module gothic(w, h, p) paint(p) gshape(w, h);
// main roof: steep, coming down as a canopy on the track side; plain eave on the town side
module asym(t = 0.7) polygon(g_ft([[-16.4, 13.4], [0, 32], [15.6, 14.2], [22.5, 10.6], [22.5, 10.6 + t], [15.6, 14.2 + t], [0, 32 + t], [-16.4, 13.4 + t]]));
if (DEPOT_ROOF) { paint("roof") difference() { g_along(51.2, 120.8, 15) asym(); translate([ft(C), ft(30), 0]) linear_extrude(ft(60)) polygon(g_ft([[-7.6, -1], [-7.6, 0], [-5.3, 4.1], [5.3, 4.1], [7.6, 0], [7.6, -1]])); }
    paint("roof") g_along(50, 122, 15) intersection() { asym(); translate([ft(15.3), 0]) square([ft(10), ft(30)]); }
    paint("trim") { fbox(50, 37.1, 10.3, 72, 0.4, 0.6); fbox(51.2, -1.4, 13, 69.6, 0.4, 0.6); } }
g_at(121.99, 15, 3) coped(15.2, 13.5, 18.2, 33.4);
g_at(50.01, 15, 2) coped(15.2, 13.5, 18.2, 33.4, fin = false, win = false);
if (DEPOT_ROOF) paint("brick") { fbox(49.8, 13, 31, 3, 4, 8.5); fbox(49.5, 12.7, 38.2, 3.6, 4.6, 0.7); fbox(49.5, 12.7, 39.4, 3.6, 4.6, 0.6); }     // chimney on the right-hand gable
// outside chimney of the fireplace, town side
paint("brick") { fbox(93.5, -1.8, 0.4, 7, 1.85, 16); fbox(94.6, -1.8, 16.4, 4.8, 3, 3.4); translate([ft(97), -ft(0.2), ft(19.5)]) cylinder(r = ft(1.9), h = ft(17), $fn = 8); translate([ft(97), -ft(0.2), ft(34.5)]) cylinder(r1 = ft(1.9), r2 = ft(2.6), h = ft(1.2), $fn = 8); translate([ft(97), -ft(0.2), ft(35.6)]) cylinder(r = ft(2.6), h = ft(1.6), $fn = 8); }
paint("stone") { fbox(93.4, -1.95, 16.2, 7.2, 2, 0.5); fbox(94.4, -1.95, 19.6, 5.2, 3.2, 0.4); }
// cross gables, track and town
if (DEPOT_ROOF) paint("roof") translate([ft(C), 0, 0]) rotate([90, 0, 0]) translate([0, 0, -ft(29)]) linear_extrude(ft(28)) g_shell([[10.6, 19.4], [0, 32]]);
if (DEPOT_ROOF) paint("brick") for (k = [-10.5, 9.7]) fbox(C + k, 1, 14, 0.8, 28.5, 5.2);
g_at(C, 30.01, 1) coped(10.6, 13, 20.2, 33.2);
g_at(C, -0.01, 0) coped(10.6, 13, 20.2, 33.2);
// upper stage of the bay: three sides, corbelled out a little, stone caps and small windows
module stage(o, z, h) translate([ft(C), ft(30), ft(z)]) linear_extrude(ft(h)) polygon(g_ft([[-8 - o, -0.6], [-8 - o, 0], [-5.4 - o * 0.6, 4.3 + o], [5.4 + o * 0.6, 4.3 + o], [8 + o, 0], [8 + o, -0.6]]));
if (DEPOT_ROOF) { paint("brick") stage(0, 11, 9.6); paint("stone") { stage(0.35, 13.8, 0.5); stage(0.3, 20.4, 0.5); }
    paint("brick") for (k = [-1, 0, 1]) translate([ft(C + k * 3.6 - 0.9), ft(33.3), ft(20.6)]) cube([ft(1.8), ft(1), ft(1.3)]); paint("stone") for (k = [-1, 0, 1]) translate([ft(C + k * 3.6 - 1.05), ft(33.2), ft(21.8)]) cube([ft(2.1), ft(1.3), ft(0.4)]);
    translate([ft(C), ft(34.31), 0]) rotate([90, 0, 180]) for (k = [-2.6, 2.6]) translate([ft(k), 0, 0]) window(1.5, 2.6, 16); }
// low hip roofs of the open shelter (left) and the baggage wing (right)
module wing(a, l, c0, c1) if (DEPOT_ROOF) { paint("roof") difference() { roof_solid(a, l, -5, 42.5, 10.3, 0.5, 0); translate([0, 0, -ft(0.7)]) roof_solid(a, l, -5, 42.5, 10.3, 0.5, 0); fbox(c0, -9, 0, c1 - c0, 60, 60); fbox(22.7, 2.7, 0, 26.6, 24.6, 10.7); }
    paint("trim") difference() { fbox(a, -5, 9.9, l, 42.5, 0.5); fbox(c0, -9, 0, c1 - c0, 60, 60); fbox(21.9, 1.9, 0, 28.2, 26.2, 60); for (x = [-2, 122]) fbox(x, 1.5, 0, x < 0 ? 23.8 : 56, 27, 60); } }
wing(90, 93, 50, 122); wing(-7, 93, 50, 122);
module post(x, y) { paint("brick") fbox(x - 1.1, y - 1.1, 1, 2.2, 2.2, 6.6); paint("stone") { fbox(x - 1.3, y - 1.3, 0, 2.6, 2.6, 1); fbox(x - 1.3, y - 1.3, 7.5, 2.6, 2.6, 0.7); } paint("trim") { fbox(x - 0.5, y - 0.5, 8.1, 1, 1, 2.2); if (DEPOT_ROOF) for (r = [0, 90, 180, 270]) translate([ft(x), ft(y), ft(7.9)]) rotate([0, 0, r]) scale([1.8, 1, 1]) bracket(4.2, 2.3); } }
for (x = [128, 146, 164, 178], y = [2, 28]) post(x, y);
for (x = [-3, 12], y = [2, 28]) post(x, y);
paint("trim") for (y = [1.6, 27.6]) { fbox(122, y, 9.5, 57, 0.8, 0.9); fbox(-4, y, 9.5, 26, 0.8, 0.9); }
g_brk(blocks[0], 1, 55, 55, 1, 10.5, 6, 3); for (x = [79.5, 84, 92, 99, 106, 113, 120]) g_brk(blocks[0], 1, x, x, 1, 10.5, 6, 3);
for (s = [0, 1], x = [24, 31, 41, 48]) g_brk(blocks[1], s, x, x, 1, 10, 5, 2.6);
