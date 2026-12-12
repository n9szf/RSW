// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-88 - Davies repair yard
//  CD88_davies.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Number, year and outline: company plant map 'Milwaukee Shops' E-17822, 9-8-75,
//  fitted to the DNR frame (residuals about 40 ft). Heights: 1910 Sanborn or E.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_cd88_davies() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_cd88_davies(part="all", era=1947, interior=true) {
    if (era >= 1920 && era <= 1985) {
        rect_building(448, -945, 18, 20, 12, "flat", "brick", part, interior);
    }
}

bldg_cd88_davies(era=1947);
