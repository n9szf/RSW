// =====================================================================
//  MILWAUKEE ROAD - BOYLSTON, WASH. DEPOT (C.M.&P.S. 1909, gone by 1979)
//  Small one-storey wood depot at the summit of the Saddle Mountains (Boylston Hill), just west
//  of Boylston (Johnson Creek) tunnel No. 45, Kittitas County. Coast Division, electrified
//  Othello - Tacoma (catenary shows in the 1961 and 1966 photos).
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL for review.
//
//  KNOWN (photos only - no drawing found: MPL has nothing filed under Boylston)
//   - PNR Archive WWA-0372 (Ainsworth coll., May 1961, from the Olympian Hiawatha, looking east):
//     gable end with a BOYLSTON board between the window heads and the plate, two tall two-over-two
//     windows in the end wall, shingled gable, plain rakes, two brick chimneys near the ridge,
//     a squared bay at the track-side corner, catenary on the track side.
//   - milwelectric.org (Pat Chester, 13 Jan 1966, looking west from a train): the other gable end
//     (also lettered BOYLSTON), lap siding to the plate, knee brackets under the eaves, a squared
//     operator's bay with corner posts and tall narrow side windows at the WEST end of the track
//     side, the track-side door just east of the bay, fenced yard round the east end (agent lived
//     here), a small gable shed beyond the depot.
//   - Depot gone by Sep 1979 (Leachman photo: "trees mark the former location"). The two trees
//     at the site burned in 2014. Google Earth 13 Sep 2023 shows only the grade and the siding bed.
//  ESTIMATE (scaled from the two photos, taking the end wall as 24 ft - CHECK)
//   - Body 24 x 40 ft, floor 1.5 ft above grade, wall plate 12 ft above the floor, roof 7 in 12,
//     eaves 3 ft, rakes 2.5 ft; window 2.7 x 6.2 ft (4 lights); every opening place (+-2 ft);
//     bay 8 x 3 ft; chimney places; the cinder platform; the length (40 ft) is the weakest number.
//   - ERA 1 = Milwaukee standard light gray / dark gray trim (Tom's default for depots, 24 Nov 2026).
//     ERA 2 = as photographed 1961-66: cream body with white trim (colour read off one faded slide).
//
//  INTERIOR (backfill 15 Dec 2026, ESTIMATE - no plan found): INTERIOR = true draws a wood floor,
//   plaster partitions and the shared builder's fittings: agent's office at the west end with the bay
//   (desk, ticket counter and case, safe) 0-12 ft, waiting room 12-25 ft (benches, stove), agent's living
//   quarters 25-40 ft (the agent lived here - fenced yard at the east end). DEPOT_ROOF = false takes the
//   roof off to look in. Kit parts are unchanged.
//
//  x along the track, x = 0 WEST end (bay end), y = 0 town (south) side, track (north) side +y, feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all" (assembled, coloured) or a kit part laid flat for printing:
//    "wall_track", "wall_town", "end_west", "end_east", "bay", "floor", "roof" (print 2),
//    "chimneys", "brackets", "platform".
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
// =====================================================================
SCALE   = 87;
PART    = "all";
SECTION = 0;
BED     = 240;      // usable print bed, mm
ERA     = 2;
NAME    = "BOYLSTON";
INTERIOR = true;    // rooms and fittings (ESTIMATE); assembled model only
COL_SHING  = ERA == 2 ? "#D9D2BC" : "#B2B2AB";   // gable shingles (set before the include)
COL_SKIRT  = ERA == 2 ? "#CFC8B2" : "#55585A";   // vertical-board skirt below the floor line
COL_SIGN   = "#ECE8DC";  COL_LETTER = "#1E1E1E";
include <../../../_common/rsw_depot.scad>

COL_BODY   = ERA == 2 ? "#E2DBC4" : "#BDBDB6";
COL_TRIM   = ERA == 2 ? "#F1EEE6" : "#55585A";
COL_SASH   = COL_TRIM;
COL_ROOF   = "#4B4946";
COL_DOOR   = ERA == 2 ? "#6B5A48" : "#55585A";
COL_PLAT   = "#5E5A55";          // cinders
PAINTS = [["walls", COL_BODY], ["shingles", COL_SHING], ["skirt", COL_SKIRT], ["trim", COL_TRIM], ["roof", COL_ROOF],
          ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH], ["sign", COL_SIGN], ["letters", COL_LETTER],
          ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE]];

