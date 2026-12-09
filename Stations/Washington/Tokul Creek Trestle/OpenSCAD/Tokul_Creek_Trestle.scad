// =====================================================================
//  MILWAUKEE ROAD - TOKUL CREEK TRESTLE (BRIDGE FF-842), NEAR SNOQUALMIE, KING COUNTY, WASH.
//  Curved framed-timber trestle with a steel deck-girder span over Tokul Creek, on the Everett
//  branch (Cedar Falls / Rattlesnake Lake - Snoqualmie - Duvall - Everett). Built 1911 by the
//  C.M.&St.P.; timber stringers renewed 1949; line abandoned 1973; concrete trail deck 1989;
//  King County rehab 2015-16 (new structural timbers and concrete deck panels). Today on the
//  Snoqualmie Valley Trail. NOT ELECTRIFIED: the Everett branch never carried catenary.
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL of the WHOLE BRIDGE, for review.
//
//  KNOWN:
//    - MPL Milwaukee Road Archives item 6705 (MRB00055), "Tokul Creek Bridge", structure
//      FF842, album caption "Tokul Creek Bridge 120' High, July 1912": multi-storey framed
//      timber bents on sills, X sway bracing in every storey, longitudinal X bracing in every
//      bay, and a steel deck plate girder span (stiffened web) carried on timber towers.
//    - About 400 ft long, about 120 ft over the creek (Biking Bis 2016, DJC 2016, MTS Greenway).
//    - Snoqualmie Valley Record: framed bents on timber sills (not piles); "a 75-foot steel
//      girder supports the center span, with 16- and 15-foot trestles on either side";
//      the only trestle on the line fitted to a tightly curving contour; 1949 new stringers.
//    - Google Earth (Shops, 9 Dec 2026): deck curves through roughly 20 deg in the visible
//      part, centre about 47.5571 N, 121.8243 W.
//  ESTIMATES (flag for checking against King County / ICC records - TDQ):
//    - curve radius 1000 ft (about 5 deg 45 min), measured off the Google Earth top view.
//    - span plan: 75 ft girder on the inner tower bents (bearings 73 ft apart), 15 ft tower
//      bays, then 8 bays of 16 ft each side and a timber bulkhead: 391 ft between bulkheads.
//    - ground profile: a symmetric V-canyon, rail 120 ft over the creek (see zg()).
//    - bents: 4 posts 12x12, outer posts battered 2.5 in 12, inner 1 in 12; storeys 20 ft
//      measured down from the cap; 3x10 sway braces and girts; 12x12 cap and sill.
//    - deck: 3 stringers 8x16 under each rail, ties 8x8x10 ft at 14 in, 6x8 guard timbers;
//      girder 7 ft deep, centres 6.5 ft.  Trail deck: 6 in concrete panels, 4.5 ft railing.
//
//  Stand-alone file (no includes, no BOSL2), so it is already a kit file.
//  Built in feet. The track runs along +x at the girder centre (s = 0) and curves left
//  (towards +y) with radius R. z = 0 is the creek bed; top of rail at z = RAIL_H.
//  SCALE: 29 = G (1:29), 48 = O, 87 = HO.
//  ERA  = "railroad" (1911-1973) or "trail" (concrete deck and railing, 1989 and 2016).
//  PART = "all" (assembled, coloured) or a print piece, laid flat on the bed:
//    "storey"     one storey frame of an ordinary bent, STOREY = 1 (top, with the cap) .. N.
//                 Identical for every bent that reaches that storey.
//    "tower_top"  storey 1 of an inner tower bent (cap lowered to carry the girder).
//    "foot"       the bottom part storey and sill of bent BENT (1 = inner tower, 2 = outer
//                 tower, 3..10 ordinary bents going outward). Print 2 of each (both ends).
//    "bay"        one longitudinal bracing panel (girt + X) for one storey of one bay,
//                 LEN = 16 or 15 ft. Glues to the outer posts' outside faces.
//    "deck"       stringers + ties + guard timbers (railroad) or stringers + slab + railing
//                 (trail) for one bay, LEN = 16 or 15 ft. Rails are commercial rail.
//    "girder"     the 75 ft girder pair, upside down. PIECES / PIECE cut it in lengths.
//    "girder_deck" the ties (or slab and railing) that sit on the girder. PIECES / PIECE.
//    "bulkhead"   the timber end bulkhead (2).
//    WP / WPIECE cut a bent piece across its width (O and G lower storeys), HP / HPIECE cut a
//    foot into lower and upper parts (G).
//  PAINT = "" all, or one of timber, steel, ties, rail, slab, railing, ground (render script).
//  ECHO lines "BENT,..." list every bent for make_kit.py and the instructions.
// =====================================================================
SCALE   = 87;
PART    = "all";
ERA     = "railroad";
STOREY  = 1;
BENT    = 1;
LEN     = 16;
PIECES  = 1;
PIECE   = 1;
WP      = 1;
WPIECE  = 1;
HP      = 1;
HPIECE  = 1;
PAINT   = "";
GROUND  = false;          // add the canyon terrain to "all" (renders)

