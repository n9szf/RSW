// =====================================================================
//  MILWAUKEE ROAD (C.M.&St.P.) 100,000 VOLT TRANSMISSION LINE - COAST DIVISION, WASH.
//  Three-phase AC line built by the railroad along its right of way (1917-19) to feed
//  Substations 21-28 (Taunton ... Cle Elum No. 24 ... Tacoma).  Four structures in one file:
//     STRUCT = "tangent"  standard single wood pole (most of the line)
//              "longspan" tangent pole for spans of 450 ft or more: double crossarms, side guys
//              "deadend"  two-pole anchorage (H-frame), at least one per mile and at angles
//              "tower"    steel terminal tower at Substation No. 24 (on the 8 NRHP footings)
//              "scene"    a short run of line into the tower, for renders (spans shortened)
//  Rib Side Works, 8 Dec 2026.  FIRST SHAPE MODEL for review.
//
//  KNOWN (Electrical Review 30 Sep 1916 "Pole Lines of the C.M.&St.P."; Marston & Curtis 1915;
//  1920 "Over the Mountains by Electric Power"; Journal of Electricity 1 Apr 1919):
//    - wood poles, best Western red cedar, standard 45 and 50 ft long, 8 in tops, creosoted butts;
//      45-80 ft where grading needs it
//    - standard tangent span 300 ft (Curtis) / 440 ft (1916 article) on level ground; double
//      crossarms and side guys where the span is 450 ft or more; canyon spans 1,200-1,400 ft
//    - crossarms Washington fir 4 3/4 x 5 3/4 in, bolted with 3/4 in bolts, braced with
//      1/4 x 2 in galvanized steel flats and 5/8 in carriage bolts
//    - suspension (disc) insulators, 10 in glazed porcelain discs: SIX per string on line poles,
//      SEVEN on anchorages and heavy strain; angle-iron drop brackets at the arm ends
//    - three 2/0 six-strand hemp-core copper conductors (0.446 in) + one steel ground wire
//    - anchorages are two-pole structures with double crossarms, heavily guyed (4 guys a pole)
//    - Substation No. 24: eight concrete tower footings, four west and four east of the
//      building, 8 ft 4 in N-S x 18 ft 3 in E-W on centres (NRHP 03000305)
//    - MPL photo MilwRoad 8808 (ca. 1920): the line enters the WEST gable of No. 24 through
//      three wall bushings under a sheet-iron hood, each conductor dead-ended on a strain
//      string on the gable wall above the hood
//    - 1978 photo west of Kittitas (B. Kooistra, Flickr): single tall poles with one string at
//      the pole top and two hanging from the ends of one crossarm (a triangle)
//  ESTIMATE (flag - TDQ): pole set 7 ft deep (43 ft above grade); butt 14 in at grade;
//    crossarm 12 ft long, 8 ft below the top; top-phase bracket 3 ft 6 in out on the -y side;
//    disc pitch 5 3/4 in + 6 in of hardware each end; brace positions; ground wire on a
//    pole-top bracket; H-frame poles 16 ft apart, double arm 26 ft long, phases 10 ft apart,
//    X-braces; guy leads 30-35 ft; tower height 36 ft to the arms, 4 in angle legs, panel
//    bracing, arms 16 ft across, phases 6 ft apart; which way round the tower stands (the model
//    takes the long 18 ft 3 in side along the line, as the NRHP E-W figure says); colours.
//
//  Stand-alone file (no includes; kits must not depend on libraries).
//  x along the line, y across it, z up, z = 0 grade.  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART = "all"       the chosen STRUCT assembled in colour (no wires except in "scene")
//         "pole"      one wood pole with its base disc (SECTION 1/2 cuts it in two with a pin hole)
//         "arm"       tangent crossarm, drop brackets and braces, flat (long span needs two)
//         "topbracket" top-phase bracket and ground-wire bracket, flat
//         "hframe"    H-frame double arm (one face) + X-brace, flat - print two
//         "strings"   a sprue of insulator strings (NSTR of them, NDISC discs each)
//         "tower"     steel terminal tower, upright (SECTION 1/2 splits it at mid height for G)
//         "footings"  the four tower footings on a thin base
// =====================================================================
SCALE   = 29;
STRUCT  = "tangent";
PART    = "all";
SECTION = 0;
PAINT   = "";
NSTR    = 3;          // strings on a sprue
NDISC   = 6;          // 6 line, 7 strain

