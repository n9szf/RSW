// =====================================================================
// Rib Side Works - Milwaukee Road steel box and automobile cars built at the Milwaukee Shops, 1937-1944
// One master file for five car classes (CAR = ...). Same build as the 40'-6" rib side box car kit
// (MILW_40ft_rib_side_boxcar.scad), with the sizes of each class.
//
//  CAR = "box50"     50'-6" box car 50000-50474, built Milwaukee 1941. Ribbed sides, 6 ft Camel-Youngstown door,
//                    Barber stabilized trucks.                             MPL diagram p.20  (MilwRoad 6784)
//  CAR = "merch"     50'-6" merchandise box car 50475-50499, built Milwaukee Shops 1941. Lower car for passenger
//                    and express trains, steam and signal lines, high-speed trucks. MPL p.28 (MilwRoad 6786)
//  CAR = "auto40_37" 40'-6" automobile car 6000-6499, built Milwaukee 1937. Flat sheet sides, 12'-6" double door,
//                    Hutchins roof.                                         MPL p.67  (MilwRoad 6801)
//  CAR = "auto40_42" 40'-6" 50-ton automobile car 6500-6599 (1942) and 6600-7099 (1943-44), built Milwaukee.
//                    Ribbed sides, 13'-6" doorway off centre.               MPL p.70, 71 (MilwRoad 6804, 6805)
//  CAR = "auto50"    50'-6" automobile car 13000-13499 (flat sides) and 13500-13999 (ribbed), built Milwaukee 1937.
//                    14'-6" clear double door.                              MPL p.68, 69 (MilwRoad 6802, 6803)
//
// Dimensions marked (diagram) are from those pages; ESTIMATE = read off the drawings or guessed (TDQ-965 on).
// v1 17 Dec 2026.  Stand-alone kit file, OpenSCAD 2021+. Lettering: decals (white), LETTERING="raised" to print.
// Trucks: print the shared truck library (G, O); bought trucks in HO. Contact: ribsideworks@gmail.com
// =====================================================================

/* [Scale and part] */
SCALE = "HO";           // [G:G 1:29, O:O 1:48, HO:HO 1:87]
CAR   = "auto40_42";       // [box50:50'-6" box 50000-50474 (1941), merch:50'-6" merchandise 50475-50499 (1941), auto40_37:40'-6" auto 6000-6499 (1937), auto40_42:40'-6" auto 6500-7099 (1942-44), auto50:50'-6" auto 13000-13999 (1937)]
PART  = "assembled";   // [assembled, body, body_1, body_2, roof, roof_1, roof_2, underframe, underframe_1, underframe_2, running_board, running_board_1, running_board_2, door, brake_wheel, splice, r_red, r_black, r_white, r_trucks]

/* [Options] */
RIBBED_SIDES  = "class";   // [class:As the class (13000-13499 flat, 13500-13999 ribbed), ribbed, flat]
ROAD_NO       = "";        // "" = the first car of the class
LETTERING     = "decal";   // [decal, raised]
SHOW_LETTERING = true;
SHOW_TRUCKS   = true;
GIGA          = false;     // big printer: G parts in one piece

/* [Print] */
MIN_WALL = 0.8;
$fn = 24;

RATIO = SCALE=="G" ? 29 : SCALE=="O" ? 48 : 87.1;
function mm(i)  = i*25.4/RATIO;
function mmt(i) = max(mm(i), MIN_WALL);
function ft(f, i=0) = f*12 + i;

