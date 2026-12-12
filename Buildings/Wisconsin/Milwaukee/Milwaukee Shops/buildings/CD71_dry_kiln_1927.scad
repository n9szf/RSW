// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-71 (1927) - lumber storage and dry kiln (1944 plan)
//  CD71_dry_kiln_1927.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Outline: Wisconsin DNR case 02-41-000228, Sigma site plan (1 in = 200 ft, c.2000).
//  Uses: DNR Table 1; 1910 matches and heights: Sanborn vol. 7 sheet 733.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_cd71_dry_kiln_1927() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_cd71_dry_kiln_1927(part="all", era=1947, interior=true) {
    if (era >= 1927 && era <= 1985) {
        poly_building([[-1232,-1163],[-1160,-1163],[-1160,-1238],[-1147,-1238],[-1147,-1288],[-1160,-1288],[-1160,-1355],[-1196,-1355],[-1196,-1305],[-1232,-1305]], 20, "flat", "brick", part, interior, []);
    }
}

bldg_cd71_dry_kiln_1927(era=1947);
