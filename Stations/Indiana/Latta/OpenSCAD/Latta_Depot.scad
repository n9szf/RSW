// =====================================================================
//  MILWAUKEE ROAD - LATTA, IND. YARD OFFICE (as in 1978)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: web photographs of 1978 and later (railphotoart and others, Flickr).
//  ESTIMATE: nearly every size and opening: the building is seen end-on, partly behind a white shed, which is not drawn. Rooms and exact colours too.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#6B5A4A"; COL_TRIM = "#D8D4C8"; DEPOT_BRACKETS = false; GABLE_OUT = 0; WAIN = 2.1;
blocks = [[0, 44, 0, 24, 11.6, 0.5, 0, 3.6, 0]];
wins  = [[5, 3, 2.8, 5, 3.8, 0], [19, 3, 2.8, 5, 3.8, 0], [38, 1, 2.8, 5, 3.8, 0], [30, 1, 2.8, 5, 3.8, 0], [12, 1, 2.8, 5, 3.8, 0], [36, 0, 2.8, 5, 3.8, 0], [20, 0, 2.8, 5, 3.8, 0], [12, 2, 2.8, 5, 3.8, 0]];
doors = [[12, 3, 3.4, 6.8, 0, 0], [20, 1, 3.2, 6.8, 0, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = [], chims = [[24, 12, 21]], plat = [-6, 58, 10, 0.4], main = 0, rooms = [[0, 16, 6], [16, 14, 1], [30, 14, 0]]);
// small gable with the name over the end door
translate([ft(47.6), ft(12), 0]) rotate([0, 0, -90]) g_cross(7, 9.6, 14.2, 6, 0, 0, 12, 0, 0.5);
if (DEPOT_ROOF) { paint("trim") fbox(47.7, 9, 10.3, 0.3, 6, 1.2); paint("doors") translate([ft(48.01), ft(12), ft(10.55)]) rotate([90, 0, 90]) linear_extrude(ft(0.1)) resize([ft(4.6), ft(0.7)]) text("LATTA", size = 10, halign = "center"); }
