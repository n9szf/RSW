// =====================================================================
//  MILWAUKEE ROAD - SOUTH CLE ELUM, WASH. EIGHT-STALL ROUNDHOUSE, BOILER ROOM AND 85 FT TURNTABLE
//  Coast Division engine terminal, built 1909-10 (C.M.&P.S. Ry.), wood frame on concrete.
//  Steam only: oil-fired from 1912, too short for the electrics after 1919-20, taken down soon
//  after 1927. Only the foundations and the turntable pit remain (NRHP 03000305 sites 16 and 17,
//  Iron Horse State Park interpretive trail).
//  Rib Side Works. First shape 28 Nov 2026; version 2, 9 Dec 2026: interior, removable roof,
//  cutaway, print kits for G, O and HO (make_roundhouse_kit.py).
//
//  FROM THE FOUNDATIONS (NRHP 03000305 pp. 16-17, survey of the remains):
//    8 stalls, stall tracks at 8 degree steps fanning NW; footprint 92 ft deep (SE to NW);
//    concrete pylons 1 ft 5 in square at the posts between stalls and round the outside;
//    8 inspection pits 72 ft long, 4 ft wide inside; pit walls 2 ft 4 in thick, a ledge 2 ft up
//    from the pit floor (bolts every 4 ft: the rail stringers) and the top 37 in up (floor level);
//    concrete floor between the pits; a concrete storage slab along the S side of stall 1;
//    wood-frame boiler room at the far W (outer) end of stall 1 on four pads;
//    a 2 ft square water box 16 ft 8 in in from the SE (door) end of stall 8.
//    Turntable pit radius 43 ft at grade, 39 ft at the floor: wall drops 3 ft 3 in to a 4 ft
//    ledge, then 2 ft more; earth floor; centre pier 7 ft 5 in square, 17 in high.
//    Leads enter at bearings 262 (W, from the cinder pit) and 44 (NE, the raised east lead).
//    85 ft turntable, turned by hand (HistoryLink 10642); installed 1909, used to 1927, sold 1937 to
//    the Green Bay & Western (trail sign No. 6).
//    From the depot SW corner: roundhouse 350 ft at 155 deg, turntable 530 ft at 147 deg, which puts
//    the NRHP roundhouse point ~190 ft NW of the turntable centre: taken as the outer wall.
//  FROM THE PHOTOS: 1925 view from the hill to the SE (CWU Krueger 421; same view c.1919-20 on milwelectric):
//    8 doors with square posts between, low door wall; roof rising outward to a continuous clerestory
//    sash band and a tall outer wall; plain board end wall with 1-2 windows; a low lean-to at the W end by
//    the doors; tall gabled boiler house behind the W end with two steel stacks.
//    Satellite (Esri WorldView-3, 1 Jun 2021): turntable centre 47.18195 N 120.95501 W; pit door ends
//    116-125 ft and outer ends 194-196 ft from the centre, on rays 284-340 deg.
//  ESTIMATES (no drawing found; MPL has none): door wall radius 108 ft, every height (door wall 18 ft,
//    clerestory 22-27 ft, outer wall 28 ft), door 12 x 15 ft, windows, smoke jacks, siding, boiler
//    room 24 x 18 ft and its stacks, lean-to 38 x 9 ft, the bridge, every interior fitting, colours.
//
//  Coordinates: FEET, origin = turntable centre, x EAST, y NORTH, z = 0 = roundhouse floor = grade.
//  Rail top is 0.95 ft above grade. Pits go below grade: cut the layout board, or set the
//  building on a raised base (see the building instructions).
//  Uses the shared builder ../../../_common/rsw_depot.scad for SCALE, ft(), paint(), window().
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all" | "roundhouse" | "stall" (STALL = 1..8) | "boiler" | "turntable" | "bridge" |
//        "pit" | "tracks" | kit parts, laid out for printing and cut to BED (SECTION = n prints
//        piece n alone): "kit_stall" (walls and doors of stall STALL), "kit_frame" (post-and-girder bent), "kit_floor" (floor slab
//        and pit of stall STALL), "kit_roof" (lower roof panel of stall STALL, lifts off),
//        "kit_roof_upper" (upper roof with the clerestory sash, lifts off), "kit_leanto", "kit_leanto_roof",
//        "kit_jack" (smoke jack), "kit_boiler" (boiler room walls), "kit_boiler_roof",
//        "kit_boiler_inside" (boiler and stack), "kit_fittings" (benches, cabinet, barrels...),
//        "kit_pit", "kit_bridge".
//  ROOF = false leaves every roof off; CUTAWAY = [3, 4, 5] leaves those stall roofs off (renders).
//  INTERIOR = true draws benches, tools, barrels, jacks, the water box and the boiler.
//  PAINT works as in the other station files.
// =====================================================================
SCALE = 29;
// extra colours, set before the include so PAINTS below can use them (all colours are estimates)
COL_CONC = "#B3AEA2"; COL_RAIL = "#5A4A40"; COL_TIES = "#4A3A2C";
COL_BALL = "#77736B"; COL_FLOOR = "#8F8A80"; COL_GROUND = "#6A6354"; COL_IRON = "#2B2B2B";
COL_WOOD = "#7A5E44";
include <../../../_common/rsw_depot.scad>
DEPOT_INTERIOR = false;   // this station draws its own interior (builder interiors added 13 Dec 2026)
FLOOR = 0;

