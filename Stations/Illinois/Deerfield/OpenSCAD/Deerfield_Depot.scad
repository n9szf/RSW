// =====================================================================
//  MILWAUKEE ROAD - DEERFIELD, IL DEPOT, AS REBUILT IN 1918
//  Rib Side Works.  REV 3, 23 Dec 2026.  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.
//  Plan: "Passenger Station, Deerfield, Ill., built in 1918", drawing B, 14 April 1919, album sheet 101 (MPL MilwRoad 6272, private reference).
//  Rev 2 (the first depot, from the 1902 drawing, MPL 6310) is kept as Notes/Deerfield_Depot_1902_rev2.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  STATED on the drawing: 124 ft 1 in over all, 101 ft 11 in enclosed, 22 ft 2 in pavilion, 24 ft wide, room sizes, asphalt shingles,
//  4 in lap siding over V-ceiling.  Openings, roof and chimneys are scaled from the elevations (within about half a foot).
//  ESTIMATE: colours (from the depot as it is today), flat ground (the drawing has it falling away on the town side and north end),
//  siding drawn plain, furniture other than benches, closets and boiler.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms, doors and benches from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town (west) side, track (east) side +y, feet;
//  low x is the north / baggage end, the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BODY = "#E6DCC0";
COL_TRIM = "#232323";
COL_ROOF = "#3E3C3A";
COL_SASH = "#232323";
FLOOR = 1;  WAIN = 2.8;                 // floor and belt course from the elevation
BLEN = 101.92; ALEN = 124.08; WID = 24; // enclosed length, length with the pavilion, width
PLATE = 13; OV = 6.5; HEAD = 11.1;      // underside of the eave, overhang, top of windows and transoms

// ---- parts of the shared builder replaced here (this file only) ----
function bay_top(B, plate) = PLATE;                      // the station draws its own roof: stop the bay at the soffit
function bay_low(top)  = 4.35;
function bay_rows(top) = [[4.06, 7]];
function bay_list(w, d) = concat([[0, d, 180, 3.2]], [for (k = [-1, 1]) [k * (w / 2 - 0.35 * d), d / 2, 180 - k * atan(1 / 0.7), 2]]);   // one window in the front, one each side
module window(w, h, sill) translate([-ft(w) / 2, ft(sill), 0]) {
    paint("glass") cube([ft(w), ft(h), ft(0.08)]);
    paint("sash") {
        translate([-ft(0.35), -ft(0.3), 0]) cube([ft(w + 0.7), ft(0.3), ft(0.35)]);
        translate([-ft(0.35), ft(h), 0]) cube([ft(w + 0.7), ft(0.35), ft(0.3)]);
        for (x = [-0.3, w]) translate([ft(x), 0, 0]) cube([ft(0.3), ft(h), ft(0.25)]);
        if (h > 3.5) {                                   // double hung, three lights over one
            translate([0, ft(h / 2 - 0.08), 0]) cube([ft(w), ft(0.16), ft(0.2)]);
            for (i = [1, 2]) translate([ft(w * i / 3 - 0.05), ft(h / 2), 0]) cube([ft(0.1), ft(h / 2), ft(0.16)]);
        } else if (w > 4) for (i = [1 : 3]) translate([ft(w * i / 4 - 0.05), 0, 0]) cube([ft(0.1), ft(h), ft(0.16)]);   // high four-light window
    }
}
module door(w, h, type) translate([-ft(w) / 2, ft(FLOOR), 0]) {       // tall transom, panels as drawn
    t = HEAD - FLOOR - h - 0.3;  n = type == 1 ? 4 : 3;
    paint("doors") cube([ft(w), ft(h), ft(0.2)]);
    paint("trim") {
        for (x = [-0.35, w]) translate([ft(x), 0, 0]) cube([ft(0.35), ft(h + t + 0.3), ft(0.32)]);
        for (z = [h, h + t + 0.3]) translate([-ft(0.35), ft(z), 0]) cube([ft(w + 0.7), ft(0.3), ft(0.35)]);
        for (i = [1 : n - 1]) translate([ft(w * i / n - 0.05), ft(h + 0.3), 0]) cube([ft(0.1), ft(t), ft(0.16)]);
    }
    paint("glass") translate([0, ft(h + 0.3), 0]) cube([ft(w), ft(t), ft(0.08)]);
    if (type == 1) paint("trim") for (i = [0 : 2], z = [[0.7, 2.5], [3.7, 3.1]]) translate([ft(w * (i + 0.5) / 3 - 0.6), ft(z[0]), 0]) cube([ft(1.2), ft(z[1]), ft(0.26)]);
    else { paint("glass") translate([ft(0.55), ft(3), 0]) cube([ft(w - 1.1), ft(3.7), ft(0.26)]);
           paint("trim") for (i = [0, 1]) translate([ft(0.45 + i * (w - 0.7) / 2), ft(0.7), 0]) cube([ft((w - 1.1) / 2), ft(1.8), ft(0.26)]); }
}

