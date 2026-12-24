// =====================================================================
// Rib Side Works - Milwaukee Road 40'-6" rib side box car
// Built by the Milwaukee Road at its Milwaukee Shops.
//
// SERIES = "1939"  cars 18000-21187 (FC-01): 18000-19187 built 1939, 19188-21187 built 1940.
//                  Full-length welded ribs, Bettendorf trucks, Camel / Creco side doors,
//                  steel running board 18000-18499 and 20438-21187, wood 18500-20437.
//                  Survivor: 19331 at IRM (built Feb 1940).
// SERIES = "1944"  cars 21188-22187 (FC-02): built Milwaukee 1944. Wider and taller inside,
//                  ribs stop short of the ends, five-panel door, Barber stabilized trucks,
//                  Ajax hand brake.
//
// SOURCES: MPL Milwaukee Road Archives, "Freight Equipment Diagrams of Cars, ca. 1940"
//   p.19 (MilwRoad 6783) and p.22 (MilwRoad 6785) - all dimensions marked (diagram) come
//   from those pages. Everything marked ESTIMATE was read off the side and end views or
//   guessed; see the TDQs in notes/Research_Notes.md (40 ft rib side box car).
//   Builder's photos 21329, 21376, 21520 (MPL 8669, 8661, 8663, 8666, June-July 1944) are
//   the next check for the 1944 car.
//
// This copy: HO scale, series 1939. Made from scad/source/MILW_40ft_rib_side_boxcar.scad
//   (in the 18000-21187 folder) - change the source and remake, not this copy.
// v3 23 Dec 2026 - lettering one panel lower (top panel empty) and ribs to the ends on the 1944 cars,
//   from the Color Guide Vol 2 photos of 18094, 19945 and 21571 (TDQ-953, 955, 963).
// v2 17 Dec 2026 - lettering from the MPL builder's photo of 21329 (MilwRoad 8669, June 26 1944):
//   THE / MILWAUKEE / ROAD / MILW / number left of the door, ROUTE OF / THE Hiawathas right of it,
//   capacity, dimensions, XM, BLT date. The 1939-40 cars get the same layout with their own figures
//   (ESTIMATE - no 1939-40 photo checked yet, TDQ-963). Decal sheets: scad/make_ribside_decals.py.
// v1 17 Dec 2026 - first model.
//
// Stand-alone kit file: no libraries needed.  OpenSCAD 2021+.
// Trucks: print the shared truck library trucks in G and O
//   (RSW / export / Trucks / Freight Bettendorf 5 ft 6 in (caboose) for 1939,
//    Freight Barber stabilized 5 ft 6 in (40 ft boxcars) for 1944); HO uses bought trucks.
//   The body bolster centre pad sits 22 mm above the rail in G (13.3 mm in O), on the truck
//   library's centre plate; the pivot screw goes up into the pilot hole.
// Couplers: Kadee pads under each end of the centre sill - shim to a Kadee height gauge.
// Lettering: decals (no raised letters).
// Contact: ribsideworks@gmail.com
// =====================================================================

/* [Scale and part] */
SCALE  = "HO";          // [G:G 1:29, O:O 1:48, HO:HO 1:87]
SERIES = "1939";       // [1939:18000-21187 (1939-40), 1944:21188-22187 (1944)]
PART   = "assembled";  // [assembled, body, body_1, body_2, roof, roof_1, roof_2, underframe, underframe_1, underframe_2, running_board, running_board_1, running_board_2, door, brake_wheel, splice, r_red, r_black, r_white, r_trucks]

/* [Options] */
RUNNING_BOARD = "steel";  // [steel:Steel (18000-18499, 20438-21187, all 1944), wood:Wood (18500-20437)]
END_DOOR      = true;     // small lumber door in the A end (1939 diagram: 18 1/2 in wide)
SHOW_TRUCKS   = true;     // stand-in trucks in the assembled view
ROAD_NO       = "";       // car number; "" = 19331 (1939, the IRM car) or 21329 (1944, the builder's photo)
LETTERING     = "decal";  // [decal:Decals - plain print parts, raised:Raised printed letters on the body]
SHOW_LETTERING = true;    // white lettering in the assembled view and renders
GIGA          = false;    // true = big printer (Elegoo Giga): G parts in one piece

