// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - LD-3 DIESEL HOUSE (detailed)
//  "Diesel Servicing Bldg", Milwaukee Shops, in service by Oct 1950.
//  Units: feet, full size. Local frame: x along the tracks (east-north-east,
//  37 deg from site east), y across (north-north-west), z up. 0,0 = middle
//  of the main house. ld3_site() places it in the DNR site frame.
//
//  SOURCES (private reference copies in Research Library\RSW\Milwaukee Shops):
//   - C.M.St.P.&P. drawing B-6719 sheet 1 "Diesel Servicing Bldg - General
//     Layout Plan", LD-3, 1948 (R.A. De Karske, Flickr): 335 ft 6 in face to
//     face of walls; 20 ft bays; 4 tracks with inspection pits and concrete
//     raised platforms between; machine bay with drop table and 30 ton crane,
//     52 ft span, at the west end next to roundhouse 2; office and locker
//     rooms on the north side.
//   - Karske's section drawings (2020, from the company sheets): main house
//     columns 25 ft 6 in to the truss, Warren trusses 6 ft deep at the ends
//     and 8 ft at mid-span, 11 ft panels, 20 ft on centre; south addition
//     45 ft wide, single-slope roof 28 ft 6 in to 30 ft 6 in, I-beam trusses
//     20 ft on centre, two 18 x 20 ft overhead doors.
//   - Survey at Diesel House, Engineering Dept, June 21 1968 (the addition).
//   - Wisconsin DNR site plan c.2000: true outline (main 282 x 137 ft with
//     the addition; machine bay 57 x 60; north annex about 142 x 44).
//   - Karske colour photos (1970s-80s): weathered corrugated siding over a
//     band of steel-sash windows on a concrete base; flat roof with rows of
//     exhaust vents; the 1968 addition in light blue siding; a two-storey
//     brick annex; black sanding tower and fuel tanks outside.
//  ESTIMATES: machine bay height (40 ft), annex height, window and door
//  layout, vent spacing, sanding tower and tank places, interior details.
//
//  PART: "all" | "brick" | "steel" | "blue" | "concrete" | "roof" | "glass"
//        | "track" | "stacks" | "cars"
// =====================================================================

PART     = "all";
ERA      = 1975;     // 1950..1967 = as built; 1968+ adds the south addition
INTERIOR = true;
SCALE    = 1;        // 1 full size (ft). Kits later: 1/29 G, 1/48 O, 1/87 HO
$fn      = 24;

function sh(part, n) = (part == "all" || part == n);

// ---------------- main dimensions (local frame, ft) ----------------
MX0 = -134; MX1 = 148;          // main house, 1948 (282 ft of 20 ft bays + ends)
MY0 = -29;  MY1 = 63;           // 92 ft wide: 4 tracks
MH  = 31.5;                     // eave: 25.5 column + 6 ft truss end
MCROWN = 2;                     // trusses 8 ft deep at mid-span
AY0 = -74;                      // 1968 south addition: y -74 .. -29 (45 ft)
AH0 = 28.5; AH1 = 30.5;         // addition roof, low (south) to high (north)
BX0 = -191; BY0 = -31; BY1 = 29; BH = 40;      // machine bay (E height)
NX0 = -126; NX1 = 16; NY1 = 107; NH = 28;      // north annex, brick, 2 storeys
TRACKS  = [-17.5, 5.5, 28.5, 51.5];            // main house tracks (y)
ATRACKS = [-62.75, -40.25];                    // addition tracks (y)
BASE = 4;                                      // concrete base course
WIN0 = 4.5; WIN1 = 24;                         // window band height

// ---------------- helpers ----------------
module box(x0, y0, z0, x1, y1, z1) translate([x0, y0, z0]) cube([x1-x0, y1-y0, z1-z0]);

