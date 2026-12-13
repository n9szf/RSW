// =====================================================================
//  Rib Side Works - Milwaukee Road Shops (Menomonee Valley, Milwaukee WI)
//  Site model, rev 5 (10 Dec 2026) - TRUE-SCALE frame from the Wisconsin
//  DNR cleanup case 02-41-000228 (TDQ-800): Sigma "Site Plan" Figure 1,
//  1 in = 200 ft (c.2000). Building outlines with company numbers (LD, CD,
//  SD) are traced from it (POLYBUILDINGS, src "D"); the Diesel House LD 3,
//  roundhouse 2 remnant and fuel tanks also use the 1972 company "Oil
//  recovery wells" plan (1 in = 100 ft) and STS 1992 (1 in = 50 ft).
//  Buildings razed before c.2000 (the car shops and building 1, now under
//  the Miller Park lots) keep their 1932-map outlines, moved into the DNR
//  frame by a least-squares fit: x' = 1.025x + 238.5, y' = 1.019y - 732.8
//  (7 tie points, residuals under 45 ft; src "T").
//  Frame: x = 0 at the west face of the 35th St viaduct (+x east), y = 0
//  is arbitrary (+y north). North = along 35th St.
//  Rev 8 (11 Dec 2026): Battey & Childs plot plan 'Proposed Improvements, C.M.St.P.&P.
//  R.R. Milwaukee Shops', 14 Oct 1944 (R.A. De Karske, Flickr), fitted to the DNR frame
//  (0.603 ft a pixel, residuals about 20 ft): car-side rows, CD-50, the E-W transfer pit,
//  gantry crane, office, locker room, reservoir; uses from Exhibit MOE-3 (c.1985).
//  Rev 7 (10 Dec 2026): company plant map 'Milwaukee Shops' E-17822, 9-8-75
//  (fitted to the DNR frame, residuals about 40 ft): building numbers and
//  years, car-shop rows, E-W transfer tables, outdoor gantry cranes.
//  Rev 6 (10 Dec 2026): split into one file per building in buildings/
//  (shell + interior), shared helpers in buildings/shops_lib.scad, and
//  this master, which holds the site (ground, river, tracks, viaduct,
//  stacks, transfer tables, fuel tanks) and calls every building.
//  Rev 4: rev 3 outlines, with wall heights,
//  storeys and materials from the 1910 Sanborn, vol. 7 sheet 733
//  ("Milwaukee and St. Paul R. R. Shops", UWM san 1161, 100 ft to the
//  inch): 1-storey shops have 18 ft walls, roundhouse walls 20 ft,
//  riveting tower 50 ft; north car-dept blacksmith shop and the pattern
//  warehouse are concrete. Which 1932 outline is which 1910 building is
//  matched by position (src "S"); key numbers still "(key ?)".
//  Rev 3: building outlines traced from the
//  1932 company map "CMStP&P map showing trackage at Milwaukee, Wisc."
//  (Office of the Auditor of Investment and Joint Facility Accounts,
//  Feb 12, 1932; UWM AGSL, agdm 13970), scaled by building 1 = 1,000 ft
//  (about 5.4 ft a map pixel at full resolution). Outlines are good to
//  perhaps +/-20 ft; heights and roofs are estimates from the photos.
//  "(key ?)" = which 1947 key number each 1932 outline is, still a guess.
//  rev 2 notes below still apply except the site is ~2,700 ft E-W.
//
//  LAYOUT SOURCES (copies in RSW/reference/Milwaukee Shops):
//   - Numbered aerial, Milwaukee Magazine May 1947 pp. 4-5 (looks east;
//     viaduct across the top, north on the left). Gives which building is
//     which (keys 1-26 below).
//   - High oblique aerial looking EAST, 1960s (source to confirm). Gives
//     the oval site: main line + yards on the NORTH, Menomonee River round
//     the SOUTH and EAST up to the 35th St viaduct; building 1 at the WEST
//     end with its long side NORTH-SOUTH; other long shops EAST-WEST.
//   - Greg Mross photos (late years): Cream City brick, smoke-stained;
//     pilastered gable ends; tall narrow windows; ~25-30 ft eaves.
//   - LSRHA 1879 drawing (screenshot only): roundhouse is a FULL circle.
//
//  SIZES: only building 1 is known (1,000 x 192 ft, Magazine Mar 1930).
//  Everything else is an ESTIMATE from the photos, marked "E". Positions
//  are read by eye from oblique photos - check against the 1937 air photo
//  (TDQ-794) or the DNR site maps (TDQ-798) when we have them.
//
//  Units: feet (prototype). SCALE: 1 = feet (Blender renders);
//    304.8/87 = HO mm. Axes: +X east (0 = west face of 35th St viaduct),
//    +Y north (main line side).
//
//  PART selects what is exported (Blender gives each its own material):
//    "all", "ground", "ballast", "ties", "brick", "cream", "steel", "concrete", "roof", "glass", "track", "cars",
//    "stacks", "water", "viaduct"
// =====================================================================

