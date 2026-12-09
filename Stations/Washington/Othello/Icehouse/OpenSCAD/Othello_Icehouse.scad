// =====================================================================
//  MILWAUKEE ROAD - OTHELLO, WASH. ICEHOUSE AND CAR-ICING PLATFORM (about 1912-1950s)
//  Division point at the EAST end of the Coast Division electrification. Adams County.
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL - GRADE C SOURCES, MOSTLY ESTIMATED.
//
//  KNOWN
//   - Othello had "ice and coal houses" (HistoryLink 22988). Perishable (reefer) traffic was
//     important on the line (milwelectric.org Othello tour).
//   - PNR Archive WWA-0397 "Milwaukee Road depot and icehouse at Othello" (Ainsworth
//     collection, undated, steam + catenary so about 1915-1925): seen down the yard behind the
//     coal crane is a TALL, PLAIN-WALLED, BOARD-SIDED BOX with a LOW-PITCH GABLE ROOF and a
//     small raised HEAD HOUSE (ice-elevator house) on the roof, with LOWER GABLED SHEDS in
//     front of it.
//   - PNR WWAMP2455 (about 1920): an elevated timber deck on X-braced bents with a plank
//     railing, at about car-roof height, by the yard - taken here as the icing platform
//     (could also be a coal or cinder ramp: NOT CONFIRMED).
//   - Gone: no railroad structures were left in Othello by 1999 (city timeline); the yard
//     site is empty land on Google Earth.
//  ESTIMATE (no drawing found: MPL holds only Galewood, Chicago ice house 7338 (1919);
//            no Othello ice item on MPL, PNR or Flickr beyond the photos above)
//   - EVERY SIZE: house 40 x 100 ft, 28 ft to the eaves, 4/12 roof; head house 12 x 16 ft;
//     front shed 24 x 20 ft; platform 10 ft wide, 200 ft long, deck 13.5 ft above the rail.
//   - Door places and sizes, roof vents, board siding, ALL colours (box-car red body is
//     a guess; the photo is black and white).
//
//  x along the icing track, x = 0 = west end of the house, y = 0 = back (town) wall,
//  icing track on the +y side. Feet. Ground at z = 0, top of rail about z = 1.
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all" (assembled, coloured) or a kit part laid flat for printing:
//    "wall_track", "wall_back", "end_west", "end_east", "floor", "roof" (print 2),
//    "headhouse", "vents", "shed", "deck", "bents", "railing", "chute".
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
// =====================================================================
SCALE   = 87;
PART    = "all";
SECTION = 0;
BED     = 240;      // usable print bed, mm
PAINT   = "";       // "" draws everything; the render script exports one paint at a time
INTERIOR = true;    // draw the inside: lining, partitions, ice stacks, runway, elevator, trusses
ROOF     = true;    // false leaves the roof, head house and vents off (cutaway from above)
OPEN     = false;   // true leaves the track-side wall off (cutaway along the deck-level runway)

// colours (ESTIMATE)
COL_BODY = "#7A3B2A";  COL_TRIM = "#D8CFB8";  COL_ROOF = "#4B4946";  COL_DOOR = "#6A3326";
COL_FOUND = "#A8A398"; COL_TIMBER = "#6E5A46"; COL_DECK = "#8A7660";  COL_IRON = "#2B2B2B";
PAINTS = [["walls", COL_BODY], ["trim", COL_TRIM], ["roof", COL_ROOF], ["doors", COL_DOOR],
          ["foundation", COL_FOUND], ["timber", COL_TIMBER], ["platform", COL_DECK], ["iron", COL_IRON],
          ["lining", "#A88B66"], ["ice", "#BFD8E0"], ["sawdust", "#B08D57"]];
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0]) children(); }
function ft(v) = v * 304.8 / SCALE;
module FT() scale(304.8 / SCALE) children();
module fbox(x, y, z, l, w, h) { translate([ft(x), ft(y), ft(z)]) cube([ft(l), ft(w), ft(h)]); }

