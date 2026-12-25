// =====================================================================
//  MILWAUKEE ROAD - KITTITAS, WASH. DEPOT (1909) AND TOOL / MOTOR-CAR SHED
//  Coast Division, Kittitas County. Chicago, Milwaukee & Puget Sound Ry., opened summer 1909.
//  Rib Side Works, 8 Dec 2026. FIRST SHAPE MODEL for review.
//
//  NOTE: an early project list called this a "concrete" depot. It is not. It is a wood-frame
//    Lombard-type 20 x 60 standard depot (NRHP 92001582 says about 20 x 48; the 1909 plan and the
//    2024 measured drawings both say 60 ft).
//
//  SOURCES
//   [D] Washington State Parks "Kittitas Depot Historic Preservation", drawings EW-C6619,
//       1500-6619-2024 (Aug 2024): A101 foundation, A102 floor plan, A103 roof plan,
//       A202 colours, A203 schedules, A301/A302 elevations, A401 sections, 1/4" = 1'-0".
//       Copy: RSW/reference/Stations/Kittitas/Kittitas_Depot_Preservation_Drawings_2024.pdf
//   [M] C.M.&P.S. Ry. "20 x 60 Passenger & Freight Depot, Lombard Type", 1909, blueprint WA228,
//       "to be used at Beverly, Kittitas, Doty" (MPL MilwRoad 8510; also 8511 office 1938, 8512
//       partitions 1909). Track-side and end elevations, floor and foundation plans, section.
//       Confirms the layout, 6 in bevel siding, V-ceiling wainscot, 1x10 gable boards with 1x4
//       battens and scalloped foot, open gable truss, 14 x 36 in glass (two lights per sash),
//       shingle roof "every 6th course laid double". Copy: RSW/reference/Stations/Kittitas/MPL_8510_*.jpg
//   [N] NRHP 92001582 nomination (Robin Bruce, EWU, Aug 1991) and its three 1990 photos.
//
//  FROM THE DRAWINGS [D] (dimensioned): 60'-0" x 20'-0" walls; bay 9'-0" wide x 3'-0" deep on
//    the track (south) side, 33'-9" to 42'-9" from the west end; freight room at the WEST end
//    (25'-10"), ticket office, waiting room at the EAST end (15'-10 1/4"); ceiling 11'-1 1/4" to
//    11'-8" above the floor; gable overhang 6'-4", eave overhang about 5'-0"; freight doors
//    6'-0" x 8'-0" (one north, one south), passenger doors 3'-0" x 7'-0" with transoms.
//    Bevel siding over T&G V-board wainscot, decorative scalloped vertical boards in the gables
//    and as a frieze under the eaves, open gable truss, roof brackets, ID sign at both ends,
//    cedar shingle roof (asbestos shingle in 1991 [N]), brick chimney near the east end.
//  SCALED FROM THE DRAWINGS (not dimensioned, +/- 6 in): window places and sizes (about
//    2'-8" x 6'-9"), door places, floor 1.5 ft and plate 13 ft above grade, roof pitch about
//    7.8/12 with flatter (4.4/12) rafter tails, ridge about 20 ft, chimney, wainscot height,
//    west-end freight-room window, bracket spacing.
//  TOOL / MOTOR-CAR SHED: plan place from the 2024 site survey V101 (about 15 x 30 ft, 8.5 ft
//    west of the depot, south wall in line with the depot track wall), gable roof, windowless [N].
//  ESTIMATE: shed height and doors (1990 photo); platform size; the 1909-1980 railroad colours.
//  COLOURS: ERA = "2024" uses the restoration's "three colour historic paint layout" [D A202]:
//    orange siding and wainscot (PT-1), deep red trim (PT-2), black sash and doors (PT-3),
//    unstained cedar roof. ERA = "gray" uses the RSW default Milwaukee Road light gray body,
//    dark gray trim and wainscot, dark roof (the 1990 photos show a light body, dark wainscot).
//
//  Uses the shared builder ../../../_common/rsw_depot.scad (paint, fbox, block, window, door,
//  on_face, roof_solid). x along the track, x = 0 depot WEST end, y = 0 town (north) side,
//  track (south) side +y, z up, all in feet. SCALE: 29 = G, 48 = O, 87 = HO.
//  PART : "all", "depot" (body), "depot_roof", "shed" (body), "shed_roof", "platform".
//  SPLIT: [n, i] cuts the chosen PART into n equal lengths along the track and keeps piece i
//         (0 = west). [1, 0] = whole. Suggested: HO whole (roof 255 mm long); O [2, i]; G [4, i].
// =====================================================================
SCALE = 29;
PART  = "all";
SPLIT = [1, 0];
ERA   = "2024";
include <../../../_common/rsw_depot.scad>
LAP_Z0 = 4.6;       // the lap siding starts above the band of upright boards (24 Dec 2026)

