// =====================================================================
//  MILWAUKEE ROAD - MASON CITY, IOWA DEPOT (about 1889; era about 1950 with the end canopy)
//  Rib Side Works, ST-20 (big-station batch, 22 Dec 2026).  HAND-BUILT FIRST SHAPE on the shared builder.
//
//  KNOWN
//   - Mason City: CM&StP reached it 1869-70; headquarters of the Iowa & Dakota Division (George W. Sanborn,
//     1870s) - 1883 History of Mason City.  Station built 1889 (trainweb.org Iowa depots list - web, to
//     confirm).  The depot stands (2014 photo; threatened with demolition since about 2018, moving it
//     discussed - Globe Gazette / KIMT headlines, articles not readable).
//   - Photo 2014 (Andre Wehrle, towns-and-nature blog): one-storey red brick with stone (or cast-stone)
//     quoins, sills and arches; hip roofs; a tall centre cross gable with a big round-arched (lunette)
//     window over three arched windows and a stone-trimmed gable with a finial; round-arched doorway; a
//     lower wing at the far end; an open hip-roofed canopy on posts at the near end.
//
//  ESTIMATE: every size (main block 100 x 32 ft, plate 14; centre gable 26 x 38 ft, plate 21; end wing
//   20 x 28 ft; canopy 44 x 32 ft), openings, rooms (baggage and express at the canopy end, ticket office,
//   general waiting room under the big gable, women's waiting room, lunch room / division offices at the
//   far end), colours (red brick #8E3B2C, buff stone #CDBF9F, dark roof, from the 2014 photo).
//  x along the track, y = 0 street side, track side +y.  SCALE 29 G, 48 O, 87 HO.
//  Switches: DEPOT_INTERIOR (default true), DEPOT_ROOF (false = look in).
// =====================================================================
// Chimneys raised 24 Dec 2026 (Tom) to about 3 ft above the nearby roof: ESTIMATE, no drawing. They ended at or below the roof.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BRICK = "#8E3B2C"; COL_STONE = "#CDBF9F";
FLOOR = 1.5;
BLKS = [[0, 100, 0, 32, 14, 0.6, 0, 2.5, 2],      // main block, hip roof
        [37, 26, -3, 38, 21, 0.75, 2, 2, 2],      // centre cross gable (waiting room)
        [100, 20, 2, 28, 12, 0.6, 0, 2, 2]];      // far end wing
PAVS = [[-44, 44, 0, 32, 11, 0.5, 0, 2, 4, 2]];   // open canopy on posts (2014 photo)
WINS = [[6, 1, 3.5, 7, 4], [14, 1, 3.5, 7, 4], [30, 1, 3.5, 7, 4], [70, 1, 3.5, 7, 4], [78, 1, 3.5, 7, 4], [88, 1, 3.5, 7, 4],
        [6, 0, 3.5, 7, 4], [22, 0, 3.5, 7, 4], [70, 0, 3.5, 7, 4], [80, 0, 3.5, 7, 4], [92, 0, 3.5, 7, 4],
        [43, 1, 4, 8, 4, 1], [50, 1, 4, 8, 4, 1], [57, 1, 4, 8, 4, 1], [50, 1, 14, 7, 12.5, 1],        // three arched + lunette
        [43, 0, 4, 8, 4, 1], [50, 0, 4, 8, 4, 1], [57, 0, 4, 8, 4, 1], [50, 0, 14, 7, 12.5, 1],
        [110, 1, 3.5, 6.5, 4, 2], [110, 0, 3.5, 6.5, 4, 2], [16, 3, 3.5, 6.5, 4, 2]];
DOORS = [[20, 1, 7, 9, 1], [33, 1, 4, 9, 0], [64.5, 1, 4, 9, 0], [32, 0, 4, 9, 0], [62, 0, 4, 9, 0], [16, 2, 7, 9, 1]];
ROOMS = [[0, 26, 2], [26, 11, 1], [37, 26, 0], [63, 14, 4], [77, 23, 6]];
CHIMS = [[30, 16, 27], [70, 16, 27], [110, 16, 24]];
depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, chims = CHIMS, plat = [-60, 200, 14, 0.5], rooms = ROOMS);

// ---- stone trim (photo): quoins on the cross gable, sill band, lunette arch, finial
paint("stone") {
    for (x = [37 - 0.3, 63 - 0.7], y = [-3.3, 34.3], z = [1 : 2.2 : 19]) fbox(x, y, z, 1, 1, 1.1);
    for (y = [-3.25, 35]) { fbox(36.8, y, FLOOR + 2.9, 26.4, 0.25, 0.5); }
    for (y = [-3.3, 35]) translate([ft(50), ft(y), ft(19.5)]) rotate([-90, 0, 0]) difference() {
        cylinder(r = ft(8), h = ft(0.3), $fn = 40); translate([0, 0, -1]) cylinder(r = ft(7), h = ft(1), $fn = 40); translate([-ft(9), 0, -1]) cube([ft(18), ft(9), ft(1)]); }
    if (DEPOT_ROOF) translate([ft(50), ft(35.2), ft(21 + 13 * 0.75)]) cylinder(r = ft(0.6), h = ft(3), $fn = 12);
}
// ---- waiting-room extras (ESTIMATE): tall ceiling under the gable, ticket window, wainscot benches already from the builder
if (DEPOT_INTERIOR) paint("doors") { fbox(78, 2, FLOOR, 5, 3, 2.6); fbox(86, 2, FLOOR, 5, 3, 2.6); fbox(78, 25, FLOOR, 18, 2.2, 3.4); }
