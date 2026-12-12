// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - SD-50 (1892) - 1944 'present store house' + store dept garage; 1910 Sanborn car blacksmith + machine shop; 1985 material division storage
//  SD50_store_house_1892.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Number, year and outline: company plant map 'Milwaukee Shops' E-17822, 9-8-75,
//  fitted to the DNR frame (residuals about 40 ft). Heights: 1910 Sanborn or E.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_sd50_store_house_1892() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_sd50_store_house_1892(part="all", era=1947, interior=true) {
    if (era >= 1892 && era <= 1985) {
        rect_building(-1930, -314, 607, 91, 18, "monitor", "brick", part, interior);
    }
}

bldg_sd50_store_house_1892(era=1947);
