// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - LD-42 (1906) - pattern storage (1944; 1910 Sanborn 62, reinforced concrete); 1985: general office
//  LD42_pattern_storage.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Outline: Wisconsin DNR case 02-41-000228, Sigma site plan (1 in = 200 ft, c.2000).
//  Uses: DNR Table 1; 1910 matches and heights: Sanborn vol. 7 sheet 733.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_ld42_pattern_storage() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_ld42_pattern_storage(part="all", era=1947, interior=true) {
    if (era >= 1906 && era <= 1985) {
        poly_building([[-678,-1205],[-594,-1205],[-594,-1329],[-678,-1329]], 30, "flat", "concrete", part, interior, []);
    }
}

bldg_ld42_pattern_storage(era=1947);
