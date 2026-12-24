// =====================================================================
//  MILWAUKEE ROAD - SPIRIT LAKE, IA DEPOT (1883 or 1884)
//  Rib Side Works.  Rev 2, 23 Dec 2026 - rev 1 was a guessed first shape, kept in Notes.
//  Evidence: PHOTOGRAPHS - black-and-white view of the two-storey end while still in use (IAGenWeb), colour postcard of the track side as a museum
//            (1970s or later); satellite view for the footprint.  No drawing found.
//  Shape: two-storey depot with the agent's rooms upstairs, 30 ft long, and a one-storey freight house 39 ft long behind it, both 23 ft wide.
//  Heights: eaves 16.7 and 10.2 ft, ridges 22.2 and 16.1 ft.  Sizes +/- 1 ft (camera fitted to the postcard).
//  ESTIMATE: town side and freight end openings, rooms.  The 1995 brick wing is left out.
//  x = 0 is the two-storey end.
//  Not checked for print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
DEPOT_BRACKETS = false; GABLE_OUT = 2.2; FLOOR = 0.9; WAIN = 2;
W = 23.1; XJ = 30.2; L = 69.5; OV = 2.5; PA = 17.7; RA = 0.39; PB = 11.25; RB = 0.42;
A = [0, XJ, 0, W, PA, RA, 1, OV, 0];
depot(blocks = [A, [XJ - 0.7, L - XJ + 0.7, 0, W, PB, RB, 5, OV, 0]],
  wins = [[24.3, 1, 3, 4.2, 12], [10, 1, 3, 4.2, 12], [24.3, 0, 3, 4.2, 12], [10, 0, 3, 4.2, 12], [24.3, 0, 3, 5.8, 3], [24, 1, 8, 5, 3.4],
          [16.4, 2, 3, 5.8, 3], [6.5, 2, 3, 5.8, 3], [16.4, 2, 3, 4.3, 11.9], [6.5, 2, 3, 4.3, 11.9], [18.6, 3, 2.3, 2.6, 14], [4.5, 3, 2.3, 2.6, 14]],
  doors = [[10, 1, 3.2, 7.3, 0], [10, 0, 3.2, 7.3, 0], [49.6, 1, 7.4, 8.6, 2, 1], [49.6, 0, 7.4, 8.6, 2, 1]],
  rooms = [[0, 17, 0], [17, 13.2, 1]], plat = [-8, 86, 12, 0.4]);
// square ticket bay: four windows in front, one at each side
BX = 18.7; BL = 10.6; BD = 2.6; BT = 9.9;
paint("walls") difference() { fbox(BX, W, 0.5, BL, BD, BT - 0.5); fbox(BX + 0.4, W - 0.9, FLOOR, BL - 0.8, BD + 0.5, BT);
    for (i = [0 : 3]) fbox(BX + 0.75 + i * 2.37, W + BD - 1, 3.4, 2, 2, 5); for (x = [BX - 0.5, BX + BL - 0.9]) fbox(x, W + 0.5, 3.4, 1.4, 1.6, 5); }
for (i = [0 : 3]) translate([ft(BX + 1.75 + i * 2.37), ft(W + BD) + 0.01, 0]) rotate([90, 0, 180]) window(2, 5, 3.4);
for (s = [0, 1]) translate([ft(s ? BX + BL : BX) + (s ? 0.01 : -0.01), ft(W + 1.3), 0]) rotate([90, 0, s ? 90 : -90]) window(1.6, 5, 3.4);
paint("trim") for (x = [BX - 0.1, BX + BL - 0.3], y = [W + BD - 0.3]) fbox(x, y, 0.5, 0.4, 0.4, BT - 0.5);
if (DEPOT_ROOF) {
    paint("roof") hull() { fbox(BX - 0.6, W, PB - 0.1, BL + 1.2, 0.1, 0.4); fbox(BX - 0.6, W + BD + 0.6, BT, BL + 1.2, 0.1, 0.4); }
    e = PB - OV * RB;
    paint("roof") intersection() { roof_solid(XJ - 5, L - XJ + 5 + GABLE_OUT, -OV, W + 2 * OV, e, RB, 1); fbox(XJ - 0.02, -10, 0, 90, 60, 40); }
    paint("trim") for (y = [-OV, W - 0.3]) fbox(XJ, y, e - 0.6, L - XJ + GABLE_OUT, OV + 0.3, 0.6);
    gable_ends(XJ, L - XJ, 0, W, PB, RB, 1, 0);
    paint("trim") { translate([0, 0, -ft(0.7)]) roof_solid(L + GABLE_OUT - 0.4, 0.5, -OV, W + 2 * OV, e, RB, 1, 1);
        for (x = [-GABLE_OUT - 0.1, XJ + GABLE_OUT - 0.4]) translate([0, 0, -ft(0.7)]) roof_solid(x, 0.5, -OV, W + 2 * OV, PA - OV * RA, RA, 1, 1); }
}
for (x = [2.4, 27.8]) paint("chimney") { fbox(x - 1, W / 2 - 1, 18, 2, 2, 8); fbox(x - 1.2, W / 2 - 1.2, 25.5, 2.4, 2.4, 0.6); }
on_face(A, W / 2, 2) { paint("platform") translate([-ft(3), ft(9.9), 0]) cube([ft(6), ft(0.95), ft(0.1)]);
    paint("trim") translate([0, ft(10.37), ft(0.1)]) linear_extrude(ft(0.12)) text("SPIRIT LAKE", size = ft(0.55), halign = "center", valign = "center", font = "Liberation Sans:style=Bold"); }
