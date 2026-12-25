// =====================================================================
//  MILWAUKEE ROAD - CEDAR FALLS, WASH. DEPOT (c. 1910-1988)
//  C.M.&P.S. / C.M.&St.P. wood depot at the Cedar Falls yard, west slope of Snoqualmie Pass,
//  next to Substation No. 26 (Cedar_Falls_Substation.scad). Rib Side Works, 9 Dec 2026.
//  FIRST SHAPE MODEL from photos only. No drawing has been found (MPL has none online).
//
//  KNOWN (photos, see README)
//   - One-storey frame depot with a steep HIP roof, wide eaves and one brick chimney on the ridge.
//   - At the east end a lower, flatter HIP roof covers what was first an OPEN PASSENGER SHELTER
//     on square columns (1910-1915 photos: Snoqualmie Valley Museum PO.094.0002, PO.092.0031,
//     Dorpat). "CEDAR FALLS" is lettered on the shelter's eave board (track side and east end).
//   - The main room has a long band of tall windows on the track side; dark wainscot below the
//     sills, a light frieze above the window heads.
//   - By the 1970s the shelter is closed in with siding and holds the freight room: a door in the
//     east end with a "CEDAR FALLS" board above it (colour slide Dec 1973, Flickr tigerzombie
//     8065725219; brownlg34 5762561364 late 1970s). Walls off-white vertical boards over a
//     blue-grey wainscot, dark shingle roof.
//   - 1912-1920s: Seattle City Light electric sign "SEATTLE - America's best lighted city - 40 miles"
//     on two poles east of the shelter (PO.094.0002, PO.092.0031).
//   - Depot built c.1910, passengers to 1961, freight office to 1980. Sold 1988, taken down and
//     rebuilt as a house in south King County (MyNorthwest). The site (south of Rattlesnake Lake,
//     east of the watershed centre entrance) is under trees today (Google Earth 5/2025).
//
//  ESTIMATE (flag - every size is scaled from photos, people about 5 ft 4 in)
//   - Body 22 ft wide; enclosed depot 44 ft long; shelter / freight end 20 ft long.
//   - Wall plate (flat soffit) 11.6 ft above grade, floor 1.3 ft, eaves 3.5 ft, main roof 9 in 12,
//     shelter roof 5.4 in 12.
//   - Every window and door place and size; the chimney place; the shelter column spacing.
//   - ERA 1 colours are a guess from b/w photos (dark wainscot, mid body, light frieze and
//     columns). ERA 2 colours follow the 1973 colour slide.
//   - SEATTLE sign size and lettering (read from 600 px snapshots).
//
//  x along the track, x = 0 WEST end, y = 0 town (back) side, track side +y, feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.  ERA 1 = 1910-1930s (open shelter, SEATTLE sign),
//  ERA 2 = 1950s-1980 (shelter closed in as the freight room).
//  PART: "all" (assembled, coloured) or a kit part laid flat for printing:
//    "wall_track", "wall_town", "end_west", "end_east", "floor", "roof_main", "roof_east",
//    "chimney", "platform",
//    ERA 1: "shelter_track", "shelter_town", "shelter_end", "seattle_sign"
//    ERA 2: "frt_track", "frt_town", "frt_end"
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
// =====================================================================
SCALE   = 29;
PART    = "all";
SECTION = 0;
BED     = 240;      // usable print bed, mm
ERA     = 1;
NAME    = "CEDAR FALLS";
COL_WAIN   = ERA == 1 ? "#3E342A" : "#7D8B96";   // wainscot: dark brown (guess) / blue-grey (1973)
COL_SIGN   = ERA == 1 ? "#E6DFC8" : "#E9E3C9";  COL_LETTER = "#1E1E1E";
include <../../../_common/rsw_depot.scad>
LAP_Z0 = 3.6;       // the lap siding starts above the band of upright boards (24 Dec 2026)