// corrugated siding ribs on a wall face: along X at y (normal +/-), from z0 to z1
module ribs_x(x0, x1, y, side, z0, z1, pitch=2.67) {
    for (x = [x0 + 1 : pitch : x1 - 1]) translate([x, y + (side > 0 ? 0 : -0.25), z0]) cube([0.9, 0.25, z1 - z0]);
}
module ribs_y(y0, y1, x, side, z0, z1, pitch=2.67) {
    for (y = [y0 + 1 : pitch : y1 - 1]) translate([x + (side > 0 ? 0 : -0.25), y, z0]) cube([0.25, 0.9, z1 - z0]);
}
// steel-sash window: glass pane + muntin grid, set in a wall along X (side = +1 outward +y)
module sash_x(x, y, w, z0, z1, side) {
    if (sh($part, "glass")) translate([x, y - 0.3, z0]) cube([w, 0.6, z1 - z0]);
    if (sh($part, "steel")) translate([0, y + side * 0.35, 0]) {
        for (xx = [x : w / 6 : x + w + 0.01]) translate([xx - 0.1, -0.1, z0]) cube([0.2, 0.2, z1 - z0]);
        for (zz = [z0 : (z1 - z0) / 8 : z1 + 0.01]) translate([x, -0.1, zz - 0.1]) cube([w, 0.2, 0.2]);
    }
}
module sash_y(x, y, w, z0, z1, side) {
    if (sh($part, "glass")) translate([x - 0.3, y, z0]) cube([0.6, w, z1 - z0]);
    if (sh($part, "steel")) translate([x + side * 0.35, 0, 0]) {
        for (yy = [y : w / 6 : y + w + 0.01]) translate([-0.1, yy - 0.1, z0]) cube([0.2, 0.2, z1 - z0]);
        for (zz = [z0 : (z1 - z0) / 8 : z1 + 0.01]) translate([-0.1, y, zz - 0.1]) cube([0.2, w, 0.2]);
    }
}
$part = PART;   // helpers read $part; ld3() sets it from its own argument

