// =====================================================================
//  MILWAUKEE ROAD - GLEASON, WIS. DEPOT (after a model kit)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: an HO kit of the Gleason depot sold on the web; no photograph of the real building was found.
//  ESTIMATE: every size (by eye, about 26 x 16 ft), the left-hand end, town side, rooms, colours. The evidence is only a picture of a model kit.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
DEPOT_BRACKETS = false; GABLE_OUT = 3.2; WAIN = 2.1;
blocks = [[0, 26, 0, 16, 12.6, 0.72, 1, 3.6, 0]];
wins  = [[17.4, 1, 2.6, 6, 3.6, 0], [13.4, 1, 2.6, 6, 3.6, 0], [8, 3, 2.8, 6, 3.6, 0], [18, 0, 2.8, 6, 3.6, 0]];
doors = [[22, 1, 3.2, 7.2, 0, 0], [6.5, 1, 5.4, 7.6, 2, 0], [6.5, 0, 5.4, 7.6, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[13, 8, 22]], plat = [-8, 42, 12, 0.5], main = 0, rooms = [[0, 11, 3], [11, 15, 0]]);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 12.6, 7, "GLEASON");
for (s = [0, 1], x = [2, 24]) if (s == 0 || abs(x - -99) > 0) g_brk(blocks[0], s, x, x, 1, 9.408, 2.952, 1.62);
for (e = [2, 3]) x_rake(blocks[0], e);
