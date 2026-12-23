// =====================================================================
//  MILWAUKEE ROAD - MILES CITY, MONTANA PASSENGER STATION (1908, AS BUILT) - REV 2 22 Dec 2026
//  Rib Side Works, ST-16 (big-station batch, 22 Dec 2026).  HAND-BUILT FIRST SHAPE on the shared
//  builder - not cut into print sections, not in the generator (make_depots.py CUSTOM).
//
//  KNOWN
//   - Company plan: C.M.&St.P.Ry. Engineering Dept., "Passenger Station, Miles City, Mont., built in
//     1908", Album of Depot Plans sheet 89 (MPL 6260 - private, in copyright, MODELLING ONLY):
//     passenger building 136 ft x 32 ft - general waiting room 34 ft, lobby 24 ft, smoking room
//     34 ft 4 in, lunch room / kitchen / pantry 43 ft 8 in; agent's office 11 ft 4 in x 21 ft 8 in
//     on the lobby; vestibule on the other side; open pavilion 24 ft; baggage and express building
//     62 x 24 ft.  Hip roofs (slate, tile ridges); a taller hip over the waiting room and lobby with
//     a pedimented portico on both long sides.
//   - MPL 7670 Miles City passenger depot drawings (sheets B384-B392, B435-B456, B475-B477, not
//     seen): brick, about 1909, architect J. A. Lindstrand; given to the city in 1955, later a
//     college; stands (MPL catalogue).
//   - Photo 2013 (web): dark red-brown brick on a raised base, big green-shingled hip roof, cream
//     pedimented portico with an arched door, deep eaves on brackets.
//   - REV 2 (Research Library pass): the same plan reprinted in The Milwaukee Railroader (Research
//     Library, private - modelling only) confirms sheet 89 and reads clearly: general waiting room
//     29'8" x 33'6", agent's office 11'4" x 21'8" (bay on the track side), smoking room 20'10" x 29',
//     lunch room 26'8" x 37'6" with a long counter and stools, pantry and kitchen; and on the town
//     side a vestibule between two toilet rooms in a projection about 22 ft wide - added here.
//  ESTIMATE: wall heights (12 ft, 15 ft under the tall hip), pitches, eaves, the side the office
//   faces (track side here), every window and door, chimneys, colours (brick #5C3A2E, cream
//   trim #E2D6B8, slate roof #4B4E52), and the fittings: benches, stoves, agent's desk and
//   counter, oval lunch counter with stools, kitchen range, baggage carts and express shelves.
//  Builder: ../../../_common/rsw_depot.scad (x along the track, x = 0 west end; y = 0 town side,
//  track +y, feet).  SCALE 29 G, 48 O, 87 HO.  Switches DEPOT_INTERIOR (default true), DEPOT_ROOF.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BRICK = "#5C3A2E"; COL_TRIM = "#E2D6B8"; COL_ROOF = "#4B4E52"; COL_SASH = "#3B2A22";
FLOOR = 2.5;
PL = 13;
// passenger building: walls and rooms in one block, roofs drawn below (kind 5)
BLKS = [[0, 136, 0, 32, PL, 0.7, 5, 0, 2],
        [37, 22, 32, 4, PL, 0.7, 5, 0, 2],      // agent's office projection, track side (sheet 89)
        [38, 22, -6, 6.75, PL - 2, 0.7, 5, 0, 2]];   // vestibule + two toilet rooms, town side (plan)
WINS = [for (x = [5, 12, 22, 29]) [x, 1, 3.5, 7, 4], for (x = [5, 12, 22, 29]) [x, 0, 3.5, 7, 4],
        for (x = [63, 70, 80, 87]) [x, 1, 3.5, 7, 4], for (x = [63, 70, 80, 87]) [x, 0, 3.5, 7, 4],
        for (x = [97, 104, 112]) [x, 1, 3.5, 7, 4], for (x = [97, 106, 126, 132]) [x, 0, 3.5, 7, 4],
        [42, 1, 3.5, 7, 4, 1], [54, 1, 3.5, 7, 4, 1], [41.5, 0, 2, 2.5, 6, 2], [56.5, 0, 2, 2.5, 6, 2], [6, 2, 3.5, 7, 4], [16, 2, 3.5, 7, 4], [26, 2, 3.5, 7, 4], [10, 3, 3, 6, 5]];
