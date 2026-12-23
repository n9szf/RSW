// =====================================================================
//  MILWAUKEE ROAD - CHIPPEWA FALLS, WIS. PASSENGER STATION (1901)
//  Rib Side Works, 10 Dec 2026 (rev 2); rev 3 22 Dec 2026 (details sheet + 1910 postcards:
//  colours, round gable windows, brick pavilion piers).  HAND-BUILT from the full drawing -
//  not cut into print sections.  Not in the generator.
//  BUILDING GONE: WHS survey (1984) lists the Omaha freight house as the only depot left in
//  Chippewa Falls; the Milwaukee line is abandoned.  Demolition date not found.
//  SOURCES (in copyright, private reference - Research Library / RSW / Stations / Wisconsin /
//   Chippewa Falls / MPL drawings 1901):
//   - Drawing A-1077 / 16-746-1 "Plan of Passenger Station, Chippewa Falls, Wis.", Bridge &
//     Building Dept., Chicago, Aug 30 1901, J. U. Nettenstrom architect, C. F. Loweth engineer:
//     River St. elevation, track side, end elevation, section, plan (MPL 7747).
//   - Details sheet A-1089 / 16-746-2, Sept 5 1901 (MPL 7748), read 22 Dec: round gable
//     window ringed in brick with four stone keys in a cross; bargeboards with cut-out
//     triangles on the main and small gables; carved outlookers under the eaves; slate roof;
//     River St. wall: 3 ft sill, 7 ft 6 window, 14 ft 6 floor to plate in the general
//     waiting room.  Its buff and red pressed brick is the fireplace inside, not the walls.
//   - Album Sheet No. 36 (the same depot, reduced).
//   - Postcards 1907 and 1910, two hand-tinted (cvmca.info; reference / Station photos web /
//     Chippewa Falls): dark red brick, blue-gray slate roofs, dark trim, pavilion hip roof on
//     square brick piers, tall chimneys, brick platform.
//  KNOWN (from the drawing): 128 ft overall with the pavilion.  Baggage room 23 x 19 and
//   women's waiting room 19 x 19 in the west wing, general waiting room 38 x 26 in a taller
//   centre block (40 ft along the track), smoking room 19 x 19 in the east wing, lavatories in
//   the corners on the River St. side, office 14 x 12 in a bay to the track, open pavilion
//   24 ft at the smoking-room end.  BRICK VENEERED walls with stone belts, sills and caps;
//   SLATE roofs, galvanized-iron ridges; the centre block has a steep gable roof with gable
//   ends (round stone-framed window in each) and a gabled wall dormer with a fan window on
//   both long sides; wings under hip roofs; deep eaves, carried on posts as a canopy along the
//   track; coursed rubble stone foundation standing high on the River St. side (the ground
//   falls away from the track); 36 x 40 two-light sash; brick platform 152 ft.
//  MEASURED from the track-side elevation (128 ft = 1010 px on a 2000 px copy, about +/- 0.5 ft):
//   eaves 11.8, wing ridges about 18.6, centre ridge 29.5, dormer apex 25.3 ft above the
//   platform; window heads about 10 ft.
//  ESTIMATE: wing and centre widths (20 ft 6 and 27 ft, from the plan), canopy depth 8 ft and
//   post spacing, office bay 16 x 7 ft, the stone basement 7 ft deep on the River St. side,
//   window positions to about +/- 1 ft, roof slopes, exact shades (from tinted postcards,
//   not true colour), the pavilion pier size (2 ft square); floor 0.8 ft above the platform.
//   Bargeboard cut-outs and carved outlookers are not modelled yet.
//  Shared builder ../../../_common/rsw_depot.scad (y = 0 town / River St. side, track side +y,
//  feet).  x from the west (baggage) end; mirrored so the track side reads like the drawing.
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// colours from the 1910 hand-tinted postcards (rev 3)
COL_BRICK = "#843A2B";
COL_ROOF = "#5F676D";
COL_TRIM = "#4A3A30";
FLOOR = 0.8;
WAIN  = 2.2;
L = 128;  EAVE = 11.8;  OV = 3.0;
RW = 0.51;  RC = 1.07;  RG = 1.06;
TY = 28.5;                                     // track-side wall line
WL = [0,  44, 8,   20.5, EAVE + OV * RW, RW, 0, OV, 2];   // west wing (baggage, women's)
CB = [44, 40, 1.5, 27,   EAVE + OV * RC, RC, 1, OV, 2];   // centre block, gable ends
WR = [84, 20, 8,   20.5, EAVE + OV * RW, RW, 0, OV, 2];   // east wing (smoking)
DM = [56.5, 15, 0.8, 28.4, 16.3 + 1.0 * RG, RG, 2, 1.0, 2];   // wall dormers, both sides
L1 = [31.5, 12.5, 1.5, 6.6, 10.6, 0.5, 0, 1.0, 2];       // lavatory corners, River St. side
L2 = [84, 12.5, 1.5, 6.6, 10.6, 0.5, 0, 1.0, 2];
BLKS = [WL, CB, WR, DM, L1, L2];
PAVS = [[104, 24, 4, 32, EAVE + 2.0 * RW, RW, 0, 2.0, 2, 2]];
W36 = [3.0, 6.7, 3.3];
function w(x, side, b) = [x, side, W36[0], W36[1], W36[2], b];
WINS = [
    // track side (x read off the drawing)
    w(11.4, 1, 0), w(21.5, 1, 0), w(33, 1, 0), w(41, 1, 0),
    w(47, 1, 1), w(50, 1, 1), w(78.6, 1, 1), w(82.4, 1, 1),
    w(86.8, 1, 2), w(90.6, 1, 2), w(97, 1, 2),
    // River St. side
    w(100.6, 0, 2), w(92.1, 0, 2), w(80.8, 0, 1), w(75, 0, 1), w(59.4, 0, 1), w(53.5, 0, 1),
    w(42.2, 0, 4), w(33.7, 0, 4), w(22.5, 0, 0), w(12, 0, 0),
    // fan / lunette windows in the dormers
    [64, 1, 5.0, 2.3, 18.0, 3], [64, 0, 5.0, 2.3, 18.0, 3],
    // ends
    w(15, 2, 0), w(23, 2, 0), w(14, 3, 2), w(22, 3, 2)
];
DOORS = [
    [15.8, 1, 4.5, 7.5, 1, 0],      // baggage room, track side (double)
    [37.0, 1, 3.0, 7.5, 0, 0],      // women's waiting room
    [53.5, 1, 3.0, 7.5, 0, 1],      // general waiting room, track side
    [74.1, 1, 3.0, 7.5, 0, 1],
    [93.8, 1, 3.0, 7.5, 0, 2],      // smoking room
    [67.3, 0, 4.0, 8.0, 1, 1]       // River St. entrance (steps)
];
BAYS = [[64, 1, 16, 7, 1]];
CHIMS = [[48, 14, 31.5], [82, 14, 31.5]];

