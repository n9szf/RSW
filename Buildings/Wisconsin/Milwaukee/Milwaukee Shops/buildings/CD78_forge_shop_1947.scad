// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-78 (1947) - forge and steel fabricating shop (1944 plan 'new building'; 1985 forge shop)
//  CD78_forge_shop_1947.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Number, year and outline: company plant map 'Milwaukee Shops' E-17822, 9-8-75,
//  fitted to the DNR frame (residuals about 40 ft). Heights: 1910 Sanborn or E.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_cd78_forge_shop_1947() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_cd78_forge_shop_1947(part="all", era=1947, interior=true) {
    if (era >= 1947 && era <= 1985) {
        rect_building(-1931, -610, 607, 114, 40, "monitor", "steel", part, interior);
    }
}

bldg_cd78_forge_shop_1947(era=1947);
