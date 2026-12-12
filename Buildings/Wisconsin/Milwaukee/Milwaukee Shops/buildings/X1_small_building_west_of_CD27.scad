// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - Small building west of CD-27
//  X1_small_building_west_of_CD27.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Outline: Wisconsin DNR case 02-41-000228, Sigma site plan (1 in = 200 ft, c.2000).
//  Uses: DNR Table 1; 1910 matches and heights: Sanborn vol. 7 sheet 733.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_x1_small_building_west_of_cd27() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_x1_small_building_west_of_cd27(part="all", era=1947, interior=true) {
    if (era >= 1920 && era <= 1985) {
        poly_building([[-378,-1026],[-354,-1026],[-354,-1068],[-378,-1068]], 12, "flat", "brick", part, interior, []);
    }
}

bldg_x1_small_building_west_of_cd27(era=1947);
