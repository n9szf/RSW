// =====================================================================
//  MILWAUKEE ROAD (C.M.& St.P.) - PORTAGE, WIS. DEPOT AND HOTEL BUILDING, 1918-1944
//  Rib Side Works, 8 Dec 2026 (thread ST-03).  HAND-BUILT - not made by the depot generator.
//  Rev 2 (9 Dec): baggage and express house added (it stands in the 1919 ICC photos; Tom 9 Dec).
//  Rev 1 (8 Dec): first full shape - two-storey brick depot and hotel, one-storey west part,
//   south hotel wing, 1918 east stair addition, ticket bay, platform; 1940 shelter shed as a switch.
//
//  SOURCES (Milwaukee Public Library, MilwRoad 9328, private - in copyright:
//   RSW / reference / Stations / Wisconsin / Portage / MPL drawings half size):
//   B-2336 / B-2337 "Remodeling Depot & Hotel Building", C.M.&St.P. Engineering Dept., Chicago,
//    Apr 18, 1918 (H. Gothholz): the east stair ADDITION (two storeys, tar and gravel roof, stone
//    coping), storey heights, cornice brackets and pediments; 1918 second-floor plan.
//   16-947 A/B/C, Office of Division Engineer, La Crosse, March 1942: first and second floor
//    plans with the dimension strings used here (before the 1944 remodel).
//   B-4832/4833, May 6 1940 (A. O. Lagerstrom): shelter shed for the eastbound main track.
//   ICC valuation sheet Aug 27 1919, photo #142 (MilwRoad 7504): roof form - track-facing
//    gables over the east block and the hotel wing, lower roof between, deep bracketed eaves,
//    flat-roofed east addition with the PORTAGE board (photo taken from the track, east end on the left).
//
//  KNOWN: block 123'-1" long: west part 26'-5" x 26'-6", ONE storey in 1918 (set back 5'-0" from the
//   track face; two storeys by 1942), hotel wing 29'-11" wide running 67'-9" back from the track face, middle
//   25'-1", east block 30'-1", both 37'-9" deep; east stair annex 11'-7" x 19'-3" = the 1918 ADDITION (B-2336 "east end").  Storeys
//   13'-6" and 14'-0" (B-2337).  Window and door centres from the 16-947 dimension strings.
//   The one-storey yardmaster's block west of the addition (28'-4") is NOT built here: it is
//   on the 1942 plans but not in the 1919 photo.
//  ESTIMATE: roof pitches (0.65 and 0.30 rise per foot, from the photo), eave overhang 2'-6,
//   window heights, ticket bay roof and its date (the bay is on the 1942 plan; the 1918 plans
//   show only the second floor), chimney places, colours, platform, shelter-shed post height
//   and its distance from the building.
//
//  x along the track from the west wall of the 1918 addition; y = 0 the TOWN end of the hotel
//  wing, y = YT (67.75) the TRACK face; z = 0 the platform.  Feet.
//  SCALE: 29 G, 48 O, 87 HO (set by the _G / _O / _HO files).
//  SHOW: "all", "building", or a print part name.  LIST = true echoes the print parts.
//  SHOW_SHED (1940-44 shelter shed), SHOW_BAY (ticket bay), SHOW_BAGGAGE (baggage and express house), SHOW_ROOF.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

// Colours: brick with dark trim and dark roofs (1919 photo); shades ESTIMATE.
COL_BRICK = "#8A4433";   // common brick (B-2337)
COL_STONE = "#B3AA98";   // stone sills, coping, belt course
COL_TRIM  = "#4A3B30";   // ESTIMATE dark brown cornice, brackets, sash (dark in the photo)
COL_SASH  = COL_TRIM;
COL_ROOF  = "#4E4A46";
COL_DOOR  = "#3E2A1C";
COL_FOUND = "#9E9A92";   // concrete foundation (B-2337)
COL_PLAT  = "#7A5A48";   // brick platform (B-2336 "new brick platform")
COL_GLASS = "#BFD6E0";  // Tom 18 Dec 2026: clear, see-through glass
PAINTS = [["walls", COL_BRICK], ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM],
          ["roof", COL_ROOF], ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH]];

SHOW      = "all";
LIST      = false;
PRINTER   = "P1S";     // P1S (256 mm bed) or GIGA (OrangeStorm Giga)
TILE      = 0;         // section number of a print part
SHOW_SHED = false;     // 1940 shelter shed (B-4832); the building stood 1918-1944 without it until 1940
SHOW_BAY  = true;      // ticket bay on the track side (1942 plan; ESTIMATE for 1918)
SHOW_ROOF = true;
SHOW_BAGGAGE = true;  // baggage and express house east of the depot (ICC photo #148, 1919)
BG_SIGN   = "";      // lettering on the baggage house, if wanted

