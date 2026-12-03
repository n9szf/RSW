// KIT FILE - Motor car 5904 (P-33, General Electric 1912, gas-electric GE-69-B15, ex CM&PS 300, Pullman green) - HO scale 1-87
// Written by make_motorcars1912.py from MR1912_GE_lib.scad; edit the library, not this file.
// =====================================================================
//  MR1912_GE_lib.scad  -  C.M.& St.P. gas-electric motor cars, General Electric 1912 ("needle-nose")
//  Rib Side Works (RSW). Stand-alone: no includes, so each kit is one file.
//
//  Three diagrams from the c.1920 C.M.& St.P. Car Diagrams book (MPL, via Greg), 300 dpi crops,
//  read 2 Dec 2026 (notes/Motor cars - 1912 GE diagrams P-32 to P-34.md):
//    P-32  5901-5903  GE type PE-70-B15, Schenectady Dec 1912, Wason body - rear side door, 15 windows
//    P-33  5904-5905  GE type GE-69-B15, Nov-Dec 1912, ex CM&PS 300-301 - centre side door with oval lights, no rear door
//    P-34  5906       as P-32, long engine room; FOOS 6-cyl diesel fitted Sept/Oct 1927 (first diesel motor car in N. America)
//  Diagram figures: 53'-7" truck centres, 60'-0" outer axles, 71'-11 7/8" over couplers (P-33 70'-8"),
//  motor truck 6'-10" wb, trailer 6'-0" wb, 33" wheels (P-34 motor truck 36"), 10'-4 1/2" wide body,
//  12'-7 5/8" rail to roof, 14'-7 1/16" overall (bell / roof gear).
//  Positions are measured off the side elevations, scaled from the truck centres (2.33-2.35 px/in);
//  where the diagram's figures and its drawing disagree (P-34 rooms) the figures win.
//  The far side is assumed the same as the side drawn (no far-side photo or drawing yet). ESTIMATES are marked EST.
//  G: wheels, bearings, axle rod and couplers are the G fleet hardware (see "G running gear" below).
//
//  Coordinates (prototype INCHES inside, scaled to mm at the end):
//    x = 0 at the REAR (trailer / passenger) end of the body, x = LEN at the tip of the pointed ENGINE end
//    y = 0 on the centre line, z = 0 at the rail top.
// =====================================================================

// ---------------- choose ----------------
VARIANT   = "P33";      // "P32" (5901-5903) | "P33" (5904-5905, ex CM&PS 300-301) | "P34" (5906, oil-electric)
CAR_NO    = "5904";     // number shown on the sides and the rear end
SCALE     = 87.1;         // 29 = G (1:29), 48 = O (1:48), 87.1 = HO
PART      = "assembly"; // assembly | body | roof | floor | sideframe_motor | sideframe_trailer | bolster_motor | bolster_trailer | wheel (G) | wheel_motor (G, P34) | joint_test | truck_motor | truck_trailer
SECTION   = 0;          // 0 = whole part; 1..n = one print section of body / roof / floor
LETTERING = SCALE < 60; // raised lettering (off for HO - use decals)
LETTERBOARD = "CHICAGO MILWAUKEE & ST. PAUL";   // diagrams; P-33 was "...& PUGET SOUND" as CM&PS 300-301
SHOW_WHEELS = true;     // assembly view only
PRINT_ORIENT = false;   // true: each print part turned to its printing position (floor upside down, sideframes inner face down)
$with_letters = true;   // the renderer turns this off and asks for the lettering on its own

// ---------------- scale ----------------
K       = 25.4 / SCALE;                         // mm per prototype inch
function mm(v) = v / K;                         // model mm -> prototype inches
WALL    = mm(SCALE < 35 ? 2.0 : (SCALE < 60 ? 1.6 : 1.0));
CLR     = mm(0.2);                              // fit clearance
RAISE   = max(0.75, mm(0.4));                   // raised detail
DR      = WALL * 0.45;                          // door recess depth
FLOOR_T = max(6, mm(3.0));
P33 = VARIANT == "P33";
P34 = VARIANT == "P34";
// print sections: cut positions in feet, clear of windows, doors and the roof hood
CUTS_FT = SCALE < 35 ? (P33 ? [15.25, 32.35, 50.0] : P34 ? [16.43, 37.5, 52.0] : [16.35, 36.25, 51.0])
        : (SCALE < 60 ? (P33 ? [32.35] : [36.25]) : []);

// ---------------- G running gear: the same hardware as the G fleet (common/mr_config.scad) ----------------
HW = SCALE < 35;
B2B_MM = 40.5; WW_MM = 6.5; FLT_MM = 1.5; FLH_MM = 2.0; AXLE_MM = 3.0; SFC_MM = 0.8;
BRG = [3, 7, 3, 8.1, 0.8]; BFIT = 0.10;
CPL_BOX_MM = [30, 15, 8]; CPL_SCREW_MM = 1.8;

