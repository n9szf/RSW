// =====================================================================
//  MILWAUKEE ROAD - AMASA, MICH. DEPOT (still there in photographs of about 2010 and later)
//  Rib Side Works, 24 Dec 2026.  First model.
//  EVIDENCE: three web photographs (rrpicturearchives.net 5179685, Flickr 44100703650 and 6313568695): right-hand end and track side.
//  ESTIMATE: every size (by eye, about 48 x 22 ft), town side, left-hand end, rooms. COLOURS from the photographs.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
module board(b, e, y, z, w, name, h = 1.5) if (DEPOT_ROOF) on_face(b, y, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, font = ":style=Bold", halign = "center"); }
COL_BODY = "#E3CD93"; COL_TRIM = "#4E352B"; COL_STONE = "#5E3F33"; COL_ROOF = "#6A4238"; COL_SASH = "#3F2C25"; COL_DOOR = "#53362B";
DEPOT_BRACKETS = false; GABLE_OUT = 3; WAIN = 1.6;
blocks = [[0, 48, 0, 22, 12.6, 0.54, 1, 4, 0], [14.5, 13, 12, 12.6, 9.8, 0, 5, 0, 0]];
wins  = [[11.6, 2, 2.6, 5.8, 3.2, 0], [18.2, 1, 2.3, 5.5, 3.1, 1], [20.6 - 0.05, 1, 2.0, 5.5, 3.1, 1], [23.8, 1, 2.3, 5.5, 3.1, 1], [23.3, 2, 1.7, 5.5, 3.1, 1], [23.3, 3, 1.7, 5.5, 3.1, 1], [31.5, 1, 2.6, 5.8, 3.2, 0], [10, 0, 2.6, 5.8, 3.2, 0], [30, 0, 2.6, 5.8, 3.2, 0], [11, 3, 2.6, 5.8, 3.2, 0]];
doors = [[4.6, 1, 5, 7.4, 1, 0], [11.4, 1, 3.2, 7.2, 0, 0], [41, 1, 3.6, 7.2, 0, 0], [5, 0, 5, 7.4, 1, 0], [20, 0, 3.2, 7.2, 0, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = [], chims = [[24, 11, 22.5]], plat = [-6, 60, 10, 0.4], main = 0, rooms = [[0, 14, 3], [14, 14, 1], [28, 20, 0]]);
paint("trim") for (x = [14.4, 27.25]) fbox(x, 24.32, 0.5, 0.35, 0.35, 9.2);
g_band(blocks, wins, doors, [], 2.6, [0, 1]);
for (e = [2, 3]) board(blocks[0], e, 11, 13.2, 5.6, "AMASA", 1.2);
for (s = [0, 1], x = [0.6, 12.8, 29.2, 47.4]) g_brk(blocks[0], s, x, x, 1, 9.8, 3.4, 2.6);
