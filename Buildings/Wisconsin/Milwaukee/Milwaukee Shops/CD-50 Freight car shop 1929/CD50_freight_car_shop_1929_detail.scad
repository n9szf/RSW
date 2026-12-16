// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-50 Freight car shop (1929) (detailed)
//  CD50_freight_car_shop_1929_detail.scad  (site/DNR frame, feet; x = 0 at the 35th St viaduct)
//  SOURCES (private reference, Research Library\RSW\Milwaukee Shops):
//   - Wisconsin DNR site plan c.2000 (outline), 1975 plant map E-17822 (number, year),
//     1944 Battey & Childs plot plan, Exhibit MOE-3 c.1985 (use), 1910 Sanborn sheet 733.
//   - 1944 plot plan and Exhibit MOE-3: about 212 x 1,022 ft, seven tracks, locker room east side.
//   - Aerials 'the new car shop' 1-3: rows of cross gables over the bays.
//   - Karske photos 'car shop' 1-4: red-brown brick, track doors in the ends.
//  Site-model notes carried over:
//  Outline: 1932 company map (UWM agdm 13970), moved into the DNR frame by
//  the fit x' = 1.025x + 238.5, y' = 1.019y - 732.8. Heights: 1910 Sanborn or E.
//  Freight car erecting/repair shop, 1,000 x 192 ft (Magazine Mar 1930 p. 8).
//  Interior: Magazine Jul-Aug 1963 pp. 4-6 (seven tracks, overhead cranes).
//  ESTIMATES (E): pilaster rhythm, cornice, truss depth.
//  PART: all | brick | cream | steel | concrete | roof | glass | track | stacks | cars
// =====================================================================
include <../buildings/shops_lib.scad>
include <../detail_lib.scad>

PART = "all"; ERA = 1947; INTERIOR = true;