// ---------------- the classes (prototype inches) ----------------
// [ 0 title, 1 OL over ends, 2 truck ctrs, 3 over strikers, 4 wheelbase, 5 IW, 6 IH side, 7 IH ctr, 8 OW (lower eave),
//   9 EAVE_LO, 10 EAVE_UP, 11 UW (roof edge), 12 RB top, 13 RB length, 14 door opening W, 15 door H, 16 door centre x
//   (+ = toward B end), 17 doors ("single" / "double"), 18 ribbed by default, 19 N ribs, 20 floor, 21 roof seams,
//   22 truck ("Bettendorf" / "Barber"), 23 first number, 24 class letters, 25 built, 26 LT WT, 27 cu ft, 28 capy,
//   29 rib end inset ]
DATA = [
 ["box50", "50'-6\" box car 50000-50474 (built Milwaukee 1941)",
  ft(50,7.8125), ft(40,7.625), ft(51,7.625), 66, ft(9,6), ft(10,9), ft(11,0.25), ft(10,1.875),
  ft(14,4.3125) - 3, ft(14,4.3125), ft(9,8.3125), ft(15,0.625), ft(52,4.125), ft(6), ft(9,6.75), 0,
  "single", true, 6, ft(3,7), 26, "Barber", "50000", "XM", "1-41", "48500", "5157", "100000", 0],
 ["merch", "50'-6\" merchandise car 50475-50499 (built Milwaukee Shops 1941)",
  ft(50,7.8125), ft(40,7.625), ft(51,7.625), 70, ft(9,6), ft(8,9), ft(9,0.25), ft(10,1.8125),
  ft(12,1.8125), ft(12,4.75), ft(9,8.28), ft(13,0.625), ft(52,4.125), ft(6), ft(6,6.9), 0,
  "single", true, 5, ft(3,7), 26, "Barber", "50475", "XME", "1-41", "50200", "4198", "100000", 0],
 ["auto40_37", "40'-6\" automobile car 6000-6499 (built Milwaukee 1937)",
  ft(40,7.8125), ft(30,7.625), ft(41,7.625), 66, ft(9,2), ft(10,4), ft(10,9.375), ft(9,9.75),
  ft(13,11.6875), ft(13,11.6875), ft(9,10), ft(14,9.9), ft(42,4.25), ft(12,11.75), ft(9,3.875), 0,
  "double", false, 6, ft(3,6.94), 22, "Bettendorf", "6000", "XA", "37", "41200", "3836", "80000", 0],
 ["auto40_42", "40'-6\" 50-ton automobile car 6500-7099 (built Milwaukee 1942-44)",
  ft(40,7.8125), ft(30,7.625), ft(41,7.625), 66, ft(9,6), ft(10,9), ft(11,0.25), ft(10,1.875),
  ft(14,1.8125), ft(14,4.3125), ft(9,8.375), ft(15,0.375), ft(42,3), ft(13,6), ft(9,6.75), -(ft(20,3.25) - ft(9,9) - ft(6,9)),
  "double", true, 6, ft(3,7), 22, "Barber", "6600", "XA", "6-43", "46800", "4136", "100000", 0],
 ["auto50", "50'-6\" automobile car 13000-13999 (built Milwaukee 1937)",
  ft(50,7.875), ft(40,7.625), ft(51,7.625), 66, ft(9,2), ft(10,4), ft(10,9.375), ft(9,9.75),
  ft(13,11.6875), ft(13,11.6875), ft(9,10), ft(14,9.94), ft(52,4.125), ft(14,11.75), ft(9,3.875), 0,
  "double", false, 6, ft(3,6.94), 26, "Barber", "13000", "XA", "37", "47300", "4783", "100000", 0]];
function row(k) = [for (r = DATA) if (r[0] == k) r][0];
R = row(CAR);
TITLE = R[1]; OL = R[2]; TRUCK_CTR = R[3]; OVER_STRIKERS = R[4]; WHEELBASE = R[5]; IW = R[6]; IH_SIDE = R[7];
IH_CTR = R[8]; OW = R[9]; EAVE_LO = R[10]; EAVE_UP = R[11]; UW = R[12]; RB_TOP = R[13]; RB_LEN = R[14];
DOOR_W = R[15]; DOOR_H = R[16]; DOOR_X = R[17]; DOORS = R[18]; N_RIBS = R[20]; FLOOR = R[21];
N_SEAMS = R[22]; TRUCK = R[23]; NO = ROAD_NO != "" ? ROAD_NO : R[24]; KLASS = R[25];
BUILT = R[26]; LTWT = R[27]; CUFT = R[28]; CAPY = R[29]; END_FLAT = R[30];
RIBBED = RIBBED_SIDES == "ribbed" ? true : RIBBED_SIDES == "flat" ? false :
         (CAR == "auto50" ? (ROAD_NO != "" && ROAD_NO >= "13500") : R[19]);
