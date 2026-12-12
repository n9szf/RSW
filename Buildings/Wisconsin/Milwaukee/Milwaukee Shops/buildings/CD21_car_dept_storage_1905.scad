// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-21 (1905) - 1944 'present building'; 1910 Sanborn passenger car repair shop; 1985 car department storage
//  CD21_car_dept_storage_1905.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Number, year and outline: company plant map 'Milwaukee Shops' E-17822, 9-8-75,
//  fitted to the DNR frame (residuals about 40 ft). Heights: 1910 Sanborn or E.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_cd21_car_dept_storage_1905() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_cd21_car_dept_storage_1905(part="all", era=1947, interior=true) {
    if (era >= 1905 && era <= 1985) {
        rect_building(-1932, -501, 607, 116, 18, "gable", "brick", part, interior);
    }
}

bldg_cd21_car_dept_storage_1905(era=1947);
