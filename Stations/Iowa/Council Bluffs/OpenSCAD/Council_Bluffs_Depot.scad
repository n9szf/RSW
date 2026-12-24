// =====================================================================
//  COUNCIL BLUFFS, IA DEPOT (1899, Chicago, Rock Island & Pacific; used by the Milwaukee Road from about 1939 to about 1970)
//  Rib Side Works.  Rev 2, 23 Dec 2026 - rev 1 was a guessed first shape, kept in Notes.
//  Evidence: PHOTOGRAPHS - colour views of all four sides, 2000s-2024, one from the air; satellite view for the footprint; National Register form 95000856
//            (materials, room order, tower, porte-cochere, breezeway).  No drawing found.
//  Shape: waiting-room block 72 x 31.5 ft and baggage block 57 x 25 ft in line, joined by an open breezeway, under red tile hip roofs; twelve-sided
//  two-storey tower on the track side; drive-through porch with three arches on the street side.  152 ft over the roofs.
//  Sizes +/- 1 ft (camera fitted to the photographs); eave edge 13 ft, main ridge 29 ft, tower about 37 ft.
//  Drawn as built, with the breezeway open (the railroad bricked it in in 1954).
//  ESTIMATE: exact ends of the breezeway, street-side openings behind the porch, baggage room openings (+/- 3 ft), rooms.  Rooftop ROCK ISLAND LINES sign left off.
//  x = 0 is the southeast (women's or men's waiting room) end.
//  Not checked for print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: photographs.  Dark red rough brick below, buff brick above.  "chimney" paint is used for the dark red brick.
COL_BRICK = "#C3A06A"; COL_ROOF = "#A9533F"; COL_TRIM = "#6A302C"; COL_STONE = "#C4AEA2"; COL_DOOR = "#6A302C"; COL_SASH = "#6A302C";
PAINTS = [["walls", COL_BODY], ["stucco", COL_STUC], ["brick", COL_BRICK], ["stone", COL_STONE], ["trim", COL_TRIM], ["roof", COL_ROOF], ["glass", COL_GLASS],
          ["doors", COL_DOOR], ["foundation", COL_FOUND], ["platform", "#7C5148"], ["chimney", "#6F3431"], ["sash", COL_SASH]];
FLOOR = 0.7; WAIN = 4;
L = 72.2; W = 31.5; O = 5.6; EZ = 13; R = 0.75; PL = 14;             // waiting-room block
SX = 90; SL = 56.8; SY = 3.8; SW = 25.3;                              // baggage block
RB = 6.8;                                                             // top of the dark red brick
TX = 37.5; TY = 31; TR = 6; TZ = 22.3;                                // tower
A = [0, L, 0, W, PL, R, 5, O, 2]; S = [SX, SL, SY, SW, PL, R, 5, O, 2];
BIG = [[12.3, 1], [61, 1], [12.3, 0], [61, 0]]; BIGE = [24, 8];         // large three-part windows
DR = [[22.8, 1], [52, 1], [22.8, 0], [52, 0]];
SM = [[135, 1], [102, 1], [135, 0], [102, 0]];                          // small high baggage-room windows
SD = [[118, 1], [118, 0]];
depot(blocks = [A, S],
  wins = concat([for (b = BIG) [b[0], b[1], 5.1, 7.4, 3.4, 0]], [for (y = BIGE) [y, 2, 5.1, 7.4, 3.4, 0]], [[34, 0, 2.2, 3.4, 7.2, 0], [41, 0, 2.2, 3.4, 7.2, 0], [TX, 1, 7, 7, 3.4, 0]],
                [for (b = SM) [b[0], b[1], 2.7, 3.6, 7.1, 1]], [[10, 3, 2.7, 3.6, 7.1, 1], [23, 3, 2.7, 3.6, 7.1, 1]]),
  doors = concat([for (d = DR) [d[0], d[1], 3.2, 7.6, 0, 0]], [for (d = SD) [d[0], d[1], 6.4, 8, 2, 1]], [[W / 2, 3, 3.2, 7.4, 0, 0], [SY + SW / 2, 2, 6, 8, 2, 1]]),
  rooms = [[0, 29, 0], [29, 17, 1], [46, 26.2, 4]], plat = [-12, 176, 16, 0.4]);
