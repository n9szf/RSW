// =====================================================================
//  MILWAUKEE ROAD - ROCKWELL CITY, IA DEPOT
//  Rib Side Works.  REV 3, 23 Dec 2026.  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan and photographs.
//  Plan: "24 x 64 Depot, as built at Rockwell City, Sac City and Storm Lake", J. U. Nettenstrom, 17 January 1900, album sheet 129 (MPL MilwRoad 6300, private reference).
//  Photographs: a colour slide with caboose 991950 on the track (flickr.com, Milwaukee Road days) and one of the building as a museum (trainweb.org); links in the README.
//  They show the baggage end and track side, the building turned end for end from the sheet, and no turret.
//  The version before is kept as Notes/Rockwell_City_Depot_rev2.scad.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  STATED on the drawing: 24 x 64 ft and the room sizes.  Openings, roof, gables, turret and chimneys are scaled from the elevations.
//  ESTIMATE: width, face and windows of the town-side gable (seen only from the side on the sheet), heights of the baggage room's town and end windows, town-side brackets, colours, loose furniture.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  The same station body is used for Rockwell City, Sac City and Storm Lake; only the switches differ.  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
AS_BUILT = true;       // true = as drawn in 1900; false = as in the later photographs: no turret, town-side gable or ridge cresting, dark band below the windows
REVERSED = true;       // built end for end the other way from the sheet: baggage room on the left seen from the track (photographs)
FLOOR = 1;  WAIN = -0.3;                // no belt course on the drawing (it is folded into the water table)
LEN = 64; WID = 24; PLATE = 11.4; OV = 7.3; HEAD = 9.8; RIDGE = 25.4;   // underside of the eave, overhang, top of windows and transoms, ridge
TX = 40.6; TY = 21.7; TA = 6.2;         // turret: centre and half width of the octagon (it stands on the office bay)

// ---- parts of the shared builder replaced here (this file only) ----
function bay_top(B, plate) = PLATE;
module window(w, h, sill) translate([-ft(w) / 2, ft(sill), 0]) {                 // double hung, two lights over two
    paint("glass") cube([ft(w), ft(h), ft(0.08)]);
    paint("sash") {
        translate([-ft(0.35), -ft(0.3), 0]) cube([ft(w + 0.7), ft(0.3), ft(0.4)]);
        translate([-ft(0.35), ft(h), 0]) cube([ft(w + 0.7), ft(0.4), ft(0.3)]);
        if (h > 3.5) translate([-ft(0.5), ft(h + 0.35), 0]) cube([ft(w + 1), ft(0.2), ft(0.45)]);
        for (x = [-0.3, w]) translate([ft(x), 0, 0]) cube([ft(0.3), ft(h), ft(0.25)]);
        if (h > 2.6) translate([0, ft(h / 2 - 0.08), 0]) cube([ft(w), ft(0.16), ft(0.2)]);
        n = w > 4 ? 4 : 2; for (i = [1 : n - 1]) translate([ft(w * i / n - 0.05), 0, 0]) cube([ft(0.1), ft(h), ft(0.16)]);
    }
}
module door(w, h, type) translate([-ft(w) / 2, ft(FLOOR), 0]) {                  // panelled doors under a transom
    t = HEAD - FLOOR - h - 0.3;  n = type == 1 ? 5 : 3;  c = type == 1 ? 3 : 2;
    paint("doors") cube([ft(w), ft(h), ft(0.2)]);
    paint("trim") {
        for (x = [-0.35, w]) translate([ft(x), 0, 0]) cube([ft(0.35), ft(h + t + 0.3), ft(0.32)]);
        for (z = [h, h + t + 0.3]) translate([-ft(0.35), ft(z), 0]) cube([ft(w + 0.7), ft(0.3), ft(0.35)]);
        for (i = [1 : n - 1]) translate([ft(w * i / n - 0.05), ft(h + 0.3), 0]) cube([ft(0.1), ft(t), ft(0.16)]);
        for (i = [0 : c - 1], z = [[0.6, 0.3 * h], [0.3 * h + 1.1, 0.7 * h - 1.7]]) translate([ft(w * (i + 0.5) / c - w / c * 0.33), ft(z[0]), 0]) cube([ft(w / c * 0.66), ft(z[1]), ft(0.26)]);
    }
    paint("glass") translate([0, ft(h + 0.3), 0]) cube([ft(w), ft(t), ft(0.08)]);
}
BH = [6.3, 2.65, 3.9];                                                           // bay: half width at the wall, half width of the front, depth
module bay(B, x, side, w, d, plate, sid) translate([ft(x), ft(WID), 0]) bay_body();
module bay_body() {
    a = atan2(BH[2], BH[0] - BH[1]);
    module shape(g = 0) offset(delta = ft(g)) polygon([for (p = [[-BH[0], 0], [BH[0], 0], [BH[1], BH[2]], [-BH[1], BH[2]]]) [ft(p[0]), ft(p[1])]]);
    module room() offset(delta = -ft(0.45)) polygon([for (p = [[-BH[0], -2], [BH[0], -2], [BH[0], 0], [BH[1], BH[2]], [-BH[1], BH[2]], [-BH[0], 0]]) [ft(p[0]), ft(p[1])]]);
    module faces() { translate([0, ft(BH[2]), 0]) rotate([90, 0, 180]) children(0);
        for (k = [-1, 1]) translate([ft(k * (BH[0] + BH[1]) / 2), ft(BH[2] / 2), 0]) rotate([90, 0, 180 - k * a]) children(1); }
    module hole(w) translate([-ft(w / 2), ft(3.75), -ft(0.8)]) cube([ft(w), ft(6.05), ft(1)]);
    paint("walls") difference() {
        translate([0, 0, ft(0.5)]) linear_extrude(ft(PLATE - 0.5)) shape();
        translate([0, 0, ft(FLOOR)]) linear_extrude(ft(PLATE - FLOOR + (DEPOT_ROOF ? -0.3 : 1))) room();
        faces() { hole(3); hole(2.2); } }
    paint("doors") translate([0, 0, ft(FLOOR - 0.05)]) linear_extrude(ft(0.07)) intersection() { room(); translate([-ft(8), -ft(WALL)]) square([ft(16), ft(6)]); }
    faces() { translate([0, 0, 0.01]) window(3, 6.05, 3.75); translate([0, 0, 0.01]) window(2.2, 6.05, 3.75); }
    paint("trim") intersection() { union() {
            for (z = [[0.5, 0.4], [3.05, 0.35]]) translate([0, 0, ft(z[0])]) linear_extrude(ft(z[1])) difference() { shape(0.12); shape(-0.1); }
            for (k = [-1, 1]) translate([ft(k * BH[1]), ft(BH[2]), ft(0.5)]) linear_extrude(ft(PLATE - 0.5)) circle(r = ft(0.22), $fn = 8); }
        translate([-ft(8), 0, 0]) cube([ft(16), ft(8), ft(20)]); }
}

