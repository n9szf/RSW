// =====================================================================
//  MILWAUKEE ROAD - OTHELLO, WASH. PASSENGER DEPOT AND LUNCHROOM (about 1910)
//  Division point at the EAST end of the Coast Division electrification (Othello - Avery
//  was never wired). Adams County. Rib Side Works, 8 Dec 2026. FIRST SHAPE MODEL.
//
//  KNOWN
//   - 25 x 125 ft, one storey, wood frame (City of Othello history timeline). Crew lunchroom
//     ("Interstate beanery", later "the Beanery") in the NORTH half (timeline; Big Bend
//     Railroad History, Hanford Branch post, 1913 excursion lunch "in the depot").
//   - Main line on the track side; railroad west = compass south here (milwelectric.org
//     Othello tour, 1910 Asahel Curtis view). Separate freight depot existed (HistoryLink 22988).
//   - Photos 1910 (Curtis), 1913 (Trade Extension excursion), about 1958 (Ainsworth WWA-0398),
//     1976 (Gary Brown), 1977-80 (brownlg34 on Flickr, "OTHELLO__Lineside buildings" album):
//     straight GABLE roof with the ridge along the track, wide eaves on diagonal knee braces,
//     bead-board wainscot with drop siding above, tall 1-over-1 sash, brick chimneys on the
//     ridge, king-post stick truss in each gable with the OTHELLO name board under it,
//     a lower gabled annex on the north end (1976-1980 photos, not in 1913), light body with
//     dark trim and a dark roof in the 1958-1980 photos.
//   - Gone: the city timeline says no railroad structures were left by 1999; the site by Main
//     Street is empty on Google Earth (Feb 2026 imagery).
//  ESTIMATE (no plan found; MPL digital collections have no Othello drawing, Dec 2026)
//   - wall height 12 ft, roof pitch 5.4/12, eave 4 ft, rake 2 ft, every door and window place
//     and size, the operator's bay (place and size), room layout south half (baggage room at
//     the south end, waiting rooms, office), chimney count/places, annex size 12 x 17 ft,
//     platform size, ALL colours.
//
//  x along the track, x = 0 SOUTH (railroad west) end, y = 0 town side, track side +y, feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.  ERA 1 = 1910-1940 (no annex, plank platform),
//  ERA 2 = 1950-1980 (north annex, paved platform).
//  PART: "all" (assembled, coloured) or a kit part laid flat for printing:
//    "wall_track", "wall_town", "end_south", "end_north", "floor", "roof" (print 2),
//    "chimneys", "brackets", "annex" (ERA 2), "platform".
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
// =====================================================================
SCALE   = 29;
PART    = "all";
SECTION = 0;
BED     = 240;      // usable print bed, mm
ERA     = 2;
COL_SIGN   = "#ECE8DC";
COL_LETTER = "#1E1E1E";
include <../../../_common/rsw_depot.scad>

// colours from the 1958-1980 photos (ESTIMATE): light body, dark trim, dark roof
COL_BODY = "#D6D2C6";  COL_TRIM = "#4A4540";  COL_ROOF = "#4B4946";
COL_DOOR = "#4A4540";  COL_PLAT = "#8A857C";
PAINTS = [["walls", COL_BODY], ["trim", COL_TRIM], ["roof", COL_ROOF], ["glass", COL_GLASS],
          ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT], ["chimney", COL_BRICK],
          ["sash", COL_SASH], ["sign", COL_SIGN], ["letters", COL_LETTER],
          ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE]];

L = 125;  W = 25;  PLATE = 12;  R = 0.45;  OV = 4;  RAKE = 2;  T = 0.5;
A  = atan(R);  RT = T / cos(A);
RIDGE = PLATE + RT + R * W / 2;          // top of the roof at the ridge
ANNEX = ERA == 2;
AL = 12;  AY0 = 4;  AW = 17;  APLATE = 10;  AOV = 1.5;
WH = 5.4;  WS = 5.4;                     // tall sash: height, sill above grade
CHIMS = [30, 72, 110];
PL = [-20, 190, 16, 1.2];                // platform: x0, length, width, height

