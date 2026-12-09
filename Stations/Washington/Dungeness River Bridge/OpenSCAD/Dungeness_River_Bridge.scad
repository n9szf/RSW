// =====================================================================
//  MILWAUKEE ROAD - DUNGENESS RIVER BRIDGE PA-130, near SEQUIM, WASH.
//  Timber Howe through truss with pile trestle approaches, Port Angeles branch
//  (built 1915-16 by the Seattle, Port Angeles & Western, a Milwaukee Road subsidiary;
//  truss renewed 1930 "to the same design"; Milwaukee Road service until 1980,
//  Seattle & North Coast until 1985). Today the centre of Railroad Bridge Park on the
//  Olympic Discovery Trail (Jamestown S'Klallam Tribe). NRHP 82004201 (1982).
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL, for review.
//
//  KNOWN (published):
//    - Milwaukee Road bridge number PA-130 (MPL MRB00165, five photos, Lewis Photo
//      14 Feb 1922, after the Dec 1921 flood; public domain).
//    - 156 ft timber Howe through truss, uncovered, "22 feet high"; east approach
//      15-span pile trestle 251 ft long, 19 ft high (1961); west approach 38-span pile
//      trestle 610 ft long, 20 ft high (1964) (NRHP form 1982). 610 / 38 = 16 ft spans.
//    - One of two Milwaukee Road standard timber Howe trusses left in Washington; the
//      standard trusses were about 150 ft (NRHP).
//    - 1922 photos: inclined end posts, X-braced panels (main brace + counter), groups of
//      vertical iron rods at each panel point, top lateral struts with X bracing, portal
//      knee braces, floor beams passing out through the bottom chord.
//  ESTIMATE (no drawing yet - TDQ):
//    - 12 panels; top chord panel points 12 ft apart, end posts battered 6 ft (photos
//      MRB00165_3/_4: top chord about 0.92 of the bottom chord, rod groups counted).
//    - Height 27 ft from the bottom of the bottom chord to the top of the top chord.
//      Read the NRHP "22 ft" as height above the deck; 1922 broadside photo gives
//      about 26-30 ft overall.
//    - Truss centres 17 ft; all member sizes (chords 16 x 16 in / 15 x 14 in, end post
//      16 x 18, main braces 12 x 14, counters 8 x 8, rods 1-3/4 in, 2 to 4 per panel
//      point); floor system (floor beams 12 x 18 at every panel point, 2 stringers of
//      2 plies under each rail, ties 8 x 8 x 10 ft at 14 in, 6 x 8 guard timbers).
//    - Approach bents: 5 piles (outer two battered 1:4), 14 x 14 cap, X sway braces;
//      end piers as a pair of pile bents, the outer one carrying the trestle stringers
//      and the inner one the truss shoe (1922 photo shows crib blocking after the flood).
//    - Rail 20 ft above the gravel bar.
//
//  Stand-alone file (no includes, no BOSL2), so it is already a kit file.
//  Built in feet: x along the track (x = 0 at the west end of the truss bottom chord),
//  y across (y < 0 = south side), z = 0 is the gravel bar.
//  SCALE: 29 = G (1:29), 48 = O, 87 = HO.
//  N_APPROACH = trestle spans shown at each end (16 ft each).
//  ERA = "railroad" (ties, rails, guard timbers) or "trail" (plank deck and railings).
//  PART = "all" (assembled, coloured) or a print piece, laid flat on the bed:
//    "truss_side"  one truss side (print 2), outer face down. PIECES / PIECE cut it at
//                  panel points: HO 3, O 6, G 12 (one panel each). G also needs
//                  HALF = 1 / 2 (lower / upper half), as it is 284 mm high.
//    "top_lateral" overhead struts and X bracing, flat. PIECES / PIECE as above.
//    "portal"      one portal strut with knee braces (print 2).
//    "floor"       floor beams, stringers, ties (railroad) or planks (trail), printed
//                  upside down. PIECES / PIECE as above. Guard timbers are strip wood
//                  (6 x 8 scale) glued on after, as are the guards on the "span" pieces.
//    "bent"        one approach pile bent, flat, sway braces up (print 2 x N_APPROACH).
//    "pier"        one end pier (pair of bents with caps), flat side down (print 2).
//    "span"        one 16 ft approach deck span (stringers + ties), upside down.
//    "railing"     trail-era railing panel for one truss side (trail only).
//    Rails are commercial rail (code 100 HO, 148 O, 250 G).
//  RODS = true prints the iron rods on the truss sides; false leaves them off so they can
//  be made from brass wire (0.5 mm HO, 0.9 mm O, 1.5 mm G) through drilled holes.
//  PAINT = "" all, or one of timber, rods, ties, rail, planks, railing (render script).
// =====================================================================
SCALE      = 87;
PART       = "all";
PIECES     = 1;
PIECE      = 1;
HALF       = 0;   // G truss sides: 1 = lower half, 2 = upper half (cut at mid-height)
N_APPROACH = 3;
ERA        = "railroad";
RODS       = true;
PAINT      = "";

