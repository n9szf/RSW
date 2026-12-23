// Fleet copy of the stand-alone master kit Business cars/Indiana/scad/MILW_business_car_Indiana.scad (Tom 12/22) - made by make_release.py,
// do not edit here: change the master and run make_release again.
// =====================================================================
//  Milwaukee Road business car INDIANA  (heavyweight, Pullman 1910 per the 1950 ownership index)
//  Rib Side Works - stand-alone kit file, no libraries needed.
//
//  Prototype: steel heavyweight business car INDIANA. The 1950 Passenger Car Ownership Index gives
//  Pullman 1910, 72'6" underframe, six-wheel trucks, light weight 173,400 lb; the Color Guide (p. 61)
//  says Pullman 1910, rebuilt by the Milwaukee Shops Nov 1925. Possibly ex-WALWORTH (1920 diagram P-56,
//  Pullman 1913, 173,500 lb) - see TDQ-553/1002. (Our first notes said ex-MILOMA 1917 - not confirmed.)
//  Today: GTLX 100 "Indiana", on display at Moberly, Missouri (2011-), in Pullman green - the default here.
//
//  v8 (22 Dec 2026, Tom: "increase $fn = 200, artifacts on the buffers"): every curve now follows $fn = 200 (thin rods and
//    rivets use FN_ROD and FN_RIVET); buffer face plates are one clean solid with convexity set; the body is one
//    bevelled outline instead of a box with corner fillers (striped end walls in the preview); end walls fit the roof
//  v7 (22 Dec 2026, Tom: "looks great, do one more review"): PULLMAN letters evenly spaced and placed clear of the
//    east A/C duct (between P and U), small & in CMSTP&P, roof sheet seams, bent handholds on the kitchen-end deck,
//    pipe under the cable rail (photos 13418, 13421, 13446)
//  v6 (22 Dec 2026, Tom: "review all the photos again"): checked against all of Larry's photos -
//  - lettering is a wide Roman: PULLMAN about 28 ft long, INDIANA 6 ft, CMSTP&P 3 ft 4 in
//  - the A/C ducts are two separate ducts, each straight up its own side to the ridge and ending in a stub
//    (v3f to v5 had one diagonal duct - wrong; TDQ-924)
//  - truck frames higher (38 1/2 in), deep equalizers, larger springs, swing hangers, binder plates (TDQ-1236)
//  - underbody equipment placed box by box for each side (TDQ-562); long cable rail, vents and antenna on the ridge
//  v5 (22 Dec 2026, Tom: "the slope of the roof ends are more sloped, and the steps need to be reviewed"):
//  redone against Larry's photos 13410, 13411, 13418, 13421, 13423, 13425, 13432, 13440, 13445, 13446, 135204.
//  - upper deck curves down over the last 45 in and ends at the end wall (v4 had a blunt hood 12 in past it);
//    the lower deck falls to the end as well; end walls have an arched top under the roof edge
//  - kitchen end is not the same on both sides: east side clerestory to 231 in (step face), west side arched
//    roof to 78 in, then a sloped transition down to 51 in. Observation end: transition 70 to 47 in, both sides
//  - closed step boxes (side plates, 3 treads, risers) at the two observation-end doors; none at the kitchen door
//  - kitchen end wall has no windows; kitchen door is a solid plate with a 9 in sill; short curved-end grab irons
//  - diaphragm face plate with arched top; roof equipment, stacks and cable rail placed from the photos
//  v4 (22 Dec 2026, Tom: "it is a heavyweight car, with the heavyweight roof end"): the roof is now the
//  heavyweight roof - arched over the middle, and at each end the old clerestory deck (lower deck with a
//  6 ft upper deck) ending in a hooded upper deck over the end door, as in Larry's end photos and the
//  Dec 1956 photo (Color Guide p. 61). Heights from the 1920 C.M.& St.P. diagram P-56 (rail to bottom of
//  side 3'9 1/2", side 7'5 1/2" - Larry's side adds to 89 1/4 in - top of upper deck 14'3 5/8", 6'0" deck).
//  Pullman green as displayed is the default paint; GSC 4-wheel trucks as today.
//  v3 (9 Dec 2026): sides, windows, doors, ends and trucks from Larry VanHouten's measured
//  elevations (Randolph County Historical Society / WRHS, 8 Dec 2026) and photos. Heights above
//  the rail and the roof were not measured. Earlier best guesses
//  (see notes/Indiana_research_2026-11-18.md and TDQ-550 to TDQ-562, TDQ-920 to TDQ-926).
//
//  SCALE : "G" (1:29), "O" (1:48), "HO" (1:87)
//  PART  : "assembled"  whole car for viewing
//          "body_1".."body_N"  car body print sections (N = SECTIONS)
//          "roof_1".."roof_N"  clerestory roof print sections
//          "splice"            joint plate (print 2 per body joint)
//          "platform"          open platform (only if OPEN_PLATFORM = true)
//          "railing"           door grab irons (+ platform railing if open)
//          "underbody"         equipment boxes (glue under the floor)
//          "underbody_1".."N"  the same in print sections
//          "truck"             one truck (print 2)
//          "diaphragm"         A-end diaphragm
//          "lettering"         raised lettering + stripes (paint mask)
//          render groups: "r_yellow" "r_gray" "r_red" "r_dark"
//                         "r_glass" "r_brass"
// =====================================================================

SCALE      = "HO";
PAINT      = "PULLMAN";   // "UP" = Armour Yellow / Harbor Mist Gray (1955-) or "PULLMAN" = Pullman green as displayed at Moberly today
OPEN_PLATFORM = false; // photo (Tom, 11/18) shows an enclosed B end; true = open platform + railing
PART       = "assembled";
TRUCKS     = 4;        // 4 = lightweight 4-wheel (as photographed), 6 = Pullman 6-wheel
SHOW_TRUCKS = true;
LETTERING  = SCALE != "HO";  // raised lettering on the body sides (HO: too small to print - use decals, TDQ-556)
TRUCK_SOURCE = "auto"; // "printed", "bought", or "auto" (HO bought, G and O printed) (TDQ-556)
PROPANE    = PAINT != "UP";  // propane bottle rack, east side: on the car today; left off the 1950s version (TDQ-562)
BOUGHT_BOLSTER_MM = 0; // bought trucks: height of the truck bolster top above the rail, mm (0 = prototype 40 in)
COUPLER_PADS = true;   // Kadee mounting pads under each end (TDQ-557)
LETTER_MM  = 0.4;      // lettering relief
RIVETS     = SCALE != "HO";  // rivet rows on the body sides (photos 12/1); HO heads would be under 0.3 mm - leave off
RIVET_D    = 1.0;      // rivet head, prototype inches
RIVET_ECHO = false;    // preview helper: echo rivet positions
RIVET_P    = 6;        // rivet pitch, inches (close-up photo of the side sill)
MIN_WALL   = 0.8;      // thinnest printed wall, mm
SECTIONS_G  = 3;       // body/roof print sections per scale (fit a 350 mm bed)
SECTIONS_O  = 2;
SECTIONS_HO = 1;

$fn = 200;   // was 32; Tom 12/15, 12/22: used for every curve
FN_ROD   = 48;   // rods and grab irons (about 1 mm thick at G scale)
FN_RIVET = 16;   // rivet heads - there are about two thousand
// the side straps are the Waukesha A/C exhaust ducts (Color Guide Vol 1 p. 61): GUTTER_1 west, GUTTER_2 east

