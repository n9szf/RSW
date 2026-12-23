// =====================================================================
//  MILWAUKEE ROAD - FAYETTE, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026.  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from photographs and the National Register nomination.
//  Photographs: National Register, 1974 (78001219, NPS), one of each long side; north end about 1950 (iowaz.info); links in the README.
//  The version before is kept as Notes/Fayette_Depot_rev1.scad.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  STATED in the nomination: original depot of 1874 about 20 x 60 ft, addition of 1913 24 x 48 ft with a hip roof at the south end, with the bay; 14 ft ceilings, 8 ft windows, eaves about 3 ft.
//  The first model had the two parts the wrong way round.  Seen from the track (east side) the 1913 waiting room end is on the left (X = 0).
//  Openings are measured from the photographs by perspective: good to about 2 ft along the walls.
//  ESTIMATE: roof heights, partitions, colours (light over dark in the 1950 photograph, drawn as the default grays).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_STONE = "#7E807E";
UP = "walls"; LOW = "stone"; BELT = 4.4; T = 0.75; FLOOR = 1;
LEN = 108; WID = 24; H = 14.3; HEAD = 12.6; OV = 3.2;
BLOCKS = [[0, 0, 48, 24], [47, 2, 61, 20]];
BAYS = [[37.6, 0, 0, 5.4, 3.3, 3]];
OPEN = concat([for (x = [8, 19]) [x, 0, 0, 3, 7.9, 4.6, 1]], [for (x = [29.4, 45.7]) [x, 0, 0, 3.2, HEAD - FLOOR, FLOOR, 10]], [[37.6, -3, 0, 4.4, 7.9, 4.6, 1]], [for (k = [-1, 1]) [37.6 + k * 4.35, -1.5, k * 55, 2, 7.9, 4.6, 0]],
    [for (y = [6.6, 17]) [0, y, 270, 3, 7.9, 4.6, 1]], [for (x = [15, 35.2, 42.8]) [x, 24, 180, 3, 7.9, 4.6, 1]], [[6, 24, 180, 3.2, HEAD - FLOOR, FLOOR, 10]],
    [[63, 2, 0, 3, 7, 4.6, 1], [97, 2, 0, 6.5, 9, FLOOR, 14]], [[50.3, 22, 180, 3.2, 10.6, FLOOR, 13], [89.3, 22, 180, 6, 10.2, FLOOR, 11], [101.2, 22, 180, 2, 2, 7, 3, 2]], [for (x = [59.1, 67.2]) [x, 22, 180, 3, 7, 4.6, 1]], [[108, 14, 90, 7, 9, FLOOR, 14]]);
WALLS = [[23.8, 0.6, 24.2, 23.4, [[17.5, 3, 0, 7.5]]], [31.6, 0.6, 32, 15.4, [[5, 3.4, 3.4, 7]]], [43.2, 0.6, 43.6, 15.4, []], [31.8, 15.2, 43.4, 15.6, [[34, 3.4, 3.4, 7]]], [62, 2.6, 62.4, 21.4, [[10, 4, 0, 8]]], [47.4, 0.6, 47.8, 23.4, [[17.5, 3, 0, 7.5]]]];
BENCHES = [[1, 21.7, 3, 1, 1], [9, 21.7, 13, 1, 1], [0.9, 9, 5.5, 0, 0], [25, 21.7, 6, 1, 1]];
module fittings() { twin(5, 10.5, 13, 1); thing("doors", 34.6, -2, 6, 2.4, 2.6); thing("doors", 33, 12.8, 9, 1.8, 3.4); thing("trim", 41, 9, 2, 2, 3.2);
    for (p = [[20.5, 18], [28, 14]]) { thing("trim", p[0], p[1], 2, 2, 3.4); thing("trim", p[0] + 0.7, p[1] + 0.7, 0.6, 0.6, 9); }
    thing("trim", 66, 9, 4, 5, 0.3); for (i = [0 : 7]) thing("doors", 73 + i * 3.6, 16 - (i % 2) * 2, 2.8, 3, 2 + (i % 3) * 0.8); thing("doors", 84, 5, 7, 3, 0.4, 1); }
module outside() {
    paint("trim") { ring(BELT - 0.2, 0.4, 0.15); ring(0.5, 0.45, 0.15); ring(13.35, 0.5, 0.12); for (p = [[0, 0], [0, 24], [48, 0], [48, 24], [108, 2], [108, 22]]) corner(p[0], p[1]);
        if (DEPOT_ROOF) { for (x = [0.4, 13.5, 24, 47.6, 56, 70, 80, 90, 104]) translate([ft(x), ft(x > 48 ? 2 : 0), 0]) strut(OV, 11);  for (x = [0.4, 10.5, 25, 47.6, 55, 72, 82, 107.6]) translate([ft(x), ft(x > 48 ? 22 : 24), 0]) rotate(180) strut(OV, 11);
            for (y = [0.4, 12, 23.6]) translate([0, ft(y), 0]) rotate(270) strut(OV, 11); for (y = [2.4, 21.6]) translate([ft(108), ft(y), 0]) rotate(90) strut(OV, 11); } }
    paint("platform") fbox(-8, -14, 0, 124, 15.9, 0.4);
    paint("foundation") { for (x = [29.4, 45.7]) fbox(x - 2.2, -1.6, 0.3, 4.4, 1.7, 0.45); fbox(93, -0.4, 0.3, 8, 2.5, 0.5); fbox(3.8, 23.9, 0, 4.4, 1.8, 0.75); fbox(48.4, 21.9, 0, 4, 1.8, 0.75); }
    chimney(26, 14, 2, 2, 27.4);  chimney(53, 12, 2, 2, 25.8);
    if (DEPOT_ROOF) paint("trim") translate([ft(17), ft(12), 0]) { translate([0, 0, ft(22.5)]) cylinder(r = ft(0.5), h = ft(2.6), $fn = 20); translate([0, 0, ft(25)]) cylinder(r1 = ft(1.1), r2 = ft(0.15), h = ft(0.9), $fn = 20); translate([0, 0, ft(25.7)]) cylinder(r = ft(0.1), h = ft(1.4), $fn = 8); }      // iron ventilator on the ridge
}
module roofs() { hip(47, 2, 61, 20, OV, H - 0.02, 0.47); hip(0, 0, 48, 24, OV, H, 0.56); }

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
