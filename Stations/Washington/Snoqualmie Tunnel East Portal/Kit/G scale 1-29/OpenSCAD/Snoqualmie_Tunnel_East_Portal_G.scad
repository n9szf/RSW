// =====================================================================
//  MILWAUKEE ROAD - SNOQUALMIE TUNNEL, EAST PORTAL, HYAK, WASH. (1912-1914)
//  Coast Division, electrified 1917-1972. Tunnel 11,894 ft (Wikipedia; 11,890 ft Milwaukee 1979),
//  single track, bored 1912-14, opened 1915, last train 15 Mar 1980. Portal STILL STANDING
//  (Palouse to Cascades State Park Trail, Hyak trailhead).
//  Rib Side Works, 8 Dec 2026. FIRST SHAPE MODEL for review. Stand-alone file (no libraries).
//
//  KNOWN (photos: Wikimedia Commons "IronHorseTrail.jpg" (2000s); railpictures.net 757304 (Nov 1974);
//    Flickr: J. F. Bjorklund 18 Jul 1979 (Center for Railroad Photography & Art), R. Markwardt 2020):
//    poured concrete portal in a rock cut; one round-topped opening; a plain pilaster each side; a deep
//    cap across the top with "SNOQUALMIE TUNNEL" and "1912 - 1914" cast in. The west portal (Rockdale) is
//    different: two arches for a double track that was never laid.
//  STANDARD: MPL Milwaukee Road Archives, drawing WA-1878 (1915) "Standard Lettering for Concrete Tunnel
//    Portals" (content.mpl.org MilwRoad id 9468). Its "Portal without wing walls" matches this portal; the
//    model takes its proportions: pilasters with footing, plinth and cap, a 4 ft name cap, letters 10 in high
//    with 45-degree bevelled corners, engraved into the concrete (confirmed by Tom 9 Dec 2026), set half way up the cap; tunnel number about 6 ft above rail and a
//    dating plate on the right-hand side (as you face the portal). Details are on WA-218/250/254 (not found).
//  ESTIMATE (scaled from the photos and WA-1878 - CHECK against WA-218/250/254):
//    opening 17 ft wide, springline 14.5 ft, crown 23 ft above subgrade; overall 29.7 ft wide x 29.2 ft high;
//    pilaster projection 1 ft; cap projection; wall thickness; date size; tunnel number 50 (from Williamson
//    1979 "Tunnel 50") - left off, see NUMBER; font (Liberation Sans Bold stands in for the bevelled block letters); concrete colour.
//    Bore heading 16 x 12 ft, taken out to 24 ft full height (american-rails.com) agrees with the opening.
//  DOORS: the big plank doors seen today (hinged beside the opening, swung out) are trail-era as far as
//    known; they do not show in the 1974 or 1979 railroad photos. DOORS = false (railroad era) by default.
//  Catenary is not part of this kit (see the catenary kit); the contact wire ran on into the bore.
//
//  Axes: x across the track (+x = north side), y along the tunnel (portal face at y = 0, bore toward -y,
//    i.e. west; +y = out towards Hyak), z up from subgrade (top of trail / bottom of ballast). Feet.
//  SCALE: 29 = G, 48 = O, 87 = HO.
//  PART: "all"      whole portal as displayed (face + liner + wings, optional rock and doors)
//        "face"     headwall with pilasters, belt, name panel, coping  (SECTION "" or LL/LR/UL/UR for G)
//        "liner"    one bore-liner segment (LINER_SEG ft long), prints standing on its cut end
//        "wing_l"/"wing_r"  optional wing walls (WINGS), print flat
//        "doors"    two trail-era doors, print flat
//        "rock"     rock cut scenery shell (renders / foam guide, not meant to print in G)
//  PRINT = true lays a part flat for the slicer.  PAINT = "" draws every colour (RSW paint convention).
// =====================================================================
SCALE   = 29;
PART    = "all";
SECTION = "";              // G face only: "LL","LR","UL","UR" (split at x = 0 and z = SPLIT_Z)
PRINT   = false;
PAINT   = "";
DOORS   = false;           // trail-era plank doors, shown open
SITE    = false;           // rock cut and ground in "all"
LETTERS = true;            // cast-in name, date and tunnel number (incised)
WINGS   = false;           // optional oblique wing walls (WA-1878 type 3); the east portal shows none
LINER_LEN = 30;            // ft of bore shown behind the portal in "all"
LINER_SEG = SCALE < 40 ? 10 : (SCALE < 70 ? 15 : 30);   // ft per printed liner piece
SPLIT_Z = 14.5;