// ---------------- scale ----------------------------------------------
S  = SCALE=="G" ? 29 : SCALE=="O" ? 48 : 87;
k  = 25.4 / S;                       // mm per prototype inch
function i(x) = x * k;               // prototype inches -> model mm
SECTIONS = SCALE=="G" ? SECTIONS_G : SCALE=="O" ? SECTIONS_O : SECTIONS_HO;
WALL = max(i(1.5), MIN_WALL);        // side sheet + framing
TRUCKS_BOUGHT = TRUCK_SOURCE=="bought" || (TRUCK_SOURCE=="auto" && SCALE=="HO");
// Kadee draft-gear box, per scale: [width, height, length] mm - check against the boxes bought (TDQ-557)
//   G: Kadee G-scale (1:29) box, O: #805-type box, HO: #5 box
KBOX  = SCALE=="G" ? [20, 8, 30] : SCALE=="O" ? [10.5, 5, 18] : [6.3, 3.3, 11.5];
PILOT = SCALE=="G" ? 2.5 : 1.8;      // screw pilot hole: G M3, O and HO 2-56
CPL_CL = 34.5;                        // coupler centreline above the rail, prototype inches
FLOOR_T = max(i(3), 1.2);

// ---------------- prototype dimensions (inches) ----------------------
L      = 949;    // body over the end sills without diaphragms, 79 ft 1 in (VanHouten 12/8/26)
PLAT   = 54;     // open platform depth (only with OPEN_PLATFORM - not on this car)
XE     = OPEN_PLATFORM ? L - PLAT : L;
W      = 120;    // over side sheets, 10 ft 0 in (end view adds to 122 in over the corner posts - TDQ-921)
BEVEL  = 4;      // bevelled corners: the 6 in Larry measured is the width of the 45-degree face (4 1/4 in each way),
                 // which leaves his 4 in between the end and the side door (v5; 6 in legs cut into the door)
DIAPH  = 12;     // diaphragm depth each end
ZS     = 45.5;   // bottom of the side sheet above rail: 3'9 1/2" on the 1920 diagram P-56 (v4; was 40, not measured - TDQ-921)
ZF     = ZS + 8; // top of floor above rail (8 in above the side-sheet bottom, as before)
SILL   = ZS + 31.25 + 6;     // window glass bottom: 31 1/4 in panel + 6 in belt rail (measured)
WIN_H  = 30.5;               // window glass height (measured)
ZE     = SILL + WIN_H + 21.5; // eaves: 21 1/2 in letterboard over the windows (measured) = 129 1/4 in
ZR     = 171.6;  // top of the roof = top of the upper deck, 14'3 5/8" (1920 diagram P-56; v4, was 160 estimated - TDQ-921)
// heavyweight roof ends (v4): the old clerestory survives at each end - a lower deck arch from the eaves and a
// 6 ft upper deck, hooded over the end door. The middle of the car is arched (plated over).
KROOF_END = 231;  // EAST side: clerestory from the kitchen end to the step face (photos 13446, 13440: in line with window 243)
AW_LOW  = 51;     // WEST side, kitchen end: lower deck out to here ...
AW_ARCH = 78;     // ... then a sloped transition up to the full arched roof here (photos 13410, 13418)
B_LOW   = 47;     // observation end, both sides: lower deck, measured from the end (photos 13421, 135204)
B_ARCH  = 70;     // ... full arched roof from here (from the end)
CURVE   = 45;     // length of the upper deck's curve down to the end (13421, 13410; diagram P-56 scales 46-52)
OVR     = 2;      // roof edge past the end wall
DECK_W  = 72;     // upper deck width, 6'0" (P-56)
ZLD     = 152.5;  // lower deck arch crown: meets the upper deck at about 150 1/2 in (P-56 end section scaled)
ZEND    = ZE + 14; // roof crown at the end wall: arched end, 14 in over the eaves (P-56 end section, photo 13411)
EDGE    = 3.5;    // depth of the roof edge at the ends (photos)
DECK_CR = 4.5;    // crown of the upper deck across its width (photo 13411)
TC     = 667.2;  // truck centres 55.6 ft (measured)
XT1    = L/2 - TC/2;         // 141 in from each end
XT2    = L/2 + TC/2;
WB     = 102;    // truck wheelbase 8 ft 6 in: GSC 4-wheel standard; the east-side photo scales to about 8 ft 5 in.
                 // Larry's drawing says 5 ft 8 in "axle to axle" - probably measured between the wheels (TDQ-922)
WHEEL  = 36;     // wheel diameter (not measured)
ZD     = ZE;     // (old clerestory names)
ZDT    = ZR - 6;

// windows [x_centre, glass width, glass height, glass sill] - Larry VanHouten's measured elevations, 8 Dec 2026
// x from the KITCHEN end. Side 1 = WEST elevation (faces -y), side 2 = EAST elevation (faces +y).
// His dimension strings add to 947 in on each side against 949 in overall; the 2 in is spread over the posts.
WIN_1 = [
  [80.51, 28, 30.5, SILL],
  [169.27, 28, 30.5, SILL],
  [200.02, 28, 30.5, SILL],
  [238.10, 28, 30.5, SILL],
  [268.85, 28, 30.5, SILL],
  [312.99, 28, 30.5, SILL],
  [343.74, 28, 30.5, SILL],
  [387.87, 28, 30.5, SILL],
  [418.62, 28, 30.5, SILL],
  [462.75, 28, 30.5, SILL],
  [493.50, 28, 30.5, SILL],
  [537.63, 28, 30.5, SILL],
  [568.38, 28, 30.5, SILL],
  [612.51, 28, 30.5, SILL],
  [643.26, 28, 30.5, SILL],
  [700.76, 28, 30.5, SILL],
  [744.89, 28, 30.5, SILL],
  [775.64, 28, 30.5, SILL],
  [816.69, 42, 30.5, SILL],
  [879.36, 42, 30.5, SILL]
];
BLANK_1 = [ [129.17, 28, 30.5, SILL] ];   // plated-over windows
GUTTER_1 = 672.0;   // 9 1/4 in steel utility strap down the side (roof seam)
WIN_2 = [
  [79.30, 28, 30.5, SILL],
  [110.05, 28, 30.5, SILL],
  [154.20, 28, 30.5, SILL],
  [184.95, 28, 30.5, SILL],
  [243.47, 28, 30.5, SILL],
  [274.22, 28, 30.5, SILL],
  [318.36, 28, 30.5, SILL],
  [349.11, 28, 30.5, SILL],
  [393.26, 28, 30.5, SILL],
  [424.01, 28, 30.5, SILL],
  [468.15, 28, 30.5, SILL],
  [498.90, 28, 30.5, SILL],
  [540.79, 23.5, 30.5, SILL],
  [567.04, 23.5, 30.5, SILL],
  [628.47, 28, 30.5, SILL],
  [659.22, 28, 30.5, SILL],
  [712.44, 28, 30.5, SILL],
  [743.19, 28, 30.5, SILL],
  [820.19, 42, 30.5, SILL],
  [880.86, 42, 30.5, SILL]
];
BLANK_2 = [ [778.19, 42, 30.5, SILL] ];   // plated-over windows
GUTTER_2 = 595.5;   // 9 1/4 in steel utility strap down the side (roof seam)

// side doors [x0, width, bottom, height, window: 1 = 19 in porthole, 2 = square]
DOOR_H = SILL + WIN_H + 8 - ZS;               // top of door 8 in above the window glass (measured)
PDOOR  = [L - 4 - 27, 27, ZS, DOOR_H, 1];      // observation-end door with porthole, both sides
KDOOR  = [4, 27, ZS + 9, DOOR_H - 9, 0];       // kitchen-end door, east side only: solid tread plate over a 9 in sill (13432)
DOORS_1 = [PDOOR];
DOORS_2 = [KDOOR, PDOOR];
// end walls: the windows are at the observation end only, the kitchen end is blank (13411): door 29 1/2 x 76 in, two windows 23 x 41 in glass with sills 35 in above the floor
END_DOOR = [0, 29.5, 76, ZF];
END_WIN  = [[-41.5, 23, 41, ZF + 35], [41.5, 23, 41, ZF + 35]];

// ---------------- helpers --------------------------------------------
module ibox(p0, p1) { translate([i(p0[0]),i(p0[1]),i(p0[2])])
    cube([i(p1[0]-p0[0]), i(p1[1]-p0[1]), i(p1[2]-p0[2])]); }

