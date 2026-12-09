// =====================================================================
//  MILWAUKEE ROAD - SNOQUALMIE RIVER BRIDGE FF-836, NEAR NORTH BEND, WASH.
//  One 160 ft riveted Pratt through truss on timber pile piers, with short timber
//  pile-trestle approaches. Built for the C.M.& P.S. (Milwaukee's Puget Sound company) on the
//  North Bend - Snoqualmie - Everett line, about 1911; never electrified (the electrified main
//  line ran Cedar Falls - Maple Valley). Abandoned 1980; Snoqualmie Valley Trail bridge today
//  at SE Reinig Road (47.5293 N, 121.8066 W). STILL STANDING (Esri/Google 2025 imagery).
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL for review.
//
//  KNOWN / SEEN (sources in ../README.md):
//    - MPL MilwRoad 6905 (1928, paint crew, public domain), 6909 and 6901 (postcards
//      "Steel bridge C.M.&P.S.R. near North Bend Wash.", marked FF-836; in copyright, reference only).
//    - single through truss, parallel chords, inclined end posts, Pratt web: 8 panels,
//      7 top-chord panel points, diagonals falling toward mid-span, counters (X) in the two
//      middle panels; lattice portal with knee braces; latticed top struts at every panel point;
//      top lateral X bracing. Riveted, built-up members.
//    - piers: clusters of timber piles with caps (1911 postcard); boxed in with diagonal plank
//      sheathing by 1928 (ice / drift protection); bare pile bents again today.
//    - approaches: open-deck timber pile trestle, both ends.
//  MEASURED on Esri World Imagery z19 (0.20 m/px), 9 Dec 2026: truss about 49 m = 160 ft over
//    the end posts (+/- 5 ft); 8 panels -> 20 ft panels.
//  ESTIMATED (no drawing found - check MPL / BNSF / King County bridge records):
//    - truss depth 30 ft between chord centres (L / 5.3, usual for a 160 ft 1910 span);
//      truss centres 17 ft; member sizes; floorbeam 4 ft, stringers 3 ft;
//    - rail 24 ft above low water (photo proportions); pile pier 3 x 6 piles, 10 x 22 ft;
//      approach bents 5 piles at 15 ft spacing, 3 per end shown;
//    - trail deck (plank deck and 54 in railing) is a typical King County rail-trail deck.
//
//  Stand-alone file (no includes, no BOSL2), so it is already the kit file for every scale.
//  Built in feet: x along the track (bearings at x = 0 and SPAN), y across, z = 0 at low water.
//  SCALE: 29 = G (1:29), 48 = O (1:48), 87 = HO (1:87).
//  ERA   = "1911" (postcard: bare pile piers), "1928" (sheathed piers, black paint),
//          "trail" (plank deck and railing, rusty steel; today).
//  PART  = "all" (assembled scene) or one print piece laid flat on the bed:
//    "side"    truss side frame (2). PIECES / PIECE cut it at panel points; ZPIECES / ZPIECE in height (G).
//    "portal"  end portal (2), flat.          "strut"  top strut with knee braces (5), flat.
//    "toplat"  top lateral X, PANEL = 1..6, flat (HALF = 1 / 2 halves it, G).
//    "floor"   floorbeams, stringers, bottom laterals, ties/deck - printed upside down; PIECES.
//    "pier"    pile pier, upright; LIFT = 1..n prints one lift (0 = whole); PHALF = 1 / 2 halves (G).
//    "bent"    approach trestle bent (6), flat.     "approach" one 15 ft approach deck span (6), upside down.
//    "shoe"    bearing shoe (4).                     "railing" trail railing strip, PIECES.
//  PAINT = "" all, or one of steel, timber, ties, rail, deck, railing, sheath (render script).
// =====================================================================
SCALE  = 87;
PART   = "all";
ERA    = "1928";
RAIL_H = 24;
PIECES = 1;
PIECE  = 1;
PANEL  = 1;
ZPIECES = 1;
ZPIECE = 1;
LIFT   = 0;
PHALF  = 0;
HALF   = 0;
PAINT  = "";

COL_STEEL = ERA == "trail" ? "#5E3A27" : ERA == "1911" ? "#3A3A3C" : "#262422";
PAINTS = [["steel", COL_STEEL], ["timber", "#6B5A48"], ["ties", "#4A3A2C"], ["rail", "#5A4A40"],
          ["deck", "#8C7A62"], ["railing", "#3A3A3A"], ["sheath", "#7A6A55"]];
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0]) children(); }

