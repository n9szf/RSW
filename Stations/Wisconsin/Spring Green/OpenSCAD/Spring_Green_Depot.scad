// =====================================================================
//  MILWAUKEE ROAD - SPRING GREEN, WIS. DEPOT (as photographed in 1953; building date not found)
//  Rib Side Works.  Redrawn from a photograph 2026-12-23 (rev 3; Tom, TDQ-1245).  Rev 2, from the 1892 drawing for Eagle that also
//   names Spring Green (MPL MilwRoad 7551), is kept as Notes/Spring_Green_Depot_1892plan_rev2.scad.
//  EVIDENCE: one photograph.  Lake States Railway Historical Association, F.R. Ritzman Collection, 16 Aug 1953: the right-hand end and the
//   track side at a sharp angle: plain gable roof with wide eaves, name board, two tall windows in the end, chimney near that end, square bay.
//  ESTIMATE: every size (by eye, about 56 x 24 ft), everything on the track side beyond the bay, the far end, the town side, rooms, colours.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STUC = "#BDBDB6";     // the bay is painted like the walls
GABLE_OUT = 2.5; WAIN = 2.1; DEPOT_BRACKETS = false;
L = 56; W = 24; C = 23;
blocks = [[0, L, 0, W, 13, 0.52, 1, 4, 0], [C - 5.5, 11, 14, 13, 10.4, 0.5, 5, 0, 1]];     // the second block is the square bay
wins  = concat([[8, 1, 2.8, 6, 3.6, 0], [8, 0, 2.8, 6, 3.6, 0], [22, 0, 2.8, 6, 3.6, 0], [7.5, 2, 2.8, 6, 3.6, 0], [17, 2, 2.8, 6, 3.6, 0]],
               [for (k = [-2.4, 2.4]) [C + k, 1, 2.8, 5.6, 3.8, 1]], [[25.5, 2, 1.8, 5.6, 3.8, 1], [25.5, 3, 1.8, 5.6, 3.8, 1]]);
doors = [[13.2, 1, 3.2, 7, 0, 0], [33.5, 1, 3.2, 7, 0, 0], [45, 1, 7, 8, 2, 0], [45, 0, 7, 8, 2, 0], [14.5, 0, 3.2, 7, 0, 0]];
depot(blocks = blocks, wins = wins, doors = doors, chims = [[11, 12, 22.5]], plat = [-8, 72, 12, 0.5], main = 0, rooms = [[0, 17.5, 0], [17.5, 11, 1], [28.5, 27.5, 3]]);
if (DEPOT_ROOF) for (e = [2, 3]) on_face(blocks[0], 12, e) { paint("trim") translate([-ft(4.2), ft(12.6), 0]) cube([ft(8.4), ft(1.4), ft(0.2)]); paint("walls") translate([-ft(4), ft(12.8), 0]) cube([ft(8), ft(1), ft(0.3)]); }
paint("trim") { for (x = [C - 5.6, C + 5.3]) fbox(x, 26.75, 0.5, 0.35, 0.35, 9.9); difference() { fbox(C - 5.65, 24.1, 0.5, 11.3, 3.05, 0.4); fbox(C - 5, 20, 0, 10, 6.5, 9); } }
for (s = [0, 1], x = [2, 11, 16, 30, 37, 40, 50, 54]) g_brk(blocks[0], s, x, x, 1, 10.35, 3.2, 1.6);
