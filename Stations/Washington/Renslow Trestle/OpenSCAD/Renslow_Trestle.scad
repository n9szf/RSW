// =====================================================================
//  MILWAUKEE ROAD - RENSLOW TRESTLE (JOHNSON CREEK VIADUCT), KITTITAS COUNTY, WASH.
//  Steel deck-girder viaduct on steel towers, Coast Division (Rocky Mountain to Coast
//  electrification, Othello - Cle Elum, energized 1919-20). Today on the Palouse to Cascades
//  State Park Trail, crossing Interstate 90 east of Kittitas near Ryegrass summit.
//  Rib Side Works, 8 Dec 2026. FIRST SHAPE MODEL of a REPRESENTATIVE SECTION, for review.
//
//  KNOWN (published):
//    - timber trestle in place by 1909, replaced 1910 by the present steel viaduct
//      (Cascade Rail Foundation, Palouse to Cascades Trail virtual tour, day 6).
//    - 678 ft long, 12 spans, about 110 ft above the valley floor (same source);
//      680 ft long and 82 ft over I-90 (MyNorthwest 2021, GPTKB summary).
//    - black steel; Washington State Parks added concrete decking and a safety rail,
//      opened to trail users about March 2021 (MyNorthwest 2021).
//  ESTIMATE (no drawing yet - TDQ): the span plan. 12 spans in 678 ft fits five 30 ft
//    tower spans and seven ~75 ft intermediate girder spans (5 x 30 + 7 x 75 = 675),
//    the usual Milwaukee Road / American Bridge viaduct pattern of the period. Also
//    estimated: girder depths (4 ft tower span, 7 ft 6 in intermediate), girder centres
//    7 ft, tower leg batter 1:6 across the track and plumb along it, panel heights about
//    20 ft, member sizes, the concrete pedestals, ties 8 x 8 x 10 ft at 14 in, 6 x 8 guard
//    timbers, and the whole catenary bracket (pole on the tower cap, field side). Check
//    against photos and the ICC valuation / Milwaukee Road bridge records.
//
//  Stand-alone file (no includes, no BOSL2), so it is already a kit file.
//  Built in feet: x along the track (bent 1 of tower 1 at x = 0), y across (y < 0 = field
//  side with the catenary poles), z = 0 is grade at the tower foot.
//  SCALE: 29 = G (1:29), 48 = O, 87 = HO.
//  N_TOWERS towers 105 ft apart (30 ft tower span + 75 ft span); 2 shows the repeat unit.
//  RAIL_H = top of rail above grade (82 = over I-90; lower it for a shorter layout scene).
//  ERA = "railroad" (track, catenary) or "trail" (State Parks concrete deck and rail, 2021).
//  PART = "all" (assembled, coloured) or a print piece, laid flat on the bed:
//    "bent"         one tower bent (2 per tower), bracing face down. STOREY = 1..NST prints
//                   one panel (1 = bottom), 0 = whole bent. HALF = 1 / 2 cuts it at the
//                   centre line (G bottom panels).
//    "side"         one longitudinal bracing panel (2 per tower), glues to the legs' outside
//                   faces between the bents. STOREY as for the bent; HALF = 1 / 2 cuts it
//                   at mid-length (G).
//    "girder_tower" the 30 ft girder pair with cross-frames, printed upside down (G: PIECES 2).
//    "girder_span"  the 75 ft girder pair, upside down. PIECES / PIECE cut it in lengths
//                   (joins fall at cross-frames): G 4, O 2, HO 1 (corner to corner on the bed).
//    "deck_tower" / "deck_span"  ties and guard timbers (railroad) or the slab (trail);
//                   rails are commercial rail (code 100 HO, 148 O, 250 G).
//    "pedestal"     one concrete footing (4 per tower).
//    "cap"          the plate on top of each bent (2 per tower) that both girder spans sit on.
//    "pole"         one catenary pole with bracket arm (1 per tower), lies on its side
//                   (G: PIECES 2, or build it from brass).
//  PAINT = "" all, or one of steel, concrete, ties, rail, wire, slab, railing (render script).
// =====================================================================
SCALE    = 29;
PART     = "all";
STOREY   = 0;
HALF     = 0;
PIECES   = 1;
PIECE    = 0;
N_TOWERS = 2;
RAIL_H   = 82;
ERA      = "railroad";
CATENARY = true;
PAINT    = "";

