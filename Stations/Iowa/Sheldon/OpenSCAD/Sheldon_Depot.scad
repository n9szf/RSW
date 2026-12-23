// =====================================================================
//  MILWAUKEE ROAD - SHELDON, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026.  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from company plans.
//  Plans: drawings A-7929 (plan) and A-8413 (elevations), August 1906, A-8414/8415 (details, truss), B-4 (platform); MPL MilwRoad 8452-8456, album sheet 57 (6230), private reference.
//  Union depot in the angle of two railroads: the C.M.& St.P. ran along the long front (modelled as the track side), the C.St.P.M.& O. along the left end.
//  The version before is kept as Notes/Sheldon_Depot_rev1.scad.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  STATED on the drawings: every wall length, opening position and room.  40 x 40 ft waiting room block, 48 x 28 ft and 40 x 28 ft wings, 6 in 12 tile roof, brick veneer, cement sills.
//  ESTIMATE: colours of brick, stone and tile; heights scaled from the elevations.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BRICK = "#8E4A36";  COL_STONE = "#B9B2A2";  COL_ROOF = "#8C4530";  COL_TRIM = "#4A3B30";  COL_SASH = "#E4DDCB";
UP = "brick"; LOW = "brick"; BELT = 3.6; T = 1; FLOOR = 1.2;
LEN = 88; WID = 80; H = 12.9; HEAD = 10.95; OV = 5.5; RISE = 0.5;
BLOCKS = [[0, 0, 40, 40], [39, 4, 49, 28], [4, 39, 28, 41]];
BAYS = [[8.61, 0, 0, 4.44, 2.44, 2], [0, 8.61, 270, 4.44, 2.44, 2]];
WH = 7.0; WS = 3.95;       // height and sill of the big windows
OPEN = concat(
    // C.M.& St.P. front, and the same openings turned round the corner on the C.St.P.M.& O. front
    [for (x = [30.5, 35.17]) [x, 0, 0, 4, WH, WS, 2]], [for (y = [30.5, 35.17]) [0, y, 270, 4, WH, WS, 2]],
    [[21.33, 0, 0, 5.67, HEAD - FLOOR, FLOOR, 12], [0, 21.33, 270, 5.67, HEAD - FLOOR, FLOOR, 12]],
    [[8.61, -2, 0, 3.4, WH, WS, 2], [-2, 8.61, 270, 3.4, WH, WS, 2]],
    [for (k = [-1, 1]) [8.61 + k * 3.44, -1, k * 45, 1.5, WH, WS, 2]], [for (k = [-1, 1]) [-1, 8.61 + k * 3.44, 270 - k * 45, 1.5, WH, WS, 2]],
    [[35.17, 40, 180, 4.17, WH, WS, 2], [40, 35.17, 90, 4.17, WH, WS, 2]],
    // east wing: ladies' room, baggage room; end; back
    [for (x = [45, 49.67, 54.33, 66.67]) [x, 4, 0, 4, WH, WS, 2]], [[80.67, 4, 0, 6.33, HEAD - FLOOR, FLOOR, 11], [88, 18, 90, 6.17, 2.2, 8.7, 3, 5]],
    [for (x = [47, 55.58]) [x, 32, 180, 3.17, 4.8, 5.9, 2]], [for (x = [64.17, 80.58]) [x, 32, 180, 3.17, 3.3, 7.4, 4]], [[72.67, 32, 180, 3, HEAD - FLOOR, FLOOR, 13]],
    // north wing: smoking room, baggage room; end; back
    [for (y = [45, 49.67, 54.33, 62.67]) [4, y, 270, 4, WH, WS, 2]], [[4, 72.67, 270, 6.33, HEAD - FLOOR, FLOOR, 11], [18, 80, 180, 6.17, 2.2, 8.7, 3, 5]],
    [[32, 69.5, 90, 3.17, 3.3, 7.4, 4], [32, 57.42, 90, 3.17, HEAD - FLOOR, FLOOR, 13], [32, 46.92, 90, 3.17, 4.8, 5.9, 2]]);
