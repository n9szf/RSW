// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - Unnumbered shed between CD-24 and CD-41 (1975 map only)
//  X2_shed_between_CD24_CD41.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Number, year and outline: company plant map 'Milwaukee Shops' E-17822, 9-8-75,
//  fitted to the DNR frame (residuals about 40 ft). Heights: 1910 Sanborn or E.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_x2_shed_between_cd24_cd41() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_x2_shed_between_cd24_cd41(part="all", era=1947, interior=true) {
    if (era >= 1950 && era <= 1985) {
        rect_building(-1659, -805, 372, 34, 16, "gable", "brick", part, interior);
    }
}

bldg_x2_shed_between_cd24_cd41(era=1950);
