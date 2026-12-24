// =====================================================================
//  MILWAUKEE ROAD - SOUTH AMANA, IOWA DEPOT
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: University of Iowa, John P. Vander Maas Railroadiana Collection (Iowa Heritage), photograph 13288.
//  ESTIMATE: every size but the 24 x 60 ft of the company list; the sides that the photograph does not show, exact openings, rooms, colours (black and white photographs; drawn in Milwaukee standard light gray). The list on album sheet 8 names South Amana, but that sheet has a hip roof and the photograph shows a gable roof, so the photograph is followed.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STONE = "#7C776C"; COL_STUC = "#BDBDB6";
DEPOT_BRACKETS = false; GABLE_OUT = 3.2; WAIN = 2.1;
blocks = [[0, 60, 0, 24, 13.2, 0.55, 1, 3.6, 0], [34.5, 11, 14, 12.6, 10.82, 0.5, 5, 0, 1]];
wins  = [[54, 1, 2.8, 6, 3.6, 0], [34, 1, 2.8, 6, 3.6, 0], [27, 1, 2.8, 6, 3.6, 0], [8, 3, 2.8, 6, 3.6, 0], [16, 3, 2.8, 6, 3.6, 0], [50, 0, 2.8, 6, 3.6, 0], [32, 0, 2.8, 6, 3.6, 0], [37.585, 1, 2.7, 5.42, 3.8, 1], [42.415, 1, 2.7, 5.42, 3.8, 1], [25.45, 2, 1.6, 5.42, 3.8, 1], [25.45, 3, 1.6, 5.42, 3.8, 1]];
doors = [[48.5, 1, 3.2, 7.2, 0, 0], [12, 1, 6.5, 7.8, 2, 0], [12, 0, 6.5, 7.8, 2, 0], [22.5, 1, 3.2, 7.2, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[32, 12, 24]], plat = [-8, 76, 12, 0.5], main = 0, rooms = [[0, 31, 3], [31, 12, 1], [43, 17, 0]]);
paint("trim") for (x = [34.4, 45.25]) fbox(x, 26.32, 0.5, 0.35, 0.35, 10.32);
for (s = [0, 1], x = [2, 18, 30, 47, 58]) if (s == 0 || abs(x - 40) > 5.9) g_brk(blocks[0], s, x, x, 1, 10.62, 2.952, 1.62);
for (e = [2, 3]) x_rake(blocks[0], e);