// ---------------- body sizes ----------------
FT    = 12;
function X(f) = f * FT;                    // diagram feet from the rear end -> inches (no stretch on these cars)
LEN   = P33 ? 833 : 854;                   // body, rear end sheet to nose tip (P-32/34 71'-2", P-33 69'-5", measured)
HALF  = 62.25;                             // 10'-4 1/2" over the body sides (end views)
SILL  = 44;            // bottom of the side sill above the rail (measured)
EAVE  = 127;           // 10'-7" rail to eave (end view 10'-6 3/4")
RTOP  = 151.6;         // 12'-7 5/8" rail to roof (end view)
NOSE_D  = 21;          // depth of the pointed end in plan - EST from the end and side views
NOSE_HW = 30;          // half width of the flat nose front (5'-0" on the end view)
HOOD_L  = 36;          // roof curves down over the last 3 ft to the nose (side view)
TC_REAR = P33 ? 86 : 108;       // trailer truck centre from the rear end (7'-2" / 9'-0", measured)
TC_CAB  = TC_REAR + 643;        // 53'-7" truck centres
WB_TRAILER = 72;       // 6'-0" (P-32 table reads 5'-0", drawing 6'-0")
WB_MOTOR   = 82;       // 6'-10"
WHEEL_D    = 33;
WHEEL_MOTOR_D = P34 ? 36 : 33;  // P-34 motor truck 36" wheels (diagram)
TRUCK_TOP  = 38;       // truck centre plate top above the rail - EST
COUPLER_Z  = 34.25;    // 2'-10 1/4" (P-34 nose view)
COUPLER_REAR = P33 ? 15 : 9;   // end sheet to coupler face (from the over-couplers figure)
COUPLER_CAB  = 2;              // coupler face just ahead of the nose tip, over the pilot

// ---------------- per-variant layout ----------------
// side openings: [x0_ft, x1_ft, z0_in, z1_in, kind]   kind: "w" window (through, round top), "d" door (recessed panel),
//   "o" oval light (through), "a" arched opening, glazed
WZ0 = 80; WZ1 = 118;   // passenger window sill / top (measured; belt rail 2'-8" over the side sill)
function pair(x0, x1) = [[x0, (x0 + x1) / 2 - 0.08, WZ0, WZ1, "w"], [(x0 + x1) / 2 + 0.08, x1, WZ0, WZ1, "w"]];
function lights3(x0, x1) = let(w = (x1 - x0 - 0.5) / 3) [for (i = [0:2]) [x0 + 0.25 + i * w + 0.05, x0 + 0.25 + (i + 1) * w - 0.05, 86, 119, "w"]];
ENGINE_P32 = [[60.5, 62.7, 86, 121, "w"], [63.0, 64.8, 86, 121, "a"], [65.4, 66.9, 52, 122, "d"], [67.3, 69.6, 86, 121, "w"]];
SIDE_P32 = concat(
    [[1.14, 3.88, 46, 120, "d"], [1.55, 3.45, 92, 117, "w"]],                    // rear side door with its light
    [for (p = [[6.06, 11.0], [11.7, 15.9], [16.8, 21.0], [21.8, 25.9], [26.6, 30.9], [31.6, 35.9], [36.6, 40.8]]) each pair(p[0], p[1])],
    [[41.3, 43.3, WZ0, WZ1, "w"]],                                               // smoking room ends here (15 windows)
    [[54.6, 58.3, 50, 121, "d"]], lights3(54.6, 58.3),                        // baggage door with three tall lights
    ENGINE_P32);
SIDE_P33 = concat(
    [[0.2, 1.6, WZ0, WZ1, "w"]],
    [for (p = [[1.9, 4.9], [5.8, 10.0], [10.8, 14.9], [15.6, 19.6], [20.4, 24.8]]) each pair(p[0], p[1])],
    [[25.6, 27.3, 86, 116, "o"], [27.7, 30.1, 46, 122, "d"], [28.1, 29.7, 92, 119, "w"], [30.3, 31.9, 86, 116, "o"]],   // centre door between oval lights
    pair(32.8, 37.0), [[37.7, 39.8, WZ0, WZ1, "w"]],
    [[52.1, 55.4, 50, 121, "d"]], lights3(52.1, 55.4),
    [[58.4, 60.5, 86, 121, "w"], [61.4, 63.2, 86, 121, "a"], [63.5, 65.0, 52, 122, "d"], [65.4, 67.6, 86, 121, "w"]]);
SIDE_P34 = concat(
    [[1.14, 4.07, 46, 120, "d"], [1.6, 3.6, 92, 117, "w"]],
    [for (p = [[6.04, 11.07], [11.86, 16.04], [16.82, 21.22], [22.0, 25.96], [26.64, 30.93], [31.6, 36.1]]) each pair(p[0], p[1])],
    [[39.25, 42.95, 50, 121, "d"]], lights3(39.25, 42.95),   // 35'-2 1/8" past the rear door (figure)
    [[61.8, 63.6, 86, 121, "w"], [63.9, 65.6, 86, 121, "a"], [65.8, 67.2, 52, 122, "d"], [67.5, 69.6, 86, 121, "w"]]);  // engine door 22'-10 3/8" on
SIDE = P33 ? SIDE_P33 : P34 ? SIDE_P34 : SIDE_P32;
function side_of(s) = SIDE;    // both sides the same - EST (TDQ: far side)

// roof gear: cooling hood [x0_ft, x1_ft, w_in, top_z]; stack [x_ft, top_z]; torpedo vents [x_ft]
HOOD    = P33 ? [50.4, 61.1, 76, 164] : P34 ? [53.9, 65.1, 76, 164] : [53.7, 65.0, 76, 164];
STACK   = [HOOD[1] + 0.9, 165];
VENTS_FT = P33 ? [3.6, 13.2, 22.5, 25.3, 33.9, 44.8] : [11.1, 18.8, 26.2, 32.4, 35.0, 38.2];
// underframe: truss rods under each side, queen posts [x_ft]; truss low point above the rail (measured 18-20 in)
QPOSTS  = P33 ? [20.3, 37.0] : [29.9, 42.0];
TRUSS_Z = 20;
TRUSS_Y = HALF - 9;
// steps [x0_ft, x1_ft] under the side doors (both sides): rear / centre door, baggage door, engine-room door
STEPS = [for (o = SIDE) if (o[4] == "d") [o[0], o[1]]];
// equipment [x0_ft, x1_ft, y0_in, y1_in, z0_in, kind] - all EST (no underframe drawing)
EQUIP = [[P33 ? 41.0 : 44.5, P33 ? 46.0 : 49.5, 20, 40, 22, "tank"],    // air reservoirs
         [P33 ? 33.5 : 33.0, P33 ? 37.0 : 37.0, 18, 46, 24, "box"],      // battery boxes
         [P33 ? 47.0 : 50.0, P33 ? 50.5 : 53.5, -30, 30, 26, "tank"]];   // fuel tank across the car

