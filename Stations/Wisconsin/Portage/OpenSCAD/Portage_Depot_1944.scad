// =====================================================================
//  MILWAUKEE ROAD (C.M. St.P. & P.) - PORTAGE, WIS. PASSENGER DEPOT AS REMODELLED IN 1944,
//  WITH THE 1940 SHELTER SHED AND THE BAGGAGE AND EXPRESS HOUSE
//  Rib Side Works, 8 Dec 2026 (thread ST-03).  HAND-BUILT - not made by the depot generator.
//  Rev 2 (9 Dec): interior from the 1955 floor plan (SHOW_INTERIOR; for the headset and renders, not printing).
//  Rev 1 (8 Dec): first full shape.
//
//  SOURCES (Milwaukee Public Library, MilwRoad 9328, private - in copyright:
//   RSW / reference / Stations / Wisconsin / Portage / MPL drawings half size):
//   B-5618 to B-5625, B-5658 to B-5660 "Alteration and Remodeling to Passenger Depot",
//    Chicago, May 15 1944, AFE 60440 (A. O. Lagerstrom, architect; R. J. Middleton):
//    second floor, roof and the stair hall taken off, outside walls cut 1'-3 above the old second
//    floor line and capped with new concrete coping; the hotel wing cut back and closed with a new
//    13 in brick wall; raised brick block with a 9'-1 glass-brick window and soldier course over the
//    ticket office (B-5623 north elevation); flat front ticket bay with a triple window; arched window
//    heads replaced with flat steel lintels; a 12 1/2 in strip of corrugated transite along the
//    walls at the window heads; new 47'-0 x 6'-0 flat canopy (B-5660); three entrances with U-shaped
//    concrete steps (B-5618); canopies to the 1940 shelter shed removed (B-5624).
//   J-1189d.4, Office of Division Engineer, La Crosse, Nov 28 1955 (rev Dec 1 1976): first floor plan
//    of the remodelled station, overall 139'-6, with the dimension strings used for the walls and
//    openings here.
//   B-6039 "Baggage Room at Portage", June 25 1945: 48'-0 x 33'-0 brick, twin gables to the track,
//    walls 12'-0, ridges 18'-0, round gable windows, bracketed rakes, RAILWAY EXPRESS (the same
//    building as ICC photo #148, 1919). The sheet also shows a PROPOSED flat roof (dashed):
//    BAGGAGE_FLAT = true draws that instead.
//   B-4832/4833, May 6 1940: shelter shed for the eastbound main track (kept in 1944).
//
//  KNOWN: lengths 28'-4 (yardmaster's block, set back 9 ft from the track face), 26'-5 (west part,
//   set back 5 ft), 55'-6 (old wing and middle, 41'-7 deep after the wing was cut back), 29'-4 (east
//   block, 36'-1 deep, with a 2 ft projection 19'-3 long where the stair hall stood).
//  ESTIMATE: coping heights (16'-3 main, 14'-5 west part and yardmaster's block, scaled from B-5623),
//   raised block depth 12 ft, window sizes, yardmaster's and west-part openings, chimney, colours,
//   baggage house position (scaled from the 1940 shed plan), platform.
//
//  x along the track (same as Portage_Depot_1918.scad: x = 0 the west wall of the 26'-5 west part);
//  y = YT the track face of the main block, the track side is +y; z = 0 the platform.  Feet.
//  SCALE: 29 G, 48 O, 87 HO (set by the _G / _O / _HO files).
//  SHOW: "all", "building", or a print part name.  LIST = true echoes the print parts.
//  SHOW_SHED (1940 shed, default on), SHOW_BAGGAGE (baggage and express house, default on),
//  BAGGAGE_FLAT (the 1945 proposed flat roof), SHOW_ROOF, SHOW_INTERIOR (rooms, ticket counter, benches; off for printing).
// =====================================================================
SCALE = 29;
// paints not in the shared library are declared before the include so PAINTS (re-declared below) can see them
COL_GBLK  = "#9FB7BC";   // glass brick
COL_TRAN  = "#8E8F8A";   // corrugated transite strip
COL_FLOOR = "#B49A72";   // ESTIMATE tan floor (asphalt tile / terrazzo)
COL_PLAST = "#E6DCC4";   // ESTIMATE cream plaster walls and ceilings
COL_WOOD  = "#8A5A33";   // ESTIMATE oak benches, counter, doors inside
COL_LAMP  = "#FFF4D6";   // ceiling fixtures (make_glb makes "lamp" glow)
include <../../../_common/rsw_depot.scad>

