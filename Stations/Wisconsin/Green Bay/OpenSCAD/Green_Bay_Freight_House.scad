// =====================================================================
//  MILWAUKEE ROAD - GREEN BAY, WIS. FREIGHT HOUSE (first shape, ESTIMATE)
//  Rib Side Works, ST-23 (22 Dec 2026).  HAND-BUILT FIRST SHAPE on the shared builder.
//  KNOWN: the NRHP nomination for the depot (Rucker 1996) places the switching yard and freight houses
//   south of the passenger depot on the east bank (removed; a new building 1994); the 1889 Alley Track ran
//   along Washington St.  ESTIMATE: everything - one-storey frame house 200 x 40 ft, office at the north end,
//   track-side and street-side doors, dock along the track side, colours (RSW default grays).
//  Interior: office (desk, counter), freight room with scale, crates, truck.  Switches DEPOT_INTERIOR, DEPOT_ROOF.
// =====================================================================
// Chimneys raised 24 Dec 2026 (Tom) to about 3 ft above the nearby roof: ESTIMATE, no drawing. They ended at or below the roof.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 4;   // dock-height floor
BLKS = [[0, 200, 0, 40, 18, 0.35, 1, 3, 0]];
WINS = [[5, 0, 3, 6, 6], [12, 0, 3, 6, 6], [5, 1, 3, 6, 6], [10, 2, 3, 6, 6], [30, 2, 3, 6, 6]];
DOORS = concat([for (x = [30 : 20 : 190]) [x, 1, 8, 9, 2]], [for (x = [40 : 30 : 190]) [x, 0, 8, 9, 2]], [[8, 0, 3.5, 8, 0]]);
depot(blocks = BLKS, wins = WINS, doors = DOORS, chims = [[8, 20, 28.5]], plat = [0, 200, 8, 4], rooms = [[0, 18, 1], [18, 182, 3]]);
paint("platform") fbox(-10, -8, 0, 220, 8, 4);    // street-side wagon dock
