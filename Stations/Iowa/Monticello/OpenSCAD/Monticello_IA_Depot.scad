// =====================================================================
//  MILWAUKEE ROAD - MONTICELLO, IOWA DEPOT (standing in 1958)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 29 Nov 1958.
//  ESTIMATE: every size (by eye, about 66 x 24 ft), the sides that no photograph shows, rooms, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#D3D0C6"; COL_STONE = "#7C776C";
DEPOT_BRACKETS = false; GABLE_OUT = 0; WAIN = 2.1;
blocks = [[0, 66, 0, 24, 12.4, 0.45, 0, 3.6, 0]];
wins  = [[6, 1, 2.8, 6, 3.6, 0], [20, 1, 2.8, 6, 3.6, 0], [46, 1, 2.8, 6, 3.6, 0], [60, 1, 2.8, 6, 3.6, 0], [12, 2, 2.6, 3.4, 5.6, 0], [10, 0, 2.8, 6, 3.6, 0], [35.8, 0, 2.8, 6, 3.6, 0], [52, 0, 2.8, 6, 3.6, 0], [8, 3, 2.8, 6, 3.6, 0], [16, 3, 2.8, 6, 3.6, 0]];
doors = [[13, 1, 3.2, 7.2, 0, 0], [40, 1, 3.2, 7.2, 0, 0], [30, 1, 7, 7.8, 2, 0], [53, 1, 3.2, 7.2, 0, 0], [30, 0, 7, 7.8, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[28, 12, 21.5]], plat = [-8, 82, 12, 0.5], main = 0, rooms = [[0, 24, 2], [24, 14.5, 3], [38.5, 9.5, 1], [48, 18, 0]]);
g_band(blocks, wins, doors, bays, 3.1, [0]);
for (s = [0, 1], x = [2 : 7.75 : 64]) g_brk(blocks[0], s, x, x, 1, 10.1, 3, 1.4);
// name board on the edge of the roof
if (DEPOT_ROOF) { paint("trim") fbox(-3.75, 7, 10.7, 0.3, 10, 1.7); paint("walls") translate([-ft(3.76), ft(12), ft(11.15)]) rotate([90, 0, -90]) linear_extrude(ft(0.1)) resize([ft(9), ft(0.9)]) text("MONTICELLO", size = 10, halign = "center"); }
