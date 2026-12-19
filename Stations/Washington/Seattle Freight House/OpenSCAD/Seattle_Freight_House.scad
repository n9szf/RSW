// =====================================================================
//  MILWAUKEE ROAD (C.M.& P.S. Ry.) - SEATTLE FREIGHT HOUSE (1909-1910)
//  Utah Ave S / 1st Ave S at S Massachusetts St, Seattle. Rib Side Works, 9 Dec 2026.
//  FIRST SHAPE MODEL, stand-alone (no includes), for G / O / HO kits.
//
//  KNOWN (Milwaukee Public Library drawing set MPL 7699, A. Munster consulting engineer,
//  sheets WC-123/124 Mar-May 1909, WC-131 Feb 1909, WC-132 general plan 1910; sign MPL 8450)
//   - Total length 660 ft: BRICK head building 120 x 80 ft + FRAME freight shed 540 ft.
//   - Brick building: 2-storey office 61'-1" x 80' at the street (Massachusetts St) end,
//     flat roof, brick cornice and brick-on-edge coping, belt course at the 2nd floor line,
//     first floor 3'-6" above grade, cellar; then a 1-storey brick freight room to the
//     "division fire wall".
//   - Frame shed: 80 ft wide (46'-3" team side + 33'-9" track side of the centre posts),
//     timber roof trusses, low gable with galvanized-iron ridge skylights, prepared roofing.
//   - Team side (driveway on Utah St): 32 doors 8 x 9 ft with one 4 x 8 window over each door.
//     Track side: 20-ft panels, 2 doors 8 x 9 ft and 4 windows 4 x 4 ft over each panel
//     (64 doors in all).
//   - Roof sign 185 ft long "CHICAGO, MILWAUKEE & PUGET SOUND RAILWAY" over the shed;
//     "FREIGHT STATION" sign with two herald panels across the office front (MPL 8450,
//     white letters and border).
//   - Gone: the block is small buildings and parking on Google Earth (July 2024).
//  ESTIMATE (flagged; no photo found yet)
//   - shed eave 18 ft and ridge 26 ft above the driveway, brick room parapet 19.5 ft,
//     office roof 29 ft / parapet 31.5 ft, roof overhangs 4 ft team side and 8 ft track side,
//     track platform 8 ft wide, window sizes and places on the office, chimney place,
//     roof-sign posts and height, every colour.
//   - The model is COMPRESSED: BAYS sets how many 20-ft shed bays are built (prototype 27).
//
//  x along the building, x = 0 office front (Massachusetts St end); y = 0 team side,
//  y = 80 track side; z = 0 driveway grade. All dimensions in feet.
//  SCALE: 29 = G (1:29), 48 = O, 87 = HO.
//  PART: "all" (assembled, coloured) or a kit part laid flat for printing:
//    "office_front", "office_team", "office_track", "office_rear", "office_roof",
//    "room_team", "room_track", "firewall", "shed_team", "shed_track", "shed_end",
//    "room_roof", "shed_roof" (print 2: team + track slope via SLOPE), "floor", "platform",
//    "skylights", "roof_sign", "sign_posts", "front_sign", "chimney",
//    INTERIOR: "office1_insert", "office2_insert", "stairs", "room_posts", "girders",
//    "shed_posts" (print BAYS - 1), "shed_purlins", "freight"
//  ROOFS = false / UPPER = false leave the roofs / the office upper storey off (to look in).
//  SECTION: 0 = every piece of the part side by side; n = only piece n (pieces fit BED mm).
// =====================================================================
SCALE   = 87;
PART    = "all";
SECTION = 0;
BED     = 240;     // usable print bed, mm
BAYS    = 6;       // 20-ft frame-shed bays to build (prototype 27 = 540 ft)
SLOPE   = 0;       // shed_roof / room_roof kit part: 0 team slope, 1 track slope
SIGNS   = true;
ROOFS   = true;    // false = roofs off, to look in (assembled model and renders)
UPPER   = true;    // false = also leave off the office second floor and its walls above it
INTERIOR = true;   // office partitions, stairs, vault, posts, shed framing, freight

// ---- colours (ESTIMATE) - PAINT = "" draws all; PAINT = "<name>" only that paint (Blender export)
PAINT = "";
PAINTS = [["brick", "#8A3B2C"], ["trim", "#B8B0A0"], ["wood", "#B39A6A"], ["roof", "#3D3C3A"],
          ["glass", "#BFD6E0"], ["doors", "#5B3B25"], ["platform", "#7F786C"], ["floor", "#8C7356"],
          ["plaster", "#E4DCC8"], ["woodwork", "#6E4A2C"], ["posts", "#A08156"], ["steel", "#3A3B3C"],
          ["vault", "#7C7A74"], ["freight", "#B08F5E"],
          ["sign", "#1D1D1D"], ["letters", "#F0EDE4"], ["skylight", "#9BA3A6"]];
