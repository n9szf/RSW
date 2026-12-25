// =====================================================================
//  MILWAUKEE ROAD - HARLOWTON, MONTANA PASSENGER DEPOT (1908, Standard Class A, era about 1917)
//  Rib Side Works, ST-17 (big-station batch, 22 Dec 2026).  HAND-BUILT FIRST SHAPE on the shared
//  builder - not cut into print sections, not in the generator (make_depots.py CUSTOM).
//
//  KNOWN (NRHP 88001024, Milwaukee Road Historic District, Harlowton, 1988):
//   - Erected 1908; one-storey wood frame on a concrete foundation, originally 24 x 165 ft
//     (24 x 188 after the 1944 hipped west-end addition for the yard master - NOT drawn here).
//   - Rooms: waiting room, dining room (the "Beanery"), baggage room, express room; coal boiler
//     in a concrete-lined basement.  1944: waiting room remodelled, new ticket office at the NW
//     corner, some 2/2 sash changed to 1/1, sliding door cut in the baggage room north wall.
//   - 4 in beveled lap siding above a 4 ft base of 1 x 4 vertical wainscot; 1 x 6 corner boards;
//     toothed frieze; steep gable roof, about 5 ft overhang on 6 x 6 knee braces, wood shingles;
//     a north dormer with three small fixed windows.
//   - Colours 1909 to the mid-1930s: ORANGE upper walls, MAROON wainscot and trim (used here);
//     late 1930s white / black; light and dark gray from about 1947.
//   - Harlowton Milwaukee Depot Museum calls it a 1908 "Standard Class A Passenger Station".
//  ESTIMATE: room order and lengths (waiting room at the west end), plate 12 ft, pitch 0.9 / ft,
//   every window and door place, chimney places, the exact orange and maroon shades, the shingle
//   colour, interior fittings (benches, stove, ticket counter, lunch counter with stools,
//   kitchen, baggage cart, express shelves).
//  Builder: ../../../_common/rsw_depot.scad (x along the track, x = 0 west end; y = 0 town / north
//  side, track side +y = south, feet).  SCALE 29 G, 48 O, 87 HO.
//  Switches: DEPOT_INTERIOR (default true), DEPOT_ROOF (false = look in).
// =====================================================================
// Chimneys raised 24 Dec 2026 (Tom) to about 3 ft above the nearby roof: ESTIMATE, no drawing. They ended at or below the roof.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BODY = "#C8843C";   // orange (NRHP 1909 - mid 1930s) - shade ESTIMATE
COL_TRIM = "#5B2628";   // maroon wainscot and trim - shade ESTIMATE
COL_ROOF = "#6A5A4A";   // wood shingles - ESTIMATE
FLOOR = 2;
PL = 12; RISE = 0.9; OV = 5;
BLKS = [[0, 165, 0, 24, PL, RISE, 1, OV, 0]];
WINS = [for (x = [5, 13, 21, 29]) [x, 1, 3, 6.5, 3.5], for (x = [8, 26]) [x, 0, 3, 6.5, 3.5],      // waiting room
        [41, 1, 3, 6.5, 3.5], [45, 0, 3, 6.5, 3.5],                                                  // agent
        for (x = [55, 62, 76, 83]) [x, 1, 3, 6.5, 3.5], for (x = [58, 72]) [x, 0, 3, 6.5, 3.5],    // lunch room, kitchen
        [104, 1, 3, 6.5, 3.5], [140, 1, 3, 6.5, 3.5], [100, 0, 3, 6.5, 3.5], [148, 0, 3, 6.5, 3.5],
        [8, 2, 3, 6.5, 3.5], [16, 2, 3, 6.5, 3.5], [12, 2, 2.5, 3, 11]];
DOORS = [[34, 1, 3.5, 8, 0], [17, 0, 3.5, 8, 0], [68, 1, 3.5, 8, 0], [88, 0, 3, 7.5, 0],
         [112, 1, 6, 8, 1], [130, 1, 6, 8, 1], [122, 0, 6, 8, 1], [156, 1, 6, 8, 1], [12, 3, 6, 8, 1]];
CHIMS = [[20, 12, 26.5], [70, 6, 26.5], [120, 12, 26.5]];
ROOMS = [[0, 36, 0], [36, 14, 1], [50, 30, 6], [80, 12, 6], [92, 42, 2], [134, 31, 2]];   // waiting, agent, dining, kitchen, baggage, express

depot(blocks = BLKS, wins = WINS, doors = DOORS, chims = CHIMS, plat = [-20, 205, 16, 0.4], rooms = ROOMS);

// maroon 4 ft vertical-board wainscot band and corner boards (NRHP)
paint("trim") difference() { union() {
    for (y = [-0.17, 24]) fbox(-0.17, y, 0.5, 165.34, 0.17, FLOOR + 3.5);
    for (x = [-0.17, 165]) fbox(x, -0.17, 0.5, 0.17, 24.34, FLOOR + 3.5); }
    for (s = [0 : 3]) ops_cut(BLKS[0], s, [for (o = wall_ops(0, s, WINS, DOORS, [], BLKS, 0)) [o[0], o[1], max(o[2], FLOOR), o[3]]]); }     // kept clear of the doors and windows (24 Dec 2026)
// north dormer with three small fixed windows (NRHP) - place ESTIMATE (over the agent / lunch room)
if (DEPOT_ROOF) {
    dx = 44; dw = 12; dz = PL + 1.5;
    paint("walls") fbox(dx, 4, dz - 1.5, dw, 0.6, 4.5);
    paint("roof") hull() { fbox(dx - 1, 3.4, dz + 3, dw + 2, 0.4, 0.4); fbox(dx - 1, 9, dz + 5.5, dw + 2, 0.4, 0.4); }
    paint("glass") for (i = [0 : 2]) fbox(dx + 1.5 + i * 3.4, 3.95, dz, 2.2, 0.08, 2);
}
// interior extras (ESTIMATE): Beanery counter and stools, kitchen range, express shelves
if (DEPOT_INTERIOR) {
    hi = PL - FLOOR - 0.4;
    paint("doors") { fbox(53, 12, FLOOR, 22, 2.2, 3.3); fbox(52.8, 11.8, FLOOR + 3.3, 22.4, 2.6, 0.15);
                     fbox(53, 1, FLOOR, 24, 1.6, 3); fbox(82, 1, FLOOR, 7, 3, 3); fbox(82, 20, FLOOR, 8, 2, 3);
                     for (x = [137 : 9 : 160]) fbox(x, 0.9, FLOOR, 7, 1.5, 7); }
    paint("trim") { for (x = [54 : 2.6 : 74]) translate([ft(x), ft(15.6), ft(FLOOR)]) cylinder(r = ft(0.6), h = ft(2.6), $fn = 12);
                    fbox(86, 8, FLOOR, 4, 3, 3); }
}