PART     = "all";
SCALE    = 1;
ERA      = 1947;   // 1947 = keyed photo; 1965 = Diesel House era, roundhouse 2 remnant
INTERIOR = false;  // true = hollow buildings with floors, columns, cranes, tracks, cars
$fn      = 48;

include <buildings/shops_lib.scad>
include <track_lib.scad>
include <track_data.scad>
use <Transfer tables and wash rack/xfer_wash_detail.scad>   // rev 9e: detailed transfer tables and the wash rack
use <buildings/K14_building_west_of_forge.scad>
use <buildings/K00_small_building_west_of_RH2.scad>
use <buildings/CD50_freight_car_shop_1929.scad>
use <buildings/X4_locker_room_CD50.scad>
use <buildings/K03_store_house_north_of_SD50.scad>
use <buildings/X5_office_building.scad>
use <buildings/SD50_store_house_1892.scad>
use <buildings/CD21_car_dept_storage_1905.scad>
use <buildings/CD78_forge_shop_1947.scad>
use <buildings/CD24_sheet_metal_shop_1882.scad>
use <buildings/X2_shed_between_CD24_CD41.scad>
use <buildings/CD41_upholstering_air_brake_shop_1904.scad>
use <buildings/CD77_battery_truck_shop_1946.scad>
use <buildings/CD70_passenger_car_repair_1913.scad>
use <buildings/CD76_paint_sandblast_shop_1946.scad>
use <buildings/CD74_oxygen_acetylene_1931.scad>
use <buildings/X6_sub_station.scad>
use <buildings/X7_firing_up_shed.scad>
use <buildings/X8_water_reservoir.scad>
use <buildings/CD84_davies.scad>
use <buildings/CD86_davies.scad>
use <buildings/CD88_davies.scad>
use <buildings/CD09_wheel_shop.scad>
use <buildings/LD35_boiler_shop_row.scad>
use <buildings/LD36_locomotive_machine_erecting_shop.scad>
use <buildings/LD37_locomotive_blacksmith_shop.scad>
use <buildings/LD34_1951.scad>
use <buildings/SD11_store_house.scad>
use <buildings/LD32_power_house.scad>
use <buildings/SD43_foundry.scad>
use <buildings/LD41_mech_lab_test_dept.scad>
use <buildings/LD42_pattern_storage.scad>
use <buildings/CD71_dry_kiln_1927.scad>
use <buildings/CD25N_mill_north_block.scad>
use <buildings/CD25-26_mill.scad>
use <buildings/CD59_dispensary.scad>
use <buildings/CD73_1935.scad>
use <buildings/CD33.scad>
use <buildings/SD37.scad>
use <buildings/SD17.scad>
use <buildings/X3_building_north_of_CD27.scad>
use <buildings/CD27_oil_house.scad>
use <buildings/CD72_fuel_storage.scad>
use <buildings/X1_small_building_west_of_CD27.scad>
use <buildings/LD03_diesel_house.scad>
use <buildings/CD89_davies.scad>
use <buildings/CD94_davies.scad>
use <buildings/RH1_roundhouse_no1.scad>
use <buildings/RH2_roundhouse_no2.scad>

