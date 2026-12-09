// =====================================================================
//  MILWAUKEE ROAD - SECTION TOOL HOUSE AND MOTOR-CAR SHED  (TYPICAL, labelled as such)
//  Coast Division, Washington. TYPICAL: the tool house follows the 1916 Tacoma tool house in the ICC
//  valuation photos; the motor-car shed is a typical single-car shed. Use at any section point.
//  Rib Side Works, 8 Dec 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//
//  SOURCES (8 Dec 2026):
//    * TOOL HOUSE - MPL Milwaukee Road Archives, Valuation Dept. records MRAC 14, "ICC Photographs of
//      Valuation Section 5A, Tacoma, WA" (1916), item "Tool House, 230' left of Sta. 995+25, Tacoma
//      Sound Term." (content.mpl.org MilwRoad 9512). The photo is annotated: 20 ft x 32 ft, walls 10 ft
//      6 in, prepared roofing on 1 x 6 battens (walls) and on 1 x 12 (roof), 3 x 7 ft door, sash of
//      16 x 36 in, 12 x 14 in and 10 x 16 in lights, 20 ft porch. Copy in RSW reference.
//    * Same set: "Hand Car Repair Shop" (MilwRoad 9521: 16 ft 6 in x 32 ft 6 in, 10 ft 6 in walls,
//      1 x 6 drop siding, 14 x 24 in lights, 3 x 6 ft double door; hand cars and push cars in the yard)
//      and "Section Foreman's Office" (MilwRoad 9526: 10 x 21 ft, 9 ft walls, prepared roofing on
//      1 x 12 battens). Used for the motor-car shed's siding, sash and doors.
//    * Flickr, The Weed Route, "M-19 Fairmont Speeder, The Abandoned Milwaukee Road" (Aug 1980):
//      yellow motor car on the Coast Division.
//    * Not found: a Milwaukee Road standard tool-house or motor-car-house drawing (the 1919 Album of
//      Depot Plans has none; MPL's drawing index is not online). NRHP MPDF 64500705 only lists tool sheds.
//  ESTIMATE: tool house roof pitch (6 in 12), eaves, porch depth (6 ft) and porch roof, sash sizes
//    worked out from the light sizes, positions scaled off the photo, floor height, the east-end and
//    back windows; the "canopy" beyond the east end is not modelled. The WHOLE motor-car shed (10 x 14 ft,
//    8 ft walls, 7 x 7 ft doors, 12 ft set-off) is an estimate of a 1920s-50s single-car shed.
//    The motor car is a generic four-wheel section car, not a particular maker's model.
//    Colours: 1916 tar-paper walls are near black; SIDING_TOOL = "drop" gives a later painted version
//    in Milwaukee Road light gray with dark gray trim. Motor car yellow (1980 photo; earlier unknown).
//  x along the main track, y = 0 back (town side), track side +y, feet. z = 0 grade.
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all", "tool_body", "tool_roof", "shed_body", "shed_roof", "setoff", "car".
//  SIDING_TOOL / SIDING_SHED: "paper" (prepared roofing on battens), "drop" (drop siding), "bb" (board and batten).
//  CAR = false leaves the motor car off "all".
// =====================================================================
SCALE = 29;
PART  = "all";
CAR   = true;
include <../../../_common/rsw_depot.scad>

// PAINTS is re-set here with the extra paints. OpenSCAD evaluates a re-set variable where it was first
// set (inside rsw_depot.scad), so the extra colours are written as literals, not new variables:
//   car "#D2A21E" motor car yellow (estimate), rail "#5A4A40", ties "#4A3A2C",
//   paper "#3B3936" prepared roofing (tar paper) walls, 1916.
PAINTS = [["walls", COL_BODY], ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM],
          ["roof", COL_ROOF], ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH], ["car", "#D2A21E"], ["rail", "#5A4A40"], ["ties", "#4A3A2C"], ["paper", "#3B3936"]];