IN = 1 / 12;
K  = 304.8 / SCALE;                       // mm per real foot
function minft(mm) = mm / K;
function th(real_ft, mm) = max(real_ft, minft(mm));
module feet() scale(K) children();
module bar(a, b, s) hull() { translate(a) cube(s, center = true); translate(b) cube(s, center = true); }
module rod(a, b, d) hull() { translate(a) sphere(d = d, $fn = 8); translate(b) sphere(d = d, $fn = 8); }

// ---------- members (in-plane width, out-of-plane thickness) ----------
CH_W = th(20 * IN, 1.4);  CH_T = th(20 * IN, 1.4);   // chords, end posts
PO_W = th(14 * IN, 1.0);  PO_T = th(14 * IN, 1.2);   // posts, diagonals
LA_W = th(8 * IN, 0.8);   LA_T = th(6 * IN, 0.8);    // laterals, counters, bracing

// ---------- track ----------
RAIL_HT = 6 * IN;  GAUGE = 56.5 * IN;  RAIL_HEAD = th(2.75 * IN, 0.5);
TIE_H = 8 * IN;  TIE_W = 8 * IN;  TIE_L = 10;  TIE_SP = 14 * IN;
GUARD_W = 8 * IN;  GUARD_H = 6 * IN;  GUARD_Y = 3.5;
TIE_Z = RAIL_H - RAIL_HT - TIE_H;
STR_Y = 3.25;  STR_W = th(12 * IN, 0.9);
SHOE_H = 2;  SHOE_X = 3;  SHOE_Y = 3;
DECK_T = th(4 * IN, 0.8);                 // trail plank deck

// ---------- truss ----------
SPAN = 160;  N = 8;  P = SPAN / N;
TW = 17;  TH = 30;
FB = 4;                                   // floorbeam depth
BC = TIE_Z - FB + 0.5;                    // bottom chord centre
SEAT = BC - CH_W / 2 - SHOE_H;            // top of pier caps

// ---------- timber ----------
PILE_D = th(14 * IN, 1.0);  CAP = th(14 * IN, 1.0);  FOOT = -2;
AP_L = 15;  AP_N = 3;                     // approach spans per end shown
AP_STR = 2;  AP_SEAT = TIE_Z - AP_STR;    // timber stringers on the bent caps

// =====================================================================
//  TRUSS SIDE FRAME (x-z plane, z = 0 at bottom chord centre)
// =====================================================================
function U(i) = [i * P, 0, TH];
function L(i) = [i * P, 0, 0];
module side_raw() {
    s1 = [CH_W, CH_T, CH_W];  s2 = [PO_W, CH_T, PO_W];  s3 = [LA_W, CH_T, LA_W];
    bar(L(0) - [1, 0, 0], L(N) + [1, 0, 0], s1);                 // bottom chord
    bar(L(0), U(1), s1);  bar(L(N), U(N - 1), s1);              // end posts
    bar(U(1), U(N - 1), s1);                                     // top chord
    for (i = [1 : N - 1]) bar(L(i), U(i), (i == 1 || i == N - 1) ? s3 : s2);   // hip hangers lighter
    for (i = [1 : N / 2 - 1]) bar(U(i), L(i + 1), s2);           // diagonals falling to mid-span
    for (i = [N / 2 + 1 : N - 1]) bar(U(i), L(i - 1), s2);
    bar(U(N / 2), L(N / 2 - 1), s3);  bar(U(N / 2), L(N / 2 + 1), s3);   // counters
    for (i = [1 : N - 1]) for (z = [TH * 0.35, TH * 0.7])       // lacing stay plates on verticals (look)
        translate([i * P, 0, z]) cube([PO_W * 1.6, CH_T * 0.98, PO_W * 0.5], center = true);
}

