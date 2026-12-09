// =====================================================================
//  MILWAUKEE ROAD - SEABURY BRIDGE EE-70A, near OAKESDALE (Seabury), WASH.
//  Steel Pratt through truss on concrete piers, with concrete arch approaches,
//  over the Spokane & Inland Empire interurban (later Great Northern / BN branch)
//  and a farm road, in the North Fork Pine Creek valley. A "three-level crossing".
//  Built about 1914-15 to replace a 46-span timber trestle (721 ft long, 67 ft high).
//  Survives (2016, 2025 photos) on the Palouse to Cascades State Park Trail,
//  47.1996 N, 117.2063 W. The interurban is gone; the farm road still runs under it.
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL, for review.
//
//  KNOWN (published):
//    - Bridge EE-70 (MPL MRB00130 and MRB00130_02, "Taken in May 1915"; public domain
//      in the US). Later split into EE-70A (this bridge) and EE-70B, a Y-shaped concrete
//      arch culvert (148 ft main barrel, branches 108 and 133 ft) - not modelled.
//    - EE-70A: 130 ft steel span with two concrete approaches, 86 ft and 66 ft
//      (Cascade Rail Foundation, milwelectric.org Palouse to Cascades virtual tour).
//    - Photos 1915, 1975, 1976, 1979, 2007, 2016, 2025: 5-panel riveted Pratt through
//      truss with inclined end posts, X counters in the centre panel, latticed portals
//      and lattice sway struts at every top panel point; each approach has two
//      round arches; pipe railings on the approaches; open-deck ties on the truss.
//  ESTIMATE (no drawing yet - TDQ):
//    - 5 panels of 26 ft; truss centres 17 ft; 33 ft from the bottom of the bottom chord
//      to the top of the top chord (1979 Harrop photo scaled from the SD40-2s:
//      top chord about 29 ft above the rail).
//    - All member sizes; floor beams 4.5 ft deep, stringers 3 ft, 6.5 ft apart.
//    - Rail 60 ft above the farm road (old trestle 67 ft high over the creek bed;
//      1975 photo). Interurban rail 24 ft up, on a pile trestle along the valley.
//    - Approach layout from the 1975 broadside photo: west (86 ft) = truss pier 10,
//      arch 22, pier 7, arch 22, abutment 27; east (66 ft) = truss pier 10, arch 20,
//      pier 6, arch 20, abutment 10. Arch crowns 15 ft below the rail, semicircular.
//      Which end is west follows the 1979 photo of westbound 201 (longer approach west).
//    - Concrete widths (approach 16 ft over the spandrels, truss piers 22 ft),
//      pier batter 1:24, fill slopes about 1.3:1, the interurban trestle (in reality
//      skewed under the east half; here square to the valley, SKEW sets the angle).
//
//  Stand-alone file (no includes, no BOSL2), so it is already a kit file.
//  Built in feet: x along the Milwaukee (x = 0 at the west truss bearing, x = L at the
//  east one), y across (y < 0 = south side), z = 0 is the farm road in the valley.
//  SCALE: 29 = G (1:29), 48 = O, 87 = HO.
//  ERA = "railroad" (ties, guard timbers, rails; ballast on the approaches) or
//        "trail" (plank deck on the truss, gravel on the approaches, no interurban).
//  SCENE = true adds the valley fill (ground) and the interurban trestle to PART "all".
//  PART = "all" (assembled, coloured) or a print piece, laid flat on the bed:
//    "truss_side"  one truss side (print 2), outer face down. PIECES / PIECE cut it along
//                  the track, LEVELS / LEVEL across its height (G: 10 pieces x 2 levels).
//    "floor"       floor beams, stringers, ties (railroad) or planks (trail), upside down.
//    "top_lateral" top strut flanges and X laterals, flat, one piece per PIECE.
//    "sway"        one lattice sway strut with knee braces (print 4).
//    "portal"      one latticed portal with knee braces (print 2).
//    "approach_w" / "approach_e"  concrete arch approach, upright; PIECES along, LEVELS up.
//    "pier"        one truss pier with backwall (print 2; the east one mirrored with
//                  MIRROR = true), upright; LEVELS up; G also YSPLIT = 1 / 2.
//    "shoe"        one bearing shoe (print 4).
//    "railing"     approach pipe railing strip, one side, 20 ft long (print as needed).
//    "int_bent"    interurban pile bent, flat (print 7).
//    "int_span"    interurban 15 ft span, stringers and ties, upside down (print 6).
//    Rails are commercial rail (code 100 HO, 148 O, 250 G).
//  PAINT = "" all, or one of steel, concrete, ties, rail, ballast, planks, railing,
//  timber, ground, road (render script).
// =====================================================================
SCALE  = 87;
PART   = "all";
PIECES = 1;
PIECE  = 1;
LEVELS = 1;
LEVEL  = 1;
MIRROR = false;
YSPLIT = 0;      // 1 / 2 = south / north half across the track (G piers)
ERA    = "railroad";
SCENE  = true;
SKEW   = 0;      // interurban angle to the valley (deg)
PAINT  = "";