TWO_EAVES = EAVE_UP > EAVE_LO + 0.5;
WHEEL_D = 33;
CROWN = EAVE_UP + (IH_CTR - IH_SIDE) + 1.5;
SILL_BOT = FLOOR - 7;
WALL = (OW - IW)/2;
RIB_P = 1.25;
N_END_RIBS = 10;
PAD_Z = 22*29/25.4;
COUPLER_PAD_Z = 37;
PILOT_D = SCALE=="G" ? 2.5 : SCALE=="O" ? 1.6 : 1.8;
SECTIONS = (SCALE == "G" && !GIGA && mm(OL) > 340) ? 2 : 1;

// ---------------- helpers ----------------
module box(l,w,h) { translate([-l/2,-w/2,0]) cube([l,w,h]); }
module rod(p1, p2, d) { hull() { translate(p1) sphere(d=d, $fn=8); translate(p2) sphere(d=d, $fn=8); } }
module section(i) { if (SECTIONS == 1) children(); else intersection() { children(); xcut(i); } }
module xcut(i) { big = mm(ft(80)); translate([i==0 ? -big : 0, -big/2, -big/2]) cube([big, big, big]); }

// ---------------- sides ----------------
module rib2d() { polygon([[0,0],[mm(RIB_P),0],[mm(RIB_P),-mm(0.5)],[0,-mm(RIB_P*1.6)]]); }
function rib_z(i) = SILL_BOT + (EAVE_LO - SILL_BOT) * i/(N_RIBS + 1);
module side_ribs(s) {
    x0 = -OL/2 + END_FLAT + 1.5; x1 = OL/2 - END_FLAT - 1.5;
    for (i=[1:N_RIBS]) translate([mm(x0), s*mm(OW/2), mm(rib_z(i))])
        rotate([90,0,90]) linear_extrude(mm(x1-x0)) scale([s,1]) rib2d();
}
module side_posts(s) {   // flat-sheet cars: welded side posts show as narrow vertical strips      ESTIMATE spacing
    n = round(OL/30);
    for (k=[1:n-1]) let(x = -OL/2 + OL*k/n)
        if (abs(x - DOOR_X) > DOOR_W/2 + 8) translate([mm(x), s*mm(OW/2), mm(SILL_BOT + 2)])
            translate([-mm(1.5), s > 0 ? 0 : -mm(0.6), 0]) cube([mm(3), mmt(0.6), mm(EAVE_LO - SILL_BOT - 4)]);
}

// ---------------- ends ----------------
module end_ribs(e) {
    z0 = SILL_BOT + 10; z1 = EAVE_LO - 8; w = OW - 14;
    for (i=[0:N_END_RIBS-1]) {
        z = z0 + (z1-z0)*i/(N_END_RIBS-1); d = (i % 2 == 0) ? 1 : -1;
        translate([e*mm(OL/2), 0, mm(z)]) mirror([e<0?1:0,0,0]) hull() {
            translate([0, d*mm(w/2), 0]) scale([1,1,1.6]) rotate([0,90,0]) cylinder(d=mm(3.2), h=mm(2.2), $fn=12);
            translate([0, -d*mm(w/2), 0]) rotate([0,90,0]) cylinder(d=mm(0.8), h=mm(0.5), $fn=8);
        }
    }
    for (s=[-1,1]) translate([e*mm(OL/2) - (e>0?0:mm(1.5)), s*mm(OW/2 - 2), mm(SILL_BOT)]) translate([0,-mm(2),0])
        cube([mm(1.5), mm(4), mm(EAVE_LO - SILL_BOT)]);
    if (e < 0 && CAR != "merch")   // small end door, A end (all four freight classes show one)
        translate([e*mm(OL/2) - mm(1.2), 0, mm(EAVE_LO - 30)]) box(mm(2.4), mm(18.5), mm(16));
}