// a side's window and door openings cut through the side sheet
module side_cuts(wins, doors, sgn) {
  for (w = wins)
    translate([i(w[0]-w[1]/2), sgn<0 ? -i(W/2)-1 : i(W/2)-WALL-1, i(w[3])])
      cube([i(w[1]), WALL+2, i(w[2])]);
  for (d = doors) translate([i(d[0]), sgn<0 ? -i(W/2)-1 : i(W/2)-WALL-1, i(d[2])])
    cube([i(d[1]), WALL+2, i(d[3])]);
}
module blanks(bl, sgn) {   // plated-over windows: a shallow recess shows the outline
  for (b = bl) translate([i(b[0]-b[1]/2), sgn<0 ? -i(W/2)-0.01 : i(W/2)-min(0.4, WALL/3)+0.01, i(b[3])])
    cube([i(b[1]), min(0.4, WALL/3), i(b[2])]);
}
// recessed side door panel with its window, set 1.5 in inside the opening
module side_door_panels(doors, sgn) {
  t = max(i(1.2), MIN_WALL);
  y = sgn<0 ? -i(W/2)+i(1.5) : i(W/2)-i(1.5)-t;
  for (d = doors) difference() {
    translate([i(d[0]), y, i(d[2])]) cube([i(d[1]), t, i(d[3])]);
    if (d[4] == 1) translate([i(d[0]+d[1]/2), y-1, i(SILL + WIN_H - 12)]) rotate([-90,0,0]) cylinder(d=i(19), h=t+2);
    if (d[4] == 2) translate([i(d[0]+5), y-1, i(SILL)]) cube([i(d[1]-10), t+2, i(WIN_H)]);
  }
}
module end_door_panels() {
  t = max(i(1.2), MIN_WALL);
  for (x = [i(1.5), i(XE)-i(1.5)-t]) difference() {
    translate([x, -i(END_DOOR[1]/2), i(END_DOOR[3])]) cube([t, i(END_DOOR[1]), i(END_DOOR[2])]);
    for (yy = [-END_DOOR[1]/4, END_DOOR[1]/4])   // double door, a tall narrow window in each leaf (photos)
      translate([x-1, i(yy-4.5), i(ZF+34)]) cube([t+2, i(9), i(32)]);
  }
}
// body outline from above with the four bevelled corners, inset by d mm: the walls keep their full thickness round the bevels
module outline_2d(d=0) { b = i(BEVEL); x = i(XE); y = i(W/2);
  offset(delta=-d) polygon([[b,-y],[x-b,-y],[x,-y+b],[x,y-b],[x-b,y],[b,y],[0,y-b],[0,-y+b]]); }

// ---------------- body bolsters and coupler pads ---------------------
// Body bolsters span the sills at each truck centre, with a pilot hole for the truck screw.
// Printed trucks bear on the bolster underside at the sill (ZS); bought trucks get the
// bolster carried down to BOUGHT_BOLSTER_MM above the rail (TDQ-556).
function bolster_bottom_mm() = TRUCKS_BOUGHT ? (BOUGHT_BOLSTER_MM > 0 ? BOUGHT_BOLSTER_MM : i(ZS)) : i(ZS);
module body_bolsters() {
  top = i(ZF) - FLOOR_T + 0.01;
  for (x = [XT1, XT2]) difference() {
    translate([i(x-6), -i(W/2)+WALL-0.01, bolster_bottom_mm()]) cube([i(12), i(W)-2*WALL+0.02, top - bolster_bottom_mm()]);
    translate([i(x), 0, bolster_bottom_mm()-1]) cylinder(d=PILOT, h=top - bolster_bottom_mm() + 0.5);
  }
}
// Kadee pads: a flat block under each end so the box sits with the coupler on CPL_CL.
module coupler_pads() {
  zb = i(CPL_CL) + KBOX[1]/2;                 // pad underside = top of the draft-gear box
  top = i(ZF) - FLOOR_T + 0.01;
  for (end = [0, 1]) {
    x0 = end==0 ? WALL - 0.01 : i(XE) - WALL - KBOX[2] - 2 + 0.01;
    difference() {
      translate([x0, -(KBOX[0]/2 + 1.5), zb]) cube([KBOX[2] + 2, KBOX[0] + 3, top - zb]);
      translate([x0 + (KBOX[2]+2)/2, 0, zb - 1]) cylinder(d=PILOT, h=top - zb + 0.5);
    }
  }
  if (top - zb < 0.6) echo("WARNING: coupler pad thinner than 0.6 mm - check KBOX / CPL_CL");
}

// ---------------- car body (yellow) ----------------------------------
module body_shell(end_doors=true) {
  difference() {
    union() {
      translate([0, 0, i(ZS)]) linear_extrude(i(ZE-ZS), convexity=4) difference() { outline_2d(); outline_2d(WALL); }   // walls
      translate([0, 0, i(ZF)-FLOOR_T]) linear_extrude(FLOOR_T) outline_2d(WALL/2);                                      // floor
    }
    side_cuts(WIN_1, DOORS_1, -1);
    side_cuts(WIN_2, DOORS_2,  1);
    blanks(BLANK_1, -1);
    blanks(BLANK_2,  1);
    // end doors and end windows, both ends
    for (x = [-1, i(XE)-WALL-1]) {
      translate([x, -i(END_DOOR[1]/2), i(END_DOOR[3])]) cube([WALL+2, i(END_DOOR[1]), i(END_DOOR[2])]);
      if (x > 0) for (e = END_WIN) translate([x, i(e[0]-e[1]/2), i(e[3])]) cube([WALL+2, i(e[1]), i(e[2])]);
    }
  }
  if (RIVETS) rivets();
  side_door_panels(DOORS_1, -1);
  side_door_panels(DOORS_2,  1);
  if (end_doors) end_door_panels();
  utility_straps();
  end_gables();
  body_bolsters();
  if (COUPLER_PADS) coupler_pads();
}
// ---------------- rivets ----------------------------------------------
// From Larry's close-up (12/1): two rows in the side sill plate, vertical rows at the posts
// between window groups, one row along the belt rail, one at the window header, one at the eaves.
// Any that would land in a window or door are left out (rv_hit).
function rv_ivs(w, d, b) = concat([for (v=w) [v[0]-v[1]/2, v[0]+v[1]/2]], [for (v=d) [v[0], v[0]+v[1]]],
                                  [for (v=b) [v[0]-v[1]/2, v[0]+v[1]/2]]);
function rv_next(r, ivs) = min(concat([L-BEVEL], [for (v=ivs) if (v[0] >= r-0.01) v[0]]));
// rivets keep clear of the openings by themselves (v8), so they need no cutting and the F5 preview stays under its element limit
function rv_hit(x, z, w, d) = len([for (v=w) if (abs(x - v[0]) < v[1]/2 + 0.7 && z > v[3] - 0.7 && z < v[3] + v[2] + 0.7) 1])
                            + len([for (v=d) if (x > v[0] - 0.7 && x < v[0] + v[1] + 0.7 && z > v[2] - 0.7 && z < v[2] + v[3] + 0.7) 1]) > 0;