// ---------------- main house (1948) ----------------
module main_house(part, era, interior) {
    // walls: concrete base, siding above the window band, window band in each 20 ft bay
    doors = TRACKS;
    if (sh(part, "concrete")) difference() {
        union() { box(MX0, MY0, 0, MX1, MY0+1, BASE); box(MX0, MY1-1, 0, MX1, MY1, BASE);
                  box(MX0, MY0, 0, MX0+1, MY1, BASE); box(MX1-1, MY0, 0, MX1, MY1, BASE); }
        for (t = doors) { box(MX0-2, t-8, -1, MX0+2, t+8, 21); box(MX1-2, t-8, -1, MX1+2, t+8, 21); }
    }
    if (sh(part, "steel")) {
        difference() {     // wall shell from base to eave, openings for window bands and doors
            union() { box(MX0, MY0, BASE, MX1, MY0+1, MH); box(MX0, MY1-1, BASE, MX1, MY1, MH);
                      box(MX0, MY0, BASE, MX0+1, MY1, MH); box(MX1-1, MY0, BASE, MX1, MY1, MH); }
            for (x = [MX0 + 2 : 20 : MX1 - 19]) { box(x, MY0-1, WIN0, x+16, MY0+2, WIN1); box(x, MY1-2, WIN0, x+16, MY1+1, WIN1); }
            for (t = doors) { box(MX0-2, t-8, 0, MX0+2, t+8, 20); box(MX1-2, t-8, 0, MX1+2, t+8, 20); }
            for (y = [MY0 + 4 : 23 : MY1 - 8]) if (min([for (t = doors) abs(y + 3 - t)]) > 11) {
                box(MX0-1, y, WIN0, MX0+2, y+6, WIN1); box(MX1-2, y, WIN0, MX1+1, y+6, WIN1); }
        }
        ribs_x(MX0, MX1, MY1, 1, WIN1, MH); ribs_x(MX0, MX1, MY0, -1, WIN1, MH);
        ribs_y(MY0, MY1, MX1, 1, 20.5, MH); ribs_y(MY0, MY1, MX0, -1, 20.5, MH);
        for (x = [MX0 : 20 : MX1]) { box(x-0.6, MY0-0.6, 0, x+0.6, MY0+0.6, MH); box(x-0.6, MY1-0.6, 0, x+0.6, MY1+0.6, MH); }  // wall columns
        for (t = doors) for (xe = [MX0, MX1]) box(xe-0.8, t-9, 20, xe+0.8, t+9, 21.5);                                 // door headers
    }
    for (x = [MX0 + 2 : 20 : MX1 - 19]) { sash_x(x, MY0, 16, WIN0, WIN1, -1); sash_x(x, MY1, 16, WIN0, WIN1, 1); }
    for (y = [MY0 + 4 : 23 : MY1 - 8]) if (min([for (t = doors) abs(y + 3 - t)]) > 11) { sash_y(MX0, y, 6, WIN0, WIN1, -1); sash_y(MX1, y, 6, WIN0, WIN1, 1); }
    if (era < 1968 && sh(part, "glass")) for (t = doors) for (xe = [MX0, MX1]) box(xe-1.5, t-8, 0, xe-1.1, t+8, 20);   // track doors closed (dark)
    // roof: flat with a 2 ft crown, parapet edge; exhaust vents over every track each bay
    if (sh(part, "roof")) {
        translate([MX0-0.5, 0, MH]) rotate([90,0,90]) linear_extrude(MX1-MX0+1)
            polygon([[MY0-0.5,0],[MY1+0.5,0],[MY1+0.5,0.8],[(MY0+MY1)/2,MCROWN+0.8],[MY0-0.5,0.8]]);
        for (yy = [MY0-0.5, MY1-0.5]) box(MX0-0.5, yy, MH, MX1+0.5, yy+1, MH+1.8);
    }
    if (sh(part, "stacks")) for (t = TRACKS) for (x = [MX0 + 12 : 20 : MX1 - 8])
        translate([x, t, MH + MCROWN * (1 - abs(t - (MY0+MY1)/2) / ((MY1-MY0)/2))]) {
            cylinder(d=2.5, h=5); translate([0,0,5]) cylinder(d1=4.5, d2=1.5, h=1.4); }
    // interior: floor, raised platforms, pits, trusses, units
    if (interior) {
        if (sh(part, "concrete")) {
            box(MX0+1, MY0+1, 0, MX1-1, MY1-1, 0.5);
            for (i = [0:2]) { yc = (TRACKS[i] + TRACKS[i+1]) / 2; box(MX0+12, yc-4, 0, MX1-12, yc+4, 3.5); }   // raised platforms
        }
        if (sh(part, "track")) for (t = TRACKS) { box(MX0-30, t-2.5, 0.5, MX1+30, t-2.2, 0.9); box(MX0-30, t+2.2, 0.5, MX1+30, t+2.5, 0.9);
                                                  box(MX0+12, t-1.9, 0.52, MX1-12, t+1.9, 0.6); }                       // rails + inspection pit
        if (sh(part, "steel")) for (x = [MX0 + 20 : 20 : MX1 - 20]) warren_truss(x, MY0, MY1, 25.5, 6, MCROWN, 8);
        // rev 10: lamps over the pits, parts carts on the platforms, oil barrels
        if (sh(part, "steel")) {
            for (t = TRACKS) for (x = [MX0 + 20 : 30 : MX1 - 20]) ld3_lamp(x, t, 25.5, 6);
            for (i = [0:2]) for (x = [MX0 + 30 : 70 : MX1 - 30]) translate([x, (TRACKS[i] + TRACKS[i+1]) / 2 - 2, 3.5]) cube([5, 3, 2.5]);
        }
        if (sh(part, "steel")) for (x = [MX0 + 4, MX1 - 12]) ld3_barrels(x, MY0 + 3, 6);
        if (sh(part, "cars")) { unit(MX0+30, TRACKS[0]); unit(MX0+86, TRACKS[0]); unit(MX0+40, TRACKS[1]);
                                unit(MX0+150, TRACKS[2], 56); unit(MX0+206, TRACKS[2], 56); unit(MX0+120, TRACKS[3]); }
    }
}
module ld3_lamp(x, y, zc, drop) translate([x, y, zc - drop]) { cylinder(d1=2.2, d2=0.4, h=1.0, $fn=10); cylinder(d=0.08, h=drop, $fn=4); }   // rev 10
module ld3_barrels(x, y, n) for (i = [0:n-1]) translate([x + (i%3)*2.3, y + floor(i/3)*2.3, 0.5]) cylinder(d=2, h=2.9, $fn=10);   // rev 10
module warren_truss(x, y0, y1, zb, d_end, crown, n) {     // bottom chord flat, top chord crowned, diagonals
    span = y1 - y0; p = span / n;
    function top(y) = zb + d_end + crown * (1 - abs(y - (y0+y1)/2) / (span/2));
    box(x-0.4, y0, zb-0.4, x+0.4, y1, zb+0.4);
    for (i = [0:n-1]) {
        ya = y0 + i*p; yb = ya + p;
        hull() { translate([x, ya, top(ya)]) cube(0.8, center=true); translate([x, yb, top(yb)]) cube(0.8, center=true); }
        hull() { translate([x, (i%2==0)?ya:yb, top((i%2==0)?ya:yb)]) cube(0.5, center=true); translate([x, (i%2==0)?yb:ya, zb]) cube(0.5, center=true); }
    }
}
module unit(x, y, len=50) {      // EMD F/GP-class unit block, Milwaukee orange and black at render time
    translate([x, y-5, 1.0]) cube([len, 10, 3.5]);
    translate([x+2, y-4.8, 4.5]) cube([len-4, 9.6, 10]);
    translate([x+len-12, y-4.8, 14.5]) cube([6, 9.6, 0.8]);
}