// ---- sizes ------------------------------------------------------------
// Tool house: MPL valuation photo VAL.DEPT_WA.SEC.5A (Tacoma Sound Terminal, 1916), annotated
//   20 ft x 32 ft, walls 10 ft 6 in, prepared roofing on 1 x 6 battens (walls) and on 1 x 12 boards (roof),
//   3 x 7 ft door, 16 x 36 in and 12 x 14 in lights on the front, 10 x 16 in lights in the end,
//   20 ft porch 7 ft from the corner (read as 7 ft of wall, then the 20 ft porch), stovepipe.
//   ESTIMATE: roof pitch, eaves, porch depth and roof, window sizes from the light sizes, positions
//   scaled off the photo, floor height, the end canopy (not modelled).
TL = 32; TW = 20; TPLATE = 10.5; TFLOOR = 0.8;
// Motor-car shed: ESTIMATE throughout; siding, sash and double door follow the 1916 Tacoma hand car
//   repair shop (1 x 6 drop siding, 14 x 24 in lights, double door).
SL = 14; SW = 10; SPLATE = 8;
RISE = 0.5; OV = 1;                                   // 6 in 12, 1 ft eaves (estimate)
SILL = 0.6;                                           // mudsill top
SIDING_TOOL = "paper";                                // "paper" (prepared roofing on battens, 1916) or "drop"
SIDING_SHED = "drop";
SX0 = 38; SY0 = TW - SL;                              // shed corner: 6 ft east of the tool house, fronts in line
SETOFF = 12;                                          // set-off rails out from the shed door
GAUGE = 4 + 8.5 / 12; RAILH = 0.45; TIEH = 0.5;       // rails on 6 in ties
SCX = SX0 + SW / 2;                                   // shed / set-off centre line
RC = (GAUGE + 0.21) / 2;                              // rail centre from the centre line
TOR = TIEH + RAILH;                                   // top of rail above grade
SKIN = 0.08;                                          // batten / siding relief, ft

// ---- a frame shed with a skin pattern, ridge along local x ----------------
// local faces: 0 = y 0 (eave), 1 = y W (eave), 2 = x 0 (gable), 3 = x L (gable)
module face_at(L, W, side) {                          // face-local origin at one corner: x along, y up, z out
    B = [0, L, 0, W];
    if (side == 0) on_face(B, 0, 0) children();
    if (side == 1) on_face(B, L, 1) children();
    if (side == 2) on_face(B, W, 2) children();
    if (side == 3) on_face(B, 0, 3) children();
}
module skin2d(len, top, mode) {
    if (mode == "paper") {                            // 1 x 6 battens on the paper seams: 3 ft grid
        for (x = [0 : 3 : len]) translate([ft(x - 0.23), 0]) square([ft(0.46), ft(top + 1)]);
        for (z = [SILL + 0.1, SILL + 3, SILL + 6, SILL + 9]) translate([0, ft(z)]) square([ft(len), ft(0.46)]);
    } else if (mode == "drop") {                      // 6 in drop siding: a shadow strip at each course
        for (z = [SILL + 0.45 : 0.5 : top + 0.5]) translate([0, ft(z)]) square([ft(len), ft(0.1)]);
    } else for (x = [0.5 : 1 : len]) translate([ft(x - 0.11), 0]) square([ft(0.22), ft(top + 1)]);   // board and batten
}
module skin(len, H, ridge, gable, mode) linear_extrude(ft(SKIN)) intersection() {
    polygon([for (p = gable ? [[0, SILL], [len, SILL], [len, H], [len / 2, ridge], [0, H]]
                            : [[0, SILL], [len, SILL], [len, H - 0.9], [0, H - 0.9]]) [ft(p[0]), ft(p[1])]]);
    skin2d(len, gable ? ridge : H, mode);
}
module frame_body(L, W, PLATE, mode) {
    ridge = PLATE + RISE * W / 2;
    paint("foundation") fbox(0, 0, 0, L, W, SILL);
    paint(mode == "paper" ? "paper" : "walls") {
        fbox(0, 0, SILL, L, W, PLATE - SILL);
        gable_ends(0, L, 0, W, PLATE, RISE, 1, 0);
        for (s = [0, 1]) face_at(L, W, s) skin(L, PLATE, ridge, false, mode);
        for (s = [2, 3]) face_at(L, W, s) skin(W, PLATE, ridge, true, mode);
    }
    paint("trim") {
        for (x = [-0.2, L - 0.2], y = [-0.2, W - 0.2]) fbox(x, y, SILL, 0.4, 0.4, PLATE - SILL);   // corner boards
        for (y = [-0.12, W]) fbox(0, y, PLATE - 0.9, L, 0.12, 0.9);                              // frieze boards
        for (y = [-0.15, W]) fbox(-0.15, y, SILL - 0.2, L + 0.3, 0.15, 0.3);                     // water table
    }
}
module frame_roof(L, W, PLATE) {
    roof(0, L, 0, W, PLATE, RISE, 1, OV);               // builder: slopes, 1 ft rakes, boxed eaves
    eave = PLATE - OV * RISE; ridge = PLATE + RISE * W / 2;
    paint("trim") for (x = [-1, L + 1 - 0.15]) translate([ft(x), 0, 0]) rotate([90, 0, 90]) linear_extrude(ft(0.15))   // rake boards
        polygon([for (p = [[-OV, eave], [W / 2, ridge], [W + OV, eave], [W + OV, eave - 0.6], [W / 2, ridge - 0.6], [-OV, eave - 0.6]]) [ft(p[0]), ft(p[1])]]);
    paint("roof") translate([-ft(1), ft(W / 2), ft(ridge + 0.55)]) rotate([0, 90, 0]) cylinder(r = ft(0.22), h = ft(L + 2), $fn = 10);   // ridge cap
}