COL_STEEL = "#2E2C2A";   // 1975-79 photos: black; 2016: rusty (render script overrides)
COL_CONC  = "#B8B2A6";
COL_TIES  = "#4A3A2C";
COL_RAIL  = "#5A4A40";
COL_BALL  = "#7C766C";
COL_PLNK  = "#8C7A62";
COL_RAILG = "#3A3836";
COL_TIMB  = "#5B4A3A";
COL_GRND  = "#8C8458";
COL_ROAD  = "#A89C84";
PAINTS = [["steel", COL_STEEL], ["concrete", COL_CONC], ["ties", COL_TIES], ["rail", COL_RAIL],
          ["ballast", COL_BALL], ["planks", COL_PLNK], ["railing", COL_RAILG], ["timber", COL_TIMB],
          ["ground", COL_GRND], ["road", COL_ROAD]];
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0]) children(); }

IN = 1 / 12;
K  = 304.8 / SCALE;                       // mm per real foot
function minft(mm) = mm / K;              // smallest printable size, in real feet
function th(real_ft, mm) = max(real_ft, minft(mm));
module feet() scale(K) children();

// ---------- truss (estimates, see header) ----------
L   = 130;              // bearing to bearing (published)
NP  = 5;
P   = L / NP;           // 26 ft panels
function nx(i) = i * P;
TC  = 17;               // truss centres
H   = 33;               // bottom of bottom chord to top of top chord
BCD = 2.0;   BCW = 14 * IN;        // bottom chord depth, width across
TCD = 20 * IN; TCW = 24 * IN;      // top chord / end post depth, width across
zb  = BCD / 2;  zt = H - TCD / 2;  // chord centre lines
POST_W = 14 * IN;  POST_T = 14 * IN;   // posts at panel points 2, 3
HIP_W  = th(10 * IN, 0.6);  HIP_T = 10 * IN;   // hip verticals (1, 4)
DIA_W  = 12 * IN;  DIA_T = 12 * IN;    // main diagonals
CTR_W  = th(7 * IN, 0.6);  CTR_T = th(7 * IN, 0.6);   // counters
GUS    = th(2 * IN, 0.4);              // gusset plate thickness (outer face)

// ---------- floor and track (local z = 0 at the bottom of the bottom chord) ----------
FB_Z0 = -1.5;  FB_H = 4.5;  FB_W = 14 * IN;       // floor beams
STR_Z0 = 0.25; STR_H = 3.0; STR_W = 14 * IN; STR_Y = 3.25;   // stringers
TIE_Z0 = STR_Z0 + STR_H;
TIE_H = 8 * IN;  TIE_W = 8 * IN;  TIE_L = 10;  TIE_SP = 14 * IN;
RAIL_HT = 6 * IN;  GAUGE = 56.5 * IN;  RAIL_HEAD = th(2.75 * IN, 0.5);
GUARD_W = 8 * IN;  GUARD_H = 6 * IN;  GUARD_Y = 4.25;
RAIL_LOCAL = TIE_Z0 + TIE_H + RAIL_HT;           // rail top above chord bottom
PLANK_T = 4 * IN;

