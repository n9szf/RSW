// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - Building on the 1932 map west of the forge (not on the 1944 plan)
//  K14_building_west_of_forge.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  Outline: 1932 company map (UWM agdm 13970), moved into the DNR frame by
//  the fit x' = 1.025x + 238.5, y' = 1.019y - 732.8. Heights: 1910 Sanborn or E.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_k14_building_west_of_forge() for the whole site.
// =====================================================================
include <shops_lib.scad>

module bldg_k14_building_west_of_forge(part="all", era=1947, interior=true) {
    if (era >= 1900 && era <= 1943) {
        rect_building(-1884, -1617, 64, 212, 20, "flat", "brick", part, interior);
    }
}

bldg_k14_building_west_of_forge(era=1900);