// ---- openings, drawn in a face's plane (x along the wall, y up, z out), outside the skin --------
module opening(B, x, side) on_face(B, x, side) translate([0, 0, ft(SKIN)]) children();
module plank_doors(w, h, z0, leaves = 2) translate([-ft(w) / 2, ft(z0), 0]) {
    lw = w / leaves;
    paint("doors") {
        cube([ft(w), ft(h), ft(0.15)]);
        for (k = [0 : leaves - 1]) translate([k * ft(lw), 0, ft(0.15)]) {    // ledges and Z brace on each leaf
            for (z = [0.8, h - 1.2]) translate([ft(0.25), ft(z), 0]) cube([ft(lw - 0.5), ft(0.4), ft(0.1)]);
            hull() { translate([ft(0.3), ft(1.2), 0]) cube([ft(0.3), ft(0.3), ft(0.1)]); translate([ft(lw - 0.6), ft(h - 1.5), 0]) cube([ft(0.3), ft(0.3), ft(0.1)]); }
        }
    }
    paint("sash") {
        if (leaves == 2) translate([ft(w / 2 - 0.04), 0, ft(0.15)]) cube([ft(0.08), ft(h), ft(0.04)]);     // meeting line
        for (z = [1.0, h - 1.0], k = [0 : leaves - 1]) translate([k == 0 ? 0 : ft(w - min(1.6, lw * 0.6)), ft(z - 0.1), ft(0.25)]) cube([ft(min(1.6, lw * 0.6)), ft(0.2), ft(0.05)]);   // strap hinges
        translate([leaves == 2 ? ft(w / 2 - 0.5) : ft(w - 0.6), ft(h / 2), ft(0.25)]) cube([ft(leaves == 2 ? 1 : 0.3), ft(0.15), ft(0.08)]);   // hasp / latch
    }
    paint("trim") {
        for (x = [-0.4, w]) translate([ft(x), 0, 0]) cube([ft(0.4), ft(h + 0.4), ft(0.22)]);
        translate([-ft(0.4), ft(h), 0]) cube([ft(w + 0.8), ft(0.4), ft(0.22)]);
    }
}
module sash_window(w, h, sill, cols = 2) {              // builder window (meeting rail) plus vertical muntins
    window(w, h, sill);
    paint("sash") for (i = [1 : cols - 1]) translate([-ft(w / 2) + i * ft(w / cols) - ft(0.06), ft(sill), 0]) cube([ft(0.12), ft(h), ft(0.2)]);
}

