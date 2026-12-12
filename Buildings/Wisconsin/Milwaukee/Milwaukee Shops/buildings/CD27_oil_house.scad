// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-27 - oil house (1944); 1985: paint storage
//  CD27_oil_house.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Outline: Wisconsin DNR case 02-41-000228, Sigma site plan (1 in = 200 ft, c.2000).
//  Uses: DNR Table 1; 1910 matches and heights: Sanborn vol. 7 sheet 733.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_cd27_oil_house() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_cd27_oil_house(part="all", era=1947, interior=true) {
    if (era >= 1920 && era <= 1985) {
        poly_building([[-197,-1104],[-143,-1104],[-143,-1210],[-197,-1210]], 18, "flat", "brick", part, interior, []);
    }
}

bldg_cd27_oil_house(era=1947);
