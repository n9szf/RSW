// =====================================================================
//  MILWAUKEE ROAD - ROCK ISLAND, ILL. DEPOT (Davenport, Rock Island & North Western, 1900-01; Olof Cervin, architect; razed 1951)
//  Rib Side Works, 24 Dec 2026.  First model.
//  EVIDENCE: postcard "C. M. & St. Paul Station" and article by Diane Oestreich (2004), Rock Island Preservation Society: one storey, 96 x 40 ft,
//   buff pressed brick on stone, red tile roof, wide overhang on the track (south) side and wider at the west, main entrance through the clock tower at the
//   east end, bow window on each side of the waiting room, ladies' room north and smoking room south, baggage room at the west end, 5 1/2 ft clock dials.
//  The clock dials give the scale of the tower on the postcard: about 12 ft square, 52 ft to its eaves, 66 ft to the peak (reports say 50 to 90 ft).
//  ESTIMATE: heights and roof by eye from the postcard, river side, west end, openings, exact place of the tower, furniture, shades of the colours.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BRICK = "#C9AE7E"; COL_STONE = "#B9AB92"; COL_FOUND = "#9F9584"; COL_ROOF = "#9A4632"; COL_TRIM = "#5A4030"; COL_SASH = "#5A4030"; COL_DOOR = "#6B4526"; COL_BODY = "#D8C9A4";
DEPOT_BRACKETS = false; FLOOR = 0.7;
UP = 62;            // length of the higher part (waiting rooms)
blocks = [[0, UP, 0, 40, 18.4, 0.55, 5, 1.8, 2], [UP - 0.8, 34.8, 0, 40, 13.6, 0.5, 5, 7, 2]];
wins = concat([for (x = [27, 33, 39, 52]) [x, 1, 3, 5.6, 3.2, 0]], [for (x = [22, 28, 34, 46, 52]) [x, 0, 3, 5.6, 3.2, 0]], [for (y = [6, 34]) [y, 2, 3, 5.6, 3.2, 0]], [[68, 0, 3, 5.6, 3.2, 1], [68, 1, 3, 5.6, 3.2, 1], [8, 3, 3, 4, 4.6, 1], [32, 3, 3, 4, 4.6, 1]]);
doors = [[21, 1, 3.6, 7.4, 0, 0], [46, 1, 3.6, 7.4, 0, 0], [16.5, 0, 3.6, 7.4, 0, 0], [80, 1, 7, 7.8, 2, 1], [20, 3, 7, 7.8, 2, 1], [90, 1, 3.4, 7.4, 0, 1]];
depot(blocks = blocks, wins = wins, doors = doors, bays = [], chims = [], plat = [-30, 150, 18, 0.35], main = 0, rooms = [[0, 40, 0], [40, 10, 1], [50, 12, 4]]);
g_belt(blocks, 0, 0.5, 1.6, wins, doors, []); g_belt(blocks, 1, 0.5, 1.6, wins, doors, []);
// roofs: hip over the high part; low tiled skirt on its sides and east end, running into the hip roof of the west part
E = 10; W7 = 7;
module hollow(z) { fbox(-0.0, 0, 0, UP, 40, z); fbox(UP - 0.8, 0, 0, 34.8, 40, 13.5); }
if (DEPOT_ROOF) { paint("roof") { roof_solid(-1.8, UP + 3.6, -1.8, 43.6, 17.4, 0.55, 0);
        difference() { hull() { fbox(-W7, -W7, E, UP + 2 * W7 - 2, 40 + 2 * W7, 0.5); fbox(-0.1, -0.1, E + 4.6, UP + 0.2, 40.2, 0.4); } fbox(0.3, 0.3, 0, UP - 0.6, 39.4, 99); hull() { fbox(-W7 + 0.6, -W7 + 0.6, E - 0.1, UP + 2 * W7, 40 + 2 * W7 - 1.2, 0.05); fbox(-0.05, -0.05, E + 4.1, UP + 0.1, 40.1, 0.1); } fbox(UP - 0.4, 0, 0, 34.4, 40, 13.6); }
        difference() { hull() { fbox(UP, -W7, E, 34 + 11, 40 + 2 * W7, 0.5); fbox(UP, 19.9, E + 13.4, 10, 0.2, 0.4); } hull() { fbox(UP - 1, -W7 + 0.8, E - 0.1, 34 + 11.2, 40 + 2 * W7 - 1.6, 0.05); fbox(UP - 1, 19.9, E + 12.8, 10, 0.2, 0.1); } fbox(UP - 5, 0.2, 0, 4.8, 39.6, 99); } }
    paint("trim") difference() { fbox(-W7, -W7, E - 0.5, UP + 34 + W7 + 11, 40 + 2 * W7, 0.55); fbox(-0.05, -0.05, 0, UP + 0.1, 40.1, 99); fbox(UP - 1, -0.05, 0, 35.05, 40.1, 99); }
    paint("trim") difference() { fbox(-1.8, -1.8, 16.9, UP + 3.6, 43.6, 0.55); fbox(0.4, 0.4, 0, UP - 0.8, 39.2, 99); }
    wall_paint(2) for (y = [0, 39.4]) fbox(UP - 0.8, y, 10, 34.8, 0.6, 3.6);
    paint("trim") for (x = [4 : 9.2 : 94], s = [0, 1]) if (x < 58 || x > 64) translate([ft(x), s ? ft(40) : 0, ft(E - 3.3)]) rotate([0, 0, s ? 0 : 180]) scale([1.6, 1, 1]) bracket(5.6, 2.8);
    paint("trim") for (y = [4, 36]) translate([0, ft(y), ft(E - 3.3)]) rotate([0, 0, 90]) scale([1.6, 1, 1]) bracket(5.6, 2.8);
    paint("trim") for (y = [2, 14, 26, 38]) fbox(UP + 34 + 9.6, y - 0.4, 0, 0.8, 0.8, E - 0.4);
    paint("brick") fbox(47, 27, 20, 2.6, 2.6, 13); paint("stone") fbox(46.7, 26.7, 32.6, 3.2, 3.2, 0.6);
    // dormer over the track side
    g_at(34, 41.5, 1) { g_cross(6, 18.6, 24.6, 4.8, 14.2, 18.7, 14, 2, 1.2); for (k = [-2.7, 0, 2.7]) translate([ft(k), 0.02, 0]) rotate([90, 0, 180]) window(1.9, 3, 15.2); } }
