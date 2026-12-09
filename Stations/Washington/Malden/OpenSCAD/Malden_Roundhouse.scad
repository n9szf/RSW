// =====================================================================
//  MILWAUKEE ROAD - MALDEN, WASH. EIGHT-STALL ROUNDHOUSE, 85 FT TURNTABLE AND BOILER HOUSE (1909)
//  Columbia Division engine terminal. Wood frame roundhouse. Burned 23 Sep 1915, rebuilt and
//  reopened 20 Jan 1916; closed Dec 1926 when engines began to run through (milwelectric.org
//  Malden tour, Allen Miller). Gone; the turntable pit foundations remain (2016 photo).
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL from photos and one track-map excerpt.
//
//  KNOWN
//   - 8 stalls, 85 ft turntable (milwelectric; Spokesman-Review 2021; track map excerpt
//     "ENGINE HO. 8 Tracks Each 154.5' Long", "85' Turntable", boiler house and office beside it,
//     oil tanks, sand house, coal platform, ash pit, two turntable leads).
//   - Photo about 1910 (No. 2088 on the table, No. 2050 in a stall): drop-siding walls, double
//     hinged doors with glazed upper panels, a band of transom sash over the doors across the whole
//     door wall, one smoke jack per stall, a tall single stack behind; the roof rises from the door
//     wall toward the outer wall (seen from track level). Pit wall with the circle rail at the bottom.
//   - Fire photos 1915: plain drop-siding end wall with a small lean-to room and a square stack.
//  ESTIMATE (no plan found)
//   - Stall angle 9 degrees; door wall at 100 ft, outer wall at 197 ft from the turntable centre
//     (85/2 + 154.5 ft track); wall 22 ft at the doors rising to 27 ft at the outer wall.
//   - Doors 13 x 16 ft; windows; pits 70 ft x 4 ft x 3.5 ft; jacks; boiler house 38 x 24 ft with
//     a 60 ft steel stack; pit depth 4.5 ft; lead bearings; all colours (Milwaukee standard
//     light gray body, dark gray trim, as in the other RSW station models).
//
//  Coordinates: FEET, origin = turntable centre, x along the main line (east), y north, z = 0 grade.
//  Bearings are compass-style in this local frame (0 = +y, 90 = +x).
//  Rail top is 0.95 ft above grade. Pits go below grade: cut the layout board.
//  Uses the shared depot builder ../../../_common/rsw_depot.scad for SCALE, ft(), paint().
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all" | "roundhouse" | "stall" (with STALL = 1..8) | "boiler" | "turntable" | "bridge" |
//        "pit" | "tracks"   (assembled views)
//        kit parts, laid out for printing and cut to BED (SECTION as in the depot file):
//        "kit_stall" (walls, doors and transoms of stall STALL, no floor), "kit_roof" (roof of stall
//        STALL with its smoke jack), "kit_pit", "kit_bridge", "kit_boiler", "kit_boiler_roof".
//  PAINT works as in the other station files.
// =====================================================================
SCALE   = 29;
PART    = "all";
STALL   = 1;
SECTION = 0;
BED     = 240;
// extra colours, set before the include so PAINTS below can use them
COL_CONC = "#B3AEA2"; COL_RAIL = "#5A4A40"; COL_TIES = "#4A3A2C";
COL_BALL = "#77736B"; COL_FLOOR = "#4F4B46"; COL_GROUND = "#6A6354";
include <../../../_common/rsw_depot.scad>
FLOOR = 0;

OPEN_DOORS = [3, 6];      // stalls drawn with their doors swung open
SITE  = false;            // true adds a cinder yard pad ("ground") for renders
TT_BEARING = 220;         // turntable bridge heading (lined up with stall 5)

PAINTS = [["walls", COL_BODY], ["trim", COL_TRIM], ["roof", COL_ROOF], ["glass", COL_GLASS],
          ["doors", COL_DOOR], ["foundation", COL_FOUND], ["sash", COL_SASH], ["brick", COL_BRICK],
          ["concrete", COL_CONC], ["rail", COL_RAIL], ["ties", COL_TIES], ["ballast", COL_BALL],
          ["floor", COL_FLOOR], ["ground", COL_GROUND], ["iron", "#2B2B2B"]];

