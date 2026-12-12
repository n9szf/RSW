// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-94 - Davies repair yard
//  CD94_davies.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Outline: Wisconsin DNR case 02-41-000228, Sigma site plan (1 in = 200 ft, c.2000).
//  Uses: DNR Table 1; 1910 matches and heights: Sanborn vol. 7 sheet 733.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_cd94_davies() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_cd94_davies(part="all", era=1947, interior=true) {
    if (era >= 1920 && era <= 1985) {
        poly_building([[508,-1211],[500,-1227],[500,-1272],[519,-1275],[522,-1268],[546,-1269],[554,-1216]], 14, "flat", "brick", part, interior, []);
    }
}

bldg_cd94_davies(era=1947);
