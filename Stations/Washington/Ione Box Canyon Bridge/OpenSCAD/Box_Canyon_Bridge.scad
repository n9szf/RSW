// =====================================================================
//  MILWAUKEE ROAD (ex IDAHO & WASHINGTON NORTHERN) - PEND OREILLE RIVER BRIDGE AT BOX CANYON,
//  NEAR IONE, WASH.  ("Ione bridge", "Box Canyon trestle")  NRHP 82004270.  STILL IN USE (POVA).
//  Riveted steel DECK trusses about 140 ft above the old river: a 145 ft shore (anchor) span on the
//  west (Ione) bank, a 280 ft Pratt channel span over the gorge, and an 80 ft deck plate girder up to
//  the cliff top on the east bank (about 500 ft overall). Erected 10 July - 1 Oct 1910 by cantilevering
//  the channel span out from the west bank, the shore span weighted with 600 tons of rails; both spans
//  share one shoe on the bank pier. Steel by Pennsylvania Steel Co., Steelton PA; erected by
//  McCreary & Willard, Spokane. Milwaukee Road 1916-1979; Pend Oreille Valley RR since 1979.
//  Box Canyon Dam (1955) just downstream has raised the water under the bridge. Never electrified.
//  Rib Side Works, Dec 2026.
//
//  PRINTED (Railway Age Gazette 18 Nov 1910 pp. 960-961; Engineering News 12 Jan 1911 p. 46; HAER 1979):
//    spans 145 + 280 ft + 80 ft girder; channel truss 50 ft deep, trusses 22 ft apart; shore truss panels
//    4 x 28 ft 3 in + 1 x 32 ft; rail ~140 ft above the 1910 river.
//  (shore diagonals: from the abutment, bottom 28.25 -> top 56.5 -> bottom 84.75 -> top 113 -> pier shoe)
//  FROM PHOTOS (Commons: R. Ashworth 2009, B. Brooks 2016; railpictures 584712, 2016):
//    channel 10 panels x 28 ft, level chords, inclined end posts plus vertical end posts, heavy top chord
//    stops one panel in from each end; diagonals fall toward mid-span; mid-height struts in panels
//    3, 5, 6, 8; shore span Warren web with verticals, straight bottom chord rising from the pier, last
//    panel closing to a point at the abutment (depths from the pier ~50, 41, 33, 27, 19, 0 ft);
//    plate-girder floorbeams on top of the top chords, overhanging; double floorbeam at the pier;
//    round-ended concrete pier; stepped concrete pier against the east cliff; girder rests on the
//    channel-span end; short timber approach beyond the girder. Today dark red-brown.
//  ESTIMATED: floorbeam 7 ft / stringer 5.5 ft deep, 32 ft panel next to the pier, pier sizes and the
//    rock levels, girder 8 ft deep at 7 ft centres, member sizes, 1916 paint (black).
//
//  Stand-alone file (no includes, no BOSL2), so it is the kit file for every scale.
//  Built in feet: x along the track from the west abutment (x = 0) through the shore pier (x = 145),
//  the east truss bearing (x = 425) to the girder's east end (x = 505); y across; z = 0 at 1910 low water.
//  SCALE: 29 = G (1:29), 48 = O (1:48), 87 = HO (1:87).
//  PART  = "all" (assembled) or one print piece laid flat:
//    "side_ch" / "side_sh"   truss sides (2 each): PIECES / PIECE cut along, ZPIECES / ZPIECE in height.
//    "sway"    cross frame, IDX 0 = channel (print 11), 11..15 = shore panel points 1..5; ZPIECES in depth.
//    "blat"    bottom lateral X, IDX 1 = channel panel (print 10), 11..15 shore panels; HALF 1/2 along.
//    "floor_ch" / "floor_sh"  floorbeams, stringers, top laterals, ties, upside down; PIECES; HALF across.
//    "girder"  one 80 ft plate girder (2), flat; PIECES.   "girder_deck" girder ties + bracing, upside down; PIECES.
//    "approach" 25 ft timber approach span, upside down.
//    "pier" shore pier, "pier_e" east stepped pier: LIFT = 1..n lifts (0 = whole), HALF 1/2 across.
//    "abut_w" west abutment, "abut_e" east (girder) abutment; HALF.   "shoe" (8).
//  PAINT = "" all, or steel, concrete, ties, rail, timber (render script).  ERA = "1916" black / "today" oxide.
// =====================================================================
SCALE  = 87;
PART   = "all";
ERA    = "1916";
PIECES = 1;
PIECE  = 1;
ZPIECES = 1;
ZPIECE = 1;
IDX    = 0;
LIFT   = 0;
HALF   = 0;
PAINT  = "";