L = 40;  W = 24;  TW = 0.5;            // outside length, width, wall thickness (ESTIMATE)
FLOOR = 1.5;                           // floor above grade (ESTIMATE)
PLATE = FLOOR + 12;                    // wall plate above grade (ESTIMATE)
R = 7 / 12;  A = atan(R);  T = 0.45;  RT = T / cos(A);
OV = 3;  RAKE = 2.5;
RIDGE = PLATE + RT + R * W / 2;
BAYX = [3, 11];  BAYD = 3;  BTOP = PLATE - (BAYD + 0.2) * R - 0.1;     // bay top kept under the sloping roof (24 Dec 2026)
//            // squared operator's bay, track side, west end
CHIMS = [[14, 13], [27, 13]];
GROOVE = max(0.05, 0.2 * SCALE / 304.8);     // siding groove depth, ft (at least 0.2 mm)

WS = FLOOR + 2.6;  WH = 6.2;  WW = 2.7;      // window sill above grade, glass height, width
// openings: [x, side, w, h, sill]   side 0 town, 1 track, 2 west end (x = y), 3 east end
WINS = [
    [22, 1, WW, WH, WS], [31, 1, WW, WH, WS],
    [6, 0, WW, WH, WS], [15, 0, WW, WH, WS], [33, 0, WW, WH, WS],
    [7, 2, WW, WH, WS], [17, 2, WW, WH, WS],
    [7, 3, WW, WH, WS], [17, 3, WW, WH, WS]];
// doors: [x, side, w, h, type]  type 0 passenger with transom
DOORS = [[13.6, 1, 3, 7, 0], [25, 0, 3, 7, 0], [37.5, 1, 3, 7, 0]];

module FT() scale(304.8 / SCALE) children();
MAINB = [0, L, 0, W, PLATE, R, 5, OV, 0];

// ---- wall slabs: lap siding, vertical-board skirt below the floor, shingled gable -------------
module siding(len, top_at) {
    for (v = [FLOOR + 0.45 : 0.45 : PLATE - 0.2]) translate([-1, v, -0.01]) cube([len + 2, 0.05, GROOVE]);   // 5-1/2 in lap
    for (u = [0.5 : 0.5 : len - 0.2]) translate([u, 0.5, -0.01]) cube([0.05, FLOOR - 0.5, GROOVE]);           // skirt boards
    for (v = [PLATE + 0.45 : 0.42 : top_at - 0.2]) translate([-1, v, -0.01]) cube([len + 2, 0.06, GROOVE * 1.4]);   // gable shingles
}
module wall_shape(len, gable) {
    if (gable) polygon([[0, 0.5], [len, 0.5], [len, PLATE], [len / 2, PLATE + R * len / 2], [0, PLATE]]);
    else polygon([[0, 0.5], [len, 0.5], [len, PLATE], [0, PLATE]]);
}
module wall_slab(len, gable) difference() {
    linear_extrude(TW) wall_shape(len, gable);
    siding(len, gable ? PLATE + R * len / 2 : PLATE);
}
module wall_painted(len, gable) {
    paint("skirt")    intersection() { wall_slab(len, gable); translate([-1, 0, -1]) cube([len + 2, FLOOR, 3]); }
    paint("walls")    intersection() { wall_slab(len, gable); translate([-1, FLOOR, -1]) cube([len + 2, PLATE - FLOOR, 3]); }
    paint("shingles") intersection() { wall_slab(len, gable); translate([-1, PLATE, -1]) cube([len + 2, 40, 3]); }
    paint("trim") {
        translate([-0.1, FLOOR - 0.1, -0.15]) cube([len + 0.2, 0.45, 0.15]);              // water table at the floor line
        for (u = [-0.16, len - 0.4]) translate([u, 0.5, -0.15]) cube([0.56, PLATE - 0.5, 0.15]);   // corner boards
        if (gable) translate([-0.1, PLATE - 0.05, -0.15]) cube([len + 0.2, 0.5, 0.15]);   // belt under the gable shingles
        if (gable) for (s = [0, 1]) translate(s ? [len, PLATE] : [0, PLATE]) mirror([s, 0])
            rotate([0, 0, A]) translate([0, -0.45, -0.15]) cube([len / 2 / cos(A), 0.45, 0.15]);
    }
}
module face(side) {
    if (side == 0) FT() rotate([90, 0, 0]) mirror([0, 0, 1]) children();
    if (side == 1) FT() translate([L, W, 0]) rotate([90, 0, 180]) mirror([0, 0, 1]) children();
    if (side == 2) FT() translate([0, W, 0]) rotate([90, 0, -90]) mirror([0, 0, 1]) children();
    if (side == 3) FT() translate([L, 0, 0]) rotate([90, 0, 90]) mirror([0, 0, 1]) children();
}

