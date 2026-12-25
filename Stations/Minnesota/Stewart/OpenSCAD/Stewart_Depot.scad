// =====================================================================
//  MILWAUKEE ROAD - STEWART, Minn. DEPOT
//  Rib Side Works, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: company photograph, MPL MilwRoad 7436 (no plan found).  Built: unknown.
//  KNOWN: from the photo: two-storey part at the right with a lower freight wing, board-and-batten walls, round-headed windows, square one-storey bay with its own roof, wide wing eave on braces, order of the track-side openings, windows of the right-hand end.
//  ESTIMATE: length, width and all heights; town side and left end; rooms and the flat upstairs; colours.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  INTERIOR: DEPOT_ROOF = false to look in.  Shared builder ../../../_common/rsw_depot.scad (feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
// COLOURS: no colour evidence. RSW default gray body and trim
FLOOR = 0.8;  WAIN = 0;
WG = 30;  L = 56;  W = 22;             // wing 30 ft, two-storey part 26 ft
P2 = 20;  R2 = 0.5;  P1 = 13;  R1 = 0.5;
BLKS  = [[WG, L - WG, 0, W, P2, R2, 1, 2.5, 4], [0, WG, 0, W, P1, R1, 5, 5, 4]];     // siding 4 = plain wall, battens drawn below
WINS  = [[48.5, 1, 2.8, 6, 3.7], [33, 1, 2.6, 4.5, 12.6], [37.6, 1, 2.6, 4.5, 12.6], [48.5, 1, 2.6, 4.5, 12.6],       // track side, two-storey part
         [6.6, 3, 2.8, 6, 3.7], [15.4, 3, 2.8, 6, 3.7], [6.6, 3, 2.6, 4.5, 12.6], [15.4, 3, 2.6, 4.5, 12.6],           // right-hand end
         [35, 0, 2.8, 6, 3.7], [50, 0, 2.8, 6, 3.7], [35, 0, 2.6, 4.5, 12.6], [48.5, 0, 2.6, 4.5, 12.6],               // town side
         [24.5, 1, 2.8, 6, 3.7, 1], [11, 2, 2.8, 2.5, 7, 1]];
DOORS = [[42.6, 1, 3.2, 7.5, 0], [43, 0, 3.2, 7.5, 0], [17.5, 1, 5.5, 8, 2, 1], [17.5, 0, 5.5, 8, 2, 1], [6, 2, 3, 7, 0], [6, 3, 3, 7, 0, 1]];
BX = 30.5;  BW = 8;  BD = 3.5;  BT = 10.4;     // the square bay

// ---- helpers for this file ----
// x runs LEFT to RIGHT as seen from the track; the whole model is mirrored at the end to suit the builder.
module cut_openings(BL) {      // space for every window and door, to keep boards off them
    for (o = WINS)  on_face(BL[o[5] == undef ? 0 : o[5]], o[0], o[1]) translate([-ft(o[2] / 2 + 0.3), ft(o[4] - 0.35), -ft(1)]) cube([ft(o[2] + 0.6), ft(o[3] + 0.85), ft(2)]);
    for (o = DOORS) on_face(BL[o[5] == undef ? 0 : o[5]], o[0], o[1]) translate([-ft(o[2] / 2 + 0.35), 0, -ft(1)]) cube([ft(o[2] + 0.7), ft(FLOOR + o[3] + 1.6), ft(2)]);
}
module mullions(o, at) {       // upright bars that split a wide window into sashes: at = positions from its centre
    on_face(BLKS[o[5] == undef ? 0 : o[5]], o[0], o[1]) paint("sash") for (q = at) translate([ft(q - 0.2), ft(o[4]), 0]) cube([ft(0.4), ft(o[3]), ft(0.25)]);
}