PART  = "all";
STALL = 1;
SECTION = 0;
BED   = 240;              // printer bed, mm
OPEN_DOORS = [];          // stalls drawn with their doors swung open, e.g. [3, 6]
SITE  = false;            // true adds a cinder yard pad ("ground") for renders
ROOF  = true;
CUTAWAY = [];
CUT_UPPER = false;        // true keeps the upper roof and clerestory on the cutaway stalls
BR_ROOF = true;           // false leaves the boiler-room roof off (cutaway)
INTERIOR = true;
RAILS = true;             // printed rails; kits leave them off (lay real rail)
TT_BEARING = 308;         // turntable bridge heading (308 = lined up with stall 4)

PAINTS = [["walls", COL_BODY], ["trim", COL_TRIM], ["roof", COL_ROOF], ["glass", COL_GLASS],
          ["doors", COL_DOOR], ["foundation", COL_FOUND], ["sash", COL_SASH], ["brick", COL_BRICK],
          ["concrete", COL_CONC], ["rail", COL_RAIL], ["ties", COL_TIES], ["ballast", COL_BALL],
          ["floor", COL_FLOOR], ["ground", COL_GROUND], ["iron", COL_IRON], ["wood", COL_WOOD]];

// ---- plan (feet) ----
N     = 8;      STEP = 8;            // stalls and stall angle (NRHP)
B1    = 284;                          // bearing of stall 1 (W end); stall 8 = 340 (fan centred on 312, from the NRHP points)
RIN   = 108;    RDEEP = 92;  ROUT = RIN + RDEEP;   // door wall and outer wall radius at the stall lines
                                      // (satellite: pits 118-195 ft out; NRHP depth 92 ft)
// roof (1925 photo, CWU Krueger 421): low door wall, the roof rises outward to a continuous band of
// clerestory sash, then a short upper roof to the tall outer wall. Heights are estimates.
PIN   = 18;                           // wall plate at the door wall
RC    = RIN + 57;                     // clerestory line (post line)
Z_LO  = 22;                           // lower roof at the clerestory
CL_H  = 4.5;                          // clerestory sash band
Z_UP  = Z_LO + CL_H + 0.8;            // upper roof at the clerestory
POUT  = 28;                           // wall plate at the outer wall
OV    = 1.5;                          // roof overhang
FOUND_H = 1.5;  FOUND_T = 1.42;       // concrete curb under the walls (pylons 1 ft 5 in)
DOOR_W = 12;    DOOR_H = 15;          // stall door opening (estimate)
PIT_L = 72;     PIT_W = 4;   PIT_D = 37 / 12;  PIT_LEDGE = 2;  PIT_T = 2.33;  PIT_IN = 12;
                                      // pit: length, inside width, depth, ledge height, wall, start inside the door
TT_R  = 43;     TT_RB = 39;  TT_D1 = 3.25; TT_D2 = 2;    // turntable pit (NRHP)
TT_D  = TT_D1 + TT_D2;
TT_LEN = 85;                          // bridge length (HistoryLink)
LEADS = [262, 44];  LEAD_L = 120;     // lead tracks (NRHP bearings), length drawn
GAUGE = 4.92;                         // rail centre to centre
RAIL_Z = 0.5;   RAIL_H = 0.45;
H = STEP / 2;
POSTS = [RIN + 28.5, RC, RIN + 75];        // interior post lines (estimate); the middle one carries the clerestory
JACK_R = RIN + PIT_IN + PIT_L - 10;       // smoke jack over the stack of an engine headed in

function brg(i) = B1 + (i - 1) * STEP;
function pl(r) = r < RC ? PIN + (Z_LO - PIN) * (r - RIN) / (RC - RIN)          // roof underside at radius r
                        : Z_UP + (POUT - Z_UP) * (r - RC) / (ROUT - RC);
function P(r, s) = [r * cos(H), s * r * sin(H)];                  // stall line point, s = +1 west side, -1 east side
function inlist(v, L) = len([for (o = L) if (o == v) 1]) > 0;
module at_brg(b) rotate([0, 0, 90 - b]) children();               // +x of children points along bearing b
module fpoly(pts, z0, h) translate([0, 0, ft(z0)]) linear_extrude(ft(h)) polygon([for (p = pts) [ft(p[0]), ft(p[1])]]);
module fcyl(r, z0, h, fn = 120) translate([0, 0, ft(z0)]) cylinder(r = ft(r), h = ft(h), $fn = fn);
module fpost(Q, z0, h, w = 0.83) translate([ft(Q[0]) - ft(w / 2), ft(Q[1]) - ft(w / 2), ft(z0)]) cube([ft(w), ft(w), ft(h)]);

// box along a wall line A -> B (2D, feet); top goes from za at A to zb at B; t = thickness, centred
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
    if (RAILS) paint("rail") for (s = [-1, 1]) fbox(x0, s * GAUGE / 2 - 0.15, RAIL_Z, x1 - x0, 0.3, RAIL_H);
}

