// =====================================================================
//  MILWAUKEE ROAD - SIOUX FALLS, S.D. FREIGHT HOUSE (1894) - STANDS
//  Rib Side Works, ST-07 (15 Dec 2026).  HAND-BUILT FIRST SHAPE on the shared builder.
//  KNOWN: 1894, entirely Sioux Falls quartzite, one storey; facades of recessed rectangular panels
//   holding the windows and doors; low-pitched gable roof carried out along the east (track) side
//   as a canopy over the freight dock; stepped gable ends, each step capped by a flat projecting
//   stone (NRHP Old Courthouse and Warehouse Historic District, 1981, site 17, 400 N. Phillips).
//   Footprint about 158 x 40 ft with the offices at the south (400) end (Sanborn-Perris Aug 1896,
//   sheet 5).  Vacant from 1980; Startup Sioux Falls coworking and events since 2022.
//  ESTIMATE: wall height, roof pitch, canopy width 10 ft, number and spacing of door and window
//   panels, office length 20 ft, colours (quartzite pink-red, dark gray trim, dark roof), interior.
//  x along the track (x = 0 the south / office end), y = 0 the Phillips Ave (town) side, track +y.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_STONE = "#A8746A";
FLOOR = 4;                       // freight-car floor height dock (ESTIMATE)
L = 158; W = 40; PL = 16; RISE = 0.25; CAN = 10;
BLKS = [[0, L, 0, W, PL, RISE, 5, 0, 3]];
// recessed panels: doors and windows alternate along both sides (ESTIMATE spacing)
DOORS = concat([for (x = [30 : 16 : L - 10]) [x, 1, 8, 9, 2]], [for (x = [38 : 32 : L - 10]) [x, 0, 8, 9, 2]],
               [[10, 0, 4, 8, 0], [10, 1, 4, 8, 0]]);
WINS  = concat([[5, 0, 3.5, 7, 6], [15, 0, 3.5, 7, 6], [5, 1, 3.5, 6, 6], [15, 1, 3.5, 6, 6],
                [10, 2, 3.5, 7, 6], [30, 2, 3.5, 7, 6]],
               [for (x = [54 : 32 : L - 10]) [x, 0, 3.5, 5, 8]]);
ROOMS = [[0, 20, 6], [20, L - 20, 3]];          // freight office (store fittings), freight room
depot(blocks = BLKS, wins = WINS, doors = DOORS, rooms = ROOMS);

// low gable roof, ridge along x, carried over the track-side dock as a canopy
if (DEPOT_ROOF) {
    paint("roof") for (s = [0, 1]) hull() {
        fbox(-1, s ? W + CAN : -1.5, s ? PL - RISE * CAN - 1 : PL, L + 2, 0.1, 0.6);
        fbox(-1, W / 2 - 0.05, PL + RISE * W / 2, L + 2, 0.1, 0.6);
    }
    for (x = [0, L - 1.5]) paint("stone")                         // stepped gable parapets with flat caps
        for (k = [0 : 3]) {
            fbox(x, k * 2.5, PL, 1.5, W - k * 5, 1.2 * (k + 1));
            fbox(x - 0.3, k * 2.5 - 0.3, PL + 1.2 * (k + 1), 2.1, 2.8, 0.4);
            fbox(x - 0.3, W - k * 2.5 - 2.5, PL + 1.2 * (k + 1), 2.1, 2.8, 0.4);
        }
}
paint("platform") fbox(-10, W, 0, L + 20, CAN, FLOOR - 0.2);   // freight dock along the track side
paint("trim") for (x = [4 : 16 : L]) fbox(x, W + CAN - 1, FLOOR - 0.2, 0.8, 0.8, PL - RISE * CAN - FLOOR - 0.6);  // canopy posts (ESTIMATE)
paint("platform") fbox(-10, -6, 0, L + 20, 6, FLOOR - 0.2);    // wagon dock on the street side (ESTIMATE)