COL_TIMB  = "#6B5E50";    // weathered fir / creosote
COL_STEEL = "#262626";
COL_TIES  = "#4A3A2C";
COL_RAIL  = "#5A4A40";
COL_SLAB  = "#B9B5AB";
COL_RAILG = "#3A3A3A";
COL_GRND  = "#5A5A3E";
PAINTS = [["timber", COL_TIMB], ["steel", COL_STEEL], ["ties", COL_TIES], ["rail", COL_RAIL],
          ["slab", COL_SLAB], ["railing", COL_RAILG], ["ground", COL_GRND]];
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0]) children(); }

IN = 1 / 12;
K  = 304.8 / SCALE;                       // mm per real foot
function minft(mm) = mm / K;
function th(real_ft, mm) = max(real_ft, minft(mm));
module feet() scale(K) children();

// ---------- plan (estimates, see header) ----------
R      = 1000;            // curve radius, ft
RAIL_H = 120;             // top of rail over the creek bed
GL     = 75;              // girder overall length
GB     = 73;              // girder bearing centres = inner tower bent spacing
TB     = 15;              // tower bay
BB     = 16;              // ordinary bay
NB     = 8;               // ordinary bays each side
S_IN   = GB / 2;
STA    = concat([S_IN, S_IN + TB], [for (i = [1 : NB]) S_IN + TB + i * BB]);   // bents 1..10, one side
S_END  = S_IN + TB + (NB + 1) * BB;     // bulkhead
NBENT  = len(STA);

// ground: rail 120 ft over the creek, meeting grade at the bulkheads (estimate)
function zg(s) = let(a = min(abs(s) / (S_END + 4), 1)) RAIL_H * pow(a, 1.43);

// ---------- deck sizes ----------
RAIL_HT = 6 * IN;  GAUGE = 56.5 * IN;  RAIL_HEAD = th(2.75 * IN, 0.5);
TIE_H = 8 * IN;  TIE_W = 8 * IN;  TIE_L = 10;  TIE_SP = 14 * IN;
GUARD_W = 8 * IN;  GUARD_H = 6 * IN;  GUARD_Y = 4.0;
STR_D = 16 * IN;  STR_B = 8 * IN;  STR_N = 3;  STR_Y = GAUGE / 2 + RAIL_HEAD / 2;
CAP_T = 1;  SILL_T = 1;  CAP_L = 14;
CAP_TOP = RAIL_H - RAIL_HT - TIE_H - STR_D;  // top of an ordinary cap
CAP_U   = CAP_TOP - CAP_T;                    // cap underside: u = 0 here, u measured downward
// girder
GD = 7;  GSP = 6.5;  FW = 16 * IN;  FLT = th(1.5 * IN, 0.6);  WEB = th(0.5 * IN, 0.8);
STF = th(0.75 * IN, 0.6);  SHOE = 0.5;
GTOP = CAP_TOP + STR_D;                       // girder top = stringer top
DROP = GTOP - GD - SHOE - CAP_TOP;            // inner tower cap is this much lower (negative)
TDROP = -DROP;

// ---------- bent frame ----------
PW  = th(12 * IN, 1.4);                       // post 12x12
BRW = th(10 * IN, 0.9);  BRT = th(3 * IN, 0.8);   // sway brace / girt 3x10
SH  = 20;  MINF = 6;
YI0 = 2.5;  BI = 1 / 12;                      // inner post centre at the cap, batter
YO0 = 5.5;  BO = 2.5 / 12;                    // outer post centre at the cap, batter
function yi(u) = YI0 + u * BI;
function yo(u) = YO0 + u * BO;
function ph(s) = CAP_U - zg(s) - SILL_T;      // post length, cap underside to sill top
function nfull(s) = max(0, floor((ph(s) - MINF) / SH));
function foot(s) = ph(s) - nfull(s) * SH;
NMAX = max([for (s = STA) nfull(s)]);
UMAX = ph(0);                                  // a bent as deep as the canyon, for generic storeys