$fn = 96;
COL_CONC = "#AEA99D"; COL_DARK = "#4B4740"; COL_DOOR = "#6B5236"; COL_ROCK = "#6F6A62"; COL_GROUND = "#5E5A47";
PAINTS = [["concrete", COL_CONC], ["lettering", COL_DARK], ["doors", COL_DOOR], ["rock", COL_ROCK], ["ground", COL_GROUND]];
module paint(n) { if (PAINT == "" || PAINT == n) color([for (p = PAINTS) if (p[0] == n) p[1]][0]) children(); }
function ft(v) = v * 304.8 / SCALE;
module fbox(x, y, z, l, w, h) { translate([ft(x), ft(y), ft(z)]) cube([ft(l), ft(w), ft(h)]); }

// ---- dimensions (feet). Proportions follow the C.M.&St.P. 1915 standard drawing WA-1878 "Portal without
//      wing walls" (opening taken as 17 ft); see the header. ----
OW = 17;  R = OW / 2;        // opening width / crown radius        (estimate, scaled from photos)
SPRING = 14.5;               // springline                          (estimate)
CROWN = SPRING + R;          // 23 ft
T  = 2.0;                    // headwall thickness behind the pilasters (estimate)
PIL_W = 4.5; PIL_P = 1.0;    // pilaster width (WA-1878 proportion) and projection (estimate)
PIL_IN = R + 1.85;           // 1.85 ft of wall each side of the opening (WA-1878 proportion)
PIL_OUT = PIL_IN + PIL_W;    // 14.85 - the portal is 29.7 ft wide over the pilasters
HW = PIL_OUT;                // headwall ends flush with the pilasters (no wing walls, as WA-1878)
FOOT_H = 1.5; PLINTH_H = 2.5;// footing and plinth at the pilaster foot (WA-1878 proportion)
CAPZ = 24.3; CAP_H = 0.9;    // pilaster caps                        (WA-1878 proportion)
ENT_Z = CAPZ + CAP_H; ENT_H = 4.0; ENT_P = PIL_P + 0.35;   // the "cap" carrying the name (WA-1878: about 4 ft deep)
TOP = ENT_Z + ENT_H;         // 29.2 ft
LT = 1.0;                    // liner wall
WING_L = 14; WING_A = 25; WING_T = 2.0; WING_H0 = ENT_Z - 1; WING_H1 = 6;   // optional wing walls (estimate)
DEP = max(ft(0.12), 0.45);   // lettering depth in mm (at least 0.45 mm so it prints in HO)
NAME_H = 10 / 12;            // WA-1878: tunnel names 10 in high, "half way from top and bottom of cap"
DATE_H = 8 / 12;             // date line under the name (photo; size estimate)
NUMBER = "";                 // no tunnel number: none shows in the photos (Tom, 9 Dec 2026). WA-1878 puts it on the right-hand pilaster

module opening2d(grow = 0) {   // in x/z, z = 0 at subgrade
    translate([-(R + grow), -1]) square([2 * (R + grow), SPRING + 1]);
    translate([0, SPRING]) circle(r = R + grow);
}
module opening3d(y0, y1, grow = 0)   // extrude the opening along y from y0 to y1 (ft), y0 < y1
    translate([0, ft(y1), 0]) rotate([90, 0, 0]) linear_extrude(ft(y1 - y0)) scale(ft(1)) opening2d(grow);

// cast-in letters: cut DEP deep into a face at y = yf, centred on x
module cut_text(s, size, x, z, yf)
    translate([ft(x), ft(yf) - DEP, ft(z)]) rotate([90, 0, 180])
        linear_extrude(DEP + 0.3) text(s, size = ft(size), font = "Liberation Sans:style=Bold",
                                       halign = "center", valign = "center", spacing = 1.12);
NUM_X = -(PIL_IN + PIL_W / 2);       // right-hand pilaster as you face the portal from outside (-x)
module all_text() {
    cut_text("SNOQUALMIE  TUNNEL", NAME_H, 0, ENT_Z + ENT_H / 2 + 0.55, ENT_P);
    cut_text("1912 - 1914", DATE_H, 0, ENT_Z + ENT_H / 2 - 0.75, ENT_P);
    if (NUMBER != "") cut_text(NUMBER, NAME_H, NUM_X, 7.5, PIL_P);
}