COL_STEEL = "#262626";   // black (photos)
COL_CONC  = "#A8A398";
COL_TIES  = "#4A3A2C";
COL_RAIL  = "#5A4A40";
COL_WIRE  = "#B87333";
COL_SLAB  = "#B9B5AB";
COL_RAILG = "#3A3A3A";
PAINTS = [["steel", COL_STEEL], ["concrete", COL_CONC], ["ties", COL_TIES], ["rail", COL_RAIL],
          ["wire", COL_WIRE], ["slab", COL_SLAB], ["railing", COL_RAILG]];
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0]) children(); }

IN = 1 / 12;
K  = 304.8 / SCALE;                       // mm per real foot
function minft(mm) = mm / K;              // smallest printable size, in real feet
function th(real_ft, mm) = max(real_ft, minft(mm));
module feet() scale(K) children();

// ---------- plan (estimates, see header) ----------
TS  = 30;                 // tower span
GS  = 75;                 // intermediate span
MOD = TS + GS;            // tower spacing
GSP = 7;                  // girder centres
GD_T = 4.0;               // tower-span girder depth
GD_S = 7.5;               // intermediate girder depth
FW   = 14 * IN;           // flange width
FLT  = th(1.5 * IN, 0.6); // flange (with angles)
WEB  = th(0.5 * IN, 0.8);
STF  = th(0.75 * IN, 0.6);// stiffener thickness

// ---------- deck ----------
RAIL_HT = 6 * IN;  GAUGE = 56.5 * IN;  RAIL_HEAD = th(2.75 * IN, 0.5);
TIE_H = 8 * IN;  TIE_W = 8 * IN;  TIE_L = 10;  TIE_SP = 14 * IN;
GUARD_W = 8 * IN;  GUARD_H = 6 * IN;  GUARD_Y = 4.0;
GTOP = RAIL_H - RAIL_HT - TIE_H;          // top of girders
CAP_T = 0.5;
CAP_Z = GTOP - GD_S - CAP_T;              // column tops
CAP_X = 3;                                // cap girder length along the track

// ---------- tower ----------
PED_H = 3;  PED_TOP = 3.5;  PED_BASE = 5;
BAT = 1 / 6;
YT  = GSP / 2;                            // leg centre at the top
function ly(z) = YT + (CAP_Z - z) * BAT;  // leg centre, either side
LEG_W = th(18 * IN, 1.4);  LEG_D = th(15 * IN, 1.4);
STR_W = th(12 * IN, 1.0);  STR_T = th(9 * IN, 1.0);
BR_W  = th(5 * IN, 0.9);   BR_T  = th(4 * IN, 0.8);
NST = max(1, ceil((CAP_Z - PED_H) / 22));
SH  = (CAP_Z - PED_H) / NST;
function lev(k) = PED_H + k * SH;
function cut_lo(k) = k <= 1 ? -50 : lev(k - 1) + STR_W / 2;
function cut_hi(k) = k >= NST ? 1000 : lev(k) + STR_W / 2;
// strut centre heights: bottom, panel points, top (just under the cap)
function strut_z(k) = k == 0 ? PED_H + STR_W / 2 : k == NST ? CAP_Z - STR_W / 2 : lev(k);

module bar(a, b, s) hull() { translate(a) cube(s, center = true); translate(b) cube(s, center = true); }