/* [Print] */
MIN_WALL = 0.8;        // mm, smallest printable feature

$fn = 24;

// ---------------- scale ----------------
RATIO = SCALE=="G" ? 29 : SCALE=="O" ? 48 : 87.1;
function mm(inch)  = inch*25.4/RATIO;           // prototype inches -> model mm
function mmt(inch) = max(mm(inch), MIN_WALL);   // thin parts never below MIN_WALL
function ft(f, i=0) = f*12 + i;
S39 = SERIES == "1939";
SECTIONS = (SCALE == "G" && !GIGA) ? 2 : 1;     // G is 427 mm long: two pieces on a 350 mm bed

// ---------------- prototype dimensions (inches) ----------------
OL        = ft(40, 7.875);                  // over steel ends                           (diagram p.19)
TRUCK_CTR = ft(30, 7.625);                  // truck centres                             (diagram)
OVER_STRIKERS = ft(41, 7.625);              // over striking castings                    (diagram)
WHEELBASE = 66;  WHEEL_D = 33;              // 5'-6" trucks, 33 in wheels                 (diagram)
FLOOR     = ft(3, 7);                       // rail to floor                             (diagram)
IW        = S39 ? ft(9, 2) : ft(9, 6);      // width inside                              (diagram)
IH_SIDE   = S39 ? ft(10, 6) : ft(10, 9);    // height inside at side                     (diagram)
IH_CTR    = S39 ? ft(10, 11.25) : ft(11, 0.25);   // height inside at centre             (diagram)
OW        = S39 ? ft(9, 9.875) : ft(10, 1.875);   // over side sheets. 1939-40: 1944 width less 4 in (EXW 10-4 vs 10-8 and IW 9-2 vs 9-6, Color Guide photos; TDQ-954 12/23). 1944: width over eaves lower (diagram);
EAVE_LO   = S39 ? ft(14, 0.72) : ft(14, 1.8125);  // height over eaves (lower)               (diagram)
EAVE_UP   = S39 ? EAVE_LO : ft(14, 4.8125);       // 1944: upper eave                       (diagram)
UW        = S39 ? OW + 2 : ft(9, 8.406);          // roof width at its edge. 1944: width over eaves upper (diagram)
RB_TOP    = S39 ? ft(14, 11.625) : ft(15, 1);     // top of running board                   (diagram)
RB_LEN    = S39 ? ft(42, 4.125) : ft(42, 3);      // over running board                     (diagram)
DOOR_W    = ft(6);  DOOR_H = ft(9, 6.75);         // side door opening                      (diagram)
CROWN     = EAVE_UP + (IH_CTR - IH_SIDE) + 1.5;   // outside roof crown (1.5 in roof framing ESTIMATE)
SILL_BOT  = 36;          // bottom of the side sheet / side sill              ESTIMATE
WALL      = (OW - IW)/2; // side wall thickness (lining, posts, sheet)
N_RIBS    = 6;           // horizontal ribs per side                         ESTIMATE from the side views
RIB_P     = 1.25;        // how far a rib stands out from the sheet          ESTIMATE
END_FLAT  = 0;             // ribs run to the corner posts on both series (Color Guide Vol 2 photos of 18094 and 21571, TDQ-955, 12/23)
N_SEAMS   = 22;          // raised roof panel seams                          ESTIMATE from the side view
N_END_RIBS = 10;         // Dreadnaught end ribs, alternating taper          ESTIMATE (5/5 end)
PAD_Z     = 22*29/25.4;  // body bolster centre pad: 22 mm above rail in G = 25.1 in (truck library)
COUPLER_PAD_Z = 37;      // underside of the Kadee pad                       ESTIMATE - shim to gauge
PILOT_D   = SCALE=="G" ? 2.5 : SCALE=="O" ? 1.6 : 1.8;   // mm, pilot hole for the truck pivot screw

