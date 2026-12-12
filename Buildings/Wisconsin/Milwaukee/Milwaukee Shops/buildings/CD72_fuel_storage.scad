// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-72 (1931) - oil storage (1944); 1985: oil house
//  CD72_fuel_storage.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Outline: Wisconsin DNR case 02-41-000228, Sigma site plan (1 in = 200 ft, c.2000).
//  Uses: DNR Table 1; 1910 matches and heights: Sanborn vol. 7 sheet 733.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_cd72_fuel_storage() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_cd72_fuel_storage(part="all", era=1947, interior=true) {
    if (era >= 1931 && era <= 1985) {
        poly_building([[-196,-1260],[-142,-1260],[-142,-1330],[-196,-1330]], 16, "flat", "brick", part, interior, []);
    }
}

bldg_cd72_fuel_storage(era=1947);
