// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - LD-36 Locomotive machine and erecting shop (1882) (detailed)
//  LD36_locomotive_machine_erecting_shop_detail.scad  (site/DNR frame, feet; x = 0 at the 35th St viaduct)
//  SOURCES (private reference, Research Library\RSW\Milwaukee Shops):
//   - Wisconsin DNR site plan c.2000 (outline), 1975 plant map E-17822 (number, year),
//     1944 Battey & Childs plot plan, Exhibit MOE-3 c.1985 (use), 1910 Sanborn sheet 733.
//   - Company plan 'LD1 - LD35 - LD36' (R.A. De Karske): stall tracks off the 70'-2" x 690' transfer pit,
//     machine shop and machining areas, transmission shop, office wing.
//   - Karske colour photos 'machine shop' 1-10 and 'transfer table' 1-8 (c.1980): Cream City brick,
//     gable ends to the transfer pit with arched windows, long gabled roofs with skylights.
//  Site-model notes carried over:
//  Outline: Wisconsin DNR case 02-41-000228, Sigma site plan (1 in = 200 ft, c.2000).
//  Uses: DNR Table 1; 1910 matches and heights: Sanborn vol. 7 sheet 733.
//  1975 company map: LD-36 (1882), transfer table along the north side.
//  ESTIMATES (E): pilaster rhythm (16 ft), arch heads, truss depth, cornice; 9 gables about 70 ft wide.
//  PART: all | brick | cream | steel | concrete | roof | glass | track | stacks | cars
// =====================================================================
include <../buildings/shops_lib.scad>
include <../detail_lib.scad>

PART = "all"; ERA = 1947; INTERIOR = true;

module bldg_ld36_locomotive_machine_erecting_shop_detail(part="all", era=1947, interior=true) {
    if (era >= 1882 && era <= 1985) {
        poly_building([[-998,-555],[-997,-671],[-991,-692],[-968,-692],[-966,-676],[-838,-674],[-836,-717],[-684,-716],[-682,-744],[-596,-744],[-594,-716],[-410,-716],[-408,-640],[-369,-639],[-370,-578],[-408,-577],[-412,-547],[-694,-550],[-696,-544],[-832,-544],[-834,-550],[-995,-552]], 40, "none", "cream", part, interior, []);
        if (interior) {
            // LD-36 locomotive machine and erecting shop. 1975 map: the transfer table runs E-W along
            // its north side, so engines stand on N-S stall tracks across the shop. 1910: steel truss
            // roof, iron columns. 1963: drop pit, cranes lift engines and generators. Stall spacing,
            // 30 ft column spacing and 30 ft crane rails are ESTIMATES.
            if (show(part, "steel")) {
                column_rows(-985, -420, [-610, -680], 30, 38);
                crane_bay(-985, -415, -680, 70, 30, [-900, -700, -520]);
                for (mx=[-960 : 90 : -440]) machine(mx, -725, 14, 8, 6);
            }
            if (show(part, "track")) for (sx=[-950 : 48 : -440]) { floor_track([sx, -549], [sx, -700]); pit(sx, -560, 120, 4, -90); }
            if (show(part, "cars")) for (sx=[-902, -758, -566]) {
                if (era < 1955) translate([sx, -555, 0]) rotate([0,0,-90]) steam_loco(0, 0, 100);
                else translate([sx, -560, 0]) rotate([0,0,-90]) diesel(0, 0, 50);
            }
        }
        // ---- detail (detail_lib.scad) ----
        cut_ring([], 400) dress_poly([[-998,-555],[-997,-671],[-991,-692],[-968,-692],[-966,-676],[-838,-674],[-836,-717],[-684,-716],[-682,-744],[-596,-744],[-594,-716],[-410,-716],[-408,-640],[-369,-639],[-370,-578],[-408,-577],[-412,-547],[-694,-550],[-696,-544],[-832,-544],[-834,-550],[-995,-552]], 40, "cream", part, interior);
        cut_ring([], 400) poly_trusses([[-998,-555],[-997,-671],[-991,-692],[-968,-692],[-966,-676],[-838,-674],[-836,-717],[-684,-716],[-682,-744],[-596,-744],[-594,-716],[-410,-716],[-408,-640],[-369,-639],[-370,-578],[-408,-577],[-412,-547],[-694,-550],[-696,-544],[-832,-544],[-834,-550],[-995,-552]], 40, 20, part, interior);
        poly_roof([[-998,-555],[-997,-671],[-991,-692],[-968,-692],[-966,-676],[-838,-674],[-836,-717],[-684,-716],[-682,-744],[-596,-744],[-594,-716],[-410,-716],[-408,-640],[-369,-639],[-370,-578],[-408,-577],[-412,-547],[-694,-550],[-696,-544],[-832,-544],[-834,-550],[-995,-552]], 40, 9, "y", "cream", part, 0.45, []);
    }
}

bldg_ld36_locomotive_machine_erecting_shop_detail(PART, ERA, INTERIOR);
