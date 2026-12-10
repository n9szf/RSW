// =====================================================================
//  MILWAUKEE ROAD - IONE, WASH. DEPOT (Metaline Falls branch, ex Idaho & Washington Northern)
//  Storey-and-a-half wood combination depot: waiting room, agent's office and freight room
//  on the ground floor, rooms in the roof lit by two windows in each gable. Deep "hooded"
//  gables: the rake stands about 3 ft off the gable wall on a collar beam and knee braces.
//  Built about 1909 by the Idaho & Washington Northern (F. A. Blackwell); Milwaukee Road
//  operated the line from 1914 (owned from 1916) until the Port of Pend Oreille took it over on
//  1 Oct 1979 (Pend Oreille Valley RR). The depot was moved 50-80 ft east across Railroad Ave
//  and is a private house at Railroad Ave and Main St, Ione. It survives. Rib Side Works, 9 Dec 2026.
//
//  NO DRAWING FOUND: MPL MilwRoad has no Ione, Metaline or I&WN structure item (searched 9 Dec 2026).
//  Photo-scaled from two photos and the Google satellite roof:
//   - Waymarking WMKYE4 (T0SHEA, 27 Apr 2014, 1920 x 1080): north gable end and west (track) side.
//   - trainweb.org Chris Guenzler, Pend Oreille Hiawatha trip, 23 May 2004: same view, older roof.
//   - Google Maps satellite (2026): main roof about 8.6 x 20.5 m over the eaves and rakes,
//     ridge north-south, later additions on the east side (pink flat-roof annex, a garage wing).
//  KNOWN (from the photos)
//   - gable roof, ridge along the track, deep eaves on knee braces about every 8 ft; the gables
//     are hooded: rake about 3 ft out on a horizontal collar beam with two knee braces under it
//     and a long strut under each lower rake end. Two lower and two upper windows in the north gable.
//   - drop siding full height, no wainscot belt; corner boards and plain casings.
//   - west side (from the north end): window, passenger door, window, (blank), window, window,
//     freight door, window, door, window. Lower windows 6-over-6 (two lights wide); upper 1-over-1.
//   - 2004: cream siding, brown trim, dark purple-brown roof. 2014: tan siding, dark brown trim,
//     tan ribbed metal roof.
//  ESTIMATE (to check)
//   - body 62 x 24 ft (roof measure less 2'-6" eaves and 3'-0" rakes; perspective count gives
//     61-65 ft), floor 1'-6" above grade, plate 12 ft over the floor, roof pitch 9 in 12, upper
//     floor 10 ft over the ground floor, every opening centre and size (+-1 ft), the whole east
//     (town) side and the south gable (hidden by the additions in every photo), chimney,
//     track platform, name boards, which side faced the track (west = track side taken, the
//     depot was moved straight east), ALL railroad-era colours.
//
//  x along the track, x = 0 SOUTH (freight) end, x = L north (waiting-room) end, y = 0 town (east)
//  side, track (west) side +y, feet.  SCALE: 29 = G, 48 = O, 87 = HO.
//  ERA 1 = railroad era 1909-1979 (cream body, brown trim, wood shingles; ESTIMATE from the 2004
//          paint), ERA 2 = house era as photographed 2014 (tan, dark brown trim, tan metal roof).
//  PART: "all" (assembled, coloured) or a kit part laid flat for printing:
//    "wall_track", "wall_town", "end_north", "end_south", "hood" (print 2: collar beam, braces,
//    rake struts), "roof" (print 2), "chimney", "platform", "floor", "interior" (ground floor
//    fit-out, use instead of "floor"), "upper" (upper floor with rooms and furniture, lift-out).
//  INTERIOR: 1 = draw the interior in "all", 0 = none.
//  CUT: 0 = whole depot, 1 = roof and chimney off (upper rooms show), 2 = also upper floor off and
//    every wall cut 7.5 ft above the floor (ground floor shows).
//    INTERIOR LAYOUT IS AN ESTIMATE (no plan or interior photo found): freight room 0-34 ft, office
//    34-46 ft with the stair to the agent's rooms, waiting room 46-62 ft; upstairs storage loft over
//    the freight room, sitting room/kitchen over the office, bedroom over the waiting room.
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
// =====================================================================
SCALE   = 87;
PART    = "all";
SECTION = 0;
BED     = 240;      // usable print bed, mm
ERA     = 1;
INTERIOR = 1;
CUT     = 0;
COL_SIGN   = "#ECE8DC";  COL_LETTER = "#1E1E1E";
COL_LINING = "#D8CCA6";  COL_FLOOR = "#9C7A52";  COL_FURN = "#6B4A2E";  COL_IRON = "#2B2B2B";   // interior
COL_BED    = "#C9C2B0";
include <../../../_common/rsw_depot.scad>