GLASS_ALPHA = 0.15;  // Tom 18 Dec 2026: clear, see-through glass
module paint(n) { if (PAINT == "" || PAINT == n) color([for (q = PAINTS) if (q[0] == n) q[1]][0], n == "glass" ? GLASS_ALPHA : 1) children(); }
GLASS = PART == "all";      // glazing only in the assembled model

// ---- main sizes ----------------------------------------------------------------------
W   = 80;               // building width
OL  = 61;               // office length (2 storey)
RL  = 59;               // brick freight room length (to the division fire wall)
XF  = OL + RL;          // fire wall line, x = 120
BW  = 20;               // shed bay
XE  = XF + BAYS * BW;   // far end of the shed
YR  = 46.25;            // ridge line (centre posts), from the team side
FL  = 3.5;              // floor above the driveway
EAVE = 20.5;  RIDGE = 26.5; // shed / room roof, scaled from the WC-131 south end elevation (about 17 ft floor to plate)
PARA = 22;              // brick room side-wall parapet (ESTIMATE)
OROOF = 29;  OPARA = 31.5;  F2 = FL + 13.5;   // office roof, parapet, 2nd floor line
OV_T = 4;  OV_K = 8;    // roof overhang team side / track side
T   = 0.7;              // wall thickness (thickened for printing)
RT  = 0.5;              // roof thickness
PW  = 8;                // track platform width

function ft(v) = v * 304.8 / SCALE;
module FT() scale(304.8 / SCALE) children();
function roofz(y) = y <= YR ? EAVE + (RIDGE - EAVE) * y / YR : EAVE + (RIDGE - EAVE) * (W - y) / (W - YR);

// ---- openings: [x, sill, w, h, kind]; kind 0 window (through), 1 door (recessed) -----
function shed_team(n, x0) = [for (i = [0 : n - 1]) each [
    [x0 + i * BW + BW / 2, FL, 8, 9, 1], [x0 + i * BW + BW / 2, FL + 9.6, 8, 4, 0]]];
function shed_track(n, x0, bw = BW) = [for (i = [0 : n - 1]) each [
    [x0 + i * bw + bw / 4, FL, 8, 9, 1], [x0 + i * bw + 3 * bw / 4, FL, 8, 9, 1],
    for (k = [0 : 3]) [x0 + i * bw + (k + 0.5) * bw / 4, FL + 10, 4, 4, 0]]];
RB = RL / 3;
ROOM_TEAM  = [for (i = [0 : 2]) each [[OL + (i + 0.5) * RB, FL, 8.7, 8, 1],
                                      [OL + (i + 0.5) * RB, FL + 9, 7, 5, 0]]];
ROOM_TRACK = shed_track(3, OL, RB);
UPW = [for (g = [10, 30, 50], d = [-4.3, 0, 4.3]) [g + d, F2 + 2.5, 3, 6.5, 0]];   // 2nd floor
OFF_TEAM  = concat(UPW, [[4, FL - 3.5, 3.5, 8.5 + 3.5, 1]],
                   [for (x = [11, 16, 23, 28, 37, 42]) [x, FL + 3, 3, 7.5, 0]]);
OFF_TRACK = concat(UPW, [[57, FL - 3.5, 3.5, 8.5 + 3.5, 1]],
                   [for (x = [9, 20, 26, 35, 41]) [x, FL + 3, 3, 7.5, 0]]);
OFF_FRONT = concat([for (b = [8, 24, 40, 56, 72], d = [-2.6, 2.6]) [b + d, F2 + 2.5, 3, 6.5, 0]],
                   [for (b = [8, 24, 56, 72], d = [-2.6, 2.6]) [b + d, FL + 3, 3, 7.5, 0]],
                   [[34.5, FL + 3, 3, 7.5, 0], [45.5, FL + 3, 3, 7.5, 0], [40, FL, 4, 8.5, 1]],
                   [for (b = [8, 24, 56, 72]) [b, 0.6, 4, 1.4, 0]]);       // cellar lights
SHED_END = [for (y = [12.5, 17.5, 26.5, 31.5, 40.5]) [y, FL + 7, 4.5, 5.5, 0]];   // WC-131 south end: 5 windows