module bar(a, b, s) hull() { translate(a) cube(s, center = true); translate(b) cube(s, center = true); }

// one bent in local coordinates: x thickness (bracing face at x = -PW/2), y across, z up,
// z = 0 at the ordinary cap underside (so z = -u). L = post length below the cap underside,
// top = u where this bent's cap underside sits (0, or TDROP for an inner tower bent).
module bent_local(L, top = 0, cap = true, sill = true) {
    f = -PW / 2;
    // posts
    for (s = [-1, 1]) {
        hull() { translate([0, s * yo(top), -top]) cube([PW, PW, 0.02], center = true);
                 translate([0, s * yo(L),   -L])   cube([PW, PW, 0.02], center = true); }
        hull() { translate([0, s * yi(top), -top]) cube([PW, PW, 0.02], center = true);
                 translate([0, s * yi(L),   -L])   cube([PW, PW, 0.02], center = true); }
    }
    if (cap) translate([-PW / 2, -CAP_L / 2, -top]) cube([PW, CAP_L, CAP_T]);
    if (sill) translate([-PW / 2, -(yo(L) + 1.5), -L - SILL_T]) cube([PW, 2 * (yo(L) + 1.5), SILL_T]);
    // girts at every storey level above the foot, and just under the cap
    lv = [for (k = [1 : max(1, floor((L - MINF) / SH))]) if (k * SH < L - MINF + 0.01) k * SH];
    for (u = concat([top + BRW / 2 + 0.05], lv))
        translate([f + BRT / 2, 0, -u]) cube([BRT, 2 * yo(u) + PW, BRW], center = true);
    // sway X in each storey, outer post to outer post
    edges = concat([top], lv, [L]);
    for (k = [0 : len(edges) - 2]) let(u0 = edges[k] + (k == 0 ? BRW : 0), u1 = edges[k + 1])
        for (s = [-1, 1]) bar([f + BRT / 2, s * yo(u0), -u0], [f + BRT / 2, -s * yo(u1), -u1], [BRT, BRW, BRW]);
}

// piece cutting: u window [ua, ub] (downward), width piece, height piece
module cut_u(ua, ub) intersection() { children(); translate([-5, -200, -ub]) cube([10, 400, ub - ua]); }
module cut_w(W) {
    if (WP <= 1) children();
    else intersection() {
        children();
        translate([-5, -W + (WPIECE - 1) * 2 * W / WP - (WPIECE == 1 ? 50 : 0), -500])
            cube([10, 2 * W / WP + (WPIECE == 1 || WPIECE == WP ? 50 : 0), 1000]);
    }
}
function ucut(k) = k * SH + BRW / 2 + 0.05;   // cut just below the girt at level k
module flat() translate([0, 0, PW / 2]) multmatrix([[0, 1, 0, 0], [0, 0, 1, 0], [1, 0, 0, 0], [0, 0, 0, 1]]) children();

module storey_piece(k) cut_w(yo(k * SH) + 2) cut_u(k == 1 ? -5 : ucut(k - 1), ucut(k)) bent_local(UMAX, 0, true, false);
module tower_top_piece() cut_w(yo(SH) + 2) cut_u(-5, ucut(1)) bent_local(UMAX, TDROP, true, false);
module foot_piece(i) let(s = STA[i - 1], n = nfull(s), L = ph(s), ua = n == 0 ? -5 : ucut(n),
                         um = (ua + L + SILL_T) / 2,
                         a = HP <= 1 ? ua : (HPIECE == 1 ? um : ua), b = HP <= 1 ? L + 5 : (HPIECE == 1 ? L + 5 : um))
    cut_w(yo(L) + 3) cut_u(a, b) bent_local(L, i == 1 ? TDROP : 0, n == 0, true);

// ---------- curve placement ----------
function ang(s) = s / R * 180 / PI;
function P(s, y, z) = [(R - y) * sin(ang(s)), R - (R - y) * cos(ang(s)), z];
module at(s) translate(P(s, 0, 0)) rotate([0, 0, ang(s)]) children();
module chord(s0, s1) let(a = P(s0, 0, 0), b = P(s1, 0, 0), h = atan2(b[1] - a[1], b[0] - a[0]))
    translate(a) rotate([0, 0, h]) children();
function clen(s0, s1) = norm(P(s1, 0, 0) - P(s0, 0, 0));