FLOOR = 1.3;  WAIN = 3.0;
COL_BODY  = ERA == 1 ? "#77684F" : "#DCDBD4";    // olive-brown (guess) / off-white (1973)
COL_TRIM  = ERA == 1 ? "#E4DCC4" : "#E9E8E2";    // cream / white
COL_ROOF  = "#4E4A46";  COL_DOOR = ERA == 1 ? "#4A3A2A" : "#BEBFB8";
COL_SASH  = ERA == 1 ? "#E4DCC4" : "#EDEDE8";
COL_PLAT  = ERA == 1 ? "#8A7A66" : "#7D7A74";
PAINTS = [["walls", COL_BODY], ["trim", COL_TRIM], ["wainscot", COL_WAIN], ["roof", COL_ROOF],
          ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH], ["sign", COL_SIGN], ["letters", COL_LETTER],
          ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["pole", "#5E4A36"]];

L1 = 44;  L2 = 20;  L = L1 + L2;  W = 22;  PLATE = 11.6;  OV = 3.5;
R1 = 0.75;  R2 = 0.45;                   // roof rise per ft: main, east end
EZ = PLATE + 0.6;                        // top of the fascia; the flat soffit is at the wall plate
RUN = W / 2 + OV;
RIDGE1 = EZ + R1 * RUN;  RIDGE2 = EZ + R2 * RUN;
WS = FLOOR + WAIN;  WH = 5.8;  WW = 2.6;  HEAD = WS + WH + 0.5;
CHIM = 16;
PL = [-12, L + 32, 12, 1.0];             // platform: x0, length, width, height (track side)

MAIN = [0, L1, 0, W, PLATE, R1, 5, OV, 0];
FRT  = [L1, L2, 0, W, PLATE, R2, 5, OV, 0];
// windows [x, side, w, h, sill]; doors [x, side, w, h, type]   (side 0 town, 1 track, 2 west, 3 east)
WINS = concat(
    [for (x = [4, 7.2, 16.2, 19.0, 21.8, 24.6, 33.5, 37.0, 40.5]) [x, 1, WW, WH, WS]],    // track side band
    [for (x = [5, 9, 21, 31, 38.5]) [x, 0, WW, WH, WS]],                                  // town side
    [[7, 2, WW, WH, WS], [15, 2, WW, WH, WS]],                                            // west end
    [[5, 3, WW, WH, WS], [17, 3, WW, WH, WS]]);                                           // east end (in the shelter)
DOORS = [[11.5, 1, 3.5, 7.5, 0], [29, 1, 3.5, 7.5, 0], [15, 0, 3, 7, 0], [11, 3, 3.5, 7.5, 0]];
// ERA 2 freight room (closed-in shelter): x along the freight room from x = L1
FWINS  = [[L1 + 6, 0, WW, WH, WS]];
FDOORS = [[L1 + 11, 1, 6, 8, 2], [W / 2, 3, 5, 7, 2]];

module FT() scale(304.8 / SCALE) children();

// ---- wall dressing: board wainscot below the belt, battens above, frieze (ERA 1) -------------
function opens(s, F) = [for (o = concat(F == 0 ? WINS : FWINS)) if (o[1] == s) [o[0] - o[2] / 2 - 0.4, o[0] + o[2] / 2 + 0.4, o[4] - 0.4, o[4] + o[3] + 0.6],
                        for (o = concat(F == 0 ? DOORS : FDOORS)) if (o[1] == s) [o[0] - o[2] / 2 - 0.4, o[0] + o[2] / 2 + 0.4, FLOOR, FLOOR + o[3] + (o[4] == 2 ? 0.4 : 1.7)]];