RAIL_Z = 60;                       // rail above the farm road
TZ     = RAIL_Z - RAIL_LOCAL;      // bottom of the bottom chord
SHOE_H = 1.25;
SEAT_Z = TZ - SHOE_H;              // bridge seat on the piers

// ---------- concrete approaches ----------
BALLAST = 1.0;
DECK_TOP = RAIL_Z - RAIL_HT - TIE_H - BALLAST;   // concrete deck (trough floor)
PARA_H = 1.5;  PARA_T = 1.25;                    // parapet above the deck, thickness
WA = 16;                                         // over the spandrel walls
COPE_D = 1.5;  COPE_P = 0.3;                     // coping band depth, projection
CROWN_Z = RAIL_Z - 15;                           // underside of the arch crowns
BASE_Z = RAIL_Z - 36;                            // foot of the approach piers (top of fill)
RING = 1.5;                                      // arch ring width
// [x0, x1] of each part, west then east
PIER_X  = [[-8, 2], [L - 2, L + 8]];
ARCHES  = [[[-30, -8], [-59, -37]], [[L + 8, L + 28], [L + 34, L + 54]]];
APIERS  = [[[-37, -30]], [[L + 28, L + 34]]];
APP_X   = [[-86, -8], [L + 8, L + 64]];
PIER_W  = 22;                                    // truss pier across the track, at the top
BATTER  = 1 / 24;
BACKW   = 3;                                     // backwall thickness along x

// ---------- interurban (Spokane & Inland Empire) ----------
INT_X = 62;  INT_RAIL = 24;  INT_SPAN = 15;  INT_N = 6;
INT_CAP_TOP = INT_RAIL - RAIL_HT - TIE_H - 16 * IN;
INT_PILES = [-5, -1.75, 1.75, 5];
PILE_D = th(13 * IN, 1.0);

module bar(a, b, s) hull() { translate(a) cube(s, center = true); translate(b) cube(s, center = true); }
// member in the x-z plane from a to b ([x, z]); in-plane width w, thickness t across from y = w0
module mem(a, b, w, t, w0 = 0) {
    dx = b[0] - a[0]; dz = b[1] - a[1]; len = sqrt(dx * dx + dz * dz);
    translate([a[0], w0, a[1]]) rotate([0, -atan2(dz, dx), 0]) translate([0, 0, -w / 2]) cube([len, t, w]);
}
module memx(a, b, w, t, w0 = 0, e = 0.5) {
    dx = b[0] - a[0]; dz = b[1] - a[1]; len = sqrt(dx * dx + dz * dz);
    ux = dx / len; uz = dz / len;
    mem([a[0] - ux * e, a[1] - uz * e], [b[0] + ux * e, b[1] + uz * e], w, t, w0);
}

