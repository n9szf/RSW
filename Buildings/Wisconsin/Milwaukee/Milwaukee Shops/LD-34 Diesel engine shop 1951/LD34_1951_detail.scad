// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - LD-34 Diesel engine shop (1951) (detailed)
//  LD34_1951_detail.scad  (site/DNR frame, feet; x = 0 at the 35th St viaduct)
//  SOURCES (private reference, Research Library\RSW\Milwaukee Shops):
//   - Wisconsin DNR site plan c.2000 (outline), 1975 plant map E-17822 (number, year),
//     1944 Battey & Childs plot plan, Exhibit MOE-3 c.1985 (use), 1910 Sanborn sheet 733.
//   - Karske photos 'diesel repair shop' 1-3: two-storey light-coloured walls with long
//     continuous steel-sash window bands, flat roof with ventilators.
//  Site-model notes carried over:
//  Outline: Wisconsin DNR case 02-41-000228, Sigma site plan (1 in = 200 ft, c.2000).
//  Uses: DNR Table 1; 1910 matches and heights: Sanborn vol. 7 sheet 733.
//  ESTIMATES (E): height 30 ft, band heights, interior layout.
//  PART: all | brick | cream | steel | concrete | roof | glass | track | stacks | cars
// =====================================================================
include <../buildings/shops_lib.scad>
include <../detail_lib.scad>

PART = "all"; ERA = 1951; INTERIOR = true;

module bldg_ld34_1951_detail(part="all", era=1947, interior=true) {
    if (era >= 1951 && era <= 1985) {
        poly_building([[-1012,-787],[-910,-786],[-910,-991],[-1010,-991]], 30, "flat", "concrete", part, interior, []);
        // ---- detail (detail_lib.scad) ----
        cut_ring([], 400) poly_trusses([[-1012,-787],[-910,-786],[-910,-991],[-1010,-991]], 30, 20, part, interior);
        band_windows([[-1012,-787],[-910,-786],[-910,-991],[-1010,-991]], [[4, 12], [17, 25]], part);
        if (interior && dshow(part, "steel")) for (ex = [-995 : 22 : -930]) for (ey = [-960 : 40 : -820]) machine(ex, ey, 20, 6, 8);   // prime movers on stands (E)
        if (interior) ld34_rev10(part, era);   // rev 10 contents (detail_lib props)
    }
}


// ---- rev 10 (15 Dec 2026): contents by building name and use - best guess, low polygon ----

module ld34_rev10(part, era) {
    if (dshow(part, "concrete")) difference() { translate([-1008, -988, 0]) cube([34, 30, 14]); translate([-1007, -987, 0.5]) cube([32, 28, 15]); translate([-992, -959, 0.5]) cube([6, 3, 8]); }   // engine test cell
    if (dshow(part, "glass")) translate([-1000, -958.3, 6]) cube([5, 0.3, 3]);
    if (dshow(part, "steel")) {
        translate([-1004, -982, 0.5]) cube([18, 6, 7]);                                   // engine on the test stand
        crane_bay(-1008, -914, -975, 170, 24, [-960]);
        for (y = [-950 : 40 : -830]) parts_rack(-922, y, 12, 90, part, 7);                   // cylinder heads and power assemblies
        translate([-940, -800, 0.5]) cube([8, 5, 4]);                                      // parts washer tank
        for (i = [0:3]) workbench(-1004 + i*24, -792, 12, 0, part);
        for (x = [-990 : 30 : -925]) for (y = [-940, -860]) hanging_lamp(x, y, 30, 8, part);
    }
    barrel_group(-1004, -812, 6, part);
}

bldg_ld34_1951_detail(PART, ERA, INTERIOR);
