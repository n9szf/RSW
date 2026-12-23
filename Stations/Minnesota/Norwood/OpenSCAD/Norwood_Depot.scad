// =====================================================================
//  MILWAUKEE ROAD - NORWOOD, Minn. DEPOT
//  Rib Side Works, 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: company photograph, MPL MilwRoad 7434 (no plan found).  Built: unknown.
//  KNOWN: from the photo: long one-storey frame depot, lap siding with a dark lower band, gable at the street end with a window, two doors and a window under the name board, shallow bay, order of the track-side openings.
//  ESTIMATE: length, width and all heights; the far end drawn hipped (as it looks in the photo); town side and far end; rooms; colours.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  INTERIOR: DEPOT_ROOF = false to look in.  Shared builder ../../../_common/rsw_depot.scad (feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: no colour evidence. RSW default gray; the darker lower siding is in the trim colour
FLOOR = 0.8;  WAIN = 0;
L = 78;  W = 24;  PL = 13;  RISE = 0.6;  OV = 3.5;
BLKS  = [[0, L, 0, W, PL, RISE, 5, OV, 4]];        // roof drawn below; siding 4 = plain wall, boards drawn below
WINS  = [[5.5, 1, 2.8, 6, 3], [13, 1, 2.8, 6, 3], [6, 0, 2.8, 6, 3], [14, 0, 2.8, 6, 3], [31, 0, 2.8, 6, 3],
         [3.6, 2, 2.8, 6, 3], [20.4, 2, 2.8, 6, 3], [12, 3, 2.8, 2.5, 7]];
DOORS = [[9.9, 2, 3, 7.5, 0], [14.1, 2, 3, 7.5, 0], [20.5, 1, 3.2, 7.5, 0], [39, 1, 3.2, 7.5, 0], [46.5, 1, 3.2, 7.5, 0], [58.5, 1, 6, 8, 2], [58.5, 0, 6, 8, 2]];
ROOMS = [[0, 25, 0], [25, 12, 1], [37, 13, 2], [50, 28, 3]];
BAYX = 31;  BAYW = 11;  BAYD = 1.6;

// ---- helpers for this file ----
// x runs LEFT to RIGHT as seen from the track; the whole model is mirrored at the end to suit the builder.
module cut_openings(BL) {      // space for every window and door, to keep boards off them
    for (o = WINS)  on_face(BL[o[5] == undef ? 0 : o[5]], o[0], o[1]) translate([-ft(o[2] / 2 + 0.3), ft(o[4] - 0.35), -ft(1)]) cube([ft(o[2] + 0.6), ft(o[3] + 0.85), ft(2)]);
    for (o = DOORS) on_face(BL[o[5] == undef ? 0 : o[5]], o[0], o[1]) translate([-ft(o[2] / 2 + 0.35), 0, -ft(1)]) cube([ft(o[2] + 0.7), ft(FLOOR + o[3] + 1.6), ft(2)]);
}
module mullions(o, at) {       // upright bars that split a wide window into sashes: at = positions from its centre
    on_face(BLKS[o[5] == undef ? 0 : o[5]], o[0], o[1]) paint("sash") for (q = at) translate([ft(q - 0.2), ft(o[4]), 0]) cube([ft(0.4), ft(o[3]), ft(0.25)]);
}

module own_roof() {
    e = PL - OV * RISE;  R = PL + RISE * W / 2;  g = 3;                // g = rake overhang at the street gable
    paint("roof") {
        for (s = [0, 1]) hull() { fbox(-g, s ? W + OV - 0.1 : -OV, e, L + OV + g, 0.1, 0.6); fbox(-g, W / 2 - 0.05, R, L - W / 2 + g, 0.1, 0.6); }
        hull() { fbox(L + OV - 0.1, -OV, e, 0.1, W + 2 * OV, 0.6); fbox(L - W / 2 - 0.1, W / 2 - 0.05, R, 0.1, 0.1, 0.6); }
    }
    paint("trim") { for (s = [0, 1]) fbox(-g, s ? W - 0.3 : -OV, e - 0.6, L + OV + g, OV + 0.3, 0.6); fbox(L - 0.3, -OV, e - 0.6, OV + 0.3, W + 2 * OV, 0.6);
        for (s = [0, 1]) hull() { fbox(-g, s ? W + OV - 0.2 : -OV, e - 0.5, 0.25, 0.2, 0.9); fbox(-g, W / 2 - 0.1, R - 0.5, 0.25, 0.2, 0.9); } }   // rake boards
    wall_paint(0) translate([0, 0, ft(PL - 0.02)]) rotate([90, 0, 90]) linear_extrude(ft(0.5)) polygon([[0, 0], [ft(W), 0], [ft(W / 2), ft(RISE * W / 2)]]);
}
module boards() difference() {
    union() {
        paint("trim") { difference() { fbox(-0.06, -0.06, 0.5, L + 0.12, W + 0.12, 4.4); fbox(0.1, 0.1, 0, L - 0.2, W - 0.2, 9); }     // dark lower siding
            for (x = [-0.15, L - 0.2], y = [-0.15, W - 0.2]) fbox(x, y, 0.5, 0.35, 0.35, PL - 1); }                                    // corner boards
        paint("walls") for (z = [5.4 : 0.8 : PL - 0.4]) difference() { fbox(-0.05, -0.05, z, L + 0.1, W + 0.1, 0.1); fbox(0.1, 0.1, z - 1, L - 0.2, W - 0.2, 3); }   // siding courses
    }
    cut_openings(BLKS);
}
translate([ft(L), 0, 0]) mirror([1, 0, 0]) {
    depot(blocks = BLKS, wins = WINS, doors = DOORS, bays = [], chims = [[25, 12, 24.5]], plat = [-10, 96, 12, 0.4], rooms = ROOMS);
    bay(BLKS[0], BAYX, 1, BAYW, BAYD, PL - OV * RISE - 0.2, 4);
    on_face([0, L, 0, W + BAYD, 0, 0, 5, 0, 4], BAYX, 1) translate([0, 0, ft(0.02)]) paint("sash") for (q = [-4, -1.4, 1.4, 4]) translate([ft(q - 0.15), ft(FLOOR + 2.6), 0]) cube([ft(0.3), ft(5.6), ft(0.2)]);
    boards();
    if (DEPOT_ROOF) own_roof();
    paint("trim") on_face(BLKS[0], 12, 2) translate([-ft(4), ft(10.6), 0]) cube([ft(8), ft(1.5), ft(0.2)]);    // NORWOOD name board
}
