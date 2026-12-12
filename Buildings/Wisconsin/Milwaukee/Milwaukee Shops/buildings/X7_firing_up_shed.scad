// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - Firing-up shed (1944 plan)
//  X7_firing_up_shed.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Number, year and outline: company plant map 'Milwaukee Shops' E-17822, 9-8-75,
//  fitted to the DNR frame (residuals about 40 ft). Heights: 1910 Sanborn or E.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_x7_firing_up_shed() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_x7_firing_up_shed(part="all", era=1947, interior=true) {
    if (era >= 1930 && era <= 1965) {
        rect_building(-1050, -1248, 64, 170, 24, "gable", "steel", part, interior);
    }
}

bldg_x7_firing_up_shed(era=1947);
