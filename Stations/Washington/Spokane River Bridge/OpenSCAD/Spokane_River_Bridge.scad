// =====================================================================
//  MILWAUKEE ROAD - SPOKANE RIVER BRIDGE EE-1406, near SPOKANE BRIDGE, WASH.
//  Spokane - Dishman - McGuires line (Coast Division 22nd Subdivision, the link from
//  Spokane to the Metaline Falls branch), crossing the Spokane River just east of the
//  Washington-Idaho line, beside today's I-90. Never electrified: no catenary.
//  Survives: the girder spans and piers carry a trail today (Google Earth 2024,
//  47.6957 N, 117.0396 W, a few hundred feet into Idaho).
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL for review. Grade C: one photo.
//
//  KNOWN:
//    - Bridge number EE-1406, "near Spokane Bridge, WA", photo dated 1920 (Milwaukee Public
//      Library, Milwaukee Road Photograph Collection MRAC 19, MRB00129, content.mpl.org
//      MilwRoad 6714; public domain in the US). It shows: four deck plate girder spans
//      on three slender concrete river piers and two heavier end piers; a concrete
//      arched viaduct at each end (two openings at the west end, five at the east end
//      running into the embankment); open-deck ties on the girders.
//    - USGS Liberty Lake 7.5' quad (1973): the C.M.St.P.&P. runs south of the river past
//      Spokane Bridge, crosses the river here and runs on north of I-90 toward Post Falls.
//    - Google Earth (Jul 2024 imagery, viewed from Shops 9 Dec 2026): four spans and three
//      river piers still stand, decked as a trail; the river is about 75 m (245 ft) wide.
//  ESTIMATE (flagged - no drawing found, all from the one photo and the aerial):
//    - girder spans 80 ft c/c bearings, girders 8 ft deep at 7 ft centres, stiffeners
//      at 5 ft, cross frames at 15-20 ft, bottom laterals; open deck of 8 x 10 in x 10 ft
//      ties at 14 in with 6 x 8 guard timbers.
//    - top of rail 32 ft above low water; girder seats 22.5 ft above low water.
//    - river piers 7 ft along the track at the top (1:24 batter), 18 ft across with
//      round ends, 1 ft coping; end piers 10 ft with a back wall up to the viaduct deck.
//    - viaducts: openings 22 ft clear, columns (full-width walls) 4 ft, 26 ft centres,
//      round haunches 4 ft, 3 ft deck at the crown, ballasted deck 16 ft wide between
//      1 ft parapets; west ground 12 ft, east ground 8 ft above low water; 8 ft end
//      blocks into the fills.
//    - trail era: plank/concrete deck and pipe railing (detail of today's deck not checked).
//    - colours: weathered concrete, black girders.
//
//  Stand-alone file (no includes, no BOSL2), so it is already a kit file.
//  Built in feet: x along the track from the west end (x = 0 at the west viaduct end),
//  y across (y < 0 = downstream/north side), z = 0 at low water.
//  SCALE: 29 = G (1:29), 48 = O, 87 = HO.
//  ERA  = "railroad" (ties, guards, rails, ballast) or "trail" (deck and railings).
//  PART = "all"        assembled, coloured (GROUND = 1 adds water and banks)
//         "span"       one girder span, upside down (tie tops on the bed). PIECES / PIECE
//                      cut it across: HO 2, O 3, G 5. Print 4 sets.
//         "laterals"   bottom lateral X bracing for one PIECE of a span, flat. Glue onto
//                      the bottom flanges. Print 4 sets.
//         "pier"       one river pier, standing on its footing (print 3).
//         "endpier"    one end pier with back wall, on its side (print 2; turn the east
//                      one round). TX / TZ tiles in G.
//         "viaduct_w" / "viaduct_e"  the arched viaduct body, on its side face (no
//                      overhangs). TX / TZ tiles.
//         "parapet_w" / "parapet_e"  one parapet strip, flat (print 2 each). TX tiles.
//         "railing"    trail-era railing for one span, flat (print 8). TX tiles.
//         "list"       echo the parts and sizes only.
//  Rails are commercial rail (code 100 HO, 148 O, 250 G); guard timbers strip wood.
//  PAINT = "" all, or one of concrete, steel, ties, rail, ballast, planks, railing,
//  water, ground (render script).
// =====================================================================
SCALE  = 87;
PART   = "all";
ERA    = "railroad";
PIECES = 1;
PIECE  = 1;
TX = -1; TZ = -1;          // tile numbers from 0; -1 = whole
BED_X = 240; BED_Y = 240;  // mm
CUT_X0 = 0; CUT_X1 = 0;    // mm; when CUT_X1 > CUT_X0 they replace the TX tile (cuts at viaduct columns)
GROUND = 0;
PAINT  = "";
$fn = 40;