COL_STEEL = ERA == "today" ? "#5A3426" : "#2B2A29";
PAINTS = [["steel", COL_STEEL], ["concrete", "#A39C8E"], ["ties", "#4A3A2C"], ["rail", "#5A4A40"], ["timber", "#6B5A48"]];
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0]) children(); }

IN = 1 / 12;
K  = 304.8 / SCALE;                       // mm per real foot
function minft(mm) = mm / K;
function th(real_ft, mm) = max(real_ft, minft(mm));
module feet() scale(K) children();
module bar(a, b, s) hull() { translate(a) cube(s, center = true); translate(b) cube(s, center = true); }

// ---------- members ----------
CH_W = th(26 * IN, 1.6);  CH_T = th(24 * IN, 1.6);   // chords, end posts
PO_W = th(18 * IN, 1.2);  PO_T = CH_T;               // posts, diagonals (same thickness: sides print flat)
LA_W = th(9 * IN, 0.8);   LA_T = th(7 * IN, 0.8);    // laterals, struts, sway frames

// ---------- track ----------
RAIL_H = 140;
RAIL_HT = 6 * IN;  GAUGE = 56.5 * IN;  RAIL_HEAD = th(2.75 * IN, 0.5);
TIE_H = 8 * IN;  TIE_W = 8 * IN;  TIE_L = 10;  TIE_SP = 14 * IN;
GUARD_W = 8 * IN;  GUARD_H = 6 * IN;  GUARD_Y = 3.5;
TIE_Z = RAIL_H - RAIL_HT - TIE_H;
FB = 7;  FB_L = 24;  STR_D = 5.5;  STR_Y = 3.25;  STR_W = th(14 * IN, 0.9);
TC = TIE_Z - FB - CH_W / 2;                // top chord centre (floorbeams sit on the top chords)

// ---------- trusses ----------
TW = 22;
L1 = 145;  SHX = [0, 28.25, 56.5, 84.75, 113, 145];  SH_D = [0, 19, 27, 33, 41, 50];   // shore span
L2 = 280;  N2 = 10;  P2 = L2 / N2;  D2 = 50;         // channel span
BC = TC - D2;
SHOE_H = 2.5;
SEAT_P = BC - CH_W / 2 - SHOE_H;           // shore pier and east pier seats
SEAT_A = TC - CH_W / 2 - SHOE_H;           // west abutment seat (shore truss closes to a point there)
X_E = L1 + L2;                             // east truss bearing
GL = 80;  GD = 8;  GY = 3.5;  X_G = X_E + GL;   // deck plate girder
SEAT_G = TIE_Z - GD;

// ---------- substructure (ESTIMATES) ----------
ROCK_P = 40;  PIER_X = 16;  PIER_Y = 30;  PIER_BAT = 1 / 24;
ROCK_E = 55;  EP_X = 12;  EP_Y = 30;
AP_L = 25;

