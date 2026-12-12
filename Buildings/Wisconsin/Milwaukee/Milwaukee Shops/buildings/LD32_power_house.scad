// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - LD-32 (1906) - power house (1944, 1985)
//  LD32_power_house.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Outline: Wisconsin DNR case 02-41-000228, Sigma site plan (1 in = 200 ft, c.2000).
//  Uses: DNR Table 1; 1910 matches and heights: Sanborn vol. 7 sheet 733.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_ld32_power_house() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_ld32_power_house(part="all", era=1947, interior=true) {
    if (era >= 1906 && era <= 1985) {
        poly_building([[-222,-740],[-224,-918],[-121,-920],[-119,-756],[-178,-755],[-181,-741]], 45, "monitor", "brick", part, interior, []);
    }
}

bldg_ld32_power_house(era=1947);