// ---------------- small helpers ----------------
module box(l,w,h) { translate([-l/2,-w/2,0]) cube([l,w,h]); }
module rod(p1, p2, d) { hull() { translate(p1) sphere(d=d, $fn=8); translate(p2) sphere(d=d, $fn=8); } }
module section(i) { if (SECTIONS == 1) children(); else intersection() { children(); xcut(i); } }
module xcut(i) {    // simple: 2 sections cut at x = 0
    big = mm(ft(80));
    translate([i==0 ? -big : 0, -big/2, -big/2]) cube([big, big, big]);
}

// ---------------- side ribs ----------------
module rib2d() { polygon([[0,0],[mm(RIB_P),0],[mm(RIB_P),-mm(0.5)],[0,-mm(RIB_P*1.6)]]); }   // flat top, sloped underside (prints upright)
function rib_z(i) = SILL_BOT + (EAVE_LO - SILL_BOT) * i/(N_RIBS + 1);
module side_ribs(s) {   // s = +1 / -1 side
    x0 = -OL/2 + END_FLAT + 1.5;
    x1 =  OL/2 - END_FLAT - 1.5;
    for (i=[1:N_RIBS]) translate([mm(x0), s*mm(OW/2), mm(rib_z(i))])
        rotate([90,0,90]) linear_extrude(mm(x1-x0)) scale([s,1]) rib2d();
}

// ---------------- ends (Dreadnaught) ----------------
module end_ribs(e) {    // e = -1 A end, +1 B end
    n = N_END_RIBS; z0 = SILL_BOT + 10; z1 = EAVE_LO - 8;
    w = OW - 14;
    for (i=[0:n-1]) {
        z = z0 + (z1-z0)*i/(n-1);
        d = (i % 2 == 0) ? 1 : -1;             // alternate the wide end left / right
        translate([e*mm(OL/2), 0, mm(z)]) mirror([e<0?1:0,0,0]) hull() {
            translate([0, d*mm(w/2), 0]) scale([1,1,1.6]) rotate([0,90,0]) cylinder(d=mm(3.2), h=mm(2.2), $fn=12);
            translate([0, -d*mm(w/2), 0]) rotate([0,90,0]) cylinder(d=mm(0.8), h=mm(0.5), $fn=8);
        }
    }
    // W-section corner posts
    for (s=[-1,1]) translate([e*mm(OL/2) - (e>0?0:mm(1.5)), s*mm(OW/2 - 2), mm(SILL_BOT)]) translate([0,-mm(2),0]) cube([mm(1.5), mm(4), mm(EAVE_LO - SILL_BOT)]);
    if (e < 0 && END_DOOR && S39)   // small lumber door in the A end, near the top        ESTIMATE size 18 1/2 x 16
        translate([e*mm(OL/2) - mm(1.2), 0, mm(EAVE_LO - 30)]) box(mm(1.2)*2, mm(18.5), mm(16));
}

// ---------------- body shell (sides + ends, open top and bottom) ----------------
module shell() {
    t = max(mm(WALL), 1.2);                       // print wall
    difference() {
        union() {
            translate([0,0,mm(SILL_BOT)]) box(mm(OL), mm(OW), mm(EAVE_LO - SILL_BOT));
            if (!S39) hull() {                     // 1944: sloping band from the lower to the upper eave
                translate([0,0,mm(EAVE_LO) - 0.01]) box(mm(OL), mm(OW), 0.01);
                translate([0,0,mm(EAVE_UP) - 0.01]) box(mm(OL), mm(UW), 0.01);
            }
        }
        translate([0,0,mm(SILL_BOT) - 1]) box(mm(OL) - 2*t, mm(OW) - 2*t, mm(EAVE_UP - SILL_BOT) + 2);
    }
    for (s=[-1,1]) side_ribs(s);
    for (e=[-1,1]) end_ribs(e);
    door_tracks();
    ladders_and_grabs();
    brake_housing();
    if (LETTERING == "raised") lettering();
}