// =====================================================================
//  TRUSS SIDES (x-z plane, z = 0 at the top chord centre, x from each span's own west end)
// =====================================================================
module stays(x, d) for (f = [0.3, 0.7]) translate([x, 0, -d * f]) cube([PO_W * 1.6, PO_T * 0.98, PO_W * 0.5], center = true);
module side_ch_raw() {
    s1 = [CH_W, CH_T, CH_W];  s2 = [PO_W, PO_T, PO_W];  s3 = [LA_W, PO_T, LA_W];
    function T(i) = [i * P2, 0, 0];
    function B(i) = [i * P2, 0, -D2];
    bar(T(1), T(N2 - 1), s1);                                    // heavy top chord, panel points 1..9
    for (e = [[0, 1], [N2, N2 - 1]]) {
        bar(B(e[0]), T(e[1]), s1);                               // inclined end posts
        bar(B(e[0]), T(e[0]), s2);                               // vertical end posts (carry the end floorbeam)
        bar(T(e[0]) + [e[0] ? 0.6 : -0.6, 0, 0], T(e[1]), s3);   // light strut in the end panel
    }
    bar(B(0), B(N2), s1);
    for (i = [1 : N2 - 1]) bar(T(i), B(i), i == 1 || i == N2 - 1 ? s3 : s2);   // posts (hip verticals light)
    for (i = [1 : N2 / 2 - 1]) bar(T(i), B(i + 1), s2);           // diagonals fall toward mid-span
    for (i = [N2 / 2 + 1 : N2 - 1]) bar(T(i), B(i - 1), s2);
    bar(T(N2 / 2 - 1), B(N2 / 2), s3);  bar(T(N2 / 2 + 1), B(N2 / 2), s3);   // counters at mid-span
    for (k = [3, 5, 6, 8]) bar(B(k - 1) + [0, 0, D2 / 2], B(k) + [0, 0, D2 / 2], s3);   // mid-height struts
    for (i = [1 : N2 - 1]) stays(i * P2, D2);
}
function SB(i) = [SHX[i], 0, -SH_D[i]];
function ST(i) = [SHX[i], 0, 0];
module side_sh_raw() {
    s1 = [CH_W, CH_T, CH_W];  s2 = [PO_W, PO_T, PO_W];
    bar(ST(0) - [0.6, 0, 0], ST(4), s1);                         // heavy top chord stops one panel short of the pier
    bar(ST(4), ST(5) + [0.6, 0, 0], [LA_W, PO_T, LA_W]);         // light strut over the pier panel
    for (i = [0 : 4]) bar(SB(i), SB(i + 1), s1);                 // bottom chord: steep first panel, then straight
    bar(ST(5), SB(5), s1);                                       // pier post
    for (i = [1 : 4]) bar(ST(i), SB(i), s2);
    for (i = [2 : 5]) if (i % 2 == 1) bar(ST(i - 1), SB(i), i == 5 ? s1 : s2); else bar(SB(i - 1), ST(i), s2);   // Warren: up at 56.5 and 113, down to the pier shoe (heavy)
    for (i = [1 : 4]) stays(SHX[i], SH_D[i]);
}

// =====================================================================
//  CROSS FRAMES AND LATERALS
// =====================================================================
module sway_raw(d) {                       // y across, z down from the top chord
    w = TW / 2 - CH_T / 2;  s = [LA_T, LA_W, LA_W];
    bar([0, -w, -1.5], [0, w, -1.5], s);
    bar([0, -w, -d + 1.5], [0, w, -d + 1.5], s);
    nx = max(1, round(d / 25));            // stacked X panels in deep frames
    for (k = [0 : nx - 1]) let(a = -1.5 - k * (d - 3) / nx, b = a - (d - 3) / nx) {
        bar([0, -w, a], [0, w, b], s);  bar([0, w, a], [0, -w, b], s);
        if (k > 0) bar([0, -w, a], [0, w, a], s);
    }
    for (e = [-1, 1]) bar([0, e * w, -0.5], [0, e * w, -d + 0.5], s);
}
function sway_d(i) = i >= 11 ? SH_D[i - 10] : D2;
function sway_x(i) = SHX[i - 10];
module blat_raw(Lx) {
    w = TW / 2 - CH_T / 2;  s = [LA_W, LA_W, LA_T];
    bar([0, -w, 0], [Lx, w, 0], s);  bar([0, w, 0], [Lx, -w, 0], s);
    bar([0, -w, 0], [0, w, 0], s);
}
function blat_len(i) = i >= 11 ? norm([SHX[i - 10] - SHX[i - 11], SH_D[i - 10] - SH_D[i - 11]]) : P2;

