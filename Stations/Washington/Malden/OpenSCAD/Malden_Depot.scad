// =====================================================================
//  MILWAUKEE ROAD - MALDEN, WASH. DIVISION DEPOT (1909)
//  Headquarters of the Columbia Division (Avery - Cle Elum) 1909 - about 1918. Whitman County.
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL from photos; no plan of this depot found.
//
//  KNOWN (photos and histories)
//   - Built 1909 with the roundhouse (HistoryLink 23552; spokanehistorical 421). The dispatcher's
//     office was in the depot ATTIC until the headquarters building went up in 1911
//     (milwelectric.org Malden tour, c.1910 photo). Taken down in the 1970s-80s.
//   - Photos: postcard "C.M.&P.S. Ry. Station, Malden, Wash." (about 1909-10, C.F. Ledbetter),
//     first Olympian 29 May 1911 (two views from the track side), 29 Nov 1974 town side in colour
//     (D. Klawunder, Cascade Rail Foundation CRF-DEK-CT-0055).
//   - One storey wood frame, drop siding with a wainscot below the belt course, wide eaves on
//     knee brackets. HIP roofs: a long low hip over most of the building and a TALLER hip over
//     the west part (the attic office). 1974: one chimney on the tall roof, one chimney and a round
//     ventilator on the low roof; about 1910: three chimneys. MALDEN name board on the end wall.
//   - 1974 colours: cream body, white fascia and trim, weathered dark wainscot, green shingles.
//   - MPL 8512 (Kittitas 1909 sheet) notes its office partition was also used at Malden.
//  ESTIMATE (to check against a plan, ICC valuation notes or a Sanborn map)
//   - Size 110 x 24 ft; tall block 40 ft long at the west end; wall 12 ft; pitches 6/12 low roof,
//     9/12 tall roof; eave 3 ft.
//   - Every door and window place (counted from the 1974 photo for the town side; track side
//     from the postcard and the 1911 views), the operator's bay, room use.
//   - About 1910 colours (dark body, dark trim) are a guess from the tones of a tinted postcard.
//   - Platform 220 x 16 ft.
//
//  x along the track, x = 0 WEST end, y = 0 town side, track side +y, feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.  ERA 1 = about 1910 (three chimneys, plank platform, dark colours),
//  ERA 2 = 1974 (two chimneys and a ventilator, cream and green).
//  PART: "all" (assembled, coloured) or a kit part laid out for printing:
//    "body" (hollow walls with doors, windows, brackets; cut in pieces along the length),
//    "roof" (both hip roofs in one hollow shell, cut to the bed), "chimneys", "platform".
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
// =====================================================================
SCALE   = 29;
PART    = "all";
SECTION = 0;
BED     = 240;      // usable print bed, mm
ERA     = 2;
COL_SIGN   = "#ECE8DC";
COL_LETTER = "#1E1E1E";
COL_WAIN   = ERA == 2 ? "#6F6152" : "#4A3328";   // set before the include so PAINTS can use it
include <../../../_common/rsw_depot.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
FLOOR = 1.5;

COL_BODY = ERA == 2 ? "#DED5BB" : "#6E4433";   // cream 1974 / dark red-brown about 1910 (estimate)
COL_TRIM = ERA == 2 ? "#ECEAE2" : "#3E2C22";
COL_ROOF = ERA == 2 ? "#4E6A4B" : "#54504A";
COL_DOOR = ERA == 2 ? "#5E6B5A" : "#3E2C22";
COL_SASH = ERA == 2 ? "#ECEAE2" : "#3E2C22";
COL_PLAT = ERA == 2 ? "#55534F" : "#8A7A66";
PAINTS = [["walls", COL_BODY], ["wainscot", COL_WAIN], ["trim", COL_TRIM], ["roof", COL_ROOF], ["glass", COL_GLASS],
          ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT], ["chimney", COL_BRICK],
          ["sash", COL_SASH], ["sign", COL_SIGN], ["letters", COL_LETTER], ["iron", "#8C8F90"],
          ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE]];