// ---------------- shell ----------------
module shell() {
    t = max(mm(WALL), 1.2);
    difference() {
        union() {
            translate([0,0,mm(SILL_BOT)]) box(mm(OL), mm(OW), mm(EAVE_LO - SILL_BOT));
            if (TWO_EAVES) hull() {
                translate([0,0,mm(EAVE_LO) - 0.01]) box(mm(OL), mm(OW), 0.01);
                translate([0,0,mm(EAVE_UP) - 0.01]) box(mm(OL), mm(UW), 0.01);
            }
        }
        translate([0,0,mm(SILL_BOT) - 1]) box(mm(OL) - 2*t, mm(OW) - 2*t, mm(EAVE_UP - SILL_BOT) + 2);
    }
    for (s=[-1,1]) { if (RIBBED) side_ribs(s); else side_posts(s); }
    for (e=[-1,1]) end_ribs(e);
    door_tracks(); ladders_and_grabs(); brake_housing();
    if (LETTERING == "raised") lettering();
}

// ---------------- doors ----------------
DOOR_OFF = RIB_P + 0.8;
module door_leaf(w, h, style) {   // flat on the bed: x along, y up, z out
    t = max(mm(1.75), 1.0);
    cube([mm(w), mm(h), t]);
    if (style == "panel") {        // Camel-Youngstown: corrugated, five panels                       (diagram)
        for (k=[1:4]) translate([0, mm(h*k/5) - mm(1.25), t - 0.01]) cube([mm(w), mm(2.5), mmt(0.9)]);
        for (x=[0, w-3]) translate([mm(x), 0, t - 0.01]) cube([mm(3), mm(h), mmt(0.9)]);
    } else if (style == "corrugated") {   // auto-car door with many light ribs (Youngstown)          (diagram)
        for (k=[1:14]) translate([0, mm(h*k/15) - mm(0.6), t - 0.01]) cube([mm(w), mm(1.2), mmt(0.6)]);
    } else {                       // plain sheet door with frame
        for (x=[0, w-3]) translate([mm(x), 0, t - 0.01]) cube([mm(3), mm(h), mmt(0.7)]);
        for (y=[0, h-3]) translate([0, mm(y), t - 0.01]) cube([mm(w), mm(3), mmt(0.7)]);
    }
}
function leaves() = DOORS == "single" ? [[DOOR_W + 4, "panel", 0]] :
                    [[DOOR_W/2 + 2, "corrugated", -1], [DOOR_W/2 + 2, "plain", 1]];
module door_panel() { door_leaf(leaves()[0][0], DOOR_H + 5, leaves()[0][1]); }   // print part: the first leaf
module doors_placed(s) {
    for (L = leaves()) {
        x0 = DOOR_X + (L[2] == 0 ? -L[0]/2 : L[2] < 0 ? -L[0] : 0);
        translate([mm(x0), s*mm(OW/2 + DOOR_OFF), mm(FLOOR - 3)])
            rotate([90,0,0]) translate([0,0, s>0 ? -max(mm(1.75),1.0) : 0]) mirror([0,0,s>0?0:1]) door_leaf(L[0], DOOR_H + 5, L[1]);
    }
}
module door_tracks() {
    for (s=[-1,1]) for (z=[FLOOR - 4, FLOOR + DOOR_H + 3]) translate([mm(DOOR_X), s*mm(OW/2 + RIB_P/2 + 0.4), mm(z)])
        box(mm(min(2*DOOR_W + 8, OL - 30)), mm(RIB_P + 0.8), mm(2.2));
}