COL_BODY   = ERA == 2 ? "#C9B27A" : "#E3D7AE";   // siding
COL_TRIM   = ERA == 2 ? "#4A3424" : "#6B4630";   // trim, braces, casings
COL_SASH   = COL_TRIM;
COL_ROOF   = ERA == 2 ? "#9E8A6E" : "#4F4249";   // 2014 tan metal / dark stained shingles
COL_DOOR   = ERA == 2 ? "#3E7A4E" : "#6B4630";
COL_PLAT   = "#8A7E6E";
PAINTS = [["walls", COL_BODY], ["trim", COL_TRIM], ["roof", COL_ROOF],
          ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH], ["sign", COL_SIGN], ["letters", COL_LETTER],
          ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE],
          ["lining", COL_LINING], ["floor", COL_FLOOR], ["furniture", COL_FURN], ["iron", COL_IRON], ["bedding", COL_BED]];

L = 62;  W = 24;  TW = 0.5;            // outside length, width, wall thickness (ESTIMATE)
FLOOR = 1.5;                           // floor above grade (ESTIMATE, deck height in 2014)
SILL  = FLOOR + 3;                     // ground-floor window sills
PLATE = FLOOR + 12;                    // wall plate (photo-scaled, +-1 ft)
R = 9 / 12;  A = atan(R);  T = 0.5;  RT = T / cos(A);
OV = 2.5;  RAKE = 3;
RIDGE = PLATE + RT + R * W / 2;        // top of the roof at the ridge
CEIL = FLOOR + 9.5;                    // ground-floor ceiling = underside of the upper floor
UPF  = FLOOR + 10;                     // upper floor
VT   = PLATE + 3.6;                    // top of the gable collar beam
HB   = W / 2 - (VT - PLATE) / R;       // half span of the collar beam (meets the roof underside)
CHIM = [46, 5];                        // chimney on the office / waiting-room partition, town side (ESTIMATE)
GROOVE = max(0.05, 0.2 * SCALE / 304.8);     // siding groove depth, ft (at least 0.2 mm)
MUN = max(0.1, 0.3 * SCALE / 304.8);         // window muntin, ft (at least 0.3 mm)

// ---- openings: [x, side, w, h, sill, cols, rows]  side 0 town, 1 track, 2 south end (x = y), 3 north end
//      cols x rows = lights in each sash (rows 0 = one big light, 1-over-1)
SW = 2.8;  SH = 6.0;
UW = [2.2, 3.4, FLOOR + 11];          // upper gable windows
WINS = [
    [59.0, 1, SW, SH, SILL, 2, 3], [51.2, 1, SW, SH, SILL, 2, 3], [41.5, 1, SW, SH, SILL, 2, 3],      // track (west)
    [36.2, 1, SW, SH, SILL, 2, 3], [25.2, 1, SW, SH, SILL, 2, 3], [8.0, 1, SW, SH, SILL, 2, 3],
    [8.0, 0, SW, SH, SILL, 2, 3], [20.0, 0, SW, SH, SILL, 2, 3], [39.0, 0, SW, SH, SILL, 2, 3],       // town (ESTIMATE)
    [43.5, 0, SW, SH, SILL, 2, 3], [52.0, 0, SW, SH, SILL, 2, 3],
    [6.8, 3, SW, SH, SILL, 2, 3], [17.2, 3, SW, SH, SILL, 2, 3],                                        // north end
    [W / 2 - 3.5, 3, UW[0], UW[1], UW[2], 1, 0], [W / 2 + 3.5, 3, UW[0], UW[1], UW[2], 1, 0],
    [17.5, 2, SW, SH, SILL, 2, 3],                                                                       // south end (ESTIMATE)
    [W / 2 - 3.5, 2, UW[0], UW[1], UW[2], 1, 0], [W / 2 + 3.5, 2, UW[0], UW[1], UW[2], 1, 0]];
// doors: [x, side, w, h, type]  type 0 passenger with transom, 3 double board freight door
DOORS = [[54.9, 1, 3, 7.25, 0], [30.1, 1, 5, 8, 3], [19.2, 1, 3, 7.25, 0],
         [30.1, 0, 5, 8, 3], [57.5, 0, 3, 7.25, 0], [8.0, 2, 5, 8, 3]];

module FT() scale(304.8 / SCALE) children();
MAINB = [0, L, 0, W, PLATE, R, 5, OV, 0];          // block record for on_face()

