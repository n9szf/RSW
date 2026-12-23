// =====================================================================
//  MILWAUKEE ROAD - JEFFERSON, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026.  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan of its near twin and photographs.
//  Plan: Adel, Iowa, drawing A-7138, 23 April 1906, album sheet 60 (MPL MilwRoad 6233, private reference); the National Register nomination calls Jefferson its near twin, from the same plan, shorter.
//  Photographs: National Register, July 1992 (93000326, NPS), and the depot restored as a trailhead (experiencejeffersoniowa.com); links in the README.
//  The version before is kept as Notes/Jefferson_Depot_rev1.scad.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  STATED in the nomination: 24 ft 6 in wide, pavilion 27 ft 6 in x 24 ft.  Its length is garbled in the scan ("12 ft 6 in"); 62 ft 6 in enclosed fits the photographs.
//  Heights, eaves, bays, waiting room and office from the Adel drawing; openings, gables, chimney and colours from the photographs.
//  ESTIMATE: length; south end; toilets and baggage room partitions; round pavilion columns (as restored; the originals are only remembered).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BODY = "#D6A04E";  COL_STONE = "#5B2F28";  COL_TRIM = "#EFE9DC";  COL_SASH = "#EFE9DC";  COL_ROOF = "#6A655E";
UP = "walls"; LOW = "stone"; BELT = 4.1; T = 0.75; FLOOR = 1;
LEN = 90; WID = 24.5; H = 13; HEAD = 11.2; OV = 6; RISE = 0.52;     // enclosed part X 0 (south, baggage) to 62.5, pavilion 62.5 to 90 (north)
BLOCKS = [[0, 0, 62.5, 24.5]];
BAYS = [[28.5, 0, 0, 7.75, 7.75, 4], [28.5, 24.5, 180, 7.75, 7.75, 5]];
OPEN = concat([for (x = [25.2, 28.5, 31.8]) [x, -4, 0, 2.8, 6.9, 4.3, 0]], [[36.25, -2, 90, 2.8, 6.9, 4.3, 0], [20.75, -2, 270, 2.8, 6.9, 4.3, 0]],
    [for (x = [13.2, 19.0, 45.7, 53.1]) [x, 0, 0, 2.8, 6.9, 4.3, 0]], [for (x = [16.1, 49.4]) [x, 0, 0, 3.2, HEAD - FLOOR, FLOOR, 10]], [[4.8, 0, 0, 5.8, HEAD - FLOOR, FLOOR, 11]],
    [for (y = [8.45, 16.05]) [62.5, y, 90, 2.8, 6.9, 4.3, 0]], [[62.5, 12.25, 90, 3.2, HEAD - FLOOR, FLOOR, 10]],
    [for (x = [47.8, 51]) [x, 24.5, 180, 2.8, 6.9, 4.3, 0]], [[15.5, 24.5, 180, 2.8, 6.9, 4.3, 0], [7, 24.5, 180, 5, HEAD - FLOOR, FLOOR, 11]],
    [[29.5, 29.5, 180, 3.6, 2, 8.6, 3, 3], [36.25, 27.2, 90, 2, 4.4, 6.8, 0], [20.75, 27.2, 270, 2, 4.4, 6.8, 0]], [[0, 12.25, 270, 6, HEAD - FLOOR, FLOOR, 11]]);
WALLS = [[20.75, 0.6, 21.15, 14, [[2.5, 2.6, 0, 7.5]]], [35.85, 0.6, 36.25, 14, [[7, 3.6, 3.4, 7]]], [20.75, 13.8, 36.25, 14.2, [[26, 3.6, 3.4, 7]]],            // office, two ticket windows
    [20.75, 20.3, 36.25, 20.7, [[21.6, 2.5, 0, 7.5], [32.9, 2.5, 0, 7.5]]], [28.3, 20.5, 28.7, 28.9, []], [10.2, 0.6, 10.6, 23.9, [[18, 3, 0, 7.5]]], [4, 16, 4.4, 23.9, []], [0.6, 15.8, 10.4, 16.2, [[4.8, 3, 0, 7.5]]]];
BENCHES = [[37, 22.2, 8, 1, 1], [54.5, 0.8, 6.5, 1, 0], [37, 0.8, 6.5, 1, 0], [11, 22.2, 8, 1, 1]];
module fittings() { twin(42, 11, 14, 1); twin(12, 10.5, 7, 1);
    thing("doors", 25, -3.2, 7, 2.6, 2.6); thing("doors", 22, 11.6, 13, 1.8, 3.4); thing("trim", 33, 1, 2.2, 2.2, 3.2);
    thing("glass", 24, 26.6, 1.4, 2, 1.4); thing("glass", 31, 26.6, 1.4, 2, 1.4); thing("trim", 2, 4, 5, 4, 0.3); thing("doors", 1, 10, 2.6, 5, 2.6); thing("doors", 0.9, 17, 3, 6, 2); }