MAIN = [0, L, 0, W, PLATE, R, 5, OV, 0];
WINS = concat(
    [for (x = [21, 34, 50, 60, 66, 84, 92, 100, 108, 116]) [x, 1, 3, WH, WS]],     // track side
    [for (x = [22, 30, 38, 46, 54, 70, 78, 86, 104, 112, 120]) [x, 0, 3, WH, WS]], // town side
    [for (s = [2, 3], y = [6, 19]) [y, s, 3, WH, WS]]);                             // ends
DOORS = [[10, 1, 6, 8, 1], [29, 1, 3.5, 7.5, 0], [55, 1, 3.5, 7.5, 0], [77, 1, 3.5, 7.5, 0],
         [10, 0, 6, 8, 1], [62, 0, 3.5, 7.5, 0], [96, 0, 3.5, 7.5, 0]];
BAY = [42, 12, 2.5];                     // operator's bay, track side: x, width, depth

module FT() scale(304.8 / SCALE) children();
module bar(p, q, t) hull() { translate(p) square(t, center = true); translate(q) square(t, center = true); }

// ---- eave brackets: placed every >= 6.5 ft where no opening is under them ----------------
OPEN = concat(WINS, DOORS);
function clear(x, s) = len([for (o = OPEN) if (o[1] == s && abs(x - o[0]) < o[2] / 2 + 0.7) 1]) == 0
                       && (s == 0 || abs(x - BAY[0]) > BAY[1] / 2 + 1.5);
function brk(s, x = 3, last = -99) = x > L - 3 ? [] :
    (clear(x, s) && x - last >= 6.5) ? concat([x], brk(s, x + 1, x)) : brk(s, x + 1, last);
BRK = [brk(0), brk(1)];
module bracket2d() {                     // knee brace in the (reach, z) plane, under the eave
    bar([0.15, 8.4], [0.15, PLATE - 0.15], 0.3);
    bar([0.15, 8.9], [2.6, PLATE - 2.6 * R - 0.15], 0.3);
    bar([0.15, PLATE - 0.15], [3.0, PLATE - 3.0 * R - 0.15], 0.3);
}
GZ = PLATE + R * 1.5 - 0.15;             // underside of the rake 1.5 ft in from a corner
module gbracket2d() {                    // brace under the gable rake overhang
    bar([0.15, GZ - 3.2], [0.15, GZ], 0.3);
    bar([0.15, GZ - 2.7], [1.6, GZ], 0.3);
    bar([0.15, GZ], [1.8, GZ], 0.3);
}
module brackets() FT() paint("trim") {
    for (x = BRK[1]) translate([x - 0.15, W, 0]) rotate([90, 0, 90]) linear_extrude(0.3) bracket2d();
    for (x = BRK[0]) translate([x - 0.15, 0, 0]) mirror([0, 1, 0]) rotate([90, 0, 90]) linear_extrude(0.3) bracket2d();
    for (y = [1.5, W - 1.5]) {
        translate([0, y - 0.15, 0]) rotate([90, 0, 180]) linear_extrude(0.3) gbracket2d();
        if (!ANNEX) translate([L, y + 0.15, 0]) rotate([90, 0, 0]) linear_extrude(0.3) gbracket2d();
    }
}