// paint (preview / renders) - 1912-1927: Pullman green with gold lettering and a black roof, as the heavyweights (TDQ-525);
// the 1931 photo of 5902 at Tacoma shows a dark body with light letterboard lettering - colours EST, B&W photos only
C_BODY   = "#2E3B2C";
C_MAROON = C_BODY;      // no band: the renderer's "maroon" group is painted body green
BAND_Z   = 118;
C_ROOF   = "#1E1E1E";
C_UNDER  = "#1A1A1A";
C_TRUCK  = "#1A1A1A";
C_GLASS  = "#9FB6C3";
C_LETTER = "#C9A54E";

// =====================================================================
//  2D shapes
// =====================================================================
module prof2d(o = 0) {   // section (y, z): straight sides, elliptical arched roof
    offset(delta = -o) union() {
        translate([-HALF, SILL]) square([2 * HALF, EAVE - SILL]);
        translate([0, EAVE]) scale([HALF, RTOP - EAVE]) circle(1, $fn = 96);
    }
}
// plan (x, y): square rear end, pointed "wind-splitter" engine end with a 5'-0" flat front, small corner radii
module plan2d() offset(r = 2, $fn = 16) offset(delta = -2) hull() {
    translate([-60, -HALF]) square([LEN - NOSE_D + 60, 2 * HALF]);
    translate([LEN - 1, -NOSE_HW]) square([1, 2 * NOSE_HW]);
}
module plan_prism(o = 0) translate([0, 0, -40]) linear_extrude(400) offset(delta = -o) plan2d();
// side view (x, z) limit: the roof curves down over the nose to just above the eave
function hood_z(x) = let(t = (x - (LEN - HOOD_L)) / HOOD_L) t <= 0 ? 400 : EAVE + 4 + (RTOP - EAVE - 4) * sqrt(max(0, 1 - t * t));
module hood_prism(o = 0) rotate([90, 0, 0]) translate([0, 0, -200]) linear_extrude(400)
    polygon(concat([[-100, -100]], [for (i = [0:24]) let(x = LEN - HOOD_L + i * HOOD_L / 24) [x - (i == 0 ? 0 : o * 0.6), min(400, hood_z(x)) - o]],
                   [[LEN + 50, EAVE + 4 - o], [LEN + 50, -100]]));
module hood_cap(o) union() { translate([-200, -200, -100]) cube([LEN - HOOD_L + 200, 400, 600]); hood_prism(o); }
module inner2d() { union() { prof2d(WALL); translate([-HALF + WALL, 0]) square([2 * (HALF - WALL), SILL + WALL + 1]); } }   // open bottom: the floor fits up inside
module along(x0, x1) { translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(x1 - x0) children(); }
// y of the outside of the body side at station x (the nose tapers)
function side_y(x) = x <= LEN - NOSE_D ? HALF : HALF - (HALF - NOSE_HW) * (x - (LEN - NOSE_D)) / NOSE_D;

