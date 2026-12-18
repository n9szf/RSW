// =====================================================================
//  Barber stabilized 50-ton freight truck - O scale
//  5'-6" wheelbase, 33" wheels. Shape is a best guess from the side view on
//  MPL Freight Equipment Diagrams ca. 1940 p.22 (1944 rib side box cars
//  21188-22187) - not a truck drawing (TDQ: see Research_Notes).
//  Made from the shared truck library: RSW / export / Trucks / library.
//
//  part = "truck"           whole truck on the rail, to look at
//         "truck_sideframe" print 4 per car, inner face down
//         "truck_bolster"   print 2 per car, flat
//         "truck_wheel"     print 8 per car, flange face down; paint light silver
//         "bearing_coupon"  print 1 first: bearing press-fit test (-, 0, +)
//  Render (F6), then File > Export > STL.  The echo lists what to buy.
// =====================================================================
part = "truck";
RG_SCALE = "O";
include <../../library/rsw_running_gear.scad>   // not rsw_trucks.scad: its passenger-truck file stops in O (TDQ)
include <../../library/rsw_truck_barber.scad>
bs_part(part);
