// =====================================================================
//  MILWAUKEE ROAD - COLUMBIA RIVER BRIDGE AT BEVERLY, WASH. - REPRESENTATIVE SECTION
//  One Warren deck-truss span + one Parker through-truss span + their concrete piers.
//  C.M.&St.P. Pacific Extension, built 1906-09 (steel by Pennsylvania Steel Co.; substructure
//  photos annotated "Bates & Rogers"), Coast Division electrified 1919-20, catenary down 1972,
//  line abandoned 1980. NRHP 82004214 (1982). Rebuilt as the Palouse to Cascades State Park
//  Trail bridge, reopened April 2022.  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL for review.
//
//  KNOWN (sources in ../README.md):
//    - steel, 14 Warren deck truss spans, one Parker through truss over the navigation channel,
//      deck plate girder approaches; concrete piers "85 ft above the river" (NRHP / Wikipedia);
//      just over 3,000 ft long (Bridgehunter's Chronicles 2023, Exeltech).
//    - catenary supports added 1919-20, wire removed 1972, supports left in place (NRHP).
//    - 2022 trail deck: precast concrete deck panels in place of the ties, open wire-fabric
//      railing 64 in high (Exeltech; Bridgehunter's Chronicles).
//  MEASURED on Esri satellite imagery (z19, about 0.2 m/px, downloaded on Shops 9 Dec 2026),
//  pier to pier along the deck, +/- 3 ft:
//      west girder approach 97 + 77 ft, seven deck spans of 158-160 ft, three of 218-220 ft,
//      THROUGH SPAN 269 ft, then 219 ft, two more 160 ft deck spans and the SR 243 girder.
//      Panel points seen from above: deck trusses about 26.7 ft (160 ft = 6 panels) and
//      27.5 ft (220 ft = 8 panels); through truss about 26.9 ft (10 panels).
//  SEEN in photos (MPL 6906 Jan 1909; brownlg34 1970s; D. Honan 2007; T. Roan 2006, Flickr):
//    - deck trusses are Warren WITH verticals, top chord under the deck, laced members, two
//      truss lines on separate shoe blocks; piers are battered concrete shafts with round ends
//      and a coping; the pier beside the through span is stepped: the deck truss bears on a
//      ledge and an upper block carries the through truss shoes much higher.
//    - through truss: polygonal top chord (Parker), inclined end posts, lattice portal.
//    - catenary: steel two-pole frames standing outside both trusses with a cross girder over
//      the track, at the piers and between; no poles on the through span.
//  ESTIMATED (no drawing yet - TDQ; check against ICC valuation / bridge records):
//    - deck truss depth 26 ft (160) / 30 ft (220) between chord centres, truss centres 16 ft;
//      through truss 32 ft at the hips, 40 ft at mid-span, truss centres 18 ft; member sizes;
//      floor system (stringers 3-4 ft, floorbeams); shoe heights 2 1/2 ft; pier tops 10 x 26 ft,
//      batter 1 in 24, copings; the gap between deck and through bearings on a stepped pier
//      (9 ft); the catenary frame design and its spacing; wire heights on the spans.
//    - RAIL_H (top of rail above the water): about 50 ft today over the Wanapum pool (photo
//      proportions, 2006-07); about 95 ft above the 1909 river at low water (estimate).
//
//  Stand-alone file (no includes, no BOSL2), so it is already the kit file for every scale.
//  Built in feet: x along the track (deck span bearings at x = 0 and DECK), y across
//  (y < 0 = downstream / south), z = 0 at the water (pier footings go 3 ft below).
//  SCALE: 29 = G (1:29), 48 = O (1:48), 87 = HO (1:87).
//  DECK   = 220 (the long deck spans either side of the through span; default) or 160.
//  ERA    = "1909" (as built, no wire), "electric" (1920-1972, catenary), "trail" (2022 deck).
//  PART   = "all" (assembled scene, coloured) or one print piece laid flat on the bed:
//    "dt_side"   deck truss side frame (2 per deck span). PIECES / PIECE cut it at panel points
//                (evenly if PIECES > panels); ZPIECES / ZPIECE cut it in height bands (O, G).
//    "dt_sway"   deck truss cross frame at a vertical (one per panel point: 7 or 9);
//                HALF = 1 / 2 prints one half (G), as for "tt_toplat".
//    "dt_lat"    top or bottom lateral bracing (2 per span), flat; PIECES as dt_side.
//    "dt_floor"  floorbeams, stringers and ties (or 2022 slab), printed upside down; PIECES.
//    "tt_side"   through truss side frame (2). PIECES / PIECE cut at panel points.
//    "tt_portal" end portal (2), flat.
//    "tt_strut"  top strut with knee braces (7, at U2 - U8), flat.
//    "tt_toplat" top lateral X of one panel, PANEL = 1..8 (between U1-U2 ... U8-U9), flat.
//    "tt_floor"  floorbeams, stringers, bottom laterals and ties/slab, upside down; PIECES.
//    "pier"      PIER = "deck" (between deck spans) or "junction" (beside the through span),
//                upright; LIFT = 1..n prints one lift of the shaft (0 = whole pier);
//                PHALF = 1 / 2 prints one half (cut on the track centre line, G).
//    "shoe"      one bearing shoe (4 per span).
//    "frame"     catenary two-pole frame (electric and trail eras), flat.
//    "railing"   2022 trail railing panel strip, flat; PIECES.
//  PAINT = "" all, or one of steel, concrete, ties, rail, wire, slab, railing (render script).
// =====================================================================
SCALE  = 87;
PART   = "all";
DECK   = 220;
ERA    = "electric";
RAIL_H = 50;
PIECES = 1;
PIECE  = 1;
PANEL  = 1;
ZPIECES = 1;
ZPIECE = 1;
PIER   = "deck";
LIFT   = 0;
PHALF  = 0;
HALF   = 0;
PAINT  = "";