// ---------------- lettering (white) ----------------
// One table for the model and the decal sheets (make_ribside_decals.py copies it - keep them the same).
// Each row: [text, font, cap height in, centre x in, panel row, line offset in]. Panel rows count up from
// the side sill: row r is the flat panel between rib r and rib r+1 (row 6 = top panel under the eave).
// x is for the side with the B end (hand brake) on the right; the other side is mirrored.
NO        = ROAD_NO != "" ? ROAD_NO : (S39 ? "19331" : "21329");
F_SERIF   = "Liberation Serif:style=Bold";
F_SANS    = "Liberation Sans:style=Bold";
F_SCRIPT  = "Liberation Serif:style=Bold Italic";   // stand-in for the Hiawathas script (TDQ-964)
// Panel rows count from 0 = the panel above the side sill; the top panel (6) is left empty, as on 18094, 19945, 21571 (TDQ-953/963, 12/23)
LETTERS = [
    ["THE",        "serif", 5,  -142, 5, 0],
    ["MILWAUKEE",  "serif", 7,  -142, 4, 0],
    ["ROAD",       "serif", 5,  -142, 3, 0],
    ["MILW",       "serif", 7,  -142, 2, 0],
    [NO,           "serif", 7,  -142, 1, 0],
    [S39 ? "CAPY 100000" : "CAPY 100000",          "sans", 2, -142, 0,  3.2],
    [S39 ? "LD LMT 126200" : "LD LMT 126800",      "sans", 2, -142, 0,  0],
    [S39 ? "LT WT 42800 NEW 2-40" : "LT WT 42200 NEW 6-44", "sans", 2, -142, 0, -3.2],
    ["ROUTE OF",   "serif", 5,   130, 5, 0],
    ["THE",        "serif", 5,    78, 4, -1],
    ["Hiawathas",  "script", 8,  150, 4, 0],
    [S39 ? "EXW 10-4  H 13-6" : "EXW 10-8  H 13-6",  "sans", 2.5, 196, 2,  2],   // 1939-40: EXW 10-4 read on 19945 (H figure unreadable)
    [S39 ? "EW 9-10  H 14-1"  : "EW 9-9  H 14-5",    "sans", 2.5, 196, 2, -2],
    ["IL 40-6",    "sans", 2.5,  190, 1,  5.4],
    [S39 ? "IW 9-2" : "IW 9-6",          "sans", 2.5, 190, 1,  1.8],
    [S39 ? "IH 10-6" : "IH 10-9",        "sans", 2.5, 190, 1, -1.8],
    [S39 ? "CU FT 3898" : "CU FT 4136",  "sans", 2.5, 190, 1, -5.4],
    ["XM",         "serif", 5,   196, 0,  3],
    [S39 ? "BLT 2-40" : "BLT 6-44",      "sans", 2.5, 196, 0, -3],
    ["1-W-WRT STL WHEELS", "sans", 2,  112, 0, -3]];
END_LETTERS = [["MILW", 4, 6], [NO, 4, 0]];          // on each end, high, near the corner without the ladder
function row_z(r) = (rib_z(r) + (r < N_RIBS ? rib_z(r+1) : EAVE_LO))/2 - (r == N_RIBS ? RIB_P : 0);
function fnt(f) = f == "serif" ? F_SERIF : f == "sans" ? F_SANS : F_SCRIPT;
LET_T = 0.3;                                         // letters stand 0.3 in proud (min wall applies)
module letter_text(t, f, cap) {
    linear_extrude(max(mm(LET_T), LETTERING == "raised" ? 0.4 : 0.15))
        text(t, size=mm(cap)/0.72, font=fnt(f), halign="center", valign="center");
}
module lettering() {
    for (s=[-1,1]) for (L = LETTERS) {
        x = (s < 0 ? 1 : -1) * L[3];
        translate([mm(x), s*mm(OW/2) - (s<0 ? 0.01 : -0.01), mm(row_z(L[4]) + L[5])])
            rotate([90, 0, s < 0 ? 0 : 180]) translate([0,0,-0.01]) letter_text(L[0], L[1], L[2]);
    }
    for (e=[-1,1]) for (L = END_LETTERS)
        translate([e*mm(OL/2 + 2.3), e*mm(OW/2 - 30), mm(EAVE_LO - 20 + L[2])])
            rotate([90, 0, e > 0 ? 90 : -90]) letter_text(L[0], "serif", L[1]);
}