// stone basement, exposed on the River St. side where the ground falls away
module basement() paint("stone") {
    fbox(-0.3, 7.7, -7, 104.6, 21.1, 7.5);
    fbox(43.7, 1.2, -7, 40.6, 27.6, 7.5);
    fbox(31.2, 1.2, -7, 13, 7, 7.5);  fbox(83.7, 1.2, -7, 13, 7, 7.5);
}
// stone belt at the sills and the water table (brick walls get no wood belt from the builder)
module stone_belts() paint("stone") for (b = [WL, CB, WR, L1, L2]) {
    fbox(b[0] - 0.15, b[2] - 0.15, FLOOR + 2.4, b[1] + 0.3, b[3] + 0.3, 0.35);
    fbox(b[0] - 0.2, b[2] - 0.2, 0.2, b[1] + 0.4, b[3] + 0.4, 0.5);
}
// round windows in the centre block's gable ends: brick ring with four stone keys in a cross
// (details sheet A-1089; the cross shows on the 1910 postcards)
module rose_windows() for (x = [44 - 0.05, 84 + 0.05]) translate([ft(x), ft(1.5 + 13.5), ft(21.5)]) rotate([0, 90, 0]) {
    paint("brick") difference() { cylinder(r = ft(2.2), h = ft(0.6), center = true, $fn = 32); cylinder(r = ft(1.6), h = ft(1), center = true, $fn = 32); }
    paint("stone") for (a = [0, 90, 180, 270]) rotate([0, 0, a]) translate([ft(1.4), -ft(0.35), -ft(0.4)]) cube([ft(1.6), ft(0.7), ft(0.8)]);
    paint("glass") cylinder(r = ft(1.6), h = ft(0.5), center = true, $fn = 32);
}
// pavilion roof on square brick piers (1910 postcards; size ESTIMATE)
module pavilion_piers() paint("brick") for (x = [105, 127], y = [5, 35]) fbox(x - 1, y - 1, 0, 2, 2, EAVE - 0.6);
// track-side canopy: the deep eave carried on posts (8 ft out), wings and centre
module canopy() {
    paint("roof") hull() { fbox(-1, TY, EAVE + 1.6, 105, 0.1, 0.4); fbox(-1, TY + 8, EAVE - 0.2, 105, 0.1, 0.4); }
    paint("trim") { fbox(-1, TY + 7.6, EAVE - 1.2, 105, 0.5, 1.0);
                    for (x = [0.5, 22, 44, 56, 72, 84, 103]) fbox(x - 0.5, TY + 7.1, 0, 1.0, 1.0, EAVE - 1.2); }
    paint("stone") for (x = [0.5, 22, 44, 56, 72, 84, 103]) fbox(x - 0.7, TY + 6.9, 0, 1.4, 1.4, 1.0);
}

translate([ft(L), 0, 0]) mirror([1, 0, 0]) {
    depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-24, L + 30, 16, 0.3]);
    basement();
    stone_belts();
    rose_windows();
    pavilion_piers();
    canopy();
}
