// =====================================================================
//  MILWAUKEE ROAD - COAST DIVISION CATENARY POLES AND FEEDER (TYPICAL SET, 1919-1972)
//  Othello - Tacoma, Wash., electrified 1919-20 at 3000 V DC. Rib Side Works, 8 Dec 2026.
//  FIRST SHAPE MODEL for review. A typical set, not one surveyed location.
//
//  KNOWN (sources in ../README.md):
//    - wood poles, single-pole "mast arm" bracket construction on single track; double poles
//      with a cross-span wire over two or more tracks and on sharp curves (ERJ 21 Nov 1914).
//      Poles were Western red cedar; from 1937 rotted butts were reinforced with creosoted pine
//      stubs (Sol survey c.1973).
//    - compound "double trolley": two 4/0 grooved copper contact wires side by side under one
//      high-strength steel messenger; one contact wire on passing tracks (Marston & Curtis 1915).
//    - hangers every 15 ft on each contact wire, staggered between the two wires, so one hanger
//      every 7 1/2 ft along the messenger (Marston & Curtis). Loop hangers (railvids.ca).
//    - contact wire about 24 ft above the rail (ERJ 1914; NRHP MPD "Milwaukee Road in Wash.").
//    - messenger and contact wire about 3 ft apart at the supports (railvids.ca modeller notes).
//    - feeder carried on a FOUR-PIN CROSSARM on the trolley pole: one 500,000 cmil bare copper
//      cable up to two 700,000 cmil cables by load; Doris-Kittitas had two 700 MCM cables.
//      Feed taps from the feeder to the contact system every 1,000 ft.
//    - 4/0 stranded copper "supplementary negative" near the top of the pole, tapped to the
//      rail every 4,000 ft.
//    - anchor (dead-end) structures at least every mile, chord (not inclined) catenary on curves.
//    - tangent pole spacing about 130-150 ft (railvids.ca gives 130 ft as the Milwaukee/GN
//      standard; the 300 ft "standard span" in 1915 is the 100 kV transmission line).
//    - finish: dark rusty brown hardware; near Seattle the copper went oxide green.
//  SEEN in Blair Kooistra's photo "looking up the ramp at East Kittitas", 12 Jan 1979 (Flickr):
//    - the bracket arm is a long straight horizontal member near the pole top, held by a tie rod
//      from the top of the pole to near the arm end; the pole runs a few feet above the arm.
//    - the messenger hangs from the arm end on a string of disc insulators (about 3-4 discs).
//    - a crossarm with pin insulators for the feeder sits a few feet BELOW the bracket arm.
//    - dark reinforcing stubs show beside many pole butts (the 1937 stubs).
//  ESTIMATED (no Coast Division drawing yet - TDQ; MPL / 1919 album may hold one):
//    - pole 42 ft cedar set 6 ft (span poles 45 ft), 13 in at grade, 8 1/2 in at the top;
//      pole 11 ft from track centre; bracket arm a 3 in steel pipe 12 1/2 ft long at 30 ft,
//      tie rod from 34 ft; four 7 in suspension discs; crossarm 3 1/2 x 4 1/2 in x 8 ft
//      at 27 ft with pins at 1 ft 3 in and 3 ft 6 in each side; pole-top pin for the
//      negative; contact wires 5 in apart; stagger 9 in each way; the feeder crossarm on span poles;
//      span wire at 32 ft; track centres 13 ft; guy at 45 degrees on anchor poles; stub 10 ft above grade.
//    - colours: weathered cedar gray, rust-brown steel, brown porcelain insulators.
//
//  Stand-alone (no include, no BOSL2). Built in real feet and scaled to mm.
//  x along the track, y across (track 1 centre y = 0, field side -y), z = 0 top of rail,
//  grade at z = -1.   SCALE: 29 = G, 48 = O, 87 = HO.
//  PART =
//    "all"      the review scene: anchor pole, three bracket poles (one with a feed tap),
//               two double-pole spans over a second track, with all wires
//    "wires"    the wires only (for renders; on a model use real wire, see the instructions)
//    print pieces (laid out flat, ready to slice):
//    "pole"     bracket/feeder pole, lying down on a flat back, butt socket peg included
//    "spanpole" the taller 45 ft pole for cross-span structures
//    "bracket"  mast arm, tie rod, collars and hanging insulator, flat
//    "crossarm" four-pin crossarm with insulators up, plus the pole-top pin insulator
//    "base"     ground plate with a socket for the pole butt
//    "stub"     1937 creosoted pine reinforcing stub with its two bands
//    "anchor"   guy anchor block with the guy eye
//    "gauge"    setting gauge: pole offset and contact-wire height from the rail
//  HALF = 1 or 2 prints one half of "pole", "spanpole" or "gauge"; the pole halves join on a
//  2 mm brass pin (holes 8 mm deep each side), the gauge halves on a lap.
//  STUB = true adds the 1937 stubs to the scene poles (era after 1937).
// =====================================================================
SCALE = 29;
PART  = "all";
PAINT = "";
STUB  = false;
HALF  = 0;             // 1 or 2: cut "pole", "spanpole" or "gauge" in two (G on a 250 mm bed)
FEEDERS = 1;            // 1 = one 500 MCM cable, 2 = two 700 MCM (Doris - Kittitas)