// =====================================================================
//  FLOOR (z = 0 at top of floorbeams and stringers / bottom of the ties)
// =====================================================================
module ties(Lx) paint("ties") {
    for (i = [0 : floor((Lx - TIE_W) / TIE_SP)]) translate([i * TIE_SP, -TIE_L / 2, 0]) cube([TIE_W, TIE_L, TIE_H]);
    for (s = [-1, 1]) translate([0, s * GUARD_Y - GUARD_W / 2, TIE_H]) cube([Lx, GUARD_W, GUARD_H]);
}
module rails(Lx) paint("rail")
    for (s = [-1, 1]) translate([0, s * (GAUGE / 2 + RAIL_HEAD / 2) - RAIL_HEAD / 2, TIE_H]) cube([Lx, RAIL_HEAD, RAIL_HT]);
module floor_raw(xs, rails_too = true) {
    Lx = xs[len(xs) - 1];
    paint("steel") {
        for (x = xs) translate([min(max(x - PO_W / 2, 0), Lx - PO_W), -FB_L / 2, -FB]) {
            cube([PO_W, FB_L, FB]);
            for (s = [0, 1]) translate([0, s * (FB_L - 2), 0]) cube([PO_W, 2, 0.6]);   // look: flange ends
        }
        for (s = [-1, 1]) translate([0, s * STR_Y - STR_W / 2, -STR_D]) cube([Lx, STR_W, STR_D]);
        for (i = [0 : len(xs) - 2]) let(a = xs[i], b = xs[i + 1], w = TW / 2 - 0.5)   // top laterals at chord level
            translate([0, 0, -FB - LA_T / 2]) { bar([a, -w, 0], [b, w, 0], [LA_W, LA_W, LA_T]); bar([a, w, 0], [b, -w, 0], [LA_W, LA_W, LA_T]); }
    }
    ties(Lx);
    if (rails_too) rails(Lx);
}
CHX = [for (i = [0 : N2]) i * P2];

// =====================================================================
//  GIRDER AND TIMBER APPROACH
// =====================================================================
module girder_raw() {                      // x-z, z = 0 at the top flange
    w = th(16 * IN, 1.0);
    translate([0, -w / 2, -GD]) cube([GL, w, GD]);
    for (i = [0 : 10]) translate([i * (GL - 0.6) / 10, -w / 2 - th(3 * IN, 0.4), -GD]) cube([0.6, w + 2 * th(3 * IN, 0.4), GD]);   // stiffeners
}
module girder_deck_raw() {                 // z = 0 at the top flange: ties, guards, and X bracing between the girders
    ties(GL);
    paint("steel") for (i = [0 : 3]) let(a = i * GL / 4, b = a + GL / 4)
        translate([0, 0, -GD / 2]) { bar([a, -GY, 0], [b, GY, 0], [LA_W, LA_W, LA_T]); bar([a, GY, 0], [b, -GY, 0], [LA_W, LA_W, LA_T]); }
    paint("steel") for (i = [0 : 4]) translate([i * (GL - LA_T) / 4, -GY, -GD + 1]) cube([LA_T, 2 * GY, GD - 1]);
}
module approach_raw(rails_too = true) {
    paint("timber") for (y = [-3.75, -3.25, -2.75, 2.75, 3.25, 3.75])
        translate([0, y - th(8 * IN, 0.8) / 2, -2]) cube([AP_L, th(8 * IN, 0.8), 2]);
    ties(AP_L);
    if (rails_too) rails(AP_L);
}

