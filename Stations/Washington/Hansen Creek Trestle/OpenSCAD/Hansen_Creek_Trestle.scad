// =====================================================================
//  MILWAUKEE ROAD - HANSEN CREEK TRESTLE (BRIDGE FF-88), NEAR BANDERA, KING COUNTY, WASH.
//  Curved steel deck-girder viaduct on steel towers across the Hansen Creek gully on the
//  west slope of Snoqualmie Pass, about four miles west of the Snoqualmie Tunnel.
//  Coast Division, electrified 1927 (Othello - Seattle/Tacoma); catenary hung from steel
//  portal frames standing on the towers. Line closed 1980; today on the Palouse to Cascades
//  State Park Trail (gravel deck, chain-link fence; the rusty catenary portals still stand).
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL of the WHOLE BRIDGE, for review.
//
//  KNOWN:
//    - bridge FF-88, "Hansen Creek Bridge near Bandera" (MPL MRB00035, 1951 colour photo,
//      and MRB00417_03, 1950, Olympian #15 on the trestle; both reference only, in copyright).
//    - steel towers with X-braced bents and side panels; deck plate girders; the bridge is on
//      a curve; catenary portal frames (two poles and a cross beam with knee braces) over the
//      towers (MPL photos 1950-51, Flickr trail photos 2008-2021: the portals survive).
//    - about 480 ft long (Soul of a Community, "Tunnels and Trestles").
//    - Google Earth (imagery 8 Jul 2025, viewed on Shops 9 Dec 2026): deck about 135-145 m
//      (440-480 ft) visible between the tree lines, curving left going east, heading turning
//      about 20 deg over the middle 65 m; deck marks about 30-37 m (100-120 ft) apart.
//  ESTIMATES (no drawing yet - TDQ):
//    - span plan: 4 towers (40 ft tower spans), 3 intermediate spans of 70 ft and 2 end
//      spans of 45 ft = 460 ft between backwalls; 4 towers agrees with the MPL views.
//    - curve: centre-line radius 640 ft (about a 9 deg curve), uniform, curving left (+y).
//      Each girder span is a straight chord, as on the real bridge.
//    - heights: rail 120 ft over the creek bed at the deepest tower (a published "200 ft"
//      figure reads as the gorge, not the rail); rail above the ground at the 4 towers
//      72 / 112 / 120 / 90 ft. Panels 22 ft from the top down, bottom panel takes the rest.
//    - girder depths 5 ft (end), 4 ft 6 in (tower), 7 ft (70 ft spans); girder centres 7 ft;
//      leg batter 1 in 6 across the track, plumb along it; member sizes (the real legs and
//      braces are latticed, printed solid here); concrete pedestals 5 ft; abutments.
//    - portal frames: poles 8 ft 6 in each side of the track centre, cross beam 28 ft over
//      the rail, contact wire 22 ft, messenger 25 ft. Railroad-era handrail on the outer side.
//    - trail deck (State Parks): gravel on decking, chain-link fence 4 ft 6 in high.
//
//  Stand-alone file (no includes, no BOSL2), so it is already a kit file.
//  Built in feet: s = distance along the centre line from the west backwall; for each piece
//  x along its own chord, y across (+y = inside of the curve), z = 0 at the creek bed.
//  SCALE: 29 = G (1:29), 48 = O, 87 = HO.
//  ERA = "railroad" (1927-1980: ties, rail, catenary) or "trail" (gravel deck, fence).
//  PART = "all" (assembled, coloured) or a print piece, laid flat on the bed:
//    "bent"        STOREY = 1..NFMAX: one standard panel of a tower bent counted from the TOP
//                  (the same for every tower); TOWER = 1..4 with STOREY = 0 prints that
//                  tower's bottom panel. HALF = 1 / 2 cuts it at the centre line.
//    "side"        longitudinal bracing panel, STOREY / TOWER as for the bent;
//                  HALF = 1 / 2 cuts it at mid-length.
//    "cap"         cap plate on each bent, wide enough to carry the portal poles.
//    "portal"      one catenary portal frame (1 per tower), flat; PIECES / PIECE cut it.
//    "girder_end" / "girder_tower" / "girder_span"   girder pairs, upside down; PIECES / PIECE.
//    "deck_end" / "deck_tower" / "deck_span"         ties + guards (+ handrail) or trail deck
//                  with fence (ERA); rails are commercial rail (code 100 HO, 148 O, 250 G).
//    "pedestal"    one concrete footing (4 per tower).   "abutment"  one backwall (2).
//  PAINT = "" all, or one of steel, concrete, ties, rail, wire, slab, fence (render script).
// =====================================================================
SCALE  = 87;
PART   = "all";
STOREY = 0;
TOWER  = 0;
HALF   = 0;
PIECES = 1;
PIECE  = 0;
ERA    = "railroad";
PAINT  = "";

