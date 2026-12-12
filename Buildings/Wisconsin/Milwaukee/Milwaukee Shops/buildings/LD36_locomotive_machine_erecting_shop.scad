// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - LD-36 Locomotive machine and erecting shop (1882)
//  LD36_locomotive_machine_erecting_shop.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  This site file draws the DETAILED model in ../LD-36 Locomotive machine and erecting shop/LD36_locomotive_machine_erecting_shop_detail.scad
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_ld36_locomotive_machine_erecting_shop() for the whole site.
// =====================================================================
include <shops_lib.scad>
use <../LD-36 Locomotive machine and erecting shop/LD36_locomotive_machine_erecting_shop_detail.scad>

module bldg_ld36_locomotive_machine_erecting_shop(part="all", era=1947, interior=true) { bldg_ld36_locomotive_machine_erecting_shop_detail(part, era, interior); }

bldg_ld36_locomotive_machine_erecting_shop(era=1947);