// =====================================================================
//  BRACING (y across, z up; printed flat)
// =====================================================================
module strut_raw() {                      // at a top panel point, z = 0 at the top chord
    w = TW / 2;
    bar([0, -w, 0], [0, w, 0], [LA_T, PO_W, PO_W]);
    bar([0, -w, -2.5], [0, w, -2.5], [LA_T, LA_W, LA_W]);
    for (k = [0 : 3]) let(a = -w + k * TW / 4, b = a + TW / 4) bar([0, a, -2.5], [0, b, 0], [LA_T, LA_W * 0.8, LA_W * 0.8]);
    for (s = [-1, 1]) bar([0, s * w, -6.5], [0, s * (w - 4), -2.5], [LA_T, LA_W, LA_W]);
}
module portal_flat() {                    // u across, v up the end post
    w = TW / 2;  ep = norm([P, TH]);
    v1 = ep - 1.2;  v0 = ep - 6;
    for (v = [v0, v1]) bar([-w, v, 0], [w, v, 0], [PO_W, PO_W, LA_T]);
    for (k = [0 : 5]) let(a = -w + k * TW / 6, b = a + TW / 6) {
        bar([a, v0, 0], [b, v1, 0], [LA_W, LA_W, LA_T]);
        bar([b, v0, 0], [a, v1, 0], [LA_W, LA_W, LA_T]);
    }
    for (s = [-1, 1]) bar([s * w, v0 - 6, 0], [s * (w - 4), v0, 0], [LA_W, LA_W, LA_T]);
}
module toplat_flat() { w = TW / 2; bar([0, -w, 0], [P, w, 0], [LA_W, LA_W, LA_T]); bar([0, w, 0], [P, -w, 0], [LA_W, LA_W, LA_T]); }
module xlat(Lx, n, w) for (i = [0 : n - 1]) let(a = i * Lx / n, b = (i + 1) * Lx / n) {
    bar([a, -w, 0], [b, w, 0], [LA_W, LA_W, LA_T]);  bar([a, w, 0], [b, -w, 0], [LA_W, LA_W, LA_T]);
}

// =====================================================================
//  FLOOR (z = 0 at top of stringers / bottom of ties)
// =====================================================================
module ties_or_deck(Lx) {
    if (ERA == "trail") paint("deck") {
        for (i = [0 : floor((Lx - TIE_W) / TIE_SP)]) translate([i * TIE_SP, -TIE_L / 2, 0]) cube([TIE_W, TIE_L, TIE_H]);
        translate([0, -6, TIE_H]) cube([Lx, 12, DECK_T]);
    } else paint("ties") {
        for (i = [0 : floor((Lx - TIE_W) / TIE_SP)]) translate([i * TIE_SP, -TIE_L / 2, 0]) cube([TIE_W, TIE_L, TIE_H]);
        for (s = [-1, 1]) translate([0, s * GUARD_Y - GUARD_W / 2, TIE_H]) cube([Lx, GUARD_W, GUARD_H]);
    }
}
module rails(Lx) if (ERA != "trail") paint("rail")
    for (s = [-1, 1]) translate([0, s * (GAUGE / 2 + RAIL_HEAD / 2) - RAIL_HEAD / 2, TIE_H]) cube([Lx, RAIL_HEAD, RAIL_HT]);
module floor_raw(rails_too = true) {
    paint("steel") {
        for (i = [0 : N]) translate([i * P - PO_W / 2, -TW / 2, -FB]) cube([PO_W, TW, FB]);
        for (s = [-1, 1]) translate([0, s * STR_Y - STR_W / 2, -3]) cube([SPAN, STR_W, 3]);
        translate([0, 0, -FB + LA_T / 2]) xlat(SPAN, N, TW / 2 - 0.3);
    }
    ties_or_deck(SPAN);
    if (rails_too) rails(SPAN);
}

