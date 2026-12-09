// =====================================================================
//  MILWAUKEE ROAD - SNOQUALMIE TUNNEL, WEST PORTAL, ROCKDALE, WASH. (1912-1914)
//  Coast Division, electrified 1917-1972. Tunnel 11,894 ft, single track, bored 1912-14, opened 24 Jan 1915,
//  last train 15 Mar 1980. Portal STILL STANDING (Palouse to Cascades State Park Trail, Rockdale end,
//  about 47.3952 N, 121.4443 W at the foot of a talus slope; Google Earth 9 Dec 2026, under trees).
//  Rib Side Works, 9 Dec 2026. FIRST SHAPE MODEL for review. Stand-alone file (no libraries).
//
//  KNOWN (photos: Flickr "Microcosmologist II" west-portal + west-portal-detail set (about 25 close-ups);
//    ebis50 "West portal of Snoqualmie Tunnel" (square-on front view, used as the main ruler);
//    Blair Kooistra "Blizzard at the West Portal", Jan 1978 (railroad era, GP units leaving the right arch);
//    takenji1989 2022; jeffconlin; Jordan P 340):
//    unlike the east portal this is a poured-concrete HOOD built out from the hill under a talus slope:
//    two round arches side by side under a deep flat roof with a heavy cap. Right arch (as you face it) =
//    the track, carried on into the bore. Left arch = a side bay of the same height, closed at the back by
//    a wall with a low niche, its outer side wall an ARCADE of round-headed openings on slender columns.
//    Inside both bays transverse arch ribs; a square corner pier each side with a capital band; a narrow
//    centre pier. "SNOQUALMIE TUNNEL" over "1912 - 1914" engraved in the cap, centred on the centre pier
//    (WA-1878 style, 10 in letters). No tunnel number shows. The side bay's purpose is not confirmed
//    (rock-fall shelter / room for a second track are guesses) - left plain.
//  STANDARD: MPL drawing WA-1878 (1915) "Standard Lettering for Concrete Tunnel Portals" (MilwRoad id 9468;
//    in copyright, reference only) for the letters. No MPL item shows the west portal.
//  ESTIMATE (scaled from the ebis50 front view with the track opening = 17 ft, as Tom confirmed for the east
//    portal - CHECK):
//    overall 43.5 ft wide x 28.1 ft high; track opening 17 ft, side opening 16 ft, both crowns 22.75 ft;
//    corner piers 4.25 ft, centre pier 2 ft; capital band 22.9-24.3 ft; cap 3.8 ft deep;
//    HOOD DEPTH 30 ft with 3 arcade bays (counted on the side photos, length not measured);
//    arcade openings 6.4 ft wide, springing 12 ft; rib spacing; wall and roof thickness; niche 4.5 x 4 ft;
//    projections; date size; concrete colour.
//  Catenary is not part of this kit (see the catenary kit); the contact wire ran into the right arch.
//
//  Axes: x across the track (track centre line x = 0; the side bay is on +x, i.e. on your LEFT as you face
//    the portal from outside), y along the tunnel (face at y = 0, hood and bore toward -y = east,
//    +y = out towards Rockdale), z up from subgrade. Feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all"    whole portal (hood + bore liner, optional rock)
//        "hood"   the hood in one piece (HO), or SECTION pieces: 3 characters for x/y/z, each "0", "1" or "-"
//                 (no split). O uses "0--" and "1--"; G uses all eight "000" .. "111". Splits: x at the middle
//                 of the centre pier, y at SPLIT_Y, z at SPLIT_Z.
//        "liner"  one bore-liner segment (LINER_SEG ft long), prints standing on its cut end
//        "rock"   talus / rock-cut scenery shell (renders, foam guide)
//  PRINT = true turns a hood part upside down (roof on the bed: the vaults and arcade arches print as open
//    channels with no supports).  PAINT = "" draws every colour (RSW paint convention).
// =====================================================================
SCALE   = 29;
PART    = "all";
SECTION = "";
PRINT   = false;
PAINT   = "";
SITE    = false;           // rock and ground in "all"
LETTERS = true;            // engraved name and date
LINER_LEN = 30;            // ft of bore shown behind the hood in "all"
LINER_SEG = SCALE < 40 ? 10 : (SCALE < 70 ? 15 : 30);
SPLIT_Y = -15;
SPLIT_Z = 14;

