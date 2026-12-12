// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - CD-70 Passenger car repair shop (1913)
//  CD70_passenger_car_repair_1913.scad  (rev 5 frame: DNR site plan, feet; x = 0 at the 35th St viaduct)
//  This site file draws the DETAILED model in ../CD-70 Passenger car repair shop 1913/CD70_passenger_car_repair_1913_detail.scad
//  Open this file alone to see the building with its interior; the
//  master ../milwaukee_shops.scad calls bldg_cd70_passenger_car_repair_1913() for the whole site.
// =====================================================================
include <shops_lib.scad>
use <../CD-70 Passenger car repair shop 1913/CD70_passenger_car_repair_1913_detail.scad>

module bldg_cd70_passenger_car_repair_1913(part="all", era=1947, interior=true) { bldg_cd70_passenger_car_repair_1913_detail(part, era, interior); }

bldg_cd70_passenger_car_repair_1913(era=1947);