// ---- rooms from the plan ----
module wallx(x0, x1, y, gaps = []) paint("stucco") difference() {     // partition along the track; gaps = [from, width, sill, top]
    fbox(x0, y - 0.2, FLOOR, x1 - x0, 0.4, PLATE - FLOOR - 0.4);
    for (g = gaps) fbox(g[0], y - 0.5, FLOOR + g[2] - (g[2] == 0 ? 0.1 : 0), g[1], 1, g[3] - g[2]); }
module wally(x, y0, y1, gaps = []) paint("stucco") difference() {     // partition across the building
    fbox(x - 0.2, y0, FLOOR, 0.4, y1 - y0, PLATE - FLOOR - 0.4);
    for (g = gaps) fbox(x - 0.5, g[0], FLOOR + g[2] - (g[2] == 0 ? 0.1 : 0), 1, g[1], g[3] - g[2]); }
module benchy(x, y, l, back) paint("doors") { fbox(x, y, FLOOR, 1.5, l, 1.4); fbox(back ? x + 1.3 : x, y, FLOOR, 0.2, l, 3); }
module interior(B, rooms = []) {
    yi = WALL; yt = WID - WALL;
    wally(72.2, WID - 9.9, yt);  wallx(65.2, 72.4, WID - 9.9);  wally(65.2, WID - 12.8, WID - 9.7);          // ticket office
    wallx(50, 65.4, WID - 12.8, [[55.6, 4, 3.4, 7]]);  wally(50.2, WID - 12.8, yt, [[WID - 7, 3, 0, 7]]);
    paint("doors") fbox(55.2, WID - 13.6, FLOOR + 3.3, 4.8, 1.8, 0.15);                                      // ticket shelf
    wallx(50, 65.4, 4.4, [[50.8, 2.4, 0, 7], [62.2, 2.4, 0, 7]]);  for (x = [50.2, 57.8, 65.2]) wally(x, yi, 4.6);   // two toilets off the passage
    paint("stone") for (x = [55.6, 58.8]) { fbox(x, 1, FLOOR, 1.3, 1.6, 1.4); fbox(x, yi, FLOOR + 1.4, 1.3, 0.6, 1.4); }
    wally(34.6, yi, yt, [[1.2, 3, 0, 7]]);  wally(23.7, yi, yt, [[1.2, 3, 0, 7]]);                          // smoking room | boiler and coal | baggage
    wallx(23.7, 34.6, WID - 8.8, [[24.6, 3, 0, 7]]);
    bench(80.7, yi, 16.8, 0);  bench(80.7, yt - 1.5, 16.8, 1);                                              // general waiting room
    bench(77.8, 11, 18.4, 0) ; bench(77.8, 9.5, 18.4, 1);
    for (y = [2.8, 14.4]) benchy(BLEN - WALL - 1.5, y, 7, 1);
    benchy(42.5, 4, 14.5, 0);  benchy(41, 4, 14.5, 1);                                                      // smoking room
    paint("trim") { translate([ft(29.8), ft(7.5), ft(FLOOR)]) cylinder(r = ft(1.7), h = ft(5), $fn = 32);    // boiler, smoke pipe to the chimney
                    translate([ft(29.8), ft(7.5), ft(FLOOR + 4.4)]) rotate([0, 90, atan2(4.5, 3.4)]) cylinder(r = ft(0.35), h = ft(5.2), $fn = 16);
                    fbox(24.3, WID - 7, FLOOR, 9.6, 0.3, 3.5); }                                             // coal bin front
    paint("trim") { fbox(51, 20, FLOOR, 2.2, 2.2, 3.2);  fbox(13, 9, FLOOR, 4, 5, 0.3); fbox(16.6, 9, FLOOR, 0.4, 0.4, 4.5); }   // safe, baggage scale
    paint("doors") { fbox(54.6, 21.4, FLOOR, 5, 2.2, 2.6); fbox(56.4, 18.8, FLOOR, 1.5, 1.5, 1.6);           // agent's desk and chair
                     fbox(66, 15, FLOOR, 5.5, 1.2, 6.5);                                                    // ticket case
                     for (i = [0 : 2]) fbox(1.5, 7 + i * 3.6, FLOOR, 2.6, 3, 2 + (i % 2)); fbox(5, 9.5, FLOOR + 1, 7, 3, 0.4); fbox(5, 9.5, FLOOR, 0.4, 3, 1); fbox(11.6, 9.5, FLOOR, 0.4, 3, 1); }
}

