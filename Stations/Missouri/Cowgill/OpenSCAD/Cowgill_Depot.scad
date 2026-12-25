// =====================================================================
//  MILWAUKEE ROAD - COWGILL, MO DEPOT
//  Rib Side Works.  REV 2, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: an old postcard (about 1913): a one-storey freight wing with its gable end toward the viewer, a freight door in the middle of that end under a transom and a COWGILL name board, and a taller two-storey gabled part behind it with a chimney at the ridge and one upper window over the wing.
//  The version before it is kept as Notes/Cowgill_Depot_rev1.scad.
//  ESTIMATE: every size (matched by eye to the doors, and to the like depot at Newtown), the town side, what the postcard hides, the rooms and colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[0, 28, 0, 24, 12.5, 0.5, 5, 2, 0], [28, 28, 0, 24, 20.5, 0.45, 5, 2, 0]];
wins   = [[20, 1, 2.8, 6, 3.9, 0], [33, 1, 2.8, 4.4, 14, 1], [42, 1, 2.8, 4.4, 14, 1], [51, 1, 2.8, 4.4, 14, 1], [17, 3, 2.8, 6, 3.9, 1], [7, 3, 2.8, 6, 3.9, 1], [17, 3, 2.8, 4.6, 14, 1], [7, 3, 2.8, 4.6, 14, 1], [42, 0, 2.8, 6, 3.9, 1], [42, 0, 2.8, 4.4, 14, 1]];
doors  = [[9, 1, 7, 8, 2, 0], [33, 1, 3.2, 7, 0, 1], [51, 1, 3.2, 7, 0, 1], [12, 2, 7, 8, 2, 0], [9, 0, 7, 8, 2, 0]];
bays   = [[42, 1, 8, 2.5, 1]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[44, 12, 28.9]],
      plat  = [-8, 72, 12, 0.6],
      main  = 1, rooms = [[0, 9.33, 6], [9.33, 9.33, 1], [18.67, 9.33, 0]]);
x_roof(blocks[0], 1, 2, 0, [blocks[1]], true, false);
x_eave(blocks[0], 2, 27);
x_roof(blocks[1], 1, 0, 2, [blocks[0]], true, true);
x_eave(blocks[1], 30, 55);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[1], 12);
x_lid(blocks, bays);
// upper window in the end wall, above the freight wing (postcard), the transom over the end door and the name board
if (DEPOT_ROOF) on_face([28, 28, 0, 24], 7, 2) window(2.4, 3.2, 16.6);
on_face(blocks[0], 12, 2) translate([-ft(3.5), ft(9.75), 0]) { paint("glass") cube([ft(7), ft(1), ft(0.08)]); paint("sash") for (q = [0, 1.73, 3.46, 5.2, 6.9]) translate([ft(q), 0, 0]) cube([ft(0.12), ft(1), ft(0.2)]); }
module board(b, e, y, z, w, name, h = 1.5) if (DEPOT_ROOF) on_face(b, y, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, font = ":style=Bold", halign = "center"); }
board(blocks[0], 2, 12, 11.6, 9, "COWGILL", 1.4);
