// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - LD-35 Boiler and tank, pipe, brake and truck shop row (1882)
//  LD35_boiler_shop_row.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  This site file draws the DETAILED model in ../LD-35 Boiler, pipe and truck shop row/LD35_boiler_shop_row_detail.scad
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_ld35_boiler_shop_row() for the whole site.
// =====================================================================
include <shops_lib.scad>
use <../LD-35 Boiler, pipe and truck shop row/LD35_boiler_shop_row_detail.scad>

module bldg_ld35_boiler_shop_row(part="all", era=1947, interior=true) { bldg_ld35_boiler_shop_row_detail(part, era, interior); }

bldg_ld35_boiler_shop_row(era=1947);