// ---- windows and doors, drawn in the x-z plane, z outward (as rsw_depot) ----------------------
module win(w, h, sill, nc, nr) {
    translate([-ft(w) / 2, ft(sill), 0]) {
        paint("glass") cube([ft(w), ft(h), ft(0.06)]);
        paint("sash") {
            translate([-ft(0.4), -ft(0.4), 0]) cube([ft(w + 0.8), ft(0.4), ft(0.4)]);            // sill
            translate([-ft(0.4), ft(h), 0]) cube([ft(w + 0.8), ft(0.5), ft(0.3)]);               // head
            for (x = [-ft(0.35), ft(w)]) translate([x, 0, 0]) cube([ft(0.35), ft(h), ft(0.25)]); // casing
            translate([0, ft(h) / 2 - ft(0.09), 0]) cube([ft(w), ft(0.18), ft(0.2)]);            // meeting rail
            if (nr > 0) {
                for (k = [1 : 1 : nc - 1]) translate([ft(w * k / nc - MUN / 2), 0, 0]) cube([ft(MUN), ft(h), ft(0.12)]);
                for (s = [0, 1], k = [1 : 1 : nr - 1]) translate([0, ft(s * h / 2 + h / 2 * k / nr - MUN / 2), 0]) cube([ft(w), ft(MUN), ft(0.12)]);
            }
        }
    }
}
module board_door(w, h) translate([-ft(w) / 2, ft(FLOOR), 0]) {
    paint("doors") difference() {
        cube([ft(w), ft(h), ft(0.2)]);
        for (u = [0.5 : 0.5 : w - 0.2]) translate([ft(u) - ft(0.03), -1, ft(0.2) - ft(GROOVE)]) cube([ft(0.06), ft(h) + 2, 1]);
    }
    paint("trim") {
        for (x = [-ft(0.4), ft(w)]) translate([x, 0, 0]) cube([ft(0.4), ft(h + 0.4), ft(0.3)]);
        translate([-ft(0.4), ft(h), 0]) cube([ft(w + 0.8), ft(0.4), ft(0.35)]);
        translate([ft(w) / 2 - ft(0.07), 0, 0]) cube([ft(0.14), ft(h), ft(0.3)]);
        for (v = [0.8, h / 2, h - 1]) translate([0, ft(v), 0]) cube([ft(w), ft(0.45), ft(0.28)]);  // ledges
    }
}
module any_door(w, h, type) { if (type == 3) board_door(w, h); else door(w, h, type); }

// ---- wall slabs, wall frame: u along the wall, v up, outside face at w = 0, inside +w ---------
module wall_shape(len, gable) {
    if (gable) polygon([[0, 0.5], [len, 0.5], [len, PLATE], [len / 2, PLATE + R * len / 2], [0, PLATE]]);
    else polygon([[0, 0.5], [len, 0.5], [len, PLATE], [0, PLATE]]);
}
module wall_slab(len, gable) difference() {
    linear_extrude(TW) wall_shape(len, gable);
    for (v = [0.5 + 0.45 : 0.45 : PLATE + R * len / 2]) translate([-1, v, -0.01]) cube([len + 2, 0.06, GROOVE]);  // drop siding
}
// eave knee brace: post on the wall, strut out to the eave, top arm under the roof; vtop = underside
module knee(u, vtop, reach, slope = 0) {
    hull() { translate([u - 0.13, vtop - 2.6, -0.3]) cube([0.26, 2.6 - 0.05, 0.3]); }
    hull() { translate([u - 0.13, vtop - 2.2, -0.45]) cube([0.26, 0.3, 0.2]);
             translate([u - 0.13, vtop - slope * reach - 0.45, -reach + 0.15]) cube([0.26, 0.3, 0.2]); }
    hull() { translate([u - 0.13, vtop - 0.35, -0.3]) cube([0.26, 0.3, 0.3]);
             translate([u - 0.13, vtop - slope * reach - 0.35, -reach]) cube([0.26, 0.3, 0.3]); }
}
module wall_painted(len, gable, braces = []) {
    paint("walls") wall_slab(len, gable);
    paint("trim") {
        translate([-0.1, 0.5, -0.15]) cube([len + 0.2, 0.6, 0.15]);                 // water table
        for (u = [-0.16, len - 0.4]) translate([u, 0.5, -0.15]) cube([0.56, PLATE - 0.5, 0.15]);   // corner boards
        if (gable) for (s = [0, 1]) translate(s ? [len, PLATE] : [0, PLATE]) mirror([s, 0])   // rake board on the wall
            rotate([0, 0, A]) translate([0, -0.45, -0.15]) cube([len / 2 / cos(A), 0.45, 0.15]);
        else translate([-0.1, PLATE - 0.75, -0.15]) cube([len + 0.2, 0.75, 0.15]);   // frieze under the eave
        for (b = braces) knee(b, PLATE - 0.08, OV - 0.4, R);
    }
}
// place a wall-frame child on a face (outside at the face)
module face(side) {
    if (side == 0) FT() translate([0, 0, 0]) rotate([90, 0, 0]) mirror([0, 0, 1]) children();
    if (side == 1) FT() translate([L, W, 0]) rotate([90, 0, 180]) mirror([0, 0, 1]) children();
    if (side == 2) FT() translate([0, W, 0]) rotate([90, 0, -90]) mirror([0, 0, 1]) children();
    if (side == 3) FT() translate([L, 0, 0]) rotate([90, 0, 90]) mirror([0, 0, 1]) children();
}
LBR = [1.0, 9, 17, 25, 33, 41, 49, 57, L - 1.0];            // eave knee braces, both long sides (photo: about 8 ft)