COL_CONC = "#A9A497";  COL_STEEL = "#2B2B2B";  COL_TIES = "#4A3A2C";  COL_RAIL = "#5A4A40";
COL_BAL  = "#77726A";  COL_PLNK = "#8C7A62";   COL_RLG = "#5E6366";
COL_WATER = "#3E5560"; COL_GROUND = "#7D7458";
PAINTS = [["concrete", COL_CONC], ["steel", COL_STEEL], ["ties", COL_TIES], ["rail", COL_RAIL],
          ["ballast", COL_BAL], ["planks", COL_PLNK], ["railing", COL_RLG],
          ["water", COL_WATER], ["ground", COL_GROUND]];
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0]) children(); }

IN = 1 / 12;
K  = 304.8 / SCALE;                 // mm per real foot
function minft(mm) = mm / K;
function th(real_ft, mm) = max(real_ft, minft(mm));
module feet() scale(K) children();

// ---------- levels (estimates) ----------
RAIL_Z  = 32;
RAIL_HT = 6 * IN;  GAUGE = 56.5 * IN;  RAIL_HEAD = th(2.75 * IN, 0.5);
TIE_H = 8 * IN;  TIE_W = 10 * IN;  TIE_L = 10;  TIE_SP = 14 * IN;
GUARD_W = 8 * IN;  GUARD_H = 6 * IN;  GUARD_Y = 4.25;
TIE_Z0  = RAIL_Z - RAIL_HT - TIE_H;          // underside of ties = top of girder flange

// ---------- girder spans ----------
NSPAN = 4;
SPAN  = 80;                    // c/c bearings
GL    = SPAN - 1;              // girder length
GD    = 8;                     // girder depth over flanges
GC    = 7;                     // girder centres
FL_W  = 16 * IN;  FL_T = th(1.5 * IN, 0.6);
WEB_T = th(0.6 * IN, 0.8);
ST_W  = 5 * IN;   ST_T = th(0.6 * IN, 0.6);  ST_SP = 5;
SEAT_Z = TIE_Z0 - GD - 0.3;    // top of pier coping (0.3 ft bearing shoe)

// ---------- piers ----------
WVIA_N = 2;  EVIA_N = 5;       // viaduct openings
VC = 26;  VCOL = 4;  VEND = 8; // viaduct bay centres, column, end block
X_P0 = VEND + WVIA_N * VC + 5; // centre of the west end pier
function xp(i) = X_P0 + i * SPAN;
X_P4 = xp(NSPAN);
P_TOP_L = 7;  P_TOP_W = 18;  P_BATTER = 1 / 24;  P_BASE = -0.5;  P_COPE = 1;
FOOT_Z = -1.5;  FOOT_PAD = 2;
EP_L = 10;  EP_W = 20;         // end pier at seat level
BACKWALL = 3;

// ---------- viaducts ----------
V_W    = 16;                   // body width
V_SLAB = RAIL_Z - RAIL_HT - TIE_H - 1.0;     // slab top under 1 ft of ballast
V_CROWN = V_SLAB - 3;          // top of opening
V_HAUNCH = 4;
PARA_T = 1;  PARA_H = 2.5;     // parapet on the slab edge
GZ_W = 12;  GZ_E = 8;          // ground under the viaducts
X_WV0 = 0;  X_WV1 = X_P0 - EP_L / 2;                     // west viaduct x range
X_EV0 = X_P4 + EP_L / 2;  X_EV1 = X_EV0 + 5 + EVIA_N * VC + VEND - 5;
TOTAL = X_EV1;

module bar(a, b, s) hull() { translate(a) cube(s, center = true); translate(b) cube(s, center = true); }