// ---- main sizes (ESTIMATE) --------------------------------------------------------------
L = 100;  W = 40;  PLATE = 28;  R = 4 / 12;  OV = 1.5;  RAKE = 1.5;  T = 0.5;  WT = 0.6;
A = atan(R);  RIDGE = PLATE + T / cos(A) + R * W / 2;
ROOMS = 4;                                   // ice rooms along the house, one door each
DECKZ = 14.5;  DW = 10;  PX0 = -50;  PLEN = 200;   // platform: deck top, width, start, length
TRK = W + DW + 6;                            // icing track centre line (y)
BENT = 12;                                   // bent spacing
HH = [L - 18, 12, 16, 9];                    // head house: x0, length (x), width (y), wall height
SHED = [-20, 20, 6, 24, 12];                 // front shed on the west end: x0, length, y0, width, plate
VENTS = [20, 45, 70];

// ---- walls: vertical boards, base and belt trim ------------------------------------------
module boards(l, h) {                         // board face in the (x, z) plane, thickness WT, +y out
    difference() {
        cube([l, WT, h]);
        for (x = [0.9 : 0.9 : l - 0.3]) translate([x - 0.04, WT - 0.06, -1]) cube([0.08, 0.2, h + 2]);
    }
}
module door(w, h, sill, tr = 0.35) {         // door with frame; positioned so its centre is x=0, face y=0
    paint("doors") translate([-w / 2, -0.01, sill]) difference() {
        cube([w, 0.2, h]);
        for (k = [1 : 3]) translate([k * w / 4 - 0.03, 0.12, -1]) cube([0.06, 0.2, h + 2]);
    }
    paint("trim") translate([-w / 2 - tr, -0.06, sill]) difference() {
        cube([w + 2 * tr, 0.3, h + tr]);
        translate([tr, -1, -1]) cube([w, 3, h + 1]);
    }
}
TDOORS = [for (i = [0 : ROOMS - 1]) (i + 0.5) * L / ROOMS];      // ice doors at deck level
module wall_long(side) {                      // side 1 track wall (y = W), 0 back wall (y = 0)
    translate([0, side ? W - WT : WT, 0]) mirror([0, side ? 0 : 1, 0]) {
        paint("walls") difference() {
            boards(L, PLATE);
            if (side) for (x = TDOORS) translate([x - 2.5, -1, DECKZ]) cube([5, 3, 7]);
            else translate([L / 2 - 3, -1, 1]) cube([6, 3, 8]);
        }
        paint("trim") {
            translate([-0.1, WT - 0.05, 0]) cube([L + 0.2, 0.3, 1.2]);          // base board
            translate([-0.1, WT - 0.05, PLATE - 1]) cube([L + 0.2, 0.3, 1]);    // frieze
            for (x = [-0.1, L - 0.6]) translate([x, WT - 0.05, 0]) cube([0.7, 0.3, PLATE]);  // corner boards
        }
        translate([0, WT, 0]) if (side) for (x = TDOORS) translate([x, 0, 0]) door(5, 7, DECKZ);
                              else translate([L / 2, 0, 0]) door(6, 8, 1);
    }
}
module gable_boards(w, h0) {                  // gable end in the (y, z) plane at x = 0, outer face -x
    pts = [[0, 0], [w, 0], [w, h0], [w / 2, h0 + R * w / 2], [0, h0]];
    difference() {
        rotate([90, 0, 90]) linear_extrude(WT) polygon(pts);
        for (y = [0.9 : 0.9 : w - 0.3]) translate([-0.1, y - 0.04, -1]) cube([0.16, 0.08, h0 + w]);
    }
}
module wall_end(e) {                          // e 0 west (x = 0), 1 east (x = L)
    translate([e ? L : 0, 0, 0]) mirror([e ? 1 : 0, 0, 0]) {
        paint("walls") difference() {
            gable_boards(W, PLATE);
            for (z = [6, 14, 22]) translate([-1, W / 2 - 2, z]) cube([3, 4, 4.5]);   // filling doors
        }
        paint("trim") {
            translate([-0.25, -0.1, 0]) cube([0.3, W + 0.2, 1.2]);
            translate([-0.25, -0.1, PLATE - 1]) cube([0.3, W + 0.2, 1]);
        }
        for (z = [6, 14, 22]) translate([0, W / 2, 0]) rotate([0, 0, 90]) door(4, 4.5, z, 0.3);
        // ice ladder / hoist beam over the filling doors
        paint("timber") translate([-3.5, W / 2 - 0.3, PLATE - 0.8]) cube([3.6, 0.6, 0.8]);
    }
}

