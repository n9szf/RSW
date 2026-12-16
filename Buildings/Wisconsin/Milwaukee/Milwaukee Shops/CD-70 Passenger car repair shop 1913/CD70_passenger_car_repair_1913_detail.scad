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
            // rev 10: rolling stock moved to cd70_rev10 (coaches on horses, trucks out)
        }
        // ---- detail (detail_lib.scad) ----
        dress_rect(-1930, -1044, 595, 113, 30, "brick", part, []);
        poly_trusses([[-1930,-1100.5],[-1335.0,-1100.5],[-1335.0,-987.5],[-1930,-987.5]], 30, 20, part, interior);
        if (interior) cd70_rev10(part, era);   // rev 10 contents (detail_lib props)
    }
}


// ---- rev 10 (15 Dec 2026): contents by building name and use - best guess, low polygon ----

module cd70_rev10(part, era) {
    if (dshow(part, "wood")) translate([-1928.5, -1099, 0.5]) cube([592, 110, 0.12]);           // dark wood block floor
    for (t = [0:2]) for (k = [0:5]) {
        ty = [-1068, -1044, -1020][t]; x = -1910 + k*95;
        if ((k + t) % 2 == 0) car_on_horses(x, ty, 80, 0, part);
        else if (dshow(part, "cars")) coach(x, ty, 80);
    }
    if (dshow(part, "steel")) {
        for (x = [-1900 : 95 : -1400]) for (k = [0:3]) translate([x + 85, -1090 + k*0.2, 0.5 + k*1.2]) cube([6, 3, 1.1]);   // seat stacks
        for (x = [-1900 : 50 : -1360]) for (y = [-1056, -1032]) hanging_lamp(x, y, 30, 8, part);
    }
}

bldg_cd70_passenger_car_repair_1913_detail(PART, ERA, INTERIOR);
