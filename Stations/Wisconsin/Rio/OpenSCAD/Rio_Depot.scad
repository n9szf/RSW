// =====================================================================
//  MILWAUKEE ROAD - RIO, Wis. DEPOT
//  Rib Side Works, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: company plan, Album of Depot Plans sheet 84 (3 March 1916), checked against company photo MPL MilwRoad 7492.  Built: 1916.
//  KNOWN: 24 x 91 ft; every room size; bay 11 ft 4 in wide starting 19 ft 2 in from the end; stucco on a concrete base; gable roof with shed dormer over the bay; flat-roofed freight wing; brick chimneys, ventilator.
//  ESTIMATE: heights and window spacing (scaled from the elevation), colours, the town-side windows (placed from the floor plan), furniture.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  INTERIOR: DEPOT_ROOF = false to look in.  Shared builder ../../../_common/rsw_depot.scad (feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: no colour evidence. Stucco and trim are the RSW defaults
FLOOR = 1.2;  WAIN = 0;
L = 91;  W = 24;
PL = 16;  RISE = 0.58;  OV = 3.5;      // passenger end: wall plate, slope, eave
A = 43;                                // passenger part, then the flat-roofed freight wing
FR = 13;                               // flat roof level; the parapet goes on up to 15.3
BLKS  = [[0, A, 0, W, PL, RISE, 5, OV, 1], [A, L - A, 0, W, FR, 0, 5, 0, 1]];     // roofs drawn below
//        [x, side, w, h, sill, block]
W3 = [-1.9, 1.9];                      // three-sash windows: bars either side of the wide middle sash
WINS  = [[7.3, 1, 8.7, 7.1, 3.8], [39.2, 1, 3.4, 7.1, 3.8],                                       // track side
         [9.4, 0, 8.4, 7.1, 3.8], [21.8, 0, 2.6, 3, 7.9], [26.8, 0, 2.6, 3, 7.9], [34, 0, 3.4, 7.1, 3.8],   // town side
         [12, 2, 8.5, 7.1, 3.8],                                                                  // waiting-room end
         [49.6, 1, 5.6, 3, 8.2, 1], [65, 1, 5.6, 3, 8.2, 1], [63.5, 0, 5.6, 3, 8.2, 1], [12, 3, 6.2, 3, 8.2, 1]];
DOORS = [[16, 1, 3.2, 7.5, 0], [33.5, 1, 3.2, 7.5, 0],
         [80.5, 1, 6.3, 9.5, 1, 1], [80.5, 0, 6.3, 9.5, 1, 1],
         [9.2, 3, 3, 7, 0], [9.2, 2, 3, 7, 0, 1]];                                                 // smoking room to warm room
BX0 = 19.2;  BX1 = 30.5;  BD = 3;      // the bay, square-cornered, from the floor plan
DTOP = 18.4;                           // underside of the dormer roof at the bay front

// ---- helpers for this file ----
// x runs LEFT to RIGHT as seen from the track; the whole model is mirrored at the end to suit the builder.
module cut_openings(BL) {      // space for every window and door, to keep boards off them
    for (o = WINS)  on_face(BL[o[5] == undef ? 0 : o[5]], o[0], o[1]) translate([-ft(o[2] / 2 + 0.3), ft(o[4] - 0.35), -ft(1)]) cube([ft(o[2] + 0.6), ft(o[3] + 0.85), ft(2)]);
    for (o = DOORS) on_face(BL[o[5] == undef ? 0 : o[5]], o[0], o[1]) translate([-ft(o[2] / 2 + 0.35), 0, -ft(1)]) cube([ft(o[2] + 0.7), ft(FLOOR + o[3] + 1.6), ft(2)]);
}
module mullions(o, at) {       // upright bars that split a wide window into sashes: at = positions from its centre
    on_face(BLKS[o[5] == undef ? 0 : o[5]], o[0], o[1]) paint("sash") for (q = at) translate([ft(q - 0.2), ft(o[4]), 0]) cube([ft(0.4), ft(o[3]), ft(0.25)]);
}

