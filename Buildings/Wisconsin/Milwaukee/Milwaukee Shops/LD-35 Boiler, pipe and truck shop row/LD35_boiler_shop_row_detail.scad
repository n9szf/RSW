// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - LD-35 Boiler and tank, pipe, brake and truck shop row (1882) (detailed)
//  LD35_boiler_shop_row_detail.scad  (site/DNR frame, feet; x = 0 at the 35th St viaduct)
//  SOURCES (private reference, Research Library\RSW\Milwaukee Shops):
//   - Wisconsin DNR site plan c.2000 (outline), 1975 plant map E-17822 (number, year),
//     1944 Battey & Childs plot plan, Exhibit MOE-3 c.1985 (use), 1910 Sanborn sheet 733.
//   - Company plan 'LD1 - LD35 - LD36': locomotive paint shop, locomotive truck pipe and brake shop,
//     drop table room, wheel turning area, locker room, boiler erecting tower.
//   - Karske photos 'pipe brake and truck shop' 1-16 and 'drop table shop' 1-3: Cream City brick,
//     gabled bays; the boiler erecting tower is a 5-storey brick tower with a hip roof.
//  Site-model notes carried over:
//  Outline: Wisconsin DNR case 02-41-000228, Sigma site plan (1 in = 200 ft, c.2000).
//  Uses: DNR Table 1; 1910 matches and heights: Sanborn vol. 7 sheet 733.
//  Tank, pipe and boiler shop row; boilers on stands inside (E).
//  ESTIMATES (E): tower height 60 ft and its windows, pilaster rhythm, truss depth; gables about 70 ft wide.
//  PART: all | brick | cream | steel | concrete | roof | glass | track | stacks | cars
// =====================================================================
include <../buildings/shops_lib.scad>
include <../detail_lib.scad>

PART = "all"; ERA = 1947; INTERIOR = true;

module bldg_ld35_boiler_shop_row_detail(part="all", era=1947, interior=true) {
    if (era >= 1882 && era <= 1985) {
        poly_building([[-375,-251],[-409,-248],[-410,-212],[-490,-212],[-492,-248],[-514,-248],[-514,-280],[-493,-282],[-492,-364],[-538,-366],[-539,-358],[-512,-332],[-619,-248],[-623,-247],[-634,-260],[-638,-260],[-642,-268],[-656,-276],[-684,-282],[-701,-282],[-724,-276],[-746,-264],[-764,-246],[-777,-218],[-794,-222],[-802,-220],[-804,-225],[-868,-242],[-876,-242],[-878,-246],[-874,-246],[-863,-261],[-854,-267],[-831,-310],[-792,-343],[-780,-350],[-780,-388],[-1021,-392],[-1022,-481],[-390,-477],[-390,-416],[-408,-414],[-410,-410],[-409,-281],[-376,-281],[-373,-267]], 18, "none", "cream", part, interior, [-693, -197, 193]);
        // riveting tower at the east end of the boiler row (1910 Sanborn: 50 ft)
        hip_tower(-410, -450, 30, 40, 60, "cream", part, 5);   // boiler erecting tower (photos; 60 ft E)
        if (interior) {
            if (show(part, "steel")) { column_rows(-1010, -400, [-435], 30, 16); crane_bay(-1010, -400, -470, 70, 14, [-900, -600]); }
            if (show(part, "cars")) for (bx=[-950, -830, -710]) translate([bx, -440, 5]) rotate([0,90,0]) cylinder(d=7, h=40, $fn=24);   // boilers on stands
        }
        // ---- detail (detail_lib.scad) ----
        cut_ring([-693, -197, 193], 400) dress_poly([[-375,-251],[-409,-248],[-410,-212],[-490,-212],[-492,-248],[-514,-248],[-514,-280],[-493,-282],[-492,-364],[-538,-366],[-539,-358],[-512,-332],[-619,-248],[-623,-247],[-634,-260],[-638,-260],[-642,-268],[-656,-276],[-684,-282],[-701,-282],[-724,-276],[-746,-264],[-764,-246],[-777,-218],[-794,-222],[-802,-220],[-804,-225],[-868,-242],[-876,-242],[-878,-246],[-874,-246],[-863,-261],[-854,-267],[-831,-310],[-792,-343],[-780,-350],[-780,-388],[-1021,-392],[-1022,-481],[-390,-477],[-390,-416],[-408,-414],[-410,-410],[-409,-281],[-376,-281],[-373,-267]], 18, "cream", part, interior);
        cut_ring([-693, -197, 193], 400) poly_trusses([[-375,-251],[-409,-248],[-410,-212],[-490,-212],[-492,-248],[-514,-248],[-514,-280],[-493,-282],[-492,-364],[-538,-366],[-539,-358],[-512,-332],[-619,-248],[-623,-247],[-634,-260],[-638,-260],[-642,-268],[-656,-276],[-684,-282],[-701,-282],[-724,-276],[-746,-264],[-764,-246],[-777,-218],[-794,-222],[-802,-220],[-804,-225],[-868,-242],[-876,-242],[-878,-246],[-874,-246],[-863,-261],[-854,-267],[-831,-310],[-792,-343],[-780,-350],[-780,-388],[-1021,-392],[-1022,-481],[-390,-477],[-390,-416],[-408,-414],[-410,-410],[-409,-281],[-376,-281],[-373,-267]], 18, 20, part, interior);
        poly_roof([[-375,-251],[-409,-248],[-410,-212],[-490,-212],[-492,-248],[-514,-248],[-514,-280],[-493,-282],[-492,-364],[-538,-366],[-539,-358],[-512,-332],[-619,-248],[-623,-247],[-634,-260],[-638,-260],[-642,-268],[-656,-276],[-684,-282],[-701,-282],[-724,-276],[-746,-264],[-764,-246],[-777,-218],[-794,-222],[-802,-220],[-804,-225],[-868,-242],[-876,-242],[-878,-246],[-874,-246],[-863,-261],[-854,-267],[-831,-310],[-792,-343],[-780,-350],[-780,-388],[-1021,-392],[-1022,-481],[-390,-477],[-390,-416],[-408,-414],[-410,-410],[-409,-281],[-376,-281],[-373,-267]], 18, 9, "y", "cream", part, 0.45, [-693, -197, 193]);
        if (interior) ld35_rev10(part, era);   // rev 10 contents (detail_lib props)
    }
}


