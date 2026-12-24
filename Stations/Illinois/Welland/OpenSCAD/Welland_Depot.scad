// =====================================================================
//  MILWAUKEE ROAD - WELLAND, ILL. SHELTER (standing 1956 to 1971)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: two of 1 July 1956 and four of 24 Jan 1971.
//  ESTIMATE: every size (by eye, about 16 x 11 ft), the two far sides, the bench inside, colours (black and white photographs). The earlier depot of standard plan sheet 31 had gone by 1956 and is not drawn.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#8E8676"; COL_TRIM = "#57503F";
DEPOT_BRACKETS = false; GABLE_OUT = 0.7; WAIN = 2.1;
blocks = [[0, 16, 0, 11, 8.4, 0.66, 1, 0.7, 0]];
wins  = [[5.5, 3, 2.6, 2.6, 4, 0]];
doors = [[12.6, 1, 3, 5.5, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [], plat = [-3, 22, 6, 0.3], main = 0, rooms = [[0, 16, 0]]);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(3, 8.6, 6, "WELLAND");
if (DEPOT_ROOF) paint("chimney") translate([ft(9.5), ft(4), ft(9)]) { cylinder(r = ft(0.3), h = ft(4.6), $fn = 16); translate([0, 0, ft(4.4)]) cylinder(r = ft(0.5), h = ft(0.5), $fn = 16); }
