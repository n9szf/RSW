// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - LD-41 (1906) - 1944 mechanical laboratory; 1985: test department
//  LD41_mech_lab_test_dept.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Outline: Wisconsin DNR case 02-41-000228, Sigma site plan (1 in = 200 ft, c.2000).
//  Uses: DNR Table 1; 1910 matches and heights: Sanborn vol. 7 sheet 733.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_ld41_mech_lab_test_dept() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_ld41_mech_lab_test_dept(part="all", era=1947, interior=true) {
    if (era >= 1906 && era <= 1985) {
        poly_building([[-678,-1077],[-594,-1077],[-594,-1159],[-678,-1159]], 24, "flat", "brick", part, interior, []);
    }
}

bldg_ld41_mech_lab_test_dept(era=1947);
