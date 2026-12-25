// =====================================================================
//  MILWAUKEE ROAD - MARCELLUS, WASH. STANDARD DEPOT WITH LIVING ROOMS (1910) - TYPICAL
//  C.M.&St.P. Class A "Passenger and Freight Depot with Living Rooms" (standard plan, Wakpala
//  S.D. 1906). Adams County, Pacific Extension east of Othello. Rib Side Works, 9 Dec 2026.
//  FIRST SHAPE MODEL. Labelled TYPICAL: no photo of the Marcellus depot itself has been found.
//
//  KNOWN (MPL Milwaukee Road Archives drawing, MilwRoad id 8469 / A8490, reference only -
//  in copyright, not republished here)
//   - Sheet's "list of stations where this plan is used": Wakpala SD 1906, Judith Gap, Baker,
//     Reeder, Scranton, Haynes, Superior, Bearmouth, Drummond, Gold Creek, Garrison and, in
//     pencil, "1910 Marcellus Wash." The freight room length is the only listed change.
//   - 24 ft wide; passenger and living part 43'-6" long; freight room "variable" (Wakpala 20 ft,
//     Judith Gap 30 ft). Gable roof, "1/4 pitch" (6 in 12), wide eaves on knee brackets
//     ("4'-6" brackets"), 2x4 x 14 ft studs, 12 ft ceilings, floor on piles.
//   - Rooms from the waiting-room end: general waiting room, ticket office with a three-sided
//     telegraph bay on the track side, then the agent's living rooms (bed room, sitting room,
//     kitchen, pantry, closet), then the freight room with 6 x 8 ft doors on both sides.
//   - Windows 4 lights 14 x 36 (two-over-two); freight-room end has a high band of 4 lights
//     16 x 24; transoms over the doors. 6 in lap siding over vertical-board wainscot, a shingled
//     frieze band at the window heads and shingled gables. Two brick flues near the centre line
//     (waiting room / ticket office stove, kitchen range).
//   - Twin that survives: the Drummond, Mont. depot (1910, same plan) at the Historical Museum
//     at Fort Missoula, restored in Milwaukee orange with brown trim and wainscot (Flickr photos).
//   - Marcellus site (47.234 N, 118.405 W): Google Earth Oct 2023 shows only the old grade
//     and a farm. Post office 1911-1926.
//  ESTIMATE (flag - check against the drawing at full size)
//   - Marcellus freight room 16 ft (pencil on the sheet is faint; could be 18). FRT sets it.
//   - Every window and door centre is scaled from the sheet's dimension strings, read at
//     low resolution: +- 1 ft. Kitchen door place on the town side is a guess.
//   - Floor 1.8 ft above grade, wall plate 15.5 ft above grade, eave 5 ft, rake 4 ft,
//     bay 9.5 x 3 ft, chimney places (21 and 37.5 ft), platform size.
//   - ERA 1 colours (1910-1930s) are a guess (buff body, brown trim). ERA 2 follows the
//     restored Drummond depot (orange body, brown-red trim and wainscot).
//
//  x along the track, x = 0 WAITING-ROOM end, y = 0 town side, track side +y, feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.  ERA 1 = 1910-1930s, ERA 2 = 1940s-1970s (Milwaukee orange).
//  NAME: town name on the gable boards (the plan was used at many towns).
//  PART: "all" (assembled, coloured) or a kit part laid flat for printing:
//    "wall_track", "wall_town", "end_waiting", "end_freight", "floor", "roof" (print 2),
//    "chimneys", "brackets", "platform".
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
// =====================================================================
SCALE   = 29;
PART    = "all";
SECTION = 0;
BED     = 240;      // usable print bed, mm
ERA     = 2;
NAME    = "MARCELLUS";
FRT     = 16;       // freight room length, ft (Wakpala 20, Judith Gap 30; Marcellus ESTIMATE 16)
// colours used by PAINTS must be set before the include (OpenSCAD evaluates PAINTS where the builder first sets it)
COL_WAIN   = ERA == 1 ? "#5B3F2A" : "#6A2F22";   // wainscot: brown (guess) / brown-red (Drummond)
COL_SIGN   = "#ECE8DC";  COL_LETTER = "#1E1E1E";
include <../../../_common/rsw_depot.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)