// ---- operator's bay (own module so it stays under the eave) --------------------------------
module op_bay() FT() {
    x = BAY[0]; w = BAY[1]; d = BAY[2]; top = PLATE - d * R - 0.15;
    pts = [[-w / 2, 0], [w / 2, 0], [w / 2 - d * 0.7, d], [-w / 2 + d * 0.7, d]];
    fw = w - 2 * d * 0.7;
    paint("walls") translate([x, W - 0.01, 0.5]) linear_extrude(top - 0.5) polygon(pts);
    paint("trim") {
        translate([x, W, FLOOR + WAIN - 0.2]) linear_extrude(0.35) offset(delta = 0.15) polygon(pts);
        translate([x, W, top - 0.45]) linear_extrude(0.45) offset(delta = 0.2) polygon(pts);
        translate([x, W, 0.5]) linear_extrude(0.4) offset(delta = 0.15) polygon(pts);
    }
    paint("glass") translate([x - fw / 2 + 0.4, W + d - 0.04, WS]) cube([fw - 0.8, 0.12, WH - 0.6]);
    paint("sash") for (k = [1, 2]) translate([x - fw / 2 + 0.4 + k * (fw - 0.8) / 3 - 0.12, W + d, WS]) cube([0.24, 0.12, WH - 0.6]);
    for (s = [-1, 1]) {
        p0 = [s * w / 2, 0]; p1 = [s * (w / 2 - d * 0.7), d]; m = (p0 + p1) / 2;
        paint("glass") translate([x + m[0], W + m[1], WS]) rotate([0, 0, atan2(p1[1] - p0[1], p1[0] - p0[0])])
            translate([-0.8, -0.06, 0]) cube([1.6, 0.12, WH - 0.6]);
    }
}

// ---- gable ends: infill, king-post stick truss, OTHELLO name board -------------------------
module gable_wall(x0, y0, w, plate) FT() paint("walls")
    translate([x0, y0, plate]) rotate([90, 0, 90]) linear_extrude(0.5) polygon([[0, 0], [w, 0], [w / 2, R * w / 2]]);
