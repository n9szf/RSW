// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-25/26 Wood mill (1882)
//  CD25-26_mill.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  This site file draws the DETAILED model in ../CD-25 Wood mill/CD25-26_mill_detail.scad
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_cd25_26_mill() for the whole site.
// =====================================================================
include <shops_lib.scad>
use <../CD-25 Wood mill/CD25-26_mill_detail.scad>

module bldg_cd25_26_mill(part="all", era=1947, interior=true) { bldg_cd25_26_mill_detail(part, era, interior); }

bldg_cd25_26_mill(era=1947);
