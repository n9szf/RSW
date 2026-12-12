// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - LD-34 Diesel engine shop (1951)
//  LD34_1951.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  This site file draws the DETAILED model in ../LD-34 Diesel engine shop 1951/LD34_1951_detail.scad
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_ld34_1951() for the whole site.
// =====================================================================
include <shops_lib.scad>
use <../LD-34 Diesel engine shop 1951/LD34_1951_detail.scad>

module bldg_ld34_1951(part="all", era=1947, interior=true) { bldg_ld34_1951_detail(part, era, interior); }

bldg_ld34_1951(era=1951);