COL_POLE  = "#7D7266";  // weathered cedar
COL_ARM   = "#6E5F50";  // crossarm, weathered fir
COL_STEEL = "#5A3A2A";  // brackets, tie rods, guys - dark rusty brown
COL_INS   = "#6B4A2E";  // brown porcelain insulators
COL_COPPER= "#8A5A3A";  // contact wire, feeder, negative (oxidised copper)
COL_MESS  = "#4A3B33";  // galvanised messenger gone rusty
COL_STUB  = "#3A2E24";  // creosote
COL_FOUND = "#A8A398";  // base, anchor, gauge
PAINTS = [["pole", COL_POLE], ["crossarm", COL_ARM], ["steel", COL_STEEL], ["insulator", COL_INS],
          ["copper", COL_COPPER], ["messenger", COL_MESS], ["stub", COL_STUB], ["foundation", COL_FOUND]];
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0]) children(); }

K  = 304.8 / SCALE;     // mm per real foot
IN = 1 / 12;
function minft(mm) = mm / K;
function th(real_ft, mm) = max(real_ft, minft(mm));
$fn = 16;

// ---------- dimensions (real ft) ----------
RAIL_TOP  = 0;  GRADE = -1;
CW_H      = 24;                     // contact wire height
SYS_H     = 3;                      // messenger above contact wire at a support
MS_H      = CW_H + SYS_H;           // 27
POLE_OFF  = 11;                     // pole centre from track centre (estimate)
POLE_LEN  = 42;  SET = 6;           // bracket pole (estimate)
SPAN_LEN  = 45;                     // span pole (estimate)
D_GR = 13 * IN;  D_TOP = 8.5 * IN;  // estimate
function ptop(len) = GRADE - SET + len;          // pole top z
ARM_Z     = 30;  ARM_REACH = 12.5;  ARM_D = 3 * IN;
TIE_Z     = 34;    ROD_D = 1 * IN;
XARM_Z    = 27;  XARM_L = 8; XARM_W = 3.5 * IN; XARM_H = 4.5 * IN;
PINS      = [-3.5, -1.25, 1.25, 3.5];             // along y from the pole centre (- = field side)
INS_D = 6.5 * IN; INS_H = 6 * IN;                 // pin insulator
SUSP_D = 7 * IN;  SUSP_L = 2.2;                   // suspension insulator under the arm
CW_GAP = 5 * IN;  STAGGER = 0.75;
SPAN      = 150;  HANGER = 7.5;
TRACK2    = 13;                                   // second track centre
SPAN_Z    = 32;                                   // cross-span wire at the poles
// wire diameters (real) with a printable/visible minimum of 0.15 mm
W_CW = th(0.46 * IN, 0.15); W_MS = th(0.5625 * IN, 0.15); W_FD = th(0.9 * IN, 0.15);
W_NG = th(0.53 * IN, 0.15); W_HG = th(0.25 * IN, 0.12); W_GUY = th(0.5 * IN, 0.15);

// ---------- helpers ----------
module seg(a, b, d, fn = 8) hull() { translate(a) sphere(d = d, $fn = fn); translate(b) sphere(d = d, $fn = fn); }
module rod(a, b, d, fn = 12) {           // cylinder from a to b
    v = b - a; L = norm(v);
    translate(a) rotate([0, acos(v[2] / L), atan2(v[1], v[0])]) cylinder(d = d, h = L, $fn = fn);
}
module chain(pts, d) for (i = [0 : len(pts) - 2]) seg(pts[i], pts[i + 1], d);
function sagz(x0, x1, x, z, s) = let(t = (x - x0) / (x1 - x0)) z - 4 * s * t * (1 - t);

