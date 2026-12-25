// =====================================================================
//  MILWAUKEE ROAD - RANNEY, WIS. STATION (standing in 1938)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: F.R. Ritzman Collection, Lake States Railway Historical Association: 25 Aug 1938.
//  ESTIMATE: every size (by eye, about 24 x 12 ft), the sides that no photograph shows, rooms, colours (black and white photographs; drawn in Milwaukee standard light gray).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
COL_BODY = "#A39C8C"; COL_TRIM = "#57503F";
DEPOT_BRACKETS = false; GABLE_OUT = 0.6; WAIN = 2.1;
blocks = [[0, 24, 0, 12, 9.6, 0.12, 1, 0.6, 0]];
wins  = [[6, 3, 4.6, 5, 3.2, 0], [19, 1, 2.6, 4.6, 3.4, 0], [5, 1, 2.6, 4.6, 3.4, 0], [12, 0, 2.6, 4.6, 3.4, 0]];
doors = [[13.5, 1, 3, 6.2, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [], plat = [-8, 60, 8, 0.7], main = 0, rooms = [[0, 10, 6], [10, 14, 1]]);
x_batten(blocks, wins, doors, bays, 0.8, [0]);
if (DEPOT_ROOF) paint("chimney") translate([ft(16), ft(6), ft(10)]) { cylinder(r = ft(0.3), h = ft(4), $fn = 16); translate([0, 0, ft(3.8)]) cylinder(r = ft(0.5), h = ft(0.5), $fn = 16); }
on_face(blocks[0], 6, 3) { paint("trim") translate([-ft(3), ft(8.4), 0]) cube([ft(6), ft(1.1), ft(0.3)]); paint("walls") translate([0, ft(8.6), ft(0.29)]) linear_extrude(ft(0.1)) resize([ft(5), ft(0.65)]) text("RANNEY", size = 10, halign = "center"); }
paint("walls") fbox(27, -2, 0.6, 10, 7, 5); paint("roof") fbox(26.6, -2.4, 5.6, 10.8, 7.8, 0.4);     // low shed beside it