// ---- roof: a low hip over everything, a high steep hip over the middle, flared where they meet ----
module lay(o0, o1, z, x0, x1, t = 0.5) fbox(x0 - o0, WID / 2 - o1, z, x1 - x0 + 2 * o0, 2 * o1, t);
if (DEPOT_ROOF) {
    LR0 = 11.8; LR1 = 114.4; HR0 = 36.1; HR1 = 91.9;     // ends of the low and high ridges
    paint("roof") {
        hull() { fbox(-OV, -OV, PLATE + 0.5, ALEN + 2 * OV, WID + 2 * OV, 0.5); fbox(LR0, WID / 2 - 0.05, 21.9, LR1 - LR0, 0.1, 0.5); }
        hull() { lay(0, 0.05, 27.6, HR0, HR1); lay(10, 10, 17.6, HR0, HR1); }
        hull() { lay(10, 10, 17.6, HR0, HR1); lay(13.5, 13.5, 15.4, HR0, HR1); }
        fbox(LR0, WID / 2 - 0.25, 22.2, LR1 - LR0, 0.5, 0.45); fbox(HR0, WID / 2 - 0.25, 27.9, HR1 - HR0, 0.5, 0.45);
    }
    paint("trim") {
        fbox(-OV, -OV, PLATE, ALEN + 2 * OV, WID + 2 * OV, 0.55);                                             // boxed eave
        for (i = [0 : 15], s = [0, 1]) translate([ft(1.2 + i * 8.1), s ? ft(WID) : 0, ft(PLATE - 1)]) rotate([0, 0, s ? 0 : 180]) bracket(OV * 0.85, 1);
        for (y = [2, 8.7, 15.3, 22], s = [0, 1]) translate([s ? ft(ALEN) : 0, ft(y), ft(PLATE - 1)]) rotate([0, 0, s ? -90 : 90]) bracket(OV * 0.85, 1);
    }
}
for (c = [[63.2, 32.5], [33.2, 32.3]]) paint("chimney") {                                                    // ticket office and boiler room chimneys
    top = DEPOT_ROOF ? c[1] : PLATE - 0.5;
    fbox(c[0] - 1.3, 10.6, FLOOR, 2.6, 2.6, top - FLOOR); if (DEPOT_ROOF) { fbox(c[0] - 1.6, 10.3, top - 1, 3.2, 3.2, 1); fbox(c[0] - 1.45, 10.45, top - 1.5, 2.9, 2.9, 0.5); } }

// ---- frieze band over the openings ----
paint("trim") difference() { fbox(-0.12, -0.12, 11.45, BLEN + 0.24, WID + 0.24, 0.48); fbox(0.1, 0.1, 11, BLEN - 0.2, WID - 0.2, 2);
    fbox(57.08 - 5.8, WID - 1, 11, 11.6, 2, 2); }          // cut away behind the bay