// ---------------- side door ----------------
DOOR_OFF = RIB_P + 0.8;                   // door face stands clear of the ribs
module door_panel() {   // flat on the bed, outside face up: x along the car, y up the door, z out
    w = DOOR_W + 4; h = DOOR_H + 5; t = max(mm(1.75), 1.0);
    cube([mm(w), mm(h), t]);
    if (S39) {   // Camel / Creco door: plain, three light beads                      ESTIMATE
        for (k=[1:3]) translate([0, mm(h*k/4) - mm(0.75), t - 0.01]) cube([mm(w), mm(1.5), mmt(0.5)]);
    } else {     // 1944: five-panel door (four ribs and a frame)                      (diagram p.22)
        for (k=[1:4]) translate([0, mm(h*k/5) - mm(1.25), t - 0.01]) cube([mm(w), mm(2.5), mmt(0.9)]);
        for (x=[0, w - 3]) translate([mm(x), 0, t - 0.01]) cube([mm(3), mm(h), mmt(0.9)]);
    }
}
module door_placed(s) {
    translate([-mm(DOOR_W/2 + 2), s*mm(OW/2 + DOOR_OFF), mm(FLOOR - 3)])
        rotate([90,0,0]) translate([0,0, s>0 ? -max(mm(1.75),1.0) : 0]) mirror([0,0,s>0?0:1]) door_panel();
}
module door_tracks() {
    for (s=[-1,1]) for (z=[FLOOR - 4, FLOOR + DOOR_H + 3]) translate([0, s*mm(OW/2 + RIB_P/2 + 0.4), mm(z)])
        box(mm(2*DOOR_W + 8), mm(RIB_P + 0.8), mm(2.2));
}

// ---------------- ladders, grabs, stirrups, hand brake ----------------
LAD_OUT = 3.5;   // ladder stand-off (width over ladders 10'-4 15/16" on p.19)
module ladder_side(xc, s) {   // vertical ladder on a side, centred at xc
    d = mmt(0.875); y = s*mm(OW/2 + LAD_OUT);
    for (dx=[-8,8]) rod([mm(xc+dx), y, mm(SILL_BOT + 2)], [mm(xc+dx), y, mm(EAVE_LO - 3)], d);
    for (k=[0:7]) let(z = SILL_BOT + 8 + k*(EAVE_LO - SILL_BOT - 14)/7) rod([mm(xc-8), y, mm(z)], [mm(xc+8), y, mm(z)], d);
    for (z=[SILL_BOT + 4, EAVE_LO - 6]) rod([mm(xc), y, mm(z)], [mm(xc), s*mm(OW/2), mm(z)], d);   // standoffs
}
module ladder_end(e, yc) {
    d = mmt(0.875); x = e*mm(OL/2 + 4);
    for (dy=[-8,8]) rod([x, mm(yc+dy), mm(SILL_BOT + 2)], [x, mm(yc+dy), mm(EAVE_LO - 3)], d);
    for (k=[0:7]) let(z = SILL_BOT + 8 + k*(EAVE_LO - SILL_BOT - 14)/7) rod([x, mm(yc-8), mm(z)], [x, mm(yc+8), mm(z)], d);
}
module grab(p, len, dir) { d = mmt(0.875); rod(p, p + dir*mm(len), d); }
module ladders_and_grabs() {
    // ladders at diagonal corners on the sides and on the ends                         ESTIMATE layout
    ladder_side(-OL/2 + 16,  1);
    ladder_side( OL/2 - 16, -1);
    ladder_end(-1, -OW/2 + 16);
    ladder_end( 1,  OW/2 - 16);
    // grab irons at the other corners
    for (k=[0:2]) {
        grab([mm(OL/2 - 26), mm(OW/2 + 2.5), mm(SILL_BOT + 10 + k*18)], 18, [1,0,0]);
        grab([-mm(OL/2 - 26), -mm(OW/2 + 2.5), mm(SILL_BOT + 10 + k*18)], 18, [-1,0,0]);
    }
    // sill steps (stirrups) at each corner
    for (e=[-1,1], s=[-1,1]) translate([e*mm(OL/2 - 10), s*mm(OW/2 - 1), mm(SILL_BOT - 12)]) {
        d = mmt(0.875);
        rod([0,0,mm(12)], [0,0,0], d); rod([0,0,0], [-e*mm(12),0,0], d); rod([-e*mm(12),0,0], [-e*mm(12),0,mm(12)], d);
    }
}
module brake_housing() {   // geared hand brake (Universal / Equipco 1939, Ajax 1944) on the B end, high, near the -Y corner
    translate([mm(OL/2 + 1), -mm(OW/2 - 22), mm(EAVE_LO - 26)]) box(mm(5)*2, mm(12), mm(14));
    rod([mm(OL/2 + 3), -mm(OW/2 - 22), mm(SILL_BOT)], [mm(OL/2 + 3), -mm(OW/2 - 22), mm(EAVE_LO - 26)], mmt(1.25));   // chain casing
}
module brake_wheel() {   // separate print, flat: 16 in wheel, 3 spokes
    d = mm(16); t = mmt(0.9);
    difference() { cylinder(d=d, h=t, $fn=48); translate([0,0,-1]) cylinder(d=d - 2*mmt(1.2), h=t+2, $fn=48); }
    for (a=[0,120,240]) rotate([0,0,a]) translate([0,-mmt(1)/2,0]) cube([d/2 - mmt(0.6), mmt(1), t]);
    cylinder(d=mmt(3), h=t*1.6);
}
module brake_wheel_placed() {
    translate([mm(OL/2 + 6.5), -mm(OW/2 - 22), mm(EAVE_LO - 19)]) rotate([0,90,0]) brake_wheel();
}

