// KIT FILE - Motor car 5901 (Milwaukee Shops, June 1948, EMD 12-567-A 1,000 hp, baggage, "bulldog" nose) - HO scale 1-87
// Written by make_motorcars1948.py from MR1948_MotorCar_lib.scad; edit the library, not this file.
// =====================================================================
//  MR1948_MotorCar_lib.scad  -  Milwaukee Road streamlined motor cars 5900 and 5901 ("bulldogs"), 1948
//  Rib Side Works (RSW). Stand-alone: no includes, so each kit is one file.  Car code MC-07.
//
//  Built by Milwaukee Shops, 5900 May 1948 and 5901 June 1948 (Don's Depot; MR 2014-3 roster): a baggage car body
//  with a diesel (freight-cab "bulldog") front end, one EMD 12-567-A, 1,000 hp, carried a fireman (Scribbins p72).
//  NO DIAGRAM YET (asked Greg / MPL). Every size here is measured off photos (Scribbins 1990 pp72-73, 77;
//  Milwaukee Railroader 2014-3 p19) by solving the perspective of the two 3/4 views; the solution puts the
//  baggage door at 6'-1" wide, a check on the method. ESTIMATES are marked EST.
//    body 81'-6" nose tip to rear end sheet (EST, +/- 5 ft), 10'-0" wide, 14'-0" rail to roof (EST)
//    front truck: three-axle power truck, 11'-6" wb (EST); rear truck: six-wheel passenger truck, 11'-0" wb (EST)
//    wheels 36 in (EST); truck centres 54'-5" (EST)
//  The two sides differ (photos): side_of(s), s = -1 the side seen with the cab to the RIGHT (MR p19 top),
//  s = +1 the side seen with the cab to the LEFT (Scribbins p73, p77).
//
//  Coordinates (prototype INCHES inside, scaled to mm at the end):
//    x = 0 at the REAR (baggage) end of the body, x = LEN at the nose tip;  y = 0 centre line;  z = 0 rail top.
// =====================================================================

// ---------------- choose ----------------
VARIANT   = "1948";     // "1948" as built (orange, maroon and gray - EST until a colour photo is found)
CAR_NO    = "5901";     // 5900 | 5901
SCALE     = 87.1;         // 29 = G (1:29), 48 = O (1:48), 87.1 = HO
PART      = "assembly"; // assembly | body | roof | floor | sideframe_motor | sideframe_trailer | bolster_motor | bolster_trailer | wheel (G) | wheel_blind (G) | joint_test | truck_motor | truck_trailer
SECTION   = 0;          // 0 = whole part (OrangeStorm Giga); 1..n = one print section of body / roof / floor (Bambu P1S)
LETTERING = SCALE < 60; // raised lettering, stripes and porthole rims (off for HO - use decals)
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
// print sections: cut positions in feet, clear of doors, windows, portholes and body bolsters.
// G: 131 / 152 / 152 / 234 / 185 mm (the 41.5-63.9 ft stretch has openings on one side or the other all the way: 234 mm still fits the P1S bed)
CUTS_FT = SCALE < 35 ? [12.5, 27.0, 41.5, 63.9] : (SCALE < 60 ? [27.0, 63.9] : [41.5]);

// ---------------- G running gear: the same hardware as the G fleet (common/mr_config.scad) ----------------
// printed wheels pressed on 3 mm brass rod, F683ZZ flanged ball bearings (3 x 7 x 3, flange 8.1 x 0.8) in the
// journal boxes, 40.5 mm back-to-back, G coupler gearbox 30 x 15 x 8 mm on an M2 / 2-56 screw.
// Six-wheel trucks: the middle wheels are BLIND (no flange), as on many prototype six-wheel trucks, so the
// trucks take G curves without side play; same 3 mm rod for all six axles (ROD_MM below).
HW = SCALE < 35;
B2B_MM = 40.5; WW_MM = 6.5; FLT_MM = 1.5; FLH_MM = 2.0; AXLE_MM = 3.0; SFC_MM = 0.8;
BRG = [3, 7, 3, 8.1, 0.8]; BFIT = 0.10;
CPL_BOX_MM = [30, 15, 8]; CPL_SCREW_MM = 1.8;
BLIND_CENTER = true;

// ---------------- body sizes (all EST from photos - TDQ-700) ----------------
FT    = 12;
function X(f) = f * FT;     // feet from the rear end -> inches (kept as a function so a diagram stretch can go in later, as in the 1928 library)
LEN   = 81.5 * FT;          // rear end sheet to nose tip (EST)
HALF  = 60;                 // 10'-0" wide (EST)
SILL  = 46;                 // bottom of the body side above the rail (clears the six-wheel truck bolsters - EST)
EAVE  = 150;                // top of the side / start of the roof (EST)
RTOP  = 168;                // 14'-0" rail to roof (EST)
RN    = 28;                 // nose corner radius in plan (Tom 12/03 "Thomas the tank engine": tighter corners, wider flat front - MR p19)
// cab tumblehome (MR p19, p73): above the number board the cab sides lean in toward the windshield
TUMBLE_Z  = 134;            // lean starts above this height
TUMBLE_R  = 0.35;           // inches in per inch up (about 12 in at the roof)
TUMBLE_X0 = 67.8;           // full width behind this (ft, just behind the cab door)
TUMBLE_X1 = 71.5;           // full lean ahead of this (ft)
// nose and cab in side elevation (EST, nose photo p73):
CAB_X   = LEN - 7.0 * FT;   // roof ends, windshield starts down
WS_X    = LEN - 4.5 * FT;   // windshield base / hood starts
HOOD_Z  = 140;              // hood top at the windshield
NOSE_Z  = 134;              // hood top at the front edge
FACE_Z  = 66;               // bottom of the nose face (anticlimber below)
TC_REAR = X(11.0);          // rear truck centre (EST; the photo fit gave 14.6 ft, too long for a six-wheel truck)
TC_CAB  = X(65.4);          // front (power) truck centre, just ahead of the cab door (photos)
WB_TRAILER = 132;           // 11'-0" six-wheel passenger truck - EST
WB_MOTOR   = 138;           // 11'-6" three-axle power truck - EST (photo, p19)
NAX        = 3;             // axles per truck
WHEEL_D    = 36;            // EST
TRUCK_TOP  = 44;            // centre plate top above the rail: the bolster crosses ABOVE the middle wheels (EST)
COUPLER_Z  = 34.5;
COUPLER_REAR = 14;          // end sheet to coupler face - EST
COUPLER_CAB  = 18;          // nose tip to coupler face - EST