module bay_and_dormer() {
    difference() {
        paint("stucco") { fbox(BX0, W - 0.3, 0.5, BX1 - BX0, BD + 0.3, 13.2);                      // the bay
            if (DEPOT_ROOF) translate([ft(BX0), 0, 0]) rotate([90, 0, 90]) linear_extrude(ft(BX1 - BX0))            // and the wall going on up into the dormer
                polygon([for (p = [[12.6, 22.6], [W + BD, DTOP], [W + BD, 13], [W, 15.9]]) [ft(p[0]), ft(p[1])]]); }
        fbox(BX0 + 0.5, W - 1, FLOOR, BX1 - BX0 - 1, BD + 0.5, 11.3);                               // hollow
        fbox((BX0 + BX1) / 2 - 4.3, W + 1, 3.8, 8.6, 4, 7.1);                                      // front windows
        for (x = [BX0 - 1, BX1 - 1]) fbox(x, W + 0.7, 3.8, 2, 1.6, 7.1);                           // side lights
    }
    F = [BLKS[0][0], BLKS[0][1], 0, W + BD, 0, 0, 5, 0, 1];                                         // a face for the windows to sit on
    on_face(F, (BX0 + BX1) / 2, 1) { window(8.6, 7.1, 3.8); if (DEPOT_ROOF) window(8.6, 2.5, 14.6);
        paint("sash") for (q = [-1.9, 1.9]) translate([ft(q - 0.2), ft(3.8), 0]) cube([ft(0.4), ft(7.1), ft(0.25)]);
        if (DEPOT_ROOF) paint("sash") for (q = [-1.6, 1.6]) translate([ft(q - 0.2), ft(14.6), 0]) cube([ft(0.4), ft(2.5), ft(0.25)]); }
    G = [BX0, BX1 - BX0, 0, W + BD, 0, 0, 5, 0, 1];
    for (s = [2, 3]) on_face(G, W + 1.5, s) window(1.6, 7.1, 3.8);
    paint("doors") fbox(BX0 + 0.5, W, FLOOR + 2.4, BX1 - BX0 - 1, 2.3, 0.2);                        // operator's table
    paint("doors") fbox(BX0 + 0.5, W - 0.8, FLOOR - 0.05, BX1 - BX0 - 1, BD + 0.3, 0.06);
    if (DEPOT_ROOF) {
        translate([ft(BX0 - 1.6), 0, 0]) rotate([90, 0, 90]) { paint("roof") linear_extrude(ft(BX1 - BX0 + 3.2))
                polygon([for (p = [[12.4, 22.9], [W + BD + 1.7, 18.1], [W + BD + 1.7, 18.6], [12.4, 23.5]]) [ft(p[0]), ft(p[1])]]); }
        paint("trim") fbox(BX0 - 1.6, W + BD + 1.5, 17.7, BX1 - BX0 + 3.2, 0.3, 0.7);
        paint("trim") fbox(BX0 - 1, W + BD, 13.2, BX1 - BX0 + 2, 0.9, 0.6);                          // the eave band carried round the bay
    }
}
module roofs() {
    if (DEPOT_ROOF) {
        roof(-2.8, A + 4.7, 0, W, PL, RISE, 1, OV);
        gable_ends(0, A, 0, W, PL, RISE, 1, 1);
        paint("roof") fbox(A, 0.3, FR, L - A - 0.3, W - 0.6, 0.4);
    }
    paint("stucco") difference() { fbox(A, 0, FR - 0.05, L - A, W, 1.8); fbox(A - 1, 0.7, FR - 1, L - A + 0.3, W - 1.4, 4); }
    paint("foundation") difference() { fbox(A, -0.15, FR + 1.75, L - A + 0.15, W + 0.3, 0.5); fbox(A - 1, 0.85, FR, L - A + 0.15, W - 1.7, 4); }   // concrete coping
}
module base() paint("foundation") for (b = BLKS) difference() { fbox(b[0] - (b[0] == 0 ? 0.2 : 0), -0.2, 0, b[1] + 0.2, W + 0.4, 1.1);
        fbox(b[0] - 1, 0.1, -1, b[1] + 2, W - 0.2, 4); for (o = DOORS) if (o[1] < 2) fbox(o[0] - o[2] / 2, o[1] == 1 ? W - 1 : -1, 0.9, o[2], 2, 1); }
