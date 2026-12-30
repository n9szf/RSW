// =====================================================================
//  MILWAUKEE ROAD - MITCHELL, S. DAK. FREIGHT HOUSE AND OFFICE (the first depot, first shape)
//  Rib Side Works, ST-26 (Tuesday big-station task, 29 Dec 2026).  HAND-BUILT FIRST SHAPE on the shared
//  builder, with a basic interior.  Not cut into print sections.
//  KNOWN: "The earlier Mitchell combination depot was used for many more years as a freight depot and office
//   building" (South Dakota's Railroads, SD SHPO).  Employes' Magazine 1915: the Mitchell freight office and
//   freight house had their own clerks (Apr, May, Jul 1915).  The first depot dates from the 1880s (the line
//   reached Mitchell about 1880; the roundhouse is of 1884).
//  ESTIMATE: EVERYTHING ELSE - frame combination depot 24 x 100 ft, plate 14 ft, gable roof along the track,
//   office end (west) with an agent's bay, freight room with sliding doors both sides, a raised freight
//   platform at the east end; company light gray body, dark gray trim (Tom's default); place in the yard.
//  x along the track, y = 0 town side, track +y.  Feet.  SCALE 29 G, 48 O, 87 HO.
//  Switches: DEPOT_INTERIOR (default true), DEPOT_ROOF (false = look in).
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 3.5;              // freight floor at wagon-bed height (ESTIMATE)
BLKS  = [[0, 100, 0, 24, 14, 0.5, 1, 2.5, 0]];
WINS  = [[6, 1, 3, 6, 4.5], [18, 1, 3, 6, 4.5], [6, 0, 3, 6, 4.5], [18, 0, 3, 6, 4.5], [8, 2, 3, 6, 4.5], [16, 2, 3, 6, 4.5]];
DOORS = [[23, 0, 4, 7.5, 0], [40, 1, 8, 8, 2], [62, 1, 8, 8, 2], [84, 1, 8, 8, 2], [40, 0, 8, 8, 2], [62, 0, 8, 8, 2], [84, 0, 8, 8, 2]];
BAYS  = [[12, 1, 8, 3]];
CHIMS = [[12, 12, 21]];
depot(blocks = BLKS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-5, 110, 10, FLOOR - 0.3],
      rooms = [[0, 26, 1], [26, 74, 3]]);
paint("platform") fbox(100, 0, 0, 16, 24, FLOOR - 0.3);           // end platform (ESTIMATE)
paint("platform") fbox(-5, -8, 0, 110, 8, FLOOR - 0.3);            // team-track side platform (ESTIMATE)
