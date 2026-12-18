// =====================================================================
// Rib Side Works - Milwaukee Road open cars from the ca. 1940 freight diagram book (MPL MilwRoad engineering drawings)
// One master file, CAR = ...
//
//  CAR = "hopper34"   34 ft 2-bay hopper 94000-94499 (1937) / 95000-95499 (1942), built Milwaukee. MPL 6836 / 6839
//  CAR = "gon41"      41'-6" drop-bottom gondola 82000-82734 (1943). Builder not named on the diagram. MPL 6821
//  CAR = "gon65"      65'-6" mill gondola 93500-93534, built Milwaukee 1943, drop steel end doors. MPL 6820
//  CAR = "gon48c"     70 ton 48'-7 3/8" composite gondola 80000-81034 (1937). Builder not named. MPL 6818
//  CAR = "flat53"     53'-6" flat car 64000-64399 (1943), fishbelly centre sill. Builder not named. MPL 6832
//  CAR = "dflat"      198,000 lb depressed flat car 67028-67031, built Milwaukee 1941. MPL 6847
//  CAR = "well195"    195 ton (195,000 lb) well car 67004-67005, built Milwaukee 1941. MPL 6845
//
// Dimensions in DATA are from the diagram pages (prototype inches). Details not on the diagrams are ESTIMATE
// (see TDQ list). v1 17 Dec 2026. Stand-alone kit file, OpenSCAD 2021+. Contact: ribsideworks@gmail.com
// Trucks: shared RSW truck library (G, O) - Barber stabilized or Bettendorf; bought trucks in HO.
// =====================================================================

/* [Scale and part] */
SCALE = "HO";        // [G:G 1:29, O:O 1:48, HO:HO 1:87]
CAR   = "hopper34";    // [hopper34:34 ft hopper 94000-95499, gon41:41'-6" gondola 82000-82734, gon65:65'-6" mill gondola 93500-93534, gon48c:48'-7" composite gondola 80000-81034, flat53:53'-6" flat 64000-64399, dflat:depressed flat 67028-67031, well195:195 ton well car 67004-67005]
PART  = "assembled";// [assembled, body, body_1, body_2, body_3, underframe, underframe_1, underframe_2, underframe_3, brake_wheel, r_red, r_black, r_white, r_trucks]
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

// [0 key, 1 title, 2 over strikers, 3 body length (over end sills/side plates), 4 truck ctrs, 5 wheelbase,
//  6 width over sides, 7 top of sides above rail, 8 floor above rail, 9 inside depth, 10 type, 11 first no,
//  12 capy, 13 lt wt, 14 built, 15 truck, 16 extra A, 17 extra B]
DATA = [
 ["hopper34", "34 ft 2-bay hopper 94000-95499 (built Milwaukee 1937, 1942)", ft(34), ft(33,9.125), ft(24), 66,
   ft(10,5), ft(10,8.25), ft(3,10), 0, "hopper", "94000", "100000", "39900", "37", "Bettendorf", 2, 0],
 ["gon41", "41'-6\" drop-bottom gondola 82000-82734 (1943)", ft(44,3), ft(42,6), ft(33,3), 66,
   ft(10,8), ft(8,7.5), ft(3,7.5), ft(5), "gon", "82000", "100000", "44800", "43", "Barber", 6, 0],
 ["gon65", "65'-6\" mill gondola 93500-93534 (built Milwaukee 1943)", ft(68,2.5), ft(66,4), ft(57,2.5), 68,
   ft(8,6.125), ft(7,2.25), ft(3,8.25), ft(3,6), "mill", "93500", "140000", "60100", "43", "Barber", 0, 1],
 ["gon48c", "70 ton 48'-7 3/8\" composite gondola 80000-81034 (1937)", ft(51,2.5), ft(49,4.5), ft(41,2.5), 68,
   ft(10,3.25), ft(8,8.875), ft(3,8.0625), ft(5), "comp", "80000", "140000", "53100", "37", "Barber", 8, 0],
 ["flat53", "53'-6\" flat car 64000-64399 (1943)", ft(54,3), ft(53,6), ft(43,3), 64,
   ft(10,6), ft(3,7.875), ft(3,7.875), 0, "flat", "64000", "100000", "46500", "43", "Barber", 0, 0],
 ["dflat", "198,000 lb depressed flat car 67028-67031 (built Milwaukee 1941)", ft(47,8), ft(46,11), ft(36,8), 68,
   ft(9,2.5), ft(4,3.75), ft(4,1.75), 0, "dflat", "67028", "198000", "52600", "41", "Barber", ft(21), 24],
 ["well195", "195 ton well car 67004-67005 (built Milwaukee 1941)", ft(48,2), ft(47,5), ft(37,2), 68,
   ft(10,4), ft(5,5.625), ft(5,5.625), 0, "well", "67004", "195000", "55700", "41", "Barber", ft(25,2), 19.5]];
