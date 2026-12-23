// =====================================================================
//  MILWAUKEE ROAD - HARLOWTON, MONTANA FREIGHT HOUSE (1907, era about 1917)
//  Rib Side Works, ST-17 (22 Dec 2026).  HAND-BUILT FIRST SHAPE on the shared builder.
//  KNOWN (NRHP 88001024): wood frame 30 x 140 ft; gable roof carried over a loading dock about
//   14 ft wide on the south (track) side; novelty siding, corner boards, enclosed soffits; dock of
//   3 x 12 planks on 8 x 8 posts; building on wooden piers about 5 ft above grade; three north
//   freight doors with 6-light transoms, several south freight doors; 6/6 windows; a covered
//   platform once ran about 200 ft east.
//  ESTIMATE: wall height, pitch, door and window places, colours (depot orange / maroon assumed),
//   office at the west end, interior fittings.  Switches DEPOT_INTERIOR, DEPOT_ROOF.
//  x along the track (x = 0 west end), y = 0 north (street) side, track +y.  SCALE 29 / 48 / 87.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BODY = "#C8843C"; COL_TRIM = "#5B2628"; COL_ROOF = "#6A5A4A";
FLOOR = 5;
PL = 18; RISE = 0.45;
BLKS = [[0, 140, 0, 30, PL, RISE, 5, 0, 0]];
WINS = [[4, 0, 2.5, 5, 3.5], [8, 2, 2.5, 5, 3.5], [22, 2, 2.5, 5, 3.5], [10, 1, 2.5, 5, 3.5]];
DOORS = [[40, 0, 8, 8, 2], [75, 0, 8, 8, 2], [110, 0, 8, 8, 2],
         [35, 1, 8, 8, 2], [65, 1, 8, 8, 2], [95, 1, 8, 8, 2], [125, 1, 8, 8, 2], [15, 3, 8, 8, 2]];
depot(blocks = BLKS, wins = WINS, doors = DOORS, rooms = [[0, 16, 1], [16, 124, 3]]);
// piers under the floor, dock and the long roof over it
paint("foundation") for (x = [0 : 10 : 140], y = [0, 15, 29]) fbox(x - 0.4, y, 0, 0.8, 0.8, 0.6);
paint("platform") fbox(-2, 30, FLOOR - 0.3, 144, 14, 0.3);
paint("trim") for (x = [0 : 10 : 140]) fbox(x - 0.33, 43, 0, 0.67, 0.67, FLOOR - 0.3);
if (DEPOT_ROOF) {
    paint("roof") {
        hull() { fbox(-1.5, -2, PL - 2 * RISE, 143, 0.4, 0.5); fbox(-1.5, 14.8, PL + 15 * RISE, 143, 0.4, 0.5); }
        hull() { fbox(-1.5, 14.8, PL + 15 * RISE, 143, 0.4, 0.5); fbox(-1.5, 45, PL - 15 * RISE, 143, 0.4, 0.5); }
    }
    paint("walls") for (x = [0, 139.5]) translate([ft(x), 0, ft(PL)]) rotate([90, 0, 90]) linear_extrude(ft(0.5))
        polygon([[0, 0], [ft(30), 0], [ft(15), ft(15 * RISE)]]);
    paint("trim") for (x = [0 : 10 : 140]) fbox(x - 0.33, 43, FLOOR - 0.3, 0.67, 0.67, PL - 15 * RISE - FLOOR + 1);
}