// ---------- pole (axis +z, foot at z = 0 = butt) ----------
module pole_body(len) {
    paint("pole") cylinder(d1 = D_GR + (D_GR - D_TOP) * SET / (len - SET), d2 = th(D_TOP, 1.6), h = len, $fn = 20);
    // roof (bevelled top) is enough at model size
}
module pin_ins() paint("insulator") {   // pin insulator with the wire groove
    cylinder(d1 = INS_D * 0.55, d2 = INS_D, h = INS_H * 0.45, $fn = 16);
    translate([0, 0, INS_H * 0.45]) cylinder(d = INS_D * 0.7, h = INS_H * 0.35, $fn = 16);
    translate([0, 0, INS_H * 0.8]) cylinder(d1 = INS_D * 0.7, d2 = INS_D * 0.5, h = INS_H * 0.2, $fn = 16);
}
module crossarm(n_pins = PINS, braces = true) {        // centred on the pole axis, along y, top at z = 0
    paint("crossarm") translate([-th(XARM_W, 1.0) / 2, -XARM_L / 2, -th(XARM_H, 1.2)]) cube([th(XARM_W, 1.0), XARM_L, th(XARM_H, 1.2)]);
    if (braces) paint("steel") for (s = [-1, 1]) rod([th(XARM_W, 1.0) / 2 + 0.05, s * 2.2, -0.2], [th(XARM_W, 1.0) / 2 + 0.05, 0, -2.2], th(1.5 * IN, 0.6), 6);
    for (p = n_pins) translate([0, p, 0]) { paint("steel") cylinder(d = th(1 * IN, 0.5), h = 0.25); translate([0, 0, 0.2]) pin_ins(); }
}
module bracket_arm(side = 1, reach = POLE_OFF) {   // reach = pole to messenger (stagger)          // from the pole face toward +y (track) when side = 1, z = 0 at the arm
    r = D_TOP / 2 + 1 * IN;
    paint("steel") {
        rod([0, side * r, 0], [0, side * ARM_REACH, 0], th(ARM_D, 0.8));
        rod([0, side * r, TIE_Z - ARM_Z], [0, side * (ARM_REACH - 1.5), 0], th(ROD_D, 0.6));
        for (zz = [0, TIE_Z - ARM_Z]) translate([0, 0, zz - 0.25]) difference() {       // pole bands
            cylinder(d = D_TOP + 4 * IN, h = th(4 * IN, 0.8), $fn = 20);
            translate([0, 0, -1]) cylinder(d = D_TOP + 1 * IN, h = 3, $fn = 20);
        }
        translate([0, side * reach, -0.15]) cylinder(d = th(1.5 * IN, 0.5), h = 0.3);
    }
    // suspension insulator: hangs from the arm over the track centre, messenger clamp at MS_H
    translate([0, side * reach, 0]) paint("insulator") translate([0, 0, -SUSP_L - (ARM_Z - MS_H - SUSP_L)])
        for (i = [0 : 3]) translate([0, 0, 0.2 + i * 0.5]) cylinder(d1 = th(SUSP_D * 0.4, 0.5), d2 = th(SUSP_D, 1.0), h = th(0.3, 0.6), $fn = 14);
    translate([0, side * reach, MS_H - ARM_Z]) paint("steel") rod([0, 0, 0], [0, 0, ARM_Z - MS_H - 0.1], th(1 * IN, 0.4));
}
// A pole standing at (x, y) with its bracket toward the track (side), crossarm, top pin.
module trolley_pole(x, y, len = POLE_LEN, arm = true, side = 1, xarm = true, stub = STUB, reach = POLE_OFF) translate([x, y, 0]) {
    translate([0, 0, GRADE - SET]) pole_body(len);
    if (arm) translate([0, 0, ARM_Z]) bracket_arm(side, reach);
    if (xarm) translate([0, 0, XARM_Z]) crossarm();
    translate([0, 0, ptop(len)]) { paint("steel") cylinder(d = th(1 * IN, 0.5), h = 0.3); translate([0, 0, 0.25]) pin_ins(); }
    if (stub) translate([0, -side * (D_GR / 2 + 0.4), 0]) stub_body();
}
module stub_body() {                    // 1937 creosoted pine stub beside the butt (estimate 10 ft up)
    paint("stub") translate([0, 0, GRADE - 4]) cylinder(d = 10 * IN, h = 14, $fn = 16);
    paint("steel") for (zz = [2.5, 7.5]) translate([0, 0.4, zz]) scale([1, 1.6, 1]) difference() {
        cylinder(d = 1.9, h = th(2 * IN, 0.6), $fn = 24);
        translate([0, 0, -1]) cylinder(d = 1.7, h = 3, $fn = 24);
    }
}
module anchor_block() paint("foundation") {
    translate([-0.75, -0.75, GRADE]) cube([1.5, 1.5, 0.4]);
    paint("steel") translate([0, 0, GRADE + 0.4]) rotate([90, 0, 0]) rotate_extrude($fn = 12) translate([0.25, 0]) circle(d = th(1 * IN, 0.5), $fn = 8);
}