function row(k) = [for (r = DATA) if (r[0] == k) r][0];
R = row(CAR);
TITLE = R[1]; OS = R[2]; L = R[3]; TC = R[4]; WB = R[5]; W = R[6]; TOP = R[7]; FLOOR = R[8]; DEPTH = R[9];
TYPE = R[10]; NO = ROAD_NO != "" ? ROAD_NO : R[11]; CAPY = R[12]; LTWT = R[13]; BUILT = R[14]; TRUCK = R[15];
XA = R[16]; XB = R[17];
WHEEL_D = 33;
PAD_Z = 22*29/25.4;
COUPLER_PAD_Z = 37;
PILOT_D = SCALE=="G" ? 2.5 : SCALE=="O" ? 1.6 : 1.8;
SECTIONS = (SCALE == "G" && !GIGA) ? ceil(mm(OS)/335) : 1;   // pieces that fit a 350 mm bed
SILL_BOT = TYPE == "hopper" ? FLOOR - 10 : FLOOR - 12;
T = 1.4;    // printed wall, mm floor (thicker than scale so it prints)

module box(l,w,h) { translate([-l/2,-w/2,0]) cube([l,w,h]); }
module rod(p1, p2, d) { hull() { translate(p1) sphere(d=d, $fn=8); translate(p2) sphere(d=d, $fn=8); } }
module section(i) { if (SECTIONS == 1) children(); else intersection() { children(); xcut(i); } }
module xcut(i) { big = mm(ft(90)); x0 = i==0 ? -big : -mm(OS)/2 + mm(OS)*i/SECTIONS; x1 = i==SECTIONS-1 ? big : -mm(OS)/2 + mm(OS)*(i+1)/SECTIONS;
    translate([x0, -big/2, -big/2]) cube([x1 - x0, big, big]); }
function wt() = max(T, mm(1.5));

// ---------------- open box (gondola sides) ----------------
module open_box(h0, h1, l, w) {   // walls from h0 to h1, floor at h0
    difference() {
        translate([0,0,mm(h0)]) box(mm(l), mm(w), mm(h1 - h0));
        translate([0,0,mm(h0) + wt()]) box(mm(l) - 2*wt(), mm(w) - 2*wt(), mm(h1 - h0) + 1);
    }
}
module side_posts(n, h0, h1, l, w, diag=false) {   // pressed-steel side stakes, optional diagonal braces
    for (s=[-1,1]) for (k=[0:n]) let(x = -l/2 + l*k/n)
        translate([mm(x), s*(mm(w/2) + mm(1.2)/2), mm(h0)]) box(mm(4), mm(1.2), mm(h1 - h0));
    if (diag) for (s=[-1,1]) for (k=[0:n-1]) let(x0 = -l/2 + l*k/n, x1 = x0 + l/n, up = (k < n/2))
        rod([mm(up ? x0 : x1), s*mm(w/2 + 0.8), mm(h0 + 2)], [mm(up ? x1 : x0), s*mm(w/2 + 0.8), mm(h1 - 3)], mmt(2.5));
}
module top_chord(h1, l, w) {
    for (s=[-1,1]) translate([0, s*mm(w/2 - 1), mm(h1 - 3)]) box(mm(l), mm(5), mm(3));
    for (e=[-1,1]) translate([e*mm(l/2 - 1), 0, mm(h1 - 3)]) box(mm(5), mm(w), mm(3));
}