// one wall face drawn in its own (u along the wall, z up) plane, 0.07 ft proud
module face_dress(len, ops, top) {
    difference() {
        union() {
            paint("wainscot") for (z = [0.9 : 0.55 : WS - 0.75]) translate([0.05, z, 0]) cube([len - 0.1, 0.5, 0.07]);
            paint("walls") for (u = [0.6 : 1.1 : len - 0.4]) translate([u - 0.08, WS + 0.2, 0]) cube([0.16, top - WS - 0.2, 0.09]);
            if (ERA == 1) paint("trim") translate([0.05, HEAD, 0]) cube([len - 0.1, top - HEAD, 0.05]);
        }
        for (o = ops) translate([o[0], o[2], -1]) cube([o[1] - o[0], o[3] - o[2], 3]);
    }
}
// place it on face s of block B (u = x for long sides, u = y for ends)
module dress(B, s, F) {
    x0 = B[0]; l = B[1];
    ops = [for (o = opens(s, F)) s >= 2 ? o : [o[0] - x0, o[1] - x0, o[2], o[3]]];
    FT() if (s == 0) translate([x0, 0, 0]) rotate([90, 0, 0]) face_dress(l, ops, PLATE);
    else if (s == 1) translate([x0 + l, W, 0]) rotate([90, 0, 180]) face_dress(l, [for (o = ops) [l - o[1], l - o[0], o[2], o[3]]], PLATE);
    else if (s == 2) translate([x0, W, 0]) rotate([90, 0, -90]) face_dress(W, [for (o = ops) [W - o[1], W - o[0], o[2], o[3]]], PLATE);
    else translate([x0 + l, 0, 0]) rotate([90, 0, 90]) face_dress(W, ops, PLATE);
}

// ---- roofs: solid hip shells with a fascia band -------------------------------------------------
// hip roof over [xa, xb] (eave line), hip at the west end only if hw, at the east end only if he
module hip(xa, xb, rise, hw = true, he = true) FT() {
    rz = EZ + rise * RUN;
    paint("roof") hull() {
        translate([xa, -OV, EZ - 0.6]) cube([xb - xa, W + 2 * OV, 0.6]);
        translate([hw ? xa + RUN : xa, W / 2 - 0.05, rz - 0.6]) cube([(he ? xb - RUN : xb) - (hw ? xa + RUN : xa), 0.1, 0.6]);
    }
    paint("trim") difference() {                                 // fascia band round the eave
        translate([xa, -OV, EZ - 1.1]) cube([xb - xa, W + 2 * OV, 1.1]);
        translate([xa + (hw ? 0.25 : -1), -OV + 0.25, EZ - 2]) cube([xb - xa - (hw ? 0.25 : -1) - (he ? 0.25 : -1), W + 2 * OV - 0.5, 3]);
    }
    paint("trim") for (x = [xa + 1.5 : 2 : xb - 1]) for (s = [0, 1])  // rafter tails under the eave
        translate([x - 0.1, s ? W : -OV + 0.25, EZ - 1.05]) cube([0.2, OV - 0.25, 0.45]);
}
module roof_main() hip(-OV, L1 + OV, R1);
XE0 = L1 - 6;                            // the east roof starts under the main roof's east hip
module roof_east() {
    hip(XE0, L + OV, R2, false, true);
    if (ERA == 1) FT() {                 // ERA 1: name lettered on the shelter's eave boards (1915 photos)
        translate([L + OV - 3, W + OV + 0.01, 0]) rotate([90, 0, 180]) name_board(L2 - 4, EZ - 0.55);
        translate([L + OV + 0.01, -OV + 1.5, 0]) rotate([90, 0, 90]) name_board(W + 2 * OV - 3, EZ - 0.55);
    }
}

module chimney() FT() paint("chimney") {
    zb = RIDGE1 - 2.5;
    translate([CHIM - 0.8, W / 2 - 0.8, zb]) cube([1.6, 1.6, 2.5 + 3]);
    translate([CHIM - 1, W / 2 - 1, RIDGE1 + 2.5]) cube([2, 2, 0.5]);
}