module bldg_cd50_freight_car_shop_1929_detail(part="all", era=1947, interior=true) {
    if (era >= 1929 && era <= 1985) {
        rect_building(-2287, -709, 212, 1022, 40, "bays", "brick", part, interior, doors=[["N", 7, 16, 20], ["S", 7, 16, 20],["N", 37, 16, 20], ["S", 37, 16, 20],["N", 68, 16, 20], ["S", 68, 16, 20],["N", 98, 16, 20], ["S", 98, 16, 20],["N", 128, 16, 20], ["S", 128, 16, 20],["N", 159, 16, 20], ["S", 159, 16, 20],["N", 189, 16, 20], ["S", 189, 16, 20]], nowin=["N", "S"]);
        if (interior) {
            // 1963 Magazine: "seven-track shop building where overhead cranes lift the bodies";
            // bodies on metal horses while trucks are rebuilt. Track spacing, 3 crane bays
            // (70/57/70 ft), 34 ft column spacing and 30 ft crane rails are ESTIMATES.
            if (show(part, "track")) for (tx=[-2272, -2242, -2211, -2181, -2151, -2120, -2090]) floor_track([tx, -1250], [tx, -168]);
            if (show(part, "steel")) {
                for (cx=[-2217, -2160]) for (cy=[-1203 : 34 : -208]) translate([cx-0.7, cy-0.7, 0]) cube([1.4, 1.4, 38]);
                for (b=[[-2211, 76], [-2151, 59], [-2075, 76]])
                    translate([b[0]-1.5, -1216, 0]) rotate([0,0,90]) crane_bay(0, 1014, 0, b[1]-3, 30, [180, 520, 820]);
            }
            if (show(part, "cars")) {
                boxcar(-2272, -1180, 40, 90, false);
                boxcar(-2272, -1110, 40, 90, false);
                boxcar(-2272, -1015, 50, 90, false);
                boxcar(-2272, -885, 40, 90, false);
                boxcar(-2272, -790, 40, 90, false);
                boxcar(-2272, -720, 50, 90, false);
                boxcar(-2272, -590, 40, 90, false);
                boxcar(-2272, -520, 40, 90, false);
                boxcar(-2272, -390, 40, 90, false);
                boxcar(-2242, -1169, 40, 90, true);
                boxcar(-2242, -1039, 40, 90, true);
                boxcar(-2242, -969, 40, 90, false);
                boxcar(-2242, -839, 40, 90, false);
                boxcar(-2242, -744, 40, 90, false);
                boxcar(-2242, -614, 40, 90, false);
                boxcar(-2242, -544, 40, 90, true);
                boxcar(-2242, -474, 40, 90, true);
                boxcar(-2242, -344, 40, 90, false);
                boxcar(-2211, -1158, 40, 90, false);
                boxcar(-2211, -1063, 50, 90, false);
                boxcar(-2211, -933, 40, 90, false);
                boxcar(-2211, -838, 50, 90, false);
                boxcar(-2211, -768, 40, 90, false);
                boxcar(-2211, -638, 50, 90, true);
                boxcar(-2211, -543, 50, 90, false);
                boxcar(-2211, -413, 40, 90, false);
                boxcar(-2211, -343, 50, 90, false);
                boxcar(-2181, -1147, 40, 90, true);
                boxcar(-2181, -1077, 40, 90, false);
                boxcar(-2181, -982, 40, 90, true);
                boxcar(-2181, -912, 40, 90, false);
                boxcar(-2181, -842, 40, 90, false);
                boxcar(-2181, -747, 40, 90, true);
                boxcar(-2181, -617, 40, 90, false);
                boxcar(-2181, -487, 40, 90, false);
                boxcar(-2181, -392, 50, 90, true);
                boxcar(-2181, -322, 40, 90, true);
                boxcar(-2151, -1136, 50, 90, false);
                boxcar(-2151, -1066, 40, 90, true);
                boxcar(-2151, -971, 40, 90, false);
                boxcar(-2151, -876, 40, 90, false);
                boxcar(-2151, -806, 40, 90, false);
                boxcar(-2151, -676, 40, 90, false);
                boxcar(-2151, -546, 50, 90, false);
                boxcar(-2151, -416, 50, 90, true);
                boxcar(-2120, -1125, 50, 90, false);
                boxcar(-2120, -1030, 40, 90, false);
                boxcar(-2120, -900, 40, 90, false);
                boxcar(-2120, -830, 40, 90, false);
                boxcar(-2120, -735, 40, 90, false);
                boxcar(-2120, -605, 50, 90, true);
                boxcar(-2120, -475, 50, 90, true);
                boxcar(-2120, -380, 50, 90, false);
                boxcar(-2090, -1114, 50, 90, true);
                boxcar(-2090, -1019, 40, 90, false);
                boxcar(-2090, -889, 40, 90, false);
                boxcar(-2090, -794, 50, 90, false);
                boxcar(-2090, -664, 50, 90, true);
                boxcar(-2090, -569, 40, 90, true);
                boxcar(-2090, -474, 50, 90, true);
                boxcar(-2090, -379, 40, 90, false);
                boxcar(-2090, -309, 50, 90, false);
            }
        }
        // ---- detail (detail_lib.scad) ----
        dress_rect(-2287, -709, 212, 1022, 40, "brick", part, ["N", "S"]);
        poly_trusses([[-2287,-1220.0],[-2075.0,-1220.0],[-2075.0,-198.0],[-2287,-198.0]], 40, 20, part, interior);
        if (interior) cd50_rev10(part, era);   // rev 10 contents (detail_lib props)
    }
}


// ---- rev 10 (15 Dec 2026): contents by building name and use - best guess, low polygon ----

CD50_TX = [-2272, -2242, -2211, -2181, -2151, -2120, -2090];
module cd50_rev10(part, era) {
    for (k = [0:5]) {
        mx = (CD50_TX[k] + CD50_TX[k+1]) / 2;
        for (y = [-1180 : 130 : -300]) {
            if (dshow(part, "steel")) {
                for (e = [0, 30]) translate([mx - 3, y + e, 0.5]) cube([0.4, 0.4, 7]);              // scaffold trestles
                translate([mx - 0.25, y + 55, 0.5]) { cylinder(d=2, h=3, $fn=8); translate([0, 0, 3]) cylinder(d1=2.4, d2=0.6, h=2, $fn=8); }   // rivet forge
                translate([mx - 2.5, y + 80, 0.5]) cube([5, 10, 1.6]);                             // steel sheet stack
            }
            if (dshow(part, "wood")) translate([mx - 3.6, y - 1, 7.5]) cube([1.6, 32, 0.3]);        // scaffold plank
        }
    }
    if (dshow(part, "steel")) for (y = [-1180 : 60 : -220]) for (x = [-2257, -2166, -2105]) hanging_lamp(x, y, 40, 10, part);
    for (y = [-1150 : 200 : -350]) barrel_group(-2282, y, 4, part);
}

bldg_cd50_freight_car_shop_1929_detail(PART, ERA, INTERIOR);