// ===================== girder span (local x 0..GL, girders at y = +-GC/2) =====================
module girder() {      // one girder, centred on y = 0, bottom at z = 0
    translate([0, -FL_W / 2, 0]) cube([GL, FL_W, FL_T]);
    translate([0, -FL_W / 2, GD - FL_T]) cube([GL, FL_W, FL_T]);
    translate([0, -WEB_T / 2, 0]) cube([GL, WEB_T, GD]);
    for (x = [0 : ST_SP : GL]) let(xx = min(max(x, 0.2), GL - 0.2 - ST_T), w = (x == 0 || x >= GL - 0.1) ? 2 : 1)
        for (s = [-1, 1]) translate([xx - (w - 1) * 0.25, s > 0 ? WEB_T / 2 : -WEB_T / 2 - ST_W, FL_T])
            cube([ST_T * w, ST_W, GD - 2 * FL_T]);
    // bearing shoes
    for (x = [0.4, GL - 2.4]) translate([x, -1, -0.3]) cube([2, 2, 0.3]);
}
CF_X = [for (i = [0 : 5]) 0.25 + i * (GL - 0.5 - ST_T) / 5];   // cross frames (ends + 4)
module cross_frames() {
    yi = GC / 2 - WEB_T / 2 - ST_W;
    m = th(4 * IN, 0.7);
    for (x = CF_X) {
        bar([x + ST_T / 2, -yi, FL_T + 0.3], [x + ST_T / 2, yi, GD - FL_T - 0.3], [m, m, m]);
        bar([x + ST_T / 2, yi, FL_T + 0.3], [x + ST_T / 2, -yi, GD - FL_T - 0.3], [m, m, m]);
        translate([x + ST_T / 2 - m / 2, -yi, FL_T]) cube([m, 2 * yi, m]);
        translate([x + ST_T / 2 - m / 2, -yi, GD - FL_T - m]) cube([m, 2 * yi, m]);
    }
}
module laterals() {    // flat X bracing between bottom flanges, z = 0..LT
    LT = th(3 * IN, 0.7);  m = th(5 * IN, 0.8);
    yi = GC / 2 + FL_W / 2 - 0.2;
    for (i = [0 : len(CF_X) - 2]) for (s = [-1, 1])
        bar([CF_X[i] + ST_T / 2, s * yi, LT / 2], [CF_X[i + 1] + ST_T / 2, -s * yi, LT / 2], [m, m, LT]);
    for (x = CF_X) translate([x + ST_T / 2 - m / 2, -yi, 0]) cube([m, 2 * yi, LT]);
}
module span_steel() paint("steel") {
    for (s = [-1, 1]) translate([0, s * GC / 2, 0]) girder();
    cross_frames();
}
module deck_top(x0, x1, z0, rails = true, guards = true) {   // z0 = underside of ties
    if (ERA == "railroad") {
        paint("ties") for (x = [x0 + TIE_W / 2 : TIE_SP : x1 - TIE_W / 2])
            translate([x - TIE_W / 2, -TIE_L / 2, z0]) cube([TIE_W, TIE_L, TIE_H]);
        if (guards) paint("ties") for (s = [-1, 1]) translate([x0, s * GUARD_Y - GUARD_W / 2, z0 + TIE_H]) cube([x1 - x0, GUARD_W, GUARD_H]);
        if (rails) paint("rail") for (s = [-1, 1]) translate([x0, s * (GAUGE / 2 + RAIL_HEAD / 2) - RAIL_HEAD / 2, z0 + TIE_H])
            cube([x1 - x0, RAIL_HEAD, RAIL_HT]);
    } else {
        paint("planks") translate([x0, -6, z0]) cube([x1 - x0, 12, TIE_H]);
    }
}
RAILING_H = 4.5;
module railing(x0, x1) paint("railing") {     // one side, in the x-z plane at y = 0
    p = th(3 * IN, 0.8);
    for (x = [x0 : 8 : x1 - p]) translate([x, -p / 2, 0]) cube([p, p, RAILING_H]);
    translate([x1 - p, -p / 2, 0]) cube([p, p, RAILING_H]);
    for (z = [1.5, 3.0, RAILING_H - p]) translate([x0, -p / 2, z]) cube([x1 - x0, p, p]);
}
module span_in_place(i, rails = true) {
    translate([xp(i) + 0.5, 0, SEAT_Z + 0.3]) {
        span_steel();
        deck_top(0, GL, GD, rails, true);
        if (ERA == "trail") for (s = [-1, 1]) translate([0, s * 5.8, GD + TIE_H]) railing(0, GL);
    }
}