// Proposed in 1947 - low outline slabs (shown before 1950 only)
PROPOSED = [
 [26, "Proposed Diesel repair shop (= LD 3 outline)", 78, -456, 330, 278]
];

   // 1932 map: each house is a full circle with a ~40 deg opening to the east (39 stalls each, "nearly 80" in all)

// Transfer tables [name, x_centre, y_centre, run_length (N-S), pit_width]
// [name, cx, cy, run, pit, axis "NS"|"EW" (direction the table travels), from, to]
TRANSFER_TABLES = [
 ["Car transfer pit E-W south of CD-70 (1944 plot plan 'present transfer pit'; 1975 map)", -1619, -1150, 638, 85, "EW", 1913, 1985],
 ["Locomotive transfer table E-W between LD-35 and LD-36 (1975 map)", -710, -520, 563, 58, "EW", 1880, 1985]
];
// Outdoor gantry cranes (1975 map; dates E): [name, x0, y0, x1, y1, height, from, to]
GANTRIES = [
 ["North gantry crane (1944 plot plan 'present gantry crane'; 1975 'crane')", -1871, -59, -1149, 30, 30, 1920, 1985],
 ["West crane along CD-50 (1944: open craneway, 30 ton covered craneway proposed; 1975 'west crane')", -1994, -1190, -1937, -86, 30, 1920, 1985],
 ["South crane (lumber yard)", -1800, -1800, -1740, -1340, 30, 1946, 1985],
 ["Scrap crane (west side of SD-43)", -975, -1860, -930, -1150, 30, 1946, 1985]
];

// Chimneys [x, y, height, base dia] - E (tall stack at the power house,
// smaller one at the car dept boiler room, both in the 1947 photo)
STACKS = [ [-90, -794, 200, 16], [-1258, -529, 140, 11] ];
// Fuel oil tanks in an earth dike (1972 plan; DNR 'former fuel storage area'): [x, y, dia, h]
FUEL_TANKS = [ [144, -714, 55, 30], [144, -830, 55, 30] ];
FUEL_DIKE = [92, -905, 104, 270];   // x0, y0, w, l (E)

// Site
SITE_X0 = -2600; SITE_X1 = 1300; SITE_Y0 = -2450; SITE_Y1 = 600;
MAINLINE_Y = 230;                  // main line along the north
VIADUCT_X  = 0;                    // 35th St viaduct (west face)
// River centre line, west to east, curving north to the viaduct (E)
RIVER = [[-2350,700],[-2345,0],[-2340,-1000],[-2330,-1500],[-2280,-1850],[-2150,-2060],
         [-1900,-2190],[-1500,-2215],[-1000,-2200],[-500,-2165],[-150,-2060],[200,-1860],
         [600,-1700],[1000,-1530],[1300,-1400]];   // traced from the DNR site plan
RIVER_W = 70;


// ---------------------------------------------------------------------
module proposed(p) {
    if ((PART=="all" || PART=="ground") && ERA < 1950)
        translate([p[2], p[3]-p[5]/2, 0.3]) cube([p[4], p[5], 0.6]);
}

module transfer_table(t) {          // pit outline + the moving table, parked mid-run
    if (ERA >= t[6] && ERA <= t[7]) {
        a = (t[5] == "EW") ? 90 : 0;      // run along Y for NS, along X for EW
        translate([t[1], t[2], 0]) rotate([0,0,a]) {
            if (PART=="all" || PART=="track") translate([-t[4]/2, -t[3]/2, 0]) difference() {
                cube([t[4], t[3], 1.2]); translate([3, 3, -1]) cube([t[4]-6, t[3]-6, 4]); }
            if (PART=="all" || PART=="steel") {
                translate([-t[4]/2+3, -12, 0]) cube([t[4]-6, 24, 3]);                // table deck
                translate([-t[4]/2+3, -6, 3]) cube([8, 12, 9]);                      // operator's cab
            }
        }
    }
}
module gantries() {                 // outdoor travelling cranes: legs every 60 ft, runway girders, one bridge
    if (PART=="all" || PART=="steel") for (g = GANTRIES) if (ERA >= g[6] && ERA <= g[7]) {
        x0=g[1]; y0=g[2]; x1=g[3]; y1=g[4]; h=g[5]; alongX = (x1-x0) >= (y1-y0);
        if (alongX) {
            for (yy=[y0, y1]) { for (xx=[x0:60:x1]) translate([xx-1, yy-1, 0]) cube([2, 2, h]);
                                translate([x0, yy-1.5, h]) cube([x1-x0, 3, 3]); }
            translate([(x0+x1)/2, y0-2, h+3]) cube([8, y1-y0+4, 5]);
        } else {
            for (xx=[x0, x1]) { for (yy=[y0:60:y1]) translate([xx-1, yy-1, 0]) cube([2, 2, h]);
                                translate([xx-1.5, y0, h]) cube([3, y1-y0, 3]); }
            translate([x0-2, (y0+y1)/2, h+3]) cube([x1-x0+4, 8, 5]);
        }
    }
}

