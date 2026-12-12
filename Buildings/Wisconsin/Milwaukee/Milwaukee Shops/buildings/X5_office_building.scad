// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - Office building (1944 plan; not on the 1975 map)
//  X5_office_building.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Number, year and outline: company plant map 'Milwaukee Shops' E-17822, 9-8-75,
//  fitted to the DNR frame (residuals about 40 ft). Heights: 1910 Sanborn or E.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_x5_office_building() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_x5_office_building(part="all", era=1947, interior=true) {
    if (era >= 1920 && era <= 1974) {
        rect_building(-1370, -14, 206, 57, 24, "flat", "brick", part, interior);
    }
}

bldg_x5_office_building(era=1947);
