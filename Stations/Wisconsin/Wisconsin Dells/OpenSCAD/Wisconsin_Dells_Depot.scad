// =====================================================================
//  MILWAUKEE ROAD - WISCONSIN DELLS, WIS. DEPOT (as remodelled by 1946; wrecked by a coal train on 4 July 1982)
//  Rib Side Works, 23 Dec 2026.  First model.  Drawn from photographs.
//  The same building before it was remodelled is Kilbourn_Depot.scad.  Keep the two in step.
//  EVIDENCE: photographs of 1946 (Don Ross Collection), April 1974 (trainweb.org), February 1982 (Flickr, hardhatmak) and after the
//   derailment of July 1982 (rrpicturearchives.net 2091266): both ends and the track side.
//  ESTIMATE: every size (by eye, about 64 x 28 ft; the openings measured from the February 1982 photograph), the town side, rooms.
//  COLOURS: from the 1982 photographs.  Not drawn: the open shelter across the tracks.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BRICK = "#E9E7E0"; COL_STONE = "#E2DFD7"; COL_BODY = "#E9E7E0"; COL_TRIM = "#DAD7CE"; COL_SASH = "#4A3626"; COL_DOOR = "#5A4028"; COL_ROOF = "#8A3E30"; COL_PLAT = "#77746F";
DEPOT_BRACKETS = false; FLOOR = 0.8;
L = 64; W = 28; H = 13.8; R = 0.5; OV = 1.8; BX = 43;
blocks = [[0, L, 0, W, H, R, 0, OV, 2]];
wins  = concat([for (x = [5.4, 15.8]) [x, 1, 2.8, 6.2, 3.4, 0]], [for (x = [29.5, 34.2]) [x, 1, 1.9, 5.4, 3.6, 0]],
               [for (y = [5.6, 22.4]) [y, 2, 3.8, 6.2, 3.4, 0]], [[14, 3, 2.8, 5.6, 3.6, 0]],
               [for (x = [8, 30, 43]) [x, 0, 2.8, 6.2, 3.4, 0]]);
doors = [[22.4, 1, 3.4, 7.6, 0, 0], [14, 2, 6.4, 7.4, 1, 0], [57, 1, 3.4, 7.4, 0, 0], [19, 0, 3.4, 7.6, 0, 0], [56, 0, 5, 7.6, 1, 0]];
bays  = [[BX, 1, 10, 3.6, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [], plat = [-24, 112, 14, 0.5], main = 0,
      rooms = [[0, 26.6, 0], [26.6, 23.6, 1], [50.2, 11.9, 2]]);
if (DEPOT_ROOF) { paint("roof") { fbox(49, W / 2 - 1.1, 14, 2.2, 2.2, 8.6); fbox(48.8, W / 2 - 1.3, 22.4, 2.6, 2.6, 0.4); } }     // red brick chimney
g_belt(blocks, 0, 0.5, 1.5, wins, doors, bays);
for (o = wins) on_face(blocks[0], o[0], o[1]) paint("stone") translate([-ft(o[2] / 2 + 0.3), ft(o[4] - 0.65), 0]) cube([ft(o[2] + 0.6), ft(0.4), ft(0.3)]);
// gray name boards with dark letters on both ends
if (DEPOT_ROOF) for (e = [2, 3]) on_face(blocks[0], W / 2, e) { paint("sash") translate([-ft(6.3), ft(10.35), 0]) cube([ft(12.6), ft(1.6), ft(0.2)]); paint("trim") translate([-ft(6.15), ft(10.5), 0]) cube([ft(12.3), ft(1.3), ft(0.27)]);
    paint("sash") translate([0, ft(10.75), ft(0.26)]) linear_extrude(ft(0.1)) resize([ft(11.2), ft(0.8)]) text("WISCONSIN DELLS", size = 10, font = ":style=Bold", halign = "center"); }