// ---- flat wall panel: x along, y up, z = thickness, OUTER face at z = T -------------
// prof = outline polygon (feet), ops = openings, wood = siding grooves, bands = [[z,h],..]
module panel(prof, ops, wood = false, bands = [], len = 100, top = 40, wc = "brick") {
    module holes(d = 0) for (o = ops) if (o[4] == 0) translate([o[0] - o[2] / 2, o[1], -1]) cube([o[2], o[3], T + 3]);
    paint(wc) difference() {
        linear_extrude(T) polygon(prof);
        holes();
        for (o = ops) if (o[4] == 1) translate([o[0] - o[2] / 2, o[1], T - 0.35]) cube([o[2], o[3], 2]);
        if (wood) for (z = [FL + 0.5 : 0.6 : top]) translate([-1, z, T - 0.06]) cube([len + 2, 0.08, 1]);
    }
    paint(wood ? "doors" : "trim") difference() {          // window heads and sills, belt courses
        intersection() {
            linear_extrude(T + 0.4) polygon(prof);
            union() {
                for (o = ops) {
                    translate([o[0] - o[2] / 2 - 0.35, o[1] + o[3], 0.1]) cube([o[2] + 0.7, 0.45, T + 0.05]);
                    if (o[4] == 0) translate([o[0] - o[2] / 2 - 0.25, o[1] - 0.3, 0.1]) cube([o[2] + 0.5, 0.3, T + 0.1]);
                }
                for (b = bands) translate([-1, b[0], 0.1]) cube([len + 2, b[1], T + 0.1]);
            }
        }
        holes();
    }
    paint("doors") for (o = ops) if (o[4] == 1) difference() {   // door leaves, 3 rails
        translate([o[0] - o[2] / 2, o[1], 0.1]) cube([o[2], o[3], T - 0.35]);
        for (k = [1 : 3]) translate([o[0] - o[2] / 2 + 0.3, o[1] + k * o[3] / 4, T - 0.31]) cube([o[2] - 0.6, 0.1, 1]);
        translate([o[0] - 0.04, o[1] + 0.3, T - 0.31]) cube([0.08, o[3] - 0.6, 1]);
    }
    if (GLASS) paint("glass") for (o = ops) if (o[4] == 0) translate([o[0] - o[2] / 2, o[1], 0.2]) cube([o[2], o[3], 0.05]);
}
function rect(l, h) = [[0, 0], [l, 0], [l, h], [0, h]];
function gable(h0) = [[0, 0], [W, 0], [W, roofz(W) + h0], [YR, roofz(YR) + h0], [0, roofz(0) + h0]];

// panels as data: [name, profile, openings, wood, bands, length, top, colour]
module P(n) {
    if (n == "office_front") panel(rect(W, OPARA), OFF_FRONT, false, [[F2, 0.6], [OROOF + 0.6, 0.8], [0, 1.2]], W);
    if (n == "office_team")  panel(rect(OL, OPARA), OFF_TEAM, false, [[F2, 0.6], [OROOF + 0.6, 0.8], [0, 1.2]], OL);
    if (n == "office_track") panel(rect(OL, OPARA), OFF_TRACK, false, [[F2, 0.6], [OROOF + 0.6, 0.8], [0, 1.2]], OL);
    if (n == "office_rear")  panel([[0, F2 - 1.5], [W, F2 - 1.5], [W, OPARA], [0, OPARA]], [], false, [[OROOF + 0.6, 0.8]], W);   // open below: girder
    if (n == "room_team")    panel(rect(RL, PARA), [for (o = ROOM_TEAM) [o[0] - OL, o[1], o[2], o[3], o[4]]], false, [[PARA - 0.8, 0.8], [0, 1.2]], RL);
    if (n == "room_track")   panel(rect(RL, PARA), [for (o = ROOM_TRACK) [o[0] - OL, o[1], o[2], o[3], o[4]]], false, [[PARA - 0.8, 0.8], [0, 1.2]], RL);
    if (n == "firewall")     panel(gable(2.5), [], false, [], W);
    if (n == "shed_team")    panel(rect(BAYS * BW, EAVE), shed_team(BAYS, 0), true, [[0, FL]], BAYS * BW, EAVE, "wood");
    if (n == "shed_track")   panel(rect(BAYS * BW, EAVE), shed_track(BAYS, 0), true, [[0, FL]], BAYS * BW, EAVE, "wood");
    if (n == "shed_end")     panel(gable(0), SHED_END, true, [[0, FL]], W, RIDGE, "wood");
}