COL_POLE  = "#6B5D4F";   // weathered creosoted cedar (estimate)
COL_ARM   = "#7B6A55";   // fir crossarms (estimate)
COL_IRON  = "#8D9296";   // galvanized brackets, flats, guys, ground wire
COL_PORC  = "#5B3B2C";   // brown-glazed porcelain discs (estimate; some were white)
COL_WIRE  = "#5E4632";   // weathered copper
COL_STEEL = "#55595C";   // painted tower steel (estimate)
COL_FOUND = "#A8A398";   // concrete
PAINTS = [["pole", COL_POLE], ["arm", COL_ARM], ["iron", COL_IRON], ["porcelain", COL_PORC],
          ["wire", COL_WIRE], ["steel", COL_STEEL], ["foundation", COL_FOUND]];
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0]) children(); }

IN = 1 / 12;
function ft(v) = v * 304.8 / SCALE;
function minft(mm) = mm * SCALE / 304.8;        // smallest printable size, mm -> ft
function th(real_ft, mm) = max(real_ft, minft(mm));
$fn = 24;

// ---------- the numbers (feet) ----------
POLE_L   = 50;   SET = 7;   TOP = POLE_L - SET;   // 43 ft above grade
D_TOP    = 8 * IN;   D_BUTT = 14 * IN;
ARM_Z    = TOP - 8;  ARM_L = 12;  ARM_W = 4.75 * IN;  ARM_H = 5.75 * IN;
PH_Y     = 5.5;                                 // lower phases at +-5.5 ft
TB_Y     = -3.5;  TB_Z = TOP - 1.5;             // top-phase bracket
DISC_D   = 10 * IN;  DISC_P = 5.75 * IN;  HW = 0.5;   // hardware each end
function str_len(n) = 2 * HW + n * DISC_P;
HF_Y     = 8;   HF_ARM_Z = TOP - 4;  HF_ARM_L = 26;  HF_PH = 10;   // H-frame
TW_X     = 18.25 / 2;  TW_Y = 8.333 / 2;  TW_H = 36;  TW_ARM = 8;  TW_PH = 6;   // tower
LEG      = th(4 * IN, 0.9);   BR = th(2.5 * IN, 0.6);

// ---------- helpers ----------
function unit(v) = v / norm(v);
module orient(v) rotate([0, acos(v[2] / norm(v)), atan2(v[1], v[0])]) children();   // +z -> v
module rod(a, b, d) { v = b - a; translate(ft(1) * a) orient(v) cylinder(d = ft(d), h = ft(norm(v)), $fn = 10); }
module bar(a, b, w, h) { v = b - a; translate(ft(1) * a) orient(v) translate([-ft(w) / 2, -ft(h) / 2, 0]) cube([ft(w), ft(h), ft(norm(v))]); }
module fcube(p, s) translate(ft(1) * p) cube(ft(1) * s);

// one insulator string from p along direction v (6 or 7 discs); returns nothing, ends at p + v*str_len
module istring(p, v, n = 6) {
    translate(ft(1) * p) orient(v) {
        paint("iron") cylinder(d = ft(th(1.2 * IN, 0.4)), h = ft(str_len(n)));
        paint("porcelain") for (i = [0 : n - 1]) translate([0, 0, ft(HW + (i + 0.5) * DISC_P)]) {
            cylinder(d1 = ft(th(DISC_D, 1.2)), d2 = ft(th(3 * IN, 0.6)), h = ft(th(2.2 * IN, 0.4)), $fn = 20);
            translate([0, 0, -ft(th(0.8 * IN, 0.25))]) cylinder(d = ft(th(DISC_D * 0.92, 1.1)), h = ft(th(0.8 * IN, 0.25)), $fn = 20);
        }
        paint("iron") translate([0, 0, ft(str_len(n) - 0.25)]) cube([ft(th(9 * IN, 0.8)), ft(th(1.5 * IN, 0.4)), ft(th(2 * IN, 0.4))], center = true);
    }
}

