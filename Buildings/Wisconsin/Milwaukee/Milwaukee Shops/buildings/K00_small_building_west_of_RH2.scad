// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - Small building west of roundhouse 2 (1932 map; not on the 1944 plan)
//  K00_small_building_west_of_RH2.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Outline: 1932 company map (UWM agdm 13970), moved into the DNR frame by
//  the fit x' = 1.025x + 238.5, y' = 1.019y - 732.8. Heights: 1910 Sanborn or E.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_k00_small_building_west_of_rh2() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_k00_small_building_west_of_rh2(part="all", era=1947, interior=true) {
    if (era >= 1900 && era <= 1943) {
        rect_building(-233, -607, 67, 73, 20, "gable", "brick", part, interior);
    }
}

bldg_k00_small_building_west_of_rh2(era=1900);