COL_STEEL = ERA == "trail" ? "#5E3A27" : "#262422";   // black in railroad days, rust-brown today
COL_CONC  = "#B3AC9F";
COL_TIES  = "#4A3A2C";
COL_RAIL  = "#5A4A40";
COL_WIRE  = "#B87333";
COL_SLAB  = "#C2BEB4";
COL_RAILG = "#3A3A3A";
PAINTS = [["steel", COL_STEEL], ["concrete", COL_CONC], ["ties", COL_TIES], ["rail", COL_RAIL],
          ["wire", COL_WIRE], ["slab", COL_SLAB], ["railing", COL_RAILG]];
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0]) children(); }

IN = 1 / 12;
K  = 304.8 / SCALE;                       // mm per real foot
function minft(mm) = mm / K;              // smallest printable size, in real feet
function th(real_ft, mm) = max(real_ft, minft(mm));
module feet() scale(K) children();
module bar(a, b, s) hull() { translate(a) cube(s, center = true); translate(b) cube(s, center = true); }

// ---------- members (in-plane width W, out-of-plane thickness T) ----------
CH_W  = th(24 * IN, 1.4);  CH_T  = th(22 * IN, 1.4);   // chords, end posts
PO_W  = th(16 * IN, 1.0);  PO_T  = th(16 * IN, 1.2);   // posts, diagonals
LA_W  = th(8 * IN, 0.8);   LA_T  = th(6 * IN, 0.8);    // laterals, sway bracing

// ---------- track ----------
RAIL_HT = 6 * IN;  GAUGE = 56.5 * IN;  RAIL_HEAD = th(2.75 * IN, 0.5);
TIE_H = 8 * IN;  TIE_W = 8 * IN;  TIE_L = 10;  TIE_SP = 14 * IN;
GUARD_W = 8 * IN;  GUARD_H = 6 * IN;  GUARD_Y = 3.5;
TIE_Z = RAIL_H - RAIL_HT - TIE_H;         // bottom of ties = top of stringers
STR_Y = 3.25;  STR_W = th(14 * IN, 0.9);  // stringer centres +/- y
SHOE_H = 2.5;  SHOE_X = 3;  SHOE_Y = 3.5;