// =====================================================================
//  SUBSTRUCTURE
// =====================================================================
module shoe() {
    translate([-2, -1.75, 0]) cube([4, 3.5, 0.6]);
    hull() { translate([-1.4, -1.1, 0.6]) cube([2.8, 2.2, 0.1]); translate([-0.7, -0.8, SHOE_H - 0.1]) cube([1.4, 1.6, 0.1]); }
}
module rounded_block(x, y, z0, z1, bat) hull() {     // round-ended pier block, ends on +/-y
    for (z = [z0, z1]) let(g = (z1 - z) * bat) for (s = [-1, 1])
        translate([0, s * (y / 2 - x / 2), z]) cylinder(d = x + 2 * g, h = 0.1, $fn = 32);
}
module pier_raw() paint("concrete") {
    rounded_block(PIER_X, PIER_Y, ROCK_P - 4, SEAT_P - 2, PIER_BAT);
    rounded_block(PIER_X + 1.2, PIER_Y + 1.2, SEAT_P - 2, SEAT_P - 0.05, 0);
}
module pier_e_raw() paint("concrete") {    // stepped block against the cliff, bearing at x = 0
    for (k = [0 : 2]) let(z0 = ROCK_E - 4 + k * (SEAT_P - ROCK_E + 4) / 3, z1 = z0 + (SEAT_P - ROCK_E + 4) / 3)
        translate([-EP_X / 2 - (2 - k) * 1.5, -EP_Y / 2 - (2 - k) * 1.5, z0]) cube([EP_X + (2 - k) * 3 + 4, EP_Y + (2 - k) * 3, z1 - z0]);
}
module abut_w_raw() paint("concrete") {    // shore truss point bears at x = 0 near track level
    translate([-12, -13, SEAT_A - 16]) cube([15, 26, 16]);
    translate([-12, -13, SEAT_A]) cube([5, 26, TIE_Z - SEAT_A]);
}
module abut_e_raw() paint("concrete") {    // girder seats at x = 0, backwall to the east
    translate([-3, -8, SEAT_G - 12]) cube([10, 16, 12]);
    translate([4, -8, SEAT_G]) cube([3, 16, TIE_Z - SEAT_G]);
}
function lift_n(z0, z1) = max(1, ceil((z1 - z0) * K / 200));
module lifted(z0, z1) {
    n = lift_n(z0, z1);  a = LIFT ? z0 + (LIFT - 1) * (z1 - z0) / n : z0 - 1;  b = LIFT ? z0 + LIFT * (z1 - z0) / n : z1 + 1;
    translate([0, 0, -max(a, z0)]) intersection() { children(); translate([-60, HALF == 2 ? 0 : -60, a]) cube([120, HALF ? 60 : 120, b - a]); }
}

// =====================================================================
//  ASSEMBLED SCENE
// =====================================================================
module trusses() paint("steel") {
    for (s = [-1, 1]) {
        translate([0, s * TW / 2, TC]) side_sh_raw();
        translate([L1, s * TW / 2, TC]) side_ch_raw();
    }
    for (i = [0 : N2]) translate([L1 + i * P2, 0, TC]) sway_raw(D2);
    for (i = [1 : 4]) translate([SHX[i], 0, TC]) sway_raw(SH_D[i]);
    for (i = [0 : N2 - 1]) translate([L1 + i * P2, 0, BC]) blat_raw(P2);
    for (i = [0 : 4]) translate([SHX[i], 0, TC - SH_D[i]])
        rotate([0, atan2(SH_D[i + 1] - SH_D[i], SHX[i + 1] - SHX[i]), 0]) blat_raw(blat_len(i + 11));
    for (s = [-1, 1]) {
        translate([0, s * TW / 2, SEAT_A]) shoe();
        for (x = [L1, X_E]) translate([x, s * TW / 2, SEAT_P]) shoe();
    }
}
module scene() feet() {
    trusses();
    translate([0, 0, TIE_Z]) { floor_raw(SHX); translate([L1, 0, 0]) floor_raw(CHX); }
    paint("steel") for (s = [-1, 1]) translate([X_E, s * GY, TIE_Z]) girder_raw();
    translate([X_E, 0, TIE_Z]) { girder_deck_raw(); rails(GL); }
    translate([L1, 0, 0]) pier_raw();
    translate([X_E, 0, 0]) pier_e_raw();
    abut_w_raw();
    translate([X_G, 0, 0]) abut_e_raw();
    translate([X_G + 7, 0, TIE_Z]) approach_raw();
    translate([X_G, 0, TIE_Z]) { ties(7); rails(7); }
    translate([-40, 0, TIE_Z]) { ties(40); rails(40); }
    translate([X_G + 7 + AP_L, 0, TIE_Z]) { ties(30); rails(30); }
}

