// =====================================================================
//  MILWAUKEE ROAD - KANSAS CITY FREIGHT HOUSE, 21st St and Baltimore Ave (about 1913-14), first shape
//  Rib Side Works, ST-21 (22 Dec 2026).  HAND-BUILT FIRST SHAPE on the shared builder.
//  KNOWN: Employes' Magazine May 1914 (photos "Baltimore Avenue Station Force, Kansas City" and
//   "Elevated Platform on Freight House Roof"); Feb 1915: the superintendent's office moved into the
//   21st and Baltimore Avenue freight station, second floor, just across the tracks from the new
//   Union Station; Oct 1913: merchandise handled in the "Bottoms" with Baltimore as a sub-station.
//   1969 Engineering Dept handbook (milwaukeeroadarchives.com): the Milwaukee freighthouse "formerly
//   in west Kansas City, Missouri" on jointly owned Milwaukee-KCS property; later a joint agency at
//   Henning Street.
//  ESTIMATE: everything - 300 x 45 ft one-storey brick freight house with a two-storey office end
//   60 x 45 ft, flat roofs, a railed loading platform on the roof (Magazine caption), track-side
//   and street doors, default colours.  Interior: freight floor (scale, crates, trucks), office
//   desks.  Switches: DEPOT_INTERIOR, DEPOT_ROOF.  SCALE 87 default (29 / 48 also work).
// =====================================================================
SCALE = 87;
include <../../../_common/rsw_depot.scad>
FLOOR = 4;   // dock-height floor
BLKS = [[60, 240, 0, 45, 18, 0, 4, 0, 2],      // freight house
        [0, 60, 0, 45, 30, 0, 4, 0, 2]];       // two-storey office end (superintendent upstairs)
WINS = concat([for (x = [8 : 13 : 55]) [x, 1, 4, 5, 6, 1]], [for (x = [8 : 13 : 55]) [x, 1, 4, 5, 18, 1]],
              [for (x = [8 : 13 : 55]) [x, 0, 4, 5, 18, 1]], [[15, 2, 4, 5, 6, 1], [30, 2, 4, 5, 6, 1]]);
DOORS = concat([for (x = [75 : 20 : 290]) [x, 1, 8, 9, 2]], [for (x = [85 : 20 : 290]) [x, 0, 8, 9, 2]], [[20, 0, 5, 8, 1, 1]]);
depot(blocks = BLKS, wins = WINS, doors = DOORS, plat = [60, 240, 10, 3.5], rooms = [[0, 240, 3]], main = 0);
paint("platform") fbox(60, -10, 0, 240, 10, 3.5);                      // street (team) dock
if (DEPOT_ROOF) paint("trim") {                                         // railed loading platform on the roof (May 1914)
    fbox(120, 5, 18.6, 120, 35, 0.3);
    for (x = [120 : 6 : 240]) for (y = [5, 39.7]) fbox(x, y, 18.9, 0.3, 0.3, 3.5);
    for (y = [5, 39.7]) fbox(120, y, 22.1, 120, 0.3, 0.3);
}
if (DEPOT_INTERIOR) paint("doors") {                                    // office end: desks
    for (i = [0 : 3]) fbox(6 + i * 12, 10, FLOOR, 5, 3, 2.6);
    fbox(4, 30, FLOOR, 50, 2, 3.4);                                     // public counter
}