// ---- squared bay under the main eave ------------------------------------------------------
module bay_body() FT() {
    x0 = BAYX[0]; bw = BAYX[1] - BAYX[0];
    paint("walls") difference() {
        translate([x0, W - 0.01, FLOOR]) cube([bw, BAYD, BTOP - FLOOR]);
        for (v = [FLOOR + 0.45 : 0.45 : BTOP - 0.1]) {
            translate([x0 - 1, W + BAYD - GROOVE + 0.01, v]) cube([bw + 2, 1, 0.05]);
            for (u = [x0 - GROOVE + 0.01, x0 + bw - 0.01]) translate([u, W + 0.1, v]) cube([GROOVE, BAYD, 0.05]);
        }
    }
    paint("skirt") translate([x0, W - 0.01, 0.5]) cube([bw, BAYD, FLOOR - 0.5]);
    paint("trim") {
        translate([x0 - 0.15, W, FLOOR - 0.1]) cube([bw + 0.3, BAYD + 0.15, 0.45]);
        translate([x0 - 0.15, W, BTOP - 0.6]) cube([bw + 0.3, BAYD + 0.15, 0.6]);       // frieze under the eave
        for (u = [x0 - 0.15, x0 + bw - 0.4]) translate([u, W + BAYD - 0.4, FLOOR]) cube([0.55, 0.55, BTOP - FLOOR]);   // corner posts
    }
    for (k = [-2.4, 0, 2.4]) translate([x0 + bw / 2 + k, W + BAYD + 0.01, 0]) rotate([90, 0, 180]) scale(SCALE / 304.8)
        window(2.0, WH, WS);
    for (s = [0, 1]) translate([s ? x0 + bw + 0.01 : x0 - 0.01, W + BAYD / 2, 0]) rotate([90, 0, s ? 90 : -90]) scale(SCALE / 304.8)
        window(1.3, WH, WS);
}

// ---- roof: two flat panels with shingle courses, fascia and barge boards -------------------
module roof_panel(Lr, S) FT() {
    paint("roof") difference() {
        cube([Lr, S, T]);
        for (v = [0.42 : 0.42 : S - 0.2]) translate([-1, v, T - 0.05]) cube([Lr + 2, 0.06, 0.2]);
    }
    paint("trim") {
        translate([0, S - 0.2, -0.5]) cube([Lr, 0.2, 0.5]);                       // fascia
        for (u = [0, Lr - 0.2]) translate([u, 0, -0.6]) cube([0.2, S, 0.6]);      // barge boards
    }
}
module roof_place(xa, yc, ztop, s) translate([ft(xa), ft(yc), ft(ztop)])
    mirror([0, s ? 0 : 1, 0]) rotate([-A, 0, 0]) translate([0, 0, -ft(T)]) children();
MS = (W / 2 + OV) / cos(A);  MLR = L + 2 * RAKE;
module main_roof() for (s = [0, 1]) roof_place(-RAKE, W / 2, RIDGE, s) roof_panel(MLR, MS);

