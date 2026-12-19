// =====================================================================
//  MILWAUKEE ROAD - LIND, WASH. DEPOT (Coast Division, Othello - Spokane line)
//  Two-storey wood depot with the agent's living rooms upstairs, a one-storey
//  freight wing on its east end, and a squared operator's bay on the track side.
//  Chicago, Milwaukee & Puget Sound; passenger trains first served Lind on
//  15 June 1909 (HistoryLink 22824). The depot stood on the north side of the
//  Milwaukee line, south of the town, east of the Lind viaduct (bridge EE194a).
//  It looks gone in a 2 May 1976 photo (site "among the shade trees").
//  Rib Side Works, 9 Dec 2026.
//
//  NO DRAWING FOUND: MPL MilwRoad has only the Lind viaduct items (6675, 6877,
//  6887, 6889) - searched 9 Dec 2026. The model is photo-scaled from three photos
//  on milwelectric.org (Cascade Rail Foundation virtual tour, day 10, Lind):
//   - Wade Stevenson, track side and east end (NPRHA archives / MRHA 357.1.30-880)
//   - Wade Stevenson, colour, 4-8-4 No. 263 passing (Allen Miller collection)
//   - Ron V. Nixon 1951, train No. 18, east end and town side (CRF Ainsworth collection)
//  KNOWN (from the photos)
//   - Two-storey block at the WEST end, gable roof with the ridge along the track, stick
//     truss (collar, king post, struts) in each gable, knee brackets at the eave corners.
//     It is deeper than the freight wing: the two are flush on the track side and the
//     two-storey block stands out further on the town side (Nixon 1951).
//   - One-storey freight wing on the EAST end, lower gable roof along the track, stick
//     truss in its east gable, LIND board on the end, a gable window.
//   - Squared one-storey operator's bay with its own low roof on the two-storey track side,
//     about mid-length; blue Western Union sign by the bay (colour photo).
//   - Two brick chimneys on the two-storey ridge, one mid-length, one near the east end.
//   - Vertical-board wainscot to the window sills, lap siding above, on both storeys.
//   - Freight wing track side (from the two-storey): door, window, sign board, sliding
//     freight door with a transom window over it.
//   - Colours (1950s colour photo): pale gray-green siding, darker blue-gray wainscot,
//     dark gray trim, brown shingle roof.
//  ESTIMATE (photo-scaled, to check) - every size below:
//   - two-storey block 36 x 30 ft, freight wing 48 x 24 ft (track sides flush), floor 1'-9"
//     above grade, 1st storey 12 ft floor to floor, wall plate 21'-6" over the floor, pitch
//     9/12; freight wing plate 10 ft over the floor, pitch 6/12; bay 10 x 3 ft.
//   - every window and door centre (+- 2 ft), the town side and west end (not seen in any
//     photo), the town-side porch in the corner by the freight wing (posts seen in 1951),
//     chimney places, platforms, ERA 1 colours.
//   - INTERIOR LAYOUT IS AN ESTIMATE (no plan found): freight room 36 ft and express/baggage
//     room 12 ft in the wing; stair hall 8 ft, agent's office 15 ft with the bay, waiting room
//     13 ft in the two-storey block; upstairs hall, kitchen, dining room, sitting room, bedroom.
//
//  x along the track, x = 0 at the FREIGHT (east) end, y = 0 town side of the two-storey
//  block, track side +y, feet. SCALE: 29 = G, 48 = O, 87 = HO.
//  ERA 1 = 1909-1930s (Milwaukee standard light gray / dark gray, ESTIMATE),
//  ERA 2 = 1950s (gray-green / blue-gray from the colour photo).
//  PART: "all" (assembled, coloured) or a kit part laid flat for printing:
//    "wall2_track", "wall2_town", "end2_west", "end2_east"   (two-storey block)
//    "wallf_track", "wallf_town", "endf_east"                (freight wing)
//    "bay", "bay_roof", "roof2" (print 2), "rooff" (print 2), "chimneys", "porch",
//    "floor" (ground floor plate, no interior), "interior" (ground floor with partitions and
//    furniture, use instead of "floor"), "upper_floor" (2nd floor tray with rooms, lifts out),
//    "platform".
//  INTERIOR: 1 = draw the interior in "all", 0 = none.
//  CUT: 0 = whole depot, 1 = roofs and chimneys off (looks into the upstairs rooms),
//       2 = everything cut 7.5 ft above the ground floor (ground floor rooms),
//       3 = roofs off and the two-storey block cut 7 ft above the 2nd floor.
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
// =====================================================================
SCALE    = 87;
PART     = "all";
SECTION  = 0;
BED      = 240;      // usable print bed, mm
ERA      = 2;
INTERIOR = 1;
CUT      = 0;
PAINT    = "";       // "" = all colours; a paint name = only that paint (renders)

COL_BODY  = ERA == 2 ? "#B7BDAE" : "#BDBDB6";   // lap siding
COL_WAIN  = ERA == 2 ? "#66737A" : "#55585A";   // board wainscot
COL_TRIM  = ERA == 2 ? "#454B4E" : "#55585A";
COL_SASH  = COL_TRIM;
COL_DOOR  = ERA == 2 ? "#5A666C" : "#55585A";
COL_ROOF  = ERA == 2 ? "#6E4E3C" : "#4E4A46";
PAINTS = [["walls", COL_BODY], ["wainscot", COL_WAIN], ["trim", COL_TRIM], ["roof", COL_ROOF],
          ["glass", "#BFD6E0"], ["doors", COL_DOOR], ["foundation", "#A8A398"], ["platform", "#8A7E6E"],
          ["chimney", "#8E4A36"], ["sash", COL_SASH], ["sign", "#ECE8DC"], ["letters", "#1E1E1E"],
          ["wu", "#2D5A9E"], ["lining", "#D8CCA6"], ["floor", "#9C7A52"], ["furniture", "#6B4A2E"],
          ["iron", "#2B2B2B"], ["fabric", "#7A5A48"], ["linen", "#E4E0D4"]];
