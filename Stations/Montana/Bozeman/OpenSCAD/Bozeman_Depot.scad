// =====================================================================
//  MILWAUKEE ROAD - BOZEMAN, MONT. PASSENGER STATION (Gallatin Valley Ry, 1911; J. A. Lindstrand, architect)
//  Rib Side Works, 24 Dec 2026.  First model.
//  EVIDENCE: Gallatin Valley Ry Engineering Dept drawings B-958 to B-961 and on, Sept 1911, ICC no. 16-80, sheets 2-5 (floor plan, elevations,
//   section) at the Milwaukee Public Library, digital items 8033-8040 (also album sheet 73); photographs on montanahistoriclandscape.com and ediblebozeman.com.
//  WRITTEN ON THE DRAWINGS: 95 ft 8 x 26 ft, ticket office 15 ft wide standing out 3 ft 6, place and width of every opening, window heights,
//   roof height 9 ft 6 above the ceiling line.  SCALED: eaves, chimney, brick panels.  ESTIMATE: furniture; colours by eye from a photograph.
//  Sheets are in copyright: used to model from, not copied into RSW.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BRICK = "#A8623F"; COL_STONE = "#CFC7B6"; COL_FOUND = "#BDB6A8"; COL_ROOF = "#8C8780"; COL_TRIM = "#D9D3C4"; COL_SASH = "#5B3A2A"; COL_DOOR = "#6A4530";
DEPOT_BRACKETS = false; FLOOR = 0.9; H = 14.7; R = 0.46; OV = 4.4; L = 95.667;
blocks = [[0, L, 0, 26, H, R, 0, OV, 2], [34.583, 15, 25, 4.5, 12.6, 0, 5, 0, 2]];
SL = 3.9; WH = 6.4;       // window sill and height
wins = concat([for (c = [11.17, 16.0, 20.83]) [c, 1, c == 16 ? 3.9 : 3.4, WH, SL, 0]], [for (c = [59.9, 63.4]) [c, 1, 3, WH, SL, 0]], [for (c = [38.8, 42.08, 45.36]) [c, 1, c == 42.08 ? 3.6 : 2.6, WH, SL, 1]],
    [for (s = [2, 3], y = [27.96]) [y, s, 1.6, WH, SL, 1]],
    [for (c = [11.17, 16, 20.83, 55.42, 60.25, 65.08]) [c, 0, (c == 16 || c == 60.25) ? 3.9 : 3.4, WH, SL, 0]], [for (c = [36, 48]) [c, 0, 3.6, 4.4, 5.9, 0]],
    [for (y = [8.17, 13, 17.83]) [y, 2, y == 13 ? 4 : 3.5, WH, SL, 0]], [for (y = [8.17, 13, 17.83]) [y, 3, y == 13 ? 4 : 3.5, 2.4, 7.9, 0]]);
doors = [[28.58, 1, 6.33, 7.2, 1, 0], [55.42, 1, 6.33, 7.2, 1, 0], [82.67, 1, 7, 9.2, 2, 0], [82.67, 0, 7, 9.2, 2, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = [], chims = [], plat = [-20, 136, 20, 0.35], main = 0, rooms = [[0, 32, 0], [32, 18, 1], [50, 19.7, 0], [69.7, 25.9, 2]]);
if (DEPOT_ROOF) { paint("brick") fbox(70, 11.4, 14, 4, 3.2, 9.4); paint("stone") fbox(69.7, 11.1, 23.4, 4.6, 3.8, 0.7); }
g_belt(blocks, 0, 3.2, 0.7, wins, doors, []); g_belt(blocks, 1, 3.2, 0.7, wins, doors, []);
paint("foundation") for (B = blocks) difference() { fbox(B[0] - 0.15, B[2] - 0.15, 0, B[1] + 0.3, B[3] + 0.3, 0.9); fbox(B[0] + 0.3, B[2] + 0.3, -1, B[1] - 0.6, B[3] - 0.6, 9); for (o = doors) on_face(blocks[0], o[0], o[1]) translate([-ft(o[2] / 2), 0, -ft(1)]) cube([ft(o[2]), ft(9), ft(2)]); }
for (s = [0, 1]) on_face(blocks[0], 82.67, s) { paint("doors") translate([-ft(3.45), ft(FLOOR), 0]) cube([ft(6.9), ft(9.15), ft(0.27)]);      // paneled pair
    paint("trim") { translate([-ft(0.07), ft(FLOOR), 0]) cube([ft(0.14), ft(9.15), ft(0.33)]); for (z = [0, 2.6, 8.6]) translate([-ft(3.45), ft(FLOOR + z), 0]) cube([ft(6.9), ft(0.45), ft(0.31)]); } }
// course of bricks on end over the openings, brick frames and panels
module ring(B, z, h, g) difference() { fbox(B[0] - g, B[2] - g, z, B[1] + 2 * g, B[3] + 2 * g, h); fbox(B[0] + 0.1, B[2] + 0.1, z - 1, B[1] - 0.2, B[3] - 0.2, h + 2); }
paint("chimney") { ring(blocks[0], 10.7, 0.75, 0.12); ring(blocks[1], 10.7, 0.75, 0.12); }
module frame(w, h, z) paint("chimney") difference() { translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.14)]); translate([-ft(w / 2 - 0.65), ft(z + 0.65), -1]) cube([ft(w - 1.3), ft(h - 1.3), ft(1)]); }
for (o = [[4.6, 1, 5], [91, 1, 5], [75, 1, 5.3], [4.6, 0, 5], [91, 0, 5], [3.4, 2, 3.6], [22.6, 2, 3.6], [3.4, 3, 3.6], [22.6, 3, 3.6]]) on_face(blocks[0], o[0], o[1]) frame(o[2], 3.6, 5.6);
for (c = [36, 48.2]) on_face(blocks[1], c, 1) paint("chimney") translate([-ft(0.75), ft(4.4), 0]) cube([ft(1.5), ft(5), ft(0.12)]);
for (c = [24, 33.2, 50.8, 60.2 - 0.2 - 0]) if (c < 55) on_face(blocks[0], c, 1) paint("chimney") { translate([-ft(0.8), ft(8.7), 0]) cube([ft(1.6), ft(1), ft(0.2)]); translate([-ft(0.4), ft(5.6), 0]) cube([ft(0.8), ft(3.2), ft(0.16)]); }
paint("foundation") for (c = [28.58, 55.42], i = [0, 1]) fbox(c - 4.4 - i, 26, 0, 8.8 + 2 * i, 3 + i, 0.9 - i * 0.4);
