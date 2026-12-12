// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-59 (1903) - dispensary (1985)
//  CD59_dispensary.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Outline: Wisconsin DNR case 02-41-000228, Sigma site plan (1 in = 200 ft, c.2000).
//  Uses: DNR Table 1; 1910 matches and heights: Sanborn vol. 7 sheet 733.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_cd59_dispensary() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_cd59_dispensary(part="all", era=1947, interior=true) {
    if (era >= 1903 && era <= 1985) {
        poly_building([[-1118,-487],[-1094,-487],[-1094,-539],[-1118,-539]], 14, "flat", "brick", part, interior, []);
    }
}

bldg_cd59_dispensary(era=1947);