// =====================================================================
//  side openings and details
// =====================================================================
module at_side(s) { if (s > 0) children(); else mirror([0, 1, 0]) children(); }
module arch_cube(x0, x1, y0, dy, z0, z1, arched) {   // opening; arched = rounded top corners (diagrams: square sash, round corners)
    w = x1 - x0; r = min(w / 2, 6);
    hull() {
        translate([x0, y0, z0]) cube([w, dy, max(0.1, z1 - z0 - (arched ? r : 0))]);
        if (arched) for (xc = [x0 + r, x1 - r]) translate([xc, y0, z1 - r]) rotate([-90, 0, 0]) cylinder(r = r, h = dy, $fn = 24);
    }
}
module side_cuts() {
    for (s = [-1, 1]) at_side(s) for (o = side_of(s)) {
        x0 = X(o[0]); x1 = X(o[1]);
        if (o[4] == "w" || o[4] == "a")
            arch_cube(x0, x1, HALF - WALL - 2, WALL + 4, o[2], o[3], (x1 - x0) < 40);
        else if (o[4] == "o")
            translate([(x0 + x1) / 2, HALF - WALL - 2, (o[2] + o[3]) / 2]) scale([(x1 - x0) / 2, 1, (o[3] - o[2]) / 2]) rotate([-90, 0, 0]) cylinder(r = 1, h = WALL + 4, $fn = 32);
        else
            arch_cube(x0, x1, HALF - DR, DR + 2, o[2], o[3], false);
    }
    // nose: one window in each angled panel (side views), the front window with the headlight in it (end views)
    for (s = [-1, 1]) scale([1, s, 1]) nose_panel() translate([0, -WALL - 2, 0]) arch_cube(0.22 * nose_l(), 0.78 * nose_l(), 0, WALL + 4, 86, 121, true);
    translate([LEN - WALL - 3, -20, 88]) rotate([90, 0, 90]) linear_extrude(WALL + 6) hull() { square([40, 18]); translate([20, 18]) scale([20, 14]) circle(1, $fn = 40); }
}
function nose_l() = sqrt(pow(NOSE_D, 2) + pow(HALF - NOSE_HW, 2));
module nose_panel() {   // local frame on the +y angled nose panel: x along the panel, y outward normal, z up
    a = atan2(-(HALF - NOSE_HW), NOSE_D);
    translate([LEN - NOSE_D, HALF, 0]) rotate([0, 0, a]) children();
}
module side_adds() {
    for (s = [-1, 1]) at_side(s) {
        for (o = side_of(s)) {
            x0 = X(o[0]); x1 = X(o[1]);
            if (o[4] == "d" && (x1 - x0) > 30)     // centre post of a two-leaf door
                translate([(x0 + x1) / 2 - 0.75, HALF - DR - 0.1, o[2]]) cube([1.5, DR, o[3] - o[2]]);
            if (o[4] == "d") for (z = [o[2] + 8, o[2] + 26]) translate([x0 + 3, HALF - DR - 0.1, z]) cube([x1 - x0 - 6, DR + RAISE * 0.3, 1.2]);   // lower door panels
        }
        // belt rail under the windows and letterboard moulding (cut at doors), drip rail at the eave
        for (z = [[WZ0 - 3, WZ0], [WZ1 + 0.5, WZ1 + 2.5]]) difference() {
            translate([3, HALF - 0.1, z[0]]) cube([LEN - NOSE_D - 3, RAISE, z[1] - z[0]]);
            for (o = side_of(s)) if (o[2] < z[1] && o[3] > z[0] && o[4] == "d") translate([X(o[0]) - 1, HALF - 2, z[0] - 1]) cube([(o[1] - o[0]) * FT + 2, RAISE + 4, z[1] - z[0] + 2]);
        }
        translate([0, HALF - 0.1, EAVE - 2.5]) cube([LEN - NOSE_D, RAISE, 2]);
        // grab irons beside the side doors
        for (o = side_of(s)) if (o[4] == "d") for (xg = [X(o[0]) - 2.5, X(o[1]) + 1]) translate([xg, HALF - 0.1, 60]) cube([1.5, RAISE + 1, 50]);
    }
}
module letters() if (LETTERING) {
    end_number();
    for (s = [-1, 1]) {
        ry = s > 0 ? 180 : 0;
        // letterboard, spread over the passenger rooms (diagrams)
        translate([X(P33 ? 22.0 : 26.0), s * (HALF - 0.1), (WZ1 + 2.5 + EAVE - 2.5) / 2]) rotate([90, 0, ry]) linear_extrude(RAISE)
            text(LETTERBOARD, size = 7, spacing = 1.75, font = "Liberation Serif:style=Bold", halign = "center", valign = "center");
        // car number low on the engine-room side (P-33 diagram "301"; P-32 shows a figure there) - size EST
        translate([X(P33 ? 66.0 : 68.3), s * (HALF - 0.1), 64]) rotate([90, 0, ry]) linear_extrude(RAISE)
            text(CAR_NO, size = 5, font = "Liberation Serif:style=Bold", halign = "center", valign = "center");
    }
}
module end_number() if (LETTERING) translate([-RAISE + 0.01, 0, 66]) rotate([90, 0, -90]) linear_extrude(RAISE)
    text(CAR_NO, size = 5, font = "Liberation Serif:style=Bold", halign = "center", valign = "center");   // below the rear windows (P-33 end view)

// =====================================================================
//  ends
// =====================================================================
module end_cuts() {
    // rear end (x = 0): P-32 / P-34 end door with a light and one window each side; P-33 three windows, no door
    if (P33) for (y = [-36, 0, 36]) translate([-2, y - 12, WZ0]) rotate([90, 0, 90]) linear_extrude(WALL + 4) hull() { square([24, 26]); translate([12, 26]) circle(12, $fn = 32); }
    else {
        translate([-2, -14, 50]) cube([DR + 2, 28, 80]);
        translate([-2, -10, 96]) cube([WALL + 4, 20, 26]);
        for (y = [-42, 42]) translate([-2, y - 11, WZ0]) rotate([90, 0, 90]) linear_extrude(WALL + 4) hull() { square([22, 26]); translate([11, 26]) circle(11, $fn = 32); }
    }
}
module headlight() {   // added after the window cuts: it stands in front of the front window on a bracket from the sill
    translate([LEN + 1, 0, 106]) rotate([0, 90, 0]) difference() { cylinder(d = 16, h = 11, $fn = 32); translate([0, 0, 8]) cylinder(d = 12, h = 5, $fn = 32); }
    translate([LEN - 2, -2, 80]) cube([8, 4, 21]);
}
module end_adds() {
    // headlight in the front window (end views; 1931 photo shows it at window-top height), number box under it - EST
    translate([LEN - 1, -24, 84]) cube([1 + RAISE, 48, 2]);                                           // sill under the front window
    if (!P33) for (y = [-50, 50]) translate([-RAISE, y - 0.75, 56]) cube([RAISE, 1.5, 60]);          // end grab irons
}

// =====================================================================
//  roof equipment (on the roof part)
// =====================================================================
function roof_z(y) = EAVE + (RTOP - EAVE) * sqrt(max(0, 1 - pow(y / HALF, 2)));
module roof_gear() {
    h = HOOD; x0 = X(h[0]); x1 = X(h[1]);
    // cooling / radiator hood over the engine room, with a cornice at its foot (diagrams)
    translate([x0, -h[2] / 2, RTOP - 8]) cube([x1 - x0, h[2], h[3] - RTOP + 8]);
    translate([x0 - 2, -h[2] / 2 - 2, RTOP - 2]) cube([x1 - x0 + 4, h[2] + 4, 3]);
    // muffler and fittings on top of the hood - EST
    translate([x0 + 18, 0, h[3]]) rotate([0, 90, 0]) cylinder(d = 10, h = 40, $fn = 24);
    for (dx = [0.55, 0.8]) translate([x0 + dx * (x1 - x0), 0, h[3] - 1]) scale([1, 1, 0.5]) sphere(d = 12, $fn = 20);
    translate([x0 + 0.42 * (x1 - x0), 14, h[3]]) cylinder(d = 2.5, h = 10, $fn = 12);                // whistle
    // exhaust stack just ahead of the hood
    translate([X(STACK[0]), 0, RTOP - 4]) { cylinder(d = 9, h = STACK[1] - RTOP + 2, $fn = 24); translate([0, 0, STACK[1] - RTOP]) cylinder(d = 12, h = 3, $fn = 24); }
    // bell on a bracket at the nose (diagrams, about 14'-7" to the top)
    translate([LEN - 16, 0, hood_z(LEN - 16) - 3]) { cylinder(d = 3, h = 12, $fn = 12); translate([0, 0, 10]) cylinder(d1 = 12, d2 = 5, h = 10, $fn = 24); }
    // torpedo vents along the passenger roof
    for (x = VENTS_FT) translate([X(x), 0, RTOP - 3]) { cylinder(d = 7, h = 6, $fn = 20); translate([-5, 0, 6]) rotate([0, 90, 0]) scale([0.6, 1, 1]) cylinder(d = 9, h = 10, $fn = 20); }
}

