// =====================================================================
//  HO SCALE KIT (1:87) - stand-alone, made from OpenSCAD/Boylston_Tunnel45_Portal.scad
// =====================================================================
//  MILWAUKEE ROAD - BOYLSTON (JOHNSON CREEK) TUNNEL No. 45, PORTAL, BOYLSTON, WASH.
//  C.M.&P.S. (Chicago, Milwaukee & Puget Sound) 1908-09, Coast Division, electrified 1919-1972.
//  Tunnel 1,973 ft (milwelectric.org caption, Leachman 1979), single track, slight curve at the
//  west end, at the summit of the 2.2 % Boylston Hill grade. Line abandoned 1980; now the Palouse to
//  Cascades State Park Trail, tunnel CLOSED (rock falls; bypass trail round it) inside the Yakima
//  Training Center. Portals STILL STAND, each at the head of a deep rock cut.
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL for review. Stand-alone file (no libraries).
//  NOTE: Candidate_Structures_3.md called it "tunnel No. 46"; the number cast in the portal is 45
//  (No. 46 is the first Thorp tunnel).
//
//  KNOWN (photos: Flickr Jordan P 340 "Tunnel 45" 14728254054 (close-up of the face);
//    Flickr Nicholas D Thomas 20613136581 (portal at the end of a columnar-basalt cut);
//    PNR Archive / Cascade Rail Foundation, Ainsworth coll., c1971 (westbound out of the cut);
//    milwelectric.org Rob Leachman 12 Sep 1979 and Flickr Blair Kooistra 34320705832 (train 200 at the
//    west approach); Google Earth 13 Sep 2023 (both cuts):
//    - plain poured-concrete headwall with board-form lines, NO pilasters and no wing walls; it fills the
//      end of a near-vertical rock cut;
//    - a round-topped opening with a narrow raised arch ring;
//    - a projecting drip course across the face a few feet above the crown, and above it a plain
//      cap band with "C. M. & P. S." cut into it in bevelled block letters;
//    - the tunnel number "45" cut into the headwall to the right of the arch (as you face it), at
//      about crown height. This 1909 portal predates the 1915 standard WA-1878 (Snoqualmie), which
//      moved the number to a pilaster.
//  ESTIMATE (scaled from the photos - CHECK): opening 16 ft wide, springline 14 ft, crown 22 ft above
//    subgrade; headwall 32 ft wide, 29.25 ft high, 2.5 ft thick; drip course at 25 ft; cap band 3.75 ft;
//    letters 15 in, number 18 in high; arch ring 1.25 ft wide, 0.2 ft proud; cut 34 ft wide at the
//    portal; concrete colour. Both portals are taken as alike (only one face has a close photo).
//  Catenary is not part of this kit (see the Coast Division catenary kit).
//
//  Axes: x across the track, y along the tunnel (portal face at y = 0, bore toward -y, +y = out into
//    the cut), z up from subgrade. Feet.  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all"   portal as displayed (face + liner, optional rock cut)
//        "face"  headwall with arch ring, drip course, cap band and lettering
//                (SECTION "" or LL/LR/UL/UR to split the G face in four)
//        "liner" one bore-liner segment (LINER_SEG ft long), prints standing on its cut end
//        "rock"  rock cut scenery shell (for renders / a guide for carving foam)
//  PRINT = true lays a part flat for the slicer.  PAINT = "" draws every colour (RSW paint convention).
// =====================================================================
SCALE   = 87;
PART    = "all";
SECTION = "";
PRINT   = false;
PAINT   = "";
SITE    = false;           // rock cut and ground in "all"
LETTERS = true;
FORM    = true;            // board-form lift lines on the face (set false for a quick coloured preview)
LINER_LEN = 30;
LINER_SEG = SCALE < 40 ? 10 : (SCALE < 70 ? 15 : 30);
SPLIT_Z = 14;
NUMBER  = "45";
NAME    = "C. M. & P. S.";

$fn = 96;
COL_CONC = "#B3AC9E"; COL_DARK = "#4B4740"; COL_ROCK = "#5F5A52"; COL_GROUND = "#7A6A52";
PAINTS = [["concrete", COL_CONC], ["lettering", COL_DARK], ["rock", COL_ROCK], ["ground", COL_GROUND]];
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0]) children(); }
function ft(v) = v * 304.8 / SCALE;
module fbox(x, y, z, l, w, h) { translate([ft(x), ft(y), ft(z)]) cube([ft(l), ft(w), ft(h)]); }

// ---- dimensions (feet, ESTIMATE - see header) ----
OW = 16;  R = OW / 2;
SPRING = 14;  CROWN = SPRING + R;     // 22 ft
HW = 16;                              // half width of the headwall (32 ft overall)
T  = 2.5;                             // headwall thickness
RING_W = 1.25;  RING_P = 0.2;         // raised arch ring
DRIP_Z = 25;    DRIP_H = 0.5;  DRIP_P = 0.35;
CAP_H = 3.75;  TOP = DRIP_Z + DRIP_H + CAP_H;     // 29.25 ft
LT = 1.0;                             // liner wall
DEP = max(ft(0.12), 0.45);            // letter depth, mm (at least 0.45 mm so it prints in HO)
NAME_H = 15 / 12;  NUM_H = 18 / 12;
NUM_X = -10.5;  NUM_Z = CROWN - 1.3;   // right of the arch as you face it (face looks toward +y)

module opening2d(grow = 0) {
    translate([-(R + grow), -1]) square([2 * (R + grow), SPRING + 1]);
    translate([0, SPRING]) circle(r = R + grow);
}
module opening3d(y0, y1, grow = 0)
    translate([0, ft(y1), 0]) rotate([90, 0, 0]) linear_extrude(ft(y1 - y0)) scale(ft(1)) opening2d(grow);