COL_BRICK = "#8A4433";   // brick to match (B-5623 "new 13 in brick exterior wall to match present")
COL_STONE = "#BDB6A6";   // concrete coping, stone sills
COL_TRIM  = "#3B4A3E";   // ESTIMATE dark green sash, canopy fascia
COL_SASH  = COL_TRIM;
COL_ROOF  = "#3A3836";   // tar and gravel
COL_DOOR  = "#5A3B24";   // ESTIMATE oak doors
COL_FOUND = "#9E9A92";
COL_PLAT  = "#7A5A48";   // brick platform
COL_GLASS = "#BFD6E0";  // Tom 18 Dec 2026: clear, see-through glass
PAINTS = [["walls", COL_BRICK], ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM],
          ["roof", COL_ROOF], ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT],
          ["chimney", COL_BRICK], ["sash", COL_SASH], ["glassbrick", COL_GBLK], ["transite", COL_TRAN],
          ["floor", COL_FLOOR], ["plaster", COL_PLAST], ["wood", COL_WOOD], ["lamp", COL_LAMP]];

SHOW         = "all";
LIST         = false;
PRINTER      = "P1S";
TILE         = 0;
SHOW_SHED    = true;
SHOW_BAGGAGE = true;
BAGGAGE_FLAT = false;
SHOW_ROOF    = true;
SHOW_INTERIOR = false;
SHOW_CEILING  = true;      // turn off to look down into the rooms     // rooms from the 1955 floor plan J-1189d.4 (for the headset and renders, not for printing)

$fn = 24;
FLOOR = 1.3;
WT = 1.1;
YT = 67.75;
H_MAIN = 16.25;                  // top of coping, main block (FLOOR + 13'-6 + 1'-3 + coping)
H_LOW  = 14.4;                   // ESTIMATE west part and yardmaster's block
H_RAISE = 23.9;                  // raised block over the ticket office (B-5623, scaled)

// blocks [x0, len, y0, wid, height]
YM    = [-28.33, 28.33, YT - 35.17, 26.17, H_LOW];
WEST  = [0,      26.42, YT - 31.5,  26.5,  H_LOW];
M1    = [26.42,  55.41, YT - 41.6,  41.6,  H_MAIN];
M2    = [81.83,  29.34, YT - 36.1,  36.1,  H_MAIN];
EPR   = [111.17, 2.0,   YT - 27.67, 19.25, H_MAIN];
RAISE = [80.05,  14.4,  YT - 12,    12.33, H_RAISE];
BAYB  = [81.83,  10.84, YT,         4.0,   10.0];
BLK = [YM, WEST, M1, M2, EPR, RAISE, BAYB];

function f(v) = ft(v);
module bx(x, y, z, l, w, h) fbox(x, y, z, l, w, h);

