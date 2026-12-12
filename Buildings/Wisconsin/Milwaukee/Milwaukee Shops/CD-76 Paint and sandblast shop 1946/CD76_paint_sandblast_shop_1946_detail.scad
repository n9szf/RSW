// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-76 Passenger car paint, sandblast and repair shop (1946) (detailed)
//  CD76_paint_sandblast_shop_1946_detail.scad  (site/DNR frame, feet; x = 0 at the 35th St viaduct)
//  SOURCES (private reference, Research Library\RSW\Milwaukee Shops):
//   - Wisconsin DNR site plan c.2000 (outline), 1975 plant map E-17822 (number, year),
//     1944 Battey & Childs plot plan, Exhibit MOE-3 c.1985 (use), 1910 Sanborn sheet 733.
//   - 1944 plot plan: 'new' passenger car paint, sand blast and repair shop.
//  Site-model notes carried over:
//  Number, year and outline: company plant map 'Milwaukee Shops' E-17822, 9-8-75,
//  fitted to the DNR frame (residuals about 40 ft). Heights: 1910 Sanborn or E.
//  Interior: paint tracks, coaches and scaffolds (Magazine Jul-Aug 1963; layout E).
//  ESTIMATES (E): siding ribs, mullions, truss depth.
//  PART: all | brick | cream | steel | concrete | roof | glass | track | stacks | cars
// =====================================================================
include <../buildings/shops_lib.scad>
include <../detail_lib.scad>

PART = "all"; ERA = 1947; INTERIOR = true;

module bldg_cd76_paint_sandblast_shop_1946_detail(part="all", era=1947, interior=true) {
    if (era >= 1946 && era <= 1985) {
        rect_building(-1638, -1276, 287, 125, 30, "monitor", "steel", part, interior, doors=[["W", 30, 16, 20], ["W", 54, 16, 20], ["W", 78, 16, 20]]);
        if (interior) {
            // three paint tracks entering from the transfer table on the west (E);
            // 1963 Magazine: cars spray-painted, then stencilled from scaffolds.
            if (show(part, "track")) for (ty=[-1300, -1276, -1252]) floor_track([-1658, ty], [-1355, ty]);
            if (show(part, "steel")) for (ty=[-1300, -1276, -1252]) for (sx=[-1623 : 40 : -1371])
                for (s=[-1,1]) translate([sx, ty+s*8-0.5, 0]) cube([1, 1, 12]);          // scaffold posts
            if (show(part, "cars")) { coach(-1618, -1300, 80); coach(-1523, -1300, 80); coach(-1618, -1276, 80); coach(-1523, -1276, 80); coach(-1618, -1252, 80); coach(-1523, -1252, 80); }
        }
        // ---- detail (detail_lib.scad) ----
        dress_rect(-1638, -1276, 287, 125, 30, "steel", part, []);
        poly_trusses([[-1638,-1338.5],[-1351.0,-1338.5],[-1351.0,-1213.5],[-1638,-1213.5]], 30, 20, part, interior);
    }
}

bldg_cd76_paint_sandblast_shop_1946_detail(PART, ERA, INTERIOR);
