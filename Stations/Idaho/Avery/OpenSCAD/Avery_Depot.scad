// =====================================================================
//  MILWAUKEE ROAD - AVERY, IDAHO PASSENGER AND FREIGHT DEPOT (about 1909-10, AS BUILT, era 1915-17)
//  Rib Side Works, ST-08 (Tuesday big-station build, 22 Dec 2026).  HAND-BUILT FIRST SHAPE on the
//  shared builder - not cut into print sections, not in the generator (make_depots.py CUSTOM).
//
//  KNOWN
//   - Built by the Chicago, Milwaukee & Puget Sound Ry. for the Pacific Extension; in use by 1909
//     (Wikipedia; Idaho Heritage Trust); NRHP 84001142 (1984) gives 1910.  Avery was a division
//     point: end of the Missoula Division, west end of the Rocky Mountain electrification
//     (electric operation began Jan 1917 - Employes' Magazine Feb and Mar 1917).
//   - NRHP (Sims 1984): long rectangular one-storey frame depot; thin two-tone horizontal and
//     vertical siding; gable roof on large figure-four brackets, carried out over the track side;
//     three interior brick chimneys; one-over-one sash; panel doors with large upper lights;
//     passenger and office end and freight end shown as OUTSET sections on the non-track side;
//     a later shed addition where the freight dock was.
//   - Size: 125 x 30 ft (Spokesman-Review 27 Aug 1999, when the depot was raised for a new
//     foundation).
//   - Rooms in order: waiting room at one end, agent's office and the lunch room ("beanery")
//     in the middle, freight room at the other end (Wikipedia, from the NRHP).  Lunch room run by
//     The Inter-State Co. (Employes' Magazine Nov 1914, Feb and Jul 1915: night waitress, manager
//     Fuson, "limited variety of eatables" for small space).  A 1909 company drawing lists Avery
//     with Kittitas, Othello, Malden, Beverly and Cle Elum for the same conductors' room /
//     ticket office partition (modelling only - private, in copyright).
//   - Photo, track side 1915 (NARA, via wx4.org): long low building, deep eaves on knee
//     brackets, a gable-end name board AVERY, close-set windows at the far end, three chimneys,
//     train-order semaphore on the platform, plank platform.
//
//  ESTIMATE: which end is the passenger end (x = 0 here), all room lengths, plate 12 ft, pitch
//   0.5 / ft, eave 6 ft all round, outset sizes and places, every window and door place and size,
//   chimney places, belt height, the semaphore, colours (RSW default light gray #BDBDB6 body,
//   dark gray #55585A trim - no colour photo; the NRHP "two-tone" may be two colours, TDQ), and
//   the whole interior: waiting room (benches, stove, ticket window), agent / ticket office,
//   conductors' room (table, lockers), Inter-State lunch room (counter with stools, tables,
//   kitchen behind a partition with range, table and sink), baggage, express and freight room.
//
//  Builder: ../../../_common/rsw_depot.scad (x along the track, y = 0 town / hill side, track side
//  +y toward the St. Joe River, feet).  SCALE 29 G, 48 O, 87 HO.
//  Switches: DEPOT_INTERIOR (default true), DEPOT_ROOF (false = look in), SIGNAL (train-order mast).
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
SIGNAL = true;
FLOOR = 1.5;
PL = 12; RISE = 0.5; OV = 6;

// [x0, len, y0, wid, plate, rise, roof, overhang, siding]   roof 1 gable along x, 5 = none (under the main eave)
BLKS = [[0, 125, 0, 30, PL, RISE, 1, OV, 0],          // main depot 125 x 30 (Spokesman 1999)
        [10, 26, -4, 5.5, 9, RISE, 5, 0, 0],          // outset, passenger / office end (NRHP) - size ESTIMATE
        [92, 24, -4, 5.5, 9, RISE, 5, 0, 0]];         // outset, freight end (NRHP) - size ESTIMATE
// windows [x, side, w, h, sill, blk]  side 0 town, 1 track, 2 x-min end, 3 x-max end
WINS = [[4, 1, 3, 6.5, 4], [9, 1, 3, 6.5, 4], [14, 1, 3, 6.5, 4], [19, 1, 3, 6.5, 4], [24, 1, 3, 6.5, 4],   // waiting room
        [34, 1, 3, 6.5, 4], [39, 1, 3, 6.5, 4], [46, 1, 3, 6.5, 4],                                     // office, conductors
        [55, 1, 3, 6.5, 4], [60, 1, 3, 6.5, 4], [72, 1, 3, 6.5, 4], [77, 1, 3, 6.5, 4],                 // lunch room
        [120, 1, 3, 6.5, 4],
        [5, 0, 3, 6.5, 4], [44, 0, 3, 6.5, 4], [56, 0, 3, 6.5, 4], [62, 0, 3, 6.5, 4], [74, 0, 3, 6.5, 4], [86, 0, 3, 6.5, 4],
        [6, 0, 3, 5.5, 2.5, 1], [19, 0, 3, 5.5, 2.5, 1],                                                 // outsets
        [10, 2, 3, 6.5, 4], [20, 2, 3, 6.5, 4], [15, 2, 2.5, 3, 10.5],
        [8, 3, 3, 6.5, 4], [15, 3, 2.5, 3, 10.5]];
