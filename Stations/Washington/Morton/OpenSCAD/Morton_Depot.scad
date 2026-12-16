// =====================================================================
//  MILWAUKEE ROAD - MORTON, WASH. DEPOT (Tacoma Eastern branch, built 1910)
//  Two-storey combination depot: freight room, office with operator's bay and
//  waiting room downstairs, agent's living rooms upstairs. Rib Side Works, 9 Dec 2026.
//
//  KNOWN (MPL MilwRoad 6318, C.M.&St.P. Puget Sound Lines drawing WB-1098,
//  "Morton Depot, Morton Wash. T.E. Branch, Plans, Section & Elevation", 25 Feb 1921,
//  drawn from notes from Anson's office. IN COPYRIGHT - used as reference only.)
//   INTERIOR = true (2026-12-16 backfill): rooms from WB-1098, fittings ESTIMATE; DEPOT_ROOF = false to look in.
//   - Outside 24'-0" x 52'-6". 1st floor: freight room 26'-9" (2" plank floor, 6'-0" x 6'-9"
//     sliding doors), office 11'-0" with a squared operator's bay 11'-0" wide on the track side,
//     waiting room 13'-11". Stair to the 2nd floor between freight room and office.
//   - 2nd floor full length: store room, hall, kitchen, dining room, sitting room, bed room.
//   - Section A-A: 1st storey 10'-0" ceiling, 2nd storey 8'-5" ceiling, ridge 26'-2" over the
//     floor, 2x6 rafters at 2'-0", eave overhang 4'-6", rake overhang 4'-0" (elevation).
//     1st storey 1/2 x 3-1/2 lap siding, 2nd storey and gables shingles, 1x8 belt between.
//   - 1st floor windows 8 lights 14x16; 2nd floor 4 lights 14x28; transoms over doors;
//     16 x 18 in brick chimney at the office / waiting room partition.
//   - Freight platform 10'-0" x 24'-0" across the freight end.
//   - Photos: Flickr Dan Haneckow 21 May 2000 (track side, before the move: whitewashed gray,
//     the bay runs up both storeys under the main eave); Mark Knoke (restored: red lap siding,
//     darker red shingles, white trim, MORTON board on the end wall).
//   - Moved 2005 from the Tubafor mill site to Fairhart Way (Google Earth Jul 2026 shows a
//     ~16 x 7.5 m building, matching 52'-6" x 24').
//  ESTIMATE (read off the drawing by scale, or not on it)
//   - floor 1'-9" above grade, wall plate 21 ft, pitch 8.2/12 (scaled from section A-A),
//     every window and door centre (scaled from plan and elevation to about +-1 ft), window
//     sizes, bay depth 3 ft, gable windows, freight door hoods, track platform, steps, sign place,
//     chimney height, ALL railroad-era colours. The restored end-wall balcony is not modelled.
//
//  x along the track, x = 0 FREIGHT end, y = 0 town side, track side +y, feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  ERA 1 = railroad era 1921-1980 (Milwaukee standard light gray / dark gray, ESTIMATE),
//  ERA 2 = restored 2005 on (red siding, dark red shingles, white trim, from photos).
//  PART: "all" (assembled, coloured) or a kit part laid flat for printing:
//    "wall_track", "wall_town", "end_freight", "end_waiting", "bay", "floor",
//    "second_floor", "roof" (print 2), "chimney", "hoods", "freight_platform", "platform".
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
// =====================================================================
SCALE   = 87;
PART    = "all";
SECTION = 0;
BED     = 240;      // usable print bed, mm
ERA     = 2;
COL_SHING  = ERA == 2 ? "#6E3A2E" : "#B2B2AB";   // upper shingles (new paint, set before the include)
COL_SIGN   = "#ECE8DC";  COL_LETTER = "#1E1E1E";
include <../../../_common/rsw_depot.scad>