// bow windows of the waiting room, copper roofs
module bow(x, s) translate([ft(x), s ? ft(40) : 0, 0]) mirror([0, s ? 0 : 1, 0]) intersection() { translate([-ft(9), 0, 0]) cube(ft(18)); union() { paint("stone") translate([0, 0, ft(0.2)]) cylinder(r = ft(4.4), h = ft(1.9), $fn = 40);
    paint("brick") { translate([0, 0, ft(0.5)]) cylinder(r = ft(4.2), h = ft(2.6), $fn = 40); translate([0, 0, ft(8.9)]) cylinder(r = ft(4.2), h = ft(0.7), $fn = 40); for (a = [0 : 36 : 180]) rotate(a) translate([ft(3.7), -ft(0.4), ft(3)]) cube([ft(0.5), ft(0.8), ft(6)]); }
    paint("glass") translate([0, 0, ft(3)]) difference() { cylinder(r = ft(3.95), h = ft(6), $fn = 40); translate([0, 0, -1]) cylinder(r = ft(3.85), h = ft(9), $fn = 40); }
    paint("sash") for (z = [3.1, 5.9, 8.6]) translate([0, 0, ft(z)]) difference() { cylinder(r = ft(4.02), h = ft(0.2), $fn = 40); translate([0, 0, -1]) cylinder(r = ft(3.7), h = ft(2), $fn = 40); }
    paint("doors") translate([0, 0, ft(9.5)]) cylinder(r1 = ft(4.6), r2 = ft(3.6), h = ft(0.5), $fn = 40); } }