// ---------- deck truss (estimates, see header) ----------
DT_L = DECK;
DT_N = DECK == 160 ? 6 : 8;
DT_D = DECK == 160 ? 26 : 30;             // chord centre to chord centre
DT_W = 16;                                // truss centres
DT_P = DT_L / DT_N;
DT_FB = 3;                                // floorbeam on the top chord, stringers framed flush
DT_TC = TIE_Z - DT_FB - CH_W / 2;         // top chord centre
DT_BC = DT_TC - DT_D;
DT_SEAT = DT_BC - CH_W / 2 - SHOE_H;      // pier top under a deck span

// ---------- through truss ----------
TT_L = 269;  TT_N = 10;  TT_P = TT_L / TT_N;
TT_W = 18;
TT_HE = 32;  TT_HM = 40;                  // hip and mid-span heights, chord centres
TT_FB = 4.5;                              // floorbeam depth (stringers 3.5 ft framed flush)
TT_BC = TIE_Z - TT_FB + 0.5;              // bottom chord centre (floorbeam hangs a little lower)
TT_SEAT = TT_BC - CH_W / 2 - SHOE_H;
function tt_h(i) = (i <= 0 || i >= TT_N) ? 0 : TT_HE + (TT_HM - TT_HE) * sin(180 * (i - 1) / (TT_N - 2));
JG = 9;                                   // deck bearing to through bearing on a stepped pier
X_TT = DT_L + JG;                         // through span bearings at X_TT and X_TT + TT_L

// ---------- piers ----------
PIER_W = 10;  PIER_LEN = 26;  BATTER = 1 / 24;  COPE_H = 1.5;  COPE_O = 0.75;  FOOT = -3;

// =====================================================================
//  TRUSS SIDE FRAMES, drawn in the x-z plane (local: x along, z up, centre line y = 0)
// =====================================================================
module dt_side_raw() {                    // Warren with verticals; z = 0 at bottom chord centre
    s1 = [CH_W, CH_T, CH_W];  s2 = [PO_W, CH_T, PO_W];
    bar([-1, 0, 0], [DT_L + 1, 0, 0], s1);                        // bottom chord
    bar([-1, 0, DT_D], [DT_L + 1, 0, DT_D], s1);                  // top chord
    for (i = [0 : DT_N]) bar([i * DT_P, 0, 0], [i * DT_P, 0, DT_D], i == 0 || i == DT_N ? s1 : s2);
    for (i = [0 : DT_N - 1]) let(a = i * DT_P, b = (i + 1) * DT_P)
        if (i % 2 == 0) bar([a, 0, DT_D], [b, 0, 0], s2); else bar([a, 0, 0], [b, 0, DT_D], s2);
}
module tt_side_raw() {                    // Parker; z = 0 at bottom chord centre
    s1 = [CH_W, CH_T, CH_W];  s2 = [PO_W, CH_T, PO_W];
    function U(i) = [i * TT_P, 0, tt_h(i)];
    function L(i) = [i * TT_P, 0, 0];
    bar(L(0) - [1, 0, 0], L(TT_N) + [1, 0, 0], s1);               // bottom chord
    bar(L(0), U(1), s1);  bar(L(TT_N), U(TT_N - 1), s1);         // end posts
    for (i = [1 : TT_N - 2]) bar(U(i), U(i + 1), s1);             // top chord
    for (i = [1 : TT_N - 1]) bar(L(i), U(i), s2);                 // verticals (hip vertical at 1, 9)
    for (i = [1 : TT_N / 2 - 1]) bar(U(i), L(i + 1), s2);         // diagonals, falling to mid-span
    for (i = [TT_N / 2 + 1 : TT_N - 1]) bar(U(i), L(i - 1), s2);
    bar(U(TT_N / 2 - 1), L(TT_N / 2 + 1), [LA_W, CH_T, LA_W]);   // counters in the middle panels
    bar(U(TT_N / 2 + 1), L(TT_N / 2 - 1), [LA_W, CH_T, LA_W]);
}

