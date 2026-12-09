// =====================================================================
//  MILWAUKEE ROAD - ELLENSBURG, WASH. PASSENGER DEPOT (1909)
//  C.M.&P.S. / C.M.&St.P. Coast Division, Kittitas County. Built June-Aug 1909 from a
//  REVERSED set of the Morton Grove, Ill. depot plans (Cascade Rail Foundation tour,
//  milwelectric.org/?p=1336). Stood on W 14th Ave near N Water St, then the west edge of
//  town; gone. The big freight house east of it survives as the CWU Surplus warehouse.
//  Rib Side Works, 8 Dec 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//
//  DRAWN FROM: C.M.&St.P. B&B Dept. drawing A-7517 "Passenger Depot at Morton Grove, Ill.",
//    1 June 1906, J. A. Lindstrand architect = 1919 Album of Depot Plans SHEET 59 (MPL
//    MilwRoad id 6232). Plan dimensions are written on the sheet:
//      baggage room 24 x 20 | smoking room 20 | passage + office (with track-side bay) 16 |
//      general waiting room 30  (main block 66 x 24) | open pavilion 22 x 20  = 112 ft overall
//      toilets in an annex about 18 x 4 ft on the town side behind the passage
//      ridge 21'-4" above grade (section), red-stained shingles, lap siding over a V-joint
//      ceiling-board wainscot, pilasters on pedestals between the openings, paired columns
//      on pedestals at the pavilion corners.
//    MIRRORED for Ellensburg (the album drawing shows the pavilion at the right seen from the
//    track; Ellensburg had it at the left). Checked against the c.1909 Ellensburg photo
//    (CRF Norton collection, Norton-007) and a 1973 Flickr photo of Morton Grove.
//  ESTIMATED (scaled off the sheet, or not shown): eave line 12.5 ft, floor 1.5 ft, roof
//    pitch 6.2/12, eave overhangs (5 ft main, 4.5 ft wings), window, door and pilaster
//    positions (scaled), the town side and the ends (plan only), chimney tops, the bay's roof,
//    colours (Ellensburg photo is black and white: dark body, light trim; roof "red stained
//    shingles" per the drawing). Which compass end had the pavilion is not known.
//  Built with the shared depot builder ../../../_common/rsw_depot.scad (x along the track,
//  x = 0 baggage end, y = 0 town side, track side +y, feet). Seen from the track the
//  pavilion is on the LEFT, as at Ellensburg.
//  SCALE: 29 = G, 48 = O, 87 = HO.   NAME_BOARD = false drops the raised lettering.
//  PART: "all" (assembled, coloured) or a kit part placed for printing (9 Dec 2026):
//    "body" (main block, office bay, toilet annex, pilasters - hollow shell, upright)
//    "baggage" (baggage room shell, upright, open end glues to the main block)
//    "pavilion" (columns, pedestals, beams, ceiling, name boards - printed upside down)
//    "roof_main" (with both chimneys), "roof_baggage", "roof_pavilion" (eave side down)
//    "brackets" (eave brackets, flat), "platform"
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
//  WALL_MM: shell wall thickness of the hollow body parts.
// =====================================================================
SCALE = 29;
PART = "all";
SECTION = 0;
BED = 240;           // usable print bed, mm
WALL_MM = SCALE >= 80 ? 2.0 : SCALE >= 40 ? 3.0 : 4.0;
include <../../../_common/rsw_depot.scad>
NAME_BOARD = true;

// colours (ESTIMATE: Ellensburg photo tones; roof from the drawing note)
PAINTS_E = [["walls", "#6B3A2A"], ["trim", "#E4DCC8"], ["sash", "#E4DCC8"], ["brick", "#4E2C22"],
            ["roof", "#6A3A30"], ["glass", COL_GLASS], ["doors", "#4A2E1C"], ["foundation", COL_FOUND],
            ["platform", "#8A8070"], ["chimney", COL_BRICK], ["stucco", COL_STUC], ["stone", COL_STONE]];
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS_E) if (p[0] == n) p[1]][0]) children(); }