// ---- placing panels in the building --------------------------------------------------
module on_team(x0)  multmatrix([[1, 0, 0, x0], [0, 0, -1, T], [0, 1, 0, 0], [0, 0, 0, 1]]) children();
module on_track(x0) multmatrix([[1, 0, 0, x0], [0, 0, 1, W - T], [0, 1, 0, 0], [0, 0, 0, 1]]) children();
module on_xneg(x0)  multmatrix([[0, 0, -1, x0 + T], [1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) children();
module on_xpos(x0)  multmatrix([[0, 0, 1, x0 - T], [1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) children();

// ---- roofs ---------------------------------------------------------------------------
SL_T = sqrt(pow(YR + OV_T, 2) + pow((RIDGE - EAVE) * (YR + OV_T) / YR, 2));
SL_K = sqrt(pow(W - YR + OV_K, 2) + pow((RIDGE - EAVE) * (W - YR + OV_K) / (W - YR), 2));
A_T = atan((RIDGE - EAVE) / YR);  A_K = atan((RIDGE - EAVE) / (W - YR));
module slope_slab(len, w) paint("roof") difference() {      // flat slab, seams every 3 ft
    cube([len, w, RT]);
    for (s = [3 : 3 : w - 1]) translate([-1, s, RT - 0.05]) cube([len + 2, 0.06, 1]);
}
module roof_pair(x0, len, ovt, ovk) {
    st = sqrt(pow(YR + ovt, 2) + pow((RIDGE - EAVE) * (YR + ovt) / YR, 2));
    sk = sqrt(pow(W - YR + ovk, 2) + pow((RIDGE - EAVE) * (W - YR + ovk) / (W - YR), 2));
    translate([x0, YR, RIDGE]) rotate([A_T, 0, 0]) translate([0, -st, 0]) slope_slab(len, st);
    translate([x0, YR, RIDGE]) rotate([-A_K, 0, 0]) slope_slab(len, sk);
}
module skylight(len) paint("skylight") {                        // galvanized ridge skylight box
    translate([0, -2.5, 0]) cube([len, 5, 1.6]);
    translate([0, 0, 1.6]) rotate([0, 90, 0]) cylinder(r = 2.6, h = len, $fn = 4);
}
module office_roof() paint("roof") cube([OL - 2 * T, W - 2 * T, 0.5]);
module chimney() paint("brick") { cube([3, 4, 6]); translate([-0.3, -0.3, 6]) cube([3.6, 4.6, 0.7]); }

// ---- signs (flat in x-y, letters up on +z; placed with proper rotations) ----------
RSL = min(185, BAYS * BW - 6);                     // roof sign length (prototype 185 ft)
module sign_flat(len, h, txt, th) {
    paint("sign") cube([len, h, 0.4]);
    paint("letters") translate([0, 0, 0.4]) difference() {
        cube([len, h, 0.15]); translate([0.4, 0.4, -1]) cube([len - 0.8, h - 0.8, 3]); }
    paint("letters") translate([len / 2, h / 2, 0.4]) linear_extrude(0.15) resize([len * 0.94 - (h < 4 ? 10 : 0), th], auto = false)
        text(txt, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}
module roof_sign_flat() sign_flat(RSL, 7, "CHICAGO, MILWAUKEE & PUGET SOUND RAILWAY", 4.4);
module roof_sign() {                               // two faces back to back on posts over the ridge
    multmatrix([[1, 0, 0, 0], [0, 0, -1, -0.45], [0, 1, 0, 6], [0, 0, 0, 1]]) roof_sign_flat();
    multmatrix([[-1, 0, 0, RSL], [0, 0, 1, 0.45], [0, 1, 0, 6], [0, 0, 0, 1]]) roof_sign_flat();
    paint("sign") for (x = [2 : 15 : RSL - 1]) translate([x, -0.45, 0]) cube([0.6, 0.9, 13]);
}
module front_sign() {                              // MPL 8450: about 35 x 3.5 ft (ESTIMATE size)
    sign_flat(35, 3.5, "FREIGHT STATION", 2.2);
    for (x = [1, 30.5]) paint("letters") translate([x, 0.5, 0.4]) difference() {          // herald panels
        cube([3.5, 2.5, 0.15]); translate([0.25, 0.25, -1]) cube([3, 2, 3]); }
}

// ---- floor and platform --------------------------------------------------------------
module floor_slab() paint("floor") translate([T, T, 0]) cube([XE - 2 * T, W - 2 * T, FL]);
module platform() paint("platform") difference() {
    translate([OL, W, 0]) cube([XE - OL, PW, FL]);
    for (x = [OL + 0.5 : 0.75 : XE]) translate([x, W - 1, FL - 0.05]) cube([0.06, PW + 2, 1]);
}

// ---- INTERIOR (WC-124 first and second floor plans, section C-C; WC-131 shed end framing) ----
// First floor 13'-5 5/8" floor to floor; second floor rooms 10 ft clear (section C-C).
// Freight floor: 12 x 12 posts at 20 ft centres under 12 x 22 girders (section C-C);
// shed: rows of posts carrying purlins under the rafters (WC-131). Post row places in the shed,
// all partition thicknesses, door places, counters, stair run and the freight are ESTIMATES.
PT = 0.4;                                  // partition thickness
H1 = F2 - FL - 1.2;                        // first floor room height to the floor framing
// wall segment [x0, y0, x1, y1, height, door centre (along, 0 = none), kind 0 plaster 1 low screen]
WALLS1 = [
    [19.5, T, 19.5, 33, H1, 14, 0], [19.5, 45, 19.5, W - T, H1, 55, 0],      // back of front offices
    [6.3, 33, 19.5, 33, H1, 0, 0], [6.3, 45, 19.5, 45, H1, 0, 0],           // stair hall
    [40, T, 40, 26, H1, 0, 0], [19.5, 26, 40, 26, H1, 30, 0],               // men's room
    [19.5, 40, 36, 40, 7, 0, 1],                                            // "Center" clerk's pen
    [26, 66, 26, W - T, 9, 0, 0], [26, 66, 40, 66, 9, 33, 0], [40, 66, 40, W - T, 9, 0, 0]];  // lavatory
COUNTERS1 = [[6.3, T + 1, 6.3, 31], [6.3, 47, 6.3, W - T - 1]];   // counter + wire screen, lobby side
WALLS2 = [
    [34, 25, OL - T, 25, 10, 47, 0], [34, 38, OL - T, 38, 10, 40, 0], [34, 50.5, OL - T, 50.5, 10, 40, 0],
    [34, 57, OL - T, 57, 10, 0, 0], [44, 63, OL - T, 63, 10, 52, 0],
    [34, 25, 34, W - T, 10, 31, 0], [27.5, 29, 27.5, 37.5, 10, 0, 0], [27.5, 45, 27.5, W - T, 10, 52, 0],
    [44, 63, 44, W - T, 10, 0, 0], [34, 70, 44, 70, 10, 0, 0],
    [T, 29, 27.5, 29, 10, 9, 0], [T, 59, 27.5, 59, 10, 15, 0],
    [13, 66, 27.5, 66, 10, 20, 0], [13, 66, 13, W - T, 10, 0, 0]];
COUNTERS2 = [[20, 49, 20, 58]];
VAULT = [21, 7.5, 8.3, 10.3];               // outer x, y, length, width (5 x 7 ft inside)
STAIR = [6.5, 39, 21, 4.5];                 // foot x, y, run, width (21 risers)
ROOM_POSTS = [for (x = [40, 60, 80, 100], y = [20, 40, 60]) [x, y]];
SHED_ROWS = [15.5, 31, YR, 63];             // shed post rows (ESTIMATE)

module seg(w, wc = "plaster") {             // one wall segment, with door gap 3 x 7 ft
    a = [w[0], w[1]];  b = [w[2], w[3]];  L = norm(b - a);  ang = atan2(b[1] - a[1], b[0] - a[0]);
    translate([a[0], a[1], 0]) rotate([0, 0, ang]) translate([0, -PT / 2, 0])
    if (w[6] == 1) {                        // 3 ft wood partition, 4 ft wire screen over
        paint("woodwork") cube([L, PT, 3]);
        paint("steel") for (u = [0 : 3 : L]) translate([min(u, L - 0.2), 0, 3]) cube([0.2, PT, 4]);
        paint("steel") translate([0, 0, 6.8]) cube([L, PT, 0.2]);
    } else difference() {
        paint(wc) cube([L, PT, w[4]]);
        d = w[5] == 0 ? -1 : norm([w[0], w[1]] - [w[0], w[1]]) + abs((w[5] - (abs(b[0] - a[0]) > 0.1 ? a[0] : a[1])));
        if (w[5] != 0) translate([d - 1.5, -1, -0.1]) cube([3, PT + 2, 7]);
    }
    if (w[6] == 0 && w[5] != 0) {           // door leaf left ajar is overkill: frame only
        d = abs(w[5] - (abs(b[0] - a[0]) > 0.1 ? a[0] : a[1]));
        translate([a[0], a[1], 0]) rotate([0, 0, ang]) translate([d - 1.7, -PT / 2 - 0.05, 0])
            paint("woodwork") difference() { cube([3.4, PT + 0.1, 7.2]); translate([0.2, -1, -1]) cube([3, PT + 2, 8]); }
    }
}
module counter(c) {                          // 3.5 ft counter with 3.5 ft wire screen on it
    a = [c[0], c[1]];  b = [c[2], c[3]];  L = norm(b - a);  ang = atan2(b[1] - a[1], b[0] - a[0]);
    translate([a[0], a[1], 0]) rotate([0, 0, ang]) translate([0, -1, 0]) {
        paint("woodwork") cube([L, 2, 3.5]);
        paint("steel") for (u = [0 : 2.5 : L]) translate([min(u, L - 0.15), 0.9, 3.5]) cube([0.15, 0.2, 3.5]);
        paint("steel") translate([0, 0.9, 6.85]) cube([L, 0.2, 0.15]);
    }
}
module vault(h) paint("vault") difference() {
    cube([VAULT[2], VAULT[3], h]);
    translate([1.65, 1.65, -1]) cube([5, 7, h + 2]);
    translate([VAULT[2] - 2, 2.5, 0]) cube([3, 3, 7]);          // door opening, cashier's side
}
module stairs() paint("woodwork") for (i = [0 : 20]) {          // 21 risers, about 7.7 in
    r = (F2 - FL) / 21;
    translate([STAIR[0] + i * STAIR[2] / 21, STAIR[1], 0]) cube([STAIR[2] / 21 + 0.3, STAIR[3], (i + 1) * r]);
}
module floor2() paint("floor") difference() {          // second floor, with the stair well
    translate([T, T, F2 - 1.2]) cube([OL - 2 * T, W - 2 * T, 1.2]);
    translate([STAIR[0] + 8, STAIR[1] - 0.3, F2 - 2]) cube([STAIR[2] - 7.5, STAIR[3] + 0.6, 3]);
}
module room_post_flat(h) paint("posts") cube([h, 1, 1]);
module room_post(x, y, h) paint("posts") translate([x - 0.5, y - 0.5, 0]) cube([1, 1, h]);
module purlin(x0, x1, y, z) paint("posts") translate([x0, y - 0.4, z - 1]) cube([x1 - x0, 0.8, 1]);
module shed_bent(x) {                        // one cross row of posts, each with knee braces along x
    for (y = SHED_ROWS) {
        h = roofz(y) - 1 - FL;
        paint("posts") translate([x - 0.33, y - 0.33, FL]) cube([0.67, 0.67, h]);
        paint("posts") for (sx = [-1, 1]) hull() {
            translate([x + sx * 0.3, y - 0.2, FL + h - 4]) cube([0.1, 0.4, 0.4]);
            translate([x + sx * 3.5, y - 0.2, FL + h - 0.4]) cube([0.1, 0.4, 0.4]);
        }
    }
}
module crate(x, y, a = 0, l = 4, w = 3, h = 3) paint("freight") translate([x, y, FL]) rotate([0, 0, a])
    difference() { cube([l, w, h]); for (u = [l / 3, 2 * l / 3]) translate([u, -0.1, -0.1]) cube([0.08, w + 0.2, h + 0.2]); }
module barrel(x, y) paint("freight") translate([x, y, FL]) cylinder(d = 2, h = 3, $fn = 16);
module truck(x, y, a = 0) translate([x, y, FL]) rotate([0, 0, a]) {   // 4-wheel freight truck
    paint("woodwork") translate([0, 0, 1]) cube([6, 3, 0.25]);
    paint("steel") for (u = [0.7, 5.3], v = [0.2, 2.8]) translate([u, v, 0.6]) rotate([90, 0, 0]) cylinder(d = 1.2, h = 0.2, center = true, $fn = 12);
    paint("steel") translate([5.85, 0.5, 1]) cube([0.15, 2, 3]);
}
module freight() {
    crate(46, 8);  crate(50.5, 8, 0, 3, 3, 2.5);  crate(46, 12, 10);  barrel(55, 10);  barrel(57.3, 10);
    crate(70, 52);  crate(74.5, 52, 0, 3, 2.5, 2);  crate(70, 56, 0, 5, 4, 4);  truck(84, 30, 20);
    for (k = [0 : max(0, BAYS - 2)]) {
        x0 = XF + 6 + k * BW;
        crate(x0, 6 + (k % 3) * 5, 5 * k);  crate(x0 + 5, 66, -8, 3, 3, 2);  barrel(x0 + 9, 70);  barrel(x0 + 11.2, 70.5);
        if (k % 2 == 0) truck(x0 + 4, 38, 90);
    }
}
module interior() {
    // first floor offices (front 40 ft of the brick building)
    translate([0, 0, FL]) { for (w = WALLS1) seg(w); for (c = COUNTERS1) counter(c); }
    translate([VAULT[0], VAULT[1], FL]) vault(UPPER ? F2 - FL + 10 : H1);
    translate([0, 0, FL]) stairs();
    // freight floor posts and girders
    for (p = ROOM_POSTS) room_post(p[0], p[1], p[0] < OL ? F2 - 1.2 - 1.8 : roofz(p[1]) - 1);
    paint("posts") for (x = [40, 60]) translate([x - 0.5, T, F2 - 3]) cube([1, W - 2 * T, 1.8]);
    for (y = [20, 40, 60]) purlin(OL, XF - T, y, roofz(y));
    // shed framing
    for (k = [1 : BAYS - 1]) shed_bent(XF + k * BW);
    for (y = SHED_ROWS) purlin(XF + T, XE - T, y, roofz(y));
    freight();
    // second floor
    if (UPPER) {
        floor2();
        translate([0, 0, F2]) { for (w = WALLS2) seg(w); for (c = COUNTERS2) counter(c); }
    }
}

// ---- assembled -----------------------------------------------------------------------
module upper_cut() if (UPPER) children(); else intersection() { children(); translate([-50, -50, -10]) cube([400, 400, F2 + 10]); }
module assembled() FT() {
    floor_slab();  platform();
    upper_cut() {
        on_xneg(0) P("office_front");
        on_team(0) P("office_team");   on_track(0) P("office_track");
    }
    if (UPPER) on_xpos(OL) P("office_rear");
    on_team(OL) P("room_team");    on_track(OL) P("room_track");
    on_xpos(XF) P("firewall");
    on_team(XF) P("shed_team");    on_track(XF) P("shed_track");
    on_xpos(XE) P("shed_end");
    if (ROOFS) {
        translate([T, T, OROOF]) office_roof();
        translate([18, 50, OROOF]) chimney();
        // room roof sits inside the parapets; shed roof overhangs
        intersection() { roof_pair(OL, RL, 0, 0); translate([OL, T, 0]) cube([RL - 0.01, W - 2 * T, 40]); }
        roof_pair(XF + T, XE - XF + 1.5 - T, OV_T, OV_K);
        for (x = [XF + 4 : BW : XE - 8]) translate([x, YR, RIDGE + RT]) skylight(12);
    }
    if (INTERIOR) interior();
    if (SIGNS && ROOFS) {
        translate([XF + (XE - XF - RSL) / 2, YR, RIDGE]) roof_sign();
        multmatrix([[0, 0, -1, 0], [-1, 0, 0, (W + 35) / 2], [0, 1, 0, F2 - 2], [0, 0, 0, 1]]) front_sign();
    }
}

// ---- kit: pieces cut to the print bed -------------------------------------------------
module tiles(ex, ey) {
    nx = max(1, ceil(ft(ex) / BED));  ny = max(1, ceil(ft(ey) / BED));
    echo(str(PART, ": ", nx * ny, " piece(s), ", round(ft(ex)), " x ", round(ft(ey)), " mm overall"));
    for (i = [0 : nx - 1], j = [0 : ny - 1]) {
        k = j * nx + i + 1;
        if (SECTION == 0 || SECTION == k)
            translate(SECTION == 0 ? [i * 8, j * 8, 0] : [-ft(i * ex / nx), -ft(j * ey / ny), 0])
                intersection() {
                    children();
                    translate([ft(i * ex / nx) - 0.001, ft(j * ey / ny) - 0.001, -50]) cube([ft(ex / nx) + 0.002, ft(ey / ny) + 0.002, 200]);
                }
    }
}
PANELS = [["office_front", W, OPARA], ["office_team", OL, OPARA], ["office_track", OL, OPARA],
          ["office_rear", W, OPARA], ["room_team", RL, PARA], ["room_track", RL, PARA],
          ["firewall", W, RIDGE + 2.5], ["shed_team", BAYS * BW, EAVE], ["shed_track", BAYS * BW, EAVE],
          ["shed_end", W, RIDGE]];
module kit() {
    for (p = PANELS) if (PART == p[0]) tiles(p[1], p[2]) FT() P(p[0]);
    if (PART == "office_roof") tiles(OL, W) FT() office_roof();
    if (PART == "room_roof")  tiles(RL, SLOPE == 0 ? SL_T - OV_T : SL_K - OV_K) FT()
        slope_slab(RL - 0.02, SLOPE == 0 ? sqrt(pow(YR, 2) + pow(RIDGE - EAVE, 2)) - T
                                         : sqrt(pow(W - YR, 2) + pow(RIDGE - EAVE, 2)) - T);
    if (PART == "shed_roof")  tiles(XE - XF + 1.5 - T, SLOPE == 0 ? SL_T : SL_K) FT()
        slope_slab(XE - XF + 1.5 - T, SLOPE == 0 ? SL_T : SL_K);
    if (PART == "floor")      tiles(XE - 2 * T, W - 2 * T) FT() translate([-T, -T, 0]) floor_slab();
    if (PART == "platform")   tiles(XE - OL, PW) FT() translate([-OL, -W, 0]) platform();
    if (PART == "skylights")  FT() for (i = [0 : BAYS - 1]) translate([0, i * 7, 0]) skylight(12);
    if (PART == "roof_sign")  tiles(RSL, 7) FT() roof_sign_flat();   // print 2 (two faces) + posts
    if (PART == "sign_posts") FT() paint("sign") for (i = [0 : floor((RSL - 3) / 15)]) translate([i * 2, 0, 0]) cube([0.6, 13, 0.9]);
    if (PART == "front_sign") tiles(35, 3.5) FT() front_sign();
    if (PART == "chimney")    FT() chimney();
    // interior kit parts
    if (PART == "office1_insert") tiles(OL, W) FT() translate([0, 0, -FL + 0.3]) {
        paint("floor") translate([T, T, FL - 0.3]) cube([OL - 2 * T, W - 2 * T, 0.3]);
        translate([0, 0, FL]) { for (w = WALLS1) seg(w); for (c = COUNTERS1) counter(c); }
        translate([VAULT[0], VAULT[1], FL]) vault(H1);
    }
    if (PART == "office2_insert") tiles(OL, W) FT() translate([0, 0, -F2 + 1.2]) {
        floor2();
        translate([0, 0, F2]) { for (w = WALLS2) seg(w); for (c = COUNTERS2) counter(c); }
        translate([VAULT[0], VAULT[1], F2]) vault(10);
    }
    if (PART == "stairs") FT() translate([-STAIR[0], -STAIR[1], 0]) stairs();
    if (PART == "room_posts") FT() for (i = [0 : len(ROOM_POSTS) - 1]) let(p = ROOM_POSTS[i])
        translate([0, i * 1.6, 0]) room_post_flat(p[0] < OL ? F2 - 1.2 - 1.8 - FL : roofz(p[1]) - 1 - FL);
    if (PART == "girders") FT() paint("posts") {
        for (i = [0, 1]) translate([0, i * 2.6, 0]) cube([W - 2 * T, 1.8, 1]);
        for (i = [0 : 2]) translate([0, 6 + i * 1.6, 0]) cube([XF - T - OL, 1, 0.8]);
    }
    if (PART == "shed_purlins") tiles(XE - XF - 2 * T, 8) FT() paint("posts")
        for (i = [0 : len(SHED_ROWS) - 1]) translate([0, i * 1.6, 0]) cube([XE - XF - 2 * T, 1, 0.8]);
    if (PART == "shed_posts") FT()                   // one cross row (4 posts with knee braces): print BAYS - 1
        for (i = [0 : len(SHED_ROWS) - 1]) translate([i * 9, 0, 0])
            multmatrix([[1, 0, 0, 4], [0, 0, 1, -FL], [0, 1, 0, 0], [0, 0, 0, 1]])
                intersection() { shed_bent(0); translate([-5, SHED_ROWS[i] - 0.34, 0]) cube([10, 0.68, 40]); }
    if (PART == "freight") FT() translate([-40, 0, -FL]) {
        crate(46, 8);  crate(50.5, 8, 0, 3, 3, 2.5);  crate(46, 12, 10);  barrel(55, 10);  barrel(57.3, 10);
        crate(62, 8, 0, 5, 4, 4);  crate(68, 8, 0, 3, 2.5, 2);  barrel(72.6, 10);  barrel(74.9, 10);
        truck(48, 18);  truck(56, 18);  truck(64, 18);
    }
}

if (PART == "all") assembled(); else kit();