L = 110;  W = 24;  PLATE = 12;  OV = 3;
LA = 40;  RA = 0.75;  RB = 0.5;                 // tall west block length, roof rises per ft
A = [0,  LA,     0, W, PLATE, RA, 5, OV, 0];     // roof kind 5: roofs drawn below so the kit can lift them off
B = [LA, L - LA, 0, W, PLATE, RB, 5, OV, 0];
PLATE_A = PLATE + OV * (RA - RB);                // roof plate of the tall block, so both eaves line up
RIDGE_A = PLATE - OV * RB + RA * (W / 2 + OV);  // top of each roof (eave is OV*rise below the plate)
RIDGE_B = PLATE - OV * RB + RB * (W / 2 + OV);
WH = 5.4;  WS = 5.6;                             // window height and sill above grade

// town side (0) from the 1974 photo; track side (1) from the postcard and 1911 views
WINS = concat(
    [for (x = [5, 11, 17, 23, 33, 38, 44, 50, 73, 79]) [x, 0, 3, WH, WS]],
    [[57, 0, 2.2, 2.4, 8.0], [103, 0, 6, 3.2, 7.4]],
    [for (x = [6, 14, 22, 34, 46]) [x, 1, 3, WH, WS]],
    [for (x = [68 : 3.6 : 89]) [x, 1, 2.4, WH + 0.6, WS - 0.4]],                // waiting room: close-set tall sash
    [for (s = [2, 3], y = [7, 17]) [y, s, 3, WH, WS]]);
DOORS = [[63.5, 0, 3.5, 7.5, 0], [67, 0, 3.2, 7.5, 0], [87, 0, 3.5, 7.5, 0],
         [28, 1, 3.5, 7.5, 0], [62, 1, 3.5, 7.5, 0], [95, 1, 3.5, 7.5, 0], [104, 1, 6, 8, 1],
         [12, 3, 3.5, 7.5, 0]];
BAY = [54, 1, 10, 2.5];                           // operator's bay, track side (estimate)
CHIMS = ERA == 2 ? [[27, 12, RIDGE_A + 2.5], [87, 14, RIDGE_B + 2.2]]
                 : [[24, 12, RIDGE_A + 2.5], [36, 12, RIDGE_A + 2.5], [87, 14, RIDGE_B + 2.2]];
VENT = [76, 8];                                   // round roof ventilator (1974)
PL = [-30, 220, 16, 0.8];                         // platform x0, length, width, height

// ---- roofs (own module so the kit can print them apart) -------------------------------
module roofs() { roof(A[0], A[1], A[2], A[3], PLATE_A, RA, 0, OV); roof(B[0], B[1], B[2], B[3], PLATE, RB, 0, OV); }
module roof_solids() union() { roof_solid(-OV, LA + 2 * OV, -OV, W + 2 * OV, PLATE - OV * RB, RA, 0);
                              roof_solid(LA - OV, L - LA + 2 * OV, -OV, W + 2 * OV, PLATE - OV * RB, RB, 0); }
module roof_shell() paint("roof") difference() {          // hollow shell for printing, 0.8 ft thick
    roof_solids();
    translate([0, 0, -ft(0.8)]) union() {
        roof_solid(-OV + 0.8, LA + 2 * OV - 1.6, -OV + 0.8, W + 2 * OV - 1.6, PLATE - OV * RB, RA, 0);
        roof_solid(LA - OV + 0.8, L - LA + 2 * OV - 1.6, -OV + 0.8, W + 2 * OV - 1.6, PLATE - OV * RB, RB, 0); }
}

// ---- knee brackets under the eaves (every 6 ft clear of openings) -------------------------
OPEN = concat(WINS, DOORS);
function clear(x, s) = len([for (o = OPEN) if (o[1] == s && abs(x - o[0]) < o[2] / 2 + 0.6) 1]) == 0
                       && (s == 0 || abs(x - BAY[0]) > BAY[2] / 2 + 1);