// ---------------- roof (separate print) ----------------
function arc_pts(w, z0, zc, n=24) = [for (i=[0:n]) let(y = -w/2 + w*i/n) [y, z0 + (zc - z0)*(1 - pow(2*y/w, 2))]];
module roof2d() { polygon(concat([[-UW/2, EAVE_UP - 1.5]], arc_pts(UW, EAVE_UP, CROWN), [[UW/2, EAVE_UP - 1.5]])); }
module roof() {   // in place, z in model mm
    L = OL + 2;
    t = max(mm(WALL), 1.2);
    // body
    translate([-mm(L/2),0,0]) rotate([90,0,90]) linear_extrude(mm(L)) scale(25.4/RATIO) roof2d();
    // panel seams across the roof
    for (k=[1:N_SEAMS-1]) translate([mm(-L/2 + L*k/N_SEAMS) - mm(1.25),0,0]) rotate([90,0,90])
        linear_extrude(mm(2.5)) scale(25.4/RATIO) offset(delta=1.0) intersection() { roof2d(); translate([-UW/2, CROWN - 8]) square([UW, 10]); }
    // locating plug: fits inside the shell top
    translate([0,0,mm(EAVE_UP - 1.5) - mm(3)]) box(mm(OL) - 2*t - 0.4, mm(S39 ? OW : UW) - 2*t - 0.4 - (S39 ? 0 : 2*mm(OW-UW)/2), mm(3) + 0.01);
    // running board saddles
    for (k=[1:2:N_SEAMS-1]) translate([mm(-L/2 + L*k/N_SEAMS), 0, mm(CROWN - 1)]) box(mm(2.5), mm(16), mm(RB_TOP - CROWN - 1.5 + 1));
}
module running_board() {   // flat on the bed (separate print)
    w = 20; t = max(mm(1.5), 1.0);
    difference() {
        box(mm(RB_LEN), mm(w), t);
        if (RUNNING_BOARD == "wood")     // three boards
            for (y=[-w/6, w/6]) translate([0, mm(y), t - mmt(0.3)]) box(mm(RB_LEN) + 1, mmt(0.3), mmt(0.3) + 1);
        else                              // steel grating: cross grooves                   ESTIMATE pattern
            for (k=[1:floor(RB_LEN/4)-1]) translate([mm(-RB_LEN/2 + 4*k), 0, t - mmt(0.3)]) box(mmt(0.35), mm(w - 3), mmt(0.3) + 1);
    }
}
module running_board_placed() { translate([0,0,mm(RB_TOP) - max(mm(1.5),1.0)]) running_board(); }

