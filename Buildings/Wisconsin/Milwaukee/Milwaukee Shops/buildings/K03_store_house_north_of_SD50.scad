// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - Store house north of SD-50 (1932 map; 1944 plan 'new store house'; gone by 1975)
//  K03_store_house_north_of_SD50.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Outline: 1932 company map (UWM agdm 13970), moved into the DNR frame by
//  the fit x' = 1.025x + 238.5, y' = 1.019y - 732.8. Heights: 1910 Sanborn or E.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_k03_store_house_north_of_sd50() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_k03_store_house_north_of_sd50(part="all", era=1947, interior=true) {
    if (era >= 1900 && era <= 1974) {
        rect_building(-1931, -172, 607, 84, 20, "gable", "brick", part, interior);
    }
}

bldg_k03_store_house_north_of_sd50(era=1947);
