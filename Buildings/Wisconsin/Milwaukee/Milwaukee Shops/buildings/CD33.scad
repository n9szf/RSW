// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-33 (DNR)
//  CD33.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Outline: Wisconsin DNR case 02-41-000228, Sigma site plan (1 in = 200 ft, c.2000).
//  Uses: DNR Table 1; 1910 matches and heights: Sanborn vol. 7 sheet 733.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_cd33() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_cd33(part="all", era=1947, interior=true) {
    if (era >= 1920 && era <= 1985) {
        poly_building([[-1130,-1395],[-1098,-1395],[-1098,-1447],[-1130,-1447]], 14, "flat", "brick", part, interior, []);
    }
}

bldg_cd33(era=1947);