// ---------- longitudinal bay bracing between two bents (assembled) ----------
function qb(side, s, u) = P(s, side * (yo(u) + PW / 2 + BRT / 2), CAP_U - u);
module bay_bracing(sa, sb) {
    La = ph(sa); Lb = ph(sb); Lm = min(La, Lb);
    lv = [for (k = [1 : max(1, floor(Lm / SH))]) if (k * SH < Lm - 0.5) k * SH];
    edges = concat([BRW], lv, [Lm]);
    for (side = [-1, 1]) {
        for (u = lv) bar(qb(side, sa, u), qb(side, sb, u), [BRT, BRT, BRW]);
        for (k = [0 : len(edges) - 2]) let(u0 = edges[k], u1 = edges[k + 1]) {
            bar(qb(side, sa, u0), qb(side, sb, u1), [BRT, BRT, BRW]);
            bar(qb(side, sb, u0), qb(side, sa, u1), [BRT, BRT, BRW]);
        }
    }
}
// flat bay panel for printing: x along the bay, y = height (girt at y = 0), z thickness
module bay_flat(L) {
    translate([-PW / 2, 0, 0]) cube([L + PW, BRW, BRT]);
    bar([0, BRW / 2, BRT / 2], [L, SH - BRW / 2, BRT / 2], [BRW, BRW, BRT]);
    bar([L, BRW / 2, BRT / 2], [0, SH - BRW / 2, BRT / 2], [BRW, BRW, BRT]);
}

// ---------- deck ----------
module stringers(L) for (s = [-1, 1]) for (j = [0 : STR_N - 1])
    translate([0, s * STR_Y - STR_N * STR_B / 2 + j * STR_B, 0]) cube([L, STR_B - 0.01, STR_D]);
module deck_top(L, rails = true) {       // z = 0 at the tie bottoms
    if (ERA == "trail") {
        paint("slab") translate([0, -6, 0]) cube([L, 12, th(6 * IN, 1.0)]);
        paint("railing") for (s = [-1, 1]) {
            for (i = [0 : max(1, round(L / 8))]) translate([i * (L - 0.3) / max(1, round(L / 8)), s * 5.8 - 0.15, 0.5]) cube([th(3 * IN, 0.8), 0.3, 4.5]);
            translate([0, s * 5.8 - 0.1, 4.9]) cube([L, th(2 * IN, 0.7), th(2 * IN, 0.7)]);
            translate([0, s * 5.8 - th(1 * IN, 0.5) / 2, 1.0]) cube([L, th(1 * IN, 0.5), 3.6]);   // mesh panel
        }
    } else {
        paint("ties") {
            for (i = [0 : floor(L / TIE_SP) - 1]) translate([i * TIE_SP + 0.1, -TIE_L / 2, 0]) cube([TIE_W, TIE_L, TIE_H]);
            for (s = [-1, 1]) translate([0, s * GUARD_Y - GUARD_W / 2, TIE_H]) cube([L, GUARD_W, GUARD_H]);
        }
        if (rails) paint("rail") for (s = [-1, 1]) translate([0, s * STR_Y - RAIL_HEAD / 2, TIE_H]) cube([L, RAIL_HEAD, RAIL_HT]);
    }
}
module bay_deck(L, rails = true) { paint("timber") stringers(L); translate([0, 0, STR_D]) deck_top(L, rails); }

// ---------- girder pair, x 0..L, z = 0 at the girder top ----------
module girder_pair(L, D) {
    nst = max(2, round(L / 5));  ncf = max(2, round(L / 15));
    for (s = [-1, 1]) translate([0, s * GSP / 2, 0]) {
        translate([0, -WEB / 2, -D]) cube([L, WEB, D]);
        translate([0, -FW / 2, -FLT]) cube([L, FW, FLT]);
        translate([0, -FW / 2, -D]) cube([L, FW, FLT]);
        for (i = [0 : nst]) translate([i * (L - STF) / nst, -FW * 0.45, -D]) cube([STF, FW * 0.9, D]);
        for (x = [0.4, L - 1.6]) translate([x, -0.6, -D - SHOE]) cube([1.2, 1.2, SHOE]);   // shoes
    }
    for (i = [0 : ncf]) let(x = 0.6 + i * (L - 1.2) / ncf) {
        for (z = [-FLT - BRW / 2, -D + FLT + BRW / 2]) translate([x, 0, z]) cube([BRT, GSP, BRW], center = true);
        for (s = [-1, 1]) bar([x, s * GSP / 2, -FLT - BRW / 2], [x, -s * GSP / 2, -D + FLT + BRW / 2], [BRT, BRW, BRW]);
    }
}

