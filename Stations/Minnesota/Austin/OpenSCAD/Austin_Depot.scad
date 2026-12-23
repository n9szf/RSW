// =====================================================================
//  MILWAUKEE ROAD - AUSTIN, MINNESOTA DEPOT AND DEPOT HOTEL (era about 1914-18)
//  Rib Side Works, ST-25 (big-station batch, 22 Dec 2026).  HAND-BUILT FIRST SHAPE on the shared builder.
//
//  KNOWN
//   - Austin: railroad from Owatonna completed 14 Oct 1867 (Austin Daily Herald, 2017); division point
//     with shops and roundhouse (Employes' Magazine 1913-1919: Austin round house and shops, shops being
//     enlarged in 1913; "Depot Hotel" in 1914).  The 1896 map shows the depot as a DEPOT / HOTEL on
//     Railway Ave (now 10th St) (west2k.com, Mower County stations).  Replaced by a 1958 brick depot
//     (today the license bureau); last train 1983.
//   - Photos (postcards, west2k.com): three-storey brick Second Empire building - two storeys of brick
//     with round-arched windows and a tall mansard with arched dormers, a chimney at the gable end,
//     brick platform, a steel footbridge over the yard beside it.
//
//  ESTIMATE: build date (probably 1870s-80s), size 110 x 42 ft, storey heights 13 ft, mansard 11 ft,
//   every opening, the room order (women's and general waiting rooms, ticket office, hotel dining room,
//   baggage on the ground floor; hotel rooms upstairs along a corridor), colours (cream brick #D9CBA6
//   from the photos' light tone - could be painted; trim dark gray; dark roof), footbridge span and height.
//  x along the track, y = 0 street side, track side +y.  SCALE 29 G, 48 O, 87 HO.
//  Switches: DEPOT_INTERIOR (default true), DEPOT_ROOF (false = roof and upper floors off), BRIDGE.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BRICK = "#D9CBA6";      // light brick (postcards) - ESTIMATE
BRIDGE = true;
FLOOR = 1.5;
L = 110; W = 42; PL = 26; F2 = 14;
BLKS = [[0, L, 0, W, PL, 0.5, 5, 0, 2]];
WINS = concat([for (x = [6 : 9 : L - 4]) [x, 1, 3.5, 7.5, 3.5]], [for (x = [6 : 9 : L - 4]) [x, 0, 3.5, 7.5, 3.5]],
              [for (x = [6 : 9 : L - 4]) [x, 1, 3.5, 7, 16.5]], [for (x = [6 : 9 : L - 4]) [x, 0, 3.5, 7, 16.5]],
              [[10, 2, 3.5, 7.5, 3.5], [21, 2, 3.5, 7.5, 3.5], [32, 2, 3.5, 7.5, 3.5], [10, 2, 3.5, 7, 16.5], [21, 2, 3.5, 7, 16.5], [32, 2, 3.5, 7, 16.5],
               [10, 3, 3.5, 7, 16.5], [32, 3, 3.5, 7, 16.5]]);
DOORS = [[28.5, 1, 5, 9, 1], [55.5, 1, 4, 9, 0], [100, 1, 7, 9, 1], [33, 0, 5, 9, 1], [82, 0, 4, 9, 0], [21, 3, 6, 9, 1]];
ROOMS = [[0, 24, 4], [24, 30, 0], [54, 14, 1], [68, 26, 6], [94, 16, 2]];
CHIMS = [[3, 21, 42], [L - 3, 21, 42], [60, 21, 40]];
depot(blocks = BLKS, wins = WINS, doors = DOORS, chims = CHIMS, plat = [-30, 170, 16, 0.6], rooms = ROOMS);

// ---- mansard (photos): steep lower slope with arched dormers, flat deck
MS = 11; IN = 3.5;
if (DEPOT_ROOF) {
    paint("trim") difference() { fbox(-1, -1, PL - 0.2, L + 2, W + 2, 1.2); fbox(0.2, 0.2, PL - 0.5, L - 0.4, W - 0.4, 2); }   // cornice
    paint("roof") hull() { fbox(0, 0, PL + 1, L, W, 0.2); fbox(IN, IN, PL + MS, L - 2 * IN, W - 2 * IN, 0.4); }
    for (x = [6 : 13.5 : L - 4], s = [0, 1]) {                                 // dormers
        y0 = s ? W - IN - 0.5 : -0.5;
        paint("walls") fbox(x - 2.5, y0, PL + 1.5, 5, IN + 1, 7);
        paint("roof") translate([ft(x), ft(y0), ft(PL + 8.5)]) rotate([-90, 0, 0]) translate([0, 0, 0]) scale([1, 0.7, 1]) cylinder(r = ft(2.9), h = ft(IN + 1), $fn = 20);
        paint("glass") fbox(x - 1.5, s ? W + 0.45 : -0.6, PL + 3, 3, 0.1, 5);
    }
}
// ---- upper floors: second floor slab and hotel rooms along a centre corridor (ESTIMATE)
if (DEPOT_INTERIOR && DEPOT_ROOF) {
    paint("doors") difference() { fbox(0.75, 0.75, F2, L - 1.5, W - 1.5, 0.6); fbox(56, 18, F2 - 1, 10, 4, 3); }   // floor with stair hole
    paint("stucco") {
        for (x = [12 : 12 : L - 6]) { fbox(x, 0.75, F2 + 0.6, 0.4, 17.5, PL - F2 - 1); fbox(x, 23.75, F2 + 0.6, 0.4, 17.5, PL - F2 - 1); }
        fbox(0.75, 18, F2 + 0.6, L - 1.5, 0.4, PL - F2 - 1); fbox(0.75, 23.6, F2 + 0.6, L - 1.5, 0.4, PL - F2 - 1);
    }
    paint("doors") for (x = [2 : 12 : L - 10], y = [2, 33]) fbox(x + 2, y, F2 + 0.6, 6.5, 4.5, 2);   // beds
}
if (DEPOT_INTERIOR) paint("doors") {
    for (i = [0 : 7]) fbox(56, 18 + 0, FLOOR + i * 1.6, 3.5 + 0 * i, 4, 0.3);                  // stair (simplified)
    for (x = [71 : 7 : 88], y = [8, 26]) { fbox(x, y, FLOOR, 5, 5, 2.6); }                    // dining tables
}

// ---- footbridge over the yard (postcard), ESTIMATE span 180 ft at 22 ft
if (BRIDGE) paint("trim") {
    for (s = [0, 1]) { fbox(118, 20 + s * 8, 0, 3, 1, 26); fbox(118, 210 + s * 8, 0, 3, 1, 26); }
    fbox(117, 20, 22, 5, 199, 0.6);
    for (s = [0, 1]) { fbox(117, 20, 22.6 + s * 5.4, 0.4, 199, 0.4); fbox(121.6, 20, 22.6 + s * 5.4, 0.4, 199, 0.4); }
    for (y = [20 : 10 : 215], s = [0, 1]) fbox(s ? 121.6 : 117, y, 22.6, 0.4, 0.4, 5.4);
    for (i = [0 : 10]) fbox(117, 20 - 2 - i * 2, 22 - i * 2, 5, 2, 0.4);                       // stair down to the platform
}
