// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - SD-43 (1906) - wheel foundry and foundry (1944 plan); 1985: main store house
//  SD43_foundry.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Outline: Wisconsin DNR case 02-41-000228, Sigma site plan (1 in = 200 ft, c.2000).
//  Uses: DNR Table 1; 1910 matches and heights: Sanborn vol. 7 sheet 733.
//  Interior: crane and cupolas (E).
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_sd43_foundry() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_sd43_foundry(part="all", era=1947, interior=true) {
    if (era >= 1906 && era <= 1985) {
        poly_building([[-872,-1159],[-748,-1159],[-748,-1441],[-676,-1441],[-676,-1738],[-697,-1738],[-697,-1888],[-857,-1888],[-857,-1829],[-922,-1829],[-922,-1716],[-862,-1716],[-862,-1515],[-832,-1515],[-832,-1419],[-852,-1419],[-852,-1361],[-832,-1361],[-832,-1251],[-872,-1251]], 30, "monitor", "brick", part, interior, []);
        if (interior) {
            // Foundry (1910 Sanborn: car wheel foundry, steel truss roof). Crane down the long axis,
            // cupolas at the north end - ESTIMATES.
            if (show(part, "steel")) translate([-750, -1880, 0]) rotate([0,0,90]) crane_bay(0, 700, 0, 100, 22, [150, 400]);
            if (show(part, "stacks")) for (cy=[-1180, -1215]) translate([-810, cy, 0]) cylinder(d=9, h=48, $fn=24);
        }
    }
}

bldg_sd43_foundry(era=1947);