module brackets() paint("trim") {
    for (s = [0, 1], x = [2.5 : 5.5 : L - 2]) if (clear(x, s)) {
        soffit = PLATE - OV * RB - 0.6;
        translate([ft(x), s ? ft(W) : 0, ft(soffit - 1.8)]) rotate([0, 0, s ? 0 : 180]) bracket(OV * 0.8, 1.8);
    }
    for (e = [0, 1], y = [3, 12, 21]) {
        soffit = PLATE - OV * RB - 0.6;
        translate([e ? ft(L) : 0, ft(y), ft(soffit - 1.8)]) rotate([0, 0, e ? -90 : 90]) bracket(OV * 0.8, 1.8);
    }
}
// wainscot band below the belt course (darker paint in both eras)
module wainscot() paint("wainscot") difference() {
    fbox(-0.1, -0.1, 0.9, L + 0.2, W + 0.2, FLOOR + WAIN - 1.1);
    fbox(0.2, 0.2, 0, L - 0.4, W - 0.4, 10);
}
// operator's bay with its own little hip roof under the eave
module op_bay() {
    bay(B, BAY[0], 1, BAY[2], BAY[3], PLATE, 0);
    paint("roof") hull() { fbox(BAY[0] - BAY[2] / 2 - 0.3, W, PLATE - OV * RB - 1.4, BAY[2] + 0.6, BAY[3] + 0.4, 0.3);
                           fbox(BAY[0] - BAY[2] / 2 + 1, W, PLATE - OV * RB - 0.7, BAY[2] - 2, 0.3, 0.3); }
}
module name_board(e) {                              // MALDEN board on each end wall
    paint("sign") translate([e ? ft(L) : -ft(0.15), ft(W / 2 - 4), ft(9.4)]) cube([ft(0.15), ft(8), ft(1.3)]);
    paint("letters") translate([e ? ft(L + 0.13) : -ft(0.25), ft(W / 2), ft(10.05)]) rotate([90, 0, e ? 90 : -90])
        linear_extrude(ft(0.12)) text("MALDEN", size = ft(0.8), font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}
module chimney(c) paint("chimney") {
    fbox(c[0] - 0.9, c[1] - 0.9, PLATE, 1.8, 1.8, c[2] - PLATE);
    fbox(c[0] - 1.1, c[1] - 1.1, c[2] - 0.5, 2.2, 2.2, 0.5);
}
module vent() paint("iron") {                       // round ventilator on the low roof (ERA 2)
    z = PLATE - OV * RB + RB * (VENT[1] + OV) ;
    translate([ft(VENT[0]), ft(VENT[1]), ft(z - 1)]) cylinder(r = ft(0.9), h = ft(3.2), $fn = 24);
    translate([ft(VENT[0]), ft(VENT[1]), ft(z + 2.2)]) cylinder(r1 = ft(1.4), r2 = ft(0.5), h = ft(1), $fn = 24);
}
module platform() paint("platform") difference() {
    fbox(PL[0], W, 0, PL[1], PL[2], PL[3]);
    if (ERA == 1) for (x = [PL[0] + 0.5 : 0.55 : PL[0] + PL[1] - 0.2]) fbox(x, W - 1, PL[3] - 0.06, 0.05, PL[2] + 2, 1);
}

// the depot body: walls with openings and trim, no roofs
module body() {
    depot(blocks = [A, B], wins = WINS, doors = DOORS, main = 1);
    wainscot(); brackets(); op_bay();
    name_board(0); name_board(1);
}
// hollow body for printing: 0.6 ft walls, open bottom, 0.4 ft floor ledge
module body_shell() difference() {
    body();
    fbox(0.6, 0.6, -1, L - 1.2, W - 1.2, PLATE + 1);
}

module assembled() {
    body(); roofs();
    for (c = CHIMS) chimney(c);
    if (ERA == 2) vent();
    platform();
}

// ---- kit: cut parts to the print bed ---------------------------------------------------------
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
module kit() {
    // body stands upright; pieces are cut across the length (glue the joints, a floor card inside helps)
    if (PART == "body") tiles(L + 4, W + 8) translate([ft(2), ft(4), 0]) body_shell();
    if (PART == "roof") tiles(L + 2 * OV, W + 2 * OV) translate([ft(OV), ft(OV), -ft(PLATE - OV * RB)]) roof_shell();
    if (PART == "chimneys") for (i = [0 : len(CHIMS) - 1]) translate([i * ft(4), 0, 0])
        translate([-ft(CHIMS[i][0]), -ft(CHIMS[i][1]), -ft(PLATE)]) difference() { chimney(CHIMS[i]); roof_solids(); }   // sits on the roof
    if (PART == "platform") tiles(PL[1], PL[2]) translate([-ft(PL[0]), -ft(W), 0]) platform();
}

if (PART == "all") assembled(); else kit();
echo(str("Malden depot at 1:", SCALE, ": ", round(ft(L)), " x ", round(ft(W)), " mm body, ridge ",
         round(ft(RIDGE_A)), " mm high, platform ", round(ft(PL[1])), " mm"));