// ---------- wood pole ----------
module pole(at = [0, 0]) paint("pole") translate(ft(1) * [at[0], at[1], 0]) {
    cylinder(d1 = ft(D_BUTT), d2 = ft(D_TOP), h = ft(TOP), $fn = 20);
    translate([0, 0, ft(TOP)]) cylinder(d1 = ft(D_TOP), d2 = ft(D_TOP * 0.6), h = ft(0.25), $fn = 20);   // roofed top
}

// ---------- tangent crossarm, in place (y across, x = face of pole) ----------
// face = +1 or -1: which side of the pole the arm is bolted to (long span has both)
ARM_X = D_TOP / 2 * 1.2 + ARM_W / 2;   // arm centre off the pole axis (arm bolted against the pole)
module tangent_arm(face = 1) {
    x = face * ARM_X;
    paint("arm") fcube([x - ARM_W / 2, -ARM_L / 2, ARM_Z - ARM_H / 2], [th(ARM_W, 0.8), ARM_L, th(ARM_H, 0.9)]);
    paint("iron") for (s = [-1, 1]) {
        // braces: arm at +-3 ft down to the pole 2.5 ft lower
        bar([x, s * 3, ARM_Z - ARM_H / 2], [x, s * D_TOP * 0.55, ARM_Z - 3], th(0.25 * IN, 0.4), th(2 * IN, 0.6));
        // drop bracket: two angles down from the arm end
        bar([x, s * PH_Y, ARM_Z - ARM_H / 2], [x, s * PH_Y, ARM_Z - 1.2], th(2 * IN, 0.6), th(2 * IN, 0.6));
    }
    paint("iron") for (z = [ARM_Z, ARM_Z - 3]) translate(ft(1) * [x, 0, z]) cube([ft(th(ARM_W, 0.8)) + 0.3, ft(th(4 * IN, 0.8)), ft(th(4 * IN, 0.8))], center = true);  // bolt plates, proud of both faces
}
module top_bracket() paint("iron") {
    // angle bracket out to -y with a drop at the end, plus a ground-wire bracket on the pole top
    bar([0, -D_TOP / 2, TB_Z], [0, TB_Y, TB_Z], th(2.5 * IN, 0.7), th(2.5 * IN, 0.7));
    bar([0, -D_TOP / 2, TB_Z - 2], [0, TB_Y * 0.85, TB_Z], th(2 * IN, 0.6), th(0.3 * IN, 0.4));
    bar([0, TB_Y, TB_Z], [0, TB_Y, TB_Z - 0.8], th(2 * IN, 0.6), th(0.3 * IN, 0.5));
    bar([0, 0, TOP - 0.4], [0, 0, TOP + 1.0], th(2 * IN, 0.6), th(2 * IN, 0.6));
    translate(ft(1) * [0, 0, TOP + 1.0]) sphere(d = ft(th(3 * IN, 0.7)), $fn = 12);
}
module guy(top, anchor) { paint("iron") rod(top, anchor, th(0.5 * IN, 0.4)); paint("iron") rod(anchor - [0, 0, 0.0], anchor + [0, 0, 0.6], th(1.2 * IN, 0.6)); }

