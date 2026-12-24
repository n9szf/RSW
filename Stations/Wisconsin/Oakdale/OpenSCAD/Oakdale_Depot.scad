// =====================================================================
//  MILWAUKEE ROAD - OAKDALE, WIS. SHELTER (standing in 1957)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: F.R. Ritzman Collection, Lake States Railway Historical Association: 11 July 1957.
//  ESTIMATE: every size (by eye, about 12 x 16 ft), the sides that no photograph shows, rooms, colours (black and white photographs; drawn in Milwaukee standard light gray).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STONE = "#7C776C";
DEPOT_BRACKETS = false; GABLE_OUT = 0.6; WAIN = 2.1;
blocks = [[0, 12, 0, 16, 8.4, 0.5, 2, 0.6, 0]];
wins  = [];
doors = [[8, 1, 3, 5.6, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [], plat = [-3, 18, 5, 0.3], main = 0, rooms = [[0, 12, 0]]);
on_face(blocks[0], 8, 3) { paint("trim") translate([-ft(5), ft(6), 0]) cube([ft(10), ft(1.4), ft(0.25)]); paint("walls") translate([0, ft(6.3), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(8.8), ft(0.85)]) text("OAKDALE", size = 10, halign = "center"); }
if (DEPOT_ROOF) paint("chimney") translate([ft(6), ft(6), ft(10)]) { cylinder(r = ft(0.3), h = ft(4), $fn = 16); translate([0, 0, ft(3.8)]) cylinder(r = ft(0.5), h = ft(0.5), $fn = 16); }