module face_solid() {
    difference() {
        union() {
            fbox(-HW, -T, 0, 2 * HW, T, ENT_Z);                                         // headwall
            for (s = [-1, 1]) let(x0 = s > 0 ? PIL_IN : -PIL_OUT) {
                fbox(x0, 0, 0, PIL_W, PIL_P, CAPZ);                                     // pilaster
                fbox(x0 - 0.6, -T, 0, PIL_W + 1.2, T + PIL_P + 0.6, FOOT_H);            // footing
                fbox(x0 - 0.3, -T, FOOT_H, PIL_W + 0.6, T + PIL_P + 0.3, PLINTH_H);     // plinth
                fbox(x0 - 0.3, -T, CAPZ, PIL_W + 0.6, T + PIL_P + 0.3, CAP_H);          // pilaster cap
            }
            fbox(-HW - 0.3, -T, ENT_Z, 2 * (HW + 0.3), T + ENT_P, ENT_H);               // name cap
            fbox(-HW - 0.5, -T, TOP - 0.4, 2 * (HW + 0.5), T + ENT_P + 0.25, 0.4);      // top drip edge
        }
        opening3d(-T - 0.1, ENT_P + 1);
        if (LETTERS) all_text();
        opening3d(-0.25, 0.01, 0.25);                                                 // soft chamfer
        // dating plate recess on the right-hand plinth (WA-1878), only with a tunnel number
        if (NUMBER != "") translate([ft(NUM_X - 0.4), ft(PIL_P + 0.3) - DEP, ft(FOOT_H + 0.9)]) cube([ft(0.8), DEP + 0.1, ft(0.55)]);
    }
}
module face_letters() if (LETTERS) intersection() {      // dark grime at the bottom of the cut letters
    all_text();
    union() { translate([-ft(20), ft(ENT_P) - DEP, 0]) cube([ft(40), 0.2, ft(40)]);
              translate([-ft(20), ft(PIL_P) - DEP, 0]) cube([ft(40), 0.2, ft(40)]); }
}
module face() { paint("concrete") face_solid(); paint("lettering") face_letters(); }

module liner(y0, len) paint("concrete") difference() {     // bore lining from y0 back len ft
    translate([0, ft(y0), 0]) rotate([90, 0, 0]) linear_extrude(ft(len)) scale(ft(1)) difference() {
        union() { opening2d(LT); translate([-R - LT, 0]) square([2 * (R + LT), 0.01]); }
        opening2d(0);
    }
    translate([-ft(50), -ft(500), -ft(5)]) cube([ft(100), ft(1000), ft(5)]);   // cut flat at subgrade
}

module wing2d() polygon([[0, 0], [WING_L, 0], [WING_L, WING_H1], [0, WING_H0]]);   // u along wing, v up
module wing_local() paint("concrete") union() {
    rotate([90, 0, 0]) linear_extrude(ft(WING_T)) scale(ft(1)) wing2d();          // wall, y 0..-T
    hull() for (u = [0, WING_L]) translate([ft(u), -ft(WING_T + 0.4), ft(u == 0 ? WING_H0 : WING_H1)])
        cube([0.01, ft(WING_T + 0.8), ft(0.6)]);                                   // coping on the wall top
}
module wing(s)   // s = +1 north (+x), -1 south; hinged at the headwall end, flared out towards +y
    translate([s * ft(HW), 0, 0]) rotate([0, 0, s > 0 ? WING_A : 180 - WING_A]) wing_local();

DOOR_W = R + 0.6; DOOR_H = CROWN + 0.5;     // trail-era doors reach nearly to the belt (Flickr, Markwardt 2020)
module door_local() paint("doors") union() {           // plank door, x = width, z = height, y = thickness
    cube([ft(DOOR_W), ft(0.35), ft(DOOR_H)]);
    for (z = [1, DOOR_H / 2, DOOR_H - 1.6]) translate([0, -ft(0.2), ft(z)]) cube([ft(DOOR_W), ft(0.22), ft(0.6)]);
    for (k = [0, 1]) hull() {                          // Z braces
        translate([ft(k ? DOOR_W - 0.6 : 0), -ft(0.2), ft(k ? DOOR_H / 2 + 0.6 : 1.6)]) cube([ft(0.6), ft(0.22), ft(0.6)]);
        translate([ft(k ? 0 : DOOR_W - 0.6), -ft(0.2), ft(k ? DOOR_H - 2.2 : DOOR_H / 2 - 0.6)]) cube([ft(0.6), ft(0.22), ft(0.6)]);
    }
}
module doors_open() for (s = [-1, 1])                // hinged beside the opening, swung out about 60 degrees
    translate([s * ft(R + 0.9), ft(0.1), 0]) rotate([0, 0, s > 0 ? 60 : 120]) door_local();