module rivet(x, z, sg) {
  if (!rv_hit(x, z, sg < 0 ? concat(WIN_1, BLANK_1) : concat(WIN_2, BLANK_2), sg < 0 ? DOORS_1 : DOORS_2)) {
  hd = max(i(RIVET_D), 0.45); ht = max(i(RIVET_D)*0.4, 0.2);
  if (RIVET_ECHO) echo(RIVET=[i(x), sg, i(z), hd, ht]);
  translate([i(x), sg*(i(W/2)-0.05), i(z)]) rotate([sg<0 ? 90 : -90, 0, 0])
    cylinder(d1=hd, d2=hd*0.45, h=ht+0.05, $fn=FN_RIVET); }
}
module rivet_row(z, sg, x0=BEVEL+3, x1=XE-BEVEL-3) {
  n = floor((x1-x0)/RIVET_P);
  for (j=[0:n]) rivet(x0 + j*(x1-x0)/n, z, sg);
}
module rivets() {
  for (sd = [[-1, WIN_1, DOORS_1, BLANK_1], [1, WIN_2, DOORS_2, BLANK_2]]) {
    sg = sd[0]; ivs = rv_ivs(sd[1], sd[2], sd[3]);
    for (z = [ZS+2.5, ZS+11, SILL-3, SILL+WIN_H+1.5, ZE-2]) rivet_row(z, sg);
    // vertical rows at the posts between window groups (gaps of 8 in or more)
    for (v = ivs) let(r = v[1], nl = rv_next(r, ivs)) if (nl - r >= 8 && nl < XE-BEVEL-1)
      for (z = [ZS+17 : RIVET_P : SILL-8]) rivet((r+nl)/2, z, sg);
  }
}
// 9 1/4 in steel utility strap (a channel 5 in deep) down each side at the roof seam, 5 in below the side sheet
module utility_straps() {
  for (sg = [[-1, GUTTER_1], [1, GUTTER_2]])
    translate([i(sg[1]-4.625), sg[0]<0 ? -i(W/2)-i(1.5) : i(W/2), i(ZS-5)]) cube([i(9.25), i(1.5), i(ZE-ZS+5)]);
}

// ---------------- roof (gray) -----------------------------------------
// arched roof profile from the eaves (y = +-61.5, ZE) up to ztop
function arch_pts(ztop) = [ for (a=[180:-360/$fn:0]) [ (W/2+1.5)*cos(a), ZE + (ztop-ZE)*pow(sin(a),0.55) ] ];
module arch_2d(ztop) { polygon(arch_pts(ztop)); }
module arch_shell_2d(ztop) {
  t = WALL / k;
  difference() { arch_2d(ztop); offset(delta=-t) arch_2d(ztop);
                 translate([-(W/2-t), ZE-1]) square([W-2*t, t+1.01]); }
}
module xslab(x0, x1, ztop, shell=true) {   // arched roof from x0 to x1 (inches)
  translate([i(x0),0,0]) scale([1,k,k]) rotate([90,0,90])
    linear_extrude(i(x1-x0)) if (shell) arch_shell_2d(ztop); else arch_2d(ztop);
}
// ---- heavyweight roof ends (v5) - every slice is taken at x inches; t = inward offset (0 = outside, wall = cavity)
NP = $fn;                                             // points round a roof profile
function fx(d) = d >= CURVE - OVR ? 1 : let(u = 1 - (d + OVR) / CURVE) sqrt(max(0, 1 - u*u));   // 0 at the end ... 1 where the curve starts
function dend(x) = min(x, L - x);                     // distance from the nearer end
function ldz(y, x) = let(c = min(1, abs(y) / (W/2 + 1.5)), lo = ZE + EDGE + (ZEND - ZE - EDGE) * (1 - c*c),
                         hi = ZE + (ZLD - ZE) * pow(sqrt(1 - c*c), 0.55)) lo + (max(hi, lo) - lo) * fx(dend(x));   // lower deck surface
function dkz(x) = ZEND + (ZR - ZEND) * fx(dend(x));    // upper deck crown
module slice(x) { translate([i(x),0,0]) scale([1,k,k]) rotate([90,0,90]) linear_extrude(0.01, center=true) children(); }
module inset_2d(t) {  // the profile itself, or the cavity inside it (open at the bottom)
  if (t <= 0) children();
  else hull() { offset(delta=-t) children(); translate([-(W/2 - t), ZE - 1]) square([W - 2*t, 1.5]); }
}
module low_2d(x) { polygon(concat([[W/2+1.5, ZE], [-(W/2+1.5), ZE]], [for (j=[0:NP]) let(y = -(W/2+1.5)*cos(180*j/NP)) [y, ldz(y, x)]])); }
module cap_2d(x, w, h, t) {   // crowned strip of the upper deck: width w, h deep at the edge
  zt = dkz(x) - t; hw = w/2 - t;
  hull() { polygon(concat([[-hw, zt - DECK_CR - h], [hw, zt - DECK_CR - h]],
             [for (j=[40:-1:-40]) let(y = hw*j/40) [y, zt - DECK_CR*pow(abs(j)/40, 2) - (abs(j) == 40 ? 1.5 : 0)]])); }
}
module arch_slice(x, t) { slice(x) inset_2d(t) arch_2d(ZR); }
module low_slice(x, t)  { slice(x) inset_2d(t) low_2d(x); }
NS = $preview ? 9 : max(9, round($fn/8));              // slices along the curved roof ends: fewer in the F5 preview (its element limit), all of them in F6 and exports
function xs(e) = [for (j=[0:NS]) let(d = -OVR + CURVE*(1 - cos(90*j/NS))) e == 0 ? d : L - d];   // slices bunched at the end
// the cavity (t > 0) starts 0.05 in outside the end wall, so no two faces share the end-wall plane (that striped the preview)
function cutxs(e, dmax, t) = concat(t > 0 ? [e == 0 ? -0.05 : L + 0.05] : [], [for (x = xs(e)) if (dend(x) < dmax && (t <= 0 || dend(x) > 0)) x]);
module loft_low(e, x_in, t, dmax=1e6) { v = concat(cutxs(e, dmax, t), [x_in]);
  for (j=[0:len(v)-2]) if ((e == 0 && v[j+1] > v[j]) || (e == 1 && v[j+1] < v[j])) hull() { low_slice(v[j], t); low_slice(v[j+1], t); } }
module loft_deck(e, x_in, t, dmax=1e6) { v = concat(cutxs(e, dmax, t), [x_in]);
  for (j=[0:len(v)-2]) hull() for (x = [v[j], v[j+1]]) slice(x) cap_2d(x, DECK_W + 2, 4, t);            // roof sheet with its deep edge
  for (j=[0:len(v)-2]) hull() for (x = [v[j], v[j+1]]) slice(x)                                          // deck side, set in under it
    translate([-(DECK_W/2 - 2 - t), ZE + 2]) square([DECK_W - 4 - 2*t, max(1, dkz(x) - DECK_CR - 1 - t - ZE - 2)]); }
module west() { translate([-50, -500, 0]) cube([i(L) + 100, 500.01, 1000]); }
module roof_form(t) {
  hull() { arch_slice(KROOF_END + t, t); arch_slice(L - B_ARCH, t); }                   // arched roof, middle
  intersection() { west(); union() {                                                    // west side at the kitchen end
    hull() { arch_slice(AW_ARCH, t); arch_slice(KROOF_END + t + 0.1, t); }
    hull() { low_slice(AW_LOW, t); arch_slice(AW_ARCH, t); } } }
  hull() { low_slice(L - B_LOW, t); arch_slice(L - B_ARCH, t); }                        // observation end, both sides
  loft_low(0, AW_LOW, t);
  intersection() { translate([-50, -0.01, 0]) cube([i(L) + 100, 500, 1000]);            // east side: lower deck on to the step face
    hull() { low_slice(AW_LOW - 1, t); low_slice(KROOF_END + 1 + 2*t, t); } }
  loft_low(1, L - B_LOW, t);
  loft_deck(0, KROOF_END + 1 + 2*t, t); loft_deck(1, L - B_ARCH - 2, t);
}
module roof_shell() {
  t = WALL / k;  rim = max(3.5, t + 1);
  difference() {
    roof_form(0);
    roof_form(t);                                                                       // cavity (stops at the end walls)
    for (x = [-OVR/2, L + OVR/2]) translate([i(x),0,0]) scale([1,k,k]) rotate([90,0,90])   // open end under the 3 1/2 in roof edge
      linear_extrude(i(OVR) + 0.2, center=true) inset_2d(rim) low_2d(0);
  }
}
// arched top of each end wall, up under the roof edge (part of the body)
// v8: cut from the roof's own inside shape, so no gap shows under the roof edge; follows the bevelled corners
module end_gables() {
  t2 = (WALL + 0.12) / k;
  for (e = [0, 1]) intersection() {
    translate([0, 0, i(ZE) - 0.1]) linear_extrude(i(40), convexity=4) difference() { outline_2d(); outline_2d(WALL); }
    translate([e == 0 ? -0.01 : i(L - BEVEL) - WALL, -500, 0]) cube([i(BEVEL) + WALL + 0.01, 1000, 1000]);
    union() { loft_low(e, e == 0 ? 12 : L - 12, t2, 12); loft_deck(e, e == 0 ? 12 : L - 12, t2, 12); }
  }
}
module stack(x, y, z0, d, h, cap=1.35) { translate([i(x), i(y), i(z0)]) { cylinder(d=i(d), h=i(h)); translate([0,0,i(h*0.72)]) cylinder(d=i(d*cap), h=i(h*0.28)); } }
// strip along the roof arch, h in proud of the skin and 1/2 in into it, stopping short of the eaves
module seam_2d(h) { m = max(60, $fn); a = [for (n=[0:m]) 176 - 172*n/m]; r = W/2 + 1.5;
  function q(b, d) = let(p = [r*cos(b), (ZR-ZE)*pow(sin(b),0.55)], s = norm(p)) [p[0]*(1 + d/s), ZE + p[1]*(1 + d/s)];
  polygon(concat([for (b=a) q(b, h)], [for (n=[m:-1:0]) q(a[n], -0.5)])); }