WALLS = [[0.8, 17.2, 13, 17.6, [[1.4, 2.7, 0, 7.5]]], [17.2, 0.8, 17.6, 13.4, [[2.5, 2.7, 0, 7.5]]],                       // office; its cut corner holds the ticket window
    [40.6, 22.3, 87.2, 22.7, [[52.8, 2.6, 0, 7.5]]], [60.9, 4.8, 61.3, 22.4, []], [57.4, 22.4, 57.8, 31.2, []], [74.6, 22.4, 75, 31.2, [[25, 3, 0, 7]]],
    [4.8, 59.6, 31.2, 60, []], [22.1, 40.6, 22.5, 59.8, [[46.6, 2.6, 0, 7.5]]], [22.3, 51.2, 31.2, 51.6, []]];
BENCHES = [[38.2, 7.5, 24, 0, 1], [13, 38.2, 17, 1, 1], [42, 20.6, 14, 1, 1], [41, 8, 7.5, 0, 0], [6, 40.6, 14, 1, 0], [5.2, 58, 14, 1, 1]];
module fittings() {
    for (x = [9, 17.5, 26]) twin(x, 21 + (x < 10 ? 5 : 0), x < 10 ? 9 : 15.5, 0);  twin(21, 7.5, 9, 1);  twin(46, 11.5, 9, 1);  twin(10.5, 45.5, 9.5, 0);
    paint("stucco") translate([ft(15.2), ft(15.4), ft(FLOOR)]) rotate(-45) difference() { translate([-ft(3.2), -ft(0.2), 0]) cube([ft(6.4), ft(0.4), ft(H - FLOOR - 0.35)]); translate([-ft(1.8), -ft(1), ft(3.4)]) cube([ft(3.6), ft(2), ft(3.6)]); }
    thing("doors", 5.6, -1.2, 6, 2.4, 2.6); thing("doors", 5, 15, 5, 2, 6.5); thing("doors", 15, 3, 1.8, 9, 3.4); thing("trim", 1.4, 4, 2.2, 2.2, 3.2);      // telegraph table, coupon case, shelf, safe
    thing("doors", 61.6, 5.2, 14, 17, 1.8); thing("trim", 77, 7, 6.9, 9, 0.2); thing("doors", 5.2, 60.3, 26, 9, 1.8); thing("trim", 8, 70, 9, 6.9, 0.2);        // raised baggage floors and scales
    thing("trim", 63.5, 25, 8, 4, 5); thing("doors", 76, 24, 10, 6, 2);                                                                                       // boiler, coal
    for (x = [41.5, 44.5]) thing("glass", x, 24.5, 1.4, 2, 1.4); thing("glass", 48.5, 23, 4, 1.6, 2.6); for (y = [41.5, 44]) thing("glass", 24, y, 2, 1.4, 1.4); thing("glass", 27, 49.5, 2, 1.6, 2.6);
}
module quoins(x, y) for (i = [0 : 7]) fbox(x - (i % 2 ? 1.2 : 0.9), y - (i % 2 ? 0.9 : 1.2), BELT + 0.45 + i * 1.12, i % 2 ? 2.4 : 1.8, i % 2 ? 1.8 : 2.4, 0.85);
module outside() {
    paint("brick") { intersection() { union() for (p = [[0, 0], [0, 40], [40, 0], [40, 40], [88, 4], [88, 32], [4, 80], [32, 80]]) quoins(p[0], p[1]);     // raised corner blocks
            linear_extrude(ft(H)) difference() { plan2d(0.16); plan2d(-0.1); } }
        for (z = [1.05, 2.3]) ring(z, 0.95, 0.12); }
    paint("stone") { ring(BELT - 0.25, 0.3, 0.25);  ring(0.5, 0.4, 0.2);
        for (o = OPEN) if (abs(o[2] % 90) == 0 && !(o[0] == 8.61 || o[1] == 8.61)) at(o[0], o[1], o[2]) { z = o[5] + o[4]; w = o[3];                    // splayed heads with a keystone, cement sills
            translate([0, ft(z + 0.42), 0]) linear_extrude(ft(0.14)) polygon([[-ft(w / 2 + 0.5), 0], [ft(w / 2 + 0.5), 0], [ft(w / 2 + 0.95), ft(1.1)], [-ft(w / 2 + 0.95), ft(1.1)]]);
            translate([0, ft(z + 0.4), 0]) linear_extrude(ft(0.24)) polygon([[-ft(0.3), 0], [ft(0.3), 0], [ft(0.55), ft(1.35)], [-ft(0.55), ft(1.35)]]);
            if (o[5] > 5) bar(-w / 2 - 0.6, o[5] - 0.55, w + 1.2, 0.35, 0.45); } }
    paint("trim") { for (a = [0, 1], k = [-1, 1]) at(a ? 0 : 21.33 + k * 4.6, a ? 21.33 + k * 4.6 : 0, a ? 270 : 0) { bar(-0.7, BELT, 1.4, H - BELT, 0.45); bar(-0.9, H - 1.1, 1.8, 1.1, 0.65); bar(-0.9, BELT, 1.8, 0.5, 0.65); }   // pilasters beside the doors
        for (b = BAYS) translate([0, 0, ft(11.35)]) linear_extrude(ft(H - 11.35)) bay2d(b, 0.2); }
    paint("foundation") { for (i = [0 : 1]) { fbox(21.33 - 5 + i * 0.6, -2.6 + i * 1.1, 0, 10 - i * 1.2, 2.7 - i * 1.1, 0.55 + i * 0.5); fbox(-2.6 + i * 1.1, 21.33 - 5 + i * 0.6, 0, 2.7 - i * 1.1, 10 - i * 1.2, 0.55 + i * 0.5); }
        fbox(77.2, 2.2, 0, 7, 1.9, 0.9); fbox(2.2, 69.2, 0, 1.9, 7, 0.9); fbox(70.8, 32, 0, 3.8, 2.5, 0.9); fbox(32, 55.5, 0, 2.5, 3.8, 0.9); }
    paint("platform") { fbox(-12, -26, 0, 140, 25.9, 0.35); fbox(-12, -0.2, 0, 11.9, 88, 0.35); }                                                  // brick platforms to both tracks
    chimney(58.9, 22.4, 3.3, 2.2, 28.9);  chimney(23.4, 52.2, 2.2, 3.3, 28.9);
}
module roofs() { hip(39, 4, 49, 28, OV, H, RISE); hip(4, 39, 28, 41, OV, H, RISE); hip(0, 0, 40, 40, OV, H, RISE);
    paint("roof") for (p = [[20, 20, 0.5 + 0.5 * 25.5], [74, 18, 0.5 + 0.5 * 19.5], [18, 66, 0.5 + 0.5 * 19.5]]) translate([ft(p[0]), ft(p[1]), ft(H + p[2] + 0.4)]) sphere(r = ft(0.65), $fn = 16); }

