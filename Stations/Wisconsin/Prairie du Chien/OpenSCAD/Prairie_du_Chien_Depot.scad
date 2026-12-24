// =====================================================================
//  MILWAUKEE ROAD - PRAIRIE DU CHIEN, WI DEPOT (1864, Milwaukee & Prairie du Chien)
//  Rib Side Works.  Rev 2, 23 Dec 2026 - rev 1 was a guessed first shape, kept in Notes.
//  Evidence: PHOTOGRAPHS - ICC photograph 172 of 25 June 1919 (MPL 7470); colour photographs of 2004-2021 (track side and south end); satellite view for
//            the footprint.  No drawing found.
//  Sizes: 66.5 x 30.7 ft over the walls, eaves reaching out 5.4 ft and gables 5.8 ft, eave edge about 12.8 ft, ridge about 22.5 ft, +/- 1 ft.
//  Drawn as in 1919: freight door in the south gable end and one on the track side (both are windows and a tavern door today).
//  ESTIMATE: north end and east side (no picture found), rooms, end platform.
//  x = 0 is the SOUTH end.
//  Not checked for print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
DEPOT_BRACKETS = false; GABLE_OUT = 5.8; FLOOR = 1.6;
L = 66.5; W = 30.7; PL = 15.3; R = 0.467; OV = 5.4; EZ = PL - OV * R;
depot(blocks = [[0, L, 0, W, PL, R, 1, OV, 0]],
  wins = [[5.9, 1, 2.9, 7, 2.6], [28.7, 1, 2.9, 7, 2.6], [40, 1, 2.9, 7, 2.6], [62.5, 1, 2.9, 7, 2.6],
          [28.7, 0, 2.9, 7, 2.6], [40, 0, 2.9, 7, 2.6], [62.5, 0, 2.9, 7, 2.6], [9, 3, 2.9, 7, 2.6], [21.7, 3, 2.9, 7, 2.6]],
  doors = [[51.5, 1, 3.4, 7, 0], [34.4, 1, 2.8, 7, 0], [17, 1, 6, 8, 2], [51.5, 0, 3.4, 7, 0], [17, 0, 6, 8, 2], [W / 2, 2, 7.5, 8.4, 2]],
  chims = [[33, W / 2 + 3, 24.8]],
  rooms = [[0, 26, 3], [26, 13, 1], [39, 27.5, 0]],
  plat = [-30, 160, 12, 0.5]);
// curved eave brace with a turned pendant at its outer end
module brace(d, top) paint("trim") rotate([90, 0, 90]) {
    translate([0, 0, -ft(0.17)]) { linear_extrude(ft(0.34)) difference() { polygon([for (p = [[0, top], [0, top - 3.4], [0.5, top - 3.4], [d - 0.2, top - 0.9], [d, top - 0.9], [d, top]]) [ft(p[0]), ft(p[1])]]);
        polygon([for (p = [[0.45, top - 0.45], [0.45, top - 2.7], [d - 1.1, top - 0.45]]) [ft(p[0]), ft(p[1])]]); } }
    translate([ft(d - 0.3), ft(top - 0.8), 0]) rotate([90, 0, 0]) { cylinder(r = ft(0.16), h = ft(0.6), $fn = 10); translate([0, 0, ft(0.75)]) sphere(r = ft(0.27), $fn = 12); }
}
if (DEPOT_ROOF) {
    for (x = [0.6 : (L - 1.2) / 8 : L]) { translate([ft(x), ft(W), 0]) brace(4.6, EZ - 0.6); translate([ft(x), 0, 0]) rotate([0, 0, 180]) brace(4.6, EZ - 0.6); }
    for (y = [1, 8.2, W / 2, W - 8.2, W - 1]) { h = PL + R * min(y, W - y) - 0.1; translate([0, ft(y), 0]) rotate([0, 0, 90]) brace(4.8, h); translate([ft(L), ft(y), 0]) rotate([0, 0, -90]) brace(4.8, h); }
    for (x = [-5.85, L + 5.35]) paint("trim") translate([0, 0, -ft(0.8)]) roof_solid(x, 0.5, -OV, W + 2 * OV, EZ, R, 1, 1.1);
}
paint("platform") fbox(-8, 0.4, 0, 8, 30, 1.5);
translate([0, 0, 0]) on_face([0, L, 0, W], W / 2, 2) { paint("trim") translate([-ft(4.6), ft(14.4), 0]) cube([ft(9.2), ft(1.2), ft(0.2)]);
    paint("glass") translate([0, ft(15), ft(0.18)]) linear_extrude(ft(0.1)) text("PRAIRIE DU CHIEN", size = ft(0.62), halign = "center", valign = "center", font = "Liberation Sans:style=Bold"); }
