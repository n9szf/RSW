// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-50 Freight car shop (1929)
//  CD50_freight_car_shop_1929.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  This site file draws the DETAILED model in ../CD-50 Freight car shop 1929/CD50_freight_car_shop_1929_detail.scad
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_cd50_freight_car_shop_1929() for the whole site.
// =====================================================================
include <shops_lib.scad>
use <../CD-50 Freight car shop 1929/CD50_freight_car_shop_1929_detail.scad>

module bldg_cd50_freight_car_shop_1929(part="all", era=1947, interior=true) { bldg_cd50_freight_car_shop_1929_detail(part, era, interior); }

bldg_cd50_freight_car_shop_1929(era=1947);