// ======== station kit (the same text in Delmar, Fayette, Jefferson and Sheldon, 23 Dec 2026) ========
// Everything below is in feet and written as the plan is drawn: X from the left-hand end seen from the track, Y = 0 the track wall, Y up = away from the track.
// The whole station is turned round at the end into the shared builder's directions (track side +y, low x the right-hand end seen from the track).
// openings: [X, Y, facing, width, height, sill, style, lights]   facing 0 = track side, 90 = right-hand end, 180 = town side, 270 = left-hand end
//   style 0 window one light over one, 1 two over two, 2 diamond panes over one, 3 fixed row of lights, 4 small diamond window,
//   10 glazed passenger door with transom, 11 panelled double door with transom, 12 pair of glazed doors with transom, 13 single panelled door with transom, 14 plank freight door
// bays: [X, Y, facing, half width at the wall, half width of the front, depth]
module at(X, Y, a) translate([ft(X), ft(Y), 0]) rotate([90, 0, a]) children();
module bay2d(b, g = 0, back = 0) translate([ft(b[0]), ft(b[1])]) rotate(b[2]) offset(delta = ft(g)) polygon([for (p = [[-b[3], back], [-b[3], 0], [-b[4], -b[5]], [b[4], -b[5]], [b[3], 0], [b[3], back]]) [ft(p[0]), ft(p[1])]]);
module plan2d(g = 0) offset(delta = ft(g)) { for (b = BLOCKS) translate([ft(b[0]), ft(b[1])]) square([ft(b[2]), ft(b[3])]); for (b = BAYS) bay2d(b, 0, 0.5); }
module inside2d(t) { for (b = BLOCKS) translate([ft(b[0] + t), ft(b[1] + t)]) square([ft(b[2] - 2 * t), ft(b[3] - 2 * t)]); for (b = BAYS) bay2d(b, -0.5, 2); }
module cuts(all = true) for (o = OPEN) if (all || o[6] >= 10) at(o[0], o[1], o[2]) translate([-ft(o[3] / 2 + (all ? 0 : 0.3)), ft(o[5]), -ft(1.6)]) cube([ft(o[3] + (all ? 0 : 0.6)), ft(o[4]), ft(2)]);
module shell(z0, z1) difference() {
    translate([0, 0, ft(z0)]) linear_extrude(ft(z1 - z0)) plan2d();
    translate([0, 0, ft(FLOOR)]) linear_extrude(ft(H - FLOOR - (DEPOT_ROOF ? 0.35 : -1))) inside2d(T);
    cuts(); }
