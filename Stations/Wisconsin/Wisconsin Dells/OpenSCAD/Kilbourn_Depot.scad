// =====================================================================
//  MILWAUKEE ROAD - KILBOURN, WIS. DEPOT (now Wisconsin Dells; standing by 1875, this form to at least 1941)
//  Rib Side Works, 23 Dec 2026.  First model.  Drawn from photographs.
//  The same building after it was remodelled (by 1946) is Wisconsin_Dells_Depot.scad.  Keep the two in step.
//  EVIDENCE: H.H. Bennett photograph, 1875 (Wisconsin Historical Society W012OJ7): right-hand end and track side; WHS image 7835, 1890s;
//   postcards of about 1910: left-hand end; photograph of 24 Sept 1941 with train 100 (Riverside & Great Northern Preservation Society).
//   The place of the openings is measured from the 1982 photograph of the remodelled building.
//  ESTIMATE: every size (by eye, about 64 x 28 ft), the town side, rooms, colours (buff brick after the 1989 replica).
//  Not drawn: the open shelter across the tracks, the lower part of the track wall painted white in 1875.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
NAME = "KILBOURN";      // "WISCONSIN DELLS" for 1931 to about 1945
COL_BRICK = "#C6B68C"; COL_STONE = "#B5A888"; COL_TRIM = "#4A352A"; COL_SASH = "#4A352A"; COL_DOOR = "#5A3626"; COL_BODY = "#E6E1D2"; COL_ROOF = "#5A544E";
DEPOT_BRACKETS = false; GABLE_OUT = 4; FLOOR = 0.8;
L = 64; W = 28; H = 13.6; R = 0.65; OV = 4; BX = 43;
blocks = [[0, L, 0, W, H, R, 1, OV, 2]];
//         centre, side, width, height, sill (the round heads are added on top)
wins  = concat([for (x = [5.4, 15.8]) [x, 1, 3, 6, 3.2, 0]], [for (x = [29.5, 34.2]) [x, 1, 2.6, 6, 3.2, 0]],
               [for (y = [5.4, 22.6]) [y, 2, 3.2, 6, 3.2, 0]], [[14, 3, 3, 6, 3.2, 0]],
               [for (x = [8, 30, 43]) [x, 0, 3, 6, 3.2, 0]]);
doors = [[22.4, 1, 3.4, 7.6, 0, 0], [14, 2, 3.6, 7.6, 0, 0], [57, 1, 4, 7.6, 1, 0], [19, 0, 3.4, 7.6, 0, 0], [56, 0, 5, 7.6, 1, 0]];
bays  = [[BX, 1, 10, 3.6, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[23, W / 2, 26], [45, W / 2, 26]], plat = [-24, 112, 14, 0.5], main = 0,
      rooms = [[0, 18.6, 0], [18.6, 17.6, 4], [36.2, 14, 1], [50.2, 11.9, 2]]);
// round heads over the windows and doors, with a raised brick hood and stone sills
module head(w, z) translate([0, ft(z), 0]) intersection() { translate([-ft(w), 0, -1]) cube([ft(2 * w), ft(w), ft(2)]); scale([1, 0.85, 1]) {
    paint("glass") cylinder(r = ft(w / 2), h = ft(0.1), $fn = 40);
    paint("sash") { difference() { cylinder(r = ft(w / 2 + 0.05), h = ft(0.2), $fn = 40); translate([0, 0, -1]) cylinder(r = ft(w / 2 - 0.25), h = ft(1), $fn = 40); } translate([-ft(0.09), 0, 0]) cube([ft(0.18), ft(w / 2 - 0.1), ft(0.18)]); }
    paint("stone") difference() { cylinder(r = ft(w / 2 + 0.7), h = ft(0.22), $fn = 40); translate([0, 0, -1]) cylinder(r = ft(w / 2 + 0.05), h = ft(1), $fn = 40); } } }
for (o = wins) on_face(blocks[0], o[0], o[1]) { head(o[2], o[4] + o[3] + 0.1); paint("stone") translate([-ft(o[2] / 2 + 0.4), ft(o[4] - 0.6), 0]) cube([ft(o[2] + 0.8), ft(0.4), ft(0.35)]); }
for (o = doors) on_face(blocks[0], o[0], o[1]) head(o[2], FLOOR + o[3] + 0.1);
g_belt(blocks, 0, 0.5, 1.1, wins, doors, bays);
// gable ends: round window, name board, brackets under the rake; brackets under the eaves
function bw(t) = min(15, 2.4 + 0.85 * len(t));
if (DEPOT_ROOF) for (e = [2, 3]) on_face(blocks[0], W / 2, e) {
    translate([0, ft(17.4), 0]) { paint("glass") cylinder(r = ft(1.1), h = ft(0.12), $fn = 32); paint("trim") { difference() { cylinder(r = ft(1.5), h = ft(0.3), $fn = 32); translate([0, 0, -1]) cylinder(r = ft(1.1), h = ft(2), $fn = 32); } for (a = [0, 60, 120]) rotate([0, 0, a]) translate([-ft(1.2), -ft(0.08), 0]) cube([ft(2.4), ft(0.16), ft(0.2)]); } }
    paint("trim") translate([-ft(bw(NAME) / 2), ft(12.6), 0]) cube([ft(bw(NAME)), ft(1.8), ft(0.25)]);
    paint("walls") translate([-ft(bw(NAME) / 2 - 0.2), ft(12.8), ft(0.05)]) cube([ft(bw(NAME) - 0.4), ft(1.4), ft(0.24)]);
    paint("trim") translate([0, ft(13.05), ft(0.28)]) linear_extrude(ft(0.1)) resize([ft(bw(NAME) - 1.2), ft(0.9)]) text(NAME, size = 10, font = ":style=Bold", halign = "center"); }
for (e = [2, 3]) x_rake(blocks[0], e);
g_brk(blocks[0], 1, 1, 1, 1, 11.2, 3.5, 2.4); for (s = [0, 1], x = [10.6, 25.9, 37, 50.5, 63]) if (!(s == 1 && abs(x - BX) < 5.5)) g_brk(blocks[0], s, x, x, 1, 11.2, 3.5, 2.4);
