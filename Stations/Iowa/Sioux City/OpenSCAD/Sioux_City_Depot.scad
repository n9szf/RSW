// =====================================================================
//  MILWAUKEE ROAD - SIOUX CITY, IOWA PASSENGER STATION (opened 14 July 1949), era about 1955
//  Rib Side Works, ST-15.  HAND-BUILT on the shared builder - not cut into print sections, not in the
//  generator (make_depots.py CUSTOM).
//  REV 2 (22 Dec 2026, Research Library pass): rebuilt from the company description of the 1949 station
//  (Milwaukee Magazine Aug 1949 pp 4-6, "Open New Sioux City Passenger Station"); rev 1 was scaled from
//  1979 photos and a satellite view (two-storey block 56 x 44 ft + wing 80 x 32 ft, all guessed).
//
//  KNOWN (company)
//   - Formally opened 14 July 1949 by President C. H. Buford (key presented to Mayor Dan J. Conley; the
//     Midwest Hiawatha stood by); cost nearly a quarter of a million dollars; architect K. E. Hornung,
//     with A. O. Lagerstrom (asst. superintendent of buildings) and B. J. Ornburn (B&B).
//   - Two-storey structure 42 ft wide and 106 ft long.  Exterior concrete up to the window sills, smooth-
//     face red brick above; the Douglas Street and track-side entrances to the waiting room faced with
//     Indiana limestone, which is also used for window sills, coping and trim.
//   - First floor: waiting room, ticket offices, traffic department offices, lunch room, lounge (women's
//     lounge in greens, floral wall, mirrors, make-up tables), toilets; a window from the waiting room
//     into the baggage room; coin lockers in a wall recess; seats of steel tubing with plastic upholstery;
//     terrazzo floors (brown, cedar, green); plaster walls and ceilings in beige and green; corrugated
//     glass panels; recessed fluorescent lights.  Second floor: general office, assistant superintendent,
//     chief dispatcher, train dispatchers, telegraph operators, enginemen's and trainmen's lockers.
//   - Baggage and mail to the WEST of the main body; at the extreme west end police, signal maintainers,
//     car men's lockers and ice storage.  Car-heating from the station heating plant.
//   - Before 1949 the company's station at 2nd and Pierce (about 1887, Victorian; Sioux City Public Museum)
//     - not modelled (TDQ).  The present building is reported standing (web).
//
//  ESTIMATE: the west wing (64 x 32 ft, one storey), plate heights, every window and door place, the
//   canopies, room lengths, colours (brick #8E4A36, concrete / limestone #CFCAB9, dark gray trim).
//  Builder: ../../../_common/rsw_depot.scad (x along the track, x = 0 the Douglas St (east) end, y = 0
//  2nd St side, track side +y).  SCALE 29 G, 48 O, 87 HO.  Switches: DEPOT_INTERIOR, DEPOT_ROOF.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_STONE = "#CFCAB9";   // concrete base and Indiana limestone trim
FLOOR = 1.0;
L = 106; W = 42; PL = 26;                      // company: 42 x 106 ft, two storeys
BLKS = [[0, L, 0, W, PL, 0, 4, 0, 2],          // main body, flat roof, brick
        [L, 64, 4, 32, 13, 0, 4, 0, 2]];       // baggage, mail, police, signal, ice (west) - ESTIMATE
WINS = [[8, 1, 7, 5, 3.5], [18, 1, 7, 5, 3.5], [36, 1, 7, 5, 3.5], [56, 1, 5, 5, 3.5], [70, 1, 5, 5, 3.5], [96, 1, 5, 5, 3.5],
        [8, 0, 7, 5, 3.5], [18, 0, 7, 5, 3.5], [30, 0, 7, 5, 3.5], [52, 0, 5, 5, 3.5], [66, 0, 5, 5, 3.5], [80, 0, 5, 5, 3.5], [96, 0, 5, 5, 3.5],
        for (x = [6 : 10 : 100]) [x, 1, 4.5, 5, 16], for (x = [6 : 10 : 100]) [x, 0, 4.5, 5, 16],
        [10, 2, 6, 5, 3.5], [32, 2, 6, 5, 3.5], [10, 2, 5, 5, 16], [21, 2, 5, 5, 16], [32, 2, 5, 5, 16],
        [150, 1, 4, 5, 4, 1], [162, 0, 4, 5, 4, 1], [140, 0, 4, 5, 4, 1]];
