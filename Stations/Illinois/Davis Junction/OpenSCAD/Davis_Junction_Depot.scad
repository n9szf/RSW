// =====================================================================
//  MILWAUKEE ROAD - DAVIS JUNCTION, IL DEPOT
//  Rib Side Works.  Redrawn 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: company drawing A-7529, "Passenger Depot at Davis Junction, Illinois", Chicago, 19 June 1906 (album sheet 61, MPL MilwRoad 6234),
//  compared with the Ritzman photographs of 1946 to 1967.
//  From the drawing: 146 ft over all, 61 ft 1 in deep; waiting room and office part 40 x 40 ft, lunch room and kitchen 42 x 24 ft, open pavilion
//  24 ft, baggage and express 40 x 20 ft, smoking room and toilets 24 x 21 ft at the back; hip roofs with 6 ft eaves; doors, windows and bays.
//  ESTIMATE: wall heights and roof slope (scaled off the small elevation), town-side openings, colours, inside partitions.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 back of the smoking room, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
BAY_UNDER_EAVE = true;
blocks = [[106, 40, 21, 40, 15.5, 0.4, 5, 6, 0], [64, 42, 33, 24, 15.5, 0.4, 5, 6, 0], [0, 40, 35, 20, 15.5, 0.4, 5, 6, 0], [118, 23, 0, 21.5, 15.5, 0.4, 5, 6, 0]];
WX = [[123, 0], [109, 0], [99, 1], [89, 1], [80, 1], [68, 1], [35, 2], [3.5, 2]];
wins   = concat([for (q = WX) [q[0], 1, 3, 6.4, 3.9, q[1]]],
                [for (x = [70, 82, 94]) [x, 0, 3, 6.4, 3.9, 1]], [for (x = [8, 32]) [x, 0, 3, 6.4, 3.9, 2]], [[129.5, 0, 3, 6.4, 3.9, 3], [111, 0, 3, 6.4, 3.9, 0]],
                [for (y = [27, 39]) [y, 3, 3, 6.4, 3.9, 0]], [for (y = [6, 15]) [y, 3, 3, 6.4, 3.9, 3]], [[10, 2, 3, 6.4, 3.9, 3], [45, 2, 3, 6.4, 3.9, 2], [27, 2, 3, 6.4, 3.9, 0]]);
doors  = [[129, 1, 3.4, 7.2, 0, 0], [116, 1, 5.6, 7.2, 1, 0], [94, 1, 3.4, 7.2, 0, 1], [74, 1, 3.4, 7.2, 0, 1], [25, 1, 5.6, 7.2, 1, 2], [16, 1, 5.6, 7.2, 1, 2], [33, 3, 5.6, 7.2, 1, 0]];
bays   = [[138, 1, 8, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[72, 46, 26.5]], plat = [-8, 162, 14, 0.6], main = 0, rooms = [[0, 21, 0], [21, 19, 1]]);
LOW = [0, 106, 33, 24, 15.5, 0.4, 5, 6, 0];                                                          // lunch room, pavilion and baggage under one roof
x_roof(LOW, 0, 6, 22, [blocks[0]]);
x_roof(blocks[0], 0, 6, 6);
if (DEPOT_ROOF) paint("roof") difference() { roof_solid(112, 35, -6, 50, 13.1, 0.4, 0); fbox(106.05, 21, 0, 39.9, 40, 15.5); }
if (DEPOT_ROOF) paint("trim") difference() { fbox(112, -6, 12.5, 35, 28, 0.6); fbox(118.3, 0.3, 0, 22.4, 99, 99); fbox(106, 21, 0, 40, 40, 99); }
paint("trim") { for (x = [40.2, 63.2 - 0.6], y = [35.2, 54.0]) fbox(x, y, 0.4, 0.8, 0.8, 12.4); for (y = [35.2, 54.2]) fbox(40, y, 11.6, 24, 0.6, 1.2); }   // open pavilion
paint("platform") { fbox(39.5, 35, 0, 25, 20.2, 0.58); fbox(0, 55.2, 0, 63.9, 5.8, 0.58); fbox(63.8, 57.2, 0, 42, 3.8, 0.58); }
x_band(blocks, wins, doors, concat(bays, []), 3.4);
