// =====================================================================
//  MILWAUKEE ROAD - TYNDALL, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Tyndall South Dakota depot, about 1920; also Flickr, album 'South Dakota Milwaukee Depots' (user 89330988@N04): Tyndall (the freight half, now a barn)
//  The photographs show: clipped-gable depot with a raised two-storey part over the office.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 24 x 24 + 22 x 24 + 28 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[0, 24, 0, 24, 12.5, 0.5, 5, 2.5, 0], [24, 22, 0, 24, 20, 0.45, 5, 2, 0], [46, 28, 0, 24, 12.5, 0.5, 5, 2.5, 0]];
wins   = [[7, 1, 2.8, 6, 3.9, 0], [29, 1, 2.8, 3.9, 14, 1], [41, 1, 2.8, 3.9, 14, 1], [55, 1, 2.8, 6, 3.9, 2], [17, 2, 2.8, 6, 3.9, 0], [12, 0, 2.8, 6, 3.9, 0], [35, 0, 2.8, 6, 3.9, 1], [35, 0, 2.8, 3.9, 14, 1]];
doors  = [[17, 1, 3.2, 7, 0, 0], [66, 1, 7, 8, 2, 2], [7, 2, 3.2, 7, 0, 0], [12, 3, 7, 8, 2, 2], [66, 0, 7, 8, 2, 2]];
bays   = [[35, 1, 9, 2.5, 1]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[33, 12, 28.4]],
      plat  = [-8, 90, 12, 0.6],
      main  = 1, rooms = [[0, 7.33, 0], [7.33, 7.33, 1], [14.67, 7.33, 0]]);
difference() { x_jroof(blocks[0]); fbox(blocks[1][0] + 0.02, -9, 0, blocks[1][1] - 0.04, 99, 99); }
x_eave(blocks[0], 2, 23);
x_roof(blocks[1], 1, 0, 3, [blocks[0], blocks[2]], true, true);
x_eave(blocks[1], 26, 45);
difference() { x_jroof(blocks[2]); fbox(blocks[1][0] + 0.02, -9, 0, blocks[1][1] - 0.04, 99, 99); }
x_eave(blocks[2], 48, 73);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[1], 12);
x_lid(blocks, bays);
