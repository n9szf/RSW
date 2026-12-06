// KIT FILE - Motor car 5940 (ex-SP, Pullman / Electro-Motive 1930, baggage-passenger, MILW 1941-1945 - layout EST) - HO scale 1-87
// Written by make_motorcars.py from MR1928_EMC_lib.scad; edit the library, not this file.
// =====================================================================
//  MR1928_EMC_lib.scad  -  C.M.St.P.& P. gas-electric motor cars, Electro-Motive 1928
//  Rib Side Works (RSW). Stand-alone: no includes, so each kit is one file.
//
//  Three diagrams from the C.M.& St.P. Car Diagrams book (MPL, via Greg), 300 dpi reading 1 Dec 2026:
//    P-30  5925-5932  Standard Steel Car / EMC, March 1928 - mail + baggage + engine room
//    P-31  5933-5934  Standard Steel Car / EMC, March 1928 - as P-30, longer engine room, 3 exhaust stacks
//    P-35  5935-5939  Pullman / EMC, April 1928 (diagram: 1927) - 44 passengers + baggage + engine room
//  Ex-Southern Pacific cars (TDQ-713): Pullman lot 6297 / Electro-Motive orders 432-437, March 1930, 73'-6" baggage-passenger,
//  400 hp (Keilty EMC roster). MILW 2nd 5941 = EMC 437, ex-NWP 902, ex-SP 13 (Don's Depot); 5940 = probably ex-SP 6 (wx4).
//  To line cars: 5941 -> X671 23 March 1945, 5940 -> X670 29 Oct 1945 (Milwaukee Railroader 2014-3 p. 12).
//    VARIANT "SP"   = 5940 as a motor car, 1941-1945 - NO PHOTO OR DIAGRAM: side laid out from the X670 photo, all EST
//    VARIANT "X670" = line car X670, from the colour photo (MR 2014-3 p. 18, Wade Stevenson): near side only, perspective-corrected
//  Diagram figures: 54'-9" truck centres, about 75'-1" to 75'-4" over couplers; model stretched to 75'-11" (Keilty, TDQ-677),
//  12'-10" rail to roof, 15'-2" over the radiators, motor truck 7'-7" wb, trailer truck 7'-4" wb, 33" wheels.
//  G: wheels, bearings, axle rod and couplers are the G fleet hardware (see "G running gear" below).
//  Window, door and roof-gear positions are measured off the diagrams (scaled from the truck centres);
//  the other side is assumed the same as the side drawn. ESTIMATES are marked EST.
//
//  Coordinates (prototype INCHES inside, scaled to mm at the end):
//    x = 0 at the REAR (trailer / passenger) end of the body, x = LEN at the CAB (engine) end
//    y = 0 on the centre line, z = 0 at the rail top.
// =====================================================================

// ---------------- choose ----------------
VARIANT   = "SP";      // "P30" | "P31" | "P35" | "LOCO" (Ryan-Harvester / Pullman steam Locomotor 5940-5942, 1929)
                        //   | "SP" (ex-SP Pullman/EMC 1930, 2nd 5940-5941, 1941-45) | "X670" (the same cars as line cars X670-X671, 1945-75)
CAR_NO    = "5940";     // number shown on the sides and the cab end
SCALE     = 87.1;         // 29 = G (1:29), 48 = O (1:48), 87.1 = HO
PART      = "assembly"; // assembly | body | roof | floor | interior (SP) | sideframe_motor | sideframe_trailer | bolster_motor | bolster_trailer | wheel (G) | joint_test | truck_motor | truck_trailer
SECTION   = 0;          // 0 = whole part; 1..n = one print section of body / roof / floor
LETTERING = SCALE < 60; // raised lettering (off for HO - use decals)
LETTERBOARD = "THE MILWAUKEE ROAD";   // photos 1931-1952 (TDQ-680); 1931 also CMStP&P near the cab
RC = (VARIANT == "SP" || VARIANT == "X670") ? 8 : 24;   // cab end corner radius in plan - EMC cars rounded (photos); ex-SP cars flat with small corners (X670 photo) - EST
SHOW_WHEELS = true;     // assembly view only
PRINT_ORIENT = false;   // true: each print part turned to its printing position (floor upside down, sideframes inner face down)
$with_letters = true;  // the renderer turns this off and asks for the lettering on its own

// ---------------- scale ----------------
K       = 25.4 / SCALE;                         // mm per prototype inch
function mm(v) = v / K;                         // model mm -> prototype inches
WALL    = mm(SCALE < 35 ? 2.0 : (SCALE < 60 ? 1.6 : 1.0));
CLR     = mm(0.2);                              // fit clearance
RAISE   = max(0.75, mm(0.4));                   // raised detail
DR      = WALL * 0.45;                          // door recess depth
FLOOR_T = max(6, mm(3.0));
// print sections: cut positions in feet, chosen clear of windows and doors
CUTS_FT = SCALE < 35 ? [18.35, 35.75, 54.0] : (SCALE < 60 ? [35.75] : []);

// ---------------- G running gear: the same hardware as the G fleet (common/mr_config.scad) ----------------
// printed wheels pressed on 3 mm brass rod, F683ZZ flanged ball bearings (3 x 7 x 3, flange 8.1 x 0.8) in the
// journal boxes, 40.5 mm back-to-back, G coupler gearbox 30 x 15 x 8 mm on an M2 / 2-56 screw.
HW = SCALE < 35;
B2B_MM = 40.5; WW_MM = 6.5; FLT_MM = 1.5; FLH_MM = 2.0; AXLE_MM = 3.0; SFC_MM = 0.8;
BRG = [3, 7, 3, 8.1, 0.8]; BFIT = 0.10;
CPL_BOX_MM = [30, 15, 8]; CPL_SCREW_MM = 1.8;

// ---------------- body sizes ----------------
FT    = 12;
SPX     = VARIANT == "SP" || VARIANT == "X670";   // the ex-SP Pullman body
LINE    = VARIANT == "X670";
XS      = (VARIANT == "LOCO" || SPX) ? 0 : 8;          // TDQ-677 (Tom 12/02: "do 75' 11"): body stretched 8 in to 75'-11" over couplers (Keilty roster).
                         //   Truck centres (54'-9") and the cab overhang (6'-4") stay as on the diagram; the 8 in goes into the
                         //   rear overhang, just inside the rear end door: every [x_ft] position past X_SPLIT moves 8 in toward the cab.