GLASS_ALPHA = 0.15;  // Tom 18 Dec 2026: clear, see-through glass
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0], n == "glass" ? GLASS_ALPHA : 1) children(); }
function ft(v) = v * 304.8 / SCALE;
module FT() scale(304.8 / SCALE) children();

// ---- main sizes (feet, ALL ESTIMATES - see the header) ------------------------------------
X2 = 48;  L2 = 36;  W2 = 30;              // two-storey block: x 48..84, y 0..30
LF = 48;  YF = 6;   WF = 24;              // freight wing: x 0..48, y 6..30
LT = X2 + L2;                             // overall length
TW = 0.5;                                 // wall thickness
FLOOR = 1.75;                             // floor above grade
WAINT = FLOOR + 3.25;                     // top of the board wainscot = window sills
BELT  = FLOOR + 12;                       // 2nd floor level (belt course)
PLATE2 = FLOOR + 21.5;                    // two-storey wall plate
PLATEF = FLOOR + 10;                      // freight wing wall plate
R2 = 9 / 12;  A2 = atan(R2);              // pitches
RF = 6 / 12;  AF = atan(RF);
T = 0.5;                                  // roof thickness
OV2 = 2.5; RK2 = 2.0;                     // eave and rake overhang, two-storey
OVF = 2.0; RKF = 1.5;                     // freight wing
RIDGE2 = PLATE2 + T / cos(A2) + R2 * W2 / 2;
RIDGEF = PLATEF + T / cos(AF) + RF * WF / 2;
BAYU = [14, 24];  BAYD = 3;               // bay along the two-storey track wall (u = 84 - x), so x 60..70
CHIMS = [[54, W2 / 2], [69, W2 / 2]];     // chimneys on the ridge
GROOVE = max(0.05, 0.2 * SCALE / 304.8);  // siding groove depth, ft (at least 0.2 mm)
MUN = max(0.1, 0.3 * SCALE / 304.8);      // window muntin (at least 0.3 mm)

// ---- wall frames: u along the wall, v up, outside face at w = 0, inside +w -------------------
// side 0 town (y = y0, u = x - x0), 1 track (y = y0 + w, u = x0 + l - x),
// side 2 east end (x = x0, u = y0 + w - y), side 3 west end (x = x0 + l, u = y - y0)
module frame(x0, y0, l, w, side) {
    if (side == 0) translate([x0, y0, 0]) rotate([90, 0, 0]) mirror([0, 0, 1]) children();
    if (side == 1) translate([x0 + l, y0 + w, 0]) rotate([90, 0, 180]) mirror([0, 0, 1]) children();
    if (side == 2) translate([x0, y0 + w, 0]) rotate([90, 0, -90]) mirror([0, 0, 1]) children();
    if (side == 3) translate([x0 + l, y0, 0]) rotate([90, 0, 90]) mirror([0, 0, 1]) children();
}
// wall records: [name, x0, y0, l, w, side, len, plate, pitch (0 = no gable), braces, belt]
WALLS = [
    ["wall2_track", X2, 0, L2, W2, 1, L2, PLATE2, 0, [1, 8, 30, L2 - 1], 1],
    ["wall2_town",  X2, 0, L2, W2, 0, L2, PLATE2, 0, [1, 12, 24, L2 - 1], 1],
    ["end2_west",   X2, 0, L2, W2, 3, W2, PLATE2, R2, [1, W2 - 1], 1],
    ["end2_east",   X2, 0, L2, W2, 2, W2, PLATE2, R2, [1, W2 - 1], 1],
    ["wallf_track", 0, YF, LF, WF, 1, LF, PLATEF, 0, [10, 24, 38], 0],
    ["wallf_town",  0, YF, LF, WF, 0, LF, PLATEF, 0, [10, 24, 38], 0],
    ["endf_east",   0, YF, LF, WF, 2, WF, PLATEF, RF, [1, WF - 1], 0]];
function wrec(n) = [for (w = WALLS) if (w[0] == n) w][0];

// ---- openings per wall: [u, type, w, h, sill]
// type 0 window 2/2, 1 passenger door with transom, 2 sliding freight door, 3 freight door with
// transom window over it, 4 small gable window, 5 sign board (WESTERN UNION), 6 name board LIND,
// 7 Western Union blue sign
S1 = WAINT;  H1 = 5.6;  S2 = BELT + 2.4;  H2 = 4.6;
OPEN = [
  ["wall2_track", [[6, 0, 2.8, H1, S1], [29, 0, 2.8, H1, S1],
                   [6, 0, 2.6, H2, S2], [14, 0, 2.6, H2, S2], [22, 0, 2.6, H2, S2], [30, 0, 2.6, H2, S2],
                   [26.2, 7, 1.6, 1.0, S1 + 2.6]]],
  ["wall2_town",  [[10, 0, 2.8, H1, S1], [20, 0, 2.8, H1, S1], [31, 0, 2.8, H1, S1],
                   [6, 0, 2.6, H2, S2], [14, 0, 2.6, H2, S2], [22, 0, 2.6, H2, S2], [30, 0, 2.6, H2, S2]]],
  ["end2_west",   [[15, 1, 3.2, 7.25, FLOOR], [7, 0, 2.8, H1, S1], [23, 0, 2.8, H1, S1],
                   [9, 0, 2.6, H2, S2], [21, 0, 2.6, H2, S2], [15, 4, 2.0, 2.6, PLATE2 + 1.6],
                   [15, 6, 7.0, 1.3, PLATE2 - 2.0]]],
  ["end2_east",   [[27, 1, 3.0, 7.25, FLOOR], [6, 0, 2.6, H2, PLATEF + RF * 6 + 0.6], [26, 0, 2.6, H2, S2],
                   [15, 4, 2.0, 2.6, PLATE2 + 1.6]]],
  ["wallf_track", [[2.5, 1, 3.0, 7.25, FLOOR], [7.5, 0, 2.8, H1, S1], [14, 5, 7.0, 1.2, S1 + 2.2],
                   [28, 3, 6.0, 7.0, FLOOR]]],
  ["wallf_town",  [[20, 2, 6.0, 7.0, FLOOR], [8, 0, 2.8, H1, S1], [36, 0, 2.8, H1, S1]]],
  ["endf_east",   [[12, 4, 2.0, 2.4, PLATEF + 1.2], [12, 6, 5.0, 1.2, PLATEF - 1.8]]]];
