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
        if (interior) cd76_rev10(part, era);   // rev 10 contents (detail_lib props)
    }
}


// ---- rev 10 (15 Dec 2026): contents by building name and use - best guess, low polygon ----

module cd76_rev10(part, era) {
    if (dshow(part, "steel")) {
        for (s = [-1, 1]) translate([-1540, -1276 + s*11 - 0.2, 0.5]) cube([110, 0.4, 20]);    // spray booth walls round the middle track
        translate([-1540, -1287, 20.5]) cube([110, 22, 0.4]);
        for (x = [-1530 : 20 : -1440]) translate([x, -1288.5, 12]) rotate([90, 0, 0]) difference() { cylinder(d=5, h=1.5, center=true, $fn=16); cylinder(d=4.4, h=2, center=true, $fn=16); }   // exhaust fans
        difference() { translate([-1636, -1312, 0.5]) cube([80, 24, 18]); translate([-1635.5, -1311.5, 0]) cube([79, 23, 18]); translate([-1640, -1307, 0]) cube([10, 14, 16]); }   // sandblast room
    }
    if (dshow(part, "concrete")) translate([-1635, -1311, 0.55]) cube([78, 22, 0.25]);           // grit on the floor
    for (x = [-1420 : 15 : -1370]) barrel_group(x, -1335, 6, part);                             // paint drums
    if (dshow(part, "steel")) for (x = [-1620 : 50 : -1370]) hanging_lamp(x, -1240, 30, 8, part);
}

bldg_cd76_paint_sandblast_shop_1946_detail(PART, ERA, INTERIOR);