module tangent(longspan = false) {
    pole();
    top_bracket();
    tangent_arm(1);
    if (longspan) tangent_arm(-1);
    istring([0, TB_Y, TB_Z - 0.8], [0, 0, -1], 6);
    for (s = [-1, 1]) istring([longspan ? 0 : ARM_X, s * PH_Y, ARM_Z - 1.2], [0, 0, -1], 6);
    if (longspan) for (s = [-1, 1]) guy([0, s * D_TOP / 2, ARM_Z - 0.5], [0, s * 30, 0]);
}
// where the conductors hang on a tangent pole (end of the string)
function tangent_phases() = [[0, TB_Y, TB_Z - 0.8 - str_len(6)], [0, -PH_Y, ARM_Z - 1.2 - str_len(6)], [0, PH_Y, ARM_Z - 1.2 - str_len(6)]];

// ---------- two-pole anchorage (H-frame) ----------
module hframe_arm(face = 1) {
    x = face * (D_TOP / 2 + ARM_W / 2 + 0.05);
    paint("arm") fcube([x - ARM_W / 2, -HF_ARM_L / 2, HF_ARM_Z - ARM_H / 2], [th(ARM_W, 0.8), HF_ARM_L, th(ARM_H, 0.9)]);
    // X-brace between the poles, below the arm (estimate)
    paint("arm") for (s = [-1, 1]) bar([x, s * HF_Y, HF_ARM_Z - 1.5], [x, -s * HF_Y, HF_ARM_Z - 15], th(3 * IN, 0.8), th(4 * IN, 0.8));
    paint("iron") for (y = [-HF_PH, 0, HF_PH]) translate(ft(1) * [x, y, HF_ARM_Z]) cube([ft(th(0.5, 0.8)), ft(th(3 * IN, 0.6)), ft(th(ARM_H + 3 * IN, 1))], center = true);
}
module deadend() {
    for (s = [-1, 1]) { pole([0, s * HF_Y]); paint("iron") bar([0, s * HF_Y, TOP - 0.4], [0, s * HF_Y, TOP + 1.0], th(2 * IN, 0.6), th(2 * IN, 0.6)); }
    hframe_arm(1); hframe_arm(-1);
    // strain strings both ways, 7 discs, and the jumper loop under the arm
    for (y = [-HF_PH, 0, HF_PH], f = [-1, 1]) istring([f * 0.45, y, HF_ARM_Z], [f, 0, -0.06], 7);
    L = str_len(7) + 0.45;
    paint("wire") for (y = [-HF_PH, 0, HF_PH]) {
        rod([-L, y, HF_ARM_Z - L * 0.06], [-0.6, y, HF_ARM_Z - 3.2], th(0.446 * IN, 0.3));
        rod([-0.6, y, HF_ARM_Z - 3.2], [0.6, y, HF_ARM_Z - 3.2], th(0.446 * IN, 0.3));
        rod([0.6, y, HF_ARM_Z - 3.2], [L, y, HF_ARM_Z - L * 0.06], th(0.446 * IN, 0.3));
    }
    for (s = [-1, 1], f = [-1, 1]) guy([0, s * HF_Y, HF_ARM_Z - 0.5], [f * 35, s * (HF_Y + 3), 0]);
}
function deadend_phases(f) = [for (y = [-HF_PH, 0, HF_PH]) [f * (str_len(7) + 0.45), y, HF_ARM_Z - (str_len(7) + 0.45) * 0.06]];

