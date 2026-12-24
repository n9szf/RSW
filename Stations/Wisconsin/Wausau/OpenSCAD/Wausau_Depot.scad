// =====================================================================
//  MILWAUKEE ROAD - WAUSAU, WI PASSENGER STATION (1901-02, Frost & Granger, Chicago)
//  Rib Side Works.  Rev 2, 23 Dec 2026 - rev 1 was a guessed first shape, kept in Notes.
//  Evidence: COMPANY DRAWINGS - Frost & Granger, 1901, drawing A 4027 sheets 1 and 2 (MPL 7751 track elevation, end elevation, floor plan; MPL 7750 town
//            elevation).  Lengths are the figures written on the plan (142 ft 10 in overall).  Heights scaled from the elevations, +/- 0.5 ft.
//            Checked against ICC photographs 195 and 196 of 1919 (MPL 7513, 7502).  Colours from photographs of 2017-2021.
//  ESTIMATE: brackets simplified, steps, furniture.  Arched attic windows drawn with a half-round head.  Built as drawn: no separate baggage building.
//  x = 0 is the open-porch end (the right-hand end seen from the track).
//  Not checked for print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BRICK = "#7A4034";
COL_ROOF  = "#6B5B50";
COL_TRIM  = "#6E6F6C";
COL_STONE = "#B9AE9B";
FLOOR = 1.6; WAIN = 3;
TF = 32.33;                                    // track face of the big piers; town face is y = 0
PX = [35, 106.33];                             // outside faces of the two parapet walls
RY = 16.2; RZ = 27; EZ = 10.9;                 // main ridge, eave height
WY = 19.4; WZ = 20;                            // wing ridge
module ext(x, l, P) translate([ft(x), 0, 0]) rotate([90, 0, 90]) linear_extrude(ft(l)) polygon([for (p = P) [ft(p[0]), ft(p[1])]]);
MAIN = [[-3.9, EZ], [2.8, 13.6], [RY, RZ], [29.6, 13.6], [35.6, EZ]];        // steep slate roof with a flatter skirt
module main_roof() {
    paint("roof") ext(PX[0] + 1.5, PX[1] - PX[0] - 3, concat(MAIN, [[35.6, EZ - 0.35], [29.6, 13], [RY, RZ - 0.8], [2.8, 13], [-3.9, EZ - 0.35]]));
    paint("trim") { fbox(PX[0], -3.9, EZ - 0.9, PX[1] - PX[0], 5.9, 0.55); fbox(PX[0], 30.2, EZ - 0.9, PX[1] - PX[0], 5.4, 0.55); }
    paint("trim") fbox(PX[0] + 1.9, RY - 0.25, RZ - 0.1, PX[1] - PX[0] - 3.8, 0.5, 0.35);
}
module wing_roof(x0, l, end) intersection() {                                // hip roof; the inner end is cut at the parapet wall
    union() {
        paint("roof") roof_solid(x0, l, 3.3, 32.3, EZ, 0.56, 0, 0.5);
        paint("trim") fbox(x0, 3.3, EZ - 0.9, l, 32.3, 0.9);
        paint("trim") { fbox(x0 + 16.1, WY - 0.25, WZ + 0.2, l - 32.2, 0.5, 0.4); translate([ft(end), ft(WY), ft(WZ + 0.1)]) cylinder(h = ft(1.6), r1 = ft(0.9), r2 = ft(0.2), $fn = 12); }
    }
    fbox(end < 50 ? -10 : PX[1] - 0.1, -10, 0, end < 50 ? PX[0] + 10.1 : 60, 60, 40);
}
module parapet(x) {                                                           // 1 ft 11 in brick wall with stone coping, big piers at its foot
    P = [[0, 0.5], [TF, 0.5], [TF, 14.8], [30.3, 14.8], [RY, 28.9], [2.1, 14.8], [0, 14.8]];
    paint("brick") difference() { ext(x, 1.9, P); if (x < 50) fbox(x - 1, 10, FLOOR, 4, 18.8, 8.4); }
    paint("stone") { ext(x - 0.15, 2.2, [[30.3, 14.8], [RY, 28.9], [2.1, 14.8], [1.6, 14.8], [RY, 29.6], [30.8, 14.8]]);
                     for (y = [-0.3, TF - 2.2]) fbox(x - 0.3, y, 14.5, 2.5, 2.5, 0.6); }
}
module arch_win(w, h, sill) { window(w, h, sill); paint("glass") translate([0, ft(sill + h + 0.4), 0]) intersection() { circle_plate(w / 2, 0.1); translate([-ft(9), 0, -1]) cube([ft(18), ft(9), ft(1)]); }
    paint("stone") translate([0, ft(sill + h + 0.4), 0]) intersection() { difference() { circle_plate(w / 2 + 0.55, 0.16); translate([0, 0, -1]) circle_plate(w / 2, 1); } translate([-ft(9), 0, -1]) cube([ft(18), ft(9), ft(1)]); } }
