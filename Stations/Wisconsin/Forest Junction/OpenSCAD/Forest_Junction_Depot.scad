// =====================================================================
//  MILWAUKEE ROAD - FOREST JUNCTION, WIS. DEPOT (at the crossing of two lines; standing in 1948)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: two of 4 Sept 1948.
//  ESTIMATE: every size (by eye), exact openings, rooms, colours (black and white photographs), and which wing followed which line.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
DEPOT_BRACKETS = false;
// wing A along y = 20 (this track), wing B along x = 0 (the other track); the corner with the bay is at x = 0, y = 20
blocks = [[0, 46, 0, 20, 12, 0.55, 5, 3, 0], [0, 20, -26, 27, 12, 0.55, 5, 3, 0]];
wins  = [[14, 1, 2.8, 6, 3.6, 0], [30, 0, 2.8, 6, 3.6, 0], [10, 3, 2.8, 6, 3.6, 0], [6, 2, 2.8, 6, 3.6, 0], [-12, 2, 2.8, 6, 3.6, 1], [10, 0, 2.8, 6, 3.6, 1]];
doors = [[21, 1, 3.4, 7.4, 0, 0], [35, 1, 6.5, 7.8, 2, 0], [36.5, 0, 6.5, 7.8, 2, 0], [-19, 2, 6.5, 7.8, 2, 1], [-4, 2, 3.4, 7.4, 0, 1], [-14, 3, 6.5, 7.8, 2, 1]];
bays = [];
depot(blocks = blocks, wins = wins, doors = doors, chims = [[17, 9, 24]], plat = [-14, 72, 14, 0.4], main = 0, rooms = [[0, 20, 0], [20, 7, 1], [27, 19, 3]]);
paint("platform") fbox(-14, -36, 0, 14.1, 56.1, 0.4);
difference() { intersection() { x_batten(blocks, wins, doors, bays, 0.8, [0, 1]); fbox(-9, -40, 0, 90, 90, 11.9); } fbox(0.05, -25.95, 0, 19.9, 45.9, 20); }
// roofs: each wing hipped at the crossing, gabled at its far end
module rf(k = 0) translate([0, 0, -ft(k)]) { intersection() { roof_solid(-3, 82, -3, 26, 10.35, 0.55, 0); fbox(-9, -9, 0, 57.5, 60, 60); }
    translate([0, ft(20), 0]) rotate([0, 0, -90]) intersection() { roof_solid(-3, 82, -3, 26, 10.35, 0.55, 0); fbox(-9, -9, 0, 57.5, 60, 60); } }
if (DEPOT_ROOF) { paint("roof") difference() { rf(); rf(0.6); }
    for (e = [0, 1]) translate([0, e ? ft(20) : 0, 0]) rotate([0, 0, e ? -90 : 0]) { paint("walls") translate([ft(45.4), 0, 0]) rotate([90, 0, 90]) linear_extrude(ft(0.6)) polygon([[0, ft(11.9)], [ft(20), ft(11.9)], [ft(10), ft(17)]]);
        paint("walls") for (y = [1 : 1.25 : 19.5]) fbox(46, y - 0.1, 11.8, 0.13, 0.2, max(0.2, 0.52 * (10 - abs(y - 10))));
        paint("trim") { translate([ft(48.2), 0, 0]) rotate([90, 0, 90]) linear_extrude(ft(0.32)) polygon([for (p = [[-3, 10.4], [10, 17.55], [23, 10.4], [23, 9.6], [10, 16.7], [-3, 9.6]]) [ft(p[0]), ft(p[1])]]); fbox(46.05, 5.5, 12.4, 0.25, 9, 1.4); }
        paint("walls") translate([ft(46.3), ft(10), ft(12.75)]) rotate([90, 0, 90]) linear_extrude(ft(0.1)) resize([ft(8), ft(0.75)]) text("FOREST JCT", size = 10, halign = "center"); }
    paint("trim") { fbox(-3, 22.7, 10, 51.5, 0.3, 0.5); fbox(-3, -28.5, 10, 0.3, 51.5, 0.5); }
    for (x = [6, 26, 44]) translate([ft(x), ft(20), ft(8.3)]) paint("trim") scale([1.6, 1, 1]) bracket(2.5, 1.4); for (y = [-24, -8, 13]) translate([0, ft(y), ft(8.3)]) rotate([0, 0, 90]) paint("trim") scale([1.6, 1, 1]) bracket(2.5, 1.4); }
// the bay across the corner
translate([0, ft(20), 0]) rotate([0, 0, 45]) { paint("walls") fbox(-5, -4, 0.5, 10, 5, 9.7); paint("trim") { for (x = [-5.1, 4.75]) fbox(x, 0.77, 0.5, 0.35, 0.35, 9.7); fbox(-5.2, -4, 3, 10.4, 5.15, 0.3); if (DEPOT_ROOF) fbox(-5.5, 1.1, 8.9, 11, 0.3, 1.5); }
    if (DEPOT_ROOF) paint("walls") translate([0, ft(1.4), ft(9.25)]) rotate([90, 0, 180]) linear_extrude(ft(0.1)) resize([ft(9.8), ft(0.8)]) text("FOREST JCT", size = 10, halign = "center");
    translate([0, ft(1) + 0.01, 0]) rotate([90, 0, 180]) for (k = [-2.3, 2.3]) translate([ft(k), 0, 0]) window(2.8, 5, 3.6); }