FLOOR = 1.5;          // floor and platform top above grade (estimate)
WAIN  = 2.6;          // top of the V-joint wainscot / sill belt above the floor
PLAT_H = 1.3;
RISE  = 0.52;         // 6.2 in 12
EAVE  = 12.5;         // eave line above grade (scaled off the elevation)
OVM = 5; OVW = 4.5;   // eave overhang, main block and wings
PLM = EAVE + OVM * RISE;   // wall plate, main block (builder hangs the eave OV*RISE below it)
PLW = EAVE + OVW * RISE;   // wall plate, baggage wing and pavilion
W  = 24;              // main block width
XB = 24;  XM = 66;    // baggage room length, main block length
XP = XB + XM;         // pavilion starts here (x = 90), 22 ft long
PL = 22;  PW = 20;  PY = (W - PW) / 2;
SOFFIT = EAVE - 0.6;
L  = XP + PL;         // 112 ft

SILL = FLOOR + WAIN + 0.2; WH = 6.2;
// window rows: [x, side, w, h, sill(above grade), block]
// ---- walls (builder; roofs kind 5 = drawn below so the kit can print them apart) ----
module walls() depot(blocks = [[XB, XM, 0, W, PLM, RISE, 5, OVM, 0],              // 0 main block
                [0, XB, PY, PW, PLW, RISE, 5, OVW, 0],             // 1 baggage room
                [44.2, 18, -4.3, 4.4, 10.5, 0.5, 0, 0.4, 0]],      // 2 toilet annex, town side
      wins = concat(
          // track side: smoking room, waiting room (triple group)
          [[19.8, 1, 4, WH, SILL, 1], [XB + 5.4, 1, 4, WH, SILL],
           [XB + 52.3, 1, 3, WH, SILL], [XB + 56.5, 1, 4.2, WH, SILL], [XB + 60.7, 1, 3, WH, SILL]],
          // town side
          [[XB + 6, 0, 4, WH, SILL], [XB + 12, 0, 4, WH, SILL],
           [XB + 52, 0, 3, WH, SILL], [XB + 55.5, 0, 3, WH, SILL], [XB + 59, 0, 3, WH, SILL]],
          // pavilion end wall of the waiting room (side 3, x = y)
          [[5.5, 3, 3.6, WH, SILL], [18.5, 3, 3.6, WH, SILL]],
          // toilet annex, town face: two high sash
          [[49, 0, 2.2, 2.2, 7.6, 2], [57, 0, 2.2, 2.2, 7.6, 2]],
          // baggage room: high sash on the end and both sides
          [[10, 2, 3, 3.2, 6.8, 1], [20, 0, 3, 3.2, 6.8, 1]]),
      doors = [[XB + 15, 1, 5.4, 7.6, 1], [XB + 42, 1, 5.2, 7.6, 1],          // smoking, waiting (double, transom)
               [12, 3, 3.5, 7.6, 0],                                             // waiting room to the pavilion
               [12.9, 1, 6, 8, 1, 1], [12.5, 0, 6, 8, 1, 1]],                    // baggage room, both sides
      bays = [], chims = [], plat = 0);

// ---- office bay, track side, between the doors: 15 ft wide, 4.5 deep, under the eave ----
BAYX = XB + 28.6; BAYW = 15; BAYD = 4.5; BAYF = 7.5;     // BAYF front face width
module bay_e() {
    pts = [[-BAYW / 2, 0], [BAYW / 2, 0], [BAYF / 2, BAYD], [-BAYF / 2, BAYD]];
    P = [for (q = pts) [ft(q[0]), ft(q[1])]];
    paint("walls") translate([ft(BAYX), ft(W), ft(0.5)]) linear_extrude(ft(SOFFIT - 0.5)) polygon(P);
    paint("brick") translate([ft(BAYX), ft(W), ft(0.5)]) linear_extrude(ft(FLOOR + WAIN - 0.6)) offset(delta = ft(0.12)) polygon(P);
    paint("trim") translate([ft(BAYX), ft(W), ft(FLOOR + WAIN - 0.2)]) linear_extrude(ft(0.35)) offset(delta = ft(0.2)) polygon(P);
    sl = norm([BAYW / 2 - BAYF / 2, BAYD]); ang = atan2(BAYD, BAYW / 2 - BAYF / 2);
    translate([ft(BAYX), ft(W + BAYD) + 0.02, 0]) rotate([90, 0, 180]) window(4.3, WH, SILL);
    for (k = [-1, 1]) translate([ft(BAYX + k * (BAYW + BAYF) / 4), ft(W + BAYD / 2), 0])
        rotate([0, 0, -k * ang]) translate([0, 0.02, 0]) rotate([90, 0, 180]) window(sl - 2.2, WH, SILL);
}
module bay_roof() paint("roof") translate([ft(BAYX), ft(W), ft(SOFFIT)]) linear_extrude(ft(0.5))
    offset(delta = ft(0.4)) polygon([for (q = [[-BAYW / 2, 0], [BAYW / 2, 0], [BAYF / 2, BAYD], [-BAYF / 2, BAYD]]) [ft(q[0]), ft(q[1])]]);