// ---------- wires ----------
// Catenary for one track between x0 and x1, poles every SPAN, zig-zag stagger at supports.
module catenary(x0, x1, yc = 0, wires = 2, feeds = []) {
    n = round((x1 - x0) / SPAN);
    for (i = [0 : n - 1]) {
        xa = x0 + i * SPAN; xb = xa + SPAN;
        ya = yc + (i % 2 == 0 ? STAGGER : -STAGGER); yb = yc + (i % 2 == 0 ? -STAGGER : STAGGER);
        sag = SYS_H - 0.7;                                   // 8 in shortest hanger at mid span
        mpts = [for (k = [0 : 10]) let(x = xa + k * SPAN / 10) [x, ya + (yb - ya) * k / 10, sagz(xa, xb, x, MS_H, sag)]];
        paint("messenger") chain(mpts, W_MS);
        for (w = [0 : wires - 1]) let(dy = wires == 2 ? (w == 0 ? -CW_GAP / 2 : CW_GAP / 2) : 0) {
            paint("copper") seg([xa, ya + dy, CW_H], [xb, yb + dy, CW_H], W_CW);
            // hangers every 15 ft on each wire, the two wires staggered 7.5 ft
            for (h = [HANGER / 2 + w * HANGER : 2 * HANGER : SPAN - 1]) let(x = xa + h, t = h / SPAN, y = ya + (yb - ya) * t + dy)
                paint("messenger") rod([x, y, CW_H], [x, y - dy, sagz(xa, xb, x, MS_H, sag)], W_HG, 6);
        }
    }
}
// feeder (and negative) along the field side of the poles, sagging, from pin to pin
module along(xs, y, z, d, sag, col) for (i = [0 : len(xs) - 2]) {
    xa = xs[i]; xb = xs[i + 1];
    paint(col) chain([for (k = [0 : 8]) let(x = xa + k * (xb - xa) / 8) [x, y, sagz(xa, xb, x, z, sag)]], d);
}

