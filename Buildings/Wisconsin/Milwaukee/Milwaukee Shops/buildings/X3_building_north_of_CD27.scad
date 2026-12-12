// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - Building north of CD-27 (DNR B-E8)
//  X3_building_north_of_CD27.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Outline: Wisconsin DNR case 02-41-000228, Sigma site plan (1 in = 200 ft, c.2000).
//  Uses: DNR Table 1; 1910 matches and heights: Sanborn vol. 7 sheet 733.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_x3_building_north_of_cd27() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_x3_building_north_of_cd27(part="all", era=1947, interior=true) {
    if (era >= 1920 && era <= 1985) {
        poly_building([[-249,-1024],[-143,-1024],[-143,-1104],[-249,-1104]], 20, "flat", "brick", part, interior, []);
    }
}

bldg_x3_building_north_of_cd27(era=1947);