$fn = 96;
COL_CONC = "#AEA99D"; COL_DARK = "#4B4740"; COL_ROCK = "#6F6A62"; COL_GROUND = "#5E5A47";
PAINTS = [["concrete", COL_CONC], ["lettering", COL_DARK], ["rock", COL_ROCK], ["ground", COL_GROUND]];
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0]) children(); }
function ft(v) = v * 304.8 / SCALE;
module fbox(x, y, z, l, w, h) { translate([ft(x), ft(y), ft(z)]) cube([ft(l), ft(w), ft(h)]); }

// ---- dimensions (feet) - see ESTIMATE in the header ----
CROWN = 22.75;
R  = 8.5;  SPRING  = CROWN - R;          // track arch, centred on x = 0
R2 = 8.0;  SB_C = R + 2 + R2; SPRING2 = CROWN - R2;   // side bay arch, centred on x = 18.5
CP_X0 = R; CP_X1 = R + 2;                // centre pier
PIL = 4.25;
X0 = -R - PIL;                           // -12.75  right-hand corner pier outer face
X1 = SB_C + R2 + PIL;                    //  30.75  left-hand corner pier outer face
XMID = (X0 + X1) / 2;
D  = 30;                                 // hood depth (estimate)
PIER_D = 4;                              // depth of the front arch ring before the first rib bay
CAPB_Z = 22.9; CAPZ = 24.3; TOP = 28.1;  // capital band, cap
PP = 0.5;                                // corner pier projection in front of the spandrel
CAP_P = 1.0;                             // cap projection in front of the spandrel
RIB_W = 1.25; RIB_G = 0.55;              // transverse ribs: width, depth they stand out of the vault
NBAY = 3; BAY = (D - PIER_D) / NBAY;     // arcade bays along the side
ARC_W = BAY - 1.4;      ARC_SPR = 12; // arcade openings
BACK_T = 2;                              // side bay back wall
NICHE = [16, 4.5, 4.0, 0.5, 1.5];        // x centre, width, height, sill, depth (estimate)
LT = 1.0;                                // bore liner wall
DEP = max(ft(0.12), 0.45);               // lettering depth, mm
NAME_H = 10 / 12; DATE_H = 5 / 12;         // WA-1878 10 in name; date size from the photo

module arch2d(r, spring, grow = 0) {
    translate([-(r + grow), -1]) square([2 * (r + grow), spring + 1]);
    translate([0, spring]) circle(r = r + grow);
}
// extrude an arch along y from y0 to y1 (ft), centred at x = xc
module arch_y(xc, r, spring, y0, y1, grow = 0)
    translate([ft(xc), ft(y1), 0]) rotate([90, 0, 0]) linear_extrude(ft(y1 - y0)) scale(ft(1)) arch2d(r, spring, grow);
// extrude an arch along x (through the side wall) centred at y = yc
module arch_x(yc, r, spring, x0, x1)
    translate([ft(x0), ft(yc), 0]) rotate([90, 0, 90]) linear_extrude(ft(x1 - x0)) scale(ft(1)) arch2d(r, spring);

module cut_text(s, size, x, z, yf, len)      // len = overall length of the line in feet (photo)
    translate([ft(x), ft(yf) - DEP, ft(z)]) rotate([90, 0, 180])
        linear_extrude(DEP + 0.3) resize([ft(len), 0], auto = [false, false])
            text(s, size = ft(size), font = "Liberation Sans:style=Bold", halign = "center", valign = "center", spacing = 1.6);