// =====================================================================
//  CROSS FRAMES AND BRACING (local: y across, z up; printed flat)
// =====================================================================
module dt_sway_raw() {                    // at a vertical: struts top and bottom + X
    w = DT_W / 2;  s = [LA_T, LA_W, LA_W];
    bar([0, -w, DT_D - 1.2], [0, w, DT_D - 1.2], [LA_T, PO_W, PO_W]);
    bar([0, -w, 1.2], [0, w, 1.2], [LA_T, PO_W, PO_W]);
    bar([0, -w, 1.2], [0, w, DT_D - 1.2], s);
    bar([0, w, 1.2], [0, -w, DT_D - 1.2], s);
}
module xlat(L, n, w, z) for (i = [0 : n - 1]) let(a = i * L / n, b = (i + 1) * L / n) {
    bar([a, -w, z], [b, w, z], [LA_W, LA_W, LA_T]);
    bar([a, w, z], [b, -w, z], [LA_W, LA_W, LA_T]);
}
module dt_lat_raw() xlat(DT_L, DT_N, DT_W / 2, 0);                // plan X bracing, z = 0
module tt_strut_raw(i) {                  // top strut at U(i) with knee braces, y-z plane, z = 0 at U
    w = TT_W / 2;
    bar([0, -w, 0], [0, w, 0], [LA_T, PO_W, PO_W]);
    bar([0, -w, -2.2], [0, w, -2.2], [LA_T, LA_W, LA_W]);
    for (s = [-1, 1]) bar([0, s * w, -6], [0, s * (w - 4), -0.3], [LA_T, LA_W, LA_W]);
    for (k = [0 : 3]) let(a = -w + k * TT_W / 4, b = a + TT_W / 4) {    // lattice between the bars
        bar([0, a, -2.2], [0, b, 0], [LA_T, LA_W * 0.8, LA_W * 0.8]);
    }
}
module tt_portal_flat() {                 // portal in its own plane: u across, v up the end post
    w = TT_W / 2;  ep = norm([TT_P, tt_h(1)]);           // end post length
    v1 = ep - 1.2;  v0 = ep - 7.5;                        // portal depth about 6 ft
    for (v = [v0, v1]) bar([-w, v, 0], [w, v, 0], [PO_W, PO_W, LA_T]);
    for (k = [0 : 5]) let(a = -w + k * TT_W / 6, b = a + TT_W / 6) {
        bar([a, v0, 0], [b, v1, 0], [LA_W, LA_W, LA_T]);
        bar([b, v0, 0], [a, v1, 0], [LA_W, LA_W, LA_T]);
    }
    for (s = [-1, 1]) bar([s * w, v0 - 7, 0], [s * (w - 4.5), v0, 0], [LA_W, LA_W, LA_T]);   // knee braces
}
module tt_toplat_flat(i) {                // panel i between U(i) and U(i+1), flattened along the chord
    w = TT_W / 2;  Lp = norm([TT_P, tt_h(i + 1) - tt_h(i)]);
    bar([0, -w, 0], [Lp, w, 0], [LA_W, LA_W, LA_T]);
    bar([0, w, 0], [Lp, -w, 0], [LA_W, LA_W, LA_T]);
}

// =====================================================================
//  FLOORS (local: x along, y across, z = 0 at the TOP of the stringers / bottom of the ties)
// =====================================================================
module ties_or_slab(L, slabw) {
    if (ERA == "trail") paint("slab") translate([0, -slabw / 2, 0]) cube([L, slabw, th(8 * IN, 1.0)]);
    else paint("ties") {
        for (i = [0 : floor((L - TIE_W) / TIE_SP)]) translate([i * TIE_SP, -TIE_L / 2, 0]) cube([TIE_W, TIE_L, TIE_H]);
        for (s = [-1, 1]) translate([0, s * GUARD_Y - GUARD_W / 2, TIE_H]) cube([L, GUARD_W, GUARD_H]);
    }
}
module rails(L) if (ERA != "trail") paint("rail")
    for (s = [-1, 1]) translate([0, s * (GAUGE / 2 + RAIL_HEAD / 2) - RAIL_HEAD / 2, TIE_H]) cube([L, RAIL_HEAD, RAIL_HT]);
