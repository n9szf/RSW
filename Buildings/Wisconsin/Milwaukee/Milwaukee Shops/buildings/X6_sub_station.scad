// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - Sub station (1944 plan)
//  X6_sub_station.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Number, year and outline: company plant map 'Milwaukee Shops' E-17822, 9-8-75,
//  fitted to the DNR frame (residuals about 40 ft). Heights: 1910 Sanborn or E.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_x6_sub_station() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_x6_sub_station(part="all", era=1947, interior=true) {
    if (era >= 1925 && era <= 1985) {
        rect_building(-1278, -1052, 40, 42, 16, "flat", "brick", part, interior);
    }
}

bldg_x6_sub_station(era=1947);
