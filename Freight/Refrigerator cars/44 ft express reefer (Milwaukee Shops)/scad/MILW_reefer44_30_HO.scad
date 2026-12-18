// =====================================================================
// Rib Side Works - Milwaukee Road wood cars built at the West Milwaukee Shops (MPL freight diagram book ca. 1940)
//
//  CAR = "box1904"   40 ft box car 72526-73524, steel centre sills, 80,000 lb. 1000 cars built at West Milwaukee
//                    May-Dec 1904. Cleveland roof.                                       MPL MilwRoad 6765 (book p.1)
//  CAR = "box1905"   40 ft box car 74526-75474 and 75476-81478, increased side and end posts. 475 cars built at
//                    West Milwaukee June-Sept 1905 (the rest of the series came from outside builders - ESTIMATE).  MPL 6766
//  CAR = "reefer44"  44 ft express refrigerator car, 80,000 lb, Bettendorf underframe, assigned to fish loading.
//                    Two lots built at Milwaukee Shops (30 and 20 cars). Numbers in the 30s/33xx - TDQ.  MPL 6842, 6843
//
// Prototype inches; dims marked on the diagram unless noted ESTIMATE. v1 17 Dec 2026. Stand-alone kit file.
// Contact: ribsideworks@gmail.com
// =====================================================================

/* [Scale and part] */
SCALE = "HO";          // [G:G 1:29, O:O 1:48, HO:HO 1:87]
CAR   = "reefer44";    // [box1904:40 ft box 72526-73524 (1904), box1905:40 ft box 74526-81478 (1905), reefer44:44 ft express refrigerator (Milwaukee Shops)]
PART  = "assembled";  // [assembled, body, body_1, body_2, roof, roof_1, roof_2, underframe, underframe_1, underframe_2, running_board, door, brake_wheel, r_red, r_black, r_white, r_trucks]
ROAD_NO = "";
SHOW_LETTERING = true;
LETTERING = "decal";  // [decal, raised]
SHOW_TRUCKS = true;
GIGA = false;
MIN_WALL = 0.8;
$fn = 24;

RATIO = SCALE=="G" ? 29 : SCALE=="O" ? 48 : 87.1;
function mm(i)  = i*25.4/RATIO;
function mmt(i) = max(mm(i), MIN_WALL);
function ft(f, i=0) = f*12 + i;

// [0 key, 1 title, 2 length over posts/sheathing, 3 width over posts, 4 truck ctrs, 5 wheelbase, 6 floor (rail to floor),
//  7 eaves above rail, 8 roof width, 9 RB top, 10 door W, 11 door H, 12 over strikers, 13 first no, 14 lettering line 1,
//  15 capy, 16 lt wt, 17 built, 18 truck note]
DATA = [
 ["box1904", "40 ft box car 72526-73524 (West Milwaukee 1904)", ft(40,9), ft(9,2), ft(29,6), 60, ft(3,10),
   ft(13,2), ft(9,5), ft(14,4), ft(6), ft(7,6), ft(41,6), "72526", "SAINT PAUL", "80000", "37260", "1904", "arch bar 5 ft wb"],
 ["box1905", "40 ft box car 74526-81478 (West Milwaukee 1905)", ft(40,9), ft(9,3), ft(29,7), 60, ft(3,10),
   ft(13,3.75), ft(9,10), ft(14,5), ft(6), ft(7,6), ft(41,7), "74526", "SAINT PAUL", "80000", "40100", "1905", "arch bar 5 ft wb"],
 ["reefer44", "44 ft express refrigerator car (Milwaukee Shops)", ft(44,1.625), ft(9,10.625), ft(31), 84, ft(3,11),
   ft(11,5.5), ft(10,5), ft(12,3.25), ft(4), ft(6,3), ft(45), "30", "PUGET SOUND", "80000", "44555", "", "6-wheel? 7 ft wb passenger type"]];