// ---------- steel terminal tower at Substation No. 24 ----------
module tower_frame() paint("steel") {
    for (i = [-1, 1], j = [-1, 1]) bar([i * TW_X, j * TW_Y, 0], [i * TW_X, j * TW_Y, TW_H + 1.5], LEG, LEG);
    levels = [0.8, 9, 18, 27, TW_H - 0.6];
    for (z = levels) {
        for (j = [-1, 1]) bar([-TW_X, j * TW_Y, z], [TW_X, j * TW_Y, z], BR, BR);
        for (i = [-1, 1]) bar([i * TW_X, -TW_Y, z], [i * TW_X, TW_Y, z], BR, BR);
    }
    for (k = [0 : len(levels) - 2]) {
        z0 = levels[k]; z1 = levels[k + 1];
        // long faces: two X panels each; end faces: one X
        for (j = [-1, 1], h = [0, 1], d = [0, 1])
            bar([-TW_X + h * TW_X, j * TW_Y, d ? z0 : z1], [h * TW_X, j * TW_Y, d ? z1 : z0], BR * 0.8, BR * 0.8);
        for (i = [-1, 1], d = [0, 1]) bar([i * TW_X, -TW_Y, d ? z0 : z1], [i * TW_X, TW_Y, d ? z1 : z0], BR * 0.8, BR * 0.8);
    }
    // the two arms across the line at the ends, with knee braces
    for (i = [-1, 1]) {
        bar([i * TW_X, -TW_ARM, TW_H], [i * TW_X, TW_ARM, TW_H], th(6 * IN, 1.0), th(6 * IN, 1.0));
        for (s = [-1, 1]) bar([i * TW_X, s * TW_ARM * 0.95, TW_H], [i * TW_X, s * TW_Y, TW_H - 5], BR, BR);
        // ground wire peak
        bar([i * TW_X, 0, TW_H], [i * TW_X, 0, TW_H + 4], th(4 * IN, 0.8), th(4 * IN, 0.8));
        for (s = [-1, 1]) bar([i * TW_X, s * TW_Y, TW_H + 1.5], [i * TW_X, 0, TW_H + 4], BR * 0.8, BR * 0.8);
    }
}
module tower_footings() paint("foundation") for (i = [-1, 1], j = [-1, 1]) fcube([i * TW_X - 1.5, j * TW_Y - 1.5, -0.5], [3, 3, 2]);
module tower() {
    tower_frame(); tower_footings();
    for (i = [-1, 1], y = [-TW_PH, 0, TW_PH]) istring([i * (TW_X + 0.3), y, TW_H - 0.2], [i, 0, -0.04], 7);
    L = str_len(7) + 0.3;
    paint("wire") for (y = [-TW_PH, 0, TW_PH]) {
        rod([-TW_X - L, y, TW_H - 0.2 - L * 0.04], [-TW_X + 1, y, TW_H - 4], th(0.446 * IN, 0.3));
        rod([-TW_X + 1, y, TW_H - 4], [TW_X - 1, y, TW_H - 4], th(0.446 * IN, 0.3));
        rod([TW_X - 1, y, TW_H - 4], [TW_X + L, y, TW_H - 0.2 - L * 0.04], th(0.446 * IN, 0.3));
    }
}
function tower_phases(i) = [for (y = [-TW_PH, 0, TW_PH]) [i * (TW_X + str_len(7) + 0.3), y, TW_H - 0.2 - (str_len(7) + 0.3) * 0.04]];

// ---------- wires with sag ----------
module span(a, b, sag, d = 0.446 * IN) paint("wire") {
    n = 10;
    pts = [for (k = [0 : n]) let(t = k / n) a + (b - a) * t - [0, 0, 4 * sag * t * (1 - t)]];
    for (k = [0 : n - 1]) rod(pts[k], pts[k + 1], th(d, 0.3));
}

// ---------- the scene: tangent - tangent - H-frame anchorage - tower (shortened spans) ----------
SPAN = 150;   // shortened for the picture (real 300-440 ft)
module scene() {
    X_DE = -SPAN * 0.6 - TW_X; X_T1 = X_DE - SPAN; X_T2 = X_T1 - SPAN;
    tower();
    translate(ft(1) * [X_DE, 0, 0]) deadend();
    translate(ft(1) * [X_T1, 0, 0]) tangent();
    translate(ft(1) * [X_T2, 0, 0]) tangent();
    TP = tangent_phases(); DW = deadend_phases(-1); DE = deadend_phases(1); TW = tower_phases(-1);
    // tangent phases mapped to H-frame phases: top (-y side) -> -10, low -y -> 0, low +y -> +10
    order = [0, 1, 2];
    for (k = order) {
        span(TP[k] + [X_T2, 0, 0], TP[k] + [X_T1, 0, 0], 3);
        span(TP[k] + [X_T1, 0, 0], DW[k] + [X_DE, 0, 0], 3);
        span(DE[k] + [X_DE, 0, 0], TW[k], 2);
    }
    // the slack span from the tower east arm towards the substation gable (shown cut short)
    for (p = tower_phases(1)) span(p, p + [40, p[1] * 0.5, -5], 0.8);
    // ground wire
    gw = [[X_T2, 0, TOP + 1], [X_T1, 0, TOP + 1], [X_DE, HF_Y, TOP + 1], [-TW_X, 0, TW_H + 4]];
    for (k = [0 : 2]) span(gw[k], gw[k + 1], 2, 0.375 * IN);
}

