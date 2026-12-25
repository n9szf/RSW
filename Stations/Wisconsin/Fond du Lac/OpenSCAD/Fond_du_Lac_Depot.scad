// =====================================================================
//  MILWAUKEE ROAD - FOND DU LAC, WIS. PASSENGER DEPOT (1898)
//  Rib Side Works.  REV 2, 24 Dec 2026, redrawn from the sheet (rev 1, a plain hip block, is in Notes).
//  Source: Album sheet 132, "24 x 60 pass. depot as built at Fond du Lac", Nov 1898 (J. U. Nettenstrom, Onward Bates); MPL MilwRoad 6303.
//  Hand-built: outline of the plan with _common/depot_plan.scad.  SHAPE MODEL - not cut into print sections.
//  KNOWN (written on the sheet): 24 x 60 ft; women's waiting 16 ft 6 x 22, office 12 x 15 with bay, men's waiting 17 x 22, baggage 11 x 22;
//   brick veneer, stone base, sills and lintels, painted shingle roof, brick chimney with a stone cap.
//  SCALED off the sheet: soffit 12.4 ft, ridge 29, eaves 7.7 ft, roof curve, turret over the bay, dormers, openings, braces, cresting.
//  ESTIMATE: the town side (no elevation; windows from the plan, its dormer taken the same as the end ones and centred), all colours, furniture sizes, platform.
//  x along the track, y = 0 town side, track side +y, feet.  The women's room is on the LEFT seen from the track, as drawn.
//  DEPOT_ROOF = false to look in.  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_plan.scad>
FLOOR = 1.2;  FREIGHT_DOOR = "panel";
L = 60;  W = 24;  SOF = 12.4;  OV = 7.7;
BX = 24;  BH = 6.4;  BF = 3.5;  BD = 3.2;                                  // bay: centre, half width, half of the front, depth
//      0        1       2       3        4                5                     6                   7            
P  = [[0, 0], [L, 0], [L, W], [BX + BH, W], [BX + BF, W + BD], [BX - BF, W + BD], [BX - BH, W], [0, W]];
P1 = [[0, 0], [L, 0], [L, W], [0, W]];
T1 = [[BX + BH, W / 2], [BX + BH, W], [BX + BF, W + BD], [BX - BF, W + BD], [BX - BH, W], [BX - BH, W / 2]];       // turret over the bay
Q  = [[0, 12.9], [2, 14.2], [3, 14.5], [7.6, 17], [13.6, 22.6], [19.65, 29]];
QT = [[0, 21.6], [3.4, 23], [6.6, 25.7], [9.1, 28.8]];
QD = [[0, 21.4], [1.6, 22.2], [4.6, 25.4]];
WS = 4.1;  WH = 6.8;
// town side, wall 0, by x from the women's end
O = [[0, 9.7, "w", 2.8, WH, WS], [0, 21.7, "w", 2.2, 3.6, 7.3], [0, 26, "w", 2.2, 3.6, 7.3], [0, 34.9, "w", 2.8, WH, WS], [0, 43, "w", 2.8, WH, WS], [0, 51.2, "d", 4.6, 7.9, 2]];
// track side listed by x from the women's end; wall 6 runs from the bay to x = 0, wall 2 from x = 60 to the bay
function tr(x, r) = x < BX ? concat([6, BX - BH - x], r) : concat([2, L - x], r);
OP = concat(O, [tr(5.8, ["w", 2.8, WH, WS]), tr(13.3, ["d", 2.9, 7.6, 0]), tr(35, ["d", 2.9, 7.6, 0]), tr(43, ["w", 2.8, WH, WS]), tr(50.8, ["d", 4.6, 7.9, 2])],
     [[4, -1, "w", 2.9, WH, WS], [3, -1, "w", 1.9, WH, WS], [5, -1, "w", 1.9, WH, WS]],                               // bay
     [for (e = [1, 7], y = [6.9, 17.6]) [e, e == 1 ? y : W - y, "w", 2.8, WH, WS]]);                                   // ends
// small dormer standing over a wall: drawn looking out along +y, its front in the wall plane
module dormer(back) if (DEPOT_ROOF) { D = [[3.05, -back], [3.05, 0], [-3.05, 0], [-3.05, -back]];
    paint("walls") pl_slab(D, 0, 15.5, 5.5);
    paint("trim") { pl_slab(D, 1.6, 20.95, 0.47); for (z = [17.05, 20.2]) fbox(-3.15, -0.6, z, 6.3, 0.75, 0.35); for (x = [-3.15, 2.8]) fbox(x, -0.6, 17.05, 0.35, 0.72, 3.9); }
    rotate([90, 0, 180]) { window(4.6, 1.8, 17.9); paint("sash") for (x = [-1.4, -0.45, 0.45, 1.4]) translate([ft(x - 0.06), ft(17.9), 0]) cube([ft(0.12), ft(1.8), ft(0.16)]); }
    pl_roof(D, 1.6, QD);  pl_crest([0, -2.6], [0, -9], 25.75, [0]); }
