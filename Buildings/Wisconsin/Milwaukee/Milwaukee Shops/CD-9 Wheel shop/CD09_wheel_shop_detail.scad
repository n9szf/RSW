// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-9 Wheel shop (1906) (detailed)
//  CD09_wheel_shop_detail.scad  (site/DNR frame, feet; x = 0 at the 35th St viaduct)
//  SOURCES (private reference, Research Library\RSW\Milwaukee Shops):
//   - Wisconsin DNR site plan c.2000 (outline), 1975 plant map E-17822 (number, year),
//     1944 Battey & Childs plot plan, Exhibit MOE-3 c.1985 (use), 1910 Sanborn sheet 733.
//   - Karske photos 'wheel shop' 1-3: light-coloured walls, gabled roof with a monitor.
//   - Milwaukee Road Magazine Jul-Aug 1963: 36,000 wheels a year, automated from 1962.
//  Site-model notes carried over:
//  Outline: Wisconsin DNR case 02-41-000228, Sigma site plan (1 in = 200 ft, c.2000).
//  Uses: DNR Table 1; 1910 matches and heights: Sanborn vol. 7 sheet 733.
//  Interior (1950+): wheel shop, Magazine Jul-Aug 1963 p. 6 photos.
//  ESTIMATES (E): pilaster rhythm, window heads, truss depth.
//  PART: all | brick | cream | steel | concrete | roof | glass | track | stacks | cars
// =====================================================================
include <../buildings/shops_lib.scad>
include <../detail_lib.scad>

PART = "all"; ERA = 1947; INTERIOR = true;

module bldg_cd09_wheel_shop_detail(part="all", era=1947, interior=true) {
    if (era >= 1906 && era <= 1986) {
        poly_building([[-1220,125],[-1226,126],[-1226,169],[-1233,170],[-1769,165],[-1831,162],[-1830,82],[-1723,82],[-1720,55],[-1696,56],[-1694,83],[-1526,82],[-1522,66],[-1480,66],[-1478,83],[-1420,82],[-1419,64],[-1386,64],[-1384,82],[-1227,82],[-1226,124]], 18, "monitor", "concrete", part, interior, []);
        if (interior) {
            if (show(part, "track")) floor_track([-1835, 120], [-1222, 120]);
            if (show(part, "steel")) {
                column_rows(-1820, -1235, [100, 140], 30, 16);
                for (rx=[-1800 : 12 : -1250]) translate([rx, 88, 0]) cube([1, 1, 3]);           // wheel rails
            }
            if (show(part, "cars")) for (wx=[-1795 : 8 : -1260]) { wheelset(wx, 92); wheelset(wx, 102); }
        }
        cut_ring([], 400) dress_poly([[-1220,125],[-1226,126],[-1226,169],[-1233,170],[-1769,165],[-1831,162],[-1830,82],[-1723,82],[-1720,55],[-1696,56],[-1694,83],[-1526,82],[-1522,66],[-1480,66],[-1478,83],[-1420,82],[-1419,64],[-1386,64],[-1384,82],[-1227,82],[-1226,124]], 18, "concrete", part, interior);
        cut_ring([], 400) poly_trusses([[-1220,125],[-1226,126],[-1226,169],[-1233,170],[-1769,165],[-1831,162],[-1830,82],[-1723,82],[-1720,55],[-1696,56],[-1694,83],[-1526,82],[-1522,66],[-1480,66],[-1478,83],[-1420,82],[-1419,64],[-1386,64],[-1384,82],[-1227,82],[-1226,124]], 18, 20, part, interior);
        if (interior) cd09_rev10(part, era);   // rev 10 contents (detail_lib props)
    }
}


// ---- rev 10 (15 Dec 2026): contents by building name and use - best guess, low polygon ----

module cd09_rev10(part, era) {
    belt = era < 1940 ? 14 : 0;
    for (i = [0:9]) {
        x = -1790 + i*55;
        machine_tool(i % 3 == 2 ? "big_lathe" : "wheel_lathe", x, 152, 0, part, belt);       // wheel and axle lathes
    }
    if (belt > 0) line_shaft(-1810, -1250, 157, belt, part, 18);
    if (dshow(part, "steel")) {
        for (x = [-1765 : 110 : -1260]) {                                                      // wheel presses
            translate([x - 5, 130, 0.5]) cube([10, 5, 3]);
            for (e = [-4, 4]) translate([x + e - 0.6, 131.8, 3.5]) cube([1.2, 1.4, 7]);
            translate([x - 5, 131, 10.5]) cube([10, 3, 1.5]);
        }
        translate([-1300, 135, 0.5]) { cylinder(d=10, h=3, $fn=16); translate([-1, 5, 0]) cube([2, 2, 12]); translate([-1, -5, 10]) cube([2, 12, 2]); }   // boring mill
        for (x = [-1700 : 120 : -1300]) parts_rack(x, 160, 16, 0, part, 4);                   // axle racks
        for (x = [-1600, -1400]) { translate([x - 0.6, 128 - 0.6, 0]) cube([1.2, 1.2, 15]); translate([x, 127.7, 14]) cube([16, 0.6, 1]); }   // jib cranes
        for (x = [-1800 : 40 : -1250]) hanging_lamp(x, 120, 18, 4, part);
    }
    wheel_set_row(-1820, 110, 14, 0, part, 3.6, 3.0);
}

bldg_cd09_wheel_shop_detail(PART, ERA, INTERIOR);