// ---------------------------------------------------------------- colours
COL_BODY  = ERA == "2024" ? "#C47A36" : "#BDBDB6";
COL_TRIM  = ERA == "2024" ? "#7A2A24" : "#55585A";
COL_SASH  = ERA == "2024" ? "#1E1E1E" : "#55585A";
COL_DOOR  = ERA == "2024" ? "#1E1E1E" : "#4A2E1C";
COL_ROOF  = ERA == "2024" ? "#8A6B4E" : "#4E4A46";
PAINTS = [["walls", COL_BODY], ["wainscot", ERA == "2024" ? COL_BODY : COL_TRIM], ["trim", COL_TRIM], ["roof", COL_ROOF],
          ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH], ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE]];

// ---------------------------------------------------------------- sizes (feet)
FLOOR = 1.5;  WAIN = 3.3;            // floor above grade; wainscot cap above the floor
L = 60; W = 20;                      // [D]
PLATE = 13;                          // wall plate above grade
RISE  = 0.65;                        // main roof pitch (7.8/12)
TAIL  = 0.37;                        // rafter-tail pitch beyond the wall (4.4/12)
OV = 5; GOV = 6.33;                  // eave and gable overhang [D]
RIDGE = PLATE + RISE * W / 2;
EAVE  = PLATE - TAIL * OV;           // underside line at the eave edge
SOFF  = PLATE - 0.6;                 // soffit at the wall line
BX0 = 33.75; BW = 9; BD = 3;         // bay [D]
SILL = FLOOR + WAIN;                 // window sill
WW = 2.7; WH = 6.75;                 // window size (scaled)

// tool shed / motor-car building ([N] about 15 x 30) - ESTIMATE
SX0 = -38.5; SL = 30; SY0 = 5; SW = 15; SPLATE = 9; SRISE = 0.5; SOV = 1;

// ---------------------------------------------------------------- depot body
module depot_body() {
    B = [0, L, 0, W, PLATE, RISE, 5, OV, 0];     // roof kind 5: this file draws the roof
    block(B);                                    // walls, belt (wainscot cap), water table, corner boards
    // T&G V-board wainscot skin
    paint("wainscot") difference() {
        fbox(-0.06, -0.06, 0.9, L + 0.12, W + 0.12, SILL - 1.1);
        fbox(0.02, 0.02, 0, L - 0.04, W - 0.04, 20);
        fbox(BX0 + 0.1, W - 1, 0, BW - 0.2, 2, 20);
    }
    // gable infill walls, with vertical boards
    for (x = [0, L - 0.5]) {
        paint("walls") translate([ft(x), 0, ft(PLATE)]) rotate([90, 0, 90]) linear_extrude(ft(0.5))
            polygon([[0, 0], [ft(W), 0], [ft(W / 2), ft(RISE * W / 2)]]);
        paint("walls") for (y = [1 : 1 : W - 1]) let (h = RISE * min(y, W - y) - 0.2) if (h > 0.3)
            fbox(x == 0 ? -0.08 : L, y - 0.1, PLATE - 1.3, 0.08, 0.2, h + 1.3);
        // scalloped lower edge of the gable boards
        paint("walls") for (y = [0.5 : 1 : W - 0.5])
            translate([ft(x == 0 ? -0.08 : L), ft(y), ft(PLATE - 1.3)]) rotate([0, 90, 0])
                cylinder(r = ft(0.45), h = ft(0.08), $fn = 14);
        // depot name board (D 15)
        paint("trim") fbox(x == 0 ? -0.3 : L, W / 2 - 3.5, PLATE + 0.5, 0.3, 7, 1.2);
    }
    // frieze of scalloped vertical boards under the eaves, both long sides
    for (s = [0, 1]) {
        yf = s ? W : -0.08;
        paint("walls") fbox(0, yf, SOFF - 1.3, L, 0.08, 1.3);
        paint("walls") for (x = [0.5 : 1 : L - 0.4])
            translate([ft(x), ft(yf), ft(SOFF - 1.3)]) rotate([-90, 0, 0]) cylinder(r = ft(0.45), h = ft(0.08), $fn = 14);
        paint("trim") fbox(0, s ? W : -0.18, SOFF - 0.25, L, 0.18, 0.25);
    }
    // bay: square-cornered, 9 x 3 ft, up to the soffit
    paint("walls") fbox(BX0, W, 0.5, BW, BD, PLATE - TAIL * BD - 1.1);
    paint("wainscot") fbox(BX0 - 0.06, W, 0.9, BW + 0.12, BD + 0.06, SILL - 1.1);
    paint("trim") {
        fbox(BX0 - 0.15, W, SILL - 0.2, BW + 0.3, BD + 0.15, 0.35);
        fbox(BX0 - 0.15, W, 0.5, BW + 0.3, BD + 0.15, 0.4);
        for (x = [BX0 - 0.2, BX0 + BW - 0.2]) fbox(x, W + BD - 0.2, 0.5, 0.4, 0.4, PLATE - TAIL * BD - 1.1);
    }
    paint("foundation") fbox(BX0, W, 0, BW, BD, 0.5);
    BB = [BX0, BW, W, BD];
    for (x = [BX0 + 3.1, BX0 + 5.9]) on_face(BB, x, 1) window(WW, WH, SILL);   // paired front sash
    for (sd = [2, 3]) on_face(BB, W + 1.5, sd) window(1.2, WH, SILL);          // narrow side sash