COL_STEEL = "#2A2826";   // black, 1950s photos; rust brown today (render script)
COL_CONC  = "#A8A398";
COL_TIES  = "#4A3A2C";
COL_RAIL  = "#5A4A40";
COL_SLAB  = "#9C968A";   // trail gravel
COL_FENCE = "#8A8C8C";
COL_WIRE  = "#6B4A2A";
PAINTS = [["steel", COL_STEEL], ["concrete", COL_CONC], ["ties", COL_TIES], ["rail", COL_RAIL],
          ["slab", COL_SLAB], ["fence", COL_FENCE], ["wire", COL_WIRE]];
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0]) children(); }

IN = 1 / 12;
K  = 304.8 / SCALE;                       // mm per real foot
function minft(mm) = mm / K;
function th(real_ft, mm) = max(real_ft, minft(mm));
module feet() scale(K) children();

// ---------- plan and curve (estimates, see header) ----------
NT   = 4;
END  = 45;                // end spans
TS   = 40;                // tower spans
GS   = 70;                // intermediate spans
R    = 640;               // centre-line radius
TOWER_H = [72, 112, 120, 90];   // rail above the ground at each tower
RAIL_Z  = max(TOWER_H);         // top of rail, z = 0 at the deepest tower foot
END_DROP = 12;            // rail above the ground at the backwalls
LEN  = 2 * END + NT * TS + (NT - 1) * GS;
function s_bent(i) = END + i * (TS + GS);          // first bent of tower i (0-based)
function P(s) = [R * sin(s / R * 180 / PI), R * (1 - cos(s / R * 180 / PI))];
function ang(a, b) = atan2(b[1] - a[1], b[0] - a[0]);
function dist(a, b) = norm(b - a);
function base_z(i) = RAIL_Z - TOWER_H[i];

GSP  = 7;
GD_E = 5.0;  GD_T = 4.5;  GD_S = 7.0;
FW   = 14 * IN;
FLT  = th(1.5 * IN, 0.6);
WEB  = th(0.5 * IN, 0.8);
STF  = th(0.75 * IN, 0.6);

// ---------- deck ----------
RAIL_HT = 6 * IN;  GAUGE = 56.5 * IN;  RAIL_HEAD = th(2.75 * IN, 0.5);
TIE_H = 8 * IN;  TIE_W = 8 * IN;  TIE_L = 10;  TIE_SP = 14 * IN;
GUARD_W = 8 * IN;  GUARD_H = 6 * IN;  GUARD_Y = 4.0;
GTOP  = RAIL_Z - RAIL_HT - TIE_H;
CAP_T = 0.5;
CAP_Z = GTOP - GD_S - CAP_T;
CAP_X = 3;