translate([ft(L), 0, 0]) mirror([1, 0, 0]) {
    paint("foundation") pl_slab(P, 0.05, 0, 0.4);
    paint("stone") { pl_wall(P, OP, 0.3, 1.2); difference() { pl_slab(P, 0.2, 0.2, 1.0); pl_slab(P, -WALL, 0, 9); } }
    paint("brick") pl_wall(P, OP, 1.15, SOF + 0.1);
    pl_fill(P, OP);  pl_stones(P, OP, SOF);
    if (DEPOT_ROOF) paint("trim") difference() { pl_slab(P1, OV, SOF, 0.52); pl_slab(P1, OV - 1.4, SOF - 0.1, 0.2); }
    pl_roof(P1, OV, Q, 1);
    pl_crest([12, W / 2], [L - 12, W / 2], 29.5);
    // turret over the operator's bay
    if (DEPOT_ROOF) { paint("walls") pl_slab(T1, 0, 14.5, 6.6);
        paint("trim") { pl_slab(T1, 2.75, 21.1, 0.53); difference() { union() { pl_slab(T1, 0.12, 15.8, 0.4); pl_slab(T1, 0.12, 20.6, 0.5); } pl_slab(T1, -0.5, 15, 7); }
            for (i = [1, 2, 3, 4]) pl_corner(T1, i) translate([-ft(0.2), ft(15.8), -ft(0.15)]) cube([ft(0.4), ft(5), ft(0.25)]); }
        pl_at(T1, 2) window(2.8, 3.6, 16.5); }
    intersection() { pl_roof([for (p = T1) [p[0], p[1] == W / 2 ? -8 : p[1]]], 2.75, QT); fbox(0, W / 2 - 0.2, 10, L, 40, 40); }  pl_crest([BX, W + BD - 6.3], [BX, W / 2], 29.2, [0]);
    // dormers: one over each end, one on the town side
    translate([0, ft(W / 2), 0]) rotate([0, 0, 90]) dormer(13);
    translate([ft(L), ft(W / 2), 0]) rotate([0, 0, -90]) dormer(13);
    translate([ft(L / 2), 0, 0]) rotate([0, 0, 180]) dormer(13);
    // braces as drawn: near the corners and between the openings
    for (x = [0.7, 10.7, 38, 47.4, 59.3]) let (t = tr(x, [])) pl_at(P, t[0], t[1]) pl_brace(3.4, 4.6, SOF);
    for (x = [0.7, 14.5, 30.4, 47.4, 59.3]) pl_at(P, 0, x) pl_brace(3.4, 4.6, SOF);
    for (e = [1, 7], y = [0.7, W / 2, W - 0.7]) pl_at(P, e, y) pl_brace(3.4, 4.6, SOF);
    pl_chimney(29.4, 9.4, 2.2, 3.9, 35.2, "stone");
    paint("platform") { for (x = [13.3, 35]) fbox(x - 2.5, W, 0, 5, 1.6, 0.8);                  // door steps, then the platform
        difference() { fbox(-10, W - 1, 0, L + 20, 17, 0.4); pl_slab(P, 0.05, -1, 3); } }
    if (DEPOT_INTERIOR) { T = SOF - 0.1; paint("doors") pl_slab(P, -WALL + 0.05, FLOOR - 0.2, 0.2);
        pl_part(17.7, 0.5, 17.7, W - 0.5, T, [[0.8, 2.6], [11.5, 3, 3.6]]);                       // women's | toilet door, ticket window
        pl_part(30.4, 0.5, 30.4, W - 0.5, T, [[0.8, 2.6], [12.5, 3, 3.6], [19.2, 2.8]]);          // men's | toilet door, ticket window, office door
        pl_part(17.7, 7.6, 30.4, 7.6, T);  pl_part(24, 0.5, 24, 7.6, T);                          // toilets
        pl_part(48, 0.5, 48, W - 0.5, T, [[10, 3]]);                                              // baggage
        paint("doors") { fbox(16.6, 10, FLOOR + 3.2, 1.1, 5, 0.2); fbox(30.6, 11, FLOOR + 3.2, 1.1, 5, 0.2);     // ticket shelves
            fbox(BX - 4, W - 1.6, FLOOR + 2.4, 8, 2.6, 0.2); }                                    // operator's table in the bay
        bench(2, 1.2, 6, 0);  bench(4, 10.5, 9, 0);  bench(4, 12.2, 9, 1);  bench(33, 10.5, 11, 0);  bench(33, 12.2, 11, 1);
        paint("doors") { fbox(50, 9, FLOOR, 3, 2.4, 2.2); fbox(54, 10, FLOOR, 2.6, 2.2, 1.8); } } }