    depot(blocks = [B],
        wins = concat(
            [[47.4, 1, WW, WH, SILL], [56.7, 1, WW, WH, SILL]],                // track side, waiting room
            [[37.6, 0, WW, WH, SILL], [48.3, 0, WW, WH, SILL], [55.2, 0, WW, WH, SILL]],   // town side
            [[6.1, 3, WW, WH, SILL], [13.9, 3, WW, WH, SILL]],                 // east end
            [[10, 2, 5.8, 2.2, 9.3]]),                                         // west end, freight room light
        doors = [[13, 1, 6, 8, 1], [13, 0, 6, 8, 1],                          // freight doors [D 103A/B]
                 [30.4, 1, 3, 7, 0],                                          // ticket office / vestibule
                 [52, 1, 3, 7, 0]],                                           // waiting room [D 101]
        chims = [[43, 10, RIDGE + 3.5]]);

    // brackets under the eaves (about 6 ft apart) and under the gable rakes at the corners
    paint("trim") {
        for (x = [0.4 : 5.95 : L], s = [0, 1])
            translate([ft(x), s ? ft(W) : 0, 0]) mirror([0, s ? 0 : 1, 0]) knee(OV * 0.8, 2.6);
        for (y = [0.4, W - 0.4], s = [0, 1])
            translate([s ? ft(L) : 0, ft(y), 0]) rotate([0, 0, s ? -90 : 90]) knee(GOV * 0.7, 3.2, 0);
    }
}

// knee brace drawn outward along +y from the wall; t = pitch of the roof above it
module knee(d, h, t = TAIL) {
    top = SOFF;
    rotate([90, 0, 90]) linear_extrude(ft(0.3), center = true) {
        polygon([[0, ft(top - h)], [0, ft(top - h + 0.45)], [ft(d - 0.45), ft(top - t * d)],
                 [ft(d), ft(top - t * d)], [ft(d), ft(top - t * d - 0.4)], [ft(0.3), ft(top - h)]]);
        polygon([[0, ft(top)], [ft(d), ft(top - t * d)], [ft(d), ft(top - t * d - 0.35)], [0, ft(top - 0.35)]]);
        polygon([[0, ft(top - h)], [ft(0.25), ft(top - h)], [ft(0.25), ft(top)], [0, ft(top)]]);
    }
}

// ---------------------------------------------------------------- depot roof
module depot_roof() {
    x0 = -GOV; l = L + 2 * GOV; t = 0.6;
    paint("roof") for (s = [0, 1]) {
        yw = s ? W : 0;  ye = s ? W + OV : -OV;  dy = s ? -0.1 : 0;
        hull() { fbox(x0, W / 2 - 0.05, RIDGE, l, 0.1, t); fbox(x0, yw + dy, PLATE, l, 0.1, t); }   // main slope
        hull() { fbox(x0, yw + dy, PLATE, l, 0.1, t); fbox(x0, ye + dy, EAVE, l, 0.1, t); }            // rafter tails
    }
    paint("roof") fbox(x0, W / 2 - 0.35, RIDGE + 0.4, l, 0.7, 0.35);           // ridge cap
    paint("trim") {
        for (s = [0, 1]) fbox(x0, s ? W + OV - 0.25 : -OV, EAVE - 0.55, l, 0.25, 0.7);   // fascia
        // soffit boards across the overhangs
        for (s = [0, 1]) hull() {
            fbox(x0, s ? W : -0.05, SOFF, l, 0.05, 0.12);
            fbox(x0, s ? W + OV - 0.3 : -OV + 0.25, EAVE - 0.45, l, 0.05, 0.12);
        }
        for (gx = [x0, x0 + l - 0.35]) {
            // barge boards following the two pitches
            for (s = [-1, 1]) {
                hull() { fbox(gx, W / 2 - 0.2, RIDGE - 0.6, 0.35, 0.4, 0.9);
                         fbox(gx, W / 2 + s * W / 2 - 0.2, PLATE - 0.6, 0.35, 0.4, 0.9); }
                hull() { fbox(gx, W / 2 + s * W / 2 - 0.2, PLATE - 0.6, 0.35, 0.4, 0.9);
                         fbox(gx, W / 2 + s * (W / 2 + OV) - 0.2, EAVE - 0.6, 0.35, 0.4, 0.9); }
            }
            // open gable truss: king post and two struts (D note 7)
            kp = 3.4;
            fbox(gx, W / 2 - 0.2, RIDGE - kp, 0.35, 0.4, kp);
            for (s = [-1, 1]) hull() {
                fbox(gx, W / 2 - 0.15, RIDGE - kp, 0.35, 0.3, 0.3);
                fbox(gx, W / 2 + s * 3.2 - 0.15, RIDGE - RISE * 3.2 - 0.6, 0.35, 0.3, 0.3);
            }
            fbox(gx, W / 2 - 4.6, RIDGE - kp - 0.1, 0.35, 9.2, 0.35);     // collar tie
        }
    }
}