function opens(n) = [for (o = OPEN) if (o[0] == n) o[1]][0];

// ---- windows, doors and boards, drawn in x (along the wall) / y (up) / z (outward), feet ------
module win2(w, h, sill) translate([-w / 2, sill, 0]) {
    paint("glass") cube([w, h, 0.06]);
    paint("sash") {
        translate([-0.4, -0.4, 0]) cube([w + 0.8, 0.4, 0.4]);                 // sill
        translate([-0.45, h, 0]) cube([w + 0.9, 0.6, 0.3]);                   // head
        for (x = [-0.35, w]) translate([x, 0, 0]) cube([0.35, h, 0.25]);      // casing
        translate([0, h / 2 - 0.09, 0]) cube([w, 0.18, 0.2]);                 // meeting rail
        translate([w / 2 - MUN / 2, 0, 0]) cube([MUN, h, 0.12]);              // 2 over 2
    }
}
module pdoor(w, h) translate([-w / 2, FLOOR, 0]) {
    paint("doors") difference() {
        cube([w, h, 0.18]);
        for (p = [[0.35, 0.5, w - 0.7, h * 0.4], [0.35, h * 0.55, w - 0.7, h * 0.38]])
            translate([p[0], p[1], 0.18 - GROOVE]) cube([p[2], p[3], 1]);
    }
    paint("glass") translate([0, h + 0.25, 0]) cube([w, 1.1, 0.06]);          // transom
    paint("trim") {
        for (x = [-0.4, w]) translate([x, 0, 0]) cube([0.4, h + 1.6, 0.25]);
        translate([-0.45, h + 1.6, 0]) cube([w + 0.9, 0.45, 0.3]);
        translate([0, h, 0]) cube([w, 0.25, 0.25]);
    }
}
module slider(w, h, transom) translate([-w / 2, FLOOR, 0]) {
    paint("doors") difference() {
        cube([w, h, 0.22]);
        for (u = [0.5 : 0.5 : w - 0.2]) translate([u - 0.03, -1, 0.22 - GROOVE]) cube([0.06, h + 2, 1]);
    }
    paint("trim") {
        for (x = [0, w - 0.3]) translate([x, 0, 0.22]) cube([0.3, h, 0.08]);
        for (k = [0, 1]) hull() { translate([k ? w - 0.3 : 0, 0, 0.22]) cube([0.3, 0.3, 0.08]);
                                  translate([k ? 0 : w - 0.3, h - 0.3, 0.22]) cube([0.3, 0.3, 0.08]); }
        translate([-0.6, h, 0]) cube([w + 1.2, 0.35, 0.5]);                    // track rail
        translate([-0.6, h + 0.35, 0]) cube([w + 1.2, 0.3, 0.3]);
    }
    if (transom) translate([w / 2, h + 0.9 - FLOOR, 0]) win2(w - 1.2, 1.8, FLOOR);
}
module board(w, h, txt, sz, col = "sign") {
    paint(col) translate([-w / 2, 0, 0]) cube([w, h, 0.2]);
    paint(col == "wu" ? "sign" : "letters") translate([0, h / 2, 0.2])
        linear_extrude(0.1) text(txt, size = sz, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}
module opening(o) {
    u = o[0]; t = o[1];
    translate([u, 0, 0]) {
        if (t == 0 || t == 4) win2(o[2], o[3], o[4]);
        if (t == 1) pdoor(o[2], o[3]);
        if (t == 2) slider(o[2], o[3], false);
        if (t == 3) slider(o[2], o[3], true);
        if (t == 5) translate([0, o[4], 0]) board(o[2], o[3], "WESTERN UNION", 0.62);
        if (t == 6) translate([0, o[4], 0]) board(o[2], o[3], "LIND", 0.85);
        if (t == 7) translate([0, o[4], 0]) board(o[2], o[3], "WU", 0.55, "wu");
    }
}

// ---- wall slab with siding, wainscot, trim, gable stick truss and knee braces ---------------
module wall_shape(len, plate, r) {
    if (r > 0) polygon([[0, 0.5], [len, 0.5], [len, plate], [len / 2, plate + r * len / 2], [0, plate]]);
    else polygon([[0, 0.5], [len, 0.5], [len, plate], [0, plate]]);
}
module wall_slab(len, plate, r) difference() {
    linear_extrude(TW) wall_shape(len, plate, r);
    for (v = [WAINT + 0.33 : 0.33 : plate + r * len / 2]) translate([-1, v, -0.01]) cube([len + 2, 0.05, GROOVE]);   // lap
    for (u = [0.4 : 0.4 : len - 0.2]) translate([u, 0.4, -0.01]) cube([0.05, WAINT - 0.6, GROOVE]);                  // boards
}
function rake_v(len, plate, r, u) = plate + r * min(u, len - u);
module knee(u, vtop, reach, slope = 0) {
    translate([u - 0.13, vtop - 2.6, -0.3]) cube([0.26, 2.55, 0.3]);
    hull() { translate([u - 0.13, vtop - 2.2, -0.45]) cube([0.26, 0.3, 0.2]);
             translate([u - 0.13, vtop - slope * reach - 0.45, -reach + 0.15]) cube([0.26, 0.3, 0.2]); }
    hull() { translate([u - 0.13, vtop - 0.35, -0.3]) cube([0.26, 0.3, 0.3]);
             translate([u - 0.13, vtop - slope * reach - 0.35, -reach]) cube([0.26, 0.3, 0.3]); }
}
// stick truss in the gable: collar tie, king post and two struts, standing on the gable face
module stick_truss(len, plate, r) {
    apex = plate + r * len / 2;  cv = plate + r * len / 2 * 0.42;  hu = (apex - cv) / r;   // collar
    translate([len / 2 - hu, cv - 0.2, -0.3]) cube([2 * hu, 0.4, 0.3]);
    translate([len / 2 - 0.2, cv, -0.3]) cube([0.4, apex - cv - 0.3, 0.3]);
    for (s = [-1, 1]) hull() {
        translate([len / 2 - 0.15, cv + 0.1, -0.3]) cube([0.3, 0.3, 0.3]);
        translate([len / 2 + s * hu * 0.62 - 0.15, apex - r * hu * 0.62 - 0.6, -0.3]) cube([0.3, 0.3, 0.3]);
    }
}
module wall_painted(rec) {
    len = rec[6]; plate = rec[7]; r = rec[8]; braces = rec[9]; belt = rec[10];
    paint("wainscot") intersection() { wall_slab(len, plate, r); translate([-1, 0, -1]) cube([len + 2, WAINT, 3]); }
    paint("walls")    intersection() { wall_slab(len, plate, r); translate([-1, WAINT, -1]) cube([len + 2, 60, 3]); }
    paint("trim") {
        translate([-0.1, WAINT - 0.3, -0.2]) cube([len + 0.2, 0.3, 0.2]);                      // wainscot cap
        translate([-0.1, 0.5, -0.15]) cube([len + 0.2, 0.5, 0.15]);                            // water table
        for (u = [-0.16, len - 0.4]) translate([u, 0.5, -0.15]) cube([0.56, plate - 0.5, 0.15]);   // corner boards
        if (belt) translate([-0.1, BELT - 0.35, -0.2]) cube([len + 0.2, 0.7, 0.2]);            // belt course
        if (r > 0) {
            translate([-0.1, plate - 0.2, -0.3]) cube([len + 0.2, 0.6, 0.3]);                   // gable skirt
            for (s = [0, 1]) translate(s ? [len, plate] : [0, plate]) mirror([s, 0])
                rotate([0, 0, atan(r)]) translate([0, -0.45, -0.15]) cube([len / 2 / cos(atan(r)), 0.45, 0.15]);
            stick_truss(len, plate, r);
        } else translate([-0.1, plate - 0.75, -0.15]) cube([len + 0.2, 0.75, 0.15]);           // frieze
        for (b = braces) if (r > 0) knee(b, rake_v(len, plate, r, b) - 0.05, (plate == PLATE2 ? RK2 : RKF) - 0.3, 0);
                         else knee(b, plate - 0.08, (plate == PLATE2 ? OV2 : OVF) - 0.4, plate == PLATE2 ? R2 : RF);
    }
    // scalloped shingle band at the gable base of the freight wing (seen on the east end)
    if (r > 0 && plate == PLATEF) paint("walls")
        for (u = [0.6 : 0.6 : len - 0.4]) translate([u, plate + 0.55, -0.12]) cylinder(r = 0.3, h = 0.12, $fn = 12);
    for (o = opens(rec[0])) mirror([0, 0, 1]) opening(o);
}
module wall(n) let (r = wrec(n)) frame(r[1], r[2], r[3], r[4], r[5]) wall_painted(r);

// ---- operator's bay on the two-storey track wall (drawn in that wall's frame) ----------------
BAYH = FLOOR + 10.6;                       // top of the bay walls
module bay_body() {
    u0 = BAYU[0]; bw = BAYU[1] - BAYU[0];
    paint("wainscot") difference() {
        translate([u0, 0.5, -BAYD]) cube([bw, WAINT - 0.5, BAYD]);
        for (u = [u0 + 0.4 : 0.4 : u0 + bw - 0.2]) translate([u, 0.4, -BAYD - 0.01]) cube([0.05, WAINT - 0.6, GROOVE]);
    }
    paint("walls") difference() {
        translate([u0, WAINT, -BAYD]) cube([bw, BAYH - WAINT, BAYD]);
        for (v = [WAINT + 0.33 : 0.33 : BAYH]) translate([u0 - 1, v, -BAYD - 0.01]) cube([bw + 2, 0.05, GROOVE]);
    }
    paint("trim") {
        translate([u0 - 0.15, WAINT - 0.3, -BAYD - 0.2]) cube([bw + 0.3, 0.3, BAYD + 0.2]);
        translate([u0 - 0.15, 0.5, -BAYD - 0.15]) cube([bw + 0.3, 0.5, BAYD + 0.15]);
        translate([u0 - 0.15, BAYH - 0.75, -BAYD - 0.15]) cube([bw + 0.3, 0.75, BAYD + 0.15]);
        for (u = [u0 - 0.15, u0 + bw - 0.25]) translate([u, 0.5, -BAYD - 0.15]) cube([0.4, BAYH - 0.5, 0.4]);
    }
    for (k = [-3.1, 0, 3.1]) translate([u0 + bw / 2 + k, 0, -BAYD]) mirror([0, 0, 1]) win2(2.5, H1, S1);
    for (s = [0, 1]) translate([s ? u0 + bw : u0, 0, -BAYD / 2]) rotate([0, s ? 90 : -90, 0]) win2(1.3, H1, S1);
}
module bay_roof() {                         // low hipped roof over the bay
    u0 = BAYU[0] - 1.0; bw = BAYU[1] - BAYU[0] + 2.0; d = BAYD + 1.0;
    paint("roof") hull() {
        translate([u0, BAYH, -d]) cube([bw, 0.35, d]);
        translate([u0 + 1.6, BAYH + 1.3, -0.4]) cube([bw - 3.2, 0.2, 0.4]);
    }
    paint("trim") translate([u0, BAYH - 0.4, -d]) cube([bw, 0.4, d]);
}
module bay() frame(X2, 0, L2, W2, 1) { bay_body(); bay_roof(); }

// ---- roofs: flat panels with shingle courses, fascia, barge boards, rafter tails -------------
module roof_panel(Lr, S, ov, rk, rakes = [1, 1]) {
    paint("roof") difference() {
        cube([Lr, S, T]);
        for (v = [0.42 : 0.42 : S - 0.2]) translate([-1, v, T - 0.05]) cube([Lr + 2, 0.06, 0.2]);
    }
    paint("trim") {
        translate([0, S - 0.15, -0.5]) cube([Lr, 0.15, 0.5]);                                       // fascia
        for (k = [0, 1]) if (rakes[k]) translate([k ? Lr - 0.22 : 0, 0, -0.6]) cube([0.22, S, 0.6]);  // barge boards
        for (u = [rk + 0.1 : 2 : Lr - rk]) translate([u, S - ov, -0.45]) cube([0.17, ov - 0.1, 0.45]);  // rafter tails
    }
}
S2R = (W2 / 2 + OV2) / cos(A2);  LR2 = L2 + 2 * RK2;
SFR = (WF / 2 + OVF) / cos(AF);  LRF = LF + RKF;                // freight roof butts on the two-storey end
OVS2 = OV2 / cos(A2);  OVSF = OVF / cos(AF);
module roof_place(xa, yc, ztop, a, s) translate([xa, yc, ztop]) mirror([0, s ? 0 : 1, 0]) rotate([-a, 0, 0]) translate([0, 0, -T]) children();
module roof2() for (s = [0, 1]) roof_place(X2 - RK2, W2 / 2, RIDGE2, A2, s) roof_panel(LR2, S2R, OVS2, RK2);
module rooff() for (s = [0, 1]) roof_place(-RKF, YF + WF / 2, RIDGEF, AF, s) roof_panel(LRF, SFR, OVSF, RKF, [1, 0]);

// ---- chimneys: brick stacks through the ridge, base cut to both slopes -----------------------
CHTOP = RIDGE2 + 3;
module chimney1(c) paint("chimney") difference() {
    union() { translate([c[0] - 0.75, c[1] - 1.0, RIDGE2 - 5]) cube([1.5, 2.0, CHTOP - RIDGE2 + 5]);
              translate([c[0] - 0.95, c[1] - 1.2, CHTOP - 0.4]) cube([1.9, 2.4, 0.4]); }
    for (s = [-1, 1]) translate([c[0] - 2, c[1], RIDGE2 - 0.05]) rotate([s * A2, 0, 0]) translate([0, s > 0 ? -10 : 0, -10]) cube([4, 10, 10]);
}
module chimneys() for (c = CHIMS) chimney1(c);

// ---- town-side porch in the corner of the freight wing and the two-storey block (ESTIMATE) ---
PORCH = [X2 - 9, 0, 9, YF];                // x0, y0, l, w
PORCHH = FLOOR + 7.6;
module porch() {
    px = PORCH[0]; pl = PORCH[2]; pw = PORCH[3];
    paint("platform") difference() {
        translate([px, -1.5, 0]) cube([pl, pw + 1.5, FLOOR]);
        for (x = [px + 0.5 : 0.5 : px + pl]) translate([x, -2, FLOOR - 0.04]) cube([0.04, pw + 3, 1]);
    }
    paint("trim") {
        for (x = [px + 0.3, px + pl / 2]) translate([x, -1.2, FLOOR]) cube([0.5, 0.5, PORCHH - FLOOR]);
        translate([px, -1.3, PORCHH - 0.8]) cube([pl, 0.6, 0.8]);
        translate([px + 0.3, -1.2, FLOOR + 2.6]) cube([pl - 0.3, 0.3, 0.25]);    // rail
    }
    paint("roof") hull() {                  // shed roof sloping down toward the town
        translate([px - 0.8, -2.5, PORCHH]) cube([pl + 0.8, 0.1, 0.4]);
        translate([px - 0.8, pw - 0.1, PORCHH + 4 / 12 * (pw + 2.5)]) cube([pl + 0.8, 0.1, 0.4]);
    }
    paint("platform") for (k = [0, 1, 2]) translate([px + 1, -1.5 - (k + 1) * 0.9, 0]) cube([3.5, 0.9, FLOOR * (3 - k) / 4]);  // steps
}

// ---- track platform (ESTIMATE) ---------------------------------------------------------------
TPL = [-12, LT + 24, 12, 0.6];             // x0, length, width, height
module platform() paint("platform") difference() {
    translate([TPL[0], W2, 0]) cube([TPL[1], TPL[2], TPL[3]]);
    for (y = [W2 + 0.5 : 0.5 : W2 + TPL[2] - 0.2]) translate([TPL[0] - 1, y, TPL[3] - 0.04]) cube([TPL[1] + 2, 0.04, 1]);
}

// ---- the depot shell ----------------------------------------------------------------------
module body() {
    for (w = WALLS) wall(w[0]);
    bay_body_placed();
    paint("foundation") { translate([X2, 0, 0]) cube([L2, W2, 0.5]); translate([0, YF, 0]) cube([LF, WF, 0.5]); }
}
module bay_body_placed() frame(X2, 0, L2, W2, 1) bay_body();
module roofs() { roof2(); rooff(); chimneys(); frame(X2, 0, L2, W2, 1) bay_roof(); }

// ---- interior (ESTIMATE layout, see the header) ------------------------------------------------
CEIL1 = BELT - 1.0;                         // 1st storey ceiling (2nd floor joists above)
CEILF = PLATEF;                             // freight wing ceiling
CEIL2 = PLATE2 - 0.3;                       // 2nd storey ceiling
PT = 0.4;
// door [x or y, width], ticket window centre (0 = none). Partitions run across the building.
module partition_x(x, y0, y1, z0, z1, doors = [], tw = 0) {
    paint("lining") difference() {
        translate([x - PT / 2, y0, z0]) cube([PT, y1 - y0, z1 - z0]);
        for (d = doors) translate([x - 1, d[0] - d[1] / 2, z0 - 0.1]) cube([2, d[1], 7.1]);
        if (tw) translate([x - 1, tw - 1.2, z0 + 3.6]) cube([2, 2.4, 2.4]);
    }
    paint("furniture") {
        translate([x - PT / 2 - 0.1, y0, z0]) cube([PT + 0.2, y1 - y0, 0.45]);                       // baseboard
        for (d = doors) translate([x - PT / 2 - 0.1, d[0] - d[1] / 2 - 0.3, z0 + 7]) cube([PT + 0.2, d[1] + 0.6, 0.3]);
        if (tw) { translate([x - 1.2, tw - 1.5, z0 + 3.4]) cube([2.4, 3, 0.2]);
                  for (k = [-0.8 : 0.4 : 0.85]) translate([x - 0.05, tw + k - 0.04, z0 + 3.6]) cube([0.1, 0.08, 2.4]); }
    }
}
module partition_y(y, x0, x1, z0, z1, doors = []) {
    paint("lining") difference() {
        translate([x0, y - PT / 2, z0]) cube([x1 - x0, PT, z1 - z0]);
        for (d = doors) translate([d[0] - d[1] / 2, y - 1, z0 - 0.1]) cube([d[1], 2, 7.1]);
    }
    paint("furniture") translate([x0, y - PT / 2 - 0.1, z0]) cube([x1 - x0, PT + 0.2, 0.45]);
}
// lining: cream plaster on the inside of each outer wall, with glass where the windows are
module lining1(n, z0, z1) let (r = wrec(n)) frame(r[1], r[2], r[3], r[4], r[5]) {
    len = r[6];
    paint("lining") translate([TW, z0, TW]) cube([len - 2 * TW, z1 - z0, 0.06]);
    for (o = opens(n)) if (o[1] < 5 && (o[1] == 0 ? o[4] : FLOOR) >= z0 - 0.1 && (o[1] == 0 ? o[4] : FLOOR) < z1)
        translate([o[0] - o[2] / 2, o[1] == 0 || o[1] == 4 ? o[4] : FLOOR, TW + 0.08]) {
            if (o[1] == 0 || o[1] == 4) { paint("glass") cube([o[2], o[3], 0.04]);
                paint("sash") { translate([-0.3, -0.35, 0]) cube([o[2] + 0.6, 0.35, 0.3]);
                                translate([0, o[3] / 2 - 0.08, 0]) cube([o[2], 0.16, 0.1]); } }
            else paint("doors") cube([o[2], o[3], 0.1]);
        }
    if (n == "wall2_track" && z0 < BELT) paint("glass") translate([BAYU[0] + 0.6, S1, TW + 0.08]) cube([BAYU[1] - BAYU[0] - 1.2, H1, 0.04]);
}
module linings() {
    for (n = ["wallf_track", "wallf_town", "endf_east"]) lining1(n, FLOOR, CEILF);
    for (n = ["wall2_track", "wall2_town", "end2_west", "end2_east"]) { lining1(n, FLOOR, CEIL1); lining1(n, BELT, CEIL2); }
}
module wall_bench(x0, y0, len, a) paint("furniture") translate([x0, y0, 0]) rotate([0, 0, a]) {
    translate([0, 0, FLOOR + 1.4]) cube([len, 1.6, 0.15]);
    translate([0, 0, FLOOR + 1.55]) cube([len, 0.15, 1.6]);
    for (u = [0, len / 2 - 0.1, len - 0.2]) translate([u, 0, FLOOR]) cube([0.2, 1.6, 1.4]);
}
module stove(x, y, z, ceil) paint("iron") {
    translate([x, y, z]) { for (i = [-1, 1], j = [-1, 1]) translate([i * 0.6, j * 0.6, 0]) cylinder(r = 0.1, h = 0.8, $fn = 8);
        translate([0, 0, 0.8]) cylinder(r = 0.95, h = 2.6, $fn = 24); translate([0, 0, 3.4]) cylinder(r1 = 0.95, r2 = 0.4, h = 0.5, $fn = 24);
        cylinder(r = 0.22, h = ceil - z, $fn = 12); }
    translate([x - 1.6, y - 1.6, z]) cube([3.2, 3.2, 0.06]);
}
module chair(x, y, z, a = 0) paint("furniture") translate([x, y, z]) rotate([0, 0, a]) {
    cube([1.4, 1.4, 1.5]); translate([0, 1.25, 1.5]) cube([1.4, 0.15, 1.5]);
}
module table(x, y, z, l, w) paint("furniture") translate([x, y, z]) {
    translate([0, 0, 2.4]) cube([l, w, 0.15]);
    for (i = [0, 1], j = [0, 1]) translate([i * (l - 0.25), j * (w - 0.25), 0]) cube([0.25, 0.25, 2.4]);
}
module bed(x, y, z) translate([x, y, z]) {
    paint("furniture") { cube([6.6, 4.6, 1.3]); cube([0.25, 4.6, 3.6]); translate([6.35, 0, 0]) cube([0.25, 4.6, 2.6]); }
    paint("linen") translate([0.3, 0.1, 1.3]) cube([6.0, 4.4, 0.5]);
}
module ground_fit() {
    paint("floor") difference() {                                   // floor plate, plank lines, hollow under
        union() { translate([TW + 0.01, YF + TW + 0.01, 0.5]) cube([LF - TW, WF - 2 * TW - 0.02, FLOOR - 0.5]);
                  translate([X2 + TW + 0.01, TW + 0.01, 0.5]) cube([L2 - 2 * TW - 0.02, W2 - 2 * TW - 0.02, FLOOR - 0.5]); }
        for (u = [TW + 0.5 : 0.5 : LT - TW]) translate([u, -1, FLOOR - 0.03]) cube([0.04, W2 + 2, 1]);
        translate([TW + 0.6, YF + TW + 0.6, 0]) cube([LF - 1.2, WF - 2 * TW - 1.2, FLOOR - 0.4]);
        translate([X2 + TW + 0.6, TW + 0.6, 0]) cube([L2 - 2 * TW - 1.2, W2 - 2 * TW - 1.2, FLOOR - 0.4]);
    }
    // partitions: freight | express (x 36), stair hall | office (x 56), office | waiting (x 71)
    partition_x(36, YF + TW, W2 - TW, FLOOR, CEILF, [[20, 6]]);
    partition_x(56, TW, W2 - TW, FLOOR, CEIL1, [[24, 3]]);
    partition_x(71, TW, W2 - TW, FLOOR, CEIL1, [[6, 3]], 22);
    // the two-storey east wall is the wall between the express room and the stair hall: door there
    paint("doors") translate([X2 + TW + 0.02, 24 - 1.5, FLOOR]) cube([0.1, 3, 7]);
    // freight room: platform scale, crates, barrels, two-wheel truck
    paint("furniture") {
        translate([12, 14, FLOOR]) cube([6, 4.5, 0.12]);
        translate([11.4, 15.5, FLOOR]) { cube([0.4, 0.4, 4.6]); translate([-0.3, -0.3, 4.6]) cube([1, 1, 0.5]); }
        for (c = [[1, YF + 1, 2.5, 2, 2], [1, YF + 3.5, 2, 2, 1.6], [3.6, YF + 1, 2, 2.5, 2], [26, YF + 1, 3, 2.5, 2.4]])
            translate([c[0], c[1], FLOOR]) cube([c[2], c[3], c[4]]);
        for (b = [[2.2, 26.5], [4.4, 26.8], [2.4, 24.4], [30, 26.6]]) translate([b[0], b[1], FLOOR]) cylinder(r = 1, h = 2.9, $fn = 20);
    }
    // express / baggage room: shelves along the town wall, baggage cart
    paint("furniture") {
        translate([37, YF + TW + 0.1, FLOOR]) for (z = [0, 2, 4]) translate([0, 0, z]) cube([10, 1.6, 0.15]);
        for (x = [37, 41.9, 46.8]) translate([x, YF + TW + 0.1, FLOOR]) cube([0.2, 1.6, 6]);
        translate([39, 15, FLOOR + 1.3]) cube([7, 3.4, 0.25]);
        for (x = [40, 45]) translate([x, 14.8, FLOOR]) rotate([-90, 0, 0]) cylinder(r = 1.1, h = 3.8, $fn = 16);
    }
    // stair hall: stair up along the east wall, rising toward the track
    paint("furniture") for (i = [0 : 15]) translate([X2 + TW + 0.05, 3 + i * 0.75, FLOOR]) cube([3.2, 0.8, (i + 1) * (BELT - FLOOR) / 16]);
    paint("furniture") translate([X2 + 3.8, 3, FLOOR]) cube([0.25, 12, 3]);          // handrail
    // office: telegraph table across the bay, desk, chairs, safe, ticket case
    paint("furniture") {
        translate([X2 + L2 - BAYU[1] + 0.6, W2 - TW - 2.4, FLOOR + 2.5]) cube([BAYU[1] - BAYU[0] - 1.2, 2.4, 0.15]);
        for (x = [X2 + L2 - BAYU[1] + 0.7, X2 + L2 - BAYU[0] - 0.9]) translate([x, W2 - TW - 2.3, FLOOR]) cube([0.2, 2.2, 2.5]);
        translate([60, TW + 0.1, FLOOR]) { cube([4.6, 2.6, 2.5]); translate([0, 0, 2.5]) cube([4.6, 2.6, 0.12]); }
        translate([71 - PT / 2 - 2.2, 17.6, FLOOR]) cube([2.2, 2.8, 3.4]);                 // ticket case
        translate([71 - PT / 2 - 1.6, 17.8, FLOOR + 3.4]) cube([1.6, 2.4, 2.6]);
    }
    chair(61.6, 3.6, FLOOR, 180);  chair(64.3, 25.2, FLOOR, 0);
    paint("iron") translate([56 + PT / 2 + 0.1, TW + 0.2, FLOOR]) cube([2.4, 2.2, 3.6]);    // safe
    stove(CHIMS[1][0] - 0.2, 8.5, FLOOR, CEIL1);                                          // office stove
    // waiting room: wall benches, stove
    wall_bench(72.5, TW + 0.05, 9, 0);
    wall_bench(LT - TW - 0.05, 1.5, 3, 90);  wall_bench(LT - TW - 0.05, 18.5, 9, 90);
    wall_bench(82.5, W2 - TW - 0.05, 9, 180);
    stove(77.5, 15, FLOOR, CEIL1);
}
module upper_fit() {
    z = BELT;
    paint("floor") difference() {                                      // the 2nd floor tray
        translate([X2 + TW + 0.02, TW + 0.02, z - 0.6]) cube([L2 - 2 * TW - 0.04, W2 - 2 * TW - 0.04, 0.6]);
        for (u = [X2 + TW + 0.5 : 0.5 : LT - TW]) translate([u, -1, z - 0.03]) cube([0.04, W2 + 2, 1]);
        translate([X2 + TW - 0.1, 2.9, z - 1]) cube([3.5, 12.2, 2]);   // stair well
    }
    paint("furniture") translate([X2 + 3.6, 2.9, z]) cube([0.25, 12.2, 3]);                 // stair rail
    // hall x 48..56, kitchen and bedroom on the town side, dining and sitting room on the track side
    partition_x(56, TW, W2 - TW, z, CEIL2, [[8, 3], [22, 3]]);
    partition_x(70, TW, W2 - TW, z, CEIL2, [[11, 3], [19, 3]]);
    partition_y(15, 56, LT - TW, z, CEIL2, [[63, 3], [78, 3]]);
    // kitchen: range at the chimney, table, sink cupboard
    paint("iron") translate([66.5, 11.2, z]) { cube([3, 2.4, 2.8]); translate([1.2, 1.4, 2.8]) cylinder(r = 0.25, h = CEIL2 - z - 2.8, $fn = 10); }
    paint("furniture") { translate([57, TW + 0.1, z]) cube([6, 2, 3]); }
    table(59, 7, z, 4, 3);  chair(58.2, 7.8, z, 90);  chair(64.3, 7.8, z, -90);
    // dining room
    table(60, 20.5, z, 5, 3.4);  chair(61.5, 19.2, z, 0);  chair(63, 25.4, z, 180);
    paint("furniture") translate([57, W2 - TW - 1.8, z]) cube([5, 1.7, 3.2]);                // sideboard
    // bedroom (town side, west)
    bed(76, 1.0, z);
    paint("furniture") translate([71.5, TW + 0.1, z]) cube([3, 1.8, 4]);                    // dresser
    // sitting room (track side, west): sofa, chairs, stove
    paint("fabric") translate([LT - TW - 2.6, 17, z]) { cube([2.6, 7, 1.5]); translate([1.9, 0, 0]) cube([0.7, 7, 3]); }
    chair(74, 25, z, 0);  chair(74, 18.5, z, 180);
    stove(72.5, 21.5, z, CEIL2);
    // hall: a chest and a lamp table
    paint("furniture") translate([X2 + TW + 0.2, 20, z]) cube([2, 4, 2.6]);
}
module interior() if (INTERIOR) { linings(); ground_fit(); upper_fit(); }

// ---- assembled ----------------------------------------------------------------------------
module assembled() {
    if (CUT == 2) intersection() { union() { body(); interior(); } translate([-40, -40, -1]) cube([200, 120, FLOOR + 7.5 + 1]); }
    else if (CUT == 3) intersection() { union() { body(); interior(); }
        union() { translate([-40, -40, -1]) cube([X2 - 3.5 + 40, 120, 60]); translate([X2 - 3.5, -40, -1]) cube([100, 120, BELT + 7 + 1]); } }
    else { body(); interior(); }
    if (CUT == 3) rooff();
    if (CUT == 0) roofs();
    if (CUT == 1 || CUT == 3) frame(X2, 0, L2, W2, 1) bay_roof();
    if (CUT != 2) porch();
    else intersection() { porch(); translate([-40, -40, -1]) cube([200, 120, FLOOR + 7.5 + 1]); }
    platform();
}

// ---- kit: lay parts flat and cut them to the print bed -----------------------------------
module tiles(ex, ey) {                   // ex, ey in feet; children in mm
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
OUT = 3.2;                                // how far trim, braces and the truss stand off a wall
// a wall laid flat, outside face up; end walls are trimmed to fit between the long walls
module kit_wall(n) let (r = wrec(n), len = r[6], h = r[7] + r[8] * len / 2 + 0.2, endw = r[5] >= 2,
                        u0 = endw ? TW : 0, u1 = endw ? len - TW : len)
    tiles(u1 - u0 + 0.6, h) FT() translate([0.3 - u0, 0, TW]) mirror([0, 0, 1])
        intersection() { wall_painted(r); translate([u0 - (endw ? 0 : 0.3), 0, -OUT]) cube([u1 - u0 + (endw ? 0 : 0.6), h, OUT + TW]); }
module kit() {
    for (w = WALLS) if (PART == w[0]) kit_wall(w[0]);
    if (PART == "bay") FT() translate([-BAYU[0] + 0.3, 0, 0]) mirror([0, 0, 1]) bay_body();   // back on the bed, front face up
    if (PART == "bay_roof") FT() translate([-BAYU[0] + 1.3, 0, 0]) rotate([90, 0, 0]) translate([0, -BAYH + 0.4, 0]) bay_roof();
    if (PART == "roof2") tiles(LR2, S2R) FT() translate([0, S2R, T]) rotate([180, 0, 0]) roof_panel(LR2, S2R, OVS2, RK2);
    if (PART == "rooff") tiles(LRF, SFR) FT() translate([0, SFR, T]) rotate([180, 0, 0]) roof_panel(LRF, SFR, OVSF, RKF, [1, 0]);
    if (PART == "chimneys") FT() for (i = [0, 1]) translate([i * 3, 0, CHTOP]) rotate([180, 0, 0]) translate([-CHIMS[i][0], -CHIMS[i][1], 0]) chimney1(CHIMS[i]);
    if (PART == "porch") FT() translate([-PORCH[0] + 1, 5.5, 0]) porch();
    if (PART == "floor") tiles(LT, W2) FT() paint("foundation") {
        translate([TW, YF + TW, 0]) cube([LF, WF - 2 * TW, 0.4]); translate([X2 + TW, TW, 0]) cube([L2 - 2 * TW, W2 - 2 * TW, 0.4]); }
    if (PART == "interior") tiles(LT, W2) FT() translate([0, 0, -0.5]) intersection() {
        union() { ground_fit(); linings_none(); } translate([-1, -1, 0]) cube([LT + 2, W2 + 2, BELT - 1.1]); }
    if (PART == "upper_floor") tiles(L2, W2) FT() translate([-X2, 0, -BELT + 0.6]) upper_fit();
    if (PART == "platform") tiles(TPL[1], TPL[2]) FT() translate([-TPL[0], -W2, 0]) platform();
}
module linings_none() {}

if (PART == "all") FT() assembled(); else kit();
echo(str("Lind depot at 1:", SCALE, ": ", round(ft(LT)), " x ", round(ft(W2)), " mm footprint, ridge ",
         round(ft(RIDGE2)), " mm, freight ridge ", round(ft(RIDGEF)), " mm"));