module rooms_rio() {
    h = 12;  yi = W - WALL;
    paint("stucco") {
        difference() { union() { fbox(19.4, yi - 16.7, FLOOR, 0.4, 16.7, h); fbox(30.1, yi - 16.7, FLOOR, 0.4, 16.7, h); fbox(19.4, yi - 16.7, FLOOR, 11.1, 0.4, h); }   // ticket office
            fbox(23, yi - 17, FLOOR + 3.4, 4, 1, 3);  fbox(29.8, yi - 6, FLOOR, 1, 3, 7); }          // ticket window, office door
        fbox(26, WALL, FLOOR, 0.3, 4.4, 7);                                                           // screen between the benches
        difference() { fbox(53.6, WALL, FLOOR, 0.4, W - 2 * WALL, FR - FLOOR - 0.5); fbox(53.4, 18, FLOOR, 1, 4, 7); }   // warm room | freight room
        difference() { fbox(A + WALL, 7, FLOOR, 53.6 - A - WALL, 0.4, FR - FLOOR - 0.5); fbox(47, 6.5, FLOOR, 3, 2, 7); }   // coal room
    }
    paint("doors") {
        fbox(22.4, yi - 17.4, FLOOR + 3.3, 5.2, 1.6, 0.15);                                           // ticket shelf
        for (y = [2 : 2 : 20]) fbox(0.9, y, FLOOR, 1.6, 1.85, 1.5);                                    // seats along the end wall
        fbox(0.8, 2, FLOOR, 0.2, 19.8, 3);
        for (i = [0 : 6]) fbox(8.6, 4.8 + i * 2, FLOOR, 3.6, 1.85, 1.5);  fbox(10.3, 4.8, FLOOR, 0.2, 13.8, 3);   // double seats
        fbox(14.8, 0.8, FLOOR, 10.6, 1.6, 1.5);  fbox(26.6, 0.8, FLOOR, 5.4, 1.6, 1.5);                // seats on the town wall
        fbox(30.6, 11.4, FLOOR, 1.6, 7.6, 1.5);  fbox(40.6, 0.8, FLOOR, 1.6, 6.4, 1.5);  fbox(40.6, 11.6, FLOOR, 1.6, 11.4, 1.5);
        for (i = [0 : 3]) fbox(57 + i * 4, 1.4, FLOOR, 3, 2.6, 2 + (i % 2) * 0.8);                     // freight
    }
    paint("trim") { translate([ft(46.8), ft(11.6), ft(FLOOR)]) cylinder(r = ft(1.9), h = ft(5.5), $fn = 32);   // boiler
        fbox(75.8, 7.2, FLOOR, 6.8, 9.2, 0.3); }                                                       // scale
}
translate([ft(L), 0, 0]) mirror([1, 0, 0]) {
    depot(blocks = BLKS, wins = WINS, doors = DOORS, bays = [], chims = [[19.4, 12, 28], [42, 12, 28]], plat = [-8, 107, 14, 0.5], rooms = [[0, A, 6]]);
    for (i = [0, 2, 6]) mullions(WINS[i], W3);
    for (i = [7, 8, 9, 10]) mullions(WINS[i], [-1.4, 0, 1.4]);
    on_face(BLKS[0], 12, 2) if (DEPOT_ROOF) { window(5.6, 2.6, 15.2); paint("sash") for (q = [-1.4, 0, 1.4]) translate([ft(q - 0.1), ft(15.2), 0]) cube([ft(0.2), ft(2.6), ft(0.2)]); }
    bay_and_dormer();  roofs();  base();
    if (DEPOT_INTERIOR) rooms_rio();
    if (DEPOT_ROOF) paint("trim") { translate([ft(35.3), ft(12), ft(22)]) cylinder(d = ft(1.4), h = ft(2.6), $fn = 24); translate([ft(35.3), ft(12), ft(24.4)]) cylinder(d1 = ft(2.4), d2 = ft(1), h = ft(0.9), $fn = 24); }   // ventilator
}
