// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-77 (1946) - passenger car battery shop + truck shop, 15 ton crane (1944 plan 'new'); 1985 material division storage
//  CD77_battery_truck_shop_1946.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Number, year and outline: company plant map 'Milwaukee Shops' E-17822, 9-8-75,
//  fitted to the DNR frame (residuals about 40 ft). Heights: 1910 Sanborn or E.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_cd77_battery_truck_shop_1946() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_cd77_battery_truck_shop_1946(part="all", era=1947, interior=true) {
    if (era >= 1946 && era <= 1985) {
        rect_building(-1925, -952, 591, 60, 30, "gable", "steel", part, interior);
    }
}

bldg_cd77_battery_truck_shop_1946(era=1947);
