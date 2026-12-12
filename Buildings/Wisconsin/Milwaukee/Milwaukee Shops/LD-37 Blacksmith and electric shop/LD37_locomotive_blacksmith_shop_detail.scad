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
    }
}

bldg_ld37_locomotive_blacksmith_shop_detail(PART, ERA, INTERIOR);
