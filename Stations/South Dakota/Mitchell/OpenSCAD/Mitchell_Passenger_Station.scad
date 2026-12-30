// =====================================================================
//  MILWAUKEE ROAD - MITCHELL, S. DAK. PASSENGER STATION (1908-09)
//  Rib Side Works, ST-26 (Tuesday big-station task, 29 Dec 2026).  HAND-BUILT FIRST SHAPE on the shared
//  builder ../../../_common/rsw_depot.scad, WITH INTERIOR.  Not cut into print sections.
//  (The nightly first shape of 11 Dec, Mitchell_Depot.scad, is left as it was; this file is drawn from the
//  company plan and replaces it if Tom agrees - TDQ.)
//
//  KNOWN (company plan - MPL MilwRoad 6279, "Passenger Station Mitchell So. Dak.", C.M.&St.P. Ry. Engineering
//  Department, sheet 108, Album of Depot Plans, "built in 1908"; private - in copyright, modelling only):
//   - one storey, 214 ft 6 in long overall, main body 28 ft 0 in wide; hip roof along the track
//   - from the west: express and baggage end 70 ft 6 in (express office 16 x 25, express room 15 ft 6 x 25,
//     baggage room 23 x 36 with a small office and scale, raised platform room); lunch-room pavilion 27 ft 8 in
//     (pantry, kitchen 15 x 20, dining tables) standing out 3 ft 0 in on the town side and 3 ft 6 in on the
//     track side, with a pediment; lunch room and smoking room 52 ft 4 in (oval lunch counter with stools;
//     smoking room 20 x 25); lobby pavilion 27 ft 8 in (vestibule between men's and women's toilets on the
//     town side; ticket office 11 ft 6 x 25 with a bay on the track side) under a tall arched pediment;
//     general waiting room 36 ft 2 in (25 x 36, four double benches)
//   - elevations: banded brick, cornice, pilastered pavilions, round-arched windows in the lobby pediment,
//     two chimneys by the kitchen, steps at the doors
//  KNOWN (state survey, web): Classical Revival, company architect J. U. Nettenstrom, "prominent pent entry
//   gable and modillioned cornice" (South Dakota's Railroads, SD SHPO).  NRHP district nomination: brick with
//   cut stone trim, brick pilasters with stone bases and caps, dentiled pediment, fanlight with keystone.
//  ESTIMATE: heights (read by eye off the elevations: eave about 15 ft, lobby pediment about 30 ft, lunch
//   pediment about 23 ft), roof pitch, every window and door place and size, floor height, chimney tops,
//   colours (brick and stone not known - builder brick with buff stone trim), platform, the plan rooms'
//   fittings (counter, stools, range, benches) as drawn small on the plan, ceilings.
//
//  Era: 1909 as built (the plan's own date; Tom can pick another - see README).
//  x along the track, x = 0 at the west end (express office); y = 0 the TOWN side (north, Main St and
//  downtown), track side +y (south).  Feet.  SCALE 29 G, 48 O, 87 HO.
//  Switches: INTERIOR (default true) - rooms and fittings; ROOF (default true) - false leaves off the roofs
//  and ceilings to look in.  (They set the builder's DEPOT_INTERIOR / DEPOT_ROOF.)
// =====================================================================
SCALE = 29;
INTERIOR = true;         // set before the include so the builder's switches below can follow them
ROOF = true;
include <../../../_common/rsw_depot.scad>
DEPOT_INTERIOR = INTERIOR;
DEPOT_ROOF = ROOF;

// colours - ESTIMATE (no colour photo held)
COL_STONE = "#CFC3A4";   // cut stone trim
COL_TRIM  = "#CFC3A4";   // cornice, sills (stone / painted to match - ESTIMATE)
COL_SASH  = "#4A3A2A";   // dark sash
COL_ROOF  = "#4E4A46";
COL_PLAT  = "#8E5A48";   // brick platform (ESTIMATE)
PAINTS = [["walls", COL_BODY], ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM],
          ["roof", COL_ROOF], ["glass", COL_GLASS], ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", COL_PLAT], ["chimney", COL_BRICK], ["sash", COL_SASH]];
BRK_WALLS = [];          // no brackets: a boxed modillioned cornice (drawn below)
FLOOR = 2.0;             // steps at the doors (ESTIMATE)