// ---- roof ---------------------------------------------------------------------------------
MS = (W / 2 + OV) / cos(A);  MLR = L + 2 * RAKE;
module roof_panel(Lr, S) {
    paint("roof") difference() {
        cube([Lr, S, T]);
        for (v = [0.5 : 0.5 : S - 0.2]) translate([-1, v, T - 0.05]) cube([Lr + 2, 0.06, 0.2]);
    }
    paint("trim") {
        translate([0, S - 0.22, -0.6]) cube([Lr, 0.22, 0.6]);
        translate([0, 0, -0.7]) cube([0.22, S, 0.7]);
        translate([Lr - 0.22, 0, -0.7]) cube([0.22, S, 0.7]);
    }
}
module roof_place(xa, yc, ztop, s) translate([xa, yc, ztop])
    mirror([0, s ? 0 : 1, 0]) rotate([-A, 0, 0]) translate([0, 0, -T]) children();
module main_roof() for (s = [0, 1]) roof_place(-RAKE, W / 2, RIDGE, s) roof_panel(MLR, MS);

// ---- head house (ice elevator house) on the ridge -----------------------------------------
HR = 0.5;                                     // its own roof pitch 6/12
module headhouse() {
    x0 = HH[0]; l = HH[1]; w = HH[2]; h = HH[3]; y0 = W / 2 - w / 2;
    zb = RIDGE - R * w / 2 - 0.4;             // sits down over the main ridge
    paint("walls") intersection() {
        translate([x0, y0, zb]) cube([l, w, h + R * w / 2]);
        // V-notch underneath to fit the main roof
        translate([x0 - 1, 0, 0]) rotate([90, 0, 90]) linear_extrude(l + 2)
            polygon([[y0 - 1, zb + 0.2], [W / 2, RIDGE - 0.3 + 0.2 - 0.2], [y0 + w + 1, zb + 0.2],
                     [y0 + w + 1, 200], [y0 - 1, 200]]);
    }
    paint("trim") translate([x0 - 0.1, y0 - 0.1, zb + R * w / 2 + h - 0.8]) cube([l + 0.2, w + 0.2, 0.8]);
    hz = zb + R * w / 2 + h;
    paint("walls") for (xe = [x0, x0 + l - 0.5]) translate([xe, y0, hz - 0.01]) rotate([90, 0, 90])
        linear_extrude(0.5) polygon([[0, 0], [w, 0], [w / 2, HR * w / 2]]);     // gable infill
    for (s = [0, 1]) translate([x0 - 0.8, W / 2, hz + 0.25 / cos(atan(HR)) + HR * (w / 2)])
        mirror([0, s ? 0 : 1, 0]) rotate([-atan(HR), 0, 0]) translate([0, 0, -0.25]) {
            paint("roof") cube([l + 1.6, (w / 2 + 1) / cos(atan(HR)), 0.25]);
        }
    // louvred opening on the track side, small window on the end
    paint("doors") translate([x0 + l / 2 - 2, y0 + w - 0.1, zb + R * w / 2 + 2]) cube([4, 0.3, 4]);
    paint("trim") for (k = [0 : 5]) translate([x0 + l / 2 - 2, y0 + w + 0.1, zb + R * w / 2 + 2.3 + k * 0.65]) cube([4, 0.2, 0.15]);
    paint("doors") translate([x0 + l - 0.1, W / 2 - 1.5, zb + R * w / 2 + 3]) cube([0.3, 3, 3.5]);
}
function hh_top() = RIDGE - R * HH[2] / 2 - 0.4 + R * HH[2] / 2 + HH[3] + HR * (HH[2] / 2) + 0.5;