// ---------- one truss side: outer face at y = 0, members going +y (inward) ----------
module truss_side() paint("steel") {
    translate([-1.2, 0, 0]) cube([L + 2.4, BCW, BCD]);                         // bottom chord
    translate([P - 0.4, 0, H - TCD]) cube([L - 2 * P + 0.8, TCW, TCD]);       // top chord
    for (m = [0, 1]) let(x0 = m ? L + 0.6 : -0.6, x1 = m ? L - P : P)         // end posts
        memx([x0, zb], [x1, zt], TCD, TCW, 0, 0.6);
    for (i = [1 : NP - 1]) let(hip = i == 1 || i == NP - 1)                  // verticals
        translate([nx(i) - (hip ? HIP_W : POST_W) / 2, 0, BCD - 0.1]) cube([hip ? HIP_W : POST_W, hip ? HIP_T : POST_T, H - TCD - BCD + 0.2]);
    memx([nx(1), zt], [nx(2), zb], DIA_W, DIA_T, 0, 0.4);                      // main diagonals
    memx([nx(4), zt], [nx(3), zb], DIA_W, DIA_T, 0, 0.4);
    memx([nx(2), zt], [nx(3), zb], DIA_W, DIA_T, 0, 0.4);                      // centre panel X
    memx([nx(3), zt], [nx(2), zb], CTR_W, CTR_T, 0, 0.4);
    // gusset plates on the outer face at the panel points and the shoes
    for (i = [0 : NP]) {
        translate([nx(i) - 2.0, -GUS, -0.3]) cube([4.0, GUS, BCD + 2.0]);
        if (i > 0 && i < NP) translate([nx(i) - 2.0, -GUS, H - TCD - 1.6]) cube([4.0, GUS, TCD + 1.6]);
    }
    // cover-plate rivet line on the top chord / end posts (a raised strip on top)
    translate([P - 0.4, TCW / 2 - 0.2, H - 0.01]) cube([L - 2 * P + 0.8, 0.4, th(1 * IN, 0.2)]);
}

// ---------- lattice girder in a plane: u across (0..w), v down (0..d), thickness t ----------
module lattice(w, d, t, fl = 0.55, lb = 0.3) {
    cube([w, fl, t]);                                    // top flange
    translate([0, d - fl, 0]) cube([w, fl, t]);          // bottom flange
    n = max(2, round(w / d));                            // lacing bays
    for (k = [0 : n - 1]) let(a = k * w / n, b = (k + 1) * w / n) {
        bar([a, fl / 2, t / 2], [b, d - fl / 2, t / 2], [th(lb, 0.5), th(lb, 0.5), t]);
        bar([b, fl / 2, t / 2], [a, d - fl / 2, t / 2], [th(lb, 0.5), th(lb, 0.5), t]);
    }
    cube([0.5, d, t]);  translate([w - 0.5, 0, 0]) cube([0.5, d, t]);
}
YI = TC / 2 - TCW / 2;          // inner face of the top chord / end posts (|y|)
SWAY_D = 3.0;  PORT_D = 4.0;  KNEE = 6.5;  BR_T = 8 * IN;
// sway strut: u across (-YI..YI), v down from the underside of the top chord
module sway_flat() {
    translate([-YI, 0, 0]) lattice(2 * YI, SWAY_D, BR_T);
    for (s = [-1, 1]) bar([s * (YI - 0.3), KNEE, BR_T / 2], [s * (YI - KNEE * 0.6), SWAY_D - 0.3, BR_T / 2], [th(0.5, 0.6), th(0.5, 0.6), BR_T]);
}
module portal_flat() {
    translate([-YI, 0, 0]) lattice(2 * YI, PORT_D, BR_T, 0.7, 0.35);
    for (s = [-1, 1]) bar([s * (YI - 0.3), KNEE + 1.5, BR_T / 2], [s * (YI - KNEE * 0.7), PORT_D - 0.3, BR_T / 2], [th(0.6, 0.6), th(0.6, 0.6), BR_T]);
}
module sway_in_place(i) multmatrix([[0, 0, 1, nx(i) - BR_T / 2], [1, 0, 0, 0], [0, -1, 0, H - TCD], [0, 0, 0, 1]]) sway_flat();
module portal_in_place(m) {
    x0 = m ? L + 0.6 : -0.6;  x1 = m ? L - P : P;
    dx = x0 - x1; dz = zb - zt; len = sqrt(dx * dx + dz * dz);
    // columns: u -> y, v -> down the end post, w -> along the track (inward)
    multmatrix([[0, dx / len, m ? -1 : 1, x1], [1, 0, 0, 0], [0, dz / len, 0, zt], [0, 0, 0, 1]])
        translate([0, 0.8, -BR_T / 2]) portal_flat();
}
// top laterals: strut top flanges at each top panel point + X bracing, at the top chord
LAT_Z = H - TCD;  LAT = th(6 * IN, 0.7);  LAT_T = th(5 * IN, 0.6);
module top_lateral() {
    for (i = [1 : NP - 1]) translate([nx(i) - 0.5, -YI, LAT_Z]) cube([1.0, 2 * YI, LAT_T]);
    for (i = [1 : NP - 2]) for (s = [-1, 1])
        bar([nx(i), s * (YI - 0.3), LAT_Z + LAT_T / 2], [nx(i + 1), -s * (YI - 0.3), LAT_Z + LAT_T / 2], [LAT, LAT, LAT_T]);
}