L  = 214.33;             // 70'6 + 27'8 + 52'4 + 27'8 + 36'2
W  = 28;
PL = 15.5;               // main wall plate (ESTIMATE from the elevation)
XL0 = 70.5;  XL1 = 98.17;    // lunch-room pavilion
XO0 = 150.83; XO1 = 178.5;   // lobby / ticket office pavilion

BLKS = [[0,   L,           0,  W,    PL,   0.75, 0, 2.5, 2],     // 0 main body, hip roof
        [XL0, XL1 - XL0,  -3,  34.5, 16.5, 0.50, 2, 2.0, 2],     // 1 lunch pavilion, pediment both sides
        [XO0, XO1 - XO0,  -3,  34.0, 20.5, 0.72, 2, 2.0, 2]];    // 2 lobby pavilion, tall pediment both sides

WS = 3.6; WH = 7.0; WSILL = 4.5;    // standard window (ESTIMATE)
WINS = concat(
    // town side (y = 0)
    [for (x = [8, 24, 40]) [x, 0, WS, WH - 2, WSILL + 2]],                     // high windows, express end
    [[77, 0, WS, WH, WSILL, 1], [91.5, 0, WS, WH, WSILL, 1]],                   // lunch pavilion
    [for (x = [104, 112, 120, 136, 144]) [x, 0, WS, WH, WSILL]],                // lunch room, smoking room
    [[154.5, 0, WS, WH, WSILL, 2], [174.8, 0, WS, WH, WSILL, 2]],               // toilets
    [for (x = [184, 190, 202, 208]) [x, 0, WS, WH, WSILL]],                     // general waiting room
    // track side (y = 28)
    [[31, 1, 3, 2, 10]],                                                        // small high light, express room
    [for (x = [76, 81.5, 87, 92.5]) [x, 1, WS, WH, WSILL, 1]],                  // lunch pavilion (four, as drawn)
    [for (x = [103, 116, 122, 133, 138, 147]) [x, 1, WS, WH, WSILL]],           // lunch room, smoking room
    [[154.6, 1, WS, WH, WSILL, 2], [174.7, 1, WS, WH, WSILL, 2]],               // lobby pavilion either side of the bay
    [for (x = [184, 193, 199, 205, 210]) [x, 1, WS, WH, WSILL]],                // general waiting room
    // ends
    [[8, 2, 3, 6, 5], [20, 2, 3, 6, 5], [10, 3, WS, WH, WSILL], [18, 3, WS, WH, WSILL]]);
DOORS = [[12, 1, 4, 8.5, 0], [12, 0, 4, 8.5, 0],                    // express office
         [24.5, 1, 8, 9.5, 2], [24.5, 0, 8, 9.5, 2],                // express room sliding doors
         [44, 1, 8, 9.5, 2], [44, 0, 8, 9.5, 2],                    // baggage room sliding doors
         [63.5, 1, 7, 9.5, 1], [63.5, 0, 7, 9.5, 1],                // raised platform room
         [84.3, 0, 4, 8.5, 0, 1],                                   // kitchen door (town side, under the pediment)
         [108.5, 1, 5, 9, 1], [141, 1, 5, 9, 1],                    // lunch room, smoking room (track side, with steps)
         [164.7, 0, 6, 10, 1, 2],                                   // main entrance, vestibule (town side, arched)
         [188, 1, 5, 9, 1]];                                        // general waiting room (track side)
BAYS  = [[164.7, 1, 12, 3.5, 2]];                                   // ticket office bay, track side of the lobby pavilion
CHIMS = [[78, 4, 29], [97, 14, 28]];                                // kitchen range and lunch room (as drawn)

depot(blocks = BLKS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-25, L + 50, 22, 0.6],
      rooms = [[0, 16.5, 1],          // express office
               [16.5, 16, 2],         // express room
               [32.5, 23.5, 2],       // baggage room
               [56, 14.5, 6],         // raised platform room
               [XL0, XL1 - XL0, 6],   // pantry, kitchen and dining (fitted below)
               [XL1, 32.33, 6],       // lunch room (counter below)
               [130.5, 20.33, 0],     // smoking room
               [XO0, XO1 - XO0, 6],   // lobby with the ticket office (fitted below)
               [XO1, L - XO1, 0]]);   // general waiting room

