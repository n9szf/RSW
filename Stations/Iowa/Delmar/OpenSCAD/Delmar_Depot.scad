// =====================================================================
//  MILWAUKEE ROAD - DELMAR, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026.  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from photographs and the National Register nomination.
//  Photographs: National Register set of the 1990s (97000308, seen at historic-structures.com), one of each corner; links in the README.
//  The version before is kept as Notes/Delmar_Depot_rev1.scad.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  STATED in the nomination: 24 x 98 ft, flared hip over the west (passenger) end, plain hip over the east (freight) end, 12 ft ceilings, room names, doors, bay with a door just west of it.
//  The depot stands on the south side of the track, so its left-hand end seen from the track is the east, freight end (X = 0).
//  Openings and roof heights are measured from the photographs by perspective: good to about 2 ft along the walls.  Colours from the depot as it is today.
//  ESTIMATE: partitions; east door shown as before it was closed.  The iron ridge cresting is drawn (removed long ago).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BODY = "#D9A441";  COL_STONE = "#7A332C";  COL_TRIM = "#6B2D27";  COL_SASH = "#EFE9DC";  COL_ROOF = "#6B4038";
UP = "walls"; LOW = "stone"; BELT = 4.1; T = 0.75; FLOOR = 1;
LEN = 98; WID = 24; H = 12.8; HEAD = 11.3; OV = 5; RISE = 0.37;
function W(d) = LEN - d;                         // d = distance from the west end
BLOCKS = [[0, 0, 98, 24]];
BAYS = [[W(29), 0, 0, 5.8, 3.4, 3]];
OPEN = concat([for (d = [3.6, 11.9, 40.5, 49.5]) [W(d), 0, 0, 2.9, 7, 4.3, 0]], [for (d = [7.6, 20.9, 45]) [W(d), 0, 0, 3.2, HEAD - FLOOR, FLOOR, 10]], [[W(57.5), 0, 0, 4, HEAD - FLOOR, FLOOR, 13], [W(78.5), 0, 0, 8, 7.6, FLOOR, 14]],
    [[W(29), -3, 0, 4.6, 7, 4.3, 0]], [for (k = [-1, 1]) [W(29) + k * 4.6, -1.5, k * 51.3, 2, 7, 4.3, 0]],
    [for (y = [6.6, 16.8]) [98, y, 90, 2.9, 7, 4.3, 0]], [[0, 5, 270, 7, 8, FLOOR + 0.6, 14]],
    [for (d = [3.4, 33, 43.3]) [W(d), 24, 180, 2.9, 7, 4.3, 0]], [for (d = [8.8, 48]) [W(d), 24, 180, 3.2, HEAD - FLOOR, FLOOR, 10]], [[W(62), 24, 180, 8, 9, FLOOR, 14], [W(88), 24, 180, 4.6, 8.2, 3.1, 14]]);
WALLS = [[W(52.2), 0.6, W(51.8), 23.4, []], [W(35.7), 0.6, W(35.3), 17, [[6, 3.4, 3.4, 7]]], [W(22.7), 0.6, W(22.3), 17, [[6, 3.4, 3.4, 7]]], [W(35.5), 16.8, W(22.5), 17.2, [[W(31), 2.6, 0, 7.5]]]];     // office with a ticket window each side, hall behind it along the street wall
BENCHES = [[W(20), 21.7, 9, 1, 1], [W(17.5), 0.8, 4, 1, 0], [W(51), 0.8, 4, 1, 0], [W(1.6) - 0.7, 8.5, 7, 0, 1]];
module fittings() { twin(W(16), 11, 9, 1); twin(W(49), 11, 9, 1);
    thing("doors", W(32), -2, 6, 2.4, 2.6); thing("doors", W(35), 5, 1.9, 6, 3.4); thing("doors", W(24.4), 5, 1.8, 6, 3.4); thing("trim", W(34), 14, 2.2, 2.2, 3.2);
    thing("trim", 28, 9, 5, 4, 0.3); for (i = [0 : 5]) thing("doors", 3 + i * 4, 18 - (i % 2) * 2, 3, 3, 2 + (i % 3) * 0.8); thing("doors", 14, 6, 7, 3, 0.4, 1); }
module outside() {
    paint("trim") { ring(BELT - 0.2, 0.4, 0.15); ring(0.5, 0.45, 0.15); ring(11.95, 0.5, 0.12); for (p = [[0, 0], [0, 24], [98, 0], [98, 24]]) corner(p[0], p[1]);
        if (DEPOT_ROOF) { for (x = [0.4, 8.2, 16.5, 28, 34, 38.6, 46.2, 50.7, 60.4, 81.5, 88.3, 97.6]) translate([ft(x), 0, 0]) strut(OV, 8.9);  for (x = [0.4, 5.6, 14, 22, 30, 41.6, 52, 59.8, 70, 80, 91.7, 97.6]) translate([ft(x), ft(24), 0]) rotate(180) strut(OV, 8.9);
            for (y = [0.4, 8.5, 15, 23.6]) { translate([ft(98), ft(y), 0]) rotate(90) strut(OV, 8.9); translate([0, ft(y), 0]) rotate(270) strut(OV, 8.9); } } }
    paint("platform") { fbox(-8, -14, 0, 114, 14, 0.4); fbox(98, 0, 0, 8, 28, 0.4); fbox(60, 24, 0, 40, 4, 0.4); }
    paint("foundation") { for (d = [7.6, 20.9, 45]) fbox(W(d) - 2.2, -1.8, 0.3, 4.4, 1.9, 0.45); for (d = [8.8, 48]) fbox(W(d) - 2.2, 23.9, 0.3, 4.4, 1.9, 0.45); }
    paint("doors") { fbox(W(88) - 3.5, 24.2, 2.8, 7, 4, 0.3); for (x = [-3.3, 3], y = [24.4, 27.7]) fbox(W(88) + x, y, 0, 0.35, 0.35, 2.9); }      // freight dock
    chimney(W(33), 12, 3, 2.2, 28.6);
}
module lay(o0, o1, z) fbox(W(39) - o0, 12 - o1, z, 26 + 2 * o0, 2 * o1, 0.45);           // slices of the high roof round its ridge, W(39) to W(13)
module roofs() { hip(0, 0, 98, 24, OV, H, RISE);
    paint("roof") { hull() { lay(0, 0.05, 25.3); lay(8.4, 8.4, 16.8); }  hull() { lay(8.4, 8.4, 16.8); lay(12, 12.4, 14.75); }  fbox(W(39), 11.8, 25.5, 26, 0.4, 0.4); }
    paint("trim") { for (r = [[W(39), 26, 25.8], [12.2, 47, 19.7]]) { fbox(r[0], 11.9, r[2], r[1], 0.2, 0.35); for (i = [0 : floor(r[1] / 1.6) - 1]) fbox(r[0] + 0.3 + i * 1.6, 11.92, r[2] + 0.3, 1, 0.16, 0.4); } } }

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