// ---------------- underframe (separate print) ----------------
module underframe() {   // in place
    t = max(mm(WALL), 1.2);
    FT = 2.75;                                                      // floor thickness
    // floor plate, fits inside the shell
    translate([0,0,mm(FLOOR - FT)]) box(mm(OL) - 2*t - 0.4, mm(OW) - 2*t - 0.4, mm(FT));
    // end sills with striking castings (outside the ends)
    for (e=[-1,1]) {
        translate([e*mm(OL/2 + 1.5), 0, mm(SILL_BOT - 3)]) box(mm(3), mm(OW), mm(FLOOR - SILL_BOT + 3));
        translate([e*mm(OVER_STRIKERS/2 - 2.5), 0, mm(COUPLER_PAD_Z - 3)]) box(mm(5), mm(14), mm(10));
    }
    // centre sill
    translate([0,0,mm(26)]) box(mm(OL), mm(13), mm(FLOOR - FT - 26) + 0.01);
    // body bolsters: deep at the centre, shallow over the truck sideframes (27 in)
    for (e=[-1,1]) translate([e*mm(TRUCK_CTR/2), 0, 0]) difference() {
        union() {
            translate([0,0,mm(30.5)]) box(mm(12), mm(OW) - 2*t - 0.4, mm(FLOOR - FT - 30.5) + 0.01);
            translate([0,0,mm(26)]) box(mm(12), mm(24), mm(5));
            translate([0,0,mm(PAD_Z)]) cylinder(d=mm(14), h=mm(26 - PAD_Z) + 0.01, $fn=40);     // centre pad
        }
        translate([0,0,mm(PAD_Z) - 1]) cylinder(d=PILOT_D, h=mm(FLOOR - PAD_Z), $fn=16);         // pivot screw pilot
    }
    // crossbearers
    for (x=[-130, -65, 65, 130]) translate([mm(x),0,mm(33)]) box(mm(8), mm(OW) - 2*t - 0.4, mm(FLOOR - FT - 33) + 0.01);
    // Kadee pads under the centre sill ends
    for (e=[-1,1]) translate([e*mm(OL/2 - 8), 0, mm(COUPLER_PAD_Z)]) difference() {
        box(mm(16), mm(13), mm(26 - COUPLER_PAD_Z + 0.01 + 0) + mm(FLOOR - FT - 26));
        translate([0,0,-1]) cylinder(d=PILOT_D, h=mm(10), $fn=16);
    }
    // AB brake: reservoir, valve, cylinder
    translate([-mm(40), mm(22), mm(31)]) rotate([0,90,0]) cylinder(d=mm(14), h=mm(48), $fn=24);
    translate([ mm(18), mm(22), mm(30)]) box(mm(12), mm(10), mm(10));
    translate([ mm(40), -mm(20), mm(31)]) rotate([0,90,0]) cylinder(d=mm(10), h=mm(14), $fn=24);
}

// ---------------- splice plates (G two-piece) ----------------
module splice() {   // print 2 for the sides, 1 for the roof underside, 1 for the floor
    cube([mm(24), mm(EAVE_LO - SILL_BOT - 12), max(mm(1), 1.0)]);
}