// ---- one stall in its own frame: +x out along the stall track, +y = side s = +1 (toward stall i-1) ----
module stall_walls(i) {
    Wi = P(RIN, 1); Ei = P(RIN, -1); Wo = P(ROUT, 1); Eo = P(ROUT, -1);
    xi = RIN * cos(H); wdoor = 2 * RIN * sin(H);
    // concrete curb under the outer wall and the end walls, pylons at the posts
    paint("concrete") {
        wall_seg(Eo, Wo, 0, FOUND_H, FOUND_H, FOUND_T);
        if (i == 1) wall_seg(Wo, Wi, 0, FOUND_H, FOUND_H, FOUND_T);
        if (i == N) wall_seg(Ei, Eo, 0, FOUND_H, FOUND_H, FOUND_T);
    }
    Wc = P(RC, 1); Ec = P(RC, -1);
    // outer wall: board siding, two tall windows (estimate)
    paint("walls") wall_seg(Eo, Wo, FOUND_H, POUT, POUT, 0.6);
    for (s = [0.27, 0.73]) on_seg(Eo, Wo, s, 0.6) window(4.5, 9, 8);
    // end walls (stall 1 W, stall 8 E): low part to the clerestory, tall part outside it; few windows (1925 photo)
    if (i == 1) {
        paint("walls") { wall_seg(Wc, Wi, FOUND_H, Z_LO, PIN, 0.6); wall_seg(Wo, Wc, FOUND_H, POUT, Z_UP, 0.6); }
        on_seg(Wc, Wi, 0.5, 0.6) window(4, 7, 5);
    }
    if (i == N) {
        paint("walls") { wall_seg(Ei, Ec, FOUND_H, PIN, Z_LO, 0.6); wall_seg(Ec, Eo, FOUND_H, Z_UP, POUT, 0.6); }
        for (s = [0.3, 0.75]) on_seg(Ei, Ec, s, 0.6) window(4, 7, 5);
        on_seg(Ec, Eo, 0.5, 0.6) window(4, 7, 8);
    }
    // door wall: posts, door head, siding above with a small transom light
    dpost = (wdoor - DOOR_W) / 2;
    paint("trim") for (s = [1, -1]) translate([ft(xi - 0.5), s > 0 ? ft(wdoor / 2 - dpost) : -ft(wdoor / 2), 0]) cube([ft(1), ft(dpost), ft(PIN)]);
    paint("walls") wall_seg(Wi, Ei, DOOR_H + 0.6, PIN, PIN, 0.6);
    paint("trim") wall_seg(Wi, Ei, DOOR_H, DOOR_H + 0.6, DOOR_H + 0.6, 0.9);
    // doors (closed or swung open; kit doors print closed): glazed upper panels, battens, a brace
    open = PART != "kit_stall" && inlist(i, OPEN_DOORS);
    for (s = [1, -1]) translate([ft(xi - 0.5), ft(s * DOOR_W / 2), 0]) rotate([0, 0, open ? -s * 100 : 0]) {
        paint("doors") translate([-ft(0.3), s > 0 ? -ft(DOOR_W / 2) : 0, 0]) cube([ft(0.3), ft(DOOR_W / 2), ft(DOOR_H)]);
        paint("glass") translate([-ft(0.34), s > 0 ? -ft(DOOR_W / 2) + ft(0.7) : ft(0.7), ft(10.5)]) cube([ft(0.05), ft(DOOR_W / 2 - 1.4), ft(3.8)]);
        paint("trim") translate([-ft(0.4), s > 0 ? -ft(DOOR_W / 2) : 0, 0]) {
            for (z = [0.3, 7.5, 14.8]) translate([0, 0, ft(z)]) cube([ft(0.12), ft(DOOR_W / 2), ft(0.6)]);
            hull() { translate([0, ft(0.2), ft(0.9)]) cube([ft(0.1), ft(0.5), ft(0.5)]);
                     translate([0, ft(DOOR_W / 2 - 0.7), ft(7.0)]) cube([ft(0.1), ft(0.5), ft(0.5)]); }
        }
    }
}

