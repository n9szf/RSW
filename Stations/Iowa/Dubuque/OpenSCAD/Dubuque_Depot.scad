// =====================================================================
//  MILWAUKEE ROAD - DUBUQUE, IOWA PASSENGER DEPOT (two-storey brick, as photographed 1897)
//  Rib Side Works, ST-13 (big-station batch, 22 Dec 2026).  HAND-BUILT FIRST SHAPE on the shared builder.
//
//  KNOWN
//   - Photo "C. M. & St. P. R. R. Depot" in Harger and Blish, Dubuque and Its Neighborhoods (1897;
//     public domain, Library of Congress copy via Encyclopedia Dubuque): two-storey brick depot with a
//     hipped roof, a square pyramid-roofed tower at the centre with a finial, three gabled dormers on
//     the track side, two tall chimneys, a platform canopy on brackets along the ground floor, and a
//     one-storey hipped brick wing with a large door (baggage / express) at one end.
//   - The Hiawatha called at the Milwaukee depot in Oct 1936; the depot was torn down in 1965
//     (Encyclopedia Dubuque).  Dubuque was a division headquarters (Dubuque Division) and had the
//     big Dubuque Shops (Employes' Magazine 1913-1920 correspondents; shops history below).
//  ESTIMATE (no plan found): every size (main 72 x 32 ft, plate 24 ft for two storeys, wing
//   24 x 26 ft), pitch, tower size, dormers, canopy depth 9 ft, every opening, colours (red-brown
//   brick #8E4A36, dark gray trim, dark roof - the photo is black and white), the whole interior:
//   ground floor general waiting room, ticket office, women's waiting room, lunch / news room;
//   upstairs division offices (floor, partitions, stair); baggage and express in the wing.
//  x = 0 at the wing end; y = 0 town side, track side +y.  SCALE 29 G, 48 O, 87 HO.
//  Switches: DEPOT_INTERIOR (default true), DEPOT_ROOF (false = look in).
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 1.5;
BLKS = [[24, 72, 0, 32, 24, 0.7, 0, 2.5, 2],     // main two-storey block
        [0, 24.5, 3, 26, 13, 0.7, 0, 2, 2]];      // one-storey baggage / express wing
WINS = [[30, 1, 3.5, 7, 4], [36, 1, 3.5, 7, 4], [50, 1, 3.5, 7, 4], [64, 1, 3.5, 7, 4], [80, 1, 3.5, 7, 4], [90, 1, 3.5, 7, 4],
        [30, 1, 3, 6, 15], [36, 1, 3, 6, 15], [46, 1, 3, 6, 15], [50, 1, 3, 6, 15], [54, 1, 3, 6, 15], [64, 1, 3, 6, 15], [70, 1, 3, 6, 15], [80, 1, 3, 6, 15], [90, 1, 3, 6, 15],
        [32, 0, 3.5, 7, 4], [48, 0, 3.5, 7, 4], [72, 0, 3.5, 7, 4], [88, 0, 3.5, 7, 4],
        [32, 0, 3, 6, 15], [48, 0, 3, 6, 15], [60, 0, 3, 6, 15], [72, 0, 3, 6, 15], [88, 0, 3, 6, 15],
        [8, 3, 3.5, 7, 4], [24, 3, 3.5, 7, 4], [8, 3, 3, 6, 15], [24, 3, 3, 6, 15],
        [10, 2, 3, 6, 5, 1], [20, 2, 3, 6, 5, 1]];
DOORS = [[43, 1, 4, 9, 0], [58, 1, 4, 9, 0], [75, 1, 4, 9, 0], [12, 1, 7, 9, 1, 1], [60, 0, 5, 9, 1], [12, 0, 6, 8.5, 1, 1]];
CHIMS = [[34, 14, 38], [86, 14, 38]];
ROOMS = [[0, 30, 0], [30, 12, 1], [42, 14, 4], [56, 16, 6]];
depot(blocks = BLKS, wins = WINS, doors = DOORS, chims = CHIMS, plat = [-10, 116, 14, 0.5], rooms = ROOMS);

// track-side canopy along the main block (photo), brackets ESTIMATE
paint("roof") hull() { fbox(24, 32, 12.2, 72, 0.3, 0.4); fbox(24, 41, 10.8, 72, 0.3, 0.4); }
paint("trim") for (x = [26 : 10 : 96]) { fbox(x, 32, 8, 0.4, 0.4, 4); translate([ft(x), ft(32), ft(9)]) rotate([-45, 0, 0]) cube([ft(0.4), ft(0.4), ft(4)]); }
// tower and dormers (photo)
ridge = 24 + 16 * 0.7;
if (DEPOT_ROOF) {
    paint("brick") fbox(54, 9, 24, 12, 14, ridge - 24 + 1);
    paint("roof") translate([ft(60), ft(16), ft(ridge + 1)]) rotate(45) cylinder(r1 = ft(9.5), r2 = 0, h = ft(10), $fn = 4);
    paint("trim") translate([ft(60), ft(16), ft(ridge + 10.5)]) cylinder(r = ft(0.15), h = ft(5), $fn = 8);
    for (x = [36, 84]) {                                         // gabled dormers on the track side
        paint("walls") fbox(x - 3.5, 29, 24, 7, 5, 6);
        paint("roof") for (s = [0, 1]) hull() { fbox(s ? x : x - 4, 28.5, 29.8, 4, 6, 0.3); fbox(x - 0.2, 28.5, 33, 0.4, 6, 0.3); }
        paint("glass") fbox(x - 1.5, 34.05, 25, 3, 0.1, 4);
    }
}
// upper floor (division offices) - floor, partitions, stair (ESTIMATE)
if (DEPOT_INTERIOR) {
    paint("doors") difference() { fbox(24.75, 0.75, 12.5, 70.5, 30.5, 0.5); fbox(25, 25, 12, 4, 12, 2); }
    paint("stucco") for (x = [42, 60, 78]) { fbox(x, 0.75, 13, 0.3, 12, 10.5); fbox(x, 18.5, 13, 0.3, 12.7, 10.5); }
    paint("stucco") fbox(24.75, 14.5, 13, 70.5, 0.3, 10.5);
    paint("doors") for (i = [0 : 9]) fbox(25.2, 26 + 0, FLOOR + i * 1.1, 3.5, 1.1, 0.3);
    paint("doors") for (x = [30, 48, 66, 84], y = [3, 22]) fbox(x, y, 13, 5, 2.5, 2.5);   // desks upstairs
    paint("trim") fbox(2, 6, FLOOR, 4, 5, 0.3);                  // wing: scale
    paint("doors") { fbox(8, 18, FLOOR + 1, 7, 3, 0.4); for (i = [0 : 3]) fbox(3 + i * 4.5, 4.5, FLOOR, 3, 2.5, 2 + i * 0.5); }
}