module floor_steel(L, n, w, fbd, strd) {  // floorbeams at panel points, stringers between
    for (i = [0 : n]) translate([i * L / n - PO_W / 2, -w, -fbd]) cube([PO_W, 2 * w, fbd]);
    for (s = [-1, 1]) translate([0, s * STR_Y - STR_W / 2, -strd]) cube([L, STR_W, strd]);
}
module dt_floor(rails_too = true) {
    paint("steel") floor_steel(DT_L, DT_N, DT_W / 2 + 0.6, DT_FB, DT_FB);
    ties_or_slab(DT_L, 14);
    if (rails_too) rails(DT_L);
}
module tt_floor(rails_too = true) {
    paint("steel") {
        floor_steel(TT_L, TT_N, TT_W / 2, TT_FB, 3.5);
        translate([0, 0, -(TT_FB - 0.5)]) xlat(TT_L, TT_N, TT_W / 2, 0);   // bottom laterals at chord level
    }
    ties_or_slab(TT_L, 14);
    if (rails_too) rails(TT_L);
}

// =====================================================================
//  PIERS (round-ended battered shafts with a coping)
// =====================================================================
module rshaft(x0, x1, z0, z1, len) {      // plan: x0..x1 along the track, round ends across
    w1 = x1 - x0;  b = (z1 - z0) * BATTER;
    hull() {
        for (s = [-1, 1]) {
            translate([(x0 + x1) / 2, s * (len / 2 - w1 / 2), z1 - 0.01]) cylinder(d = w1, h = 0.01, $fn = 40);
            translate([(x0 + x1) / 2, s * (len / 2 - w1 / 2), z0]) cylinder(d = w1 + 2 * b, h = 0.01, $fn = 40);
        }
    }
}
module coping(x0, x1, z, len) hull() for (s = [-1, 1])
    translate([(x0 + x1) / 2, s * (len / 2 - (x1 - x0) / 2), z - COPE_H]) cylinder(d = x1 - x0 + 2 * COPE_O, h = COPE_H, $fn = 40);
module pier_deck() {                      // deck spans both sides; bearing lines at x = -2.5 +/- 2.5
    x0 = -PIER_W / 2;  x1 = PIER_W / 2;
    rshaft(x0, x1, FOOT, DT_SEAT - COPE_H, PIER_LEN);  coping(x0, x1, DT_SEAT, PIER_LEN);
}
module pier_junction() {                  // x = 0 deck bearing, x = JG through bearing
    x0 = -2.75;  x1 = JG + 3;
    rshaft(x0, x1, FOOT, DT_SEAT - COPE_H, PIER_LEN);  coping(x0, x1, DT_SEAT, PIER_LEN);
    u0 = JG - 3.25;                       // upper block for the through truss
    rshaft(u0, x1 - COPE_O, DT_SEAT, TT_SEAT - COPE_H, PIER_LEN - 2);
    coping(u0, x1 - COPE_O, TT_SEAT, PIER_LEN - 2);
}
module pier_raw() if (PIER == "junction") pier_junction(); else pier_deck();
function lift_n() = max(1, ceil(((PIER == "junction" ? TT_SEAT : DT_SEAT) - FOOT) * K / 200));
function lift_z(k) = FOOT + k * ((PIER == "junction" ? TT_SEAT : DT_SEAT) - FOOT) / lift_n();
module shoe() {                           // cast shoe on a bed plate
    translate([-SHOE_X / 2, -SHOE_Y / 2, 0]) cube([SHOE_X, SHOE_Y, 0.5]);
    hull() { translate([-1, -1.2, 0.5]) cube([2, 2.4, 0.1]); translate([-0.6, -0.8, SHOE_H - 0.1]) cube([1.2, 1.6, 0.1]); }
}

