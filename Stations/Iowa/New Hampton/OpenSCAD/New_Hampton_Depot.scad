// =====================================================================
//  MILWAUKEE ROAD - NEW HAMPTON, IA DEPOT
//  Rib Side Works.  REV 2, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: Sanborn fire insurance map, edition 006: one storey, 119 x 33 ft, no bay drawn, between two tracks, with a 3 ft high platform at the west end and along the south side. The gable roof, deep eaves and light walls above a dark band are from one small photograph (Univ. of Iowa 12875).
//  The version before it is kept as Notes/New_Hampton_Depot_rev1.scad.
//  ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 3.6;   // the roof runs past the end walls as far as the eaves do (map) or by usual practice
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
WAIN = 2.2; DEPOT_BRACKETS = false;
paint("platform") { fbox(-28, 0, 0, 27.9, 32.6, 3); fbox(-28, -5, 0, 145, 4.9, 3); }
module board(b, e, y, z, w, name, h = 1.5) if (DEPOT_ROOF) on_face(b, y, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, font = ":style=Bold", halign = "center"); }
blocks = [[0, 119, 0, 32.6, 11.8, 0.42, 1, 3.6, 0]];
wins   = [[67.5, 0, 2.8, 5.39, 4], [64.2, 1, 2.8, 5.39, 4], [70.8, 1, 2.8, 5.39, 4], [85, 0, 2.8, 5.39, 4], [91, 0, 2.8, 5.39, 4], [85, 1, 2.8, 5.39, 4], [91, 1, 2.8, 5.39, 4], [99.8, 0, 2.8, 5.39, 4], [107, 0, 2.8, 5.39, 4], [99.8, 1, 2.8, 5.39, 4], [107, 1, 2.8, 5.39, 4], [16.3, 2, 4, 2, 8], [9.78, 3, 2.8, 5.39, 4], [22.82, 3, 2.8, 5.39, 4]];
doors  = [[16.8, 0, 6.5, 7.6, 2], [16.8, 1, 6.5, 7.6, 2], [45.6, 0, 6.5, 7.6, 2], [45.6, 1, 6.5, 7.6, 2], [79.8, 0, 3.2, 7.2, 0], [79.8, 1, 3.2, 7.2, 0], [113.24, 0, 3.2, 7.2, 0], [113.24, 1, 3.2, 7.2, 0]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[75, 16.3, 21.85]], plat = [-8, 135, 12, 0.6], rooms = [[0, 60, 3], [60, 15, 1], [75, 20, 4], [95, 24, 0]]);
g_band(blocks, wins, doors, bays, 3.2, [0]);
for (e = [2, 3]) { board(blocks[0], e, 16.3, 12.2, 9.4, "NEW HAMPTON", 1.3); x_rake(blocks[0], e); }
for (s = [0, 1], x = [3 : 13 : 117]) g_brk(blocks[0], s, x, x, 1, 9.3, 3, 1.8);
