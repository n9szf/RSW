// =====================================================================
//  MILWAUKEE ROAD - LIND VIADUCT (BRIDGE EE194a), LIND, ADAMS COUNTY, WASH.
//  Steel deck-girder viaduct over Lind Coulee and the Northern Pacific (now BNSF Lakeside
//  Sub) main line, just west/south of Lind. Pacific Extension, Idaho Division. A timber
//  trestle (EE194, MPL 6675, 1907) carried the line first; it was replaced by this steel
//  viaduct: five steel towers, two concrete arched piers either side of the NP track and an
//  arched (arcaded) concrete abutment at the high end. Line abandoned 1980; the steel was
//  removed; BNSF blasted one concrete pier on 15 March 2014 for its Lind double track.
//  The arched abutment and one arched pier still stand beside the BNSF (Flickr 2012-2024,
//  Google Earth 2026).
//  NOT ELECTRIFIED: Lind is in the gap between the Coast (Othello) and Rocky Mountain
//  (Avery) electrified districts, so the bridge never carried catenary.
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL, for review.
//
//  KNOWN (published / photos):
//    - Bridge EE194A, "830 ft long on 13 spans" (Cascade Rail Foundation, Palouse to
//      Cascades Trail virtual tour, Lind). MPL 6877 (side view, "EE-194-A") shows the
//      layout: plain concrete abutment, four steel towers, two arched concrete piers with
//      the NP track between them, a fifth steel tower, and the arcaded abutment: read as
//      span 1 abutment-T1 ... 13 T5-arcade, which gives exactly 13 spans.
//    - MPL 6887 / 6889: tapered piers with a tall round-headed opening through the pier,
//      cap with a projecting coping; arcaded abutment = a tall end tower with arches in its
//      end and side faces plus two side walls of five arches whose bottoms step up the
//      embankment slope. Deck girders with vertical stiffeners and a handrail (6887).
//    - Google Earth (viewed on Shops 9 Dec 2026): arcaded abutment at about 46.9677 N,
//      118.6435 W, NW of the BNSF; abutment to far embankment about 300 m (980 ft) incl.
//      the abutments.
//  ESTIMATE (no drawing - TDQ): every dimension. Span plan read from the proportions in
//    MPL 6877 (tower span about equal to the girder spans, NP span about 1.4x, arcade span
//    about 1.3x): 5 tower spans and 6 girder spans of 60 ft, arcade span 80 ft, NP span 90 ft
//    (11 x 60 + 80 + 90 = 830 ft). Top of rail 70 ft above the NP rail (RAIL_H), from the T5
//    tower's height-to-span ratio in 6877. Ground under each support (GROUND list) from 6877.
//    Towers battered 1 in 6 both across AND along the track (6877 shows the legs splayed in
//    side view). Pier: cap 27 x 19 ft, shaft 24 x 16 ft at the top, 1 in 24 batter, 12 ft
//    round-headed opening through it across the track. Arcade: end tower 16 x 20 ft with
//    arches in its end and side faces, walls 2.5 ft thick, four 20 ft bays, 13 ft arches whose
//    crowns are 6 ft below the coping, embankment 1.2 : 1. Girders 7 ft deep, centres 7 ft.
//    Members, pedestals as the Tekoa trestle (sister 1908 viaduct). Handrail on one side only
//    (6877, 6887). Ties 8 x 8 x 10 ft at 14 in.
//
//  Stand-alone file (no includes, no BOSL2), so it is already a kit file.
//  Built in feet: x along the track from the arcade abutment's bridge seat (x = 0) toward
//  the plain abutment (x = 830); y across; z = 0 is the NP rail / coulee floor.
//  SCALE: 29 = G (1:29), 48 = O, 87 = HO.
//  LAYOUT = "crossing" (arcade abutment, tower T5, the two arched piers: 290 ft + arcade)
//           or "full" (all 13 spans, 830 ft).
//  ERA    = "railroad" (1909-1980) or "ruins" (today: arcade abutment and one pier).
//  PART   = "all" (assembled, coloured) or a print piece, laid flat on the bed:
//    "pier"          arched concrete pier, upright; ZPIECES / ZPIECE cut it in heights,
//                    HALF 1 / 2 cuts it across the track (G).
//    "arc_tower"     the arcade's end tower, upright; ZPIECES / ZPIECE, HALF.
//    "arc_wall"      one arcade side wall, inner face down (print 2, mirror one in the
//                    slicer). PIECES along it, ZPIECES up it.
//    "arc_deck"      ballast slab with ties over the arcade. PIECES.
//    "abut_w"        plain abutment at the far end (LAYOUT full).
//    "bent" / "side" tower bents (2 per tower; printed stretched to their slant length) and
//                    side bracing (2 per tower) of tower TOWER (5 = T5 by the arcade ...
//                    1 = T1); STOREY 1..n (0 = whole); bent: HALF 1 / 2 cuts at the centre
//                    line; side: PIECES / PIECE cut it along its length.
//    "girder_span" (60 ft, tower and girder spans), "girder_arc" (80 ft), "girder_np" (90 ft),
//                    upside down; PIECES / PIECE cut them in lengths.
//    "deck_span" / "deck_arc" / "deck_np": ties, guard timbers, handrail; PIECES / PIECE.
//                    Rails are commercial rail (code 100 HO, 148 O, 250 G).
//    "pedestal" (4 per tower), "cap" (2 per tower).
//  PAINT = "" all, or one of steel, concrete, ties, rail, earth (render script).
// =====================================================================
SCALE   = 87;
PART    = "all";
LAYOUT  = "crossing";
ERA     = "railroad";
RAIL_H  = 70;
TOWER   = 5;
STOREY  = 0;
HALF    = 0;
PIECES  = 1;
PIECE   = 1;
ZPIECES = 1;
ZPIECE  = 1;
PAINT   = "";