// framing on the E line of stall i (shared with stall i+1): pylons, 10 in posts and a 10 x 14 in
// girder under the roof. Drawn in its own frame: u along the stall line from the door wall, z up.
FR_L = RDEEP - 0.8;
function fr_z(u) = pl(RIN + 0.5 + u) - 1.2;          // girder bottom
module frame_local(pylons = false) {
    if (pylons) paint("concrete") for (r = POSTS) fbox(r - RIN - 0.5 - 0.71, -0.71, 0, 1.42, 1.42, 0.4);
    paint("wood") {
        for (r = POSTS) fbox(r - RIN - 0.5 - 0.42, -0.42, 0.4, 0.83, 0.83, fr_z(r - RIN - 0.5) - 0.4);
        uc = RC - RIN - 0.5;
        hull() for (u = [0, uc + 0.4]) fbox(min(u, uc + 0.4), -0.42, fr_z(min(u, uc - 0.01)), 0.01, 0.83, 1.2);
        hull() for (u = [uc - 0.4, FR_L - 0.01]) fbox(u, -0.42, fr_z(max(u, uc + 0.01)), 0.01, 0.83, 1.2);
        fbox(uc - 0.42, -0.42, 0.4, 0.83, 0.83, fr_z(uc + 0.01) - 0.4);   // clerestory post to the upper girder
        for (r = POSTS) for (e = [-1, 1]) hull() {          // knee braces
            fbox(r - RIN - 0.5 + e * 0.4, -0.2, fr_z(r - RIN - 0.5) - 3.5, 0.3, 0.4, 0.3);
            fbox(r - RIN - 0.5 + e * 3.4, -0.2, fr_z(r - RIN - 0.5 + e * 3.4) - 0.2, 0.3, 0.4, 0.3); }
    }
}
// roof of one stall in two panels that lift off: the lower panel (door wall to the clerestory) and the
// upper panel (clerestory sash band, upper roof, smoke jack opening). Boards, two purlins, a rafter over
// each post line (the rafter ends sit on the girders).
function band(i, side) = (i == 1 && side > 0) || (i == N && side < 0) ? side * 1 : 0;   // end overhang
module roof_slab(i, r0, z0, r1, z1) paint("roof") hull() for (k = [0, 1], s = [1, -1]) {
    r = k ? r1 : r0; q = P(r, s); translate([ft(q[0]), ft(q[1] + band(i, s)), ft((k ? z1 : z0) + 0.2)]) cube([0.02, 0.02, ft(0.6)]); }
module roof_wood(i, r0, r1) {
    paint("wood") for (y = [-3.5, 3.5]) hull() for (r = [r0 + 1, r1 - 1])
        translate([ft(r * cos(H)) - ft(0.25), ft(y) - ft(0.25), ft(pl(r) - 0.3)]) cube([ft(0.5), ft(0.5), ft(0.5)]);
    paint("wood") for (r = POSTS) if (r > r0 + 1 && r < r1 - 1) let (y = r * sin(H))
        fbox(r * cos(H) - 0.3, -y + (i == N ? 0.3 : 0.42), pl(r) - 0.8, 0.6, 2 * y - (i == N ? 0.3 : 0.42) - (i == 1 ? 0.3 : 0.42), 1.0);
}
module roof_lower(i, fascia = true) {
    roof_slab(i, RIN - OV, pl(RIN - OV), RC + 0.2, Z_LO + 0.02); roof_wood(i, RIN, RC - 0.6);
    if (fascia) paint("trim") wall_seg(P(RIN - OV, 1), P(RIN - OV, -1), pl(RIN - OV) - 0.6, pl(RIN - OV) + 0.25, pl(RIN - OV) + 0.25, 0.3);
}
module roof_upper(i, jack = true) {
    difference() {
        roof_slab(i, RC - 0.3, Z_UP, ROUT + OV, pl(ROUT + OV));
        translate([ft(JACK_R * cos(H)), 0, 0]) cube([ft(3.2), ft(3.2), 1000], center = true);
    }
    roof_wood(i, RC + 0.6, ROUT);
    // clerestory band: sill on the lower roof, sash, glass, posts
    A = P(RC, 1) + [0, band(i, 1)]; B = P(RC, -1) + [0, band(i, -1)];
    paint("walls") wall_seg(A, B, Z_UP - 0.8, Z_UP + 0.2, Z_UP + 0.2, 0.5);
    paint("glass") wall_seg(A, B, Z_LO + 0.8, Z_UP - 0.8, Z_UP - 0.8, 0.15);
    paint("sash") {
        wall_seg(A, B, Z_LO + 0.8, Z_LO + 1.1, Z_LO + 1.1, 0.45);
        for (k = [0 : 6]) on_seg(A, B, k / 6, 0.45) translate([-ft(0.2), ft(Z_LO + 0.8), 0]) cube([ft(0.4), ft(CL_H - 0.8), ft(0.1)]);
    }
    if (jack) smoke_jack();
}
module stall_roof(i) { roof_lower(i); roof_upper(i); }
// smoke jack: hood over the stack, square wood stack through the roof, cap (1910 steam roundhouse practice)
module smoke_jack() translate([ft(JACK_R * cos(H)), 0, 0]) {
    z = pl(JACK_R);
    paint("iron") {
        hull() { translate([-ft(2.5), -ft(1.75), ft(z - 3.4)]) cube([ft(5), ft(3.5), ft(0.2)]);
                 translate([-ft(1.4), -ft(1.4), ft(z - 1.0)]) cube([ft(2.8), ft(2.8), ft(0.2)]); }
        translate([-ft(1.4), -ft(1.4), ft(z - 1.0)]) cube([ft(2.8), ft(2.8), ft(1.0)]);
    }
    paint("trim") {
        difference() { translate([-ft(1.5), -ft(1.5), ft(z)]) cube([ft(3), ft(3), ft(7)]);
                       translate([-ft(1.1), -ft(1.1), ft(z)]) cube([ft(2.2), ft(2.2), ft(8)]); }
        translate([-ft(2.0), -ft(2.0), ft(z + 7.6)]) cube([ft(4), ft(4), ft(0.3)]);
        for (x = [-1, 1], y = [-1, 1]) translate([ft(1.3 * x) - ft(0.1), ft(1.3 * y) - ft(0.1), ft(z + 7)]) cube([ft(0.2), ft(0.2), ft(0.7)]);
    }
}