// ---------------- ladders, grabs, brake ----------------
LAD_OUT = 3.5;
module ladder_side(xc, s) {
    d = mmt(0.875); y = s*mm(OW/2 + LAD_OUT);
    for (dx=[-8,8]) rod([mm(xc+dx), y, mm(SILL_BOT + 2)], [mm(xc+dx), y, mm(EAVE_LO - 3)], d);
    for (k=[0:7]) let(z = SILL_BOT + 8 + k*(EAVE_LO - SILL_BOT - 14)/7) rod([mm(xc-8), y, mm(z)], [mm(xc+8), y, mm(z)], d);
    for (z=[SILL_BOT + 4, EAVE_LO - 6]) rod([mm(xc), y, mm(z)], [mm(xc), s*mm(OW/2), mm(z)], d);
}
module ladder_end(e, yc) {
    d = mmt(0.875); x = e*mm(OL/2 + 4);
    for (dy=[-8,8]) rod([x, mm(yc+dy), mm(SILL_BOT + 2)], [x, mm(yc+dy), mm(EAVE_LO - 3)], d);
    for (k=[0:7]) let(z = SILL_BOT + 8 + k*(EAVE_LO - SILL_BOT - 14)/7) rod([x, mm(yc-8), mm(z)], [x, mm(yc+8), mm(z)], d);
}
module ladders_and_grabs() {
    ladder_side(-OL/2 + 16, 1); ladder_side(OL/2 - 16, -1);
    ladder_end(-1, -OW/2 + 16); ladder_end(1, OW/2 - 16);
    d = mmt(0.875);
    for (k=[0:2]) {
        rod([mm(OL/2 - 26), mm(OW/2 + 2.5), mm(SILL_BOT + 10 + k*18)], [mm(OL/2 - 8), mm(OW/2 + 2.5), mm(SILL_BOT + 10 + k*18)], d);
        rod([-mm(OL/2 - 26), -mm(OW/2 + 2.5), mm(SILL_BOT + 10 + k*18)], [-mm(OL/2 - 8), -mm(OW/2 + 2.5), mm(SILL_BOT + 10 + k*18)], d);
    }
    for (e=[-1,1], s=[-1,1]) translate([e*mm(OL/2 - 10), s*mm(OW/2 - 1), mm(SILL_BOT - 12)]) {
        rod([0,0,mm(12)], [0,0,0], d); rod([0,0,0], [-e*mm(12),0,0], d); rod([-e*mm(12),0,0], [-e*mm(12),0,mm(12)], d);
    }
}
module brake_housing() {
    translate([mm(OL/2 + 1), -mm(OW/2 - 22), mm(EAVE_LO - 26)]) box(mm(10), mm(12), mm(14));
    rod([mm(OL/2 + 3), -mm(OW/2 - 22), mm(SILL_BOT)], [mm(OL/2 + 3), -mm(OW/2 - 22), mm(EAVE_LO - 26)], mmt(1.25));
}
module brake_wheel() {
    d = mm(16); t = mmt(0.9);
    difference() { cylinder(d=d, h=t, $fn=48); translate([0,0,-1]) cylinder(d=d - 2*mmt(1.2), h=t+2, $fn=48); }
    for (a=[0,120,240]) rotate([0,0,a]) translate([0,-mmt(1)/2,0]) cube([d/2 - mmt(0.6), mmt(1), t]);
    cylinder(d=mmt(3), h=t*1.6);
}
module brake_wheel_placed() { translate([mm(OL/2 + 6.5), -mm(OW/2 - 22), mm(EAVE_LO - 19)]) rotate([0,90,0]) brake_wheel(); }

