// =====================================================================
//  MILWAUKEE ROAD - SOUTH CLE ELUM, WASH. EIGHT-STALL ROUNDHOUSE AND TURNTABLE (1909-10)
//  Coast Division engine terminal. Wood frame roundhouse on concrete foundations, with a
//  concrete-lined turntable pit. Roundhouse taken down soon after 1927; turntable removed
//  after 1927. Only the foundations remain (NRHP 03000305 resources 9a, 16, 17).
//  Rib Side Works, 28 Nov 2026. FIRST SHAPE MODEL for review - not cut into print sections.
//
//  FROM THE FOUNDATIONS (NRHP 03000305 inventory pp. 13-17, survey of the remains; read through
//  a summary of the PDF, so check against the PDF itself - TDQ):
//    roundhouse 8 stalls, stall tracks at 8 degree steps, footprint 92 ft deep (SE to NW);
//    8 inspection pits 72 ft long, 4 ft wide inside; foundation walls 2 ft 4 in thick,
//    2 ft and 37 in above the floor; wood-frame boiler room on four concrete pads at the
//    far (outer) west end of stall 1.
//    turntable pit radius 43 ft at grade, 39 ft at the bottom: the wall drops 3 ft 3 in to a
//    4 ft ledge, then 2 ft more to the floor; no solid floor; centre pier 7 ft 5 in square,
//    17 in high. Leads enter at bearings 262 (west) and 44 (north-east).
//    From the depot's SW corner: roundhouse point 350 ft at 155 deg, turntable 530 ft at
//    147 deg. That puts the roundhouse point about 190 ft NW of the turntable centre,
//    which is taken here as the outer wall (so the door wall is about 98 ft out).
//  ESTIMATE (no drawing or photo found yet): inner and outer radii (98 / 190 ft), wall and
//    roof heights, the shed roof, door size, windows, smoke jacks, siding, boiler room size
//    and stack, the 85 ft bridge (Armstrong push type), colours. The 1925 Sanborn map and the
//    1927 ICC valuation notes should settle these - TDQ.
//
//  Coordinates: FEET, origin = turntable centre, x EAST, y NORTH, z = 0 grade.
//  Rail top is 0.95 ft above grade everywhere. Pits go below grade: cut the layout board.
//  Uses the shared depot builder ../../../_common/rsw_depot.scad for SCALE, ft(), paint().
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all" | "roundhouse" | "stall" (with STALL = 1..8) | "boiler" | "turntable" |
//        "bridge" | "pit" | "tracks".   PAINT works as in the other station files.
// =====================================================================
SCALE = 29;
// extra colours, set before the include so PAINTS below can use them; (estimate: RSW default light gray body, dark gray trim)
COL_CONC = "#B3AEA2"; COL_RAIL = "#5A4A40"; COL_TIES = "#4A3A2C";
COL_BALL = "#77736B"; COL_FLOOR = "#4F4B46"; COL_GROUND = "#6A6354";
include <../../../_common/rsw_depot.scad>
FLOOR = 0;

PART  = "all";
STALL = 1;
OPEN_DOORS = [];          // stalls drawn with their doors swung open, e.g. [3, 6]
SITE  = false;            // true adds a cinder yard pad ("ground") for renders
TT_BEARING = 308;         // turntable bridge heading (308 = lined up with stall 4)

PAINTS = [["walls", COL_BODY], ["trim", COL_TRIM], ["roof", COL_ROOF], ["glass", COL_GLASS],
          ["doors", COL_DOOR], ["foundation", COL_FOUND], ["sash", COL_SASH], ["brick", COL_BRICK],
          ["concrete", COL_CONC], ["rail", COL_RAIL], ["ties", COL_TIES], ["ballast", COL_BALL],
          ["floor", COL_FLOOR], ["ground", COL_GROUND]];

