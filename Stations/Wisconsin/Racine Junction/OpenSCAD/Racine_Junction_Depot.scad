// =====================================================================
//  MILWAUKEE ROAD - RACINE JUNCTION, WIS. UNION DEPOT (C.M.&ST.P. AND C.&N.W.)
//  Rib Side Works.  REV 2, 24 Dec 2026, redrawn from the sheets (rev 1, two plain hip blocks, is in Notes).
//  Source: Album sheets 141-142, drawing 9804, Apr 6 1900 (J. U. Nettenstrom); MPL MilwRoad 6312 (plan), 6313 (elevations).
//  Hand-built: outline of the plan with _common/depot_plan.scad.  SHAPE MODEL - not cut into print sections.
//  KNOWN (written on the sheet): 63 ft 10 x 23 ft 10, 35 ft 9 over the octagon; canted office end and octagon corners 5 ft 11 1/2;
//   octagon flats 12 ft; rooms (two waiting rooms 17 x 22, two offices 10 x 15, toilets, baggage 15 x 22).
//  SCALED off the sheet: stone base 3.9 ft, soffit 11.3, ridge 26.5, eaves 6.2 ft, roof curve, openings, braces, two chimneys, cresting.
//  ESTIMATE: brick above the stone base (the sheet does not name the wall), all colours, baggage-room end wall (blank on the plan), furniture sizes, platform.
//  x along the track, y = 0 town / C.&N.W. side, +y the C.M.&St.P. side, feet.  The office end is on the LEFT seen from the C.M.&St.P. side, as drawn.
//  DEPOT_ROOF = false to look in.  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_plan.scad>
FLOOR = 0.6;  FREIGHT_DOOR = "panel";
W = 23.83;  C = 5.96;  L = 63.83;  A = 17.96;  Z = A + 2 * C + 12;     // width, cant, length, octagon from A to Z
SOF = 11.3;  OV = 6.2;  BASE = 3.9;
//       0         1         2              3                  4       5       6       7       8                  9              10        11        12           13
P  = [[C, 0], [A, 0], [A + C, -C], [A + C + 12, -C], [Z, 0], [L, 0], [L, W], [Z, W], [A + C + 12, W + C], [A + C, W + C], [A, W], [C, W], [0, W - C], [0, C]];
P1 = [[C, 0], [L, 0], [L, W], [C, W], [0, W - C], [0, C]];                                   // the long roof
P2 = [[A, 0], [A + C, -C], [A + C + 12, -C], [Z, 0], [Z, W], [A + C + 12, W + C], [A + C, W + C], [A, W]];   // the roof across
Q  = [[0, 11.75], [1.5, 13.1], [2.5, 13.35], [8, 16.4], [11.8, 20.1], [18.05, 26.4]];
// openings: windows 6.2 ft high on the stone sill course
WS = 4.15;  WH = 6.2;
O = [[0, -1, "w", 3.4, WH, WS], [10, -1, "w", 3.4, WH, WS],                                 // office side windows
     [1, -1, "w", 3, WH, WS], [3, -1, "w", 3, WH, WS], [7, -1, "w", 3, WH, WS], [9, -1, "w", 3, WH, WS],       // octagon corners
     [11, -1, "w", 3, WH, WS], [13, -1, "w", 3, WH, WS],                                     // office corners
     [12, C - 2.46, "w", 3.2, WH, WS], [12, C + 2.46, "w", 3.2, WH, WS],                     // office end
     [2, -1, "d", 3.3, 7.9, 0], [8, -1, "d", 3.3, 7.9, 0],                                   // waiting-room doors
     [4, 2.2, "w", 2.5, 3.5, 6.85], [6, L - Z - 2.2, "w", 2.5, 3.5, 6.85],                   // toilets
     [4, 9.4, "d", 5.6, 8, 2], [6, L - Z - 9.4, "d", 5.6, 8, 2]];                            // baggage doors