module circle_plate(r, t) cylinder(r = ft(r), h = ft(t), $fn = 28);
module dormer(s, yw, apex, base) {                                            // s = 1 track, 0 town; brick gable flush with the ticket-office / vestibule wall
    c = 71.67; hw = 12.2; gw = 19.33; r = (apex - base) / hw; pl = base + (hw - gw / 2) * r;
    y0 = s ? RY : yw - 1.6; d = s ? yw + 1.6 - RY : RY - yw + 1.6;
    module under() ext(c - 14, 28, [[2.8, 0], [2.8, 13.3], [RY, RZ - 0.4], [29.6, 13.3], [29.6, 0]]);
    paint("roof") difference() { roof_solid(c - hw, 2 * hw, y0, d, base, r, 2, 0.5); under(); }
    paint("trim") translate([0, 0, -ft(1.1)]) roof_solid(c - hw, 2 * hw, s ? yw + 1.1 : yw - 1.65, 0.55, base, r, 2, 1.5);
    paint("brick") { fbox(c - gw / 2, s ? yw - 0.75 : yw, 11.6, gw, 0.75, pl - 11.6);
        translate([ft(c - gw / 2), ft(s ? yw : yw + 0.75), ft(pl)]) rotate([90, 0, 0]) linear_extrude(ft(0.75)) polygon([[0, -0.01], [ft(gw), -0.01], [ft(gw / 2), ft(r * gw / 2)]]); }
    for (k = [-1, 1]) translate([ft(c + k * 2.1), ft(yw) + (s ? 0.01 : -0.01), 0]) rotate([90, 0, s ? 180 : 0]) arch_win(2.33, 2.7, s ? 17.4 : 17.2);
    translate([ft(c), ft(yw) + (s ? 0.01 : -0.01), ft(s ? 14.9 : 14.9)]) rotate([90, 0, s ? 180 : 0]) {
        paint("stone") translate([-ft(4.4), 0, 0]) cube([ft(8.8), ft(1.5), ft(0.25)]);
        paint("trim") translate([0, ft(0.75), ft(0.2)]) linear_extrude(ft(0.15)) text("WAUSAU", size = ft(0.95), halign = "center", valign = "center", font = "Liberation Sans:style=Bold"); }
}
module steps(x, s, r = 4.2) paint("foundation") for (k = [0, 1]) translate([ft(x), ft(s ? 30.25 : 0), 0]) intersection() { cylinder(r = ft(r - k * 1.2), h = ft(0.7 + k * 0.7), $fn = 40); translate([-ft(9), s ? 0 : -ft(9), 0]) cube([ft(18), ft(9), ft(3)]); }

