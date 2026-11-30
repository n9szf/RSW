// =====================================================================
//  MILWAUKEE ROAD - SOUTH CLE ELUM, WASH. WOODEN WATER TANK (1910) ON CONCRETE PIERS
//  NRHP 03000305, Site 10 "Water Tank Foundation" (built 1910; Sec. 8 says 1909).
//  Supplied steam locomotives; kept after electrification (1919-70) for the occasional
//  steam train and steam rotary snowplows; probably removed before 1950. The piers survive.
//  Rib Side Works, 28 Nov 2026. FIRST SHAPE MODEL for review.
//
//  KNOWN (NRHP, measured on the surviving foundation):
//    - "cylindrical wooden tank on twelve upright posts, each standing on a poured concrete
//      pylon or pad": eight outer and four inner pylons, all 17 in square at the top.
//    - outer pylons 7 ft 8 in apart, inside face to inside face (so an octagon, 9 ft 1 in on
//      centres, on a circle 23 ft 9 in across).
//    - inner pylons line up with outer pylons and are attached to a central concrete box
//      (valve pit): walls 1 ft 5 1/2 in thick, opening 2 ft 10 1/2 in N-S by 4 ft 1/2 in E-W,
//      notches along the top edges (pipes). Inner pylons 4 ft 5 in apart N-S and about
//      5 ft 10 in E-W (the NRHP text prints "510"").
//    - water ran by gravity from the tank through a galvanized steel spout.
//    - stands beside the east roundhouse lead, 420 ft from the depot's SW corner.
//  ESTIMATE (no drawing or photo yet - TDQ): tank 24 ft across inside x 16 ft deep
//    (about 54,000 gal, sized to the pier circle), 3 in staves with 1/2 in per ft batter,
//    tank floor 16 ft 9 in above grade, 12 x 12 posts, the outer posts battered, girts and
//    X-braces, 1/4-pitch conical roof with hatch and finial, 12 hoops, frost box over the
//    valve pit, spout and ladder sides, the colour (Milwaukee mineral red, unconfirmed).
//  Milwaukee Road standard tank plans would settle the estimates (album / ICC valuation).
//
//  Uses the shared builder ../../../_common/rsw_depot.scad for ft() and paint().
//  x along the lead track, y = 0 at the tank centre, the lead track centre at y = +21 ft
//  (spout side). z = 0 is grade.   SCALE: 29 = G, 48 = O, 87 = HO.
//  PART = "all" (the whole tank in place) or a print piece:
//    "piers"  - the 12 piers and the valve pit on a thin base plate
//    "tower"  - posts, caps, girts, braces, joists and frost box (stands on the piers)
//    "tank"   - the tub with hoops (upright, open top hidden by the roof)
//    "roof"   - the conical roof, printed upside down needs no supports
//    "details" - spout, pulley bracket, counterweight rope and the two ladders, in place
//                (print with supports in O and G; in HO use brass wire and an etched ladder)
//  HALF = 1 or 2 cuts "piers", "tower", "tank" or "roof" in two along x = 0. G needs this on a
//  250 mm bed (each half then fits on the bed diagonal).
// =====================================================================
SCALE = 29;
// colours (set before the include: OpenSCAD evaluates PAINTS where the builder first sets it)
// for this tank (paint names are its own; the render script knows them)
COL_TANK   = "#7A3B2A";   // staves, mineral red (estimate)
COL_TIMBER = "#6A3A2A";   // tower timbers, same red a shade darker (estimate)
COL_IRON   = "#2B2B2B";   // hoops, rods, spout, ladder
include <../../../_common/rsw_depot.scad>
PART = "all";
HALF = 0;

PAINTS = [["tank", COL_TANK], ["timber", COL_TIMBER], ["iron", COL_IRON], ["roof", COL_ROOF],
          ["foundation", COL_FOUND]];

$fn = 96;                 // about one facet per stave
IN = 1 / 12;
// smallest printable size, mm -> ft at this scale
function minft(mm) = mm * SCALE / 304.8;
function th(real_ft, mm) = max(real_ft, minft(mm));