// ---------- tower bent, in the y-z plane, bracing face at x = -LEG_D/2 ----------
module bent_raw() {
    f = -LEG_D / 2;
    for (s = [-1, 1]) hull() {
        translate([0, s * ly(PED_H), PED_H]) cube([LEG_D, LEG_W, 0.02], center = true);
        translate([0, s * ly(CAP_Z), CAP_Z - 0.01]) cube([LEG_D, LEG_W, 0.02], center = true);
    }
    for (k = [0 : NST]) let(z = strut_z(k))
        translate([f + STR_T / 2, 0, z]) cube([STR_T, 2 * ly(z), STR_W], center = true);
    for (k = [0 : NST - 1]) let(z0 = strut_z(k), z1 = strut_z(k + 1)) for (s = [-1, 1])
        bar([f + BR_T / 2, s * ly(z0), z0], [f + BR_T / 2, -s * ly(z1), z1], [BR_T, BR_W, BR_W]);
}
module cap() translate([-CAP_X / 2, -(YT + 1.5), CAP_Z]) cube([CAP_X, 2 * (YT + 1.5), CAP_T]);   // cap plate
module bent_piece() {
    intersection() {
        bent_raw();
        translate([-50, HALF == 1 ? -100 : HALF == 2 ? 0 : -100,
                   STOREY ? cut_lo(STOREY) : -50])
            cube([100, HALF ? 100 : 200, (STOREY ? cut_hi(STOREY) : 1000) - (STOREY ? cut_lo(STOREY) : -50)]);
    }
}

// ---------- side bracing panel, local: u along x, v = height, w = 0..thickness outward ----------
module side_flat() {
    for (k = [0 : NST]) let(z = strut_z(k)) translate([-LEG_D / 2, z - STR_W / 2, 0]) cube([TS + LEG_D, STR_W, STR_T]);
    for (k = [0 : NST - 1]) let(z0 = strut_z(k), z1 = strut_z(k + 1)) {
        bar([0, z0, BR_T / 2], [TS, z1, BR_T / 2], [BR_W, BR_W, BR_T]);
        bar([TS, z0, BR_T / 2], [0, z1, BR_T / 2], [BR_W, BR_W, BR_T]);
    }
}
module side_piece() intersection() {
    side_flat();
    translate([HALF == 2 ? TS / 2 : -50, STOREY ? cut_lo(STOREY) : -50, -1])
        cube([HALF ? TS / 2 + 50 : 200, (STOREY ? cut_hi(STOREY) : 1000) - (STOREY ? cut_lo(STOREY) : -50), 10]);
}
module side_in_place(s)      // shear the flat panel onto the battered leg faces
    multmatrix([[1, 0, 0, 0], [0, -s * BAT, s, s * (YT + CAP_Z * BAT + LEG_W / 2)], [0, 1, 0, 0], [0, 0, 0, 1]])
        side_flat();

module pedestal() hull() {
    translate([-PED_BASE / 2, -PED_BASE / 2, 0]) cube([PED_BASE, PED_BASE, 0.01]);
    translate([-PED_TOP / 2, -PED_TOP / 2, PED_H - 0.01]) cube([PED_TOP, PED_TOP, 0.01]);
}

// ---------- girder pair, x 0..L, bottom of top flange at GTOP (z = 0 at the girder top here) ----------
module girder_pair(L, D, shoes = 0) {
    nst = max(2, round(L / 5));  ncf = max(2, round(L / 15));
    for (s = [-1, 1]) translate([0, s * GSP / 2, 0]) {
        translate([0, -WEB / 2, -D]) cube([L, WEB, D]);
        translate([0, -FW / 2, -FLT]) cube([L, FW, FLT]);
        translate([0, -FW / 2, -D]) cube([L, FW, FLT]);
        for (i = [0 : nst]) translate([i * (L - STF) / nst, -FW * 0.45, -D]) cube([STF, FW * 0.9, D]);
    }
    for (i = [0 : ncf]) let(x = 0.6 + i * (L - 1.2) / ncf) {        // cross-frames
        for (z = [-FLT - BR_W / 2, -D + FLT + BR_W / 2])
            translate([x, 0, z]) cube([BR_T, GSP, BR_W], center = true);
        for (s = [-1, 1]) bar([x, s * GSP / 2, -FLT - BR_W / 2], [x, -s * GSP / 2, -D + FLT + BR_W / 2], [BR_T, BR_W, BR_W]);
    }
    for (i = [0 : ncf - 1]) let(x0 = 0.6 + i * (L - 1.2) / ncf, x1 = 0.6 + (i + 1) * (L - 1.2) / ncf, s = i % 2 ? 1 : -1)
        bar([x0, s * GSP / 2, -FLT - BR_T / 2], [x1, -s * GSP / 2, -FLT - BR_T / 2], [BR_W, BR_W, BR_T]);
    if (shoes > 0) for (x = [0, L - 1.4]) for (s = [-1, 1])       // bolsters down to the cap
        translate([x, s * GSP / 2 - 0.8, -D - shoes]) cube([1.4, 1.6, shoes]);
}

