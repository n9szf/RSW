// =====================================================================
//  MILWAUKEE ROAD - EAST DES MOINES, IOWA PASSENGER STATION (album sheet 68, drawing D-547, 30 June 1900)
//  Rib Side Works, ST-12 (big-station batch, 22 Dec 2026).  HAND-BUILT FIRST SHAPE on the shared builder.
//
//  KNOWN (1919 Album of Depot Plans sheet 68 = MPL MilwRoad 6240, C.M.&St.P. Ry. B&B Dept, Chicago,
//  June 30, 1900, drawing D-547; PRIVATE - in copyright, modelling only):
//   - 118 ft overall: baggage room 20 ft (narrower block, about 18 ft 6 in x 15 ft 10 in inside),
//     boiler room and coal room, smoking room (about 19 ft 10 in square), ticket office 16 ft in a
//     centre bay that projects on both sides (men's and women's toilets on the town side), general
//     waiting room (27 ft 4 in x 19 ft 10 in), open pavilion 28 ft at the far end.
//   - Brick walls with a stone band; hipped roofs; a cross gable over the ticket bay with a round-arched
//     window and a small cupola; two chimneys.
//  NOT KNOWN: whether it was built to this sheet and where it stood; the Milwaukee also co-owned the
//   Des Moines Union Railway and used Des Moines Union Station (1899-1959, Cherry St; Wikipedia) - TDQ.
//  ESTIMATE: widths (main 22 ft, bay 27 ft), heights (plate 13 ft), pitch, every opening, colours
//   (red-brown brick #8E4A36 as drawn brick, trim dark gray, dark roof), interior fittings.
//  x = 0 at the baggage end; y = 0 town side, track side +y.  SCALE 29 G, 48 O, 87 HO.
//  Switches: DEPOT_INTERIOR (default true), DEPOT_ROOF (false = look in).
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 1.5;
BLKS = [[20, 70, 0, 22, 13, 0.6, 0, 3, 2],          // main: boiler / coal, smoking, ticket, general waiting
        [0, 20.5, 1.5, 19, 11, 0.6, 0, 2.5, 2],     // baggage room, narrower and lower
        [46, 16, -2.5, 27, 14, 0.8, 2, 2.5, 2]];    // ticket bay, cross gable, projects both sides
PAVS = [[90, 28, 0, 22, 12, 0.6, 0, 2.5, 3, 2]];      // open pavilion, 3 x 2 posts (ESTIMATE)
WINS = [[27, 1, 3, 6.5, 4], [34, 1, 3, 6.5, 4], [70, 1, 3, 6.5, 4], [78, 1, 3, 6.5, 4],
        [54, 1, 6, 7, 3.5, 2], [54, 0, 3, 4, 6, 2],
        [30, 0, 3, 6.5, 4], [38, 0, 3, 6.5, 4], [68, 0, 3, 6.5, 4], [80, 0, 3, 6.5, 4],
        [8, 1, 3, 6, 4, 1], [8, 2, 3, 6, 4, 1], [11, 3, 3, 6.5, 4]];
DOORS = [[42, 1, 3.5, 8, 0], [64, 1, 3.5, 8, 0], [15, 1, 6, 8, 1, 1], [15, 0, 6, 8, 1, 1], [42, 0, 3.5, 8, 0], [88, 1, 3.5, 8, 0]];
CHIMS = [[22, 11, 21.5], [88.5, 11, 21.5]];
ROOMS = [[0, 6, 6], [6, 20, 0], [26, 16, 1], [42, 28, 0]];
depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, chims = CHIMS, plat = [-10, 140, 14, 0.5], rooms = ROOMS);

// small cupola on the cross gable (track elevation) and the stone band
if (DEPOT_ROOF) {
    paint("trim") fbox(52.5, 9.5, 14 + 13.5 * 0.8 - 1, 3, 3, 3.5);
    paint("roof") translate([ft(54), ft(11), ft(14 + 13.5 * 0.8 + 2.5)]) cylinder(r1 = ft(2.4), r2 = 0, h = ft(3), $fn = 4);
}
paint("stone") { fbox(20, -0.1, 5.4, 70, 22.2, 0.5); fbox(0, 1.4, 5.4, 20.5, 19.2, 0.5); }
// interior extras: toilets in the town side of the bay; baggage room cart and scale
if (DEPOT_INTERIOR) {
    paint("stucco") { fbox(46.2, -1.9, FLOOR, 15.6, 0.3, 10); fbox(53.9, -1.9, FLOOR, 0.3, 2.6, 10); }
    paint("trim") fbox(2, 4, FLOOR, 4, 5, 0.3);
    paint("doors") { fbox(8, 12, FLOOR + 1, 7, 3, 0.4); for (i = [0 : 2]) fbox(3 + i * 4, 3, FLOOR, 3, 2.5, 2 + i * 0.6); }
}
