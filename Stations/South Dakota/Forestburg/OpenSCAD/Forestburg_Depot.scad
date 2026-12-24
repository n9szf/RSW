// =====================================================================
//  MILWAUKEE ROAD - FORESTBURG, S.D. DEPOT (now at a shop near Letcher)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Flickr album "South Dakota Milwaukee Depots" (89330988@N04): the depot on 18 May 2007 and its freight house on 4 May 2008.
//  ESTIMATE: every size (by eye, about 28 x 22 ft), the sides that the photograph does not show, rooms, colours (drawn in Milwaukee standard light gray; the building has been repainted since). The freight house, a separate building today, is not drawn.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STUC = "#BDBDB6";
DEPOT_BRACKETS = false; GABLE_OUT = 1.8; WAIN = 2.1;
blocks = [[0, 28, 0, 22, 15.6, 0.62, 1, 1.8, 0], [2.5, 10, 13, 11.6, 10.2, 0.5, 5, 0, 1]];
wins  = [[15, 1, 2.8, 6, 3.6, 0], [11, 2, 2.6, 4.4, 16.2, 0], [8, 0, 2.8, 6, 3.6, 0], [20, 0, 2.8, 6, 3.6, 0], [11, 3, 2.8, 6, 3.6, 0], [4.663, 1, 2.1, 5.6, 3.8, 1], [7.5, 1, 2.1, 5.6, 3.8, 1], [10.337, 1, 2.1, 5.6, 3.8, 1], [23.45, 2, 1.6, 5.6, 3.8, 1], [23.45, 3, 1.6, 5.6, 3.8, 1]];
doors = [[9, 2, 3.2, 7.2, 0, 0], [24, 1, 3.2, 7.2, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [], plat = [-8, 44, 12, 0.5], main = 0, rooms = [[0, 16, 0], [16, 12, 1]]);
paint("trim") for (x = [2.4, 12.25]) fbox(x, 24.32, 0.5, 0.35, 0.35, 9.7);
if (DEPOT_ROOF) paint("roof") hull() { fbox(1.8, 21, 10.2, 11.4, 4.4, 0.35); fbox(3.5, 21, 10.6, 8, 1, 1.4); }
// small hood over the end door
paint("trim") hull() { fbox(-1.6, 6.6, 9.6, 1.6, 4.8, 0.3); fbox(-0.2, 6.6, 10.6, 0.2, 4.8, 0.3); }
