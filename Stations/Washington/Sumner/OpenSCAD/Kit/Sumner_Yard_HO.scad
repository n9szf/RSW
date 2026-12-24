// =====================================================================
//  HO SCALE KIT (1:87) - stand-alone, made from OpenSCAD/Sumner_Yard.scad
//  MILWAUKEE ROAD - SUMNER, WASH. YARD STRUCTURES (C.M.&P.S. / C.M.St.P.&P., 1910s-1950s)
//  Water tank on a timber tower, section tool house, small oil / supply shed, all west of
//  the depot along the main track, as in the Ainsworth collection photo WWAMP2440
//  (Cascade Rail Foundation, undated, electrified years). Rib Side Works, Dec 2026.
//
//  KNOWN (one photo, no drawing, no lettered sizes)
//   - round wood tank, light-coloured staves, dark top and bottom bands, flat-looking low roof,
//     on a braced timber tower about as tall as the tank; a spout pole leans from it.
//   - weathered board gable shed (tool house) with a lean-to, a smaller board shed beside it,
//     board walls with vertical boards, dark shingle or paper roofs, a ladder against one.
//  ESTIMATE: every size. Tank 16 ft across x 16 ft staves (about 24,000 gal), tower 14 ft;
//     tool house 14 x 20 ft, plate 9 ft, 8 in 12 roof, door in the track end; shed 8 x 10 ft.
//     Colours: tank natural/grey staves, black hoops; sheds weathered unpainted boards
//     (ERA 1) or Milwaukee light gray with dark gray trim (ERA 2, 1950s).
//
//  x along the track, y = 0 town side, feet. SCALE 29 G, 48 O, 87 HO.
//  BLDG: "tank", "toolhouse", "shed", "yard" (all three in place, for views and renders).
//  PART: "all" (assembled, coloured) or a kit part laid flat:
//    tank: "tank_staves", "tank_roof", "tank_tower", "tank_deck", "tank_spout"
//    toolhouse: "th_walls" (4 panels), "th_roof" (print 2, lifts off), "th_floor", "th_interior"
//    shed: "sh_walls", "sh_roof"
//  INTERIOR 1: tool house has a motor car, push car, tool racks and a work bench (ESTIMATE).
//  CUT 1: roofs off.
// =====================================================================
SCALE    = 87;
BLDG     = "yard";
PART     = "all";
ERA      = 1;
INTERIOR = 1;
CUT      = 0;
GROUND   = 1;                                      // ground pad under the yard view
$fn = 48;

COL_BOARD = ERA == 2 ? "#BDBDB6" : "#7D7264";   // shed walls
COL_TRIM  = ERA == 2 ? "#55585A" : "#5E554A";
COL_ROOF  = "#46433F";
COL_STAVE = "#B9B3A6";  COL_HOOP = "#2B2B2B";  COL_TIMB = "#5C5246";
COL_FLOOR = "#8F7556";  COL_IRON = "#2E2E2E";  COL_MCAR = "#8B3A2E";  COL_WOOD = "#6B4A2E";
COL_GLASS = "#3F5866";  COL_GROUND = "#8A7E6E";  COL_FOOT = "#9A958C";
PAINT = "";                                       // export one colour only (Blender), "" = all
module paint(c) if (PAINT == "" || PAINT == c) color(c) children();
function ft(v) = v * 304.8 / SCALE;
module FT() scale(304.8 / SCALE) children();
module beam(p, q, t = 0.67) hull() { translate(p) cube(t, center = true); translate(q) cube(t, center = true); }