// floor slab with the inspection pit (bi-level walls: rail stringers on the ledge), track
module stall_floor(i, kit = false) {
    Wi = P(RIN, 1); Ei = P(RIN, -1); Wo = P(ROUT, 1); Eo = P(ROUT, -1);
    xi = RIN * cos(H); x0 = xi + PIT_IN;  yo = PIT_W / 2 + PIT_T;
    paint("floor") difference() {
        fpoly([Wi + [0.6, 0], Wo - [0.6, 0], Eo - [0.6, 0], Ei + [0.6, 0]], -0.5, 0.5);
        fbox(x0 - PIT_T, -yo, -1, PIT_L + 2 * PIT_T, 2 * yo, 2);
    }
    paint("concrete") difference() {
        fbox(x0 - PIT_T, -yo, -PIT_D - 0.5, PIT_L + 2 * PIT_T, 2 * yo, PIT_D + 0.5);
        fbox(x0, -PIT_W / 2, -PIT_D, PIT_L, PIT_W, PIT_D + 1);                                   // pit
        fbox(x0, -PIT_W / 2 - 1.2, -PIT_D + PIT_LEDGE, PIT_L, PIT_W + 2.4, PIT_D);                // ledge for the stringers
    }
    paint("concrete") for (k = [0 : 3]) fbox(x0 + PIT_L - 1 - k * 0.75, -PIT_W / 2, -PIT_D, 0.75 * (k + 1), PIT_W, (k + 1) * PIT_D / 4.2);   // steps at the back
    // 12 x 12 stringers on the ledge carry the rails over the pit
    paint("wood") for (s = [-1, 1]) fbox(x0 - 1, s * GAUGE / 2 - 0.5, -PIT_D + PIT_LEDGE, PIT_L + 2, 1, PIT_D - PIT_LEDGE + RAIL_Z);
    if (!kit) {
        track(xi - 1, x0 - 1, true, false);
        if (RAILS) paint("rail") for (s = [-1, 1]) fbox(x0 - 1, s * GAUGE / 2 - 0.15, RAIL_Z, PIT_L + 4, 0.3, RAIL_H);
    }
    paint("wood") fbox(x0 + PIT_L + 4, -3, 0, 1, 6, 2.5);                                        // bumper block
    if (i < N) paint("concrete") for (r = POSTS) fpost(P(r, -1), 0, 0.4, 1.42);                   // post pylons on the E line
    // stall 8: 2 ft water box 16 ft 8 in in from the door
    if (i == N) paint("concrete") difference() {
        fbox(xi + 16.7 - 1.5, -P(RIN + 16.7, 1)[1] + 3, 0, 3, 3, 0.4);
        fbox(xi + 16.7 - 1, -P(RIN + 16.7, 1)[1] + 3.5, -1, 2, 2, 2);
    }
}

// ---- interior fittings (estimates: steam-era roundhouse practice) ------------------------------------
module bench(L) {                     // work bench along x, 3 ft deep, vise at one end; origin at back left
    paint("wood") { fbox(0, 0, 2.8, L, 3, 0.25); for (x = [0.3, L / 2 - 0.25, L - 0.8]) for (y = [0.3, 2.2]) fbox(x, y, 0, 0.5, 0.5, 2.8);
                    fbox(0.3, 0.3, 0.6, L - 0.6, 2.4, 0.15); fbox(0, -0.1, 2.8, L, 0.2, 2.5); }
    paint("iron") { fbox(L - 1.6, 2.2, 3.05, 0.9, 1.0, 0.6); fbox(L - 1.4, 3.1, 3.2, 0.5, 0.3, 0.3); }
}
module cabinet() paint("wood") { fbox(0, 0, 0, 4, 2, 7); }
module barrel() paint("iron") cylinder(r = ft(1.0), h = ft(2.9), $fn = 20);
module jackscrew() paint("iron") { cylinder(r1 = ft(0.6), r2 = ft(0.4), h = ft(2), $fn = 12); cylinder(r = ft(0.15), h = ft(2.6), $fn = 8); }
module blocking() paint("wood") for (k = [0 : 3]) translate([0, 0, ft(k * 0.5)]) rotate([0, 0, k * 90]) translate([-ft(2), -ft(0.25), 0]) cube([ft(4), ft(0.5), ft(0.5)]);
module hose_reel() { paint("iron") { fbox(0, 0, 0, 0.3, 2, 4); } paint("trim") translate([ft(0.4), ft(1), ft(3)]) rotate([0, 90, 0]) cylinder(r = ft(1.2), h = ft(0.8), $fn = 20); }

