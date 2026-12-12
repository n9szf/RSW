// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-74 (1931) - oxygen-acetylene building (1985 key)
//  CD74_oxygen_acetylene_1931.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Number, year and outline: company plant map 'Milwaukee Shops' E-17822, 9-8-75,
//  fitted to the DNR frame (residuals about 40 ft). Heights: 1910 Sanborn or E.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_cd74_oxygen_acetylene_1931() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_cd74_oxygen_acetylene_1931(part="all", era=1947, interior=true) {
    if (era >= 1931 && era <= 1985) {
        rect_building(-1865, -171, 28, 24, 14, "flat", "brick", part, interior);
    }
}

bldg_cd74_oxygen_acetylene_1931(era=1947);