// ---------- deck, x 0..L, z = 0 at the girder top ----------
module deck(L, rails = true) {
    if (ERA == "trail") {
        paint("ties") for (i = [0 : floor(L / TIE_SP) - 1]) translate([i * TIE_SP + 0.1, -TIE_L / 2, 0]) cube([TIE_W, TIE_L, TIE_H]);
        paint("slab") translate([0, -6, TIE_H]) cube([L, 12, th(5 * IN, 1.0)]);
        paint("railing") for (s = [-1, 1]) {
            for (i = [0 : max(1, round(L / 8))]) translate([i * (L - 0.3) / max(1, round(L / 8)), s * 5.8 - 0.15, TIE_H]) cube([th(3 * IN, 0.8), 0.3, 4.5]);
            for (z = [1.5, 3, 4.4]) translate([0, s * 5.8 - 0.1, TIE_H + z]) cube([L, th(2 * IN, 0.7), th(2 * IN, 0.7)]);
        }
    } else {
        paint("ties") {
            for (i = [0 : floor(L / TIE_SP) - 1]) translate([i * TIE_SP + 0.1, -TIE_L / 2, 0]) cube([TIE_W, TIE_L, TIE_H]);
            for (s = [-1, 1]) translate([0, s * GUARD_Y - GUARD_W / 2, TIE_H]) cube([L, GUARD_W, GUARD_H]);
        }
        if (rails) paint("rail") for (s = [-1, 1]) translate([0, s * (GAUGE / 2 + RAIL_HEAD / 2) - RAIL_HEAD / 2, TIE_H])
            cube([L, RAIL_HEAD, RAIL_HT]);
    }
}

// ---------- catenary pole (estimate): lattice post on the cap, field side ----------
POLE_Y = -(YT + 2.5);
MESS_Z = RAIL_H + 23;  CONT_Z = RAIL_H + 19;
module pole_raw() {          // z = 0 at the cap top
    h = MESS_Z + 2 - (CAP_Z + CAP_T);
    pw = th(10 * IN, 1.4);
    for (a = [-1, 1], b = [-1, 1]) translate([a * pw / 2 - 0.08, b * pw / 2 - 0.08, 0]) cube([0.16 + minft(0.3), 0.16 + minft(0.3), h]);
    for (z = [0 : 3 : h - 3]) for (a = [-1, 1])
        bar([a * pw / 2, -pw / 2, z], [a * pw / 2, pw / 2, z + 3], [minft(0.4) + 0.06, minft(0.4) + 0.06, minft(0.4) + 0.06]);
    bar([0, 0, h - 2.5], [0, -POLE_Y + 1, h - 2.5], [0.4, 0.4, th(4 * IN, 0.8)]);            // arm over the track
    bar([0, 0, h - 9], [0, -POLE_Y * 0.65, h - 2.5], [0.3, 0.3, th(3 * IN, 0.8)]);           // brace
    translate([-0.6, -0.6, 0]) cube([1.2, 1.2, 0.4]);
}
module outrigger() {          // bracket from the cap out to the pole foot
    translate([-0.6, POLE_Y - 0.6, CAP_Z]) cube([1.2, -POLE_Y - YT + 0.6, CAP_T]);
    bar([0, POLE_Y, CAP_Z], [0, -ly(CAP_Z - 6), CAP_Z - 6], [0.6, 0.5, 0.5]);
}

