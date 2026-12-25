// =====================================================================
//  MILWAUKEE ROAD - NORTH AVENUE STATION, MILWAUKEE, WIS. (Station Ave and the tracks, one block north of North Ave)
//  Rib Side Works, 24 Dec 2026.  First model.
//  EVIDENCE: Sanborn fire insurance map of Milwaukee, 1910, vol. 2, sheet 171 (UWM Libraries), scaled: walls 81 x 17.3 ft, eaves 6.8 ft out all round with
//   clipped corners, office bay 15 x 3 ft, two small entry rooms on the street side.  One photograph of about 1920 (via Karl Bandow, on Pinterest): track side and south end.
//  Heights and the track-side openings come from matching the photograph to the map: eave 12 ft, ridge 28 ft, turret tip 36 ft.
//  ESTIMATE: street side, north end and the openings near it, second window of the south end, rooms.  Default gray (no colour photograph).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
DEPOT_BRACKETS = false; WAIN = -0.3; FLOOR = 0.8;
LEN = 81; WID = 17.3; PLATE = 11.6; OV = 6.8; RIDGE = 27.6; TX = 34; TY = 16; TA = 3.7;
BH = [7.4, 2.8, 3];                    // bay: half width at the wall, half width of the front, depth
function bay_top(B, plate) = PLATE;
module window(w, h, sill) translate([-ft(w) / 2, ft(sill), 0]) {          // upper sash edged with small panes
    paint("glass") cube([ft(w), ft(h), ft(0.08)]);
    paint("sash") { translate([-ft(0.4), -ft(0.3), 0]) cube([ft(w + 0.8), ft(0.3), ft(0.4)]); translate([-ft(0.4), ft(h), 0]) cube([ft(w + 0.8), ft(0.45), ft(0.32)]);
        for (x = [-0.35, w]) translate([ft(x), 0, 0]) cube([ft(0.35), ft(h), ft(0.25)]);
        if (h > 2.6) { translate([0, ft(h / 2 - 0.09), 0]) cube([ft(w), ft(0.18), ft(0.2)]); q = 0.5; z0 = h / 2; n = floor(w / q + 0.2); m = floor(h / 2 / q);
            for (x = [q, w - q]) translate([ft(x - 0.04), ft(z0), 0]) cube([ft(0.08), ft(h / 2), ft(0.15)]); for (z = [z0 + q, h - q]) translate([0, ft(z - 0.04), 0]) cube([ft(w), ft(0.08), ft(0.15)]);
            for (i = [1 : m - 1], s = [0, w - q]) translate([ft(s), ft(z0 + i * h / 2 / m - 0.03), 0]) cube([ft(q), ft(0.06), ft(0.14)]);
            for (i = [1 : n - 1], s = [z0, h - q]) translate([ft(i * w / n - 0.03), ft(s), 0]) cube([ft(0.06), ft(q), ft(0.14)]); } } }