// ---- the tool house (Tacoma 1916 valuation photo) ---------------------------
TB = [0, TL, 0, TW];
PL = 20; PD = 6;                                        // porch: 20 ft from the west corner (x = 0), 6 ft deep (estimate)
// Seen from the track (looking south) the photo shows, left to right: the end window, 7 ft of wall with the
// 16 x 36 in sash, then the 20 ft porch. Looking south, east (+x) is on the left, so the porch is at the west end.
module tool_body() {
    frame_body(TL, TW, TPLATE, SIDING_TOOL);
    opening(TB, TL - 6, 1)  sash_window(3, 3.4, TFLOOR + 3, 2);  // "16 x 36 in lites": two tall lights
    opening(TB, TL - 18, 1) plank_doors(3, 7, TFLOOR, 1);         // "3 x 7 door", under the porch
    opening(TB, TL - 27, 1) sash_window(2.6, 3.0, TFLOOR + 3.4, 2); // "12 x 14 in lites": 2 x 2 lights, under the porch
    opening(TB, TW / 2, 3) sash_window(2.2, 3.4, TFLOOR + 3.2, 2); // "10 x 16 in lites": 2 x 2 lights, east end
    opening(TB, TW / 2, 2) sash_window(2.2, 3.4, TFLOOR + 3.2, 2); // west end, at the porch (estimate)
    opening(TB, 16, 0) sash_window(3, 3.4, TFLOOR + 3, 2);        // back (estimate)
    // front porch: plank deck, posts, beam, bench
    paint("platform") fbox(0, TW, 0, PL, PD, TFLOOR);
    paint("trim") {
        for (x = [0.1, PL / 2 - 0.25, PL - 0.6]) fbox(x, TW + PD - 0.6, TFLOOR, 0.5, 0.5, 8.0 - TFLOOR);
        fbox(0, TW + PD - 0.7, 7.9, PL, 0.7, 0.5);                                   // beam
        fbox(1, TW + PD - 1.7, TFLOOR + 1.4, PL - 2, 1.2, 0.15);                     // bench seat
        for (x = [1.2 : 4.5 : PL - 1]) fbox(x, TW + PD - 1.6, TFLOOR, 0.25, 1, 1.4); // bench legs
    }
}
module tool_roof() {
    frame_roof(TL, TW, TPLATE);
    // porch roof: low shed roof tucked under the main eave
    paint("roof") hull() { fbox(-0.3, TW, 9.15, PL + 0.6, 0.1, 0.25); fbox(-0.3, TW + PD + 0.6, 8.4, PL + 0.6, 0.1, 0.25); }
    // stove pipe through the front slope, with a collar and a cone cap
    px = TL - 9; py = TW * 0.62; zr = TPLATE + RISE * (TW - py) + 0.6;
    paint("sash") {
        translate([ft(px), ft(py), ft(zr - 0.4)]) cylinder(r = ft(0.4), h = ft(4.5), $fn = 16);
        translate([ft(px), ft(py), ft(zr - 0.4)]) cylinder(r = ft(0.75), h = ft(0.35), $fn = 16);
        translate([ft(px), ft(py), ft(zr + 4.1)]) cylinder(r = ft(0.6), h = ft(0.35), $fn = 16);
        translate([ft(px), ft(py), ft(zr + 4.45)]) cylinder(r1 = ft(0.7), r2 = ft(0.1), h = ft(0.5), $fn = 16);
    }
}

// ---- the motor-car shed (built along local x, turned so its gable faces the track) -----
SB = [0, SL, 0, SW];
module shed_place() translate([ft(SX0 + SW), ft(SY0), 0]) rotate([0, 0, 90]) children();
module shed_body() shed_place() {
    frame_body(SL, SW, SPLATE, SIDING_SHED);
    opening(SB, SW / 2, 3) plank_doors(7, 7, TOR - 0.05, 2);
    opening(SB, SL / 2, 1) sash_window(2.4, 4, 3, 2);             // "14 x 24 in lites", 2 x 2
    paint("trim") on_face(SB, SW / 2, 3) translate([-ft(4), ft(SILL), 0]) cube([ft(8), ft(TOR - 0.05 - SILL), ft(0.3)]);   // door sill timber
}
module shed_roof() shed_place() frame_roof(SL, SW, SPLATE);