module roof_solid() {
  roof_shell();
  roof_duct();   // two Waukesha A/C exhaust ducts (TDQ-924)
  // roof equipment at the kitchen end, placed against the windows below in photos 13418, 13440 and 13446 (sizes estimated)
  z = ZR - 2;
  ibox([100, -16, z], [137, 16, z + 13]);                                   // housing
  ibox([99, -7, z], [111, 7, z + 19]);                                      // square stack on it
  ibox([158, -22, z], [216, 22, z + 6]);  ibox([156, -24, z + 5], [218, 24, z + 7]);   // low hatch with a lipped lid
  stack(78, 0, z, 7, 13);
  stack(241, 0, z, 11, 8, 1.2);  stack(253, 0, z, 13, 21, 1.25);
  ibox([192, DECK_W/2 - 8, 152], [229, DECK_W/2 + 5, ZR - 6]);              // plate box on the east side of the deck
  ibox([32, DECK_W/2 - 8, 151], [48, DECK_W/2 + 6, 159]);                   // louvred vents
  ibox([20, -DECK_W/2 - 6, 149], [38, -DECK_W/2 + 8, 154]);
  ibox([L - 32, -DECK_W/2 - 6, 149], [L - 20, -DECK_W/2 + 8, 156]);
  // raised seams between the roof sheets on the arched roof, 60 in apart (scaled against the windows and letters)
  if (SCALE != "HO") for (x = [313:60:L - B_ARCH - 20]) if (abs(x - GUTTER_1) > 8)
    translate([i(x), 0, 0]) rotate([90,0,90]) linear_extrude(max(i(1.2), 0.8)) scale(k) seam_2d(max(0.35, 0.3/k));
  // bent-rod handholds on the lower deck, east side, over the first two window pairs (13446)
  if (SCALE != "HO") for (x = [79, 156]) { hd = max(1, 0.8/k); yh = 51; zh = ldz(yh, x + 14);
    rod([x, yh, zh - 2], [x + 3, yh + 1.5, zh + 2.5], hd); rod([x + 3, yh + 1.5, zh + 2.5], [x + 25, yh + 1.5, zh + 2.5], hd);
    rod([x + 25, yh + 1.5, zh + 2.5], [x + 28, yh, zh - 2], hd); }
  // ridge, left to right (photos 113531, 113724, 13419, 13440)
  stack(545, 0, z, 9, 8, 1.3);  stack(690, 0, z, 9, 8, 1.3);                // dome ventilators
  for (x = [330, 420, 500, 625, 735, 805]) stack(x, 0, z, 6, 5, 1.3);       // low vents
  if (SCALE != "HO") { rd = max(1.2, 0.9 / k); n = 14; x0 = 270; x1 = 725; x2 = L - 75;
    for (j=[0:n]) rod([x0 + (x1-x0)*j/n, 0, ZR - 1], [x0 + (x1-x0)*j/n, 0, ZR + 7], rd*1.4);
    rod([x0, 0, ZR + 7], [x1, 0, ZR + 7], rd);                              // cable rail on posts
    rod([x0, 0, ZR + 2.5], [x1, 0, ZR + 2.5], rd*1.3);                      // pipe under it
    rod([x1, 0, ZR + 7], [x1 + 14, 0, ZR + 0.6], rd);
    rod([x1 + 14, 0, ZR + 0.6], [x2, 0, ZR + 0.6], rd);                     // then a pipe along the ridge
    rod([764, 0, ZR - 1], [764, 0, ZR + 17], rd*1.2);                       // antenna mast and ring
    translate([i(764), 0, i(ZR + 12)]) rotate_extrude() translate([i(6), 0]) circle(d=i(rd), $fn=FN_ROD);
    rod([758, 0, ZR + 12], [770, 0, ZR + 12], rd); }
}
// A/C exhaust ducts, 9 1/4 x 1 1/2 in: each follows the arch from its own eave to the ridge and ends in an upright stub
DUCT_STUB = 20;
function duct_pt(a, x) = let(s = pow(max(sin(a), 0.0001), 0.55))   // centre of the duct, 3/4 in off the roof skin
  [x, (W/2 + 1.5 + 0.75) * cos(a), ZE + (ZR - ZE) * s + 0.75 * sin(a)];
module duct_run(x, a0, lean) {
  n = max(18, round($fn/4)); t = max(1.5, 1 / k);
  for (j = [0:n-1]) hull() for (a = [a0 + (90 - a0)*j/n, a0 + (90 - a0)*(j+1)/n]) let(p = duct_pt(a, x))
    translate([i(p[0]), i(p[1]), i(p[2])]) cube([i(9.25), i(t), i(t)], center=true);
  hull() { translate([i(x), 0, i(ZR)]) cube([i(9.25), i(3), i(2)], center=true);
           translate([i(x + lean), 0, i(ZR + DUCT_STUB)]) cube([i(9.25), i(3), i(1)], center=true); }
}
module roof_duct() { duct_run(GUTTER_1, 180, 0); duct_run(GUTTER_2, 0, -9); }
module roof_part() { roof_solid(); }

// ---------------- platform, steps, railing ----------------------------
module platform_part() {
  // deck
  ibox([XE, -W/2+1, ZF-5], [L, W/2-1, ZF]);
  // end sill / buffer beam
  ibox([L-8, -W/2+1, ZS-4], [L, W/2-1, ZF-5]);
  // steps both sides next to the body: 3 treads
  for (s=[-1,1]) for (n=[0:2]) {
    z = ZF - 12 - n*12;
    y0 = s<0 ? -W/2 + 2 + n*0 : W/2 - 16;
    ibox([XE+3, y0, z-1.5], [XE+33, y0+14, z]);
  }
  for (s=[-1,1]) for (x=[XE+2, XE+33])     // step hangers
    ibox([x, s<0 ? -W/2+1 : W/2-3, ZF-40], [x+1.5, s<0 ? -W/2+3 : W/2-1, ZF-5]);
}
module rod(p0, p1, d) {   // round rod between two points (inches)
  v = p1 - p0; len = norm(v);
  translate([i(p0[0]),i(p0[1]),i(p0[2])])
    rotate([0, acos(v[2]/len), atan2(v[1],v[0])]) cylinder(d=max(i(d),0.6), h=i(len), $fn=FN_ROD);
}
module railing_part() {
  top = ZF + 42; mid = ZF + 21;
  y = W/2 - 3; x0 = XE + 36; x1 = L - 3;
  // posts
  for (p = [[x0,-y],[x1,-y],[x1,y],[x0,y],[x1,-y/3],[x1,y/3]])
    rod([p[0],p[1],ZF], [p[0],p[1],top+1], 2.2);
  // top and middle rails, end and side returns
  for (z=[top, mid]) {
    rod([x1,-y,z],[x1,y,z], 1.6);
    rod([x0,-y,z],[x1,-y,z], 1.6);
    rod([x0, y,z],[x1, y,z], 1.6);
  }
  // balusters across the end
  for (yy=[-y+6:6:y-6]) rod([x1,yy,ZF],[x1,yy,mid], 0.9);
  // grab irons on the body corners by the steps
  for (s=[-1,1]) rod([XE+1, s*(W/2+1.5), ZF-6], [XE+1, s*(W/2+1.5), ZF+56], 1.2);
  // drumhead bracket and two marker lamps
  ibox([x1-1, -9, top-24], [x1+1, 9, top-6]);
  for (s=[-1,1]) translate([i(L-2), s*i(W/2-6), i(ZE-12)]) cube([i(6), i(6), i(9)]);
}

