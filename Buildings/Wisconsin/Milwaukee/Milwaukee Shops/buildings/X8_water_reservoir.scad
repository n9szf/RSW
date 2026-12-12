// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - Water reservoir (1944 plan)
//  X8_water_reservoir.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Number, year and outline: company plant map 'Milwaukee Shops' E-17822, 9-8-75,
//  fitted to the DNR frame (residuals about 40 ft). Heights: 1910 Sanborn or E.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_x8_water_reservoir() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_x8_water_reservoir(part="all", era=1947, interior=true) {
    if (era >= 1900 && era <= 1985) {
        rect_building(-227, -490, 77, 67, 14, "flat", "concrete", part, interior);
    }
}

bldg_x8_water_reservoir(era=1947);