FLOOR = 1.8;  WAIN = 3.5;
COL_BODY  = ERA == 1 ? "#D8C48E" : "#D9782E";    // buff (guess) / Milwaukee orange (Drummond)
COL_TRIM  = ERA == 1 ? "#5B3F2A" : "#6A2F22";    // brown / brown-red
COL_ROOF  = "#4B4946";  COL_DOOR = COL_TRIM;  COL_SASH = ERA == 1 ? "#5B3F2A" : "#EDE6D6";
COL_PLAT  = ERA == 1 ? "#8A7A66" : "#7D7A74";
PAINTS = [["walls", COL_BODY], ["trim", COL_TRIM], ["wainscot", COL_WAIN], ["roof", COL_ROOF],
          ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH], ["sign", COL_SIGN], ["letters", COL_LETTER],
          ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE]];

PASS = 43.5;  L = PASS + FRT;  W = 24;  PLATE = 15.5;  R = 0.5;  OV = 5;  RAKE = 4;  T = 0.5;
A  = atan(R);  RT = T / cos(A);
RIDGE = PLATE + RT + R * W / 2;          // top of the roof at the ridge
WS = FLOOR + WAIN;  WH = 6.6;  WW = 3;   // window sill above grade, height, width (4 lts 14 x 36)
HEAD = WS + WH + 0.5;                    // top of the window head trim = bottom of the shingle frieze
FX = PASS + FRT / 2;                     // freight door centre
CHIMS = [21, 37.5];
PL = [-12, L + 30, 11, 1.5];             // platform: x0, length, width, height (track side)

MAIN = [0, L, 0, W, PLATE, R, 5, OV, 0];
WINS = concat(
    [for (x = [7.5, 30.25, 36.25]) [x, 1, WW, WH, WS]],                       // track side
    [for (x = [7.0, 14.1, 21.1, 28.3, 35.8]) [x, 0, WW, WH, WS]],             // town side
    [[7, 2, WW, WH, WS], [17, 2, WW, WH, WS],                                 // waiting-room end
     [W / 2, 3, 6.6, 2.2, WS + WH - 2.2]]);                                    // freight end, high band
DOORS = [[12.5, 1, 3.5, 7.5, 0], [41, 0, 3, 7, 0],                            // waiting room, kitchen
         [FX, 1, 6, 8, 1], [FX, 0, 6, 8, 1]];                                 // freight room
BAY = [24.25, 9.5, 3];                   // ticket-office telegraph bay, track side: x, width, depth

module FT() scale(304.8 / SCALE) children();
module bar(p, q, t) hull() { translate(p) square(t, center = true); translate(q) square(t, center = true); }

// ---- eave knee brackets: every >= 6.5 ft where no opening is under them -----------------
OPEN = concat(WINS, DOORS);
function clear(x, s) = len([for (o = OPEN) if (o[1] == s && abs(x - o[0]) < o[2] / 2 + 0.7) 1]) == 0
                       && (s == 0 || abs(x - BAY[0]) > BAY[1] / 2 + 1.0);
function brk(s, x = 2, last = -99) = x > L - 2 ? [] :
    (clear(x, s) && x - last >= 6.5) ? concat([x], brk(s, x + 0.5, x)) : brk(s, x + 0.5, last);