// ---- set-off track ---------------------------------------------------------
module rail_y(x, y0, len) translate([ft(x), ft(y0), ft(TIEH)]) {   // simplified T rail along +y
    paint("rail") {
        translate([-ft(0.2), 0, 0]) cube([ft(0.4), ft(len), ft(0.08)]);
        translate([-ft(0.05), 0, 0]) cube([ft(0.1), ft(len), ft(RAILH - 0.12)]);
        translate([-ft(0.105), 0, ft(RAILH - 0.14)]) cube([ft(0.21), ft(len), ft(0.14)]);
    }
}
module setoff() {
    y0 = TW;                                             // shed door line
    paint("ties") for (y = [y0 + 0.6 : 2 : y0 + SETOFF - 0.5]) fbox(SCX - 4, y, 0, 8, 0.58, TIEH);
    for (s = [-1, 1]) rail_y(SCX + s * RC, y0, SETOFF);
    // plank turning pad at the main-line end: flush with the rail heads
    paint("platform") {
        for (x = [SCX - 4, SCX - RC + 0.2, SCX + RC + 0.2]) fbox(x, y0 + SETOFF - 4, 0, x == SCX - 4 ? 4 - RC - 0.2 : (x < SCX ? 2 * RC - 0.4 : 4 - RC - 0.2), 4, TOR - 0.02);
        for (y = [y0 + SETOFF - 4 + 0.5 : 0.75 : y0 + SETOFF - 0.3]) fbox(SCX - 4, y, TOR - 0.02, 8, 0.04, 0.02);   // plank lines
    }
}

// ---- generic four-wheel section motor car on the set-off -------------------
CARY = TW + 3.2;                                         // rear end of the car frame
module motor_car() {
    yc = CARY + 3.25; zw = TOR + 0.58;
    paint("rail") for (sx = [-1, 1], sy = [-1, 1])         // wheels and axles
        translate([ft(SCX + sx * RC - 0.15), ft(yc + sy * 2), ft(zw)]) rotate([0, 90, 0]) cylinder(r = ft(0.58), h = ft(0.3), $fn = 24);
    paint("rail") for (sy = [-1, 1]) translate([ft(SCX - RC), ft(yc + sy * 2), ft(zw)]) rotate([0, 90, 0]) cylinder(r = ft(0.1), h = ft(2 * RC), $fn = 10);
    paint("car") {
        for (sx = [-1, 1]) fbox(SCX + sx * 2.75 - 0.15, CARY, zw - 0.15, 0.3, 6.5, 0.5);    // side sills
        fbox(SCX - 2.9, CARY, zw + 0.35, 5.8, 6.5, 0.15);                                    // deck
        fbox(SCX - 0.8, CARY + 0.8, zw + 0.5, 1.6, 4.9, 1.3);                                // tool box / seat base
        fbox(SCX - 2.6, CARY + 1.8, zw + 1.35, 1.6, 2.4, 0.15);                              // outward seats
        fbox(SCX + 1.0, CARY + 1.8, zw + 1.35, 1.6, 2.4, 0.15);
        fbox(SCX - 0.8, CARY + 1.8, zw + 1.8, 1.6, 2.4, 0.15);                               // seat backs (box lid)
    }
    paint("sash") {
        fbox(SCX + 1.0, CARY + 0.2, zw + 0.5, 1.5, 1.3, 1.1);                                // engine
        translate([ft(SCX + 2.6), ft(CARY + 0.85), ft(zw + 1.0)]) rotate([0, 90, 0]) cylinder(r = ft(0.55), h = ft(0.12), $fn = 24);   // flywheel
        for (sy = [0, 1]) translate([ft(SCX - 2.3), ft(sy ? CARY + 6.5 : CARY - 1.0), ft(zw + 0.42)])   // lift handles
            cube([ft(4.6), ft(1.0), ft(0.1)]);
        fbox(SCX - 2.9, CARY + 5.9, zw + 0.5, 5.8, 0.12, 1.4);                               // front dash / rail
    }
}

if (PART == "all" || PART == "tool_body") tool_body();
if (PART == "all" || PART == "tool_roof") tool_roof();
if (PART == "all" || PART == "shed_body") shed_body();
if (PART == "all" || PART == "shed_roof") shed_roof();
if (PART == "all" || PART == "setoff")    setoff();
if ((PART == "all" && CAR) || PART == "car") motor_car();