function row(k) = [for (r = DATA) if (r[0] == k) r][0];
R = row(CAR);
TITLE = R[1]; L = R[2]; W = R[3]; TC = R[4]; WB = R[5]; FLOOR = R[6]; EAVE = R[7]; RW = R[8]; RB_TOP = R[9];
DOOR_W = R[10]; DOOR_H = R[11]; OS = R[12]; NO = ROAD_NO != "" ? ROAD_NO : R[13]; L1 = R[14]; CAPY = R[15]; LTWT = R[16];
REEFER = CAR == "reefer44";
SILL_BOT = FLOOR - 8;
CROWN = EAVE + 10;
WHEEL_D = REEFER ? 36 : 33;
PAD_Z = 22*29/25.4;
COUPLER_PAD_Z = 37;
PILOT_D = SCALE=="G" ? 2.5 : SCALE=="O" ? 1.6 : 1.8;
SECTIONS = (SCALE == "G" && !GIGA) ? ceil(mm(OS)/335) : 1;
T = 1.4;

module box(l,w,h) { translate([-l/2,-w/2,0]) cube([l,w,h]); }
module rod(p1, p2, d) { hull() { translate(p1) sphere(d=d, $fn=8); translate(p2) sphere(d=d, $fn=8); } }
module section(i) { if (SECTIONS == 1) children(); else intersection() { children(); xcut(i); } }
module xcut(i) { big = mm(ft(90)); x0 = i==0 ? -big : -mm(OS)/2 + mm(OS)*i/SECTIONS; x1 = i==SECTIONS-1 ? big : -mm(OS)/2 + mm(OS)*(i+1)/SECTIONS;
    translate([x0, -big/2, -big/2]) cube([x1 - x0, big, big]); }
function wt() = max(T, mm(2));

// ---------------- body: wood sheathing, outside posts and braces (box cars), plain sheathing (reefer) ----------------
module grooves(s) {   // 3 1/4" sheathing boards, shown as shallow grooves                          ESTIMATE width
    n = floor(L / 3.25);
    for (k=[1:n-1]) translate([mm(-L/2 + k*3.25), s*mm(W/2), mm(SILL_BOT + 1)]) box(mmt(0.25), mmt(0.3)*2, mm(EAVE - SILL_BOT - 2));
}
module posts_and_braces(s) {   // Howe-truss sides: posts at the bolsters, door and ends, braces between     ESTIMATE layout
    xs = [-L/2 + 2, -L/2 + L*0.13, -L/2 + L*0.27, -DOOR_W/2 - 3, DOOR_W/2 + 3, L/2 - L*0.27, L/2 - L*0.13, L/2 - 2];
    for (x = xs) translate([mm(x), s*(mm(W/2) + mm(1.75)/2), mm(SILL_BOT)]) box(mm(4), mm(1.75), mm(EAVE - SILL_BOT));
    for (i=[0:2]) let(a = xs[i], b = xs[i+1]) for (side=[0,1])
        rod([mm(side==0 ? a : -a), s*mm(W/2 + 0.9), mm(SILL_BOT + 4)], [mm(side==0 ? b : -b), s*mm(W/2 + 0.9), mm(EAVE - 4)], mmt(3));
}
module body() {
    difference() {
        translate([0,0,mm(SILL_BOT)]) box(mm(L), mm(W), mm(EAVE - SILL_BOT));
        translate([0,0,mm(SILL_BOT) + wt()]) box(mm(L) - 2*wt(), mm(W) - 2*wt(), mm(EAVE - SILL_BOT));
        for (s=[-1,1]) grooves(s);
        for (e=[-1,1]) for (k=[1:floor(W/3.25)-1]) translate([e*mm(L/2), mm(-W/2 + k*3.25), mm(SILL_BOT + 1)]) box(mmt(0.3)*2, mmt(0.25), mm(EAVE - SILL_BOT - 2));
    }
    for (s=[-1,1]) {
        if (!REEFER) posts_and_braces(s);
        translate([0, s*(mm(W/2) + mm(1)/2), mm(SILL_BOT)]) box(mm(L), mm(1), mm(8));        // side sill / fascia
        translate([0, s*(mm(W/2) + mm(0.8)/2), mm(EAVE - 4)]) box(mm(L), mm(0.8), mm(4));    // fascia board at eaves
        door_placed(s);
    }
    if (!REEFER) for (e=[-1,1]) for (y=[-W/2 + 6, W/2 - 6]) translate([e*(mm(L/2) + mm(1.75)/2), mm(y), mm(SILL_BOT)]) box(mm(1.75), mm(4), mm(EAVE - SILL_BOT));
    if (REEFER) for (e=[-1,1]) for (y=[-14, 14]) translate([e*(mm(L/2) + 0.2), mm(y), mm(EAVE - 22)]) box(0.4, mm(10), mm(8));   // ice hatches at ends ESTIMATE
    grabs();
    if (LETTERING == "raised") lettering();
}
module door() {
    t = max(mm(2), 1.0);
    if (REEFER) {  // plug door with Lafare fasteners and hinges (diagram)
        cube([mm(DOOR_W), mm(DOOR_H), t]);
        for (y=[0.2, 0.5, 0.8]) translate([mm(-2), mm(DOOR_H*y), t]) cube([mm(DOOR_W + 4), mm(2.5), mmt(0.8)]);
    } else {       // wood sliding door, Z-braced
        cube([mm(DOOR_W + 4), mm(DOOR_H + 4), t]);
        for (y=[0, DOOR_H/2, DOOR_H]) translate([0, mm(y), t]) cube([mm(DOOR_W + 4), mm(4), mmt(0.8)]);
        for (k=[0,1]) hull() { translate([mm(2), mm(4 + k*DOOR_H/2), t]) cube([mm(4), mm(3), mmt(0.8)]);
                               translate([mm(DOOR_W - 2), mm(DOOR_H/2 - 3 + k*DOOR_H/2), t]) cube([mm(4), mm(3), mmt(0.8)]); }
    }
}
module door_placed(s) {
    off = REEFER ? 0.2 : 2.2;
    translate([-mm((REEFER ? DOOR_W : DOOR_W + 4)/2), s*(mm(W/2) + mm(off)), mm(FLOOR - 2)])
        rotate([90,0,0]) translate([0,0, s>0 ? -max(mm(2),1.0) : 0]) mirror([0,0,s>0?0:1]) door();
}