// ---------- foundation (NRHP) ----------
PIER     = 17 * IN;                       // 1 ft 5 in square top
PIER_H   = 1.5;                           // above grade (estimate)
OUT_C    = (7 + 8 * IN) + PIER;           // 9.08 ft on centres
R_OUT    = OUT_C / (2 * sin(22.5));       // 11.87 ft to pier centres
PIT_W    = 17.5 * IN;                     // pit wall
PIT_X    = (48.5 * IN) + 2 * PIT_W;       // 6.96 ft E-W outside
PIT_Y    = (34.5 * IN) + 2 * PIT_W;       // 5.79 ft N-S outside
IN_X     = (70 * IN) / 2 + PIER / 2;      // inner pier centres, E-W (5 ft 10 in clear)
IN_Y     = (53 * IN) / 2 + PIER / 2;      //                  N-S (4 ft 5 in clear)

// ---------- tower and tank (estimates) ----------
POST     = 1.0;                           // 12 x 12
POST_TOP = 14.0;
R_TOP    = 10.6;                          // outer posts lean in to here
CAP      = 1.0;                           // 12 x 12 caps
JOIST    = 1.25;                          // 3 x 12 deck plus 4 x 6 joists
DECK     = POST_TOP + CAP + JOIST;        // 16.25: underside of the tub
CHIME    = 0.5;
TANK_D   = 16.0;                          // inside depth
STAVE    = th(3 * IN, 1.2);
R_IN_T   = 12.0;                          // inside radius at the top
BATTER   = 0.5 * IN / 12 * TANK_D;        // the tub is wider at the bottom
TOP_Z    = DECK + CHIME + TANK_D;         // 32.75
ROOF_OV  = 1.0;
ROOF_R   = 3.25;                          // 1/4 pitch: rise over 13 ft
TRACK_Y  = 21.0;

function outer_xy(i, r) = [r * cos(i * 45), r * sin(i * 45)];
INNER = [[IN_X, IN_Y], [-IN_X, IN_Y], [-IN_X, -IN_Y], [IN_X, -IN_Y]];

module at(p, z = 0) translate([ft(p[0]), ft(p[1]), ft(z)]) children();
// a timber of section w x d (ft) from point a to point b (ft, 3D)
// e: run each end this far past its point (ft), so members meeting at a joint overlap
// instead of sharing a vertex (keeps the STL watertight)
module stick(a, b, w, d, e = 0) {
    v = b - a; L = norm(v);
    translate(a * 304.8 / SCALE)
        rotate([0, acos(v[2] / L), atan2(v[1], v[0])])
            translate([-ft(w) / 2, -ft(d) / 2, -ft(e)]) cube([ft(w), ft(d), ft(L + 2 * e)]);
}
module rod(a, b, d) {
    v = b - a; L = norm(v);
    translate(a * 304.8 / SCALE) rotate([0, acos(v[2] / L), atan2(v[1], v[0])])
        cylinder(d = ft(d), h = ft(L), $fn = 8);
}

// ---------------- foundation ----------------
module piers() paint("foundation") {
    for (i = [0:7]) at(outer_xy(i, R_OUT))
        hull() {
            translate([-ft(PIER / 2 + 0.25), -ft(PIER / 2 + 0.25), -ft(0.3)])
                cube([ft(PIER + 0.5), ft(PIER + 0.5), ft(0.3)]);
            translate([-ft(PIER / 2), -ft(PIER / 2), 0]) cube([ft(PIER), ft(PIER), ft(PIER_H)]);
        }
    for (p = INNER) at(p) translate([-ft(PIER / 2), -ft(PIER / 2), -ft(0.3)])
        cube([ft(PIER), ft(PIER), ft(PIER_H + 0.3)]);
    // valve pit: four walls with pipe notches in the tops
    difference() {
        translate([-ft(PIT_X / 2), -ft(PIT_Y / 2), -ft(0.3)]) cube([ft(PIT_X), ft(PIT_Y), ft(1.3)]);
        translate([-ft(PIT_X / 2 - PIT_W), -ft(PIT_Y / 2 - PIT_W), 0])
            cube([ft(PIT_X - 2 * PIT_W), ft(PIT_Y - 2 * PIT_W), ft(2)]);
        for (s = [-1, 1]) {
            translate([-ft(0.5), s * ft(PIT_Y / 2) - ft(1), ft(0.6)]) cube([ft(1), ft(2), ft(1)]);
            translate([s * ft(PIT_X / 2) - ft(1), -ft(0.5), ft(0.6)]) cube([ft(2), ft(1), ft(1)]);
        }
    }
}