DOORS = [[49, 0, 5, 8.5, 1, 2], [33, 1, 5, 9, 1], [61, 1, 5, 9, 1], [120, 1, 3.5, 8, 0], [22, 3, 3.5, 8, 0]];
ROOMS = [[0, 34, 0], [34, 24, 0], [58, 34.3, 0], [92.3, 27.7, 6], [120, 16, 6]];   // waiting, lobby, smoking, lunch, kitchen / pantry
depot(blocks = BLKS, wins = WINS, doors = DOORS, chims = [[46, 16, 26], [100, 12, 22], [128, 16, 22]], plat = [-20, 270, 16, 0.4], rooms = ROOMS);
// baggage and express building beyond the 24 ft pavilion (sheet 89)
depot(blocks = [[160, 62, 4, 24, 12, 0.6, 0, 4, 2]], wins = [[166, 0, 3, 6, 4, 0], [216, 0, 3, 6, 4, 0]],
      doors = [[170, 1, 7, 9, 1, 0], [190, 1, 7, 9, 1, 0], [210, 1, 7, 9, 1, 0], [180, 0, 7, 9, 1, 0], [205, 0, 7, 9, 1, 0]],
      rooms = [[0, 31, 2], [31, 31, 2]]);
pavilion([136, 24, 4, 24, 12, 0.6, 0, 4, 2, 2]);
// roofs (sheet 89): tall hip over waiting room + lobby, lower hip over smoking + lunch room, pediments on the lobby
module pediment(x, y, s) paint("trim") {   // s = +1 track, -1 town
    translate([ft(x - 11), ft(y), ft(PL)]) rotate([90, 0, 0]) translate([0, 0, s > 0 ? -ft(0.6) : 0]) linear_extrude(ft(0.6)) polygon([[0, 0], [ft(22), 0], [ft(11), ft(7)]]);
    for (dx = [-9.5, -3, 3, 9.5]) translate([ft(x + dx), ft(y + s * 0.3), 0]) cylinder(r = ft(0.8), h = ft(PL), $fn = 16);
}
if (DEPOT_ROOF) {
    roof(0, 58, 0, 32, PL + 2, 0.8, 0, 5);
    roof(58, 78, 0, 32, PL, 0.6, 0, 4);
    paint("brick") fbox(0, 0, PL - 0.5, 58, 32, 2.5);
    pediment(48, 36.6, 1); pediment(47, -5.1, -1);
}
// brackets under the eaves (photo)
paint("trim") for (x = [3 : 8 : 133], y = [-1, 32.2]) fbox(x, y, PL - 3, 0.5, 0.8, 2.6);
// toilet rooms either side of the vestibule (plan): main wall closed behind them, partitions, fixtures
if (DEPOT_INTERIOR) {
    paint("brick") { fbox(38.75, 0, FLOOR, 6.25, 0.75, PL - FLOOR - 0.4); fbox(53, 0, FLOOR, 6.25, 0.75, PL - FLOOR - 0.4); }
    paint("stucco") { fbox(45, -5.25, FLOOR, 0.4, 5.25, PL - 2 - FLOOR - 0.4); fbox(52.6, -5.25, FLOOR, 0.4, 5.25, PL - 2 - FLOOR - 0.4); }
    paint("trim") for (x = [40.5, 54.5]) { fbox(x, -4.5, FLOOR, 2, 1.6, 1.4); fbox(x + 2.5, -4.5, FLOOR, 1.5, 1.2, 2.6); }   // closet and basin
}
// interior extras (ESTIMATE): agent's desk in the office, oval lunch counter with stools, range
if (DEPOT_INTERIOR) {
    paint("doors") { fbox(40, 32.5, FLOOR, 6, 2.5, 2.6); fbox(50, 31.2, FLOOR, 7, 1.2, 3.4);
        hull() { translate([ft(98), ft(16), ft(FLOOR)]) cylinder(r = ft(3), h = ft(3.3), $fn = 24);
                 translate([ft(114), ft(16), ft(FLOOR)]) cylinder(r = ft(3), h = ft(3.3), $fn = 24); } }
    paint("trim") { for (a = [0 : 20 : 340]) translate([ft(106 + 11 * cos(a)), ft(16 + 5.5 * sin(a)), ft(FLOOR)]) cylinder(r = ft(0.6), h = ft(2.6), $fn = 10);
                    fbox(124, 2, FLOOR, 5, 3, 3); }
}