// ---- ridge ventilators ---------------------------------------------------------------------
module vent(x) {
    paint("walls") intersection() {
        translate([x - 2, W / 2 - 2, RIDGE - 1.5]) cube([4, 4, 4.5]);
        translate([x - 3, 0, 0]) rotate([90, 0, 90]) linear_extrude(6)
            polygon([[W / 2 - 4, RIDGE - 4 * R - 0.2], [W / 2, RIDGE - 0.2], [W / 2 + 4, RIDGE - 4 * R - 0.2], [W / 2 + 4, 60], [W / 2 - 4, 60]]);
    }
    paint("trim") for (k = [0 : 2]) for (s = [-1, 1]) translate([x - 2.05, W / 2 + s * 2 - (s > 0 ? 0 : 0.2), RIDGE + 0.2 + k * 0.8]) cube([4.1, 0.2, 0.2]);
    paint("roof") translate([x, W / 2, RIDGE + 3]) hull() {
        translate([-2.6, -2.6, 0]) cube([5.2, 5.2, 0.2]);
        translate([-0.3, -0.3, 1.2]) cube([0.6, 0.6, 0.1]);
    }
}

// ---- front shed (ice scoring / tool room) on the west end ----------------------------------
module shed() {
    x0 = SHED[0]; l = SHED[1]; y0 = SHED[2]; w = SHED[3]; h = SHED[4];
    sr = 0.5;  sridge = h + 0.25 / cos(atan(sr)) + sr * w / 2;
    paint("walls") difference() {
        union() {
            translate([x0, y0, 0]) boards(l, h);                                 // back of box
            translate([x0, y0, 0]) cube([l, w, h]);
            translate([x0, y0, 0]) rotate([90, 0, 90]) linear_extrude(l)
                polygon([[0, h], [w, h], [w / 2, h + sr * w / 2]]);
        }
        translate([x0 + l / 2 - 3, y0 + w - 1, 0.6]) cube([6, 3, 8]);
    }
    translate([x0 + l / 2, y0 + w, 0]) door(6, 8, 0.6);
    paint("doors") translate([x0 - 0.1, y0 + w / 2 - 1.5, 4]) cube([0.2, 3, 4]);
    paint("trim") translate([x0 - 0.15, y0 + w / 2 - 1.8, 3.7]) difference() { cube([0.2, 3.6, 4.6]); translate([-1, 0.3, 0.3]) cube([3, 3, 4]); }
    for (s = [0, 1]) translate([x0 - 1, y0 + w / 2, sridge]) mirror([0, s ? 0 : 1, 0])
        rotate([-atan(sr), 0, 0]) translate([0, 0, -0.25]) {
            paint("roof") cube([l + 1, (w / 2 + 1) / cos(atan(sr)), 0.25]);
            paint("trim") translate([0, (w / 2 + 1) / cos(atan(sr)) - 0.2, -0.45]) cube([l + 1, 0.2, 0.45]);
        }
}

// ---- icing platform -------------------------------------------------------------------------
BX = [for (x = [PX0 : BENT : PX0 + PLEN]) x];
module bent2d() {                             // bent in the (y, z) plane, y measured from the house wall
    // two posts, cap, sill, X brace
    for (y = [0.6, DW - 0.6]) translate([y - 0.4, 0]) square([0.8, DECKZ - 1.4]);
    translate([0, DECKZ - 1.4 - 0.9]) square([DW, 0.9]);               // cap
    translate([0, 0]) square([DW, 0.6]);                                // mud sill
    for (m = [0, 1]) translate([DW / 2, 0]) mirror([m, 0]) hull() {
        translate([-DW / 2 + 0.8, 0.8]) square(0.4);
        translate([DW / 2 - 1.2, DECKZ - 2.8]) square(0.4);
    }
}
module bents() paint("timber") for (x = BX) if (x < -0.5 || x > L + 0.5 || true)
    translate([x - 0.4, W, 0]) rotate([90, 0, 90]) linear_extrude(0.8) bent2d();