// ---- plan (feet) ----
N     = 8;      STEP = 9;             // stalls, stall angle (estimate)
B1    = 184;                          // bearing of stall 1; stall 8 = 247 (fan to the south-west, as on the track map)
RIN   = 100;    ROUT = 197;  RDEEP = ROUT - RIN;   // door wall and outer wall radius (estimate from 154.5 ft tracks)
PIN   = 22;     POUT = 27;            // wall plate at the door wall and at the outer wall (estimate)
OV    = 1.5;                          // roof overhang
FOUND_H = 1.5;                        // concrete sill wall above grade
DOOR_W = 13;    DOOR_H = 16;          // stall door opening (estimate)
TR_H  = 4;                            // transom sash band over the doors
PIT_L = 70;     PIT_W = 4;   PIT_D = 3.5;  PIT_IN = 12;  // pit length, inside width, depth, start inside the door
TT_LEN = 85;    TT_R = 43.5; TT_D = 4.5;                // turntable (85 ft known; pit depth estimate)
LEADS = [272, 290];  LEAD_L = 120;    // two leads off the west side (track map), length drawn
GAUGE = 4.92;   RAIL_Z = 0.5;  RAIL_H = 0.45;
H = STEP / 2;

function brg(i) = B1 + (i - 1) * STEP;
function pl(r) = PIN + (POUT - PIN) * (r - RIN) / RDEEP;          // wall plate at radius r
function P(r, s) = [r * cos(H), s * r * sin(H)];                  // stall corner, s = +1 / -1 side (stall frame)
module at_brg(b) rotate([0, 0, 90 - b]) children();               // +x of children points along bearing b
module fpoly(pts, z0, h) translate([0, 0, ft(z0)]) linear_extrude(ft(h)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
module fcyl(r, z0, h, fn = 120) translate([0, 0, ft(z0)]) cylinder(r = ft(r), h = ft(h), $fn = fn);

// box along a wall line A -> B (2D, feet); top goes from za at A to zb at B; t thick, centred on the line
module wall_seg(A, B, z0, za, zb, t) {
    d = B - A; L = norm(d);
    translate([ft(A[0]), ft(A[1]), 0]) rotate([0, 0, atan2(d[1], d[0])]) hull() {
        translate([0, -ft(t / 2), ft(z0)]) cube([0.01, ft(t), ft(za - z0)]);
        translate([ft(L) - 0.01, -ft(t / 2), ft(z0)]) cube([0.01, ft(t), ft(zb - z0)]);
    }
}
// place a child drawn in the x-z plane at fraction s of A -> B, on the RIGHT face of the travel
module on_seg(A, B, s, t) {
    d = B - A; Q = A + s * d;
    translate([ft(Q[0]), ft(Q[1]), 0]) rotate([0, 0, atan2(d[1], d[0])]) translate([0, -ft(t / 2) - 0.02, 0]) rotate([90, 0, 0]) children();
}

// ---- track ----------------------------------------------------------------------
module track(x0, x1, ties = true, ballast = true) {
    if (ties) paint("ties") for (x = [x0 + 0.6 : 2 : x1 - 0.3]) fbox(x, -4.25, 0, 0.6, 8.5, RAIL_Z);
    if (ties && ballast) paint("ballast") fbox(x0, -5.5, 0, x1 - x0, 11, 0.32);
    paint("rail") for (s = [-1, 1]) fbox(x0, s * GAUGE / 2 - 0.15, RAIL_Z, x1 - x0, 0.3, RAIL_H);
}

// ---- one stall in its own frame: +x out along the stall track, +y = side s = +1 ----------------
// walls(): everything that stands on the floor (sill, walls, door wall, doors, posts) - the kit part
module stall_walls(i) {
    Wi = P(RIN, 1); Ei = P(RIN, -1); Wo = P(ROUT, 1); Eo = P(ROUT, -1);
    xi = RIN * cos(H); wdoor = 2 * RIN * sin(H);
    paint("foundation") {
        wall_seg(Eo, Wo, 0, FOUND_H, FOUND_H, 1.2);
        if (i == 1) wall_seg(Wo, Wi, 0, FOUND_H, FOUND_H, 1.2);
        if (i == N) wall_seg(Ei, Eo, 0, FOUND_H, FOUND_H, 1.2);
    }
    // outer wall: drop siding, two windows
    paint("walls") wall_seg(Eo, Wo, FOUND_H, POUT, POUT, 0.6);
    for (s = [0.3, 0.7]) on_seg(Eo, Wo, s, 0.6) window(4, 8, 8);
    // end walls on the end stalls, windows every 14 ft
    if (i == 1) { paint("walls") wall_seg(Wo, Wi, FOUND_H, POUT, PIN, 0.6);
                  for (k = [0 : 6]) on_seg(Wo, Wi, (k + 0.5) / 7, 0.6) window(4, 8, 8); }
    if (i == N) { paint("walls") wall_seg(Ei, Eo, FOUND_H, PIN, POUT, 0.6);
                  for (k = [0 : 6]) on_seg(Ei, Eo, (k + 0.5) / 7, 0.6) window(4, 8, 8); }
    // door wall: posts, transom band of sash over the doors, siding above
    dpost = (wdoor - DOOR_W) / 2;
    paint("trim") for (s = [1, -1]) translate([ft(xi - 0.6), s > 0 ? ft(wdoor / 2 - dpost) : -ft(wdoor / 2), 0]) cube([ft(1.2), ft(dpost), ft(PIN)]);
    paint("trim") wall_seg(Wi, Ei, DOOR_H, DOOR_H + 0.7, DOOR_H + 0.7, 1.0);                  // door head
    paint("glass") wall_seg(P(RIN, 1) - [0.1, 0], P(RIN, -1) - [0.1, 0], DOOR_H + 0.7, DOOR_H + 0.7 + TR_H, DOOR_H + 0.7 + TR_H, 0.3);
    paint("sash") {
        for (k = [0 : 6]) on_seg(Wi, Ei, k / 6, 0.7) translate([-ft(0.2), ft(DOOR_H + 0.7), 0]) cube([ft(0.4), ft(TR_H), ft(0.1)]);
        wall_seg(Wi, Ei, DOOR_H + 0.7 + TR_H / 2 - 0.1, DOOR_H + 0.9 + TR_H / 2, DOOR_H + 0.9 + TR_H / 2, 0.7);
    }
    paint("walls") wall_seg(Wi, Ei, DOOR_H + 0.7 + TR_H, PIN, PIN, 0.6);
    // doors (closed or swung open), glazed upper panels, battens and a brace
    open = PART != "kit_stall" && len([for (o = OPEN_DOORS) if (o == i) 1]) > 0;   // kit doors print closed
    for (s = [1, -1]) translate([ft(xi - 0.6), ft(s * DOOR_W / 2), 0]) rotate([0, 0, open ? -s * 100 : 0]) {
        paint("doors") translate([-ft(0.3), s > 0 ? -ft(DOOR_W / 2) : 0, 0]) cube([ft(0.3), ft(DOOR_W / 2), ft(DOOR_H)]);
        paint("glass") translate([-ft(0.34), s > 0 ? -ft(DOOR_W / 2) + ft(0.7) : ft(0.7), ft(10.5)]) cube([ft(0.05), ft(DOOR_W / 2 - 1.4), ft(4)]);
        paint("trim") translate([-ft(0.4), s > 0 ? -ft(DOOR_W / 2) : 0, 0]) {
            for (z = [0.3, 7.5, 10]) translate([0, 0, ft(z)]) cube([ft(0.12), ft(DOOR_W / 2), ft(0.5)]);
            hull() { translate([0, ft(0.2), ft(0.9)]) cube([ft(0.1), ft(0.5), ft(0.5)]);
                     translate([0, ft(DOOR_W / 2 - 0.7), ft(7.0)]) cube([ft(0.1), ft(0.5), ft(0.5)]); }
        }
    }
    // interior posts on the stall line (shared with the next stall)
    if (i < N) paint("trim") for (r = [RIN + 24, RIN + 48, RIN + 72])
        translate([ft(P(r, -1)[0]) - ft(0.42), ft(P(r, -1)[1]) - ft(0.42), 0]) cube([ft(0.83), ft(0.83), ft(pl(r))]);
}
RJ = RIN + PIT_IN + PIT_L - 10;       // smoke jack over the stack of an engine headed in
module stall_roof(i) {
    paint("roof") hull() for (r = [RIN - OV, ROUT + OV], s = [1, -1]) {
        q = P(r, s); e = (i == 1 && s > 0) || (i == N && s < 0) ? s * 1 : 0;
        translate([ft(q[0]), ft(q[1] + e), ft(pl(r) + 0.2)]) cube([0.02, 0.02, ft(0.6)]);
    }
    paint("trim") wall_seg(P(RIN - OV, 1), P(RIN - OV, -1), pl(RIN - OV) - 0.6, pl(RIN - OV) + 0.25, pl(RIN - OV) + 0.25, 0.3);   // fascia
    paint("iron") {
        fbox(RJ * cos(H) - 2.5, -2, pl(RJ) - 3, 5, 4, 3.8);
        translate([ft(RJ * cos(H)), 0, ft(pl(RJ))]) cylinder(r = ft(1.1), h = ft(5), $fn = 24);
        translate([ft(RJ * cos(H)), 0, ft(pl(RJ) + 5)]) cylinder(r1 = ft(1.1), r2 = ft(1.8), h = ft(0.8), $fn = 24);
        translate([ft(RJ * cos(H)), 0, ft(pl(RJ) + 5.8)]) cylinder(r = ft(1.8), h = ft(0.3), $fn = 24);
    }
}
module stall_floor(i) {
    Wi = P(RIN, 1); Ei = P(RIN, -1); Wo = P(ROUT, 1); Eo = P(ROUT, -1);
    xi = RIN * cos(H);
    paint("floor") difference() {
        fpoly([Wi, Wo, Eo, Ei], -0.5, 0.5);
        fbox(xi + PIT_IN - 1, -PIT_W / 2 - 1, -1, PIT_L + 2, PIT_W + 2, 2);
    }
    paint("concrete") difference() {
        fbox(xi + PIT_IN - 1, -PIT_W / 2 - 1, -PIT_D - 0.5, PIT_L + 2, PIT_W + 2, PIT_D + 0.5);
        fbox(xi + PIT_IN, -PIT_W / 2, -PIT_D, PIT_L, PIT_W, PIT_D + 1);
    }
    track(xi - 1, xi + PIT_IN, true, false);
    paint("ties") for (s = [-1, 1]) fbox(xi + PIT_IN - 1, s * GAUGE / 2 - 0.4, 0, PIT_L + 2, 0.8, RAIL_Z);
    paint("rail") for (s = [-1, 1]) fbox(xi + PIT_IN, s * GAUGE / 2 - 0.15, RAIL_Z, ROUT * cos(H) - xi - PIT_IN - 6, 0.3, RAIL_H);
    paint("ties") fbox(ROUT * cos(H) - 5, -3, 0, 1, 6, 2.5);                                    // bumper block
}
module stall(i) { stall_floor(i); stall_walls(i); stall_roof(i); }
module stall_at(i) at_brg(brg(i)) stall(i);

// ---- boiler house and roundhouse office beside the door wall, east of stall 8 (track map) ----------
BH = [38, 24, 16];                     // length, width, wall height (estimate)
BH_AT = [10, -132];                     // its south-west corner, turntable frame (estimate)
module boiler_house(roof_on = true, stack = true) translate([ft(BH_AT[0]), ft(BH_AT[1]), 0]) {
    depot(blocks = [[0, BH[0], 0, BH[1], BH[2], roof_on ? 0.4 : 0, roof_on ? 1 : 5, 1.5, 0]],
          doors  = [[8, 1, 8, 10, 1], [30, 1, 3.5, 7.5, 0]],
          wins   = [[16, 1, 3, 5, 6], [23, 1, 3, 5, 6], [16, 0, 3, 5, 6], [26, 0, 3, 5, 6], [12, 3, 3, 5, 6]]);
    if (stack) paint("iron") translate([ft(10), ft(BH[1] / 2), 0]) {        // steel stack and guys (kit: use a tube)
        cylinder(r = ft(1.6), h = ft(62), $fn = 32);
        for (a = [0, 120, 240]) hull() {
            translate([0, 0, ft(55)]) sphere(r = ft(0.12), $fn = 6);
            translate([ft(18) * cos(a), ft(18) * sin(a), ft(BH[2] + 2)]) sphere(r = ft(0.12), $fn = 6);
        }
    }
}

// ---- turntable pit and bridge -----------------------------------------------------------
module pit() {
    paint("concrete") difference() {
        fcyl(TT_R + 1.5, -TT_D - 0.5, TT_D + 0.5);
        fcyl(TT_R, -TT_D, TT_D + 1);
    }
    paint("ballast") fcyl(TT_R, -TT_D, 0.3);
    paint("concrete") fbox(-3.75, -3.75, -TT_D, 7.5, 7.5, 1.5);                              // centre pier
    paint("rail") translate([0, 0, ft(-TT_D + 0.3)]) rotate_extrude($fn = 160)               // circle rail on the bottom
        translate([ft(TT_LEN / 2 - 1.5) - ft(0.15), 0]) square([ft(0.3), ft(RAIL_H)]);
}
module bridge() at_brg(TT_BEARING) bridge_local();
module bridge_local() {         // along +x, centred on the pivot
    zt = 0.05; gd = 3.2;
    paint("iron") for (s = [-1, 1]) {
        fbox(-TT_LEN / 2, s * 3.25 - 0.08, zt - gd, TT_LEN, 0.16, gd);
        for (z = [zt - gd, zt - 0.2]) fbox(-TT_LEN / 2, s * 3.25 - 0.6, z, TT_LEN, 1.2, 0.2);
        for (x = [-TT_LEN / 2 + 3 : 6 : TT_LEN / 2 - 2]) fbox(x, s * 3.25 - 0.55, zt - gd, 0.15, 1.1, gd);
    }
    paint("ties") for (x = [-TT_LEN / 2 + 0.4 : 1.6 : TT_LEN / 2 - 0.3]) fbox(x, -6, zt, 0.6, 12, RAIL_Z - zt);   // plank deck (photo)
    paint("ties") fbox(-TT_LEN / 2, -6, RAIL_Z - 0.05, TT_LEN, 12, 0.05);
    paint("rail") for (s = [-1, 1]) fbox(-TT_LEN / 2, s * GAUGE / 2 - 0.15, RAIL_Z, TT_LEN, 0.3, RAIL_H);
    paint("iron") {
        for (e = [-1, 1]) fbox(e * (TT_LEN / 2 - 1.5) - 1.5, -4.2, -TT_D + 0.3 + RAIL_H, 3, 8.4, zt - gd + TT_D - 0.3 - RAIL_H);   // end trucks
        fbox(-2.5, -2.5, -TT_D + 1.5, 5, 5, zt - gd + TT_D - 1.5);                                                         // centre bearing
    }
}

// ---- approach and lead tracks ---------------------------------------------------------------
module tracks() {
    for (i = [1 : N]) at_brg(brg(i)) track(TT_R + 0.6, RIN * cos(H) - 1);
    for (b = LEADS) at_brg(b) track(TT_R + 0.6, TT_R + LEAD_L);
}
module site() paint("ground") difference() {
    fcyl(ROUT + 45, -6.5, 6.5, 180);
    fcyl(TT_R + 1.4, -7, 8);
    for (i = [1 : N]) at_brg(brg(i)) fbox(RIN * cos(H) + PIT_IN - 0.9, -PIT_W / 2 - 0.9, -7, PIT_L + 1.8, PIT_W + 1.8, 8);
}

// ---- kit -------------------------------------------------------------------------------------
module tiles(ex, ey, ez = 0) {          // ez > 0: also cut into layers when taller than the bed
    nx = max(1, ceil(ft(ex) / BED));  ny = max(1, ceil(ft(ey) / BED));  nz = ez > 0 ? max(1, ceil(ft(ez) / BED)) : 1;
    echo(str(PART, " ", STALL, ": ", nx * ny * nz, " piece(s), ", round(ft(ex)), " x ", round(ft(ey)), " mm overall",
             nz > 1 ? str(", cut into ", nz, " layers") : ""));
    for (i = [0 : nx - 1], j = [0 : ny - 1], l = [0 : nz - 1]) {
        k = l * nx * ny + j * nx + i + 1;
        zc = nz > 1 ? ft(ez / nz) : 2000;
        if (SECTION == 0 || SECTION == k)
            translate(SECTION == 0 ? [i * 8 + l * (ft(ex) + 20), j * 8, -l * zc] : [-ft(i * ex / nx), -ft(j * ey / ny), -l * zc])
                intersection() {
                    children();
                    translate([ft(i * ex / nx), ft(j * ey / ny), nz > 1 ? l * zc - (l == 0 ? 1 : 0) : -1]) cube([ft(ex / nx), ft(ey / ny), nz > 1 ? zc + (l == 0 ? 1 : 0) : 2000]);
                }
    }
}
SX0 = RIN * cos(H) - OV - 2;  SXL = ROUT + OV + 2 - SX0;  SY = ROUT * sin(H) + 3;   // stall frame box
module kit() {
    if (PART == "kit_stall") tiles(SXL, 2 * SY, POUT + 0.5) translate([-ft(SX0), ft(SY), 0]) stall_walls(STALL);
    // the roof prints as it sits (a sloped slab with its jack); turn it over in the slicer if preferred
    if (PART == "kit_roof") tiles(SXL, 2 * SY) translate([-ft(SX0), ft(SY), 0]) stall_roof(STALL);
    if (PART == "kit_pit") tiles(2 * TT_R + 3, 2 * TT_R + 3) translate([ft(TT_R + 1.5), ft(TT_R + 1.5), ft(TT_D + 0.5)]) pit();
    if (PART == "kit_bridge") tiles(TT_LEN, 12) translate([ft(TT_LEN / 2), ft(6), ft(3.15)])
        intersection() { bridge_local(); fbox(-TT_LEN / 2, -7, -3.15, TT_LEN, 14, 5); }     // without the end trucks and bearing (they stand in the pit)
    if (PART == "kit_boiler") tiles(BH[0] + 4, BH[1] + 4) translate([ft(2 - BH_AT[0]), ft(2 - BH_AT[1]), 0]) boiler_house(false, false);
    if (PART == "kit_boiler_roof") tiles(BH[0] + 4, BH[1] + 4) translate([ft(2), ft(2), -ft(BH[2] - 0.6)])
        roof(0, BH[0], 0, BH[1], BH[2], 0.4, 1, 1.5);
}

if (PART == "all" || PART == "roundhouse") { for (i = [1 : N]) stall_at(i); boiler_house(); }
if (PART == "stall") stall(STALL);
if (PART == "boiler") boiler_house();
if (PART == "all" || PART == "turntable" || PART == "pit") pit();
if (PART == "all" || PART == "turntable" || PART == "bridge") bridge();
if (PART == "all" || PART == "tracks") tracks();
if (SITE) site();
if (len(PART) > 4 && PART[0] == "k" && PART[1] == "i" && PART[2] == "t") kit();
echo(str("Malden roundhouse at 1:", SCALE, ": stall depth ", round(ft(RDEEP)), " mm, turntable pit ",
         round(ft(2 * TT_R + 3)), " mm across, bridge ", round(ft(TT_LEN)), " mm"));