COL_STEEL = "#2A2826";
COL_CONC  = "#B4AEA2";
COL_TIES  = "#4A3A2C";
COL_RAIL  = "#5A4A40";
COL_EARTH = "#A08C68";
PAINTS = [["steel", COL_STEEL], ["concrete", COL_CONC], ["ties", COL_TIES], ["rail", COL_RAIL], ["earth", COL_EARTH]];
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0]) children(); }

IN = 1 / 12;
K  = 304.8 / SCALE;                       // mm per real foot
function minft(mm) = mm / K;
function th(real_ft, mm) = max(real_ft, minft(mm));
module feet() scale(K) children();
EPS = 0.01;

// ---------- span plan (estimates, see header) ----------
TS = 60;  GS = 60;  AS = 80;  NPS = 90;    // tower span, girder span, arcade span, NP span
// supports from the arcade seat: [x, kind, ground z]; kind 0 arcade, 1 tower (first bent),
// 2 concrete pier, 3 plain abutment
// ground (estimate, MPL 6877): coulee floor at the arcade end, rising to the far abutment
GROUND = [0, 0, 0, 0, 6, 16, 26, 36];      // arcade, T5, P2, P1, T4, T3, T2, T1
X_T5 = AS;  X_P2 = X_T5 + TS + GS;  X_P1 = X_P2 + NPS;
X_T = [0, X_P1 + GS + 3 * (TS + GS), X_P1 + GS + 2 * (TS + GS), X_P1 + GS + (TS + GS), X_P1 + GS, X_T5]; // X_T[i] = tower Ti
X_W = X_T[1] + TS + GS;                     // plain abutment seat (830)
function tower_g(i) = i == 5 ? GROUND[1] : GROUND[8 - i];   // T4 -> GROUND[4] ... T1 -> GROUND[7]

// ---------- girders and deck ----------
GSP = 7;  GD_T = 7.0;  GD_S = 7.0;
FW = 14 * IN;  FLT = th(1.5 * IN, 0.6);  WEB = th(0.5 * IN, 0.8);  STF = th(0.75 * IN, 0.6);
RAIL_HT = 6 * IN;  GAUGE = 56.5 * IN;  RAIL_HEAD = th(2.75 * IN, 0.5);
TIE_H = 8 * IN;  TIE_W = 8 * IN;  TIE_L = 10;  TIE_SP = 14 * IN;
GUARD_W = 8 * IN;  GUARD_H = 6 * IN;  GUARD_Y = 4.0;
GTOP  = RAIL_H - RAIL_HT - TIE_H;          // top of girders
SEAT  = GTOP - GD_S;                       // bridge seat on piers and abutments
CAP_T = 0.5;
CAP_Z = SEAT - CAP_T;                      // tower column tops
CAP_X = 3;

