// =====================================================================
//  MILWAUKEE ROAD - LUTON, IOWA DEPOT
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: University of Iowa, John P. Vander Maas Railroadiana Collection (Iowa Heritage), photograph 15000.
//  ESTIMATE: every size (by eye, about 28 x 16 ft), the sides that no photograph shows, rooms, colours (black and white photographs; drawn in Milwaukee standard light gray).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STONE = "#7C776C";
DEPOT_BRACKETS = false; GABLE_OUT = 1.3; WAIN = 2.1;
blocks = [[0, 28, 0, 16, 10.4, 0.55, 1, 1.3, 0]];
wins  = [[9.5, 2, 2.8, 4.2, 3.8, 0], [8, 0, 2.8, 4.2, 3.8, 0]];
doors = [[4, 2, 2.8, 6.2, 0, 0], [19, 1, 6.5, 7, 2, 0], [6, 1, 3, 6.2, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [], plat = [-8, 44, 12, 0.5], main = 0, rooms = [[0, 13, 0], [13, 15, 3]]);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 9.9, 6.5, "LUTON");
if (DEPOT_ROOF) paint("chimney") translate([ft(10), ft(8), ft(12)]) { cylinder(r = ft(0.3), h = ft(4), $fn = 16); translate([0, 0, ft(3.8)]) cylinder(r = ft(0.5), h = ft(0.5), $fn = 16); }