// ---------------- stand-in truck (display only - print the library truck) ----------------
module truck() {
    wr = mm(WHEEL_D)/2;
    gauge = SCALE=="G" ? 45 : SCALE=="O" ? 31.75 : 16.5;
    for (x=[-1,1]) translate([x*mm(WHEELBASE)/2,0,wr]) rotate([90,0,0]) {
        for (s=[-1,1]) translate([0,0,s*gauge/2]) cylinder(r=wr, h=mmt(5), center=true, $fn=40);
        cylinder(d=mmt(5), h=gauge+mm(8), center=true);
    }
    for (s=[-1,1]) translate([0, s*(gauge/2 + mm(6)), 0]) {
        hull() { translate([-mm(WHEELBASE)/2 - mm(6), 0, wr - mm(4)]) box(mm(10), mmt(4), mm(10));
                 translate([mm(WHEELBASE)/2 + mm(6) - mm(0), 0, wr - mm(4)]) box(mm(10), mmt(4), mm(10)); }
        translate([0,0,mm(5)]) box(mm(S39 ? 22 : 18), mmt(4), mm(20));
    }
    translate([0,0,mm(PAD_Z) - mm(8)]) box(mm(12), gauge + mm(10), mm(8));
}

// ---------------- layout ----------------
module body_all() { shell(); }
module red_all()   { shell(); roof(); running_board_placed(); for (s=[-1,1]) door_placed(s); }
module assembled() {
    color("#7A2A1E") red_all();
    color("#6E2418") brake_wheel_placed();
    if (SHOW_LETTERING && LETTERING != "raised") color("#EDEDE6") lettering();
    color("#1E1E1E") underframe();
    if (SHOW_TRUCKS) color("#2A2A2A") for (e=[-1,1]) translate([e*mm(TRUCK_CTR)/2,0,0]) truck();
}

echo(str("MILW 40'-6\" rib side box car, series ", S39 ? "18000-21187 (1939-40)" : "21188-22187 (1944)", ", ", SCALE,
         " 1:", RATIO, ": ", round(mm(OL)), " mm over ends, ", round(mm(OW)*10)/10, " mm wide, ",
         round(mm(RB_TOP)*10)/10, " mm rail to running board; ", SECTIONS, " section(s)"));
echo(str("Trucks: ", SCALE=="HO" ? "bought HO trucks (33 in wheels, 5'-6\" wheelbase)" :
         S39 ? "print RSW_Truck_Bettendorf" : "print RSW_Truck_Barber", "; body bolster pad ", round(mm(PAD_Z)*10)/10, " mm above rail"));

Z_SHELL = mm(SILL_BOT);
if      (PART=="assembled")      assembled();
// print parts, each placed on the bed
else if (PART=="body")           translate([0,0,-Z_SHELL]) shell();
else if (PART=="body_1")         section(0) translate([0,0,-Z_SHELL]) shell();
else if (PART=="body_2")         section(1) translate([0,0,-Z_SHELL]) shell();
else if (PART=="roof")           translate([0,0,-mm(EAVE_UP - 1.5)]) roof();
else if (PART=="roof_1")         section(0) translate([0,0,-mm(EAVE_UP - 1.5)]) roof();
else if (PART=="roof_2")         section(1) translate([0,0,-mm(EAVE_UP - 1.5)]) roof();
else if (PART=="underframe")     rotate([180,0,0]) translate([0,0,-mm(FLOOR)]) underframe();            // floor down
else if (PART=="underframe_1")   section(0) rotate([180,0,0]) translate([0,0,-mm(FLOOR)]) underframe();
else if (PART=="underframe_2")   section(1) rotate([180,0,0]) translate([0,0,-mm(FLOOR)]) underframe();
else if (PART=="running_board")  running_board();
else if (PART=="running_board_1") section(0) running_board();
else if (PART=="running_board_2") section(1) running_board();
else if (PART=="door")           door_panel();       // print 2
else if (PART=="brake_wheel")    brake_wheel();
else if (PART=="splice")         splice();
// render groups (assembled position, one colour each) - used by the Blender job
else if (PART=="r_red")          { red_all(); brake_wheel_placed(); }
else if (PART=="r_black")        underframe();
else if (PART=="r_white")        { if (SHOW_LETTERING) lettering(); }
else if (PART=="r_trucks")       for (e=[-1,1]) translate([e*mm(TRUCK_CTR)/2,0,0]) truck();