// doors [x, side, w, h, type, blk]  type 0 passenger, 1 double / baggage, 2 freight slider
DOORS = [[28, 1, 3.5, 8, 0], [66, 1, 3.5, 8, 0], [88, 1, 6, 8, 1], [106, 1, 8, 8, 2],
         [13, 0, 5, 7.3, 1, 1],                 // street door into the waiting room through the outset
         [80, 0, 3, 7.5, 0],                    // kitchen door
         [12, 0, 8, 7.3, 2, 2],                 // wagon door, freight outset
         [21, 3, 5, 8, 1]];                     // freight-room end door
CHIMS = [[15, 15, 21.5], [44, 15, 21.5], [68, 6.5, 21.5]];
ROOMS = [[0, 30, 0], [30, 12, 1], [42, 8, 6], [50, 32, 6], [82, 43, 2]];   // ESTIMATE lengths

depot(blocks = BLKS, wins = WINS, doors = DOORS, chims = CHIMS, plat = [-15, 155, 14, 0.5], rooms = ROOMS);

// ---- belt course and water table (two-tone siding, NRHP / 1915 photo; heights ESTIMATE)
paint("trim") {
    for (y = [-0.15, 30]) { fbox(-0.15, y, FLOOR + 3.6, 125.3, 0.15, 0.35); fbox(-0.15, y, 0.5, 125.3, 0.15, 0.5); }
    for (x = [-0.15, 125]) { fbox(x, -0.15, FLOOR + 3.6, 0.15, 30.3, 0.35); fbox(x, -0.15, 0.5, 0.15, 30.3, 0.5); }
    fbox(124.95, 11, 10, 0.3, 8, 1.4);                                    // AVERY name board in the gable (photo)
    fbox(-0.25, 11, 10, 0.3, 8, 1.4);
}

// ---- train-order semaphore on the platform in front of the office (1915 photo; place ESTIMATE)
if (SIGNAL) paint("trim") {
    translate([ft(37), ft(41), 0]) cylinder(r = ft(0.5), h = ft(26), $fn = 12);
    for (s = [-1, 1]) fbox(37 + s * 0.6 + (s > 0 ? 0 : -3.4), 40.9, 23, 3.4, 0.2, 0.8);   // two blades
    fbox(36.3, 40.5, 26, 1.4, 1.0, 0.3);
}

// ---- interior extras (ESTIMATE): conductors' room, Inter-State lunch room and kitchen
if (DEPOT_INTERIOR) {
    hi = PL - FLOOR - 0.4;
    // conductors' room x 42-50: table and lockers
    paint("doors") { fbox(44, 12, FLOOR, 4, 3, 2.6); fbox(43, 0.9, FLOOR, 6, 1.5, 6.5); }
    bench(43, 16.5, 6, 0);
    // lunch room x 50-82: kitchen partition at y 9 with a doorway at x 64-67.5
    paint("stucco") { fbox(50.2, 9, FLOOR, 13.8, 0.4, hi); fbox(67.5, 9, FLOOR, 14.3, 0.4, hi); fbox(64, 9, FLOOR + 7.5, 3.5, 0.4, hi - 7.5); }
    paint("doors") {
        fbox(53, 16, FLOOR, 24, 2.2, 3.3);                         // lunch counter
        fbox(52.8, 15.8, FLOOR + 3.3, 24.4, 2.6, 0.15);            // counter top
        fbox(53, 9.6, FLOOR, 10, 1.6, 3); fbox(68, 9.6, FLOOR, 13, 1.6, 3);   // back bar / pie case
        for (x = [56, 64, 72]) { fbox(x, 24.5, FLOOR, 3, 3, 2.5);   // small tables by the track windows
                                  fbox(x + 0.75, 22.6, FLOOR, 1.5, 1.4, 1.5); fbox(x + 0.75, 27.9, FLOOR, 1.5, 1.4, 1.5); }
        fbox(54, 1.5, FLOOR, 8, 3, 3);                              // kitchen work table
        fbox(74, 0.9, FLOOR, 5, 2, 3);                              // sink
    }
    paint("trim") {
        for (x = [54 : 2.6 : 76]) translate([ft(x), ft(19.4), ft(FLOOR)]) cylinder(r = ft(0.6), h = ft(2.6), $fn = 12);   // stools
        fbox(64.5, 1.0, FLOOR, 5, 3, 3);                            // kitchen range under the chimney
        fbox(67.6, 6, FLOOR + 3, 0.8, 0.8, PL - FLOOR - 3.5);       // range flue
    }
}