// ---------------- roof ----------------
module roof2d() { polygon([[-RW/2, EAVE], [-RW/2, EAVE + 2], [0, CROWN], [RW/2, EAVE + 2], [RW/2, EAVE]]); }
module roof() {
    RL = L + 4;
    translate([-mm(RL/2),0,0]) rotate([90,0,90]) linear_extrude(mm(RL)) scale(25.4/RATIO) roof2d();
    if (!REEFER) for (k=[1:19]) translate([mm(-RL/2 + RL*k/20), 0, 0]) rotate([90,0,90]) linear_extrude(mm(2)) scale(25.4/RATIO) offset(delta=0.8) roof2d(); // Cleveland roof caps
    translate([0,0,mm(EAVE) - mm(3)]) box(mm(L) - 2*wt() - 0.4, mm(W) - 2*wt() - 0.4, mm(3) + 0.01);
    for (k=[-3:3]) translate([mm(L*k/7), 0, mm(CROWN - 1)]) box(mm(3), mm(10), mm(RB_TOP - CROWN - 1));
}
module running_board() { difference() { box(mm(L + 2), mm(20), max(mm(1.75),1)); for (x=[-1,1]) translate([0, x*mm(6.7), max(mm(1.75),1) - mmt(0.3)]) box(mm(L + 4), mmt(0.35), 1); } }
module running_board_placed() { translate([0,0,mm(RB_TOP) - max(mm(1.75),1)]) running_board(); }