// ---------------- underbody, trucks, couplers, diaphragm --------------
module underbody_part() {
  // placed from the photos: 113622, 113531 (west), 113724, 13440, 13446 (east). Depths scaled, inner faces guessed
  ibox([XT1+76, -10, ZS-16], [XT2-76, 10, ZS+0.5]);      // centre sill
  // west side
  ibox([262, -46, ZS-20], [299, -9, ZS+0.5]);
  for (x=[301, 324]) { ibox([x, -47, ZS-23], [x+21, -9, ZS+0.5]); ibox([x+2, -48.2, ZS-21], [x+19, -47, ZS-5]); }   // battery boxes, lids
  ibox([367, -44, ZS-10], [478, -9, ZS+0.5]);            // long tank under a shelf
  translate([i(367), i(-33), i(ZS-16)]) rotate([0,90,0]) cylinder(d=i(24), h=i(111));
  ibox([366, -46, ZS-19], [479, -44, ZS-15]);
  for (x=[500, 519, 538]) { ibox([x, -47, ZS-26], [x+17, -9, ZS+0.5]); ibox([x+1.5, -48.2, ZS-24], [x+15.5, -47, ZS-4]); }
  ibox([590, -44, ZS-20], [640, -9, ZS+0.5]);
  // east side
  translate([i(223), i(33), i(ZS-13)]) rotate([0,90,0]) cylinder(d=i(20), h=i(47));      // air tank with straps
  for (x=[232, 258]) { ibox([x, 9, ZS-6], [x+3, 44, ZS+0.5]);
    translate([i(x), i(33), i(ZS-13)]) rotate([0,90,0]) cylinder(d=i(22), h=i(3)); }
  ibox([297, 9, ZS-18], [330, 45, ZS+0.5]);
  ibox([344, 9, ZS-24], [525, 46, ZS+0.5]);              // big A/C and ice box
  for (x=[348:44:480]) ibox([x, 46, ZS-22], [x+41, 47.2, ZS-4]);
  ibox([568, 9, ZS-4], [592, 40, ZS+0.5]);
  translate([i(580), i(12), i(ZS-14)]) rotate([-90,0,0]) cylinder(d=i(21), h=i(34));     // round insulated tank
  ibox([603, 9, ZS-28], [625, 47, ZS+0.5]);              // engine unit with a louvred door
  for (z=[ZS-25:3:ZS-8]) ibox([606, 47, z], [622, 48.2, z+1.6]);
  if (PROPANE) {
  ibox([630, 9, ZS-3], [682, 48, ZS+0.5]);               // propane rack, two bottles lying across the car
  for (x=[630, 655, 679.5]) ibox([x, 9, ZS-25], [x+2.5, 47, ZS-2]);
  ibox([630, 9, ZS-27], [682, 47, ZS-24.5]);
  for (x=[643.5, 668.5]) { translate([i(x), i(12), i(ZS-14.5)]) rotate([-90,0,0]) cylinder(d=i(21), h=i(30));
    translate([i(x), i(41), i(ZS-14.5)]) rotate([-90,0,0]) cylinder(d1=i(21), d2=i(11), h=i(4));
    translate([i(x), i(44), i(ZS-14.5)]) rotate([-90,0,0]) cylinder(d=i(11), h=i(6)); }
  }
  // step boxes under the two observation-end doors (photos 13421, 13423, 13425; P-56 end section)
  for (sg = [-1, 1]) step_box(PDOOR[0] - 2, PDOOR[0] + PDOOR[1] + 2, sg);
}
// closed step box: tapered side plates flaring 5 in outward to the bottom, 26 in below the side sheet, 3 treads with risers
STEP_D = 26;
module step_box(x0, x1, sg) {
  th = max(1, MIN_WALL / k);
  prof = [[28, 0], [54, 0], [58, -STEP_D], [47, -STEP_D]];                   // side plate [y, z below the side sheet]
  module plate(xa) translate([i(xa), 0, i(ZS)]) scale([1, sg, 1]) rotate([90,0,90]) linear_extrude(i(th)) scale(k) polygon(prof);
  plate(x0); plate(x1 - th);
  T = [[-7, 33, 45], [-16.5, 40, 51.5], [-STEP_D + th, 47, 58]];            // treads [z, inner y, outer y]
  for (j=[0:2]) let(a = T[j], zt = j == 0 ? 0 : T[j-1][0]) {
    ya = sg > 0 ? a[1] : -a[2]; yb = sg > 0 ? a[2] : -a[1];
    ibox([x0, ya, ZS + a[0] - th], [x1, yb, ZS + a[0]]);                     // tread
    yr = sg > 0 ? a[1] : -a[1] - th;
    ibox([x0, yr - (sg > 0 ? 0 : 0), ZS + a[0] - th], [x1, yr + th, ZS + zt]);   // riser behind it
  }
}
module wheel() { rotate([90,0,0]) union() {
  cylinder(d=i(WHEEL), h=i(5.5), center=true);
  cylinder(d=i(WHEEL+2), h=i(1.2), center=true); } }