// ---------------- roof ----------------
function arc_pts(w, z0, zc, n=24) = [for (i=[0:n]) let(y = -w/2 + w*i/n) [y, z0 + (zc - z0)*(1 - pow(2*y/w, 2))]];
module roof2d() { polygon(concat([[-UW/2, EAVE_UP - 1.5]], arc_pts(UW, EAVE_UP, CROWN), [[UW/2, EAVE_UP - 1.5]])); }
module roof() {
    L = OL + 2; t = max(mm(WALL), 1.2);
    translate([-mm(L/2),0,0]) rotate([90,0,90]) linear_extrude(mm(L)) scale(25.4/RATIO) roof2d();
    for (k=[1:N_SEAMS-1]) translate([mm(-L/2 + L*k/N_SEAMS) - mm(1.25),0,0]) rotate([90,0,90])
        linear_extrude(mm(2.5)) scale(25.4/RATIO) offset(delta=1.0) intersection() { roof2d(); translate([-UW/2, CROWN - 8]) square([UW, 10]); }
    pw = (TWO_EAVES ? UW : OW) - 2*WALL;
    translate([0,0,mm(EAVE_UP - 1.5) - mm(3)]) box(mm(OL) - 2*t - 0.4, mm(pw) - 0.4, mm(3) + 0.01);
    for (k=[1:2:N_SEAMS-1]) translate([mm(-L/2 + L*k/N_SEAMS), 0, mm(CROWN - 1)]) box(mm(2.5), mm(16), mm(RB_TOP - CROWN - 0.5));
}
module running_board() {
    w = 20; t = max(mm(1.5), 1.0);
    difference() {
        box(mm(RB_LEN), mm(w), t);
        for (k=[1:floor(RB_LEN/4)-1]) translate([mm(-RB_LEN/2 + 4*k), 0, t - mmt(0.3)]) box(mmt(0.35), mm(w - 3), mmt(0.3) + 1);
    }
}
module running_board_placed() { translate([0,0,mm(RB_TOP) - max(mm(1.5),1.0)]) running_board(); }

// ---------------- underframe ----------------
module underframe() {
    t = max(mm(WALL), 1.2); FT = 2.75;
    translate([0,0,mm(FLOOR - FT)]) box(mm(OL) - 2*t - 0.4, mm(OW) - 2*t - 0.4, mm(FT));
    for (e=[-1,1]) {
        translate([e*mm(OL/2 + 1.5), 0, mm(SILL_BOT - 3)]) box(mm(3), mm(OW), mm(FLOOR - SILL_BOT + 3));
        translate([e*mm(OVER_STRIKERS/2 - 2.5), 0, mm(COUPLER_PAD_Z - 3)]) box(mm(5), mm(14), mm(10));
    }
    translate([0,0,mm(26)]) box(mm(OL), mm(13), mm(FLOOR - FT - 26) + 0.01);
    for (e=[-1,1]) translate([e*mm(TRUCK_CTR/2), 0, 0]) difference() {
        union() {
            translate([0,0,mm(30.5)]) box(mm(12), mm(OW) - 2*t - 0.4, mm(FLOOR - FT - 30.5) + 0.01);
            translate([0,0,mm(26)]) box(mm(12), mm(24), mm(5));
            translate([0,0,mm(PAD_Z)]) cylinder(d=mm(14), h=mm(26 - PAD_Z) + 0.01, $fn=40);
        }
        translate([0,0,mm(PAD_Z) - 1]) cylinder(d=PILOT_D, h=mm(FLOOR - PAD_Z), $fn=16);
    }
    for (x=[-0.36, -0.18, 0.18, 0.36]) translate([mm(x*OL),0,mm(33)]) box(mm(8), mm(OW) - 2*t - 0.4, mm(FLOOR - FT - 33) + 0.01);
    for (e=[-1,1]) translate([e*mm(OL/2 - 8), 0, mm(COUPLER_PAD_Z)]) difference() {
        box(mm(16), mm(13), mm(FLOOR - FT - COUPLER_PAD_Z) + 0.01);
        translate([0,0,-1]) cylinder(d=PILOT_D, h=mm(10), $fn=16);
    }
    translate([-mm(40), mm(22), mm(31)]) rotate([0,90,0]) cylinder(d=mm(14), h=mm(48), $fn=24);
    translate([ mm(18), mm(22), mm(30)]) box(mm(12), mm(10), mm(10));
    translate([ mm(40), -mm(20), mm(31)]) rotate([0,90,0]) cylinder(d=mm(10), h=mm(14), $fn=24);
    if (CAR == "merch") for (e=[-1,1]) translate([e*mm(OL/2 - 2), -mm(20), mm(30)]) rotate([0,90,0]) cylinder(d=mm(3), h=mm(10), center=true);  // steam line
}
module splice() { cube([mm(24), mm(EAVE_LO - SILL_BOT - 12), max(mm(1), 1.0)]); }