// ---------------------------------------------------------------- water tank
TD = 16;  TH = 16;  TOW = 14;  STV = 0.25;   // tank dia, stave height, tower height, stave thickness
TX = [-60, 6];                                // tank centre in the yard (west of the depot, town side of the main)
module tank_staves() {
    paint(COL_STAVE) difference() {
        cylinder(r = TD / 2, h = TH, $fn = 72);
        translate([0, 0, 0.6]) cylinder(r = TD / 2 - STV, h = TH, $fn = 72);
        for (a = [0 : 360 / 72 : 359]) rotate(a) translate([TD / 2 - 0.03, -0.02, -1]) cube([0.2, 0.04, TH + 2]);   // stave joints
    }
    paint(COL_HOOP) for (z = [0.6 : (TH - 1.2) / 9 : TH - 0.5]) translate([0, 0, z])
        difference() { cylinder(r = TD / 2 + 0.06, h = 0.12, $fn = 72); translate([0, 0, -1]) cylinder(r = TD / 2 - 0.1, h = 3, $fn = 72); }
    paint(COL_HOOP) { translate([0, 0, TH - 1.2]) difference() { cylinder(r = TD / 2 + 0.05, h = 1.2, $fn = 72); translate([0, 0, -1]) cylinder(r = TD / 2 - 0.1, h = 4, $fn = 72); }
                      difference() { cylinder(r = TD / 2 + 0.05, h = 1.0, $fn = 72); translate([0, 0, -1]) cylinder(r = TD / 2 - 0.1, h = 4, $fn = 72); } }
}
module tank_roof() paint(COL_ROOF) {
    cylinder(r1 = TD / 2 + 0.6, r2 = TD / 2 + 0.3, h = 0.3, $fn = 72);
    translate([0, 0, 0.3]) cylinder(r1 = TD / 2 + 0.3, r2 = 1.0, h = 0.9, $fn = 72);   // nearly flat (looks flat-topped in the photo)
    translate([2.5, 0, 0.3]) cube([2, 2, 1.2]);                                         // hatch
}
module tank_tower() paint(COL_TIMB) {
    P = [-5.5, -1.8, 1.8, 5.5];
    for (x = P, y = P) if (abs(x) + abs(y) < 10) translate([x, y, TOW / 2]) cube([1, 1, TOW], center = true);   // posts (12)
    for (z = [1.5, TOW - 1]) for (p = P) { beam([-5.5, p, z], [5.5, p, z], 0.6); beam([p, -5.5, z], [p, 5.5, z], 0.6); }
    for (s = [-1, 1]) for (p = [-5.5, 5.5]) {                                           // X braces on the four faces
        beam([-5.5, p, 1.5], [5.5, p, TOW - 1], 0.4); beam([5.5, p, 1.5], [-5.5, p, TOW - 1], 0.4);
        beam([p, -5.5, 1.5], [p, 5.5, TOW - 1], 0.4); beam([p, 5.5, 1.5], [p, -5.5, TOW - 1], 0.4);
    }
    for (x = P, y = P) if (abs(x) + abs(y) < 10) translate([x, y, 0.4]) paint(COL_FOOT) cube([1.8, 1.8, 0.8], center = true);   // footings
}
module tank_deck() paint(COL_TIMB) translate([0, 0, TOW]) {
    for (y = [-6 : 1.2 : 6]) translate([-TD / 2 - 1, y - 0.5, 0]) cube([TD + 2, 1, 0.8]);    // caps / joists
    translate([0, 0, 0.8]) difference() { cylinder(r = TD / 2 + 1.5, h = 0.25, $fn = 72); }
}
module tank_spout() paint(COL_IRON) {                                                  // spout pipe and counterweighted arm
    translate([TD / 2 - 0.2, 0, 2]) rotate([0, 50, 0]) cylinder(r = 0.6, h = 9, $fn = 20);
    translate([TD / 2 + 6.6, 0, 7.6]) rotate([0, 140, 0]) cylinder(r = 0.5, h = 4, $fn = 20);
}
module tank_all() FT() {
    tank_tower();
    tank_deck();
    translate([0, 0, TOW + 1.05]) { tank_staves(); if (!CUT) translate([0, 0, TH]) tank_roof(); translate([0, 0, TH - 3]) tank_spout(); }
}

