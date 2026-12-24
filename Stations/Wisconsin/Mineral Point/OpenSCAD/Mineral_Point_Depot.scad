// =====================================================================
//  MILWAUKEE ROAD - MINERAL POINT, WI DEPOT (1856-57, Mineral Point Railroad; stonemasons John Toay and Philip Allen)
//  Rib Side Works.  Rev 2, 23 Dec 2026 - rev 1 was a guessed first shape, kept in Notes.
//  Evidence: PHOTOGRAPHS - ICC photographs 179 and 180 of 9 June 1919 (MPL 7478); two colour photographs (street side, track side); satellite view for
//            the footprint.  No drawing found.
//  Sizes: 49.5 x 30.7 ft over the stone, eave edge about 18 ft, ridge about 25.7 ft (camera fitted to two photographs, satellite scale checked), +/- 1 ft.
//  Openings on the street side, track side and south end are measured from the photographs.  The north end is copied from the 1919 picture's end wall.
//  ESTIMATE: rooms.  The upstairs rooms are not drawn.  Doors follow the 2000-04 restoration.
//  x = 0 is the NORTH end.
//  Not checked for print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: yellow-buff limestone, cream joinery, dark weathered shingles (photographs, 2010s-2022)
COL_STONE = "#C2AC7C"; COL_TRIM = "#CFCDB8"; COL_DOOR = "#D6D8C8"; COL_ROOF = "#4A4641"; COL_BRICK = "#8A4433"; COL_SASH = "#CFCDB8";
FLOOR = 0.7; GABLE_OUT = 1.6;
L = 49.5; W = 30.7; PL = 18.7; R = 0.445;
// round-arched doorway: glazed double doors, half-round fanlight, ring of cut stones
module arch_door(w = 4.3, h = 6) {
    translate([0, ft(FLOOR + h), 0]) {
        paint("glass") half() cylinder(r = ft(w / 2), h = ft(0.08), $fn = 40);
        paint("sash") { half() difference() { cylinder(r = ft(w / 2 + 0.05), h = ft(0.25), $fn = 40); translate([0, 0, -1]) cylinder(r = ft(w / 2 - 0.25), h = ft(1), $fn = 40); }
                         for (a = [36, 72, 108, 144]) rotate([0, 0, a]) translate([0, -ft(0.06), 0]) cube([ft(w / 2 - 0.1), ft(0.12), ft(0.16)]); }
        paint("foundation") half() difference() { cylinder(r = ft(w / 2 + 1.05), h = ft(0.16), $fn = 40); translate([0, 0, -1]) cylinder(r = ft(w / 2 + 0.05), h = ft(1), $fn = 40); }
    }
    translate([-ft(w / 2), ft(FLOOR), 0]) {
        paint("doors") cube([ft(w), ft(h), ft(0.15)]);
        paint("trim") { translate([ft(w / 2 - 0.08), 0, 0]) cube([ft(0.16), ft(h), ft(0.24)]); translate([0, ft(h - 0.2), 0]) cube([ft(w), ft(0.3), ft(0.3)]);
                        for (x = [0, w - 0.2]) translate([ft(x), 0, 0]) cube([ft(0.2), ft(h), ft(0.24)]); }
        paint("glass") for (x = [0.45, w / 2 + 0.3]) translate([ft(x), ft(2.7), ft(0.13)]) cube([ft(w / 2 - 0.75), ft(2.9), ft(0.06)]);
    }
}
module half() intersection() { children(); translate([-ft(9), 0, -1]) cube([ft(18), ft(9), ft(3)]); }
UP = [11.9, 4.9];                              // upstairs windows: sill, height
B = [0, L, 0, W, PL, R, 1, 1.7, 3];
depot(blocks = [B],
  wins = [for (x = [9.8, 20.2, 30.6, 40.5]) [x, 0, 2.7, UP[1], UP[0]], for (x = [8.8, 27.3, 43]) [x, 1, 2.7, UP[1], UP[0]],
          for (x = [17.9, 34.5]) [x, 1, 2.6, 5.4, 2.7],
          for (s = [2, 3], y = [9.2, 21.5]) [y, s, 3, 5.4, 2.7], for (s = [2, 3], y = [9.2, 21.5]) [y, s, 3, UP[1], UP[0]]],
  doors = [[42.7, 0, 2.7, 6.1, 0]],
  rooms = [[0, 21, 0], [21, 10, 1], [31, 18.5, 3]],
  plat = [-62, 175, 8, 0.5]);
for (x = [17.1, 33.6]) on_face(B, x, 0) arch_door();
for (x = [8.2, 26.3, 42.8]) on_face(B, x, 1) arch_door();
paint("foundation") difference() { fbox(-0.12, -0.12, 10.4, L + 0.24, W + 0.24, 0.4); fbox(0.1, 0.1, 10, L - 0.2, W - 0.2, 2); }        // string course
for (x = [9.7, 34.3], y = [3.4, W - 3.4]) paint("chimney") { fbox(x - 1.2, y - 1.2, 18, 2.4, 2.4, 9.6); fbox(x - 1.45, y - 1.45, 26.9, 2.9, 2.9, 0.5); fbox(x - 1.3, y - 1.3, 27.4, 2.6, 2.6, 0.7); }
for (s = [3]) on_face(B, W / 2, s) { paint("trim") translate([-ft(3.6), ft(9.1), 0]) cube([ft(7.2), ft(1.1), ft(0.2)]);
    paint("roof") translate([0, ft(9.65), ft(0.15)]) linear_extrude(ft(0.12)) text("MINERAL POINT", size = ft(0.55), halign = "center", valign = "center", font = "Liberation Sans:style=Bold"); }