// ---- pavilion: three posts on an L-shaped base at each outer corner, one against each corner of the building ----
module post(x, y) { paint("trim") { fbox(x, y, 3.9, 1.1, 1.1, 7.3); fbox(x - 0.15, y - 0.15, 10.3, 1.4, 1.4, 0.8); fbox(x - 0.1, y - 0.1, 3.9, 1.3, 1.3, 0.3); } }
module base(x, y, l, w) { paint("walls") fbox(x, y, 0, l, w, 3.6); paint("trim") { fbox(x - 0.2, y - 0.2, 3.55, l + 0.4, w + 0.4, 0.35); fbox(x - 0.12, y - 0.12, 0.45, l + 0.24, w + 0.24, 0.4); } }
for (s = [0, 1]) translate([0, s ? ft(WID) : 0, 0]) mirror([0, s, 0]) {
    base(ALEN - 3.5, 0, 3.5, 1.5); base(ALEN - 1.5, 1.4, 1.5, 2.1);
    post(ALEN - 1.3, 0.2); post(ALEN - 3.3, 0.2); post(ALEN - 1.3, 2.2);
    base(BLEN + 0.2, 0, 1.5, 1.5); post(BLEN + 0.4, 0.2);
    paint("trim") fbox(BLEN, 0.2, 11.1, ALEN - BLEN - 0.2, 1.1, PLATE - 11.1 + 0.02);
}
paint("trim") fbox(ALEN - 1.3, 0.2, 11.1, 1.1, WID - 0.4, PLATE - 11.1 + 0.02);
paint("platform") { fbox(BLEN, -0.5, 0, ALEN - BLEN + 0.5, WID + 0.6, 0.4); fbox(-6, -8, 0, 31, 8, 0.4); fbox(-6, 0, 0, 6, WID, 0.4); }   // pavilion floor, baggage deck
paint("foundation") { fbox(70.6, -2.6, 0, 6.6, 2.5, 0.5); for (x = [74.5, 42.6]) fbox(x - 3.2, WID, 0.3, 6.4, 2, 0.4); }          // door steps

// ---- name boards: bay and both ends ----
module sign(w) { paint("trim") translate([-ft(w / 2), 0, 0]) cube([ft(w), ft(1.15), ft(0.2)]);
    paint("stucco") translate([0, ft(0.57), ft(0.18)]) linear_extrude(ft(0.1)) text("DEERFIELD", size = ft(0.62), halign = "center", valign = "center", spacing = 1.15); }
translate([ft(57.1), ft(WID + 4) + ft(0.02), ft(11.6)]) rotate([90, 0, 180]) sign(6.9);
translate([ft(BLEN + 0.13), ft(12), ft(11.5)]) rotate([90, 0, 90]) sign(7.3);
translate([-ft(0.13), ft(12), ft(11.6)]) rotate([90, 0, -90]) sign(7.3);

// windows [x, side, w, h, sill], doors [x, side, w, h, type]
function T(d) = ALEN - d;                // d = distance from the pavilion end, as the track elevation is drawn
depot(blocks = [[0, BLEN, 0, WID, PLATE, 0, 5, 0, 0]],
      wins   = concat([for (d = [28.6, 32.05, 35.5]) [T(d), 1, 2.8, 7, 4.06]], [for (d = [44, 55.3, 77.5, 85.5]) [T(d), 1, 3, 7, 4.06]],
                      [[T(95.2), 1, 3.3, 3, 6.3]],
                      [for (x = [36.05, 39.5, 42.95]) [x, 0, 2.8, 7, 4.06]], [for (x = [88.45, 91.9, 95.35]) [x, 0, 2.8, 7, 4.06]],
                      [[28.1, 0, 4.7, 2.7, 8.4], [53.3, 0, 3, 4.4, 6.7], [61.3, 0, 3, 4.4, 6.7], [70.3, 0, 3, 7, 4.06], [77.6, 0, 3, 7, 4.06]],
                      [[5.8, 3, 2.9, 7, 4.06], [17.9, 3, 2.9, 7, 4.06], [12, 2, 6, 2.7, 8.4]]),
      doors  = [[T(49.6), 1, 3, 7.3, 0], [T(81.5), 1, 3, 7.3, 0], [T(111.5), 1, 6, 7.3, 1], [73.9, 0, 3, 7.3, 0], [12.5, 0, 6, 7.3, 1]],
      bays   = [[T(67), 1, 12.8, 4]],
      plat   = [-8, 140, 14, 0.4],
      rooms  = [[0, BLEN, 6]]);