COL_TIMB = "#5B4A3A";   // creosoted, weathered (Flickr 2010s: grey-brown)
COL_RODS = "#2B2A28";
COL_TIES = "#4A3A2C";
COL_RAIL = "#5A4A40";
COL_PLNK = "#8C7A62";
COL_RAILG = "#6A5844";
PAINTS = [["timber", COL_TIMB], ["rods", COL_RODS], ["ties", COL_TIES], ["rail", COL_RAIL],
          ["planks", COL_PLNK], ["railing", COL_RAILG]];
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0]) children(); }

IN = 1 / 12;
K  = 304.8 / SCALE;                       // mm per real foot
function minft(mm) = mm / K;              // smallest printable size, in real feet
function th(real_ft, mm) = max(real_ft, minft(mm));
module feet() scale(K) children();

// ---------- truss (estimates, see header) ----------
L    = 156;               // bottom chord length (NRHP)
H    = 27;                // bottom of bottom chord to top of top chord
NP   = 12;                // panels
B    = 6;                 // end post batter
P    = (L - 2 * B) / NP;  // panel length (12 ft)
function nx(i) = B + i * P;
TC   = 17;                // truss centres
BCH  = 16 * IN;  CHT = 16 * IN;        // bottom chord depth, chord thickness across
TCH  = 15 * IN;
zb   = BCH / 2;  zt = H - TCH / 2;     // chord centre lines
EPW  = 18 * IN;                        // end post (in plane)
MBW  = 14 * IN;  MBT = 12 * IN;        // main brace
CBW  = th(8 * IN, 0.7);  CBT = th(8 * IN, 0.7);   // counter
ROD  = th(1.75 * IN, 0.45);
function nrods(i) = (i <= 1 || i >= NP - 1) ? 4 : (i <= 3 || i >= NP - 3) ? 3 : 2;

// ---------- floor and track ----------
RAIL_Z = 20;                           // top of rail above the gravel bar
RAIL_HT = 6 * IN;  GAUGE = 56.5 * IN;  RAIL_HEAD = th(2.75 * IN, 0.5);
TIE_H = 8 * IN;  TIE_W = 8 * IN;  TIE_L = 10;  TIE_SP = 14 * IN;
GUARD_W = 8 * IN;  GUARD_H = 6 * IN;  GUARD_Y = 4.25;
FB_W = 12 * IN;  FB_H = 18 * IN;       // floor beam
STR_W = 2 * 8 * IN;  STR_H = 16 * IN;  STR_Y = GAUGE / 2 + 1 * IN;   // stringer (2 plies)
// stack inside the truss, from the bottom of the bottom chord (local z)
FB_Z0 = -3 * IN;                       // floor beams pass through the chord
STR_Z0 = FB_Z0 + FB_H;
TIE_Z0 = STR_Z0 + STR_H;
RAIL_LOCAL = TIE_Z0 + TIE_H + RAIL_HT; // rail top above chord bottom
TZ = RAIL_Z - RAIL_LOCAL;              // truss bottom above the gravel bar
PLANK_T = 4 * IN;

