// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-70 Passenger car repair shop (1913) (detailed)
//  CD70_passenger_car_repair_1913_detail.scad  (site/DNR frame, feet; x = 0 at the 35th St viaduct)
//  SOURCES (private reference, Research Library\RSW\Milwaukee Shops):
//   - Wisconsin DNR site plan c.2000 (outline), 1975 plant map E-17822 (number, year),
//     1944 Battey & Childs plot plan, Exhibit MOE-3 c.1985 (use), 1910 Sanborn sheet 733.
//   - Karske photos 'passenger car repair shop' 1-2: brick walls, monitor roof with many sash.
//  Site-model notes carried over:
//  Number, year and outline: company plant map 'Milwaukee Shops' E-17822, 9-8-75,
//  fitted to the DNR frame (residuals about 40 ft). Heights: 1910 Sanborn or E.
//  Interior: paint tracks, coaches and scaffolds (Magazine Jul-Aug 1963; layout E).
//  ESTIMATES (E): pilaster rhythm, window heads, truss depth.
//  PART: all | brick | cream | steel | concrete | roof | glass | track | stacks | cars
// =====================================================================
include <../buildings/shops_lib.scad>
include <../detail_lib.scad>

PART = "all"; ERA = 1947; INTERIOR = true;

module bldg_cd70_passenger_car_repair_1913_detail(part="all", era=1947, interior=true) {
    if (era >= 1913 && era <= 1985) {
        rect_building(-1930, -1044, 595, 113, 30, "monitor", "brick", part, interior, doors=[["W", 24, 16, 20], ["W", 48, 16, 20], ["W", 72, 16, 20]]);
        if (interior) {
            // three paint tracks entering from the transfer table on the west (E);
            // 1963 Magazine: cars spray-painted, then stencilled from scaffolds.
            if (show(part, "track")) for (ty=[-1068, -1044, -1020]) floor_track([-1950, ty], [-1339, ty]);
            if (show(part, "steel")) for (ty=[-1068, -1044, -1020]) for (sx=[-1915 : 40 : -1355])
                for (s=[-1,1]) translate([sx, ty+s*8-0.5, 0]) cube([1, 1, 12]);          // scaffold posts
            if (show(part, "cars")) { coach(-1910, -1068, 80); coach(-1815, -1068, 80); coach(-1720, -1068, 80); coach(-1625, -1068, 80); coach(-1530, -1068, 80); coach(-1910, -1044, 80); coach(-1815, -1044, 80); coach(-1720, -1044, 80); coach(-1625, -1044, 80); coach(-1530, -1044, 80); coach(-1910, -1020, 80); coach(-1815, -1020, 80); coach(-1720, -1020, 80); coach(-1625, -1020, 80); coach(-1530, -1020, 80); }
        }
        // ---- detail (detail_lib.scad) ----
        dress_rect(-1930, -1044, 595, 113, 30, "brick", part, []);
        poly_trusses([[-1930,-1100.5],[-1335.0,-1100.5],[-1335.0,-987.5],[-1930,-987.5]], 30, 20, part, interior);
    }
}

bldg_cd70_passenger_car_repair_1913_detail(PART, ERA, INTERIOR);