// ---- rooms from the plan ----
module wally(x, y0, y1, gaps = []) paint("stucco") difference() {                 // partition across the building; gaps = [from, width, sill, top]
    fbox(x - 0.2, y0, FLOOR, 0.4, y1 - y0, PLATE - FLOOR - 0.4);
    for (g = gaps) fbox(x - 0.5, g[0], FLOOR + g[2] - (g[2] == 0 ? 0.1 : 0), 1, g[1], g[3] - g[2]); }
module interior(B, rooms = []) {
    yi = WALL; yt = WID - WALL;
    wally(46.65, yi, yt, [[1, 3, 0, 7]]);  wally(34.1, yi, yt, [[1, 3, 0, 7], [13.8, 2.5, 0, 6]]);  wally(17.1, yi, yt);        // passage along the town wall, stove opening
    paint("doors") { fbox(37, 4.2, FLOOR, 9.4, 2, 3.5);                                                   // ticket counter
        fbox(61.2, 4.5, FLOOR, 2, yt - 4.5, 1.4); fbox(63, 4.5, FLOOR, 0.2, yt - 4.5, 3);                  // long bench on the end wall, men's room
        fbox(38.2, 22.2, FLOOR, 4.8, 2.6, 2.6); fbox(39.8, 19.8, FLOOR, 1.5, 1.5, 1.6); }                  // agent's desk in the bay, chair
    bench(20, yi, 11, 0);  bench(18, yt - 1.5, 7.5, 1);                                                   // women's room (ESTIMATE)
    paint("trim") { translate([ft(34.1), ft(15), ft(FLOOR)]) cylinder(r = ft(1), h = ft(4), $fn = 24);     // stove serving the office and the women's room
        fbox(43.6, 19, FLOOR, 2.2, 2.2, 3.2); fbox(9, 9, FLOOR, 4, 5, 0.3); fbox(12.6, 9, FLOOR, 0.4, 0.4, 4.5); }   // safe, baggage scale
    paint("doors") { for (i = [0 : 3]) fbox(1.5, 3 + i * 4, FLOOR, 2.6, 3, 2 + (i % 2)); fbox(8, 17, FLOOR + 1, 7, 3, 0.4); fbox(8, 17, FLOOR, 0.4, 3, 1); fbox(14.6, 17, FLOOR, 0.4, 3, 1); }
}