// ---- plan (feet) ----
N     = 8;      STEP = 8;            // stalls and stall angle (NRHP)
B1    = 284;                          // bearing of stall 1 (west end); stall 8 = 340 (estimate, centred on 312)
RIN   = 98;     RDEEP = 92;  ROUT = RIN + RDEEP;   // door wall and outer wall radius at the stall corners
PIN   = 20;     POUT = 15;            // wall plate at the door wall and the outer wall (estimate)
OV    = 1.5;                          // roof overhang
FOUND_T = 2.33; FOUND_H = 37 / 12;    // concrete foundation wall
DOOR_W = 12;    DOOR_H = 16;          // stall door opening (estimate)
PIT_L = 72;     PIT_W = 4;   PIT_D = 3.5;  PIT_IN = 9;   // pit length, inside width, depth (estimate), start inside the door
TT_R  = 43;     TT_RB = 39;  TT_D1 = 3.25; TT_D2 = 2;    // turntable pit (NRHP)
TT_LEN = 85;                          // bridge length (estimate)
LEADS = [262, 44];  LEAD_L = 120;     // lead tracks (NRHP bearings), length drawn
GAUGE = 4.92;                         // rail centre to centre
RAIL_Z = 0.5;   RAIL_H = 0.45;        // rail sits on ties 0 - 0.5 ft
H = STEP / 2;