// =====================================================================
//  body shell and roof (split at the eave)
// =====================================================================
module outer_solid() intersection() { along(0, LEN + 10) prof2d(0); plan_prism(0); hood_cap(0); }
module inner_solid() intersection() { along(WALL, LEN + 10) inner2d(); plan_prism(WALL); hood_cap(WALL); }
module shell_full() {
    difference() {
        union() { outer_solid(); side_adds(); end_adds(); if ($with_letters) letters(); }
        inner_solid();
        side_cuts(); end_cuts();
    }
    intersection() { headlight(); translate([0, -200, -10]) cube([LEN + 40, 400, EAVE + 10]); }
}
LIP = mm(4);
module lip_ring(t) { difference() { prof2d(WALL + CLR); prof2d(WALL + CLR + t); } }
module band_region() translate([-30, -HALF - 30, BAND_Z]) cube([LEN + 30, 2 * HALF + 60, EAVE - BAND_Z + 0.01]);
module body_part() {
    intersection() { shell_full(); translate([-20, -HALF - 20, 0]) cube([LEN + 40, 2 * HALF + 40, EAVE]); }
}
module roof_part() {
    difference() {
        union() {
            intersection() { shell_full(); translate([-20, -HALF - 20, EAVE]) cube([LEN + 40, 2 * HALF + 40, 100]); }
            roof_gear();
            // locating lip that drops inside the body walls (stops short of the nose taper)
            intersection() { along(WALL + CLR, LEN - NOSE_D - 2) lip_ring(WALL * 0.8); translate([-1, -HALF, EAVE - LIP]) cube([LEN + 2, 2 * HALF, LIP + 0.01]); }
        }
        intersection() { inner_solid(); translate([-20, -HALF, EAVE + 0.01]) cube([LEN + 40, 2 * HALF, 100]); }
    }
    // flange just above the eave that ties the lip to the roof wall (without it the lip is a loose strip)
    intersection() {
        along(WALL + CLR, LEN - NOSE_D - 2) difference() { prof2d(WALL * 0.5); prof2d(WALL + CLR + WALL * 0.8); }
        translate([-1, -HALF, EAVE - 0.01]) cube([LEN + 2, 2 * HALF, max(1.5, mm(1.2))]);
    }
}
SPLICE = mm(10);
// The band sticks out past the cut with a fit clearance inside the next section's walls; behind the cut it is
// thickened out into its own wall for half a band length, so it prints as part of its section (not a loose strip).
module splice_ring(xc) union() {
    along(xc - 0.01, xc + SPLICE) lip_ring(WALL * 0.8);
    along(xc - SPLICE / 2, xc + 0.01) difference() { prof2d(WALL * 0.5); prof2d(WALL + CLR + WALL * 0.8); }
}
module splice(xc, part) {
    if (part == "body") intersection() {
        splice_ring(xc);
        translate([xc - SPLICE, -HALF, SILL + FLOOR_T + 2]) cube([2 * SPLICE + 2, 2 * HALF, EAVE - LIP - SILL - FLOOR_T - 4]);
    }
    if (part == "roof") intersection() {
        splice_ring(xc);
        translate([xc - SPLICE, -HALF, EAVE + 0.5]) cube([2 * SPLICE + 2, 2 * HALF, 100]);
    }
}