// ---------- towers ----------
PED_H = 5;  PED_TOP = 4;  PED_BASE = 6;
BAT = 1 / 6;
YT  = GSP / 2;
function ly(z) = YT + (CAP_Z - z) * BAT;
LEG_W = th(18 * IN, 1.4);  LEG_D = th(15 * IN, 1.4);
STR_W = th(12 * IN, 1.0);  STR_T = th(9 * IN, 1.0);
BR_W  = th(5 * IN, 0.9);   BR_T  = th(4 * IN, 0.8);
SH = 22;                                          // standard panel height, from the top
function lev(k) = CAP_Z - k * SH;
function zb(i) = base_z(i) + PED_H;               // leg foot
function nfull(i) = floor((CAP_Z - zb(i) - 0.4 * SH) / SH);
NFMAX = max([for (i = [0 : NT - 1]) nfull(i)]);
// strut centre heights of tower i, top down
function struts(i) = concat([CAP_Z - STR_W / 2], [for (k = [1 : nfull(i)]) lev(k)], [zb(i) + STR_W / 2]);
// cut band for a print piece: STOREY k (top down) or the bottom panel (STOREY 0)
function cut_lo(i, k) = k == 0 ? -50 : lev(k) + STR_W / 2;
function cut_hi(i, k) = k == 0 ? lev(nfull(i)) + STR_W / 2 : k == 1 ? 1000 : lev(k - 1) + STR_W / 2;

module bar(a, b, s) hull() { translate(a) cube(s, center = true); translate(b) cube(s, center = true); }

// tower bent of tower i in the y-z plane, bracing face at x = -LEG_D/2
module bent_raw(i) {
    f = -LEG_D / 2;  zs = struts(i);  z0 = zb(i);
    for (s = [-1, 1]) hull() {
        translate([0, s * ly(z0), z0]) cube([LEG_D, LEG_W, 0.02], center = true);
        translate([0, s * ly(CAP_Z), CAP_Z - 0.01]) cube([LEG_D, LEG_W, 0.02], center = true);
    }
    for (z = zs) translate([f + STR_T / 2, 0, z]) cube([STR_T, 2 * ly(z), STR_W], center = true);
    for (k = [0 : len(zs) - 2]) for (s = [-1, 1])
        bar([f + BR_T / 2, s * ly(zs[k]), zs[k]], [f + BR_T / 2, -s * ly(zs[k + 1]), zs[k + 1]], [BR_T, BR_W, BR_W]);
}
CAP_Y = 9.3;                                      // cap half length, carries the portal poles
module cap() translate([-CAP_X / 2, -CAP_Y, CAP_Z]) cube([CAP_X, 2 * CAP_Y, CAP_T]);

// side bracing panel, flat: u along x, v = height, w = 0..thickness outward
module side_flat(i) {
    zs = struts(i);
    for (z = zs) translate([-LEG_D / 2, z - STR_W / 2, 0]) cube([TS + LEG_D, STR_W, STR_T]);
    for (k = [0 : len(zs) - 2]) {
        bar([0, zs[k], BR_T / 2], [TS, zs[k + 1], BR_T / 2], [BR_W, BR_W, BR_T]);
        bar([TS, zs[k], BR_T / 2], [0, zs[k + 1], BR_T / 2], [BR_W, BR_W, BR_T]);
    }
}
module side_in_place(i, s)
    multmatrix([[1, 0, 0, 0], [0, -s * BAT, s, s * (YT + CAP_Z * BAT + LEG_W / 2)], [0, 1, 0, 0], [0, 0, 0, 1]])
        side_flat(i);

module pedestal() hull() {
    translate([-PED_BASE / 2, -PED_BASE / 2, 0]) cube([PED_BASE, PED_BASE, 0.01]);
    translate([-PED_TOP / 2, -PED_TOP / 2, PED_H - 0.01]) cube([PED_TOP, PED_TOP, 0.01]);
}