// ---- gable hood: collar beam across the rake, two knee braces under it, a strut under each rake end
// brace drawn flat in its own plane: a = out from the wall, b = up (top at b = 0)
module brace2d(reach, drop) {
    hull() { translate([0, -drop]) square([0.3, drop]); }
    hull() { translate([0, -drop * 0.85]) square([0.3, 0.3]); translate([reach - 0.3, -0.6]) square([0.3, 0.3]); }
    hull() { translate([0, -0.35]) square([0.3, 0.35]); translate([reach - 0.3, -0.35]) square([0.3, 0.35]); }
}
HBR = [W / 2 - 5.6, W / 2 + 5.6];                           // knee braces under the collar beam
SVA = [0.4, PLATE - 3.5, 0];                                 // rake strut: foot on the wall (u, v, out)
SVB = [-OV + 0.5, PLATE - OV * R - 0.35, RAKE - 0.4];        //             head under the rake end
SLEN = norm(SVB - SVA);
module hood() {                                                // in the wall frame (w = -out)
    paint("trim") {
        translate([W / 2 - HB, VT - 0.8, -(RAKE - 0.1)]) cube([2 * HB, 0.8, 0.5]);           // collar beam
        for (u = HBR) translate([u - 0.13, VT - 0.8, 0]) rotate([0, 90, 0]) linear_extrude(0.26) brace2d(RAKE - 0.4, 3.0);
        for (s = [0, 1]) let (a = [s ? W - SVA[0] : SVA[0], SVA[1], -SVA[2]], b = [s ? W - SVB[0] : SVB[0], SVB[1], -SVB[2]])
            hull() { translate(a) cube(0.3, center = true); translate(b) cube(0.3, center = true); }
    }
}
module hood_flat() FT() paint("trim") {                       // kit: the same pieces laid flat
    cube([2 * HB, 0.8, 0.5]);
    for (k = [0, 1]) translate([1 + k * 5, 4.5, 0]) linear_extrude(0.26) brace2d(RAKE - 0.4, 3.0);
    for (k = [0, 1]) translate([0, 5.5 + k * 0.8, 0]) cube([SLEN + 0.3, 0.3, 0.3]);
}

// ---- roof: flat panels with shingle courses (ERA 1) or ribs (ERA 2), fascia, barge boards, rafter tails
MS = (W / 2 + OV) / cos(A);  MLR = L + 2 * RAKE;  OVS = OV / cos(A);
module roof_panel(Lr, S) FT() {
    paint("roof") difference() {
        cube([Lr, S, T]);
        if (ERA == 1) for (v = [0.42 : 0.42 : S - 0.2]) translate([-1, v, T - 0.05]) cube([Lr + 2, 0.06, 0.2]);
    }
    if (ERA == 2) paint("roof") for (u = [0.5 : 1.0 : Lr - 0.3]) translate([u, 0, T]) cube([0.08, S, 0.08]);   // metal ribs
    paint("trim") {
        translate([0, S - 0.15, -0.5]) cube([Lr, 0.15, 0.5]);                                   // fascia
        for (u = [0, Lr - 0.25]) translate([u, 0, -0.7]) cube([0.25, S, 0.7]);                // barge boards
        for (u = [RAKE + 0.1 : 2 : Lr - RAKE]) translate([u, S - OVS, -0.45]) cube([0.17, OVS - 0.1, 0.45]);  // rafter tails
    }
}
module roof_place(xa, yc, ztop, s) translate([ft(xa), ft(yc), ft(ztop)])
    mirror([0, s ? 0 : 1, 0]) rotate([-A, 0, 0]) translate([0, 0, -ft(T)]) children();
module main_roof() for (s = [0, 1]) roof_place(-RAKE, W / 2, RIDGE, s) roof_panel(MLR, MS);

// ---- chimney: brick stack from the upper floor through the town-side slope (ESTIMATE) ----------
CHTOP = RIDGE + 1.5;
module chimney() FT() paint("chimney") difference() {
    union() { translate([CHIM[0] - 0.67, CHIM[1] - 0.75, UPF]) cube([1.33, 1.5, CHTOP - UPF]);
              translate([CHIM[0] - 0.85, CHIM[1] - 0.93, CHTOP - 0.4]) cube([1.7, 1.86, 0.4]); }
}