// fittings per stall, in the stall frame
module stall_fittings(i) {
    xo = ROUT * cos(H) - 0.6;  xi = RIN * cos(H);
    if (inlist(i, [2, 3, 6])) translate([ft(xo - 3.6), ft(-8), 0]) rotate([0, 0, 0]) translate([ft(3), ft(0), 0]) rotate([0, 0, 90]) bench(14);
    if (inlist(i, [1, 8])) translate([ft(xo - 2.6), ft(i == 1 ? 6 : -10), 0]) cabinet();
    if (inlist(i, [3, 5])) for (k = [0 : 3]) translate([ft(xo - 6 - (k % 2) * 2.2), ft(7.5 - floor(k / 2) * 2.2), 0]) barrel();
    if (inlist(i, [4, 7])) { translate([ft(xi + 30), ft(5.5), 0]) jackscrew(); translate([ft(xi + 34), ft(5.5), 0]) jackscrew();
                             translate([ft(xi + 50), ft(-6), 0]) blocking(); }
    if (i == 2) translate([ft(xi + 2), ft(5), 0]) hose_reel();
    if (i == 5) translate([ft(xi + 2), ft(-6.5), 0]) hose_reel();
}

module stall(i) {
    stall_floor(i); stall_walls(i);
    if (i < N) frame_local_at(i);   // pylons come with the floor
    if (ROOF && !inlist(i, CUTAWAY)) stall_roof(i);
    if (ROOF && inlist(i, CUTAWAY) && CUT_UPPER) roof_upper(i);
    if (INTERIOR) stall_fittings(i);
}
module stall_at(i) at_brg(brg(i)) stall(i);
module frame_local_at(i) let (A = P(RIN + 0.5, -1), B = P(ROUT, -1))
    translate([ft(A[0]), ft(A[1]), 0]) rotate([0, 0, atan2(B[1] - A[1], B[0] - A[0])]) frame_local();

// ---- boiler room on the outer W corner of stall 1 (four pads, NRHP) ---------------------------
BR_L = 24; BR_W = 18; BR_H = 16;      // estimate, from the four pads; tall gabled house with two steel stacks (1925 photo)
module boiler_local(roof_on = true, inside = true) {          // x along the end wall, +y outward (west), origin at the wall face
    difference() {                                        // hollow, so the boiler shows with the roof off
        depot(blocks = [[0, BR_L, 0, BR_W, BR_H, 0.5, roof_on ? 1 : 5, 1, 0]],
              doors  = [[BR_L - 6, 1, 5, 8, 1]],
              wins   = [[7, 1, 3, 4, 4], [9, 3, 3, 4, 4]]);
        fbox(0.6, 0.6, 0.3, BR_L - 1.2, BR_W - 1.2, BR_H - 0.3 - (roof_on ? 0.01 : -5));
    }
    paint("concrete") for (x = [1.5, BR_L - 1.5], y = [1.5, BR_W - 1.5]) fbox(x - 1.5, y - 1.5, -0.5, 3, 3, 1.0);
    paint("floor") fbox(0.6, 0.6, 0, BR_L - 1.2, BR_W - 1.2, 0.3);
    if (inside) boiler_inside();
}
// horizontal return-tubular boiler in a brick setting, steel stack through the roof (estimate)
module boiler_inside() {
    paint("brick") fbox(4, 5, 0.3, 14, 8, 7);
    paint("iron") {
        translate([ft(3.5), ft(9), ft(7.2)]) rotate([0, 90, 0]) cylinder(r = ft(2.6), h = ft(15), $fn = 32);
        fbox(4, 7.3, 0.3, 0.3, 3.4, 4);                              // fire doors
        for (x = [8, 16]) translate([ft(x), ft(9), ft(9)]) cylinder(r = ft(1.3), h = ft(56), $fn = 24);    // two stacks
    }
    paint("iron") for (x = [8, 16], a = [0, 120, 240]) hull() {             // guy wires
        translate([ft(x), ft(9), ft(62)]) sphere(r = ft(0.12), $fn = 6);
        translate([ft(x) + ft(12) * cos(a + x * 4), ft(9) + ft(12) * sin(a + x * 4), ft(BR_H + 5)]) sphere(r = ft(0.12), $fn = 6);
    }
}
module boiler_place() at_brg(brg(1)) let (A = P(ROUT - BR_L, 1)) translate([ft(A[0]), ft(A[1]), 0]) rotate([0, 0, H]) translate([0, ft(0.6), 0]) children();
module boiler_room() boiler_place() boiler_local(ROOF && BR_ROOF, INTERIOR);

// ---- low lean-to store along the stall-1 end wall by the doors (NRHP slab; 1925 photo) ----------
LT = [38, 9, 10];          // length along the wall, depth, outer wall height (estimate)
module leanto_local(roof_on = true) {                      // x along the end wall from near the door wall, +y outward
    paint("concrete") fbox(0, 0, 0, LT[0], LT[1], 0.35);
    paint("walls") difference() {
        hull() { fbox(0, 0, 0.35, LT[0], 0.1, LT[2] + 3); fbox(0, LT[1] - 0.6, 0.35, LT[0], 0.6, LT[2] - 0.35); }
        fbox(0.6, -1, 0.3, LT[0] - 1.2, LT[1] - 0.6, LT[2] + 5);
    }
    translate([ft(LT[0] * 0.3), ft(LT[1]) + 0.02, 0]) rotate([90, 0, 180]) window(3, 4, 4);
    translate([ft(LT[0] * 0.7), ft(LT[1]) + 0.02, 0]) rotate([90, 0, 180]) door(4, 7.5, 0);
    if (roof_on) leanto_roof();
}
module leanto_roof() paint("roof") hull() { fbox(-0.5, 0, LT[2] + 3, LT[0] + 1, 0.1, 0.5); fbox(-0.5, LT[1] + 1, LT[2] - 0.3, LT[0] + 1, 0.1, 0.5); }
module leanto() at_brg(brg(1)) let (A = P(RIN + 4, 1)) translate([ft(A[0]), ft(A[1]), 0]) rotate([0, 0, H]) translate([0, ft(0.3), 0]) leanto_local(ROOF);