// ---------------------------------------------------------------- tool house (board-and-batten, gable)
HL = 20;  HW = 14;  HP = 9;  HR = 8 / 12;  HT = 0.4;  HOV = 1.2;  HX = [-36, 2];
HA = atan(HR);  HRIDGE = HP + HR * HW / 2;
module th_wall(len, gable, doors = [], wins = []) {       // u along the wall, v up, outside z = 0, inside +z
    difference() {
        paint(COL_BOARD) linear_extrude(HT) polygon(gable ? [[0, 0], [len, 0], [len, HP], [len / 2, HP + HR * len / 2], [0, HP]]
                                                          : [[0, 0], [len, 0], [len, HP], [0, HP]]);
        for (d = doors) translate([d[0] - d[1] / 2, 0.3, -1]) cube([d[1], d[2], 3]);
        for (w = wins) translate([w[0] - 1.25, 4, -1]) cube([2.5, 2.5, 3]);
    }
    paint(COL_TRIM) intersection() {                                                   // battens
        for (u = [0.7 : 1.0 : len - 0.3]) translate([u - 0.12, 0, -0.12]) cube([0.24, 40, 0.13]);
        translate([0, 0, -1]) linear_extrude(2) polygon(gable ? [[0, 0], [len, 0], [len, HP], [len / 2, HP + HR * len / 2], [0, HP]]
                                                            : [[0, 0], [len, 0], [len, HP], [0, HP]]);
    }
    for (d = doors) translate([d[0] - d[1] / 2, 0.3, 0.1]) {
        paint(COL_WOOD) cube([d[1], d[2], 0.2]);
        paint(COL_TRIM) { translate([0, 0.6, -0.12]) cube([d[1], 0.4, 0.12]); translate([0, d[2] - 1, -0.12]) cube([d[1], 0.4, 0.12]);
                          translate([0, 0.6, -0.12]) rotate([0, 0, atan((d[2] - 1.6) / d[1])]) cube([sqrt(pow(d[1], 2) + pow(d[2] - 1.6, 2)), 0.35, 0.12]); }
        if (d[1] > 6) paint(COL_IRON) translate([-0.5, d[2] + 0.2, -0.2]) cube([d[1] * 2 + 1, 0.2, 0.2]);   // slide track
    }
    for (w = wins) translate([w[0] - 1.25, 4, 0.15]) { paint(COL_GLASS) cube([2.5, 2.5, 0.05]);
        paint(COL_TRIM) { translate([-0.3, -0.3, -0.1]) cube([3.1, 0.3, 0.25]); translate([-0.3, 2.5, -0.1]) cube([3.1, 0.3, 0.25]);
                          translate([1.2, 0, -0.05]) cube([0.1, 2.5, 0.1]); translate([0, 1.2, -0.05]) cube([2.5, 0.1, 0.1]); } }
}
TH_DOORS_E = [[HW / 2, 7, 7.5]];           // track (east) end: motor-car door
TH_WINS_S  = [[HL / 2]];                   // one window on the town side
module th_face(side) {                     // 0 town, 1 track... here: 0 south (y = 0), 1 north, 2 west end, 3 east end
    if (side == 0) rotate([90, 0, 0]) mirror([0, 0, 1]) children();
    if (side == 1) translate([HL, HW, 0]) rotate([90, 0, 180]) mirror([0, 0, 1]) children();
    if (side == 2) translate([0, HW, 0]) rotate([90, 0, -90]) mirror([0, 0, 1]) children();
    if (side == 3) translate([HL, 0, 0]) rotate([90, 0, 90]) mirror([0, 0, 1]) children();
}
module th_body() {
    th_face(0) th_wall(HL, false, [], TH_WINS_S);
    th_face(1) th_wall(HL, false, [[5, 3.5, 7]], []);
    th_face(2) th_wall(HW, true);
    th_face(3) th_wall(HW, true, TH_DOORS_E);
    paint(COL_FLOOR) translate([HT, HT, 0]) cube([HL - 2 * HT, HW - 2 * HT, 0.3]);
}
HS = (HW / 2 + HOV) / cos(HA);  HLR = HL + 2;
module th_roof_panel() {
    paint(COL_ROOF) difference() { cube([HLR, HS, 0.35]); for (v = [0.8 : 0.8 : HS]) translate([-1, v, 0.3]) cube([HLR + 2, 0.05, 1]); }
    paint(COL_TRIM) translate([0, HS - 0.12, -0.45]) cube([HLR, 0.12, 0.45]);
}
module th_roof() for (s = [0, 1]) translate([-1, HW / 2, HRIDGE + 0.35 / cos(HA)]) mirror([0, s, 0]) rotate([-HA, 0, 0])
    translate([0, 0, -0.35]) th_roof_panel();
// interior: motor car on the floor rails, push car, tool racks, bench (ESTIMATE)
module th_interior() {
    paint(COL_IRON) for (y = [HW / 2 - 2.35, HW / 2 + 2.35]) translate([HT + 0.3, y - 0.07, 0.3]) cube([HL - 2 * HT - 0.6, 0.14, 0.25]);
    translate([10.5, HW / 2, 0.55]) {                                                  // section motor car
        paint(COL_IRON) for (x = [-2, 2], y = [-2.35, 2.35]) translate([x, y, 0.9]) rotate([90, 0, 0]) cylinder(r = 0.9, h = 0.2, center = true, $fn = 20);
        paint(COL_MCAR) { translate([-3, -2.6, 1.4]) cube([6, 5.2, 0.3]); translate([-3, -2.6, 1.7]) cube([2.2, 5.2, 1.6]);
                          translate([-0.2, -2.4, 1.7]) cube([2.8, 4.8, 1.2]); }
        paint(COL_WOOD) translate([1.0, -2.4, 2.9]) cube([0.2, 4.8, 1.4]);
    }
    translate([4, HW / 2, 0.55]) {                                                     // push car standing behind
        paint(COL_IRON) for (x = [-1.4, 1.4], y = [-2.35, 2.35]) translate([x, y, 0.7]) rotate([90, 0, 0]) cylinder(r = 0.7, h = 0.2, center = true, $fn = 20);
        paint(COL_WOOD) translate([-2.2, -2.6, 1.1]) cube([4.4, 5.2, 0.3]);
    }
    paint(COL_WOOD) {
        translate([HT + 0.1, HT + 0.1, 0.3]) { cube([7, 2.2, 3]); translate([0, 0, 3]) cube([7, 2.2, 0.15]); }   // work bench
        for (x = [12, 15.5]) translate([x, HT + 0.1, 0.3]) for (z = [1, 3.5, 6]) translate([0, 0, z]) cube([3, 1.2, 0.12]);   // shelves
        translate([HT + 0.2, HW - HT - 1.4, 0.3]) cube([0.2, 1.2, 6.5]);                // tool rack: rail with handles
        translate([HT + 0.2, HW - HT - 1.4, 5]) cube([9, 0.25, 0.25]);
        for (x = [1 : 0.7 : 9]) translate([x, HW - HT - 1.1, 0.3]) rotate([10, 0, 0]) cylinder(r = 0.08, h = 5, $fn = 6);
    }
}
module th_all() FT() { th_body(); if (INTERIOR) th_interior(); if (!CUT) th_roof(); }

