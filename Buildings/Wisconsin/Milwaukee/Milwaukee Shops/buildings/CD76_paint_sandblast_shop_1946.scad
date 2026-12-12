// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-76 Passenger car paint, sandblast and repair shop (1946)
//  CD76_paint_sandblast_shop_1946.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  This site file draws the DETAILED model in ../CD-76 Paint and sandblast shop 1946/CD76_paint_sandblast_shop_1946_detail.scad
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_cd76_paint_sandblast_shop_1946() for the whole site.
// =====================================================================
include <shops_lib.scad>
use <../CD-76 Paint and sandblast shop 1946/CD76_paint_sandblast_shop_1946_detail.scad>

module bldg_cd76_paint_sandblast_shop_1946(part="all", era=1947, interior=true) { bldg_cd76_paint_sandblast_shop_1946_detail(part, era, interior); }

bldg_cd76_paint_sandblast_shop_1946(era=1947);