// ---- dark V-joint wainscot under the builder's light sill belt (body, wing, annex) ----
module wainscot(x0, l, y0, w) paint("brick") difference() {
    fbox(x0 - 0.12, y0 - 0.12, 0.5, l + 0.24, w + 0.24, FLOOR + WAIN - 0.7);
    fbox(x0 + 0.1, y0 + 0.1, 0, l - 0.2, w - 0.2, 6);
}


// ---- pilasters on pedestals along the main block (scaled off the elevation) ----
module pedestal(x, y, sx = 1.8, sy = 1.8, h = FLOOR + WAIN - 0.3) {
    paint("brick") fbox(x - sx / 2, y - sy / 2, 0, sx, sy, h);
    paint("trim") { fbox(x - sx / 2 - 0.15, y - sy / 2 - 0.15, h - 0.3, sx + 0.3, sy + 0.3, 0.3);
                    fbox(x - sx / 2 - 0.1, y - sy / 2 - 0.1, 0, sx + 0.2, sy + 0.2, 0.3); }
}
module pilaster(x, side) {
    y = side ? W + 0.45 : -0.45;
    pedestal(x, y, 1.6, 1.0);
    paint("trim") { fbox(x - 0.45, y - 0.35, FLOOR + WAIN - 0.3, 0.9, 0.7, SOFFIT - 1.0 - FLOOR - WAIN + 0.3);
                    fbox(x - 0.7, y - 0.5, SOFFIT - 1.0, 1.4, 1.0, 0.45); }          // capital
}
module pilasters() {
    for (x = [XB + 9.7, XB + 19.4, XB + 37, XB + 47, XB + XM - 0.4]) pilaster(x, 1);
    for (x = [XB + 0.4, XB + 20, XB + 38, XB + XM - 0.4]) pilaster(x, 0);
}
module body_all() { walls(); bay_e(); wainscot(XB, XM, 0, W); wainscot(0, XB, PY, PW); wainscot(44.2, 18, -4.3, 4.4); pilasters(); }

// ---- open pavilion: paired columns on pedestals at the four corners, beam, ceiling ----
module column_pair(x, y) {
    pedestal(x, y, 2.6, 2.6, FLOOR + 3.0);
    for (k = [-1, 1]) paint("trim") {
        fbox(x - 0.35 + k * 0.6, y - 0.35 + k * 0.6, FLOOR + 3.0, 0.7, 0.7, SOFFIT - 1.4 - FLOOR - 3.0);
        fbox(x - 0.5 + k * 0.6, y - 0.5 + k * 0.6, SOFFIT - 1.65, 1.0, 1.0, 0.35);
    }
}
CX0 = XP + 2.0; CX1 = L - 1.4;     // inner pair clears the waiting-room end wall (kit joint)
module pavilion() {
    for (x = [CX0, CX1], y = [PY + 1.4, PY + PW - 1.4]) column_pair(x, y);
    paint("trim") {
        for (y = [PY + 1.4, PY + PW - 1.4]) fbox(XP + 0.6, y - 0.5, SOFFIT - 1.4, PL - 1.5, 1.0, 1.4);   // side beams
        fbox(CX1 - 0.5, PY + 0.9, SOFFIT - 1.4, 1.0, PW - 1.8, 1.4);                                 // end beam
        fbox(XP + 0.6, PY, SOFFIT - 0.2, PL - 0.6, PW, 0.2);                                         // V-joint ceiling
    }
    name_boards();
}
module roof_pav_raw() roof(XP, PL, PY, PW, PLW, RISE, 0, OVW);
// name boards: track side and outer end of the pavilion
module name_board(len) {
    paint("trim") cube([ft(len), ft(0.15), ft(1.1)]);
    if (NAME_BOARD) paint("doors") translate([ft(len / 2), 0, ft(0.55)]) rotate([90, 0, 0])
        linear_extrude(ft(0.12)) text("ELLENSBURG", size = ft(0.7), halign = "center", valign = "center",
                                       font = "Liberation Sans:style=Bold");
}
module name_boards() {
    translate([ft(XP + 4.5 + 12), ft(PY + PW - 0.85), ft(SOFFIT - 1.3)]) rotate([0, 0, 180]) name_board(12);
    translate([ft(CX1 + 0.65), ft(PY + PW / 2 - 6), ft(SOFFIT - 1.3)]) rotate([0, 0, 90]) name_board(12);
}