X_SPLIT = VARIANT == "P35" ? 0.5 : 2.0;   // ft - P-35: the whole layout moves (near-side windows start at 1.0 ft); P-30/31: clear of the mail door
function X(f) = f * FT + (f > X_SPLIT ? XS : 0);
LEN     = SPX ? 70.25 * FT : 72.0 * FT + XS;  // ex-SP: 73'-6" over couplers (Keilty) less the coupler overhangs = 70'-3" body - EST (TDQ-713)
//                                            EMC: body over end sheets (11'-7" + 54'-9" + 6'-4"; diagram 10'-11" + 54'-9" + 6'-4" = 72'-0")
HALF  = 60;            // 10'-0" wide body (rooms 9'-3 1/2" inside) - EST
SILL  = 44;            // bottom of the side sill above the rail (diagram)
EAVE  = 142;           // top of the side / start of the roof (diagram)
RTOP   = 154;           // 12'-10" rail to roof (diagram)
TC_REAR = SPX ? 10.0 * FT : X(10.917);   // ex-SP: 10'-0" rear overhang - EST, no diagram // trailer truck centre from the rear end (diagram 10'-11"; 11'-7" with the TDQ-677 stretch)
TC_CAB  = LEN - 6.333*FT;  // motor truck centre (6'-4" from the cab end)
WB_TRAILER = 88;       // 7'-4"
WB_MOTOR   = 91;       // 7'-7"
WHEEL_D    = 33;
TRUCK_TOP  = 38;       // truck centre plate top above the rail - EST
COUPLER_Z  = 34.5;
COUPLER_REAR = 14;     // 1'-2" end sheet to coupler face (diagram)
COUPLER_CAB  = 25;     // 2'-1 1/4" (diagram)

// ---------------- per-variant layout ----------------
// side openings: [x0_ft, x1_ft, z0_in, z1_in, kind]   kind: "w" window (through), "d" door (recessed panel),
//   "g" barred mail window (recess + bars), "l" louvres (recess + slats),
//   "b" bar grille across a glazed opening, made by grille(): [x0, x1, z0, z1, "b", columns, rows] with a "w" of the same size
//       behind it - the baggage/express door windows, heavy bars over one light, 4 x 3 on the 5937 photo (Tom 12/03)
function grille(x0, x1, z0, z1, c = 4, r = 3) = [[x0, x1, z0, z1, "w"], [x0, x1, z0, z1, "b", c, r]];
function pwin(c) = [c - 14/12, c + 14/12, 85, 116, "w"];
SIDE_P35 = concat(
    [[0.7, 3.7, 46, 136, "d"], [1.55, 2.85, 98, 124, "w"]],                    // rear side door with sash
    [for (k = [0:11]) pwin(5.3 + 2.9 * k)],                                    // 12 windows (main room 34 + smoker 10)
    [[45.0, 50.4, 46, 138, "d"]], grille(45.70, 49.70, 110.5, 134),          // baggage door: barred window, 4 x 3 (photos, Tom 12/03)
    [[61.8, 66.0, 46, 136, "d"], [62.2, 63.8, 66, 126, "l"]],                  // engine-room door, louvred leaf
    [[67.4, 69.6, 100, 131, "w"]]);                                            // cab side window (photos)
SIDE_P30 = concat(
    [[4.9, 8.1, 46, 136, "d"], [5.8, 7.2, 100, 124, "w"]],                     // mail door with sash
    [[9.2, 10.6, 92, 124, "g"], [11.5, 13.1, 92, 124, "g"]],                   // barred mail-room windows
    [[45.0, 50.6, 46, 138, "d"]], grille(45.75, 49.85, 110.5, 134),
    [[61.8, 66.0, 46, 136, "d"], [62.2, 63.8, 66, 126, "l"]],
    [[67.4, 69.6, 100, 131, "w"]]);
SIDE_P31 = concat(
    [[4.9, 8.1, 46, 136, "d"], [5.8, 7.2, 100, 124, "w"]],
    [[9.2, 10.6, 92, 124, "g"], [11.5, 13.1, 92, 124, "g"]],
    [[45.3, 51.0, 46, 138, "d"]], grille(46.05, 50.25, 110.5, 134),
    [[61.8, 66.0, 46, 136, "d"], [62.2, 63.8, 66, 126, "l"]],
    [[67.4, 69.6, 100, 131, "w"]]);
// Locomotor 5940-5942 (1929): RPO room at the rear (mail door with a 3 x 3 barred window), express door mid-car,
// engine-room door, cab door and two cab windows; all positions EST from the photos (no diagram found).
SIDE_LOCO = concat(
    [[3.0, 6.4, 46, 136, "d"]], grille(3.5, 5.9, 109.5, 133, 3, 3),            // mail door, 3 x 3 barred window
    [[9.0, 10.4, 92, 124, "g"]],                                               // barred mail window
    [[30.0, 34.8, 46, 138, "d"]], grille(30.6, 34.2, 109.5, 133, 3, 3),        // express door, 3 x 3 barred window
    [[51.5, 54.9, 46, 136, "d"], [51.9, 53.4, 66, 126, "l"]],                  // engine-room door
    [[62.4, 64.6, 46, 136, "d"], [62.8, 64.2, 100, 124, "w"]],                 // cab door with drop sash
    [[65.4, 67.4, 100, 131, "w"], [67.9, 69.9, 100, 131, "w"]]);               // cab windows
// Ex-SP cars. X670 near side measured off the colour photo with a perspective correction (TDQ-713): five passenger-room windows
// at the rear, a side door at 39.5-43.4 ft, a long plated panel (the old baggage door?), one window, the cab door, the cab window.
function swin(c) = [c - 13/12, c + 13/12, 88, 118, "w"];
SIDE_X670 = concat(
    [[1.6, 4.8, 46, 136, "d"], [2.5, 3.9, 98, 124, "w"]],                     // rear side door with sash (pair of lights in the photo)
    [for (c = [15.15, 20.4, 25.95, 31.6]) swin(c)],                            // four passenger-room windows
    [[39.5, 43.4, 46, 136, "d"], [40.1, 42.8, 98, 124, "w"]],                 // crew door
    [[44.5, 55.2, 50, 132, "d"]],                                              // plated panel - old baggage door opening (EST)
    [[56.3, 59.2, 92, 130, "w"]],                                              // window
    [[61.3, 64.0, 46, 136, "d"], [62.6, 63.6, 66, 126, "l"]],                 // engine-room / cab door
    [[65.7, 69.4, 98, 130, "w"]]);                                            // cab side window
// X670 far side (s = +1, cab on the left): from the X671 photo (sister car, 1949, Robert Townley / Don Ross Collection),
// perspective-fitted, EST - five windows at the rear, crew door, one window, engine-room door with a light, cab window (Tom 12/03)
SIDE_X670_FAR = concat(
    [[0.5, 2.0, 88, 118, "w"]],                                                // rear-end window
    [for (r = [[7.3, 8.8], [11.1, 12.7], [14.7, 16.3], [19.1, 20.7]]) [r[0], r[1], 88, 118, "w"]],   // passenger-room windows
    [[27.2, 30.0, 46, 136, "d"], [27.8, 29.4, 98, 124, "w"]],                 // crew door
    [[44.3, 47.6, 92, 130, "w"]],                                              // window
    [[50.9, 53.9, 46, 136, "d"], [51.6, 53.2, 98, 124, "w"]],                 // engine-room door with a light (clear of the 54 ft print cut)
    [[65.5, 69.4, 98, 130, "w"]]);                                            // cab side window