function brg(i) = B1 + (i - 1) * STEP;
function pl(r) = PIN + (POUT - PIN) * (r - RIN) / RDEEP;          // wall plate at radius r
function P(r, s) = [r * cos(H), s * r * sin(H)];                  // stall corner, s = +1 west, -1 east (stall frame)
module at_brg(b) rotate([0, 0, 90 - b]) children();               // +x of children points along bearing b
module fpoly(pts, z0, h) translate([0, 0, ft(z0)]) linear_extrude(ft(h)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
module fcyl(r, z0, h, fn = 120) translate([0, 0, ft(z0)]) cylinder(r = ft(r), h = ft(h), $fn = fn);

// box along a wall line A -> B (2D, feet), outside on the RIGHT of the direction of travel;
// top goes from za at A to zb at B. t = thickness, centred on the line.
module wall_seg(A, B, z0, za, zb, t) {
    d = B - A; L = norm(d);
    translate([ft(A[0]), ft(A[1]), 0]) rotate([0, 0, atan2(d[1], d[0])]) hull() {
        translate([0, -ft(t / 2), ft(z0)]) cube([0.01, ft(t), ft(za - z0)]);
        translate([ft(L) - 0.01, -ft(t / 2), ft(z0)]) cube([0.01, ft(t), ft(zb - z0)]);
    }
}
// place a child drawn in the x-z plane (x along the wall, z up, +z outward) at fraction s of A -> B
module on_seg(A, B, s, t) {
    d = B - A; Q = A + s * d;
    translate([ft(Q[0]), ft(Q[1]), 0]) rotate([0, 0, atan2(d[1], d[0])]) translate([0, -ft(t / 2) - 0.02, 0]) rotate([90, 0, 0]) children();
}

// ---- track ------------------------------------------------------------------
// straight track along +x from x0 to x1 (stall or lead frame); ties = false for rails only
module track(x0, x1, ties = true, ballast = true) {
    if (ties) paint("ties") for (x = [x0 + 0.6 : 2 : x1 - 0.3]) fbox(x, -4.25, 0, 0.6, 8.5, RAIL_Z);
    if (ties && ballast) paint("ballast") fbox(x0, -5.5, 0, x1 - x0, 11, 0.32);
    paint("rail") for (s = [-1, 1]) fbox(x0, s * GAUGE / 2 - 0.15, RAIL_Z, x1 - x0, 0.3, RAIL_H);
}

// ---- one stall (drawn in its own frame: +x out along the stall track) ------------
module stall(i) {
    Wi = P(RIN, 1); Ei = P(RIN, -1); Wo = P(ROUT, 1); Eo = P(ROUT, -1);
    xi = RIN * cos(H); xo = ROUT * cos(H); wdoor = 2 * RIN * sin(H);
    // floor (cinders on fill) with the inspection pit
    paint("floor") difference() {
        fpoly([Wi, Wo, Eo, Ei], -0.5, 0.5);
        fbox(xi + PIT_IN - 1, -PIT_W / 2 - 1, -1, PIT_L + 2, PIT_W + 2, 2);
    }
    paint("concrete") difference() {
        fbox(xi + PIT_IN - 1, -PIT_W / 2 - 1, -PIT_D - 0.5, PIT_L + 2, PIT_W + 2, PIT_D + 0.5);
        fbox(xi + PIT_IN, -PIT_W / 2, -PIT_D, PIT_L, PIT_W, PIT_D + 1);
    }
    // stall track: ties from the door to the pit, rails on timber stringers over the pit walls
    track(xi - 1, xi + PIT_IN, true, false);
    paint("ties") for (s = [-1, 1]) fbox(xi + PIT_IN - 1, s * GAUGE / 2 - 0.4, 0, PIT_L + 2, 0.8, RAIL_Z);
    paint("rail") for (s = [-1, 1]) fbox(xi + PIT_IN, s * GAUGE / 2 - 0.15, RAIL_Z, PIT_L + 4, 0.3, RAIL_H);
    paint("ties") fbox(xi + PIT_IN + PIT_L + 3, -3, 0, 1, 6, 2.5);                       // bumper block

    // foundations: outer wall full length; side walls only on the end stalls; piers at the door posts
    paint("concrete") {
        wall_seg(Eo, Wo, -0.5, FOUND_H, FOUND_H, FOUND_T);
        if (i == 1) wall_seg(Wo, Wi, -0.5, FOUND_H, FOUND_H, FOUND_T);
        if (i == N) wall_seg(Ei, Eo, -0.5, FOUND_H, FOUND_H, FOUND_T);
        for (s = [1, -1]) translate([ft(P(RIN, s)[0]) - ft(1), ft(P(RIN, s)[1]) - ft(1), -ft(0.5)]) cube([ft(2), ft(2), ft(2.5)]);
    }
    // outer wall: siding above the foundation, two windows
    paint("walls") wall_seg(Eo, Wo, FOUND_H, POUT, POUT, 0.6);
    for (s = [0.3, 0.7]) on_seg(Eo, Wo, s, 0.6) window(4.5, 8, 5.5);
    // end walls (stall 1 west, stall 8 east) with windows; stall 1 leaves room for the boiler room
    if (i == 1) {
        paint("walls") wall_seg(Wo, Wi, FOUND_H, POUT, PIN, 0.6);
        for (k = [2 : 6]) on_seg(Wo, Wi, (k + 0.5) / 7, 0.6) window(4, 7, 5.5);
    }
    if (i == N) {
        paint("walls") wall_seg(Ei, Eo, FOUND_H, PIN, POUT, 0.6);
        for (k = [0 : 6]) on_seg(Ei, Eo, (k + 0.5) / 7, 0.6) window(4, 7, 5.5);
    }
    // door wall: corner posts, header with siding above the doors, doors (closed or swung open)
    dpost = (wdoor - DOOR_W) / 2;
    paint("trim") for (s = [1, -1]) translate([ft(xi - 0.5), s > 0 ? ft(wdoor / 2 - dpost) : -ft(wdoor / 2), 0]) cube([ft(1), ft(dpost), ft(PIN)]);
    paint("walls") wall_seg(Wi, Ei, DOOR_H + 0.6, PIN, PIN, 0.6);
    paint("trim") wall_seg(Wi, Ei, DOOR_H, DOOR_H + 0.6, DOOR_H + 0.6, 0.9);            // door head
    open = len([for (o = OPEN_DOORS) if (o == i) 1]) > 0;
    for (s = [1, -1]) translate([ft(xi - 0.5), ft(s * DOOR_W / 2), 0]) rotate([0, 0, open ? -s * 100 : 0]) {
        // leaf drawn from its hinge toward the stall centreline, outside face at -x
        paint("doors") translate([-ft(0.3), s > 0 ? -ft(DOOR_W / 2) : 0, 0]) cube([ft(0.3), ft(DOOR_W / 2), ft(DOOR_H)]);
        paint("glass") translate([-ft(0.34), s > 0 ? -ft(DOOR_W / 2) + ft(0.7) : ft(0.7), ft(10.5)]) cube([ft(0.05), ft(DOOR_W / 2 - 1.4), ft(3.8)]);
        paint("trim") translate([-ft(0.4), s > 0 ? -ft(DOOR_W / 2) : 0, 0]) {                 // battens and braces
            for (z = [0.3, 7.5, 14.8]) translate([0, 0, ft(z)]) cube([ft(0.12), ft(DOOR_W / 2), ft(0.6)]);
            hull() { translate([0, ft(0.2), ft(0.9)]) cube([ft(0.1), ft(0.5), ft(0.5)]);
                     translate([0, ft(DOOR_W / 2 - 0.7), ft(7.0)]) cube([ft(0.1), ft(0.5), ft(0.5)]); }
        }
    }
    // interior posts on the east stall line (shared with the next stall)
    if (i < N) paint("trim") for (r = [RIN + 23, RIN + 46, RIN + 69])
        translate([ft(P(r, -1)[0]) - ft(0.42), ft(P(r, -1)[1]) - ft(0.42), 0]) cube([ft(0.83), ft(0.83), ft(pl(r))]);
    // shed roof sloping down to the outer wall
    paint("roof") hull() for (r = [RIN - OV, ROUT + OV], s = [1, -1]) {
        q = P(r, s); e = (i == 1 && s > 0) || (i == N && s < 0) ? s * 1 : 0;   // end overhang on the end stalls
        translate([ft(q[0]), ft(q[1] + e), ft(pl(r) + 0.2)]) cube([0.02, 0.02, ft(0.6)]);
    }
    paint("trim") wall_seg(P(RIN - OV, 1), P(RIN - OV, -1), pl(RIN - OV) - 0.6, pl(RIN - OV) + 0.25, pl(RIN - OV) + 0.25, 0.3);   // fascia
    // smoke jack over the engine's stack (engines headed in), with a short pipe through the roof
    rj = RIN + PIT_IN + PIT_L - 8;
    paint("trim") {
        fbox(rj * cos(H) - 3, -2, pl(rj) - 3.5, 6, 4, 4.2);
        translate([ft(rj * cos(H)), 0, ft(pl(rj))]) cylinder(r = ft(1.1), h = ft(6.5), $fn = 24);
        translate([ft(rj * cos(H)), 0, ft(pl(rj) + 6.5)]) cylinder(r1 = ft(1.1), r2 = ft(1.7), h = ft(0.8), $fn = 24);
    }
}
module stall_at(i) at_brg(brg(i)) stall(i);

// ---- boiler room on the outer west corner of stall 1 ---------------------------
BR_L = 24; BR_W = 18;      // estimate, from the four pads
module boiler_room() at_brg(brg(1)) {
    A = P(ROUT - BR_L, 1); B = P(ROUT, 1);
    translate([ft(A[0]), ft(A[1]), 0]) rotate([0, 0, H]) {                // x out along the wall to the outer corner, +y outward (west)
        translate([0, ft(FOUND_T / 2), 0]) {
            depot(blocks = [[0, BR_L, 0, BR_W, 13, 0.5, 1, 1, 0]],
                  doors  = [[BR_L - 6, 1, 5, 8, 1]],
                  wins   = [[7, 1, 3, 4, 4], [9, 3, 3, 4, 4]]);
            paint("concrete") for (x = [1.5, BR_L - 1.5], y = [1.5, BR_W - 1.5]) fbox(x - 1.5, y - 1.5, -0.5, 3, 3, 1.2);
            paint("trim") translate([ft(BR_L / 2), ft(BR_W / 2), 0]) cylinder(r = ft(1.3), h = ft(48), $fn = 24);   // steel stack
            paint("trim") for (a = [0, 120, 240]) hull() {                                                          // guy wires
                translate([ft(BR_L / 2), ft(BR_W / 2), ft(44)]) sphere(r = ft(0.12), $fn = 6);
                translate([ft(BR_L / 2) + ft(11) * cos(a), ft(BR_W / 2) + ft(11) * sin(a), ft(20)]) sphere(r = ft(0.12), $fn = 6);
            }
        }
    }
}

// ---- turntable pit and bridge -----------------------------------------------------
module pit() {
    paint("concrete") difference() {
        fcyl(TT_R + 1.5, -TT_D1 - TT_D2 - 0.5, TT_D1 + TT_D2 + 0.5);
        fcyl(TT_R, -TT_D1, TT_D1 + 1);
        fcyl(TT_RB, -TT_D1 - TT_D2 - 1, TT_D1 + TT_D2 + 2);        // no floor slab
    }
    paint("ballast") fcyl(TT_RB, -TT_D1 - TT_D2 - 0.5, 0.5);                                 // earth and cinders, no slab
    paint("concrete") fbox(-3.71, -3.71, -TT_D1 - TT_D2, 7.42, 7.42, 17 / 12);               // centre pier
    paint("rail") translate([0, 0, ft(-TT_D1)]) rotate_extrude($fn = 160)                     // circle rail on the ledge
        translate([ft(TT_R - 2) - ft(0.15), 0]) square([ft(0.3), ft(RAIL_H)]);
}
module bridge() at_brg(TT_BEARING) {
    zt = 0.05; gd = 2.65;                                   // girder top and depth
    paint("trim") for (s = [-1, 1]) {                       // two deck girders (I section)
        fbox(-TT_LEN / 2, s * 3.25 - 0.08, zt - gd, TT_LEN, 0.16, gd);
        for (z = [zt - gd, zt - 0.2]) fbox(-TT_LEN / 2, s * 3.25 - 0.6, z, TT_LEN, 1.2, 0.2);
        for (x = [-TT_LEN / 2 + 3 : 6 : TT_LEN / 2 - 2]) fbox(x, s * 3.25 - 0.55, zt - gd, 0.15, 1.1, gd);   // stiffeners
    }
    paint("trim") for (x = [-TT_LEN / 2 + 1 : 10 : TT_LEN / 2]) hull() {                   // cross bracing
        fbox(x, -3.2, zt - gd + 0.2, 0.2, 0.2, 0.2); fbox(x + 5, 3.0, zt - 0.4, 0.2, 0.2, 0.2); }
    paint("ties") for (x = [-TT_LEN / 2 + 0.4 : 1.6 : TT_LEN / 2 - 0.3]) fbox(x, -5, zt, 0.6, 10, RAIL_Z - zt);
    paint("ties") for (s = [-1, 1]) fbox(-TT_LEN / 2, s * 4.6 - 0.4, RAIL_Z, TT_LEN, 0.8, 0.12);          // walkway planks
    paint("rail") for (s = [-1, 1]) fbox(-TT_LEN / 2, s * GAUGE / 2 - 0.15, RAIL_Z, TT_LEN, 0.3, RAIL_H);
    paint("trim") {
        for (e = [-1, 1]) fbox(e * (TT_LEN / 2 - 1.5) - 1.5, -4.2, -TT_D1 + RAIL_H, 3, 8.4, zt - gd + TT_D1 - RAIL_H);   // end trucks
        fbox(-2.5, -2.5, -TT_D1 - TT_D2 + 17 / 12, 5, 5, zt - gd + TT_D1 + TT_D2 - 17 / 12);                       // centre bearing
    }
    // Armstrong push bars at both ends (estimate)
    paint("ties") for (e = [-1, 1]) for (s = [-1, 1]) translate([ft(e * (TT_LEN / 2 - 2)), ft(s * 5), ft(RAIL_Z)])
        rotate([0, 0, e > 0 ? (s > 0 ? 35 : -35) : (s > 0 ? 145 : -145)]) translate([0, -ft(0.25), ft(2.6)]) cube([ft(13), ft(0.5), ft(0.5)]);
    paint("ties") for (e = [-1, 1]) for (s = [-1, 1]) fbox(e * (TT_LEN / 2 - 2) - 0.3, s * 5 - 0.3, RAIL_Z, 0.6, 0.6, 3.2);
}

// ---- approach and lead tracks ----------------------------------------------------------
module tracks() {
    for (i = [1 : N]) at_brg(brg(i)) track(TT_R + 0.6, RIN * cos(H) - 1);
    for (b = LEADS) at_brg(b) track(TT_R + 0.6, TT_R + LEAD_L);
}

// ---- yard pad for renders ------------------------------------------------------------------
module site() paint("ground") difference() {
    fcyl(ROUT + 40, -6.5, 6.5, 180);
    fcyl(TT_R + 1.4, -7, 8);
    for (i = [1 : N]) at_brg(brg(i)) fbox(RIN * cos(H) + PIT_IN - 0.9, -PIT_W / 2 - 0.9, -7, PIT_L + 1.8, PIT_W + 1.8, 8);
}

if (PART == "all" || PART == "roundhouse") { for (i = [1 : N]) stall_at(i); boiler_room(); }
if (PART == "stall") stall(STALL);
if (PART == "boiler") boiler_room();
if (PART == "all" || PART == "turntable" || PART == "pit") pit();
if (PART == "all" || PART == "turntable" || PART == "bridge") bridge();
if (PART == "all" || PART == "tracks") tracks();
if (SITE) site();