// messenger offset from the track centre at the i-th support from x0 (zig-zag)
function stag(x, x0 = -150) = (round((x - x0) / SPAN) % 2 == 0) ? STAGGER : -STAGGER;
// ---------- the review scene ----------
XS   = [-150, 0, 150, 300, 450, 600];               // structures along the line
SPANX = [450, 600];                                 // double-pole cross spans
PY   = -POLE_OFF;                                   // field-side pole line
PY2  = TRACK2 + POLE_OFF;                           // far poles of the spans
XTOP = XARM_Z + 0.2 + INS_H;                        // wire seat on a crossarm insulator
module scene_structures() {
    // anchor (dead-end) pole at -150 with a back guy
    trolley_pole(-150, PY, reach = POLE_OFF + stag(-150));
    paint("steel") rod([-150, PY, ARM_Z + 0.3], [-150 - 30, PY, GRADE + 0.4], W_GUY, 6);
    translate([-180, PY, 0]) anchor_block();
    for (x = [0, 150, 300]) trolley_pole(x, PY, reach = POLE_OFF + stag(x));
    // cross spans: two tall poles, span wire, messenger drops
    for (x = SPANX) {
        trolley_pole(x, PY, SPAN_LEN, arm = false);
        trolley_pole(x, PY2, SPAN_LEN, arm = false, side = -1);
        paint("steel") chain([for (k = [0 : 10]) let(y = PY + 0.6 + k * (PY2 - PY - 1.2) / 10)
            [x, y, sagz(PY + 0.6, PY2 - 0.6, y, SPAN_Z + 1.5, 1.2)]], W_GUY);
        for (yc = [0, TRACK2]) translate([x, yc + (yc == 0 ? stag(x) : stag(x, 450)), 0]) {
            zt = sagz(PY + 0.6, PY2 - 0.6, yc, SPAN_Z + 1.5, 1.2);
            paint("insulator") for (i = [0 : 2]) translate([0, 0, MS_H + 0.5 + i * 0.45]) cylinder(d1 = SUSP_D * 0.4, d2 = SUSP_D, h = 0.3, $fn = 14);
            paint("steel") rod([0, 0, MS_H], [0, 0, zt], W_GUY, 6);
        }
        // back guys on the span poles, across the track
        paint("steel") { rod([x, PY, SPAN_Z], [x, PY - 22, GRADE + 0.4], W_GUY, 6); rod([x, PY2, SPAN_Z], [x, PY2 + 22, GRADE + 0.4], W_GUY, 6); }
        translate([x, PY - 22, 0]) anchor_block(); translate([x, PY2 + 22, 0]) anchor_block();
    }
}
module scene_wires() {
    catenary(-150, 600, 0, 2);
    catenary(450, 600, TRACK2, 1);                  // passing track: one contact wire
    // feeder on the outer field-side pin, a second cable on the next pin when FEEDERS = 2
    for (f = [0 : FEEDERS - 1]) along(XS, PY + PINS[f], XARM_Z + 0.2 + INS_H * 0.8, W_FD, 1.6, "copper");
    // supplementary negative on the pole-top pins
    along(XS, PY, ptop(POLE_LEN) + 0.25 + INS_H * 0.8, W_NG, 1.6, "copper");
    // feed tap at 150: feeder down to the messenger over the track
    paint("copper") chain([[150, PY + PINS[0], XARM_Z + 0.2 + INS_H * 0.8], [150, PY + 2, XARM_Z + 1.0],
                           [150, stag(150), MS_H + 0.05]], W_FD * 0.7);
    // rail tap off the negative at the anchor pole (every 4,000 ft on the prototype)
    paint("copper") chain([[-150, PY - 0.3, ptop(POLE_LEN) + 0.4], [-150, PY - 0.5, GRADE + 0.6], [-150, -2.4, RAIL_TOP - 0.2]], W_NG);
}

// ---------- print pieces (flat on the bed) ----------
// cut everything below the bed plane: gives each lying-down piece a flat back
module bed() intersection() { children(); translate([-500, -500, 0]) cube([1000, 1000, 500]); }

function pole_tilt(len) = atan((D_GR - th(D_TOP, 1.6)) / 2 / (len - SET));
module print_pole(len) {                                // lies along +x, butt peg at x < 0
    // tilted by the taper so the underside lies flat on the bed the whole length
    bed() translate([0, 0, D_GR / 2 * 0.84]) rotate([0, 90 + pole_tilt(len), 0]) {
        cylinder(d1 = D_GR, d2 = th(D_TOP, 1.6), h = len - SET, $fn = 24);           // grade to top
        translate([0, 0, -1]) cylinder(d = D_GR * 0.7, h = 1.01, $fn = 16);         // 1 ft socket peg
    }
}
module print_bracket() {                                // the arm frame lying flat, pole end at x = 0
    r = D_TOP / 2 + 1 * IN; a = th(ARM_D, 0.8); t = th(ROD_D, 0.6);
    bed() translate([0, 0, a / 2]) {
        rod([0, r, 0], [0, ARM_REACH, 0], a);                                       // arm (along y)
        rod([TIE_Z - ARM_Z, r, 0], [0, ARM_REACH - 1.5, 0], t);                     // tie rod (x = height)
        translate([-0.2, r - 0.25, -a / 2]) cube([TIE_Z - ARM_Z + 0.4, th(2 * IN, 0.8), a]);   // pole saddle strap
        // hanging insulator: three discs and the clamp, drawn downward (-x) from the arm
        translate([0, POLE_OFF, 0]) {
            rod([0, 0, 0], [-(ARM_Z - MS_H), 0, 0], th(1 * IN, 0.5));
            for (i = [0 : 3]) translate([-0.4 - i * 0.5, 0, 0]) rotate([0, -90, 0])
                cylinder(d1 = th(SUSP_D * 0.4, 0.5), d2 = th(SUSP_D, 1.0), h = th(0.3, 0.6), $fn = 14);
        }
    }
}
module print_crossarm() {
    h = th(XARM_H, 1.2);
    translate([0, 0, h]) crossarm(braces = false);
    // the two crossarm braces, flat beside it (glue from the arm underside to the pole, 2 ft down)
    b = th(1.5 * IN, 0.6);
    for (s = [-1, 1]) translate([-1.2, s * 1.6, b / 2]) rod([0, 0, 0], [-2.0, s * 2.2, 0], b, 8);   // 3 ft long
    translate([1.5, 0, 0]) { cylinder(d = th(1 * IN, 0.5), h = 0.3); translate([0, 0, 0.25]) pin_ins(); }   // pole-top pin
}
module print_base() difference() {
    translate([-1.25, -1.25, 0]) cube([2.5, 2.5, 1]);
    translate([0, 0, 0.2]) cylinder(d = D_GR * 0.7 + minft(0.3), h = 1, $fn = 24);   // socket, 0.3 mm play
}
module print_stub() bed() translate([0, 0, 0.42 * 10 * IN]) rotate([0, 90, 0]) {
    cylinder(d = 10 * IN, h = 11, $fn = 16);
    for (zz = [3.5, 8.5]) translate([0, 0, zz]) cylinder(d = 10 * IN + th(1 * IN, 0.3) * 2, h = th(2 * IN, 0.6), $fn = 16);
}
module print_anchor() { translate([-0.75, -0.75, 0]) cube([1.5, 1.5, 0.4]);
    translate([0, 0, 0.4]) rotate([90, 0, 0]) rotate_extrude($fn = 12) translate([0.25, 0]) circle(d = th(1 * IN, 0.5), $fn = 8); }