// General Steel Castings 4-wheel passenger truck (photos 12/1/26): cast sideframe with pedestal jaws,
// Timken roller-bearing boxes, equalizers with coil springs, double coil-spring nest under the bolster,
// vertical shock absorbers, lifting lugs at the ends, clasp brake heads.
module coil(d, h, turns=5) {   // ribbed cylinder that prints and reads as a coil spring
  for (n=[0:turns-1]) translate([0,0,i(h)*n/turns]) cylinder(d1=i(d), d2=i(d*0.88), h=i(h)/turns*0.8);
  cylinder(d=i(d*0.7), h=i(h));
}
module sideframe_2d(wb) {
  e = wb/2 + 22;                // ends of the frame, past the lifting lugs
  difference() {
    polygon([[-e, 30], [-e, 38], [-17, 38.5], [-13, 40.5], [13, 40.5], [17, 38.5], [e, 38], [e, 30], [wb/2+12, 27], [wb/2+12, 6], [wb/2-12, 6],
             [wb/2-14, 12], [14, 9], [-14, 9], [-wb/2+14, 12], [-wb/2+12, 6], [-wb/2-12, 6], [-wb/2-12, 27]]);
    for (a=[-wb/2, wb/2]) translate([a-8, 6]) square([16, 20]);          // pedestal jaw for the journal box
    translate([-16, 12]) square([32, 21]);                                 // bolster window
    for (sx=[-1,1]) translate([sx*(wb/2+17), 34]) scale([2.2,1]) circle(r=1.6);   // lifting-lug holes
    for (sx=[-1,1]) translate([sx*(wb/4+3), 23]) square([10, 8], center=true);            // lightening holes
  }
}
module truck_part() {
  wb = TRUCKS==6 ? 132 : WB;
  axles = TRUCKS==6 ? [-wb/2, 0, wb/2] : [-wb/2, wb/2];
  g = 56.5/2 + 2.5;                  // wheel centre plane from car centre
  zc = WHEEL/2;
  ys = g + 6;                        // sideframe centre plane
  // wheelsets
  for (a = axles) for (s=[-1,1]) translate([i(a), s*i(g), i(zc)]) wheel();
  for (a = axles) rod([a,-g,zc],[a,g,zc], 5.5);
  for (s=[-1,1]) {
    // cast sideframe
    translate([0, s*i(ys)+i(2), 0]) rotate([90,0,0]) scale([k,k,1]) linear_extrude(i(4), convexity=10) sideframe_2d(wb);
    // Timken roller-bearing boxes in the jaws, round end caps outboard
    for (a = axles) {
      ibox([a-7.5, s*ys-3.5, zc-8], [a+7.5, s*ys+3.5, zc+8]);
      translate([i(a), s*i(ys+3.5), i(zc)]) rotate([s*-90,0,0]) cylinder(d=i(11), h=i(2.5));
    }
    // deep dropped equalizer plate outside the frame between the wheels, coil springs standing on it
    translate([0, s*i(ys+3.5) + i(1.1), 0]) rotate([90,0,0]) linear_extrude(i(2.2)) scale(k)
      polygon([[-wb/2+4, 11], [-wb/2+13, 15], [wb/2-13, 15], [wb/2-4, 11], [wb/2-16, 3.2], [-wb/2+16, 3.2]]);
    ibox([-wb/2+13, s*(ys+1)-3, 12], [wb/2-13, s*(ys+1)+3, 15]);
    for (sx=[-1,1]) translate([i(sx*(wb/2-20)), s*i(ys+3), i(15)]) coil(9, 15);
    // double coil-spring nest under the bolster, swing hangers each side, jaw binder plates
    for (sx=[-1,1]) translate([i(sx*7), s*i(ys), i(14.5)]) coil(12.5, 15, 6);
    for (sx=[-1,1]) { rod([sx*17.5, s*(ys+3), 13], [sx*17.5, s*(ys+3), 36], 2.6); ibox([sx*17.5-3, s*(ys+3)-2, 34], [sx*17.5+3, s*(ys+3)+2, 37]); }
    for (a = axles) ibox([a-13, s*ys-3, 4.5], [a+13, s*ys+3, 7]);
    // vertical shock absorber outboard of the bolster
    translate([i(24), s*i(ys+4), i(14)]) cylinder(d=i(3.4), h=i(21));
    // clasp brake heads on the wheel treads
    for (a = axles) for (sx=[-1,1]) ibox([a+sx*(WHEEL/2+1)-1.5, s*g-2.5, zc-6], [a+sx*(WHEEL/2+1)+1.5, s*g+2.5, zc+6]);
  }
  // bolster across the truck, centre plate up to the body bolster
  ibox([-13, -ys-3, 28.5], [13, ys+3, 37]);
  difference() {
    translate([0,0,i(36.5)]) cylinder(d=i(14), h=i(ZS - 36.5 - 0.5));
    translate([0,0,i(24)]) cylinder(d=PILOT+0.7, h=i(ZS)+2);   // screw clearance
  }
}
module coupler(end) {   // end: 0 = A, 1 = B
  x = end==0 ? 0 : L; d = end==0 ? -1 : 1;
  rod([x, 0, 34.5], [x+d*(DIAPH+2), 0, 34.5], 5);      // coupler face 2 in past the diaphragm (measured)
  translate([i(x+d*(DIAPH+2)), 0, i(34.5)]) cube([i(9), i(10), i(10)], center=true);
}
// Face plate with an arched top standing 12 in off the end, carried on the top hangers and the foot plate; the
// canvas is gone today (photos 13411, 13423, 13425).
module diaphragm_part() {
  th = max(1.5, 1.0 / k);
  function top(y) = 148 - 10 * pow(abs(y)/24, 2.2);                     // arched head of the face plate
  for (e = [0, 1]) translate([e == 0 ? 0 : i(L), 0, 0]) rotate([0, 0, e == 0 ? 180 : 0]) {
    translate([i(DIAPH - th), 0, 0]) rotate([90,0,90]) linear_extrude(i(th), convexity=6) scale(k) difference() {
      polygon(concat([[-24, ZS-1], [24, ZS-1]], [for (n=[60:-1:-60]) [24*n/60, top(24*n/60)]]));
      hull() { translate([-18.5, ZF]) square([37, 60]); for (sg=[-1,1]) translate([sg*12.5, 131]) circle(6); }
    }
    for (sg = [-1, 1]) ibox([-0.2, sg*21.5 - 1.5, 135], [DIAPH - th/2, sg*21.5 + 1.5, 138]);    // hangers
    ibox([-0.2, -18.5, ZF - 6], [DIAPH - th/2, 18.5, ZF - 6 + th]);                               // foot plate
  }
}

// ---------------- glazing, stripes, lettering -------------------------
module glazing() {
  t = 0.4; dt = max(i(1.2),MIN_WALL);
  for (s=[-1,1]) for (w = s<0 ? WIN_1 : WIN_2)
    translate([i(w[0]-w[1]/2-1), s<0 ? -i(W/2)+WALL+0.05 : i(W/2)-WALL-0.05-t, i(w[3]-1)])
      cube([i(w[1]+2), t, i(w[2]+2)]);
  for (s=[-1,1]) for (d = s<0 ? DOORS_1 : DOORS_2) if (d[4] > 0)   // door windows
    translate([i(d[0]+3), s<0 ? -i(W/2)+i(1.5)+dt+0.05 : i(W/2)-i(1.5)-dt-0.05-t, i(SILL-2)])
      cube([i(d[1]-6), t, i(WIN_H+4)]);
  for (x = [i(1.5)+dt+0.05, i(XE)-i(1.5)-dt-0.05-t]) for (yy = [-END_DOOR[1]/4, END_DOOR[1]/4])
    translate([x, i(yy-5.5), i(ZF+33)]) cube([t, i(11), i(34)]);
  for (x = [i(XE)-WALL-0.05-t]) for (e = END_WIN) translate([x, i(e[0]-e[1]/2-1), i(e[3]-1)]) cube([t, i(e[1]+2), i(e[2]+2)]);
}
LB_H  = 8;      // letterboard letter height, inches (photos: about 27 ft long)
LB_SP = 1.9;    // letter spacing factor
LB_X1 = 615;    // centre of the letterboard text, side 1 (photo 2: THE starts just ahead of the roof step)
LB_X2 = 666;    // centre, side 2 (photo 1)
module side_text(txt, xc, zc, h, sgn, sp=1.08) {
  if (sgn < 0)
    translate([i(xc), -i(W/2), i(zc)]) rotate([90,0,0])
      linear_extrude(LETTER_MM, convexity=8) text(txt, size=i(h), font="Liberation Sans:style=Bold",
                                     halign="center", valign="center", spacing=sp);
  else
    translate([i(xc), i(W/2), i(zc)]) rotate([90,0,180])
      linear_extrude(LETTER_MM, convexity=8) text(txt, size=i(h), font="Liberation Sans:style=Bold",
                                     halign="center", valign="center", spacing=sp);
}
module serif_text(txt, xc, zc, h, sgn, sp=1.0) {
  rotate_side(xc, zc, sgn) linear_extrude(LETTER_MM, convexity=8)
    text(txt, size=i(h), font="Liberation Serif:style=Bold", halign="center", valign="center", spacing=sp);
}
// letters stretched to a measured width and height (inches): the car's lettering is an extended Roman
module fit_text(txt, w, h) { resize([i(w), i(h)]) text(txt, size=10, font="Liberation Serif:style=Bold", halign="center", valign="center"); }
module wide_text(txt, xc, zc, w, h, sgn) { rotate_side(xc, zc, sgn) linear_extrude(LETTER_MM, convexity=8) fit_text(txt, w, h); }
PUL = [["P",21], ["U",24], ["L",21], ["L",21], ["M",28], ["A",25], ["N",24]];   // letter, width
PUL_GAP = 28.75;   // equal gaps between the letters; 336 in over all
function pul_x0(j) = j == 0 ? 0 : pul_x0(j-1) + PUL[j-1][1] + PUL_GAP;           // left edge of letter j
PUL_W = pul_x0(6) + PUL[6][1];
module pullman(xc, sgn) { rotate_side(xc, LB_Z, sgn) linear_extrude(LETTER_MM, convexity=8)
  for (j=[0:6]) translate([i(pul_x0(j) + PUL[j][1]/2 - PUL_W/2), 0]) fit_text(PUL[j][0], PUL[j][1], 11); }