// ---------------- tower ----------------
module tower() paint("timber") {
    // outer posts, battered
    for (i = [0:7]) {
        b = outer_xy(i, R_OUT); t = outer_xy(i, R_TOP);
        hull() {
            at(b, PIER_H) translate([-ft(POST / 2), -ft(POST / 2), 0]) cube([ft(POST), ft(POST), ft(0.01)]);
            at(t, POST_TOP) translate([-ft(POST / 2), -ft(POST / 2), -ft(0.01)]) cube([ft(POST), ft(POST), ft(0.01)]);
        }
    }
    // inner posts, plumb
    for (p = INNER) at(p, PIER_H) translate([-ft(POST / 2), -ft(POST / 2), 0])
        cube([ft(POST), ft(POST), ft(POST_TOP - PIER_H)]);
    // caps: octagon ring over the outer posts, two cross caps over the inner posts
    for (i = [0:7]) {
        a = outer_xy(i, R_TOP); b = outer_xy(i + 1, R_TOP);
        stick([a[0], a[1], POST_TOP + CAP / 2], [b[0], b[1], POST_TOP + CAP / 2], CAP, CAP, 0.3);
    }
    for (s = [-1, 1]) translate([0, s * ft(IN_Y), ft(POST_TOP)])
        translate([-ft(R_TOP + 0.6), -ft(CAP / 2), 0]) cube([ft(2 * R_TOP + 1.2), ft(CAP), ft(CAP)]);
    // deck: joists across, then the octagonal deck plank under the tub
    for (y = [-R_TOP : 1.6 : R_TOP]) {
        hw = sqrt(max(0, (R_TOP + 0.9) * (R_TOP + 0.9) - y * y));
        translate([-ft(hw), ft(y) - ft(0.25), ft(POST_TOP + CAP)]) cube([ft(2 * hw), ft(0.5), ft(JOIST - 0.25)]);
    }
    translate([0, 0, ft(DECK - 0.25)]) rotate(22.5) cylinder(r = ft(R_IN_T + 1.4), h = ft(0.25), $fn = 8);
    // girts at mid height between adjacent outer posts, plus X-braces in both panels
    ZG = (PIER_H + POST_TOP) / 2;
    fr = (ZG - PIER_H) / (POST_TOP - PIER_H);
    RG = R_OUT + (R_TOP - R_OUT) * fr;
    for (i = [0:7]) {
        a = outer_xy(i, RG); b = outer_xy(i + 1, RG);
        stick([a[0], a[1], ZG], [b[0], b[1], ZG], th(0.5, 1.0), th(0.67, 1.0), 0.13);
        for (z = [[PIER_H + 0.6, ZG - 0.37], [ZG + 0.41, POST_TOP - 0.23]]) {
            r0 = R_OUT + (R_TOP - R_OUT) * (z[0] - PIER_H) / (POST_TOP - PIER_H);
            r1 = R_OUT + (R_TOP - R_OUT) * (z[1] - PIER_H) / (POST_TOP - PIER_H);
            p0 = outer_xy(i, r0); p1 = outer_xy(i + 1, r1); q0 = outer_xy(i + 1, r0); q1 = outer_xy(i, r1);
            stick([p0[0], p0[1], z[0]], [p1[0], p1[1], z[1]], th(0.33, 0.8), th(0.5, 0.8), 0.07);
            stick([q0[0], q0[1], z[0]] + [0, 0, 0.05], [q1[0], q1[1], z[1]] - [0, 0, 0.03], th(0.33, 0.8), th(0.5, 0.8), 0.11);
        }
        // radial girt from each diagonal outer post to the inner post on the same line
        if (i % 2 == 1) {
            p = INNER[(i - 1) / 2]; o = outer_xy(i, RG);
            stick([o[0], o[1], ZG + 0.03], [p[0], p[1], ZG + 0.03], th(0.5, 1.0), th(0.67, 1.0), 0.17);
        }
    }
    // frost box: boarded casing over the riser, from the valve pit up to the deck
    difference() {
        translate([-ft(2), -ft(2), ft(1.0)]) cube([ft(4), ft(4), ft(POST_TOP + CAP - 1.0)]);
        translate([-ft(2) + 1.6, -ft(2) + 1.6, ft(1.0) - 1]) cube([ft(4) - 3.2, ft(4) - 3.2, ft(POST_TOP + CAP - 1.0) - 1]);
    }
}