// ---------- steel towers (as Tekoa) ----------
PED_H = 5;  PED_TOP = 4;  PED_BASE = 6;
BAT = 1 / 6;  BATX = 1 / 6;  YT = GSP / 2;   // leg batter across and along the track (MPL 6877)
function ex(z) = (CAP_Z - z) * BATX;          // along-track spread of a leg below the cap
SLANT = sqrt(1 + BATX * BATX);
function ly(z) = YT + (CAP_Z - z) * BAT;
LEG_W = th(18 * IN, 1.4);  LEG_D = th(15 * IN, 1.4);
STR_W = th(12 * IN, 1.0);  STR_T = th(9 * IN, 1.0);
BR_W  = th(5 * IN, 0.9);   BR_T  = th(4 * IN, 0.8);
function nst(g) = max(1, ceil((CAP_Z - g - PED_H) / 22));
function sh(g) = (CAP_Z - g - PED_H) / nst(g);
function lev(g, k) = g + PED_H + k * sh(g);
function cut_lo(g, k) = k <= 1 ? -50 : lev(g, k - 1) + STR_W / 2;
function cut_hi(g, k) = k >= nst(g) ? 1000 : lev(g, k) + STR_W / 2;
function strut_z(g, k) = k == 0 ? g + PED_H + STR_W / 2 : k == nst(g) ? CAP_Z - STR_W / 2 : lev(g, k);

module bar(a, b, s) hull() { translate(a) cube(s, center = true); translate(b) cube(s, center = true); }

module bent_raw(g) {
    f = -LEG_D / 2;
    for (s = [-1, 1]) hull() {
        translate([0, s * ly(g + PED_H), g + PED_H]) cube([LEG_D, LEG_W, 0.02], center = true);
        translate([0, s * ly(CAP_Z), CAP_Z - 0.01]) cube([LEG_D, LEG_W, 0.02], center = true);
    }
    for (k = [0 : nst(g)]) let(z = strut_z(g, k))
        translate([f + STR_T / 2, 0, z]) cube([STR_T, 2 * ly(z), STR_W], center = true);
    for (k = [0 : nst(g) - 1]) let(z0 = strut_z(g, k), z1 = strut_z(g, k + 1)) for (s = [-1, 1])
        bar([f + BR_T / 2, s * ly(z0), z0], [f + BR_T / 2, -s * ly(z1), z1], [BR_T, BR_W, BR_W]);
}
module tcap() translate([-CAP_X / 2, -(YT + 1.5), CAP_Z]) cube([CAP_X, 2 * (YT + 1.5), CAP_T]);
module bent_piece(g) intersection() {
    bent_raw(g);
    translate([-50, HALF == 2 ? 0 : -100, STOREY ? cut_lo(g, STOREY) : -50])
        cube([100, HALF ? 100 : 200, (STOREY ? cut_hi(g, STOREY) : 1000) - (STOREY ? cut_lo(g, STOREY) : -50)]);
}
module side_flat(g) {
    for (k = [0 : nst(g)]) let(z = strut_z(g, k)) translate([-LEG_D / 2 - ex(z), z - STR_W / 2, 0]) cube([TS + LEG_D + 2 * ex(z), STR_W, STR_T]);
    for (k = [0 : nst(g) - 1]) let(z0 = strut_z(g, k), z1 = strut_z(g, k + 1)) {
        bar([-ex(z0), z0, BR_T / 2], [TS + ex(z1), z1, BR_T / 2], [BR_W, BR_W, BR_T]);
        bar([TS + ex(z0), z0, BR_T / 2], [-ex(z1), z1, BR_T / 2], [BR_W, BR_W, BR_T]);
    }
}
module side_piece(g) intersection() {
    side_flat(g);
    if (PIECES > 1) let(e = ex(g) + LEG_D, w = (TS + 2 * e) / PIECES)
        translate([-e + (PIECE - 1) * w - (PIECE == 1 ? 50 : 0), -50, -5]) cube([w + (PIECE == 1 || PIECE == PIECES ? 50 : 0), 300, 20]);
    translate([HALF == 2 ? TS / 2 : -80, STOREY ? cut_lo(g, STOREY) : -50, -1])
        cube([HALF ? TS / 2 + 80 : 300, (STOREY ? cut_hi(g, STOREY) : 1000) - (STOREY ? cut_lo(g, STOREY) : -50), 10]);
}
module side_in_place(g, s)
    multmatrix([[1, 0, 0, 0], [0, -s * BAT, s, s * (YT + CAP_Z * BAT + LEG_W / 2)], [0, 1, 0, 0], [0, 0, 0, 1]])
        side_flat(g);
