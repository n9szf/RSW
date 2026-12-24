// =====================================================================
//  MILWAUKEE ROAD - TUNNEL CITY, WIS. DEPOT (standing in 1951)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 9 Aug 1951.
//  ESTIMATE: every size (by eye, about 30 x 18 ft), the sides that no photograph shows, rooms, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#D3D0C6"; COL_STONE = "#7C776C";
DEPOT_BRACKETS = false; GABLE_OUT = 2.6; WAIN = 2.1;
blocks = [[0, 30, 0, 18, 11.6, 0.5, 5, 3.4, 0]];
wins  = [[9, 2, 3.6, 2.2, 7.6, 0], [25, 1, 2.8, 6, 3.6, 0], [20, 0, 2.8, 6, 3.6, 0], [9, 3, 2.8, 6, 3.6, 0]];
doors = [[10.5, 1, 3.2, 7.2, 0, 0], [20, 1, 3.2, 7.2, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[12, 9, 24]], plat = [-8, 46, 12, 0.5], main = 0, rooms = [[0, 15, 2], [15, 15, 0]]);
g_band(blocks, wins, doors, bays, 3, [0]);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 10.6, 8, "TUNNEL CITY");
x_jroof(blocks[0]);
for (s = [0, 1], x = [2, 15, 28]) g_brk(blocks[0], s, x, x, 1, 9.4, 2.8, 1.5);
