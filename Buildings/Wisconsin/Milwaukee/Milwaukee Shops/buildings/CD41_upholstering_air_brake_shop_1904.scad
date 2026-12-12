// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-41 (1904) - 1944 'present upholstering shop'; 1910 Sanborn paint, varnish, upholstering + tin row; 1985 air brake shop
//  CD41_upholstering_air_brake_shop_1904.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Number, year and outline: company plant map 'Milwaukee Shops' E-17822, 9-8-75,
//  fitted to the DNR frame (residuals about 40 ft). Heights: 1910 Sanborn or E.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_cd41_upholstering_air_brake_shop_1904() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_cd41_upholstering_air_brake_shop_1904(part="all", era=1947, interior=true) {
    if (era >= 1904 && era <= 1985) {
        rect_building(-1925, -875, 591, 94, 18, "monitor", "brick", part, interior);
    }
}

bldg_cd41_upholstering_air_brake_shop_1904(era=1947);