module deck() {
    paint("timber") for (y = [1.5, DW / 2, DW - 1.5]) translate([PX0 - 1, W + y - 0.4, DECKZ - 1.4]) cube([PLEN + 2, 0.8, 1.1]);  // stringers
    paint("platform") difference() {
        translate([PX0 - 1, W, DECKZ - 0.3]) cube([PLEN + 2, DW, 0.3]);
        for (x = [PX0 - 0.5 : 0.55 : PX0 + PLEN + 1]) translate([x, W - 1, DECKZ - 0.05]) cube([0.05, DW + 2, 1]);
    }
}
module railing() paint("timber") {           // plank railing on the back (house) side, off the house
    for (seg = [[PX0 - 1, -0.4], [L + 0.4, PX0 + PLEN + 1]]) {
        x0 = seg[0]; x1 = seg[1];
        for (x = [x0 + 0.2 : 6 : x1 - 0.2]) translate([x, W + 0.1, DECKZ]) cube([0.4, 0.4, 3.5]);
        translate([x1 - 0.4, W + 0.1, DECKZ]) cube([0.4, 0.4, 3.5]);
        for (z = [1.6, 3.2]) translate([x0, W, DECKZ + z]) cube([x1 - x0, 0.25, 0.5]);
    }
}
// hinged icing aprons (bridges) along the track edge, folded up; and ice chutes at the doors
module aprons() paint("iron") for (x = [PX0 + 4 : 20 : PX0 + PLEN - 4])
    translate([x, W + DW - 0.25, DECKZ]) cube([4, 0.15, 3]);
module chute() paint("timber") for (x = TDOORS) translate([x - 2.5, W, DECKZ]) difference() {
    cube([5, 1.2, 1]); translate([0.3, -0.1, 0.3]) cube([4.4, 1.4, 1]);
}
module platform() { bents(); deck(); railing(); aprons(); chute(); }

// ---- interior (ESTIMATE: no inside photo or plan; laid out like a natural-ice house of the
//      period: insulated double walls packed with sawdust, insulated cross walls making four ice
//      rooms, ice cakes stacked in courses under a sawdust blanket, a deck-level runway along the
//      track wall to slide cakes out through the ice doors, a vertical elevator up into the head
//      house and a conveyor runway along the tie beams to fill the rooms from above) ----------
LIN = 0.35;                                  // inner lining (sawdust-filled double wall)
X0 = WT + LIN;  X1 = L - WT - LIN;  Y0 = WT + LIN;  Y1 = W - WT - LIN;
PART_X = [for (i = [1 : ROOMS - 1]) i * L / ROOMS];  PT = 1;     // cross walls, thickness
RW = 4;                                      // deck-level runway width (along the track wall)
FILL = [24, 17, 10, 4];                      // ice height in each room, west to east (ft)
CAKE = [32 / 12, 22 / 12, 1];                // natural ice cake: length, width, depth (ft)
FLOOR = 1;                                   // top of the plank floor
SHAFT = [HH[0] + 3, 6, W / 2 - 2.5, 5];      // elevator shaft: x0, length, y0, width
TRUSS_X = [for (x = [L / 8 : L / 8 : L - 1]) x];
module lining() paint("lining") {
    translate([WT, WT, FLOOR]) cube([L - 2 * WT, LIN, PLATE - FLOOR]);
    if (!OPEN) translate([WT, W - WT - LIN, FLOOR]) difference() {
        cube([L - 2 * WT, LIN, PLATE - FLOOR]);
        for (x = TDOORS) translate([x - 2.5 - WT, -1, DECKZ - FLOOR]) cube([5, 3, 7]);
    }
    for (x = [WT, L - WT - LIN]) translate([x, WT, FLOOR]) difference() {
        cube([LIN, W - 2 * WT, PLATE - FLOOR]);
        for (z = [6, 14, 22]) translate([-1, W / 2 - 2 - WT, z - FLOOR]) cube([3, 4, 4.5]);
        if (x < 1) translate([-1, (W / 2 - 3) - WT, 1 - FLOOR]) cube([0, 0, 0]);
    }
}
module floor_planks() paint("timber") difference() {
    translate([WT, WT, 0.6]) cube([L - 2 * WT, W - 2 * WT, FLOOR - 0.6]);
    for (y = [WT + 0.6 : 0.6 : W - WT]) translate([0, y, FLOOR - 0.05]) cube([L, 0.05, 1]);
}
module partition2d() difference() {          // cross wall in the (y, z) plane, from the floor
    translate([Y0, 0]) square([Y1 - Y0, PLATE - FLOOR]);
    translate([Y1 - RW, DECKZ - FLOOR]) square([RW + 1, 7]);           // runway doorway
}
module partitions() paint("lining") for (x = PART_X)
    translate([x - PT / 2, 0, FLOOR]) rotate([90, 0, 90]) linear_extrude(PT) partition2d();
