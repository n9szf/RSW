// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-84 - Davies repair yard
//  CD84_davies.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Number, year and outline: company plant map 'Milwaukee Shops' E-17822, 9-8-75,
//  fitted to the DNR frame (residuals about 40 ft). Heights: 1910 Sanborn or E.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_cd84_davies() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_cd84_davies(part="all", era=1947, interior=true) {
    if (era >= 1920 && era <= 1985) {
        rect_building(440, -825, 46, 70, 16, "gable", "brick", part, interior);
    }
}

bldg_cd84_davies(era=1947);