COL_BODY   = ERA == 2 ? "#A4523D" : "#BDBDB6";   // lower lap siding
COL_TRIM   = ERA == 2 ? "#ECEBE4" : "#55585A";
COL_SASH   = COL_TRIM;
COL_ROOF   = "#4B4946";
COL_DOOR   = ERA == 2 ? "#ECEBE4" : "#55585A";
COL_PLAT   = "#8A7E6E";
PAINTS = [["walls", COL_BODY], ["shingles", COL_SHING], ["trim", COL_TRIM], ["roof", COL_ROOF],
          ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH], ["sign", COL_SIGN], ["letters", COL_LETTER],
          ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE]];

L = 52.5;  W = 24;  TW = 0.5;          // outside length, width, wall thickness
FLOOR = 1.75;                          // floor above grade (ESTIMATE)
BELT  = FLOOR + 10.85;                 // 2nd floor line: 10'-0" ceiling + 2x10 joists
PLATE = BELT + 8.42 + 0.6;             // 8'-5" ceiling + plate
R = 8.2 / 12;  A = atan(R);  T = 0.5;  RT = T / cos(A);
OV = 4.5;  RAKE = 4;
RIDGE = PLATE + RT + R * W / 2;        // top of the roof at the ridge
BAYX = [27.5, 38.5];  BAYD = 3;        // operator's bay (both storeys), track side
CHIM = [38.3, 10.2];
GROOVE = max(0.05, 0.2 * SCALE / 304.8);     // siding groove depth, ft (at least 0.2 mm)

// ---- openings: [x, side, w, h, sill]   side 0 town, 1 track, 2 freight end (x = y), 3 waiting end
S1 = FLOOR + 2.8;  S2 = BELT + 1.2;
WINS = [
    [41.5, 1, 2.75, 5.5, S1], [32.8, 0, 2.75, 5.5, S1], [42.0, 0, 2.75, 5.5, S1],       // 1st floor
    [6.25, 3, 2.75, 5.5, S1], [17.75, 3, 2.75, 5.5, S1],
    [6.2, 1, 2.6, 4.2, S2], [17.2, 1, 2.6, 4.2, S2], [42.0, 1, 2.6, 4.2, S2],          // 2nd floor
    [6.5, 0, 2.6, 4.2, S2], [17.6, 0, 2.6, 4.2, S2], [33.0, 0, 2.6, 4.2, S2], [46.75, 0, 2.6, 4.2, S2],
    [6.75, 2, 2.6, 4.2, S2], [17.25, 2, 2.6, 4.2, S2], [6.25, 3, 2.6, 4.2, S2], [17.75, 3, 2.6, 4.2, S2],
    [W / 2, 2, 2.2, 3.4, PLATE + 0.8], [W / 2, 3, 2.2, 3.4, PLATE + 0.8]];               // gables
// doors: [x, side, w, h, type]  type 0 passenger with transom, 2 freight slider
DOORS = [[11.7, 1, 6, 6.75, 2], [12.0, 0, 6, 6.75, 2], [12.0, 2, 6, 6.75, 2],
         [25.6, 1, 2.67, 6.67, 0], [48.0, 1, 3, 7, 0], [48.0, 0, 3, 7, 0]];
// bay front: three windows with transoms below, three shorter above
BAYW1 = [[-3.4, 3.0], [0, 3.0], [3.4, 3.0]];

module FT() scale(304.8 / SCALE) children();
module bar(p, q, t) hull() { translate(p) square(t, center = true); translate(q) square(t, center = true); }
MAINB = [0, L, 0, W, PLATE, R, 5, OV, 0];          // block record for on_face()