// ---------------- 1968 south addition ----------------
module south_addition(part, interior) {
    function rz(y) = AH0 + (AH1 - AH0) * (y - AY0) / (MY0 - AY0);
    if (sh(part, "concrete")) difference() {
        union() { box(MX0, AY0, 0, MX1, AY0+1, 3); box(MX0, AY0, 0, MX0+1, MY0, 3); box(MX1-1, AY0, 0, MX1, MY0, 3); }
        for (t = ATRACKS) { box(MX0-2, t-9, -1, MX0+2, t+9, 21); box(MX1-2, t-9, -1, MX1+2, t+9, 21); }
    }
    if (sh(part, "blue")) {
        difference() {
            union() { box(MX0, AY0, 3, MX1, AY0+1, AH0);
                      for (xe = [MX0, MX1-1]) translate([xe, 0, 0]) rotate([90,0,90]) linear_extrude(1)
                          polygon([[AY0,3],[MY0,3],[MY0,AH1],[AY0,AH0]]); }
            for (t = ATRACKS) { box(MX0-2, t-9, 0, MX0+2, t+9, 20); box(MX1-2, t-9, 0, MX1+2, t+9, 20); }   // 18 x 20 ft OHD
            for (x = [MX0 + 30 : 40 : MX1 - 20]) box(x, AY0-1, 14, x+12, AY0+2, 20);                       // ribbon windows
        }
        ribs_x(MX0, MX1, AY0, -1, 3, AH0, 2.0);
        for (t = ATRACKS) for (xe = [MX0, MX1]) box(xe-0.8, t-9.5, 20, xe+0.8, t+9.5, 23);            // blue fascia over doors
    }
    if (sh(part, "glass")) for (x = [MX0 + 30 : 40 : MX1 - 20]) box(x, AY0-0.3, 14, x+12, AY0+0.3, 20);
    if (sh(part, "steel")) for (t = ATRACKS) for (xe = [MX0, MX1]) box(xe-1.4, t-9, 15, xe-1.0, t+9, 20);   // doors part open
    if (sh(part, "roof")) translate([MX0-0.5, 0, 0]) rotate([90,0,90]) linear_extrude(MX1-MX0+1)
        polygon([[AY0-0.5, AH0],[MY0, AH1],[MY0, AH1+0.8],[AY0-0.5, AH0+0.8]]);
    if (sh(part, "stacks")) for (t = ATRACKS) for (x = [MX0 + 22 : 40 : MX1 - 8]) translate([x, t, rz(t)]) { cylinder(d=2.5, h=4); translate([0,0,4]) cylinder(d1=4.5, d2=1.5, h=1.4); }
    if (interior) {
        if (sh(part, "concrete")) box(MX0+1, AY0+1, 0, MX1-1, MY0, 0.5);
        if (sh(part, "track")) for (t = ATRACKS) { box(MX0-30, t-2.5, 0.5, MX1+30, t-2.2, 0.9); box(MX0-30, t+2.2, 0.5, MX1+30, t+2.5, 0.9);
                                                   box(MX0+10, t-1.9, 0.52, MX1-10, t+1.9, 0.6); }
        if (sh(part, "steel")) for (x = [MX0 + 20 : 20 : MX1 - 20]) box(x-0.4, AY0, rz(AY0)-1.2, x+0.4, MY0, rz(MY0)-1.2);   // I-beam trusses (level, E)
        if (sh(part, "cars")) { unit(MX0+60, ATRACKS[0], 56); unit(MX0+180, ATRACKS[1]); }
    }
}