module stacks() {
    if (PART=="all" || PART=="stacks")
        for (s = STACKS) translate([s[0], s[1], 0]) cylinder(d1=s[3], d2=s[3]*0.6, h=s[2]);
}

TT_PITS = [[-693, -197, 57], [-60, -357, 49.5]];   // turntable pits cut through the ground (detail models)
module ground() {
    if (PART=="all" || PART=="ground") difference() {
        translate([SITE_X0, SITE_Y0, -2]) cube([SITE_X1-SITE_X0, SITE_Y1-SITE_Y0, 2]);
        for (t = TT_PITS) translate([t[0], t[1], -3]) cylinder(r=t[2], h=4, $fn=96);
        transfer_pit_holes(ERA);
    }
}

module river() {
    if (PART=="all" || PART=="water")
        for (i=[0:len(RIVER)-2]) hull() {
            translate([RIVER[i][0],   RIVER[i][1],   -1.5]) cylinder(d=RIVER_W, h=1.6, $fn=24);
            translate([RIVER[i+1][0], RIVER[i+1][1], -1.5]) cylinder(d=RIVER_W, h=1.6, $fn=24);
        }
}


module fuel_tanks() {
    if (ERA >= 1950) {
        if (PART=="all" || PART=="steel") for (t = FUEL_TANKS) translate([t[0], t[1], 0]) cylinder(d=t[2], h=t[3], $fn=64);
        if (PART=="all" || PART=="ground") translate([FUEL_DIKE[0], FUEL_DIKE[1], 0])
            difference() { cube([FUEL_DIKE[2], FUEL_DIKE[3], 5]); translate([6,6,1]) cube([FUEL_DIKE[2]-12, FUEL_DIKE[3]-12, 6]); }
    }
}
// rev 3 (1932 map) coordinates -> DNR frame, for the tracks below
function T(p) = [1.025*p[0] + 238.5, 1.019*p[1] - 732.8];