// =====================================================================
//  CATENARY (1920-1972) - two-pole frame, estimate
// =====================================================================
MESS_DK = RAIL_H + 26;  CONT_DK = RAIL_H + 21.5;     // over deck spans
MESS_TT = RAIL_H + 22;  CONT_TT = RAIL_H + 19;       // dropped under the through truss
FR_Y = DT_W / 2 + 2;  FR_TOP = RAIL_H + 32;  FR_BEAM = RAIL_H + 28.5;
module frame_flat() {                     // y-z plane, z from the pole foot (DT_TC - 2) up
    z0 = DT_TC - 2;  pw = th(12 * IN, 1.4);
    for (s = [-1, 1]) {
        bar([0, s * FR_Y, z0], [0, s * FR_Y, FR_TOP], [LA_T, pw, pw]);
        for (z = [z0 + 1 : 4 : FR_TOP - 3]) bar([0, s * FR_Y - pw / 2, z], [0, s * FR_Y + pw / 2, z + 2], [LA_T, LA_W * 0.6, LA_W * 0.6]);
        bar([0, s * FR_Y, z0 + 1.5], [0, s * (DT_W / 2), z0 + 1.5], [LA_T, LA_W, LA_W]);       // clip to the chord
    }
    for (z = [FR_BEAM - 1.25, FR_BEAM + 1.25]) bar([0, -FR_Y, z], [0, FR_Y, z], [LA_T, LA_W, LA_W]);
    for (k = [0 : 5]) let(a = -FR_Y + k * 2 * FR_Y / 6, b = a + 2 * FR_Y / 6)
        bar([0, a, FR_BEAM - 1.25], [0, b, FR_BEAM + 1.25], [LA_T, LA_W * 0.7, LA_W * 0.7]);
    bar([0, -0.2, MESS_DK], [0, -0.2, FR_BEAM - 1.25], [LA_T, th(7 * IN, 0.6), th(7 * IN, 0.6)]);   // insulator string
}
module wires(xs, zs_m, zs_c) paint("wire") {
    d = th(0.6 * IN, 0.35);
    for (i = [0 : len(xs) - 2]) {
        bar([xs[i], 0, zs_m[i]], [xs[i + 1], 0, zs_m[i + 1]], [d, d, d]);
        bar([xs[i], 0, zs_c[i]], [xs[i + 1], 0, zs_c[i + 1]], [d, d, d]);
        for (x = [xs[i] + 7.5 : 15 : xs[i + 1] - 3]) let(f = (x - xs[i]) / (xs[i + 1] - xs[i]))
            bar([x, 0, zs_c[i] + f * (zs_c[i + 1] - zs_c[i])], [x, 0, zs_m[i] + f * (zs_m[i + 1] - zs_m[i])], [d * 0.7, d * 0.7, d * 0.7]);
    }
}

// =====================================================================
//  TRAIL RAILING (2022): posts, top and bottom rails, wire fabric as a thin panel
// =====================================================================
RL_H = 64 * IN;
module railing_flat(L) {                  // x along, z up, y thickness
    n = max(1, round(L / 8));
    for (i = [0 : n]) translate([i * (L - 0.3) / n, -0.1, 0]) cube([th(3 * IN, 0.8), 0.2, RL_H]);
    for (z = [0.2, RL_H - 0.2]) translate([0, -0.1, z - th(2 * IN, 0.7) / 2]) cube([L, th(2.5 * IN, 0.8), th(2 * IN, 0.7)]);
    translate([0, -0.03, 0.3]) cube([L, th(0.5 * IN, 0.4), RL_H - 0.6]);
}