module assembled() {
    if (STRUCT == "tangent") tangent();
    else if (STRUCT == "longspan") tangent(true);
    else if (STRUCT == "deadend") deadend();
    else if (STRUCT == "tower") tower();
    else if (STRUCT == "scene") scene();
}

// ---------- print parts ----------
module cut_section(zc, pin = true) {
    // SECTION 1 = below zc (with a pin hole on top), 2 = above zc moved down to the bed (with a pin hole)
    if (SECTION == 1) difference() { intersection() { children(); translate([-500, -500, -1]) cube([1000, 1000, ft(zc) + 1]); }
                                     if (pin) translate([0, 0, ft(zc) - 4]) cylinder(d = 1.8, h = 5, $fn = 12); }
    else if (SECTION == 2) translate([0, 0, -ft(zc)]) difference() { intersection() { children(); translate([-500, -500, ft(zc)]) cube([1000, 1000, 2000]); }
                                     if (pin) translate([0, 0, ft(zc) - 1]) cylinder(d = 1.8, h = 5, $fn = 12); }
    else children();
}
module print_pole() cut_section(TOP / 2) {
    pole();
    paint("pole") cylinder(d = ft(D_BUTT) + 8, h = 1.2, $fn = 32);   // base disc (cut off when planting)
}
module flat_arm() {
    // the arm rotated so its face lies on the bed: arm plane (y,z) -> bed (y,x)
    translate([0, 0, ft(th(ARM_W, 0.8)) / 2 + 0.15]) rotate([0, 90, 0]) translate(ft(1) * [-ARM_X, 0, -ARM_Z]) tangent_arm(1);
}
module flat_topbracket() translate([0, 0, ft(th(3 * IN, 0.7)) / 2]) rotate([0, 90, 0]) translate(ft(1) * [0, 0, -TOP]) top_bracket();
module flat_hframe() translate([0, 0, ft(th(0.5, 0.8)) / 2]) rotate([0, 90, 0]) translate(ft(1) * [-(D_TOP / 2 + ARM_W / 2 + 0.05), 0, -HF_ARM_Z]) hframe_arm(1);
module sprue() {
    L = str_len(NDISC); g = th(DISC_D, 1.2) + 0.6;
    for (k = [0 : NSTR - 1]) translate([ft(k * g), 0, ft(th(DISC_D, 1.2)) / 2]) istring([0, 0, 0], [0, 1, 0], NDISC);
    paint("iron") translate([0, -ft(0.6), 0]) cube([ft((NSTR - 1) * g) + 0.8, ft(0.6), 0.8]);
}

if (PART == "all") assembled();
else if (PART == "pole") print_pole();
else if (PART == "arm") flat_arm();
else if (PART == "topbracket") flat_topbracket();
else if (PART == "hframe") flat_hframe();
else if (PART == "strings") sprue();
else if (PART == "tower") cut_section(TW_H / 2, false) tower_frame();
else if (PART == "footings") translate([0, 0, ft(0.5)]) { tower_footings(); paint("foundation") translate(ft(1) * [-TW_X - 2.5, -TW_Y - 2.5, -0.5]) cube(ft(1) * [2 * TW_X + 5, 2 * TW_Y + 5, 0.15]); }
