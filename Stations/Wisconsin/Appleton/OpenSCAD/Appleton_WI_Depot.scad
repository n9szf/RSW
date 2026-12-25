// =====================================================================
//  MILWAUKEE ROAD - APPLETON, WIS. DEPOT (stood 1981)
//  Rib Side Works, 24 Dec 2026.  First model.
//  EVIDENCE: one colour photograph of 1981 (Flickr 49637643048): right-hand end and track side.
//  ESTIMATE: every size (by eye, about 70 x 25 ft), town side, left-hand end, rooms, the far part of the track side. Drawn in the bare gray of the photograph.
//  Not the Appleton, Minn. depot (Appleton_Depot).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
// Chimneys raised 24 Dec 2026 (Tom) to about 3 ft above the nearby roof: ESTIMATE, no drawing. They ended at or below the roof.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
module board(b, e, y, z, w, name, h = 1.5) if (DEPOT_ROOF) on_face(b, y, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, font = ":style=Bold", halign = "center"); }
COL_BODY = "#98918B"; COL_TRIM = "#6A625C"; COL_STONE = "#7D756E"; COL_ROOF = "#7C3038"; COL_SASH = "#D5D0C4"; COL_DOOR = "#5A4A40";
DEPOT_BRACKETS = false; WAIN = 2.0;
blocks = [[0, 70, 0, 25, 12.8, 0.62, 3, 3.6, 0]];
wins  = [[20.4, 2, 3, 6, 3.6, 0], [13.2, 2, 3, 6, 3.6, 0], [6.6, 2, 3, 6, 3.6, 0], [3.6, 1, 2.4, 6, 3.6, 0], [7.4, 1, 2.4, 6, 3.6, 0], [35, 1, 2.8, 6, 3.6, 0], [6, 0, 2.8, 6, 3.6, 0], [18, 0, 2.8, 6, 3.6, 0], [32, 0, 2.8, 6, 3.6, 0]];
doors = [[12.4, 1, 3.2, 7.2, 0, 0], [40, 1, 3.2, 7.2, 0, 0], [54, 1, 7, 8, 2, 0], [54, 0, 7, 8, 2, 0], [12, 0, 3.2, 7.2, 0, 0]];
bays  = [[23, 1, 12, 3, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[24, 14, 27.5], [47, 12.5, 27.5]], plat = [-8, 86, 12, 0.5], main = 0, rooms = [[0, 17, 0], [17, 13, 1], [30, 12, 4], [42, 28, 3]]);
g_band(blocks, wins, doors, bays, 3.1, [0]);
board(blocks[0], 2, 12.4, 10.2, 8, "APPLETON", 1.3);
if (DEPOT_ROOF) paint("trim") { translate([ft(13.5), ft(12.5), ft(21)]) cylinder(r = ft(0.9), h = ft(3.4), $fn = 20); translate([ft(13.5), ft(12.5), ft(24.2)]) cylinder(r1 = ft(1.5), r2 = ft(0.5), h = ft(0.9), $fn = 20); }
g_brk(blocks[0], 2, 3, 22, 9.5, 9.7, 2.9, 1.8); for (s = [0, 1], x = [2, 16, 30, 45, 60, 68]) if (s == 0 || x != 16 && x != 30) g_brk(blocks[0], s, x, x, 1, 9.7, 2.9, 1.8);
