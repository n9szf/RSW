// =====================================================================
//  MILWAUKEE ROAD - CLIVE, IA DEPOT (about 1882, St. Louis, Des Moines & Northern; later Milwaukee Road)
//  Rib Side Works.  Rev 2, 23 Dec 2026 - rev 1 was a guessed first shape, kept in Notes.
//  Evidence: PHOTOGRAPHS - track side and east or west end, about the 1950s, and the same end with the town side in 1965 (both Clive Historical Society).
//            No drawing found.  Modelled on the ORIGINAL depot, not on the building in Swanson Memorial Park, which may be a replica.
//  Drawn as in the 1950s picture, before the lap siding and the loss of the bay: upright boards and battens over a low lap-sided base.
//  Sizes: 18 x 38 ft, eave edge about 11 ft, ridge about 18.7 ft.  Length +/- 3 ft, the rest +/- 1 ft: the photographs have no written size, so they are
//            scaled from the doors; the park building's roof (about 41 x 21.5 ft on the satellite view) agrees.
//  ESTIMATE: far end, rooms.   x = 0 is the end with the CLIVE sign.
//  Not checked for print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
DEPOT_BRACKETS = false; GABLE_OUT = 2.4; FLOOR = 0.7; WAIN = 2.35;
W = 18; L = 38; OV = 2.6; R = 0.66; PL = 12.7;
A = [0, L, 0, W, PL, R, 1, OV, 0];
depot(blocks = [A],
  wins = [[22.3, 1, 7, 5.2, 3.4], [5.5, 3, 2.8, 5.6, 3.2]],
  doors = [[8.7, 1, 5.3, 7.2, 1], [35, 1, 3.2, 7, 0], [8.7, 0, 5.3, 7.2, 1], [30, 0, 3.2, 7, 0]],
  chims = [[20.5, W / 2, 22.6]],
  rooms = [[0, 15, 3], [15, 12, 1], [27, 11, 0]], plat = [-10, 60, 8, 0.4]);
bay([15, 15, 0, W, 10.2, 0, 5, 0, 0], 22.3, 1, 11.6, 2.3, 10.2, 0);
if (DEPOT_ROOF) paint("trim") { fbox(16.4, W, 9.85, 11.8, 2.6, 0.45);
    for (x = [-GABLE_OUT - 0.1, L + GABLE_OUT - 0.4]) translate([0, 0, -ft(0.6)]) roof_solid(x, 0.5, -OV, W + 2 * OV, PL - OV * R, R, 1, 0.9); }
// battens
paint("walls") {
    for (x = [1 : 1 : L - 0.5]) { if (abs(x - 8.7) > 3.2 && abs(x - 22.3) > 6 && abs(x - 35) > 2.1) fbox(x - 0.08, W, 3.2, 0.16, 0.13, 7.8);
                                  if (abs(x - 8.7) > 3.2 && abs(x - 30) > 2.1) fbox(x - 0.08, -0.13, 3.2, 0.16, 0.14, 7.8); }
    for (y = [1 : 1 : W - 0.5], s = [0, 1]) if (s == 0 || abs(y - 5.5) > 1.9) fbox(s ? L - 0.01 : -0.13, y - 0.08, 3.2, 0.14, 0.16, PL + R * min(y, W - y) - 3.6);
}
on_face(A, W / 2 - 1, 2) { paint("platform") translate([-ft(2.6), ft(10.6), ft(0.12)]) cube([ft(5.2), ft(1.05), ft(0.12)]);
    paint("trim") translate([0, ft(11.12), ft(0.24)]) linear_extrude(ft(0.1)) text("CLIVE", size = ft(0.75), halign = "center", valign = "center", font = "Liberation Sans:style=Bold"); }