// ---------- approach trestle ----------
SPAN = 16;
CAP_W = 14 * IN;  CAP_H = 14 * IN;  CAP_L = 14;
PILE_D = th(14 * IN, 1.2);
CAP_TOP = RAIL_Z - RAIL_HT - TIE_H - STR_H;     // trestle cap top
PILES_Y = [-5.0, -2.5, 0, 2.5, 5.0];
BATTER = 1 / 4;
SWAY_W = th(10 * IN, 0.8);  SWAY_T = th(3 * IN, 0.7);

module bar(a, b, s) hull() { translate(a) cube(s, center = true); translate(b) cube(s, center = true); }

// member in the x-z plane from a = [x, z] to b = [x, z]: in-plane width w, thickness t
// across, occupying y = w0 .. w0 + t
module mem(a, b, w, t, w0 = 0) {
    dx = b[0] - a[0]; dz = b[1] - a[1]; len = sqrt(dx * dx + dz * dz);
    translate([a[0], w0, a[1]]) rotate([0, -atan2(dz, dx), 0]) translate([-w / 2 * 0, 0, -w / 2]) cube([len, t, w]);
}
// member extended by e at both ends (so joints overlap)
module memx(a, b, w, t, w0 = 0, e = 0.4) {
    dx = b[0] - a[0]; dz = b[1] - a[1]; len = sqrt(dx * dx + dz * dz);
    ux = dx / len; uz = dz / len;
    mem([a[0] - ux * e, a[1] - uz * e], [b[0] + ux * e, b[1] + uz * e], w, t, w0);
}

// ---------- one truss side, outer face at y = 0, members going +y (inward) ----------
module truss_side() {
    paint("timber") {
        translate([0, 0, 0]) cube([L, CHT, BCH]);                                   // bottom chord
        translate([B - 0.6, 0, H - TCH]) cube([L - 2 * B + 1.2, CHT, TCH]);         // top chord
        for (m = [0, 1]) let(x0 = m ? L - 0.9 : 0.9, x1 = m ? L - B : B)            // end posts
            memx([x0, zb], [x1, zt], EPW, CHT, 0, 0.5);
        for (i = [0 : NP - 1]) let(xa = nx(i), xb = nx(i + 1), left = (i + 0.5) < NP / 2) {
            // main brace (Howe: compression, foot toward the nearer support)
            if (left) memx([xa + 0.5, zb + 0.4], [xb - 0.5, zt - 0.4], MBW, MBT, 0, 0.4);
            else      memx([xb - 0.5, zb + 0.4], [xa + 0.5, zt - 0.4], MBW, MBT, 0, 0.4);
            // counter brace
            if (left) memx([xb - 0.4, zb + 0.4], [xa + 0.4, zt - 0.4], CBW, CBT, 0, 0.3);
            else      memx([xa + 0.4, zb + 0.4], [xb - 0.4, zt - 0.4], CBW, CBT, 0, 0.3);
        }
        // angle blocks on the chords at each panel point
        for (i = [0 : NP]) {
            translate([nx(i) - 0.9, 0, BCH]) cube([1.8, MBT, 0.5]);
            translate([nx(i) - 0.9, 0, H - TCH - 0.5]) cube([1.8, MBT, 0.5]);
        }
    }
    if (RODS) paint("rods") for (i = [0 : NP]) let(n = nrods(i))
        for (k = [0 : n - 1]) translate([nx(i) + (k - (n - 1) / 2) * 0.45 - ROD / 2, 0, -0.25])
            cube([ROD, ROD, H + 0.5]);
}
// ---------- top laterals: struts across at each top panel point + X bracing ----------
TL_Z = H - TCH + 2 * IN;     // underside of struts
STRUT = 10 * IN;  LAT = th(6 * IN, 0.8);
module top_lateral() paint("timber") {
    yi = TC / 2 - CHT / 2;   // inner face of the chords
    for (i = [0 : NP]) translate([nx(i) - STRUT / 2, -yi, TL_Z]) cube([STRUT, 2 * yi, STRUT]);
    for (i = [0 : NP - 1]) for (s = [-1, 1])
        bar([nx(i), s * (yi - 0.3), TL_Z + LAT / 2], [nx(i + 1), -s * (yi - 0.3), TL_Z + LAT / 2], [LAT, LAT, LAT]);
}