module bay(B, x, side, w, d, plate, sid) translate([ft(x), ft(WID), 0]) bay_body();
module bay_body() {
    a = atan2(BH[2], BH[0] - BH[1]);
    module shape(g = 0) offset(delta = ft(g)) polygon([for (p = [[-BH[0], 0], [BH[0], 0], [BH[1], BH[2]], [-BH[1], BH[2]]]) [ft(p[0]), ft(p[1])]]);
    module room() offset(delta = -ft(0.45)) polygon([for (p = [[-BH[0], -2], [BH[0], -2], [BH[0], 0], [BH[1], BH[2]], [-BH[1], BH[2]], [-BH[0], 0]]) [ft(p[0]), ft(p[1])]]);
    module faces() { translate([0, ft(BH[2]), 0]) rotate([90, 0, 180]) children(0);
        for (k = [-1, 1]) translate([ft(k * (BH[0] + BH[1]) / 2), ft(BH[2] / 2), 0]) rotate([90, 0, 180 - k * a]) children(1); }
    module hole(w) translate([-ft(w / 2), ft(4.2), -ft(0.8)]) cube([ft(w), ft(4.9), ft(1)]);
    paint("walls") difference() {
        translate([0, 0, ft(0.5)]) linear_extrude(ft(PLATE - 0.5)) shape();
        translate([0, 0, ft(FLOOR)]) linear_extrude(ft(PLATE - FLOOR + (DEPOT_ROOF ? -0.3 : 1))) room();
        faces() { hole(3); hole(2.6); } }
    paint("doors") translate([0, 0, ft(FLOOR - 0.05)]) linear_extrude(ft(0.07)) intersection() { room(); translate([-ft(8), -ft(WALL)]) square([ft(16), ft(6)]); }
    faces() { translate([0, 0, 0.01]) window(3, 4.9, 4.2); translate([0, 0, 0.01]) window(2.6, 4.9, 4.2); }
    paint("trim") intersection() { union() {
            for (z = [[0.5, 0.4], [3.7, 0.3]]) translate([0, 0, ft(z[0])]) linear_extrude(ft(z[1])) difference() { shape(0.12); shape(-0.1); }
            for (k = [-1, 1]) translate([ft(k * BH[1]), ft(BH[2]), ft(0.5)]) linear_extrude(ft(PLATE - 0.5)) circle(r = ft(0.22), $fn = 8); }
        translate([-ft(8), 0, 0]) cube([ft(16), ft(8), ft(20)]); }
}


WH = 4.9; WS = 4.2;
wins = concat([for (x = [4.3, 13.6, 55, 64.3]) [x, 1, 3, WH, WS]], [for (x = [6, 13.5, 32, 38, 55, 63]) [x, 0, 3, WH, WS]], [for (y = [4.6, 12.8]) [y, 2, 3, WH, WS]], [for (y = [4.6, 12.8]) [y, 3, 3, WH, WS]]);
doors = [[22.4, 1, 3.4, 8, 0], [46.4, 1, 3.4, 8, 0], [73, 1, 5.6, 8, 1], [23.1, 0, 3.4, 8, 0], [45.4, 0, 3.2, 8, 0], [73, 0, 5.6, 8, 1]];
B0 = [0, LEN, 0, WID, PLATE, 0, 5, 0, 0];
depot(blocks = [B0], wins = wins, doors = doors, bays = [[TX, 1, 14.8, 3]], chims = [], plat = [-20, 125, 16, 0.4], main = 0, rooms = [[0, 26, 0], [26, 16, 1], [42, 22, 4], [64, 15.1, 2]]);
paint("foundation") for (x = [22.4, 46.4]) fbox(x - 2.6, WID, 0.1, 5.2, 1.8, 0.65);
paint("trim") { for (x = [-0.08, LEN - 0.42], y = [-0.08, WID - 0.42]) fbox(x, y, 0.5, 0.5, 0.5, PLATE - 0.5);      // corner boards
    on_face(B0, 18.3, 1) translate([-ft(1.9), ft(4.6), 0]) cube([ft(3.8), ft(4.1), ft(0.2)]); }                      // train board beside the door
paint("walls") on_face(B0, 18.3, 1) for (k = [-1.7, 0.1]) translate([ft(k), ft(4.85), ft(0.19)]) cube([ft(1.6), ft(3.6), ft(0.06)]);
// entry rooms on the street side, under the eaves
for (v = [[19.6, 7], [42.8, 5.2]]) { V = [v[0], v[1], -6.2, 6.2];
    paint("walls") difference() { fbox(v[0], -6.2, 0.5, v[1], 6.2, PLATE - 0.5); fbox(v[0] + 0.5, -5.7, FLOOR, v[1] - 1, 5.75, PLATE); on_face(V, v[0] + v[1] / 2, 0) translate([-ft(1.6), ft(FLOOR), -ft(1)]) cube([ft(3.2), ft(7.4), ft(2)]); }
    on_face(V, v[0] + v[1] / 2, 0) translate([0, 0, -ft(0.3)]) door(3.2, 7.2, 0); }
