// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - SD-11 - store house (1910 Sanborn 11; 1944: converted into system records storage)
//  SD11_store_house.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Outline: Wisconsin DNR case 02-41-000228, Sigma site plan (1 in = 200 ft, c.2000).
//  Uses: DNR Table 1; 1910 matches and heights: Sanborn vol. 7 sheet 733.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_sd11_store_house() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_sd11_store_house(part="all", era=1947, interior=true) {
    if (era >= 1880 && era <= 1985) {
        poly_building([[-330,-366],[-334,-653],[-249,-654],[-248,-367]], 32, "flat", "brick", part, interior, []);
    }
}

bldg_sd11_store_house(era=1947);
