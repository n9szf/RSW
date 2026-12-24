// =====================================================================
//  MILWAUKEE ROAD - RIDGEVIEW, S.D. PORTABLE DEPOT (moved to a farm)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Flickr album "South Dakota Milwaukee Depots" (89330988@N04): 26 June 2010.
//  ESTIMATE: every size (by eye, about 32 x 14 ft), the right-hand end, town side, rooms, colours (drawn in Milwaukee standard light gray; the building has been repainted since).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
DEPOT_BRACKETS = false; GABLE_OUT = 1.2; WAIN = 2.1;
blocks = [[0, 32, 0, 14, 9.6, 0.5, 1, 1.2, 0]];
wins  = [[7, 3, 4, 4, 3, 0], [26, 1, 2.8, 4.2, 3.6, 0], [16, 0, 2.8, 4.2, 3.6, 0]];
doors = [[20.5, 1, 3, 6, 0, 0], [6, 1, 3.4, 6, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [], plat = [-8, 48, 12, 0.5], main = 0, rooms = [[0, 16, 3], [16, 16, 0]]);
if (DEPOT_ROOF) paint("chimney") translate([ft(23), ft(6), ft(10)]) cylinder(r = ft(0.4), h = ft(6), $fn = 16);