// ---- rev 10 (15 Dec 2026): contents by building name and use - best guess, low polygon ----

module ld35_rev10(part, era) {
    if (dshow(part, "steel")) {
        for (x = [-1010 : 55 : -790]) parts_rack(x, -470, 22, 0, part, 6);                  // boiler flue racks
        for (x = [-1010 : 55 : -790]) for (k = [0:3]) translate([x, -470 - 1 + k*0.6, 1.5 + k*2.3]) rotate([0, 90, 0]) cylinder(d=0.5, h=22, $fn=6);
        translate([-660, -412, 4]) rotate([0, 90, 0]) cylinder(d=6, h=14, $fn=12);          // flue rattler drum
        translate([-662, -416, 0.5]) cube([18, 8, 1.5]);
        for (i = [0:3]) workbench(-740 + i*16, -398, 14, 0, part);                          // pipe benches
        for (x = [-520 : 24 : -430]) {                                                       // locomotive trucks on stands
            translate([x - 4, -452, 0.5]) cube([8, 9, 2.5]);
            for (s = [-1, 1]) translate([x + s*2.5, -447.5, 4.6]) rotate([90, 0, 0]) cylinder(d=3, h=9, center=true, $fn=12);
        }
        for (x = [-1000 : 12 : -700]) hanging_lamp(x + 6, -430, 18, 4, part);
    }
    if (dshow(part, "track")) translate([-575, -470, 0.52]) cube([30, 40, 0.06]);              // drop table pit
    if (dshow(part, "steel")) translate([-572, -452, 0.5]) cube([24, 4, 1.2]);                // drop table
    wheel_set_row(-640, -470, 10, 0, part, 3.6, 3.0);                                          // stacked wheel sets
    wheel_set_row(-640, -462, 10, 0, part, 3.6, 3.0);
    barrel_group(-780, -400, 5, part);
}

bldg_ld35_boiler_shop_row_detail(PART, ERA, INTERIOR);