// ---- turntable pit and bridge -----------------------------------------------------
module pit() {
    paint("concrete") difference() {
        fcyl(TT_R + 1.5, -TT_D - 0.5, TT_D + 0.5);
        fcyl(TT_R, -TT_D1, TT_D1 + 1);
        fcyl(TT_RB, -TT_D - 1, TT_D + 2);                         // no floor slab
    }
    paint("ballast") fcyl(TT_RB, -TT_D - 0.5, 0.5);                // earth and cinders
    paint("concrete") fbox(-3.71, -3.71, -TT_D, 7.42, 7.42, 17 / 12);   // centre pier
    if (RAILS) paint("rail") translate([0, 0, ft(-TT_D1)]) rotate_extrude($fn = 160)
        translate([ft(TT_R - 2) - ft(0.15), 0]) square([ft(0.3), ft(RAIL_H)]);
}
module bridge() at_brg(TT_BEARING) bridge_local();
module bridge_local(trucks = true) {
    zt = 0.05; gd = 2.65;                                   // girder top and depth
    paint("iron") for (s = [-1, 1]) {                       // two deck girders (I section), deeper at the centre
        hull() { fbox(-TT_LEN / 2, s * 3.25 - 0.08, zt - 1.6, TT_LEN, 0.16, 1.6); fbox(-6, s * 3.25 - 0.08, zt - gd - 0.6, 12, 0.16, gd + 0.6); }
        fbox(-TT_LEN / 2, s * 3.25 - 0.6, zt - 0.2, TT_LEN, 1.2, 0.2);
        for (x = [-TT_LEN / 2 + 3 : 6 : TT_LEN / 2 - 2]) fbox(x, s * 3.25 - 0.55, zt - (abs(x) < 6 ? gd + 0.6 : 1.6 + (gd - 1.6) * max(0, 1 - (abs(x) - 6) / (TT_LEN / 2 - 6))), 0.15, 1.1, 1.6);
    }
    paint("ties") for (x = [-TT_LEN / 2 + 0.4 : 1.6 : TT_LEN / 2 - 0.3]) fbox(x, -5, zt, 0.6, 10, RAIL_Z - zt);
    paint("wood") for (s = [-1, 1]) fbox(-TT_LEN / 2, s * 4.6 - 0.4, RAIL_Z, TT_LEN, 0.8, 0.12);          // walkway planks
    if (RAILS) paint("rail") for (s = [-1, 1]) fbox(-TT_LEN / 2, s * GAUGE / 2 - 0.15, RAIL_Z, TT_LEN, 0.3, RAIL_H);
    if (trucks) paint("iron") {
        for (e = [-1, 1]) fbox(e * (TT_LEN / 2 - 1.5) - 1.5, -4.2, -TT_D1 + RAIL_H, 3, 8.4, zt - 1.6 + TT_D1 - RAIL_H);   // end trucks
        fbox(-2.5, -2.5, -TT_D + 17 / 12, 5, 5, zt - gd - 0.6 + TT_D - 17 / 12);                                    // centre bearing
    }
    // Armstrong push bars at both ends (estimate; left off the kit: make them from wire)
    if (trucks) paint("wood") for (e = [-1, 1]) for (s = [-1, 1]) translate([ft(e * (TT_LEN / 2 - 2)), ft(s * 5), ft(RAIL_Z)])
        rotate([0, 0, e > 0 ? (s > 0 ? 35 : -35) : (s > 0 ? 145 : -145)]) translate([0, -ft(0.25), ft(2.6)]) cube([ft(13), ft(0.5), ft(0.5)]);
    if (trucks) paint("wood") for (e = [-1, 1]) for (s = [-1, 1]) fbox(e * (TT_LEN / 2 - 2) - 0.3, s * 5 - 0.3, RAIL_Z, 0.6, 0.6, 3.2);
}

// ---- approach and lead tracks ----------------------------------------------------------
module tracks() {
    for (i = [1 : N]) at_brg(brg(i)) track(TT_R + 0.6, RIN * cos(H) - 1);
    for (b = LEADS) at_brg(b) track(TT_R + 0.6, TT_R + LEAD_L);
}

