// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - SD-37
//  SD37.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Outline: Wisconsin DNR case 02-41-000228, Sigma site plan (1 in = 200 ft, c.2000).
//  Uses: DNR Table 1; 1910 matches and heights: Sanborn vol. 7 sheet 733.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_sd37() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_sd37(part="all", era=1947, interior=true) {
    if (era >= 1920 && era <= 1985) {
        poly_building([[-1145,-1477],[-1095,-1477],[-1095,-1500],[-1067,-1500],[-1067,-1613],[-1145,-1613]], 18, "flat", "brick", part, interior, []);
    }
}

bldg_sd37(era=1947);