// =====================================================================
//  ASSEMBLED SECTION
// =====================================================================
module truss_pair_dt() paint("steel") {
    for (s = [-1, 1]) translate([0, s * DT_W / 2, DT_BC]) dt_side_raw();
    for (i = [0 : DT_N]) translate([i * DT_P, 0, DT_BC]) dt_sway_raw();
    for (z = [DT_BC + CH_W / 2 + LA_T / 2, DT_TC - CH_W / 2 - LA_T / 2]) translate([0, 0, z]) dt_lat_raw();
    for (x = [0, DT_L], s = [-1, 1]) translate([x, s * DT_W / 2, DT_SEAT]) shoe();
}
module truss_pair_tt() paint("steel") {
    for (s = [-1, 1]) translate([0, s * TT_W / 2, TT_BC]) tt_side_raw();
    for (i = [2 : TT_N - 2]) translate([i * TT_P, 0, TT_BC + tt_h(i)]) tt_strut_raw(i);
    for (i = [1 : TT_N - 2]) let(a = [i * TT_P, 0, TT_BC + tt_h(i)], b = [(i + 1) * TT_P, 0, TT_BC + tt_h(i + 1)])
        for (s = [-1, 1]) bar(a + [0, -s * TT_W / 2, 0], b + [0, s * TT_W / 2, 0], [LA_W, LA_W, LA_T]);
    ang = atan2(tt_h(1), TT_P);
    for (e = [0, 1]) translate([e * TT_L, 0, TT_BC]) mirror([e, 0, 0])
        rotate([0, 90 - ang, 0]) rotate([90, 0, 90]) tt_portal_flat();
    for (x = [0, TT_L], s = [-1, 1]) translate([x, s * TT_W / 2, TT_SEAT]) shoe();
}
module section() feet() {
    // deck span
    truss_pair_dt();
    translate([0, 0, TIE_Z]) dt_floor();
    // through span
    translate([X_TT, 0, 0]) { truss_pair_tt(); translate([0, 0, TIE_Z]) tt_floor(); }
    // short decks bridging the pier gaps (bearing to bearing)
    for (x = [DT_L, X_TT + TT_L]) translate([x, 0, TIE_Z]) { ties_or_slab(JG, 14); rails(JG); }
    translate([-6, 0, TIE_Z]) { ties_or_slab(6, 14); rails(6); }
    translate([X_TT + TT_L + JG, 0, TIE_Z]) { ties_or_slab(6, 14); rails(6); }
    // piers
    paint("concrete") {
        translate([-2.5, 0, 0]) pier_deck();
        translate([DT_L, 0, 0]) pier_junction();
        translate([X_TT + TT_L + JG, 0, 0]) mirror([1, 0, 0]) pier_junction();
    }
    // catenary frames (left in place after 1972)
    if (ERA != "1909") paint("steel") for (x = [0, DT_L / 2, DT_L]) translate([x, 0, 0]) frame_flat();
    if (ERA == "electric") {
        xs = [-6, 0, DT_L / 2, DT_L, X_TT + 2 * TT_P, X_TT + TT_L / 2, X_TT + TT_L - 2 * TT_P, X_TT + TT_L + JG + 6];
        wires(xs, [MESS_DK, MESS_DK, MESS_DK, MESS_DK, MESS_TT, MESS_TT, MESS_TT, MESS_DK - 2],
                  [CONT_DK, CONT_DK, CONT_DK, CONT_DK, CONT_TT, CONT_TT, CONT_TT, CONT_DK - 1]);
        paint("steel") for (i = [2 : TT_N - 2]) translate([X_TT + i * TT_P, 0, 0])
            bar([0, 0, MESS_TT], [0, 0, TT_BC + tt_h(i)], [th(7 * IN, 0.6), th(7 * IN, 0.6), 0.1]);
    }
    if (ERA == "trail") paint("railing") {
        for (s = [-1, 1]) {
            translate([0, s * 7, TIE_Z + th(8 * IN, 1.0)]) railing_flat(DT_L + JG);
            translate([X_TT, s * 7, TIE_Z + th(8 * IN, 1.0)]) railing_flat(TT_L + JG);
        }
    }
}