module cut_text(s, size, x, z, yf)
    translate([ft(x), ft(yf) - DEP, ft(z)]) rotate([90, 0, 180])
        linear_extrude(DEP + 0.3) text(s, size = ft(size), font = "Liberation Sans:style=Bold",
                                       halign = "center", valign = "center", spacing = 1.15);
module all_text() {
    cut_text(NAME, NAME_H, 0, DRIP_Z + DRIP_H + CAP_H / 2, 0);
    if (NUMBER != "") cut_text(NUMBER, NUM_H, NUM_X, NUM_Z, 0);
}

module face_solid() difference() {
    union() {
        fbox(-HW, -T, 0, 2 * HW, T, TOP);                                             // headwall
        translate([0, 0, 0]) rotate([90, 0, 0]) translate([0, 0, -ft(RING_P)])       // arch ring
            linear_extrude(ft(RING_P + 0.1)) scale(ft(1)) difference() { opening2d(RING_W); opening2d(0); }
        fbox(-HW - 0.2, -T, DRIP_Z, 2 * HW + 0.4, T + DRIP_P, DRIP_H);                // drip course
        fbox(-HW - 0.2, -T, TOP - 0.3, 2 * HW + 0.4, T + 0.15, 0.3);                  // top edge
    }
    opening3d(-T - 0.1, RING_P + 1);
    if (LETTERS) all_text();
    // board-form lines (1 ft lifts) on the face, shallow
    if (FORM) for (z = [1 : 1 : DRIP_Z - 0.5]) difference() { translate([-ft(HW + 1), -ft(0.05), ft(z)]) cube([ft(2 * HW + 2), ft(0.06), ft(0.05)]); opening3d(-1, 1, RING_W + 0.1); }
    translate([-ft(HW + 1), -ft(T + 1), -ft(1)]) cube([ft(2 * HW + 2), ft(T + 2), ft(1)]);   // flat at subgrade
}
module face_letters() if (LETTERS) intersection() {      // dark grime at the bottom of the cut letters
    all_text();
    translate([-ft(20), -DEP, 0]) cube([ft(40), 0.2, ft(40)]);
}
module face() { paint("concrete") face_solid(); paint("lettering") face_letters(); }

module liner(y0, len) paint("concrete") difference() {
    translate([0, ft(y0), 0]) rotate([90, 0, 0]) linear_extrude(ft(len)) scale(ft(1)) difference() {
        union() { opening2d(LT); translate([-R - LT, 0]) square([2 * (R + LT), 0.01]); }
        opening2d(0);
    }
    translate([-ft(50), -ft(500), -ft(5)]) cube([ft(100), ft(1000), ft(5)]);
}

// ---- rock cut scenery: near-vertical columnar basalt walls running out from the headwall -----
CUT_W = 34;  CUT_L = 70;  CUT_H = 34;
module column(x, y, z0, h, w, seed) {
    r = rands(-1, 1, 4, seed);
    translate(ft(1) * [x, y, z0]) rotate([r[0] * 3, r[1] * 3, r[2] * 30])
        linear_extrude(ft(h), scale = 0.92) scale(ft(w)) circle(r = 0.6, $fn = 6);
}
module rock() {
    paint("rock") {
        hull() { fbox(-HW - 1, -T - 0.2, TOP - 1, 2 * HW + 2, 0.5, 1);                 // brow over the portal
                 fbox(-50, -50, 0, 100, 1, TOP + 6); fbox(-40, -20, TOP + 2, 80, 10, 4); }
        for (s = [-1, 1]) {
            hull() { fbox(s > 0 ? CUT_W / 2 : -CUT_W / 2 - 1, -T, 0, 1, CUT_L, CUT_H);       // cut face
                     fbox(s > 0 ? CUT_W / 2 + 25 : -CUT_W / 2 - 26, -T, 0, 1, CUT_L, CUT_H + 4); }
            for (i = [0 : 30]) let(q = rands(0, 1, 4, 40 * (s + 2) + i))           // basalt columns standing out
                column(s * (CUT_W / 2 + 0.6 + q[0] * 1.2), -T + 1 + i * (CUT_L - 2) / 30, 0, CUT_H * (0.6 + 0.4 * q[1]), 2.6 + q[2], 10 * i + s);
        }
    }
    paint("ground") difference() {
        fbox(-60, -T, -0.5, 120, CUT_L + 10, 0.5);
    }
}

module whole() {
    face();
    liner(-T, LINER_LEN);
    if (SITE) difference() { rock(); opening3d(-80, 5, LT); }
}

module face_section() {
    if (SECTION == "") face();
    else intersection() {
        face();
        let(left = SECTION == "LL" || SECTION == "UL", up = SECTION == "UL" || SECTION == "UR")
            translate([left ? -ft(30) : 0, -ft(10), up ? ft(SPLIT_Z) : -ft(1)])
                cube([ft(30), ft(20), up ? ft(30) : ft(SPLIT_Z + 1)]);
    }
}
module laid(dz) if (PRINT) translate([0, 0, dz]) rotate([90, 0, 0]) children(); else children();

if (PART == "all") whole();
else if (PART == "face")  laid(ft(T)) face_section();
else if (PART == "liner") if (PRINT) rotate([-90, 0, 0]) liner(0, LINER_SEG); else liner(0, LINER_SEG);
else if (PART == "rock")  rock();
echo(str("Boylston tunnel 45 portal at 1:", SCALE, ": face ", round(ft(2 * HW)), " x ", round(ft(TOP)),
         " mm, opening ", round(ft(OW)), " x ", round(ft(CROWN)), " mm"));