// ===================== piers =====================
// rounded-end slab: length l (x), width w (y), round ends on +-y
module rslab(l, w, h) hull() for (s = [-1, 1]) translate([0, s * (w / 2 - l / 2), 0]) cylinder(d = l, h = h);
module pier() paint("concrete") {        // local: x = 0 pier centre, z real
    h = SEAT_Z - P_COPE - P_BASE;
    db = 2 * h * P_BATTER;
    translate([0, 0, FOOT_Z]) rslab(P_TOP_L + db + 2 * FOOT_PAD, P_TOP_W + db + 2 * FOOT_PAD, P_BASE - FOOT_Z);
    hull() {
        translate([0, 0, P_BASE]) rslab(P_TOP_L + db, P_TOP_W + db, 0.01);
        translate([0, 0, SEAT_Z - P_COPE - 0.01]) rslab(P_TOP_L, P_TOP_W, 0.01);
    }
    hull() {                              // coping, chamfered underside
        translate([0, 0, SEAT_Z - P_COPE]) rslab(P_TOP_L, P_TOP_W, 0.01);
        translate([0, 0, SEAT_Z - P_COPE + 0.5]) rslab(P_TOP_L + 1, P_TOP_W + 1, P_COPE - 0.5);
    }
}
// end pier, profile in x-z (back wall toward +x = the viaduct), extruded across y
module endpier_profile() {
    h = SEAT_Z - P_BASE;  db = 2 * h * P_BATTER;
    polygon([[-(EP_L + db) / 2 - FOOT_PAD, FOOT_Z], [(EP_L + db) / 2 + FOOT_PAD, FOOT_Z],
             [(EP_L + db) / 2 + FOOT_PAD, P_BASE], [(EP_L + db) / 2, P_BASE],
             [EP_L / 2, V_SLAB], [EP_L / 2 - BACKWALL, V_SLAB],
             [EP_L / 2 - BACKWALL, SEAT_Z], [-EP_L / 2, SEAT_Z],
             [-(EP_L + db) / 2, P_BASE], [-(EP_L + db) / 2 - FOOT_PAD, P_BASE]]);
}
module endpier() paint("concrete") rotate([90, 0, 0]) translate([0, 0, -EP_W / 2]) linear_extrude(EP_W) endpier_profile();

// ===================== viaducts =====================
// body profile in x-z from x = 0 (river end, against the end pier) to the land end;
// n openings, first column at the river end is the end pier itself
module opening(x0, w, zb, zt, r) hull() {
    translate([x0, zb - 1]) square([w, 0.01]);
    translate([x0 + r, zt - r]) circle(r = r);
    translate([x0 + w - r, zt - r]) circle(r = r);
}
module viaduct_profile(n, gz) difference() {
    L = 5 + n * VC + VEND - 5;
    translate([0, gz - 2]) square([L, V_SLAB - gz + 2]);
    for (k = [0 : n - 1]) opening(k * VC, VC - VCOL, gz, V_CROWN, V_HAUNCH);
}
function vlen(n) = n * VC + VEND;
module viaduct_body(n, gz) paint("concrete") rotate([90, 0, 0]) translate([0, 0, -V_W / 2]) linear_extrude(V_W) viaduct_profile(n, gz);
module parapet_strip(n) paint("concrete") cube([vlen(n) + BACKWALL, PARA_T, PARA_H]);   // runs on over the end pier back wall
module viaduct_deck(n) {      // ballast + track (railroad) or surface (trail) between parapets
    L = vlen(n);
    if (ERA == "railroad") {
        paint("ballast") translate([0, -V_W / 2 + PARA_T, V_SLAB]) cube([L, V_W - 2 * PARA_T, 1.0]);
        deck_top(0, L, V_SLAB + 1.0, true, false);
    } else {
        paint("planks") translate([0, -V_W / 2 + PARA_T, V_SLAB]) cube([L, V_W - 2 * PARA_T, 1.2]);
        for (s = [-1, 1]) translate([0, s * (V_W / 2 - PARA_T / 2), V_SLAB + PARA_H]) railing(0, L);
    }
}
module viaduct(n, gz) {
    viaduct_body(n, gz);
    for (s = [-1, 1]) translate([-BACKWALL, s > 0 ? V_W / 2 - PARA_T : -V_W / 2, V_SLAB]) parapet_strip(n);
    viaduct_deck(n);
}