// ---- wall slabs with siding courses cut into the outside face --------------------------------
// a wall drawn in its own frame: u along the wall, v up, outside face at w = 0, inside +w
module siding(len, top_at) {
    for (v = [0.5 + 0.29 : 0.29 : BELT - 0.2]) translate([-1, v, -0.01]) cube([len + 2, 0.05, GROOVE]);          // lap siding
    for (v = [BELT + 0.7 : 0.42 : top_at - 0.2]) translate([-1, v, -0.01]) cube([len + 2, 0.06, GROOVE * 1.4]);  // shingles
}
module wall_shape(len, gable) {
    if (gable) polygon([[0, 0.5], [len, 0.5], [len, PLATE], [len / 2, PLATE + R * len / 2], [0, PLATE]]);
    else polygon([[0, 0.5], [len, 0.5], [len, PLATE], [0, PLATE]]);
}
module wall_slab(len, gable) {
    difference() { linear_extrude(TW) wall_shape(len, gable);
                   siding(len, gable ? PLATE + R * len / 2 : PLATE); }
    // paint split: shingles are everything above the belt
}
module wall_painted(len, gable) {
    paint("walls") intersection() { wall_slab(len, gable); translate([-1, 0, -1]) cube([len + 2, BELT, 3]); }
    paint("shingles") intersection() { wall_slab(len, gable); translate([-1, BELT, -1]) cube([len + 2, 40, 3]); }
    paint("trim") {
        translate([-0.1, BELT - 0.05, -0.15]) cube([len + 0.2, 0.67, 0.15]);   // 1x8 belt
        translate([-0.1, 0.5, -0.15]) cube([len + 0.2, 0.5, 0.15]);            // water table
        for (u = [-0.16, len - 0.4]) translate([u, 0.5, -0.15]) cube([0.56, PLATE - 0.5, 0.15]);   // corner boards (wrap the corner)
        if (gable) for (s = [0, 1]) translate(s ? [len, PLATE] : [0, PLATE]) mirror([s, 0])   // rake board on the wall
            rotate([0, 0, A]) translate([0, -0.45, -0.15]) cube([len / 2 / cos(A), 0.45, 0.15]);
    }
}
// place a wall-frame child on a face (outside at the face)
module face(side) {
    if (side == 0) FT() translate([0, 0, 0]) rotate([90, 0, 0]) mirror([0, 0, 1]) children();
    if (side == 1) FT() translate([L, W, 0]) rotate([90, 0, 180]) mirror([0, 0, 1]) children();
    if (side == 2) FT() translate([0, W, 0]) rotate([90, 0, -90]) mirror([0, 0, 1]) children();
    if (side == 3) FT() translate([L, 0, 0]) rotate([90, 0, 90]) mirror([0, 0, 1]) children();
}

// ---- bay: both storeys, roofed by the main eave ------------------------------------------------
module bay_body() FT() {
    x0 = BAYX[0]; bw = BAYX[1] - BAYX[0];
    paint("walls") difference() {
        translate([x0, W - 0.01, 0.5]) cube([bw, BAYD, BELT - 0.5]);
        for (v = [0.5 + 0.29 : 0.29 : BELT - 0.2]) {
            translate([x0 - 1, W + BAYD - GROOVE + 0.01, v]) cube([bw + 2, 1, 0.05]);
            for (u = [x0 - GROOVE + 0.01, x0 + bw - 0.01]) translate([u, W + 0.1, v]) cube([GROOVE, BAYD, 0.05]);
        }
    }
    paint("shingles") intersection() {
        translate([x0, W - 0.01, BELT]) cube([bw, BAYD, 10]);
        translate([0, W, PLATE]) rotate([-A, 0, 0]) translate([-1, -1, -20]) cube([L + 2, 10, 20]);   // under the roof
    }
    paint("trim") {
        translate([x0 - 0.15, W, BELT - 0.05]) cube([bw + 0.3, BAYD + 0.15, 0.67]);
        translate([x0 - 0.15, W, 0.5]) cube([bw + 0.3, BAYD + 0.15, 0.5]);
        for (u = [x0 - 0.15, x0 + bw - 0.25]) translate([u, W + BAYD - 0.25, 0.5]) cube([0.4, 0.4, PLATE - BAYD * R - 1]);   // front corner boards
    }
    // windows on the front (+y) face
    for (k = BAYW1) translate([x0 + bw / 2 + k[0], W + BAYD + 0.01, 0]) rotate([90, 0, 180]) scale(SCALE / 304.8) {
        window(k[1], 5.2, FLOOR + 3.33);
        paint("glass") translate([-ft(k[1]) / 2, ft(FLOOR + 3.33 + 5.6), 0]) cube([ft(k[1]), ft(1.1), ft(0.08)]);
        window(k[1] - 0.4, 3.2, BELT + 1.4);
    }
    for (s = [0, 1]) translate([s ? x0 + bw + 0.01 : x0 - 0.01, W + BAYD / 2, 0]) rotate([90, 0, s ? 90 : -90]) scale(SCALE / 304.8) {
        window(1.4, 5.2, FLOOR + 3.33);
        window(1.4, 3.2, BELT + 1.4);
    }
}

