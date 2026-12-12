// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-24 (1882) - 1944 'present building'; 1910 Sanborn car paint shop; 1985 sheet metal shop
//  CD24_sheet_metal_shop_1882.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Number, year and outline: company plant map 'Milwaukee Shops' E-17822, 9-8-75,
//  fitted to the DNR frame (residuals about 40 ft). Heights: 1910 Sanborn or E.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_cd24_sheet_metal_shop_1882() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_cd24_sheet_metal_shop_1882(part="all", era=1947, interior=true) {
    if (era >= 1882 && era <= 1985) {
        rect_building(-1937, -720, 612, 71, 18, "gable", "brick", part, interior);
    }
}

bldg_cd24_sheet_metal_shop_1882(era=1947);