// ===================== scene =====================
module scene() feet() {
    // west viaduct: river end at X_WV1, running west (mirror)
    translate([X_WV1, 0, 0]) mirror([1, 0, 0]) viaduct(WVIA_N, GZ_W);
    translate([X_EV0, 0, 0]) viaduct(EVIA_N, GZ_E);
    translate([xp(0), 0, 0]) mirror([1, 0, 0]) endpier();
    translate([xp(NSPAN), 0, 0]) endpier();
    for (i = [1 : NSPAN - 1]) translate([xp(i), 0, 0]) pier();
    for (i = [0 : NSPAN - 1]) span_in_place(i);
    if (GROUND == 1) {
        paint("water") translate([xp(0) + 6, -400, -0.2]) cube([xp(NSPAN) - xp(0) - 12, 800, 0.2]);
        paint("ground") {
            translate([-120, -400, -4]) cube([xp(0) + 126, 800, GZ_W + 4]);
            translate([xp(NSPAN) - 6, -400, -4]) cube([TOTAL - xp(NSPAN) + 160, 800, GZ_E + 4]);
            // fills at both ends
            hull() { translate([-120, -30, 0]) cube([120, 60, V_SLAB]); translate([-140, -60, 0]) cube([1, 120, GZ_W]); }
            translate([TOTAL, 0, 0]) hull() { translate([0, -30, 0]) cube([140, 60, V_SLAB]); translate([160, -60, 0]) cube([1, 120, GZ_E]); }
        }
    }
}

// ===================== print pieces =====================
function cut_x(k) = k <= 0 ? -50 : k >= PIECES ? GL + 50 : k * GL / PIECES;
module xcut() {
    if (PIECES <= 1) children();
    else intersection() {
        children();
        translate([cut_x(PIECE - 1), -100, -100]) cube([cut_x(PIECE) - cut_x(PIECE - 1), 200, 300]);
    }
}
// tile in the bed x-y plane (mm), after the part is laid out from the origin
module tile() {
    if (TX < 0 && TZ < 0 && CUT_X1 <= CUT_X0) children();
    else intersection() {
        children();
        translate([CUT_X1 > CUT_X0 ? CUT_X0 : TX < 0 ? -1e4 : TX * BED_X, TZ < 0 ? -1e4 : TZ * BED_Y, -1e4])
            cube([CUT_X1 > CUT_X0 ? CUT_X1 - CUT_X0 : TX < 0 ? 3e4 : BED_X, TZ < 0 ? 3e4 : BED_Y, 3e4]);
    }
}
SIDE = [[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]];   // (x, y, z) -> (x, z, y): lay on the side face
module print_part() {
    if (PART == "span") feet() xcut() translate([0, 0, GD + TIE_H]) mirror([0, 0, 1]) {
        span_steel();
        if (ERA == "railroad") deck_top(0, GL, GD, false, false);
        else paint("planks") translate([0, -6, GD]) cube([GL, 12, TIE_H]);
    }
    else if (PART == "laterals") feet() xcut() laterals();
    else if (PART == "pier") feet() translate([0, 0, -FOOT_Z]) pier();
    else if (PART == "endpier") tile() feet() translate([10, 0, 0]) multmatrix(SIDE) translate([0, 0, -FOOT_Z]) {
        translate([0, EP_W / 2, 0]) endpier();
    }
    else if (PART == "viaduct_w" || PART == "viaduct_e") let(n = PART == "viaduct_w" ? WVIA_N : EVIA_N, gz = PART == "viaduct_w" ? GZ_W : GZ_E)
        tile() feet() multmatrix(SIDE) translate([0, V_W / 2, 2 - gz]) viaduct_body(n, gz);
    else if (PART == "parapet_w" || PART == "parapet_e") let(n = PART == "parapet_w" ? WVIA_N : EVIA_N)
        tile() feet() multmatrix(SIDE) parapet_strip(n);
    else if (PART == "railing") tile() feet() multmatrix(SIDE) translate([0, th(3 * IN, 0.8) / 2, 0]) railing(0, GL);
}

if (PART == "all") scene();
else if (PART != "list") print_part();

echo(str("EE-1406 1:", SCALE, ": overall ", TOTAL * K, " mm; girder span ", GL * K, " x ", (GC + FL_W) * K,
    " mm, ", (GD + TIE_H) * K, " mm deep; river pier ", (SEAT_Z - FOOT_Z) * K, " mm high; end pier ",
    (V_SLAB - FOOT_Z) * K, " mm; west viaduct ", vlen(WVIA_N) * K, " x ", (V_SLAB - GZ_W + 2) * K,
    " mm; east viaduct ", vlen(EVIA_N) * K, " x ", (V_SLAB - GZ_E + 2) * K, " mm; width ", V_W * K,
    " mm; rail ", RAIL_Z * K, " mm above low water"));