module pedestal() hull() {
    translate([-PED_BASE / 2, -PED_BASE / 2, 0]) cube([PED_BASE, PED_BASE, 0.01]);
    translate([-PED_TOP / 2, -PED_TOP / 2, PED_H - 0.01]) cube([PED_TOP, PED_TOP, 0.01]);
}
module tower_in_place(g, steel = true) {
    for (x = [0, TS]) let(d = x == 0 ? -1 : 1) translate([x, 0, 0]) {
        if (steel) paint("steel") { multmatrix([[1, 0, -d * BATX, d * CAP_Z * BATX], [0, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]]) bent_raw(g); tcap(); }
        paint("concrete") for (s = [-1, 1]) translate([d * ex(g + PED_H), s * ly(g + PED_H), g]) pedestal();
    }
    if (steel) paint("steel") for (s = [-1, 1]) side_in_place(g, s);
}

// ---------- girder pair, x 0..L, z = 0 at the girder top ----------
module girder_pair(L, D, shoes = 0, rail_side = 0) {
    nst_ = max(2, round(L / 5));  ncf = max(2, round(L / 15));
    for (s = [-1, 1]) translate([0, s * GSP / 2, 0]) {
        translate([0, -WEB / 2, -D]) cube([L, WEB, D]);
        translate([0, -FW / 2, -FLT]) cube([L, FW, FLT]);
        translate([0, -FW / 2, -D]) cube([L, FW, FLT]);
        for (i = [0 : nst_]) translate([i * (L - STF) / nst_, -FW * 0.45, -D]) cube([STF, FW * 0.9, D]);
    }
    for (i = [0 : ncf]) let(x = 0.6 + i * (L - 1.2) / ncf) {
        for (z = [-FLT - BR_W / 2, -D + FLT + BR_W / 2])
            translate([x, 0, z]) cube([BR_T, GSP, BR_W], center = true);
        for (s = [-1, 1]) bar([x, s * GSP / 2, -FLT - BR_W / 2], [x, -s * GSP / 2, -D + FLT + BR_W / 2], [BR_T, BR_W, BR_W]);
    }
    for (i = [0 : ncf - 1]) let(x0 = 0.6 + i * (L - 1.2) / ncf, x1 = 0.6 + (i + 1) * (L - 1.2) / ncf, s = i % 2 ? 1 : -1)
        bar([x0, s * GSP / 2, -FLT - BR_T / 2], [x1, -s * GSP / 2, -FLT - BR_T / 2], [BR_W, BR_W, BR_T]);
    if (shoes > 0) for (x = [0, L - 1.4]) for (s = [-1, 1])
        translate([x, s * GSP / 2 - 0.8, -D - shoes]) cube([1.4, 1.6, shoes]);
}

