// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - LD-37 Locomotive blacksmith shop, later electric shop (1880) (detailed)
//  LD37_locomotive_blacksmith_shop_detail.scad  (site/DNR frame, feet; x = 0 at the 35th St viaduct)
//  SOURCES (private reference, Research Library\RSW\Milwaukee Shops):
//   - Wisconsin DNR site plan c.2000 (outline), 1975 plant map E-17822 (number, year),
//     1944 Battey & Childs plot plan, Exhibit MOE-3 c.1985 (use), 1910 Sanborn sheet 733.
//   - Karske photos 'electric shop' 1-13: long Cream City brick building, gabled roof with skylights,
//     segmental-arch windows between pilasters, round window in the gable.
//  Site-model notes carried over:
//  Outline: Wisconsin DNR case 02-41-000228, Sigma site plan (1 in = 200 ft, c.2000).
//  Uses: DNR Table 1; 1910 matches and heights: Sanborn vol. 7 sheet 733.
//  Interior: furnaces on the north wall (1910 Sanborn); hammers E.
//  ESTIMATES (E): pilaster rhythm, truss depth, forge layout; one gable along the length (wings share it).
//  PART: all | brick | cream | steel | concrete | roof | glass | track | stacks | cars
// =====================================================================
include <../buildings/shops_lib.scad>
include <../detail_lib.scad>

PART = "all"; ERA = 1947; INTERIOR = true;

module bldg_ld37_locomotive_blacksmith_shop_detail(part="all", era=1947, interior=true) {
    if (era >= 1880 && era <= 1985) {
        poly_building([[-408,-780],[-910,-786],[-910,-898],[-850,-897],[-848,-864],[-676,-862],[-674,-878],[-651,-878],[-648,-896],[-596,-896],[-594,-862],[-568,-860],[-558,-863],[-558,-881],[-520,-880],[-518,-1014],[-406,-1014]], 18, "none", "cream", part, interior, []);
        if (interior) {
            // Locomotive blacksmith shop. 1910 Sanborn: furnaces along the north wall.
            if (show(part, "brick")) for (fx=[-895 : 32 : -430]) translate([fx, -797, 0]) cube([10, 8, 7]);
            if (show(part, "stacks")) for (fx=[-895 : 32 : -430]) translate([fx+5, -790, 7]) cylinder(d=2.5, h=16, $fn=12);
            if (show(part, "steel")) {
                column_rows(-890, -420, [-850], 32, 18);
                for (hx=[-870 : 64 : -460]) { machine(hx, -830, 6, 6, 14); machine(hx+30, -830, 5, 5, 3.5); }   // steam hammers + anvils
            }
        }
        // ---- detail (detail_lib.scad) ----
        cut_ring([], 400) dress_poly([[-408,-780],[-910,-786],[-910,-898],[-850,-897],[-848,-864],[-676,-862],[-674,-878],[-651,-878],[-648,-896],[-596,-896],[-594,-862],[-568,-860],[-558,-863],[-558,-881],[-520,-880],[-518,-1014],[-406,-1014]], 18, "cream", part, interior);
        cut_ring([], 400) poly_trusses([[-408,-780],[-910,-786],[-910,-898],[-850,-897],[-848,-864],[-676,-862],[-674,-878],[-651,-878],[-648,-896],[-596,-896],[-594,-862],[-568,-860],[-558,-863],[-558,-881],[-520,-880],[-518,-1014],[-406,-1014]], 18, 20, part, interior);
        poly_roof([[-408,-780],[-910,-786],[-910,-898],[-850,-897],[-848,-864],[-676,-862],[-674,-878],[-651,-878],[-648,-896],[-596,-896],[-594,-862],[-568,-860],[-558,-863],[-558,-881],[-520,-880],[-518,-1014],[-406,-1014]], 18, 2, "x", "cream", part, 0.35, []);
        if (interior) ld37_rev10(part, era);   // rev 10 contents (detail_lib props)
    }
}


// ---- rev 10 (15 Dec 2026): contents by building name and use - best guess, low polygon ----

module ld37_rev10(part, era) {
    // coal bins and bar stock racks along the south side of the forge floor; anvils by the hammers
    if (dshow(part, "brick")) for (x = [-890 : 96 : -440]) difference() { translate([x, -862, 0]) cube([14, 7, 4]); translate([x + 1, -861, 1]) cube([12, 5, 4]); }
    if (dshow(part, "roof")) for (x = [-890 : 96 : -440]) translate([x + 1, -861, 2.6]) cube([12, 5, 0.6]);   // coal in the bins (black)
    if (dshow(part, "steel")) {
        for (x = [-842 : 96 : -460]) { parts_rack(x, -858, 16, 0, part, 5); for (k = [0:2]) translate([x, -858.6 + k*0.5, 1.3 + k*2.3]) rotate([0, 90, 0]) cylinder(d=0.35, h=16, $fn=5); }
        for (hx = [-870 : 64 : -460]) translate([hx + 8, -826, 0.5]) { cylinder(d=1.2, h=2, $fn=8); translate([-1.2, -0.5, 2]) cube([2.4, 1, 0.8]); }
        for (x = [-880 : 40 : -440]) hanging_lamp(x, -815, 18, 4, part);
    }
    // electric side (1950 on, E): traction motors on stands, an armature oven, coil benches
    if (era >= 1950 && dshow(part, "steel")) {
        for (x = [-508 : 14 : -440]) for (y = [-1000, -980]) { translate([x - 2, y - 2, 0.5]) cube([4, 4, 2.5]); translate([x - 2.5, y, 5]) rotate([0, 90, 0]) cylinder(d=4, h=5, $fn=12); }
        translate([-430, -1008, 0.5]) cube([16, 10, 10]);                                    // armature oven
        for (i = [0:4]) workbench(-508 + i*16, -940, 12, 0, part);                            // coil benches
        for (y = [-960 : 25 : -900]) parts_rack(-418, y, 12, 90, part, 7);
    }
}

bldg_ld37_locomotive_blacksmith_shop_detail(PART, ERA, INTERIOR);
