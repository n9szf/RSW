// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - LD-37 Locomotive blacksmith shop, later electric shop (1880)
//  LD37_locomotive_blacksmith_shop.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  This site file draws the DETAILED model in ../LD-37 Blacksmith and electric shop/LD37_locomotive_blacksmith_shop_detail.scad
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_ld37_locomotive_blacksmith_shop() for the whole site.
// =====================================================================
include <shops_lib.scad>
use <../LD-37 Blacksmith and electric shop/LD37_locomotive_blacksmith_shop_detail.scad>

module bldg_ld37_locomotive_blacksmith_shop(part="all", era=1947, interior=true) { bldg_ld37_locomotive_blacksmith_shop_detail(part, era, interior); }

bldg_ld37_locomotive_blacksmith_shop(era=1947);