// ---------------- machine bay (west end, drop table, 30 ton crane) ----------------
module machine_bay(part, interior) {
    if (sh(part, "concrete")) difference() {
        union() { box(BX0, BY0, 0, MX0, BY0+1, BASE); box(BX0, BY1-1, 0, MX0, BY1, BASE); box(BX0, BY0, 0, BX0+1, BY1, BASE); }
        box(BX0-2, TRACKS[1]-8, -1, BX0+2, TRACKS[1]+8, 21);
    }
    if (sh(part, "steel")) {
        difference() {
            union() { box(BX0, BY0, BASE, MX0, BY0+1, BH); box(BX0, BY1-1, BASE, MX0, BY1, BH); box(BX0, BY0, BASE, BX0+1, BY1, BH); }
            for (x = [BX0 + 4, BX0 + 30]) { box(x, BY0-1, WIN0, x+20, BY0+2, 28); box(x, BY1-2, WIN0, x+20, BY1+1, 28); }
            box(BX0-2, TRACKS[1]-8, 0, BX0+2, TRACKS[1]+8, 20);
        }
        ribs_x(BX0, MX0, BY1, 1, 28, BH); ribs_x(BX0, MX0, BY0, -1, 28, BH); ribs_y(BY0, BY1, BX0, -1, 20.5, BH);
    }
    for (x = [BX0 + 4, BX0 + 30]) { sash_x(x, BY0, 20, WIN0, 28, -1); sash_x(x, BY1, 20, WIN0, 28, 1); }
    if (sh(part, "roof")) box(BX0-0.5, BY0-0.5, BH, MX0+0.5, BY1+0.5, BH+1.2);
    if (interior) {
        if (sh(part, "concrete")) box(BX0+1, BY0+1, 0, MX0, BY1-1, 0.5);
        if (sh(part, "track")) { box(BX0+14, TRACKS[1]-6, 0.52, BX0+44, TRACKS[1]+6, 0.6);         // drop table pit
                                 box(BX0-20, TRACKS[1]-2.5, 0.5, MX0, TRACKS[1]-2.2, 0.9); box(BX0-20, TRACKS[1]+2.2, 0.5, MX0, TRACKS[1]+2.5, 0.9); }
        if (sh(part, "steel")) {      // 30 ton crane, 52 ft span across the bay, runway along y
            for (xx = [BX0 + 2.5, BX0 + 54.5]) box(xx-0.8, BY0+1, 30, xx+0.8, BY1-1, 32.5);
            box(BX0+2.5, -4, 32.5, BX0+54.5, 4, 36); box(BX0+24, -3, 29, BX0+32, 3, 32.5);
        }
    }
}