// ---------------- each type ----------------
module gon_body() {
    open_box(FLOOR, TOP, L, W);
    top_chord(TOP, L, W);
    side_posts(TYPE == "comp" ? 12 : TYPE == "mill" ? 16 : 10, SILL_BOT, TOP, L, W, TYPE == "gon" || TYPE == "comp");
    if (TYPE == "comp")   // wood planks inside, 2 1/4" side planks shown as lines on the outside between posts
        for (s=[-1,1]) for (k=[1:9]) translate([0, s*mm(W/2 - 0.3), mm(FLOOR + k*(TOP - FLOOR)/10)]) box(mm(L) - 1, mm(0.6), mmt(0.5));
    if (TYPE == "mill") for (e=[-1,1])   // drop end doors, shown closed with hinge bar
        translate([e*mm(L/2 + 0.8), 0, mm(FLOOR + 2)]) box(mm(1.6), mm(W - 14), mm(TOP - FLOOR - 6));
    if (XA > 0) for (s=[-1,1]) for (k=[0:XA-1]) let(x = -L/2 + L*(k + 0.5)/XA)   // drop door hinges under the floor
        translate([mm(x), s*mm(W/4), mm(FLOOR - 4)]) box(mm(41), mm(W/2 - 8), mm(4));
}
module hopper_body() {
    open_box(SILL_BOT + 6, TOP, L, W);
    top_chord(TOP, L, W);
    side_posts(8, SILL_BOT + 6, TOP, L, W);
    // two bays: sloped sheets meeting at the outlet gates (30 deg slopes, diagram)
    for (b=[-1,1]) translate([b*mm(L/4), 0, 0]) for (e=[-1,1]) hull() {
        translate([e*mm(L/4 - 6), 0, mm(SILL_BOT + 6)]) box(mm(4), mm(W) - 2*wt(), 0.1);
        translate([e*mm(10), 0, mm(16)]) box(mm(4), mm(W - 40), 0.1);
    }
    for (b=[-1,1]) translate([b*mm(L/4), 0, mm(12)]) box(mm(26), mm(W - 36), mm(6));   // outlet gates
    for (e=[-1,1]) translate([e*mm(L/2 - 18), 0, mm(SILL_BOT)]) rotate([0, e*-30, 0]) box(mm(4), mm(W) - 2*wt(), mm(TOP - SILL_BOT - 10)); // end slope sheets
}
module flat_body() {
    translate([0,0,mm(FLOOR - 3)]) box(mm(L), mm(W), mm(3));                // deck
    for (k=[1:floor(L/8)]) translate([mm(-L/2 + 8*k), 0, mm(FLOOR) - mmt(0.3)]) box(mmt(0.4), mm(W) - 1, mmt(0.3) + 0.01);   // deck boards ESTIMATE
    for (s=[-1,1]) for (k=[0:12]) translate([mm(-L/2 + 18 + (L - 36)*k/12), s*mm(W/2 + 1), mm(FLOOR - 8)]) box(mm(5), mm(3), mm(7));  // stake pockets
    for (s=[-1,1]) translate([0, s*mm(W/2 - 1), mm(FLOOR - 15)]) box(mm(L), mm(2), mm(12));   // side sill 14 7/8"
}
module dflat_body() {   // ends at 4'-1 3/4", depressed 21 ft section 24" above rail (diagram)
    endL = (L - XA)/2 - ft(3);
    for (e=[-1,1]) translate([e*mm(L/2 - endL/2), 0, mm(FLOOR - 4)]) box(mm(endL), mm(ft(9)), mm(4));
    translate([0,0,mm(XB - 4)]) box(mm(XA), mm(ft(9)), mm(4));
    for (s=[-1,1]) hull() {   // side girders, fishbelly drop
        for (e=[-1,1]) translate([e*mm(L/2 - 1), s*mm(ft(4,3)), mm(FLOOR - 16)]) box(mm(2), mm(4), mm(16));
        for (e=[-1,1]) translate([e*mm(XA/2), s*mm(ft(4,3)), mm(8)]) box(mm(2), mm(4), mm(XB - 4 - 8 + 0.5));
    }
    for (e=[-1,1]) translate([e*mm(L/2 - 1), 0, mm(FLOOR - 16)]) box(mm(2), mm(ft(9)), mm(16));
}
module well_body() {    // floor at each end 5'-5 5/8", well 25'-2" x 7'-9 1/4", well floor 19 1/2" above rail (diagram)
    endL = (L - XA)/2;
    difference() {
        union() {
            for (e=[-1,1]) translate([e*mm(L/2 - endL/2), 0, mm(FLOOR - 5)]) box(mm(endL), mm(W), mm(5));
            for (s=[-1,1]) translate([0, s*mm(W/2 - 6), mm(8)]) box(mm(L), mm(12), mm(FLOOR - 8));   // deep side girders, 8" clearance
            translate([0,0,mm(XB - 3)]) box(mm(XA), mm(ft(7,9.25)), mm(3));
        }
        translate([0,0,mm(XB)]) box(mm(XA), mm(ft(7,9.25)), mm(FLOOR));
    }
    for (e=[-1,1]) translate([e*mm(L/2 - 1), 0, mm(FLOOR - 14)]) box(mm(2), mm(W), mm(14));
}
module body() {
    if (TYPE == "gon" || TYPE == "mill" || TYPE == "comp") gon_body();
    else if (TYPE == "hopper") hopper_body();
    else if (TYPE == "flat")   flat_body();
    else if (TYPE == "dflat")  dflat_body();
    else if (TYPE == "well")   well_body();
    grabs();
    if (LETTERING == "raised") lettering();
}

