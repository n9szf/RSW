// =====================================================================
//  MILWAUKEE ROAD - DUNBARTON, WIS. DEPOT (old building, moved off the site by 1956)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 7 Sept 1956 (the old depot) and 13 Aug 1942 (the small shelter that stood at the track by then).
//  ESTIMATE: every size (by eye, about 44 x 24 ft), the freight doors and the two far sides, rooms, colours. The building is drawn as it was moved, on open ground.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
COL_BODY = "#9A9282"; COL_TRIM = "#6B6353";
DEPOT_BRACKETS = false; GABLE_OUT = 1.8; WAIN = 2.1;
blocks = [[0, 44, 0, 24, 11.6, 0.66, 1, 1.8, 0]];
wins  = [[6, 3, 2.6, 5.4, 3.4, 0], [17.5, 3, 2.6, 5.4, 3.4, 0], [36, 1, 2, 3.6, 5, 0], [27, 1, 2.4, 5, 3.8, 0], [17, 1, 2, 3.6, 5, 0], [30, 0, 2.8, 6, 3.6, 0], [14, 0, 2.8, 6, 3.6, 0]];
doors = [[8, 1, 6.5, 7.8, 2, 0], [8, 0, 6.5, 7.8, 2, 0], [22, 1, 3.2, 7.2, 0, 0], [22, 0, 3.2, 7.2, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[41.5, 12, 23.5]], plat = [-8, 60, 12, 0.5], main = 0, rooms = [[0, 16, 3], [16, 10, 1], [26, 18, 0]]);
x_batten(blocks, wins, doors, bays, 0.8, [0]);
// round ornament with a star, high in the gable
on_face(blocks[0], 12, 3) translate([0, ft(14.2), 0]) paint("trim") { difference() { cylinder(r = ft(1.5), h = ft(0.3), $fn = 32); translate([0, 0, -1]) cylinder(r = ft(1.2), h = ft(2), $fn = 32); } for (a = [0 : 60 : 300]) rotate(a) linear_extrude(ft(0.25)) polygon(g_ft([[-0.16, 0], [0, 1.25], [0.16, 0]])); }
