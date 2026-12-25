// =====================================================================
//  MILWAUKEE ROAD - GREEN BAY, WIS. PASSENGER DEPOT (1898, AS BUILT, era about 1915-20)
//  Rib Side Works, ST-23 (big-station batch, 22 Dec 2026).  HAND-BUILT FIRST SHAPE on the shared builder.
//
//  KNOWN
//   - 400 S. Washington St; ready 21 Dec 1898; contractor Charles H. Rioch, builder Charles W. Ginderle Co.;
//     architect probably Charles S. Frost (NRHP 96000906, Rucker 1996; WHS AHI 2241).  Flemish Renaissance
//     Revival.  Passenger trains 1898-1938 and again from 30 Jun 1945; to the city 11 Jan 1957; offices since.
//   - NRHP: one-and-a-half-storey side-gabled building, stepped gable ends with stone-faced tops, gabled
//     entrance pavilion, hipped-roof baggage wing on the south; tan pressed brick on four courses of
//     rock-faced dolomite; round-arched windows about 6 ft tall, 8-over-1 sash with transoms; tall chimney
//     about 5 ft above the ridge; brick fireplace on the north wall of the waiting room (original), a
//     stationmaster's office with a fireplace; track-side platform canopy ("veranda") on cast-iron piers and
//     knee braces, hipped at the north end, from about 40 ft beyond the north end to 5 ft beyond the south
//     end; tracks on the west (river) side, Washington St on the east.
//   - Photos (Wikimedia, today): tan brick, gray stone base and trim, dark brown roof, oculus in the pavilion
//     gable, arched windows in brick surrounds with stone keystones.
//   - Employes' Magazine Nov 1916 (day baggageman, Green Bay passenger station), Apr 1918 (passenger station
//     platform settling, to be repaired).
//  ESTIMATE: every size (main block 75 x 30, wing 40 x 26, pavilion 14 x 4), heights (plate 15 ft), pitches,
//   opening places, stepped-gable step sizes, canopy width 12 ft, colours from today's photos (brick #C9A66B,
//   stone #A8A398), and the interior: general waiting room with the north-wall fireplace, ticket /
//   stationmaster's office with fireplace, women's waiting room, baggage and express in the south wing.
//  x along the track (x = 0 north end), y = 0 Washington St (town) side, track side +y.  SCALE 29 / 48 / 87.
//  Switches: DEPOT_INTERIOR (default true), DEPOT_ROOF (false = look in), CANOPY.
// =====================================================================
// Chimneys raised 24 Dec 2026 (Tom) to about 3 ft above the nearby roof: ESTIMATE, no drawing. They ended at or below the roof.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BRICK = "#C9A66B";      // tan pressed brick (photos)
COL_STONE = "#A8A398";
COL_ROOF  = "#4A3A30";      // dark brown shingles (photos)
CANOPY = true;
FLOOR = 2.0;
BLKS = [[0, 75, 0, 30, 15, 0.75, 1, 1.5, 2],          // main block, side-gabled (gable ends N and S)
        [75, 40, 2, 26, 12, 0.6, 0, 1.5, 2],          // south baggage wing, hipped
        [38, 14, -3.5, 4.25, 15, 0.75, 2, 1, 2]];     // entrance pavilion on Washington St, gable to the street
WINS = [[6, 0, 3.5, 6, 5], [12, 0, 3.5, 6, 5], [18, 0, 3.5, 6, 5], [26, 0, 3.5, 6, 5],
        [56, 0, 3.5, 6, 5], [63, 0, 3.5, 6, 5], [70, 0, 3.5, 6, 5],
        [6, 1, 3.5, 6, 5], [12, 1, 3.5, 6, 5], [18, 1, 3.5, 6, 5], [26, 1, 3.5, 6, 5], [42, 1, 3.5, 6, 5],
        [56, 1, 3.5, 6, 5], [63, 1, 3.5, 6, 5], [70, 1, 3.5, 6, 5],
        [9, 2, 3.5, 7, 5], [21, 2, 3.5, 7, 5], [15, 2, 3, 4, 17],
        [82, 0, 4, 5, 5, 1], [94, 0, 4, 5, 5, 1], [110, 0, 4, 5, 5, 1],
        [15, 3, 4, 5, 5, 1], [8, 3, 4, 5, 5, 1]];