// ---------------- sides ----------------
// openings: [x0_ft, x1_ft, z0_in, z1_in, kind]  kind: "w" window (through), "d" door (recessed panel), "p" porthole (oval, through)
// s = +1, cab-LEFT side (Scribbins p73 1948, p77 Ripon 1957): positions from the perspective fit, x from the rear end.
SIDE_L = [
    [13.9, 20.0, 50, 140, "d"],                                   // baggage door, 6'-1" (fit)
    [41.9, 44.7, 128, 148, "w"], [44.8, 47.6, 128, 148, "w"],     // engine-room windows (upper row)
    [47.8, 49.6, 52, 138, "d"],                                   // engine-room door (ladder below)
    [50.0, 52.0, 128, 148, "w"], [52.05, 54.05, 128, 148, "w"], [54.1, 56.1, 128, 148, "w"], [56.15, 58.1, 128, 148, "w"],
    [60.1, 62.9, 128, 148, "w"],
    [52.3, 0, 116, 0, "p"], [55.9, 0, 116, 0, "p"], [61.3, 0, 116, 0, "p"],   // portholes: NOT evenly spaced on this side (both photos)
    [66.0, 67.6, 52, 146, "d"], [66.15, 67.45, 120, 140, "w"],    // cab door with its window
    [68.1, 71.1, 118, 146, "w"]];                                 // cab side window
// s = -1, cab-RIGHT side (MR 2014-3 p19 top, c1948): near broadside, positions scaled from the cab door (EST)
SIDE_R = [
    [13.9, 20.0, 50, 140, "d"],                                   // baggage door - assumed opposite the other (no photo of this end)
    [48.5, 49.55, 128, 148, "w"], [49.6, 50.65, 128, 148, "w"], [50.7, 51.7, 128, 148, "w"],
    [51.8, 53.2, 52, 138, "d"],                                   // engine-room door (ladder below)
    [53.0, 54.2, 128, 148, "w"], [54.25, 55.45, 128, 148, "w"], [55.5, 56.7, 128, 148, "w"], [56.75, 57.95, 128, 148, "w"], [58.0, 59.2, 128, 148, "w"],
    [61.0, 62.3, 128, 148, "w"], [62.4, 63.7, 128, 148, "w"],
    [54.8, 0, 116, 0, "p"], [57.45, 0, 116, 0, "p"], [60.1, 0, 116, 0, "p"],  // portholes evenly spaced on this side (photo)
    [66.0, 67.6, 52, 146, "d"], [66.15, 67.45, 120, 140, "w"],
    [68.1, 71.1, 118, 146, "w"]];
function side_of(s) = s > 0 ? SIDE_L : SIDE_R;
PORT_W = 22; PORT_H = 26;            // porthole, vertical oval (EST: the two views agree only for an oval about 0.83 wide/high)
STRIPE_Z = [110.5, 115.5, 120.5];    // three aluminium stripes through the portholes, back from the number board (photos)
STRIPE_X1 = 72.5;                    // stripes start at the side number board
function stripe_x0(s) = (s > 0 ? 52.3 : 54.8) - 1.6;
NUMBOARD = [72.6, 76.0, 121, 133];   // side number board [x0_ft, x1_ft, z0, z1] (photos)
LADDER_X = [[66.0, 67.6], [47.8, 49.6], [51.8, 53.2]];   // grab-iron pairs beside the cab door and engine doors

// roof gear (EST from p73, p77, p19): exhaust stack, radiator shutters both sides of the crown, heater stack, horn
EXHAUST  = [51.0, 14, 14];           // [x_ft, dia, height]
RADIATOR = [53.0, 62.0, 18, 5];      // [x0_ft, x1_ft, width each side, height]
HEATER   = [34.7, 8, 10];            // small stack over the baggage room (p73)
// underframe equipment: [x0_ft, x1_ft, y0_in, y1_in, z0_in, kind]  ("box" both sides when y0 > 0; "tank" both sides)
EQUIP = [[50.4, 57.0, -36, 36, 22, "box"],    // fuel tank (p19, p73)
         [40.0, 47.0, 22, 38, 26, "tank"],    // main reservoirs - EST
         [21.4, 28.9, 20, 50, 24, "box"]];    // battery boxes (p73)

// paint (preview / renders) - 1948 as built, from the black-and-white photos only (TDQ-701):
// orange body, maroon band below the portholes and maroon skirt, gray roof, aluminium stripes, porthole rims and lettering.
C_BODY   = "#FF870F";   // fleet MILW_ORANGE
C_MAROON = "#741C1F";   // fleet MILW_MAROON
// bands from the tones in MR 2014-3 p19 (12/03): orange top with the windows and portholes; maroon band under the
// portholes; light gray band (the nose lettering sits in it); maroon lower band; orange skirt; light headlight column
MAROON_BANDS = [[52, 63], [87, 101]];
GRAY_BANDS   = [[63, 87]];
C_GRAY   = "#C3C6C8";   // light gray - EST
C_ROOF   = "#A6AAAD";   // roof, lighter than first tried (photos) - EST
C_UNDER  = "#1A1A1A";
C_TRUCK  = "#1A1A1A";
C_GLASS  = "#9FB6C3";
C_LETTER = "#C9CED3";   // aluminium - EST