translate([ft(L), 0, 0]) mirror([1, 0, 0]) {
    paint("foundation") pl_slab(P, 0.15, 0, 0.45);
    paint("stone") { pl_wall(P, O, 0.4, BASE - 0.25); pl_blocks(P, O, 0.45, BASE - 0.3, 4);
        difference() { pl_slab(P, 0.3, BASE - 0.3, 0.35); pl_slab(P, -WALL, 0, 9); pl_holes(P, [for (o = O) if (o[2] == "d") o]); } }     // sill course
    paint("brick") pl_wall(P, O, BASE - 0.1, SOF + 0.1);
    pl_fill(P, O);  pl_stones(P, O, SOF, false);
    if (DEPOT_ROOF) { paint("trim") { difference() { pl_slab(P1, OV, SOF, 0.46); pl_slab(P1, OV - 1.2, SOF - 0.1, 0.2); }
                                      difference() { pl_slab(P2, OV, SOF, 0.46); pl_slab(P2, OV - 1.2, SOF - 0.1, 0.2); } } }
    pl_roof(P1, OV, Q, 1);  pl_roof(P2, OV, Q, 1);
    H = Q[5][1] + 0.5;  E = OV + W / 2 - OV;                                                  // cresting on both ridges
    pl_crest([E - 0.2, W / 2], [L - E + 0.2, W / 2], H);  pl_crest([A + C + 6, W / 2 - 6], [A + C + 6, W / 2 + 6], H);
    // braces: on the open corners, beside the doors and windows as drawn
    for (i = [0, 2, 3, 8, 9, 11, 12, 13]) pl_corner(P, i) pl_brace(4.4, 4, SOF);
    for (i = [0, 10]) pl_at(P, i, i == 0 ? 9 : 3) pl_brace(3.6, 4, SOF);
    for (i = [2, 8], u = [2, 10]) pl_at(P, i, u) pl_brace(3.6, 4, SOF);
    for (u = [5.3, 13.4, 21.4]) { pl_at(P, 4, u) pl_brace(3.6, 4, SOF); pl_at(P, 6, L - Z - u) pl_brace(3.6, 4, SOF); }
    for (u = [0.6, W / 2, W - 0.6]) pl_at(P, 5, u) pl_brace(3.6, 4, SOF);
    paint("trim") for (i = [1, 4, 7, 10]) pl_corner(P, i) translate([0, ft(0.4), ft(0.35)]) rotate([-90, 0, 0]) cylinder(r = ft(0.17), h = ft(SOF - 0.3), $fn = 12);     // rain pipes
    pl_chimney(A - 0.6, W / 2, 1.9, 2.9, 31.5);  pl_chimney(Z - 0.8, W / 2, 1.9, 2.9, 31.5);
    paint("platform") { for (y = [-C - 1.5, W + C]) fbox(A + C + 2, y, 0, 8, 1.5, 0.5);        // door steps
        for (y = [-1.8, W]) fbox(Z + 4.6, y, 0, 9.6, 1.8, 0.45);
        difference() { fbox(-10, W - 1, 0, L + 20, 21, 0.35); pl_slab(P, 0.1, -1, 3); } }
    if (DEPOT_INTERIOR) { T = SOF - 0.1; paint("doors") pl_slab(P, -WALL + 0.05, FLOOR - 0.2, 0.2);
        pl_part(A - 0.6, 0.5, A - 0.6, W - 0.5, T, [[1.2, 3], [W - 5.2, 3], [6, 3, 3.6], [W - 10, 3, 3.6]]);     // offices | waiting, two doors, two ticket windows
        pl_part(0.5, W / 2, A - 0.6, W / 2, T);                                                                 // between the offices
        pl_part(Z - 0.8, 0.5, Z - 0.8, W - 0.5, T, [[1.2, 3], [W - 5.2, 3]]);                                   // waiting | toilets
        pl_part(Z + 6, 0.5, Z + 6, W - 0.5, T);  pl_part(Z - 0.8, W / 2, Z + 6, W / 2, T);
        for (y = [W / 2 - 5.2, W / 2 + 5.2]) pl_part(Z + 1, y, Z + 6, y, 8);
        paint("doors") { fbox(A - 0.3, 5.5, FLOOR + 3.2, 1.2, W - 11, 0.2);                                     // ticket shelf
            for (i = [11, 13]) pl_at(P, i) translate([-ft(3.4), ft(FLOOR + 2.4), -ft(WALL + 2.6)]) cube([ft(6.8), ft(0.2), ft(2.6)]);     // operators' tables
            for (i = [1, 3, 7, 9]) pl_at(P, i) { translate([-ft(3.2), ft(FLOOR), -ft(WALL + 1.6)]) cube([ft(6.4), ft(1.4), ft(1.5)]); } }  // corner seats
        for (k = [-1.6, 0.1]) bench(A + 6.2, W / 2 + k, 14.4, k < 0); } }