$fn = 24;
FLOOR = 1.0;                       // first floor above the platform (B-2337 section)
S1 = 13.5;  S2 = 14.0;             // storey heights (B-2337)
EAVE = FLOOR + S1 + S2 + 1.0;      // top of brick under the cornice
WT = 1.1;                          // brick wall thickness (13 in)
YT = 67.75;                        // track face

// blocks: [x0, len, y0, wid]
ADD  = [0,      26.42, YT - 31.5,  26.5];    // west part: ONE storey in 1918 (B-2336 shows it as roof only), flat roof ESTIMATE
WING = [26.42,  29.92, 0,          YT];      // hotel wing, gable ridge along y
MID  = [56.33,  25.08, YT - 37.75, 37.75];   // middle, gable ridge along x
EAST = [81.42,  30.08, YT - 37.75, 37.75];   // east block, gable ridge along y
ANX  = [111.5,  11.58, YT - 28.75, 19.25];   // 1918 ADDITION: east stair hall, two storeys, tar and gravel roof, stone coping (B-2336/7)
BLOCKS = [ADD, WING, MID, EAST, ANX];
FLAT_H = EAVE + 1.5;               // parapet top on the two-storey annex
WEST_H = FLOOR + S1 + 1.5;         // parapet top on the one-storey west part (ESTIMATE)
FLATS = [[ADD, WEST_H], [ANX, FLAT_H]];

RISE_W = 0.65;  RISE_M = 0.30;  OV = 2.5;  OE = 1.0;    // ESTIMATE: gables 0.65, middle 0.30 so its ridge sits well below the gables (1919 photo)

function f(v) = ft(v);
module bx(x, y, z, l, w, h) fbox(x, y, z, l, w, h);