module truss2d() {
    bar([0.2, PLATE - 0.2], [W - 0.2, PLATE - 0.2], 0.5);                     // tie
    bar([W / 2, PLATE - 0.2], [W / 2, PLATE + R * W / 2 - 0.3], 0.45);        // king post
    for (s = [-1, 1]) bar([W / 2, PLATE + 0.6], [W / 2 + s * 6, PLATE + R * (W / 2 - 6) - 0.3], 0.35);
    for (s = [-1, 1]) bar([W / 2 + s * 3.2, PLATE - 0.2], [W / 2 + s * 3.2, PLATE + R * (W / 2 - 3.2) - 0.3], 0.3);
}
module gable_trim(e) FT() {              // e 0 south end (x = 0), 1 north end (x = L)
    xo = e ? L : 0;  dir = e ? 1 : -1;
    paint("trim") translate([e ? L : -0.3, 0, 0]) rotate([90, 0, 90]) linear_extrude(0.3) truss2d();
    if (!(e && ANNEX)) {
        paint("sign") translate([e ? L : -0.15, W / 2 - 4.5, PLATE - 2.1]) cube([0.15, 9, 1.4]);
        paint("letters") translate([e ? L + 0.13 : -0.25, 0, 0]) rotate([90, 0, 90])
            linear_extrude(0.12) translate([W / 2, PLATE - 1.4]) mirror([e ? 0 : 1, 0])
                text("OTHELLO", size = 0.85, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
    }
}

// ---- roof: flat panels with shingle courses, fascia and barge boards -----------------------
module roof_panel(Lr, S, blo = true, bhi = true) FT() {
    paint("roof") difference() {
        cube([Lr, S, T]);
        for (v = [0.42 : 0.42 : S - 0.2]) translate([-1, v, T - 0.05]) cube([Lr + 2, 0.06, 0.2]);
    }
    paint("trim") {
        translate([0, S - 0.22, -0.55]) cube([Lr, 0.22, 0.55]);
        if (blo) translate([0, 0, -0.7]) cube([0.22, S, 0.7]);
        if (bhi) translate([Lr - 0.22, 0, -0.7]) cube([0.22, S, 0.7]);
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

// ---- annex (ERA 2), north end ---------------------------------------------------------------
ABLK = [L, AL, AY0, AW, APLATE, R, 5, 2, 0];
ARIDGE = APLATE + RT + R * AW / 2;
module annex() {
    block(ABLK);
    on_face(ABLK, L + 6, 1) window(3, 5, 3.5);
    on_face(ABLK, L + 6, 0) window(3, 5, 3.5);
    on_face(ABLK, AY0 + AW / 2, 3) door(3.5, 7, 0);
    gable_wall(L + AL - 0.5, AY0, AW, APLATE);
    for (s = [0, 1]) roof_place(L, AY0 + AW / 2, ARIDGE, s) roof_panel(AL + 1.5, (AW / 2 + AOV) / cos(A), false, true);
}

// ---- platform -------------------------------------------------------------------------------
module platform() FT() paint("platform") difference() {
    translate([PL[0], W, 0]) cube([PL[1], PL[2], PL[3]]);
    if (ERA == 1) for (y = [W + 0.5 : 0.5 : W + PL[2] - 0.2]) translate([PL[0] - 1, y, PL[3] - 0.06]) cube([PL[1] + 2, 0.05, 1]);
}

// ---- the depot body (walls and everything on them, no roof) ---------------------------------
module body() {
    depot(blocks = [MAIN], wins = WINS, doors = DOORS);
    op_bay();
    gable_wall(0, 0, W, PLATE);  gable_wall(L - 0.5, 0, W, PLATE);
    gable_trim(0);  gable_trim(1);
}

module assembled() {
    body(); brackets(); main_roof();
    for (x = CHIMS) chimney(x);
    platform();
    if (ANNEX) annex();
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
            intersection() { body(); fbox(-0.5, W - 0.5, 0, L + 1, 4, PLATE); }
    if (PART == "wall_town") tiles(L + 1, PLATE + 0.1)
        translate([ft(0.5), 0, ft(0.5)]) rotate([-90, 0, 0])
            intersection() { body(); fbox(-0.5, -1, 0, L + 1, 1.5, PLATE); }
    if (PART == "end_south") tiles(EH, W + 1)
        translate([0, ft(0.5), ft(0.5)]) rotate([0, 90, 0])
            intersection() { body(); union() { fbox(-0.6, 0.5, 0, 1.1, W - 1, PLATE); fbox(-0.6, -0.5, PLATE, 1.1, W + 1, 10); } }
    if (PART == "end_north") tiles(EH, W + 1)
        translate([ft(EH), ft(0.5), -ft(L - 0.5)]) rotate([0, -90, 0])
            intersection() { body(); union() { fbox(L - 0.5, 0.5, 0, 1.1, W - 1, PLATE); fbox(L - 0.5, -0.5, PLATE, 1.1, W + 1, 10); } }
    if (PART == "floor") tiles(L - 1, W - 1) FT() paint("foundation") cube([L - 1.02, W - 1.02, 0.4]);
    if (PART == "roof") tiles(MLR, MS) translate([0, ft(MS), ft(T)]) rotate([180, 0, 0]) roof_panel(MLR, MS);
    if (PART == "chimneys") for (i = [0 : len(CHIMS) - 1]) translate([i * ft(3), 0, ft(RIDGE + 3)])
        rotate([180, 0, 0]) translate([-ft(CHIMS[i]), -ft(W / 2), 0]) chimney(CHIMS[i]);
    if (PART == "brackets") FT() paint("trim") {
        n = len(BRK[0]) + len(BRK[1]);
        for (i = [0 : n - 1]) translate([(i % 10) * 3.6, floor(i / 10) * 5, 0]) translate([0, -8.2]) linear_extrude(0.3) bracket2d();
        for (i = [0 : 3]) translate([i * 2.6, -10, 0]) translate([0, -GZ + 3.4]) linear_extrude(0.3) gbracket2d();
    }
    if (PART == "annex" && ANNEX) tiles(AL + 2, AW + 4) translate([-ft(L - 0.01), -ft(AY0 - 2), 0]) annex();
    if (PART == "platform") tiles(PL[1], PL[2]) translate([-ft(PL[0]), -ft(W), 0]) platform();
}

if (PART == "all") assembled(); else kit();
echo(str("Othello depot at 1:", SCALE, ": ", round(ft(L)), " x ", round(ft(W)), " mm body, ",
         round(ft(PL[1])), " mm platform, ridge ", round(ft(RIDGE)), " mm high"));