BRK = [brk(0), brk(1)];
module bracket2d() {                     // knee brace in the (reach, z) plane, under the eave
    bar([0.15, PLATE - 4.6], [0.15, PLATE - 0.15], 0.3);
    bar([0.15, PLATE - 4.0], [3.4, PLATE - 3.4 * R - 0.15], 0.3);
    bar([0.15, PLATE - 0.15], [4.2, PLATE - 4.2 * R - 0.15], 0.3);
    translate([0.15, PLATE - 4.75]) circle(0.25, $fn = 12);                   // drop at the foot
}
GZ = PLATE + R * 1.5 - 0.15;             // underside of the rake 1.5 ft in from a corner
module gbracket2d() {                    // brace under the gable rake overhang
    bar([0.15, GZ - 3.8], [0.15, GZ], 0.3);
    bar([0.15, GZ - 3.2], [2.8, GZ], 0.3);
    bar([0.15, GZ], [3.6, GZ], 0.3);
}
module brackets() FT() paint("trim") {
    for (x = BRK[1]) translate([x - 0.15, W, 0]) rotate([90, 0, 90]) linear_extrude(0.3) bracket2d();
    for (x = BRK[0]) translate([x - 0.15, 0, 0]) mirror([0, 1, 0]) rotate([90, 0, 90]) linear_extrude(0.3) bracket2d();
    for (y = [1.5, W - 1.5]) {
        translate([0, y - 0.15, 0]) rotate([90, 0, 180]) linear_extrude(0.3) gbracket2d();
        translate([L, y + 0.15, 0]) rotate([90, 0, 0]) linear_extrude(0.3) gbracket2d();
    }
}

// ---- telegraph bay (own module so it stays under the eave) -------------------------------
module op_bay() FT() {
    x = BAY[0]; w = BAY[1]; d = BAY[2]; top = PLATE - d * R - 0.3;
    pts = [[-w / 2, 0], [w / 2, 0], [w / 2 - d * 0.6, d], [-w / 2 + d * 0.6, d]];
    fw = w - 2 * d * 0.6;
    paint("walls") translate([x, W - 0.01, 0.5]) linear_extrude(top - 0.5) polygon(pts);
    paint("wainscot") translate([x, W - 0.01, 0.9]) linear_extrude(WS - 1.1) offset(delta = 0.06) polygon(pts);
    paint("trim") {
        translate([x, W, WS - 0.2]) linear_extrude(0.35) offset(delta = 0.15) polygon(pts);
        translate([x, W, top - 0.45]) linear_extrude(0.45) offset(delta = 0.2) polygon(pts);
        translate([x, W, 0.5]) linear_extrude(0.4) offset(delta = 0.15) polygon(pts);
    }
    paint("glass") translate([x - fw / 2 + 0.4, W + d - 0.04, WS]) cube([fw - 0.8, 0.12, WH - 0.4]);
    paint("sash") {
        translate([x - 0.12, W + d, WS]) cube([0.24, 0.12, WH - 0.4]);
        translate([x - fw / 2 + 0.4, W + d, WS + (WH - 0.4) / 2 - 0.08]) cube([fw - 0.8, 0.12, 0.16]);
    }
    for (s = [-1, 1]) {
        p0 = [s * w / 2, 0]; p1 = [s * (w / 2 - d * 0.6), d]; m = (p0 + p1) / 2;
        paint("glass") translate([x + m[0], W + m[1], WS]) rotate([0, 0, atan2(p1[1] - p0[1], p1[0] - p0[0])])
            translate([-0.8, -0.06, 0]) cube([1.6, 0.12, WH - 0.4]);
    }
}

// ---- wall dressing: vertical-board wainscot, shingle frieze band, shingled gables ---------
// drawn on a wall in its own (u along the wall, z up) plane, then placed on each face
module wain2d(len) for (u = [0 : 0.5 : len - 0.45]) translate([u + 0.03, 0.9]) square([0.44, WS - 0.2 - 0.9]);
module shingles(len, z0, z1) for (z = [z0 : 0.42 : z1 - 0.05])          // courses: thick butt, thin top
    hull() { translate([0, z, 0]) cube([len, 0.01, 0.1]); translate([0, min(z + 0.42, z1) - 0.01, 0]) cube([len, 0.01, 0.03]); }
module gable_shingles() intersection() {
    shingles(W, PLATE, PLATE + R * W / 2);
    linear_extrude(1) polygon([[0, PLATE], [W, PLATE], [W / 2, PLATE + R * W / 2 - 0.2]]);
}
module long_dress(len) { paint("wainscot") linear_extrude(0.07) wain2d(len); paint("walls") shingles(len, HEAD, PLATE); }
module dressing() FT() {
    translate([0, 0, 0]) rotate([90, 0, 0]) long_dress(L);                          // town face (-y)
    translate([L, W, 0]) rotate([90, 0, 180]) long_dress(L);                        // track face (+y)
    for (e = [0, 1]) translate(e ? [L, 0, 0] : [0, W, 0]) rotate([90, 0, e ? 90 : -90]) {
        paint("wainscot") linear_extrude(0.07) wain2d(W);
        paint("walls") { shingles(W, HEAD, PLATE); gable_shingles(); }
    }
}