// ---- name boards on the gable ends, between the lower and upper windows (ERA 1, ESTIMATE) -------
module boards() if (ERA == 1) for (side = [2, 3]) face(side) {
    paint("sign") translate([W / 2 - 3.0, FLOOR + 9.55, -0.25]) cube([6.0, 1.25, 0.25]);
    paint("letters") translate([W / 2, FLOOR + 10.18, -0.35])
        linear_extrude(0.12) text("IONE", size = 0.85, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}

// ---- track platform (ESTIMATE) ---------------------------------------------------------------
TPL = [-6, L + 12, 12, 0.6];                         // x0, length, width, height
module platform() FT() paint("platform") difference() {
    union() { translate([TPL[0], W, 0]) cube([TPL[1], TPL[2], TPL[3]]);
              for (x = [54.9, 30.1, 19.2]) translate([x - 2.5, W, 0]) cube([5, 1.6, (FLOOR + TPL[3]) / 2]); }   // door steps
    for (y = [W + 0.5 : 0.5 : W + TPL[2] - 0.2]) translate([TPL[0] - 1, y, TPL[3] - 0.04]) cube([TPL[1] + 2, 0.04, 1]);
}

// ---- the body ----------------------------------------------------------------------------------
module body(with_hood = true) {
    face(0) wall_painted(L, false, LBR);
    face(1) wall_painted(L, false, LBR);
    face(2) wall_painted(W, true);
    face(3) wall_painted(W, true);
    for (o = WINS)  on_face(MAINB, o[0], o[1]) win(o[2], o[3], o[4], o[5], o[6]);
    for (o = DOORS) on_face(MAINB, o[0], o[1]) any_door(o[2], o[3], o[4]);
    if (with_hood) for (side = [2, 3]) face(side) hood();
    boards();
    paint("foundation") FT() cube([L, W, 0.5]);
}
module assembled() {
    if (CUT == 2) intersection() { union() { body(); interior(); } fbox(-30, -30, -1, L + 60, W + 60, FLOOR + 7.5); }
    else { body(); interior(); if (INTERIOR) upper_fit(); }
    if (CUT == 0) { main_roof(); chimney(); }
    platform();
}

// ---- interior (ESTIMATE layout, see the header) ----------------------------------------------
PX = [34, 46];                         // partitions: freight room | office | waiting room
PT = 0.4;                              // partition thickness
STAIR = [PX[0] + PT / 2, TW + 0.1, 3.0, 9.5];  // x0, y top end, width, run (rises toward y = TW)
// ground-floor lining of the outside walls with the window and door openings shown as glass / doors
function opens(side, lo, hi) = concat(
    [for (o = WINS) if (o[1] == side && o[4] >= lo && o[4] < hi) [o[0], o[2], o[3], o[4], 0]],
    [for (o = DOORS) if (o[1] == side && lo < FLOOR + 1) [o[0], o[2], o[3], FLOOR, 1]]);
function ucoord(side, x) = side == 1 ? L - x : side == 2 ? W - x : x;
module patch(o) {
    if (o[4] == 0) { paint("glass") cube([o[1], o[2], 0.04]);
                     paint("sash") { translate([0, o[2] / 2 - 0.08, 0]) cube([o[1], 0.16, 0.12]);
                                     for (u = [-0.3, o[1]]) translate([u, -0.3, 0]) cube([0.3, o[2] + 0.6, 0.12]);
                                     translate([-0.3, -0.35, 0]) cube([o[1] + 0.6, 0.35, 0.3]); } }    // stool
    else paint("doors") cube([o[1], o[2], 0.12]);
}
module lining(side, len) face(side) {
    paint("lining") difference() {
        translate([TW, FLOOR, TW]) cube([len - 2 * TW, CEIL - FLOOR, 0.06]);
        for (o = opens(side, 0, CEIL)) translate([ucoord(side, o[0]) - o[1] / 2, o[3], TW - 0.1]) cube([o[1], o[2], 0.3]);
    }
    for (o = opens(side, 0, CEIL)) translate([ucoord(side, o[0]) - o[1] / 2, o[3], TW + 0.02]) patch(o);
}
module upper_patches() for (side = [2, 3]) face(side)
    for (o = opens(side, CEIL, 99)) translate([ucoord(side, o[0]) - o[1] / 2, o[3], TW + 0.02]) patch(o);
module linings() { lining(0, L); lining(1, L); lining(2, W); lining(3, W); }

module partition(x, doory, tw) {     // tw = ticket window y (0 = none)
    paint("lining") difference() {
        translate([x - PT / 2, TW, FLOOR]) cube([PT, W - 2 * TW, CEIL - FLOOR]);
        translate([x - 1, doory - 1.5, FLOOR - 0.1]) cube([2, 3, 7.1]);
        if (tw) translate([x - 1, tw - 1.2, FLOOR + 3.6]) cube([2, 2.4, 2.4]);
    }
    paint("furniture") {
        for (s = [-1, 1]) translate([x + s * (PT / 2 + 0.05) - 0.05, doory - 1.8, FLOOR]) cube([0.1, 0.3, 7.3]);   // door casing
        translate([x - PT / 2 - 0.1, doory - 1.8, FLOOR + 7]) cube([PT + 0.2, 3.6, 0.3]);
        translate([x - PT / 2 - 0.1, TW, FLOOR]) cube([PT + 0.2, W - 2 * TW, 0.5]);                                // baseboard
        if (tw) { translate([x - 1.2, tw - 1.5, FLOOR + 3.4]) cube([2.4, 3, 0.2]);                                 // ticket shelf
                  for (k = [-0.8 : 0.4 : 0.85]) translate([x - 0.05, tw + k - 0.04, FLOOR + 3.6]) cube([0.1, 0.08, 2.4]); }  // grille
    }
}
module wall_bench(x0, y0, len, dir) {   // dir: 0 back toward -y, 1 back toward +y, 2 back toward +x
    paint("furniture") rotate_about(x0, y0, dir == 2 ? 90 : dir == 1 ? 180 : 0) {
        translate([x0, y0, FLOOR + 1.4]) cube([len, 1.6, 0.15]);
        translate([x0, y0, FLOOR + 1.55]) cube([len, 0.15, 1.6]);
        for (u = [0, len / 2 - 0.1, len - 0.2]) translate([x0 + u, y0, FLOOR]) cube([0.2, 1.6, 1.4]);
    }
}
module rotate_about(x, y, a) translate([x, y, 0]) rotate([0, 0, a]) translate([-x, -y, 0]) children();   // feet (inside FT)
module stove(x, y, z0, top) paint("iron") {
    translate([x, y, z0]) { for (i = [-1, 1], j = [-1, 1]) translate([i * 0.6, j * 0.6, 0]) cylinder(r = 0.1, h = 0.8, $fn = 8);
        translate([0, 0, 0.8]) cylinder(r = 0.95, h = 2.6, $fn = 24); translate([0, 0, 3.4]) cylinder(r1 = 0.95, r2 = 0.4, h = 0.5, $fn = 24);
        cylinder(r = 0.22, h = top - z0 - 0.3, $fn = 12); }
    hull() { translate([x, y, top - 0.5]) sphere(r = 0.22, $fn = 12); translate([CHIM[0], CHIM[1], top - 0.5]) sphere(r = 0.22, $fn = 12); }
    translate([x - 1.6, y - 1.6, z0]) cube([3.2, 3.2, 0.06]);                     // stove board
}
module stair() paint("furniture") {                                               // closed stringer stair, rises toward y = TW
    n = 13;  rise = (UPF - FLOOR) / n;  run = STAIR[3] / n;
    for (k = [0 : n - 1]) translate([STAIR[0], STAIR[1] + STAIR[3] - (k + 1) * run, FLOOR]) cube([STAIR[2], run + 0.05, (k + 1) * rise]);
    translate([STAIR[0] + STAIR[2] - 0.15, STAIR[1], FLOOR]) cube([0.15, 0.15, UPF - FLOOR + 3]);         // newel at the top
}
module interior_fit() FT() {
    paint("floor") difference() {                                                    // floor, plank lines
        translate([TW + 0.01, TW + 0.01, 0.5]) cube([L - 2 * TW - 0.02, W - 2 * TW - 0.02, FLOOR - 0.5]);
        for (u = [TW + 0.5 : 0.5 : L - TW]) translate([u, -1, FLOOR - 0.03]) cube([0.04, W + 2, 1]);
        translate([TW + 0.6, TW + 0.6, 0]) cube([L - 2 * TW - 1.2, W - 2 * TW - 1.2, FLOOR - 0.4]);   // hollow underneath
    }
    partition(PX[0], 19, 0);
    partition(PX[1], 21, 15.5);
    stair();
    // waiting room: wall benches, a double bench, stove
    wall_bench(48.5, TW + 0.05, 6, 0);  wall_bench(L - TW - 0.05, TW + 2, 3.5, 2);  wall_bench(L - TW - 0.05, 9.5, 5, 2);
    wall_bench(L - TW - 0.05, 18.5, 4, 2);  wall_bench(57.5 + 2, W - TW - 0.05, 2.5, 1);
    paint("furniture") translate([51, 12.2, FLOOR]) { cube([6, 0.2, 3.1]); translate([0, -1.6, 1.4]) cube([6, 3.4, 0.15]);
        for (u = [0, 2.9, 5.8]) translate([u, -1.6, 0]) cube([0.2, 3.4, 1.4]); }
    stove(48.6, 6.5, FLOOR, CEIL);
    // office: telegraph table under the track windows, desk, chair, safe, ticket case at the ticket window
    paint("furniture") {
        translate([35.0 + 2.2, W - TW - 2.4, FLOOR + 2.5]) cube([7.6, 2.4, 0.15]);
        for (u = [37.4, 44.6]) translate([u, W - TW - 2.3, FLOOR]) cube([0.2, 2.2, 2.5]);
        translate([40, W - TW - 4.2, FLOOR]) { cube([1.3, 1.3, 1.5]); translate([0, 1.2, 1.5]) cube([1.3, 0.15, 1.5]); }
        translate([40.5, TW + 0.1, FLOOR]) { cube([4.4, 2.6, 2.5]); translate([0, 0, 2.5]) cube([4.4, 2.6, 0.12]); }
        translate([42, 3.6, FLOOR]) { cube([1.4, 1.4, 1.5]); translate([0, -0.1, 1.5]) cube([1.4, 0.15, 1.5]); }   // chair
        translate([PX[1] - PT / 2 - 2.2, 12.5, FLOOR]) cube([2.2, 1.6, 3.4]);                                       // ticket case
        translate([PX[1] - PT / 2 - 1.6, 12.6, FLOOR + 3.4]) cube([1.6, 1.4, 2.6]);
    }
    paint("iron") translate([PX[0] + PT / 2 + 3.4, 9.0, FLOOR]) cube([2.4, 2.2, 3.6]);                          // safe
    stove(39.5, 8.5, FLOOR, CEIL);
    // freight room: platform scale, crates, barrels, sacks
    paint("furniture") {
        translate([12, 9, FLOOR]) cube([6, 4.5, 0.12]);
        translate([11.4, 10.5, FLOOR]) { cube([0.4, 0.4, 4.6]); translate([-0.3, -0.3, 4.6]) cube([1, 1, 0.5]); }
        for (c = [[1, 1, 2.5, 2, 2], [1, 3.5, 2, 2, 1.6], [3.6, 1, 2, 2.5, 2], [1, 19, 3, 2.5, 2.2]]) translate([c[0], c[1], FLOOR]) cube([c[2], c[3], c[4]]);
        translate([1.2, 1.2, FLOOR + 2]) cube([2, 1.6, 1.4]);
        for (b = [[22.2, 2.0], [24.4, 2.0], [22.4, 4.2]]) translate([b[0], b[1], FLOOR]) cylinder(r = 1, h = 2.9, $fn = 20);
    }
}
module interior() { if (INTERIOR) { linings(); interior_fit(); } }

// ---- upper floor (lift-out): floor, room partitions under the roof, furniture -----------------
function hw(z) = W / 2 - TW - (z - PLATE) / R;           // inside half width under the roof at height z
module roof_room_wall(x) {                                 // partition shaped to the roof
    zc = PLATE + R * (W / 2 - TW) - 0.3;
    translate([x - PT / 2, 0, 0]) rotate([90, 0, 90]) linear_extrude(PT)
        polygon([[TW, UPF], [W - TW, UPF], [W - TW, PLATE - 0.1], [W / 2, zc], [TW, PLATE - 0.1]]);
}
module upper_fit() { upper_in(); upper_patches(); }
module upper_in() FT() {
    paint("floor") difference() {
        translate([TW + 0.01, TW + 0.01, CEIL]) cube([L - 2 * TW - 0.02, W - 2 * TW - 0.02, UPF - CEIL]);
        for (u = [TW + 0.5 : 0.5 : L - TW]) translate([u, -1, UPF - 0.03]) cube([0.04, W + 2, 1]);
        translate([STAIR[0] - 0.1, TW - 0.1, CEIL - 1]) cube([STAIR[2] + 0.4, 6.0, 3]);                         // stair well
        translate([CHIM[0] - 0.7, CHIM[1] - 0.8, CEIL - 1]) cube([1.4, 1.6, 3]);                               // chimney
    }
    paint("lining") difference() {
        union() { roof_room_wall(PX[0]); roof_room_wall(PX[1]); }
        translate([PX[1] - 1, 15 - 1.5, UPF - 0.1]) cube([2, 3, 6.9]);                                          // doors
        translate([PX[0] - 1, 15 - 1.5, UPF - 0.1]) cube([2, 3, 6.9]);
        translate([CHIM[0] - 0.7, CHIM[1] - 0.8, UPF - 1]) cube([1.4, 1.6, 30]);
    }
    paint("lining") for (s = [0, 1]) translate([0, s ? W - TW - 0.06 : TW, UPF]) cube([L, 0.06, PLATE - 0.1 - UPF]);  // knee walls
    paint("furniture") {                                                         // stair rail at the well
        translate([STAIR[0] + STAIR[2] + 0.2, TW + 0.1, UPF]) for (k = [0 : 4]) translate([0, k * 1.4, 0]) cube([0.15, 0.15, 3]);
        translate([STAIR[0] + STAIR[2] + 0.2, TW + 0.1, UPF + 2.9]) cube([0.15, 6, 0.15]);
        // bedroom (over the waiting room): double bed, dresser, wash stand, chair
        translate([54, 13, UPF]) { cube([6.5, 4.8, 1.6]); translate([6.2, 0, 0]) cube([0.3, 4.8, 3.6]); }
        translate([48.5, W - TW - 4.6, UPF]) cube([3.4, 1.8, 3.2]);
        translate([57.5, TW + 2.4, UPF]) cube([2.2, 1.4, 2.6]);
        // sitting room / kitchen (over the office): table and chairs, cupboard
        translate([40, 14, UPF]) { cube([3.6, 2.8, 0.12]); for (i = [0.2, 3.2], j = [0.2, 2.4]) translate([i, j, -2.5]) cube([0.2, 0.2, 2.5]); }
        for (c = [[39, 14.6], [43.8, 14.6]]) translate([c[0], c[1], UPF]) { cube([1.3, 1.3, 1.5]); translate([0, 0, 1.5]) cube([0.15, 1.3, 1.5]); }
        translate([43, W - TW - 4.6, UPF]) cube([2.6, 1.6, 4.0]);
        // loft over the freight room: trunks and boxes
        for (c = [[6, 9, 3, 2, 1.8], [10, 9.5, 2.4, 2, 1.6], [20, 13, 3, 2.2, 2]]) translate([c[0], c[1], UPF]) cube([c[2], c[3], c[4]]);
    }
    paint("bedding") translate([54, 13.1, UPF + 1.6]) cube([6.1, 4.6, 0.45]);
    stove(44.0, 5.5, UPF, PLATE + 0.5);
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
OUT = 2.4;                             // how far trim and braces stand off a wall
// long walls are cut between the end walls (the ends are full width); every panel outside face up
module kit() {
    if (PART == "wall_track") tiles(L, PLATE + 0.2)
        translate([ft(L), 0, -ft(W - TW)]) rotate([0, 0, 180]) rotate([90, 0, 0])
            intersection() { body(false); fbox(TW, W - TW, 0, L - 2 * TW, TW + OUT, PLATE + 0.1); }
    if (PART == "wall_town") tiles(L, PLATE + 0.2)
        translate([0, 0, ft(TW)]) rotate([-90, 0, 0])
            intersection() { body(false); fbox(TW, -OUT, 0, L - 2 * TW, TW + OUT, PLATE + 0.1); }
    if (PART == "end_south") tiles(EH, W + 1.2)
        translate([0, ft(0.6), ft(TW)]) rotate([0, 90, 0])
            intersection() { body(false); fbox(-OUT, -0.6, 0, TW + OUT, W + 1.2, EH); }
    if (PART == "end_north") tiles(EH, W + 1.2)
        translate([ft(EH), ft(0.6), -ft(L - TW)]) rotate([0, -90, 0])
            intersection() { body(false); fbox(L - TW, -0.6, 0, TW + OUT, W + 1.2, EH); }
    if (PART == "hood") hood_flat();
    if (PART == "interior") tiles(L - 2 * TW, W - 2 * TW) translate([-ft(TW), -ft(TW), -ft(0.5)]) interior_fit();
    if (PART == "upper") tiles(L - 2 * TW, W - 2 * TW) translate([-ft(TW), -ft(TW), -ft(CEIL)])
        intersection() { upper_fit(); fbox(TW, TW, CEIL - 0.01, L - 2 * TW, W - 2 * TW, 40); }
    if (PART == "floor") tiles(L - 2 * TW, W - 2 * TW) FT() paint("foundation") cube([L - 2 * TW - 0.02, W - 2 * TW - 0.02, 0.4]);
    if (PART == "roof") tiles(MLR, MS) translate([0, ft(MS), ft(T) + (ERA == 2 ? ft(0.08) : 0)]) rotate([180, 0, 0]) roof_panel(MLR, MS);
    if (PART == "chimney") translate([0, 0, ft(CHTOP)]) rotate([180, 0, 0]) translate([-ft(CHIM[0]), -ft(CHIM[1]), 0]) chimney();
    if (PART == "platform") tiles(TPL[1], TPL[2] + 1.7) translate([-ft(TPL[0]), -ft(W), 0]) platform();
}

if (PART == "all") assembled(); else kit();
echo(str("Ione depot at 1:", SCALE, ": ", round(ft(L)), " x ", round(ft(W)), " mm body, ridge ",
         round(ft(RIDGE)), " mm high, roof ", round(ft(MLR)), " x ", round(ft(2 * (W / 2 + OV))), " mm"));