module cmstp(xc, sgn) { rotate_side(xc, LB_Z, sgn) linear_extrude(LETTER_MM, convexity=8) {     // CMSTP & P, 40 in over all, small ampersand
  translate([i(-5.2), 0]) fit_text("CMSTP", 29.5, 3.6);  translate([i(12.2), i(-0.5)]) fit_text("&", 4, 2.6);  translate([i(17.3), 0]) fit_text("P", 5.4, 3.6); } }
module rotate_side(xc, zc, sgn) {
  if (sgn < 0) translate([i(xc), -i(W/2), i(zc)]) rotate([90,0,0]) children();
  else translate([i(xc), i(W/2), i(zc)]) rotate([90,0,180]) children();
}
LB_Z = SILL + WIN_H + 21.5/2;   // letterboard centre line
module lettering_part() {
  for (s=[-1,1]) {
    y = s<0 ? -i(W/2)-LETTER_MM : i(W/2);
    if (PAINT == "UP") {
      side_text("THE    MILWAUKEE    ROAD", s<0 ? LB_X1 : LB_X2, LB_Z, LB_H, s, LB_SP);   // letterboard (1950s photos)
      side_text("INDIANA", 655, SILL - 12, 4, s);                                     // small name below the windows
      translate([i(BEVEL), y, i(ZE-3)]) cube([i(XE-2*BEVEL), LETTER_MM, max(i(1), 0.3)]);   // thin red under the eaves
      translate([i(BEVEL), y, i(ZS+6)]) cube([i(XE-2*BEVEL), LETTER_MM, i(5)]);             // red band over the gray sill
    } else {
      // as displayed at Moberly: PULLMAN centred, CMSTP&P near each end, INDIANA centred below the windows,
      // GTLX 100 near the right-hand end of each side (all scaled off the side photos)
      pullman(s<0 ? 463 : 468, s);
      for (x = [67, 882]) cmstp(x, s);
      wide_text("INDIANA", s<0 ? 456 : 481, SILL - 16, 75, 6.4, s);
      side_text("GTLX 100", s<0 ? 798 : 160, SILL - 18, 5.5, s, 1.2);
    }
  }
}

// ---------------- print sections ---------------------------------------
function cut_x(n) = n * L / SECTIONS;           // section boundaries (inches)
module section(n) {    // keep x range of section n (1-based)
  intersection() {
    children();
    translate([i(cut_x(n-1)) - (n==1 ? 20 : 0), -500, -50])
      cube([i(cut_x(n)-cut_x(n-1)) + (n==1 ? 20 : 0) + (n==SECTIONS ? 20 : 0), 1000, 600]);
  }
}
module splice_part() {   // glue inside the side wall across each joint
  cube([max(i(36), 12), max(i(1), 1.0), i(ZE-ZF-8)]);
}

// ---------------- render groups ----------------------------------------
module r_yellow() { body_shell(end_doors = PAINT == "UP"); if (PAINT != "UP") { diaphragm_part(); door_grabs(); } }   // car body colour (Armour Yellow, or Pullman green)
module sill_band() { for (s=[-1,1]) translate([0, s<0 ? -i(W/2)-LETTER_MM : i(W/2), i(ZS)]) cube([i(XE), LETTER_MM, i(6)]); }
module end_paint() {   // both ends painted gray in the UP scheme (1950s photo)
  e = LETTER_MM;
  for (x = [-e, i(XE)]) difference() {
    translate([x, -i(W/2-BEVEL), i(ZS)]) cube([e, i(W-2*BEVEL), i(ZE-ZS)]);
    translate([x-1, -i(END_DOOR[1]/2), i(END_DOOR[3])]) cube([e+2, i(END_DOOR[1]), i(END_DOOR[2])]);
    if (x > 0) for (w = END_WIN) translate([x-1, i(w[0]-w[1]/2), i(w[3])]) cube([e+2, i(w[1]), i(w[2])]);
  }
}
module r_gray()   { roof_part(); if (PAINT == "UP") { diaphragm_part(); sill_band(); end_paint(); } }
module r_red()    { if (LETTERING) lettering_part(); }
module r_dark()   {
  underbody_part(); coupler(0); coupler(1);
  if (SHOW_TRUCKS) for (x=[XT1, XT2]) translate([i(x),0,0]) truck_part();
}
module r_glass()  { glazing(); }
// grab irons each side of the side doors: about 29 in long, feet turned in to the side sheet (photos 13421, 13432)
module door_grabs() { gd = max(1.1, 0.7 / k); for (sd = [[-1, DOORS_1], [1, DOORS_2]]) for (d = sd[1]) for (x=[d[0]-1.5, d[0]+d[1]+1.5]) {
  y = sd[0]*(W/2 + 2.5); ys = sd[0]*(W/2 - 0.3);
  rod([x, y, ZS+5], [x, y, ZS+34], gd); for (z = [ZS+5, ZS+34]) rod([x, ys, z], [x, y, z], gd); } }
module r_brass()  { if (PAINT == "UP") door_grabs(); else end_door_panels(); }   // today: grab irons are body colour, end doors varnished wood

module assembled() {
  color(PAINT=="UP" ? "#E8B90E" : "#1E2A26") r_yellow();
  color(PAINT=="UP" ? "#5E6264" : "#A7ABA8") r_gray();
  color(PAINT=="UP" ? "#C8102E" : "#E8E2C8") r_red();
  color("#3A3A3A") r_dark();
  color("#203040", 0.6) r_glass();
  color(PAINT=="UP" ? "#C9A24A" : "#7A3E1E") r_brass();
}

// ---------------- small-feature check (echoed on every run) -------------
function min_post(w) = min([for (j=[0:len(w)-2]) (w[j+1][0]-w[j+1][1]/2) - (w[j][0]+w[j][1]/2)]);
echo(str("INDIANA ", SCALE, ": narrowest window post side 1 = ", i(min_post(WIN_1)), " mm, side 2 = ", i(min_post(WIN_2)),
         " mm; wall ", WALL, " mm; trucks ", TRUCKS_BOUGHT ? "bought" : "printed"));

// ---------------- part selector ----------------------------------------
function pnum(p, pre) = (len(p) == len(pre)+1 && substr(p,0,len(pre)) == pre) ? ord(p[len(pre)]) - 48 : 0;
function substr(s, a, n) = n <= 0 ? "" : str(s[a], substr(s, a+1, n-1));

if (PART == "assembled") assembled();
else if (pnum(PART, "body_") > 0) section(pnum(PART, "body_")) union() { body_shell(); if (LETTERING) lettering_part(); }
else if (pnum(PART, "roof_") > 0) section(pnum(PART, "roof_")) roof_part();
else if (PART == "splice")    splice_part();
else if (PART == "platform")  echo("INDIANA has enclosed ends - no platform part");
else if (PART == "railing")   door_grabs();
else if (PART == "underbody") underbody_part();
else if (pnum(PART, "underbody_") > 0) section(pnum(PART, "underbody_")) underbody_part();
else if (PART == "truck")     { if (TRUCKS_BOUGHT) echo("This scale is set for bought trucks (TRUCK_SOURCE)"); truck_part(); }
else if (PART == "diaphragm") diaphragm_part();
else if (PART == "lettering") lettering_part();
else if (PART == "r_yellow")  r_yellow();
else if (PART == "rivets_only") rivets();
else if (PART == "r_gray")    r_gray();
else if (PART == "r_red")     r_red();
else if (PART == "r_dark")    r_dark();
else if (PART == "r_glass")   r_glass();
else if (PART == "r_brass")   r_brass();
else echo(str("Unknown PART: ", PART));