TXT_X = (CP_X0 + CP_X1) / 2;
// Flickr west-portal-detail close-up: name about 16.5 ft long, 10 in letters, 1.6 ft below the cap top;
// date about 5.4 ft long, 5 in figures, 2.6 ft below the top (estimates from one photo)
module all_text() {
    cut_text("SNOQUALMIE TUNNEL", NAME_H, TXT_X, TOP - 1.6, CAP_P, 16.5);
    cut_text("1912 - 1914", DATE_H, TXT_X, TOP - 2.6, CAP_P, 5.4);
}

function rib_y(k) = -PIER_D - k * BAY;   // k = 0..NBAY: rib lines (k = NBAY is the back)

module bay_cut(xc, r, spring, yback) {    // vault of one bay with ribs left standing
    arch_y(xc, r, spring, yback, 2);
    for (k = [0 : NBAY - 1]) let(y0 = max(rib_y(k + 1) + RIB_W / 2, yback), y1 = rib_y(k) - (k == 0 ? 0 : RIB_W / 2))
        if (y1 > y0) arch_y(xc, r, spring, y0, y1, RIB_G);
}

module hood_solid() difference() {
    union() {
        fbox(X0, -D, 0, X1 - X0, D, CAPZ);                                          // body
        for (x0 = [X0, X1 - PIL]) {
            fbox(x0, -1, 0, PIL, 1 + PP, CAPB_Z);                                   // corner piers
            fbox(x0 - 0.25, -1, CAPB_Z, PIL + 0.5, 1 + PP + 0.3, CAPZ - CAPB_Z);    // capital band
            fbox(x0 - 0.2, -1, 0, PIL + 0.4, 1 + PP + 0.2, 1.0);                    // plinth
        }
        fbox(X0 - 0.4, -D, CAPZ, X1 - X0 + 0.8, D + CAP_P, TOP - CAPZ);             // roof slab + cap
        fbox(X0 - 0.55, -D, TOP - 0.45, X1 - X0 + 1.1, D + CAP_P + 0.2, 0.45);      // drip edge on the cap
    }
    bay_cut(0, R, SPRING, -D - 1);                                                  // track bay, open to the bore
    bay_cut(SB_C, R2, SPRING2, -D + BACK_T);                                         // side bay, closed at the back
    for (k = [0 : NBAY - 1]) arch_x((rib_y(k) + rib_y(k + 1)) / 2, ARC_W / 2, ARC_SPR, SB_C, X1 + 1);   // arcade
    translate([ft(NICHE[0] - NICHE[1] / 2), ft(-D + BACK_T - NICHE[4]), ft(NICHE[3])])
        cube([ft(NICHE[1]), ft(NICHE[4] + 0.1), ft(NICHE[2])]);                     // niche in the back wall
    arch_y(0, R, SPRING, -0.3, PP + 1, 0.25);                                       // soft chamfers on the front rings
    arch_y(SB_C, R2, SPRING2, -0.3, PP + 1, 0.25);
    if (LETTERS) all_text();
}
module hood_letters() if (LETTERS) intersection() {
    all_text();
    translate([-ft(40), ft(CAP_P) - DEP, 0]) cube([ft(100), 0.2, ft(40)]);
}
module hood() { paint("concrete") hood_solid(); paint("lettering") hood_letters(); }

module liner(y0, len) paint("concrete") difference() {
    translate([0, ft(y0), 0]) rotate([90, 0, 0]) linear_extrude(ft(len)) scale(ft(1)) difference() {
        union() { arch2d(R, SPRING, LT); translate([-R - LT, 0]) square([2 * (R + LT), 0.01]); }
        arch2d(R, SPRING, 0);
    }
    translate([-ft(50), -ft(500), -ft(5)]) cube([ft(100), ft(1000), ft(5)]);
}