// ---- exterior trim: stone water table, belt course, modillioned cornice, pavilion pilasters, arched pediment
paint("stone") {
    for (y = [-0.15, W]) fbox(-0.15, y, 0, L + 0.3, 0.15, FLOOR + 0.6);                 // water table
    for (x = [-0.15, L]) fbox(x, -0.15, 0, 0.15, W + 0.3, FLOOR + 0.6);
    for (y = [-0.15, W]) fbox(-0.15, y, WSILL - 0.45, L + 0.3, 0.15, 0.35);           // sill course
}
paint("trim") {
    for (y = [-2.6, W + 2.1]) fbox(-2.6, y, PL - 1.9 - 0.6, L + 5.2, 0.5, 0.6);       // cornice band under the eave
    for (i = [0 : 2 : L]) for (y = [-1.2, W + 0.2]) fbox(i, y, PL - 1.9 - 0.95, 0.5, 1.0, 0.35);   // modillions
}
// pilasters with stone bases and caps at the pavilion corners (NRHP), both faces
module pilaster(x, y, h) { paint("brick") fbox(x - 0.9, y - 0.5, 0, 1.8, 1.0, h);
    paint("stone") { fbox(x - 1.1, y - 0.7, 0, 2.2, 1.4, FLOOR + 1); fbox(x - 1.1, y - 0.7, h - 1, 2.2, 1.4, 1); } }
for (p = [[XL0, 16.5], [XL1, 16.5], [XO0, 20.5], [XO1, 20.5]]) for (y = [-3.3, 31.3 + (p[1] > 18 ? -0.5 : 0)]) {
    pilaster(p[0] + (p[0] < 120 ? (p[0] == XL0 ? 0.9 : -0.9) : (p[0] == XO0 ? 0.9 : -0.9)), y, p[1] - 0.3); }
// arched fanlight and keystone over the main (town-side) entrance, and arched lights in the lobby pediments
module arch_ring(x, y, z, r, t) translate([ft(x), ft(y), ft(z)]) rotate([90, 0, 0]) difference() {
    cylinder(r = ft(r), h = ft(0.3), center = true, $fn = 32); cylinder(r = ft(r - t), h = ft(1), center = true, $fn = 32);
    translate([-ft(r + 1), -ft(2 * r + 2), -ft(1)]) cube([ft(2 * r + 2), ft(2 * r + 2), ft(2)]); }
paint("stone") { arch_ring(164.7, -3.15, FLOOR + 10.4, 3.6, 0.6); fbox(164.2, -3.35, FLOOR + 13.4, 1.0, 0.4, 1.2); }   // fanlight ring, keystone
paint("glass") translate([ft(164.7), ft(-3.05), ft(FLOOR + 10.4)]) rotate([90, 0, 0])
    difference() { cylinder(r = ft(3), h = ft(0.08), center = true, $fn = 32); translate([-ft(4), -ft(8), -ft(1)]) cube([ft(8), ft(8), ft(2)]); }
for (y = [-3.15, 31.15]) { paint("stone") arch_ring(164.7, y, 22.5, 4.2, 0.6);
    paint("glass") translate([ft(164.7), ft(y), ft(22.5)]) rotate([90, 0, 0]) difference() {
        cylinder(r = ft(3.6), h = ft(0.08), center = true, $fn = 32); translate([-ft(5), -ft(9), -ft(1)]) cube([ft(10), ft(9), ft(2)]); } }