// ---------- assembled section ----------
module tower_in_place() {
    for (x = [0, TS]) translate([x, 0, 0]) {
        paint("steel") { bent_raw(); cap(); }
        paint("concrete") for (s = [-1, 1]) translate([0, s * ly(PED_H), 0]) pedestal();
    }
    paint("steel") for (s = [-1, 1]) side_in_place(s);
}
module section() feet() {
    for (i = [0 : N_TOWERS - 1]) translate([i * MOD, 0, 0]) {
        tower_in_place();
        translate([0.05, 0, GTOP]) {
            paint("steel") girder_pair(TS - 0.1, GD_T, GD_S - GD_T);
            deck(TS - 0.1);
        }
        if (i < N_TOWERS - 1) translate([TS + 0.05, 0, GTOP]) {
            paint("steel") girder_pair(GS - 0.1, GD_S);
            deck(GS - 0.1);
        }
        if (CATENARY && ERA == "railroad") paint("steel") {
            translate([0, POLE_Y, CAP_Z + CAP_T]) pole_raw();
            outrigger();
        }
    }
    if (CATENARY && ERA == "railroad") paint("wire") {
        L = (N_TOWERS - 1) * MOD + TS;
        for (z = [MESS_Z, CONT_Z]) translate([-5, -0.03, z]) cube([L + 10, 0.06 + minft(0.4), 0.06 + minft(0.4)]);
        for (x = [5 : 15 : L]) translate([x, -0.03, CONT_Z]) cube([0.05 + minft(0.3), 0.06 + minft(0.3), MESS_Z - CONT_Z]);
    }
}

// ---------- print pieces, flat on the bed ----------
module span_cut(L) {
    if (PIECES <= 1) children();
    else intersection() {
        children();
        translate([(PIECE - 1) * L / PIECES - (PIECE == 1 ? 5 : 0), -100, -100])
            cube([L / PIECES + (PIECE == 1 || PIECE == PIECES ? 5 : 0), 200, 200]);
    }
}
module print_part() feet() {
    if (PART == "bent")       // y -> x, z -> y, bracing face down
        translate([0, 0, LEG_D / 2]) multmatrix([[0, 1, 0, 0], [0, 0, 1, 0], [1, 0, 0, 0], [0, 0, 0, 1]]) bent_piece();
    else if (PART == "side") side_piece();
    else if (PART == "girder_tower") span_cut(TS - 0.1) mirror([0, 0, 1]) girder_pair(TS - 0.1, GD_T, GD_S - GD_T);
    else if (PART == "girder_span") span_cut(GS - 0.1) mirror([0, 0, 1]) girder_pair(GS - 0.1, GD_S);
    else if (PART == "deck_tower") span_cut(TS - 0.1) deck(TS - 0.1, false);
    else if (PART == "deck_span") span_cut(GS - 0.1) deck(GS - 0.1, false);
    else if (PART == "pedestal") pedestal();
    else if (PART == "cap") translate([CAP_X / 2, YT + 1.5, -CAP_Z]) cap();
    else if (PART == "pole") span_cut(MESS_Z + 2 - CAP_Z - CAP_T) translate([0, 0, 0.6]) rotate([0, 90, 0]) pole_raw();
}

if (PART == "all") section(); else print_part();
echo(str("Renslow trestle section, 1:", SCALE, ": ", NST, " panels of ", SH, " ft; section ",
         ((N_TOWERS - 1) * MOD + TS) * K, " mm long, ", RAIL_H * K, " mm to top of rail, base ",
         2 * (ly(PED_H) + PED_BASE / 2) * K, " mm wide"));