DOORS = [[21, 2, 8, 8.5, 1],                         // Douglas St entrance (limestone faced)
         [27, 1, 8, 8.5, 1], [86, 1, 4, 8, 0],       // track-side waiting-room entrance, lunch room door
         [116, 1, 8, 9, 1, 1], [132, 1, 8, 9, 1, 1], [160, 1, 4, 8, 0, 1],   // baggage and mail doors, west-end offices
         [124, 0, 8, 9, 1, 1]];
// rooms along the main body from the Douglas St end (company list, lengths ESTIMATE)
ROOMS = [[0, 44, 0], [44, 14, 1], [58, 20, 6], [78, 14, 4], [92, 14, 6]];   // waiting, tickets, lunch, lounge, traffic offices
depot(blocks = BLKS, wins = WINS, doors = DOORS, plat = [-10, 190, 14, 0.4], rooms = ROOMS);

// concrete to the window sills, limestone entrance surrounds and coping (company)
paint("stone") {
    difference() { fbox(-0.2, -0.2, 0, L + 0.4, W + 0.4, FLOOR + 3.4); fbox(0.5, 0.5, -1, L - 1, W - 1, 8); }
    difference() { fbox(L, 3.8, 0, 64.2, 32.4, FLOOR + 3.4); fbox(L + 0.5, 4.5, -1, 63, 31, 8); }
    fbox(-0.6, 15, 0, 0.6, 12, 12);                 // Douglas St entrance facing
    fbox(21, W, 0, 12, 0.6, 12);                    // track-side entrance facing
    difference() { fbox(-0.3, -0.3, PL, L + 0.6, W + 0.6, 1.0); fbox(0.8, 0.8, PL - 1, L - 1.6, W - 1.6, 3); }   // coping
    difference() { fbox(L, 3.7, 13, 64.3, 32.6, 0.8); fbox(L + 1, 4.8, 12, 62.3, 30.4, 3); }
}
paint("trim") {
    fbox(-6, 13, 10.5, 6, 16, 0.6);                 // Douglas St canopy (ESTIMATE)
    fbox(10, W, 10.5, 90, 7, 0.5); fbox(L + 4, 36, 10, 58, 6, 0.5);   // track-side canopies (ESTIMATE)
}
paint("sash") fbox(-0.75, 14, 13.5, 0.3, 14, 1.8);     // THE MILWAUKEE ROAD letters (band)

if (DEPOT_INTERIOR) {
    // waiting room: rows of tubular-steel seats (company), coin-locker recess, baggage window
    for (x = [6 : 9 : 34]) { bench(x, 14, 7, 0); bench(x, 15.6, 7, 1); }
    paint("trim") { fbox(1, 36, FLOOR, 10, 2, 6.5); }                     // coin lockers in a wall recess
    // lunch room counter and stools
    paint("doors") { fbox(60, 8, FLOOR, 16, 2.2, 3.4); fbox(59.8, 7.8, FLOOR + 3.4, 16.4, 2.6, 0.15); fbox(60, 1, FLOOR, 16, 1.5, 3); }
    paint("trim") for (x = [61 : 2.5 : 75]) translate([ft(x), ft(11.6), ft(FLOOR)]) cylinder(r = ft(0.6), h = ft(2.6), $fn = 12);
    // lounge: make-up tables and chairs; traffic offices: desks
    paint("doors") { for (x = [80, 85]) fbox(x, 1, FLOOR, 3.5, 1.5, 2.6); fbox(83, 20, FLOOR, 2, 2, 1.5);
                     for (x = [94, 100]) fbox(x, 26, FLOOR, 5, 2.5, 2.6); }
    // stair to the second-floor offices (ESTIMATE place)
    paint("doors") for (i = [0 : 9]) fbox(102, 30 + i * 1.0, FLOOR + i * 1.3, 3.5, 1.0, 0.25);
    // west wing: baggage and mail room, west-end offices
    paint("stucco") fbox(150, 4.75, FLOOR, 0.4, 30.5, 11);
    paint("trim") { fbox(110, 12, FLOOR, 5, 5, 0.3); fbox(110, 12, FLOOR, 0.4, 0.4, 4.5); }
    paint("doors") { for (i = [0 : 4]) fbox(118 + i * 6, 6 + (i % 2) * 2, FLOOR, 4, 3, 2.5 + (i % 3) * 0.7);
                     for (x = [120, 136]) { fbox(x, 28, FLOOR + 1, 8, 3.5, 0.4); fbox(x, 28, FLOOR, 0.4, 3.5, 1); }
                     fbox(156, 8, FLOOR, 5, 3, 2.6); fbox(164, 20, FLOOR, 3, 8, 6); }
}