// ---- roof: flared hip, with a gable standing up out of each end (and one on the town side) ----
module slab(e, o, z, t = 0.4) fbox(e, WID / 2 - o, z, LEN - 2 * e, 2 * o, t);
module along(l, p) rotate([90, 0, 90]) linear_extrude(ft(l)) polygon([for (q = p) [ft(q[0]), ft(q[1])]]);
module gable(l, back, box) {                                                      // drawn with its face towards -x, ridge on y = 0
    for (s = [-1, 1]) { paint("roof") along(l, [[0, RIDGE], [s * 6.9, RIDGE - 5.6], [s * 6.9, RIDGE - 6.05], [0, RIDGE - 0.45]]);
        paint("trim") translate([-ft(0.12), 0, 0]) along(0.25, [[0, RIDGE + 0.05], [s * 7, RIDGE - 5.63], [s * 7, RIDGE - 6.35], [0, RIDGE - 0.67]]); }   // barge boards
    paint("walls") translate([ft(back), 0, 0]) along(box, [[-3.9, 17], [3.9, 17], [3.9, RIDGE - 3.45], [0, RIDGE - 0.3], [-3.9, RIDGE - 3.45]]);
    paint("trim") for (z = [17.45, 21.15]) fbox(back - 0.15, -4, z, 0.4, 8, 0.35);
    for (k = [-1.65, 1.65]) translate([ft(back) - 0.01, ft(k), 0]) rotate([90, 0, -90]) window(2.5, 2.5, 18.2);
}
module crest(l) paint("trim") { fbox(0, -0.12, RIDGE - 0.1, l, 0.24, 0.4); for (i = [0 : floor(l / 1.6) - 1]) fbox(0.4 + i * 1.6, -0.1, RIDGE + 0.25, 1, 0.2, 0.35);
    translate([0, ft(0.13), ft(RIDGE + 0.35)]) rotate([90, 0, 0]) cylinder(r = ft(0.5), h = ft(0.26), $fn = 20); }
module oct(a, z, h) translate([ft(TX), ft(TY), ft(z)]) rotate(22.5) cylinder(r = ft(a / cos(22.5)), h = ft(h), $fn = 8);
CONE = [[8.7, 19.75], [7.4, 20.45], [5.3, 23], [3.4, 26.3], [1.45, 30.3], [0.25, 32.3]];     // bell-shaped turret roof: half width, height
module turret() {
    paint("walls") oct(TA, 12.3, 7.2);
    paint("trim") { difference() { oct(TA + 0.12, 18.6, 0.6); oct(TA - 0.2, 18, 2); }  oct(8.5, 19.25, 0.5);
        oct(1.65, 30.2, 0.25); oct(0.14, 32, 2); translate([ft(TX), ft(TY), ft(34.1)]) sphere(r = ft(0.35), $fn = 16); }
    paint("roof") { oct(8.7, 19.7, 0.3); for (i = [0 : len(CONE) - 2]) hull() { oct(CONE[i][0], CONE[i][1] + (i == 0 ? 0.2 : 0), 0.05); oct(CONE[i + 1][0], CONE[i + 1][1], 0.05); } }
    for (w = [[0, 2.8, 3.1, 14.4], [45, 2.2, 1.9, 16.2], [-45, 2.2, 1.9, 16.2]]) translate([ft(TX), ft(TY), 0]) rotate(w[0]) translate([0, ft(TA) + 0.01, 0]) rotate([90, 0, 180]) window(w[1], w[2], w[3]);
}
module strut() {                                                                 // eave bracket: post on the wall and a slanting brace, outward = +y
    fbox(-0.2, 0, 7, 0.4, 0.4, PLATE - 7 + 0.05); hull() { fbox(-0.15, 0.1, 8.2, 0.3, 0.3, 0.5); fbox(-0.15, 3.6, PLATE - 0.3, 0.3, 0.5, 0.35); } fbox(-0.15, 0, PLATE - 0.35, 0.3, 5.6, 0.4); }