for (b = BIG) on_face(A, b[0], b[1]) tri(); for (y = BIGE) on_face(A, y, 2) tri();
module tri() paint("sash") { for (x = [-1.35, 1.35]) translate([ft(x - 0.12), ft(3.4), 0]) cube([ft(0.24), ft(7.4), ft(0.26)]); translate([-ft(2.55), ft(8.6), 0]) cube([ft(5.1), ft(0.24), ft(0.26)]); }
// dark red rough brick base, a little thicker at the foot, cut away at the openings
module base(B, cuts) paint("chimney") difference() {
    hull() { fbox(B[0] - 0.45, B[2] - 0.45, 0.4, B[1] + 0.9, B[3] + 0.9, 0.1); fbox(B[0] - 0.18, B[2] - 0.18, RB - 0.1, B[1] + 0.36, B[3] + 0.36, 0.1); }
    fbox(B[0] + 0.02, B[2] + 0.02, 0, B[1] - 0.04, B[3] - 0.04, 9);
    for (c = cuts) if (c[1] < 2) fbox(c[0] - c[2] / 2, c[1] ? B[2] + B[3] - 1 : B[2] - 1, c[3], c[2], 2, 9); else fbox(c[1] == 2 ? B[0] - 1 : B[0] + B[1] - 1, c[0] - c[2] / 2, c[3], 2, c[2], 9);
}
base(A, concat([for (b = BIG) [b[0], b[1], 5.8, 3.05]], [for (y = BIGE) [y, 2, 5.8, 3.05]], [for (d = DR) [d[0], d[1], 3.9, 0.3]], [[W / 2, 3, 3.9, 0.3], [TX, 1, 11, 0.3]]));
base(S, concat([for (d = SD) [d[0], d[1], 7.1, 0.3]], [[SY + SW / 2, 2, 6.7, 0.3]]));
// tower: twelve sides, buff brick to the ground, windows on the five faces toward the track
module pw(r, h) rotate([0, 0, 15]) cylinder(r = ft(r / cos(15)), h = ft(h), $fn = 12);
module at_face(a, z = 0) translate([ft(TX), ft(TY), 0]) rotate([0, 0, a]) translate([0, ft(TR) + 0.01, 0]) rotate([90, 0, 180]) children();
paint("brick") difference() {
    translate([ft(TX), ft(TY), ft(0.4)]) pw(TR, TZ - 0.4);
    translate([ft(TX), ft(TY), ft(FLOOR)]) pw(TR - 0.8, TZ - FLOOR - 0.6);
    fbox(TX - 10, TY - 10, 0, 20, 10.4, EZ - 0.4);
    for (a = [-60 : 30 : 60]) { at_face(a) translate([-ft(1.05), ft(3.2), -ft(1.5)]) cube([ft(2.1), ft(7.6), ft(2)]); at_face(a) translate([-ft(1), ft(17), -ft(1.5)]) cube([ft(2), ft(4.2), ft(2)]); }
}
for (a = [-60 : 30 : 60]) { at_face(a) window(2.1, 7.6, 3.2); at_face(a) window(2, 4.2, 17); }
paint("chimney") intersection() { translate([ft(TX), ft(TY), ft(0.3)]) difference() { pw(TR + 0.25, 2); translate([0, 0, -1]) pw(TR - 0.02, 5); } fbox(TX - 10, W, 0, 20, 20, 10); }
if (DEPOT_ROOF) {
    paint("roof") difference() { union() { roof_solid(-O, L + 2 * O, -O, W + 2 * O, EZ, R, 0);
                    roof_solid(38, SX + SL + O - 38, SY - O, SW + 2 * O, EZ, R, 0);
                    roof_solid(19.3, 34.5, -18.4, 48, EZ, R, 0); }
        translate([ft(TX), ft(TY), 0]) pw(TR - 0.4, 24); }
    paint("trim") { difference() { fbox(-O, -O, EZ - 0.6, L + 2 * O, W + 2 * O, 0.62); translate([ft(TX), ft(TY), 0]) pw(TR - 0.5, 24); }
                    fbox(L + O, SY - O, EZ - 0.6, SX + SL - L, SW + 2 * O, 0.62); fbox(19.3, -18.4, EZ - 0.6, 34.5, 13, 0.62); }
    paint("trim") translate([ft(TX), ft(TY), ft(TZ - 0.9)]) { pw(TR + 0.3, 0.5); translate([0, 0, ft(0.5)]) pw(TR + 1.4, 0.8); }
    paint("roof") translate([ft(TX), ft(TY), ft(TZ + 0.35)]) rotate([0, 0, 15]) cylinder(r1 = ft(7.75), r2 = ft(0.35), h = ft(12.9), $fn = 12);
    paint("roof") { translate([ft(TX), ft(TY), ft(TZ + 13)]) cylinder(r1 = ft(0.55), r2 = ft(0.08), h = ft(1.8), $fn = 12);
        fbox(15.7, W / 2 - 0.3, 28.9, 40.8, 0.6, 0.75); fbox(60, SY + SW / 2 - 0.3, 26.55, 74.2, 0.6, 0.75); fbox(36.25, -1.2, 25.85, 0.6, 9, 0.75); }        // ridge tiles
}
// curved eave braces
module brace() paint("trim") rotate([90, 0, 90]) translate([0, 0, -ft(0.2)]) linear_extrude(ft(0.4)) difference() {
    polygon([for (p = [[0, 6.6], [0.45, 6.6], [4.9, 11.6], [4.9, 12.4], [0, 12.4]]) [ft(p[0]), ft(p[1])]]);
    polygon([for (p = [[0.45, 11.9], [0.45, 7.9], [1.1, 9.4], [2.2, 10.7], [4, 11.9]]) [ft(p[0]), ft(p[1])]]); }