// ---- chimneys: two through the main roof (scaled off the elevation; cement caps) ----
module chimneys(z0 = 6) {
    for (x = [23, 58]) paint("chimney") {
        fbox(x - 1, W / 2 - 1, z0, 2, 2, 24 - z0);
        fbox(x - 1.25, W / 2 - 1.25, 23.5, 2.5, 2.5, 0.6);
    }
    paint("trim") for (x = [23, 58]) fbox(x - 1.15, W / 2 - 1.15, 24.1, 2.3, 2.3, 0.35);
}

// ---- plank platform round the depot (wider on the track side) ----
PLAT = [-10, -10, L + 22, W + 24];      // x0, y0, length, width
module platform() {
    paint("platform") fbox(PLAT[0], PLAT[1], 0, PLAT[2], PLAT[3], PLAT_H);
    paint("foundation") fbox(PLAT[0] - 0.3, PLAT[1] - 0.3, 0, PLAT[2] + 0.6, PLAT[3] + 0.6, 0.3);
}

// ---- roofs: three hips; the wing roofs are trimmed where they run into the main roof ----
module roof_main_raw() roof(XB, XM, 0, W, PLM, RISE, 0, OVM);
module roof_bag_raw()  roof(0, XB, PY, PW, PLW, RISE, 0, OVW);
module roof_main_part() {
    roof_main_raw(); bay_roof();
    intersection() { chimneys(); fbox(-50, -50, SOFFIT, 300, 300, 50); }
}
module roof_bag_part() difference() { roof_bag_raw(); roof_main_raw(); chimneys(0); }
module roof_pav_part() difference() { roof_pav_raw(); roof_main_raw(); }

// ---- eave brackets (the builder's shape), hung from the soffit ----
module bracket2d(d, h) polygon([[0, 0], [0, ft(h + 0.05)], [ft(d), ft(h + 0.05)], [ft(d), ft(h - 0.3)], [ft(0.35), ft(0.2)]]);
BRH = 1.6;
// [x or y, which wall, reach]: wall 0 town, 1 track, 2 west end of the baggage room
BRK = concat(
    [for (x = [XB + 2 : 6 : XB + XM - 1]) [x, 0, OVM * 0.8, 0]],
    [for (x = [XB + 2 : 6 : XB + XM - 1]) if (abs(x - BAYX) > BAYW / 2 + 0.6) [x, 1, OVM * 0.8, 0]],
    [for (x = [2 : 6 : XB - 1], s = [0, 1]) [x, s, OVW * 0.8, 1]],
    [for (y = [PY + 2 : 6 : PY + PW - 1]) [y, 2, OVW * 0.8, 1]]);
module brackets() paint("trim") for (b = BRK) {
    yw = b[3] == 0 ? (b[1] ? W : 0) : (b[1] ? PY + PW : PY);
    if (b[1] < 2) translate([ft(b[0]), ft(yw), ft(SOFFIT - BRH)]) rotate([0, 0, b[1] ? 0 : 180])
        rotate([90, 0, 90]) linear_extrude(ft(0.3), center = true) bracket2d(b[2], BRH);
    else translate([0, ft(b[0]), ft(SOFFIT - BRH)]) rotate([0, 0, 90])
        rotate([90, 0, 90]) linear_extrude(ft(0.3), center = true) bracket2d(b[2], BRH);
}

module assembled() {
    body_all(); pavilion(); brackets(); chimneys();
    roof_main_raw(); roof_bag_raw(); roof_pav_raw(); bay_roof();
    platform();
}