// ---- roof: flat panels with shingle courses, fascia and barge boards -------------------------
module roof_panel(Lr, S) FT() {
    paint("roof") difference() {
        cube([Lr, S, T]);
        for (v = [0.42 : 0.42 : S - 0.2]) translate([-1, v, T - 0.05]) cube([Lr + 2, 0.06, 0.2]);
    }
    paint("trim") {
        translate([0, S - 0.22, -0.55]) cube([Lr, 0.22, 0.55]);
        for (u = [0, Lr - 0.22]) translate([u, 0, -0.7]) cube([0.22, S, 0.7]);
    }
}
module roof_place(xa, yc, ztop, s) translate([ft(xa), ft(yc), ft(ztop)])
    mirror([0, s ? 0 : 1, 0]) rotate([-A, 0, 0]) translate([0, 0, -ft(T)]) children();
MS = (W / 2 + OV) / cos(A);  MLR = L + 2 * RAKE;
module main_roof() for (s = [0, 1]) roof_place(-RAKE, W / 2, RIDGE, s) roof_panel(MLR, MS);

// ---- chimney: brick stack through the town-side slope ----------------------------------------
CHTOP = RIDGE + 2.5;
module chimney() FT() paint("chimney") difference() {
    union() { translate([CHIM[0] - 0.67, CHIM[1] - 0.75, PLATE]) cube([1.33, 1.5, CHTOP - PLATE]);
              translate([CHIM[0] - 0.85, CHIM[1] - 0.93, CHTOP - 0.4]) cube([1.7, 1.86, 0.4]); }
    // cut to sit on the roof slope (town side: roof falls toward y = 0)
    translate([CHIM[0] - 2, -1, 0]) rotate([90, 0, 90]) linear_extrude(4)
        polygon([[-5, -5], [W / 2 + 1, -5], [W / 2 + 1, PLATE + RT + R * (W / 2 + 1) - 0.05],
                 [-5, PLATE + RT + R * (-5) - 0.05]]);
}

// ---- small shed hoods over the freight doors (ESTIMATE, from the 2000 photo) ------------------
HZ = FLOOR + 6.75 + 1.0;
module hood2d() { polygon([[0, 0], [0, 0.5], [2.2, -0.6], [2.2, -1.0]]); bar([0.1, -0.1], [1.6, -1.6], 0.25); }
module hoods() FT() paint("trim") {
    translate([11.7 - 4, W, HZ]) rotate([90, 0, 90]) linear_extrude(8) hood2d();
    translate([12 + 4, 0, HZ]) rotate([90, 0, -90]) linear_extrude(8) hood2d();
}