module lookout(x, y, a) translate([ft(x), ft(y), 0]) rotate(a) { fbox(-0.3, -4.9, H - 0.55, 0.6, 4.9, 0.57); fbox(-0.3, -3.6, H - 1.1, 0.6, 3.6, 0.6); fbox(-0.3, -2.4, H - 1.6, 0.6, 2.4, 0.55); }   // notched eave brackets
module column(x, y) paint("trim") { translate([ft(x), ft(y), ft(4)]) cylinder(r1 = ft(0.52), r2 = ft(0.42), h = ft(H - 5.4), $fn = 20); fbox(x - 0.7, y - 0.7, H - 1.8, 1.4, 1.4, 0.5); fbox(x - 0.7, y - 0.7, 3.9, 1.4, 1.4, 0.45); }
module outside() {
    paint("trim") { ring(BELT - 0.2, 0.4, 0.2); ring(0.5, 0.45, 0.15); ring(11.75, 0.35, 0.12);
        for (p = [[0, 0], [0, 24.5], [62.5, 0], [62.5, 24.5], [20.75, -4], [36.25, -4], [20.75, 29.5], [36.25, 29.5]]) corner(p[0], p[1]);
        if (DEPOT_ROOF) for (x = [4.5, 9.6, 15, 41, 47.2, 55.5, 64, 71, 78, 86]) { lookout(x, x > 63 ? 0.5 : 0, 0); lookout(x, x > 63 ? 24 : 24.5, 180); }  if (DEPOT_ROOF) for (y = [3, 12.25, 21.5]) { lookout(0, y, 270); lookout(89.5, y, 90); }
        fbox(62.4, 0.4, H - 1.35, 27.2, 1, 1.37); fbox(62.4, 23.1, H - 1.35, 27.2, 1, 1.37); fbox(88.6, 0.4, H - 1.35, 1, 23.7, 1.37); }
    for (s = [0, 1]) translate([0, ft(s ? 24.5 : 0), 0]) mirror([0, s, 0]) { paint("stone") fbox(86, 0.1, 0, 3.8, 3.8, 3.7); paint("trim") { fbox(85.8, -0.1, 3.65, 4.2, 4.2, 0.35); fbox(85.88, -0.02, 0.45, 4.04, 4.04, 0.35); }
        column(86.9, 1); column(88.9, 1); column(88.9, 3); column(63.3, 0.8); paint("stone") fbox(62.6, 0.1, 0, 1.4, 1.4, 3.92); }
    paint("platform") { fbox(-8, -14, 0, 106, 14, 0.4); fbox(62.5, 0, 0, 30, 24.5, 0.4); }
    paint("foundation") { for (x = [16.1, 49.4]) fbox(x - 2.8, -1.6, 0.3, 5.6, 1.7, 0.45); fbox(62.4, 9.8, 0.3, 1.7, 4.9, 0.45); }
    chimney(35.6, 12.25, 4.2, 2, 26.6);
    if (DEPOT_ROOF) { translate([ft(90 + OV) - ft(0.35), ft(12.25), ft(H - 1.05)]) rotate([90, 0, 90]) name("JEFFERSON", 7.6);  translate([-ft(OV) + ft(0.35), ft(12.25), ft(H - 1.05)]) rotate([90, 0, 270]) name("JEFFERSON", 7.6); }
}
module crossgable() { gx = 28.5; hw = 9.4; z = H + 0.5; top = 23.2;                 // gables over the two bays, shingled, a small vent window at the top
    for (s = [-1, 1]) { paint("roof") hull() { fbox(gx - 0.05, -6, top, 0.1, 37.5, 0.45); fbox(gx + s * hw - 0.05, -6, z, 0.1, 37.5, 0.45); }
        for (y = [-6.12, 31.32]) paint("trim") hull() { fbox(gx - 0.05, y, top - 0.55, 0.1, 0.3, 1.08); fbox(gx + s * hw - 0.05, y, z - 0.3, 0.1, 0.3, 0.8); } }
    paint("walls") translate([ft(gx), ft(29.4), 0]) rotate([90, 0, 0]) linear_extrude(ft(33.3)) polygon([[-ft(hw - 0.2), ft(z)], [ft(hw - 0.2), ft(z)], [0, ft(top - 0.02)]]);
    at(gx, -3.9, 0) translate([0, 0, ft(0.03)]) fill([0, 0, 0, 1.3, 1.6, 19.2, 0]); at(gx, 29.4, 180) translate([0, 0, ft(0.03)]) fill([0, 0, 0, 1.3, 1.6, 19.2, 0]);
    paint("roof") for (y = [-6, 29.3]) fbox(gx - hw, y, z, 2 * hw, 2.2, 0.6); }
module roofs() { hip(0, 0, 90, 24.5, OV, H, RISE); crossgable(); }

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