// 5940 as built for SP (baggage-passenger): passenger windows the length of the rear room, open baggage door - ALL EST (no photo)
SIDE_SP = concat(
    [[1.6, 4.8, 46, 136, "d"], [2.5, 3.9, 98, 124, "w"]],
    [for (k = [0:10]) swin(7.0 + 2.75 * k)],                                  // 11 windows, 40-odd seats
    [[39.5, 43.4, 46, 136, "d"], [40.1, 42.8, 98, 124, "w"]],
    [[46.0, 51.5, 46, 138, "d"]], grille(46.75, 50.75, 110.5, 134),          // baggage door: barred window as 5937's (Tom 12/03)
    [[56.3, 59.2, 92, 130, "w"]],
    [[61.3, 64.0, 46, 136, "d"], [62.6, 63.6, 66, 126, "l"]],
    [[65.7, 69.4, 98, 130, "w"]]);
LOCO = VARIANT == "LOCO";
SIDE = SPX ? (LINE ? SIDE_X670 : SIDE_SP) : LOCO ? SIDE_LOCO : VARIANT == "P35" ? SIDE_P35 : (VARIANT == "P31" ? SIDE_P31 : SIDE_P30);
// TDQ-680 (12/02, photos): the two sides differ. s = -1 is the side seen with the cab to the RIGHT (5925, 5930, 5931,
// 5937 photos); s = +1 the side seen with the cab to the LEFT (5933, 5934 photos).
//  - P-35 (5937): the near side has NO rear side door - 12 windows run from just inside the rear end (1931 and 1953
//    photos); the rear door with its sash (diagram) is on the far side.
//  - P-30 / P-31: a small louvre low in the side behind the mail room on both sides (photos, position EST).
//  - Ladder rungs beside the engine-room door only on the near side (none in the far-side photos).
SIDE_P35_NEAR = concat([for (k = [0:11]) pwin(2.2 + 2.9 * k)], [for (o = SIDE_P35) if (o[0] > 40) o]);
LOUVRE_NEAR = [[14.5, 16.5, 52, 66, "l"]];
LOUVRE_FAR  = [[18.0, 20.0, 52, 66, "l"]];
function side_of(s) = LINE ? (s > 0 ? SIDE_X670_FAR : SIDE_X670) : SPX ? SIDE : LOCO ? SIDE_LOCO
    : VARIANT == "P35" ? (s < 0 ? SIDE_P35_NEAR : SIDE_P35)
    : concat(SIDE, s < 0 ? LOUVRE_NEAR : LOUVRE_FAR);
CONDENSER = [46.0, 71.6, 38, 22];   // Locomotor roof condenser [x0_ft, x1_ft, height, side slope in] - EST, about a third of the car (photos)

// roof gear: muffler box [x0_ft, x1_ft, w_in, h_in]; stacks [x_ft, y_in]; radiator [x0_ft, x1_ft, w_in, h_in, cells]
MUFFLER  = SPX ? [57.0, 61.0, 30, 10] : VARIANT == "P31" ? [58.0, 61.8, 30, 10] : [57.5, 61.7, 30, 10];
STACKS   = SPX ? [[61.6, 12]] : VARIANT == "P31" ? [[62.3, 12], [63.6, 12], [64.9, 12]] : [[62.3, 12]];
RADIATOR = SPX ? [63.4, 69.6, 30, 30, 28] : [64.0, 71.2, 30, 30, 28];   // two banks over the cab end: [x0_ft, x1_ft, bank width, height, tilt deg] - photos, sizes EST
VENTS_FT = LINE ? [] : SPX ? [4.0, 9.5, 15.0, 20.5, 26.0, 31.5, 37.0, 48.0] : VARIANT == "P35" ? [4.9, 8.6, 14.2, 19.8, 25.4, 31.0, 37.4, 40.3, 56.5]
                            : [4.3, 8.2, 14.0, 19.8, 25.4, 37.0, 45.6, 56.5];
STACK_H  = 26;          // above the roof - EST (15'-2" overall)

// underframe equipment: [x0_ft, x1_ft, y0_in, y1_in, z0_in, kind]  kind "box" or "tank" (both sides when y0 > 0)
EQUIP = [[31.4, 35.6, 18, 50, 22, "box"],    // battery boxes
         [39.4, 44.3, 22, 38, 26, "tank"],   // air reservoirs
         [53.8, 57.4, -34, 34, 26, "box"]];  // fuel tank - EST

// paint (preview / renders) - TDQ-679: the 1953 scheme from the colour photo of 5937 at Calmar, Iowa, 7 Sept 1953
// (Milwaukee Railroader 3rd Qtr 2014 pp. 8-9): Milwaukee orange body, maroon letterboard band, black roof. Fleet colour values.
C_BODY  = LOCO ? "#2E3B2C" : LINE ? "#E2B23A" : "#FF870F";   // X670: maintenance-of-way yellow (photo; value EST)   // orange (fleet MILW_ORANGE); Locomotors 1929-1940: Pullman green (heavyweight value) - EST, B&W photos only
C_MAROON = LOCO ? C_BODY : "#741C1F";      // maroon letterboard band (fleet MILW_MAROON); none on the green Locomotor
BAND_Z  = 118;         // bottom of the maroon band (just above the windows) - from the photo
C_ROOF  = LINE ? "#4A2326" : "#1E1E1E";   // X670: roof and roof gear maroon-brown (photo); platform sides are yellow in the photo
C_UNDER = "#1A1A1A";
C_TRUCK = "#1A1A1A";
C_GLASS = "#9FB6C3";
C_LETTER = "#E8C06A";  // letterboard lettering (fleet PAINT_LETTER)

// =====================================================================
//  2D section of the body (y, z)
// =====================================================================
module prof2d(o = 0) {
    offset(delta = -o) union() {
        translate([-HALF, SILL]) square([2 * HALF, EAVE - SILL]);
        translate([0, EAVE]) scale([HALF, RTOP - EAVE]) circle(1, $fn = 96);
    }
}
// plan of the body (x, y): square rear end, rounded cab end
module plan2d() hull() { translate([-60, -HALF]) square([LEN - RC + 60, 2 * HALF]); for (s = [-1, 1]) translate([LEN - RC, s * (HALF - RC)]) circle(RC, $fn = 64); }
module plan_prism(o = 0) translate([0, 0, -40]) linear_extrude(400) offset(r = -o) plan2d();
module inner2d() { union() { prof2d(WALL); translate([-HALF + WALL, 0]) square([2 * (HALF - WALL), SILL + WALL + 1]); } }   // open bottom: the floor fits up inside
module along(x0, x1) { translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(x1 - x0) children(); }

// =====================================================================
//  side openings and details
// =====================================================================
module at_side(s) { if (s > 0) children(); else mirror([0, 1, 0]) children(); }   // s = +1 / -1: same layout both sides (EST)