// ---------------- north annex: offices, lockers (brick, 2 storeys) ----------------
module north_annex(part, interior) {
    if (sh(part, "brick")) difference() {
        box(NX0, MY1, 0, NX1, NY1, NH);
        if (interior) box(NX0+1, MY1, 0.5, NX1-1, NY1-1, NH-1);
        for (z = [4, 17]) {
            for (x = [NX0 + 6 : 12 : NX1 - 8]) box(x, NY1-2, z, x+5, NY1+1, z+7);
            for (y = [MY1 + 6 : 12 : NY1 - 8]) { box(NX0-1, y, z, NX0+2, y+5, z+7); box(NX1-2, y, z, NX1+1, y+5, z+7); }
        }
        box(NX1-2, MY1+4, 0, NX1+1, MY1+12, 8);                // door
    }
    if (sh(part, "glass")) for (z = [4, 17]) {
        for (x = [NX0 + 6 : 12 : NX1 - 8]) box(x, NY1-1.3, z, x+5, NY1-0.9, z+7);
        for (y = [MY1 + 6 : 12 : NY1 - 8]) { box(NX0+0.9, y, z, NX0+1.3, y+5, z+7); box(NX1-1.3, y, z, NX1-0.9, y+5, z+7); }
    }
    if (sh(part, "concrete")) { box(NX0-0.5, NY1-0.5, NH-0.6, NX1+0.5, NY1+0.3, NH+0.6); box(NX0, MY1, 0, NX1, NY1, 0.5); }   // coping, floor
    if (sh(part, "roof")) box(NX0-0.3, MY1, NH, NX1+0.3, NY1+0.3, NH+0.8);
}

// ---------------- outside: sanding tower, fuel and lube tanks (places E) ----------------
module outside(part) {
    if (sh(part, "steel")) translate([186, TRACKS[3] - 4, 0]) {            // black steel sanding tower with bin and spouts
        for (dx = [0, 8]) for (dy = [0, 8]) translate([dx-0.5, dy-0.5, 0]) cube([1, 1, 46]);
        for (z = [8 : 8 : 40]) { box(0, -0.3, z, 8, 0.3, z+0.6); box(0, 7.7, z, 8, 8.3, z+0.6); box(-0.3, 0, z, 0.3, 8, z+0.6); box(7.7, 0, z, 8.3, 8, z+0.6); }
        translate([-2, -2, 46]) cube([12, 12, 14]);
        for (s = [-1, 1]) translate([4, 4, 48]) rotate([0, 0, s > 0 ? 0 : 180]) rotate([0, 60, 0]) cylinder(d=1, h=16);
    }
    if (sh(part, "steel")) {                                    // horizontal fuel / lube oil tanks on saddles
        for (i = [0:1]) translate([60 + i*40, 80, 6]) rotate([0, 90, 0]) cylinder(d=10, h=34);
        for (i = [0:2]) translate([40 + i*14, 96, 0]) cylinder(d=10, h=16);
    }
}

// ---------------- the whole building ----------------
module ld3(part="all", era=1975, interior=true) {
    $part = part;
    if (era >= 1950) {
        main_house(part, era, interior);
        machine_bay(part, interior);
        north_annex(part, interior);
        outside(part);
        if (era >= 1968) south_addition(part, interior);
    }
}
// placed in the Milwaukee Shops site (DNR frame): centre (245, -455), axis 37 deg
module ld3_site(part="all", era=1975, interior=false) translate([245, -455, 0]) rotate([0, 0, 37]) ld3(part, era, interior);

scale(SCALE) ld3(PART, ERA, INTERIOR);