// =====================================================================
//  PRINT PIECES
// =====================================================================
function cut_x(xs, k) = let(n = len(xs) - 1, Lx = xs[n])
    k <= 0 ? -50 : k >= PIECES ? Lx + 50 : PIECES <= n ? xs[round(k * n / PIECES)] : k * Lx / PIECES;
function cut_z(z0, z1, k) = k <= 0 ? -500 : k >= ZPIECES ? 500 : z0 + k * (z1 - z0) / ZPIECES;
module span_cut(xs, z0 = 0, z1 = 0) {
    if (PIECES <= 1 && ZPIECES <= 1) children();
    else intersection() {
        children();
        translate([PIECES <= 1 ? -500 : cut_x(xs, PIECE - 1), -500, ZPIECES <= 1 ? -500 : cut_z(z0, z1, ZPIECE - 1)])
            cube([PIECES <= 1 ? 1000 : cut_x(xs, PIECE) - cut_x(xs, PIECE - 1), 1000,
                  ZPIECES <= 1 ? 1000 : cut_z(z0, z1, ZPIECE) - cut_z(z0, z1, ZPIECE - 1)]);
    }
}
module halfbox(o, sz) { if (HALF == 0) children(); else intersection() { children(); translate(o) cube(sz); } }
module flat_xz(t) translate([0, 0, t / 2]) rotate([90, 0, 0]) children();
FLR_UP = TIE_H + GUARD_H;
GX = [for (i = [0 : 4]) i * GL / 4];
module print_part() feet() {
    if (PART == "side_ch") flat_xz(CH_T) span_cut(CHX, -D2, 0) side_ch_raw();
    else if (PART == "side_sh") flat_xz(CH_T) span_cut(SHX, -D2, 0) side_sh_raw();
    else if (PART == "sway") translate([0, 0, LA_T / 2]) rotate([0, 90, 0]) span_cut([0, 1], -sway_d(IDX), 0) sway_raw(sway_d(IDX));
    else if (PART == "blat") translate([0, 0, LA_T / 2]) halfbox([HALF == 2 ? blat_len(IDX) / 2 : -50, -50, -50], [blat_len(IDX) / 2 + 50, 100, 100]) blat_raw(blat_len(IDX));
    else if (PART == "floor_ch") halfbox([-50, HALF == 2 ? 0 : -50, -50], [1000, 50, 100]) span_cut(CHX) translate([0, 0, FLR_UP]) mirror([0, 0, 1]) floor_raw(CHX, false);
    else if (PART == "floor_sh") halfbox([-50, HALF == 2 ? 0 : -50, -50], [1000, 50, 100]) span_cut(SHX) translate([0, 0, FLR_UP]) mirror([0, 0, 1]) floor_raw(SHX, false);
    else if (PART == "girder") flat_xz(th(16 * IN, 1.0) + 2 * th(3 * IN, 0.4)) span_cut(GX) girder_raw();
    else if (PART == "girder_deck") span_cut(GX) translate([0, 0, FLR_UP]) mirror([0, 0, 1]) girder_deck_raw();
    else if (PART == "approach") span_cut([0, AP_L / 2, AP_L]) translate([0, 0, FLR_UP]) mirror([0, 0, 1]) approach_raw(false);
    else if (PART == "pier") lifted(ROCK_P - 4, SEAT_P) pier_raw();
    else if (PART == "pier_e") lifted(ROCK_E - 4, SEAT_P) pier_e_raw();
    else if (PART == "abut_w") lifted(SEAT_A - 16, TIE_Z) abut_w_raw();
    else if (PART == "abut_e") translate([0, 0, -(SEAT_G - 12)]) abut_e_raw();
    else if (PART == "shoe") shoe();
}

if (PART == "all") scene(); else print_part();
echo(str("Box Canyon bridge, 1:", SCALE, ": ", round((X_G + 7 + AP_L) * K), " mm long, channel truss ",
         round((D2 + CH_W) * K), " mm deep, rail ", round(RAIL_H * K), " mm above the 1910 river, pier ",
         round((SEAT_P - ROCK_P + 4) * K), " mm, east pier ", round((SEAT_P - ROCK_E + 4) * K), " mm"));