// ---- roof: steep hip, corners of the eaves clipped as on the map ----
module eaves(z, h, g = 0) translate([0, 0, ft(z)]) linear_extrude(ft(h)) offset(delta = ft(g)) polygon([for (p = [[-OV, 1.2], [1, -OV], [LEN - 1, -OV], [LEN + OV, 1.2], [LEN + OV, WID - 1.2], [LEN - 1, WID + OV], [1, WID + OV], [-OV, WID - 1.2]]) [ft(p[0]), ft(p[1])]]);
module oct(a, z, h) translate([ft(TX), ft(TY), ft(z)]) rotate(22.5) cylinder(r = ft(a / cos(22.5)), h = ft(h), $fn = 8);
CONE = [[6.5, 23], [5, 24.3], [0.2, 34.6]];
if (DEPOT_ROOF) {
    paint("roof") hull() { eaves(PLATE + 0.5, 0.2); fbox(8.65, WID / 2 - 0.05, RIDGE - 0.1, LEN - 17.3, 0.1, 0.1); }
    paint("trim") { eaves(PLATE, 0.52, 0.15);
        fbox(8.65, WID / 2 - 0.15, RIDGE - 0.15, LEN - 17.3, 0.3, 0.35); for (x = [9 : 1.5 : LEN - 10]) translate([ft(x + 0.4), ft(WID / 2 + 0.1), ft(RIDGE + 0.35)]) rotate([90, 0, 0]) cylinder(r = ft(0.4), h = ft(0.2), $fn = 16);     // cresting
        for (s = [0, 1], x = s ? [1, 9, 18, 50, 60, 69, 80] : [1, 10, 17, 30, 39, 51, 60, 69, 80]) translate([ft(x), s ? ft(WID) : 0, 0]) rotate(s ? 0 : 180) strut();
        for (e = [0, 1], y = [1, 8.65, 16.3]) translate([e ? ft(LEN) : 0, ft(y), 0]) rotate(e ? -90 : 90) strut(); }
    for (c = [25, 68]) { paint("brick") fbox(c - 1.1, WID / 2 - 1.1, RIDGE - 2.5, 2.2, 2.2, 6); paint("stone") fbox(c - 1.35, WID / 2 - 1.35, RIDGE + 3.5, 2.7, 2.7, 0.6); }
    // turret over the office bay
    paint("walls") oct(TA, 13, 10.2);
    paint("trim") { difference() { oct(TA + 0.14, 22.2, 0.7); oct(TA - 0.2, 22, 2); } oct(6.4, 22.75, 0.3); oct(0.4, 34.3, 0.4); oct(0.13, 34.5, 1.7); translate([ft(TX), ft(TY), ft(36)]) sphere(r = ft(0.35), $fn = 16); }
    paint("roof") for (i = [0, 1]) hull() { oct(CONE[i][0], CONE[i][1], 0.1); oct(CONE[i + 1][0], CONE[i + 1][1], 0.1); }
    for (w = [[0, 2, 3.6, 18], [45, 2, 1.1, 20.6], [-45, 2, 1.1, 20.6]]) translate([ft(TX), ft(TY), 0]) rotate(w[0]) translate([0, ft(TA) + 0.01, 0]) rotate([90, 0, 180]) window(w[1], w[2], w[3]);
    // name boards on the clipped corners and the ends
    for (e = [0, 1]) translate([ft(e ? LEN + 2.9 : -2.9), ft(WID + 2.8), ft(PLATE + 0.35)]) rotate(e ? -45 : 45) name();
}
module strut() { hull() { fbox(-0.15, 0, PLATE - 3, 0.3, 0.3, 0.5); fbox(-0.15, 3.4, PLATE - 0.3, 0.3, 0.5, 0.35); } fbox(-0.15, 0, PLATE - 3.4, 0.3, 0.3, 3.4); }
module name() rotate([90, 0, 180]) { paint("walls") translate([-ft(5), ft(0.5), 0]) cube([ft(10), ft(1.5), ft(0.3)]); paint("trim") translate([0, ft(0.86), ft(0.29)]) linear_extrude(ft(0.1)) resize([ft(9), ft(0.85)]) text("NORTH AVENUE", size = 10, font = ":style=Bold", halign = "center"); }