// ---------- portal: strut + knee braces in the plane of the end post ----------
PORT_D = 3.5;   // portal beam, measured down the end post
module portal_flat() {       // u across (y), v down the post (>= 0), thickness 0..t
    yi = TC / 2 - CHT / 2;
    t = 10 * IN;
    translate([-yi, PORT_D, 0]) cube([2 * yi, 12 * IN, t]);                  // portal beam
    for (s = [-1, 1]) {
        bar([s * (yi - 0.4), PORT_D + 6, t / 2], [s * (yi - 4), PORT_D + 0.5, t / 2], [0.7, 0.7, t]);
        bar([s * (yi - 0.4), 0.3, t / 2], [s * (yi - 2.5), PORT_D + 0.5, t / 2], [0.6, 0.6, t]);
    }
}
module portal_in_place(m) {    // m = 0 west end, 1 east end
    x0 = m ? L - 0.9 : 0.9;  x1 = m ? L - B : B;
    dx = x0 - x1; dz = zb - zt; len = sqrt(dx * dx + dz * dz);
    // columns: u -> y, v -> down the post, w -> along the track (inward)
    multmatrix([[0, dx / len, m ? -1 : 1, x1], [1, 0, 0, 0], [0, dz / len, 0, zt], [0, 0, 0, 1]])
        translate([0, 0, -5 * IN]) paint("timber") portal_flat();
}

// ---------- floor system (local z = 0 at the bottom of the bottom chord) ----------
module floor_sys(rails = true, inner = false) {
    guards = !inner;
    yo = inner ? TC / 2 - CHT / 2 - 0.02 : TC / 2 + CHT / 2 + 1.5;
    paint("timber") {
        for (x = concat([1.2], [for (i = [0 : NP]) nx(i)], [L - 1.2])) translate([x - FB_W / 2, -yo, FB_Z0]) cube([FB_W, 2 * yo, FB_H]);
        for (s = [-1, 1]) translate([0.3, s * STR_Y - STR_W / 2, STR_Z0]) cube([L - 0.6, STR_W, STR_H]);
    }
    deck_top(0.3, L - 0.3, TIE_Z0, rails, guards);
}
// ties/guards/rails or trail planks from x0 to x1, z0 = underside of ties
module deck_top(x0, x1, z0, rails = true, guards = true) {
    if (ERA == "railroad") {
        paint("ties") for (x = [x0 + TIE_W / 2 : TIE_SP : x1 - TIE_W / 2])
            translate([x - TIE_W / 2, -TIE_L / 2, z0]) cube([TIE_W, TIE_L, TIE_H]);
        if (guards) paint("timber") for (s = [-1, 1]) translate([x0, s * GUARD_Y - GUARD_W / 2, z0 + TIE_H]) cube([x1 - x0, GUARD_W, GUARD_H]);
        if (rails) paint("rail") for (s = [-1, 1]) translate([x0, s * (GAUGE / 2 + RAIL_HEAD / 2) - RAIL_HEAD / 2, z0 + TIE_H])
            cube([x1 - x0, RAIL_HEAD, RAIL_HT]);
    } else {
        paint("planks") translate([x0, -6.5, z0]) cube([x1 - x0, 13, PLANK_T]);
    }
}
// trail-era railing (posts + two rails), one side, at y = 0
module railing(x0, x1) paint("railing") {
    for (x = [x0 : 6 : x1]) translate([x, -0.25, 0]) cube([0.33, 0.33, 3.5]);
    for (z = [1.6, 3.3]) translate([x0, -0.17, z]) cube([x1 - x0 + 0.33, 0.25, 0.33]);
}

