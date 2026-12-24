// =====================================================================
//  MILWAUKEE ROAD - KITTREDGE, ILL. SHELTER (standing in 1965)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: F.R. Ritzman Collection, Lake States Railway Historical Association: two of 5 Nov 1965.
//  ESTIMATE: every size (by eye, about 14 x 12 ft), the sides that no photograph shows, rooms, colours (black and white photographs; drawn in Milwaukee standard light gray).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STONE = "#7C776C";
DEPOT_BRACKETS = false; GABLE_OUT = 0.9; WAIN = 2.1;
blocks = [[0, 14, 0, 12, 8.2, 0.52, 1, 0.9, 0]];
wins  = [[6, 2, 2.2, 2.2, 3.4, 0]];
doors = [[5, 1, 2.8, 5.4, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [], plat = [-3, 20, 5, 0.3], main = 0, rooms = [[0, 14, 0]]);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 7.2, 8.6, "KITTREDGE");