// =====================================================================
//  TIMBER: pile pier, approach bents and spans
// =====================================================================
module pile(x, y, z0, z1) translate([x, y, z0]) cylinder(d = PILE_D, h = z1 - z0, $fn = 10);
PIER_X = 10;  PIER_Y = 22;
module pier_raw() {                       // centred on x = 0 (bearing line), top at SEAT
    top = SEAT - CAP;
    paint("timber") {
        for (i = [0 : 2], j = [0 : 5]) pile(-PIER_X / 2 + 1 + i * (PIER_X - 2) / 2, -PIER_Y / 2 + 1 + j * (PIER_Y - 2) / 5, FOOT, top);
        for (i = [0 : 2]) translate([-PIER_X / 2 + 1 + i * (PIER_X - 2) / 2 - CAP / 2, -PIER_Y / 2, top]) cube([CAP, PIER_Y, CAP]);
        for (z = [top - 1, top * 0.45]) for (s = [-1, 1])                    // wales round the cluster
            translate([-PIER_X / 2, s * (PIER_Y / 2 + 0.1) - 0.35, z]) cube([PIER_X, 0.7, 0.9]);
        for (s = [-1, 1]) for (j = [0 : 4]) let(y = -PIER_Y / 2 + 1 + j * (PIER_Y - 2) / 5)   // X braces on the ends
            translate([s * (PIER_X / 2 + 0.05), 0, 0]) bar([0, y, 1], [0, y + (PIER_Y - 2) / 5, top - 1.5], [0.4, 0.6, 0.6]);
    }
    if (ERA == "1928") paint("sheath")                 // boxed in with diagonal planks to above high water
        difference() {
            translate([-PIER_X / 2 - 0.6, -PIER_Y / 2 - 0.6, 0]) cube([PIER_X + 1.2, PIER_Y + 1.2, top - 0.5]);
            translate([-PIER_X / 2 - 0.1, -PIER_Y / 2 - 0.1, -1]) cube([PIER_X + 0.2, PIER_Y + 0.2, top + 1]);
            intersection() {                           // diagonal plank seams on the long faces
                for (k = [-30 : 30]) translate([k * 1.6, -20, -1]) rotate([0, -45, 0]) cube([0.08, 40, 80]);
                difference() { translate([-50, -50, -2]) cube([100, 100, 100]); translate([-50, -PIER_Y / 2 - 0.3, -3]) cube([100, PIER_Y + 0.6, 110]); }
            }
            intersection() {                           // and on the ends
                for (k = [-30 : 30]) translate([-20, k * 1.6, -1]) rotate([45, 0, 0]) cube([40, 0.08, 80]);
                difference() { translate([-50, -50, -2]) cube([100, 100, 100]); translate([-PIER_X / 2 - 0.3, -50, -3]) cube([PIER_X + 0.6, 100, 110]); }
            }
        }
}
function lift_n() = max(1, ceil((SEAT - FOOT) * K / 200));
function lift_z(k) = FOOT + k * (SEAT - FOOT) / lift_n();
module bent_raw() {                       // y-z plane: 5 piles (outer two battered), cap, sway X
    top = AP_SEAT - CAP;
    for (y = [-2.5, 0, 2.5]) bar([0, y, FOOT], [0, y, top], [PILE_D, PILE_D, 0.1]);
    for (s = [-1, 1]) bar([0, s * 7, FOOT], [0, s * 5, top], [PILE_D, PILE_D, 0.1]);
    translate([-CAP / 2, -7, top]) cube([CAP, 14, CAP]);
    bar([0, -6.6, 1.5], [0, 5.4, top - 1], [0.4, 0.8, 0.8]);
    bar([0, 6.6, 1.5], [0, -5.4, top - 1], [0.4, 0.8, 0.8]);
}
module approach_raw(rails_too = true) {   // one span: 3 stringers per rail line, ties, guards
    paint("timber") for (y = [-3.75, -3.25, -2.75, 2.75, 3.25, 3.75])
        translate([0, y - th(8 * IN, 0.8) / 2, -AP_STR]) cube([AP_L, th(8 * IN, 0.8), AP_STR]);
    ties_or_deck(AP_L);
    if (rails_too) rails(AP_L);
}
module shoe() {
    translate([-SHOE_X / 2, -SHOE_Y / 2, 0]) cube([SHOE_X, SHOE_Y, 0.5]);
    hull() { translate([-1, -1, 0.5]) cube([2, 2, 0.1]); translate([-0.6, -0.7, SHOE_H - 0.1]) cube([1.2, 1.4, 0.1]); }
}

// =====================================================================
//  TRAIL RAILING (today)
// =====================================================================
RL_H = 54 * IN;
module railing_flat(Lx) {
    n = max(1, round(Lx / 8));
    for (i = [0 : n]) translate([i * (Lx - 0.3) / n, -0.1, 0]) cube([th(4 * IN, 0.8), 0.25, RL_H]);
    for (z = [0.3, RL_H / 2, RL_H - 0.2]) translate([0, -0.1, z - th(2 * IN, 0.7) / 2]) cube([Lx, th(3 * IN, 0.8), th(2 * IN, 0.7)]);
}