// ---------- floor system ----------
module floor_sys(rails = true, inner = false) {
    yo = inner ? TC / 2 - BCW / 2 - 0.02 : TC / 2 + BCW / 2;
    paint("steel") {
        for (i = [0 : NP]) translate([nx(i) - FB_W / 2, -yo, FB_Z0]) cube([FB_W, 2 * yo, FB_H]);
        for (s = [-1, 1]) translate([-0.6, s * STR_Y - STR_W / 2, STR_Z0]) cube([L + 1.2, STR_W, STR_H]);
        // bottom lateral bracing between the floor beams
        for (i = [0 : NP - 1]) for (s = [-1, 1])
            bar([nx(i), s * (yo - 0.5), FB_Z0 + 0.15], [nx(i + 1), -s * (yo - 0.5), FB_Z0 + 0.15], [th(0.4, 0.6), th(0.4, 0.6), th(0.3, 0.4)]);
    }
    deck_top(-1.0, L + 1.0, TIE_Z0, rails, !inner);
}
module deck_top(x0, x1, z0, rails = true, guards = true) {
    if (ERA == "railroad") {
        paint("ties") for (x = [x0 + TIE_W / 2 : TIE_SP : x1 - TIE_W / 2])
            translate([x - TIE_W / 2, -TIE_L / 2, z0]) cube([TIE_W, TIE_L, TIE_H]);
        if (guards) paint("timber") for (s = [-1, 1]) translate([x0, s * GUARD_Y - GUARD_W / 2, z0 + TIE_H]) cube([x1 - x0, GUARD_W, GUARD_H]);
        if (rails) paint("rail") for (s = [-1, 1]) translate([x0, s * (GAUGE / 2 + RAIL_HEAD / 2) - RAIL_HEAD / 2, z0 + TIE_H])
            cube([x1 - x0, RAIL_HEAD, RAIL_HT]);
    } else {
        paint("ties") for (x = [x0 + TIE_W / 2 : TIE_SP * 1.6 : x1 - TIE_W / 2])
            translate([x - TIE_W / 2, -TIE_L / 2, z0]) cube([TIE_W, TIE_L, TIE_H]);
        paint("planks") translate([x0, -6, z0 + TIE_H]) cube([x1 - x0, 12, PLANK_T]);
    }
}