// ---------------- tank ----------------
HOOPS = [0.6, 1.6, 2.7, 3.9, 5.2, 6.6, 8.1, 9.6, 11.2, 12.8, 14.4, 15.9];  // above the floor
module tub_solid(grow = 0)
    translate([0, 0, ft(DECK)])
        cylinder(r1 = ft(R_IN_T + STAVE + BATTER + grow), r2 = ft(R_IN_T + STAVE + grow), h = ft(CHIME + TANK_D));
function r_at(zf) = R_IN_T + STAVE + BATTER * (1 - (zf + CHIME) / (CHIME + TANK_D));
module tank() {
    paint("tank") difference() {
        tub_solid();
        // hollow above the floor (2 mm walls at least)
        translate([0, 0, ft(DECK + CHIME + th(0.25, 2.0))])
                cylinder(r1 = ft(R_IN_T + STAVE + BATTER - th(STAVE, 2.0)), r2 = ft(R_IN_T + STAVE - th(STAVE, 2.0)),
                         h = ft(TANK_D));
        // chime: the staves stand proud below the floor
        translate([0, 0, ft(DECK - 0.01)]) cylinder(r = ft(R_IN_T + BATTER - 0.4), h = ft(CHIME) + 0.01);
    }
    paint("iron") for (h = HOOPS) {
        hz = th(0.25, 0.6); hp = th(0.06, 0.25);
        translate([0, 0, ft(DECK + CHIME + h - 0.12)]) difference() {
            cylinder(r = ft(r_at(h) + hp), h = ft(hz));
            translate([0, 0, -1]) cylinder(r = ft(r_at(h) - 0.1), h = ft(hz) + 2);
        }
    }
}

// ---------------- roof ----------------
module roof() paint("roof") {
    R = R_IN_T + STAVE + ROOF_OV;
    t = th(1.5 * IN, 1.2);
    translate([0, 0, ft(TOP_Z)]) {
        difference() {
            cylinder(r1 = ft(R), r2 = ft(0.4), h = ft(ROOF_R));
            translate([0, 0, -ft(t)]) cylinder(r1 = ft(R), r2 = ft(0.4), h = ft(ROOF_R));
        }
        // fascia ring
        difference() {
            translate([0, 0, -ft(0.5)]) cylinder(r = ft(R), h = ft(0.5));
            translate([0, 0, -ft(1)]) cylinder(r = ft(R - th(0.12, 1.0)), h = ft(2));
        }
        // finial / vent
        cylinder(r = ft(0.5), h = ft(ROOF_R + 1.0), $fn = 16);
        translate([0, 0, ft(ROOF_R + 1.0)]) sphere(r = ft(0.5), $fn = 16);
        // roof hatch on the ladder side (-x)
        rotate(180) translate([ft(R * 0.55), 0, ft(ROOF_R * 0.45)])
            rotate([0, atan(ROOF_R / R), 0]) translate([-ft(1.25), -ft(1.25), -ft(0.1)])
                cube([ft(2.5), ft(2.5), ft(th(0.4, 0.8))]);
    }
}