module ring(z, h, g) difference() { translate([0, 0, ft(z)]) linear_extrude(ft(h)) difference() { plan2d(g); plan2d(-0.1); } cuts(false); }
module bar(x, y, w, h, t) translate([ft(x), ft(y), 0]) cube([ft(w), ft(h), ft(t)]);
module lattice(w, h, n) linear_extrude(ft(0.16)) intersection() { square([ft(w), ft(h)]);
    union() for (i = [-n : 2 * n], s = [-1, 1]) translate([ft(w * (i + 0.5) / n), ft(h / 2)]) rotate(s * atan2(w / n, h / (n - 0.5))) square([ft(0.08), ft(4 * h)], center = true); }
module fill(o) let (w = o[3], h = o[4], s = o[6], tr = 1.9) translate([-ft(w / 2), ft(o[5]), 0.01]) {
    if (s < 10) { paint("glass") bar(0, 0, w, h, 0.08);
        paint("sash") { bar(-0.35, -0.3, w + 0.7, 0.3, 0.4); bar(-0.35, h, w + 0.7, 0.4, 0.32); for (x = [-0.32, w]) bar(x, 0, 0.32, h, 0.25);
            if (s < 3) bar(0, h / 2 - 0.08, w, 0.16, 0.2);
            if (s == 1) bar(w / 2 - 0.05, 0, 0.1, h, 0.16);
            if (s == 2) translate([0, ft(h / 2), 0]) lattice(w, h / 2, 2);
            if (s == 3) for (i = [1 : o[7] - 1]) bar(w * i / o[7] - 0.05, 0, 0.1, h, 0.16);
            if (s == 4) lattice(w, h, 2); } }
    else { d = s == 14 ? h : h - tr;
        paint("doors") bar(0, 0, w, d, 0.2);
        paint("trim") { for (x = [-0.4, w]) bar(x, 0, 0.4, h, 0.3); bar(-0.4, h, w + 0.8, 0.45, 0.36); if (s < 14) bar(0, d, w, 0.25, 0.3); }
        if (s < 14) { paint("glass") bar(0, d + 0.25, w, tr - 0.25, 0.08); paint("sash") for (i = [1 : (s == 11 ? 4 : s == 12 ? 3 : 1)]) if (s != 13 && s != 10) bar(w * i / (s == 11 ? 5 : 4) - 0.05, d + 0.25, 0.1, tr - 0.25, 0.16); }
        n = s == 11 || s == 12 ? 2 : 1;
        for (i = [0 : n - 1]) let (x0 = w * i / n, u = w / n) {
            if (s == 10 || s == 12) { paint("glass") bar(x0 + 0.5, d * 0.42, u - 1, d * 0.5, 0.26); paint("trim") for (k = [0, 1]) bar(x0 + 0.4 + k * (u - 0.65) / 2, 0.6, (u - 1.05) / 2, d * 0.28, 0.26); }
            if (s == 11 || s == 13) paint("trim") for (k = [0, 1], z = [[0.6, d * 0.3], [d * 0.3 + 1.1, d * 0.62 - 0.9]]) bar(x0 + 0.35 + k * (u - 0.55) / 2, z[0], (u - 0.95) / 2, z[1], 0.26); }
        if (s == 12 || s == 11) paint("trim") bar(w / 2 - 0.06, 0, 0.12, d, 0.28);
        if (s == 14) paint("trim") { for (i = [1 : 5]) bar(w * i / 6 - 0.04, 0, 0.08, d, 0.24); for (z = [0.6, d - 1]) bar(0, z, w, 0.5, 0.3); } }
}
// hipped roof over a rectangle: z = underside of the eave, s = rise per foot; ends = 0 both ends hipped
module hip(x, y, l, w, ov, z, s) { run = min(l, w) / 2 + ov; top = z + 0.5 + s * run;
    paint("roof") { hull() { fbox(x - ov, y - ov, z + 0.5, l + 2 * ov, w + 2 * ov, 0.4);
        if (l >= w) fbox(x - ov + run, y + w / 2 - 0.05, top, max(l + 2 * ov - 2 * run, 0.1), 0.1, 0.4); else fbox(x + l / 2 - 0.05, y - ov + run, top, 0.1, w + 2 * ov - 2 * run, 0.4); }
        if (l != w) if (l >= w) fbox(x - ov + run, y + w / 2 - 0.2, top + 0.2, l + 2 * ov - 2 * run, 0.4, 0.4); else fbox(x + l / 2 - 0.2, y - ov + run, top + 0.2, 0.4, w + 2 * ov - 2 * run, 0.4); }
    paint("trim") fbox(x - ov, y - ov, z, l + 2 * ov, w + 2 * ov, 0.55); }