// ---------- catenary portal (estimate), local: y across, z up from the cap top ----------
POLE_Y = 8.5;
POLE_W = th(10 * IN, 1.2);
PZ_TOP = RAIL_Z + 28 - (CAP_Z + CAP_T);           // cross beam top above the cap
CW_Z   = RAIL_Z + 22;                             // contact wire
MS_Z   = RAIL_Z + 25;                             // messenger
module portal_raw() {
    for (s = [-1, 1]) translate([-POLE_W / 2, s * POLE_Y - POLE_W / 2, 0]) cube([POLE_W, POLE_W, PZ_TOP]);
    translate([-POLE_W / 2, -POLE_Y - POLE_W / 2, PZ_TOP - POLE_W]) cube([POLE_W, 2 * POLE_Y + POLE_W, POLE_W]);
    for (s = [-1, 1]) bar([0, s * POLE_Y, PZ_TOP - 4.5], [0, s * (POLE_Y - 4), PZ_TOP - POLE_W / 2],
                          [th(5 * IN, 0.8), th(5 * IN, 0.8), th(5 * IN, 0.8)]);
    // hanger with insulator to the messenger, over the track
    translate([-th(3 * IN, 0.8) / 2, -th(3 * IN, 0.8) / 2, MS_Z - (CAP_Z + CAP_T)])
        cube([th(3 * IN, 0.8), th(3 * IN, 0.8), PZ_TOP - (MS_Z - (CAP_Z + CAP_T))]);
    translate([0, 0, MS_Z - (CAP_Z + CAP_T) + 1]) cube([th(8 * IN, 1.0), th(8 * IN, 1.0), 1.4], center = true);
    // feeder crossarm on one pole (the cross seen on the poles in trail photos)
    translate([-POLE_W / 2, -POLE_Y - 2.5, PZ_TOP - 9]) cube([POLE_W, 5, th(5 * IN, 0.8)]);
}

// ---------- girder pair, x 0..L, z = 0 at the girder top ----------
module girder_pair(L, D, shoes0 = 0, shoes1 = 0) {
    nst = max(2, round(L / 5));  ncf = max(2, round(L / 15));
    for (s = [-1, 1]) translate([0, s * GSP / 2, 0]) {
        translate([0, -WEB / 2, -D]) cube([L, WEB, D]);
        translate([0, -FW / 2, -FLT]) cube([L, FW, FLT]);
        translate([0, -FW / 2, -D]) cube([L, FW, FLT]);
        for (i = [0 : nst]) translate([i * (L - STF) / nst, -FW * 0.45, -D]) cube([STF, FW * 0.9, D]);
    }
    for (i = [0 : ncf]) let(x = 0.6 + i * (L - 1.2) / ncf) {
        for (z = [-FLT - BR_W / 2, -D + FLT + BR_W / 2])
            translate([x, 0, z]) cube([BR_T, GSP, BR_W], center = true);
        for (s = [-1, 1]) bar([x, s * GSP / 2, -FLT - BR_W / 2], [x, -s * GSP / 2, -D + FLT + BR_W / 2], [BR_T, BR_W, BR_W]);
    }
    for (i = [0 : ncf - 1]) let(x0 = 0.6 + i * (L - 1.2) / ncf, x1 = 0.6 + (i + 1) * (L - 1.2) / ncf, s = i % 2 ? 1 : -1)
        bar([x0, s * GSP / 2, -FLT - BR_T / 2], [x1, -s * GSP / 2, -FLT - BR_T / 2], [BR_W, BR_W, BR_T]);
    for (e = [[0, shoes0], [L - 1.4, shoes1]]) if (e[1] > 0) for (s = [-1, 1])
        translate([e[0], s * GSP / 2 - 0.8, -D - e[1]]) cube([1.4, 1.6, e[1]]);
}