// ---------- pile bent (in the y-z plane, x = 0 is the bent centre); z = 0 at ground ----------
function py(y, z, top) = y == 0 || abs(y) < 3 ? y : sign(y) * (abs(y) + (top - z) * BATTER);
module bent(top, cap = true) {
    for (y = PILES_Y) hull() {
        translate([0, py(y, -1, top), -1]) cylinder(d = PILE_D, h = 0.01, $fn = 12);
        translate([0, py(y, top - CAP_H, top), top - CAP_H - 0.01]) cylinder(d = PILE_D, h = 0.01, $fn = 12);
    }
    if (cap) translate([-CAP_W / 2, -CAP_L / 2, top - CAP_H]) cube([CAP_W, CAP_L, CAP_H]);
    // sway braces on the downstream face, two levels when tall
    lv = top > 12 ? [[1.5, (top - CAP_H) / 2], [(top - CAP_H) / 2, top - CAP_H - 0.7]] : [[1.5, top - CAP_H - 0.7]];
    for (l = lv) for (s = [-1, 1])
        bar([-PILE_D / 2 - SWAY_T / 2, s * py(5, l[0], top), l[0]], [-PILE_D / 2 - SWAY_T / 2, -s * py(5, l[1], top), l[1]], [SWAY_T, SWAY_W, SWAY_W]);
    for (l = lv) translate([-PILE_D / 2 - SWAY_T, -py(5, l[0], top) - 0.3, l[0] - SWAY_W / 2]) cube([SWAY_T, 2 * py(5, l[0], top) + 0.6, SWAY_W]);
}
// approach span: stringer chords on caps, deck on top; x0 .. x0 + SPAN, z0 = cap top
module span_deck(x0, len, rails = true, guards = true) {
    paint("timber") for (s = [-1, 1]) translate([x0, s * STR_Y - STR_W / 2 - 4 * IN, CAP_TOP]) cube([len, STR_W + 8 * IN, STR_H]);
    deck_top(x0, x0 + len, CAP_TOP + STR_H, rails, guards);
}

// ---------- end pier: outer bent (trestle stringers) + inner bent (truss shoe) ----------
PIER_OUT = -1.5;  PIER_IN = 2.0;       // x of the two bents relative to the truss end
SHOE_TOP = TZ;                          // truss bottom chord sits here
module pier(m) {        // m = 0 west, 1 east; in place
    xs = m ? L : 0;  d = m ? 1 : -1;
    xo = xs - d * PIER_OUT;  xi = xs - d * PIER_IN;
    paint("timber") {
        translate([xo, 0, 0]) bent(CAP_TOP);
        translate([xi, 0, 0]) bent(SHOE_TOP - 1.0);
        for (s = [-1, 1]) translate([m ? L - 4 : 0, s * TC / 2 - 1, SHOE_TOP - 1.0]) cube([4, 2, 1.0]);   // corbels
        for (s = [-1, 1]) translate([min(xo, xi) - 0.6, s * 5 - 0.5, SHOE_TOP - 2.2])                     // ties
            cube([abs(xo - xi) + 1.2, 1.0, 1.0]);
    }
}