// ---------- bulkhead (end), local: x along the track (fill side at +x), y across ----------
module bulkhead_local(H) {
    translate([-PW / 2, -CAP_L / 2, -CAP_T]) cube([PW, CAP_L, CAP_T]);
    for (y = [-5, -2, 2, 5]) translate([-PW / 2, y - PW / 2, -CAP_T - H]) cube([PW, PW, H]);
    translate([PW / 2, -CAP_L / 2, -CAP_T - H]) cube([th(4 * IN, 0.8), CAP_L, H]);          // planks
}
function bh() = max(3, CAP_U - zg(S_END) + 2);

// ---------- terrain (renders) ----------
module terrain() {
    st = [for (s = [-S_END - 60 : 6 : S_END + 60]) s];
    for (i = [0 : len(st) - 2]) hull() for (s = [st[i], st[i + 1]]) at(s)
        translate([-0.05, -160, -10]) cube([0.1, 320, zg(s) + 10 - (abs(s) < 18 ? 1.5 : 0)]);
}

// ---------- assembled bridge ----------
module bridge() {
    for (side = [-1, 1]) {
        for (i = [1 : NBENT]) let(s = side * STA[i - 1]) at(s) translate([0, 0, CAP_U])
            paint("timber") rotate([0, 0, side > 0 ? 0 : 180]) bent_local(ph(abs(s)), i == 1 ? TDROP : 0, true, true);
        // longitudinal bracing: tower bay and ordinary bays
        paint("timber") for (i = [1 : NBENT - 1]) bay_bracing(side * STA[i - 1], side * STA[i]);
        // decks
        for (i = [1 : NBENT - 1]) let(a = side * STA[i - 1], b = side * STA[i], s0 = min(a, b), s1 = max(a, b))
            chord(s0, s1) translate([0, 0, CAP_TOP]) bay_deck(clen(s0, s1) - 0.05);
        let(a = side * STA[NBENT - 1], b = side * S_END, s0 = min(a, b), s1 = max(a, b))
            chord(s0, s1) translate([0, 0, CAP_TOP]) bay_deck(clen(s0, s1) - 0.05);
        // bulkhead
        at(side * S_END) translate([0, 0, CAP_TOP]) rotate([0, 0, side > 0 ? 0 : 180]) paint("timber") bulkhead_local(bh());
    }
    // girder span
    chord(-S_IN, S_IN) translate([-(GL - GB) / 2, 0, GTOP]) {
        paint("steel") girder_pair(clen(-S_IN, S_IN) + (GL - GB), GD);
        deck_top(clen(-S_IN, S_IN) + (GL - GB));
    }
    if (GROUND) paint("ground") terrain();
}

// ---------- print pieces ----------
module span_cut(L) {
    if (PIECES <= 1) children();
    else intersection() {
        children();
        translate([(PIECE - 1) * L / PIECES - (PIECE == 1 ? 5 : 0), -100, -100])
            cube([L / PIECES + (PIECE == 1 || PIECE == PIECES ? 5 : 0), 200, 200]);
    }
}
module print_part() feet() {
    if (PART == "storey") flat() storey_piece(STOREY);
    else if (PART == "tower_top") flat() tower_top_piece();
    else if (PART == "foot") flat() foot_piece(BENT);
    else if (PART == "bay") bay_flat(LEN);
    else if (PART == "deck") { stringers(LEN); translate([0, 0, STR_D]) deck_top(LEN, false); }
    else if (PART == "girder") span_cut(GL) mirror([0, 0, 1]) girder_pair(GL, GD);
    else if (PART == "girder_deck") span_cut(GL) deck_top(GL, false);
    else if (PART == "bulkhead") rotate([0, -90, 0]) bulkhead_local(bh());
}

if (PART == "all") feet() bridge(); else print_part();

for (i = [1 : NBENT]) let(s = STA[i - 1])
    echo(str("BENT,", i, ",", s, ",", round(zg(s) * 10) / 10, ",", round(ph(s) * 10) / 10, ",", nfull(s), ",",
             round(foot(s) * 10) / 10, ",", round(2 * (yo(ph(s)) + 1.5) * 10) / 10));
echo(str("TOKUL,1:", SCALE, ",NMAX=", NMAX, ",length ", 2 * S_END, " ft = ", round(2 * S_END * K), " mm, rail ",
         RAIL_H * K, " mm over the creek, curve R ", R, " ft = ", round(R * K), " mm, cap drop at girder ", TDROP, " ft"));