// ---- knee brackets: along both eaves and under the rakes at the corners ---------------------
module knee2d(d, h, slope) union() {     // x out from the wall, y up; top follows the roof underside
    polygon([[0, 0], [0.3, 0], [0.3, h - 0.3], [d, h - slope * d - 0.3], [d, h - slope * d], [0, h]]);   // post + arm
    polygon([[0.3, 0.4], [d * 0.8, h - slope * d * 0.8 - 0.3], [d * 0.8 - 0.45, h - slope * (d * 0.8 - 0.45) - 0.3], [0.3, 1.0]]);  // brace
}
module knee(d, h, slope = R) rotate([90, 0, 0]) translate([0, 0, -0.125]) linear_extrude(0.25) knee2d(d, h, slope);
KH = 2.4;  KD = OV - 0.4;
BRX = [2, 13, 20, 27, 34, 38];
module brackets() FT() paint("trim") {
    for (x = BRX, s = [0, 1]) translate([x, s ? W : 0, PLATE - KH]) rotate([0, 0, s ? 90 : -90]) knee(KD, KH - 0.05);
    for (e = [0, 1], y = [1, W - 1]) translate([e ? L : 0, y, PLATE - KH]) rotate([0, 0, e ? 0 : 180]) knee(RAKE - 0.4, KH, 0);
}

// ---- chimneys ------------------------------------------------------------------------------
CHTOP = RIDGE + 2.5;
module chimneys() FT() paint("chimney") for (c = CHIMS) difference() {
    union() { translate([c[0] - 0.67, c[1] - 0.67, PLATE]) cube([1.33, 1.33, CHTOP - PLATE]);
              translate([c[0] - 0.85, c[1] - 0.85, CHTOP - 0.4]) cube([1.7, 1.7, 0.4]); }
    translate([c[0] - 2, -1, 0]) rotate([90, 0, 90]) linear_extrude(4)       // sit on the town-side slope
        polygon([[-5, -5], [W / 2 + 1, -5], [W / 2 + 1, PLATE + RT + R * (W / 2 + 1) - 0.05],
                 [-5, PLATE + RT + R * (-5) - 0.05]]);
}