// ---- yard pad for renders (cut for the pits) ------------------------------------------------
module site() paint("ground") difference() {
    fcyl(ROUT + 50, -6.5, 6.5 - 0.02, 180);
    fcyl(TT_R + 1.4, -7, 8);
    for (i = [1 : N]) at_brg(brg(i)) fbox(RIN * cos(H) + PIT_IN - PIT_T - 0.1, -PIT_W / 2 - PIT_T - 0.1, -7, PIT_L + 2 * PIT_T + 0.2, PIT_W + 2 * PIT_T + 0.2, 8);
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
    if (PART == "kit_floor") tiles(SXL, 2 * SY) translate([-ft(SX0), ft(SY), ft(PIT_D + 0.5)]) stall_floor(STALL, true);
    // roof panels turned to lie flat and printed upside down (boards on the bed, rafters and clerestory up)
    if (PART == "kit_roof") let (x0 = (RIN - OV) * cos(H), x1 = RC * cos(H), a = atan((pl(RC - 0.01) - pl(RIN - OV)) / (x1 - x0)))
        tiles((RC - RIN + OV + 2) / cos(H) + 2, 2 * SY) translate([ft(1), ft(SY), ft(0.8)]) mirror([0, 0, 1]) rotate([0, a, 0])
        translate([-ft(x0), 0, -ft(pl(RIN - OV))]) roof_lower(STALL, false);
    if (PART == "kit_roof_upper") let (x0 = (RC - 0.6) * cos(H), x1 = (ROUT + OV) * cos(H), a = atan((pl(ROUT + OV) - pl(RC)) / (x1 - x0)))
        tiles((ROUT + OV - RC + 2) + 2, 2 * SY, 7) translate([ft(1), ft(SY), ft(0.8)]) mirror([0, 0, 1]) rotate([0, a, 0])
        translate([-ft(x0), 0, -ft(pl(RC))]) roof_upper(STALL, false);
    // one post-and-girder bent, printed lying on its side (print 7)
    if (PART == "kit_frame") tiles(FR_L + 2, POUT + 1) translate([ft(1), ft(POUT + 0.5), ft(0.42)]) rotate([90, 0, 0]) frame_local(false);
    if (PART == "kit_jack") tiles(6, 6, 9) translate([ft(3), ft(3), -ft(pl(JACK_R) - 3.4)]) translate([-ft(JACK_R * cos(H)), 0, 0]) smoke_jack();
    if (PART == "kit_boiler") tiles(BR_L + 2, BR_W + 2, BR_H + 0.5) translate([ft(1), ft(1), ft(0.5)]) boiler_local(false, false);
    if (PART == "kit_boiler_roof") tiles(BR_L + 4, BR_W + 4) translate([ft(2), ft(2), -ft(BR_H - 0.6)])
        roof(0, BR_L, 0, BR_W, BR_H, 0.5, 1, 1);
    if (PART == "kit_leanto") tiles(LT[0] + 2, LT[1] + 2, LT[2] + 4) translate([ft(1), 0, 0]) leanto_local(false);
    if (PART == "kit_leanto_roof") tiles(LT[0] + 2, LT[1] + 3) translate([ft(1.5), ft(0.5), 0]) let (a = atan(3.3 / (LT[1] + 1)))
        translate([0, 0, ft(0.7)]) rotate([a, 0, 0]) translate([0, 0, -ft(LT[2] + 3)]) leanto_roof();
    if (PART == "kit_boiler_inside") tiles(BR_L, BR_W, 70) translate([0, 0, -ft(0.3)]) boiler_inside();
    if (PART == "kit_fittings") tiles(40, 22) {
        translate([ft(1), ft(1), 0]) bench(14); translate([ft(17), ft(1), 0]) bench(14);
        translate([ft(33), ft(1), 0]) cabinet();
        for (k = [0 : 3]) translate([ft(2 + k * 2.4), ft(8), 0]) barrel();
        for (k = [0 : 1]) translate([ft(13 + k * 2), ft(8), 0]) jackscrew();
        translate([ft(21), ft(9), 0]) blocking();
        translate([ft(27), ft(7), 0]) hose_reel();
        translate([ft(32), ft(7), 0]) hose_reel();
    }
    if (PART == "kit_pit") tiles(2 * TT_R + 3, 2 * TT_R + 3) translate([ft(TT_R + 1.5), ft(TT_R + 1.5), ft(TT_D + 0.5)]) pit();
    if (PART == "kit_bridge") tiles(TT_LEN, 16) translate([ft(TT_LEN / 2), ft(8), ft(RAIL_Z + 0.12)]) mirror([0, 0, 1]) bridge_local(false);   // printed ties down
}

if (PART == "all" || PART == "roundhouse") { for (i = [1 : N]) stall_at(i); boiler_room(); leanto(); }
if (PART == "leanto") leanto();
if (PART == "stall") stall(STALL);
if (PART == "boiler") boiler_room();
if (PART == "all" || PART == "turntable" || PART == "pit") pit();
if (PART == "all" || PART == "turntable" || PART == "bridge") bridge();
if (PART == "all" || PART == "tracks") tracks();
if (SITE) site();
if (len(PART) > 4 && PART[0] == "k" && PART[1] == "i" && PART[2] == "t") kit();
echo(str("South Cle Elum roundhouse at 1:", SCALE, ": stall depth ", round(ft(RDEEP)), " mm, overall fan about ",
         round(ft(2 * ROUT * sin(N * STEP / 2) + 4)), " mm across, turntable pit ", round(ft(2 * TT_R + 3)), " mm, bridge ", round(ft(TT_LEN)), " mm"));