module print_gauge() {                                  // flat; x across the track, y up
    w = 1; t = minft(1.6);
    translate([-1, -w, 0]) cube([POLE_OFF + 1 - D_GR / 2, w, t]);                    // foot: track centre to pole face
    translate([POLE_OFF - D_GR / 2 - w, 0, 0]) cube([w, ARM_Z + 0.5, t]);              // upright against the pole
    translate([-1, 0, 0]) cube([w, CW_H, t]);                                        // upright at the track centre
    for (z = [CW_H, MS_H, ARM_Z, XARM_Z]) translate([POLE_OFF - D_GR / 2 - 2 * w, z - 0.15, 0]) cube([w, 0.3, t * 1.6]);  // ticks
    translate([-1, CW_H - 0.15, 0]) cube([2.5, 0.3, t * 1.6]);                       // contact-wire height arm
    for (g = [-1, 1]) translate([g * 2.35 - 0.1, -w - 0.5, 0]) cube([0.2, 0.5, t]);  // rail-head lugs
}

module scaled() scale([K, K, K]) children();
// HALF cut of a pole lying along x: keep x < c (HALF 1) or x > c (HALF 2), pin hole on the axis
module pole_half(len) {
    c = (len - SET) / 2; zc = D_GR / 2 * 0.84 * K;
    if (HALF == 0) scaled() print_pole(len);
    else difference() {
        intersection() { scaled() print_pole(len);
            translate([HALF == 1 ? -1000 : c * K, -50, -1]) cube([1000 + (HALF == 1 ? c * K : 0), 100, 100]); }
        translate([c * K - 8, 0, zc - c * K * tan(pole_tilt(len))]) rotate([0, 90, 0]) cylinder(d = 2.2, h = 16, $fn = 16);
    }
}
module gauge_half() {
    c = 14;
    if (HALF == 0) scaled() print_gauge();
    else intersection() { scaled() print_gauge();
        translate([-1000, HALF == 1 ? -1000 : c * K, -1]) cube([2000, 1000 + (HALF == 1 ? c * K : 0), 100]); }
}

if (PART == "all")             scaled() { scene_structures(); scene_wires(); }
else if (PART == "structures") scaled() scene_structures();
else if (PART == "wires")      scaled() scene_wires();
else if (PART == "pole")       paint("pole") pole_half(POLE_LEN);
else if (PART == "spanpole")   paint("pole") pole_half(SPAN_LEN);
else if (PART == "bracket")    color(COL_STEEL) scaled() print_bracket();
else if (PART == "crossarm")   scaled() print_crossarm();
else if (PART == "base")       color(COL_FOUND) scaled() print_base();
else if (PART == "stub")       color(COL_STUB) scaled() print_stub();
else if (PART == "anchor")     color(COL_FOUND) scaled() print_anchor();
else if (PART == "gauge")      color(COL_FOUND) gauge_half();