// ---------- deck, x 0..L, z = 0 at the girder top ----------
module deck(L, rails = true) {
    if (ERA == "trail") {
        paint("ties") for (i = [0 : floor(L / TIE_SP) - 1]) translate([i * TIE_SP + 0.1, -TIE_L / 2 - 1.5, 0]) cube([TIE_W, TIE_L + 3, TIE_H]);
        paint("slab") translate([0, -6.4, TIE_H]) cube([L, 12.8, th(4 * IN, 0.8)]);
        paint("fence") for (s = [-1, 1]) {
            n = max(1, round(L / 10));
            for (i = [0 : n]) translate([i * (L - 0.3) / n, s * 6.2 - 0.15, TIE_H]) cube([th(3 * IN, 0.8), 0.3, 4.7]);
            translate([0, s * 6.2 - 0.12, TIE_H + 4.4]) cube([L, th(2 * IN, 0.7), th(2 * IN, 0.7)]);
            translate([0, s * 6.2 - th(0.5 * IN, 0.5) / 2, TIE_H + 0.3]) cube([L, th(0.5 * IN, 0.5), 4.1]);   // chain-link mesh
        }
    } else {
        paint("ties") {
            for (i = [0 : floor(L / TIE_SP) - 1]) translate([i * TIE_SP + 0.1, -TIE_L / 2, 0]) cube([TIE_W, TIE_L, TIE_H]);
            for (s = [-1, 1]) translate([0, s * GUARD_Y - GUARD_W / 2, TIE_H]) cube([L, GUARD_W, GUARD_H]);
        }
        paint("steel") {                                       // handrail, outer side of the curve
            n = max(1, round(L / 8));
            for (i = [0 : n]) translate([i * (L - 0.25) / n, -TIE_L / 2 + 0.05, TIE_H]) cube([th(2.5 * IN, 0.7), th(2.5 * IN, 0.7), 3.5]);
            translate([0, -TIE_L / 2 + 0.05, TIE_H + 3.3]) cube([L, th(2.5 * IN, 0.7), th(2.5 * IN, 0.7)]);
        }
        if (rails) paint("rail") for (s = [-1, 1]) translate([0, s * (GAUGE / 2 + RAIL_HEAD / 2) - RAIL_HEAD / 2, TIE_H])
            cube([L, RAIL_HEAD, RAIL_HT]);
    }
}

ABUT_L = 6;  ABUT_W = 14;
module abutment() {       // x 0..ABUT_L (into the bank), top at the end-girder seat
    top = GTOP - GD_E;  bot = RAIL_Z - END_DROP - 10;
    translate([0, -ABUT_W / 2, bot]) cube([ABUT_L, ABUT_W, top - bot]);
    translate([ABUT_L - 1.5, -ABUT_W / 2, top]) cube([1.5, ABUT_W, GD_E + TIE_H - 0.1]);   // backwall
}

// ---------- assembled bridge ----------
module span_at(s0, s1) { a = P(s0); b = P(s1); translate([a[0], a[1], 0]) rotate(ang(a, b)) children(); }
function L_of(s0, s1) = dist(P(s0), P(s1));
module tower_in_place(i) {
    for (x = [0, TS]) translate([x, 0, 0]) {
        paint("steel") { bent_raw(i); cap(); }
        paint("concrete") for (s = [-1, 1]) translate([0, s * ly(zb(i)), base_z(i)]) pedestal();
    }
    paint("steel") for (s = [-1, 1]) side_in_place(i, s);
    if (ERA == "railroad" || ERA == "trail") paint("steel") translate([0, 0, CAP_Z + CAP_T]) portal_raw();
}
module spans() {
    for (i = [0 : NT - 1]) {
        sa = s_bent(i);  sb = sa + TS;
        span_at(sa, sb) { tower_in_place(i);
            translate([0.05, 0, GTOP]) { paint("steel") girder_pair(L_of(sa, sb) - 0.1, GD_T, GD_S - GD_T, GD_S - GD_T); deck(L_of(sa, sb) - 0.1); } }
        if (i < NT - 1) span_at(sb, sb + GS) translate([0.05, 0, GTOP]) {
            paint("steel") girder_pair(L_of(sb, sb + GS) - 0.1, GD_S); deck(L_of(sb, sb + GS) - 0.1); }
    }
    for (e = [[0, END], [LEN - END, LEN]]) span_at(e[0], e[1]) translate([0.05, 0, GTOP]) {
        paint("steel") girder_pair(L_of(e[0], e[1]) - 0.1, GD_E, e[0] == 0 ? 0 : GD_S - GD_E, e[0] == 0 ? GD_S - GD_E : 0);
        deck(L_of(e[0], e[1]) - 0.1);
    }
    paint("concrete") {
        span_at(0, 1) mirror([1, 0, 0]) abutment();
        span_at(LEN - 1, LEN) translate([1, 0, 0]) abutment();
    }
}
// catenary wires: chords between the portals and on to the ends
function portal_pt(i) = let(a = P(s_bent(i)))
    [a[0], a[1]];