// ---------- concrete: one approach (m = 0 west, 1 east), in place ----------
function lerp(a, b, t) = a + (b - a) * t;
module arch_hole(a, extra = 0) {          // a = [x0, x1], through in y
    r = (a[1] - a[0]) / 2;  xc = (a[0] + a[1]) / 2;  zs = CROWN_Z - r;
    translate([xc, 0, zs]) rotate([90, 0, 0]) cylinder(r = r + extra, h = 60, center = true, $fn = 64);
    translate([a[0] - extra, -30, BASE_Z - 5]) cube([a[1] - a[0] + 2 * extra, 60, zs - BASE_Z + 5]);
}
module approach(m) {
    xa = APP_X[m];
    paint("concrete") {
        difference() {
            union() {
                translate([xa[0], -WA / 2, BASE_Z]) cube([xa[1] - xa[0], WA, DECK_TOP + PARA_H - BASE_Z]);
                translate([xa[0], -WA / 2 - COPE_P, DECK_TOP + PARA_H - COPE_D]) cube([xa[1] - xa[0], WA + 2 * COPE_P, COPE_D]);
                // arch rings, slightly proud of the spandrels
                for (a = ARCHES[m]) intersection() {
                    difference() {
                        arch_hole(a, RING);
                        arch_hole(a);
                    }
                    translate([a[0] - RING, -WA / 2 - 0.25, CROWN_Z - (a[1] - a[0]) / 2]) cube([a[1] - a[0] + 2 * RING, WA + 0.5, 40]);
                }
                // pilasters at the arch piers
                for (p = APIERS[m]) translate([p[0] - 0.75, -WA / 2 - 0.4, BASE_Z]) cube([p[1] - p[0] + 1.5, WA + 0.8, DECK_TOP + PARA_H - COPE_D - BASE_Z]);
            }
            for (a = ARCHES[m]) arch_hole(a);
            // ballast trough between the parapets
            translate([xa[0] - 1, -WA / 2 + PARA_T, DECK_TOP]) cube([xa[1] - xa[0] + 2, WA - 2 * PARA_T, 10]);
        }
    }
}
module approach_top(m) {     // ballast, track, railings (not part of the concrete print)
    xa = APP_X[m];
    x0 = m ? L + 2 : -86;  x1 = m ? L + 64 : -2;
    if (ERA == "railroad") {
        paint("ballast") translate([x0, -WA / 2 + PARA_T, DECK_TOP]) cube([x1 - x0, WA - 2 * PARA_T, BALLAST]);
        deck_top(x0, x1, DECK_TOP + BALLAST, true, false);
    } else paint("ballast") translate([x0, -WA / 2 + PARA_T, DECK_TOP]) cube([x1 - x0, WA - 2 * PARA_T, BALLAST + TIE_H]);
    for (s = [-1, 1]) translate([0, s * (WA / 2 - PARA_T / 2), DECK_TOP + PARA_H]) pipe_railing(xa[0] + 0.5, xa[1] - 0.5);
}
// pipe railing on top of a parapet, centred on y = 0, from x0 to x1
RP = th(2.5 * IN, 0.45);
module pipe_railing(x0, x1) paint("railing") {
    n = max(1, round((x1 - x0) / 8));
    for (k = [0 : n]) translate([lerp(x0, x1, k / n) - RP / 2, -RP / 2, 0]) cube([RP, RP, 3.5]);
    for (z = [1.75, 3.5 - RP]) translate([x0 - RP / 2, -RP / 2, z]) cube([x1 - x0 + RP, RP, RP]);
}

// ---------- truss pier (m = 0 west, 1 east), in place ----------
module pier(m) paint("concrete") {
    px = PIER_X[m];  w = px[1] - px[0];  xc = (px[0] + px[1]) / 2;
    bb = SEAT_Z * BATTER;
    // battered shaft
    hull() {
        translate([px[0] - bb, -PIER_W / 2 - bb, 2]) cube([w + 2 * bb, PIER_W + 2 * bb, 0.01]);
        translate([px[0], -PIER_W / 2, SEAT_Z - COPE_D]) cube([w, PIER_W, 0.01]);
    }
    translate([px[0] - bb - 1, -PIER_W / 2 - bb - 1, 0]) cube([w + 2 * bb + 2, PIER_W + 2 * bb + 2, 2]);   // footing
    translate([px[0] - 0.5, -PIER_W / 2 - 0.5, SEAT_Z - COPE_D]) cube([w + 1, PIER_W + 1, COPE_D]);       // coping
    // backwall on the approach side, up to the underside of the ties
    bx = m ? px[1] - BACKW : px[0];
    translate([bx, -WA / 2, SEAT_Z - 0.1]) cube([BACKW, WA, DECK_TOP + BALLAST - SEAT_Z + 0.1]);
    translate([bx, -WA / 2, SEAT_Z - 0.1]) cube([BACKW, PARA_T, DECK_TOP + PARA_H - SEAT_Z + 0.1]);
    translate([bx, WA / 2 - PARA_T, SEAT_Z - 0.1]) cube([BACKW, PARA_T, DECK_TOP + PARA_H - SEAT_Z + 0.1]);
}
module shoe() paint("steel") {
    translate([-1.75, -1.5, 0]) cube([3.5, 3.0, 0.4]);
    translate([-1.0, -0.6, 0]) cube([2.0, 1.2, SHOE_H]);
}

