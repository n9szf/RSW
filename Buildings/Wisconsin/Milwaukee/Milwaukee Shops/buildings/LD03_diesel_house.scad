// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - LD-3 - Diesel House (running maintenance, fuel; in service by 1950)
//  LD03_diesel_house.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  This site file now draws the DETAILED model in ../LD-3 Diesel House/LD03_diesel_house_detail.scad
//  (drawing B-6719 1948, Karske sections, 1968 survey; outline checked against the DNR site plan).
//  1950-1967 as built; 1968 on with the blue south addition. Detail "blue" siding goes with "steel" here.
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_ld03_diesel_house() for the whole site.
// =====================================================================
include <shops_lib.scad>
use <../LD-3 Diesel House/LD03_diesel_house_detail.scad>

module bldg_ld03_diesel_house(part="all", era=1947, interior=true) {
    if (era >= 1950 && era <= 1985) {
        if (part != "ground" && part != "water" && part != "viaduct") ld3_site(part, era, interior);
        if (part == "steel") ld3_site("blue", era, interior);
    }
}

bldg_ld03_diesel_house(era=1975);