// ---------------- spout and ladder ----------------
SP_Z = DECK + CHIME + 0.8;           // outlet on the side of the tub
module spout() paint("iron") {
    r0 = r_at(0.8);
    // outlet box on the tub
    translate([0, ft(r0 - 0.2), ft(SP_Z - 0.9)]) translate([-ft(0.9), 0, 0]) cube([ft(1.8), ft(1.0), ft(1.8)]);
    // spout, raised (stowed), 10 ft long, 14 in pipe
    translate([0, ft(r0 + 0.7), ft(SP_Z)]) rotate([50, 0, 0]) {
        rotate([-90, 0, 0]) cylinder(d = ft(14 * IN), h = ft(10), $fn = 16);
        translate([0, ft(10), 0]) rotate([-90, 0, 0]) cylinder(d1 = ft(14 * IN), d2 = ft(18 * IN), h = ft(1.2), $fn = 16);
    }
    // pulley bracket at the top of the tub and the counterweight rope
    pb = r_at(15.5);
    translate([-ft(0.2), ft(pb - 0.1), ft(TOP_Z - 0.7)]) cube([ft(0.4), ft(1.6), ft(0.5)]);
    rod([0, pb + 1.3, TOP_Z - 0.7], [0, r0 + 0.7 + 10 * cos(50) - 0.1, SP_Z + 10 * sin(50)], th(0.08, 0.6));
    rod([0, pb + 1.3, TOP_Z - 0.7], [0, pb + 1.3, 6.0], th(0.08, 0.6));
    translate([0, ft(pb + 1.3), ft(5.0)]) cylinder(d = ft(1.0), h = ft(1.0), $fn = 12);
    // ladder: deck to the roof edge on the -x side, then from the ground to the deck
    lr = th(2 * IN, 0.6); rung = th(1 * IN, 0.5);
    for (s = [-1, 1]) {
        rod([-(r_at(-CHIME) + 0.7), s * 0.75, DECK], [-(R_IN_T + STAVE + 0.7), s * 0.75, TOP_Z + 0.6], lr);
        rod([-(R_OUT + 1.2), s * 0.75, 0], [-(R_TOP + 1.3), s * 0.75, DECK], lr);
    }
    for (z = [DECK + 1 : 1 : TOP_Z]) {
        x = -(r_at(z - DECK - CHIME) + 0.7);
        rod([x, -0.75, z], [x, 0.75, z] + [0.001, 0, 0], rung);
    }
    for (z = [1 : 1 : DECK - 0.5]) {
        x = -(R_OUT + 1.2 + (R_TOP + 1.3 - R_OUT - 1.2) * z / DECK);
        rod([x, -0.75, z], [x, 0.75, z] + [0.001, 0, 0], rung);
    }
}

module tank_all() { piers(); tower(); tank(); roof(); spout(); }

module half(n) {
    if (n == 0) children();
    else intersection() {
        children();
        translate([n == 1 ? 0 : -ft(100), -ft(100), -ft(10)]) cube([ft(100), ft(200), ft(100)]);
    }
}

if (PART == "all") tank_all();
else if (PART == "piers") half(HALF) { piers(); paint("foundation") translate([0, 0, -ft(0.3) - 1]) rotate(22.5) cylinder(r = ft(R_OUT + 1.1), h = 1, $fn = 8); }
else if (PART == "tower") half(HALF) translate([0, 0, -ft(PIER_H)]) tower();
else if (PART == "tank")  half(HALF) translate([0, 0, -ft(DECK)]) tank();
else if (PART == "roof")  half(HALF) translate([0, 0, ft(TOP_Z + ROOF_R + 1.5)]) mirror([0, 0, 1]) roof();
else if (PART == "details") spout();