// =====================================================================
//  2D shapes
// =====================================================================
module prof2d(o = 0) {   // cross-section (y, z)
    offset(delta = -o) union() {
        translate([-HALF, SILL]) square([2 * HALF, EAVE - SILL]);
        translate([0, EAVE]) scale([HALF, RTOP - EAVE]) circle(1, $fn = 96);
    }
}
// plan (x, y): square rear end, round-cornered nose
module plan2d() hull() { translate([-60, -HALF]) square([LEN - RN + 60, 2 * HALF]); for (s = [-1, 1]) translate([LEN - RN, s * (HALF - RN)]) circle(RN, $fn = 72); }
module plan_prism(o = 0) translate([0, 0, -40]) linear_extrude(400) offset(r = -o) plan2d();
// side elevation (x, z): roof to the cab, sloped windshield, hood, rounded nose face
module elev2d() polygon(concat(
    [[-60, -20], [LEN + 1, -20], [LEN + 1, FACE_Z - 6], [LEN, FACE_Z - 6]],
    [for (a = [0 : 10 : 90]) [LEN - 14 + 14 * cos(a), NOSE_Z - 14 + 14 * sin(a)]],   // rounded top front edge, r 14 in
    [[WS_X, HOOD_Z], [CAB_X, RTOP - 4], [CAB_X - 18, RTOP + 60], [-60, RTOP + 60]]));
module elev_prism(o = 0) rotate([90, 0, 0]) linear_extrude(400, center = true) offset(delta = -o) elev2d();
module inner2d() { union() { prof2d(WALL); translate([-HALF + WALL, 0]) square([2 * (HALF - WALL), SILL + WALL + 1]); } }   // open bottom: the floor fits up inside
module along(x0, x1) { translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(x1 - x0) children(); }
module at_side(s) { if (s > 0) children(); else mirror([0, 1, 0]) children(); }

