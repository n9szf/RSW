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
    }
}

bldg_ld34_1951_detail(PART, ERA, INTERIOR);
