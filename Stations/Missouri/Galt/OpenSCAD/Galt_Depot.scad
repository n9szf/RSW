// =====================================================================
//  MILWAUKEE ROAD - GALT, MO. DEPOT
//  Rib Side Works, 24 Dec 2026.  First model.
//  EVIDENCE: Sanborn fire insurance map of Galt, February 1915 (Library of Congress, on Wikimedia Commons), scaled: a plain frame building 51 x 21 ft, two
//   storeys, shingle roof, no bay drawn, on a platform 103 ft long and 40 ft deep, west of the track.  No photograph found.
//  The look (gable roof, windows, brackets) follows photographs of its neighbours on the line: Newtown, Ludlow and Cowgill, all with the agent's rooms upstairs.
//  ESTIMATE: all openings, roof shape, heights, rooms, which end the freight room is.  Default gray.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
module board(b, e, y, z, w, name, h = 1.5) if (DEPOT_ROOF) on_face(b, y, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, font = ":style=Bold", halign = "center"); }
DEPOT_BRACKETS = false; WAIN = 2.1; GABLE_OUT = 2;
blocks = [[0, 51, 0, 21, 20.5, 0.45, 1, 2.6, 0]];
wins   = concat([for (x = [5, 19, 30, 45]) [x, 1, 2.8, 4.4, 14, 0]], [for (x = [5, 18, 31, 45]) [x, 0, 2.8, 4.4, 14, 0]], [for (s = [2, 3], y = [6, 15]) [y, s, 2.8, 4.4, 14, 0]],
    [[5, 1, 2.8, 6, 3.9, 0], [19, 1, 2.8, 6, 3.9, 0], [23, 1, 2.8, 6, 3.9, 0], [5, 0, 2.8, 6, 3.9, 0], [23, 0, 2.8, 6, 3.9, 0], [6, 2, 2.8, 6, 3.9, 0], [15, 2, 2.8, 6, 3.9, 0]]);
doors  = [[11.5, 1, 3.2, 7, 0, 0], [28.5, 1, 3.2, 7, 0, 0], [41, 1, 7, 8, 2, 0], [41, 0, 7, 8, 2, 0], [12, 0, 3.2, 7, 0, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = [], chims = [[21, 10.5, 28.6]], plat = [-26.5, 103, 5.2, 0.6], main = 0, rooms = [[0, 16, 0], [16, 15, 1], [31, 18, 3]]);
paint("platform") { fbox(-26.5, -13.5, 0, 103, 13.5, 0.6); fbox(-26.5, -0.01, 0, 26.4, 21.02, 0.6); fbox(51.1, -0.01, 0, 25.4, 21.02, 0.6); }
x_band(blocks, wins, doors, [], 3.4);
x_floor2(blocks[0], 12);
for (e = [2, 3]) { board(blocks[0], e, 10.5, 11.6, 5, "GALT", 1.3); x_rake(blocks[0], e); }