function room(i) = [i == 0 ? X0 : PART_X[i - 1] + PT / 2, i == ROOMS - 1 ? X1 : PART_X[i] - PT / 2];
module ice_stack(i) {                        // one room's ice: 1 ft packing gap all round
    r = room(i);  xa = r[0] + 1;  xb = r[1] - 1;  ya = Y0 + 1;  yb = Y1 - RW - 1;  h = FILL[i];
    paint("ice") difference() {
        translate([xa, ya, FLOOR]) cube([xb - xa, yb - ya, h]);
        for (z = [CAKE[2] : CAKE[2] : h - 0.1]) {                        // course joints
            translate([xa - 1, ya - 1, FLOOR + z - 0.04]) difference() {
                cube([xb - xa + 2, yb - ya + 2, 0.08]);
                translate([1.12, 1.12, -1]) cube([xb - xa - 0.24, yb - ya - 0.24, 3]);
            }
        }
        for (x = [xa + CAKE[1] : CAKE[1] : xb - 0.3]) for (y = [ya - 0.1, yb - 0.02])
            translate([x - 0.04, y, FLOOR]) cube([0.08, 0.12, h + 1]);         // cake ends, long faces
        for (y = [ya + CAKE[0] : CAKE[0] : yb - 0.3]) for (x = [xa - 0.1, xb - 0.02])
            translate([x, y - 0.04, FLOOR]) cube([0.12, 0.08, h + 1]);
        if (i == ROOMS - 1) translate([SHAFT[0] - 1, SHAFT[2] - 1, 0]) cube([SHAFT[1] + 2, SHAFT[3] + 2, 50]);
    }
    if (i < 2) paint("sawdust") difference() {   // sawdust blanket (rooms 3 and 4 are being worked, ice bare)
        translate([xa - 0.9, ya - 0.9, FLOOR + h]) cube([xb - xa + 1.8, yb - ya + 1.8, 0.8]);
        if (i == ROOMS - 1) translate([SHAFT[0] - 1, SHAFT[2] - 1, 0]) cube([SHAFT[1] + 2, SHAFT[3] + 2, 50]);
    }
}
module runway() {                            // deck-level runway along the inside of the track wall
    paint("timber") difference() {
        translate([X0, Y1 - RW, DECKZ - 0.4]) cube([X1 - X0, RW, 0.4]);
        for (x = [X0 + 0.55 : 0.55 : X1]) translate([x, Y1 - RW - 1, DECKZ - 0.05]) cube([0.05, RW + 2, 1]);
    }
    paint("timber") for (x = [X0 + 2 : 8 : X1 - 1]) {
        translate([x, Y1 - RW + 0.3, FLOOR]) cube([0.6, 0.6, DECKZ - 0.4 - FLOOR]);           // posts
        translate([x - 0.1, Y1 - RW - 0.05, DECKZ + 3]) cube([0.4, 0.4, 0.01 + 0]);
    }
    paint("timber") for (x = [X0 + 2 : 8 : X1 - 1]) translate([x, Y1 - RW, DECKZ]) cube([0.35, 0.35, 3.4]);
    paint("timber") translate([X0, Y1 - RW, DECKZ + 3.1]) cube([X1 - X0, 0.3, 0.35]);       // hand rail
}
module elevator() {                          // boxed vertical elevator from the floor into the head house
    zt = RIDGE - R * HH[2] / 2 + HH[3] - 1;
    paint("lining") difference() {
        translate([SHAFT[0], SHAFT[2], FLOOR]) cube([SHAFT[1], SHAFT[3], zt - FLOOR]);
        translate([SHAFT[0] + 0.3, SHAFT[2] + 0.3, FLOOR + 3]) cube([SHAFT[1] - 0.6, SHAFT[3] - 0.6, zt]);
        translate([SHAFT[0] + 1, SHAFT[2] - 1, FLOOR + 0.2]) cube([SHAFT[1] - 2, 2, 3]);   // loading mouth
    }
    paint("iron") for (k = [0 : 1]) translate([SHAFT[0] + 1.2 + k * (SHAFT[1] - 2.4 - 0.25), SHAFT[2] + 1.5, FLOOR + 3])
        cube([0.25, 0.25, zt - FLOOR - 3]);                                                 // chain guides
}
module conveyor() {                          // filling runway on the tie beams, under the ridge
    zc = PLATE + 0.2;
    paint("timber") translate([X0 + 1, W / 2 - 1.75, zc]) cube([SHAFT[0] - X0 - 1, 3.5, 0.3]);
    paint("iron") difference() {
        translate([X0 + 1, W / 2 - 0.9, zc + 0.3]) cube([SHAFT[0] - X0 - 1, 1.8, 0.9]);
        translate([X0, W / 2 - 0.7, zc + 0.5]) cube([SHAFT[0], 1.4, 1]);
    }
    paint("timber") for (x = PART_X) translate([x - 1.5, W / 2 - 0.4, zc + 0.3]) rotate([0, 0, 0])
        translate([0, -0.5, -2]) cube([0.01, 0.01, 0.01]);
}
module truss2d() {                           // tie beam, king post and struts in the (y, z) plane
    hull() { translate([WT, PLATE - 0.9]) square([0.01, 0.9]); translate([W - WT, PLATE - 0.9]) square([0.01, 0.9]); }
    translate([W / 2 - 0.35, PLATE - 0.9]) square([0.7, R * (W / 2) - 0.5 + 0.9]);
    for (m = [0, 1]) translate([W / 2, 0]) mirror([m, 0]) hull() {
        translate([-0.3, PLATE + 0.2]) square(0.5);
        translate([-W / 2 + 6, PLATE + R * 6 - 0.6]) square(0.5);
    }
    for (m = [0, 1]) translate([W / 2, 0]) mirror([m, 0]) hull() {    // rafters under the roof boards
        translate([-W / 2 + WT, PLATE - 0.2]) square(0.6);
        translate([-0.3, PLATE + R * (W / 2) - 0.7]) square(0.6);
    }
}
module trusses() paint("timber") for (x = TRUSS_X)
    translate([x - 0.35, 0, 0]) rotate([90, 0, 90]) linear_extrude(0.7) truss2d();