// ---------------- lettering (white) ----------------
// Same scheme as the 1944 builder's photo of rib side box car 21329 (MPL 8669) - ESTIMATE for these classes (TDQ-967).
F_SERIF = "Liberation Serif:style=Bold"; F_SANS = "Liberation Sans:style=Bold"; F_SCRIPT = "Liberation Serif:style=Bold Italic";
LEFT_X  = (-OL/2 + (DOOR_X - DOOR_W/2 - (DOORS=="double" ? 0 : 2)))/2;
RIGHT_X = (OL/2 + (DOOR_X + DOOR_W/2))/2;
CAP_BIG = min(7, (EAVE_LO - SILL_BOT)/(N_RIBS + 1) * 0.4);
function fdim(i) = str(floor(i/12), "-", round(i - 12*floor(i/12)));
LETTERS = [
    ["THE", "serif", CAP_BIG*0.72, LEFT_X, 6, 0], ["MILWAUKEE", "serif", CAP_BIG, LEFT_X, 5, 0], ["ROAD", "serif", CAP_BIG*0.72, LEFT_X, 4, 0],
    ["MILW", "serif", CAP_BIG, LEFT_X, 3, 0], [NO, "serif", CAP_BIG, LEFT_X, 2, 0],
    [str("CAPY ", CAPY), "sans", 2, LEFT_X, 1, 3.2], [str("LT WT ", LTWT, " NEW ", BUILT), "sans", 2, LEFT_X, 1, -1.6],
    [CAR == "merch" ? "MERCHANDISE" : (DOORS == "double" ? "AUTOMOBILE" : "ROUTE OF"), "serif", CAP_BIG*0.72, RIGHT_X, 6, 0],
    [DOORS == "double" || CAR == "merch" ? "" : "THE Hiawathas", "script", CAP_BIG, RIGHT_X, 5, 0],
    [str("IL ", fdim(OL - 1.8)), "sans", 2.5, RIGHT_X + 20, 2, 5.4], [str("IW ", fdim(IW)), "sans", 2.5, RIGHT_X + 20, 2, 1.8],
    [str("IH ", fdim(IH_SIDE)), "sans", 2.5, RIGHT_X + 20, 2, -1.8], [str("CU FT ", CUFT), "sans", 2.5, RIGHT_X + 20, 2, -5.4],
    [KLASS, "serif", 5, RIGHT_X + 20, 1, 3], [str("BLT ", BUILT), "sans", 2.5, RIGHT_X + 20, 1, -3]];
function row_z(r) = let(rr = min(r, N_RIBS)) (rib_z(rr) + (rr < N_RIBS ? rib_z(rr+1) : EAVE_LO))/2 - (rr == N_RIBS ? RIB_P : 0);
function fnt(f) = f == "serif" ? F_SERIF : f == "sans" ? F_SANS : F_SCRIPT;
module letter_text(t, f, cap) {
    if (t != "") linear_extrude(max(mm(0.3), LETTERING == "raised" ? 0.4 : 0.15))
        text(t, size=mm(cap)/0.72, font=fnt(f), halign="center", valign="center");
}
module lettering() {
    for (s=[-1,1]) for (L = LETTERS) if ((L[4] <= N_RIBS || L[4] == 6) && !(N_RIBS < 6 && L[0] == "THE")) {
        x = (s < 0 ? 1 : -1) * L[3];
        translate([mm(x), s*mm(OW/2) - (s<0 ? 0.01 : -0.01), mm(row_z(L[4]) + L[5])])
            rotate([90, 0, s < 0 ? 0 : 180]) translate([0,0,-0.01]) letter_text(L[0], L[1], L[2]);
    }
    for (e=[-1,1]) for (L = [["MILW", 6], [NO, 0]])
        translate([e*mm(OL/2 + 2.3), e*mm(OW/2 - 30), mm(EAVE_LO - 20 + L[1])]) rotate([90, 0, e > 0 ? 90 : -90]) letter_text(L[0], "serif", 4);
}

