// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - Roundhouse No. 1 (LD-1, 1879)
//  RH1_roundhouse_no1.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  This site file draws the DETAILED model in ../LD-1 Roundhouse No. 1/LD01_roundhouse_no1_detail.scad
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_rh1() for the whole site.
// =====================================================================
include <shops_lib.scad>
use <../LD-1 Roundhouse No. 1/LD01_roundhouse_no1_detail.scad>

module bldg_rh1(part="all", era=1947, interior=true) { ld01_roundhouse_detail(part, era, interior); }

bldg_rh1(era=1947);
