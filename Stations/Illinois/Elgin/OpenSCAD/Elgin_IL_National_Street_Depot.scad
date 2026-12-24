// =====================================================================
//  MILWAUKEE ROAD - ELGIN, ILL., NATIONAL STREET DEPOT (standing in 1946 and 1952)
//  Rib Side Works, 23 Dec 2026.  Drawn from photographs.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection 23 Apr 1946 and two of 15 June 1952: left-hand end and track side.
//  ESTIMATE: every size (by eye, about 20 x 13 ft), the other end, town side, colours.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
//  Not the Chicago & North Western depot in the same street (the Watch Factory Depot of 1883), which still stands.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#D6D3C8"; COL_TRIM = "#6A665C"; DEPOT_BRACKETS = false; GABLE_OUT = 2; FLOOR = 0.7; WAIN = 2.3;
L = 20; W = 13;
blocks = [[0, L, 0, W, 9.6, 0.62, 1, 2.2, 0]];
wins  = concat([for (x = [4.2, 15.8]) [x, 1, 2.6, 4.8, 2.9, 0]], [[6.5, 3, 2.6, 4.8, 2.9, 0], [6.5, 2, 2.6, 4.8, 2.9, 0], [10, 0, 2.6, 4.8, 2.9, 0]]);
doors = [[10, 1, 3, 6.8, 0, 0]];
depot(blocks = blocks, wins = wins, doors = doors, chims = [], plat = [-10, 40, 8, 0.4], rooms = [[0, L, 0]]);
if (DEPOT_ROOF) paint("trim") translate([ft(9), ft(6.5), 0]) { cylinder(r = ft(0.35), h = ft(16.5), $fn = 16); translate([0, 0, ft(16.4)]) cylinder(r1 = ft(0.75), r2 = ft(0.2), h = ft(0.5), $fn = 16); }
if (DEPOT_ROOF) for (e = [2, 3]) on_face(blocks[0], 6.5, e) { paint("trim") translate([-ft(3.6), ft(9.7), 0]) cube([ft(7.2), ft(1.2), ft(0.25)]); paint("walls") translate([0, ft(9.95), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(6.4), ft(0.7)]) text("NATIONAL ST", size = 10, halign = "center"); }
for (s = [0, 1], x = [1, 7, 13, 19]) g_brk(blocks[0], s, x, x, 1, 7.7, 1.7, 1.5);
