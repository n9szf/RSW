// =====================================================================
//  MILWAUKEE ROAD - RED ELM, S.D. DEPOT (moved to a ranch)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Flickr album "South Dakota Milwaukee Depots" (89330988@N04): 26 June 2010.
//  ESTIMATE: every size (by eye, about 34 x 18 ft), the right-hand end, town side, rooms, colours (drawn in Milwaukee standard light gray; the building has been repainted since).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
DEPOT_BRACKETS = false; GABLE_OUT = 2.4; WAIN = 2.1;
blocks = [[0, 34, 0, 18, 11, 0.56, 1, 2.6, 0]];
wins  = [[9, 3, 2.6, 5.6, 3.8, 0], [20, 1, 2.6, 4.6, 4.4, 0], [9, 0, 2.8, 6, 3.6, 0], [24, 0, 2.8, 6, 3.6, 0], [9, 2, 2.8, 6, 3.6, 0]];
doors = [[27.5, 1, 3.2, 7.2, 0, 0], [8.5, 1, 3.2, 7.2, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [], plat = [-8, 50, 12, 0.5], main = 0, rooms = [[0, 12.75, 3], [12.75, 10.25, 1], [23, 11, 0]]);