// ---------------- underframe: centre sill, bolsters, pads ----------------
module underframe() {
    deep = (TYPE == "flat" || TYPE == "mill") ? 14 : 10;      // fishbelly sills on the flat and mill gondola (diagram)
    zc = (TYPE == "dflat" || TYPE == "well") ? 0 : 1;
    if (zc == 1) {
        hull() {
            for (e=[-1,1]) translate([e*mm(L/2 - 4), 0, mm(26)]) box(mm(8), mm(13), mm(FLOOR - 26 - (TYPE=="flat" ? 3 : 0)));
            translate([0,0,mm(26 - deep)]) box(mm(L*0.4), mm(13), mm(FLOOR - 26 + deep - (TYPE=="flat" ? 3 : 0)));
        }
    }
    for (e=[-1,1]) translate([e*mm(TC/2), 0, 0]) difference() {
        union() {
            translate([0,0,mm(26)]) box(mm(12), mm(W - 6), mm(5));
            translate([0,0,mm(PAD_Z)]) cylinder(d=mm(14), h=mm(26 - PAD_Z) + 0.01, $fn=40);
        }
        translate([0,0,mm(PAD_Z) - 1]) cylinder(d=PILOT_D, h=mm(20), $fn=16);
    }
    for (e=[-1,1]) {
        translate([e*mm(OS/2 - 2.5), 0, mm(COUPLER_PAD_Z - 3)]) box(mm(5), mm(14), mm(10));
        translate([e*mm(L/2 - 8), 0, mm(COUPLER_PAD_Z)]) difference() {
            box(mm(16), mm(13), mm(26 - COUPLER_PAD_Z + 6));
            translate([0,0,-1]) cylinder(d=PILOT_D, h=mm(10), $fn=16);
        }
    }
    translate([-mm(L*0.15), mm(20), mm(24)]) rotate([0,90,0]) cylinder(d=mm(10), h=mm(10*12/12*4), $fn=24);   // AB brake cylinder 10x8
    translate([ mm(L*0.05), mm(20), mm(22)]) box(mm(12), mm(10), mm(10));                                     // AB valve
}

// ---------------- grabs, ladders, brake ----------------
module grabs() {
    d = mmt(0.875); ht = max(TOP, FLOOR + 10);
    for (e=[-1,1], s=[-1,1]) {
        for (k=[0:2]) rod([e*mm(L/2 - 4), s*mm(W/2 + 2), mm(SILL_BOT + 6 + k*16)], [e*mm(L/2 - 20), s*mm(W/2 + 2), mm(SILL_BOT + 6 + k*16)], d);
        translate([e*mm(L/2 - 10), s*mm(W/2 - 1), mm(SILL_BOT - 12)]) {
            rod([0,0,mm(12)], [0,0,0], d); rod([0,0,0], [-e*mm(12),0,0], d); rod([-e*mm(12),0,0], [-e*mm(12),0,mm(12)], d);
        }
    }
    // brake staff and wheel at B end (vertical staff on these cars)
    translate([mm(L/2 + 3), -mm(W/2 - 14), mm(SILL_BOT)]) cylinder(d=mmt(1.25), h=mm(ht + 8 - SILL_BOT));
}
module brake_wheel() {
    d = mm(16); t = mmt(0.9);
    difference() { cylinder(d=d, h=t, $fn=48); translate([0,0,-1]) cylinder(d=d - 2*mmt(1.2), h=t+2, $fn=48); }
    for (a=[0,120,240]) rotate([0,0,a]) translate([0,-mmt(1)/2,0]) cube([d/2 - mmt(0.6), mmt(1), t]);
    cylinder(d=mmt(3), h=t*1.6);
}
module brake_wheel_placed() { translate([mm(L/2 + 3), -mm(W/2 - 14), mm(max(TOP, FLOOR + 10) + 8)]) brake_wheel(); }

