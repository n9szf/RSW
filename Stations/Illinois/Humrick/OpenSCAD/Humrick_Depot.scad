// =====================================================================
//  MILWAUKEE ROAD - HUMRICK, ILL. STATION (as in 1978)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: two web photographs of 1978 (railphotoart, Flickr).
//  ESTIMATE: every size (by eye), town side, the far end, the room, exact colours. What stood here before is not known.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#CFCBBE"; COL_TRIM = "#7A6E60"; DEPOT_BRACKETS = false; WAIN = 2.1; FLOOR = 0.7;
blocks = [[0, 26, 0, 14, 9.6, 0.1, 4, 0.8, 0]];
wins  = [[21.5, 1, 5, 4, 3.4, 0], [7, 3, 3, 4, 3.4, 0], [5, 1, 3, 3, 4.2, 0], [13, 0, 3, 3, 4.2, 0]];
doors = [[13.5, 1, 3.2, 6.6, 0, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = [], chims = [], plat = [-3, 32, 5, 0.3], main = 0, rooms = [[0, 26, 1]]);
paint("trim") hull() { fbox(11, 14, 8.6, 5, 0.2, 0.25); fbox(11, 16, 8.2, 5, 0.2, 0.25); }
if (DEPOT_ROOF) { paint("chimney") translate([ft(8), ft(7), ft(10)]) cylinder(r = ft(0.5), h = ft(2.6), $fn = 16);
    paint("trim") { fbox(16, 13, 10.4, 8, 0.25, 1.4); for (x = [16.5, 23]) fbox(x, 12.8, 10, 0.25, 0.25, 1.4); } paint("walls") translate([ft(20), ft(13.26), ft(10.75)]) rotate([90, 0, 180]) linear_extrude(ft(0.1)) resize([ft(7), ft(0.75)]) text("HUMRICK", size = 10, halign = "center"); }