// ---------- interurban pile trestle (along y at x = INT_X) ----------
module int_bent() paint("timber") {
    top = INT_CAP_TOP;
    for (y = INT_PILES) hull() {
        yb = abs(y) > 3 ? sign(y) * (abs(y) + top * 0.2) : y;
        translate([0, yb, 0]) cylinder(d = PILE_D, h = 0.01, $fn = 10);
        translate([0, y, top - 1]) cylinder(d = PILE_D, h = 0.01, $fn = 10);
    }
    translate([-0.5, -6.5, top - 1]) cube([1.0, 13, 1.0]);
    for (l = [[1.5, top / 2], [top / 2, top - 1.6]]) for (s = [-1, 1])
        bar([-PILE_D / 2 - 0.15, s * (5 + (top - l[0]) * 0.2), l[0]], [-PILE_D / 2 - 0.15, -s * (5 + (top - l[1]) * 0.2), l[1]], [th(0.25, 0.6), th(0.8, 0.8), th(0.8, 0.8)]);
}
module int_span(len, rails = true) {
    paint("timber") for (s = [-1, 1]) translate([0, s * 2.4 - 0.6, INT_CAP_TOP]) cube([len, 1.2, 16 * IN]);
    if (rails) paint("ties") for (x = [0.4 : 1.25 : len - 0.4]) translate([x - TIE_W / 2, -4, INT_CAP_TOP + 16 * IN]) cube([TIE_W, 8, TIE_H]);
    if (rails) paint("rail") for (s = [-1, 1]) translate([0, s * (GAUGE / 2) - RAIL_HEAD / 2, INT_CAP_TOP + 16 * IN + TIE_H]) cube([len, RAIL_HEAD, RAIL_HT]);
}
module interurban() translate([INT_X, 0, 0]) rotate([0, 0, 90 + SKEW]) {
    y0 = -INT_N * INT_SPAN / 2;
    for (k = [0 : INT_N]) translate([y0 + k * INT_SPAN, 0, 0]) int_bent();
    translate([y0 - 20, 0, 0]) int_span(INT_N * INT_SPAN + 40);
}

// ---------- valley fill and road (scene only) ----------
// profile in x-z: full height beyond the abutments, BASE_Z through the arches,
// slopes down into the valley in front of the truss piers
FILL_TOP = DECK_TOP - 0.5;
module ground() {
    pts = [[-900, -2], [-900, FILL_TOP], [-86, FILL_TOP], [-62, BASE_Z], [-8, BASE_Z], [-8 + BASE_Z * 1.3, 0],
           [L + 8 - BASE_Z * 1.3, 0], [L + 8, BASE_Z], [L + 40, BASE_Z], [L + 64, FILL_TOP], [L + 900, FILL_TOP], [L + 900, -2]];
    paint("ground") difference() {
        translate([0, 900, 0]) rotate([90, 0, 0]) linear_extrude(1800) polygon(pts);
        for (m = [0, 1]) let(px = PIER_X[m]) translate([px[0] - 0.05, -PIER_W / 2 - 4, -5]) cube([px[1] - px[0] + 0.1, PIER_W + 8, 80]);
    }
    paint("road") translate([INT_X - 25, -900, 0]) cube([12, 1800, 0.15]);
}