bow(9, 1); bow(9, 0);
// clock tower and main entrance at the east end
TX = -9.5; TY = 14; TW = 12; T = [TX, TW, TY, TW]; ZE = 52;
module arch(w, z, d) { translate([-ft(w / 2), 0, -ft(d)]) cube([ft(w), ft(z), ft(d + 1)]); translate([0, ft(z), -ft(d)]) cylinder(r = ft(w / 2), h = ft(d + 1), $fn = 40); }
if (DEPOT_ROOF || DEPOT_INTERIOR) { top = DEPOT_ROOF ? ZE : 14;
    difference() { union() { paint("brick") difference() { fbox(TX, TY, 8, TW, TW, top - 8); tcut(); } paint("stone") difference() { union() { fbox(TX - 0.3, TY - 0.3, 0, TW + 0.6, TW + 0.6, 8); fbox(TX - 0.5, TY - 0.5, 7.6, TW + 1, TW + 1, 0.6); } tcut(); } } }
    paint("stone") on_face(T, TY + TW / 2, 2) difference() { translate([0, ft(8), 0]) intersection() { cylinder(r = ft(4.1), h = ft(0.35), $fn = 40); translate([-ft(6), 0, 0]) cube(ft(12)); } arch(5.6, 8, 1); }
    if (DEPOT_ROOF) { paint("stone") for (r = [[36.6, 0.5, 0.35], [47.6, 0.6, 0.4], [50.4, 0.8, 0.7], [51.2, 0.8, 1.2]]) fbox(TX - r[2], TY - r[2], r[0], TW + 2 * r[2], TW + 2 * r[2], r[1]);
        for (s = [0 : 3]) on_face(T, (s < 2 ? TX : TY) + TW / 2, s) { // clock dial 5 1/2 ft across, narrow windows below it
            paint("stone") difference() { translate([-ft(3.9), ft(38.6), 0]) cube([ft(7.8), ft(7.8), ft(0.25)]); translate([0, ft(42.5), -1]) cylinder(r = ft(2.75), h = ft(1), $fn = 48); }
            paint("walls") translate([0, ft(42.5), 0]) cylinder(r = ft(2.75), h = ft(0.12), $fn = 48);
            paint("sash") translate([0, ft(42.5), 0]) { difference() { cylinder(r = ft(2.95), h = ft(0.35), $fn = 48); translate([0, 0, -1]) cylinder(r = ft(2.7), h = ft(2), $fn = 48); } for (a = [0 : 30 : 330]) rotate(a) translate([-ft(0.1), ft(1.95), 0]) cube([ft(0.2), ft(0.55), ft(0.17)]);
                rotate(-187.5 ) translate([-ft(0.11), -ft(0.3), 0]) cube([ft(0.22), ft(1.7), ft(0.22)]); rotate(-90) translate([-ft(0.09), -ft(0.4), 0]) cube([ft(0.18), ft(2.5), ft(0.24)]); }
            for (z = [30, 17.8]) if (s != 3 || z > 25) window(1.5, z > 25 ? 4 : 3.4, z); }
        paint("roof") hull() { fbox(TX - 2, TY - 2, ZE, TW + 4, TW + 4, 0.5); fbox(TX - 0.6, TY - 0.6, ZE + 1.7, TW + 1.2, TW + 1.2, 0.1); }
        paint("roof") hull() { fbox(TX - 0.6, TY - 0.6, ZE + 1.7, TW + 1.2, TW + 1.2, 0.1); fbox(TX + TW / 2 - 0.15, TY + TW / 2 - 0.15, 66, 0.3, 0.3, 0.1); }
        paint("trim") translate([ft(TX + TW / 2), ft(TY + TW / 2), ft(65.6)]) { cylinder(r1 = ft(0.3), r2 = ft(0.06), h = ft(4), $fn = 12); translate([0, 0, ft(1)]) sphere(ft(0.45), $fn = 16); } }
    paint("doors") fbox(TX + 9.2, TY + 3, FLOOR, 0.3, 6, 7.6); paint("glass") fbox(TX + 9.15, TY + 3, 8.4, 0.2, 6, 2); }
module tcut() { fbox(TX + 2, TY + 2, FLOOR, TW - 4, TW - 4, 99); on_face(T, TY + TW / 2, 2) arch(5.6, 8, 3); for (s = [0 : 3], z = [30, 17.8]) if (s != 3 || z > 25) on_face(T, (s < 2 ? TX : TY) + TW / 2, s) translate([-ft(0.75), ft(z), -ft(2.5)]) cube([ft(1.5), ft(z > 25 ? 4 : 3.4), ft(4)]); }