// ---------------- stand-in truck ----------------
module truck() {
    wr = mm(WHEEL_D)/2; gauge = SCALE=="G" ? 45 : SCALE=="O" ? 31.75 : 16.5;
    for (x=[-1,1]) translate([x*mm(WHEELBASE)/2,0,wr]) rotate([90,0,0]) {
        for (s=[-1,1]) translate([0,0,s*gauge/2]) cylinder(r=wr, h=mmt(5), center=true, $fn=40);
        cylinder(d=mmt(5), h=gauge+mm(8), center=true);
    }
    for (s=[-1,1]) translate([0, s*(gauge/2 + mm(6)), 0]) {
        hull() { translate([-mm(WHEELBASE)/2 - mm(6), 0, wr - mm(4)]) box(mm(10), mmt(4), mm(10));
                 translate([mm(WHEELBASE)/2 + mm(6), 0, wr - mm(4)]) box(mm(10), mmt(4), mm(10)); }
        translate([0,0,mm(5)]) box(mm(18), mmt(4), mm(20));
    }
    translate([0,0,mm(PAD_Z) - mm(8)]) box(mm(12), gauge + mm(10), mm(8));
}

module red_all() { shell(); roof(); running_board_placed(); for (s=[-1,1]) doors_placed(s); }
module assembled() {
    color("#7A2A1E") red_all();
    color("#6E2418") brake_wheel_placed();
    color("#1E1E1E") underframe();
    if (SHOW_LETTERING && LETTERING != "raised") color("#EDEDE6") lettering();
    if (SHOW_TRUCKS) color("#2A2A2A") for (e=[-1,1]) translate([e*mm(TRUCK_CTR)/2,0,0]) truck();
}

echo(str("MILW ", TITLE, ", ", SCALE, " 1:", RATIO, ": ", round(mm(OL)), " mm over ends, ", SECTIONS, " section(s); sides ",
         RIBBED ? "ribbed" : "flat sheet", "; trucks: ", SCALE=="HO" ? "bought HO trucks" : str("print RSW_Truck_", TRUCK)));

Z_SHELL = mm(SILL_BOT);
if      (PART=="assembled")       assembled();
else if (PART=="body")            translate([0,0,-Z_SHELL]) shell();
else if (PART=="body_1")          section(0) translate([0,0,-Z_SHELL]) shell();
else if (PART=="body_2")          section(1) translate([0,0,-Z_SHELL]) shell();
else if (PART=="roof")            translate([0,0,-mm(EAVE_UP - 1.5)]) roof();
else if (PART=="roof_1")          section(0) translate([0,0,-mm(EAVE_UP - 1.5)]) roof();
else if (PART=="roof_2")          section(1) translate([0,0,-mm(EAVE_UP - 1.5)]) roof();
else if (PART=="underframe")      rotate([180,0,0]) translate([0,0,-mm(FLOOR)]) underframe();
else if (PART=="underframe_1")    section(0) rotate([180,0,0]) translate([0,0,-mm(FLOOR)]) underframe();
else if (PART=="underframe_2")    section(1) rotate([180,0,0]) translate([0,0,-mm(FLOOR)]) underframe();
else if (PART=="running_board")   running_board();
else if (PART=="running_board_1") section(0) running_board();
else if (PART=="running_board_2") section(1) running_board();
else if (PART=="door")            door_panel();
else if (PART=="brake_wheel")     brake_wheel();
else if (PART=="splice")          splice();
else if (PART=="r_red")           { red_all(); brake_wheel_placed(); }
else if (PART=="r_black")         underframe();
else if (PART=="r_white")         { if (SHOW_LETTERING) lettering(); }
else if (PART=="r_trucks")        for (e=[-1,1]) translate([e*mm(TRUCK_CTR)/2,0,0]) truck();