// ---------------- underframe ----------------
module underframe() {
    // steel centre sills, fishbelly between bolsters (diagram outline), truss-rod look on the box cars
    hull() {
        for (e=[-1,1]) translate([e*mm(L/2 - 4), 0, mm(26)]) box(mm(8), mm(13), mm(FLOOR - 26 - 2));
        translate([0,0,mm(REEFER ? 20 : 14)]) box(mm(TC*0.55), mm(13), mm(FLOOR - (REEFER ? 20 : 14) - 2));
    }
    translate([0,0,mm(FLOOR - 4)]) box(mm(L) - 2*wt() - 0.4, mm(W) - 2*wt() - 0.4, mm(2) + 0.01);
    if (!REEFER) for (s=[-1,1]) {                // truss rods and queen posts on the 1904/05 cars - ESTIMATE
        y = s*mm(W/2 - 14);
        rod([-mm(TC/2), y, mm(FLOOR - 6)], [-mm(TC*0.18), y, mm(14)], mmt(1.25));
        rod([-mm(TC*0.18), y, mm(14)], [mm(TC*0.18), y, mm(14)], mmt(1.25));
        rod([mm(TC*0.18), y, mm(14)], [mm(TC/2), y, mm(FLOOR - 6)], mmt(1.25));
        for (x=[-1,1]) translate([x*mm(TC*0.18), y, mm(14)]) box(mm(3), mm(3), mm(FLOOR - 14 - 4));
    }
    for (e=[-1,1]) translate([e*mm(TC/2), 0, 0]) difference() {
        union() {
            translate([0,0,mm(26)]) box(mm(12), mm(W - 8), mm(FLOOR - 26 - 2));
            translate([0,0,mm(PAD_Z)]) cylinder(d=mm(14), h=mm(26 - PAD_Z) + 0.01, $fn=40);
        }
        translate([0,0,mm(PAD_Z) - 1]) cylinder(d=PILOT_D, h=mm(20), $fn=16);
    }
    for (e=[-1,1]) {
        translate([e*mm(OS/2 - 2.5), 0, mm(COUPLER_PAD_Z - 3)]) box(mm(5), mm(14), mm(10));
        translate([e*mm(L/2 + 1), 0, mm(SILL_BOT - 2)]) box(mm(6), mm(W), mm(10));   // end sill
        translate([e*mm(L/2 - 8), 0, mm(COUPLER_PAD_Z)]) difference() {
            box(mm(16), mm(13), mm(26 - COUPLER_PAD_Z + 6));
            translate([0,0,-1]) cylinder(d=PILOT_D, h=mm(10), $fn=16);
        }
    }
    translate([-mm(L*0.12), mm(22), mm(26)]) rotate([0,90,0]) cylinder(d=mm(10), h=mm(30), $fn=24);
    translate([ mm(L*0.05), mm(22), mm(24)]) box(mm(12), mm(10), mm(10));
}

// ---------------- grabs, ladders, brake ----------------
module grabs() {
    d = mmt(0.875);
    for (e=[-1,1]) let(s = e) {   // side ladder rungs at diagonal corners
        for (k=[0:6]) let(z = SILL_BOT + 8 + k*(EAVE - SILL_BOT - 14)/6)
            rod([e*mm(L/2 - 4), s*mm(W/2 + 4), mm(z)], [e*mm(L/2 - 20), s*mm(W/2 + 4), mm(z)], d);
        for (k=[0:6]) let(z = SILL_BOT + 8 + k*(EAVE - SILL_BOT - 14)/6)
            rod([e*mm(L/2 + 4), -s*mm(W/2 - 4), mm(z)], [e*mm(L/2 + 4), -s*mm(W/2 - 20), mm(z)], d);
    }
    // vertical brake staff, B end, wheel above the roof line (diagram "brake staff" height)
    translate([mm(L/2 + 5), -mm(W/2 - 16), mm(SILL_BOT)]) cylinder(d=mmt(1.25), h=mm(RB_TOP + 4 - SILL_BOT));
}
module brake_wheel() {
    d = mm(15); t = mmt(0.9);
    difference() { cylinder(d=d, h=t, $fn=48); translate([0,0,-1]) cylinder(d=d - 2*mmt(1.2), h=t+2, $fn=48); }
    for (a=[0,90,180,270]) rotate([0,0,a]) translate([0,-mmt(1)/2,0]) cube([d/2 - mmt(0.6), mmt(1), t]);
    cylinder(d=mmt(3), h=t*1.6);
}
module brake_wheel_placed() { translate([mm(L/2 + 5), -mm(W/2 - 16), mm(RB_TOP + 4)]) brake_wheel(); }

// ---------------- lettering: as drawn on the diagrams (road name in four lines left of the door) ----------------
F = "Liberation Serif:style=Bold"; FS = "Liberation Sans:style=Bold";
module txt(t, cap, f=F) { if (t != "") linear_extrude(max(mm(0.3), LETTERING == "raised" ? 0.4 : 0.15)) text(t, size=mm(cap)/0.72, font=f, halign="center", valign="center"); }
H = EAVE - SILL_BOT;
LX = -L*0.3;
LINES = REEFER ?
  [["CHICAGO", 6, LX, 0.80], ["MILWAUKEE", 6, LX, 0.68], ["AND", 4.5, LX, 0.57], [L1, 6, LX, 0.46],
   ["EXPRESS", 4.5, L*0.25, 0.60], ["REFRIGERATOR", 4.5, L*0.25, 0.50], [NO, 4.5, L*0.25, 0.40], ["ASSIGNED FOR FISH LOADING", 2, L*0.25, 0.30]] :
  [["CHICAGO,", 7, LX, 0.78], ["MILWAUKEE", 7, LX, 0.64], ["AND", 5, LX, 0.52], [L1, 7, LX, 0.40],
   [NO, 6, L*0.30, 0.55], [str("CAPACITY ", CAPY, " LBS"), 2.2, L*0.30, 0.25], [str("LT WT ", LTWT), 2.2, L*0.30, 0.18]];
