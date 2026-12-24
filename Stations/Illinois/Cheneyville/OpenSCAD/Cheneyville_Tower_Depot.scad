// =====================================================================
//  MILWAUKEE ROAD - CHENEYVILLE, IL INTERLOCKING TOWER (CY)
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-23.
//  EVIDENCE: towns-and-nature.blogspot.com, 'Cheneyville, IL: junction tower', with photos by J. W. Barriger (1938) and J. Fuller (1969) (web)
//  ESTIMATE: every size, the window and door places, the rooms, the colours (no plan or colour photo found).
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 1;
// two-storey tower, 14 x 14 ft (ESTIMATE): ground floor relay / stove room, operator's room upstairs
blocks = [[0, 14, 0, 14, 22, 0.45, 0, 2.5, 0]];
wins   = [[4, 1, 3, 5, 14], [10, 1, 3, 5, 14], [4, 0, 3, 5, 14], [10, 0, 3, 5, 14],
          [4, 2, 3, 5, 14], [10, 2, 3, 5, 14], [4, 3, 3, 5, 14], [10, 3, 3, 5, 14],
          [7, 1, 2.4, 4, 4], [7, 3, 2.4, 4, 4]];
doors  = [[7, 0, 3, 7, 0]];
depot(blocks = blocks, wins = wins, doors = doors, chims = [[11, 11, 30]], plat = 0, main = 0,
      rooms = [[0, 14, 1]]);
// upstairs floor, outside stair and the lever frame (hand-drawn, ESTIMATE)
paint("doors") fbox(0.75, 0.75, 12.5, 12.5, 12.5, 0.5);
paint("trim") { fbox(14, 2, 0, 3, 1, 12.5); for (i = [0 : 11]) fbox(14, 2 + i * 0.9, i * 1.05, 3, 0.9, 0.15);
                fbox(14, 12.6, 12.4, 3.5, 3.5, 0.3); }
paint("doors") fbox(2.5, 9.5, 13, 9, 1.6, 3.2);                                        // lever frame cabinet
paint("trim") for (i = [0 : 13]) fbox(2.9 + i * 0.6, 10.1, 16.2, 0.12, 0.12, 1.6 + (i % 3) * 0.2);   // levers
paint("doors") fbox(3, 2, 13, 4, 2.5, 3);                                              // train sheet desk
