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
        if (interior && era >= 1950) {
            // Wheel shop (DNR: car erecting and repair shop, wheel shop). Magazine Jul-Aug 1963:
            // 36,000 wheels a year, almost all by automation (from 1962); wheel press, axle boring,
            // wheel truing machines. Machine row and storage layout are ESTIMATES.
            if (show(part, "track")) floor_track([-1835, 120], [-1222, 120]);
            if (show(part, "steel")) {
                column_rows(-1820, -1235, [100, 140], 30, 16);
                for (mx=[-1790 : 55 : -1260]) { machine(mx, 150, 16, 10, 9); machine(mx+25, 150, 10, 8, 7); }
                for (rx=[-1800 : 12 : -1250]) translate([rx, 88, 0]) cube([1, 1, 3]);           // wheel rails
            }
            if (show(part, "cars")) for (wx=[-1795 : 8 : -1260]) { wheelset(wx, 92); wheelset(wx, 102); }
        }
        // ---- detail (detail_lib.scad) ----
        cut_ring([], 400) dress_poly([[-1220,125],[-1226,126],[-1226,169],[-1233,170],[-1769,165],[-1831,162],[-1830,82],[-1723,82],[-1720,55],[-1696,56],[-1694,83],[-1526,82],[-1522,66],[-1480,66],[-1478,83],[-1420,82],[-1419,64],[-1386,64],[-1384,82],[-1227,82],[-1226,124]], 18, "concrete", part, interior);
        cut_ring([], 400) poly_trusses([[-1220,125],[-1226,126],[-1226,169],[-1233,170],[-1769,165],[-1831,162],[-1830,82],[-1723,82],[-1720,55],[-1696,56],[-1694,83],[-1526,82],[-1522,66],[-1480,66],[-1478,83],[-1420,82],[-1419,64],[-1386,64],[-1384,82],[-1227,82],[-1226,124]], 18, 20, part, interior);
    }
}

bldg_cd09_wheel_shop_detail(PART, ERA, INTERIOR);