// =====================================================================
//  floor, underframe, truss rods and equipment (one part with the body bolsters and coupler boxes)
// =====================================================================
FW = HALF - WALL - CLR;
module rod(a, b, d) hull() { translate(a) sphere(d = d, $fn = 10); translate(b) sphere(d = d, $fn = 10); }
module floor_part() {
    difference() {
        union() {
            intersection() { translate([WALL + CLR, -FW, SILL]) cube([LEN - 2 * WALL - 2 * CLR, 2 * FW, FLOOR_T]); plan_prism(WALL + CLR); }
            translate([0, -12, SILL - 10]) cube([LEN - NOSE_D, 24, 10]);                      // centre sill
            for (s = [-1, 1]) translate([0, s > 0 ? HALF - 6 : -HALF, SILL - 6]) cube([LEN - NOSE_D, 6, 6]);   // side sills (fish-belly look comes from the truss)
            for (x = [TC_REAR, TC_CAB]) translate([x - 15, -40, TRUCK_TOP]) cube([30, 80, SILL - TRUCK_TOP + 1]);   // body bolsters
            // truss rods with queen posts, both sides (diagrams)
            tr = max(1.5, mm(1.2));
            for (s = [-1, 1]) {
                p = [[TC_REAR + 20, s * TRUSS_Y, SILL - 3], [X(QPOSTS[0]), s * TRUSS_Y, TRUSS_Z], [X(QPOSTS[1]), s * TRUSS_Y, TRUSS_Z], [TC_CAB - 30, s * TRUSS_Y, SILL - 3]];
                for (i = [0:2]) rod(p[i], p[i + 1], tr);
                for (q = QPOSTS) translate([X(q) - 1.5, s * TRUSS_Y - 1.5, TRUSS_Z]) cube([3, 3, SILL - TRUSS_Z]);
            }
            for (q = QPOSTS) translate([X(q) - 1.5, -TRUSS_Y, SILL - 5]) cube([3, 2 * TRUSS_Y, 3]);    // needle beams
            for (e = EQUIP) for (s = (e[2] > 0 ? [-1, 1] : [1])) {
                x0 = X(e[0]); x1 = X(e[1]);
                if (e[5] == "box") translate([x0, s > 0 ? e[2] : -e[3], e[4]]) cube([x1 - x0, e[3] - e[2], SILL - e[4] + 1]);
                if (e[5] == "tank") {
                    d = min(e[3] - e[2], 2 * (SILL - e[4]));
                    translate([x0, s * (e[2] + e[3]) / 2, SILL - d / 2 - 1]) rotate([0, 90, 0]) cylinder(d = d, h = x1 - x0, $fn = 32);
                    for (xs = [x0 + 6, x1 - 8]) translate([xs, s * (e[2] + e[3]) / 2 - 1, SILL - d / 2]) cube([2, 2, d / 2 + 1]);
                }
            }
            // couplers: G = pads for the fleet's G gearbox; O / HO = draft-gear boxes
            if (HW) for (x0 = [0, LEN - NOSE_D - mm(CPL_BOX_MM[0] + 2) + 12])
                translate([x0, -mm(CPL_BOX_MM[1] / 2 + 2), COUPLER_Z + mm(CPL_BOX_MM[2] / 2)]) cube([mm(CPL_BOX_MM[0] + 2), mm(CPL_BOX_MM[1] + 4), SILL - COUPLER_Z - mm(CPL_BOX_MM[2] / 2) + 1]);
            else {
                translate([0, -8, COUPLER_Z - 6]) cube([30, 16, SILL - COUPLER_Z + 7]);
                translate([LEN - NOSE_D - 18, -8, COUPLER_Z - 6]) cube([30, 16, SILL - COUPLER_Z + 7]);
            }
            // side-door steps, both sides
            for (s = [-1, 1]) for (st = STEPS)
                translate([X(st[0]) + 2, s > 0 ? HALF - 14 : -HALF, 14]) difference() {
                    cube([(st[1] - st[0]) * FT - 4, 14, SILL - 14 + 1]);
                    for (z = [-1, 14]) translate([2, s > 0 ? 3 : -1, z + 3]) cube([(st[1] - st[0]) * FT - 8, 12, 11]);
                }
            pilot();
        }
        for (x = [TC_REAR, TC_CAB]) translate([x, 0, TRUCK_TOP - 1]) cylinder(d = mm(SCALE < 60 ? 2.6 : 1.8), h = 40, $fn = 16);   // truck screw
        if (HW) for (x = [mm(CPL_BOX_MM[0] / 2), LEN - NOSE_D + 12 - mm(CPL_BOX_MM[0] / 2 + 2)])
            translate([x, 0, COUPLER_Z]) cylinder(d = mm(CPL_SCREW_MM), h = 30, $fn = 16);
        else for (x = [0, LEN - NOSE_D - 18]) translate([x - 1, -4.5, COUPLER_Z - 3]) cube([32, 9, 7]);
    }
}
module pilot() {   // slatted pilot sloping forward under the nose (diagrams), coupler through it
    translate([LEN - NOSE_D, 0, 0]) difference() {
        hull() { translate([0, -46, 34]) cube([2, 92, 10]); translate([NOSE_D + 4, -26, 5]) cube([1, 52, 2]); }
        for (y = [-42 : 6 : 42]) translate([3, y - 1.5, 8]) cube([NOSE_D + 4, 3, 28]);
        translate([-1, HW ? -mm(9) : -6, COUPLER_Z - (HW ? mm(6) : 5)]) cube([NOSE_D + 10, HW ? mm(18) : 12, HW ? mm(12) : 10]);
    }
}