// =====================================================================
//  ASSEMBLED SCENE
// =====================================================================
module truss() paint("steel") {
    for (s = [-1, 1]) translate([0, s * TW / 2, BC]) side_raw();
    for (i = [2 : N - 2]) translate([i * P, 0, BC + TH]) strut_raw();
    translate([P, 0, BC + TH]) xlat(SPAN - 2 * P, N - 2, TW / 2);
    ang = atan2(TH, P);
    for (e = [0, 1]) translate([e * SPAN, 0, BC]) mirror([e, 0, 0]) rotate([0, 90 - ang, 0]) rotate([90, 0, 90]) portal_flat();
    for (x = [0, SPAN], s = [-1, 1]) translate([x, s * TW / 2, SEAT]) shoe();
}
module scene() feet() {
    truss();
    translate([0, 0, TIE_Z]) floor_raw();
    for (x = [0, SPAN]) translate([x, 0, 0]) pier_raw();
    for (e = [0, 1]) for (k = [0 : AP_N - 1]) {          // approaches: bents every 15 ft beyond the piers
        x0 = e == 0 ? -PIER_X / 2 - (k + 1) * AP_L : SPAN + PIER_X / 2 + k * AP_L;
        translate([x0, 0, TIE_Z]) approach_raw();
        paint("timber") translate([e == 0 ? x0 : x0 + AP_L, 0, 0]) bent_raw();
    }
    for (x = [-PIER_X / 2, SPAN]) translate([x, 0, TIE_Z]) { ties_or_deck(PIER_X / 2); rails(PIER_X / 2); }
    if (ERA == "trail") paint("railing") for (s = [-1, 1])
        translate([-PIER_X / 2 - AP_N * AP_L, s * 6, TIE_Z + TIE_H + DECK_T]) railing_flat(SPAN + PIER_X + 2 * AP_N * AP_L);
}

// =====================================================================
//  PRINT PIECES
// =====================================================================
function cut_x(Lx, n, k) = k <= 0 ? -50 : k >= PIECES ? Lx + 50 : PIECES <= n ? round(k * n / PIECES) * Lx / n : k * Lx / PIECES;
function cut_z(z0, z1, k) = k <= 0 ? -500 : k >= ZPIECES ? 500 : z0 + k * (z1 - z0) / ZPIECES;
module span_cut(Lx, n, z0 = 0, z1 = 0) {
    if (PIECES <= 1 && ZPIECES <= 1) children();
    else intersection() {
        children();
        translate([PIECES <= 1 ? -500 : cut_x(Lx, n, PIECE - 1), -500, ZPIECES <= 1 ? -500 : cut_z(z0, z1, ZPIECE - 1)])
            cube([PIECES <= 1 ? 1000 : cut_x(Lx, n, PIECE) - cut_x(Lx, n, PIECE - 1), 1000,
                  ZPIECES <= 1 ? 1000 : cut_z(z0, z1, ZPIECE) - cut_z(z0, z1, ZPIECE - 1)]);
    }
}
module flat_xz() translate([0, 0, CH_T / 2]) rotate([90, 0, 0]) children();
FLR_UP = ERA == "trail" ? TIE_H + DECK_T : TIE_H + GUARD_H;
module halfcut(cx) {
    if (HALF == 0) children();
    else intersection() { children(); translate([HALF == 1 ? cx - 500 : cx, -500, -1]) cube([500, 1000, 500]); }
}
module print_part() feet() {
    if (PART == "side") flat_xz() span_cut(SPAN, N, 0, TH) side_raw();
    else if (PART == "portal") translate([0, 0, LA_T / 2]) portal_flat();
    else if (PART == "strut") translate([0, 0, LA_T / 2]) rotate([0, -90, 0]) strut_raw();
    else if (PART == "toplat") halfcut(P / 2) translate([0, 0, LA_T / 2]) toplat_flat();
    else if (PART == "floor") span_cut(SPAN, N) translate([0, 0, FLR_UP]) mirror([0, 0, 1]) floor_raw(false);
    else if (PART == "pier") translate([0, 0, -(LIFT > 1 ? lift_z(LIFT - 1) : FOOT)]) intersection() {
        pier_raw();
        translate([-50, PHALF == 2 ? 0 : -50, LIFT ? lift_z(LIFT - 1) : -50])
            cube([100, PHALF ? 50 : 100, LIFT ? lift_z(LIFT) - lift_z(LIFT - 1) : 600]);
    }
    else if (PART == "bent") translate([0, 0, PILE_D / 2]) rotate([0, -90, 0]) bent_raw();
    else if (PART == "approach") translate([0, 0, FLR_UP]) mirror([0, 0, 1]) approach_raw(false);
    else if (PART == "shoe") shoe();
    else if (PART == "railing") span_cut(SPAN, N) translate([0, 0, 0.13]) rotate([90, 0, 0]) railing_flat(SPAN);
}

if (PART == "all") scene(); else print_part();
echo(str("Snoqualmie River bridge FF-836, 1:", SCALE, ": truss ", round((SPAN + 2) * K), " mm long, ",
         round((TH + CH_W) * K), " mm tall, scene ", round((SPAN + PIER_X + 2 * AP_N * AP_L) * K), " mm; rail ",
         round(RAIL_H * K), " mm above the water"));