// ---------------- lettering ----------------
F = "Liberation Serif:style=Bold"; FS = "Liberation Sans:style=Bold";
module txt(t, cap, f=F) { if (t != "") linear_extrude(max(mm(0.3), LETTERING == "raised" ? 0.4 : 0.15)) text(t, size=mm(cap)/0.72, font=f, halign="center", valign="center"); }
LET_Z = TYPE == "flat" || TYPE == "dflat" || TYPE == "well" ? FLOOR - 8 : (FLOOR + TOP)/2;
LINES = TYPE == "flat" || TYPE == "dflat" || TYPE == "well" ?
    [["MILW  " , 3.5, -L*0.30, 0, F], [NO, 3.5, -L*0.18, 0, F], [str("CAPY ", CAPY, "  LT WT ", LTWT), 1.8, L*0.25, 0, FS]] :
    [["MILW", 6, -L*0.32, 4, F], [NO, 6, -L*0.32, -4, F], [str("CAPY ", CAPY), 2, L*0.32, 3, FS], [str("LT WT ", LTWT, "  BLT ", BUILT), 2, L*0.32, -1.5, FS]];
module lettering() {
    for (s=[-1,1]) for (Ln = LINES) translate([(s<0?1:-1)*mm(Ln[2]), s*(mm(W/2) + (TYPE=="flat"||TYPE=="dflat"||TYPE=="well" ? mm(1) : 0) + 0.01), mm(LET_Z + Ln[3])])
        rotate([90,0,s<0?0:180]) txt(Ln[0], Ln[1], Ln[4]);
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

PAINT = TYPE == "hopper" || TYPE == "gon" || TYPE == "comp" || TYPE == "mill" ? "#7A2A1E" : "#2B2B2B";  // flats and well cars black ESTIMATE
module assembled() {
    color(PAINT) body();
    color("#6E2418") brake_wheel_placed();
    color("#1E1E1E") underframe();
    if (SHOW_LETTERING && LETTERING != "raised") color("#EDEDE6") lettering();
    if (SHOW_TRUCKS) color("#2A2A2A") for (e=[-1,1]) translate([e*mm(TC)/2,0,0]) truck();
}
echo(str("MILW ", TITLE, ", ", SCALE, " 1:", RATIO, ": ", round(mm(OS)), " mm over strikers, ", SECTIONS, " section(s); trucks: ",
         SCALE=="HO" ? "bought HO trucks" : str("print RSW_Truck_", TRUCK)));

Z0 = mm(SILL_BOT);
if      (PART=="assembled")    assembled();
else if (PART=="body")         translate([0,0,-Z0]) body();
else if (PART=="body_1")       section(0) translate([0,0,-Z0]) body();
else if (PART=="body_2")       section(1) translate([0,0,-Z0]) body();
else if (PART=="body_3")       section(2) translate([0,0,-Z0]) body();
else if (PART=="underframe")   rotate([180,0,0]) translate([0,0,-mm(FLOOR)]) underframe();
else if (PART=="underframe_1") section(0) rotate([180,0,0]) translate([0,0,-mm(FLOOR)]) underframe();
else if (PART=="underframe_2") section(1) rotate([180,0,0]) translate([0,0,-mm(FLOOR)]) underframe();
else if (PART=="underframe_3") section(2) rotate([180,0,0]) translate([0,0,-mm(FLOOR)]) underframe();
else if (PART=="brake_wheel")  brake_wheel();
else if (PART=="r_red")        { body(); brake_wheel_placed(); }
else if (PART=="r_black")      underframe();
else if (PART=="r_white")      { if (SHOW_LETTERING) lettering(); }
else if (PART=="r_trucks")     for (e=[-1,1]) translate([e*mm(TC)/2,0,0]) truck();