for (x = [0.4, 8.4, 16.5, 28, 47, 56.8, 65.5, 71.8]) translate([ft(x), ft(W), 0]) brace();
for (x = [0.4, 8.4, 16.5, 56.8, 65.5, 71.8]) translate([ft(x), 0, 0]) rotate([0, 0, 180]) brace();
for (y = [0.4, 12, 19.7, W - 0.4]) translate([0, ft(y), 0]) rotate([0, 0, 90]) brace();
for (x = [90.4, 97, 108, 128, 140, 146.4]) { translate([ft(x), ft(SY + SW), 0]) brace(); translate([ft(x), ft(SY), 0]) rotate([0, 0, 180]) brace(); }
for (y = [SY + 0.4, SY + 9.8, SY + 16, SY + SW - 0.4]) translate([ft(SX + SL), ft(y), 0]) rotate([0, 0, -90]) brace();
// drive-through porch
module arch(x) { fbox(x - 2.9, -20, RB - 2.4, 5.8, 8, 3.6); translate([ft(x), -ft(12), ft(RB + 1.2)]) rotate([90, 0, 0]) cylinder(r = ft(2.9), h = ft(8), $fn = 40); }
module porch(t, z, h) difference() { union() { fbox(21.6 - t, -16.2 - t, z, 29.9 + 2 * t, 1.5 + 2 * t, h); for (x = [21.6, 49.7]) fbox(x - t, -16.2 - t, z, 1.8 + 2 * t, 3 + 2 * t, h); } for (x = [28.3, 36.55, 44.8]) arch(x); }
paint("brick") porch(0, 0.4, 12.1); paint("chimney") porch(0.2, 0.4, RB - 0.4);
paint("stone") for (x = [28.3, 36.55, 44.8]) fbox(x - 3.2, -16.6, RB - 2.8, 6.4, 2.3, 0.42);
paint("platform") { fbox(L, 0, 0, SX - L, W, 0.6); }
paint("chimney") { fbox(108.3, SY + SW / 2 - 1.7, 22, 3.4, 3.4, 10.4); fbox(108, SY + SW / 2 - 2, 31.8, 4, 4, 0.8); }
for (e = [0, 1]) translate([ft(e ? SX + SL + O - 0.4 : -O + 0.4), ft(e ? SY + 9 : 13), 0]) rotate([90, 0, e ? 90 : -90]) {
    paint("stucco") translate([-ft(5.6), ft(11.1), 0]) cube([ft(11.2), ft(1.3), ft(0.2)]);
    paint("trim") translate([0, ft(11.75), ft(0.2)]) linear_extrude(ft(0.1)) text("COUNCIL BLUFFS", size = ft(0.72), halign = "center", valign = "center", font = "Liberation Sans:style=Bold"); }