module boulder(c, sz, seed) {
    r = rands(-1, 1, 12, seed);
    translate(ft(1) * c) rotate([r[0] * 25, r[1] * 25, r[2] * 180]) hull()
        for (k = [0:3]) translate(ft(sz) * [r[3 + k] * 0.45, r[(4 + k) % 12] * 0.45, r[(5 + k) % 12] * 0.3])
            cube(ft(sz) * [0.6 + 0.3 * abs(r[k]), 0.5 + 0.3 * abs(r[k + 4]), 0.4 + 0.3 * abs(r[k + 8])], center = true);
}
module rock() {   // hill and talus over the hood, rock-cut face close on the track side, open slope on the arcade side
    paint("rock") difference() {
        union() {
            hull() { fbox(X0 - 1, -D - 2, TOP - 0.5, X1 - X0 + 2, 1, 1);
                     fbox(X0 - 25, -D - 70, 0, X1 - X0 + 55, 1, 90); fbox(X0 - 5, -D - 15, TOP + 8, X1 - X0 + 10, 4, 4); }
            hull() { fbox(X0 - 1.5, -D, 0, 1, D - 1.5, TOP); fbox(X0 - 30, -D - 10, 0, 1, 1, 70); fbox(X0 - 32, 25, 0, 1, 1, 6); }
            hull() { fbox(X1 + 9, -D, 0, 1, D * 0.6, TOP - 6); fbox(X1 + 30, -D - 10, 0, 1, 1, 60); fbox(X1 + 30, 15, 0, 1, 1, 4); }
            for (i = [0:23]) let(q = rands(0, 1, 4, 300 + i))      // talus spilled on the roof
                boulder([X0 + 1 + q[0] * (X1 - X0 - 2), -D * q[1] * 0.85 - 2, TOP + 0.5 + q[3] * 0.8], 1.5 + 2.2 * q[2], 700 + i);
            for (i = [0:39]) let(q = rands(0, 1, 4, 900 + i), t = 3 + q[1] * 45)   // talus slope behind
                boulder([X0 - 8 + q[0] * (X1 - X0 + 20), -D - t, TOP - 1 + t * 0.8 + q[3] * 1.5], 2 + 3 * q[2], 1300 + i);
            for (s = [0, 1], i = [0:11]) let(q = rands(0, 1, 3, 50 * s + i))
                boulder([s ? X1 + 9 + q[0] * 12 : X0 - 2 - q[0] * 14, -D * 0.2 - q[1] * D * 0.6 + (s ? 0 : 0), q[2] * 16],
                        2 + 2 * q[1], 40 * s + i);
        }
        fbox(X0 - 0.5, -D - 0.5, -1, X1 - X0 + 1, D + 30, TOP + 0.4);    // keep the hood clear
        fbox(X1 - 0.5, -D, -1, 9.6, D + 30, TOP + 0.4);                  // air in front of the arcade
    }
    paint("ground") fbox(-60, -D, -0.5, 130, D + 70, 0.5);
}

module whole() {
    hood();
    liner(-D, LINER_LEN);
    if (SITE) difference() { rock(); arch_y(0, R, SPRING, -D - LINER_LEN - 80, -D, LT); }
}

// ---- print parts ----
function sel(c, lo, hi, cut) = c == "0" ? [lo, cut] : (c == "1" ? [cut, hi] : [lo, hi]);
module hood_section() {
    if (SECTION == "") hood();
    else let(sx = sel(SECTION[0], X0 - 2, X1 + 2, TXT_X), sy = sel(SECTION[1], -D - 2, 3, SPLIT_Y),
             sz = sel(SECTION[2], -1, TOP + 1, SPLIT_Z))
        intersection() { hood(); fbox(sx[0], sy[0], sz[0], sx[1] - sx[0], sy[1] - sy[0], sz[1] - sz[0]); }
}
module flipped()      // upside down; a lower G/O piece rests on its cut face
    if (PRINT) translate([0, 0, ft(len(SECTION) == 3 && SECTION[2] == "0" ? SPLIT_Z : TOP)]) rotate([180, 0, 0]) children();
    else children();

if (PART == "all") whole();
else if (PART == "hood")  flipped() hood_section();
else if (PART == "liner") if (PRINT) rotate([-90, 0, 0]) liner(0, LINER_SEG); else liner(0, LINER_SEG);
else if (PART == "rock")  rock();
