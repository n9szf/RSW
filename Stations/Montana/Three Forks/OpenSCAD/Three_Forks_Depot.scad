// =====================================================================
//  MILWAUKEE ROAD - THREE FORKS, MONTANA PASSENGER DEPOT (1908, era about 1935)
//  Rib Side Works, ST-14 (big-station batch, 22 Dec 2026).  HAND-BUILT FIRST SHAPE on the shared builder.
//
//  KNOWN
//   - The new town's lot sale was held in the "nearly completed Milwaukee depot" on 17 Sep 1908
//     (Three Forks Area Historical Society).  Division point moved here from Lombard in 1909 with a
//     roundhouse and repair shop; the railroad removed most of its facilities about five years
//     later (Sacajawea Hotel marker, hmdb 141722).  East end of the first electrified subdivision
//     (Three Forks - Deer Lodge, first electric runs Dec 1915 - Employes' Magazine Feb 1916);
//     Olympian stop with buses to the Gallatin Gateway Inn and Yellowstone (MPL photo, about 1935).
//   - Photo about 1935 (MPL MRB00308, private - modelling only): long low frame depot, deep eaves on
//     knee braces, light walls, brick platform, train-order signal.
//   - Photo about 2015 (web): still stands, now a bar and casino; one-storey frame, lap siding with
//     a belt, gable roof on black knee braces.  Across the street from the Sacajawea Hotel.
//  ESTIMATE: size 24 x 120 ft, plate 11 ft, pitch 0.55, eaves 5 ft, every opening, rooms (waiting
//   room, agent, baggage, express), colours (RSW default grays - no colour photo before today's
//   white / red), interior fittings.
//  Builder: ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track +y, feet).
//  SCALE 29 G, 48 O, 87 HO.  Switches: DEPOT_INTERIOR (default true), DEPOT_ROOF (false = look in).
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 1.5;
PL = 11; RISE = 0.55; OV = 5;
BLKS = [[0, 120, 0, 24, PL, RISE, 1, OV, 0]];
WINS = [for (x = [5, 12, 19, 26]) [x, 1, 3, 6.5, 3.5], for (x = [6, 24]) [x, 0, 3, 6.5, 3.5],
        [37, 1, 3, 6.5, 3.5], [42, 0, 3, 6.5, 3.5], [52, 0, 3, 6.5, 3.5],
        [90, 1, 3, 6.5, 3.5], [112, 0, 3, 6.5, 3.5], [8, 2, 3, 6.5, 3.5], [16, 2, 3, 6.5, 3.5], [12, 2, 2.5, 3, 10.5]];
DOORS = [[31, 1, 3.5, 8, 0], [15, 0, 3.5, 8, 0], [60, 1, 6, 8, 1], [75, 1, 6, 8, 1], [104, 1, 8, 8, 2], [80, 0, 8, 8, 2], [12, 3, 6, 8, 1]];
CHIMS = [[18, 12, 20], [40, 12, 20], [70, 12, 20]];
ROOMS = [[0, 34, 0], [34, 14, 1], [48, 12, 4], [60, 30, 2], [90, 30, 3]];   // waiting, agent, women's, baggage, express / freight
depot(blocks = BLKS, wins = WINS, doors = DOORS, chims = CHIMS, plat = [-20, 160, 16, 0.4], rooms = ROOMS);
paint("trim") { difference() { union() { for (y = [-0.17, 24]) fbox(-0.17, y, FLOOR + 3.4, 120.34, 0.17, 0.35); for (x = [-0.17, 120]) fbox(x, -0.17, FLOOR + 3.4, 0.17, 24.34, 0.35); }
                for (s = [0 : 3]) ops_cut(BLKS[0], s, wall_ops(0, s, WINS, DOORS, [], BLKS, 0)); }     // kept clear of the doors and windows (24 Dec 2026)
                translate([ft(36), ft(32), 0]) cylinder(r = ft(0.4), h = ft(24), $fn = 10); fbox(33, 31.9, 21.5, 6, 0.2, 0.8); }