// ---------- deck, x 0..L, z = 0 at the girder top; walkway + handrail on the +y side ----------
WALK_Y = 5.5;
module deck(L, rails = true) {
    paint("ties") {
        for (i = [0 : floor(L / TIE_SP) - 1]) translate([i * TIE_SP + 0.1, -TIE_L / 2, 0]) cube([TIE_W, TIE_L, TIE_H]);
        for (s = [-1, 1]) translate([0, s * GUARD_Y - GUARD_W / 2, TIE_H]) cube([L, GUARD_W, GUARD_H]);
        // walkway plank on long ties every 8th tie (6887 shows the handrail on outrigger posts)
        for (i = [0 : 8 : floor(L / TIE_SP) - 1]) translate([i * TIE_SP + 0.1, TIE_L / 2 - 0.1, 0]) cube([TIE_W, WALK_Y - TIE_L / 2 + 0.6, TIE_H]);
    }
    paint("steel") {                                    // pipe handrail, 3.5 ft, north side
        np = max(1, round(L / 10));
        for (i = [0 : np]) translate([i * (L - th(2 * IN, 0.7)) / np, WALK_Y, TIE_H]) cube([th(2 * IN, 0.7), th(2 * IN, 0.7), 3.5]);
        for (z = [1.75, 3.5]) translate([0, WALK_Y, TIE_H + z - th(2 * IN, 0.7)]) cube([L, th(2 * IN, 0.7), th(2 * IN, 0.7)]);
    }
    if (rails) paint("rail") for (s = [-1, 1]) translate([0, s * (GAUGE / 2 + RAIL_HEAD / 2) - RAIL_HEAD / 2, TIE_H])
        cube([L, RAIL_HEAD, RAIL_HT]);
}

// ---------- arched concrete pier (centre at x = 0), ground g ----------
P_CAPX = 27;  P_CAPY = 19;  P_CAPT = 2.5;  P_TX = 24;  P_TY = 16;  P_BAT = 1 / 24;
P_PLH = 3;  P_OPW = 12;
module arch_cut(w, zb, zs, depth, axis) {       // opening w wide, bottom zb, springing zs
    r = w / 2;
    if (axis == "y") hull() { translate([-r, -depth / 2, zb]) cube([w, depth, zs - zb]);
                              translate([0, 0, zs]) rotate([90, 0, 0]) cylinder(r = r, h = depth, center = true, $fn = 32); }
    else hull() { translate([-depth / 2, -r, zb]) cube([depth, w, zs - zb]);
                  translate([0, 0, zs]) rotate([0, 90, 0]) cylinder(r = r, h = depth, center = true, $fn = 32); }
}
module conc_pier(g) {
    zt = SEAT;  zs = zt - P_CAPT;  H = zs - (g + P_PLH);
    bx = P_TX + 2 * H * P_BAT;  by = P_TY + 2 * H * P_BAT;
    difference() {
        union() {
            translate([-(bx + 2) / 2, -(by + 2) / 2, g]) cube([bx + 2, by + 2, P_PLH]);           // plinth
            hull() { translate([-bx / 2, -by / 2, g + P_PLH - EPS]) cube([bx, by, EPS]);
                     translate([-P_TX / 2, -P_TY / 2, zs - EPS]) cube([P_TX, P_TY, EPS]); }
            translate([-P_CAPX / 2, -P_CAPY / 2, zs]) cube([P_CAPX, P_CAPY, P_CAPT]);           // cap
            translate([-(P_TX + 0.5) / 2, -(P_TY + 0.5) / 2, zs - 1]) cube([P_TX + 0.5, P_TY + 0.5, 1]); // bed mould
        }
        arch_cut(P_OPW, g + P_PLH - 1, g + P_PLH + 0.72 * H, P_TY * 3, "y");                    // through opening
    }
}