// ---- name boards on both end walls --------------------------------------------------------
SIGNZ = WS + WH + 1.4;
module boards() for (side = [2, 3]) face(side) {
    paint("sign") translate([W / 2 - 4.2, SIGNZ - 0.6, -0.2]) cube([8.4, 1.2, 0.2]);
    paint("letters") translate([W / 2, SIGNZ, -0.3])
        linear_extrude(0.12) text(NAME, size = 0.75, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}

// ---- cinder platform along the track side (ESTIMATE) -----------------------------------------
TPL = [-15, L + 30, 10, 0.4];
module platform() FT() paint("platform") difference() {
    union() { translate([TPL[0], W, 0]) cube([TPL[1], TPL[2], TPL[3]]);
              for (x = [13.6, 37.5]) translate([x - 2, W, 0]) cube([4, 1.6, (FLOOR + TPL[3]) / 2]); }   // door steps
    for (y = [W + 0.6 : 0.6 : W + TPL[2] - 0.2]) translate([TPL[0] - 1, y, TPL[3] - 0.03]) cube([TPL[1] + 2, 0.04, 1]);
}

// ---- body --------------------------------------------------------------------------------
module body(with_bay = true) {
    face(0) wall_painted(L, false);
    face(1) wall_painted(L, false);
    face(2) wall_painted(W, true);
    face(3) wall_painted(W, true);
    for (o = WINS)  on_face(MAINB, o[0], o[1]) window(o[2], o[3], o[4]);
    for (o = DOORS) on_face(MAINB, o[0], o[1]) door(o[2], o[3], o[4]);
    if (with_bay) bay_body();
    boards();
    paint("foundation") FT() cube([L, W, 0.5]);
}
module assembled() { body(); if (DEPOT_ROOF) main_roof(); chimneys(); brackets(); platform(); if (INTERIOR) interior_b(); }

// ---- interior (ESTIMATE, 15 Dec 2026): office | waiting | living quarters ----------------------
BROOMS = [[0, 12, 1], [12, 13, 0], [25, 15, 5]];
module interior_b() {
    yi = TW; wi = W - 2 * TW; hi = PLATE - FLOOR - 0.3;
    paint("doors") fbox(TW, TW, FLOOR - 0.1, L - 2 * TW, W - 2 * TW, 0.1);            // wood floor
    for (i = [0 : len(BROOMS) - 1]) let (r = BROOMS[i], rx = r[0]) {
        if (i > 0) paint("stucco") {                                                  // partitions, doorway in the middle
            fbox(rx - 0.2, yi, FLOOR, 0.4, wi / 2 - 1.5, hi);
            fbox(rx - 0.2, yi + wi / 2 + 1.5, FLOOR, 0.4, wi / 2 - 1.5, hi);
            fbox(rx - 0.2, yi + wi / 2 - 1.5, FLOOR + 7.2, 0.4, 3, hi - 7.2);
        }
        room(r[2], rx + (i > 0 ? 0.2 : TW), r[1] - (i > 0 ? 0.2 : TW) - (i == len(BROOMS) - 1 ? TW : 0.2), yi, wi, i == 0, i == len(BROOMS) - 1);
    }
}

// ---- kit: lay parts flat and cut them to the print bed ------------------------------------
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
EH = PLATE + R * W / 2 + 0.2;
module kit() {
    if (PART == "wall_track") tiles(L, PLATE + 0.2)
        translate([ft(L), 0, -ft(W - TW)]) rotate([0, 0, 180]) rotate([90, 0, 0])
            intersection() { body(false); fbox(TW, W - TW, 0, L - 2 * TW, TW + 0.6, PLATE + 0.1); }
    if (PART == "wall_town") tiles(L, PLATE + 0.2)
        translate([0, 0, ft(TW)]) rotate([-90, 0, 0])
            intersection() { body(false); fbox(TW, -0.6, 0, L - 2 * TW, TW + 0.6, PLATE + 0.1); }
    if (PART == "end_west") tiles(EH, W + 1.2)
        translate([0, ft(0.6), ft(TW)]) rotate([0, 90, 0])
            intersection() { body(false); fbox(-0.7, -0.6, 0, TW + 0.7, W + 1.2, EH); }
    if (PART == "end_east") tiles(EH, W + 1.2)
        translate([ft(EH), ft(0.6), -ft(L - TW)]) rotate([0, -90, 0])
            intersection() { body(false); fbox(L - TW, -0.6, 0, TW + 0.7, W + 1.2, EH); }
    if (PART == "bay") translate([ft(BAYX[1] + 0.5), 0, -ft(W)]) rotate([0, 0, 180]) rotate([90, 0, 0])
        intersection() { bay_body(); fbox(BAYX[0] - 0.6, W, 0, BAYX[1] - BAYX[0] + 1.2, BAYD + 1, PLATE); }
    if (PART == "floor") tiles(L - 2 * TW, W - 2 * TW) FT() paint("foundation") cube([L - 2 * TW - 0.02, W - 2 * TW - 0.02, 0.4]);
    if (PART == "roof") tiles(MLR, MS) translate([0, ft(MS), ft(T)]) rotate([180, 0, 0]) roof_panel(MLR, MS);
    if (PART == "chimneys") for (i = [0, 1]) translate([i * ft(4), 0, ft(CHTOP)]) rotate([180, 0, 0])
        translate([-ft(CHIMS[i][0]), -ft(CHIMS[i][1]), 0]) intersection() { chimneys(); fbox(CHIMS[i][0] - 1.5, CHIMS[i][1] - 1.5, 0, 3, 3, 60); }
    if (PART == "brackets") FT() paint("trim") for (i = [0 : len(BRX) * 2 + 3]) translate([(i % 8) * 3.2, floor(i / 8) * 3.4, 0])
        linear_extrude(0.25) knee2d(i < len(BRX) * 2 ? KD : RAKE - 0.4, KH, i < len(BRX) * 2 ? R : 0);
    if (PART == "platform") tiles(TPL[1], TPL[2] + 1.7) translate([-ft(TPL[0]), -ft(W), 0]) platform();
}

if (PART == "all") assembled(); else kit();
echo(str("Boylston depot at 1:", SCALE, ": ", round(ft(L)), " x ", round(ft(W)), " mm body, ridge ",
         round(ft(RIDGE)), " mm high, roof ", round(ft(MLR)), " x ", round(ft(2 * (W / 2 + OV))), " mm"));
