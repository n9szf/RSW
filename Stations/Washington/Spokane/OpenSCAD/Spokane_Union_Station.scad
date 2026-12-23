// =====================================================================
//  SPOKANE, WASH. UNION STATION (1914, OWR&N / UP and Milwaukee Road) - era 1914-20
//  Rib Side Works, ST-18 (big-station batch, 22 Dec 2026).  HAND-BUILT FIRST SHAPE on the shared builder.
//  (The Milwaukee's east freight house and office are a separate model by another chat:
//   export/Stations/Washington/Spokane Freight House - not touched here.)
//
//  KNOWN
//   - Built 1913-14 by the Oregon-Washington Railroad & Navigation Co. (Union Pacific) with the C.M.&St.P.
//     (C.M.&P.S.) as a joint terminal on Front (Trent) Ave between Washington and Stevens; $500,000 union
//     depot, steel frame done by Mar 1914, concrete work and polished granite base course going on
//     (Employes' Magazine Mar 1914); tracks carried on elevated structure, the passenger station at the
//     track level, "elevated platform on freight house roof", tracks 24 ft above the street grade
//     (Magazine May 1914 pp 15-17); opened with a golden spike on 15 Sep 1914 (Magazine Oct 1914); Inter-State
//     lunch room in the new station (Nov 1914); union station elevator (May 1916).
//   - Spokane Historical / Spokesman-Review: four storeys, red brick and white stone, large arched windows,
//     terra cotta trim; steel skeleton encased in concrete; the waiting room on the second floor, reached by a
//     large staircase from the lobby, high beamed ceiling, chandeliers; 11 trains a day in the 1920s, 5 in
//     1953; torn down 1972-73 for Expo '74 (site now in Riverfront Park).
//   - Photo 1915 (Asahel Curtis 389, public domain): street side - granite ground storey with a canopy over
//     the entrances, brick upper storeys with tall arched second-storey windows between pilasters, a hipped
//     roof with a dormer, a one-storey stone wing at the east end, the elevated platform shed beyond the west
//     end.  Colour photo of the waiting room (Jerry Quinn): gray walls with a dark wainscot, white beamed
//     ceiling, tall arched windows down one side, benches with lamp standards, railing round the stair well.
//  ESTIMATE: every size (head house 200 x 70 ft, eaves 60 ft, wing 40 x 50 x 20 ft), window counts, roof
//   pitch, the elevated deck (60 ft wide, two tracks, two platforms with butterfly canopies), colours (brick
//   #7A3B2C, granite / terra cotta #C9C2B2), the rooms: ground floor lobby with the great stair, baggage
//   room, ticket office; second floor (track level) waiting room with benches, ticket counter, Inter-State
//   lunch room; upper floors offices (slabs only, left out when the roof is off).
//  x along Trent Ave and the tracks (x = 0 west end), y = 0 Trent Ave (street) side, tracks +y.
//  Switches: DEPOT_INTERIOR (default true), DEPOT_ROOF (false = look in), DECK (elevated tracks).
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BRICK = "#7A3B2C";      // red brick (Spokane Historical)
COL_STONE = "#C9C2B2";      // granite base / white stone and terra cotta
COL_ROOF  = "#4E4A46";
DECK = true;
FLOOR = 1;
TL = 24;                    // track level above the street (Magazine May 1914)
BLKS = [[0, 200, 0, 70, 60, 0.4, 0, 2, 2],          // head house, four storeys, hip roof
        [200, 40, 0, 50, 20, 0.2, 4, 0, 3]];       // one-storey granite wing at the east end (photo)
WINS = concat(
    [for (x = [14 : 16 : 186]) [x, 0, 7, 16, 26]],                 // tall arched second-storey (waiting room) windows
    [for (x = [14 : 16 : 186]) [x, 0, 4, 6, 44]],                  // third storey
    [for (x = [14 : 16 : 186]) [x, 0, 4, 5.5, 52]],                // fourth storey
    [for (x = [10 : 20 : 190]) [x, 0, 5, 9, 4]],                   // ground storey
    [for (x = [20 : 20 : 180]) [x, 1, 4, 6, 44]], [for (x = [20 : 20 : 180]) [x, 1, 4, 5.5, 52]],
    [[15, 2, 7, 16, 26], [35, 2, 7, 16, 26], [55, 2, 7, 16, 26], [20, 2, 4, 6, 44], [50, 2, 4, 6, 44]],
    [[210, 0, 6, 9, 4, 1], [230, 0, 6, 9, 4, 1], [25, 3, 6, 9, 4, 1]]);
DOORS = [[96, 0, 10, 11, 1], [116, 0, 10, 11, 1],                 // Trent Ave entrances to the lobby
         [70, 1, 8, 10, 1], [140, 1, 8, 10, 1],                   // second-floor doors onto the platforms (sill set below)
         [220, 0, 8, 9, 2, 1]];                                    // baggage, east wing
depot(blocks = BLKS, wins = WINS, doors = DOORS, chims = [[30, 35, 72]], rooms = [[0, 200, 6]]);