// ---- kit -----------------------------------------------------------------------------------
T = WALL_MM * SCALE / 304.8;            // shell wall thickness in feet
module cavities() {
    fbox(XB + T, T, PLAT_H - 1, XM - 2 * T, W - 2 * T, 30);                          // main block
    fbox(44.2 + T, -4.3 + T, PLAT_H - 1, 18 - 2 * T, 4.4, 10.5 - T - PLAT_H + 1);       // toilet annex
    fbox(T, PY + T, PLAT_H - 1, XB - T, PW - 2 * T, 30);                              // baggage room (open east end)
}
BAGBOX = [-5, PY - 1.3, XB + 5, PW + 2.6];
module body_shell() difference() {
    intersection() { body_all(); fbox(-20, -20, PLAT_H, 200, 100, SOFFIT - PLAT_H); }
    cavities();
}
// cut a part (placed in mm) into pieces no bigger than BED; bbox x0, y0, ex, ey in feet
module tiles(x0, y0, ex, ey) {
    nx = max(1, ceil(ft(ex) / BED));  ny = max(1, ceil(ft(ey) / BED));
    echo(str(PART, ": ", nx * ny, " piece(s), ", round(ft(ex)), " x ", round(ft(ey)), " mm overall, pieces ",
             round(ft(ex) / nx), " x ", round(ft(ey) / ny), " mm"));
    for (i = [0 : nx - 1], j = [0 : ny - 1]) {
        k = j * nx + i + 1;
        if (SECTION == 0 || SECTION == k)
            translate(SECTION == 0 ? [i * 8, j * 8, 0] : [-ft(i * ex / nx), -ft(j * ey / ny), 0])
                intersection() {
                    translate([-ft(x0), -ft(y0), 0]) children();
                    translate([ft(i * ex / nx), ft(j * ey / ny), -1]) cube([ft(ex / nx), ft(ey / ny), 2000]);
                }
    }
}
module kit() {
    if (PART == "body") tiles(23, -4.8, 68.2, 33.8) translate([0, 0, -ft(PLAT_H)])
        difference() { body_shell(); fbox(BAGBOX[0], BAGBOX[1], -1, BAGBOX[2], BAGBOX[3], 50); }
    if (PART == "baggage") tiles(-0.8, BAGBOX[1], XB + 0.8, BAGBOX[3]) translate([0, 0, -ft(PLAT_H)])
        intersection() { body_shell(); fbox(BAGBOX[0], BAGBOX[1], -1, BAGBOX[2], BAGBOX[3], 50); }
    if (PART == "pavilion") tiles(XP, -(PY + PW + 0.3), PL + 0.3, PW + 0.6)
        translate([0, 0, ft(SOFFIT)]) rotate([180, 0, 0])
            intersection() { pavilion(); fbox(XP, -5, PLAT_H, 40, 40, SOFFIT - PLAT_H); }
    if (PART == "roof_main") tiles(XB - OVM - 0.2, -OVM - 0.2, XM + 2 * OVM + 0.4, W + 2 * OVM + 0.4)
        translate([0, 0, -ft(SOFFIT)]) roof_main_part();
    if (PART == "roof_baggage") tiles(-OVW - 0.2, PY - OVW - 0.2, XB + OVW + 0.4, PW + 2 * OVW + 0.4)
        translate([0, 0, -ft(SOFFIT)]) roof_bag_part();
    if (PART == "roof_pavilion") tiles(XP - 0.2, PY - OVW - 0.2, PL + OVW + 0.4, PW + 2 * OVW + 0.4)
        translate([0, 0, -ft(SOFFIT)]) roof_pav_part();
    if (PART == "brackets") let (pitch = ft(OVM * 0.8 + 0.8), nrow = max(1, floor(BED / pitch)))
        paint("trim") for (i = [0 : len(BRK) - 1])
            translate([(i % nrow) * pitch, floor(i / nrow) * ft(BRH + 0.8), 0]) linear_extrude(ft(0.3)) bracket2d(BRK[i][2], BRH);
    if (PART == "platform") tiles(PLAT[0] - 0.3, PLAT[1] - 0.3, PLAT[2] + 0.6, PLAT[3] + 0.6) platform();
}

if (PART == "all") assembled(); else kit();