// ---- rev 9 track: traced from the 1944 Battey & Childs plot plan (track_data.scad),
//      smooth centre lines (no curve under 180 ft radius, diverging tracks leave tangentially),
//      drawn as ballast, ties and rails by track_lib.scad. TRACK_DETAIL = false: rails only.
TRACK_DETAIL = true;
module track_line(p0, p1) track_straight(p0, p1, PART, TRACK_DETAIL);     // straight shop stubs only
// ---- rev 9e: track doors (TRACK_DOORS from track_data.scad: [first, last, x, y, heading into the building])
DOOR_W = 14;  DOOR_H = 18;     // ESTIMATE: typical shop track door
module door_cuts() {
    for (d = TRACK_DOORS) if (ERA >= d[0] && ERA <= d[1])
        translate([d[2], d[3], 0]) rotate([0, 0, d[4]]) translate([-1.5, -DOOR_W/2, -0.5]) cube([5.5, DOOR_W, DOOR_H + 0.5]);
}
module door_portals() {
    for (d = TRACK_DOORS) if (ERA >= d[0] && ERA <= d[1]) translate([d[2], d[3], 0]) rotate([0, 0, d[4]]) {
        if ((PART=="all" || PART=="glass") && !INTERIOR) translate([$preview ? -0.6 : 3.8, -DOOR_W/2, 0]) cube([0.3, DOOR_W, DOOR_H]);   // dark opening
        if (PART=="all" || PART=="steel") {
            translate([-1.6, -DOOR_W/2 - 1, DOOR_H]) cube([1.2, DOOR_W + 2, 1.4]);                       // lintel
            for (s = [-1, 1]) translate([-1.6, s*(DOOR_W/2 + 0.5) - 0.5, 0]) cube([1.2, 1, DOOR_H]);      // jambs
            translate([-1.2, -DOOR_W/2 - 7.6, 0]) cube([0.4, 7, DOOR_H]);                                 // door leaf, slid open
        }
    }
}
module tracks() {
    if (PART=="all" || PART=="track" || PART=="ties" || PART=="ballast" || PART=="steel") {
        // rev 9c: each piece is [first_year, last_year, points]; pieces stop short of buildings
        track_set([for (t = TRACKS_1944) if (ERA >= t[0] && ERA <= t[1]) t[2]], PART, TRACK_DETAIL);
        track_set([for (t = TRACKS_EAST) if (ERA >= t[0] && ERA <= t[1]) t[2]], PART, TRACK_DETAIL);   // Davies / Lapham fan (E)
        if (TRACK_DETAIL) track_furniture(TRACK_FURNITURE, ERA, PART);   // rev 9d: bumpers at stub ends, switch stands
        if (TRACK_DETAIL) track_switches(TRACK_SWITCHES, ERA, PART);     // rev 9e: switch points, frogs, guard rails
        if (INTERIOR) translate([0, 0, 0.45]) track_set([for (t = TRACKS_INSIDE) if (ERA >= t[0] && ERA <= t[1]) t[2]], PART, false);   // rails set in the shop floors
        // straight shop stubs (not on the plan at this size):
        // E-W car transfer pit: N-S stall tracks into CD-70, and into CD-76 from 1946
        for (sx=[-1910 : 45 : -1340]) track_line([sx, -1107], [sx, -995]);
        if (ERA >= 1946) for (sx=[-1625 : 45 : -1360]) track_line([sx, -1192], [sx, -1330]);
        // wheel shop CD-9 through track
        track_line([-1840, 120], [-1210, 120]);
        // locomotive transfer table: N-S stall stubs into LD-35 and LD-36
        for (sx=[-950 : 48 : -440]) { track_line([sx, -491], [sx, -470]); track_line([sx, -549], [sx, -560]); }
        // Diesel House LD-3 (1950): four through tracks on the 37 deg axis (1948 plan B-6719)
        if (ERA >= 1950) for (o=[-17.5, 5.5, 28.5, 51.5]) track_line([245 + 230*cos(37) - o*sin(37), -455 + 230*sin(37) + o*cos(37)],
                                                       [245 - 230*cos(37) - o*sin(37), -455 - 230*sin(37) + o*cos(37)]);
        if (ERA >= 1968) for (o=[-62.75, -40.25]) track_line([245 + 230*cos(37) - o*sin(37), -455 + 230*sin(37) + o*cos(37)],
                                                   [245 - 230*cos(37) - o*sin(37), -455 - 230*sin(37) + o*cos(37)]);
        // fuel rack track (1950s)
        if (ERA >= 1950) track_line([210, -650], [210, -950]);
    }
}

module viaduct() {
    if (PART=="all" || PART=="viaduct") {
        translate([VIADUCT_X, SITE_Y0, 42]) cube([74, SITE_Y1-SITE_Y0, 5]);
        for (yy=[SITE_Y0+60 : 150 : SITE_Y1-60]) translate([VIADUCT_X+12, yy, 0]) cube([50, 8, 42]);
    }
}