// ---------- assembled ----------
module truss_in_place() translate([0, 0, TZ]) {
    paint("steel") {
        translate([0, -TC / 2 - BCW / 2, 0]) truss_side();
        translate([0, TC / 2 + BCW / 2, 0]) mirror([0, 1, 0]) truss_side();
    }
}
module truss_parts() translate([0, 0, TZ]) {
    paint("steel") {
        top_lateral();
        for (i = [1 : NP - 1]) sway_in_place(i);
        for (m = [0, 1]) portal_in_place(m);
    }
    floor_sys(true);
}
module scene() feet() {
    truss_in_place();
    truss_parts();
    for (m = [0, 1]) {
        pier(m);
        approach(m);
        approach_top(m);
        for (s = [-1, 1]) translate([m ? L : 0, s * 7.5, SEAT_Z]) shoe();
    }
    if (ERA == "railroad") deck_top(-5, 0, TIE_Z0 + TZ, true, false);
    if (ERA == "railroad") deck_top(L, L + 5, TIE_Z0 + TZ, true, false);
    if (SCENE) {
        ground();
        if (ERA == "railroad") interurban();
    }
}

// ---------- print pieces ----------
// generic cut: PIECES equal lengths over [a, b] along x; LEVELS equal heights over [c, d] in z
module xcut(a, b) {
    if (PIECES <= 1) children();
    else let(s = (b - a) / PIECES, lo = PIECE == 1 ? a - 500 : a + (PIECE - 1) * s, hi = PIECE == PIECES ? b + 500 : a + PIECE * s)
        intersection() { children(); translate([lo, -500, -500]) cube([hi - lo, 1000, 1000]); }
}
module zcut(c, d) {
    if (LEVELS <= 1) children();
    else let(s = (d - c) / LEVELS, lo = LEVEL == 1 ? c - 500 : c + (LEVEL - 1) * s, hi = LEVEL == LEVELS ? d + 500 : c + LEVEL * s)
        intersection() { children(); translate([-500, -500, lo]) cube([1000, 1000, hi - lo]); }
}
module ycut() {
    if (YSPLIT == 0) children();
    else intersection() { children(); translate([-500, YSPLIT == 1 ? -500 : 0, -500]) cube([1000, 500, 1000]); }
}
module print_part() feet() {
    if (PART == "truss_side")       // outer face (gussets) on the bed; side height becomes y
        translate([0, 0, GUS]) multmatrix([[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]])
            xcut(0, L) zcut(0, H) truss_side();
    else if (PART == "floor")
        translate([0, 0, TIE_Z0 + TIE_H + (ERA == "railroad" ? 0 : PLANK_T) - FB_Z0]) mirror([0, 0, 1]) translate([0, 0, -FB_Z0])
            xcut(0, L) floor_sys(false, true);
    else if (PART == "top_lateral") translate([0, 0, -LAT_Z]) xcut(P, L - P) top_lateral();
    else if (PART == "sway") sway_flat();
    else if (PART == "portal") portal_flat();
    else if (PART == "approach_w" || PART == "approach_e") let(m = PART == "approach_e" ? 1 : 0)
        translate([0, 0, -BASE_Z]) zcut(BASE_Z, DECK_TOP + PARA_H) xcut(APP_X[m][0], APP_X[m][1]) approach(m);
    else if (PART == "pier") mirror([MIRROR ? 1 : 0, 0, 0]) ycut() zcut(0, DECK_TOP + PARA_H) pier(0);
    else if (PART == "shoe") shoe();
    else if (PART == "railing")      // lying on its side
        rotate([-90, 0, 0]) pipe_railing(0, 20);
    else if (PART == "int_bent")
        translate([0, 0, PILE_D / 2]) multmatrix([[0, 1, 0, 0], [0, 0, 1, 0], [-1, 0, 0, 0], [0, 0, 0, 1]]) int_bent();
    else if (PART == "int_span") translate([0, 0, INT_CAP_TOP + 16 * IN + TIE_H]) mirror([0, 0, 1]) int_span(INT_SPAN, false);
}

if (PART == "all") scene(); else print_part();
echo(str("Seabury bridge EE-70A, 1:", SCALE, ": truss ", L * K, " mm long, ", H * K, " mm high, ",
         (TC + BCW) * K, " mm wide; rail ", RAIL_Z * K, " mm above the road; whole bridge ",
         (L + 64 + 86) * K, " mm; panel ", P, " ft; rail above chord bottom ", RAIL_LOCAL, " ft"));
