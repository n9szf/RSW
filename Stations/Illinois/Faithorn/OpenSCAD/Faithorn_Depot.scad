// =====================================================================
//  MILWAUKEE ROAD - FAITHORN, ILL. TERMINAL BUILDING (standing in 1961 and 1978)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: F.R. Ritzman Collection, Lake States Railway Historical Association: 5 Feb 1961; a web photograph of 1978 (railphotoart, Flickr).
//  ESTIMATE: every size (by eye), town side, the far end, all rooms, exact colours.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BRICK = "#8A5848"; COL_BODY = "#C9C4B6"; COL_TRIM = "#5B5445"; DEPOT_BRACKETS = false; GABLE_OUT = 1; WAIN = 2.1;
blocks = [[0, 110, 0, 36, 13, 0.62, 1, 1.2, 2], [-16, 16.5, 1, 34, 10.6, 0, 4, 1, 0]];
wins  = concat([for (x = [6 : 8 : 104]) if (abs(x - 54) > 3) [x, 1, 3.2, 5.6, 3.8, 0]], [for (x = [6 : 8 : 104]) if (abs(x - 54) > 3) [x, 0, 3.2, 5.6, 3.8, 0]], [for (y = [8, 28]) [y, 3, 3.2, 5.6, 3.8, 0]], [for (y = [5, 11, 24, 30]) [y, 2, 4, 4.4, 3.8, 1]], [[-9, 1, 4, 4.4, 3.8, 1], [-9, 0, 4, 4.4, 3.8, 1]]);
doors = [[54, 1, 3.6, 7.4, 0, 0], [54, 0, 3.6, 7.4, 0, 0], [18, 3, 4, 7.4, 0, 0], [17.5, 2, 3.6, 7, 0, 1]];
depot(blocks = blocks, wins = wins, doors = doors, bays = [], chims = [[40, 18, 27], [80, 18, 27]], plat = [-20, 136, 6, 0.4], main = 0, rooms = [[0, 28, 1], [28, 30, 6], [58, 25, 5], [83, 27, 2]]);
// rows of windows under the roof
if (DEPOT_ROOF) { difference() { paint("walls") fbox(8, 4.5, 14, 94, 27, 7.6); fbox(9, 5.5, 13, 92, 25, 7.8); }
    paint("roof") for (s = [0, 1]) hull() { fbox(7.4, s ? 32.2 : 3.4, 21.3, 95.2, 0.4, 0.5); fbox(7.4, 17.8, 24.4, 95.2, 0.4, 0.5); }
    for (s = [0, 1], x = [13 : 6 : 98]) on_face([8, 94, 4.5, 27], x, s) window(3, 2.8, 17.8);
    on_face(blocks[0], 18, 2) translate([0, 0, ft(0.3)]) window(3.4, 4, 15.4); }
paint("chimney") translate([ft(-6), ft(-3), 0]) cylinder(r1 = ft(2), r2 = ft(1.6), h = ft(30), $fn = 32);
