// =====================================================================
//  MILWAUKEE ROAD - MUSSELSHELL, MT DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-25.
//  EVIDENCE: MPL MilwRoad 7673-7675 - Musselshell, Montana Log Depot drawings B-537, B-538, 1909 (company, catalogue only); MPL MilwRoad 8811 - Musselshell, MT Log Depot, about 1909 (company photograph, catalogue only); Milwaukee Road public timetables, station indexes 1910, 1943, 1953 (company); Wikipedia - Musselshell, Montana (web); Southeast Montana - Musselshell (web)
//  ESTIMATE: every size, the window and door places, the bay, the rooms, the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: LOG walls - dark brown logs (ESTIMATE, from the drawing title only; no colour photograph)
COL_BODY = "#6B4F36";
DEPOT_LAP = false;
GABLE_OUT = 2;
blocks = [[0, 40, 0, 22, 12.5, 0.6, 1, 2.5, 0]];   // ESTIMATE
wins   = [[6.6, 0, 2.8, 5.5, 3.5], [6.6, 1, 2.8, 5.5, 3.5], [11.0, 2, 2.8, 5.5, 3.5], [16.0, 0, 2.8, 5.5, 3.5]];
doors  = [[2.8, 1, 3.2, 7, 0], [2.8, 0, 3.2, 7, 0], [30.0, 1, 6, 8, 2], [30.0, 0, 6, 8, 2]];
bays   = [[16.0, 1, 8, 3]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[12.8, 11.0, 21.6]],
      plat  = [-6, 52, 10, 0.6],
      main  = 0, rooms = [[0, 12, 0], [12, 8, 1], [20, 20, 3]]);   // rooms ESTIMATE
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
// log corner ends (crossed logs) - ESTIMATE until drawings B-537/B-538 are studied
paint("walls") for (cx = [blocks[0][0], blocks[0][0] + blocks[0][1]], cy = [blocks[0][2], blocks[0][2] + blocks[0][3]], k = [0 : 11])
  translate([ft(cx), ft(cy), ft(FLOOR + 0.45 + k * 0.9)]) { rotate([0, 90, 0]) cylinder(d = ft(0.85), h = ft(2.4), center = true, $fn = 12); rotate([90, 0, 0]) cylinder(d = ft(0.85), h = ft(2.4), center = true, $fn = 12); }