// ---------------------------------------------------------------- small shed (oil / supplies)
SL = 10;  SWD = 8;  SP = 7.5;  SR = 4 / 12;  SX = [-50, 3];
module sh_body() {
    paint(COL_BOARD) difference() {
        hull() { cube([SL, SWD, SP - SR * SWD]); cube([SL, 0.01, SP]); }
        translate([0.35, 0.35, 0.3]) cube([SL - 0.7, SWD - 0.7, 20]);
        translate([SL / 2 - 1.5, -1, 0.3]) cube([3, 2, 6.2]);
    }
    paint(COL_TRIM) for (u = [0.7 : 1 : SL - 0.3]) translate([u - 0.12, -0.12, 0]) cube([0.24, 0.13, SP - 0.1]);
    paint(COL_WOOD) translate([SL / 2 - 1.5, 0.05, 0.3]) cube([3, 0.2, 6.2]);
    paint(COL_WOOD) for (b = [[2, 3], [2, 5.3], [7.5, 4.2]]) translate([b[0], b[1], 0.3]) cylinder(r = 1, h = 2.9, $fn = 20);   // oil barrels
}
module sh_roof() paint(COL_ROOF) translate([-0.8, -1, SP]) rotate([-atan(SR), 0, 0]) cube([SL + 1.6, (SWD + 1.6) / cos(atan(SR)), 0.35]);
module sh_all() FT() { sh_body(); if (!CUT) sh_roof(); }

// ---------------------------------------------------------------- yard layout and kit
module yard() {
    translate([ft(TX[0]), ft(TX[1] + TD / 2 + 4), 0]) tank_all();
    translate([ft(HX[0]), ft(HX[1]), 0]) th_all();
    translate([ft(SX[0]), ft(SX[1]), 0]) sh_all();
    if (GROUND) paint(COL_GROUND) translate([ft(-75), ft(-6), -ft(0.2)]) cube([ft(70), ft(36), ft(0.2)]);
}
module flatwall(len, gable, d = [], w = []) translate([0, 0, ft(HT)]) rotate([0, 180, 0]) mirror([1, 0, 0]) FT() th_wall(len, gable, d, w);
module kit() FT() {
    if (PART == "tank_staves") tank_staves();
    if (PART == "tank_roof") tank_roof();
    if (PART == "tank_tower") tank_tower();
    if (PART == "tank_deck") translate([0, 0, -TOW]) tank_deck();
    if (PART == "tank_spout") rotate([0, -50, 0]) translate([-TD / 2, 0, -2]) tank_spout();
    if (PART == "th_roof") translate([0, HS, 0.35]) rotate([180, 0, 0]) th_roof_panel();
    if (PART == "th_floor") paint(COL_FLOOR) cube([HL - 2 * HT - 0.05, HW - 2 * HT - 0.05, 0.3]);
    if (PART == "th_interior") translate([-HT, -HT, -0.3]) th_interior();
    if (PART == "sh_walls") sh_body();
    if (PART == "sh_roof") rotate([atan(SR), 0, 0]) translate([0.8, 1, -SP]) sh_roof();
}
if (PART == "th_walls") {
    translate([0, 0, 0]) flatwall(HL, false, [], TH_WINS_S);
    translate([0, ft(HP + 2), 0]) flatwall(HL, false, [[5, 3.5, 7]], []);
    translate([ft(HL + 2), 0, 0]) flatwall(HW, true);
    translate([ft(HL + 2), ft(HRIDGE + 2), 0]) flatwall(HW, true, TH_DOORS_E);
} else if (PART != "all") kit();
else if (BLDG == "tank") tank_all();
else if (BLDG == "toolhouse") th_all();
else if (BLDG == "shed") sh_all();
else yard();
echo(str("Sumner yard at 1:", SCALE, ": tank ", round(ft(TD)), " mm across, ", round(ft(TOW + 1 + TH + 1.2)), " mm tall; tool house ",
         round(ft(HL)), " x ", round(ft(HW)), " mm"));
