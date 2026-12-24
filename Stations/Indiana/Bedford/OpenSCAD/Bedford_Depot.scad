// =====================================================================
//  MILWAUKEE ROAD - BEDFORD, IND. DEPOT (1899, Southern Indiana Railway)
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the first shape is in Notes.
//  KNOWN: 27 x 132 ft (the building movers, 2016); rock-faced limestone; red tile roof; centre gable with
//   finial and small carved-stone dormers; it still stands at 14th and J Streets.
//  FROM PHOTOGRAPHS: every opening on the track side (places worked out from the 132 ft length), roof, dormers, eaves, end windows.
//  ESTIMATE: heights (from door and window sizes), roof slope, the town side (drawn like the track side), rooms.
//  COLOURS: as restored.  Data in feet: x along the track, low x = right-hand end seen from the track,
//  y = 0 town side, track side +y.  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STONE = "#CFC6B0"; COL_ROOF = "#8E3B34"; COL_TRIM = "#6E5A2C"; COL_DOOR = "#86702F"; COL_SASH = "#6E5A2C"; COL_PLAT = "#8A5A4E";
FLOOR = 0.8;
L = 132; W = 27; OV = 5;
blocks = [[0, L, 0, W, 14.5, 0.5, 3, OV, 3]];
A = [["w", 6.5], ["d", 13], ["w", 19.7], ["w", 26.9], ["d", 33.7], ["w", 42.3], ["D", 50.1], ["w", 57.6], ["w", 66.3], ["w", 75.3], ["D", 83], ["w", 90.4], ["d", 99.2], ["w", 105.8], ["w", 113.1], ["B", 123.6]];   // from the left-hand end
function a_win(s) = [for (a = A) if (a[0] == "w") [L - a[1], s, 3.8, 5.8, 3.4]];
function a_door(s) = [for (a = A) if (a[0] != "w") a[0] == "d" ? [L - a[1], s, 3.2, 7.2, 0] : a[0] == "D" ? [L - a[1], s, 4, 7.2, 1] : [L - a[1], s, 6, 8.6, 1]];
wins  = concat(a_win(0), a_win(1), [for (s = [2, 3], y = [8, 19]) [y, s, 3.8, 5.8, 3.4]]);
doors = concat(a_door(0), a_door(1));
depot(blocks = blocks, wins = wins, doors = doors, chims = [], plat = [-12, 156, 14, 0.4],
      rooms = [[0, 24, 2], [24, 34, 0], [58, 16, 1], [74, 34, 4], [108, 24, 2]]);
for (w = wins) on_face(blocks[0], w[0], w[1]) paint("sash") translate([-ft(0.15), ft(w[4]), 0]) cube([ft(0.3), ft(w[3]), ft(0.25)]);      // the windows are in pairs
paint("stone") difference() { fbox(-0.2, -0.2, 0.3, L + 0.4, W + 0.4, 0.5); fbox(0.1, 0.1, 0, L - 0.2, W - 0.2, 2); for (d = doors) on_face(blocks[0], d[0], d[1]) translate([-ft(d[2] / 2 + 0.4), 0, -ft(1)]) cube([ft(d[2] + 0.8), ft(2), ft(2)]); }
SOF = 14.5 - OV * 0.5 - 0.6;
for (s = [0, 1]) g_brk(blocks[0], s, 4, L - 4, 7.75, SOF, 4, 1.5);
for (s = [2, 3]) g_brk(blocks[0], s, 3.5, W - 3.5, 6.67, SOF, 4, 1.5);
for (s = [0, 1]) { y = s ? W + 0.1 : -0.1;
    g_at(66, y, s) g_stone(12.2, 13.5, 17.4, 28.6, 13.65, [6.2, 5.2, 17.2, 4], true);
    for (x = [32, 100]) g_at(x, y, s) g_stone(5.6, 13.5, 18.4, 23.6, 11, [6.4, 2.4, 16.4, 5]); }
for (s = [2, 3]) g_at(s == 2 ? -0.1 : L + 0.1, W / 2, s) g_stone(5.6, 13.5, 18.4, 23.6, 11, [6.4, 2.4, 16.4, 5]);