// ---- name boards on the end walls ------------------------------------------------------------
module boards() for (side = [2, 3]) face(side) {
    paint("sign") translate([W / 2 - 3.5, BELT + 0.9, -0.2]) cube([7, 1.2, 0.2]);
    paint("letters") translate([W / 2, BELT + 1.5, -0.3]) 
        linear_extrude(0.12) text("MORTON", size = 0.8, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}

// ---- platforms ---------------------------------------------------------------------------------
FPL = [-10, 10, FLOOR - 0.05];                       // freight platform x0, depth, height
TPL = [-10, L + 22, 12, 0.6];                        // track-side platform x0, length, width, height (ESTIMATE)
module freight_platform() FT() paint("platform") difference() {
    union() { translate([FPL[0], 0, 0]) cube([FPL[1], W, FPL[2]]);
              translate([FPL[0] - 3, 6, 0]) for (k = [0 : 2]) translate([k, 0, 0]) cube([3 - k, 12, FPL[2] * (k + 1) / 4]); }  // ramp steps
    for (u = [FPL[0] + 0.5 : 0.5 : -0.2]) translate([u, -1, FPL[2] - 0.05]) cube([0.05, W + 2, 1]);
}
module platform() FT() paint("platform") difference() {
    union() { translate([TPL[0], W, 0]) cube([TPL[1], TPL[2], TPL[3]]);
              for (x = [25.6, 48]) translate([x - 2, W, 0]) cube([4, 1.6, (FLOOR + TPL[3]) / 2]); }   // door steps
    for (y = [W + 0.5 : 0.5 : W + TPL[2] - 0.2]) translate([TPL[0] - 1, y, TPL[3] - 0.04]) cube([TPL[1] + 2, 0.04, 1]);
}

// ---- the body: four walls, openings, bay, boards ---------------------------------------------
module body(with_bay = true) {
    face(0) wall_painted(L, false);
    face(1) wall_painted(L, false);
    face(2) wall_painted(W, true);
    face(3) wall_painted(W, true);
    for (o = WINS)  on_face(MAINB, o[0], o[1]) window(o[2], o[3], o[4]);
    for (o = DOORS) on_face(MAINB, o[0], o[1]) door(o[2], o[3], o[4]);
    if (with_bay) bay_body();
    boards();
    paint("foundation") FT() translate([0, 0, 0]) cube([L, W, 0.5]);
}

// ---- interior (nightly buildings 2026-12-16, Tom 13 Dec: every building gets an interior) ----------
// Rooms from MPL WB-1098 (1921): freight room 26'-9", office 11'-0" at the bay, waiting room 13'-11",
// stair between freight room and office; 2nd floor store room, hall, kitchen, dining, sitting, bed room.
// Fittings are the shared builder's (benches, stove, desk, ticket counter, safe, scale, crates).
// ESTIMATE: the stair's place and run, the 2nd-floor partition places, every fitting.
// Windows are glazed on the face, not cut through. DEPOT_ROOF = false leaves off the roof AND the
// 2nd floor so the ground-floor rooms show from above.
INTERIOR = true;
XF = 26.75;  XO = XF + 11.0;                 // partitions: freight | office | waiting
module interior() {
    paint("doors") fbox(TW, TW, FLOOR - 0.05, L - 2 * TW, W - 2 * TW, 0.05);          // plank floor
    for (x = [XF, XO]) paint("stucco") {                                               // partitions with a doorway
        fbox(x - 0.2, TW, FLOOR, 0.4, W / 2 - 1.75 - TW, BELT - 0.6 - FLOOR);
        fbox(x - 0.2, W / 2 + 1.75, FLOOR, 0.4, W / 2 - 1.75 - TW, BELT - 0.6 - FLOOR);
        fbox(x - 0.2, W / 2 - 1.75, FLOOR + 7.5, 0.4, 3.5, BELT - 0.6 - FLOOR - 7.5); }
    paint("doors") for (i = [0 : 13]) fbox(XF - 3.7, TW + 0.2 + i * 0.85, FLOOR + i * (BELT - FLOOR) / 14, 3.5, 0.85, (BELT - FLOOR) / 14);   // stair up (ESTIMATE)
    room(3, TW, XF - TW - 4, TW, W - 2 * TW, true, false);
    room(1, XF + 0.2, XO - XF - 0.4, TW, W - 2 * TW, false, false);
    paint("doors") fbox(XO - 0.9, W / 2 - 4, FLOOR + 3.4, 0.9, 2.2, 0.15);             // ticket window shelf
    room(0, XO + 0.2, L - TW - XO - 0.2, TW, W - 2 * TW, false, true);
    if (DEPOT_ROOF) {                                                                  // 2nd floor: living rooms
        paint("doors") difference() { fbox(TW, TW, BELT - 0.6, L - 2 * TW, W - 2 * TW, 0.6);
                                       fbox(XF - 3.7, TW + 0.2, BELT - 1, 3.5, 6, 2); }  // stair well
        paint("stucco") for (x = [9, 17.5, 26.75, 35, 44]) fbox(x - 0.2, TW, BELT, 0.4, W - 2 * TW, PLATE - BELT - 0.4);
    }
}
module assembled() {
    body(); if (DEPOT_ROOF) main_roof(); chimney(); hoods();
    if (INTERIOR) interior();
    freight_platform(); platform();
}

// ---- kit: lay parts flat and cut them to the print bed --------------------------------------
module tiles(ex, ey) {
    nx = max(1, ceil(ft(ex) / BED));  ny = max(1, ceil(ft(ey) / BED));
    echo(str(PART, ": ", nx * ny, " piece(s), ", round(ft(ex)), " x ", round(ft(ey)), " mm overall"));
    for (i = [0 : nx - 1], j = [0 : ny - 1]) {
        k = j * nx + i + 1;
        if (SECTION == 0 || SECTION == k)
            translate(SECTION == 0 ? [i * 8, j * 8, 0] : [-ft(i * ex / nx), -ft(j * ey / ny), 0])
                intersection() {
                    children();
                    translate([ft(i * ex / nx), ft(j * ey / ny), -1]) cube([ft(ex / nx), ft(ey / ny), 2000]);
                }
    }
}
EH = PLATE + R * W / 2 + 0.2;          // end wall height with gable
// long walls are cut between the end walls (the ends are full width); every panel outside face up
module kit() {
    if (PART == "wall_track") tiles(L, PLATE + 0.2)
        translate([ft(L), 0, -ft(W - TW)]) rotate([0, 0, 180]) rotate([90, 0, 0])
            intersection() { body(false); fbox(TW, W - TW, 0, L - 2 * TW, TW + 0.6, PLATE + 0.1); }
    if (PART == "wall_town") tiles(L, PLATE + 0.2)
        translate([0, 0, ft(TW)]) rotate([-90, 0, 0])
            intersection() { body(false); fbox(TW, -0.6, 0, L - 2 * TW, TW + 0.6, PLATE + 0.1); }
    if (PART == "end_freight") tiles(EH, W + 1.2)
        translate([0, ft(0.6), ft(TW)]) rotate([0, 90, 0])
            intersection() { body(false); fbox(-0.7, -0.6, 0, TW + 0.7, W + 1.2, EH); }
    if (PART == "end_waiting") tiles(EH, W + 1.2)
        translate([ft(EH), ft(0.6), -ft(L - TW)]) rotate([0, -90, 0])
            intersection() { body(false); fbox(L - TW, -0.6, 0, TW + 0.7, W + 1.2, EH); }
    if (PART == "bay") translate([ft(BAYX[1] + 0.3), 0, -ft(W)]) rotate([0, 0, 180]) rotate([90, 0, 0])
        intersection() { bay_body(); fbox(BAYX[0] - 0.5, W, 0, BAYX[1] - BAYX[0] + 1, BAYD + 1, PLATE); }
    if (PART == "floor") tiles(L - 2 * TW, W - 2 * TW) FT() paint("foundation") cube([L - 2 * TW - 0.02, W - 2 * TW - 0.02, 0.4]);
    if (PART == "second_floor") tiles(L - 2 * TW, W - 2 * TW) FT() paint("foundation") cube([L - 2 * TW - 0.02, W - 2 * TW - 0.02, 0.3]);
    if (PART == "roof") tiles(MLR, MS) translate([0, ft(MS), ft(T)]) rotate([180, 0, 0]) roof_panel(MLR, MS);
    if (PART == "chimney") translate([0, 0, ft(CHTOP)]) rotate([180, 0, 0]) translate([-ft(CHIM[0]), -ft(CHIM[1]), 0]) chimney();
    if (PART == "hoods") FT() paint("trim") for (i = [0, 1]) translate([0, i * 3, 0]) linear_extrude(8) translate([0, 1.8]) hood2d();
    if (PART == "freight_platform") tiles(FPL[1] + 3, W) translate([-ft(FPL[0] - 3), 0, 0]) freight_platform();
    if (PART == "platform") tiles(TPL[1], TPL[2] + 0.1) translate([-ft(TPL[0]), -ft(W), 0]) platform();
}

if (PART == "all") assembled(); else kit();
echo(str("Morton depot at 1:", SCALE, ": ", round(ft(L)), " x ", round(ft(W)), " mm body, ridge ",
         round(ft(RIDGE)), " mm high, roof ", round(ft(MLR)), " x ", round(ft(2 * (W / 2 + OV))), " mm"));