module boulder(c, sz, seed) {      // a rough faceted rock: hull of a few jittered boxes
    r = rands(-1, 1, 12, seed);
    translate(ft(1) * c) rotate([r[0] * 25, r[1] * 25, r[2] * 180]) hull()
        for (k = [0:3]) translate(ft(sz) * [r[3 + k] * 0.45, r[(4 + k) % 12] * 0.45, r[(5 + k) % 12] * 0.3])
            cube(ft(sz) * [0.6 + 0.3 * abs(r[k]), 0.5 + 0.3 * abs(r[k + 4]), 0.4 + 0.3 * abs(r[k + 8])], center = true);
}
module rock() {      // rock cut: hill over the bore and broken cut faces beside the portal (scenery)
    paint("rock") {
        hull() { fbox(-HW - 2, -T - 0.2, TOP - 1, 2 * HW + 4, 0.5, 1);
                 fbox(-45, -60, 0, 90, 1, 70); fbox(-30, -30, TOP + 6, 60, 10, 4); }
        for (s = [-1, 1]) hull() {
            translate([s * ft(HW + 0.5), -ft(T), 0]) cube([ft(1), ft(1), ft(TOP)], center = false);
            translate([s * ft(HW + 0.5) + s * ft(WING_L * cos(WING_A)), ft(WING_L * sin(WING_A)), 0]) cube([ft(1), ft(1), ft(WING_H1 + 2)]);
            translate([s * ft(45), -ft(40), 0]) cube([ft(1), ft(1), ft(60)]);
            translate([s * ft(50), ft(20), 0]) cube([ft(1), ft(1), ft(4)]);
        }
        // broken ledges and blocks standing out of the cut faces and the brow above the portal
        for (s = [-1, 1], i = [0:17]) let(q = rands(0, 1, 3, 100 * (s + 2) + i),
                 t = 0.06 + q[0] * 0.8, x = HW + 1 + t * (50 - HW), y = -T + 1.2 + t * 22,   // on the cut face
                 z = q[2] * (TOP * (1 - t) + 4 * t))
            boulder([s * x, y, z], 2 + 2.5 * q[1], 7 * i + s);
        for (i = [0:9]) let(q = rands(0, 1, 3, 500 + i))
            boulder([(q[0] - 0.5) * 2 * (HW + 3), -T - 2 - q[1] * 8, TOP + 0.5 + q[2] * 3], 2.5 + 2.5 * q[2], 900 + i);
    }
    paint("ground") fbox(-60, 0, -0.5, 120, 70, 0.5);                  // ground in front of the portal
}

module whole() {
    face();
    liner(-T, LINER_LEN);
    if (WINGS) { wing(1); wing(-1); }
    if (DOORS) doors_open();
    if (SITE) difference() { rock(); opening3d(-80, 5, LT); }
}

// ---- print parts ----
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
else if (PART == "face")   laid(ft(T)) face_section();                  // back of the headwall down, face up
else if (PART == "liner")  if (PRINT) rotate([-90, 0, 0]) liner(0, LINER_SEG); else liner(0, LINER_SEG);  // stands on its cut end
else if (PART == "wing_l") if (PRINT) translate([0, 0, ft(0.4)]) rotate([-90, 0, 0]) wing_local(); else wing(1);
else if (PART == "wing_r") if (PRINT) translate([0, 0, ft(0.4)]) rotate([-90, 0, 0]) mirror([1, 0, 0]) wing_local(); else wing(-1);
else if (PART == "doors")  for (k = [0, 1]) translate([k * ft(DOOR_W + 2), 0, 0]) if (PRINT) translate([0, 0, ft(0.35)]) rotate([-90, 0, 0]) door_local(); else door_local();
else if (PART == "rock")   rock();