// ---------------------------------------------------------------- tool / motor-car shed (ESTIMATE)
module shed_body() {
    paint("foundation") fbox(SX0, SY0, 0, SL, SW, 0.4);
    paint("walls") difference() {
        fbox(SX0, SY0, 0.4, SL, SW, SPLATE - 0.4);
        fbox(SX0 + 0.4, SY0 + 0.4, 0.3, SL - 0.8, SW - 0.8, SPLATE);
    }
    paint("walls") for (x = [SX0 + 1 : 1 : SX0 + SL - 0.5], s = [0, 1])           // board battens
        fbox(x, s ? SY0 + SW : SY0 - 0.08, 0.4, 0.15, 0.08, SPLATE - 0.4);
    for (x = [SX0, SX0 + SL - 0.4]) paint("walls")
        translate([ft(x), ft(SY0), ft(SPLATE)]) rotate([90, 0, 90]) linear_extrude(ft(0.4))
            polygon([[0, 0], [ft(SW), 0], [ft(SW / 2), ft(SRISE * SW / 2)]]);
    paint("trim") for (x = [SX0 - 0.2, SX0 + SL - 0.2], y = [SY0 - 0.2, SY0 + SW - 0.2]) fbox(x, y, 0.4, 0.4, 0.4, SPLATE - 0.4);
    S = [SX0, SL, SY0, SW];
    on_face(S, SX0 + 5, 1) shed_door(6, 7);        // motor-car door, track side
    on_face(S, SY0 + 5, 2) shed_door(4, 7);        // man door, west end
}
module shed_door(w, h) translate([-ft(w) / 2, ft(0.4), 0]) {
    paint("doors") cube([ft(w), ft(h), ft(0.12)]);
    paint("trim") {
        for (x = [-ft(0.3), ft(w)]) translate([x, 0, 0]) cube([ft(0.3), ft(h + 0.3), ft(0.2)]);
        translate([-ft(0.3), ft(h), 0]) cube([ft(w + 0.6), ft(0.3), ft(0.2)]);
        for (z = [0.8, h / 2, h - 1]) translate([0, ft(z), 0]) cube([ft(w), ft(0.35), ft(0.2)]);
    }
}
module shed_roof() {
    paint("roof") roof_solid(SX0 - SOV, SL + 2 * SOV, SY0 - SOV, SW + 2 * SOV, SPLATE - SOV * SRISE, SRISE, 1);
    paint("trim") for (s = [0, 1]) fbox(SX0 - SOV, s ? SY0 + SW + SOV - 0.2 : SY0 - SOV, SPLATE - SOV * SRISE - 0.5, SL + 2 * SOV, 0.2, 0.5);
}

// ---------------------------------------------------------------- platform (ESTIMATE)
PX0 = SX0; PL = L + 10 - SX0;
module platform() paint("platform") difference() {
    fbox(PX0, W, 0, PL, 14, 0.8);
    fbox(BX0 - 0.01, W - 0.01, -1, BW + 0.02, BD + 0.02, 3);
}

// ---------------------------------------------------------------- output
module part(p) {
    if (p == "depot") depot_body();
    else if (p == "depot_roof") depot_roof();
    else if (p == "shed") shed_body();
    else if (p == "shed_roof") shed_roof();
    else if (p == "platform") platform();
}
function span(p) = p == "shed" || p == "shed_roof" ? [SX0 - SOV, SL + 2 * SOV]
                 : p == "platform" ? [PX0, PL] : [-GOV, L + 2 * GOV];
module cut(p) {
    if (SPLIT[0] <= 1) children();
    else let (s = span(p), len = s[1] / SPLIT[0], a = s[0] + SPLIT[1] * len)
        intersection() { children(); fbox(a, -50, -1, len, 120, 60); }
}

if (PART == "all") { depot_body(); depot_roof(); shed_body(); shed_roof(); platform(); }
else cut(PART) part(PART);