// ---------------------------------------------------------------------
module all_buildings() {
        bldg_k14_building_west_of_forge(PART, ERA, INTERIOR);
        bldg_k00_small_building_west_of_rh2(PART, ERA, INTERIOR);
        bldg_cd50_freight_car_shop_1929(PART, ERA, INTERIOR);
        bldg_x4_locker_room_cd50(PART, ERA, INTERIOR);
        bldg_k03_store_house_north_of_sd50(PART, ERA, INTERIOR);
        bldg_x5_office_building(PART, ERA, INTERIOR);
        bldg_sd50_store_house_1892(PART, ERA, INTERIOR);
        bldg_cd21_car_dept_storage_1905(PART, ERA, INTERIOR);
        bldg_cd78_forge_shop_1947(PART, ERA, INTERIOR);
        bldg_cd24_sheet_metal_shop_1882(PART, ERA, INTERIOR);
        bldg_x2_shed_between_cd24_cd41(PART, ERA, INTERIOR);
        bldg_cd41_upholstering_air_brake_shop_1904(PART, ERA, INTERIOR);
        bldg_cd77_battery_truck_shop_1946(PART, ERA, INTERIOR);
        bldg_cd70_passenger_car_repair_1913(PART, ERA, INTERIOR);
        bldg_cd76_paint_sandblast_shop_1946(PART, ERA, INTERIOR);
        bldg_cd74_oxygen_acetylene_1931(PART, ERA, INTERIOR);
        bldg_x6_sub_station(PART, ERA, INTERIOR);
        bldg_x7_firing_up_shed(PART, ERA, INTERIOR);
        bldg_x8_water_reservoir(PART, ERA, INTERIOR);
        bldg_cd84_davies(PART, ERA, INTERIOR);
        bldg_cd86_davies(PART, ERA, INTERIOR);
        bldg_cd88_davies(PART, ERA, INTERIOR);
        bldg_cd09_wheel_shop(PART, ERA, INTERIOR);
        bldg_ld35_boiler_shop_row(PART, ERA, INTERIOR);
        bldg_ld36_locomotive_machine_erecting_shop(PART, ERA, INTERIOR);
        bldg_ld37_locomotive_blacksmith_shop(PART, ERA, INTERIOR);
        bldg_ld34_1951(PART, ERA, INTERIOR);
        bldg_sd11_store_house(PART, ERA, INTERIOR);
        bldg_ld32_power_house(PART, ERA, INTERIOR);
        bldg_sd43_foundry(PART, ERA, INTERIOR);
        bldg_ld41_mech_lab_test_dept(PART, ERA, INTERIOR);
        bldg_ld42_pattern_storage(PART, ERA, INTERIOR);
        bldg_cd71_dry_kiln_1927(PART, ERA, INTERIOR);
        bldg_cd25n_mill_north_block(PART, ERA, INTERIOR);
        bldg_cd25_26_mill(PART, ERA, INTERIOR);
        bldg_cd59_dispensary(PART, ERA, INTERIOR);
        bldg_cd73_1935(PART, ERA, INTERIOR);
        bldg_cd33(PART, ERA, INTERIOR);
        bldg_sd37(PART, ERA, INTERIOR);
        bldg_sd17(PART, ERA, INTERIOR);
        bldg_x3_building_north_of_cd27(PART, ERA, INTERIOR);
        bldg_cd27_oil_house(PART, ERA, INTERIOR);
        bldg_cd72_fuel_storage(PART, ERA, INTERIOR);
        bldg_x1_small_building_west_of_cd27(PART, ERA, INTERIOR);
        bldg_ld03_diesel_house(PART, ERA, INTERIOR);
        bldg_cd89_davies(PART, ERA, INTERIOR);
        bldg_cd94_davies(PART, ERA, INTERIOR);
        bldg_rh1(PART, ERA, INTERIOR);
        bldg_rh2(PART, ERA, INTERIOR);
}

scale(SCALE) {
    ground(); river(); tracks(); viaduct();
    for (p = PROPOSED) proposed(p);
    transfer_tables_detail(PART, ERA);   // rev 9e (replaces the simple transfer_table boxes)
    wash_rack_detail(PART, ERA);
    stacks(); fuel_tanks(); gantries();
    if ($preview) all_buildings();                       // (OpenSCAD preview cannot cut the whole site: doors shown as dark panels)
    else difference() { all_buildings(); door_cuts(); } // rev 9e: track doors cut where a track meets a wall end-on
    door_portals();
}
