// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - Locker room on the east side of CD-50 (1944 plan)
//  X4_locker_room_CD50.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Number, year and outline: company plant map 'Milwaukee Shops' E-17822, 9-8-75,
//  fitted to the DNR frame (residuals about 40 ft). Heights: 1910 Sanborn or E.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_x4_locker_room_cd50() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_x4_locker_room_cd50(part="all", era=1947, interior=true) {
    if (era >= 1930 && era <= 1985) {
        rect_building(-2083, -572, 45, 233, 16, "flat", "brick", part, interior);
    }
}

bldg_x4_locker_room_cd50(era=1947);