module side_cuts() {
    for (s = [-1, 1]) at_side(s) for (o = side_of(s)) {
        x0 = X(o[0]); x1 = X(o[1]);
        if (o[4] == "w")                       // through
            translate([x0, HALF - WALL - 2, o[2]]) cube([x1 - x0, WALL + 4, o[3] - o[2]]);
        else if (o[4] == "b") { }              // grille only: its "w" makes the opening
        else                                   // recessed panel
            translate([x0, HALF - DR, o[2]]) cube([x1 - x0, DR + 2, o[3] - o[2]]);
    }
}
module side_adds() {
    for (s = [-1, 1]) at_side(s) {
        for (o = side_of(s)) {
            x0 = X(o[0]); x1 = X(o[1]);
            if (o[4] == "g")                   // bars across the mail windows
                for (xb = [x0 + 3 : 4 : x1 - 2]) translate([xb, HALF - DR - 0.1, o[2]]) cube([1.2, DR, o[3] - o[2]]);
            if (o[4] == "l")                   // louvre slats
                for (zb = [o[2] + 3 : 4 : o[3] - 2]) translate([x0 + 2, HALF - DR - 0.1, zb]) cube([x1 - x0 - 4, DR + RAISE * 0.4, 1.4]);
            if (o[4] == "d" && (x1 - x0) > 50)     // centre post of a double door
                translate([(x0 + x1) / 2 - 0.75, HALF - DR - 0.1, o[2]]) cube([1.5, DR, o[3] - o[2]]);
        }
        // belt rail under the windows, letterboard edge, drip rail at the eave
        for (z = [[81, 83.5], [119, 121.5]]) difference() {
            translate([3, HALF - 0.1, z[0]]) cube([LEN - RC - 3, RAISE, z[1] - z[0]]);
            for (o = side_of(s)) if (o[2] < z[1] && o[3] > z[0]) translate([X(o[0]) - 1, HALF - 2, z[0] - 1]) cube([(o[1] - o[0]) * FT + 2, RAISE + 4, z[1] - z[0] + 2]);
        }
        translate([0, HALF - 0.1, EAVE - 2.5]) cube([LEN - RC, RAISE, 2]);
        if ((s < 0 || LOCO) && !SPX) for (z = [52 : 16 : 124]) translate([X(LOCO ? 61.6 : 61.0) - 7, HALF - 0.1, z]) difference() { cube([14, RAISE + 1.2, 1.5]); translate([1.5, -0.01, -0.01]) cube([11, 1.2, 1.52]); }   // ladder rungs (photos)
    }
}
module letters() if (LETTERING) {
    end_number();
    xm = X(LOCO ? 17.0 : LINE ? 16.0 : 27.0);                                          // letterboard text spread along the car (photos)
    for (s = [-1, 1]) {
        ry = s > 0 ? 180 : 0;
        // letterboard
        translate([xm, s * (HALF - 0.1), 125.5]) rotate([90, 0, ry]) linear_extrude(RAISE)
            text(LETTERBOARD, size = 7, spacing = 2.0, font = "Liberation Serif:style=Bold", halign = "center", valign = "center");
        // RAILWAY EXPRESS AGENCY low on the side (photos, TDQ-680): P-35 ahead of the baggage door, P-30 / P-31 just behind it;
        // RPO lettering low under the mail-room windows (P-30 / P-31)
        if (!LINE) for (t = LOCO ? [["RAILWAY", 100], ["EXPRESS", 93], ["AGENCY Inc.", 86]] : [["RAILWAY EXPRESS", 76], ["AGENCY", 69]]) translate([X(LOCO ? 38.0 : SPX ? 53.5 : (VARIANT == "P35" ? 56.0 : 41.0)), s * (HALF - 0.1), t[1]]) rotate([90, 0, ry]) linear_extrude(RAISE)
            text(t[0], size = 4, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
        if (VARIANT != "P35" && !SPX) for (t = LOCO ? [["U S MAIL", 100], ["RAILWAY", 93], ["POST OFFICE", 86]] : [["UNITED STATES", 78], ["RAILWAY", 71], ["POST OFFICE", 64]]) translate([X(LOCO ? 12.0 : 11.2), s * (HALF - 0.1), t[1]]) rotate([90, 0, ry]) linear_extrude(RAISE)
            text(t[0], size = 4, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
        // car number: low on the side under the windows (photos, TDQ-680); Locomotor under the cab windows - EST
        if (!LINE) translate([LOCO ? X(68.5) : X(VARIANT == "P35" || SPX ? 27.0 : 20.0), s * (HALF - 0.1), LOCO ? 88 : 62]) rotate([90, 0, ry]) linear_extrude(RAISE)   // X670: no side number in the photo
            text(CAR_NO, size = LOCO ? 8 : 4.5, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
    }
}

// =====================================================================
//  ends
// =====================================================================
// cab-end front windows [y_centre, width] - EMC cars (photos); ex-SP: wide left, divided centre, narrow right (X670 photo)
FRONT_WIN = SPX ? [[-34, 24], [0, 30], [33, 20]] : [[-24, 20], [0, 20], [24, 20]];
FRONT_Z   = SPX ? [98, 130] : [100, 131];
module front_windows(o = 0) for (w = FRONT_WIN) translate([LEN - WALL - 4, w[0] - w[1] / 2, FRONT_Z[0]]) cube([WALL + 8, w[1], FRONT_Z[1] - FRONT_Z[0]]);
module end_cuts() {
    // cab end (x = LEN): three front windows (photos); rear end (x = 0): end door with a light
    front_windows();
    translate([-2, -14, 50]) cube([DR + 2, 28, 86]);
    translate([-2, -10, 102]) cube([WALL + 4, 20, 26]);
}
module end_adds() {
    // cab end (photos): round headlight top centre, number box top left (seen from the front), class lamps at the top corners
    // ex-SP (X670 photo): number box top centre, headlight at the top on the left as seen from the front, marker lamp on the right
    translate([LEN - 1, SPX ? -40 : 0, 140]) rotate([0, 90, 0]) difference() { cylinder(d = 15, h = 9, $fn = 32); translate([0, 0, 6]) cylinder(d = 11, h = 5, $fn = 32); }
    translate([LEN - 1, SPX ? -12 : -32, 133]) cube([4, SPX ? 24 : 16, 8]);              // number box
    if (SPX) translate([LEN - 3, 56, 116]) rotate([0, 90, 0]) cylinder(d = 7, h = 7, $fn = 20);       // marker lamp
    for (s = [-1, 1]) translate([LEN - RC * 0.35, s * (HALF - 5), 136]) rotate([0, 90, 0]) cylinder(d = 6, h = 5, $fn = 20);   // class lamps
    translate([LEN - 1, -36, 97]) cube([1 + RAISE, 72, 2]);                                            // sill under the front windows
    for (y = [-44, 44]) translate([-RAISE, y - 0.75, 60]) cube([RAISE, 1.5, 60]);
}
module end_number() if (LETTERING) translate([LEN + 2.95, SPX ? 0 : -24, SPX ? 138 : 137]) rotate([90, 0, 90]) linear_extrude(RAISE)
    text(CAR_NO, size = 5, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");   // in the number box

// =====================================================================
//  roof equipment (on the roof part)
// =====================================================================
function roof_z(y) = EAVE + (RTOP - EAVE) * sqrt(max(0, 1 - pow(y / HALF, 2)));
module condenser() {   // big louvred condenser over the cab end (Locomotor)
    c = CONDENSER; x0 = X(c[0]); x1 = X(c[1]); hw = HALF - 3;
    difference() {
        hull() {
            translate([x0, -hw, RTOP - 6]) cube([x1 - x0, 2 * hw, 1]);
            translate([x0 + 6, -(hw - c[3]), RTOP + c[2] - 1]) cube([x1 - x0 - 6, 2 * (hw - c[3]), 1]);
        }
        for (s = [-1, 1]) for (x = [x0 + 10 : 9 : x1 - 10]) translate([x, s * (hw - c[3] / 2), RTOP + c[2] / 2 - 2])   // louvre vanes on the sloped sides
            rotate([s * 30, 0, 0]) cube([5, 3, c[2] - 6], center = true);
        for (y = [-30, 0, 30]) translate([x1 - 2, y - 12, RTOP + 4]) cube([4, 24, c[2] - 10]);                         // open front grilles
    }
    translate([LEN - 10, 30, RTOP + c[2]]) { cylinder(d = 3, h = 6, $fn = 12); translate([0, 0, 5]) cylinder(d1 = 4, d2 = 11, h = 8, $fn = 24); }   // bell on the roof front
}
module line_gear() {   // X670 roof (Tom 12/03, from the X671 photo of 1949 and the X670 colour photo; sizes EST)
    // work platform: a railed deck on one central post (it turned), about 4 ft above the roof, over mid-car
    pc = X(45.0); dl = X(5.5) - X(0); dw = 51; dz = RTOP + 46;
    translate([pc, 0, roof_z(0) - 3]) cylinder(d = 16, h = 3 + 4, $fn = 32);                      // base ring
    translate([pc, 0, roof_z(0)]) cylinder(d = 11, h = dz - roof_z(0), $fn = 28);                  // post
    translate([pc, 0, dz - 10]) cylinder(d1 = 12, d2 = 30, h = 10, $fn = 28);                       // head under the deck
    for (a = [45 : 90 : 315]) translate([pc, 0, dz - 22]) rotate([0, 0, a]) rotate([0, 62, 0]) translate([-1.5, -1.5, 0]) cube([3, 3, 40]);   // braces out to the deck corners
    translate([pc - dl, -dw, dz]) cube([2 * dl, 2 * dw, 3]);                                       // deck
    for (y = [-dw, dw - 2]) translate([pc - dl, y, dz]) cube([2 * dl, 2, 30]);                      // side rails (boarded, yellow in the colour photo)
    for (x = [pc - dl, pc + dl - 2]) translate([x, -dw, dz]) cube([2, 2 * dw, 30]);                 // end rails
    // raised housing ahead of the platform (maroon in the colour photo)
    translate([X(56.3), -42, RTOP - 4]) cube([X(62.8) - X(56.3), 84, 40]);
    // long railed housing over the rear of the roof (X671 photo), with the poles and timbers carried on top (X670 photo)
    h0 = X(3.0); h1 = X(22.0); hy = 40; hz = RTOP + 26;
    translate([h0, -hy, RTOP - 4]) cube([h1 - h0, 2 * hy, hz - RTOP + 4]);
    for (y = [-hy - 0.8, hy - 0.4]) for (x = [h0 + 6 : 10 : h1 - 4]) translate([x, y, RTOP + 2]) cube([2.5, 1.2, hz - RTOP - 2]);   // slats on the sides
    for (y = [-hy + 2, hy - 4]) translate([h0, y, hz]) cube([h1 - h0, 2, 14]);                       // top rail
    translate([X(33.5), -40, RTOP - 4]) cube([4, 80, hz - RTOP + 4]);                               // rack for the far ends of the poles
    for (y = [-30, -18, -6, 8, 22]) translate([X(2.0), y, hz + 2.5]) rotate([0, 90, 0]) cylinder(d = 6, h = X(35.0) - X(2.0), $fn = 12);   // poles / timbers
}
module roof_gear() {
    if (LINE) line_gear();
    if (LOCO) { condenser(); for (x = VENTS_FT) if (x < CONDENSER[0] - 1) translate([X(x), 0, RTOP - 3]) { cylinder(d = 9, h = 6, $fn = 20); translate([0, 0, 5]) cylinder(d = 13, h = 2.5, $fn = 20); } }
    else roof_gear_emc();
}
module roof_gear_emc() {
    m = MUFFLER;
    translate([X(m[0]), -m[2] / 2, RTOP - 4]) cube([(m[1] - m[0]) * FT, m[2], m[3] + 4]);
    for (st = STACKS) translate([X(st[0]), st[1], RTOP - 4]) {
        cylinder(d = 10, h = STACK_H + 4, $fn = 24);
        translate([0, 0, STACK_H + 2]) cylinder(d = 12, h = 2, $fn = 24);
    }
    r = RADIATOR; rl = (r[1] - r[0]) * FT;
    for (s = [-1, 1]) translate([X(r[0]), s * 4, RTOP - 3]) rotate([-s * r[4], 0, 0]) translate([0, s > 0 ? 0 : -r[2], 0]) difference() {
        cube([rl, r[2], r[3]]);
        for (x = [3 : 4 : rl - 3]) translate([x, -1, 3]) cube([1.6, r[2] + 2, r[3] - 6]);              // core sections (photos)
    }
    translate([X(r[0]), -6, RTOP - 3]) cube([rl, 12, 4]);                                              // radiator base
    for (x = VENTS_FT) translate([X(x), 0, RTOP - 3]) { cylinder(d = 9, h = 6, $fn = 20); translate([0, 0, 5]) cylinder(d = 13, h = 2.5, $fn = 20); }
    translate([LEN - 18, 22, roof_z(22) - 2]) { cylinder(d = 2.5, h = 6, $fn = 12); translate([0, 0, 5]) rotate([0, 90, 0]) cylinder(d1 = 2, d2 = 6, h = 12, $fn = 16); } // horn - EST
}

// =====================================================================
//  body shell and roof (split at the eave)
// =====================================================================
// bar grilles across glazed openings ("b" entries): 3 upright + 3 cross bars, 2.5 in wide, inside the wall depth,
// added after the window cuts so the cut does not take them away (5937 baggage-door photo, Tom 12/03)
module grilles() for (s = [-1, 1]) at_side(s) for (o = side_of(s)) if (o[4] == "b") {
    x0 = X(o[0]); x1 = X(o[1]); BW = 2.5; nc = len(o) > 5 ? o[5] : 4; nr = len(o) > 6 ? o[6] : 3;
    for (k = [1:nc - 1]) translate([x0 + k * (x1 - x0) / nc - BW / 2, HALF - WALL, o[2] - 0.5]) cube([BW, WALL - 0.4, o[3] - o[2] + 1]);
    for (k = [1:nr - 1]) translate([x0 - 0.5, HALF - WALL, o[2] + k * (o[3] - o[2]) / nr - BW / 2]) cube([x1 - x0 + 1, WALL - 0.4, BW]);
}
module shell_full() {
    union() {
        difference() {
            union() { intersection() { along(0, LEN) prof2d(0); plan_prism(0); } side_adds(); end_adds(); if ($with_letters) letters(); }
            intersection() { along(WALL, LEN + 1) inner2d(); plan_prism(WALL); }
            side_cuts(); end_cuts();
        }
        grilles();
    }
}
LIP = mm(4);
module lip_ring(t) { difference() { prof2d(WALL + CLR); prof2d(WALL + CLR + t); } }
module band_region() translate([-30, -HALF - 30, BAND_Z]) cube([LEN - RC + 30, 2 * HALF + 60, EAVE - BAND_Z + 0.01]);
module body_part() {
    intersection() { shell_full(); translate([-20, -HALF - 20, 0]) cube([LEN + 40, 2 * HALF + 40, EAVE]); }
}
module roof_part() {
    difference() {
        union() {
            intersection() { shell_full(); translate([-20, -HALF - 20, EAVE]) cube([LEN + 40, 2 * HALF + 40, 100]); }
            intersection() { roof_gear(); translate([-100, -HALF - 50, EAVE + 0.05]) cube([LEN + 200, 2 * HALF + 100, 200]); }   // clip: the tilted radiator banks dipped below the roof skin and printed as loose slivers inside the car
            // locating lip that drops inside the body walls
            intersection() { along(WALL + CLR, LEN - RC) lip_ring(WALL * 0.8); translate([-1, -HALF, EAVE - LIP]) cube([LEN + 2, 2 * HALF, LIP + 0.01]); }
        }
        intersection() { along(WALL, LEN + 1) intersection() { prof2d(WALL); translate([-HALF, EAVE + 0.01]) square([2 * HALF, 100]); } plan_prism(WALL); }
    }
    // flange just above the eave that ties the lip to the roof wall (without it the lip is a loose strip) - TDQ-711
    intersection() {
        along(WALL + CLR, LEN - RC) difference() { prof2d(WALL * 0.5); prof2d(WALL + CLR + WALL * 0.8); }
        translate([-1, -HALF, EAVE - 0.01]) cube([LEN + 2, 2 * HALF, max(1.5, mm(1.2))]);
    }
}
// splice band inside the walls at a print joint (belongs to the section on the rear side of the cut).
// The band sticks out past the cut with a fit clearance inside the next section's walls; behind the cut it is
// thickened out into its own wall for half a band length, so it prints as part of its section (TDQ-711).
SPLICE = mm(10);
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
//  floor, underframe and equipment (one part with the body bolsters and coupler boxes)
// =====================================================================
FW = HALF - WALL - CLR;
module floor_part() {
    difference() {
        union() {
            intersection() { translate([WALL + CLR, -FW, SILL]) cube([LEN - 2 * WALL - 2 * CLR, 2 * FW, FLOOR_T]); plan_prism(WALL + CLR); }
            translate([0, -12, SILL - 10]) cube([LEN, 24, 10]);                               // centre sill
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
            // couplers: G = pads for the fleet's G gearbox (top of gearbox at coupler centre + 4 mm); O / HO = draft-gear boxes
            if (HW) for (x0 = [0, LEN - mm(CPL_BOX_MM[0] + 2)])
                translate([x0, -mm(CPL_BOX_MM[1] / 2 + 2), COUPLER_Z + mm(CPL_BOX_MM[2] / 2)]) cube([mm(CPL_BOX_MM[0] + 2), mm(CPL_BOX_MM[1] + 4), SILL - COUPLER_Z - mm(CPL_BOX_MM[2] / 2) + 1]);
            else {
                translate([0, -8, COUPLER_Z - 6]) cube([30, 16, SILL - COUPLER_Z + 7]);
                translate([LEN - 30, -8, COUPLER_Z - 6]) cube([30, 16, SILL - COUPLER_Z + 7]);
            }
            // rear side-door steps and engine-door steps (both sides)
            for (s = [-1, 1]) for (st = LINE && s > 0 ? [[27.2, 30.0], [50.9, 53.9]] : SPX ? [[1.6, 4.8], [39.5, 43.4], [61.3, 64.0]] : (VARIANT == "P35" ? (s > 0 ? [[0.7, 3.7], [62.4, 64.6]] : [[62.4, 64.6]]) : [[4.9, 8.1], [62.4, 64.6]]))   // P-35 rear door on the far side only (TDQ-680)
                translate([X(st[0]) + 2, s > 0 ? HALF - 14 : -HALF, 14]) difference() {
                    cube([(st[1] - st[0]) * FT - 4, 14, SILL - 14 + 1]);
                    for (z = [-1, 14]) translate([2, s > 0 ? 3 : -1, z + 3]) cube([(st[1] - st[0]) * FT - 8, 12, 11]);
                }
            pilot();
        }
        for (x = [TC_REAR, TC_CAB]) translate([x, 0, TRUCK_TOP - 1]) cylinder(d = mm(SCALE < 60 ? 2.6 : 1.8), h = 40, $fn = 16);   // truck screw
        if (HW) for (x = [mm(CPL_BOX_MM[0] / 2), LEN - mm(CPL_BOX_MM[0] / 2)])                     // gearbox screw (tap M2 / 2-56)
            translate([x, 0, COUPLER_Z]) cylinder(d = mm(CPL_SCREW_MM), h = 30, $fn = 16);
        else for (x = [0, LEN - 30]) translate([x - 1, -4.5, COUPLER_Z - 3]) cube([32, 9, 7]);    // coupler shank slot
    }
}
module pilot() {   // slatted pilot under the cab end (5936 in 1952), bell on the pilot beam (photos)
    if (!LOCO) translate([LEN + 3, 22, 42]) { cube([3, 3, 4]); translate([1.5, 1.5, -8]) cylinder(d1 = 11, d2 = 5, h = 8, $fn = 24); }
    translate([LEN, 0, 0]) difference() {
        hull() { translate([0, -46, 30]) cube([2, 92, 12]); translate([20, -34, 6]) cube([1, 68, 2]); }
        for (y = [-40 : 6 : 40]) translate([-1, y - 1.5, 8]) cube([24, 3, 30]);
        translate([-1, HW ? -mm(9) : -6, COUPLER_Z - (HW ? mm(6) : 5)]) cube([30, HW ? mm(18) : 12, HW ? mm(12) : 10]);   // coupler opening
    }
}

// =====================================================================
//  interior - 5940 (VARIANT "SP") only. ALL EST: no diagram or interior photo of the ex-SP cars. Rooms follow the side
//  openings: rear vestibule, passenger room (11 rows of 2+2 walkover-style seats = 44, luggage racks above the windows),
//  crew-door vestibule, baggage room with express, engine room (engine + generator), cab with the control stand.
//  Positions in feet along the body; one colour group in the renders (INTERIOR_COLOR).
// =====================================================================
INTERIOR = VARIANT == "SP";
Z0  = SILL + FLOOR_T;                    // top of the floor
IW  = HALF - WALL - CLR - 0.5;           // inside half width
PARTS_FT = [[5.5, true], [38.0, true], [44.5, true], [57.0, true], [64.6, true]];   // partitions [x_ft, door in the middle]
SEAT_ROWS = [for (k = [0:10]) 7.0 + 2.75 * k];   // seat rows on the window centres
module in_profile(x0, x1) intersection() { along(x0, x1) prof2d(WALL + CLR + 0.3); translate([x0 - 1, -HALF, Z0]) cube([x1 - x0 + 2, 2 * HALF, 200]); }
module partition(xf, door) difference() {
    in_profile(X(xf), X(xf) + 2);
    if (door) translate([X(xf) - 1, -15, Z0 - 1]) cube([4, 30, 81]);
}
module seat(xc, s) {   // one double seat facing the cab: y from the aisle (11 in) to 51 in, cushion 18 in deep
    y0 = s > 0 ? 11 : -51;
    translate([xc - 9, y0, Z0]) cube([18, 40, 15]);                         // base and cushion, seat top 15 in + 3
    translate([xc - 9, y0 + 1, Z0 + 15]) cube([17, 38, 3]);                 // cushion
    translate([xc - 11, y0, Z0 + 15]) cube([3, 40, 21]);                    // back
    translate([xc - 11, y0 + (s > 0 ? 0 : 37), Z0 + 15]) cube([20, 3, 9]);  // aisle arm
}
module interior() {
    for (p = PARTS_FT) partition(p[0], p[1]);
    for (x = SEAT_ROWS) for (s = [-1, 1]) seat(X(x) + 4, s);
    for (s = [-1, 1]) translate([X(6.0), s > 0 ? IW - 13 : -IW, 124]) cube([X(37.5) - X(6.0), 13, 1.2]);   // luggage racks
    for (s = [-1, 1]) for (x = [6.5 : 3.0 : 37.0]) translate([X(x), s > 0 ? IW - 14 : -IW, 118]) cube([1, 14, 7]);   // rack brackets
    // baggage room: express (crates, trunks, a mail sack heap)
    translate([X(52.5), 18, Z0]) cube([30, 30, 26]);
    translate([X(52.5), 18, Z0 + 26]) cube([22, 22, 18]);
    translate([X(54.8), -46, Z0]) cube([24, 36, 22]);
    translate([X(45.8), 26, Z0]) cube([18, 28, 30]);
    translate([X(46.5), -40, Z0 + 10]) scale([1.4, 1, 0.7]) sphere(r = 14, $fn = 24);
    // engine room: engine block, generator, radiator piping up to the roof
    translate([X(57.6), -16, Z0]) cube([X(62.2) - X(57.6), 32, 44]);                     // engine (400 hp, EST size)
    translate([X(57.9), -12, Z0 + 44]) cube([X(61.8) - X(57.9), 24, 10]);                // cylinder head / manifold
    translate([X(62.2), 0, Z0 + 22]) rotate([0, 90, 0]) cylinder(d = 38, h = X(63.9) - X(62.2), $fn = 40);   // generator
    for (y = [-10, 10]) translate([X(63.0), y, Z0 + 40]) cylinder(d = 4, h = RTOP - Z0 - 44, $fn = 12);     // pipes to the radiators
    // cab: control stand on the right (engineer's side), seat, brake stand
    translate([X(68.3), -42, Z0]) cube([18, 22, 38]);
    translate([X(68.3) + 8, -38, Z0 + 38]) rotate([0, -20, 0]) cube([8, 14, 2]);           // controller top
    translate([X(66.2), -38, Z0]) cylinder(d = 4, h = 18, $fn = 12);
    translate([X(66.2) - 8, -46, Z0 + 18]) cube([16, 16, 3]);                              // seat
    translate([X(66.2) - 9, -46, Z0 + 21]) cube([2, 16, 14]);
    translate([X(68.6), 26, Z0]) cylinder(d = 8, h = 34, $fn = 16);                        // hand brake column
}

// =====================================================================
//  trucks: equalized frame (EST from the diagram outline). Printed as 2 sideframes + 1 bolster per truck;
//  G uses the fleet hardware (bearing pockets on the sideframe inner face), O / HO a plain axle hole.
// =====================================================================
YI   = HW ? mm(B2B_MM / 2 + WW_MM + 1 + SFC_MM) : 32.6;     // sideframe inner face from the centre line
SF_T = HW ? mm(4.5) : 5;                                     // side member thickness
JB_T = HW ? mm(BRG[4] + BRG[2] + 1.2 + 1.8) : 6;             // journal box thickness (pocket + 1.8 mm wall)
PEG  = mm(SCALE < 60 ? 3.0 : 2.0);                           // bolster end pegs (square)
module sideframe(wb) {   // local: inner face on y = 0, outward +y
    difference() {
        union() {
            translate([-wb / 2 - 16, 0, 28]) cube([wb + 32, SF_T, 5]);                          // top member
            for (x = [-wb / 2, wb / 2]) translate([x - 7, 0, 10]) cube([14, JB_T, 15]);        // journal boxes
            hull() for (x = [-wb / 2 + 7, wb / 2 - 7]) translate([x - 1, 0, 8]) cube([2, SF_T, 3]);   // equalizer
            for (x = [-wb / 2 + 10, wb / 2 - 10]) translate([x - 2, 0, 10]) cube([4, SF_T, 19]); // equalizer springs
            translate([-10, 0, 14]) cube([20, SF_T, 15]);                                       // bolster column
        }
        for (x = [-wb / 2, wb / 2]) translate([x, -0.01, WHEEL_D / 2]) rotate([-90, 0, 0]) {
            if (HW) {
                cylinder(d = mm(BRG[3] + BFIT + 0.2), h = mm(BRG[4]) + 0.01, $fn = 48);          // flange counterbore
                cylinder(d = mm(BRG[1] + BFIT), h = mm(BRG[4] + BRG[2]) + 0.01, $fn = 48);       // bearing, press fit
                cylinder(d = mm(BRG[0] + 1.0), h = mm(BRG[4] + BRG[2] + 1.2), $fn = 20);         // relief for the axle tip
            } else cylinder(d = mm(SCALE < 60 ? 3.25 : 2.1), h = JB_T - mm(0.8), $fn = 20);
        }
        translate([-PEG / 2 - CLR, -0.01, 29 - PEG / 2 - CLR]) cube([PEG + 2 * CLR, SF_T * 0.75, PEG + 2 * CLR]);  // bolster peg socket
    }
}
module bolster(wb, motor) {
    yb = YI - CLR;
    difference() {
        union() {
            translate([-8, -yb, 24]) cube([16, 2 * yb, TRUCK_TOP - 24 - 1]);
            translate([0, 0, TRUCK_TOP - 1.01]) cylinder(d = 16, h = 1, $fn = 32);              // centre plate
            for (s = [-1, 1]) translate([-PEG / 2, s > 0 ? yb - 0.01 : -yb - SF_T * 0.7 + 0.01, 29 - PEG / 2]) cube([PEG, SF_T * 0.7, PEG]);  // pegs
            if (motor) {   // traction motors hung from the bolster (between the axles, inside the wheels)
                ym = HW ? mm(B2B_MM / 2 - 2.5) : 18;
                for (x = [-wb / 2 + 5, wb / 2 - 23]) translate([x, -ym, 12]) cube([18, 2 * ym, 14]);
                translate([-wb / 2 + 5, -6, 22]) cube([wb - 10, 12, 4]);                       // motor frame bar
            }
        }
        translate([0, 0, 10]) cylinder(d = mm(SCALE < 60 ? 3.2 : 2.2), h = 40, $fn = 16);       // pivot screw (clearance)
    }
}
module truck(wb, motor) {
    color(C_TRUCK) {
        for (s = [-1, 1]) scale([1, s, 1]) translate([0, YI, 0]) sideframe(wb);
        bolster(wb, motor);
    }
}
// printed wheel (G): flange face at z = 0, same profile as the fleet's mr_wheel, 33 in tread
module wheel_mm() {
    R = WHEEL_D * K / 2; rb = AXLE_MM * 0.97 / 2; hub = AXLE_MM / 2 + 3.5;
    rotate_extrude($fn = 96) polygon([
        [rb, 0], [R + FLH_MM, 0], [R + FLH_MM, FLT_MM * 0.5], [R + 0.3, FLT_MM + 0.3],
        [R, FLT_MM + 0.8], [R - (WW_MM - FLT_MM) * 0.05, WW_MM], [R - 2.2, WW_MM],
        [R - 2.2, WW_MM * 0.55], [hub, WW_MM * 0.55], [hub, WW_MM + 1.0], [rb, WW_MM + 1.0]]);
}
module glass_all() {
    for (s = [-1, 1]) at_side(s) for (o = side_of(s)) if (o[4] == "w")
        translate([X(o[0]), HALF - WALL - 0.3, o[2]]) cube([(o[1] - o[0]) * FT, 0.3, o[3] - o[2]]);
    intersection() { front_windows(); difference() { plan_prism(WALL * 0.6 - 0.3); plan_prism(WALL * 0.6); } }
    translate([WALL, -10, 102]) cube([0.3, 20, 26]);
    translate([LEN + 6.5, SPX ? -40 : 0, 140]) rotate([0, 90, 0]) cylinder(d = 11, h = 0.5, $fn = 32);   // headlight lens
}
module couplers_visual() {
    translate([-COUPLER_REAR, -4, COUPLER_Z - 4]) cube([COUPLER_REAR + 2, 8, 8]);
    translate([LEN - 2, -4, COUPLER_Z - 4]) cube([COUPLER_CAB + 2, 8, 8]);
}
module wheels_all() {
    if (HW) for (t = [[TC_REAR, WB_TRAILER], [TC_CAB, WB_MOTOR]]) for (x = [-t[1] / 2, t[1] / 2]) translate([t[0] + x, 0, WHEEL_D / 2]) {
        rotate([90, 0, 0]) cylinder(d = mm(AXLE_MM), h = 2 * YI + 2 * mm(BRG[2]), center = true, $fn = 16);
        for (s = [-1, 1]) scale([1, s, 1]) translate([0, mm(B2B_MM / 2), 0]) rotate([-90, 0, 0]) scale([1 / K, 1 / K, 1 / K]) wheel_mm();
    }
    else for (t = [[TC_REAR, WB_TRAILER], [TC_CAB, WB_MOTOR]]) for (x = [-t[1] / 2, t[1] / 2]) translate([t[0] + x, 0, WHEEL_D / 2]) rotate([90, 0, 0]) {
        cylinder(d = 6, h = 64, center = true, $fn = 16);
        for (s = [-1, 1]) translate([0, 0, s * 28.25]) cylinder(d = WHEEL_D, h = 5, center = true, $fn = 40);
    }
}


// =====================================================================
//  interface for the RSW Blender scripts (render_car.py, make_glb.py): sizes in model mm, one coloured
//  group per module. Trucks and wheels come with the floor group (black); glass comes with mr_skytop_glass.
// =====================================================================
function ft(f) = f * 304.8 / SCALE;
L = LEN * K;  W = 2 * HALF * K;  TOP = (RTOP + STACK_H) * K;  RAIL_TOP = 0;  GAUGE = 56.5 * K;
PAINT_SCHEME = "MILW";  BODY_COLOR = C_BODY;  PAINT_BODY = C_BODY;  PAINT_END = C_BODY;
MILW_ORANGE = C_BODY;  MILW_MAROON = C_MAROON;  MILW_UPPER_COLOR = C_BODY;  ROOF_COLOR = C_ROOF;  FLOOR_COLOR = C_UNDER;
INTERIOR_COLOR = "#7A3B2E";   // 5940 interior: seats, partitions, engine room in one colour
PAINT_TRUCK = C_TRUCK;  PAINT_LETTER = C_LETTER;  PAINT_LETTER_LOW = C_MAROON;
RIM_SILVER = "#B8B8B8";  STEP_COLOR = C_UNDER;  MILW_3 = false;  N_BODY = 1;
INSERT_LIST = [];  TRUCK_CENTERS_FT = [];  TRUCK_AXLES = 2;  TRUCK_WHEELBASE_FT = 7.5;  T_ZC = 0;
module mr_body_full()   { scale([K, K, K]) let($with_letters = false) body_part(); }
module mr_cp_ends()     { }
module mr_body_section(i, a, mode) {   // MILW scheme: orange body, maroon letterboard band
    scale([K, K, K]) let($with_letters = false) {
        if (mode == "milw_orange") difference() { body_part(); band_region(); }
        if (mode == "milw_maroon") intersection() { body_part(); band_region(); }
    }
}
module mr_roof_full()   { scale([K, K, K]) let($with_letters = false) roof_part(); }
module mr_floor_full()  { scale([K, K, K]) { floor_part(); translate([TC_REAR, 0, 0]) truck(WB_TRAILER, false); translate([TC_CAB, 0, 0]) truck(WB_MOTOR, true); wheels_all(); } }
module mr_interior_full() { if (INTERIOR) scale([K, K, K]) interior(); }
module mr_railing() { }  module mr_step_boxes() { }  module mr_equipment() { }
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
module floor_sectioned() {   // half-lap: cut the lower half of the floor back where the previous section's tongue goes
    difference() {
        sectioned("floor") floor_part();
        if ($sec > 1) translate([CUTS[$sec - 1] - 0.01, -200, SILL - 0.01]) cube([SPLICE + 0.02 + CLR, 400, FLOOR_T / 2 + 0.01]);
    }
}

module assembly() {
    color(C_BODY) difference() { body_part(); band_region(); }
    color(C_MAROON) intersection() { body_part(); band_region(); }
    color(C_ROOF) roof_part();
    color(C_UNDER) floor_part();
    translate([TC_REAR, 0, 0]) truck(WB_TRAILER, false);
    translate([TC_CAB, 0, 0]) truck(WB_MOTOR, true);
    if (SHOW_WHEELS) color("#555") wheels_all();
    color(C_GLASS) glass_all();
    color("#333") couplers_visual();
    if (INTERIOR) color("#7A3B2E") interior();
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
    if (PART == "interior" && INTERIOR) interior();
    if (PART == "bolster_motor")   bolster(WB_MOTOR, true);
    if (PART == "bolster_trailer") bolster(WB_TRAILER, false);
    if (PART == "joint_test" && NSEC > 1) {   // TDQ-682: the first body joint, 25 mm each side, printed as two pieces
        c = CUTS[1]; w = mm(25);
        let($sec = 1) intersection() { sectioned("body") body_part(); translate([c - w, -200, -50]) cube([w + SPLICE + 1, 400, 400]); }
        translate([0, 2 * HALF + 20, 0]) let($sec = 2) intersection() { sectioned("body") body_part(); translate([c - 1, -200, -50]) cube([w + 1, 400, 400]); }
    }
}
if (PART == "wheel" && HW) wheel_mm();    // G: print 8, flange face down
echo(str("RSW motor car ", VARIANT, " ", CAR_NO, " 1:", SCALE, " body ", LEN * K, " mm, over couplers ",
         (LEN + COUPLER_REAR + COUPLER_CAB) * K, " mm, print sections ", NSEC));