// =====================================================================
//  side openings and details
// =====================================================================
module porthole_cut(o, grow = 0) translate([X(o[0]), 0, o[2]]) scale([(PORT_W + grow) / 2, 1, (PORT_H + grow) / 2]) rotate([-90, 0, 0]) cylinder(r = 1, h = 1, $fn = 48);
module side_cuts() {
    for (s = [-1, 1]) at_side(s) for (o = side_of(s)) {
        if (o[4] == "w") translate([X(o[0]), HALF - WALL - 16, o[2]]) cube([X(o[1] - o[0]), WALL + 20, o[3] - o[2]]);
        if (o[4] == "d") translate([X(o[0]), HALF - DR, o[2]]) cube([X(o[1] - o[0]), DR + 6, o[3] - o[2]]);
        if (o[4] == "p") translate([0, HALF - WALL - 2, 0]) scale([1, WALL + 6, 1]) porthole_cut(o);
    }
}
module side_adds() {
    for (s = [-1, 1]) at_side(s) {
        translate([X(NUMBOARD[0]), HALF - 0.1, NUMBOARD[2]]) cube([X(NUMBOARD[1] - NUMBOARD[0]), 2.2, NUMBOARD[3] - NUMBOARD[2]]);   // number board
        translate([0, HALF - 0.1, EAVE - 2.5]) cube([X(TUMBLE_X0), RAISE, 2]);                                                              // drip rail
        for (lx = LADDER_X) if (!(s < 0 && lx[0] == 47.8) && !(s > 0 && lx[0] == 51.8))                                             // grab irons beside the doors
            for (x = [X(lx[0]) - 3, X(lx[1]) + 1.5]) translate([x, HALF - 0.1, 56]) difference() { cube([1.5, 3, 78]); translate([-0.1, -0.1, 2]) cube([1.7, 1.8, 74]); }
    }
    // anticlimber band round the nose
    intersection() { difference() { plan_prism(-2.5); plan_prism(0.5); translate([-100, -200, -10]) cube([LEN - RN - 12 + 100, 400, 400]); } translate([0, -200, FACE_Z - 6]) cube([LEN + 10, 400, 6]); }
    // headlight column on the nose face, two headlights with rings (photos)
    translate([LEN - 3, -11, FACE_Z]) cube([5.5, 22, NOSE_Z - 8 - FACE_Z]);
    for (h = [[126, 20, 26], [93, 16, 22]]) translate([LEN + 2.4, 0, h[0]]) rotate([0, 90, 0]) difference() { cylinder(d = h[2], h = 2.5, $fn = 40); translate([0, 0, 1]) cylinder(d = h[1], h = 3, $fn = 40); }
    // front number boxes on the nose cheeks (photos)
    for (s = [-1, 1]) translate([LEN - RN * 0.42, s * (HALF - RN * 0.42), 116]) rotate([0, 0, s * 45]) translate([-1, -8, 0]) cube([3, 16, 8]);
}
module letters() if (LETTERING) {
    for (s = [-1, 1]) at_side(s) {
        // aluminium stripes and porthole rims
        for (z = STRIPE_Z) difference() {
            translate([X(stripe_x0(s)), HALF - 0.1, z - 0.75]) cube([X(STRIPE_X1 - stripe_x0(s)), RAISE, 1.5]);
            for (o = side_of(s)) if (o[4] == "p") translate([0, HALF - 3, 0]) scale([1, 8, 1]) porthole_cut(o, 3);
            for (o = side_of(s)) if (o[4] == "d" && o[0] > 40) translate([X(o[0]) - 1, HALF - 3, z - 2]) cube([X(o[1] - o[0]) + 2, 8, 4]);
        }
        for (o = side_of(s)) if (o[4] == "p") translate([0, HALF - 0.1, 0]) scale([1, RAISE, 1]) difference() { porthole_cut(o, 4); translate([0, -0.5, 0]) scale([1, 2, 1]) porthole_cut(o); }
    }
    for (s = [-1, 1]) {
        ry = s > 0 ? 180 : 0;
        // number on the side board
        translate([X((NUMBOARD[0] + NUMBOARD[1]) / 2), s * (HALF + 2.0), (NUMBOARD[2] + NUMBOARD[3]) / 2]) rotate([90, 0, ry]) linear_extrude(RAISE)
            text(CAR_NO, size = 7, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
        // THE MILWAUKEE ROAD low on the cab side and nose cheek (photos), and high on the baggage section (p73, 1948)
        translate([X(74.0), s * (HALF - 0.1), 75]) rotate([90, 0, ry]) linear_extrude(RAISE)
            text("THE MILWAUKEE ROAD", size = 6, spacing = 1.15, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
        translate([X(31.0), s * (HALF - 0.1), 134]) rotate([90, 0, ry]) linear_extrude(RAISE)
            text("THE MILWAUKEE ROAD", size = 6, spacing = 1.4, font = "Liberation Serif:style=Bold", halign = "center", valign = "center");
    }
    // number in the cheek boxes
    for (s = [-1, 1]) translate([LEN - RN * 0.42, s * (HALF - RN * 0.42), 120]) rotate([0, 0, s * 45]) translate([2, 0, 0]) rotate([90, 0, 90]) linear_extrude(RAISE)
        text(CAR_NO, size = 4.5, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
}

// =====================================================================
//  ends
// =====================================================================
WS_LOW  = HOOD_Z + 2.5;      // glass comes down to the top of the nose bulge
WS_HIGH = RTOP - 7;          // under the roof brow
WS_POST = 4;                 // centre post width
WS_REAR = [CAB_X - 20, CAB_X - 3];   // raked rear edge on the side: x at the top, x at the bottom (top further back, photos)
module ws_region() rotate([90, 0, 0]) linear_extrude(400, center = true)
    polygon([[WS_REAR[0], WS_HIGH], [WS_X + 30, WS_HIGH], [WS_X + 30, WS_LOW], [WS_REAR[1], WS_LOW]]);
module ws_cut() difference() { ws_region(); translate([CAB_X - 40, -WS_POST / 2, 0]) cube([LEN, WS_POST, 400]); }
module outer_at(o) intersection() { along(-1, LEN + 1) prof2d(o); plan_prism(o); elev_prism(o); tumble_prism(o); }
module end_cuts() {
    // windshield: two big wrap-round panes (Tom 12/03, photos p73 / MR p19): split only by a thin centre post over the
    // headlight column, each running out to the cab corner and round onto the side, ending in a raked edge
    ws_cut();
    // rear end: end door with a light
    translate([-2, -14, 50]) cube([DR + 2, 28, 88]);
    translate([-2, -10, 104]) cube([WALL + 4, 20, 26]);
}
module end_adds() {
    for (y = [-44, 44]) translate([-RAISE, y - 0.75, 60]) cube([RAISE, 1.5, 70]);   // end grab irons
    translate([-6, -30, 52]) difference() { cube([6, 60, 92]); translate([-1, 3, 3]) cube([8, 54, 86]); }   // diaphragm frame
}

// =====================================================================
//  roof equipment (on the roof part)
// =====================================================================
function roof_z(y) = EAVE + (RTOP - EAVE) * sqrt(max(0, 1 - pow(y / HALF, 2)));
module roof_gear() {
    // exhaust stack
    translate([X(EXHAUST[0]), 0, RTOP - 4]) { cylinder(d = EXHAUST[1], h = EXHAUST[2] + 4, $fn = 28); translate([0, 0, EXHAUST[2] + 2]) cylinder(d = EXHAUST[1] + 3, h = 2, $fn = 28); }
    // radiator shutters each side of the crown (dark louvred areas in the photos)
    r = RADIATOR; rl = X(r[1] - r[0]);
    for (s = [-1, 1]) translate([X(r[0]), s > 0 ? 6 : -6 - r[2], roof_z(6 + r[2] / 2) - 3]) difference() {
        cube([rl, r[2], r[3] + 3]);
        for (x = [3 : 4 : rl - 3]) translate([x, -1, 3 + 1.2]) cube([1.8, r[2] + 2, r[3]]);
    }
    for (x = [X(r[0]) + 40, X(r[1]) - 40]) translate([x, 0, RTOP - 2]) cylinder(d = 30, h = 3, $fn = 40);   // fan rings
    // heater stack over the baggage room
    translate([X(HEATER[0]), 0, RTOP - 4]) cylinder(d = HEATER[1], h = HEATER[2] + 4, $fn = 20);
    // roof vents along the baggage room - EST
    for (x = [6, 12, 18, 24, 30, 40]) translate([X(x), 0, RTOP - 3]) { cylinder(d = 9, h = 6, $fn = 20); translate([0, 0, 5]) cylinder(d = 13, h = 2.5, $fn = 20); }
    // air horn on the cab roof, front left (photos), and a second chime - EST
    translate([CAB_X - 20, 14, RTOP - 3]) { cylinder(d = 3, h = 8, $fn = 12); translate([0, 0, 7]) rotate([0, 90, 0]) cylinder(d1 = 3, d2 = 9, h = 16, $fn = 20); }
    translate([CAB_X - 44, -10, RTOP - 3]) { cylinder(d = 2.5, h = 6, $fn = 12); translate([0, 0, 5]) rotate([0, 90, 0]) cylinder(d1 = 2, d2 = 5, h = 10, $fn = 16); }
}

// =====================================================================
//  body shell and roof (split at the eave)
// =====================================================================
module tumble2d(o) let (w = HALF - o + 0.01, d = TUMBLE_R * (RTOP + 60 - TUMBLE_Z))
    polygon([[-w, -60], [w, -60], [w, TUMBLE_Z], [w - d, RTOP + 60], [-(w - d), RTOP + 60], [-w, TUMBLE_Z]]);
module tumble_prism(o = 0) union() {
    translate([-100, -300, -100]) cube([X(TUMBLE_X0) + 100.01, 600, 500]);
    hull() { along(X(TUMBLE_X0), X(TUMBLE_X0) + 0.01) translate([-300, -100]) square([600, 500]); along(X(TUMBLE_X1), X(TUMBLE_X1) + 0.01) tumble2d(o); }
    along(X(TUMBLE_X1), LEN + 60) tumble2d(o);
}
module outer() intersection() { along(-1, LEN + 1) prof2d(0); plan_prism(0); elev_prism(0); tumble_prism(0); }
module inner() intersection() { along(WALL, LEN + 1) inner2d(); plan_prism(WALL); elev_prism(WALL); tumble_prism(WALL); }
module shell_full() {
    difference() {
        union() { outer(); side_adds(); end_adds(); if ($with_letters) letters(); }
        inner();
        side_cuts(); end_cuts();
    }
}
LIP = mm(4);
module lip_ring(t) { difference() { prof2d(WALL + CLR); prof2d(WALL + CLR + t); } }
module band_region(bands = MAROON_BANDS) for (b = bands) translate([-30, -HALF - 30, b[0]]) cube([LEN + 60, 2 * HALF + 60, b[1] - b[0]]);
module gray_region() { band_region(GRAY_BANDS); translate([LEN - 3.5, -12, FACE_Z]) cube([12, 24, NOSE_Z]); }   // + headlight column
module maroon_region() difference() { band_region(MAROON_BANDS); gray_region(); }
module body_part() {
    intersection() { shell_full(); translate([-20, -HALF - 20, 0]) cube([LEN + 40, 2 * HALF + 40, EAVE]); }
}
module roof_part() {
    difference() {
        union() {
            intersection() { shell_full(); translate([-20, -HALF - 20, EAVE]) cube([LEN + 40, 2 * HALF + 40, 100]); }
            roof_gear();
            // locating lip that drops inside the body walls
            intersection() { along(WALL + CLR, X(TUMBLE_X0) - 6) lip_ring(WALL * 0.8); translate([-1, -HALF, EAVE - LIP]) cube([LEN + 2, 2 * HALF, LIP + 0.01]); }
        }
        intersection() { along(WALL, LEN + 1) intersection() { prof2d(WALL); translate([-HALF, EAVE + 0.01]) square([2 * HALF, 100]); } plan_prism(WALL); elev_prism(WALL); }
    }
}
SPLICE = mm(10);
module splice(xc, part) {
    if (part == "body") intersection() {
        along(xc - 0.01, xc + SPLICE) lip_ring(WALL * 0.8);
        translate([xc - 1, -HALF, SILL + FLOOR_T + 2]) cube([SPLICE + 2, 2 * HALF, EAVE - LIP - SILL - FLOOR_T - 4]);
    }
    if (part == "roof") intersection() {
        along(xc - 0.01, xc + SPLICE) lip_ring(WALL * 0.8);
        translate([xc - 1, -HALF, EAVE + 0.5]) cube([SPLICE + 2, 2 * HALF, 100]);
    }
}

// =====================================================================
//  floor, underframe, pilot and equipment (one part with the body bolsters and coupler boxes)
// =====================================================================
FW = HALF - WALL - CLR;
module floor_part() {
    difference() {
        union() {
            intersection() { translate([WALL + CLR, -FW, SILL]) cube([LEN - 2 * WALL - 2 * CLR, 2 * FW, FLOOR_T]); plan_prism(WALL + CLR); elev_prism(WALL + CLR); }
            translate([0, -12, SILL - 8]) cube([LEN - 30, 24, 8]);                                   // centre sill
            for (x = [TC_REAR, TC_CAB]) translate([x - 15, -40, TRUCK_TOP]) cube([30, 80, SILL - TRUCK_TOP + 1]);   // body bolsters
            for (e = EQUIP) for (s = (e[2] > 0 ? [-1, 1] : [1])) {
                x0 = X(e[0]); x1 = X(e[1]);
                if (e[5] == "box") translate([x0, s > 0 ? e[2] : -e[3], e[4]]) cube([x1 - x0, e[3] - e[2], SILL - e[4] + 1]);
                if (e[5] == "tank") {
                    d = e[3] - e[2];
                    translate([x0, s * (e[2] + d / 2), SILL - d / 2 - 1]) rotate([0, 90, 0]) cylinder(d = d, h = x1 - x0, $fn = 32);
                    for (xs = [x0 + 6, x1 - 8]) translate([xs, s * (e[2] + d / 2) - 1, SILL - d / 2]) cube([2, 2, d / 2 + 1]);
                }
            }
            // couplers: G = pads for the fleet's G gearbox; O / HO = draft-gear boxes
            if (HW) for (x0 = [0, LEN - mm(CPL_BOX_MM[0] + 2) - 4])
                translate([x0, -mm(CPL_BOX_MM[1] / 2 + 2), COUPLER_Z + mm(CPL_BOX_MM[2] / 2)]) cube([mm(CPL_BOX_MM[0] + 2), mm(CPL_BOX_MM[1] + 4), SILL - COUPLER_Z - mm(CPL_BOX_MM[2] / 2) + 1]);
            else {
                translate([0, -8, COUPLER_Z - 6]) cube([30, 16, SILL - COUPLER_Z + 7]);
                translate([LEN - 34, -8, COUPLER_Z - 6]) cube([30, 16, SILL - COUPLER_Z + 7]);
            }
            // steps: cab door, engine-room door (one per side, positions differ), rear end
            for (s = [-1, 1]) for (st = concat([[66.0, 67.6], [0.6, 2.6]], s > 0 ? [[47.8, 49.6]] : [[51.8, 53.2]]))
                translate([X(st[0]) + 1, s > 0 ? HALF - 14 : -HALF, 12]) difference() {
                    cube([X(st[1] - st[0]) - 2, 14, SILL - 12 + 1]);
                    for (z = [-1, 12]) translate([2, s > 0 ? 3 : -1, z + 3]) cube([X(st[1] - st[0]) - 6, 12, 10]);
                }
            pilot();
        }
        for (x = [TC_REAR, TC_CAB]) translate([x, 0, TRUCK_TOP - 1]) cylinder(d = mm(SCALE < 60 ? 2.6 : 1.8), h = 40, $fn = 16);   // truck screw
        if (HW) for (x = [mm(CPL_BOX_MM[0] / 2), LEN - mm(CPL_BOX_MM[0] / 2) - 4])                 // gearbox screw (tap M2 / 2-56)
            translate([x, 0, COUPLER_Z]) cylinder(d = mm(CPL_SCREW_MM), h = 30, $fn = 16);
        else for (x = [0, LEN - 34]) translate([x - 1, -4.5, COUPLER_Z - 3]) cube([32, 9, 7]);
    }
}
// nose pilot (photos): rounded skirt from the anticlimber down to about 4 in above the rail, set back at the bottom,
// footboard notch each side, coupler opening; MU / air hoses as simple bars
module pilot() {
    difference() {
        hull() {
            intersection() { translate([LEN - 9 * FT, -200, SILL - 0.01]) cube([9 * FT, 400, 1]); plan_prism(1); }
            intersection() { translate([LEN - 9 * FT, -200, 4]) cube([9 * FT - 10, 400, 1]); plan_prism(8); }
        }
        translate([LEN - 9 * FT - 1, -HALF + 14, -1]) cube([9 * FT - 30, 2 * HALF - 28, SILL + 2]);   // hollow behind (clears the truck)
        for (s = [-1, 1]) translate([LEN - 40, s > 0 ? HALF - 16 : -HALF - 8, 8]) cube([26, 24, 22]);   // step notch each side
        translate([LEN - 30, HW ? -mm(9) : -7, COUPLER_Z - (HW ? mm(6) : 5)]) cube([60, HW ? mm(18) : 14, HW ? mm(12) : 10]);   // coupler opening
    }
    for (s = [-1, 1]) translate([LEN - 6, s * 18, 30]) rotate([0, 20, 0]) cylinder(d = 2.5, h = 14, $fn = 12);   // hoses
}

// =====================================================================
//  trucks: three-axle equalized frames (EST from photos). Printed as 2 sideframes + 1 bolster per truck.
//  The bolster sits ON the sideframes, above the middle wheels, with a peg down into each frame.
//  G uses the fleet hardware (bearing pockets on the sideframe inner face), O / HO a plain axle hole.
// =====================================================================
YI   = HW ? mm(B2B_MM / 2 + WW_MM + 1 + SFC_MM) : 32.6;     // sideframe inner face from the centre line
SF_T = HW ? mm(4.5) : 5;                                     // side member thickness
JB_T = HW ? mm(BRG[4] + BRG[2] + 1.2 + 1.8) : 6;             // journal box thickness (pocket + 1.8 mm wall)
PEG  = mm(SCALE < 60 ? 3.0 : 2.0);                           // bolster pegs (square, vertical)
SF_TOP = TRUCK_TOP - 6;                                      // top of the side member = underside of the bolster ends
ROD_MM = 2 * (B2B_MM / 2 + WW_MM + 1 + SFC_MM + BRG[4] + BRG[2]) + 0.6;   // 3 mm brass rod length per axle (G)
function axles(wb) = [for (i = [0 : NAX - 1]) -wb / 2 + i * wb / (NAX - 1)];
module sideframe(wb) {   // local: inner face on y = 0, outward +y
    difference() {
        union() {
            translate([-wb / 2 - 16, 0, SF_TOP - 6]) cube([wb + 32, SF_T, 6]);                   // top member
            for (x = axles(wb)) translate([x - 7, 0, 10]) cube([14, JB_T, 15]);                  // journal boxes
            for (x = axles(wb)) translate([x - 2.5, 0, 24]) cube([5, SF_T, SF_TOP - 6 - 24 + 0.01]);   // box pedestals
            for (i = [0 : NAX - 2]) let (a = axles(wb)[i], b = axles(wb)[i + 1]) {
                hull() for (x = [a + 7, b - 7]) translate([x - 1, 0, 8]) cube([2, SF_T, 3]);      // equalizer
                translate([(a + b) / 2 - 4, 0, 10]) cube([8, SF_T, SF_TOP - 6 - 10 + 0.01]);      // spring nest
            }
            translate([-12, 0, SF_TOP - 1]) cube([24, SF_T, 1]);                                  // bolster seat
        }
        for (x = axles(wb)) translate([x, -0.01, WHEEL_D / 2]) rotate([-90, 0, 0]) {
            if (HW) {
                cylinder(d = mm(BRG[3] + BFIT + 0.2), h = mm(BRG[4]) + 0.01, $fn = 48);          // flange counterbore
                cylinder(d = mm(BRG[1] + BFIT), h = mm(BRG[4] + BRG[2]) + 0.01, $fn = 48);       // bearing, press fit
                cylinder(d = mm(BRG[0] + 1.0), h = mm(BRG[4] + BRG[2] + 1.2), $fn = 20);         // relief for the axle tip
            } else cylinder(d = mm(SCALE < 60 ? 3.25 : 2.1), h = JB_T - mm(0.8), $fn = 20);
        }
        translate([-PEG / 2 - CLR, SF_T / 2 - PEG / 2 - CLR, SF_TOP - PEG * 1.2]) cube([PEG + 2 * CLR, PEG + 2 * CLR, PEG * 1.2 + 0.1]);   // peg socket from the top
    }
}
module bolster(wb, motor) {
    yb = YI + SF_T;
    difference() {
        union() {
            translate([-10, -yb, SF_TOP]) cube([20, 2 * yb, TRUCK_TOP - SF_TOP - 1]);
            translate([0, 0, TRUCK_TOP - 1.01]) cylinder(d = 16, h = 1, $fn = 32);              // centre plate
            for (s = [-1, 1]) translate([-PEG / 2, s * (YI + SF_T / 2) - PEG / 2, SF_TOP - PEG]) cube([PEG, PEG, PEG + 0.01]);   // pegs down into the frames
        }
        translate([0, 0, SF_TOP - 1]) cylinder(d = mm(SCALE < 60 ? 3.2 : 2.2), h = 40, $fn = 16);   // pivot screw (clearance)
    }
    if (motor) {   // traction motors on the outer axles (A1A - EST, TDQ-702), hung under the bolster ends inside the wheels
        ym = HW ? mm(B2B_MM / 2 - 2.5) : 18;
        for (x = [axles(wb)[0], axles(wb)[NAX - 1]]) translate([x + (x < 0 ? 4 : -22), -ym, 22]) cube([18, 2 * ym, SF_TOP - 22]);
        translate([axles(wb)[0] + 4, -6, SF_TOP - 4]) cube([wb - 8, 12, 4.01]);   // motor frame bar to the bolster (above the middle axle)
    }
}
module truck(wb, motor) {
    color(C_TRUCK) {
        for (s = [-1, 1]) scale([1, s, 1]) translate([0, YI, 0]) sideframe(wb);
        bolster(wb, motor);
    }
}
// printed wheel (G): flange face at z = 0, same profile as the fleet's mr_wheel; blind = no flange (middle axles)
module wheel_mm(blind = false) {
    R = WHEEL_D * K / 2; rb = AXLE_MM * 0.97 / 2; hub = AXLE_MM / 2 + 3.5;
    rotate_extrude($fn = 96) polygon(blind ? [
        [rb, 0], [R, 0], [R - (WW_MM) * 0.05, WW_MM], [R - 2.2, WW_MM],
        [R - 2.2, WW_MM * 0.55], [hub, WW_MM * 0.55], [hub, WW_MM + 1.0], [rb, WW_MM + 1.0]] : [
        [rb, 0], [R + FLH_MM, 0], [R + FLH_MM, FLT_MM * 0.5], [R + 0.3, FLT_MM + 0.3],
        [R, FLT_MM + 0.8], [R - (WW_MM - FLT_MM) * 0.05, WW_MM], [R - 2.2, WW_MM],
        [R - 2.2, WW_MM * 0.55], [hub, WW_MM * 0.55], [hub, WW_MM + 1.0], [rb, WW_MM + 1.0]]);
}
module glass_all() {
    for (s = [-1, 1]) at_side(s) for (o = side_of(s)) {
        if (o[4] == "w") intersection() { translate([X(o[0]), HALF - WALL - 16, o[2]]) cube([X(o[1] - o[0]), WALL + 16, o[3] - o[2]]); difference() { outer_at(WALL * 0.6 - 0.3); outer_at(WALL * 0.6); } }
        if (o[4] == "p") translate([0, HALF - WALL - 0.3, 0]) scale([1, 0.3, 1]) porthole_cut(o);
    }
    intersection() { ws_cut(); difference() { outer_at(WALL * 0.6 - 0.3); outer_at(WALL * 0.6); } }   // windshield glass, follows the wrap
    translate([WALL, -10, 104]) cube([0.3, 20, 26]);
    for (h = [[126, 20], [93, 16]]) translate([LEN + 3.6, 0, h[0]]) rotate([0, 90, 0]) cylinder(d = h[1], h = 0.5, $fn = 32);   // headlight lenses
}
module couplers_visual() {
    translate([-COUPLER_REAR, -4, COUPLER_Z - 4]) cube([COUPLER_REAR + 2, 8, 8]);
    translate([LEN - 20, -4, COUPLER_Z - 4]) cube([COUPLER_CAB + 20, 8, 8]);
}
module wheels_all() {
    for (t = [[TC_REAR, WB_TRAILER], [TC_CAB, WB_MOTOR]]) for (i = [0 : NAX - 1]) translate([t[0] + axles(t[1])[i], 0, WHEEL_D / 2]) {
        if (HW) {
            rotate([90, 0, 0]) cylinder(d = mm(AXLE_MM), h = mm(ROD_MM), center = true, $fn = 16);
            for (s = [-1, 1]) scale([1, s, 1]) translate([0, mm(B2B_MM / 2), 0]) rotate([-90, 0, 0]) scale([1 / K, 1 / K, 1 / K]) wheel_mm(BLIND_CENTER && i == 1);
        } else rotate([90, 0, 0]) {
            cylinder(d = 6, h = 64, center = true, $fn = 16);
            for (s = [-1, 1]) translate([0, 0, s * 28.25]) cylinder(d = WHEEL_D, h = 5, center = true, $fn = 40);
        }
    }
}

// =====================================================================
//  interface for the RSW Blender scripts (render_car.py, make_glb.py): sizes in model mm, one coloured
//  group per module. Trucks and wheels come with the floor group (black); glass comes with mr_skytop_glass.
// =====================================================================
function ft(f) = f * 304.8 / SCALE;
L = LEN * K;  W = 2 * HALF * K;  TOP = (RTOP + EXHAUST[2]) * K;  RAIL_TOP = 0;  GAUGE = 56.5 * K;
PAINT_SCHEME = "MILW";  BODY_COLOR = C_BODY;  PAINT_BODY = C_BODY;  PAINT_END = C_BODY;
MILW_ORANGE = C_BODY;  MILW_MAROON = C_MAROON;  MILW_UPPER_COLOR = C_GRAY;  ROOF_COLOR = C_ROOF;  FLOOR_COLOR = C_UNDER;
INTERIOR_COLOR = "#7A3B2E";  PAINT_TRUCK = C_TRUCK;  PAINT_LETTER = C_LETTER;  PAINT_LETTER_LOW = C_LETTER;
RIM_SILVER = "#B8B8B8";  STEP_COLOR = C_UNDER;  MILW_3 = true;  N_BODY = 1;  INTERIOR = false;
INSERT_LIST = [];  TRUCK_CENTERS_FT = [];  TRUCK_AXLES = 3;  TRUCK_WHEELBASE_FT = 11.25;  T_ZC = 0;
module mr_body_full()   { scale([K, K, K]) let($with_letters = false) body_part(); }
module mr_cp_ends()     { }
module mr_body_section(i, a, mode) {   // MILW scheme: orange body, maroon bands
    scale([K, K, K]) let($with_letters = false) {
        if (mode == "milw_orange") difference() { body_part(); band_region(); gray_region(); }
        if (mode == "milw_maroon") intersection() { body_part(); maroon_region(); }
        if (mode == "milw_upper")  intersection() { body_part(); gray_region(); }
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
module mr_extra_text(n = 0) { }   // all lettering comes with mr_lettering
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
        if (part == "floor" && $sec < NSEC)   // half-lap tongue under the next section's floor
            intersection() { children(); translate([b, -200, SILL]) cube([SPLICE, 400, FLOOR_T / 2]); }
    }
}
module floor_sectioned() {
    difference() {
        sectioned("floor") floor_part();
        if ($sec > 1) translate([CUTS[$sec - 1] - 0.01, -200, SILL - 0.01]) cube([SPLICE + 0.02 + CLR, 400, FLOOR_T / 2 + 0.01]);
    }
}

module assembly() {
    color(C_BODY) difference() { body_part(); band_region(); gray_region(); }
    color(C_MAROON) intersection() { body_part(); maroon_region(); }
    color(C_GRAY) intersection() { body_part(); gray_region(); }
    color(C_ROOF) roof_part();
    color(C_UNDER) floor_part();
    translate([TC_REAR, 0, 0]) truck(WB_TRAILER, false);
    translate([TC_CAB, 0, 0]) truck(WB_MOTOR, true);
    if (SHOW_WHEELS) color("#555") wheels_all();
    color(C_GLASS) glass_all();
    color("#333") couplers_visual();
}

scale([K, K, K]) {
    if (PART == "assembly") assembly();
    if (PART == "body")  sectioned("body") body_part();
    if (PART == "roof")  sectioned("roof") roof_part();
    if (PART == "floor") { if (PRINT_ORIENT) rotate([180, 0, 0]) floor_sectioned(); else floor_sectioned(); }   // print upside down
    if (PART == "truck_motor")   truck(WB_MOTOR, true);
    if (PART == "truck_trailer") truck(WB_TRAILER, false);
    if (PART == "sideframe_motor")   rotate([PRINT_ORIENT ? 90 : 0, 0, 0]) sideframe(WB_MOTOR);     // print 2, inner face down
    if (PART == "sideframe_trailer") rotate([PRINT_ORIENT ? 90 : 0, 0, 0]) sideframe(WB_TRAILER);   // print 2, inner face down
    if (PART == "bolster_motor")   rotate([PRINT_ORIENT ? 180 : 0, 0, 0]) bolster(WB_MOTOR, true);  // print upside down
    if (PART == "bolster_trailer") rotate([PRINT_ORIENT ? 180 : 0, 0, 0]) bolster(WB_TRAILER, false);
    if (PART == "joint_test" && NSEC > 1) {   // the first body joint, 25 mm each side, printed as two pieces
        c = CUTS[1]; w = mm(25);
        let($sec = 1) intersection() { sectioned("body") body_part(); translate([c - w, -200, -50]) cube([w + SPLICE + 1, 400, 400]); }
        translate([0, 2 * HALF + 20, 0]) let($sec = 2) intersection() { sectioned("body") body_part(); translate([c - 1, -200, -50]) cube([w + 1, 400, 400]); }
    }
}
if (PART == "wheel" && HW) wheel_mm();                 // G: print 8 (outer axles), flange face down
if (PART == "wheel_blind" && HW) wheel_mm(true);       // G: print 4 (middle axles)
echo(str("RSW motor car ", VARIANT, " ", CAR_NO, " 1:", SCALE, " body ", LEN * K, " mm, over couplers ",
         (LEN + COUPLER_REAR + COUPLER_CAB) * K, " mm, print sections ", NSEC, HW ? str(", axle rod ", ROD_MM, " mm x 6") : ""));
