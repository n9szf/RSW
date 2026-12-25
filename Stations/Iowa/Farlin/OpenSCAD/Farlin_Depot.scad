// =====================================================================
//  MILWAUKEE ROAD - FARLIN, IOWA SHELTER
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: University of Iowa, John P. Vander Maas Railroadiana Collection (Iowa Heritage), photograph 13941.
//  ESTIMATE: every size (by eye, about 16 x 13 ft), the sides that no photograph shows, rooms, colours (black and white photographs; drawn in Milwaukee standard light gray).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
COL_STONE = "#7C776C";
DEPOT_BRACKETS = false; GABLE_OUT = 0.9; WAIN = 2.1;
blocks = [[0, 16, 0, 13, 9, 0.6, 1, 0.9, 0]];
wins  = [];
doors = [[11.5, 1, 3, 5.8, 0, 0], [6.5, 2, 3, 5.8, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [], plat = [-3, 22, 5, 0.3], main = 0, rooms = [[0, 16, 0]]);
x_batten(blocks, wins, doors, bays, 0.8, [0]);
on_face(blocks[0], 5.4, 1) { paint("trim") translate([-ft(3.4), ft(6.4), 0]) cube([ft(6.8), ft(1.3), ft(0.25)]); paint("walls") translate([0, ft(6.7), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(5.8), ft(0.75)]) text("FARLIN", size = 10, halign = "center"); }