// ---------- arcaded abutment: end tower x -AT_X..0, walls beyond ----------
AT_X = 16;  AT_Y = 20;  A_WT = 2.5;  A_BAYS = 4;  A_BAY = 20;  A_ARW = 13;  EMB = 1.2;  A_CROWN = 6;
A_END = -AT_X - A_BAYS * A_BAY - 2;              // far end of the walls
A_WY  = AT_Y / 2 - A_WT / 2;                     // wall centre line
A_TOP = GTOP;                                    // wall coping top = top of ballast slab
function slope_z(x) = max(GROUND[0], (-AT_X - x) / EMB + GROUND[0]);   // embankment toe at the tower back
module arc_tower() {
    g = GROUND[0];  zs = SEAT - 2;  H = zs - (g + P_PLH);
    difference() {
        union() {
            translate([-AT_X - 1, -AT_Y / 2 - 1, g]) cube([AT_X + 2, AT_Y + 2, P_PLH]);
            translate([-AT_X, -AT_Y / 2, g + P_PLH - EPS]) cube([AT_X, AT_Y, zs - g - P_PLH + EPS]);
            translate([-AT_X - 0.6, -AT_Y / 2 - 0.6, zs]) cube([AT_X + 1.2, AT_Y + 1.2, 2]);       // seat cap
            translate([-AT_X - 0.6, -AT_Y / 2 - 0.6, SEAT]) cube([AT_X - 2.4, AT_Y + 1.2, A_TOP - SEAT]); // backwall
            for (s = [-1, 1]) translate([-AT_X - 0.6, s * (AT_Y / 2 + 0.3) - 0.3, SEAT])          // backwall wings
                cube([AT_X + 1.2, 0.6, A_TOP - SEAT + 1]);
        }
        arch_cut(8, g + P_PLH - 1, g + P_PLH + 0.6 * H, AT_X * 3, "x");     // end-face arch (along the track)
        translate([-AT_X / 2, 0, 0]) arch_cut(9, g + P_PLH - 1, g + P_PLH + 0.6 * H, AT_Y * 3, "y");
    }
}
// wall in its own frame: u = distance from the tower back (0..WL), v = z, w = 0..A_WT (w = 0 outer face)
WL = -AT_X - A_END;
module arc_wall_flat() {
    intersection() {
        difference() {
            union() {
                translate([0, GROUND[0] - 10, 0]) cube([WL, A_TOP + 11 - GROUND[0], A_WT]);         // wall body
                translate([0, A_TOP + 0.2, -0.5]) cube([WL, 0.8, A_WT + 0.5]);                    // coping
                for (i = [0 : A_BAYS]) translate([min(i * A_BAY, WL - 2.4), GROUND[0] - 10, -0.6])  // pilasters, outer face
                    cube([2.4, A_TOP + 10.2 - GROUND[0], 0.6 + EPS]);
            }
            for (i = [0 : A_BAYS - 1]) let(uc = i * A_BAY + 1.2 + A_BAY / 2)
                translate([uc, 0, A_WT / 2]) rotate([-90, 0, 0]) arch_cut(A_ARW, -60, A_TOP - A_CROWN - A_ARW / 2, A_WT * 4, "y");
        }
        // keep only what stands above the embankment slope (2 ft footing below it)
        translate([0, 0, -5]) linear_extrude(A_WT + 10)
            polygon([[0, GROUND[0]], [WL, GROUND[0] + WL / EMB - 2], [WL, A_TOP + 5], [0, A_TOP + 5]]);
    }
}
module arc_wall_in_place(s)   // s = +1 north wall (+y), -1 south
    translate([-AT_X, s * (AT_Y / 2), 0])
        multmatrix([[-1, 0, 0, 0], [0, 0, -s, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) arc_wall_flat();
module arc_deck(L = WL) {      // ballast slab between the walls, ties on top; x 0..L from the tower back
    translate([0, -(AT_Y / 2 - A_WT), -1.5]) cube([L, AT_Y - 2 * A_WT, 1.5]);
    for (i = [0 : floor(L / TIE_SP) - 1]) translate([i * TIE_SP + 0.1, -TIE_L / 2 + 0.75, 0]) cube([TIE_W, TIE_L - 1.5, TIE_H]);
}
module embankment() {           // fill inside and beyond the walls (scenery, paint earth)
    w0 = AT_Y / 2 - A_WT;  L2 = 120;
    hull() {
        translate([-AT_X, -w0, GROUND[0]]) cube([EPS, 2 * w0, EPS]);
        translate([A_END, -w0, A_TOP - 1.6]) cube([EPS, 2 * w0, EPS]);
        translate([A_END, -w0 - 8, GROUND[0]]) cube([EPS, 2 * w0 + 16, EPS]);
    }
    hull() {
        translate([A_END + EPS, -w0, A_TOP - 1.6]) cube([EPS, 2 * w0, EPS]);
        translate([A_END + EPS, -w0 - (A_TOP - GROUND[0]) * 1.5, GROUND[0]]) cube([EPS, 2 * w0 + 2 * (A_TOP - GROUND[0]) * 1.5, EPS]);
        translate([A_END - L2, -w0, A_TOP - 1.6]) cube([EPS, 2 * w0, EPS]);
        translate([A_END - L2, -w0 - (A_TOP - GROUND[0]) * 1.5, GROUND[0]]) cube([EPS, 2 * w0 + 2 * (A_TOP - GROUND[0]) * 1.5, EPS]);
    }
}
module arcade(ruins = false) {
    paint("concrete") { arc_tower(); for (s = [-1, 1]) arc_wall_in_place(s);
        translate([A_END, 0, A_TOP]) arc_deck_flatfix(); }
    if (!ruins) translate([A_END, 0, A_TOP]) { paint("ties") ties_only(WL + AT_X); rails_on(WL + AT_X); }
    paint("earth") embankment();
}
module arc_deck_flatfix() translate([0, -(AT_Y / 2 - A_WT), -1.5]) cube([WL + 0.5, AT_Y - 2 * A_WT, 1.5]);
module ties_only(L) for (i = [0 : floor(L / TIE_SP) - 1]) translate([i * TIE_SP + 0.1, -TIE_L / 2 + 0.75, 0]) cube([TIE_W, TIE_L - 1.5, TIE_H]);
module rails_on(L) paint("rail") for (s = [-1, 1]) translate([0, s * (GAUGE / 2 + RAIL_HEAD / 2) - RAIL_HEAD / 2, TIE_H]) cube([L, RAIL_HEAD, RAIL_HT]);

// ---------- plain abutment at the far end (x = X_W), ground at the embankment ----------
module abut_w() {
    g = RAIL_H - 14;
    difference() {
        union() {
            translate([0, -AT_Y / 2, g]) cube([8, AT_Y, SEAT - g]);
            translate([2.5, -AT_Y / 2, SEAT - EPS]) cube([5.5, AT_Y, A_TOP - SEAT + 1]);
            for (s = [-1, 1]) translate([0, s > 0 ? AT_Y / 2 - 2 : -AT_Y / 2, g]) cube([22, 2, A_TOP + 1 - g]);   // wings
        }
    }
}

// ---------- assembled ----------
module span(x0, L, D, shoes = 0) translate([x0 + 0.05, 0, GTOP]) {
    paint("steel") girder_pair(L - 0.1, D, shoes);
    deck(L - 0.1);
}
module viaduct() feet() {
    ruins = ERA == "ruins";
    arcade(ruins);
    // tower T5 and the crossing piers
    if (!ruins) { span(0, AS, GD_S); }
    translate([X_T5, 0, 0]) tower_in_place(GROUND[1], !ruins);
    if (!ruins) { span(X_T5, TS, GD_T); span(X_T5 + TS, GS, GD_S); span(X_P2, NPS, GD_S); }
    paint("concrete") translate([X_P2, 0, 0]) conc_pier(GROUND[2]);
    if (!ruins) paint("concrete") translate([X_P1, 0, 0]) conc_pier(GROUND[3]);    // blasted 2014
    if (LAYOUT == "full") {
        for (i = [4 : -1 : 1]) let(x = X_T[i], g = tower_g(i)) {
            translate([x, 0, 0]) tower_in_place(g, !ruins);
            if (!ruins) { span(x - GS, GS, GD_S); span(x, TS, GD_T); }
        }
        if (!ruins) span(X_T[1] + TS, GS, GD_S);
        paint("concrete") translate([X_W, 0, 0]) abut_w();
    }
}

// ---------- print pieces ----------
module xcut(L, x0 = 0) {        // PIECES along x over x0..x0+L
    if (PIECES <= 1) children();
    else intersection() {
        children();
        translate([x0 + (PIECE - 1) * L / PIECES - (PIECE == 1 ? 50 : 0), -300, -300])
            cube([L / PIECES + (PIECE == 1 || PIECE == PIECES ? 50 : 0), 600, 600]);
    }
}
module zcut(z0, z1) {           // ZPIECES up z over z0..z1, each piece dropped to z = 0
    if (ZPIECES <= 1) translate([0, 0, -z0]) children();
    else let(h = (z1 - z0) / ZPIECES, a = z0 + (ZPIECE - 1) * h)
        translate([0, 0, -a]) intersection() {
            children();
            translate([-300, -300, ZPIECE == 1 ? a - 50 : a]) cube([600, 600, h + (ZPIECE == 1 || ZPIECE == ZPIECES ? 50 : 0)]);
        }
}
module xhalf(xc) {
    if (HALF == 0) children();
    else intersection() { children(); translate([HALF == 1 ? xc - 500 : xc, -500, -500]) cube([500, 1000, 2000]); }
}
module wall_piece() {           // wall flat in u-v, w up; inner face (w = A_WT) down
    translate([0, 0, A_WT]) mirror([0, 0, 1])
    intersection() {
        arc_wall_flat();
        let(lw = WL / PIECES, hz = (A_TOP + 1.3 - GROUND[0]) / ZPIECES)
            translate([PIECES > 1 ? (PIECE - 1) * lw - (PIECE == 1 ? 10 : 0) : -10,
                       ZPIECES > 1 ? GROUND[0] + (ZPIECE - 1) * hz - (ZPIECE == 1 ? 10 : 0) : -100, -10])
                cube([PIECES > 1 ? lw + (PIECE == 1 || PIECE == PIECES ? 10 : 0) : WL + 20,
                      ZPIECES > 1 ? hz + (ZPIECE == 1 || ZPIECE == ZPIECES ? 10 : 0) : 300, 20]);
    }
}
module print_part() feet() {
    gt = tower_g(TOWER);
    if (PART == "bent")
        scale([1, SLANT, 1]) translate([0, 0, LEG_D / 2]) multmatrix([[0, 1, 0, 0], [0, 0, 1, 0], [1, 0, 0, 0], [0, 0, 0, 1]]) bent_piece(gt);
    else if (PART == "side") side_piece(gt);
    else if (PART == "girder_span") xcut(GS - 0.1) mirror([0, 0, 1]) girder_pair(GS - 0.1, GD_S);    // tower and girder spans
    else if (PART == "girder_arc") xcut(AS - 0.1) mirror([0, 0, 1]) girder_pair(AS - 0.1, GD_S);
    else if (PART == "girder_np") xcut(NPS - 0.1) mirror([0, 0, 1]) girder_pair(NPS - 0.1, GD_S);
    else if (PART == "deck_span") xcut(GS - 0.1) deck(GS - 0.1, false);
    else if (PART == "deck_arc") xcut(AS - 0.1) deck(AS - 0.1, false);
    else if (PART == "deck_np") xcut(NPS - 0.1) deck(NPS - 0.1, false);
    else if (PART == "pedestal") pedestal();
    else if (PART == "cap") translate([CAP_X / 2, YT + 1.5, -CAP_Z]) tcap();
    else if (PART == "pier") zcut(GROUND[2], SEAT) xhalf(0) conc_pier(GROUND[2]);
    else if (PART == "arc_tower") zcut(GROUND[0], A_TOP + 1) xhalf(-AT_X / 2) arc_tower();
    else if (PART == "arc_wall") wall_piece();
    else if (PART == "arc_deck") xcut(WL + 0.5) translate([0, 0, 1.5]) arc_deck(WL + 0.5);
    else if (PART == "abut_w") translate([0, 0, -(RAIL_H - 14)]) abut_w();
}

if (PART == "all") viaduct(); else print_part();
echo(str("Lind viaduct 1:", SCALE, " ", LAYOUT, ": length ",
         ((LAYOUT == "full" ? X_W + 22 : X_P1 + P_CAPX / 2) - A_END) * K, " mm incl. arcade; top of rail ",
         RAIL_H * K, " mm; T5 panels ", nst(GROUND[1]), "; arcade ", WL + AT_X, " ft"));
