// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-73 (1935) - sand blast building (1944 plan, 1985)
//  CD73_1935.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Outline: Wisconsin DNR case 02-41-000228, Sigma site plan (1 in = 200 ft, c.2000).
//  Uses: DNR Table 1; 1910 matches and heights: Sanborn vol. 7 sheet 733.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_cd73_1935() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_cd73_1935(part="all", era=1947, interior=true) {
    if (era >= 1935 && era <= 1985) {
        poly_building([[-1064,-1300],[-1073,-1310],[-1073,-1334],[-1067,-1336],[-1068,-1372],[-1078,-1376],[-1079,-1405],[-1034,-1407],[-1028,-1302]], 18, "flat", "brick", part, interior, []);
    }
}

bldg_cd73_1935(era=1947);