// ---- interior fittings from the plan (rooms the builder does not know) - sizes ESTIMATE
if (INTERIOR) {
    hi = PL - FLOOR - 0.4;
    // baggage room: small office in the town-side corner (plan), scale by the raised platform room
    paint("stucco") { fbox(34, 0.75, FLOOR, 0.3, 8, 8); fbox(34, 8.5, FLOOR, 8, 0.3, 8); }
    paint("trim") fbox(51, 9, FLOOR, 4, 6, 0.3);
    // raised platform room: a loading deck the height of a wagon bed (ESTIMATE)
    paint("doors") fbox(57, 1, FLOOR, 12.5, 26, 1.6);
    // lunch pavilion: pantry (west), kitchen 15 x 20 (town side), dining tables (track side)
    paint("stucco") { fbox(76, -2.25, FLOOR, 0.3, 17, hi); fbox(76, 14.75, FLOOR, 16, 0.3, hi); fbox(91.7, -2.25, FLOOR, 0.3, 17, hi);
        fbox(76, 6, FLOOR + 7.5, 0.3, 3.5, hi - 7.5); }                                       // doorway head pantry - kitchen
    paint("trim")  { fbox(80, -2.1, FLOOR, 6, 3, 3); fbox(82, -1.5, FLOOR + 3, 1.2, 1.2, hi - 3); }   // range and flue
    paint("doors") { fbox(82, 5, FLOOR, 6, 3, 3); fbox(71.5, -2, FLOOR, 4, 1.5, 7); fbox(71.5, 8, FLOOR, 4, 1.5, 7);   // work table, pantry shelves
        for (x = [74, 82], y = [18, 24]) { fbox(x, y, FLOOR, 4, 3, 2.5);                       // dining tables with chairs
            for (s = [-1.5, 3]) fbox(x + 0.8, y + s, FLOOR, 1.2, 1.2, 1.5); for (s = [-1.4, 4.2]) fbox(x + s, y + 0.9, FLOOR, 1.2, 1.2, 1.5); } }
    // lunch room: oval lunch counter with stools around it and a back counter in the middle (plan)
    paint("doors") difference() { fbox(102, 7, FLOOR, 26, 13, 3.5); fbox(103.8, 8.8, FLOOR - 1, 22.4, 9.4, 6); }
    paint("doors") fbox(106, 12, FLOOR, 18, 2.5, 3);                                           // back counter, urns
    paint("trim")  for (x = [108, 113, 118]) translate([ft(x), ft(13.2), ft(FLOOR + 3)]) cylinder(r = ft(0.7), h = ft(2), $fn = 12);   // coffee urns
    paint("trim")  for (x = [103 : 2.2 : 127]) for (y = [5.6, 21.4]) translate([ft(x), ft(y), ft(FLOOR)]) cylinder(r = ft(0.6), h = ft(2.4), $fn = 10);   // stools
    paint("trim")  for (y = [9, 12.5, 16]) for (x = [100.6, 129.4]) translate([ft(x), ft(y), ft(FLOOR)]) cylinder(r = ft(0.6), h = ft(2.4), $fn = 10);
    // lobby pavilion: vestibule between the men's and women's toilets (town side), ticket office 11 ft 6 x 25 (track side)
    paint("stucco") {
        for (x = [158, 171]) fbox(x, -2.25, FLOOR, 0.3, 8.25, hi);                            // toilet walls
        fbox(151.6, 6, FLOOR, 6.4, 0.3, hi); fbox(171.3, 6, FLOOR, 6.4, 0.3, hi);               // toilet fronts
        difference() { fbox(152.5, 16.5, FLOOR, 25.5, 0.3, hi);                                 // ticket office front
            for (x = [158, 165, 172]) fbox(x - 1.2, 16, FLOOR + 3.6, 2.4, 1.3, 2.6);           // three ticket windows
            fbox(176, 16, FLOOR, 3, 1.3, 7.2); }                                                // office door
        fbox(152.5, 16.5, FLOOR, 0.3, 14, hi); fbox(177.7, 16.5, FLOOR, 0.3, 14, hi);
    }
    paint("trim") for (x = [153, 176]) fbox(x, 0, FLOOR, 2, 1.5, 2.6);                         // closets (toilets) - ESTIMATE
    paint("doors") {
        fbox(153.5, 16.9, FLOOR, 23.5, 2.2, 3.4);                                              // ticket counter inside the windows
        fbox(160.5, 25, FLOOR, 8.5, 2.5, 2.6);                                                 // agent's desk at the bay
        fbox(154, 28, FLOOR, 4, 2, 6.5);                                                       // ticket case
        fbox(153, 20, FLOOR, 2, 6, 4);                                                         // telegraph table
    }
    paint("trim") fbox(173.5, 27, FLOOR, 2.5, 2.5, 3.5);                                       // safe
    bench(160, 8, 10, 0);                                                                      // lobby bench
}