// ---------- assembled ----------
module truss_in_place() {
    translate([0, 0, TZ]) {
        translate([0, -TC / 2 - CHT / 2, 0]) truss_side();
        translate([0, TC / 2 + CHT / 2, 0]) mirror([0, 1, 0]) truss_side();
        top_lateral();
        for (m = [0, 1]) portal_in_place(m);
        floor_sys(true);
        if (ERA == "trail") for (s = [-1, 1]) translate([0, s * 6.6, TIE_Z0 + PLANK_T]) railing(0.5, L - 0.5);
    }
}
module scene() feet() {
    truss_in_place();
    for (m = [0, 1]) pier(m);
    for (m = [0, 1]) let(xs = m ? L + 1.5 : -1.5, d = m ? 1 : -1) {
        for (k = [1 : N_APPROACH]) paint("timber") translate([xs + d * k * SPAN, 0, 0]) bent(CAP_TOP);
        // deck from the outer pier bent to the last bent, plus the gap over the pier to the truss
        span_deck(m ? xs : xs - N_APPROACH * SPAN, N_APPROACH * SPAN);
        span_deck(m ? L - 0.3 : -1.5, 1.8);
        if (ERA == "trail") for (s = [-1, 1])
            translate([0, s * 6.6, CAP_TOP + STR_H + PLANK_T]) railing(m ? xs : xs - N_APPROACH * SPAN, m ? xs + N_APPROACH * SPAN : xs);
    }
}

// ---------- print pieces, flat on the bed ----------
// cut along x at panel points: piece k of PIECES covers panel range evenly
function cut_x(k) = k <= 0 ? -50 : k >= PIECES ? 1000 : nx(round(k * NP / PIECES)) + 0.9;   // just past the rod group
module xcut() {
    if (PIECES <= 1) children();
    else intersection() {
        children();
        translate([cut_x(PIECE - 1), -100, -100]) cube([cut_x(PIECE) - cut_x(PIECE - 1), 200, 200]);
    }
}
module print_part() feet() {
    if (PART == "truss_side")       // x along, z -> y, outer face (y = 0) on the bed
        xcut() multmatrix([[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) intersection() {
            truss_side();
            translate([-50, -50, HALF == 2 ? H / 2 : -50]) cube([L + 100, 100, HALF == 0 ? 200 : HALF == 1 ? H / 2 + 50 : 100]);
        }
    else if (PART == "top_lateral") xcut() translate([0, 0, -TL_Z]) top_lateral();
    else if (PART == "portal") portal_flat();
    else if (PART == "floor") xcut() translate([0, 0, TIE_Z0 + TIE_H - FB_Z0 + (ERA == "railroad" ? 0 : PLANK_T - TIE_H)])
        mirror([0, 0, 1]) translate([0, 0, -FB_Z0]) floor_sys(false, true);
    else if (PART == "bent")        // y -> x, z -> y, sway-brace face up
        translate([0, 1, PILE_D / 2]) multmatrix([[0, 1, 0, 0], [0, 0, 1, 0], [-1, 0, 0, 0], [0, 0, 0, 1]]) bent(CAP_TOP);
    else if (PART == "pier")
        translate([0, 1, PILE_D / 2]) multmatrix([[0, 1, 0, 0], [0, 0, 1, 0], [-1, 0, 0, 0], [0, 0, 0, 1]]) bent(SHOE_TOP - 1.0);
    else if (PART == "span") translate([0, 0, CAP_TOP + STR_H + (ERA == "railroad" ? TIE_H : PLANK_T)]) mirror([0, 0, 1]) span_deck(0, SPAN, false, false);
    else if (PART == "railing") xcut() multmatrix([[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) translate([0, 0.25, 0]) railing(0.5, L - 0.5);
}

if (PART == "all") scene(); else print_part();
echo(str("Dungeness River bridge PA-130, 1:", SCALE, ": truss ", L * K, " mm long, ", H * K,
         " mm high, ", (TC + CHT) * K, " mm wide; rail ", RAIL_Z * K, " mm above the river bar; scene ",
         (L + 3 + 2 * N_APPROACH * SPAN) * K, " mm long; panel ", P, " ft; rail above chord ", RAIL_LOCAL, " ft"));