// =====================================================================
//  trucks (EST: equalized frame; no truck drawing). 2 sideframes + 1 bolster per truck;
//  G uses the fleet hardware (bearing pockets on the sideframe inner face), O / HO a plain axle hole.
// =====================================================================
YI   = HW ? mm(B2B_MM / 2 + WW_MM + 1 + SFC_MM) : 32.6;
SF_T = HW ? mm(4.5) : 5;
JB_T = HW ? mm(BRG[4] + BRG[2] + 1.2 + 1.8) : 6;
PEG  = mm(SCALE < 60 ? 3.0 : 2.0);
module sideframe(wb, wd = WHEEL_D) {
    difference() {
        union() {
            translate([-wb / 2 - 16, 0, wd / 2 + 11.5]) cube([wb + 32, SF_T, 5]);
            for (x = [-wb / 2, wb / 2]) translate([x - 7, 0, wd / 2 - 6.5]) cube([14, JB_T, 15]);
            hull() for (x = [-wb / 2 + 7, wb / 2 - 7]) translate([x - 1, 0, wd / 2 - 8.5]) cube([2, SF_T, 3]);
            for (x = [-wb / 2 + 10, wb / 2 - 10]) translate([x - 2, 0, wd / 2 - 6.5]) cube([4, SF_T, 19]);
            translate([-10, 0, wd / 2 - 2.5]) cube([20, SF_T, 15]);
        }
        for (x = [-wb / 2, wb / 2]) translate([x, -0.01, wd / 2]) rotate([-90, 0, 0]) {
            if (HW) {
                cylinder(d = mm(BRG[3] + BFIT + 0.2), h = mm(BRG[4]) + 0.01, $fn = 48);
                cylinder(d = mm(BRG[1] + BFIT), h = mm(BRG[4] + BRG[2]) + 0.01, $fn = 48);
                cylinder(d = mm(BRG[0] + 1.0), h = mm(BRG[4] + BRG[2] + 1.2), $fn = 20);
            } else cylinder(d = mm(SCALE < 60 ? 3.25 : 2.1), h = JB_T - mm(0.8), $fn = 20);
        }
        translate([-PEG / 2 - CLR, -0.01, wd / 2 + 12.5 - PEG / 2 - CLR]) cube([PEG + 2 * CLR, SF_T * 0.75, PEG + 2 * CLR]);
    }
}
module bolster(wb, motor, wd = WHEEL_D) {
    yb = YI - CLR;
    difference() {
        union() {
            translate([-8, -yb, wd / 2 + 7.5]) cube([16, 2 * yb, TRUCK_TOP - wd / 2 - 7.5 - 1]);
            translate([0, 0, TRUCK_TOP - 1.01]) cylinder(d = 16, h = 1, $fn = 32);
            for (s = [-1, 1]) translate([-PEG / 2, s > 0 ? yb - 0.01 : -yb - SF_T * 0.7 + 0.01, wd / 2 + 12.5 - PEG / 2]) cube([PEG, SF_T * 0.7, PEG]);
            if (motor) {
                ym = HW ? mm(B2B_MM / 2 - 2.5) : 18;
                for (x = [-wb / 2 + 5, wb / 2 - 23]) translate([x, -ym, 12]) cube([18, 2 * ym, 14]);
                translate([-wb / 2 + 5, -6, 22]) cube([wb - 10, 12, 4]);
            }
        }
        translate([0, 0, 10]) cylinder(d = mm(SCALE < 60 ? 3.2 : 2.2), h = 40, $fn = 16);
    }
}
module truck(wb, motor) {
    wd = motor ? WHEEL_MOTOR_D : WHEEL_D;
    color(C_TRUCK) {
        for (s = [-1, 1]) scale([1, s, 1]) translate([0, YI, 0]) sideframe(wb, wd);
        bolster(wb, motor, wd);
    }
}
module wheel_mm(wd = WHEEL_D) {
    R = wd * K / 2; rb = AXLE_MM * 0.97 / 2; hub = AXLE_MM / 2 + 3.5;
    rotate_extrude($fn = 96) polygon([
        [rb, 0], [R + FLH_MM, 0], [R + FLH_MM, FLT_MM * 0.5], [R + 0.3, FLT_MM + 0.3],
        [R, FLT_MM + 0.8], [R - (WW_MM - FLT_MM) * 0.05, WW_MM], [R - 2.2, WW_MM],
        [R - 2.2, WW_MM * 0.55], [hub, WW_MM * 0.55], [hub, WW_MM + 1.0], [rb, WW_MM + 1.0]]);
}
module glass_all() {
    for (s = [-1, 1]) at_side(s) for (o = side_of(s)) if (o[4] == "w" || o[4] == "a" || o[4] == "o")
        translate([X(o[0]), HALF - WALL - 0.3, o[2]]) cube([(o[1] - o[0]) * FT, 0.3, o[3] - o[2]]);
    for (s = [-1, 1]) scale([1, s, 1]) nose_panel() translate([0.22 * nose_l(), -WALL * 0.6, 86]) cube([0.56 * nose_l(), 0.3, 35]);
    translate([LEN - WALL * 0.7 - 2, -20, 88]) cube([0.3, 40, 30]);
    translate([LEN + 9.2, 0, 106]) rotate([0, 90, 0]) cylinder(d = 12, h = 0.5, $fn = 32);   // headlight lens
}
module couplers_visual() {
    translate([-COUPLER_REAR, -4, COUPLER_Z - 4]) cube([COUPLER_REAR + 2, 8, 8]);
    translate([LEN - NOSE_D, -4, COUPLER_Z - 4]) cube([NOSE_D + COUPLER_CAB, 8, 8]);
}
module wheels_all() {
    for (t = [[TC_REAR, WB_TRAILER, WHEEL_D], [TC_CAB, WB_MOTOR, WHEEL_MOTOR_D]]) for (x = [-t[1] / 2, t[1] / 2]) translate([t[0] + x, 0, t[2] / 2]) {
        if (HW) {
            rotate([90, 0, 0]) cylinder(d = mm(AXLE_MM), h = 2 * YI + 2 * mm(BRG[2]), center = true, $fn = 16);
            for (s = [-1, 1]) scale([1, s, 1]) translate([0, mm(B2B_MM / 2), 0]) rotate([-90, 0, 0]) scale([1 / K, 1 / K, 1 / K]) wheel_mm(t[2]);
        } else rotate([90, 0, 0]) {
            cylinder(d = 6, h = 64, center = true, $fn = 16);
            for (s = [-1, 1]) translate([0, 0, s * 28.25]) cylinder(d = t[2], h = 5, center = true, $fn = 40);
        }
    }
}