// granite ground storey facing, belt at the second floor, cornice (photo)
paint("stone") {
    difference() { fbox(-0.3, -0.3, 0, 200.6, 70.6, 22); fbox(0.2, 0.2, -1, 199.6, 69.6, 24);
                   for (x = [10 : 20 : 190]) fbox(x - 2.5, -1, 4, 5, 2, 9); fbox(91, -1, 1, 30, 2, 11); }
    for (z = [24, 41]) difference() { fbox(-0.5, -0.5, z, 201, 71, 1); fbox(0.1, 0.1, z - 1, 199.8, 69.8, 3); }
    difference() { fbox(-1.5, -1.5, 58, 203, 73, 2.5); fbox(0.1, 0.1, 57, 199.8, 69.8, 5); }
}
// pilasters between the arched windows
paint("brick") for (x = [6 : 16 : 198]) fbox(x - 1, -0.9, 22, 2, 0.9, 19);
// entrance canopy over the Trent Ave doors (photo)
paint("trim") { fbox(80, -12, 13, 52, 12, 0.6); for (x = [80, 131]) fbox(x, -0.4, 13, 0.6, 0.4, 0.6); }
// hip-roof dormer on the street side
if (DEPOT_ROOF) paint("brick") fbox(90, 4, 58, 20, 6, 12);

// elevated tracks: concrete deck on piers behind the station, platforms, butterfly canopies
if (DECK) {
    paint("foundation") { fbox(-150, 70, TL - 3, 500, 60, 3);
        for (x = [-145 : 25 : 345], y = [74, 124]) fbox(x, y, 0, 3, 3, TL - 3); }
    paint("platform") { fbox(-100, 76, TL, 400, 14, 1); fbox(-100, 112, TL, 400, 14, 1); }
    paint("trim") for (x = [-95 : 20 : 295], y = [83, 119]) fbox(x, y - 0.3, TL + 1, 0.6, 0.6, 11);
    if (DEPOT_ROOF) paint("roof") for (y = [83, 119]) hull() { fbox(-100, y - 7, TL + 13, 400, 14, 0.3); fbox(-100, y - 0.5, TL + 11.5, 400, 1, 0.3); }
    paint("trim") for (y = [97.5, 105.5]) for (s = [-2.35, 2.35]) fbox(-150, y + s - 0.15, TL, 500, 0.3, 0.6);    // two tracks
}

module tbench(x, y, l, back = 1) paint("doors") { fbox(x, y, TL, l, 1.5, 1.4); fbox(x, back ? y + 1.3 : y, TL, l, 0.2, 3); }
// ---- interior (ESTIMATE): lobby with the great stair, second-floor waiting room at track level
if (DEPOT_INTERIOR) {
    paint("stucco") difference() { fbox(0.75, 0.75, TL - 0.6, 198.5, 68.5, 0.6); fbox(99.3, 29.3, TL - 1, 13.4, 13.4, 2); }   // second floor slab, stair well
    // ground floor: baggage room (west), lobby with the stair, ticket office (east) - partitions to the second floor
    paint("stucco") for (x = [40, 160]) { fbox(x, 0.75, FLOOR, 0.4, 30, TL - FLOOR - 0.6); fbox(x, 37, FLOOR, 0.4, 32.25, TL - FLOOR - 0.6); }
    paint("doors") { fbox(5, 30, FLOOR + 1, 7, 3, 0.4); for (i = [0 : 7]) fbox(8 + (i % 4) * 7, 5 + floor(i / 4) * 40, FLOOR, 4, 3, 2.5);   // baggage
                     fbox(165, 30, FLOOR, 2.5, 20, 4); fbox(175, 60, FLOOR, 8, 3, 2.6); }                                                 // ticket office
    for (x = [55, 75, 125, 145]) { bench(x, 12, 12, 0); bench(x, 13.5, 12, 1); }                                                          // lobby
    paint("doors") for (i = [0 : 11]) fbox(100 + i * 1.0, 30, FLOOR + i * (TL - FLOOR) / 12, 1.0, 12, 0.4);   // great stair
    paint("trim") difference() { fbox(99, 29, TL, 14, 14, 3); fbox(99.3, 29.3, TL - 1, 13.4, 13.4, 5); }        // stair-well railing
    // waiting room: rows of benches with lamp standards (Quinn photo), ticket counter, Inter-State lunch counter
    for (x = [45 : 20 : 165]) if (x < 90 || x > 115) { tbench(x, 20, 14, 0); tbench(x, 21.5, 14, 1);
        paint("trim") translate([ft(x + 7), ft(22), ft(TL)]) cylinder(r = ft(0.2), h = ft(7), $fn = 8); }
    paint("doors") { fbox(160, 50, TL, 30, 2.5, 4); fbox(160, 52.5, TL, 0.5, 15, 4);          // ticket counter
                     fbox(10, 40, TL, 24, 2.5, 3.5); fbox(10, 62, TL, 24, 2, 3); }            // lunch counter, back bar
    paint("trim") for (x = [11 : 2.5 : 33]) translate([ft(x), ft(38.5), ft(TL)]) cylinder(r = ft(0.6), h = ft(2.6), $fn = 10);
    paint("stucco") fbox(40, 0.75, TL, 0.4, 68.5, 16);                                         // lunch-room wall
    if (DEPOT_ROOF) paint("stucco") fbox(0.75, 0.75, 42, 198.5, 68.5, 0.6);                    // upper floors (offices)
    if (DEPOT_ROOF) paint("stucco") fbox(0.75, 0.75, 50, 198.5, 68.5, 0.6);
}