// openings [u, side, w, h, sill, kind, block]   side 0 town, 1 track, 2 west end, 3 east end
//  kind 0 window, 1 single door, 2 double door, 3 triple window, 4 glass brick
WS = 3.3;  WH = 6.9;             // window sill and height (B-5623, scaled)
DH = 7.0;                        // door height under the transom
OPEN = [
    // track face
    [-25.9, 1, 2.33, WH, WS, 0, 0], [-19.5, 1, 5.17, WH, WS, 3, 0], [-15.4, 1, 3.0, DH, FLOOR, 1, 0], [-9.83, 1, 3.0, WH, WS, 0, 0],
    [5.33, 1, 6.0, DH, FLOOR, 2, 1], [11.42, 1, 3.0, WH, WS, 0, 1], [20.42, 1, 3.0, WH, WS, 0, 1],
    [31.58, 1, 3.33, WH, WS, 0, 2], [41.33, 1, 3.33, WH, WS, 0, 2], [51.08, 1, 3.5, DH, FLOOR, 1, 2],
    [60.75, 1, 3.33, WH, WS, 0, 2], [70.0, 1, 6.17, DH, FLOOR, 2, 2], [78.33, 1, 3.33, WH, WS, 0, 2],
    [87.25, 1, 8.17, WH, WS, 3, 6],
    [94.83, 1, 3.33, WH, WS, 0, 3], [105.6, 1, 6.17, DH, FLOOR, 2, 3],
    [87.25, 1, 9.08, 3.3, 17.0, 4, 5],
    // town face
    [-22, 0, 3.0, WH, WS, 0, 0], [-8, 0, 3.0, WH, WS, 0, 0], [8, 0, 3.0, WH, WS, 0, 1], [19, 0, 3.0, WH, WS, 0, 1],
    for (x = [33.5, 45.33]) [x, 0, 3.33, WH, WS, 0, 2], [53.33, 0, 3.0, WH, WS, 0, 2],
    for (x = [59.17, 63.67, 69.42, 74.83]) [x, 0, 3.67, WH, WS, 0, 2],
    [86.17, 0, 3.33, WH, WS, 0, 3], [96.0, 0, 3.33, WH, WS, 0, 3], [105.67, 0, 3.0, WH, WS, 0, 3],
    // ends
    [YT - 17.75, 2, 3.33, WH, WS, 0, 0], [YT - 22.42, 2, 3.0, DH, FLOOR, 1, 0], [YT - 29.25, 2, 3.33, WH, WS, 0, 0],
    [YT - 4.17, 3, 3.5, WH, WS, 0, 3], [YT - 32.0, 3, 3.33, WH, WS, 0, 3], [YT - 18.05, 3, 11.75, WH, WS, 3, 4]
];
module onf(B, u, side) {
    if (side == 0) translate([f(u), f(B[2]), 0]) rotate([90, 0, 0]) children();
    if (side == 1) translate([f(u), f(B[2] + B[3]), 0]) rotate([90, 0, 180]) children();
    if (side == 2) translate([f(B[0]), f(u), 0]) rotate([90, 0, -90]) children();
    if (side == 3) translate([f(B[0] + B[1]), f(u), 0]) rotate([90, 0, 90]) children();
}
module cut(o) translate([-f(o[2]) / 2, f(o[4]), -f(WT + 0.5)]) cube([f(o[2]), f(o[3] + (o[5] == 1 || o[5] == 2 ? 1.6 : 0)), f(WT + 1)]);
module fill(o) {
    w = o[2];  h = o[3];  s = o[4];  k = o[5];  d = -f(WT * 0.6);
    if (k == 4) {                                                       // glass brick panel, 8 in blocks
        paint("glassbrick") translate([-f(w) / 2, f(s), d]) cube([f(w), f(h), f(0.12)]);
        paint("stone") for (i = [0 : round(w / 0.667)]) translate([-f(w) / 2 + f(i * w / round(w / 0.667)) - f(0.03), f(s), d + f(0.12)]) cube([f(0.06), f(h), f(0.04)]);
        paint("stone") for (j = [0 : round(h / 0.667)]) translate([-f(w) / 2, f(s + j * h / round(h / 0.667)) - f(0.03), d + f(0.12)]) cube([f(w), f(0.06), f(0.04)]);
        paint("stone") translate([-f(w + 0.8) / 2, f(s - 0.4), 0]) cube([f(w + 0.8), f(0.4), f(0.35)]);
    } else if (k == 1 || k == 2) {
        paint("doors") translate([-f(w) / 2, f(s), d]) cube([f(w), f(h), f(0.12)]);
        paint("glass") for (i = [0 : k - 1]) translate([-f(w) / 2 + f(i * w / k + 0.45), f(s + 3.4), d + f(0.12)]) cube([f(w / k - 0.9), f(3.0), f(0.05)]);
        paint("trim") translate([-f(w) / 2, f(s + h), d]) cube([f(w), f(0.35), f(0.18)]);
        paint("glass") translate([-f(w) / 2 + f(0.2), f(s + h + 0.35), d]) cube([f(w - 0.4), f(1.1), f(0.08)]);   // transom
        if (k == 2) paint("trim") translate([-f(0.06), f(s), d + f(0.12)]) cube([f(0.12), f(h), f(0.1)]);
    } else {
        n = k == 3 ? 3 : 1;
        paint("glass") translate([-f(w) / 2, f(s), d]) cube([f(w), f(h), f(0.08)]);
        paint("sash") for (i = [0 : n - 1]) let (x0 = -w / 2 + i * w / n) translate([0, 0, d + f(0.08)]) {
            translate([f(x0), f(s + h / 2 - 0.1)]) cube([f(w / n), f(0.2), f(0.15)]);                          // meeting rail
            for (j = [1, 2]) translate([f(x0), f(s + j * h / 6)]) cube([f(w / n), f(0.07), f(0.12)]);           // horizontal bars
            for (j = [4, 5]) translate([f(x0), f(s + j * h / 6)]) cube([f(w / n), f(0.07), f(0.12)]);
            if (i > 0) translate([f(x0 - 0.15), f(s)]) cube([f(0.3), f(h), f(0.2)]);                              // mullion
        }
        paint("stone") translate([-f(w + 0.6) / 2, f(s - 0.35), 0]) cube([f(w + 0.6), f(0.35), f(0.35)]);         // sill
        paint("trim") translate([-f(w + 0.4) / 2, f(s + h), 0]) cube([f(w + 0.4), f(0.3), f(0.12)]);              // flat steel lintel
    }
}
module shellb(B) difference() {
    bx(B[0], B[2], 0.5, B[1], B[3], B[4] - 0.5);
    bx(B[0] + WT, B[2] + WT, FLOOR, B[1] - 2 * WT, B[3] - 2 * WT, B[4]);
}
module walls() {
    difference() {
        union() {
            paint("brick") for (B = [YM, WEST, M1, M2, EPR]) shellb(B);
            paint("brick") bx(RAISE[0], RAISE[2], H_MAIN - 1.5, RAISE[1], RAISE[3], H_RAISE - H_MAIN + 1);   // raised block above the roof
            paint("brick") bx(BAYB[0], BAYB[2] - 0.1, 0.5, BAYB[1], BAYB[3] + 0.1, BAYB[4] - 0.5);           // flat front ticket bay
            paint("foundation") for (B = [YM, WEST, M1, M2, EPR, BAYB]) bx(B[0], B[2], 0, B[1], B[3], 0.5);
        }
        // open joints between the blocks
        bx(M1[0] + WT, M2[2] + WT, FLOOR, M1[1] + M2[1] - 2 * WT, M2[3] - 2 * WT, H_MAIN);
        bx(WEST[0] + WEST[1] - WT - 0.1, WEST[2] + WT, FLOOR, WT + 0.3, WEST[3] - 2 * WT, 10);
        bx(YM[0] + YM[1] - WT - 0.1, WEST[2] + WT, FLOOR, WT + 0.3, YM[3] - 6, 9);
        bx(M2[0] + M2[1] - WT - 0.1, EPR[2] + WT, FLOOR, WT + 2.2, EPR[3] - 2 * WT, 10);
        bx(BAYB[0] + WT, YT - WT - 0.1, FLOOR, BAYB[1] - 2 * WT, BAYB[3] + 0.1, 8.6);
        bx(RAISE[0] + WT, RAISE[2] + WT, H_MAIN - 2, RAISE[1] - 2 * WT, RAISE[3] - 2 * WT, 10);
        for (o = OPEN) onf(BLK[o[6]], o[0], o[1]) cut(o);
    }
    for (o = OPEN) onf(BLK[o[6]], o[0], o[1]) fill(o);
    // concrete coping on every parapet (B-5660)
    paint("stone") for (B = [YM, WEST, M1, M2, EPR, RAISE, BAYB]) difference() {
        bx(B[0] - 0.25, B[2] - 0.25, B[4] - 0.5, B[1] + 0.5, B[3] + 0.5, 0.5);
        if (B != BAYB) bx(B[0] + WT, B[2] + WT, B[4] - 1, B[1] - 2 * WT, B[3] - 2 * WT, 2);
    }
    // soldier course below the coping and over the glass brick of the raised block (B-5623)
    paint("brick") for (z = [H_RAISE - 3.3, 20.7]) difference() {
        bx(RAISE[0] - 0.1, RAISE[2] - 0.1, z, RAISE[1] + 0.2, RAISE[3] + 0.2, 0.7);
        bx(RAISE[0] + 0.5, RAISE[2] + 0.5, z - 1, RAISE[1] - 1, RAISE[3] - 1, 3);
    }
    // corrugated transite strip at the window heads, all round except under the canopy (B-5623, B-5660)
    paint("transite") for (B = [YM, WEST, M1, M2, EPR]) difference() {
        bx(B[0] - 0.12, B[2] - 0.12, 10.25, B[1] + 0.24, B[3] + 0.24, 1.04);
        bx(B[0] + 0.3, B[2] + 0.3, 9, B[1] - 0.6, B[3] - 0.6, 4);
        bx(CAN_X0, YT - 1, 9, CAN_L, 3, 4);
    }
    paint("stone") for (B = [YM, WEST, M1, M2, EPR]) difference() {       // water table
        bx(B[0] - 0.2, B[2] - 0.2, 0.5, B[1] + 0.4, B[3] + 0.4, 0.5);
        bx(B[0] + 0.3, B[2] + 0.3, 0, B[1] - 0.6, B[3] - 0.6, 2);
    }
    canopy();
    entrance_steps();
    paint("chimney") { bx(24.2, YT - 19.5, H_MAIN - 2, 2.2, 3.2, 14.1); bx(23.95, YT - 19.75, H_MAIN + 11.6, 2.7, 3.7, 0.6); }
}
// flat tar and gravel roofs, lift-off panels inside the parapets
module roofs() paint("roof") for (B = [YM, WEST, M1, M2, EPR, RAISE]) bx(B[0] + WT + 0.05, B[2] + WT + 0.05, B[4] - 1.4, B[1] - 2 * WT - 0.1, B[3] - 2 * WT - 0.1, 0.4);
// 47'-0 x 6'-0 flat canopy from the east end to the middle entrance (B-5660; position scaled from B-5623)
CAN_X0 = 64.4;  CAN_L = 47.0;  CAN_D = 6.0;
module canopy() {
    paint("trim") difference() {
        bx(CAN_X0, YT, 10.1, CAN_L, CAN_D, 1.25);                          // 1'-3 fascia all round
        bx(CAN_X0 + 0.25, YT, 10.0, CAN_L - 0.5, CAN_D - 0.25, 0.9);
    }
    if (SHOW_ROOF) paint("roof") bx(CAN_X0 + 0.25, YT, 11.0, CAN_L - 0.5, CAN_D - 0.25, 0.2);
    paint("stone") bx(CAN_X0 + 0.25, YT, 10.2, CAN_L - 0.5, CAN_D - 0.25, 0.12);   // asbestos wallboard soffit
}
// U-shaped concrete steps at the three main entrances (B-5618 detail), 10'-0 x 6'-0, two risers
module entrance_steps() paint("stone") for (x = [51.08, 70.0, 105.6]) {
    bx(x - 5, YT, 0, 10, 6, FLOOR / 2);
    bx(x - 3.6, YT, FLOOR / 2, 7.2, 4.6, FLOOR / 2);
}