module roofs() {
    paint("roof") { hull() { slab(-OV, WID / 2 + OV, 12); slab(3.2, 7.2, 19.4); }  hull() { slab(3.2, 7.2, 19.4); slab(11.2, 0.05, RIDGE - 0.5); } }
    paint("trim") { slab(-OV, WID / 2 + OV, PLATE, 0.65);
        for (x = [0.3, 14.75, 26.4, 54.2, 63.7]) translate([ft(x), ft(WID), 0]) strut();
        for (x = [0.3, 17, 33.8, 47, 63.7]) translate([ft(x), 0, 0]) rotate(180) strut();
        for (y = [0.3, 8.8, 15.3, 23.7], s = [0, 1]) translate([s ? ft(LEN) : 0, ft(y), 0]) rotate(s ? -90 : 90) strut(); }
    for (s = [0, 1]) translate([s ? ft(LEN) : 0, ft(WID / 2), 0]) mirror([s, 0, 0]) { gable(LEN / 2 + 0.01, 2.2, 9); if (AS_BUILT) crest(LEN / 2); }
    if (AS_BUILT) { translate([ft(TX), -ft(2.4), 0]) rotate(90) { gable(14.4, 2.4, 10); crest(14); }  turret(); }
}

// ---- later paint: a dark band below the windows (photographs of Sac City and Rockwell City) ----
module band() paint("trim") difference() {
    union() { fbox(-0.06, -0.06, 0.85, LEN + 0.12, WID + 0.12, 2.6);
        translate([ft(TX), ft(WID), ft(0.85)]) linear_extrude(ft(2.6)) offset(delta = ft(0.06)) polygon([for (p = [[-BH[0], 0], [BH[0], 0], [BH[1], BH[2]], [-BH[1], BH[2]]]) [ft(p[0]), ft(p[1])]]); }
    fbox(0.1, 0.1, 0, LEN - 0.2, WID - 0.2, 5);
    translate([ft(TX), ft(WID), 0]) linear_extrude(ft(5)) offset(delta = -ft(0.1)) polygon([for (p = [[-BH[0], -2], [BH[0], -2], [BH[0], 0], [BH[1], BH[2]], [-BH[1], BH[2]], [-BH[0], 0]]) [ft(p[0]), ft(p[1])]]);
    for (d = [[51.1, 3.2], [29.6, 3.2], [8.75, 5.9]]) fbox(d[0] - d[1] / 2 - 0.2, WID - 1, 0, d[1] + 0.4, 2, 5);
}

module station() {
if (DEPOT_ROOF) roofs();
if (!AS_BUILT) band();
for (c = [[46.1, 30.8], [16.7, 30.8]]) paint("chimney") {
    top = DEPOT_ROOF ? c[1] : PLATE - 0.5;
    fbox(c[0] - 0.95, 11, FLOOR, 1.9, 1.9, top - FLOOR); if (DEPOT_ROOF) { fbox(c[0] - 1.2, 10.75, top - 0.9, 2.4, 2.4, 0.9); fbox(c[0] - 1.05, 10.9, top - 1.5, 2.1, 2.1, 0.4); } }
paint("foundation") { for (x = [51.1, 29.6]) fbox(x - 2.9, WID, 0.3, 5.8, 1.4, 0.45); fbox(3.9, WID, 0.3, 9.7, 2, 0.45); }     // door sills and steps
// windows [x, side, w, h, sill], doors [x, side, w, h, type]; side 0 town, 1 track, 2 baggage end, 3 waiting room end
depot(blocks = [[0, LEN, 0, WID, PLATE, 0, 5, 0, 0]],
      wins   = concat([for (x = [59, 21.7]) [x, 1, 3, 6.05, 3.75]], [for (x = [59.4, 51.5, 42.7, 38.75, 29.8, 21.9]) [x, 0, 3, 6.05, 3.75]], [for (y = [6.4, 17.9]) [y, 3, 3, 6.05, 3.75]],
                      [[7.7, 0, 5.1, 2.3, 7.5], [11.7, 2, 5.1, 2.3, 7.5]]),
      doors  = [[51.1, 1, 3.2, 6.8, 0], [29.6, 1, 3.2, 6.8, 0], [8.75, 1, 5.9, 7, 1]],
      bays   = [[TX, 1, 12.6, 3.9]],
      plat   = [-8, 80, 14, 0.4],
      rooms  = [[0, LEN, 6]]);
}
if (REVERSED) translate([ft(LEN), 0, 0]) mirror([1, 0, 0]) station(); else station();