// ---- gable ends: infill, apex drop, name board ---------------------------------------------
module gable_wall(x0) FT() paint("walls")
    translate([x0, 0, PLATE]) rotate([90, 0, 90]) linear_extrude(0.5) polygon([[0, 0], [W, 0], [W / 2, R * W / 2]]);
module gable_trim(e) FT() {              // e 0 waiting-room end (x = 0), 1 freight end (x = L)
    dx = e ? L + 0.1 : -0.25;
    paint("trim") {
        translate([dx, W / 2 - 0.2, PLATE + R * W / 2 - 3]) cube([0.15, 0.4, 2.9]);           // apex drop
        translate([dx, -0.1, HEAD - 0.1]) cube([0.15, W + 0.2, 0.35]);                         // frieze board
    }
    paint("sign") translate([e ? L + 0.1 : -0.25, W / 2 - 5, PLATE + 0.4]) cube([0.15, 10, 1.5]);
    paint("letters") translate([e ? L + 0.23 : -0.35, 0, 0]) rotate([90, 0, 90])
        linear_extrude(0.12) translate([W / 2, PLATE + 1.15]) mirror([e ? 0 : 1, 0])
            resize([min(9, 0.66 * len(NAME)), 0], auto = [true, true])
                text(NAME, size = 0.9, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}
module frieze_boards() FT() paint("trim") {      // board at the window heads along both long walls
    translate([-0.15, -0.2, HEAD - 0.1]) cube([L + 0.3, 0.2, 0.35]);
    translate([-0.15, W, HEAD - 0.1]) cube([L + 0.3, 0.2, 0.35]);
}

// ---- roof: flat panels with shingle courses, fascia and barge boards -----------------------
module roof_panel(Lr, S) FT() {
    paint("roof") difference() {
        cube([Lr, S, T]);
        for (v = [0.42 : 0.42 : S - 0.2]) translate([-1, v, T - 0.05]) cube([Lr + 2, 0.06, 0.2]);
    }
    paint("trim") {
        translate([0, S - 0.22, -0.6]) cube([Lr, 0.22, 0.6]);
        translate([0, 0, -0.75]) cube([0.22, S, 0.75]);
        translate([Lr - 0.22, 0, -0.75]) cube([0.22, S, 0.75]);
    }
}
module roof_place(xa, yc, ztop, s) translate([ft(xa), ft(yc), ft(ztop)])
    mirror([0, s ? 0 : 1, 0]) rotate([-A, 0, 0]) translate([0, 0, -ft(T)]) children();
MRUN = W / 2 + OV;  MS = MRUN / cos(A);  MLR = L + 2 * RAKE;
module main_roof() for (s = [0, 1]) roof_place(-RAKE, W / 2, RIDGE, s) roof_panel(MLR, MS);

// ---- chimneys: stand on the ridge, V-notched underneath -------------------------------------
module chimney(x) FT() paint("chimney") intersection() {
    union() { translate([x - 0.8, W / 2 - 0.8, RIDGE - 1.5]) cube([1.6, 1.6, 4.5]);
              translate([x - 1, W / 2 - 1, RIDGE + 2.5]) cube([2, 2, 0.5]); }
    translate([x - 2, 0, 0]) rotate([90, 0, 90]) linear_extrude(4)
        polygon([[W / 2 - 3, RIDGE - 3 * R], [W / 2, RIDGE], [W / 2 + 3, RIDGE - 3 * R], [W / 2 + 3, 40], [W / 2 - 3, 40]]);
}

// ---- platform -------------------------------------------------------------------------------
module platform() FT() paint("platform") difference() {
    translate([PL[0], W, 0]) cube([PL[1], PL[2], PL[3]]);
    if (ERA == 1) for (x = [PL[0] + 0.5 : 0.5 : PL[0] + PL[1] - 0.2]) translate([x, W - 1, PL[3] - 0.06]) cube([0.05, PL[2] + 2, 1]);
}

// ---- the depot body (walls and everything on them, no roof) ---------------------------------
module body() {
    depot(blocks = [MAIN], wins = WINS, doors = DOORS);
    op_bay();
    dressing();  frieze_boards();
    gable_wall(0);  gable_wall(L - 0.5);
    gable_trim(0);  gable_trim(1);
}

module assembled() {
    body(); brackets(); main_roof();
    for (x = CHIMS) chimney(x);
    platform();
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
EH = RIDGE + 0.2;                        // end wall height with gable
module kit() {
    if (PART == "wall_track") tiles(L + 1, PLATE + 0.1)
        translate([ft(0.5), ft(PLATE), -ft(W - 0.5)]) rotate([90, 0, 0])
            intersection() { body(); fbox(-0.5, W - 0.5, 0, L + 1, BAY[2] + 1.5, PLATE); }
    if (PART == "wall_town") tiles(L + 1, PLATE + 0.1)
        translate([ft(0.5), 0, ft(0.5)]) rotate([-90, 0, 0])
            intersection() { body(); fbox(-0.5, -1, 0, L + 1, 1.5, PLATE); }
    if (PART == "end_waiting") tiles(EH, W + 1)
        translate([0, ft(0.5), ft(0.5)]) rotate([0, 90, 0])
            intersection() { body(); union() { fbox(-0.6, 0.5, 0, 1.1, W - 1, PLATE); fbox(-0.6, -0.5, PLATE, 1.1, W + 1, 10); } }
    if (PART == "end_freight") tiles(EH, W + 1)
        translate([ft(EH), ft(0.5), -ft(L - 0.5)]) rotate([0, -90, 0])
            intersection() { body(); union() { fbox(L - 0.5, 0.5, 0, 1.1, W - 1, PLATE); fbox(L - 0.5, -0.5, PLATE, 1.1, W + 1, 10); } }
    if (PART == "floor") tiles(L - 1, W - 1) FT() paint("foundation") cube([L - 1.02, W - 1.02, 0.4]);
    if (PART == "roof") tiles(MLR, MS) translate([0, ft(MS), ft(T)]) rotate([180, 0, 0]) roof_panel(MLR, MS);
    if (PART == "chimneys") for (i = [0 : len(CHIMS) - 1]) translate([i * ft(3), 0, ft(RIDGE + 3)])
        rotate([180, 0, 0]) translate([-ft(CHIMS[i]), -ft(W / 2), 0]) chimney(CHIMS[i]);
    if (PART == "brackets") {           // eave braces then the 4 gable braces, in sheets that fit BED
        n = len(BRK[0]) + len(BRK[1]);  cols = max(1, floor(BED / ft(4.8)));  rows = max(1, floor(BED / ft(5.6)));
        per = cols * rows;  sheets = ceil((n + 4) / per);
        echo(str("brackets: ", n, " eave + 4 gable braces on ", sheets, " sheet(s)"));
        for (i = [0 : n + 3]) let (k = floor(i / per), j = i % per)
            if (SECTION == 0 || SECTION == k + 1)
                translate([SECTION == 0 ? k * (ft(cols * 4.8) + 8) : 0, 0, 0]) FT() paint("trim")
                    translate([(j % cols) * 4.8 + 0.4, floor(j / cols) * 5.6, 0])
                        if (i < n) translate([0, -PLATE + 5.0]) linear_extrude(0.3) bracket2d();
                        else translate([0, -GZ + 4.0]) linear_extrude(0.3) gbracket2d();
    }
    if (PART == "platform") tiles(PL[1], PL[2]) translate([-ft(PL[0]), -ft(W), 0]) platform();
}

if (PART == "all") assembled(); else kit();
echo(str("Marcellus depot at 1:", SCALE, ": ", round(ft(L)), " x ", round(ft(W)), " mm body, ",
         round(ft(PL[1])), " mm platform, ridge ", round(ft(RIDGE)), " mm high, ",
         len(BRK[0]) + len(BRK[1]), " eave brackets"));