// ---- baggage and express house (B-6039) ------------------------------------------------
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
    // RAILWAY EXPRESS lettering on the track face (B-6039)
    paint("trim") translate([f(x0 + l / 2), f(y0 + w + 0.03), f(hw - 1.2)]) rotate([90, 0, 180])
        linear_extrude(f(0.1)) text("RAILWAY   EXPRESS", size = f(1.0), halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    if (SHOW_ROOF) {
        if (BAGGAGE_FLAT) {                                                // the 1945 proposal: flat roof, 12 in metal coping
            paint("roof") bx(x0 + WT, y0 + WT, hw - 0.4, l - 2 * WT, w - 2 * WT, 0.3);
            paint("trim") difference() { bx(x0 - 0.2, y0 - 0.2, hw, l + 0.4, w + 0.4, 1.0); bx(x0 + 0.4, y0 + 0.4, hw - 1, l - 0.8, w - 0.8, 3); }
        } else for (k = [0, 1]) let (gx = x0 + k * l / 2, gl = l / 2, rise = (hr - hw) / (gl / 2)) {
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
SHED_Y = YT + 24;
SHED_X0 = -40;  SHED_N = 18;  SHED_SP = 14.83;
module platform() paint("platform") bx(SHED_X0 - 6, YT, -0.5, SHED_N * SHED_SP + 12, 28.5, 0.5);
module shelter_shed() {
    h = 10.5;  w = 12;  r = 2.5;
    paint("trim") for (i = [0 : SHED_N]) let (x = SHED_X0 + i * SHED_SP) {
        bx(x - 0.3, SHED_Y - 0.3, 0, 0.6, 0.6, h + 0.6);
        for (s = [-1, 1]) hull() { bx(x - 0.15, SHED_Y - 0.15, h - 3.2, 0.3, 0.3, 0.3); bx(x - 0.15, SHED_Y + s * 4.5 - 0.15, h, 0.3, 0.3, 0.3); }
    }
    paint("trim") bx(SHED_X0 - 1, SHED_Y - 0.3, h, SHED_N * SHED_SP + 2, 0.6, 0.8);
    paint("roof") for (s = [0, 1]) hull() {
        bx(SHED_X0 - 2, s ? SHED_Y + w / 2 - 0.1 : SHED_Y - w / 2, h, SHED_N * SHED_SP + 4, 0.1, 0.3);
        bx(SHED_X0 - 2, SHED_Y - 0.05, h + r, SHED_N * SHED_SP + 4, 0.1, 0.3);
    }
}


// ---- interior (rev 2, 9 Dec 2026, Tom: "Can you do an interior") ---------------------------------------
// Rooms from the first floor plan J-1189d.4 (Nov 28 1955, rev Dec 1 1976; the layout of the 1944 remodel).
// Positions are read off the plan in its own pixels (half-size copy shrunk to 1600 px wide, 9.2 px per foot,
// x = 0 at px 128 = the west end of the yardmaster's block, the track face at py 380) and turned into feet here.
// No interior photos found (9 Dec): finishes, bench and counter shapes ESTIMATE.
function PX(px) = (px - 128) / 9.2 - 28.33;     // plan px -> model x
function PY(py) = YT - (py - 380) / 9.2;         // plan py -> model y
CEIL_M = H_MAIN - 2.0;  CEIL_L = H_LOW - 2.0;   // ceilings, ESTIMATE
PT = 0.45;                                       // partition thickness (6 in frame and plaster)
// partitions [px0, py0, px1, py1] - each is one straight run; door gaps are left between runs
PARTS = [
    // ticket office and vestibules (east end)
    [1072, 380, 1072, 470], [1320, 380, 1320, 440], [1320, 440, 1340, 440], [1385, 440, 1408, 440],
    [985, 380, 985, 440], [985, 440, 1000, 440], [1055, 440, 1072, 440],
    // small office west of the middle vestibule
    [900, 440, 950, 440],
    // east wall of the big office space (old hotel wing), with the double doors to the waiting room
    [895, 380, 895, 462], [895, 520, 895, 645],
    // janitor, check locker, storage, phone booth, women's toilet, west side of the waiting room
    [995, 500, 995, 690], [900, 505, 995, 505], [900, 505, 900, 690], [948, 505, 948, 585], [900, 545, 995, 545],
    [900, 585, 995, 585], [900, 690, 995, 690],
    // men's toilet along the town wall
    [1020, 690, 1135, 690], [1135, 690, 1135, 735],
    // two offices on the town side of the big office space
    [640, 645, 700, 645], [740, 645, 895, 645], [750, 645, 750, 745], [855, 645, 855, 745],
    // west part: store room, storage, locker room, toilet
    [515, 430, 515, 600], [515, 625, 515, 640], [520, 515, 600, 515], [400, 590, 470, 590],
    // yardmaster's block: trainmaster, registry, general office, records, toilet
    [135, 520, 200, 520], [240, 520, 395, 520], [265, 420, 265, 500], [135, 555, 205, 555], [230, 555, 230, 640], [230, 600, 280, 600]
];
module partition(q) let (x0 = PX(min(q[0], q[2])), x1 = PX(max(q[0], q[2])), y0 = PY(max(q[1], q[3])), y1 = PY(min(q[1], q[3])),
                       ceil = min(q[0], q[2]) < 640 ? CEIL_L : CEIL_M)
    bx(x0 - (q[0] == q[2] ? PT / 2 : 0), y0 - (q[1] == q[3] ? PT / 2 : 0), FLOOR, max(x1 - x0, PT), max(y1 - y0, PT), ceil - FLOOR);
module interior() {
    paint("plaster") for (q = PARTS) partition(q);
    // floors and ceilings inside each block (the raised block over the ticket office stays open to its glass brick)
    for (B = [YM, WEST, M1, M2]) {
        c = B[4] == H_MAIN ? CEIL_M : CEIL_L;
        paint("floor") bx(B[0] + WT, B[2] + WT, FLOOR - 0.02, B[1] - 2 * WT, B[3] - 2 * WT, 0.06);
        if (SHOW_CEILING) paint("plaster") difference() {
            bx(B[0] + WT, B[2] + WT, c, B[1] - 2 * WT, B[3] - 2 * WT, 0.15);
            bx(RAISE[0] + WT, RAISE[2] + WT, c - 1, RAISE[1] - 2 * WT, RAISE[3] - 2 * WT, 3);
        }
    }
    paint("floor") bx(BAYB[0] + WT, YT - 0.1, FLOOR - 0.02, BAYB[1] - 2 * WT, BAYB[3] - WT + 0.1, 0.06);
    if (SHOW_CEILING) paint("plaster") bx(EPR[0] - WT, EPR[2] + WT, CEIL_M, EPR[1], EPR[3] - 2 * WT, 0.15);
    // inner face of the outside walls in plaster (brick shows only outside)
    paint("plaster") for (B = [YM, WEST, M1, M2]) let (c = B[4] == H_MAIN ? CEIL_M : CEIL_L) difference() {
        bx(B[0] + WT - 0.05, B[2] + WT - 0.05, FLOOR, B[1] - 2 * WT + 0.1, B[3] - 2 * WT + 0.1, c - FLOOR);
        bx(B[0] + WT, B[2] + WT, FLOOR - 1, B[1] - 2 * WT, B[3] - 2 * WT, c + 2);
        for (o = OPEN) if (BLK[o[6]] == B) onf(B, o[0], o[1]) cut(o);
        for (o = OPEN) if (o[6] == 4 || o[6] == 6) onf(BLK[o[6]], o[0], o[1]) cut(o);
        bx(M1[0] + WT - 1, M2[2] + WT, FLOOR - 1, M1[1] + M2[1], M2[3] - 2 * WT, c + 2);          // open joint M1-M2
        bx(BAYB[0] + WT, YT - 2, FLOOR - 1, BAYB[1] - 2 * WT, 3, 9);
        bx(EPR[0] - 2, EPR[2] + WT, FLOOR - 1, 4, EPR[3] - 2 * WT, 12);
        bx(WEST[0] + WEST[1] - 2, WEST[2] + WT, FLOOR - 1, 4, WEST[3] - 2 * WT, 10);
        bx(YM[0] + YM[1] - 2, WEST[2] + WT, FLOOR - 1, 4, YM[3] - 6, 9);
    }
    ticket_counter();
    benches();
    paint("wood") for (p = [[1135, 570], [1310, 570]]) bx(PX(p[0]) - 0.35, PY(p[1]) - 0.35, FLOOR, 0.7, 0.7, CEIL_M - FLOOR);   // 8x8 posts (plan)
    // ceiling fixtures: 300 W units in the waiting room, smaller elsewhere (plan notes), as round lamps
    paint("lamp") for (p = [[1150, 505], [1230, 505], [1310, 505], [1150, 640], [1230, 640], [1310, 640],     // waiting room, 6
                            [1200, 410], [1250, 410],                                                         // ticket office
                            [720, 450], [820, 450], [720, 560], [820, 560], [690, 700], [800, 700],          // office spaces
                            [450, 500], [560, 470], [560, 570], [200, 470], [330, 470], [310, 580], [180, 600],
                            [1360, 410], [1030, 410], [940, 410]])
        translate([f(PX(p[0])), f(PY(p[1])), f((p[0] < 640 ? CEIL_L : CEIL_M) - 0.5)]) cylinder(d = f(1.4), h = f(0.5));
}
// curved ticket counter across the waiting-room side of the ticket office (plan: bows south to about py 478),
// counter 3'-6 high with a glazed screen above to 7'-6 (ESTIMATE), three ticket windows
TC = [[1080, 445], [1140, 466], [1200, 476], [1260, 468], [1316, 445]];
module ticket_counter() {
    for (i = [0 : len(TC) - 2]) let (a = [PX(TC[i][0]), PY(TC[i][1])], b = [PX(TC[i + 1][0]), PY(TC[i + 1][1])]) {
        paint("wood") hull() { translate([f(a[0]), f(a[1]), f(FLOOR)]) cylinder(d = f(1.8), h = f(3.5)); translate([f(b[0]), f(b[1]), f(FLOOR)]) cylinder(d = f(1.8), h = f(3.5)); }
        paint("glass") hull() { translate([f(a[0]), f(a[1]), f(FLOOR + 3.5)]) cylinder(d = f(0.08), h = f(4.0)); translate([f(b[0]), f(b[1]), f(FLOOR + 3.5)]) cylinder(d = f(0.08), h = f(4.0)); }
        paint("wood") translate([f(a[0]), f(a[1]), f(FLOOR + 3.5)]) cylinder(d = f(0.3), h = f(4.0));                // mullion
    }
    paint("wood") hull() for (p = TC) translate([f(PX(p[0])), f(PY(p[1])), f(FLOOR + 7.5)]) cylinder(d = f(0.5), h = f(0.5));   // head rail
    paint("wood") for (i = [1 : 3]) let (p = TC[i]) translate([f(PX(p[0])), f(PY(p[1])), f(FLOOR + 3.5)]) cylinder(d = f(2.2), h = f(0.15));  // window shelves
}
// four double-sided benches running north-south in the waiting room (plan, px 1050-1370, py 495-655)
module benches() paint("wood") for (bxp = [1062, 1190, 1268, 1352]) {
    x = PX(bxp);  y0 = PY(655);  y1 = PY(495);
    bx(x - 1.9, y0, FLOOR, 3.8, y1 - y0, 0.6);              // base
    bx(x - 1.8, y0, FLOOR + 1.4, 3.6, y1 - y0, 0.25);       // seats
    bx(x - 0.12, y0, FLOOR + 1.6, 0.24, y1 - y0, 1.8);      // back between the two sides
    for (yy = [y0, y1 - 0.25]) bx(x - 1.9, yy, FLOOR, 3.8, 0.25, 2.3);   // ends
}

module building() { walls(); if (SHOW_ROOF) roofs(); if (SHOW_INTERIOR) interior(); }
module portage() { building(); platform(); if (SHOW_SHED) shelter_shed(); if (SHOW_BAGGAGE) baggage(); }

// ---- print parts -------------------------------------------------------------------
BED = PRINTER == "GIGA" ? [780, 780, 980] : [240, 240, 240];
PIECES = [
    ["depot_walls",   [-28.6, YT - 42, 0],    [113.5, YT + 6.3, H_RAISE + 0.1]],
    ["depot_roofs",   [-28.6, YT - 42, H_LOW - 1.5], [113.5, YT, H_RAISE]],
    ["baggage_house", [BG[0] - 3.5, BG[2] - 3.5, 0], [BG[0] + BG[1] + 3.5, BG[2] + BG[3] + 3.5, 21]],
    ["platform",      [SHED_X0 - 6, YT, -0.5], [SHED_X0 + SHED_N * SHED_SP + 6, YT + 28.5, 0]],
    ["shelter_shed",  [SHED_X0 - 2.5, SHED_Y - 6.5, 0], [SHED_X0 + SHED_N * SHED_SP + 2.5, SHED_Y + 6.5, 14]]
];
function piece(n) = [for (p = PIECES) if (p[0] == n) p][0];
function ncut(p) = [for (d = [0 : 2]) max(1, ceil(f(p[2][d] - p[1][d]) / BED[d]))];
function sections(p) = ncut(p)[0] * ncut(p)[1] * ncut(p)[2];
module piece_geom(n) {
    if (n == "depot_walls") walls();
    else if (n == "depot_roofs") roofs();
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