// ---- walls --------------------------------------------------------------------
module shell(B, h) difference() {
    bx(B[0], B[2], 0.5, B[1], B[3], h - 0.5);
    bx(B[0] + WT, B[2] + WT, FLOOR, B[1] - 2 * WT, B[3] - 2 * WT, h);
}
// openings: [x (or y on ends), side, w, h, sill, kind]  side 0 town (y min), 1 track (y max), 2 west (x min), 3 east (x max)
//  kind 0 window, 1 door, 2 oculus
L1 = FLOOR + 3.0;  L2 = FLOOR + S1 + 2.6;    // sills, ESTIMATE
W1H = 7.0;  W2H = 6.0;                       // window heights (2nd floor from the 16-947-C schedule)
OPEN = [
    // addition (block 0)
    // west part (block 0), one storey: window places from the 1942 plans, ESTIMATE for 1918
    [6.5, 1, 3.33, W1H, L1, 0, 0], [20.25, 1, 3.33, W1H, L1, 0, 0],
    [14.0, 0, 2.67, W1H, L1, 0, 0], [20.67, 0, 3.33, W1H, L1, 0, 0],
    [YT - 9.75, 2, 3.33, W1H, L1, 0, 0], [YT - 23.58, 2, 3.33, W1H, L1, 0, 0],
    // hotel wing (block 1): track face, town end, both sides
    for (x = [31.67, 41.42, 51.09], z = [[L1, W1H], [L2, W2H]]) [x, 1, 3.83, z[1], z[0], 0, 1],
    for (x = [31.67, 41.42, 51.09], z = [[L1, W1H], [L2, W2H]]) [x, 0, 3.83, z[1], z[0], 0, 1],
    for (y = [8, 17.5, 26], z = [[L1, W1H], [L2, W2H]]) [y, 2, 3.33, z[1], z[0], 0, 1],
    for (y = [8, 17.5, 26], z = [[L1, W1H], [L2, W2H]]) [y, 3, 3.33, z[1], z[0], 0, 1],
    [41.17, 0, 3.0, 3.0, EAVE + 4.2, 2, 1],    // oculus in the town pediment (B-2337)
    // middle (block 2)
    [59.17, 1, 3.83, W1H, L1, 0, 2], [64.67, 1, 3.33, 8.0, FLOOR, 1, 2], [70.6, 1, 3.83, W1H, L1, 0, 2], [77.17, 1, 3.83, W1H, L1, 0, 2],
    [62.91, 1, 3.33, W2H, L2, 0, 2], [69.0, 1, 4.0, W2H, L2, 0, 2], [75.17, 1, 3.83, W2H, L2, 0, 2],
    for (x = [60.58, 69.16, 76.0], z = [[L1, W1H], [L2, W2H]]) [x, 0, x == 69.16 ? 4.0 : 3.83, z[1], z[0], 0, 2],
    // east block (block 3)
    [98.25, 1, 3.83, 8.0, FLOOR, 1, 3], [108.0, 1, 3.33, W1H, L1, 0, 3],
    for (x = [86.67, 96.33, 106.24]) [x, 1, 3.83, W2H, L2, 0, 3],
    for (x = [86.67, 96.58, 106.08], z = [[L1, W1H], [L2, W2H]]) [x, 0, x == 96.58 ? 4.0 : 3.83, z[1], z[0], 0, 3],
    // annex (block 4)
    for (s = [0, 1], z = [[L1, W1H], [L2, W2H]]) [118.25, s, 3.33, z[1], z[0], 0, 4],
    [YT - 19.1, 3, 3.83, W2H, L2, 0, 4], [YT - 19.1, 3, 3.83, 7.2, FLOOR, 1, 4]
];
// a child drawn in x (along the wall) / y (up) / z (out of the wall) placed on face `side` of block B
module onf(B, u, side) {
    if (side == 0) translate([f(u), f(B[2]), 0]) rotate([90, 0, 0]) children();
    if (side == 1) translate([f(u), f(B[2] + B[3]), 0]) rotate([90, 0, 180]) children();
    if (side == 2) translate([f(B[0]), f(u), 0]) rotate([90, 0, -90]) children();
    if (side == 3) translate([f(B[0] + B[1]), f(u), 0]) rotate([90, 0, 90]) children();
}
module seg2d(w, h) { translate([-f(w) / 2, 0]) square([f(w), f(h - 0.4)]); intersection() { translate([0, f(h - 0.4) - f(w) * 0.9]) circle(r = f(w) * 0.98, $fn = 64); translate([-f(w) / 2, f(h - 0.4)]) square([f(w), f(w)]); } }
module cut(o) {
    if (o[5] == 2) translate([0, f(o[4] + o[3] / 2), -f(WT + 0.5)]) cylinder(d = f(o[2]), h = f(WT + 1));
    else translate([0, f(o[4]), -f(WT + 0.5)]) linear_extrude(f(WT + 1)) seg2d(o[2], o[3]);
}
module fill(o) {
    w = o[2]; h = o[3]; s = o[4];
    if (o[5] == 2) {
        paint("glass") translate([0, f(s + h / 2), -f(WT * 0.6)]) cylinder(d = f(w), h = f(0.08));
        paint("stone") translate([0, f(s + h / 2), 0]) difference() { cylinder(d = f(w + 1.2), h = f(0.3)); translate([0, 0, -1]) cylinder(d = f(w), h = f(1)); }
    } else {
        paint(o[5] == 1 ? "doors" : "glass") translate([0, f(s), -f(WT * 0.6)]) linear_extrude(f(0.1)) seg2d(w, h);
        if (o[5] == 0) paint("sash") translate([0, 0, -f(WT * 0.6) + f(0.1)]) {
            translate([-f(w) / 2, f(s + h / 2 - 0.25)]) cube([f(w), f(0.18), f(0.18)]);     // meeting rail
            translate([-f(0.06), f(s)]) cube([f(0.12), f(h - 0.5), f(0.15)]);              // centre muntin
        }
        if (o[5] == 1) paint("glass") translate([-f(w) / 2 + f(0.4), f(s + 4.6), -f(WT * 0.6) + f(0.12)]) cube([f(w - 0.8), f(2.2), f(0.05)]);
        paint("stone") translate([-f(w + 0.8) / 2, f(s - 0.35), 0]) cube([f(w + 0.8), f(0.35), f(0.35)]);   // stone sill
        paint("brick") translate([0, 0, 0]) difference() {                                               // brick arch ring
            linear_extrude(f(0.15)) offset(delta = f(0.55)) translate([0, f(s)]) seg2d(w, h);
            translate([0, 0, -1]) linear_extrude(f(1)) translate([0, f(s)]) seg2d(w, h);
            translate([-f(w), f(s - 2)]) cube([f(2 * w), f(h - 0.6 + 2), f(2)]);
        }
    }
}
module walls() {
    difference() {
        union() {
            paint("brick") {
                for (F = FLATS) shell(F[0], F[1]);
                for (B = [WING, MID, EAST]) shell(B, EAVE);
            }
            paint("foundation") for (B = BLOCKS) bx(B[0], B[2], 0, B[1], B[3], 0.5);
        }
        for (B = [WING, MID, EAST]) bx(B[0] + WT, B[2] + WT, FLOOR, B[1] - 2 * WT, B[3] - 2 * WT, EAVE + 1);   // open joints between blocks
        bx(WING[0] + WT, MID[2] + WT, FLOOR, EAST[0] + EAST[1] - WING[0] - 2 * WT, MID[3] - 2 * WT, EAVE + 1);
        bx(ADD[0] + ADD[1] - WT - 0.1, ADD[2] + WT, FLOOR, WT + 0.3, ADD[3] - 2 * WT, S1 - 1);                 // inner wall openings
        bx(EAST[0] + EAST[1] - WT - 0.1, ANX[2] + WT, FLOOR, WT + 0.3, ANX[3] - 2 * WT, S1 + S2);
        for (o = OPEN) onf(BLOCKS[o[6]], o[0], o[1]) cut(o);
    }
    for (o = OPEN) onf(BLOCKS[o[6]], o[0], o[1]) fill(o);
    // stone belt at the second floor and water table
    paint("stone") for (B = BLOCKS) {
        bx(B[0] - 0.15, B[2] - 0.15, FLOOR + S1 - 0.2, B[1] + 0.3, B[3] + 0.3, 0.45);
        bx(B[0] - 0.2, B[2] - 0.2, 0.5, B[1] + 0.4, B[3] + 0.4, 0.5);
    }
    // stone coping on the flat-roofed addition and annex (B-2337)
    paint("stone") for (F = FLATS) let (B = F[0], H = F[1]) difference() {
        bx(B[0] - 0.3, B[2] - 0.3, H - 0.4, B[1] + 0.6, B[3] + 0.6, 0.5);
        bx(B[0] + WT, B[2] + WT, H - 1, B[1] - 2 * WT, B[3] - 2 * WT, 2);
    }
    // brick corbel band under the coping
    paint("brick") for (F = FLATS) let (B = F[0], H = F[1]) difference() {
        bx(B[0] - 0.18, B[2] - 0.18, H - 1.6, B[1] + 0.36, B[3] + 0.36, 0.6);
        bx(B[0] + WT, B[2] + WT, H - 2, B[1] - 2 * WT, B[3] - 2 * WT, 3);
    }
    // PORTAGE board on the track face of the annex, between the floors (1919 photo)
    paint("trim") bx(ANX[0] + 1.5, YT - 9.5, FLOOR + S1 - 0.4, 8.6, 0.25, 1.6);
    paint("stone") translate([f(ANX[0] + ANX[1] / 2), f(YT - 9.5 + 0.26), f(FLOOR + S1 + 0.4)]) rotate([90, 0, 180])
        linear_extrude(f(0.12)) text("PORTAGE", size = f(0.9), halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    if (SHOW_BAY) ticket_bay();
    steps();
}
// three-sided ticket bay, 10'-10 wide, 4 ft out, one storey (1942 first floor plan)
BAYX = 88.75;
module ticket_bay() {
    pts = [[-5.42, 0], [5.42, 0], [3.67, 4], [-3.67, 4]];
    h = FLOOR + S1 - 1.5;
    paint("brick") translate([f(BAYX), f(YT), f(0.5)]) linear_extrude(f(h - 0.5)) polygon([for (p = pts) [f(p[0]), f(p[1])]]);
    paint("glass") for (k = [-1, 0, 1]) {
        a = k == 0 ? 0 : k * atan2(4, 1.75);
        c = k == 0 ? [0, 4] : [k * 4.54, 2];
        translate([f(BAYX + c[0]), f(YT + c[1]) + 0.05, f(L1)]) rotate([0, 0, a]) translate([-f(k == 0 ? 2.8 : 1.4), 0, 0]) cube([f(k == 0 ? 5.6 : 2.8), f(0.05), f(W1H - 0.5)]);
    }
    paint("trim") translate([f(BAYX), f(YT), f(h)]) linear_extrude(f(0.6)) offset(delta = f(0.6)) polygon([for (p = pts) [f(p[0]), f(p[1])]]);
    if (SHOW_ROOF) paint("roof") hull() {                                                   // ESTIMATE low hipped roof
        translate([f(BAYX), f(YT), f(h + 0.6)]) linear_extrude(f(0.1)) offset(delta = f(0.6)) polygon([for (p = pts) [f(p[0]), f(p[1])]]);
        translate([f(BAYX - 4), f(YT - 0.1), f(h + 2.6)]) cube([f(8), f(0.1), f(0.1)]);
    }
}
module steps() paint("stone") {      // ESTIMATE: two steps at each track-side door
    for (x = [64.67, 98.25]) for (k = [0, 1]) bx(x - 2.5 + k * 0.3, YT, 0.5 * k, 5 - k * 0.6, 1.6 - k * 0.8, 0.5);
}

// ---- roofs ---------------------------------------------------------------------
// solid gable prism over [x0, l, y0, w]; ridge along y (dir 1) or x (dir 0); eave at z, overhang o
module prism(x0, l, y0, w, z, rise, dir, o, grow = 0) {
    oe = OE;                                     // short overhang at the gable ends (rakes)
    top = z + rise * (dir ? l : w) / 2;
    if (dir) hull() {
        translate([f(x0 - o - grow), f(y0 - oe - grow), f(z - rise * o)]) cube([f(l + 2 * o + 2 * grow), f(w + 2 * oe + 2 * grow), 0.01]);
        translate([f(x0 + l / 2 - 0.05), f(y0 - oe - grow), f(top + grow)]) cube([f(0.1), f(w + 2 * oe + 2 * grow), 0.01]);
    } else hull() {
        translate([f(x0 - oe - grow), f(y0 - o - grow), f(z - rise * o)]) cube([f(l + 2 * oe + 2 * grow), f(w + 2 * o + 2 * grow), 0.01]);
        translate([f(x0 - oe - grow), f(y0 + w / 2 - 0.05), f(top + grow)]) cube([f(l + 2 * oe + 2 * grow), f(0.1), 0.01]);
    }
}
// rake boards along the gable ends (dir 1 roofs: ends at y0 and y0 + w)
module rakes(B, rise) paint("trim") for (yy = [B[2] - OE - 0.05, B[2] + B[3] + OE - 0.3]) for (s = [0, 1]) hull() {
    translate([f(s ? B[0] + B[1] + OV : B[0] - OV), f(yy), f(EAVE - rise * OV - 0.9)]) cube([f(0.1), f(0.35), f(0.9)]);
    translate([f(B[0] + B[1] / 2 - 0.05), f(yy), f(EAVE + rise * B[1] / 2 - 0.9)]) cube([f(0.1), f(0.35), f(1.1)]);
}
// middle roof runs from the wing ridge to the east-block ridge, so the union makes the valleys
MIDR = [WING[0] + WING[1] / 2, EAST[0] + EAST[1] / 2 - WING[0] - WING[1] / 2, MID[2], MID[3]];
module roof_solids(g = 0, o = OV) {
    prism(WING[0], WING[1], WING[2], WING[3], EAVE, RISE_W, 1, o, g);
    prism(EAST[0], EAST[1], EAST[2], EAST[3], EAVE, RISE_W, 1, o, g);
    prism(MIDR[0], MIDR[1], MIDR[2], MIDR[3], EAVE, RISE_M, 0, o, g);
}
RT = 0.6;   // roof thickness
module roofs() {
    paint("roof") difference() {
        roof_solids(0);
        translate([0, 0, -f(RT)]) roof_solids(0);
    }
    rakes(WING, RISE_W);  rakes(EAST, RISE_W);
    // gable walls (pediments) under the rakes: both ends of the wing and of the east block
    paint("brick") for (g = [[WING, 0], [WING, 1], [EAST, 0], [EAST, 1]]) let (B = g[0])
        translate([f(B[0]), f(g[1] ? B[2] + B[3] - WT : B[2]), f(EAVE)]) rotate([90, 0, 0]) translate([0, 0, -f(WT)])
            linear_extrude(f(WT)) polygon([[0, 0], [f(B[1]), 0], [f(B[1] / 2), f(RISE_W * B[1] / 2 - 0.3)]]);
    // horizontal pediment cornice across the gable ends (B-2337 front elevation)
    paint("trim") for (g = [[WING, 0], [WING, 1], [EAST, 0], [EAST, 1]]) let (B = g[0])
        bx(B[0] - 0.4, g[1] ? B[2] + B[3] - 0.2 : B[2] - 0.9, EAVE - RT - 0.75, B[1] + 0.8, 1.1, 0.7);
    // boxed eaves (fascia) along the long sides, and paired brackets (B-2337, 1919 photo)
    paint("trim") {
        for (B = [WING, EAST]) for (s = [0, 1]) bx(s ? B[0] + B[1] : B[0] - OV, B[2] - OV, EAVE - RISE_W * OV - 0.7, OV, B[3] + 2 * OV, 0.7);
        for (s = [0, 1]) bx(MIDR[0], s ? MID[2] + MID[3] : MID[2] - OV, EAVE - RISE_M * OV - 0.7, MIDR[1], OV, 0.7);
        for (B = [WING, EAST]) for (s = [0, 1]) for (y = [B[2] + 3 : 7.5 : B[2] + B[3] - 2]) for (d = [0, 1.2])
            translate([s ? f(B[0] + B[1]) : f(B[0]), f(y + d), f(EAVE - RISE_W * OV - 2.6)]) rotate([0, 0, s ? -90 : 90]) bracket(OV * 0.85, 1.9);
        for (s = [0, 1]) for (x = [MID[0] + 3 : 7 : MID[0] + MID[1] - 2]) for (d = [0, 1.2])
            translate([f(x + d), s ? f(MID[2] + MID[3]) : f(MID[2]), f(EAVE - RISE_M * OV - 2.6)]) rotate([0, 0, s ? 0 : 180]) bracket(OV * 0.85, 1.9);
        for (g = [[WING, 0], [WING, 1], [EAST, 0], [EAST, 1]]) let (B = g[0]) for (x = [B[0] + 1.5, B[0] + B[1] - 2.7]) for (d = [0, 1.2])
            translate([f(x + d), g[1] ? f(B[2] + B[3]) : f(B[2]), f(EAVE - 2.4)]) rotate([0, 0, g[1] ? 0 : 180]) bracket(1.2, 1.9);
    }
    // flat tar and gravel roofs (B-2337)
    paint("roof") for (F = FLATS) let (B = F[0]) bx(B[0] + WT, B[2] + WT, F[1] - 1.2, B[1] - 2 * WT, B[3] - 2 * WT, 0.4);
    // chimneys (ESTIMATE places; one on the east block shows in the 1919 photo)
    paint("chimney") for (c = [[40, 34, 43], [96, 40, 43], [13, 52, WEST_H + 4], [68, 47, 41.5]]) {
        bx(c[0] - 1, c[1] - 1.4, c[2] - 8, 2, 2.8, 8);
        bx(c[0] - 1.25, c[1] - 1.65, c[2] - 0.6, 2.5, 3.3, 0.6);
    }
}

// ---- baggage and express house (ICC photo #148, 1919; sizes from B-6039, 1945) ------------------
BG = [196, 48, YT - 47, 33];      // ESTIMATE place: 85 ft east of the depot, set back 14 ft (1940 shed plan)
module baggage() {
    x0 = BG[0];  l = BG[1];  y0 = BG[2];  w = BG[3];  hw = 12.0;  hr = 18.0;  ov = 3.2;
    difference() {
        paint("brick") bx(x0, y0, 0.5, l, w, hw - 0.5);
        bx(x0 + WT, y0 + WT, 0.8, l - 2 * WT, w - 2 * WT, hw);
        for (o = [[5, 3, 7.2], [14, 7.5, 9.0], [20.5, 2.5, 6.0], [29, 7.5, 9.0], [36, 2.5, 6.0], [43, 3, 7.2]])
            translate([f(x0 + o[0] - o[1] / 2), f(y0 + w - WT - 0.5), f(o[1] == 2.5 ? 3.5 : 0.8)]) cube([f(o[1]), f(WT + 1), f(o[2])]);
        for (o = [[8, 7.5, 9.0], [24, 2.5, 6.0], [38, 7.5, 9.0]])
            translate([f(x0 + o[0] - o[1] / 2), f(y0 - 0.5), f(o[1] == 2.5 ? 3.5 : 0.8)]) cube([f(o[1]), f(WT + 1), f(o[2])]);
    }
    paint("doors") for (o = [[5, 3, 7.2], [14, 7.5, 9.0], [29, 7.5, 9.0], [43, 3, 7.2]]) bx(x0 + o[0] - o[1] / 2, y0 + w - WT * 0.6, 0.8, o[1], 0.1, o[2]);
    paint("doors") for (o = [[8, 7.5, 9.0], [38, 7.5, 9.0]]) bx(x0 + o[0] - o[1] / 2, y0 + WT * 0.5, 0.8, o[1], 0.1, o[2]);
    paint("glass") for (o = [[20.5], [36]]) bx(x0 + o[0] - 1.25, y0 + w - WT * 0.6, 3.5, 2.5, 0.08, 6.0);
    paint("glass") bx(x0 + 24 - 1.25, y0 + WT * 0.5, 3.5, 2.5, 0.08, 6.0);
    paint("foundation") bx(x0, y0, 0, l, w, 0.5);
    // lettering on the track face: none here - "RAILWAY EXPRESS" (B-6039) dates from 1929; the express company's
    // sign in 1918-28 is not known (set BG_SIGN to letter it)
    if (BG_SIGN != "") paint("trim") translate([f(x0 + l / 2), f(y0 + w + 0.03), f(hw - 1.2)]) rotate([90, 0, 180])
        linear_extrude(f(0.1)) text(BG_SIGN, size = f(1.0), halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    if (SHOW_ROOF) {
        for (k = [0, 1]) let (gx = x0 + k * l / 2, gl = l / 2, rise = (hr - hw) / (gl / 2)) {
            paint("roof") difference() {
                hull() {
                    translate([f(gx - (k == 0 ? 1 : 0)), f(y0 - ov), f(hw)]) cube([f(gl + 1), f(w + 2 * ov), 0.01]);
                    translate([f(gx + gl / 2 - 0.05), f(y0 - ov), f(hr)]) cube([f(0.1), f(w + 2 * ov), 0.01]);
                }
                translate([0, 0, -f(0.5)]) hull() {
                    translate([f(gx - (k == 0 ? 1 : 0)), f(y0 - ov - 1), f(hw)]) cube([f(gl + 1), f(w + 2 * ov + 2), 0.01]);
                    translate([f(gx + gl / 2 - 0.05), f(y0 - ov - 1), f(hr)]) cube([f(0.1), f(w + 2 * ov + 2), 0.01]);
                }
            }
            for (yy = [y0, y0 + w - WT]) {                                      // gable walls with the round window
                difference() {
                    paint("brick") translate([f(gx), f(yy + WT), f(hw)]) rotate([90, 0, 0]) linear_extrude(f(WT))
                        polygon([[0, 0], [f(gl), 0], [f(gl / 2), f(hr - hw - 0.4)]]);
                    translate([f(gx + gl / 2), f(yy - 0.5), f(hw + 2.4)]) rotate([-90, 0, 0]) cylinder(d = f(2.6), h = f(WT + 1));
                }
                paint("glass") translate([f(gx + gl / 2), f(yy + WT / 2), f(hw + 2.4)]) rotate([-90, 0, 0]) cylinder(d = f(2.6), h = f(0.08));
                paint("trim") translate([f(gx + gl / 2), f(yy == y0 ? yy - 0.05 : yy + WT - 0.1), f(hw + 2.4)]) rotate([-90, 0, 0])
                    difference() { cylinder(d = f(3.3), h = f(0.15)); translate([0, 0, -1]) cylinder(d = f(2.6), h = f(1)); }
            }
            paint("trim") for (yy = [y0 - ov, y0 + w + ov - 0.3], s = [0, 1]) hull() {          // bargeboards
                translate([f(s ? gx + gl : gx), f(yy), f(hw - 0.5)]) cube([f(0.1), f(0.3), f(0.6)]);
                translate([f(gx + gl / 2 - 0.05), f(yy), f(hr - 0.5)]) cube([f(0.1), f(0.3), f(0.8)]);
            }
            paint("trim") for (yy = [y0 + w, y0], s = [0, 1]) translate([f(s ? gx + gl - 0.8 : gx + 0.5), f(yy), f(hw - 2.2)])
                rotate([0, 0, yy == y0 ? 180 : 0]) translate([0, 0, 0]) bracket(ov * 0.9, 2.0);          // brackets under the rakes
        }
    }
    paint("chimney") { bx(x0 + 2, y0 + w - 4, hw, 2, 2, 8.5); bx(x0 + 1.75, y0 + w - 4.25, hw + 8.0, 2.5, 2.5, 0.5); }
}

// ---- platform and the 1940 shelter shed --------------------------------------------
SHED_Y = YT + 24;            // centre line of canopy "A" (8 ft from the track centre line; distance to the building ESTIMATE)
SHED_X0 = -40;  SHED_N = 18;  SHED_SP = 14.83;   // 18 column spaces at 14'-10 (B-4832)
module platform() paint("platform") bx(SHED_X0 - 6, YT, -0.5, SHED_N * SHED_SP + 12, 28.5, 0.5);
module shelter_shed() {
    h = 10.5;  w = 12;  r = 2.5;      // eave height and ridge rise ESTIMATE from section A-A
    paint("trim") for (i = [0 : SHED_N]) let (x = SHED_X0 + i * SHED_SP) {
        bx(x - 0.3, SHED_Y - 0.3, 0, 0.6, 0.6, h + 0.6);                                           // steel post
        for (s = [-1, 1]) hull() { bx(x - 0.15, SHED_Y - 0.15, h - 3.2, 0.3, 0.3, 0.3);            // knee braces
                                   bx(x - 0.15, SHED_Y + s * 4.5 - 0.15, h, 0.3, 0.3, 0.3); }
    }
    paint("trim") bx(SHED_X0 - 1, SHED_Y - 0.3, h, SHED_N * SHED_SP + 2, 0.6, 0.8);                 // ridge beam
    paint("roof") for (s = [0, 1]) hull() {
        bx(SHED_X0 - 2, s ? SHED_Y + w / 2 - 0.1 : SHED_Y - w / 2, h, SHED_N * SHED_SP + 4, 0.1, 0.3);
        bx(SHED_X0 - 2, SHED_Y - 0.05, h + r, SHED_N * SHED_SP + 4, 0.1, 0.3);
    }
    // canopies B and C from the waiting-room doors out to canopy A (sheet 05), flat
    for (x = [64.67, 98.25]) {
        paint("roof") bx(x - 5.5, YT, h + 0.3, 11, SHED_Y - YT - 2, 0.4);
        paint("trim") for (s = [-1, 1]) bx(x + s * 4.7 - 0.3, SHED_Y - 7, 0, 0.6, 0.6, h + 0.3);
    }
}

module building() { walls(); if (SHOW_ROOF) roofs(); }
module portage() { building(); platform(); if (SHOW_SHED) shelter_shed(); if (SHOW_BAGGAGE) baggage(); }

// ---- print parts -------------------------------------------------------------------
BED = PRINTER == "GIGA" ? [780, 780, 980] : [240, 240, 240];
// name, box in feet [x0, y0, z0], [x1, y1, z1]; the part is cut into sections that fit the bed
PIECES = [
    ["building_walls", [-0.5, -0.5, 0],          [123.5, YT + 5, FLAT_H + 0.1]],
    ["building_roof",  [-0.5, -3, EAVE - 3],     [123.5, YT + 3, EAVE + 15]],
    ["baggage_house",  [BG[0] - 3.5, BG[2] - 3.5, 0], [BG[0] + BG[1] + 3.5, BG[2] + BG[3] + 3.5, 21]],
    ["platform",       [SHED_X0 - 6, YT, -0.5],  [SHED_X0 + SHED_N * SHED_SP + 6, YT + 28.5, 0]],
    ["shelter_shed",   [SHED_X0 - 2.5, YT, 0],   [SHED_X0 + SHED_N * SHED_SP + 2.5, SHED_Y + 6.5, 14]]
];
function piece(n) = [for (p = PIECES) if (p[0] == n) p][0];
function ncut(p) = [for (d = [0 : 2]) max(1, ceil(f(p[2][d] - p[1][d]) / BED[d]))];
function sections(p) = ncut(p)[0] * ncut(p)[1] * ncut(p)[2];
module piece_geom(n) {
    if (n == "building_walls") walls();
    else if (n == "building_roof") roofs();
    else if (n == "baggage_house") baggage();
    else if (n == "platform") platform();
    else if (n == "shelter_shed") shelter_shed();
}
module print_piece(n, k) {
    p = piece(n);  c = ncut(p);
    i = k % c[0];  j = floor(k / c[0]) % c[1];  l = floor(k / (c[0] * c[1]));
    L = [for (d = [0 : 2]) (p[2][d] - p[1][d]) / c[d]];
    lo = [p[1][0] + i * L[0], p[1][1] + j * L[1], p[1][2] + l * L[2]];
    translate([-f(lo[0]), -f(lo[1]), -f(lo[2])]) intersection() { piece_geom(n); bx(lo[0], lo[1], lo[2], L[0], L[1], L[2]); }
}

if (LIST) for (p = PIECES) echo(str("PART|", p[0], "|", sections(p)));
else if (SHOW == "all") portage();
else if (SHOW == "building") building();
else if (len([for (p = PIECES) if (p[0] == SHOW) 1]) > 0) print_piece(SHOW, TILE);
