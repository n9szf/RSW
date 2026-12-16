// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-25/26 Wood mill (1882) (detailed)
//  CD25-26_mill_detail.scad  (site/DNR frame, feet; x = 0 at the 35th St viaduct)
//  SOURCES (private reference, Research Library\RSW\Milwaukee Shops):
//   - Wisconsin DNR site plan c.2000 (outline), 1975 plant map E-17822 (number, year),
//     1944 Battey & Childs plot plan, Exhibit MOE-3 c.1985 (use), 1910 Sanborn sheet 733.
//   - Karske photos 'carpentry and wood mill shop' 1-2: long brick building with a monitor roof.
//  Site-model notes carried over:
//  Outline: Wisconsin DNR case 02-41-000228, Sigma site plan (1 in = 200 ft, c.2000).
//  Uses: DNR Table 1; 1910 matches and heights: Sanborn vol. 7 sheet 733.
//  ESTIMATES (E): pilaster rhythm, window heads, truss depth.
//  PART: all | brick | cream | steel | concrete | roof | glass | track | stacks | cars
// =====================================================================
include <../buildings/shops_lib.scad>
include <../detail_lib.scad>

PART = "all"; ERA = 1947; INTERIOR = true;

module bldg_cd25_26_mill_detail(part="all", era=1947, interior=true) {
    if (era >= 1882 && era <= 1985) {
        poly_building([[-1194,-652],[-1107,-652],[-1107,-1061],[-1192,-1061],[-1192,-965],[-1251,-965],[-1251,-813],[-1192,-813],[-1192,-743],[-1205,-743],[-1205,-713],[-1194,-713]], 30, "monitor", "brick", part, interior, []);
        // ---- detail (detail_lib.scad) ----
        cut_ring([], 400) dress_poly([[-1194,-652],[-1107,-652],[-1107,-1061],[-1192,-1061],[-1192,-965],[-1251,-965],[-1251,-813],[-1192,-813],[-1192,-743],[-1205,-743],[-1205,-713],[-1194,-713]], 30, "brick", part, interior);
        cut_ring([], 400) poly_trusses([[-1194,-652],[-1107,-652],[-1107,-1061],[-1192,-1061],[-1192,-965],[-1251,-965],[-1251,-813],[-1192,-813],[-1192,-743],[-1205,-743],[-1205,-713],[-1194,-713]], 30, 20, part, interior);
        if (interior) cd25_rev10(part, era);
        cd25_cyclone(part);                                                   // rev 10: roof cyclone   // rev 10 contents (detail_lib props)
    }
}


// ---- rev 10 (15 Dec 2026): contents by building name and use - best guess, low polygon ----

module cd25_rev10(part, era) {
    belt = era < 1945 ? 16 : 0;
    if (dshow(part, "steel")) {
        for (y = [-1040 : 45 : -680]) {
            translate([-1178, y, 0.5]) { translate([-1, -1, 0]) cube([2, 2, 11]); translate([0, 0, 2]) rotate([0, 90, 0]) cylinder(d=4.5, h=0.6, center=true, $fn=16);
                                         translate([0, 0, 9]) rotate([0, 90, 0]) cylinder(d=4.5, h=0.6, center=true, $fn=16); translate([-3, -3, 3]) cube([6, 6, 0.4]); }   // band saws
            translate([-1150, y - 8, 0.5]) { cube([5, 16, 3]); translate([2.5, 8, 3]) rotate([0, 90, 0]) cylinder(d=2.4, h=0.1, center=true, $fn=16); }   // rip saws
            translate([-1128, y - 6, 0.5]) cube([6, 12, 4]);                                // planers
            if (belt > 0) for (xx = [-1178, -1148, -1125]) translate([xx, y, 4]) cube([0.15, 0.1, belt - 4]);
        }
        for (y = [-950 : 30 : -830]) parts_rack(-1240, y, 24, 90, part, 9);               // lumber racks (west wing)
    }
    if (dshow(part, "wood")) for (y = [-950 : 30 : -830]) for (k = [0:3]) translate([-1241.5, y, 1.2 + k*2.3]) cube([3, 24, 1.2]);   // stacked lumber
    if (dshow(part, "concrete")) for (y = [-1020 : 90 : -700]) translate([-1160, y, 0.5]) scale([1, 1.4, 1]) cylinder(d1=8, d2=0.5, h=3, $fn=10);   // sawdust piles (pale)
    if (belt > 0 && dshow(part, "steel")) for (xx = [-1178, -1148, -1125]) translate([xx, -1055, belt]) rotate([-90, 0, 0]) cylinder(d=0.3, h=390, $fn=6);                       // line shafts along the mill
}
module cd25_cyclone(part) if (dshow(part, "steel")) translate([-1150, -760, 30]) {         // on the roof, both eras (E)
    translate([0, 0, 16]) cylinder(d=10, h=8, $fn=16); translate([0, 0, 6]) cylinder(d1=1.5, d2=10, h=10, $fn=16);
    for (a = [0, 120, 240]) rotate([0, 0, a]) translate([4, -0.3, 0]) cube([0.6, 0.6, 18]);
    translate([-0.8, -0.8, 24]) cube([1.6, 30, 1.6]);
}

bldg_cd25_26_mill_detail(PART, ERA, INTERIOR);