depot(blocks = [[35, 71.33, 2, 28.25, 13, 0.56, 5, 5, 2],                     // 0 waiting rooms
                [26, 12, 7.9, 22.67, 12.5, 0.56, 5, 4.9, 2],                  // 1 alcove of the general waiting room
                [106.33, 36.5, 5.75, 24.83, 12.3, 0.56, 5, 4.9, 2],           // 2 men's room, entry, baggage room
                [62, 19.33, 0, TF, 11.8, 0.56, 5, 3.2, 2],                    // 3 ticket office and vestibule, standing forward on both sides
                [62, 19.33, 14, TF - 14, 10.3, 0, 5, 3.2, 2]],                // hidden low block: stops the ticket bay under the eave
  wins = [for (x = [42.9, 46.9, 55.9, 60.1, 83.6, 87.6, 96.4, 100.6]) [x, 1, 3.3, 4.9, 4.2, 0],                         // track side, pairs
          for (i = [0 : 4]) [42 + i * 4.25, 0, 3.6, 5, 4.4, 0], for (i = [0 : 4]) [84.3 + i * 4.25, 0, 3.6, 5, 4.4, 0],     // town side, bands of five
          [32.7, 1, 3.4, 5.4, 4, 1], [31.4, 0, 3.4, 5.4, 4, 1], [17.3, 2, 3.5, 5.4, 4, 1], [21.1, 2, 3.5, 5.4, 4, 1],
          [138, 1, 3.1, 5.4, 4, 2], [121.9, 1, 3.1, 5.4, 4, 2], [138, 0, 3.1, 5.4, 4, 2], [122, 0, 3.1, 5.4, 4, 2], [112.4, 0, 3.4, 3, 6.4, 2], [111.2, 1, 2.9, 4.6, 4.8, 2],
          [68.2, 0, 3, 4, 5.6, 3]],
  doors = [[51.5, 1, 3.4, 7, 0, 0], [92.1, 1, 3.4, 7, 0, 0], [129.9, 1, 6.3, 8, 1, 2], [129.9, 0, 6.3, 8, 1, 2], [114.6, 1, 2.9, 7, 0, 2], [75.4, 0, 3.3, 7, 0, 3]],
  bays  = [[71.67, 1, 14.4, 2.8, 4]],
  rooms = [[0, 27, 0], [27, 19.33, 1], [46.33, 25, 0]],
  plat  = [-10, 163, 20, 0.4]);
for (x = PX) parapet(x < 50 ? x : x - 1.9);
paint("brick") {
    for (x = [35, 103.33], y = [0, TF - 2.1]) fbox(x, y, 0.4, 3, 2.1, x < 50 ? 14.2 : 14.2);           // big corner piers
    for (y = [7.9, 28.08]) { fbox(0, y, 0.4, 2.5, 2.5, 9.6); fbox(24.4, y, 0.4, 1.7, 2.5, 9.6); }         // porch piers
}
paint("foundation") for (y = [7.9, 28.08]) fbox(-0.2, y - 0.2, 0.3, 2.9, 2.9, 0.8);
paint("trim") { for (y = [8.4, 28.6]) fbox(1, y, 8.6, 24, 1.5, 1.4); fbox(0.5, 9, 8.6, 1.5, 20, 1.4); }    // porch beams
paint("platform") fbox(0, 6, 0.0, 26, 27, 0.42);
steps(51.5, 1); steps(92.1, 1); steps(75.4, 0);
module bk(x, y, a) paint("trim") translate([ft(x), ft(y), ft(7.8)]) rotate([0, 0, a]) { bracket(3.6, 2.2); translate([ft(0.55), 0, 0]) bracket(3.6, 2.2); }
for (x = [0.8, 25, 29.2, 109.2, 117.5, 124.9, 134.3, 141.6]) bk(x, 30.58, 0);
for (x = [0.8, 25, 34]) bk(x, 7.9, 180);  for (x = [109.2, 118, 125, 134.6, 142]) bk(x, 5.75, 180);
for (x = [36.2, 63.2, 79.6, 104.6]) { bk(x, TF - 0.6, 0); bk(x, 0.3, 180); }
for (y = [9, 29.4]) { bk(0, y, 90); bk(142.83, y, -90); }
if (DEPOT_ROOF) { main_roof(); wing_roof(-4.8, 56, 11.3); wing_roof(91.6, 56, 131.4); dormer(1, TF, 26.6, 15.1); dormer(0, 0, 24.8, 16.4); }
paint("chimney") { fbox(103.7, 12.2, 12, 3.3, 7.8, 17.2); } paint("stone") fbox(103.4, 11.9, 29.2, 3.9, 8.4, 0.8);
