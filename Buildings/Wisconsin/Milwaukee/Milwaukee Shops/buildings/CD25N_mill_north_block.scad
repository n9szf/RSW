// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-25 north block - mill boiler room / dust tower side (E)
//  CD25N_mill_north_block.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Outline: Wisconsin DNR case 02-41-000228, Sigma site plan (1 in = 200 ft, c.2000).
//  Uses: DNR Table 1; 1910 matches and heights: Sanborn vol. 7 sheet 733.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_cd25n_mill_north_block() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_cd25n_mill_north_block(part="all", era=1947, interior=true) {
    if (era >= 1882 && era <= 1985) {
        poly_building([[-1245,-556],[-1107,-556],[-1107,-652],[-1245,-652]], 30, "flat", "brick", part, interior, []);
    }
}

bldg_cd25n_mill_north_block(era=1947);