module lettering() {
    for (s=[-1,1]) for (Ln = LINES) translate([(s<0?1:-1)*mm(Ln[2]), s*(mm(W/2) + 0.01), mm(SILL_BOT + H*Ln[3])])
        rotate([90,0,s<0?0:180]) txt(Ln[0], Ln[1], len(Ln[0]) > 14 ? FS : F);
    for (e=[-1,1]) translate([e*(mm(L/2) + 0.01), 0, mm(EAVE - 24)]) rotate([90,0,e>0?90:-90]) txt(NO, 4);
}

module truck() {
    wr = mm(WHEEL_D)/2; gauge = SCALE=="G" ? 45 : SCALE=="O" ? 31.75 : 16.5;
    for (x=[-1,1]) translate([x*mm(WB)/2,0,wr]) rotate([90,0,0]) {
        for (s=[-1,1]) translate([0,0,s*gauge/2]) cylinder(r=wr, h=mmt(5), center=true, $fn=40);
        cylinder(d=mmt(5), h=gauge+mm(8), center=true);
    }
    for (s=[-1,1]) translate([0, s*(gauge/2 + mm(6)), 0]) {
        hull() { translate([-mm(WB)/2 - mm(6), 0, wr - mm(4)]) box(mm(10), mmt(4), mm(10));
                 translate([mm(WB)/2 + mm(6), 0, wr - mm(4)]) box(mm(10), mmt(4), mm(10)); }
        translate([0,0,mm(5)]) box(mm(18), mmt(4), mm(20));
    }
    translate([0,0,mm(PAD_Z) - mm(8)]) box(mm(12), gauge + mm(10), mm(8));
}

COL = REEFER ? "#2F4A2F" : "#7A2A1E";   // express reefer: Pullman green for passenger service ESTIMATE (TDQ)
module assembled() {
    color(COL) { body(); roof(); }
    color("#5A4632") running_board_placed();
    color("#1E1E1E") { underframe(); brake_wheel_placed(); }
    if (SHOW_LETTERING && LETTERING != "raised") color(REEFER ? "#D8C27A" : "#EDEDE6") lettering();
    if (SHOW_TRUCKS) color("#2A2A2A") for (e=[-1,1]) translate([e*mm(TC)/2,0,0]) truck();
}
echo(str("MILW ", TITLE, ", ", SCALE, " 1:", RATIO, ": ", round(mm(OS)), " mm over strikers, ", SECTIONS, " section(s); trucks: ", R[18]));

Z0 = mm(SILL_BOT);
if      (PART=="assembled")    assembled();
else if (PART=="body")         translate([0,0,-Z0]) body();
else if (PART=="body_1")       section(0) translate([0,0,-Z0]) body();
else if (PART=="body_2")       section(1) translate([0,0,-Z0]) body();
else if (PART=="roof")         translate([0,0,-mm(EAVE)]) roof();
else if (PART=="roof_1")       section(0) translate([0,0,-mm(EAVE)]) roof();
else if (PART=="roof_2")       section(1) translate([0,0,-mm(EAVE)]) roof();
else if (PART=="underframe")   rotate([180,0,0]) translate([0,0,-mm(FLOOR)]) underframe();
else if (PART=="underframe_1") section(0) rotate([180,0,0]) translate([0,0,-mm(FLOOR)]) underframe();
else if (PART=="underframe_2") section(1) rotate([180,0,0]) translate([0,0,-mm(FLOOR)]) underframe();
else if (PART=="running_board") running_board();
else if (PART=="door")         door();
else if (PART=="brake_wheel")  brake_wheel();
else if (PART=="r_red")        { body(); roof(); running_board_placed(); }
else if (PART=="r_black")      { underframe(); brake_wheel_placed(); }
else if (PART=="r_white")      { if (SHOW_LETTERING) lettering(); }
else if (PART=="r_trucks")     for (e=[-1,1]) translate([e*mm(TC)/2,0,0]) truck();
