// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - Roundhouse No. 2 (by 35th St)
//  RH2_roundhouse_no2.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  This site file draws the DETAILED model in ../RH-2 Roundhouse No. 2/RH02_roundhouse_no2_detail.scad
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_rh2() for the whole site.
// =====================================================================
include <shops_lib.scad>
use <../RH-2 Roundhouse No. 2/RH02_roundhouse_no2_detail.scad>

module bldg_rh2(part="all", era=1947, interior=true) { rh02_roundhouse_detail(part, era, interior); }

bldg_rh2(era=1947);
