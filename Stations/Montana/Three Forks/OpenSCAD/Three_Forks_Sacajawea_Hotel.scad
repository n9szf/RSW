// =====================================================================
//  THREE FORKS, MONTANA - SACAJAWEA HOTEL (1910), across the street from the Milwaukee depot
//  Rib Side Works, ST-14 (22 Dec 2026).  HAND-BUILT FIRST SHAPE (simple) on the shared builder.
//  NOT a Milwaukee Road building: built by John Q. Adams, the Milwaukee Land Co. / railroad agent,
//  from the moved 1862 Madison House, with an 1910 lobby and 29 rooms; Colonial Revival front by
//  Bozeman architect Fred Willson; served Milwaukee passengers; NRHP 1980 (Wikipedia; hmdb 141722;
//  Montana Historic Landscape).  Two storeys with a long front porch on columns.
//  ESTIMATE: everything measured - 110 x 40 ft, plate 22 ft, hip roof, 10 ft porch; colours (white
//  walls, dark roof, as in recent photos); interior first floor only (lobby with desk, dining room,
//  kitchen) - the upper floor rooms are not drawn.
//  Switches: DEPOT_INTERIOR, DEPOT_ROOF.  y = 0 back, street (and depot) side +y.  SCALE 29 / 48 / 87.
// =====================================================================
// Chimneys raised 24 Dec 2026 (Tom) to about 3 ft above the nearby roof: ESTIMATE, no drawing. They ended at or below the roof.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BODY = "#EDEBE4"; COL_TRIM = "#3E4A3C";
FLOOR = 2.5;
BLKS = [[0, 110, 0, 40, 22, 0.45, 0, 2, 0]];
WINS = [for (x = [8 : 9 : 104]) [x, 1, 3, 6, 3.5], for (x = [8 : 9 : 104]) [x, 1, 3, 5.5, 14],
        for (x = [8 : 12 : 104]) [x, 0, 3, 6, 3.5], for (x = [8 : 12 : 104]) [x, 0, 3, 5.5, 14],
        for (y = [8, 20, 32]) [y, 2, 3, 6, 3.5], for (y = [8, 20, 32]) [y, 3, 3, 5.5, 14]];
DOORS = [[55, 1, 6, 8.5, 1], [20, 0, 3.5, 8, 0]];
depot(blocks = BLKS, wins = WINS, doors = DOORS, chims = [[30, 20, 34.5], [80, 20, 34.5]], rooms = [[0, 40, 0], [40, 30, 6], [70, 40, 6]]);
// long front porch on columns (photos)
paint("platform") fbox(-2, 40, 0, 114, 10, FLOOR);
paint("trim") for (x = [-1 : 8 : 112]) translate([ft(x), ft(49), ft(FLOOR)]) cylinder(r = ft(0.5), h = ft(9.5), $fn = 16);
if (DEPOT_ROOF) paint("roof") hull() { fbox(-3, 40, FLOOR + 9.5, 116, 11, 0.4); fbox(-3, 40, FLOOR + 11.5, 116, 1, 0.4); }
if (DEPOT_INTERIOR) paint("doors") { fbox(40, 26, FLOOR, 12, 2.5, 3.5);            // registration desk in the lobby
    for (x = [76 : 8 : 104], y = [10, 24]) fbox(x, y, FLOOR, 4, 4, 2.5); }         // dining tables