module strut(o, zb) { fbox(-0.2, -0.4, zb, 0.4, 0.45, H - zb + 0.03); hull() { fbox(-0.15, -0.4, zb + 1, 0.3, 0.3, 0.5); fbox(-0.15, -o * 0.62, H - 0.4, 0.3, 0.5, 0.42); } fbox(-0.15, -o * 0.85, H - 0.35, 0.3, o * 0.85, 0.38); }
module corner(x, y) fbox(x - 0.25, y - 0.25, 0.5, 0.5, 0.5, H - 0.5);
module chimney(x, y, a, b, top) paint("chimney") { t = DEPOT_ROOF ? top : H - 0.5; fbox(x - a / 2, y - b / 2, FLOOR, a, b, t - FLOOR); if (DEPOT_ROOF) fbox(x - a / 2 - 0.25, y - b / 2 - 0.25, t - 0.8, a + 0.5, b + 0.5, 0.8); }
// rooms: walls [X0, Y0, X1, Y1, [[from, width, sill, top], ...]] ; benches [X, Y, length, 1 along X / 0 along Y, back at the far side]
module partition(p) paint("stucco") let (alongx = p[2] - p[0] > p[3] - p[1]) difference() {
    fbox(p[0] - (alongx ? 0 : 0.2), p[1] - (alongx ? 0.2 : 0), FLOOR, alongx ? p[2] - p[0] : 0.4, alongx ? 0.4 : p[3] - p[1], H - FLOOR - 0.35);
    for (g = p[4]) fbox(alongx ? g[0] : p[0] - 0.5, alongx ? p[1] - 0.5 : g[0], FLOOR + g[2] - (g[2] == 0 ? 0.1 : 0), alongx ? g[1] : 1, alongx ? 1 : g[1], g[3] - g[2]); }
module seat(b) paint("doors") { a = b[3] == 1; fbox(b[0], b[1], FLOOR, a ? b[2] : 1.5, a ? 1.5 : b[2], 1.4);
    if (a) fbox(b[0], b[4] ? b[1] + 1.3 : b[1], FLOOR, b[2], 0.2, 3); else fbox(b[4] ? b[0] + 1.3 : b[0], b[1], FLOOR, 0.2, b[2], 3); }
module twin(x, y, l, a) { seat([x, y, l, a, 1]); if (a == 1) seat([x, y + 1.5, l, 1, 0]); else seat([x + 1.5, y, l, 0, 0]); }      // back to back
module thing(p, x, y, l, w, h, z = 0) paint(p) fbox(x, y, FLOOR + z, l, w, h);
module name(t, w) { paint("trim") bar(-w / 2, 0, w, 1.2, 0.2); paint("stucco") translate([0, ft(0.6), ft(0.18)]) linear_extrude(ft(0.1)) text(t, size = ft(0.68), halign = "center", valign = "center", spacing = 1.1); }
module body() {
    paint(LOW) shell(0.5, BELT);  paint(UP) shell(BELT, H);
    paint("foundation") linear_extrude(ft(0.5)) plan2d(0.05);
    paint("doors") translate([0, 0, ft(FLOOR - 0.05)]) linear_extrude(ft(0.07)) inside2d(T - 0.02);
    for (o = OPEN) at(o[0], o[1], o[2]) fill(o);
    if (DEPOT_INTERIOR) { for (p = WALLS) partition(p); for (b = BENCHES) seat(b); fittings(); }
    outside(); if (DEPOT_ROOF) roofs(); }
translate([ft(LEN), ft(WID), 0]) rotate(180) body();