// =====================================================================
//  PRINT PIECES (flat on the bed, z >= 0)
// =====================================================================
// cuts along x fall on panel points while PIECES <= panels, else evenly (G);
// ZPIECES / ZPIECE cut a tall frame in height bands (local z, before it is laid flat)
function cut_x(L, n, k) = k <= 0 ? -50 : k >= PIECES ? L + 50 : PIECES <= n ? round(k * n / PIECES) * L / n : k * L / PIECES;
function cut_z(z0, z1, k) = k <= 0 ? -500 : k >= ZPIECES ? 500 : z0 + k * (z1 - z0) / ZPIECES;
module span_cut(L, n, z0 = 0, z1 = 0) {
    if (PIECES <= 1 && ZPIECES <= 1) children();
    else intersection() {
        children();
        translate([PIECES <= 1 ? -500 : cut_x(L, n, PIECE - 1), -500, ZPIECES <= 1 ? -500 : cut_z(z0, z1, ZPIECE - 1)])
            cube([(PIECES <= 1 ? 1000 : cut_x(L, n, PIECE) - cut_x(L, n, PIECE - 1)), 1000,
                  ZPIECES <= 1 ? 1000 : cut_z(z0, z1, ZPIECE) - cut_z(z0, z1, ZPIECE - 1)]);
    }
}
module flat_xz() translate([0, 0, CH_T / 2]) rotate([90, 0, 0]) children();   // x-z frame onto the bed
FLR_UP = ERA == "trail" ? th(8 * IN, 1.0) : TIE_H + GUARD_H;      // floor printed upside down
module halfcut(cx) {                      // HALF = 1 / 2: one half of a flat bracing piece (G)
    if (HALF == 0) children();
    else intersection() { children(); translate([HALF == 1 ? cx - 500 : cx, -500, -1]) cube([500, 1000, 500]); }
}
module print_part() feet() {
    if (PART == "dt_side") flat_xz() span_cut(DT_L, DT_N, 0, DT_D) dt_side_raw();
    else if (PART == "tt_side") flat_xz() span_cut(TT_L, TT_N, 0, TT_HM) tt_side_raw();
    else if (PART == "dt_sway") halfcut(-DT_D / 2) translate([0, 0, LA_T / 2]) rotate([0, -90, 0]) dt_sway_raw();
    else if (PART == "dt_lat") span_cut(DT_L, DT_N) translate([0, 0, LA_T / 2]) dt_lat_raw();
    else if (PART == "dt_floor") span_cut(DT_L, DT_N) translate([0, 0, FLR_UP]) mirror([0, 0, 1]) dt_floor(false);
    else if (PART == "tt_floor") span_cut(TT_L, TT_N) translate([0, 0, FLR_UP]) mirror([0, 0, 1]) tt_floor(false);
    else if (PART == "tt_strut") translate([0, 0, LA_T / 2]) rotate([0, -90, 0]) tt_strut_raw(2);
    else if (PART == "tt_portal") translate([0, 0, LA_T / 2]) tt_portal_flat();
    else if (PART == "tt_toplat") halfcut(TT_P / 2) translate([0, 0, LA_T / 2]) tt_toplat_flat(PANEL);
    else if (PART == "pier") translate([0, 0, -(LIFT > 1 ? lift_z(LIFT - 1) : FOOT)]) intersection() {
        pier_raw();
        translate([-50, PHALF == 2 ? 0 : -50, LIFT ? lift_z(LIFT - 1) : -50])
            cube([100, PHALF ? 50 : 100, LIFT ? lift_z(LIFT) - lift_z(LIFT - 1) : 600]);
    }
    else if (PART == "shoe") shoe();
    else if (PART == "frame") translate([0, 0, LA_T / 2]) rotate([0, -90, 0]) span_cut(1, 1, DT_TC - 2, FR_TOP) frame_flat();
    else if (PART == "railing") span_cut(TT_L, TT_N) translate([0, 0, 0.1]) rotate([90, 0, 0]) railing_flat(TT_L);
}

if (PART == "all") section(); else print_part();
echo(str("Beverly bridge section, 1:", SCALE, ", ", DECK, " ft deck span + ", TT_L, " ft through span: ",
         round((DT_L + JG + TT_L + JG + 12) * K), " mm long, rail ", round(RAIL_H * K), " mm above the water; deck truss ",
         round((DT_D + CH_W) * K), " mm deep, through truss ", round((TT_HM + CH_W) * K), " mm tall"));