// ---- ERA 1 open shelter: columns, eave beams, name boards ---------------------------------------
POSTS = [L1 + 0.7, L1 + L2 / 2, L + -2.4, L - 0.7];       // columns along each long side (pair at the east corner)
ENDP  = [0.7, W / 2 - 3.5, W / 2 + 3.5, W - 0.7];         // columns across the east end
module column(x, y) {
    paint("trim") { fbox(x - 0.6, y - 0.6, 0.5, 1.2, 1.2, PLATE - 1.6);
                    fbox(x - 0.75, y - 0.75, 0.5, 1.5, 1.5, 0.8);            // base
                    fbox(x - 0.75, y - 0.75, PLATE - 1.9, 1.5, 1.5, 0.4); }  // cap
}
module name_board(len, zc) {             // board in the (u, z) plane, letters on +z face
    paint("sign") translate([0, zc - 0.9, 0]) cube([len, 1.8, 0.15]);
    paint("letters") translate([len / 2, zc, 0.1]) linear_extrude(0.12)
        resize([min(len - 2, 0.75 * len(NAME)), 0], auto = [true, true])
            text(NAME, size = 1, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}
module shelter_side(s) {                 // s 0 town, 1 track
    y = s ? W - 0.7 : 0.7;
    for (x = POSTS) column(x, y);
    paint("trim") fbox(L1, s ? W - 1.3 : 0, PLATE - 1.5, L2, 1.3, 1.5);            // eave beam
    if (s == 0) paint("trim") { fbox(L1 + 1.3, 0.5, 3.6, L2 - 2.6, 0.35, 0.35);    // town side rail
                                for (x = [L1 + 2.5 : 1.5 : L - 2]) fbox(x, 0.6, 1.0, 0.15, 0.15, 2.6); }
}
module shelter_end() {
    for (y = ENDP) column(L - 0.7, y);
    paint("trim") fbox(L - 1.3, 0, PLATE - 1.5, 1.3, W, 1.5);
}
module shelter() {
    paint("foundation") fbox(L1, 0, 0, L2, W, FLOOR);                  // shelter floor at platform level
    shelter_side(0); shelter_side(1); shelter_end();
}

// ---- ERA 2 freight room: the shelter closed in -----------------------------------------------
module frt_room() {
    depot(blocks = [FRT], wins = FWINS, doors = FDOORS);
    dress(FRT, 0, 1); dress(FRT, 1, 1); dress(FRT, 3, 1);
    FT() translate([L + 0.01, W / 2 - 6, 0]) rotate([90, 0, 90]) name_board(12, FLOOR + 7 + 1.6);   // board over the end door
    paint("trim") fbox(L + 0.01, W / 2 - 3.5, FLOOR + 7, 0.3, 7, 0.3);
    paint("platform") fbox(L, W / 2 - 4, 0, 4, 8, FLOOR - 0.2);                      // step at the end door
}

// ---- SEATTLE electric sign (Seattle City Light, 1912) - ERA 1 --------------------------------
SX = L + 18;  SY = W - 2;                // sign place, ESTIMATE
module seattle_board() {                 // in the (u, z) plane, 16 x 9 ft, face +z
    paint("pole") difference() { cube([16, 9, 0.3]); translate([0.4, 0.4, -1]) cube([15.2, 8.2, 3]); }
    paint("pole") translate([0.3, 0.3, 0]) cube([15.4, 8.4, 0.12]);              // solid back: lettered on the track face only
    paint("pole") for (z = [3, 6.4]) translate([0, z, 0]) cube([16, 0.3, 0.3]);
    paint("sign") {
        translate([8, 7.6, 0.2]) linear_extrude(0.15) text("AMERICA'S BEST LIGHTED CITY", size = 0.62, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
        translate([8, 4.7, 0.2]) linear_extrude(0.2) resize([12, 0], auto = [true, true]) text("SEATTLE", size = 2.2, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
        translate([8, 1.6, 0.2]) linear_extrude(0.15) text("40 MILES", size = 0.9, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
    }
}
module seattle_sign() {
    paint("pole") for (dx = [1.5, 14.5]) translate([ft(SX - 8 + dx), ft(SY), 0]) cylinder(d = ft(1.0), h = ft(30), $fn = 12);
    FT() translate([SX + 8, SY + 0.6, 18]) rotate([90, 0, 180]) seattle_board();
}

// ---- platform -------------------------------------------------------------------------------
module platform() FT() paint("platform") difference() {
    translate([PL[0], W, 0]) cube([PL[1], PL[2], PL[3]]);
    if (ERA == 1) for (x = [PL[0] + 0.5 : 0.5 : PL[0] + PL[1] - 0.2]) translate([x, W - 1, PL[3] - 0.06]) cube([0.05, PL[2] + 2, 1]);
}

// ---- the body: enclosed depot walls and everything on them, no roof ---------------------------
module body() {
    depot(blocks = [MAIN], wins = WINS, doors = DOORS);
    dress(MAIN, 0, 0); dress(MAIN, 1, 0); dress(MAIN, 2, 0);
    if (ERA == 1) dress(MAIN, 3, 0);
}

module assembled() {
    body();
    if (ERA == 1) { shelter(); seattle_sign(); } else frt_room();
    roof_main(); roof_east(); chimney();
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
// long wall of block [x0, len] cut from geometry g (children), laid face up
module long_wall(x0, len, s) {
    if (s == 1) tiles(len + 1, PLATE + 0.1)
        translate([ft(0.5 - x0), ft(PLATE), -ft(W - 0.5)]) rotate([90, 0, 0])
            intersection() { children(); fbox(x0 - 0.5, W - 0.5, 0, len + 1, 2, PLATE); }
    else tiles(len + 1, PLATE + 0.1)
        translate([ft(0.5 - x0), 0, ft(0.5)]) rotate([-90, 0, 0])
            intersection() { children(); fbox(x0 - 0.5, -1.5, 0, len + 1, 2, PLATE); }
}
// end wall at x = xe (outer face toward -x if west), fits between the long walls
module end_wall(xe, west) tiles(PLATE, W - 1)
    if (west) translate([0, -ft(0.5), ft(0.5)]) rotate([0, 90, 0])
        intersection() { children(); fbox(-0.6, 0.5, 0, 1.1, W - 1, PLATE); }
    else translate([ft(PLATE), -ft(0.5), -ft(xe - 0.5)]) rotate([0, -90, 0])
        intersection() { children(); fbox(xe - 0.5, 0.5, 0, 1.1, W - 1, PLATE); }
// roof laid as built (upright), cut into tiles, moved to the origin
module roof_part(xa, xb) tiles(xb - xa, W + 2 * OV)
    translate([-ft(xa), ft(OV), -ft(EZ - 1.1)]) children();
module kit() {
    if (PART == "wall_track") long_wall(0, L1, 1) body();
    if (PART == "wall_town")  long_wall(0, L1, 0) body();
    if (PART == "end_west")   end_wall(0, true) body();
    if (PART == "end_east")   end_wall(L1, false) body();
    if (PART == "floor") tiles(L - 1, W - 1) FT() paint("foundation") cube([L - 1.02, W - 1.02, 0.4]);
    if (PART == "roof_main") roof_part(-OV, L1 + OV) roof_main();
    if (PART == "roof_east") roof_part(XE0, L + OV) roof_east();
    if (PART == "chimney") translate([0, 0, -ft(RIDGE1 - 2.5)]) translate([-ft(CHIM - 1), -ft(W / 2 - 1), 0]) chimney();
    if (PART == "platform") tiles(PL[1], PL[2]) translate([-ft(PL[0]), -ft(W), 0]) platform();
    if (ERA == 1) {
        if (PART == "shelter_track") long_wall(L1, L2, 1) shelter_side(1);
        if (PART == "shelter_town")  long_wall(L1, L2, 0) shelter_side(0);
        if (PART == "shelter_end")   tiles(PLATE, W) translate([ft(PLATE), 0, -ft(L - 1.3)]) rotate([0, -90, 0])
                                         intersection() { shelter_end(); fbox(L - 1.3, -1, 0, 2, W + 2, PLATE); }
        if (PART == "seattle_sign") {
            tiles(16.5, 9.5) FT() seattle_board();
            echo("seattle_sign: poles are 1 ft dowels 30 ft long (G 10.5 mm x 315 mm, O 6.4 x 190, HO 3.5 x 105)");
        }
    }
    if (ERA == 2) {
        if (PART == "frt_track") long_wall(L1, L2, 1) frt_room();
        if (PART == "frt_town")  long_wall(L1, L2, 0) frt_room();
        if (PART == "frt_end")   end_wall(L, false) frt_room();
    }
}

if (PART == "all") assembled(); else kit();
echo(str("Cedar Falls depot at 1:", SCALE, ": ", round(ft(L)), " x ", round(ft(W)), " mm body, ridge ",
         round(ft(RIDGE1)), " mm, platform ", round(ft(PL[1])), " mm"));