module arch(w) polygon([[-ft(w / 2 + 0.4), 0], for (a = [0 : 10 : 180]) [-ft(w / 2 + 0.4) * cos(a), ft(0.45) + ft(0.7) * sin(a)], [ft(w / 2 + 0.4), 0]]);
module hoods() for (o = WINS) if (o[3] > 3) on_face(BLKS[o[5] == undef ? 0 : o[5]], o[0], o[1]) translate([0, ft(o[4] + o[3]), 0]) paint("trim") linear_extrude(ft(0.4)) arch(o[2]);
module battens() difference() {
    paint("walls") {
        for (b = BLKS) { for (x = [b[0] + 1 : 1 : b[0] + b[1] - 0.5], y = [-0.06, W - 0.1]) fbox(x - 0.09, y, 0.5, 0.18, 0.16, b[4] - 0.6); }
        for (y = [1 : 1 : W - 1]) { rz = min(y, W - y);
            fbox(-0.06, y - 0.09, 0.5, 0.16, 0.18, P1 - 0.6 + (DEPOT_ROOF ? rz * R1 : 0));
            fbox(L - 0.1, y - 0.09, 0.5, 0.16, 0.18, P2 - 0.6 + (DEPOT_ROOF ? rz * R2 : 0));
            if (DEPOT_ROOF) fbox(WG - 0.06, y - 0.09, P1 + rz * R1, 0.16, 0.18, P2 - P1 + rz * (R2 - R1) - 0.1); }
    }
    cut_openings(BLKS);
    fbox(BX, W - 1, 0, BW, 3, BT + 1.6);
}
module bay_square() {
    difference() { wall_paint(0) fbox(BX, W - 0.3, 0.5, BW, BD + 0.3, BT - 0.5); fbox(BX + 0.4, W - 1, FLOOR, BW - 0.8, BD + 0.6, BT - FLOOR - 0.4);
        for (x = [BX + 2.1, BX + 5.9]) fbox(x - 1.2, W + 2, 3, 2.4, 3, 6);  for (x = [BX - 1, BX + BW - 1]) fbox(x, W + 0.8, 3, 2, 1.8, 6); }
    F = [BX, BW, 0, W + BD, 0, 0, 5, 0, 4];
    for (x = [BX + 2.1, BX + 5.9]) on_face(F, x, 1) window(2.4, 6, 3);
    for (s = [2, 3]) on_face(F, W + 1.7, s) window(1.8, 6, 3);
    paint("walls") for (x = [BX + 0.6 : 1 : BX + BW - 0.3]) fbox(x - 0.09, W + BD - 0.1, 0.5, 0.18, 0.16, 2);
    paint("trim") for (x = [BX - 0.1, BX + BW - 0.25]) fbox(x, W + BD - 0.25, 0.5, 0.35, 0.35, BT - 0.5);
    paint("roof") hull() { fbox(BX - 1, W - 0.1, BT, BW + 2, BD + 1.1, 0.35); fbox(BX + 1.2, W - 0.1, BT + 1.5, BW - 2.4, 0.2, 0.2); }     // low hipped roof against the wall
    paint("doors") fbox(BX + 0.5, W + 0.6, FLOOR + 2.4, BW - 1, 2.4, 0.2);                       // telegraph table
}
module wing_roof() {
    e = P1 - 5 * R1;  R = P1 + R1 * W / 2;
    paint("roof") for (s = [0, 1]) hull() { fbox(-3, s ? W + 4.9 : -5, e, WG + 3, 0.1, 0.5); fbox(-3, W / 2 - 0.05, R, WG + 3, 0.1, 0.5); }
    gable_ends(0, WG, 0, W, P1, R1, 1, 4);
    paint("trim") { for (s = [0, 1]) { fbox(-3, s ? W + 4.8 : -5, e - 0.2, WG + 3, 0.2, 0.7); hull() { fbox(-3, s ? W + 4.8 : -5, e - 0.2, 0.25, 0.2, 0.7); fbox(-3, W / 2 - 0.1, R - 0.2, 0.25, 0.2, 0.7); } }
        for (x = [1 : 5.6 : WG - 0.8], s = [0, 1]) hull() { fbox(x - 0.15, s ? W : -0.3, 7.6, 0.3, 0.3, 0.4); fbox(x - 0.15, s ? W + 4.3 : -4.6, e, 0.3, 0.3, 0.3); } }     // eave braces
}
module rooms_stewart() {
    LOW = [WG, L - WG, 0, W, 11.3, R2, 1, 2.5, 4];
    interior(LOW, [[0, 10, 1], [10, 16, 0]]);                      // office behind the bay, waiting room
    interior(BLKS[1], [[0, WG, 3]]);                               // freight room
    if (DEPOT_ROOF) paint("doors") fbox(WG + WALL, WALL, 11.4, L - WG - 2 * WALL, W - 2 * WALL, 0.6);     // upstairs floor
}
translate([ft(L), 0, 0]) mirror([1, 0, 0]) {
    depot(blocks = BLKS, wins = WINS, doors = DOORS, bays = [], chims = [[42, 11, 30]], plat = [-6, 68, 12, 0.4], rooms = [[0, L - WG, 6]]);
    battens();  hoods();  bay_square();
    if (DEPOT_INTERIOR) rooms_stewart();
    if (DEPOT_ROOF) wing_roof();
    paint("trim") for (x = [-0.1, WG - 0.1, L - 0.25], y = [-0.1, W - 0.25]) fbox(x, y, 0.5, 0.35, 0.35, (x < 0 ? P1 : P2) - 1);
    paint("trim") on_face(BLKS[0], 11, 3) translate([-ft(2.8), ft(10.9), 0]) cube([ft(5.6), ft(1.4), ft(0.2)]);      // STEWART name board
}