// =====================================================================
//  interface for the RSW Blender scripts (render_car.py, make_glb.py): sizes in model mm, one coloured
//  group per module. Inch names are LEN / RTOP so they do not clash with the renderer's mm L / TOP.
// =====================================================================
function ft(f) = f * 304.8 / SCALE;
L = LEN * K;  W = 2 * HALF * K;  TOP = 176 * K;  RAIL_TOP = 0;  GAUGE = 56.5 * K;
PAINT_SCHEME = "MILW";  BODY_COLOR = C_BODY;  PAINT_BODY = C_BODY;  PAINT_END = C_BODY;
MILW_ORANGE = C_BODY;  MILW_MAROON = C_MAROON;  MILW_UPPER_COLOR = C_BODY;  ROOF_COLOR = C_ROOF;  FLOOR_COLOR = C_UNDER;
INTERIOR_COLOR = "#7A3B2E";  PAINT_TRUCK = C_TRUCK;  PAINT_LETTER = C_LETTER;  PAINT_LETTER_LOW = C_LETTER;
RIM_SILVER = "#B8B8B8";  STEP_COLOR = C_UNDER;  MILW_3 = false;  N_BODY = 1;  INTERIOR = false;
INSERT_LIST = [];  TRUCK_CENTERS_FT = [];  TRUCK_AXLES = 2;  TRUCK_WHEELBASE_FT = 6.5;  T_ZC = 0;
module mr_body_full()   { scale([K, K, K]) let($with_letters = false) body_part(); }
module mr_cp_ends()     { }
module mr_body_section(i, a, mode) {   // one green body: "milw_maroon" (the band region) is painted body green too
    scale([K, K, K]) let($with_letters = false) {
        if (mode == "milw_orange") difference() { body_part(); band_region(); }
        if (mode == "milw_maroon") intersection() { body_part(); band_region(); }
    }
}
module mr_roof_full()   { scale([K, K, K]) let($with_letters = false) roof_part(); }
module mr_floor_full()  { scale([K, K, K]) { floor_part(); translate([TC_REAR, 0, 0]) truck(WB_TRAILER, false); translate([TC_CAB, 0, 0]) truck(WB_MOTOR, true); wheels_all(); } }
module mr_railing() { }  module mr_interior_full() { }  module mr_step_boxes() { }  module mr_equipment() { }
module mr_truck_model(a, b, c, d) { }  module mr_wheelset() { }  function mr_axles(a, b) = [];
module mr_coupler_visual() { scale([K, K, K]) couplers_visual(); }
module mr_at_window(a, b) { }  module mr_win_insert(a, b) { }
module mr_skytop_glass() { scale([K, K, K]) glass_all(); }
module mr_lettering()   { scale([K, K, K]) letters(); }
module mr_extra_text(n = 0) { }
module mr_track(len)    { for (s = [-1, 1]) translate([-len / 2, s * GAUGE / 2 - 1.5 * 29 / SCALE, -8 * 29 / SCALE]) cube([len, 3 * 29 / SCALE, 8 * 29 / SCALE]); }

// =====================================================================
//  sections and output
// =====================================================================
CUTS = concat([-30], [for (c = CUTS_FT) X(c)], [LEN + 60]);
NSEC = len(CUTS) - 1;
$sec = SECTION;
module sectioned(part) {
    if ($sec == 0) children();
    else {
        a = CUTS[$sec - 1]; b = CUTS[$sec];
        intersection() { children(); translate([a, -200, -50]) cube([b - a, 400, 400]); }
        if ($sec < NSEC && part != "floor") splice(b, part);
        if (part == "floor" && $sec < NSEC)
            intersection() { children(); translate([b, -FW, SILL + 0.01]) cube([SPLICE, 2 * FW, FLOOR_T / 2]); }
    }
}
module floor_sectioned() {
    difference() {
        sectioned("floor") floor_part();
        if ($sec > 1) translate([CUTS[$sec - 1] - 0.01, -200, SILL - 0.01]) cube([SPLICE + 0.02 + CLR, 400, FLOOR_T / 2 + 0.01]);
    }
}

module assembly() {
    color(C_BODY) body_part();
    color(C_ROOF) roof_part();
    color(C_UNDER) floor_part();
    translate([TC_REAR, 0, 0]) truck(WB_TRAILER, false);
    translate([TC_CAB, 0, 0]) truck(WB_MOTOR, true);
    if (SHOW_WHEELS) color("#555") wheels_all();
    color(C_GLASS) glass_all();
    color("#333") couplers_visual();
    if ($with_letters) color(C_LETTER) letters();
}

scale([K, K, K]) {
    if (PART == "assembly") let($with_letters = false) assembly();
    if (PART == "body")  sectioned("body") body_part();
    if (PART == "roof")  sectioned("roof") roof_part();
    if (PART == "floor") { if (PRINT_ORIENT) rotate([180, 0, 0]) floor_sectioned(); else floor_sectioned(); }
    if (PART == "truck_motor")   truck(WB_MOTOR, true);
    if (PART == "truck_trailer") truck(WB_TRAILER, false);
    if (PART == "sideframe_motor")   rotate([PRINT_ORIENT ? 90 : 0, 0, 0]) sideframe(WB_MOTOR, WHEEL_MOTOR_D);
    if (PART == "sideframe_trailer") rotate([PRINT_ORIENT ? 90 : 0, 0, 0]) sideframe(WB_TRAILER, WHEEL_D);
    if (PART == "bolster_motor")   bolster(WB_MOTOR, true, WHEEL_MOTOR_D);
    if (PART == "bolster_trailer") bolster(WB_TRAILER, false, WHEEL_D);
    if (PART == "joint_test" && NSEC > 1) {
        c = CUTS[1]; w = mm(25);
        let($sec = 1) intersection() { sectioned("body") body_part(); translate([c - w, -200, -50]) cube([w + SPLICE + 1, 400, 400]); }
        translate([0, 2 * HALF + 20, 0]) let($sec = 2) intersection() { sectioned("body") body_part(); translate([c - 1, -200, -50]) cube([w + 1, 400, 400]); }
    }
}
if (PART == "assembly" && $with_letters) scale([K, K, K]) color(C_LETTER) letters();
if (PART == "wheel" && HW) wheel_mm(WHEEL_D);              // G: print 4 (trailer truck), flange face down
if (PART == "wheel_motor" && HW) wheel_mm(WHEEL_MOTOR_D);  // G: print 4 (motor truck; 36 in on P-34)
echo(str("RSW GE motor car ", VARIANT, " ", CAR_NO, " 1:", SCALE, " body ", LEN * K, " mm, over couplers ",
         (LEN + COUPLER_REAR + COUPLER_CAB) * K, " mm, print sections ", NSEC));