DOORS = [[42.5, 0, 6, 9, 1, 2],             // main entrance through the pavilion
         [34, 1, 5, 8.5, 1],                 // track-side doors to the waiting room
         [48, 1, 4, 8.5, 0],
         [88, 1, 7, 8.5, 1, 1], [102, 1, 7, 8.5, 1, 1],   // baggage doors, track side
         [102, 0, 6, 8, 1, 1]];              // wagon door, street side
CHIMS = [[3, 15, 30], [74.5, 15, 30]];
ROOMS = [[0, 32, 0], [32, 13, 1], [45, 30, 4]];
depot(blocks = BLKS, wins = WINS, doors = DOORS, chims = CHIMS, plat = [-40, 160, 12, 0.5], rooms = ROOMS);

// stone base (four courses of rock-faced dolomite) and stone trim
paint("stone") {
    for (b = BLKS) difference() { fbox(b[0] - 0.2, b[2] - 0.2, 0, b[1] + 0.4, b[3] + 0.4, 3);
                                  fbox(b[0] + 0.3, b[2] + 0.3, -0.1, b[1] - 0.6, b[3] - 0.6, 3.2); }
}
// stepped parapet gables over both ends of the main block (stone-faced tops)
module stepped(x) {
    paint("brick") for (i = [0 : 4]) fbox(x, i * 3, 15, 1, 30 - 6 * i, 11.25 - i * 2.25 + (i == 4 ? 1 : 0));
    paint("stone") for (i = [0 : 4]) fbox(x - 0.1, i * 3, 15 + 11.25 - i * 2.25, 1.2, 30 - 6 * i, 0.4);
}
if (DEPOT_ROOF) { stepped(-0.5); stepped(74.5); }
// pavilion gable: oculus and finial (photos)
if (DEPOT_ROOF) {
    paint("stone") translate([ft(45), ft(-3.6), ft(20)]) rotate([90, 0, 0]) difference() { cylinder(r = ft(1.6), h = ft(0.2), $fn = 24); translate([0, 0, -1]) cylinder(r = ft(1.1), h = ft(1), $fn = 24); }
    paint("glass") translate([ft(45), ft(-3.5), ft(20)]) rotate([90, 0, 0]) cylinder(r = ft(1.1), h = ft(0.1), $fn = 24);
    paint("stone") fbox(44.5, -3.9, 20.7, 1, 1, 3);      // finial set down on the gable (24 Dec 2026; was 25.5, in the air)
}
// track-side veranda: hipped canopy on cast-iron posts, 40 ft past the north end to 5 ft past the south wing
if (CANOPY) {
    paint("trim") for (x = [-38 : 12 : 118]) { fbox(x, 41, 0.5, 0.6, 0.6, 10);
        translate([ft(x + 0.3), ft(41.3), ft(8)]) rotate([45, 0, 0]) fbox(0, -0.15, 0, 0.3, 0.3, 2.6); }
    if (DEPOT_ROOF) paint("roof") hull() { fbox(-40, 30, 10.5, 160, 13, 0.3); fbox(-34, 30, 12.5, 154, 4, 0.3); }
    if (DEPOT_ROOF) paint("trim") fbox(-40, 42.6, 9.8, 160, 0.4, 0.7);
}
if (DEPOT_INTERIOR) {
    hi = 15 - FLOOR - 0.4;
    paint("brick") { fbox(0.8, 12, FLOOR, 2, 6, 5); fbox(0.8, 13.5, FLOOR + 5, 1.2, 3, hi - 5); }    // north-wall fireplace
    paint("stone") fbox(0.8, 11.6, FLOOR + 5, 2.4, 6.8, 0.4);                                         // mantel
    paint("brick") fbox(43.5, 0.8, FLOOR, 2.4, 2, 5);                                                  // office fireplace
    // baggage wing (x 75-115): cart, trunks, scale, express counter
    paint("doors") { fbox(85, 16, FLOOR + 1, 7, 3, 0.4); fbox(85, 16, FLOOR, 0.4, 3, 1);
                     for (i = [0 : 5]) fbox(95 + (i % 3) * 4, 4 + floor(i / 3) * 3.5, FLOOR, 3, 2.5, 2 + (i % 2)); fbox(77, 3, FLOOR, 1.5, 12, 3.4); }
    paint("trim") fbox(108, 12, FLOOR, 4, 5, 0.3);
    // wall between the main block and the wing (the hollowing leaves it; add a doorway look)
}