module wire(a, b, z) hull() { translate([a[0], a[1], z]) cube(0.25, center = true); translate([b[0], b[1], z]) cube(0.25, center = true); }
module wires() if (ERA == "railroad") paint("wire") {
    pts = concat([P(-40)], [for (i = [0 : NT - 1]) portal_pt(i)], [P(LEN + 40)]);
    for (k = [0 : len(pts) - 2]) { wire(pts[k], pts[k + 1], CW_Z); wire(pts[k], pts[k + 1], MS_Z); }
}
module bridge() feet() { spans(); wires(); }

// ---------- print pieces, flat on the bed ----------
module span_cut(L) {
    if (PIECES <= 1) children();
    else intersection() {
        children();
        translate([(PIECE - 1) * L / PIECES - (PIECE == 1 ? 5 : 0), -100, -100])
            cube([L / PIECES + (PIECE == 1 || PIECE == PIECES ? 5 : 0), 200, 200]);
    }
}
ti = TOWER > 0 ? TOWER - 1 : 2;      // the deepest tower holds every standard storey
module band(i) translate([-50, HALF == 1 ? -100 : HALF == 2 ? 0 : -100, cut_lo(i, STOREY)])
    cube([100, HALF ? 100 : 200, cut_hi(i, STOREY) - cut_lo(i, STOREY)]);
module print_part() feet() {
    if (PART == "bent")
        translate([0, 0, LEG_D / 2]) multmatrix([[0, 1, 0, 0], [0, 0, 1, 0], [1, 0, 0, 0], [0, 0, 0, 1]])
            translate([0, 0, -(STOREY == 0 ? zb(ti) : cut_lo(ti, STOREY))]) intersection() { bent_raw(ti); band(ti); }
    else if (PART == "side")
        translate([0, -(STOREY == 0 ? zb(ti) : cut_lo(ti, STOREY)), 0]) intersection() {
            side_flat(ti);
            translate([HALF == 2 ? TS / 2 : -50, cut_lo(ti, STOREY), -1])
                cube([HALF ? TS / 2 + 50 : 200, cut_hi(ti, STOREY) - cut_lo(ti, STOREY), 10]);
        }
    else if (PART == "cap") translate([CAP_X / 2, CAP_Y, -CAP_Z]) cap();
    else if (PART == "portal") span_cut(PZ_TOP + 0.1) translate([0, 0, POLE_W / 2]) rotate([0, 90, 0]) portal_raw();
    else if (PART == "girder_end") span_cut(END - 0.1) mirror([0, 0, 1]) girder_pair(END - 0.1, GD_E, 0, GD_S - GD_E);
    else if (PART == "girder_tower") span_cut(TS - 0.1) mirror([0, 0, 1]) girder_pair(TS - 0.1, GD_T, GD_S - GD_T, GD_S - GD_T);
    else if (PART == "girder_span") span_cut(GS - 0.1) mirror([0, 0, 1]) girder_pair(GS - 0.1, GD_S);
    else if (PART == "deck_end") span_cut(END - 0.1) deck(END - 0.1, false);
    else if (PART == "deck_tower") span_cut(TS - 0.1) deck(TS - 0.1, false);
    else if (PART == "deck_span") span_cut(GS - 0.1) deck(GS - 0.1, false);
    else if (PART == "pedestal") pedestal();
    else if (PART == "abutment") translate([0, 0, -(RAIL_Z - END_DROP - 10)]) abutment();
}

if (PART == "all") bridge(); else print_part();
echo(str("Hansen Creek trestle 1:", SCALE, ": ", LEN, " ft between backwalls = ", LEN * K, " mm along the curve; ",
         "rail ", RAIL_Z * K, " mm over the creek; panels per tower ", [for (i = [0 : NT - 1]) nfull(i)],
         " + bottom; NFMAX ", NFMAX, "; deepest base width ", 2 * (ly(zb(2)) + PED_BASE / 2) * K, " mm"));