module interior() {
    lining(); floor_planks(); partitions(); for (i = [0 : ROOMS - 1]) ice_stack(i);
    runway(); elevator(); conveyor(); trusses();
}

// ---- body ------------------------------------------------------------------------------------
module foundation() paint("foundation") translate([-0.3, -0.3, -0.2]) cube([L + 0.6, W + 0.6, 1]);
module body() { foundation(); wall_long(0); wall_long(1); wall_end(0); wall_end(1); }
module assembled() {
    foundation(); wall_long(0); if (!OPEN) wall_long(1); wall_end(0); wall_end(1);
    if (ROOF) { main_roof(); headhouse(); for (x = VENTS) vent(x); }
    shed(); platform();
    if (INTERIOR) interior();
}

// ---- kit -------------------------------------------------------------------------------------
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
EH = RIDGE;
module kit() {
    if (PART == "wall_track") tiles(L + 0.4, PLATE)          // outside face up
        FT() translate([0.2, PLATE, WT]) rotate([90, 0, 0]) translate([0, -W, 0]) intersection() {
            wall_long(1);  translate([-0.2, W - WT - 0.01, 0]) cube([L + 0.4, 3, PLATE]);
        }
    if (PART == "wall_back") tiles(L + 0.4, PLATE)
        FT() translate([0.2, 0, WT]) rotate([-90, 0, 0]) intersection() {
            wall_long(0);  translate([-0.2, -1, 0]) cube([L + 0.4, 1 + WT, PLATE]);
        }
    if (PART == "end_west") tiles(EH, W + 0.4)
        FT() translate([0, 0.2, WT]) rotate([0, 90, 0]) intersection() {
            wall_end(0);  translate([-0.4, -0.2, 0]) cube([0.4 + WT, W + 0.4, EH + 1]);
        }
    if (PART == "end_east") tiles(EH, W + 0.4)
        FT() translate([EH, 0.2, -(L - WT)]) rotate([0, -90, 0]) intersection() {
            wall_end(1);  translate([L - WT, -0.2, 0]) cube([0.4 + WT, W + 0.4, EH + 1]);
        }
    if (PART == "floor") tiles(L - 2 * WT, W - 2 * WT) FT() paint("foundation") cube([L - 2 * WT - 0.02, W - 2 * WT - 0.02, 0.5]);
    if (PART == "roof") tiles(MLR, MS) FT() translate([0, MS, T]) rotate([180, 0, 0]) roof_panel(MLR, MS);
    if (PART == "headhouse") FT() translate([-HH[0] + 1, -W / 2 + HH[2] / 2 + 1, -(RIDGE - R * HH[2] / 2 - 0.4) - 0.485]) headhouse();
    if (PART == "vents") FT() for (i = [0 : len(VENTS) - 1]) translate([i * 7 + 3 - VENTS[i], -W / 2 + 3, -RIDGE + 1.5 - 0.64]) vent(VENTS[i]);
    if (PART == "shed") tiles(SHED[1] + 1, SHED[3] + 2) FT() translate([-SHED[0] + 1, -SHED[2] + 1, 0]) shed();
    if (PART == "deck") tiles(PLEN + 2, DW) FT() translate([-PX0 + 1, -W, 0])
        translate([0, 0, -(DECKZ - 1.4)]) deck();
    if (PART == "bents") FT() for (i = [0 : len(BX) - 1]) translate([(i % 6) * (DW + 1), floor(i / 6) * (DECKZ + 1), 0])
        paint("timber") linear_extrude(0.8) bent2d();
    if (PART == "railing") tiles(PLEN + 2, 4) FT() translate([-PX0 + 1, 0, 0])
        for (seg = [[PX0 - 1, -0.4], [L + 0.4, PX0 + PLEN + 1]]) paint("timber") {
            x0 = seg[0]; x1 = seg[1];
            for (x = concat([for (x = [x0 + 0.2 : 6 : x1 - 0.2]) x], [x1 - 0.4])) translate([x, 0, 0]) cube([0.4, 3.5, 0.4]);
            for (z = [1.6, 3.2]) translate([x0, z, 0]) cube([x1 - x0, 0.5, 0.25]);
        }
    if (PART == "partitions") FT() for (i = [0 : len(PART_X) - 1]) translate([i * (W + 1), 0, 0])
        paint("lining") linear_extrude(PT) partition2d();
    if (PART == "ice") FT() for (i = [0 : ROOMS - 1]) {
        r = room(i);  translate([i * 30 - r[0], -Y0 + 1, -FLOOR]) ice_stack(i);
    }
    if (PART == "runway") tiles(X1 - X0, RW) FT() translate([-X0, -(Y1 - RW), -(DECKZ - 0.4)]) paint("timber") difference() {
        translate([X0, Y1 - RW, DECKZ - 0.4]) cube([X1 - X0, RW, 0.4]);
        for (x = [X0 + 0.55 : 0.55 : X1]) translate([x, Y1 - RW - 1, DECKZ - 0.05]) cube([0.05, RW + 2, 1]);
    }
    if (PART == "trusses") FT() paint("timber") for (i = [0 : len(TRUSS_X) - 1])
        translate([0, i * 8 - PLATE + 1, 0]) linear_extrude(0.7) truss2d();
    if (PART == "elevator") FT() translate([-SHAFT[0], -SHAFT[2], -FLOOR]) elevator();
    if (PART == "chute") FT() paint("iron") for (i = [0 : 8]) translate([i * 5, 0, 0]) cube([4, 3, 0.15]);
}

if (PART == "all") FT() assembled(); else kit();
echo(str("Othello icehouse at 1:", SCALE, ": house ", round(ft(L)), " x ", round(ft(W)), " mm, ",
         round(ft(PLATE)), " mm to the eaves, platform ", round(ft(PLEN)), " mm long, deck ", round(ft(DECKZ)), " mm high"));
